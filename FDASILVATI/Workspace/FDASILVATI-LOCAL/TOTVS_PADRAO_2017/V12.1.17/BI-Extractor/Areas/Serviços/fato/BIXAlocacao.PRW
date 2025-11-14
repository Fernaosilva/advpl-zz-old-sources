#INCLUDE "BIXDEFS.CH" 

#DEFINE ALOCADO	"01"
#DEFINE OCIOSO	"02"
#DEFINE FOLGA 	"03"

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXAlocacao
Função de acesso direto ao método de processamento do extrator.
	
@author  Valdiney V GOMES
@version P12 
@since   31/03/2014
/*/
//-------------------------------------------------------------------
Function BIXAlocacao( aParam )
	BIXAlocacao():BIXAlocacao( aParam )
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXAlocacao
Representação do extrator.

@author  Valdiney V GOMES
@version P12 
@since   31/03/2014
/*/
//-------------------------------------------------------------------
Class BIXAlocacao from BIXProcess
	Method New() CONSTRUCTOR
	Method BIXAlocacao() CONSTRUCTOR
	Method BIXAdvPL() 
	Method BIXNoSXTable()        
 	Method BIXNoSX()   
EndClass
         
//-------------------------------------------------------------------
/*/{Protheus.doc} New  
Construtor padrão.  

@author  Valdiney V GOMES
@since   07/03/2014
/*/
//-------------------------------------------------------------------  
Method New() class BIXAlocacao
Return Self   
 
//-------------------------------------------------------------------
/*/{Protheus.doc} BIXNoSX
Identifica se é utilizado dicionário de dados.  
           
@Return lNoSX	Identifica se a tabela é criada via código. 

@author  Valdiney V GOMES
@version P12 
@since   31/03/2014
/*/
//------------------------------------------------------------------- 
Method BIXNoSX() class BIXAlocacao
Return .T.  

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXNoSXTable
Define a estrutura da tabela destino.  
           
@Return aStruct	Estrutura de campos e índices da tabela. 

@author  Valdiney V GOMES
@version P12 
@since   31/03/2014
/*/
//------------------------------------------------------------------- 
Method BIXNoSXTable() class BIXAlocacao 
    Local aFields   := {}  
    Local aIndexes := {}  
	 
	aAdd( aFields, {"HOR_EMPRES"   	, "C", 32, 0, UK} ) //Empresa
	aAdd( aFields, {"HOR_ESTABL"   	, "C", 32, 0, UK} ) //Estabelecimento
	aAdd( aFields, {"HOR_SITATE"  	, "C", 32, 0, UK} ) //Situação do Atendente
	aAdd( aFields, {"HOR_ATENDE"   	, "C", 32, 0, FK, "AA1"} ) //Atendente  
	aAdd( aFields, {"HOR_CCUSTO"   	, "C", 32, 0, FK, "CTT"} ) //Centro de Custo
	aAdd( aFields, {"HOR_TURNO"    	, "C", 32, 0, FK, "SR6"} ) //Turno
	aAdd( aFields, {"HOR_CARGO"   	, "C", 32, 0, FK, "SRJ"} ) //Cargo
	  
	aAdd( aFields, {"HOR_DATA"  	, "D", 8, 0} ) 
	aAdd( aFields, {"HOR_DTEXTR"  	, "D", 8, 0} ) 
	aAdd( aFields, {"HOR_QTDAGE"  	, "N", 4, 0} ) 
	
	aAdd( aIndexes, {"HOR_ISTCIA", "HOR_LINPRO", "HOR_FILIAL"} )  
Return { aFields, aIndexes }
   
//-------------------------------------------------------------------
/*/{Protheus.doc} BIXAlocacao
Apresenta informações referente a agenda de alocações dos atendentes, 
prestadores de serviços.

@param aParam	Parâmetros para execução do extrator, onde: 
				aParam[1] -> Empresa
				aParam[2] -> Filial
				aParam[3] -> Período Inicial
				aParam[4] -> Período Final 
				
@author  Valdiney V GOMES
@version P12 
@since   31/03/2014  
/*/
//-------------------------------------------------------------------
Method BIXAlocacao(aParam) class BIXAlocacao
	Self:BIXProcess( aParam, Nil, "HOR" )
return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXAdvPL
Método responsável pela extração dos dados. 

@param cAlias	 Alias temporário. 
@param cDataDe	 Data inicial de extração. 
@param cDataAte	 Data final de extração. 
@param aStruct	 Estrutura da tabela origem.    

@author  Valdiney V GOMES
@version P12 
@since   31/03/2014  
/*/
//-------------------------------------------------------------------
Method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXAlocacao    
    Local aAlias	   	:= {} 
    Local aDinamicAlias	:= {}   
	Local cCostCenter 	:= ''
	Local cShift   		:= ''
	Local cJob 			:= ''  
	Local cSequence		:= Nil 
	Local dDate			:= Nil 
	Local dAdmission	:= Nil 
	Local dDismiss   	:= Nil 
    Local nDay			:= 0   
    Local lAllocated	:= .F. 
 
   	Private cTemp 	:= GetNextAlias()

	//-------------------------------------------------------------------
	// Cria a área de trabalho temporária. 
	//------------------------------------------------------------------- 	  	  	 
	BIXMainFlow( cTemp, cDataDe, cDataAte )

	//-------------------------------------------------------------------
	// Define a regra de validação de integridade referencial. 
	//-------------------------------------------------------------------    
	aAdd( aAlias, { "AA1" , 1 , { "(cTemp)->AA1_CODTEC" }, "HOH", {"AA1_CODTEC"}, .T. } )  //Atendente           

	//-------------------------------------------------------------------
	// Itera por todos os registros do fluxo principal. 
	//-------------------------------------------------------------------  
 	While ! ( cTemp )->( Eof() )   	  
 	   	aDinamicAlias	:= {}  

 	   	cCostCenter := (cTemp)->AA1_CC
 	 	cShift 		:= (cTemp)->AA1_TURNO 
 	 	cJob 		:= (cTemp)->AA1_FUNCAO 
 	 	cSequence  	:= Nil
 	 	dAdmission	:= Nil
 	 	dDismiss	:= Date()   	
 	        
 	 	//-------------------------------------------------------------------
		// Para o preenchimento dos campos de dimensões Centro de Custo, Turno 
		// e Cargo é necessário verificar o preenchimento do campo AA1_CDFUNC. 
		// Caso o campo esteja com o código do funcionário devidamente cadastrado, 
		// utiliza-se os campos de dimensões vindos da tabela SRA. 
		//------------------------------------------------------------------- 
 	   	If ! ( Empty( ( cTemp )->AA1_CDFUNC ) )
 	   		If ( SRA->( MsSeek( ( cTemp )->AA1_FUNFIL + ( cTemp )->AA1_CDFUNC ) ) )   		 
 	   		 	cCostCenter	:= SRA->RA_CC 
	 	   		cShift 	   	:= SRA->RA_TNOTRAB 
	 	   		cJob		:= SRA->RA_CODFUNC 	
	 	   		cSequence	:= SRA->RA_SEQTURN  
	 	   		dAdmission	:= SRA->RA_ADMISSA 
				dDismiss	:= If ( Empty( SRA->RA_DEMISSA ), Date(), SRA->RA_DEMISSA )     
 	   		EndIf    
 	   	EndIf   

		//-------------------------------------------------------------------
		// Define a regra de validação de integridade referencial 'Alias de'. 
		//-------------------------------------------------------------------  		       
 		aAdd( aDinamicAlias, { "SR6" , 1 , { cBIStr( cShift, .T. )}    	 , "HJU", {"R6_TURNO"}, .T. } )  //Turno          
 		aAdd( aDinamicAlias, { "CTT" , 1 , { cBIStr( cCostCenter, .T. )} , "HJ5", {"CTT_CUSTO"}, .T. } ) //Centro de Custo  		       
  		aAdd( aDinamicAlias, { "SRJ" , 1 , { cBIStr( cJob, .T. )}  		 , "HJP", {"RJ_FUNCAO"}, .T. } )  //Cargo   
 		       
 	 	//-------------------------------------------------------------------
		// Itera pelos registros do subfluxo. 
		//------------------------------------------------------------------- 
 		For nDay := StoD( cDataAte ) - STod( cDataDe ) To 0 Step - 1  
 			dDate 		:= ( StoD( cDataAte ) - nDay ) 
 			lAllocated 	:= .F. 
          
	 	 	//-------------------------------------------------------------------
			// Identifica se o atendente é funcionário na data da agenda. 
			//-------------------------------------------------------------------  
			If ( ( ! ( dAdmission == Nil ) .And. dDate < dAdmission ) .Or. ( dDate > dDismiss ) ) 
		 		Loop    
		   	EndIf 		
			
 	 		(cAlias)->( dbAppend() ) 

 	 		//-------------------------------------------------------------------
			// Valida integridade dos lookups... 
			//-------------------------------------------------------------------  
	 		BIXVldIntegridade( cAlias, @aAlias )
	 		BIXVldIntegridade( cAlias, @aDinamicAlias )                                     

	 		//-------------------------------------------------------------------
			// Grava os lookups validados... 
			//------------------------------------------------------------------- 
	 		BIXGravaLookUp( cAlias, aAlias ) 
	 		BIXGravaLookUp( cAlias, aDinamicAlias )    

            //-------------------------------------------------------------------
			// Grava a Situação do Atendente. 
			//-------------------------------------------------------------------              
 			If ( TxDiaTrab( dDate, cShift, cSequence ) )   
 		    	If ( ABB->( MsSeek( xFilial("ABB") + (cTemp)->AA1_CODTEC  + DToS( dDate ) ) ) )   		 
 		    		While ! ABB->( Eof() ) .And. ( ABB->ABB_FILIAL == xFilial("ABB") )  .And. ( ABB->ABB_CODTEC == (cTemp)->AA1_CODTEC ) 
 		    			//------------------------------------------------------------------- 
 		    			// Verifica se o atendente possui agenda para a data da agenda analisada. 
 		    			// Esta verificação deve ser realizada identificando a data da agenda entre 
 		    			// as datas ABB_DTINI e ABB_DTFIM de agendas ativas (ABB_ATIVO = 1).
 		    		 	//------------------------------------------------------------------- 
 		    		   	If ( ( dDate >= ABB->ABB_DTINI ) .And. ( dDate <= ABB->ABB_DTFIM ) .And. ( ABB->ABB_ATIVO == "1" ) )    
 		    		   		lAllocated := .T. 
							Exit  
 		    		   	EndIf 
 		    		   	  
 		    	   		ABB->( DBSkip() )		
 		    		EndDo 		    	
 		    	EndIf 		                     
				                
				(cAlias)->HOR_SITATE := If ( lAllocated, ALOCADO, OCIOSO )
 		 	Else
 		 		(cAlias)->HOR_SITATE := FOLGA
 			EndIf 
 	  
 			//-------------------------------------------------------------------
			// Grava a Quantidade. 
			//-------------------------------------------------------------------		          
 			(cAlias)->HOR_QTDAGE	:= 1			
 			
 			//-------------------------------------------------------------------
			// Grava a Data da Agenda. 
			//-------------------------------------------------------------------  
 			(cAlias)->HOR_DATA 		:= dDate        
 		Next nDay
 		( cTemp )->( DBSkip() ) 
 	EndDo 
 		  
 	//-------------------------------------------------------------------
	// Fecha a área de trabalho temporária. 
	//-------------------------------------------------------------------  		  
 	If ! ( Select( cTemp ) == 0 )
 		( cTemp )->( DBCloseArea() ) 
 	EndIf 		
return   
 
//-------------------------------------------------------------------
/*/{Protheus.doc} BIXMainFlow
O fluxo principal de dados considera as informações dos atendente (AA1), 
gerando para cada dia pertencente ao range de datas indicado pelo usuário 
para a extração, um registro na tabela fato. O Atendente e a Data da Agenda 
serão os parâmetros chaves para determinar as demais informações da tabela fato.

@param cDataDe	 Data inicial de extração. 
@param cDataAte	 Data final de extração. 

@author  Valdiney V GOMES
@version P12 
@since   31/03/2014  
/*/
//-------------------------------------------------------------------
Static Function BIXMainFlow( cTemp, cDataDe, cDataAte )
	Local cFlow 	:= ""  

	cFlow += " SELECT" 
	cFlow += " 		AA1.AA1_CC,"
	cFlow += " 		AA1.AA1_TURNO,"   
	cFlow += " 		AA1.AA1_FUNCAO,"   
	cFlow += " 		AA1.AA1_CODTEC,"  
	cFlow += " 		AA1.AA1_FUNFIL,"  
	cFlow += " 		AA1.AA1_CDFUNC"   
	cFlow += " FROM " + RetSQLName("AA1") + " AA1"
	cFlow += " WHERE 
	cFlow += "		AA1.AA1_FILIAL = '" + xFilial("AA1") + "'"         
	cFlow += "		AND" 
	cFlow += "	   	AA1.D_E_L_E_T_ = ' '"   	 	 

	//-------------------------------------------------------------------
	// Transforma a query em ANSI. 
	//-------------------------------------------------------------------  	
	cFlow := ChangeQuery( cFlow )  

	//-------------------------------------------------------------------
	// Abre a área de trabalho temporária. 
	//-------------------------------------------------------------------  	
	DBUseArea( .T., "TOPCONN", TCGenQry( ,,cFlow ), cTemp, .T., .F. )  

Return Nil