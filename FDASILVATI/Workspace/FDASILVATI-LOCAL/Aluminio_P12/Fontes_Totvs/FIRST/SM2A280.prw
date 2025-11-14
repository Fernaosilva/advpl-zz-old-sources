#Include 'Protheus.ch' 
#Include 'SM2A280.ch'
#Include 'sdmenu.ch'
#Include "FWMVCDEF.CH"
#Include "ISAMQry.ch"
#include "sdic.ch"

//-------------------------------------------------------------------
/*/{Protheus.doc} SM2A280
Função para a chamada da rotina TES Inteligente 
@author Bruno Akyo Kubagawa
@since 25/07/2013
/*/
//-------------------------------------------------------------------
Function SM2A280()
Local aRotina    := MenuDef()
PRIVATE oBrowse

oBrowse := FWMBrowse():New()
oBrowse:SetAlias("SFM")
oBrowse:SetaRotina(aRotina)
oBrowse:SetDescription(STR0001) // "TES Inteligente"
oBrowse:SetUseCursor(.F.)
oBrowse:Activate()
					
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} MenuDef
Definição da Manutenção da TES Inteligente
@return Retorna o vetor da manutenção da Rotina
@author Bruno Akyo Kubagawa
@since 25/07/2013
/*/
//-------------------------------------------------------------------
Static Function MenuDef()
Local aRet       := {}

ADD OPTION aRet TITLE STR0002	ACTION 'VIEWDEF.SM2A280' OPERATION 2  ACCESS 0 //"Visualizar"
ADD OPTION aRet TITLE STR0003  	ACTION 'VIEWDEF.SM2A280' OPERATION 3  ACCESS 0 //"Incluir"
ADD OPTION aRet TITLE STR0004  	ACTION 'VIEWDEF.SM2A280' OPERATION 4  ACCESS 0 //"Alterar"
ADD OPTION aRet TITLE STR0005  	ACTION 'VIEWDEF.SM2A280' OPERATION 5  ACCESS 0 //"Excluir"

Return aRet

//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Definição do modelo MVC da TES Inteligente
@return Retorna o objeto modelo do MVC
@author Bruno Akyo Kubagawa
@since 25/07/2013
/*/
//-------------------------------------------------------------------
Static Function ModelDef()
Local oStruSFM  := FWFormStruct( 1, "SFM", /*bAvalCampo*/, /*lViewUsado*/ ) 
Local oModel

// Cria o objeto do Modelo de Dados
oModel := MPFormModel():New("SM2A280", /*{ |oMdl| M4M010Pre( oMdl ) }*/, { |oMdl| posvalid( oMdl ) }, /*{ |oMdl| M4M010Grv( oMdl ) }*/, /*{ |oMdl| M4M010Canc( oMdl ) } */)
// Campos do cabeçalho
oModel:AddFields( "SFMMASTER", /*cOwner*/, oStruSFM, /*bLinePre*/,  /*bPosValidacao*/, /*bCarga*/ )
// Adiciona a descricao do Modelo de Dados
oModel:SetDescription(STR0001) // "TES Inteligente"
// Adiciona a descricao do Componente do Modelo de Dados
oModel:GetModel( "SFMMASTER" ):SetDescription( STR0001 ) // "TES Inteligente"

Return oModel

//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
Definição da view MVC da TES Inteligente
@return Retorna o objeto view do MVC
@author Bruno Akyo Kubagawa
@since 25/07/2013
/*/
//-------------------------------------------------------------------
Static Function ViewDef()
Local oModel     := FWLoadModel( "SM2A280" )
Local oStruSFM   := FWFormStruct( 2, "SFM" )
Local oView  

// Cria o objeto de View
oView := FWFormView():New()
// Define qual o Modelo de dados será utilizado
oView:SetModel( oModel )
//Adiciona no nosso View um controle do tipo FormFields(antiga enchoice)
oView:AddField( "VIEW_CAPA", oStruSFM, "SFMMASTER" )
// Força o fechamento da tela ao salvar o model
// Objeto do folder IMPOSTO
oView:AddOtherObject("DICAS", 	{|oOwner| Dicas(oOwner)	})

oView:CreateHorizontalBox( "VIEW_CAPA", 50)
oView:CreateHorizontalBox( "DICAS", 50)
oView:SetOwnerView(	"VIEW_CAPA"	, "VIEW_CAPA" )
oView:SetOwnerView(	"DICAS", "DICAS" )

oView:SetCloseOnOk({|| .T.})

Return oView

//Cria sessão com dicas de uso na view
Static Function Dicas(oOwner)
Local cTexto := "TES inteligente consiste em definir a TES a ser escolhida para determinado tipo de operação, quando os critérios forem atendidos." + CRLF
cTexto += "Os campos pessoa, estado, produto e NCM são campos de critério de escolha. Para os que ficarem em branco, qualquer valor será aceito." + CRLF + CRLF
cTexto += "Exemplo: Se for incluido um registro onde nenhum campo de critério está preenchido, quando o tipo for digitado no lançamento do pedido ou nota,"
cTexto += " a TES especificada será selecionada independente de qualquer outro valor do item." + CRLF + CRLF
cTexto += "Quanto mais campos de critério forem informados, mais prioridade o registro terá para definir qual TES será usada para o tipo de operação." + CRLF + CRLF
cTexto += "A ordem de prioridade dos critérios são: Produto, NCM, Pessoa, Estado." + CRLF + CRLF
cTexto += "Isso significa que, se for definido para certo NCM a TES 501 e para um produto que possui esse NCM a TES 502, o Sistema escolherá a TES 502,"
cTexto += " pois o critério produto tem prioridade sobre o critério NCM."

@ 000, 010 SAY "DICAS DE PREENCHIMENTO" PIXEL OF oOwner
@ 010, 010 GET cTexto MEMO SIZE 270, 135 READONLY PIXEL OF oOwner

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} posvalid
Pós validação do Model
@param oModel - Objeto do modelo do MVC
@return lRet - Retorna verdadeiro se os dados do modelo estão corretos
@author Bruno Akyo Kubagawa
@since 25/07/2013
/*/
//-------------------------------------------------------------------
Static Function posvalid(oModel)
Local lRet       := .T.
Local oCab       := oModel:GetModel("SFMMASTER")
Local cTpOper    := oCab:GetValue("FM_TIPO")
Local cProd      := oCab:GetValue("FM_PRODUTO")
Local cPessoa    := oCab:GetValue("FM_PESSOA")
Local cEstado    := oCab:GetValue("FM_EST")
Local cNCM       := oCab:GetValue("FM_POSIPI")
Local aAreaAux   := SFM->(GetArea()) 
Local nOperation := oModel:GetOperation()

If nOperation == MODEL_OPERATION_INSERT
	If !Empty(cPessoa) .And. !Empty(cEstado)
		HELP(2,"invalidStateXPerson",STR0020, STR0056) // "A informação no campo 'Pessoa' está inválido." ### "Selecione o Pessoa com o mesmo estado informado."
		lRet := .F.
	EndIf

	If lRet .And. !Empty(cProd) .And. !Empty(cNCM)
		SmHELP(2,"InvalidProductXNCM", STR0055, STR0056) // "A informação no campo 'Pessoa' está inválido." ### "Selecione o Pessoa com o mesmo estado informado."
		lRet := .F.
	EndIf

	If lRet .And. Empty(oCab:GetValue("FM_TE")) .And. Empty(oCab:GetValue("FM_TS"))
		SmHELP(2,"InvalidInflowTypeXOutflowType", STR0057, STR0058)
		lRet := .F.
	EndIf

	If lRet .And. SFM->(DbSeek(xFilial("SFM")+cTpOper+cEstado+cProd+cPessoa+cNCM)) // FM_FILIAL+FM_TIPO+FM_EST+FM_PRODUTO+FM_PESSOA+FM_POSIPI
		HELP(2,"VALIDAÇÃO",	STR0048, STR0049) // "Já existe registro com essas informações" ## "Troque a chave principal deste registro"
		lRet := .F.
	EndIf
EndIf

RestArea(aAreaAux)

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} A280Aceler
Inclusão de varios registros para um determinado Estado e Operação (Tes Inteligente)
@author Bruno Akyo Kubagawa
@since 24/07/2013
/*/*/
//-------------------------------------------------------------------
Function A280Aceler()
Local aPerg      := {;
						{"M2A280","01",STR0007/*"Tp. Operação"			*/,STR0007,STR0007,"mv_ch1","C",2 ,0,0,"G","A280Vldpeg('OPERACAO')" ,"mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","XDJ"},;
						{"M2A280","02",STR0008/*"Estado"				*/,STR0008,STR0008,"mv_ch2","C",2 ,0,0,"G","A280Vldpeg('ESTADO')" ,"mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","SA8"},;
						{"M2A280","03",STR0009/*"Pessoa"				*/,STR0009,STR0009,"mv_ch3","C",6 ,0,0,"G","A280Vldpeg('PESSOA')" ,"mv_par03","","","","","","","","","","","","","","","","","","","","","","","","","SA1"},;
						{"M2A280","04",STR0011/*"Produto de"			*/,STR0011,STR0011,"mv_ch4","C",15,0,0,"G","" ,"mv_par04","","","","","","","","","","","","","","","","","","","","","","","","","SB1"},;
						{"M2A280","05",STR0012/*"Produto até"			*/,STR0012,STR0012,"mv_ch5","C",15,0,0,"G","" ,"mv_par05","","","","","","","","","","","","","","","","","","","","","","","","","SB1"},;
						{"M2A280","06",STR0013/*"NCM"  					*/,STR0013,STR0013,"mv_ch6","C",10,0,0,"G","" ,"mv_par06","","","","","","","","","","","","","","","","","","","","","","","","","SYD"},;
						{"M2A280","07",STR0014/*"TES Entrada"			*/,STR0014,STR0014,"mv_ch7","C",3 ,0,0,"G","A280Vldpeg('TESE')" ,"mv_par07","","","","","","","","","","","","","","","","","","","","","","","","","F4E"},;
						{"M2A280","08",STR0030/*"TES Saida" 			*/,STR0030,STR0030,"mv_ch8","C",3 ,0,0,"G","A280Vldpeg('TESS')" ,"mv_par08","","","","","","","","","","","","","","","","","","","","","","","","","F4S"};
					}
Local aProd      := {}
Local lOk        := .F.
Local lRet       := .F.
Local bCodeF12   := {||}

CreateSX1(aPerg)
lOk := Pergunte("M2A280",.T.)

If lOk .And. Empty(mv_par01)
	HELP(2,"PERGUNTE",STR0016,STR0015) //"O campo 'Tp. Operação' é preenchimento obrigatório." ### "Utilize a consulta padrão para facilitar o preenchimento."
	lOk := .F.
EndIf
		
If lOk .And. Empty(mv_par02)
	HELP(2,"PERGUNTE",STR0017,STR0015) //"O campo 'Estado' é preenchimento obrigatório." ### "Utilize a consulta padrão para facilitar o preenchimento."
	lOk := .F.
EndIf

If lOk .And. Empty(mv_par07) .And. Empty(mv_par08)
	HELP(2,"PERGUNTE",STR0029,STR0015) //"Defina se será TES Saida ou TES Entrada" ### "Utilize a consulta padrão para facilitar o preenchimento."
	lOk := .F.
EndIf

If lOk .And. !Empty(mv_par03) .And. !(AllTrim(Upper(mv_par02)) == AllTrim(Upper(Posicione("SA1",1,mv_par03,"A1_EST"))))
	HELP(2,"ESTADO X CLIENTE",STR0020,STR0021) // "A informação no campo 'Pessoa' está inválido." ### "Selecione o Pessoa com o mesmo estado informado."
	lOk := .F.
EndIf

lRet := lOk 
If lOk
	aProd := ChkProd()
	If ConfProd(aProd)
		Processa({|| Grava(aProd),STR0027,STR0028}) //"Aguarde..."###"Gravando..."
	EndIf
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} A280Vldpeg
Validação dos campos do pergunte
@param cPerg - Campo do Pergunte a ser validado
@return lRet - Retorna verdadeiro se o dado do campo do Pergunte está correto
@author Bruno Akyo Kubagawa
@since 24/07/2013
/*/*/
//-------------------------------------------------------------------
Function A280Vldpeg(cPerg)
Local lRet       := .T.
Local cTpOper    := mv_par01
Local cEstado    := mv_par02
Local cPessoa    := mv_par03
Local cProdI     := mv_par04
Local cProdF     := mv_par05
Local cNCM       := mv_par06
Local cTESE      := mv_par07
Local cTESS      := mv_par08
Default cPerg      := "" 

Do Case

	Case AllTrim(Upper(cPerg)) == "OPERACAO"
		If Empty(cTpOper)
			HELP(2,"PERGUNTE",STR0016,STR0015) //"O campo 'Tp. Operação' é preenchimento obrigatório." ### "Utilize a consulta padrão para facilitar o preenchimento."
			lRet := .F.
		EndIf

		DbSelectArea("SX5")
		SX5->(DbSetOrder(1))
		If lRet .And. !SX5->(dbSeek(xFilial("SX5")+"DJ"+cTpOper))
			HELP(2,"PERGUNTE",STR0019,STR0015) // "Tipo de Operação está inválida." ### "Utilize a consulta padrão para facilitar o preenchimento."
			lRet := .F.		
		EndIf

	Case AllTrim(Upper(cPerg)) == "ESTADO"
		If Empty(cEstado)
			HELP(2,"PERGUNTE",STR0017,STR0015) //"O campo 'Estado' é preenchimento obrigatório." ### "Utilize a consulta padrão para facilitar o preenchimento."
			lRet := .F.
		EndIf
		
		DbSelectArea("SA8")
		SA8->(DbSetOrder(1))
		If lRet .And. !SA8->(dbSeek(xFilial("SA8")+cEstado))
			HELP(2,"PERGUNTE",STR0018,STR0015) // "O estado informado não está cadastrado." ### "Utilize a consulta padrão para facilitar o preenchimento."
			lRet := .F.		
		EndIf

		If lRet .And.  !Empty(cPessoa) .And. !(AllTrim(Upper(Posicione("SA1",1,cPessoa,"A1_EST"))) == AllTrim(Upper(cEstado)))
			HELP(2,"ESTADO X CLIENTE",STR0022,STR0023) // "O Estado é diferente do cadastro Pessoa"  ### "O campo 'Estado' tem que coincidir com o estado da Pessoa."		
			lRet := .F.
		EndIf

	Case AllTrim(Upper(cPerg)) == "PESSOA"

		If !Empty(cPessoa) .And. !Empty(cEstado) .And. !(AllTrim(Upper(Posicione("SA1",1,cPessoa,"A1_EST"))) == AllTrim(Upper(cEstado)))
			HELP(2,"PERGUNTE",STR0020,STR0021) // "A informação no campo 'Pessoa' está inválido." ### "Selecione o Pessoa com o mesmo estado informado."
			lRet := .F.			
		EndIf

	Case AllTrim(Upper(cPerg)) == "TESE"
		
		If !Empty(cTESE)
			DbSelectArea("SF4")
			SF4->(DbSetOrder(1))
			If !SF4->(dbSeek(xFilial("SF4")+cTESE))
				HELP(2,"PERGUNTE",STR0026,STR0015) // "A TES não está cadastrada." ### "Utilize a consulta padrão para facilitar o preenchimento."
				lRet := .F.		
			EndIf
			
			If lRet .And. Val(cTESE) > 500
				HELP(2,"PERGUNTE",STR0031,STR0032) // "Tipo de Entrada invalido. O codigo do TES de Entrada deve ser menor ou igual a 500." ### "Selecione outro codigo."
				lRet := .F.
			EndIf
		EndIf
		
	Case AllTrim(Upper(cPerg)) == "TESS"
		
		If !Empty(cTESS)
			DbSelectArea("SF4")
			SF4->(DbSetOrder(1))
			If !SF4->(dbSeek(xFilial("SF4")+cTESS))
				HELP(2,"PERGUNTE",STR0026,STR0015) // "A TES não está cadastrada." ### "Utilize a consulta padrão para facilitar o preenchimento."
				lRet := .F.		
			EndIf

			If lRet .And. Val(cTESS) <= 500
				HELP(2,"PERGUNTE",STR0033,STR0032) // "Tipo de Saida invalido. O codigo do TES de Saida deve ser maior ou igual a 501." ### "Selecione outro codigo."
				lRet := .F.
			EndIf
		EndIf
		
	
EndCase

Return lRet

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} ChkProd
Checar os registros que ja tem vinculo com o Tipo de operação e Estado que foi informado (TES Inteligente)
@return aRet - Retorna os registros filtrado pela rotina Acelerador para serem incluidos
@author Bruno Akyo Kubagawa
@since 24/07/2013
/*/*/
//--------------------------------------------------------------------------------------
Static Function ChkProd()
Local aRet       := {}
Local i          := 0
Local cProd      := ""
Local cNCM       := ""
Local cTpOper    := mv_par01
Local cEstado    := mv_par02
Local cPessoa    := mv_par03
Local cTESE      := mv_par07
Local cTESS      := mv_par08
Local aItens     := GetProd()

DbSelectArea("SFM")
SFM->(DbSetOrder(1)) // FM_FILIAL+FM_TIPO+FM_EST+FM_PRODUTO+FM_PESSOA
For i := 1 To Len(aItens)
	cProd := aItens[i][1] //SB1->B1_CODPROD
	cNCM := aItens[i][2] //SB1->B1_NCM -> Vem igual do filtro ou o que estiver gravado no produto
	cTESE := mv_par07
	cTESS := mv_par08
	
	If SFM->(DbSeek(xFilial("SFM")+cTpOper+cEstado+cProd+cPessoa))
		// Caso esteja preenchido no cadastro, considera do cadastro senao o que estiver no parametro
		If !Empty(SFM->FM_TS)
			cTESS := SFM->FM_TS
		EndIf
		// Caso esteja preenchido no cadastro, considera do cadastro senao o que estiver no parametro
		If !Empty(SFM->FM_TE)
			cTESE := SFM->FM_TE
		EndIf
		
		// Caso esteja preenchido no cadastro, considera do cadastro senao o que estiver no cadastro do produto
		If !Empty(SFM->FM_POSIPI)
			cNCM := SFM->FM_POSIPI
		EndIf
	EndIf
	
	aAdd(aRet,{{"FM_TIPO",cTpOper},;
			 	{"FM_EST",cEstado},;
			 	{"FM_PRODUTO",cProd},;
			 	{"FM_POSIPI",cNCM},;
			 	{"FM_TE",cTESE},;
			 	{"FM_TS",cTESS},;
			 	{"FM_PESSOA",cPessoa}})
	
Next

Return aRet

//-------------------------------------------------------------------
/*/{Protheus.doc} GetProd
Retorna todos os registros filtrados pelo pergunte
@return aRet - Retorna os registros de acordo com intervalo definido pela rotina Acelerador
@author Bruno Akyo Kubagawa
@since 24/07/2013
/*/*/
//-------------------------------------------------------------------
Static Function GetProd()
Local nCount     := 0
Local cWhere     := "B1_FILIAL == ?xFilial('SB1')?"
Local aRet

If !Empty(mv_par04)
	cWhere += " .And. B1_CODPROD >= ?mv_par04?"
EndIf

If !Empty(mv_par05)
	cWhere += " .And. B1_CODPROD <= ?mv_par05?"
EndIf

If !Empty(mv_par06)
	cWhere += " .And. B1_NCM == ?mv_par06?"
EndIf

aRet := XSELECT #(B1_CODPROD), #(B1_NCM), #(Recno()) ;
			FROM (TAB SB1 WHERE &cWhere) ;
			COUNT TO nCount

If nCount == 0
	aRet := {}
EndIf

Return aRet

//-------------------------------------------------------------------
/*/{Protheus.doc} ConfProd
Tela de confirmação dos dados
@return lRet - Retorna se foram selecionados um ou mais registros para TES Inteligente
@author Bruno Akyo Kubagawa
@since 24/07/2013
/*/*/
//-------------------------------------------------------------------
Static Function ConfProd(aItens)
Local lRet       := .T.
Local i          := 0
Local j          := 0
Local cTpOper    := mv_par01
Local cEstado    := mv_par02
Local cPessoa    := mv_par03
Local cProdI     := mv_par04
Local cProdF     := mv_par05
Local cNCM       := mv_par06
Local cTESE      := mv_par07
Local cTESS      := mv_par08
Local aProd      := aClone(aItens)
Private oOk := LoadBitMap(GetResources(), "LBTIK")
Private oNo := LoadBitMap(GetResources(), "LBNO")
Private oListBox

If Len(aProd) == 0
	Help(2,"SEM PRODUTOS",STR0034,STR0035) // "Não foi encontrado nenhum produto." ### "Informar o intervalo de produtos corretamente"
	Return .F.
EndIf

aProd := TrataProd(aProd)

//Tela Principal
DEFINE FONT oBold NAME "Arial" SIZE 0, -12 BOLD
DEFINE FONT oFont NAME "Arial" SIZE 0, -12
DEFINE MSDIALOG oDlg FROM 0,0 TO 440,800 PIXEL TITLE STR0001 // "TES Inteligente"

@ 00,005 TO 38,396 LABEL STR0036 OF oDlg PIXEL //'Dados Gerais'
@ 06,010 SAY STR0037 of oDlg SIZE 150,30 PIXEL FONT oBold // "Tipo Operação"
@ 06,055 SAY cTpOper of oDlg SIZE 300,30 PIXEL FONT oFont
@ 06,070 SAY " - " + Posicione("SX5",1,"DJ"+cTpOper,"X5_DESCRI") of oDlg SIZE 300,30 PIXEL FONT oFont

@ 16,010 SAY STR0038 of oDlg SIZE 150,30 PIXEL FONT oBold // "Estado"
@ 16,055 SAY cEstado of oDlg SIZE 300,30 PIXEL FONT oFont
@ 16,070 SAY " - " + Posicione("SA8",1,cEstado,"A8_DESCRI") of oDlg SIZE 300,30 PIXEL FONT oFont

@ 26,010 SAY STR0039 of oDlg SIZE 150,30 PIXEL FONT oBold // "Pessoa"
@ 26,055 SAY cPessoa of oDlg SIZE 300,30 PIXEL FONT oFont
If !Empty(cPessoa)
	@ 26,057 + Len(cPessoa) SAY " - " + Posicione("SA1",1,cPessoa,"A1_NOME") of oDlg SIZE 300,30 PIXEL FONT oFont
EndIf

@ 40,005 TO 200,396 LABEL STR0040 OF oDlg PIXEL  // "Produtos"

oListBox := TWBrowse():New(050,010,380,145,,{"",STR0041,STR0014,STR0030,STR0013},{5,40,40,40},oDlg,,,,,,,,,,,,.F.,,.T.,,.F.,,,)  // "Produto","TES Entrada","TES Saída","NCM"

If Len(aProd) > 0
	oListBox:SetArray(aProd)
	oListBox:bLine := { || {If(aProd[oListBox:nAt,1],oOk,oNo),aProd[oListBox:nAT][2],aProd[oListBox:nAT][3],aProd[oListBox:nAT][4],aProd[oListBox:nAT][5]}}
	oListBox:bLDblClick := { || {aProd[oListBox:nAt,1] := !aProd[oListBox:nAt,1],oListBox:Refresh()}}
	oListBox:bHeaderClick := { || { RefrMark(@aProd),oListBox:Refresh() }}
	oListBox:bChange := { || { oDlg:Refresh()}}  
	oListBox:lAutoEdit := .T. 
	oListBox:Refresh()
EndIf

DEFINE SBUTTON FROM 205,335 TYPE 2 ACTION ( lRet := .F. ,oDlg:End()) ENABLE OF oDlg
DEFINE SBUTTON FROM 205,365 TYPE 1 ACTION ( lRet := .T. ,oDlg:End()) ENABLE OF oDlg

ACTIVATE MSDIALOG oDlg CENTER

If lRet
	For i := 1 To Len(aProd)
		If !aProd[i][1]
			For j := 1 To Len(aItens)
				nPos := aScan(aItens[j],{|X| AllTrim(Upper(X[1])) == "FM_PRODUTO" }) 
				If AllTrim(Upper(aItens[j][nPos][2])) == AllTrim(Upper(aProd[i][2]))
					aDel(aItens,j)
					aSize(aItens,Len(aItens)-1)
					Exit
				EndIf
			Next
		EndIf
	Next

	If Len(aItens) == 0
		lRet := .F.
	EndIf
	
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} RefrMark
Marcar e desmarcar todos os itens na ListBox 
@return aItens - Vetor com os registros a ser marcados ou desmarcados
@author Bruno Akyo Kubagawa
@since 24/07/2013
/*/*/
//-------------------------------------------------------------------
Static Function RefrMark(aItens)
Local nxI
For nxI := 1 To Len(aItens)
	aItens[nxI,1] := !aItens[nxI,1]
Next
Return 

//-------------------------------------------------------------------
/*/{Protheus.doc} TrataProd
Trata o vetor dos itens para apresentar na ListBox 
@param aItens - Vetor com os registros para tratar as posicoes corretas do objeto ListBox
@return aRet - Retorna o vetor com os itens da ListBox
@author Bruno Akyo Kubagawa
@since 24/07/2013
/*/*/
//-------------------------------------------------------------------
Static Function TrataProd(aItens)
Local i          := 0
Local aRet       := {}

For i := 1 To Len(aItens)
	AADD(aRet,{	.T.,;
				aItens[i][aScan(aItens[i],{ |X| AllTrim(Upper(X[1])) == "FM_PRODUTO"})][2],;
				aItens[i][aScan(aItens[i],{ |X| AllTrim(Upper(X[1])) == "FM_TE"})][2],;
				aItens[i][aScan(aItens[i],{ |X| AllTrim(Upper(X[1])) == "FM_TS"})][2],;
				aItens[i][aScan(aItens[i],{ |X| AllTrim(Upper(X[1])) == "FM_POSIPI"})][2]})
Next

Return aRet

//-------------------------------------------------------------------
/*/{Protheus.doc} Grava
Processa os registros selecionados. 
@param aItens - Vetor com os registros para serem gravados a partir da confirmação da função ConfProd
@return Retorna verdadeiro se ocorreu a gravação com sucesso e false para inconsistencia nos dados do registro
@author Bruno Akyo Kubagawa
@since 24/07/2013
/*/*/
//-------------------------------------------------------------------
Static Function Grava(aItens)
Local i          := 0
Local lRet       := .T.
Local oLog

oLog := Logger():New()
// STR0053 - "Dados Gerais"
oLog:Put(STR0053,STR0044 + AllTrim(mv_par01)) // " - Tipo Operação: "
oLog:Put(STR0053,STR0045 + AllTrim(mv_par02)) // " - Estado: "  
oLog:Put(STR0053,STR0047 + AllTrim(mv_par03)) // " - Pessoa: " 
oLog:Put(STR0053," - " + STR0014 + ": " + AllTrim(mv_par07)) // "TES Entrada"
oLog:Put(STR0053," - " + STR0030 + ": " + AllTrim(mv_par08)) // "TES Saída"
ProcRegua(Len(aItens)) 
For i := 1 To Len(aItens)
	IncProc(i)
	GravaItens(aItens[i],oLog)
Next

oLog:Show()
oLog:Finalize()

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} GravaItens
Gravação dos registros
@param aItem - Vetor com dados de um unico registro a ser gravado
		oLog - Objeto para armazena as ocorrencias dos registros gravados
@return Retorna verdadeiro se ocorreu a gravação com sucesso e false para inconsistencia nos dados do vetor
@author Bruno Akyo Kubagawa
@since 24/07/2013
/*/*/
//-------------------------------------------------------------------
Static Function GravaItens(aItem,oLog)
Local lRet       := .T.
Local aStrSFM    := {}
Local nOpc       := 0
Local i          := 0
Local nPosTipo   := 0
Local nPosEst    := 0
Local nPosProd   := 0
Local nPosPes    := 0
Local nPos       := 0
Local cEst       := ""
Local cPessoa    := ""
Local cProd      := ""
Local cTipo      := ""
Local oMdl, oAuxSFM, oStrSFM

dbSelectArea("SFM")
SFM->(DbSetOrder(1)) // FM_FILIAL+FM_TIPO+FM_EST+FM_PRODUTO+FM_PESSOA
If (nPosTipo := aScan(aItem,{ |X| AllTrim( Upper(X[1])) == "FM_TIPO"})) > 0
	cTipo := aItem[nPosTipo][2]
EndIf
If (nPosEst := aScan(aItem,{ |X| AllTrim( Upper(X[1])) == "FM_EST"})) > 0
	cEst := aItem[nPosEst][2]
EndIf
If (nPosProd := aScan(aItem,{ |X| AllTrim( Upper(X[1])) == "FM_PRODUTO"})) > 0
	cProd := aItem[nPosProd][2]
EndIf
If (nPosPes := aScan(aItem,{ |X| AllTrim( Upper(X[1])) == "FM_PESSOA"})) > 0
	cPessoa := aItem[nPosPes][2]
EndIf

nOpc := 3
If SFM->(DbSeek(xFilial("SFM")+cTipo+cEst+cProd+cPessoa))
	nOpc := 4
EndIf

oMdl := FWLoadModel( 'SM2A280' )
oMdl:SetOperation( nOpc )
oMdl:Activate()
oAuxSFM := oMdl:GetModel( 'SFMMASTER' )
oStrSFM := oAuxSFM:GetStruct()
aStrSFM := oStrSFM:GetFields()

If nOpc == 3 
	For i := 1 To Len( aItem )
		If ( nPos := aScan( aStrSFM, { |x| AllTrim( x[3] ) ==  AllTrim( aItem[i][1] ) } ) ) > 0
			If !(oMdl:SetValue('SFMMASTER', aItem[i][1], aItem[i][2]))
				lRet    := .F.
				Exit
			EndIf
		EndIf
	Next
Else

	If (nPosTipo := aScan(aItem,{ |X| AllTrim( Upper(X[1])) == "FM_TIPO"})) > 0
		aDel(aItem,nPosTipo)
		aSize(aItem,Len(aItem)-1)
	EndIf

	If (nPosEst := aScan(aItem,{ |X| AllTrim( Upper(X[1])) == "FM_EST"})) > 0
		aDel(aItem,nPosEst)
		aSize(aItem,Len(aItem)-1)
	EndIf

	If (nPosProd := aScan(aItem,{ |X| AllTrim( Upper(X[1])) == "FM_PRODUTO"})) > 0
		aDel(aItem,nPosProd)
		aSize(aItem,Len(aItem)-1)
	EndIf

	If (nPosPes := aScan(aItem,{ |X| AllTrim( Upper(X[1])) == "FM_PESSOA"})) > 0
		aDel(aItem,nPosPes)
		aSize(aItem,Len(aItem)-1)
	EndIf
	
	For i := 1 To Len(aItem)
		oMdl:LoadValue('SFMMASTER', aItem[i][1], aItem[i][2])
	Next
EndIf


If lRet
	// Faz-se a validação dos dados, note que diferentemente das tradicionais "rotinas automáticas"
	// neste momento os dados não são gravados, são somente validados.
	If ( lRet := oMdl:VldData() )
		// Se o dados foram validados faz-se a gravação efetiva dos dados (commit)
		lRet := oMdl:CommitData()
	EndIf
EndIf

If !lRet
	// Se os dados não foram validados obtemos a descrição do erro para gerar LOG ou mensagem de aviso
	aErro   := oMdl:GetErrorMessage()
	AutoGrLog( "Id do formulário de origem:" + ' [' + AllTrim( aErro[1]  ) + ']' )
	AutoGrLog( "Id do campo de origem:     " + ' [' + AllTrim( aErro[2]  ) + ']' )
	AutoGrLog( "Id do formulário de erro:  " + ' [' + AllTrim( aErro[3]  ) + ']' )
	AutoGrLog( "Id do campo de erro:       " + ' [' + AllTrim( aErro[4]  ) + ']' )
	AutoGrLog( "Id do erro:                " + ' [' + AllTrim( aErro[5]  ) + ']' )
	AutoGrLog( "Mensagem do erro:          " + ' [' + AllTrim( aErro[6]  ) + ']' )
	AutoGrLog( "Mensagem da solução:       " + ' [' + AllTrim( aErro[7]  ) + ']' )
	AutoGrLog( "Valor atribuido:           " + ' [' + AllTrim( aErro[8]  ) + ']' )
	AutoGrLog( "Valor anterior:            " + ' [' + AllTrim( aErro[9]  ) + ']' )
	//MostraErro()
	//STR0051 "Registros rejeitados"
	oLog:Put(STR0051, STR0046 + AllTrim(cProd) + CRLF +; //" - Produto: "
						STR0042 + AllTrim(aErro[6]) + CRLF + STR0043 +  AllTrim(aErro[7])) // " - Erro: " ###  " - Solução: "
Else
	If nOpc == 3
		//STR0050 "Registros gravados com sucesso"
		oLog:Put(STR0050,STR0046 + AllTrim(cProd))
	Else
		//STR0052 "Registros já existentes"
		oLog:Put(STR0052,STR0046 + AllTrim(cProd))	
	EndIf
EndIf

// Desativamos o Model
oMdl:DeActivate()

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} A280VldCp
Validação dos campos 
@return Retorna verdadeiro se está certo o conteudo do campo e false para inconsistencia 
@author Bruno Akyo Kubagawa
@since 24/07/2013
/*/*/
//-------------------------------------------------------------------
Function A280VldCp()
Local lRet       := .T.
Local cReadVar   := ReadVar()
Local oModel     := FWModelActive()
Local cPessoa    := oModel:GetValue("SFMMASTER", "FM_PESSOA")
Local cEstado    := oModel:GetValue("SFMMASTER", "FM_EST")

Return lRet 