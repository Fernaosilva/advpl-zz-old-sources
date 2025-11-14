#INCLUDE "PROTHEUS.CH"
#INCLUDE "PARMTYPE.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} STBValues
Tratamento dos valores da venda

@param   
@author  Varejo
@version P11.8
@since   29/03/2012
@return  Nil
@obs
@sample
/*/
//-------------------------------------------------------------------
Function STBValues()

Local oTotal	   		:= STFGetTot() 					// Totalizador
Local nFreight	   		:= 0							// Valor Frete, Seguro e Despesa

/*/
	O Frete que estiver no totalizador é considerado Acréscimo. Incluído via importação de orçamento(tipo FOB)
/*/
nFreight := oTotal:GetValue("L1_FRETE") + oTotal:GetValue("L1_SEGURO") +  oTotal:GetValue("L1_DESPESA")

/*/
	Atualiza totalizador
/*/
STFSetTot( "L1_VLRLIQ"	, oTotal:GetValue("L1_VLRTOT")									)
STFSetTot( "L1_VALBRUT"	, oTotal:GetValue("L1_VALMERC") -  oTotal:GetValue("L1_DESCONT"))
STFSetTot( "L1_VLRTOT"	, oTotal:GetValue("L1_VLRTOT") + oTotal:GetValue("L1_ACRSFIN")	) // Adiciona no VLRTOT por ultimo para nao duplicar

/*/
	Porcentagem de Desconto no Total
/*/
STFSetTot( "L1_DESCNF"	, STBDiscConvert(oTotal:GetValue("L1_DESCONT"), "V", oTotal:GetValue("L1_VALBRUT"))[2] )

/*/
	Atualiza Cesta
/*/
STDSPBasket(	"SL1"	,	"L1_VALMERC"	,	oTotal:GetValue( "L1_VALMERC"	)	)
STDSPBasket(	"SL1"	,	"L1_VLRTOT"	   	,	oTotal:GetValue( "L1_VLRTOT"	)	)                                                                              
STDSPBasket(	"SL1"	,	"L1_DESCONT"   	,	oTotal:GetValue( "L1_DESCONT"	)	)
STDSPBasket(	"SL1"	,	"L1_DESCNF"   	,	oTotal:GetValue( "L1_DESCNF"	)	)
STDSPBasket(	"SL1"	,	"L1_VLRLIQ"   	,	oTotal:GetValue( "L1_VLRLIQ"	)	)
STDSPBasket(	"SL1"	,	"L1_VALBRUT"   	,	oTotal:GetValue( "L1_VALBRUT"	)	)
STDSPBasket(	"SL1"	,	"L1_JUROS"   	,	oTotal:GetValue( "L1_JUROS"		)	)

Return Nil

