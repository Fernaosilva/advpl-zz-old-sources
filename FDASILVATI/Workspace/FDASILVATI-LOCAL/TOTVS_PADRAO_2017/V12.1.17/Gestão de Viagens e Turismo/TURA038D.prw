#INCLUDE 'Totvs.ch'
#INCLUDE 'FwMVCDef.ch'


/*/{Protheus.doc} ModelDef
ModelDef para manipulação das associações na conciliações
@type function
@author Anderson Toledo
@since 10/08/2016
@version 1.0
/*/
Static Function ModelDef()
	Local oStruG6H := FwFormStruct( 1, 'G6H', 						 							,.F.   )
	Local oStruG6J := FWFormStruct( 1, 'G6J', 													,.F. 	)
	Local oStruG6I := FWFormStruct( 1, 'G6I', 													,.F. 	)
	Local oStruG3R := FWFormStruct( 1, 'G3R', 													,.F. 	)
	Local oModel	:= nil	

	oModel := MPFormModel():New('TURA038D', /*bPreValidacao*/, /*bPosValid*/, /*bCommit*/, /*bCancel*/ )

	oModel:AddFields( 'G6H_MASTER', /*cOwner*/, oStruG6H )
	oModel:GetModel( 'G6H_MASTER' ):SetOnlyQuery(.T.)
		
	oModel:AddGrid( 'G6I_ITENS', 'G6H_MASTER', oStruG6I )
	oModel:SetRelation( 'G6I_ITENS',{	{ 'G6I_FILIAL', "xFilial( 'G6H' )" }	,;
											{ 'G6I_FATURA', 'G6H_FATURA' }			}, G6I->( IndexKey( 1 ) ) )
	oModel:GetModel('G6I_ITENS'):SetNoInsertLine(.T.)											
		
	oModel:AddGrid( 'G6J_ITENS', 'G6H_MASTER', oStruG6J )
	oModel:SetRelation('G6J_ITENS',{ 	{'G6J_FILIAL','xFilial("G6J")'	}	,;
											{'G6J_FATURA', 'G6H_FATURA'		} 	},	G6J->( IndexKey(1) ) )
		
Return oModel