#INCLUDE "BIXDEFS.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXPerformance
Função de acesso direto ao método de processamento do extrator.
	
@author  Valdiney V GOMES
@version P12 
@since   11/03/2014
/*/
//-------------------------------------------------------------------
Function BIXPerformance( aParam )
	BIXPerformance():BIXPerformance( aParam )
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXPerformance
Representação do extrator.

@author  Valdiney V GOMES
@version P12 
@since   11/03/2014
/*/
//-------------------------------------------------------------------
Class BIXPerformance from BIXProcess
	Method New() CONSTRUCTOR
	Method BIXPerformance() CONSTRUCTOR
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
Method New() class BIXPerformance
Return Self   
 
//-------------------------------------------------------------------
/*/{Protheus.doc} BIXNoSX
Identifica se é utilizado dicionário de dados.  
           
@Return lNoSX	Identifica se a tabela é criada via código. 

@author  Valdiney V GOMES
@version P12 
@since   11/03/2014
/*/
//------------------------------------------------------------------- 
Method BIXNoSX() class BIXPerformance
Return .T.  

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXNoSXTable
Define a estrutura da tabela destino.  
           
@Return aStruct	Estrutura de campos e índices da tabela. 

@author  Valdiney V GOMES
@version P12 
@since   11/03/2014
/*/
//------------------------------------------------------------------- 
Method BIXNoSXTable() class BIXPerformance 
    Local aFields   := {}  
    Local aIndexes := {}  
	 
	aAdd( aFields, {"HOE_EMPRES"   	, "C", 32, 0, UK} ) //Empresa
	aAdd( aFields, {"HOE_ESTABL"   	, "C", 32, 0, UK} ) //Estabelecimento
	aAdd( aFields, {"HOE_UNDNEG"   	, "C", 32, 0, UK} ) //Unidade de Negócio    
	aAdd( aFields, {"HOE_FILATV"   	, "C", 32, 0, UK} ) //Filial Atividade
	aAdd( aFields, {"HOE_TIPTRA"   	, "C", 32, 0, UK} ) //Tipo de Transporte
	aAdd( aFields, {"HOE_SERTRA"   	, "C", 32, 0, UK} ) //Serviço de Transporte
	aAdd( aFields, {"HOE_SEROPE"   	, "C", 32, 0, FK, "SX5"} ) //Serviço Operacional
	aAdd( aFields, {"HOE_TAREFA"   	, "C", 32, 0, FK, "SX5"} ) //Tarefa
	aAdd( aFields, {"HOE_ATIVID"   	, "C", 32, 0, FK, "SX5"} ) //Atividade
	aAdd( aFields, {"HOE_TIPOPE"   	, "C", 32, 0, UK} ) //Tipo Operação
	aAdd( aFields, {"HOE_VIAGEM"   	, "C", 32, 0, FK, "DTQ"} ) //Viagem  
	
	aAdd( aFields, {"HOE_DATA"   	, "D", 08, 0} ) 
	aAdd( aFields, {"HOE_PERFOR"   	, "N", 10, 0} ) 
	
	aAdd( aIndexes, {"HOE_ISTCIA", "HOE_LINPRO", "HOE_FILIAL"} )  
Return { aFields, aIndexes }
   
//-------------------------------------------------------------------
/*/{Protheus.doc} BIXPerformance
Apresenta informações relacionadas a performance de viagem. 
A performance de entrega é calculada utilizando a data estimada 
para entrega e a data real de entrega.

@param aParam	Parâmetros para execução do extrator, onde: 
				aParam[1] -> Empresa
				aParam[2] -> Filial
				aParam[3] -> Período Inicial
				aParam[4] -> Período Final 
				
@author  Valdiney V GOMES
@version P12 
@since   11/03/2014  
/*/
//-------------------------------------------------------------------
Method BIXPerformance(aParam) class BIXPerformance
	Self:BIXProcess( aParam, Nil, "HOE" )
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
@since   11/03/2014  
/*/
//-------------------------------------------------------------------
Method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXPerformance    
    Local aAlias	   		:= {} 
    Local nDayToMinute	:= 0
    Local nHourToMinute := 0  
    Local nMinute   	:= 0
 
   	Private cTemp 	:= GetNextAlias()

	//-------------------------------------------------------------------
	// Cria a área de trabalho temporária. 
	//------------------------------------------------------------------- 	  	  	 
	BIXMainFlow( cTemp, cDataDe, cDataAte )

	//-------------------------------------------------------------------
	// Define a regra de validação de integridade referencial. 
	//-------------------------------------------------------------------    
	aAdd( aAlias, { "SX5" , 1 , { "'L4'", "(cTemp)->DTW_SERVIC" }  , "HO3", {"HOE_SEROPE"}, .T. } )  //Serviço Operacional 
 	aAdd( aAlias, { "SX5" , 1 , { "'L2'", "(cTemp)->DTW_TAREFA" }  , "HO4", {"HOE_TAREFA"}, .T. } )  //Tarefa
 	aAdd( aAlias, { "SX5" , 1 , { "'L3'", "(cTemp)->DTW_ATIVID" }  , "HO5", {"HOE_ATIVID"}, .T. } )  //Atividade
 	aAdd( aAlias, { "DTQ" , 1 , {"(cTemp)->DTW_VIAGEM" }  		   , "HO7", {"DTQ_VIAGEM"}, .T. } )  //Viagem
 
	//-------------------------------------------------------------------
	// Itera por todos os registros do fluxo principal. 
	//-------------------------------------------------------------------  
 	While ! ( cTemp )->( Eof() ) 
 		(cAlias)->( dbAppend() ) 
 		
		//-------------------------------------------------------------------
		// Valida integridade dos lookups... 
		//-------------------------------------------------------------------  
 		BIXVldIntegridade( cAlias, @aAlias )
 		
 		//-------------------------------------------------------------------
		// Grava os lookups validados... 
		//------------------------------------------------------------------- 
 		BIXGravaLookUp( cAlias, aAlias )   
 		
  		//-------------------------------------------------------------------
		// ...e os lookups sem validação. 
		//-------------------------------------------------------------------  
		(cAlias)->HOE_FILATV  	:= BIXVldFilial(( cTemp )->DTW_FILATI, "DTW_FILATI" )
		(cAlias)->HOE_TIPTRA	:= ( cTemp )->DTW_TIPTRA
		(cAlias)->HOE_SERTRA 	:= ( cTemp )->DTW_SERTMS
		(cAlias)->HOE_TIPOPE	:= ( cTemp )->DTW_TIPOPE 

   		//-------------------------------------------------------------------
		// Calcula e grava a Performance. 
		//-------------------------------------------------------------------   			
		nDayToMinute   			:= ( nBIVal( ( cTemp )->DTW_DATPRE - ( cTemp )->DTW_DATREA ) ) * 1440 
       	nHourToMinute  			:= ( nBIVal( Substr( ( cTemp )->DTW_HORPRE, 1, 2 ) ) - nBIVal( Substr( ( cTemp )->DTW_HORREA, 1, 2 ) ) ) * 60
       	nMinute        			:= ( nBIVal( Substr( ( cTemp )->DTW_HORPRE, 3, 4 ) ) - nBIVal( Substr( ( cTemp )->DTW_HORREA, 3, 4 ) )  )  
 		(cAlias)->HOE_PERFOR  	:= ( nDayToMinute + nHourToMinute + nMinute ) 

   	 	//-------------------------------------------------------------------
		// Grava os campos data. 
		//------------------------------------------------------------------- 	
     	(cAlias)->HOE_DATA   	:= ( cTemp )->DTW_DATREA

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
No fluxo principal serão considerados todos os registros da tabela DTW 
(Operações de Transporte) da filial corrente cujo o conteúdo do campo 
DTW_STATUS seja igual a "2" (Encerrado), considerando apenas os apontamentos 
realizados e não cancelado.

@param cDataDe	 Data inicial de extração. 
@param cDataAte	 Data final de extração. 

@author  Valdiney V GOMES
@version P12 
@since   10/03/2014  
/*/
//-------------------------------------------------------------------
Static Function BIXMainFlow( cTemp, cDataDe, cDataAte )
	Local cFlow 	:= ""  

	cFlow += " SELECT" 
	cFlow += " 		DTW.DTW_FILATI,
	cFlow += " 		DTW.DTW_TIPTRA,
	cFlow += " 		DTW.DTW_SERTMS,
	cFlow += " 		DTW.DTW_SERVIC,
	cFlow += " 		DTW.DTW_TAREFA,
	cFlow += " 		DTW.DTW_ATIVID,
	cFlow += " 		DTW.DTW_TIPOPE,
	cFlow += " 		DTW.DTW_VIAGEM,
	cFlow += " 		DTW.DTW_DATREA,
	cFlow += " 		DTW.DTW_DATPRE, 
	cFlow += " 		DTW.DTW_HORPRE, 
	cFlow += " 		DTW.DTW_HORREA 
	cFlow += " FROM " + RetSQLName("DTW") + " DTW"
	cFlow += " WHERE 
	cFlow += "		DTW.DTW_FILIAL = '" + xFilial("DTW") + "'"
	cFlow += "	   	AND"                   
	cFlow += "		DTW.DTW_DATREA BETWEEN '" + cDataDe + "' AND '" + cDataAte + "'"              
	cFlow += "		AND" 
	cFlow += " 		DTW.DTW_STATUS = '2'
	cFlow += "		AND" 
	cFlow += "	   	DTW.D_E_L_E_T_ = ''"   	 	 

	//-------------------------------------------------------------------
	// Transforma a query em ANSI. 
	//-------------------------------------------------------------------  	
	cFlow := ChangeQuery( cFlow )  

	//-------------------------------------------------------------------
	// Abre a área de trabalho temporária. 
	//-------------------------------------------------------------------  	
	DBUseArea( .T., "TOPCONN", TCGenQry( ,,cFlow ), cTemp, .T., .F. )

	//-------------------------------------------------------------------
	// Converte os campos do tipo data. 
	//-------------------------------------------------------------------  	
	TcSetField( cTemp, "DTW_DATREA", "D", 8, 0 )   
	TcSetField( cTemp, "DTW_DATPRE", "D", 8, 0 )    
Return Nil