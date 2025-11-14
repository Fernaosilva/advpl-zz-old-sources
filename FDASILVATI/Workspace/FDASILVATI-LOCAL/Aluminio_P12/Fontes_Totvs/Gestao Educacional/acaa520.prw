#include "acaa520.ch"
#INCLUDE "PROTHEUS.CH"

Static lParcialP      := GetNewPar("MV_BAXPAR",.T.) //Verifica se a regra da Baixa Parcial deve ser levada em consideração

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ACAA520   ºAutor  ³Edney S. Souza      º Data ³  26/02/2002 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Posicao Financeira Academica                               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SIGAGAC                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function ACAA520()

Private cCadastro	:=	OemToAnsi(STR0005)		// "Posição Financeira Acadêmica"

Private aRotina		:= MenuDef()	// Implementa Menu Funcional
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros 							³
//³ MV_PAR01		  // Emissao De           		            ³
//³ MV_PAR02		  // Emissao Ate                          ³
//³ MV_PAR03		  // Vencimento De                        ³
//³ MV_PAR04		  // Vencimento Ate                       ³
//³ MV_PAR05		  // Considera Provisorios                ³
//³ MV_PAR06		  // Do Prefixo                           ³
//³ MV_PAR07		  // At‚ Prefixo                          ³
//³ MV_PAR08        // Considera Faturados                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Realiza a Validacao da chave de acesso ao modulo do GE na versao 11³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ACAA999()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Seleciona o Cadastro de Clientes.            			   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea( "JA2" )
dbSetOrder( 1 )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Endereca a funcao de BROWSE                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SetKey(VK_F12, { || pergunte("FIC010",.T.) } )
ACmBrowse( 6, 1,22,75,"JA2")
SetKey(VK_F12,Nil)

dbSelectArea("JA2")
dbClearFilter()
dbSetOrder(1)

Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AC520BRW  ºAutor  ³Edney S. Souza      º Data ³  02/26/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Faz uma casca entre o Browse do Academico e as funcoes FIN.º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ ACAA520                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

//Private aRotina		:= {{ OemToAnsi(STR0001), "AxPesqui" , 0 , 1},; //"Pesquisar"
//{ OemToAnsi(STR0002), "AxVisual" , 0 , 2},;  //"Visualizar"
//{ OemToAnsi(STR0003), "FC010CON" , 0 , 2},;  //"Consultar"
//{ OemToAnsi(STR0004), "FC010IMP" , 0 , 4}}   //"Impressao"

Function AC520BRW(cAlias,nRecno,nOpcx)
Local aArea    := GetArea()
Local _JA2_ClienteLoja := Space(8)
Local nOldOrder := JA2->(IndexOrd())
Local lNeg := .F.
Local lCR := .F.
Local aSavRot := {}        
Local nX := 0

If cAlias == "SE1" // Chamada da negociacao ou do contas a receber
	If nOpcx == 4
		lNeg := .T. // Chamada da negociacao
	EndIf
	if nOpcx == 7
		lCR := .T. // Chamada do Contas a Receber
	EndIf
	nOpcx := 3
	_JA2_ClienteLoja := SE1->E1_CLIENTE+SE1->E1_LOJA
	JA2->(dbSetOrder(5))
	JA2->(dbSeek(xFilial("JA2")+_JA2_ClienteLoja))
	JA2->(dbSetOrder(nOldOrder))
EndIf

_JA2_ClienteLoja := JA2->JA2_ClIENT+JA2->JA2_LOJA
DbSelectArea("SA1")
DbSetOrder(1)
DbSeek(xFilial("SA1")+_JA2_ClienteLoja)  //POSICIONA NO SA1, FAZENDO A LIGACAO COM O JA2

Do Case
	Case nOpcx == 1
		If ExistBlock( "AC520PES" )
			ExecBlock( "AC520PES" )
		Else
			dbselectarea("JA2")
			AxPesqui("JA2",Recno(),1)
			dbselectarea("SA1")
		EndIf
	Case nOpcx == 2
		dbSelectArea("JA2")
		AxVisual(Alias(),Recno(),2)
	Case nOpcx == 3
		aSavRot := aClone(aRotina)
		aRotina := {}
		For nX:=1 To Len(aSavRot)
			AAdd(aRotina,{"","",0,2})
		Next
		FC010CON(Alias(),Recno(),2)
		aRotina := aClone(aSavRot)		
	Case nOpcx == 4
		dbSelectArea("SA1")
		FC010IMP(Alias(),Recno(),2)
	Case nOpcx == 5
		ExecBlock( "AC520BAI" )
EndCase
If ! nOpcx == 1
	RestArea(aArea)
EndIF
If lNeg
	pergunte("AFI460",.F.)
EndIf
If lCR
	pergunte("FIN040",.F.)
EndIf
Return NIL


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³AC520PosFn³ Autor ³ Eduardo de Souza      ³ Data ³23/Jan/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Rotina de inclusao de Ocorrências                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ACA520Inc2(ExpC1, ExpC2, ExpC3, ExpC4, ExpC5)              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Numero RA                                          ³±±
±±³          ³ ExpC2 = Codigo do Curso Vigente                            ³±±
±±³          ³ ExpC3 = Periodo Letivo                                     ³±±
±±³          ³ ExpC4 = Habilitacao                                        ³±±
±±³          ³ ExpC5 = Turma                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ACA520                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function AC520PosFn(cNumRa, cCodCur, cPerletivo, cHabilitacao, cTurmas )

Local aArea	  := GetArea()
Local nPosValLiq	:= 0			//Coluna Valor Liquido
Local nPosValor		:= 0			//Coluna Valor Titulo
Local nCont			:= 0			//Contador para laco
Local aTotais		:= {}			//Array que armazenara os totais de valores e pagamentos
Local cCpoVar := "JBE_NUMRA|JBE_CODCUR|JBE_PERLET|JBE_HABILI|JBE_TURMA"	// Campos para criacao de variaveis de memoria
Local aExibe  := {"JBE_CODCUR","JBE_DCURSO","JBE_PERLET","JBE_TURMA","JBE_HABILI","JBE_DHABIL"}  // Campos exibidos na Enchoice()
Local aAltera := {}				// Campo editavel da Enchoice()
Local nOpca   := 0  								// Recebe o valor de saida da DIALOG - Quando "1"
Local nOpc	  := 3
Local cAlias  := "JBE"
Local nReg    := 0
Local cArqTrb := CriaTrab(,.F.)
Local cQuery  := ""
Local aRecJBE := {}
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Inclusão de botões na Enchoice customizados pelo Cliente.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aButtons      := {}
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Definicao de variaveis Privates   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private nUsado := 0
Private nCnt   := 0
Private aTela[0][0]
Private aGets[0]
Private oGetd
Private aDocItens := {}  
Private aPosEnch  := {}

Private aSize	   := MsAdvSize(,.F.,430)
Private aObjects  := {}
Private aPosObj   := {}
Private aSizeAut  := MsAdvSize() // devolve o tamanho da tela atualmente no micro do usuario
Private nTotAbert := 0
Private nTotBaixa := 0
Private nQtdPag   := 0
Private nQtdPar   := 0

AAdd( aObjects, { 315,  70, .T., .t. } )
AAdd( aObjects, { 100, 100, .t., .t. } )

aInfo   := { aSizeAut[ 1 ], aSizeAut[ 2 ], aSizeAut[ 3 ], aSizeAut[ 4 ], 3, 3 }
aPosObj := MsObjSize( aInfo, aObjects )

Private cCadastro := STR0008

Private oDlg

Private	aRotina := { { , , 0, 1 },;	// Pesquisar
				 { , , 0, 2 },;			// Visualizar
				 { , , 0, 3, 81 },;	// Incluir
				 { , , 0, 4, 82 },;	// Alterar
				 { , , 0, 5, 3 } }		// Excluir 
				 
Private aHeader := {}
Private aCols 	:= {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Chama funcao AjustaSX³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AjustaSX()

aAdd(aTotais, { 0,;		//Total em aberto
				0,; 	//Quantidade em aberto
				0,;		//Total pago
				0})		//Quantidade pago

if Empty(cNumRa)
	MsgAlert(STR0019) //"Campo RA de preenchimento Obrigatório !"
	Return
endif

CursorWait()   

INCLUI := .T.         //Deixa em ponto de 7
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Retorna o ponteiro dos arquivos.                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
// Seleciona disciplinas existentes na JC7 para posterior inclusção na tabela JHU
cQuery := "Select JBE_CODCUR, JBE_NUMRA,Max( R_E_C_N_O_ ) REC "
cQuery += "  from "+RetSQLName("JBE")
cQuery += " where JBE_FILIAL  = '"+xFilial("JBE")+"' and D_E_L_E_T_ = ' ' "
cQuery += "   and JBE_NUMRA   = '"+cNumRa+"' "
cQuery += "   and JBE_CODCUR  = '"+cCodCur+"' "
cQuery += "   and JBE_PERLET  = '"+cPerletivo+"' "
cQuery += "   and JBE_HABILI  = '"+cHabilitacao+"' "
cQuery += "   and JBE_TURMA   = '"+cTurmas+"' "
cQuery += "   and JBE_ATIVO   = '1' "
cQuery += "   and JBE_SITUAC  = '2' "
cQuery += "   group by JBE_CODCUR,JBE_NUMRA "

cQuery := ChangeQuery(cQuery)
dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), cArqTrb, .F., .F. )

while (cArqTrb)->( !eof() )
	if !Empty( (cArqTrb)->JBE_CODCUR )
		aAdd( aRecJBE, { (cArqTrb)->REC, (cArqTrb)->JBE_CODCUR, (cArqTrb)->JBE_NUMRA } )
	endif
	(cArqTrb)->( dbSkip() )
end
(cArqTrb)->( dbCloseArea() )
dbSelectArea("JBE")
//Ordena o Array conforme valores passados
aRecJBE := aSort( aRecJBE,,, {|x,y| x[2]+x[3] > y[2]+y[3]} )

if Len(aRecJBE) > 0
	nReg    := aRecJBE[1,1]
endif

DbSelectArea("JBE")
JBE->( dbGoTo( nReg ) )        
//******************************************************************************************************************
// Ponto de Entrada para considerar os Botoes de Usuario                
//******************************************************************************************************************
if ExistBlock("Ac520But")
	aButtons := ExecBlock( "Ac520But",.F.,.F.)
endif
//Variáveis de Memória
AcaMemory(cAlias,cCpoVar)

DbSelectArea("SE1")
DEFINE MSDIALOG oDlg TITLE OemtoAnsi(cCadastro) From 0,0 to ACCalcTam(406),ACCalcTam(786) of oMainWnd PIXEL 
ACMontEnch(oDlg)
/**********************************************************************************/
//Armazena na memoria as variaveis a serem utilizadas na gravacao dos dados.
ACA520GetD(cNumRa, cCodCur, cPerletivo, cHabilitacao, cTurmas)

M->JBE_NUMRA  := cNumra
M->JBE_CODCUR := cCodCur
M->JBE_DCURSO := Posicione("JAH",1,xFilial("JAH")+cCodCur,"JAH_DESC")
M->JBE_PERLET := cPerletivo
M->JBE_HABILI := cHabilitacao
M->JBE_DHABIL := Posicione("JDK",1,xFilial("JDK")+cHabilitacao,"JDK_DESC")
M->JBE_TURMA  := cTurmas

/****************************************************************************************
Verifica os totais de pagamentos*/
nPosValLiq	:= aScan(aHeader, {|x| Upper(Alltrim(x[2])) == "E1_VALLIQ"} )			//Coluna Valor Liquido
nPosValor	:= aScan(aHeader, {|x| Upper(Alltrim(x[2])) == "E1_VALOR" })			//Coluna Valor Titulo

/*******************************************************************************
* Total aberto*/
@ C(190),C(003) Say STR0009 Size ACCalcTam(040), ACCalcTam(008) COLOR CLR_BLACK PIXEL OF oDlg
@ C(190),C(045) MsGet oAberto Var Transform(nTotAbert, "@E 999,999.99") Size ACCalcTam(025),ACCalcTam(008) COLOR CLR_BLACK PIXEL OF oDlg  WHEN .F.
/******************************************************************************
* Quantidade aberto*/
@ C(190),C(080) Say STR0010 Size ACCalcTam(040), ACCalcTam(008) COLOR CLR_BLACK PIXEL OF oDlg
@ C(190),C(125) MsGet oAbertoQtd Var nQtdPar Size ACCalcTam(025),ACCalcTam(008) COLOR CLR_BLACK PIXEL OF oDlg  WHEN .F.

/*******************************************************************************
* Total pago*/
@ C(190),C(160) Say STR0011 Size ACCalcTam(040), ACCalcTam(008) COLOR CLR_BLACK PIXEL OF oDlg
@ C(190),C(205) MsGet oPago Var  Transform(nTotBaixa, "@E 999,999.99") Size  ACCalcTam(025),ACCalcTam(008) COLOR CLR_BLACK PIXEL OF oDlg  WHEN .F.
/******************************************************************************
* Quantidade pago*/
@ C(190),C(240) Say STR0012 Size ACCalcTam(040), ACCalcTam(008) COLOR CLR_BLACK PIXEL OF oDlg
@ C(190),C(285) MsGet oPagoQtd Var nQtdPag Size ACCalcTam(025),ACCalcTam(008) COLOR CLR_BLACK PIXEL OF oDlg  WHEN .F.
M->JBU_NUMRA := cNumra

@ C(190),C(320) BUTTON STR0013 SIZE ACCalcTam(030), ACCalcTam(010) FONT oDlg:oFont ACTION Legenda() OF oDlg PIXEL

CursorArrow()
ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg, {  || oDlg:End()  }, { || oDlg:End() },,aButtons)  CENTERED
RestArea(aArea)

Return


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa   ³   C()      ³ Autor ³ Norbert Waage Junior  ³ Data ³10/05/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao  ³ Funcao responsavel por manter o Layout independente da       ³±±
±±³           ³ resolução horizontal do Monitor do Usuario.                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function C(nTam)                                                         
Local nHRes	:=	GetScreenRes()[1]	//Resolucao horizontal do monitor            
Do Case                                                                         
	Case nHRes == 640	//Resolucao 640x480                                         
		nTam *= 0.8                                                                
	Case nHRes == 800	//Resolucao 800x600                                         
		nTam *= 1                                                                  
	OtherWise			//Resolucao 1024x768 e acima                                
		nTam *= 1.28                                                               
End Case                                                                        
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿                                                 
//³Tratamento para tema "Flat"³                                                 
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ                                                 
If (Alltrim(GetTheme()) == "FLAT").Or. SetMdiChild()                            
   	nTam *= 0.90                                                               
EndIf                                                                           
Return Int(nTam)                                                                


          
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa   ³ACCalcTam   ³ Autor ³ Denis D. Almeida      ³ Data ³25/11/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao  ³ Funcao responsavel por manter o Layout independente da       ³±±
±±³           ³ resolução horizontal do Monitor do Usuario.                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function ACCalcTam(nTam)

Local nHRes	:=	GetScreenRes()[1]	//Resolucao horizontal do monitor

Do Case
	Case nHRes == 640	//Resolucao 640x480
		nTam *= 0.8
	Case nHRes == 800	//Resolucao 800x600
		nTam *= 1
	OtherWise			//Resolucao 1024x768 e acima
		nTam *= 1.28
End Case
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Tratamento para tema "Flat"³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If (Alltrim(GetTheme()) == "FLAT").Or. SetMdiChild()
	nTam *= 0.90
EndIf
	
Return Int(nTam)



/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa   ³ACA520GetD  ³ Autor ³ Eduardo de Souza      ³ Data ³05/Jan/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao  ³ Montagem da GetDados                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Analista   ³ Data/Bops/Ver ³Manutencao Efetuada                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³           ³        ³      ³                                              ³±±
±±³           ³        ³      ³                                              ³±±
±±³           ³        ³      ³                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function ACA520GetD(cNumRa, cCodCur, cPerlet, cHabili, cTurma) 
// Variaveis deste Form                                                                                                         
Local nSuperior    	:= C(078)           // Distancia entre a MsNewGetDados e o extremidade superior do objeto que a contem
Local nEsquerda    	:= C(003)           // Distancia entre a MsNewGetDados e o extremidade esquerda do objeto que a contem
Local nInferior    	:= C(180)           // Distancia entre a MsNewGetDados e o extremidade inferior do objeto que a contem
Local nDireita     	:= C(390)           // Distancia entre a MsNewGetDados e o extremidade direita  do objeto que a contem
Local cLinhaOk  	:= "AllwaysTrue"
Local cTudoOk   	:= "AllwaysTrue"
Local cIniCpos 	 	:= ""
Local aAlter   	 	:= {""}
Local nFreeze   	:= 000
Local nMax      	:= 000
Local cCampoOk  	:= "AllwaysTrue"
Local cSuperApagar 	:= ""
Local cApagaOk     	:= "AllwaysTrue"
Local oWnd          	:= oDlg                                                                                                  
Local nOperacao			:= 0
//Local cCposInib		:= "E1_NUMRA|E1_COMIS1|E1_COMIS2|E1_COMIS3|E1_COMIS4|E1_COMIS5|E1_LOJA||E1_CLIENTE||E1_NOMCLI||E1_VEND1|E1_VEND2|E1_VEND3|E1_VEND4|E1_VEND5|E1_BASCOM1|E1_BASCOM2|E1_BASCOM3|E1_BASCOM4|E1_BASCOM5"
Local nCont			:= 0					//Contador para laco
Local nUsado		:= 0					//Contador para laco
Local cReservado	:= ""					//Tipo do campo reservado
Local cUsadoObrig	:= ""					//Tipo de campo "usado"
Local nPosBMP		:= 0					//Posicao do bmp no acols
Local cCposExibe	:= "E1_PREFIXO|E1_NUM|E1_PARCELA|E1_TIPO|E1_MOEDA|E1_VALOR|E1_VLCRUZ|E1_EMISSAO|E1_VENCTO|E1_VENCREA|E1_MOVIMEN|E1_VALLIQ|E1_NATUREZ|E1_PORTADO|E1_AGEDEP|E1_VALJUR|E1_HIST|E1_VLBOLSA|"
Local aArea 		:= GetArea()
Local nPosVcto		:= 0						//Coluna da data do vencimento
Local lBaixado      := .F.
Local lParcial      := .F. 
Local lAberto       := .F.
Local nInd          := 0 
Local nMulta        := 0
Local nJuros        := 0
Local dBaixa       
Local nTxMoeda      := 0
Local aCamposUsr    := {}   
/***********************************************************************************************
Ajusta pesquisa na SX3 para montagem do aHeader */       
dbSelectArea("SX3")
SX3->( dbSetOrder(2) )
If SX3->(MsSeek("JBS_PERLET")) //Este campo e obrigatorio e permite alterar
	For nCont := 1 To SX3->(FCount())
		If "X3_USADO"  $ SX3->(FieldName(nCont))
			cUsadoObrig  := SX3->(FieldGet(FieldPos(FieldName(nCont))))
		EndIf
		If "X3_RESERV"  $ SX3->(FieldName(nCont))
			cReservado  := SX3->(FieldGet(FieldPos(FieldName(nCont))))
		EndIf                                                                                                                                                                              -
	Next
EndIf

SX3->( dbSetOrder(1) )
SX3->( dbSeek("SE1") )
nUsado++
aAdd( aHeader,{"",	"E1_OK","@BMP",2,0,"",cUsadoObrig,"C","","V","","","", "S", "V", cReservado})
While SX3->X3_ARQUIVO == "SE1" .And. SX3->( !Eof() )
	If (Alltrim(X3_CAMPO) $ cCposExibe) .AND. X3Uso(SX3->X3_USADO) .And. cNivel >= SX3->X3_NIVEL
        nUsado++        
		Aadd(aHeader, {	AllTrim(X3Titulo()),;
			SX3->X3_CAMPO	,;                                                                                                       
			SX3->X3_PICTURE,;
			SX3->X3_TAMANHO,;
			SX3->X3_DECIMAL,;
			SX3->X3_VALID	,;
			SX3->X3_USADO	,;
			SX3->X3_TIPO	,;
			SX3->X3_F3 		,;
			SX3->X3_CONTEXT,; 
			SX3->X3_CBOX	,;
			SX3->X3_RELACAO,;
			SX3->X3_INIBRW,;
			SX3->X3_BROWSE,;
			SX3->X3_VISUAL,;
			SX3->X3_RESERV })  
	EndIf
	SX3->( dbSkip() )
EndDo
nUsado++
aAdd( aHeader,{STR0020,	"TPBOLSA","@!",20,0,"",cUsadoObrig,"C","","V","","","", "S", "V", cReservado})
/*****************************************************************************************
Monta o acols*/
nPosBMP	:= aScan(aHeader, {|x| Upper(Alltrim(x[2])) == "E1_OK"} )
dbSelectArea( "SE1" )
SE1->( dbOrderNickName("SE116") )	// Ordem: RA + Vencimento + Prefixo]
aCols := {}
If dbSeek( xFilial( "SE1" ) + cNumra )
	Do While SE1->(!EoF()) .and. SE1->E1_NUMRA == cNumra
		if Alltrim(SE1->E1_NRDOC) == Alltrim(cCodCur+cPerlet)
			Aadd(aCols,Array(nUsado+1))
			For nCont := 1 To nUsado
				if aHeader[nCont][2] == "E1_OK"
					//Considera Baixas do tipo Parcial
					if lParcialP
						//Baixado
						if SE1->E1_STATUS == "B"
							lBaixado := .T.
							lParcial := .F.
							lAberto  := .F.
							nQtdPag++ //qtd de parcelas pagas
							nTotBaixa += SE1->E1_VALLIQ  //Valor Pago até o momento
						elseif SE1->E1_STATUS == "A" .and. SE1->E1_SALDO > 0 .and. ( !SE1->E1_SALDO == SE1->E1_VALOR ) .and. !Empty(SE1->E1_BAIXA) //Parcial
							lParcial := .T.
							lAberto  := .F.
							lBaixado := .F.
							nQtdPag++ //qtd de parcelas pagas Parcialmente
							nTotBaixa += SE1->E1_VALLIQ  //Valor Pago até o momento
						elseif SE1->E1_STATUS == "A" .and. ( SE1->E1_SALDO == SE1->E1_VALOR )
							lAberto  := .T.
							lBaixado := .F.
							lParcial := .F.
							nQtdPar++ //qtd parcelas em aberto
														
							dBaixa := If(Type("dBaixa")=="U",dDataBase,dBaixa)
							nTxMoeda := If(cPaisLoc=="BRA",SE1->E1_TXMOEDA,0)
							nMulta := If(Empty(SE1->E1_BAIXA) .and. dDataBase > SE1->E1_VENCREA, SE1->E1_VLMULTA, 0)
							nJuros := faJuros(SE1->E1_VALOR,SE1->E1_SALDO,SE1->E1_VENCTO,SE1->E1_VALJUR,SE1->E1_PORCJUR,SE1->E1_MOEDA,SE1->E1_EMISSAO,dBaixa,nTxMoeda,SE1->E1_BAIXA)
							nTotAbert += iif(!Empty(SE1->E1_SALDO),SE1->E1_SALDO+nMulta+nJuros,0) //Em aberto
						endif
						aCols[Len(aCols)][nPosBMP] := Iif(lAberto,"BR_VERDE",iif(lBaixado,"BR_VERMELHO","BR_AZUL"))
					else
						//Baixado
						if SE1->E1_STATUS == "B"
							lBaixado := .T.
							lParcial := .F.
							lAberto  := .F.
							nQtdPag++ //qtd de parcelas pagas
							nTotBaixa += SE1->E1_VALLIQ  //Valor Pago até o momento
						elseif SE1->E1_STATUS == "A" .and. ( SE1->E1_SALDO > 0 )
							lAberto  := .T.
							lBaixado := .F.
							lParcial := .F.
							nQtdPar++ //qtd parcelas em aberto
							
							dBaixa := If(Type("dBaixa")=="U",dDataBase,dBaixa)
							nTxMoeda := If(cPaisLoc=="BRA",SE1->E1_TXMOEDA,0)
							nMulta := If(Empty(SE1->E1_BAIXA) .and. dDataBase > SE1->E1_VENCREA, SE1->E1_VLMULTA, 0)
							nJuros := faJuros(SE1->E1_VALOR,SE1->E1_SALDO,SE1->E1_VENCTO,SE1->E1_VALJUR,SE1->E1_PORCJUR,SE1->E1_MOEDA,SE1->E1_EMISSAO,dBaixa,nTxMoeda,SE1->E1_BAIXA)
							nTotAbert += iif(!Empty(SE1->E1_SALDO),SE1->E1_SALDO+nMulta+nJuros,0) //Em aberto
						endif
						aCols[Len(aCols)][nPosBMP] := Iif(lAberto,"BR_VERDE",iif(lBaixado,"BR_VERMELHO","BR_AZUL"))
					endif
				elseif aHeader[nCont][2] == "TPBOLSA"
					cBolsaAux :=AC520Bolsa(cNumRa,FieldGet(FieldPos("E1_VENCTO")))
					If aHeader[nCont][4] < Len(cBolsaAux)
						aHeader[nCont][4] := Len(cBolsaAux)
					Endif
					aCols[Len(aCols)][nCont] := cBolsaAux
				else
					aCols[Len(aCols)][nCont] := FieldGet(FieldPos(aHeader[nCont][2]))
				endif
			Next nCont
			aCols[Len(aCols)][nUsado+1] := .F.
		endif
		SE1->(dbSkip())
	EndDo
Else
	aCols := Array( 1, Len(aHeader) +  1 )
	for nInd := 1 to len(aHeader)
		if Alltrim(aHeader[nInd][2]) == "E1_NUM"
			aCols[1][nInd] := ""	
		elseif Alltrim(aHeader[nInd][2]) == "E1_EMISSAO"
			aCols[1][nInd] := Ctod("  /  /  ")
		elseif Alltrim(aHeader[nInd][2]) == "E1_VENCTO"
			aCols[1][nInd] := Ctod("  /  /  ")
		elseif Alltrim(aHeader[nInd][2]) == "E1_VENCREA"
			aCols[1][nInd] := Ctod("  /  /  ")
		elseif Alltrim(aHeader[nInd][2]) == "E1_MOVIMEN"
			aCols[1][nInd] := Ctod("  /  /  ")
		elseif Alltrim(aHeader[nInd][2]) == "TPBOLSA"
			aCols[1][nInd] := ""
		else
			aCols[1][nInd] := CriaVar(aHeader[nInd,2])
		endif
	next i
	aCols[1][len(aHeader)+1] := .F.
		
EndIf

If Len(aCols) > 0
	nPosVcto	:= aScan(aHeader, {|x| Upper(Alltrim(x[2])) == "E1_VENCTO"} )			//Coluna Valor Liquido
	aSort(aCols,,,{|x,y| DTOS(x[nPosVcto]) < DTOS(y[nPosVcto])})
else
	aCols := Array( 1, Len(aHeader) +  1 )
	for nInd := 1 to len(aHeader)
		if Alltrim(aHeader[nInd][2]) == "E1_NUM"
			aCols[1][nInd] := ""
		elseif Alltrim(aHeader[nInd][2]) == "E1_EMISSAO"
			aCols[1][nInd] := Ctod("  /  /  ")
		elseif Alltrim(aHeader[nInd][2]) == "E1_VENCTO"
			aCols[1][nInd] := Ctod("  /  /  ")
		elseif Alltrim(aHeader[nInd][2]) == "E1_VENCREA"
			aCols[1][nInd] := Ctod("  /  /  ")
		elseif Alltrim(aHeader[nInd][2]) == "E1_MOVIMEN"
			aCols[1][nInd] := Ctod("  /  /  ")
		elseif Alltrim(aHeader[nInd][2]) == "TPBOLSA"
			aCols[1][nInd] := "" 	
		else
			aCols[1][nInd] := CriaVar(aHeader[nInd,2])
		endif
	next i
	aCols[1][len(aHeader)+1] := .F.
Endif
//******************************************************************************************************************
// Ponto de Entrada para inclusao / alteracao de Campos na GetDados
// O aHeader e o aCols sao passados por parametro
//******************************************************************************************************************
If ExistBlock( "Ac520GPL" )
	aCamposUsr	:= ExecBlock( "Ac520GPL", .F., .F., { aHeader, aCols } )
	aHeader 	:= aClone(aCamposUsr[1])
	aCols 	    := aClone(aCamposUsr[2])
Endif
/**************************************************************************************** 																	
Monta a getdados*/
oGetd:=MsNewGetDados():New(nSuperior,nEsquerda,nInferior,nDireita,Nil,cLinhaOk,cTudoOk,,,,800,,,,oWnd,aHeader,aCols)
oGetd:oBrowse:lDisablePaint := .F.
oGetd:ForceRefresh()
RestArea(aArea)

Return .T.


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³legend    ºAutor  ³Leandrosd            º Data ³  06/07/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Legenda da tela                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP7                                                       º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function Legenda()

Local aleg   := iif(lParcialP,{{"BR_VERDE",STR0015},{"BR_VERMELHO", STR0016 },{"BR_AZUL", "Baixa Parcial" }},{{"BR_VERDE",STR0015},{"BR_VERMELHO", STR0016 }})

BrwLegenda(STR0017,STR0018,aLeg)

return



/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa   ³AC520Bolsa  ³ Autor ³ Eduardo de Souza      ³ Data ³30/Jan/065³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao  ³ Retorna as bolsas disponiveis do aluno, no periodo           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function AC520Bolsa( cNumRa, dVcto )
Local cBolsa := ""				//Retorna as bolsas do periodo
Local cQuery := ""				//Consulta   
Local aArea := GetArea()
/********************************************************************************
Monta a query */
cQuery := "SELECT JC5.JC5_TIPBOL, JC4.JC4_DESC FROM " 
cQuery += RetSqlName("JC4") + " JC4, " + RetSqlName("JC5") + " JC5 "
cQuery += " WHERE JC5_FILIAL = '" + xFilial("JC5")+ "' "
cQuery += "   AND JC4_COD = JC5_TIPBOL "
cQuery += "   AND JC5_NUMRA  = '" + cNumra  + "' "
cQuery += "   AND '" + Dtos(dVcto) + "' BETWEEN JC5_DTVAL1 AND JC5_DTVAL2 "
cQuery += "   AND JC4.D_E_L_E_T_ = ' '"
cQuery += "   AND JC5.D_E_L_E_T_ = ' '"

cQuery := ChangeQuery(cQuery)
dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), "cqryBolsa", .F., .T. )
/*******************************************************************************************
Se encontrou algum registo na base de dados, adiciona 1 ao item */
While cqryBolsa->( !EOF() )
	If cqryBolsa->( !EOF() )	//Encontrou algum item na base de dados
		cBolsa := cBolsa + cqryBolsa->JC5_TIPBOL + "-" + ALLTRIM(cqryBolsa->JC4_DESC) + " | "
		cqryBolsa->( dbSkip() )
	Endif
End
If Len(cBolsa) > 0 	//Retira a ultima barra
     cBolsa := Substr(cBolsa,1, Len(cBolsa) - 3)
Endif
cqryBolsa->(dbCloseArea()) // fecha area do arquivo de trabalho aberto para a query	         
RestArea(aArea) 
Return cBolsa  


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AjustaSX  ºAutor  ³Alberto Deviciente  º Data ³ 31/01/2006  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Ajusta SX3                                                  º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Painel do Aluno                                             º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AjustaSX()
Local cUsado := ""

SX3->( dbSetOrder(2) )
if SX3->( dbSeek( "E1_EMISSAO" ) )
	cUsado := SX3->X3_USADO 
	//Altera o X3_USADO do campo "E1_MOVIMEN"
	if SX3->( dbSeek( "E1_MOVIMEN" ) ) .and. SX3->X3_USADO <> cUsado
		RecLock("SX3", .F.) 
		SX3->X3_USADO  := cUsado
		SX3->( msUnlock() )
	endif
endif

//Altera o X3_USADO do campo "E1_VALLIQ" 
if SX3->( dbSeek( "E1_VALLIQ" ) ) .and. SX3->X3_USADO <> cUsado
	RecLock("SX3", .F.) 
	SX3->X3_USADO  := cUsado
	SX3->( msUnlock() )
endif

Return
                                                             
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ MenuDEF  º Autor ³Karen Honda         º Data ³05/05/2009   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Implementa menu funcional                                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Menus                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function MenuDef()
Local aRotina := {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Array contendo as Rotinas a executar do programa               ³
//³ ----------- Elementos contidos por dimensao ------------              ³
//³ 1. Nome a aparecer no cabecalho                                       ³
//³ 2. Nome da Rotina associada                                           ³
//³ 3. Usado pela rotina                                                  ³
//³ 4. Tipo de Transa‡„o a ser efetuada                                   ³
//³    1 - Pesquisa e Posiciona em um Banco de Dados                      ³
//³    3 - Simplesmente Mostra os Campos                                  ³
//³    2 - Consultar                                                      ³
//³    4 - Impressão                                                      ³
//³    5 - Baixa Balcao                                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aRotina :=	{{ OemToAnsi(STR0001), "AC520BRW" , 0, 1},;	//"Pesquisar"
			 { OemToAnsi(STR0002), "AC520BRW" , 0, 3},;	//"Visualizar"
			 { OemToAnsi(STR0003), "AC520BRW" , 0, 2},;	//"Consultar"
			 { OemToAnsi(STR0004), "AC520BRW" , 0, 4}}		//"Impressao"
If ExistBlock( "AC520BAI" )
	AAdd( aRotina, { OemToAnsi(STR0007), "AC520BRW" , 0, 5} )		//"Baixa Balcao"
EndIf
Return aRotina
