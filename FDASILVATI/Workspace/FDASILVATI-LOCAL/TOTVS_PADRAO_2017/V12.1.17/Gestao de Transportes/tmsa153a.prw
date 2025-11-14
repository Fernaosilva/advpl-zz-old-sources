#INCLUDE 'PROTHEUS.ch'
#INCLUDE 'FWMVCDEF.ch'
#INCLUDE 'TMSA153A.ch'

//-------------------------------------------------------------------------------------------------
/*/{Protheus.doc} TMSA153A
Cadastro de Demanda
@type function
@author Wander Horongoso.
@version 12.1.17
@since 09/04/2018
/*/
//-------------------------------------------------------------------------------------------------
Function TMSA153A()
	//Funcionalidades de Demanda	
Return

//-------------------------------------------------------------------------------------------------
/*/{Protheus.doc} MenuDef
Menu 
@type function
@author Wander Horongoso.
@version 12.1.17
@since 09/04/2018
/*/
//-------------------------------------------------------------------------------------------------
Static Function Menudef()
Local aRotina := {}

	aAdd(aRotina, {STR0001, 'VIEWDEF.TMSA153A', 0, 3, 0, NIL}) //Incluir
	aAdd(aRotina, {STR0002, 'VIEWDEF.TMSA153A', 0, 4, 0, NIL}) //Alterar
	aAdd(aRotina, {STR0003, 'VIEWDEF.TMSA153A', 0, 2, 0, NIL}) //Visualizar
	aAdd(aRotina, {STR0004, 'VIEWDEF.TMSA153A', 0, 5, 0, NIL}) //Excluir
	aAdd(aRotina, {STR0026,'TMA154Par(3, DL8->DL8_CRTDMD, DL8->DL8_COD, DL8->DL8_SEQ, DL8->DL8_PLNDMD, DL8->DL8_CLIDEV, DL8->DL8_LOJDEV, 2)', 0, 4, 0, NIL}) //Tracking
Return aRotina

//-------------------------------------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Modelo de dados 
@type function
@author Wander Horongoso.
@version 12.1.17
@since 09/04/2018
/*/
//-------------------------------------------------------------------------------------------------
Static Function ModelDef()
Local oStruDL8 := FWFormStruct(1, "DL8")
Local oStrDLA1 := FWFormStruct(1, "DLA")
Local oStrDLA2 := FWFormStruct(1, "DLA")
Local oModel

	oModel := MPFormModel():New("TMSA153A", , , {|oModel| TM153ACmt(oModel)})
	 
	oModel:SetDescription(STR0005) //Demandas
	
	oStruDL8:AddTrigger("DL8_UM", "DL8_UM", {||.T.}, {|oModel|T153DL8UM(oModel)})

	oModel:AddFields('MASTER_DL8',nil,oStruDL8)
	oModel:SetPrimaryKey({"DL8_FILIAL","DL8_COD","DL8_SEQ"})

 	//Seta inicializador padrão para cada grid
	oStrDLA1:SetProperty("DLA_TIPREG",MODEL_FIELD_INIT,FwBuildFeature(STRUCT_FEATURE_INIPAD,"1"))
	oStrDLA2:SetProperty("DLA_TIPREG",MODEL_FIELD_INIT,FwBuildFeature(STRUCT_FEATURE_INIPAD,"2"))
	 
	oModel:AddGrid('GRID_ORI','MASTER_DL8',oStrDLA1,{ | oDlOri,nLine,cOpera | T153APreVl( oDlOri, nLine, cOpera) },  { | oDlOri | TM153ARVld (oDlOri) } ,/*bPreVal*/ , /*bPosVal*/ )
	oModel:AddGrid('GRID_DES','MASTER_DL8',oStrDLA2, /*bLinePre*/,  { | oDlDes | TM153ARVld (oDlDes) } , /*bPreVal*/, /*bPosVal*/ )
	
	oModel:SetVldActivate ( { |oModel| TMSA153AVL(oModel) } )
	
	oModel:GetModel('GRID_ORI'):SetOptional(.T.)
	oModel:GetModel('GRID_DES'):SetOptional(.T.)
	
	// Faz relacionamento entre os compomentes do model
	oModel:SetRelation( 'GRID_ORI', { {'DLA_FILIAL', 'xFilial( "DLA" )'}, {'DLA_CODDMD', 'DL8_COD'}, {'DLA_SEQDMD', 'DL8_SEQ'}, {'DLA_TIPREG', '"1"'}}, DLA->( IndexKey( 1 ) ) )
	// Liga o controle de nao repeticao de linha
	oModel:GetModel( 'GRID_ORI' ):SetUniqueLine( {'DLA_CODDMD','DLA_SEQDMD','DLA_TIPREG', 'DLA_SEQREG'} )	
	
	// Faz relacionamento entre os compomentes do model
	oModel:SetRelation( 'GRID_DES', { {'DLA_FILIAL', 'xFilial( "DLA" )'}, {'DLA_CODDMD', 'DL8_COD'}, {'DLA_SEQDMD', 'DL8_SEQ'}, {'DLA_TIPREG', '"2"'}}, DLA->( IndexKey( 1 ) ) )
	// Liga o controle de nao repeticao de linha
	oModel:GetModel( 'GRID_DES' ):SetUniqueLine( {'DLA_CODDMD','DLA_SEQDMD','DLA_TIPREG', 'DLA_SEQREG'} )

Return oModel

//-------------------------------------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
Estrutura de dados 
@type function
@author Wander Horongoso.
@version 12.1.17
@since 09/04/2018
/*/
//-------------------------------------------------------------------------------------------------
Static Function ViewDef()
Local oModel   := FWLoadModel('TMSA153A')
Local oStruDL8 := FWFormStruct(2,'DL8')
Local oStrDLA1 := FWFormStruct(2,'DLA')
Local oStrDLA2 := FWFormStruct(2,'DLA')

	// Cria o objeto de View
	oView := FWFormView():New()

	// Define qual o Modelo de dados sera utilizado
	oView:SetModel( oModel )
	
	//Remove os campos para nao serem apresentado ao inclui/editar/visualizar
	oStruDL8:RemoveField("DL8_MARK")
	oStruDL8:RemoveField("DL8_FILGER")
	oStruDL8:RemoveField("DL8_CODOBS")
	oStruDL8:RemoveField("DL8_ORIDMD")
		
	oView:AddField( 'VIEW_DL8', oStruDL8, 'MASTER_DL8' )
	
	oStrDLA1:SetProperty( 'DLA_SEQREG', MVC_VIEW_CANCHANGE, .F. )
	oStrDLA2:SetProperty( 'DLA_SEQREG', MVC_VIEW_CANCHANGE, .F. )
	
	//remove o campo da grid desejada
	oStrDLA1:RemoveField( 'DLA_TIPREG' )
	oStrDLA2:RemoveField( 'DLA_TIPREG' )	
	oStrDLA1:RemoveField( 'DLA_CODDMD' )
	oStrDLA2:RemoveField( 'DLA_CODDMD' )
	oStrDLA1:RemoveField( 'DLA_SEQDMD' )
	oStrDLA2:RemoveField( 'DLA_SEQDMD' )
	oStrDLA1:RemoveField( 'DLA_CRTDMD' )
	oStrDLA2:RemoveField( 'DLA_CRTDMD' )		
	oStrDLA2:RemoveField( 'DLA_QUANT' )
		
	oView:CreateHorizontalBox('BOX_FORM',55)
	oView:CreateHorizontalBox('BOX_DOWN',45)
	oView:CreateVerticalBox('BOX_ESQ', 50 ,'BOX_DOWN')
	oView:CreateVerticalBox('BOX_DIR', 50 ,'BOX_DOWN')
	
	oView:AddGrid('GRID_ORI', oStrDLA1, 'GRID_ORI')
	oView:AddGrid('GRID_DES', oStrDLA2, 'GRID_DES')
	
	oView:AddIncrementField( 'GRID_ORI', 'DLA_SEQREG' )
	oView:AddIncrementField( 'GRID_DES', 'DLA_SEQREG' )
	
	oView:EnableTitleView('GRID_ORI', STR0006) //Região Origem 
	oView:EnableTitleView('GRID_DES', STR0007) //Região Destino 
	
	oView:SetOwnerView( 'VIEW_DL8', 'BOX_FORM')
	oView:SetOwnerView( 'GRID_ORI', 'BOX_ESQ')
	oView:SetOwnerView( 'GRID_DES', 'BOX_DIR')
	
Return oView

//-------------------------------------------------------------------------------------------------
/*/{Protheus.doc} TM153ACmt
Usado para gravação dos registros no banco de dados
@type function
@author Wander Horongoso.
@version 12.1.17
@since 10/04/2018
/*/
//-------------------------------------------------------------------------------------------------
function TM153ACmt(oModel) 
Local lRet := .T.
Local lRegiao 	:= .F.
Local oModelDLA := oModel:GetModel('GRID_ORI')
Local nOperation:= oModel:GetOperation()
Local nX		:= 0

Begin Transaction

	If nOperation == MODEL_OPERATION_INSERT .OR. nOperation == MODEL_OPERATION_UPDATE
		For nX := 1 to oModelDLA:GetQtdLine()
			oModelDLA:GoLine(nX)
			If !oModelDLA:IsDeleted(nX) .AND. !Empty(oModelDLA:GetValue("DLA_CODREG"))
				lRegiao := .T.//Encontrada uma linha não deletada com a regiao de origem informada	
				Exit		
			Endif
		Next nX
		If !lRegiao 
			oModel:SetErrorMessage (,,,,,"Demanda não possui região de origem cadastrada. Favor realizar o cadastro no grid Região Origem.")
			lRet := .F.
			DisarmTransaction()
			Break
		Endif
	EndIf
	If lRet
		//Alimenta o campo Origem da Demanda (DL8_ORIDMD)
		If IsInCallStack('TMSA153')			
			oModel:LoadValue('MASTER_DL8','DL8_ORIDMD', "1") 
		EndIf

		If oModel:GetOperation() == MODEL_OPERATION_INSERT
			If __lSX8
				ConfirmSX8()
			EndIf
		EndIf 
		
		If oModel:GetOperation() == MODEL_OPERATION_DELETE 
			TmIncTrk('2', DL8->DL8_FILIAL, DL8->DL8_COD, DL8->DL8_SEQ, ,'X', , ) //Tracking da Exclusão de Demanda
		EndIf

		If oModel:GetOperation() == MODEL_OPERATION_UPDATE .AND. DL8->DL8_QTD <> M->DL8_QTD
			TMUpQtCDmd(xFilial("DL7"), DL8->DL8_CRTDMD, DL8->DL8_QTD , 2/*Exclusão de Demanda*/) 
			TMUpQtCDmd(xFilial("DL7"), M->DL8_CRTDMD, M->DL8_QTD , 1/*Inclusão de Demanda*/) 
		EndIf

		lRet := FwFormCommit(oModel)
		If !lRet
			DisarmTransaction()
			Break
		EndIf

		If oModel:GetOperation() == MODEL_OPERATION_INSERT 
			If __lSX8
				ConfirmSX8()
			EndIf
			
			If !Empty(M->DL8_OBS)
				MSMM(DL8->DL8_CODOBS,,,M->DL8_OBS,1,,,"DL8","DL8_CODOBS")
			EndIf
			TMUpQtCDmd(xFilial("DL7"), M->DL8_CRTDMD, M->DL8_QTD , 1/*Inclusão de Demanda*/)
			TmIncTrk('2', DL8->DL8_FILIAL, DL8->DL8_COD, DL8->DL8_SEQ, ,'I', , ) //Tracking da Inclusão de Demanda 
		EndIf 

		If oModel:GetOperation() == MODEL_OPERATION_DELETE //Excluir
			If !Empty(DL8->DL8_CODOBS)
				lRet := MSMM(DL8->DL8_CODOBS,,,M->DL8_OBS,2,,,"DL8","DL8_CODOBS")
				If !lRet
					DisarmTransaction()
					Break
					Help( ,, 'Help',, STR0008, 1, 0 ) //"Erro ao gravar a observação."
				EndIf
			EndIf

			TMUpQtCDmd(xFilial("DL7"), DL8->DL8_CRTDMD, DL8->DL8_QTD , 2/*Exclusão de Demanda*/)
		EndIf
	EndIf
End Transaction

return lRet


//-------------------------------------------------------------------------------------------------
/*/{Protheus.doc} TM153AVal
Validação de campos.
Usado no valid (dicionário de dados) dos campos da tabela DL8.

@type function
@author Wander Horongoso.
@version 12.1.17
@since 10/04/2018
/*/
//-------------------------------------------------------------------------------------------------
function TM153AVal(cCampo)
Local lRet := .T.

	If cCampo $ "M->DL8_CLIDEV.M->DL8_LOJDEV"
		If Empty(M->DL8_CLIDEV) .Or. Empty(M->DL8_LOJDEV)
			M->DL8_NOMDEV := ''
		Else
			M->DL8_NOMDEV := Posicione('SA1', 1, xFilial("SA1")+M->DL8_CLIDEV+M->DL8_LOJDEV, "A1_NOME")
		EndIf
	EndIf 
		
	If cCampo $ "M->DL8_CRTDMD"
		DbSelectArea("DL7")
		DBSetOrder(1)
		If DL7->(DbSeek(xFilial("DL7")+M->DL8_CRTDMD))
			If DL7->DL7_STATUS == "2" 
				Help( ,, 'Help',, STR0023, 1, 0 ) //"Contrato de demanda está suspenso."
				lRet := .F.
			ElseIf DL7->DL7_STATUS == "3"
				Help( ,, 'Help',, STR0024, 1, 0 ) //"Contrato de demanda está encerrado."
				lRet := .F.
			EndIf
			
			If lRet
				T153CrtVal()
			EndIf
		Else
			If !Empty(M->DL8_CRTDMD)
				Help( ,, 'Help',, STR0025, 1, 0 ) //"Contrato de demanda não cadastrado."
				lRet := .F.
			Else
				T153CrtVal()
			EndIf
		EndIf
	EndIf

	If cCampo $ "M->DL8_UM"
		lRet := AjustQtDem("M->DL8_UM", "M->DL8_QTD")
	EndIf

	If cCampo $ "M->DL8_QTD"
		lRet := ValidQtDem("M->DL8_UM", "M->DL8_QTD")
	EndIf

Return lRet

//-------------------------------------------------------------------------------------------------
/*/{Protheus.doc} TM153ARVld
Validação da linha das grids de região.

@param oModelGrid: Model que contém as informações a serem validadas.
@param cTipo: indica qual grid que será validado (Regiões de origem ou destino)
@type function
@author Wander Horongoso
@version 12.1.17
@since 09/04/2018
/*/
//-------------------------------------------------------------------------------------------------
Static Function TM153ARVld (oModelGrid)//Grid)
Local lRet	:= .T.
Local nX	:= 0
Local nOperation
	
	nOperation := oModelGrid:GetOperation()
	
	If nOperation == MODEL_OPERATION_INSERT .OR. nOperation == MODEL_OPERATION_UPDATE
	
		If !Empty(oModelGrid:GetValue('DLA_HRPREV'))
			lRet:= AtVldHora(oModelGrid:GetValue('DLA_HRPREV')) //valida se o formato da hora está ok
		EndIf

		//Verifica se existe alguma linha anterior onde a data prevista é menor que a data da linha atual
		For nX := 1 to oModelGrid:GetQtdLine()

			If !oModelGrid:IsDeleted(nX) .And. nX <> oModelGrid:GetLine()
			
				//valida se a data da linha atual é menor ou igual a data da linha anterior
				If oModelGrid:GetValue('DLA_CODREG' ) == oModelGrid:GetValue('DLA_CODREG',nX ) .AND. lRet						
					Help( ,, 'Help',, STR0009 + Str(nX) + ".", 1, 0 ) //"Região já informada na linha: "							
					lRet := .F.
				EndIf

				If nX < oModelGrid:GetLine()
					//Valida se a data da linha atual é menor que a data da linha anterior. Datas em branco serão desconsideradas
					If !Empty(oModelGrid:GetValue('DLA_DTPREV')) .And. !Empty(oModelGrid:GetValue('DLA_DTPREV', nX))
						If oModelGrid:GetValue('DLA_DTPREV' ) < oModelGrid:GetValue('DLA_DTPREV',nX ) .And. lRet						
							Help( ,, 'Help',, STR0010 + Str(nX) + ".", 1, 0 ) //"Data prevista não pode ser menor que a data prevista na linha: "							
							lRet := .F.
						ElseIf oModelGrid:GetValue('DLA_DTPREV' ) == oModelGrid:GetValue('DLA_DTPREV',nX )		
							If !Empty(oModelGrid:GetValue('DLA_HRPREV')) .And. !Empty(oModelGrid:GetValue('DLA_HRPREV', nX)) .And. (oModelGrid:GetValue('DLA_HRPREV' ) <= oModelGrid:GetValue('DLA_HRPREV',nX ))
								Help( ,, 'Help',, STR0011 + Str(nX) + ".", 1, 0 ) //"Hora prevista deve ser maior que a hora prevista na linha: "								
								lRet := .F.
							EndIf
						EndIf
					EndIf
				
				ElseIf nX > oModelGrid:GetLine()
					//Valida se a data da linha atual é maior que a data da linha anterior. Datas em branco serão desconsideradas
					If !Empty(oModelGrid:GetValue('DLA_DTPREV')) .And. !Empty(oModelGrid:GetValue('DLA_DTPREV',nX))
						If oModelGrid:GetValue( 'DLA_DTPREV' ) > oModelGrid:GetValue( 'DLA_DTPREV',nX )						
							Help( ,, 'Help',, STR0012 + Str(nX) + ".", 1, 0 ) //"Data prevista não pode ser maior que a data prevista na linha: "						
							lRet:= .F.
						ElseIf oModelGrid:GetValue( 'DLA_DTPREV' ) == oModelGrid:GetValue( 'DLA_DTPREV',nX )		
							If !Empty(oModelGrid:GetValue('DLA_HRPREV')) .And. !Empty(oModelGrid:GetValue('DLA_HRPREV', nX)) .And. (oModelGrid:GetValue( 'DLA_HRPREV' ) >= oModelGrid:GetValue( 'DLA_HRPREV',nX ))
								Help( ,, 'Help',, STR0013 + Str(nX) + ".", 1, 0 ) //"Hora prevista deve ser menor que a hora prevista na linha: "								
								lRet:= .F.
							EndIf
						EndIf
					EndIf
				EndIf
						
				If !lRet
					Exit
				EndIf
			EndIf

		Next nX
			
	EndIf

Return lRet

//-------------------------------------------------------------------------------------------------
/*/{Protheus.doc} T153AFrDMD
Fraciona a demanda 
@type function
@author Ruan Ricardo Salvador
@version 12.1.17
@since 18/04/2018
/*/
//-------------------------------------------------------------------------------------------------
Function T153AFrDMD()
	Local cMarkDem := oBrwDeman:mark()
	Local nCountDMD := 0
	Local cDemanda 
	Local cSeq
	Local nOpca := 0 
	Local aField := {}
	Local oDlg
	Local oSize
	
	Private cQtdTotal := If(!Empty(DL8->DL8_QTD), DL8->DL8_QTD, '')
	Private aHeadDMD := {}
	Private aCols := {}
	Private nFraci := 0    
	Private oFraci    
	
	aAreaDL8:= DL8->(GetArea())
	DL8->(DbSetOrder(2))
	If DL8->(dbSeek(xFilial("DL8")+cMarkDem))
		While DL8->(!EOF()) .And. DL8->DL8_MARK == cMarkDem 
			nCountDMD++
			DL8->(DbSkip())
		EndDo
	EndIf

	If nCountDMD > 1
		Help( ,, 'HELP',, STR0027, 1, 0 )//"Selecionar apenas uma demanda para fracionar."
	ElseIf nCountDMD == 0
		Help( ,, 'HELP',, STR0028, 1, 0 )//"Selecionar ao menos uma demanda para fracionar."
	EndIf
	
	If nCountDMD == 1 
		//So podera ser fracionado demandas que nao estiverem em planejamento
		DL8->(DbSetOrder(2)) //reposiciona na DL8
		If DL8->(dbSeek(xFilial("DL8")+cMarkDem)) .And. Empty(DL8->DL8_PLNDMD) .And. DL8->DL8_STATUS == '1'
		
			cQtdTotal := DL8->DL8_QTD
			cDemanda  := DL8->DL8_COD
			cSeq      := DL8->DL8_SEQ
	
			aadd(aHeadDMD, {STR0022, 'DMD_SEQ', '@!', TAMSX3("DL8_SEQ")[1], 0, Nil, Nil , 'C', Nil, 'V'} )
			aadd(aHeadDMD, {STR0015, 'DMD_QTD', '@E 999,999,999.9999', TAMSX3("DL8_QTD")[1], 0, Nil, Nil , 'N', Nil, Nil} )
			
			aadd(aCols,Array(3))
			
			aCols[1][1] := '01'
			aCols[1][2] := DL8->DL8_QTD
			aCols[1][3] := .F.
			
			aadd(aField, "DMD_QTD") 
			
			//Monta o Dialog tela de fracionamento de demanda 
			DEFINE MSDIALOG oDlg FROM 000,000 TO 500,530 TITLE STR0016 Of oMainWnd PIXEL //Fracionamento de demanda
			
			//Calcula as dimensoes
			oSize := FwDefSize():New(.T.,,,oDlg)        
		
			oSize:AddObject( "CABECALHO",  100, 10, .T., .T. ) // Totalmente dimensionavel
			oSize:AddObject( "GETDADOS" ,  100, 90, .T., .T. ) // Totalmente dimensionavel 
			
			oSize:lProp 	:= .T. // Proporcional             
			oSize:aMargins 	:= { 3, 3, 3, 3 } // Espaco ao lado dos objetos 0, entre eles 3 
				
			oSize:Process() 	   // Dispara os calculos 
			
			@ oSize:GetDimension("CABECALHO","LININI") ,oSize:GetDimension("CABECALHO","COLINI")     SAY STR0017   Of oDlg PIXEL SIZE 56 ,9 //Demanda : 
			@ oSize:GetDimension("CABECALHO","LININI") ,oSize:GetDimension("CABECALHO","COLINI")+28  SAY cDemanda  Of oDlg PIXEL SIZE 29 ,9 //Numero demanda
			
			@ oSize:GetDimension("CABECALHO","LININI") ,oSize:GetDimension("CABECALHO","COLINI")+65  SAY STR0018   Of oDlg PIXEL SIZE 60 ,9 //Sequencia :
			@ oSize:GetDimension("CABECALHO","LININI") ,oSize:GetDimension("CABECALHO","COLINI")+95  SAY cSeq      Of oDlg PIXEL SIZE 37 ,9 //Numero sequencia demanda
			
			@ oSize:GetDimension("CABECALHO","LININI") ,oSize:GetDimension("CABECALHO","COLINI")+115 SAY STR0019   Of oDlg PIXEL SIZE 37 ,9 //Qtd. total
			@ oSize:GetDimension("CABECALHO","LININI") ,oSize:GetDimension("CABECALHO","COLINI")+140 SAY allTrim(str(cQtdTotal)) Of oDlg PIXEL SIZE 43 ,9 
	
			@ oSize:GetDimension("CABECALHO","LININI") ,oSize:GetDimension("CABECALHO","COLINI")+184 SAY STR0020   Of oDlg PIXEL SIZE 37 ,9 //Qtd. Fracionado
			@ oSize:GetDimension("CABECALHO","LININI") ,oSize:GetDimension("CABECALHO","COLINI")+213 SAY oFraci VAR allTrim(str(nFraci)) FONT oDlg:oFont COLOR CLR_HBLUE OF oDlg PIXEL SIZE 43 ,15 
		    	    
			oGetDad := MsNewGetDados():New(oSize:GetDimension("GETDADOS","LININI"),oSize:GetDimension("GETDADOS","COLINI"),;
		     							   oSize:GetDimension("GETDADOS","LINEND"),oSize:GetDimension("GETDADOS","COLEND"),;
											GD_INSERT+GD_UPDATE+GD_DELETE,"a153FraLOk","a153FraTOk","+DMD_SEQ",aField,,9999,"a153CampOk",/*superdel*/,"a153DelOk"/*delok*/,oDlg,aHeadDMD,aCols)
			oGetMan := oGetDad
			
			ACTIVATE MSDIALOG oDlg CENTERED ON INIT EnchoiceBar(oDlg,{||IIF(oGetDad:TudoOk(),(nOpca:=1,oDlg:End()),(nOpca:=0))},{||oDlg:End()},,/*aButtons*/)
		Else
			Help( ,, 'HELP',,STR0021, 1, 0 ) //Demanda esta em planejamento
		EndIf
	EndIf
	RestArea( aAreaDL8 )	
		
Return

//-------------------------------------------------------------------------------------------------
/*/{Protheus.doc} a153FraLOk
Linha ok da tela de fracionamento de demanda 
@type function
@author Ruan Ricardo Salvador
@version 12.1.17
@since 18/04/2018
/*/
//-------------------------------------------------------------------------------------------------
Function a153FraLOk()
Local lRet := .T.
Local nX
	
	If valtype(aCols) == 'A' .And. !Empty(aCols)
		nFraci  := 0 
						
		For nX := 1 to len(aCols)
			If !aCols[nX][Len(aCols[nX])]
				nFraci  := nFraci + aCols[nX][2]
			EndIf
		next nX
								
		If Type("oFraci")=="O"
			If nFraci > cQtdTotal
				oFraci:NCLRTEXT := CLR_HRED
			Else
				oFraci:NCLRTEXT := CLR_HBLUE
			EndIf
			oFraci:Refresh()
		EndIf
	EndIf
	
Return lRet

//-------------------------------------------------------------------------------------------------
/*/{Protheus.doc} FraCampOk
Linha ok da tela de fracionamento de demanda 
@type function
@author Ruan Ricardo Salvador
@version 12.1.17
@since 18/04/2018
/*/
//-------------------------------------------------------------------------------------------------
Function a153CampOk()
Local lRet := .T.
Local nX
	
	If valtype(aCols) == 'A' .And. !Empty(aCols)
		nFraci  := 0 
						
		For nX := 1 to len(aCols)
			If !aCols[nX][Len(aCols[nX])]
				If nX != n
					nFraci  := nFraci + aCols[nX][2]
				Else
					nFraci  := nFraci + M->DMD_QTD
				EndIf
			EndIf
		next nX
								
		If Type("oFraci")=="O"
			If nFraci > cQtdTotal
				oFraci:NCLRTEXT := CLR_HRED
			Else
				oFraci:NCLRTEXT := CLR_HBLUE
			EndIf
			oFraci:Refresh()
		EndIf
	EndIf
	
Return lRet

//-------------------------------------------------------------------------------------------------
/*/{Protheus.doc} FraCampOk
Linha ok da tela de fracionamento de demanda 
@type function
@author Ruan Ricardo Salvador
@version 12.1.17
@since 18/04/2018
/*/
//-------------------------------------------------------------------------------------------------
Function a153DelOk()
Local lRet := .T.
Local nX
	
	If valtype(aCols) == 'A' .And. !Empty(aCols)
		nFraci  := 0 
						
		For nX := 1 to len(aCols)
			If !aCols[nX][Len(aCols[nX])]
				If nX != n
					nFraci  := nFraci + aCols[nX][2]
				EndIf
			ElseIf nX == n
				nFraci  := nFraci + aCols[nX][2]
			EndIf
		next nX
								
		If Type("oFraci")=="O"
			If nFraci > cQtdTotal
				oFraci:NCLRTEXT := CLR_HRED
			Else
				oFraci:NCLRTEXT := CLR_HBLUE
			EndIf
			oFraci:Refresh()
		EndIf
	EndIf
	
Return lRet

//-------------------------------------------------------------------------------------------------
/*/{Protheus.doc} a153FraLOk
Tudo ok da tela de fracionamento de demanda 
@type function
@author Ruan Ricardo Salvador
@version 12.1.17
@since 18/04/2018
/*/
//-------------------------------------------------------------------------------------------------
Function a153FraTOk()
Local aQtdDem := {}
Local lRet := .T.
Local nX

	If Len(aCols) >= 1 
		aAreaDL8:= DL8->(GetArea())
  		DL8->(DbClearFilter())  
		DL8->(DbSetOrder(1))    
		
		If DL8->( dbSeek(xFilial('DL8')+DL8->DL8_COD+DL8->DL8_SEQ))
			If Empty(DL8->DL8_PLNDMD) .And. DL8->DL8_QTD == cQtdTotal
				nFraci  := 0					
				For nX := 1 to len(aCols)
					If !aCols[nX][Len(aCols[nX])]
						nFraci := nFraci + aCols[nX][2]
						aadd(aQtdDem, aCols[nX][2])
					EndIf
				next nX	
			
				If Type("oFraci")=="O"
					oFraci:Refresh()
				EndIf	
				
				//Funcao de fracionamento de demanda
				If TmIncDem(/*cAlias*/,/*cIndex*/,/*cChave*/,DL8->DL8_COD, DL8->DL8_SEQ, aQtdDem)
					oBrwDeman:refresh(.T.)
				Else
					lRet := .F.
				EndIf
			Else
				Help( ,, 'HELP',,STR0021, 1, 0 ) //Demanda esta em planejamento
				lRet := .F.
			EndIf
		EndIf
		RestArea( aAreaDL8 )
	Else
		lRet := .F. 
	EndIf

Return lRet

/*/{Protheus.doc} T153CrtVal
//Função responsável por validar o número do contrato de demanda.
//Também efetua a carga das regiões do contrato na demanda.
@author wander.horongoso
@since 03/05/2018
@version 1.0
@return lRet: indica que a operação foi executada
@param oModel, object, descricao
@type function
/*/
function T153CrtVal()
Local lRet := .T.
Local oModelGrid := nil
Local nY := 0
Local nGrid := 0
Local cTemp:= GetNextAlias()
Local cQuery := ''	
Local cSeq := '00'
Local lFirst
Local oModel    := FwModelActive()

	For nGrid := 1 to 2
		If nGrid == 1
			oModelGrid := oModel:GetModel('GRID_ORI')
			ClearGrid(oModel, 'GRID_ORI')
		Else
			oModelGrid := oModel:GetModel('GRID_DES')
			ClearGrid(oModel, 'GRID_DES')
		EndIf

		If !Empty(M->DL8_CRTDMD)
			cQuery := " SELECT DLA.DLA_FILIAL, DLA.DLA_TIPREG, DLA.DLA_CODREG, DLA.DLA_PREVIS "
			cQuery += " FROM " + RetSqlName('DLA') + " DLA "
			cQuery += " WHERE DLA.DLA_FILIAL = '" + xFilial('DLA') + "'"
			cQuery += " AND DLA.DLA_CRTDMD = '"+ M->DL8_CRTDMD +"'"			
			cQuery += " AND DLA.DLA_TIPREG = '" + cValToChar(nGrid) + "'"
			cQuery += " AND DLA.D_E_L_E_T_ = '' "
		
			cQuery := ChangeQuery(cQuery)
			dbUseArea( .T., "TOPCONN", TcGenQry( ,, cQuery ) , cTemp, .F., .T. )
			(cTemp)->(dbGoTop())
		
			cSeq := '00'
			lFirst := .T.		
		
			while !(cTemp)->(Eof())			
				If lFirst 
					lFirst := .F.
				Else
					oModelGrid:AddLine()
				EndIf
		
				For nY := 1 To (cTemp)->(FCount())
					If !Empty((cTemp)->(FieldGet(nY)))
						oModelGrid:LoadValue((cTemp)->(FieldName(nY)),(cTemp)->(FieldGet(nY)))
					EndIf
				Next nY
					
				cSeq := Soma1(cSeq)
				oModelGrid:LoadValue('DLA_CODDMD', DL8->DL8_COD)
				oModelGrid:LoadValue('DLA_SEQDMD', DL8->DL8_SEQ)
				oModelGrid:LoadValue('DLA_NOMREG', Posicione("DUY",1,xFilial("DUY")+(cTemp)->DLA_CODREG,"DUY_DESCRI"))
				oModelGrid:LoadValue('DLA_SEQREG', cSeq)
		
				(cTemp)->(dbSkip())		
					
			EndDo 
		
			oModelGrid:SetLine(1)
	
			(cTemp)->(dbCloseArea())
		EndIf
		
	Next nGrid

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} function
Valida se região informada pertence ou não ao contrato. 
Caso pertenca, campo DLA_PREVIS passa a ser = '1' - Sim
@author  Gustavo Krug
@since   11/05/2018
@version 12.1.17
/*/
//-------------------------------------------------------------------
Function T153AVReg(cCrtDmd, cCodReg)
Local lRet := .T.
Local cQuery := ''
Local cAliasQry := GetNextAlias()
Local oModel    := FwModelActive()
Local oModelGrid := oModel:GetModel('GRID_ORI')

	If !Empty(M->DL8_CRTDMD)

		cQuery := " SELECT DLA_CODREG, DLA_PREVIS "
		cQuery += " FROM " 		 + RetSqlName("DLA") + " DLA "
		cQuery += " WHERE 		DLA.DLA_FILIAL = '" + xFilial('DLA') + "' "
		cQuery += " AND 		DLA.DLA_CRTDMD = '" + cCrtDmd + "' " 
		cQuery += " AND 		DLA.DLA_CODREG = '" + cCodReg + "' " 
		cQuery += " AND 		DLA.D_E_L_E_T_ = ' ' "
		cQuery := ChangeQuery(cQuery)
		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasQry)

		While (cAliasQry)->(!Eof())
			If M->DLA_CODREG == (cAliasQry)->DLA_CODREG
				//MsgInfo("cMensagem","cTitulo")
				oModelGrid:LoadValue('DLA_PREVIS', (cAliasQry)->DLA_PREVIS)
			EndIf
			(cAliasQry)->(dbSkip())
		EndDo
		(cAliasQry)->(dbCloseArea())

	EndIf

Return lRet

//KRUG

//-------------------------------------------------------------------
/*/{Protheus.doc} T153DL8UM()
Gatilho do campo DL8_UM para apagar dados das quantidades de acordo com o tipo de unidade informado.
@author  Gustavo Krug
@since   11/05/2018
@version 12.1.17
/*/
//-------------------------------------------------------------------
Function T153DL8UM(oModel)
Local oModelAux := oModel:GetModel( 'MASTER_DL8' )
Local oModelDLA	:= oModelAux:GetModel('GRID_ORI')
Local nX := 0
Local nLintemp := oModelDLA:GetLine()
Local lPrev := .F.

	If M->DL8_UM <> "2"
		oModel:LoadValue("DL8_QTD",0)
		oModel:GetStruct():SetProperty("DL8_QTD", MODEL_FIELD_WHEN,{||.F.})
	ElseIf M->DL8_UM = "2"
		oModel:GetStruct():SetProperty("DL8_QTD", MODEL_FIELD_WHEN,{||.T.})
		For nX := 1 to oModelDLA:GetQtdLine()
			oModelDLA:GoLine(nX)  //Vai pra primeira linha para varrer o grid de regiao.
			If oModelDLA:GetValue('DLA_PREVIS') == '1'
				lPrev := .T.
			EndIf
			If !oModelDLA:IsDeleted(nX) 
				oModelDLA:LoadValue("DLA_QUANT",0)
				oModelDLA:ClearField("DLA_QUANT",nX)
			EndIf
		Next nx
		oModelDLA:GoLine(nLintemp)

		oModel:LoadValue("DL8_QTD",0)
	EndIf
Return
//-------------------------------------------------------------------
/*/{Protheus.doc} T153APreVl()
Função de pré-validação do submodelo, é invocado na deleção de linha, no undelete da linha, 
na inserção de uma linha e nas tentativas de atribuição de valor.
@author Gustavo Krug
@since   10/05/2018
@version 12.1.17
/*/
//-------------------------------------------------------------------
Function T153APreVl( oModelGrid, nLine, cOpera)
	Local lRet       := .T.
	Local oModelDL8 := oModelGrid:GetModel( 'MASTER_DL8' )//FWLoadModel('TMSA153C') 
	Local nOperation :=  oModelGrid:GetOperation()
	Local nQtdTot := 0
	Local nQtdSld := 0
	Local nX := 0
	Local nLintemp := oModelGrid:GetLine()
	Local lQuant:= .F.

	If Type("M->DLA_QUANT") <> "U"
		lQuant:= .T.
	Endif
	

	If (nOperation == MODEL_OPERATION_INSERT .OR. nOperation == MODEL_OPERATION_UPDATE ) .AND. (cOpera == "SETVALUE")
	
		//Efetua a soma da quantidade do grid de regiao de origem quando a unidade do contrato for diferente de 2
		If (M->DL8_UM <> "2") .AND. !EMPTY(M->DL8_UM)
			For nX := 1 to oModelGrid:GetQtdLine()
				oModelGrid:GoLine(nX)  // Vai pra primeira linha para varrer o grid de regiao.
				If !oModelGrid:IsDeleted(nX) .AND. lQuant //!EMPTY(M->DLA_QUANT)
					If !(nLine == nX )  //Como a função é chamada na pré validação, o valor do campo é o anterior, por isso aqui é validade par apegar da memória
						nQtdTot += oModelGrid:GetValue("DLA_QUANT")
					Else
						nQtdTot += M->DLA_QUANT 
					EndIf
					oModelDL8:GetModel('MASTER_DL8'):GetStruct():SetProperty("DL8_QTD", MODEL_FIELD_WHEN,{||.T.})
 					oModelDL8:SetValue("MASTER_DL8","DL8_QTD",nQtdTot)
 					oModelDL8:GetModel('MASTER_DL8'):GetStruct():SetProperty("DL8_QTD", MODEL_FIELD_WHEN,{||.F.})

				EndIf
			Next nx
			oModelGrid:GoLine(nLintemp)  //Retorna para a linha que estava possionado
		EndIf
	Elseif (nOperation == MODEL_OPERATION_INSERT .OR. nOperation == MODEL_OPERATION_UPDATE ) .AND. (cOpera == "DELETE") 	
		
		If (M->DL8_UM <> "2") .AND. !EMPTY(M->DL8_UM)
			nQtdTot := oModelDL8:GetValue("MASTER_DL8","DL8_QTD") - oModelGrid:GetValue("DLA_QUANT")
			
			oModelDL8:GetModel('MASTER_DL8'):GetStruct():SetProperty("DL8_QTD", MODEL_FIELD_WHEN,{||.T.})
			if !oModelDL8:SetValue("MASTER_DL8","DL8_QTD",nQtdTot)
				lRet:= .F.
			endif

		EndIf
	Elseif (nOperation == MODEL_OPERATION_INSERT .OR. nOperation == MODEL_OPERATION_UPDATE ) .AND. (cOpera == "UNDELETE") 

		If (M->DL8_UM <> "2") .AND. !EMPTY(M->DL8_UM)
			nQtdTot := oModelDL8:GetValue("MASTER_DL8","DL8_QTD") + oModelGrid:GetValue("DLA_QUANT")

			oModelDL8:GetModel('MASTER_DL8'):GetStruct():SetProperty("DL8_QTD", MODEL_FIELD_WHEN,{||.T.})
			If !oModelDL8:SetValue("MASTER_DL8","DL8_QTD",nQtdTot)
				lRet:= .F.
			Endif

		EndIf
	Endif
	
Return lRet                    
      
//-------------------------------------------------------------------
/*/{Protheus.doc} T153ATOK
Realiza a validação tudo OK após clicar em confirmar
@author  Marlon Augusto Heiber	
@since   08/05/2018
@version 12.1.17
/*/
//-------------------------------------------------------------------
Static Function T153ATOK(oModel)
Local lRet		:= .T.
Local lRegiao 	:= .F.
Local oModelDLA := oModel:GetModel('GRID_ORI')
Local nOperation:= oModel:GetOperation()
Local nX		:= 0
	If nOperation == MODEL_OPERATION_INSERT .OR. nOperation == MODEL_OPERATION_UPDATE
		For nX := 1 to oModelDLA:GetQtdLine()
			oModelDLA:GoLine(nX)
			If !oModelDLA:IsDeleted(nX) .AND. !Empty(oModelDLA:GetValue("DLA_CODREG"))
				lRegiao := .T.//Encontrada uma linha não deletada com a regiao de origem informada	
				Exit		
			Endif
		Next nX
		If !lRegiao 
			oModel:SetErrorMessage (,,,,,"Demanda não possui região de origem cadastrada. Favor realizar o cadastro no grid Região Origem.")
			lRet := .F.
		Endif
	EndIf
Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} TMSA153AVL
Realiza a pré validação ao clicar em "Alterar" 
@author  Marlon Augusto Heiber	
@since   21/05/2018
@version 12.1.17
/*/
//-------------------------------------------------------------------
Static Function TMSA153AVL(oModel)
	Local lRet := .T.	

	If (oModel:GetOperation() == MODEL_OPERATION_UPDATE) .AND. (DL8->DL8_ORIDMD <> "1")
		oModel:SetErrorMessage('TMSA153A',,,,,STR0029,'', nil, nil) 
		lRet := .F.      
    Endif 
    
Return lRet


