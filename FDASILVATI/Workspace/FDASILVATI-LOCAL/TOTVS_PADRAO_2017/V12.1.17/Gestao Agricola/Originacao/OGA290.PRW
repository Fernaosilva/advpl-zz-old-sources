#INCLUDE "OGA290.ch"
#INCLUDE "Protheus.ch"
#INCLUDE "fwMvcDef.ch"

#DEFINE FLDPREVFIN 		3    		//Folder Financeiro
#DEFINE FLDPRINCIP 		STR0118		// Id Folder Principal
#DEFINE FLDALGODAO 		STR0124	 	// Id Folder Algodão 
#DEFINE	FLDALG			6			// Id da Folder Algodão em numerico
#DEFINE	FLDALGPRINC		1 			// Id da Folder Principal na aba Algodão em numerico
#DEFINE	FLDALGTTIPO		2 			// Id da Folder Tipo na aba Algodão em numerico
#DEFINE	FLDALGHVI		3 			// Id da Folder HVI na aba Algodão em numerico
#DEFINE	FLDALGOUTR		4 			// Id da Folder Outros na aba Algodão em numerico

#DEFINE _CRLF CHR(13)+CHR(10)

Static __lnewComerc		:= SuperGetMv('MV_AGRA001', , .F.) // Parametro de utilização do novo modelo de comercialização
Static __cRotName		:= "OGA290"
Static __oViewNJR		:= Nil 		// View Pai(Principal) - NJR
Static __oViewN7E 		:= Nil 		// View Filha da Principal - Tipos de Algodão Aceitáveis - (N7E)
Static __oViewN7H		:= Nil 		// View Filha da Principal - Qualidade do Algodão - (N7H)
Static __cCampDX7		:= "DX7_MIC,DX7_RES,DX7_FIBRA,DX7_UI,DX7_SFI,DX7_ELONG,DX7_LEAF,DX7_AREA,DX7_CSP,DX7_CG,DX7_MAISB,DX7_RD,DX7_COUNT,DX7_UHM,DX7_SCI"
Static __lCampVld		:= .F. 		// Variavel de controle para bloquear lógica de validação das grids com consulta específica
Static __cRet			:= ""
Static __cCampo         := ""		//Gaurda a regra pra gravar no campo N78_HVICMP 
Static __lFiltr         := .F.
Static __lValid			:= .F.
Static __cNewVal		:= ""
Static __cOldVal		:= ""
Static __cOldHvi		:= ""

Static __aTab1220 := {"N78","N7E","N7F","N7G","N7H","N7J","N7R","N84"} //tabelas SLC - previsão liberação 1220
Static __lLib1220 := Nil


//--<< Vars Utilizadas composição de Preços >>--
Static aGrvNKA 		:= {}
Static dDEntrIni   	:= cTod('//')
Static dDEntrFim   	:= cTod('//')
//--<<--------------------------------------->>-- 
Static _lCeoga290	:= .F.			// Variável de controle na consulta específica UBAA060 para saber quando voi acionado o botão de cancelar


/** {Protheus.doc} OGA290 ..
Rotina para cadastro de contratos de Venda

@param:     Nil
@author:    Equipe Agroindustria
@since:     01/01/2015
@Uso:       SIGAAGR - Originação de Grãos
*/
Function OGA290( pcCodEnt, pcLojEnt )
	Local oMBrowse := Nil
	Local cFiltroDef := "NJR_TIPO='2'" + iIf(!Empty(pcCodEnt),".AND.NJR_CODENT='"+pcCodEnt+"'","") + iIf(!Empty(pcLojEnt),".AND.NJR_LOJENT='"+pcLojEnt+"'","")

	//--<< Vars Utilizadas composição de Preços >>--
	Private aGrvNKA     := {}
	Private dDEntrIni   := cTod('//')
	Private dDEntrFim   := cTod('//')
	Private lGeraPrevF  := SuperGetMV( "MV_AGRO001", .f., .f. ) //padrão do parametro é sempre .f. se não existir - .f. gera previsão financeira - .t. não gera previsao financeira
	//--<<--------------------------------------->>--   
	
	__lLib1220 := AGRTABDIC(__aTab1220) //verifica se array de tabelas existe no dicionario de dados - para proteção fonte SLC
	
	oMBrowse := FWMBrowse():New()
	oMBrowse:SetAlias( "NJR" )
	oMBrowse:SetDescription( STR0001 ) //"Contratos de Venda"
	oMBrowse:SetFilterDefault( cFiltroDef )
	oMBrowse:SetMenuDef( "OGA290" )
	oMBrowse:AddFilter( STR0002, "NJR_TRANSF=='1'" ) //"Somente Transferencia entre Filiais"
	oMBrowse:AddLegend( "(NJR_MODELO=='1')"                                         , "WHITE"       , X3CboxDesc( "NJR_MODELO", "1" )   ) //"Pré-Contrato"
	oMBrowse:AddLegend( "(NJR_MODELO=='2'.Or.NJR_MODELO=='3').And.NJR_STATUS=='P'"  , "BLUE"        , X3CboxDesc( "NJR_STATUS", "P" )   ) //"Previsto"
	oMBrowse:AddLegend( "(NJR_MODELO=='2'.Or.NJR_MODELO=='3').And.NJR_STATUS=='A'"  , "GREEN"       , X3CboxDesc( "NJR_STATUS", "A" )   ) //"Aberto"
	oMBrowse:AddLegend( "(NJR_MODELO=='2'.Or.NJR_MODELO=='3').And.NJR_STATUS=='I'"  , "YELLOW"      , X3CboxDesc( "NJR_STATUS", "I" )   ) //"Iniciado"
	oMBrowse:AddLegend( "(NJR_MODELO=='2'.Or.NJR_MODELO=='3').And.NJR_STATUS=='E'"  , "BR_CANCEL"   , X3CboxDesc( "NJR_STATUS", "E" )   ) //"Cancelado"
	oMBrowse:AddLegend( "(NJR_MODELO=='2'.Or.NJR_MODELO=='3').And.NJR_STATUS=='F'"  , "RED"         , X3CboxDesc( "NJR_STATUS", "F" )   ) //"Finalizado"
	oMBrowse:DisableDetails()
	oMBrowse:Activate()
Return( )

/** {Protheus.doc} MenuDef
Função que retorna os itens para construção do menu da rotina

@param:     Nil
@return:    aRotina - Array com os itens do menu
@author:    Equipe Agroindustria
@since:     01/01/2015
@Uso:       OGA290 - Contrato de Venda
*/
Static Function MenuDef()
	Local aRotina := {}
	Local aRotina1 := {} 

	aAdd( aRotina1, { STR0086   , "OGA340(NJR->NJR_CODCTR)" 				, 0, 4, 0, Nil } ) //"Autorizações"
	aAdd( aRotina1, { STR0087   , "OGA335(NJR->NJR_CODCTR)" 				, 0, 4, 0, Nil } ) //"Adic./Supres."
	aAdd( aRotina1, { STR0088   , "OGA320(NJR->NJR_CODCTR)" 				, 0, 4, 0, Nil } ) //"Status"
	aAdd( aRotina1, { STR0089   , "OGC003(NJR->NJR_CODCTR)" 				, 0, 4, 0, Nil } ) //"Romaneios"
	aAdd( aRotina1, { STR0085   , "OGA290VNC"								, 0, 4, 0, Nil } ) //"Vínculo Contrato"
	aAdd( aRotina1, { STR0103   , "OGR342(NJR->NJR_CODCTR, NJR->NJR_TIPO)" 	, 0, 4, 0, Nil } ) //"Imprimir Word"

	aAdd( aRotina, { STR0009    , "PesqBrw"         	, 0, 1, 0, .t. } ) //"Pesquisar"
	aAdd( aRotina, { STR0010    , "ViewDef.OGA290"  	, 0, 2, 0, Nil } ) //"Visualizar"
	aAdd( aRotina, { STR0011    , "ViewDef.OGA290"  	, 0, 3, 0, Nil } ) //"Incluir"
	aAdd( aRotina, { STR0012    , "ViewDef.OGA290"  	, 0, 4, 0, Nil } ) //"Alterar"
	aAdd( aRotina, { STR0013    , "OGA290C"         	, 0, 4, 0, Nil } ) //"Confirmar"
	aAdd( aRotina, { STR0070    , "AGRCONHECIM('NJR')"	, 0, 4,  , .T. } ) //"Conhecimento"
	aAdd( aRotina, { STR0014    , "OGA290T"         	, 0, 4, 0, Nil } ) //"Transferencia"
	aAdd( aRotina, { STR0015    , "OGA290E"         	, 0, 4, 0, Nil } ) //"Cancelar"
	aAdd( aRotina, { STR0016    , "OGA290F"         	, 0, 4, 0, Nil } ) //"Finalizar"
	aAdd( aRotina, { STR0017    , "OGA290R"         	, 0, 4, 0, Nil } ) //"Reabrir"
	aAdd( aRotina, { STR0018    , "ViewDef.OGA290"  	, 0, 5, 0, Nil } ) //"Excluir"
	aAdd( aRotina, { STR0019    , "ViewDef.OGA290"  	, 0, 8, 0, Nil } ) //"Imprimir"
	aAdd( aRotina, { STR0020    , "OGR340"          	, 0, 8, 0, Nil } ) //"Contrato"
	aAdd( aRotina, { STR0021    , "ViewDef.OGA290"  	, 0, 9, 0, Nil } ) //"Copiar"
	aAdd( aRotina, { STR0083    , "OGA290HIS"       	, 0, 7, 0, Nil } ) //"Histórico"  
	if __lnewComerc
		aAdd( aRotina, { STR0127    , "OGA290VBLC(NJR->NJR_CODCTR, NJR->NJR_CODPRO)" , 0, 2, 0, Nil } ) //"Blocos e Fardos Vinculados"  
		aAdd( aRotina, { STR0154    , "OGC080(NJR->NJR_CODCTR)" , 0, 2, 0, Nil } ) //"Blocos e Fardos Vinculados regra BCI"
		aAdd( aRotina, { STR0160    , "OGA290VNGC(NJR->NJR_CODNGC)", 0, 2, 0, Nil } ) // # Consultar negociação
		aAdd( aRotina, { STR0161    , "OGA570(NJR->NJR_CODCTR)", 0, 4, 0, Nil } ) // # Fixações X Ordem de entrega
	endif  
	If ExistBlock('OG290MNU')
		aRet := ExecBlock('OG290MNU',.F.,.F.,{aRotina})
		If ValType(aRet) == 'A'
			aRotina	:= aClone(aRet)
		EndIf
	EndIf
	aAdd( aRotina, { STR0090    , aRotina1          	, 0, 4, 0, Nil } ) //"Mais ações..."  
Return( aRotina )

/** {Protheus.doc} ModelDef
Função que retorna o modelo padrao para a rotina

@param:     Nil
@return:    oModel - Modelo de dados
@author:    Equipe Agroindustria
@since:     01/01/2015
@Uso:       OGA290 - Contratos
*/
Static Function ModelDef()
	Local oStruNJR  	:= FWFormStruct( 1, "NJR" ) // Campos da NJR, contem todos os campos devido a gravação de dados de outros campos divididos em submodelos da NJR
	Local oStruNN7  	:= FWFormStruct( 1, "NN7" )
	Local oStruNNY  	:= FWFormStruct( 1, "NNY" )
	Local oStruNNF  	:= FWFormStruct( 1, "NNF" )
	
	Local oStruN7J  	:= NIL
	Local oStruN7R  	:= NIL
	Local oStruN78b 	:= NIL
	Local oStruN78c 	:= NIL	
	Local oStruN7F  	:= NIL
	Local oStruN7G  	:= NIL	//--Estrutura Cor
	Local oStruN7E  	:= NIL // Estrutura de tipo de algodão aceitáveis
	Local oStruN7H  	:= NIL // Estrutura de Qualidade do Algodão
	Local oStruN84      := NIL // Estrutura de Condição de pagamentos
	
	Local lGeraPrevF	:= SuperGetMV( "MV_AGRO001", .f., .f. )
	Local oModel    	:= MPFormModel():New( "OGA290" , {| oModel | PreModelo( oModel ) }, {| oModel | PosModelo( oModel ) }, {| oModel | GrvModelo( oModel ) } )
	Local bLinPreN7J 	:= Nil
	Local bGrdValid		:= Nil
	Local bGrdVlPgt     := Nil
	
	If __lLib1220 == nil
		__lLib1220 := AGRTABDIC(__aTab1220) //verifica se array de tabelas existe no dicionario de dados - para proteção fonte SLC
	Endif	
	
	If __lLib1220 //__lLib1220 - proteção fonte SLC
	
		oStruN7J  	:= FWFormStruct( 1, "N7J" )
		oStruN7R  	:= FWFormStruct( 1, "N7R" )
		oStruN78b 	:= FWFormStruct( 1, "N78" )
		oStruN78c 	:= FWFormStruct( 1, "N78" )	
		oStruN7F  	:= FWFormStruct( 1, "N7F" )
		oStruN7G  	:= FWFormStruct( 1, "N7G" )	//--Estrutura Cor
		oStruN7E  	:= FWFormStruct( 1, "N7E" ) // Estrutura de tipo de algodão aceitáveis
		oStruN7H  	:= FWFormStruct( 1, "N7H" ) // Estrutura de Qualidade do Algodão
		oStruN84      := FWFormStruct( 1, "N84" ) // Estrutura de Condição de pagamentos
		bLinPreN7J 	:= {|oGridModel, nLine, cAction, cIDField, xValue, xCurrentValue| ValPreN7J(oGridModel, nLine, cAction, cIDField, xValue, xCurrentValue)}
		bGrdValid		:= {|oMdGridDXQ, nLine, cAction, cField, xValueNew, xValueOld|OGA290VMDF(oMdGridDXQ, nLine, cAction, cField, xValueNew, xValueOld)}
		bGrdVlPgt     := {|oMdGridN84, nLine, cAction, cField, xValueNew, xValueOld | OGX018(oMdGridN84, nLine, cAction, cField, xValueNew, xValueOld)}    	
		
	EndIf	
	

	oStruNN7:RemoveField( "NN7_CODCTR" )
	oStruNNY:RemoveField( "NNY_CODCTR" )
	oStruNNF:RemoveField( "NNF_CODCTR" )
	IF __lLib1220 //__lLib1220 - proteção fonte SLC
		oStruN7J:RemoveField( "N7J_CODCTR" )
		oStruN78b:RemoveField( "N78_CODCTR" )
		oStruN78c:RemoveField( "N78_CODCTR" )
		oStruN7F:RemoveField( "N7F_CODCTR" )
		oStruN7F:RemoveField( "N7F_SEQTIP" )
		oStruN7G:RemoveField( "N7G_CODCTR" )
		oStruN7R:RemoveField( "N7R_CODCTR" )
	EndIf

	If __lLib1220 .and. IsInCallStack("OGX700CTR") //__lLib1220 - proteção fonte SLC
		oStruNN7:SetProperty( "*", MODEL_FIELD_OBRIGAT , .F.  ) 
		oStruNJR:SetProperty( "*", MODEL_FIELD_OBRIGAT , .F.  ) 
		oStruNNY:SetProperty( "*", MODEL_FIELD_OBRIGAT , .F.  ) 
	else
		oStruNJR:SetProperty( "NJR_VLRUNI"	, MODEL_FIELD_WHEN	,{||.F.}) 
	EndIf 

	If __lLib1220 //__lLib1220 - proteção fonte SLC
		oStruN78b:SetProperty( "N78_APLICA" , MODEL_FIELD_INIT , {| x | x := "2" }  ) //2=HVI
		oStruN78c:SetProperty( "N78_APLICA" , MODEL_FIELD_INIT , {| x | x := "3" }  ) //3=Outros
		oStruN78c:SetProperty( "N78_QTDVDA" , MODEL_FIELD_INIT 	, {| | OGA290QDV() } )
		oStruN78c:SetProperty( "N78_QTDAVI" , MODEL_FIELD_INIT 	, {| | OGA290QAV('I') } )
	EndIf

	oStruNJR:SetProperty( "NJR_TIPO"   	, MODEL_FIELD_INIT , {| x | x := "2" }  )
	oStruNJR:SetProperty( "NJR_MODELO" 	, MODEL_FIELD_INIT , {| x | x := "2" }  )

	oStruNJR:SetProperty( "NJR_CODPRO" 	, MODEL_FIELD_VALID, FWBuildFeature( STRUCT_FEATURE_VALID, "OG290VDPRO(a, b, c, d)" ) )    //Subst. Valcodpro pela formaCorreta
	oStruNJR:SetProperty( "NJR_TABELA" 	, MODEL_FIELD_VALID, FWBuildFeature( STRUCT_FEATURE_VALID, "OG290VDTAB(a, b, c, d)" ) )    //Subst. Valtabela pela formaCorreta
	
	//Gatilhos para alimentar NN7
	oStruNJR:SetProperty( "NJR_LOJENT" 	, MODEL_FIELD_VALID , FwBuildFeature( STRUCT_FEATURE_VALID,"OG290VdEn(a, b, c, d)") )
	oStruNJR:SetProperty( "NJR_VLRTOT" 	, MODEL_FIELD_VALID , {| oModelNJR, cCampo, xNewValue, xOldValue | OGA290TAA( oModelNJR, cCampo, xNewValue, xOldValue ) } )
	oStruNJR:SetProperty( "NJR_QTDINI" 	, MODEL_FIELD_VALID	, FWBuildFeature( STRUCT_FEATURE_VALID, "OG290VDVin() .AND. VNJRQTDINI()" ) )
	//--<< Composicao preço >>--
	oStruNJR:SetProperty( "NJR_TIPFIX"	, MODEL_FIELD_VALID	, FWBuildFeature( STRUCT_FEATURE_VALID, "OG290VDTFX('1', a, b, c, d)" ) ) //Subst.  pela forma Correta
	oStruNJR:SetProperty( "NJR_TIPFIX"  , MODEL_FIELD_WHEN  , FWBuildFeature( STRUCT_FEATURE_WHEN , "OG290VDTFX('2', a, b, c)" ) )

	If !lGeraPrevF

		//Gatilhos para alimentar NN7
		oStruNJR:SetProperty( "NJR_LOJENT" 	, MODEL_FIELD_VALID , FwBuildFeature( STRUCT_FEATURE_VALID,"OG290VdEn()") )

	Else

		oStruNJR:SetProperty("NJR_VLRBAS", MODEL_FIELD_OBRIGAT, .F.)
		oStruNJR:SetProperty("NJR_VLRUNI", MODEL_FIELD_OBRIGAT, .F.)
		oStruNN7:SetProperty("NN7_VALOR" , MODEL_FIELD_OBRIGAT, .F.)

	EndIf

	If __lLib1220 //__lLib1220 - proteção fonte SLC
		oStruNNF:SetProperty( "NNF_MODCOM"	, MODEL_FIELD_WHEN	, FWBuildFeature( STRUCT_FEATURE_WHEN , "OGA290WHN(a, b, c)" )  )

		//*Gatilhos para limpar campos
		oStruNJR:AddTrigger( "NJR_TIPMER", "NJR_CONDPA", { || .T. }, { | x | fTrgNJRTp1( x ) } )
		oStruNJR:AddTrigger( "NJR_TIPMER", "NJR_VIA"   , { || .T. }, { | x | fTrgNJRTp1( x ) } )
		oStruNJR:AddTrigger( "NJR_TIPMER", "NJR_INCOTE", { || .T. }, { | x | fTrgNJRTp1( x ) } )
		oStruNJR:AddTrigger( "NJR_TIPMER", "NJR_CODREM", { || .T. }, { | x | fTrgNJRTp1( x ) } )
		oStruNJR:AddTrigger( "NJR_CONDPA", "NJR_CODREM", { || .T. }, { | x | fTrgNJRCon( x ) } )
		oStruNJR:AddTrigger( "NJR_CONDPA", "NJR_DESREM", { || .T. }, { | x | fTrgNJRDes( x ) } )
		oStruNJR:AddTrigger( "NJR_INCOTE", "NJR_TPSEVO", { || .T. }, { | x | fTrgNJRInc( x ) } )
		
		//Validação para não se repetir o codigo do porto/aeroporto
		oStruN7R:SetProperty( "N7R_CODROT" 	, MODEL_FIELD_VALID , {| oModelN7R | ValidaN7R( oModelN7R ) } )

	EndIf

	If cPaisLoc == "PAR" .Or. cPaisLoc == "ARG"
		oStruNJR:SetProperty("NJR_VLRUNI", MODEL_FIELD_OBRIGAT, .F.)
	EndIf

	oStruNN7:SetProperty( "NN7_PARCEL"  , MODEL_FIELD_VALID	,  {| oField | vParPrvNN7( oField ) } )    
	oStruNNY:SetProperty( "NNY_QTDINT"  , MODEL_FIELD_VALID	, FWBuildFeature( STRUCT_FEATURE_VALID, "OG290VDVin(a, b, c, d)" ) )
	oStruNNY:SetProperty( "NNY_DATINI"  , MODEL_FIELD_VALID , {| oField | ValNNYDATINI( oField ) } )
	IF __lLib1220 //__lLib1220 - proteção fonte SLC
		oStruNNY:SetProperty( "NNY_TIPCLI" , MODEL_FIELD_INIT 	, {| oField | OGA290TPC('1') } )
		oStruNJR:SetProperty( "NJR_CODENT" , MODEL_FIELD_VALID ,  {| oField | OGA290TPC('2') } )
		oStruNJR:SetProperty( "NJR_LOJENT" , MODEL_FIELD_VALID ,  {| oField | OGA290TPC('2') } )
	EndIf
	
	oModel:SetDescription( STR0023 ) //"Contrato de Venda"

	//--Field Contrato
	oModel:AddFields( "NJRUNICO", /*cOwner*/, oStruNJR, /*bPre*/, {| oField | fVldPosNJR( oField ) } /*bPost*/, /*bLoad */  )
	oModel:GetModel( "NJRUNICO" ):SetDescription( STR0024 ) //"Dados do Contrato de Venda"

	//--<< Campos que nao devem copiar no processo de copia >>--
	cFldsNCopy :=''
	cFldsNCopy += "NJR_CODCTR,NJR_ULTALT,NJR_DATA,NJR_CODRPC,NJR_AUTENT,NJR_AUTSAI,NJR_QTEFCO,NJR_QTEFIS,NJR_VLEFIS,"
	cFldsNCopy += "NJR_QTSEMB,NJR_QTSFCO,NJR_QTSFIS,NJR_VLSFIS,NJR_QSLEMB,NJR_QSLFCO,NJR_SLDFIS,NJR_SLDTO,NJR_QTDRES,"
	cFldsNCopy += "NJR_QTDQUE,NJR_VLRUNI,NJR_VLRTOT,NJR_TRANSF,NJR_MODELO,NJR_MODBAS,NJR_STSASS,NJR_STSFIS,NJR_STSFIN,"
	cFldsNCopy += "NJR_STSEST,NJR_STATUS,NJR_VLRBAS,NJR_QTDINI,NJR_QTDCTR,NJR_MODAL,NJR_INSCPO"
	aFldNCopy  := Separa(cFldsNCopy,',' )
	oModel:GetModel( "NJRUNICO" ):SetFldNoCopy( aFldNcopy ) // Na função Copiar nao copia os campos de retornados em array

	//--Grid Previsão Financeira
	oModel:AddGrid( "NN7UNICO", "NJRUNICO", oStruNN7, , , , { | oGrid | ValPosNN7( oGrid ) } )
	oModel:GetModel( "NN7UNICO" ):SetDescription( STR0025 ) //"Dados das Previsões Financeiras"
	oModel:GetModel( "NN7UNICO" ):SetUniqueLine( { "NN7_ITEM" } )
	oModel:GetModel( "NN7UNICO" ):SetOptional( .T. )
	oModel:SetRelation( "NN7UNICO", { { "NN7_FILIAL", "xFilial( 'NN7' )" }, { "NN7_CODCTR", "NJR_CODCTR" } }, NN7->( IndexKey( 1 ) ) )
	oModel:GetModel( "NN7UNICO" ):SetFldNoCopy( Oga290NCopy( oModel:GetModel( "NN7UNICO" ) ) ) // Na função Copiar nao copia os campos de retornados em array

	//--Grid Cadencia
	oModel:AddGrid( "NNYUNICO", "NJRUNICO",oStruNNY,{|oModelGrid, nLine,cAction,cField,xVrNovo,xVrAnt|ValLineDLT(oModelGrid, nLine, cAction, cField,xVrNovo,xVrAnt)} , , , { | oGrid | ValPosNNY( oGrid ) }, {|oGrid, lCopy| OGA290CpGr(oGrid, lCopy)})
	oModel:GetModel( "NNYUNICO" ):SetDescription( STR0026 ) //"Dados do Intervalo de Cadência"
	oModel:GetModel( "NNYUNICO" ):SetUniqueLine( { "NNY_ITEM" } )
	oModel:GetModel( "NNYUNICO" ):SetOptional( .T. )
	oModel:SetRelation( "NNYUNICO", { { "NNY_FILIAL", "xFilial( 'NNY' )" }, { "NNY_CODCTR", "NJR_CODCTR" } }, NNY->( IndexKey( 1 ) ) )
	oModel:GetModel( "NNYUNICO" ):SetFldNoCopy( Oga290NCopy( oModel:GetModel( "NNYUNICO" ) ) ) // Na função Copiar nao copia os campos de retornados em array

	//--Grid Corretores
	oModel:AddGrid( "NNFUNICO", "NJRUNICO", oStruNNF, , , ,  )
	oModel:GetModel( "NNFUNICO" ):SetDescription( STR0027 ) //"Dados dos Corretores"
	oModel:GetModel( "NNFUNICO" ):SetUniqueLine( { "NNF_ITEM" } )
	oModel:GetModel( "NNFUNICO" ):SetOptional( .t. )
	oModel:SetRelation( "NNFUNICO", { { "NNF_FILIAL", "xFilial( 'NNF' )" }, { "NNF_CODCTR", "NJR_CODCTR" } }, NNF->( IndexKey( 1 ) ) )
	oModel:GetModel( "NNFUNICO" ):SetFldNoCopy( Oga290NCopy( oModel:GetModel( "NNFUNICO" ) ) ) // Na função Copiar nao copia os campos de retornados em array

	If __lLib1220 //__lLib1220 - proteção fonte SLC
		//--Grid Agio/Desagio TIPO	
		oModel:AddGrid( "N7JUNICO", "NJRUNICO", oStruN7J, , , bLinPreN7J, { | oGrid | ValPosN7J( oGrid ) })
		oModel:GetModel( "N7JUNICO" ):SetUniqueLine( { "N7J_TCRTIP" } )
		oModel:GetModel( "N7JUNICO" ):SetOptional( .t. )
		oModel:SetRelation( "N7JUNICO", { { "N7J_FILIAL", "xFilial( 'N7J' )" }, { "N7J_CODCTR", "NJR_CODCTR" } }, N7J->( IndexKey( 1 ) ) )
		oModel:GetModel( "N7JUNICO" ):SetNoInsertLine(.T.) // Desabilita a inserção de linhas
		oModel:GetModel( "N7JUNICO" ):SetNoDeleteLine(.T.) // Desabilita o deletar de linhas
	
	
		//--Grid Agio/Desagio OUTROS	
		oModel:AddGrid( "N78HVI", "NJRUNICO", oStruN78b, , , bGrdValid, { | oGrid | ValPosN78H( oGrid ) })
		oModel:GetModel( "N78HVI" ):SetUniqueLine( { "N78_SEQUEN" } )
		oModel:GetModel( "N78HVI" ):SetOptional( .T. )
		oModel:SetRelation( "N78HVI", { { "N78_FILIAL", "xFilial( 'N78' )" }, { "N78_CODCTR", "NJR_CODCTR" }, { "N78_APLICA", "'2'" } }, N78->( IndexKey( 1 ) ) )
	
		//--Grid Agio/Desagio OUTROS	
		oModel:AddGrid( "N78OUTROS", "NJRUNICO", oStruN78c, , , , { | oGrid | ValPosN78O( oGrid ) })
		oModel:GetModel( "N78OUTROS" ):SetUniqueLine( { "N78_SEQUEN" } )
		oModel:GetModel( "N78OUTROS" ):SetOptional( .t. )
		oModel:SetRelation( "N78OUTROS", { { "N78_FILIAL", "xFilial( 'N78' )" }, { "N78_CODCTR", "NJR_CODCTR" }, { "N78_APLICA", "'3'" } }, N78->( IndexKey( 1 ) ) )
	
		//--Grid Agio/Desagio - Cor
		oModel:AddGrid( "N7GUNICO", "NJRUNICO", oStruN7G, , , , { | oGrid | ValPosN7G( oGrid ) })
		oModel:GetModel( "N7GUNICO" ):SetUniqueLine( { "N7G_TCRTIP" } )
		oModel:GetModel( "N7GUNICO" ):SetOptional( .t. )
		oModel:GetModel( "N7GUNICO" ):SetNoInsertLine(.T.) // Desabilita a inserção de linhas
		oModel:GetModel( "N7GUNICO" ):SetNoDeleteLine(.T.) // Desabilita o deletar de linhas
		oModel:SetRelation( "N7GUNICO", { { "N7G_FILIAL", "xFilial( 'N7G' )" }, { "N7G_CODCTR", "NJR_CODCTR" } }, N7G->( IndexKey( 1 ) ) )
	
		//--Grid Agio/Desagio - Dados HVI
		oModel:AddGrid( "N7FUNICO", "N7JUNICO", oStruN7F, , , bGrdValid, { | oGrid | ValPosN7F( oGrid ) }   )
		oModel:GetModel( "N7FUNICO" ):SetOptional( .t. )
		oModel:SetRelation( "N7FUNICO", { { "N7F_FILIAL", "xFilial( 'N7F' )" }, { "N7F_CODCTR", "NJR_CODCTR" } , { "N7F_SEQTIP", "N7J_SEQUEN" } }, N7F->( IndexKey( 1 ) ) )
	
		oModel:AddGrid( "N7EUNICO", "NJRUNICO", oStruN7E, , , bGrdValid, { | oGrid | ValPosN7E( oGrid ) } )
		oModel:GetModel( "N7EUNICO" ):SetUniqueLine( { "N7E_TIPACE" } )
		oModel:GetModel( "N7EUNICO" ):SetOptional( .T. )
		oModel:SetRelation( "N7EUNICO", { { "N7E_FILIAL", "xFilial( 'N7E' )" }, { "N7E_CODCTR", "NJR_CODCTR" } }, N7E->( IndexKey( 1 ) ) )
	
		oModel:AddGrid( "N7HUNICO", "NJRUNICO", oStruN7H, , , bGrdValid, { | oGrid | ValPosN7H( oGrid ) })
		oModel:GetModel( "N7HUNICO" ):SetUniqueLine( { "N7H_HVIDES" } )
		oModel:GetModel( "N7HUNICO" ):SetOptional( .T. )
		oModel:SetRelation( "N7HUNICO", { { "N7H_FILIAL", "xFilial( 'N7H' )" }, { "N7H_CODCTR", "NJR_CODCTR" } }, N7H->( IndexKey( 1 ) ) )
	
		oModel:AddGrid( "N7RUNICO", "NJRUNICO", oStruN7R, , , bGrdValid, /*{ | oGrid | ValidaN7R( oGrid )}*/)
		oModel:GetModel( "N7RUNICO" ):SetUniqueLine( { "N7R_TIPO","N7R_CODROT" } )
		oModel:GetModel( "N7RUNICO" ):SetOptional( .T. )
		oModel:SetRelation( "N7RUNICO", { { "N7R_FILIAL", "xFilial( 'N7R' )" }, { "N7R_CODCTR", "NJR_CODCTR" } }, N7R->( IndexKey( 1 ) ) )
	
		//Condição de Pagamento
		oStruN84:SetProperty('N84_CODCTR', MODEL_FIELD_OBRIGAT, .F.)
		oModel:AddGrid( "N84UNICO", "NJRUNICO", oStruN84, , , bGrdVlPgt, { | oMDGrid | ValidaN84( oMDGrid )} )
		oModel:GetModel( "N84UNICO" ):SetUniqueLine( {"N84_SEQUEN" } )
		oModel:GetModel( "N84UNICO" ):SetOptional( .T. )
		oModel:SetRelation( "N84UNICO", { { "N84_FILIAL", "xFilial( 'N84' )" }, { "N84_CODCTR", "NJR_CODCTR" } }, N84->( IndexKey( 1 ) ) )
	EndIf

	oModel:SetVldActivate(	{ | oModel | VldActveMd( oModel,	oModel:GetOperation() ) } )
	oModel:SetActivate( 	{ | oMod   | ActivateMD( oMod,		oModel:GetOperation() ) } )

Return( oModel )


/** {Protheus.doc} ViewDef
Função que retorna a view para o modelo padrao da rotina

@param:     Nil
@return:    oView - View do modelo de dados
@author:    Equipe Agroindustria
@since:     01/01/2015
@Uso:       OGA290 - Contratos
*/
Static Function ViewDef()
	Local oModel    	:= ModelDef()
	Local oView     	:= FWFormView():New()
	Local lAgoClas  := SuperGetMV("MV_AGOCLAS",.F.,.F.) //PARAMETRO SE HABILITA CONTROLE FISICO/FISCAL
	
	Local oStruNJR  := Nil
	Local oStruNN7  := Nil
	Local oStruNNY  := Nil
	Local oStruNNF  := Nil
	Local oStruNJRX  := Nil
	Local oStruNJRT  := Nil
	Local oStruNJRH  := Nil
	Local oStruNJRO  := Nil
	Local oStruN7J   := Nil
	Local oStruN7R   := Nil
	Local oStruN78O  := Nil
	Local oStruN78H  := Nil
	Local oStruN7F  := Nil
	Local oStruN7G  := Nil
	Local oStruN84  := Nil
	
	 If __lLib1220 //__lLib1220 - proteção fonte SLC
	
		oStruNJR  	:= FWFormStruct( 2, "NJR" , { |x| !ALLTRIM(x) $ 'NJR_TIPUM, NJR_TIPCAL, NJR_TIPFAT, NJR_OUTUM,  NJR_OUTCAL, NJR_OUTFAT,' + ;
																	'NJR_HVIUM, NJR_HVICAL, NJR_HVIFAT, NJR_HVITOL, NJR_SLDTOT,' + ;
																	'NJR_TIPO, NJR_CODTSE, NJR_DESTSE, NJR_TESQTE, NJR_TESRSI, NJR_QTDQUE, NJR_TKPFIS,' + ;
																	'NJR_TIPALG, NJR_HVIREG, NJR_QAPADR, NJR_TIPACE,NJR_CONDPA,NJR_VIA,NJR_INCOTE,NJR_DESCPA,NJR_DESVIA,NJR_DESINC,NJR_TPSEVO' } )
		oStruNJRE 	:= FWFormStruct( 2, 'NJR' , { |x| ALLTRIM(x)  $ 'NJR_TKPFIS,NJR_TIPALG,NJR_TPSEVO' }) 
		oStruNJRX 	:= FWFormStruct( 2, 'NJR' , { |x| ALLTRIM(x)  $ 'NJR_CONDPA,NJR_DESCPA,NJR_CODREM,NJR_DESREM,NJR_VIA,NJR_DESVIA,NJR_INCOTE,NJR_DESINC' }) 
		oStruNJRT 	:= FWFormStruct( 2, 'NJR' , { |x| ALLTRIM(x)  $ 'NJR_TIPUM,NJR_TIPCAL,NJR_TIPFAT' } )
		oStruNJRH 	:= FWFormStruct( 2, 'NJR' , { |x| ALLTRIM(x)  $ 'NJR_HVIUM,NJR_HVICAL,NJR_HVIFAT,NJR_HVIREG,NJR_HVITOL' } ) //Estrutura Aba HVI Cabeçalho
		oStruNJRO 	:= FWFormStruct( 2, 'NJR' , { |x| ALLTRIM(x)  $ 'NJR_OUTUM,NJR_OUTCAL,NJR_OUTFAT' } )
		oStruNN7  	:= FWFormStruct( 2, "NN7" , { |x| !ALLTRIM(x) $ 'NN7_CODCTR'} )
		oStruNNY  	:= FWFormStruct( 2, "NNY" , { |x| !ALLTRIM(x) $ 'NNY_CODCTR,NNY_MESBOL,NNY_MESANO,NNY_MEMBAR'})
		oStruNNF  	:= FWFormStruct( 2, "NNF" , { |x| !ALLTRIM(x) $ 'NNF_CODCTR'} )
		oStruN7J  	:= FWFormStruct( 2, "N7J" , { |x| !ALLTRIM(x) $ 'N7J_CODCTR'}) // Estrutura Grid Descontos por Tipo e Folha
		oStruN7R  	:= FWFormStruct( 2, "N7R" , { |x| !ALLTRIM(x) $ 'N7R_CODCTR'})
		oStruN78O 	:= FWFormStruct( 2, "N78" , { |x| ALLTRIM(x)  $ 'N78_SEQUEN, N78_OUTCOD, N78_OUTDES, N78_OUTPER, N78_OUTPON,N78_QTDVDA,N78_QTDAVI '})
		oStruN78H 	:= FWFormStruct( 2, "N78" , { |x| ALLTRIM(x)  $ 'N78_SEQUEN,N78_HVIAGR,N78_HVIPON,N78_HVIREG,N78_HVITIP'})
		oStruN7F  	:= FWFormStruct( 2, "N7F" , { |x| !ALLTRIM(x) $ 'N7F_CODCTR,N7F_CAMPO,N7F_SEQTIP'})
		oStruN7G  	:= FWFormStruct( 2, "N7G" , { |x| !ALLTRIM(x) $ 'N7G_CODCTR, N7G_TCRTIP'})	//--Estrutura Cor
		oStruN84  	:= FWFormStruct( 2, "N84" , { |x| !ALLTRIM(x) $ 'N84_CODCTR'})
	
	Else 
		oStruNJR  := FWFormStruct( 2, "NJR" )
		oStruNN7  := FWFormStruct( 2, "NN7" )
		oStruNNY  := FWFormStruct( 2, "NNY" )
		/// Retirando Cessao de Credito do Contrato de Venda Local oStruNNG := FWFormStruct( 2, "NNG" )
		oStruNNF  := FWFormStruct( 2, "NNF" )
	EndIf

	oStruNJR:RemoveField( "NJR_SLDTOT" )
	oStruNJR:RemoveField( "NJR_TIPO"   )
	//  oStruNJR:RemoveField( "NJR_MODELO" )
	oStruNJR:RemoveField( "NJR_CODTSE" )
	oStruNJR:RemoveField( "NJR_DESTSE" )
	oStruNJR:RemoveField( "NJR_TESQTE" )
	oStruNJR:RemoveField( "NJR_TESRSI" )

	oStruNJR:RemoveField( "NJR_QTDQUE" )
	
	If !lAgoClas
		oStruNJR:RemoveField( "NJR_CLASSP" )
		oStruNJR:RemoveField( "NJR_CLASSQ" )
	EndIf

	oStruNN7:RemoveField( "NN7_CODCTR" )
	oStruNNY:RemoveField( "NNY_CODCTR" )
	//Retirando Cessao de Credito do Contrato de Vendas oStruNNG:RemoveField( "NNG_CODCTR" )
	oStruNNF:RemoveField( "NNF_CODCTR" )

	If __lLib1220 //__lLib1220 - proteção fonte SLC
		//remoção de folders para aba de Qualidade
		oStruNJRE:SetNoFolders(.t.) 	
		oStruNJRH:SetNoFolders(.t.) 	
		oStruNJRT:SetNoFolders(.t.) 	
		oStruNJRO:SetNoFolders(.t.) 	
		oStruNJRX:SetNoFolders(.t.) 	
	EndIf

	//seta modelo	
	oView:SetModel( oModel )

	//cria a pasta principal
	oView:CreateFolder( "CTRFOLDER")

	//abas folder contrato
	oView:AddSheet('CTRFOLDER', 'PRINCIPAL' , STR0118) // Principal
	oView:AddSheet('CTRFOLDER', 'CADENCIA'  , STR0029) // Cadência
	oView:AddSheet('CTRFOLDER', 'FINANCEIRO', STR0028) // Financeiro
	oView:AddSheet('CTRFOLDER', 'CORRETORA' , STR0030) // Corretoras
	If __lLib1220 //__lLib1220 - proteção fonte SLC
		oView:AddSheet('CTRFOLDER', 'EXPORTACAO', STR0138) // Exportação
	EndIf

	//view master
	oView:AddField( "VIEW_NJR", oStruNJR, "NJRUNICO")
	oView:CreateHorizontalBox( "BOX-PRIN" , 100, , , "CTRFOLDER", "PRINCIPAL" )
	oView:SetOwnerView( "VIEW_NJR", "BOX-PRIN" )
	oView:EnableTitleView( "VIEW_NJR" )	

	//--  Adicionando Grupos na view  - adicionar em RUP?    --//
	oStruNJR:AddGroup( 'GRUPOA', ''     , '', 1 )
	oStruNJR:AddGroup( 'GRUPOB', Chr(09), '', 2 )   
	oStruNJR:AddGroup( 'GRUPOC', Chr(09), '', 3 )
	oStruNJR:AddGroup( 'GRUPOD', Chr(09), '', 4 )
	oStruNJR:AddGroup( 'GRUPOE', ''     , '', 5 )

	//-- Atribuindo Todos os Campos ao Grupo D (campos que fica em outras abas) --//
	oStruNJR:SetProperty( '*' , MVC_VIEW_GROUP_NUMBER, 'GRUPOE' )

	//-- Atribuindo os campos ao Grupo A--//
	oStruNJR:SetProperty( 'NJR_CODCTR'  , MVC_VIEW_GROUP_NUMBER, 'GRUPOA' )
	oStruNJR:SetProperty( 'NJR_ULTALT'  , MVC_VIEW_GROUP_NUMBER, 'GRUPOA' )
	oStruNJR:SetProperty( 'NJR_DESCRI'  , MVC_VIEW_GROUP_NUMBER, 'GRUPOA' )
	If __lLib1220 //__lLib1220 - proteção fonte SLC
		oStruNJR:SetProperty( 'NJR_TIPMER'  , MVC_VIEW_GROUP_NUMBER, 'GRUPOA' )
	EndIf
	oStruNJR:SetProperty( 'NJR_DATA'    , MVC_VIEW_GROUP_NUMBER, 'GRUPOA')
	oStruNJR:SetProperty( 'NJR_CODENT'  , MVC_VIEW_GROUP_NUMBER, 'GRUPOA' )
	oStruNJR:SetProperty( 'NJR_LOJENT'  , MVC_VIEW_GROUP_NUMBER, 'GRUPOA' )
	oStruNJR:SetProperty( 'NJR_NOMENT'  , MVC_VIEW_GROUP_NUMBER, 'GRUPOA' )
	oStruNJR:SetProperty( 'NJR_NLJENT'  , MVC_VIEW_GROUP_NUMBER, 'GRUPOA' )
	oStruNJR:SetProperty( 'NJR_CODTER'  , MVC_VIEW_GROUP_NUMBER, 'GRUPOA' )
	oStruNJR:SetProperty( 'NJR_LOJTER'  , MVC_VIEW_GROUP_NUMBER, 'GRUPOA' )
	oStruNJR:SetProperty( 'NJR_NOMTER'  , MVC_VIEW_GROUP_NUMBER, 'GRUPOA' )
	oStruNJR:SetProperty( 'NJR_NLJTER'  , MVC_VIEW_GROUP_NUMBER, 'GRUPOA' )

	//-- Atribuindo os campos ao Grupo B --//
	oStruNJR:SetProperty( 'NJR_CODSAF' , MVC_VIEW_GROUP_NUMBER, 'GRUPOB' )
	oStruNJR:SetProperty( 'NJR_TALHAO' , MVC_VIEW_GROUP_NUMBER, 'GRUPOB' )
	oStruNJR:SetProperty( 'NJR_CODPRO' , MVC_VIEW_GROUP_NUMBER, 'GRUPOB' )
	oStruNJR:SetProperty( 'NJR_DESPRO' , MVC_VIEW_GROUP_NUMBER, 'GRUPOB' )
	oStruNJR:SetProperty( 'NJR_TABELA' , MVC_VIEW_GROUP_NUMBER, 'GRUPOB' )

	//-- Atribuindo os campos ao Grupo C --//
	oStruNJR:SetProperty( 'NJR_OPETRI' , MVC_VIEW_GROUP_NUMBER, 'GRUPOC' )
	oStruNJR:SetProperty( 'NJR_OPEFUT' , MVC_VIEW_GROUP_NUMBER, 'GRUPOC' )
	oStruNJR:SetProperty( 'NJR_CODOPE' , MVC_VIEW_GROUP_NUMBER, 'GRUPOC' )
	oStruNJR:SetProperty( 'NJR_CODRPC' , MVC_VIEW_GROUP_NUMBER, 'GRUPOC' )
	oStruNJR:SetProperty( 'NJR_OPEFIS' , MVC_VIEW_GROUP_NUMBER, 'GRUPOC' )
	oStruNJR:SetProperty( 'NJR_TESEST' , MVC_VIEW_GROUP_NUMBER, 'GRUPOC' )
	oStruNJR:SetProperty( 'NJR_TESFIN' , MVC_VIEW_GROUP_NUMBER, 'GRUPOC' )
	oStruNJR:SetProperty( 'NJR_TIPEMB' , MVC_VIEW_GROUP_NUMBER, 'GRUPOC' )
	oStruNJR:SetProperty( 'NJR_MSGNFS' , MVC_VIEW_GROUP_NUMBER, 'GRUPOC' )
	oStruNJR:SetProperty( 'NJR_OBSADT' , MVC_VIEW_GROUP_NUMBER, 'GRUPOC' )
	oStruNJR:SetProperty( 'NJR_ITVDAP' , MVC_VIEW_GROUP_NUMBER, 'GRUPOC' )
	oStruNJR:SetProperty( 'NJR_TRANSF' , MVC_VIEW_GROUP_NUMBER, 'GRUPOC' )

	//-- Atribuindo os campos ao Grupo D --//
	oStruNJR:SetProperty( 'NJR_MODELO' , MVC_VIEW_GROUP_NUMBER, 'GRUPOD' )
	oStruNJR:SetProperty( 'NJR_MODBAS' , MVC_VIEW_GROUP_NUMBER, 'GRUPOD' )
	oStruNJR:SetProperty( 'NJR_STSASS' , MVC_VIEW_GROUP_NUMBER, 'GRUPOD' )
	oStruNJR:SetProperty( 'NJR_STSFIS' , MVC_VIEW_GROUP_NUMBER, 'GRUPOD' )
	oStruNJR:SetProperty( 'NJR_STSFIN' , MVC_VIEW_GROUP_NUMBER, 'GRUPOD' )
	oStruNJR:SetProperty( 'NJR_STSEST' , MVC_VIEW_GROUP_NUMBER, 'GRUPOD' )
	oStruNJR:SetProperty( 'NJR_STATUS' , MVC_VIEW_GROUP_NUMBER, 'GRUPOD' )

	//view cadencia
	oView:AddGrid( "VIEW_NNY", oStruNNY,  "NNYUNICO")
	oView:CreateHorizontalBox( "BOX-CADEN" , 100, , , "CTRFOLDER", "CADENCIA" )
	oView:SetOwnerView( "VIEW_NNY", "BOX-CADEN" )
	oView:EnableTitleView( "VIEW_NNY" )	
	//increment fields
	oView:AddIncrementField( "VIEW_NNY", "NNY_ITEM"   )

	If __lLib1220 //__lLib1220 - proteção fonte SLC
		//view financeiro
		oView:AddGrid( "VIEW_NN7", oStruNN7, "NN7UNICO")
		oView:AddGrid( "VIEW_N84", oStruN84, "N84UNICO")
		oView:CreateHorizontalBox( "BOX-TOP-FIN" , 50, , , "CTRFOLDER", "FINANCEIRO" )
		oView:CreateHorizontalBox( "BOX-BOT-FIN" , 50, , , "CTRFOLDER", "FINANCEIRO" )
		oView:SetOwnerView( "VIEW_N84", "BOX-TOP-FIN" )
		oView:SetOwnerView( "VIEW_NN7", "BOX-BOT-FIN" )
		oView:EnableTitleView( "VIEW_N84") 
		oView:EnableTitleView( "VIEW_NN7") 
		//increment fields
		oView:AddIncrementField( "VIEW_N84", "N84_SEQUEN" )
	Else
		//view financeiro
		oView:AddGrid( "VIEW_NN7", oStruNN7, "NN7UNICO")
		oView:CreateHorizontalBox( "BOX-TOP-FIN" , 100, , , "CTRFOLDER", "FINANCEIRO" )
		oView:SetOwnerView( "VIEW_NN7", "BOX-TOP-FIN" )
		oView:EnableTitleView( "VIEW_NN7") 	
	EndIf
	//increment fields
	oView:AddIncrementField( "VIEW_NN7", "NN7_ITEM"   )
	oView:AddIncrementField( "VIEW_NN7", "NN7_PARCEL" )

	//view Corretora
	oView:AddGrid( "VIEW_NNF", oStruNNF,  "NNFUNICO")
	oView:CreateHorizontalBox( "BOX-CORRET" , 100, , , "CTRFOLDER", "CORRETORA" )
	oView:SetOwnerView( "VIEW_NNF", "BOX-CORRET" )
	oView:EnableTitleView( "VIEW_NNF" )	
	//increment fields
	oView:AddIncrementField( "VIEW_NNF", "NNF_ITEM"   ) 

	If __lLib1220 //__lLib1220 - proteção fonte SLC
		//view exportação	
		oView:AddField( "VIEW_FIELDEXP" , oStruNJRX, "NJRUNICO") // Adiciona o Field com base na estrutura da NJR com os campos especificos
		oView:AddGrid(  "VIEW_EXPGRIDS"	, oStruN7R,  "N7RUNICO") // Adiciona o Grid de portos
		oView:CreateHorizontalBox( "EXPORTACAOFLD" , 30, , ,"CTRFOLDER", 'EXPORTACAO') // Cria um box para a field dos campos de exportação
		oView:CreateHorizontalBox( "EXPORTACAOGRD" , 70, , ,"CTRFOLDER", 'EXPORTACAO') // Cria um box para a grid de Portos/Aeroportos
		oView:SetOwnerView("VIEW_FIELDEXP", "EXPORTACAOFLD")       
		oView:SetOwnerView("VIEW_EXPGRIDS", "EXPORTACAOGRD")    
		oView:EnableTitleView( "VIEW_EXPGRIDS") 
	EndIf

	//qualidade	
	If __lnewComerc // Se usa o novo modelo de comercialização e o Agio Desagio então	

		oView:AddSheet('CTRFOLDER','ALGODAO',STR0124) // #Algodão

		/*######## ALGODÃO ########*/	
		oView:CreateHorizontalBox( "PASTA_ALGODAO", 100, , , "CTRFOLDER", "ALGODAO" )

		oView:CreateFolder( "ALGFOLDER", "PASTA_ALGODAO")
		oView:AddSheet('ALGFOLDER','ALGPRINCP', STR0118) // #Principal
		oView:AddSheet('ALGFOLDER','AGIOTIPO', STR0119 + " - " + STR0120) // #Ágio Deságio - Tipo 
		oView:AddSheet('ALGFOLDER','AGIOHVI', STR0119 + " - " + STR0121) // #Ágio Deságio - HVI 
		oView:AddSheet('ALGFOLDER','AGIOOUTRO', STR0119 + " - " + STR0122) // #Ágio Deságio - Outros 

		/*######## PRINCIPAL ########*/       
		oView:AddField( "VIEW_FIELDALG" , oStruNJRE, "NJRUNICO")      // Adiciona o Field com base na estrutura da NJR com os campos especificos
		oView:AddOtherObject( "VIEW_ALGGRIDS" , {|oPanel, oObj| OGA290FLWS(oPanel, oObj)})  // Adiciona o objeto que contem as duas grids de tipos aceitaveis e qualidade do algodão

		oView:CreateHorizontalBox( "ALGODAOFLD" , 20, , , "ALGFOLDER", "ALGPRINCP")
		oView:CreateHorizontalBox( "ALGODAOGRD" , 80, , , "ALGFOLDER", "ALGPRINCP") // Cria um box para as grids de tipos aceitaveis e qualidade do algodão

		oView:SetOwnerView("VIEW_FIELDALG", "ALGODAOFLD")       
		oView:SetOwnerView("VIEW_ALGGRIDS", "ALGODAOGRD")    

		/*****TIPO************/
		//--Field Agio/Desagio
		oView:AddField( "VIEW_TIPOC" , oStruNJRT	, "NJRUNICO")
		//--Grid Tipo
		oView:AddGrid( "VIEW_TIPOT"	 , oStruN7J		, "N7JUNICO")
		//--Grid Cor
		oView:AddGrid( "VIEW_TIPOM"	 , oStruN7G		, "N7GUNICO")		
		//--Grid HVI
		oView:AddGrid( "VIEW_TIPOR"	 , oStruN7F		, "N7FUNICO")	

		oView:CreateHorizontalBox( "PASTA_TIPOC", 20, , , "ALGFOLDER", "AGIOTIPO" ) //Cabecalho
		oView:CreateHorizontalBox( "PASTA_TIPOTM", 50, , , "ALGFOLDER", "AGIOTIPO" ) //Box Tipo - Cor

		oView:CreateVerticalBox( "PASTA_TIPOT", 61, "PASTA_TIPOTM", , "ALGFOLDER", "AGIOTIPO" ) //TIPO
		oView:CreateVerticalBox( "PASTA_TIPOM", 39, "PASTA_TIPOTM", , "ALGFOLDER", "AGIOTIPO" ) //COR

		oView:CreateHorizontalBox( "PASTA_TIPOR", 30, , , "ALGFOLDER", "AGIOTIPO" ) //REGRA

		oView:SetOwnerView("VIEW_TIPOC", "PASTA_TIPOC")		//Cabecalho
		oView:SetOwnerView("VIEW_TIPOT", "PASTA_TIPOT")		//TIPO
		oView:SetOwnerView("VIEW_TIPOM", "PASTA_TIPOM")		//COR
		oView:SetOwnerView("VIEW_TIPOR", "PASTA_TIPOR")		//REGRA

		oView:EnableTitleView( "VIEW_TIPOC", STR0114 )		//"Parâmetros Ágio Deságio"
		oView:EnableTitleView( "VIEW_TIPOT", STR0115 )		//"Descontos por Tipo"
		oView:EnableTitleView( "VIEW_TIPOM", STR0116 )		//"Descontos por Cor"
		oView:EnableTitleView( "VIEW_TIPOR", STR0117 )		//"Regra Aplicação de Desconto Conforme Dados HVI"

		//--Auto Increment 
		oView:AddIncrementField( "VIEW_TIPOT", "N7J_SEQUEN"   )
		oView:AddIncrementField( "VIEW_TIPOR", "N7F_ITEM"   )
		oView:AddIncrementField( "VIEW_TIPOM", "N7G_SEQUEN"   )

		/***** HVI *****/
		oView:CreateHorizontalBox( "PASTA_HVIFLD", 35, , , "ALGFOLDER", "AGIOHVI" )
		oView:CreateHorizontalBox( "PASTA_HVIBOT", 65, , , "ALGFOLDER", "AGIOHVI" )

		oView:CreateVerticalBox( "PASTA_HVIGRD", 100, "PASTA_HVIBOT", , "ALGFOLDER", "AGIOHVI" )

		//--Field Agio/Desagio -- HVI
		oView:AddField( "VIEW_HVIFLD" , oStruNJRH	, "NJRUNICO")
		//--Grid Descontos HVI
		oView:AddGrid( "VIEW_HVIGRD"  , oStruN78H	, "N78HVI")
		oView:SetOwnerView("VIEW_HVIFLD", "PASTA_HVIFLD")		//Cabecalho
		oView:SetOwnerView("VIEW_HVIGRD", "PASTA_HVIGRD")		//GRID
		oView:EnableTitleView("VIEW_HVIFLD", STR0114)	 //"Parâmetros Ágio Deságio"
		oView:EnableTitleView("VIEW_HVIGRD", STR0130)    //"Descontos HVI"

		//--Auto Increment
		oView:AddIncrementField("VIEW_HVIGRD", "N78_SEQUEN")

		/***OUTROS ****/
		oView:CreateHorizontalBox( "PASTA_OUTROC", 25, , , "ALGFOLDER", "AGIOOUTRO" )
		oView:CreateHorizontalBox( "PASTA_OUTROG", 75, , , "ALGFOLDER", "AGIOOUTRO" )

		//--Field Agio/Desagio
		oView:AddField( "VIEW_OUTROC" , oStruNJRO	, "NJRUNICO")
		//--Grid Desconto
		oView:AddGrid( "VIEW_OUTROG"  , oStruN78O	, "N78OUTROS")

		oView:SetOwnerView("VIEW_OUTROC", "PASTA_OUTROC")		//Cabecalho
		oView:SetOwnerView("VIEW_OUTROG", "PASTA_OUTROG")		//TIPO

		oView:EnableTitleView( "VIEW_OUTROC", STR0114 )		//"Parâmetros Ágio Deságio"
		oView:EnableTitleView( "VIEW_OUTROG", STR0123 )		//"Ágio Deságio Outros"

		//--Auto Increment
		oView:AddIncrementField( "VIEW_OUTROG", "N78_SEQUEN"   )

		/* Action definida para diferenciar o evento de deletar da grid N7J, quando é pressionado a tecla Del,
		para quando o DELETE e ocasionado ao adicionar uma nova linha e desfazer a linha retornando */
		oView:SetViewAction( 'DELETELINE', { |oView,cIdView,nNumLine| OGA290EDEL( oView,cIdView,nNumLine ) } )

		// Eventos de troca de linha para replicar nas grids paralelas N7J e N7G
		oView:SetViewProperty( 'VIEW_TIPOT', "CHANGELINE", {{ |oView, cViewID| OGA290CHJ(oView, cViewID) }} )
	EndIf

	//botões de outras ações	
	oView:AddUserButton(STR0080 ,'',{|oView, oButton| OGA290Prc(oView, oButton)}) //"Composição de Preços"
	oView:AddUserButton(STR0089 ,'',{|| OGC003( FwFldGet( "NJR_CODCTR" ) ) } ) 

	oView:SetAfterViewActivate({|oView| OGA290VACT(oView)}) // Método chamado após a ativação da view

	oView:SetCloseOnOk( {||.t.} ) 

Return( oView )

/** {Protheus.doc} OG290VDTAB
Função que valida o campo da tabela de descontos utilizada no contrato

@param:     Nil
@return:    lRetorno - verdadeiro ou falso
@author:    Equipe Agroindustria
@since:     01/01/2015
@Uso:       OGA290 - Contratos
*/
Function OG290VDTAB(oModelNJR, cCampo, xNewValue, xOldValue)
	Local oModel    := FwModelActive()
	Local oModelNJR := oModel:GetModel("NJRUNICO")
	Local lRetorno  := .t.
	Local cTabela   := oModelNJR:GetValue( "NJR_TABELA" )
	Local cCodPro   := oModelNJR:GetValue( "NJR_CODPRO" )
	Local cGrupo    := ""

	IF ! Empty(cTabela)
		dbSelectArea( "NNI" )
		dbSetOrder( 1 )
		If dbSeek( xFilial( "NNI" ) + cTabela ) .AND. .NOT. AGRTPALGOD(cCodPro)
			//para o campo de cod. do produto preenchido
			If !Empty(NNI->( NNI_CODPRO ))              
				If NNI->( NNI_CODPRO ) <> cCodPro
					If !Empty(cCodPro) 
						Help( , , STR0031, , STR0032, 1, 0 )	//"AJUDA"###"Tabela nao cadastrada para este produto."
						lRetorno := .f.
					ElseIf Empty(cCodPro)
						Help( , , STR0031, , STR0094, 1, 0 ) 	//"AJUDA"###"Informar produto compatível com a tabela selecionada."
						lRetorno := .f.
						Return( lRetorno )                  
					EndIf                           
				Else
					If ( NNI->( NNI_DATINI ) > dDataBase .Or. NNI->( NNI_DATFIM ) < dDataBase )
						Help( , , STR0031, , STR0033, 1, 0 )    //"AJUDA"###"Tabela fora da validade."
						lRetorno := .f.
					EndIf
				EndIf
				//para o campo de cod. do produto vazio
			ElseIf Empty(NNI->( NNI_CODPRO ))
				//verifica na tabela de produto pelo grupo se o grupo é existente
				//se grupo não existir apresenta mensagem para informar o grupo         
				If AGRIFDBSEEK("SB1",cCodPro,1,.F.)
					cGrupo := SB1->( B1_GRUPO )
					If NNI->( NNI_PRODGR ) <> cGrupo 
						Help( , , STR0031, , STR0093, 1, 0 ) 	//"Produto não faz parte do grupo da tabela selecionada. Informar produto compatível com a tabela selecionada."#"AJUDA"
						lRetorno := .F.
					ElseIf ( NNI->( NNI_DATINI ) > dDataBase .Or. NNI->( NNI_DATFIM ) < dDataBase )
						Help( , , STR0031, , STR0033, 1, 0 )    //"AJUDA"###"Tabela fora da validade."
						lRetorno := .f.
					EndIf
				Else
					//se produto for vazio, não permitir tabela
					If Empty(cCodPro)
						Help( , , STR0031, , STR0094, 1, 0 ) 	//"AJUDA"###"Informar produto compatível com a tabela selecionada."
						lRetorno := .f.
						Return( lRetorno )
					EndIf                   
				EndIf
			EndIf 
		ElseIf .NOT. AGRTPALGOD(cCodPro)
			Help( , , STR0031, , STR0034, 1, 0 ) 				//"AJUDA"###"Tabela nao cadastrada."
			lRetorno := .f.
		EndIf
	EndIF
Return( lRetorno )

/** {Protheus.doc} ValNNYDATINI
Valida o campo NNY_DATINI e automaticamente preenche NNY_DATFIM

@param:     oField 
@return:    lRetorno - verdadeiro ou falso
@author:    Marlon Richard Trettin
@since:     18/11/2014
@Uso:       OGA280
*/
Static Function ValNNYDATINI( oFldNNY )
	Local lRetorno  := .T.

	If Empty(oFldNNY:GetValue( "NNY_DATFIM" ))  
		oFldNNY:SetValue( "NNY_DATFIM", oFldNNY:GetValue( "NNY_DATINI" ) )
	EndIf

Return( lRetorno )

/** {Protheus.doc} ValPosNN7
Função que valida o gride de dados após a perda do foco ou a confirmação do modelo

@param:     oGride - Gride do modelo de dados
@return:    lRetorno - verdadeiro ou falso
@author:    Equipe Agroindustria
@since:     01/01/2015   Refeito 07/07/2016   Inácio Luiz Kolling
@Uso:       OGA290 - Contratos
*/
Static Function ValPosNN7( oGride )
	If .NOT. IsInCallStack("OGA700")
		If lGeraPrevF .And. FWFLDGET("NJR_MODELO") <> "3" .And. Empty(AGRSOMACOLSM(oGride,{"NN7_VALOR"}))
			If !lGeraPrevF
				Help(,,STR0031,,STR0091,1,0) //"AJUDA"###"É necessário informar ao menos uma quantia no item dos Titulos do Contrato!"
				Return .f.
			Else
				Return .t.
			EndIf	
		EndIf
	EndIf
Return .t.

/*{Protheus.doc} ValPreN7J
(Função de Prá-Validação da Grid de Descontos por Tipo - Folha)
@type function
@author roney.maia
@since 31/05/2017
@version 1.0
@param oGridModel, objeto, (Submodelo da grid N7J)
@param nLine, numérico, (Linha que está sendo validada)
@param cAction, character, (Ação executada na grid)
@param cIDField, character, (Campo acionado)
@param xValue, variável, (Valor contido no campo)
@param xCurrentValue, variável, (Novo valor a ser inserido no campo)
@return ${return}, ${.T. - Validado, .F. - Falso}
*/
Static Function ValPreN7J(oGridModel, nLine, cAction, cIDField, xValue, xCurrentValue)

	Local lRet 		:= .T.
	Local cSoma		:= ""
	Local oModelN7J	:= oGridModel:GetModel():GetModel("N7JUNICO") // Sub Model N7J
	Local oModelN7G	:= oGridModel:GetModel():GetModel("N7GUNICO") // Sub Model N7G

	If cAction == "ADDLINE" // Se Ação for de adicionar linha
		oModelN7G:SetNoInsertLine(.F.) // Habilita a inserção de linhas da grid N7G - Descontos por Cor
		oModelN7G:AddLine(.T.) // Adiciona uma nova linha na grid N7G - Descontos por Cor
		oModelN7G:SetNoInsertLine(.T.) // Desabilita a inserção de linhas da grid N7G - Descontos por Cor
		If ValType(__oViewNJR) != "U" // Validação para realizar o incremento do campo N7G_SEQUEN atraves da view caso ela exista ou não, realizando pelo model
			__oViewNJR:Refresh("VIEW_TIPOM") // Aplica o refresh na grid Desc Tipo - Folha
		Else
			cSoma := Soma1(oModelN7G:GetValue("N7G_SEQUEN",oModelN7G:Length()  - 1))			
			oModelN7G:SetValue("N7G_SEQUEN", cSoma)
		EndIf
		oModelN7G:GoLine(Iif(oGridModel:GetLine() == 1, 1,oGridModel:GetLine() - 1))	
	ElseIf cAction == "DELETE" // Se a Ação for Delete
		oModelN7J:GoLine(nLine) // Posiciona a linha da grid N7J - Descontos por Tipo/Folha
		oModelN7G:GoLine(nLine) // Posiciona a linha da grid N7G - Descontos por Cor, na linha corrente da grid N7J
		If !Empty(oModelN7J:GetValue("N7J_TCRTIP")) // Se contem valor no campo de tipo, então deleta a linha correspondente na grid de Desc Cor, senão, deleta fisicamente
			oModelN7G:DeleteLine(.F., .T.)
		Else	
			oModelN7G:DeleteLine(.T., .T.)
			oModelN7G:GoLine(1)
		EndIf
		If ValType(__oViewNJR) != "U"
			__oViewNJR:Refresh("VIEW_TIPOM") // Aplica o refresh na grid Desc Cor
			__oViewNJR:Refresh("VIEW_TIPOT") // Aplica o refresh na grid Desc Tipo - Folha
		EndIf
	ElseIf cAction == "UNDELETE" // Se a Ação for Undelete
		oModelN7G:GoLine(nLine) // Posiciona na linha correspondente da grid Desc Cor
		oModelN7G:UnDeleteLine() // Aplica o Undelete na linha
		If ValType(__oViewNJR) != "U"
			__oViewNJR:Refresh("VIEW_TIPOM")
			__oViewNJR:Refresh("VIEW_TIPOT")
		EndIf	
	EndIf

Return lRet

/*{Protheus.doc} OGA290EDEL
(Função responsável por separar a lógica de DELETE
da grid N7J Desc Tipo - Folha, Lógica aplicada na função, somente
acionada quando o DELETE for acionado pela tecla Delete)
@type function
@author roney.maia
@since 31/05/2017
@version 1.0
@param oView, objeto, (View Ativa)
@param cIdView, character, (Id da View disparou o evento)
@param nNumLine, numérico, (Numero da linha corrente)
*/
Static Function OGA290EDEL( oView,cIdView,nNumLine )

	Local lRet := .T.
	Local oModelN7J := oView:GetModel():GetModel("N7JUNICO")

	If cIdView $ "VIEW_TIPOT"
		// Se o valor do campo estiver vazio, marcado como deletado e o tamanho da grid maior que 1
		// insere uma nova linha na grid N7G - Desc Cor e marca como deletada.
		If Empty(oModelN7J:GetValue("N7J_TCRTIP")) .AND. oModelN7J:IsDeleted(nNumLine) .AND. oModelN7J:Length() > 1 
			oView:GetModel():GetModel( "N7GUNICO" ):SetNoInsertLine(.F.) 
			oView:GetModel():GetModel("N7GUNICO"):AddLine(.T.)
			oView:GetModel():GetModel( "N7GUNICO" ):SetNoInsertLine(.T.)
			oView:GetModel():GetModel( "N7GUNICO" ):DeleteLine(.F., .T.)

			oView:Refresh("VIEW_TIPOM")
			oView:Refresh("VIEW_TIPOT")	
		EndIf
	EndIf

Return lRet

/*{Protheus.doc} OGA290CHJ
(Função que replica a troca de linha com a grid N7G Desc Cor)
@type function
@author roney.maia
@since 31/05/2017
@version 1.0
@param oView, objeto, (View Ativa)
@param cViewID, character, (Id da View que acionou o evento)
*/
Static Function OGA290CHJ(oView, cViewID)

	Local lRet := .T.

	// Se a Linha for diferente da correspondente, aplica o GoLine e em seguida o Refresh
	If oView:GetModel():GetModel("N7JUNICO"):GetLine() != oView:GetModel():GetModel("N7GUNICO"):GetLine()
		oView:GetModel():GetModel("N7GUNICO"):GoLine(oView:GetModel():GetModel("N7JUNICO"):GetLine())
		oView:Refresh("VIEW_TIPOM")
		oView:Refresh("VIEW_TIPOT")
	EndIf

Return lRet

/** {Protheus.doc} ValPosN7F
Função que valida o gride de dados após a perda do foco ou a confirmação do modelo

@param:     oGride - Gride do modelo de dados
@return:    lRetorno - verdadeiro ou falso
@author:    Equipe Agroindustria
@since:     01/01/2015  
@Uso:       OGA290 - Contratos
*/
Static Function ValPosN7F( oGride ) //Projeto SLC
	Local nLinha    	:= 0
	Local nX        	:= 0
	Local oView	  	:= __oViewNJR
	Local oModel	  	:= oGride:GetModel()
	Local oModelNJRT	:= oModel:GetModel("NJRUNICO")

	/*Validação de valores*/
	nLinha := oGride:GetLine()
	For nX := 1 to oGride:Length()
		If .not. oGride:IsDeleted()
			If !empty(oGride:GetValue('N7F_CAMPO', nX))
				If oModelNJRT:GetValue("NJR_TIPCAL", nX) = "1" //nenhum
					Help(" ",1,"OGA290N7F5") //Para informar uma regra por tipo, é necessário informar uma forma de cálculo.
					OGA290SFLD(FLDALG, FLDALGTTIPO)  
					Return .f.
				EndIf	
			ElseIf Empty(oGride:GetValue("N7F_CAMPO", nX)) .AND. oGride:Length() == nX .AND. oGride:IsUpdated(nX)
				oGride:GoLine(nX)
				oGride:DeleteLine()			
			ElseIf Empty(oGride:GetValue("N7F_CAMPO", nX)) .AND. oGride:IsUpdated(nX)
				Help(" ",1,"OGA290N7F2") //Para informar uma regra, é necessário informar o campo de HVI.
				OGA290SFLD(FLDALG, FLDALGTTIPO)
				Return .F.
			EndIf
		Endif   
	Next nX
	oGride:GoLine( nLinha )

Return .t.

/** {Protheus.doc} ValPosN7J
Função que valida o gride de dados após a perda do foco ou a confirmação do modelo de tipo

@param:     oGride - Gride do modelo de dados
@return:    lRetorno - verdadeiro ou falso
@author:    Equipe Agroindustria
@since:     01/01/2015  
@Uso:       OGA290 - Contratos
*/
Static Function ValPosN7J( oGride )
	Local nLinha    	:= 0
	Local nX        	:= 0
	Local oView	  	:= __oViewNJR
	Local oModel		:= oGride:GetModel()
	Local aFolhasFld	:= FwFormStruct(2, "N7J" , {|cCampos| ALLTRIM(cCampos) = "N7J_FOLHA"}):AFIELDS // Array somente com os campos de FOLHA
	Local oModelNJRT	:= oModel:GetModel("NJRUNICO")
	Local nIt			:= 0
	Local lPercen		:= .F.

	/*Validação de valores*/
	nLinha := oGride:GetLine()
	For nX := 1 to oGride:Length()
		oGride:GoLine( nX )
		nMaxPercen := 0

		if .not. oGride:IsDeleted()
			For nIt := 1 To Len(aFolhasFld) // Realiza a soma dos valores dos campos FOLHA para validar com a porcentagem
				If oGride:GetValue(aFolhasFld[nIt][1]) > 100
					lPercen := .T.
					Exit
				EndIf
			Next nIt
			if !empty(oGride:GetValue('N7J_TCRTIP')) //tipo

				if oModelNJRT:GetValue("NJR_TIPCAL") = "1" //nenhum
					Help(" ",1,"OGA290N781") //Para informar um Ágio Deságio por tipo, é necessário informar uma forma de cálculo.  
					OGA290SFLD(FLDALG, FLDALGTTIPO) 
					Return .f.

				elseif oModelNJRT:GetValue("NJR_TIPCAL") = "3" .AND. lPercen
					Help(" ",1,"OGA290N785") //Para Forma de Cálculo por Porcentagem, o Valor de Cálculo não pode exceder 100%.   
					OGA290SFLD(FLDALG, FLDALGTTIPO)
					Return .f. 
				endif		
			endif 
		endif		
	Next nX
	oGride:GoLine( nLinha )

Return .t.

/** {Protheus.doc} ValPosN78H
Função que valida o gride de dados da aba HVI após a perda do foco ou a confirmação do modelo

@param:     oGride - Gride do modelo de dados
@return:    lRetorno - verdadeiro ou falso
@author:    Equipe Agroindustria
@since:     01/01/2015  
@Uso:       OGA290 - Contratos
*/
Static Function ValPosN78H( oGride ) //Projeto SLC
	Local nLinha    	:= 0
	Local nX        	:= 0
	Local oView	     	:= __oViewNJR
	Local oModel	  	:= oGride:GetModel()
	Local oModelNJRT	:= oModel:GetModel("NJRUNICO")

	/*Validação de valores*/
	nLinha := oGride:GetLine()
	For nX := 1 to oGride:Length()

		If .NOT. oGride:IsDeleted()
			If !Empty(oGride:GetValue('N78_HVIREG', nX))
				If oModelNJRT:GetValue("NJR_HVICAL") = "1" //nenhum
					Help(" ",1,"OGA290N78H1") //Para informar uma regra por hvi, é necessário informar uma forma de cálculo.
					OGA290SFLD(FLDALG, FLDALGHVI)  
					Return .F.
				ElseIf oModelNJRT:GetValue("NJR_HVICAL") = "3" 	
					Help(" ",1,"OGA290N785") //Para Forma de Cálculo por Porcentagem, o Valor de Cálculo não pode exceder 100%.   
					OGA290SFLD(FLDALG, FLDALGHVI) 
					Return .F.
				ElseIf oModelNJRT:GetValue("NJR_HVICAL") = "3" 	
					Help(" ",1,"OGA290N789") //Para Forma de Cálculo por Porcentagem, o Valor de Cálculo não pode ser menor que -100%.   
					OGA290SFLD(FLDALG, FLDALGHVI) 
					Return .F.
				Elseif !OGA290TPDS(oGride:GetValue('N78_HVITIP', nX), oModel:GetModel("N7EUNICO")) //valida os tipos aceitaveis	
					OGA290SFLD(FLDALG, FLDALGHVI) 
					Return .F.
				Endif
			ElseIf Empty(oGride:GetValue("N78_HVICMP", nX)) .AND. oGride:Length() == nX .AND. oGride:IsUpdated(nX)
				oGride:GoLine(nX)
				oGride:DeleteLine()			
			ElseIf Empty(oGride:GetValue("N78_HVICMP", nX)) .AND. oGride:IsUpdated(nX)
				Help(" ",1,"OGA290N7F2") //Para informar uma regra, é necessário informar o campo de HVI.
				OGA290SFLD(FLDALG, FLDALGHVI)
				Return .F.	
			EndIf
		EndIf

	Next nX
	oGride:GoLine( nLinha )

Return .T.

/** {Protheus.doc} ValPosN78O
Função que valida o gride de dados após a perda do foco ou a confirmação do modelo de tipo

@param:     oGride - Gride do modelo de dados
@return:    lRetorno - verdadeiro ou falso
@author:    Equipe Agroindustria
@since:     01/01/2015  
@Uso:       OGA290 - Contratos
*/
Static Function ValPosN78O( oGride ) //Projeto SLC
	Local nLinha    	:= 0
	Local nX        	:= 0
	Local oView	     	:= __oViewNJR
	Local oModel		:= oGride:GetModel()
	Local oModelNJRO	:= oModel:GetModel("NJRUNICO")

	/*Validação de valores*/
	nLinha := oGride:GetLine()
	For nX := 1 to oGride:Length()
		oGride:GoLine( nX )

		if .not. oGride:IsDeleted()
			if !empty(oGride:GetValue('N78_OUTCOD')) //tipo

				if oModelNJRO:GetValue("NJR_OUTCAL") = "1" //nenhum
					Help(" ",1,"OGA290N786") //Para informar um Ágio Deságio por tipo, é necessário informar uma forma de cálculo.  
					OGA290SFLD(FLDALG, FLDALGOUTR) 
					Return .f.
				elseif empty(oGride:GetValue('N78_OUTPON')) 
					Help(" ",1,"OGA290N787") //É obrigatório informar o Vlr do Calculo.  
					OGA290SFLD(FLDALG, FLDALGOUTR) 
					Return .f.
				elseif oModelNJRO:GetValue("NJR_OUTCAL") = "3" .and. oGride:GetValue('N78_OUTPON') > 100 /* Porcentagem */	
					Help(" ",1,"OGA290N785") //Para Forma de Cálculo por Porcentagem, o Valor de Cálculo não pode exceder 100%.   
					OGA290SFLD(FLDALG, FLDALGOUTR) 
					Return .f.
				endif
				//não pode informar uma restrição sem informar o hvi	
			elseif empty(oGride:GetValue('N78_OUTCOD')) .and.  !empty(oGride:GetValue('N78_OUTPON'))
				Help(" ",1,"OGA290N788") //Para informar um Ágio Deságio por tipo, é necessário informar o campo Tipo.  
				OGA290SFLD(FLDALG, FLDALGOUTR) 
				Return .f.
			endif
		endif	

		//Exclui o registro da Tabela de fardos por regra BCI
		If oGride:IsDeleted(nX) 
			OGC080EXFR("", oModelNJRO:GetValue('NJR_CODCTR'), oGride:GetValue('N78_SEQUEN') )
		EndIf
	Next nX
	oGride:GoLine( nLinha )

Return .t.

/** {Protheus.doc} ValPosN7G
Função que valida o gride de dados após a perda do foco ou a confirmação do modelo de tipo

@param:     oGride - Gride do modelo de dados
@return:    lRetorno - verdadeiro ou falso
@author:    Equipe Agroindustria
@since:     01/01/2015  
@Uso:       OGA290 - Contratos
*/
Static Function ValPosN7G( oGride ) //Projeto SLC
	Local nLinha    	:= 0
	Local nX        	:= 0
	Local oView	  	    := __oViewNJR
	Local oModel		:= oGride:GetModel()
	Local oModelNJRT	:= oModel:GetModel("NJRUNICO")
	Local aCorFld		:= FwFormStruct(2, "N7G" , {|cCampos| ALLTRIM(cCampos) = "N7G_COR"}):AFIELDS // ARRAY somente com os CAMPOS COR
	Local nIt			:= 0
	Local lPercen		:= .F.

	/*Validação de valores*/
	nLinha := oGride:GetLine()
	For nX := 1 to oGride:Length()
		oGride:GoLine( nX )
		nMaxPercen := 0

		if .not. oGride:IsDeleted()
			For nIt := 1 To Len(aCorFld) // Realiza a soma dos valores dos campos COR para validar com a porcentagem
				If oGride:GetValue(aCorFld[nIt][1]) > 100
					lPercen := .T.
					Exit
				EndIf
			Next nIt
			if !empty(oGride:GetValue('N7G_TCRTIP')) //tipo

				if oModelNJRT:GetValue("NJR_TIPCAL") = "1" //nenhum
					Help(" ",1,"OGA290N781") //Para informar um Ágio Deságio por tipo, é necessário informar uma forma de cálculo.  
					OGA290SFLD(FLDALG, FLDALGTTIPO) 
					Return .f.
				elseif oModelNJRT:GetValue("NJR_TIPCAL") = "3" .AND. lPercen	
					Help(" ",1,"OGA290N785") //Para Forma de Cálculo por Porcentagem, o Valor de Cálculo não pode exceder 100%.   
					OGA290SFLD(FLDALG, FLDALGTTIPO) 
					Return .f.
				endif
			endif
		endif	

	Next nX
	oGride:GoLine( nLinha )

Return .t.

/*{Protheus.doc} ValPosN7E
(Função de pós validação da grid N7EUNICO)
@type function
@author roney.maia
@since 04/05/2017
@version 1.0
@param oGrid, objeto, (Submodelo da Grid N7EUNICO)
@return ${return}, ${.T. = Validado, .F. = Inválido}
*/
Static Function ValPosN7E(oGrid) //Projeto SLC

	Local lRet 		    := .T.
	Local oModel 		:= oGrid:GetModel() // Obtem o Modelo a partir do submodelo da grid
	Local oModelNJRE 	:= oModel:GetModel("NJRUNICO") // Submodelo do Fields da aba Algodão
	Local cTipAlg		:= AllTrim(oModelNJRE:GetValue("NJR_TIPALG")) // Valor atribuido ao campo da aba algodão
	Local nIt			:= 0
	Local oView		    := __oViewNJR
	Local cTipOpc		:= ""

	//Só permite o preenchimento dos Tipos Aceitáveis se o Tipo Padrão estiver preenchido.	
	If Empty(cTipAlg)
		Help(" ",1,"OGA290CPO1")//"Para preencher o Tipo Aceitável de Algodão o Tipo Padrão não pode estar vazio."
		OGA290SFLD(FLDALG, FLDALGPRINC)
		lRet := .F.
	EndIf 

	If lRet
		For nIt := 1 To oGrid:Length()
			//Se foi preenchido e válido, então valida para que não seja igual ao tipo padrão  
			If AllTrim(oGrid:GetValue("N7E_TIPACE", nIt)) == cTipAlg .AND. !oGrid:isDeleted(nIt)
				Help(" ",1,"OGA290CPO2") //"O Tipo Aceitável de Algodão não pode ser igual ao Tipo Padrão."
				OGA290SFLD(FLDALG, FLDALGPRINC)
				lRet := .F.
				Exit
			EndIf
		Next nIt
	EndIf

	If lRet // Se válido, realiza lógica para popular o campo N7E_TIPACE com os tipo adicionados a grid
		For nIt := 1 To oGrid:Length()
			oGrid:GoLine(nIt)
			If !oGrid:IsDeleted()
				cTipOpc += ALLTRIM(oGrid:GetValue("N7E_TIPACE"))
				If nIt != oGrid:Length()
					cTipOpc += " OU "
				EndIf 
			EndIf
		Next nIt
		oModelNJRE:LoadValue("NJR_TIPACE", cTipOpc) // carrega o campo de tipos opcionais com os tipos da grid
	EndIf

Return lRet

/*{Protheus.doc} ValPosN7H
(Função de pos-validação da Grid N7H)
@type function
@author roney.maia
@since 16/05/2017
@version 1.0
@param oGride, objeto, (FwFormGrid - N7H)
@return ${return}, ${.T. - Validado, .F. - Não Validado}
*/
Static Function ValPosN7H( oGride ) //Projeto SLC

	Local lRet			:= .T.
	Local nX        	:= 0
	Local oView	     	:= __oViewNJR

	/*Validação de valores*/
	For nX := 1 to oGride:Length()

		If !oGride:IsDeleted( nX )

			If !Empty(oGride:GetValue('N7H_CAMPO' , nX))	
				If Empty(oGride:GetValue('N7H_VLRINI', nX)) .OR. Empty(oGride:GetValue('N7H_VLRFIM', nX) )
					Help(" ",1,"OGA290N7F3") //É obrigatório informar o valor Inicial e Final da regra HVI.  
					OGA290SFLD(FLDALG, FLDALGPRINC) 
					Return .F.
				EndIf
				If oGride:GetValue('N7H_VLRINI', nX) > oGride:GetValue('N7H_VLRFIM', nX)
					Help(" ",1,"OGA290N7F6") // # O valor informado no campo ( De ) é maior que o valor informado no campo ( Até )
					OGA290SFLD(FLDALG, FLDALGPRINC) 
					Return .F.
				EndIf
				//não pode informar uma restrição sem informar o hvi	
			ElseIf Empty(oGride:GetValue('N7H_CAMPO', nX)) .AND. ( !Empty(oGride:GetValue('N7H_VLRINI', nX)) .OR. !Empty(oGride:GetValue('N7H_VLRFIM', nX) ))
				Help(" ",1,"OGA290N7F2") //Para informar uma regra, é necessário informar o campo de HVI.  
				OGA290SFLD(FLDALG, FLDALGPRINC) 
				Return .F.
			ElseIf Empty(oGride:GetValue("N7H_CAMPO", nX)) .AND. oGride:Length() == nX .AND. oGride:IsUpdated(nX)
				oGride:GoLine(nX)
				oGride:DeleteLine()			
			ElseIf Empty(oGride:GetValue("N7H_CAMPO", nX)) .AND. oGride:IsUpdated(nX)
				Help(" ",1,"OGA290N7F2") //Para informar uma regra, é necessário informar o campo de HVI.
				OGA290SFLD(FLDALG, FLDALGPRINC)
				Return .F.
			EndIf
		EndIf

	Next nX

Return lRet

/** {Protheus.doc} ValPosNNY
Função que valida o gride de dados após a perda do foco ou a confirmação do modelo

@param:     oGride - Gride do modelo de dados
@return:    lRetorno - verdadeiro ou falso
@author:    Equipe Agroindustria
@since:     01/01/2015  Refeito 07/07/2016   Inácio Luiz Kolling
@Uso:       OGA290 - Contratos
*/
Static Function ValPosNNY( oGride )
	Local oModel	:= oGride:GetModel()
	Local nSomaTot  := AGRSOMACOLSM(oGride,{"NNY_QTDINT"})
	Local nLinha    := 0
	Local nX        := 0

	If FWFLDGET("NJR_MODELO") = "3" .And. Empty(nSomaTot)
		Return .t.
	EndIf	

	If oModel:GetValue( "NJRUNICO", "NJR_QTDCTR" ) <> nSomaTot
		Help( , , STR0031, , STR0036, 1, 0 ) 	//"AJUDA"###"A soma da quantidade nos itens de Cadência do Contrato esta divergente do Contrato!"
		Return .f.
	EndIf
 
	If __lLib1220 //__lLib1220 - proteção fonte SLC
		/*Validação de datas*/
		nLinha := oGride:GetLine()
		For nX := 1 to oGride:Length()
			oGride:GoLine( nX )
	
			if .not. OGA290VTKP( oGride:GetValue('NNY_DTLTKP'),  oGride:GetValue('NNY_DATINI'), "NNY_DTLTKP")      
				Return .f.
			endif
	
			if .not. OGA290VTKP( oGride:GetValue('NNY_DTLFIX'),  oGride:GetValue('NNY_DATINI'), "NNY_DTLFIX")   
				Return .f.
			endif
	
			If oGride:GetValue("NNY_DATINI") > oGride:GetValue("NNY_DATFIM") // Validação de data inicial e final da cadênncia
				Help("", 1, "OGA290CAD00001") // # Data Inicial informada na cadência é superior a Data Final.   
				Return .F.
			EndIf
	
		Next nX
		oGride:GoLine( nLinha )
	EndIf

Return .t.

/** {Protheus.doc} OGA290VTKP
Função que valida as datas de TakeUP e Limite de Fixação

@param:     dtCheck, dtCadem, cCampo
@return:    lRetorno - verdadeiro ou falso
@author:    Equipe Agroindustria
@since:     03/03/2017
@Uso:       OGA290/OGA280/OGA260 - Contratos
*/
Function OGA290VTKP(dtCheck, dtCadem, cCampo)

	if DtoS(dtCheck) >= DtoS(dtCadem)  
		Help( , , STR0031, , STR0110 + IIF(cCampo = "NNY_DTLFIX",STR0111,STR0112) + STR0113, 1, 0 ) 	//"AJUDA"###"A data Limite da Fixação da deve ser menor que a data inicial da Cadência."
		Return .f.
	endif

return .t.

/** {Protheus.doc} VldActveMd
Função que valida a inicialização do modelo de dados

@param:     oModel - Modelo de dados
@param:     nOperation - Opcao escolhida pelo usuario no menu (incluir/alterar/excluir)
@return:    lRetorno - verdadeiro ou falso
@author:    Equipe Agroindustria
@since:     01/01/2015
@Uso:       OGA290 - Contratos
*/
Static Function VldActveMd( oModel, nOperation )
	Local lRetorno  := .t.
	Local nQtdPre   := NJR->( NJR_AUTENT ) + NJR->( NJR_AUTSAI )

	// Validação de assinatura do ctrato
	IF nOperation == MODEL_OPERATION_UPDATE
		If NJR->NJR_STSASS == 'F'
			Help( ,, STR0034,, STR0082, 1, 0 )  //"AJUDA"###"Não é possivel excluir este contrato, pois ja foi confirmado ou esta em execução. Este contrato somente pode ser -Finalizado- ou - Encerrado-."
			lRetorno := .f.
		EndIF
	EndIF

	If nOperation == MODEL_OPERATION_DELETE
		If NJR->( NJR_STATUS ) <> "P" .Or. nQtdPre > 0
			Help( ,, STR0031,, STR0037, 1, 0 ) //"AJUDA"###"Não é possivel excluir este contrato, pois ja foi confirmado ou esta em execução. Este contrato somente pode ser -Finalizado- ou - Encerrado-."
			lRetorno := .f.
		EndIf
	EndIf

Return( lRetorno )

/** {Protheus.doc} /** {Protheus.doc} ActivateMD
Função executada logo apos ativar o modelo de dados
@param:     oModel - Modelo de dados
@param:     nOperation - Opcao escolhida pelo usuario no menu (incluir/alterar/excluir)
@author:    Emerson Coelho
@since:     02/08/16
@Uso:       OGA280 - Contratos
*/
Static Function ActivateMD( oModel, nOperation )
	Local oView			:= __oViewNJR
	Local oModelNJR 	:= oModel:GetModel('NJRUNICO')

	// Tratamento para Contratos Automaticos ( Nao permite Alterar a Cadencia , Nao Mostra Aba Financeiro )
	IF NJR->NJR_MODELO == '3'	// Contrato Automatico
		// --- Para Os Ctratos de Compra que são Automaticos a Cadencia /  Financeiro não pode ser alterado

		If !IsInCallStack("OGX700CTR")
			oModel:GetModel( "NNYUNICO" ):SetNoInsertLine( .t. )
			oModel:GetModel( "NNYUNICO" ):SetNoUpdateLine( .t. )
			oModel:GetModel( "NNYUNICO" ):SetNoDeleteLine( .t. )
		endif

		If oView != NIL    // Para os Contratos de Compra do tipo automatico 
			oView:HideFolder('CTRFOLDER', FLDPREVFIN ,2) 		// Retira a Folder do Financeiro
		EndIF
	EndIF
	// Fim Tratamento para Contratos Automaticos

	//Validação edição de Prev. Entrega Novo Negócio.	
	If ( __lLib1220 .and.  !IsInCallStack("OGX700CTR") .and. !empty(NJR->NJR_CODNGC) .and. !empty(NJR->NJR_VERSAO)) //verifica se tem cod negocio //__lLib1220 - proteção fonte SLC
		//Não permite insert/delete
		oModel:GetModel( "NNYUNICO" ):SetNoInsertLine( .t. )
		oModel:GetModel( "NNYUNICO" ):SetNoDeleteLine( .t. )
	EndIf

Return( .t. )

/** {Protheus.doc} PreModelo
Função que valida o modelo de dados após a confirmação

@param:     oModel - Modelo de dados
@return:    lRetorno - verdadeiro ou falso
@author:    Equipe Agroindustria
@since:     01/01/2015
@Uso:       OGA290 - Contratos de Venda
*/
Static Function PreModelo( oModel )
	Local lRetorno      := .t.
	Local nOperation    := oModel:GetOperation()
	Local cStatus       := oModel:GetValue( "NJRUNICO", "NJR_STATUS" )

	If nOperation == MODEL_OPERATION_UPDATE

		If cStatus $ "F|E"
			Help( , , STR0031, , STR0038, 1, 0 ) //"AJUDA"###"Contrato ja foi Finalizado ou Encerrado! não pode ser alterado."
			lRetorno := .f.
		EndIf

	EndIf
Return( lRetorno )

/** {Protheus.doc} PosModelo
Função que valida o modelo de dados após a confirmação

@param:     oModel - Modelo de dados
@return:    lRetorno - verdadeiro ou falso
@author:    Equipe Agroindustria
@since:     01/01/2015
@Uso:       OGA290 - Contratos de Venda
*/
Static Function PosModelo( oModel )
	Local lContinua     := .T.
	Local nOperation    := oModel:GetOperation()
	Local cCodEnt       := oModel:GetValue( "NJRUNICO", "NJR_CODENT" )
	Local cLojEnt       := oModel:GetValue( "NJRUNICO", "NJR_LOJENT" )
	Local cTipo     	:= oModel:GetValue( "NJRUNICO", "NJR_TIPO" )
	Local cSafra        := oModel:GetValue( "NJRUNICO", "NJR_CODSAF" )
	Local cProd     	:= oModel:GetValue( "NJRUNICO", "NJR_CODPRO" )
	Local aRetblock  	:= {}
	Local cProblema     := ''
	Local cSolucao      := ''
	Local lContinua     := .t.

	If nOperation == MODEL_OPERATION_INSERT 
		//Função para não permitir dois contratos com a mesma entidade e safra [OGA390]
		lContinua := OGA390B(xFilial("NJR"), cCodEnt, cLojEnt, cSafra, cProd, cTipo)		
	EndIf

	If lContinua .AND. nOperation == MODEL_OPERATION_INSERT .OR. nOperation == MODEL_OPERATION_UPDATE

		If __lnewComerc
			if !OGA290VAGD(oModel)
				Return .F.
			Endif	     		
		EndIf

		//Função para validar entidade 
		lContinua := OGA290ENT( cCodEnt, cLojEnt) 

		If lContinua .And. !OGA260CADEN(oModel)
			Return .F.
		EndIf
	EndIf
	
	If ExistBlock ("OG290PREGV")
		aRetblock := ExecBlock ("OG290PREGV", .F., .F.)
		lContinua := aRetblock[1]
		cProblema := aRetblock[2]
		cSolucao  := aRetblock[3]
		If ! lContinua 
			oModel:SetErrorMessage( , , oModel:GetId() , "", "", cProblema,cSolucao, "", "")	
		EndIf
	EndIf

Return(lContinua)

/** {Protheus.doc} GrvModelo
Função que grava o modelo de dados após a confirmação

@param:     oModel - Modelo de dados
@return:    .t. - sempre verdadeiro
@author:    Equipe Agroindustria
@since:     01/01/2015
@Uso:       OGA290 - Contratos
*/
Static Function GrvModelo( oModel )
	Local nOperation    	:= oModel:GetOperation()
	Local cModelo       	:= oModel:GetValue( "NJRUNICO", "NJR_MODELO" )
	Local cTipFix       	:= oModel:GetValue( "NJRUNICO", "NJR_TIPFIX")
	Local oModelNJR 		:= oModel:GetModel( "NJRUNICO" )
	Local cNegocio          := ""
	Local cVersao           := ""

	//proteção de fonte
	if oModel:GetModelStruct("NJRUNICO")[3]:OFORMMODELSTRUCT:HasField("NJR_CODNGC")
		cNegocio  	:= oModel:GetValue( "NJRUNICO", "NJR_CODNGC" )
		cVersao   	:= oModel:GetValue( "NJRUNICO", "NJR_VERSAO" )
	endif

	// Gravar Histórico Automaticamente
	If nOperation == MODEL_OPERATION_INSERT
		AGRGRAVAHIS(,,,,{"NJR",xFilial("NJR")+oModelNJR:Getvalue('NJR_CODCTR'),"3",STR0011}) //Incluir
	elseIf nOperation == MODEL_OPERATION_UPDATE
		AGRGRAVAHIS(,,,,{"NJR",NJR->NJR_FILIAL+NJR->NJR_CODCTR,"4",STR0012}) //Alterar 
		lDelTitFin(NJR->NJR_CODCTR,NJR->NJR_CODENT,NJR->NJR_LOJENT)//exclui as previsões 

	elseIf nOperation == MODEL_OPERATION_DELETE
		AGRGRAVAHIS(,,,,{"NJR",NJR->NJR_FILIAL+NJR->NJR_CODCTR,"5",STR0018}) //Excluir
		lDelTitFin(NJR->NJR_CODCTR,NJR->NJR_CODENT,NJR->NJR_LOJENT)//exclui as previsões 
	Endif

	If nOperation == MODEL_OPERATION_UPDATE
		If cModelo == "1"
			oModel:SetValue( "NJRUNICO", "NJR_MODELO", "2" )
		EndIf
		If .NOT. IsInCallStack("OGC020")
			If cModelo == "2"
				oModel:SetValue( "NJRUNICO", "NJR_STATUS", "P" )
			EndIf
		EndIf	
	EndIf

	If nOperation == MODEL_OPERATION_INSERT .Or. ( nOperation == MODEL_OPERATION_UPDATE .And. oModelNJR:Getvalue('NJR_STATUS')=='P' )
		oModelNJR:LOADVALUE('NJR_QSLFCO', oModelNJR:Getvalue('NJR_QTDCTR') - oModelNJR:Getvalue('NJR_QTSFCO') + oModelNJR:Getvalue('NJR_QTEFCO') )
		oModelNJR:LOADVALUE('NJR_SLDFIS', oModelNJR:Getvalue('NJR_QTDCTR') - oModelNJR:Getvalue('NJR_QTSFIS') + oModelNJR:Getvalue('NJR_QTEFIS') )	

		If cTipFix == "1"
			/*/
			//NN8 - Fixações de Preço do Contrato
			NN8->( dbSetOrder( 1 ) )
			If .Not. NN8->( dbSeek( xFilial( "NN8" ) + oModel:GetValue( "NJRUNICO", "NJR_CODCTR" ) ) )

			If RecLock( "NN8", .t. )
			NN8->( NN8_FILIAL ) := xFilial( "NN8" )
			NN8->( NN8_CODFIX ) := oModel:GetValue( "NJRUNICO", "NJR_CODCTR" )
			NN8->( NN8_ITEM   ) := "001"
			NN8->( NN8_DATA   ) := oModel:GetValue( "NJRUNICO", "NJR_DATA" )
			NN8->( NN8_QTDFIX ) := oModel:GetValue( "NJRUNICO", "NJR_QTDCTR" )
			NN8->( NN8_QTDENT ) := 0
			NN8->( NN8_MOEDA  ) := oModel:GetValue( "NJRUNICO", "NJR_MOEDA" )
			NN8->( NN8_TXMOED ) := 0
			NN8->( NN8_VLRUNI ) := oModel:GetValue( "NJRUNICO", "NJR_VLRUNI" )
			NN8->( NN8_VALTOT ) := oModel:GetValue( "NJRUNICO", "NJR_VLRTOT" )
			NN8->( NN8_STATUS ) := "F"
			NN8->( msUnLock() )
			EndIf

			EndIf
			/*/
		EndIf

	EndIf

	//--<< Inicio Tratamento Composição de Preço >>--
	If  empty(cNegocio) .and. empty(cVersao) .and.  !IsInCallStack("OGC020")  //não se aplica a geração automática do contrato pela negociação (OGA700)
		IF ( nOperation == MODEL_OPERATION_INSERT .OR.  nOperation == MODEL_OPERATION_UPDATE )
			fGrvComPrc( aGrvNKA , nOperation, oModel) //--<< Grava/Atualiza composição de preço >>--
		ElseIF ( nOperation == MODEL_OPERATION_DELETE )
			fDelComPrc(oModel) //--<< Deleta a Composição de Preço >>--
		EndIF
	EndIf
	//--<< Fim    Tratamento Composição de Preço >>-- 
	// Se utilizado o novo modelo de comercialização realiza a transposição de campos dos submodelos NJREUNICO,
	//	NJRTUNICO, NJROUNICO para o submodelo NJRUNICO

	FWFormCommit( oModel )

	If ExistBlock( "OG332APG" )
		ExecBlock( "OG332APG", .f., .f. )
	EndIf


Return( .t. )

/** {Protheus.doc} fTrgFavore
Trigger NN7 contrato de Vendas
@author:    Agro
@since:     15/12/2016
@Uso:       OGA280
*/
Static Function fTrgFavore ( oParModel )
	Local oModel		:= oParModel:GetModel()
	Local oNN7 		    := oModel:GetModel( "NN7UNICO" )
	Local cCliente      := ""

	dbSelectArea("SA1")
	dbSetOrder(1)

	if dbSeek(xFilial('SA1')+oNN7:GetValue( "NN7_CODFAV" )+oNN7:GetValue( "NN7_LOJFAV" ))
		cCliente := SA1->A1_NOME
		oNN7:LoadValue( "NN7_NLJFAV", SA1->A1_NREDUZ)	    
	else
		cCliente := ""
		oNN7:LoadValue( "NN7_NLJFAV", "")			
	endif

Return( cCliente )

/** {Protheus.doc} OGA290C
Rotina para que confirmação do contrato para que o mesmo possa ser utilizado

@param:     Nil
@author:    Equipe Agroindustria
@since:     01/01/2015
@Uso:       SIGAAGR - Originação de Grãos
*/
Function OGA290C( cAlias, nReg, nAcao )
	Local aAreaAtu      := GetArea()
	Local cStatus       := "A"
	Local nQtdAut       := 0
	Local aFina040      := {}
	Local lRetorno      := .T.
	Local lContinua     := .T.
	Local cNegocio      := IIF (__lLib1220 , NJR->NJR_CODNGC, '') //suavizar //__lLib1220 - proteção fonte SLC
	Local cVersao       := IIF (__lLib1220 , NJR->NJR_VERSAO, '') //suavizar //__lLib1220 - proteção fonte SLC
	Local nValor        := 0
	Local cMsg          := ""

	Private lMsErroAuto := .f.

	If cPaisLoc == "PAR" .Or. cPaisLoc == "ARG"
		nValor := NJR->NJR_VLRBAS
	Else
		nValor := NJR->NJR_VLRUNI
	EndIf

	// -- Validações Padrão Antes de Confirmar -- //

	If __lLib1220 .and. NJR->NJR_TIPMER == '2'  //Tipo de Mercado: 1=Interno;2=Externo //__lLib1220 - proteção fonte SLC
		CMsg := fVldNJR1() 
		If !Empty(cMsg)
		 	Help( ,,STR0031,, CMsg, 1, 0 ) 
		 	lRetorno    := .f.
			lContinua   := .f.
		EndIf
	EndIf
	
	IF lContinua
		If NJR->NJR_MODELO = "1"
			Help( ,,STR0031,, STR0039, 1, 0 ) //"AJUDA"###"Pre-Contratos nao podem ser confirmados, altere para Contrato para depois confirmar."
			lRetorno    := .f.
			lContinua   := .f.
		ElseIF .Not. nValor > 0 .and. (cPaisLoc == "BRA" .or. ((cPaisLoc == "PAR" .or. cPaisLoc == "ARG") .and. EMPTY(NJR->NJR_CODIDX))) .and. !(!empty(cNegocio) .and. !empty(cVersao) .and. NJR->NJR_TIPFIX == "2") //validação oga700 - negócios à fixar
			Help( ,,STR0031,, STR0081, 1, 0 ) //"AJUDA"###"Contrato nao pode ser confirmado.Valor unitario invalido. Informe composição de preços."
			lRetorno    := .f.
			lContinua   := .f.
		ElseIf .Not. vTotFinTit( NJR->NJR_CODCTR, NJR->NJR_VLRTOT )   //"A soma das quantias nos itens dos Titulos do Contrato esta divergente do Contrato!"
			lRetorno        := .f.
			lContinua   := .f.
		ElseIf NJR->( NJR_MODELO ) $ "2|3"
			Do Case 
				Case NJR->NJR_STATUS == "P"
				// Não permite confirmar se houver outro contrato Confirmado ou Iniciado com a mesma Entidade e Safra
				lRetorno    := OGA390B(xFilial("NJR"), NJR->NJR_CODENT , NJR->NJR_LOJENT , NJR->NJR_CODSAF, NJR->NJR_CODSAF , NJR->NJR_TIPO )
				lContinua   := lRetorno
				OtherWise
				Help( ,,STR0031,, STR0092 , 1, 0 ) //"AJUDA"###"Somente Contratos com estatus de previstos podem ser Confirmados"
				lRetorno    := .f.
				lContinua   := .f.
			EndCase
		EndIF
	EndIf
	// -- Fim Validações Padrão Antes de Confirmar -- //

	//-- PE para Validações  --//
	IF lContinua .And. ( (ExistBlock("OG290COK")) )
		If (! ExecBlock("OG290COK",.F.,.F.) )
			lContinua   := .F.
			lRetorno    := .F.
		EndIf
	EndIf
	//-------------------------------------//


	IF lContinua
		If NJR->( NJR_MODELO ) $ "2|3" .And. NJR->( NJR_STATUS ) = "P"

			// Não permite confirmar se houver outro contrato Confirmado ou Iniciado com a mesma Entidade e Safra
			//lRetorno := OGA390B(xFilial("NJR"), NJR->( NJR_CODENT ) , NJR->( NJR_LOJENT ) , NJR->( NJR_CODSAF ), NJR->( NJR_CODSAF ) , NJR->( NJR_TIPO ) )
			//if lRetorno = .F.
			//  Return .F.
			//endif

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ A ocorrencia 23 (ACS), verifica se o usuario poder  ou n„o   ³
			//³ efetuar substituicao de titulos provisorios.                      ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IF !ChkPsw( 23 )    
				Help( ,,STR0031,, STR0102 , 1, 0 )
				Return .F.
			EndIf

			//"Deseja realmente confirmar o contrato?"
			If AGRGRAVAHIS(STR0040,"NJR",NJR->NJR_FILIAL+NJR->NJR_CODCTR,"N") = 1

				BEGIN TRANSACTION

					NJ0->( dbSetOrder( 1 ) )
					NJ0->( dbSeek( xFilial( "NJ0" ) + NJR->( NJR_CODENT + NJR_LOJENT ) ) )

					NN7->( dbSetOrder( 1 ) )
					NN7->( dbSeek( xFilial( "NN7" ) + NJR->( NJR_CODCTR ) ) )
					While .Not. NN7->( Eof() ) .And. NN7->( NN7_FILIAL ) = xFilial( "NN7" ) .And. NN7->( NN7_CODCTR ) = NJR->( NJR_CODCTR )
						//--verifica a entidade informada na NN7
						NJ0->( dbSetOrder( 1 ) )
						If NJ0->( dbSeek( xFilial( "NJ0" ) + NN7->( NN7_CODFAV + NN7_LOJFAV ) ) )

							//--SE CODCOMP ESTIVER VAZIO REALIZA A INCLUSAO DO TIT. RECEBER
							If ColumnPos("NN7_CODCOM") == 0 .or. (ColumnPos("NN7_CODCOM") > 0 .and. Empty(NN7->NN7_CODCOM))
								nVlrTit := NN7->( NN7_VALOR )
								nVlrCrz := xMoeda( nVlrTit, NJR->( NJR_MOEDA ), 1, dDataBase)
			
								aFina040 := {}
								aAdd( aFina040, { "E1_PREFIXO" , "CTR"                      , Nil } )
								aAdd( aFina040, { "E1_NUM"     , NJR->( NJR_CODCTR )        , Nil } )
								aAdd( aFina040, { "E1_PARCELA" , NN7->( NN7_PARCEL )        , Nil } )
								aAdd( aFina040, { "E1_TIPO"    , "PR "                      , Nil } )
								aAdd( aFina040, { "E1_CLIENTE" , NJ0->( NJ0_CODCLI ) 		, Nil } )
								aAdd( aFina040, { "E1_LOJA"    , NJ0->( NJ0_LOJCLI ) 		, Nil } )
								aAdd( aFina040, { "E1_EMISSAO" , dDataBase                  , Nil } )
								aAdd( aFina040, { "E1_VENCTO"  , NN7->( NN7_DTVENC )        , Nil } )
								aAdd( aFina040, { "E1_VALOR"   , nVlrTit                    , Nil } )
								aAdd( aFina040, { "E1_MOEDA"   , NJR->( NJR_MOEDA )     	, Nil } )
								aAdd( aFina040, { "E1_VLCRUZ"  , nVlrCrz                    , Nil } )
								aAdd( aFina040, { "E1_HIST"    , STR0042                    , Nil } ) //"Tit. Prov. Ctr. Orig."
			
								aAdd( aFina040, { "E1_ORIGEM"  , "OGA290"                   , Nil } )
								aAdd( aFina040, { "E1_CTROG" , NJR->( NJR_CODCTR )      	, Nil } )
			
								If .Not. Empty(NN7->( NN7_NATURE )) //verifica se possui natureza
									aAdd( aFina040, { "E1_NATUREZ" , NN7->( NN7_NATURE )    , Nil } )
								EndIf
								
								If Val(GetVersao(.F.)) <= 11
									aAdd( aFina040, { "E1_CTROG"   , NJR->( NJR_CODCTR )     , Nil } )
									aAdd( aFina040, { "E1_CODSAF"  , NJR->( NJR_CODSAF )     , Nil } )
								endif
			
								MsExecAuto( { |x,y| Fina040( x, y ) }, aFina040, 3 )
								If lMsErroAuto
									DisarmTransaction()     // Tenho q ter o DisarmTransaction antes do mostraErro, pois enquanto o usuario estiver com tela de erro aberta, todos os regs. stão travados.
									MostraErro()
									lContinua   := .f.
									lRetorno    := .f.
									Return( lRetorno )
									//Exit  Exit Substituido por return, para não cair no DisarmTransaction um pouco mais abaixo
								EndIf
							
							//--SE CODCOMP COM CONTEUDO REALIZA A INCLUSAO DO TIT. PAGAR
							ElseIf ColumnPos("NN7_CODCOM") > 0 .and. !Empty(NN7->NN7_CODCOM)
						
								/** Gera titulos provisórios no financeiro */
								cPrefixo    := PadR( "CTR", TamSX3( "E2_PREFIXO" )[1] )
								cNumero 	:= PadR( NJR->( NJR_CODCTR ), TamSX3( "E2_NUM" )[1] )
								cTipTit    	:= PadR( "PR", TamSX3( "E2_TIPO" )[1] )
								
								nVlrCrz := xMoeda( NN7->( NN7_VALOR ), NJR->( NJR_MOEDA  ), 1, dDataBase )
			
								aFina050 := {}
								aAdd( aFina050, { "E2_PREFIXO" , cPrefixo                   , Nil } )
								aAdd( aFina050, { "E2_NUM"     , cNumero                    , Nil } )
								aAdd( aFina050, { "E2_PARCELA" , NN7->( NN7_PARCEL )        , Nil } )
								aAdd( aFina050, { "E2_TIPO"    , cTipTit                    , Nil } )
								aAdd( aFina050, { "E2_FORNECE" , NJ0->( NJ0_CODFOR ) 		, Nil } )
								aAdd( aFina050, { "E2_LOJA"    , NJ0->( NJ0_LOJFOR ) 		, Nil } )
								aAdd( aFina050, { "E2_EMISSAO" , dDatabase                  , Nil } )
								aAdd( aFina050, { "E2_VENCTO"  , NN7->( NN7_DTVENC )        , Nil } )
								aAdd( aFina050, { "E2_VALOR"   , NN7->( NN7_VALOR  )        , Nil } )
								aAdd( aFina050, { "E2_MOEDA"   , NJR->( NJR_MOEDA  )        , Nil } )
								aAdd( aFina050, { "E2_VLCRUZ"  , nVlrCrz                    , Nil } )
								aAdd( aFina050, { "E2_HIST"    , "Tit. Prov. Ctr. Orig. Compl."    , Nil } ) 	//"Tit. Prov. Ctr. Orig."
								aAdd( aFina050, { "E2_ORIGEM"  , "OGA290"                   , Nil } )
			
								If .Not. Empty(NN7->( NN7_NATURE ))
									aAdd( aFina050, { "E2_NATUREZ" , NN7->( NN7_NATURE )    , Nil } )
								EndIf
								If .Not. Empty(NN7->( NN7_CCD ))
									aAdd( aFina050, { "E2_CCD" , NN7->( NN7_CCD )          	, Nil } )
								EndIf
			
								If Val(GetVersao(.F.)) <= 11
									aAdd( aFina050, { "E2_CTROG"  , cNumero                 , Nil } )
									aAdd( aFina050, { "E2_CODSAF"  , NJR->( NJR_CODSAF )    , Nil } )
								EndIf
			
								MsExecAuto( { |x,y| Fina050( x, y ) }, aFina050, 3 )
								If lMsErroAuto
									MostraErro()
									lContinua := .f.
									Exit
								EndIf																
							EndIf
						EndIF
						NN7->( dbSkip() )
					EndDo

					If lContinua
						If NJR->( NJR_OPEFUT ) = "1"
							If RecLock( "NJR", .f. )
								NJR->( NJR_STATUS ) := "A"
								NJR->( MsUnLock() )
							EndIf
							/*
							BeginSql Alias "QryZ"
							Select
							Count( * ) As Total
							From
							%Table:NNN% NNN, %Table:NJI% NJI, %Table:NJR% NJR
							Where
							NJI.NJI_CODIGO = NNN.NNN_CODIGO And
							NJI.NJI_OPEFUT = %exp:"1"% And
							NJI.%NotDel% And
							NJR.NJR_CODCTR = NNN.NNN_CODCTR And
							NJR.NJR_CODCTR = %exp:NJR->( NJR_CODCTR )% And
							NJR.%NotDel% And
							NNN.%NotDel%
							EndSql
							If QryZ->( Eof() ) .Or. QryZ->( Total ) <= 0
							MsgRun( STR0043, STR0044 , {|| lContinua := GeraNJI( ) } ) //"Gerando Movimento Fiscal..."###"Movimento Fiscal"
							EndIf
							QryZ->( dbCloseArea( ) )
							*/
						EndIf
					EndIf

					If lContinua
						// Atualiza as quantidades autorizadas do contrato
						OGX010QAut()
						//ATUALIZA O FINACEIRO
						If NJR->(NJR_QTSFCO) - NJR->(NJR_QTEFCO)  > 0
							OGA250ATUF(NJR->( NJR_CODCTR ) , NJR->(NJR_QTSFCO) - NJR->(NJR_QTEFCO) , "2")
						Endif
						//END TRANSACTION                   //Colocado aqui para Garantir q os Registros não fique travados se o usuario não sair da Mensagem
						MsgInfo( STR0045, STR0046 ) //"Contrato Confirmado com Sucesso!!!"###"Confirmação do Contrato"
						lRetorno := .t.
					Else
						DisarmTransaction()
						lRetorno := .f.
					EndIf

				END TRANSACTION 
			Else 
				lRetorno := .f.
			EndIf
		Else
			Help( ,,STR0031,, STR0047, 1, 0 ) //"AJUDA"###"Este contrato ja foi confirmado..."
			lRetorno := .f.
		EndIf
	EndIf

	RestArea( aAreaAtu )
Return( lRetorno )


/** {Protheus.doc} GeraNJI

@param:     Nil
@author:    Equipe Agroindustria
@since:     01/01/2015
@Uso:       OG - Originação de Grãos
*/
Static Function GeraNJI( lEstorn, cDocFis )
	Local lRetorno  := .t.
	Local aAreaAtu  := GetArea()
	// Local oMdlNJI   := Nil
	// Local oNJI      := Nil
	// Local oNNN      := Nil

	Default lEstorn := .f.
	Default cDocFis := ""

	/*
	If lEstorn
	NJI->( dbSetOrder( 1 ) )
	NJI->( dbSeek( xFilial( "NJI" ) + cDocFis ) )

	oMdlNJI := FWLoadModel( "OGA240" )
	oMdlNJI:SetOperation( MODEL_OPERATION_DELETE )
	oMdlNJI:Activate()
	Else
	oMdlNJI := FWLoadModel( "OGA240" )
	oMdlNJI:SetOperation( MODEL_OPERATION_INSERT )
	oMdlNJI:Activate()
	oNJI := oMdlNJI:GetModel( "NJIUNICO" )
	oNNN := oMdlNJI:GetModel( "NNNUNICO" )

	oNJI:SetValue( "NJI_MODELO" , "S" )
	oNJI:SetValue( "NJI_TIPO"   , "4" )
	oNJI:SetValue( "NJI_CODENT" , NJR->( NJR_CODENT ) )
	oNJI:SetValue( "NJI_LOJENT" , NJR->( NJR_LOJENT ) )
	oNJI:SetValue( "NJI_TABELA" , NJR->( NJR_TABELA ) )
	oNJI:SetValue( "NJI_OPEFUT" , "1" )

	If NJR->( NJR_OPETRI ) = "1"
	oNJI:SetValue( "NJI_OPETRI" , "1" )
	EndIf

	NNY->( dbSetOrder( 1 ) )
	NNY->( dbSeek( FWxFilial( "NNY" ) + NJR->( NJR_CODCTR ) ) )

	oNNN:SetValue( "NNN_ITEM"   , StrZero( 1, TamSX3( "NNN_ITEM" )[1], TamSX3( "NNN_ITEM" )[2] ) )
	oNNN:SetValue( "NNN_CODCTR" , NJR->( NJR_CODCTR ) )
	oNNN:SetValue( "NNN_QTDFCO" , NJR->( NJR_QTDCTR ) )
	oNNN:SetValue( "NNN_QTDFIS" , NJR->( NJR_QTDCTR ) )
	EndIf

	If oMdlNJI:VldData()
	lRetorno    := oMdlNJI:CommitData()
	Else
	OGX007E( oMdlNJI )
	lRetorno := .f.
	EndIf
	oMdlNJI:DeActivate()
	*/

	RestArea( aAreaAtu )
Return( lRetorno )

/** {Protheus.doc} OGA290E
Rotina para utilizada para encerrar o contrato para que o mesmo nao seja mais movimentado

@param:     Nil
@author:    Equipe Agroindustria
@since:     01/01/2015
@Uso:       SIGAAGR - Originação de Grãos
*/
Function OGA290E( cAlias, nReg, nAcao )
	Local aAreaAtu  := GetArea()

	IF ValCancel() 
		Help(, , STR0031, , STR0096, 1, 0 )
		Return(nil)
	EndIf
	If NJR->( NJR_STATUS ) $ "A|I|P"
		If NJR->( NJR_STATUS) == "P"
			Help( ,,STR0031,, STR0152, 1, 0 ) //"Ajuda"###"Contrato com status 'Previsto' não pode ser cancelado. Somente é permitido a operação de 'Excluir'.
			Return ( Nil )
		EndIf
		If !lGeraPrevF // Validação para anular mesmo sem ter gerado previsão

			If NJR->( NJR_QTEFIS ) = 0 .AND.  NJR->( NJR_QTSFIS )= 0
				//"Deseja realmente encerrar este contrato?"
				If AGRGRAVAHIS(STR0048,"NJR",NJR->NJR_FILIAL+NJR->NJR_CODCTR,"E") = 1
					If RecLock( "NJR", .f. )
						NJR->( NJR_QTDCTR ) := NJR->( NJR_QTSFCO )
						NJR->( NJR_AUTENT ) := NJR->( NJR_QTEFCO )
						NJR->( NJR_AUTSAI ) := NJR->( NJR_QTSFCO )
						msUnLock()
					EndIf

					lDelTitFin(NJR->NJR_CODCTR,NJR->NJR_CODENT,NJR->NJR_LOJENT)//exclui as previsões 

					//////////////////////////
					// Atualiza qtdes do contrato e saldos
					//////////////////////////
					OGX010QTDS("E")

					MsgInfo( STR0049, STR0050 ) //"Contrato Encerrado com Sucesso!!!"###"Encerramento do Contrato"
				Endif
			Else
				Help( ,,STR0031,,STR0068, 1, 0 ) //"Ajuda"#### "Contrato nao pode ser encerrado. Existe saldo de quantidades."
				Return( Nil )
			EndIf

		Else // Sem Previsão Financeira

			If AGRGRAVAHIS(STR0048,"NJR",NJR->NJR_FILIAL+NJR->NJR_CODCTR,"E") = 1
				If RecLock( "NJR", .f. )
					NJR->( NJR_QTDCTR ) := NJR->( NJR_QTSFCO )
					NJR->( NJR_AUTENT ) := NJR->( NJR_QTEFCO )
					NJR->( NJR_AUTSAI ) := NJR->( NJR_QTSFCO )
					msUnLock()
				EndIf

				lDelTitFin(NJR->NJR_CODCTR,NJR->NJR_CODENT,NJR->NJR_LOJENT)//exclui as previsões 

				//////////////////////////
				// Atualiza qtdes do contrato e saldos
				//////////////////////////
				OGX010QTDS("E")

				MsgInfo( STR0049, STR0050 ) //"Contrato Encerrado com Sucesso!!!"###"Encerramento do Contrato"
			EndIf
		EndIf 

	Else
		Help( ,,STR0031,, STR0051, 1, 0 ) //"Ajuda"###"Este contrato não pode ser -Encerrado-, pois ja foi -Finalizado-..."
		Return( Nil )
	EndIf

	RestArea( aAreaAtu )
Return( Nil )

/** {Protheus.doc} OGA290F
Rotina para utilizada para finalizar o contrato para que o mesmo nao seja mais movimentado

@param:     Nil
@author:    Equipe Agroindustria
@since:     01/01/2015
@Uso:       SIGAAGR - Originação de Grãos
*/
Function OGA290F( cAlias, nReg, nAcao )
	Local aAreaAtu  := GetArea()

	If ( NJR->( NJR_STSASS ) = "F" .and. NJR->( NJR_STSEST ) = "F" .and. NJR->( NJR_STSFIS ) = "F" .and. NJR->( NJR_STSFIN ) = "F" .and. NJR->( NJR_STATUS ) $ "I" )
		//"Deseja realmente finalizar este contrato?"
		If AGRGRAVAHIS(STR0084,"NJR",NJR->NJR_FILIAL+NJR->NJR_CODCTR,"F") = 1
			If RecLock( "NJR", .f. )
				NJR->( NJR_STATUS ) := "F"
				msUnLock()
			EndIf
			lDelTitFin(NJR->NJR_CODCTR,NJR->NJR_CODENT,NJR->NJR_LOJENT)//exclui as previsões 
			MsgInfo( STR0052, STR0053 ) //"Contrato Finalizado com Sucesso!!!"###"Finalizacao do Contrato"
		EndIf
	Else
		Help( ,,STR0031,, STR0174, 1, 0 ) //"Ajuda"###"Contrato não pode Finalizado. Verifique o Status do Contrato em Outras Ações."
		Return( Nil )
	EndIf

	RestArea( aAreaAtu )
Return( Nil )


/** {Protheus.doc} OGA290R
Rotina para utilizada para reabrir o contrato para que o mesmo seja movimentado

@param:     Nil
@author:    Equipe Agroindustria
@since:     01/01/2015
@Uso:       SIGAAGR - Originação de Grãos
*/
Function OGA290R( cAlias, nReg, nAcao )
	Local aAreaAtu  := GetArea()
	Local lRetorno    := .T.

	If NJR->( NJR_STATUS ) $ "FE"
		// Não permite reabrir se houver outro contrato Confirmado ou Iniciado com a mesma Entidade e Safra
		lRetorno := OGA390B(xFilial("NJR"), NJR->( NJR_CODENT ) , NJR->( NJR_LOJENT ) , NJR->( NJR_CODSAF ), NJR->( NJR_CODPRO ) , NJR->( NJR_TIPO ) )
		if lRetorno = .F.
			Return .F.
		endif

		BEGIN TRANSACTION

			//"Deseja realmente reabrir este contrato?"
			If AGRGRAVAHIS(STR0055,"NJR",NJR->NJR_FILIAL+NJR->NJR_CODCTR,"B") = 1

				//////////////////////////
				// Atualiza quantidades do contrato de acordo com as aditações / supressões
				//////////////////////////
				OGA335AtuQtd()  

				//////////////////////////
				//Atualiza quantidade do contrato e saldos
				//////////////////////////

				OGX010QTDS("P")// Contrato ja foi finalizado, o titulo foi excluido, então deve voltar a ser previsto, para a geração do mesmo.

				//////////////////////////
				//Atualiza autorizações
				//////////////////////////

				OGX010QAut("P")//Deve atualizar com o Status "P", pois este contrato, como está sendo reaberto, não possui título.

				MsgInfo( STR0056, STR0057 ) //"Contrato Reaberto com Sucesso!!!"###"Reabertura do Contrato"
			EndIf
		END TRANSACTION
	Else
		Help( ,,STR0031,, STR0058, 1, 0 ) //"Ajuda"###"Este contrato não pode ser -Reaberto-, pois não esta -Fechado- ou -Encerrado-..."
		Return( Nil )
	EndIf

	RestArea( aAreaAtu )
Return( Nil )


/** {Protheus.doc} OGA290T
Rotina para replicação de contratos de transferencia entre filiais

@param:     Nil
@author:    Equipe Agroindustria
@since:     01/01/2015
@Uso:       SIGAAGR - Originação de Grãos
*/
Function OGA290T( cAlias, nReg, nAcao )
	Local aAreaAtu      := GetArea()
	Local cNewCtr       := Space( TamSX3( "NJR_CODRPC" )[1] )
	Local nRegNJR       := NJR->( Recno() )
	Local nX            := 0

	If NJR->( NJR_MODELO ) = "1"
		Help( ,,STR0031,, STR0059, 1, 0 ) //"AJUDA"###"Pre-Contratos nao podem ser transferidos, altere para Contrato para depois executar a transferencia."
	Else

		If NJR->( NJR_MODELO ) = "2" .And. NJR->( NJR_STATUS ) = "A" .And. Empty( NJR->( NJR_CODRPC ) )
			//"Deseja realmente criar contrato de transferencia?"
			If AGRGRAVAHIS(STR0060,"NJR",NJR->NJR_FILIAL+NJR->NJR_CODCTR,"O") = 1
				BEGIN TRANSACTION
					/** Gerar contrato de Deposito de 3o. na empresa de destino se for o caso */
					NJ0->( dbSetOrder( 1 ) )
					NJ0->( dbSeek( xFilial( "NJ0" ) + NJR->( NJR_CODENT + NJR_LOJENT ) ) )
					If .Not. Empty( NJ0->( NJ0_CODCRP ) )

						BeginSql Alias 'QryNJ0'
						Select *
						From %table:NJ0% NJ0
						Where NJ0.NJ0_FILIAL = %xFilial:NJ0% And NJ0.NJ0_CODENT = %exp:NJR->( NJR_CODENT )% And NJ0.NJ0_LOJENT = %exp:NJR->( NJR_LOJENT )% And NJ0.%NotDel%
						EndSql
						dbGotop()

						BeginSql Alias 'QryNJR'
						column NJR_DATA As Date

						Select *
						From %table:NJR% NJR
						Where NJR.NJR_FILIAL = %xFilial:NJR% And NJR.NJR_CODCTR = %exp:NJR->( NJR_CODCTR )% And NJR.%NotDel%
						EndSql
						dbGotop()

						BeginSql Alias 'QryNN7'
						column NN7_DTVENC As Date

						Select *
						From %table:NN7% NN7
						Where NN7.NN7_FILIAL = %xFilial:NN7% And NN7.NN7_CODCTR = %exp:NJR->( NJR_CODCTR )% And NN7.%NotDel%
						EndSql
						dbGotop()

						BeginSql Alias 'QryNN8'

						column NN8_DATA   As Date

						Select *
						From %table:NN8% NN8
						Where NN8.NN8_FILIAL = %xFilial:NN8% And NN8.NN8_CODFIX = %exp:NJR->( NJR_CODCTR )% And NN8.%NotDel%
						EndSql
						dbGotop()

						BeginSql Alias 'QryNNY'
						column NNY_DATINI As Date
						column NNY_DATFIM As Date

						Select *
						From %table:NNY% NNY
						Where NNY.NNY_FILIAL = %xFilial:NNY% And NNY.NNY_CODCTR = %exp:NJR->( NJR_CODCTR )% And NNY.%NotDel%
						EndSql
						dbGotop()

						cEmpAntSav := cEmpAnt
						cFilAntSav := cFilAnt

						cNewEmp := Substr( AllTrim( NJ0->( NJ0_CODCRP ) ), 1, 2 )
						cNewFil := Substr( AllTrim( NJ0->( NJ0_CODCRP ) ), 3, 2 )

						SX2->( dbCloseArea( ) )
						NJ0->( dbCloseArea( ) )
						NJR->( dbCloseArea( ) )
						NN7->( dbCloseArea( ) )
						NN8->( dbCloseArea( ) )
						NNY->( dbCloseArea( ) )

						cEmpAnt := cNewEmp
						cFilAnt := cNewFil

						dbSelectArea( "SX2" )

						EmpChangeTable( "NJ0" , cNewEmp , cEmpAntSav , 1 )
						If ( Select( "NJ0" ) == 0 )
							ChkFile( "NJ0" )
						EndIf
						EmpChangeTable( "NJR" , cNewEmp , cEmpAntSav , 1 )
						If ( Select( "NJR" ) == 0 )
							ChkFile( "NJR" )
						EndIf

						EmpChangeTable( "NN7" , cNewEmp , cEmpAntSav , 1 )
						If ( Select( "NN7" ) == 0 )
							ChkFile( "NN7" )
						EndIf

						EmpChangeTable( "NN8" , cNewEmp , cEmpAntSav , 1 )
						If ( Select( "NN8" ) == 0 )
							ChkFile( "NN8" )
						EndIf

						EmpChangeTable( "NNY" , cNewEmp , cEmpAntSav , 1 )
						If ( Select( "NNY" ) == 0 )
							ChkFile( "NNY" )
						EndIf

						NJ0->( dbSetOrder( 5 ) )
						NJ0->( dbSeek( xFilial( "NJ0" ) + cEmpAntSav + cFilAntSav ) )

						cNewCtr := GetSXENum( "NJR", "NJR_CODCTR" )
						ConfirmSX8()

						dbSelectArea( "NJR" )
						If RecLock( "NJR", .t. )
							For nX := 1 to FCount()
								cCampo := FieldName( nX )
								If .Not. Empty( cCampo )
									If Valtype( cCampo ) <> 'M'
										&( "NJR->( " + AllTrim( cCampo ) + " ) := QryNJR->( " + AllTrim( cCampo ) + " )" )
									Endif
								EndIf
							Next nX
							NJR->( NJR_FILIAL ) := xFilial( "NJR" )
							NJR->( NJR_TIPO   ) := "3"
							NJR->( NJR_CODCTR ) := cNewCtr
							NJR->( NJR_CODENT ) := NJ0->( NJ0_CODENT )
							NJR->( NJR_LOJENT ) := NJ0->( NJ0_LOJENT   )                                        
							NJR->( NJR_CODRPC ) := QryNJR->( NJR_CODCTR )
							NJR->( NJR_AUTENT ) := QryNJR->( NJR_AUTENT )
							NJR->( NJR_AUTSAI ) := QryNJR->( NJR_AUTSAI )
							NJR->( NJR_TRANSF ) := "1"
							NJR->( NJR_STATUS ) := "P"
							msUnLock()
						EndIf

						If lGeraPrevF
							While .Not. QryNN7->( Eof() )
								dbSelectArea( "NN7" )
								If RecLock( "NN7", .t. )
									For nX := 1 to FCount()
										cCampo := FieldName( nX )
										If .Not. Empty( cCampo )
											If Valtype( cCampo ) <> 'M'
												&( "NN7->( " + AllTrim( cCampo ) + " ) := QryNN7->( " + AllTrim( cCampo ) + " )" )
											EndIf
										EndIf
									Next nX
									NN7->( NN7_FILIAL ) := xFilial( "NN7" )
									NN7->( NN7_CODCTR ) := cNewCtr
									NN7->(msUnLock())
								EndIf
								QryNN7->( dbSkip() )
							EndDo
						EndIf

						While .Not. QryNN8->( Eof() )
							dbSelectArea( "NN8" )
							If RecLock( "NN8", .t. )
								For nX := 1 to FCount()
									cCampo := FieldName( nX )
									If .Not. Empty( cCampo )
										If Valtype( cCampo ) <> 'M'
											&( "NN8->( " + AllTrim( cCampo ) + " ) := QryNN8->( " + AllTrim( cCampo ) + " )" )
										Endif
									EndIf
								Next nX
								NN8->( NN8_FILIAL ) := xFilial( "NN8" )
								NN8->( NN8_CODFIX ) := cNewCtr
								msUnLock()
							EndIf
							QryNN8->( dbSkip() )
						EndDo

						While .Not. QryNNY->( Eof() )
							dbSelectArea( "NNY" )
							If RecLock( "NNY", .t. )
								For nX := 1 to FCount()
									cCampo := FieldName( nX )
									If .Not. Empty( cCampo )
										If Valtype( cCampo ) <> 'M'
											&( "NNY->( " + AllTrim( cCampo ) + " ) := QryNNY->( " + AllTrim( cCampo ) + " )" )
										Endif
									EndIf
								Next nX
								NNY->( NNY_FILIAL ) := xFilial( "NNY" )
								NNY->( NNY_CODCTR ) := cNewCtr
								msUnLock()
							EndIf
							QryNNY->( dbSkip() )
						EndDo

						cEmpAnt := cEmpAntSav
						cFilAnt := cFilAntSav

						SX2->( dbCloseArea( ) )
						NJ0->( dbCloseArea( ) )
						NJR->( dbCloseArea( ) )
						NN7->( dbCloseArea( ) )
						NN8->( dbCloseArea( ) )
						NNY->( dbCloseArea( ) )

						EmpChangeTable( "NNY" , cEmpAntSav, cNewEmp , 1 )
						If ( Select( "NNY" ) == 0 )
							ChkFile( "NNY" )
						EndIf

						EmpChangeTable( "NN8" , cEmpAntSav, cNewEmp , 1 )
						If ( Select( "NN8" ) == 0 )
							ChkFile( "NN8" )
						EndIf

						EmpChangeTable( "NN7" , cEmpAntSav, cNewEmp , 1 )
						If ( Select( "NN7" ) == 0 )
							ChkFile( "NN7" )
						EndIf

						EmpChangeTable( "NJR" , cEmpAntSav , cNewEmp , 1 )
						If ( Select( "NJR" ) == 0 )
							ChkFile( "NJR" )
						EndIf
						EmpChangeTable( "NJ0" , cEmpAntSav , cNewEmp , 1 )
						If ( Select( "NJ0" ) == 0 )
							ChkFile( "NJ0" )
						EndIf

						QryNJ0->( dbCloseArea( ) )
						QryNJR->( dbCloseArea( ) )
						QryNN7->( dbCloseArea( ) )
						QryNN8->( dbCloseArea( ) )
						QryNNY->( dbCloseArea( ) )

						dbSelectArea( "SX2" )
					EndIf

					NJR->( dbGoto( nRegNJR ) )
					If RecLock( "NJR", .f. )
						NJR->( NJR_TRANSF ) := "1"
						NJR->( NJR_CODRPC ) := cNewCtr
						msUnLock()
					EndIf
					MsgInfo( STR0045, STR0046 ) //"Contrato Confirmado com Sucesso!!!"###"Confirmação do Contrato"
				END TRANSACTION
			EndIf
		Else
			Help( ,,STR0031,, STR0061, 1, 0 ) //"AJUDA"###"Este contrato ja foi movimentado e não pode ser transferido..."
		EndIf
	EndIf

	RestArea( aAreaAtu )
Return( .t. )


/** {Protheus.doc} OGA290V
Rotina para validação do uso do contrato nos campos referentes ao mesmo

@param:     Nil
@author:    Equipe Agroindustria
@since:     01/01/2015
@Uso:       SIGAAGR - Originação de Grãos
*/
Function OGA290V( cCodigo, lPermiss )
	Local lRetorno  := .t.
	Local aAreaAtu  := GetArea()

	If ValType( cCodigo ) == "U"
		cCodigo := &( ReadVar() )
	EndIf

	If ValType( lPermiss ) == "U" .Or. ValType( lPermiss ) <> "L"
		lPermiss := .f.
	EndIf

	dbSelectArea( "NJR" )
	dbSetOrder( 1 )
	If dbSeek( xFilial( "NJR" ) + cCodigo )

		/** se o pre-contrato estiver previsto, e nao for permitido utiliza-lo */
		If NJR->( NJR_MODELO ) = "1" .And. NJR->( NJR_STATUS ) = "P" .And. .Not. lPermiss
			Help( , , STR0031, , STR0062, 1, 0 ) //"AJUDA"###"Nao é permitido o uso de -Pre-Contrato"
			lRetorno := .f.
		EndIf

		/** se o contrato estiver previsto, finalizado ou encerrado nao permite utiliza-lo */
		If NJR->( NJR_MODELO ) = "2" .And. NJR->( NJR_STATUS ) $ "PFE"
			Help( , , STR0031, , STR0063, 1, 0 ) //"AJUDA"###"Status do contrato nao permite movimentacao."
			lRetorno := .f.
		EndIf

	Else
		Help( , , STR0031, , STR0064, 1, 0 ) //"AJUDA"###"Contrato nao localizado na base de dados."
		lRetorno := .f.
	EndIf

	RestArea( aAreaAtu )
Return( lRetorno )

/** {Protheus.doc} OG290VdEn
Função para gatilho de favorecido

@param:     Nil
@author:    Equipe Agroindustria
@since:     12/08/2014
@Uso:       SIGAAGR - Originação de Grãos
*/
Function OG290VdEn(oModelNJR, cCampo, xNewValue, xOldValue) 
	Local aAreaAtu  := GetArea()
	Local lRetorno  := .T.
	Local oModel    := FwModelActive() //oModelNJR:GetModel()
	Local oNJR 		:= oModel:GetModel("NJRUNICO")
	Local oNN7      := oModel:GetModel("NN7UNICO")

	Local cCodEntT  := oNJR:GetValue("NJR_CODENT")
	Local cLojEntT  := oNJR:GetValue("NJR_LOJENT")

	Local nLinha    := 0
	Local nX        := 0

	NJ0->( dbSelectArea("NJ0") )
	NJ0->( dbSetOrder( 1 ) )
	If NJ0->( dbSeek( xFilial( "NJ0" ) + cCodEntT + cLojEntT ) )
		If .NOT. Empty(NJ0->NJ0_CODCLI)
			nLinha := oNN7:GetLine()
			For nX := 1 to oNN7:Length()
				oNN7:GoLine( nX )
				If .Not. oNN7:IsDeleted()
					oModel:LoadValue( "NN7UNICO", "NN7_CODFAV", NJ0->NJ0_CODENT )
					oModel:LoadValue( "NN7UNICO", "NN7_LOJFAV", NJ0->NJ0_LOJENT )
					oModel:LoadValue( "NN7UNICO", "NN7_NOMFAV", NJ0->NJ0_NOME   )	//Posicione( "SA1", 1, xFilial( "SA1" ) + NJ0->( NJ0_CODCLI + NJ0_LOJCLI ), "A1_NOME" ) )
					oModel:LoadValue( "NN7UNICO", "NN7_NLJFAV", NJ0->NJ0_NOMLOJ )	//Posicione( "SA1", 1, xFilial( "SA1" ) + NJ0->( NJ0_CODCLI + NJ0_LOJCLI ), "A1_NREDUZ" ) )
				EndIf
			Next nX
			oNN7:GoLine( nLinha )
		Else
			Help(,,STR0031,,STR0101+cCodEntT+" - "+cLojEntT,1,0) 	//"AJUDA"#"Favorecido não localizado no cadastro de Entidades (NJ0): " 
			lRetorno := .F.    
		EndIf
	EndIf

	RestArea (aAreaAtu)		
Return( lRetorno )

/** {Protheus.doc} OGA290TAA
Função para gatilho de total

@param:     Nil
@author:    Equipe Agroindustria
@since:     12/08/2014
@Uso:       SIGAAGR - Originação de Grãos
*/
Static Function OGA290TAA(oModelNJR, cCampo, xNewValue, xOldValue)

	Local lRetorno  := .T.
	Local oModel        := oModelNJR:GetModel()

	Local nTotal        := oModelNJR:GetValue( "NJR_VLRTOT" )

	oModel:LoadValue( "NN7UNICO", "NN7_VALOR", nTotal )

Return ( lRetorno )

/** {Protheus.doc} oGa290PRC
Rotina para Chamada da função de composicao de precos OGA420
@param:     Nil
@author:    Emerson Coelho
@since:     02/10/2014
@Uso:       SIGAAGR - Originação de Grãos
*/
Function OGA290Prc(oView, oButton)
	Local oModel        := oView:GetModel()
	Local oGridNNY  	:= oModel:GetModel( "NNYUNICO" )
	Local oGridNN7  	:= oModel:GetModel( "NN7UNICO" )
	Local nOperation    := oModel:GetOperation()
	Local aCompPrc  	:= aGrvNKA
	Local cTipoFx       := ''
	Local cNjrCodCtr    := oModel:GetValue( "NJRUNICO", "NJR_CODCTR" )
	Local cProduto  	:= oModel:GetValue( "NJRUNICO", "NJR_CODPRO" )
	Local dDtFixa   	:= dDatabase
	Local nQtfixar      := oModel:GetValue( "NJRUNICO", "NJR_QTDINI" )
	Local cNk7Aplica    := 'V' //Venda
	Local cNjrUm1Pro    := oModel:GetValue( "NJRUNICO", "NJR_UM1PRO" )
	Local cNjrUmPrc     := oModel:GetValue( "NJRUNICO", "NJR_UMPRC" )
	Local nNjrMoeda 	:= oModel:GetValue( "NJRUNICO", "NJR_MOEDA" )
	Local lEditar   	:= IF(nOperation == MODEL_OPERATION_INSERT .or. nOperation == MODEL_OPERATION_UPDATE,.t., .f. )
	Local lTemCmpPrc    := .f.
	Local nX        	:= 0
	Local nLinha        := 0
	Local nNN7Linha		:= 0
	Local nPos			:= 0
	Local nX       		:= 0
	Local nY			:= 0
	Local nCount		:= 0
	Local cItem         := "000"
	Local cParc         := "0"
	Local cNegocio  	:= ""	
	Local cVersao   	:= ""
	Local lAdd          := .F.
	Local lGeraPrev     := .F.	

	//proteção de fonte
	If oModel:GetModelStruct("NJRUNICO")[3]:OFORMMODELSTRUCT:HasField("NJR_CODNGC")
		cNegocio  	:= oModel:GetValue( "NJRUNICO", "NJR_CODNGC" )	
		cVersao   	:= oModel:GetValue( "NJRUNICO", "NJR_VERSAO" )	
	EndIf

	if !empty(cNegocio) .and. !empty(cVersao)   //new method
		OGC050(FwxFilial("NJR"),cNjrCodCtr) //chama somente em visualização
	else //old method

		IF nOperation == MODEL_OPERATION_INSERT
			cTipoFx     := IIF( AllTrim( oModel:GetValue( "NJRUNICO", 'NJR_TIPFIX' )) == '1' , '1' , '0' )  //--<< njr_tipfix (1=Fixo;2=A Fixar),cTipoFix (1=Previsto,2=Firme)
		Else
			cTipoFx     := IIF( AllTrim( NJR->NJR_TIPFIX ) == '1' , '1' , '0' )  //--<< njr_tipfix (1=Fixo;2=A Fixar),cTipoFix (1=Previsto,2=Firme)
		EndIF

		// --<< Verifica se existe a Fixação >>--
		dbSelectArea( "NN8" )
		NN8->( dbSetOrder( 2 ) )  //Contrato + Tipo + Item Fix
		If NN8->(DbSeek(xFilial( "NN8" ) + cNjrCodCtr + cTipoFx  ))
			lTemCmpPrc  := .t.
			dDtFixa     := NN8->NN8_DATA
			dDEntrIni   := NN8->NN8_DATINI
			dDEntrFim   := NN8->NN8_DATFIN
			IF Len ( AGrvNKA )== 0
				aCompPrc    :=oGa420NKAR( cNjrCodCtr , NN8->NN8_ITEMFX ) //--<< Le a NKA e Recebe Retorno do Array com os Dados >>--
			EndIF
			//Se FOR Firme e Possuir Entregas lEditar = falso
			IF NJR->NJR_TIPFIX == '1' .AND. NN8->NN8_QTDENT > 0
				lEditar := .F.
			EndIf       
		EndIF


		If NJR->(ColumnPos("NJR_DATREF")) > 0
			If !Empty(oModel:GetValue( "NJRUNICO", "NJR_DATREF" )) 
				dDtfixa := oModel:GetValue( "NJRUNICO", "NJR_DATREF" ) 
			EndIF
		EndIf

		IF ! lTemCmpPrc  //--<< Ainda não existe Composição de preço >>--
			dDEntrIni := CTOD('//')
			dDEntrFim := CTOD('//')
			nLinha := oGridNNY:GetLine()
			For nX := 1 to oGridNNY:Length()
				oGridNNY:GoLine( nX )
				If .Not. oGridNNY:IsDeleted()
					IF dDEntrIni == CTOD('//') .or. oGridNNY:GetValue( "NNY_DATINI" ) < dDEntrIni
						dDEntrIni := oGridNNY:GetValue( "NNY_DATINI" )
					EndIF
					IF dDEntrFim == CTOD('//') .or. oGridNNY:GetValue( "NNY_DATFIM" ) > dDEntrFim
						dDEntrFim := oGridNNY:GetValue( "NNY_DATFIM" )
					EndIF
				EndIF
			Next nX
			oGridNNY:GoLine( nLinha )

			//Validar se os Campos que são necessarios Para Chamar a função não estão Vazio
			Do Case
				Case Empty( cProduto  )
				Help( , , STR0034, , STR0071 , 1, 0 ) //"AJUDA"###"Informe produto para o Contrato"
				Return (.f.)
				Case Empty( dDEntrIni )
				Help( , , STR0034, , STR0072, 1, 0 ) //"AJUDA"###"Informe Cadencia para o Contrato"
				Return (.f.)
				Case Empty( dDEntrFim )
				Help( , , STR0034, , STR0072, 1, 0 ) //"AJUDA"###"Informe Cadencia para o Contrato"
				Return (.f.)
				Case nQtfixar == 0
				Help( , , STR0034, , STR0073, 1, 0 ) //"AJUDA"###"Informe Qtidade para o Contrato"
				Return (.f.)
				Case Empty( cNjrUm1Pro )
				Help( , , STR0034, , STR0074, 1, 0 ) //"AJUDA"###"Informe Unidade de medida para o Contrato"
				Return (.f.)
				Case Empty( nNjrMoeda  )
				Help( , , STR0034, , STR0075, 1, 0 ) //"AJUDA"###"Informe Moeda do Contrato"
				Return (.f.)
			EndCase
		EndIF

		aCompPrc := OGA420( cNjrCodCtr , cProduto , dDtfixa , dDEntrIni , dDEntrFim , nQtfixar , cNk7Aplica, cNjrUm1Pro,cNjrUmPrc,nNjrMoeda,aCompPrc , lEditar )
		aGrvNKA := aCompPrc
		//--Se permite editar e array maior que zero [contem informações]
		IF lEditar .AND. Len(aCompPrc) > 0
			//-- Limpa toda a GRID 
			For nX := 1 to oGridNN7:Length()
				oGridNN7:GoLine( nX )
				If !oGridNN7:IsDeleted() .And. ColumnPos("NN7_CODCOM") > 0 .and. !Empty(oGridNN7:GetValue("NN7_CODCOM"))
					oGridNN7:DeleteLine()
				EndIf
				If !oGridNN7:IsDeleted()
					cItem	:= oGridNN7:GetValue( "NN7_ITEM" )
					cParc 	:= oGridNN7:GetValue( "NN7_PARCEL" )
				EndIf
			Next nX
	
			nCount++
			oModel:SetValue( "NN7UNICO", "NN7_ITEM"		, StrZero( nCount, TamSX3("NN7_ITEM")[1]) 	)	
			oModel:SetValue( "NN7UNICO", "NN7_PARCEL"	, StrZero( nCount, TamSX3("NN7_PARCEL")[1])	)					
					
			
			
			IF Len ( aCompPrc ) > 0 //--<< Encontro onde está o total no Array  >>--
				nPosTotal := aSCAN( aCompPrc, {|aCompPrc| aCompPrc[07] == "3" })
				IF nPosTotal > 0
					//--<< Atualiza NJR_VLRUNI com o Dado que veio da Composição de preço >>-- 
					oModel:LoadValue( "NJRUNICO", "NJR_VLRUNI", aCompPrc[nPosTotal,11] )        //--<< Pula todas as Validações >>--
					IF cTipoFx == "1" //--<< Se for Fixo , Tenho que Atualizar o Vr. do NJRVLRBAS >>-
						oModel:SetValue( "NJRUNICO", "NJR_VLRBAS", aCompPrc[nPosTotal,11] )
					EndIF
	
					//--<< Calc. Vr Total de acordo com as unidades de medidas (Produto e Contrato)
					//--<< Utilizar NJR_QTDCTR para considerar os aditivo caso houver    
	
					If cPaisLoc == "PAR" .Or. cPaisLoc == "ARG" 
						nVrTotal:= Round(oModel:GetValue( "NJRUNICO", "NJR_QTDCTR" ) * AGRX003(cProduto, oModel:GetValue( "NJRUNICO", "NJR_UMPRC" ), oModel:GetValue( "NJRUNICO", "NJR_VLRBAS" ), 5), TamSX3('NJR_VLRTOT')[2]) 
					Else
						nVrTotal:= Round(oModel:GetValue( "NJRUNICO", "NJR_QTDCTR" ) * AGRX003(cProduto, oModel:GetValue( "NJRUNICO", "NJR_UMPRC" ), oModel:GetValue( "NJRUNICO", "NJR_VLRUNI" ), 10), TamSX3('NJR_VLRTOT')[2]) 
					EndIf
					oModel:LoadValue( "NJRUNICO", "NJR_VLRTOT", nVrTotal )  //--<< Pula todas as Validações >>--
	
					//Parametro MV_AGRO001 = .F. --> gera a previsão financeira 
					If !lGeraPrevF
						oModel:LoadValue( "NN7UNICO", "NN7_VALOR", nVrTotal )     //--<< Atualiza o Total no Grid do financeiro >>---
					Else
						//não gera a previsão financeira
						Return .T.				
					EndIf
				EndIF
			EndIF
			
			
			If MSGYESNO(STR0172 , STR0013) //Confirma a geração de informação de componentes de preço? Confirmar
			
				//--INSERIR LINHA COMPONENTES - JATOBA - RETIRAR COMENTARIO
				For nPos := 1 TO Len(aCompPrc)				
					
					If aCompPrc[nPos][16] <> 0
						DbSelectArea("NK7")		//Tabela de Componentes de Preço
						DbSetOrder(1)			//NK7_FILIAL+NK7_CODCOM
						If DbSeek(xFilial("NK7") + aCompPrc[nPos][3] )
							If ColumnPos("NK7_GERFIN") > 0 .and.  NK7->NK7_GERFIN $ "2|4"
								lGeraPrev := .T.
							Else
								lGeraPrev := .F.
							EndIf
						Else
							lGeraPrev := .T.
						EndIf
						If lGeraPrev// Gera Previsão Financeira quando posicionar na NK7 e para o componente "TOTAL = Bolsa - Componentes"
							If lAdd//Inicializa .F. para não sobrescrever a primeira linha do Grid.									
								oModel:GetModel('NN7UNICO'):AddLine()								
								cItem	:= StrZero(oModel:GetModel('NN7UNICO'):Length(), TamSX3( "NN7_ITEM" )[1])  
								cParc 	:= StrZero(oModel:GetModel('NN7UNICO'):Length(), TamSX3( "NN7_PARCEL" )[1])
							EndIf  
							lAdd := .T.
						
							nValCom := aCompPrc[nPos][16]*nQtfixar		//Vlr unitário do componente * quantidade inicial
									
							oModel:SetValue( "NN7UNICO", "NN7_ITEM"		, cItem)
							oModel:SetValue( "NN7UNICO", "NN7_CODCOM"	, aCompPrc[nPos][3])
							oModel:SetValue( "NN7UNICO", "NN7_ITMCOM"	, aCompPrc[nPos][4])									
							oModel:SetValue( "NN7UNICO", "NN7_PARCEL"	, cParc)
							oModel:SetValue( "NN7UNICO", "NN7_DTVENC"	, dDatabase)
							oModel:SetValue( "NN7UNICO", "NN7_VALOR" 	, nValCom)
							oModel:LoadValue("NN7UNICO", "NN7_CODFAV" 	, NJ0->NJ0_CODCLI)//Favorecido para compra é o Cliente
							oModel:LoadValue("NN7UNICO", "NN7_LOJFAV" 	, NJ0->NJ0_LOJENT)
						EndIf						
					EndIf
				Next nPos			
					
			EndIf
			
			//--Função para gatilho de favorecido
			OG290VdEn()	
		EndIF
	endif
	//--Posiciona na primeira linha da GRID
	oModel:GetModel('NN7UNICO'):GoLine(1)
Return

/** {Protheus.doc} fGrvComPrc
Rotina para gravar a Composicao de Preco apartir do Array AgRVNKA
@param:     AcompPrc ( Array com Itens da Composição de Preço ) , nOperation se é Insercao ou alteração
@author:    Emerson Coelho
@since:     02/10/2014
@Uso:       SIGAAGR - Originação de Grãos
*/
Static Function fGrvComPrc( aCompPRC , nOperation, oModel)
	Local cNjrCodCtr    := oModel:GetValue( "NJRUNICO", "NJR_CODCTR" )
	Local cTipoFx       :=''
	Local cItemFx    :=''
	Local dDtFixa   := dDatabase
	Local nQtfixar      := oModel:GetValue( "NJRUNICO", "NJR_QTDINI" )
	Local nNjrMoeda := oModel:GetValue( "NJRUNICO", "NJR_MOEDA" )
	Local cProduto  := oModel:GetValue( "NJRUNICO", "NJR_CODPRO" )
	Local lRet          := .f.
	Local cAliasQry     := GetNextAlias()
	Local cMsg          :=''
	Local lMudouFix     := IF(! NJR->NJR_TIPFIX = oModel:GetValue( "NJRUNICO","NJR_TIPFIX" ),.T.,.F. ) //--<< Indica que mudou o tipo de Fixação no Contrato >>--
	Local lTemNN8       := .f. //---<< Indica que já existe composição de precos gravada para o Contrato >>--
	Local lTemComPrc    := IF(Len ( aCompPRC ) == 0 ,.f.,.t.) //--<< Indica que foi na Rotina de composição de preco e tme Algo para Gravar >>-
	Local nPosTotal     := 0
	Local nNN8_VLRUNI   := 0

	IF lMudouFix //--<< o Q Esta Gravado não é mais igual ao que está na Tela >>--
		cTipoFx     := IIF( AllTrim( NJR->NJR_TIPFIX ) == '1' , '1' , '0' )                 //--<< njr_tipfix (1=Fixo;2=A Fixar),cTipoFix (1=Previsto,2=Firme)
	Else
		cTipoFx     := IIF( AllTrim( oModel:GetValue( "NJRUNICO", 'NJR_TIPFIX' )) == '1' , '1' , '0' )  //--<< njr_tipfix (1=Fixo;2=A Fixar),cTipoFix (1=Previsto,2=Firme)
	EndIF

	dbSelectArea("NN8")
	NN8->( dbSetOrder(2) )  //Contrato + Tipo + Item Fix
	If NN8->(DbSeek(xFilial("NN8") + cNjrCodCtr + cTipoFx  ))
		dDtFixa         := NN8->NN8_DATA
		dDEntrIni       := NN8->NN8_DATINI
		dDEntrFim       := NN8->NN8_DATFIN
		cItemFx         := NN8->NN8_ITEMFX
		nNN8_VLRUNI := NN8->NN8_VLRUNI
		lTemNN8     := .t.
	EndIF

	If NJR->(ColumnPos("NJR_DATREF")) > 0
		If !Empty(oModel:GetValue( "NJRUNICO", "NJR_DATREF" )) 
			dDtfixa := oModel:GetValue( "NJRUNICO", "NJR_DATREF" ) 
		EndIF
	EndIf

	IF lTemNN8 == .f. .and. lTemComPrc == .t. //--<< Indica que tenho que Gravar NKA Composição de Preço , Encontro o proximo nr. de Fixação >>--
		BeginSql Alias cAliasQry
		SELECT MAX(NN8_ITEMFX) as NN8_ITEMFX
		FROM %Table:NN8% NN8
		WHERE NN8.%notDel%
		AND NN8_FILIAL = %XFilial:NN8%
		AND NN8_CODCTR = %exp:cNjrCodCtr%
		EndSQL

		DbselectArea( cAliasQry )
		( cAliasQry )->( DbGoTop()  )
		If ( cAliasQry )->( !Eof() )
			If !Empty( AllTrim( ( cAliasQry )->NN8_ITEMFX ) )
				cItemFx := Soma1( ( cAliasQry )->NN8_ITEMFX )
			Else
				cItemFx := StrZero( 1, TamSX3( "NN8_ITEMFX" )[1] )
			EndIf
		Else
			cItemFx := StrZero( 1, TamSX3( "NN8_ITEMFX" )[1] )
		EndIf
		( cAliasQry )->( DbCloseArea() )
	EndIF


	IF (lTemComPrc == .t. ) .or. (lTemNN8 == .t. .and. lmudoufix == .t. ) // Se tiver Comp.Preço, ou Entao Se Tem Fixação e o tipo do Contrato foi Mudado
		If lTemComPrc       //Indica q tem Composição de preço então pego os Vrs.Ini da Composição de Preço
			nPosTotal       := aSCAN(aCompPRC, {|aCompPRC| aCompPRC[3] == "TOTAL" }) // Encontro o Valor unitario em 1a Um e 2aUM na composição de preços
			nNN8_VLRUNI     := aCompPrc[ nPosTotal , 11]
		EndIF

		BEGIN TRANSACTION
			dbSelectArea("NN8")
			NN8->( dbSetOrder(1) )  //Contrato + Tipo + Item Fix
			lGrava:= NN8->(DbSeek(xFilial("NN8") + cNjrCodCtr + cItemFx  ))
			RecLock("NN8", !lGrava )
			NN8->NN8_FILIAL     :=  fWxFilial("NN8")
			NN8->NN8_CODCTR     := cNjrCodCtr
			NN8->NN8_ITEMFX     :=  cItemFx
			NN8->NN8_TIPOFX     :=  IIF( AllTrim( oModel:GetValue( "NJRUNICO", 'NJR_TIPFIX' )) == '1' , '1' , '0' )
			If NJR->(ColumnPos("NJR_DATREF")) > 0
				NN8->NN8_DATA   := oModel:GetValue( "NJRUNICO", "NJR_DATA" )
				NN8->NN8_DATREF := oModel:GetValue( "NJRUNICO", "NJR_DATREF" )
			else
				NN8->NN8_DATA       :=  dDtfixa
			EndIf

			NN8->NN8_DATINI     :=  dDEntrIni
			NN8->NN8_DATFIN     :=  dDEntrFim
			NN8->NN8_QTDFIX     :=  nQtfixar
			NN8->NN8_VLRUNI     :=  nNN8_VlrUni
			NN8->NN8_MOEDA 		:=  nNjrMoeda
			NN8->NN8_STATUS     :=  '1'   //-<< Aberto >>--

			If cPaisLoc == "PAR" .Or. cPaisLoc == "ARG"  
				NN8->NN8_TIPO   := oModel:GetValue( "NJRUNICO", 'NJR_TIPO' )
				NN8->NN8_CTRFIX := oModel:GetValue( "NJRUNICO", 'NJR_TIPFIX' )
				NN8->NN8_CODENT := oModel:GetValue( "NJRUNICO", 'NJR_CODENT' )
				NN8->NN8_LOJENT := oModel:GetValue( "NJRUNICO", 'NJR_LOJENT' )
				NN8->NN8_NOMENT := oModel:GetValue( "NJRUNICO", 'NJR_NOMENT' )
				NN8->NN8_NLJENT := oModel:GetValue( "NJRUNICO", 'NJR_NLJENT' )
				NN8->NN8_CODPRO := oModel:GetValue( "NJRUNICO", 'NJR_CODPRO' )
				NN8->NN8_CODSAF := oModel:GetValue( "NJRUNICO", 'NJR_CODSAF' )
				NN8->NN8_UMPRC  := oModel:GetValue( "NJRUNICO", 'NJR_UMPRC' )
			EndIf
			// EnContra Vrs/Vrs.Liquidos Previstos ( retirando os Impostos tipo funrural etc...) --//
			cCodEnt := oModel:GetValue( "NJRUNICO", "NJR_CODENT" )
			cLjaEnt := oModel:GetValue( "NJRUNICO", "NJR_LOJENT" ) 
			cCodPro := oModel:GetValue( "NJRUNICO", "NJR_CODPRO" ) 
			cUM1Pro := oModel:GetValue( "NJRUNICO", "NJR_UM1PRO" ) 
			cUmPrc  := oModel:GetValue( "NJRUNICO", "NJR_UMPRC" ) 
			cTes    := oModel:GetValue( "NJRUNICO", "NJR_TESEST" )
			cTpCtr  := oModel:GetValue( "NJRUNICO", "NJR_TIPO" )
			If TYPE( "NN8_DATREF" ) != "U" .AND. TYPE( "NJR_DATREF" ) != "U" //proteção de fonte   
				NN8->NN8_DATREF  := oModel:GetValue( "NJRUNICO", 'NJR_DATREF' )
				NN8->NN8_DATINI     :=  oModel:GetValue( "NJRUNICO", 'NJR_DATREF' )
				NN8->NN8_DATFIN     :=  oModel:GetValue( "NJRUNICO", 'NJR_DATREF' )
			EndIf
			//nQtdFix = nQtfixar
			//nVlrUNI = NN8_VLRUNI

			aVrSemImps := {}        // Conterá Campo e seu respectivo Vr. Campo  aVrSemImps{{'NN8_VALUNI', nValor}}
			aVrSemImps :=   OG430VrSFx(;
			/*Codigo da entidade */ cCodEnt,;
			/*Loja   da entidade */ cLjaEnt,;
			/*Codigo do produto  */ cCodPro,;
			/*Un.Medida Produto  */ cUM1Pro,;
			/*Un.Medida Preço    */ cUmPrc,;            
			/*TES                */ cTes,;
			/*Qtd a Fiscar       */ nQtfixar,;
			/*Valor un. na Um Prç*/ nNN8_VlrUni,;
			/*Moeda              */ nNJrMoeda,;
			/*Tp Ctrato (2 venda)*/ cTpCtr,;
			/*Data da fixacao)   */ dDtfixa,;
			/*Txa de conversão   */ NJR_TXMOED)

			nPosCpo         :=  ASCAN(aVrSemImps,{|x| x[1] == 'NN8_TXMOED' })
			If nPosCpo > 0  
				NN8->NN8_TXMOED := aVrSemImps[ nPosCpo,2 ]
			EndIF

			nPosCpo         :=  ASCAN(aVrSemImps,{|x| x[1] == 'NN8_VALUNI' })
			If nPosCpo > 0
				NN8->NN8_VALUNI :=  aVrSemImps[ nPosCpo,2 ]
			EndIf 

			nPosCpo         :=  ASCAN(aVrSemImps,{|x| x[1] == 'NN8_VALTOT' })
			If nPosCpo > 0
				NN8->NN8_VALTOT :=  aVrSemImps[ nPosCpo,2 ]         
			EndIf 

			nPosCpo         :=  ASCAN(aVrSemImps,{|x| x[1] == 'NN8_VALLIQ' }) 
			If nPosCpo > 0
				NN8->NN8_VALLIQ :=  aVrSemImps[ nPosCpo,2 ]
			EndIf 

			nPosCpo         :=  ASCAN(aVrSemImps,{|x| x[1] == 'NN8_VALLQT' })
			If nPosCpo > 0
				NN8->NN8_VALLQT :=  aVrSemImps[ nPosCpo,2 ] 
			EndIf 

			nPosCpo         :=  ASCAN(aVrSemImps,{|x| x[1] == 'NN8_VLRTOT' })
			If nPosCpo > 0
				NN8->NN8_VLRTOT :=  aVrSemImps[ nPosCpo,2 ]         
			EndIf 

			nPosCpo         :=  ASCAN(aVrSemImps,{|x| x[1] == 'NN8_VLRLIQ' })
			If nPosCpo > 0
				NN8->NN8_VLRLIQ :=  aVrSemImps[ nPosCpo,2 ]
			EndIf 

			nPosCpo         :=  ASCAN(aVrSemImps,{|x| x[1] == 'NN8_VLRLQT' })
			If nPosCpo > 0
				NN8->NN8_VLRLQT :=  aVrSemImps[ nPosCpo,2 ]
			EndIf 

			// FIM EnContra Vrs/Vrs.Liquidos Previstos ( retirando os Impostos tipo funrural etc...) --//
			NN8->(msUnLock())

			OGA420NKAW( aCompPRC, cItemFx )

		END TRANSACTION

	EndIF

	aGrvNKA := {} //--<< Limpa Array de Composição de Precos >>--
Return

/** {Protheus.doc} fDelComPrc
Rotina Que Deleta a Composição de Preço
@param:     Nil
@author:    Emerson Coelho
@since:     02/10/2014
@Uso:       SIGAAGR - Originação de Grãos
*/
Static Function fDelComPrc(oModel)
	Local cTipoFx       := IIF( AllTrim( oModel:GetValue( "NJRUNICO", 'NJR_TIPFIX' )) == '1' , '1' , '0' )  //--<< njr_tipfix (1=Fixo;2=A Fixar),cTipoFix (1=Previsto,2=Firme)
	Local cNjrCodCtr    := oModel:GetValue( "NJRUNICO", "NJR_CODCTR" )
	Local cItemFx       :=''
	Local lRet          :=.t.
	Local lDelNN8       :=.f.

	oMdlNN8 := FWLoadModel( "OGA430F" )
	dbSelectArea("NN8")
	NN8->( dbSetOrder(2) )  //Contrato + Tipo + Item Fix
	If NN8->(DbSeek(xFilial("NN8") + cNjrCodCtr + cTipoFx  ))
		dDtFixa     := NN8->NN8_DATA
		dDEntrIni   := NN8->NN8_DATINI
		dDEntrFim   := NN8->NN8_DATFIN
		cItemFx := NN8->NN8_ITEMFX
		oMdlNN8:SetOperation( MODEL_OPERATION_DELETE )
		lDelNN8 := .t.
	ENDIF

	If NJR->(ColumnPos("NJR_DATREF")) > 0
		If !Empty(oModel:GetValue( "NJRUNICO", "NJR_DATREF" )) 
			dDtfixa := oModel:GetValue( "NJRUNICO", "NJR_DATREF" )
		EndIF
	EndIf

	IF lDelNN8
		oMdlNN8:Activate()

		If (    lRet:=oMdlNN8:VldData() )
			OGA420NKAD( cNjrCodCtr, cItemFx ) //--<< Exclui a NKA >>--

			oMdlNN8:CommitData()
		Else
			cMsg := oMdlNN8:GetErrorMessage()[6]
			Help( ,, STR0034,,cMsg, 1, 0 ) //"Ajuda"
		EndIf
		oMdlNN8:DeActivate()
	EndIF

	aGrvNKA := {} //--<< Limpa Array de Composição de Precos >>--
Return

/** {Protheus.doc} OG290VDTFX
Rotina para validação do Campo tipo de Fixação
@param:     Nil
@author:    Emerson Coelho
@since:     020/10/2014
@Uso:       SIGAAGR - Originação de Grãos
*/
Function OG290VDTFX(nOpcao, oModelNJR, cCampo, xNewValue, xOldValue)
	Local oModel        := oModelNJR:GetModel()
	Local aSaveArea     := GetArea()
	Local aAreaNN8      := NN8->(GetArea())
	Local lRetorno      := .t.
	Local cTipoFx       := IIF( AllTrim( NJR->NJR_TIPFIX ) == '1' , '1' , '0' )  //--<< njr_tipfix (1=Fixo;2=A Fixar),cTipoFix (1=Previsto,2=Firme)
	Local cNjrCodCtr    := oModelNJR:GetValue( "NJR_CODCTR" )
	Local nOperation    := oModel:GetOperation()

	IF ! NJR->NJR_TIPFIX = oModelNJR:GetValue( "NJR_TIPFIX" ) .and. nOperation == MODEL_OPERATION_UPDATE .AND. nOpcao == '1'
		DbSelectArea("NN8")
		NN8->( dbSetOrder(2) )  //Contrato + Tipo + Item Fix
		If NN8->(DbSeek(xFilial("NN8") + cNjrCodCtr + cTipoFx  ))
			Do Case
				Case NJR->NJR_TIPFIX == '1'
				Help( , , STR0034, , STR0076, 1, 0 ) //'Contrato já possui fixação de preços como Firme, mudando o tipo de fixação para A Fixar , a mesma será Gravada Como Prevista'
				Case NJR->NJR_TIPFIX == '2'
				Help( , , STR0034, , STR0077, 1, 0 ) //"AJUDA"###'Contrato já possui fixação de preços como Prevista, mudando o tipo de fixação para Fixo, a mesma será Gravada Como Firme'
			EndCase
		EndIF
	ElseIf nOpcao == '2'	//trata o WHEN do campo
		DbSelectArea("NN8")
		NN8->( dbSetOrder(2) )  //Contrato + Tipo + Item Fix
		If NN8->(DbSeek(xFilial("NN8") + cNjrCodCtr + cTipoFx  ))
			If NJR->NJR_TIPFIX == '1' .AND. NN8->NN8_QTDENT > 0
				lRetorno := .F.
			EndIf 
		EndIF

		//tratamento novo negócio
		If lRetorno
			lRetorno := OGA290NGCW()
		EndIf

	EndIF

	RestArea( aAreaNN8 )
	RestArea( aSaveArea )

Return ( lRetorno )

/** {Protheus.doc} OG290VDPRO
Função que Valida o produto, Verifica se é um Produto Valido e se o mesmo possui
UM. de Preço Cadastrada.
@param  :   nIL
Retorno :  .t. ou .f. Indicando que o produto está ok. 
@author :   Emerson Coelho
@since  :   02/10/2014
@Uso    :       SIGAAGR - Originação de Grãos
*/
Function OG290VDPRO(oModelNJR, cCampo, xNewValue, xOldValue)
	Local oModel    := FWModelActive() //oModelNJR:GetModel()
	Local oView	  := __oViewNJR
	Local cProduto  := oModelNJR:GetValue( "NJR_CODPRO" )
	Local cTabela   := oModelNJR:GetValue( "NJR_TABELA" )
	Local cUmPreco  := AgrUmPrc ( cProduto )
	Local lRet      := .t.
	Local lValProd  := .F.
	Local nIt		  := 0 // Iterador e numero da aba localizada no for
	Local nFoundAlg := .F.

	If __lLib1220 .and. AGRTPALGOD(cProduto)  //__lLib1220 - proteção fonte SLC
		oModelNJR:LoadValue("NJR_TABELA" , "")
	EndIf

	IF ! ExistCpo('SB1', cProduto )
		Help( , , STR0034, , STR0078, 1, 0 ) //"AJUDA"###"Produto nao cadastrado."
		lRet :=.F.
	ElseIF Empty(cUmPreco)
		If __lLib1220 //__lLib1220 - proteção fonte SLC
			Help('',1,"OGA290UMPRC") //"AJUDA"###"Produto nao possui UM.Preço."
		Else
			//sustentação validar
			Help( , , STR0034, , STR0079, 1, 0 ) //"AJUDA"###"Produto nao possui UM.Preço."
		EndIf
		lRet := .F.
	ElseIF !Empty(cProduto) .and. !Empty(cTabela) .AND. .NOT. AGRTPALGOD(cProduto) // Validando o produto contra Tabela de Classif.
		lRet := OG290VDTAB() 
	ElseIf	ValType(oView) != 'U' .AND. __lnewComerc // Validação para Habilitar a Aba de algodao dependendo o produto inserido
		If  lValProd := Iif(.NOT.Empty(cProduto), AGRTPALGOD(cProduto),.F.) // Verifica o tipo de comodities do produto
			oView:SelectFolder('CTRFOLDER', FLDALGODAO, 2) // Habilita a aba Algodão
			oView:SelectFolder('CTRFOLDER', FLDPRINCIP, 2) // Seleciona de volta a aba Principal
		ElseIf __lnewComerc // Remove da view a aba algodão caso o produto não atenda ao tipo de comodities algodão, e seta os valids de campo no model
			oView:HideFolder('CTRFOLDER', FLDALGODAO, 2) // Esconde a aba Algodão
			oView:SelectFolder('CTRFOLDER', FLDPRINCIP, 2) // Seleciona a aba Principal
			oModel:GetModel("NJRUNICO"):GetStruct():SetProperty( "NJR_TKPFIS", MODEL_FIELD_VALID, {|| Iif(.NOT.Empty(M->NJR_CODPRO), AGRTPALGOD(M->NJR_CODPRO),.F.)})
			oModel:GetModel("NJRUNICO"):GetStruct():SetProperty( "NJR_TIPALG", MODEL_FIELD_VALID, {|| Iif(.NOT.Empty(M->NJR_CODPRO), AGRTPALGOD(M->NJR_CODPRO),.F.)})
			oModel:GetModel("NJRUNICO"):GetStruct():SetProperty( "NJR_TOLENT", MODEL_FIELD_VALID, {|| Iif(.NOT.Empty(M->NJR_CODPRO), AGRTPALGOD(M->NJR_CODPRO),.F.)})
		EndIf	   
	EndIF

	If lRet
		oModelNJR:LoadValue( "NJR_UMPRC" , cUmPreco )
	EndIf 
Return( lRet )

/** {Protheus.doc} OGA290nCopy
Função Que pega todos os campos do modelo e retorna-os em array unidimensional

@param:     oModel      Objeto de Model do MVC
@return:    aFldNoCopy      := {,} // Array Com os Campos do modelo de dados passado
@author:    Emerson Coelho
@since:     14/11/2014
@Uso:       OGA280 - Contrato de compra
*/
Function OGA290nCopy( oModel )
	Local nX    := 1
	Local aFieldsAux        := oModel:GetStruct():aFields
	aFldNoCopy          := {}
	for nX:=1 to len( aFieldsAux ) Step 1
		aAdd(aFldNoCopy , aFieldsAux [nX , 3] )
	nExt
Return aFldNoCopy

/** {Protheus.doc} OGA290CpGr
Função para eliminar linhas do Grid na função cópia
@param:     oObj      - Grid do modelo de dados
lCopia    - Informa se é função Cópia 
@return:    aLoadGrid - Array com os valores do objeto
@author:    Niara Caetano
@since:     06/10/2018
@Uso:       OGA290 - Contratos
*/
Static Function OGA290CpGr(oObj,lCopia) 
	Local aLoadGrid := {}
	Local nLgTam	:= 0
	Local nX 		:= 0

	If lCopia 
		aLoadGrid := FormLoadGrid(oObj, .T.) // faz a carga de dados 
		nLgTam 	  := Len(aLoadGrid)  

		For nX := 1 To Len(aLoadGrid)
			If nX > 1                        //se houver mais de uma linha na grid, elimina essas linhas				
				aDel(aLoadGrid, nLgTam)      //remove linha da grid
				aSize(aLoadGrid, --nLgTam)
			EndIf
		Next
	Else
		aLoadGrid := FormLoadGrid(oObj, .F.)
	EndIf

Return aLoadGrid

/** {Protheus.doc} VNJRQTDINI
Função para gatilho Levando a Qtd. para a Cadencia NNY_QTDINT

@param:     Nil
@author:    Equipe Agroindustria
@since:     12/08/2014
@Uso:       SIGAAGR - Originação de Grãos
*/
Function VNJRQTDINI()
	Local lRetorno  := .T.
	Local oModel    := FwModelActive()
	Local oModelNJR := oModel:GetModel( "NJRUNICO" )    
	Local nQtd      := oModelNJR:GetValue( "NJR_QTDINI" )

	oModel:LoadValue( "NNYUNICO", "NNY_QTDINT", nQtd )

Return ( lRetorno )

/** {Protheus.doc} OGA290HIS
Descrição: Mostra em tela de Historico do contrato

@param:     Nil
@author:    Gilson Venturi
@since:     31/03/2015
@Uso:       OGA290 
*/
Function OGA290HIS()
	Local cChaveI := "NJR->("+Alltrim(AGRSEEKDIC("SIX","NJR1",1,"CHAVE"))+")"
	Local cChaveA := &(cChaveI)+Space(Len(NK9->NK9_CHAVE)-Len(&cChaveI))

	AGRHISTTABE("NJR",cChaveA)
Return

/** {Protheus.doc} lDelTitFin
Descrição: Exclui Titulo Financeiro

@param:     Nil
@author:    Vinicius Becher Pagung
@since:     15/04/2015
@Uso:       OGA290 
*/
Static Function lDelTitFin(cCtrDoc, cCodEnt, cLojEnt)
	Local   lContinua   := .t.
	Private lMsErroAuto := .f.

	NJ0->( dbSetOrder( 1 ) )
	NJ0->( dbSeek( xFilial( "NJ0" ) + cCodEnt + cLojEnt ) )

	/** Gera titulos provisórios no financeiro */
	cPrefixo    := "CTR"
	cNumero     := PadR( cCtrDoc, TamSX3( "E2_NUM" )[1] )
	cTipTit     := "PR "

	NN7->( dbSetOrder( 1 ) )
	NN7->( dbSeek( xFilial( "NN7" ) + cCtrDoc ) )
	While .Not. NN7->( Eof() ) .And. NN7->( NN7_FILIAL ) = xFilial( "NN7" ) .And. NN7->( NN7_CODCTR ) = cCtrDoc
				
		If  ColumnPos("NN7_CODCOM") == 0 .or. (ColumnPos("NN7_CODCOM") > 0 .and. Empty(NN7->NN7_CODCOM))
			NJ0->( dbSetOrder( 1 ) )
			NJ0->( dbSeek( xFilial( "NJ0" ) + cCodEnt + cLojEnt ) )

			cE1_PARC := PADR(Alltrim(NN7->NN7_PARCEL),TAMSX3('E1_PARCELA')[1])      
			aFina040 := {}
	
			dbSelectArea( "SE1" )
			dbSetOrder( 2 )
			If dbSeek( xFilial( "SE1" ) + NJ0->( NJ0_CODCLI ) + NJ0->( NJ0_LOJCLI ) + cPrefixo + cNumero + cE1_PARC + cTipTit)
	
				aAdd( aFina040, { "E1_PREFIXO" , cPrefixo                   , Nil } )
				aAdd( aFina040, { "E1_NUM"     , cNumero                    , Nil } )
				aAdd( aFina040, { "E1_PARCELA" , cE1_PARC                   , Nil } )
				aAdd( aFina040, { "E1_TIPO"    , cTipTit                    , Nil } )
				aAdd( aFina040, { "E1_CLIENTE" , NJ0->( NJ0_CODCLI ), Nil})
				aAdd( aFina040, { "E1_LOJA"    , NJ0->( NJ0_LOJCLI ), Nil})
	
				MsExecAuto( { |x,y| Fina040( x, y ) }, aFina040, 5 )
	
				If lMsErroAuto
					MostraErro()
					lContinua := .f.
					Exit
				EndIf
			endif  
		
		ElseIf ColumnPos("NN7_CODCOM") > 0 .and. !Empty(NN7->NN7_CODCOM)
			NJ0->( dbSetOrder( 1 ) )
			NJ0->( dbSeek( xFilial( "NJ0" ) + NN7->NN7_CODFAV + NN7->NN7_LOJFAV ) )
						
			cE2Parcel := PadR(Alltrim(NN7->NN7_PARCEL), TamSX3( "E2_PARCELA" )[1] )
	
			/*Verifica a existencia de titulo**/
			dbSelectArea( "SE2" )
			dbSetOrder( 1 )
			//If dbSeek( xFilial( "SE2" ) + cPrefixo + cNumero + NN7->( NN7_PARCEL ) + cTipTit +  NJ0->( NJ0_CODFOR ) + NJ0->( NJ0_LOJFOR )  )
			If dbSeek( xFilial( "SE2" ) + cPrefixo + cNumero + cE2Parcel + cTipTit +  NJ0->( NJ0_CODFOR ) + NJ0->( NJ0_LOJFOR )  )
				aFina050 := {}
	
				aAdd( aFina050, { "E2_FILAIL" ,  SE2->E2_FILIAL             , Nil } )
				aAdd( aFina050, { "E2_PREFIXO" , SE2->E2_PREFIXO            , Nil } )
				aAdd( aFina050, { "E2_NUM"     , SE2->E2_NUM                , Nil } )
				aAdd( aFina050, { "E2_PARCELA" , SE2->E2_PARCELA            , Nil } )
				aAdd( aFina050, { "E2_TIPO"    , SE2->E2_TIPO               , Nil } )
				aAdd( aFina050, { "E2_FORNECE" , SE2->E2_FORNECE            , Nil } )
				aAdd( aFina050, { "E2_LOJA"    , SE2->E2_LOJA               , Nil } )
	
				MSExecAuto({|x,y,z| fina050(x,y,z)},aFina050,,5)
				If lMsErroAuto
					MostraErro()
					lContinua := .f.
					Exit
				EndIf
	
			Endif		
		EndIf
		
		NN7->( dbSkip() )
	EndDo
Return(.t.)

/** {Protheus.doc} vTotFinTit
Descrição: Verifica se o total dos titulos do financeiro e o valor total do contrato
@param:     Nil
@author:    Agroindustria
@since:     09/10/2015
@Uso:       OGA290 
*/
Static Function vTotFinTit(cCodCtr, vVrlCtr)
	Local cAliasNN7 := GetNextAlias()
	Local lReturn   := .f.

	If lGeraPrevF //Validação para confirmar contrato sem valor e previsão

		lReturn := .t.

	Else

		cQuery := "SELECT SUM(NN7_VALOR) AS NN7_VALOR "
		cQuery +=  " FROM " + RETSQLNAME('NN7') + ' NN7 '
		cQuery += " WHERE NN7.NN7_FILIAL = '"+ fWxFilial('NN7') + "'"
		cQuery +=   " AND NN7.NN7_CODCTR = '"+ cCodCtr + "'"
		cQuery +=   " AND NN7.NN7_CODCOM = 'TOTAL'"
		cQuery +=   " AND NN7.NN7_ITMCOM = ' '"	
		cQuery +=   " AND NN7.D_E_L_E_T_ = ' '"	
		
		if ColumnPos("NN7_CODCOM") > 0
			cQuery +=   " AND NN7.NN7_CODCOM = ' '"
		endif
		
		cQuery += " GROUP BY NN7_FILIAL, NN7_CODCTR"
		cQuery := ChangeQuery(cQuery)
	
		If Select(cAliasNN7) != 0
			(cAliasNN7)->(dbCloseArea())
		EndIf
		dbUseArea(.T.,"TOPCONN",TCGenQry(,,cQuery),cAliasNN7,.F.,.T.)
	
		dbSelectArea(cAliasNN7)
		(cAliasNN7)->(DbGoTop())
		If (cAliasNN7)->( !Eof() )
			if vVrlCtr == (cAliasNN7)->NN7_VALOR
				lReturn := .T.
			endif    
		Endif

		(cAliasNN7)->( dbCloseArea() )

	EndIf

	If !lReturn .and. vVrlCtr > 0
		Help( , , STR0034, , STR0035, 1, 0 ) //"AJUDA"###""A soma das quantias nos itens dos Titulos do Contrato esta divergente do Contrato!""
		lReturn := .f.
	Else
		lReturn := .t.	//recoloca para quando for novos negócios
	EndIf
Return (lReturn)

/** {Protheus.doc} vParPrvNN7
Descrição:  Valida o valor informado da parcela
@param:     Nil
@author:    Agroindustria
@since:     31/03/2015
@Uso:       OGA280 
*/
static function vParPrvNN7(oFields)
	Local lRetorno  := .T.
	Local nParc     := oFields:GetValue( "NN7_PARCEL" )

	if empty(nParc)       
		lRetorno := .f.
	endif
Return ( lRetorno )

/** {Protheus.doc} vLojFavNN7
Descrição:  Valida o valor informado na loja da antecipação
@param:     Nil
@author:    Agroindustria
@since:     31/03/2015
@Uso:       OGA280 
*/
static function vLojFavNN7(oFields)
	Local lRetorno  := .T.

	dbSelectArea("SA1")
	dbSetOrder(1)
	if .not.  dbSeek(xFilial('SA1')+oFields:GetValue( "NN7_CODFAV" )+oFields:GetValue( "NN7_LOJFAV" ))
		lRetorno := .f.
	endif
Return ( lRetorno )

/** {Protheus.doc} OG290VDVin
Descrição:  Valida a Quantidade da Cadência Vinculada
@param:     Nil
@author:    Vinicius Pagung
@since:     22/12/2015
@Uso:       OGA280 
*/
Function OG290VDVin(oModelNJR, cCampo, xNewValue, xOldValue)
	Local lRetorno  := .T.
	Local oModel    := FwModelActive()
	Local oModelNNY := oModel:GetModel( "NNYUNICO" )
	Local nValor    := oModelNNY:GetValue( "NNY_QTDINT" )
	Local cCodCtr   := FWFLDGET('NJR_CODCTR')
	Local nQtalocada:= 0
	Local cTpCtrato := ''

	//-- Verifico se  o item do Ctrato de parceria pode ser deletado;
	IF FWFLDGET('NJR_TIPO') == '1'
		cTpCtrato := '2'//Contrato de compra
	ElseIf FWFLDGET('NJR_TIPO') == '2'
		cTpCtrato := '1'//contrato de venda
	EndIf
	nQtalocada := OG285CTRV(cCodCtr,FWFLDGET('NNY_ITEM'), FWFLDGET('NNY_QTDINT'), cTpCtrato)

	If nValor < nQtalocada 
		Help( ,,STR0034,, STR0095 , 1, 0 ) //"AJUDA"###"Cadência Vinculada, Não é Possível Reduzir a Quantidade da Cadência, Verifique o(s) Vinculo(s) do Contrato!"
		lRetorno := .f.
	EndIf
	IF nQtalocada > FWFLDGET('NJR_QTDINI')
		Help( ,,STR0034,, STR0100 , 1, 0 ) //"AJUDA"###"Cadência Vinculada, Não é Possível Reduzir a Quantidade da Cadência, Verifique o(s) Vinculo(s) do Contrato!"
		lRetorno := .f.
	EndIf
Return ( lRetorno )

/** {Protheus.doc} ValLine(oModelGrid, nLinha, cAcao, cCampo,xVrNovo,xVrNovo)
Rotina de Pre validação do modelo
@param oModelGrid Modelo
@param nLinha Linha corrente
@param cAcao  Ação ("DELETE", "SETVALUE", e etc)
@since 12/09/2013
@version 1.1
*/
Function ValLineDLT(oModelNNY, nLinha, cAcao, cCampo,xVrNovo,xVrAnt)
	Local oModel            := oModelNNY:GetModel()
	Local nOperation        := oModel:GetOperation()
	Local aSaveLines        := FWSaveRows()
	Local oView             := __oViewNJR
	Local lContinua         := .t.
	Local cCodCtr           := FWFLDGET('NJR_CODCTR')
	Local cTpCtrato         := ''
	Local nQtalocada        := 0

	If nOperation == MODEL_OPERATION_UPDATE
		IF lContinua .and. cAcao == 'DELETE' 
			//-- Verifico se  o item do Ctrato de parceria pode ser deletado;
			IF NJR->NJR_TIPO == '1'
				cTpCtrato := '2'//Contrato de compra
			ElseIf NJR->NJR_TIPO == '2'
				cTpCtrato := '1'//contrato de venda
			EndIf
			nQtalocada := OG285CTRV(cCodCtr,FWFLDGET('NNY_ITEM'), FWFLDGET('NNY_QTDINT'), cTpCtrato)      
			IF  nQtalocada > 0
				Help(,, STR0031,,STR0099 , 1, 0 ) //#Ajuda #"Item não pode ser excluido pois já possui Quantidade empenhada."
				lContinua := .f.
			EndIF
		EndIF
	EndIf

	FWRestRows(aSaveLines)

	If valType(oView) == 'O' .AND. oView:ACURRENTSELECT[1] == "VIEW_NJR" //.NOT. IsInCallStack("OGC020")
		oview:refresh()
	EndIf  

Return (lContinua)

/** {Protheus.doc} OGA290VNC
Descrição:  Valida o valor se não está cancelado ou finalizado.
@param:     Nil
@author:    Vinicius Becher Pagung
@since:     29/01/2016
@Uso:       OGA290 
*/
Function OGA290VNC()
	Local lRetorno  := .T.

	If NJR->NJR_STATUS == "E"
		Help(,, STR0031,,STR0098, 1, 0 ) //#Ajuda #"Item não pode ser excluido pois já possui Quantidade empenhada."
		lRetorno := .f.
	ElseIf NJR->NJR_STATUS == "F"
		Help(,, STR0031,,STR0097 , 1, 0 ) //#Ajuda #"Item não pode ser excluido pois já possui Quantidade empenhada."
		lRetorno := .f.
	Else
		OGA285(NJR->NJR_TIPO,NJR->NJR_CODCTR)
	endif
Return ( lRetorno )

/** {Protheus.doc} ValCancel
Descrição:  Validação para verificar se existe vinculo e barrar cancelamento caso possuir.
@param:     Nil
@author:    Vinicius Becher Pagung
@since:     17/03/2016
@Uso:       OGA290 
*/
STATIC Function ValCancel()
	Local cCodCtr       := NJR->NJR_CODCTR
	Local cAliasNKB     := GetNextAlias()
	Local lRet          := .f.

	BeginSql Alias cAliasNKB
	SELECT SUM(NKB_QTDADE) as NKB_QTDADE
	FROM %Table:NKB% NKB
	WHERE NKB.%notDel% 
	AND NKB_FILIAL = %xFilial:NKB% 
	AND NKB_CTRVND = %Exp:cCodCtr%         
	GROUP BY NKB_CTRVND                
	EndSQL

	(cAliasNKB)->( dbGoTop() )
	If !(cAliasNKB)->( Eof() )
		lRet := .t.
	Endif
	(cAliasNKB)->( dbCloseArea() ) 

Return (lRet)

/** {Protheus.doc} OGA290ENT
Descrição:  Validação para verificar se entidade está valida
@param:     Nil
@author:    Ana Laura Olegini
@since:     03/05/2016
@Uso:       OGA290 
*/
Static Function OGA290ENT( cCodEnt, cLojEnt)
	Local lContinua := .T.

	//Acessa a tabela de entidades para a verificação
	DbSelectArea("NJ0") // Entidades
	NJ0->(dbSetOrder(1))
	If NJ0->(dbSeek(xFilial("NJ0")+cCodEnt+cLojEnt))
		//Verifica se esta ativo
		If NJ0->(NJ0_ATIVO) == '2' // 1=Ativo; 2=Inativo
			Help(,,STR0031,,STR0104+NJ0->(NJ0_CODENT)+" "+NJ0->(NJ0_LOJENT),1,0) 		//"AJUDA"#"Cadastro de Entidade está INATIVO e não pode ser usado para esta função. Verifique o cadastro da entidade: "
			Return( .F. )
		EndIf		

		lContinua := AgrEntidOk( "SA1", cCodEnt, cLojEnt )

	EndIf
	If !lContinua
		Help(,,STR0031,,STR0107+cCodEnt+" "+cLojEnt,1,0) 								//"AJUDA"#"Entidade não localizada no cadastro de Entidades (NJ0): "
		Return( .F. )
	EndIf

Return(lContinua)

/** {Protheus.doc} OGA290VAGD
Descrição:  Validação Ágio Deságio
@param:     oModel
@author:    Agroindústria
@since:     03/05/2017
@Uso:       OGA290 
*/
Static Function OGA290VAGD(oModel) //Projeto SLC
	Local cForCalTip := oModel:GetValue( "NJRUNICO", "NJR_TIPCAL") 		
	Local nUMTip     := oModel:GetValue( "NJRUNICO", "NJR_TIPUM ") //um agio desagio
	Local nFatTip    := oModel:GetValue( "NJRUNICO", "NJR_TIPFAT") //fator
	Local cForCalOut := oModel:GetValue( "NJRUNICO", "NJR_OUTCAL") 	
	Local nUMOut     := oModel:GetValue( "NJRUNICO", "NJR_OUTUM ") //um agio desagio
	Local nFatOut    := oModel:GetValue( "NJRUNICO", "NJR_OUTFAT") //fator
	Local cForCalHvi := oModel:GetValue( "NJRUNICO", "NJR_HVICAL") 	          /// ALTERADO
	Local nUMHvi     := oModel:GetValue( "NJRUNICO", "NJR_HVIUM ") //um agio desagio
	Local nFatHvi    := oModel:GetValue( "NJRUNICO", "NJR_HVIFAT") //fator
	Local oView	   	 := __oViewNJR

	//valida o TIPO - Não bloquear alterações na tela
	if cForCalTip > "1" //nenhum
		//valida cabeçalho
		If empty(nUMTip)
			Help(" ",1,"OGA290AGD1")//"Quando informado a forma de cálculo na aba Tipo, o campo de Unidade de Medida se torna Obrigatório."
			OGA290SFLD(FLDALG, FLDALGTTIPO)
			Return .F.
		elseif cForCalTip = "4" /*pontuação*/ .and. empty(nFatTip)
			Help(" ",1,"OGA290AGD3")// # Quando informada a forma de cálculo (Pontuação) na aba Tipo, o campo Fator se torna Obrigatório.
			OGA290SFLD(FLDALG, FLDALGTTIPO)
			Return .F.
		EndIf
	endif  	

	//valida o Outros - Não bloquear alterações na tela
	if cForCalOut > "1" //nenhum
		//valida cabeçalho
		if empty(nUMOut)
			Help(" ",1,"OGA290AGD4")//"Quando informado a forma de cálculo na aba Outros, o campo de Unidade de Medida se torna Obrigatório."
			OGA290SFLD(FLDALG, FLDALGOUTR)
			Return .F.
		elseif cForCalOut = "4" /*pontuação*/ .and. empty(nFatOut)
			Help(" ",1,"OGA290AGD6")// # Quando informado a forma de cálculo Pontuação na aba Outros, o campo Fator se torna Obrigatório.
			OGA290SFLD(FLDALG, FLDALGOUTR)
			Return .F.
		EndIf
	endif 

	//valida o HVI - Não bloquear alterações na tela   // ALTERAR AS MSGES
	if cForCalHvi > "1" //nenhum  adiconada validação

		//valida cabeçalho
		if empty(nUMHvi)
			Help(" ",1,"OGA290AGDA7")//"Quando informado a forma de cálculo na aba HVI, o campo de Unidade de Medida se torna Obrigatório."
			OGA290SFLD(FLDALG, FLDALGHVI)
			Return .F.
		elseif cForCalHvi = "4" /*pontuação*/ .and. empty(nFatHvi)
			Help(" ",1,"OGA290AGD8")// # Quando informado a forma de cálculo Pontuação na aba HVI, o campo Fator se torna Obrigatório.
			OGA290SFLD(FLDALG, FLDALGHVI)
			Return .F.
		EndIf
	endif

	//força a validação no UPDATE
	if oModel:GetModel( "NJRUNICO" ):IsFieldUpdated("NJR_TIPCAL") 			
		if !ValPosN7F( oModel:GetModel( "N7FUNICO" ) )
			Return .F.
		endif
	endif

	if oModel:GetModel( "NJRUNICO" ):IsFieldUpdated("NJR_TIPCAL")
		if !ValPosN7J( oModel:GetModel( "N7JUNICO" ) )
			Return .F.
		endif
		if !ValPosN7G( oModel:GetModel( "N7GUNICO" ) )
			Return .F.
		endif
	endif	

	if oModel:GetModel( "NJRUNICO" ):IsFieldUpdated("NJR_OUTCAL") 	
		if !ValPosN78O( oModel:GetModel( "N78OUTROS" ) )
			Return .F.
		endif
	endif

	If oModel:GetModel( "NJRUNICO" ):IsFieldUpdated("NJR_HVICAL") .or. oModel:GetModel( "N7EUNICO" ):IsModified()	
		If !ValPosN78H( oModel:GetModel( "N78HVI" ) )
			Return .F.
		Endif
	EndIf

Return(.t.)

/*{Protheus.doc} OGA290VACT
(Pós Validação de ativação da view, para desabilitar a aba algodão)
@type function
@author roney.maia
@since 27/04/2017
@version 1.0
@param oView, objeto, (View Ativa)
@return ${lRet}, ${.T. - Validado, .F. - Não Validado}
*/
Static Function OGA290VACT(oView)

	Local lRet 		:= .T.
	Local nIt			:= 0 // Iterador e numero da aba localizada no for
	Local lFoundAlg	:= .F.

	/* Atribui a view pai NJR a variável static __oViewNJR para utilização posterior sem a necessidade do método FWViewActive,
	pois a rotina foi montada com 3 views, sendo a view principal(pai) a NJR e suas views filhas sendo as grids construídas
	na Aba Principal que está localizada na aba Algodão. __oViewN7E (N7E) e __oViewN7H (N7H)  _*/ 
	__oViewNJR := oView 

	// Desabilita a aba algodão quando a operação for igual a inserção ou a validação do campo codigo do produto for falsa. 		
	If __lnewComerc 		
		// Altera a largura das colunas para melhorar a usabilidade
		oView:GetViewObj("VIEW_TIPOT")[3]:oBrowse:oBrowse:SetColumnSize(1, 160)

		If !Iif(.NOT.Empty(FwFldGet("NJR_CODPRO")), AGRTPALGOD(FwFldGet("NJR_CODPRO")),.F.)
			oView:HideFolder('CTRFOLDER', FLDALGODAO, 2) // Esconde a aba Algodão
			oView:SelectFolder('CTRFOLDER', FLDPRINCIP, 2) // Retorna para a aba Principal	
		Endif
	EndIf

Return lRet

/*{Protheus.doc} OGA290CPO
//Função que realiza as validações/consistências dos campos da tela
@author janaina.duarte
@since 28/04/2017
@version 1.0
@type function
*/
Function OGA290CPO()  //Projeto SLC
	Local aArea 		:= GetArea()
	Local lRet			:= .T.
	Local nX    		:= 0
	Local oModel    	:= Nil
	Local oModelN7E 	:= Nil
	Local oModelNJRE	:= Nil
	Local oModelN7J	:= Nil
	Local oModelN7G	:= Nil
	Local oModelN7H	:= Nil
	Local oModelN7F	:= Nil
	Local oStruDX7	:= Nil
	Local nIt			:= 0
	Local nLineAtu	:= 0
	Local aTipsAce	:= {}
	Local nTipLine	:= 1
	Local nTipLineJ	:= 1
	Local aTipsPd	:= {}
	Local nTip		:= 1
	Local aFolhaCor := {}

	If ValType(__oViewNJR) != "U" // Verifica se a View NJR não é Nula
		oModel := __oViewNJR:GetModel() // Obtém o Model
	Else
		oModel := FWModelActive() // Obtém o Model Ativo
	EndIf

	oModelN7E 	:= oModel:GetModel("N7EUNICO") // Obtém o submodelo da N7E
	oModelNJRE	:= oModel:GetModel("NJRUNICO")
	oModelN7J	:= oModel:GetModel("N7JUNICO")
	oModelN7G	:= oModel:GetModel("N7GUNICO")
	oModelN78H	:= oModel:GetModel("N78HVI")
	oModelN7H	:= oModel:GetModel("N7HUNICO")
	oModelN7F	:= oModel:GetModel("N7FUNICO")
	oModelN78O	:= oModel:GetModel("N78OUTROS")
	oModelNNF	:= oModel:GetModel("NNFUNICO")

	If FunName() == __cRotName // Se a rotina que invocou as validações for a OGA290 então
		DO CASE
			CASE ( "NJR_TIPALG" $ Readvar() )		
			// Valida se o registro informado existe na base de dados	
			lRet := AllTrim(oModelNJRE:GetValue("NJR_TIPALG")) == '-' .OR. ExistCPO("DXA", oModelNJRE:GetValue("NJR_TIPALG"), 1)

			If lRet
				//Se tiver Tipos Aceitáveis já cadastrados, consistir pois o Tipo Padrão não pode ser igual aos Tipos Aceitáveis.
				For nX := 1 to oModelN7E:Length()	
					If .NOT. oModelN7E:IsDeleted(nX) .AND. oModelNJRE:GetValue("NJR_TIPALG") == oModelN7E:GetValue( "N7E_TIPACE" , nX)
						Help(" ",1,"OGA290CPO3") //"Não podem existir Tipos Aceitáveis de Algodão iguais ao Tipo Padrão."
						lRet := .F.
						Exit
					EndIf
				Next nX
			EndIf
			CASE ( "N7J_TCRTIP" $ Readvar() )		

			// Se a linha da grid N7J - Desc Tipo e Folha for diferente da grid N7G - Desc Cor
			If oModelN7J:GetLine() != oModelN7G:GetLine()
				oModelN7G:GoLine(oModelN7J:GetLine()) // Posiciona a linha da grid Desc Cor
			EndIf

			//valida os usos das folhas e cores	- reset							
			aTipsAce := Separa(&(Readvar()), "/")

			For nX := 1 to Len(aTipsAce)	
				aAdd(aFolhaCor, {substr(alltrim(aTipsAce[nX]), 4,1), substr(alltrim(aTipsAce[nX]), 2,1)})
			Next nX

			For nX := 1 to 8 //valida as folhas	
				if aScan(aFolhaCor, {|x| alltrim(x[1])  == alltrim(str(nX)) }  ) == 0 //reset cor
					if !empty(oModelN7J:GetValue("N7J_FOLHA"+alltrim(str(nX))))
						oModelN7J:ClearField("N7J_FOLHA"+alltrim(str(nX)))
					endif
				endif
			next NX 

			For nX := 1 to 5 //valida as cores	
				if aScan(aFolhaCor, {|x| alltrim(x[2])  == alltrim(str(nX)) }  ) == 0 //reset cor
					if !empty(oModelN7G:GetValue("N7G_COR"+alltrim(str(nX))))
						oModelN7G:ClearField("N7G_COR"+alltrim(str(nX)))
					endif
				endif
			next NX 

			oModelN7G:SetValue("N7G_TCRTIP", &(Readvar())) // Seta o tipo na grid Desc Cor na linha correspondente

			__oViewNJR:Refresh("VIEW_TIPOM") // Aplica o Refresh - como correção do problema de visualização da grid de cor

			CASE ( "NJR_TOLENT" $ Readvar() )
			If lRet := Positivo()
				If oModelNJRE:GetValue("NJR_TOLENT") > 100
					Help(" ",1,"OGA290CPO5")//"O Valor percentual informado é superior a 100%"
					lRet := .F.
				EndIf
			EndIf
			CASE "NJR_QAPADR" $ ReadVar()
			if (!Empty(oModelNJRE:GetValue('NJR_QAPADR')))
				if ExistCPO( 'N80',oModelNJRE:GetValue("NJR_QAPADR") , 1 ) 
					OGA290ITE(ALLTrim(oModelNJRE:GetValue("NJR_QAPADR")), oModel )
				Else 
					Help(" ",1,"OGA290REG") //Valor invalido! Informe um código Válido !
					lRet := .F.
				endIf
			endIf	
			CASE ( "NJR_HVIREG" $ Readvar() )
			If lRet := Pertence('123')
				If  FwFldGet("NJR_HVIREG") != '3' // Validação para limpeza de campo em Tolerancia
					oModelNJRE:ClearField("NJR_HVITOL")
				EndIf
			EndIf 	
			CASE ( "NJR_HVICAL" $ Readvar() )
			// Realiza a troca de labels dos campos Pontuação e P.Grupo conforme a Form de Cálculo					    
			If lRet := Pertence("1|2|3|4|") 
				If  oModelNJRE:GetValue("NJR_HVICAL") ="1"
					oModelNJRE:LoadValue("NJR_HVIREG", '1')
					oModelNJRE:ClearField("NJR_HVITOL")
					oModelNJRE:ClearField("NJR_HVIUM")
					oModelNJRE:ClearField("NJR_HVIFAT")
				ElseIf oModelNJRE:GetValue("NJR_HVICAL")!= "4"
					If !Empty("NJR_HVICAL")
						oModelNJRE:ClearField("NJR_HVIFAT")
					EndIf	
				EndIf
			EndIf 		
			CASE ( "NJR_HVITOL" $ Readvar() )
			If lRet := Positivo()
				If oModelNJRE:GetValue("NJR_HVITOL") > 100
					Help(" ",1,"OGA290CPO5")//"O Valor percentual informado é superior a 100%"
					lRet := .F.
				EndIf
			EndIf
			CASE 'NJR_TIPCAL' $ Readvar()
			If lRet := Pertence("1234") // Verifica o valid do campo
				If M->NJR_TIPCAL = "1" // Se a Formula de calculo for nenhum, limpa todos os fields
					FwFldPut('NJR_TIPUM', "", , , , .T.)
					FwFldPut('NJR_TIPFAT', 0, , , , .T.)
				ElseIf M->NJR_TIPCAL != "4"
					If !Empty(M->NJR_TIPFAT)
						FwFldPut('NJR_TIPFAT', 0, , , , .T.)
					EndIf	
				EndIf
			EndIf		
			CASE 'NJR_OUTCAL' $ Readvar()
			If lRet := Pertence("1234")
				If M->NJR_OUTCAL = "1"
					FwFldPut('NJR_OUTUM', "", , , , .T.)
					FwFldPut('NJR_OUTFAT', 0, , , , .T.)					
				ElseIf M->NJR_OUTCAL != "4"
					If !Empty(M->NJR_OUTFAT)
						FwFldPut('NJR_OUTFAT', 0, , , , .T.)
					EndIf	
				EndIf
			EndIf         
			CASE ( "N7E_PERCEN" $ Readvar() )
			If Empty(AllTrim(FwFldGet("N7E_TIPACE")))
				Help(" ",1,"OGA290CPO4")//"Para preencher o Valor Percentual o Tipo Aceitável não pode estar vazio."
				lRet := .F.
			EndIf
			If lRet
				lRet := Positivo() // Campo percentual deve ser positivo
			EndIf
			If lRet
				If FwFldGet('N7E_PERCEN') > 100
					Help(" ",1,"OGA290CPO5")//"O Valor percentual informado é superior a 100%"
					lRet := .F.
				EndIf
			EndIf
			CASE ( "N78_HVITIP" $ Readvar() )

			lRet := OGA290TPDS(&(Readvar()), oModelN7E) //valida os tipos opcionais

			CASE ( "N7H_HVIDES" $ Readvar() ) 
			If __lCampVld // Se o o valor inserido na pre edição do campo for igual ao valor contido
				__lCampVld := .F.
				RestArea(aArea)
				Return .T.
			EndIf											
			oStruDX7 := FwFormStruct(1, "DX7", {|cCampo| ALLTRIM(cCampo) $ __cCampDX7}) // Obtem a estrutura da DX7
			For nIt := 1 To Len(oStruDX7:AFIELDS)	// Percore os campos da DX7
				// Compara os Titulos dos campos a fim de encontrar o campo informado na N7H_HVIDES	 
				If UPPER(AllTrim(oStruDX7:AFIELDS[nIt][1])) == UPPER(AllTrim(FwFldGet("N7H_HVIDES")))
					// Se os valor encontrado é diferente do que contem no campo, preenche o campo
					If AllTrim(oStruDX7:AFIELDS[nIt][3]) != AllTrim(FwFldGet("N7H_CAMPO")) 
						oModelN7H:SetValue('N7H_CAMPO', oStruDX7:AFIELDS[nIt][3])
						lRet := .T.
						Exit
					Else // Senão o valor ja está contido no campo
						lRet := .T.
						Exit
					EndIf
				Else // Caso não encontrar o campo, o valor informado é invalido
					Help("", 1, "REGNOIS")
					lRet := .F.
				EndIf
			Next nIt
			If Empty(FwFldGet("N7H_HVIDES")) // Se o campo informado estiver vazio, limpa o campo hvi
				oModelN7H:ClearField('N7H_CAMPO')
				lRet := .T.
			EndIf
			If lRet
				oModelN7H:ClearField('N7H_VLRINI')
				oModelN7H:ClearField('N7H_VLRFIM')
			EndIf
			CASE ( "N78_HVIREG" $ Readvar() )			//CODIFICANDO								
			If ValType(__cCampo) != "U"	// 
				oModelN78H:SetValue('N78_HVICMP',__cCampo )
			EndIf
			If Empty(FwFldGet("N78_HVIREG")) // Se o campo informado estiver vazio, limpa o campo hvi
				oModelN78H:ClearField('N78_HVICMP')
				oModelN78H:ClearField('N78_HVIPON')
				If ValType(__oViewNJR) != "U"	// Atualiza a View
					__oViewNJR:Refresh("VIEW_HVIGRD")
				EndIf
				lRet := .T.
			EndIf
			CASE ( "N7F_REGRA" $ Readvar() )			//CODIFICANDO								

			If ValType(__cCampo) != "U"	// 
				oModelN7F:SetValue('N7F_CAMPO',__cCampo )
			EndIf
			If Empty(FwFldGet("N7F_REGRA")) // Se o campo informado estiver vazio, limpa o campo hvi
				oModelN7F:ClearField('N7F_CAMPO')
				If ValType(__oViewNJR) != "U"	// Atualiza a View
					__oViewNJR:Refresh("VIEW_TIPOR")
				EndIf
				lRet := .T.
			EndIf

			CASE ( "NJR_TIPACE" $ ReadVar() )
			If _lCeoga290 // Se for pressionar o botão de Cancelar na consulta específica do campo então
				_lCeoga290 := .F.
				RestArea(aArea)
				Return .T.
			EndIf
			If Empty(oModelNJRE:GetValue("NJR_TIPACE")) // Se o campo estiver vazio não executa a validação e retorna .T.
				lRet := .T.
			ElseIf lRet := UBAA060BLO(oModelNJRE:GetValue("NJR_TIPACE")) // Se válido então
				oModelN7J:SetNoInsertLine(.F.)
				oModelN7J:SetNoDeleteLine(.F.)

				aTipsAce := Separa(oModelNJRE:GetValue("NJR_TIPACE") , "OU") // Monta o array de tipos

				//Se tiver Tipos Aceitáveis já cadastrados, consistir pois o Tipo Padrão não pode ser igual aos Tipos Aceitáveis.
				For nX := 1 to Len(aTipsAce)	
					If AllTrim(oModelNJRE:GetValue("NJR_TIPALG")) == AllTrim(aTipsAce[nX])
						Help(" ",1,"OGA290CPO3") //"Não podem existir Tipos Aceitáveis de Algodão iguais ao Tipo Padrão."
						Return .F.
					EndIf
				Next nX

				If oModel:GetOperation() == MODEL_OPERATION_INSERT 
					oModelN7E:ClearData() // Limpa a grid fisicamente
					oModelN7E:InitLine() // Inicializa uma nova linha

					oModelN7J:ClearData() // Limpa a grid fisicamente
					oModelN7J:InitLine() // Inicializa uma nova linha

					oModelN7G:ClearData() // Limpa a grid fisicamente
					oModelN7G:InitLine() // Inicializa uma nova linha						

				ElseIf oModel:GetOperation() == MODEL_OPERATION_UPDATE			
					//--grid de tipo-cor aba algodao
					For nIt := 1 To oModelN7J:Length() // Deleta todas as linhas da grid para a nova carga
						If oModelN7J:Length() == 1 .AND. Empty(oModelN7J:GetValue("N7J_TCRTIP", 1))
							Exit
						EndIf
						oModelN7J:GoLine(nIt)
						oModelN7J:DeleteLine()
						nTipLineJ++
					Next nIt

					//--grid de tipos opcionais/aceitaveis aba principal
					For nIt := 1 To oModelN7E:Length() // Deleta todas as linhas da grid para a nova carga
						If oModelN7E:Length() == 1 .AND. Empty(oModelN7E:GetValue("N7E_TIPACE", 1))
							Exit
						EndIf
						oModelN7E:GoLine(nIt)
						oModelN7E:DeleteLine()
						nTipLine++ // Incrementa a variavel de posição
					Next nIt
				EndIf

				//--grid de tipos opcionais/aceitaveis aba principal
				For nIt := 1 to Len(aTipsAce) // Realiza a carga de dados
					If .NOT.( oModelN7E:Length() == 1 .AND. Empty(oModelN7E:GetValue("N7E_TIPACE", 1)) ) 
						oModelN7E:AddLine()
					EndIf
					oModelN7E:LoadValue('N7E_TIPACE', ALLTRIM(aTipsAce[nIt]))             
				Next nIt

				oModelN7E:GoLine(nTipLine) // Posiciona na primeira linha do Grid N7E

				//--grid de tipo-cor aba algodao
				For nIt := 1 To Len(aTipsAce) // Remonta o array com os tipos opcionais correspondentes de cada linha
					aTipsAce[nIt] := AllTrim(aTipsAce[nIt])
					If Empty(aTipsPd)
						aAdd(aTipsPd, aTipsAce[nIt])
					Else
						If Substr(aTipsPd[nTip], 1, 1) == Substr(aTipsAce[nIt], 1, 1)
							aTipsPd[nTip] += " / " + aTipsAce[nIt]
						Else							
							aAdd(aTipsPd, aTipsAce[nIt])
							nTip++							
						EndIf
					EndIf
				Next nIt

				//--grid de tipo-cor aba algodao
				For nIt := 1 to Len(aTipsPd) // Realiza a carga de dados											   							
					If .NOT.(oModelN7J:Length() == 1 .AND. Empty(oModelN7J:GetValue("N7J_TCRTIP", 1)) ) 
						oModelN7J:AddLine()
					EndIf

					If ValType(__oViewNJR) != "U" // Validação para incremental do campo N7J_SEQUEN, caso tenha view e caso não tenha
						__oViewNJR:Refresh("VIEW_TIPOT") // View N7J
					Else
						If nIt == 1
							oModelN7J:SetValue("N7J_SEQUEN", "001")
						Else
							oModelN7J:SetValue("N7J_SEQUEN", Soma1(oModelN7J:GetValue("N7J_SEQUEN", nIt - 1)))
						EndIf
					EndIf

					oModelN7J:SetValue('N7J_TCRTIP', ALLTRIM(aTipsPd[nIt]))

				Next nIt

				oModelN7J:SetNoInsertLine(.T.) // Desabilita a ação de Inserir Linhas
				oModelN7J:SetNoDeleteLine(.T.) // Desabilita a ação de Deletar Linhas

				oModelN7J:GoLine(nTipLineJ) // Posiciona na primeira linha do Grid N7J
				oModelN7G:GoLine(nTipLineJ) // Posiciona na primeira linha do Grid N7J

				If ValType(__oViewNJR) != "U" .AND. ValType(__oViewN7E) != "U" // Aplica o Refresh na View - Tipos Opcionais
					__oViewNJR:Refresh("VIEW_TIPOT") // View N7J
					__oViewNJR:Refresh("VIEW_TIPOM") // View N7G
					__oViewN7E:Refresh() // View N7E
				EndIf			
			EndIf			                                                                                	
			CASE ( "N78_OUTCOD" $ ReadVar() )
			If .Not. Empty(oModelN78O:GetValue("N78_OUTCOD"))

				lRet := ExistCpo("N7K", oModelN78O:GetValue("N78_OUTCOD"))

				If lRet 
					If Posicione("N7K", 1, xFilial("N7K") + oModelN78O:GetValue("N78_OUTCOD"), "N7K_SITUAC") != "1"
						Help("",1,"OGA290AGATIV") //Permitir somente selecionar Ágio/Deságio que estão com situação Ativo. 
						Return .F.
					EndIf
				Else 
					Return .F.
				EndIf
			EndIf 
			CASE ( "NNF_VLBCOM" $ ReadVar() )
			If oModelNNF:GetValue("NNF_MODCOM") == "1" .OR. oModelNNF:GetValue("NNF_MODCOM") == "2"
				lRet := Positivo()
				If .NOT. lRet 
					Help("",1,"OGA290PON") //Para informar Vl. Comissão negativo o tipo de comissão deve ser por pontos.Informe um valor Positivo.
					Return .F. 
				EndIf
			EndIf
			CASE ( "NNF_MODCOM" $ ReadVar() )
			If lRet := Pertence('123')
				If oModelNNF:GetValue("NNF_MODCOM") == "1" .OR. oModelNNF:GetValue("NNF_MODCOM") == "2"
					If .Not. Empty(oModelNNF:GetValue("NNF_VLBCOM"))
						If oModelNNF:GetValue("NNF_VLBCOM") < 0
							Help("",1,"OGA290PON") //Para informar Vl. Comissão negativo o tipo de comissão deve ser por pontos.Informe um valor Positivo. 
							Return .F.
						EndIf    
					EndIf    
				EndIf  
			EndIf         
		ENDCASE
	EndIf

	RestArea(aArea)
Return(lRet)

/*{Protheus.doc} OGA290FLWS
(Função para adição das duas grid na aba Principal da Aba Algodão)
@type function
@author roney.maia
@since 11/05/2017
@version 1.0
@param oPanel, objeto, (Painel no qual será construido as grids)
@param oObj, objeto, (FwOtherObject no qual contem a view principal)
*/
Static Function OGA290FLWS(oPanel, oObj)
	Local oModel 		:= oObj:OCONTROL:GetModel() // Obtem o model utilizado pela view
	Local oViewPai	:= oObj:OCONTROL // Obtem a view pai
	Local oStruNJRTA 	:= FWFormStruct( 2, 'NJR' , { |x| ALLTRIM(x)  $ 'NJR_TIPACE' })
	Local oStruNJRQA 	:= FWFormStruct( 2, 'NJR' , { |x| ALLTRIM(x)  $ 'NJR_QAPADR' })
	Local oStruN7E  	:= FWFormStruct( 2, "N7E" , { |x| !ALLTRIM(x) $ 'N7E_CODCTR, N7E_CAMPO'})	// Estrutura de tipo de algodão aceitáveis
	Local oStruN7H  	:= FWFormStruct( 2, "N7H" , { |x| !ALLTRIM(x) $ 'N7H_CODCTR, N7H_CAMPO'})	// Estrutura da tabela de qualidade de algodão
	Local oFWLayer 	:= Nil
	Local oLayerESQ	:= Nil
	Local oLayerDIR	:= Nil

	oStruNJRTA:SetNoFolders(.T.)
	oStruNJRQA:SetNoFolders(.T.)

	__oViewN7E	:= FwFormView():New(oViewPai) // Instância uma nova view para a grid de tipos aceitaveis, setando o pai a view principal
	__oViewN7H	:= FwFormView():New(oViewPai) // Instância uma nova view para a grid de qualidade do algodão, , setando o pai a view principal

	__oViewN7E:SetOperation(oViewPai:GetOperation()) // Seta a operação para as views filhas
	__oViewN7H:SetOperation(oViewPai:GetOperation())

	__oViewN7E:SetModel(oModel) // Seta o model utilizado pela view
	__oViewN7H:SetModel(oModel)

	/* -- Layers -- */
	oFWLayer := FWLayer():New() // Instância um novo Layer
	oFWLayer:Init(oPanel, .F., .T.) // Inicia o Layer passando o panel que será construido as janelas

	oFWLayer:AddCollumn('COL01', 50, .F.) // Adiciona uma coluna ao layer de tamanho 50%
	oFWLayer:AddCollumn('COL02', 50, .F.) // Adiciona uma coluna ao layer de tamanho 50% 

	oFwLayer:addWindow('COL01', 'C1_Win01', STR0125, 100, .F., .F.) // Adiciona uma janela para a coluna definida nos parametros
	oFwLayer:addWindow('COL02', 'C1_Win02', STR0126, 100, .F., .F.) // Adiciona uma janela para a coluna definida nos parametros

	oLayerESQ := oFWLayer:GetWinPanel('COL01', 'C1_Win01') // Obtém o panel da janela que contem a coluna 1
	oLayerDIR := oFWLayer:GetWinPanel('COL02', 'C1_Win02') // Obtém o panel da janela que contem a coluna 2

	// ### Construção da View N7E
	__oViewN7E:AddField( "VIEW_FLDTIPACE", oStruNJRTA, "NJRUNICO")
	__oViewN7E:AddGrid( "VIEW_GRIDTIPACE", oStruN7E  , "N7EUNICO")

	__oViewN7E:CreateHorizontalBox( "ALGODAOTPAFLD" , 15)
	__oViewN7E:CreateHorizontalBox( "ALGODAOTPAGRD" , 85) 

	__oViewN7E:SetOwnerView("VIEW_FLDTIPACE", "ALGODAOTPAFLD")
	__oViewN7E:SetOwnerView("VIEW_GRIDTIPACE", "ALGODAOTPAGRD")

	__oViewN7E:AddIncrementField( "VIEW_GRIDTIPACE", "N7E_ORDEM" )
	// ###########################################################################

	// ### Construção da View N7H
	__oViewN7H:AddField( "VIEW_FLDQUALID", oStruNJRQA, "NJRUNICO")
	__oViewN7H:AddGrid( "VIEW_GRIDQUALID", oStruN7H, "N7HUNICO")

	__oViewN7H:CreateHorizontalBox( "ALGODAOQUAFLD" , 15)
	__oViewN7H:CreateHorizontalBox( "ALGODAOQUAGRD" , 85)

	__oViewN7H:SetOwnerView("VIEW_FLDQUALID", "ALGODAOQUAFLD")
	__oViewN7H:SetOwnerView("VIEW_GRIDQUALID", "ALGODAOQUAGRD")

	__oViewN7H:AddIncrementField( "VIEW_GRIDQUALID", "N7H_ITEM" )
	// ###########################################################################

	__oViewN7E:SetOwner(oLayerESQ) // Seta o objeto pai que sera construido a view
	__oViewN7H:SetOwner(oLayerDIR) // Seta o objeto pai que sera construido a view

	__oViewN7E:Activate() // Realiza a ativação da view
	__oViewN7H:Activate() // Realiza a ativação da view

	// Habilita o When dos Fields devido a limitação de utilização de multiplas views
	__oViewN7E:GetViewObj("VIEW_FLDTIPACE")[3]:GetFwEditCtrl("NJR_TIPACE"):OCTRL:BWHEN := {|| .T.}
	__oViewN7H:GetViewObj("VIEW_FLDQUALID")[3]:GetFwEditCtrl("NJR_QAPADR"):OCTRL:BWHEN := {|| .T.}

Return

/*{Protheus.doc} OGA290VMDF
(Função de verificação para Modificação da View e Pré-Validação de Grids)
@type function
@author roney.maia
@since 15/05/2017
@version 1.0
@param oMdGridDXQ, objeto, (FwFormGrid que acionou a validação)
@param nLine, numérico, (Número da linha que a grid está posicionada)
@param cAction, character, (Ação que chamou a validação)
@param cField, character, (Campo posicionado)
@param xValueNew, variável, (Valor novo inserido)
@param xValueOld, variável, (Valor anterior)
@return ${return}, ${.T. - Validado, .F. - Não Validado}
*/
Static Function OGA290VMDF(oMdGrid, nLine, cAction, cField, xValueNew, xValueOld)
	Local lRet 		:= .T.
	Local oView 		:= __oViewNJR // View Pai - NJR
	Local nIt			:= 0
	Local oModel		:= oMdGrid:GetModel()
	Local oModelN7J	:= oModel:GetModel("N7JUNICO")
	Local oModelN7G	:= oModel:GetModel("N7GUNICO")
	Local oModelNJRE	:= oModel:GetModel("NJRUNICO")
	Local oModelN78	    := oModel:GetModel("N78HVI")
	Local oModelN7F	    := oModel:GetModel("N7FUNICO")
	Local lAdd			:= .F.
	Local nIta			:= 0
	Local cConcVlr	:= ""
	Local lDel			:= .F.
	Local nLineAtu 	:= 1




	oModelN7F:SetNoInsertLine(.T.) // Desabilita a inserção de linhas da grid N7F - Regra HVI por tipo, cor e folha

	If .NOT.  __lFiltr .AND. oMdGrid:GetId() $ "N78HVI" .AND. cAction == "SETVALUE" .AND. cField == "N78_HVIREG"
		Help(" ",1,"OGA290RHVIM")//Regra Invalida! Favor utilizar  o filtro!
		__lFiltr 	:=  .F.
		__lValid 	:= .T.
		__cNewVal	:= xValueNew
		__cOldVal	:= xValueOld
		Return .F.
	ElseIf oMdGrid:GetId() $ "N78HVI" .AND. cAction == "CANSETVALUE" .AND. cField == "N78_HVIREG"
		__cOldHvi := oModelN78:GetValue(cField, nLine)
	ElseIf .NOT.  __lFiltr .AND. oMdGrid:GetId() $ "N7FUNICO" .AND. cAction == "SETVALUE" .AND. cField == "N7F_REGRA"
		Help(" ",1,"OGA290RHVIM")//Regra Invalida! Favor utilizar  o filtro!
		__lFiltr 	:=  .F.
		__lValid 	:= .T.
		__cNewVal	:= xValueNew
		__cOldVal	:= xValueOld
		Return .F.
	ElseIf oMdGrid:GetId() $ "N7FUNICO" .AND. cAction == "CANSETVALUE" .AND. cField == "N7F_REGRA"
		__cOldHvi := oModelN7F:GetValue(cField, nLine)
	Else
		__lFiltr :=  .F.	
	EndIf

	If	oMdGrid:GetId() $ "N7HUNICO|N7EUNICO" .AND. Valtype(oView) != "U" .AND. cAction == "DELETE"	// Se a View Existe e a ação for DELETE	
		oView:SetModified()	// Seta a View como modificada, para realizar o commit.
	EndIf

	// Validação de valores iguais para não execução de validação dos campos de HVIDES
	If oMdGrid:GetId() $ "N7HUNICO|N7FUNICO|N78HVI" .AND. ValType(cField) != "U" .AND. cField $ "N7H_HVIDES|N7F_HVIDES" .AND. ;
	cAction == "SETVALUE" .AND. UPPER(ALLTRIM(xValueNew)) == UPPER(ALLTRIM(xValueOld))
		__lCampVld := .T.
	EndIf

	If oMdGrid:GetId() == "N7EUNICO"		
		If cAction == "SETVALUE" .AND. cField == "N7E_TIPACE" // SE A AÇÂO FOR SETVALUE
			If AllTrim(oModelNJRE:GetValue("NJR_TIPALG")) == AllTrim(xValueNew) // Validação de tipo padrão igual a tipo opcional
				Help(" ",1,"OGA290CPO3") //"Não podem existir Tipos Opcionais de Algodão iguais ao Tipo Padrão."
				Return .F.
			EndIf
			If lRet := .NOT. AllTrim(xValueNew) == '-' .AND. ExistCPO("DXA", AllTrim(xValueNew), 1) // Validação de campo antes da carga de dados
				For nIt := 1 To oMdGrid:Length() // Validação de Linha Duplicada, que difere do changeline padrão do protheus										
					If !oMdGrid:IsDeleted(nIt) .AND. ALLTRIM(oMdGrid:GetValue("N7E_TIPACE", nIt)) == ALLTRIM(xValueNew) .AND. nIt != nLine
						Help("", 1, "OGA290LINDUPL") // # Já foi informado um registro relacionado a este código.
						Return .F.
					EndIf
				Next nIt
				// ##########	Remoção de Tipo Opcional que estava anteriormente presente no campo e consequentemente presente na grid de tipo/folha	#########
				For nIt := oModelN7J:Length() To 1 Step -1
					If  AllTrim(xValueOld) $ AllTrim(oModelN7J:GetValue("N7J_TCRTIP", nIt)) .AND. .NOT. oModelN7J:IsDeleted(nIt)	// Verifica se o tipo opcional anterior existe na grid tipo/folha e não se encontra deletado									
						aAux := Separa(AllTrim(oModelN7J:GetValue("N7J_TCRTIP", nIt)), " / ") // Separa os tipos em um array

						If Len(aAux) > 1 // Se contem mais que dois tipos, realiza a remoção do tipo encontrado
							For nIta := 1 To Len(aAux) // Percorre os tipos para realizar a remoção do tipo opcional que devera ser removido
								If AllTrim(xValueOld) $ aAux[nIta]
									aDel(aAux, nIta)
									aSize(aAux, Len(aAux) - 1)
									Exit
								EndIf	
							Next nIta

							aSort(aAux) // Realiza a reordenação

							For nIta := 1 To Len(aAux) // Monta a nova string de tipos que será inserido no campo correspondente da grid tipo/folha
								cConcVlr += aAux[nIta] + " / "
							Next nIta

							cConcVlr := Substr(cConcVlr, 1, Len(cConcVlr) - 3) // Remove caracteres excedentes

							oModelN7J:GoLine(nIt) // Posiciona na linha
							oModelN7J:SetValue('N7J_TCRTIP', cConcVlr) // Seta o nos tipos opcionais
							cConcVlr := ""
						ElseIf Len(aAux) == 1 .AND. AllTrim(xValueOld) $ aAux[1] // Se contem 1 tipo opcional e é igual o valor anterior seta como deletado
							oModelN7J:GoLine(nIt) // Posiciona na linha
							oModelN7J:SetNoDeleteLine(.F.) // Habilita a permissão de deletar linhas
							oModelN7J:DeleteLine() // Deleta a linha ja posicionada anteriormente
							oModelN7J:SetNoDeleteLine(.T.) // Desabilita a permissão de deletar linhas
							Exit
						EndIf
					EndIf
				Next nIt	
				// #################	END ######################

				// ################ ADIÇÃO DE NOVO TIPO OPCIONAL INSERIDO ###############
				For nIt := oModelN7J:Length() To 1 Step -1
					If  AllTrim(xValueNew) $ AllTrim(oModelN7J:GetValue("N7J_TCRTIP", nIt)) .AND. .NOT. oModelN7J:IsDeleted(nIt) // Se já contém o mesmo tipo opcional na grid tipo/folha, não realiza a carga
						Return lRet
					ElseIf .NOT. oModelN7J:IsDeleted(nIt) .AND. Substr(AllTrim(xValueNew), 1, 1) == Substr(AllTrim(oModelN7J:GetValue("N7J_TCRTIP", nIt)), 1, 1) // Se contém o mesmo tipo de algodão e não está deletado, realiza a carga	
						aAux := Separa(AllTrim(oModelN7J:GetValue("N7J_TCRTIP", nIt)), " / ") // Separa os tipos em um array

						aAdd(aAux, AllTrim(xValueNew)) // Adiciona o novo tipo
						aSort(aAux) // Reordena os tipos

						For nIta := 1 To Len(aAux) // Monta a nova string de tipos que será inserido no campo correspondente da grid tipo/folha
							cConcVlr += aAux[nIta] + " / "
						Next nIta

						cConcVlr := Substr(cConcVlr, 1, Len(cConcVlr) - 3) // Remove caracteres excedentes

						oModelN7J:GoLine(nIt) // Posiciona na linha
						oModelN7J:SetValue('N7J_TCRTIP', cConcVlr) // Seta o nos tipos opcionais
						lDel := .F. // Atribui falso a variavel para não remover a o deletado da linha
						Exit
					Else
						lDel := .T. // Atribui verdadeiro para remover o deletado da linha
					EndIf
				Next nIt

				If lDel // Se .T. Avalia se a linha sera removida o deletado ou será adicionado uma nova linha
					For nIt := oModelN7J:Length() To 1 Step -1
						If oModelN7J:IsDeleted(nIt) .AND. Substr(AllTrim(xValueNew), 1, 1) == Substr(AllTrim(oModelN7J:GetValue("N7J_TCRTIP", nIt)), 1, 1)
							If Substr(AllTrim(oModelN7J:GetValue("N7J_TCRTIP", nIt)), 1, 1) > Substr(AllTrim(oModelN7J:GetValue("N7J_TCRTIP", oModelN7J:Length())), 1, 1) // Se o tipo opcional maior que o tipo opcional da ultima linha iserida, então adiciona uma nova linha
								lAdd := .T.
								Exit
							Else // Senão remove o deletado da linha e atribui o novo valor
								oModelN7J:GoLine(nIt)
								oModelN7J:SetNoDeleteLine(.F.) // Habilita a permissão para deletar ou remover o deletado da linha
								oModelN7J:UnDeleteLine() // Remove o deletado da linha
								oModelN7J:SetValue('N7J_TCRTIP', AllTrim(xValueNew))
								oModelN7J:SetNoDeleteLine(.T.) // Desabilita a permissão para deletar ou remover o deletado da linha
								lAdd := .F.
								Exit
							EndIf		
						Else // Atribui .T. para adicionar uma nova linha
							lAdd := .T.
						EndIf
					Next nIt
				EndIf

				If oModelN7J:Length() == 1 .AND. .NOT. oModelN7J:IsDeleted(1) .AND. Empty(oModelN7J:GetValue("N7J_TCRTIP", 1)) // Se o tamanho da grid tipo/folha for 1, e não estiver deletada e estiver vazia
					oModelN7J:GoLine(1) // Posiciona na linha 1
					oModelN7J:SetValue('N7J_TCRTIP', AllTrim(xValueNew)) // Atribui o tipo opcional a linha posicionada
				ElseIf lAdd // Senão se, for inserção de linha, realiza a inserção
					oModelN7J:SetNoInsertLine(.F.) // habilita a inserção de linha
					oModelN7J:AddLine() // Adiciona uma nova linha
					oModelN7J:SetValue('N7J_TCRTIP', AllTrim(xValueNew)) 
					oModelN7J:SetNoInsertLine(.T.) // Desabilita a inserção de linha
				EndIf

				For nIt := 1 To oModelN7J:Length() // Procura a primeira linha que não está deletada
					If .NOT. oModelN7J:IsDeleted(nIt)
						nLineAtu := nIt
						Exit
					EndIf
				Next nIt
				oModelN7J:GoLine(nLineAtu) // Posiciona na ultima linha não deletada
				oModelN7G:GoLine(nLineAtu) // Posiciona na ultima linha não deletada
				If ValType(__oViewNJR) != "U" // Aplica o Refresh na View - Tipos Opcionais
					__oViewNJR:Refresh("VIEW_TIPOT")
					__oViewNJR:Refresh("VIEW_TIPOM")
				EndIf
			EndIf
			// #####################################################################################

		ElseIf cAction == "DELETE" // SE A AÇÃO FOR DELETE
			For nIt := oModelN7J:Length() To 1 Step -1 // Realiza a remoção do tipo opcional que foi deletado
				If .NOT. oModelN7J:IsDeleted(nIt) // Se não está deletado
					If  AllTrim(oMdGrid:GetValue("N7E_TIPACE" , nLine)) $ AllTrim(oModelN7J:GetValue("N7J_TCRTIP", nIt))	// Se contem o tipo a ser deletado
						aAux := Separa(AllTrim(oModelN7J:GetValue("N7J_TCRTIP", nIt)), " / ") // Separa os tipos em um array

						For nIta := 1 To Len(aAux) // Percorre os tipos para realizar a remoção do tipo opcional que devera ser removido
							If AllTrim(oMdGrid:GetValue("N7E_TIPACE" , nLine)) $ aAux[nIta]
								aDel(aAux, nIta)
								aSize(aAux, Len(aAux) - 1)
								Exit
							EndIf	
						Next nIta

						For nIta := 1 To Len(aAux) // Monta a nova string de tipos que será inserido no campo correspondente da grid tipo/folha
							cConcVlr += aAux[nIta] + " / "
						Next nIta

						cConcVlr := Substr(cConcVlr, 1, Len(cConcVlr) - 3) // Remove caracteres excedentes

						oModelN7J:GoLine(nIt) // Posiciona na linha a ser alterada da grid tipo/folha
						If .NOT. Empty(cConcVlr) // Se a string com os tipos opcionais não estiver vazia, seta o novo valor no campo sem o tipo que foi deletado
							oModelN7J:SetValue('N7J_TCRTIP', cConcVlr) 							
						Else
							oModelN7J:SetNoDeleteLine(.F.) // Habilita a pemissão de deletar linhas
							oModelN7J:DeleteLine() // Deleta a linha
							oModelN7J:SetNoDeleteLine(.T.) // Desabilita a pemissão de deletar linhas
						EndIf
					EndIf
				EndIf
			Next nIt

			For nIt := 1 To oModelN7J:Length() // Procura a primeira linha não deletada
				If .NOT. oModelN7J:IsDeleted(nIt)
					nLineAtu := nIt
					Exit
				EndIf
			Next nIt
			oModelN7J:GoLine(nLineAtu) // Posiciona na primeira linha não deletada
			oModelN7G:GoLine(nLineAtu) // Posiciona na primeira linha não deletada
			If ValType(__oViewNJR) != "U" // Aplica o Refresh na View - Tipos Opcionais
				__oViewNJR:Refresh("VIEW_TIPOT")
				__oViewNJR:Refresh("VIEW_TIPOM")
			EndIf
		ElseIf cAction == "UNDELETE" // SE FOR A AÇÃO DE REMOÇÂO DE DELETE
			If AllTrim(oModelNJRE:GetValue("NJR_TIPALG")) == ALLTRIM(oMdGrid:GetValue("N7E_TIPACE", nLine)) // Validação de tipo opcional igual a tipo padrão.
				Help(" ",1,"OGA290CPO3") //"Não podem existir Tipos Aceitáveis de Algodão iguais ao Tipo Padrão."
				Return .F.
			EndIf	
			For nIt := 1 To oMdGrid:Length() // Validação de Linha Duplicada, que difere do changeline padrão do protheus
				If !oMdGrid:IsDeleted(nIt) .AND. ALLTRIM(oMdGrid:GetValue("N7E_TIPACE", nIt)) == ALLTRIM(oMdGrid:GetValue("N7E_TIPACE", nLine)) .AND. nIt != nLine
					Help("", 1, "OGA290LINDUPL") // # Já foi informado um registro relacionado a este código.
					Return .F.
				EndIf
			Next nIt

			For nIt := oModelN7J:Length() To 1 Step -1 
				If .NOT. oModelN7J:IsDeleted(nIt) .AND. Substr(ALLTRIM(oMdGrid:GetValue("N7E_TIPACE", nLine)), 1, 1) == Substr(AllTrim(oModelN7J:GetValue("N7J_TCRTIP", nIt)), 1, 1) // Verifica a linha que contem o mesmo tipo e que não está deletada
					aAux := Separa(AllTrim(oModelN7J:GetValue("N7J_TCRTIP", nIt)), " / ") // Separa os tipos em um array

					aAdd(aAux, ALLTRIM(oMdGrid:GetValue("N7E_TIPACE", nLine))) // Adiciona o novo tipo
					aSort(aAux) // Reordena os tipos

					For nIta := 1 To Len(aAux) // Monta a string com os novos tipos opcionais
						cConcVlr += aAux[nIta] + " / "
					Next nIta

					cConcVlr := Substr(cConcVlr, 1, Len(cConcVlr) - 3) // Remove caracteres excedentes

					oModelN7J:GoLine(nIt) // Posiciona na linha correspondente
					oModelN7J:SetValue('N7J_TCRTIP', cConcVlr) // Atribui o tipo opcional a linha posicionada
					lDel := .F.
					Exit
				Else // Senão a linha está deletada e deverá ser restaurada
					lDel := .T.
				EndIf
			Next nIt

			If lDel // Se a linha consta como deletada
				For nIt := oModelN7J:Length() To 1 Step -1 // Verifica a necessidade de adicionar uma nova linha para ordenação crescente
					If oModelN7J:IsDeleted(nIt) .AND. Substr(ALLTRIM(oMdGrid:GetValue("N7E_TIPACE", nLine)), 1, 1) == Substr(AllTrim(oModelN7J:GetValue("N7J_TCRTIP", nIt)), 1, 1)
						oModelN7J:GoLine(nIt)
						oModelN7J:SetNoDeleteLine(.F.)
						oModelN7J:UnDeleteLine()
						oModelN7J:SetValue('N7J_TCRTIP', ALLTRIM(oMdGrid:GetValue("N7E_TIPACE", nLine)))
						oModelN7J:SetNoDeleteLine(.T.)
						lAdd := .F.
						Exit
					Else // Senão será necessário adicionar uma nova linha
						lAdd := .T.
					EndIf
				Next nIt
			EndIf

			If lAdd // Se caso for necessário adicionar uma nova linha
				oModelN7J:SetNoInsertLine(.F.)
				oModelN7J:AddLine()
				oModelN7J:SetValue('N7J_TCRTIP', ALLTRIM(oMdGrid:GetValue("N7E_TIPACE", nLine)))
				oModelN7J:SetNoInsertLine(.T.)
			EndIf

			For nIt := 1 To oModelN7J:Length() // Procura a primeira linha que não está deletada
				If .NOT. oModelN7J:IsDeleted(nIt)
					nLineAtu := nIt
					Exit
				EndIf
			Next nIt
			oModelN7J:GoLine(nLineAtu) // Posiciona na primeira linha não deletada
			oModelN7G:GoLine(nLineAtu) // Posiciona na primeira linha não deletada
			If ValType(__oViewNJR) != "U" // Aplica o Refresh na View - Tipos Opcionais
				__oViewNJR:Refresh("VIEW_TIPOT")
				__oViewNJR:Refresh("VIEW_TIPOM")
			EndIf
		EndIf
	EndIf

Return lRet

/*{Protheus.doc} OGA290VBLC
Executa a consulta de fardos
@author jean.schulze
@since 26/05/2017
@version undefined
@type function
*/
Function OGA290VBLC(cCodCtr, cCodPro)
	if AGRTPALGOD(cCodPro) 
		OGC040( cCodCtr) //executa a consulta
	else
		Help(" ",1,"OGA290ALGOD") //Opção disponível somente para commodities do tipo Algodão
	endif			
return .t.

/*-------------------------------------------------------------------
{Protheus.doc} OGA290ITE
//Retorna os itens da regra
@author marcelo.wesan
@since 14/06/2017
@type function
-------------------------------------------------------------------*/
Function OGA290ITE(cRegra, oModel)

	Local aArea		:= GetArea()
	Local aColsLoad	:= {}
	Local nX 		:= 0
	Local nY        := 0
	Local cQuery 	:= ""
	Local cAliasQry := GetNextAlias()
	Local cCodigo   := cRegra
	Local nLineAtu	:= 1 

	oModelN7H	:= oModel:GetModel("N7HUNICO")

	cQuery := " SELECT  N81.N81_CAMPO, N81.N81_CODREG, N81.N81_VLDE, N81.N81_VLATE "
	cQuery += " FROM " + RetSqlName("N81") + " N81"
	cQuery += " INNER  JOIN " + RetSqlName("N80")+" N80" +" ON"
	cQuery += " N80.N80_FILIAL = N81.N81_FILIAL "
	cQuery += " AND N80.N80_CODIGO = N81.N81_CODEMB "
	cQuery += " AND N80.D_E_L_E_T_ <> '*'""
	cQuery += " WHERE  N81.N81_FILIAL 	= '"+xFilial("N81")+"'"
	cQuery += " AND N81.D_E_L_E_T_ <> '*' AND "	
	cQuery += " N81.N81_CODEMB  = '"+cCodigo+"'"	

	If Select(cAliasQry) > 0
		(cAliasQry)->( dbCloseArea())
	EndIf
	dbUseArea( .T., "TOPCONN", TcGenQry( , , cQuery ), cAliasQry, .F., .T. )

	//Seleciona a tabela 
	dbSelectArea(cAliasQry)
	dbGoTop()
	While (cAliasQry)->(!Eof())
		aAdd( aColsLoad, {(cAliasQry)->N81_CAMPO, ALLTrim((cAliasQry)->N81_CODREG), (cAliasQry)->N81_VLDE, (cAliasQry)->N81_VLATE})
		(cAliasQry)->(DbSkip())
	EndDo
	(cAliasQry)->(DbCloseArea())
	RestArea(aArea)

	If Len(aColsLoad) > 0

		If oModel:GetOperation() == 3 
			oModelN7H:ClearData()
			oModelN7H:InitLine()
		Else
			If !(oModelN7H:Length() == 1 .AND. Empty(oModelN7H:GetValue("N7H_HVIDES", 1)))
				for nY := 1 to oModelN7H:Length()
					oModelN7H:GoLine( nY )
					oModelN7H:DeleteLine()
					nLineAtu++ 
				Next nY
				__oViewN7H:GetModel():GetModel("N7HUNICO"):AddLine()   
			EndIf     	
		EndIf

		For nX := 1 to Len(aColsLoad)

			If nX > 1
				__oViewN7H:GetModel():GetModel("N7HUNICO"):AddLine()
			EndIf

			oModel:SetValue('N7HUNICO', 'N7H_HVIDES' , aColsLoad[nX][2])      
			oModel:LoadValue('N7HUNICO', 'N7H_VLRINI' , aColsLoad[nX][3])  
			oModel:LoadValue('N7HUNICO', 'N7H_VLRFIM' , aColsLoad[nX][4])

		Next nX 

		oModelN7H:GoLine(nLineAtu) // Posicionada na linha que estava anteriormente posicionada

		If ValType(__oViewN7H) != "U" // Aplica o Refresh na View N7H - HVI
			__oViewN7H:Refresh()
		EndIf
	EndIf
Return(.T.)

/*{Protheus.doc} OGA290SFLD
(Função que faz a seleção de aba)
@type function
@author roney.maia
@since 06/07/2017
@version 1.0
@param nAbaOwn, numérico, (Número da Aba Pai)
@param nAbaVld, numérico, (Número da Aba Filho)
*/
Static Function OGA290SFLD(nAbaOwn, nAbaVld)

	If ValType(__oViewNJR) != 'U' // Se Existe a View Pai
		If __oViewNJR:GetFolderActive("CTRFOLDER", 2)[1] != nAbaOwn
			__oViewNJR:SelectFolder("CTRFOLDER", nAbaOwn, 2) // Selectiona a Aba Pai
		EndIf
		If __oViewNJR:GetFolderActive("ALGFOLDER", 2)[1] != nAbaVld
			__oViewNJR:SelectFolder("ALGFOLDER", nAbaVld, 2) // Seleciona a Aba Filha
		EndIf
	EndIf

Return

/*{Protheus.doc} OGA290TPDS
Função para validar os tipos da regra hvi
@author jean.schulze
@since 25/07/2017
@version undefined
@param cTipos, characters, descricao
@param oModelN7E, object, descricao
@type function
*/
Static Function OGA290TPDS(cTipos, oModelN7E)
	Local lRet     := .t.
	Local aTipsAce := {}
	Local nX       := 0

	if !Empty(cTipos)  .AND. (lRet := UBAA060BLO (cTipos))
		aTipsAce := Separa(cTipos , "OU") // Monta o array de tipos

		//Se tiver Tipos Aceitáveis já cadastrados, consistir pois o Tipo Padrão não pode ser igual aos Tipos Aceitáveis.
		For nX := 1 to Len(aTipsAce)	
			If AllTrim(FwFldGet("NJR_TIPALG")) == AllTrim(aTipsAce[nX])
				Loop
			EndIf

			if oModelN7E:SeekLine( { {"N7E_TIPACE", AllTrim(aTipsAce[nX]) } } ) //tipo opcional
				if !oModelN7E:IsDeleted()  
					Loop
				endif	
			endif

			//não entrou nas verificações possíveis
			Help("", 1, "OGA290CPO9") //Tipo não encontrado na lista de Tipos Opcionais do contrato. 
			lRet := .f.
			Exit

		Next nX
	endif

return lRet

/** {Protheus.doc} fTrgNJRTp1
Função criada para realizar gatilho em branco para os campos.
@return:    cRet - conteudo para limpar campo
@author:    Janaina F B Duarte
@since:     28/07/2017
@Uso:       OGA290 - Contrato de Venda
*/
Static Function fTrgNJRTp1() //Projeto SLC
	Local oModel	:= FwModelActive()
	Local oNJR		:= oModel:GetModel( "NJRUNICO" )
	Local cRetorno	:= ""

	If oNJR:GetValue("NJR_TIPMER") == '1'	//Tipo de Mercado: 1=Interno;2=Externo
		cRetorno := ""
	EndIf

Return( cRetorno )

/** {Protheus.doc} fTrgNJRInc
Função criada para realizar gatilho campo Incoterm
@return:    cRet - conteudo do campo
@author:    Tamyris Ganzenmueller
@since:     12/12/2017
@Uso:       OGA290 - Contrato de Venda
*/
Static Function fTrgNJRInc() //Projeto SLC
	Local oModel	:= FwModelActive()
	Local oNJR		:= oModel:GetModel( "NJRUNICO" )
	Local cRetorno	:= ""
	Local oView             := FwViewActive()

	If oNJR:GetValue("NJR_INCOTE") == 'CFR' .OR. oNJR:GetValue("NJR_INCOTE") == 'CIF'	
		cRetorno := "1"
	Else
		cRetorno := "2"
	EndIf	
	
	oNJR:LoadValue("NJR_TPSEVO", cRetorno )
	oView:refresh("VIEW_FIELDALG")
	
Return cRetorno

/** {Protheus.doc} fTrgNJRCon
Função criada para realizar gatilho do codigo do tipo de remessa conforme cond. pag. exportação escolhido.
@return:    cRetorno - Código do Tipo de Remessa relacionado a condição de pagamento exportação.
@author:    Rafael Kleestadt da Cruz
@since:     12/12/2017
@Uso:       OGA290 - Contrato de Venda
*/
Static Function fTrgNJRCon() //Projeto SLC
	Local oModel   := FwModelActive()
	Local oNJR     := oModel:GetModel( "NJRUNICO" )
	Local cRetorno := oNJR:GetValue("NJR_CODREM")
	Local cQuery   := ""
	Local cAlias   := GetNextAlias()

	If Empty(cRetorno)

		cQuery := " SELECT N97_CODREM "
		cQuery += " FROM " + RetSqlName("N97") + " N97 "
		cQuery += " WHERE N97.N97_MODPAG = '" + oNJR:GetValue("NJR_CONDPA") + "'"
		cQuery += " AND N97.N97_FILIAL = '" + xFilial("N97") + "'"
		cQuery += " AND N97.D_E_L_E_T_ <> '*' " 
		cQuery := ChangeQuery(cQuery)
		dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),cAlias, .F., .T.) 
		DbselectArea(cAlias)
		DbGoTop()
		If (cAlias)->(!Eof())
			cRetorno := (cAlias)->N97_CODREM
		EndIf
		(cAlias)->(DbCloseArea())

	EndIf

Return(cRetorno)

/** {Protheus.doc} fTrgNJRCon
Função criada para realizar gatilho da descrição do tipo de remessa conforme cond. pag. exportação escolhido.
@return:    cRetorno - Descrição do Tipo de Remessa relacionado a condição de pagamento exportação.
@author:    Rafael Kleestadt da Cruz
@since:     12/12/2017
@Uso:       OGA290 - Contrato de Venda
*/
Static Function fTrgNJRDes()
	Local oModel   := FwModelActive()
	Local oNJR     := oModel:GetModel( "NJRUNICO" )
	Local cRetorno := ""

	cRetorno := Posicione("N96", 1, FwXFilial("N96") +  oNJR:GetValue("NJR_CODREM"), "N96_DESREM") 

Return(cRetorno)

/*{Protheus.doc} OGA290WATP
Validação das GRID de àgio e deságio por tipo
@author jean.schulze
@since 07/08/2017
@version undefined
@param cFolha, characters, descricao
@param cCor, characters, descricao
@type function
*/
Function OGA290WATP(cFolha, cCor) //Projeto SLC
	Local lRet      := .t.
	Local aTipos    := {}
	Local nX        := 0
	Local aFolhaCor := {}

	Default cFolha  := ""
	Default cCor    := ""

	//monta a lista de dados a serem validados
	if !empty(cFolha)
		aTipos := Separa(FwFldGet("N7J_TCRTIP"), "/")
	elseif !empty(cCor)
		aTipos := Separa(FwFldGet("N7G_TCRTIP"), "/")
	endif

	For nX := 1 to Len(aTipos)	
		aAdd(aFolhaCor, substr(alltrim(aTipos[nX]), iif(!empty(cFolha),4,2),1))
	Next nX

	if !empty(cFolha) .and. aScan(aFolhaCor, {|x| alltrim(x)  == cFolha }  ) > 0
		lRet := .t.
	elseif !empty(cCor) .and. aScan(aFolhaCor, {|x| alltrim(x)  == cCor }  ) > 0
		lRet := .t.
	else
		lRet := .f.
	endif 

return lRet

/*{Protheus.doc} ValidaN7R
(Função de pos-validação da Grid N7R)
@type function
@author rafael.kleestadt
@since 02/08/2017
@version 1.0
@param oModelN7R, objeto, (FwFormGrid - N7R)
@return ${return}, ${.T. - Validado, .F. - Não Validado}
*/
Static Function ValidaN7R(oModelN7R) //Projeto SLC
	Local oModel      := FwModelActive()
	Local oModelN7R	  := oModel:GetModel( "N7RUNICO" )
	Local oModelNJR	  := oModel:GetModel( "NJRUNICO" )
	Local nX          := 0
	Local oView	      := __oViewNJR
	Local aCodRot     := {}
	Local lRet        := .T.
	Local cCodAtual   := ""
	Local cCodRota    := ""
	Local cCodCtr     := ""
	Local cTipo       := ""

	/*Validação de valores*/
	dbSelectArea( "SY9" ) 
	dbSetOrder( 1 )
	If !dbSeek( xFilial( "SY9" ) + FWFldGet('N7R_CODROT') )
		lRet := .F.
		Help("", 1, "OGA290VALPORTO")//O código informado não existe no cadastro de Portos/Aeroportos. 
	Else
		For nX := 1 to oModelN7R:Length()

			cCodRota := ALLTRIM(oModelN7R:GetValue('N7R_CODROT' , nX) )
			cCodCtr  := ALLTRIM(oModelNJR:GetValue('NJR_CODCTR' , nX) )
			cTipo    := ALLTRIM(oModelN7R:GetValue('N7R_TIPO'   , nX) )

			cCodAtual := cTipo + cCodRota

			If ASCAN(aCodRot, cCodAtual)	
				Help("", 1, "OGA290IDPORTO") //Porto/Aeroporto já informado. 
				lRet := .F.
				Exit
			EndIf

			If !oModelN7R:IsDeleted( nX )
				aAdd(aCodRot, cCodAtual) 	
			EndIf

		Next nX
	ENDiF
Return lRet

/** {Protheus.doc} OGA290FN
Função que valida o gride de dados após sair do grid
Retorna a primeira loja encontrada para fornecedor informado na grid.
@param:     cForn - Fornecedor
@return:    Loja relacionada ao fornecedor
@author:    Niara Cristina Caetano
@since:     29/08/2017  
@Uso:       OGA290 - Contratos
*/
Function OGA290FN(cForn) //Projeto SLC
	Local aArea := GetArea()
	Local cLoja := ""

	dbSelectArea("SA2")
	dbSetOrder(1)

	If dbSeek(xFilial("SA2")+cForn)
		While !SA2->(EOF()) .And. SA2->A2_COD == cForn
			cLoja := SA2->A2_LOJA
			If SA2->A2_MSBLQL == '1'
				SA2->(dbSkip())
			Else
				Exit
			EndIf
		End
	EndIf

	RestArea(aArea)

Return cLoja


/** {Protheus.doc} OGA290WH
Função para dicionário [SX3] - validação para limpar o campo de contato ao 
mudar o código do fornecedor  

@return:    lRetorno - .T. verdadeiro ou .F. falso
@author:    Niara Cristina Caetano
@since:     29/08/2017
@Uso:       OGA290 - Contrato de Venda
*/
Function OGA290WH() //Projeto SLC
	Local oField	:= FWModelActive()	
	Local oNNF		:= oField:GetModel( "NNFUNICO" )
	Local lRetorno  := .T.

	oNNF:LoadValue("NNF_CDCORR" , "")
	oNNF:LoadValue("NNF_NMCORR" , "")


Return(lRetorno)

/** {Protheus.doc} OGA290VL
Função para dicionário [SX3] - validação para verificar se o contato está relacionado ao 
fornecedor e loja selecionado. 
@return:    lRetorno - .T. verdadeiro ou .F. falso
@author:    Niara Cristina Caetano
@since:     29/08/2017
@Uso:       OGA290 - Contrato de Venda
*/
Function OGA290VL(cForn, cLoja, cCont) //Projeto SLC
	Local lRetorno  := .T.
	Local cCodEnt   := cForn + cLoja

	dbSelectArea("AC8")
	dbSetOrder(1)

	//verifica se o contato está relacionado ao fornecedor
	If dbSeek(FwxFilial("AC8") + cCont + "SA2" + FwxFilial("AC8") + cCodEnt)

		dbSelectArea("SU5")
		dbSetOrder(1)

		//verifica se o contato está inativo
		If dbSeek(FwxFilial("SU5") + cCont)
			While !SU5->(EOF()) .And. SU5->U5_CODCONT == cCont
				If SU5->U5_MSBLQL == '1' //Inativo
					Help(" ",1,"OGA290REGBLOQ")  //Este registro está bloqueado para uso. 
					lRetorno := .F.
					SU5->(dbSkip())
				Else
					Exit
				EndIf
			End
		EndIf
	Else
		lRetorno := .F.
	EndIf

Return(lRetorno)

/*{Protheus.doc} OGA290Rhvi
(Função que executa executa o filtro de construção de regras HVI da Grid N78)
@type function
@author marcelo.wesan
@since 14/08/2017
@version 1.0
@param 
@return ${return}
*/
Function OGA290Rhvi()    //Projeto SLC
	Local aCampos 	:= {}
	Local aMostra 	:= {}
	Local aOper   	:= {}
	Local aSepara 	:= {}
	Local aSepCam	:= {}
	Local cAliasH 	:= GetNextAlias()	
	Local cCampo  	:= ""
	Local cExpFil 	:= ""
	Local cExpFi2 	:= ""
	Local lDifere   := .F.
	Local nTamDes 	:= ""
	Local nTamReg 	:= ""
	Local nF      	:= 0
	Local nX      	:= 0
	Local nY      	:= 0	
	Local oField  	:= FWModelActive()	
	Local oFlN78	:= oField:GetModel( "N78HVI" )
	Local oView	 	:= __oViewNJR

	Private _lOkHvi	:= .F.

	//-Array das operações do filtro
	aAdd(aOper,{'=='	,STR0140})	//Igual a
	aAdd(aOper,{'!='	,STR0141})	//Diferente de
	aAdd(aOper,{' < '	,STR0142})	//Menor que
	aAdd(aOper,{' > '	,STR0143})	//Maior que
	aAdd(aOper,{'<='	,STR0144})	//Menor ou igual a
	aAdd(aOper,{'>='	,STR0145})	//Maior ou igual a
	aAdd(aOper,{'.AND.'	,STR0146})	// E
	aAdd(aOper,{'.OR.'	,STR0147})	// OU

	//-Array dos campos do filtro
	aAdd(aCampos,"DX7_MIC")
	aAdd(aCampos,"DX7_RES")
	aAdd(aCampos,"DX7_FIBRA")
	aAdd(aCampos,"DX7_UI")
	aAdd(aCampos,"DX7_SFI")
	aAdd(aCampos,"DX7_ELONG")
	aAdd(aCampos,"DX7_LEAF")
	aAdd(aCampos,"DX7_AREA")
	aAdd(aCampos,"DX7_CSP")
	aAdd(aCampos,"DX7_CG")
	aAdd(aCampos,"DX7_MAISB")
	aAdd(aCampos,"DX7_RD")
	aAdd(aCampos,"DX7_COUNT")
	aAdd(aCampos,"DX7_UHM")
	aAdd(aCampos,"DX7_SCI")

	DO CASE 
		CASE ( "N78_HVIREG" $ Readvar() )
		cExpFil := FwFldGet('N78_HVICMP')
		nTamDes := TamSX3("N78_HVIREG")[1]
		nTamReg := TamSX3("N78_HVICMP")[1]

		CASE ( "N7F_REGRA" $ Readvar() )
		cExpFil := FwFldGet('N7F_CAMPO')
		nTamDes := TamSX3("N7F_REGRA")[1]
		nTamReg := TamSX3("N7F_CAMPO")[1]      
	ENDCASE

	For nF := 1 to Len(aCampos) // Alimenta o Array aMostra com os campos da DX7  de HVI que possuem X3_USADO = .T.
		        SX3->(DbSetOrder(2))    //Busca por campo 
		        If SX3->(DbSeek(aCampos[nF])) .and. X3USO(SX3->X3_USADO) 
		aAdd(aMostra,aCampos[nF])
		        EndIf 
	Next nF

	cExpFil := BuildExpr("DX7",/*[ oWnd ]*/ ,ALLTRIM(cExpFil),/*[ lTopFilter ]*/,{||OGA290BOK()},/*[ oDlg ]*/,/*[ aUsado ]*/aMostra,STR0139,/*[ nRow ]*/,/*[ nCol ]*/,/*aCampos*/,/*[ lVisibleTopFilter ] */,.F.,)

	__cRet := cExpFil

	If __lValid .AND. AllTrim(__cNewVal) == AllTrim(cExpFil)
		__lValid 	:= .F.		
		__cRet 		:= AllTrim(__cOldVal) 
		__cNewVal	:= ""
		__lFiltr 	:= .T.
		_lOkHvi	:= .F.
		Return .T.
	ElseIf AllTrim(__cNewVal) == AllTrim(cExpFil)
		__cRet 		:= AllTrim(__cOldHvi)
		_lOkHvi 	:= .F.
		Return .T.	
	EndIf

	_lOkHvi := .F.

	__cCampo 	:= cExpFil
	cExpFi2 	:= __cCampo

	//--Separa a variavel com o retorno do filtro
	//--Para tratamento se regra agrupa ou não
	aSepara := Separa(cExpFil," ")

	//--Varre os campos do filtro
	For nX := 1 to Len(aMostra)
		//--Varre os campos para separar os campos de valores
		For nY := 1 To Len(aSepara) 
			aSepara[nY] := StrTran(aSepara[ny],"(",'',,)
			If aSepara[ny] == aMostra[nx]
				//--Adiciona somente os campos que contem no array aMostra
				Aadd(aSepCam , aSepara[ny]) 
			EndIf 
		Next nY
	Next nX
	//--Varre os campos da regra
	For nX := 1 To Len(aSepCam)
		//--Se for ultimo do array
		If nx+1 > Len(aSepCam)
			If aSepCam[nx] != aSepCam[nx]
				//--variavel que identifica se existe na regra campos DX7 diferentes
				//--se SIm varivel é verdadeira ex: Dx7_Mic Dx7_Res
				lDifere := .T.
			EndIf  		
		Else
			If aSepCam[nx] != aSepCam[nx+1]
				//--variavel que identifica se existe na regra campos DX7 diferentes
				//--se SIm varivel é verdadeira ex: Dx7_Mic Dx7_Res	 		
				lDifere := .T.
			EndIf 
		EndIf 
	Next nX

	//--variavel que identifica se existe na regra campos DX7 diferentes
	//--se SIm varivel é verdadeira ex: Dx7_Mic Dx7_Res
	If lDifere
		//Verifica na SX3 se o campo "N78_HVIAGR" é usado ou não
		SX3->(DbSetOrder(2))
		If SX3->(DbSeek("N78_HVIAGR")) .and. X3USO(SX3->X3_USADO) 
			//--Altera o campo para SIM 
			oFlN78:SetValue("N78_HVIAGR", '1')	//SIM AGRUPA
			oView:Refresh("VIEW_HVIGRD") 		//Aplica o refresh na grid HVI
		EndIf
	Else 
		//Verifica na SX3 se o campo "N78_HVIAGR" é usado ou não
		SX3->(DbSetOrder(2))
		//--Altera o campo para NAO 
		If SX3->(DbSeek("N78_HVIAGR")) .and. X3USO(SX3->X3_USADO) 
			oFlN78:SetValue("N78_HVIAGR", '2')	//NAO AGRUPA
			oView:Refresh("VIEW_HVIGRD") 		//Aplica o refresh na grid HVI
		EndIf	
	EndIf

	For nX := 1 to Len(aMostra)// Realiza o tratamento de replace nos campos da regra
		If .NOT. Empty(AGRTITULO(aMostra[nX]))
			cExpFi2 := StrTran(cExpFi2,aMostra[nX],AGRTITULO(aMostra[nX]),, )
		EndIf
	Next nX

	For nY :=  1 to Len(aOper)// Realiza o tratamento de replace nas operações da regra
		cExpFi2  := StrTran(cExpFi2,aOper[nY][1],aOper[nY][2] ,, )
	Next nY	

	If  nTamReg == nTamDes  // Valida se os campos N78_HVIREG e N78_HVICMP  possuem o mesmo tamanho
		If Len(cExpFi2) <= nTamReg // Valida se a regra cabe no campo N78_HVIREG 
			__cRet := cExpFi2
		Else
			__cRet := ""
			Help(" ",1,"OGA290RHVITAM ")//Regra possui tamanho maior que o campo N78_HVIREG!// Altere a regra ou o tamanho do campo N78_HVIREG!
			return .F.
		EndIf
	Else
		__cRet := ""
		Help(" ",1,"OGA290RHVITAC ")//Os campos N78_HVIREG e N78_HVICMP possuem tamanhos diferentes. // Favor igualar o tamanho dos campos N78_HVIREG e N78_HVICMP.
		return .F.
	EndIf	

	__lFiltr := .T.
Return .t.

/*{Protheus.doc} OGA290RetR
(Função que retorna a expressão montada no  filtro de regras HVI da Grid N78)
@type function
@author marcelo.wesan
@since 14/08/2017
@version 1.0
@param 
@return ${return}
*/
Function OGA290RetR()  //Projeto SLC

Return (__cRet)

/*{Protheus.doc} OGA290BOK
(Função executada no quinto parametro da função BuildExpr )
@type function
@author marcelo.wesan
@since 14/08/2017
@version 1.0
@param 
@return ${return}
*/

Function OGA290BOK() //Projeto SLC

	_lOkHvi := .T.

Return 

/*{Protheus.doc} ValidaN84
(Função de pos-validação da Grid N84)
@type function
@author Marcelo Ferrari
@since 28/08/2017
@version 1.0
@param ValidaN84, objeto, (FwFormGrid - N84)
@return ${return}, ${.T. - Validado, .F. - Não Validado}
*/
Static Function ValidaN84(oMdGrid) //Projeto SLC

	Local lRet 		:= .T.
	Local nIt		:= 0
	Local oModel	:= oMdGrid:GetModel()
	Local oModelNJR	:= oModel:GetModel("NJRUNICO")
	Local oModelN84	:= oModel:GetModel("N84UNICO")
	Local nTotal    := 0
	Local cTipo     := ""
	Local cTipoLn   := ""
	Local nMaxValor := 0
	Local lExiste   := .F.


	nTotal    := 0
	cTipoLn := ""
	For nIt := 1 TO oModelN84:Length()
		//Guarda o tipo valor da linha corrente do For nIt que pode ser do xValueNew ou do GetValue
		If oModelN84:IsDeleted(nIt)
			Loop
		EndIF
		cTipoLn := (oModelN84:GetValue("N84_TIPVAL", nIt))
		If Empty(cTipo)
			//Guarda o primeiro tipo encontrado para Tipo Valor
			cTipo := cTipoLn
		Else
			//Compara o tipo da linha corrente com o Tipo da primeira linha
			If cTipoLn != cTipo
				Help(" ",1,"OGA290N84TIPO") // # O Tipo de valor divergente.  // O Tipo de valor deve ser igual para todas as condições de pagamento informadas.
				//OGA290SFLD(FLDALG, FLDALGTTIPO) 
				lRet := .F.  //Indica que existe uma inconsistência e não irá gerar a previsão financeira ainda
				Return lRet
			EndIF
		EndIf

		If (oModelN84:GetValue("N84_TIPVAL", nIt)) = '1'  //Quantidade
			nTotal += (oModelN84:GetValue("N84_QTDE", nIt))
		Else
			nTotal += (oModelN84:GetValue("N84_PCT", nIt))
		EndIf
		lExiste := .T.
	Next nIt

	nMaxValor := IIF(cTipo=="1", (oModelNJR:GetValue("NJR_QTDINI")), 100  )
	If lRet .AND. lExiste
		If nMaxValor != nTotal
			lRet := .F.
			If cTipo == "1"
				Help(" ",1,"OGA290N84QTD") //"A soma das quantidade é superior ao limite do contrato"
			Else
				Help(" ",1,"OGA290N84PCT") //A soma dos percentuais deve estar entre 0 (zero) e 100 (cem)
			EndIF  
		EndIf
	EndIf 
Return lRet

/*{Protheus.doc} OGA290QDV
(Função que calcula a quantidade vinculada de Fardos - Executado pelo gatilho 
@type function
@author Daniel Maniglia A. Silva
@since 13/09/2017
@version 1.0
@param 
@return nQtdVic
*/

Function OGA290QDV()  //Projeto SLC

	Local cAliasQDV	 := GetNextAlias()
	Local cFiltro    := ""
	Local nQtdVinc	 := 0 	
	Local cSequen	:= N78->N78_SEQUEN
	Local cRetorno  := 0
	Local cCodCtr 	:= N78->N78_CODCTR
	cFiltro += " AND N87.N87_SEQUEN = '" + cSequen+"' " + ; 
	" AND N87.N87_CODCTR = '" + cCodCtr+"' " + ; 
	" AND DXP.DXP_CODCTP = '" + cCodCtr+"' "
	cFiltro := "%" + cFiltro + "%" 


	//monta a query de busca da quantidade de fardos vinculados (N87)
	BeginSql Alias cAliasQDV

	SELECT SUM(DXI.DXI_PSLIQU) as DXI_PSLIQU
	FROM %Table:N87% N87 
	INNER JOIN %Table:DXI% DXI ON  DXI.DXI_SAFRA  = N87.N87_SAFRA
	AND DXI.DXI_ETIQ   = N87.N87_ETIQ
	AND DXI.%notDel%
	INNER JOIN %Table:DXD% DXD ON  DXI.DXI_FILIAL  = DXD.DXD_FILIAL
	AND DXI.DXI_SAFRA   = DXD.DXD_SAFRA
	AND DXI.DXI_BLOCO   = DXD.DXD_CODIGO
	AND DXD.%notDel%
	INNER JOIN %Table:DXQ% DXQ ON  DXQ.DXQ_FILORG  = DXD.DXD_FILIAL 
	AND DXQ.DXQ_BLOCO   = DXD.DXD_CODIGO
	AND DXQ.DXQ_CODRES  = DXI.DXI_CODRES
	AND DXQ.%notDel%  
	INNER JOIN %Table:DXP% DXP ON  DXP.DXP_CODIGO  = DXQ.DXQ_CODRES
	AND DXP.DXP_FILIAL  = DXQ.DXQ_FILIAL
	AND DXP.%notDel%       
	WHERE N87.%notDel%
	%exp:cFiltro% 
	EndSQL


	DbselectArea( cAliasQDV )
	DbGoTop()

	While ( cAliasQDV )->( !Eof() )
		cRetorno := (cAliasQDV)->DXI_PSLIQU
		(cAliasQDV)->(dbSkip())
	EndDo

	(cAliasQDV)->(dbCloseArea())	

return cRetorno

/*{Protheus.doc} OGA290QAV
(Função que calcula a quantidade a vincular dos fardos - Executado pelo gatilho 
@type function
@author Daniel Maniglia A. Silva
@since 13/09/2017
@version 1.0
@param 
@return nQtdAvi
*/
Function OGA290QAV(cChamada) //Projeto SLC
	Local cFiltro    := ""
	Local nQtdVinc	 := 0 	
	Local nOutPer	:= 0 
	Local cRetorno  := 0
	Local nQtdVin	:= 0 
	Local cTipReg 	:= ''
	Local nOutCod   := ''
	Local oModel    := FWModelActive()
	Local oModelN78O := oModel:GetModel( "N78OUTROS" )


	If cChamada = 'G' //gatilho 
		nOutPer := M->N78_OUTPER
		nOutCod := oModelN78O:GetValue("N78_OUTCOD")
		cTipReg := GetDataSql("SELECT N7K_VINCUL FROM " + RetSqlName("N7K") +" N7K WHERE N7K_FILIAL = '" + FWxFilial( "N7K" ) + "'" +  " AND N7K_CODIGO = '" + nOutCod + "'")
	Else // MODEL_FIELD_INIT
		nOutPer := N78->N78_OUTPER
		cTipReg := GetDataSql("SELECT N7K_VINCUL FROM " + RetSqlName("N7K") +" N7K WHERE N7K_FILIAL = '" + FWxFilial( "N7K" ) + "'" +  " AND N7K_CODIGO = '" + N78->N78_OUTCOD + "'") 
	EndIF 

	If cTipReg == '2' //se a regra vincula blocos 
		nQtdVin	:= OGA290QDV() //busca a quantidade já vinculada
		cRetorno := ((nOutPer * NJR->NJR_QTDINI)/100) - nQtdVin
		If cChamada = 'G'
		   cRetorno := ((nOutPer * NJR->NJR_QTDINI)/100) - oModelN78O:GetValue("N78_QTDVDA ")
		EndIf
	EndIf 	

	If cRetorno < 0 
		cRetorno := 0 
	EndIF 	

return cRetorno

/*{Protheus.doc} OGA290TPC
(Função que inicializa o campo Tipo Cliente da Cadência conforme cadastro de cliente
@type function
@author Tamyris Ganzenmueller
@since 11/12/2017
@version 1.0
@param 
@return cRetorno
*/
Function OGA290TPC(nOpc) //Projeto SLC
	Local oModel    := FWModelActive()
	Local oModelNJR := oModel:GetModel( "NJRUNICO" )
	Local oModelNNY := oModel:GetModel( "NNYUNICO" )
	
	Local cCodEnt   := oModelNJR:GetValue("NJR_CODENT")
	Local cLojEnt   := oModelNJR:GetValue("NJR_LOJENT")
	Local xRetorno  := .T. //Valor inicial
	Local nx        := 0
	Local cCgc      := ''
	Local cTpCli    := ''
	
	If !Empty(cCodEnt) .And. !Empty(cLojEnt)
		cCgc := Posicione("NJ0",1,xFilial("NJ0")+ cCodEnt+cLojEnt,"NJ0_CGC" )
		If !Empty(cCgc)
			cTpCli := Posicione("SA1",3,xFilial("SA1")+ cCgc,"A1_TIPO" )
		EndIf
	EndIF
	
	If nOpc == '2' //Gatilho
		IF !Empty(cTpCli)
			oModel:LoadValue( "NNYUNICO", "NNY_TIPCLI", cTpCli )
		EndIF
	Else
		xRetorno := IIF(Empty(cTpCli),'F',cTpCli)
	EndIF
	
return xRetorno

/*{Protheus.doc} fVldPosNJR
Função para validar antes da confirmação do modelo

@author 	Ana Laura Olegini
@since 		25/09/2017
@version 	1.0
@param 		oField 		- Objeto	- Modelo 
@return 	lRetorno	- Logico	- Retorno .f. ou .t.
*/
Static Function fVldPosNJR(oField)  //Projeto SLC
	Local oFldModel	:= oField:GetModel()
	Local oModelNJR := oFldModel:GetModel("NJRUNICO")
	Local cCodPro   := oModelNJR:GetValue( "NJR_CODPRO" )
	Local cTabela   := oModelNJR:GetValue( "NJR_TABELA" )
	Local lRetorno  := .T.

	If __lLib1220 .AND. .NOT. IsInCallStack("OGA700") //__lLib1220 - proteção fonte SLC
		//Se o produto não for do tipo algodao .F. e campo tabela estiver vazio
		If .NOT. AGRTPALGOD(cCodPro) .AND. Empty(cTabela)
			Help(" ",1,"OGA290VLDPOS ") //Favor informar a tabela de classificação para o produto.
			lRetorno := .F.
		EndIf
	EndIf

Return(lRetorno)

/** {Protheus.doc} OGA290WHN
Função para dicionário [SX3] - when para excluir o campo NNF_FATCON quando o tipo da comissão for diferente de pontos.
Essa função esta sendo utilizada no when do campo NNF_MODCOM

@return:    lRetorno - .T. verdadeiro ou .F. falso
@author:    Ana Laura Olegini
@since:     03/10/2017
@Uso:       OGA290 - Contrato de Venda
*/
Function OGA290WHN(oModelNNF, cCampo, xNewValue, xOldValue) //Projeto SLC
	Local oModel	:= oModelNNF:GetModel()
	Local oNNF		:= oModel:GetModel( "NNFUNICO" )
	Local lRetorno  := .T.

	If cCampo == "NNF_MODCOM" .AND. xNewValue <> '3'
		oNNF:LoadValue("NNF_FATCON" , 0)
	EndIf
Return(lRetorno)

/*{Protheus.doc} OGA290NGCW
Bloqueio de Edição de Campos do Contrato
@author jean.schulze
@since 05/10/2017
@version undefined
@type function
*/
Function OGA290NGCW() //when de campo de negócio e versão  //Projeto SLC  
	Local lret    := .t.
	Local oModel  := FWModelActive()
	Local cCodCtr := nil

	If __lLib1220 .and. !(IsInCallStack("OGX700CTR")) //__lLib1220 - proteção fonte SLC
		If TYPE("M->NJR_CODNGC") <> "U" //verifica se está em memória
			lret := (empty(M->NJR_CODNGC) .and. empty(M->NJR_VERSAO))
		ElseIf Valtype(oModel) == "O" //objeto
			if oModel:GetId() $ "OGA260|OGA270|OGA280|OGA290" 
				lret := (empty(oModel:GetValue("NJRUNICO","NJR_CODNGC")) .and. empty(oModel:GetValue("NJRUNICO","NJR_VERSAO")))
			ElseIf oModel:GetId() == "OGA335" //aditações e subtrações
				cCodCtr := oModel:GetValue("NNWUNICO","NNW_CODCTR") 
				lret := (empty(Posicione("NJR", 1, FwXFilial("NJR") +  cCodCtr, "NJR_CODNGC") ) .and. empty(Posicione("NJR", 1, FwXFilial("NJR") + cCodCtr, "NJR_VERSAO")))
			EndIf	
		EndIf
	EndIf

return lret 

/** {Protheus.doc} fVldNJR1
Função para tornar obrigatórios determinados campos, quando o tipo de contrato for
MERCADO EXTERNO (NJR_TIPMER == 2)

@return:    cMsg - Mensagem com as informações não preenchidas.
@author:    Janaina F B Duarte
@since:     04/10/2017
@Uso:       OGA290 - Contrato de Venda
*/
Static Function fVldNJR1()
	Local cMsg      := ""

	if Empty(NJR->NJR_CONDPA )
	 	if Empty(cMsg) 
	 		cMsg :=  STR0155 + _CRLF + _CRLF  //"Para contrato do tipo Mercado Externo, os seguintes campos são obrigatórios: "
	 	endIf
		cMsg := cMsg + "* " + STR0156 + _CRLF  //"Modalidade Pagamento Exportação"
	EndIf
	if Empty(NJR->NJR_INCOTE)
	 	if Empty(cMsg) 
	 		cMsg :=  STR0155 + _CRLF + _CRLF  //"Para contrato do tipo Mercado Externo, os seguintes campos são obrigatórios: "
	 	endIf
		cMsg := cMsg + "* " + STR0157 + _CRLF  //"INCOTERM"
	endIf
	if Empty(NJR->NJR_VIA)
	 	if Empty(cMsg) 
	 		cMsg :=  STR0155 + _CRLF + _CRLF  //"Para contrato do tipo Mercado Externo, os seguintes campos são obrigatórios: "
	 	endIf
		cMsg := cMsg + "* " + STR0158 + _CRLF //"Via de Transporte"
	endif
	if Empty(NJR->NJR_CODEMB) 	
	 	if Empty(cMsg) 
	 		cMsg :=  STR0155 + _CRLF + _CRLF  //"Para contrato do tipo Mercado Externo, os seguintes campos são obrigatórios: "
	 	endIf
		cMsg := cMsg + "* " + STR0159 + _CRLF //"Embalagem"
	endIf
	if Empty(NJR->NJR_VLRUNI) 	
	 	if Empty(cMsg) 
	 		cMsg :=  STR0155 + _CRLF + _CRLF  //"Para contrato do tipo Mercado Externo, os seguintes campos são obrigatórios: "
	 	endIf
		cMsg := cMsg + "* " + STR0162 + _CRLF  //"Valor Unitário"
	endIf
	
Return cMsg

/*{Protheus.doc} OGA290VNGC
//Consulta de negociação por contrato.
@author roney.maia
@since 11/10/2017
@version 6
@param cCodNgc, characters, Código do negócio
@type function
/*/
Function OGA290VNGC(cCodNgc) //Projeto SLC

	Local aArea	:= GetArea()
	Local nRet	:= 0

	If .NOT. Empty(cCodNgc) // Se o contrato possui um novo negócio
		dbSelectArea('N79')

		If N79->(dbSeek(FwXFilial('N79') + cCodNgc)) 
			nRet := FWExecView( , 'OGA700', MODEL_OPERATION_VIEW, , {|| .T.}, , 20 / 100) // Abre a rotina de Negociação em modo de visualização
		Endif

		RestArea(aArea)
	Else
		Help(" ",1,"OGA290NGC00001") // O contrato informado não possui um novo negócio
	EndIf

Return

/** {Protheus.doc} OGA290VLMB
Descrição:  Validação do campo MES/BOLSA REFERENCIA
@param:     Nil
@author:    Marcelo Ferrari
@since:     31/10/2016
@Uso:       OGA290 
*/
Function OGA290VLMB(cOrig)
	
	Local aArea		:= GetArea()
	Local lRet      := .F.
	Local oModel    := FwModelActive()
	Local oModelNNY	:= oModel:GetModel("NNYUNICO")
	Local cMesBol   := oModelNNY:GetValue("NNY_MESBOL")
	Local cVMesBol  := oModelNNY:GetValue("NNY_MESANO")
	Local dIniCad   := oModelNNY:GetValue("NNY_DATINI")
	Local cMesEmb   := oModelNNY:GetValue("NNY_MESEMB")
	Local dFimCad   := oModelNNY:GetValue("NNY_DATFIM")
	Local cMesEmbN	:= ""

	If cOrig == 1
	   If !Empty(cMesBol)
	      lRet := cMesBol >= AnoMes(dIniCad) 
	   EndIf
	ElseIf cOrig == 3 
		If !Empty(cMesEmb)
			cMesEmbN := AGRMesAno(cMesEmb, 1)
			If Alltrim(cMesEmbN) == "000000" .OR. !(cMesEmbN == cMesEmb)
				Help(" ", 1, "OGA290NNY00001") //"AJUDA #"A data informada deve seguir o modelo de mês/ano. Exemplo: mm/aaaa."
				RestArea(aArea)
				Return .F.
			ElseIf AGRMesAno(cMesEmbN, 2) < AnoMes(dFimCad)
				Help(" ", 1, "OGA290NNY00002") //"AJUDA #"O mês de embarque informado é inferior a data final da cadência."
				RestArea(aArea)
				Return .F.
			EndIf
		EndIf
		lRet := .T.	
	Else
	   If !Empty(cVMesBol)
	      cVMesBol := AGRMesAno(cVMesBol, 0)
	      lRet := cVMesBol >= AnoMes(dIniCad) 
	   EndIf
	EndIf
	
	If !lRet
	   Help(" ",1,"NNY_VMESAN") //Help do campo N7A_VMESAN => Campo para informar o mês/ano para bolsa. Informar nos formatos mmm/aaaa ou mm/aaaa.
	EndIf
	
	RestArea(aArea)
Return lRet