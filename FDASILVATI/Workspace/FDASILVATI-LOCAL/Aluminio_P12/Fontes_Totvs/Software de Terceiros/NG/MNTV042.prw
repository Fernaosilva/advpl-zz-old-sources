#INCLUDE "PROTHEUS.CH"

//---------------------------------------------------------------------
/*/{Protheus.doc} MNTV042
Quantidade de quilometros rodados   
    
@param De_Data       Data inicio   
@param Ate_Data      Ate data      
@param De_Familia    De Familia           
@param Ate_Familia   Ate Familia      
@param De_Modelo     De Modelo     
@param Ate_Modelo    Ate Modelo            
@param Aditivo       Aditivo               

@author Lucio Amorim
@since 08/01/2015
@version MP11
@return nQuiRod  Quantidade de quilometros rodados  
/*/
//---------------------------------------------------------------------


Function MNTV042(De_Data,Ate_Data,De_Familia,Ate_Familia, De_Modelo,Ate_Modelo, Aditivo)
Local aAreaOLD   := GetArea()
Local De_FamiliaL:= If(De_Familia = Nil,Space(NGSEEKDIC("SX3","T9_CODFAMI",2,"X3_TAMANHO")),De_Familia) 
Local De_ModeloL :=  If(De_Modelo = Nil,Space(NGSEEKDIC("SX3","T9_TIPMOD" ,2,"X3_TAMANHO")),De_Modelo) 


// Variáveis de Histórico de Indicadores
Local lMV_HIST  := NGI6MVHIST()
Local aParams   := {}
Local cCodIndic := "MNTV042"
Local nResult   := 0

// Armazena os Parâmetros
If lMV_HIST
	aParams := {}
	aAdd(aParams, {"DE_DATA"    , De_Data})
	aAdd(aParams, {"ATE_DATA"   , Ate_Data})
	aAdd(aParams, {"DE_FAMILIA" , De_Familia})
	aAdd(aParams, {"ATE_FAMILIA", Ate_Familia})
	aAdd(aParams, {"DE_MODELO"  , De_Modelo})
	aAdd(aParams, {"ATE_MODELO" , Ate_Modelo})
	aAdd(aParams, {"ADITIVO"    , Aditivo})
EndIf

If ValType(De_Data) != "D" .or. ValType(Ate_Data) != "D"
	NGI6PREPVA(cCodIndic, nResult)
	Return nResult
Endif

cAliasQry := GetNextAlias()
// Query
If lMV_HIST
	cQuery := " SELECT * "
Else
	cQuery := " SELECT SUM( TBL1.ACUMULADO_BEM )  AS ACUMULADA  "
EndIf
     cQuery += " FROM ( SELECT * FROM ( "
      cQuery += " SELECT ( MAX ( TP1.TP_ACUMCON )  - MIN( TP1.TP_ACUMCON ) ) AS ACUMULADO_BEM  "
       cQuery += " FROM "+RetSQLName("STP")+" TP1 "
        cQuery += " INNER JOIN "+RetSQLName("ST9")+" ST9 ON "
        cQuery += " ST9.T9_CODBEM = TP1.TP_CODBEM "
		cQuery += "WHERE "
        cQuery += " ST9.T9_CATBEM         <    > 3  "
        cQuery += " AND ST9.T9_TIPMOD     >    =    " + ValToSQL(De_ModeloL)   + " "
        cQuery += " AND ST9.T9_TIPMOD     <    =    " + ValToSQL(Ate_ModeloL)  + " "
        cQuery += " AND ST9.T9_CODFAMI    >    =    " + ValToSQL(De_FamiliaL)  + " "
        cQuery += " AND ST9.T9_CODFAMI    <    =    " + ValToSQL(Ate_FamiliaL) + " "
        cQuery += " AND TP1.TP_DTLEITU    >    =    " + ValToSQL(De_Data)      + " "
        cQuery += " AND TP1.TP_DTLEITU    <    =    " + ValToSQL(Ate_Data)     + " "
        cQuery += " AND TP1.D_E_L_E_T_    <    >'*' "
		 cQuery += " GROUP BY TP1.TP_CODBEM "
		 cQuery += " ) TBL "
	 cQuery += " ) TBL1"
	

cQuery := ChangeQuery(cQuery)
dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),cAliasQry, .F., .T.)
NGI6PREPDA(cAliasQry, cCodIndic)

dbSelectArea(cAliasQry)
dbGoTop()
If !Eof()
	nQtdAdt := (cAliasQry)->ACUMULADA
End
(cAliasQry)->(dbCloseArea())

// RESULTADO
nResult := nQtdAdt
NGI6PREPVA(cCodIndic, nResult)

RestArea(aAreaOLD)
Return nResult