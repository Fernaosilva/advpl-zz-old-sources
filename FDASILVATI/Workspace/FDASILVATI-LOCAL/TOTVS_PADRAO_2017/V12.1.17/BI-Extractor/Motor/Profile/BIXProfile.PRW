#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWBROWSE.CH"
#INCLUDE "FWMVCDEF.CH"  
#INCLUDE "BIXPROFILE.CH"       
#include "BIXDefs.ch"

Static __aTable    
    
//-------------------------------------------------------------------
/*/{Protheus.doc} BIXOpenProfile
Define a estrutura da tabela do perfil de extração e realiza a criação, 
abertura e ajustes na estrutura do arquivo. 

@author  Valdiney V GOMES
@since   14/11/2013
/*/
//-------------------------------------------------------------------
Function BIXOpenProfile()   
	Local oProfile 		:= Nil   
	Local oInterval 		:= Nil 
	Local nTable			:= 1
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
	Local oBrowse		:= Nil
	Local oColumn		:= Nil

	BIXOpenProfile()

	//-------------------------------------------------------------------
	// Faz a carga da modelagem somente das áreas que podem ser apresentadas 
	//-------------------------------------------------------------------
	BIXLoadModelagem() 

	//-------------------------------------------------------------------
	// Monta a lista de perfis de extração. 
	//-------------------------------------------------------------------
  	DEFINE FWMBROWSE oBrowse ALIAS "HRC"
		oBrowse:SetDescription( STR0001 ) //"Cadastro de Perfis de Extracao"
		oBrowse:DisableDetails()
		
		ADD COLUMN oColumn DATA {|| HRC_ID } 		TITLE STR0002 OF oBrowse //"Perfil"
		ADD COLUMN oColumn DATA {|| HRC_TITLE } 	TITLE STR0003 OF oBrowse //"Descrição"
	ACTIVATE FWBROWSE oBrowse  
Return NIL
       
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
	
	ADD OPTION aRotina TITLE STR0004 ACTION "VIEWDEF.BIXProfile" 	OPERATION 2 ACCESS 0 //"Visualizar"
	ADD OPTION aRotina TITLE STR0005 ACTION "VIEWDEF.BIXProfile" 	OPERATION 3 ACCESS 0 //"Incluir"
	ADD OPTION aRotina TITLE STR0006 ACTION "VIEWDEF.BIXProfile" 	OPERATION 4 ACCESS 0 //"Alterar"
	ADD OPTION aRotina TITLE STR0007 ACTION "VIEWDEF.BIXProfile"	OPERATION 5 ACCESS 0 //"Excluir"
	ADD OPTION aRotina TITLE STR0041 ACTION "BIXPrfViewMock" 		OPERATION 6 ACCESS 0 // "Executar Perfil"
	ADD OPTION aRotina TITLE STR0052 ACTION "BIXPrfTSAForm" 		OPERATION 2 ACCESS 0 // "Perfil Padrão Totvs Smart Analytics" 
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
	Local oModel			:= MPFormModel():New( "BIXPROFILE", /*bPreValidacao*/, { | oModel | BIXPrfMValid( oModel ) }/*bPosValidacao*/, { | oModel | BIXCommitProfile( oModel ) } /*bCommit*/, /*bCancel*/ )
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
	oAreaStruct:AddField("ID"		,"ID", "AREA_ID" 		, "C" ,03 , 0 , /*bValid*/, /*bWhen*/, /*aValues*/ ,/*lObrigat*/, /*bInit*/,/*lKey*/, /*lNoUpd*/,   /*lVirtual*/) 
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
	oFactStruct:AddField(STR0012, STR0012, "FACT_TITLE" 	, "C" ,60 , 0 , /*bValid*/,/*bWhen*/, /*aValues*/ ,/*lObrigat*/, /*bInit*/,/*lKey*/, /*lNoUpd*/,   /*lVirtual*/) //"Fato" 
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
	oModel:AddGrid( "MODEL_FACT"		, "MODEL_MAIN", oFactStruct, /*bLinePre*/, /*bLinePost*/, /*bPreVal*/, { |oModel, nLine| BIXVldPerFact( oModel ) } /*bPosVal*/, {||{}}/*bLoad*/)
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
	oModel:SetActivate( { |oModel| BIXPrfMArea( oModel ),  BIXPrfMFact( oModel ), BIXPrfMDimension( oModel ), oModel:lModify := .F. } )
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
	oViewAreaStruct:AddField("AREA_ID"    		,"02",oAreaStruct:GetProperty("AREA_ID"      ,MODEL_FIELD_TITULO),oAreaStruct:GetProperty("AREA_ID"     ,MODEL_FIELD_TOOLTIP), /*aHelp*/ ,"C" ,/*cPicture*/,/*bPictVar*/,/*cLookUp*/,.F./*lCanChange*/,/*cFolder*/,/*cGroup*/,/*aComboValues*/,/*nMaxLenCombo*/,/*cIniBrow*/)
	oViewAreaStruct:AddField("AREA_TITLE"    	,"03",oAreaStruct:GetProperty("AREA_TITLE"    ,MODEL_FIELD_TITULO),oAreaStruct:GetProperty("AREA_TITLE"   ,MODEL_FIELD_TOOLTIP), /*aHelp*/ ,"C" ,/*cPicture*/,/*bPictVar*/,/*cLookUp*/,.F./*lCanChange*/,/*cFolder*/,/*cGroup*/,/*aComboValues*/,/*nMaxLenCombo*/,/*cIniBrow*/)
	oViewAreaStruct:Activate()    
	
	//-------------------------------------------------------------------
	// Estrutura do grid de fatos. 
	//-------------------------------------------------------------------	   
	oViewFactStruct	:= FWFormViewStruct():New()
	oViewFactStruct:AddField("FACT_MARK"   ,"01",oFactStruct:GetProperty("FACT_MARK"    ,MODEL_FIELD_TITULO),oFactStruct:GetProperty("FACT_MARK"  ,MODEL_FIELD_TOOLTIP), /*aHelp*/ ,"L" ,/*cPicture*/,/*bPictVar*/,/*cLookUp*/,/*lCanChange*/,/*cFolder*/,/*cGroup*/,/*aComboValues*/,/*nMaxLenCombo*/,/*cIniBrow*/)
   	oViewFactStruct:AddField("FACT_TABLE"   ,"02",oFactStruct:GetProperty("FACT_TABLE"    ,MODEL_FIELD_TITULO),oFactStruct:GetProperty("FACT_TABLE"  ,MODEL_FIELD_TOOLTIP), /*aHelp*/ ,"C" ,/*cPicture*/,/*bPictVar*/,/*cLookUp*/,.F./*lCanChange*/,/*cFolder*/,/*cGroup*/,/*aComboValues*/,/*nMaxLenCombo*/,/*cIniBrow*/)
   	oViewFactStruct:AddField("FACT_TITLE"     ,"03",oFactStruct:GetProperty("FACT_TITLE"      ,MODEL_FIELD_TITULO),oFactStruct:GetProperty("FACT_TITLE"    ,MODEL_FIELD_TOOLTIP), /*aHelp*/ ,"C" ,/*cPicture*/,/*bPictVar*/,/*cLookUp*/,.F./*lCanChange*/,/*cFolder*/,/*cGroup*/,/*aComboValues*/,/*nMaxLenCombo*/,/*cIniBrow*/)
  	oViewFactStruct:AddField("FACT_FROM"   ,"04",oFactStruct:GetProperty("FACT_FROM"    ,MODEL_FIELD_TITULO),oFactStruct:GetProperty("FACT_FROM"  ,MODEL_FIELD_TOOLTIP), /*aHelp*/ ,"C" ,/*cPicture*/,/*bPictVar*/, /*cLookUp*/,/*lCanChange*/,/*cFolder*/,/*cGroup*/,/*aComboValues*/,/*nMaxLenCombo*/,/*cIniBrow*/)
  	oViewFactStruct:AddField("FACT_TO"      ,"05",oFactStruct:GetProperty("FACT_TO"       ,MODEL_FIELD_TITULO),oFactStruct:GetProperty("FACT_TO"     ,MODEL_FIELD_TOOLTIP), /*aHelp*/ ,"C" ,/*cPicture*/,/*bPictVar*/, /*cLookUp*/,/*lCanChange*/,/*cFolder*/,/*cGroup*/,/*aComboValues*/,/*nMaxLenCombo*/,/*cIniBrow*/)
	oViewFactStruct:Activate()
	             
	//-------------------------------------------------------------------
	// Estrutura do grid de dimensões. 
	//-------------------------------------------------------------------	      
	oViewDimensionStruct:= FWFormViewStruct():New()
	oViewDimensionStruct:AddField("DIMENSION_MARK"   ,"01",oDimensionStruct:GetProperty("DIMENSION_MARK"    ,MODEL_FIELD_TITULO),oDimensionStruct:GetProperty("DIMENSION_MARK"    ,MODEL_FIELD_TOOLTIP), /*aHelp*/ ,"L" ,/*cPicture*/,/*bPictVar*/,/*cLookUp*/,/*lCanChange*/,/*cFolder*/,/*cGroup*/,/*aComboValues*/,/*nMaxLenCombo*/,/*cIniBrow*/)
   	oViewDimensionStruct:AddField("DIMENSION_TABLE"   ,"02",oDimensionStruct:GetProperty("DIMENSION_TABLE"    ,MODEL_FIELD_TITULO),oDimensionStruct:GetProperty("DIMENSION_TABLE"    ,MODEL_FIELD_TOOLTIP), /*aHelp*/ ,"C" ,/*cPicture*/,/*bPictVar*/,/*cLookUp*/,.F./*lCanChange*/,/*cFolder*/,/*cGroup*/,/*aComboValues*/,/*nMaxLenCombo*/,/*cIniBrow*/)
   	oViewDimensionStruct:AddField("DIMENSION_TITLE" ,"03",oDimensionStruct:GetProperty("DIMENSION_TITLE"  ,MODEL_FIELD_TITULO),oDimensionStruct:GetProperty("DIMENSION_TITLE"  ,MODEL_FIELD_TOOLTIP), /*aHelp*/ ,"C" ,/*cPicture*/,/*bPictVar*/,/*cLookUp*/,.F./*lCanChange*/,/*cFolder*/,/*cGroup*/,/*aComboValues*/,/*nMaxLenCombo*/,/*cIniBrow*/)
   	oViewDimensionStruct:AddField("DIMENSION_PROTHEUS" ,"04",oDimensionStruct:GetProperty("DIMENSION_PROTHEUS"  ,MODEL_FIELD_TITULO),oDimensionStruct:GetProperty("DIMENSION_TITLE"  ,MODEL_FIELD_TOOLTIP), /*aHelp*/ ,"C" ,/*cPicture*/,/*bPictVar*/,/*cLookUp*/,.F./*lCanChange*/,/*cFolder*/,/*cGroup*/,/*aComboValues*/,/*nMaxLenCombo*/,/*cIniBrow*/)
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
	//------------------------------------------------------------------
    oView:AddOtherObject("PANEL", {|oPanel| BIXMarkDimen( oPanel, oView )})
    oView:AddOtherObject("PANEL2", {|oPanel2| BIXMarkArea( oPanel2, oView )})    
      
	//-------------------------------------------------------------------
	// Definição da tela para a disposição dos componentes. 
	//-------------------------------------------------------------------
	oView:CreateHorizontalBox( "SUPERIOR", 18 )
	oView:CreateHorizontalBox( "INFERIOR", 82 )  
	oView:CreateVerticalBox( "INFERIOR_ESQUERDO",  25, "INFERIOR" )
	oView:CreateVerticalBox( "INFERIOR_CENTRAL" ,  50, "INFERIOR" )	
	oView:CreateVerticalBox( "INFERIOR_DIREITO" ,  25, "INFERIOR" )	
	oView:CreateHorizontalBox( "INF_DIREITO1", 96, "INFERIOR_DIREITO" )
	oView:CreateHorizontalBox( "INF_DIREITO2", 04, "INFERIOR_DIREITO" )
	oView:CreateHorizontalBox( "INF_CENTRAL1", 96, "INFERIOR_CENTRAL" )
	oView:CreateHorizontalBox( "INF_CENTRAL2", 04, "INFERIOR_CENTRAL" )
	oView:CreateHorizontalBox( "INF_ESQUERDO1", 96, "INFERIOR_ESQUERDO" )
	oView:CreateHorizontalBox( "INF_ESQUERDO2", 04, "INFERIOR_ESQUERDO" )
                          
	//-------------------------------------------------------------------
	// Posicionamento dos componentes em tela. 
	//-------------------------------------------------------------------
	oView:SetOwnerView( "VIEW_MAIN", "SUPERIOR" )
	oView:SetOwnerView( "VIEW_AREA"		, "INF_ESQUERDO1" )     
	oView:SetOwnerView( "VIEW_FACT"		, "INF_CENTRAL1" )   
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
    oView:SetFieldAction( "AREA_MARK"  , { |oView, cIDView, cField, xValue| BIXPrfVArea( oView, cIDView, cField, xValue ) } )
    oView:SetFieldAction( "FACT_MARK"  , { |oView, cIDView, cField, xValue| BIXPrfVFact( oView, cIDView, cField, xValue ) } )   
    oView:SetFieldAction( "DIMENSION_MARK"  , { |oView, cIDView, cField, xValue| BIXPrfVDimension( oView, cIDView, cField, xValue ) } )  
	//-------------------------------------------------------------------
	// Habilita a exibição do novo componente de grid. 
	//-------------------------------------------------------------------       
    oView:SetViewProperty( "VIEW_AREA", "ENABLENEWGRID" )     
    oView:SetViewProperty( "VIEW_FACT", "ENABLENEWGRID" )
    oView:SetViewProperty( "VIEW_DIMENSION", "ENABLENEWGRID" )   
    
	//-------------------------------------------------------------------
	// Habilita a pesquisa no grid. 
	//-------------------------------------------------------------------         
 	oView:SetViewProperty( "VIEW_AREA", "GRIDSEEK" )     
    oView:SetViewProperty( "VIEW_FACT", "GRIDSEEK" )
    oView:SetViewProperty( "VIEW_DIMENSION", "GRIDSEEK" ) 
    
 	//-------------------------------------------------------------------
	// Ação do botão confirmar. 
	//-------------------------------------------------------------------    
    oView:SetCloseOnOk( { || .T. } )  
Return oView                                                 
          
//-------------------------------------------------------------------
/*/{Protheus.doc} BIXCommitProfile
Realiza a gravação da tabela BIEXTRACTOR.PRF das informações disponíveis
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
		   		
				If ( HRB->( DBSeek( oModel:GetValue( "MODEL_MAIN", "HRC_ID" ) + oModelFact:GetValue("FACT_TABLE") ) ) )
					RecLock( "HRB", .F. ) 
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
						HRB->HRB_PROFIL 	:= oModel:GetValue( "MODEL_MAIN", "HRC_ID" )
						HRB->HRB_FACT 	:= oModelFact:GetValue("FACT_TABLE")
						HRB->HRB_INITIA 	:= AllTrim( oModelFact:GetValue("FACT_FROM") )
						HRB->HRB_FINAL 	:= AllTrim( oModelFact:GetValue("FACT_TO") )
					MsUnlock()				   
				Next nEntity		
	
				HRC->HRC_FACT 	:= cBIConcatWSep( "|", aEntity )			
	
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
/*/{Protheus.doc} BIFDay
Retorna o primeiro dia do mês e ano solicitado. 
            
@param xDate 		Data ou Mês utilizado para definir a data.
@param nType 		Tipo de retorno. Ver função Lastday 
@return dDate 		Primeiro dia do mês. 

@author  Valdiney V GOMES
@since   08/09/2014
/*/
//-------------------------------------------------------------------
Function BIFDay( xDate, nType )
Return BIXFirstDay( xDate, nType )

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
Return BIXLastDay( xDate, nType )   
           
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
/*/{Protheus.doc} BIXMarkDimen
Checkbox para desmarcar toda as opções da Dimensões.

@param oPanel 	Carrega as informações da tela que ficará o botão. 
@param oView	Interface do perfil de extração.

@author  Daniele Lemos
@since   19/06/2015
/*/
//-------------------------------------------------------------------
Static Function  BIXMarkDimen( oPanel, oView )
	Local oModel				:= FWModelActive()
	Local oModelDimension 	:= oModel:GetModel( "MODEL_DIMENSION" )
	Local nOperation 			:= oModel:GetOperation()
	Local aModDimen			:= {}
	Local oFont				:= Nil
	Local oBtn					:= Nil
	Local oChk1				:= Nil
	Local lCheck				:= .T.
	Local nEntity				:= 0
	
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
	@02,03 CheckBox oChk1 Var lCheck Prompt STR0066 Size 60,9 On Change BIXPrfDimen( lCheck, oView ) Pixel Of oPanel //Marcar / Desmarcar - STR0066
Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXMarkArea
Checkbox para desmarcar toda as opções da Dimensões.

@param oPanel 	Carrega as informações da tela que ficará o botão. 
@param oView	Interface do perfil de extração.

@author  Daniele Lemos
@since   28/10/2015
/*/
//-------------------------------------------------------------------
Static Function  BIXMarkArea( oPanel, oView )
	Local oModel		:= FWModelActive()
	Local oModelArea	:= oModel:GetModel("MODEL_AREA")
	Local nOperation 	:= oModel:GetOperation()
	Local aModAre := {}
	Local oFont		:= Nil
	Local oBtn			:= Nil
	Local oChk2		:= Nil
	Local lCheck2		:= .T.
	Local nEntity		:= 0
	
	If 	nOperation == MODEL_OPERATION_INSERT
		lCheck2 := .T.
	Else
		//-------------------------------------------------------------------
		// Verifica se há alguma área selecionada.
		//-------------------------------------------------------------------
			For nEntity := 1 To oModelArea:Length()
				oModelArea:GoLine(nEntity)
				Aadd(aModAre, oModelArea:GetValue("AREA_MARK"))
			Next nEntity
			
			If (Ascan(aModAre,.F.)) != 0
				lCheck2 := .F.
			EndIf
	EndIf
	
	//-------------------------------------------------------------------
	// Cria botão para para desmarcar as Dimensões
	//-------------------------------------------------------------------
	DEFINE FONT oFont NAME "ARIAL" SIZE 0,-10 BOLD
	oPanel:Align := CONTROL_ALIGN_LEFT
	@02,03 CheckBox oChk2 Var lCheck2 Prompt STR0066 Size 60,9 On Change BIXPrfArea( lCheck2, oView ) Pixel Of oPanel //Marcar / Desmarcar - STR0066
Return 

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXPrfDimen
Checkbox para desmarcar toda as opções da Dimensões.

@param oView	Interface do perfil de extração.

@author  Daniele Lemos
@since   28/10/2015
/*/
//-------------------------------------------------------------------
Static Function BIXPrfDimen( lCheck, oView )
	Local oModel				:= FWModelActive()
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
				oModelDimension:LoadValue( "DIMENSION_MARK"  		,lMark  )
			Else 
			If  lCheck == .T. .And. ( oModelDimension:GetValue("DIMENSION_MARK") ) == .F.
					oModelDimension:LoadValue( "DIMENSION_MARK" , .T.) 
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
/*/{Protheus.doc} BIXPrfArea
Checkbox para marcar e desmarcar toda as opções das áreas.

@param lCheck Retorna se o CheckBox de Marcar/Desmarcar foi selecionado. 

@author  Daniele Lemos
@since   28/10/2015
/*/
//-------------------------------------------------------------------
Static Function BIXPrfArea( lCheck, oView )
	Local oModel				:= FWModelActive()
	Local oModelArea			:= oModel:GetModel("MODEL_AREA")	
	Local oModelFact			:= oModel:GetModel("MODEL_FACT")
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
			oModelFact:LoadValue( "FACT_MARK"  		,lMark  )
		Else
			If  lCheck == .T. .And. ( oModelArea:GetValue("AREA_MARK") ) == .T.
				lMark := .T.	
				oModelFact:LoadValue( "FACT_MARK"  		,lMark  )
			EndIf
		EndIf
	Next nFact
		
	For nDimension := 1 To oModelDimension:Length()		
		oModelDimension:GoLine( nDimension )
			
		//-------------------------------------------------------------------
		// Validação do checkbox, se está selecionado
		//-------------------------------------------------------------------
		If  lCheck == .T. .And. ( oModelArea:GetValue("AREA_MARK") ) == .F. .Or. ( lCheck == .F. .And. ( oModelArea:GetValue("AREA_MARK") ) == .F. )
			oModelDimension:LoadValue( "DIMENSION_MARK"  		,lMark  )
		Else
			If  lCheck == .T. .And. ( oModelArea:GetValue("AREA_MARK") ) == .T.
				lMark := .T.	
				oModelDimension:LoadValue( "DIMENSION_MARK"  		,lMark  )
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

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXChooseProfile
Consulta específica para perfis de extração.

@param cVariable Variável que será atualizada pela consulta. 

@author  Valdiney V GOMES
@since   11/11/2013
/*/
//-------------------------------------------------------------------
Function BIXChooseProfile( cVariable )
Return BIXPrfSXBProfile( @cVariable )            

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
Return BIXPrfValid()