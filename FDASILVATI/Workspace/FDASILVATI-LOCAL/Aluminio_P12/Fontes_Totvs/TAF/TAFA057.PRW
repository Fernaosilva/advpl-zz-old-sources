#INCLUDE "PROTHEUS.CH" 
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "TAFA057.CH"
//-------------------------------------------------------------------
/*/{Protheus.doc} TAFA057 - Identificação do Item (Produtos/Serviços)
@author Mauro A. Gonçalves
@since 23/07/2012
@version 1.0

/*/
//------------------------------------------------------------------
Function TAFA057
Local	oBrw	:= FWmBrowse():New()

oBrw:SetDescription( STR0001 ) //Identificação do Item (Produtos/Serviços)
oBrw:SetAlias( 'C1L')
C1L->(DbsetOrder(1))
oBrw:SetMenuDef( 'TAFA057' )
oBrw:Activate()  

Return
//-------------------------------------------------------------------
/*/{Protheus.doc} MenuDef
Funcao generica MVC com as opcoes de menu

@author Mauro A. Gonçalves
@since 23/07/2012
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function MenuDef()

Local aFuncao := {}
Local aRotina := {}

Aadd( aFuncao, { "" , "Taf057Vld" , "2" } )
aRotina	:=	xFunMnuTAF( "TAFA057" , , aFuncao )

Return( aRotina )
//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Funcao generica MVC do model

@return oModel - Objeto do Modelo MVC

@author Mauro A. Gonçalves
@since 23/07/2012
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ModelDef()

Local 	oStruC1L	:= 	FWFormStruct( 1, 'C1L' )
Local 	oStruC1M	:= 	FWFormStruct( 1, 'C1M' )
Local 	oStruT25	:= 	Nil
Local   oModel 	    := 	MPFormModel():New( 'TAFA057' ,,,{|oModel| SaveModel(oModel)} )

oModel:AddFields  ('MODEL_C1L', /*cOwner*/, oStruC1L)
oModel:AddGrid    ('MODEL_C1M', 'MODEL_C1L', oStruC1M)

oModel:GetModel   ( 'MODEL_C1M' ):SetOptional( .T. )
oModel:GetModel   ( 'MODEL_C1M' ):SetUniqueLine( {'C1M_DTALT','C1M_HRALT','C1M_CTDANT' } )
oModel:SetRelation( 'MODEL_C1M', { { 'C1M_FILIAL', 'xFilial( "C1M" )' } , { "C1M_ID" , "C1L_ID" } }, C1M->( IndexKey( 1 ) ) )

//TRATAMENTO PARA DICIONARIO DESATUALIZADO(12.1.8)
If AliasInDic("T25")
	oStruT25		  := FWFormStruct( 1, 'T25' )
	oModel:AddGrid    ('MODEL_T25', 'MODEL_C1L', oStruT25)
	oModel:GetModel   ( 'MODEL_T25' ):SetOptional( .T. )
	oModel:GetModel   ( 'MODEL_T25' ):SetUniqueLine( {'T25_IDINSU'} )
	oModel:SetRelation( 'MODEL_T25', { { 'T25_FILIAL', 'xFilial( "T25" )' } , { "T25_ID" , "C1L_ID" } }, T25->( IndexKey( 1 ) ) )
EndIf

oModel:GetModel( "MODEL_C1L" ):SetPrimaryKey( { "C1L_CODIGO" } )

Return oModel                              

//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
Funcao generica MVC do View

@return oView - Objeto da View MVC

@author Mauro A. Gonçalves
@since 23/07/2012
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ViewDef()
Local oModel 	:= 	FWLoadModel( 'TAFA057' )
Local oStruC1L 	:= 	FWFormStruct( 2, 'C1L' )
Local oStruC1M 	:= 	FWFormStruct( 2, 'C1M' )
Local oStruT25 	:= 	Nil
Local oView 	:= 	FWFormView():New()

oView:SetModel( oModel )

oView:AddField( 'VIEW_C1L', oStruC1L, 'MODEL_C1L' )
oView:EnableTitleView( 'VIEW_C1L', STR0001 ) //Identificação do Item (Produtos/Serviços)

oView:AddGrid ( 'VIEW_C1M', oStruC1M, 'MODEL_C1M' )
oView:EnableTitleView( 'VIEW_C1M', STR0002 ) //Alteração da Identificação do Item (Produtos/Serviços)

//TRATAMENTO PARA DICIONARIO DESATUALIZADO(12.1.8)
If AliasInDic("T25")
	oStruT25	:= FWFormStruct( 2, 'T25' )
	oView:AddGrid ( 'VIEW_T25', oStruT25, 'MODEL_T25' )
	oView:EnableTitleView( 'VIEW_T25', STR0003 ) //Consumo específico Padronizado
EndIf

/*-----------------------------------------------------------------------------------
Estrutura do Folder
-------------------------------------------------------------------------------------*/
oView:CreateHorizontalBox("PAINEL_PRINCIPAL",69)
oView:CreateFolder("FOLDER_PRINCIPAL","PAINEL_PRINCIPAL")  

oView:CreateHorizontalBox("PAINEL_INFERIOR",31)
oView:CreateFolder("FOLDER_INFERIOR","PAINEL_INFERIOR")  

oView:AddSheet("FOLDER_INFERIOR","ABA01",STR0002) 
oView:CreateHorizontalBox("PAINEL_C1M",100,,,"FOLDER_INFERIOR","ABA01") //C1M

//TRATAMENTO PARA DICIONARIO DESATUALIZADO(12.1.8)
If AliasInDic("T25")
	oView:AddSheet("FOLDER_INFERIOR","ABA02",STR0003) 
	oView:CreateHorizontalBox("PAINEL_T25",100,,,"FOLDER_INFERIOR","ABA02") //T25
EndIf

oView:SetOwnerView( 'VIEW_C1L', 'PAINEL_PRINCIPAL' ) 
oView:SetOwnerView( 'VIEW_C1M', 'PAINEL_C1M' )

//TRATAMENTO PARA DICIONARIO DESATUALIZADO(12.1.8)
If AliasInDic("T25")
	oView:SetOwnerView( 'VIEW_T25', 'PAINEL_T25' ) 
	
	/*-----------------------------------------------------------------------------------
		Esconde campos de controle interno
	-------------------------------------------------------------------------------------*/
	oStruT25:RemoveField( "T25_ID" )
	 
EndIf

Return oView

//-------------------------------------------------------------------
/*/{Protheus.doc} SaveModel
Funcao de gravacao dos dados, chamada no final, no momento da
confirmacao do modelo

@param  oModel -> Modelo de dados
@return .T.

@author Anderson Costa
@since 28/04/2014
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function SaveModel(oModel)
	
	Local nOperation    := oModel:GetOperation()
	Local nI            := 0  
	Local nX 		    := 0
	Local nlY           := 0
	
	Local nC1M  	 	:= 0
	Local cNumCpo    	:= ""
	Local cCTDAnt    	:= ""
	
	Local aGravaC1M  	:= {}
	Local aC1L		 	:= {}
	Local aC1LMemo	    := {}
	
	Local oModelC1L  	:= Nil
	Local oModelC1M  	:= Nil
	Local oModelT25  	:= Nil
	Local nPosId		:= 0
	Local cExclCmp	    := ""
	Local cUsoCmp		:= ""
	Local clAlias		:= "C1L"
	Local aCmpC1L	   	:= {}
	Local nCmpAnt		:= 0
	Local nPos			:= 0
	Local cAux			:= ""
	Local cHora			:= ""
	
	Begin Transaction
	
	If nOperation == MODEL_OPERATION_UPDATE
		
		/*+------------------------------------------------------+
		  | Data:28.08.2014	     	                 				 |
		  | Responsável: Evandro dos Santos Oliveira             |
		  | Descrição da Alteração: Grava campos modificados na  |
		  | tabela C1M para gravar o histórico 			   	 	 |
		  +------------------------------------------------------+*/ 	
		oModelC1M := oModel:GetModel( "MODEL_C1M" )
		oModelC1L := oModel:GetModel( "MODEL_C1L" )
		
		nPosId := aScan(oModelC1L:aDataModel[1],{|x|AllTrim(x[1]) == "C1L_ID"})
		
		DBSelectArea(clAlias)
		DBSetOrder(3)
		If C1L->(MsSeek(xFilial("C1L")+(oModelC1L:aDataModel[ 1, nPosId , 2 ]) ) )
		
			cExclCmp := "C1L_FILIAL|C1L_ID|C1L_DCODIN" 
			aCmpC1L := xFunGetSX3(clAlias, cExclCmp,.F.)
			
			aEval(aCmpC1L,{|x|IIf(!(AllTrim(x[2]) $ cExclCmp);
			,(aAdd(aC1L,{x[2],(clAlias)->&(x[2])}),cUsoCmp += AllTrim(x[2]) + "|"),.F.)})
			
		EndIf
	
		aEval(oModelC1L:aDataModel[1],{|mdC1L| IIf(!(mdC1L[1] $ cExclCmp) .And. (mdC1L[1] $ cUsoCmp);
		,aAdd(aC1LMemo,mdC1L[2]),.F.)})
		
		nCmpAnt := oModel:GetModel( "MODEL_C1M" ):Length()

		cHora	:= Time()
		
		For nI := 1 to Len(aC1L)
			If aC1L[nI][2] <> aC1LMemo[nI]
			
				cHora := IncTime(cHora, 00, 00, 01 )
			
				cNumCpo := Posicione("C2Q",4,xFilial("C2Q")+Alltrim(Substr((aC1L[nI][1]),5,6)),"C2Q_ID")
				cCTDAnt := TAFRtCmp(aC1L[nI][2],aC1L[nI][1])
				aAdd(aGravaC1M,{	Date() 	    ,;
									cHora		,;
									cNumCpo 	,;
									cCTDAnt	    ,;
									aC1L[nI][1]})
									
			EndIf
			
		Next
				
		For nC1M := 1 to Len( aGravaC1M )
		
			If (nCmpAnt == 1 .And. !Empty(oModel:GetValue( "MODEL_C1M","C1M_DTALT"))) .Or.;
			   (nCmpAnt > 1)
			   
				oModel:GetModel( 'MODEL_C1M' ):lValid	:= .T.
				oModel:GetModel( "MODEL_C1M" ):AddLine()  
			EndIf
			
			If !Empty(aGravaC1M[nC1M][1])
				
				oModel:LoadValue( "MODEL_C1M", "C1M_DTALT"  , aGravaC1M[nC1M][1] )
				oModel:LoadValue( "MODEL_C1M", "C1M_HRALT"  , aGravaC1M[nC1M][2] ) 
				oModel:LoadValue( "MODEL_C1M", "C1M_NRCAMP" , aGravaC1M[nC1M][3] )
				oModel:LoadValue( "MODEL_C1M", "C1M_CTDANT" , aGravaC1M[nC1M][4] )
				
			EndIf
			
		Next 
		
		TAFAltStat( "C1L", " " )
		
	EndIf
	
	FwFormCommit( oModel )
	
End Transaction 
	
Return .T.

//-------------------------------------------------------------------
/*/{Protheus.doc} TAFRtCmp (Função Auxiliar)
Converte valores de outros tipo em caracter

@param  xPar	  - Conteudo do Campo
@return cCTDAnt - Conteudo normalizado

@author Evandro dos Santos Oliveira
@since 28/08/2014
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function TAFRtCmp(xPar,cCampo)

	Local cCTDAnt := ""

	If Type(cCampo) == "C"
	
		cCTDAnt  := AllTrim(xPar)
		
		If cCTDAnt == ""
			cCTDAnt := "Campo sem conteúdo / Vazio" // Incluir Define !!!
		EndIf
	ElseIf Type(cCampo) == "N"
		cCTDAnt := AllTrim(Str(xPar))
	ElseIf Type(cCampo) == "D"
		cCTDAnt := DTOC(xPar)
	ElseIf Type(cCampo) == "L"
		cCTDAnt := IIf (xPar,".T.",".F.")
	Else
		cCTDAnt := xPar
	EndIf

Return (cCTDAnt)

//-------------------------------------------------------------------
/*/{Protheus.doc} TAF057Vld

Funcao que valida os dados do registro posicionado,
verificando se ha incoerencias nas informacoes

lJob - Informa se foi chamado por Job

@return .T.

@author Anderson Costa
@since 28/04/2014
@version 1.0
/*/                                                                                                                                          
//-------------------------------------------------------------------
Function TAF057Vld(cAlias,nRecno,nOpc,lJob)

Local aLogErro	:= {}
Local cStatus		:= ""
Local cChave		:= ""
Local cC1MKey		:= ""			
Local aHora     	:= {}  
Local lValido  	:= .T.   
Local cHora		:= "" 

Default lJob := .F. 

//Garanto que o Recno seja da tabela referente ao cadastro principal
nRecno := C1L->( Recno() )

If C1L->C1L_STATUS $ ( " |1" )

	//---------------------
	// Campos obrigatórios
	//---------------------
	If Empty(C1L->C1L_CODIGO)
		AADD(aLogErro,{"C1L_CODIGO","000010", "C1L",nRecno }) //STR0010 - "Campo Inconsistente ou Vazio"
	EndIf

	If Empty(C1L->C1L_DESCRI)
		AADD(aLogErro,{"C1L_DESCRI","000010", "C1L",nRecno }) //STR0010 - "Campo Inconsistente ou Vazio"
	EndIf

	If Empty(C1L->C1L_UM)
		AADD(aLogErro,{"C1L_UM","000010", "C1L",nRecno }) //STR0010 - "Campo Inconsistente ou Vazio"
	EndIf

	//------------------
	// Consultas padrão
	//------------------
	
	If !Empty(C1L->C1L_UM)
		//Chave de busca na tabela FILHO ou Consulta padrao
		cChave := C1L->C1L_UM
		xValRegTab("C1J",cChave,3,,@aLogErro,, { "C1L", "C1L_UM", nRecno } )
	EndIf	
	
	If !Empty(C1L->C1L_CODNCM)
		//Chave de busca na tabela FILHO ou Consulta padrao
		cChave := C1L->C1L_CODNCM
		xValRegTab("C0A",cChave,3,,@aLogErro,, { "C1L", "C1L_CODNCM", nRecno } )
	EndIf	

	If !Empty(C1L->C1L_CODGEN)
		//Chave de busca na tabela FILHO ou Consulta padrao
		cChave := C1L->C1L_CODGEN
		xValRegTab("C3Z",cChave,3,,@aLogErro,, { "C1L", "C1L_CODGEN", nRecno } )
	EndIf	
	
	If !Empty(C1L->C1L_CODSER)
		//Chave de busca na tabela FILHO ou Consulta padrao
		cChave := C1L->C1L_CODSER
		xValRegTab("C0B",cChave,3,,@aLogErro,, { "C1L", "C1L_CODSER", nRecno } )
	EndIf	
	
	If !Empty(C1L->C1L_CODANP)
		//Chave de busca na tabela FILHO ou Consulta padrao
		cChave := C1L->C1L_CODANP
		xValRegTab("C0G",cChave,3,,@aLogErro,, { "C1L", "C1L_CODANP", nRecno } )
	EndIf
	
	If !Empty(C1L->C1L_CODIND)
		//Chave de busca na tabela FILHO ou Consulta padrao
		cChave := C1L->C1L_CODIND
		xValRegTab("C3X",cChave,3,,@aLogErro,, { "C1L", "C1L_CODIND", nRecno } )
	EndIf
	
	If !Empty(C1L->C1L_ORIMER)
		//Chave de busca na tabela FILHO ou Consulta padrao
		cChave := C1L->C1L_ORIMER
		xValRegTab("C03",cChave,3,,@aLogErro,, { "C1L", "C1L_ORIMER", nRecno } )
	EndIf		
			

	//--------
	// Combos
	//--------
	If !C1L->C1L_ESTOQ $ ('1|2|3| ') // Demetrio - 20/08/2014 - Acrescentado a opção ' ' - em branco - nas opções do combo.
		AADD(aLogErro,{"C1L_ESTOQ","000006", "C1L",nRecno }) //STR0006 - "Conteúdo do campo não condiz com as opções possíveis"   
	EndIf	

	C1M->( DBSetOrder(1) )	
	cC1MKey := C1L->C1L_ID
	If C1M->( MsSeek( xFilial("C1M") + cC1MKey ) )

		Do While !C1M->( Eof() ) .And. cC1MKey == C1M->C1M_ID

			//---------------------
			// Campos obrigatórios
			//---------------------
			If Empty(C1M->C1M_DTALT)
				AADD(aLogErro,{"C1M_DTALT","000010", "C1L",nRecno }) 			//STR0010 - "Campo Inconsistente ou Vazio"
			EndIf
			
			If Empty(C1M->C1M_CTDANT)
				AADD(aLogErro,{"C1M_CTDANT","000010", "C1L",nRecno }) 			//STR0010 - "Campo Inconsistente ou Vazio"
			EndIf

			If Empty(C1M->C1M_NRCAMP)
				AADD(aLogErro,{"C1M_NRCAMP","000010", "C1L",nRecno }) 			//STR0010 - "Campo Inconsistente ou Vazio"
			Else
				//Valida Consulta Padrão
				cChave := C1M->C1M_NRCAMP
				xValRegTab("C2Q",cChave,3,,@aLogErro,, { "C1L", "C1M_NRCAMP", nRecno } )
			EndIf	
			
			If Empty(C1M->C1M_HRALT)
				AADD(aLogErro,{"C1M_HRALT","000010", "C1L",nRecno }) 			//STR0010 - "Campo Inconsistente ou Vazio"
			Else  
		   		aHora := StrTokArr(C1M->C1M_HRALT,":")
		       If Len(aHora) <> 3
		       	AADD(aLogErro,{"C1M_HRALT","000007", "C1L",nRecno }) 		//STR0007 - "Hora Inconsistente ou Vazia"       
		       Else
			   		If Val(aHora[1]) > 23   .OR. Val(aHora[2]) > 59 .OR. Val(aHora[3]) > 59 
			       	AADD(aLogErro,{"C1M_HRALT","000007", "C1L",nRecno }) 	//STR0007 - "Hora Inconsistente ou Vazia"            
			       Endif
			        
			       If Len(Alltrim(aHora[1])) <> 2  .OR. Len(Alltrim(aHora[2])) <> 2 .OR. Len(Alltrim(aHora[3])) <> 2 
			       	AADD(aLogErro,{"C1M_HRALT","000007", "C1L",nRecno }) 	//STR0007 - "Hora Inconsistente ou Vazia"       
			       Endif 
				EndIf    
		    EndIf
			C1M->( DbSkip() )
		EndDo
	EndIf
	
	//TRATAMENTO PARA DICIONARIO DESATUALIZADO(12.1.8)
	If AliasInDic("T25")
		/*----------------------------------------------------------
				Validações do Registro 0210
		----------------------------------------------------------*/
			
			("T25")->( DbSetOrder( 1 ) )
			("T25")->( DbSeek ( xFilial("T25")+C1L->C1L_ID) )
				
			//Laço para geração dos registros filhos
			While T25->(!Eof()) .And. (xFilial("T25")+T25->T25_ID == xFilial("C1L")+C1L->C1L_ID)
				
				cIdTipo  := POSICIONE("C1L",3, xFilial("C1L")+T25->T25_IDINSU ,"C1L_TIPITE")
				cCodTipo := POSICIONE("C2M",3, xFilial("C2M")+cIdTipo ,"C2M_CODIGO")
					
				If cCodTipo <> '00' .AND. cCodTipo <> '01' .AND. cCodTipo <> '02' .AND. cCodTipo <> '03' .AND. cCodTipo <> '04';
					.AND. cCodTipo <> '05' .AND. cCodTipo <> '10'
					
					AADD(aLogErro,{"T25_IDINSU","000685","C1L",nRecno}) //STR0658 - "Somente podem ser informados nesse campo itens cujos seus tipos sejam iguais a 00, 01, 02, 03, 04, 05 e 10."	
				EndIf
				
				T25->( dbSkip() )
			EndDo
	EndIf
	//Atualizo o Status do registro
	cStatus := Iif(Len(aLogErro) > 0,"1","0")
	TAFAltStat( "C1L", cStatus )
	
Else
	AADD(aLogErro,{"C1L_ID","000305","C1L",nRecno}) //Registros que já foram transmitidos ao Fisco, não podem ser validados
EndIf

//Não apresento o alert quando utilizo o JOB para validar
If !lJob
	xValLogEr(aLogErro)
EndIf	

Return(aLogErro)
