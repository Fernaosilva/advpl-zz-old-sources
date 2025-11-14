#INCLUDE "BIXDEFS.CH"
      
#DEFINE BIX_TODAY 	Date()
#DEFINE BIX_NOW 		Substr( Time(), 1, 2 ) + Substr( Time(), 4, 2 )

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXOciosidade
Função de acesso direto ao método de processamento do extrator.
	
@author  Valdiney V GOMES
@version P12 
@since   13/03/2014
/*/
//-------------------------------------------------------------------
Function BIXOciosidade( aParam )
	BIXOciosidade():BIXOciosidade( aParam )
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXOciosidade
Representação do extrator.

@author  Valdiney V GOMES
@version P12 
@since   13/03/2014
/*/
//-------------------------------------------------------------------
Class BIXOciosidade from BIXProcess
	Method New() CONSTRUCTOR
	Method BIXOciosidade() CONSTRUCTOR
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
Method New() class BIXOciosidade
Return Self   
 
//-------------------------------------------------------------------
/*/{Protheus.doc} BIXNoSX
Identifica se é utilizado dicionário de dados.  
           
@Return lNoSX	Identifica se a tabela é criada via código. 

@author  Valdiney V GOMES
@version P12 
@since   13/03/2014
/*/
//------------------------------------------------------------------- 
Method BIXNoSX() class BIXOciosidade
Return .T.  

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXNoSXTable
Define a estrutura da tabela destino.  
           
@Return aStruct	Estrutura de campos e índices da tabela. 

@author  Valdiney V GOMES
@version P12 
@since   13/03/2014
/*/
//------------------------------------------------------------------- 
Method BIXNoSXTable() class BIXOciosidade 
    Local aFields   := {}  
    Local aIndexes  := {}  
	 
	aAdd( aFields, {"HOB_EMPRES"   	, "C", 32, 0, UK} ) //Empresa
	aAdd( aFields, {"HOB_ESTABL"   	, "C", 32, 0, UK} ) //Estabelecimento
	aAdd( aFields, {"HOB_UNDNEG"   	, "C", 32, 0, UK} ) //Unidade de Negócio    
	aAdd( aFields, {"HOB_FILBAS"   	, "C", 32, 0, UK} ) //Filial Base 
	aAdd( aFields, {"HOB_VEICLO"   	, "C", 32, 0, FK, "DA3"} ) //Veículo 
	
	aAdd( aFields, {"HOB_DATA"   	, "D", 08, 0} )   
	aAdd( aFields, {"HOB_HORACH"   	, "C", 10, 0} )  
	aAdd( aFields, {"HOB_DTSAID"   	, "D", 08, 0} )  
	aAdd( aFields, {"HOB_HORASA"   	, "C", 10, 0} ) 	
	aAdd( aFields, {"HOB_TEMPO"   	, "N", 10, 0} )
	aAdd( aFields, {"HOB_CONCLU"   	, "C", 01, 0} ) 	 

	aAdd( aIndexes, {"HOB_ISTCIA", "HOB_LINPRO", "HOB_FILIAL"} )  
Return { aFields, aIndexes }
   
//-------------------------------------------------------------------
/*/{Protheus.doc} BIXOciosidade
Apresenta informações relacionadas ao tempo em que o veículo permaneceu 
ocioso (sem viagem) na transportadora.

@param aParam	Parâmetros para execução do extrator, onde: 
				aParam[1] -> Empresa
				aParam[2] -> Filial
				aParam[3] -> Período Inicial
				aParam[4] -> Período Final 
				
@author  Valdiney V GOMES
@version P12 
@since   13/03/2014  
/*/
//-------------------------------------------------------------------
Method BIXOciosidade(aParam) class BIXOciosidade
	Self:BIXProcess( aParam, Nil, "HOB" )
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
@since   13/03/2014  
/*/
//-------------------------------------------------------------------
Method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXOciosidade    
    Local aAlias	   		:= {} 
    Local aVehicle 			:= {}
    Local nVehicle			:= 0  
    Local nDayToMinute 		:= 0  
    Local nHourToMinute		:= 0   
    Local nMinute      		:= 0
    Local dDateDeparture	:= Nil
    Local cTimeDeparture	:= ""  
    Local lComplete			:= .F. 
    Local dLastExtraction	:= BIXPerFinal( "HOB" ) 
 
   	Private cTemp 	:= GetNextAlias()
   	Private cSubTemp	:= GetNextAlias()

	//-------------------------------------------------------------------
	// Cria a área de trabalho temporária. 
	//------------------------------------------------------------------- 	  	  	 
	BIXMainFlow( cTemp, cDataDe, cDataAte )

	//-------------------------------------------------------------------
	// Itera por todos os registros do fluxo principal. 
	//-------------------------------------------------------------------  
 	While ! ( cTemp )->( Eof() ) 
 	    aVehicle := {}
 	    
 	    If ( ! Empty( (cTemp)->DTR_CODVEI ), aAdd( aVehicle, (cTemp)->DTR_CODVEI ), )          
  	    If ( ! Empty( (cTemp)->DTR_CODRB1 ), aAdd( aVehicle, (cTemp)->DTR_CODRB1 ), )     	    
  	    If ( ! Empty( (cTemp)->DTR_CODRB2 ), aAdd( aVehicle, (cTemp)->DTR_CODRB2 ), )      	    
	 	
	 	//-------------------------------------------------------------------
		// Itera por todos os registros do sub-fluxo. 
		//-------------------------------------------------------------------      
		For nVehicle := 1 To Len( aVehicle )
			
			//-------------------------------------------------------------------
			// Identifica o status do processo de chegada e saída. 
			//-------------------------------------------------------------------     
		 	BIXSubFlow( cSubTemp, aVehicle[nVehicle], (cTemp)->DTW_FILORI , (cTemp)->DTW_DATREA, (cTemp)->DTW_HORREA )
			lComplete := ! ( cSubTemp )->( Eof() ) 
		
			//-------------------------------------------------------------------
			// Identifica a data e hora de saída para a nova viagem. 
			//------------------------------------------------------------------- 		
			dDateDeparture := If ( lComplete, (cSubTemp)->DTW_DATREA, BIX_TODAY )
			cTimeDeparture := If ( lComplete, (cSubTemp)->DTW_HORREA, BIX_NOW )

	 		//-------------------------------------------------------------------	 				
			// São consideradas informações em que a data da realização da viajem 
			// encontre-se entre o período indicado para extração ou que a data de 
			// saída para a nova viagem seja maior que a última extração 
			// realizada, desde que a data da realização da viagem (DTW_DATREA) seja 
			// maior ou igual ao conteúdo do parâmetro BIXDTOCIO
			//-------------------------------------------------------------------
 	   		If ( ( (cTemp)->DTW_DATREA >= SToD( cDataDe ) .And. (cTemp)->DTW_DATREA <= SToD( cDataAte ) ) .Or. dDateDeparture > dLastExtraction )		
		 		(cAlias)->( dbAppend() ) 
		 		      
		 		//-------------------------------------------------------------------
				// Define a regra de validação de integridade referencial. 
				//-------------------------------------------------------------------    
				aAlias := { { "DA3" , 1 , { cBIStr( aVehicle[nVehicle], .T. ) }  , "HHZ", {"DA3_COD"}, .T. } }  //Veículo 
				 		 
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
				If ( DA3->( DBSeek( xFilial("DA3") + aVehicle[nVehicle] ) ) ) 
				 	(cAlias)->HOB_FILBAS := BIXVldFilial( DA3->DA3_FILBAS, "DA3_FILBAS" )  
				Else
					(cAlias)->HOB_FILBAS := LK_EMPTY 
				EndIf
	
		 	 	//-------------------------------------------------------------------
				// Grava a Data de Saída do Veículo e Hora de Saída do Veículo. 
				//------------------------------------------------------------------- 		
	 			(cAlias)->HOB_DTSAID 	:= dDateDeparture
	 			(cAlias)->HOB_HORASA  	:= cTimeDeparture
		 	   
		 		//-------------------------------------------------------------------
				// Grava a Data de Chegada do Veículo e Hora de Chegada do Veículo. 
				//-------------------------------------------------------------------   	    
		 		(cAlias)->HOB_DATA   	:= (cTemp)->DTW_DATREA 
				(cAlias)->HOB_HORACH  	:= (cTemp)->DTW_HORREA    
		 		        
		 	 	//-------------------------------------------------------------------
				// Grava o  Tempo de Ociosidade . 
				//-------------------------------------------------------------------  
				nDayToMinute   			:= ( nBIVal( ( cAlias)->HOB_DTSAID - (cAlias)->HOB_DATA ) ) * 1440 
		      	nHourToMinute  			:= ( nBIVal( Substr( (cAlias)->HOB_HORASA, 1, 2 ) ) - nBIVal( Substr( (cAlias)->HOB_HORACH, 1, 2 ) ) ) * 60
		      	nMinute        			:= ( nBIVal( Substr( (cAlias)->HOB_HORASA, 3, 4 ) ) - nBIVal( Substr( (cAlias)->HOB_HORACH, 3, 4 ) ) )  
		
		 		(cAlias)->HOB_TEMPO  	:= ( nDayToMinute + nHourToMinute + nMinute ) 	 		
		 		
		 	 	//-------------------------------------------------------------------
				// Grava se o rocesso de chegada e saída foi concluído. 
				//-------------------------------------------------------------------  
		 		(cAlias)->HOB_CONCLU   	:= If( lComplete, "S", "N" ) 
	 		EndIf
      	Next nVehicle
 		
 		If ! ( Select( cSubTemp ) == 0 )
 			( cSubTemp )->( DBCloseArea() ) 
 		EndIf 	 	

 		(cTemp)->( DBSkip() ) 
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
	Local nInterval		:= BIXParInfo( "BIX_DTOCIO", "N", 0 ) 
	Local cInterval		:= DToS( SToD( cDataAte ) - ( nBIVal( nInterval ) * ( 30 ) ) )   
	Local cFlow 			:= ""  
	
	//-------------------------------------------------------------------
	// Define a data inicial da extração de acordo com o BIXDTOCIO. 
	//-------------------------------------------------------------------                    
	cDataDe := If ( cDataDe > cInterval, cInterval, cDataDe )		

	cFlow += " SELECT " 
	cFlow += "		DTW.DTW_DATREA,"
	cFlow += "		DTW.DTW_HORREA," 
	cFlow += "		DTW.DTW_FILORI,"
	cFlow += "		DTW.DTW_VIAGEM,"
	cFlow += " 		DTR.DTR_CODVEI,"
	cFlow += "		DTR.DTR_CODRB1," 
	cFlow += "		DTR.DTR_CODRB2"
	cFlow += " FROM " 
	cFlow += 		RetSQLName("DTR") + " DTR, "
	cFlow +=  		RetSQLName("DTW") + " DTW "   
	cFlow += " WHERE "
	cFlow += "		DTR.DTR_FILIAL = '" + xFilial("DTR") + "'"
	cFlow += "	   	AND"   
	cFlow += " 		DTR.DTR_FILORI  = DTW.DTW_FILORI" 
	cFlow += " 		AND"  
	cFlow += " 		DTR.DTR_VIAGEM = DTW.DTW_VIAGEM" 
	cFlow += " 		AND" 
	cFlow += " 		DTR.D_E_L_E_T_ = ''"	
	cFlow += " 		AND"  
	cFlow += "		DTW.DTW_FILIAL = '" + xFilial("DTW") + "'"  
	cFlow += "	   	AND"                   
	cFlow += "		DTW.DTW_DATREA BETWEEN '" + cDataDe + "' AND '" + cDataAte + "'"      
	cFlow += "	   	AND"  
	cFlow += " 		DTW.DTW_STATUS = 2"
	cFlow += " 		AND" 
	cFlow += " 		DTW.DTW_ATIVID = '" + GetMv("MV_ATIVCHG") + "'"
	cFlow += " 		AND" 
	cFlow += " 		DTW.D_E_L_E_T_ = ''" 
                 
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
Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXSubFlow
•	A Data e Hora de Saída do Veículo é definida a partir da primeira 
DTW_DATREA após a data de chegada do veículo tratada no fluxo principal. 
O registro é definido como saída de veículo quando o campo de atividade 
(DTW_ATIVID)possui conteúdo igual ao conteúdo do parâmetro padrão do 
MV_ATIVSAI. 

@param cVeiculo 	Veículo Ocioso. 
@param cFilOri	 	Filial de Origem.
@param dDataIni	Data de início da Ociosidade
@param cHoraIni	Hora de início da Ociosidade 

@author  Tamara Clemente
@version P12 
@since   25/08/2014  
/*/
//-------------------------------------------------------------------
Static Function BIXSubFlow( cSubTemp, cVeiculo, cFilOri, dDataIni, cHoraIni ) 
	Local cFlow 		:= ""
	
	cFlow += " SELECT " 
	cFlow += "		DTW.DTW_DATREA, "
	cFlow += "		DTW.DTW_HORREA " 
	cFlow += " FROM " 
	cFlow += 		RetSQLName("DTR") + " DTR, "
	cFlow +=  		RetSQLName("DTW") + " DTW "   
	cFlow += " WHERE "
	cFlow += "		DTR.DTR_FILIAL = '" + xFilial("DTR") + "' "
	cFlow += "	   	AND "
	cFlow += "		( "
	cFlow += "			DTR.DTR_CODVEI = '" + cVeiculo + "' "
	cFlow += "			OR "
	cFlow += "			DTR.DTR_CODRB1 = '" + cVeiculo + "' "
	cFlow += "			OR "
	cFlow += "			DTR.DTR_CODRB2 = '" + cVeiculo + "' "
	cFlow += "		) "
	cFlow += "	   	AND "
	cFlow += "		DTR.D_E_L_E_T_ = '' "
	cFlow += "		AND "
	cFlow += "		DTW.DTW_FILIAL = '" + xFilial("DTW") + "' "
	cFlow += "		AND "	
	cFlow += "		DTW.DTW_FILORI = '" + cFilOri + "' "
	cFlow += "		AND "
	cFlow += "		DTW.DTW_VIAGEM = DTR.DTR_VIAGEM "
	cFlow += "		AND "
	cFlow += "		DTW.DTW_ATIVID = '" + GetMv("MV_ATIVSAI") + "' "
	cFlow += "		AND "
	cFlow += "		( "
	cFlow += "			DTW.DTW_DATREA > '" + DToS(dDataIni) + "' "
	cFlow += "			OR "
	cFlow += "			( "
	cFlow += "				DTW.DTW_DATREA = '" + DToS(dDataIni) + "' "
	cFlow += "				AND "
	cFlow += "				DTW.DTW_HORREA > '" + cHoraIni + "' "
	cFlow += "			) "
	cFlow += "		) "
	cFlow += "		AND "
	cFlow += "		DTW.D_E_L_E_T_ = '' "	
	cFlow += "		ORDER BY "
	cFlow += "			DTW.DTW_DATREA, "
	cFlow += "			DTW.DTW_HORREA"  
      
	//-------------------------------------------------------------------
	// Transforma a query em ANSI. 
	//-------------------------------------------------------------------  	
	cFlow := ChangeQuery( cFlow )  
	
	//-------------------------------------------------------------------
	// Abre a área de trabalho temporária. 
	//-------------------------------------------------------------------  	
	DBUseArea( .T., "TOPCONN", TCGenQry( ,,cFlow ), cSubTemp, .T., .F. )

	//-------------------------------------------------------------------
	// Converte os campos do tipo data. 
	//-------------------------------------------------------------------  	
	TcSetField( cSubTemp, "DTW_DATREA", "D", 8, 0 )      
Return Nil