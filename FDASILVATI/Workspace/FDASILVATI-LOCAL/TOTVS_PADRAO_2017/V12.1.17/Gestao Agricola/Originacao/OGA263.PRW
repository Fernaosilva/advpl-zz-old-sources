#INCLUDE "OGA263.ch"
#include "protheus.ch"
#include "fwmbrowse.ch"
#include "fwmvcdef.ch"

/** {Protheus.doc} OGA263
Rotina para apresentação dos fechamentos dos serviços de armazenagem
***
@param: 	Nil
@author: 	Bruna Fagundes Rocio
@since: 	13/01/2015
@Uso: 		SIGAAGR - Originação de Grãos
*/
Function OGA263()
Local oMBrowse := Nil

oMBrowse := FWMBrowse():New()
oMBrowse:SetAlias( "NKS" )
oMBrowse:SetDescription( STR0001 ) //"Fechamentos Serviços de Armazenagem"
oMBrowse:AddLegend( "NKS_STATUS='1'", "GREEN"	  , STR0002   ) //"Gerado"
oMBrowse:AddLegend( "NKS_STATUS='2'", "RED"    , STR0003 )   //"Cancelado"
oMBrowse:AddLegend( "NKS_STATUS='3'", "YELLOW" , STR0004  )  //"Vinculado"
oMBrowse:DisableDetails()
oMBrowse:Activate()

Return()

/** {Protheus.doc} MenuDef
Função que retorna os itens para construção do menu da rotina
****
@param: 	Nil
@return:	aRotina - Array com os itens do menu
@author: 	Bruna Fagundes Rocio
@since: 	13/01/2015
@Uso: 		OGA263 - Movimentos Serviços do Contrato
*/

Static Function MenuDef()
Local aRotina := {}

aAdd( aRotina, { STR0005, 'OGA263Visual()', 0, 2, 0, Nil } ) //'Visualizar'
aAdd( aRotina, { STR0006, 'OGA263M(NKS->NKS_FECSER)', 0, 7, 0, Nil } ) //'Movimentos'
aAdd( aRotina, { STR0007, 'OGA263E(NKS->NKS_STATUS, NKS->NKS_FECSER)', 0, 8, 0, Nil } ) //'Estornar'

Return aRotina

/** {Protheus.doc} ModelDef
Função que retorna o modelo padrao para a rotina

@param: 	Nil
@return:	oModel - Modelo de dados
@author: 	Bruna Fagundes Rocio
@since: 	13/01/2015
@Uso: 		OGA263 - Movimentos Serviços do Contrato
*/
Static Function ModelDef()
Local oStruNKS := FWFormStruct( 1, "NKS" )
Local oModel   := MPFormModel():New( "OGA263" )

oModel:AddFields( 'NKSUNICO', Nil, oStruNKS )
oModel:SetDescription( STR0011 ) 
oModel:GetModel( 'NKSUNICO' ):SetDescription( STR0010 ) //"Dados Fechamento Serviços de Armazenagem"

Return oModel

/** {Protheus.doc} ViewDef
Função que retorna a view para o modelo padrao da rotina

@param: 	Nil
@return:	oView - View do modelo de dados
@author: 	Bruna Fagundes Rocio
@since: 	13/01/2015
@Uso: 		OGA263 - Movimentos Serviços do Contrato
*/
Static Function ViewDef()
Local oStruNKS := FWFormStruct( 2, 'NKS' )
Local oModel   := FWLoadModel( 'OGA263' )
Local oView    := FWFormView():New()

oView:SetModel( oModel )
oView:AddField( 'VIEW_NKS', oStruNKS, 'NKSUNICO' )
oView:CreateHorizontalBox( 'UM'  , 100 )
oView:SetOwnerView( 'VIEW_NKS', 'UM'   )

oView:SetCloseOnOk( {||.t.} )

Return oView


/** {Protheus.doc} OGA263Visual
Função que retorna o modelo padrao para a rotina

@param: 	Nil
@return:	oModel - Modelo de dados
@author: 	Bruna Fagundes Rocio
@since: 	13/01/2015
@Uso: 		OGA263 - Movimentos Serviços do Contrato
*/
Function OGA263Visual()

Local xRet 

xRet := FWExecView( '','OGA263', MODEL_OPERATION_VIEW )

Return xRet

/** {Protheus.doc} OGA263E
Função que exclui o calculo de serviços

@param: 	Nil
@return:	oModel - Modelo de dados
@author: 	Bruna Fagundes Rocio
@since: 	13/01/2015
@Uso: 		OGA263 - Movimentos Serviços do Contrato
*/

Function OGA263E(cStatus, cFecSer)
	Local lRetorno := .T.
	Local vServ    := {}
	Local nX       := 0
	
	If .Not. MsgYesNo(STR0009, STR0008) //"Tem certeza que deseja estornar o fechamento de cálculo de serviço selecionado?"###"Estorno de Fechamento de Cálculo de Serviço"
		Return( lRetorno )
	Else
		If cStatus = '1' // Gerado
			dbSelectArea('NKS')
			dbSetOrder(1)
			If dbSeek( xFilial('NKS') + cFecSer )
				
				If !Empty(NKS->NKS_CODROM)
					dbSelectArea('NJJ')
					dbSetOrder(1)
					If dbSeek( xFilial('NJJ') + NKS->NKS_CODROM )
						
						If NJJ->NJJ_STATUS = '3' //Confirmado
							Help(, , STR0012, , STR0014, 1, 0 )
							Return .f.
						ElseIf NJJ->NJJ_STATUS $ '0|1|2'
							OGA250CAN()			
						EndIf
					EndIf
				ElseIf !Empty(NKS->NKS_DOCNUM)
					dbSelectArea('SF2')
					dbSetOrder(1)
					If dbSeek( xFilial('SF2') + NKS->NKS_CLIENT + NKS->NKS_LOJA+ NKS->NKS_DOCNUM + NKS->NKS_DOCSER)
						Help(, , STR0012, , STR0015, 1, 0 )
						Return .f.
					Endif
				EndIf
				
				vServ := {}
				nX    := 0
											
				dbSelectArea('NKG')
				dbSetOrder(4)
				If dbSeek( xFilial('NKG') + NKS->NKS_FECSER )
					
					While !Eof() .And. NKG->NKG_FILIAL = xFilial('NKG') ;
								   .And. NKG->NKG_FECSER = NKS->NKS_FECSER
								   
						aAdd(vServ,RecNo())
		 				AGRDBSELSKIP('NKG')
					EndDo
		
					For nX := 1 to Len(vServ)
						dbGoTo(vServ[nX])
						If !Eof() .And. !Bof()
							RecLock('NKG',.f.)
							NKG->NKG_STATUS := '1' //Atualizado
		 					NKG->NKG_FECSER := ''
		 					NKG->(MsUnlock())
		 				Endif	
		 			Next nX
				Endif
				
				dbSelectArea('NKS')
				RecLock('NKS',.f.)
				NKS->NKS_STATUS := '2' //Cancelada
				NKS->(MsUnLock())
				
			EndIf
		ElseIf cStatus = '2' //Cancelado
			Help(, , STR0012, , STR0013, 1, 0 )	
			Return .f.	
		ElseIf cStatus = '3' //Vinculado
		
		
			dbSelectArea('NKS')
			dbSetOrder(1)
			If dbSeek( xFilial('NKS') + cFecSer )
			
				vServ := {}
				nX    := 0
											
				dbSelectArea('NKG')
				dbSetOrder(4)
				If dbSeek( xFilial('NKG') + NKS->NKS_FECSER )
					
					While !Eof() .And. NKG->NKG_FILIAL = xFilial('NKG') ;
								   .And. NKG->NKG_FECSER = NKS->NKS_FECSER
								   
						aAdd(vServ,RecNo())
		 				AGRDBSELSKIP('NKG')
					EndDo
		
					For nX := 1 to Len(vServ)
						dbGoTo(vServ[nX])
						If !Eof() .And. !Bof()
							RecLock('NKG',.f.)
							NKG->NKG_STATUS := '1' //Atualizado
		 					NKG->NKG_FECSER := ''
		 					NKG->(MsUnlock())
		 				Endif	
		 			Next nX
				Endif
				
				dbSelectArea('NKS')
				RecLock('NKS',.f.)
				NKS->NKS_STATUS := '2' //Cancelada
				NKS->(MsUnLock())			
			Endif
		Endif
	Endif	
		
Return lRetorno
