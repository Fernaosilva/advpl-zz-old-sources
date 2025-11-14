#INCLUDE "JURA106C.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "PARMTYPE.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} JURA106C
Follow-ups
Verificação de rotinas relacionadas a inclusão/ alteração / exclusão
de follow-ups automáticos ou de intervenção de usuário

@author Juliana Iwayama Velho
@since 14/10/09
@version 1.0
/*/

//-------------------------------------------------------------------
/*/{Protheus.doc} JA106GFLWP
Rotina para inclusão de follow-ups por intervenção do usuário ou automático

@param 	cAssJur  	Código do assunto jurídico
@param 	cCodFw  	Código do follow-up
@param 	dDtFw  		Data do follow-up
@param 	cTipoFw  	Tipo de follow-up
@param 	cFwPai  	Código do follow-up pai

@author Juliana Iwayama Velho
@since 10/10/09
@version 1.0

@obs NTAMASTER - Dados do Follow-ups
@obs NTEDETAIL - Responsáveis

/*/
//-------------------------------------------------------------------
Function JA106GFLWP(cAssJur, cCodFw, dDtFw , cTipoFw, cFwPai)
Local aArea      := GetArea()
Local aAreaNRT   := NRT->( GetArea() )
Local aAreaNVD   := NVD->( GetArea() )

NVD->( dbSetOrder( 1 ) )
NVD->( dbSeek( xFilial( 'NVD' ) + cTipoFw ) )

While !NVD->( EOF() ) .And. xFilial( 'NVD' ) + cTipoFw == NVD->NVD_FILIAL + NVD->NVD_CTIPOF
	
	NRT->( dbSetOrder( 1 ) )
	
	If NRT->( dbSeek( xFilial( 'NRT' ) + NVD->NVD_CTFPAD ) )
			
		If     NRT->NRT_TIPOGF == '1'
			
			J106GFWAUT(cAssJur, cCodFw, dDtFw, cTipoFw )
			
		ElseIf NRT->NRT_TIPOGF == '2'

			If  cTipoFw <> NRT->NRT_CTIPOF
				cTipoFw := NRT->NRT_CTIPOF		
			EndIf
			
			JA106GFWIU( cAssJur, cCodFw, dDtFw, cTipoFw, cFwPai )
			
		EndIf
		
	EndIf
	
	NVD->( dbSkip() )
	
End

RestArea( aAreaNRT )
RestArea( aAreaNVD )
RestArea( aArea )

Return nil

//-------------------------------------------------------------------
/*/{Protheus.doc} JA106ALTFP
Rotina para alteração de follow-ups filhos, quando o follow-up pai é
alterado

@param 	cCodFw      	Código do follow-up
@param 	nQtdeDias     	Diferença de dias entre a data original do follow-up e a nova data
@param 	lMaior       	.T./.F. A nova data é maior ou não que a original
@param 	lSemMsg  		.T./.F. Para a mensagem de confirmação só aparecer na primeira vez

@author Juliana Iwayama Velho
@since 07/10/09
@version 1.0

/*/
//-------------------------------------------------------------------
Function JA106ALTFP(cCodFw, nQtdeDias, lMaior, lSemMsg)
Local aArea      := GetArea()
Local aAreaNTA   := NTA->( GetArea() )
Local oStruct    := FWFormStruct( 1, "NTA" )
Local cMVBlqFer  := SuperGetMV('MV_JBLQFER',, '2')
Local oModelFw   := NIL 
Local lRet       := .T.
Local aDetail

//-----------------------------------------
//Monta o modelo do formulário
//-----------------------------------------
oModelFw:= MPFormModel():New( "JURA106C", /*Pre-Validacao*/, /*Pos-Validacao*/, /*Commit*/,/*Cancel*/)
oModelFw:AddFields( "NTAMASTER", NIL, oStruct, /*Pre-Validacao*/, /*Pos-Validacao*/ )

oModelFw:SetDescription( STR0001 ) // "Modelo de Dados de Follow-ups"
oModelFw:GetModel( "NTAMASTER" ):SetDescription( STR0002 ) // "Dados de Follow-ups"

//----------------------------------------
//Verifica se o follow-up alterada é pai de outro(s)
//----------------------------------------
NTA->( dbSetOrder( 3 ) ) 

If NTA->( dbSeek( xFilial( 'NTA' ) + cCodFw ) )
	
	If lSemMsg .Or. ApMsgYesNo(STR0003) //"Deseja alterar todos follow-ups vinculados?"
		
		While !NTA->( EOF() ) .And. xFilial( 'NTA' ) + cCodFw == NTA->NTA_FILIAL + NTA->NTA_CFLWPP
			
			lRet := .T.
			
			oModelFw:SetOperation( 4 )
			oModelFw:Activate()
			
			If lMaior
				
				dNvDtFw := NTA->NTA_DTFLWP + nQtdeDias
				
			Else
				
				dNvDtFw := NTA->NTA_DTFLWP - nQtdeDias
				
			EndIf
			
			If cMVBlqFer == '1'
				
				dNvDtFw := DataValida( dNvDtFw )
				
			EndIf
										
			If !oModelFw:SetValue("NTAMASTER","NTA_DTFLWP",dNvDtFw)
				lRet := .F.
				JurMsgErro( STR0004 ) //"Erro ao alterar data do follow-up"
				aAdd( aDetail, { "NTA_DTFLWP", dNvDtFw } )
				Exit
			Else
				oModelFw:SetValue("NTAMASTER",'NTA_DTALT' ,DATE())
				oModelFw:LoadValue("NTAMASTER",'NTA_USUALT',PadR( USRRETNAME(__CUSERID), TamSX3('NTA_USUALT')[1] ) )
			EndIf
			
			
			If lRet
				If ( lRet := oModelFw:VldData() )
					
					oModelFw:CommitData()
					
					If __lSX8
						ConfirmSX8()
					EndIf
					
				EndIf
				
			EndIf
			
			oModelFw:DeActivate()
			
			
			If lRet
				
				JA106ALTFP(NTA->NTA_COD, nQtdeDias, lMaior, .T.)
				
			EndIf
			
			NTA->( dbSkip() )
			
		End
		
	EndIf
	
EndIf

RestArea( aAreaNTA )
RestArea( aArea )

Return nil              

//-------------------------------------------------------------------
/*/{Protheus.doc} JA106EXCFP
Rotina para exclusão de follow-ups filhos, quando o follow-up pai é 
excluido

@param 	cCodFw      Código do follow-up  
@Return lRet	 	.T./.F. As informações são válidas ou não

@author Juliana Iwayama Velho
@since 07/10/09
@version 1.0

/*/
//-------------------------------------------------------------------
Function JA106EXCFP(cCodFw)
Local aArea    := GetArea()
Local aAreaNTE := NTE->( GetArea() )
Local aAreaNTA := NTA->( GetArea() )
Local lRet     := .T.   
//----------------------------------------
//Verifica se o follow-up excluído é pai de outro(s)
//----------------------------------------

NTA->( dbSetOrder( 3 ) )
NTA->( dbSeek( xFilial( 'NTA' ) + cCodFw ) )

While !NTA->( EOF() ) .And. xFilial( 'NTA' ) + cCodFw == NTA->NTA_FILIAL + NTA->NTA_CFLWPP    

	NTE->( dbSetOrder( 2 ) )
	NTE->( dbSeek( xFilial( 'NTE' ) + NTA->NTA_COD ) )
	
	While !NTE->( EOF() ) .AND. NTE->(NTE_FILIAL + NTE_CFLWP) == xFilial( 'NTE' ) + NTA->NTA_COD 
		
		Reclock( 'NTE', .F. )
		dbDelete()
		MsUnlock()
		
		lRet := DELETED()
		If !lRet
			JurMsgErro(STR0005) //"Erro ao excluir"
			Exit
		EndIf
		
		NTE->( dbSkip() )
	End

    NTA->( dbSeek( xFilial( 'NTA' )  + NTA->NTA_CFLWPP ) )        
 
	Reclock( 'NTA', .F. )
	dbDelete()
	MsUnlock()
	
	lRet := DELETED()
	If !lRet
		JurMsgErro(STR0005) //"Erro ao excluir"
		Exit
		
	Else		

		JA106EXCFP(NTA->NTA_COD)

	EndIf
	
	NTA->( dbSkip() )
					
End					

RestArea( aAreaNTE )
RestArea( aAreaNTA )
RestArea( aArea )

Return lRet
