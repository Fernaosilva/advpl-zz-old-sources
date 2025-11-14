#include "BIXDefs.ch"

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXLctOper
Extrator para a tabela fato Lançamentos Operacionais do Projeto Extrator TOTVS B.I.


@author  BI TEAM ~ Felipe Lopes
@version P11 
@since   22/03/2013
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utilizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------
function BIXLctOper(aParam)
		
	// processa a tabela de Lançamentos Operacionais
	BIXLctOper():BIXLctOper(aParam)
	
return


//-------------------------------------------------------------------
/*/{Protheus.doc} BIXLctOper
Classe do extrator para a tabela fato Lançamentos Operacionais do Projeto Extrator TOTVS B.I.

@author  BI TEAM ~ Felipe Lopes
@version P11 
@since   22/03/2013
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utilizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------
Class BIXLctOper from BIXProcess
	
	method BIXLctOper() constructor
	method BIXAdvPL()
	
EndClass

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXLctOper
Construtor do extrator para a tabela fato Lançamentos Operacionais do Projeto Extrator TOTVS B.I.

@author  BI TEAM ~ Felipe Lopes
@version P11 
@since   22/03/2013
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utilizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------
method BIXLctOper(aParam) class BIXLctOper
	Local aFKs := {}
	
	aAdd( aFKs, {"HHJ_CCUSTO" , "CTT"} )    
	aAdd( aFKs, {"HHJ_CLVL"   , "CTH"} )  
	aAdd( aFKs, {"HHJ_CLORCT" , "AK6"} )  
	aAdd( aFKs, {"HHJ_CTORCT" , "AK5"} )  
	aAdd( aFKs, {"HHJ_ENOR05" , "CV0"} )  
	aAdd( aFKs, {"HHJ_ITMCTB" , "CTD"} )
	aAdd( aFKs, {"HHJ_OPORCT" , "AKF"} ) 
	aAdd( aFKs, {"HHJ_TPSALD" , "AL2"} ) 
	
	::BIXProcess(aParam, aFKs, "HHJ")
	
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXAdvPL
Função responsável pela recuperação de dados do Protheus em ambientes que não sejam Top Connect

@protected
@author  BI TEAM ~ Felipe Lopes
@version P11 
@since   22/03/2013
@param cAlias, Alias usado para abrir o cursor
@param cDataDe, data de pesquisa no Protheus
@param cDataAte, data de pesquisa no Protheus
@param aStruct, estrutura da tabela corrente do extrator
/*/
//-------------------------------------------------------------------
method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXLctOper
	Local aVldHHJ    := {}    
	Local aVldCV0    := {}
	Local aMoedas	 := BIXGetMoeFato(::cTabStage)
	Local cMoeda	 := ""  
	Local cMsg       := "" 
	Local nInd       := 1   
	Local nValorAcum := 0
	
	// Variáveis para otimização do laço 'For'
	Local cPLANO  := ""
	Local cCODIGO := ""
	Local cENOR06 := ""
	Local cENOR07 := ""
	Local cENOR08 := ""
	Local cENOR09 := ""
	Local dDATA   := CtoD("  /  /  ")
	Local nMESREF := 0
	
	ChkFile("AKD")
	
	Private cAliasTRB := ""
	Private lEntity5   	:= Iif(AKD->(FieldPos("AKD_ENT05")) > 0, .T., .F.)
	Private lEntity6   	:= Iif(AKD->(FieldPos("AKD_ENT06")) > 0, .T., .F.)
	Private lEntity7   	:= Iif(AKD->(FieldPos("AKD_ENT07")) > 0, .T., .F.)
	Private lEntity8   	:= Iif(AKD->(FieldPos("AKD_ENT08")) > 0, .T., .F.)
	Private lEntity9   	:= Iif(AKD->(FieldPos("AKD_ENT09")) > 0, .T., .F.)

	// Array contendo as informações de validação dos Lookups
	aAdd(aVldHHJ, { "AL2" , 1 , {"(cAliasTRB)->TPSALD"}    	  , ID_MSGTPSLD  , {"AL2_TPSALD"}  , .T. } ) // Dimensão Tipo de Saldo
	aAdd(aVldHHJ, { "AKF" , 1 , {"(cAliasTRB)->OPER"}         , ID_MSGOPORC  , {"AKF_CODIGO"}  , .T. } ) // Dimensão Operação Orçamentária
	aAdd(aVldHHJ, { "AK6" , 1 , {"(cAliasTRB)->CLAORC"}       , ID_MSGCLORC  , {"AK6_CODIGO"}  , .T. } ) // Dimensão Classe Orçamentária
	aAdd(aVldHHJ, { "CTT" , 1 , {"(cAliasTRB)->CTRCUSTO"}     , ID_MSGCEDCU  , {"CTT_CUSTO"}   , .T. , ""} ) // Dimensão Centro de Custo
	aAdd(aVldHHJ, { "CTH" , 1 , {"(cAliasTRB)->CLAVLR"}       , ID_MSGCLSVL  , {"CTH_CLVL"}    , .T. , ""} ) // Dimensão Classe de Valor
	aAdd(aVldHHJ, { "CTD" , 1 , {"(cAliasTRB)->ITEMCTB"}      , ID_MSGITMCT  , {"CTD_ITEM"}    , .T. , ""} ) // Dimensão Item Contabil
	aAdd(aVldHHJ, { "AK5" , 1 , {"(cAliasTRB)->CONTAORC"}     , ID_MSGCTORC  , {"AK5_CODIGO"}  , .T. , ""} ) // Dimensão Conta Orçamentária
	 
	//-------------------------------------------------------------------
	// Identifica quais entidades contábeis foram configuradas. 
	//------------------------------------------------------------------- 	
	If ( lEntity5 )
		aAdd(aVldCV0, { "CV0" , 1 , {"'05'" , "(cAliasTRB)->ENT05" } , ID_MSGENT05 , {"CV0_PLANO"} , .T. } ) // Dimensão Entidade Orçamentária 05
	EndIf       

	If ( lEntity6 )
		aAdd(aVldCV0, { "CV0" , 1 , {"'06'" , "(cAliasTRB)->ENT06" } , ID_MSGENT06 , {"CV0_PLANO"} , .T. } ) // Dimensão Entidade Orçamentária 06
 	EndIf      

	If ( lEntity7 )
		aAdd(aVldCV0, { "CV0" , 1 , {"'07'" , "(cAliasTRB)->ENT07" } , ID_MSGENT07 , {"CV0_PLANO"} , .T. } ) // Dimensão Entidade Orçamentária 07
 	EndIf       

	If ( lEntity8 )
		aAdd(aVldCV0, { "CV0" , 1 , {"'08'" , "(cAliasTRB)->ENT08" } , ID_MSGENT08 , {"CV0_PLANO"} , .T. } ) // Dimensão Entidade Orçamentária 08
	EndIf
		
	If ( lEntity9 )
		aAdd(aVldCV0, { "CV0" , 1 , {"'09'" , "(cAliasTRB)->ENT09" } , ID_MSGENT09 , {"CV0_PLANO"} , .T. } ) // Dimensão Entidade Orçamentária 09
	EndIf
	
	cAliasTRB := BIXFunLctOper( cDataDe )
	
	dbSelectArea(cAliasTRB)
	(cAliasTRB)->(dbGoTop())

	While (cAliasTRB)->( !Eof() )
		cMsg := GetMsg(ID_MSGANLCT) + " - " + GetMsg(ID_MSGCTORC) + AllTrim((cAliasTRB)->CONTAORC) + "]" ;
                                    + " - " + GetMsg(ID_MSGCLORC) + AllTrim((cAliasTRB)->CLAORC)   + "]" ;
                                    + " - " + GetMsg(ID_MSGCEDCU) + AllTrim((cAliasTRB)->CTRCUSTO) + "]" ;
                                    + " - " + GetMsg(ID_MSGCLSVL) + AllTrim((cAliasTRB)->CLAVLR)   + "]" ;
                                    + " - " + GetMsg(ID_MSGITMCT) + AllTrim((cAliasTRB)->ITEMCTB)  + "]"

		// Realiza validação de integridade referencial, das dimensões informadas no array aVldInt
		BIXVldIntegridade(cAlias, aVldHHJ)
		 
		//-------------------------------------------------------------------
		// Realiza a validação da integridade referencial. 
		//------------------------------------------------------------------- 
		If ( Len( aVldCV0 ) > 0 )    
			BIXVldIntegridade(cAlias, aVldCV0)    
		EndIf
		
		// Dimensão Centro de Custo
		If CTT->(MsSeek(xFilial("CTT") + (cAliasTRB)->CTRCUSTO))
			If CTT->CTT_CLASSE != '2' // Verifica o tipo da conta (!= '2' - Sintético)
				aVldHHJ[4][7] := ID_MSGSINTE
			EndIf
		Else
			aVldHHJ[4][7] := ""
		EndIf
		
		// Dimensão Classe de Valor
		If CTH->(MsSeek(xFilial("CTH") + (cAliasTRB)->CLAVLR))
			If CTH->CTH_CLASSE != '2' // Verifica o tipo da conta (!= '2' - Sintético)
				aVldHHJ[5][7] := ID_MSGSINTE
			EndIf
		Else
			aVldHHJ[5][7] := ""
		EndIf
		
		// Dimensão Item Contábil
		If CTD->(MsSeek(xFilial("CTD") + (cAliasTRB)->ITEMCTB))
			If CTD->CTD_CLASSE != '2' // Verifica o tipo da conta (!= '2' - Sintético)
				aVldHHJ[6][7] := ID_MSGSINTE
			EndIf
		Else
			aVldHHJ[6][7] := ""
		EndIf
		
		// Dimensão Conta Orçamentária
		If AK5->(MsSeek(xFilial("AK5") + (cAliasTRB)->CONTAORC))
			If AK5->AK5_TIPO != '2' // Verifica o tipo da conta (!= '2' - Sintético)
				aVldHHJ[7][7] := ID_MSGSINTE
			EndIf
		Else
			aVldHHJ[7][7] := ""
		EndIf
		
		//-------------------------------------------------------------------
		// Entidade contábil 5. 
		//------------------------------------------------------------------- 
		If ( lEntity5 )
			If aVldCV0[1][6] .AND. !Empty((cAliasTRB)->ENT05)
				cPLANO  := "05"
				cCODIGO := (cAliasTRB)->ENT05
			Else
				cPLANO  := LK_EMPTY
				cCODIGO := LK_EMPTY
			EndIf 
		EndIf   
		
		//-------------------------------------------------------------------
		// Entidade contábil 6. 
		//------------------------------------------------------------------- 			    
		If ( lEntity6 )
			If aVldCV0[2][6] .AND. !Empty((cAliasTRB)->ENT06)
				cENOR06 := BIXDoPkOrigem({{"CV0_PLANO", "06"},{"CV0_CODIGO", (cAliasTRB)->ENT06}}, "CV0")
			Else
				cENOR06 := BIXDoPkOrigem({{"CV0_PLANO", LK_EMPTY},{"CV0_CODIGO", LK_EMPTY}}, "CV0")					
			EndIf 
		EndIf      
		
		//-------------------------------------------------------------------
		// Entidade contábil 7. 
		//------------------------------------------------------------------- 			
		If ( lEntity7 )    
			If aVldCV0[3][6] .AND. !Empty((cAliasTRB)->ENT07)
				cENOR07 := BIXDoPkOrigem({{"CV0_PLANO", "07"},{"CV0_CODIGO", (cAliasTRB)->ENT07}}, "CV0")
			Else
				cENOR07 := BIXDoPkOrigem({{"CV0_PLANO", LK_EMPTY},{"CV0_CODIGO", LK_EMPTY}}, "CV0")					
			EndIf
		EndIf   
		
		//-------------------------------------------------------------------
		// Entidade contábil 8. 
		//------------------------------------------------------------------- 			   
		If ( lEntity8 )
			If aVldCV0[4][6] .AND. !Empty((cAliasTRB)->ENT08)
				cENOR08 := BIXDoPkOrigem({{"CV0_PLANO", "08"},{"CV0_CODIGO", (cAliasTRB)->ENT08}}, "CV0")
			Else
				cENOR08 := BIXDoPkOrigem({{"CV0_PLANO", LK_EMPTY},{"CV0_CODIGO", LK_EMPTY}}, "CV0")					
			EndIf 
		EndIf 
		
		//-------------------------------------------------------------------
		// Entidade contábil 9. 
		//------------------------------------------------------------------- 				
		If ( lEntity9 )
			If aVldCV0[5][6] .AND. !Empty((cAliasTRB)->ENT09)
				cENOR09 := BIXDoPkOrigem({{"CV0_PLANO", "09"},{"CV0_CODIGO", (cAliasTRB)->ENT09}}, "CV0")
			Else
				cENOR09 := BIXDoPkOrigem({{"CV0_PLANO", LK_EMPTY},{"CV0_CODIGO", LK_EMPTY}}, "CV0")					
			EndIf      
		EndIf
		
		dDATA   := IIf( !Empty((cAliasTRB)->AKDATA) , StoD((cAliasTRB)->AKDATA) , DATE_EMPTY )  // Indicador Data 
		nMESREF := Month(dDataBase)                                                             // Indicador Mês Referencia
		
		BIXCriaLog({aVldHHJ, aVldCV0} , cMsg)
		
		For nInd := 1 To Len(aMoedas)
			cMoeda := aMoedas[nInd]    
			
			(cAlias)->( dbAppend() )      
			
			BIXGravaLookUp(cAlias, aVldHHJ) // Grava Lookup da fato	  

			(cAlias)->CV0_PLANO  := cPLANO
			(cAlias)->CV0_CODIGO := cCODIGO
			(cAlias)->HHJ_ENOR06 := cENOR06
			(cAlias)->HHJ_ENOR07 := cENOR07
			(cAlias)->HHJ_ENOR08 := cENOR08
			(cAlias)->HHJ_ENOR09 := cENOR09
			(cAlias)->HHJ_MOEDA  := cMoeda // Dimensao Moeda
			
			// Indicadores                   
			(cAlias)->HHJ_DATA	 := dDATA                             // Indicador Data 
			(cAlias)->HHJ_MESREF := nMESREF                           // Indicador Mês Referencia
			(cAlias)->HHJ_VLCNTR := &("(cAliasTRB)->VALOR"  + cMoeda) // Indicador Valor
		
   		Next nInd 
			 
	(cAliasTRB)->( dbSkip() )  
	EndDo
	
	If ( Select(cAliasTRB) > 0 )
		(cAliasTRB)->( dbCloseArea() ) 
	EndIf
Return   

Static Function BIXFunLctOper( cData ) 
	Local cDataFil  := SubStr(cData, 1 , 6) + "01"
	Local cQuery    := ""
	Local cRetAlias := GetNextAlias()             
	Local cDataParm := BIXGetParam( PARM_DATAACUM, "C", DToS( Date() ) ) 
	
	 cQuery += " SELECT X.AKD_CO          AS CONTAORC,"
    cQuery += "        X.AKD_CLASSE      AS CLAORC  ,"
    cQuery += "        X.AKD_OPER        AS OPER    ,"
    cQuery += "	       X.AKD_TPSALD      AS TPSALD  ,"
    cQuery += "        X.AKD_CC          AS CTRCUSTO,"
    cQuery += "        X.AKD_ITCTB       AS ITEMCTB ,"
    cQuery += "        X.AKD_CLVLR       AS CLAVLR  ,"

 	//-------------------------------------------------------------------
	// Inclui as entidades contábeis adicionaiss no SELECT. 
	//-------------------------------------------------------------------         
	If ( lEntity5 )
		cQuery += "        X.AKD_ENT05  AS ENT05, "
	EndIf 

	If ( lEntity6 )
		cQuery += "        X.AKD_ENT06  AS ENT06, "
	EndIf 

	If ( lEntity7 )
		cQuery += "        X.AKD_ENT07  AS ENT07, "
	EndIf
	
	If ( lEntity8 )
		cQuery += "        X.AKD_ENT08  AS ENT08, "
	EndIf

	If ( lEntity9 )
		cQuery += "        X.AKD_ENT09  AS ENT09, "
	EndIf    

    cQuery += "        X.AKD_DATA        AS AKDATA  ,"
	cQuery += "        SUM( CASE WHEN X.AKD_TIPO = '1' THEN X.AKD_VALOR1 ELSE X.AKD_VALOR1*-1 END ) AS VALOR1,  " 
	cQuery += "		   SUM( CASE WHEN X.AKD_TIPO = '1' THEN X.AKD_VALOR2 ELSE X.AKD_VALOR2*-1 END ) AS VALOR2,  "
	cQuery += "		   SUM( CASE WHEN X.AKD_TIPO = '1' THEN X.AKD_VALOR3 ELSE X.AKD_VALOR3*-1 END ) AS VALOR3,  "
	cQuery += "		   SUM( CASE WHEN X.AKD_TIPO = '1' THEN X.AKD_VALOR4 ELSE X.AKD_VALOR4*-1 END ) AS VALOR4,  "
	cQuery += "   	   SUM( CASE WHEN X.AKD_TIPO = '1' THEN X.AKD_VALOR5 ELSE X.AKD_VALOR5*-1 END ) AS VALOR5   "
    
	cQuery += " FROM " + RetSqlName("AKD") + " X " 

	cQuery += " WHERE X.AKD_FILIAL = '" + xFilial("AKD") + "' "
	cQuery += "   AND X.AKD_DATA >= '" + cDataFil + "' "
	cQuery += "   AND X.AKD_DATA <= '" + cDataParm + "' " 
	cQuery += "   AND X.AKD_LCTBLQ <> '1' "                                            
	cQuery += "   AND X.AKD_STATUS = '1' "
	cQuery += "   AND X.D_E_L_E_T_ = '' "
	
	cQuery += "GROUP BY X.AKD_CO,    "
	cQuery += "         X.AKD_CLASSE,"
	cQuery += "         X.AKD_OPER,  "
	cQuery += "         X.AKD_TPSALD,"
	cQuery += "         X.AKD_CC,    "  
	cQuery += "         X.AKD_ITCTB, "
	cQuery += "         X.AKD_CLVLR, "
	
 	//-------------------------------------------------------------------
	// Inclui as entidades contábeis adicionais no GROUP BY. 
	//-------------------------------------------------------------------         
	If ( lEntity5 )
		cQuery += "        X.AKD_ENT05, "
	EndIf 

	If ( lEntity6 )
		cQuery += "        X.AKD_ENT06, "
	EndIf 

	If ( lEntity7 )
		cQuery += "        X.AKD_ENT07, "
	EndIf
	
	If ( lEntity8 )
		cQuery += "        X.AKD_ENT08, "
	EndIf

	If ( lEntity9 )
		cQuery += "        X.AKD_ENT09, "
	EndIf	
	
	cQuery += "         X.AKD_DATA  "
	
	cQuery := ChangeQuery(cQuery) 

	dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), cRetAlias, .T., .F.)
	dbSelectArea(cRetAlias)	
Return cRetAlias 