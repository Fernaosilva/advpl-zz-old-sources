#INCLUDE "protheus.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³BPMUserLocator ºAutor  ³Valdiney V GOMESº Data ³ 09/04/2007 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Realiza a localização do usuário nas tabelas do sistema        ±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ BPM                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Class BPMUserLocator
	Data cUserId
	Data aUserLocal
	Data aUserObjs
		
	Method new(cUserID) Constructor
	Method free()         	

	Method baseFind(cQuery)
	Method baseRole(cAlias, cAliasIPx) 
	Method namedQuery(cAlias)
	
	Method findIPx(cAliasIPx)
	
	Method findLocal()
	
	Method isUser()	
		
EndClass      

 
// Método Construtor 
// @param cUserId - ID valido de um usuário do Protheus
// @return self      
Method new(cUserId) Class BPMUserLocator   
	Default cUserId := ''	
	
	::cUserId 		:= cUserId
    ::aUserLocal 	:= {} 

Return   
    
  
// @param cAlias - Alias válido obtido através de uma das funções de BaseFind  
// @param cAliasIPx - String que deverá ser incluída no array 
// @return lRet   
Method baseRole (cAlias, cAliasIPx) class BPMUserLocator
	Local lRet := .F.
	
	dbSelectArea (cAlias)
	        
	
	If (lRet := !(cAlias) -> ( EOF()) )
		
		aadd(::aUserLocal, {cAliasIPx})
			
	EndIf 
	

	(cAlias) -> ( dbCloseArea() )   

Return lRet    
               

// Encapsulamento de código repetitivo. 
// @param cQuery - Query SQL em formato de String
// @return cRet              
Method baseFind(cQuery) class BPMUserLocator
	Local cAlias
					
	cAlias := GetNextAlias()
	
	cQuery := ChangeQuery(cQuery)
	dbUseArea(.T.,"TOPCONN",TCGenQry(,,cQuery),cAlias,.F.,.T.)

Return cAlias   
   
           
// Retorna uma query previamente criada.
// @param cAlias - Alias de uma tabela para a qual se tenha criado uma Query. 
// @return cRet 
Method namedQuery(cAlias) class BPMUserLocator 
	Local cQuery := ''
	
	Do Case
		Case cAlias == "IPP"
			cQuery := " SELECT DISTINCT IPP_FORM FROM " + RetSqlName("IPP")
			cQuery += " WHERE IPP_IDUSER='" + ::cUserId + "'"
			cQuery += " AND D_E_L_E_T_= ''"		
		
		Case cAlias == "IP4"
			cQuery := " SELECT DISTINCT IP4_RESP FROM " + RetSqlName("IP4")
			cQuery += " WHERE IP4_RESP='" + ::cUserId + "'"
			cQuery += " AND D_E_L_E_T_=''"
			
		Case cAlias == "IPA"
			cQuery := " SELECT DISTINCT IPA_POSTO FROM " + RetSqlName("IPA")
			cQuery += " WHERE'" + ::cUserId + "'"
			cQuery += " IN (IPA_CODUSU, IPA_POSTO)"
			cQuery += " AND D_E_L_E_T_=''"
			
		Case cAlias == "IPO"
			cQuery := " SELECT DISTINCT IPO_IDUSER FROM " + RetSqlName("IPO")
			cQuery += " WHERE IPO_IDUSER='" + ::cUserId + "'"
			cQuery += " AND D_E_L_E_T_=''"
			
		Case cAlias == "IPN"
			cQuery := " SELECT DISTINCT IPN_IDUSER FROM " + RetSqlName("IPN")
			cQuery += " WHERE IPN_IDUSER='" + ::cUserId + "'"
			cQuery += " AND D_E_L_E_T_=''"
			
		Case cAlias == "IP8"
			cQuery := " SELECT DISTINCT IP8_VALOR FROM "
			cQuery += RetSqlName("IP8") + " IP8 , "
			cQuery += RetSqlName("IP7") + " IP7 "
			cQuery += " WHERE IP8_VALOR = '" + ::cUserId + "'"
			cQuery += " AND IP7_PROPR='RESPONSAVEL' "
			cQuery += " AND IP8_SHAPE = IP7_SHAPE "
			cQuery += " AND IP8_ITEM = IP7_ITEM "
			cQuery += "	AND IP8.D_E_L_E_T_='' "
			cQuery += "	AND IP7.D_E_L_E_T_='' "  
	EndCase 
		
Return cQuery
        

// Verifica se há incidência do usuário na tabela IPxxx0     
// @param xAliasIPx - {"IPx,"IPy"} || "IPx"
// @param
// @return lRet
Method findIPx(xAliasIPx) Class BPMUserLocator
	Local lRet 	:= .F.
	Local aArea := {} 
	Local i	                          
	
	If valType(xAliasIPx) == "A"
	    For i = 1 to Len (xAliasIPx)
	     	::findIPx(xAliasIPx[i])
	    Next i 
	Else
		If &( xAliasIPx )->(RecCount()) > 0
			aArea := getArea()	
	 
			lRet := ::baseRole(	    ::baseFind (::namedQuery( xAliasIPx ))    ,     xAliasIPx )
			
			RestArea(aArea)
		EndIf
	EndIf
Return lRet    
    

// Localiza todos as tabelas nas quais o usuário está cadastrado                 
// @return aRet - Array contendo o alias das tabelas
Method findLocal() Class BPMUserLocator
    ::aUserLocal := {}
    
    ::findIPx({"IPP","IP4","IPA","IPO","IPN","IP8"})             
         
Return (AClone(::aUserLocal))
         
               
// Verifica se o usuário tem alguma permissão no BPM ou se é responsável por alguma tarefa.
// @return lRet 
Method IsUser()Class BPMUserLocator
Local lRet := .F.                      
  
If !(lRet := ::findIPx("IPN"))
	lRet := ::findIPx("IP8")
EndIf

Return lRet
                      
       
// Reinicializa o valor dos atributos da classe.
// @return lRet 
Method Free()Class BPMUserLocator
	::cUserId 		:= ""
	::aUserLocal 	:= {}
Return