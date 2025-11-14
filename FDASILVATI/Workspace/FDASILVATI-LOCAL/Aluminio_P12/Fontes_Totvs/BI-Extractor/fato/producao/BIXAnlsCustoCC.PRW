#INCLUDE "BIXDEFS.CH"
#INCLUDE "BIXFATOS.CH"

#DEFINE COSTCENTER	1
#DEFINE COST			2
#DEFINE QUANTITY		3
#DEFINE REALIZED		4	
#DEFINE PRODUCED		5
#DEFINE MOEDA			6
#DEFINE PERIOD		7

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXAnlsCustoCC
Função de acesso direto ao método de processamento do extrator.
	
@author  BI TEAM
@version P11 
@since   23/09/2010
/*/
//-------------------------------------------------------------------
function BIXAnlsCustoCC(aParam)
	BIXAnlsCustoCC():BIXAnlsCustoCC(aParam)
return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXAnlsCustoCC
Representação do extrator.
	
@author  BI TEAM
@version P11 
@since   23/09/2010
/*/
//-------------------------------------------------------------------
class BIXAnlsCustoCC from BIXProcess
	method BIXAnlsCustoCC() constructor
	method BIXAdvPL()
endClass

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXAnlsCustoCC
A tabela fato Análise de Custo por Centro de Custo apresenta informações 
de custo de produção por centro de custo.

@param aParam	Parâmetros para execução do extrator, onde: 
				aParam[1] -> Empresa
				aParam[2] -> Filial
				aParam[3] -> Período Inicial
				aParam[4] -> Período Final 
				
@author  BI TEAM
@version P11 
@since   23/09/2010  
/*/
//-------------------------------------------------------------------
method BIXAnlsCustoCC(aParam) class BIXAnlsCustoCC
	Local aFKs   := {}
	
	aAdd( aFKs, {"HLS_CCUSTO", "CTT"} )
	aAdd( aFKs, {"HLS_PLCCST", LK_EMPTY} )
	
	::BIXProcess(aParam, aFKs, "HLS")
return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXAdvPL
Método responsável pela extração dos dados. 

@param cAlias	 	Alias temporário. 
@param cDataDe	 	Data inicial de extração. 
@param cDataAte	 Data final de extração. 
@param aStruct	 	Estrutura da tabela origem.    

@author  BI TEAM
@version P11 
@since   23/09/2010 
/*/
//-------------------------------------------------------------------
method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXAnlsCustoCC
	Local aMoeda    		:= BIXGetMoeFato(::cTabStage)
	Local aInterval		:= BIXInterval( cDataDe, cDataAte, .T. ) 	
	Local aCostCenter		:= {}
	Local aDinamicAlias	:= {}
	Local nInterval		:= 0
	Local nMoeda     		:= 0
	Local nCostCenter		:= 0
	Local nQuantity		:= 0
	Local nCost 			:= 0
	Local nRealized		:= 0
	Local nProduced		:= 0
	Local cMoeda     		:= ""
	Local cCC 				:= ""

   	Private cTemp			:= ""

	For nInterval := 1 To Len( aInterval ) 	
		cTemp			:= GetNextAlias()
		aCostCenter	:= {}

		//-------------------------------------------------------------------
		// Cria a área de trabalho temporária. 
		//------------------------------------------------------------------- 	  	  	 
		BIXMainFlow( cTemp, aInterval[nInterval][1], aInterval[nInterval][2] )
	
		//-------------------------------------------------------------------
		// Loga o início da extração. 
		//------------------------------------------------------------------- 	      
		BIXLogMsgRej( "BIXANLSCUSTOCC", GetMsg( ID_MSGINIEXTR ) + " SD1, SD2, SD3." + CRLF )
	
		//-------------------------------------------------------------------
		// Itera por todos os registros do fluxo principal. 
		//-------------------------------------------------------------------   	
	 	While ! (cTemp)->( Eof() ) 
	 		For nMoeda := 1 To Len( aMoeda ) 
	 			cMoeda 	:= aMoeda[nMoeda]
				cCC 		:= (cTemp)->CC
				nQuantity	:= (cTemp)->QUANT
				nCost 		:= &( "(cTemp)->CUSTO" + cMoeda )
				nRealized	:= 0
				nProduced	:= 0				

				//-------------------------------------------------------------------
				// Normaliza o tamanho do centro de custo. 
				//------------------------------------------------------------------- 				
				cCC := Padr( cCC, 32 )
	
	  			If ( (cTemp)->TABELA == "SD3" )
	  				//-------------------------------------------------------------------
					// Para o preenchimento dos indicadores Qtde Horas Produzidas e Qtde Horas 
					// Reportadas é necessário verificar se o lançamento de movimentação interna não 
					// foi estornado (D3_ESTORNO <> S), se é um movimento de requisição (D3_CF = RE)
					// e se trata-se de uma movimentação de  mão de obra (IsProdMod(D3_COD).
					//-------------------------------------------------------------------
					If ( IsProdMod( (cTemp)->COD ) .And. ! (cTemp)->ESTORNO == "S" .And. (cTemp)->CF == "RE" )
						//-------------------------------------------------------------------
						// O fluxo de dados referente à tabela SD3 sofre alteração em suas informações 
						// quando o item de produto é do tipo mão de obra (IsProdMod). Esta alteração 
						// refere-se ao código do centro de custo que será utilizado como agrupador dos 
						// valores. Quando trata-se de um movimento interno de produto mão de obra o 
						// centro de custo considerado é o centro de custo referente a mão de obra (B1_CCCUSTO ou Substr(D3_COD)) 
						// e não mais o centro de custo da movimentação (D3_CC).					
						//-------------------------------------------------------------------
						If ( Substr( (cTemp)->COD , 1, 3 ) == "MOD" )
							cCC := Padr( Substr( (cTemp)->COD, 4 ), 32 )
						Else
							cCC := Padr( Posicione( "SB1", 1, xFilial("SB1") + (cTemp)->COD, "B1_CCCUSTO" ), 32 )
						Endif

						nRealized 	:= (cTemp)->QUANT     
						nProduced	:= If ( Empty( (cTemp)->OP ), 0, (cTemp)->QUANT )
					EndIf 

					//-------------------------------------------------------------------
					// Acumula os indicadores por centro de custo. 
					//------------------------------------------------------------------- 
					nCostCenter := aScan( aCostCenter, {|x| x[COSTCENTER] == cCC .And. x[MOEDA] == cMoeda } )			
		
		  			If ( nCostCenter == 0 )
		  				aAdd( aCostCenter, { cCC, nCost, nQuantity,  nRealized, nProduced, cMoeda, aInterval[nInterval][2] } )
		  			Else
		  			 	aCostCenter[nCostCenter][COST] 		+= nCost
		  				aCostCenter[nCostCenter][QUANTITY] += nQuantity  	
		  				aCostCenter[nCostCenter][REALIZED] += nRealized 
		  				aCostCenter[nCostCenter][PRODUCED] += nProduced 
		  			EndIf	
				Else	
					aAdd( aCostCenter, { cCC, nCost, nQuantity,  nRealized, nProduced, cMoeda, aInterval[nInterval][2] } )	
				EndIf
			Next nMoeda
			
	 		(cTemp)->( DBSkip() ) 
	 	EndDo 
	
		//-------------------------------------------------------------------
		// Grava os valores acumulados. 
		//-------------------------------------------------------------------  
	 	For nCostCenter := 1 To Len( aCostCenter ) 
	 		aDinamicAlias := {}
	 	
	 		(cAlias)->( dbAppend() ) 
	 		
		 	//-------------------------------------------------------------------
			// Define a regra de validação de integridade referencial. 
			//-------------------------------------------------------------------    
			aAdd( aDinamicAlias, { "CTT", 1, { cBIStr( aCostCenter[nCostCenter][1], .T. ) }, ID_MSGNCADO, {"CTT_CUSTO"}, .T. } )  //Centro de Custo
	
			//-------------------------------------------------------------------
			// Valida integridade dos lookups... 
			//-------------------------------------------------------------------  
	 		BIXVldIntegridade( cAlias, @aDinamicAlias )
	 		
	 		//-------------------------------------------------------------------
			// ...e grava o log. 
			//------------------------------------------------------------------- 	 
	 		BIXCriaLog( { aDinamicAlias }, GetMsg( ID_MSGANCDC ) )
	 		
	 		//-------------------------------------------------------------------
			// Grava os lookups validados... 
			//------------------------------------------------------------------- 
	 		BIXGravaLookUp( cAlias, aDinamicAlias )  
	 		 
	  		//-------------------------------------------------------------------
			// ...e os lookups sem validação. 
			//-------------------------------------------------------------------  
			(cAlias)->HLS_MOEDA	:= aCostCenter[nCostCenter][MOEDA]  
			(cAlias)->HLS_DATA	:= SToD( aCostCenter[nCostCenter][PERIOD] ) 
	
			//-------------------------------------------------------------------
			// Grava o Vl Custo Médio. 
			//-------------------------------------------------------------------
			(cAlias)->HLS_VCUSTO := ( aCostCenter[nCostCenter][COST] / aCostCenter[nCostCenter][QUANTITY] ) 
	
			//-------------------------------------------------------------------
			// Grava o Vl Custo Total. 
			//-------------------------------------------------------------------
			(cAlias)->HLS_VCSTOT := aCostCenter[nCostCenter][COST]                 
	
			//-------------------------------------------------------------------
			// Grava a Qtds Horas Reportadas. 
			//-------------------------------------------------------------------
			(cAlias)->HLS_QHRREP := aCostCenter[nCostCenter][REALIZED]  
	
			//-------------------------------------------------------------------
			// Grava a Qtde Horas Produzidas. 
			//-------------------------------------------------------------------
			(cAlias)->HLS_QHRPRO := aCostCenter[nCostCenter][PRODUCED]                
	
			//-------------------------------------------------------------------
			// Grava o Vl Custo Previsto. 
			//-------------------------------------------------------------------
			(cAlias)->HLS_VCSPRV := NUM_EMPTY                        
	
			//-------------------------------------------------------------------
			// Grava o Vl Custo Padrão. 
			//-------------------------------------------------------------------
			(cAlias)->HLS_VCSPAD := NUM_EMPTY                        
	
			//-------------------------------------------------------------------
			// Grava a Qtde Horas Disponiveis. 
			//-------------------------------------------------------------------
			(cAlias)->HLS_QHRDSP := NUM_EMPTY                        
	
			//-------------------------------------------------------------------
			// Grava a Qtde Horas Padrão. 
			//-------------------------------------------------------------------
			(cAlias)->HLS_QHRPAD := NUM_EMPTY                       
		Next nCostCenter
		
		//-------------------------------------------------------------------
		// Fecha a área de trabalho temporária. 
		//-------------------------------------------------------------------  		  
	 	(cTemp)->( DBCloseArea() ) 
	Next nInterval

 	//-------------------------------------------------------------------
	// Loga o fim da extração. 
	//-------------------------------------------------------------------  	
 	BIXLogMsgRej( "BIXALOCACAO", GetMsg( ID_MSGFINET ) )			
 Return 
 

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXMainFlow
As informações do fluxo principal são  filtradas utilizando a comparação 
de menor ou igual entre a data da digitação do item e a data final do período 
informado. As medidas são acumuladas para os centros de custo.

@param cDataDe	 	Data inicial de extração. 
@param cDataAte	Data final de extração. 

@author  Valdiney V GOMES
@version P11
@since   31/10/2014  
/*/
//-------------------------------------------------------------------
Static Function BIXMainFlow( cTemp, cDataDe, cDataAte )
	Local cFlow 	:= ""  

	cFlow += " SELECT" 
	cFlow += " 	CC," 
	cFlow += " 	SUM( QUANT  ) QUANT," 
	cFlow += " 	SUM( CUSTO1 ) CUSTO1,"
	cFlow += " 	SUM( CUSTO2 ) CUSTO2,"
	cFlow += " 	SUM( CUSTO3 ) CUSTO3,"
	cFlow += " 	SUM( CUSTO4 ) CUSTO4,"
	cFlow += " 	SUM( CUSTO5 ) CUSTO5,"
	cFlow += " 	' '  COD,"
	cFlow += " 	' '  ESTORNO,"
	cFlow += " 	' '  CF,"
	cFlow += " 	' '  OP,"	
	cFlow += " 	' '  TABELA"	
	cFlow += " FROM " 
	cFlow += " ( " 
	cFlow += " 	SELECT" 
	cFlow += " 		SD1.D1_CC 		CC," 
	cFlow += " 		SD1.D1_QUANT 	QUANT," 
	cFlow += " 		SD1.D1_CUSTO	CUSTO1,"
	cFlow += " 		SD1.D1_CUSTO2	CUSTO2,"
	cFlow += " 		SD1.D1_CUSTO3	CUSTO3,"
	cFlow += " 		SD1.D1_CUSTO4	CUSTO4,"
	cFlow += " 		SD1.D1_CUSTO5	CUSTO5,"
	cFlow += " 		' '				COD,"
	cFlow += " 		' '				ESTORNO,"
	cFlow += " 		' '				CF,"
	cFlow += " 		' '				OP,"	
	cFlow += " 		' '				TABELA"	
	cFlow += " 	FROM " + RetSQLName("SD1") + " SD1" 	
	cFlow += " 	WHERE "  
	cFlow += "			SD1.D1_FILIAL = '" + xFilial("SD1") + "'"
	cFlow += "			AND"                 
	cFlow += "			SD1.D1_DTDIGIT BETWEEN '" + cDataDe + "' AND '" + cDataAte + "'" 
	cFlow += "			AND" 
	cFlow += "			SD1.D_E_L_E_T_ = ' '"   
	
	cFlow += " 	UNION "
	
	cFlow += " 	SELECT" 
	cFlow += " 		SD2.D2_CCUSTO CC," 
	cFlow += " 		SD2.D2_QUANT	QUANT," 
	cFlow += " 		SD2.D2_CUSTO1	CUSTO1,"
	cFlow += " 		SD2.D2_CUSTO2	CUSTO2,"
	cFlow += " 		SD2.D2_CUSTO3	CUSTO3,"
	cFlow += " 		SD2.D2_CUSTO4	CUSTO4,"
	cFlow += " 		SD2.D2_CUSTO5	CUSTO5,"
	cFlow += " 		' '				COD,"
	cFlow += " 		' '				ESTORNO,"
	cFlow += " 		' '				CF,"
	cFlow += " 		' '				OP,"	
	cFlow += " 		' '				TABELA"	
	cFlow += " 	FROM " + RetSQLName("SD2") + " SD2" 	
	cFlow += " 	WHERE "  
	cFlow += "			SD2.D2_FILIAL = '" + xFilial("SD2") + "'"
	cFlow += "			AND"                 
	cFlow += "			SD2.D2_EMISSAO BETWEEN '" + cDataDe + "' AND '" + cDataAte + "'" 
	cFlow += "			AND" 
	cFlow += "			SD2.D_E_L_E_T_ = ' '" 
	cFlow += " ) X"
	cFlow += " GROUP BY X.CC"
		
	cFlow += " UNION "	
	
	cFlow += " SELECT" 
	cFlow += " 	SD3.D3_CC 				CC," 
	cFlow += " 	SUM( SD3.D3_QUANT  )	QUANT," 
	cFlow += " 	SUM( SD3.D3_CUSTO1 )	CUSTO1,"
	cFlow += " 	SUM( SD3.D3_CUSTO2 )	CUSTO2,"
	cFlow += " 	SUM( SD3.D3_CUSTO3 )	CUSTO3,"
	cFlow += " 	SUM( SD3.D3_CUSTO4 )	CUSTO4,"
	cFlow += " 	SUM( SD3.D3_CUSTO5 )	CUSTO5,"
	cFlow += " 	SD3.D3_COD			COD," 
	cFlow += " 	SD3.D3_ESTORNO 	ESTORNO," 
	cFlow += " 	SD3.D3_CF		 	CF," 
	cFlow += " 	SD3.D3_OP		 	OP,	" 
	cFlow += " 	'SD3'				TABELA"	
	cFlow += " FROM " + RetSQLName("SD3") + " SD3" 	
	cFlow += " WHERE "  
	cFlow += "		SD3.D3_FILIAL = '" + xFilial("SD3") + "'"
	cFlow += "		AND"                 
	cFlow += "		SD3.D3_EMISSAO BETWEEN '" + cDataDe + "' AND '" + cDataAte + "'" 
	cFlow += "		AND" 
	cFlow += "		SD3.D_E_L_E_T_ = ' '"  
	cFlow += " GROUP BY SD3.D3_CC, SD3.D3_COD, SD3.D3_ESTORNO, SD3.D3_CF, SD3.D3_OP"
	
	//-------------------------------------------------------------------
	// Transforma a query em ANSI. 
	//-------------------------------------------------------------------  	
	cFlow := ChangeQuery( cFlow )  

	//-------------------------------------------------------------------
	// Abre a área de trabalho temporária. cFlow
	//-------------------------------------------------------------------  	
	DBUseArea( .T., "TOPCONN", TCGenQry( ,,cFlow ), cTemp, .T., .F. )  
Return 