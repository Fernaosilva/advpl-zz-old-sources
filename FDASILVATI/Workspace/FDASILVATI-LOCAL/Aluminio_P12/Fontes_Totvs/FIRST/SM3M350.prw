#INCLUDE "PROTHEUS.CH"
#include "SM3M350.CH"
#include "FWMVCDEF.CH"
#include "ISamQRY.CH"

#Define MODEL_OPERATION_CANCEL 6

//-------------------------------------------------------------------
/*/{Protheus.doc} SM3M350
Explosao da necessidade 

@author Guilherme Spadaccia
@since 29/11/12

/*/
//-------------------------------------------------------------------
Function SM3M350()
Local oBrowse
Local aPerg2     := {}
Local aPerg      := {;
	{"M3M350","01",STR0010,STR0010,STR0010,"mv_ch1","N",1,0,1,"C","","mv_par01","Sim","Sim","Sim","","","Não","Não","Não","","","","","","","","","","","","","","","","",""},;
	{"M3M350","02",STR0011,STR0011,STR0011,"mv_ch2","N",1,0,1,"C","","mv_par02","Sim","Sim","Sim","","","Não","Não","Não","","","","","","","","","","","","","","","","",""},;
	{"M3M350","03",STR0012,STR0012,STR0012,"mv_ch3","N",1,0,2,"C","","mv_par03","Sim","Sim","Sim","","","Não","Não","Não","","","","","","","","","","","","","","","","",""},;
	{"M3M350","04",STR0064,STR0064,STR0064,"mv_ch4","N",1,0,1,"C","","mv_par04","Padrão","Padrão","Padrão","","","Todos os lotes","Todos os Lotes","Todos os Lotes","","","","","","","","","","","","","","","","",""}}


CreateSX1(aPerg)

Pergunte("M3M350",.F.)

aPerg2 := CriArrPerg() //cria grupo de perguntas do fonte SM3M060 - OP
CreateSX1(aPerg2)

bCodeF12 := SetKey( VK_F12 )
SetKey( VK_F12, { || lOk := Pergunte("M3M350",.T.) } )

oBrowse := FWMBrowse():New()
oBrowse:SetDescription( STR0001 )
oBrowse:SetAlias("SZ4")
oBrowse:SetLocate()
oBrowse:SetMenuDef("SM3M350")
oBrowse:DisableDetails()

oBrowse:AddLegend( "SZ4->Z4_STATUS=='1' .And. SZ4->Z4_SCGERA!='2'", "GREEN" , STR0015  )//"Pendente"
oBrowse:AddLegend( "SZ4->Z4_SCGERA=='2' .And. SZ4->Z4_STATUS=='1'", "ORANGE", STR0060  )//"SC Gerada"
oBrowse:AddLegend( "SZ4->Z4_STATUS=='2'", "BLACK" , STR0016  )//"Cancelada"
oBrowse:AddLegend( "SZ4->Z4_STATUS=='3'", "RED"   , STR0017  )//"OP Gerada"

//Abre o Video Treinamento da rotina
If FindFunction("WizVideo")
	M3M350Video(.F.)
EndIf	

oBrowse:Activate()

SetKey( VK_F12, bCodeF12 )

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} M3M350Video()
Faz chamada ao youtube abrindo o vídeo de treinamento da rotina

@Param lForce, lógico, Se .T. força a abertura do vídeo sem a verificar a tabela USRWIZ

@author Rafael Machado
@since 24/02/2014
@version 1.0
/*/
//-------------------------------------------------------------------
Function M3M350Video(lForce)
Local aPage := {}

Default lForce     := .F.

aPage:= {STR0001, "SMWIZARDCOMPONENT", "001",{ ;
			{"URL", "www.youtube.com/embed/X3IbmE5uCt0"},;
			{"SHARE","http://www.youtube.com/watch?v=X3IbmE5uCt0"},;
			{"FORCE",lForce}}}

WizVideo(aPage)
Return


//-------------------------------------------------------------------
/*/{Protheus.doc} MenuDef
Define o menu do browse 

@author Guilherme Spadaccia
@since 29/11/12

/*/
//-------------------------------------------------------------------
Static Function MenuDef()
Local aRet := {}

ADD OPTION aRet TITLE STR0002 	ACTION 'PesqBrw'         OPERATION 1                       ACCESS 0 //"Pesquisar"
ADD OPTION aRet TITLE STR0003 	ACTION 'M3M350View()'		 OPERATION MODEL_OPERATION_VIEW    ACCESS 0 //"Visualizar"
ADD OPTION aRet TITLE STR0004 	ACTION 'VIEWDEF.SM3M350' OPERATION MODEL_OPERATION_INSERT  ACCESS 0 //"Incluir"
ADD OPTION aRet TITLE STR0005 	ACTION 'M3M350Alt()'		OPERATION MODEL_OPERATION_UPDATE  ACCESS 0 //"Alterar"
ADD OPTION aRet TITLE STR0026 	ACTION 'M350Canc'        OPERATION MODEL_OPERATION_CANCEL  ACCESS 0 //"Cancelar"
ADD OPTION aRet TITLE STR0006 	ACTION 'VIEWDEF.SM3M350' OPERATION MODEL_OPERATION_DELETE  ACCESS 0 //"Excluir"
ADD OPTION aRet TITLE STR0029 	ACTION 'M3M350Imp()'     OPERATION 7                       ACCESS 0 //"Imprimir"
ADD OPTION aRet TITLE STR0013 	ACTION 'M350GeraSC()'    OPERATION 8                       ACCESS 0 //"Gerar SC Pos"
ADD OPTION aRet TITLE STR0050 	ACTION 'M350GrMult()'    OPERATION 9                       ACCESS 0 //"Gerar SC Mult."
ADD OPTION aRet TITLE STR0014 	ACTION 'M350GrOP()'      OPERATION 10                      ACCESS 0 //"Gerar OP"
ADD OPTION aRet TITLE STR0051 	ACTION 'M350GrOPMl()'    OPERATION 11                      ACCESS 0 //"Gerar OP Mult."
ADD OPTION aRet TITLE STR0049 	ACTION {||lOk := Pergunte("M3M350",.T.) }  OPERATION 0  ACCESS 0 //"Parâmetros"

If FindFunction("WizVideo")
	ADD OPTION aRet TITLE STR0061   ACTION 'M3M350Video(.T.)'  OPERATION 3  ACCESS 0 //"Video de Treinamento"
EndIf 

Return aRet

//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
ViewDef do cadastro de explosao  

@author Guilherme Spadaccia
@since 29/11/12

/*/
//-------------------------------------------------------------------
Static Function ViewDef()
Local oModel := FwLoadModel( "SM3M350" )
Local oStructSZ4
Local oStructZ51
Local oStructZ52
Local oView

oStructSZ4 := FWFormStruct( 2, "SZ4" )
oStructZ51 := FWFormStruct( 2, "SZ5" )
oStructZ52 := FWFormStruct( 2, "SZ5" )

oStructZ52:SetProperty("Z5_QTACOM", MVC_VIEW_TITULO, STR0030) //"Quantidade a Fabricar"

oView := FWFormView():New()
oView:SetModel( oModel )
oView:SetDescription( STR0001 ) //"Explosão da necessidade"

oView:AddField( "SM3M350_PRODACAB" , oStructSZ4, "SZ4MASTER" )
oView:AddGrid(  "SM3M350_2NIVEL"   , oStructZ51, "SZ52NIVEL" )
oView:AddGrid(  "SM3M350_3NIVEL"   , oStructZ52, "SZ53NIVEL" ) 

oView:CreateHorizontalBox( "FORMPRODAC"  , 20 )
oView:CreateHorizontalBox( "FORM2NIVEL"  , 40 )
oView:CreateHorizontalBox( "FORM3NIVEL"  , 40 )

oView:SetOwnerView( "SZ4MASTER"  , "FORMPRODAC")
oView:SetOwnerView( "SZ52NIVEL"  , "FORM2NIVEL")
oView:SetOwnerView( "SZ53NIVEL"  , "FORM3NIVEL")

oView:EnableTitleView(	'SM3M350_2NIVEL', STR0008 )//"Produtos Comprados"
oView:EnableTitleView(	'SM3M350_3NIVEL', STR0009 )//"Produtos Fabricados"

oStructZ51:RemoveField("Z5_NUM")
oStructZ51:RemoveField("Z5_TIPO")
oStructZ52:RemoveField("Z5_NUM")
oStructZ52:RemoveField("Z5_TIPO")

oView:SetUseCursor( .T. )
oView:EnableControlBar( .T. )

oView:SetCloseOnOk({|| .T.})

Return oView

//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
ModelDef   

@author Guilherme Spadaccia
@since 29/11/12

/*/
//-------------------------------------------------------------------
Static Function ModelDef()
Local oStructSZ4 := NIL
Local oStructZ51 := NIL
Local oStructZ52 := NIL
Local oModel     := NIL

oStructSZ4 := FWFormStruct(1,"SZ4")
oStructZ51 := FWFormStruct(1,"SZ5")
oStructZ52 := FWFormStruct(1,"SZ5")

oModel:= MpFormModel():New( "SM3M350" , /*bPreValidacao*/,{|oMdl|M350PreVld(oMdl)} ,{ |oMdl| M350Grv( oMdl ) })
oModel:SetDescription( STR0001 )

oModel:AddFields( "SZ4MASTER", /*cOwner*/, oStructSZ4,/*Pre-Validacao*/,/*Pos-Validacao*/)
oModel:GetModel( "SZ4MASTER" ):SetDescription( STR0007 ) //"Produto Acabado"
oStructSZ4:SetProperty("Z4_NUM"   , MODEL_FIELD_INIT, {||GetNum()})
oStructSZ4:SetProperty("Z4_DATA"  , MODEL_FIELD_INIT, {||dDataBase()})
oStructSZ4:SetProperty("Z4_STATUS", MODEL_FIELD_INIT, {||"1"})
oStructSZ4:SetProperty("Z4_SCGERA", MODEL_FIELD_INIT, {||"1"})

oModel:AddGrid( "SZ52NIVEL", "SZ4MASTER" /*cOwner*/, oStructZ51, , ,/*bPre*/, /*bPost*/ )
oModel:GetModel( "SZ52NIVEL"  ):SetDescription( STR0008 ) //"Produtos Comprados"
oModel:SetRelation( "SZ52NIVEL", { {"Z5_FILIAL", "xFilial('SZ5')"}, { "Z5_TIPO", "'2'" },{"Z5_NUM", "Z4_NUM"} }, SZ5->(IndexKey(3)) )
oStructZ51:SetProperty("Z5_DESCPROD", MODEL_FIELD_INIT, {||POSICIONE("SB1",1, SZ5->Z5_CODPROD,"B1_DESCRI")})
oStructZ51:SetProperty("Z5_LOCAL"   , MODEL_FIELD_INIT, {||POSICIONE("SB1",1, SZ5->Z5_CODPROD,"B1_LOCAL")})
oModel:GetModel( 'SZ52NIVEL' ):SetNoInsertLine( .T. )
oModel:GetModel( 'SZ52NIVEL' ):SetNoUpdateLine( .T. )
oModel:GetModel( 'SZ52NIVEL' ):SetNoDeleteLine( .T. )
oModel:GetModel( 'SZ52NIVEL' ):SetOptional( .T. )

oModel:AddGrid( "SZ53NIVEL", "SZ4MASTER", oStructZ52, , /*bLinePost*/,/*bPre*/, /*bPost*/ )
oModel:GetModel( "SZ53NIVEL"  ):SetDescription( STR0009 ) //"Produtos Fabricados"
oModel:SetRelation( "SZ53NIVEL", { {"Z5_FILIAL", "xFilial('SZ5')"}, { "Z5_TIPO", "'1'" },{"Z5_NUM", "Z4_NUM"} }, SZ5->(IndexKey(3)) )
oStructZ52:SetProperty("Z5_DESCPROD", MODEL_FIELD_INIT, {||POSICIONE("SB1",1, SZ5->Z5_CODPROD,"B1_DESCRI")})
oStructZ52:SetProperty("Z5_LOCAL"   , MODEL_FIELD_INIT, {||POSICIONE("SB1",1, SZ5->Z5_CODPROD,"B1_LOCAL")})

oModel:GetModel( 'SZ53NIVEL' ):SetNoInsertLine( .T. )
oModel:GetModel( 'SZ53NIVEL' ):SetNoUpdateLine( .T. )
oModel:GetModel( 'SZ53NIVEL' ):SetNoDeleteLine( .T. )
oModel:GetModel( 'SZ53NIVEL' ):SetOptional( .T. )

oModel:SetActivate({|| .T.})

// Valida a ativação do Model.
oModel:SetVldActivate({|oModel| ValidAct(oModel)})
 

Return oModel


//-------------------------------------------------------------------
/*/{Protheus.doc} ValidAct
Validação da Ativação do Model

@author Felipe Leno
@since 28/12/2012

/*/
//-------------------------------------------------------------------
Static Function ValidAct(oModel)
Local lRet        := .T.
Local nOperation := oModel:GetOperation()

//Atualiza Status
If SZ4->Z4_STATUS == "3" //OP Gerada
	FindOP()
EndIf

//Validações para alteração
If nOperation == MODEL_OPERATION_UPDATE 
	//Impede alteração se está cancelada ou gerou OP.
	If SZ4->Z4_STATUS <> "1"
		lRet := .F.
		Help(2,'READONLY',STR0031,STR0032)//Esta OP não está mais pendente # Esta operação não é permitida.
	EndIf
	
	//Ao alterar, usuário pode alterar quantidade, demandando nova geração de SC
	If SZ4->Z4_SCGERA == "2" //Status de SC gerada
		//Não permite ecluir se existir SC
		lRet := .F.
		Help(2,"COMPRAS",STR0055,STR0057)//"Solicitação de Compras ja gerada para essa explosão."##"Exclua a solicitação antes de alterar a explosão."
	EndIf
	
EndIf

If nOperation == MODEL_OPERATION_DELETE 
	If SZ4->Z4_STATUS == "3"//OP Gerada
		//Não permite Exclusão com OP gerada
		lRet := .F.
		Help(2,'READONLY',STR0031,STR0032)//Esta OP não está mais pendente # Esta operação não é permitida.
	EndIf
	If SZ4->Z4_SCGERA == "2"
		lRet := .F.
		Help(2,"COMPRAS",STR0055,STR0056)//"Solicitação de Compras ja gerada para essa explosão."##"Exclua a solicitação antes de excluir a explosão."
	EndIf
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} FindOP
Verifica se a ordem de produção da Explosão ainda existe de fato,
atualizando o status.

@author Felipe Leno
@since 28/12/2012

/*/
//-------------------------------------------------------------------
Static Function FindOP()
Local cOp        := SZ4->Z4_OP

//Se não encontrar a OP, retorna a explosão para Pendente
If !SC2->(DBSeek(xFilial("SC2")+cOP))	
	RecLock("SZ4",.F.)
	SZ4->Z4_OP := ""
	SZ4->Z4_STATUS := "1" //Pendente
	MsUnlock()
EndIf

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} FindSC
Verifica se as solicitações de compra da Explosão ainda existem de fato,
perguntando se o usuário deseja realmente excluí-las.

@param lUpdateSC Tipo: BOOLEAN indica se a validação é realizada para
alteração (utilizado para exibir a mensagem correta ao usuário)

@author Felipe Leno
@since 28/12/2012

/*/
//-------------------------------------------------------------------
Static Function FindSC(lUpdateSC)
Local lRet       := .T.
Local lPergunta  := .F.
Local cMsg       := ""

Default lUpdateSC := .F.

//Posiciona no primeiro Item
SZ5->(DbSetOrder(1))
SZ5->(DBSeek(xFilial("SZ5")+SZ4->Z4_NUM))

While SZ5->( !EOF() .And. Z5_FILIAL==xFilial("SZ5") .And. Z5_NUM==SZ4->Z4_NUM) .And. lRet
	
	//Caso haja SC registrada
	If !Empty(SZ5->Z5_SC)
		//Verifica se a SC Existe
		If SC0->(DBSeek(xFilial("SC0")+Left(SZ5->Z5_SC,6)))
			//Verifica se está pendente
			If SC0->C0_STATUS <> "1"
				lRet := .F. //Impede Exclusão
			Else
				lPergunta := .T. //Pergunta se deseja excluir SC
			EndIf
		Else
			//SC não existe mais, atualiza item
			RecLock("SZ5",.F.)
			SZ5->Z5_SC := ""
			MsUnlock()
		EndIf
	EndIf
	
	SZ5->(DBSkip())
EndDo

//Atualiza status
If lRet .And. !lPergunta
	RecLock("SZ4",.F.)
	SZ4->Z4_SCGERA := "1"
	MsUnlock()
EndIf

//Se Existem SCs que não estão pendentes
If !lRet
	Help(2,'READONLY',STR0033,STR0032) //"Existem SCs já utilizadas com os produtos desta Explosão" # "Esta operação não é permitida"
EndIf

//Case Existam SCs pendentes, pergunta se deseja excluí-las
If lRet .And. lPergunta

	//Verifica qual mensagem será apresentada.
	If(lUpdateSC)
		cMsg := STR0040 //"Existem SCs pendentes que serão geradas novamente com a alteração desta Explosão, deseja continuar assim mesmo?"
	Else
		cMsg := STR0034 //Existem SCs pendentes que serão excluídas junto com esta Explosão, deseja continuar assim mesmo?
	EndIf
	
	lRet := MsgYesNo(cMsg,"SC Pendente")
	If !lRet
		Help(2,"NAOCONFIRMADO",STR0035,STR0036)//A Operação não foi confirmada # Confirme a Operação
	EndIf
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} M350Est
Exibe na tela a estrutura do produto ao informa-lo no cabecalho 

@author Guilherme Spadaccia
@since 29/11/12

/*/
//-------------------------------------------------------------------
Function M350Est()
Local aEstru     := {}
Local oModel     := FWModelActive()
Local oView      := FWViewActive()
Local oModelSZ4  := oModel:GetModel("SZ4MASTER")
Local oModelZ52  := oModel:GetModel("SZ52NIVEL")
Local oModelZ53  := oModel:GetModel("SZ53NIVEL")
Local cProduto   := ""
Local cTipo      := ""
Local nQntPai    := 0
local nX         := 0
Local nQatu      := 0
Local dData      := CTOD("  /  /  ")
Local lPriComp   := .F.
Local lPriProd   := .F.

cProduto := oModelSZ4:GetValue("Z4_CODPROD")

//atualiza o campo da segunda unidade de medida
If !SMVldSegUM(cProduto) .And. oModelSZ4:GetValue("Z4_UNSVEN")<> 0
	oModelSZ4:SetValue("Z4_UNSVEN", 0)
EndIf

If !Empty(oModelSZ4:GetValue("Z4_CODPROD")) .And. !Empty(oModelSZ4:GetValue("Z4_QUANT"))
	nQntPai  := oModelSZ4:GetValue("Z4_QUANT")
	If Empty(oModelSZ4:GetValue("Z4_DATA"))
		dData := dDataBase()
	Else
		dData := oModelSZ4:GetValue("Z4_DATA")
	EndIf
	
	//Monta array com a estrutura do produto
	aEstru := MontaEstru(cProduto,nQntPai,dData)
	
	oModel:GetModel( 'SZ52NIVEL' ):SetNoInsertLine( .F. )
	oModel:GetModel( 'SZ52NIVEL' ):SetNoUpdateLine( .F. )
	oModel:GetModel( 'SZ52NIVEL' ):SetNoDeleteLine( .F. )
	oModel:GetModel( 'SZ53NIVEL' ):SetNoInsertLine( .F. )
	oModel:GetModel( 'SZ53NIVEL' ):SetNoUpdateLine( .F. )
	oModel:GetModel( 'SZ53NIVEL' ):SetNoDeleteLine( .F. )
	
	//Apaga os itens do Grid caso haja uma alteração no produto ou na quantidade
	If !Empty(oModelZ52:GetValue("Z5_CODPROD")) .Or. !Empty(oModelZ53:GetValue("Z5_CODPROD"))
		
		For nX := oModelZ52:GetQtdLine() To 1 Step -1
			oModelZ52:GoLine(nX)
			//oModelZ52:DeleteLine(.T.,.T.)
			oModelZ52:SetValue("Z5_QUANT",0)
			If oModelZ52:IsDeleted()
				oModelZ52:UndeleteLine()
			EndIf
			lPriComp := .T.			
		Next nX
		
		For nX := oModelZ53:GetQtdLine() To 1 Step -1
			oModelZ53:GoLine(nX)
			//oModelZ53:DeleteLine(.T.,.T.)
			oModelZ53:SetValue("Z5_QUANT",0)
			If oModelZ53:IsDeleted()
				oModelZ53:UndeleteLine()
			EndIf
			lPriProd := .T.
		Next nX
		
	EndIf
	
	For nX := 1 To Len(aEstru)
		cTipo := Posicione("SB1",1,aEstru[nX][1],"B1_TIPO")
		//Quantidade em estoque
		nQatu := GetQatu(aEstru[nX],.T.)//POSICIONE("SB2",1, aEstru[nX][1],"B2_QATU")//
		If cTipo $ "2"

			//Adiciona um produto no model, se ele já existir apenas soma a quantidade.
			AddProd(oModelZ52,lPriComp,aEstru[nX],nQatu,oModelSZ4:GetValue("Z4_NUM"),"2")

			If !lPriComp
				lPriComp := .T.
			EndIf
		ElseIf cTipo == "4"
			
			//Adiciona um produto no model, se ele já existir apenas soma a quantidade.
			AddProd(oModelZ53,lPriProd,aEstru[nX],nQatu,oModelSZ4:GetValue("Z4_NUM"),"1")
			
			If !lPriProd
				lPriProd := .T.
			EndIf
		EndIf
	Next nX
	//Atualiza a quantidade a comprar de cada model (só calculada no final)
	AtuQtdComp(oModelZ52)
	AtuQtdComp(oModelZ53)
	
	//Caso exista algum produto com quantidade zerada no meio, apaga
	For nX := oModelZ52:GetQtdLine() To 1 Step -1
		oModelZ52:GoLine(nX)
		If oModelZ52:GetValue("Z5_QUANT")==0 .And. !oModelZ52:IsDeleted()
			oModelZ52:DeleteLine(.T.,.T.)
		EndIf
	Next nX
		
	For nX := oModelZ53:GetQtdLine() To 1 Step -1
		oModelZ53:GoLine(nX)
		If oModelZ53:GetValue("Z5_QUANT")==0 .And. !oModelZ53:IsDeleted()
			oModelZ53:DeleteLine(.T.,.T.)
		EndIf
	Next nX
	
EndIf
	//volta para primeira linha para exibir a explosao
	oModelZ52:GoLine(1)
	oModelZ53:GoLine(1)
	oModel:GetModel( 'SZ52NIVEL' ):SetNoInsertLine( .T. )
	oModel:GetModel( 'SZ52NIVEL' ):SetNoUpdateLine( .T. )
	oModel:GetModel( 'SZ52NIVEL' ):SetNoDeleteLine( .T. )
	oModel:GetModel( 'SZ53NIVEL' ):SetNoInsertLine( .T. )
	oModel:GetModel( 'SZ53NIVEL' ):SetNoUpdateLine( .T. )
	oModel:GetModel( 'SZ53NIVEL' ):SetNoDeleteLine( .T. )
	//Refresh na view
	oView:Refresh()

Return .T.

//-------------------------------------------------------------------
/*/{Protheus.doc} MontaEstru
Monta estrutura do produto ao informa-lo no cabecalho  

@author Guilherme Spadaccia
@since 29/11/12

/*/
//-------------------------------------------------------------------
Static Function MontaEstru(cProduto,nQntPai,dData)
Local aEstruParc := {}
Local aRet       := {}
Local nX         := 1
Local nY         := 0

//Recupera grupo de perguntas da ordem de produção
Pergunte("M3M060",.F.)
aRet := M060Estru(cProduto,nQntPai,dData)

//Necessário While porque Len(aRet) é dinâmico
While nX <= Len(aRet)
	aEstruParc := M060Estru(aRet[nX][1],aRet[nX][2],dData)
	If Len(aEstruParc) > 0
		For nY := 1 To Len(aEstruParc)
			aAdd(aRet, aEstruParc[nY])
		Next nY
	EndIf
nX++
EndDo

//Recupera perguntas desta rotina
Pergunte("M3M350",.F.)

Return aRet

//-------------------------------------------------------------------
/*/{Protheus.doc} M350PreVld
Valida se o formulário pode ser salvo

@author Guilherme Spadaccia
@since 29/11/12

/*/
//-------------------------------------------------------------------
Static Function M350PreVld(oModel)
Local lRet       := .T.
Local nOperation := oModel:GetOperation()

If lRet .And. (nOperation == MODEL_OPERATION_INSERT .Or. nOperation == MODEL_OPERATION_UPDATE) 
	lRet := SmVldDtLot("SZ4",Nil)
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} M350Grv
Grava o model na tabela

@author Guilherme Spadaccia
@since 29/11/12

/*/
//-------------------------------------------------------------------
Static Function M350Grv(oModel)
Local lRet       := .F.
Local nOperation := oModel:GetOperation()

//recupera o pergunte da explosão
Pergunte("M3M350",.F.)

If nOperation == MODEL_OPERATION_DELETE
	//Exclue as Solicitações de Compras dos Itens da Explosão
	DeleteSCs()
	
EndIf

lRet := FWFormCommit( oModel )

If !Empty(M->Z4_LOTE)
	If Empty(M->Z4_DTFABRI) .Or. Empty(M->Z4_DTVALID) 
		Help(2,"DATA_LOTE",STR0047,STR0048)
		lRet := .F.
	EndIf
EndIf

//Gera novamente solicitações de compras
If lRet .And. nOperation == MODEL_OPERATION_UPDATE .And. SZ4->Z4_SCGERA == "2" 
	DeleteSCs()
	
	RecLock("SZ4",.F.)
	SZ4->Z4_SCGERA := "1"
	MsUnlock()
	
	M350GeraSC()
EndIf

If lRet .And. mv_par03 == 1 .And. nOperation == MODEL_OPERATION_INSERT
	M350GeraSC()
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} M350GeraSC
Gera a solicitacao de compras baseada no cadastro de explosao

@author Guilherme Spadaccia
@since 29/11/12

/*/
//-------------------------------------------------------------------
Function M350GeraSC(lPergunta)
Local cLocal     := ""
Local nX         := 1
Local cItem      := "01"
Local nComprou   := 0
Private aSolLot    := {}
Private aOpC1      := {}
Private cCodExpl   := ""
Default lPergunta  := .F.

If !ChkTrdExp()
	Return .F. 
EndIf
M3M350Atu(SZ4->(Recno()))
SB2->(DbSetorder(1))
SB1->(DbSetOrder(1))
SZ5->(DbSetorder(1))
If SZ4->Z4_SCGERA == "1" .And. SZ4->Z4_STATUS == "1"
	If SZ5->(DbSeek(xFilial("SZ5")+SZ4->Z4_NUM))
		cCodExpl := SZ5->Z5_NUM
		While !SZ5->(EOF()) .And. cCodExpl == SZ5->Z5_NUM 
			cLocal := SZ4->Z4_LOCAL
			If SB1->(DbSeek(xFilial("SB1")+SZ5->Z5_CODPROD)) 
				If SB1->B1_TIPO == "2"
					SB2->(DbSeek(xFilial("SB2")+SZ5->Z5_CODPROD+cLocal))
					If SZ5->Z5_QTACOM > 0
						//Array utilizado na função M060GrvSol
						Aadd(aSolLot,{SZ5->Z5_CODPROD,Iif(mv_par02 == 1,SZ5->Z5_QTACOM,SZ5->Z5_QUANT),,If(!Empty(SZ4->Z4_DATA),SZ4->Z4_DATA,dDataBase()),nX,1,,,Posicione("SB1",1,SZ5->Z5_CODPROD,"B1_LOCAL"),cItem})
						//Array utilizado na função M060GravC0
						Aadd(aOpC1  ,{SZ5->Z5_CODPROD,Iif(mv_par02 == 1,SZ5->Z5_QTACOM,SZ5->Z5_QUANT),,If(!Empty(SZ4->Z4_DATA),SZ4->Z4_DATA,dDataBase()),nX,1,,,Posicione("SB1",1,SZ5->Z5_CODPROD,"B1_LOCAL"),""})
						cItem := Soma1(cItem)
						nComprou++
					EndIf
				EndIf
			EndIf
			nX++
			SZ5->(DbSkip())
		EndDo
		If Len(aSolLot) > 0 .And. (If(lPergunta,MsgYesNo("Existem produtos que não possui saldo suficiente para criação da Ordem de Produção. Deseja criar as solicitações de compra?"),.T.))
			If M060GrvSol((mv_par01 == 1))
				RecLock("SZ4",.F.)
				SZ4->Z4_SCGERA := "2"
				MsUnlock()
			EndIf
		EndIf
	EndIf
	If !lPergunta .And. nComprou == 0
		Help(2,"SCGER",STR0041,STR0042)
	EndIf
ElseIf !lPergunta .And. SZ4->Z4_STATUS == "2"
	Help(2,"CANC",STR0018,STR0019)
ElseIf !lPergunta .And. SZ4->Z4_STATUS == "3"
	Help(2,"OPGER",STR0020,STR0019)
ElseIf !lPergunta .And. SZ4->Z4_SCGERA == "2"
	Help(2,"SCGER",STR0021,STR0019)
EndIf

//Restaura perguntas modificadas pela rotina de gerar SC
Pergunte("M3M350",.F.)
Return .T.

//-------------------------------------------------------------------
/*/{Protheus.doc} M350Canc
Verifica as condicoes para o cancelamento da explosao.

@author Guilherme Spadaccia
@since 03/12/12

/*/
//-------------------------------------------------------------------
Function M350Canc()
Local lRet      := .T.

//Atualiza status
FindOP()

If SZ4->Z4_SCGERA == "2" //Status de SC gerada
	lRet := .F.
	Help(2,"COMPRAS",STR0055,STR0057)//"Solicitação de Compras ja gerada para essa explosão."##"Exclua a solicitação antes de alterar a explosão."
EndIf
	
//Não permite Exclusão com OP gerada
If lRet .And. SZ4->Z4_STATUS == "3"  //OP Gerada
	lRet := .F.
	Help(2,'READONLY',STR0031,STR0032)//Esta OP não está mais pendente # Esta operação não é permitida.
EndIf

If lRet
	lRet := MsgYesNo(STR0037,"CANCEL")//Deseja Realmente Cancelar esta Explosão?
EndIf

If lRet
	//Exclue as Solicitações de Compras dos Itens da Explosão
	DeleteSCs()
	RecLock("SZ4",.F.)
	SZ4->Z4_STATUS := "2"
	MsUnlock()
	MsgInfo(STR0038+AllTrim(SZ4->Z4_NUM)+STR0039) //"Explosão <num> Cancelada"
EndIf 
Return


//-------------------------------------------------------------------
/*/{Protheus.doc} M350GrOP
Gera a Ordem de Producao para explosao indicada.

@author Guilherme Spadaccia
@since 03/12/12

/*/
//-------------------------------------------------------------------
Function M350GrOP()
Local aOPs       := {}
Local cMsg       := "Ordem de Produção gerada a partir da Explosão: " + SZ4->Z4_NUM
Local nDias      := 0
Local lContinua  := .T.
Private lGeraOPI   := GetMv("MV_GERAOPI")
Private lGeraSc    := .F.
Private cNumOP     := ""
Private aEstruLote := {} // Compatibilizador para geração de op de produtos intermediarios.
If !ChkTrdExp()
	Return .F. 
EndIf
//Somente gera OP se estiver pendente
If SZ4->Z4_STATUS == "1"
	lContinua := .T.
Else
	Help(2,"GRVOP",STR0031,STR0032) //"Esta Explosão não está mais pendente" # "Esta operação não é permitida"
	lContinua := .F.
EndIf

//Verifica se o produto acabado possui lote
If lContinua .And. Posicione("SB1",1,SZ4->Z4_CODPROD,"B1_RASTRO") == "L" .And. (Empty(SZ4->Z4_LOTE) .Or.;
	Empty(SZ4->Z4_DTFABRI) .Or. Empty(SZ4->Z4_DTVALID))
	//
	Help(2,"LOTE",STR0043,STR0044)
	lContinua := .F.
EndIf

//Apresenta tela perguntando a quantidade de dias para a entrega.
If lContinua
	lContinua := GetDias(@nDias)
EndIf

If(lContinua) .And. M350GeraSC(.T.)
	//Recupera grupo de perguntas da ordem de produção
	Pergunte("M3M060",.F.)
	
	SZ5->(DbSetOrder(1))
	If SZ5->(DbSeek(xFilial("SZ5")+SZ4->Z4_NUM))
	
		//Adiciona no array o produto final que sera produzido
		aAdd(aOPs, {	SZ4->Z4_CODPROD,; 	// Código do Produto
						SZ4->Z4_LOCAL,;		// Armazem
						SZ4->Z4_QUANT,;			// Quantidade
						SZ4->Z4_CODUM,;		// Unidade de Medida
						SMConvUM(SZ4->Z4_LOCAL,SZ4->Z4_QUANT,"2") ,; // Quantidade na segunda unidade de medida 
						SZ4->Z4_SEGUM,;		// Segunda Unidade de Medida
						nDias,;			// Prazo em dias
						"",;			// Pedido de Venda
						Posicione("SB1",1,SZ4->Z4_CODPROD,"B1_RASTRO"),;//Possui Lote
						SZ4->Z4_LOTE,;//lote
						SZ4->Z4_DTFABRI,;//data de fabricação
						SZ4->Z4_DTVALID})//data de validade
		If Len(aOPs) > 0
			//Carrega para memoria
			M->Z4_CODPROD := SZ4->Z4_CODPROD
			M->Z4_LOCAL   := SZ4->Z4_LOCAL
			If GrvOP(aOPs, cMsg) //se a inclusão da OP e das OPIs funcionar corretamente
				MsgInfo("OP número: " + cNumOP + " foi criada.","OP Criada")
				RecLock("SZ4",.F.)
				SZ4->Z4_OP := cNumOP + '01001'
				SZ4->Z4_STATUS := "3"
				MsUnlock()
			EndIf
		EndIf
		
	EndIf
	//Recupera grupo de perguntas da ordem de produção
	Pergunte("M3M350",.F.)
EndIf

Return

/*/{Protheus.doc} GetQatu
Retorna a quantidade disponível em estoque atualmente, considerando,
ou não, OPS pendentes

@param aEstru Tipo: ARRAY Dados do produto
@author Felipe Leno
@since 20/12/2012

/*/
Static Function GetQatu(aEstru,lSaldo)
Local nQtdAtu     := 0
Local lConsEst    := mv_par02 == 1  //Considera estoque?
Local lConsOP     := mv_par01 == 1  //Considera OPs pendentes
Local lValidLote  := mv_par04 == 2  //Considera todos os lotes no "Saldos em Estoque"
Default lSaldo     := .F.
//Somente calcula quantidade atual se considera estoque.
If(lConsEst)
	//Recupera grupo de perguntas da ordem de produção
	Pergunte("M3M060",.F.)
	
	//Função q determina qual estoque possue o saldo
	nQtdAtu := AlocSald( { aEstru[1],aEstru[3],aEstru[7],aEstru[8],aEstru[9] } ,aEstru[2],,lConsOP,.F.,lValidLote)
 	If lSaldo
 		nQtdAtu := ChkSalExpl(aEstru[1],aEstru[3],nQtdAtu)
	EndIf
	//Recupera perguntas desta rotina
	Pergunte("M3M350",.F.)
EndIf

Return nQtdAtu

/*/{Protheus.doc} GetDias
Possibilita ao usuário digitar a quantidade de dias para entrega.
Passa por referência a quantidade de dias digitados e retorna se foi
clicado em OK.

@param nDias Tipo: NUMERIC Modificará esta variável para a quantidade de dias para 
entrega preenchido pelo usuário.
@author Felipe Leno
@since 26/12/2012

/*/
Static Function GetDias(nDias)
Local lRet       := .T.

DEFINE MSDIALOG oDlg FROM  94,1 TO 240,293 TITLE OemToAnsi(STR0027) PIXEL //"Inclusão da OP"

@ 10,17 Say OemToAnsi("Dias para Entrega: ") SIZE 150,15 OF oDlg PIXEL
@ 10,80 MSGET nDias Picture "@E 999" When .T. OF oDlg HASBUTTON VALID Positivo(nDias) PIXEL SIZE 35,9

@ 40,17 BUTTON STR0028 SIZE 45 ,10 FONT oDlg:oFont ACTION (oDlg:End()) OF oDlg PIXEL //"Incluir"
@ 40,80 BUTTON STR0026 SIZE 45 ,10 FONT oDlg:oFont ACTION (lRet := .F.,oDlg:End()) OF oDlg PIXEL //"Cancelar"

ACTIVATE MSDIALOG oDlg CENTERED


Return lRet
//-------------------------------------------------------------------
/*/{Protheus.doc} AddProd
Adiciona produto no Model, primeiramente procura por ele na estrutura 
atual.

@param oModel Tipo: OBJECT Grid a ser adicionado
@param lPriComp Tipo: BOOLEAN primeiro produto?
@param aEstru Tipo: ARRAY Estrutura
@param nQatu Tipo: NUMERIC Quantidade Atual.
@author Felipe Leno
@since 26/12/2012

/*/
//-------------------------------------------------------------------
Static Function AddProd(oModel,lPriComp,aEstru,nQatu,cNum,cTipo)
Local lFound       := .T. //Produto encontrado no model?

//Procura no model se já existe este produto, posicionando no lugar correto.
lFound := SeekModel(oModel,lPriComp,aEstru[1])

//Se já existe o produto no model, apenas a quantidade será atualizada
If lFound
	oModel:SetValue("Z5_QUANT"   , aEstru[2] + oModel:GetValue("Z5_QUANT"))
Else
	oModel:SetValue("Z5_NUM"     , cNum )
	oModel:SetValue("Z5_CODPROD" , aEstru[1])
	oModel:SetValue("Z5_DESCPROD", POSICIONE("SB1",1, aEstru[1],"B1_DESCRI"))
	oModel:SetValue("Z5_SLDESTQ" , nQatu)
	oModel:SetValue("Z5_LOCAL"   , POSICIONE("SB1",1, aEstru[1],"B1_LOCAL"))
	oModel:SetValue("Z5_QUANT"   , aEstru[2])
	oModel:SetValue("Z5_TIPO"    , cTipo)
EndIf

Return
//-------------------------------------------------------------------
/*/{Protheus.doc} SeekModel
Procura no Model um determinado produto, se localizar, posiciona na linha,
caso contrário, cria uma nova linha.

@param oModel Tipo: OBJECT Grid a ser posicionado
@param lPriComp Tipo: BOOLEAN primeiro produto?
@param cCodProd Tipo: ARRAY Código do produto
@author Felipe Leno
@since 26/12/2012

/*/
//-------------------------------------------------------------------
Static Function SeekModel(oModel,lPriComp,cCodProd)
Local lRet      := .F.
Local nI          := 1
Local nLen        := oModel:Length()
Local cCod        := ""

//Compara o código de cada produto até localizar o procurado
While nI<=nLen .And. !lRet
	oModel:GoLine(nI)
	cCod := oModel:GetValue("Z5_CODPROD")

	//Se é o produto procurado, marca como encontrado, caso contrário, procura o próximo
	If cCod==cCodProd .And. !oModel:IsDeleted()
		lRet := .T.
	Else
		nI++
	EndIf
EndDo

//Se não encontrou, cria uma nova linha
If !lRet .And. lPriComp
	oModel:AddLine(.T.)
EndIf


Return lRet
//-------------------------------------------------------------------
/*/{Protheus.doc} AtuQtdComp
Atualiza a quantidade a compra/fabricar para todos os produtos do model
informado

@param oModel Tipo: OBJECT Grid a ser atualizado

@obs é necessário fazer essa atualização pela posibilidade de resultar
em uma quantidade a compra negativa, necessitando zerar essa quantidade,
caso ela fosse zerada e o produto fosse adicionado novamente ao model,
a quantidade a comprar calculada estaria incorreta.

@author Felipe Leno
@since 26/12/2012

/*/
//-------------------------------------------------------------------
Static Function AtuQtdComp(oModel)
Local nI     := 0
Local nQtd   := 0

For nI := 1 To oModel:Length()
	oModel:GoLine(nI)
	//se o saldo em estoque for negativo considera que deve comprar apenas a quantidade a produzir.
	If oModel:GetValue("Z5_SLDESTQ") < 0
		nQtd := oModel:GetValue("Z5_QUANT") - 0
	Else
		//Calcula a quantidade a comprar
		nQtd := oModel:GetValue("Z5_QUANT") - oModel:GetValue("Z5_SLDESTQ")	
	EndIf
	//Caso resulte em número negativo, significa que há mais quantidades que o necessário em estoque.
	If nQtd < 0
		nQtd := 0
	EndIf  
	
	//Atualiza no Model.
	oModel:SetValue("Z5_QTACOM"  , nQtd)
Next

Return
//-------------------------------------------------------------------
/*/{Protheus.doc} DeleteSCs
Exclui todas as SCs vinculadas à explosão

@author Felipe Leno
@since 28/12/2012

/*/
//-------------------------------------------------------------------
Static Function DeleteSCs()
Local lRet        := .F.
Local aSCs        := {} //Array com o número das solicitações que tiveram linhas excluídas
Local nI          := 0

//Posiciona no primeiro Item
SZ5->(DbSetOrder(1))
SZ5->(DbSeek(xFilial("SZ5")+SZ4->Z4_NUM))
While SZ5->( !EOF() .And. Z5_FILIAL==xFilial("SZ5") .And. Z5_NUM==SZ4->Z4_NUM)	
	//Caso haja SC registrada
	If !Empty(SZ5->Z5_SC)
		//Exclui linha da SC
		If SC1->(DBSeek(xFilial("SC0")+SZ5->Z5_SC))
			//Se achar a sc no array, não precisa adicionar novamente.
			If AScan(aSCs,SC1->C1_NUMSOL)==0
				Aadd(aSCs,SC1->C1_NUMSOL)
			EndIf
			RecLock("SC1",.F.)
			lRet := SMAvalSC(2,"SC1") .Or. lRet //Atualiza estoque
			DBDelete()
			MsUnlock()		
		EndIf
	EndIf
	
	SZ5->(DBSkip())
EndDo

If lRet
	SmIntegEst()//Envia Saldo em Estoque dos produtos para PDV
EndIf

//Para cada solicitação no array, verifica se deve excluir cabeçalho
For nI := 1 To Len(aSCs)
	//Caso não encontre registros na SC1, significa que pode excluir o cabeçalho.
	If !SC1->(DBSeek(xFilial("SC1")+aSCs[nI]))
		SC0->(DBSeek(xFilial("SC0")+aSCs[nI]))
		RecLock("SC0")
		DBDelete()
		MsUnlock()
	EndIf
Next

Return 

//-------------------------------------------------------------------
/*/{Protheus.doc} M3M350Imp
Efetua a impressão da Explosão posicionada

@author Felipe Leno
@since 02/01/2013

/*/
//-------------------------------------------------------------------
Function M3M350Imp()

//Imprime relatório de Explosão por Itens
SM3C940(.T.)
//Restaura grupo de perguntas
Pergunte("M3M350",.F.)

Return

/*/{Protheus.doc} GetNum
Efetua a impressão da Explosão posicionada

@author Bruno Akyo Kubagawa
@since 13/12/2013
/*/
Static Function GetNum()
Local nRecSZ4    := 0
Local nOrdSZ4    := 0
Local cRet       := GetSXENum("SZ4","Z4_NUM")

nRecSZ4 := SZ4->(Recno())
nOrdSZ4 := SZ4->(IndexOrd())
SZ4->(DbSetOrder(1))
If SZ4->(DbSeek(xFilial("SZ4")+cRet))
	SZ4->(DBGOBOTTOM())
	cRet := StrZero(Val(SZ4->Z4_NUM) + 1,TamSx3("Z4_NUM")[1])
EndIf

SZ4->(DbSetOrder(nOrdSZ4))
SZ4->(DbGoTo(nRecSZ4))

Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} RetExplo
Abre um SelectBox com as explosões

@Param nOper - Operação 	que esta sendo realizada. 1=OP, 2=SC

@author Guilherme Spadaccia
@since 30/12/2013

/*/
//-------------------------------------------------------------------
Static Function RetExplo(nOper)

Local aRet       := {}
Local aHeader    := {}
Local aEdit      := {}
Local cCond      := ""
Local nOrder     := 1
Local nX         := 0
Local bOnConfirm := {|aRegs|ConfLB(aRegs)}

If nOper == 1
	cCond := 'SZ4->Z4_FILIAL == xFilial("SZ4") .And. SZ4->Z4_STATUS == "1" .And. LotExpl()' //apenas as explosões que nao geraram OP
Else
	cCond := 'SZ4->Z4_FILIAL == xFilial("SZ4") .And. SZ4->Z4_SCGERA == "1" .And. SZ4->Z4_STATUS == "1"' //apenas as explosões que nao geraram SC e nem OP	
EndIf

aHeader := ArrSetHead("SZ4", {"Z4_NUM", "Z4_CODPROD", "Z4_LOCAL", "Z4_QUANT", "Z4_DATA", "Z4_LOTE", "Z4_DTFABRI", "Z4_DTVALID"} )

If nOper == 1
	aAdd(aHeader,{"Num. Dias",;
					"0",;//força que o campo tenha o valor 0
					"@E 999",;
					3,;
					0,;
					"",;
					"",;
					"N",;
					"",;
					"",;
					"",;
					"",;
					.F.,;
					.F.,;
					"",;
					""})
	
	aEdit := {9}
	
	aRet := RegSelect(aHeader, "SZ4", cCond, nOrder, "Selecione as explosões",,.T.,aEdit,bOnConfirm)
Else
	aRet := RegSelect(aHeader, "SZ4", cCond, nOrder, "Selecione as explosões",,.T.,,)
EndIf

Return aRet

//-------------------------------------------------------------------
/*/{Protheus.doc} ConfLB
Validação do OK da função ShowSet

@Param aRegs - Array com os registros do listbox

@author Guilherme Spadaccia
@since 30/12/2013

/*/
//-------------------------------------------------------------------
Function ConfLB(aRegs)
Local lRet       := .T.
Local nX         := 0

For nX := 1 To Len(aRegs)
	If aRegs[nX][1] == .T. .And. aRegs[nX][10] == 0
		If !MsgYesNo(STR0058,STR0059)
			lRet := .F.
		EndIf
		Exit
	EndIf
Next nX

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} VldProdExp
Valida os produtos para definir quais terão SC geradas

@Param aExp - Array com as explosoes que serão processadas
@Param nOper - Operação 	que esta sendo realizada. 1=OP, 2=SC

@author Guilherme Spadaccia
@since 30/12/2013

/*/
//-------------------------------------------------------------------
Static Function VldProdExp(aExp, nOper)
Local nX         := 0
Local nY         := 0
Local nPos       := 0
Local nPos1      := 0
Local nLoc       := 0
Local aRet       := {}
Local aProdPai   := {}
Local aProdFil   := {}
Local cProduto   := ""
Local cProdutoCab := ""
Local nQtnPai    := 0
Local dData
Local aEstru     := {}
Local aAux       := {}
Local nQtdTotCom := 0
Local nQtdTot    := 0
Local nPosaRet   := 0
Local nQtdCom    := 0
Local nQtd       := 0
Local nTam       := 0
Local aAux1      := {}

DbSelectArea("SZ5")
DbSetOrder(1)

DbSelectArea("SZ4")
SZ4->(DbSetOrder(1))
For nX := 1 To Len(aExp)
	If SZ4->(DbSeek(xFilial("SZ4")+aExp[nX][1]))
		cProduto := SZ4->Z4_CODPROD
		nQntPai  := SZ4->Z4_QUANT
		dData := SZ4->Z4_DATA
		
		If (nPos := aScan(aProdPai,{|X| X[1] == cProduto})) == 0
			aAdd(aProdPai,{cProduto,dData,nQntPai,SZ4->(Recno())})
		Else
			aProdPai[nPos][3] += nQntPai
		EndIf
		M3M350Atu(SZ4->(Recno()))
		If SZ5->(DbSeek(xFilial("SZ5")+aExp[nX][1]))
			While SZ5->(!EOF()) .And. SZ5->Z5_NUM == aExp[nX][1]
				If SZ5->Z5_TIPO != nOper //.Or. SZ5->Z5_QTACOM == 0 
					SZ5->(DbSkip())
					Loop
				EndIf
				// Sétima posição guarda a quantidade atual em estoque. Inicia Com Zero e depois atualiza esse valor.
				Aadd(aRet, {SZ5->Z5_NUM,SZ5->Z5_CODPROD,SZ5->Z5_TIPO,SZ5->Z5_QTACOM,SZ5->Z5_QUANT,aExp[nX][5],0,cProduto})
				If (nPos := aScan(aProdFil,{|X| X[1] == cProduto})) == 0
					aAdd(aProdFil, {cProduto,{{SZ5->Z5_CODPROD,SZ5->Z5_QTACOM,SZ5->Z5_QUANT,Len(aRet)}}} )
				Else
					If (nPos1 := aScan(aProdFil[nPos][2], {|X| X[1] == SZ5->Z5_CODPROD})) == 0
						aAdd(aProdFil[nPos][2],{SZ5->Z5_CODPROD,SZ5->Z5_QTACOM,SZ5->Z5_QUANT,Len(aRet)})
					Else
						aProdFil[nPos][2][nPos1][2] += SZ5->Z5_QTACOM
						aProdFil[nPos][2][nPos1][3] += SZ5->Z5_QUANT
						aProdFil[nPos][2][nPos1][4] := Len(aRet)
					EndIf
				EndIf
			SZ5->(DbSkip())
			End
		EndIf
	EndIf

Next nX

For nX := 1 To Len(aProdPai)
	cProduto := aProdPai[nX][1]
	cProdutoCab := cProduto
	dData := aProdPai[nX][2]
	nQntPai := aProdPai[nX][3]
	SZ4->(DbGoTo(aProdPai[nX][4]))
	aEstru := MontaEstru(cProduto,nQntPai,dData)
	aEstru := SomaProd(aEstru)
	nPos := aScan(aProdFil,{|X| X[1] == cProduto}) 
	If nPos > 0
		aAux := aProdFil[nPos][2] 
		For nY := 1 To Len(aEstru)
			If (nPos := aScan(aAux,{|X| X[1] == aEstru[nY][1]})) > 0
				nQtdTotCom := aAux[nPos][2]
				nPosaRet := aScan(aRet,{|X| X[1] == SZ4->Z4_NUM .And. X[2] == aAux[nPos][1]})
				nQtdNec := aEstru[nY][2]
				nQtdAtu := GetQatu(aEstru[nY],.T.)
				If nPosaRet > 0 
					aRet[nPosaRet][7]:=nQtdAtu // Quantidade atual
					If nQtdAtu >= 0 .And. nQtdTotCom == 0 .And. nQtdNec > nQtdAtu
						aRet[nPosaRet][4] := nQtdNec - nQtdAtu
					ElseIf nQtdAtu >= 0 .And. (nQtdTotCom + nQtdAtu) < nQtdNec
						aRet[nPosaRet][4] += nQtdNec-(nQtdTotCom + nQtdAtu) //aRet[nPosaRet][4] += nQtdAtu
					ElseIf nQtdTotCom == 0
						cProduto := aAux[nPos][1]
						While (nPos := aScan(aRet,{ |X| X[2] == cProduto .And. X[8] == cProdutoCab} )) > 0
							aDel(aRet,nPos)
							aSize(aRet,Len(aRet)-1)					
						EndDo
					EndIf
				EndIf
			EndIf
		Next
	EndIf
Next
Return aRet

//-------------------------------------------------------------------
/*/{Protheus.doc} M350GeraSC
Gera a solicitacao de compras baseada no cadastro de explosao

@author Guilherme Spadaccia
@since 29/11/12

/*/
//-------------------------------------------------------------------
Function M350GrMult(lPergunta,aExpl)
Local nX         := 1
Local cItem      := "01"
Local aProd      := {}
Local lSolGer    := .F.
Local lRet       := .T.
Local lOk        := .F.
Private aSolLot    := {}
Private aOpC1      := {}
Private cCodExpl   := ""

Default lPergunta  := .F.
Default aExpl :=  Nil

If !ChkTrdExp()
	Return .F. 
EndIf
If ValType(aExpl) == "U"
	aExpl      := RetExplo(2)
EndIf

Pergunte("M3M350",.F.)

If Len(aExpl) > 0
	aProd := VldProdExp(aExpl,"2")
	//Organiza o array aProd baseado no código do produto
	aSort(aProd,,,{|x,y|x[2] < y[2]})
	
	If Len(aProd) > 0

		For nX := 1 To Len(aProd)
			If SZ4->(DbSeek(xFilial("SZ4")+aProd[nX][1]))
				lOk := SZ4->Z4_SCGERA == "1"
				Exit
			EndIf			
		Next

		If lPergunta 
			If lOk
				lRet := MsgYesNo("Existem produtos que não possui saldo suficiente para criação da Ordem de Produção. Deseja criar as solicitações de compra?")
			EndIf
		EndIf		
		
		If lRet	.And. lOk	
			For nX := 1 To Len(aProd)
				//Array utilizado na função M060GrvSol
				Aadd(aSolLot,{aProd[nX][2],Iif(mv_par02 == 1,aProd[nX][4],aProd[nX][5]),,If(!Empty(aProd[nX][6]),aProd[nX][6],dDataBase()),nX,1,,,Posicione("SB1",1,aProd[nX][2],"B1_LOCAL"),cItem,aProd[nX][1],aProd[nX][7]})
				//Array utilizado na função M060GravC0
				Aadd(aOpC1,{aProd[nX][2],Iif(mv_par02 == 1,aProd[nX][4],aProd[nX][5]),,If(!Empty(aProd[nX][6]),aProd[nX][6],dDataBase()),nX,1,NIL,Posicione("SB1",1,aProd[nX][2],"B1_LOCAL"),"",""})
				cItem := Soma1(cItem)
			Next nX

			
			If Len(aSolLot) > 0
				If M060GrvSol((mv_par01 == 1))
					For nX := 1 To Len(aProd)
						If SZ4->(DbSeek(xFilial("SZ4")+aProd[nX][1]))
							RecLock("SZ4",.F.)
							SZ4->Z4_SCGERA := "2"
							MsUnlock()
						EndIf
					Next nX
				EndIf
			EndIf
		EndIf
	ElseIf !lPergunta
		Help(2,"NENHUM_REG","Dentre as explosões selecionadas nenhuma tem materias a serem comprados.","Verifique as explosões selecionadas.")
	EndIf
EndIf

//Restaura perguntas modificadas pela rotina de gerar SC
Pergunte("M3M350",.F.)
Return .T.

//-------------------------------------------------------------------
/*/{Protheus.doc} M350GrOPMl
Gera OP das explosões selecionadas

@author Guilherme Spadaccia
@since 29/11/12

/*/
//-------------------------------------------------------------------
Function M350GrOPMl()
Local aExpl      := {}
Local aOps       := {}
Local nX         := 0
Local nI         := 0
Local aAux       := {}
Local oLogger    := Logger():New("Ordens de Produção")
Local cMsg       := "Ordem de Produção gerada a partir da Explosão: "
Private lGeraOPI   := GetMv("MV_GERAOPI")
Private lGeraSc    := .F.
Private cNumOP     := ""
Private aEstruLote := {} // Compatibilizador para geração de op de produtos intermediarios.
If !ChkTrdExp()
	Return .F. 
EndIf
aExpl := RetExplo(1)
aAux := aClone(aExpl)
aExpl := OrgOp(aExpl)

If Len(aExpl) > 0 .And. M350GrMult(.T.,aAux)
	//Recupera grupo de perguntas da ordem de produção
	Pergunte("M3M060",.F.)
	
	For nX := 1 To Len(aExpl)
		
		SZ4->(DbSeek(xFilial("SZ4")+aExpl[nX][4][1]))
		
		aAdd(aOPs, {	aExpl[nX][1],; 	// Código do Produto
						aExpl[nX][2],;		// Armazem
						aExpl[nX][3],;			// Quantidade
						SZ4->Z4_CODUM,;		// Unidade de Medida
						SMConvUM(aExpl[nX][2],aExpl[nX][3],"2") ,; // Quantidade na segunda unidade de medida 
						SZ4->Z4_SEGUM,;		// Segunda Unidade de Medida
						aExpl[nX][8],;			// Prazo em dias
						"",;			// Pedido de Venda
						Posicione("SB1",1,aExpl[nX][1],"B1_RASTRO"),;//Possui Lote
						aExpl[nX][5],;//lote
						aExpl[nX][6],;//data de fabricação
						aExpl[nX][7]})//data de validade
		
		If Len(aOPs) > 0
			//Carrega para memoria
			M->Z4_CODPROD := aExpl[nX][1]
			M->Z4_LOCAL   := aExpl[nX][2]
			If GrvOP(aOPs, cMsg+Join(aExpl[nX][4],", ")+"  ") //se a inclusão da OP e das OPIs funcionar corretamente
				oLogger:Put(STR0052,STR0053 + cNumOP + STR0054)//OP Criada ## op número: ## foi criada
				
				//Atualiza as explosões com o numero da OP gerada e altera seu status 
				For nI := 1 To Len(aExpl[nX][4])
					If SZ4->(DbSeek(xFilial("SZ4")+aExpl[nX][4][nI]))
						RecLock("SZ4",.F.)
						SZ4->Z4_OP := cNumOP + '01001'
						SZ4->Z4_STATUS := "3"
						MsUnlock()
					EndIf
				Next nI
			EndIf
			aOps := {}
		EndIf
	Next nX

	oLogger:Show()
EndIf

oLogger:Finalize()

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} OrgOp
Aglutina as Ordens de Produção

@Param aExp - Array com as explosoes

@author Guilherme Spadaccia
@since 30/12/2013

/*/
//-------------------------------------------------------------------
Static Function OrgOp(aExp)
Local aRet       := {}
Local nX         := 0
Local nPos       := 0

For nX := 1 To Len(aExp)
	nPos := aScan(aRet,{|x| /*Produto*/x[1] == aExp[nX][2] .And. /*Armazem*/x[2] == aExp[nX][3] .And.;
		                    /*Lote*/ x[5] == aExp[nX][6] .And. /*Fabricacao*/x[6] == aExp[nX][7] .And.;
		                    /*Valid*/x[7] == aExp[nX][8] .And. /*Dias*/x[8] == aExp[nX][9]})
	
	If nPos > 0
		aRet[nPos][3] += aExp[nX][4]
		aAdd(aRet[nPos][4],aExp[nX][1])
	Else
		//--------{Produto    ,Armazem    ,Quantidade ,Explosao     ,Lote       ,Fabricacao ,Validade   ,NumDias    } 
		aAdd(aRet,{aExp[nX][2],aExp[nX][3],aExp[nX][4],{aExp[nX][1]},aExp[nX][6],aExp[nX][7],aExp[nX][8],aExp[nX][9]})
	EndIf
	
Next

Return aRet

//-------------------------------------------------------------------
/*/{Protheus.doc} LotExpl
Valida se a explosão possui lote

@author Guilherme Spadaccia
@since 30/12/2013

/*/
//-------------------------------------------------------------------
Function LotExpl()
Local lRet       := .T.

//Verifica se o produto acabado possui lote
If Posicione("SB1",1,SZ4->Z4_CODPROD,"B1_RASTRO") == "L" .And. (Empty(SZ4->Z4_LOTE) .Or.;
	Empty(SZ4->Z4_DTFABRI) .Or. Empty(SZ4->Z4_DTVALID))
	//
	lRet := .F.
EndIf

Return lRet 

//-------------------------------------------------------------------
/*/{Protheus.doc} SZ4InitPad
Iniciador padrão dos campos de SC e OP da SZ4 

@author Guilherme Spadaccia
@since 23/01/2013

/*/
//-------------------------------------------------------------------
Function SZ4InitPad(cBusca, lBrow)
Local cRet       := ""
Local aArea      := GetAreas({"SZ5"})
Local cNum       := Iif(lBrow,SZ4->Z4_NUM,M->Z4_NUM)
Local cOP        := Iif(lBrow,SZ4->Z4_OP,M->Z4_OP)

SZ5->(DbSetOrder(1))
If cBusca == "SC"
	If SZ5->(DbSeek(xFilial("SZ5")+cNum))
		While SZ5->(!EOF()) .And. SZ5->Z5_NUM ==cNum
			If !Empty(SZ5->Z5_SC)
				cRet := Left(SZ5->Z5_SC,6)
				Exit
			EndIf
			SZ5->(DbSkip())
		End
	EndIf
ElseIf cBusca == "OP"
	If !Empty(cOP)
		cRet := Left(cOP,6)
	EndIf
EndIf

RestAreas(aArea)

Return cRet

/*/{Protheus.doc} ChkSalExpl
Checar o saldo do produto relacionadas somentes as explosoes anteriores que estão como abertas e não geraram SC.

@author Bruno Akyo Kubagawa
@since 04/04/2014

/*/
Static Function ChkSalExpl(cCodProd,cLocal,nSldAtu)
Local nCount     := 0
Local cWhere     := ""
Local aSolic     := {}
Local nSolicit   := 0
Local nSaldo     := 0
Local nRet       := 0
Local nOrd       := 2
Local aArea      := GetAreas({"SZ4","SZ5"})
Default cCodProd   := ""
Default cLocal     := ""
Default nSldAtu    := 0

// nSldAtu - saldo em estoque
If !Type("M->Z4_NUM") == "C"
	M->Z4_NUM := SZ4->Z4_NUM
EndIf

If !Empty(cCodProd)

	cWhere := "Z4_FILIAL == ?xFilial('SZ4')?"
	cWhere += " .And. Z4_NUM < '" + M->Z4_NUM + "'"
	cWhere += " .And. Z4_STATUS == '1'"
	XSELECT #(Z4_FILIAL), #(Z4_NUM), #(Recno());
		FROM (TAB SZ4 ;
				WHERE &cWhere ;
				ORDER 1 ;
				) ;
		PROC (AddExpSol(@nSaldo, aLine, cCodProd, cLocal))
	
	nRet := (nSldAtu - nSaldo)
EndIf

RestAreas(aArea)

Return nRet

/*/{Protheus.doc} AddExpSol
Adiciona o saldo do produto relacionadas somentes as explosoes anteriores que estão como abertas e não geraram SC.

@author Bruno Akyo Kubagawa
@since 04/04/2014

/*/
Static Function AddExpSol(nQtd, aLine, cCodProd, cLocal)

DbSelectArea("SZ5")
SZ5->(DbSetOrder(1)) // Z5_FILIAL+Z5_NUM+Z5_CODPROD
If SZ5->(DbSeek(aLine[1]+aLine[2]))
	Do While SZ5->(!Eof()) .And. SZ5->Z5_FILIAL == aLine[1] .And. SZ5->Z5_NUM == aLine[2]
		If SZ5->Z5_CODPROD == cCodProd .And. SZ5->Z5_LOCAL == cLocal
			nQtd+=SZ5->Z5_QUANT
		EndIf
		SZ5->(DbSkip())		
	EndDo
EndIf

Return

/*/{Protheus.doc} M3M350Atu
Atualiza o saldo e a quantidade necessaria de compra

@author Bruno Akyo Kubagawa
@since 04/04/2014

/*/
Static Function M3M350Atu(nRecSZ4)
Local lRet       := .T.
Local cProduto   := ""
Local nQntPai    := 0
Local dData
Default nRecSZ4    := 0

If nRecSZ4 > 0

	DbSelectArea("SZ4")
	SZ4->(DbGoTo(nRecSZ4))
	cProduto := SZ4->Z4_CODPROD
	nQntPai  := SZ4->Z4_QUANT
	dData := SZ4->Z4_DATA
	If SZ4->Z4_STATUS == "1" .And. Empty(SZ4->Z4_OP) .And. SZ4->Z4_SCGERA == "1"
		//Monta array com a estrutura do produto
		aEstru := MontaEstru(cProduto,nQntPai,dData)
		aEstru := SomaProd(aEstru)
		Pergunte("M3M350",.F.)
		DbSelectArea("SZ5")
		SZ5->(DbSetOrder(1))
		If SZ5->(DbSeek(xFilial("SZ5")+SZ4->Z4_NUM))
			Do While SZ5->(!Eof()) .And. SZ5->Z5_FILIAL == xFilial("SZ5") .And. SZ5->Z5_NUM == SZ4->Z4_NUM
				If Empty(SZ5->Z5_SC) .And. (nPos := aScan(aEstru,{ |X| X[1] == SZ5->Z5_CODPROD .And. X[3] == SZ5->Z5_LOCAL })) > 0
					nQatu := GetQatu(aEstru[nPos],.T.)
					SZ5->(RecLock("SZ5",.F.))
					SZ5->Z5_SLDESTQ := nQatu
					SZ5->Z5_QUANT := aEstru[nPos][2]
					If nQatu > 0 .And. (aEstru[nPos][2] - nQatu) > 0
						SZ5->Z5_QTACOM := SZ5->Z5_QUANT - SZ5->Z5_SLDESTQ
					ElseIf nQatu <= 0
						If nQatu == 0
							SZ5->Z5_SLDESTQ := 0
						EndIf
						SZ5->Z5_QTACOM := SZ5->Z5_QUANT 
					Else
						SZ5->Z5_QTACOM := 0
					EndIf
					SZ5->(MsUnLock())
				EndIf		
				SZ5->(DbSkip())
			EndDo
		EndIf
	EndIf
EndIf

Return lRet

/*/{Protheus.doc} SomaProd
Soma as quantidades para o mesmo produto da estrutura do produto acabado

@author Bruno Akyo Kubagawa
@since 04/04/2014

/*/
Static Function SomaProd(aEstrutura)
Local aRet      := {}
Local i
Local nPos

For i := 1 To Len(aEstrutura)
	If (nPos := aScan(aRet, { |X| X[1] == aEstrutura[i][1] .And. X[3] == aEstrutura[i][3] .And. X[4] == aEstrutura[i][4] .And. X[5] == aEstrutura[i][5] .And. X[8] == aEstrutura[i][8] .And. X[9] == aEstrutura[i][9]})) == 0
		aAdd(aRet,aEstrutura[i])
	Else
		aRet[nPos][2] += aEstrutura[i][2]
	EndIf
Next

Return aRet

/*/{Protheus.doc} M3M350Alt
Função responsavel pela alteração

@author Bruno Akyo Kubagawa
@since 04/04/2014

/*/
Function M3M350Alt()
Local oModel     := FwLoadModel("SM3M350")
	
	If SZ4->(!Eof()) .And. SZ4->(!Bof())
		If SZ4->Z4_STATUS == "1"
			M3M350Atu(SZ4->(Recno()))
		EndIf
		oModel:SetOperation( MODEL_OPERATION_UPDATE )
		oModel:Activate()
		FWExecView("ALTERAR","SM3M350", MODEL_OPERATION_UPDATE, , , , , , , , , oModel)
	EndIf
Return

/*/{Protheus.doc} M3M350View
Função responsavel pela visualização

@author Bruno Akyo Kubagawa
@since 04/04/2014

/*/
Function M3M350View()
Local oModel     := FwLoadModel("SM3M350")
	
	If SZ4->(!Eof()) .And. SZ4->(!Bof())
		If SZ4->Z4_STATUS == "1"
			M3M350Atu(SZ4->(Recno()))
		EndIf
		oModel:SetOperation( MODEL_OPERATION_VIEW )
		oModel:Activate()
		FWExecView("VISUALIZAR","SM3M350", MODEL_OPERATION_VIEW, , , , , , , , , oModel)
	EndIf
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} TemEstru
Verifica se o produto tem estrutura cadastrada.

@param cProd, Character, Código do Produto
@Return lRet, Boolean, .T. Caso a estrutura do produto seja encontrada.

@author Paulo Barbosa
@since 30/09/2014
/*/
//-------------------------------------------------------------------
Function TemEstru(cProd)
Local lRet := .T.
DbSelectArea("SG1")
DbSetOrder(1)

If !( DbSeek(xFilial("SG1")+cProd) )
	SmHelp(2, "ESTRUTURA", STR0062, STR0063)
	lRet := .F.
EndIf

Return lRet

/*/{Protheus.doc} ChkTrdExp
Verifica se já existe uma thread da rotina explosão em execução, para evitar erros.

@return lRet
@author bruno.santos
@since 02/06/2016
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ChkTrdExp()
Local aInfo      := {}
Local nID        := 0
Local nI         := 0
Local lRet       := .T.
Local cMsg1      := ""
Local cMsg2      := ""
Local cEnv       := GetEnvServer()
aInfo      := GetUserInfoArray()
nID        := ThreadID()
For nI := 1 To Len(aInfo)
	If  aInfo[nI][3] <> nID .And. ("SM3M350" $  Upper(aInfo[nI][11])) .And. Upper(AllTrim(cEnv)) ==  Upper(AllTrim(aInfo[nI][6]))
		cMsg1 := "A rotina de explosão já se encontra em execução pelo usuário: "+AllTrim(aInfo[nI][1])+" - estação: "+AllTrim(aInfo[nI][2])
		cMsg2 := "Esta operação não permite execução simultânea. Solicite o fechamento para o outro usuário."
		SmHelp(2,"Explosão", cMsg1, cMsg2)
		lRet       := .F.		
	EndIf
Next nI

Return lRet 