#INCLUDE "PROTHEUS.CH" 
#INCLUDE "FWMVCDEF.CH" 
#INCLUDE "TAFA397.CH" 
//-------------------------------------------------------------------
/*/{Protheus.doc} TAFA397
Sped Fiscal Bloco K – Controle da produção e estoque

@author Vitor Henrique
@since 01/08/2015
@version 1.0

/*/ 
//------------------------------------------------------------------
Function TAFA397()
Local oBrw := FWmBrowse():New()

//TRATAMENTO PARA DICIONARIO DESATUALIZADO(12.1.8)
If AliasInDic("T24")

	oBrw:SetDescription(STR0001) //"Sped Fiscal Bloco K – Controle da produção e estoque"
	oBrw:SetAlias('T18')
	oBrw:SetMenuDef( 'TAFA397' )
	
	// Define ordenação
	T18->(DbSetOrder(1))
	
	oBrw:Activate()

Else
	alert("Para acessar essa rotina é necessario que você atualize seu dicionário de dados para a versão 12.1.8")
EndIf

Return
//-------------------------------------------------------------------
/*/{Protheus.doc} MenuDef
Funcao generica MVC com as opcoes de menu

@author Vitor Henrique
@since 01/08/2015
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function MenuDef()
Local aFuncao := {}
Local aRotina := {}

Aadd( aFuncao, { "" , "Taf397Vld" , "2" } )
aRotina	:=	xFunMnuTAF( "TAFA397" , , aFuncao)

Return( aRotina )

//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Funcao generica MVC do model

@return oModel - Objeto do Modelo MVC

@author Vitor Henrique
@since 01/08/2015
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ModelDef()
Local oStruT18 := FWFormStruct( 1, 'T18' )
Local oStruT19 := FWFormStruct( 1, 'T19' )
Local oStruT20 := FWFormStruct( 1, 'T20' )
Local oStruT21 := FWFormStruct( 1, 'T21' )
Local oStruT22 := FWFormStruct( 1, 'T22' )
Local oStruT23 := FWFormStruct( 1, 'T23' )
Local oStruT24 := FWFormStruct( 1, 'T24' )
Local oModel := MPFormModel():New( 'TAFA397' , , , {|oModel| SaveModel(oModel)})

lVldModel := Iif( Type( "lVldModel" ) == "U", .F., lVldModel )

If lVldModel
	oStruT18:SetProperty( "*", MODEL_FIELD_VALID, {|| lVldModel }) 		
EndIf

oModel:AddFields('MODEL_T18', /*cOwner*/, oStruT18)

oModel:AddGrid("MODEL_T19","MODEL_T18",oStruT19)
oModel:GetModel("MODEL_T19"):SetOptional(.T.) 
oModel:GetModel("MODEL_T19"):SetUniqueLine({"T19_DTEST","T19_CODITE","T19_INDEST","T19_CODPAR"})

oModel:AddGrid("MODEL_T20","MODEL_T18",oStruT20)
oModel:GetModel("MODEL_T20"):SetOptional(.T.)
oModel:GetModel("MODEL_T20"):SetUniqueLine({"T20_DTMOV", "T20_CODITO","T20_CODITD"})

oModel:AddGrid("MODEL_T21","MODEL_T18",oStruT21)
oModel:GetModel("MODEL_T21"):SetOptional(.T.)
oModel:GetModel("MODEL_T21"):SetUniqueLine({"T21_CODOP","T21_CODITE"})

oModel:AddGrid("MODEL_T22","MODEL_T21",oStruT22)
oModel:GetModel("MODEL_T22"):SetOptional(.T.)
oModel:GetModel("MODEL_T22"):SetUniqueLine( {"T22_DTSAID","T22_CODINS"})

oModel:AddGrid("MODEL_T23","MODEL_T18",oStruT23)
oModel:GetModel("MODEL_T23"):SetOptional(.T.)
oModel:GetModel("MODEL_T23"):SetUniqueLine({"T23_DTPROD", "T23_CODITE"})

oModel:AddGrid("MODEL_T24","MODEL_T23",oStruT24)
oModel:GetModel("MODEL_T24"):SetOptional(.T.)
oModel:GetModel("MODEL_T24"):SetUniqueLine({"T24_DTCONS", "T24_ITECON"})

oModel:GetModel('MODEL_T18'):SetPrimaryKey({"T18_DTINI", "T18_DTFIN"})

oModel:SetRelation("MODEL_T19",{ {"T19_FILIAL","xFilial('T19')"}, {"T19_ID","T18_ID"} },T19->(IndexKey(1)) )
oModel:SetRelation("MODEL_T20",{ {"T20_FILIAL","xFilial('T20')"}, {"T20_ID","T18_ID"} },T20->(IndexKey(1)) )

oModel:SetRelation("MODEL_T21",{ {"T21_FILIAL","xFilial('T21')"}, {"T21_ID","T18_ID"} },T21->(IndexKey(1)) )
oModel:SetRelation("MODEL_T22",{ {"T22_FILIAL","xFilial('T22')"}, {"T22_ID","T18_ID"}, {"T22_CODOP","T21_CODOP"},{"T22_CODITE","T21_CODITE"} },T22->(IndexKey(1)) )
oModel:SetRelation("MODEL_T23",{ {"T23_FILIAL","xFilial('T23')"}, {"T23_ID","T18_ID"} },T23->(IndexKey(1)) )
oModel:SetRelation("MODEL_T24",{ {"T24_FILIAL","xFilial('T24')"}, {"T24_ID","T18_ID"}, {"T24_DTPROD","T23_DTPROD"},{"T24_CODITE","T23_CODITE"} },T24->(IndexKey(1)) )

Return oModel
//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
Funcao generica MVC do View

@return oView - Objeto da View MVC

@author Vitor Henrique
@since 01/08/2015
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ViewDef()

Local oModel   := FWLoadModel( 'TAFA397' )
Local oStruT18 := FWFormStruct( 2, 'T18' )
Local oStruT19 := FWFormStruct( 2, 'T19' )
Local oStruT20 := FWFormStruct( 2, 'T20' )
Local oStruT21 := FWFormStruct( 2, 'T21' )
Local oStruT22 := FWFormStruct( 2, 'T22' )
Local oStruT23 := FWFormStruct( 2, 'T23' )
Local oStruT24 := FWFormStruct( 2, 'T24' )
Local oView    := FWFormView():New()

/*----------------------------------------------------------------------------------
Esrutura da View
-------------------------------------------------------------------------------------*/
oView:SetModel( oModel )


oView:AddField("VIEW_T18",oStruT18,"MODEL_T18")
oView:EnableTitleView("VIEW_T18",STR0002) //"K100 - Período de Apuração do ICMS/IPI"

oView:AddGrid("VIEW_T19",oStruT19,"MODEL_T19")
oView:EnableTitleView("VIEW_T19",STR0003) //"K200 - Estoque Escriturado""

oView:AddGrid("VIEW_T20",oStruT20,"MODEL_T20")
oView:EnableTitleView("VIEW_T20",STR0004) //"K220 - Outras Movimentações Internas entre Mercadorias"

oView:AddGrid("VIEW_T21",oStruT21,"MODEL_T21")
oView:EnableTitleView("VIEW_T21",STR0005) //"K230 - Itens Produzidos"

oView:AddGrid("VIEW_T22",oStruT22,"MODEL_T22")
oView:EnableTitleView("VIEW_T22",STR0006) //"K235 - Insumos Consumidos"

oView:AddGrid("VIEW_T23",oStruT23,"MODEL_T23")
oView:EnableTitleView("VIEW_T23",STR0007) //"K250 - Indust. Efetuada por Terceiros - Itens Produzidos"

oView:AddGrid("VIEW_T24",oStruT24,"MODEL_T24")
oView:EnableTitleView("VIEW_T24",STR0008) //"K255 - Indust.em Terceiros - Insumos Consumidos"

/*-----------------------------------------------------------------------------------
Estrutura do Folder
-------------------------------------------------------------------------------------*/
oView:CreateHorizontalBox("PAINEL_PRINCIPAL",28)
oView:CreateFolder("FOLDER_PRINCIPAL","PAINEL_PRINCIPAL") //T18 

oView:CreateHorizontalBox("PAINEL_INFERIOR",72)
oView:CreateFolder("FOLDER_INFERIOR","PAINEL_INFERIOR")  

oView:AddSheet("FOLDER_INFERIOR","ABA01",STR0003) 
oView:CreateHorizontalBox("PAINEL_T19",100,,,"FOLDER_INFERIOR","ABA01") //T19

oView:AddSheet("FOLDER_INFERIOR","ABA02",STR0004) 
oView:CreateHorizontalBox("PAINEL_T20",100,,,"FOLDER_INFERIOR","ABA02") //T20

oView:AddSheet("FOLDER_INFERIOR","ABA03",STR0009) 
oView:CreateHorizontalBox("PAINEL_T21",50,,,"FOLDER_INFERIOR","ABA03") //T21
oView:CreateHorizontalBox("PAINEL_T22",50,,,"FOLDER_INFERIOR","ABA03") //T22

oView:AddSheet("FOLDER_INFERIOR","ABA04",STR0010) 
oView:CreateHorizontalBox("PAINEL_T23",50,,,"FOLDER_INFERIOR","ABA04") //T23
oView:CreateHorizontalBox("PAINEL_T24",50,,,"FOLDER_INFERIOR","ABA04") //T24

/*-----------------------------------------------------------------------------------
Amarração para exibição das informações
-------------------------------------------------------------------------------------*/
oView:SetOwnerView( 'VIEW_T18', 'PAINEL_PRINCIPAL' ) 
oView:SetOwnerView( 'VIEW_T19', 'PAINEL_T19' )
oView:SetOwnerView( 'VIEW_T20', 'PAINEL_T20' )  
oView:SetOwnerView( 'VIEW_T21', 'PAINEL_T21' ) 
oView:SetOwnerView( 'VIEW_T22', 'PAINEL_T22' ) 
oView:SetOwnerView( 'VIEW_T23', 'PAINEL_T23' ) 
oView:SetOwnerView( 'VIEW_T24', 'PAINEL_T24' ) 

/*-----------------------------------------------------------------------------------
Esconde campos de controle interno
-------------------------------------------------------------------------------------*/
oStruT19:RemoveField( "T19_ID" )
oStruT20:RemoveField( "T20_ID" )
oStruT21:RemoveField( "T21_ID" )
oStruT22:RemoveField( "T22_ID" )
oStruT22:RemoveField( "T22_CODOP" )
oStruT22:RemoveField( "T22_CODITE" )
oStruT23:RemoveField( "T23_ID" )
oStruT24:RemoveField( "T24_ID" )
oStruT24:RemoveField( "T24_DTPROD" )
oStruT24:RemoveField( "T24_CODITE")


Return oView

//-------------------------------------------------------------------
/*/{Protheus.doc} SaveModel
Funcao de gravacao dos dados, chamada no final, no momento da
confirmacao do modelo

@Param  oModel -> Modelo de dados

@Return .T.

@Author Vitor Henrique
@Since 01/08/2015
@Version 1.0
/*/
//-------------------------------------------------------------------
Static Function SaveModel( oModel )                              

Local nOperation := oModel:GetOperation()

Begin Transaction

	If nOperation == MODEL_OPERATION_UPDATE
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Funcao responsavel por setar o Status do registro para Branco³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		TAFAltStat( "T18", " " )	
	
	EndIf

	FwFormCommit( oModel )

End Transaction

Return ( .T. )

//-------------------------------------------------------------------
/*/{Protheus.doc} Taf397Vld

Funcao que valida os dados do registro posicionado,
verificando se ha incoerencias nas informacoes

lJob - Informa se foi chamado por Job

@return .T.

@author Vitor Henrique
@since 01/08/2015
@version 1.0
/*/                                                                                                                                          
//-------------------------------------------------------------------
Function Taf397Vld(cAlias,nRecno,nOpc,lJob)

Local aLogErro		:= {}
Local cStatus		:= ""
Local cChave		:= ""
Local cIdTipo       := ""
Local cCodTipo      := ""
Local cUniItemD  	:= ""
Local cUniItemO		:= ""
Local lFound		:= .F. 
                
Default lJob := .F. 

	/*----------------------------------------------------------
		Validações do Registro K200 
	----------------------------------------------------------*/
	("T19")->( DbSetOrder( 1 ) )
	("T19")->( DbSeek ( xFilial("T19")+T18->T18_ID) )
	
	//Laço para geração dos registros filhos
	While T19->(!Eof()) .And. (xFilial("T19")+T19->T19_ID == xFilial("T18")+T18->T18_ID) 
	
		If T18->T18_DTFIN <> T19->T19_DTEST                                          
			AADD(aLogErro,{"T19_DTEST","000676","T18",nRecno}) //STR0676 - "A data do estoque deve ser igual à data final do período de apuração." 
		EndIf
		
		If !Empty(T19->T19_CODITE)
		
			cIdTipo  := POSICIONE("C1L",3, xFilial("C1L")+T19->T19_CODITE ,"C1L_TIPITE")
			cCodTipo := POSICIONE("C2M",3, xFilial("C2M")+cIdTipo ,"C2M_CODIGO")
			
			If cCodTipo <> '00' .AND. cCodTipo <> '01' .AND. cCodTipo <> '02' .AND. cCodTipo <> '03' .AND. cCodTipo <> '04';
				.AND. cCodTipo <> '05'.AND. cCodTipo <> '06' .AND. cCodTipo <> '10'
				
				AADD(aLogErro,{"T19_CODITE","000677","T18",nRecno}) //STR0677 - "Somente podem ser informados nesse campo itens cujos seus tipos sejam iguais a 00, 01, 02, 03, 04, 05, 06 e 10."	
			EndIf
		EndIf
		
		If T19->T19_INDEST <> '0' .AND. Empty(T19->T19_CODPAR)		
			AADD(aLogErro,{"T19_INDEST","000678","T18",nRecno}) //STR0678 - "Se preenchido com valor ‘1’ (posse de terceiros) ou ‘2’ (propriedade de terceiros), o campo COD_PART será obrigatório."
		EndIf
		
		T19->( dbSkip() )
	EndDo
	
	/*----------------------------------------------------------
		Validações do Registro K220 
	----------------------------------------------------------*/
	
	("T20")->( DbSetOrder( 1 ) )
	("T20")->( DbSeek ( xFilial("T20")+T18->T18_ID) )
	
	//Laço para geração dos registros filhos
	While T20->(!Eof()) .And. (xFilial("T20")+T20->T20_ID == xFilial("T18")+T18->T18_ID) 
	
		If  !(T20->T20_DTMOV >= T18->T18_DTINI .AND. T20->T20_DTMOV <= T18->T18_DTFIN)                                           
			AADD(aLogErro,{"T20_DTMOV","000679","T18",nRecno}) //STR0679 - "A data deve estar compreendida no período informado nos campos DT_INI e DT_FIN do Registro K100." 
		EndIf
		
		If T20->T20_CODITO == T20->T20_CODITD
			AADD(aLogErro,{"T20_CODITD","000680","T18",nRecno}) //STR0680 - "O valor informado deve ser diferente do ID. Item Ori."
		EndIf
		
		cUniItemO  := POSICIONE("C1L",3, xFilial("C1L")+T20->T20_CODITO ,"C1L_UM")
		cUniItemD  := POSICIONE("C1L",3, xFilial("C1L")+T20->T20_CODITD ,"C1L_UM")
		
		If cUniItemO <> cUniItemD
			lFound := .F.
			cC1K_ID  := POSICIONE("C1K",2, xFilial("C1K")+cUniItemO ,"C1K_ID")
			
			("C6X")->( DbSetOrder( 1 ) )
			("C6X")->( DbSeek ( xFilial("C6X")+cC1K_ID) )
			
			//Laço para geração dos registros filhos
			While C6X->(!Eof()) .And. (xFilial("C6X")+cC1K_ID == xFilial("C6X")+C6X->C6X_ID) 
				
				If AllTrim(C6X->C6X_UNCONV) == AllTrim(cUniItemD)
						lFound := .T.
				EndIf
				
				C6X->( dbSkip() )
			EndDo
			
			If !lFound
				AADD(aLogErro,{"T20_CODITO","000686","T18",nRecno}) //STR0686 - "A Unidade de medida do Item de Origem é diferente da unidade de medida do Item de destino, portando deve ser cadastrado um fator de conversão para a unidade de medida do item de Origem."                                                                                                                                                                                                                                                                                                                         
			End
			
		EndIf
	
		
		T20->( dbSkip() )
	EndDo
	
	
	
	/*----------------------------------------------------------
		Validações do Registro K230 
	----------------------------------------------------------*/
	
	("T21")->( DbSetOrder( 1 ) )
	("T21")->( DbSeek ( xFilial("T21")+T18->T18_ID) )
	
	//Laço para geração dos registros filhos
	While T21->(!Eof()) .And. (xFilial("T21")+T21->T21_ID == xFilial("T18")+T18->T18_ID) 
		
		If !Empty(T21->T21_CODOP) .OR. !Empty(T21->T21_DTFINO) .OR. !Empty(T21->T21_DTINIO)
			If Empty(T21->T21_CODOP)
				AADD(aLogErro,{"T21_CODOP","000010","T18",nRecno}) //STR0010 - "Campo Inconsistente ou Vazio" 
			EndIf
			If Empty(T21->T21_DTFINO)
				AADD(aLogErro,{"T21_DTFINO","000010","T18",nRecno}) //STR0010 - "Campo Inconsistente ou Vazio"	 
			EndIf
			If Empty(T21->T21_DTINIO)
				AADD(aLogErro,{"T21_DTINIO","000010","T18",nRecno}) //STR0010 - "Campo Inconsistente ou Vazio" 
			EndIf
		EndIf
		
		If !Empty(T21->T21_DTFINO) .AND. !Empty(T21->T21_DTINIO)
			If !(T21->T21_DTINIO >= T18->T18_DTINI .AND. T21->T21_DTFINO <= T18->T18_DTFIN)
				AADD(aLogErro,{"T21_DTINIO","000681","T18",nRecno}) //STR0681 - "A data deve estar compreendida dentre o período de apuração do registro K100"
			EndIf
		EndIf
		
		
		/*----------------------------------------------------------
			Validações do Registro K235 
		----------------------------------------------------------*/
	
		("T22")->( DbSetOrder( 1 ) )
		("T22")->( DbSeek ( xFilial("T22")+T21->T21_ID+T21->T21_CODOP+T21->T21_CODITE ) )
			
		//Laço para geração dos registros filhos
		While T22->(!Eof()) .And. (xFilial("T22")+T22->T22_ID+T22->T22_CODOP+T22->T22_CODITE == xFilial("T21")+T21->T21_ID+T21->T21_CODOP+T21->T21_CODITE) 
		
			If !(T22->T22_DTSAID >= T18->T18_DTINI .AND. T22->T22_DTSAID <= T18->T18_DTFIN)
				AADD(aLogErro,{"T22_DTSAID","000681","T18",nRecno}) //STR0681 - "A data deve estar compreendida dentre o período de apuração do registro K100"
			EndIf
			
			If T22->T22_CODINS == T21->T21_CODITE
				AADD(aLogErro,{"T22_CODINS","000682","T18",nRecno}) //STR0682 - "O código do item componente/insumo deve ser diferente do código do produto resultante no Registro K230"
			EndIf
			
			cIdTipo  := POSICIONE("C1L",3, xFilial("C1L")+T22->T22_CODINS ,"C1L_TIPITE")
			cCodTipo := POSICIONE("C2M",3, xFilial("C2M")+cIdTipo ,"C2M_CODIGO")
				
			If cCodTipo <> '00' .AND. cCodTipo <> '01' .AND. cCodTipo <> '02' .AND. cCodTipo <> '03' .AND. cCodTipo <> '04';
				.AND. cCodTipo <> '05'.AND. cCodTipo <> '06' .AND. cCodTipo <> '10'
				
				AADD(aLogErro,{"T22_CODINS","000677","T18",nRecno}) //STR0677 - "Somente podem ser informados nesse campo itens cujos seus tipos sejam iguais a 00, 01, 02, 03, 04, 05, 06 e 10."	
			EndIf
			
			T22->( dbSkip() )
		EndDo
		
		T21->( dbSkip() )
	EndDo
	
	/*----------------------------------------------------------
		Validações do Registro K250 
	----------------------------------------------------------*/
	
	("T23")->( DbSetOrder( 1 ) )
	("T23")->( DbSeek ( xFilial("T23")+T18->T18_ID) )
	
	//Laço para geração dos registros filhos
	While T23->(!Eof()) .And. (xFilial("T23")+T23->T23_ID == xFilial("T18")+T18->T18_ID) 
	
		If !(T23->T23_DTPROD >= T18->T18_DTINI .AND. T23->T23_DTPROD <= T18->T18_DTFIN)
			AADD(aLogErro,{"T23_DTPROD","000681","T18",nRecno}) //STR0681 - "A data deve estar compreendida dentre o período de apuração do registro K100"
		EndIf
		
		cIdTipo  := POSICIONE("C1L",3, xFilial("C1L")+T23->T23_CODITE ,"C1L_TIPITE")
		cCodTipo := POSICIONE("C2M",3, xFilial("C2M")+cIdTipo ,"C2M_CODIGO")
			
		If cCodTipo <> '03' .AND. cCodTipo <> '04'		
			AADD(aLogErro,{"T23_CODITE","000683","T18",nRecno}) //STR0683 - "Somente podem ser informados nesse campo itens cujos seus tipos sejam iguais a 03(Produto em Processo) ou 04(Produto Acabado)."	
		EndIf
	
	
		/*----------------------------------------------------------
			Validações do Registro K255 
		----------------------------------------------------------*/
		
		("T24")->( DbSetOrder( 1 ) )
		("T24")->( DbSeek ( xFilial("T24")+T23->T23_ID+DTOS(T23->T23_DTPROD)+T23->T23_CODITE ) )
			
		//Laço para geração dos registros filhos
		While T24->(!Eof()) .And. (xFilial("T23")+T23->T23_ID+DTOS(T23->T23_DTPROD)+T23->T23_CODITE == xFilial("T24")+T24->T24_ID+DTOS(T24->T24_DTPROD)+T24->T24_CODITE)
		
			If !(T24->T24_DTCONS >= T18->T18_DTINI .AND. T24->T24_DTCONS <= T18->T18_DTFIN)
				AADD(aLogErro,{"T24_DTCONS","000681","T18",nRecno}) //STR0681 - "A data deve estar compreendida dentre o período de apuração do registro K100"
			EndIf
			
			If T24->T24_ITECON == T23->T23_CODITE
				AADD(aLogErro,{"T24_ITECON","000684","T18",nRecno}) //STR0684 - "O código do item componente/insumo deve ser diferente do código do produto resultante no Registro K250"
			EndIf
			
			cIdTipo  := POSICIONE("C1L",3, xFilial("C1L")+T24->T24_CODITE ,"C1L_TIPITE")
			cCodTipo := POSICIONE("C2M",3, xFilial("C2M")+cIdTipo ,"C2M_CODIGO")
				
			If cCodTipo <> '00' .AND. cCodTipo <> '01' .AND. cCodTipo <> '02' .AND. cCodTipo <> '03' .AND. cCodTipo <> '04';
				.AND. cCodTipo <> '05'.AND. cCodTipo <> '06' .AND. cCodTipo <> '10'
				
				AADD(aLogErro,{"T24_CODITE","000677","T18",nRecno}) //STR0677 - "Somente podem ser informados nesse campo itens cujos seus tipos sejam iguais a 00, 01, 02, 03, 04, 05, 06 e 10."	
			EndIf
			
			T24->( dbSkip() )
		EndDo
		
		T23->( dbSkip() )
	EndDo
	
	//Atualizo o Status do registro
	cStatus := Iif(Len(aLogErro) > 0,"1","0")
	TAFAltStat( "T18", cStatus )
			
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Não apresento o alert quando utilizo o JOB para validar³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !lJob
	xValLogEr(aLogErro)
EndIf

Return(aLogErro) 