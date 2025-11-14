#INCLUDE "GFEA057.ch"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"
 
//-------------------------------------------------------------------
/*/{Protheus.doc} GFEA057

Confirmação/Desconfirmação e cancelamento de pré-faturas

@author Jorge Matos Valcanaia
@since 27/10/09
@version 1.0
/*/
//------------------------------------------------------------------- 

Function GFEA057()
LOCAL CFILTRO                        
Private oBrowse

If !Pergunte("GFEA057",.T.)
	return 
Endif

oBrowse := FWMBrowse():New()                                                                                                     
oBrowse:SetAlias("GWJ")										// Alias da tabela utilizada
oBrowse:SetMenuDef("GFEA057")				  			    // Nome do fonte onde esta a função MenuDef
oBrowse:SetDescription(STR0001)	    // Descrição do browse //"Aprovação e Cancelamento de Pré-faturas"
oBrowse:AddLegend( "GWJ_SIT=='1'", "GRAY" , STR0002  )  // Legenda //"Pendente"
oBrowse:AddLegend( "GWJ_SIT=='2'", "BLUE" , STR0003   )  // Legenda //"Enviada"
oBrowse:AddLegend( "GWJ_SIT=='3'", "GREEN", STR0004)  // Legenda //"Confirmada"
oBrowse:AddLegend( "GWJ_SIT=='4'", "RED"  , STR0005 )  // Legenda //"Cancelada"

cCond := ""
CFILTRO := "GWJ_FILIAL >= '" + MV_PAR01 + "'.AND. GWJ_FILIAL <= '" + MV_PAR02 + "' .AND. GWJ_CDTRP >= '" + MV_PAR03 + "' .AND. GWJ_CDTRP <= '" + MV_PAR04 + "' .AND. GWJ_NRPF >= '" + MV_PAR05 + "' .AND. GWJ_NRPF <= '" + MV_PAR06 +"'"

If MV_PAR07 == 1	// Considera pendentes
	cCond += "1"
ENDIF	
IF MV_PAR08 == 1	// Considera enviadas
     cCond += "2"
ENDIF
IF MV_PAR09 == 1	// Considera confirmadas
     cCond += "3"
EndIf

cFiltro += " .AND. GWJ_SIT $ '"+cCond+"'" 

oBrowse:SetFilterDefault(CFILTRO) // Filtro para não mostrar Pré-faturas com condição pendente

oBrowse:Activate()                                       

Return(Nil)

//-------------------------------------------------------------------
Static Function MenuDef()
Local aRotina := {}
//-------------------------------------------------------------------
// Adiciona botões do browse
//-------------------------------------------------------------------
ADD OPTION aRotina TITLE STR0006       ACTION "AxPesqui"        OPERATION 1  ACCESS 0 //"Pesquisar"
ADD OPTION aRotina TITLE STR0007       ACTION "VIEWDEF.GFEA057" OPERATION 2  ACCESS 0 //"Visualizar"
ADD OPTION aRotina TITLE STR0008       ACTION "GFEA057CON()"    OPERATION 11 ACCESS 0 //"Confirmar"
ADD OPTION aRotina TITLE STR0009 	   ACTION "GFEA057DCO()"    OPERATION 12 ACCESS 0 //"Desfaz Confirm"
ADD OPTION aRotina TITLE STR0010       ACTION "GFEA057CAN()"    OPERATION 13 ACCESS 0 //"Cancelar"
ADD OPTION aRotina TITLE STR0025       ACTION "GFEA057PAR()"    OPERATION 14 ACCESS 0 //"Parâmetros"

Return aRotina

//-------------------------------------------------------------------
Static Function ModelDef()

Local oModel

Local oStructGWJ := FWFormStruct(1,"GWJ")

// cID     Identificador do modelo 
// bPre    Code-Block de pre-edição do formulário de edição. Indica se a edição esta liberada
// bPost   Code-Block de validação do formulário de edição
// bCommit Code-Block de persistência do formulário de edição
// bCancel Code-Block de cancelamento do formulário de edição
oModel := MPFormModel():New("GFEA057", /*bPre*/, /*bPost*/, /*bCommit*/, /*bCancel*/)
// cId          Identificador do modelo
// cOwner       Identificador superior do modelo
// oModelStruct Objeto com  a estrutura de dados
// bPre         Code-Block de pré-edição do formulário de edição. Indica se a edição esta liberada
// bPost        Code-Block de validação do formulário de edição
// bLoad        Code-Block de carga dos dados do formulário de edição
oModel:AddFields("GFEA057_GWJ", Nil, oStructGWJ,/*bPre*/,/*bPost*/,/*bLoad*/)
oModel:SetPrimaryKey({"GWJ_FILIAL", "GWJ_NRPF"})

Return oModel

Static Function ViewDef()

Local oModel := FWLoadModel("GFEA057")
Local oView  := Nil

oView := FWFormView():New()
// Objeto do model a se associar a view.
oView:SetModel(oModel)
// cFormModelID - Representa o ID criado no Model que essa FormField irá representar
// oStruct - Objeto do model a se associar a view.
// cLinkID - Representa o ID criado no Model ,Só é necessári o caso estamos mundando o ID no View.
oView:AddField( "GFEA057_GWJ" , FWFormStruct(2,"GWJ"), /*cLinkID*/ )	//
// cID		  	Id do Box a ser utilizado 
// nPercHeight  Valor da Altura do box( caso o lFixPixel seja .T. é a qtd de pixel exato)
// cIdOwner 	Id do Box Vertical pai. Podemos fazer diversas criações uma dentro da outra.
// lFixPixel	Determina que o valor passado no nPercHeight é na verdade a qtd de pixel a ser usada.
// cIDFolder	Id da folder onde queremos criar o o box se passado esse valor, é necessário informar o cIDSheet
// cIDSheet     Id da Sheet(Folha de dados) onde queremos criar o o box.
oView:CreateHorizontalBox( "MASTER" , 100,/*cIDOwner*/,/*lFixPixel*/,/*cIDFolder*/,/*cIDSheet*/ )
// Associa um View a um box
oView:SetOwnerView( "GFEA057_GWJ" , "MASTER" )   

Return oView 

//-------------------------------------------------------------------------------------------------
// Esta função faz as validações do botão Confirmação e se tudo estiver certo confirma a Pré-fatura
//-------------------------------------------------------------------------------------------------

Function GFEA057CON()
Local oModelIn

dbSelectArea("GWJ")
dbSetOrder(1)

If GWJ->GWJ_SIT <> "2"
	If GWJ->GWJ_SIT == "3"
		Help( ,, 'HELP',, STR0011, 1, 0,) //'Essa Pré-fatura já foi Confirmada'
	ElseIf GWJ->GWJ_SIT == "4"
		Help( ,, 'HELP',, STR0012, 1, 0,) //'Essa Pré-fatura não pode ser confirmada, pois esta com situação cancelada'
	Else // GWJ->GWJ_SIT == "1"
		Help( ,, 'HELP',, 'Essa Pré-fatura ainda não foi Enviada.' , 1, 0,) 
	Endif
	
	
Else
	If msgyesno(STR0013) //"Deseja confirmar Pré-fatura?"
		RecLock('GWJ')
		GWJ->GWJ_SIT    := "3"
		GWJ->GWJ_DTAPR  := DDATABASE                                                                                                       
		GWJ->GWJ_HRAPR  := TIME()                                              		
		GWJ->GWJ_USUAPR := cUserName
		GWJ->( MsUnLock() )
		
		If GetMv("MV_TPGERA",,"1") == "1"
			GFEACTBPRE( GWJ->GWJ_FILIAL , GWJ->GWJ_NRPF )
		EndIf
	
		If SuperGetMV('MV_GFEI15',,'1') == '2' //Integração automatica Financeiro
			oModelIn := FWLoadModel("GFEA055")
			GFEA055X(.T.,oModelIn)
			oModelIn:DeActivate()
			oModelIn:Destroy()
		EndIf 
	
	Endif
Endif

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} GFEA057DCO

Essa função faz as validações do botão Desfazer Confirmação e se tudo estiver certo Desfaz a Confirmação

@author 
@since 
@version 1.0
/*/
//------------------------------------------------------------------- 
Function GFEA057DCO() 
	dbSelectArea("GWJ")
	dbSetOrder(1)

	If (SuperGetMv("MV_GFEPF1",,'1') == '1' .AND. GWJ->GWJ_SIT == "3") .OR.;
		(SuperGetMv("MV_GFEPF1",,'1') == '2' .AND. (GWJ->GWJ_SIT == "2" .OR. GWJ->GWJ_SIT == "3") )
		IF ALLTRIM(GWJ->GWJ_NRFAT) <> ""
			Help( ,, 'HELP',, STR0014, 1, 0,) //'Essa Pré-fatura não pode ser desfeita pois já esta vinculada a uma Fatura de Frete'
			Return .F.
		Endif
	Endif
	
	If GWJ->GWJ_SIT <> "3"
		Help( ,, 'HELP',, STR0015, 1, 0,) //'Somente Pré-faturas com situação confirmada podem ser desfeitas'
	Else
		If msgyesno(STR0016) //"Deseja Desfazer Confirmação da Pré-fatura?"
			RecLock('GWJ')
			GWJ->GWJ_SIT := "2"
			GWJ->GWJ_DTAPR  := STOD("  /  /  ")
			GWJ->GWJ_HRAPR  := ""
			GWJ->GWJ_USUAPR := ""
			GWJ->( MsUnLock() )
			
			GFEA057EMC(GWJ->GWJ_FILIAL, GWJ->GWJ_NRPF)
		Endif
	Endif  

Return

//---------------------------------------------------------------------------------------------------
/*/{Protheus.doc} GFEA057CAN()
Abre uma janela de confirmação do cancelamento da pré-fatura
Se estiver integrado com o ERP (SIT_FIN = 4), altera a situação para SITFIN para 5 e o cancelamento é feito no retorno (GFEA057DEL)
De outra forma, continua com o processo de cancelamento.

@sample
GFEA057CAN()

@author Israel Alcantara Possoli
@since 23/08/2011
@version 1.0
/*///------------------------------------------------------------------------------------------------
Function GFEA057CAN()
	Local lRet := .F.
	Local oDlg
	Local oGet
	Local cTexto1
	
	dbSelectArea("GWJ")
	dbSetOrder(1)
	 
	If (SuperGetMv("MV_GFEPF1",,'1') == '1' .AND. GWJ->GWJ_SIT == "3") .OR.;
		(SuperGetMv("MV_GFEPF1",,'1') == '2' .AND. (GWJ->GWJ_SIT == "2" .OR. GWJ->GWJ_SIT == "3") )
		If ALLTRIM(GWJ->GWJ_NRFAT) <> ""
			Help( ,, 'HELP',, STR0017, 1, 0,) //'Essa Pré-fatura está vinculada a uma Fatura de Frete a mesma não pode ser cancelada'
			Return .F.
		EndIf
	EndIf
	
	If GWJ->GWJ_SIT == "4"
		Help( ,, 'HELP',, STR0018, 1, 0,) //'Está Pré-fatura já foi cancelada'
		Return .F.
	EndIf                               	
		
		If GWJ->GWJ_SITFIN == "4"
			Help( ,, 'HELP',, "A Pré-fatura está Atualizada no Financeiro. Primeiramente a Pré-fatura deve ser desatualizada para então poder ser cancelada.", 1, 0,)
			Return .F.
		EndIf
		
		If GWJ->GWJ_SITFIN == "5"
			Help( ,, 'HELP',, "A Pré-fatura está Pendente de Desatualização no Financeiro, aguarde retorno.", 1, 0,)
			Return
		EndIf
		
		If GWJ->GWJ_SITFIN == "2"
			Help( ,, 'HELP',, "Não é possível cancelar a Pré-fatura, pois, está Pendente no Financeiro", 1, 0,)
			Return .F.
		EndIf
				
		DEFINE MSDIALOG oDlg TITLE "Cancelamento de Pré-fatura" From 4,0 To 16,60 OF oMainWnd //"Cancelamento de Pré-fatura"
		@ 4, 006  SAY "Motivo do Cancelamento:" SIZE 70,7 PIXEL OF oDlg //"Motivo do Cancelamento:"
		
		oTMultiget1 := TMultiget():New(13,06,{|u|if(Pcount()>0,cTexto1:=u,cTexto1)},oDlg,225,60,,,,,,.T.)
		
		oButtonOK :=tButton():New(75,5,STR0021,oDlg, {|| If(GFEACANPF(cTexto1),oDlg:End(),NIL)},25,10,,,,.T.) //'OK'
		oButtonCanc :=tButton():New(75,35,STR0022,oDlg,{|| oDlg:End()},25,10,,,,.T.) //'Cancelar'
		
		ACTIVATE MSDIALOG oDlg CENTERED		
	
Return .T.


//---------------------------------------------------------------------------------------------------
/*/{Protheus.doc} GFEACAN()
Processo principal de cancelamento da pré-fatura

@sample
GFEACAN()

@author Israel Alcantara Possoli
@since 23/08/2011
@version 1.0
/*///------------------------------------------------------------------------------------------------
Function GFEACANPF(cMotivo)
	Local lRet    := .T.
	Local nI      := 0
	Local aPreFat := {}
	
	If !EMPTY(cMotivo)
	
		// Seleciona os cálculos que serão desvinculados
		dbSelectArea("GWF")
		GWF->( dbSetOrder(3) )
		GWF->( dbSeek(GWJ->GWJ_FILIAL+GWJ->GWJ_NRPF) )
		While !GWF->( Eof() ) .And. GWF->GWF_FILPRE == GWJ->GWJ_FILIAL .And. GWF->GWF_NRPREF == GWJ->GWJ_NRPF
			AAdd(aPreFat, GWF->(RecNo()))
			dbSelectArea("GWF")
			GWF->( dbSkip() )
		EndDo
		
		// Efetiva a desvinculação dos cálculos
		If Len(aPreFat) > 0
			For nI := 1 To Len(aPreFat)
				dbSelectArea("GWF")
				dbGoTo(aPreFat[nI])
	
				RecLock("GWF", .F.)
					GWF->GWF_FILPRE := ""
					GWF->GWF_NRPREF := ""
				MsUnLock("GWF")
			Next
		EndIf
			
		
		RecLock('GWJ', .F. )
		GWJ->GWJ_MOTCAN := cMotivo
		GWJ->GWJ_SIT    := "4"
		GWJ->GWJ_DTCANC := DDATABASE                                                                                                       
		GWJ->GWJ_HRCAN  := TIME()                                              		
		GWJ->GWJ_USUCAN := cUserName
		MsUnLock('GWJ')		
		
		// Eliminação dos movimentos contábeis
		GFEA057EMC(GWJ->GWJ_FILIAL, GWJ->GWJ_NRPF)
		
		MsgInfo(STR0026, "") //"Pré-fatura cancelada com sucesso."

	Else 
		
		Help( ,, 'HELP',, STR0023, 1, 0,) //'Informe um motivo para o cancelamento'
		lRet := .F.
		
	EndIf       

Return lRet

//---------------------------------------------------------------------------------------------------
/*/{Protheus.doc} GFEA057EMC()
Eliminação dos movimentos contábeis da pré-fatura

@sample
GFEA057EMC()

@author Israel Alcantara Possoli
@since 21/08/2012
@version 1.0
/*///------------------------------------------------------------------------------------------------
Function GFEA057EMC(cFil, cNrPf)
	dbSelectArea("GWK")
	GWK->( dbSetOrder(1) )
	GWK->( dbSeek( cFil + cNrPf ) )
	While !GWK->( Eof() ) .And. GWK->GWK_FILIAL == cFil .And. GWK->GWK_NRPF == cNrPf
		RecLock("GWK",.F.)
		dbDelete()
		MsUnLock("GWK")
		GWK->( dbSkip() )
	EndDo
Return



//----------------------------------------------------------------
// Verifica se o número do transportador final e menor que o final
//----------------------------------------------------------------

Function GFEA057VX1(nPar)
local lret := .T.

If nPar == 3 .OR. nPar == 4	
	If posicione("GU3",1,xFilial("GU3")+If(nPar == 3,MV_PAR03,MV_PAR04),"GU3_TRANSP") == "2"
		Help( ,, 'HELP',, STR0024, 1, 0,) //'O código informado não é de um transportador'
		lRet := .F.			
	Endif
Endif	
	
return (lRet)       

//-------------------------------------------------------------------
/*/{Protheus.doc} GFEA057PAR

função que executa a tela de parametros do brownse

@author Jorge Matos Valcanaia
@since 16/12/10
@version 1.0
/*/
//------------------------------------------------------------------- 
Function GFEA057PAR()  
Local cCond := ""     
Local cFiltro := ""

If !Pergunte("GFEA057",.T.)   
	Return .F.
Else

	If MV_PAR07 == 1	// Considera pendentes
		cCond += "1"
	ENDIF	
	IF MV_PAR08 == 1	// Considera enviadas
	     cCond += "2"
	ENDIF
	IF MV_PAR09 == 1	// Considera confirmadas
	     cCond += "3"
	EndIf	
				  
	cFiltro := "GWJ_FILIAL >= '" + MV_PAR01 + "'.AND. GWJ_FILIAL <= '" + MV_PAR02 + "' .AND. GWJ_CDTRP >= '" + MV_PAR03 + "' .AND. GWJ_CDTRP <= '" + MV_PAR04 + "' .AND. GWJ_NRPF >= '" + MV_PAR05 + "' .AND. GWJ_NRPF <= '" + MV_PAR06 +"'
	cFiltro += " .AND. GWJ_SIT $ '"+cCond+"'" 

	oBrowse:SetFilterDefault(cFiltro) 
	
	dbSelectArea("GWJ")
	dbGoTop()				  
Endif

Return  

