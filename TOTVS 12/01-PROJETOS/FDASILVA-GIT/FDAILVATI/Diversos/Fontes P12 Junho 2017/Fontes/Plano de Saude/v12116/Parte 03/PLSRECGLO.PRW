#include "PLSRECGLO.CH"
//#INCLUDE "PLSRECGLO.ch"
#INCLUDE "TOTVS.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE 'FWMBROWSE.CH'
#include "TOPCONN.CH"

#define RECBRANCO   " "
#define SEMRECURSO   "0"
#define RECPROTOCO   "1"
#define RECANALISE   "2"
#define RECAUTORIZ   "3"
#define RECNEGADO    "4"
#define RECAUTPARC   "5"

static cTipRec := ""
static cOper := ""
/*/{Protheus.doc} PLSRECGLO
Tela de Gerenciamento de Recurso de Glosa

@author Rogério Tabosa
@since 15/06/2014
@version P11
/*/
//-------------------------------------------------------------------
Function PLSRECGLO()

Local aSize		:= {}										//Array com o tamnho da tela
Local oFWLayer   											//Layer
Local oPLUp													// Painel Superior da Esquerda
Local oPRUp													// Painel Superior da Direita
Local oPMiddle												// Painel Central
Local cTitulo 	:= ""									//Variavel com o Titulo da Dialog
Local oDlgRECG

Static oBrwB4D												//Browse cabecalho Recurso de Glosa
Static oBrwBVO											//Browse dos recursos de glosa

Private cCadastro 	:= STR0001//"Gerenciamento Recurso de Glosa"
Private cFilB4D		:= ""	
//PRIVATE aRotina  := MenuDef()																		

aSize := FWGetDialogSize( oMainWnd )

DEFINE MSDIALOG oDlgRECG TITLE STR0002	FROM aSize[1], aSize[2] TO aSize[3], aSize[4] PIXEL  //"Gerenciamento Recurso de Glosa"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³	Inicializa o FWLayer		³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oFwLayer := FwLayer():New()
oFwLayer:Init(oDlgRECG,.F.)


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³	Cria o Layer Superior	³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ //If lR7
oFWLayer:addLine("UpB4D", 65, .F.) //layer superior

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³	Cria o Layer Central		³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oFWLayer:addLine("DownBVO", 35, .F.) 

oPLUp 	 	:= oFWLayer:GetLinePanel( "UpB4D" ) // Obj Panel Recurso de Glosa
oPDown		:= oFWLayer:GetLinePanel( "DownBVO" ) // Objeto Panel Tentativas Recurso de Glosa

oDlgRECG:lMaximized := .T. //Janela maximizada

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³	MBrowse B4D Recursos de Glosas		       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	

cAlias 		:= "B4D"
cFilB4D 	:= "B4D_FILIAL == '" + xFilial("B4D") + "'"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³	Monta o filtro de acordo com o Pergunte     |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
PRECGFIL(@cFilB4D)
If Empty(cFilB4D) // Saio porque foi cancelado o pergunte
	Return()
EndIf

oBrwB4D := FWMBrowse():New()
oBrwB4D:SetOwner(oPLUp)
oBrwB4D:SetDescription(STR0003) //"Glosas/Recursos"
oBrwB4D:SetAlias(cAlias)
oBrwB4D:SetFilterDefault(cFilB4D)
oBrwB4D:DisableDetails()
oBrwB4D:DisableLocate()
oBrwB4D:SetAmbiente(.F.)
oBrwB4D:SetWalkThru(.F.)
oBrwB4D:AddLegend( "B4D_STATUS == '" + SEMRECURSO + "' .OR. B4D_STATUS == '" + RECBRANCO +"' ", "WHITE"	, STR0004	,,.F. )  //"Sem recurso"
oBrwB4D:AddLegend( "B4D_STATUS == '" + RECPROTOCO + "' ", "YELLOW"	, STR0005	,,.F. )  //"Recursado"
oBrwB4D:AddLegend( "B4D_STATUS == '" + RECANALISE + "' ", "ORANGE"	, STR0006	,,.F. )  //"Em analise"
oBrwB4D:AddLegend( "B4D_STATUS == '" + RECAUTORIZ + "' ", "GREEN"		, STR0007	,,.F. ) //"Recurso acatado"
oBrwB4D:AddLegend( "B4D_STATUS == '" + RECNEGADO  + "' ", "RED"	, STR0008	,,.F. )//"Recurso negado"
oBrwB4D:AddLegend( "B4D_STATUS == '" + RECAUTPARC + "' ", "BLACK"	, STR0009	,,.F. ) //"Acatado Parcialmente"
oBrwB4D:SetMenuDef("PLSRECGLO")
oBrwB4D:ForceQuitButton() 

oBrwB4D:Activate()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Tentativas de Recurso                                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
DbSelectArea("BVO")
cAlias := "BVO"
cFilter := "BVO_FILIAL == '" + xFilial("BVO") + "' "

oBrwBVO:= FWMBrowse():New()
oBrwBVO:SetOwner(oPDown)
oBrwBVO:SetAlias(cAlias)
oBrwBVO:SetDescription(STR0010) //"Elegiveis/Inscritos"//"Tentativas de Recurso"
oBrwBVO:DisableDetails()
oBrwBVO:DisableSeek()
oBrwBVO:SetWalkThru(.F.) 
oBrwBVO:SetAmbiente(.F.)
oBrwBVO:SetMenuDef("")
oBrwBVO:Activate()

oRelacB4D:= FWBrwRelation():New() 
oRelacB4D:AddRelation( oBrwB4D , oBrwBVO, { 	{ 'BVO_FILIAL' , 'xFilial( "BVO" )' },;
													{ 'BVO_SEQB4D' , 'B4D_SEQB4D' } } )													 
oRelacB4D:Activate() 

Activate MsDialog oDlgRECG Centered

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³ MenuDef ³ Autor ³ Totvs                  ³ Data ³ 21/09/12 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ MenuDef													  ³±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function MenuDef()

PRIVATE aRotina := {}      

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Opcoes de menu															 
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
AaDd( aRotina, { STR0011,	"RecGloAct('I')"		, 0, MODEL_OPERATION_UPDATE,0,.F.} ) //"Incluir"//"Incluir Recurso"
AaDd( aRotina, { STR0012,	"RecGloAct('A')"		, 0, MODEL_OPERATION_UPDATE,0,.T.} ) //"Analisar"//"Analisar recurso"
AaDd( aRotina, { STR0014, 	"PLCANCREC(B4D->B4D_SEQB4D)", 0, MODEL_OPERATION_DELETE} ) //"Excluir"//"Cancelar Recurso"
AaDd( aRotina, { STR0015,		"PRECGCONH" , 0, 9, 0, NIL } )//"Conhecimento"
AaDd( aRotina, { STR0016, 			"VIEWDEF.PLSRECGLO"	, 0, MODEL_OPERATION_VIEW } ) //STR0016 //"Visualizar"
AaDd( aRotina, { "Imprimir", 	"impRecGl()"	, 0, 0 } ) //"Imprimir"
	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim da rotina															 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return aRotina  

//---------------------------------------------------------------------------
//ModelDef de Recurso de Glosa														|
//---------------------------------------------------------------------------
Static Function ModelDef()
// Cria a estrutura a ser usada no Modelo de Dados
Local oStruB4D := FWFormStruct( 1, 'B4D', /*bAvalCampo*/, /*lViewUsado*/ )
Local oStruB4E := FWFormStruct( 1, 'B4E', /*bAvalCampo*/, /*lViewUsado*/ )
Local oStruBVO := FWFormStruct( 1, 'BVO', /*bAvalCampo*/, /*lViewUsado*/ )

oModel := MPFormModel():New( STR0017, /*bPreValidacao*/, /*bPosValidacao*/,{|oModel|RecGloComm(oModel)} /*bCommit*/, /*bCancel*/ ) //"Glosa/Recurso"

oModel:AddFields( 'B4DMASTER', NIL, oStruB4D )
oModel:AddGrid( 'B4EDETAIL', 'B4DMASTER', oStruB4E, /*bLinePre*/, /*bLinePost*/, /*bPreVal*/, /*bPosVal*/, /*BLoad*/ )
oModel:AddGrid( 'BVODETAIL', 'B4DMASTER', oStruBVO, /*bLinePre*/, /*bLinePost*/, /*bPreVal*/, /*bPosVal*/, /*BLoad*/ )

oModel:SetRelation( 'B4EDETAIL', { { 'B4E_FILIAL', 'xFilial( "B4E" ) ' } , { 'B4E_SEQB4D', 'B4D_SEQB4D' } } ,  B4E->( IndexKey( 1 ) ) )
oModel:SetRelation( 'BVODETAIL', { { 'BVO_FILIAL', 'xFilial( "BVO" ) ' } , { 'BVO_SEQB4D', 'B4D_SEQB4D' } } ,  BVO->( IndexKey( 1 ) ) )

oModel:SetOptional("B4EDETAIL", .T. )
oModel:SetOptional("BVODETAIL", .T. )

oModel:GetModel( 'BVODETAIL' ):SetOnlyView() 

oModel:GetModel( 'B4DMASTER' ):SetDescription( STR0018  )//"Glosa/Recurso"
oModel:GetModel( 'B4EDETAIL' ):SetDescription( STR0019  )//"Itens Guia"
oModel:GetModel( 'BVODETAIL' ):SetDescription( STR0020  )  //"Tentativas de Recurso"

oModel:GetModel('B4EDETAIL'):SetNoInsertLine(.T.)

//Valida se existem codigos duplicados no aCols
oModel:SetPrimaryKey( { "B4D_FILIAL" , "B4D_OPEMOV" , "B4D_CODLDP" , "B4D_CODPEG" , "B4D_NUMAUT" } )
oModel:SetDescription( STR0021 ) //'Programa Saude'//"Gerenciamento Recurso de Glosa"
 
//--------------------------------------
//	Realiza validação dos campos que estarão disponíveis
//--------------------------------------
//oModel:SetActivate( { |oModel| RecGloAct( @oModel ) } )

Return oModel

//---------------------------------------------------------------------------
//ViewDef de Recurso de Glosa														|
//---------------------------------------------------------------------------
Static Function ViewDef()
// Cria a estrutura a ser usada na View
Local oStruB4D := FWFormStruct( 2, 'B4D' )
Local oStruB4E := FWFormStruct( 2, 'B4E' )
Local oStruBVO := FWFormStruct( 2, 'BVO' )
// Cria um objeto de Modelo de Dados baseado no ModelDef do fonte informado
Local oModel   := FWLoadModel( 'PLSRECGLO' )
// Cria o objeto de View
oView := FWFormView():New()
// Define qual o Modelo de dados será utilizado
oView:SetModel( oModel )
//Adiciona no nosso View um controle do tipo FormFields(antiga enchoice)
oView:AddField( 'VIEW_B4D' , oStruB4D, 'B4DMASTER'   )
oView:AddGrid(  'VIEW_B4E' , oStruB4E, 'B4EDETAIL'   )
oView:AddGrid(  'VIEW_BVO' , oStruBVO, 'BVODETAIL'   )

oView:CreateHorizontalBox( 'GERAL', 50 )
oView:CreateHorizontalBox( 'GRIDS', 50 )

oView:CreateFolder( 'PASTAS', 'GRIDS' )

oView:AddSheet( 'PASTAS', "ABAB4E", STR0022  ) //"Itens Guia"
oView:AddSheet( 'PASTAS', "ABABVO", STR0023 )//"Tentativas de Recurso"

oView:CreateHorizontalBox( 'GRID1', 100,,, 'PASTAS', "ABAB4E" )
oView:CreateHorizontalBox( 'GRID2', 100,,, 'PASTAS', "ABABVO" )

oView:SetOwnerView( 'VIEW_B4D' , 'GERAL'  )
oView:SetOwnerView( 'VIEW_B4E' , 'GRID1'  )
oView:SetOwnerView( 'VIEW_BVO' , 'GRID2'  ) 

oView:EnableTitleView( 'VIEW_B4D' )
oView:EnableTitleView( 'VIEW_B4E' )
oView:EnableTitleView( 'VIEW_BVO' )
// Define campos que terao Auto Incremento
//oView:AddIncrementField( 'VIEW_B4E', 'B4E_SEQB4D' )

oView:AddUserButton( STR0024, 'CLIPS', {|oView| PRECGCONH()} )//'Banco do Conhecimento'

Return oView  

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³PLRGGRVH   ³ Autor ³Rogerio Tabosa          ³ Data ³ 07.06.2014 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Grava e Atualizo a tabela de tentativas de recurso de glosa	 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLRGGRVH(cSeqB4D, cJust, nValor, cCodPad, cCodPro,;
					cSequen,dData, cHora, cSeqRec,cCodOpe,;
					cCodLdp,cCodPeg,cNumero,nGlOpe,lRecPro,;
					cParecer, cNumLotPr, cNumGuiPre, cCodRda,lInclui,;
					cJusRDA)

Local nVlrAca		:= 0
local cSeqProt  := "0001"

Default cSeqRec 	:= "" // É passado apenas quando for justificativa da Operadora pois jah tem o registro do recurso
Default cCodPad 	:= "" // É passado apenas quando for glosa por item
Default cCodPro	:= "" // É passado apenas quando for glosa por item
Default cSequen 	:= "" // É passado apenas quando for glosa por item
Default cParecer	:= '0'
Default cNumLotPr := ""
Default cNumGuiPre := ""

Default cJust := ""
Default cJusRDA := ""
Default cHora 	:= ""

Default dData 	:= CTOD("")

Default nGlOpe	:= ""

Default lRecPro	:= .F.
Default lInclui := .F.

B4D->(DbSetOrder(6)) // B4D_SEQB4D
If !B4D->(MsSeek(xFilial("B4D") + cSeqB4D)) // Sempre deve ter um B4D
	Return("")
EndIf
// Aqui eu entro se for inclusão de recurso
If Empty(cSeqRec)
		
	//	PRÓXIMO NÚMERO DE PROTOCOLO DISPONÍVEL
	BVO->(dbsetOrder(4))
	If BVO->(msSeek(xFilial("BVO")+cCodPeg)) // existe protocolo de recurso com a peg
		cSeqProt := soma1(cSeqProt)
		While (BVO->(msSeek(xFilial("BVO")+cCodPeg+cSeqProt)))
			cSeqProt := soma1(cSeqProt)
		EndDo
	EndIf

	//	PRÓXIMO NÚMERO DE SEQUÊNCIA DISPONÍVEL
	BVO->(DBSETORDER(1))
	IF BVO->(MsSeek(xFilial("BVO") + cSeqB4D)) // existe sequência do recurso
		WHILE !BVO->(EOF()) .AND. XFILIAL("BVO") + cSeqB4D == BVO->(BVO_FILIAL + BVO_SEQB4D)  
			cSeqRec := BVO->BVO_SEQREC
			BVO->(DBSKIP())
		ENDDO
	ELSE
		cSeqRec := REPLICATE("0", LEN(BVO->BVO_SEQREC))
	ENDIF
	cSeqRec := SOMA1(cSeqRec)

	RecLock("BVO", .T.)
	//	Ordem da Chave Unica	
	BVO->BVO_FILIAL := xFilial("BVO")
	BVO->BVO_OPEMOV := cCodOpe
	BVO->BVO_CODLDP := cCodLdp
	BVO->BVO_CODPEG := cCodPeg
	BVO->BVO_NUMAUT := cNumero
	BVO->BVO_SEQUEN := cSequen
	BVO->BVO_SEQREC := cSeqRec
	If !Empty(cJusRDA)
		BVO->BVO_JUSRDA 	:= cJusRDA
	EndIf
	BVO->BVO_JUSOPE 	:= cJust
	BVO->BVO_CODRDA := cCodRda
	If Empty(nGlOpe)
		BVO->BVO_NGLOPE := B4D->B4D_NGLOPE
	Else
		BVO->BVO_NGLOPE := nGlOpe
	EndIf
	BVO->BVO_DATREC := IIf(Empty(dData), dDataBase,dData)
	BVO->BVO_HORREC := IIf(Empty(cHora), Time(),cHora)
	BVO->BVO_VLRREC := IIf(nValor <= 0, B4D->B4D_VLRGLO, nValor)
	BVO->BVO_CODPAD := cCodPad
	BVO->BVO_CODPRO := cCodPro
	BVO->BVO_DESPRO := iif(empty(cCodPro),"",Posicione("BR8",1,xFilial("BR8")+cCodPad+cCodPro,"BR8_DESCRI"))
	BVO->BVO_STATUS := "0"
	BVO->BVO_SEQB4D := B4D->B4D_SEQB4D
	BVO->BVO_LOTEPR := cNumLotPr
	BVO->BVO_ENVXML := cSeqProt
	BVO->BVO_GUIGRP := cNumGuiPre
	BVO->(MsUnlock())
Else // Aqui eu entro se for resposta da operadora
	If cParecer == '1'
		nVlrAca := IIf(nValor <= 0, B4D->B4D_VLRGLO, nValor)
	Else
		nVlrAca := 0
	EndIf
	BVO->(DbSetOrder(1)) // B4D_SEQB4D
	If BVO->(MsSeek(xFilial("BVO") + cSeqB4D + cSeqRec + cSequen))
		RecLock("BVO", .F.)
			BVO->BVO_JUSOPE := cJust
			BVO->BVO_DATRES := IIf(Empty(dData), dDataBase,dData)
			BVO->BVO_HORRES := IIf(Empty(cHora), Time(),cHora)
			BVO->BVO_VLRACA := nVlrAca 
			//BVO->BVO_SEQREC := cSeqRec
			BVO->BVO_STATUS := "1"
		BVO->(MsUnlock())	
	EndIf
EndIf

//RestArea(aArea)
Return(cSeqRec)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³PRECGFIL   ³ Autor ³Rogerio Tabosa          ³ Data ³ 07.06.2014 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ MOnta o filtro												  	 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PRECGFIL(cFilter)
Local aStPerg := {	" .AND. B4D_STATUS $ '" + RECBRANCO  + "," + SEMRECURSO + "' ",;
				  		" .AND. B4D_STATUS $ '" + RECPROTOCO + "," + RECANALISE + "' ",;
				  		" .AND. B4D_STATUS $ '" + RECAUTORIZ + "," + RECAUTPARC + "' ",; 
				  		" .AND. B4D_STATUS == '" + RECNEGADO  + "' ",;
				  		""} 							//Todos

Private cLocalAt := ""

CriaSx1()

If Pergunte("PLSRECG", .T.)
	cProDe  := MV_PAR01
	cProAte := MV_PAR02
	cRdaDe  := MV_PAR03
	cRdaAte := MV_PAR04
	cStatus := MV_PAR05
	
	If !Empty(MV_PAR01)
		cFilter += " .AND. B4D_CODPEG >= '" + MV_PAR01 + "' "
	//	oMBrwBOM:SetFilter ( "BOM_DTELEG", DTOC(MV_PAR02), DTOC(MV_PAR01 ))
	EndIf 
	If !Empty(MV_PAR02)
		cFilter += " .AND. B4D_CODPEG <= '" + MV_PAR02 + "' "
	EndIf
	If !Empty(MV_PAR03)
		cFilter += " .AND. B4D_CODRDA >= '" + MV_PAR03 + "' "
	EndIf
	If !Empty(MV_PAR04)
		cFilter += " .AND. B4D_CODRDA <= '" + MV_PAR04 + "' "
	EndIf
	
	cFilter += aStPerg[MV_PAR05]
Else
	cFilter := ""
EndIf

Return()

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa   ³ CriaSX1   ³ Autor ³ Everton M. Fernandes ³ Data ³ 03.02.05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao  ³ Atualiza SX1                                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
/*/
Static Function CriaSX1()
LOCAL aRegs	 :=	{}

DbSelectArea("SX1")
SX1->(DbSetOrder(1))

//Perguntas Gerenciador
cPerg := "PLSRECG"

aAdd(aRegs,{cPerg,"01",STR0025						,"","","MV_CH1","C",8 ,0,1,"G","","MV_PAR01","","","","","","","","","","","","","","","","","","","","","","","","","","S","","","",""})//"Protocolo De?"
aAdd(aRegs,{cPerg,"02",STR0026						    ,"","","MV_CH2","C",8 ,0,1,"G",'',"MV_PAR02","","","","","","","","","","","","","","","","","","","","","","","","","","S","","","",""})//"Protocolo Ate"
aAdd(aRegs,{cPerg,"03",STR0027						,"","","MV_CH3","C",8 ,0,1,"G","","MV_PAR03","","","","","","","","","","","","","","","","","","","","","","","","","BA0PLS","S","","","",""})//"RDA De?"
aAdd(aRegs,{cPerg,"04",STR0028						    ,"","","MV_CH4","C",8 ,0,1,"G",'',"MV_PAR04","","","","","","","","","","","","","","","","","","","","","","","","","BA0PLS","S","","","",""})//"RDA Ate"
aAdd(aRegs,{cPerg,"05",STR0033					,"","","MV_CH5","C",1 ,0,1,"C",""	,"MV_PAR05",STR0032	,"","","","",STR0031	,"","","","",STR0029,"","","","",STR0030,"","","","",STR0034,"","","","","S","","","",""})//"Acatado"//"Negado"//"Recursado"//"Sem recurso"//"Status"//"Todos"

PlsVldPerg( aRegs )

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PRECGCONH  ºAutor  ³Microsiga           º Data ³  08/24/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function PRECGCONH()                 
Local aArea		:= GetArea()
Local aAreaB4D	:= B4D->(GetArea())
Local aRotBack  := {}
Private cCadastro := "" 

If Type("aRotina") == "U"
	Private aRotina := {}
	//Função exige que tenha 4 opções no aRotina ================================
	AaDd( aRotina, { STR0035, 			"MsDocument", 0, 2 } ) //STR0035//"Visualizar"
	AaDd( aRotina, { STR0036, 			"MsDocument", 0, 2 } ) //STR0036//"Visualizar"
	AaDd( aRotina, { STR0037, 			"MsDocument", 0, 2 } ) //STR0037//"Visualizar"
	aAdd( aRotina, { STR0038,		"MsDocument", 0, 3, 0, NIL } )//"Conhecimento"
	//============================================================================
	aRotBack := aRotina
Else
	aRotBack := aRotina
EndIf 

cCadastro := STR0039//"Banco de Conhecimento Recurso de Glosa"
MsDocument( "B4D", B4D->( RecNo() ), 4 )

aRotina := aRotBack

B4D->( RestArea(aAreaB4D) )
RestArea(aArea)

Return .T.    


//--------------------------------------------------------------------
/*/{Protheus.doc} A179FilAct()
Carga inicial do modelo.
@author Everton Mateus Fernandes
@since 20/06/2014
@version 1.0
@return aReturn
/*/
//--------------------------------------------------------------------
Function RecGloAct(cOp)
Local lRet			:= .T.
Default cOp		:= "I"

if !((cOp == "I" .or. cOp == "A") .and. !PLVLDBLQCO(dDataBase, {"PLS002"}, .T.)) //se a data do sistema esta no periodo bloqueado pela contabilidade, não pode executar a ação 
	cOper := cOp
	If cOp == "I" .AND. B4D->B4D_STATUS $ RECPROTOCO + "," + RECANALISE + "," + RECAUTORIZ
		Help( ,, 'HlpRecGlo',,STR0040, 1, 0 )//"O status atual não possibilita inclusão de um recurso!"
		Return()
	ElseIf cOp == "A" .AND. B4D->B4D_STATUS $ RECBRANCO  + "," + SEMRECURSO + "," + RECNEGADO  + "," + RECAUTPARC
		Help( ,, 'HlpRecGlo',,STR0041, 1, 0 )//"O status atual não possibilita analise do recurso!"
		Return()	
	EndIf
	
	If B4D->B4D_OBJREC == '1' //Recurso por PEG
		cTipRec := "P"
		FWExecView(STR0042,'PLSRECGLO', MODEL_OPERATION_UPDATE,, {|| .T. } )  //'Incluir Recurso'
	ElseIf B4D->B4D_OBJREC == '2' //Recurso por Guia ou Item
		DbSelectArea("B4E")
		B4E->(DbSetOrder(2))
		If B4E->(MsSeek(xFilial("B4E")+B4D->B4D_SEQB4D))//Recurso por Item
			//Permite a inclusão do recurso apenas para a B4E
			lRet := .F.
			cTipRec := "I"
			PLSA498REC(B4D->B4D_SEQB4D)
		Else //Recurso por guia
			cTipRec := "G"
			FWExecView(STR0043,'PLSRECGLO', MODEL_OPERATION_UPDATE,, {|| .T. } )//'Incluir Recurso'
		EndIf 
	EndIf
EndIf

Return lRet


//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} RecGloComm()

Commit do PLSRECGLO

@author Everton Mateus Fernandes

@since 20/06/2014

@version 1.0

@param ExpO:Model

@return ExpL:.T. quando sucesso no commit

/*/
//--------------------------------------------------------------------------------------------------------------------
Function RecGloComm(oMdl)

Local oModelB4D	:= oMdl:GetModel("B4DMASTER")
//Local oModelB4E	:= oMdl:GetModel("B4EDETAIL")
Local oModelBVO	:= oMdl:GetModel("BVODETAIL")

Local nOpc			:= oMdl:GetOperation()

Local aRet			:= {}
Local lRet			:= .F.

Local cParecer 	:= "0" //0 - sem parecer, 1 - Aprovado; 2 - Negado
Local lRecPeg		:= .T.	//.T. Recurso por PEG; .F. -  Recurso por GUIA
Local cStatus		:= "0" //0=Sem rec de glosa;1=Rec Glosa Protocolado;2=Rec Glosa Em Analise;3=Rec Glosa Autorizado;4=Rec Glosa Negado;5=Aut Parcial
Local nVlrGlo		:= 0
Local nVlrAct		:= 0
Local nVlrPag		:= 0
Local dDatRec		:= StoD("")
Local dDatPar		:= StoD("")
Local dDatAn		:= StoD("")
Local nVlrRec		:= 0
Local cJust		:= ""
Local cCmpAca		:= "B4D_ACAPRO"
Local cSeqRec		:= ""
//For nX := 1 To oMdlGrid:Length()

	
	oModelBVO:GoLine(oModelBVO:Length())
	
	if(cTipRec $ "P,G" .and. cOper == "A") //se é protocolo ou guia completa e é uma análise de recurso
		cSeqRec := oModelBVO:GetValue( 'BVO_SEQREC' )
	else
		cSeqRec := oModelB4D:GetValue( 'B4D_SEQREC' )
	endIf	
	
	lRecPeg := oModelB4D:GetValue( 'B4D_OBJREC' ) == '1'//!Empty(oModelB4D:GetValue("B4D_GLOPRT"))
	If lRecPeg
		cCmpAca := "B4D_ACAPRO"
	Else
		cCmpAca := "B4D_ACAGUI"
	EndIf
	cStatus := oModelB4D:GetValue( 'B4D_STATUS')
	
	nVlrGlo := oModelB4D:GetValue("B4D_VLRGLO")
	nVlrRec := oModelB4D:GetValue("B4D_VLRGLO")
	
	nQtdTent := oModelB4D:GetValue("B4D_QTDIRP")
	
	If cStatus $ " ,0,4" //Se está incluindo um recurso novo
		dDatRec := Date() //B4D_DATREC
		//Verificar prazo e qtd de recursos
		If lRecPeg
			cJust	:= oModelB4D:GetValue( 'B4D_JUSPRO')
		Else
			cJust	:= oModelB4D:GetValue( 'B4D_JUSGUI')
		EndIf
	ElseIf cStatus $ "1,2" //Se está analisando um recurso
		Do Case
			Case Empty(oModelB4D:GetValue( cCmpAca ))
				dDatAn := Date()
				cParecer := "0"
				nVlrAct := 0
				nVlrPag := 0
			Case oModelB4D:GetValue( cCmpAca ) == 'S'
				dDatPar := Date()
				cParecer := "1"
				nVlrAct := oModelB4D:GetValue("B4D_VLRGLO")
				nVlrPag := oModelB4D:GetValue("B4D_VLRGLO")
			Case oModelB4D:GetValue( cCmpAca ) == 'N'
				dDatPar := Date()
				cParecer := "2"
				nVlrAct := 0
				nVlrPag := 0
		EndCase	
	EndIf
	
	aRet := PLSAGRVREC(	oModelB4D:GetValue("B4D_OPEMOV"),;
							oModelB4D:GetValue("B4D_CODLDP"),;
							oModelB4D:GetValue("B4D_CODPEG"),;
							oModelB4D:GetValue("B4D_NUMAUT"),;
							oModelB4D:GetValue("B4D_ORIMOV"),;
							oModelB4D:GetValue("B4D_TIPGUI"),;
							oModelB4D:GetValue("B4D_CODRDA"),;
							/*cCodLoc*/,;
							/*cCodEsp*/,;
							/*B4E->B4E_CODPAD*/,;
							/*B4E->B4E_CODPRO*/,;
							/*cRegiao*/,;
							/*cFace*/,;
							/*B4E->B4E_SEQUEN*/,;
							/*QtdPro*/,;
							/*DatPro*/,;
							nVlrGlo,; //valor da glosa
							nVlrPag,; //Valor acatado. Para protocolo de PEG e GUIA sempre é o total da glosa
							Date(),;
							Nil,;
							Nil,;
							Nil,;
							Nil,;
							Nil,;
							oModelB4D:GetValue( 'B4D_STATUS'),;
							cJust,;
							__cUserId,;
							cParecer,;
							.F.,;
							cSeqRec,; 
							dDatAn, ;
							dDatPar,;
							nVlrAct,;//
							oModelB4D:GetValue('B4D_NGLOPE'),;
							oModelB4D:GetValue('B4D_SEQB4D'),;
							nVlrRec,;
							cTipRec )//cTipRec
	
	If aRet[1]
		oModelB4D:SetValue('B4D_DATREC', dDatRec)
		oModelB4D:SetValue('B4D_SEQREC', aRet[03])
		oModelB4D:SetValue('B4D_TOTACA', nVlrAct)
		oModelB4D:SetValue('B4D_TOTREC', nVlrGlo)
		oModelB4D:SetValue('B4D_STATUS', aRet[04])
		If aRet[04] == "1"
			nQtdTent ++
			oModelB4D:SetValue(cCmpAca, '')
			oModelB4D:SetValue("B4D_QTDIRP", nQtdTent) 
		EndIf
		
		lRet := FwFormCommit(oMdl,/*bBeforeLin*/,/*bAfterLin*/)
	Else
		 lRet := .F.
		 Help( ,, 'HlpRecGlo',,aRet[2], 1, 0 ) 
		
	EndIf
	    
Return lRet
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PLCANCREC  ºAutor  ³Microsiga           º Data ³  05/24/14   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³  Cancelamento do recurso de glosa                          º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Function PLCANCREC(cSeqB4D,cSeqRec,nRecno, lPortal)  
Local aArea		:= GetArea()
Local cObjRec		:= "" // Objeto do recurso //1=Protocolo;2=Guia;3=Itens Guia
Local cMsgRet		:= ""
Local nTotRec		:= 0

Default cSeqB4D 	:= ""
Default cSeqRec 	:= ""
Default nRecno 	:= 0
Default lPortal 	:= .F.

If !Empty(cSeqB4D)
	B4D->(DbSetOrder(6)) // B4D_SEQB4D
	B4D->(MsSeek(xFilial("B4D") + cSeqB4D)) 
ElseIf nRecno > 0
	B4D->(DbGoTo(nRecno))
EndIf

If !B4D->(Found())	
	If lPortal
		cMsgRet := STR0044//"Impossivel cancelar o recurso, dados incorretos!"
	Else
		HELP('PLSRECGLO',, 'PLSRECGLO',, STR0045, 1, 0)//"Impossivel cancelar o recurso, dados incorretos!"
	EndIf
	 
	Return(cMsgRet)
ElseIf B4D->B4D_STATUS <> RECPROTOCO
	If lPortal
		cMsgRet := STR0046//"O recurso só pode ser cancelado com o status de protocolado!"
	Else
		HELP('PLSRECGLO',, 'PLSRECGLO',, STR0047, 1, 0)//"O recurso só pode ser cancelado com o status de protocolado!"
	EndIf 
	Return(cMsgRet)
EndIf

cObjRec := B4D->B4D_OBJREC
If cObjRec == "2" // Preciso fazer isso porque na TISS não tem o 3 (itens) 
	B4E->(DbSetOrder(1))
	If B4E->(MsSeek(xFilial("B4E")+B4D->(B4D_OPEMOV+B4D_ANOAUT+B4D_MESAUT+B4D_NUMAUT)))
		cObjRec := "3" 
	EndIf
EndIf

If !Empty(cSeqRec)
	BVO->(DbSetOrder(1)) 
	BVO->(MsSeek(xFilial("BVO") + B4D->B4D_SEQB4D + cSeqRec))
EndIf
// Cancelamento de recurso por Guia/PEG
If cObjRec $ "1,2"
	RecLock("B4D", .F.)
		B4D->B4D_STATUS := SEMRECURSO
		If !Empty(B4D->B4D_SEQREC)
			B4D->B4D_SEQREC := PlsSub1(B4D->B4D_SEQREC, TamSx3("B4D_SEQREC")[1])
		EndIf
		B4D->B4D_JUSPRO := ""
		B4D->B4D_JUSGUI := ""
		B4D->B4D_DATREC := CTOD("")
		B4D->B4D_TOTREC := 0
		B4D->B4D_QTDIRP := IIf(B4D->B4D_QTDIRP <= 0,0,B4D->B4D_QTDIRP - 1)
	B4D->(MsUnlock())

	If !Empty(cSeqRec)
		RecLock("BVO", .F.)
			BVO->(DbDelete())
		BVO->(MsUnlock())
	Else
		cSeqRec := PlGetLBVO(B4D->B4D_SEQB4D)
		BVO->(DbSetOrder(1))  // BVO_FILIAL+BVO_SEQB4D+BVO_SEQREC+BVO_SEQUEN
		If BVO->(MsSeek(xFilial("BVO") + B4D->B4D_SEQB4D + cSeqRec))
			RecLock("BVO", .F.)
				BVO->(DbDelete())
			BVO->(MsUnlock())
		EndIf		
	EndIf
	
ElseIf cObjRec == "3" // Cancela Glosa por item
	BVO->(DbSetOrder(1))  // BVO_FILIAL+BVO_SEQB4D+BVO_SEQREC+BVO_SEQUEN
	B4E->(DbSetOrder(2)) //B4E_FILIAL+B4E_SEQB4D+B4E_SEQUEN// Vou varrer os itens da guia no B4E buscando quem teve recurso e esta na BVO como em aberto pra voltar
	If B4E->(MsSeek(xFilial("B4E")+B4D->(B4D_SEQB4D))) //		
		While !B4E->(Eof()) .And. B4E->(B4E_FILIAL+B4E_SEQB4D)== xFilial("B4D")+B4D->B4D_SEQB4D
			
			If BVO->(MsSeek(xFilial("BVO") + B4D->B4D_SEQB4D + B4E->B4E_SEQREC)).AND. BVO->BVO_STATUS == "0" .AND. B4E->B4E_STATUS == "1"
				RecLock("BVO", .F.)
					BVO->(DbDelete())
				BVO->(MsUnlock())
				
				nTotRec += B4E->B4E_VLRREC
				
				RecLock("B4E", .F.)
					B4E->B4E_SLDREC := B4E->B4E_VLRGLO
					B4E->B4E_STATUS := SEMRECURSO
					B4E->B4E_JUSPRE := ""
					B4E->B4E_VLRREC := 0
					If !Empty(B4E->B4E_SEQREC)
						B4E->B4E_SEQREC := PlsSub1(B4E->B4E_SEQREC, TamSx3("B4E_SEQREC")[1])
					EndIf
					B4E->B4E_QTDIRP := IIf(B4E->B4E_QTDIRP <= 0,0,B4E->B4E_QTDIRP - 1)
				B4E->(MsUnlock())
			EndIf
			B4E->(DbSkip())
		EndDo
		//Atualiza status da B4D
		cChaveB4E := B4D->(B4D_OPEMOV+B4D_CODLDP+B4D_CODPEG+B4D_NUMAUT+B4D_ORIMOV)
		PAtuStB4D(cChaveB4E,"I",B4D->B4D_SEQB4D, B4D->B4D_DATREC, B4D->B4D_CODPEG) 
		
		RecLock("B4D", .F.)
			B4D->B4D_SEQREC := ""
			B4D->B4D_JUSPRO := ""
			B4D->B4D_JUSGUI := ""
			B4D->B4D_DATREC := CTOD("")
			If B4D->B4D_TOTREC > nTotRec	// subtraio o valor 		
				B4D->B4D_TOTREC := (B4D->B4D_TOTREC - nTotRec)
			Else
				B4D->B4D_TOTREC := 0
			EndIf
		B4D->(MsUnlock())	
	EndIf
			
EndIf
 
If !lPortal .AND. Empty(cMsgRet)
	MsgInfo(STR0048)//"Recurso cancelado com sucesso!"
EndIf


RestArea(aArea)
Return(cMsgRet)
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PlGetLBVO  ºAutor  ³Microsiga           º Data ³  05/24/14   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³  Retorna a ultima tentativa de recurso                     º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Function PlGetLBVO(cSeqB4D)
Local aArea		:= GetArea()
Local cSql			:= ""
Local cRet			:= ""

cSql += " SELECT MAX(BVO_SEQREC) SEQREC FROM " + RetSqlName("BVO") 
cSql += " WHERE BVO_SEQB4D = '" + cSeqB4D + "' AND D_E_L_E_T_ = ' ' AND BVO_FILIAL = '" + xFilial("BVO") + "'"

cSQL := ChangeQuery(cSQL)
TCQUERY cSQL NEW Alias "SEQBVO"

If !SEQBVO->(Eof())
	cRet := SEQBVO->SEQREC
EndIf

RestArea(aArea)
Return(cRet)

//-------------------------------------------------------------------
/*/{Protheus.doc} impRecGl
imprime guia de recurso de glosa 

@author  PLS TEAM
@version P11
@since   25.09.15
/*/
//------------------------------------------------------------------- 
function impRecGl()
local aArea	     := getArea()
local aRet := {'',''}
private nLastKey := 0
private cTitulo	 := "GUIA DE RECURSO DE GLOSAS"

nEpoca := set(5, 1910)

rptStatus({|lEnd| aRet := execBlock('PPRELRG', .f., .f., { B4D->(recno()), getNewPar("MV_PWAITR",.t.) , PLSTISSVER(), .f.} ) }, cTitulo)

if !empty(aRet[2])
	msgAlert(aRet[2])
endIf

set(5, nEpoca)

restArea(aArea)

return