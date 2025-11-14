#Include 'Protheus.ch'
#Include 'FWMVCDef.ch'
#Include 'TECA430.ch'

Function TECA430()

Local oBrw := FwMBrowse():New()

oBrw:SetAlias( 'TIV' )
oBrw:SetMenudef( "TECA430" )
oBrw:SetDescription( OEmToAnsi( STR0001 ) ) // Cadastro de Pontuação

oBrw:Activate()

Return

//------------------------------------------------------------------------------
/*/{Protheus.doc} Menudef
	Rotina para construção do menu
@sample 	Menudef() 
@since		06/09/2013       
@version 	P11.90

/*/
//------------------------------------------------------------------------------
Static Function Menudef()

Local aMenu := FWMVCMenu("TECA430")

Return aMenu

//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Definição do modelo de Dados

@author arthur.colado

@since 04/02/2014
@version 1.0
/*/
//-------------------------------------------------------------------

Static Function ModelDef()
Local oModel 
Local oStr1:= FWFormStruct(1,'TIV')

oModel := MPFormModel():New('TECA430',,,{|oModel|AT430GRV(oModel)})
oModel:SetDescription('TECA430')
oModel:addFields('FIELD1',,oStr1)
oModel:SetPrimaryKey({ 'TIV_FILIAL', 'TIV_CODIGO' })

Return oModel

//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
Definição do interface

@author arthur.colado

@since 04/02/2014
@version 1.0
/*/
//-------------------------------------------------------------------

Static Function ViewDef()
Local oView
Local oModel := ModelDef() 
Local oStr1:= FWFormStruct(2, 'TIV') 

oView := FWFormView():New()
oView:SetModel(oModel)
oView:AddField('FORM1' , oStr1,'FIELD1' ) 
oView:CreateHorizontalBox( 'BOXFORM1', 100)
oView:SetOwnerView('FORM1','BOXFORM1')

Return oView

//-------------------------------------------------------------------
/*/{Protheus.doc} AT430GRV
Grava e Realiza o processamento da pontuação para os Atendentes

@author arthur.colado
@since 04/02/2014
@version 1.0
/*/
//-------------------------------------------------------------------
Function AT430GRV(oModel)
Local lRet 	:= .T.

MsgRun(STR0002 ,STR0003  ,{ || lRet := At430Processa() })	//"Atribuindo Pontuação...." ,"Aguarde"

If lRet
	FwFormCommit(oModel)
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} At430Processa
Realiza o processamento da pontuação para os atendentes

@author arthur.colado
@since 04/02/2014
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function At430Processa()
Local lRet		:= .T.
Local aFunc	:= {}

aFunc := At430QryFunc(FwFldGet("TIV_ADMITI"))

If !Empty(aFunc)
	lRet := At430AplPonto(aFunc)
Else
	Help( ,, "At430Processa",, STR0004, 1, 0 )	//"Não há funcionario para aplicar pontuação"
	lRet := .F.	
EndIf

Return(lRet)

//-------------------------------------------------------------------
/*/{Protheus.doc} At430QryFunc
Realiza a consulta para os atendentes que receberão a pontuação

@author arthur.colado
@since 04/02/2014
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function At430QryFunc(dDtAdmit)
Local aRet			:= {} 
Local cAlias		:= GetNextAlias()
Local cData		:= "" 

Default dDtAdmit	:= ""

If !Empty(dDtAdmit)
	cData := dToS(dDtAdmit)
EndIf

BeginSQL alias cAlias		
		SELECT SRA.RA_FILIAL,
				SRA.RA_ADMISSA,
				SRA.RA_DEMISSA,
				SRA.RA_RESCRAI,
				SRA.RA_MAT,
				SRA.RA_NOME,
				SRA.RA_SITFOLH,
				AA1.AA1_CODTEC,
				AA1.AA1_FUNFIL
		FROM
			%Table:SRA% SRA
		INNER JOIN 
					%Table:AA1% AA1  
			       ON 
			       	AA1.AA1_FILIAL = %xfilial:AA1% 
			      	AND
			      		AA1.AA1_FUNFIL = SRA.RA_FILIAL
			      	AND 
			      		AA1.AA1_CDFUNC = SRA.RA_MAT
			      	AND 
			      		AA1.%NotDel%
				
		WHERE
				SRA.RA_FILIAL = %xfilial:SRA%
			AND
				SRA.RA_DEMISSA = %exp:SPACE(TamSX3("RA_DEMISSA")[1])%
			AND
				SRA.RA_RESCRAI = %exp:SPACE(TamSX3("RA_RESCRAI")[1])%
			AND
				SRA.RA_ADMISSA <= %Exp:cData%
			AND
				SRA.RA_SITFOLH <> 'D'
			AND 
				SRA.%NotDel%  	
EndSQL	

While (cAlias)->(!Eof())
	
		AAdd( aRet, { 	(cAlias)->AA1_CODTEC,;
							(cAlias)->RA_ADMISSA,;
							(cAlias)->RA_DEMISSA,;
							(cAlias)->RA_RESCRAI,;
							(cAlias)->RA_MAT,;
							(cAlias)->RA_NOME,;
							(cAlias)->RA_SITFOLH } )
		
		(cAlias)->(DbSkip())
		
	EndDo

(cAlias)->(DbCloseArea())


Return(aRet)

//-------------------------------------------------------------------
/*/{Protheus.doc} At430AplPonto
Inclui a pontuação para os atendentes na tabela TIT

@author arthur.colado
@since 04/02/2014
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function At430AplPonto(aFunc)
Local lRet		:= .T.
Local nX		:= 0	

Default aFunc	:= {}

If Len(aFunc) > 0

	For nX := 1 To Len(aFunc)
	
		Begin Transaction
			DbSelectArea("TIT")
			RecLock("TIT",.T.)
				REPLACE TIT_FILIAL 		With xFilial("TIT")
				REPLACE TIT_CODIGO 		With GETSX8NUM("TIT","TIT_CODIGO")
				REPLACE TIT_TIPO		With '2'								
				REPLACE TIT_CODTIQ		With FwFldGet("TIV_CODTIQ")
				REPLACE TIT_DATA 		With dDataBase
				REPLACE TIT_HORA	 	With Time()	
				REPLACE TIT_CODTIS		With FwFldGet("TIV_CODTIS")	
				REPLACE TIT_CODTEC		With aFunc[nX][1]				
				REPLACE TIT_CODRES 		With __cUserId
				REPLACE TIT_APLICA		With '2'								
				REPLACE TIT_DESCRI		With FwFldGet("TIV_DESCRI")
				REPLACE TIT_PONTOS		With FwFldGet("TIV_PONTOS")		
			MsUnlock()
			ConfirmSX8()
			
		End Transaction	
	
	Next nX
Else
	lRet := .F.	
EndIf

Return(lRet)