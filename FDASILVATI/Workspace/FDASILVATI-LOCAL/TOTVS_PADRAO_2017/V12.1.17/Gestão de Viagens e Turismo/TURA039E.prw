#INCLUDE "TURA039E.CH"
#INCLUDE "TOTVS.CH"
#INCLUDE "FWMVCDEF.CH"


/*/{Protheus.doc} Tur39DelAss
Função para estorno da associação
@type function
@author Anderson Toledo
@since 10/08/2016
@version 1.0
/*/
Function Tur39DelAss( aFilter )
	Local aCondFilter	:= {}
	Local lRet			:= .T.
	Local nX			:= 0
	Local oModel 		:= FwLoadModel( 'TURA039MDL' )
	
	If len(aFilter) > 0
		oModel:GetModel( 'G6I_ITENS' ):SetLoadFilter( { { 'G6I_ITEM', T39Arr2Str( aFilter ), MVC_LOADFILTER_IS_CONTAINED } } )
	EndIf
	
	oModel:SetOperation( MODEL_OPERATION_UPDATE  )
	oModel:SetVldActivate( {|| .T. } )
	oModel:SetCommit( {|oModel|  FwFormCommit( oModel ) } )
	oModel:GetModel('G6J_MASTER'):SetOnlyQuery(.T.)
	oModel:GetModel('G6I_ITENS'):SetOnlyQuery(.T.)
	oModel:Activate()
	
	T39OpenMdl( oModel, 'G3R_ITENS', .T. )
	
	If oModel:GetModel( 'G6I_ITENS' ):Length() == len( aFilter )
		For nX := 1 to oModel:GetModel( 'G6I_ITENS' ):Length()
			oModel:GetModel( 'G6I_ITENS' ):GoLine( nX )
			
			If !Tur39EsAss( oModel, .F. )
				lRet := .F.
				Exit				
			EndIf
			
		Next
	Else
		lRet := .F.
	EndIf
	
	//Retira o valor dos campos utilizados no Relation, impedindo que o model reatribua os valores na G3R
	oModel:LoadValue( 'G6J_MASTER', 'G6J_FILIAL', '' )
	oModel:LoadValue( 'G6J_MASTER', 'G6J_CONCIL', '' )
	
	If lRet
		lRet := oModel:VldData()
		If lRet
			oModel:CommitData()
		EndIf
	EndIf
	
Return lRet



/*/{Protheus.doc} Tur39EsAss
Função para controle do estorno do item da fatura e documento de reserva da associação
@type function
@author anderson.toledo
@since 10/08/2016
/*/
Function Tur39EsAss( oModel, lLoad )
	Local lRet		:= .T.
	
	DEFAULT oModel 	:= FwModelActive()
	
	lRet := Tur39EsG3R( oModel, lLoad )
	
	If lRet 
		lRet := Tur39EsG6I( oModel )
	EndIf
	
Return lRet


/*/{Protheus.doc} Tur39EsG3R
Função para estorno do documento de reserva da associação
@type function
@author Anderson Toledo
@since 10/08/2016
@version 1.0
/*/
Static Function Tur39EsG3R( oModel, lLoad )
	Local cSts		:= ""
	Local lRet		:= .T.
	Local nX		:= 0
	Local oMdlG3R	:= oModel:GetModel( 'G3R_ITENS' )
	
	DEFAULT lLoad  := .T.
	
	For nX := 1 to oModel:GetModel( 'G3R_ITENS' ):Length()
		oMdlG3R:GoLine( nX )
		
		If !lRet
			Exit
		EndIf			
		
		If oMdlG3R:IsDeleted()
			Loop
		EndIf
		
		//Se acerto automático, exclui item do RV 
		If oMdlG3R:GetValue( 'G3R_ACERTO' ) == '1' .And.; 
				oMdlG3R:GetValue( 'G3R_ACRAUT' ) == '1' 
			If lLoad
				lRet := Tur39ExG3R( oModel )
			Else
				lRet := lRet .And. oMdlG3R:DeleteLine()
			EndIf		
					
		Else
			If lLoad
				cSts := "UPDATE " + RetSqlName( 'G3R' )
				cSts += 	" SET G3R_CONCIL = '',"
				cSts += 		" G3R_FILCON = '',"
				cSts += 		" G3R_FATURA = '',"
				cSts += 		" G3R_DIVERG = '3'"   // 3 - Não Associado 
				cSts += 	" WHERE G3R_FILIAL = '"+oMdlG3R:GetValue( 'G3R_FILIAL' ) + "'" 
				cSts += 		" AND G3R_NUMID = '"+oMdlG3R:GetValue( 'G3R_NUMID' ) + "'"
				cSts += 		" AND G3R_IDITEM = '"+oMdlG3R:GetValue( 'G3R_IDITEM' ) + "'"
				cSts += 		" AND G3R_NUMSEQ = '"+oMdlG3R:GetValue( 'G3R_NUMSEQ' ) + "'"
				cSts += 	IIF( TCSrvType() == "AS/400", "AND @DELETED@ = ' '", "AND D_E_L_E_T_ = ' '" )
			
				If TCSQLExec( cSts ) < 0
					Help(,,'TUR39ESG3R',,STR0001 + TCSQLError(),1,0) //"Erro ao estornar associação DR: "
					lRet := .F.
					Exit
				EndIf			
			
			Else
				lRet := lRet .And. oMdlG3R:LoadValue( 'G3R_CONCIL', '' )
				lRet := lRet .And. oMdlG3R:LoadValue( 'G3R_FILCON', '' )
				lRet := lRet .And. oMdlG3R:LoadValue( 'G3R_FATURA', '' )
				lRet := lRet .And. oMdlG3R:LoadValue( 'G3R_DIVERG', '3')
							
			EndIf	 
				
		EndIf	
		 
	Next

Return lRet


/*/{Protheus.doc} Tur39ExG3R
Função para exclusão do acerto automático gerado na associação
@type function
@author Anderson Toledo
@since 10/08/2016
@version 1.0
/*/
Static Function Tur39ExG3R( oModel )
	Local aSeek 	:= {}
	Local lRet		:= .T.
	Local oModelT39 := nil
	Local oModelG6J := oModel:GetModel( 'G6J_MASTER' )	
	Local oModelG3R := oModel:GetModel( 'G3R_ITENS' )


	G6J->( dbSetOrder(1) )
	If G6J->( dbSeek( oModelG6J:GetValue( 'G6J_FILIAL' ) + oModelG6J:GetValue( 'G6J_CONCIL' ) + oModelG6J:GetValue( 'G6J_NRIATA' ) + oModelG6J:GetValue( 'G6J_CPIATA' ) ) )
		
		oModelT39 := FwLoadModel( 'TURA039MDL' )
		oModelT39:SetOperation( MODEL_OPERATION_UPDATE )
		oModelT39:GetModel( 'G3R_ITENS' ):SetLoadFilter( { 	{ 'G3R_NUMID' , oModelG3R:GetValue( 'G3R_NUMID' ) , MVC_LOADFILTER_EQUAL },;
																	{ 'G3R_IDITEM', oModelG3R:GetValue( 'G3R_IDITEM' ), MVC_LOADFILTER_EQUAL },;
																	{ 'G3R_NUMSEQ', oModelG3R:GetValue( 'G3R_NUMSEQ' ), MVC_LOADFILTER_EQUAL } } )		
		oModelT39:Activate()
		
		//Confirma que foi localizado o G3R na abertura do modelo
		If oModelT39:GetModel( 'G3R_ITENS' ):Length() > 0
			T39OpenMdl( oModelT39, 'G3R_ITENS', .T. )
			
			oModelT39:GetModel( 'G3R_ITENS' ):DeleteLine()
			
			If oModelT39:VldData()
				oModelT39:CommitData()
			Else
				lRet := .F.
			EndIf
		
		Else
			lRet := .F.
		EndIf
		
		oModelT39:DeActivate()
		oModelT39:Destroy()
		
	Else
		lRet := .F.
	EndIf	
	
Return lRet



/*/{Protheus.doc} Tur39EsG6I
Função para estorno do item da fatura na conciliação
@type function
@author Anderson Toledo
@since 10/08/2016
@version 1.0
/*/
Function Tur39EsG6I( oModel )
	Local cSts		:= ""
	Local lRet		:= .T.
	Local oMdlG6I	:= oModel:GetModel( 'G6I_ITENS' )
	
	cSts := "UPDATE " + RetSqlName( 'G6I' )
	cSts += 	" SET G6I_CONCIL = '',"
	cSts += 		" G6I_FILDR = ''," 
	cSts += 		" G6I_NUMID = '',"
	cSts += 		" G6I_IDITEM = '',"
	cSts += 		" G6I_NUMSEQ = '',"
	cSts += 		" G6I_SITUAC = '1',"	//Não associado
	cSts += 		" G6I_DIVERG = '2',"	//Não
	cSts += 		" G6I_DIVFOP = '0',"	//Não
	cSts += 		" G6I_ASSAUT = '2'," //Não
	cSts += 		" G6I_ACERTO = '2',"
	cSts += 		" G6I_CODDIV = '',"
	cSts += 		" G6I_IDIFA = ''"
	cSts += 	" WHERE G6I_FILIAL = '"+oModel:GetValue( 'G6I_ITENS', 'G6I_FILIAL' ) + "'"  
	cSts += 		" AND G6I_FATURA = '"+oModel:GetValue( 'G6I_ITENS', 'G6I_FATURA' ) + "'" 
	cSts += 		" AND G6I_ITEM = '"+oModel:GetValue( 'G6I_ITENS', 'G6I_ITEM' ) + "'" 
	cSts += 	IIF( TCSrvType() == "AS/400", " AND @DELETED@ = ' '", " AND D_E_L_E_T_ = ' '" )
	
	If TCSQLExec( cSts ) < 0 
		Help(,,'TUR39ESG6I',,STR0002 + TCSQLError(),1,0) //"Erro ao estornar associação Item Fatura: "
		lRet := .F.
	EndIf
	
Return lRet


/*/{Protheus.doc} T39Arr2Str
Serializa um vetor para utilizar como busca no load filter
@type function
@author Anderson Toledo
@since 10/08/2016
@version 1.0
@param aValues, array, vetor com os tipos que serão filtrados
/*/
Function T39Arr2Str( aFilter, lSql )
	Local cFilter := ''
	Local nX		:= 0
	
	DEFAULT lSQL := .F.
	
	cFilter := IIF( lSQL,'(','{')
	
	
	For nX := 1 to len(aFilter)
		If nX > 1
			cFilter += ','	
		EndIf
		
		cFilter += "'"+aFilter[nX]+"'"
		
	Next
	
	cFilter += IIF( lSQL,')','}')

Return cFilter