#include 'protheus.ch'
#include 'parmtype.ch'
#INCLUDE "fwMvcDef.ch"
#INCLUDE "OGA700.ch"

/** {Protheus.doc} OGA700 ..
Rotina para cadastro de novos Negócios

@param:     Nil
@author:    Equipe Agroindustria
@since:     27/03/2017
@Uso:       SIGAAGR - Originação de Grãos
*/

function OGA700()
	Local oMBrowse  := Nil
	Local oTableAtt := BrwViewAdd()

	//-- Proteção de Código
    If ! TableInDic('N79') .OR. ! TableInDic('N7A')  .OR. ! TableInDic('N7B') .OR. ! TableInDic('N7C')
        MsgNextRel() //-- É necessário a atualização do sistema para a expedição mais recente
        Return()
    Endif

	oMBrowse := FWMBrowse():New()
	oMBrowse:SetAlias( "N79" )
	oMBrowse:SetDescription( "Negociações" ) //"Negociações"
	oMBrowse:SetMenuDef( "OGA700" )
	oMBrowse:AddLegend( "N79_STATUS=='1'"  , "RED"         , X3CboxDesc( "N79_STATUS", "1" )   ) //"Pendente"
	oMBrowse:AddLegend( "N79_STATUS=='5'"  , "BR_CINZA"    , X3CboxDesc( "N79_STATUS", "5" )   ) //"Pedido em aprovação"
	oMBrowse:AddLegend( "N79_STATUS=='2'"  , "ORANGE"      , X3CboxDesc( "N79_STATUS", "2" )   ) //"Trabalhando"
	oMBrowse:AddLegend( "N79_STATUS=='3'"  , "GREEN"       , X3CboxDesc( "N79_STATUS", "3" )   ) //"Finalizado"
	oMBrowse:AddLegend( "N79_STATUS=='4'"  , "BR_CANCEL"   , X3CboxDesc( "N79_STATUS", "4" )   ) //"Cancelado"
	//oMBrowse:SetAttach( .T. ) //visualizações
	//oMBrowse:SetViewsDefault( oTableAtt:aViews )
	oMBrowse:DisableDetails()
	oMBrowse:Activate()

return()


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

	aAdd( aRotina, { "Pesquisar"  , "PesqBrw"         	, 0, 1, 0, .t. } ) //"Pesquisar"
	aAdd( aRotina, { "Visualizar" , "OGA700VISU"  	    , 0, 2, 0, .f. } ) //"Visualizar"
	aAdd( aRotina, { "Incluir"    , "OGA700INSR"     	, 0, 3, 0, .t. } ) //"Incluir"
	aAdd( aRotina, { "Alterar"    , "OGA700UPDT"  	    , 0, 4, 0, .f. } ) //"Alterar"
	aAdd( aRotina, { "Aprovar"    , "OGA700APVA"  	    , 0, 4, 0, .f. } ) //"Aprovar"
	aAdd( aRotina, { "Reprovar"   , "OGA700REPR"  	    , 0, 4, 0, .f. } ) //"Reprovar"
	aAdd( aRotina, { "Cancelar"   , "OGA700CANC"  	    , 0, 4, 0, .f. } ) //"Cancelar"
	aAdd( aRotina, { "Fixar"      , "OGA700FIXA()"   , 0, 4, 0, .f. } ) //"Fixar"
	aAdd( aRotina, { "Regerar Contrato", "OGX700GRCT()" , 0, 4, 0, .f. })//"Regerar Contrato"
	aAdd( aRotina, { "Histórico"  , "OGA700HIST", 0, 7, 0, .f. } ) //"Histórico"

Return( aRotina )


/*{Protheus.doc} OGA700VISU
Visualização de Negócio
@author jean.schulze
@since 11/10/2017
@version undefined
@type function
*/
Function OGA700VISU()
	FWExecView('', 'VIEWDEF.OGA700', MODEL_OPERATION_VIEW, , {|| .T. }) //executado para refazer a view - reload da estrutura de campos
return(.t.)

/*{Protheus.doc} OGA700INSR
Executa a operação de Insert
@author jean.schulze
@since 11/10/2017
@version undefined
@type function
*/
Function OGA700INSR()
	FWExecView('', 'VIEWDEF.OGA700', MODEL_OPERATION_INSERT, , {|| .T. })  //executado para refazer a view - reload da estrutura de campos
return(.t.)

/*{Protheus.doc} OGA700UPDT
Executa a operação de Alteração
@author jean.schulze
@since 11/10/2017
@version undefined
@type function
*/
Function OGA700UPDT()
	FWExecView('', 'VIEWDEF.OGA700', MODEL_OPERATION_UPDATE, , {|| .T. })  //executado para refazer a view - reload da estrutura de campos
return(.t.)

/** {Protheus.doc} OGA700CMPT
Função que Completa o Negócio.
@param  :   nIL
Retorno :  .t. ou .f. Indicando que o produto está ok.
@author :   Agroindústria
@since  :   02/10/2016
@Uso    :   SIGAAGR - Originação de Grãos
*/
function OGA700CMPT()
	FWExecView('', 'VIEWDEF.OGA700', MODEL_OPERATION_UPDATE, , {|| .T. })  //executado para refazer a view - reload da estrutura de campos
return(.t.)

/*{Protheus.doc} OGA700HIST
Listagem de Histórico de Negociação.
@author jean.schulze
@since 31/10/2017
@version undefined
@type function
*/
Function OGA700HIST()
	Local cArea   := GetArea()
	Local cChaveI := "N79->("+Alltrim(AGRSEEKDIC("SIX","N791",1,"CHAVE"))+")"
	Local cChaveA := &(cChaveI)+Space(Len(NK9->NK9_CHAVE)-Len(&cChaveI))
	
	dbSelectArea('NK9') // trata para somente mostrar os itens que possuem histórico
	NK9->(DbSetOrder(2))
	If NK9->(DbSeek(FwXfilial("NK9")+"N79"+&(cChaveI)))
		NK9->(dbCloseArea())
		AGRHISTTABE('N79', cChaveA)
	else
		Help( , , "Ajuda", , "A negociação não possui histórico.", 1, 0 )
		NK9->(dbCloseArea())
	EndIf
	
	Restarea(cArea)
return .t.

/*{Protheus.doc} OGA700FIXA
//Chamada de Fixação
@author jean.schulze
@since 27/09/2017
@version undefined
@type function
*/
function OGA700FIXA(pcCodCaden)
	Local lRet      := ""
	Local oModel    := nil
	Local aArea	    := GetArea()
	Local cDescCtr  := ""
	Local lExistSld := .f.
	
	Private cFilNgcFix  := "" //filial do negócio fixado
	Private cCodNgcFix  := "" //negócio originador da fixação
	Private cCodVrsFix  := "" //versão do negócio para fixação
	Private cCodCadFix  := "" //Cadencia que vai ser manutenida.

	// Validações de fixação a partir do menu Fixar
	If N79->N79_TIPO != '1' // Se o tipo de negócio for diferente de 1 - Novo
		Help( , , "Ajuda", , "A fixação deve ser realizada apenas quando o negócio for do tipo (Novo).", 1, 0 )
		Return .F.
	ElseIf N79->N79_TIPFIX != '2' // Se o tipo de preço for diferente de 2 - À fixar
		Help( , , "Ajuda", , "A fixação deve ser realizada apenas quando o negócio for do tipo preço (À fixar).", 1, 0 )
		Return .F.
	ElseIf Empty(N79->N79_CODCTR)
		Help( , , "Ajuda", , "Para realizar a fixação, o novo negócio deve possuir um contrato vinculado.", 1, 0 )
		Return .F.
	ElseIf !Empty(N79->N79_CODCTR) // Validação se existe contrato, colocada em ifelse para o caso de acrescimo de outras validações.
		dbSelectArea('NJR') // Seleciona o alias para atualizar o que esteja sendo manipulado e alterado na NJR, para fazer o posicione
		If AllTrim(Posicione("NJR",1,FwXFilial("NJR") + N79->N79_CODCTR, "NJR_STATUS")) != 'A'
			Help( , , "Ajuda", , "Para realizar a fixação, o contrato vinculado ao novo negócio deve estar confirmado.", 1, 0 )
			NJR->(dbCloseArea())
			RestArea(aArea)
			Return .F.
		ElseIf !Empty(cNgcCtr := OGX700VNGA(N79->N79_FILIAL, N79->N79_CODCTR, '2')) //verifica se tem algum negócio em execução, trava de fixação
			Help( , , "Ajuda", , "Já existe uma fixação em andamento para o contrato. Negócio: " + cNgcCtr, 1, 0 )
			Return .F.
		EndIf
		NJR->(dbCloseArea())
		RestArea(aArea)
	EndIf
	
	//valida os saldos das cadências
	DbselectArea( "NNY" )
	NNY->(DbGoTop())
	NNY->(dbSetOrder(1))
		
	if valtype(pcCodCaden) <> "U" .and. !empty(pcCodCaden)

		if NNY->(DbSeek(N79->N79_FILIAL+N79->N79_CODCTR+pcCodCaden))
			if  OGX700TNN8(NNY->NNY_FILIAL, NNY->NNY_CODCTR, NNY->NNY_ITEM) <  NNY->NNY_QTDINT
				lExistSld := .t. //atualiza variavel para informa q temos saldo.
			endif
		else
			Help( , , "Ajuda", , "Cadência não encontrada para o contrato.", 1, 0 )
			Return .F.	
		endif
		
	else //valida se temos alguma cadencia disponível de fixação
		
		if NNY->(DbSeek(N79->N79_FILIAL+N79->N79_CODCTR))
			
			while NNY->( !Eof() ) .and. !lExistSld .and. alltrim(NNY->NNY_FILIAL+NNY->NNY_CODCTR) == alltrim(N79->N79_FILIAL+N79->N79_CODCTR)
				if  OGX700TNN8(NNY->NNY_FILIAL, NNY->NNY_CODCTR, NNY->NNY_ITEM) <  NNY->NNY_QTDINT
					lExistSld := .t. //atualiza variavel para informa q temos saldo.
				endif
				NNY->(DbSkip())
			enddo
			
		endif
		
	endif
	
	if !lExistSld
		Help( , , "Ajuda", , "O contrato já está plenamente fixado", 1, 0 )
		return .f. 
	endif	
	
	//apropria os dados para população da fixação
	cFilNgcFix  := N79->N79_FILIAL //filial do negócio fixado
    cCodNgcFix  := N79->N79_CODNGC //negócio originador da fixação
    cCodVrsFix  := N79->N79_VERSAO //versao
    cCodCadFix  := iif(valtype(pcCodCaden) <> "U" .and. !empty(pcCodCaden), pcCodCaden, "")
    
	FWExecView('Fixação de Contrato - ' + AllTrim(Posicione("NJR",1,FwXFilial("NJR") + N79->N79_CODCTR, "NJR_DESCRI")), 'VIEWDEF.OGA700', MODEL_OPERATION_INSERT, , {|| .T. })
	
return(.t.)

/*{Protheus.doc} OGA700CANC
Rotina que trata o cancelamento de fixações
@author jean.schulze
@since 27/10/2017
@version undefined
@type function
*/
Function OGA700CANC()
	Local lRet      := ""
	Local oModel    := nil
	Local aArea	    := GetArea()
	Local lExistSld := .f.

	Private cFilNgcFix  := "" //filial do negócio fixado
	Private cCodNgcFix  := "" //negócio originador da fixação
	Private cCodVrsFix  := "" //versão do negócio para fixação

	// Validações de fixação a partir do menu Fixar
	If N79->N79_STATUS <> '3' // Se o tipo de negócio for diferente de 3 - finalziado
		Help( , , "Ajuda", , "O cancelamento só pode ser realizado para negócios finalizados.", 1, 0 )
		Return .F.
	ElseIf !(N79->N79_TIPO $ '1|2') //Novo Negócio - Fixação
		Help( , , "Ajuda", , "O cancelamento deve ser realizada apenas quando o negócio for do tipo (Novo/Fixação).", 1, 0 )
		Return .F.
	ElseIf Empty(N79->N79_CODCTR)
		Help( , , "Ajuda", , "Para realizar a fixação, o novo negócio deve possuir um contrato vinculado.", 1, 0 )
		Return .F.
	ElseIf !Empty(N79->N79_CODCTR) // Validação se existe contrato, colocada em ifelse para o caso de acrescimo de outras validações.
		dbSelectArea('NJR') // Seleciona o alias para atualizar o que esteja sendo manipulado e alterado na NJR, para fazer o posicione
		If AllTrim(Posicione("NJR",1,FwXFilial("NJR") + N79->N79_CODCTR, "NJR_STATUS")) != 'A'
			Help( , , "Ajuda", , "Para realizar a fixação, o contrato vinculado ao novo negócio deve estar confirmado.", 1, 0 )
			NJR->(dbCloseArea())
			RestArea(aArea)
			Return .F.
		ElseIf !Empty(cNgcCtr := OGX700VNGA(N79->N79_FILIAL, N79->N79_CODCTR, '3')) //verifica se tem algum negócio em execução, trava de fixação
			Help( , , "Ajuda", , "Já existe um cancelamento em andamento para o contrato. Negócio: " + cNgcCtr, 1, 0 )
			Return .F.
		EndIf
		NJR->(dbCloseArea())
		RestArea(aArea)
	Endif
	
	if N79->N79_FIXAC == "1" //preço -  validar NN8
		
		DbselectArea( "N7A" )
		N7A->(DbGoTop())
		N7A->(dbSetOrder(1))
		if N7A->(DbSeek(N79->N79_FILIAL+N79->N79_CODNGC+N79->N79_VERSAO))
			
			while N7A->( !Eof() ) .and. !lExistSld .and. alltrim(N7A->N7A_FILIAL+N7A->N7A_CODNGC+N7A->N7A_VERSAO) == alltrim(N79->N79_FILIAL+N79->N79_CODNGC+N79->N79_VERSAO)
				if  OGX700SLDP(N79->N79_FILIAL, N79->N79_CODNGC, N79->N79_VERSAO, N7A->N7A_CODCAD) > 0
					lExistSld := .t. //atualiza variavel para informa q temos saldo.
				endif
				N7A->(DbSkip())
			enddo
			
		endif							
	elseif N79->N79_FIXAC == "2" //Componente -  validar N7M
		
		DbselectArea( "N7A" )
		N7A->(DbGoTop())
		N7A->(dbSetOrder(1))
		if N7A->(DbSeek(N79->N79_FILIAL+N79->N79_CODNGC+N79->N79_VERSAO))
									
			while N7A->( !Eof() ) .and. !lExistSld .and. alltrim(N7A->N7A_FILIAL+N7A->N7A_CODNGC+N7A->N7A_VERSAO) == alltrim(N79->N79_FILIAL+N79->N79_CODNGC+N79->N79_VERSAO)
				DbselectArea( "N7C" )
				N7C->(DbGoTop())
				N7C->(dbSetOrder(1))
				if N7C->(DbSeek(N79->N79_FILIAL+N79->N79_CODNGC+N79->N79_VERSAO+N7A->N7A_CODCAD))
					
					while N7C->( !Eof() ) .and. !lExistSld .and. alltrim(N7C->N7C_FILIAL+N7C->N7C_CODNGC+N7C->N7C_VERSAO+N7C->N7C_CODCAD) == alltrim(N79->N79_FILIAL+N79->N79_CODNGC+N79->N79_VERSAO+N7A->N7A_CODCAD)
						if N7C->N7C_QTAFIX > 0
							if  OGX700SLDC(N79->N79_FILIAL, N79->N79_CODNGC, N79->N79_VERSAO, N7A->N7A_CODCAD, N7C->N7C_CODCOM) > 0
								lExistSld := .t. //atualiza variavel para informa q temos saldo.
							endif
						endif	
						N7C->(DbSkip())
					enddo
					
				endif	
				
				N7A->(DbSkip())
			enddo
			
		endif
	endif
	
	if !lExistSld
		Help( , , "Ajuda", , "O negócio não possui saldo para cancelar.", 1, 0 )
		Return .F.
	endif
	
	//apropria os dados para população da fixação
	cFilNgcFix  := N79->N79_FILIAL //filial do negócio fixado
    cCodNgcFix  := N79->N79_CODNGC //negócio originador da fixação
    cCodVrsFix  := N79->N79_VERSAO //versao
    cCodCadFix  := "" //reset
    
	FWExecView('', 'VIEWDEF.OGA700', MODEL_OPERATION_INSERT, , {|| .T. })
	
return(.t.)


/*{Protheus.doc} BrwViewAdd
Visões do Browser de Fixações
@author jean.schulze
@since 20/09/2017
@version undefined
@type function
*/
Static Function BrwViewAdd()
	Local oFixTrab		:= Nil // Trabalhando
	Local oFixPen    	:= Nil // Fixações Pendentes
	Local oFixados  	:= Nil // Fixados
	Local oTableAtt 	:= FWTableAtt():New()

	oTableAtt:SetAlias("N79")

	// Fixações Finalizadas
	oFixados := FWDSView():New()
	oFixados:SetName("Novos Negócios") // "Fixados"
	oFixados:SetOrder(1)
	oFixados:SetCollumns({"N79_STATUS, N79_CODNGC","N79_CODPRO"})
	oFixados:SetPublic( .T. )
	oFixados:AddFilter("Novos Negócios", "N79_TIPO == '1' ") // Fixados
	oFixados:SetID("oFixados")

	oTableAtt:AddView(oFixados)

	// Trabalhando
	oFixTrab := FWDSView():New()
	oFixTrab:SetName("Fixações") // Fixações Trabalhando
	oFixTrab:SetOrder(1)
	oFixTrab:SetCollumns({"N79_STATUS, N79_CODCTR","N79_CODNGC"})
	oFixTrab:SetPublic( .T. )
	oFixTrab:AddFilter("Fixações Trabalhando", "N79_TIPO == '2' ") // Fixações Trabalhando
	oFixTrab:SetID("oFixTrab")

	oTableAtt:AddView(oFixTrab)

	// Fixações Pendentes
	oFixPen := FWDSView():New()
	oFixPen:SetName("Desfixações") // "Fixações Pendentes"
	oFixPen:SetOrder(1)
	oFixPen:SetCollumns({"N79_STATUS, N79_CODCTR","N79_CODNGC"})
	oFixPen:SetPublic( .T. )
	oFixPen:AddFilter("Desfixações", "N79_TIPO == '3' ") // Fixações Trabalhando

	oFixPen:SetID("oFixPen")
	oTableAtt:AddView(oFixPen)

Return (oTableAtt)


/** {Protheus.doc} ModelDef
Função que retorna o modelo padrao para a rotina

@param:     Nil
@return:    oModel - Modelo de dados
@author:    Equipe Agroindustria
@since:     01/01/2015
@Uso:       OGA700 - Negociações
*/
Static Function ModelDef()
	Local oStruN79  := FWFormStruct( 1, "N79" )
	Local oStruN7A  := FWFormStruct( 1, "N7A", { |x| !ALLTRIM(x) $ 	'N7A_CODNGC, N7A_VERSAO'} )
	Local oStruN7B  := FWFormStruct( 1, "N7B", { |x| !ALLTRIM(x) $ 	'N7B_CODNGC, N7B_VERSAO , N7B_CODCAD'} )
	Local oStruN7C  := FWFormStruct( 1, "N7C", { |x| !ALLTRIM(x) $ 	'N7C_CODNGC, N7C_VERSAO,  N7C_CODCAD '} )
	Local oModel    := MPFormModel():New( 'OGA700' , , {| oModel | PosModelo( oModel ) }, {| oModel | GrvModelo( oModel ) } )

	oStruN79:SetProperty( "N79_QTDNGC", MODEL_FIELD_OBRIGAT, .F.  ) //remove a obrigatoriedade - forçar a respeitar os tratamentos de negócio
	oStruN7A:SetProperty( "N7A_QTDINT", MODEL_FIELD_OBRIGAT, .F.  ) //remove a obrigatoriedade - forçar a respeitar os tratamentos de negócio

	oStruN79:SetProperty( "N79_QTDNGC", MODEL_FIELD_VALID, {| oField | OGA700VDQT( oField, 'N79_QTDNGC' ) } ) //gatilho de quantidade - qtd
	oStruN79:SetProperty( "N79_TIPFIX", MODEL_FIELD_VALID, {| oField | OGA700VDQT( oField, 'N79_TIPFIX' ) } ) //gatilho de quantidade - opção fixo/fixar
	oStruN79:SetProperty( "N79_FIXAC" , MODEL_FIELD_VALID, {| oField | OGA700VDQT( oField, 'N79_FIXAC' ) } )
	oStruN7A:SetProperty( "N7A_QTDINT", MODEL_FIELD_VALID, {| oField | OGA700VDQT( oField, 'N7A_QTDINT' ) } ) //gatilho de quantidade - opção fixo/fixar

	oStruN7C:AddTrigger( "N7C_VLRCOM", "N7C_VLRUN1", { || .T. }, { | oField | OGX700GVLR( oField, "N7C_VLRUN1" ) } )
	oStruN7C:AddTrigger( "N7C_TXCOTA", "N7C_VLRUN1", { || .T. }, { | oField | OGX700GVLR( oField, "N7C_VLRUN1" ) } )
	oStruN7C:AddTrigger( "N7C_QTAFIX", "N7C_VLTOTC", { || .T. }, { | oField | OGX700GVLR( oField, "N7C_VLTOTC" ) } )

	oStruN7C:AddField("TP" , "Legenda", 'N7C_STSLEG', 'BT' , 1 , 0, , ;
  					   NIL , NIL, NIL, NIL, NIL, .F., .F.) // Adiciona a Estrutura da Grid o Botão de Legenda

	oModel:SetDescription( "Registro de Negócios" ) //"Dados do Negócio"

	oModel:AddFields("N79UNICO", /*cOwner*/, oStruN79, , /*bPost*/, /*bLoad */  )
	oModel:GetModel( "N79UNICO" ):SetDescription( "Dados do Negócio" ) //"Dados do Negócio"

	/***CADENCIAS****/
	oModel:AddGrid( "N7AUNICO", "N79UNICO", oStruN7A,{ | oGrid, nLine, cAction, cIDField, xValue, xCurrentValue | ValChkN7A( oGrid, nLine, cAction, cIDField, xValue, xCurrentValue ) } )
	oModel:GetModel( "N7AUNICO" ):SetDescription( "Cadencias" ) //"Dados das Previsões Financeiras"
	oModel:GetModel( "N7AUNICO" ):SetUniqueLine( { "N7A_CODCAD" } )
	oModel:GetModel( "N7AUNICO" ):SetOptional( .T. )
	oModel:SetRelation( "N7AUNICO", { { "N7A_FILIAL", "xFilial( 'N7A' )" }, { "N7A_CODNGC", "N79_CODNGC" }, { "N7A_VERSAO", "N79_VERSAO" }  }, N7A->( IndexKey( 1 ) ) )

	/***PREVISOES FINACEIRAS****/
	oModel:AddGrid( "N7BUNICO", "N7AUNICO", oStruN7B, , , , /*{ | oGrid | ValPosNN7( oGrid ) }*/ )
	oModel:GetModel( "N7BUNICO" ):SetDescription( "Previsões Financeiras" ) //"Dados das Previsões Financeiras"
	oModel:GetModel( "N7BUNICO" ):SetOptional( .T. )
	oModel:SetRelation( "N7BUNICO", { { "N7B_FILIAL", "xFilial( 'N7B' )" }, { "N7B_CODNGC", "N79_CODNGC" }, { "N7B_VERSAO", "N79_VERSAO" }, { "N7B_CODCAD", "N7A_CODCAD" }  }, N7B->( IndexKey( 1 ) ) )

	/***COMPONENTES****/
	oModel:AddGrid( "N7CUNICO", "N7AUNICO", oStruN7C,{ | oGrid, nLine, cAction, cIDField, xValue, xCurrentValue | ValChkN7C( oGrid, nLine, cAction, cIDField, xValue, xCurrentValue ) } , , , /*{ | oGrid | ValPosNN7( oGrid ) }*/, {|oGrid| LoadN7C(oGrid)} )
	oModel:GetModel( "N7CUNICO" ):SetDescription( "Componentes" ) //"Dados das Previsões Financeiras"
	oModel:GetModel( "N7CUNICO" ):SetOptional( .T. )
	oModel:SetRelation( "N7CUNICO", { { "N7C_FILIAL", "xFilial( 'N7C' )" }, { "N7C_CODNGC", "N79_CODNGC" }, { "N7C_VERSAO", "N79_VERSAO" }, { "N7C_CODCAD", "N7A_CODCAD" }  }, N7C->( IndexKey( 1 ) ) )
	oModel:GetModel( "N7CUNICO" ):SetNoDelete( .t. )
	oModel:GetModel( "N7CUNICO" ):SetNoInsert( .t. )

	oModel:SetVldActivate(	{ | oModel | VldActveMd( oModel, oModel:GetOperation() ) })
	oModel:SetActivate( 	{ | oModel | ActivateMD( oModel, oModel:GetOperation() ) } )
	oModel:SetDeActivate(   { | oModel | DeActvteMD( oModel ) })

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
	Local oStruN79  := FWFormStruct( 2, "N79")	
	Local oStruN7A  := FWFormStruct( 2, "N7A", { |x| !ALLTRIM(x) $ 	'N7A_CODNGC,N7A_VERSAO,N7A_QTDFIX,N7A_MESBOL,N7A_MESANO,N7A_USOFIX,N7A_MEMBAR'} )
	Local oStruN7B  := FWFormStruct( 2, "N7B", { |x| !ALLTRIM(x) $ 	'N7B_VERSAO,N7B_CODNGC,N7B_CODCAD'} )
	Local oStruN7C  := FWFormStruct( 2, "N7C", { |x| !ALLTRIM(x) $ 	'N7C_CODNGC,N7C_CODCAD,N7C_VERSAO,N7C_TPCALC, N7C_CODCOM,N7C_CODIDX,N7C_UMPRC,N7C_MOEDACO,N7C_PAUTA,N7C_RETIDO,N7C_REEMBO, N7C_UMPROD, N7C_TPPREC, N7C_REGRA, N7C_ORDEM, N7C_VISUAL, N7C_DEFLAT, N7C_ALTVLR, N7C_ITEMCO, N7C_MOEDCO,N7C_ALIQOT, N7C_APLICA, N7C_NUMPED'}  )
	Local oStruAux  := nil //estrutura auxiliar visualização compacta
	Local oView     := FWFormView():New()
	Local oModel    := FWLoadModel( "OGA700" )
	Local lModeView := iif(IsInCallStack("OGA700FIXA") .or. IsInCallStack("OGA700CANC") .or. (IsInCallStack("OGA700UPDT") .and. N79->N79_TIPO $ "2|3") , SuperGetMv("MV_AGRO007",,.T.) , .F.)//abre em modo resumido
	
	oView:SetModel( oModel )

	oStruN7C:AddField( "N7C_STSLEG" ,'01' , "", "Legenda" , {} , 'BT' ,'@BMP', ;//Tipo do Calculo
	 					NIL, NIL, .T., NIL, NIL, NIL,    NIL, NIL, .T. )

	oStruN7C:SetProperty("N7C_TIPORD", MVC_VIEW_COMBOBOX, OGX701CBOX())
	
	 /*Trata Tamanho de determinados campos do Grid de Componentes*/
    oStruN7C:SetProperty( "N7C_TIPORD", MVC_VIEW_WIDTH, 40 )  
    oStruN7C:SetProperty( "N7C_TXCOTA", MVC_VIEW_WIDTH, 90 )
    oStruN7C:SetProperty( "N7C_VLRIDX", MVC_VIEW_WIDTH, 90 )
    oStruN7C:SetProperty( "N7C_VLRCOM", MVC_VIEW_WIDTH, 120 )
    oStruN7C:SetProperty( "N7C_QTAFIX", MVC_VIEW_WIDTH, 120 ) 	
    oStruN7C:SetProperty( "N7C_VLRUN1", MVC_VIEW_WIDTH, 120)
    oStruN7C:SetProperty( "N7C_VLRUN2", MVC_VIEW_WIDTH, 120)
    oStruN7C:SetProperty( "N7C_DMOECO", MVC_VIEW_WIDTH,  80)
    oStruN7C:SetProperty( "N7C_VLTOTC", MVC_VIEW_WIDTH, 120)
    
  
	if !IsInCallStack("OGA700INST")	
		oStruN7C:SetProperty( "N7C_VLRUN1" , MVC_VIEW_TITULO , AGRMVSIMB(N79->N79_MOEDA) + " / " + N79->N79_UMPRC)
		oStruN7C:SetProperty( "N7C_VLRUN2" , MVC_VIEW_TITULO , AGRMVSIMB(N79->N79_MOEDA) + " / " + N79->N79_UM1PRO)
	endif				
	
	if lModeView //visualização resumida - fixação e cancelamento
		
		oStruN7A  := FWFormStruct( 2, "N7A", { |x| !ALLTRIM(x) $ 'N7A_CODNGC,N7A_VERSAO,N7A_QTDFIX,N7A_MESBOL,N7A_MESANO,N7A_ENTORI,N7A_LOJORI,N7A_ENTDES,N7A_LOJDES,N7A_DATFIM,N7A_DATINI,N7A_MESEMB,N7A_MEMBAR'} ) //somente os campos Necessários
		
		if IsInCallStack("OGA700CANC")
			oStruN79  := FWFormStruct( 2, "N79", { |x| ALLTRIM(x) $  'N79_CODENT,N79_LOJENT, N79_NOMENT, N79_NLJENT, N79_CODCTR, N79_DATA, N79_CODSAF, N79_CODPRO, N79_DESPRO, N79_FIXAC'}) //somente os campos necessários
			oStruAux  := FWFormStruct( 2, "N79", { |x| ALLTRIM(x) $  'N79_QTDNGC, N79_DTMULT'})
			oStruN79:SetProperty( "N79_FIXAC" , MVC_VIEW_CANCHANGE, .F. ) //bloqueia o campo
			oStruN7C:RemoveField("N7C_QTDFIX")
			oStruN7C:RemoveField("N7C_VLRFIX")
		else				
			oStruN79  := FWFormStruct( 2, "N79", { |x| ALLTRIM(x) $  'N79_CODENT,N79_LOJENT, N79_NOMENT, N79_NLJENT, N79_CODCTR, N79_DATA, N79_CODSAF, N79_CODPRO, N79_DESPRO'}) //somente os campos necessários
			oStruAux  := FWFormStruct( 2, "N79", { |x| ALLTRIM(x) $  'N79_FIXAC, N79_QTDNGC, N79_APLCAD'})
		endif
		
		//reset folders
		oStruN79:SetNoFolders(.t.) 
		oStruAux:SetNoFolders(.t.) 
		oStruN79:SetNoGroups(.t.) 
		oStruAux:SetNoGroups(.t.) 
		
		//bloqueia a edição dos campos
		oStruN79:SetProperty( "N79_CODPRO" , MVC_VIEW_CANCHANGE, .F. )
		oStruN79:SetProperty( "N79_CODSAF" , MVC_VIEW_CANCHANGE, .F. )
		oStruN79:SetProperty( "N79_CODENT" , MVC_VIEW_CANCHANGE, .F. )
		oStruN79:SetProperty( "N79_LOJENT" , MVC_VIEW_CANCHANGE, .F. )
		oStruN7A:SetProperty( "N7A_DTLFIX" , MVC_VIEW_CANCHANGE, .F. )
		oStruN7A:SetProperty( "N7A_VMESAN" , MVC_VIEW_CANCHANGE, .F. )
		oStruN7A:SetProperty( "N7A_IDXNEG" , MVC_VIEW_CANCHANGE, .F. )
		oStruN7A:SetProperty( "N7A_IDXCTF" , MVC_VIEW_CANCHANGE, .F. )		
		
		//tratamento do campo de seleção de cadência
		oStruN7A:SetProperty( "N7A_USOFIX" , MVC_VIEW_CANCHANGE, .F. ) //não deixamos alterar, colocamos evento dbclick
		oStruN7A:SetProperty( "N7A_USOFIX" , MVC_VIEW_WIDTH, 40 ) 
		oStruN7A:SetProperty( "N7A_USOFIX" , MVC_VIEW_TITULO, " " )  
		oStruN7A:SetProperty( "N7A_USOFIX" , MVC_VIEW_ORDEM, "01" )  
				
		oView:CreateHorizontalBox( "TOP" , 12 )
		oView:CreateHorizontalBox( "MIDDLE" , 28 )
		oView:CreateHorizontalBox( "BOTTOM" , 60 )
		
		oView:CreateFolder( "FOLDERS", "BOTTOM")
		oView:AddSheet( "FOLDERS", "FOLDERN7C", "Componentes" ) 
		oView:AddSheet( "FOLDERS", "FOLDERN79", "Dados Negócio" ) 
		
		oView:CreateHorizontalBox( "BOX_N7C", 100, , , "FOLDERS", "FOLDERN7C" )
		oView:CreateHorizontalBox( "BOX_N79", 100, , , "FOLDERS", "FOLDERN79" )
	
		//add campos
		oView:AddField( "VIEW_N79", oStruN79,  "N79UNICO")
		oView:AddField( "VIEW_AUX", oStruAux,  "N79UNICO")
		oView:AddGrid( "VIEW_N7A" , oStruN7A,  "N7AUNICO")
		oView:AddGrid( "VIEW_N7C" , oStruN7C,  "N7CUNICO", {|oGridModel, cIDField, xValue| OGX700TLG(oModel, oGridModel, cIDField, xValue, "OGA700")})
		
		oView:SetOwnerView( "VIEW_AUX", "TOP" )	
		oView:SetOwnerView( "VIEW_N7A", "MIDDLE" )		
		oView:SetOwnerView( "VIEW_N7C", "BOX_N7C" )
		oView:SetOwnerView( "VIEW_N79", "BOX_N79" )
		
		oView:AddIncrementField( "VIEW_N7A", "N7A_CODCAD" )
		
		oView:SetViewProperty("VIEW_N7C", "ENABLENEWGRID")
	    oView:SetViewProperty("VIEW_N7C", "GRIDNOORDER")
	    oView:SetViewProperty("VIEW_N7A", "GRIDDOUBLECLICK", {{|oGrid,cFieldName,nLineGrid,nLineModel| SetMarkN7A(oGrid,cFieldName,nLineGrid,nLineModel)}}) 
	    //oView:SetViewProperty("VIEW_N7C", "GRIDFILTER")
					
	else
		
		//Cria o atalho na tecla F11
		SetKey( VK_F11, { || OGA700VK11() } )
		
		//remove campo de aplicar em todas cadencias
		oStruN79:RemoveField("N79_APLCAD") //grava conforme
				
		//verifica os campos que não poderam ser manutenidos no completar
		if IsInCallStack("OGA700CMPT")
			//desabilita os campos para complete
			oStruN79:SetProperty( "N79_CODPRO" , MVC_VIEW_CANCHANGE, .F. )
			oStruN79:SetProperty( "N79_CODSAF" , MVC_VIEW_CANCHANGE, .F. )
			oStruN79:SetProperty( "N79_QTDNGC" , MVC_VIEW_CANCHANGE, .F. )
			oStruN79:SetProperty( "N79_DATA"   , MVC_VIEW_CANCHANGE, .F. )
			oStruN79:SetProperty( "N79_TIPFIX" , MVC_VIEW_CANCHANGE, .F. )
			oStruN79:SetProperty( "N79_MOEDA"  , MVC_VIEW_CANCHANGE, .F. )
			oStruN79:SetProperty( "N79_CODFIN" , MVC_VIEW_CANCHANGE, .F. )
			oStruN79:SetProperty( "N79_DTEXEC" , MVC_VIEW_CANCHANGE, .F. )
		endif
	
		oStruN79:SetProperty( "N79_USERNG" , MVC_VIEW_CANCHANGE, .F. )
		
		//verifica os campos que não poderam ser manutenidos no FIXAR
		if (IsInCallStack("OGA700UPDT") .and. N79->N79_TIPO $ "2|3" )  .or. IsInCallStack("OGA700FIXA") .or. IsInCallStack("OGA700CANC")
			oStruN79:SetProperty( "N79_OPENGC" , MVC_VIEW_CANCHANGE, .F. )
			oStruN79:SetProperty( "N79_CODPRO" , MVC_VIEW_CANCHANGE, .F. )
			oStruN79:SetProperty( "N79_CODPRO" , MVC_VIEW_CANCHANGE, .F. )
			oStruN79:SetProperty( "N79_CODSAF" , MVC_VIEW_CANCHANGE, .F. )
			oStruN79:SetProperty( "N79_TIPFIX" , MVC_VIEW_CANCHANGE, .F. )
			oStruN79:SetProperty( "N79_MOEDA"  , MVC_VIEW_CANCHANGE, .F. )
			oStruN79:SetProperty( "N79_CODFIN" , MVC_VIEW_CANCHANGE, .F. )
			oStruN79:SetProperty( "N79_TPFRET" , MVC_VIEW_CANCHANGE, .F. )
			oStruN79:SetProperty( "N79_TESEST" , MVC_VIEW_CANCHANGE, .F. )
			oStruN79:SetProperty( "N79_CODENT" , MVC_VIEW_CANCHANGE, .F. )
			oStruN79:SetProperty( "N79_LOJENT" , MVC_VIEW_CANCHANGE, .F. )
			oStruN79:SetProperty( "N79_DESCTR" , MVC_VIEW_CANCHANGE, .F. )
			oStruN79:SetProperty( "N79_CODOPE" , MVC_VIEW_CANCHANGE, .F. )
			oStruN79:SetProperty( "N79_MODAL"  , MVC_VIEW_CANCHANGE, .F. )
			oStruN79:SetProperty( "N79_TABELA" , MVC_VIEW_CANCHANGE, .F. )
			oStruN79:SetProperty( "N79_BOLSA"  , MVC_VIEW_CANCHANGE, .F. )
			oStruN7A:SetProperty( "N7A_DTLFIX" , MVC_VIEW_CANCHANGE, .F. )
			oStruN7A:SetProperty( "N7A_ENTORI" , MVC_VIEW_CANCHANGE, .F. )
			oStruN7A:SetProperty( "N7A_LOJORI" , MVC_VIEW_CANCHANGE, .F. )
			oStruN7A:SetProperty( "N7A_ENTDES" , MVC_VIEW_CANCHANGE, .F. )
			oStruN7A:SetProperty( "N7A_LOJDES" , MVC_VIEW_CANCHANGE, .F. )
			oStruN7A:SetProperty( "N7A_DATFIM" , MVC_VIEW_CANCHANGE, .F. )
			oStruN7A:SetProperty( "N7A_DATINI" , MVC_VIEW_CANCHANGE, .F. )
			oStruN7A:SetProperty( "N7A_VMESAN" , MVC_VIEW_CANCHANGE, .F. )
			oStruN7A:SetProperty( "N7A_IDXNEG" , MVC_VIEW_CANCHANGE, .F. )
			oStruN7A:SetProperty( "N7A_IDXCTF" , MVC_VIEW_CANCHANGE, .F. )			
			
		else //não é processo de fixação + reset
			if !IsInCallStack("OGA700VISU") //se for diferente de  remove o campo de tipo de fixação
				oStruN79:RemoveField("N79_FIXAC") //grava conforme
			endif
			oStruN7C:RemoveField("N7C_QTDFIX")
			oStruN7C:RemoveField("N7C_VLRFIX")
		endif
		
		//tratamento cancelar
		if ((IsInCallStack("OGA700UPDT") .or.  IsInCallStack("OGA700VISU") ) .and. N79->N79_TIPO == "3") .or. IsInCallStack("OGA700CANC") //campos travados ao cancelar
			oStruN79:SetProperty( "N79_FIXAC" , MVC_VIEW_CANCHANGE, .F. )
			oStruN7C:RemoveField("N7C_QTDFIX")
			oStruN7C:RemoveField("N7C_VLRFIX")
		else //remove campos desnecessários 
			oStruN79:RemoveField("N79_NGCREL")
			oStruN79:RemoveField("N79_VRSREL")	
			oStruN79:RemoveField("N79_DTMULT")			
		endif
			    
	
		oView:CreateFolder( "MASTER") //Cria uma Folder superior para PRINCIPAL E PRECIFICAÇÃO
	
		oView:AddSheet('MASTER', 'PRINCIPAL',    "Principal")    // #Principal
		oView:AddSheet('MASTER', 'PRECIFICACAO', "Precificação") // #Precificação
	
		//layout Principal
		oView:CreateHorizontalBox( "TOP_PRINCIPAL"   , 100 , , , "MASTER", "PRINCIPAL") //Principal
	
		//layout precificação
		oView:CreateHorizontalBox( "TOP_PRECIFICACAO" , 30 , , , "MASTER", "PRECIFICACAO") //Cadências
		oView:CreateHorizontalBox( "BOT_PRECIFICACAO" , 70 , , , "MASTER", "PRECIFICACAO") //Principal
	
		//add campos
		oView:AddField( "VIEW_N79", oStruN79,  "N79UNICO")
		oView:AddGrid( "VIEW_N7A" , oStruN7A,  "N7AUNICO")
		oView:AddGrid( "VIEW_N7C" , oStruN7C,  "N7CUNICO", {|oGridModel, cIDField, xValue| OGX700TLG(oModel, oGridModel, cIDField, xValue, "OGA700")})
	
		//seta propriedade
		oView:SetOwnerView( "VIEW_N79", "TOP_PRINCIPAL" )
		oView:SetOwnerView( "VIEW_N7A", "TOP_PRECIFICACAO" )
		oView:SetOwnerView( "VIEW_N7C", "BOT_PRECIFICACAO" )
	
		oView:EnableTitleView( "VIEW_N79" )
		oView:EnableTitleView( "VIEW_N7A" )
		oView:EnableTitleView( "VIEW_N7C" )
	
		oView:AddIncrementField( "VIEW_N7A", "N7A_CODCAD" )
		
		oView:SetViewProperty("VIEW_N7C", "ENABLENEWGRID")
	    oView:SetViewProperty("VIEW_N7C", "GRIDNOORDER")
	    //oView:SetViewProperty("VIEW_N7C", "GRIDFILTER")
	
		oView:AddUserButton("Precificação" ,'',{|oView| fOpen701(oView)})
	
		oView:SetFieldAction('N79_CODPRO', { |oView, cIDView, cField, xValue| OGA700MOE( oView, cIDView, cField, xValue ) } ) // Atualiza labels da grid de componentes, Moeda / UM
		oView:SetFieldAction('N79_MOEDA', { |oView, cIDView, cField, xValue| OGA700MOE( oView, cIDView, cField, xValue ) } ) // Atualiza labels da grid de componentes, Moeda / UM
	
		oView:SetCloseOnOk( {|oView| OGA700VLPR(oView)} ) //coloca a validação de tela para abrir precificação.
	endif
	
	
	oView:SetFieldAction( "N7C_VLRCOM",  { |oView| OGX700VUPV(oView) }  )
	oView:SetFieldAction( "N7C_TXCOTA",  { |oView| OGX700VUPV(oView) }  )
	
Return( oView )


/*{Protheus.doc} OGA700VLPR
Força a precificação do Produto
@author jean.schulze
@since 29/08/2017
@version undefined
@param oView, object, descricao
@type function
*/
static function OGA700VLPR(oView)
	Local lRet       := .t.
	Local oModel     := oView:getModel()
	Local cProduto   := oModel:GetValue( "N79UNICO","N79_CODPRO" )
	Local cCodSaf    := oModel:GetValue( "N79UNICO","N79_CODSAF" )
	Local nQtdNegoc  := oModel:GetValue( "N7AUNICO","N7A_QTDINT" )
	Local oModelN7C  := oModel:GetModel( "N7CUNICO" )

	//valida se temos componentes adequados para o negócio -  necessidade de reabrir a tela
	if !empty(cProduto) .and. !empty(cCodSaf)   //só chama quando esses caras estão OK!
		if oModelN7C:Length() <= 1
			//chama a tela de precificação
			fOpen701(oView) ///chama a tela de precificacao
		endif
	endif

return lRet

/** {Protheus.doc} /** {Protheus.doc} ActivateMD
Função executada logo apos ativar o modelo de dados
@param:     oModel - Modelo de dados
@param:     nOperation - Opcao escolhida pelo usuario no menu (incluir/alterar/excluir)
@author:    Equipe Agroindustria
@since:     02/08/16
@Uso:       OGA280 - Contratos
*/
Static Function ActivateMD( oModel, nOperation )
	Local oModelN7C := oModel:GetModel( "N7CUNICO" )
	Local oModelN7A := oModel:GetModel( "N7AUNICO" )
	Local nX        := 0
	Local cX        := 1
	Local cUser 	:= RetCodUsr()
	Local cNomUsu   := UsrRetName(cUser)
	Local lModeView := iif(IsInCallStack("OGA700FIXA") .or. IsInCallStack("OGA700CANC") .or. (IsInCallStack("OGA700UPDT") .and. N79->N79_TIPO $ "2|3") , SuperGetMv("MV_AGRO007",,.T.) , .F.)//abre em modo resumido
	
	if !lModeView
		SetKey( VK_F11, { || OGA700VK11() } )
	else
		SetKey( VK_F11, nil )
	endif
		
	If nOperation == MODEL_OPERATION_INSERT
		oModel:SetValue("N79UNICO", "N79_VERSAO", "1" )
		oModel:SetValue("N79UNICO", "N79_USERNG", cUser)
		oModel:SetValue("N79UNICO", "N79_NOMUSU", cNomUsu)
		
		if !IsInCallStack("OGA700CANC") //não é cancelamento
			oModel:SetValue("N79UNICO", "N79_CODNGC", GETSXENUM('N79','N79_CODNGC')    )                                                                                                
		endif
		
		if IsInCallStack("OGA700FIXA") //função fixação
			oModel:SetValue("N79UNICO", "N79_TIPO", "2" )  //fixação	
		
			if !fDadosNegc(oModel, cFilNgcFix, cCodNgcFix, cCodVrsFix,, "1" ) //busca os dados para monta a fixação
				return .f.
			endif
		elseif IsInCallStack("OGA700CANC") //função fixação 	
			oModel:SetValue("N79UNICO", "N79_TIPO", "3" )  //cancelamento
			oModel:SetValue("N79UNICO", "N79_VERSAO", alltrim(str(OGX700N79S(cFilNgcFix, cCodNgcFix) + 1)) ) //obtem conforme o ultimo registro
			oModel:SetValue("N79UNICO", "N79_NGCREL", cCodNgcFix )
			oModel:SetValue("N79UNICO", "N79_VRSREL", cCodVrsFix )
			oModel:SetValue("N79UNICO", "N79_CODNGC", cCodNgcFix ) //registro conforme dados do negócio
					
			if !fDadosNegc(oModel, cFilNgcFix, cCodNgcFix, cCodVrsFix,,"2" ) //busca os dados para monta o cancelamento
				return .f.
			endif
		else		
			oModel:SetValue("N79UNICO", "N79_TIPO", "1" )  //1=Novo;2=Fixacao;3=Cancelamento;4=Estorno Alteracao;5=Alteracao;6=Estorno Execucao;7=Mudanca Execucao
		endif
	Else
		cUser 	  := M->N79_USERNG
		cNomUsu   := UsrRetName(cUser)
		oModel:LoadValue("N79UNICO", "N79_NOMUSU", cNomUsu)
	EndIf

	//recoloca as legendas
	while cX <= oModelN7A:Length()
		oModelN7A:GoLine( cX  )
		For nX := 1 to oModelN7C:Length()
			oModelN7C:GoLine( nX )
			oModelN7C:LoadValue( "N7C_STSLEG", OGX700LEG(oModelN7C:GetValue("N7C_TPCALC")))
		nExt nX
		cX++
	enddo

	//bloqueia as cadências no cancel e fixar
	if IsInCallStack("OGA700CANC") .or. IsInCallStack("OGA700FIXA") .or.  (IsInCallStack("OGA700UPDT") .and. oModel:GetValue("N79UNICO", "N79_TIPO") $ "2|3" )
		oModel:GetModel( "N7AUNICO" ):SetNoDelete( .t. )
		oModel:GetModel( "N7AUNICO" ):SetNoInsert( .t. )
	endif

Return( .t. )

/** {Protheus.doc} VldActveMd
Função que valida o modelo de dados antes da ativação

@param:     oModel - Modelo de dados
@return:    lRetorno - verdadeiro ou falso
@author:    Equipe Agroindustria
@since:     01/01/2017
@Uso:       OGA700 - Negócios
*/
Static Function VldActveMd( oModel )
	Local lRetorno      := .t.
	Local nOperation    := oModel:GetOperation()
	Local cStatus       := N79->( N79_STATUS )

	//Cria o atalho na tecla F11
	SetKey( VK_F11, { || OGA700VK11() } )

	If nOperation == MODEL_OPERATION_UPDATE .AND. !IsInCallStack("OGX700")
		
		If !IsInCallStack("OGA700APVA") .AND. cStatus != "1"
			Help( ,,"AJUDA",, STR0001, 1, 0 ) //"A Opção de Alterar é somente para negócios com status 'Pendente'"
			lRetorno := .f.
		EndIf
		
	elseif nOperation == MODEL_OPERATION_DELETE

		If cStatus != "1"
			Help( ,,"AJUDA",, STR0002, 1, 0 ) // "A Opção de Exluir é somente para negócios com status 'Pendente'"
			lRetorno := .f.
		EndIf

	EndIf

Return( lRetorno )

/** {Protheus.doc} DeActvteMD
Função que valida o modelo de dados logo após o DeActivate do model.

@param:     oModel - Modelo de dados
@return:    lRetorno - verdadeiro ou falso
@author:    Ana Laura Olegini
@since:     18/08/2017
@Uso:       OGA700 - Negócios
*/
Static Function DeActvteMD(oModel)
    Local lRetorno := .T.
    
    SetKey(VK_F11, Nil) //Limpa o atalho da tecla F11 para não apresentar no browser.

Return(lRetorno)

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
	Local oModelN79     := oModel:GetModel( "N79UNICO" )
	Local oModelN7A     := oModel:GetModel( "N7AUNICO" )
	Local oModelN7B     := oModel:GetModel( "N7BUNICO" )
	Local oModelN7C     := oModel:GetModel( "N7CUNICO" )
	Local dVlrTotal     := 0
	Local dQtdCaden     := 0
	Local iCont         := 0
	Local nX            := 0
	Local nC	        := 0
	Local nQtdOrgCad    := 0   //quantidade original da cadencia
	Local lCadSelec     := .f. //Possui cadencia selecionada
	Local aSaveLines  := FWSaveRows()
	
	//valida a quantidade da negociação
	if !(oModel:GetValue("N79UNICO", "N79_TIPO") $ "2|3" .and.  oModel:GetValue("N79UNICO", "N79_FIXAC") == "2") //diferente de Fixação e Componente
		If Empty(oModelN79:GetValue("N79_QTDNGC")) .or. oModelN79:GetValue("N79_QTDNGC") <= 0 // Se não foi informado o valor
			Help( , , "Ajuda", , "Para inserção do registro é necessário informar a quantidade da Negociação.", 1, 0 ) // # Campo (Valor Total) não informado.
			Return .F.
		EndIf
	endif

	//Valida tipo de fixação
	if oModel:GetValue("N79UNICO", "N79_TIPFIX") == "1" .and. oModel:GetValue("N79UNICO", "N79_FIXAC") == "1" //Fixo - Preço
		If Empty(oModelN79:GetValue("N79_VALOR")) .or. oModelN79:GetValue("N79_VALOR") < 0 // Se não foi informado o valor
			Help( , , "Ajuda", , "Para negócios fixos o valor do negócio deve ser informado. Verifique os componente de resultado de Preço Negociado.", 1, 0 ) // # Campo (Valor Total) não informado.
			Return .F.
		EndIf
	endif

	//validações relativas a cadência
	For iCont := 1 to oModelN7A:Length()
		oModelN7A:GoLine( iCont )
		
		if !oModelN7A:IsDeleted() .and. oModelN7A:GetValue( "N7A_USOFIX" ) <> "LBNO" //sem delete e marcado para fixar
			
			lCadSelec := .t. //informa que temos cadencia selecionada
			
			If oModelN7A:GetValue( "N7A_DATFIM" ) <  oModelN7A:GetValue( "N7A_DATINI" )
			 	Help( , , "Ajuda", , STR0003, 1, 0 ) //"Data limite da cadência deve ser maior que a data inicial da cadencia"
			 	lContinua := .F. 
			EndIf 
		
			If !Empty(oModelN7A:GetValue("N7A_DTLFIX" )) .AND. (oModelN7A:GetValue( "N7A_DTLFIX" ) > oModelN7A:GetValue( "N7A_DATFIM" ))
			 	Help( , , "Ajuda", , STR0004, 1, 0 ) //"Data final da fixação deve ser menor que a data final da cadência"
			 	lContinua := .F. 
			EndIf
			
			//fixação
			if oModel:GetValue("N79UNICO", "N79_TIPO") == "2"  
				if (oModelN7A:GetValue("N7A_QTDINT") >  OGX700QLMT(oModelN79:GetValue("N79_FILIAL"), oModelN79:GetValue("N79_CODCTR"), oModelN7A:GetValue("N7A_CODCAD")))
					Help( , , "Ajuda", , STR0004, 1, 0 ) //"Data final da fixação deve ser menor que a data final da cadência"
					lContinua := .F. 
				endif
			endif
			
			//se for cancelamento, válida se o negócio tem a quantidade apropriada
		    if oModel:GetValue("N79UNICO", "N79_TIPO") == "3" .and. oModel:GetValue("N79UNICO", "N79_FIXAC") == "1"  //cancelamento e oreço
		    	if oModelN7A:GetValue("N7A_QTDINT") >  OGX700SLDP(oModelN79:GetValue("N79_FILIAL"),oModelN79:GetValue("N79_NGCREL"), oModelN79:GetValue("N79_VRSREL") ,oModelN7A:GetValue("N7A_CODCAD")) //erro
		    		Help( , , "Ajuda", , "Quantidade a ser cancelada da Cadência excede a quantidade da disponível.", 1, 0 ) //"AJUDA"###"
		    		return .f. //não precisa validar o resto		
		    	endif
		    endif
			
			dQtdCaden += oModelN7A:GetValue("N7A_QTDINT")
			
		endif
			
	next iCont	
	
	//minimo 1 cadencia
	IF !lCadSelec
		Help( , , "Ajuda", , "Nenhuma Cadência foi selecionada.", 1, 0 ) //"AJUDA"###"
		lContinua := .F.
	elseif dQtdCaden <> oModelN79:GetValue("N79_QTDNGC")
		Help( , , "Ajuda", , STR0007, 1, 0 ) //"AJUDA"###"
		lContinua := .F.
	EndIf
	
	//VALIDA OS COMPONENTES DA NEGOCIAÇÃO
	if lContinua
		lContinua := fVldCompon(oModel)
	endif
	
	FWRestRows(aSaveLines)	
	
Return(lContinua)

/*{Protheus.doc} fVldCompon
//Valida os componentes da negociação
@author jean.schulze
@since 10/11/2017
@version undefined
@param oModel, object, descricao
@type function
*/
static function fVldCompon(oModel)
	Local oModelN79     := oModel:GetModel( "N79UNICO" )
	Local oModelN7A     := oModel:GetModel( "N7AUNICO" )
	Local oModelN7B     := oModel:GetModel( "N7BUNICO" )
	Local oModelN7C     := oModel:GetModel( "N7CUNICO" )
	Local aCompDados    := {}
	Local dVlrTotal     := 0
	Local dQtdCaden     := 0
	Local cTp           := iif(oModel:GetValue( "N79UNICO","N79_OPENGC" ) == "1" /*Compra*/, "C", "V")
	Local cProduto      := oModel:GetValue( "N79UNICO","N79_CODPRO" )
	Local cCodSaf       := oModel:GetValue( "N79UNICO","N79_CODSAF" )
	Local cMoedactr     := oModel:GetValue( "N79UNICO","N79_MOEDA"  )
	Local cUMPreco      := oModel:GetValue( "N79UNICO","N79_UMPRC"  )
	Local cUMProd       := oModel:GetValue( "N79UNICO","N79_UM1PRO" )
	Local nX            := 0
	Local nC	        := 0
	Local nQtdOrgCad    := 0   //quantidade original da cadencia
	Local lCompInfo     := .f. //Possui cadencia selecionada

	nX := 1
	//valida alguns campos do cabeçalho X cadencia X componente
	while nX <= oModelN7A:Length()
		oModelN7A:GoLine( nX )
		if !oModelN7A:IsDeleted() .and. oModelN7A:GetValue( "N7A_USOFIX" ) <> "LBNO"
		
			if oModel:GetValue("N79UNICO", "N79_TIPO") == "2" 
		    	nQtdOrgCad := Posicione("NNY",1, oModelN79:GetValue("N79_FILIAL")+oModelN79:GetValue("N79_CODCTR")+oModelN7A:GetValue("N7A_CODCAD"), "NNY_QTDINT") //atribui a quantidade total da cadencia
		    endif
		    
		    lCompInfo := .f. //reset
		    
		    //busca os componentes já cadastrados
			For nC := 1 to oModelN7C:Length()
			    oModelN7C:GoLine( nC )
			    
			    //verificar se está realizando alguma operação
			    if !lCompInfo .and. oModelN7C:GetValue("N7C_QTAFIX") > 0 
			    	lCompInfo := .t. //está fixando algum componente
			    endif
			    
			    //valida as regras de componente -  verificar o que retornou tbm da função ogx700 - itens que n
			    if !oModelN7C:IsDeleted() .and. !empty(oModelN7C:GetValue("N7C_REGRA")) //existe regra de aplicação
			    	//verifica se a regra está ainda atendida
			    	if !OGX700CKRG(oModelN7C:GetValue("N7C_REGRA"), oModelN79)
			    		Help( , , "Ajuda", , STR0008, 1, 0 ) //"AJUDA"###"
			    		return .f. //não precisa validar o resto
			    	endif
			    endif
			    
			    //permitir informar o tipo de ordem somente se a quantidade no componente for maior que zero
			    If ALLTRIM(oModelN7C:GetValue("N7C_TIPORD")) != '' .and. oModelN7C:GetValue("N7C_QTAFIX") == 0
			    	Help( , , "Ajuda", , "Tipo de ordem está sendo preenchido para componente com quantidade igual a zero.", 1, 0 ) //"AJUDA"###"
			    	return .f. //não precisa validar o resto
			    End If
			    
			     //se for fixação valida a quantidade já fixada para o componente/cadencia
			    if oModel:GetValue("N79UNICO", "N79_TIPO") == "2" 
			    	if oModelN7C:GetValue("N7C_QTAFIX") +  OGX700QN7M(oModelN79:GetValue("N79_FILIAL"),oModelN79:GetValue("N79_CODCTR"),oModelN7A:GetValue("N7A_CODCAD"), oModelN7C:GetValue("N7C_CODCOM")) > nQtdOrgCad //erro
			    		Help( , , "Ajuda", , "Quantidade Fixada do Componente excede a quantidade da cadência.", 1, 0 ) //"AJUDA"###"
			    		return .f. //não precisa validar o resto		
			    	endif
			    endif
			    
			    //se for cancelamento, válida se o negócio tem a quantidade apropriada
			    if oModel:GetValue("N79UNICO", "N79_TIPO") == "3" .and. oModel:GetValue("N79UNICO", "N79_FIXAC") == "2" //cancelamento e componente 
			    	if oModelN7C:GetValue("N7C_QTAFIX") >  OGX700SLDC(oModelN79:GetValue("N79_FILIAL"),oModelN79:GetValue("N79_NGCREL"), oModelN79:GetValue("N79_VRSREL") ,oModelN7A:GetValue("N7A_CODCAD"), oModelN7C:GetValue("N7C_CODCOM")) //erro
			    		Help( , , "Ajuda", , "Quantidade a ser cancelada do Componente excede a quantidade disponível.", 1, 0 ) //"AJUDA"###"
			    		return .f. //não precisa validar o resto		
			    	endif
			    endif
			    
			    if oModel:GetValue("N79UNICO", "N79_TIPO") <> "3" //tratado para cancelamento
				    //valida se a quantidade excede a quantidade da cadência
				    if (oModelN7C:GetValue("N7C_QTAFIX") + oModelN7C:GetValue("N7C_QTDFIX")) > oModelN7A:GetValue("N7A_QTDINT") .and. oModelN7C:GetValue("N7C_QTAFIX") > 0 //escape fixações de preço parciais 
				    	//se não se trata de fixação de componente estora o erro pois pode ser 0
				    	if !(oModel:GetValue("N79UNICO", "N79_TIPO") $ "2" .and.  oModel:GetValue("N79UNICO", "N79_FIXAC") == "2") 
				    		Help( , , "Ajuda", , STR0009, 1, 0 ) //"AJUDA"###"
				    		return .f. //não precisa validar o resto			    	
				    	endif	
				    endif
			    endif
			    
			nExt nC
			
			//verifica se está preenchendo algum valor
			if oModel:GetValue("N79UNICO", "N79_TIPO") $ "2|3" .and.  oModel:GetValue("N79UNICO", "N79_FIXAC") == "2".and. !lCompInfo
				Help( , , "Ajuda", , "Para realizar uma negociação envolvendo apenas componentes, é necessário informar a quantidadade para o componente em edição.", 1, 0 ) //"AJUDA"###"
				return .f. //não precisa validar o resto	
			endif

			if oModel:GetValue("N79UNICO", "N79_TIPO") == "1" //somente para novos negócios
				//valida se todos os componentes estão presentes
				aCompDados := OGX700COM(cTp ,cProduto, cCodSaf, oModelN7A:GetValue("N7A_QTDINT"), dDataBase, dDataBase, dDatabase, cMoedactr, .f.  )//gatilha os componentes

				//remove componentes com regra
				aCompDados := OGX700RECG(aCompDados, oModel)

				For nC := 1 to len(aCompDados)
					if !oModelN7C:SeekLine( { {"N7C_CODCOM", aCompDados[nC][1]  } } ) //posiciona no componente
						Help( , , "Ajuda", , STR0010, 1, 0 ) //"AJUDA"###"
					    return .f. //não precisa validar o resto
					endif
				nExt nC
			endif
			
		endif
		nX++
	endDo	
	
return .t.

/** {Protheus.doc} GrvModelo
Função que grava o modelo de dados após a confirmação
@param:     oModel - Modelo de dados
@return:    .t. - sempre verdadeiro
@author:    Equipe Agroindustria
@since:     01/01/2015
@Uso:       OGA290 - Contratos
*/
Static Function GrvModelo( oModel )
	Local lContinua   := .T.
	Local pMandato	  := SuperGetMV("MV_AGRO004",.F.,"") //emails mandato
	Local nIt		  := 0
	Local oModelN7C	  := oModel:GetModel("N7CUNICO")
	Local aCompsFix	  := {}
	Local lHedge	  := .F. // Verifica se algum componente da negociação possui hedge
	Local aAprova	  := {}  // Verifica aprovação de negócio e banking, através de parametros e o tipo de negócio
	Local lMulta	  := .F.
	
	//verifica a situação do mandato -  fora da transação
	if !empty(pMandato)

		if empty(oModel:GetValue("N79UNICO","N79_CODMAN"))
			//enviar email se o valor estiver abaixo da pauta
		else
			//dbseek no mandato
			//verifica se o valor é menor que o valor acordado, para enviar o email
		endif

	endif
	
	If IsInCallStack("OGA700APVA") .AND. !IsInCallStack("OGX700GRCT") // Se o commit foi invocado via o menu de aprovação então
		lContinua := FWFormCommit( oModel, /*Before Linha*/, /*After linha*/, /*After Transaction*/, /*Midle Transaction*/ ,{|oModel| OGA700UPDN(oModel)} ) //commit dos dados
	ElseIf IsInCallStack("OGA700UPDT")
		lContinua := FWFormCommit( oModel, /*Before Linha*/, /*After linha*/, /*After Transaction*/, /*Midle Transaction*/ ,{|oModel| OGA700UPDN(oModel)} ) //commit dos dados	
	Else
		lHedge	  := OGA700HDG(oModel) // Verifica se algum componente da negociação possui hedge
		aAprova	  := OGA700LAPR(oModel) // Verifica aprovação de negócio e banking, através de parametros e o tipo de negócio
		lMulta	  := OGA700CPMU(oModel, '3') // Verifica se nos componentes o mesmo possui multa para geração de pedido de compra
	
		if aAprova[1][1] .and. !(oModel:GetValue("N79UNICO","N79_STATUS") $ "3") //verifica se tem fluxo de aprovação
			oModel:SetValue("N79UNICO","N79_STATUS", "1") //PENDENTE
		elseif oModel:GetValue("N79UNICO", "N79_TIPO") == "3" .AND. !aAprova[1][1] .AND. lMulta
			oModel:SetValue("N79UNICO","N79_STATUS", "5") // PEDIDO EM APROVAÇÃO
		elseif aAprova[1][2] .AND. lHedge
			oModel:SetValue("N79UNICO","N79_STATUS", "2") //TRABALHANDO
		else
			oModel:SetValue("N79UNICO","N79_STATUS", "3") //APROVADO
		endif
	
		lContinua := FWFormCommit( oModel, /*Before Linha*/, /*After linha*/, /*After Transaction*/, /*Midle Transaction*/ ,{|oModel| OGA700UPDN(oModel)} ) //commit dos dados	
	EndIf
	
Return( lContinua )

/*{Protheus.doc} OGA700UPDN
Verifica a função de atualização de contrato a ser chamado
@author jean.schulze
@since 28/09/2017
@version undefined
@param oModel, object, descricao
@type function
*/
Function OGA700UPDN(oModel)
	Local lRet := .t.

	if oModel:GetValue("N79UNICO","N79_STATUS") $ "3" /*Finalizado*/
		if oModel:GetValue("N79UNICO","N79_TIPO") == "1" /*Novo Negócio*/
			lRet := OGX700CTR(oModel)
		elseif  oModel:GetValue("N79UNICO","N79_TIPO") == "2" /*Fixação*/
			lRet := OGX700FIXA(oModel)
		elseif  oModel:GetValue("N79UNICO","N79_TIPO") == "3" /*Cancelamento*/
			lRet := OGX700CANC(oModel)
		endif
	elseif oModel:GetValue("N79UNICO","N79_STATUS") $ "5"
		lRet := OGX700MPDC(oModel) // Gera o pedido de venda
	endif

return lRet

/*{Protheus.doc} OGA700VDQT
Válida as cadências e suas Quantidades
@author jean.schulze
@since 29/08/2017
@version undefined
@param oField, object, descricao
@param cFldVld, characters, descricao
@type function
*/
Static Function OGA700VDQT(oField, cFldVld)
	Local oView		:= FwViewActive()
	Local oModel    := oField:GetModel()
	Local oModelN7A := oModel:GetModel( "N7AUNICO" )
	Local oModelN79 := oModel:GetModel( "N79UNICO" )
	Local oModelN7C := oModel:GetModel( "N7CUNICO" )
	Local nQtdNegoc := oModel:GetValue( "N79UNICO","N79_QTDNGC" )
	Local cTipFix   := oModel:GetValue( "N79UNICO","N79_TIPFIX" )
	Local cFixMode  := oModel:GetValue( "N79UNICO","N79_FIXAC" )
	Local cTipoNgc  := oModel:GetValue( "N79UNICO","N79_TIPO" )
	Local lRet      := .t.
	Local nX        := 0
	Local nLinhaCad := 0
	Local nLinhaFlg := 0
	Local lExisteDuo   := .f.
	
	//validação padrão dos campos
	if cFldVld == 'N79_QTDNGC' .and. (nQtdNegoc < 1 .and. !(cFixMode == "2" .and. cTipoNgc == "2"))
		oModel:GetModel():SetErrorMessage( oModelN79:GetId(), , oModelN79:GetId(), "", "", STR0012, "Informe uma quantidade válida.", "", "")
		lRet      := .f.
	elseif cFldVld == 'N7A_QTDINT' .and. (oField:GetValue("N7A_QTDINT") < 1 .and. !(cFixMode == "2" .and. cTipoNgc == "2") .and. oModelN7A:GetValue( "N7A_USOFIX" ) <> "LBNO")
		oModel:GetModel():SetErrorMessage( oModelN79:GetId(), , oModelN7A:GetId(), "", "", STR0012, "Informe uma quantidade válida", "")
		lRet      := .f.
	elseif cFldVld == 'N79_TIPFIX' .and. !(cTipFix $ "1|2")
		oModel:GetModel():SetErrorMessage( oModelN79:GetId(), , oModelN79:GetId(), "", "", STR0013, "Informe um tipo de fixação válido.", "")
		lRet      := .f.
	elseif cFldVld == 'N79_FIXAC' .and. !(cFixMode $ "1|2")
		oModel:GetModel():SetErrorMessage( oModelN79:GetId(), , oModelN79:GetId(), "", "", STR0014, "Informe um modo de fixação válido.", "")
		lRet      := .f.
	endif
	
	//validação de fixação
	if cTipoNgc == "2" //fixação
		if cFldVld == 'N7A_QTDINT' .and. oField:GetValue("N7A_QTDINT") > 1 .and.  oModelN7A:GetValue( "N7A_USOFIX" ) == "LBNO"
			oModel:GetModel():SetErrorMessage( oModelN79:GetId(), , oModelN7A:GetId(), "", "", "A quantidade só pode ser informado para a cadência a serem aplicadas.", "Selecione a Cadência para informar o valor para a mesma.", "", "")
			lRet      := .f.
		elseif cFldVld == 'N7A_QTDINT' .and. (oField:GetValue("N7A_QTDINT") >  OGX700QLMT(oModelN79:GetValue("N79_FILIAL"), oModelN79:GetValue("N79_CODCTR"), oField:GetValue("N7A_CODCAD")))
			oModel:GetModel():SetErrorMessage( oModelN79:GetId(), , oModelN7A:GetId(), "", "", "A quantidade ultrapassa o limite da fixação para a cadência.", "Utilizar o valor limite da Cadência.", "", "")
			lRet      := .f.
		endif
	endif
	
	if lRet

		//verifica a quantidade de cadências
		if cFldVld == 'N79_QTDNGC'
			
			//reposiciona na linha correta
			oModelN7A:Goline(1)
			oModelN7C:Goline(1) 	
					
			if (cFixMode == "2" .and. cTipoNgc == "2") //fixação de componente
				//obtem a linha atual
				nLinhaCad := oModelN7A:GetLine()
				
				//reseta todos os valores
				nX := 1
			    while nX <= oModelN7A:Length()
					oModelN7A:GoLine( nX )
					if oModelN7A:GetValue( "N7A_USOFIX" ) <> "LBNO"
						oModelN7A:SetValue("N7A_QTDINT", 0)
					endif	
					nx++
				enddo
				
				//reposiciona na linha
				oModelN7A:GoLine(nLinhaCad)
			else
			 	if oModelN7A:Length() <= 1 //só tem uma cadência
					//coloca a quantidade na cadência
					oModelN7A:SetValue("N7A_QTDINT", nQtdNegoc)
				else //verifica se tem uma ativa somente
					//obtem a linha atual
					nLinhaCad := oModelN7A:GetLine()
					
					//reseta todos os valores
					nX := 1
				    while nX <= oModelN7A:Length() .and. !lExisteDuo
						oModelN7A:GoLine( nX )
						if oModelN7A:GetValue( "N7A_USOFIX" ) <> "LBNO"
							if nLinhaFlg > 0 //segundo registro encontrado
								lExisteDuo := .t.
							endif
							nLinhaFlg := nx
						endif	
						nx++
					enddo
					
					//só temos uma cadencia selecionada
					if !lExisteDuo .and. nLinhaFlg > 0
						//reposiciona na linha
						oModelN7A:GoLine(nLinhaFlg)
						//coloca a quantidade na cadência
						oModelN7A:SetValue("N7A_QTDINT", nQtdNegoc)
					endif
					
					//reposiciona na linha
					oModelN7A:GoLine(nLinhaCad)
				endif
			endif
			
		endif

		//troca de forma de tipo
		if cFldVld == 'N79_TIPFIX'
			oModel:SetValue( "N79UNICO","N79_FIXAC", iif(cTipFix == "1", "1", "2") ) //1 - Preço, 2-Componente
		endif

		if cFldVld == 'N79_FIXAC'
			//reposiciona na linha correta
			oModelN7A:Goline(1)
			oModelN7C:Goline(1) 
			
			//fixação de componente - reset quantidade
			if (cFixMode == "2" .and. cTipoNgc == "2")
				oModelN79:SetValue("N79_QTDNGC", 0)
			endif
		endif

		//troca da quantidade da cadencia
		if cFldVld == 'N7A_QTDINT'
			oModelN7C:Goline(1) 
			fCalcQtd(oModel, oField:GetValue("N7A_QTDINT"), oModelN7A:GetValue("N7A_QTDFIX"))
		endif

		If valType(oView) == 'O' .and. !IsInCallStack("fDadosNegc") //função que retorna os dados de fixação
			oView:Refresh()
		endif

	endif

Return(lRet)

/*{Protheus.doc} fCalcQtd
Apropia quantidades nos componentes
@author jean.schulze
@since 29/08/2017
@version undefined
@param oModel, object, descricao
@param nQtdNegoc, numeric, descricao
@type function
*/
Static function fCalcQtd(oModel, nQtdNegoc, nQtdFixPrc)
	Local oModelN7A  := oModel:GetModel( "N7AUNICO" )
	Local oModelN7C  := oModel:GetModel( "N7CUNICO" )
	Local cFixMode   := oModel:GetValue( "N79UNICO","N79_FIXAC" )
	Local nLinhaCom  := oModelN7C:GetLine()
	Local nQtdMaxCmp := 0
	Local lRet       := .t.
	Local nx         := 0

	//atualizar componentes
	For nX := 1 to oModelN7C:Length()
	    oModelN7C:GoLine( nX )
	    
	     //monta a quantidade para o componente
	    if oModel:GetValue("N79UNICO","N79_TIPO") == "2" /*Fixação*/   
		    nQtdMaxCmp := nQtdNegoc  - oModelN7C:GetValue( "N7C_QTDFIX")  //quantidade fixavel - quantidade já fixada
	    else
	    	nQtdMaxCmp := nQtdNegoc
	    endif
	    
	  	if nQtdMaxCmp < 0
	  		nQtdMaxCmp := 0 //valor máximo somente 0
	  	endif	  	
	  	
	  	//update da quantidade
    	oModelN7C:LoadValue( "N7C_QTAFIX", iif( cFixMode = '1', nQtdMaxCmp, 0)) //negocio é fixo atualiza as quantidades

    	//calcula a linha
    	OGX700LNCP(oModel:GetModel( "N7CUNICO" ),oModel:GetValue("N79UNICO","N79_UMPRC"),oModel:GetValue("N79UNICO","N79_UM1PRO"),  iif(oModel:GetValue("N79UNICO","N79_TIPO") == "2" /*Fixação*/ .and. oModel:GetValue("N79UNICO","N79_FIXAC") == "1" /*Preço*/,.t.,.f.)) //aplica o valor total
	 nExt nX

	 //reposiciona na linha
	oModelN7C:GoLine(nLinhaCom)

	 //atualiza os campos totais
	 OGX700CTPP(oModel)

	 //atualiza valores na variavel principal
	 OGX700GTOT(oModel)

return(.t.)

/*{Protheus.doc} fOpen701
Pré processador da tela de precificação
@author jean.schulze
@since 29/08/2017
@version undefined
@param oView, object, descricao
@type function
*/
Static Function fOpen701(oView)
	Local oModel     := oView:getModel()
	Local cTp        := iif(oModel:GetValue( "N79UNICO","N79_OPENGC" ) == "1" /*Compra*/, "C", "V")
	Local cTipoNgc   := oModel:GetValue( "N79UNICO","N79_TIPO" )
	Local cProduto   := oModel:GetValue( "N79UNICO","N79_CODPRO" )
	Local cTabela    := oModel:GetValue( "N79UNICO","N79_TABELA" )
	Local cCodSaf    := oModel:GetValue( "N79UNICO","N79_CODSAF" )
	Local nQtdNegoc  := oModel:GetValue( "N7AUNICO","N7A_QTDINT" )
	Local nQtdFixad  := oModel:GetValue( "N7AUNICO","N7A_QTDFIX" )
	Local cMoedactr  := oModel:GetValue( "N79UNICO","N79_MOEDA"  )
	Local cUMPreco   := oModel:GetValue( "N79UNICO","N79_UMPRC"  )
	Local cUMProd    := oModel:GetValue( "N79UNICO","N79_UM1PRO" )
	Local dDataIni   := oModel:GetValue( "N7AUNICO","N7A_DATINI" )
	Local dDataFim   := oModel:GetValue( "N7AUNICO","N7A_DATFIM" )
	Local cTipFix    := oModel:GetValue( "N79UNICO","N79_TIPFIX" )
	Local oModelN7C  := oModel:GetModel( "N7CUNICO" )
	Local oModelN7A  := oModel:GetModel( "N7AUNICO" )
	Local aRetorno   := {}
	Local aCompDados := {}
	Local nX         := 0
	Local cX         := 1
	Local nPos       := 0

	SetKey(VK_F11, Nil) //remove o F11

	if !empty(cProduto) .and. !empty(cCodSaf) //só chama quando esses caras estão OK!

		//se for delete, view ou complete de negócio, abre no modo visualização
		if oModel:GetOperation() == MODEL_OPERATION_DELETE .or. oModel:GetOperation() == MODEL_OPERATION_VIEW .or. IsInCallStack("OGA700CMPT")

			For nX := 1 to oModelN7C:Length()
			    oModelN7C:GoLine( nX )

			    aAdd(aCompDados , Array(25))

			    //apropria o array conforme padrao OGX700
			    aCompDados[len(aCompDados),1] := oModelN7C:GetValue( "N7C_CODCOM")
			    aCompDados[len(aCompDados),2] := oModelN7C:GetValue( "N7C_ITEMCO")
				aCompDados[len(aCompDados),3] := oModelN7C:GetValue( "N7C_CODIDX")
				aCompDados[len(aCompDados),4] := oModelN7C:GetValue( "N7C_DESCRI")
				aCompDados[len(aCompDados),5] := oModelN7C:GetValue( "N7C_MOEDCO")
				aCompDados[len(aCompDados),6] := oModelN7C:GetValue( "N7C_TXCOTA")
				aCompDados[len(aCompDados),7] := oModelN7C:GetValue( "N7C_UMCOM")
				aCompDados[len(aCompDados),8] := oModelN7C:GetValue( "N7C_VLRIDX")
				aCompDados[len(aCompDados),9] := oModelN7C:GetValue( "N7C_VLRCOM")
				aCompDados[len(aCompDados),14] := oModelN7C:GetValue( "N7C_TPCALC")
				aCompDados[len(aCompDados),15] := oModelN7C:GetValue( "N7C_ORDEM")
				aCompDados[len(aCompDados),17] := oModelN7C:GetValue( "N7C_TPPREC")
				aCompDados[len(aCompDados),18] := oModelN7C:GetValue( "N7C_REGRA")
			  	aCompDados[len(aCompDados),19] := iiF(oModelN7C:GetValue( "N7C_VISUAL") == "S", "0", "1")
			  	aCompDados[len(aCompDados),20] := oModelN7C:GetValue( "N7C_QTAFIX")
			  	aCompDados[len(aCompDados),21] := oModelN7C:GetValue( "N7C_ALTVLR")
			  	aCompDados[len(aCompDados),22] := oModelN7C:GetValue( "N7C_QTDFIX")
			  	aCompDados[len(aCompDados),23] := oModelN7C:GetValue( "N7C_VLRFIX")
			  	aCompDados[len(aCompDados),24] := oModelN7C:GetValue( "N7C_TIPORD")
			  	aCompDados[len(aCompDados),25] := oModelN7C:GetValue( "N7C_APLICA")
			nExt nX

			//abre a tela em modo visualizacao
			OGX701({cProduto,cCodSaf,nQtdNegoc,dDataIni,dDataFim,cMoedactr,cUMPreco,cUMProd,cTipFix,nQtdFixad,cTipoNgc}, aCompDados, .f.)

			FWModelActive(oModel, .t.) //tratamento para selecionar o model atual
		else
			if cTipoNgc == "1" //novo negócio
				//monta com os valores dos componentes atuais
				aCompDados := OGX700COM(cTp ,cProduto, cCodSaf, nQtdNegoc, dDataBase, dDataBase, dDatabase, cMoedactr, .f.  )//gatilha os componentes

				//remove componentes com regra
				aCompDados := OGX700RECG(aCompDados, oModel)

				//update valores dos componentes
				For nX := 1 to oModelN7C:Length()
				    oModelN7C:GoLine( nX )

				    //atualiza os valores
				    nPos = ASCAN(aCompDados, {|x| AllTrim(x[1]) == AllTrim(oModelN7C:GetValue("N7C_CODCOM")) }) //pesquisa pelo código do componente
				  	if nPos > 0
				  		aCompDados[nPos][6]  = oModelN7C:GetValue("N7C_TXCOTA")
				  		aCompDados[nPos][9]  = oModelN7C:GetValue("N7C_VLRCOM")
				  		aCompDados[nPos][20] = oModelN7C:GetValue("N7C_QTAFIX")
				  		aCompDados[nPos][24] = oModelN7C:GetValue("N7C_TIPORD")
				  		aCompDados[nPos][25] = oModelN7C:GetValue("N7C_APLICA")
				  	endif

				nExt nX
			else //fixação e outros
				For nX := 1 to oModelN7C:Length()
				    oModelN7C:GoLine( nX )

				    aAdd(aCompDados , Array(25))

				    //apropria o array conforme padrao OGX700
				    aCompDados[len(aCompDados),1] := oModelN7C:GetValue( "N7C_CODCOM")
					aCompDados[len(aCompDados),2] := oModelN7C:GetValue( "N7C_ITEMCO")
					aCompDados[len(aCompDados),3] := oModelN7C:GetValue( "N7C_CODIDX")
					aCompDados[len(aCompDados),4] := oModelN7C:GetValue( "N7C_DESCRI")
					aCompDados[len(aCompDados),5] := oModelN7C:GetValue( "N7C_MOEDCO")
					aCompDados[len(aCompDados),6] := oModelN7C:GetValue( "N7C_TXCOTA")
					aCompDados[len(aCompDados),7] := oModelN7C:GetValue( "N7C_UMCOM")
					aCompDados[len(aCompDados),8] := oModelN7C:GetValue( "N7C_VLRIDX")
					aCompDados[len(aCompDados),9] := oModelN7C:GetValue( "N7C_VLRCOM")
					aCompDados[len(aCompDados),14] := oModelN7C:GetValue( "N7C_TPCALC")
					aCompDados[len(aCompDados),15] := oModelN7C:GetValue( "N7C_ORDEM")
					aCompDados[len(aCompDados),17] := oModelN7C:GetValue( "N7C_TPPREC")
					aCompDados[len(aCompDados),18] := oModelN7C:GetValue( "N7C_REGRA")
				  	aCompDados[len(aCompDados),19] := iiF(oModelN7C:GetValue( "N7C_VISUAL") == "S", "0", "1")
				  	aCompDados[len(aCompDados),20] := oModelN7C:GetValue( "N7C_QTAFIX")
				  	aCompDados[len(aCompDados),21] := oModelN7C:GetValue( "N7C_ALTVLR")
				  	aCompDados[len(aCompDados),22] := oModelN7C:GetValue( "N7C_QTDFIX")
				  	aCompDados[len(aCompDados),23] := oModelN7C:GetValue( "N7C_VLRFIX")
				  	aCompDados[len(aCompDados),24] := oModelN7C:GetValue( "N7C_TIPORD")
				  	aCompDados[len(aCompDados),25] := oModelN7C:GetValue( "N7C_APLICA")
				nExt nX
			endif

			//monta passagem de parâmetro
			aRetorno := OGX701({cProduto,cCodSaf,nQtdNegoc,dDataIni,dDataFim,cMoedactr,cUMPreco,cUMProd,cTipFix,nQtdFixad,cTipoNgc}, aCompDados)

			FWModelActive(oModel, .t.) //tratamento para selecionar o model atual

			aCompDados := aRetorno[1] //repassa os valores

			//verifcia se é todos os componentes
			if aRetorno[2]
				//replica os valores em todas as cadencias
				while cX <= oModelN7A:Length()

				    oModelN7A:GoLine( cX )

				    //limpa os dados
				    fLstCompN7C(aCompDados, oModel, iif(oModel:GetOperation() ==  MODEL_OPERATION_INSERT, .t.,.f.))

				  	cX++
				endDo
			else
				//replcia os valor somente na cadencia atual
				fLstCompN7C(aCompDados, oModel, iif(oModel:GetOperation() ==  MODEL_OPERATION_INSERT, .t.,.f.))
			endif

			//insere os valores na tela de valor
			OGX700GTOT(oModel)

			oView:refresh() //refresh na view
		Endif
	else
		//para precificar é necessário ter os dados de quantidade e produto e safra
		Help( ,,"AJUDA",, STR0015, 1, 0 )
	endif

	SetKey( VK_F11, { || OGA700VK11() } ) //Cria o atalho na tecla F11

return(.t.)

/*{Protheus.doc} fLstCompN7C
Carga dos componentes
@author jean.schulze
@since 29/08/2017
@version undefined
@param aLstComp, array, descricao
@param oModel, object, descricao
@type function
*/
Static Function fLstCompN7C(aLstComp, oModel, lReset)
	Local nI        := 0
	Local oModelN7C := oModel:GetModel( "N7CUNICO" )
	Local oModelN7A := oModel:GetModel( "N7AUNICO" )
 	Local cMoedactr := oModel:GetValue( "N79UNICO","N79_MOEDA"  )
	Local c1aUM 	:= oModel:GetValue( "N79UNICO","N79_UM1PRO"  )
	Local cUmPrc 	:= oModel:GetValue( "N79UNICO","N79_UMPRC"  )
	Local cTipFix   := oModel:GetValue( "N79UNICO","N79_TIPFIX" )
	Local nPos      := 0

	/*Libera edição*/
	oModel:GetModel( "N7CUNICO" ):SetNoDelete( .f. )
	oModel:GetModel( "N7CUNICO" ):SetNoInsert( .f. )

	IF lReset //reseta os componentes
		oModelN7C:cleardata() // Limpa o Grid
		oModelN7C:InitLine()
	endif

	//Aplica os valores para cada cadência
	for nI:=1 to len(aLstComp)

		IF oModel:GetOperation() ==  MODEL_OPERATION_INSERT
			IF nI > 1
			  oModelN7C:AddLine()			   	
			EndIF
			oModelN7C:GoLine( oModelN7C:Length() )
			
			//verifica se ocorreu um erro
			if OGX700ERRO(oModel)
				return .f.
			endif
	
		else
			//trata o update
			if !oModelN7C:SeekLine( { {"N7C_CODCOM", aLstComp[nI][1]  } } ) //posiciona no componente
				oModelN7C:AddLine()			   	  
				oModelN7C:GoLine(oModelN7C:Length()) //posiciona na ultima linha

				//verifica se ocorreu um erro
				if OGX700ERRO(oModel)
					return .f.
				endif
				
			endif
		endif

		//load values
		oModelN7C:LoadValue( "N7C_STSLEG", OGX700LEG(aLstComp[nI][14]))
		oModelN7C:LoadValue( "N7C_CODCOM", aLstComp[nI][1])
		oModelN7C:LoadValue( "N7C_TPCALC", aLstComp[nI][14])
		oModelN7C:LoadValue( "N7C_ITEMCO" ,aLstComp[nI][2])
		oModelN7C:LoadValue( "N7C_CODIDX", aLstComp[nI][3])
		oModelN7C:LoadValue( "N7C_DESCRI", aLstComp[nI][4])
		oModelN7C:LoadValue( "N7C_MOEDA" , cMoedactr)
		oModelN7C:LoadValue( "N7C_TXCOTA", aLstComp[nI][6])
		oModelN7C:LoadValue( "N7C_MOEDCO", aLstComp[nI][5])
		oModelN7C:LoadValue( "N7C_DMOECO", AGRMVSIMB(aLstComp[nI][5]))
		oModelN7C:LoadValue( "N7C_UMCOM" , aLstComp[nI][7])
		oModelN7C:LoadValue( "N7C_VLRIDX", aLstComp[nI][8])
		oModelN7C:LoadValue( "N7C_VLRCOM", aLstComp[nI][9])
		oModelN7C:LoadValue( "N7C_QTAFIX", iif(cTipFix == "1",oModelN7A:GetValue("N7A_QTDINT"),aLstComp[nI][20]))
		oModelN7C:LoadValue( "N7C_UMPROD", c1aUM)
		oModelN7C:LoadValue( "N7C_UMPRC" , cUmPrc)
		oModelN7C:LoadValue( "N7C_TPPREC", aLstComp[nI][17])
		oModelN7C:LoadValue( "N7C_ORDEM",  aLstComp[nI][15])
		oModelN7C:LoadValue( "N7C_REGRA",  aLstComp[nI][18])
		oModelN7C:LoadValue( "N7C_VISUAL", iiF(aLstComp[nI][19] == "0", "S", "N"))
		oModelN7C:LoadValue( "N7C_ALTVLR", aLstComp[nI][21])
		oModelN7C:LoadValue( "N7C_QTDFIX", aLstComp[nI][22])
		oModelN7C:LoadValue( "N7C_VLRFIX", aLstComp[nI][23])
		oModelN7C:LoadValue( "N7C_TIPORD", aLstComp[nI][24])
		oModelN7C:LoadValue( "N7C_APLICA", aLstComp[nI][25])

		//calcula a linha
		OGX700LNCP(oModel:GetModel( "N7CUNICO" ),cUmPrc,c1aUM, iif(oModel:GetValue("N79UNICO","N79_TIPO") == "2" /*Fixação*/ .and. oModel:GetValue("N79UNICO","N79_FIXAC") == "1" /*Preço*/,.t.,.f.)) //aplica o valor total

	nExt nI

	//remove os inutilizados - somente update
	IF oModel:GetOperation() ==  MODEL_OPERATION_UPDATE
		for nI:=1 to oModelN7C:Length()
		    oModelN7C:GoLine( nI )
		    If ( nPos := aScan( aLstComp, { |x| AllTrim( x[1] ) == AllTrim( oModelN7C:GetValue("N7C_CODCOM") ) } ) ) = 0 //não tem no array o componente
		        oModelN7C:DeleteLine()
		    endif
		next nI
	endif

	//atualiza os campos totais
	OGX700CTPP(oModel)

	//posiciona na primeira linha - aplicação dos whens e outros
	if len(aLstComp) > 0
		oModelN7C:GoLine( 1 )
	endif

	//bloqueia edição
	oModel:GetModel( "N7CUNICO" ):SetNoDelete( .t. )
	oModel:GetModel( "N7CUNICO" ):SetNoInsert( .t. )

return(.t.)

/*{Protheus.doc} ValChkN7A
Valida as cadencias para remover os dados/ incluir
@author jean.schulze
@since 29/08/2017
@version undefined
@param oGrid, object, descricao
@param nLine, numeric, descricao
@param cAction, characters, descricao
@param cIDField, characters, descricao
@param xValue, , descricao
@param xCurrentValue, , descricao
@type function
*/
Static Function ValChkN7A(oGrid, nLine, cAction, cIDField, xValue, xCurrentValue)
	Local oModel    := oGrid:GetModel()
	Local lRet      := .t.
	Local oModelN7C := oModel:GetModel( "N7CUNICO" )
	Local oModelN7A := oModel:GetModel( "N7AUNICO" )
	Local aSaveLines  := FWSaveRows()
	Local cX        := 0

	If cAction == "SETVALUE" .and. ( ( oModelN7C:Length() <= 1 .and. empty(oModelN7C:GetValue("N7C_CODCOM")) ) .or.  oModelN7C:Length() < 1)  //só faz se não carregou para o componente

		//atualiza valores na variavel principal
		OGX700GTOT(oModel)

	ElseIf cAction == "DELETE" // Se a Ação for Delete

		/*Libera edição*/
		oModel:GetModel( "N7CUNICO" ):SetNoDelete( .f. )
		oModel:GetModel( "N7CUNICO" ):SetNoInsert( .f. )

		For cX := 1 to oModelN7C:Length()
		    oModelN7C:GoLine( cX )
		    oModelN7C:DeleteLine()
		next cX

		/*Bloqueia edição*/
		oModel:GetModel( "N7CUNICO" ):SetNoDelete( .t. )
		oModel:GetModel( "N7CUNICO" ):SetNoInsert( .t. )

		//atualiza valores na variavel principal
		OGX700GTOT(oModel)


	ElseIf cAction == "UNDELETE"

		/*Libera edição*/
		oModel:GetModel( "N7CUNICO" ):SetNoDelete( .f. )
		oModel:GetModel( "N7CUNICO" ):SetNoInsert( .f. )

		For cX := 1 to oModelN7C:Length()
		    oModelN7C:GoLine( cX )
		    oModelN7C:UnDeleteLine()
		next cX

		/*Bloqueia edição*/
		oModel:GetModel( "N7CUNICO" ):SetNoDelete( .t. )
		oModel:GetModel( "N7CUNICO" ):SetNoInsert( .t. )

		//atualiza valores na variavel principal
		OGX700GTOT(oModel, .t.)

	endif
	
	FWRestRows(aSaveLines)
		
return(lRet)

/*{Protheus.doc} ValChkN7C
Tratamento de dados da Negociação
@author jean.schulze
@since 08/11/2017
@version undefined
@param oGrid, object, descricao
@param nLine, numeric, descricao
@param cAction, characters, descricao
@param cIDField, characters, descricao
@param xValue, , descricao
@param xCurrentValue, , descricao
@type function
*/
Static Function ValChkN7C(oGrid, nLine, cAction, cIDField, xValue, xCurrentValue)
	Local oModel    := oGrid:GetModel()
	Local lRet      := .t.
	Local oModelN79 := oModel:GetModel( "N79UNICO" )
	Local oModelN7C := oModel:GetModel( "N7CUNICO" )

	If cAction == "SETVALUE" .and. oModelN79:GetValue("N79_APLCAD")
		
		if cIDField $ "N7C_QTAFIX|N7C_VLRCOM|N7C_TXCOTA|N7C_TIPORD"
			if !IsInCallStack("OGX700RPLI") .and. !IsInCallStack("OGX700RPLI") //matando a recursividade
				//atualiza valores na variavel principal
				OGX700RPLI(oModel, cIDField, xValue,  oModelN7C:GetValue("N7C_CODCOM"))
			endif
		endif
		
	endif

return(lRet)



/** {Protheus.doc} OGA700APVA
Função que Aprova o Negócio
@param  :   nIL
Retorno :  .t. ou .f. Indicando que o produto está ok.
@author :   Equipe Agroindustria
@since  :   02/10/2016
@Uso    :   SIGAAGR - Originação de Grãos
*/
Function OGA700APVA()
	
	Local aArea			:= GetArea()
	Local cPrxStatus 	:= ""
	Local cIniMsg 		:= ""
	Local oModel 		:= Nil
	Local lHedge	  	:= .F. // Verifica se algum componente da negociação possui hedge
	Local aAprova	  	:= {}  // Verifica aprovação de negócio e banking, através de parametros e o tipo de negócio
	Local lMulta		:= .F.
	
	If !(N79->N79_STATUS $ "1|2")
		Help( ,,"AJUDA",, STR0018, 1, 0 ) //"AJUDA"# "A Opção de Aprovação é somente para negócios com status 'Pendente' ou 'Trabalhando'"
		return(.F.)
	endif
	
	If N79->N79_STATUS == '1'
		cIniMsg := STR0025 + " - " // # "Aprovação de Negócio"
	ElseIf N79->N79_STATUS == '2'
		cIniMsg := STR0026 + " - " // # "Aprovação de Banking"
	EndIf
	
	oModel := FwLoadModel("OGA700")
	oModel:SetOperation(MODEL_OPERATION_UPDATE)
	
	If oModel:Activate()
		lHedge	  := OGA700HDG(oModel) // Verifica se algum componente da negociação possui hedge
		aAprova	  := OGA700LAPR(oModel) // Verifica aprovação de negócio e banking, através de parametros e o tipo de negócio
		lMulta	  := OGA700CPMU(oModel, '3') // Verifica se nos componentes o mesmo possui multa para geração de pedido de compra
		
		If AGRGRAVAHIS(STR0019,"N79",N79->N79_FILIAL+N79->N79_CODNGC+N79->N79_VERSAO+N79->N79_TIPO,"A", , cIniMsg) = 1		
			If oModel:GetValue("N79UNICO", "N79_TIPO") == "3" .AND. oModel:GetValue("N79UNICO", "N79_STATUS") == "1" .AND. lMulta
				cPrxStatus := "5" // Pedido em aprovação
			ElseIf N79->N79_STATUS == '1' .AND. aAprova[1][2] .AND. lHedge // Se atendeu os parametros de banking e possui hedge
				cPrxStatus := "2" // Trabalhando
			Else
				cPrxStatus := "3" // Finalizado
			EndIf
			
			oModel:SetValue("N79UNICO","N79_STATUS", cPrxStatus)
			
			If oModel:VldData()  // Valida o Model
				oModel:CommitData() // Realiza o commit
				oModel:DeActivate() // Desativa o model
				oModel:Destroy() // Destroi o objeto do model
			EndIf	
		endif
	EndIf
	
	RestArea(aArea)
	
return(.t.)

/*{Protheus.doc} OGA700REPR
Reprovar negócio
@author jean.schulze
@since 31/10/2017
@version undefined
@type function
*/
Function OGA700REPR()
	Local aArea	  := GetArea()
	Local cIniMsg := ""
	
	If !(N79->N79_STATUS $ "1|2")
		Help( ,,"AJUDA",, "A Opção de Reprovação é somente para negócios com status 'Pendente' ou 'Trabalhando'", 1, 0 ) //"AJUDA"# "A Opção de Reprovação é somente para negócios com status 'Pendente' ou 'Trabalhando'"
		return(.F.)
	endif
	
	If N79->N79_STATUS == '1'
		cIniMsg := "Reprovação de Negócio" + " - " // # "Reprovação de Negócio"
	ElseIf N79->N79_STATUS == '2'
		cIniMsg := "Reprovação de Banking" + " - " // # "Reprovação de Banking"
	EndIf
	
	BEGIN TRANSACTION
		If AGRGRAVAHIS("Informe o motivo da reprovação","N79",N79->N79_FILIAL+N79->N79_CODNGC+N79->N79_VERSAO+N79->N79_TIPO,"R", , cIniMsg) = 1	
			If N79->N79_STATUS == '2' .AND. N79->N79_TIPO == '3'
				If !OGX700CPED(N79->N79_FILIAL, N79->N79_CODNGC, N79->N79_VERSAO)
					DisarmTransaction() // Em caso de erro ao excluir o pedido, desarma a transação não gravando o histórico
					Return .F.
				EndIf
			EndIf
			
			RECLOCK("N79", .F.)
				N79->N79_STATUS := "4" //cancelado
			MSUNLOCK()	
		EndIf
	END TRANSACTION
	
	RestArea(aArea)
	
return(.t.)  

/*{Protheus.doc} fDadosNegc
Obtem os dados para fixação
@author jean.schulze
@since 25/09/2017
@version undefined
@param oModel, object, descricao
@param cFilNgc, characters, descricao
@param cCodNgc, characters, descricao
@param cVersao, characters, descricao
@param cCodCad, characters, descricao
@type function
*/
Static Function fDadosNegc(oModel, cFilNgc, cCodNgc, cVersao, cCodCad, cTipo) //obtem os dados do negócio para criação
	Local oModelN79  := oModel:GetModel("N79UNICO")
	Local oModelN7A  := oModel:GetModel("N7AUNICO")
	Local oModelN7C  := oModel:GetModel("N7CUNICO")
	Local oStruN79   := FWFormStruct( 1, "N79", { |x| !ALLTRIM(x) $ 	'N79_CODNGC, N79_VERSAO, N79_STATUS, N79_TIPO, N79_DATA, N79_QTDNGC, N79_TIPFIX, N79_VALOR, N79_VLRUNI, N79_USERNG, N79_FIXAC, N79_DTMULT, N79_APLCAD'} ) //campos que não queremos que sejam copiados
	Local oStruN7A   := FWFormStruct( 1, "N7A", { |x| !ALLTRIM(x) $ 	'N7A_CODNGC, N7A_VERSAO, N7A_QTDINT, N7A_USOFIX'} ) //campos que não queremos que sejam copiados
	Local oStruN7C   := FWFormStruct( 1, "N7C", { |x| !ALLTRIM(x) $ 	'N7C_CODNGC, N7C_VERSAO, N7C_CODCAD, N7C_NUMPED'} ) //campos que não queremos que sejam copiados
	Local nA         := 0
	Local aQtdVinc   := {}
	Local nQtdCadPrc := 0
	Local nQtdPrcNgc := 0
	Local aCompDados := {}

	Private cAliasN79 := GetNextAlias()
	Private cAliasN7A := GetNextAlias()
	Private cAliasN7C := GetNextAlias()

	//reset permissão add
	oModel:GetModel( "N7CUNICO" ):SetNoInsert( .f. )
	oModel:GetModel( "N7CUNICO" ):SetNoDelete( .f. )

	
	//consulta os dados do Negócio - não se trata de uma cópia literal - tratado -- colocar a quantidade do contrato - adiçoes superiores
	BeginSql Alias cAliasN79

		SELECT N79.*
		   FROM %Table:N79% N79
		 WHERE N79.%notDel%
		   AND N79_FILIAL = %exp:cFilNgc%
		   AND N79_CODNGC = %exp:cCodNgc%
		   AND N79_VERSAO = %exp:cVersao%

	EndSQL

	DbselectArea( cAliasN79 )
	DbGoTop()
	if ( cAliasN79 )->( !Eof() )
		//informa os dados do negócio originador
		For nA:=1 to Len(oStruN79:aFields)
			if !oStruN79:GetProperty(oStruN79:aFields[nA][3], MODEL_FIELD_VIRTUAL) .and. oStruN79:GetProperty(oStruN79:aFields[nA][3], MODEL_FIELD_TIPO) <> "M" .and. !empty(&("( cAliasN79 )->"+oStruN79:aFields[nA][3]))
				oModelN79:SetValue(oStruN79:aFields[nA][3], iif(oStruN79:GetProperty(oStruN79:aFields[nA][3], MODEL_FIELD_TIPO)  <> "D",  &("( cAliasN79 )->"+oStruN79:aFields[nA][3]), StoD( &("( cAliasN79 )->"+oStruN79:aFields[nA][3])) ) )
			endif
		next nA++
	endif
	
	//atualiza os campos do complete do contrato
	DbselectArea( "NJR" )
	NJR->(DbGoTop())
	NJR->(DbSetOrder(1)) //Filial+Codtr
	if NJR->(DbSeek(oModelN79:GetValue("N79_FILIAL")+oModelN79:GetValue("N79_CODCTR")))  
		//vamos atualizar alguns dados do contrato
		oModelN79:SetValue("N79_TESEST", alltrim(NJR->NJR_TESEST))
		oModelN79:SetValue("N79_DESCTR", alltrim(NJR->NJR_DESCRI))
		oModelN79:SetValue("N79_CODENT", alltrim(NJR->NJR_CODENT))
		oModelN79:SetValue("N79_LOJENT", alltrim(NJR->NJR_LOJENT))
		oModelN79:SetValue("N79_CODOPE", alltrim(NJR->NJR_CODOPE))
		oModelN79:SetValue("N79_MODAL" , alltrim(NJR->NJR_MODAL))		
	endif				
	
	//verifica se ocorreu um erro
	if OGX700ERRO(oModel)
		return .f.
	endif
	
	//consulta as cadencias
	BeginSql Alias cAliasN7A

		SELECT N7A.*
		  FROM %Table:N7A% N7A
		 WHERE N7A.%notDel%
		   AND N7A_FILIAL = %exp:(cAliasN79)->N79_FILIAL%
		   AND N7A_CODNGC = %exp:(cAliasN79)->N79_CODNGC%
		   AND N7A_VERSAO = %exp:(cAliasN79)->N79_VERSAO%
		 ORDER BY N7A_CODCAD

	EndSQL

	DbselectArea( cAliasN7A )
	DbGoTop()
	while ( cAliasN7A )->( !Eof() )

		//apropria os valores
		For nA:=1 to Len(oStruN7A:aFields)
			if !oStruN7A:GetProperty(oStruN7A:aFields[nA][3], MODEL_FIELD_VIRTUAL) .and. oStruN7A:GetProperty(oStruN7A:aFields[nA][3], MODEL_FIELD_TIPO) <> "M" .and. !empty(&("( cAliasN7A )->"+oStruN7A:aFields[nA][3]))
				if !empty(&("( cAliasN7A )->"+oStruN7A:aFields[nA][3]))
					oModelN7A:SetValue(oStruN7A:aFields[nA][3],  IIF(oStruN7A:GetProperty(oStruN7A:aFields[nA][3], MODEL_FIELD_TIPO) <> "D", &("( cAliasN7A )->"+oStruN7A:aFields[nA][3]), StoD(&("( cAliasN7A )->"+oStruN7A:aFields[nA][3]))))
				endif
			endif
		next nA++
		
		//verifica se o campo deve vir selecionado
		if empty(cCodCadFix) .or. alltrim(cCodCadFix) == alltrim((cAliasN7A)->N7A_CODCAD) //selecionado
			oModelN7A:SetValue("N7A_USOFIX", "LBOK" )
		else //não selecionado
			oModelN7A:SetValue("N7A_USOFIX", "LBNO")
		endif	
		
		//Campo virtual para gravar o N7A_MESBOL e N7A_MESANO
		oModelN7A:SetValue("N7A_VMESAN", AGRMESANO( (cAliasN7A)->N7A_MESANO, 1 ) )
		
		//busca a quantidade a ser fixada de preço
		if cTipo == "1" //fixacao 
			if oModelN7A:GetValue("N7A_USOFIX") <>  "LBNO"
				nQtdCadPrc := OGX700TNN8((cAliasN79)->N79_FILIAL, (cAliasN79)->N79_CODCTR, (cAliasN7A)->N7A_CODCAD)
				nQtdPrcNgc += nQtdCadPrc
				oModelN7A:SetValue("N7A_QTDINT", ( cAliasN7A )->N7A_QTDINT - nQtdCadPrc)
				oModelN7A:SetValue("N7A_QTDFIX", nQtdCadPrc) //quantidade de preço fixado	
				
				if oModelN7A:GetValue("N7A_QTDINT") == 0
					oModelN7A:SetValue("N7A_USOFIX", "LBNO")
				endif 	
			else
				nQtdPrcNgc += ( cAliasN7A )->N7A_QTDINT //reset no valor. 
			endif						
		else //verfica a quantidade de saldo cancelamento
			if ( cAliasN79 )->N79_FIXAC == "1" //preço
				nQtdCadPrc := OGX700SLDP((cAliasN79)->N79_FILIAL, (cAliasN79)->N79_CODNGC, (cAliasN79)->N79_VERSAO, (cAliasN7A)->N7A_CODCAD)
			    nQtdPrcNgc += nQtdCadPrc
				oModelN7A:SetValue("N7A_QTDINT", nQtdCadPrc )
				
				if oModelN7A:GetValue("N7A_QTDINT") == 0
					oModelN7A:SetValue("N7A_USOFIX", "LBNO")
				endif 					
			else
				oModelN7A:SetValue("N7A_QTDINT", ( cAliasN7A )->N7A_QTDINT )
				if ( cAliasN7A )->N7A_USOFIX == "LBNO"
					oModelN7A:SetValue("N7A_USOFIX", "LBNO")
				endif
			endif			
		endif
		
		//verifica se ocorreu um erro
		if OGX700ERRO(oModel)
			return .f.
		endif
			
		//consulta os componentes - verifica o tipo de fixação(preço componente) - verifcar a atela do datasul
		BeginSql Alias cAliasN7C

			SELECT N7C.*
			  FROM %Table:N7C% N7C
			 WHERE N7C.%notDel%
			   AND N7C_FILIAL = %exp:(cAliasN79)->N79_FILIAL%
			   AND N7C_CODNGC = %exp:(cAliasN79)->N79_CODNGC%
			   AND N7C_VERSAO = %exp:(cAliasN79)->N79_VERSAO%
			   AND N7C_CODCAD = %exp:(cAliasN7A)->N7A_CODCAD%
			 ORDER BY N7C_ORDEM

		EndSQL

		DbselectArea( cAliasN7C )
		DbGoTop()
		while ( cAliasN7C )->( !Eof() )

			//apropria os valores
			For nA:=1 to Len(oStruN7C:aFields)
				if !oStruN7C:GetProperty(oStruN7C:aFields[nA][3], MODEL_FIELD_VIRTUAL) .and. oStruN7C:GetProperty(oStruN7C:aFields[nA][3], MODEL_FIELD_TIPO) <> "M" .and. !empty(&("( cAliasN7C )->"+oStruN7C:aFields[nA][3]))
					oModelN7C:LoadValue(oStruN7C:aFields[nA][3],  &("( cAliasN7C )->"+oStruN7C:aFields[nA][3]) )					
				endif
			next nA++

			//apropria a descrição
			oModelN7C:LoadValue("N7C_DESCRI", ALLTRIM(POSICIONE("NK7",1,XFILIAL("NK7")+( cAliasN7C )->N7C_CODCOM,"NK7_DESABR")) )

			//Descricao da moeda
			oModelN7C:LoadValue( "N7C_DMOECO", AGRMVSIMB(( cAliasN7C )->N7C_MOEDCO  ))
			
			if cTipo == "1" //fixacao 
				//pega a quantidade a vincular
				aQtdVinc := OGX700TN7M((cAliasN79)->N79_FILIAL, (cAliasN79)->N79_CODCTR, (cAliasN7A)->N7A_CODCAD, (cAliasN7C)->N7C_CODCOM)
	
				oModelN7C:LoadValue("N7C_VLRFIX",  aQtdVinc[1] ) //valor fix
				oModelN7C:LoadValue("N7C_QTDFIX",  aQtdVinc[2] ) //qtd fix
				
				if oModelN7A:GetValue("N7A_USOFIX") <>  "LBNO"
					//atualiza a quantidade disponivel
					oModelN7C:LoadValue("N7C_QTAFIX", oModelN7A:GetValue("N7A_QTDINT") - aQtdVinc[2] ) //qtd fix
				endif
			else
				if ( cAliasN79 )->N79_FIXAC == "1" //preço
					oModelN7C:LoadValue("N7C_QTAFIX",  oModelN7A:GetValue("N7A_QTDINT")) //qtd fix
				else
					oModelN7C:LoadValue("N7C_QTAFIX",  OGX700SLDC((cAliasN79)->N79_FILIAL, (cAliasN79)->N79_CODNGC, (cAliasN79)->N79_VERSAO, (cAliasN7A)->N7A_CODCAD, (cAliasN7C)->N7C_CODCOM )) //qtd fix
				endif
				
			endif

			//devido a atualização da quantidade, o valor total do componente precisa ser atualizado.
			OGX700LNCP(oModelN7C, oModelN79:GetValue("N79_UMPRC"), oModelN79:GetValue("N79_UM1PRO"),  iif(oModelN79:GetValue("N79_TIPO") == "2" /*Fixação*/ .and. oModelN79:GetValue("N79_FIXAC") == "1" /*Preço*/,.t.,.f.)) //aplica o valor total
			
			( cAliasN7C )->( dbSkip() )

			if ( cAliasN7C )->( !Eof() ) //ainda vai ter registros
			   oModelN7C:AddLine()			   	 
			   oModelN7C:GoLine(oModelN7C:Length())
			endif

		Enddo
		
		if cTipo == "2" //cancelamento
			//busca os componentes de multa
			aCompDados := OGX700COM( iif(oModelN79:GetValue("N79_OPENGC" ) == "1" /*Compra*/, "C", "V") ,oModelN79:GetValue("N79_CODPRO" ), oModelN79:GetValue("N79_CODSAF" ), oModelN7A:GetValue("N7A_QTDINT"), dDataBase, dDataBase, dDatabase,  oModelN79:GetValue( "N79_MOEDA"  ), .t.  )//gatilha os componentes
			
			//remove componentes com regra
			aCompDados := OGX700RECG(aCompDados, oModel)
			
			if len(aCompDados) > 0 //add linha 
				oModelN7C:AddLine()			   	 
				oModelN7C:GoLine(oModelN7C:Length())
			endif
			
			//insere o campo de multa
			fLstCompN7C(aCompDados, oModel, .f.) //sem reset de componente	
			
			//reset
			oModel:GetModel( "N7CUNICO" ):SetNoDelete( .f. )
			oModel:GetModel( "N7CUNICO" ):SetNoInsert( .f. )				
		endif
		
		//verifica se ocorreu um erro
		if OGX700ERRO(oModel)
			return .f.
		endif
		
		( cAliasN7A )->( dbSkip() ) //próximo registro

		if ( cAliasN7A )->( !Eof() ) //ainda vai ter registros
		   oModelN7A:AddLine()
		   oModelN7A:GoLine(oModelN7A:Length())
		endif

		( cAliasN7C )->( dbCloseArea() )
	Enddo
	
	if cTipo == "1" //fixacao 
		//coloca a quantidade de fixação total
		oModelN79:SetValue("N79_QTDNGC", ( cAliasN79 )->N79_QTDNGC - nQtdPrcNgc )
	else
		if ( cAliasN79 )->N79_FIXAC == "1" //preço
			oModelN79:LoadValue("N79_QTDNGC", nQtdPrcNgc )
		else
			oModelN79:LoadValue("N79_QTDNGC", ( cAliasN79 )->N79_QTDNGC )				
		endif	
		oModelN79:LoadValue("N79_FIXAC" , ( cAliasN79 )->N79_FIXAC)	
	endif
	
	//atualiza valores na variavel principal
	OGX700GTOT(oModel)
	
	//reset close area
	( cAliasN7A )->( dbCloseArea() )
	( cAliasN79 )->( dbCloseArea() )
	
	//verifica se ocorreu um erro
	if OGX700ERRO(oModel)
		return .f.
	endif
	
	//posiciona na cadencia selecionada
	if empty(cCodCadFix)
		 oModelN7A:SeekLine( { {"N7A_CODCAD", cCodCadFix } } ) 
	else
		oModelN7A:GoLine(1) //mandamos para a primeira linha
		oModelN7A:SeekLine( { {"N7A_USOFIX", "LBOK" } } )  //posiciona na primeira cadencia disponível
	endif 
	
	//posiciona no primeiro registro de compoente
	oModelN7C:GoLine(1) 
	
	//reset permissão add
	oModel:GetModel( "N7CUNICO" ):SetNoInsert( .t. )
	oModel:GetModel( "N7CUNICO" ):SetNoDelete( .t. )

return(.t.)


/*{Protheus.doc} OGA700VK11
Função do botão F12 ou ativação do modelo
Exibe todos os componentes? 1= SIM/2= NÃO

@author 	ana.olegini
@since 		17/08/2017
@param 		cPergunta, characters, Informa qual pergunte(SX1) mostrar no botão F12
@return 	lRetorno,  logico, Retorno logico .T. ou .F.
*/
Static Function OGA700VK11()
	Local oView 	:= FwViewActive()
	Local lRetorno 	:= .T.

	//chama a tela de precificacao
	fOpen701(oView)

Return(lRetorno)

/*{Protheus.doc} OGA700VDUM
Função para validação da unidade de medida de preço cadastrada
na aba de Agro de complemento de produto
X3_VALID = N79_CODPRO

@author 	ana.olegini
@since 		28/08/2017
@param 		cProduto,	caractere,	Código do Produto
@return 	lRetorno,	logico, 	Retorno logico .T. ou .F.
*/
Function OGA700VDUM(cProduto, cTabela)
	Local lRetorno 	:= .T.
	Local lAlgodao  := .F.
	Local cUMPRC	:= AgrUmPrc(cProduto)	//Função do fonte AGRXFUN1.PRW
	Local cX        := 0

	//*Verifica se produto é algodão
	If AGRTPALGOD(cProduto)
		If ! EMPTY(cTabela)
			//Limpa tabela em tempo de execução.
			M->N79_TABELA := ""
		EndIf
		lAlgodao := .T.
	EndIf

	//Se Unidade Medida for vazia - valida
	If Empty(cUMPRC)
		Help( , , "Ajuda", , STR0020, 1, 0 ) //"AJUDA"###"Produto nao possui UM.Preço."
		lRetorno := .F.
	EndIf

	If lRetorno .AND. ! lAlgodao
		lRetorno := OGA700VDTA(cProduto, cTabela)
	EndIf

Return(lRetorno)

/*{Protheus.doc} OGA700VDTA
Função para validação da tabela de classificação de acordo com o produto
X3_VALID = N79_TABELA

@author 	ana.olegini
@since 		28/08/2017
@param 		cProduto,	caractere,	Código do Produto
@param 		cTabela,	caractere,	Código da Tabela de Classificação
@return 	lRetorno,	logico, 	Retorno logico .T. ou .F.
*/
Function OGA700VDTA(cProduto, cTabela)
	Local lRetorno  := .T.
	Local lAlgodao  := .F.

	If AGRTPALGOD(cProduto)
		lAlgodao := .T.
	EndIf

	If !lAlgodao
		//Se cTabela não for vazio
		IF !Empty(cTabela)									//Ini 1
			//*Tabela de Descontos
			dbSelectArea( "NNI" )
			//**NNI_FILIAL+NNI_CODIGO
			dbSetOrder( 1 )
			If dbSeek( xFilial( "NNI" ) + cTabela )			//Ini 2
				//Se cProduto não for vazio
				If !Empty(cProduto)              			//Ini 3

					//Verifica se produto é igual o da tabela informada (cTabela)
					If NNI->( NNI_CODPRO ) <> cProduto
						//Se produto não for vazio - valida tabela divergente do produto
						If !Empty(cProduto)
							Help( , , "AJUDA", , STR0021, 1, 0 )	//"AJUDA"###"Tabela nao cadastrada para este produto."
							lRetorno := .F.
						//Se produto for vazio - valida produto sem tabela cadastrada
						ElseIf Empty(cProduto)
							Help( , , "AJUDA", , STR0022, 1, 0 ) 	//"AJUDA"###"Informar produto compatível com a tabela selecionada."
							lRetorno := .F.
							Return( lRetorno )
						EndIf
					EndIf

					//Valida se a tabela não possui data inicial ou data final menor que a data base
					If ( NNI->( NNI_DATINI ) > dDataBase .Or. NNI->( NNI_DATFIM ) < dDataBase )
						Help( , , "AJUDA", , STR0023, 1, 0 )    //"AJUDA"###"Tabela fora da validade."
						lRetorno := .F.
					EndIf
				EndIf	//Fim 3
			EndIf	//Fim 2


		EndIF	//Fim 1
	EndIF //lAlgodao
Return( lRetorno )

/*{Protheus.doc} LoadN7C
@author Jonisson.Henckel
@since 22/09/2017
@version 1.0
@return ${return}, ${return_description}
@param oGrid, object, descricao
@type function
*/
Static Function LoadN7C(oGrid)
	Local nOperacao := oGrid:GetModel():GetOperation()
	Local aStruct := oGrid:oFormModelStruct:GetFields()
	Local nAt := 0
	Local aRet := {}

	If nOperacao <> MODEL_OPERATION_INSERT

		aRet := FormLoadGrid( oGrid )

		// Ordena crescente pela sequencia
		If ( nAt := aScan( aStruct, { |aX| aX[MODEL_FIELD_IDFIELD] == 'N7C_ORDEM' } ) ) > 0
			aSort( aRet,,, { |aX,aY| aX[2][nAt] < aY[2][nAt] } )
		EndIf

	EndIf

Return aRet

/*{Protheus.doc} OGA700MOE
//Função responsável por alterar as labels em
tempo de execução da grid de componentes, nas colunas de
Vlr. Um Preço e Vlr. Um Prod.
@author roney.maia
@since 09/10/2017
@version 1.0
@param oView, object, Objeto View
@param cIDView, characters, View no qual o campo pertence
@param cField, characters, Nome do campo que chamou a ação
@param xValue, , Valor presente no campo
@type function
*/
Function OGA700MOE(oView, cIDView, cField, xValue)

	Local aArea		:= GetArea()
	Local oViewN7C	:= oView:GetViewObj("VIEW_N7C")[3]
	Local oModelN79	:= oView:GetModel():GetModel("N79UNICO")
	Local aClnDfCol := aClone(oViewN7C:oBrowse:aDefaultColumns) // Obtem e clona o array de colunas default
	Local aClnCol 	:= aClone(oViewN7C:oBrowse:aColumns) // Obtem e clona o array de colunas principais
	Local cUMPRC	:= ""
	Local cMoeda	:= ""
	Local cUMProd	:= ""
	Local nIt		:= 0

	If cField == "N79_CODPRO"
		cUMPRC	:= oModelN79:GetValue("N79_UMPRC") // Obtem a unidade de medida de preço
		cUMProd := oModelN79:GetValue("N79_UM1PRO") // Obtem a unidade de medida do produto
		cMoeda	:= AGRMVSIMB(oModelN79:GetValue("N79_MOEDA")) // Obtém o nome da moeda
	ElseIf cField == "N79_MOEDA" .AND. ! Empty(oModelN79:GetValue("N79_CODPRO"))
		cUMPRC	:= oModelN79:GetValue("N79_UMPRC")	// Obtem a unidade de medida de preço
		cUMProd := oModelN79:GetValue("N79_UM1PRO") // Obtem a unidade de medida do produto
		cMoeda	:= AGRMVSIMB(xValue) // Obtém o nome da moeda
	EndIf

	If !Empty(cUMPRC)

		For nIt := 1 To Len(aClnDfCol) // O array é composto por colunas de objetos FwBrwColumn, a iteração procura e altera os titulos conforme a moeda e um
			If aClnDfCol[nIt]:GetId() == "N7C_VLRUN1"
				aClnDfCol[nIt]:SetTitle(cMoeda + " / " + cUMPRC)
			ElseIf aClnDfCol[nIt]:GetId() == "N7C_VLRUN2"
				aClnDfCol[nIt]:SetTitle(cMoeda + " / " + cUMProd)
			EndIf
		Next nIt

		oViewN7C:oBrowse:aDefaultColumns := aClnDfCol // Atribui o array alterado ao browse

		For nIt := 1 To Len(aClnCol) // O array é composto por colunas de objetos FwBrwColumn, a iteração procura e altera os titulos conforme a moeda e um
			If aClnCol[nIt]:GetId() == "N7C_VLRUN1"
				aClnCol[nIt]:SetTitle(cMoeda + " / " + cUMPRC)
			ElseIf aClnCol[nIt]:GetId() == "N7C_VLRUN2"
				aClnCol[nIt]:SetTitle(cMoeda + " / " + cUMProd)
			EndIf
		Next nIt

		oViewN7C:oBrowse:aColumns := aClnCol

		oViewN7C:oBrowse:UpdateBrowse() // Atualiza o browse interno da grid mvc em tempo de execução

		oViewN7C:DeActivate(.T.) // Desativa a view em modo de refresh
		oViewN7C:Activate() // Ativa a view

		RestArea(aArea)
	EndIf

Return

/*{Protheus.doc} OGA700HDG
//Verifica se os componentes possuem Hedge.
@author roney.maia
@since 24/10/2017
@version 1.0
@return ${return}, ${.T. - Possui Hedge, .F. - Não possui Hedge}
@param aCompsFix, array, oModel da rotina OGA700
@type function
*/
Function OGA700HDG(oModel)

	Local aArea		:= GetArea()
	Local lRet 		:= .F.
	Local cQuery 	:= ""
	Local cTmpAlias := GetNextAlias()
	Local oModelN7C	:= oModel:GetModel("N7CUNICO")
	Local oModelN7A	:= oModel:GetModel("N7AUNICO")
	Local aCompsFix	:= {}
	Local nIt		:= 0
	Local nX		:= 0
	
	For nX	:= 1 To oModelN7A:Length() // Percorre as cadencias		
		oModelN7A:GoLine(nX)
		If !oModelN7A:IsDeleted() .AND. oModelN7A:GetValue("N7A_USOFIX") != "LBNO"
			For nIt := 1 To oModelN7C:Length() // Percorre os componentes
				If oModelN7C:GetValue("N7C_QTAFIX", nIt) > 0
					aAdd(aCompsFix, oModelN7C:GetValue("N7C_CODCOM", nIt))
				EndIf
			Next nIt
		EndIf		
	Next nX
	
	If !Empty(aCompsFix)
		cQuery := "SELECT NK7_CODCOM FROM "+ RetSqlName('NK7') + " NK7TMP"
		
		cQuery += " WHERE NK7TMP.D_E_L_E_T_ <> '*'"
		cQuery += " AND NK7TMP.NK7_FILIAL = '"+ FwXFilial("NK7") +"'"
		cQuery += " AND NK7TMP.NK7_HEDGE = '1'  AND ("
		
		For nIt := 1 To Len(aCompsFix)
			cQuery += " NK7TMP.NK7_CODCOM = '" + AllTrim(aCompsFix[nIt]) + "' OR "
		Next nIt
		
		cQuery := SubStr(cQuery, 0, Len(cQuery) - 3) // Remove o OR
		cQuery += ")"
		cQuery := ChangeQuery( cQuery )
	
		If Select(cTmpAlias) != 0
			(cTmpAlias)->(dbCloseArea())
		EndIf
	
		dbUseArea(.T.,"TOPCONN",TCGenQry(,,cQuery),cTmpAlias,.T.,.T.)
	
		If !(cTmpAlias)->(Eof())
			lRet := .T.
		EndIf
		
		(cTmpAlias)->(dbCloseArea())
	EndIf
 
    RestArea(aArea)
	
Return lRet

/*{Protheus.doc} OGA700LAPR
//Função que verifica os parametros de aprovação e banking.
@author roney.maia
@since 25/10/2017
@version 1.0
@return ${return}, ${Array contendo aRet[1][1] = Aprovação, aRet[1][2] = Aprovação Banking}
@param oModel, object, Objeto model ativo da rotina OGA700
@type function
*/
Function OGA700LAPR(oModel)

	Local aAprovacao  	:= SuperGetMV("MV_AGRO003",.F., "") //necessidade de aprovar o negócio
	Local lAprNewNgc  	:= .F. // Variável que define se passará pela aprovação de um novo negócio
	Local lAprFix	  	:= .F. // Variável que define se passará pela aprovação de uma fixação
	Local lAprCanc    	:= .F. // Variável que define se passará pela aprovação de um cancelamento
	Local aAprovBank  	:= SuperGetMV("MV_AGRO006",.F., "") //necessidade de aprovar o negócio via banking
	Local lAprNNgcBk  	:= .F. // Variável que define se passará pela aprovação de banking em um novo negócio
	Local lAprFixBk	  	:= .F. // Variável que define se passará pela aprovação de banking em uma fixação
	Local lAprCancBk  	:= .F. // Variável que define se passará pela aprovação de banking em um cancelamento
	Local cTipo	 	  	:= oModel:GetModel("N79UNICO"):GetValue("N79_TIPO") // Tipo de negócio
	Local nIt		 	:= 0
	Local aRet 		  	:= {} 
	
	If !Empty(aAprovacao) // Verifica o parametro dos tipos de aprovações do negócio
		aAprovacao := Separa(aAprovacao, ";")
		For nIt := 1 To Len(aAprovacao)
			If AllTrim(aAprovacao[nIt]) == '1' // Requer aprovação para o Novo Negócio
				lAprNewNgc := Iif(AllTrim(cTipo) == '1', .T., .F.) // Verifica o tipo de nogócio
			ElseIf AllTrim(aAprovacao[nIt]) == '2' // Requer aprovação para a Fixação
				lAprFix := Iif(AllTrim(cTipo) == '2', .T., .F.)
			ElseIf AllTrim(aAprovacao[nIt]) == '3' // Requer aprovação para o Cancelamento
				lAprCanc := Iif(AllTrim(cTipo) == '3', .T., .F.)
			EndIf
		Next nIt
	EndIf
	
	If !Empty(aAprovBank) // Verifica o parametro dos tipos de aprovações do negócio
		aAprovBank := Separa(aAprovBank, ";")
		For nIt := 1 To Len(aAprovBank)
			If AllTrim(aAprovBank[nIt]) == '1' // Requer aprovação para o Novo Negócio
				lAprNNgcBk := Iif(AllTrim(cTipo) == '1', .T., .F.) // Verifica o tipo de nogócio
			ElseIf AllTrim(aAprovBank[nIt]) == '2' // Requer aprovação para a Fixação
				lAprFixBk := Iif(AllTrim(cTipo) == '2', .T., .F.)
			ElseIf AllTrim(aAprovBank[nIt]) == '3' // Requer aprovação para o Cancelamento
				lAprCancBk := Iif(AllTrim(cTipo) == '3', .T., .F.)
			EndIf
		Next nIt
	EndIf
	
	aAdd(aRet, {(lAprNewNgc .or. lAprFix .or. lAprCanc), (lAprNNgcBk .OR. lAprFixBk .OR. lAprCancBk)}) // adiciona a aprovação que atendeu as validações
		
Return aRet

/*{Protheus.doc} OGA700VLMA
//Função responsável por validar o mes/ano da bolsa. 
Tem que ser maior ou igual ao inicio da cadência
@author marcelo.ferrari
@since 24/10/2017
@version 1.0
@param cOrig , Char , Indica o campo de origem (N7A_MESBOL ou N7A_VMESAN)
@type function
*/
Function OGA700VLMA(cOrig)
	Local aArea		:= GetArea()
	Local lRet      := .F.
	Local oModel    := FwModelActive()
	Local oModelN7A	:= oModel:GetModel("N7AUNICO")
	Local cMesBol   := oModelN7A:GetValue("N7A_MESBOL")
	Local cVMesBol  := oModelN7A:GetValue("N7A_VMESAN")
	Local dIniCad   := oModelN7A:GetValue("N7A_DATINI")
	Local cMesEmb   := oModelN7A:GetValue("N7A_MESEMB")
	Local dFimCad   := oModelN7A:GetValue("N7A_DATFIM")
	Local cMesEmbN	:= ""

	If cOrig == 1
	   If !Empty(cMesBol)
	      lRet := cMesBol >= AnoMes(dIniCad) 
	   EndIf
	ElseIf cOrig == 3 
		If !Empty(cMesEmb)
			cMesEmbN := AGRMesAno(cMesEmb, 1)
			If Alltrim(cMesEmbN) == "000000" .OR. !(cMesEmbN == cMesEmb)
				Help( , , "Ajuda", , "A data informada deve seguir o modelo de mês/ano. Exemplo: mm/aaaa.", 1, 0 ) //"AJUDA"###"
				RestArea(aArea)
				Return .F.
			ElseIf AGRMesAno(cMesEmbN, 2) < AnoMes(dFimCad)
				Help( , , "Ajuda", , "O mês de embarque informado é inferior a data final da cadência.", 1, 0 ) //"AJUDA"###"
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
	   Help(" ",1,"N7A_VMESAN") //Help do campo N7A_VMESAN => Campo para informar o mês/ano para bolsa. Informar nos formatos mmm/aaaa ou mm/aaaa.
	EndIf
	
	RestArea(aArea)
	
Return lRet

/*{Protheus.doc} OGA700CPMU
//Verifica nos componentes do negócio se os mesmos possuem
o tipo de multa específico via parâmetro.
@author roney.maia
@since 07/11/2017
@version 1.0
@return ${return}, ${.T. - Possui a multa, .F. - Não possui a multa}
@param oModel, object, Objeto modelo da rotina OGA700
@param cTpMulta, characters, Tipo de multa do componente. 1 - Titulo a pagar, 2 - Titulo a receber; 3 - Pedido de Compra
@type function
*/
Function OGA700CPMU(oModel, cTpMulta)

	Local aArea		:= GetArea()
	Local lRet 		:= .F.
	Local oModelN7C	:= oModel:GetModel("N7CUNICO")
	Local oModelN7A	:= oModel:GetModel("N7AUNICO")
	Local nIt		:= 0
	Local nX		:= 0
	
	dbSelectArea('NK7')
	NK7->(dbSetOrder(1))
	NK7->(dbGoTop())
	
	For nX := 1 To oModelN7A:Length()
		oModelN7A:GoLine(nX)
		If !oModelN7A:IsDeleted() .AND. oModelN7A:GetValue("N7A_USOFIX") != "LBNO"
			For nIt := 1 To oModelN7C:Length()
				If NK7->(dbSeek(FwXFilial('NK7') + oModelN7C:GetValue("N7C_CODCOM", nIt))) .AND. NK7->NK7_CALCUL == 'M' ;
					.AND. NK7->NK7_GERMUL == cTpMulta .AND. oModelN7C:GetValue("N7C_VLRUN2") > 0
					Return .T.
				EndIf
			next nIt
		EndIf
	Next nX
	
	NK7->(dbCloseArea())
	RestArea(aArea)
	
Return lRet

/*{Protheus.doc} SetMarkN7A
Realiza a marcação dos itens que serão utilizados na fixação
@author jean.schulze
@since 08/11/2017
@version undefined
@param oGrid, object, descricao
@param cFieldName, characters, descricao
@param nLineGrid, numeric, descricao
@param nLineModel, numeric, descricao
@type function
*/
Static Function SetMarkN7A(oGrid,cFieldName,nLineGrid,nLineModel)
	Local oModelN7A := oGrid:GetModel()
	Local lAtivo    := ""
	
	if cFieldName == "N7A_USOFIX"
		
		//verifica qual vai ser a propriedade
		lAtivo := iif(oModelN7A:GetValue("N7A_USOFIX") == "LBOK" ,"LBNO", "LBOK")
		
		oModelN7A:SetValue("N7A_USOFIX", lAtivo)	
		
		if lAtivo == "LBNO" //remover a cadencia
		   oModelN7A:SetValue("N7A_QTDINT", 0)
		endif
				
		oGrid:Refresh()
	elseif cFieldName == "N7A_QTDINT" .and. !OGA700WQTD()
		return .f. //stop na operacao -  problema no uso do when
	endif
		
return .t.

/*{Protheus.doc} OGA700WQTD
When de Campo de Quantidade
@author jean.schulze
@since 10/11/2017
@version undefined
@type function
*/
Function OGA700WQTD()
	Local oModel    := FwModelActive()
	Local lRet      := .t.
	
	if valtype(oModel) == "O" //é um objeto
		if oModel:GetId() == "OGA700" //model de negócio
			if oModel:GetValue("N79UNICO","N79_TIPO") <> "1" .and. oModel:GetValue("N79UNICO","N79_FIXAC") == "2" //Fixação/Cancelamento de Componente
				 lRet := .f.
			endif
		endif
	endif	
	
return lRet