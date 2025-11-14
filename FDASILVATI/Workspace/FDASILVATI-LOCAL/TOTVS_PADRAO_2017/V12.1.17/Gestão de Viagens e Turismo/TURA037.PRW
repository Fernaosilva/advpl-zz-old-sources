#INCLUDE "PROTHEUS.CH"
#INCLUDE 'FWMVCDEF.CH'
#INCLUDE "TURA037.CH"


Static aTreeCont  := {}
Static oTreeCont  := Nil
Static cRevisao   := 0
Static cAcordoCod := 0
Static lRevisao   := .F.

/*/{Protheus.doc} TURA037
Cadastro de acordos de metas com fornecedores
@author Elton Teodoro Alves
@since 27/08/2015
@version 1.0
/*/
Function TURA037()
	
	Local oBrowse := Nil
	
	oBrowse := FwMBrowse():New()
	oBrowse:SetAlias( "G6D" )
	oBrowse:SetMenudef( 'TURA037' )
	oBrowse:SetDescription( OEmToAnsi( STR0001 ) ) //'Acordo de Metas'
	
	oBrowse:AddLegend('G6D_MSBLQL == "1"',"RED"	,STR0023) //'Acordo Bloqueado'
	oBrowse:AddLegend('G6D_MSBLQL <> "1"',"GREEN"	,STR0024) //'Acordo Ativo'
	
	oBrowse:Activate()
	
Return

/*/{Protheus.doc} Menudef
Função de definiçãod o menu da rotina
@author Elton Teodoro Alves
@since 27/08/2015
@version 1.0
@return Array, Array com menu da rotina
/*/
Static Function Menudef()
	
	Local aRotina := {}
	
	AAdd( aRotina, { STR0003 , 'PESQBRW'           , 0 , OP_PESQUISAR  , 0, .T. } ) // Pesquisar
	AAdd( aRotina, { STR0004 , 'VIEWDEF.TURA037'   , 0 , OP_VISUALIZAR , 0, .T. } ) // Visualizar
	AAdd( aRotina, { STR0005 , 'VIEWDEF.TURA037'   , 0 , OP_INCLUIR    , 0, .T. } ) // Incluir
	AAdd( aRotina, { STR0006 , 'TA037ALT'          , 0 , OP_ALTERAR    , 0, .T. } ) // Alterar
	AAdd( aRotina, { STR0007 , 'TA037DEL'          , 0 , OP_EXCLUIR    , 0, .T. } ) // Excluir
	
	
Return aRotina

/*/{Protheus.doc} ModelDef
Função com o objeto do model de dados
@author elton.alves
@since 27/08/2015
@version 1.0
@return Objeto, Model de dados
/*/
Static Function ModelDef()
	
	Local oModel    := Nil
	Local oStrG6D   := Nil
	Local oStrG6E   := Nil
	Local oStrG6F   := Nil
	Local aRelation := {}
	Local lCopia	:= .F.
	
	//Cria o modelo
	oModel := MPFormModel():New( 'TURA037', , , { | oModel | Commit( oModel,aTreeCont,lCopia ) } )
	oModel:SetDescription( STR0002 ) //'Cabecalho do acordo
	
	// Field do Cabeçalho do cadastro
	oStrG6D := FWFormStruct( 1, 'G6D' )
	oModel:AddFields( 'G6D_FIELDS', , oStrG6D, , { | oModG6D | G6DTOk( oModG6D ) }, { | oModG6D, lCopy | LoadG6D( oModG6D, lCopy, @lCopia ) } )
	
	//Grid Acordos de Metas x Faixas
	oStrG6E := FWFormStruct( 1, 'G6E' )
	
	oModel:AddGrid( "G6E_ITENS", "G6D_FIELDS", oStrG6E, , { | oModG6E, nLinha | G6ELOk( oModG6E, nLinha ) },  , { | oModG6E, nLinha | G6ETOk( oModG6E, nLinha ) } )
	oModel:GetModel( "G6E_ITENS" ):SetUniqueLine( { 'G6E_FAIXA' } )
	
	aAdd( aRelation, { "G6E_FILIAL" , "xFilial( 'G6D' )" } )
	aAdd( aRelation, { "G6E_CODACO" , "G6D_CODACO"       } )
	aAdd( aRelation, { "G6E_CODREV" , "G6D_CODREV"       } )
	
	oModel:SetRelation( "G6E_ITENS", aRelation, G6E->( IndexKey( 1 ) ) )
	
	aRelation := {}
	
	//Grid Acordos de Metas x Fornecedores do Grupo
	oStrG6F := FWFormStruct( 1, 'G6F' )
	
	oModel:AddGrid( "G6F_ITENS", "G6D_FIELDS", oStrG6F , , { | oModG6F, nLinha | G6FLOk( oModG6F, nLinha ) } )
	
	aAdd( aRelation, { "G6F_FILIAL" , "xFilial( 'G6F' )" } )
	aAdd( aRelation, { "G6F_CODACO" , "G6D_CODACO"       } )
	aAdd( aRelation, { "G6F_CODREV" , "G6D_CODREV"       } )
	
	oModel:SetRelation( "G6F_ITENS", aRelation, G6F->( IndexKey( 1 ) ) )
	
	aRelation := {}
	
	oModel:GetModel('G6F_ITENS'):SetUniqueLine( { 'G6F_CODFOR', 'G6F_LOJA' } )
	oModel:GetModel('G6F_ITENS'):SetOptional( .T. )
	
	oModel:SetActivate( { | oModel | InitRegApl ( oModel, @aTreeCont, lCopia ) } )
	
		
Return oModel

/*/{Protheus.doc} ViewDef
Função com o objeto da view do programa
@author Elton Teodoro Alves
@since 27/08/2015
@version 1.0
@return Objeto, View do programa
/*/
Static Function ViewDef()
	
	Local oView   := Nil
	Local oModel  := Nil
	Local oStrG6D := Nil
	Local oStrG6E := Nil
	Local oStrG6F := Nil
	
	// Definição da View
	oView  := FWFormView():New()
	oModel := FwLoadModel( 'TURA037' )
	oView:SetModel( oModel )
	
	//Cabecalho
	oStrG6D := FWFormStruct( 2, 'G6D' )
	
	oView:AddField( 'VIEW_G6D', oStrG6D, 'G6D_FIELDS' )
	
	oView:CreateHorizontalBox( 'CABEC', 50 )
	oView:SetOwnerView( 'VIEW_G6D', 'CABEC' )
	
	//Pastas Inferiores
	oView:CreateHorizontalBox( 'ITENS', 50 )
	
	oView:CreateFolder( 'PASTAS', 'ITENS' )
	
	// Pasta Faixas
	oView:AddSheet( 'PASTAS', 'PASTA1', STR0009 )  //'Faixas'
	oView:CreateHorizontalBox( 'ID_PASTA1', 100, , , 'PASTAS', 'PASTA1' )
	
	oStrG6E := FWFormStruct( 2, 'G6E' )
	
	oView:AddGrid( "G6E_ITENS", oStrG6E, "G6E_ITENS" )
	oView:AddIncrementField( "G6E_ITENS", "G6E_FAIXA" )
	
	oView:SetOwnerView("G6E_ITENS"	,"ID_PASTA1")
	
	// Pasta Fornecedores do Grupo
	oView:AddSheet('PASTAS','PASTA2',STR0008)  //'Fornecedores do Grupo'
	oView:CreateHorizontalBox('ID_PASTA2',100,,,'PASTAS', 'PASTA2' )
	
	oStrG6F := FWFormStruct( 2, 'G6F' )
	
	oView:AddGrid( "G6F_ITENS", oStrG6F, "G6F_ITENS" )
	
	oView:SetOwnerView("G6F_ITENS"	,"ID_PASTA2")
	
	// Pasta regras de aplicações
	oView:AddSheet('PASTAS','PASTA3',STR0010)  //'Regras de Aplicacao'
	oView:CreateHorizontalBox('ID_PASTA3',100,,,'PASTAS', 'PASTA3' )
	
	
	oView:AddOtherObject("TREE_G4X", {|oPanel| Tur20RegApl(oPanel,@aTreeCont,@oTreeCont,'G6D_FIELDS')})
	
	oView:SetOwnerView( "TREE_G4X", "ID_PASTA3" )
	
Return oView

/*/{Protheus.doc} LoadG6D
Load de dados do model G6D_FIELDS
@author elton.alves
@since 27/08/2015
@version 1.0
@param oModG6D, Objeto, Model G6D_FIELDS
@param lCopy, Lógico, Indica se se trata de uma operação de cópia
@return Array, Conteúdo a carregado no model
/*/
Static Function LoadG6D( oModG6D, lCopy, lCopia )
	
	Local aRet     := FormLoadField( oModG6D )
	Local oStruG6D := Nil
	Local cCodAco  := ''
	Local cCodRev  := ''
	Local aArea    := GetArea()
	
	If lCopy
		lCopia := .T.
		oStruG6D := oModG6D:GetStruct()
		cCodAco  := G6D->G6D_CODACO
		
		DbSelectArea( 'G6D' )
		DbSetOrder( 2 ) // G6D_FILIAL+G6D_CODACO+G6D_MSBLQL+G6D_CODREV
		
		DbSeek(xFilial( 'G6D' ) + cCodAco + '2' )
		
		cCodRev  := Soma1( G6D->G6D_CODREV )
		
		aFill( aRet[ 1 ], cCodAco, aScan( oStruG6D:aFields, { | X | X[ MODEL_FIELD_IDFIELD ] == 'G6D_CODACO' } ), 1 )
		
		aFill( aRet[ 1 ], cCodRev, aScan( oStruG6D:aFields, { | X | X[ MODEL_FIELD_IDFIELD ] == 'G6D_CODREV' } ), 1 )
		
		aFill( aRet[ 1 ],  Date(), aScan( oStruG6D:aFields, { | X | X[ MODEL_FIELD_IDFIELD ] == 'G6D_DTALT'  } ), 1 )
		
		aFill( aRet[ 1 ],     '2', aScan( oStruG6D:aFields, { | X | X[ MODEL_FIELD_IDFIELD ] == 'G6D_MSBLQL' } ), 1 )
		
	EndIf
	
	RestArea( aArea )
	
Return aRet

/*/{Protheus.doc} G6DTOk
Verifica se no model G6D_FIELDS o campo G6D_PERIOD está preenchido quando o campo G6D_BASEAP tiver valor "4" = Crescimento.
@author elton.alves
@since 31/08/2015
@version 1.0
@param oModG6D, Objeto, Model G6E_ITENS
@return Lógico, Indica se o model está validado
/*/
Static Function G6DTOk( oModG6D )
	
	Local lRet := ( oModG6D:GetValue( 'G6D_BASEAP' ) == '4'  .And.  ! Empty( oModG6D:GetValue( 'G6D_PERIOD' ) ) ) .Or.;
		( oModG6D:GetValue( 'G6D_BASEAP' ) # '4'  .And.  Empty( oModG6D:GetValue( 'G6D_PERIOD' ) ) )
	
	If ! lRet
		
		Help( ,, 'Help' ,, STR0021,1,0) // Obrigatório informar Período Base de Apuração.
	
	Else

		If oModG6D:GetValue( 'G6D_BASEAP' ) $ "2/4"
			lRet := ( oModG6D:GetValue( 'G6D_TPVLR' ) == "2" )  
		
			If !lRet
		
				Help( ,, 'Help' ,, STR0027,1,0) // Obrigatório informar Tipo de Valor Fixo quando Base de Apuração for Transação ou Crescimento.
		
			Endif
		
		Endif
			
	EndIf

	
Return lRet

/*/{Protheus.doc} G6ELOk
Validação das linhas do model G6E_ITENS, executa as seguintes validações:
1 - Se a faixa De é meno que a faixa Até.
@author elton.alves
@since 27/08/2015
@version 1.0
@param oModG6E, Objeto, Model G6E_ITENS
@param nLinha, Numerico, Linha posicionada do model G6E_ITENS
@return Lógico, Indica resultado das validação
/*/
Static Function G6ELOk( oModG6E, nLinha )
	
	Local lRet   := .T.
	Local nDe    := oModG6E:GetValue( "G6E_DE" )
	Local nAte   := oModG6E:GetValue( "G6E_ATE" )
	
	If ! nDe < nAte
		
		lRet   := .F.
		
		Help( ,, 'Help' ,, STR0015,1,0) // A faixa "De" deve ser menor que a faixa "Até".
		
	End If
	
Return lRet

/*/{Protheus.doc} G6ETOk
Verifica se os valores da lista de faixas estão deacordo.
@author elton.alves
@since 31/08/2015
@version 1.0
@param oModG6E, Objeto, Model G6E_ITENS
@param nLinha, Numérico,Linha Posicionada no model G6E_ITENS
@return Lógico, Indica se o model está validado
/*/
Static Function G6ETOk( oModG6E, nLinha )
	
	Local lRet  := .T.
	Local lPrim := .T.
	Local nx    := 0
	Local nAte  := 0
	Local nPerc := 0
	
	For nX := 1 To oModG6E:Length()
		
		oModG6E:Goline( nX )
		
		If ! oModG6E:IsDeleted( nX )
			
			If lPrim
				
				If oModG6E:GetValue( "G6E_DE", nX ) # 0
					
					lRet := .F.
					
					Help( ,, 'Help' ,, STR0017,1,0) // A primeira faixa deve começar com valor De 0,00.
					
					Exit
					
				EndIf
				
				lPrim := .F.
				nAte  := oModG6E:GetValue( "G6E_ATE", nX )
				
			Else
				
				If nAte + 0.01 # oModG6E:GetValue( "G6E_DE", nX )
					
					lRet := .F.
					
					Help( ,, 'Help' ,, STR0018,1,0,,,,,,{'Faixa '+Str(nX)+' deveria iniciar com '+Str(nAte + 0.01)}) // Desencaixe de valores na faixa
					
					Exit
					
				EndIf
				
				nAte  := oModG6E:GetValue( "G6E_ATE", nX )
				
			EndIf
			
		EndIf
		
	Next nX
	
	If FWFLDGET("G6D_TPVLR") == '1'
		For nX := 1 to oModG6E:Length()
			oModG6E:GoLine(nX)
			If !oModG6E:IsDeleted()
				nPerc += oModG6E:GetValue("G6E_VALOR")	
			EndIf    
		Next nX
	Endif

	If nPerc > 100
		Help(,,'Help',,STR0026,1,0) //"Somatório de Percentual supera 100%."
		Return(.F.)
	Endif
	
Return lRet

/*/{Protheus.doc} G6FLOk
Validação das linhas do model G6F_ITENS, executa as seguintes validações:
1 - Verifica se o fornecedor/loja informado não é o mesmo definido no cabeçalho
@author elton.alves
@since 27/08/2015
@version 1.0
@param oModG6F, Objeto, Model G6F_ITENS
@param nLinha, Numerico, Linha posicionada do model G6F_ITENS
@return Lógico, Indica resultado das validação
/*/
Static Function G6FLOk( oModG6F, nLinha )
	
	Local lRet    := .T.
	Local oModel  := FwModelActive()
	Local oModG6d := oModel:GetModel( 'G6D_FIELDS' )
	
	If oModG6F:GetValue( 'G6F_CODFOR' ) == oModG6d:GetValue( 'G6D_CODFOR' ) .And.;
			oModG6F:GetValue( 'G6F_LOJA' ) == oModG6d:GetValue( 'G6D_LOJA' )
		
		lRet := .F.
		
		Help( ,, 'Help' ,, STR0012,1,0) // Fornecedor já definido no cabeçalho.
		
	End If
	
	If oModG6d:GetValue( 'G6D_BASEAP' ) <> '3'
		lRet := .F.
		Help( ,, 'Help' ,, STR0025,1,0) // Fornecedor já definido no cabeçalho.
	Endif
	
Return lRet

/*/{Protheus.doc} TA037FornVld
Verifica se o Fornecedor/Loja é valido, verificando:
1 - Se o Fornecedor/Loja não consta no Grid de Fornecedores do Grupo
2 - Verifica se já existe Acordo de Metas definido para o Fornecedor/Loja
@author Elton Teodoro Alves
@since 27/08/2015
@version 1.0
@return Lógico, Retorna se o fornecedor/loja é válido
/*/
Function TA037FornVld()
	
	Local lRet    := .T.
	Local oModel  := FwModelActive()
	Local oModG6D := oModel:GetModel( 'G6D_FIELDS' )
	Local oModG6F := oModel:GetModel( 'G6F_ITENS' )
	Local aArea   := GetArea()
	Local nX      := 0
	
	DbSelectArea( 'G6D' )
	DbSetOrder( 3 )
	
	For nX := 1 To oModG6F:Length( .T. )
		
		If oModG6F:GetValue( 'G6F_CODFOR' ) == oModG6d:GetValue( 'G6D_CODFOR' ) .And.;
				oModG6F:GetValue( 'G6F_LOJA' ) == oModG6d:GetValue( 'G6D_LOJA' )
			
			lRet := .F.
			
			Help( ,, 'Help' ,, STR0013,1,0) // Fornecedor já definido no Grupo de Fornecedores.
			
			Exit
			
		End If
		
	Next nX
			
	RestArea( aArea )
	
Return lRet

/*/{Protheus.doc} TA037VldFx
Verifica se a faixa informada no campo G6D_FAIXA está no grid G6E_ITENS
@author Elton Teodoro Alves
@since 27/08/2015
@version 1.0
@return Lógico, Retorna se a faixa é válida
/*/
Function TA037VldFx()
	
	Local lRet       := .T.
	Local oModel     := FWModelActive()
	Local aSaveLines := FWSaveRows( oModel )
	Local oModG6D    := oModel:GetModel( "G6D_FIELDS" )
	Local oModG6E    := oModel:GetModel( "G6E_ITENS" )
	Local cFaixa     := oModG6D:GetValue( "G6D_FAIXA" )
	
	If ! oModG6E:SeekLine( { { 'G6E_FAIXA', cFaixa } } )
		
		lRet := .F.
		
		Help( ,, 'Help' ,, STR0016,1,0) // Faixa da meta não definida.
		
	EndIf
	
	FWRestRows( aSaveLines )
	
Return lRet

/*/{Protheus.doc} TA03G6EVlrPic
Utilizado na propriedade PICTVAR do campo G6E_VALOR
@author elton.alves
@since 31/08/2015
@version 1.0
/*/
Function TA037PcVar()
	
	Local cRet    := ''
	Local oModel  := FwModelActive()
	Local oModG6D := oModel:GetModel( 'G6D_FIELDS' )
	Local cTpVlr  := oModG6D:GetValue( 'G6D_TPVLR' ) 	// 1=Porcentagem 2=Valor Fixo
	Local cBaseAp := oModG6D:GetValue( 'G6D_BASEAP' ) 	// 1=Volume Vendas 2=Transação 3=Market Share 4=Crescimento
	
	If cTpVlr == '1' .or. cBaseAp == '3'
		
		cRet := '@E 9,999,999,999,999.99 %'
		
	Else
		
		cRet := '@E 9,999,999,999,999.99'
		
	EndIf
	
Return cRet

/*/{Protheus.doc} TA037Alt
Executa a View para alteração de uma revisão, caso a mesma não tenha sido utilizada em apuração ou não esteja bloqueada.
@author elton.alves
@since 31/08/2015
@version 1.0
/*/
Function TA037Alt()

Local cAlias   := GetNextAlias()

If (G6D->G6D_MSBLQL == '1' .OR. G6D->G6D_STATUS=="1") .AND. !Tura37URev()
	Help( ,, 'Help' ,, STR0022,1,0) // Registro Bloqueado, alteração não permitida.
Else
	BeginSql Alias cAlias
		SELECT	G6O_CODAPU FROM %Table:G6O% G6O
			WHERE G6O_FILIAL = %xFilial:G6D% AND
			      G6O_CODACD = %Exp:G6D->G6D_CODACO% AND
			      G6O_CODREV = %Exp:G6D->G6D_CODREV% AND 
			      G6O_TIPOAC = %Exp:G6D->G6D_CLASS% AND 
			      G6O.%notDel%
	EndSql

	If (cAlias)->( !EOF() )
		lRevisao := .T.
	EndIf

	(cAlias)->( dbCloseArea() )
	
	If lRevisao
		FWExecView("Revisão","TURA037",OP_COPIA,,{|| .T.})
	Else
		FWExecView("Alterar","VIEWDEF.TURA037",4,,{|| .T.}) //"Alterar"
	EndIf
EndIf

Return

/*/{Protheus.doc} TA037Del
Executa a View para deleção de uma revisão, caso não tenha sido utilizada emapuração
@author elton.alves
@since 31/08/2015
@version 1.0
@Param cAlias, Caracter, Tabela posicionada
@Param nRecno, Numerico, Recno Posicionado
@Param nOpc, Numerico, Opção selecionada
/*/
Function TA037Del( cAlias, nRecno, nOpc )

Local lUtilzado := .F.	
Local cAlias    := GetNextAlias()

If (G6D->G6D_MSBLQL == '1' .OR. G6D->G6D_STATUS=="1") .AND. !Tura37URev()
	Help( ,, 'Help' ,, STR0022,1,0) // Registro Bloqueado, alteração não permitida.
Else
	BeginSql Alias cAlias
		SELECT	G6O_CODAPU FROM %Table:G6O% G6O
			WHERE G6O_FILIAL = %xFilial:G6D% AND
			      G6O_CODACD = %Exp:G6D->G6D_CODACO% AND
			      G6O_CODREV = %Exp:G6D->G6D_CODREV% AND 
			      G6O_TIPOAC = %Exp:G6D->G6D_CLASS% AND 
			      G6O.%notDel%
	EndSql

	If (cAlias)->( !EOF() )
		lUtilzado := .T.
		Help( ,, 'Help' ,, STR0020,1,0) // Revisão utilizada em Apuração de Metas, não permitido escluir e/ou alterar, cadastre um nova revisão.
	End If

	(cAlias)->( dbCloseArea() )

	If !lUtilzado
		FWExecView( "Excluir", "TURA037", OP_EXCLUIR )
	EndIf
EndIf
	
Return


/*/{Protheus.doc} InitRegApl
Carrega o componente DbTree com os dados de regras de aplicaçadmin

ão
@author Elton Teodoro Alves
@since 27/08/2015
@version 1.0
/*/
Static Function InitRegApl ( oModel, aTreeCont,lCopia )
	
	If lCopia
		cAcordoCod	:= G6D->G6D_CODACO
		cRevisao	:= G6D->G6D_CODREV
	Else
		cAcordoCod	:= oModel:GetModel("G6D_FIELDS"):GetValue("G6D_CODACO")//G6D->G6D_CODACO
		cRevisao	:= oModel:GetModel("G6D_FIELDS"):GetValue("G6D_CODREV")//G6D->G6D_CODREV
	EndIF
	//Carrega o conteudo do TREE
	Tur20LoadTree( oModel, "G6D_FIELDS", @aTreeCont, 'G6D_CODACO', '3', 'G6D_CODREV', cAcordoCod, cRevisao )
	
Return

/*/{Protheus.doc} Commit
Executa o Commit do Model
@author elton.alves
@since 01/09/2015
@version 1.0
@param oModel, Objeto, Objeto do model que será commitado
@return Lógico, Indica se o commit ocorreu com sucesso
/*/

Static Function Commit(oModel,aTreeCont,lCopia)
	Local lRet      := .F.
	Local cRevisao  := oModel:GetModel("G6D_FIELDS"):GetValue("G6D_CODREV")
	Local aCampos   := {}
	Local aConteudo := {}
	Local nCampos   := 0
	Local aCposG6E  := {}
	Local aContG6E  := {}
	Local aCposG6F  := {}
	Local aContG6F  := {}
	Local aCposG4X  := {}
	Local aContG4X  := {}
	Local nCpos     := 0
	
	//Replica as tabelas em caso de alteracao, para gerar nova revisao
	If oModel:GetOperation() == MODEL_OPERATION_UPDATE
		//Replica estrutura da tabela
		aCampos := G6D->(dbStruct())
		For nCampos := 1 To Len(aCampos)
			AAdd(aConteudo,{aCampos[nCampos,1],G6D->&(aCampos[nCampos,1])})
		Next nCampos
		
		aCposG6E := G6E->(dbStruct())
		dbSelectArea("G6E")
		G6E->(dbSetOrder(1))
		G6E->(dbSeek(xFilial("G6E")+G6D->G6D_CODACO+G6D->G6D_CODREV ))
		While G6E->(!Eof()) .And. G6E->(G6E_FILIAL+G6E_CODACO+G6E_CODREV) == xFilial("G6E")+G6D->G6D_CODACO+G6D->G6D_CODREV
			AAdd(aContG6E,Array(Len(aCposG6E)))
			For nCpos := 1 To Len(aCposG6E)
				aContG6E[Len(aContG6E)][nCpos] := G6E->&(aCposG6E[nCpos,1])
			Next nCpos
			G6E->(dbSkip())
		EndDo
		
		aCposG6F := G6F->(dbStruct())
		dbSelectArea("G6F")
		G6F->(dbSetOrder(1))
		G6F->(dbSeek(xFilial("G6F")+G6D->G6D_CODACO+G6D->G6D_CODREV ))
		While G6F->(!Eof()) .And. G6F->(G6F_FILIAL+G6F_CODACO+G6F_CODREV) == xFilial("G6F")+G6D->G6D_CODACO+G6D->G6D_CODREV
			AAdd(aContG6F,Array(Len(aCposG6F)))
			For nCpos := 1 To Len(aCposG6F)
				aContG6F[Len(aContG6F)][nCpos] := G6F->&(aCposG6F[nCpos,1])
			Next nCpos
			G6F->(dbSkip())
		EndDo
		
		aCposG4X := G4X->(dbStruct())
		dbSelectArea("G4X")
		G4X->(dbSetOrder(1))
		G4X->(dbSeek(xFilial("G4X")+"3"+G6D->G6D_CODACO ))
		While G4X->(!Eof()) .And. G4X->(G4X_FILIAL+G4X_CODACO) == xFilial("G4X")+G6D->G6D_CODACO
			If G4X->G4X_CODREV <> G6D->G6D_CODREV
				G4X->(dbSkip())
				Loop
			EndIf
			
			AAdd(aContG4X,Array(Len(aCposG4X)))
			For nCpos := 1 To Len(aCposG4X)
				aContG4X[Len(aContG4X)][nCpos] := G4X->&(aCposG4X[nCpos,1])
			Next nCpos
			G4X->(dbSkip())
		EndDo
		
		//Incrementa a revisao
		IF lRevisao
			oModel:GetModel("G6D_FIELDS"):LoadValue("G6D_CODREV",Soma1(cRevisao))
		Endif
		oModel:GetModel("G6D_FIELDS"):LoadValue("G6D_DTALT",dDataBase)
		cRevisao:=oModel:GetModel("G6D_FIELDS"):GetValue("G6D_CODREV")

	EndIf
	
	lRet := FwFormCommit( oModel,,,,{ || Tur37Commt(oModel, aTreeCont, lCopia, cRevisao, aConteudo, aCposG6E, aContG6E, aCposG6F, aContG6F)} )
	
Return(lRet)

Function TA037ClrFo()
	
	Local nx
	Local oModel  := FwModelActive()
	Local oModG6d := oModel:GetModel( 'G6D_FIELDS' )
	Local oModG6F := oModel:GetModel( 'G6F_ITENS' )
	
	If oModG6d:GetValue( 'G6D_BASEAP' ) <> '3'
	
		For nx := 1 to oModG6F:Length()
			oModG6F:GoLine(nx)
			oModG6F:DeleteLine()
		Next
		
	End If
Return 


//------------------------------------------------------------------------------
/*/{Protheus.doc} Tura37URev
	
Verifica se possui uma revisão mais recente
 
@since		09/12/2015
@version	P12
/*/
//------------------------------------------------------------------------------
Function Tura37URev()
Local aArea	    := G6D->(GetArea())
Local lRecent		:= .T.
Local cAcordo		:= G6D->G6D_CODACO
Local cRevisao	:= G6D->G6D_CODREV

dbSelectArea("G6D")
G6D->(dbSetOrder(1))
If G6D->(dbSeek(xFilial("G6D")+cAcordo+Soma1(cRevisao) ))
	lRecent := .F.
EndIf

RestArea(aArea)
	
Return	lRecent

//------------------------------------------------------------------------------
/*/{Protheus.doc} Tur37Vlr
Validação do campo G6D_TPVLR
/*/
//------------------------------------------------------------------------------
Function Tur37Vlr()
Local lRet := .T.

If FwFldGet("G6D_BASEAP") $ "2/4"  
	lRet := FwFldGet("G6D_TPVLR") == "2"
Endif

If !lRet

	Help( ,, 'Help' ,, STR0027,1,0) // Obrigatório informar Tipo de Valor Fixo quando Base de Apuração for Transação ou Crescimento.

Endif

Return lRet

//-----------------------------------------------------------------------------------------------
/*/{Protheus.doc} Tur37Commt
Gravação de dados do Commit

@author paulo.barbosa
@since 12/09/2017
@version 1.0
/*/
//------------------------------------------------------------------------------------------------
Function Tur37Commt(oModel, aTreeCont, lCopia, cRevisao, aConteudo, aCposG6E, aContG6E, aCposG6F, aContG6F)
Local lRet       := .T.
Local nCampos    := 0
Local nCpos      := 0
Local nItens     := 0

If lCopia .and. lRevisao		
	dbSelectArea("G6D")
	G6D->(RecLock("G6D",.F.))
	G6D->G6D_MSBLQL := "1" //Bloqueia o registro
	G6D->G6D_STATUS := "1" //Status BLOQUEADO
	G6D->(MsUnlock())	
EndIF

If lRet .And. oModel:GetOperation() == MODEL_OPERATION_UPDATE .and. lRevisao
	dbSelectArea("G6D")
	G6D->(RecLock("G6D",lRevisao))
	For nCampos := 1 To Len(aConteudo)
		G6D->&(aConteudo[nCampos,1]) := aConteudo[nCampos,2]
	Next nCampos
	If lRevisao
		G6D->G6D_MSBLQL := "1" //Bloqueia o registro
		G6D->G6D_STATUS    := "1" //Status BLOQUEADO
	Endif
	G6D->(MsUnlock())
	
	dbSelectArea("G6E")
	For nItens := 1 To Len(aContG6E)
		G6E->(RecLock("G6E",lRevisao))
		For nCpos := 1 To Len(aCposG6E)
			G6E->&(aCposG6E[nCpos,1]) := aContG6E[nItens,nCpos]
		Next nCpos
		G6E->(MsUnlock())
	Next nItens
	
	dbSelectArea("G6F")
	For nItens := 1 To Len(aContG6F)
		G6F->(RecLock("G6F",lRevisao))
		For nCpos := 1 To Len(aCposG6F)
			G6F->&(aCposG6F[nCpos,1]) := aContG6F[nItens,nCpos]
		Next nCpos
		G6F->(MsUnlock())
	Next nItens

EndIf

//Grava as regras de aplicacao
If lRet .And. Len(aTreeCont) > 0 .And. oModel:GetOperation() <> MODEL_OPERATION_VIEW
	Tur20GrvReg(oModel,aTreeCont,"G6D_FIELDS","G6D_CODACO","3","G6D_CODREV",cAcordoCod,cRevisao)
	aTreeCont := {}
EndIf

Return lRet