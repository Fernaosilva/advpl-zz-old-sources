#INCLUDE "FINA693.ch"
#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'FWMVCDEF.CH'

#DEFINE OPER_ESTORNO  5

Static __nOper := 0
Static __lConfirmar := .F.
//-------------------------------------------------------------------
/*/{Protheus.doc} FINA693
Faturamento de Viagens contra do Cliente

@author Alexandre Circenis
@since 22/10/2013
@version P11.90
/*/
//-------------------------------------------------------------------
Function FINA693()
Local oBrowse

Private lEditFL6 := .F.

oBrowse := FWmBrowse():New()
oBrowse:SetAlias( 'FL5' )
oBrowse:SetDescription( 'Faturamento Contra Cliente' )
	oBrowse:AddLegend("FL5_STATUS == '1' " , "GREEN" 	,STR0043)  // Aprovada pelo Gestor.	 //"Aguardando Conferencia"
	oBrowse:AddLegend("FL5_STATUS == '2' " , "YELLOW" 	,STR0044)  // Finalizada. //"Conferida"
	oBrowse:AddLegend("FL5_STATUS == '3' " , "RED"      ,STR0045)  // Cancelada. //"Fechada"
	
oBrowse:Activate()

Return NIL


//-------------------------------------------------------------------
Static Function MenuDef()
Local aRotina := {}

ADD OPTION aRotina Title STR0050	 Action 'VIEWDEF.FINA693' OPERATION 7 ACCESS 0
ADD OPTION aRotina Title STR0051     Action 'VIEWDEF.FINA693' OPERATION 4 ACCESS 0
ADD OPTION aRotina Title STR0052  	 Action 'VIEWDEF.FINA693' OPERATION 5 ACCESS 0


Return aRotina


//-------------------------------------------------------------------
Static Function ModelDef()
// Cria a estrutura a ser usada no Modelo de Dados
Local oStruFL5 := FWFormStruct( 1, 'FL5', /*bAvalCampo*/, /*lViewUsado*/ )
Local oStruDES := DefStrModel( ) 
Local oModel

oModel := MPFormModel():New( 'FINA693', /*bPreValidacao*/, /*bPosValidacao*/, {|oModel|FN693CM( oModel )}/*bCommit*/, /*bCancel*/ )

// Adiciona ao modelo uma estrutura de formulário de edição por campo
If __nOper == OPER_ESTORNO     
	oStruFL5:SetProperty( '*' , MODEL_FIELD_WHEN , {|| .F. } )
EndiF

oModel:addFields('FL5MASTER',,oStruFL5,,,) 

// Adiciona ao modelo uma estrutura de formulário de edição por grid
oModel:addGrid('DESDETAIL','FL5MASTER',oStruDES,,,,, {|oModel|FNA693GRID( oModel ) })

// Adiciona a descricao do Modelo de Dados
oModel:SetDescription( STR0005 ) //'Modelo de Cobrança de Cliente'

// Adiciona a descricao do Componente do Modelo de Dados
oModel:GetModel( 'FL5MASTER' ):SetDescription( STR0006 ) //'Viagem'
oModel:GetModel( 'DESDETAIL' ):SetDescription( STR0007  ) //'Despesas da Viagem'

// Nao Permite Incluir, Alterar ou Excluir linhas na formgrid
If __nOper == OPER_ESTORNO     
	oModel:GetModel( 'DESDETAIL' ):SetNoUpdateLine()
	oModel:GetModel( 'DESDETAIL' ):SetNoDeleteLine()       
EndIf

oModel:GetModel( 'DESDETAIL' ):SetNoInsertLine()
	
oModel:SetPrimaryKey( {} ) //obrigatorio setar a chave primaria (mesmo que vazia)

oModel:SetVldActive( { || FN693VACT(__nOper) } )
Return oModel


//-------------------------------------------------------------------
Static Function ViewDef()
// Cria a estrutura a ser usada na View
Local oStruFL5 := FWFormStruct( 2, 'FL5' )
Local oStruDES := DefStrView()

// Cria um objeto de Modelo de Dados baseado no ModelDef do fonte informado
Local oModel   := FWLoadModel( 'FINA693' )
Local oView

__lConfirmar := .F.

// Cria o objeto de View
oView := FWFormView():New()

// Define qual o Modelo de dados será utilizado
oView:SetModel( oModel )

//Adiciona no nosso View um controle do tipo FormFields(antiga enchoice)
oView:AddField( 'VIEW_FL5', oStruFL5, 'FL5MASTER' )

//Adiciona no nosso View um controle do tipo FormGrid(antiga newgetdados)
oView:AddGrid(  'VIEW_DES', oStruDES, 'DESDETAIL' )

// Criar "box" horizontal para receber algum elemento da view
oView:CreateHorizontalBox( 'EMCIMA' , 40 )
oView:CreateHorizontalBox( 'MEIO'   , 60 )

// Relaciona o ID da View com o "box" para exibicao
oView:SetOwnerView( 'VIEW_FL5', 'EMCIMA'   )
oView:SetOwnerView( 'VIEW_DES', 'MEIO'     )

// Liga a identificacao do componente
oView:EnableTitleView( 'VIEW_FL5' )
oView:EnableTitleView( 'VIEW_DES', STR0008, RGB( 224, 30, 43 )  ) //"Pedidos Conferidos"


If __nOper == OPER_ESTORNO
	oView:AddUserButton( STR0053, 'OK', {|oView| F693ConfVs(oView) } )	//"Confirmar"
EndIf

Return oView   

//-------------------------------------------------------------------
/*/{Protheus.doc} F693ConfVs
Confirma ou não a operação de estorno

@author TOTVS

@since 18/11/2013
@version 1.0
/*/
//------------------------------------------------------------------- 

Static Function F693ConfVs(oView)
Local cMensagem := ""

cMensagem := STR0054

If MsgNoYes(cMensagem)
	__lConfirmar := .T.
	oView:ButtonCancelAction()
EndIf

Return .F.

//-------------------------------------------------------------------
Static Function DefStrModel()
Local oStruct := FWFormModelStruct():New()

//Campos virtuais para a apresentação de dados.
oStruct:AddTable('FL6',{'FL6_DESC'},STR0009) //'Despesas com a Viagem'
oStruct:AddField(STR0010,STR0011 , 'FL6_DESC', 'C',60,0,,{||.f.},,,,,.T.,.T. ) //'Descrição'###'Descrição da Despesa'
oStruct:AddField(STR0012,STR0013 , 'FL6_VALOR', 'N',14,2,,{||.f.},,,,,.T. ,.T.) //'Valor'###'Valor da Despesa'
oStruct:AddField(STR0014,STR0015 , 'FL6_PORC', 'N',6,2,,{||.f.},,,,,.T. ,.T. ) //'Porcentagem'###'Porcentagem que será faturada contra o cliente.'
bValid := FWBuildFeature(STRUCT_FEATURE_VALID,"Positivo().and. FNA693VVCO()")
oStruct:AddField(STR0016,STR0017 , 'FL6_COB', 'N',14,2, bValid,{||.T.},,,,,.F. ,.F. )

return oStruct


static function DefStrView()
Local oStruct := FWFormViewStruct():New()
oStruct:AddField( 'FL6_DESC','1',STR0010,STR0011,, 'Get','@x',,,,,,,,,,,.F. )  //'Descrição'###'Descrição da Despesa'
oStruct:AddField( 'FL6_VALOR','2',STR0012,STR0013,, 'Get','@E 99,999,999,999.99',,,,,,,,,,,.F. )  //'Valor'###'Valor da Despesa'
oStruct:AddField( 'FL6_PORC','3',STR0014,STR0015,, 'Get','@E 999.99%',,,,,,,,,,,.F. )  //'Porcentagem'###'Porcentagem que será faturada contra o cliente.'
oStruct:AddField( 'FL6_COB','4',STR0016,STR0017,, 'Get','@E 99,999,999,999.99',,,,,,,,,,,.F. )  //'Valor Cobrado'###'Valor que será cobrado do cliente'


return oStruct 


//-------------------------------------------------------------------
Function FNA693VVCO()

Local lRet 		    := .T.
Local oModel        := FWModelActive()
Local oModelFL5     := oModel:GetModel("FL5MASTER")
Local oModelDES     := oModel:GetModel("DESDETAIL")
Local aSaveLines	:= FWSaveRows()
Local nX			:= 0
Local oView			:= FWViewActive()
Local nTotal        := 0

If oModelDES:GetValue("FL6_COB") > oModelDES:GetValue("FL6_VALOR")
	lRet := .f.
	Help( ,, 'Help',, STR0018, 1, 0 )	 //'O Valor Cobrado para a Despesa não pode ser maior que o valor da Despeasa.'
Endif 

If lRet
	For nX := 1 To oModelDES:Length()
		oModelDes:GoLine( nX )
		nTotal += oModelDES:GetValue("FL6_COB")
	Next

	oModelFL5:SetValue( "FL5_VALCOB" , nTotal )  
	
Endif

FWRestRows(aSaveLines)

If oView != Nil
	oView:Refresh()
EndIf

Return lRet

//
//-----------------------------------------------------------------------------------------------------
//

Function Fn693GPVen( cCliente, cLoja ,nValor, cViagem ,lViagem)
Local lRet			:= .T.
Local lErro 		:= .F.
Local i
Local aItens		:= {}
Local aCabec		:= {}
Local aAux          := {} 
Local cCond         := SupergetMv("MV_RESCPGT",.T.,"   ")
Local cTes1         := SupergetMv("MV_RESTES1",.T.,"   ")
Local cTes2         := SupergetMv("MV_RESTES2",.T.,"   ")
Local cProd         := SupergetMv("MV_RESPROD",.T.,"         ")
Local nItem         := 1 

Local cCondPgt	:= (Posicione("SA1",1,xFilial("SA1")+cCliente+cLoja,"A1_COND") ) 

Local cMsgNota 	:= STR0031+ AllTrim( cViagem )  //"REFERENTE A VIAGEM: "
Local cTES		

Private	lMSERROAUTO := .F.
Private lMSHELPAUTO	:= .T.

DEFAULT lViagem := .T.

If  !lViagem
	cMsgNota 	:= STR0042+ AllTrim( cViagem )   //"REFERENTE A PRESTACAO DE CONTAS: "
endif
cCondPgt := If( Empty(cCondPGt), cCond, cCondPgt)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Posiciona Bases			 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea("SA1")
If !DBSeek(xFilial("SA1")+cCliente+cLoja)
	lRet := .F.
	Help( ,, 'HELP',,STR0032+cCliente+"/"+cLoja+STR0033, 1, 0) //"Cliente "###" não encontrado."
EndIf      

cTes := If(SA1->A1_RESFAT = '1', cTes1, cTes2)

DbSelectArea("SF4")
If !DBSeek(xFilial("SF4")+cTes)
	lRet := .f.
	Help( ,, 'HELP',,STR0034+cTes+STR0033, 1, 0) //"TES "###" não encontrado."
EndIf


DbSelectArea("SB1")
If !DBSeek(xFilial("SB1")+cProd)
	lRet := .F.
	Help( ,, 'HELP',,STR0035+cProd+STR0033, 1, 0) //"Produto "###" não encontrado."
EndIf

DbSelectArea("SE4")
If !DBSeek(xFilial("SE4")+cCond)
	lRet := .F.
	Help( ,, 'HELP',,STR0036+cCond+STR0037, 1, 0) //"Condição de pagamento "###" não encontrada."
EndIf

if lRet
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Define o array com os itens do Pedido de Venda³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aAux 	:= {}
	aAdd( aAux, { "C6_FILIAL"   ,xFilial( "SC6" )			,Nil } )
	aAdd( aAux, { "C6_ITEM"   	,StrZero( nItem, 2, 0 )		,Nil } )
	aAdd( aAux, { "C6_UM"    	,SB1->B1_UM					,Nil } )
	aAdd( aAux, { "C6_CLI"   	,SA1->A1_COD		        ,Nil } )
	aAdd( aAux, { "C6_LOJA"  	,SA1->A1_LOJA	    	    ,Nil } )	
	aAdd( aAux, { "C6_PRODUTO"	,cProd       				,Nil } )	
	aAdd( aAux, { "C6_QTDVEN"  	,1   			       		,Nil } )
	aAdd( aAux, { "C6_PRCVEN"  	,nValor						,Nil } )
	aAdd( aAux, { "C6_PRUNIT"  	,nValor						,Nil } )
	aAdd( aAux, { "C6_TES"   	,cTES						,Nil } )

	aAdd( aItens, aAux )

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Define o array com o cabecalho do Pedido de Venda³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aAdd( aCabec, { "C5_FILIAL" 	,xFilial("SC5")	,Nil } )
	aAdd( aCabec, { "C5_TIPO"   	,"N"			,Nil } )
	aAdd( aCabec, { "C5_CLIENTE"   	,SA1->A1_COD	,Nil})
	aAdd( aCabec, { "C5_LOJACLI" 	,SA1->A1_LOJA	,Nil})
	aAdd( aCabec, { "C5_CONDPAG"	,cCond			,Nil } )
	aAdd( aCabec, { "C5_EMISSAO"	,dDataBase  	,Nil } )
	aAdd( aCabec, { "C5_MENNOTA" 	,cMsgNota		,Nil } )
	aAdd( aCabec, { "C5_ORIGEM" 	,FunName()		,Nil } )

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Executa a inclusao do pedido de venda³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	lMSERROAUTO := .F.
	lMSHELPAUTO	:= .T.
	nAnt := MAFISSAVE()
	MAFISEND()

	MsgRun( STR0038, STR0039, { | | MsExecAuto( { | x, y, z | mata410( x, y, z ) }, aCabec, aItens, 3 ) } ) //"Gerando Pedido(s)."###"Aguarde..."

	MAFISRESTORE( nAnt )

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Mostra o erro na tela³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If LMsErroAuto 
		RollBackSX8()
		MostraErro()
		MsgAlert(STR0040) //"Erro na inclusão do Pedido de Venda"
		lErro       := .T.
		lMSHelpAuto := .T.
		lMSErroAuto := .T.    
	Else           
		ConfirmSX8()
	endif
		
endif

Return lRet     

//-------------------------------------------------------------------
Static Function FN693CM( oModel )

Local aArea      := GetArea()
Local nOperation := oModel:GetOperation()
Local oModelFL5 := oModel:GetModel( 'FL5MASTER' )
Local lRet := .F.
Local cViagem := oModelFL5:GetValue("FL5_VIAGEM") 

Begin Transaction                                                          

If nOperation = MODEL_OPERATION_UPDATE .and. oModelFL5:GetValue("FL5_VALCOB") > 0 

    // Gera o pedido de Venda
    if Fn693GPVen( oModelFL5:GetValue("FL5_CLIENT"), oModelFL5:GetValue("FL5_LOJA"), oModelFL5:GetValue("FL5_VALCOB"),oModelFL5:GetValue("FL5_VIAGEM") )
    
	    RecLock("FL5",.F.)
	    FL5->FL5_VALCOB :=  oModelFL5:GetValue("FL5_VALCOB")
    	FL5->FL5_PEDIDO := SC5->C5_NUM
		FL5->FL5_STATUS := '3'
		MsUnlock()     
		
		dbSelectArea("FLF")
		dbSetOrder(2)
		dbSeek(xFilial("FLF")+cViagem)
		while !Eof() .and. FLF->FLF_FILIAL = xFilial("FLF")  .and. FLF->FLF_VIAGEM = cViagem 
      	 	RecLock("FLF",.F.)
      	 	FLF->FLF_STATUS := "9"
      	 	dbSkip()
 		enddo     	
		
		dbSelectArea("FLD")
		dbSetOrder(1)
		dbSeek(xFilial("FLD")+cViagem)
		while !Eof() .and. FLD->FLD_FILIAL = xFilial("FLD")  .and. FLD->FLD_VIAGEM = cViagem 
      	 	RecLock("FLD",.F.)
      	 	FLD->FLD_STATUS := "5"
      	 	dbSkip()
 		enddo     	
      lRet:=.T.	 	
    else
    	DisarmTransaction()
    	lRet := .F.
    endif 
endif
    
END TRANSACTION
RestArea(aArea)
Return lRet     

//-------------------------------------------------------------------
/*/{Protheus.doc} FN693EST
Função estorna o pedido de venda

@author TOTVS

@since 18/11/2013
@version 1.0
/*/
//-------------------------------------------------------------------

Static Function FN693EST(cAlias, nReg, nOpc)

Local aArea      := GetArea()
Local lRet := .F.
Local cViagem := ""

DbSelectArea(cAlias)
DbGoto(nReg)       

Begin Transaction       

	If nOpc = OPER_ESTORNO   
		cViagem:= FL5-> FL5_VIAGEM
		 // Gera o pedido de Venda
	    if Fn693EPVen(FL5-> FL5_PEDIDO)
	       
		    RecLock("FL5",.F.)
	    	FL5->FL5_PEDIDO := ""
	    	FL5->FL5_VALCOB := 0
	    	FL5->FL5_STATUS := '2'
			MsUnlock()
	 
	 		dbSelectArea("FLF")
			dbSetOrder(2)
			dbSeek(xFilial("FLF")+cViagem)
			while !Eof() .and. FLF->FLF_FILIAL = xFilial("FLF")  .and. FLF->FLF_VIAGEM = cViagem 
	      	 	RecLock("FLF",.F.)
	      	 	FLF->FLF_STATUS := "8"
	      	 	dbSkip()
	 		enddo     	
			
			dbSelectArea("FLD")
			dbSetOrder(1)
			dbSeek(xFilial("FLD")+cViagem)
			while !Eof() .and. FLD->FLD_FILIAL = xFilial("FLD")  .and. FLD->FLD_VIAGEM = cViagem 
	      	 	RecLock("FLD",.F.)
	      	 	FLD->FLD_STATUS := "4"
	      	 	dbSkip()
	 		enddo     	
	      	 	
	    else
	    	DisarmTransaction()
	    	lRet := .F.
	    endif
	
	endif	

END TRANSACTION

RestArea(aArea)
Return  lRet     

//
//-------------------------------------------------------------------
//                                      
FUNCTION FN693PClie(cViagem, citem)
Local nPrc := 0
Local aArea := GetArea()
Local aCC   := StrToKarr(SuperGetMv("MV_RESCTT",,""),";")
Local cCC   := ""

if Valtype(aCC) = "A" .and. Len(aCC) = 3
	cCC := aCC[1]
	dbSelectArea("FLH")
	dbSeek(xFilial("FLH")+cViagem+cItem) 
	if !Empty(cCC)
		while !Eof() .and. FLH->FLH_FILIAL = xFIlial("FLH") .and. FLH->FLH_VIAGEM = cViagem .and. FLH->FLH_ITEM = cItem
			if FLH->FLH_CC = cCC
		 		nPrc := FLH->FLH_PORCEN
				Exit
			endif	
			dbSkip()
		enddo    
	endif
endif
	
RestArea(aArea)

Return nPrc                                                                

//
//-------------------------------------------------------------------------
//

Static Function FN693VACT( nOpc )
Local lRet := .T.        

if nOpc != OPER_ESTORNO
	if !Empty(FL5->FL5_PEDIDO)
		Help( ,, 'Help',, STR0041, 1, 0 )	 //'Está viagem já tem um pedido gerado.'
		lRet := .F.
	elseif !FN693PedFina(FL5->FL5_VIAGEM)
		Help( ,, 'Help',, STR0046, 1, 0 )	  //"Está viagem tem pedidos com valores não confirmados"
		lRet := .F.
	elseif !FN693PreFina(FL5->FL5_VIAGEM)
		Help( ,, 'Help',, STR0047, 1, 0 )	  //"Está viagem tem prestações de contas não Finalizadas"
		lRet := .F.
	endif
elseif Empty(FL5->FL5_PEDIDO)
	Help( ,, 'Help',, STR0048 , 1, 0 )	  //"Está viagem não tem pedido gerado, não o que estornar"
	lRet := .F.  
endif
Return lRet


Function Fn693EPVen(cPedido)   
Local aCabPed    :={}
Local aLinhaPed  := {}
Local aItensPed  := {}  
Local aArea := GetArea()
Local lRet := .T.
Private  lMsErroAuto := .F.

DbSelectArea("SC5")
DbSetOrder(1)	//Filial + Pedido
If DbSeek(xFilial("SC5") + cPedido)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Guarda o Cabecalho do Pedido³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aCabPed,{ "C5_NUM",		SC5->C5_NUM				,NIL })
  	aAdd(aCabPed, {"C5_NUM",     SC5->C5_NUM     , Nil})  // Nro.do Pedido
    aAdd(aCabPed, {"C5_CLIENTE", SC5->C5_CLIENTE,  Nil})  // Cod. Cliente
    aAdd(aCabPed, {"C5_LOJACLI", SC5->C5_LOJACLI,  Nil})  // Loja Cliente
     
    DbSelectArea("SC6")
	DbSetOrder(1)	//Filial + Pedido
	If DbSeek(SC5->C5_FILIAL + SC5->C5_NUM)

		While !SC6->(Eof()) .AND. SC5->C5_FILIAL + SC5->C5_NUM == SC6->C6_FILIAL + SC6->C6_NUM
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Guarda os Itens do Pedido   ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			Aadd(aLinhaPed,{ "C6_ITEM",		SC6->C6_ITEM					,NIL })
			Aadd(aLinhaPed,{ "C6_PRODUTO",	SC6->C6_PRODUTO		  			,NIL })
		    aAdd(aLinhaPed,{"C6_NUM",     	SC6->C6_NUM,      NiL}) // Pedido
	      	aAdd(aLinhaPed,{"C6_PRODUTO", 	SC6->C6_PRODUTO, Nil}) // Cod.Item
      		aAdd(aLinhaPed,{"C6_UM",      	"UN"           , Nil}) // Unidade
      		aAdd(aLinhaPed,{"C6_QTDVEN",  	1,               Nil}) // Quantidade
      		aAdd(aLinhaPed,{"C6_PRCVEN",  	SC6->C6_PRCVEN,  Nil}) // Preco Unit.
      		aAdd(aLinhaPed,{"C6_PRUNIT",  	SC6->C6_PRUNIT,  Nil}) // Preco Unit.
     		aAdd(aLinhaPed,{"C6_VALOR",   	SC6->C6_VALOR,   Nil}) // Valor Tot.                                          
      		aAdd(aLinhaPed,{"C6_TES",     	SC6->C6_TES,     Nil}) // Tipo de Saida ...      
		    aAdd(aLinhaPed,{"C6_LOCAL",  	SC6->C6_LOCAL,    Nil}) // Almoxarifado
			Aadd(aItensPed, aLinhaPed)
			aLinhaPed := {}
			SC6->(DbSkip())
		End
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³exclui o Pedido de Venda.   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea("SC5")
DbSetOrder(1)	//Filial + Pedido
If DbSeek(xFilial("SC5") + cPedido)
	MsgRun( STR0049, STR0039, {||mSExecAuto( {|x,y,z| Mata410(x,y,z)} , aCabPed, aItensPed, 5) } ) //"Excluindo Pedido"
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica se houveram erros durante a exclusao do Pedido.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lMsErroAuto
		lRet := !lMsErroAuto
		DisarmTransaction()
		MostraErro()
	EndIf
EndIf

RestArea(aArea)
Return lRet   

Function FN693FAT(cAlias, nReg, nOpc)
Private lEditFL6 := .T.
__lConfirmar 	:= .F.
FWExecView(STR0001,"FINA693",MODEL_OPERATION_UPDATE,/*oDlg*/, {|| .T. } ,{|oModel| FN693OK(oModel)}) //"Fatura Cliente"

return

Function FN693DEL(cAlias, nReg, nOpc)
Private lEditFL6 := .F.
__nOper := OPER_ESTORNO
__lConfirmar 	:= .F.
FWExecView(STR0001,"FINA693",MODEL_OPERATION_VIEW) //"Fatura Cliente"
If __lConfirmar
	MsgRun( STR0055 ,, {||	lRet := FN693EST(cAlias, nReg, nOpc) } ) //"Processando"
Endif
__nOper := 0
__lConfirmar 	:= .F.

return   


//
// -----------------------------------------------------------------------------
//
Function FN693PedFina(cViagem)
Local lRet := .T. // ha pedidos não finalizados
Local aArea := GetArea()
Local cQuery 
Local cAliasTrb := GetNextAlias()

cQuery := "SELECT COUNT(*) NCONFIRMA FROM "
cQuery += RetSqlName("FL6") + " FL6 "
cQuery += " WHERE "                                    
cQuery += "FL6_FILIAL = '"+xFilial("FL6")+"'"
cQuery += " AND  FL6_VIAGEM = '" + cViagem + "'"
cquery += " AND FL6_STATUS <> '2'"
cQuery += " AND FL6.D_E_L_E_T_ = ' ' "
cQuery := ChangeQuery(cQuery)
		
dBUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),cAliasTrb,.F.,.T.)
// Se houver pedidos não conferidos ou conferidos parcialmente retorna .T.
// indicando que Ha pedidos não confirmados
lret := (cAliasTrb)->NCONFIRMA = 0
			
dbCloseArea()
              
RestArea(aArea)
Return lRet

//
// -----------------------------------------------------------------------------
//
Function FN693PreFina(cViagem)
Local lRet := .T. // ha pedidos não finalizados
Local aArea := GetArea()
Local cQuery 
Local cAliasTrb := GetNextAlias()

cQuery := "SELECT COUNT(*) NCONFIRMA FROM "
cQuery += RetSqlName("FLF") + " FLF "
cQuery += " WHERE "                                    
cQuery += "FLF_FILIAL = '"+xFilial("FL6")+"'"
cQuery += " AND  FLF_VIAGEM = '" + cViagem + "'"
cquery += " AND FLF_STATUS <> '8'"
cQuery += " AND FLF.D_E_L_E_T_ = ' ' "
cQuery := ChangeQuery(cQuery)
		
dBUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),cAliasTrb,.F.,.T.)
// Se houver pedidos não conferidos ou conferidos parcialmente retorna .T.
// indicando que Ha pedidos não confirmados
lret := (cAliasTrb)->NCONFIRMA = 0
			
dbCloseArea()
              
RestArea(aArea)
Return lRet   

//-------------------------------------------------------------------
/*/{Protheus.doc} FNA693GRID
Função que retorna a carga de dados da tela de geração de pedido, executada do bLoad da grid

@author TOTVS

@since 18/11/2013
@version 1.0
/*/
//-------------------------------------------------------------------

Static Function FNA693GRID(oModelItem)


Local aArea			:=GetARea()
Local cViagem 		:= FL5->FL5_VIAGEM                    
Local oModel        := FWModelActive()
Local aFields		:= oModelItem:GetStruct():GetFields()
Local nX			:= 1 
Local nPorc			:=0      
Local aRet			:= {}
Local aCpo			:= {}
Local aAux			:= {}     
Local nTotal		:= 0


// Posição no Array - Atenção a ordem deve ser a mesma do model
For nX := 1 to Len(aFields)
	aAdd(aCpo, Alltrim(aFields[nX][3]) )
Next nX

dbSelectArea("FL6")
dbSetOrder(1)
dbSeek(xFilial("FL6")+FL5->FL5_VIAGEM)

while FL6->(!Eof()) .and. FL6->FL6_FILIAL = xFilial("FL6")  .and. FL6->FL6_VIAGEM = cViagem   
	nPorc := FN693PClie(cViagem, FL6->FL6_ITEM)    
	aAux := Nil
	aAux := Array(Len(aCpo))

	For nX := 1 to Len(aCpo)    
	Do Case
	   Case aCpo[nX] == "FL6_DESC"
	  		aAux[nX] := STR0019+Alltrim(FL6_IDRESE) //"Prestação de Contas " 
 	   Case aCpo[nX] == "FL6_VALOR"
	  		aAux[nX] := FL6->FL6_VCONFE    
	   Case aCpo[nX] == "FL6_PORC"
	  		aAux[nX] := nPorc    
	   Case aCpo[nX] == "FL6_COB"
			aAux[nX] := FL6->FL6_VCONFE * nPorc / 100
	EndCase
 	
	Next nX

	aAdd(aRet,{0 ,aAux })     
	

    nTotal += FL6->FL6_VCONFE * nPorc / 100

	FL6->(dbSkip())
enddo

dbSelectArea("FLF")
dbSetOrder(2)
dbSeek(xFilial("FLF")+cViagem)

while FLF->(!Eof()) .and. FLF->FLF_FILIAL = xFilial("FLF")  .and. FLF->FLF_VIAGEM = cViagem 
	nPorc := FLF->FLF_FATCLI   
	aAux := Nil
	aAux := Array(Len(aCpo))
	For nX := 1 to Len(aCpo)    
		Do Case
		   Case aCpo[nX] == "FL6_DESC"
		  		aAux[nX] := STR0016+Alltrim(FLF_PRESTA) //"Prestação de Contas "  
	 	   Case aCpo[nX] == "FL6_VALOR"
		  		aAux[nX] := FLF->(FLF_TDESP1 - FLF_TDESC1)  
		   Case aCpo[nX] == "FL6_PORC"
		  		aAux[nX] := nPorc    
		   Case aCpo[nX] == "FL6_COB"
				aAux[nX] := (FLF->(FLF_TDESP1 - FLF_TDESC1) * nPorc / 100)
		EndCase
 	
	Next nX

	aAdd(aRet,{0 ,aAux })
	
    nTotal += FLF->(FLF_TDESP1 - FLF_TDESC1) * nPorc / 100
	FLF->(dbSkip())
enddo  

if FL5->FL5_VALCOB = 0
	oModel:LoadValue("FL5MASTER","FL5_VALCOB",nTotal)
endif


RestArea(aArea)

Return aRet    


Static Function FN693OK(oModel)

Local oSubModel  := oModel:GeTmodel("DESDETAIL")
Local oView := FWViewActive()   

oSubModel:DiffuseVoid()
oView:SetModified(.T.)

Return .T.
