#INCLUDE "JURA106A.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "PARMTYPE.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} JURA106A
Follow-ups

@author Juliana Iwayama Velho
@since 10/08/09
@version 1.0
/*/

//-------------------------------------------------------------------
/*/{Protheus.doc} J106GFWAUT
Rotina para inclusão automática de follow-ups a partir do follow-up 
padrão

@param 	cAssJur  	Código do assunto jurídico
@param 	cCodFw  	Código do follow-up
@param 	dDtFw  		Data do follow-up
@param 	cTipoFw  	Tipo do follow-up

@author Juliana Iwayama Velho
@since 10/08/09
@version 1.0

@obs NTAMASTER - Dados do Follow-ups
@obs NTEDETAIL - Responsáveis

/*/
//-------------------------------------------------------------------
Function J106GFWAUT(cAssJur, cCodFw, dDtFw, cTipoFw)
Local aArea      := GetArea()
Local aAreaNRT   := NRT->( GetArea() )
Local aAreaNRR   := NRR->( GetArea() )
Local aAreaNVD   := NVD->( GetArea() )
Local oModelFw   := NIL
Local oStruct    := FWFormStruct( 1, "NTA" )
Local oStructNTE := FWFormStruct( 1, "NTE" )
Local cQuery     := ""
Local cQueryR    := ""
Local cAlias     := GetNextAlias()
Local cAliasR    := GetNextAlias()
Local nI         := 0
Local oAux       := NIL
Local cMVBlqFer  := SuperGetMV('MV_JBLQFER',, '2')
Local dNvDtFw    := ctod('') 
Local aDePara
Local aDetail
Local lRet       := .T.

oStructNTE:RemoveField( "NTE_CFLWP" )

//-----------------------------------------
//Monta o modelo do formulário
//-----------------------------------------
oModelFw:= MPFormModel():New( "JURA106A", /*Pre-Validacao*/, /*Pos-Validacao*/, /*Commit*/,/*Cancel*/)
oModelFw:AddFields( "NTAMASTER", NIL, oStruct, /*Pre-Validacao*/, /*Pos-Validacao*/ )
oModelFw:AddGrid( "NTEDETAIL", "NTAMASTER" /*cOwner*/, oStructNTE, /*bLinePre*/, /*bLinePost*/,/*bPre*/, /*bPost*/ )

oModelFw:SetDescription( STR0001 ) // "Modelo de Dados de Follow-ups"
oModelFw:GetModel( "NTAMASTER" ):SetDescription( STR0002 ) // "Dados de Follow-ups"
oModelFw:GetModel( "NTEDETAIL" ):SetUniqueLine( { "NTE_CPART" } )

oModelFw:SetRelation( "NTEDETAIL", { { "NTE_FILIAL", "XFILIAL('NTE')" }, { "NTE_CFLWP", "NTA_COD" } }, NTE->( IndexKey( 1 ) ) )
oModelFw:GetModel( "NTEDETAIL" ):SetDescription( STR0003 ) //"Responsaveis"
oModelFw:GetModel( "NTEDETAIL" ):SetUseOldGrid( .F. )

//----------------------------------------
//Verificação modelo padrão de follow-up para sugerir os campos no fw
//----------------------------------------

lRet := .T.

oModelFw:SetOperation( 3 )
oModelFw:Activate()

//----------------------------------------
//Verificação das configurações da data
//----------------------------------------
If NRT->NRT_DATAT == '2'
	dNvDtFw := dDtFw + NRT->NRT_QTDED
	
ElseIf NRT->NRT_DATAT == '1'
	dNvDtFw := dDtFw - NRT->NRT_QTDED
	
Else
	dNvDtFw := dDtFw
	
EndIf

//----------------------------------------
//Caso o parametro para bloqueio de final de semana e feriado esteja ativo
//----------------------------------------
If cMVBlqFer == '1'
	
	dNvDtFw := DataValida( dNvDtFw )
	
EndIf
              
//----------------------------------------
//Preenche o array com as informações a serem inseridas
//----------------------------------------
aDePara := {}
aAdd( aDePara, { "NTA_CAJURI", cAssJur         } )
aAdd( aDePara, { "NTA_CTIPO" , NRT->NRT_CTIPOF } )
aAdd( aDePara, { "NTA_DTORIG", dNvDtFw         } )
aAdd( aDePara, { "NTA_DTFLWP", dNvDtFw         } )
aAdd( aDePara, { "NTA_HORA"  , NRT->NRT_HORAF  } )
aAdd( aDePara, { "NTA_DURACA", NRT->NRT_DURACA } )
aAdd( aDePara, { "NTA_CPREPO", NRT->NRT_CPREPO } )
//aAdd( aDePara, { "NTA_CADVCR", NRT->NRT_CADVGC } )
aAdd( aDePara, { "NTA_CRESUL", NRT->NRT_CRESUL } )
aAdd( aDePara, { "NTA_CATO"  , NRT->NRT_CSUATO } )
aAdd( aDePara, { "NTA_CFASE" , NRT->NRT_CFASE  } )
aAdd( aDePara, { "NTA_DESC"  , NRT->NRT_DESC   } )
aAdd( aDePara, { "NTA_CFLWPP", cCodFw          } )

// alternativa para preencher o campo de assunto jurídico, estando ele desabilitado para edição
nPosCAJURI := aScan( oModelFw:AMODELSTRUCT[1][3]:OFORMMODELSTRUCT:AFIELDS , { |aX| aX[3] == "NTA_CAJURI" } )
bBkpBl := oModelFw:AMODELSTRUCT[1][3]:OFORMMODELSTRUCT:AFIELDS[nPosCAJURI][8]
oModelFw:AMODELSTRUCT[1][3]:OFORMMODELSTRUCT:AFIELDS[nPosCAJURI][8] := NIL
oModelFw:SetValue("NTAMASTER",aDePara[1][1],aDePara[1][2])
oModelFw:AMODELSTRUCT[1][3]:OFORMMODELSTRUCT:AFIELDS[nPosCAJURI][8] := bBkpBl

For nI := 2 To Len( aDePara )
	If !oModelFw:SetValue("NTAMASTER",aDePara[nI][1],aDePara[nI][2])
		lRet := .F.
		JurMsgErro( STR0004 + aDePara[nI][1] + STR0005 + AllToChar( aDePara[nI][2] ) ) // "Erro ao incluir follow-up: Campo = " " Conteúdo = "
		Exit
	EndIf
Next

//----------------------------------------------------------------     
//Atualiza as variáveis para utilizar na inclusão do próximo nível
//----------------------------------------------------------------
cTipoFw := NRT->NRT_CTIPOF
cCodFw  := oModelFw:GetValue("NTAMASTER","NTA_COD")  

//----------------------------------------
//Verifica se há configuração no modelo para múltiplos responsáveis
//----------------------------------------
If lRet

	cQueryR := ChangeQuery ( JURA106NRR(NRT->NRT_COD) )
	
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQueryR),cAliasR,.T.,.F.)
	
	(cAliasR)->( dbSelectArea( cAliasR ) )
	(cAliasR)->( dbGoTop() )
	
	nCt := 0
	
	oAux := oModelFw:GetModel( "NTEDETAIL" )
	aDetail := {}
	
	While !(cAliasR)->( EOF() )
		
		nCt++
		
		If nCt > 1
			If oAux:AddLine() <> nCt
				lRet := .F.
				JurMsgErro( STR0006 ) // "Erro ao incluir follow-up: Linha da Grid"
				Exit
			EndIf
			
		EndIf
		
		If !(lRet := oAux:SetValue("NTE_CPART", (cAliasR)->NRR_CPART) )
			JurMsgErro( STR0004 + "NTE_CPART" + STR0005 + AllToChar( (cAliasR)->NRR_CPART ) )
			aAdd( aDetail, { "NTE_CPART", (cAliasR)->NRR_CPART } )
			Exit
		EndIf    
		
		If lRet
			If !(lRet := oAux:LoadValue("NTE_SIGLA", Alltrim((cAliasR)->NRR_SIGLA) ) )
				JurMsgErro( STR0004 + "NTE_SIGLA" + STR0005 + AllToChar( (cAliasR)->NRR_SIGLA ) )
				aAdd( aDetail, { "NTE_SIGLA", (cAliasR)->NRR_SIGLA } )
				Exit
			EndIf		
		EndIf
		
		(cAliasR)->( dbSkip() )
	End
	
	If	 lRet
		If ( lRet := oModelFw:VldData() )
			
			oModelFw:CommitData()
			
			If __lSX8
				ConfirmSX8()
			EndIf
			
		EndIf
	EndIf
	
	(cAliasR)->(dbCloseArea())
	
EndIf

If !lRet
	aErro := oModelFw:GetErrorMessage()
	JurShowErro( aErro, aDePara ) 	
EndIf

oModelFw:DeActivate()

//-----------------------------------------                      
//Rotina para verificar o próximo nível
//-----------------------------------------
NVD->( dbSetOrder( 1 ) )
NVD->( dbSeek( xFilial( 'NVD' ) + cTipoFw ) )

While !NVD->( EOF() ) .And. xFilial( 'NVD' ) + cTipoFw == NVD->NVD_FILIAL + NVD->NVD_CTIPOF
	
	NRT->( dbSetOrder( 2 ) )
	
	If     NRT->( dbSeek( xFilial( 'NRT' ) + NVD->NVD_CTFPAD + '1') )
	
		J106GFWAUT(cAssJur, cCodFw, dNvDtFw, NRT->NRT_CTIPOF)  
		
    ElseIf NRT->( dbSeek( xFilial( 'NRT' ) + NVD->NVD_CTFPAD + '2') )
    
	    JA106GFWIU(cAssJur, cCodFw, dNvDtFw , NRT->NRT_CTIPOF, cCodFw )		
		
	EndIf					
	
	NVD->( dbSkip() )
					
End					

RestArea( aAreaNRT )
RestArea( aAreaNRR )
RestArea( aAreaNVD )
RestArea( aArea )

Return nil
