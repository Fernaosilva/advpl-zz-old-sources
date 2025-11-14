#INCLUDE "JURA159.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "PARMTYPE.CH"
#INCLUDE "FWMVCDEF.CH"

//-------------------------------------------------------------------
/*/ { Protheus.doc } JURA159
Cadastro de Participantes

@author David Gonçalves Fernandes
@since 28/04/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURA159()
Local oBrowse
Private cCadastro

oBrowse := FWmBrowse():New()
oBrowse:SetDescription( STR0007 )
oBrowse:SetAlias( "RD0" )
oBrowse:SetLocate()
JurSetLeg( oBrowse, "RD0" )
JurSetBSize( oBrowse )
oBrowse:Activate()

Return NIL

//-------------------------------------------------------------------
/*/ { Protheus.doc } MenuDef
Menu Funcional

@Return aRotina - Estrutura
[n, 1] Nome a aparecer no cabecalho
[[n, 2] Nome da Rotina associada
[n, 3] Reservado
[n, 4] Tipo de Transação a ser efetuada:
1 - Pesquisa e Posiciona em um Banco de Dados
2 - Simplesmente Mostra os Campos
3 - Inclui registros no Bancos de Dados
4 - Altera o registro corrente
5 - Remove o registro corrente do Banco de Dados
6 - Alteração sem inclusão de registros
7 - Cópia
8 - Imprimir
[n, 5] Nivel de acesso
[n, 6] Habilita Menu Funcional

@author David Gonçalves Fernandes
@since 28/04/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function MenuDef()
Local aRotina := {}

aAdd( aRotina, { STR0001, "PesqBrw"        , 0, 1, 0, .T. } ) // "Pesquisar"
aAdd( aRotina, { STR0002, "VIEWDEF.JURA159", 0, 2, 0, NIL } ) // "Visualizar"
aAdd( aRotina, { STR0003, "VIEWDEF.JURA159", 0, 3, 0, NIL } ) // "Incluir"
aAdd( aRotina, { STR0004, "VIEWDEF.JURA159", 0, 4, 0, NIL } ) // "Alterar"
aAdd( aRotina, { STR0005, "VIEWDEF.JURA159", 0, 5, 0, NIL } ) // "Excluir"
aAdd( aRotina, { STR0006, "VIEWDEF.JURA159", 0, 8, 0, NIL } ) // "Imprimir"

Return aRotina


//-------------------------------------------------------------------
/*/ { Protheus.doc } ModelDef
Modelo de dados de Participante

@author David Gonçalves Fernandes
@since 28/04/09
@version 1.0

@obs RD0MASTER - Dados do Participante

/*/
//-------------------------------------------------------------------
Static Function Modeldef()
Local oStructRD0  := NIL
Local oStructNUR  := NIL
Local oStructNUS  := NIL
Local oStructNTX  := NIL
Local oStructNSS  := NIL
Local oStructNVM  := NIL
Local oModel      := NIL
Local aColsNssOld := Nil

oStructRD0 := FWFormStruct( 1, "RD0" )
oStructNUR := FWFormStruct( 1, "NUR" )
oStructNUS := FWFormStruct( 1, "NUS" )
oStructNTX := FWFormStruct( 1, "NTX" )
oStructNSS := FWFormStruct( 1, "NSS" )
oStructNVM := FWFormStruct( 1, "NVM" )

//-----------------------------------------
//Monta o modelo do formulário
//-----------------------------------------
oModel := MPFormModel():New( "JURA159", /*Pre-Validacao*/, { |oModel| Jur159TOk(oModel) } /*Pos-Validacao*/,  {|oModel| JURA159CMT(oModel)}/*Commit*/, /*Cancel*/ )
oModel:SetDescription( STR0008 ) // "Modelo de Dados do Participantes"


oModel:AddFields( "RD0MASTER",             /*cOwner*/, oStructRD0, /*Pre-Validacao*/, /*Pos-Validacao*/ )
oModel:AddFields( "NURDETAIL", "RD0MASTER" /*cOwner*/, oStructNUR )

oModel:AddGrid( "NUSDETAIL", "NURDETAIL" /*cOwner*/, oStructNUS, /*bLinePre*/, {|oGrid| JHistValid(oGrid)}/*bLinePost*/, /*bPre*/, /*bPost*/, { |oGrid| LoadNusNvm(oGrid,"NUS_AMINI",oModel, @aColsNssOld) } )
oModel:AddGrid( "NTXDETAIL", "RD0MASTER" /*cOwner*/, oStructNTX, /*bLinePre*/, { |oGrid| Jur159VAus(oGrid) } /*bLinePost*/, /*bPre*/, /*bPost*/ )
oModel:AddGrid( "NSSDETAIL", "RD0MASTER" /*cOwner*/, oStructNSS, /*bLinePre*/, { |oGrid| Jur159VRat(oGrid) } /*bLinePost*/, /*bPre*/, /*bPost*/ )
oModel:AddGrid( "NVMDETAIL", "RD0MASTER" /*cOwner*/, oStructNVM, /*bLinePre*/, { |oGrid| Jur159VHCC(oGrid) .And. Jur159LOk(oGrid, "NVM" ) } /*bLinePost*/, /*bPre*/, /*bPost*/, { |oGrid| LoadNusNvm(oGrid,"NVM_AMINI", oModel, @aColsNssOld) } )
	
oModel:GetModel( "RD0MASTER" ):SetDescription( STR0009 ) //Cadastro do Participante"
oModel:GetModel( "NURDETAIL" ):SetDescription( STR0010 ) //"Dados do Parcicipante"
oModel:GetModel( "NUSDETAIL" ):SetDescription( STR0011 ) //"Histórico do Participante"
oModel:GetModel( "NTXDETAIL" ):SetDescription( STR0012 ) //"Ausências"
oModel:GetModel( "NSSDETAIL" ):SetDescription( STR0013 ) //"Rateio entre Grupos"
oModel:GetModel( "NVMDETAIL" ):SetDescription( STR0014 ) //"Histórico do Rateio entre Grupos"

oModel:GetModel( "NUSDETAIL" ):SetUniqueLine( { "NUS_AMINI" } )
oModel:GetModel( "NSSDETAIL" ):SetUniqueLine( { "NSS_CC" } )
oModel:GetModel( "NVMDETAIL" ):SetUniqueLine( { "NVM_CC", "NVM_AMINI" } )

oModel:GetModel( "NUSDETAIL" ):SetDelAllLine( .T. )

// Se nao usa historico, nao permite incluir linhas no historico do participante
If ! SuperGetMV( 'MV_JURHS1',, .F. )
	//oModel:GetModel( "NUSDETAIL" ):nMaxLine := 1
	//oModel:GetModel( "NUSDETAIL" ):SetNoInsertLine()
Endif	

oModel:GetModel( "NTXDETAIL" ):SetDelAllLine( .T. )
oModel:GetModel( "NSSDETAIL" ):SetDelAllLine( .T. )
oModel:GetModel( "NVMDETAIL" ):SetDelAllLine( .T. )

oModel:SetRelation( "NURDETAIL", { { "NUR_FILIAL", "xFilial( 'NUR' )" } , { "NUR_CPART", "RD0_CODIGO" } } , NUR->( IndexKey( 1 ) ) )
oModel:SetRelation( "NUSDETAIL", { { "NUS_FILIAL", "xFilial( 'NUS' )" } , { "NUS_CPART", "RD0_CODIGO" } } , NUS->( IndexKey( 1 ) ) )
oModel:SetRelation( "NTXDETAIL", { { "NTX_FILIAL", "xFilial( 'NTX' )" } , { "NTX_CPART", "RD0_CODIGO" } } , "NTX_FILIAL+NTX_CPART" )
oModel:SetRelation( "NSSDETAIL", { { "NSS_FILIAL", "xFilial( 'NSS' )" } , { "NSS_CPART", "RD0_CODIGO" } } , "NSS_FILIAL+NSS_CPART" )
oModel:SetRelation( "NVMDETAIL", { { "NVM_FILIAL", "xFilial( 'NVM' )" } , { "NVM_CPART", "RD0_CODIGO" } } , "NVM_FILIAL+NVM_CPART" )

//oModel:SetOptional( "NURDETAIL", .T.)
oModel:SetOptional( 'NUSDETAIL', .T.)
oModel:SetOptional( 'NTXDETAIL', .T.)
oModel:SetOptional( 'NSSDETAIL', .T.)
oModel:SetOptional( 'NVMDETAIL', .T.)

JurSetRules( oModel, 'RD0MASTER',, 'RD0' )
JurSetRules( oModel, 'NURDETAIL',, 'NUR' )
JurSetRules( oModel, 'NUSDETAIL',, 'NUS' )
JurSetRules( oModel, 'NTXDETAIL',, 'NTX' )
JurSetRules( oModel, 'NSSDETAIL',, 'NSS' )
JurSetRules( oModel, 'NVMDETAIL',, 'NVM' )

oModel:SetActivate( { |oModel| JA159NUR( oModel ) } )

Return oModel


//-------------------------------------------------------------------
/*/ { Protheus.doc } ViewDef
View de dados de Tabela de Honorarios

@author David Gonçalves Fernandes                

@since 28/04/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ViewDef()

Local oView
Local oModel := FWLoadModel( "JURA159" )

Local oStructRD0
Local oStructNUR
Local oStructNUS
Local oStructNTX
Local oStructNSS
Local oStructNVM

//--------------------------------------------------------------
//Montagem da interface via dicionario de dados
//--------------------------------------------------------------

oStructRD0 := FWFormStruct( 2, "RD0" )
oStructNUR := FWFormStruct( 2, "NUR" )
oStructNUS := FWFormStruct( 2, "NUS" )
oStructNTX := FWFormStruct( 2, "NTX" )
oStructNSS := FWFormStruct( 2, "NSS" )
oStructNVM := FWFormStruct( 2, "NVM" )

//Remove os campos do filho que já estão no pai
oStructNUR:RemoveField( "NUR_CPART" )
oStructNUS:RemoveField( "NUS_CPART" )
oStructNTX:RemoveField( "NTX_CPART" )
oStructNSS:RemoveField( "NSS_CPART" )
//oStructNSS:RemoveField( "NSS_COD"   )
oStructNVM:RemoveField( "NVM_CPART" )
oStructNVM:RemoveField( "NVM_COD"   )

//Remove campos não usados para o jurídico
oStructRD0:RemoveField( "RD0_BITMAP" )

//--------------------------------------------------------------
//Montagem do View normal se Container
//--------------------------------------------------------------
JurSetAgrp( 'RD0',, oStructRD0 )
JurSetAgrp( 'NUR',, oStructNUR )

oView := FWFormView():New()
oView:SetModel( oModel )

oView:AddField( "JURA159_RDO", oStructRD0, "RD0MASTER" )
oView:AddField( "JURA159_NUR", oStructNUR, "NURDETAIL" )

oView:AddGrid( "JURA159_NUS", oStructNUS, "NUSDETAIL" )
oView:AddGrid( "JURA159_NTX", oStructNTX, "NTXDETAIL" )
oView:AddGrid( "JURA159_NSS", oStructNSS, "NSSDETAIL" )
oView:AddGrid( "JURA159_NVM", oStructNVM, "NVMDETAIL" )

oView:CreateFolder("FOLDER_01")
oView:AddSheet("FOLDER_01", "ABA_01_01", STR0015   ) //"Participante"
oView:AddSheet("FOLDER_01", "ABA_01_02", STR0016   ) //"Histórico"
oView:AddSheet("FOLDER_01", "ABA_01_03", STR0012   ) //"Ausências"
oView:AddSheet("FOLDER_01", "ABA_01_04", STR0013   ) //"Rateio Entre Grupos"
//oView:AddSheet("FOLDER_01", "ABA_01_05", STR0014   ) //"Histórico do Rateio Entre Grupos"

oView:createHorizontalBox("BOX_01_F01_A01",50,,,"FOLDER_01","ABA_01_01")
oView:createHorizontalBox("BOX_02_F01_A01",50,,,"FOLDER_01","ABA_01_01")

oView:createHorizontalBox("BOX_01_F01_A02",100,,,"FOLDER_01","ABA_01_02")
oView:createHorizontalBox("BOX_01_F01_A03",100,,,"FOLDER_01","ABA_01_03")
oView:createHorizontalBox("BOX_01_F01_A04",50,,,"FOLDER_01","ABA_01_04")
oView:createHorizontalBox("BOX_02_F01_A04",50,,,"FOLDER_01","ABA_01_04")
//oView:createHorizontalBox("BOX_01_F01_A05",100,,,"FOLDER_01","ABA_01_05")

oView:SetOwnerView( "RD0MASTER", "BOX_01_F01_A01" )
oView:SetOwnerView( "NURDETAIL", "BOX_02_F01_A01" )

oView:SetOwnerView( "NUSDETAIL", "BOX_01_F01_A02" )
oView:SetOwnerView( "NTXDETAIL", "BOX_01_F01_A03" )
oView:SetOwnerView( "NSSDETAIL", "BOX_01_F01_A04" )
oView:SetOwnerView( "NVMDETAIL", "BOX_02_F01_A04" )

oView:EnableTitleView( "NVMDETAIL" )

Return oView

//-------------------------------------------------------------------
/*/ { Protheus.doc } JURA159CMT
Rotina utilizada para commitar os dados do model

@author Felipe Bonvicini Conti
@since 28/04/10
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JURA159CMT(oModel)
Local lRet	:= .T.
Local aArea := GetArea()
Local cSigla := oModel:GetValue("RD0MASTER","RD0_SIGLA")
Local nOpc	 := oModel:GetOperation()
Local oModelNVM	:= oModel:GetModel( "NVMDETAIL" )
	
	IF !oModel:GetOperation() == OP_EXCLUIR
	  lRet := JURA159HST(oModel)
	EndIF

	If lRet
		lRet := JURPerHist( oModelNVM, .T.,  {"NVM_CC"} )
	EndIf

	If lRet
		FWFormCommit(oModel)
		If nOpc == 3 .and. nModulo == 76 .And. FwFldGet("RD0_TPJUR") == "1" .And. !Empty(Alltrim(FwFldGet("RD0_SIGLA")))
			lRet := JurSetRest('RD0',cSigla)
		EndIf
	EndIf
	
	//Fila de sincronização
	If lRet .And. FindFunction("J170GRAVA")
		J170GRAVA(oModel, xFilial('RD0') + oModel:GetValue("RD0MASTER","RD0_CODIGO"))
	EndIf
	
	RestArea(aArea)

return lRet

//-------------------------------------------------------------------
/*/ { Protheus.doc } JURA159HST
Rotina para atualizar o hitórico do participante

@author David Gonçalves Fernandes
@since 28/04/09
@version 1.0

@obs 	"RD0MASTER" - Cadastro de participantes do Protheus
"NUR2NIVEL" - Cadastro dos Dados do esc. juríco do participante
"NURDETAIL" - Cadastro do histórico do participante (dados do esc. jurídico)
/*/
//-------------------------------------------------------------------
Static Function JURA159HST(oModel)
Local lRet				:= .T.
Local nI					:= 0
Local nY					:= 0
Local oModelNSS	:= oModel:GetModel( "NSSDETAIL" )
Local oModelNVM	:= oModel:GetModel( "NVMDETAIL" )
Local nQtdNVM		:= oModelNVM:GetQtdLine()
Local nQtdAll		:= oModelNSS:GetQtdLine()
Local nQtd				:= nQtdAll
Local nSucesso		:= 0
Local nLineOld		:= oModelNSS:nLine
Local cAnoMes		:= ""
Local aNVMAtu		:= {} //Linhas do histórico com periodo atual
Local aNVMEx			:= {} //Linhas do histórico com periodo atual
Local nNVMAtu		:= 0 //Linhas do histórico com periodo atual
Local nNVMDel		:= 0 

If oModelNVM:GetQtdLine() == 1 .And. Empty(oModelNVM:GetValue("NVM_CC", 1))
	cAnoMes := '190001'
EndIf


	lRet := JurHist(oModel, "NURDETAIL", "NUSDETAIL", ;
									{"NUR_CESCR", "RD0_CC", "NUR_CCAT", "NUR_SOCIO", "NUR_HRDIAD", "NUR_HRDIAB", "NUR_ORDHIE"}, ;
									{"NUS_CESCR", "NUS_CC", "NUS_CCAT", "NUS_SOCIO", "NUS_HRDIAD", "NUS_HRDIAB", "NUS_ORDHIE"} )
  
	If !JMdlNewLine(oModelNSS)

		For nI := 1 to nQtdALL
			oModelNSS:GoLine(nI)
			If !oModelNSS:IsDeleted()
				If JURHIST(oModel, "NSSDETAIL", "NVMDETAIL", ;
					         {"NSS_CC","NSS_PERC", "NSS_COD"}, ;
									 {"NVM_CC","NVM_PERC", "NVM_COD"}, ;
									 cAnoMes, ;
									 "NSS_CC", ;
									 "NVM_CC")
					nSucesso += 1
				EndIF
			ElseIf oModelNSS:IsDeleted()
		    For nY :=  1 to nQtdNVM
					If oModelNVM:GetValue( "NVM_CC", nY )  == oModelNSS:GetValue("NSS_CC") .And. EMPTY(oModelNVM:GetValue( "NVM_AMFIM", nY ))
		    		oModelNVM:GoLine(nY)
		    	 	oModelNVM:DeleteLine()
		    	EndIf
				Next nY
				nQtd -= 1
			Else
				nQtd -= 1
			EndIF
		Next

    For nY :=  1 to nQtdNVM
			If EMPTY(oModelNVM:GetValue( "NVM_AMFIM", nY ))
				aAdd(aNVMAtu, oModelNVM:GetValue( "NVM_CC", nY ))
				nNVMAtu += 1
    	EndIf
		Next nY
		
		If nNVMAtu > nQtdAll
			For nI := 1 to nQtdAll
				oModelNSS:GoLine(nI)
				If !oModelNSS:IsDeleted()
					For nY := 1 to Len(aNVMAtu)
						If oModelNSS:GetValue("NSS_CC", nI ) == aNVMAtu[nY]
							ADel(aNVMAtu, nY)
							nNVMDel += 1					
						EndIf
					Next nY
				EndIf
			Next nI
			
			ASize(aNVMAtu, nNVMAtu-nNVMDel)
					
			For nY := 1 to nQtdNVM
				oModelNVM:GoLine(nY)
				For nI := 1 to Len(aNVMAtu)
					If EMPTY(oModelNVM:GetValue( "NVM_AMFIM", nY ))
						If oModelNVM:GetValue( "NVM_CC", nY ) == aNVMAtu[nI]
			    		oModelNVM:GoLine(nY)
			    	 	oModelNVM:DeleteLine()
		    	 	EndIf
		    	EndIf
				Next nI
			Next nY
		EndIf
	
		lRet := nSucesso == nQtd
	  oModelNSS:GoLine(nLineOld)

	EndIf
                                               
Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} LoadNusNvm
Faz a carga dos dados da grid do NUS ou NVM e ordena decrescente pelo ano-mês

@author Claudio Donizete de Souza
@since 20/10/2009
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function LoadNUSNVM( oGrid, cCampo, oModel, aColsNssOld )
Local nOperacao := oGrid:GetModel():GetOperation()
Local aStruct   := oGrid:oFormModelStruct:GetFields()
Local nAt       := 0
Local aRet      := {}

If nOperacao <> OP_INCLUIR // <- requer o INCLUDE do "FWMVCDEF.CH"
	
	aRet := FormLoadGrid( oGrid ) 
	
	// Ordena decrescente pelo Ano/Mes
	If ( nAt := aScan( aStruct, { |e| e[MODEL_FIELD_IDFIELD] == cCampo } ) ) > 0
		aSort( aRet,,, { |aX,aY| aX[2][nAt] > aY[2][nAt] } )
	EndIf
	
	If oModel <> Nil
		aColsNssOld := aClone(oModel:GetModel( "NSSDETAIL" ):aCols) // Faz uma copia do model do NSS
	Endif	
	
EndIf

Return aRet

//-------------------------------------------------------------------
/*/{Protheus.doc} Jur159VRat
Valida o total do rateio entre grupos

@author Claudio Donizete de Souza
@since 20/10/2009
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function Jur159VRat( oGrid, lTudOk )
Local lRet      := .T.
Local nTotal    := 0
Local nLines    := oGrid:GetQtdLine()
Local nLinDel   := 0
Local nFirstLin := 0
Local nX

Default lTudOk  := .F.

// Verifica o total de linhas deletadas, para validar o total do rateio somente se tiver ao menos uma linha nao deletada
For nX := 1 To nLines
	If oGrid:IsDeleted(nX)
		nLinDel ++
	Else
		If Empty(nFirstLin)
			nFirstLin := nX	// Localiza a primeira linha nao deletada
		Endif	
	Endif
Next

// Soma total do Rateio, apenas se houver linhas validas digitadas
If Round(nLinDel,0) != Round(nLines,0) .And. ;
	( !Empty(oGrid:GetValue("NSS_CC",nFirstLin)) .Or. !Empty(oGrid:GetValue("NSS_PERC",nFirstLin)) )
	For nX := 1 To nLines
		If !oGrid:IsDeleted(nX)
			nTotal += oGrid:GetValue( "NSS_PERC", nX )
		Endif	
	Next	
	
	If lTudOk
		If Round(nTotal,2) <> 100
			lRet := .F.
			JurMsgErro( STR0022 ) //"Total do Rateio deve ser igual a 100%"
		Endif
	Endif
Endif	

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} Jur159VHCC
Valida o total do rateio do historico do rateio entre grupos

@author Claudio Donizete de Souza
@since 22/10/2009
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function Jur159VHCC( oGrid, lTudOk )
Local lRet      := .T.
Local nTotal    := 0
Local nLines    := oGrid:GetQtdLine()
Local nX
Local nLinDel   := 0
Local nFirstLin := 0
Local nPosAmIni := GdFieldPos("NVM_AMINI",oGrid:aHeader)
Local nPosAmFim := GdFieldPos("NVM_AMFIM",oGrid:aHeader)
Local nPosPerc  := GdFieldPos("NVM_PERC" ,oGrid:aHeader)
Local aColsOrd
Local cAnoMes, cAnoMesFim

Default lTudOk  := .F.

// Ordena os dados em uma copia, para nao prejudicar a referencia do aCols
aColsOrd := aClone(oGrid:aCols)
aSort( aColsOrd,,, { |aX,aY| aX[nPosAmIni] > aY[nPosAmIni] } )

// Verifica o total de linhas deletadas, para validar o total do rateio somente se tiver ao menos uma linha nao deletada
For nX := 1 To nLines
	If GdDeleted( nX, oGrid:aHeader, aColsOrd )
		nLinDel ++
	Else
		If Empty(nFirstLin)
			nFirstLin := nX	// Localiza a primeira linha nao deletada
		Endif	
	Endif
Next

// Soma total do Rateio, apenas se houver linhas validas digitadas
If Round(nLinDel,0) != Round(nLines,0) .And.;
	(!Empty(oGrid:GetValue( "NVM_CC",nFirstLin)) .Or. !Empty(oGrid:GetValue("NVM_PERC",nFirstLin)))
	For nX := 1 To nLines
		
		//cAnoMes := oGrid:GetValue( "NVM_AMINI", nX)
		cAnoMes    := aColsOrd[nX,nPosAmIni]
		cAnoMesFim := aColsOrd[nX,nPosAmFim]
		// Soma os percentuais do mesmo ano/mes
		nTotal := 0
		While nX <= nLines .And. cAnoMes == aColsOrd[nX,nPosAmIni] .And. cAnoMesFim == aColsOrd[nX,nPosAmFim]
			If !GdDeleted( nX, oGrid:aHeader, aColsOrd )
				nTotal += aColsOrd[nX,nPosPerc] // oGrid:GetValue( "NVM_PERC", nX )
			Endif	
			nX++
		End
		nX-- // O For..Next jah soma 1 no retorno
		If lTudOk
		/*	If Round(nTotal,2) > 100 
				lRet := .F.
				JurMsgErro( STR0023 + ;
										Transform(cAnoMes,PesqPict("NVM", "NVM_AMINI")) + ;
										Transform(cAnoMesFim,PesqPict("NVM", "NVM_AMFIM")) + ;
										STR0024 ) //"Total do Rateio do Histórico entre Grupos, do ano/mes "###", não pode ser maior que 100%"
				Exit
			Endif
		Else*/
			If nTotal > 0 .And. Round(nTotal,2) <> 100
				lRet := .F.
				JurMsgErro( STR0023 + Transform(cAnoMes,PesqPict("NVM", "NVM_AMINI")) + STR0025 ) //"Total do Rateio do Histórico entre Grupos, do ano/mes "###",  deve ser igual a 100%"
				Exit
			Endif
		Endif
	Next	
Endif	

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} Jur159TOk
Valida o total do rateio entre grupos ao confirmar o participante

@author Claudio Donizete de Souza
@since 20/10/2009
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function Jur159TOk(oModel)
Local oGridNSS	:= oModel:GetModel( "NSSDETAIL" )
Local oGridNUS	:= oModel:GetModel( "NUSDETAIL" )
Local oGridNVM	:= oModel:GetModel( "NVMDETAIL" )
Local lRet		:= .T.

 	lRet := JURPerHist( oGridNUS, .T. ) //CH8119 Valida lacunas de período no histórico de honorários
 	
 	If lRet
 		lRet := JURPerHist( oGridNVM, .T.,  {"NVM_CC"} )//CH8119 Valida lacunas de período no histórico de rateio de grupos
	EndIf
 	
 	If lRet
 		lRet := Jur159VRat( oGridNSS, .T. )
	EndIf
	
	If lRet 
		lRet := Jur159VHCC(oModel:GetModel( "NVMDETAIL" ), .T.)
	Endif	

	If lRet
		If FwFldGet("RD0_TPJUR") == "1" .And. Empty(Alltrim(FwFldGet("RD0_SIGLA")))
			lRet := .F.
			JurMsgErro(STR0033) //Preencha a Sigla do Participante
		EndIf
	EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JQRYNUR
Monta a query de participantes relacionando com complemento do cadastro de participantes em ordem de hierarquia

@Return cQuery	 	Query montada

@author Claudio Donizete de Souza
@since 20/10/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JQRYNUR
	Local cQuery   := ""  
	
	cQuery := "	SELECT RD0.RD0_CODIGO, RD0.RD0_NOME, NUR.NUR_ORDHIE, NUR.NUR_CCAT, RD0.R_E_C_N_O_ RD0RECNO"
	cQuery += "   FROM "+RetSqlName("RD0")+" RD0 "
	cQuery += "  JOIN " +RetSqlName("NUR")+" NUR "
	cQuery += "        ON NUR.NUR_FILIAL = '" + xFilial("NUR") + "'"
	cQuery += "		   AND NUR.NUR_CPART = RD0.RD0_CODIGO "
	cQuery += "		   AND NUR.D_E_L_E_T_ = ' ' 
	cQuery += " WHERE RD0.RD0_FILIAL = '" + xFilial( "RD0" ) + "'" 
	cQuery += "       AND RD0.D_E_L_E_T_ = ' ' "
//	cQuery += "	  ORDER BY NUR.NUR_ORDHIE "  // não pode ter order by na query pois ao utilizar a pesquisa ele incluirá "order by rd0_cod"

Return cQuery

//-------------------------------------------------------------------
/*/{Protheus.doc} JURF3NURHIE
Monta a consulta padrão participantes por ordem hierarquica
Uso Geral.
	
@Return lRet	 	.T./.F. As informações são válidas ou não       
@sample
Consulta padrão específica NURHIE

@author Claudio Donizete de Souza
@since 20/10/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURF3NURHIE(cTipo)
	Local lRet     := .F.
	Local aArea    := GetArea()
	Local cQuery   := JQRYNUR()
	Local aPesq    := {"RD0_CODIGO", "RD0_NOME"}
	
	cQuery := ChangeQuery(cQuery, .F.)
	
	uRetorno := ''

	If JurF3Qry( cQuery, 'JURRD0', 'RD0RECNO', @uRetorno, , aPesq )
//		RD0->( dbGoto( uRetorno ) )
		lRet := .T.
	EndIf
	
	RestArea( aArea )  

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA159VLDCP
Validação da data inicial no cadastro ausências do participante

@Return lRet	 	.T./.F. As informações são válidas ou não       

@author David Gonçalves Fernandes
@since 10/12/20096
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA159VLDCP(cCampo)
Local lRet := .F.

	if cCampo == 'NTX_DATAI' .OR. cCampo == 'NTX_DATAF'
		lRet := Vazio(FwFldGet("NTX_DATAF")).Or.If(FwFldGet("NTX_DATAF") >= FwFldGet("NTX_DATAI"),.T.,(JurMsgErro(STR0031),.F.)) // "Data final deve ser maior que data inicial"
	EndIf
	
Return lRet
//-------------------------------------------------------------------
/*/{Protheus.doc} Jur159LOk
Validação da data final no cadastro de histórico do participante e histórico
do rateio entre grupos

@Return lRet	 	.T./.F. As informações são válidas ou não       

@author Claudio Donizete de Souza
@since 26/10/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function Jur159LOk(oGrid, cAlias)
Local lRet := .T.
Local lUsaHist   := SuperGetMV( 'MV_JURHS1',, .F. ) // Habilitar a gravação dos históricos
Local lHstMesAnt := SuperGetMV( 'MV_JURHS2',, .T. ) // Considerar a alteração dos cadatros ajustando o históricos no mês anterior
Local nLines 	  := oGrid:GetQtdLine()
Local nX, nY
Local aColsOrd
Local nPosAmIni := GdFieldPos(cAlias+"_AMINI",oGrid:aHeader)
Local nPosAmFim := GdFieldPos(cAlias+"_AMFIM",oGrid:aHeader)
Local cAnoMes
Local nLinAtu 	 := oGrid:GetLine()
Local nPosPerc 
Local nAscan, nColDel

	// Ordena os dados em uma copia, para nao prejudicar a referencia do aCols
	aColsOrd := aClone(oGrid:aCols)
	aSort( aColsOrd,,, { |aX,aY| aX[nPosAmIni] > aY[nPosAmIni] } )
	
    If lRet .And. cAlias <> "NVM"
	  lRet := !Empty(FwFldGet('NUR_CPART'))
	  If !lRet  
	    JurMsgErro(STR0032) // "Não é possível efetuar a alteração, pois não existe registro nos dados complementares"
	  EndIf      
	EndIf

	If lRet .And. cAlias <> "NVM" .And. Empty(oGrid:GetValue(cAlias+"_AMFIM"))
		nColDel := Len(oGrid:aHeader)+1
		If (nAscan := Ascan(oGrid:aCols, { |x| Empty(x[nPosAmFim]) .and. !x[nColDel] } )) > 0 .And. nAscan <> nLinAtu
			JurMsgErro(STR0028) // "Não é possível existir duas linhas com Ano-mês final em branco"
			lRet := .F.
		Endif
	Endif	

	If lRet
		For nX := 1 To nLines
			If cAlias <> "NVM"
				If (nX + 1) <= nLines
					If !GdDeleted( nX  , oGrid:aHeader, aColsOrd ) .And.;
						!GdDeleted( nX+1, oGrid:aHeader, aColsOrd )
						If aColsOrd[nX,nPosAmIni] <= aColsOrd[nX+1,nPosAmIni] .Or.;
							aColsOrd[nX,nPosAmIni] <= aColsOrd[nX+1,nPosAmFim]
							lRet := .F.	
							JurMsgErro(STR0029) // "Não é possível ter históricos considerando o mesmo Ano-mês"
						Endif
					Endif
				Endif	
			Else
				nPosPerc  := GdFieldPos("NVM_PERC",oGrid:aHeader)
				For nY := nX To nLines
					// Soma os percentuais do mesmo ano/mes
					nTotal := 0
					cAnoMes := aColsOrd[nY,nPosAmIni]
					While nY <= nLines .And. cAnoMes == aColsOrd[nY,nPosAmIni] // oGrid:GetValue( "NVM_AMINI", nX)
						If !GdDeleted( nY, oGrid:aHeader, aColsOrd )
							nTotal += aColsOrd[nY,nPosPerc] 
						Endif	
						nY++
					End
					If nY <= nLines
						If !GdDeleted( nX, oGrid:aHeader, aColsOrd ) .And.;
							!GdDeleted( nY, oGrid:aHeader, aColsOrd )
							If aColsOrd[nX,nPosAmIni] <= aColsOrd[nY,nPosAmIni] .Or.;
								aColsOrd[nX,nPosAmIni] <= aColsOrd[nY,nPosAmFim]
								lRet := .F.	
								JurMsgErro(STR0029) // "Não é possível ter históricos considerando o mesmo Ano-mês"
							Endif
						Endif
					Endif	
					nX := nY
					nY-- // O For..Next jah soma 1 no retorno
				Next
			Endif
		Next
	Endif	  

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} Jur159VAus
Valida a inclusão de linhas na ausência do participante

@Return lRet	 	.T./.F. As informações são válidas ou não   

@author David Gonçalves Fernandes
@since 07/12/2009
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function Jur159VAus( oGrid, lTudOk )
	Local lRet := .T.
	Local nPosDtIni := GdFieldPos("NTX_DATAI",oGrid:aHeader)
	Local nPosDtFim := GdFieldPos("NTX_DATAF",oGrid:aHeader)
	Local aColsOrd := nil
	Local aDelCols := nil
	Local nposSobre  := 0
	Local nOperation := oGrid:GetModel():GetOperation()
	Local nI
	Local oStructNTX := oGrid:GetModel():GetModel( "NTXDETAIL" )
	
	Default lTudOk := .F.

	if nOperation == 3 .OR. nOperation == 4 //Inclusão (3) ou Alteração (4)
		//Não permitir períodos sobrepostos
		aColsOrd := aClone(oStructNTX:aCols)

		//Elimina registros vazios		
		aDelCols := {}
		aEval( aColsOrd, {|x,i| iif( Empty( x[nPosDtIni] ) .OR. Empty( x[nPosDtFim] ), aAdd(aDelCols, i), )} )
		
		For nI := len(aDelCols) To 1 step -1
			aDel( aColsOrd, aDelCols[nI] )
		Next
		
		aSize( aColsOrd, len(aColsOrd) - len(aDelCols) )

		//Elimina elemento atual do array
		aDel(aColsOrd, oStructNTX:getLine())
		aSize(aColsOrd, len(aColsOrd)-1)

		// Ordena os dados em uma copia, para nao prejudicar a referencia do aCols
		aSort( aColsOrd,,, { |aX,aY| aX[nPosDtIni] > aY[nPosDtIni] } )

		nPosSobre := 0			

		if !Empty(oStructNTX:GetValue("NTX_DATAI")) .AND. ;
		   !Empty(oStructNTX:GetValue("NTX_DATAF")) .AND. ;
		   !oStructNTX:IsDeleted()
		   
			nPosSobre := aScan(aColsOrd, {|x| oStructNTX:GetValue("NTX_DATAI") <= x[ nPosDtFim ] .AND. ;
																				oStructNTX:GetValue("NTX_DATAF") >=	x[ nPosDtIni ] } )

		endif

		if nposSobre > 0
			lRet := .F.
			JurMsgErro( STR0030  )//"Períodos sobrepostos no cadastro de ausências"   
   	EndIf

  EndIf
 
Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA159NUR
Inicializa os campos da NUR na alteracao
@author Ernani Forastieri
@since 23/12/10
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JA159NUR( oModel )
Local aArea      := GetArea() 
Local aAreaNUR   := NUR->( GetArea() )
Local aCampos    := {}
Local nI         := 0  
Local nOperation := oModel:GetOperation()
Local oModelNUR  
Local xInit      := ""

If nOperation == MODEL_OPERATION_UPDATE
	oModelNUR := oModel:GetModel( 'NURDETAIL')
	
	NUR->( dbSetOrder( 1 ) )
	If !NUR->( dbSeek( xFilial( 'NUR' ) + oModel:GetValue( 'RD0MASTER', 'RD0_CODIGO' ) ) )
		aCampos := oModelNUR:GetStruct():GetFields()
	
		For nI :=  1 to Len( aCampos )
			If aCampos[nI][MODEL_FIELD_INIT] <> NIL
				xInit := oModelNUR:InitValue( aCampos[nI][MODEL_FIELD_IDFIELD] )
				If !Empty( xInit )
					oModelNUR:LoadValue( aCampos[nI][MODEL_FIELD_IDFIELD], xInit )
				EndIf
			EndIf
		Next
	EndIf
EndIf

RestArea( aAreaNUR )
RestArea( aArea )

Return NIL


//-------------------------------------------------------------------
/*/{Protheus.doc} JUR159Desc
Exibe a descrição dos campos se não estiver em inclusão
@author Andréia Lima
@since 23/07/15
@version 1.0
/*/
//-------------------------------------------------------------------
Function JUR159Desc(cCod)
Local cRet   := cCod
Local oModel := FWModelActive()
	
	If (oModel <> Nil ) .And. (oModel:GetOperation() == 3)
	
	  If oModel:LActivate .And. Empty(oModel:GetValue('RD0MASTER','RD0_CC')) .And. Empty(oModel:GetValue('RD0MASTER','RD0_USER')) .And. ;
	  	 Empty(oModel:GetValue('RD0MASTER','RD0_CODMEN')) .And. Empty(oModel:GetValue('RD0MASTER','RD0_IDENT'))  		  
			cRet := ''
      EndIf

	EndIf	

Return cRet
