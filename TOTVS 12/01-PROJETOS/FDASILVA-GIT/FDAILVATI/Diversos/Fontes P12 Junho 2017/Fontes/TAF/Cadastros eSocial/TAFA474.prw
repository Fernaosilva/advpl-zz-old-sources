#INCLUDE "PROTHEUS.CH" 
#INCLUDE "FWMVCDEF.CH" 
#INCLUDE "TAFA474.CH" 
//-------------------------------------------------------------------
/*/{Protheus.doc} TAFA474
Cadastro de grupo de Prececessão de fila

@author Vitor Siqueira
@since 15/05/2017
@version 1.0

/*/ 
//-------------------------------------------------------------------
Function TAFA474()
Local cTitulo   as char
Local cMensagem as char
Private oBrw    as object

cTitulo	  := ""
cMensagem := ""
oBrw 	  :=  FWmBrowse():New()

oBrw:SetDescription(STR0003)    //Cadastro de Predecessão da Fila
oBrw:SetAlias( 'T6S')
oBrw:SetMenuDef( 'TAFA474' )
oBrw:Activate() 
 

Return
//-------------------------------------------------------------------
/*/{Protheus.doc} MenuDef
Funcao generica MVC com as opcoes de menu

@author Vitor Siqueira
@since 15/05/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function MenuDef()
Local aFuncao	as array
Local aRotina	as array

aFuncao := {}

Aadd( aFuncao, { "" , "TAFA474Pred(.T.)", "7", 3 } )
Aadd( aFuncao, { "" , "TAFA474Pred(.F.)", "8" } )
aRotina	:=	xFunMnuTAF( "TAFA474" , , aFuncao)

Return( aRotina )
//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Funcao generica MVC do model

@return oModel - Objeto do Modelo MVC

@author Vitor Siqueira
@since 15/05/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ModelDef()
Local oStruT6S  as object 
Local oStruT6T  as object 
Local oModel    as object 

oStruT6S  := FWFormStruct( 1, 'T6S' )
oStruT6T  := FWFormStruct( 1, 'T6T' )
oModel    := MPFormModel():New( 'TAFA474',,,{ |oModel| SaveModel( oModel ) } )

oModel:AddFields('MODEL_T6S', /*cOwner*/, oStruT6S)
oModel:AddGrid("MODEL_T6T","MODEL_T6S",oStruT6T)
oModel:GetModel("MODEL_T6T"):SetUniqueLine({"T6T_IDEVEN"})

//Relacionamento
oModel:SetRelation("MODEL_T6T",{ {"T6T_FILIAL","xFilial('T6T')"}, {"T6T_ID","T6S_ID"}},T6T->(IndexKey(1)) )

oModel:GetModel("MODEL_T6S"):SetPrimaryKey({"T6S_IDEVEN"})

Return oModel
//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
Funcao generica MVC do View

@return oView - Objeto da View MVC

@author Vitor Siqueira
@since 15/05/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ViewDef()

Local oModel   as object
Local oStruT6S as object
Local oStruT6T as object
Local oView    as object

oModel   := FWLoadModel( 'TAFA474' )
oStruT6S := FWFormStruct( 2, 'T6S' )
oStruT6T := FWFormStruct( 2, 'T6T' )
oView    := FWFormView():New()

oView:SetModel( oModel )

oView:AddField( "VIEW_T6S", oStruT6S, "MODEL_T6S" )
oView:EnableTitleView( "VIEW_T6S", STR0003 ) //Cadastro de Predecessão de Eventos

oView:AddGrid( "VIEW_T6T", oStruT6T, "MODEL_T6T" )
oView:EnableTitleView( "VIEW_T6T", STR0004 ) //Eventos Predecessores

/*-----------------------------------------------------------------------------------
Estrutura do Folder
-------------------------------------------------------------------------------------*/
oView:CreateHorizontalBox("PAINEL_PRINCIPAL",20)
oView:CreateFolder("FOLDER_PRINCIPAL","PAINEL_PRINCIPAL")

oView:CreateHorizontalBox("PAINEL_INFERIOR",80)
oView:CreateFolder("FOLDER_INFERIOR","PAINEL_INFERIOR") 

oView:AddSheet("FOLDER_INFERIOR","ABA01",STR0004) 
oView:CreateHorizontalBox("PAINEL_T6T",100,,,"FOLDER_INFERIOR","ABA01") //T6T

oView:SetOwnerView( "VIEW_T6S", "PAINEL_PRINCIPAL" )
oView:SetOwnerView( "VIEW_T6T", "PAINEL_T6T" )


Return oView

//-------------------------------------------------------------------
/*/{Protheus.doc} SaveModel
Funcao de gravacao dos dados, chamada no final, no momento da
confirmacao do modelo
                                                                                                                               
@param  oModel -> Modelo de dados

@return .T.

@author Vitor Siqueira
@since 15/05/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function SaveModel( oModel )

Local nOperation as numeric

nOperation := oModel:GetOperation()

Begin Transaction
	FwFormCommit( oModel )       
End Transaction
       
Return .T.

//-------------------------------------------------------------------
/*/{Protheus.doc} TAFA474Pred  
Exisbe mensagem na tela pergutando se o usuário deseja realmente carregar as predecessões
@Return    

@author Vitor Siqueira
@since 15/05/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Function TAFA474Pred(lAll)
Local oProcess	as object	
Local nRetorno 	as numeric
Local cIdEvt	as char

Default lAll := .T.

oProcess :=	Nil
nRetorno := 0
cIdEvt	 := ""

If lAll
	cTitulo := STR0007 // "Deseja carregar as predecessoes já pré-definidas ?"
	cMsg	:= STR0005 // "Ao clicar em confirmar, todas as predecessões serão apagadas e carregadas automaticamente."
Else
	cTitulo := STR0011 // "Deseja carregar as predecessoes já pré-definidas para o evento selecionado ?"
	cMsg	:= STR0010 // "Ao clicar em confirmar, todas as predecessões desse evento serão apagadas e carregadas automaticamente."
	cIdEvt  := T6S->T6S_IDEVEN
EndIf

nRetorno := Aviso(cTitulo,cMsg,{STR0009,STR0008},3) //# Confirmar # Fechar 
If nRetorno == 1
	oProcess := TAFProgress():New( { |lEnd| TAFA474Car(oProcess, cIdEvt)}, STR0012 ) //"Carregando Predecessões..."
	oProcess:Activate()
EndIf

Return
//-------------------------------------------------------------------
/*/{Protheus.doc} TAFA474Car    
Função de efetuar a carga dos eventos e suas predecessões,
atendendo as regras descritas no manual de orientação do eSocial.
@Return    

@author Vitor Siqueira
@since 15/05/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function TAFA474Car(oProcess, cIDEvt)    
Local oModel		as object
Local aPredEvt  	as array
Local nX	 		as numeric
Local nY	 		as numeric
Local nZ	 		as numeric
Local cIdGrupo  	as char
Local cCodGrp   	as char
Local cIdEvt		as char
Local cIdT6S		as char
Local cMsgErro  	as char
Local aPredec		as array
Local lFindEvt		as logical

Default cIDEvt := ""

oModel	 	:= Nil
aPredEvt 	:= {}
nX	 	 	:= 1
nY	 	 	:= 1
nZ	 	 	:= 1
cIdGrupo 	:= ""
cCodGrp  	:= ""
cIdT6S	 	:= ""
aPredec	 	:= {}
lFindEvt	:= .T.
T6S->( dbSetOrder( 2 ) )

if findFunction('TAF447Evt')
	aPredec := TAF447Evt() // Retorna todas as predecessões
else
	oProcess:Inc1Progress( STR0013 ) //"Clique em Finalizar."
	oProcess:Inc2Progress( STR0013 ) //"Clique em Finalizar."
	Alert( STR0014 ) //"Não foi encontrado no repositório o cadastro de predecessão das transmissões do eSocial (TAFA447). Este cadastro é pré-requisito por possuir toda a estrutura de predecessões definidas pelo Governo."
	return .F.
endif

//Só Carrega as predecessões referentes a um evt em especifico 
If !Empty(cIDEvt)
	
	//Procura o evento dentre das predecessões
	While nZ <= Len(aPredec) .and. lFindEvt
				
		If Alltrim(cIDEvt) == Alltrim(aPredec[nZ][1][1]) 
			aPredEvt := {aPredec[nZ]}
			lFindEvt := .F.
		EndIf
		
		nZ++
	EndDo
	
	aPredec := aPredEvt // Substitui todas as predecessões pelo evento encontrado
	aPredEvt := {}
	nZ		 := 1
EndIf

//Apaga todos as predecessões existentes
While nZ <= Len(aPredec)

	aPredEvt := aPredec[nZ]
	If T6S->( MsSeek( xFilial("T6S") + aPredEvt[1][1] ) )			
		oModel:= FWLoadModel("TAFA474")
		oModel:DeActivate()
		oModel:Activate()
										
		oModel:LoadValue( "MODEL_T6S","T6S_FILIAL", T6S->T6S_FILIAL )	
		oModel:LoadValue( "MODEL_T6S","T6S_ID"    , T6S->T6S_ID )
		
		FwFormCommit( oModel )
		
		fwFormCancel( oModel )
		FreeObj( oModel )
	EndIf
	
	nZ++
EndDo
		
aPredEvt := {}
nZ		 := 1

Begin Transaction
		
	While nZ <= Len(aPredec)
			
		aPredEvt := aPredec[nZ]
				
		oProcess:Inc1Progress("Evento " + Posicione("C8E",1,xFilial("C8E") + aPredEvt[1][1],"C8E_CODIGO" ) ) 
			
		oModel:= FWLoadModel("TAFA474")
		oModel:SetOperation( 3 )
		oModel:Activate()
										
		cCodGrp := aPredEvt[nX][1]
			
		oModel:LoadValue( "MODEL_T6S","T6S_FILIAL", xFilial("T6S") )
		oModel:LoadValue( "MODEL_T6S","T6S_IDEVEN", cCodGrp )
		
		nY := 1
		While nY <= len(aPredEvt) .And. cCodGrp == aPredEvt[nY][1]
		
			oProcess:Inc2Progress( STR0012 ) //"Carregando Predecessões..."
					
			oModel:GetModel( 'MODEL_T6T' ):LVALID	:= .T.
			If nY > 1
				oModel:GetModel( "MODEL_T6T" ):AddLine()
			EndIf
			oModel:LoadValue( "MODEL_T6T","T6T_FILIAL"   ,xFilial( "T6T" ) )
			oModel:LoadValue( "MODEL_T6T","T6T_IDEVEN"   ,aPredEvt[nY][2] )
			
			nY++
			oProcess:Set1Progress(nY)	
		EndDo
			
		FwFormCommit( oModel )
		ConfirmSX8()
		
		fwFormCancel( oModel )
		FreeObj( oModel )
		
		nZ++
		oProcess:Set1Progress( nZ ) 
	EndDo
End Transaction
	
oProcess:Inc2Progress( STR0013 ) //"Clique em Finalizar."
            
Return  .T.