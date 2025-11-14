#include "protheus.ch"
#include "MSMGADD.CH"
#include "fina010n.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ FINA010N ³ Autor ³ Totvs                 ³ Data ³ 23/11/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Cadastro de Natureza - Modelo Estruturado                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ FINA010()                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Gen‚rico 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Fina010N()
	Local oFWLayer		:= NIL
	Local oMenuPop
	Local aCoors 		:= FWGetDialogSize( oMainWnd )
	Local oBtnBar1

	Private INCLUI		:= .F.
	Private ALTERA		:= .F.
	Private EXCLUI		:= .F.
	Private cCopiaRef	:= ""
	Private oGetSED
	Private oGetSED2
	Private oPanel1								// Tela de Apresentacao da Rotina
	Private oPanel2								// Tela de Apresentacao da Rotina
	Private oTreeNat
	Private oPanel3
	Private oBtnBar2
				
	DEFINE DIALOG oDlg TITLE STR0001 FROM aCoors[1],aCoors[2] TO aCoors[3],aCoors[4] PIXEL 


 		// Cria instancia do fwlayer
		oFWLayer := FWLayer():New()

		// Inicializa componente passa a Dialog criada, 
		// o segundo parametro é para criação de um botao de fechar utilizado para Dlg sem cabeçalho
		oFWLayer:init( oDlg, .T. )

		// Adiciona coluna passando nome, porcentagem da largura, e se ela é redimensionada ou não
		// Cria windows passando, nome da coluna onde sera criada, nome da window
		// titulo da window, a porcentagem da altura da janela, se esta habilitada para click,
		// se é redimensionada em caso de minimizar outras janelas e a ação no click do split
		oFWLayer:addCollumn( "Col01", 30, .F. )
		oFWLayer:addWindow( "Col01", "Win01", STR0001, 95, .T., .F., /*{|| oFWChart01:refresh() }*/ )
		oPanel1	:= oFWLayer:getWinPanel( "Col01", "Win01" )

			// TREE
			oTreeNat			:= XTree():New( 000, 000, 000, 000, oPanel1 )
			oTreeNat:Align		:= CONTROL_ALIGN_ALLCLIENT
		 	oTreeNat:bChange	:= {|x1,x2,x3| PosicionaSED( oTreeNat, oGetSED, oPanel1 ) }
			oTreeNat:bValid		:= {|| !INCLUI .and. !ALTERA .and.!EXCLUI }
			oTreeNat:bWhen		:= {|| !INCLUI .and. !ALTERA .and.!EXCLUI }	
			oTreeNat:BrClicked	:= {|x,y,z| oMenuPop:Activate( y-40, z-185, oPanel1 ) }
			
			//Cria o primeiro nodo
			oTreeNat:AddTree ( STR0002, "FOLDER5","FOLDER6", 'ID_PRINCIPAL',/*{|| MsgStop('xxx')}*/,/*bRClick*/, { || AddTreeSED(oTreeNat,Criavar("ED_CODIGO"))})	
			AddTreeSED(oTreeNat,Criavar("ED_CODIGO"))
			oTreeNat:EndTree()

			MENU oMenuPop POPUP  																	         
				MENUITEM STR0003 ACTION actButtons( 3, oPanel2, oGetSED, oTreeNat, oPanel1 )	RESOURCE 'BMPINCLUIR'
				MENUITEM STR0004 ACTION actButtons( 4, oPanel2, oGetSED, oTreeNat, oPanel1 )	RESOURCE 'NOTE'
				MENUITEM STR0005 ACTION actButtons( 5, oPanel2, oGetSED, oTreeNat, oPanel1 )	RESOURCE 'EXCLUIR'
				MENUITEM '________________' DISABLED
				MENUITEM STR0006 ACTION NatCopiar( oTreeNat ) 									RESOURCE 'S4WB005N'
				MENUITEM STR0007 ACTION NatColar( oTreeNat, oPanel2 ) 							RESOURCE 'S4WB007N'
			ENDMENU          

			// BUTTONS
			oBtnBar1 := FWButtonBar():new()
			oBtnBar1:Init( oPanel1, 015, 015, CONTROL_ALIGN_BOTTOM, .T. )
			oBtnBar1:addBtnImage( "RELOAD.PNG",	STR0008,	{|| RefreshTreeSED( oTreeNat, oPanel1, oGetSED ) }, , .T., CONTROL_ALIGN_LEFT) //"Refresh"
			oBtnBar1:addBtnImage( "S4WB005N.PNG",	STR0006,	{|| NatCopiar( oTreeNat ) },, .T., CONTROL_ALIGN_LEFT) //"Copiar"
			oBtnBar1:addBtnImage( "S4WB007N.PNG",	STR0007,	{|| NatColar( oTreeNat, oPanel2 )},, .T., CONTROL_ALIGN_LEFT) //"Colar"
			oBtnBar1:addBtnImage( "PESQUISA.PNG",	STR0009,	{|| PesqTree( .T., oTreeNat, oGetSED, oPanel1 ) },, .T., CONTROL_ALIGN_LEFT) //"Pesquisa Rápida"
			oBtnBar1:addBtnImage( "SDUSEEK.PNG", 	STR0010,	{|| PesqTree( .F., oTreeNat, oGetSED, oPanel1 ) },, .T., CONTROL_ALIGN_LEFT) //"Pesquisa"

		// Adiciona coluna passando nome, porcentagem da largura, e se ela é redimensionada ou não
		// Cria windows passando, nome da coluna onde sera criada, nome da window
		// titulo da window, a porcentagem da altura da janela, se esta habilitada para click,
		// se é redimensionada em caso de minimizar outras janelas e a ação no click do split
		oFWLayer:addCollumn( "Col02", 70, .F. )
		oFWLayer:addWindow( "Col02", "Win01", STR0011, 95, .F., .F., /*{|| oFWChart02:refresh() }*/ )
		oPanel2	:= oFWLayer:getWinPanel( "Col02", "Win01" )

			oPanel2:FreeChildren()

		oPanel3 := TPanel():New(0,0,'',oPanel2,, .T., .T.,, ,20,20,.T.,.T. )
		oPanel3:Align := CONTROL_ALIGN_ALLCLIENT

			@ 20,5 SAY oSay VAR HTMLDEF() OF oPanel3 FONT oPanel2:oFont PIXEL SIZE 350, 550 HTML 	

			// Painel 2 - Enchoice
			
			RegToMemory( "SED", .F.,,, FunName() )
			oGetSED				:= MsMGet():New( "SED", SED->( RecNo() ), 2,,,,, { 0, 0, 290, 252 },, 4,,,, oPanel3 )
			oGetSED:oBox:Align	:= CONTROL_ALIGN_ALLCLIENT
			oGetSED:Hide()
			oGetSED:oBox:Hide()

			// BUTTONS
			oBtnBar2 := FWButtonBar():new()
			oBtnBar2:Init( oPanel2, 015, 015, CONTROL_ALIGN_BOTTOM, .T. )
			oBtnBar2:addBtnImage( "BMPINCLUIR.PNG",	STR0003, 			{|| actButtons( 3, oPanel2, oGetSED, oTreeNat, oPanel1 ) }, { || !INCLUI .AND. !ALTERA .AND. !EXCLUI }, .T., CONTROL_ALIGN_LEFT) //"Incluir"
			oBtnBar2:addBtnImage( "NOTE.PNG",			STR0004, 			{|| actButtons( 4, oPanel2, oGetSED, oTreeNat, oPanel1 ) }, { || !INCLUI .AND. !ALTERA .AND. !EXCLUI }, .T., CONTROL_ALIGN_LEFT) //"Alterar"
			oBtnBar2:addBtnImage( "EXCLUIR.PNG",		STR0005, 			{|| actButtons( 5, oPanel2, oGetSED, oTreeNat, oPanel1 ) }, { || !INCLUI .AND. !ALTERA .AND. !EXCLUI }, .T., CONTROL_ALIGN_LEFT) //"Excluir"
            
			// Posiciona a arvore no cabecalho para mostrar a tela de apresentacao
			oTreeNat:TreeSeek( "ID_PRINCIPAL" )
			PosicionaSED( oTreeNat, oGetSED, oPanel1 )

	ACTIVATE DIALOG oDlg

Return

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³AjustaSED ³ Autor ³ Totvs                 ³ Data ³ 23/11/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao para ajustar SED com os campos ED_USO, ED_TIPO      ³±±
±±³       	 ³ em branco.                		  			              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ AjustaSED()    			                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³                                                     		  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function AjustaSED()
Local lAviso := .F.

DbSelectArea("SED")
DbSetOrder( 1 )
DbGoTop()

Begin Transaction
While !SED->(Eof())                             
	If Empty( SED->( ED_USO + ED_TIPO ) )
		If !lAviso
			Aviso( STR0012, STR0013+;
					STR0014+Chr(13)+;
					STR0015+Chr(13)+;
					STR0016+Chr(13),{"Ok"})
			lAviso := .T.
		EndIf
		RecLock("SED",.F.)
		SED->ED_USO		:= "0"		// Livre
		SED->ED_TIPO	:= "2"		// Analitica
		MsUnLock()
	EndIf   
	DbSkip()
EndDo
End Transaction

Return

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³AddTreeSED³ Autor ³ Totvs                 ³ Data ³ 23/11/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Programa para inclusao de nodos no XTree                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ AddTreeSED(ExpO1,ExpC1)                              	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpO1 = Objeto xTree                                       ³±±
±±³          ³ ExpC1 = Codigo da natureza Pai							  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ 		                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function AddTreeSED( oTree, cPai )
Local lRet 		:= .F.                                                                                               
Local cCodigo                  
Local cCargo	:=	oTree:GetCargo()    
Local aArea 	:= GetArea() 
Local aAreaAux
Local cPaiItem	:= ""

If	aScan( oTree:aNodes, { |x| x[1] == oTree:CurrentNodeID } ) == 0
	cPai := PadR(cPai, TAMSX3("ED_CODIGO")[1])

	DbSelectArea("SED")
	DbSetOrder(2)
	If DbSeek( xFilial() + cPai )
		While !SED->( Eof() ) .And. SED->( ED_FILIAL + ED_PAI ) == xFilial() + cPai
			cCodigo 	:= AllTrim( SED->ED_CODIGO )
			cPaiItem	:= SED->ED_PAI

			If (SED->ED_TIPO) == '1' .AND. !oTree:TreeSeek( cCodigo )
				If Empty(SED->ED_PAI)
					oTree	:AddTree ( 	cCodigo + ' - ' + SED->ED_DESCRIC,  "FOLDER5","FOLDER6" ,	AllTrim(SED->ED_CODIGO),/*{|x| AddTreeSED(x, Alltrim(oTree:aCargo[aSCAN(oTree:aNodes,{|x| x[2]==oTree:CurrentNodeID}) ][1]))}*/,/*bRClick*/,/*bDblClick*/ )	
					oTree	:EndTree()
		   		Else
					oTree	:AddItem (  cCodigo + ' - ' + SED->ED_DESCRIC ,	AllTrim(SED->ED_CODIGO),  "FOLDER5","FOLDER6", 2, /*bAction*/,/*bRClick*/,/*bDblClick*/ )	
				Endif
				lRet := .T. 
			ElseIf (SED->ED_TIPO) == '2' .AND. !oTree:TreeSeek( cCodigo )
				If Empty(SED->ED_PAI)
					oTree	:AddTree ( 	cCodigo + ' - ' + SED->ED_DESCRIC, "BMPVISUAL","BMPVISUAL",	AllTrim(SED->ED_CODIGO),/*{|x| AddTreeSED(x, Alltrim(oTree:aCargo[aSCAN(oTree:aNodes,{|x| x[2]==oTree:CurrentNodeID}) ][1]))}*/,/*bRClick*/,/*bDblClick*/ )	
					oTree	:EndTree()
				Else
					oTree	:AddItem ( 	cCodigo + ' - ' + SED->ED_DESCRIC ,	AllTrim(SED->ED_CODIGO), "BMPVISUAL","BMPVISUAL",2,/*bAction*/,/*bRClick*/,/*bDblClick*/ )	
				EndIf
				lRet := .T.
			EndIf

			DbSkip()                   		
		EndDo
	EndIf
Endif      

RestArea(aArea)                          

Return lRet                                                       

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³PosicionaSED³ Autor ³ Totvs                 ³ Data ³ 23/11/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Programa para inclusao de naturezas                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ PosicionaSED(oTree, oGetSED, oArea )                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpO1 = Objeto xTree                                         ³±±
±±³          ³ ExpO2 = Objeto MsmGet (enchoice)      					    ³±±
±±³          ³ ExpO3 = Objeto Painel, onde se encontra o xTree              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ 		                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function PosicionaSED( oTree, oGetSED, oArea )
Local aArea
Local cCodigo	:= oTree:GetCargo()

If ValType( cCodigo ) <> "C"
	cCodigo := ""
EndIf

dbSelectArea("SED")     
dbSetOrder(1)                                  
dbSeek(xFilial()+cCodigo)

aArea := GetArea()

RegToMemory("SED",.F.,,,FunName())                                       
If SED->ED_TIPO == '1'
	AddTreeSED(oTree, Alltrim(SED->ED_CODIGO) )
Endif

//ED_TIPO -> 1=Nat.Sintética;2=Nat.Analítica
If ValType(oArea) == 'O'

    If cCodigo == 'ID_PRINCIPAL'

		oPanel3:FreeChildren()
		@ 20,5 SAY oSay VAR HTMLDEF() OF oPanel3 FONT oPanel2:oFont PIXEL SIZE 350, 550 HTML 	

		oBtnBar2:oPanel:Hide()

	Else

		oPanel3:FreeChildren()
		oBtnBar2:oPanel:Show()

		// Painel 2 - Enchoice
		RegToMemory( "SED", .F.,,, FunName() )
		oGetSED				:= MsMGet():New( "SED", SED->( RecNo() ), 2,,,,, { 0, 0, 290, 252 },, 4,,,, oPanel3 )
		oGetSED:oBox:Align	:= CONTROL_ALIGN_ALLCLIENT

		If ValType( oGetSED ) =='O' .and. cCodigo <> 'ID_PRINCIPAL'
			oGetSED:EnchRefreshAll()
		EndIf

	EndIf

EndIf

RestArea(aArea)
Return .T.

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ RefreshTreeSED ³ Autor ³ Totvs                 ³ Data ³ 23/11/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Atualiza a arvore                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ RefreshTreeSED( oTree, oPanel1, oGetSED )                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpO1 = Objeto xTree                                             ³±±
±±³          ³ ExpO2 = Objeto Painel, onde se encontra o xTree                  ³±±
±±³          ³ ExpO3 = Objeto MsmGet (enchoice)      					        ³±±
±±³          ³ ExpC1 = Cargo a ser posicionado apos atualizacao da arvore       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³																	³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function RefreshTreeSED( oTree, oPanel1, oGetSED, cPosic )
	Local aArea 	:= GetArea()
	Local cCodigo	:= ""
	Local cPaiItem	:= ""
	Local cPai		:= CriaVar( "ED_CODIGO" )

	// Item a ser posicionado apos atualizacao
	Default cPosic	:= "ID_PRINCIPAL"

	If oTree:GetCargo() <> "ID_PRINCIPAL"
		// Limpa a arvore
		oTree:BeginUpdate()
		oTree:Reset()
		oTree:EndUpdate()

		// Cria novamente 
		oTree:Hide()
		oTree:BeginUpdate()

			oTree:TreeSeek( "" )
			oTree:AddItem( STR0002, "ID_PRINCIPAL", "FOLDER5","FOLDER6", 1 )

			If	aScan( oTree:aNodes, { |x| x[1] == oTree:CurrentNodeID } ) == 0
				cPai := PadR( cPai, TamSX3( "ED_CODIGO" )[1] )

				DbSelectArea( "SED" )
				SED->( DbSetOrder( 2 ) )
				If SED->( DbSeek( xFilial( "SED" ) + cPai ) )
					While !SED->( Eof() ) .And. ( SED->( ED_FILIAL + ED_PAI ) == xFilial( "SED" ) + cPai )
						cCodigo 	:= AllTrim( SED->ED_CODIGO )
						cPaiItem	:= SED->ED_PAI
						If Empty( cPaiItem )
							cPaiItem := "ID_PRINCIPAL"
						EndIf

						If (SED->ED_TIPO) == '1'
							oTree:TreeSeek( "ID_PRINCIPAL" )
							oTree	:AddItem (  cCodigo + ' - ' + SED->ED_DESCRIC ,	AllTrim(SED->ED_CODIGO),  "FOLDER5","FOLDER6", 2, /*bAction*/,/*bRClick*/,/*bDblClick*/ )
						ElseIf (SED->ED_TIPO) == '2'
							oTree:TreeSeek( cPaiItem )
							oTree	:AddItem ( 	cCodigo + ' - ' + SED->ED_DESCRIC ,	AllTrim(SED->ED_CODIGO), "BMPVISUAL","BMPVISUAL",2,/*bAction*/,/*bRClick*/,/*bDblClick*/ )
						EndIf

						SED->( DbSkip() )
					End
				EndIf
			Endif      

		oTree:EndUpdate()
		oTree:Show()

		// Posiciona na arvore o item que sofreu alteracao ou simplesmente no cabecalho
		oTreeNat:TreeSeek( cPosic )
		PosicionaSED( oTreeNat, oGetSED, oPanel1 )
	EndIf

	RestArea(aArea)                          
Return

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ PesqTree ³ Autor ³ Totvs                 ³ Data ³ 23/11/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Faz a pesquisa de um codigo na àrvore e chama a funcão para³±±
±±³       	 ³ posicionar na árvore.                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ PesqTree()                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpL1 = Informa se eh pesquisa rahpida					  ³±±
±±³          ³ ExpO1 = Ahrvore onde vai ocorrer a busca		  	  		  ³±±
±±³          ³ ExpO2 = Objeto MsmGet (enchoice)      					  ³±±
±±³          ³ ExpO3 = Objeto Painel, onde se encontra o xTree            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³                                                     		  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function PesqTree( lRapida, oTree, oGetSED, oArea )
Local cCodAtu	:=	SED->ED_CODIGO
Local nPesq

DbSelectArea( "SED" )

If lRapida
	nPesq := AxPesqui()
Else
	nPesq := MBRBLIND()
Endif

If cCodAtu <> SED->ED_CODIGO
	PosicTree( oTree, oGetSED, oArea )
Endif	

Return

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³PosicTree ³ Autor ³ Totvs                 ³ Data ³ 23/11/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Faz a busca de um codigo na àrvore e posiciona no registro ³±±
±±³       	 ³ encontrado                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ PosicTree(ExpO1,ExpO2,ExpO3,ExpO4,ExpO5,ExpO6)             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpO1 = Arvore onde vai ocorrer a busca		  	  		  ³±±
±±³          ³ ExpO2 = Objeto MsmGet (enchoice)      					  ³±±
±±³          ³ ExpO3 = Objeto Painel, onde se encontra o xTree            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³                                                     		  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function PosicTree( oTree, oGetSED, oArea )
Local aPais:={}
Local lAchou	:=	.F.
Local cCodPesq	:= SED->ED_CODIGO
Local cCargo	:= SED->ED_CODIGO
Local nX	:= 0

While !lAchou
	lAchou	:=	oTree:TreeSeek(Alltrim(cCargo))
	If !lAchou
		cCargo	:=	SED->ED_PAI
		AAdd(aPais,cCargo)
		DbSeek(xFilial()+SED->ED_PAI)		
	Endif
	If AllTrim(SED->ED_PAI) == ''
		lAchou := .T.
	EndIf
Enddo                   
	
For nX:= Len(aPais) TO 1 STEP -1
	If !oTree:TreeSeek(Alltrim(aPais[nX]))	
		AddTreeSED(oTree, Alltrim(aPais[nX]))	
	EndIf
	
	oTree:TreeSeek(Alltrim(aPais[nX]))	
Next                              

DbSeek(xFilial()+cCodPesq)		
oTree:TreeSeek(Alltrim(SED->ED_CODIGO))	

PosicionaSED( oTree, oGetSED, oArea )

Return

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³actButtons³ Autor ³ Totvs                 ³ Data ³ 23/11/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Acao dos botoes para a enchoice                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ actButtons( nOpc )                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpN1 = Opcao da acao, inclusao, alteracao ou exclusao     ³±±
±±³          ³ ExpO1 = Objeto Painel, onde se encontra o MsmGet           ³±±
±±³          ³ ExpO2 = Objeto MsmGet (enchoice)      					  ³±±
±±³          ³ ExpO3 = Ahrvore onde vai ocorrer a busca		  	  		  ³±±
±±³          ³ ExpO4 = Objeto Painel, onde se encontra o xTree            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³                                                     		  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function actButtons( nOpc, oPanel2, oGetSED, oTree, oPanel1 )
	Local aCpos		:= { "ED_CODIGO", "ED_DESCRIC" }
//	Local aDim		:= DlgInPanel( oPanel2 )
	Local aDim		:= FWGetDialogSize( oPanel2 )
	Local cOldPai	:= ""
	Local cNaturez	:= ""
	Local cTudoOK	:= NIL
	Local cTransact	:= NIL
	Local nOk		:= 0
	Local nRecNo	:= SED->( RecNo() )
	Local cCodItem	:= ""
	Local cDescItem	:= ""  
	Local cTipoItem := ""

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Ponto de entrada para execucao no TudoOk                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	IF ExistBlock("FA010ALT")
		cTudoOk := 'ExecBlock("FA010ALT",.f.,.f.)'
	Endif
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Ponto de entrada para execucao apos gravação (ainda na transacao) ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	IF ExistBlock("FIN010ALT")
	   cTransact := 'ExecBlock("FIN010ALT",.f.,.f.)'
	Endif

	If nOpc == 3
		INCLUI := .T.
		nOk := AxInclui( "SED", nRecNo, nOpc,,,,cTudoOk,,cTransact,,/*aParam*/,/*aAuto*/,/*lVirtual*/,/*lMaximized*/,/*cTela*/,	.F.,oPanel2, aDim,, .T. )

		If nOk == 1
			If Empty( SED->ED_PAI )
				oTree:TreeSeek( "ID_PRINCIPAL" )
				If SED->ED_TIPO == "1"
					oTree:AddItem( AllTrim( SED->ED_CODIGO ) + ' - ' + SED->ED_DESCRIC, AllTrim( SED->ED_CODIGO ), "FOLDER5","FOLDER6", 2, /*bAction*/,/*bRClick*/,/*bDblClick*/ )
				Else
					oTree:AddItem( AllTrim( SED->ED_CODIGO ) + ' - ' + SED->ED_DESCRIC, AllTrim( SED->ED_CODIGO ), "BMPVISUAL","BMPVISUAL", 2, /*bAction*/,/*bRClick*/,/*bDblClick*/ )
				EndIf
			Else
				oTree:TreeSeek( AllTrim( SED->ED_PAI ) )
				oTree:AddItem( AllTrim( SED->ED_CODIGO ) + ' - ' + SED->ED_DESCRIC, AllTrim( SED->ED_CODIGO ), "BMPVISUAL","BMPVISUAL", 2, /*bAction*/,/*bRClick*/,/*bDblClick*/ )
			EndIf
		EndIf

	ElseIf nOpc == 4
		ALTERA		:= .T.
		cOldPai		:= SED->ED_PAI
		cNaturez	:= SED->ED_CODIGO
		nOk 		:= AxAltera( "SED", nRecNo, nOpc,,IIf( SED->ED_TIPO == "1", aCpos, NIL ), 4, SED->ED_CODIGO, cTudoOk, cTransact,,,,,,,,, oPanel2, aDim,, .T. )

		If nOk == 1 .AND. SED->ED_PAI <> cOldPai
			cCodItem	:= AllTrim( SED->ED_CODIGO )
			cDescItem	:= SED->ED_DESCRIC
			cTipoItem	:= SED->ED_TIPO

			oTree:TreeSeek( cNaturez )
			oTree:DelItem()

			If Empty( SED->ED_PAI )
				oTree:TreeSeek( "ID_PRINCIPAL" )

				If cTipoItem == "1"
					oTree:AddItem( cCodItem + ' - ' + cDescItem, cCodItem, "FOLDER5","FOLDER6", 2, /*bAction*/,/*bRClick*/,/*bDblClick*/ )
				Else
					oTree:AddItem( cCodItem + ' - ' + cDescItem, cCodItem, "BMPVISUAL","BMPVISUAL", 2, /*bAction*/,/*bRClick*/,/*bDblClick*/ )
				EndIf
				PosicionaSED( oTree, oGetSED, oPanel1 )				
			Else
				oTree:TreeSeek( AllTrim( SED->ED_PAI ) )

				If !oTree:TreeSeek( cCodItem )
					If cTipoItem == "1"
						oTree:AddItem( cCodItem + ' - ' + cDescItem, cCodItem, "FOLDER5","FOLDER6", 2, /*bAction*/,/*bRClick*/,/*bDblClick*/ )
					Else
						oTree:AddItem( cCodItem + ' - ' + cDescItem, cCodItem, "BMPVISUAL","BMPVISUAL", 2, /*bAction*/,/*bRClick*/,/*bDblClick*/ )
					EndIf
				EndIf
				PosicionaSED( oTree, oGetSED, oPanel1 )
			EndIf
		Else
			If nOk == 1
				// Atualiza a descricao do item na arvore
				oTree:ChangePrompt( AllTrim( SED->ED_CODIGO ) + ' - ' + SED->ED_DESCRIC, AllTrim( cNaturez ) )
			EndIf
		EndIf

	ElseIf nOpc == 5
		EXCLUI := .T.
		FAExcNat( "SED", oTree, oPanel2 )
	EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³Integracao protheus X tin	³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
If FindFunction( "GETROTINTEG" ).AND. FindFunction("FwHasEAI") .and. FWHasEAI("FINA010",.T.,,.T.)
	FwIntegDef( 'FINA010' )
Endif	

	INCLUI := .F.
	ALTERA := .F.
	EXCLUI := .F.
Return

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³DlgInPanel³ Autor ³ Totvs                 ³ Data ³ 23/11/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Obtem a dimensao do painel na dialog.                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ DlgInPanel(oParent)			                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpO1 = Objeto no qual foi adicionado.                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³                                                     		  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function DlgInPanel(oParent)
	Local aDim := {}
	Local nTop := 0
	Local nLeft := 0

	oParent:ReadClientCoors( ,.T.)
	_GetXCoors(oParent, @nTop)
	_GetYCoors(oParent, @nLeft)

	aDim := {oParent:oWnd:nTop + nTop + 30, ;
					nLeft + oParent:oWnd:nLeft + 2, ;
					oParent:nBottom + oParent:oWnd:nTop + nTop, ;
					oParent:nRight + nLeft +15 }
Return aDim

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ NatCopiar³ Autor ³ Totvs                 ³ Data ³ 23/11/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Armazena o codigo da natureza que deverá ser copiada		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ NatCopiar()     				                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³                                                     		  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function NatCopiar( oTreeNat )
	If oTreeNat:GetCargo() <> "ID_PRINCIPAL"
		cCopiaRef := SED->ED_CODIGO
	Else
		Aviso( STR0012, STR0017, { STR0018 } ) // "Atencao", "Impossivel copiar esse registro, esta posicionado no cabecalho da arvore.", "Ok"
		cCopiaRef := ""
	EndIf
Return

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ NatColar ³ Autor ³ Totvs                 ³ Data ³ 23/11/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Armazena o codigo da natureza que deverá ser copiada		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ NatCopiar()     				                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros| ExpO1 = Arvore onde vai ocorrer a busca		  	  		  ³±±
±±³          ³ ExpO2 = Objeto Painel, onde se encontra o MsmGet           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³                                                     		  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function NatColar( oTreeNat, oPanel2 )
	Local aDim 		:= DlgInPanel( oPanel2 )
	Local aCampoSED	:= {}
	Local aStruct	:= {}
	Local aRegs		:= {}
	Local nCount	:= 0
	Local nFieldPos	:= 0
	Local nTamField	:= TamSX3( "ED_CODIGO" )[1]
	Local nRecNo	:= 0
	Local cCargo	:= oTreeNat:GetCargo()
	Local cPai		:= ""
	Local cTipo		:= ""
	Local aArea		:= SED->( GetArea() )
	
	If Empty( cCopiaRef )
		Aviso( STR0012, STR0019, { STR0018 } )
		Return
	EndIf

	DbSelectArea( "SED" )
	SED->( DbSetOrder( 1 ) )
	If SED->( DbSeek( xFilial( "SED" ) + cCopiaRef ) )
		nRecNo	:= SED->( RecNo() )
	EndIf

	DbSelectArea( "SED" )
	SED->( DbSetOrder( 1 ) )
	If SED->( DbSeek( xFilial( "SED" ) + cCargo ) )
		cPai 	:= SED->ED_PAI
		cTipo	:= SED->ED_TIPO
	EndIf

	If ParamBox( { { 1, STR0020, Space( nTamField ), "@!", "", "", "", 60, .T. } }, STR0007,, )
		If SED->( DbSeek( xFilial( "SED" ) + MV_PAR01 ) )
			Alert( STR0021 ) // "O código da natureza já existe! Informe um novo código."
			Return
		EndIf
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Armazena a composicao aux   em array para posteriormente ³
		//³duplicar alterando o codigo informado na ParamBox        ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		SED->( DbGoTo( nRecNo ) )
		aEval( SED->( DbStruct() ), { |x| aAdd( aCampoSED, SED->( FieldGet( FieldPos( x[1] ) ) ) ) } )

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Realiza a gravacao³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		Begin Transaction
		Reclock( "SED", .T. )
		For nCount := 1 to Len( aCampoSED )
			FieldPut( nCount, aCampoSED[ nCount ] )
		Next

		SED->ED_FILIAL	:= xFilial( "SED" )
		SED->ED_CODIGO	:= MV_PAR01
		SED->ED_PAI		:= cPai
		SED->ED_TIPO	:= cTipo
		SED->( MsUnlock() )

		End Transaction		

		DbSelectArea( "SED" )
		SED->( DbSetOrder( 1 ) )
		If SED->( DbSeek( xFilial( "SED" ) + MV_PAR01 ) )
			If Empty( SED->ED_PAI )
				oTreeNat:TreeSeek( "ID_PRINCIPAL" )

				If SED->ED_TIPO == "1"
					oTreeNat:AddItem( AllTrim( SED->ED_CODIGO ) + ' - ' + SED->ED_DESCRIC, AllTrim( SED->ED_CODIGO ), "FOLDER5","FOLDER6", 2, /*bAction*/,/*bRClick*/,/*bDblClick*/ )
				Else
					oTreeNat:AddItem( AllTrim( SED->ED_CODIGO ) + ' - ' + SED->ED_DESCRIC, AllTrim( SED->ED_CODIGO ), "BMPVISUAL","BMPVISUAL", 2, /*bAction*/,/*bRClick*/,/*bDblClick*/ )
				EndIf
			Else
				oTreeNat:TreeSeek( AllTrim( SED->ED_PAI ) )
				oTreeNat:AddItem( AllTrim( SED->ED_CODIGO ) + ' - ' + SED->ED_DESCRIC, AllTrim( SED->ED_CODIGO ), "BMPVISUAL","BMPVISUAL", 2, /*bAction*/,/*bRClick*/,/*bDblClick*/ )
			EndIf
		EndIf
	EndIf

	RestArea( aArea )
Return

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³FAExcNat  ³ Autor ³ Totvs                 ³ Data ³ 23/11/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao para exlusao da natureza.                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ FAExcNat(cAlias,oTree,oGetSED,oPanel)                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Alias do arquivo                                   ³±±
±±³          ³ ExpO3 = Ahrvore onde vai ocorrer a busca		  	  		  ³±±
±±³          ³ ExpO1 = Objeto Painel, onde se encontra o MsmGet           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ 		                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function FAExcNat(cAlias,oTree,oPanel)
Local nOpca
Local aDeleta	:= {}
Local lNatPai								//utilizada para verificar se a natureza é pai ou filha.      
Local nConfDel 								//utilizada para o usuário confirmar ou não a deleção 1.Confirma 2.Cancela
Local nX
Local lCancelOK := .T.
Local lF010Cand := ExistBlock("F010CAND")

Local cPai := SED->ED_PAI

INCLUI	:=	.F.
ALTERA	:=	.F.
EXCLUI	:=	.T.

If !lF010Cand .or.(lF010Cand .and. ExecBlock("F010CAND",.f.,.f.))
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Antes de deletar, verificar se existe movimentacao           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aDeleta := ChkExcNat()

	If aDeleta[1]
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Antes de deletar, verificar se é pai			             ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		lNatPai := If((SED->ED_TIPO) == '1', .T., .F.) //Se natureza é Tipo 1.Sintética, então é pai
		If lNatPai
			nConfDel := Aviso( STR0012, STR0022, { STR0023, STR0024 }) // "Essa Natureza é Sintética e pode ter naturezas filhas. Em caso de exclusão, todas as naturezas filhas serão excluídas também. Confirma Exclusão?"
		Else
			nConfDel := Aviso( STR0012, STR0025, { STR0023, STR0024 })
		EndIf		    
                 
		If nConfDel == 1
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Inicio da Protecao via TTS                                   ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			BEGIN TRANSACTION           
				dbSelectArea(cAlias)
				dbSetOrder(1)    
				//Reordeno o array das Naturezas para excluir primeiro os filhos
				aDeleta[2] := aSort(aDeleta[2],,, {|x,y| x>y})
				For nX:=1 to Len(aDeleta[2])
					DbSeek(xFilial()+aDeleta[2,nX])
					RecLock(cAlias,.F.)
					If !FKDelete()
						lCancelOK := .F.   
						Help(" ",1,"A010NAODEL")
					Endif
					MsUnLock()
				Next                                  
				If lCancelOK
					oTree :TreeSeek(aDeleta[2,Len(aDeleta[2])])
					oTree :DelItem()						
				EndIf

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Final da protecao via TTS                                    ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			END TRANSACTION   

			oTree :TreeSeek(cPai)
		EndIf
	Else
		MsUnlock( )
	Endif 

	dbSetOrder(1)
	dbSelectArea(cAlias)
EndIf

INCLUI	:=	.F.
ALTERA	:=	.F.
EXCLUI	:=	.F.

Return 

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ChkExcNat ³ Autor ³ Totvs                 ³ Data ³ 23/11/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Verifica se a natureza pode ser excluida, se nao ha        ³±±
±±³          ³ movimento em nenhuma filial                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ ChkExcNat()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ FINA010                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ChkExcNat
Local lDeleta  := .T.
Local aArea    := GetArea()
Local aAreaSED := SED->(GetArea())
Local cSavFil  := cFilAnt
Local cNatExc  := SED->ED_CODIGO
Local aNaturezas:= {} 
Local aCodPai 	:={}
Local nX	:= 0
Local aFils    := { xFilial( "SED") }					// Filiais que devem ser pesquisadas
Local aSM0     := {}
Local nInc     := 0

// Se o cadastro de naturezas for compartilhado, pesquisa em todas as filiais, senao, pesquisa apenas na filial atual
If Empty(FwFilial( "SED" ) )
	aSM0	:= AdmAbreSM0()
	aFils	:= {}
	For nInc := 1 To Len( aSM0 )
		If aSM0[nInc][1] == cEmpAnt
			aAdd( aFils, aSM0[nInc][2] )
		EndIf
	Next
Endif	

//monta array com todas as naturezas filhas relacionadas a solicitação de exclusão
dbSelectArea("SED")
dbSetOrder(2)
AAdd(aNaturezas, cNatExc) 
If DbSeek(xFilial()+cNatExc)
	While !SED->(EOF()) .And. (SED->(ED_FILIAL+ED_PAI)== xFilial()+cNatExc)
		// poderia fazer uma validação e adicionar no array apenas as naturezas Analiticas,
		// porem tem clientes que não usam esse formato de Analitica e Sintetica
		//ED_TIPO -> 1=Nat.Sintética;2=Nat.Analítica
		AAdd(aNaturezas,	SED->ED_CODIGO) 
		AAdd(aCodPai, 		SED->ED_CODIGO)
		DbSkip()
	EndDo                   
	For nX := 1 to Len(aCodPai)
		If DbSeek(xFilial() + aCodPai[nX])
			While !SED->(EOF()) .And. (SED->(ED_FILIAL+ED_PAI)== xFilial()+aCodPai[nX])
				AAdd(aNaturezas, SED->ED_CODIGO) 
				DbSkip()
			EndDo                      
		EndIf
	Next
EndIf

For nInc := 1 To Len( aFils )   // Processa a verificacao para todas as filias da empresa atual se o SED for compartilhado
	cFilAnt := aFils[nInc]

	For nx := 1 to Len(aNaturezas) //While (SED->ED_CODIGO == cNatExc) .or. (SED->ED_PAI == cNatExc)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Antes de deletar, verificar se existe movimentacao           ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		dbSelectArea("SE1")
		dbSetOrder(3)
		If MsSeek(xFilial("SE1")+aNaturezas[nX])
			Help(" ",1,"A010NAODEL")
			lDeleta := .F.
			Exit
		Else
			dbSelectArea("SE2")
			dbSetOrder(2)
			If MsSeek(xFilial("SE2")+aNaturezas[nX])
				Help(" ",1,"A010NAODEL")
				lDeleta := .F.
				Exit
			Else
				dbSelectArea("SE5")
				dbSetOrder(4)
				If MsSeek(xFilial("SE5")+aNaturezas[nX])
					Help(" ",1,"A010NAODEL")
					lDeleta := .F.
					Exit
				Endif
			Endif
		Endif
	Next
	// Se os movimentos foram compartilhados ou se o cadastro de naturezas for exclusivo, abandona o processamento
	// pois neste caso a pesquisa so deve ser efetuada na filial atual
	If Empty(FwFilial("SE1")) .Or. Empty(FwFilial("SE2")) .Or. Empty(FwFilial("SE5")) .Or. !Empty(FwFilial("SED"))
		Exit
	Endif          

Next

cFilAnt := cSavFil
SED->(RestArea(aAreaSED))
RestArea(aArea)

Return {lDeleta, aNaturezas}

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ HTMLDEF  ³ Autor ³ Totvs                 ³ Data ³ 23/11/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao para retornar o texto de apresentacao da rotina.    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ HTMLDEF()                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ 		                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function HTMLDEF()
cREt	:=	"<H1>" + STR0026 + "</H1>"
cREt	+=	"<br>         "
cREt	+=	"<FONT size=+1>"
cREt	+=	STR0027 + "<br> "
cREt	+=	STR0028 + "<br> "
cREt	+=	STR0029 + "<br> "
cREt	+=	STR0030
cREt	+=	"</FONT>"
return cRet

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ MBRBLIND ³ Autor ³ Totvs                 ³ Data ³ 23/11/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao auxiliar da pesquisa.								  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ MBRBLIND()                                     	          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³                                                     		  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function MBRBLIND()
	// DEVE ser mantida a chamada de AxPesqui pela MBRBLIND
	Local nPesq := AxPesqui()
Return nPesq

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³AdmAbreSM0³ Autor ³ Orizio                ³ Data ³ 22/01/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Retorna um array com as informacoes das filias das empresas ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function AdmAbreSM0()
	Local aArea			:= SM0->( GetArea() )
	Local aAux			:= {}
	Local aRetSM0		:= {}
	Local lFWLoadSM0	:= FindFunction( "FWLoadSM0" )
	Local lFWCodFilSM0 	:= FindFunction( "FWCodFil" )

	If lFWLoadSM0
		aRetSM0	:= FWLoadSM0()
	Else
		DbSelectArea( "SM0" )
		SM0->( DbGoTop() )
		While SM0->( !Eof() )
			aAux := { 	SM0->M0_CODIGO,;
						IIf( lFWCodFilSM0, FWGETCODFILIAL, SM0->M0_CODFIL ),;
						"",;
						"",;
						"",;
						SM0->M0_NOME,;
						SM0->M0_FILIAL }

			aAdd( aRetSM0, aClone( aAux ) )
			SM0->( DbSkip() )
		End
	EndIf

	RestArea( aArea )
Return aRetSM0
