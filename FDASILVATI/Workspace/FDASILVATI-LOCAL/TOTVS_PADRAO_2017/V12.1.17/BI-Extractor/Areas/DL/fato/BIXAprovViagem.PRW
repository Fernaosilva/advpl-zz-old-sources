#INCLUDE "BIXDEFS.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXAprovViagem
Função de acesso direto ao método de processamento do extrator.
	
@author  Valdiney V GOMES
@version P12 
@since   07/03/2014
/*/
//-------------------------------------------------------------------
Function BIXAprovViagem( aParam )
	BIXAprovViagem():BIXAprovViagem( aParam )
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXAprovViagem
Representação do extrator.

@author  Valdiney V GOMES
@version P12 
@since   07/03/2014
/*/
//-------------------------------------------------------------------
Class BIXAprovViagem from BIXProcess
	Method New() CONSTRUCTOR
	Method BIXAprovViagem() CONSTRUCTOR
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
Method New() class BIXAprovViagem
Return Self   
 
//-------------------------------------------------------------------
/*/{Protheus.doc} BIXNoSX
Identifica se é utilizado dicionário de dados.  
           
@Return lNoSX	Identifica se a tabela é criada via código. 

@author  Valdiney V GOMES
@version P12 
@since   07/03/2014
/*/
//------------------------------------------------------------------- 
Method BIXNoSX() class BIXAprovViagem
Return .T.  

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXNoSXTable
Define a estrutura da tabela destino.  
           
@Return aStruct	Estrutura de campos e índices da tabela. 

@author  Valdiney V GOMES
@version P12 
@since   07/03/2014
/*/
//------------------------------------------------------------------- 
Method BIXNoSXTable() class BIXAprovViagem 
    Local aFields   := {}  
    Local aIndexes := {}  
	
	aAdd( aFields, {"HOD_EMPRES"   	, "C", 32, 0, UK} ) //Empresa
	aAdd( aFields, {"HOD_ESTABL"   	, "C", 32, 0, UK} ) //Estabelecimento
	aAdd( aFields, {"HOD_UNDNEG"   	, "C", 32, 0, UK} )	//Unidade de Negócio
	aAdd( aFields, {"HOD_SERTRA"   	, "C", 32, 0, UK} ) //Serviço de Transporte	
	aAdd( aFields, {"HOD_TIPTRA"   	, "C", 32, 0, UK} ) //Tipo de Transporte
	aAdd( aFields, {"HOD_ROTA"   	, "C", 32, 0, FK, "DA8"} ) //Rota
	aAdd( aFields, {"HOD_VIAGEM"   	, "C", 32, 0, FK, "DTQ"} ) //Viagem 
	
	aAdd( aFields, {"HOD_PESO"   	, "N", 18, 4} ) 
	aAdd( aFields, {"HOD_PESOM3"   	, "N", 18, 4} ) 
	aAdd( aFields, {"HOD_CPDADE"   	, "N", 18, 4} ) 
	aAdd( aFields, {"HOD_CPDAM3"   	, "N", 18, 4} ) 	
	aAdd( aFields, {"HOD_DATA"   	, "D", 08, 0} ) 	
	
	aAdd( aIndexes, {"HOD_ISTCIA", "HOD_LINPRO", "HOD_FILIAL"} )  
Return { aFields, aIndexes }
   
//-------------------------------------------------------------------
/*/{Protheus.doc} BIXAprovViagem
Apresenta informações relacionadas a quantidade de carga que está sendo 
transportada durante as viagens comparando com a quantidade de carga 
total que poderia ser transportada, de acordo com a capacidade total dos 
veículos envolvidos no comboio.

@param aParam	Parâmetros para execução do extrator, onde: 
				aParam[1] -> Empresa
				aParam[2] -> Filial
				aParam[3] -> Período Inicial
				aParam[4] -> Período Final 
				
@author  Valdiney V GOMES
@version P12 
@since   07/03/2014  
/*/
//-------------------------------------------------------------------
method BIXAprovViagem(aParam) class BIXAprovViagem
	Self:BIXProcess( aParam, Nil, "HOD" )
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
@since   07/03/2014  
/*/
//-------------------------------------------------------------------
method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXAprovViagem    
    Local aAlias		:= {} 	 
   	Private cTemp 	:= GetNextAlias()

	//-------------------------------------------------------------------
	// Cria a área de trabalho temporária. 
	//------------------------------------------------------------------- 	  	  	 
	BIXMainFlow( cTemp, cDataDe, cDataAte )

	//-------------------------------------------------------------------
	// Define a regra de validação de integridade referencial. 
	//-------------------------------------------------------------------    
	aAdd( aAlias, { "DA8" , 1 , {"(cTemp)->DTQ_ROTA" }	 , "HGI"	, {"DA8_COD"}  , .T. } )  //Rota
	aAdd( aAlias, { "DTQ" , 1 , {"(cTemp)->DTQ_VIAGEM" } , "HO7"	, {"DTQ_VIAGEM"}, .T. } ) //Viagem	 
 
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
 	   	(cAlias)->HOD_SERTRA   	:= ( cTemp )->DTQ_SERTMS 
   		(cAlias)->HOD_TIPTRA  	:= ( cTemp )->DTQ_TIPTRA 

   		//-------------------------------------------------------------------
		// Grava o Peso da Viagem e o Peso da Viagem em M³. 
		//-------------------------------------------------------------------   			
 		(cAlias)->HOD_PESO   	:= ( cTemp )->PESO
 	 	(cAlias)->HOD_PESOM3   	:= ( cTemp )->PESOM3  
 	 	
    	//-------------------------------------------------------------------
		// Grava a Capacidade da Viagem e Capacidade da Viagem em M³.  
		//-------------------------------------------------------------------  	 
		If ! ( Empty( ( cTemp )->DTR_CODRB1 ) )   
			//-------------------------------------------------------------------
			// Cavalo e mais um ou dois reboques. 
			//------------------------------------------------------------------- 
 			If ( DA3->( DBSeek( xFilial("DA3") + ( cTemp )->DTR_CODRB1 ) ) )		
    			(cAlias)->HOD_CPDADE 	+= DA3->DA3_CAPACM  
        		(cAlias)->HOD_CPDAM3 	+= ( DA3->DA3_LARINT * DA3->DA3_COMINT * DA3->DA3_ALTINT )
    		EndIf  

        	If ! Empty( ( cTemp )->DTR_CODRB2 )  
        		If ( DA3->( DBSeek( xFilial("DA3") + ( cTemp )->DTR_CODRB2 ) ) )		
        			(cAlias)->HOD_CPDADE 	+= DA3->DA3_CAPACM  
        			(cAlias)->HOD_CPDAM3 	+= ( DA3->DA3_LARINT * DA3->DA3_COMINT * DA3->DA3_ALTINT )  
        		EndIf 
          	EndIf 
		Else  
			//-------------------------------------------------------------------
			// Carro único com capacidade de carga. 
			//------------------------------------------------------------------- 
  			If ( DA3->( DBSeek( xFilial("DA3") + ( cTemp )->DTR_CODVEI ) ) )		
        		(cAlias)->HOD_CPDADE 	+= DA3->DA3_CAPACM  
        		(cAlias)->HOD_CPDAM3 	+= ( DA3->DA3_LARINT * DA3->DA3_COMINT * DA3->DA3_ALTINT )  
        	EndIf 
     	EndIf
   	 
   	 	//-------------------------------------------------------------------
		// Grava os campos data. 
		//------------------------------------------------------------------- 	
   		(cAlias)->HOD_DATA   	:= ( cTemp )->DTQ_DATINI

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
No fluxo principal serão considerados todos os registros da tabela DTQ (Viagem)
da filial corrente que, após a realização da relação entre os campos 
DTQ_FILORI+DTQ_VIAGEM com os campos DTR_FILORI+DTR_VIAGEM através do índice 1
da tabela DTR (Veículos da Viagem), houver correspondência entre o conteúdo do
campo DTR_CODVEI e DTR_CODRB1 e DTR_CODRB2 com o conteúdo campo DA3_COD através
do índice 1 da tabela DA3 (Veículos).  

@param cDataDe	 Data inicial de extração. 
@param cDataAte	 Data final de extração. 

@author  Valdiney V GOMES
@version P12 
@since   10/03/2014  
/*/
//-------------------------------------------------------------------
Static Function BIXMainFlow( cTemp, cDataDe, cDataAte )
	Local cFlow 		:= "" 

	cFlow += " SELECT" 
	cFlow += " 		DTQ.DTQ_FILIAL," 
	cFlow += "		DTQ.DTQ_FILORI," 
	cFlow += "		DTQ.DTQ_SERTMS," 
	cFlow += "		DTQ.DTQ_TIPTRA," 
	cFlow += "		DTQ.DTQ_ROTA," 
	cFlow += "		DTQ.DTQ_VIAGEM," 
	cFlow += "		DTQ.DTQ_DATINI," 
	cFlow += "		DTR.DTR_CODVEI," 
	cFlow += "		DTR.DTR_CODRB1," 
	cFlow += "		DTR.DTR_CODRB2, " 		
	cFlow += " 		(
	cFlow += " 			SELECT" 
	cFlow += " 				SUM( DT6_PESO )"
	cFlow += " 			FROM " + RetSQLName("DUD") + " DUD"
	cFlow += " 			LEFT JOIN " + RetSQLName("DT6") + " DT6"
	cFlow += " 			ON "
	cFlow += "	   			DT6.DT6_FILIAL  = '"  + xFilial("DT6") + "'" 
	cFlow += " 				AND" 
	cFlow += " 				DT6.DT6_FILDOC	= DUD.DUD_FILDOC" 
	cFlow += " 				AND" 
	cFlow += " 				DT6.DT6_DOC		= DUD.DUD_DOC" 
	cFlow += " 				AND"
	cFlow += " 				DT6.DT6_SERIE	= DUD.DUD_SERIE"
	cFlow += " 				AND" 
	cFlow += " 				DT6.D_E_L_E_T_ = ''"			
	cFlow += " 			"
	cFlow += " 			WHERE"  
	cFlow += "	   			DUD.DUD_FILIAL  = '"  + xFilial("DUD") + "'" 
	cFlow += " 				AND" 	
	cFlow += " 				DUD.DUD_FILORI = DTQ.DTQ_FILORI"
	cFlow += " 				AND" 
	cFlow += " 				DUD.DUD_VIAGEM = DTQ.DTQ_VIAGEM" 
	cFlow += " 				AND" 
	cFlow += " 				DUD.D_E_L_E_T_ = ''"
	cFlow += " 		)  AS PESO"
	cFlow += " 		,"  
	cFlow += " 		("
	cFlow += " 			SELECT" 
	cFlow += " 				SUM( DT6_PESOM3 )"
	cFlow += " 			FROM " + RetSQLName("DUD") + " DUD"
	cFlow += " 			LEFT JOIN " + RetSQLName("DT6") + " DT6"
	cFlow += " 			ON " 
	cFlow += "	   			DT6.DT6_FILIAL  = '"  + xFilial("DT6") + "'" 
	cFlow += " 				AND"	
	cFlow += " 				DT6.DT6_FILDOC	= DUD.DUD_FILDOC" 
	cFlow += " 				AND"
	cFlow += " 				DT6.DT6_DOC		= DUD.DUD_DOC" 
	cFlow += " 				AND"
	cFlow += " 				DT6.DT6_SERIE	= DUD.DUD_SERIE	"
	cFlow += " 				AND" 
	cFlow += " 				DT6.D_E_L_E_T_ = ''"
	cFlow += " 			"
	cFlow += " 			WHERE"  
	cFlow += "	   			DUD.DUD_FILIAL  = '"  + xFilial("DUD") + "'" 
	cFlow += " 				AND" 	
	cFlow += " 				DUD.DUD_FILORI = DTQ.DTQ_FILORI"
	cFlow += " 				AND" 
	cFlow += " 				DUD.DUD_VIAGEM = DTQ.DTQ_VIAGEM" 
	cFlow += " 				AND" 
	cFlow += " 				DUD.D_E_L_E_T_ = ''"
	cFlow += " 		) AS PESOM3"
	cFlow += " FROM " + RetSQLName("DTQ") + " DTQ" 	
	cFlow += " LEFT JOIN " + RetSQLName("DTR") + " DTR" 
	cFlow += " ON "
	cFlow += "		DTR.DTR_FILIAL = '"  + xFilial("DTR") + "'" 
	cFlow += "		AND" 
	cFlow += "		DTR.DTR_FILORI = DTQ.DTQ_FILORI" 
	cFlow += "		AND" 
	cFlow += "		DTR.DTR_VIAGEM = DTQ.DTQ_VIAGEM" 
	cFlow += "		AND" 
	cFlow += "		DTR.D_E_L_E_T_ = ''"	
	cFlow += " " 
	cFlow += " LEFT JOIN " + RetSQLName("DA3") + " DA3"
	cFlow += " ON "
	cFlow += "		DA3.DA3_FILIAL  = '" + xFilial("DA3") + "'"  
	cFlow += "		AND"
	cFlow += "		("
	cFlow += "			DA3.DA3_COD = DTR.DTR_CODVEI" 
	cFlow += "			OR" 
	cFlow += "			DA3.DA3_COD = DTR.DTR_CODRB1" 
	cFlow += "			OR" 
	cFlow += "			DA3.DA3_COD = DTR.DTR_CODRB2"
	cFlow += "		)"
	cFlow += "		AND" 
	cFlow += "		DA3.D_E_L_E_T_ = ''"		
	cFlow += " "	
	cFlow += " WHERE "  
	cFlow += "		DTQ.DTQ_FILIAL = '" + xFilial("DTQ") + "'"
	cFlow += "		AND"                 
	cFlow += "		DTQ.DTQ_DATINI BETWEEN '" + cDataDe + "' AND '" + cDataAte + "'" 
	cFlow += "		AND" 
	cFlow += "		DTQ.D_E_L_E_T_ = ''"   
  	 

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
	TcSetField( cTemp, "DTQ_DATINI", "D", 8, 0 )     
Return Nil
