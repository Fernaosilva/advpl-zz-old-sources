#include "FATA330.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "TopConn.ch"


#DEFINE LIST_CONTATOS 	1
#DEFINE LIST_CLIENTES 	2
#DEFINE LIST_PROSPECTS	3

//--------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} FATA330()
Exibe tela para associacao de contatos importados e contas do representante ativo

@author Vendas CRM
@since 04/06/2013
/*/
//--------------------------------------------------------------------------------------------------------------

Function FATA330()
Local oPanel		:= Nil
Local oFWLayer	:= Nil
Local aCoors		:= FWGetDialogSize(oMainWnd)

Local oLContatos
Local oLbxContatos
Local cContatos
Local aContatos
	
Local oLClientes
Local oLbxClientes
Local cClientes
Local aClientes

Local oLProspects
Local oLbxProspects
Local cProspects
Local aProspects	

Local aGeral := {}

Local oConfirmar
Local oCancelar
Local oLOpcoes

Local aSize := {} 
Local aInfo := {} 
Local aObj := {} 
Local aPObj := {} 
Local aPGet := {}


/*
aGeral -> { codContato | {aClientes} | {aProspects} }
aContatos -> { CodContato | Nome | Email }
aClientes -> { Selecionado | CodCli | Loja | Nome | Filial } 


Definição Conceitual:
O aGeral contem todos os contatos e para cada contato um array de clientes e um de prospects para montar os grids
No changeline da lista de contatos, o sistema ira carregar nos grids de clientes e prospects os arrays referentes aquele contato
Os Arrays utilizados nos grids serao temporarios contendo apenas a lista de clientes ou prospects do contato selecionado no momento
Em cada marcacao feita (selecao de cliente ou prospect) o sistema ira atualizar os respectivos arrays de clientes e prospects do contato no array aGeral

*/


aSize := MsAdvSize()

DEFINE MSDIALOG oPanel TITLE STR0001 FROM aSize[7],aSize[1] TO aSize[6],aSize[5] PIXEL//"Associacao Contatos x Contas"
 	
	
// Configura o FWLayer	
oFWLayer := FWLayer():New()
oFWLayer:Init( oPanel, .F. )

oFWLayer:AddCollumn( "Coluna 1", 50 )
oFWLayer:AddWindow( "Coluna 1", "Window 1", STR0002, 80, .F., .T., , , , CONTROL_ALIGN_CENTER ) //"Contatos"
oFWLayer:AddWindow( "Coluna 1", "Window 4", STR0003, 20, .F., .T., , , , CONTROL_ALIGN_CENTER )//"Opções"
oFWLayer:AddCollumn( "Coluna 2", 50 )	
oFWLayer:AddWindow( "Coluna 2", "Window 2", STR0004, 50, .T., .T. )	//"Clientes"
oFWLayer:AddWindow( "Coluna 2", "Window 3", STR0005, 50, .T., .T. )//"Prospects"

oLContatos		:= oFWLayer:GetWinPanel( "Coluna 1", "Window 1" )	
oLClientes		:= oFWLayer:GetWinPanel( "Coluna 2", "Window 2" )		
oLProspects	:= oFWLayer:GetWinPanel( "Coluna 2", "Window 3" )
oLOpcoes		:= oFWLayer:GetWinPanel( "Coluna 1", "Window 4" )

@ 01,01 LISTBOX oLbxContatos VAR cContatos FIELDS HEADER STR0006, STR0008, STR0007 SIZE 290,280 OF oLContatos PIXEL //"Codigo"//"Email"//"Nome"
@ 01,01 LISTBOX oLbxClientes VAR cClientes FIELDS HEADER " ",STR0009, STR0010, STR0011 SIZE 290,170 OF oLClientes PIXEL //"Codigo"//"Loja"//"Nome"
@ 01,01 LISTBOX oLbxProspects VAR cProspects FIELDS HEADER " ",STR0012, STR0013, STR0014 SIZE 290,170 OF oLProspects PIXEL //"Codigo"//"Loja"//"Nome"
@ 005, 005 BUTTON oConfirmar PROMPT STR0015 SIZE 036, 012 OF oLOpcoes PIXEL ACTION (IIf(Len(aGeral)>0,(IF(FT330AssociaCont(aGeral), oPanel:End(), Nil)),Help(" ",1,"REGNOIS")))//"Confirmar"
@ 005, 045 BUTTON oCancelar PROMPT STR0016 SIZE 036, 012 OF oLOpcoes PIXEL ACTION (oPanel:End())//"Cancelar"

	
//configura lisbox
aContatos := FT330GetDados(LIST_CONTATOS)

If Len(aContatos) > 0

	//----------------------------------------------------------------------------------------
	//Para a montagem dos grids de clientes e prospecs existem os pontos de entrada 
	//FT330CLI e FT330PRO que recebem como parametro o codigo do vendedor (representante)
	//e devem retornar um array com os clientes ou prospects na seguinte estrutura:
	// { .F. | Codigo da entidade | Loja | Nome | Filial } 
	// ----------------------------------------------------------------
	// .F. - Será usado para o usuário marcar a associacao com a entidade
	// Codigo da entidade = codigo do Cliente ou Prospect
	// Loja = Loja do Cliente ou Prospect
	// Filial = Filial do Cliente ou Prospect
	//----------------------------------------------------------------------------------------
	If ExistBlock("FT330CLI")
		aClientes := ExecBlock("FT330CLI",.F.,.F., {Ft320RpSel()})
	Else
		aClientes := FT330GetDados(LIST_CLIENTES)
	EndIf
	
	If ExistBlock("FT330PRO")
		aProspects := ExecBlock("FT330PRO",.F.,.F., {Ft320RpSel()})
	Else
		aProspects := FT330GetDados(LIST_PROSPECTS)
	EndIf
	
	
	
	aGeral := FT330AgrupaArrays(aContatos, aClientes, aProspects)
		
	Ft330CntList(oLbxContatos, aContatos, aGeral, oLbxClientes, oLbxProspects)
	Ft330ListCliPros(oLbxClientes, aClientes, aGeral, aContatos[oLbxContatos:nAt][1], LIST_CLIENTES)
	Ft330ListCliPros(oLbxProspects, aProspects, aGeral, aContatos[oLbxContatos:nAt][1], LIST_PROSPECTS)
EndIf	


ACTIVATE MSDIALOG oPanel CENTERED


Return


//--------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} Ft330CntList()
Configura listbox de contatos

@param oListBox listbox de contatos
@param aContatos array com lista de contatos 
@param aGeral array com lista de contatos e listas de clientes e prospects de cada contato 
@param oLbxClientes listbox de clientes 
@param oLbxProspects listbox de prospects

@author Vendas CRM
@since 04/06/2013
/*/
//--------------------------------------------------------------------------------------------------------------
Function Ft330CntList(oListBox, aContatos, aGeral, oLbxClientes, oLbxProspects) 
If 	Len(aContatos) > 0
	
	oListBox:SetArray( aContatos  )
	oListBox:bLine := 	{||	{	;
										aContatos[oListBox:nAt,1]	,;
										aContatos[oListBox:nAt,2]	,;
										aContatos[oListBox:nAt,3]	,;								
										}	;
									}
									
	oListBox:Refresh()
									
	oListBox:bChange := {|| FT330ChangeLine(aGeral, aContatos[oListBox:nAt,1], oLbxClientes, oLbxProspects ) } //troca o aContas de cliente e prospect buscando os arrays do aGeral referente ao novo contato posicionado
	
EndIf
									
Return


//configura listbox de clientes ou prospects (o aContas deve ser ja o relativo ao contato selecionado)
Function Ft330ListCliPros(oListBox, aContas, aGeral, cCodContato, cTypeCliPros) 
If 	!Empty(cCodContato) .AND. Len(aContas) > 0
	oListBox:SetArray( aContas )
	
	oListBox:bLine := 	{||	{	;
										IIF(aContas[oListBox:nAt,1], LoadBitmap( GetResources(), "LBOK" ),LoadBitmap( GetResources(), "LBNO" )) ,;	 //verifica se o registro (cliente ou prospect esta selecionado para alterar o checkbox
										aContas[oListBox:nAt,2]	,;
										aContas[oListBox:nAt,3]	,;
										aContas[oListBox:nAt,4]	,;								
										}	;
									}
									
	oListBox:Refresh()
										
	
	oListBox:bLDblClick := {|| FT330SelItem(oListBox, aContas,oListBox:nAt, aGeral, cCodContato, cTypeCliPros) }
	
EndIf
									
Return


//--------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} FT330GetDados()
Busca dados da base para montar arrays de contatos, clientes ou prospect

@param nType 1 = Contatos / 2 = Clientes / 3 = Prospects

@return aContas array com dados da entidade
@author Vendas CRM
@since 04/06/2013
/*/
//--------------------------------------------------------------------------------------------------------------
Function FT330GetDados(nType)

Local aContas := {}
Local cQuery := ""


If Select("TMPCONT") > 0
	DBSelectArea("TMPCONT")   
	TMPCONT->(DBCloseArea())
EndIf


If nType == LIST_CONTATOS	
	// Busca contatos relacionados com o representante que estao pendendes de associacao.
	cQuery := " SELECT DISTINCT SU5.U5_CODCONT , SU5.U5_CONTAT, SU5.U5_EMAIL FROM " +RetSqlName("SU5")+ " SU5 "+CRLF
	cQuery += " WHERE SU5.D_E_L_E_T_ = '' AND SU5.U5_FILIAL = '" + xFilial("SU5") + "' AND SU5.U5_CODSA3 LIKE '" +  Ft320RpSel() + "'"
	cQuery += " AND SU5.U5_CODCONT NOT IN (SELECT DISTINCT AC8.AC8_CODCON FROM " +RetSqlName("AC8")+ " AC8 )"
ElseIf nType == LIST_CLIENTES
	// Busca clientes relacionados com o representante 
	cQuery := " SELECT DISTINCT ADL.ADL_CODENT , ADL.ADL_FILENT , ADL.ADL_LOJENT, ADL.ADL_NOME FROM " +RetSqlName("ADL")+ " ADL "+CRLF
	cQuery += " WHERE ADL.D_E_L_E_T_ = '' AND ADL.ADL_FILIAL = '" + xFilial("ADL") + "' AND ADL.ADL_VEND LIKE '" +  Ft320RpSel() + "'"
	cQuery += " AND ADL_ENTIDA = 'SA1' "

ElseIf nType == LIST_PROSPECTS
	// Busca prospects relacionados com o representante 
	cQuery := " SELECT DISTINCT ADL.ADL_CODENT , ADL.ADL_FILENT , ADL.ADL_LOJENT, ADL.ADL_NOME FROM " +RetSqlName("ADL")+ " ADL "+CRLF
	cQuery += " WHERE ADL.D_E_L_E_T_ = '' AND ADL.ADL_FILIAL = '" + xFilial("ADL") + "' AND ADL.ADL_VEND LIKE '" +  Ft320RpSel() + "'"
	cQuery += " AND ADL_ENTIDA = 'SUS' "

EndIf

TcQuery cQuery NEW ALIAS "TMPCONT" 

While TMPCONT->(!Eof())
	If nType == LIST_CONTATOS	
		Aadd(aContas,{TMPCONT->U5_CODCONT, TMPCONT->U5_CONTAT, TMPCONT->U5_EMAIL})
	Else
		Aadd(aContas,{.F., TMPCONT->ADL_CODENT, TMPCONT->ADL_LOJENT, TMPCONT->ADL_NOME, TMPCONT->ADL_FILENT})
	EndIf
	TMPCONT->(dbSkip())
EndDo

TMPCONT->(DBCloseArea())

Return aContas

//--------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} FT330AgrupaArrays()
Junta listas de contatos, prospect e clientes em um array só

@param aContatos array de contatos
@param aClientes array de clientes
@param aProspects array de prospects
@return aRet array com todos os dados agrupados
@author Vendas CRM
@since 04/06/2013
/*/
//--------------------------------------------------------------------------------------------------------------
Function FT330AgrupaArrays(aContatos, aClientes, aProspects)
/*
aGeral -> { codContato | {aClientes} | {aProspects} }
aClientes -> { Selecionado | CodCli | Loja | Nome } 
*/

Local aRet := {}
Local nX := 0

For nX := 1 to Len(aContatos)
	Aadd(aRet,{aContatos[nX,1], AClone(aClientes), AClone(aProspects) } )
Next nX


Return aRet



//--------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} FT330SelItem()
Realiza a selecao do registro (marca ou desmarca flags)

@author Vendas CRM
@since 04/06/2013
/*/
//--------------------------------------------------------------------------------------------------------------
Function FT330SelItem(oListBox, aContas, nPosItem, aGeral, cCodContato, cTypeCliPros)

//inverte selecao
aContas[nPosItem,1] := !aContas[nPosItem,1]
//atualiza listbox
Ft330ListCliPros(oListBox, aContas, aGeral, cCodContato, cTypeCliPros) 

//atualiza aGeral - array de todos os contatos
FT330AtuGeral(aContas, aGeral, cCodContato, cTypeCliPros)

Return


//--------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} FT330AtuGeral()
Atualiza array geral com dados do array utilizado no momento nos listbox clientes ou prospects

@param aContas array de dados do listbox
@param aGeral array geral (junção dos contatos + clientes e prospects para cada contato)
@param cCodContato codigo do contato posicionado
@param cTypeCliPros define se o array aContas é referente a clientes ou prospects

@author Vendas CRM
@since 04/06/2013
/*/
//--------------------------------------------------------------------------------------------------------------

Function FT330AtuGeral(aContas, aGeral, cCodContato, cTypeCliPros)
Local nType := 0
Local nPosGeral := 0

If cTypeCliPros == LIST_CLIENTES
	nType := 2
ElseIF cTypeCliPros == LIST_PROSPECTS
	nType := 3
EndIf

//Atualiza o array de clientes ou prospects do contato no array geral
nPosGeral := aScan(aGeral, {|x| x[1] == cCodContato } )
If nType > 0 .AND. nPosGeral > 0
	aGeral[nPosGeral][nType] := AClone(aContas)
EndIf

Return



//--------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} FT330ChangeLine()
Atualiza ListBox de clientes e prospects com dados do aGeral do respectivo contato

@return aRet array com todos os dados agrupados
@author Vendas CRM
@since 04/06/2013
/*/
//--------------------------------------------------------------------------------------------------------------
Function FT330ChangeLine(aGeral, cCodContato, oLbxClientes, oLbxProspects )

nPosGeral := aScan(aGeral, {|x| x[1] == cCodContato } )

Ft330ListCliPros(oLbxClientes, aGeral[nPosGeral][2], aGeral, cCodContato, LIST_CLIENTES)
Ft330ListCliPros(oLbxProspects, aGeral[nPosGeral][3], aGeral, cCodContato, LIST_PROSPECTS)

Return


//--------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} FT330AssociaCont()
associa os contatos com as contas selecionadas

@param aGeral array geral (junção dos contatos + clientes e prospects para cada contato)

@return lRet .T. se o usuario confirmou a associacao
@author Vendas CRM
@since 04/06/2013
/*/
//--------------------------------------------------------------------------------------------------------------
Function FT330AssociaCont(aGeral)
/*
aGeral -> { codContato | {aClientes} | {aProspects} }
aContatos -> { CodContato | Nome | Email }
aClientes -> { Selecionado | CodCli | Loja | Nome | FilEnt }
*/
Local lRet := .F.
Local nCountGeral :=0 
Local nCountCli :=0
Local nCountPros := 0
     
     
//Exibe pergunta de confirmacao para o usuario
lRet := MsgNoYes(STR0017) //"Confirma a associação dos contatos com as entidades selecionadas?"

If lRet

	//----------------------------------------------------------------------------------------
	//Para a realizar a associacao dos contatos com as entidades (clientes ou prospects) 
	//existem o pontos de entrada FT330ASS que recebe um array contendo as associacoes definidas 
	//pelo usuario que devem ser processadas. 
	//O array contem a seguinte estrutura
	// { codContato | {aClientes} | {aProspects} }
	// Onde, aClientes e aProspects possuem a seguinte estrutura 
	// aClientes ou aProspects -> { Selecionado | Codigo da entidade | Loja | Nome | Filial } 
	// Selecionado = .T. ou .F. - define se o cliente/prospect foi selecionado para ser associado ao contato
	// Codigo da entidade = codigo do Cliente ou Prospect
	// Loja = Loja do Cliente ou Prospect
	// Filial = Filial do Cliente ou Prospect
	//----------------------------------------------------------------------------------------
	If ExistBlock("FT330ASS")
		 ExecBlock("FT330ASS",.F.,.F., {aGeral})
	Else	 
		For nCountGeral := 1 to Len(aGeral)
			FT330AuxAss(aGeral[nCountGeral], 'SA1')
			FT330AuxAss(aGeral[nCountGeral], 'SUS')
		Next nCountGeral
	EndIf
EndIf
 

Return lRet


//--------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} FT330AuxAss()
funcao auxiliar para realizar o processamento da associacao independente da entidade (cliente/prospect)
@param aContas array de dados do listbox
@param cEntida entidade (clientes ou prospects)

@author Vendas CRM
@since 04/06/2013
/*/
//--------------------------------------------------------------------------------------------------------------
Function FT330AuxAss(aContas, cEntida)
Local nCountCli := 0
Local nIndiceConta := 0

If cEntida == 'SA1'
	nIndiceConta := 2
ElseIf cEntida == 'SUS'
	nIndiceConta := 3
EndIf


For nCountCli := 1 to Len(aContas[nIndiceConta])
	If aContas[nIndiceConta][nCountCli][1] //verifica se está selecionado o cliente para associar com o contato
		FT330InsAssociacao(cEntida,aContas[nIndiceConta][nCountCli][2],aContas[nIndiceConta][nCountCli][3], aContas[1], aContas[nIndiceConta][nCountCli][5])
	EndIf
Next nCountCli

Return

//--------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} FT330InsAssociacao()
Insere o registro na AC8 pra gerar a associacao do contato com uma entidade (cliente/prospect)

@author Vendas CRM
@since 04/06/2013
/*/
//--------------------------------------------------------------------------------------------------------------
Function FT330InsAssociacao(cEntida,cCodEntidade,cLojaEnt, cCodContato, cFilEnt)

RecLock("AC8", .T.)
AC8->AC8_FILIAL 	:= xFilial("AC8")
AC8->AC8_FILENT 	:= cFilEnt
AC8->AC8_ENTIDA	:= cEntida
AC8->AC8_CODENT  	:= cCodEntidade + cLojaEnt 
AC8->AC8_CODCON	:= cCodContato
AC8->(MsUnlock())

Return

