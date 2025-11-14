#Include 'Protheus.ch'
#Include 'FWMVCDef.ch'
#Include 'MATA094.ch'

STATIC cOperID:= 	"000"	 // Variavel para armazenar a operação que foi executada
 
#DEFINE OP_LIB   	"001" //Liberado
#DEFINE OP_EST   	"002" //Estornar
#DEFINE OP_SUP   	"003" //Superior
#DEFINE OP_TRA   	"004" //Transferir Superior
#DEFINE OP_EST	"005" // Estor

//-------------------------------------------------------------------
/*/{Protheus.doc} MATA094()
Aprovação de Documentos
@author Leonardo Quintania
@since 28/01/2013
@version 1.0
@return NIL
/*/
//-------------------------------------------------------------------
Function MATA094() 
Local oBrowse  
Local cFiltraSCR
Local ca097User 	:= RetCodUsr()

//-------------------------------------------------------------------
// Verifica se o usuario possui direito de liberacao.           
//-------------------------------------------------------------------
dbSelectArea("SAK")
dbSetOrder(2)
If !MsSeek(xFilial("SAK")+RetCodUsr())
	Help(" ",1,"A097APROV") //  Usuário não esta cadastrado como aprovador. O  acesso  e  a utilizacao desta rotina e destinada apenas aos usuários envolvidos no processo de aprovação de Pedido Compras definido pelos grupos de aprovação.
	dbSelectArea("SCR")
	dbSetOrder(1)
Else
	If Pergunte("MTA097",.T.)
	
		//-------------------------------------------------------------------
		// Controle de Aprovacao : CR_STATUS                
		// 01 - Bloqueado p/ sistema (aguardando outros niveis) 
		// 02 - Aguardando Liberacao do usuario                 
		// 03 - Pedido Liberado pelo usuario                    
		// 04 - Pedido Bloqueado pelo usuario                   
		// 05 - Pedido Liberado por outro usuario               
		//-------------------------------------------------------------------
		dbSelectArea("SCR")
		dbSetOrder(1)   
		      
 		If cFiltraSCR == NIL
 		    cFiltraSCR  := 'CR_FILIAL=="'+xFilial("SCR")+'"'+'.And.CR_USER=="'+ca097User
   	    EndIf		
   	    
   		Do Case
			Case mv_par01 == 1
				cFiltraSCR += '".And.CR_STATUS=="02"'
			Case mv_par01 == 2
				cFiltraSCR += '".And.(CR_STATUS=="03".OR.CR_STATUS=="05")'
			Case mv_par01 == 3
				cFiltraSCR += '"'
			OtherWise
				cFiltraSCR += '".And.(CR_STATUS=="01".OR.CR_STATUS=="04")'
		EndCase
		
		oBrowse := FWMBrowse():New()
		oBrowse:SetAlias('SCR')       
		                                   
		// Definição da legenda
		oBrowse:AddLegend( "CR_STATUS=='01'", "BR_AZUL" , STR0001 )//"Bloqueado (aguardando outros niveis)"
		oBrowse:AddLegend( "CR_STATUS=='02'", "DISABLE" , STR0002 )//"Aguardando Liberacao do usuario"
		oBrowse:AddLegend( "CR_STATUS=='03'", "ENABLE"  , STR0003 )//"Documento Liberado pelo usuario"
		oBrowse:AddLegend( "CR_STATUS=='04'", "BR_PRETO", STR0004 )//"Documento Bloqueado pelo usuario"
		oBrowse:AddLegend( "CR_STATUS=='05'", "BR_CINZA", STR0005 )//"Documento Liberado por outro usuario"
		
		oBrowse:SetCacheView(.F.)
		oBrowse:DisableDetails()
		oBrowse:SetDescription(STR0006)  //"Aprovação de Documentos"
		oBrowse:SetFilterDefault(cFiltraSCR)
		
		oBrowse:Activate()		
	EndIf
EndIf

Return NIL

//-------------------------------------------------------------------
/*/{Protheus.doc} MenuDef()
Definicao do Menu
@author Leonardo Quintania
@since 28/01/2013
@version 1.0
@return aRotina (vetor com botoes da EnchoiceBar)
/*/
//-------------------------------------------------------------------
Static Function MenuDef()  

Local aRotina := {} //Array utilizado para controlar opcao selecionada

ADD OPTION aRotina Title STR0007	Action 'PesqBrw'  			OPERATION 1 ACCESS 0 			//"Pesquisar"
ADD OPTION aRotina Title STR0008	Action 'A94ExLiber'			OPERATION 4 ACCESS 0 ID OP_LIB	//"Liberar"
ADD OPTION aRotina Title STR0009	Action 'A097Ausente'			OPERATION 3 ACCESS 0     		//"Ausencia Temporaria"
ADD OPTION aRotina Title STR0010	Action 'A097Visual'			OPERATION 2 ACCESS 0     		//"Consulta Docto"
ADD OPTION aRotina Title STR0011	Action 'A097Consulta'		OPERATION 2 ACCESS 0     		//"Consulta Saldos"
ADD OPTION aRotina Title STR0012	Action 'A094VldEst'			OPERATION 5 ACCESS 0 ID OP_EST	//"Estornar"
ADD OPTION aRotina Title STR0013	Action 'A94ExSuper'			OPERATION 4 ACCESS 0 ID OP_SUP	//"Superior"
ADD OPTION aRotina Title STR0014	Action 'A94ExTrans'			OPERATION 4 ACCESS 0 ID OP_TRA	//"Transf. para Superior"
ADD OPTION aRotina Title STR0015  	Action 'A094Bloqu'			OPERATION 4 ACCESS 0 //"Bloqueio"


Return aRotina

//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Definição do modelo de Dados

@author leonardo.quintania

@since 27/08/2013
@version 1.0
/*/
//-------------------------------------------------------------------

Static Function ModelDef()
Local oModel
Local oStr1 := FWFormStruct(1,'SCR',{|cCampo| AllTrim(cCampo) $ "CR_NUM|CR_TOTAL|CR_EMISSAO|CR_DATALIB|CR_OBS|CR_GRUPO|CR_ITGRP|CR_APROV|CR_STATUS"})
Local oStr2 := FWFormStruct(1,'DBL',{|cCampo| !AllTrim(cCampo) $ "DBL_GRUPO|DBL_ITEM"})
Local oStr3 := FWFormStruct(1,'SAK',{|cCampo| AllTrim(cCampo) $ "AK_NOME|AK_LIMMIN|AK_LIMMAX|AK_LIMITE|AK_TIPO"})
Local oStr4 := NIL

If SCR->CR_TIPO == 'IP'
	oStr4:= FWFormStruct(1,'SC7',{|cCampo| AllTrim(cCampo) $ "C7_ITEM|C7_PRODUTO|C7_DESCRI|C7_UM|C7_SEGUM|C7_QUANT|C7_PRECO|C7_TOTAL|C7_QTSEGUM"})
	oStr4:RemoveField( 'C7_DESC' )
ElseIf SCR->CR_TIPO == 'SA'
	oStr4:= FWFormStruct(1,'SCP',{|cCampo| AllTrim(cCampo) $ "CP_ITEM|CP_PRODUTO|CP_DESCRI|CP_UM|CP_SEGUM|CP_QUANT|CP_QTSEGUM"})
ElseIf SCR->CR_TIPO == 'SC'
	oStr4:= FWFormStruct(1,'SC1',{|cCampo| AllTrim(cCampo) $ "C1_ITEM|C1_PRODUTO|C1_DESCRI|C1_UM|C1_SEGUM|C1_QUANT|C1_QTSEGUM"})
EndIf

If SCR->CR_TIPO <> 'SC' .And. SCR->CR_TIPO <> 'SA'
	//-- Campo fornecedor para tipos diferentes de SA e SC
	oStr1:AddField(STR0016															,;	// 	[01]  C   Titulo do campo  
					 STR0016															,;	// 	[02]  C   ToolTip do campo
					 "CR_FORNECE"														,;	// 	[03]  C   Id do Field
					 "C"																,;	// 	[04]  C   Tipo do campo
					 TAMSX3("A2_NOME")[1]											,;	// 	[05]  N   Tamanho do campo
					 0																	,;	// 	[06]  N   Decimal do campo
					 NIL																,;	// 	[07]  B   Code-block de validação do campo
					 NIL																,;	// 	[08]  B   Code-block de validação When do campo
					 NIL																,;	//	[09]  A   Lista de valores permitido do campo
					 .F.																,;	//	[10]  L   Indica se o campo tem preenchimento obrigatório
					 NIL																,;	//	[11]  B   Code-block de inicializacao do campo
					 NIL																,;	//	[12]  L   Indica se trata-se de um campo chave
					 NIL																,;	//	[13]  L   Indica se o campo pode receber valor em uma operação de update.
					 .F.																)	// 	[14]  L   Indica se o campo é virtual	
EndIf

//-- Campo Saldo na Data
oStr3:AddField(STR0017															,;	// 	[01]  C   Titulo do campo 
				 STR0017															,;	// 	[02]  C   ToolTip do campo 
				 "AK_SLDDATE"														,;	// 	[03]  C   Id do Field
				 "N"																,;	// 	[04]  C   Tipo do campo
				 TAMSX3("AK_LIMITE")[1]											,;	// 	[05]  N   Tamanho do campo
				 0																	,;	// 	[06]  N   Decimal do campo
				 NIL																,;	// 	[07]  B   Code-block de validação do campo
				 NIL																,;	// 	[08]  B   Code-block de validação When do campo
				 NIL																,;	//	[09]  A   Lista de valores permitido do campo
				 .F.																,;	//	[10]  L   Indica se o campo tem preenchimento obrigatório
				 NIL																,;	//	[11]  B   Code-block de inicializacao do campo
				 NIL																,;	//	[12]  L   Indica se trata-se de um campo chave
				 NIL																,;	//	[13]  L   Indica se o campo pode receber valor em uma operação de update.
				 .F.																)	// 	[14]  L   Indica se o campo é virtual

//-- Campo Saldo Após a Liberação
oStr3:AddField(STR0018															,;	// 	[01]  C   Titulo do campo 
				 STR0018															,;	// 	[02]  C   ToolTip do campo
				 "AK_SLDCALC"														,;	// 	[03]  C   Id do Field
				 "N"																,;	// 	[04]  C   Tipo do campo
				 TAMSX3("AK_LIMITE")[1]											,;	// 	[05]  N   Tamanho do campo
				 0																	,;	// 	[06]  N   Decimal do campo
				 NIL																,;	// 	[07]  B   Code-block de validação do campo
				 NIL																,;	// 	[08]  B   Code-block de validação When do campo
				 NIL																,;	//	[09]  A   Lista de valores permitido do campo
				 .F.																,;	//	[10]  L   Indica se o campo tem preenchimento obrigatório
				 NIL																,;	//	[11]  B   Code-block de inicializacao do campo
				 NIL																,;	//	[12]  L   Indica se trata-se de um campo chave
				 NIL																,;	//	[13]  L   Indica se o campo pode receber valor em uma operação de update.
				 .F.																)	// 	[14]  L   Indica se o campo é virtual

oModel := MPFormModel():New('MATA094',/*PreModel*/, /*PosModel*/, { |oModel| A094Commit( oModel ) },/*Cancel*/)
oModel:SetDescription(STR0006)

oModel:addFields('FieldSCR',,oStr1)
oModel:addFields('FieldSAK','FieldSCR',oStr3)

If SCR->CR_TIPO $ 'IP|SC|SA'
	oModel:addFields('FieldDBL','FieldSCR',oStr2)
	oModel:addGrid('GridDoc','FieldSCR',oStr4)
	oModel:SetRelation("FieldDBL",{{"DBL_FILIAL",'xFilial("DBL")'},{"DBL_GRUPO","CR_GRUPO"},{"DBL_ITEM","CR_ITGRP"}},DBL->(IndexKey(1)))
	oModel:getModel('GridDoc'):SetOnlyQuery(.T.)
	oModel:getModel('FieldDBL'):SetOnlyQuery(.T.)
	oModel:getModel('FieldDBL'):SetDescription(STR0019)
	oModel:getModel('GridDoc'):SetDescription(STR0020)
EndIf

oModel:SetPrimaryKey( {} ) //Obrigatorio setar a chave primaria (mesmo que vazia)

oModel:getModel('FieldSAK'):SetOnlyQuery(.T.)
oModel:getModel('FieldSCR'):SetDescription(STR0021)

//--------------------------------------
//		Validacao para nao permitir execucao de registros ja processados
//--------------------------------------
oModel:SetVldActivate( {|oModel| A094VlMod(oModel) } )

//--------------------------------------
//		Realiza carga dos grids antes da exibicao
//--------------------------------------
oModel:SetActivate( { |oModel| A094FilPrd( oModel ) } )

Return oModel

//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
Definição do interface

@author leonardo.quintania

@since 27/08/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ViewDef()
Local oView
Local oModel := ModelDef()
Local oStr1  := FWFormStruct(2,'SCR',{|cCampo| AllTrim(cCampo) $ "CR_NUM|CR_TOTAL|CR_EMISSAO|CR_DATALIB|CR_OBS"})
Local oStr2  := FWFormStruct(2,'DBL',{|cCampo| !AllTrim(cCampo) $ "DBL_GRUPO|DBL_ITEM"})
Local oStr3  := FWFormStruct(2,'SAK',{|cCampo| AllTrim(cCampo) $ "AK_NOME|AK_LIMMIN|AK_LIMMAX|AK_LIMITE|AK_TIPO"})
Local oStr4  := NIL

If SCR->CR_TIPO == 'IP'
	oStr4:= FWFormStruct(2,'SC7',{|cCampo| AllTrim(cCampo) $ "C7_ITEM|C7_PRODUTO|C7_DESCRI|C7_UM|C7_SEGUM|C7_QUANT|C7_PRECO|C7_TOTAL|C7_QTSEGUM"})
	oStr4:RemoveField( 'C7_DESC' )
ElseIf SCR->CR_TIPO == 'SA'
	oStr4:= FWFormStruct(2,'SCP',{|cCampo| AllTrim(cCampo) $ "CP_ITEM|CP_PRODUTO|CP_DESCRI|CP_UM|CP_SEGUM|CP_QUANT|CP_QTSEGUM"})
ElseIf SCR->CR_TIPO == 'SC'
	oStr4:= FWFormStruct(2,'SC1',{|cCampo| AllTrim(cCampo) $ "C1_ITEM|C1_PRODUTO|C1_DESCRI|C1_UM|C1_SEGUM|C1_QUANT|C1_QTSEGUM"})
EndIf

If SCR->CR_TIPO <> 'SC' .And. SCR->CR_TIPO <> 'SA'
	//-- Campo fornecedor para tipos diferentes de SA e SC
	oStr1:AddField(	"CR_FORNECE"													,;	// [01]  C   Nome do Campo
					"04"																,;	// [02]  C   Ordem
					STR0016															,;	// [03]  C   Titulo do campo//"Descrição"
					STR0016															,;	// [04]  C   Descricao do campo//"Descrição"
					NIL																	,;	// [05]  A   Array com Help
					"C"																	,;	// [06]  C   Tipo do campo
					""																	,;	// [07]  C   Picture
					NIL																	,;	// [08]  B   Bloco de Picture Var
					NIL																	,;	// [09]  C   Consulta F3
					.F.																	,;	// [10]  L   Indica se o campo é alteravel
					NIL																	,;	// [11]  C   Pasta do campo
					NIL																	,;	// [12]  C   Agrupamento do campo
					NIL																	,;	// [13]  A   Lista de valores permitido do campo (Combo)
					NIL																	,;	// [14]  N   Tamanho maximo da maior opção do combo
					NIL																	,;	// [15]  C   Inicializador de Browse
					.T.																	,;	// [16]  L   Indica se o campo é virtual
					NIL																	,;	// [17]  C   Picture Variavel
					NIL																	)	// [18]  L   Indica pulo de linha após o campo
EndIf
	
//-- Campo Saldo na Data
oStr3:AddField("AK_SLDDATE"														,;	// [01]  C   Nome do Campo
				"11"																,;	// [02]  C   Ordem
				STR0017															,;	// [03]  C   Titulo do campo
				STR0017															,;	// [04]  C   Descricao do campo
				NIL																	,;	// [05]  A   Array com Help
				"N"																	,;	// [06]  C   Tipo do campo
				PesqPict("SAK","AK_LIMITE")										,;	// [07]  C   Picture
				NIL																	,;	// [08]  B   Bloco de Picture Var
				NIL																	,;	// [09]  C   Consulta F3
				.T.																	,;	// [10]  L   Indica se o campo é alteravel
				NIL																	,;	// [11]  C   Pasta do campo
				NIL																	,;	// [12]  C   Agrupamento do campo
				NIL																	,;	// [13]  A   Lista de valores permitido do campo (Combo)
				NIL																	,;	// [14]  N   Tamanho maximo da maior opção do combo
				NIL																	,;	// [15]  C   Inicializador de Browse
				.F.																	,;	// [16]  L   Indica se o campo é virtual
				NIL																	,;	// [17]  C   Picture Variavel
				NIL																	)	// [18]  L   Indica pulo de linha após o campo

//-- Campo Saldo Após a Liberação
oStr3:AddField("AK_SLDCALC"														,;	// [01]  C   Nome do Campo
				"12"																,;	// [02]  C   Ordem
				STR0018															,;	// [03]  C   Titulo do campo
				STR0018															,;	// [04]  C   Descricao do campo
				NIL																	,;	// [05]  A   Array com Help
				"N"																	,;	// [06]  C   Tipo do campo
				PesqPict("SAK","AK_LIMITE")										,;	// [07]  C   Picture
				NIL																	,;	// [08]  B   Bloco de Picture Var
				NIL																	,;	// [09]  C   Consulta F3
				.T.																	,;	// [10]  L   Indica se o campo é alteravel
				NIL																	,;	// [11]  C   Pasta do campo
				NIL																	,;	// [12]  C   Agrupamento do campo
				NIL																	,;	// [13]  A   Lista de valores permitido do campo (Combo)
				NIL																	,;	// [14]  N   Tamanho maximo da maior opção do combo
				NIL																	,;	// [15]  C   Inicializador de Browse
				.F.																	,;	// [16]  L   Indica se o campo é virtual
				NIL																	,;	// [17]  C   Picture Variavel
				NIL																	)	// [18]  L   Indica pulo de linha após o campo				

oView := FWFormView():New()

oView:SetModel(oModel)
oView:AddField('SCRField' , oStr1,'FieldSCR' )
oView:AddField('SAKField' , oStr3,'FieldSAK' )

If SCR->CR_TIPO $ 'IP|SC|SA'
	oView:AddField('DBLField' , oStr2,'FieldDBL' )
	oView:AddGrid('GridDoc'   , oStr4,'GridDoc')  
EndIf

If SCR->CR_TIPO $ 'IP|SC|SA'
	oView:CreateHorizontalBox( 'CimaSCR' , 30)
	oView:CreateHorizontalBox( 'MeioDBL' , 25)
	oView:CreateHorizontalBox( 'MeioSAK' , 20)
	oView:CreateHorizontalBox( 'BaixoDOC', 25)
Else
	oView:CreateHorizontalBox( 'CimaSCR' , 50)
	oView:CreateHorizontalBox( 'MeioSAK' , 50)
EndIf

oView:SetOwnerView('SCRField','CimaSCR')
oView:EnableTitleView('SCRField' , STR0022 )//"Dados do Documento"  

oView:SetOwnerView('SAKField','MeioSAK')
oView:EnableTitleView('SAKField' , STR0023 ) //"Dados do Aprovador" 
oView:SetViewProperty('SAKField' , 'ONLYVIEW' )

If SCR->CR_TIPO $ 'IP|SC|SA'
	oView:SetOwnerView('DBLField','MeioDBL')
	oView:EnableTitleView('DBLField' , STR0019 ) //"Dados das Entidades Contábeis"
	oView:SetViewProperty('DBLField' , 'ONLYVIEW' )
	oView:SetOwnerView('GridDoc','BaixoDOC')
	
	oView:EnableTitleView('GridDoc' , STR0020 ) //"Itens" 
	oView:SetViewProperty('GridDoc'  , 'ONLYVIEW' )
EndIf

oView:SetCloseOnOK({||.T.}) 

Return oView

//--------------------------------------------------------------------
/*/{Protheus.doc} A094FilPrd()
Realiza filtro para carregar os documentos com alcadas
@author Leonardo Quintania
@since 28/01/2013
@version 1.0
@return .T.
/*/
//--------------------------------------------------------------------
Static Function A094FilPrd(oModel)
Local oView 		:= FWViewActive()
Local oFieldSCR 	:= oModel:GetModel("FieldSCR")
Local oFieldSAK 	:= oModel:GetModel("FieldSAK")
Local oModelGrid 	:= oModel:GetModel("GridDoc")
Local cIdOption	:= cOperID
Local cAprovS		:= ""
Local nLinha		:= 1
Local aSaldo		:= {}
Local cDocBkp		:= ""

SAK->(dbSetOrder(1))
SAK->(MsSeek(xFilial("SAK")+SCR->CR_APROV))

oFieldSCR:LoadValue("CR_DATALIB"  , dDataBase   ) //Gatilha Data de liberação

If cIdOption == OP_TRA .Or. cIdOption == OP_SUP
	cAprovS:= SAK->AK_APROSUP
	SAK->(dbSetOrder(1))
	SAK->(MsSeek(xFilial("SAK")+cAprovS))
	aSaldo:= MaSalAlc(cAprovS,MaAlcDtRef(cAprovS,oFieldSCR:GetValue("CR_DATALIB"))) //Calcula saldo na data
	oView:EnableTitleView('SAKField' , STR0024 ) //Dados do Superior
	
ElseIf cIdOption == OP_LIB
	aSaldo:= MaSalAlc(SCR->CR_APROV,MaAlcDtRef(SCR->CR_APROV,oFieldSCR:GetValue("CR_DATALIB"))) //Calcula saldo na data
	oView:EnableTitleView('SAKField' , STR0023 ) //Dados do Aprovador
EndIf
 
oFieldSAK:LoadValue("AK_NOME"		, SAK->AK_NOME   )
oFieldSAK:LoadValue("AK_LIMMIN"		, SAK->AK_LIMMIN )
oFieldSAK:LoadValue("AK_LIMMAX"		, SAK->AK_LIMMAX )
oFieldSAK:LoadValue("AK_LIMITE"		, SAK->AK_LIMITE )
oFieldSAK:LoadValue("AK_TIPO"		, SAK->AK_TIPO   )
oFieldSAK:LoadValue("AK_SLDDATE"  	, aSaldo[1] ) //Calcula saldo na data com os dados do aprovador
oFieldSAK:LoadValue("AK_SLDCALC"  	, oFieldSAK:GetValue("AK_SLDDATE") - SCR->CR_TOTAL ) //Realiza calculo do saldo atual, subtraindo a quantidade do documento

If SCR->CR_TIPO $ 'IP|SC|SA'
	//--------------------------------------
	//		Configura modelo 
	//--------------------------------------
	oModelGrid:SetNoInsertLine( .F. )
	oModelGrid:SetNoDeleteLine( .F. )
	
	//--------------------------------------
	//		Procura na tabela de Itens(DBM)
	//--------------------------------------
	BeginSQL Alias "DBMTMP"
		SELECT DBM.DBM_NUM, DBM.DBM_ITEM,DBM.DBM_ITEMRA
	   	FROM %Table:DBM% DBM
	   WHERE DBM.DBM_FILIAL=%xFilial:DBM% AND	DBM.DBM_NUM = %Exp:SCR->CR_NUM% AND ;
	   DBM.DBM_ITGRP = %Exp:SCR->CR_ITGRP% AND ;
	   DBM.DBM_GRUPO = %Exp:SCR->CR_GRUPO% AND ;
	   DBM.DBM_USER = %Exp:SCR->CR_USER% AND ;
	   DBM.%NotDel%
	EndSQL
EndIf

If SCR->CR_TIPO $ 'PC'
	oFieldSCR:LoadValue("CR_FORNECE"  ,POSICIONE("SA2",1,xFilial("SA2")+SC7->C7_FORNECE+SC7->C7_LOJA ,"A2_NOME"))
EndIf

If SCR->CR_TIPO == 'IP'
		
	While !DBMTMP->(EOF())
		cNum	:= AllTrim(DBMTMP-> DBM_NUM)  
		cItem	:= AllTrim(DBMTMP-> DBM_ITEM)
		cItemRa:= AllTrim(DBMTMP-> DBM_ITEMRA)
		
		If SC7->(dbSeek(xFilial("SC7")+ cNum + cItem ) )
			If cDocBkp <> cNum + cItem
				If nLinha # 1
					oModelGrid:AddLine()
				EndIf
				oModelGrid:GoLine( nLinha )
				oModelGrid:LoadValue("C7_ITEM"		, SC7->C7_ITEM    )
				oModelGrid:LoadValue("C7_PRODUTO" 	, SC7->C7_PRODUTO )
				oModelGrid:LoadValue("C7_DESCRI"	, SC7->C7_DESCRI  )
				oModelGrid:LoadValue("C7_UM"		, SC7->C7_UM      )
				oModelGrid:LoadValue("C7_SEGUM"		, SC7->C7_SEGUM   )
				oModelGrid:LoadValue("C7_PRECO"		, SC7->C7_PRECO   )			
				oFieldSCR:LoadValue("CR_FORNECE"  ,POSICIONE("SA2",1,xFilial("SA2")+SC7->C7_FORNECE+SC7->C7_LOJA ,"A2_NOME"))
				
				SCH->(dbSetOrder(2))
				If SCH->(dbSeek(xFilial("SCH")+ cNum + cItem + cItemRa ) )
					oModelGrid:LoadValue("C7_QUANT"		, SC7->C7_QUANT	* (SCH->CH_PERC/100) )
					oModelGrid:LoadValue("C7_TOTAL"		, SC7->C7_TOTAL	* (SCH->CH_PERC/100) )
					oModelGrid:LoadValue("C7_QTSEGUM"	, SC7->C7_QTSEGUM	* (SCH->CH_PERC/100) )
					cDocBkp:= cNum+cItem
				Else
					oModelGrid:LoadValue("C7_QUANT"		, SC7->C7_QUANT	)
					oModelGrid:LoadValue("C7_TOTAL"		, SC7->C7_TOTAL	)
					oModelGrid:LoadValue("C7_QTSEGUM"	, SC7->C7_QTSEGUM	)
					cDocBkp:= cNum+cItem
				EndIf
				nLinha++
			Else 
				SCH->(dbSetOrder(2))
				If SCH->(dbSeek(xFilial("SCH")+ cNum + cItem + cItemRa ) )
					oModelGrid:LoadValue("C7_QUANT"		, oModelGrid:GetValue("C7_QUANT") 	 + ( SC7->C7_QUANT	*(SCH->CH_PERC/100) ) )
					oModelGrid:LoadValue("C7_TOTAL"		, oModelGrid:GetValue("C7_TOTAL") 	 + ( SC7->C7_TOTAL	*(SCH->CH_PERC/100) ) )
					oModelGrid:LoadValue("C7_QTSEGUM"	, oModelGrid:GetValue("C7_QTSEGUM") + ( SC7->C7_QTSEGUM	*(SCH->CH_PERC/100) ) )
					cDocBkp:= cNum+cItem
				EndIf
			EndIf
		EndIf
		DBMTMP->(dbSkip())
	EndDo

ElseIf SCR->CR_TIPO == 'SA'

	While !DBMTMP->(EOF())
		cNum	:= AllTrim(DBMTMP-> DBM_NUM)  
		cItem	:= AllTrim(DBMTMP-> DBM_ITEM)
		cItemRa:= AllTrim(DBMTMP-> DBM_ITEMRA)
		
		If SCP->(dbSeek(xFilial("SCP")+ cNum + cItem ) )
			If cDocBkp <> cNum + cItem
				If nLinha # 1
					oModelGrid:AddLine()
				EndIf
				oModelGrid:GoLine( nLinha )
				oModelGrid:LoadValue("CP_ITEM"		, SCP->CP_ITEM    )
				oModelGrid:LoadValue("CP_PRODUTO" 	, SCP->CP_PRODUTO )
				oModelGrid:LoadValue("CP_DESCRI"	, SCP->CP_DESCRI  )
				oModelGrid:LoadValue("CP_UM"		, SCP->CP_UM      )
			
				SGS->(dbSetOrder(1))
				If SGS->(dbSeek(xFilial("SGS")+ cNum + cItem + cItemRa ) )
					oModelGrid:LoadValue("CP_QUANT"		, SCP->CP_QUANT	* (SGS->GS_PERC/100) )
					oModelGrid:LoadValue("CP_QTSEGUM"	, SCP->CP_QTSEGUM	* (SGS->GS_PERC/100) )
					cDocBkp:= cNum+cItem
				Else
					oModelGrid:LoadValue("CP_QUANT"		, SCP->CP_QUANT	)
					oModelGrid:LoadValue("CP_QTSEGUM"	, SCP->CP_QTSEGUM	)
					cDocBkp:= cNum+cItem
				EndIf
				nLinha++
			Else 
				SGS->(dbSetOrder(1))
				If SGS->(dbSeek(xFilial("SGS")+ cNum + cItem + cItemRa ) )
					oModelGrid:LoadValue("CP_QUANT"		, oModelGrid:GetValue("CP_QUANT") 	 + ( SCP->CP_QUANT	*(SGS->GS_PERC/100) ) )
					oModelGrid:LoadValue("CP_QTSEGUM"	, oModelGrid:GetValue("CP_QTSEGUM") + ( SCP->CP_QTSEGUM	*(SGS->GS_PERC/100) ) )
					cDocBkp:= cNum+cItem
				EndIf
			EndIf
		EndIf
		DBMTMP->(dbSkip())
	EndDo

ElseIf SCR->CR_TIPO == 'SC'

	While !DBMTMP->(EOF())
		cNum	:= AllTrim(DBMTMP-> DBM_NUM)  
		cItem	:= AllTrim(DBMTMP-> DBM_ITEM)
		cItemRa:= AllTrim(DBMTMP-> DBM_ITEMRA)
		
		If SC1->(dbSeek(xFilial("SC1")+ cNum + cItem ) )
			If cDocBkp <> cNum + cItem
				If nLinha # 1
					oModelGrid:AddLine()
				EndIf
				oModelGrid:GoLine( nLinha )
				oModelGrid:LoadValue("C1_ITEM"		, SC1->C1_ITEM    )
				oModelGrid:LoadValue("C1_PRODUTO" 	, SC1->C1_PRODUTO )
				oModelGrid:LoadValue("C1_DESCRI"	, SC1->C1_DESCRI  )
				oModelGrid:LoadValue("C1_UM"		, SC1->C1_UM      )
			
				SCX->(dbSetOrder(1))
				If SCX->(dbSeek(xFilial("SCX")+ cNum + cItem + cItemRa ) )
					oModelGrid:LoadValue("C1_QUANT"		, SC1->C1_QUANT	* (SCX->CX_PERC/100) )
					oModelGrid:LoadValue("C1_QTSEGUM"	, SC1->C1_QTSEGUM	* (SCX->CX_PERC/100) )
					cDocBkp:= cNum+cItem
				Else
					oModelGrid:LoadValue("C1_QUANT"		, SC1->C1_QUANT	)
					oModelGrid:LoadValue("C1_QTSEGUM"	, SC1->C1_QTSEGUM	)
					cDocBkp:= cNum+cItem
				EndIf
				nLinha++
			Else 
				SCX->(dbSetOrder(1))
				If SCX->(dbSeek(xFilial("SCX")+ cNum + cItem + cItemRa ) )
					oModelGrid:LoadValue("C1_QUANT"		, oModelGrid:GetValue("C1_QUANT") 	 + ( SC1->C1_QUANT	*(SCX->CX_PERC/100) ) )
					oModelGrid:LoadValue("C1_QTSEGUM"	, oModelGrid:GetValue("C1_QTSEGUM") + ( SC1->C1_QTSEGUM	*(SCX->CX_PERC/100) ) )
					cDocBkp:= cNum+cItem
				EndIf
			EndIf
		EndIf
		DBMTMP->(dbSkip())
	EndDo

EndIf

If SCR->CR_TIPO $ 'IP|SC|SA'
	
	DBMTMP->(dbCloseArea())  
	
	//--------------------------------------
	//		Configura permissao dos modelos
	//--------------------------------------
	oModelGrid:GoLine( 1 )
	oModelGrid:SetNoInsertLine( .T. )
	oModelGrid:SetNoDeleteLine( .T. )
EndIf

Return .T.

//--------------------------------------------------------------------
/*/{Protheus.doc} A094Commit()
Realiza gravacao manual dos campos de filtros e realiza processamento de calculos
@author Leonardo Quintania
@since 30/08/2013
@version 1.0
@return NIL
/*/
//--------------------------------------------------------------------
Static Function A094Commit(oModel)
Local oView 		:= FWViewActive()
Local cIdOption	:= cOperID
Local aArea		:= SAK->(GetArea())

BEGIN TRANSACTION
	If FWFormCommit(oModel)
	
		Do Case
			Case SCR->CR_TIPO == "NF"
				dbSelectArea("SF1")
				dbSetOrder(1)
				MsSeek(xFilial("SF1")+Substr(SCR->CR_NUM,1,Len(SF1->F1_DOC+SF1->F1_SERIE+SF1->F1_FORNECE+SF1->F1_LOJA)))
	
			Case SCR->CR_TIPO == "PC" .Or. SCR->CR_TIPO == "AE" 
		
				dbSelectArea("SC7")
				dbSetOrder(1)
				MsSeek(xFilial("SC7")+Substr(SCR->CR_NUM,1,len(SC7->C7_NUM)))
			
			Case SCR->CR_TIPO == "CP"
	
				dbSelectArea("SC3")
				dbSetOrder(1)
				MsSeek(xFilial("SC3")+Substr(SCR->CR_NUM,1,len(SC3->C3_NUM)))
				cGrupo := SC3->C3_APROV
			
			Case SCR->CR_TIPO == "MD"
			
				dbSelectArea("CND")
				dbSetOrder(4)
				MsSeek(xFilial("CND")+Substr(SCR->CR_NUM,1,len(CND->CND_NUMMED)))
				cGrupo := CND->CND_APROV	
			
			Case SCR->CR_TIPO == "CT"
			
				dbSelectArea("CN9")
				dbSetOrder(1)
				MsSeek(xFilial("CN9")+Substr(SCR->CR_NUM,1,len(CN9->CN9_NUMERO)))
				cGrupo := CN9->CN9_APROV
		
		EndCase
				
		If cIdOption == OP_LIB //Liberação
			A097ProcLib(SCR->(Recno()),2)	
		Else
			SAK->(dbSetOrder(1))
			SAK->(MsSeek(xFilial("SAK")+SCR->CR_APROV))
			cAprovS:= SAK->AK_APROSUP
			
			If cIdOption == OP_SUP  //Superior
			
				A097ProcSup(SCR->(Recno()),2,SCR->CR_TOTAL,cAprovS,SCR->CR_GRUPO,SCR->CR_OBS,SCR->CR_APROV,SCR->CR_DATALIB)					
			
			Else //Transferencia Superior
			
				A097ProcTf(SCR->(Recno()),2,cAprovS,SCR->CR_OBS,SCR->CR_DATALIB)
			
			EndIf
			
		EndIf
		
	EndIf
	
END TRANSACTION()

RestArea(aArea)

Return .T.

//--------------------------------------------------------------------
/*/{Protheus.doc} A094VldSup()
Efetua validação quando superior mostrando tela de senha do superior
@author Leonardo Quintania
@since 23/10/2013
@version 1.0
@return NIL
/*/
//--------------------------------------------------------------------
Static Function A094VldSup()
Local lRet			:= .T.
Local cAprovS		:= ""
Local cOriAprov	:= ""
Local aArea		:= SAK->(GetArea())

SAK->(dbSetOrder(1))
SAK->(MsSeek(xFilial("SAK")+SCR->CR_APROV))
cAprovS:= SAK->AK_APROSUP
SAK->(dbSetOrder(1))
SAK->(MsSeek(xFilial("SAK")+cAprovS))
cOriAprov := SAK->AK_USER
lRet := A097Pass(cOriAprov)

RestArea(aArea)

Return lRet

//--------------------------------------------------------------------
/*/{Protheus.doc} A094VlMod()
Efetua validação do modelo de dados
@author Leonardo Quintania
@since 28/08/2013
@version 1.0
@return lRet
/*/
//--------------------------------------------------------------------
Static Function A094VlMod(oModel)
Local lRet 		:= .T.

If lRet .And. !Empty(SCR->CR_DATALIB) .And. SCR->CR_STATUS $ "03#05"
	Help(" ",1,"A097LIB")  //Este documento já foi liberado.#### Escolha outro item que não foi liberado.
	lRet := .F.
ElseIf lRet .And. SCR->CR_STATUS $ "01"
	Help(" ",1,"A097BLQ") // Esta operação não poderá ser realizada pois este registro se encontra bloqueado pelo sistema
	lRet := .F.
EndIf


Return lRet

//--------------------------------------------------------------------
/*/{Protheus.doc} A094VldEst()
Verifica se o registro pode ser estornado ou não.
@author Leonardo Quintania
@since 30/08/2013
@version 1.0
@return NIL
/*/
//--------------------------------------------------------------------
Function A094VldEst()
Local lRet	:= .T.

If SCR->CR_STATUS $ "02"
	Help(" ",1,"A097NOESTOR")  //Não é possivel estornar o documento selecionado.
	lRet := .F.
ElseIf SCR->CR_STATUS $ "04"
	Help(" ",1,"A097BLQ") // Esta operação não poderá ser realizada pois este registro se encontra bloqueado pelo sistema
	lRet := .F.
Else
	A097Estorna()
EndIf

Return lRet

//--------------------------------------------------------------------
/*/{Protheus.doc} A094Bloqu()
Efetua o bloqueio do para os demais usuarios
@author Leonardo Quintania
@since 30/08/2013
@version 1.0
@return NIL
/*/
//--------------------------------------------------------------------
Function A094Bloqu()
Local lRet := .T.

If SCR->CR_STATUS $ "02"
	A097ProcLib(SCR->(Recno()),6)
Else
	Help(" ",1,"A097BLOQ")  //Não é possivel bloquear o documento selecionado.  
	lRet := .F.
EndIf

Return .T.

//--------------------------------------------------------------------
/*/{Protheus.doc} A94ExSuper()
Executa ExecView do MATA094 porque houve a necessidade de validar a chamada quando executava o botão de superior
@author Leonardo Quintania
@since 23/10/2013
@version 1.0
@return NIL
/*/
//--------------------------------------------------------------------
Function A94ExSuper()
Local lRet := .T.

cOperID:= OP_SUP

SAK->(dbSetOrder(1))
SAK->(MsSeek(xFilial("SAK")+SCR->CR_APROV))
If Empty(SAK->AK_APROSUP)
	Help(" ",1,"A097APSUP") //Para utilizar esta opção, o Aprovador deve ter um Aprovador Superior cadastrado.    
	lRet := .F.
Else
	FWExecView ("Aprovação de Documentos", "MATA094", MODEL_OPERATION_UPDATE ,/*oDlg*/ , {||.T.},{ || A094VldSup() } ,/*nPercReducao*/ ,/*aEnableButtons*/ , /*bCancel*/ , /*cOperatId*/ ,/*cToolBar*/,/*oModelAct*/)//"Superior"
EndIf

Return lRet


//--------------------------------------------------------------------
/*/{Protheus.doc} A94ExTrans()
Executa ExecView do MATA094 para o botão Transferencia de superior
@author Leonardo Quintania
@since 23/10/2013
@version 1.0
@return NIL
/*/
//--------------------------------------------------------------------
Function A94ExTrans()
Local lRet := .T.

cOperID:= OP_TRA

SAK->(dbSetOrder(1))
SAK->(MsSeek(xFilial("SAK")+SCR->CR_APROV))
If Empty(SAK->AK_APROSUP)
	Help(" ",1,"A097APSUP") //Para utilizar esta opção, o Aprovador deve ter um Aprovador Superior cadastrado.    
	lRet := .F.
Else
	FWExecView ("Aprovação de Documentos", "MATA094", MODEL_OPERATION_UPDATE ,/*oDlg*/ , {||.T.},/*bOk*/ ,/*nPercReducao*/ ,/*aEnableButtons*/ , /*bCancel*/ ,/*cOperatId*/,/*cToolBar*/,/*oModelAct*/)//"Superior"
EndIf

Return lRet

//--------------------------------------------------------------------
/*/{Protheus.doc} A94ExLiber()
Executa ExecView do MATA094 para o botão Liberação
@author Leonardo Quintania
@since 23/10/2013
@version 1.0
@return NIL
/*/
//--------------------------------------------------------------------
Function A94ExLiber()
Local lRet := .T.

cOperID:= OP_LIB

FWExecView ("Aprovação de Documentos", "MATA094", MODEL_OPERATION_UPDATE ,/*oDlg*/ , {||.T.},/*bOk*/ ,/*nPercReducao*/ ,/*aEnableButtons*/ , /*bCancel*/ , /*cOperatId*/ ,/*cToolBar*/,/*oModelAct*/)//"Superior"

Return lRet