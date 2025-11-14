#INCLUDE "PROTHEUS.CH" 
#INCLUDE "FWMVCDEF.CH" 
#INCLUDE "TAFA298.CH" 
//-------------------------------------------------------------------
/*/{Protheus.doc} TAFA298
Espetáculo Desportivo

@author Leandro Prado
@since 10/02/2014
@version 1.0

/*/ 
//-------------------------------------------------------------------
Function TAFA298()

Local cTitulo, cMensagem	:= ""
Local oBrw	:=  FWmBrowse():New()

// Variável que indica se o ambiente é válido para o eSocial
If !TafVldAmb("2")

	cTitulo :=  STR0021 // #"Dicionário Incompatível"
	cMensagem := TafAmbInvMsg()
	
	Aviso( cTitulo, cMensagem, { STR0022 }, 3 ) // #"Encerrar"
	
Else
	oBrw:SetDescription(STR0001) //'Espetáculo Desportivo'
	oBrw:SetAlias('CRS')
	oBrw:SetMenuDef( 'TAFA298' )
	oBrw:SetFilterDefault( "CRS_ATIVO == '1'" ) //Filtro para que apenas os registros ativos sejam exibidos ( 1=Ativo, 2=Inativo )
	oBrw:AddLegend( "CRS_EVENTO == 'I' ", "GREEN", STR0001 ) //"Registro Incluído" )
	oBrw:AddLegend( "CRS_EVENTO == 'A' ", "YELLOW", STR0002 ) //"Registro Alterado" )
	oBrw:AddLegend( "CRS_EVENTO == 'E' ", "RED", STR0003 )  //"Registro Excluído" )
	
	oBrw:Activate()

EndIf

Return
//-------------------------------------------------------------------
/*/{Protheus.doc} MenuDef
Funcao generica MVC com as opcoes de menu

@author Leandro Prado
@since 10/02/2014
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function MenuDef()

Local aFuncao := {}
Local aRotina := {}

Aadd( aFuncao, { "" , "TAF298Xml" , "1" } )
Aadd( aFuncao, { "" , "Taf298Vld" , "2" } )
Aadd( aFuncao, { "" , "xFunHisAlt( 'CRS', 'TAFA298' )" , "3" } )

lMenuDif := Iif( Type( "lMenuDif" ) == "U", .F., lMenuDif )

If lMenuDif
	ADD OPTION aRotina Title "Visualizar" Action 'VIEWDEF.TAFA298' OPERATION 2 ACCESS 0
Else
	aRotina	:=	xFunMnuTAF( "TAFA298" , , aFuncao)
EndIf

Return( aRotina )

//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Funcao generica MVC do model

@return oModel - Objeto do Modelo MVC

@author Leandro Prado
@since 10/02/2014
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ModelDef()

Local oStruCRS := FWFormStruct( 1, 'CRS' )
Local oStruCRT := FWFormStruct( 1, 'CRT' )
Local oStruCUG := FWFormStruct( 1, 'CUG' )
Local oStruCUH := FWFormStruct( 1, 'CUH' )
Local oStruCUI := FWFormStruct( 1, 'CUI' )
Local oStruCUJ := FWFormStruct( 1, 'CUJ' )
Local oStruCUK := FWFormStruct( 1, 'CUK' )
Local oStruCUL := FWFormStruct( 1, 'CUL' )
Local oModel := MPFormModel():New( 'TAFA298' , , , {|oModel| SaveModel(oModel)})

lVldModel := Iif( Type( "lVldModel" ) == "U", .F., lVldModel )

If lVldModel
	oStruCRS:SetProperty( "*", MODEL_FIELD_VALID, {|| lVldModel }) 		
EndIf

oModel:AddFields('MODEL_CRS', /*cOwner*/, oStruCRS)
// Tabela CRT - Estabelecimento
oModel:AddGrid("MODEL_CRT","MODEL_CRS",oStruCRT)
oModel:GetModel("MODEL_CRT"):SetOptional(.F.)
oModel:GetModel("MODEL_CRT"):SetUniqueLine({"CRT_TPINSC", "CRT_NRINSC"})
oModel:SetRelation("MODEL_CRT",{ {"CRT_FILIAL","xFilial('CRT')"}, {"CRT_ID","CRS_ID"}, {"CRT_VERSAO","CRS_VERSAO"} },CRT->(IndexKey(1)) )

// Tabela CUG - BOLETIM
oModel:AddGrid("MODEL_CUG","MODEL_CRT",oStruCUG)
oModel:GetModel("MODEL_CUG"):SetOptional(.F.)
oModel:GetModel("MODEL_CUG"):SetUniqueLine({"CUG_NBOLET"})
oModel:SetRelation("MODEL_CUG",{ {"CUG_FILIAL","xFilial('CUG')"}, {"CUG_ID","CRS_ID"}, {"CUG_VERSAO","CRS_VERSAO"}, {"CUG_TPINSC","CRT_TPINSC"}, {"CUG_NRINSC","CRT_NRINSC"} },CUG->(IndexKey(1)) )

// Tabela CUH - INFORMAÇÃO SOBRE INGRESSOS
oModel:AddGrid("MODEL_CUH","MODEL_CUG",oStruCUH)
oModel:GetModel("MODEL_CUH"):SetOptional(.F.)
oModel:GetModel("MODEL_CUH"):SetUniqueLine({"CUH_CNPJRE", "CUH_TINSCR", "CUH_NUMINS"})
oModel:SetRelation("MODEL_CUH",{ {"CUH_FILIAL","xFilial('CUH')"}, {"CUH_ID","CRS_ID"}, {"CUH_VERSAO","CRS_VERSAO"}, {"CUH_TPINSC","CRT_TPINSC"}, {"CUH_NRINSC","CRT_NRINSC"}, {"CUH_NBOLET","CUG_NBOLET"} },CUH->(IndexKey(1)) )

// Tabela CUI - RECEITA DE VENDAS DE INGRESSOS
oModel:AddGrid("MODEL_CUI","MODEL_CUG",oStruCUI)
oModel:GetModel("MODEL_CUI"):SetOptional(.F.)
oModel:GetModel("MODEL_CUI"):SetUniqueLine({"CUI_TPINGR", "CUI_TPRECO"})
oModel:SetRelation("MODEL_CUI",{ {"CUI_FILIAL","xFilial('CUI')"}, {"CUI_ID","CRS_ID"}, {"CUI_VERSAO","CRS_VERSAO"}, {"CUI_TPINSC","CRT_TPINSC"}, {"CUI_NRINSC","CRT_NRINSC"}, {"CUI_NBOLET","CUG_NBOLET"} },CUI->(IndexKey(1)) )

// Tabela CUJ - OUTRAS RECEITAS
oModel:AddGrid("MODEL_CUJ","MODEL_CUG",oStruCUJ)
oModel:GetModel("MODEL_CUJ"):SetOptional(.T.)
oModel:GetModel("MODEL_CUJ"):SetUniqueLine({"CUJ_TPREC", "CUJ_VLRREC"})
oModel:SetRelation("MODEL_CUJ",{ {"CUJ_FILIAL","xFilial('CUJ')"}, {"CUJ_ID","CRS_ID"}, {"CUJ_VERSAO","CRS_VERSAO"}, {"CUJ_TPINSC","CRT_TPINSC"}, {"CUJ_NRINSC","CRT_NRINSC"}, {"CUJ_NBOLET","CUG_NBOLET"} },CUJ->(IndexKey(1)) )

// Tabela CUK - DESPESAS
oModel:AddGrid("MODEL_CUK","MODEL_CUG",oStruCUK)
oModel:GetModel("MODEL_CUK"):SetOptional(.T.)
oModel:GetModel("MODEL_CUK"):SetUniqueLine({"CUK_TPDESP", "CUK_VLRDES"})
oModel:SetRelation("MODEL_CUK",{ {"CUK_FILIAL","xFilial('CUK')"}, {"CUK_ID","CRS_ID"}, {"CUK_VERSAO","CRS_VERSAO"}, {"CUK_TPINSC","CRT_TPINSC"}, {"CUK_NRINSC","CRT_NRINSC"}, {"CUK_NBOLET","CUG_NBOLET"} },CUK->(IndexKey(1)) )

// Tabela CUL - DETALHAMENTO DE MÃO DE OBRA
oModel:AddGrid("MODEL_CUL","MODEL_CUK",oStruCUL)
oModel:GetModel("MODEL_CUL"):SetOptional(.T.)
oModel:GetModel("MODEL_CUL"):SetUniqueLine({"CUL_CPFTRB"})
oModel:SetRelation("MODEL_CUL",{ {"CUL_FILIAL","xFilial('CUL')"}, {"CUL_ID","CRS_ID"}, {"CUL_VERSAO","CRS_VERSAO"}, {"CUL_TPINSC","CRT_TPINSC"}, {"CUL_NRINSC","CRT_NRINSC"}, {"CUL_NBOLET","CUG_NBOLET"}, {"CUL_TPDESP","CUK_TPDESP"}, {"CUL_VLRDES","CUK_VLRDES"} },CUL->(IndexKey(1)) )

oModel:GetModel('MODEL_CRS'):SetPrimaryKey({'CRS_FILIAL', 'CRS_ID', 'CRS_VERSAO'})


Return oModel
//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
Funcao generica MVC do View

@return oView - Objeto da View MVC

@author Leandro Prado
@since 10/02/2014
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ViewDef()

Local oModel   := FWLoadModel( 'TAFA298' )
Local oStruCRS := FWFormStruct( 2, 'CRS' )
Local oStruCRT := FWFormStruct( 2, 'CRT' )
Local oStruCUG := FWFormStruct( 2, 'CUG' )
Local oStruCUH := FWFormStruct( 2, 'CUH' )
Local oStruCUI := FWFormStruct( 2, 'CUI' )
Local oStruCUJ := FWFormStruct( 2, 'CUJ' )
Local oStruCUK := FWFormStruct( 2, 'CUK' )
Local oStruCUL := FWFormStruct( 2, 'CUL' )
Local oView    := FWFormView():New()

oView:SetModel( oModel )
oView:AddField( 'VIEW_CRS', oStruCRS, 'MODEL_CRS' )
oView:EnableTitleView( 'VIEW_CRS', STR0020) //“Indicador de Apuração”. 

oView:AddGrid("VIEW_CRT",oStruCRT,"MODEL_CRT")
oView:EnableTitleView("VIEW_CRT", STR0005 )//'Estabelecimento'

oView:AddGrid("VIEW_CUG",oStruCUG,"MODEL_CUG")
oView:EnableTitleView("VIEW_CUG", STR0006 )//'Boletim'

oView:AddGrid("VIEW_CUH",oStruCUH,"MODEL_CUH")
oView:EnableTitleView("VIEW_CUH", STR0007 )//'Informações - Ingressos'

oView:AddGrid("VIEW_CUI",oStruCUI,"MODEL_CUI")
oView:EnableTitleView("VIEW_CUI", STR0008 )//'Receita Vendas - Ingressos'

oView:AddGrid("VIEW_CUJ",oStruCUJ,"MODEL_CUJ")
oView:EnableTitleView("VIEW_CUJ", STR0009 )//'Outras Receitas'

oView:AddGrid("VIEW_CUK",oStruCUK,"MODEL_CUK")
oView:EnableTitleView("VIEW_CUK", STR0010 )//'Despesas'

oView:AddGrid("VIEW_CUL",oStruCUL,"MODEL_CUL")
oView:EnableTitleView("VIEW_CUL", STR0011 )//'Detalhamento da Mão de Obra') //"Horários de Intervalo"

oView:CreateHorizontalBox( 'PAINEL_ABAS', 100 )
oView:CreateFolder( 'FOLDER_GERAL', 'PAINEL_ABAS' )

oView:AddSheet( 'FOLDER_GERAL', 'ABA01', STR0001 )
oView:CreateHorizontalBox( 'CRS', 10,,, 'FOLDER_GERAL', 'ABA01' )
oView:SetOwnerView( 'VIEW_CRS', 'CRS' )

oView:CreateHorizontalBox( 'CRT', 20,,, 'FOLDER_GERAL', 'ABA01' )
oView:SetOwnerView( 'VIEW_CRT', 'CRT' )


oView:CreateHorizontalBox( 'CUG', 30,,, 'FOLDER_GERAL', 'ABA01' )
oView:SetOwnerView( 'VIEW_CUG', 'CUG' )

oView:CreateHorizontalBox( 'PAINEL_OUTRAS', 40,,, 'FOLDER_GERAL', 'ABA01' )
oView:CreateFolder( 'FOLDER_GERAL4', 'PAINEL_OUTRAS' )
oView:AddSheet( 'FOLDER_GERAL4', 'ABA01', STR0007 )
oView:AddSheet( 'FOLDER_GERAL4', 'ABA02', STR0008 )
oView:AddSheet( 'FOLDER_GERAL4', 'ABA03', STR0009 )
oView:AddSheet( 'FOLDER_GERAL4', 'ABA04', STR0010 )

oView:CreateHorizontalBox( 'CUH', 100,,, 'FOLDER_GERAL4', 'ABA01' )
oView:SetOwnerView( 'VIEW_CUH', 'CUH' )
oView:CreateHorizontalBox( 'CUI', 100,,, 'FOLDER_GERAL4', 'ABA02' )
oView:SetOwnerView( 'VIEW_CUI', 'CUI' )
oView:CreateHorizontalBox( 'CUJ', 100,,, 'FOLDER_GERAL4', 'ABA03' )
oView:SetOwnerView( 'VIEW_CUJ', 'CUJ' )
oView:CreateHorizontalBox( 'CUK', 50,,, 'FOLDER_GERAL4', 'ABA04' )
oView:SetOwnerView( 'VIEW_CUK', 'CUK' )

oView:CreateHorizontalBox( 'CUL', 50,,, 'FOLDER_GERAL4', 'ABA04' )
oView:SetOwnerView( 'VIEW_CUL', 'CUL' )

lMenuDif := Iif( Type( "lMenuDif" ) == "U", .F., lMenuDif )

If !lMenuDif
	xFunRmFStr(@oStruCRS, 'CRS')
EndIf

Return oView

//-------------------------------------------------------------------
/*/{Protheus.doc} SaveModel
Funcao de gravacao dos dados, chamada no final, no momento da
confirmacao do modelo

@Param  oModel -> Modelo de dados

@Return .T.

@Author Leandro Prado
@Since 10/02/2014
@Version 1.0
/*/
//-------------------------------------------------------------------
Static Function SaveModel( oModel )
                          
Local cVerAnt    := ""  
Local cProtocolo := ""
Local cVersao    := ""
Local cEvento    := ""
Local cChvRegAnt := ""
Local nOperation := oModel:GetOperation()

Local nlI, nlY   := 0

Local nCRT, nCRTAdd := 0
Local nCUG, nCUGAdd := 0
Local nCUH, nCUHAdd := 0
Local nCUI, nCUIAdd := 0
Local nCUJ, nCUJAdd := 0
Local nCUK, nCUKAdd := 0
Local nCUL, nCULAdd := 0
   
Local aGravaCRS := {}
Local aGravaCRT := {}
Local aGravaCUG := {}
Local aGravaCUH := {}
Local aGravaCUI := {}
Local aGravaCUJ := {}
Local aGravaCUK := {}
Local aGravaCUL := {}

Local oModelCRS  := Nil
Local oModelCRT  := Nil
Local oModelCUG  := Nil
Local oModelCUH  := Nil
Local oModelCUI  := Nil
Local oModelCUJ  := Nil
Local oModelCUK  := Nil
Local oModelCUL  := Nil

Begin Transaction 
	
	If nOperation == MODEL_OPERATION_INSERT
		oModel:LoadValue( 'MODEL_CRS', 'CRS_VERSAO', xFunGetVer() )
		FwFormCommit( oModel )  
		
	ElseIf nOperation == MODEL_OPERATION_UPDATE .Or. nOperation == MODEL_OPERATION_DELETE 

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Seek para posicionar no registro antes de realizar as validacoes,³
		//³visto que quando nao esta pocisionado nao eh possivel analisar   ³
		//³os campos nao usados como _STATUS                                ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	    CRS->( DbSetOrder( 3 ) )
	    If CRS->( MsSeek( xFilial( 'CRS' ) + CRS->CRS_ID + '1' ) )
	    	    
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Se o registro ja foi transmitido³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		    If CRS->CRS_STATUS $ ( "2|3|4" ) 
				
				If nOperation == MODEL_OPERATION_DELETE 
				   	Aviso( STR0016, STR0017+CRLF+CRLF+STR0018, { STR0019 } )
				Else
			      
					oModelCRS := oModel:GetModel( 'MODEL_CRS' )     
					oModelCRT := oModel:GetModel( 'MODEL_CRT' )     
					oModelCUG := oModel:GetModel( 'MODEL_CUG' )     
					oModelCUH := oModel:GetModel( 'MODEL_CUH' )     
					oModelCUI := oModel:GetModel( 'MODEL_CUI' )     
					oModelCUJ := oModel:GetModel( 'MODEL_CUJ' )     
					oModelCUK := oModel:GetModel( 'MODEL_CUK' )     
					oModelCUL := oModel:GetModel( 'MODEL_CUL' )     
											
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Busco a versao anterior do registro para gravacao do rastro³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					cVerAnt    := oModelCRS:GetValue( "CRS_VERSAO" )				
					cProtocolo := oModelCRS:GetValue( "CRS_PROTUL" )
					cEvento    := oModelCRS:GetValue( "CRS_EVENTO" )				
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Neste momento eu gravo as informacoes que foram carregadas       ³
					//³na tela, pois neste momento o usuario ja fez as modificacoes que ³
					//³precisava e as mesmas estao armazenadas em memoria, ou seja,     ³
					//³nao devem ser consideradas neste momento                         ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					For nlI := 1 To 1
						For nlY := 1 To Len( oModelCRS:aDataModel[ nlI ] )			
							Aadd( aGravaCRS, { oModelCRS:aDataModel[ nlI, nlY, 1 ], oModelCRS:aDataModel[ nlI, nlY, 2 ] } )
						Next
					Next	       						
					
					For nCRT := 1 To oModel:GetModel( 'MODEL_CRT' ):Length()
						oModel:GetModel( 'MODEL_CRT' ):Goline(nCRT) 
		
						If !oModel:GetModel( 'MODEL_CRT' ):IsDeleted()								
							aAdd (aGravaCRT ,{oModelCRT:GetValue("CRT_TPINSC"),;		
												oModelCRT:GetValue("CRT_NRINSC"),;		
												oModelCRT:GetValue("CRT_CODCON"),;		
												oModelCRT:GetValue("CRT_VLCONT"),;		
												oModelCRT:GetValue("CRT_VLRBRU"),;		
												oModelCRT:GetValue("CRT_VLCLUB"),;		
												oModelCRT:GetValue("CRT_VLPARC")} )
			
							For nCUG := 1 To oModel:GetModel( 'MODEL_CUG' ):Length() 
								oModel:GetModel( 'MODEL_CUG' ):GoLine(nCUG)
								
								If !oModel:GetModel( 'MODEL_CUG' ):IsDeleted()
									aAdd (aGravaCUG ,{oModelCRT:GetValue("CRT_TPINSC"),;
													  oModelCRT:GetValue("CRT_NRINSC"),;
													  oModelCUG:GetValue("CUG_NBOLET"),;
													  oModelCUG:GetValue("CUG_TCOMPE"),;
													  oModelCUG:GetValue("CUG_CTEVEN"),;		
													  oModelCUG:GetValue("CUG_NOMCOM"),;		
													  oModelCUG:GetValue("CUG_CNPJMA"),;		
													  oModelCUG:GetValue("CUG_CNPJVI"),;		
													  oModelCUG:GetValue("CUG_NOMVIS"),;		
													  oModelCUG:GetValue("CUG_PRADES"),;		
													  oModelCUG:GetValue("CUG_UF"),;		
													  oModelCUG:GetValue("CUG_CODMUN"),;		
													  oModelCUG:GetValue("CUG_DTREAL"),;		
													  oModelCUG:GetValue("CUG_HRINIC"),;		
													  oModelCUG:GetValue("CUG_QTDPAG"),;		
													  oModelCUG:GetValue("CUG_QTDNOP")} )
				
									For nCUH := 1 To oModel:GetModel( 'MODEL_CUH' ):Length() 
										oModel:GetModel( 'MODEL_CUH' ):GoLine(nCUH)
										
										If !oModel:GetModel( 'MODEL_CUH' ):IsDeleted()
											aAdd (aGravaCUH ,{oModelCRT:GetValue("CRT_TPINSC"),;
													  		  oModelCRT:GetValue("CRT_NRINSC"),;
													  		  oModelCUG:GetValue("CUG_NBOLET"),;
													  		  oModelCUH:GetValue("CUH_CNPJRE"),;
															  oModelCUH:GetValue("CUH_TINSCR"),;
															  oModelCUH:GetValue("CUH_NUMINS"),;		
															  oModelCUH:GetValue("CUH_QTDING")} )
										EndIf
									Next // Fim - CUH
									
									For nCUI := 1 To oModel:GetModel( 'MODEL_CUI' ):Length() 
										oModel:GetModel( 'MODEL_CUI' ):GoLine(nCUI)
										
										If !oModel:GetModel( 'MODEL_CUI' ):IsDeleted()
											aAdd (aGravaCUI ,{oModelCRT:GetValue("CRT_TPINSC"),;
													  		  oModelCRT:GetValue("CRT_NRINSC"),;
													  		  oModelCUG:GetValue("CUG_NBOLET"),;
															  oModelCUI:GetValue("CUI_TPINGR"),;
															  oModelCUI:GetValue("CUI_TPRECO"),;
															  oModelCUI:GetValue("CUI_QTDIVA"),;		
															  oModelCUI:GetValue("CUI_QTDIVS"),;
															  oModelCUI:GetValue("CUI_QTDIDV"),;		
															  oModelCUI:GetValue("CUI_PRCIND"),;
															  oModelCUI:GetValue("CUI_TOTARC")} )
										EndIf
									Next // Fim - CUI
									For nCUJ := 1 To oModel:GetModel( 'MODEL_CUJ' ):Length() 
										oModel:GetModel( 'MODEL_CUJ' ):GoLine(nCUJ)
										
										If !oModel:GetModel( 'MODEL_CUJ' ):IsDeleted()
											aAdd (aGravaCUJ ,{oModelCRT:GetValue("CRT_TPINSC"),;
													 		    oModelCRT:GetValue("CRT_NRINSC"),;
															    oModelCUG:GetValue("CUG_NBOLET"),;
															    oModelCUJ:GetValue("CUJ_TPREC"),;
															    oModelCUJ:GetValue("CUJ_VLRREC")} )
										EndIf
									Next // Fim - CUJ
									For nCUK := 1 To oModel:GetModel( 'MODEL_CUK' ):Length() 
										oModel:GetModel( 'MODEL_CUK' ):GoLine(nCUK)
										
										If !oModel:GetModel( 'MODEL_CUK' ):IsDeleted()
											aAdd (aGravaCUK ,{oModelCRT:GetValue("CRT_TPINSC"),;
													 		    oModelCRT:GetValue("CRT_NRINSC"),;
															    oModelCUG:GetValue("CUG_NBOLET"),;
															    oModelCUK:GetValue("CUK_TPDESP"),;
															    oModelCUK:GetValue("CUK_VLRDES")} )
																					
											For nCUL := 1 To oModel:GetModel( 'MODEL_CUL' ):Length() 
												oModel:GetModel( 'MODEL_CUL' ):GoLine(nCUL)
												
												If !oModel:GetModel( 'MODEL_CUL' ):IsDeleted()
													aAdd (aGravaCUL ,{oModelCRT:GetValue("CRT_TPINSC"),;
													 		    		oModelCRT:GetValue("CRT_NRINSC"),;
															    		oModelCUG:GetValue("CUG_NBOLET"),;
															    		oModelCUK:GetValue("CUK_TPDESP"),;
															    		oModelCUK:GetValue("CUK_VLRDES"),;
																		oModelCUL:GetValue("CUL_CPFTRB"),;
																		oModelCUL:GetValue("CUL_VLRREM"),;
																		oModelCUL:GetValue("CUL_VLDESC")} )
												EndIf
											Next // Fim - CUL		  														  
										EndIf
									Next // Fim - CUK
								EndIf
							Next // Fim - CUG
						EndIf
					Next // Fim - CRT
		
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Seto o campo como Inativo e gravo a versao do novo registro³
					//³no registro anterior                                       ³ 
					//|                                                           |
					//|ATENCAO -> A alteracao destes campos deve sempre estar     |
					//|abaixo do Loop do For, pois devem substituir as informacoes|
					//|que foram armazenadas no Loop acima                        |
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					FAltRegAnt( 'CRS', '2' )   
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Neste momento eu preciso setar a operacao do model³
					//³como Inclusao                                     ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					oModel:DeActivate()
					oModel:SetOperation( 3 ) 	
					oModel:Activate()		
									
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Neste momento eu realizo a inclusao do novo registro ja³
					//³contemplando as informacoes alteradas pelo usuario     ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					For nlI := 1 To Len( aGravaCRS )	
						oModel:LoadValue( 'MODEL_CRS', aGravaCRS[ nlI, 1 ], aGravaCRS[ nlI, 2 ] )
					Next        
					
					For nCRT := 1 To Len( aGravaCRT )
						oModel:GetModel( 'MODEL_CRT' ):LVALID	:= .T.
		
						If nCRT > 1
							oModel:GetModel( 'MODEL_CRT' ):AddLine()
						EndIf
						oModel:LoadValue( "MODEL_CRT", "CRT_TPINSC", aGravaCRT[nCRT][1] )
						oModel:LoadValue( "MODEL_CRT", "CRT_NRINSC", aGravaCRT[nCRT][2] )
						oModel:LoadValue( "MODEL_CRT", "CRT_CODCON", aGravaCRT[nCRT][3] )
						oModel:LoadValue( "MODEL_CRT", "CRT_VLCONT", aGravaCRT[nCRT][4] )
						oModel:LoadValue( "MODEL_CRT", "CRT_VLRBRU", aGravaCRT[nCRT][5] )
						oModel:LoadValue( "MODEL_CRT", "CRT_VLCLUB", aGravaCRT[nCRT][6] )
						oModel:LoadValue( "MODEL_CRT", "CRT_VLPARC", aGravaCRT[nCRT][7] )
		
						nCUGAdd := 1
						For nCUG := 1 To Len( aGravaCUG )
							// Grava apenas o CUG pertencente ao CRT
							If aGravaCUG[nCUG][1] == aGravaCRT[nCRT][1] .And. aGravaCUG[nCUG][2] == aGravaCRT[nCRT][2]
								oModel:GetModel( 'MODEL_CUG' ):LVALID	:= .T.
		
								If nCUGAdd > 1
									oModel:GetModel( 'MODEL_CUG' ):AddLine()
								EndIf
								oModel:LoadValue( "MODEL_CUG", "CUG_NBOLET", aGravaCUG[nCUG][3] )
								oModel:LoadValue( "MODEL_CUG", "CUG_TCOMPE", aGravaCUG[nCUG][4] )
								oModel:LoadValue( "MODEL_CUG", "CUG_CTEVEN", aGravaCUG[nCUG][5] )
								oModel:LoadValue( "MODEL_CUG", "CUG_NOMCOM", aGravaCUG[nCUG][6] )
								oModel:LoadValue( "MODEL_CUG", "CUG_CNPJMA", aGravaCUG[nCUG][7] )
								oModel:LoadValue( "MODEL_CUG", "CUG_CNPJVI", aGravaCUG[nCUG][8] )
								oModel:LoadValue( "MODEL_CUG", "CUG_NOMVIS", aGravaCUG[nCUG][9] )
								oModel:LoadValue( "MODEL_CUG", "CUG_PRADES", aGravaCUG[nCUG][10] )
								oModel:LoadValue( "MODEL_CUG", "CUG_UF"	 , aGravaCUG[nCUG][11] )
								oModel:LoadValue( "MODEL_CUG", "CUG_CODMUN", aGravaCUG[nCUG][12] )
								oModel:LoadValue( "MODEL_CUG", "CUG_DTREAL", aGravaCUG[nCUG][13] )
								oModel:LoadValue( "MODEL_CUG", "CUG_HRINIC", aGravaCUG[nCUG][14] )
								oModel:LoadValue( "MODEL_CUG", "CUG_QTDPAG", aGravaCUG[nCUG][15] )
								oModel:LoadValue( "MODEL_CUG", "CUG_QTDNOP", aGravaCUG[nCUG][16] )
			
								nCUHAdd := 1
								For nCUH := 1 To Len( aGravaCUH )
									// Grava apenas o CUH pertencente ao CUG
									If aGravaCUH[nCUH][1] == aGravaCRT[nCRT][1] .And. aGravaCUH[nCUH][2] == aGravaCRT[nCRT][2] .And. aGravaCUH[nCUH][3] == aGravaCUG[nCRT][3]
										oModel:GetModel( 'MODEL_CUH' ):LVALID	:= .T.
				
										If nCUHAdd > 1
											oModel:GetModel( 'MODEL_CUH' ):AddLine()
										EndIf
										
										oModel:LoadValue( "MODEL_CUH", "CUH_CNPJRE", aGravaCUH[nCUH][4] )
										oModel:LoadValue( "MODEL_CUH", "CUH_TINSCR", aGravaCUH[nCUH][5] )
										oModel:LoadValue( "MODEL_CUH", "CUH_NUMINS", aGravaCUH[nCUH][6] )
										oModel:LoadValue( "MODEL_CUH", "CUH_QTDING", aGravaCUH[nCUH][7] )
				
										nCUHAdd++
									EndIf
					            Next // Fim - CUH
			
								nCUIAdd := 1
								For nCUI := 1 To Len( aGravaCUI )
									// Grava apenas o CUI pertencente ao CUG
									If aGravaCUI[nCUI][1] == aGravaCRT[nCRT][1] .And. aGravaCUI[nCUI][2] == aGravaCRT[nCRT][2] .And. aGravaCUI[nCUI][3] == aGravaCUG[nCRT][3]
										oModel:GetModel( 'MODEL_CUI' ):LVALID	:= .T.
				
										If nCUIAdd > 1
											oModel:GetModel( 'MODEL_CUI' ):AddLine()
										EndIf
										
										oModel:LoadValue( "MODEL_CUI", "CUI_TPINGR", aGravaCUI[nCUI][4] )
										oModel:LoadValue( "MODEL_CUI", "CUI_TPRECO", aGravaCUI[nCUI][5] )
										oModel:LoadValue( "MODEL_CUI", "CUI_QTDIVA", aGravaCUI[nCUI][6] )
										oModel:LoadValue( "MODEL_CUI", "CUI_QTDIVS", aGravaCUI[nCUI][7] )
										oModel:LoadValue( "MODEL_CUI", "CUI_QTDIDV", aGravaCUI[nCUI][8] )
										oModel:LoadValue( "MODEL_CUI", "CUI_PRCIND", aGravaCUI[nCUI][9] )
										oModel:LoadValue( "MODEL_CUI", "CUI_TOTARC", aGravaCUI[nCUI][10] )
				
										nCUIAdd++
									EndIf
					            Next // Fim - CUI
									
								nCUJAdd := 1
								For nCUJ := 1 To Len( aGravaCUJ )
									// Grava apenas o CUJ pertencente ao CUG
									If aGravaCUJ[nCUJ][1] == aGravaCRT[nCRT][1] .And. aGravaCUJ[nCUJ][2] == aGravaCRT[nCRT][2] .And. aGravaCUJ[nCUJ][3] == aGravaCUG[nCRT][3]
										oModel:GetModel( 'MODEL_CUJ' ):LVALID	:= .T.
				
										If nCUJAdd > 1
											oModel:GetModel( 'MODEL_CUJ' ):AddLine()
										EndIf
										
										oModel:LoadValue( "MODEL_CUJ", "CUJ_TPREC", aGravaCUJ[nCUJ][4] )
										oModel:LoadValue( "MODEL_CUJ", "CUJ_VLRREC", aGravaCUJ[nCUJ][5] )
				
										nCUJAdd++
									EndIf
					            Next // Fim - CUJ
					
								nCUKAdd := 1
								For nCUK := 1 To Len( aGravaCUK )
									// Grava apenas o CUK pertencente ao CUG
									If aGravaCUK[nCUK][1] == aGravaCRT[nCRT][1] .And. aGravaCUK[nCUK][2] == aGravaCRT[nCRT][2] .And. aGravaCUK[nCUK][3] == aGravaCUG[nCRT][3]
										oModel:GetModel( 'MODEL_CUK' ):LVALID	:= .T.
				
										If nCUKAdd > 1
											oModel:GetModel( 'MODEL_CUK' ):AddLine()
										EndIf
										
										oModel:LoadValue( "MODEL_CUK", "CUK_TPDESP", aGravaCUK[nCUK][4] )
										oModel:LoadValue( "MODEL_CUK", "CUK_VLRDES", aGravaCUK[nCUK][5] )
				
										nCULAdd := 1
										For nCUL := 1 To Len( aGravaCUL )
											// Grava apenas o CUL pertencente ao CUG
											If aGravaCUL[nCUL][1] == aGravaCRT[nCRT][1] .And. aGravaCUL[nCUL][2] == aGravaCRT[nCRT][2] .And. aGravaCUL[nCUL][3] == aGravaCUG[nCRT][3] .And. aGravaCUL[nCUL][4] == aGravaCUK[nCUK][4] .And. aGravaCUL[nCUL][5] == aGravaCUK[nCUK][5]
												oModel:GetModel( 'MODEL_CUL' ):LVALID	:= .T.
						
												If nCULAdd > 1
													oModel:GetModel( 'MODEL_CUL' ):AddLine()
												EndIf
												
												oModel:LoadValue( "MODEL_CUL", "CUL_CPFTRB", aGravaCUL[nCUL][6] )
												oModel:LoadValue( "MODEL_CUL", "CUL_VLRREM", aGravaCUL[nCUL][7] )
												oModel:LoadValue( "MODEL_CUL", "CUL_VLDESC", aGravaCUL[nCUL][8] )
					
												nCULAdd++
											EndIf
							            Next // Fim - CUL
							            
										nCUKAdd++
									EndIf
					            Next // Fim - CUK
								
								nCUGAdd++	
							EndIf
			            Next // Fim - CUG
						
						nCRTAdd++
					Next // Fim - CRT
					     
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Busco a versao que sera gravada³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					cVersao := xFunGetVer()		 
					                                   
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿		
					//|ATENCAO -> A alteracao destes campos deve sempre estar     |
					//|abaixo do Loop do For, pois devem substituir as informacoes|
					//|que foram armazenadas no Loop acima                        |
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		                                                                      				         
					oModel:LoadValue( 'MODEL_CRS', 'CRS_VERSAO', cVersao )  
					oModel:LoadValue( 'MODEL_CRS', 'CRS_VERANT', cVerAnt )									          				    
					oModel:LoadValue( 'MODEL_CRS', 'CRS_PROTPN', cProtocolo )									          						
					oModel:LoadValue( 'MODEL_CRS', 'CRS_PROTUL', "" )									          				
					
					If nOperation == MODEL_OPERATION_DELETE 		
						oModel:LoadValue( 'MODEL_CRS', 'CRS_EVENTO', "E" )                                               		                    		
					Else
						If cEvento == "E"
							oModel:LoadValue( 'MODEL_CRS', 'CRS_EVENTO', "I" )
						Else
							oModel:LoadValue( 'MODEL_CRS', 'CRS_EVENTO', "A" )
						EndIf                                               		                    
					EndIf    
					FwFormCommit( oModel )	
				EndIf
			Else 
						        
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Caso o registro nao tenha sido transmitido ainda eu gravo sua³
				//³chave                                                        ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				cChvRegAnt := CRS->( CRS_ID + CRS_VERANT )            
							
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³No caso de um evento de Exclusao de um registro com status     ³
				//³'Excluido' deve-se perguntar ao usuario se ele realmente deseja³
				//³realizar a inclusao.                                           ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If CRS->CRS_EVENTO == "E"
					If nOperation == MODEL_OPERATION_DELETE
						If Aviso( STR0012, STR0013, { STR0014, STR0015 }, 1 ) == 2 // ##"Registro Excluído" ##"O Evento de exclusão não foi transmitido. Deseja realmente exclui-lo ou manter o evento de exclusão para transmissão posterior?" ##"Excluir" ##"Manter"
		                	cChvRegAnt := ""
						EndIf
					Else
						oModel:LoadValue( "MODEL_CRS", "CRS_EVENTO", "A" )
					EndIf
				EndIf
	
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Executo a operacao escolhida³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If !Empty( cChvRegAnt )                  
													
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Funcao responsave por setar o Status do registro para Branco³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					TAFAltStat( 'CRS', " " )											
					FwFormCommit( oModel )				    
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Caso a operacao seja uma exclusao...³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If nOperation == MODEL_OPERATION_DELETE
										
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³...de um registro com status de alterado/excluido³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						If CRS->CRS_EVENTO == "A" .Or. CRS->CRS_EVENTO == "E"
							
							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³Funcao para setar o registro anterior como Ativo³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							TAFRastro( 'CRS', 1, cChvRegAnt, .T. )
						EndIf
					EndIf
				EndIf
			EndIf
		EndIf				
	EndIf      
			
End Transaction 

Return ( .T. )


//-------------------------------------------------------------------
/*/{Protheus.doc} TAF298Xml
Funcao de geracao do XML para atender o registro S-1800
Quando a rotina for chamada o registro deve estar posicionado

@Param:
cAlias - Alias corrente (Parametro padrao MVC)
nRecno - Recno corrente (Parametro padrao MVC)
nOpc   - Opcao selecionada (Parametro padrao MVC)
lJob   - Informa se foi chamado por Job

@Return:
cXml - Estrutura do Xml do Layout S-1800

@author Leandro Prado
@since 10/02/2014
@version 1.0

/*/
//-------------------------------------------------------------------
Function TAF298Xml(cAlias,nRecno,nOpc,lJob)

Local cXml    := ""
Local cLayout := "1800"
Local cReg    := "EspDesportivo"
Local cInfEvt := ""
Local cIndRet := ""
Local cNrRec	:= ""
Local cDtApur := "" 
Local cCRTChvWhile := ""
Local cCUGChvWhile := ""
Local cCUHChvWhile := ""
Local cCUIChvWhile := ""
Local cCUJChvWhile := ""
Local cCUKChvWhile := ""
Local cCULChvWhile := ""

Default lJob   := .F.

cInfEvt := CRS->CRS_VERSAO

If CRS->CRS_EVENTO == "A"
	cIndRet := "2"
	cNrRec := CRS->CRS_PROTPN
Else
	cIndRet := "1"
EndIf

cDtApur := CRS->CRS_DTAPUR


CRT->(DBSetOrder(1))
If CRT->(MsSeek(xFilial("CRT")+CRS->CRS_ID+CRS->CRS_VERSAO))
	cCRTChvWhile := CRS->CRS_FILIAL + CRS->CRS_ID + CRS->CRS_VERSAO
	Do While !("CRT")->(Eof ()) .And. cCRTChvWhile == (CRT->CRT_FILIAL + CRT->CRT_ID + CRT->CRT_VERSAO)

		cXml += "<ideEstabelecimento>"
		cXml +=	xTafTag("tpInscricao",CRT->CRT_TPINSC)
		cXml +=	xTafTag("nrInscricao",CRT->CRT_NRINSC)
			
		CUG->(DBSetOrder(1))
		If CUG->(MsSeek(cCRTChvWhile + CRT->CRT_TPINSC + CRT->CRT_NRINSC))
			cCUGChvWhile := cCRTChvWhile + CRT->CRT_TPINSC + CRT->CRT_NRINSC
			Do While !("CUG")->(Eof ()) .And. cCUGChvWhile == CUG->CUG_FILIAL+CUG->CUG_ID+CUG->CUG_VERSAO+;
																	 CUG->CUG_TPINSC+CUG->CUG_NRINSC
	
				cXml += "<boletim>"
				cXml +=	xTafTag("nrBoletim",			CUG->CUG_NBOLET)
				cXml +=	xTafTag("tpCompeticao",		CUG->CUG_TCOMPE)
				cXml +=	xTafTag("categEvento",		CUG->CUG_CTEVEN)
				cXml +=	xTafTag("nomeCompeticao",	CUG->CUG_NOMCOM)
				cXml +=	xTafTag("cnpjMandante",		CUG->CUG_CNPJMA)
				cXml +=	xTafTag("cnpjVisitante",		CUG->CUG_CNPJVI)
				cXml +=	xTafTag("nomeVisitante",		CUG->CUG_NOMVIS)
				cXml +=	xTafTag("pracaDesportiva",	CUG->CUG_PRADES)
				cXml +=	xTafTag("codMunicipio",		Posicione("C07",3,xFilial("C07") + CUG->CUG_CODMUN,"C07_CODIGO"))
				cXml +=	xTafTag("uf",					Posicione("C09",3,xFilial("C09") + CUG->CUG_UF,"C09_UF"))
				cXml +=	xTafTag("dtRealizacao",		CUG->CUG_DTREAL)
				cXml +=	xTafTag("hrRealizacao",		CUG->CUG_HRINIC)
				cXml +=	xTafTag("qtdePagantes",		CUG->CUG_QTDPAG,'@E 999,999')
				cXml +=	xTafTag("qtdeNaoPagantes",	CUG->CUG_QTDNOP,'@E 999,999')
	
				CUH->(DBSetOrder(1))
				If CUH->(MsSeek(cCUGChvWhile + CUG->CUG_NBOLET))
					cCUHChvWhile := cCUGChvWhile + CUG->CUG_NBOLET
					Do While !("CUH")->(Eof ()) .And. cCUHChvWhile == CUH->CUH_FILIAL+CUH->CUH_ID+CUH->CUH_VERSAO+;
																	 		 CUH->CUH_TPINSC+CUH->CUH_NRINSC+CUH->CUH_NBOLET
						
						cXml += "<infoIngressos>"
						cXml +=	xTafTag("cnpjResponsavel"	,CUH->CUH_CNPJRE)
						cXml +=	xTafTag("tpInscricao"	 	,CUH->CUH_TINSCR)
						cXml +=	xTafTag("nrInscricao"		,CUH->CUH_NUMINS)
						cXml +=	xTafTag("qtdeIngressos"		,CUH->CUH_QTDING,'@E 999,999')
						cXml += "</infoIngressos>"
	
						CUH->(dbSkip())
					EndDo
				EndIf
				
				CUI->(DBSetOrder(1))
				If CUI->(MsSeek(cCUGChvWhile + CUG->CUG_NBOLET))
					cCUIChvWhile := cCUGChvWhile + CUG->CUG_NBOLET
					Do While !("CUI")->(Eof ()) .And. cCUIChvWhile == CUI->CUI_FILIAL+CUI->CUI_ID+CUI->CUI_VERSAO+;
																	 		 CUI->CUI_TPINSC+CUI->CUI_NRINSC+CUI->CUI_NBOLET
						
						cXml += "<receitaIngressos>"
						cXml +=	xTafTag("tpIngresso"					,CUI->CUI_TPINGR)
						cXml +=	xTafTag("tpPreco"	 					,CUI->CUI_TPRECO)
						cXml +=	xTafTag("qtdeIngressosVenda"		,CUI->CUI_QTDIVA,'@E 999,999')
						cXml +=	xTafTag("qtdeIngressosVendidos"		,CUI->CUI_QTDIVS,'@E 999,999')
						cXml +=	xTafTag("qtdeIngressosDevolvidos"	,CUI->CUI_QTDIDV,'@E 999,999')
						cXml +=	xTafTag("precoIndividual"			,CUI->CUI_PRCIND,'@E 9,999,999,999,999.99')
						cXml +=	xTafTag("vlrTotalArrecadado"		,CUI->CUI_TOTARC,'@E 9,999,999,999,999.99')
						cXml += "</receitaIngressos>"
	
						CUI->(dbSkip())
					EndDo
				EndIf
							
				CUJ->(DBSetOrder(1))
				If CUJ->(MsSeek(cCUGChvWhile + CUG->CUG_NBOLET))
					cCUJChvWhile := cCUGChvWhile + CUG->CUG_NBOLET
					Do While !("CUJ")->(Eof ()) .And. cCUJChvWhile == CUJ->CUJ_FILIAL+CUJ->CUJ_ID+CUJ->CUJ_VERSAO+;
																	 		 CUJ->CUJ_TPINSC+CUJ->CUJ_NRINSC+CUJ->CUJ_NBOLET
						
						cXml += "<outrasReceitas>"
						cXml +=	xTafTag("tpReceita"	,CUJ->CUJ_TPREC)
						cXml +=	xTafTag("vlrReceita"	,CUJ->CUJ_VLRREC,'@E 9,999,999,999,999.99')
						cXml += "</outrasReceitas>"
	
						CUJ->(dbSkip())
					EndDo
				EndIf
						
				CUK->(DBSetOrder(1))
				If CUK->(MsSeek(cCUGChvWhile + CUG->CUG_NBOLET))
					cCUKChvWhile := cCUGChvWhile + CUG->CUG_NBOLET
					Do While !("CUK")->(Eof ()) .And. cCUKChvWhile == CUK->CUK_FILIAL+CUK->CUK_ID+CUK->CUK_VERSAO+;
																	 		 CUK->CUK_TPINSC+CUK->CUK_NRINSC+CUK->CUK_NBOLET
						
						cXml += "<despesas>"
						cXml +=	xTafTag("tpDespesa"	,Posicione("CUV",1,xFilial("CUV") + CUK->CUK_TPDESP,"CUV_CODIGO"))
						cXml +=	xTafTag("vlrDespesa"	,CUK->CUK_VLRDES,'@E 9,999,999,999,999.99')
	
						CUL->(DBSetOrder(1))
						If CUL->(MsSeek(cCUKChvWhile + CUK->CUK_TPDESP + ALLTRIM(STR(CUK->CUK_VLRDES))))
							cCULChvWhile := cCUKChvWhile + CUK->CUK_TPDESP + ALLTRIM(STR(CUK->CUK_VLRDES))
							Do While !("CUL")->(Eof ()) .And. cCULChvWhile == CUL->CUL_FILIAL+CUL->CUL_ID+CUL->CUL_VERSAO+;
																			 		 CUL->CUL_TPINSC+CUL->CUL_NRINSC+CUL->CUL_NBOLET+;
																					 CUL->CUL_TPDESP+ALLTRIM(STR(CUL->CUL_VLRDES))
								
								cXml += "<detMaoObra>"
								cXml +=	xTafTag("cpfTrab"			,CUL->CUL_CPFTRB)
								cXml +=	xTafTag("vlrRemuneracao"	,CUL->CUL_VLRREM,'@E 9,999,999,999,999.99')
								cXml +=	xTafTag("vlrDescCP"		,CUL->CUL_VLDESC,'@E 9,999,999,999,999.99')
								cXml += "</detMaoObra>"
			
								CUL->(dbSkip())
							EndDo
						EndIf
	
						cXml += "</despesas>"
	
						CUK->(dbSkip())
					EndDo
				EndIf
				
				cXml += "</boletim>"
				
				CUG->(dbSkip())
			EndDo
		EndIf
		
		cXml +=	"<contribPrevSocial>"
		cXml +=		xTafTag("indTpContrib"		,Posicione("C8H",1,xFilial("C8H") + CRT->CRT_CODCON,"C8H_CODIGO"))
		cXml +=		xTafTag("vlrContribuicao"	,CRT->CRT_VLCONT,'@E 9,999,999,999,999.99')
		cXml += 	"</contribPrevSocial>"
		
		cXml += 	"<receitaTotal>"
		cXml +=		xTafTag("vlrReceitaTotal"		,CRT->CRT_VLRBRU,'@E 9,999,999,999,999.99')
		cXml +=		xTafTag("vlrReceitaClubes"		,CRT->CRT_VLCLUB,'@E 9,999,999,999,999.99')
		cXml +=		xTafTag("vlrRetidoParcelamento"	,CRT->CRT_VLPARC,'@E 9,999,999,999,999.99')
		cXml += 	"</receitaTotal>"
		
		cXml += "</ideEstabelecimento>"
				
		CRT->(dbSkip())
	EndDo
EndIf


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Estrutura do cabecalho³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cXml := xTafCabXml(cXml,"CRS",cLayout,cReg,{,,cDtApur})

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Executa gravacao do registro³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !lJob
	xTafGerXml(cXml,cLayout)
EndIf

Return(cXml)

//-------------------------------------------------------------------
/*/{Protheus.doc} TAF298Grv    
Funcao de gravacao para atender o registro S-1800

@parametros:                
cLayout - Nome do Layout que esta sendo enviado, existem situacoes onde o mesmo fonte
          alimenta mais de um regsitro do E-Social, para estes casos serao necessarios
          tratamentos de acordo com o layout que esta sendo enviado.
nOpc   -  Opcao a ser realizada ( 3 = Inclusao, 4 = Alteracao, 5 = Exclusao )
cFilEv -  Filial do ERP para onde as informacoes deverao ser importadas
oDados -  Objeto com as informacoes a serem manutenidas ( Outras Integracoes )  

@Return    
lRet    - Variavel que indica se a importacao foi realizada, ou seja, se as 
		  informacoes foram gravadas no banco de dados
aIncons - Array com as inconsistencias encontradas durante a importacao 

@author Leandro Prado
@since 10/02/2014
@version 1.0
/*/
//-------------------------------------------------------------------
Function TAF298Grv( cLayout, nOpc, cFilEv, oXML )    

Local cCmpsNoUpd 	:= "|CRS_FILIAL|CRS_ID|CRS_VERSAO|CRS_VERANT|CRS_PROTUL|CRS_PROTPN|CRS_EVENTO|CRS_STATUS|CRS_ATIVO|"
Local cMensagem	:= ""
Local cInconMsg	:= ""
Local lRet       	:= .F. 			
Local aIncons   	:= {} 			
Local aRules    	:= {} 
Local aChave    	:= {}  
Local oModel    	:= Nil

Local nCRT := 0
Local nCUG := 0
Local nCUH := 0
Local nCUI := 0
Local nCUJ := 0
Local nCUK := 0
Local nCUL := 0
  
Local cCRTPath := ""
Local cCUGPath := ""
Local cCUHPath := ""
Local cCUIPath := ""
Local cCUJPath := ""
Local cCUKPath := ""
Local cCULPath := ""

Local nJ := 0
  
Private lVldModel	:= .T. //Caso a chamada seja via integracao seto a variavel de controle de validacao como .T.
Private oDados   	:= {}

Default cLayout  	:= ""
Default nOpc     	:= 1 			
Default cFilEv   	:= ""			
Default oXML     	:= Nil

// Variável que indica se o ambiente é válido para o eSocial
If !TafVldAmb("2")

	cMensagem := STR0021 + cEnter // #"Dicionário Incompatível"
	cMensagem += TafAmbInvMsg()

	Aadd(aIncons, cMensagem)
	
Else
	oDados := oXML
	
	Aadd( aChave, { "D", "CRS_DTAPUR", "/eSocial/evtEspDesportivo/ideEvento/dtApuracao", .F. } )
	
	Begin Transaction											
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Funcao para validar se a operacao desejada pode ser realizada³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If FTafVldOpe( 'CRS', 2, @nOpc, cFilEv, @aIncons, aChave, @oModel, 'TAFA298', cCmpsNoUpd )		    	      				     		    	      	    		    		    		    		    																					
	
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Quando se tratar de uma Exclusao direta apenas preciso realizar ³
			//³o Commit(), nao eh necessaria nenhuma manutencao nas informacoes³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If nOpc <> 5 
			   	oModel:LoadValue( "MODEL_CRS", "CRS_FILIAL", CRS->CRS_FILIAL )
			   	oModel:LoadValue( "MODEL_CRS", "CRS_DTAPUR", FTafGetVal( "/eSocial/evtEspDesportivo/ideEvento/dtApuracao", "D", .F., @aIncons, .T. ) )
			   
				// CRT
				nCRT := 1
				cCRTPath := "/eSocial/evtEspDesportivo/ideEstabelecimento[" + AllTrim(Str(nCRT)) + "]"
	
				If nOpc == 4 .And. oDados:XPathHasNode( cCRTPath )
					For nJ := 1 to oModel:GetModel( 'MODEL_CRT' ):Length()
						oModel:GetModel( 'MODEL_CRT' ):GoLine(nJ)
						oModel:GetModel( 'MODEL_CRT' ):DeleteLine()
					Next nJ
				EndIf 
	
				While oDados:XPathHasNode( cCRTPath )
					
					If nOpc == 4 .Or. nCRT > 1
						// Informa que a linha está válida para que seja incluída uma nova linha
						oModel:GetModel( "MODEL_CRT" ):LVALID := .T.
						oModel:GetModel( "MODEL_CRT" ):AddLine()
					EndIf
					
					// Grava dados no model
	            	oModel:LoadValue( "MODEL_CRT", "CRT_TPINSC", FTafGetVal( cCRTPath + "/tpInscricao", "C", .F., @aIncons, .T. ) )
	            	oModel:LoadValue( "MODEL_CRT", "CRT_NRINSC", FTafGetVal( cCRTPath + "/nrInscricao", "C", .F., @aIncons, .T. ) )
	            	oModel:LoadValue( "MODEL_CRT", "CRT_CODCON", FTafGetVal( FGetIdInt( "tpContrib", "",;
	 					                                                             cCRTPath + "/contribPrevSocial/indTpContrib"), "C", .T., @aIncons, .T. ) )
	            	oModel:LoadValue( "MODEL_CRT", "CRT_VLCONT", FTafGetVal( cCRTPath + "/contribPrevSocial/vlrContribuicao", "N", .F., @aIncons, .T. ) )
	            	oModel:LoadValue( "MODEL_CRT", "CRT_VLRBRU", FTafGetVal( cCRTPath + "/receitaTotal/vlrReceitaTotal", "N", .F., @aIncons, .T. ) )
	            	oModel:LoadValue( "MODEL_CRT", "CRT_VLCLUB", FTafGetVal( cCRTPath + "/receitaTotal/vlrReceitaClubes", "N", .F., @aIncons, .T. ) )
	            	oModel:LoadValue( "MODEL_CRT", "CRT_VLPARC", FTafGetVal( cCRTPath + "/receitaTotal/vlrRetidoParcelamento", "N", .F., @aIncons, .T. ) )
	            	
	
					// CUG
					nCUG := 1
					cCUGPath := cCRTPath + "/boletim[" + AllTrim(Str(nCUG)) + "]"
	
					If nOpc == 4 .And. oDados:XPathHasNode( cCUGPath )
						For nJ := 1 to oModel:GetModel( 'MODEL_CUG' ):Length()
							oModel:GetModel( 'MODEL_CUG' ):GoLine(nJ)
							oModel:GetModel( 'MODEL_CUG' ):DeleteLine()
						Next nJ
					EndIf 
	
					While oDados:XPathHasNode( cCUGPath  )
		
						If nOpc == 4 .Or. nCUG > 1
							// Informa que a linha está para que seja incluída uma nova linha
							oModel:GetModel( "MODEL_CUG" ):LVALID := .T.
							oModel:GetModel( "MODEL_CUG" ):AddLine()
						EndIf
	
	            		oModel:LoadValue( "MODEL_CUG", "CUG_NBOLET", FTafGetVal( cCUGPath + "/nrBoletim", "C", .F., @aIncons, .T. ) )
	            		oModel:LoadValue( "MODEL_CUG", "CUG_TCOMPE", FTafGetVal( cCUGPath + "/tpCompeticao", "C", .F., @aIncons, .T. ) )
	            		oModel:LoadValue( "MODEL_CUG", "CUG_CTEVEN", FTafGetVal( cCUGPath + "/categEvento", "C", .F., @aIncons, .T. ) )
	            		oModel:LoadValue( "MODEL_CUG", "CUG_NOMCOM", FTafGetVal( cCUGPath + "/nomeCompeticao", "C", .F., @aIncons, .T. ) )
	            		oModel:LoadValue( "MODEL_CUG", "CUG_CNPJMA", FTafGetVal( cCUGPath + "/cnpjMandante", "C", .F., @aIncons, .T. ) )
	            		oModel:LoadValue( "MODEL_CUG", "CUG_CNPJVI", FTafGetVal( cCUGPath + "/cnpjVisitante", "C", .F., @aIncons, .T. ) )
	            		oModel:LoadValue( "MODEL_CUG", "CUG_NOMVIS", FTafGetVal( cCUGPath + "/nomeVisitante", "C", .F., @aIncons, .T. ) )
						oModel:LoadValue( "MODEL_CUG", "CUG_PRADES", FTafGetVal( cCUGPath + "/pracaDesportiva", "C", .F., @aIncons, .T. ) )
	            		
	 					oModel:LoadValue( "MODEL_CUG", "CUG_CODMUN", FTafGetVal( FGetIdInt( "uf", "codMunicipio",;
	 					                                                                  cCUGPath + "/uf",;
	 					                                                                  cCUGPath + "/codMunicipio"), "C", .T., @aIncons, .F. ) )
	 					oModel:LoadValue( "MODEL_CUG", "CUG_UF",  FTafGetVal( FGetIdInt( "uf"          , "",;
	 					                                                                  cCUGPath + "/uf")          , "C", .T., @aIncons, .F. ) )
	            		oModel:LoadValue( "MODEL_CUG", "CUG_DTREAL", FTafGetVal( cCUGPath + "/dtRealizacao", "D", .F., @aIncons, .T. ) )
	            		oModel:LoadValue( "MODEL_CUG", "CUG_HRINIC", FTafGetVal( cCUGPath + "/hrRealizacao", "C", .F., @aIncons, .T. ) )
	            		oModel:LoadValue( "MODEL_CUG", "CUG_QTDPAG", FTafGetVal( cCUGPath + "/qtdePagantes", "N", .F., @aIncons, .T. ) )
	            		oModel:LoadValue( "MODEL_CUG", "CUG_QTDNOP", FTafGetVal( cCUGPath + "/qtdeNaoPagantes", "N", .F., @aIncons, .T. ) )
						
						// CUH
						nCUH := 1
						cCUHPath := cCUGPath + "/infoIngressos[" + AllTrim(Str(nCUH)) + "]"
	
						If nOpc == 4 .And. oDados:XPathHasNode( cCUHPath )
							For nJ := 1 to oModel:GetModel( 'MODEL_CUH' ):Length()
								oModel:GetModel( 'MODEL_CUH' ):GoLine(nJ)
								oModel:GetModel( 'MODEL_CUH' ):DeleteLine()
							Next nJ
						EndIf 
	
						While oDados:XPathHasNode( cCUHPath  )
	
							If nOpc == 4 .Or. nCUH > 1
								// Informa que a linha está para que seja incluída uma nova linha
								oModel:GetModel( "MODEL_CUH" ):LVALID := .T.
								oModel:GetModel( "MODEL_CUH" ):AddLine()
							EndIf
	
							oModel:LoadValue( "MODEL_CUH", "CUH_CNPJRE", FTafGetVal( cCUHPath + "/cnpjResponsavel", "C", .F., @aIncons, .T. ) )
							oModel:LoadValue( "MODEL_CUH", "CUH_TINSCR", FTafGetVal( cCUHPath + "/tpInscricao", "C", .F., @aIncons, .T. ) )
							oModel:LoadValue( "MODEL_CUH", "CUH_NUMINS", FTafGetVal( cCUHPath + "/nrInscricao", "C", .F., @aIncons, .F. ) )
							oModel:LoadValue( "MODEL_CUH", "CUH_QTDING", FTafGetVal( cCUHPath + "/qtdeIngressos", "N", .F., @aIncons, .T. ) )
							
							nCUH++
							cCUHPath := cCUGPath + "/infoIngressos[" + AllTrim(Str(nCUH)) + "]"
						EndDo // Fim - CUH
						
						// CUI
						nCUI := 1
						cCUIPath := cCUGPath + "/receitaIngressos[" + AllTrim(Str(nCUI)) + "]"
	
						If nOpc == 4 .And. oDados:XPathHasNode( cCUIPath )
							For nJ := 1 to oModel:GetModel( 'MODEL_CUI' ):Length()
								oModel:GetModel( 'MODEL_CUI' ):GoLine(nJ)
								oModel:GetModel( 'MODEL_CUI' ):DeleteLine()
							Next nJ
						EndIf 
	
						While oDados:XPathHasNode( cCUIPath  )
	
							If nOpc == 4 .Or. nCUI > 1
								// Informa que a linha está para que seja incluída uma nova linha
								oModel:GetModel( "MODEL_CUI" ):LVALID := .T.
								oModel:GetModel( "MODEL_CUI" ):AddLine()
							EndIf
	
							oModel:LoadValue( "MODEL_CUI", "CUI_TPINGR", FTafGetVal( cCUIPath + "/tpIngresso", "C", .F., @aIncons, .T. ) )
							oModel:LoadValue( "MODEL_CUI", "CUI_TPRECO", FTafGetVal( cCUIPath + "/tpPreco", "C", .F., @aIncons, .T. ) )
							oModel:LoadValue( "MODEL_CUI", "CUI_QTDIVA", FTafGetVal( cCUIPath + "/qtdeIngressosVenda", "N", .F., @aIncons, .F. ) )
							oModel:LoadValue( "MODEL_CUI", "CUI_QTDIVS", FTafGetVal( cCUIPath + "/qtdeIngressosVendidos", "N", .F., @aIncons, .T. ) )
							oModel:LoadValue( "MODEL_CUI", "CUI_QTDIDV", FTafGetVal( cCUIPath + "/qtdeIngressosDevolvidos", "N", .F., @aIncons, .F. ) )
							oModel:LoadValue( "MODEL_CUI", "CUI_PRCIND", FTafGetVal( cCUIPath + "/precoIndividual", "N", .F., @aIncons, .T. ) )
							oModel:LoadValue( "MODEL_CUI", "CUI_TOTARC", FTafGetVal( cCUIPath + "/vlrTotalArrecadado", "N", .F., @aIncons, .F. ) )
													
							nCUI++
							cCUIPath := cCUGPath + "/receitaIngressos[" + AllTrim(Str(nCUI)) + "]"
						EndDo // Fim - CUI
						
						// CUJ
						nCUJ := 1
						cCUJPath := cCUGPath + "/outrasReceitas[" + AllTrim(Str(nCUJ)) + "]"
	
						If nOpc == 4 .And. oDados:XPathHasNode( cCUJPath )
							For nJ := 1 to oModel:GetModel( 'MODEL_CUJ' ):Length()
								oModel:GetModel( 'MODEL_CUJ' ):GoLine(nJ)
								oModel:GetModel( 'MODEL_CUJ' ):DeleteLine()
							Next nJ
						EndIf 
	
						While oDados:XPathHasNode( cCUJPath  )
	
							If nOpc == 4 .Or. nCUJ > 1
								// Informa que a linha está para que seja incluída uma nova linha
								oModel:GetModel( "MODEL_CUJ" ):LVALID := .T.
								oModel:GetModel( "MODEL_CUJ" ):AddLine()
							EndIf
	
							oModel:LoadValue( "MODEL_CUJ", "CUJ_TPREC", FTafGetVal( cCUJPath + "/tpReceita", "C", .F., @aIncons, .T. ) )
							oModel:LoadValue( "MODEL_CUJ", "CUJ_VLRREC", FTafGetVal( cCUJPath + "/vlrReceita", "N", .F., @aIncons, .T. ) )
							
							nCUJ++
							cCUJPath := cCUGPath + "/outrasReceitas[" + AllTrim(Str(nCUJ)) + "]"
						EndDo // Fim - CUJ
						
						// CUK
						nCUK := 1
						cCUKPath := cCUGPath + "/despesas[" + AllTrim(Str(nCUK)) + "]"
	
						If nOpc == 4 .And. oDados:XPathHasNode( cCUKPath )
							For nJ := 1 to oModel:GetModel( 'MODEL_CUK' ):Length()
								oModel:GetModel( 'MODEL_CUK' ):GoLine(nJ)
								oModel:GetModel( 'MODEL_CUK' ):DeleteLine()
							Next nJ
						EndIf 
	
						While oDados:XPathHasNode( cCUKPath  )
	
							If nOpc == 4 .Or. nCUK > 1
								// Informa que a linha está para que seja incluída uma nova linha
								oModel:GetModel( "MODEL_CUK" ):LVALID := .T.
								oModel:GetModel( "MODEL_CUK" ):AddLine()
							EndIf
	
							oModel:LoadValue( "MODEL_CUK", "CUK_TPDESP", FTafGetVal( FGetIdInt( "tpDespesa", "",;
	 					                                                             cCUKPath + "/tpDespesa"), "C", .T., @aIncons, .T. ) )
							oModel:LoadValue( "MODEL_CUK", "CUK_VLRDES", FTafGetVal( cCUKPath + "/vlrDespesa", "N", .F., @aIncons, .T. ) )
							
							// CUL
							nCUL := 1
							cCULPath := cCUKPath + "/detMaoObra[" + AllTrim(Str(nCUL)) + "]"
		
							If nOpc == 4 .And. oDados:XPathHasNode( cCULPath )
								For nJ := 1 to oModel:GetModel( 'MODEL_CUL' ):Length()
									oModel:GetModel( 'MODEL_CUL' ):GoLine(nJ)
									oModel:GetModel( 'MODEL_CUL' ):DeleteLine()
								Next nJ
							EndIf 
		
							While oDados:XPathHasNode( cCULPath  )
		
								If nOpc == 4 .Or. nCUL > 1
									// Informa que a linha está para que seja incluída uma nova linha
									oModel:GetModel( "MODEL_CUL" ):LVALID := .T.
									oModel:GetModel( "MODEL_CUL" ):AddLine()
								EndIf
		
								oModel:LoadValue( "MODEL_CUL", "CUL_CPFTRB", FTafGetVal( cCULPath + "/cpfTrab", "C", .F., @aIncons, .T. ) )
								oModel:LoadValue( "MODEL_CUL", "CUL_VLRREM", FTafGetVal( cCULPath + "/vlrRemuneracao", "N", .F., @aIncons, .T. ) )
								oModel:LoadValue( "MODEL_CUL", "CUL_VLDESC", FTafGetVal( cCULPath + "/vlrDescCP", "N", .F., @aIncons, .T. ) )
								
								nCUL++
								cCULPath := cCUKPath + "/detMaoObra[" + AllTrim(Str(nCUL)) + "]"
							EndDo // Fim - CUL
											
							
							nCUK++
							cCUKPath := cCUGPath + "/despesas[" + AllTrim(Str(nCUK)) + "]"
						EndDo // Fim - CUK
	
						nCUG++
						cCUGPath := cCRTPath + "/boletim[" + AllTrim(Str(nCUG)) + "]"
					EndDo // Fim - CUG
					
					nCRT++
					cCRTPath := "/eSocial/evtEspDesportivo/ideEstabelecimento[" + AllTrim(Str(nCRT)) + "]"
				EndDo // Fim - CRT
			EndIf
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Efetiva a operacao desejada³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
			If Empty (cInconMsg)
				If TafFormCommit ( oModel )	
	      			Aadd(aIncons, "ERRO19")
		       Else
		      		lRet  := .T.
		    	End
	       Else
	       	Aadd (aIncons, cInconMsg)
	       EndIf	 
	       
	       oModel:DeActivate()	         			    							
		EndIf  
	
	End Transaction  	 				
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Zerando os arrays e os Objetos utilizados no processamento³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aSize( aRules, 0 ) 
	aRules     := Nil
	
	aSize( aChave, 0 ) 
	aChave     := Nil
	
	oModel     := Nil
	
EndIf
      
Return { lRet, aIncons }

//-------------------------------------------------------------------
/*/{Protheus.doc} Taf298Vld

Funcao que valida os dados do registro posicionado,
verificando se ha incoerencias nas informacos 
caso seja necessario gerar um XML

lJob - Informa se foi chamado por Job

@return .T.

@author Leandro Prado
@since 10/02/2014
@version 1.0
/*/                                                                                                                                          
//-------------------------------------------------------------------
Function Taf298Vld(cAlias,nRecno,nOpc,lJob)

Local aLogErro 	:= {}
Local aDadosUtil	:= {}
Local cStatus  	:= ""

Default lJob 		:= .F. 
Default nRecno 	:= (cAlias)->(Recno())

If CRS->CRS_STATUS $ ( " |1" )
	
	aAdd(aDadosUtil, {CRS->CRS_DTAPUR, CRS->CRS_DTAPUR, CRS->CRS_FILIAL}) 
	xVldRegra("C1E","REGRA_EXISTE_INFO_EMPREGADOR",@aLogErro, aDadosUtil, "CRS")      
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ATUALIZO O STATUS DO REGISTRO³
	//³1 = Registro Invalido        ³
	//³0 = Registro Valido          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cStatus := Iif(Len(aLogErro) > 0,"1","0")

	If RecLock("CRS",.F.)
		CRS->CRS_STATUS := cStatus
		CRS->(MsUnlock())
	EndIf
Else
	AADD(aLogErro,{"CRS","000305","CRS",nRecno}) //Registros que já foram transmitidos ao Fisco, não podem ser validados
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Não apresento o alert quando utilizo o JOB para validar³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !lJob
	xValLogEr(aLogErro)
EndIf	

Return(aLogErro)