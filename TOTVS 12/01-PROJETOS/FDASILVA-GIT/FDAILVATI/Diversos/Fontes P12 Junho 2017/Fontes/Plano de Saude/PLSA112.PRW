#INCLUDE "PLSA112.ch"
#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'FWMVCDEF.CH'
#INCLUDE 'TBICONN.CH'  
#include "PLSMGER.CH" 

#DEFINE PLS_MODELO_CABECALHO	"VIEWDEF.PLSA112"

Function PLSA112()
Local oBrowse

oBrowse := FWMBrowse():New()
oBrowse:SetAlias('B27')
oBrowse:SetDescription(STR0001) //"Tabela de Valores"

oBrowse:Activate()

Return nil
              
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³ MenuDef ³ Autor ³ Totvs                  ³ Data ³ 16.02.11 ³±±±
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
AaDd( aRotina, { STR0002, 	PLS_MODELO_CABECALHO, 0, K_Visualizar } ) //"Visualizar"
AaDd( aRotina, { STR0003, 	PLS_MODELO_CABECALHO, 0, K_Incluir} ) //"Incluir"
AaDd( aRotina, { STR0004, 	PLS_MODELO_CABECALHO, 0, K_Alterar} ) //"Alterar"
AaDd( aRotina, { STR0005, 	PLS_MODELO_CABECALHO, 0, K_Excluir} ) //"Excluir"

Return aRotina


//-------------------------------------------------------------------
Static Function ModelDef()
// Cria a estrutura a ser usada no Modelo de Dados
Local oStruB27 := FWFormStruct( 1, 'B27', /*bAvalCampo*/,/*lViewUsado*/ )
Local oStruB28 := FWFormStruct( 1, 'B28', /*bAvalCampo*/,/*lViewUsado*/ )
Local oModel   := MPFormModel():New('PLSA112MD', /*bPreValidacao*/, {|oModel|Pls112Vld(oModel)}/*bPosValidacao*/, /*bCommit*/, /*bCancel*/ )

//oModel := MPFormModel():New('COMP011MODEL', /*bPreValidacao*/, { |oMdl| COMP011POS( oMdl ) }, /*bCommit*/, /*bCancel*/ )

// Adiciona ao modelo uma estrutura de formulário de edição por campo
oModel:AddFields( 'B27MASTER', /*cOwner*/, oStruB27, /*bPreValidacao*/, /*bPosValidacao*/, /*bCarga*/ )

// Adiciona ao modelo uma estrutura de formulário de edição por grid
oModel:AddGrid( 'B28DETAIL', 'B27MASTER', oStruB28,,{ |oGrid| bLineB28(oGrid, "NUS" ) }, /*bPreVal*/,/*bPreVal*/, {|oModel,y| GridLoad(oModel,y)}/*BLoad*/ )
oModel:GetModel("B28DETAIL"):SetUniqueLine({"B28_SEQUEN", "B28_VIGINI", "B28_VIGFIM"})

// Faz relaciomaneto entre os compomentes do model
oModel:SetRelation( 'B28DETAIL', { 	{ 'B28_FILIAL', 'xFilial( "B28" )' },; 
									{ 'B28_CODINT', 'B27_CODINT' },; 
									{ 'B28_CODTAB', 'B27_CODTAB' }}, B28->(IndexKey(1)) )

// Indica que é opcional ter dados informados na Grid
oModel:GetModel( 'B28DETAIL' ):SetOptional(.F.)

// Adiciona a descricao do Modelo de Dados
oModel:SetDescription( STR0006 ) //"Tabela de Valorização"

// Adiciona a descricao do Componente do Modelo de Dados
oModel:GetModel( 'B27MASTER' ):SetDescription( STR0006 ) //"Tabela de Valorização"
oModel:GetModel( 'B28DETAIL' ):SetDescription( STR0007 ) //"Tabela de Vigências"

Return oModel


//-------------------------------------------------------------------
Static Function ViewDef()
// Cria um objeto de Modelo de Dados baseado no ModelDef do fonte informado
Local oStruB27 := FWFormStruct( 2, 'B27' )
Local oStruB28 := FWFormStruct( 2, 'B28' )
// Cria a estrutura a ser usada na View
Local oModel   := FWLoadModel( 'PLSA112' )
Local oView

// Cria o objeto de View
oView := FWFormView():New()

// Define qual o Modelo de dados será utilizado
oView:SetModel( oModel )

//Adiciona no nosso View um controle do tipo FormFields(antiga enchoice)
oView:AddField( 'VIEW_B27', oStruB27, 'B27MASTER' )  

//Adiciona no nosso View um controle do tipo FormGrid(antiga newgetdados)
oView:AddGrid(  'VIEW_B28', oStruB28, 'B28DETAIL' )
oView:AddIncrementField("VIEW_B28","B28_SEQUEN")	

// Criar um "box" horizontal para receber algum elemento da view
oView:CreateHorizontalBox( 'SUPERIOR', 30 )
oView:CreateHorizontalBox( 'INFERIOR', 70 )

// Relaciona o ID da View com o "box" para exibicao
oView:SetOwnerView( 'VIEW_B27', 'SUPERIOR' )
oView:SetOwnerView( 'VIEW_B28', 'INFERIOR' )

Return oView

//----------------------------------------------------------------
// Faz a carga dos dados Ordenando as Criticas.                                         
//----------------------------------------------------------------
Static Function GridLoad(oModel,y)
Local aRetorno := {}
Local aDefault := FormLoadGrid(oModel,y)
Local aDados := aClone(aDefault) 

If Len(aDados) > 0
	aDados := aClone(ASort(aDados,,, { |x,y| x[1] < y[1] }))
Endif

Return aDados

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ValDtBC5    ³ Autor ³ Tulio Cesar       ³ Data ³ 25.06.2002 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Valida data na digitacao da tabela de preco				  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function bLineB28(oGrid)
Local lRet		:= .T.
Local nOperation:= oGrid:GetOperation()
Local aArea 	:= GetArea()
Local aAcolsAx	:= aClone(oGrid:aDataModel)
Local nLines 	:= oGrid:GetQtdLine()
Local nPosDtIni := GdFieldPos("B28_VIGINI",oGrid:aHeader)
Local nPosDtFim := GdFieldPos("B28_VIGFIM",oGrid:aHeader)
Local nX
Local aMat 		:= {}
Local nPos		:= 0

If nOperation == 3 .OR. nOperation == 4 
                                              	
	// Essas são as datas da linha atual.
	dDtIni := oGrid:GetValue("B28_VIGINI",oGrid:nLine)
	dDtFim := oGrid:GetValue("B28_VIGFIM",oGrid:nLine)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Se data inicio for maior que final nao permite									 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If dDtIni > dDtFim .And. ! Empty(dDtFim)
		Help(,,"PLSANAFAI2")	// NAO OK
		lRet := .F.
	Endif
	
	If lRet
		For nX := 1 To nLines
			// Desconsidera a propria linha.
			If nX == oGrid:nLine
				Loop
			Endif
		 
		 	// Atualiza a linha do grid para futuras verificações
			If (!Empty(oGrid:GetValue("B28_VIGINI", nX)) .OR. !Empty(oGrid:GetValue("B28_VIGFIM", nX))) .and. !oGrid:IsDeleted(nX) .AND. oGrid:GetValue("B28_PTANES", nX) == oGrid:GetValue("B28_PTANES", oGrid:nLine)
				AaDd( aMat,{ aAcolsAx[nX][1][1][nPosDtIni],aAcolsAx[nX][1][1][nPosDtFim] } )
			Endif
		Next	

		If Len(aMat) > 0 
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Verifica se ja cadastrado												 ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			nPos := AsCan(aMat,{ |x| Empty(x[2])} )
		
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Se tem vigencia com data final em aberta verifica se a data final e menor que a inicial³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If nPos > 0 
				If Empty(dDtFim) 
					Help("",1,'Há outra vigência com data final em aberto para este porte anestésico!')	// OK
					lRet := .F.
				EndIf
				
				If lRet .and. dDtFim >= aMat[nPos,1]
					Help(" ",1,'Há uma vigência aberta que contempla o período desta vigência')	// NAO OK
					lRet := .F.
				EndIf
			
				nPos := AsCan(aMat,{ |x| dDtIni >= x[1] .And. dDtIni <= x[2] .Or. dDtIni < x[1] .And. dDtFim > x[1] } )
				If lRet .and. nPos > 0
					Help(" ",1,'PLSA112C')	// NAO OK
					lRet := .F.
				EndIf
			
				nPos := AsCan(aMat,{ |x| dDtIni >= x[1] .And. dDtFim <= x[2]  } )
				If lRet .and. nPos > 0
					Help(" ",1,'PLSA112C')	// NAO OK
					lRet := .F.
				EndIf
			Else
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Se e valido o intervalo																   ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				nPos := AsCan(aMat,{ |x| dDtIni <= x[2]  } )
				If lRet .and. nPos > 0
					Help(" ",1,'O início da Vigência ocorre antes do término da anterior')	// OK
					lRet := .F.
				EndIf
			EndIf
		Endif		
	Endif
Endif

// Restaura area.
RestArea(aArea)
Return(lRet)	


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PLSA112   ºAutor  ³Microsiga           º Data ³  03/21/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function Pls112Vld(oModel)
Local nOperation:= oModel:GetOperation()
Local lRet := .T.
Local cSql := ""
Local cCampoVld := ""

If nOperation == 5 // Excluir
	If B27->B27_TIPO == "1" // Valida US
		cCampoVld := "B23_CDTBUS"
		
	Elseif B27->B27_TIPO == "2" // Valida FILME
		cCampoVld := "B23_CDTBFM"
		
	Elseif B27->B27_TIPO == "3" // Valida UCO
		cCampoVld := "B23_CDTBUC"
	
	Endif

	If !Empty(cCampoVld)
		cSql := "SELECT * FROM "+RetSqlName("B23")+" WHERE B23_FILIAL = '"+xFilial("B23")+"' "
		cSql += "AND B23_CODINT = '"+B27->B27_CODINT+"' "
		cSql += "AND "+cCampoVld+" = '"+B27->B27_CODTAB+"' "
		cSql += "AND D_E_L_E_T_ = ' '"
		PlsQuery(cSql,'Trb112V')

		If !Trb112V->( Eof() ) 	
			Help(" ",1,'PLSA112E')	// OK
			lRet := .F.		
		Endif
		
		Trb112V->( dbCloseArea() )		
	Endif
Endif

Return( lRet )

/*
PLS28WEN
*/
function PLS28WEN()
local lRet := .t.


return(lRet)

/*
Verifica porte anestésico
*/
function PLS112PA(x, y)

Local lRet := .F.

BKF->(DbSetOrder(1))
BKF->(MsSeek(xFilial("BKF") + x))

While !lRet .AND. BKF->BKF_CODINT == x .AND. !(BKF->(EoF()))
	If BKF->BKF_SEQPOR == y
		lRet := .T.
	EndIf
	BKF->(Dbskip())
EndDo

return lRet