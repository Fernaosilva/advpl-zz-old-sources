#INCLUDE "TOTVS.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "PONA450.CH"

Static dIniFil := CtoD("")
Static dFimFil := CtoD("")

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    	³ PONA450    ³ Autor ³ Leandro Drumond       	      ³ Data ³ 30/03/15 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o 	³ Controle de Espelhos de Ponto			                      			³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   	³ PONA450()                                                    			³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      	³ Generico ( DOS e Windows )                                   			³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.               			³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador  ³ Data     ³ Chamado/Req.	³  Motivo da Alteracao                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Matheus M.   ³23/08/2016³ TVVOYV     	³  Ajuste no momento de limpar o GET para   ³±±
±±³			    ³          ³             	³  que o tamanho do campo continue o origi- ³±±
±±³			    ³          ³             	³  nal, permitindo uma nova digitação.	    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Function PONA450()

Local oMBrowse
Local cFiltraRh
   
oMBrowse := FWMBrowse():New()

oMBrowse:SetAlias("SRA")
oMBrowse:SetDescription(OemToAnsi(STR0001)) //'Controle de Espelho de Ponto'

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa o filtro utilizando a funcao FilBrowse                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cFiltraRh := CHKRH("PONA450","SRA","1")
oMBrowse:SetFilterDefault( cFiltraRh )

GpLegMVC(@oMBrowse)

// - Valida se o usuário tem acesso
If BloqPer()

	Return (Nil)	

EndIf

oMBrowse:Activate()

Return

/*/{Protheus.doc} ModelDef
Regras de modelagemda gravação.
 
@author Leandro Drumond
@since 30/03/2015
@version 12.1.5

@return nulo
/*/
Static Function ModelDef()

Local oModel
Local oStructSRA
Local oStructRS4

// Criacao do Objeto de Modelagem de dados da tabela RF1 //
oModel   := MPFormModel():New("PONA450", NIL, NIL)
oModel:SetDescription( OemToAnsi(STR0001) ) //'Controle de Espelho de Ponto'

// Estrutura de campos do Model //
oStructSRA := FWFormStruct(1,"SRA",{|cCampo| AllTrim(cCampo)+"|" $ "RA_FILIAL|RA_MAT|RA_NOME|RA_ADMISSA|"})
oStructRS4 := FWFormStruct(1,"RS4")

oStructRS4:AddField(' ','RS4_LEG' ,'RS4_LEG'	,'BT',1,0,/*bValid*/, /*bWhen*/,,.F.,{||Pn450Leg(.F.)})

oModel:AddFields("PONA450_SRA", /*cOwner*/, oStructSRA , /*Pre-Validacao*/,/*Pos-Validacao*/,/*Carga*/)
oModel:GetModel("PONA450_SRA"):SetOnlyView( .T. )
oModel:GetModel("PONA450_SRA"):SetOnlyQuery( .T. )

oModel:AddGrid("PONA450_RS4", "PONA450_SRA"/*cOwner*/, oStructRS4 ,{ |oGrid, nLine, cAction, cField| Pn450DelOk(oGrid, nLine, cAction, cField) }/*bLinePre*/, /* bLinePost*/, /*bPre*/,  /*bPost*/,{|oGrid|CargaGrid(oGrid)}/*bLoad*/)
oModel:GetModel('PONA450_RS4'):SetOptional(.F.)

// Nao Permite Incluir linhas na formgrid 
oModel:GetModel( "PONA450_RS4" ):SetNoInsertLine()

FWMemoVirtual( oStructRS4,{ { 'RS4_CODOBS' , 'RS4_OBSERV' } } )

oModel:GetModel("PONA450_RS4"):SetUniqueLine( { "RS4_PER" , "RS4_CODEBA" } )

oModel:SetRelation("PONA450_RS4",{{"RS4_FILIAL",'xFilial("RS4")'},{"RS4_MAT","RA_MAT"}},RS4->(IndexKey()))

Return( oModel )

/*/{Protheus.doc} ViewDef
Regras de interface do usuário.
 
@author Leandro Drumond
@since 30/03/2015
@version 12.1.5

@return nulo
/*/
Static Function ViewDef()

Local oView 
Local oModel
Local oStructSRA
Local oStructRS4

// Criacao da Interface //
oView := FWFormView():New()

// Vincular o View ao Model //
oModel := FWLoadModel("PONA450")	

oView:SetModel(oModel)

oStructSRA := FWFormStruct(2,"SRA",{|cCampo| AllTrim(cCampo)+"|" $ "RA_MAT|RA_NOME|RA_ADMISSA|"})
oStructSRA:SetNoFolder()

oView:AddField( "PONA450_SRA" , oStructSRA )

oStructRS4 := FWFormStruct(2,"RS4")

//Adiciona campo legenda.
oStructRS4:AddField( 'RS4_LEG','01','','',/*aHelp*/,"BT")

oView:AddGrid(  "PONA450_RS4" , oStructRS4 )

oStructRS4:RemoveField( "RS4_MAT" )

oView:SetViewProperty("PONA450_SRA","OnlyView") //Somente visualizacao. Nao permite edicao dos campos do cabecalho (SRA)

oView:createHorizontalBox("FORMFIELD",15)
oView:createHorizontalBox("GRID"     ,85)

oView:SetOwnerView( "PONA450_SRA","FORMFIELD")
oView:SetOwnerView( "PONA450_RS4","GRID")

oView:AddUserButton(STR0002,'',{|oView|Pn450Leg(.T.)})

oView:SetCloseOnOk({ || .T. })
	
Return oView

/*/{Protheus.doc} Pn450LinOk
Valida Possibilidade de deleção da linha.
@author Leandro Drumond.
@since 02/04/2015
@version 12.1.5
/*/
Static Function Pn450DelOk(oGrid, nLine, cAction, cField)
Local lRet 			:= .T.
Local oModel 		:= oGrid:GetModel()

If cAction == 'DELETE'
	If oGrid:GetValue("RS4_STATUS") == "1"
    	Help(,,STR0003,, STR0004,1,0 ) //"Registros de espelhos entregues não podem ser excluídos."
		lRet := .F.
    EndIf
EndIf

Return lRet

/*/{Protheus.doc} Pn450Leg
Monta a legenda dos registros apresentados no Grid.
@author Leandro Drumond.
@since 02/04/2015
@version 12.1.5
/*/
Function Pn450Leg(lTela)
Local oLegenda	:= Nil
Local xRet		:= Nil 

If lTela
	oLegenda := FwLegend():New()
	oLegenda:add('RS4->RS4_STATUS==1','GREEN' ,STR0005)		//"Devolvido"
	oLegenda:add('RS4->RS4_STATUS==2','YELLOW',STR0006)		//"Pendente"
	oLegenda:add('RS4->RS4_STATUS==3','RED'   ,STR0007)		//"Cancelado"
	oLegenda:View()
	oLegenda:=nil
Else
	If RS4->RS4_STATUS == '1'	 //Devolvido
		xRet := 'br_verde'
	ElseIf RS4->RS4_STATUS ==  '3' //Cancelado
	  	xRet := 'br_vermelho'
	Else //Pendente
		xRet := 'br_amarelo'
	EndIf
EndIf	

Return xRet

/*/{Protheus.doc} Pn450When
When do campo RS4_STATUS e RS4_OBSERV
 
@author Leandro Drumond
@since 02/04/2015
@version 12.1.5

@return lógico
/*/
Function Pn450When(nTipo)
Local lRet		:= .T.
Local oModel	:= FWModelActivate()
Local oGrid 	:= oModel:GetModel("PONA450_RS4")

If ( nTipo ==1 .and. oGrid:GetValue("RS4_STATUS") == '1' ) .or. Empty(oGrid:GetValue("RS4_CODEBA")) //Se o espelho já foi devolvido, ou não existe nenhum registro na grid (primeira linha vazia), não permite alteração. 
	lRet := .F.
EndIf

Return lRet

/*/{Protheus.doc} Pn450Baixar
Abre o pop up para dar baixa nos espelhos de ponto entregues.
 
@author Leandro Drumond
@since 30/03/2015
@version 12.1.5

@return nulo
/*/
Function Pn450Baixa()
Local aButtons 		:= {}
Local aSvKeys		:= GetKeys()
Local cCodeBar		:= Space(60)
Local cObservacao	:= Space(80)
Local aDadosFunc	:= {Space(20),Space(100),Space(20),Space(30)}
Local lVldOk		:= .F.
Local oDlg
Local oGroup
Local oFont
Local oCodeBar
Local oObserva
Local oBtnGravar
Local oBtnOk
Local oDadosFunc
Local oSize			:= Nil  

SetKey( VK_F5  , {|| iif(lVldOk .and. Pn440Grv(cObservacao),Pn450Clear(@cCodeBar,@cObservacao,@aDadosFunc),Nil) }  )
SetKey( VK_F6  , {|| iif(lVldOk .and. Pn440Grv(cObservacao),oDlg:End(),Nil) } )

/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³ Monta as Dimensoes dos Objetos         					   ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
oSize := FwDefSize():New(.F.)             
oSize:AddObject( "CABECALHO",(oSize:aWindSize[3]*1.1),220 , .F., .F. ) // Não dimensionavel
oSize:aMargins 	:= { 0, 0, 0, 0 } // Espaco ao lado dos objetos 0, entre eles 3		
oSize:lProp 	:= .F. // Proporcional             
oSize:Process() 	   // Dispara os calculos   	

DEFINE FONT oFont NAME "Arial" SIZE 0,-11 BOLD
DEFINE MSDIALOG oDlg FROM  0,0 TO 220,(oSize:aWindSize[3]*1.1) TITLE OemToAnsi(STR0008) PIXEL //"Baixar Espelho de Ponto"

@ oSize:GetDimension("CABECALHO","LININI")+3,oSize:GetDimension("CABECALHO","COLINI")+3 GROUP oGroup TO oSize:GetDimension("CABECALHO","LINEND") * 0.39 ,( oSize:GetDimension("CABECALHO","COLEND") * 0.5 ) OF oDlg PIXEL

@ oSize:GetDimension("CABECALHO","LININI")+10,oSize:GetDimension("CABECALHO","COLINI")+15 SAY STR0009 Of oDlg Pixel FONT oFont //"Código de Barras"
@ oSize:GetDimension("CABECALHO","LININI")+18,oSize:GetDimension("CABECALHO","COLINI")+15 MSGET oCodeBar Var cCodeBar PICTURE "@!";
						VALID Pn450VldCode(cCodeBar,@aDadosFunc,@lVldOk) ;
						SIZE oSize:aWindSize[3]*0.52,10 OF oDlg PIXEL HASBUTTON
@ oSize:GetDimension("CABECALHO","LININI")+35,oSize:GetDimension("CABECALHO","COLINI")+15 SAY STR0010 Of oDlg Pixel FONT oFont //"Observação"
@ oSize:GetDimension("CABECALHO","LININI")+43,oSize:GetDimension("CABECALHO","COLINI")+15 MSGET oObservacao Var cObservacao PICTURE "@!";
						SIZE oSize:aWindSize[3]*0.52,10 OF oDlg PIXEL HASBUTTON

@ oSize:GetDimension("CABECALHO","LININI")+60,oSize:GetDimension("CABECALHO","COLINI")+15 SAY STR0011  Of oDlg Pixel FONT oFont //"Filial:"					
@ oSize:GetDimension("CABECALHO","LININI")+60,oSize:GetDimension("CABECALHO","COLINI")+40 SAY aDadosFunc[1] Of oDlg Pixel

@ oSize:GetDimension("CABECALHO","LININI")+60,oSize:GetDimension("CABECALHO","COLINI")+75 SAY STR0012  Of oDlg Pixel FONT oFont //"Funcionário:"					
@ oSize:GetDimension("CABECALHO","LININI")+60,oSize:GetDimension("CABECALHO","COLINI")+110 SAY aDadosFunc[2] Of oDlg Pixel

@ oSize:GetDimension("CABECALHO","LININI")+75,oSize:GetDimension("CABECALHO","COLINI")+15 SAY STR0013  Of oDlg Pixel FONT oFont //"Período:"					
@ oSize:GetDimension("CABECALHO","LININI")+75,oSize:GetDimension("CABECALHO","COLINI")+40 SAY aDadosFunc[3] Of oDlg Pixel						

@ oSize:GetDimension("CABECALHO","LININI")+75,oSize:GetDimension("CABECALHO","COLINI")+110 SAY aDadosFunc[4] Of oDlg Pixel FONT oFont COLOR CLR_RED

oBtnGravar	:= TButton():New( oSize:GetDimension("CABECALHO","LININI")+95,oSize:GetDimension("CABECALHO","COLEND")/2 - 140 , "&"+STR0014 ,NIL,{|| iif(Pn440Grv(cObservacao),Pn450Clear(@cCodeBar,@cObservacao,@aDadosFunc),Nil) }	, 040 , 012 , NIL , NIL , NIL , .T., , , , {||lVldOk} )	// "Gravar"
oBtnOk		:= TButton():New( oSize:GetDimension("CABECALHO","LININI")+95,oSize:GetDimension("CABECALHO","COLEND")/2 - 90, "&"+STR0015 ,NIL,{|| iif(Pn440Grv(cObservacao),oDlg:End(),Nil) }	, 040 , 012 , NIL , NIL , NIL , .T., , , , {||lVldOk} )	// "Gravar e Sair"
oBtnFechar	:= TButton():New( oSize:GetDimension("CABECALHO","LININI")+95,oSize:GetDimension("CABECALHO","COLEND")/2 - 40, "&"+STR0027 ,NIL,{|| oDlg:End() }	, 040 , 012 , NIL , NIL , NIL , .T. )	// "Fechar"
                                                                     
ACTIVATE MSDIALOG oDlg CENTERED

SetKey( VK_F5  , {||NIL}  )
SetKey( VK_F6  , {||NIL}  ) 

Return Nil

/*/{Protheus.doc} Pn450VldCode
Valida código de barras digitado.
 
@author Leandro Drumond
@since 30/03/2015
@version 12.1.5
@param cCodeBar - Código de barras do espelho de ponto
@param aDadosFunc - Array com filial, matricula + nome e período para exibição na tela

@return lógico
/*/
Static Function Pn450VldCode(cCodeBar,aDadosFunc,lVldOk)
Local lRet		:= .F.

DbSelectArea("SRA")
DbSetOrder(1)

DbSelectArea("RS4")
DbSetOrder(2) //RS4_CODEBA

aDadosFunc[4] := ""

If DbSeek(AllTrim(cCodeBar))
	If AllTrim(RS4->RS4_CODEBA) == AllTrim(cCodeBar) //Confirma que código de barras esta completo.
		lRet 	:= .T.
		lVldOk 	:= .T.
		If RS4->RS4_STATUS <> '2'
			lVldOk := .F.
			aDadosFunc[4] := STR0016//"Registro já processado."
		EndIf
	EndIf
EndIf

If lRet
	SRA->(DbSeek(RS4->RS4_FILIAL + RS4->RS4_MAT))
	aDadosFunc[1] := RS4->RS4_FILIAL
	aDadosFunc[2] := RS4->RS4_MAT + " - " + SRA->RA_NOME
	aDadosFunc[3] := DtoC(RS4->RS4_DATAI) + " - " + DtoC(RS4->RS4_DATAF)
Else
	aDadosFunc[1] := ""
	aDadosFunc[2] := ""
	aDadosFunc[3] := ""
	aDadosFunc[4] := STR0017 //"Nenhum registro encontrado"  
	lVldOk := .F.
EndIf

Return .T. //Sempre retorna .T. para que valor label seja alterado.

/*/{Protheus.doc} Pn440Grv
Grava baixa de espelho de ponto.
 
@author Leandro Drumond
@since 30/03/2015
@version 12.1.5

@return lógico
/*/
Static Function Pn440Grv(cObservacao)
Local cMemoAux	:= ""

If !Empty(cObservacao)
	cMemoAux := MSMM(RS4->RS4_CODOBS,Nil,Nil,cObservacao,1,,,"RS4","RS4_CODOBS")
EndIf

RecLock("RS4",.F.)
RS4->RS4_STATUS := "1"
RS4->RS4_CODOBS := cMemoAux
MsUnLock()

Return .T.

/*/{Protheus.doc} Pn450Clear
Limpa dados da tela.
 
@author Leandro Drumond
@since 30/03/2015
@version 12.1.5

@return nulo
/*/
Static Function Pn450Clear(cCodeBar,cObservacao,aDadosFunc)

cCodeBar 	:= Space(60)
cObservacao := Space(80)
aDadosFunc[1] := ""
aDadosFunc[2] := ""
aDadosFunc[3] := ""
aDadosFunc[4] := ""

Return Nil

/*/{Protheus.doc} Pn450Filtro
Filtra espelhos exibidos na getdados por data.
 
@author Leandro Drumond
@since 05/04/2015
@version 12.1.5

@return nulo
/*/
Function Pn450Filtro()
Local dDataIni	:= dIniFil
Local dDataFim	:= dFimFil
Local oDataIni
Local oDataFim
Local oSize
Local oGroup
Local oDlg
Local oFont
Local nOpcA := 0

/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³ Monta as Dimensoes dos Objetos         					   ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
oSize := FwDefSize():New(.T.)             
oSize:AddObject( "CABECALHO",150,100 , .F., .F. ) // Não dimensionavel
oSize:aMargins 	:= { 0, 0, 0, 0 } // Espaco ao lado dos objetos 0, entre eles 3		
oSize:lProp 	:= .F. // Proporcional             
oSize:Process() 	   // Dispara os calculos   	

bSet15 := {|| If(Pn450FilData(dDataIni,dDataFim),(nOpcA:=1,oDlg:End()),Nil)}
bSet24 := {|| nOpcA := 2, oDlg:End()}

DEFINE FONT oFont NAME "Arial" SIZE 0,-11 BOLD
DEFINE MSDIALOG oDlg FROM  0,0 TO 200,400 TITLE OemToAnsi(STR0018) PIXEL //"Filtrar Espelhos de Ponto"

@ oSize:GetDimension("CABECALHO","LININI")+10,oSize:GetDimension("CABECALHO","COLINI")+15 SAY STR0019 Of oDlg Pixel FONT oFont //"Data Inicio"
@ oSize:GetDimension("CABECALHO","LININI")+18,oSize:GetDimension("CABECALHO","COLINI")+15 MSGET oDataIni Var dDataIni PICTURE "@!" SIZE 60,10 OF oDlg PIXEL HASBUTTON
@ oSize:GetDimension("CABECALHO","LININI")+35,oSize:GetDimension("CABECALHO","COLINI")+15 SAY STR0020 Of oDlg Pixel FONT oFont //"Data Fim"
@ oSize:GetDimension("CABECALHO","LININI")+43,oSize:GetDimension("CABECALHO","COLINI")+15 MSGET oDataFim Var dDataFim PICTURE "@!" SIZE 60,10 OF oDlg PIXEL HASBUTTON

ACTIVATE MSDIALOG oDlg CENTERED ON INIT EnchoiceBar( oDlg , bSet15 , bSet24 )

If nOpcA == 1
	dIniFil	:= dDataIni
	dFimFil	:= dDataFim
EndIf

Return Nil

/*/{Protheus.doc} Pn450FilData(dDataIni,dDataFim)
Valida datas para filtro dos espelhos
 
@author Leandro Drumond
@since 05/04/2015
@version 12.1.5

@return lógico
/*/
Static Function Pn450FilData(dDataIni,dDataFim)
Local lRet	:= .T.

If dDataFim < dDataIni
	Help(,,STR0003,, STR0021,1,0 ) //"A data final deve ser maior que a data inicial."
	lRet := .F.
EndIf

Return lRet 

/*/{Protheus.doc} CargaGrid
Carrega grid filtrado
 
@author Leandro Drumond
@since 06/04/2015
@version 12.1.5

@return array
/*/
Static Function CargaGrid(oGrid)
Local aRet 			:= {}
Local aRet2			:= {}
Local nX			:= 0
Local nPosAux		:= 0

aRet2 := FormLoadGrid(oGrid)

If Empty(dIniFil) .and. Empty(dFimFil)
	//For nX := 1 to Len(aRet2)
		aRet := aClone(aRet2)
	//Next nX
Else
	nPosAux := oGrid:GetIdField("RS4_DATAI")
	
	For nX:= 1 to Len(aRet2)
		If aRet2[nX,2,nPosAux] >= dIniFil .and. aRet2[nX,2,nPosAux] <= dFimFil
			aAdd(aRet,aClone(aRet2[nX]))
		EndIf
	Next	
EndIf

Return aRet
  
/*/{Protheus.doc} MenuDef
Criação do menudo browse.
 
@author Leandro Drumond
@since 30/03/2015
@version 12.1.5

@return Array
/*/

Static Function MenuDef()

	Local aRotina := {}

	ADD OPTION aRotina TITLE STR0022  ACTION "PESQBRW"         	OPERATION 1 ACCESS 0 DISABLE MENU 	//'Pesquisar'
	ADD OPTION aRotina TITLE STR0023  ACTION "VIEWDEF.PONA450" 	OPERATION 2 ACCESS 0 				//'Visualizar'
	ADD OPTION aRotina TITLE STR0024  ACTION "VIEWDEF.PONA450" 	OPERATION 4 ACCESS 0				//'Manutenção'  
	ADD OPTION aRotina TITLE STR0025  ACTION "Pn450Baixa()" 	OPERATION 5 ACCESS 0				//'Baixar'
	ADD OPTION aRotina TITLE STR0026  ACTION "Pn450Filtro()"	OPERATION 5 ACCESS 0				//'Filtrar Espelhos'
 

Return aRotina