#INCLUDE "PROTHEUS.CH"
#INCLUDE "PARMTYPE.CH"

//--------------------------------------------------------------------
/*/{Protheus.doc} STDCondPg
Consulta no banco as condicoes de pagamento disponiveis

@param   	
@author  	Varejo
@version 	P11.8
@since   	25/03/2013
@return  	aCondicoes - Array de condicoes de pagamentos
@obs     
@sample
/*/
//--------------------------------------------------------------------
Function STDCondPg()

Local	aArea				:= GetArea()		// Armazena alias corrente
Local aCondicoes 		:= {} 				// Array de condicoes de pagamentos

//Carrega com as condicoes gravadas no SE4
DbSelectArea("SE4")
DbSeek(xFilial("SE4"))
While !Eof() .AND. SE4->E4_FILIAL == xFilial("SE4")
	IIF(SE4->E4_TIPO <> "9", Aadd(aCondicoes, {SE4->E4_CODIGO, SubStr( E4_DESCRI, 1, 20 ), E4_FORMA, E4_TIPO, E4_DESCFIN, E4_ACRSFIN, E4_ACRES }), Nil)
	dbSkip()
End

RestArea(aArea)
													  
Return aCondicoes



//--------------------------------------------------------------------
/*/{Protheus.doc} STDSCDPG
Persiste o campo L1_CONDPG

@param   	
@author  	Varejo
@version 	P11.8
@since   	10/06/2015
@return  	aCondicoes - Array de condicoes de pagamentos
@obs     
@sample
/*/
//--------------------------------------------------------------------
Function STDSCondPG(cInfo)

STDSPBasket("SL1", "L1_CONDPG", cInfo)

Return Nil
