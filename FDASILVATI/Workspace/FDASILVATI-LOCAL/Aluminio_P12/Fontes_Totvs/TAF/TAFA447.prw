#INCLUDE "PROTHEUS.CH" 
#INCLUDE "FWMVCDEF.CH" 
#INCLUDE "TAFA447.CH" 
//-------------------------------------------------------------------
/*/{Protheus.doc} TAFA447
Cadastro de grupo de eventos de transmissão

@author Vitor Siqueira
@since 18/07/2016
@version 1.0

/*/ 
//-------------------------------------------------------------------
Function TAFA447()
Local 	 cTitulo, cMensagem := ""
Private  oBrw   :=  FWmBrowse():New()

// Variável que indica se o ambiente é válido para o eSocial
If !TafVldAmb("2")
	
	cTitulo :=  STR0001 // #"Dicionário Incompatível"
	cMensagem := TafAmbInvMsg()
	
	Aviso( cTitulo, cMensagem, { STR0002 }, 3 ) // #"Encerrar"

Else

	//Carrega as predecessões na tela
	TAF447Car() 
	
	oBrw:SetDescription(STR0003)    //Cadastro de Grupo de Eventos  
	oBrw:SetAlias( 'LEJ')
	oBrw:SetMenuDef( 'TAFA447' )
	oBrw:Activate() 
EndIf
 

Return
//-------------------------------------------------------------------
/*/{Protheus.doc} MenuDef
Funcao generica MVC com as opcoes de menu

@author Vitor Siqueira
@since 18/07/2016
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function MenuDef()
Local aRotina := {}

ADD OPTION aRotina Title 'Visualizar'  Action 'VIEWDEF.TAFA447' OPERATION 2 ACCESS 0
ADD OPTION aRotina Title 'Alterar'     Action 'VIEWDEF.TAFA447' OPERATION 4 ACCESS 0
ADD OPTION aRotina Title 'Imprimir'    Action 'VIEWDEF.TAFA447' OPERATION 8 ACCESS 0

Return( aRotina )
//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Funcao generica MVC do model

@return oModel - Objeto do Modelo MVC

@author Vitor Siqueira
@since 18/07/2016
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ModelDef()

Local oStruLEJ  := FWFormStruct( 1, 'LEJ' )
Local oStruLEK  := FWFormStruct( 1, 'LEK' )
Local oModel    := MPFormModel():New( 'TAFA447',,,{ |oModel| SaveModel( oModel ) } )

oModel:AddFields('MODEL_LEJ', /*cOwner*/, oStruLEJ)

//===================================
//Periculosidade e Insalubridade
//===================================
oModel:AddGrid("MODEL_LEK","MODEL_LEJ",oStruLEK, , { || .F. })
oModel:GetModel("MODEL_LEK"):SetUniqueLine({"LEK_IDEVEN"})

//Relacionamentos
oModel:SetRelation("MODEL_LEK",{ {"LEK_FILIAL","xFilial('LEK')"}, {"LEK_ID","LEJ_ID"}},LEK->(IndexKey(1)) )

oModel:GetModel("MODEL_LEJ"):SetPrimaryKey({"LEJ_IDEVEN"})

Return oModel
//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
Funcao generica MVC do View

@return oView - Objeto da View MVC

@author Vitor Siqueira
@since 18/07/2016
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ViewDef()

Local oModel   := FWLoadModel( 'TAFA447' )
Local oStruLEJ := FWFormStruct( 2, 'LEJ' )
Local oStruLEK := FWFormStruct( 2, 'LEK' )
Local oView    := FWFormView():New()

oView:SetModel( oModel )

oView:AddField( "VIEW_LEJ", oStruLEJ, "MODEL_LEJ" )
oView:EnableTitleView( "VIEW_LEJ", STR0003 ) //Cadastro de Predecessão de Eventos

oView:AddGrid( "VIEW_LEK", oStruLEK, "MODEL_LEK" )
oView:EnableTitleView( "VIEW_LEK", STR0004 ) //Eventos Predecessores

/*-----------------------------------------------------------------------------------
Estrutura do Folder
-------------------------------------------------------------------------------------*/
oView:CreateHorizontalBox("PAINEL_PRINCIPAL",20)
oView:CreateFolder("FOLDER_PRINCIPAL","PAINEL_PRINCIPAL")

oView:CreateHorizontalBox("PAINEL_INFERIOR",80)
oView:CreateFolder("FOLDER_INFERIOR","PAINEL_INFERIOR") 

oView:AddSheet("FOLDER_INFERIOR","ABA01",STR0004) 
oView:CreateHorizontalBox("PAINEL_LEK",100,,,"FOLDER_INFERIOR","ABA01") //LEK

oView:SetOwnerView( "VIEW_LEJ", "PAINEL_PRINCIPAL" )
oView:SetOwnerView( "VIEW_LEK", "PAINEL_LEK" )

oStruLEK:RemoveField("LEK_ID")

Return oView

//-------------------------------------------------------------------
/*/{Protheus.doc} SaveModel
Funcao de gravacao dos dados, chamada no final, no momento da
confirmacao do modelo
                                                                                                                               
@param  oModel -> Modelo de dados

@return .T.

@author Vitor Siqueira
@since 18/07/2016
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function SaveModel( oModel )

Local nOperation := oModel:GetOperation()

Begin Transaction
	FwFormCommit( oModel )       
End Transaction
       
Return .T.
//-------------------------------------------------------------------
/*/{Protheus.doc} TAF447Car    
Função de efetuar a carga dos eventos e suas predecessões,
atendendo as regras descritas no manual de orientação do eSocial.
@Return    

@author Vitor Siqueira
@since 18/07/2016
@version 1.0
/*/
//-------------------------------------------------------------------
Function TAF447Car()    

Local oModel   := Nil
Local aPredEvt := {}
Local nX	   := 1
Local nY	   := 1
Local nZ	   := 1
Local cIdGrupo := ""
Local cCodGrp  := ""
Local cIdEvt   := ""
Local aPredec  := TAF447Evt() // Retorna todas as predecessões

LEJ->( dbSetOrder( 2 ) )	
	
Begin Transaction
	While nZ <= Len(aPredec)
	
		aPredEvt := aPredec[nZ]
		
		nX := 1
		While nX <= len(aPredEvt)
		
			oModel:= FWLoadModel("TAFA447")
			oModel:SetOperation( 3 )
			oModel:Activate()
			
			//Verifica se ja existe o registro do evento pai LEJ
			If !LEJ->( MsSeek( xFilial("LEJ") + aPredEvt[1][1] ) )
							
				cCodGrp := aPredEvt[nX][1]
				oModel:GetModel( 'MODEL_LEJ' ):LVALID	:= .T.
					
				oModel:LoadValue( "MODEL_LEJ","LEJ_FILIAL", xFilial("LEJ") )
				oModel:LoadValue( "MODEL_LEJ","LEJ_IDEVEN", cCodGrp )
				
				nY := 1
				While nY <= Len(aPredEvt) .And. cCodGrp == aPredEvt[nY][1]
					
					oModel:GetModel( 'MODEL_LEK' ):LVALID	:= .T.
					If nY > 1
						oModel:GetModel( "MODEL_LEK" ):AddLine()
					EndIf
					oModel:LoadValue( "MODEL_LEK","LEK_FILIAL"   ,xFilial( "LEK" ) )
					oModel:LoadValue( "MODEL_LEK","LEK_IDEVEN"   ,aPredEvt[nY][2] )
					nY++
					
				EndDo
				
				FwFormCommit( oModel )
				ConfirmSX8()
				
				fwFormCancel( oModel )
				FreeObj( oModel )
				
			Else // Se ja existir o Pai LEJ cadastro só o filho
				
				LEK->(dbSetOrder(1))
				If !LEK->( MSSeek( xFilial("LEK") + (LEJ->LEJ_ID + aPredEvt[nX][2]) ) )
						
					If RecLock( "LEK", .T. )
						 LEK ->LEK_FILIAL   := xFilial("LEK")
						 LEK ->LEK_ID     	:= LEJ->LEJ_ID 					 				
						 LEK ->LEK_IDEVEN   := aPredEvt[nX][2]
						 LEK ->( MsUnlock() )
					EndIf
					
				EndIf

			EndIf
			
			nX++
		EndDo
	
		nZ++
	EndDo
End Transaction
            
Return  

//-------------------------------------------------------------------
/*/{Protheus.doc} TAF447Evt
Funcao que retorna um array com todas as predecessões e suas amarrações
                                                                                                                               
@param  oModel -> Modelo de dados

@return .T.

@author Vitor Siqueira
@since 19/07/2016
@version 1.0
/*/
//-------------------------------------------------------------------
Function TAF447Evt()

Local aGrpEven  := {}
Local cIdEvt	:= ""
Local aPredec	:= {}

//"S-1005"
cIdEvt := Posicione("C8E",2,xFilial("C8E") + "S-1005","C8E_ID" )
aAdd (aGrpEven,{cIdEvt,Posicione("C8E",2,xFilial("C8E") + "S-1070","C8E_ID" )} )
aAdd (aPredec, aGrpEven) 
aGrpEven  := {}

//S-1010
cIdEvt := Posicione("C8E",2,xFilial("C8E") + "S-1010","C8E_ID" )
aAdd (aGrpEven,{cIdEvt,Posicione("C8E",2,xFilial("C8E") + "S-1070","C8E_ID" )   } )
aAdd (aPredec, aGrpEven) 
aGrpEven  := {}

//S-1020
cIdEvt := Posicione("C8E",2,xFilial("C8E") + "S-1020","C8E_ID" )
aAdd (aGrpEven,{cIdEvt,Posicione("C8E",2,xFilial("C8E") + "S-1070","C8E_ID" )   } )
aAdd (aPredec, aGrpEven) 
aGrpEven  := {}

//S-1060
cIdEvt := Posicione("C8E",2,xFilial("C8E") + "S-1060","C8E_ID" )
aAdd (aGrpEven,{cIdEvt,Posicione("C8E",2,xFilial("C8E") + "S-1005","C8E_ID" )   } )
aAdd (aGrpEven,{cIdEvt,Posicione("C8E",2,xFilial("C8E") + "S-1020","C8E_ID" )   } )
aAdd (aPredec, aGrpEven) 
aGrpEven  := {}

//S-1080
cIdEvt := Posicione("C8E",2,xFilial("C8E") + "S-1080","C8E_ID" )
aAdd (aGrpEven,{cIdEvt,Posicione("C8E",2,xFilial("C8E") + "S-1005","C8E_ID" )   } )
aAdd (aPredec, aGrpEven) 
aGrpEven  := {}

//S-1200
cIdEvt := Posicione("C8E",2,xFilial("C8E") + "S-1200","C8E_ID" )
aAdd (aGrpEven,{cIdEvt,Posicione("C8E",2,xFilial("C8E") + "S-1005","C8E_ID" )   } )
aAdd (aGrpEven,{cIdEvt,Posicione("C8E",2,xFilial("C8E") + "S-1010","C8E_ID" )   } )
aAdd (aGrpEven,{cIdEvt,Posicione("C8E",2,xFilial("C8E") + "S-1020","C8E_ID" )   } )
aAdd (aGrpEven,{cIdEvt,Posicione("C8E",2,xFilial("C8E") + "S-1070","C8E_ID" )   } )
aAdd (aGrpEven,{cIdEvt,Posicione("C8E",2,xFilial("C8E") + "S-2100","C8E_ID" )   } )
aAdd (aGrpEven,{cIdEvt,Posicione("C8E",2,xFilial("C8E") + "S-2200","C8E_ID" )   } )
aAdd (aPredec, aGrpEven) 
aGrpEven  := {}

//S-1202
/*cIdEvt := aIdEvts[AScan(aIdEvts,{|x| x[1] == "S-1202" })][2]
	
aAdd (aGrpEven,{cIdEvt,Posicione("C8E",2,xFilial("C8E") + "S-1010","C8E_ID" )   } )
aAdd (aGrpEven,{cIdEvt,Posicione("C8E",2,xFilial("C8E") + "S-1070","C8E_ID" )   } )
aAdd (aGrpEven,{cIdEvt,Posicione("C8E",2,xFilial("C8E") + "S-2100","C8E_ID" )   } )
aAdd (aGrpEven,{cIdEvt,Posicione("C8E",2,xFilial("C8E") + "S-2200","C8E_ID" )   } )
aAdd (aGrpEven,{cIdEvt,Posicione("C8E",2,xFilial("C8E") + "S-2300","C8E_ID" )   } )
aAdd (aPredec, aGrpEven) 
aGrpEven  := {}*/

//S-1210
cIdEvt := Posicione("C8E",2,xFilial("C8E") + "S-1210","C8E_ID" )
aAdd (aGrpEven,{cIdEvt,Posicione("C8E",2,xFilial("C8E") + "S-1010","C8E_ID" )   } )	
aAdd (aGrpEven,{cIdEvt,Posicione("C8E",2,xFilial("C8E") + "S-1200","C8E_ID" )   } )
//aAdd (aGrpEven,{cIdEvt,1,aIdEvts[AScan(aIdEvts,{|x| x[1] == "S-1202" })][2]   } )
aAdd (aGrpEven,{cIdEvt,Posicione("C8E",2,xFilial("C8E") + "S-2299","C8E_ID" )   } )
aAdd (aGrpEven,{cIdEvt,Posicione("C8E",2,xFilial("C8E") + "S-2399","C8E_ID" )   } )
aAdd (aPredec, aGrpEven) 
aGrpEven  := {}

//S-1220
/*cIdEvt := aIdEvts[AScan(aIdEvts,{|x| x[1] == "S-1220" })][2]
	
aAdd (aPredec, aGrpEven) 
aGrpEven  := {}*/

//S-1250
cIdEvt := Posicione("C8E",2,xFilial("C8E") + "S-1250","C8E_ID" )
aAdd (aGrpEven,{cIdEvt,Posicione("C8E",2,xFilial("C8E") + "S-1005","C8E_ID" )   } )
aAdd (aPredec, aGrpEven) 
aGrpEven  := {}

//S-1260
cIdEvt := Posicione("C8E",2,xFilial("C8E") + "S-1260","C8E_ID" )
aAdd (aGrpEven,{cIdEvt,Posicione("C8E",2,xFilial("C8E") + "S-1005","C8E_ID" )   } )
aAdd (aGrpEven,{cIdEvt,Posicione("C8E",2,xFilial("C8E") + "S-1070","C8E_ID" )   } )
aAdd (aPredec, aGrpEven) 
aGrpEven  := {}

//S-1270
cIdEvt := Posicione("C8E",2,xFilial("C8E") + "S-1270","C8E_ID" )
aAdd (aGrpEven,{cIdEvt,Posicione("C8E",2,xFilial("C8E") + "S-1005","C8E_ID" )   } )
aAdd (aGrpEven,{cIdEvt,Posicione("C8E",2,xFilial("C8E") + "S-1070","C8E_ID" )   } )
aAdd (aPredec, aGrpEven) 
aGrpEven  := {}

//S-1280
cIdEvt := Posicione("C8E",2,xFilial("C8E") + "S-1280","C8E_ID" )
aAdd (aGrpEven,{cIdEvt,Posicione("C8E",2,xFilial("C8E") + "S-1080","C8E_ID" )   } )
aAdd (aPredec, aGrpEven) 
aGrpEven  := {}

//S-2100
cIdEvt := Posicione("C8E",2,xFilial("C8E") + "S-2100","C8E_ID" )
aAdd (aGrpEven,{cIdEvt,Posicione("C8E",2,xFilial("C8E") + "S-1005","C8E_ID" )   } )
aAdd (aGrpEven,{cIdEvt,Posicione("C8E",2,xFilial("C8E") + "S-1030","C8E_ID" )   } )
aAdd (aGrpEven,{cIdEvt,Posicione("C8E",2,xFilial("C8E") + "S-1040","C8E_ID" )   } )
aAdd (aGrpEven,{cIdEvt,Posicione("C8E",2,xFilial("C8E") + "S-1050","C8E_ID" )   } )
aAdd (aGrpEven,{cIdEvt,Posicione("C8E",2,xFilial("C8E") + "S-1070","C8E_ID" )   } )
aAdd (aPredec, aGrpEven) 
aGrpEven  := {}


//S-2200
cIdEvt := Posicione("C8E",2,xFilial("C8E") + "S-2200","C8E_ID" )
aAdd (aGrpEven,{cIdEvt,Posicione("C8E",2,xFilial("C8E") + "S-1005","C8E_ID" )   } )
aAdd (aGrpEven,{cIdEvt,Posicione("C8E",2,xFilial("C8E") + "S-1030","C8E_ID" )   } )
aAdd (aGrpEven,{cIdEvt,Posicione("C8E",2,xFilial("C8E") + "S-1040","C8E_ID" )   } )
aAdd (aGrpEven,{cIdEvt,Posicione("C8E",2,xFilial("C8E") + "S-1050","C8E_ID" )   } )
aAdd (aGrpEven,{cIdEvt,Posicione("C8E",2,xFilial("C8E") + "S-1070","C8E_ID" )   } )
aAdd (aGrpEven,{cIdEvt,Posicione("C8E",2,xFilial("C8E") + "S-2190","C8E_ID" )   } )
aAdd (aPredec, aGrpEven) 
aGrpEven  := {}

//S-2205
cIdEvt := Posicione("C8E",2,xFilial("C8E") + "S-2205","C8E_ID" )
aAdd (aGrpEven,{cIdEvt,Posicione("C8E",2,xFilial("C8E") + "S-2100","C8E_ID" )   } )
aAdd (aGrpEven,{cIdEvt,Posicione("C8E",2,xFilial("C8E") + "S-2200","C8E_ID" )   } )
aAdd (aGrpEven,{cIdEvt,Posicione("C8E",2,xFilial("C8E") + "S-2205","C8E_ID" )   } )
aAdd (aGrpEven,{cIdEvt,Posicione("C8E",2,xFilial("C8E") + "S-2300","C8E_ID" )   } )
aAdd (aPredec, aGrpEven) 
aGrpEven  := {}

//S-2206
cIdEvt := Posicione("C8E",2,xFilial("C8E") + "S-2206","C8E_ID" )
aAdd (aGrpEven,{cIdEvt,Posicione("C8E",2,xFilial("C8E") + "S-1005","C8E_ID" )   } )
aAdd (aGrpEven,{cIdEvt,Posicione("C8E",2,xFilial("C8E") + "S-1030","C8E_ID" )   } )
aAdd (aGrpEven,{cIdEvt,Posicione("C8E",2,xFilial("C8E") + "S-1040","C8E_ID" )   } )
aAdd (aGrpEven,{cIdEvt,Posicione("C8E",2,xFilial("C8E") + "S-1050","C8E_ID" )   } )
aAdd (aGrpEven,{cIdEvt,Posicione("C8E",2,xFilial("C8E") + "S-1070","C8E_ID" )   } )
aAdd (aGrpEven,{cIdEvt,Posicione("C8E",2,xFilial("C8E") + "S-2100","C8E_ID" )   } )
aAdd (aGrpEven,{cIdEvt,Posicione("C8E",2,xFilial("C8E") + "S-2200","C8E_ID" )   } )
aAdd (aPredec, aGrpEven) 
aGrpEven  := {}

//S-2210
cIdEvt := Posicione("C8E",2,xFilial("C8E") + "S-2210","C8E_ID" )
aAdd (aGrpEven,{cIdEvt,Posicione("C8E",2,xFilial("C8E") + "S-1005","C8E_ID" )   } )
aAdd (aGrpEven,{cIdEvt,Posicione("C8E",2,xFilial("C8E") + "S-2100","C8E_ID" )   } )	
aAdd (aGrpEven,{cIdEvt,Posicione("C8E",2,xFilial("C8E") + "S-2200","C8E_ID" )   } )
aAdd (aGrpEven,{cIdEvt,Posicione("C8E",2,xFilial("C8E") + "S-2300","C8E_ID" )   } )
aAdd (aPredec, aGrpEven) 
aGrpEven  := {}

//S-2220
cIdEvt := Posicione("C8E",2,xFilial("C8E") + "S-2220","C8E_ID" )
aAdd (aGrpEven,{cIdEvt,Posicione("C8E",2,xFilial("C8E") + "S-2100","C8E_ID" )   } )
aAdd (aGrpEven,{cIdEvt,Posicione("C8E",2,xFilial("C8E") + "S-2200","C8E_ID" )   } )
aAdd (aPredec, aGrpEven) 
aGrpEven  := {}

//S-2230
cIdEvt := Posicione("C8E",2,xFilial("C8E") + "S-2230","C8E_ID" )
aAdd (aGrpEven,{cIdEvt,Posicione("C8E",2,xFilial("C8E") + "S-1005","C8E_ID" )   } )
aAdd (aGrpEven,{cIdEvt,Posicione("C8E",2,xFilial("C8E") + "S-2100","C8E_ID" )   } )
aAdd (aGrpEven,{cIdEvt,Posicione("C8E",2,xFilial("C8E") + "S-2200","C8E_ID" )   } )	
aAdd (aPredec, aGrpEven) 
aGrpEven  := {}

//S-2240
cIdEvt := Posicione("C8E",2,xFilial("C8E") + "S-2240","C8E_ID" )
aAdd (aGrpEven,{cIdEvt,Posicione("C8E",2,xFilial("C8E") + "S-1060","C8E_ID" )   } )	
aAdd (aGrpEven,{cIdEvt,Posicione("C8E",2,xFilial("C8E") + "S-2100","C8E_ID" )   } )
aAdd (aGrpEven,{cIdEvt,Posicione("C8E",2,xFilial("C8E") + "S-2200","C8E_ID" )   } )
aAdd (aPredec, aGrpEven) 
aGrpEven  := {}

//S-2241
cIdEvt := Posicione("C8E",2,xFilial("C8E") + "S-2241","C8E_ID" )
aAdd (aGrpEven,{cIdEvt,Posicione("C8E",2,xFilial("C8E") + "S-1060","C8E_ID" )   } )	
aAdd (aGrpEven,{cIdEvt,Posicione("C8E",2,xFilial("C8E") + "S-2100","C8E_ID" )   } )
aAdd (aGrpEven,{cIdEvt,Posicione("C8E",2,xFilial("C8E") + "S-2200","C8E_ID" )   } )
aAdd (aPredec, aGrpEven) 
aGrpEven  := {}

//S-2250
cIdEvt := Posicione("C8E",2,xFilial("C8E") + "S-2250","C8E_ID" )	
aAdd (aGrpEven,{cIdEvt,Posicione("C8E",2,xFilial("C8E") + "S-2100","C8E_ID" )   } )
aAdd (aGrpEven,{cIdEvt,Posicione("C8E",2,xFilial("C8E") + "S-2200","C8E_ID" )   } )
aAdd (aPredec, aGrpEven) 
aGrpEven  := {}

//S-2298
cIdEvt := Posicione("C8E",2,xFilial("C8E") + "S-2298","C8E_ID" )
aAdd (aGrpEven,{cIdEvt,Posicione("C8E",2,xFilial("C8E") + "S-1070","C8E_ID" )   } )
aAdd (aGrpEven,{cIdEvt,Posicione("C8E",2,xFilial("C8E") + "S-2100","C8E_ID" )   } )
aAdd (aGrpEven,{cIdEvt,Posicione("C8E",2,xFilial("C8E") + "S-2200","C8E_ID" )   } )
aAdd (aPredec, aGrpEven) 
aGrpEven  := {}

//S-2299
cIdEvt := Posicione("C8E",2,xFilial("C8E") + "S-2299","C8E_ID" )
aAdd (aGrpEven,{cIdEvt,Posicione("C8E",2,xFilial("C8E") + "S-1005","C8E_ID" )   } )
aAdd (aGrpEven,{cIdEvt,Posicione("C8E",2,xFilial("C8E") + "S-1010","C8E_ID" )   } )
aAdd (aGrpEven,{cIdEvt,Posicione("C8E",2,xFilial("C8E") + "S-1020","C8E_ID" )   } )
aAdd (aGrpEven,{cIdEvt,Posicione("C8E",2,xFilial("C8E") + "S-1210","C8E_ID" )   } )
aAdd (aGrpEven,{cIdEvt,Posicione("C8E",2,xFilial("C8E") + "S-2100","C8E_ID" )   } )
aAdd (aGrpEven,{cIdEvt,Posicione("C8E",2,xFilial("C8E") + "S-2200","C8E_ID" )   } )
aAdd (aGrpEven,{cIdEvt,Posicione("C8E",2,xFilial("C8E") + "S-2205","C8E_ID" )   } )
aAdd (aGrpEven,{cIdEvt,Posicione("C8E",2,xFilial("C8E") + "S-2300","C8E_ID" )   } )
aAdd (aPredec, aGrpEven) 
aGrpEven  := {}

//S-2300
cIdEvt := Posicione("C8E",2,xFilial("C8E") + "S-2300","C8E_ID" )
aAdd (aGrpEven,{cIdEvt,Posicione("C8E",2,xFilial("C8E") + "S-1030","C8E_ID" )   } )
aAdd (aGrpEven,{cIdEvt,Posicione("C8E",2,xFilial("C8E") + "S-1040","C8E_ID" )   } )
aAdd (aPredec, aGrpEven) 
aGrpEven  := {}

//S-2306
cIdEvt := Posicione("C8E",2,xFilial("C8E") + "S-2306","C8E_ID" )
aAdd (aGrpEven,{cIdEvt,Posicione("C8E",2,xFilial("C8E") + "S-1030","C8E_ID" )   } )
aAdd (aGrpEven,{cIdEvt,Posicione("C8E",2,xFilial("C8E") + "S-1040","C8E_ID" )   } )
aAdd (aGrpEven,{cIdEvt,Posicione("C8E",2,xFilial("C8E") + "S-2100","C8E_ID" )   } )
aAdd (aGrpEven,{cIdEvt,Posicione("C8E",2,xFilial("C8E") + "S-2200","C8E_ID" )   } )
aAdd (aGrpEven,{cIdEvt,Posicione("C8E",2,xFilial("C8E") + "S-2300","C8E_ID" )   } )
aAdd (aPredec, aGrpEven) 
aGrpEven  := {}

//S-2399
cIdEvt := Posicione("C8E",2,xFilial("C8E") + "S-2399","C8E_ID" )
aAdd (aGrpEven,{cIdEvt,Posicione("C8E",2,xFilial("C8E") + "S-1005","C8E_ID" )   } )
aAdd (aGrpEven,{cIdEvt,Posicione("C8E",2,xFilial("C8E") + "S-1010","C8E_ID" )   } )
aAdd (aGrpEven,{cIdEvt,Posicione("C8E",2,xFilial("C8E") + "S-1020","C8E_ID" )   } )
aAdd (aGrpEven,{cIdEvt,Posicione("C8E",2,xFilial("C8E") + "S-1210","C8E_ID" )   } )
aAdd (aGrpEven,{cIdEvt,Posicione("C8E",2,xFilial("C8E") + "S-2100","C8E_ID" )   } )
aAdd (aGrpEven,{cIdEvt,Posicione("C8E",2,xFilial("C8E") + "S-2200","C8E_ID" )   } )
aAdd (aGrpEven,{cIdEvt,Posicione("C8E",2,xFilial("C8E") + "S-2300","C8E_ID" )   } )
aAdd (aPredec, aGrpEven) 
aGrpEven  := {}

//S-3000
cIdEvt := Posicione("C8E",2,xFilial("C8E") + "S-3000","C8E_ID" )
aAdd (aGrpEven,{cIdEvt,Posicione("C8E",2,xFilial("C8E") + "S-1200","C8E_ID" )   } )
//aAdd (aGrpEven,{cIdEvt,Posicione("C8E",2,xFilial("C8E") + "S-1202","C8E_ID" )   } )
aAdd (aGrpEven,{cIdEvt,Posicione("C8E",2,xFilial("C8E") + "S-1210","C8E_ID" )   } )
//aAdd (aGrpEven,{cIdEvt,1,aIdEvts[AScan(aIdEvts,{|x| x[1] == "S-1220" })][2]   } )
aAdd (aGrpEven,{cIdEvt,Posicione("C8E",2,xFilial("C8E") + "S-1250","C8E_ID" )   } )
aAdd (aGrpEven,{cIdEvt,Posicione("C8E",2,xFilial("C8E") + "S-1260","C8E_ID" )   } )
aAdd (aGrpEven,{cIdEvt,Posicione("C8E",2,xFilial("C8E") + "S-1270","C8E_ID" )   } )
aAdd (aGrpEven,{cIdEvt,Posicione("C8E",2,xFilial("C8E") + "S-1280","C8E_ID" )   } )
aAdd (aGrpEven,{cIdEvt,Posicione("C8E",2,xFilial("C8E") + "S-2100","C8E_ID" )   } )
aAdd (aGrpEven,{cIdEvt,Posicione("C8E",2,xFilial("C8E") + "S-2190","C8E_ID" )   } )
aAdd (aGrpEven,{cIdEvt,Posicione("C8E",2,xFilial("C8E") + "S-2200","C8E_ID" )   } )
aAdd (aGrpEven,{cIdEvt,Posicione("C8E",2,xFilial("C8E") + "S-2205","C8E_ID" )   } )
aAdd (aGrpEven,{cIdEvt,Posicione("C8E",2,xFilial("C8E") + "S-2206","C8E_ID" )   } )
aAdd (aGrpEven,{cIdEvt,Posicione("C8E",2,xFilial("C8E") + "S-2210","C8E_ID" )   } )
aAdd (aGrpEven,{cIdEvt,Posicione("C8E",2,xFilial("C8E") + "S-2220","C8E_ID" )   } )
aAdd (aGrpEven,{cIdEvt,Posicione("C8E",2,xFilial("C8E") + "S-2230","C8E_ID" )   } )
aAdd (aGrpEven,{cIdEvt,Posicione("C8E",2,xFilial("C8E") + "S-2240","C8E_ID" )   } )
aAdd (aGrpEven,{cIdEvt,Posicione("C8E",2,xFilial("C8E") + "S-2241","C8E_ID" )   } )
aAdd (aGrpEven,{cIdEvt,Posicione("C8E",2,xFilial("C8E") + "S-2250","C8E_ID" )   } )
aAdd (aGrpEven,{cIdEvt,Posicione("C8E",2,xFilial("C8E") + "S-2298","C8E_ID" )   } )
aAdd (aGrpEven,{cIdEvt,Posicione("C8E",2,xFilial("C8E") + "S-2299","C8E_ID" )   } )
aAdd (aGrpEven,{cIdEvt,Posicione("C8E",2,xFilial("C8E") + "S-2300","C8E_ID" )   } )
aAdd (aGrpEven,{cIdEvt,Posicione("C8E",2,xFilial("C8E") + "S-2306","C8E_ID" )   } )
aAdd (aGrpEven,{cIdEvt,Posicione("C8E",2,xFilial("C8E") + "S-2399","C8E_ID" )   } )
aAdd (aPredec, aGrpEven) 
aGrpEven  := {}

//S-4000
cIdEvt := Posicione("C8E",2,xFilial("C8E") + "S-4000","C8E_ID" )	
aAdd (aGrpEven,{cIdEvt,Posicione("C8E",2,xFilial("C8E") + "S-2100","C8E_ID" )   } )
aAdd (aGrpEven,{cIdEvt,Posicione("C8E",2,xFilial("C8E") + "S-2200","C8E_ID" )   } )
aAdd (aGrpEven,{cIdEvt,Posicione("C8E",2,xFilial("C8E") + "S-2300","C8E_ID" )   } )
aAdd (aPredec, aGrpEven) 
aGrpEven  := {}

Return aPredec
//-------------------------------------------------------------------
/*/{Protheus.doc} Taf447Log

@param aLogErro - Array contendo as caracteristicas do erro 
                
Função responsavel por gerar apresentar os erros encontrados na 
inclusão do grupo de eventos.

@author Vitor Siqueira
@since 18/07/2016
@version 1.0
/*/                                                                                                                                          
//-------------------------------------------------------------------
Static Function Taf447Log(oModel)

Local cMsgErro  := ""   
Local nX  	  	:= 1
Local cGrpEvent := ""

cMsgErro := STR0005
 
If Valtype(oModel) <> "U" 
	oModel:SetErrorMessage(, , , , , cMsgErro, , , )
Else
	Aviso(STR0007 ,cMsgErro,{STR0008 },3) 
Endif	

Return (Nil)
