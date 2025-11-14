#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'FWMVCDEF.CH'
#INCLUDE "TBICONN.CH"
#INCLUDE 'GTPA221.CH'

//+--------------------------------------------------------------------------
/*/{Protheus.doc} 
Description
Define o Modelo de dados
@owner lucas.brustolin
@author lucas.brustolin
@since 26/09/2014
@param Params
@return Returns
@sample Samples
@project Projects
@menu Menu
@version Version
@obs Obs
@history History
/*/
//+--------------------------------------------------------------------------
Static Function ModelDef()

Local oModel   
Local oStrCabec := FWFormStruct(1,'GIB')
Local oStrGrid  := FWFormStruct(1,'GIB')

Local bLinePost	:= {|| GTPA221LOK() } //-- Bloco de Validacao LinhaOK	
Local bCommit 	:= {|| GTPA221GRV() } //-- Bloco de Gravacao GIB / GIC


oStrCabec:SetProperty('GIB_AGENCI', MODEL_FIELD_OBRIGAT, .T.)
oStrCabec:SetProperty('GIB_MOTCOB', MODEL_FIELD_OBRIGAT, .T.)
oStrCabec:SetProperty('GIB_LINHA', MODEL_FIELD_OBRIGAT, .T.)

oStrGrid:SetProperty( 'GIB_NUMINI'	, MODEL_FIELD_VALID, { || GA221VldNum() } )	
oStrGrid:SetProperty( 'GIB_NUMFIM'	, MODEL_FIELD_VALID, { || GA221VldNum() } )	

	
oModel := MPFormModel():New('GTPA221A',/*BPRE*/,/*bPosValid*/,bCommit )
					 
oModel:AddFields('GIBMASTER',/*cOwner*/, oStrCabec)
oModel:AddGrid( 'GIBDETAIL', 'GIBMASTER', oStrGrid,/*bLinePre*/,bLinePost )

oModel:SetRelation( 'GIBDETAIL', {{ 'GIB_FILIAL', 'xFilial( "GIB" )'}, { 'GIB_LOTE', 'GIB_LOTE' }},GIB->( IndexKey(1) ))

oModel:SetDescription(STR0001)	// "Prestação de Contas Cobrador"

oModel:GetModel('GIBDETAIL'):SetNoDeleteLine( .T. )

oModel:GetModel('GIBDETAIL'):SetOnlyQuery(.T.)

oModel:SetPrimaryKey({"GIB_FILIAL","GIB_LOTE"})

Return oModel


//+--------------------------------------------------------------------------
/*/{Protheus.doc} 
Description

@owner lucas.brustolin
@author lucas.brustolin
@since 26/09/2014
@param Params
@return Returns
@sample Samples
@project Projects
@menu Menu
@version Version
@obs Obs
@history History
/*/
//+--------------------------------------------------------------------------
Static Function ViewDef()

Local oModel   := FWLoadModel( 'GTPA221A' )  
Local oView    := FWFormView():New()
Local oStrCabec:= FWFormStruct(2, 'GIB', {|cCampo| ( AllTrim(cCampo) $ "GIB_LOTE+GIB_AGENCI+GIB_DESCRI+GIB_DATA+GIB_LINHA+"+;
																	"GIB_NLINHA+GIB_SENTID+GIB_HORAR+GIB_MOTCOB+GIB_TPLOTE+GIB_DTVIAG") } )

Local oStrGrid := FWFormStruct(2, 'GIB', {|cCampo| ( AllTrim(cCampo) $ "GIB_SERIE+GIB_NUMINI+GIB_NUMFIM+GIB_BILTOT") } )

oView:SetModel(oModel)

oView:AddField('VIEW_CABEC', oStrCabec,'GIBMASTER')
oView:AddGrid('VIEW_GRID' , oStrGrid,'GIBDETAIL')

oView:CreateHorizontalBox('SUPERIOR', 30)
oView:CreateHorizontalBox('INFERIOR', 70)

oView:SetOwnerView('VIEW_CABEC','SUPERIOR')
oView:SetOwnerView('VIEW_GRID','INFERIOR')

Return oView

//+--------------------------------------------------------------------------
/*/{Protheus.doc} 
GA221VldNum()
Description
Verifica se o bilhete esta disponivel.
@owner lucas.brustolin
@author lucas.brustolin
@since 26/09/2014
@param  cAgencia  Código da Agencia
	    cSerie    Série do bilhete
    	cBilhete   Número bilhete para validação
@return lTem = 	Retorna o resultado da Validação do número inicial informado
@sample RetBilheAg(cAgencia,cSerie,cBilhete)
@project Projects
@menu Menu
@version P12
@obs Obs
@history History
/*/
//+--------------------------------------------------------------------------
Function GA221VldNum()

Local oModel     	:= FWModelActive()
Local nOpcx		:= oModel:GetOperation()
Local oField		:= oModel:GetModel('GIBMASTER')
Local oGrid		:= oModel:GetModel('GIBDETAIL')

//-- Recupera Dados do Formulario.
Local cCodTer		:= oField:GetValue("GIB_MOTCOB")
Local cSerie 		:= oGrid:GetValue("GIB_SERIE")
Local nNumIni 	:= oGrid:GetValue("GIB_NUMINI")
Local nNumFim 	:= oGrid:GetValue("GIB_NUMFIM")

Local cCampo 		:= ""
Local nBilTot		:= 0
Local lRet 		:= .T.


cCampo 	:= ReadVar()

If Alltrim(cCampo) == "M->GIB_NUMINI"
		
	If !Empty(nNumIni)
		oGrid:LoadValue("GIB_NUMINI", StrZero(Val(nNumIni),TamSx3("GIB_NUMINI")[1]) )
		nNumIni 	:= oGrid:GetValue("GIB_NUMINI")
		
		If !BilheteDisp(FwFldGet("GIB_AGENCI"),cSerie,nNumIni,cCodTer)
			Help(,,"Help", "GTPA221", STR0025 , 1,0  )		//#"Não existe faixas de bilhetes para o valor informado!"
			oGrid:SetValue("GIB_BILTOT",0)
			lRet := .F.	
		Else
			If nNumFim >= nNumIni //aCols[n][nPosFim] >= M->GIB_NUMINI
				nBilTot := Val(nNumFim) - Val(nNumIni)  + 1
				oGrid:SetValue("GIB_BILTOT", nBilTot )
			Else
				oGrid:SetValue("GIB_BILTOT",0) 
			EndIf	
		EndIf
	Else
		oGrid:SetValue("GIB_BILTOT",0)
	EndIf
	
ElseIf Alltrim(cCampo) == "M->GIB_NUMFIM"
		
	If !Empty(nNumFim)
		oGrid:LoadValue("GIB_NUMFIM", StrZero(Val(nNumFim),TamSx3("GIB_NUMFIM")[1]))
		nNumFim 	:= oGrid:GetValue("GIB_NUMFIM")
				
		If nNumIni > nNumFim
			Help(,,"Help", "GTPA221", STR0026 , 1,0  )		//#"Número Final não pode ser menor que o Número Inicial."
			oGrid:SetValue("GIB_BILTOT",0) 	
			lRet := .F.	
		EndIf
		
		If lRet .And. !BilheteDisp(FwFldGet("GIB_AGENCI"),cSerie,nNumFim,cCodTer)
			Help(,,"Help", "GTPA221", STR0025 , 1,0  )		//#"Não existe faixas de bilhetes para o valor informado!"
			oGrid:SetValue("GIB_BILTOT",0) 	
			lRet := .F.	
		EndIf
		
		If lRet .And. !Empty(nNumIni) .AND. nNumFim >= nNumIni
			nBilTot := Val(nNumFim) - Val(nNumIni)  + 1
			oGrid:SetValue("GIB_BILTOT", nBilTot )
		Else
			oGrid:SetValue("GIB_BILTOT",0)   
		EndIf
		
	Else
		oGrid:SetValue("GIB_BILTOT",0) 
	EndIf
	
EndIf

Return ( lRet )

//+--------------------------------------------------------------------------
/*/{Protheus.doc} 
Description

@owner lucas.brustolin
@author lucas.brustolin
@since 29/09/2014
@param Params
@return Returns
@sample Samples
@project Projects
@menu Menu
@version Version
@obs Obs
@history History
/*/
//+--------------------------------------------------------------------------
Static Function BilheteDisp(cAgencia,cSerie,cBilhete,cCodTer)

Local cAliasGII := ""
Local cAliasGIB := ""
Local lSadoBilh := .F. //-- Se Bilhete consta na tab Saldo Agencia
Local lBilhCad  := .F. //-- Se Bilhete foi cadastrado Prest. Conta Terceiro
Local lDisp     := .F. //-- Se Bilhete está disponivel para uso.


// --------------------------------------------------------------------------------+
// Query para verificar se o bilhete informado consta disponivel na Agencia e em   |
// poder de terceiro Motorista/Cobrador.                                           | 
// --------------------------------------------------------------------------------+
cAliasGII := GetNextAlias()

BeginSql Alias cAliasGII
	
	SELECT 	GII_FILIAL
	FROM 	%Table:GII%
	WHERE 	GII_FILIAL = %xFilial:GII%
	AND GII_AGENCI = %Exp:cAgencia%
	AND GII_SERIE  = %Exp:cSerie%
	AND GII_CODTER = %Exp:cCodTer%
	AND %Exp:cBilhete% BETWEEN GII_NUMINI AND GII_NUMFIM
	AND %NotDel%
EndSql

DbSelectArea(cAliasGII)
(cAliasGII)->(DbGoTop())

If !(cAliasGII)->(EOF())
	lSadoBilh := .T.
Endif


// ----------------------------------------------------------------------------+
// Query para verificar se houve prestação de conta para o bilhete informado.  |
// Obs. (Prestação de Conta de Terceiro (Bilhete via Motorista ou Cobrador     |
// ----------------------------------------------------------------------------+
cAliasGIB := GetNextAlias()

BeginSql Alias cAliasGIB
	SELECT *
	FROM %Table:GIB% GIB
	WHERE	GIB_FILIAL = %xFilial:GIB%
	AND GIB_AGENCI = %Exp:cAgencia%
	AND GIB_SERIE  = %Exp:cSerie%
	AND GIB_MOTCOB = %Exp:cCodTer%
	AND %Exp:cBilhete% BETWEEN GIB_NUMINI AND GIB_NUMFIM
	AND %NotDel%
EndSql

DbSelectArea(cAliasGIB)
(cAliasGIB)->(DbGoTop())

If !(cAliasGIB)->(EOF())
	lBilhCad := .T.
Endif

// ------------------------------------------------------------------+
// Bilhete disponivel = Deve Constar na Agencia e Ñ estar cadastrado.|
// ------------------------------------------------------------------+
If lSadoBilh .And. !lBilhCad
	lDisp := .T.
EndIf

Return ( lDisp )


//-------------------------------------------------------------------
/*/{Protheus.doc} GA221VldLt()
Validação de linha na inclusão de lote

@sample GA221VldLt()

@return lRet  Retorna o resultado da validação da Linha

@author Thiago Henrique dos Santos - Consultir
@since 01/04/2014
@version P12
/*/
//-------------------------------------------------------------------
Function GTPA221LOK()

Local oModel     	:= FWModelActive()
Local nOpcx		:= oModel:GetOperation()
Local oGrid		:= oModel:GetModel('GIBDETAIL')

Local cSerie 		:= oGrid:GetValue("GIB_SERIE")
Local nNumIni 	:= oGrid:GetValue("GIB_NUMINI")
Local nNumFim 	:= oGrid:GetValue("GIB_NUMFIM")

Local nLinAtu		:= 1
Local nX 			:= 0
Local lRet 		:= .T.



//Query para verificar se a numeração de bilhetes informada e a série, estão em poder do Terceiro (Motorista ou Cobrador) informado
cAliasGIH := GetNextAlias()

BeginSql  Alias cAliasGIH
	SELECT GIH_NUMTRA, GIH_DATA, GIH_TPMOV, GIH_AGENCI, GIH_CODTER, GIH_SERIE, GIH_NUMINI, GIH_NUMFIM
	FROM   %Table:GIH% GIH
	WHERE
	GIH.GIH_FILIAL   = %xFilial:GIH% AND
	GIH.GIH_AGENCI   = %Exp:FwFldGet("GIB_AGENCI")% AND
	GIH.GIH_CODTER   = %Exp:FwFldGet("GIB_MOTCOB")% AND
	GIH.GIH_NUMINI  <= %Exp:nNumIni% AND
	GIH.GIH_NUMFIM  >= %Exp:nNumFim% AND
	GIH.GIH_SERIE    = %Exp:cSerie%  AND
	GIH.%NotDel%
EndSql

DbSelectArea(cAliasGIH)
(cAliasGIH)->(DbGoTop())

If ((cAliasGIH)->(EOF())) .AND. lRet == .T.
	lRet := .F.
	Help(,,"Help", "GTPA221", STR0027  , 1,0  ) //"A numeração e série de bilhetes informada não estão em poder do Terceiro (Motorista ou Cobrador) informado."
EndIf

cAliasGID := GetNextAlias()

BeginSql  Alias cAliasGID
	SELECT GID_LINHA,GID_HORCAB
	FROM   %Table:GID% GID
	WHERE
	GID.GID_FILIAL   = %xFilial:GID% AND
	GID.GID_LINHA    = %Exp:FwFldGet("GIB_LINHA")% AND
	GID.GID_HORCAB   = %Exp:FwFldGet("GIB_HORAR")% AND
	GID.%NotDel%
EndSql

DbSelectArea(cAliasGID)
(cAliasGID)->(DbGoTop())

If ((cAliasGID)->(EOF())) .AND. lRet == .T.
	lRet := .F.
	Help(,,"Help", "GTPA221", STR0028 , 1,0  )//"Não existe no cadastro de Horários/Serviços o horário informado para a Prestação de Contas"
EndIf


If Empty(cSerie)
	Help(,,"Help", "GTPA221", STR0009 , 1,0  )//#"A Série deve ser preenchida."
	lRet := .F.
ElseIf Empty(nNumIni)
	Help(,,"Help", "GTPA221", STR0011 , 1,0  )//#"A numeração inicial deve ser preenchida."
	lRet := .F.
ElseIf Empty(nNumFim)
	Help(,,"Help", "GTPA221", STR0013 , 1,0  )//"A numeração final deve ser preenchida."
	lRet := .F.
ElseIf nNumIni > nNumFim
	Help(,,"Help", "GTPA221", STR0015 , 1,0  )//"A numeração inicial não pode ser maior que a numeração final."
	lRet := .F.
	//verificando se há sobreposicao de numeração
Else
	nLinAtu := oGrid:nLine
	For nX := 1 To oGrid:Length()
		oGrid:GoLine( nX )
		If nX <> nLinAtu .AND.  !oGrid:IsDeleted(nX) .AND. oGrid:GetValue('GIB_SERIE') == oGrid:GetValue('GIB_SERIE',nLinAtu) 
		
			If oGrid:GetValue('GIB_NUMINI', nLinAtu) >= oGrid:GetValue('GIB_NUMINI') .AND. ;
			   oGrid:GetValue('GIB_NUMINI', nLinAtu) <= oGrid:GetValue('GIB_NUMFIM') .OR. ;			
				oGrid:GetValue('GIB_NUMFIM', nLinAtu) >= oGrid:GetValue('GIB_NUMINI') .AND. ;
				oGrid:GetValue('GIB_NUMFIM', nLinAtu) <= oGrid:GetValue('GIB_NUMFIM')
				
				Help(,,"Help", "GTPA221", STR0016 , 1,0  )	//"Não pode ocorrer sobreposição dos intervalos de numerações de bilhetes ."
				lRet := .F.
			EndIf		
			
			
			If	lRet .And.	oGrid:GetValue('GIB_NUMINI', nLinAtu) <= oGrid:GetValue('GIB_NUMINI') .And. ;
							oGrid:GetValue('GIB_NUMFIM', nLinAtu) >= oGrid:GetValue('GIB_NUMFIM')
			
				Help(,,"Help", "GTPA221", STR0016 , 1,0  )	//"Não pode ocorrer sobreposição dos intervalos de numerações de bilhetes ."
				lRet := .F.	
			EndIf 
		EndIf
	Next nX
Endif

Return lRet

//+--------------------------------------------------------------------------
/*/{Protheus.doc} 
Description

@owner lucas.brustolin
@author lucas.brustolin
@since 29/09/2014
@param Params
@return Returns
@sample Samples
@project Projects
@menu Menu
@version Version
@obs Obs
@history History
/*/
//+--------------------------------------------------------------------------
Function GTPA221GRV()

Local oModel     	:= FWModelActive()
Local nOpcx		:= oModel:GetOperation()
Local oCabec		:= oModel:GetModel("GIBMASTER") //-- Cabecalho
Local oGrid		:= oModel:GetModel("GIBDETAIL") //-- Itens

Local cAliasGIH	:= ""
Local cDoc			:= ""
Local cItem 		:= StrZero(0,TamSx3("GIC_ITEM")[1])
Local cNumFim		:= ""
Local cNumMov		:= ""
Local cNumTra		:= ""
Local nTotBil		:= 0
Local nX			:= 0
Local lRet 		:= .T.

If nOpcx == MODEL_OPERATION_INSERT 

Begin Transaction	

	// -----------------------------------------------------+
	// Grava os bilhetes conforme qtd definida no intervalo |
	// -----------------------------------------------------+

	For nX := 1 To oGrid:Length()
		oGrid:GoLine( nX )
		If !oGrid:IsDeleted(nX)
			cDoc := oGrid:GetValue('GIB_NUMINI')
			nTotBil += oGrid:GetValue('GIB_BILTOT')
		
			While cDoc <= oGrid:GetValue('GIB_NUMFIM')
				RecLock("GIC",.T.)
				GIC->GIC_FILIAL := xFilial("GIC")
				GIC->GIC_LOTE   := FwFldGet('GIB_LOTE')
				GIC->GIC_SERIE  := oGrid:GetValue('GIB_SERIE')
				GIC->GIC_BILHET := cDoc
				GIC->GIC_ITEM   := cItem
				GIC->GIC_SENTID := FwFldGet('GIB_SENTID')
				GIC->GIC_LINHA  := FwFldGet('GIB_LINHA')
				GIC->GIC_DTVIAG := FwFldGet('GIB_DTVIAG')
				GIC->GIC_HORA   := FwFldGet('GIB_HORAR')
				GIC->(MsUnlock())
				
				cDoc := SOMA1(cDoc)
				cItem := SOMA1(cItem)
			Enddo
		Endif
	Next nX

	// -------------------------------+
	// GRAVA DEMAIS INF. DO CABEÇALHO |
	// -------------------------------+			
	oCabec:SetValue('GIB_FILIAL', xFilial("GIB") )
	oCabec:SetValue('GIB_BILTOT', nTotBil )

	oCabec:SetValue('GIB_SERIE',  oGrid:GetValue('GIB_SERIE') )
	oCabec:SetValue('GIB_NUMINI', oGrid:GetValue('GIB_NUMINI') )
	oCabec:SetValue('GIB_NUMFIM', oGrid:GetValue('GIB_NUMFIM') )
		
	
	// ------------------------------------------------------------------------------------+
	// Retirada da faixa de bilhetes da Agência na Tabela de Saldo de Bilhetes por Agência | 
	// inclui novo saldo caso não seja fechado total                                       |
	// ------------------------------------------------------------------------------------+
	If GII->(DbSeek( xFilial("GII") + FwFldGet('GIB_AGENCI') + FwFldGet('GIB_SERIE') + oGrid:GetValue('GIB_NUMINI') ))
		RecLock("GII",.F.)
		GII->(DbDelete())
		GII->(MsUnlock())

		If oGrid:GetValue('GIB_NUMFIM') <> GII->GII_NUMFIM
			cNumFim := GII->GII_NUMFIM			
			cNumMov := GETSXENUM("GII","GII_NUMMOV")
	
			RecLock("GII",.T.)
			GII_AGENCI := FwFldGet('GIB_AGENCI')
			GII_SERIE  := FwFldGet('GIB_SERIE')
			GII_DATA   := dDATABASE
			GII_NUMINI := CVALTOCHAR(STRZERO(VAL(FwFldGet('GIB_NUMFIM')) + 1,6))
			GII_NUMFIM := cNumFim
			GII_NUMMOV := cNumMov
			GII_CODTER := FwFldGet('GIB_MOTCOB')
			GII->(MsUnlock())
  
			CONFIRMSX8()//Confirma a utilização do número retornado da getsxenum
		EndIf
	EndIf
   	
	cAliasGIH := GetNextAlias()
	
	If Select(cAliasGIH) <> 0
		DBSelectArea(cAliasGIH)
		DBCloseArea()
	EndIf
   	
	BeginSql  Alias cAliasGIH
		SELECT  GIH_NUMFIM, R_E_C_N_O_
		FROM   %Table:GIH% GIH
		WHERE
		GIH_FILIAL  =  %xFilial:GIH% AND
		GIH_AGENCI  =  %Exp:FwFldGet('GIB_AGENCI')% AND
		GIH_CODTER  =  %Exp:FwFldGet('GIB_MOTCOB')% AND
		GIH_SERIE   =  %Exp:FwFldGet('GIB_SERIE')% AND
		GIH_NUMINI  =  %Exp:FwFldGet('GIB_NUMINI')% AND
		GIH.%NotDel%
	EndSql
				
	DbSelectArea(cAliasGIH)
	(cAliasGIH)->(DbGoTop())
   		
	If (cAliasGIH)->(!Eof())   	
		GIH->(DbGoTo((cAliasGIH)->R_E_C_N_O_))
   	 		
		RecLock("GIH",.F.)
		GIH->(DbDelete())
		GIH->(MsUnlock())
		
		// ------------------------------------------------------------------------------+
		// Retirada da faixa de bilhetes da Tabela GIH – Bilhetes em poder de Terceiros  |   	
		// ------------------------------------------------------------------------------+
		If oGrid:GetValue('GIB_NUMFIM') <> (cAliasGIH)->GIH_NUMFIM	
			cNumFim := (cAliasGIH)->GIH_NUMFIM			
						
			cNumTra := GETSXENUM("GIH","GIH_NUMTRA")
		
			RecLock("GIH",.T.)
			GIH_NUMTRA := cNumTra
			GIH_DATA   := dDATABASE
			GIH_TPMOV  := '1'
			GIH_AGENCI := FwFldGet('GIB_AGENCI')
			GIH_CODTER := FwFldGet('GIB_MOTCOB')
			GIH_TPDOC  := '01'
			GIH_SERIE  := FwFldGet('GIB_SERIE')
			GIH_NUMINI := CVALTOCHAR(STRZERO(VAL(FwFldGet('GIB_NUMFIM')) + 1,6))
			GIH_NUMFIM := cNumFim
			GIH_TOTAL  := oGrid:GetValue('GIB_BILTOT')
			GIH->(MsUnlock())
	  
			CONFIRMSX8()//Confirma a utilização do número retornado da getsxenum
		EndIf
	EndIf

	FWModelActive(oModel)
	lRet := FWFormCommit(oModel)

End Transaction
		
EndIf
	


Return(lRet)