#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWBROWSE.CH"
#INCLUDE "FWMVCDEF.CH"  
#INCLUDE "BIXPROFILE.CH"       

#DEFINE AREA			1
#DEFINE FACT	   		2
#DEFINE DIMENSION		3  
    
Static __aTable    
    
//-------------------------------------------------------------------
/*/{Protheus.doc} BIXOpenProfile
Define a estrutura da tabela do perfil de extração e realiza a criação, 
abertura e ajustes na estrutura do arquivo. 

@author  Valdiney V GOMES
@since   14/11/2013
/*/
//-------------------------------------------------------------------
Static Function BIXOpenProfile()   
	Local oProfile 		:= Nil   
	Local oInterval 	:= Nil 
	Local nTable		:= 1
	Local lMigrate		:= .F. 

	If ( __aTable == Nil )
		//-------------------------------------------------------------------
		// Lista de tabelas do perfil de extração. 
		//------------------------------------------------------------------- 
		__aTable := {}	 

		//-------------------------------------------------------------------
		// Cria a tabela de períodos. 
		//-------------------------------------------------------------------  
		oInterval	:= TBITable():New( "HRB", "HRB" ) 
	
		oInterval:addField( TBIField():New( "HRB_PROFIL" , "C", 06, 0 ))		
		oInterval:addField( TBIField():New( "HRB_FACT" 	 , "C", 03, 0 ))		
		oInterval:addField( TBIField():New( "HRB_INITIA" , "C", 50, 0 ))		
		oInterval:addField( TBIField():New( "HRB_FINAL"	 , "C", 50, 0))		
		oInterval:addIndex( TBIIndex():New( "HRB1", { "HRB_PROFIL", "HRB_FACT" }, .F.) )  
	
		aAdd( __aTable, oInterval )
	
		//-------------------------------------------------------------------
		// Cria a tabela do profile. 
		//------------------------------------------------------------------- 
		oProfile	:= TBITable():New( "HRC", "HRC" ) 
	
		oProfile:addField( TBIField():New( "HRC_ID" 	, "C", 06, 0 ))		
		oProfile:addField( TBIField():New( "HRC_TITLE" 	, "C", 50, 0 ))		
		oProfile:addField( TBIField():New( "HRC_AREA" 	, "M", 10, 0 ))		
		oProfile:addField( TBIField():New( "HRC_FACT"	, "M", 10, 0))	
		oProfile:addField( TBIField():New( "HRC_DIMEN"	, "M", 10, 0))
		oProfile:addField( TBIField():New( "HRC_TYPE"	, "N", 01, 0))
		oProfile:addIndex( TBIIndex():New( "HRC1", { "HRC_ID" }, .F.) )   
	    
		//-------------------------------------------------------------------
		// Identifica se deve realizar migração de dados. 
		//------------------------------------------------------------------- 
		lMigrate :=  ! ( oProfile:lExists() )			    
	    
		aAdd( __aTable, oProfile )
	EndIf 

	//-------------------------------------------------------------------
	// Abre a tabela. 
	//------------------------------------------------------------------- 
	For nTable := 1 To Len( __aTable ) 
		If ! ( __aTable[nTable]:lIsOpen() )
			__aTable[nTable]:ChkStruct()
			__aTable[nTable]:lOpen()
		EndIf
	Next nTable  
	
	//-------------------------------------------------------------------
	// Migra os dados da tabela para o banco de dados. 
	//------------------------------------------------------------------- 
	If ( lMigrate )
		BIXMigrate() 
	EndIf 	
Return .T.  

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXProfile
Monta o browse para manutenção do perfil de extração.

@author  Valdiney V GOMES
@since   07/11/2013
/*/
//-------------------------------------------------------------------
Function BIXProfile()
	Local oBrowse	:= Nil
	Local oColumn	:= Nil

	BIXOpenProfile()

	//-------------------------------------------------------------------
	// Monta a lista de perfis de extração. 
	//-------------------------------------------------------------------
  	DEFINE FWMBROWSE oBrowse ALIAS "HRC"
		oBrowse:SetDescription( STR0001 ) //"Cadastro de Perfis de Extracao"
		oBrowse:DisableDetails()
		
		ADD COLUMN oColumn DATA {|| HRC_ID } 		TITLE STR0002 OF oBrowse //"Perfil"
		ADD COLUMN oColumn DATA {|| HRC_TITLE } 	TITLE STR0003 OF oBrowse //"Descrição"
	ACTIVATE FWBROWSE oBrowse  
Return Nil       

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXProfile
Define as opções disponíveis no menu do perfil de extração.

@return aRotina Rotinas que serão exibidas no menu. 

@author  Valdiney V GOMES
@since   07/11/2013
/*/
//-------------------------------------------------------------------
Static Function MenuDef()
	Local aRotina := {}
	
	ADD OPTION aRotina TITLE STR0004 ACTION "VIEWDEF.BIXProfile" OPERATION 2 ACCESS 0 //"Visualizar"
	ADD OPTION aRotina TITLE STR0005 ACTION "VIEWDEF.BIXProfile" OPERATION 3 ACCESS 0 //"Incluir"
	ADD OPTION aRotina TITLE STR0006 ACTION "VIEWDEF.BIXProfile" OPERATION 4 ACCESS 0 //"Alterar"
	ADD OPTION aRotina TITLE STR0007 ACTION "VIEWDEF.BIXProfile" OPERATION 5 ACCESS 0 //"Excluir"
	ADD OPTION aRotina TITLE STR0041 ACTION "BIXGetDate" OPERATION 6 ACCESS 0 // "Executar Perfil" 
	ADD OPTION aRotina TITLE STR0056 ACTION "BIXTSAForm" OPERATION 3 ACCESS 0 // "Perfil Padrão Totvs Smart Analytics"
Return aRotina

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXProfile
Define o modelo de dados do perfil de extração.
  
@return oModel Modelo de dados do perfil de extração. 

@author  Valdiney V GOMES
@since   07/11/2013
/*/
//-------------------------------------------------------------------
Static Function ModelDef()
	Local oModel			:= MPFormModel():New( "BIXPROFILE", /*bPreValidacao*/, { | oModel | BIXModelValid( oModel ) }/*bPosValidacao*/, { | oModel | BIXCommitProfile( oModel ) } /*bCommit*/, /*bCancel*/ )
	Local oMainStruct 		:= Nil
	Local oAreaStruct		:= Nil
	Local oFactStruct		:= Nil
	Local oDimensionStruct	:= Nil
      
	//-------------------------------------------------------------------
	// Estrutura principal. 
	//-------------------------------------------------------------------
	oMainStruct := FWFormModelStruct():New()
	oMainStruct:AddTable("HRC",{"HRC_ID"}, STR0002) //"Perfil"             
	oMainStruct:AddIndex(1,"01","HRC_ID", STR0008 , "" , "" , .T. ) //"Código"
	oMainStruct:AddField(STR0008, STR0008, "HRC_ID"    , "C" ,06 , 0 , /*bValid*/, /*bWhen*/, /*aValues*/ , .T./*lObrigat*/, /*bInit*/, /*lKey*/, .T./*lNoUpd*/,/*lVirtual*/) //"Código"
	oMainStruct:AddField(STR0003, STR0003, "HRC_TITLE" 	, "C" ,50 , 0 , /*bValid*/, /*bWhen*/, /*aValues*/ , .T./*lObrigat*/, /*bInit*/,/*lKey*/, /*lNoUpd*/, /*lVirtual*/) //"Descrição"
	oMainStruct:AddField(STR0032, STR0033 + CRLF + STR0034, "HRC_TYPE" , "N" ,01 , 0 , /*bValid*/, /*bWhen*/, {1,2}/*aValues*/ , /*lObrigat*/, {||1}/*bInit*/,/*lKey*/, /*lNoUpd*/, /*lVirtual*/) //"Extração" ### "Define se o processo de extração será completo ou se somente dimensões" ### "cuja tabela origem teve atualizações gravadas no log de registro serão extraídas."
	oMainStruct:SetProperty( "HRC_ID", MODEL_FIELD_VALID, FwBuildFeature(1,"Eval( {|x,y,z| ExistChav('HRC', x:GetValue('HRC_ID') ) },a,b,c )") )
	oMainStruct:Activate()

	//-------------------------------------------------------------------
	// Estrutura do grid de áreas. 
	//-------------------------------------------------------------------
	oAreaStruct := FWFormModelStruct():New()
	oAreaStruct:AddTable("AREA",{"AREA_ID"},STR0009) 			//"Areas"             
	oAreaStruct:AddIndex(1,"01","AREA_ID","ID" , "" , "" , .T. ) //"ID"
	oAreaStruct:AddField("", STR0010, "AREA_MARK"    	, "L" ,01 , 0 , {||.T.}/*bValid*/, /*bWhen*/, /*aValues*/ , /*lObrigat*/, /*bInit*/, /*lKey*/, /*lNoUpd*/,/*lVirtual*/) //"Extrair"
	oAreaStruct:AddField("ID","ID", "AREA_ID" 		, "C" ,03 , 0 , /*bValid*/, /*bWhen*/, /*aValues*/ ,/*lObrigat*/, /*bInit*/,/*lKey*/, /*lNoUpd*/,   /*lVirtual*/) 
	oAreaStruct:AddField(STR0003, STR0003, "AREA_TITLE" 	, "C" ,40 , 0 , /*bValid*/, /*bWhen*/, /*aValues*/ ,/*lObrigat*/, /*bInit*/,/*lKey*/, /*lNoUpd*/,   /*lVirtual*/) //"Descrição"
	oAreaStruct:Activate()

	//-------------------------------------------------------------------
	// Estrutura do grid de fatos. 
	//-------------------------------------------------------------------
	oFactStruct := FWFormModelStruct():New()
	oFactStruct:AddTable("FACT",{"FACT_TABLE"},STR0016) //"Fatos"
	oFactStruct:AddIndex(1,"01","FACT_TABLE", STR0011, "" , "" , .T. ) //"Tabela"
	oFactStruct:AddField("", STR0010, "FACT_MARK"    	, "L" ,01 , 0 , {||.T.}/*bValid*/, /*bWhen*/, /*aValues*/ , /*lObrigat*/, /*bInit*/, /*lKey*/, /*lNoUpd*/,/*lVirtual*/) //"Extrair"
	oFactStruct:AddField(STR0011, STR0011, "FACT_TABLE"   	, "C" ,03 , 0 , /*bValid*/, /*bWhen*/, /*aValues*/ ,/*lObrigat*/, /*bInit*/,/*lKey*/, /*lNoUpd*/,   /*lVirtual*/) //"Tabela"
	oFactStruct:AddField(STR0012, STR0012, "FACT_TITLE" 	, "C" ,40 , 0 , /*bValid*/,/*bWhen*/, /*aValues*/ ,/*lObrigat*/, /*bInit*/,/*lKey*/, /*lNoUpd*/,   /*lVirtual*/) //"Fato" 
	oFactStruct:AddField(STR0013, STR0013, "FACT_FROM" 		, "C" ,50 , 0 , {|oModel, cId, xValue| BIXValidDate( oModel, cId, xValue ) } /*bValid*/, {|oModel, cId, xValue| BIXWhenPeriod( oModel, cId, xValue ) }/*bWhen*/, /*aValues*/ ,/*lObrigat*/, /*bInit*/,/*lKey*/, /*lNoUpd*/,   /*lVirtual*/) //"De"
	oFactStruct:AddField(STR0014, STR0014, "FACT_TO" 		, "C" ,50 , 0 , {|oModel, cId, xValue| BIXValidDate( oModel, cId, xValue ) } /*bValid*/, {|oModel, cId, xValue| BIXWhenPeriod( oModel, cId, xValue ) }/*bWhen*/, /*aValues*/ ,/*lObrigat*/, /*bInit*/,/*lKey*/, /*lNoUpd*/,   /*lVirtual*/) //"Até"
	oFactStruct:Activate()

	//-------------------------------------------------------------------
	// Estrutura do grid de dimensões. 
	//-------------------------------------------------------------------
	oDimensionStruct := FWFormModelStruct():New()
	oDimensionStruct:AddTable("DIMENSION",{"DIMENSION_TABLE"},STR0017) //"Dimensões"
	oDimensionStruct:AddIndex(1,"01","DIMENSION_TABLE", STR0011, "" , "" , .T. ) //"Tabela"
	oDimensionStruct:AddField("", STR0010, "DIMENSION_MARK"    , "L" ,01 , 0 , {||.T.}/*bValid*/, /*bWhen*/, /*aValues*/ , /*lObrigat*/, /*bInit*/, /*lKey*/, /*lNoUpd*/,/*lVirtual*/) //"Extrair"
	oDimensionStruct:AddField(STR0011, STR0011, "DIMENSION_TABLE"   , "C" ,03 , 0 , /*bValid*/, /*bWhen*/, /*aValues*/ ,/*lObrigat*/, /*bInit*/,/*lKey*/, /*lNoUpd*/,   /*lVirtual*/) //"Tabela"
	oDimensionStruct:AddField(STR0015, STR0015, "DIMENSION_TITLE"   , "C" ,40 , 0 , /*bValid*/, /*bWhen*/, /*aValues*/ ,/*lObrigat*/, /*bInit*/,/*lKey*/, /*lNoUpd*/,   /*lVirtual*/) //"Dimensão"
	oDimensionStruct:AddField(STR0039, STR0039, "DIMENSION_PROTHEUS", "C" ,03 , 0 , /*bValid*/, /*bWhen*/, /*aValues*/ ,/*lObrigat*/, /*bInit*/,/*lKey*/, /*lNoUpd*/, /*lVirtual*/) //"Entidade"
	oDimensionStruct:Activate()
	
 
	//-------------------------------------------------------------------
	// Estrutura do modelos de dados. 
	//-------------------------------------------------------------------
	oModel:AddFields( "MODEL_MAIN", /*cOwner*/, oMainStruct, /*bLinePre*/, /*bLinePost*/, /*bPreVal*/, /*bPosVal*/, /*bLoad*/)
	oModel:AddGrid( "MODEL_AREA"		, "MODEL_MAIN", oAreaStruct, /*bLinePre*/, /*bLinePost*/, /*bPreVal*/, /*bPosVal*/, {||{}}/*bLoad*/ )
	oModel:AddGrid( "MODEL_FACT"		, "MODEL_MAIN", oFactStruct, /*bLinePre*/, /*bLinePost*/, /*bPreVal*/, { |oModel, nLine| BIXValidFactPeriod( oModel ) } /*bPosVal*/, {||{}}/*bLoad*/)
	oModel:AddGrid( "MODEL_DIMENSION"	, "MODEL_MAIN", oDimensionStruct, /*bLinePre*/, /*bLinePost*/, /*bPreVal*/, /*bPosVal*/, {||{}}/*bLoad*/ )

    //-------------------------------------------------------------------
	// Chave primária da tabela principal do modelo. 
	//-------------------------------------------------------------------
	oModel:SetPrimaryKey( { "HRC_ID" } ) 
	
	//-------------------------------------------------------------------
	// Descrição dos modelos de dados. 
	//-------------------------------------------------------------------	
	oModel:SetDescription( STR0018 ) //"Perfil de Extração"
	oModel:GetModel( "MODEL_AREA" ):SetDescription( STR0019 ) //"Area"
	oModel:GetModel( "MODEL_FACT" ):SetDescription( STR0012 ) //"Fato"
	oModel:GetModel( "MODEL_DIMENSION" ):SetDescription( STR0015 ) //"Dimensão"   
     
	//-------------------------------------------------------------------
	// Bloqueio de inclusão nos grids. 
	//-------------------------------------------------------------------
	oModel:GetModel( "MODEL_AREA" ):SetNoInsertLine() 
	oModel:GetModel( "MODEL_FACT" ):SetNoInsertLine()
	oModel:GetModel( "MODEL_DIMENSION" ):SetNoInsertLine()

	//-------------------------------------------------------------------
	// Bloqueio de deleção nos grids. 
	//-------------------------------------------------------------------	
	oModel:GetModel( "MODEL_AREA" ):SetNoDeleteLine() 
	oModel:GetModel( "MODEL_FACT" ):SetNoDeleteLine()
	oModel:GetModel( "MODEL_DIMENSION" ):SetNoDeleteLine()

	//-------------------------------------------------------------------
	// Carga dos grids na ativação do modelo de dados. 
	//-------------------------------------------------------------------	
	oModel:SetActivate( { |oModel| BIXLoadArea( oModel ),  BIXLoadFact( oModel ), BIXLoadDimension( oModel ), oModel:lModify := .F. } )
Return oModel

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXProfile
Define a interface do perfil de extração.
  
@return oView Interface do perfil de extração. 

@author  Valdiney V GOMES
@since   07/11/2013
/*/
//-------------------------------------------------------------------
Static Function ViewDef()
	Local oView 				:= FWFormView():New()
	Local oModel 				:= FWLoadModel( "BIXPROFILE" )
	Local oMainStruct	   		:= oModel:GetModel("MODEL_MAIN"):GetStruct()
	Local oAreaStruct 	   		:= oModel:GetModel("MODEL_AREA"):GetStruct()
	Local oFactStruct	   		:= oModel:GetModel("MODEL_FACT"):GetStruct()
	Local oDimensionStruct		:= oModel:GetModel("MODEL_DIMENSION"):GetStruct()
	Local oViewMainStruct		:= Nil
	Local oViewAreaStruct		:= Nil
	Local oViewFactStruct		:= Nil
	Local oViewDimensionStruct	:= Nil
	Local oPanel				:= Nil
	Local oPanel2				:= Nil
	
	//-------------------------------------------------------------------
	// Estrutura principal. 
	//-------------------------------------------------------------------
	oViewMainStruct	:= FWFormViewStruct():New()
	oViewMainStruct:AddField("HRC_ID"  	,"01",oMainStruct:GetProperty("HRC_ID"  	,MODEL_FIELD_TITULO),oMainStruct:GetProperty("HRC_ID" 		,MODEL_FIELD_TOOLTIP), /*aHelp*/ ,"C" ,/*cPicture*/,/*bPictVar*/,/*cLookUp*/,/*lCanChange*/,/*cFolder*/,/*cGroup*/,/*aComboValues*/,/*nMaxLenCombo*/,/*cIniBrow*/)
	oViewMainStruct:AddField("HRC_TITLE"    ,"02",oMainStruct:GetProperty("HRC_TITLE"   ,MODEL_FIELD_TITULO),oMainStruct:GetProperty("HRC_TITLE" 	,MODEL_FIELD_TOOLTIP), /*aHelp*/ ,"C" ,/*cPicture*/,/*bPictVar*/,/*cLookUp*/,/*lCanChange*/,/*cFolder*/,/*cGroup*/,/*aComboValues*/,/*nMaxLenCombo*/,/*cIniBrow*/)
	oViewMainStruct:AddField("HRC_TYPE"     ,"03",oMainStruct:GetProperty("HRC_TYPE"    ,MODEL_FIELD_TITULO),oMainStruct:GetProperty("HRC_TYPE" 	,MODEL_FIELD_TOOLTIP), /*aHelp*/ ,"N" ,/*cPicture*/,/*bPictVar*/,/*cLookUp*/,/*lCanChange*/,/*cFolder*/,/*cGroup*/,{"1=Completa", "2=Condicional"}/*aComboValues*/,/*nMaxLenCombo*/,/*cIniBrow*/)
	oViewMainStruct:Activate()       
      
	//-------------------------------------------------------------------
	// Estrutura do grid de áreas. 
	//-------------------------------------------------------------------
	oViewAreaStruct	:= FWFormViewStruct():New()
	oViewAreaStruct:AddField("AREA_MARK"  	,"01",oAreaStruct:GetProperty("AREA_MARK"  ,MODEL_FIELD_TITULO),oAreaStruct:GetProperty("AREA_MARK" ,MODEL_FIELD_TOOLTIP), /*aHelp*/ ,"L" ,/*cPicture*/,/*bPictVar*/,/*cLookUp*/,/*lCanChange*/,/*cFolder*/,/*cGroup*/,/*aComboValues*/,/*nMaxLenCombo*/,/*cIniBrow*/)
	oViewAreaStruct:AddField("AREA_ID"    	,"02",oAreaStruct:GetProperty("AREA_ID"      ,MODEL_FIELD_TITULO),oAreaStruct:GetProperty("AREA_ID"     ,MODEL_FIELD_TOOLTIP), /*aHelp*/ ,"C" ,/*cPicture*/,/*bPictVar*/,/*cLookUp*/,.F./*lCanChange*/,/*cFolder*/,/*cGroup*/,/*aComboValues*/,/*nMaxLenCombo*/,/*cIniBrow*/)
	oViewAreaStruct:AddField("AREA_TITLE"   ,"03",oAreaStruct:GetProperty("AREA_TITLE"    ,MODEL_FIELD_TITULO),oAreaStruct:GetProperty("AREA_TITLE"   ,MODEL_FIELD_TOOLTIP), /*aHelp*/ ,"C" ,/*cPicture*/,/*bPictVar*/,/*cLookUp*/,.F./*lCanChange*/,/*cFolder*/,/*cGroup*/,/*aComboValues*/,/*nMaxLenCombo*/,/*cIniBrow*/)
	oViewAreaStruct:Activate()    
	
	//-------------------------------------------------------------------
	// Estrutura do grid de fatos. 
	//-------------------------------------------------------------------	   
	oViewFactStruct	:= FWFormViewStruct():New()
	oViewFactStruct:AddField("FACT_MARK"   ,"01",oFactStruct:GetProperty("FACT_MARK"    ,MODEL_FIELD_TITULO),oFactStruct:GetProperty("FACT_MARK"  ,MODEL_FIELD_TOOLTIP), /*aHelp*/ ,"L" ,/*cPicture*/,/*bPictVar*/,/*cLookUp*/,/*lCanChange*/,/*cFolder*/,/*cGroup*/,/*aComboValues*/,/*nMaxLenCombo*/,/*cIniBrow*/)
   	oViewFactStruct:AddField("FACT_TABLE"  ,"02",oFactStruct:GetProperty("FACT_TABLE"    ,MODEL_FIELD_TITULO),oFactStruct:GetProperty("FACT_TABLE"  ,MODEL_FIELD_TOOLTIP), /*aHelp*/ ,"C" ,/*cPicture*/,/*bPictVar*/,/*cLookUp*/,.F./*lCanChange*/,/*cFolder*/,/*cGroup*/,/*aComboValues*/,/*nMaxLenCombo*/,/*cIniBrow*/)
   	oViewFactStruct:AddField("FACT_TITLE"  ,"03",oFactStruct:GetProperty("FACT_TITLE"      ,MODEL_FIELD_TITULO),oFactStruct:GetProperty("FACT_TITLE"    ,MODEL_FIELD_TOOLTIP), /*aHelp*/ ,"C" ,/*cPicture*/,/*bPictVar*/,/*cLookUp*/,.F./*lCanChange*/,/*cFolder*/,/*cGroup*/,/*aComboValues*/,/*nMaxLenCombo*/,/*cIniBrow*/)
  	oViewFactStruct:AddField("FACT_FROM"   ,"04",oFactStruct:GetProperty("FACT_FROM"    ,MODEL_FIELD_TITULO),oFactStruct:GetProperty("FACT_FROM"  ,MODEL_FIELD_TOOLTIP), /*aHelp*/ ,"C" ,/*cPicture*/,/*bPictVar*/, /*cLookUp*/,/*lCanChange*/,/*cFolder*/,/*cGroup*/,/*aComboValues*/,/*nMaxLenCombo*/,/*cIniBrow*/)
  	oViewFactStruct:AddField("FACT_TO"     ,"05",oFactStruct:GetProperty("FACT_TO"       ,MODEL_FIELD_TITULO),oFactStruct:GetProperty("FACT_TO"     ,MODEL_FIELD_TOOLTIP), /*aHelp*/ ,"C" ,/*cPicture*/,/*bPictVar*/, /*cLookUp*/,/*lCanChange*/,/*cFolder*/,/*cGroup*/,/*aComboValues*/,/*nMaxLenCombo*/,/*cIniBrow*/)
	oViewFactStruct:Activate()
	             
	//-------------------------------------------------------------------
	// Estrutura do grid de dimensões. 
	//-------------------------------------------------------------------	      
	oViewDimensionStruct:= FWFormViewStruct():New()
	oViewDimensionStruct:AddField("DIMENSION_MARK"   	,"01",oDimensionStruct:GetProperty("DIMENSION_MARK"    ,MODEL_FIELD_TITULO),oDimensionStruct:GetProperty("DIMENSION_MARK"    ,MODEL_FIELD_TOOLTIP), /*aHelp*/ ,"L" ,/*cPicture*/,/*bPictVar*/,/*cLookUp*/,/*lCanChange*/,/*cFolder*/,/*cGroup*/,/*aComboValues*/,/*nMaxLenCombo*/,/*cIniBrow*/)
   	oViewDimensionStruct:AddField("DIMENSION_TABLE"  	,"02",oDimensionStruct:GetProperty("DIMENSION_TABLE"    ,MODEL_FIELD_TITULO),oDimensionStruct:GetProperty("DIMENSION_TABLE"    ,MODEL_FIELD_TOOLTIP), /*aHelp*/ ,"C" ,/*cPicture*/,/*bPictVar*/,/*cLookUp*/,.F./*lCanChange*/,/*cFolder*/,/*cGroup*/,/*aComboValues*/,/*nMaxLenCombo*/,/*cIniBrow*/)
   	oViewDimensionStruct:AddField("DIMENSION_TITLE" 	,"03",oDimensionStruct:GetProperty("DIMENSION_TITLE"  ,MODEL_FIELD_TITULO),oDimensionStruct:GetProperty("DIMENSION_TITLE"  ,MODEL_FIELD_TOOLTIP), /*aHelp*/ ,"C" ,/*cPicture*/,/*bPictVar*/,/*cLookUp*/,.F./*lCanChange*/,/*cFolder*/,/*cGroup*/,/*aComboValues*/,/*nMaxLenCombo*/,/*cIniBrow*/)
   	oViewDimensionStruct:AddField("DIMENSION_PROTHEUS" 	,"04",oDimensionStruct:GetProperty("DIMENSION_PROTHEUS"  ,MODEL_FIELD_TITULO),oDimensionStruct:GetProperty("DIMENSION_TITLE"  ,MODEL_FIELD_TOOLTIP), /*aHelp*/ ,"C" ,/*cPicture*/,/*bPictVar*/,/*cLookUp*/,.F./*lCanChange*/,/*cFolder*/,/*cGroup*/,/*aComboValues*/,/*nMaxLenCombo*/,/*cIniBrow*/)
	oViewDimensionStruct:Activate() 

	//-------------------------------------------------------------------
	// Modelo utilizado pela camada de visualização. 
	//-------------------------------------------------------------------		 	 
	oView:SetModel( oModel )

	//-------------------------------------------------------------------
	// Estrutura da camada de visualização. 
	//------------------------------------------------------------------
	oView:AddField( "VIEW_MAIN"		, oViewMainStruct	   	, "MODEL_MAIN" )
	oView:AddGrid( "VIEW_AREA"		, oViewAreaStruct		, "MODEL_AREA" )  
	oView:AddGrid( "VIEW_FACT"		, oViewFactStruct		, "MODEL_FACT" )
	oView:AddGrid( "VIEW_DIMENSION"	, oViewDimensionStruct	, "MODEL_DIMENSION" )
    
   	//-------------------------------------------------------------------
	// Definição de uma tela de Marcar Tudo 
	//-------------------------------------------------------------------
    oView:AddOtherObject("PANEL", {|oPanel| BIXMarkTudo( oPanel, oView )}) 
    oView:AddOtherObject("PANEL2", {|oPanel2| BIXMarkArea( oPanel2, oView)})
      
	//-------------------------------------------------------------------
	// Definição da tela para a disposição dos componentes. 
	//-------------------------------------------------------------------
	oView:CreateHorizontalBox( "SUPERIOR", 15 )
	oView:CreateHorizontalBox( "INFERIOR", 85 )  
	oView:CreateVerticalBox( "INFERIOR_ESQUERDO", 25, "INFERIOR" )
	oView:CreateVerticalBox( "INFERIOR_CENTRAL" , 50, "INFERIOR" )	
	oView:CreateVerticalBox( "INFERIOR_DIREITO" , 25, "INFERIOR" )
	oView:CreateHorizontalBox( "INF_DIREITO1"	, 96, "INFERIOR_DIREITO" )
	oView:CreateHorizontalBox( "INF_DIREITO2"	, 04, "INFERIOR_DIREITO" )
	oView:CreateHorizontalBox( "INF_ESQUERDO1"	, 96, "INFERIOR_ESQUERDO" )
	oView:CreateHorizontalBox( "INF_ESQUERDO2"	, 04, "INFERIOR_ESQUERDO" )
	oView:CreateHorizontalBox( "INF_CENTRAL1"	, 96, "INFERIOR_CENTRAL" )
	oView:CreateHorizontalBox( "INF_CENTRAL2"	, 04, "INFERIOR_CENTRAL" )
		
                          
	//-------------------------------------------------------------------
	// Posicionamento dos componentes em tela. 
	//-------------------------------------------------------------------
	oView:SetOwnerView( "VIEW_MAIN" , "SUPERIOR" )
	oView:SetOwnerView( "VIEW_AREA"	, "INF_ESQUERDO1" )     
	oView:SetOwnerView( "VIEW_FACT"	, "INF_CENTRAL1" )   
	oView:SetOwnerView( "VIEW_DIMENSION", "INF_DIREITO1" )  
	oView:SetOwnerView( "PANEL", "INF_DIREITO2" )
	oView:SetOwnerView( "PANEL2", "INF_ESQUERDO2" )
	           
	//-------------------------------------------------------------------
	// Títulos das sessões. 
	//-------------------------------------------------------------------	
	oView:EnableTitleView("VIEW_MAIN"		, STR0002 ) //"Perfil"
	oView:EnableTitleView("VIEW_AREA"		, STR0009 ) //"Áreas"
	oView:EnableTitleView("VIEW_FACT"		, STR0016 )	//"Fatos"
	oView:EnableTitleView("VIEW_DIMENSION"	, STR0017 ) //"Dimensões"
	
	//-------------------------------------------------------------------
	// Ação do combo extrair. 
	//-------------------------------------------------------------------   
    oView:SetFieldAction( "AREA_MARK"  , { |oView, cIDView, cField, xValue| BIXAreaAction( oView, cIDView, cField, xValue ) } )
    oView:SetFieldAction( "FACT_MARK"  , { |oView, cIDView, cField, xValue| BIXFactAction( oView, cIDView, cField, xValue ) } )   
    oView:SetFieldAction( "DIMENSION_MARK"  , { |oView, cIDView, cField, xValue| BIXDimensionAction( oView, cIDView, cField, xValue ) } )  
    
 	//-------------------------------------------------------------------
	// Ação do botão confirmar. 
	//-------------------------------------------------------------------    
    oView:SetCloseOnOk( { || .T. } )
Return oView                                                 
                 
//-------------------------------------------------------------------
/*/{Protheus.doc} BIXLoadArea
Carrega o conteúdo da lista de áreas com base na relação definida 
no fonte BIXModelagem. 

@param oModel Objeto do modelo de dados do perfil de extração. 

@author  Valdiney V GOMES
@since   07/11/2013
/*/
//-------------------------------------------------------------------
Static Function BIXLoadArea( oModel )    
	Local oModelArea	:= oModel:GetModel("MODEL_AREA")
	Local aAreas 		:= BIXGetAreas() 
	Local cAreas		:= ""  
	Local nArea			:= 1  
	Local nOperation	:= oModel:GetOperation() 
	Local lMarked		:= .T. 	
	Local lAddLine		:= .F. 

	//-------------------------------------------------------------------
	// Ordena por ID. 
	//-------------------------------------------------------------------       
	aSort( aAreas,,, {|x,y| AllTrim( Upper(x[1]) ) < AllTrim( Upper(y[1]) ) })  
       
    //-------------------------------------------------------------------
	// Recupera os dados da área do perfil. 
	//-------------------------------------------------------------------  
	If ! ( nOperation == MODEL_OPERATION_INSERT )  
		cAreas	:= HRC->HRC_AREA  
	EndIf 

	//-------------------------------------------------------------------
	// Preenche o grid de áreas. 
	//-------------------------------------------------------------------
	For nArea := 1 To Len( aAreas )  
		If ( lAddLine )
			oModelArea:AddLine(.T.)    
			oModelArea:GoLine( oModelArea:Length() ) 
		EndIf
			
		If !( nOperation == MODEL_OPERATION_INSERT ) 
	 		lMarked := ( AllTrim( aAreas[nArea][1] ) $ cAreas )
	 	EndIf   	
 		 
 		If !( nOperation == MODEL_OPERATION_DELETE )  
 			oModelArea:LoadValue( "AREA_MARK"  	, lMarked )  
			oModelArea:LoadValue( "AREA_ID"	   	, aAreas[nArea][1] )
			oModelArea:LoadValue( "AREA_TITLE"	, aAreas[nArea][3] )    
 		Else
 			oModelArea:ForceValue( "AREA_MARK"  , lMarked )  
			oModelArea:ForceValue( "AREA_ID"	, aAreas[nArea][1] )
			oModelArea:ForceValue( "AREA_TITLE"	, aAreas[nArea][3] )  			
 		EndIf  
 		
 		lAddLine := .T. 				                                     		  
	Next nArea 
	
    //-------------------------------------------------------------------
	// Restaura propriedades do modelo. 
	//------------------------------------------------------------------- 	
	oModelArea:GoLine(1)
Return .T.  
        
//-------------------------------------------------------------------
/*/{Protheus.doc} BIXLoadFact
Carrega o conteúdo da lista de fatos com base na relação definida 
no fonte BIXModelagem. 

@param oModel Objeto do modelo de dados do perfil de extração. 

@author  Valdiney V GOMES
@since   07/11/2013
/*/
//-------------------------------------------------------------------
Static Function BIXLoadFact( oModel )  
	Local oModelFact	:= oModel:GetModel("MODEL_FACT")
	Local aFacts 		:= BIXGetFato() 
	Local aMarkedFacts	:= {}  
	Local cFacts		:= ""  
	Local cFrom			:= ""
	Local cTo	      	:= ""
	Local nFact			:= 1
	Local nOperation	:= oModel:GetOperation()  
	Local nAt			:= 0
	Local lMarked		:= .T.  
	Local lInsert		:= .F. 
	Local lAddLine		:= .F. 
 
 	//-------------------------------------------------------------------
	// Ordena por descrição. 
	//-------------------------------------------------------------------            
	aSort( aFacts,,, {|x,y| AllTrim( Upper(x[3]) ) < AllTrim( Upper(y[3]) ) }) 
  
    //-------------------------------------------------------------------
	// Recupera os dados da fato do perfil. 
	//-------------------------------------------------------------------  
	If ! ( nOperation == MODEL_OPERATION_INSERT )  
		cFacts	:= HRC->HRC_FACT  
	EndIf 
            
 	//-------------------------------------------------------------------
	// Recupera todos as fatos selecionados. 
	//-------------------------------------------------------------------    
	aMarkedFacts := aBIToken( cFacts, "|" )
   
	//-------------------------------------------------------------------
	// Preenche o grid de fatos. 
	//-------------------------------------------------------------------
	For nFact := 1 To Len( aFacts ) 
		If ( lAddLine )
			oModelFact:AddLine(.T.) 
			oModelFact:GoLine( oModelFact:Length() )
		EndIf  
	 
		//-------------------------------------------------------------------
		// Verifica se a fato pode ser exibida. 
		//-------------------------------------------------------------------
		If ( Len( aFacts[nFact] ) >= 4 ) .And. !( aFacts[nFact][4] ) 
			lAddLine := .F.
			Loop 
		EndIf 

  		//-------------------------------------------------------------------
		// Verifica se a fato deve ser exibida selecionada.   
		//-------------------------------------------------------------------
		If !( nOperation == MODEL_OPERATION_INSERT ) 
	 		lMarked := ( AllTrim( aFacts[nFact][1] ) $ cFacts )
	 	EndIf  
	   	 
	  	cFrom 	:= ""
	 	cTo 	:= ""
	   			 	                                                	 	   
	 	If ( lMarked )      
	 		nAt 	:= aScan( aMarkedFacts, {|x| aFacts[nFact][1] $ x } )

	 		If ( nAt > 0 )
 				//-------------------------------------------------------------------
				// Recupera o intervalo da tabela adicional. 
				//------------------------------------------------------------------- 
 				If ( HRB->( DBSeek( oModel:GetValue( "MODEL_MAIN", "HRC_ID" ) + aFacts[nFact][1] ) ) )   
 					cFrom	:= AllTrim( HRB->HRB_INITIA )
 					cTo  	:= AllTrim( HRB->HRB_FINAL )
 				EndIf 
	 		EndIf 
	 	EndIf	 	 	 	   
		
		If !( nOperation == MODEL_OPERATION_DELETE )   
	  		oModelFact:LoadValue( "FACT_MARK"  , lMarked )
			oModelFact:LoadValue( "FACT_TABLE" , aFacts[nFact][1] )
			oModelFact:LoadValue( "FACT_TITLE"	, aFacts[nFact][3] )
			oModelFact:LoadValue( "FACT_FROM"	, cFrom ) 
			oModelFact:LoadValue( "FACT_TO"		, cTo )
		Else
			oModelFact:ForceValue( "FACT_MARK"  , lMarked )
			oModelFact:ForceValue( "FACT_TABLE" , aFacts[nFact][1] )
			oModelFact:ForceValue( "FACT_TITLE"	, aFacts[nFact][3] )
			oModelFact:ForceValue( "FACT_FROM"	, cFrom ) 
			oModelFact:ForceValue( "FACT_TO"	, cTo )	
		EndIf 
		
		lAddLine := .T.  		
	Next nFact 
	
    //-------------------------------------------------------------------
	// Restaura propriedades do modelo. 
	//------------------------------------------------------------------- 	    
	oModelFact:GoLine(1) 
Return .T.
     
//-------------------------------------------------------------------
/*/{Protheus.doc} BIXLoadDimension
Carrega o conteúdo da lista de dimensões com base na relação definida 
no fonte BIXModelagem. 

@param oModel Objeto do modelo de dados do perfil de extração. 

@author  Valdiney V GOMES
@since   07/11/2013
/*/
//-------------------------------------------------------------------
Static Function BIXLoadDimension( oModel, oView )
	Local oModelDimension	:= oModel:GetModel("MODEL_DIMENSION")
	Local aDimensions 		:= BIXGetDimensao()
	Local cDimensions			:= "" 
	Local cTable				:= ""
	Local nDimension			:= 1
	Local nOperation			:= oModel:GetOperation()   
	Local lMarked	   			:= .T.  
	Local lAddLine			:= .F.
    //-------------------------------------------------------------------
	// Ordena por descrição. 
	//-------------------------------------------------------------------       
	aSort( aDimensions,,, {|x,y| AllTrim( Upper(x[3]) ) < AllTrim( Upper(y[3]) ) })
       
 	//-------------------------------------------------------------------
	// Recupera os dados da dimensão do perfil. 
	//-------------------------------------------------------------------  
	If ! ( nOperation == MODEL_OPERATION_INSERT )  
		cDimensions	:= HRC->HRC_DIMEN  
	EndIf  
	
	//-------------------------------------------------------------------
	// Preenche o grid de dimensões. 
	//-------------------------------------------------------------------
	For nDimension := 1 To Len( aDimensions )  
		If ( lAddLine )  
			oModelDimension:AddLine(.T.) 
			oModelDimension:GoLine( oModelDimension:Length() ) 
		EndIf  
	
		//-------------------------------------------------------------------
		// Verifica se a dimensão pode ser exibida. 
		//-------------------------------------------------------------------
		If ( Len( aDimensions[nDimension] ) >= 5 ) .And. !( aDimensions[nDimension][5] )    
			lAddLine := .F.
			Loop 
		EndIf 

  		//-------------------------------------------------------------------
		// Verifica se a dimensão deve ser exibida selecionada.   
		//-------------------------------------------------------------------		  		
		If !( nOperation == MODEL_OPERATION_INSERT ) 
	 		lMarked := ( AllTrim( aDimensions[nDimension][1] ) $ cDimensions )
	 	EndIf  
           
        cTable := If( aDimensions[nDimension][4] == Nil .Or. aDimensions[nDimension][4] == "BIX", "", aDimensions[nDimension][4] )

		If !( nOperation == MODEL_OPERATION_DELETE ) 
			oModelDimension:LoadValue( "DIMENSION_MARK"  	, lMarked )
			oModelDimension:LoadValue( "DIMENSION_TABLE" 	, aDimensions[nDimension][1] )
	   		oModelDimension:LoadValue( "DIMENSION_TITLE"	, aDimensions[nDimension][3] )
	   		oModelDimension:LoadValue( "DIMENSION_PROTHEUS"	, cTable )	
   		Else
		 	oModelDimension:ForceValue( "DIMENSION_MARK"  	, lMarked )
			oModelDimension:ForceValue( "DIMENSION_TABLE" 	, aDimensions[nDimension][1] )
	   		oModelDimension:ForceValue( "DIMENSION_TITLE"	, aDimensions[nDimension][3] ) 
	   		oModelDimension:ForceValue( "DIMENSION_PROTHEUS", cTable )	   		
   		EndIf    
   		
   	 	lAddLine := .T. 	
	Next nFact  
	
    //-------------------------------------------------------------------
	// Restaura propriedades do modelo. 
	//------------------------------------------------------------------- 		
	oModelDimension:GoLine(1)
Return .T.      
   
//-------------------------------------------------------------------
/*/{Protheus.doc} BIXAreaAction
Realiza a marcação ou desmarcação dos itens das listas de áreas e reflete
a opção para as listas de fatos e dimensões de acordo com o relacionamento
definido no fonte BIXModelagem. 

@param oView	Objeto visual. 
@param cIDView	Identificador do objeto visual. 
@param cField	Identificador do campo do objeto visual. 
@param xValue	Valor do campo do objeto visual. 
@param xEntity	Entidade ou lista de entidades a serem alteradas. 

@author  Valdiney V GOMES
@since   07/11/2013
/*/
//-------------------------------------------------------------------
Static Function BIXAreaAction( oView, cIDView, cField, xValue, xEntity )                           
	Local oModelArea	:= oView:oModel:GetModel( "MODEL_AREA" ) 
	Local oModelFact 	:= oView:oModel:GetModel( "MODEL_FACT" )   
    Local aFacts		:= {} 
    Local nEntity		:= 1   
	Local nPosition		:= 0  
  
   	Default cIDView		:= ""
   	Default cField		:= ""
   	Default xValue		:= ""
  	Default xEntity		:= oModelArea:GetValue("AREA_ID")        

  	//-------------------------------------------------------------------
	// Seleciona as fatos filhas da área. 
	//-------------------------------------------------------------------  
	aFacts		:= BIXGetRelation( xEntity, AREA, FACT ) 
	nPosition	:= oModelFact:GetLine()   

	For nEntity := 1 To Len( aFacts ) 
		If ( oModelFact:SeekLine( {{ "FACT_TABLE",aFacts[nEntity] }} ) )
	 		oModelFact:SetValue( "FACT_MARK", xValue )  
			
			If ! ( xValue )
				oModelFact:LoadValue( "FACT_FROM", "" ) 
				oModelFact:LoadValue( "FACT_TO", "" )   
			EndIf
	   	EndIf 
	Next nEntity
	
	oModelFact:GoLine( nPosition )  
	
  	//-------------------------------------------------------------------
	// Seleciona as dimensões filhas das fatos que são filhas da área. 
	//-------------------------------------------------------------------  
    BIXFactAction( oView, cIDView, cField, xValue, aFacts )
             
	//-------------------------------------------------------------------
	// Atualiza a interface. 
	//-------------------------------------------------------------------  
	oView:Refresh("VIEW_FACT") 
Return .T.  
 
//-------------------------------------------------------------------
/*/{Protheus.doc} BIXFactAction
Realiza a marcação ou desmarcação dos itens da lista de fatos e a
validação da opção escolhida de acordo. Reflete a opção para a lista 
de dimensões de acordo com o relacionamento definido no fonte BIXModelagem. 

@param oView	Objeto visual. 
@param cIDView	Identificador do objeto visual. 
@param cField	Identificador do campo do objeto visual. 
@param xValue	Valor do campo do objeto visual. 
@param xEntity	Entidade ou lista de entidades a serem alteradas. 

@author  Valdiney V GOMES
@since   07/11/2013
/*/
//-------------------------------------------------------------------
Static Function BIXFactAction( oView, cIDView, cField, xValue, xEntity )
	Local oModelArea		:= oView:oModel:GetModel( "MODEL_AREA" )                            
	Local oModelFact 		:= oView:oModel:GetModel( "MODEL_FACT" )   
	Local oModelDimension 	:= oView:oModel:GetModel( "MODEL_DIMENSION" )     
	Local aMarkedFacts		:= {} 
	Local cDimension		:= ""
	Local aSharedDimensions	:= ""
	Local nEntity			:= 1  
	Local nPosition			:= 0  
	Local lHasFather		:= .F.	
 
   	Default cIDView			:= ""
   	Default cField			:= ""
   	Default xValue			:= ""      
	Default xEntity			:= oModelFact:GetValue("FACT_TABLE")  
     
  	//-------------------------------------------------------------------
	// Identifica se deve marcar ou desmarcar as dimensões. 
	//-------------------------------------------------------------------  
	lHasFather := ( Valtype( xEntity ) == "A" )

  	//-------------------------------------------------------------------
	// Identifica se deve marcar ou desmarcar as dimensões. 
	//-------------------------------------------------------------------  
   	If ( xValue ) 
   		//-------------------------------------------------------------------
   		// Identifica se alguma área do qual a fato é filha está marcada. 
		//-------------------------------------------------------------------      
   		If ! ( lHasFather )
	   		aAreas		:= BIXGetRelation( xEntity, FACT, AREA )  
	   		nPosition	:= oModelArea:GetLine()  
	   		              
			For nEntity := 1 To Len( aAreas ) 
				If ( oModelArea:SeekLine( {{ "AREA_ID", aAreas[nEntity] }} ) )
			   		If ( oModelArea:GetValue("AREA_MARK") ) 
						lHasFather := .T. 
						Exit   
					Else
						If ( MsgYesNo( STR0035 + CRLF + STR0036 ) ) //"A área da qual esta fato pertence não foi incluída no perfil de extração."###"Deseja selecionar a área da fato?"       
							oModelArea:LoadValue( "AREA_MARK", .T. ) 
							lHasFather := .T.  
							Exit
						EndIf 
				    EndIf 
			   	EndIf 
			Next nEntity  
			
			oModelArea:GoLine( nPosition )
		EndIf
		
	  	//-------------------------------------------------------------------
		// Identifica se a dimensão é filha de alguma fato selecionada. 
		//------------------------------------------------------------------- 
		If ( lHasFather )    
    		aDimensions	:= BIXGetRelation( xEntity , FACT, DIMENSION )
			nPosition	:= oModelDimension:GetLine()  

			For nEntity := 1 To Len( aDimensions ) 
				If ( oModelDimension:SeekLine( {{ "DIMENSION_TABLE",aDimensions[nEntity] }} ) )
                	oModelDimension:SetValue( "DIMENSION_MARK", xValue )  
			   	EndIf 
			Next nEntity
             
			oModelDimension:GoLine( nPosition ) 
			  
			//-------------------------------------------------------------------
			// Atualiza a interface. 
			//-------------------------------------------------------------------   
			oView:Refresh("VIEW_AREA")
			oView:Refresh("VIEW_DIMENSION")
		Else	
			MsgInfo( STR0020 ) //"A fato não pode ser incluída no perfil de extração pois não está relacionada com nenhuma área selecionada."
			//-------------------------------------------------------------------
			// Inverte a marcação do campo. 
			//-------------------------------------------------------------------   
			oModelFact:SetValue( "FACT_MARK", ! xValue )  
			   
			//-------------------------------------------------------------------
			// Atualiza a interface. 
			//-------------------------------------------------------------------   
			oView:Refresh("VIEW_FACT") 
		EndIf    
	Else  
		If !( lHasFather )
			//-------------------------------------------------------------------
			// Remove a configuração de períodos do fato.
			//-------------------------------------------------------------------  
			oModelFact:LoadValue( "FACT_FROM", "" ) 
			oModelFact:LoadValue( "FACT_TO", "" )   
		EndIf          
	
	  	//-------------------------------------------------------------------
		// Recupera todos os fatos selecionados.
		//------------------------------------------------------------------- 
		nPosition	:= oModelFact:GetLine() 
		
		For nEntity := 1 To oModelFact:Length() 
	   		oModelFact:GoLine(nEntity) 
	   		
	   		If ( oModelFact:GetValue("FACT_MARK") )	  
	            aAdd( aMarkedFacts, oModelFact:GetValue("FACT_TABLE") ) 
            EndIf
		Next nEntity 
		
		oModelFact:GoLine( nPosition )          

	  	//-------------------------------------------------------------------
		// Desmarca as dimensões das fatos que não forem compatilhadas.
		//-------------------------------------------------------------------   
		aDimensions			:= BIXGetRelation( xEntity , FACT, DIMENSION )
		aSharedDimensions	:= BIXGetRelation( aMarkedFacts , FACT, DIMENSION )
		nPosition			:= oModelDimension:GetLine()

		For nEntity := 1 To Len( aDimensions ) 
			If ( oModelDimension:SeekLine( {{ "DIMENSION_TABLE",aDimensions[nEntity] }} ) )  
				cDimension 	:= oModelDimension:GetValue("DIMENSION_TABLE")   
				
				If ( aScan( aSharedDimensions, {|x| AllTrim( cDimension ) == x }) == 0 ) 
					oModelDimension:SetValue( "DIMENSION_MARK", xValue )  
				EndIf 
		   	EndIf 
		Next nEntity		

		oModelDimension:GoLine( nPosition )     
		
		//-------------------------------------------------------------------
		// Atualiza a interface. 
		//-------------------------------------------------------------------    
		oView:Refresh("VIEW_DIMENSION")
	EndIf
Return .T.

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXDimensionAction
Realiza a marcação ou desmarcação dos itens da lista de dimensões e a
validação da opção escolhida de acordo o relacionamento definido no 
fonte BIXModelagem. 

@param oView	Objeto visual. 
@param cIDView	Identificador do objeto visual. 
@param cField	Identificador do campo do objeto visual. 
@param xValue	Valor do campo do objeto visual. 
@param xEntity	Entidade ou lista de entidades a serem alteradas. 

@author  Valdiney V GOMES
@since   07/11/2013
/*/
//-------------------------------------------------------------------
Static Function BIXDimensionAction(  oView, cIDView, cField, xValue, xEntity  )
	Local oModelArea		:= oView:oModel:GetModel( "MODEL_AREA" )                             
	Local oModelFact 		:= oView:oModel:GetModel( "MODEL_FACT" )   
	Local oModelDimension 	:= oView:oModel:GetModel( "MODEL_DIMENSION" ) 
  	Local aAreas			:= {}
  	Local aFacts			:= {} 
  	Local nEntity			:= 1  
  	Local nPosition			:= 0
  	Local lHasFather		:= .F. 

   	Default cIDView			:= ""
   	Default cField			:= ""
   	Default xValue			:= ""  	
  	Default xEntity			:= oModelDimension:GetValue("DIMENSION_TABLE")    

  	//-------------------------------------------------------------------
	// Identifica se é uma seleção. 
	//-------------------------------------------------------------------                  
 	If ( xValue ) 
 		//-------------------------------------------------------------------
		// Identifica se algum fato do qual a dimensão é filha está marcado. 
		//------------------------------------------------------------------- 
    	aFacts		:= BIXGetRelation( xEntity , DIMENSION, FACT )           
		nPosition	:= oModelFact:GetLine()
             
		For nEntity := 1 To Len( aFacts ) 
			If ( oModelFact:SeekLine( {{ "FACT_TABLE",aFacts[nEntity] }} ) )  
				If ( oModelFact:GetValue("FACT_MARK") )
   					lHasFather := .T. 
					Exit 
   				EndIf 
		   	EndIf 
		Next nEntity 
		
		oModelFact:GoLine( nPosition ) 

		If ! ( lHasFather )  
			lHasFather := MsgYesNo( STR0037 + CRLF + STR0038 ) //"Nenhum fato da qual esta dimensão está relacionada foi incluída no perfil de extração."###"Deseja selecionar uma fato?"       
			
			//-------------------------------------------------------------------
			// Identifica se será selecionada a fato manualmente. 
			//------------------------------------------------------------------- 
			If ( lHasFather ) 
				cFact 		:= BIXChooseFact( oModelDimension:GetValue("DIMENSION_TABLE") ) 
			  	lHasFather 	:= ! ( Empty( cFact ) ) 
			  
				If ( lHasFather )  
					//-------------------------------------------------------------------
					// Marca a fato selecionada. 
					//------------------------------------------------------------------- 
					nPosition	:= oModelFact:GetLine()
             
					If ( oModelFact:SeekLine( {{ "FACT_TABLE", cFact }} ) )  
                    	oModelFact:LoadValue( "FACT_MARK", .T. )
				   	EndIf 
					
					oModelFact:GoLine( nPosition )  
					
					//-------------------------------------------------------------------
					// Marca a área relacionada com a fato selecionada. 
					//------------------------------------------------------------------- 
					aAreas		:= BIXGetRelation( cFact, FACT, AREA )  
			   		nPosition	:= oModelArea:GetLine()  
	
					If ( oModelArea:SeekLine( {{ "AREA_ID", aAreas[1] }} ) )
						oModelArea:LoadValue( "AREA_MARK", .T. )	 
				   	EndIf 

					oModelArea:GoLine( nPosition ) 
					
					//-------------------------------------------------------------------
					// Atualiza a interface. 
					//-------------------------------------------------------------------    
					oView:Refresh("VIEW_AREA")
					oView:Refresh("VIEW_FACT")
				Endif  
			EndiF 
			
			//-------------------------------------------------------------------
			// Impede a marcação da dimensão caso não seja filha de uma fato selecionada. 
			//------------------------------------------------------------------- 
			If ! ( lHasFather ) 
				MsgInfo( STR0021 ) //"A dimensão não pode ser incluída no perfil de extração pois não está relacionada com nenhuma fato selecionada."
				
				//-------------------------------------------------------------------
				// Inverte a marcação do campo. 
				//-------------------------------------------------------------------   
				oModelDimension:SetValue( "DIMENSION_MARK", ! xValue )
				
				//-------------------------------------------------------------------
				// Atualiza a interface. 
				//------------------------------------------------------------------- 	
				oView:Refresh("VIEW_DIMENSION")  
			EndIf 					
		EndIf  
	EndIf  
Return .T.  

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXChooseFact
Permite que o usuário selecione uma fato relacionada com uma dimensão.

@param cDimension 	Dimensão da qual serão exibidas as fatos relacionadas. 
@return cFact		Tabela da fato selecionada. 

@author  Valdiney V GOMES
@since   11/11/2013
/*/
//-------------------------------------------------------------------
Static Function BIXChooseFact( cDimension )
	Local oDialog		:= Nil
    Local oBrowse   	:= Nil 
    Local aAllFacts		:= BIXGetFatos()
	Local aFacts		:= {} 
    Local cFact			:= ""
	Local bOK  	   		:= {|| cFact := aFacts[oBrowse:nAt], oDialog:End() }
	Local bCancel  		:= {|| oDialog:End() } 
	Local bTable		:= {|| aFacts[oBrowse:nAt] }
	Local bDescription	:= {|| aAllFacts[aScan( aAllFacts, {|cFato| cFato[1] == aFacts[oBrowse:nAt] } )][3] }

	Default cDimension	:= ""

	//-------------------------------------------------------------------
	// Recupera a lista de fatos relacionada com a dimensão informada. 
	//-------------------------------------------------------------------
	aFacts	:= BIXGetRelation( cDimension , DIMENSION, FACT )    
  
	//-------------------------------------------------------------------
	// Monta a lista de fatos. 
	//-------------------------------------------------------------------		 	  
    DEFINE DIALOG oDialog TITLE STR0016 FROM 050, 150 TO 400,600 PIXEL //"Fatos"   
		DEFINE FWBROWSE oBrowse DATA ARRAY ARRAY aFacts NO REPORT NO LOCATE NO CONFIG DOUBLECLICK bOK OF oDialog
			ADD COLUMN oColumn DATA bTable 			TITLE STR0011 OF oBrowse 
			ADD COLUMN oColumn DATA bDescription 	TITLE STR0012 OF oBrowse 
		ACTIVATE FWBROWSE oBrowse   
     ACTIVATE DIALOG oDialog CENTERED ON INIT EnchoiceBar( oDialog, bOK, bCancel, .F.,{},,,.F.,.F.,.F.,.T., .F. )
Return cFact 

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXGetRelation
Retorna a relação entre qualquer entidade com uma outra de com base no
relacionamento definido no fonte BIXModelagem. 

@param xValue Entidade conhecida. 
@param cType Tipo da entidade conhecida	
@param cTypeSearched Tipo das entidades pesquisadas. 
@return aEntity Relação entre as entidades selecionadas. 

@author  Valdiney V GOMES
@since   07/11/2013
/*/
//-------------------------------------------------------------------
Function BIXGetRelation( xValue, cType, cTypeSearched, aAreas )	
	Local aEntity		:= {}  
	Local aAuxiliary   	:= {}
	Local aIdentifyer	:= {}
	Local cIdentifyer 	:= "" 
	Local nArea			:= 1	 
	Local nFact      	:= 1
	Local nDimension    := 1
        
	Default xValue  		:= ""     
	Default cType   		:= "" 
	Default cTypeSearched  	:= ""   
	Default aAreas			:= BIXGetAreas()
		
	cIdentifyer 		:= If( ValType( xValue ) == "A", cBIConcatWSep( "|", xValue ), xValue )
 	aIdentifyer			:= aBIToken( cIdentifyer, "|", .F. )

	Do Case    
		//-------------------------------------------------------------------
		// Lista entidades relacionadas com as áreas. 
		//------------------------------------------------------------------- 
		Case ( cType == AREA )
			If ( cTypeSearched == FACT )		
				For nArea := 1 To Len( aAreas )
					If ! ( aScan( aIdentifyer, {|x| AllTrim( x ) == aAreas[nArea][1] } ) == 0 )
						For nFact := 1 To Len( aAreas[nArea][2] ) 
							If ! ( aScan( aEntity, {|x| x == aAreas[nArea][2][nFact][1] } ) > 0 ) 
								aAdd( aEntity, aAreas[nArea][2][nFact][1] )   
							EndIf
						Next  				
					Endif   
				Next  		
			ElseIf ( cTypeSearched == DIMENSION ) 
				aAuxiliary 	:= BIXGetRelation( xValue, AREA, FACT )
				aEntity		:= BIXGetRelation( aAuxiliary, FACT, DIMENSION )
			EndIf
		//-------------------------------------------------------------------
		// Lista entidades relacionadas com os fatos. 
		//------------------------------------------------------------------- 
		Case ( cType == FACT ) 
			If ( cTypeSearched == AREA ) 
				For nArea := 1 To Len( aAreas )
					For nFact := 1 To Len( aAreas[nArea][2] )  
						If ( aAreas[nArea][2][nFact][1] $ cIdentifyer )
							If ! ( aScan( aEntity, {|x| x == aAreas[nArea][1] } ) > 0 )
								aAdd( aEntity, aAreas[nArea][1] )
							EndIf 				
						EndIf
					Next 
				Next 
			ElseIf ( cTypeSearched == DIMENSION )	
				For nArea := 1 To Len( aAreas )
					For nFact := 1 To Len( aAreas[nArea][2] )  
						If ( aAreas[nArea][2][nFact][1] $ cIdentifyer )
							For nDimension := 1 To Len( aAreas[nArea][2][nFact][2] )   
								If ! ( aScan( aEntity, {|x| x == aAreas[nArea][2][nFact][2][nDimension] } ) > 0 )
									aAdd( aEntity, aAreas[nArea][2][nFact][2][nDimension] )
								EndIf 
							Next  					
						EndIf
					Next 
				Next 
			EndIf
		//-------------------------------------------------------------------
		// Lista entidades relacionadas com as dimensões. 
		//------------------------------------------------------------------- 	
		Case ( cType == DIMENSION )
			If ( cTypeSearched == AREA ) 
				aAuxiliary 	:= BIXGetRelation( xValue, DIMENSION, FACT )
				aEntity		:= BIXGetRelation( aAuxiliary, FACT, AREA )
			ElseIf ( cTypeSearched == FACT )
				For nArea := 1 To Len( aAreas )
					For nFact := 1 To Len( aAreas[nArea][2] )  
						For nDimension := 1 To Len( aAreas[nArea][2][nFact][2] )   
							If ( aAreas[nArea][2][nFact][2][nDimension] $ cIdentifyer ) 
								If ! ( aScan( aEntity, {|x| x == aAreas[nArea][2][nFact][1] } ) > 0 ) 
									aAdd( aEntity, aAreas[nArea][2][nFact][1] )   
								EndIf			
							EndIf
						Next 
					Next 
				Next		
			EndIf
	EndCase
Return aEntity      

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXCommitProfile
Realiza a gravação nas tabelas do pefil das informações disponíveis
no modelo de dados do perfil de extração. 

@param oModel Objeto do modelo de dados do perfil de extração. 

@author  Valdiney V GOMES
@since   11/11/2013
/*/
//-------------------------------------------------------------------
Static Function BIXCommitProfile( oModel )      
	Local oModelArea		:= oModel:GetModel( "MODEL_AREA" )                            
	Local oModelFact 		:= oModel:GetModel( "MODEL_FACT" )   
	Local oModelDimension 	:= oModel:GetModel( "MODEL_DIMENSION" )
	Local aEntity			:= {} 
	Local nOperation 		:= oModel:GetOperation()     
	Local nEntity			:= 1
	Local lInsert			:= .T.  

	Begin Transaction
		If ( nOperation == MODEL_OPERATION_DELETE )
			//-------------------------------------------------------------------
			// Remove o perfil. 
			//------------------------------------------------------------------- 
			RecLock( "HRC", .F. )
				DBDelete()
			MsUnlock()      
			
			//-------------------------------------------------------------------
			// Remove os intervalos da tabela adicional. 
			//------------------------------------------------------------------- 			
			For nEntity := 1 To oModelFact:Length() 
		   		oModelFact:GoLine(nEntity) 
		   		
				If ( HRC->( DBSeek( oModel:GetValue( "MODEL_MAIN", "HRC_ID" ) + oModelFact:GetValue("FACT_TABLE") ) ) )
					RecLock( "HRC", .F. ) 
						DBDelete()
					MsUnlock() 
				EndIf				   
			Next nEntity
		Else  
			//-------------------------------------------------------------------
			// Grava a tabela principal do modelo. 
			//------------------------------------------------------------------- 			
			RecLock( "HRC", ( nOperation == MODEL_OPERATION_INSERT ) ) 	 
				HRC->HRC_ID  	:= oModel:GetValue( "MODEL_MAIN", "HRC_ID" )
				HRC->HRC_TITLE 	:= oModel:GetValue( "MODEL_MAIN", "HRC_TITLE" )  
				HRC->HRC_TYPE 	:= oModel:GetValue( "MODEL_MAIN", "HRC_TYPE" )
	       
				//-------------------------------------------------------------------
				// Grava as áreas. 
				//-------------------------------------------------------------------             
	            aEntity := {} 
	            
				For nEntity := 1 To oModelArea:Length() 
			   		oModelArea:GoLine(nEntity) 
			   		
			   		If ( oModelArea:GetValue("AREA_MARK") )	 	  
						aAdd( aEntity, AllTrim( oModelArea:GetValue("AREA_ID") ) ) 
					EndIf    
				Next nEntity		
					
				HRC->HRC_AREA 	:= cBIConcatWSep( "|", aEntity )
				 
				//-------------------------------------------------------------------
				// Grava as fatos. 
				//------------------------------------------------------------------- 			 	 
				aEntity := {}
				 	 
				For nEntity := 1 To oModelFact:Length() 
			   		oModelFact:GoLine(nEntity) 
			   		
			   		If ( oModelFact:GetValue("FACT_MARK") )
			   			aAdd( aEntity, AllTrim( oModelFact:GetValue("FACT_TABLE") ) ) 	  
					EndIf 
					
					//-------------------------------------------------------------------
					// Identifica se insere ou atualiza um intervalo. 
					//------------------------------------------------------------------- 	
					lInsert := ! ( HRB->( DBSeek( oModel:GetValue( "MODEL_MAIN", "HRC_ID" ) + oModelFact:GetValue("FACT_TABLE") ) ) )
					
					//-------------------------------------------------------------------
					// Grava os intervalos das fatos. 
					//------------------------------------------------------------------- 	
					RecLock( "HRB", lInsert ) 
						HRB->HRB_PROFIL := oModel:GetValue( "MODEL_MAIN", "HRC_ID" )
						HRB->HRB_FACT 	:= oModelFact:GetValue("FACT_TABLE")
						HRB->HRB_INITIA := AllTrim( oModelFact:GetValue("FACT_FROM") )
						HRB->HRB_FINAL 	:= AllTrim( oModelFact:GetValue("FACT_TO") )
					MsUnlock()				   
				Next nEntity		
	
				HRC->HRC_FACT := cBIConcatWSep( "|", aEntity )			
	
	           //-------------------------------------------------------------------
				// Grava as dimensões.
				//-------------------------------------------------------------------   
	          aEntity := {}     
	
				For nEntity := 1 To oModelDimension:Length() 
			   		oModelDimension:GoLine(nEntity)  
			   		
			   		If ( oModelDimension:GetValue("DIMENSION_MARK") )		 	  
						aAdd( aEntity, AllTrim( oModelDimension:GetValue("DIMENSION_TABLE") ) )  
					EndIf   
				Next nEntity		
					
				HRC->HRC_DIMEN 	:= cBIConcatWSep( "|", aEntity )	
			MsUnlock()
		EndIf
	End Transaction
Return .T.  
      
//-------------------------------------------------------------------
/*/{Protheus.doc} BIXTSAForm 
Montar formulário principal para incluir perfil padrão para TSA.

@author  Helio Leal
@since   10/10/2014
/*/
//-------------------------------------------------------------------
Function BIXTSAForm()
	Local aArea			:= BIXAreaReceive()
	Local oDialog		:= Nil
	Local oBrowse		:= Nil
	Local bDblClick		:= { || aArea[oBrowse:nAt][1] := ! aArea[oBrowse:nAt][1] } // Marca/Desmarca área.
	Local bData			:= { || If( aArea[oBrowse:nAt][1],'LBOK','LBNO') } // Seta áreas Marcada/Desmarcada.
	Local bHeaderClic	:= {|| BIXMarkAll( aArea ), oBrowse:Refresh() } // Marca todas as áreas.
	Local nArea			:= 0

	If ( HRC->( DBSeek( "BIXTSA" ) ) )
		aMarkedArea := aBIToken( HRC->HRC_AREA, "|" )
	
		//------------------------------------------------------------------- 
		// Marca as áreas selecionadas no FWBrowse. 
		//------------------------------------------------------------------- 
		For nArea := 1 To Len( aMarkedArea )
			nPosition := aScan( aArea, {|x| cBIStr( x[2] ) == cBIStr( aMarkedArea[nArea] ) } )
			If ! ( nPosition == 0 )
				aArea[nPosition][1] := .T. 
			EndIf
		Next nArea
	EndIf 

	//------------------------------------------------------------------- 
	// Monta a lista de fatos. 
	//-------------------------------------------------------------------                     
	DEFINE DIALOG oDialog TITLE STR0052 FROM 050, 150 TO 400,600 PIXEL // "Perfil Padrão Totvs Smart Analytics"   
		DEFINE FWBROWSE oBrowse DATA ARRAY ARRAY aArea NO REPORT NO LOCATE NO CONFIG OF oDialog 
				
    	//------------------------------------------------------------------- 
        // Adiciona as colunas do Browse 
		//------------------------------------------------------------------- 
      	ADD MARKCOLUMN oColumn DATA bData DOUBLECLICK bDblClick HEADERCLICK bHeaderClic OF oBrowse
        ADD COLUMN oColumn DATA {|| aArea[oBrowse:nAt, 3] } TITLE STR0040 SIZE 10 OF oBrowse // "Área" 

       //------------------------------------------------------------------- 
       // Ativação do Browse 
       //------------------------------------------------------------------- 
       ACTIVATE FWBROWSE oBrowse
	ACTIVATE DIALOG oDialog CENTERED ON INIT EnchoiceBar( oDialog, {|| BIXDefaultCommit( aArea ), oDialog:End() }, {|| oDialog:End() }, .F.,{},,,.F.,.F.,.F.,.T., .F. )
Return

//---------------------------------------------------------------------------------
/*/{Protheus.doc} BIXMarkAll
Marca/Desmarca Todas as áreas. 

@protected
@author  Valdiney V GOMES
@version P11
@since   17/10/2014         	
@return aRet	Vetor com a relação de áreas de extração
/*/
//---------------------------------------------------------------------------------
Static Function BIXMarkAll( aArea ) 
	Local nArea 	:= 0
	Local lMarked	:= .F.
	
   //------------------------------------------------------------------- 
   // Verifica se alguma área está marcada.  
   //------------------------------------------------------------------- 	
	lMarked := ! ( aScan( aArea, {|x| x[1] == .T. } ) == 0 )

   //------------------------------------------------------------------- 
   // Marca/Desmarca todas as áreas.  
   //------------------------------------------------------------------- 	
	For nArea := 1 To Len( aArea )
		aArea[nArea][1] := !lMarked
	Next nArea
Return 

//---------------------------------------------------------------------------------
/*/{Protheus.doc} BIXGetArea
Gera a relação de áreas disponíveis para extração.

@protected
@author  Helio Leal
@version P11
@since   17/10/2014         	
@return aRet	Vetor com a relação de áreas de extração
/*/
//---------------------------------------------------------------------------------
Static Function BIXAreaReceive()
	Local aArea		:= BIXAreas() 
	Local aListArea 	:= {}
	Local nArea		:= 0    

   //------------------------------------------------------------------- 
   // Lista o ID e código da área e acrescenta o campo de marca.  
   //------------------------------------------------------------------- 
	For nArea := 1 To Len(aArea)
		AAdd(aListArea, { .F., aArea[nArea][1], aArea[nArea][3]} )
	Next
Return aListArea

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXDefaultCommit
Grava no Perfil as áreas, fatos e dimensões.

@author  Helio Leal
@since   16/10/2014
/*/
//-------------------------------------------------------------------
Static Function BIXDefaultCommit( aArea )   
	Local lInsert := !( HRC->( DBSeek( "BIXTSA" ) ) )
	Local aEntities	:= BIXGetEntities( aArea )
	
	Begin Transaction
		//-------------------------------------------------------------------
		// Grava a tabela principal do modelo. 
		//------------------------------------------------------------------- 			
		RecLock( "HRC", lInsert  ) 	 
			HRC->HRC_ID  	:= "BIXTSA"
			HRC->HRC_TITLE 	:= STR0053 // "PERFIL PADRAO TOTVS SA" 
			HRC->HRC_TYPE 	:= 1
			HRC->HRC_AREA 	:= cBIConcatWSep( "|", aEntities[1] )
			HRC->HRC_FACT 	:= cBIConcatWSep( "|", aEntities[2] )			
			HRC->HRC_DIMEN 	:= cBIConcatWSep( "|", aEntities[3] )	
		MsUnlock()
	End Transaction
	MsgInfo(STR0057, STR0045) // "Perfil salvo com sucesso. Clique em fechar para retornar a tela principal."###Atenção
Return .T.  

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXGetEntities
Retorna um array para as áreas selecionadas com todas as entidades(áreas, fatos, dimensões).

@author  Helio Leal
@since   17/10/2014
/*/
//-------------------------------------------------------------------
Static Function BIXGetEntities( aArea )   
	Local cArea 		:= ""
	Local cFact			:= ""
	Local cDimension	:= ""
	Local nArea			:= 0
	
	Default aArea 		:= {}		
	
	For nArea := 1 To Len( aArea )
		//------------------------------------------------------
		//	Verifica se a área está selecionada.
		//------------------------------------------------------
		If ( aArea[nArea][1] == .T. )
			//------------------------------------------------------
			//	Adiciona as áreas.
			//------------------------------------------------------
			cArea += aArea[nArea][2] + "|" 

			//------------------------------------------------------
			//	Adiciona as fatos + dimensões.
			//------------------------------------------------------
			Do Case
				Case aArea[nArea][2] == "1" // Comercial.
					cFact		+= "HL7|HL6|HL4|HL2|"
					cDimension	+= "HJC|HJ8|HJB|HJ7|HJ4|HKK|HJ1|HJ6"
				Case aArea[nArea][2] == "2" // Controladoria.
					cFact		+= "HLA|HL9|HLC|"
					cDimension	+= "HJ6|HKK|HJE|HJ4|HJ1"
				Case aArea[nArea][2] == "3" // Financeiro. 
					cFact		+= "HLI|HLE|HLJ|HLD|"
					cDimension	+= "HJC|HKJ|HJF|HJG|HJB|HJ7|HJ4|HKK|HJ1|HJ6"
				Case aArea[nArea][2] == "4" // Materiais.
					cFact		+= "HKO|HKL|HKM|HKR"
					cDimension	+= "HG2|HJ8|HJB|HJZ|HKJ|HG3|HG4|HJ4|HKK|HJ1|HJ6"
				Case aArea[nArea][2] == "5" // Produção.
					cFact		+= "HLV|HKW|HLU|HLS|HLR|"
					cDimension	+= "HG2|HKK|HJ8|HJB|HJ5|HJ7|HJ4|HJ1|HJ6"				
				Case aArea[nArea][2] == "6" // Recursos Humanos.
					cFact		+= "HLO|HLP|"
					cDimension	+= "HJU|HJM|HJ5|HJP|HJ4|HKK|HJ1|HJ6"
				Case aArea[nArea][2] == "7" // Planejamento e Controle Orçamentário.
					cFact 		+= ""
					cDimension	+= ""
			EndCase
		EndIf
	Next nArea		
Return { cArea, cFact, cDimension }

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXEvalDate 
Evalia um valor informado para definir se o valor ou expressões definida 
retorna uma data. 

@param xValue 	Valor a ser avaliado. 
@param lString 	Indica se deve retornar a data como string. 
@return xReturn Data retornada pela expressões em formato data ou string. 

@author  Valdiney V GOMES
@since   07/11/2013
/*/
//-------------------------------------------------------------------
Static Function BIXEvalDate( xValue, lString )         
	Local cValue 		:= Upper( StrTran( AllTrim( xValue ), " ", "" ) )
	Local cParameter	:= ""
	Local nOpen			:= 0
	Local nClose		:= 0
	Local lValid		:= .T. 
	Local dValid    	:= Nil   
	Local xReturn		:= Nil
	Local bErro 		:= ErrorBlock( { || } )  

	Default xValue		:= "" 	
	Default lString		:= .F. 
	
	BEGIN SEQUENCE
		//-------------------------------------------------------------------
		// Não valida o parâmetro das funções complexas BIXFDAY e BIXLDAY.
		//-------------------------------------------------------------------
		If ( Left( cValue, 7 ) $ "BIFDAY(|BILDAY(" )
			//-------------------------------------------------------------------
			// Macroexecuta o conteúdo informado. 
			//------------------------------------------------------------------- 
			dValid := &( cValue )	
			
			//-------------------------------------------------------------------
			// Verifica se retornou uma data válida. 
			//------------------------------------------------------------------- 
			If ( ValType( dValid ) == "D" )
				lValid := ! Empty( DToS( dValid ) ) 
			EndIf 
		Else
			//-------------------------------------------------------------------
			// Força a conversão valor informado em data. 
			//------------------------------------------------------------------- 
	 		dValid 	:= xBIConvTo("D", cValue) 
	        
	       //-------------------------------------------------------------------
			// Verifica se retornou uma data válida. 
			//------------------------------------------------------------------- 
			lValid := ! Empty( DToS( dValid ) ) 
			
			If ! ( lValid ) 
				//-------------------------------------------------------------------
				// Verifica se foram utilizadas funções de manipulação de data. 
				//------------------------------------------------------------------- 
				If ( Left( cValue, 5 ) $ "DATE(|STOD(|CTOD(" )
					lValid := ( "DATE(" $ cValue )
					
					If !( lValid )
						nOpen 	:= At( "(", cValue )
						nClose	:= At( ")", cValue )
						
						If ( nOpen < nClose )						
							//-------------------------------------------------------------------
							// Encontra o parâmetro passado para as funções STOD ou CTOD. 
							//------------------------------------------------------------------- 
							cParameter := AllTrim( SubStr ( cValue, ( nOpen + 1 ), ( ( nClose - nOpen ) - 1 ) ) )
							
							//-------------------------------------------------------------------
							// Verifica o parâmetro da função é uma data válida.
							//------------------------------------------------------------------- 
							If ( ! Empty( cParameter ) )
								dValid 	:= xBIConvTo( "D", cParameter ) 
								
								If ( ValType( dValid ) == "D" )
									lValid := ! Empty( DToS( dValid ) ) 
								EndIf 
							EndIf						
						EndIf 
					EndIf
				
					If ( lValid )
						//-------------------------------------------------------------------
						// Macroexecuta o conteúdo informado. 
						//------------------------------------------------------------------- 
						dValid := &( cValue )	
						
						//-------------------------------------------------------------------
						// Verifica se retornou uma data válida. 
						//------------------------------------------------------------------- 
						If ( ValType( dValid ) == "D" )
							lValid := ! Empty( DToS( dValid ) ) 
						EndIf 
					EndIf
			 	EndIf
			EndIf
		EndIf

		//-------------------------------------------------------------------
		// Identifica a formato do retorno. 
		//------------------------------------------------------------------- 
		If !( lValid ) 
			xReturn := If( !lString, Nil, "" )
		Else
			xReturn := If( !lString, dValid, DToS( dValid ) )
		EndIf 
	END SEQUENCE
	ErrorBlock(bErro)
Return xReturn  
  
//-------------------------------------------------------------------
/*/{Protheus.doc} BIFDay
Retorna o primeiro dia do mês e ano solicitado. 
            
@param xDate 		Data ou mês utilizado para definir a data.
@param nType 		Tipo de retorno. Ver função Lastday 
@return dDate 		Primeiro dia do mês. 

@author  Valdiney V GOMES
@since   08/09/2014
/*/
//-------------------------------------------------------------------
Function BIFDay( xDate, nType )
	Local dDate		:= Nil
	Local nYear 	:= Year( Date() )
	Local cDate		:= ""

	Default xDate 	:= Month( Date() )
	Default nType 	:= 0

	If ValType( xDate ) == "D"
		dDate := FirstDay( xDate, nType )
	Else
		//-------------------------------------------------------------------
		// Ajusta a data para o ano correto.
		//-------------------------------------------------------------------
		Do Case
			Case (xDate > 12)
				While( xDate > 12 )
					xDate := ( xDate - 12 )
					nYear	:= 	nYear + 1
				Enddo
			Case (xDate <= 0)
				While( xDate <= 0 )
					xDate := ( 12 + xDate )
					nYear	:= 	nYear - 1
				Enddo
		EndCase
	
		//-------------------------------------------------------------------
		// Calcula o primeiro dia do mês.
		//------------------------------------------------------------------- 		
		cDate := cBIStr( nYear ) + StrZero( xDate, 2 ) + "01"
		dDate := FirstDay( SToD( cDate ), nType )
	EndIf
	
Return dDate

//-------------------------------------------------------------------
/*/{Protheus.doc} BILDay
Retorna o último dia do mês e ano solicitado.

@param xDate 		Data ou Mês utilizado para definir a data.
@param nType 		Tipo de retorno. Ver função Lastday
@return dDate 		Último dia do mês.

@author  Valdiney V GOMES
@since   08/09/2014
/*/
//-------------------------------------------------------------------
Function BILDay( xDate, nType )
	Local dDate		:= Nil
	Local nYear 	:= Year( Date() )
	Local cDate		:= ""

	Default xDate 	:= Month( Date() )
	Default nType 	:= 0
	
	If ValType( xDate ) == "D"
		dDate := LastDay( xDate, nType )
	Else
		//-------------------------------------------------------------------
		// Ajusta a data para o ano correto.
		//-------------------------------------------------------------------
		Do Case
			Case (xDate > 12)
				While( xDate > 12 )
					xDate := ( xDate - 12 )
					nYear	:= 	nYear + 1
				Enddo
			Case (xDate <= 0)
				While( xDate <= 0 )
					xDate := ( 12 + xDate )
					nYear	:= 	nYear - 1
				Enddo
		EndCase
	
		//-------------------------------------------------------------------
		// Calcula o último dia do mês.
		//------------------------------------------------------------------- 		
		cDate := cBIStr( nYear ) + StrZero( xDate, 2 ) + "01"
		dDate := LastDay( SToD( cDate ), nType )
	EndIf	
Return dDate  
           
//-------------------------------------------------------------------
/*/{Protheus.doc} BIXValidDate 
Evalia os possíveis valores para os campos De e Até da fato. 

@param oModel 	Objeto do modelo de dados do perfil de extração. 
@param cId   	ID do campo
@param xValue 	Valor informado.  
@return lValid	Indica se o valor informado é válido.  

@author  Valdiney V GOMES
@since   07/11/2013
/*/
//-------------------------------------------------------------------
Static Function BIXValidDate( oModel, cId, xValue )        
	Local lValid 	:= .F.  
	Local dValid    := Nil 
	Local bErro 	:= ErrorBlock( { || } )
	  
	Default cId		:= ""
	Default xValue  := "" 
	  
	//-------------------------------------------------------------------
	// Valida se uma expressão foi informada. 
	//-------------------------------------------------------------------     
	lValid  := Empty( xValue )
	
	If ! ( lValid )    
		//-------------------------------------------------------------------
		// Valida se a expressão informada retorna uma data. 
		//------------------------------------------------------------------- 
		lValid := ! (  BIXEvalDate( xValue ) == Nil )  

		If ! ( lValid )
			oModel:GetModel():SetErrorMessage( , , oModel:GetId() , "", "", STR0022, STR0023, "", "") //"A expressão não retorna uma data." ### "Por favor, informe uma expressão de data. As funções Date(), SToD() e CTod() podem ser utilizadas."
		EndIf  
	EndIf
Return lValid    

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXValidFactPeriod
Evalia os valores informados nos campos De e Até da lista de fatos
para avaliar se são exibidos em ordem cronológica. 

@param oModel, objeto, Objeto do modelo de dados do perfil de extração.    
@return lValid	Indica se o valor informado é válido.  

@author  Valdiney V GOMES
@since   13/11/2013
/*/
//-------------------------------------------------------------------
Static Function BIXValidFactPeriod( oModel )  
	Local cFrom 	:= oModel:GetValue("FACT_FROM")
	Local cTo 		:= oModel:GetValue("FACT_TO") 
	Local lHasFrom  := ! Empty( cFrom )
	Local lHasTo	:= ! Empty( cTo )  
	Local lValid	:= .T. 
   
   	//-------------------------------------------------------------------
	// Valida se não é utilizado período por excessão. 
	//-------------------------------------------------------------------      
	lValid  := ( ! ( lHasFrom ) .And. ! ( lHasTo ) )

    If ! ( lValid )   
    	//-------------------------------------------------------------------
		// Valida se a data inicial e final foi informada. 
		//-------------------------------------------------------------------   
  		lValid  := ( lHasFrom ) .And. ( lHasTo ) 
    
      	If ( lValid )
	      	//-------------------------------------------------------------------
			// Valida se a ordem cronológica foi respeitada. 
			//-------------------------------------------------------------------    
      	 	lValid := ( BIXEvalDate( cFrom ) <= BIXEvalDate( cTo ) )   
      	 	
      	 	If ! ( lValid ) 
      	 		oModel:GetModel():SetErrorMessage( , , oModel:GetId() , "", "", STR0024, STR0025 + AllTrim( oModel:GetValue("FACT_TITLE") ) , "", "") //"A data inicial deve ser menor ou igual a data final de extração."###"Por favor, informe uma expressões que retorne valores válidos para a data inicial e final para a fato "
      	 	EndIf 
      	Else
   			 oModel:GetModel():SetErrorMessage( , , oModel:GetId() , "", "", STR0026, STR0027 + AllTrim( oModel:GetValue("FACT_TITLE") ) , "", "") //"As datas inicial e final para a extração da fato devem ser informadas."###"Por favor, informa a expressões para a data inicial e final de extração da fato "
      	EndIf
    EndIf     
Return lValid            
     
//-------------------------------------------------------------------
/*/{Protheus.doc} BIXWhenPeriod
Evalia se a inclusão de valores nos campos De e Até pode ser realizada.
Somente fatos selecionadas podem conter período de importação definido. 
 
@param oModel
@param cId
@param xValue  

@return lValid	Indica se o valor informado é válido.  

@author  Valdiney V GOMES
@since   07/11/2013
/*/
//-------------------------------------------------------------------
Static Function BIXWhenPeriod( oModel, cId, xValue ) 
Return oModel:GetValue("FACT_MARK")     

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXChooseProfile
Consulta específica para perfis de extração.

@param cVariable Variável que será atualizada pela consulta. 

@author  Valdiney V GOMES
@since   11/11/2013
/*/
//-------------------------------------------------------------------
Function BIXChooseProfile( cVariable )
	Local oDialog	:= Nil
    Local oBrowse   := Nil 
    Local aButtons	:= {}
	Local bOK  		:= {|| cVariable := HRC->HRC_ID, oDialog:End() }
	Local bCancel	:= {|| oDialog:End() }
	
	//-------------------------------------------------------------------
	// Abre o arquivo de perfis. 
	//-------------------------------------------------------------------		
	BIXOpenProfile()

	//-------------------------------------------------------------------
	// Inclui botões de CRUD para facilitar o acesso as operações. 
	//-------------------------------------------------------------------  
	Aadd( aButtons, {""	, {|| BIXCrud( STR0004, MODEL_OPERATION_VIEW )	, oBrowse:Refresh()}, STR0004, STR0004 } ) 	//"Visualizar"
 	Aadd( aButtons, {"" , {|| BIXCrud( STR0005, MODEL_OPERATION_INSERT ), oBrowse:Refresh()}, STR0005, STR0005 } )	//"Incluir"	  
  	Aadd( aButtons, {""	, {|| BIXCrud( STR0006, MODEL_OPERATION_UPDATE ), oBrowse:Refresh()}, STR0006, STR0006 } ) 	//"Alterar"
  	Aadd( aButtons, {""	, {|| BIXCrud( STR0007, MODEL_OPERATION_DELETE ), oBrowse:Refresh()}, STR0007, STR0007 } ) 	//"Excluir"
 
	//-------------------------------------------------------------------
	// Monta a lista de perfis. 
	//-------------------------------------------------------------------	
    DEFINE DIALOG oDialog TITLE STR0018 FROM 050, 150 TO 400,600 PIXEL //"Perfil de Extração"     
  		DEFINE FWBROWSE oBrowse DATA TABLE ALIAS "HRC" DOUBLECLICK bOK NO SEEK NO CONFIG NO REPORT NO LOCATE  OF oDialog	
			oBrowse:SetDescription( STR0018 ) //"Perfil de Extração"  
			
			ADD COLUMN oColumn DATA {||HRC->HRC_ID } 	TITLE STR0002	OF oBrowse 
			ADD COLUMN oColumn DATA {||HRC->HRC_TITLE} 	TITLE STR0003 OF oBrowse 
		ACTIVATE FWBROWSE oBrowse 
    ACTIVATE DIALOG oDialog CENTERED ON INIT EnchoiceBar( oDialog, bOK, bCancel, .F., aButtons,,,.F.,.F.,.F.,.T., .F. )
Return .T.
           
//-------------------------------------------------------------------
/*/{Protheus.doc} BIXCrud
Exibe o formulário para realização de operações de CRUD do profile.

@param nOPeration Operação que será realizada.  

@author  Valdiney V GOMES
@since   11/11/2013
/*/
//-------------------------------------------------------------------
Static Function BIXCrud( cTitle, nOPeration )  
	Local lContinue 	:= .T. 
	                	
	Default cTitle		:= ""
	Default nOPeration	:= ""	
	
	//-------------------------------------------------------------------
	// Verifica se há registros para ser modificado. 
	//-------------------------------------------------------------------	
	If ! ( nOPeration == MODEL_OPERATION_INSERT )
		lContinue := ( HRC->( RecCount() ) > 0 )  		 			
	EndIf 

	//-------------------------------------------------------------------
	// Exibe de tela de edição. 
	//-------------------------------------------------------------------	          
  	If ( lContinue ) 
		FWExecView( cTitle, "HRC", nOPeration ) 
	EndIf
Return 
       
//-------------------------------------------------------------------
/*/{Protheus.doc} BIXValidProfile()
Avalia se o profile informado no campo perfil do agendamento no schedule
é válido.    

@return lProfile 	Indica se o profile informado é válido.  

@author  Valdiney V GOMES
@since   12/11/2013	
/*/
//-------------------------------------------------------------------
Function BIXValidProfile()  
	Local cProfile	:= MV_PAR05
	Local lValid 	:= .F. 
	                   
	BIXOpenProfile() 

   	//-------------------------------------------------------------------
	// Valida se não é utilizado profile. 
	//-------------------------------------------------------------------  	   
	lValid := Empty( cProfile ) 
	
	If ! ( lValid ) 
	   	//-------------------------------------------------------------------
		// Valida se o profile informado existe. 
		//------------------------------------------------------------------- 
	 	lValid := ( ExistCpo("HRC", cProfile, 1,,.F. ) ) 
	 	
	 	If ( lValid ) 
	 		//-------------------------------------------------------------------
			// Remove a configuração de extração por área. 
			//-------------------------------------------------------------------     
	 		MV_PAR04 	:= "" 
	 	Else
        	MsgAlert( STR0028 ) //"Perfil de extração inválido!"  
	 	EndIf
	EndIf
Return lValid 
   
//-------------------------------------------------------------------
/*/{Protheus.doc} BIXHasProfile
Avalia se um agendamento do schedule contém o perfil de extração informado. 

@param aParameters 	Array obtido pela função BIXGetParms 
@return lProfile 	Indica se há profile configurado.  

@author  Valdiney V GOMES
@since   13/11/2013
/*/
//-------------------------------------------------------------------
Function BIXHasProfile( aParameters ) 
  	Local lProfile		:= .F.  
  	
	Default aParameters	:= {}

 	//-------------------------------------------------------------------
	// Identifica a pergunta do profile existe. 
	//-------------------------------------------------------------------   
	lProfile := ( Len( aParameters ) >= 4 ) 
	
	If ( lProfile ) 		
		BIXOpenProfile() 
				
		//-------------------------------------------------------------------
		// Identifica se há profile configurado. 
		//-------------------------------------------------------------------  
		lProfile := HRC->( DBSeek( Padr( aParameters[4], 6 ) ) )  
	EndIf 			
Return lProfile   
   
//-------------------------------------------------------------------
/*/{Protheus.doc} BIXGetPeriod
Retorna o período específico definido para uma fato em um perfil de extração. 

@param cFact 		Fato que terá as datas de extração verificadas no profile.
@param aParameters 	Array obtido pela função BIXGetParms
 
@return aPeriod 	Data inicial e final de extração da fato informado. 

@author  Valdiney V GOMES
@since   11/11/2013
/*/
//-------------------------------------------------------------------
Function BIXGetPeriod( cFact, aParameters ) 
	Local aAllFacts 	:= BIXGetFato()  
	Local aFacts		:= {} 
	Local aPeriod		:= {} 
	Local cFrom			:= ""   
	Local cTo			:= ""           
	Local cDateFrom		:= aParameters[1]	 
	Local cDateTo		:= aParameters[2]    
	Local nFact			:= 1   
	Local lFact			:= .F. 
 	Local lProfile		:= BIXHasProfile( aParameters )   
 	
	Default	cFact		:= "" 
 
 
	If ( lProfile ) 
		//-------------------------------------------------------------------
		// Verifica se a entidade é uma fato. 
		//-------------------------------------------------------------------
		lFact := ( aScan( aAllFacts, {|x| AllTrim( x[1] ) == AllTrim( cFact ) } ) > 0 )  
 
		If ( lFact )			
			If ( HRC->( DBSeek( Padr( AllTrim( aParameters[4] ), 6 ) ) ) ) 
		 		aFacts 		:= aBIToken( HRC->HRC_FACT, "|" )
		 		nFact		:= aScan( aFacts, {|x| x == AllTrim( cFact ) } )      
		 		
				//-------------------------------------------------------------------
				// Verifica se a fato foi incluída no profile. 
				//-------------------------------------------------------------------
				If ( nFact > 0 )   
					//-------------------------------------------------------------------
					// Recupera o intervalo da tabela adicional. 
					//------------------------------------------------------------------- 
	 				If ( HRB->( DBSeek( HRC->HRC_ID + aFacts[nFact] ) ) )   
	 					cFrom	:= AllTrim( HRB->HRB_INITIA )
	 					cTo  	:= AllTrim( HRB->HRB_FINAL )
	 				EndIf 
		
					//-------------------------------------------------------------------
					// Verifica se o intervalo é definido por expressão. 
					//-------------------------------------------------------------------			
				 	If ( ( ! ( Empty( cFrom ) ) .And. ! ( Empty( cTo ) ) ) ) 
				   		cDateFrom 		:= BIXEvalDate( cFrom, .T. ) 					   						 	 
				 	   	cDateTo	 	:= BIXEvalDate( cTo, .T. )  
		
						//-------------------------------------------------------------------
						// Verifica a ordem cronológica do intervalo. 
						//-------------------------------------------------------------------		
						If ( Empty( cFrom ) ) .Or. ( Empty( cTo ) ) .Or. ( cFrom > cTo )
							cDateFrom	:= aParameters[1]
					 		cDateTo		:= aParameters[2]	
					 	Else 
					 		SysOut("BIXGETPERIOD", STR0029 + AllTrim( HRC->HRC_TITLE ) + STR0030 + DToC( SToD( cDateFrom ) )  + STR0031 + DToC( SToD( cDateTo ) ) ) //"O intervalo do perfil ["###"] para extração da fato é de "###" até "
						EndIf 	
				 	EndIf			
				EndIf 	
		 	EndIf  
		EndIf 
	EndIf  	
	
	aAdd( aPeriod, cDateFrom ) 
	aAdd( aPeriod, cDateTo ) 
Return aPeriod  

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXGetProfile
Retorna a relação de área X fato x dimensão de acordo com os valores
do perfil de extração.    
            
@param aParameters 	Array obtido pela função BIXGetParms
@return aProfile 	Relação de área X fato x dimensão. 

@author  Valdiney V GOMES
@since   11/11/2013
/*/
//-------------------------------------------------------------------
Function BIXGetProfile( aParameters ) 
	Local aProfile		:= {}    
	Local aAreas		:= {} 
	Local aFacts		:= {}
	Local aDimension	:= {}
	Local cAreas     	:= ""
	Local cFacts      	:= ""
	Local cDimensions	:= ""  
	Local nArea			:= 1
	Local nFact			:= 1
	Local nDimension	:= 1  
	Local nProfile		:= 1
	Local lProfile		:= BIXHasProfile( aParameters ) 
     
	If ( lProfile )
		If ( HRC->( DBSeek( Padr( AllTrim( aParameters[4] ), 6 ) ) ) )  
	 		cAreas		:= HRC->HRC_AREA
	 		cFacts	   	:= HRC->HRC_FACT 
	 		cDimensions	:= HRC->HRC_DIMEN  
	
	 		//-------------------------------------------------------------------
			// Lista as áreas. 
			//-------------------------------------------------------------------  
			aAreas := aBIToken( cAreas, "|", .F.)		
	    	
	      	For nArea := 1 To Len( aAreas )  
	      		aAdd( aProfile, { aAreas[nArea], {} } )  
	      	Next nArea	
	
	 		//-------------------------------------------------------------------
			// Lista as fatos. 
			//-------------------------------------------------------------------   
	      	For nProfile := 1 To Len( aProfile )
	      	   	aFacts := BIXGetRelation( aProfile[nProfile][1], AREA, FACT )	
	       	
		      	For nFact := 1 To Len( aFacts ) 
		      		If (  aFacts[nFact] $ cFacts )
		      	 		aAdd( aProfile[nProfile][2], { aFacts[nFact], {} } )   
		      	 	EndIf
		      	Next nFact 	
	      	Next nProfile
	      	
	 		//-------------------------------------------------------------------
			// Lista as dimensões. 
			//-------------------------------------------------------------------        
	       	For nProfile := 1 To Len( aProfile )
		      	For nFact := 1 To Len( aProfile[nProfile][2] ) 
					aDimension := BIXGetRelation( aProfile[nProfile][2][nFact][1], FACT, DIMENSION )            
	         		
		    		For nDimension := 1 To Len( aDimension ) 
			      		If (  aDimension[nDimension] $ cDimensions )
			      	 		aAdd( aProfile[nProfile][2][nFact][2], aDimension[nDimension] )   
			      	 	EndIf
			      	Next nDimension 
		      	Next nFact 	
	   		Next nProfile 		
	   	EndIf     
	Else
		aProfile := BIXGetAreas()
	EndIf 
Return aProfile  
             
//-------------------------------------------------------------------
/*/{Protheus.doc} BIXGetType
Retorna o tipo de extração configurado no perfil. 

@param aParameters 	Array obtido pela função BIXGetParms
 
@return nType 		Tipo de extração (1=Completa, 2=Condicional). 

@author  Valdiney V GOMES
@since   28/11/2013
/*/
//-------------------------------------------------------------------
Function BIXGetType( aParameters ) 
 	Local lProfile		:= BIXHasProfile( aParameters ) 
 	Local nType			:= 1   
 	
	If ( lProfile ) 
    	nType := HRC->HRC_TYPE
	EndIf  	
Return nType   

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXMock
Executa a extração para o perfil selecionado.

@param dataDe  string no formato yyyymmdd
@param dataAte string no formato yyyymmdd
@param aEmpFil array retornando as Empresas e Filiais

@author  Helio Leal
@since   03/10/2014
/*/
//-------------------------------------------------------------------
Function BIXMock( dDateFrom, dDateTo, aEmpFil )
	Local aParameter	:= {} 
	Local aAttribute 	:= {}
	Local cTaskID		:= ""
	Local nEmpFil		:= 0
	Local lOk			:= .F. 
	
	Default dDateFrom 	:= Date()
	Default dDateTo 	:= Date()
	Default aEmpFil		:= {}
		
	lOk := ( ! Empty( dDateFrom ) .And. ! Empty( dDateTo ) .And. ! aScan( aEmpFil, {|x| x[1] == .T. } ) == 0 )
		
	If ( lOk )
		//-------------------------------------------------------------------
		// Informa os parâmetros para extração. 
		//-------------------------------------------------------------------	
		cTaskID := "DUMMY" + DToS( Date() ) + Substr( Time(), 1, 5 )  

		//-------------------------------------------------------------------
		// Define os atributos da tarefa. 
		//-------------------------------------------------------------------	
		aAdd( aAttribute, DToS( dDateFrom ) )
		aAdd( aAttribute, DToS( dDateTo ) )	
		aAdd( aAttribute, "" )	
		aAdd( aAttribute, HRC->HRC_ID )
		
		//-------------------------------------------------------------------
		// Recupera os parâmetros para execução. 
		//-------------------------------------------------------------------		
		aParameter := BIXGetParms( aAttribute )
	
		//-------------------------------------------------------------------
		// Executa a extração em JOB.
		//-------------------------------------------------------------------
		For nEmpFil := 1 to Len( aEmpFil )
			If ( aEmpFil[nEmpFil][1] == .T. )
				StartJob( "BIXJobExtractor", GetEnvServer(), .F., aEmpFil[nEmpFil][2], aEmpFil[nEmpFil][3], aParameter, cTaskID )
			EndIf
		Next nEmpFil
	
		//-------------------------------------------------------------------
		// Verifica se o usuário deseja ou não acompanhar a extração em tempo real.
		//-------------------------------------------------------------------
		If ( MsgYesNo( STR0058, STR0045 ) ) // "Deseja acompanhar a extração em tempo real ?"###"Atenção"
			BIXLog()
		EndIf
	Else
		MsgAlert( STR0068 ) //"É necessário informar o período, empresa e filial para extração!"
	EndIf 
Return lOk

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXCountEntity
Retorna a quantidade de Entidades de um perfil. Ou seja, faz a contabilização
das área + fatos + dimensões.  

@param Array - Parametros da extração.
@return Numérico - Quantidade de entidades.

@author  Helio Leal
@since   06/10/2014
/*/
//-------------------------------------------------------------------
Function BIXCountEntity( aParameters )
	Local aArea		:= {}	
	Local aFact		:= {}
	Local aDimension	:= {}
	Local nEntities	:= 0
	
	//-------------------------------------------------------------------
	// Verifica se o perfil existe.
	//-------------------------------------------------------------------
	If ( BIXHasProfile( aParameters ) )
		aArea		:= aBIToken( HRC->HRC_AREA	, "|" )
		aFact		:= aBIToken( HRC->HRC_FACT	, "|" )
		aDimension	:= aBIToken( HRC->HRC_DIMEN	, "|" )
		
		//-------------------------------------------------------------------
		// Contabilização Áreas + Fatos + Dimensões.
		//-------------------------------------------------------------------
		nEntities 	:= Len( aArea ) + Len( aFact ) + Len( aDimension)
	EndIf
Return nEntities

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXGetDate
Monta um formulário para receber a DATA DE e DATA ATÉ.

@author  Helio Leal
@since   03/10/2014
/*/
//-------------------------------------------------------------------
Function BIXGetDate()
	Local oDialog		:= Nil 
	Local oDateFrom		:= Nil 
	Local oDateTo		:= Nil 
	Local oTop			:= Nil
	Local oBotton		:= Nil 
	Local aEmpFil		:= {}
	Local oLayer		:= FWLayer():New()
	Local dDateFrom		:= CToD( "" )	
	Local dDateTo		:= CToD( "" )		
	Local lMark			:= .F. 
	Local bDblClick		:= { || aEmpFil[oBrowse:nAt][1] := ! aEmpFil[oBrowse:nAt][1] } 
	Local bData			:= { || If( aEmpFil[oBrowse:nAt][1],'LBOK','LBNO') }
	Local bHeaderClick	:= { || BIXMarkAll( aEmpFil ), oBrowse:Refresh() } 

 	SM0->( DBGoTop() )

	//-------------------------------------------------------------------
	// Lista todas as empresas e filiais.
	//-------------------------------------------------------------------      
    While SM0->( ! Eof() )
    	lMark := Alltrim( SM0->M0_CODIGO ) == Alltrim( cEmpAnt ) .AND. Alltrim( SM0->M0_CODFIL ) == Alltrim( cFilAnt ) 
    	aAdd( aEmpFil, { lMark, SM0->M0_CODIGO, SM0->M0_CODFIL, SM0->M0_FILIAL } )

     	SM0->(DbSkip())
    EndDo

	//-------------------------------------------------------------------
	// Monta o formulário.
	//-------------------------------------------------------------------                    
	DEFINE DIALOG oDialog TITLE STR0018 FROM 050, 150 TO 400,700 PIXEL //"Perfil de Extração"  
		//-------------------------------------------------------------------
		// Monta as sessões da tela. 
		//-------------------------------------------------------------------  
		oLayer:Init( oDialog )
		oLayer:addLine( "TOP"	, 30, .F.)
		oLayer:addLine( "BOTTOM", 70, .F.)
		oLayer:addCollumn( "TOP_ALL"	,100, .T. , "TOP")
		oLayer:addCollumn( "BOTTOM_ALL"	,100, .T. , "BOTTOM")
		oLayer:addWindow( "TOP_ALL"		, "TOP_WINDOW", STR0067, 100, .F., .T.,, "TOP") //Período
		oLayer:addWindow( "BOTTOM_ALL"	, "BOTTOM_WINDOW", STR0060, 95, .F., .T.,, "BOTTOM") //"Empresa e Filial"
		
		oTop 	:= oLayer:getWinPanel( "TOP_ALL", "TOP_WINDOW", "TOP" ) 
		oBottom := oLayer:getWinPanel( "BOTTOM_ALL", "BOTTOM_WINDOW", "BOTTOM" ) 

		//-------------------------------------------------------------------
		// Monta a lista de empresas e filiais. 
		//-------------------------------------------------------------------  	
		DEFINE FWBROWSE oBrowse DATA ARRAY ARRAY aEmpFil NO REPORT NO LOCATE NO CONFIG OF oBottom 
			//-------------------------------------------------------------------
			// Campo De.
			//-------------------------------------------------------------------
			@ 02,05 SAY STR0048 OF oTop PIXEL //"De"
			@ 10,05 MSGET oDateFrom VAR dDateFrom SIZE 125,10 OF oTop PIXEL PICTURE "@E 99/99/9999"
			
			//-------------------------------------------------------------------
			// Campo Até.
			//-------------------------------------------------------------------
			@ 02,140 SAY STR0049 OF oTop PIXEL //"Até"
			@ 10,140 MSGET oDateTo VAR dDateTo SIZE 125,10 OF oTop PIXEL PICTURE "@E 99/99/9999"
				
	    	//------------------------------------------------------------------- 
	        // Adiciona as colunas do Browse 
			//------------------------------------------------------------------- 
			ADD MARKCOLUMN oColumn DATA bData DOUBLECLICK bDblClick HEADERCLICK bHeaderClick OF oBrowse
	      	ADD COLUMN oColumn DATA {|| aEmpFil[oBrowse:nAt, 2] } TITLE STR0061 SIZE 02 OF oBrowse // "Empresa" 
	      	ADD COLUMN oColumn DATA {|| aEmpFil[oBrowse:nAt, 3] } TITLE STR0062 SIZE 12 OF oBrowse // "Filial" 
	      	ADD COLUMN oColumn DATA {|| aEmpFil[oBrowse:nAt, 4] } TITLE STR0063 SIZE 20 OF oBrowse // "Descrição" 
	      	
      	//------------------------------------------------------------------- 
      	// Ativa do Browse 
      	//------------------------------------------------------------------- 
      	ACTIVATE FWBROWSE oBrowse
	ACTIVATE DIALOG oDialog CENTERED ON INIT EnchoiceBar( oDialog, { || If( BIXMock( dDateFrom, dDateTo, aEmpFil ), oDialog:End(), ) }, { || oDialog:End() }, .F., {},,,.F.,.F.,.F.,.T., .F. )	
Return Nil 

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXModelValid
Faz a validação dos campos colocados no formulário do perfil.

@author  Helio Leal
@since   24/10/2014
/*/
//-------------------------------------------------------------------
Function BIXModelValid( oModel )
	Local nOperation	:= oModel:GetOperation()
	Local oModelArea	:= oModel:GetModel("MODEL_AREA")
	Local nEntity		:= 0
	Local lOk			:= .T.

	//-------------------------------------------------------------------
	// Validação Para operação de inserção.
	//-------------------------------------------------------------------
	If ( nOperation == MODEL_OPERATION_INSERT ) .Or. ( nOperation == MODEL_OPERATION_UPDATE )

		If nOperation == MODEL_OPERATION_INSERT
			//-------------------------------------------------------------------
			// Verifica se o código inserido não é um código reservado.
			//-------------------------------------------------------------------
			If oModel:GetValue( "MODEL_MAIN", "HRC_ID" ) == "BIXTSA"
				Help( ,, STR0045 + " - " + STR0054,, STR0055, 1, 0) // Atenção###"Campo Código"###'O Código BIXTSA está reservado para o Totvs Smart Analytics. Favor selecionar outro código.'
				lOk := .F.
			EndIf
		EndIf

		//-------------------------------------------------------------------
		// Verifica se há alguma área selecionada.
		//-------------------------------------------------------------------
		If lOk
			lOk := .F.

			For nEntity := 1 To oModelArea:Length()
		   		oModelArea:GoLine(nEntity)

		   		If ( oModelArea:GetValue("AREA_MARK") )
					lOk := .T.
				EndIf
			Next nEntity

			If !lOk
				Help( ,, STR0045 + " - " + STR0064,, STR0065, 1, 0) // Atenção###Seção Áreas###"Não há nenhuma área selecionada, por favor selecione no mínimo uma área com suas respectivas fatos e dimensões desejadas"
			EndIf
		EndIf
	EndIf
Return lOk

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXMarkTudo
Checkbox para desmarcar toda as opções da Dimensões.

@param oModel Objeto do modelo de dados do perfil de extração.

@author  Daniele Lemos
@since   19/06/2015
/*/
//-------------------------------------------------------------------
Static Function BIXMarkTudo( oPanel, oView )
	Local oModel			:= FWModelActive()
	Local oModelDimension 	:= oModel:GetModel( "MODEL_DIMENSION" )
	Local nOperation 		:= oModel:GetOperation()
	Local aModDimen			:= {}
	Local oFont				:= Nil
	Local oBtn				:= Nil
	Local oChk1				:= Nil
	Local lCheck			:= .T.
	Local nEntity			:= 0
	
	If 	nOperation == MODEL_OPERATION_INSERT
		lCheck := .T.
	Else
		//-------------------------------------------------------------------
		// Verifica se há alguma dimensão selecionada.
		//-------------------------------------------------------------------
		For nEntity := 1 To oModelDimension:Length()
			oModelDimension:GoLine(nEntity)
			Aadd(aModDimen, oModelDimension:GetValue("DIMENSION_MARK"))
		Next nEntity
		
		If (Ascan(aModDimen,.F.)) != 0
			lCheck := .F.
		EndIf
	EndIf

	//-------------------------------------------------------------------
	// Cria botão para para desmarcar as Dimensões
	//-------------------------------------------------------------------	
	DEFINE FONT oFont NAME "ARIAL" SIZE 0,-10 BOLD
	oPanel:Align := CONTROL_ALIGN_LEFT
	@02,03 CheckBox oChk1 Var lCheck Prompt STR0066 Size 60,9 On Change BIXDemiAll( lCheck, oView ) Pixel Of oPanel //Marcar / Desmarcar - STR0066
Return Nil


//-------------------------------------------------------------------
/*/{Protheus.doc} BIXMarkArea
Checkbox para desmarcar toda as opções da Dimensões.

@param oModel Objeto do modelo de dados do perfil de extração.

@author  Daniele Lemos
@since   19/10/2015
/*/
//-------------------------------------------------------------------
Static Function BIXMarkArea( oPanel, oView )
	Local oModel		:= FWModelActive()
	Local oModelArea	:= oModel:GetModel("MODEL_AREA")
	Local nOperation 	:= oModel:GetOperation()
	Local aModAre 		:= {}
	Local oFont			:= Nil
	Local oBtn			:= Nil
	Local oChk1			:= Nil
	Local lCheck		:= .T.
	Local nEntity		:= 0
		
	If 	nOperation == MODEL_OPERATION_INSERT
		lCheck := .T.
	Else
		//-------------------------------------------------------------------
		// Verifica se há alguma área selecionada.
		//-------------------------------------------------------------------
		For nEntity := 1 To oModelArea:Length()
			oModelArea:GoLine(nEntity)
			Aadd(aModAre, oModelArea:GetValue("AREA_MARK"))
		Next nEntity
		
		If (Ascan(aModAre,.F.)) != 0
			lCheck := .F.
		EndIf
	EndIf
	
	//-------------------------------------------------------------------
	// Cria botão para para desmarcar as Dimensões
	//-------------------------------------------------------------------	
	DEFINE FONT oFont NAME "ARIAL" SIZE 0,-10 BOLD
	oPanel:Align := CONTROL_ALIGN_LEFT
	@02,03 CheckBox oChk1 Var lCheck Prompt STR0066 Size 60,9 On Change BIXAreaAll( lCheck, oView ) Pixel Of oPanel //Marcar / Desmarcar - STR0066
Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXDemiAll
Chackbox para desmarcar toda as opções da Dimensões.

@param lCheck Retorna se o CheckBox de Desmarcar foi selecionado.

@author  Daniele Lemos
@since   19/10/2015
/*/
//-------------------------------------------------------------------
Static Function BIXDemiAll( lCheck, oView )
	Local oModel			:= FWModelActive()
	Local oModelDimension 	:= oModel:GetModel( "MODEL_DIMENSION" )
	Local nDimension		:= 0
	Local lMark				:= .F.
	
	Default lCheck			:= .F. 
	
	For nDimension := 1 To oModelDimension:Length()
		oModelDimension:GoLine( nDimension )
		
		//-------------------------------------------------------------------
		// Validação do checkbox, se está selecionado
		//-------------------------------------------------------------------
		If  ( lCheck == .F. .And. ( oModelDimension:GetValue("DIMENSION_MARK") ) == .T. )
			oModelDimension:LoadValue( "DIMENSION_MARK"  		,lMark )
		Else
			If  lCheck == .T. .And. ( oModelDimension:GetValue("DIMENSION_MARK") ) == .F.
				oModelDimension:LoadValue( "DIMENSION_MARK"  		,.T.)
			EndIf
		EndIf				
	Next nDimension 
	
	//-------------------------------------------------------------------
	// Posiciona na primeira linha.
	//-------------------------------------------------------------------
	oModelDimension:GoLine( 1 )
	
	//-------------------------------------------------------------------
	// Atualiza a interface.
	//-------------------------------------------------------------------
	oView:Refresh("VIEW_DIMENSION")	
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXAreaAll
Chackbox para desmarcar toda as opções da Dimensões.

@param lCheck Retorna se o CheckBox de Desmarcar foi selecionado.

@author  Daniele Lemos
@since   19/10/2015
/*/
//-------------------------------------------------------------------
Static Function BIXAreaAll( lCheck, oView )
	Local oModel			:= FWModelActive()
	Local oModelArea		:= oModel:GetModel("MODEL_AREA")
	Local oModelFact		:= oModel:GetModel("MODEL_FACT")
	Local oModelDimension 	:= oModel:GetModel( "MODEL_DIMENSION" )
	Local nArea				:= 0
	Local nFact				:= 0
	Local nDimension		:= 0
	Local lMark				:= .F.
	
	Default lCheck			:= .F. 
	
	For nArea := 1 To oModelArea:Length()		
		oModelArea:GoLine(nArea)
		
		//-------------------------------------------------------------------
		// Validação do checkbox, se está selecionado
		//-------------------------------------------------------------------
		If  lCheck == .F. .And. ( oModelArea:GetValue("AREA_MARK") ) == .T.
			oModelArea:LoadValue( "AREA_MARK"  		,lMark  )
		Else
			If  lCheck == .T. .And. ( oModelArea:GetValue("AREA_MARK") ) == .F.
				lMark := .T.
				oModelArea:LoadValue( "AREA_MARK"  		,lMark  )
			EndIf
		EndIf		
	Next nArea
	
	For nFact := 1 To oModelFact:Length()		
		oModelFact:GoLine(nFact)
		
		//-------------------------------------------------------------------
		// Validação do checkbox, se está selecionado
		//-------------------------------------------------------------------
		If  lCheck == .T. .And. ( oModelArea:GetValue("AREA_MARK") ) == .F. .Or. ( lCheck == .F. .And. ( oModelArea:GetValue("AREA_MARK") ) == .F. )
			oModelFact:LoadValue( "FACT_MARK", lMark  )
		Else
			If  lCheck == .T. .And. ( oModelArea:GetValue("AREA_MARK") ) == .T.
				lMark := .T.
				oModelFact:LoadValue( "FACT_MARK", lMark  )
			EndIf
		EndIf		
	Next nFact	
	
	For nDimension := 1 To oModelDimension:Length()		
		oModelDimension:GoLine( nDimension )
		
		//-------------------------------------------------------------------
		// Validação do checkbox, se está selecionado
		//-------------------------------------------------------------------
		If  lCheck == .T. .And. ( oModelArea:GetValue("AREA_MARK") ) == .F. .Or. ( lCheck == .F. .And. ( oModelArea:GetValue("AREA_MARK") ) == .F. )
			oModelDimension:LoadValue( "DIMENSION_MARK", lMark  )
		Else
			If  lCheck == .T. .And. ( oModelArea:GetValue("AREA_MARK") ) == .T.
				lMark := .T.
				oModelDimension:LoadValue( "DIMENSION_MARK", lMark  )
			EndIf
		EndIf		
	Next nDimension

	//-------------------------------------------------------------------
	// Posiciona na primeira linha.
	//-------------------------------------------------------------------
	oModelDimension:GoLine( 1 )
	oModelArea:GoLine( 1 )
	oModelFact:GoLine( 1 )
	
	//-------------------------------------------------------------------
	// Atualiza a interface.
	//-------------------------------------------------------------------
	oView:Refresh("VIEW_AREA")
	oView:Refresh("VIEW_FACT")
	oView:Refresh("VIEW_DIMENSION")
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXMigrate
Realiza a migraçao perfil de extração dos arquivos INTERVAL.prf e 
PROFILE.prf para os arquivos HRB e HRC, no banco de dados, respectiva_
mente. 

@author  Valdiney V GOMES
@since   25/04/2016
/*/
//-------------------------------------------------------------------
Static Function BIXMigrate()
	Local cRDD 		:= ""
	Local cTemp 	:= ""
	Local cPath		:= "\BIEXTRACTOR\" 
	Local cInterval := "INTERVAL.PRF"
	Local cProfile 	:= "EXTRACTOR.PRF"

	//-------------------------------------------------------------------
	// Recupera o RDD dos arquivos locais. 
	//-------------------------------------------------------------------
	cRDD := Iif( ( "CTREE" $ RealRDD() ), "CTREECDX", "DBFCDX" )

	//-------------------------------------------------------------------
	// Localiza a tabela de perfil de extração. 
	//-------------------------------------------------------------------
	If ( File( cPath + cProfile ) )
		//-------------------------------------------------------------------
		// Define o alias temporário. 
		//-------------------------------------------------------------------  
		cTemp := GetNextAlias()
	
		//-------------------------------------------------------------------
		// Abre a tabela do perfil de extração. 
		//-------------------------------------------------------------------  			
		DBUseArea( .T., cRDD, cPath + cProfile, cTemp, .T., .F. )	

		//-------------------------------------------------------------------
		// Migra os dados do perfil para o banco de dados. 
		//-------------------------------------------------------------------		
		While ! (cTemp)->( Eof() )
			RecLock( "HRC", .T. )		
				HRC->HRC_ID 	:= (cTemp)->PRF_COD
				HRC->HRC_TITLE	:= (cTemp)->PRF_TITLE
				HRC->HRC_AREA	:= (cTemp)->PRF_AREA
				HRC->HRC_FACT	:= (cTemp)->PRF_FACT	
				HRC->HRC_DIMEN  := (cTemp)->PRF_DIMEN
				HRC->HRC_TYPE	:= (cTemp)->PRF_TYPE				
			HRC->( MSUnlock() )
			
			(cTemp)->( DBSkip() )
		Enddo
	EndIf

	//-------------------------------------------------------------------
	// Localiza a tabela de intevalos do perfil de extração. 
	//-------------------------------------------------------------------  
	If ( File( cPath + cInterval ) )
		//-------------------------------------------------------------------
		// Define o alias temporário. 
		//-------------------------------------------------------------------  
		cTemp := GetNextAlias()
	
		//-------------------------------------------------------------------
		// Abre a tabela de intervalos. 
		//-------------------------------------------------------------------  			
		DBUseArea( .T., cRDD, cPath + cInterval, cTemp, .T., .F. )	

		//-------------------------------------------------------------------
		// Migra os dados dos intervalos para o banco de dados. 
		//-------------------------------------------------------------------		
		While ! (cTemp)->( Eof() )
			RecLock( "HRB", .T. )		
				HRB->HRB_PROFIL := (cTemp)->INT_PROF
				HRB->HRB_FACT	:= (cTemp)->INT_FACT
				HRB->HRB_INITIA	:= (cTemp)->INT_FROM
				HRB->HRB_FINAL	:= (cTemp)->INT_TO			
			HRB->( MSUnlock() )
			
			(cTemp)->( DBSkip() )
		Enddo
	EndIf
Return Nil