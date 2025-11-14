#include "BIXDefs.ch"

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXPCOVisao
Extrator para a tabela fato Visão Gerencial do Projeto Extrator TOTVS B.I.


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
function BIXPCOVisao(aParam)
		
	// processa a tabela de Visão Gerencial
	BIXPCOVisao():BIXPCOVisao(aParam)
	
return


//-------------------------------------------------------------------
/*/{Protheus.doc} BIXPCOVisao
Classe do extrator para a tabela fato Visão Gerencial do Projeto Extrator TOTVS B.I.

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
Class BIXPCOVisao from BIXProcess
	
	method BIXPCOVisao() constructor
	method BIXAdvPL()
	
EndClass

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXPCOVisao
Construtor do extrator para a tabela fato Visão Gerencial do Projeto Extrator TOTVS B.I.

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
method BIXPCOVisao(aParam) class BIXPCOVisao
	Local aFKs := {}
	
	aAdd( aFKs, {"HHK_CCUSTO" , "CTT"} )    
	aAdd( aFKs, {"HHK_CLVL"   , "CTH"} )  
	aAdd( aFKs, {"HHK_CLORCT" , "AK6"} )  
	aAdd( aFKs, {"HHK_CTORCT" , "AK5"} )  
	aAdd( aFKs, {"HHK_ENOR05" , "CV0"} )  
	aAdd( aFKs, {"HHK_ITMCTB" , "CTD"} )
	aAdd( aFKs, {"HHK_OPORCT" , "AKF"} ) 
	aAdd( aFKs, {"HHK_TPSALD" , "AL2"} )   
	aAdd( aFKs, {"HHK_CTGER"  , "AKO"} )
	
	::BIXProcess(aParam, aFKs, "HHK")
	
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
method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXPCOVisao
	Local aVldHHK    := {}      
	Local aVldCV0    := {} 
	Local aMoedas	 := BIXGetMoeFato(::cTabStage) 
	Local cVision	 := TrimParam( BIXGetParam( PARM_VISGER, "C", "" ), ";" ) 
	Local cMoeda	 := ""  
	Local cMsg       := ""   
	Local cFilter    := ""  
	Local nInd       := 0      
	Local nRecNo     := 0
	Local lNext      := .F.  
	Local cArq       := CriaTrab(NIL,.F.)      
	Local cIndex 	 := CriaTrab(NIL,.F.)
	Local nTotal     := 0
	
	// Variáveis para otimização do laço 'For'
	Local cENOR06 := ""
	Local cENOR07 := ""
	Local cENOR08 := ""
	Local cENOR09 := ""
	Local cCODIGO := ""
	Local cCO     := ""
	Local nVLCNTR := 0 
	Local nMESREF := 0
	Local cExpRet := ""
	Local cItem   := ""
	Local cPLANO  := ""
	Local dDATA   := CtoD("  /  /  ")
	
	ChkFile("AKD")

	Private cAliasTRB  	:= ""    
	Private cAliasTemp 	:= ""
	Private lEntity5   	:= Iif(AKD->(FieldPos("AKD_ENT05")) > 0, .T., .F.)
	Private lEntity6   	:= Iif(AKD->(FieldPos("AKD_ENT06")) > 0, .T., .F.)
	Private lEntity7   	:= Iif(AKD->(FieldPos("AKD_ENT07")) > 0, .T., .F.)
	Private lEntity8   	:= Iif(AKD->(FieldPos("AKD_ENT08")) > 0, .T., .F.)
	Private lEntity9   	:= Iif(AKD->(FieldPos("AKD_ENT09")) > 0, .T., .F.)

	
	If AllTrim(cVision) <> "'ZZ'" 
		// Array contendo as informações de validação dos Lookups
		aAdd(aVldHHK, { "AL2" , 1 , {"(cAliasTRB)->TPSALD"  }  , ID_MSGTPSLD  , {"AL2_TPSALD"}  , .T. } )     // Dimensão Tipo de Saldo
		aAdd(aVldHHK, { "AKF" , 1 , {"(cAliasTRB)->OPER"    }  , ID_MSGOPORC  , {"AKF_CODIGO"}  , .T. } )     // Dimensão Operação Orçamentária
		aAdd(aVldHHK, { "AK6" , 1 , {"(cAliasTRB)->CLAORC"  }  , ID_MSGCLORC  , {"AK6_CODIGO"}  , .T. } )     // Dimensão Classe Orçamentária  
		aAdd(aVldHHK, { "CTT" , 1 , {"(cAliasTRB)->CTRCUSTO"}  , ID_MSGCEDCU  , {"CTT_CUSTO"}   , .T. , ""} ) // Dimensão Centro de Custo
		aAdd(aVldHHK, { "CTH" , 1 , {"(cAliasTRB)->CLAVLR"  }  , ID_MSGCLSVL  , {"CTH_CLVL"}    , .T. , ""} ) // Dimensão Classe de Valor
		aAdd(aVldHHK, { "CTD" , 1 , {"(cAliasTRB)->ITEMCTB" }  , ID_MSGITMCT  , {"CTD_ITEM"}    , .T. , ""} ) // Dimensão Item Contabil
		aAdd(aVldHHK, { "AK5" , 1 , {"(cAliasTRB)->CONTAORC"}  , ID_MSGCTORC  , {"AK5_CODIGO"}  , .T. , ""} ) // Dimensão Conta Orçamentária
		aAdd(aVldHHK, { "AKO" , 1 , {"(cAliasTemp)->CODIGO","(cAliasTemp)->COAKP" } , ID_MSGVISIN  , {"AKO_CODIGO","AKO_CO"}  , .T. } ) // Dimensão Visão Gerencial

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
		
		ChkFile("AKO")
		AKO->(DbSetOrder(1))
	
		cAliasTemp := BIXFluxoPrincipal(cVision, @cArq, @cIndex)
		(cAliasTemp)->(dbGoTop())
	
		While (cAliasTemp)->( !Eof() )  

			If !Empty((cAliasTemp)->FORMUL)
			    
				If ( lEntity6 )
					cENOR06 := BIXDoPkOrigem({{"CV0_PLANO", LK_FORM_EMPTY},{"CV0_CODIGO", LK_FORM_EMPTY}}, "CV0") //Dimensão Entidade Orçamentária 06
			    EndIf     
			        
			   	If ( lEntity7 )
					cENOR07 := BIXDoPkOrigem({{"CV0_PLANO", LK_FORM_EMPTY},{"CV0_CODIGO", LK_FORM_EMPTY}}, "CV0") //Dimensão Entidade Orçamentária 07
				EndIf	 
					
				If ( lEntity8 )	
					cENOR08 := BIXDoPkOrigem({{"CV0_PLANO", LK_FORM_EMPTY},{"CV0_CODIGO", LK_FORM_EMPTY}}, "CV0") //Dimensão Entidade Orçamentária 08
				EndIf
					
				If ( lEntity9 )	
					cENOR09 := BIXDoPkOrigem({{"CV0_PLANO", LK_FORM_EMPTY},{"CV0_CODIGO", LK_FORM_EMPTY}}, "CV0") //Dimensão Entidade Orçamentária 09
    			EndIf
    			
				// Dimensao Visão Gerencial
				AKO->(DbSetOrder(1))
				If AKO->(MsSeek(xFilial("AKO") + (cAliasTemp)->CODIGO + (cAliasTemp)->COAKP) )
					cCODIGO := (cAliasTemp)->CODIGO
					cCO     := (cAliasTemp)->COAKP 
				Else
					cCODIGO := LK_EMPTY
					cCO     := LK_EMPTY
				Endif
				
				If AKP->AKP_OPERAC == "1"
					nVLCNTR := &(AllTrim(AKP->AKP_FORMUL))      // Indicador Valor
				Else
					nVLCNTR := &(AllTrim(AKP->AKP_FORMUL)) * -1 // Indicador Valor	
				EndIf     
				
				nVLCNTR := Month(dDataBase) 

				For nInd := 1 To Len(aMoedas)
						
					cMoeda := aMoedas[nInd]    
					
					(cAlias)->( dbAppend() ) 
				
					(cAlias)->CV0_PLANO  := LK_FORM_EMPTY // Dimensão Entidade Orçamentária 05
					(cAlias)->CV0_CODIGO := LK_FORM_EMPTY // Dimensão Entidade Orçamentária 05
					(cAlias)->HHK_ENOR06 := cENOR06       // Dimensão Entidade Orçamentária 06
					(cAlias)->HHK_ENOR07 := cENOR07       // Dimensão Entidade Orçamentária 07
					(cAlias)->HHK_ENOR08 := cENOR08       // Dimensão Entidade Orçamentária 08
					(cAlias)->HHK_ENOR09 := cENOR09       // Dimensão Entidade Orçamentária 09
					(cAlias)->CTT_CUSTO  := LK_FORM_EMPTY // Dimensão Centro de Custo
					(cAlias)->CTH_CLVL   := LK_FORM_EMPTY // Dimensão Classe de Valor
					(cAlias)->CTD_ITEM   := LK_FORM_EMPTY // Dimensão Item Contábil
					(cAlias)->AK5_CODIGO := LK_FORM_EMPTY // Dimensão 
					(cAlias)->AL2_TPSALD := LK_FORM_EMPTY // Dimensão Tipo de Saldo
					(cAlias)->AKF_CODIGO := LK_FORM_EMPTY // Dimensão 
					(cAlias)->AK6_CODIGO := LK_FORM_EMPTY // Dimensão     
					(cAlias)->AKO_CODIGO := cCODIGO
					(cAlias)->AKO_CO     := cCO					
					
					(cAlias)->HHK_MOEDA  := cMoeda 		  // Dimensao Moeda
					(cAlias)->HHK_DATA   := DATE_EMPTY
					(cAlias)->HHK_MESREF := nMESREF
					(cAlias)->HHK_VLCNTR := nVLCNTR

				Next nInd				

			Else       
				
				cCo       := (cAliasTemp)->COAKP
				cItem     := (cAliasTemp)->ITEMAKP 
				cExpRet   := ""  
			    
				While (cAliasTemp)->ITEMAKP == cItem .AND. (cAliasTemp)->COAKP == cCo
					cExpRet += " " + (cAliasTemp)->CPOFIL + " <= '" + (cAliasTemp)->VALFIM + "' AND " + (cAliasTemp)->CPOFIL + " >= '" + (cAliasTemp)->VALINI + "' AND"
					
					(cAliasTemp)->(DbSkip())
				EndDo
				
				cExpRet   := SubStr(cExpRet, 1, Len(cExpRet)-3)
				cAliasTRB := BIXFunExpFil( cDataDe , cExpRet )
					
				While (cAliasTRB)->( !Eof() )
						
					cMsg := GetMsg(ID_MSGINVGE)  + " - " + GetMsg(ID_MSGCTORC) + AllTrim((cAliasTRB)->CONTAORC) + "]" ;
                                                 + " - " + GetMsg(ID_MSGCLORC) + AllTrim((cAliasTRB)->CLAORC)   + "]" ;
                                                 + " - " + GetMsg(ID_MSGCEDCU) + AllTrim((cAliasTRB)->CTRCUSTO) + "]" ;
                                                 + " - " + GetMsg(ID_MSGCLSVL) + AllTrim((cAliasTRB)->CLAVLR)   + "]" ;
                                                 + " - " + GetMsg(ID_MSGITMCT) + AllTrim((cAliasTRB)->ITEMCTB)  + "]"
					  
		  			// Realiza validação de integridade referencial, das dimensões informadas no array aVldInt
					BIXVldIntegridade(cAlias, aVldHHK)  
					BIXVldIntegridade(cAlias, aVldCV0)    
						
					// Dimensão Centro de Custo
					If CTT->(MsSeek(xFilial("CTT") + (cAliasTRB)->CTRCUSTO))
						If CTT->CTT_CLASSE != '2' // Verifica o tipo da conta (!= '2' - Sintético)
							aVldHHK[4][7] := ID_MSGSINTE
						EndIf
					Else
						aVldHHK[4][7] := ""
					EndIf
						
					// Dimensão Classe de Valor
					If CTH->(MsSeek(xFilial("CTH") + (cAliasTRB)->CLAVLR))
						If CTH->CTH_CLASSE != '2' // Verifica o tipo da conta (!= '2' - Sintético)
							aVldHHK[5][7] := ID_MSGSINTE
						EndIf
					Else
						aVldHHK[5][7] := ""
					EndIf
						
					// Dimensão Item Contábil
					If CTD->(MsSeek(xFilial("CTD") + (cAliasTRB)->ITEMCTB))
						If CTD->CTD_CLASSE != '2' // Verifica o tipo da conta (!= '2' - Sintético)
							aVldHHK[6][7] := ID_MSGSINTE
						EndIf
					Else
						aVldHHK[6][7] := ""
					EndIf
						
					// Dimensão Conta Orçamentária
					If AK5->(MsSeek(xFilial("AK5") + (cAliasTRB)->CONTAORC))
						If AK5->AK5_TIPO != '2' // Verifica o tipo da conta (!= '2' - Sintético)
							aVldHHK[7][7] := ID_MSGSINTE
						EndIf
					Else
						aVldHHK[7][7] := ""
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
										
					dDATA   := IIf(!Empty((cAliasTRB)->AKDATA),STOD((cAliasTRB)->AKDATA),DATE_EMPTY)  // Indicador Data 
					nMESREF := Month(dDataBase)                                                       // Indicador Mês Referencia 
					
					BIXCriaLog({aVldHHK, aVldCV0} , cMsg)
					
					For nInd := 1 To Len(aMoedas)
						cMoeda := aMoedas[nInd]  
							
						(cAlias)->( dbAppend() )      
							
						BIXGravaLookUp(cAlias, aVldHHK) // Grava Lookup da fato	 
	
						(cAlias)->CV0_PLANO  := cPLANO
						(cAlias)->CV0_CODIGO := cCODIGO   
						(cAlias)->HHK_ENOR06 := cENOR06
						(cAlias)->HHK_ENOR07 := cENOR07
						(cAlias)->HHK_ENOR08 := cENOR08
						(cAlias)->HHK_ENOR09 := cENOR09
						(cAlias)->HHK_MOEDA  := cMoeda // Dimensao Moeda
							
						// indicadores
						(cAlias)->HHK_DATA	 := dDATA
						(cAlias)->HHK_MESREF := nMESREF
						       
						If AKP->AKP_OPERAC == "1"
							(cAlias)->HHK_VLCNTR := &("(cAliasTRB)->VALOR"  + cMoeda)      // Indicador Valor
						Else
							(cAlias)->HHK_VLCNTR := &("(cAliasTRB)->VALOR"  + cMoeda) * -1 // Indicador Valor	
						EndIf
							
					Next nInd
					
					(cAliasTRB)->( dbSkip() )  
				EndDo
					
				(cAliasTRB)->( dbCloseArea() )				
			EndIf    
				    
			(cAliasTemp)->(DbSkip())
		EndDo		
			
		
		If Select(cAliasTemp) > 0
			(cAliasTemp)->( dbCloseArea() )
		EndIf                              
		
		If Select("TRB") > 0
			TRB->( DbCloseArea() )
		EndIf                     
		
		//-- Deleta indice 1
		If File(cIndex+OrdBagext())
			fErase(cIndex+OrdBagext())
		EndIf
		
		//-- Deleta arquivo temporario
		If File(cArq+".dbf")
			fErase(cArq+".dbf")
		EndIf
	Else 
		sysout("BIXPCOVisao", GetMsg(ID_MSGVGDES) ) //###"Parâmetro ativo no wizard para desabilitar processamento de visões gerenciais."
	EndIf

Return   

Static Function BIXFluxoPrincipal( cVis , cArq , cIndex )
	Local cAliasPrin := GetNextAlias()    
	Local cFilter    := ""
	Local cChave     := ""
	
	cFilter := 	"SELECT AKP.AKP_ITEM   AS ITEMAKP , AKP.AKP_CO     AS COAKP  , AKM.AKM_CPOFIL AS CPOFIL, "
	cFilter += 	"       AKP.AKP_VALINI AS VALINI  , AKP.AKP_VALFIM AS VALFIM , AKP.AKP_FORMUL AS FORMUL, "
	cFilter +=  "       AKP.AKP_CODIGO AS CODIGO  , AKP.AKP_ITECFG AS ITECFG  "
	cFilter += 	"FROM " + RetSqlName("AKP") + " AKP "
	cFilter += 	"INNER JOIN " + RetSqlName("AKM") + " AKM "
	cFilter += 	"    ON AKM.AKM_CONFIG = AKP.AKP_CONFIG   "
	cFilter += 	"   AND AKM.AKM_ITEM = AKP.AKP_ITECFG     "
	cFilter += 	"WHERE AKP.AKP_FILIAL = '" + xFilial("AKP") + "' "
	cFilter +=  "  AND AKM.AKM_FILIAL = '" + xFilial("AKM") + "' "
	cFilter +=  "  AND AKM.AKM_ENTFIL = 'AKD' "
	cFilter +=  "  AND AKM.D_E_L_E_T_ = '' "
	cFilter += 	"  AND AKP.D_E_L_E_T_ = '' "

	If !Empty(cVis)
		cFilter += " AND AKP.AKP_CODIGO IN ("+ cVis +") "
	EndIf
	
	cFilter := ChangeQuery(cFilter)
	
	TcQuery cFilter New Alias "TRB"	
	
	Copy To &cArq
	
	dbUseArea(.T.,,cArq,cAliasPrin,.T.,.T.)
	
	cChave := "CODIGO+COAKP"
	IndRegua(cAliasPrin,cIndex,cChave,,,,.F.)      
	
	dbClearIndex()
	dbsetIndex(cIndex+OrdBagExt())
	
Return cAliasPrin     

Static Function BIXFunExpFil( cData , cExpRet  )
	Local cDataFil  	:= SubStr(cData, 1 , 6) + "01"  
	Local cDataParm  	:= BIXGetParam( PARM_DATAACUM, "C", DToS( Date() ) )
	Local cRetAlias 	:= GetNextAlias()
	Local cFilter   	:= ""      
		
	cFilter := " SELECT X.AKD_DATA   AS AKDATA  , X.AKD_CO    AS CONTAORC, "
	cFilter += " 		X.AKD_CLASSE AS CLAORC  , X.AKD_OPER  AS OPER    , "
	cFilter += "        X.AKD_TPSALD AS TPSALD  , X.AKD_CC    AS CTRCUSTO, "
	cFilter += "        X.AKD_ITCTB  AS ITEMCTB , X.AKD_CLVLR AS CLAVLR  , "
     
 	//-------------------------------------------------------------------
	// Inclui as entidades contábeis adicionaiss no SELECT. 
	//-------------------------------------------------------------------         
	If ( lEntity5 )
		cFilter += "        X.AKD_ENT05  AS ENT05   , "
	EndIf 

	If ( lEntity6 )
		cFilter += "        X.AKD_ENT06  AS ENT06   , "
	EndIf 

	If ( lEntity7 )
		cFilter += "        X.AKD_ENT07  AS ENT07   , "
	EndIf
	
	If ( lEntity8 )
		cFilter += "        X.AKD_ENT08  AS ENT08   , "
	EndIf

	If ( lEntity9 )
		cFilter += "        X.AKD_ENT09  AS ENT09   , "
	EndIf

	cFilter += "        SUM( CASE WHEN X.AKD_TIPO = '1' THEN X.AKD_VALOR1 ELSE X.AKD_VALOR1*-1 END ) AS VALOR1,  " 
	cFilter += "		SUM( CASE WHEN X.AKD_TIPO = '1' THEN X.AKD_VALOR2 ELSE X.AKD_VALOR2*-1 END ) AS VALOR2,  "
	cFilter += "		SUM( CASE WHEN X.AKD_TIPO = '1' THEN X.AKD_VALOR3 ELSE X.AKD_VALOR3*-1 END ) AS VALOR3,  "
	cFilter += "		SUM( CASE WHEN X.AKD_TIPO = '1' THEN X.AKD_VALOR4 ELSE X.AKD_VALOR4*-1 END ) AS VALOR4,  "
	cFilter += "   		SUM( CASE WHEN X.AKD_TIPO = '1' THEN X.AKD_VALOR5 ELSE X.AKD_VALOR5*-1 END ) AS VALOR5   "
	
	cFilter += " FROM " + RetSqlName("AKD") + " X "  
	cFilter += " WHERE X.AKD_FILIAL = '" + xFilial("AKD") + "' "
	cFilter += " AND X.AKD_DATA >= '" + cDataFil + "' "   
	cFilter += " AND X.AKD_DATA <= '" + cDataParm + "' " 
	cFilter += " AND " + cExpRet + " "               
	cFilter += " GROUP BY X.AKD_DATA  , X.AKD_CO   , X.AKD_CLASSE, X.AKD_OPER  , "
	cFilter += "          X.AKD_TPSALD, X.AKD_CC   , X.AKD_ITCTB , X.AKD_CLVLR "
	 
 	//-------------------------------------------------------------------
	// Inclui as entidades contábeis adicionais no GROUP BY. 
	//-------------------------------------------------------------------         
	If ( lEntity5 )
		cFilter += "        ,X.AKD_ENT05 "
	EndIf 

	If ( lEntity6 )
		cFilter += "        ,X.AKD_ENT06 "
	EndIf 

	If ( lEntity7 )
		cFilter += "        ,X.AKD_ENT07 "
	EndIf
	
	If ( lEntity8 )
		cFilter += "        ,X.AKD_ENT08 "
	EndIf

	If ( lEntity9 )
		cFilter += "        ,X.AKD_ENT09 "
	EndIf	
	
	cFilter := ChangeQuery(cFilter)
	dbUseArea(.T., "TOPCONN", TCGenQry(,,cFilter), cRetAlias, .T., .F.)
	dbSelectArea(cRetAlias)
Return cRetAlias 