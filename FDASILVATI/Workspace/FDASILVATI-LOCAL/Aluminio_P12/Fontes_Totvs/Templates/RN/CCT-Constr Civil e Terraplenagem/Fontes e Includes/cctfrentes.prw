#include "protheus.ch"
Static cValor := SPACE(Len(AFA->AFA_FRENTE))

Template Function CCTFrentes()
Local oBrowse
Local aSize		:= MsAdvSize(,.F.,430)
Local bViewReg	:= If(ALtera,{|| CCTFrtEdt(@oBrowse) },{||Nil})
LOcal aParam	:= {}
Local aCampos	:= {	{ "AFA_FRENTE",PesqPict("AFA","AFA_FRENTE"),RetTitle("AFA_FRENTE"),TamSX3("AFA_FRENTE")[1]},;
							{ "AFA_TAREFA", PesqPict("AFA","AFA_TAREFA"), RetTitle("AFA_TAREFA") , TamSX3("AFA_TAREFA")[1] },;
							{ {|| Posicione("AF9",1,xFilial("AF9") + AFA->AFA_PROJET + AFA->AFA_REVISA + AFA->AFA_TAREFA,"AF9_DESCRI") }, "@!", "Tarefa" , 30 },;
							{"AFA_PRODUT","@!","Produto",Len(AFA->AFA_PRODUT)},;
							{ {|| Posicione("SB1",1,xFilial("SB1") + AFA->AFA_PRODUT,"B1_DESC") }, "@!", "Descrição" , 20 },;
							{"AFA_COMPOS","@!","Composição",Len(AFA->AFA_COMPOS)},;
							{ {|| Posicione("AE1",1,xFilial("AE1") + AFA->AFA_COMPOS,"AE1_DESCRI") }, "@!", "Descrição" , 30 },;
							{"AFA_RECURS","@!","Recurso",Len(AFA->AFA_RECURS)},;
							{ {|| Posicione("AE8",1,xFilial("AE8") + AFA->AFA_RECURS,"AE8_DESCRI") }, "@!", "Descrição" , 20 } }

Private aRotina := MenuDef()

Private cFiltroAFA	:= "( AFA_GRORGA=='A'.Or.AFA_GRORGA=='B' ) "

If ParamBox( {	{7,"Filtro Itens","AFA",cFiltroAFA}  },"Definição de frentes de tabalho",@aParam)  
	dbSelecTArea("AFA")
	dbSetOrder(1) 
	cFiltroAFA := aParam[1]
   If !Empty(aParam[1])
		dbSetFilter({||&(aParam[1])},aParam[1])
	EndIf
	oBrowse := MaWndBrowse(aSize[7],0,aSize[6],aSize[5],cCadastro+"- Definição das frentes de trabalho","AFA",aCampos,aRotina,,;
		'xFilial("AFA")+AF8->AF8_PROJET+cRevisa',;
		'xFilial("AFA")+AF8->AF8_PROJET+cRevisa',;
		.F.,,,{{"Tarefa+Item",1},{"Produto",2},{"Composição",4},{"Tarefa+Recurso",5}},xFilial("AFA")+AF8->AF8_PROJET+cRevisa,.F.,,,,bViewReg,@oBrowse) 
	dbClearFilter()
EndIf	


Return

Static Function CCTFrtEdt(oBrowse)
Local lRet	:= .F.
Local oDlg
Local oRect
Local oGet1
Local oBtn
Local cMacro := ''
Local cPict	:= ''
Local nRow   := oBrowse:nAt
Local oOwner := oBrowse:oWnd
Local cValid := '(Vazio().Or.ExistCpo("LJM")).And.Eval(bChange)'
Local cClasse, nValor
Local cVlrFinal := ""
Local lContinua	:= .T.


If SoftLock("AFA")
	
	bChange := { ||  cValor := &cMacro }
	oRect := tRect():New(0,0,0,0)            // obtem as coordenadas da celula (lugar onde
	oBrowse:GetCellRect(1,,oRect)   // a janela de edicao deve ficar)
	aDim  := {oRect:nTop,oRect:nLeft,oRect:nBottom,oRect:nRight}
	
	DEFINE MSDIALOG oDlg OF oOwner  FROM 0, 0 TO 0, 0 STYLE nOR( WS_VISIBLE, WS_POPUP ) PIXEL
	
	cMacro := "M->CELL"
	&cMacro:= cValor
	
	@ 0,0 MSGET oGet1 VAR &(cMacro) SIZE 0,0 OF oDlg FONT oOwner:oFont PICTURE cPict PIXEL HASBUTTON VALID &cValid F3 "LJM"
	oGet1:Move(-2,-2, (aDim[ 4 ] - aDim[ 2 ]) + 4, aDim[ 3 ] - aDim[ 1 ] + 4 )
	
	@ 0,0 BUTTON oBtn PROMPT "" SIZE 0,0 OF oDlg
	oBtn:bGotFocus := {|| oDlg:nLastKey := VK_RETURN, lRet := .T.,oDlg:End(0)}
	
	oGet1:cReadVar  := cMacro
	
	ACTIVATE MSDIALOG oDlg ON INIT oDlg:Move(aDim[1],aDim[2],aDim[4]-aDim[2], aDim[3]-aDim[1])
	
	If lRet
		RecLock("AFA",.F.)
		AFA->AFA_FRENTE := cValor
		MsUnlock()
		oBrowse:Refresh()
	EndIf
EndIf
	
Return    

Template Function CCTFrtRpl()
Local aParam	:= {}
Local cFilter	:= cFiltroAFA
mv_par01 := ""

If ParamBox( {	{7,"Selecione o filtro dos itens","AFA",""},;
					{ 1 ,"Frente",Space(LEN(AFA->AFA_FRENTE))		  ,"@!" 	 ,""  ,"AED" ,"" ,65 ,.T. }  },"",@aParam)
	dbSelectArea("AFA")
	dbSetOrder(1)
	dbSeek(xFilial()+AF8->AF8_PROJET+cRevisa)
	While !Eof() .And. xFilial()+AF8->AF8_PROJET+cRevisa==AFA->AFA_FILIAL+AFA->AFA_PROJET+AFA->AFA_REVISA
		If !Empty(cFIlter) .And. !&(cFIlter)
			dbSkip()
			Loop
		EndIf
		If !Empty(aParam[1]) .And. !&(aParam[1])
			dbSkip()
			Loop
		EndIf
		Reclock("AFA",.F.)
		AFA->AFA_FRENTE := aParam[2]
		MsUnlock()
		dbSkip()
	End

EndIf
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³MenuDef   ³ Autor ³ Ana Paula N. Silva     ³ Data ³08/12/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Utilizacao de menu Funcional                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Array com opcoes da rotina.                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Parametros do array a Rotina:                               ³±±
±±³          ³1. Nome a aparecer no cabecalho                             ³±±
±±³          ³2. Nome da Rotina associada                                 ³±±
±±³          ³3. Reservado                                                ³±±
±±³          ³4. Tipo de Transa‡„o a ser efetuada:                        ³±±
±±³          ³		1 - Pesquisa e Posiciona em um Banco de Dados     ³±±
±±³          ³    2 - Simplesmente Mostra os Campos                       ³±±
±±³          ³    3 - Inclui registros no Bancos de Dados                 ³±±
±±³          ³    4 - Altera o registro corrente                          ³±±
±±³          ³    5 - Remove o registro corrente do Banco de Dados        ³±±
±±³          ³5. Nivel de acesso                                          ³±±
±±³          ³6. Habilita Menu Funcional                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function MenuDef()
	Local aRotina 	:= If(Altera,{{ "Lote","T_CCTFrtRpl", 0 , 2}},{})
Return(aRotina)