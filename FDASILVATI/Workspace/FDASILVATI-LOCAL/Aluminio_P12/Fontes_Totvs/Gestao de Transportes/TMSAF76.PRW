#INCLUDE 'TMSAF76.CH'
#INCLUDE 'PROTHEUS.CH'

Static cNomeCampo := ""
Static cFilOriDTC := ""
Static cLotNfcDTC := ""
Static cFilDocDT6 := ""
Static cDocDT6    := ""
Static cSerieDT6  := "" 
Static nValorSE1  := 0 
Static nSaldoSE1 	:= 0
Static cSitSE1	:= ""
/*                   
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥FunáÑo    ≥ TMSAF76  ≥ Autor ≥ Valdemar Roberto     ≥ Data ≥ 05/11/12  ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥DescriáÑo ≥ Painel de Agendamento                                      ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Sintaxe   ≥ TMSAF76                                                    ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥ Uso      ≥ SIGATMS                                                    ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/

Function TMSAF76()
Local aCbox      := {}
Local aCbox2     := {}
Local aStacol    := {}
Local aSizeDlg   := FwGetDialogSize(oMainWnd)
Local aFolderAge := {}
Local aButtons   := {}
Local aColunas   := {}
Local nHeight    := aSizeDlg[3]
Local nWidth     := aSizeDlg[4]
Local nCntFor1   := 0
Local nCntFor2   := 0
Local nOpca      := 0
Local nPercFil   := GetMV("MV_PERFAGE",,0)
Local nPercAge   := 0
Local nPercOpe   := 0
Local cAgenda    := "()"
Local cCampo     := ""
Local lLimpou    := .T.
Local lPriAge    := .T.
Local lPriOpe    := .T.
Local nCnt       := 0	// Variavel utilizada para lacos For
Local nContBtn   := 0                                                                                               
Local nCntNewLin := 0
Local lFiltro  	:= ExistBlock("TMF76QRY") .And. ExistBlock("TMF76FIL") 

//-- Variaveis da tela
Local oDlgAge
Local oFWLayer
Local oColumn                                       

//-- Variaveis dos filtros dinamicos
Local oPanelUp
Local oCliRem
Local oLojRem
Local oCliDes
Local oLojDes
Local oCliDev
Local oLojDev
Local oDatPrc
Local oStaCol
Local oCResul
Local oFilOri
Local oButtonFil       

//-- Variaveis dos agendamentos
Local oButtonAtu

//-- Variaveis dos pontos de entrada
Local lTM76BUT := ExistBlock("TM76BUT")	   			// Ponto de entrada para inclusao de opcoes no menu acoes relacionadas da rotina
Local aButCust := {}								// Array com as opcoes customizadas do menu acoes relacionadas da rotina
Local aCposCust := {}

//-- Variaveis dos filtros dinamicos
Private cPanCliRem := Space(Len(DF1->DF1_CLIREM))
Private cPanLojRem := Space(Len(DF1->DF1_LOJREM))
Private cPanCliDes := Space(Len(DF1->DF1_CLIDES))
Private cPanLojDes := Space(Len(DF1->DF1_LOJDES))
Private cPanCliDev := Space(Len(DF1->DF1_CLIDEV))
Private cPanLojDev := Space(Len(DF1->DF1_LOJDEV))
Private dPanDatPrc := CToD("  /  /  ")
Private cPanStatus := Space(Len(DF0->DF0_STATUS))
Private cPanStacol := Space(Len(DF1->DF1_STACOL))
Private cPanFilOri := Space(Len(DF1->DF1_FILORI))

//-- Variaveis das operacoes
Private oPanelDown
Private oFolderOpe

//-- Variaveis dos agendamentos
Private oPanelMidd
Private oMarkAge

Private aMenu      := FwGetMnuAccess(__cUserId,43) // array do Menu do Usu·rio, utilizado para controle de acesso
Private aMnuUsr    :={} // array do Menu do Usu·rio, utilizado para controle de acesso
Private cCadastro  := STR0001 //--Painel de Agendamento
Private cFiltroIni := ""
Private cNumThread := StrZero(ThreadId(),20)
Private aPaineis   := {}
Private aRotinas   := MenuDef76()
Private aBotoes    := {}
Private aFilDin    := {}
Private aPanAgeTMS  := {}
Private aBrowseDF1 := {}
Private aBrowseOpe := {}
Private nFldr      := 1
Private lAltServ   := .F.

//Variaves Filtros
Private cStatusVge := ''

AjustaHlp()

If DF1->(FieldPos("DF1_MRKPAN")) > 0
	If !TmsCFec()
		Aviso(STR0001,STR0002,{"Ok"})//--"Atencao !"//--"O parametro MV_TMSCFEC nao esta habilitado para utilizacao da Carga Fechada."
		Return( .F. )
	EndIf
Else
	Return( .F. )		
EndIf	
For nCntFor1 := 1 To Len(aRotinas)
	Aadd(aFolderAge,aRotinas[nCntFor1,2])
Next nCntFor1 

aCbox2 := RetSx3Box( Posicione('SX3',2,'DF1_STACOL','X3CBox()'),,,Len(DF1->DF1_STACOL))
//Guarda todos Status do campo DF1_STACOL
For nCntFor1 := 1 To Len(aCbox2)
	Aadd(aStacol,aCbox2[nCntFor1,1])
Next nCntFor1

DEFINE MSDIALOG oDlgAge FROM 0,0 TO nHeight, nWidth TITLE cCadastro PIXEL of oMainWnd

	/////////////////////////////////////////////////////////////////////////////////
	//                              Monta objeto FWLayer                           //
	/////////////////////////////////////////////////////////////////////////////////
	oFWLayer := FWLayer():New()
	oFWLayer:Init(oDlgAge,.F.)

	nPercAge := (100 - nPercFil) / 2
	nPercOpe := 100 - nPercFil - nPercAge

	If !lFiltro
		oFWLayer:AddLine("LinFil",15)
		oFWLayer:addCollumn("ColFil",100,.T.,"LinFil")
		oFWLayer:addWindow("ColFil","JanFil","Filtro Din‚mico",100,.F.,.F.,{|| },"LinFil")
	
		oFWLayer:AddLine("LinAge",38)
		oFWLayer:AddLine("LinOpe",47)
	Else	
		oFWLayer:AddLine("LinFil",22)
		oFWLayer:addCollumn("ColFil",100,.T.,"LinFil")
		oFWLayer:addWindow("ColFil","JanFil","Filtro Din‚mico",100,.F.,.T.,{|| },"LinFil")
	
		oFWLayer:AddLine("LinAge",34)
		oFWLayer:AddLine("LinOpe",44)
	EndIf

	/////////////////////////////////////////////////////////////////////////////////
	//                            Monta Janela de Filtros                          //
	/////////////////////////////////////////////////////////////////////////////////
	oPanelUp := oFWLayer:GetWinPanel("ColFil",'JanFil',"LinFil")

	//-- Cria DigitaÁ„o dos Filtros
	//-- Codigo do Cliente Remetente
//	for
//	&("{|| array["+Str(nX)+"] }")
	@ 000,000 SAY RetTitle("DF1_CLIREM") SIZE 040,009 OF oPanelUp PIXEL
	@ 007,000 MSGET oCliRem VAR cPanCliRem PICTURE PesqPict("DF1","DF1_CLIREM") SIZE 040,009 VALID TMSF76Vld(,cPanCliRem) F3 "SA1" OF oPanelUp PIXEL
	//-- Loja do Cliente Remetente
	@ 000,041 SAY RetTitle("DF1_LOJREM") SIZE 040,009 OF oPanelUp PIXEL
	@ 007,041 MSGET oLojRem VAR cPanLojRem PICTURE PesqPict("DF1","DF1_LOJREM") SIZE 020,009 VALID TMSF76Vld(,cPanCliRem + cPanLojRem) OF oPanelUp PIXEL

	//-- Codigo do Cliente Destinatario
	@ 000,072 SAY RetTitle("DF1_CLIDES") SIZE 040,009 OF oPanelUp PIXEL
	@ 007,072 MSGET oCliDes VAR cPanCliDes PICTURE PesqPict("DF1","DF1_CLIDES") SIZE 040,009 VALID TMSF76Vld(,cPanCliDes) F3 "SA1" OF oPanelUp PIXEL
	//-- Loja do Cliente Destinatario
	@ 000,113 SAY RetTitle("DF1_LOJDES") SIZE 040,009 OF oPanelUp PIXEL
	@ 007,113 MSGET oLojDes VAR cPanLojDes PICTURE PesqPict("DF1","DF1_LOJDES") SIZE 020,009 VALID TMSF76Vld(,cPanCliDes + cPanLojDes) OF oPanelUp PIXEL

	//-- Codigo do Cliente Devedor
	@ 000,144 SAY RetTitle("DF1_CLIDEV") SIZE 040,009 OF oPanelUp PIXEL
	@ 007,144 MSGET oCliDev VAR cPanCliDev PICTURE PesqPict("DF1","DF1_CLIDEV") SIZE 040,009 VALID TMSF76Vld(,cPanCliDev) F3 "SA1" OF oPanelUp PIXEL
	//-- Loja do Cliente Devedor
	@ 000,185 SAY RetTitle("DF1_LOJDEV") SIZE 040,009 OF oPanelUp PIXEL
	@ 007,185 MSGET oLojDev VAR cPanLojDev PICTURE PesqPict("DF1","DF1_LOJDEV") SIZE 020,009 VALID TMSF76Vld(,cPanCliDev + cPanLojDev) OF oPanelUp PIXEL

	//-- Data de Previsao da Coleta
	@ 000,216 SAY RetTitle("DF1_DATPRC") SIZE 040,009 OF oPanelUp PIXEL
	@ 007,216 MSGET oDatPrc VAR dPanDatPrc PICTURE PesqPict("DF1","DF1_DATPRC") SIZE 050,009 VALID TMSF76Vld(,dPanDatPrc) OF oPanelUp PIXEL

	//-- Status da Coleta
	@ 000,276 SAY RetTitle("DF1_STACOL") SIZE 040,009 OF oPanelUp PIXEL
	@ 007,276 COMBOBOX oStaCol VAR cPanStacol ITEMS aStacol SIZE 060,009 PIXEL OF oPanelUp

	//-- Filial de Origem
	@ 000,336 SAY RetTitle("DF1_FILORI") SIZE 040,009 OF oPanelUp PIXEL
	@ 007,336 MSGET oFilOri VAR cPanFilOri PICTURE PesqPict("DF1","DF1_FILORI") SIZE 020,009 VALID TMSF76Vld(,cPanFilOri) F3 "DLB" OF oPanelUp PIXEL

	If ExistBlock("TMF76FIL")
		aCposCust := ExecBlock("TMF76FIL",.F.,.F.,{oPanelUp})
	EndIf
	
	//--+ Botao do Filtro
	@ 007,490 BUTTON oButtonFil PROMPT STR0007 SIZE 035, 010 OF oPanelUp PIXEL ACTION TMSF76Fil(.T.,.T.,aCposCust) //--"Filtrar"

	/////////////////////////////////////////////////////////////////////////////////
	//                     Limpa campo de controle de marcacao                     //
	/////////////////////////////////////////////////////////////////////////////////
	If lLimpou
		TMSF76Lim(cNumThread)
		lLimpou := .F.
	EndIf

	/////////////////////////////////////////////////////////////////////////////////
	//                         Monta Janela de Agendamentos                        //
	/////////////////////////////////////////////////////////////////////////////////
	oPanelMidd := oFWLayer:GetLinePanel("LinAge")

	If lPriAge
		TMSF76Fil(.F.,.T.)
		lPriAge := .F.
	EndIf

    //-- Ativa Browse dos Agendamentos
	oMarkAge := FWBrowse():New(oPanelMidd)

	oMarkAge:AddMarkColumns ({ || Iif(DF1_MRKPAN == cNumThread,'LBOK','LBNO')},;
							 { || TMSF76Mrk()},;
							 { || .F. })

	oMarkAge:SetDataQuery(.T.)
	oMarkAge:SetAlias(aBrowseDF1[1])
	oMarkAge:SetQuery(aBrowseDF1[3])
	oMarkAge:SetDescription(STR0008) //-"Agendamentos"
	oMarkAge:SetDoubleClick({ || TMSF76Mrk()})

	aColunas := {}
	For nCntFor1 := 1 To Len(aBrowseDF1[2])
		oColumn := FWBrwColumn():New()

		oColumn:SetType(aBrowseDF1[2,nCntFor1,3])
		oColumn:SetTitle(aBrowseDF1[2,nCntFor1,2])
		oColumn:SetSize(aBrowseDF1[2,nCntFor1,4])
		oColumn:SetDecimal(aBrowseDF1[2,nCntFor1,5])
		oColumn:SetPicture(aBrowseDF1[2,nCntFor1,6])
		oColumn:SetOptions(aBrowseDF1[2,nCntFor1,7])
		If aBrowseDF1[2,nCntFor1,3] == "D"
			oColumn:SetData(&('{ || DToC(SToD(' + aBrowseDF1[2,nCntFor1,1] + ')) }'))
		ElseIf !Empty(aBrowseDF1[2,nCntFor1,6])//--Se a Picture nao estiver vazia utiliza o Transform
			oColumn:SetData(&('{ || Transform(' + aBrowseDF1[2,nCntFor1,1] + ',X3Picture("' + aBrowseDF1[2,nCntFor1,1] + '")' + ')}'))
		Else				
			oColumn:SetData(&('{ || ' + aBrowseDF1[2,nCntFor1,1] + ' }'))
		EndIf
		aAdd(aColunas,oColumn)
	Next nCntFor1

	oMarkAge:SetColumns(aColunas)

	oMarkAge:Activate()

	//-- Cria Botoes do Agendamento
	@ 007,550 BUTTON oButtonAtu PROMPT STR0009 SIZE 030, 010 OF oPanelUp PIXEL ACTION TMSF76Age(.T.,.T.,.F.,,) //--"Atualiza"

	/////////////////////////////////////////////////////////////////////////////////
	//                           Monta Janela de OperaÁıes                         //
	/////////////////////////////////////////////////////////////////////////////////
	oPanelDown := oFWLayer:GetLinePanel("LinOpe")

	oFolderOpe := TFolder():New(0,0,aFolderAge,aFolderAge,oPanelDown,,,,.T.,.F.,oPanelDown:nRight/2,oPanelDown:nBottom/2 - 20)
	oFolderOpe:bSetOption:={|n|nFldr:=n,TMSF76Fldr()}
	If lPriOpe
		TMSF76Age(.F.,.T.,.F.,,)
		lPriOpe := .F.
	EndIf

    //-- Ativa Browse das Operacoes
	For nCntFor1 := 1 To Len(aRotinas)
		@ 000, 000 MSPANEL aPaineis[nCntFor1,1] SIZE oFolderOpe:nRight/2,oFolderOpe:nBottom/2 - 34 OF oFolderOpe:aDialogs[nCntFor1]

		aPaineis[nCntFor1,2] := FWBrowse():New(aPaineis[nCntFor1,1])
		
		aPaineis[nCntFor1,2]:lLDblClick := .F.
		
		aPaineis[nCntFor1,2]:SetDataQuery(.T.)
		aPaineis[nCntFor1,2]:SetAlias(aBrowseOpe[nCntFor1,1])
		aPaineis[nCntFor1,2]:SetQuery(aBrowseOpe[nCntFor1,3])
		aPaineis[nCntFor1,2]:SetDescription(STR0010)//--"OperaÁıes"
		

		aColunas := {}
		For nCntFor2 := 1 To Len(aBrowseOpe[nCntFor1,2])
			oColumn := FWBrwColumn():New()
			If ( aBrowseOpe[nCntFor1,2,nCntFor2,2] == 'LEGENDA' )
				If Empty(cNomeCampo)
					cNomeCampo := aBrowseOpe[nCntFor1,2,nCntFor2,1]
				EndIf	                      				
				oColumn:SetPicture("@BMP")
				oColumn:SetImage(.T.)      
				oColumn:SetTitle(" ")
			Else
				oColumn:SetTitle(aBrowseOpe[nCntFor1,2,nCntFor2,2])
				oColumn:SetType(aBrowseOpe[nCntFor1,2,nCntFor2,3])
			EndIf	                                               
			If aBrowseOpe[nCntFor1,2,nCntFor2,1] == 'DTC_FILORI' 
				cFilOriDTC := &('{ || ' + aBrowseOpe[nCntFor1,2,nCntFor2,1] + ' }' )
			ElseIf aBrowseOpe[nCntFor1,2,nCntFor2,1] == 'DTC_LOTNFC' 
				cLotNfcDTC := &('{ || ' + aBrowseOpe[nCntFor1,2,nCntFor2,1] + ' }' )				
			ElseIf aBrowseOpe[nCntFor1,2,nCntFor2,1] == 'DT6_FILDOC'
				cFilDocDT6 := &('{ || ' + aBrowseOpe[nCntFor1,2,nCntFor2,1] + ' }' )				
			ElseIf aBrowseOpe[nCntFor1,2,nCntFor2,1] == 'DT6_DOC'
				cDocDT6 	  := &('{ || ' + aBrowseOpe[nCntFor1,2,nCntFor2,1] + ' }' )
			ElseIf aBrowseOpe[nCntFor1,2,nCntFor2,1] == 'DT6_SERIE'
				cSerieDT6  := &('{ || ' + aBrowseOpe[nCntFor1,2,nCntFor2,1] + ' }' )
			ElseIf 	aBrowseOpe[nCntFor1,2,nCntFor2,1] == 'E1_VALOR'
				nValorSE1  := 	&('{ || ' + aBrowseOpe[nCntFor1,2,nCntFor2,1] + ' }')
			ElseIf	aBrowseOpe[nCntFor1,2,nCntFor2,1] == 'E1_SALDO'               
				nSaldoSE1  := 	&('{ || ' + aBrowseOpe[nCntFor1,2,nCntFor2,1] + ' }')
			ElseIf aBrowseOpe[nCntFor1,2,nCntFor2,1] == 'E1_SITUACA'               
				cSitSE1	  := &('{ || ' + aBrowseOpe[nCntFor1,2,nCntFor2,1] + ' }')
			EndIf	                        
			oColumn:SetSize(aBrowseOpe[nCntFor1,2,nCntFor2,4])
			oColumn:SetDecimal(aBrowseOpe[nCntFor1,2,nCntFor2,5])
			oColumn:SetPicture(aBrowseOpe[nCntFor1,2,nCntFor2,6])
			oColumn:SetOptions(aBrowseOpe[nCntFor1,2,nCntFor2,7])
			If aBrowseOpe[nCntFor1,2,nCntFor2,3] == "D"
				oColumn:SetData(&('{ || DToC(SToD(' + aBrowseOpe[nCntFor1,2,nCntFor2,1] + ')) }' ) )
			ElseIf ( aBrowseOpe[nCntFor1,2,nCntFor2,2] == 'LEGENDA' )
				If aBrowseOpe[nCntFor1,2,nCntFor2,1] == 'DTC_STATUS' 
					oColumn:SetData(&('{ ||TMSAF76Leg() }' ) )
				Else
					oColumn:SetData(&('{ ||TMSAF76Leg( ' + aBrowseOpe[nCntFor1,2,nCntFor2,1] +') }' ) )
				EndIf	
			ElseIf !Empty(aBrowseOpe[nCntFor1,2,nCntFor2,1])
				oColumn:SetData(&('{ || Transform(' + aBrowseOpe[nCntFor1,2,nCntFor2,1] + ',X3Picture("' + aBrowseOpe[nCntFor1,2,nCntFor2,1] + '")' + ')}'))
			
			Else
				oColumn:SetData(&('{ || ' + aBrowseOpe[nCntFor1,2,nCntFor2,1] + ' }' ) )	
			EndIf
			aAdd(aColunas,oColumn)
		Next nCntFor2

		aPaineis[nCntFor1,2]:SetColumns(aColunas)

		aPaineis[nCntFor1,2]:Activate()
		nContBtn := 0
		//-- Cria Botoes de cada Rotina
		For nCntFor2 := 1 To Len(aRotinas[nCntFor1,3])    		
			If IsAutUsr(2,,nCntFor1,nCntFor2)
				nContBTn ++
			Else 
				aPaineis[nCntFor1,3,nCntFor2]:BAction := {|| Help('',1,'SEMPERM',,,03,00)}
			EndIf
			If nHeight-(nHeight*0.31) > (nCntFor2 - 1) * 42
				TBrowseButton():New(oFolderOpe:nBottom/2 - 32,(nCntFor2 - 1) * 42,aRotinas[nCntFor1,3,nCntFor2,1],oFolderOpe:aDialogs[nCntFor1],	&("{|| TMSF76Act(" + Strzero(nCntFor1,2) + "," + Strzero(nCntFor2,2)  + "," + ","+ "," + StrZero(oFolderOpe:nBottom*2 - 200,4) + "," + StrZero((nCntFor2 - 1,4) * 170,4) + ")}"),040,10,,/*oPanel:oFont*/,.F.,.T.,.F.,,.F.,,,)
			Else
				nCntNewLin ++
				TBrowseButton():New(oFolderOpe:nBottom/2 - 21,(nCntNewLin - 1)*42,aRotinas[nCntFor1,3,nCntFor2,1],oFolderOpe:aDialogs[nCntFor1],	&("{|| TMSF76Act(" + Strzero(nCntFor1,2) + "," + Strzero(nCntFor2,2)  + "," + ","+ "," + StrZero(oFolderOpe:nBottom*2 - 200,4) + "," + StrZero((nCntFor2 - 1,4) * 170,4) + ")}"),040,10,,/*oPanel:oFont*/,.F.,.T.,.F.,,.F.,,,)
			EndIf	

		Next nCntFor2
	Next nCntFor1

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥Ponto de entrada para inclusao de opcoes customizadas no≥
//≥menu acoes relacionadas da rotina.                      ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
If lTM76BUT
	aButCust := ExecBlock("TM76BUT", .F., .F.)
	If LEN(aButCust) > 0
		For nCnt := 1 To LEN(aButCust)
			aAdd(aButtons, aButCust[nCnt])
		Next nCnt
	Endif
Endif

ACTIVATE MSDIALOG oDlgAge ON INIT EnchoiceBar(oDlgAge,{|| (nOpca:= 1, oDlgAge:End()) }, {|| oDlgAge:End() },, aButtons )

//-- Limpa campo de controle de marcacao
TMSF76Lim(cNumThread)

//--Limpa Variaveis Est·ticas                               
cNomeCampo := ""
cFilOriDTC := ""
cLotNfcDTC := ""
cFilDocDT6 := ""
cDocDT6    := ""
cSerieDT6  := ""             
nValorSE1  := 0 
nSaldoSE1  := 0
cSitSE1	  := ""

Return

/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥FunáÑo    ≥ TMSF76Act ≥ Autor ≥ Valdemar Roberto    ≥ Data ≥ 05/11/12  ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥DescriáÑo ≥ Validacoes                                                 ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Sintaxe   ≥ TMSF76Act                                                  ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥ Uso      ≥ TMSAF76                                                    ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/

Function TMSF76Act(nFolder,nBotao,xFuncao,nOpcx,nLinBtn,nColBtn)
Local cFonte  := aRotinas[nFolder,4]

DEFAULT xFuncao := aRotinas[nFolder,3,nBotao,2]
DEFAULT nOpcx   := nBotao                         
DEFAULT nLinBtn := 0
DEFAULT nColBtn := 0


If IsInCallStack('TMSF76Age') .or. IsInCallStack('TMSF76Fil')
	Return
EndIf
If ValType(xFuncao) == "A"
	TMSF76Sub(cFonte,xFuncao,nOpcx,nFolder,nBotao,nLinBtn,nColBtn)
Else
	TMSF76Exe(cFonte,xFuncao,nOpcx,nFolder,nBotao)
EndIf

Return

/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥FunáÑo    ≥ TMSF76Sub ≥ Autor ≥ Valdemar Roberto    ≥ Data ≥ 05/11/12  ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥DescriáÑo ≥ Exibe Sub-Menu                                             ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Sintaxe   ≥ TMSF76Sub                                                  ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥ Uso      ≥ TMSAF76                                                    ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/

Function TMSF76Sub(cFonte,xFuncao,nOpcx,nFolder,nBotao,nLinBtn,nColBtn)
Local nCntFor1 := 0
Local cLinha   := ""
Local oMenu

MENU oMenu POPUP
	For nCntFor1 := 1 To Len(xFuncao)
		cLinha := "{|oMenuItem| TMSF76Act(" + Strzero(nFolder,2) + "," + StrZero(nCntFor1,2) + "," + "xFuncao[" + StrZero(nCntFor1,2) + ",2]," + StrZero(nOpcx,2) + "," + StrZero(nLinBtn,4) + "," + StrZero(nColBtn,4) +")}"
		MENUITEM xFuncao[nCntFor1,1]
		oMenu:aItems[nCntFor1]:BAction := &(cLinha)
	Next nCntFor1
ENDMENU
                

oMenu:Activate(nLinBtn,nColBtn)

Return

/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥FunáÑo    ≥ TMSF76Exe ≥ Autor ≥ Valdemar Roberto    ≥ Data ≥ 05/11/12  ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥DescriáÑo ≥ Executa fonte                                              ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Sintaxe   ≥ TMSF76Ext                                                  ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥ Uso      ≥ TMSAF76                                                    ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/

Function TMSF76Exe(cFonte,xFuncao,nOpcx,nFolder,nBotao,nRadioMod,nRadioSer,nRadioTip,lTela)
Local aAreas     := {DUL->(GetArea()),DT5->(GetArea()),DF0->(GetArea()),DF1->(GetArea()),DTP->(GetArea()),DTC->(GetArea()),DUD->(GetArea()),SA1->(GetArea()),GetArea()}
Local aRet      := {}
Local nPos      := 0
Local lRet      := .F.
Local lCont     := .T.
Local cViagens  := ""
Local oDlgVia
Local oPanelMod
Local oPanelSer
Local oPanelTip    
Local cFunName  := "TMFSA76"
Local aAgend	 := {}

Private aVetReg 	:= {}
Private cRotAut 	:= ""
Private nKmVia  	:= 0

Private aFreVgeItC  := {} //Variavel usada nos fontes TMSA200/TMSA140/TMSA141
Private aContrItC   := {} //Variavel usada nos fontes TMSA200/TMSA140/TMSA141
Private aRetItC     := {} //Variavel usada no fonte TMSA200.
Private cSeqEnd     := "000"

DEFAULT nRadioMod := 2
DEFAULT nRadioSer := 1
DEFAULT nRadioTip := 1
DEFAULT lTela     := .T.
DEFAULT xFuncao   := aRotinas[nFolder,3,nBotao,2]
DEFAULT nOpcx     := nBotao

INCLUI := (nOpcx == 3)
ALTERA := (nOpcx == 4)

AEval(aAreas,{|x,y| RestArea(x) })

If AllTrim(Upper(cFonte)) == "TMSA144B"	

	If lTela                                                                            
		aRet := TMSF76Age(.F.,.F.,.T.)
		aRet[1] := StrTran(aRet[1],"'","")
		aRet[2] := StrTran(aRet[2],"'","")
		If !("," $ aRet[1])
			If Empty(aRet[1]) .Or. Empty(aRet[2])
				Help('',1,'TMSAF7603',,,03,00) //--N„o existe agendamento selecionado!//Para executar essa operaÁ„o selecione um agendamento.
				Return Nil
			EndIf	
		EndIf	
	EndIf



	If nOpcx == 3 .And. lTela
		DEFINE MSDIALOG oDlgVia TITLE STR0011 FROM 0,0 TO 320,300 PIXEL //--"Selecione o Tipo da Viagem"

			@ 001,001 MSPANEL oPanelMod OF oDlgVia SIZE 140,040
			@ 001,001 TO 035,140 LABEL STR0012 PIXEL OF oPanelMod //--"Modelo da Viagem"
			@ 010,004 Radio nRadioMod Items STR0013,STR0014 Size 040,012 PIXEL OF oPanelMod //--"Modelo 1"//--"Modelo 2"

			@ 040,001 MSPANEL oPanelSer OF oDlgVia SIZE 140,050
	 		@ 001,001 TO 045,140 LABEL STR0015 PIXEL OF oPanelSer //--"Tipo de Viagem"
			@ 010,004 Radio nRadioSer Items STR0016,STR0017,STR0018 Size 040,012 PIXEL OF oPanelSer //--"Coleta"//--"Transporte"//--"Entrega"

			@ 090,001 MSPANEL oPanelTip OF oDlgVia SIZE 140,055
	 		@ 001,001 TO 050,140 LABEL STR0019 PIXEL OF oPanelTip //--"Tipo de Transporte"
			@ 010,004 Radio nRadioTip Items STR0020,STR0021,STR0022,STR0023 Size 042,012 PIXEL OF oPanelTip //--"Rodoviario"//--"Aereo"//--"Fluvial"//--"Internacional"

			DEFINE SBUTTON FROM 145,080 TYPE 1 ENABLE OF oDlgVia PIXEL ACTION (lRet := .T.,oDlgVia:End())
			DEFINE SBUTTON FROM 145,110 TYPE 2 ENABLE OF oDlgVia PIXEL ACTION (lRet := .F.,oDlgVia:End())

		ACTIVATE MSDIALOG oDlgVia CENTERED
	Else
		lRet      := .T.
		nRadioMod := 2
		If (aBrowseOpe[nFolder,1])->REGIST > 0
			&(aRotinas[nFolder,1])->(DbGoTo((aBrowseOpe[nFolder,1])->REGIST))
		EndIf
		If lTela
			nRadioSer := Val(DTQ->DTQ_SERTMS)
			nRadioTip := Val(DTQ->DTQ_TIPTRA)
		Else
			nRadioSer := Val(M->DTC_SERTMS)
			nRadioTip := Val(M->DTC_TIPTRA)
		EndIf
	EndIf

	If lRet
		cViagens := "/111TMSA141A/121TMSA140A/131TMSA141C/112TMSA141B/122TMSA140B/132TMSA141D/123TMSA140C/133TMSA141E/124TMSA140D"
		cViagens += "/211TMSA144A/221TMSA144B/231TMSA144D/212TMSA144E/222TMSA144C/232TMSA144F/223TMSA144G/233TMSA144H/224TMSA144I"		
		If (nPos := At("/" + StrZero(nRadioMod,1) + StrZero(nRadioSer,1) + StrZero(nRadioTip,1),cViagens)) > 0
			cFonte := SubStr(cViagens,nPos + 4,7) + "('" + StrZero(nRadioSer,1) + "','" + StrZero(nRadioTip,1) + "',," + StrZero(nOpcx,2) + ")"
			If nOpcx == 3
				//-- Busca os agendamentos marcados
				If lTela //-- Traz da tela do painel
					aRet := TMSF76Age(.F.,.F.,.T.,StrZero(nRadioSer,1),StrZero(nRadioTip,1))
				Else //-- Traz o agendamento utilizado digitacao da nota, com opcao de calculo automatico do lote, e da abertura automatica de viagem
					DUD->(DbSetOrder(1))
					DUD->(DbSeek(xFilial("DUD") + DT6->(DT6_FILDOC + DT6_DOC + DT6_SERIE)))
					aRet:= {DF1->DF1_NUMAGE,DF1->DF1_ITEAGE,{DUD->(Recno())}}
				EndIf              
				aVetReg := Aclone(aRet[3])
				
				//-- Valida registros que serao inseridos na viagem
				If lCont
					If !Empty(aRet)
						lCont := TMSF76Via(Aclone(aRet),StrZero(nRadioSer,1),StrZero(nRadioTip,1),nFolder,@cRotAut,@nKmVia)
					EndIf         
					If nRadioMod == 1 .And. (nRadioSer == 1 .Or. nRadioSer == 3) 
						cFunName := "TMSA141"
					ElseIf nRadioMod == 1 .And. nRadioSer == 2
						cFunName := "TMSA140"
					ElseIf nRadioMod == 2
						cFunName := "TMSA144"
					EndIf
				EndIf
			Else
				If (aPaineis[nFolder,2]:cAlias)->(Eof())
					Aviso(STR0003,STR0004,{"Ok"}) //--"Atencao !"//--"N„o existem registros no Grid."
					lCont := .F.
				EndIf	
			EndIf

			If lCont
				If (aBrowseOpe[nFolder,1])->REGIST > 0
					&(aRotinas[nFolder,1])->(DbGoTo((aBrowseOpe[nFolder,1])->REGIST))
				EndIf

				aPanAgeTMS    := Array(3)
				aPanAgeTMS[1] := SubStr(cViagens,nPos + 4,7)
				aPanAgeTMS[2] := xFuncao
				If At("(",aPanAgeTMS[2]) == 0
					aPanAgeTMS[2] := aPanAgeTMS[2] + "()"
				EndIf
				SetFunName(cFunName)
				&(cFonte)
			EndIf

		EndIf
	EndIf
Else
	If At("(",cFonte) == 0
		aPanAgeTMS    := Array(7)
		lCont        := .T.
		aPanAgeTMS[1] := aRotinas[nFolder,1]
		aPanAgeTMS[2] := Iif(nOpcx == 3,0,(aBrowseOpe[nFolder,1])->REGIST)
		aPanAgeTMS[3] := nOpcx
		aPanAgeTMS[6] := xFuncao
		aPanAgeTMS[7] := {{},{},{}}
		//-- Busca os agendamentos marcados
		If lTela //-- Traz da tela do painel
			aRet := TMSF76Age(.F.,.F.,.F.,,)
			If !Empty(aRet).and.!Empty(aRet[1]) .And. !Empty(aRet[2]) .and. !("," $ aRet[1])
				aRet[1] := StrTran(aRet[1],"'","")
				aRet[2] := StrTran(aRet[2],"'","")
				DF1->(DbSetOrder(1))
				DF1->(DbSeek(xFilial("DF1") + aRet[1] + aRet[2]))
			Endif
		EndIf

		If nOpcx == 3     
			If !Empty(aRet)
				aRet[1] := StrTran(aRet[1],"'","")
				aRet[2] := StrTran(aRet[2],"'","")
				If "," $ aRet[1] ;
				   .AND. (aRotinas[nFolder,1] != "DTY") ; //seleÁ„o de agendamentos n„o interfere na geraÁ„o da carta frete
				   .AND. (aRotinas[nFolder,1] != "DTP") ; //seleÁ„o de agendamentos n„o interfere no estorno do calculo do frete
				   .AND. (aRotinas[nFolder,1] != "DUA") ; //seleÁ„o de agendamentos n„o interfere no estorno do calculo do frete
				   .AND. (aRotinas[nFolder,1] != "DF0")   //seleÁ„o de agendamentos n„o interfere na geraÁ„o do agendamento.
					Help('',1,'TMSAF7602',,,03,00)			//--"Somente um agendamento poder· ser selecionado."
					lCont := .F.
				ElseIf !Empty(aRet[1]) .And. !Empty(aRet[2])
 					DF1->(DbSetOrder(1))
					DF1->(DbSeek(xFilial("DF1") + aRet[1] + aRet[2]))
					aPanAgeTMS[4] := aRet[1]
					aPanAgeTMS[5] := aRet[2]
				ElseIf !cFonte $ ('TMSA050|TMSAF05')
					Help('',1,'TMSAF7603',,,03,00) //--N„o existe agendamento selecionado!//Para executar essa operaÁ„o selecione um agendamento.
					lCont := .F.
				EndIf  
				//Verifica se a operaÁ„o escolhida pode ser executada
				If lCont 
					lCont := TMSF76ChkF(cFonte)
				EndIf
			EndIf
		Else
			If (aPaineis[nFolder,2]:cAlias)->(Eof())
				Help('',1,'TMSAF7604',,,03,00) //"N„o existem registros no Grid."
				lCont := .F.
			EndIf
		EndIf
		cFonte := cFonte + "()"

	EndIf

	If lCont
		If (aBrowseOpe[nFolder,1])->REGIST > 0
			&(aRotinas[nFolder,1])->(DbGoTo((aBrowseOpe[nFolder,1])->REGIST))
		EndIf
		SetFunName(Substr(cFonte,1,At("(",cFonte)-1))
		&(cFonte)

		SetFunName("TMSAF76")
	EndIf

EndIf

//-- Refaz Browses
TMSF76Fil(.T.,.F.)

AEval(aAreas,{|x,y| RestArea(x) })

Return

/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥FunáÑo    ≥ TMSF76Via ≥ Autor ≥ Valdemar Roberto    ≥ Data ≥ 13/03/13  ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥DescriáÑo ≥ Valida agendamentos da viagem                              ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Sintaxe   ≥ TMSF76Via                                                  ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥ Uso      ≥ TMSAF76                                                    ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/

Function TMSF76Via(aAgendas,cSerTms,cTipTra,nFolder,cRota,nKmViag)
Local aAreas     := {DUL->(GetArea()),DT5->(GetArea()),DF0->(GetArea()),DF1->(GetArea()),DTP->(GetArea()),DTC->(GetArea()),DUD->(GetArea()),SA1->(GetArea()),GetArea()}
Local aVetAge    := {}
Local aVetIte    := {}
Local aPenSol    := {}
Local aPenNFc    := {}
Local aPenCal    := {}
Local aMsgErr    := {}
Local aVetRota   := {}
Local aContrato  := {}
Local aVetDF1    := {}
Local aRet       := {}
Local aVetChk    := {}
Local aVetWrk    := {}
Local aVetCal    := {}
Local aVetTroca  := {{},{},{}}
Local nCntFor1   := 0
Local nQtdNFc    := 0
Local nRegDTP    := 0
Local nKmTrecho  := 0
Local nKmUser    := 0
Local lRet       := .T.
Local lIncBak    := .T.
Local lAltBak    := .T.
Local lTemEnd    := .T.
Local lCont      := .T.
Local cLotAnt    := ""
Local cFilOri    := ""
Local cLotNFc    := ""
Local cQuery     := ""
Local cAliasDTC  := ""
Local cAliasDT6  := ""
Local cCriRat    := ""
Local cSubCri    := ""
Local cTabFre    := ""
Local cTipTab    := ""
Local cStrWrk    := ""
Local cDeCodCli  := ""
Local cDeLojCli  := ""
Local cAteCodCli := ""
Local cAteLojCli := ""

Private aPanAgeTMS   := Array(7)

cStrWrk := StrTran(aAgendas[1],"'","")
aVetAge := StrTokArr(cStrWrk,",")
cStrWrk := StrTran(aAgendas[2],"'","")
aVetIte := StrTokArr(cStrWrk,",")

SA1->(DbSetOrder(1))
DUL->(DbSetOrder(2))
DT5->(DbSetOrder(1))
DF0->(DbSetOrder(1))
DF1->(DbSetOrder(1))
DTC->(DbSetOrder(8))
DUD->(DbSetOrder(1))

lCont := .T.
//If lRet
	For nCntFor1 := 1 To Len(aVetAge)
		If cSerTms == "1" //-- Coleta
			If DF1->(DbSeek(xFilial("DF1") + aVetAge[nCntFor1] + aVetIte[nCntFor1]))
				If Empty(DF1->DF1_DOC)
					AAdd(aMsgErr,{STR0024 + DF1->DF1_NUMAGE + "/" + DF1->DF1_ITEAGE + STR0025,"00",""})//--Agendamento //--" ainda n„o possui solicitaÁ„o de coleta gerada."
					Aadd(aPenSol,{DF1->DF1_NUMAGE,DF1->DF1_ITEAGE,DF1->(Recno())}) //-- Agendamento pendente para ser confirmado
				Else
					If DTC->(DbSeek(xFilial("DTC") + DF1->(DF1_FILDOC + DF1_DOC)))
  						AAdd(aMsgErr,{STR0026 + DF1->DF1_FILDOC + "/" + DF1->DF1_DOC + STR0027 + DTC->DTC_CLIREM + "/" + DTC->DTC_LOJREM + " - " + DTC->DTC_NUMNFC + "/" + DTC->DTC_SERNFC + ".","00",""}) //--"SolicitaÁ„o de coleta " //--" j· est· vinculada ‡ nota "
						lCont := .F.
	  				Else
						If !TMSF76DUD(DF1->DF1_FILDOC,DF1->DF1_DOC,DF1->DF1_SERIE,cTipTra,cSerTMS)
							AAdd(aMsgErr,{STR0028 + DF1->DF1_FILDOC + "/" + DF1->DF1_DOC + STR0029,"00",""}) //--"Movimento da solicitaÁ„o de coleta "//--"/COL n„o foi encontrado."
							lCont := .F.						
						EndIf
					EndIf
				EndIf
			EndIf
		Else //-- Transferencia ou entrega
			If DF1->(DbSeek(xFilial("DF1") + aVetAge[nCntFor1] + aVetIte[nCntFor1]))
				If Empty(DF1->DF1_DOC)
					AAdd(aMsgErr,{STR0024 +": " + DF1->DF1_NUMAGE + "/" + DF1->DF1_ITEAGE + STR0025,"00",""}) //--Agendamento //--" ainda n„o possui solicitaÁ„o de coleta gerada."
					Aadd(aPenSol,{DF1->DF1_NUMAGE,DF1->DF1_ITEAGE,DF1->(Recno())}) //-- Agendamento pendente para ser confirmado
					Aadd(aPenNFc,{DF1->DF1_NUMAGE,DF1->DF1_ITEAGE,DF1->(Recno())}) //-- Agendamento e NFc ainda nao vinculados
				Else
					If !FindFunction("TmsPsqDY4") .Or. !TmsPsqDY4(DF1->(DF1_FILDOC),DF1->(DF1_DOC),DF1->DF1_SERIE )
						If !DTC->(DbSeek(xFilial("DTC") + DF1->(DF1_FILDOC + DF1_DOC)))
							AAdd(aMsgErr,{STR0026 + DF1->DF1_FILDOC + "/" + DF1->DF1_DOC + STR0030,"00",""}) //--"SolicitaÁ„o de coleta "//--"/COL n„o se encontra vinculada a nenhuma nota."
							Aadd(aPenNFc,{DF1->DF1_NUMAGE,DF1->DF1_ITEAGE,DF1->(Recno())}) //-- Agendamento e NFc ainda nao vinculados
						Else
							aContrato := TMSContrat(DTC->DTC_CLIDEV,DTC->DTC_LOJDEV,,,.F.,DTC->DTC_TIPFRE)
							If Empty(DTC->DTC_DOC)
								AAdd(aMsgErr,{STR0031 + DTC->DTC_CLIREM + "/" + DTC->DTC_LOJREM + " - " + DTC->DTC_NUMNFC + "/" + DTC->DTC_SERNFC + STR0032,"00",""}) //--"Nota fiscal "//--"n„o est· calculada."
								Aadd(aPenCal,{DTC->DTC_FILORI,DTC->DTC_LOTNFC})
							Else  
								//Se existe viagem verifica se a mesma n„o est· encerrada!
								If !TMSF76DUD(DTC->DTC_FILDOC,DTC->DTC_DOC,DTC->DTC_SERIE,cTipTra,cSerTMS)								
									AAdd(aMsgErr,{STR0033 + Iif(cSerTms=='2',STR0017,STR0018) + STR0034,"00",""})//--"J· existe uma viagem de: "//--Transporte//--Entrega//--"para este agendamento."
									lCont := .F.														
								EndIf
							EndIf
						EndIf
					Else
						DbSelectArea("DY4")
						If !DY4->(DbSeek(xFilial("DY4") + DF1->(DF1_FILDOC + DF1_DOC + DF1_SERIE)))
							AAdd(aMsgErr,{STR0026 + DF1->DF1_FILDOC + "/" + DF1->DF1_DOC + STR0025,"00",""}) //--"SolicitaÁ„o de coleta "//--"/COL n„o se encontra vinculada a nenhuma nota."
							Aadd(aPenNFc,{DF1->DF1_NUMAGE,DF1->DF1_ITEAGE,DF1->(Recno())}) //-- Agendamento e NFc ainda nao vinculados
						Else
							DbSelectArea("DTC")
							DbSetOrder(2) //Filial + Doc.Cliente + Serie Dc.Cli + Remetente + Loja Remet. + Cod. Produto + Fil.Ori. + Lote Nf
							If DTC->(MsSeek(xFilial("DTC")+DY4->DY4_NUMNFC+DY4->DY4_SERNFC+DY4->DY4_CLIREM+DY4->DY4_LOJREM+DY4->DY4_CODPRO+DY4->DY4_FILORI+DY4->DY4_LOTNFC))
								aContrato := TMSContrat(DTC->DTC_CLIDEV,DTC->DTC_LOJDEV,,,.F.,DTC->DTC_TIPFRE)
								If Empty(DTC->DTC_DOC)
									AAdd(aMsgErr,{STR0031 + DTC->DTC_CLIREM + "/" + DTC->DTC_LOJREM + " - " + DTC->DTC_NUMNFC + "/" + DTC->DTC_SERNFC + STR0032,"00",""}) //--"Nota fiscal "//--"n„o est· calculada."
									Aadd(aPenCal,{DTC->DTC_FILORI,DTC->DTC_LOTNFC})
								Else  
									//Se existe viagem verifica se a mesma n„o est· encerrada!
									If !TMSF76DUD(DTC->DTC_FILDOC,DTC->DTC_DOC,DTC->DTC_SERIE,cTipTra,cSerTMS)								
										AAdd(aMsgErr,{STR0033 + Iif(cSerTms=='2',STR0017,STR0018) + STR0034,"00",""})//--"J· existe uma viagem de: "//--Transporte//--Entrega//--"para este agendamento."
										lCont := .F.														
									EndIf
								EndIf
							Endif	
						EndIf	
					Endif
				EndIf
			EndIf
		EndIf
	Next nCntFor1

	If !Empty(aMsgErr)
		If lCont
			AAdd(aMsgErr,{STR0035,"00",""}) //--"Confirma a continuaÁ„o do processo?"
		Else
			AAdd(aMsgErr,{STR0036,"00",""}) //--"O Processo n„o pode ser continuado!"
		EndIf
		If !TmsMsgErr(aMsgErr) .Or. !lCont
			lRet := .F.
		Else
			DUD->(DbSetOrder(1))

			//-- Confirma agendamento gerando coleta
			For nCntFor1 := 1 To Len(aPenSol)
				aPanAgeTMS    := Array(7)

				DF1->(DbGoTo(aPenSol[nCntFor1,3]))
				RecLock("DF1",.F.)
				DF1->DF1_STACOL := StrZero(2,Len(DF1->DF1_STACOL))
				DF1->(MsUnlock())

				If DF0->(DbSeek(xFilial("DF0") + DF1->DF1_NUMAGE))
					RecLock("DF0",.F.)
					DF0->DF0_STATUS := StrZero(2,Len(DF0->DF0_STATUS))
					DF0->(MsUnlock())
				Else
					Exit
				EndIf

				aPanAgeTMS[1] := "DF0"
				aPanAgeTMS[2] := aPenSol[nCntFor1,3]
				aPanAgeTMS[3] := 6
				aPanAgeTMS[6] := "TMSF05Mnt"
				aPanAgeTMS[7] := {{},{},{}}

				lIncBak := INCLUI
				lAltBak := ALTERA

				INCLUI  := .F.
				ALTERA  := .F.

				TMSAF05()

				INCLUI := lIncBak
				ALTERA := lAltBak

				If !DUD->(DbSeek(xFilial("DUD") + DF1->(DF1_FILDOC + DF1_DOC) + "COL"))
					Aadd(aVetReg,DUD->(Recno()))
				EndIF
				
			Next nCntFor1

			//-- Digita notas
			For nCntFor1 := 1 To Len(aPenNFc)
				aPanAgeTMS    := Array(7)

				DF1->(DbGoTo(aPenNFc[nCntFor1,3]))

				aPanAgeTMS[1] := "DTC"
				aPanAgeTMS[2] := 0
				aPanAgeTMS[3] := 3
				aPanAgeTMS[4] := aPenNFC[nCntFor1,1]
				aPanAgeTMS[5] := aPenNFC[nCntFor1,2]
				aPanAgeTMS[6] := "TMSA050Mnt"
				aPanAgeTMS[7] := Aclone(aVetTroca)
				TMSA050()
				
				If !FindFunction("TmsPsqDY4") .Or. !TmsPsqDY4(DF1->(DF1_FILDOC), DF1->DF1_DOC, DF1->DF1_SERIE)
					DTC->(DbSetOrder(8))
					If DTC->(DbSeek(xFilial("DTC") + DF1->(DF1_FILDOC + DF1_DOC)))
						Aadd(aPenCal,{DTC->DTC_FILORI,DTC->DTC_LOTNFC})
					EndIf
				Else
					DbSelectArea("DY4")
					DY4->(DbSetOrder(1)) //Filial + Fil.Docto. + No.Docto. + Serie Docto. + Doc.Cliente + Serie Dc.Cli + Produto
					If DY4->( dbSeek( FwxFilial("DY4")+ DF1->(DF1_FILDOC + DF1_DOC + DF1_SERIE) ) )					
						Aadd(aPenCal,{DY4->DY4_FILORI,DY4->DY4_LOTNFC})
					EndIf
				Endif
				
			Next nCntFor1

			//-- Ajusta lotes
			If !Empty(aPenCal)
				dbSelectArea("DTP")
				dbSetOrder(2)
				If DTP->(MsSeek(xFilial("DTP")+aPenCal[1,1]+aPenCal[1,2]))
					nRegDTP := DTP->(Recno())
					cFilOri := DTP->DTP_FILORI
					cLotNFc := DTP->DTP_LOTNFC
				EndIf
						
				If nRegDTP > 0 .And. !Empty(cFilOri) .And. !Empty(cLotNFc)
					For nCntFor1 := 1 To Len(aPenCal)
						cAliasDTC := GetNextAlias()
						cQuery := "SELECT DTP.R_E_C_N_O_ REGDTP,DTC.R_E_C_N_O_ REGDTC "
						cQuery += "  FROM " + RetSqlName("DTC") + " DTC "
						cQuery += "  JOIN " + RetSqlName("DTP") + " DTP "
						cQuery += "    ON DTP_FILIAL = '" + xFilial("DTP") + "' "
						cQuery += "   AND DTP_FILORI = DTC_FILORI "
						cQuery += "   AND DTP_LOTNFC = DTC_LOTNFC "
						cQuery += "   AND DTP.D_E_L_E_T_ = ' ' "
						cQuery += " WHERE DTC_FILIAL = '" + xFilial("DTC") + "' "
						cQuery += "   AND DTC_FILORI = '" + aPenCal[nCntFor1,1] + "' "
						cQuery += "   AND DTC_LOTNFC = '" + aPenCal[nCntFor1,2] + "' "
						cQuery += "   AND DTC.D_E_L_E_T_ = ' ' "
						cQuery += " ORDER BY REGDTP,REGDTC"
						cQuery := ChangeQuery(cQuery)
						DbUseArea(.T.,'TOPCONN',TCGENQRY(,,cQuery),cAliasDTC,.T.,.T.)
						While (cAliasDTC)->(!Eof())
							cLotAnt := (cAliasDTC)->REGDTP
							//-- Inutiliza lote anterior
							DTP->(DbGoTo(cLotAnt))
							If cLotNFc <> DTP->DTP_LOTNFC								
								RecLock("DTP",.F.)
								DTP->DTP_STATUS := "5"
								DTP->(MsUnlock())	
							EndIf						
							While (cAliasDTC)->(!Eof()) .And. (cAliasDTC)->REGDTP == cLotAnt
								//-- Atualiza nota com novo lote
								DTC->(DbGoTo((cAliasDTC)->REGDTC))
								RecLock("DTC",.F.)
								DTC->DTC_FILORI := cFilOri 
								DTC->DTC_LOTNFC := cLotNFc
								DTC->(MsUnlock())
								If Empty(DTC->DTC_DOC)
									Aadd(aPenCal,{DTC->DTC_FILORI,DTC->DTC_LOTNFC})
								EndIf
										If DTC->DTC_CLIDEV <> DTC->DTC_CLICAL  
		    						aContrato := TMSContrat(DTC->DTC_CLICAL,DTC->DTC_LOJCAL,,,.F.,DTC->DTC_TIPFRE)
								Else				   		
										aContrato := TMSContrat(DTC->DTC_CLIDEV,DTC->DTC_LOJDEV,,,.F.,DTC->DTC_TIPFRE)
								EndIf	
								nQtdNFc ++
							(cAliasDTC)->(DbSkip())
							EndDo
						EndDo
						(cAliasDTC)->(DbCloseArea())
					Next nCntFor1
					DbSelectArea("DF1")
				EndIf
				
				//-- Calcula lote
				If nRegDTP > 0 .And. !Empty(cFilOri) .And. !Empty(cLotNFc)
					//-- Ajusta quantidade do lote
					DTP->(DbGoTo(nRegDTP))
					RecLock("DTP",.F.)
					DTP->DTP_QTDLOT := nQtdNFc
					DTP->DTP_QTDDIG := nQtdNFc
					DTP->DTP_STATUS := "2"
					DTP->(MsUnlock())
					//-- Calcula o lote
					aPanAgeTMS    := Array(7)
					aPanAgeTMS[1] := "DTP"
					aPanAgeTMS[2] := nRegDTP
					aPanAgeTMS[3] := 2
					aPanAgeTMS[6] := 'TMSA200Mnt'
					aPanAgeTMS[7] := {{},{},{}}
					TMSA200()
					//-- Pega os DUDs para a viagem
					cAliasDT6 := GetNextAlias()
					cQuery := "SELECT DISTINCT DUD.R_E_C_N_O_ REGDUD "
					cQuery += "  FROM " + RetSqlName("DT6") + " DT6 "
					cQuery += "  JOIN " + RetSqlName("DUD") + " DUD "
					cQuery += "    ON DUD_FILIAL = '" + xFilial("DUD") + "' "
					cQuery += "   AND DUD_FILDOC = DT6_FILDOC "
					cQuery += "   AND DUD_DOC    = DT6_DOC "
					cQuery += "   AND DUD_SERIE  = DT6_SERIE "
					cQuery += "   AND DUD.D_E_L_E_T_ = ' ' "
					cQuery += " WHERE DT6_FILIAL = '" + xFilial("DT6") + "' "
					cQuery += "   AND DT6_LOTNFC = '" + cLotNFc + "' "
					cQuery += "   AND DT6.D_E_L_E_T_ = ' ' "
					cQuery := ChangeQuery(cQuery)
					DbUseArea(.T.,'TOPCONN',TCGENQRY(,,cQuery),cAliasDT6,.T.,.T.)
					While (cAliasDT6)->(!Eof())
						Aadd(aVetReg,(cAliasDT6)->REGDUD)
						(cAliasDT6)->(DbSkip())
					EndDo
					(cAliasDT6)->(DbCloseArea())
					DbSelectArea("DF1")

				EndIf

			EndIf

		EndIf
	EndIf
//EndIf

AEval(aAreas,{|x,y| RestArea(x) })

Return lRet

/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥FunáÑo    ≥ TMSF76Vld ≥ Autor ≥ Valdemar Roberto    ≥ Data ≥ 05/11/12  ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥DescriáÑo ≥ Validacoes                                                 ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ1ƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Sintaxe   ≥ TMSF76Vld                                                  ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥ Uso      ≥ TMSAF76                                                    ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/

Function TMSF76Vld(cCampo,xConteudo)
Local aAreas := {SM0->(GetArea()),SA1->(GetArea()),GetArea()}
Local lRet   := .T.

Default cCampo    := ReadVar()
Default xConteudo := ""

If !Empty(xConteudo)
	If AllTrim(cCampo) $ "CPANCLIREM:CPANLOJREM:CPANCLIDES:cPANLOJDES:CPANCLIDEV:CPANLOJDEV"
		SA1->(DbSetOrder(1))
		If !SA1->(DbSeek(xFilial("SA1") + xConteudo))                                        
			MsgAlert(STR0037) //--"Cliente n„o encontrado...
			lRet := .F.
		EndIf
	ElseIf AllTrim(cCampo) == "dPanDatPrc"
		If !Empty(xConteudo) .And. xConteudo < dDataBase
			MsgAlert(STR0032) //--Data invalida...
			lRet := .F.
		EndIf
	ElseIf AllTrim(cCampo) == "cPanFilOri"
		SM0->(DbSetOrder(1))
		If !SM0->(DbSeek(cEmpAnt + xConteudo))
			MsgAlert(STR0033) //--Filial n„o localizada...
			lRet := .F.
		EndIf
	EndIf
EndIf

AEval(aAreas,{|x,y| RestArea(x) })

Return lRet

/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥FunáÑo    ≥ TMSF76Fil ≥ Autor ≥ Valdemar Roberto    ≥ Data ≥ 05/11/12  ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥DescriáÑo ≥ Filtra agendamentos                                        ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Sintaxe   ≥ TMSF76Fil                                                  ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥ Uso      ≥ TMSAF76                                                    ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/

Function TMSF76Fil(lRefazObj,lLimpa,aCposCust)

DEFAULT lRefazObj := .F.
DEFAULT lLimpa    := .T.
DEFAULT aCposCust := {}

CursorWait()

//-- Retira as marcas do filtro anterior
If lLimpa
	TMSF76Lim(cNumThread)
EndIf

aBrowseDF1 := TMSF76Qry(1,,,aCposCust)

If lRefazObj
   (oMarkAge:Alias())->(DbCloseArea())
	oMarkAge:SetAlias(aBrowseDF1[1])
	oMarkAge:SetQuery(aBrowseDF1[3])
	oMarkAge:DeActivate(.T.)
	oMarkAge:Activate()

	TMSF76Age(.T.,.T.,.F.,,)
EndIf

CursorArrow()

Return

/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥FunáÑo    ≥ TMSF76Age ≥ Autor ≥ Valdemar Roberto    ≥ Data ≥ 05/11/12  ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥DescriáÑo ≥ Localiza Agendamentos Marcados                             ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Sintaxe   ≥ TMSF76Age                                                  ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥ Uso      ≥ TMSAF76                                                    ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/

Function TMSF76Age(lRefazObj,lMntQuery,lQryVia,cSerTMS,cTipTra)
Local aAreas    := {DF1->(GetArea()),GetArea()}
Local aRecnos   := {}
Local cAgenda   := ""
Local cItens    := ""
Local cQuery    := ""
Local cAliasDF1 := ""
Local nCntFor1  := 0

DEFAULT lRefazObj := .F.
DEFAULT lMntQuery := .F.
DEFAULT lQryVia   := .F.                               
DEFAULT cSerTms   := "1"
DEFAULT cTipTra   := "1"

CursorWait()

cAliasDF1 := GetNextAlias()
cQuery := "SELECT DISTINCT DF1_NUMAGE,DF1_ITEAGE"
If lQryVia
	cQuery += ",DUD.R_E_C_N_O_ REGDUD "
EndIf
cQuery += "  FROM " + RetSqlName("DF1") + " DF1 "
If lQryVia
	If cSerTms == "1"
		cQuery += "  LEFT OUTER JOIN " + RetSqlName("DUD") + " DUD "
		cQuery += "    ON DUD_FILIAL = '" + xFilial("DUD") + "' "
		cQuery += "   AND DUD_FILDOC = DF1_FILDOC "
		cQuery += "   AND DUD_DOC    = DF1_DOC "
		cQuery += "   AND DUD_SERIE  = DF1_SERIE "
		cQuery += "   AND DUD_VIAGEM = '" + Space(Len(DUD->DUD_VIAGEM)) + "' "
		cQuery += "   AND DUD_SERTMS = '1' "
		cQuery += "   AND DUD_TIPTRA = '" + cTipTra + "' "
		cQuery += "   AND DUD.D_E_L_E_T_ = ' ' "
	Else
		cQuery += "  LEFT OUTER JOIN " + RetSqlName("DTC") + " DTC "
		cQuery += "    ON DTC_FILIAL = '" + xFilial("DTC") + "' "
		cQuery += "   AND DTC_FILCFS = DF1_FILDOC "
		cQuery += "   AND DTC_NUMSOL = DF1_DOC "
		cQuery += "   AND DTC.D_E_L_E_T_ = ' ' "
		cQuery += "  LEFT OUTER JOIN " + RetSqlName("DUD") + " DUD "
		cQuery += "    ON DUD_FILIAL = '" + xFilial("DUD") + "' "
		cQuery += "   AND DUD_FILDOC = DTC_FILDOC "
		cQuery += "   AND DUD_DOC    = DTC_DOC "
		cQuery += "   AND DUD_SERIE  = DTC_SERIE "
		cQuery += "   AND DUD_VIAGEM = '" + Space(Len(DUD->DUD_VIAGEM)) + "' "
		cQuery += "   AND DUD_SERTMS <> '1' "
		cQuery += "   AND DUD_TIPTRA = '" + cTipTra + "' "
		cQuery += "   AND DUD.D_E_L_E_T_ = ' ' "
	EndIf
EndIf
cQuery += " WHERE DF1_FILIAL = '" + xFilial("DF1") + "' "
cQuery += "   AND DF1_MRKPAN = '" + cNumThread + "' "
cQuery += "   AND DF1.D_E_L_E_T_ = ' ' "
cQuery += " ORDER BY DF1_NUMAGE,DF1_ITEAGE"
cQuery := ChangeQuery(cQuery)
DbUseArea(.T.,'TOPCONN',TCGENQRY(,,cQuery),cAliasDF1,.T.,.T.)
While (cAliasDF1)->(!Eof())
	cAgenda += "'" + (cAliasDF1)->DF1_NUMAGE + "',"
	cItens  += "'" + (cAliasDF1)->DF1_ITEAGE + "',"
	If lQryVia .And. (cAliasDF1)->REGDUD > 0
		Aadd(aRecnos,(cAliasDF1)->REGDUD)
	EndIf
	(cAliasDF1)->(DbSkip())
EndDo
(cAliasDF1)->(DbCloseArea())
DbSelectArea("DF1")

If Right(cAgenda,1) == ","
	cAgenda := Left(cAgenda,Len(cAgenda) - 1)
EndIf

If Right(cItens,1) == ","
	cItens  := Left(cItens,Len(cItens) - 1)
EndIf

If Empty(cAgenda) .And. Empty(cItens)
	cAgenda := "''"
	cItens  := "''"
EndIf

If lMntQuery
	aBrowseOpe := TMSF76Qry(2,cAgenda,cItens)
EndIf

If lRefazObj
/*	For nCntFor1 := 1 To Len(aRotinas)
	   (aPaineis[nCntFor1,2]:Alias())->(DbCloseArea())
		aPaineis[nCntFor1,2]:SetAlias(aBrowseOpe[nCntFor1,1])
		aPaineis[nCntFor1,2]:SetQuery(aBrowseOpe[nCntFor1,3])
		aPaineis[nCntFor1,2]:DeActivate(.T.)
		aPaineis[nCntFor1,2]:Activate()
		aPaineis[nCntFor1,2]:GoTop()
	 Next nCntFor1*/
	TMSF76Fldr()
EndIf

CursorArrow()

AEval(aAreas,{|x,y| RestArea(x) })

Return {cAgenda,cItens,aRecnos}

/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥FunáÑo    ≥ TMSF76Lim ≥ Autor ≥ Valdemar Roberto    ≥ Data ≥ 16/05/13  ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥DescriáÑo ≥ Limpa marcas anteriores                                    ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Sintaxe   ≥ TMSF76Lim                                                  ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥ Uso      ≥ TMSAF76                                                    ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/

Function TMSF76Lim(cNumThr)
Local cQuery := ""

cQuery := " UPDATE "
cQuery += RetSqlName("DF1")
cQuery += " SET DF1_MRKPAN = '" + Space(Len(DF1->DF1_MRKPAN)) + "' "
cQuery += " WHERE DF1_FILIAL = '" + xFilial("DF1") + "' "
cQuery += "   AND DF1_MRKPAN = '" + cNumThr + "' "
cQuery += "   AND D_E_L_E_T_ = ' ' "
If TCSqlExec(cQuery) != 0
	Final(STR0034) //--"Erro ao liberar os agendamentos do usu·rio !!!"
EndIf

Return

/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥FunáÑo    ≥ TMSF76StVg ≥ Autor ≥ Felipe Barbieri    ≥ Data ≥ 05/04/16  ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥DescriáÑo ≥ Filtra Status da Viagem na aba de Viagens                  ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Sintaxe   ≥ TMSF76StVg                                                  ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥ Uso      ≥ TMSAF76                                                    ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/
Function TMSF76StVg()
Static aLegend

Local cFiltro := ""
Local cLegend := ""
Local aRetBox := {}
Local nCount  := 0
Local nItens  := 0

If ValType(aLegend)=="U"
	aLegend := {}
	aRetBox := RetSx3Box( Posicione("SX3", 2, "DTQ_STATUS" , "X3CBox()" ),,, 1 )
	ASort( aRetBox,,,{|x,y| x[2] < y[2] })
	For nCount := 1 To Len(aRetBox)
		If !Empty(aRetBox[nCount,3])
			AAdd(aLegend, { .F., aRetBox[nCount,2],aRetBox[nCount,3] })
		EndIf
	Next nCount
EndIf

If TmsABrowse( aLegend, STR0047,,,,.F., { STR0048, STR0049 } ) //"Selecione o status da Viagem"###"Codigo"###"Status"
	//-- Total de itens marcados.
	aEval(aLegend,{|x|Iif(x[1],nItens++,)})
	For nCount := 1 To Len(aLegend)
		If aLegend[nCount,1]
			cLegend += "'" + aLegend[nCount,2] + "',"
			aLegend[nCount,1] := .F. //-- Desmarca item para reutilizar var. static
		EndIf
	Next nCount
	//-- Retira virgula no final da string
	cLegend := Alltrim( Substr(cLegend,1,Len(cLegend)- 1) )
	//-- Verifica se marcou mais de um item.
	If nItens == 1
		cStatusVge := " AND DTQ_STATUS = " + cLegend
	Else
		cStatusVge := " AND DTQ_STATUS IN (" + cLegend  + ") "
	EndIf	
EndIf

Return 


/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥FunáÑo    ≥ TMSF76Qry ≥ Autor ≥ Valdemar Roberto    ≥ Data ≥ 20/05/13  ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥DescriáÑo ≥ Monta query e colunas dos browses                          ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Sintaxe   ≥ TMSF76Qry                                                  ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥ Uso      ≥ TMSAF76                                                    ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/

Function TMSF76Qry(nAcao,cAgenda,cItens,aCposCust)
Local nCntFor2 := 0
Local cAlias   := ""
Local aCampos  := {}
Local aRet     := {}
Local lSemFil  := .T.
Local lFilAgen := SuperGetMV("MV_FILAGEN",.F.,.F.)
Local cQryUsr  := ""
Local dDatFil  := DaySub(dDataBase, SuperGetMv( "MV_DIASAGE", .F., 180 ))

DEFAULT nAcao    := 0
DEFAULT cAgenda  := "''"
DEFAULT cItens   := "''"
DEFAULT aCposCust := {}

lSemFil := Empty(cPanCliRem + cPanLojRem + cPanCliDes + cPanLojDes + cPanCliDev + cPanLojDev + DToS(dPanDatPrc) + cPanStatus + cPanFilOri)

If nAcao == 1 //-- Agendamento
	aCampos := TMSF76Cp1(nAcao,cAlias)
	cAlias := GetNextAlias()
	cQuery := "SELECT DF1_MRKPAN," + aCampos[1]
	cQuery += "  FROM " + RetSqlName("DF1") + " DF1 "
	cQuery += "  JOIN " + RetSqlName("DF0") + " DF0 "
	cQuery += "    ON DF0_FILIAL = '" + xFilial("DF0") + "' "
	cQuery += "   AND DF0_NUMAGE = DF1_NUMAGE "
	If lFilAgen .And. lSemFil
		cQuery += " AND DF0_STATUS = 'z' "
	EndIf
	cQuery += "   AND DF0.D_E_L_E_T_ = ' ' "
	cQuery += "  JOIN " + RetSqlName("SA1") + " SA1REM "
	cQuery += "    ON SA1REM.A1_FILIAL  = '" + xFilial("SA1") + "' "
	cQuery += "   AND SA1REM.A1_COD     = DF1_CLIREM "
	cQuery += "   AND SA1REM.A1_LOJA    = DF1_LOJREM "
	cQuery += "   AND SA1REM.D_E_L_E_T_ = ' ' "
	cQuery += "  JOIN " + RetSqlName("SA1") + " SA1DES "
	cQuery += "    ON SA1DES.A1_FILIAL  = '" + xFilial("SA1") + "' "
	cQuery += "   AND SA1DES.A1_COD     = DF1_CLIDES "
	cQuery += "   AND SA1DES.A1_LOJA    = DF1_LOJDES "
	cQuery += "   AND SA1DES.D_E_L_E_T_ = ' ' "
	cQuery += " WHERE DF1_FILIAL = '" + xFilial("DF1") + "' "
	If !Empty(cPanCliRem)
		cQuery += " AND DF1_CLIREM = '" + cPanCliRem + "' "
	EndIf
	cQuery += " AND DF0_DATCAD > '" + DToS(dDatFil) + "' "
	If !Empty(cPanLojRem)
		cQuery += " AND DF1_LOJREM = '" + cPanLojRem + "' "
	EndIf
	If !Empty(cPanCliDes)
		cQuery += " AND DF1_CLIDES = '" + cPanCliDes + "' "
	EndIf
	If !Empty(cPanLojDes)
		cQuery += " AND DF1_LOJDES = '" + cPanLojDes + "' "
	EndIf
	If !Empty(cPanCliDev)
		cQuery += " AND DF1_CLIDEV = '" + cPanCliDev + "' "
	EndIf
	If !Empty(cPanLojDev)
		cQuery += " AND DF1_LOJDEV = '" + cPanLojDev + "' "
	EndIf
	If !Empty(dPanDatPrc)
		cQuery += " AND DF1_DATPRC = '" + DToS(dPanDatPrc) + "' "
	EndIf
	If !Empty(cPanStatus)
		cQuery += " AND DF0_STATUS = '" + cPanStatus + "' "
	EndIf
	If !Empty(cPanStacol)
		cQuery += " AND DF1_STACOL = '" + cPanStacol + "' "
	EndIf
	If !Empty(cPanFilOri)
		cQuery += " AND DF1_FILORI = '" + cPanFilOri + "' "
	EndIf	
	cQuery += "   AND DF1.D_E_L_E_T_ = ' ' "
	If ExistBlock("TMF76QRY")
		cQryUsr := ExecBlock("TMF76QRY",.F.,.F.,{cQuery,aClone(aCposCust)})
		If ValType(cQryUsr) == "C"
			cQuery += cQryUsr
		EndIf 
	EndIf 
	cQuery += " ORDER BY DF1_NUMAGE,DF1_ITEAGE"
	aRet := {cAlias,aCampos[2],cQuery,.T.}
ElseIf nAcao == 2 //-- Folders
	If !Empty(cAgenda + cItens)
		For nCntFor2 := 1 To Len(aRotinas)
			If aRotinas[nCntFor2,1] == "DTQ" //Folder "Viagem"
				aCampos := TMSF76Cp1(nAcao,aRotinas[nCntFor2,1])
				cAlias := GetNextAlias()
				cQuery := "SELECT DISTINCT " + aCampos[1]
				cQuery += "  FROM " + RetSqlName("DF1") + " DF1 "
				cQuery += "  JOIN " + RetSqlName("DUD") + " DUD "
				cQuery += "    ON DUD_FILIAL = '" + xFilial("DUD") + "' "
				cQuery += "   AND DUD_FILDOC = DF1_FILDOC "
				cQuery += "   AND DUD_DOC    = DF1_DOC "
				cQuery += "   AND DUD_SERIE  = DF1_SERIE "
				cQuery += "   AND DUD_VIAGEM <> '" + Space(Len(DUD->DUD_VIAGEM)) + "' "
				cQuery += "   AND DUD_SERTMS = '1' "
				cQuery += "   AND DUD.D_E_L_E_T_ = ' ' "
				cQuery += "  JOIN " + RetSqlName("DTQ") + " DTQ "
				cQuery += "    ON DTQ_FILIAL = '" + xFilial("DTQ") + "' "
				cQuery += "   AND DTQ_FILORI = DUD_FILORI "
				cQuery += "   AND DTQ_VIAGEM = DUD_VIAGEM "
				If !Empty(cStatusVge)
					cQuery += cStatusVge
				EndIf
				cQuery += "   AND DTQ.D_E_L_E_T_ = ' ' "
				cQuery += "  JOIN " + RetSqlName("DA8") + " DA8 "
				cQuery += "    ON DA8_FILIAL = '" + xFilial("DA8") + "' "
				cQuery += "   AND DA8_COD    = DTQ_ROTA "
				cQuery += "   AND DA8.D_E_L_E_T_ = ' ' "
				cQuery += " WHERE DF1_FILIAL = '" + xFilial("DF1") + "' "
				cQuery += "   AND DF1_NUMAGE IN (" + cAgenda + ") "
				cQuery += "   AND DF1_ITEAGE IN (" + cItens + ") "
				cQuery += "   AND DF1.D_E_L_E_T_ = ' ' "
				cQuery += "   AND DF1.DF1_DOC <> '" + Space(Len(DF1->DF1_DOC)) + "' "
				cQuery += " UNION ALL "
				cQuery += "SELECT DISTINCT " + aCampos[1]
				cQuery += "  FROM " + RetSqlName("DF1") + " DF1 "
				cQuery += "  JOIN " + RetSqlName("DT5") + " DT5 "
				cQuery += "   ON  DT5_FILORI = DF1_FILDOC "
				cQuery += "   AND DT5_NUMSOL = DF1_DOC "
				cQuery += "   AND DT5.D_E_L_E_T_ = ' ' "
				cQuery += "  JOIN " + RetSqlName("DTC") + " DTC "
				cQuery += "    ON DTC_FILIAL = '" + xFilial("DTC") + "' "
				cQuery += "   AND DTC_FILCFS = DT5_FILORI "
				cQuery += "   AND DTC_NUMSOL = DT5_NUMSOL "
				cQuery += "   AND DTC.D_E_L_E_T_ = ' ' "
				cQuery += "  JOIN " + RetSqlName("DUD") + " DUD "
				cQuery += "    ON DUD_FILIAL = '" + xFilial("DUD") + "' "
				cQuery += "   AND DUD_FILDOC = DTC_FILDOC "
				cQuery += "   AND DUD_DOC    = DTC_DOC "
				cQuery += "   AND DUD_SERIE  = DTC_SERIE "
				cQuery += "   AND DUD_VIAGEM <> '" + Space(Len(DUD->DUD_VIAGEM)) + "' "
				cQuery += "   AND DUD_SERTMS <> '1' "
				cQuery += "   AND DUD.D_E_L_E_T_ = ' ' "
				cQuery += "  JOIN " + RetSqlName("DTQ") + " DTQ "
				cQuery += "    ON DTQ_FILIAL = '" + xFilial("DTQ") + "' "
				cQuery += "   AND DTQ_FILORI = DUD_FILORI "
				cQuery += "   AND DTQ_VIAGEM = DUD_VIAGEM "
				If !Empty(cStatusVge)
					cQuery += cStatusVge
				EndIf
				cQuery += "   AND DTQ.D_E_L_E_T_ = ' ' "
				cQuery += "  JOIN " + RetSqlName("DA8") + " DA8 "
				cQuery += "    ON DA8_FILIAL = '" + xFilial("DA8") + "' "
				cQuery += "   AND DA8_COD    = DTQ_ROTA "
				cQuery += "   AND DA8.D_E_L_E_T_ = ' ' "
				cQuery += " WHERE DF1_FILIAL = '" + xFilial("DF1") + "' "
				cQuery += "   AND DF1_NUMAGE IN (" + cAgenda + ") "
				cQuery += "   AND DF1_ITEAGE IN (" + cItens + ") "
				cQuery += "   AND DF1.D_E_L_E_T_ = ' ' "
				cQuery += " ORDER BY DTQ_FILORI,DTQ_VIAGEM"
				Aadd(aRet,{cAlias,aCampos[2],cQuery,.T.})
				cStatusVge := ""
			ElseIf aRotinas[nCntFor2,1] == "DF8" //Folder "???"
				aCampos := TMSF76Cp1(nAcao,aRotinas[nCntFor2,1])
				cAlias := GetNextAlias()
				cQuery := "SELECT DISTINCT " + aCampos[1]
				cQuery += "  FROM " + RetSqlName("DF1") + " DF1 "
				cQuery += "  JOIN " + RetSqlName("DT5") + " DT5 "
				cQuery += "    ON DT5_FILIAL = '" + xFilial("DT5") + "' "
				cQuery += "   AND DT5_FILORI = DF1_FILDOC "
				cQuery += "   AND DT5_NUMSOL = DF1_DOC "
				cQuery += "   AND DT5.D_E_L_E_T_ = ' ' "
				cQuery += "  JOIN " + RetSqlName("DTC") + " DTC "
				cQuery += "    ON DTC_FILIAL = '" + xFilial("DTC") + "' "
				cQuery += "   AND DTC_FILCFS = DT5_FILORI "
				cQuery += "   AND DTC_NUMSOL = DT5_NUMSOL "
				cQuery += "   AND DTC.D_E_L_E_T_ = ' ' "
				cQuery += "  JOIN " + RetSqlName("DD9") + " DD9 "
				cQuery += "    ON DD9_FILIAL = '" + xFilial("DD9") + "' "
				cQuery += "   AND DD9_CLIREM = DTC_CLIREM "
				cQuery += "   AND DD9_LOJREM = DTC_LOJREM "
				cQuery += "   AND DD9_NUMNFC = DTC_NUMNFC "
				cQuery += "   AND DD9_SERNFC = DTC_SERNFC "
				cQuery += "   AND DD9.D_E_L_E_T_ = ' ' "
				cQuery += "  JOIN " + RetSqlName("DF8") + " DF8 "
				cQuery += "    ON DF8_FILIAL = '" + xFilial("DF8") + "' "
				cQuery += "   AND DF8_FILORI = DD9_FILORI "
				cQuery += "   AND DF8_NUMPRG = DD9_NUMPRG "
				cQuery += "   AND DF8.D_E_L_E_T_ = ' ' "
				cQuery += "  JOIN " + RetSqlName("DA8") + " DA8 "
				cQuery += "    ON DA8_FILIAL = '" + xFilial("DA8") + "' "
				cQuery += "   AND DA8_COD    = DF8_ROTA "
				cQuery += "   AND DA8.D_E_L_E_T_ = ' ' "
				cQuery += " WHERE DF1_FILIAL = '" + xFilial("DF1") + "' "
				cQuery += "   AND DF1_NUMAGE IN (" + cAgenda + ") "
				cQuery += "   AND DF1_ITEAGE IN (" + cItens + ") "
				cQuery += "   AND DF1.D_E_L_E_T_ = ' ' "
				cQuery += " ORDER BY DF8_FILORI,DF8_VIAGEM"
				Aadd(aRet,{cAlias,aCampos[2],cQuery,.T.})
			ElseIf aRotinas[nCntFor2,1] == "DF0" //Folder "Agendamento"
				aCampos := TMSF76Cp1(nAcao,aRotinas[nCntFor2,1])
				cAlias := GetNextAlias()
				cQuery := "SELECT DISTINCT " + aCampos[1]
				cQuery += "  FROM " + RetSqlName("DF1") + " DF1 "
				cQuery += "  JOIN " + RetSqlName("DF0") + " DF0 "
				cQuery += "    ON DF0_FILIAL = '" + xFilial("DF0") + "' "
				cQuery += "   AND DF0_NUMAGE = DF1_NUMAGE "
				cQuery += "   AND DF0.D_E_L_E_T_ = ' ' "
				cQuery += "  JOIN " + RetSqlName("DUE") + " DUE "
				cQuery += "    ON DUE_FILIAL = '" + xFilial("DUE") + "' "
				cQuery += "   AND DUE_DDD    = DF0_DDD "
				cQuery += "   AND DUE_TEL    = DF0_TEL "
				cQuery += "   AND DUE.D_E_L_E_T_ = ' ' "
				cQuery += " WHERE DF1_FILIAL = '" + xFilial("DF1") + "' "
				cQuery += "   AND DF1_NUMAGE IN (" + cAgenda + ") "
				cQuery += "   AND DF1_ITEAGE IN (" + cItens + ") "
				cQuery += "   AND DF1.D_E_L_E_T_ = ' ' "
				cQuery += " ORDER BY DF0_NUMAGE"
				Aadd(aRet,{cAlias,aCampos[2],cQuery,.T.})
			ElseIf aRotinas[nCntFor2,1] == "DT5" //Folder "Coletas"
 				aCampos := TMSF76Cp1(nAcao,aRotinas[nCntFor2,1])
				cAlias := GetNextAlias()
				cQuery := "SELECT DISTINCT " + aCampos[1]
				cQuery += "  FROM " + RetSqlName("DF1") + " DF1 "
				cQuery += "  JOIN " + RetSqlName("DF0") + " DF0 "
				cQuery += "    ON DF0_FILIAL = '" + xFilial("DF0") + "' "
				cQuery += "   AND DF0_NUMAGE = DF1_NUMAGE "
				cQuery += "   AND DF0.D_E_L_E_T_ = ' ' "
				cQuery += "  JOIN " + RetSqlName("DT5") + " DT5 "
				cQuery += "    ON DT5_FILIAL = '" + xFilial("DT5") + "' "
				cQuery += "   AND DT5_FILORI = DF1_FILDOC "
				cQuery += "   AND DT5_NUMSOL = DF1_DOC "
				cQuery += "   AND DT5.D_E_L_E_T_ = ' ' "
				cQuery += "  JOIN " + RetSqlName("DUE") + " DUE "
				cQuery += "    ON DUE_FILIAL = '" + xFilial("DUE") + "' "
				cQuery += "   AND DUE_DDD    = DF0_DDD "
				cQuery += "   AND DUE_TEL    = DF0_TEL "
				cQuery += "   AND DUE.D_E_L_E_T_ = ' ' "
				cQuery += "  JOIN " + RetSqlName("DUY") + " DUYORI "
				cQuery += "    ON DUYORI.DUY_FILIAL = '" + xFilial("DUY") + "' "
				cQuery += "   AND DUYORI.DUY_GRPVEN = DT5_CDRORI "
				cQuery += "   AND DUYORI.D_E_L_E_T_ = ' ' "
				cQuery += "  JOIN " + RetSqlName("DUY") + " DUYDCA "
				cQuery += "    ON DUYDCA.DUY_FILIAL = '" + xFilial("DUY") + "' "
				cQuery += "   AND DUYDCA.DUY_GRPVEN = DT5_CDRDCA "
				cQuery += "   AND DUYDCA.D_E_L_E_T_ = ' ' "
				cQuery += "  LEFT OUTER JOIN " + RetSqlName("SA1") + " SA1 "
				cQuery += "    ON A1_FILIAL = '" + xFilial("SA1") + "' "
				cQuery += "   AND A1_COD    = DT5_CLIDEV "
				cQuery += "   AND A1_LOJA   = DT5_LOJDEV "
				cQuery += "   AND SA1.D_E_L_E_T_ = ' ' "
				cQuery += " WHERE DF1_FILIAL = '" + xFilial("DF1") + "' "
				cQuery += "   AND DF1_NUMAGE IN (" + cAgenda + ") "
				cQuery += "   AND DF1_ITEAGE IN (" + cItens + ") "
				cQuery += "   AND DF1.D_E_L_E_T_ = ' ' "
				cQuery += " ORDER BY DT5_FILORI,DT5_NUMSOL"
				Aadd(aRet,{cAlias,aCampos[2],cQuery,.T.})
			ElseIf aRotinas[nCntFor2,1] == "DTC" //Folder "Nfs Cliente"
				aCampos := TMSF76Cp1(nAcao,aRotinas[nCntFor2,1])
				cAlias := GetNextAlias()
				cQuery := "SELECT DISTINCT " + aCampos[1]
				cQuery += "  FROM " + RetSqlName("DF1") + " DF1 "
				cQuery += "  JOIN " + RetSqlName("DT5") + " DT5 "
				cQuery += "    ON DT5_FILORI = DF1_FILDOC "
				cQuery += "   AND DT5_NUMSOL = DF1_DOC "
				cQuery += "   AND DT5.D_E_L_E_T_ = ' ' "
				cQuery += "  JOIN " + RetSqlName("DTC") + " DTC "
				cQuery += "    ON DTC_FILIAL = '" + xFilial("DTC") + "' "
				cQuery += "   AND DTC_FILCFS = DT5_FILORI "
				cQuery += "   AND DTC_NUMSOL = DT5_NUMSOL "
				cQuery += "   AND DTC.D_E_L_E_T_ = ' ' "
				cQuery += "  JOIN " + RetSqlName("SA1") + " SA1REM "
				cQuery += "    ON SA1REM.A1_FILIAL = '" + xFilial("SA1") + "' "
				cQuery += "   AND SA1REM.A1_COD    = DTC_CLIREM "
				cQuery += "   AND SA1REM.A1_LOJA   = DTC_LOJREM "
				cQuery += "   AND SA1REM.D_E_L_E_T_ = ' ' "
				cQuery += "  JOIN " + RetSqlName("SA1") + " SA1DES "
				cQuery += "    ON SA1DES.A1_FILIAL = '" + xFilial("SA1") + "' "
				cQuery += "   AND SA1DES.A1_COD    = DTC_CLIDES "
				cQuery += "   AND SA1DES.A1_LOJA   = DTC_LOJDES "
				cQuery += "   AND SA1DES.D_E_L_E_T_ = ' ' "
				cQuery += "  JOIN " + RetSqlName("SB1") + " SB1 "
				cQuery += "    ON SB1.B1_FILIAL = '" + xFilial("SB1") + "' "
				cQuery += "   AND SB1.B1_COD    = DTC_CODPRO "
				cQuery += "   AND SB1.D_E_L_E_T_ = ' ' "
				cQuery += " WHERE DF1_FILIAL = '" + xFilial("DF1") + "' "
				cQuery += "   AND DF1_NUMAGE IN (" + cAgenda + ") "
				cQuery += "   AND DF1_ITEAGE IN (" + cItens + ") "
				cQuery += "   AND DF1.D_E_L_E_T_ = ' ' "
				cQuery += " ORDER BY DTC_CLIREM,DTC_LOJREM,DTC_NUMNFC,DTC_SERNFC,DTC_CODPRO"
				Aadd(aRet,{cAlias,aCampos[2],cQuery,.T.})
			ElseIf aRotinas[nCntFor2,1] == "DTP" //Folder "C·lculo"
				aCampos := TMSF76Cp1(nAcao,aRotinas[nCntFor2,1])
				cAlias := GetNextAlias()
				cQuery := "SELECT DISTINCT " + aCampos[1]
				cQuery += "  FROM " + RetSqlName("DF1") + " DF1 "
				cQuery += "  JOIN " + RetSqlName("DT5") + " DT5 "
				cQuery += "    ON DT5_FILORI = DF1_FILDOC "
				cQuery += "   AND DT5_NUMSOL = DF1_DOC "
				cQuery += "   AND DT5.D_E_L_E_T_ = ' ' "
				cQuery += "  JOIN " + RetSqlName("DTC") + " DTC "
				cQuery += "    ON DTC_FILIAL = '" + xFilial("DTC") + "' "
				cQuery += "   AND DTC_FILCFS = DT5_FILORI "
				cQuery += "   AND DTC_NUMSOL = DT5_NUMSOL "
				cQuery += "   AND DTC.D_E_L_E_T_ = ' ' "
				cQuery += "  JOIN " + RetSqlName("DTP") + " DTP "
				cQuery += "    ON DTP_FILIAL = '" + xFilial("DTP") + "' "
				cQuery += "   AND DTP_FILORI = DTC_FILORI "
				cQuery += "   AND DTP_LOTNFC = DTC_LOTNFC "
				cQuery += "   AND DTP.D_E_L_E_T_ = ' ' "
				cQuery += " WHERE DF1_FILIAL = '" + xFilial("DF1") + "' "
				cQuery += "   AND DF1_NUMAGE IN (" + cAgenda + ") "
				cQuery += "   AND DF1_ITEAGE IN (" + cItens + ") "
				cQuery += "   AND DF1.D_E_L_E_T_ = ' ' "
				cQuery += " ORDER BY DTP_FILORI,DTP_LOTNFC"
				Aadd(aRet,{cAlias,aCampos[2],cQuery,.T.})
			ElseIf aRotinas[nCntFor2,1] == "DTX" //Folder "Manifesto"
				aCampos := TMSF76Cp1(nAcao,aRotinas[nCntFor2,1])
				cAlias := GetNextAlias()
				cQuery := "SELECT DISTINCT " + aCampos[1]
				cQuery += "  FROM " + RetSqlName("DF1") + " DF1 "
				cQuery += "  JOIN " + RetSqlName("DTC") + " DTC "
				cQuery += "    ON DTC_FILIAL = '" + xFilial("DTC") + "' "
				cQuery += "   AND DTC_FILCFS = DF1_FILDOC "
				cQuery += "   AND DTC_NUMSOL = DF1_DOC "
				cQuery += "   AND DTC.D_E_L_E_T_ = ' ' "
				cQuery += "  JOIN " + RetSqlName("DT6") + " DT6 "
				cQuery += "    ON DT6_FILIAL = '" + xFilial("DT6") + "' "
				cQuery += "   AND DT6_FILDOC = DTC_FILDOC "
				cQuery += "   AND DT6_DOC    = DTC_DOC "
				cQuery += "   AND DT6_SERIE  = DTC_SERIE "
				cQuery += "   AND DT6.D_E_L_E_T_ = ' ' "
				cQuery += "  JOIN " + RetSqlName("DUD") + " DUD "
				cQuery += "    ON DUD_FILIAL = '" + xFilial("DUD") + "' "
				cQuery += "   AND DUD_FILDOC = DT6_FILDOC "
				cQuery += "   AND DUD_DOC    = DT6_DOC "
				cQuery += "   AND DUD_SERIE  = DT6_SERIE "
				cQuery += "   AND DUD_VIAGEM <> '" + Space(Len(DUD->DUD_VIAGEM)) + "' "
				cQuery += "   AND DUD.D_E_L_E_T_ = ' ' "
				cQuery += "  JOIN " + RetSqlName("DTX") + " DTX "
				cQuery += "    ON DTX_FILIAL = '" + xFilial("DTX") + "' "
				cQuery += "   AND DTX_FILMAN = DUD_FILMAN "
				cQuery += "   AND DTX_MANIFE = DUD_MANIFE "
				cQuery += "   AND DTX.D_E_L_E_T_ = ' ' "
				cQuery += " WHERE DF1_FILIAL = '" + xFilial("DF1") + "' "
				cQuery += "   AND DF1_NUMAGE IN (" + cAgenda + ") "
				cQuery += "   AND DF1_ITEAGE IN (" + cItens + ") "
				cQuery += "   AND DF1.D_E_L_E_T_ = ' ' "
				cQuery += "   AND DF1.DF1_DOC <> '" + Space(Len(DF1->DF1_DOC)) + "' "
				cQuery += " UNION ALL "
				cQuery += "SELECT DISTINCT " + aCampos[1]
				cQuery += "  FROM " + RetSqlName("DF1") + " DF1 "
				cQuery += "  JOIN " + RetSqlName("DUD") + " DUD "
				cQuery += "    ON DUD_FILIAL = '" + xFilial("DUD") + "' "
				cQuery += "   AND DUD_FILDOC = DF1_FILDOC "
				cQuery += "   AND DUD_DOC    = DF1_DOC "
				cQuery += "   AND DUD_SERIE  = 'COL' "
				cQuery += "   AND DUD_VIAGEM <> '" + Space(Len(DUD->DUD_VIAGEM)) + "' "
				cQuery += "   AND DUD.D_E_L_E_T_ = ' ' "
				cQuery += "  JOIN " + RetSqlName("DTX") + " DTX "
				cQuery += "    ON DTX_FILIAL = '" + xFilial("DTX") + "' "
				cQuery += "   AND DTX_FILMAN = DUD_FILMAN "
				cQuery += "   AND DTX_MANIFE = DUD_MANIFE "
				cQuery += "   AND DTX.D_E_L_E_T_ = ' ' "
				cQuery += " WHERE DF1_FILIAL = '" + xFilial("DF1") + "' "
				cQuery += "   AND DF1_NUMAGE IN (" + cAgenda + ") "
				cQuery += "   AND DF1_ITEAGE IN (" + cItens + ") "
				cQuery += "   AND DF1.D_E_L_E_T_ = ' ' "				
				cQuery += " ORDER BY DTX_FILMAN,DTX_MANIFE"
				Aadd(aRet,{cAlias,aCampos[2],cQuery,.T.})
			ElseIf aRotinas[nCntFor2,1] == "DTY" //Folder "Cont Carret"
				aCampos := TMSF76Cp1(nAcao,aRotinas[nCntFor2,1])
				cAlias := GetNextAlias()
				cQuery := "SELECT DISTINCT " + aCampos[1]
				cQuery += "  FROM " + RetSqlName("DF1") + " DF1 "
				cQuery += "  JOIN " + RetSqlName("DTC") + " DTC "
				cQuery += "    ON DTC_FILIAL = '" + xFilial("DTC") + "' "
				cQuery += "   AND DTC_FILCFS = DF1_FILDOC "
				cQuery += "   AND DTC_NUMSOL = DF1_DOC "
				cQuery += "   AND DTC_NUMSOL <> '" + Space(Len(DTC->DTC_NUMSOL)) + "' "
				cQuery += "   AND DTC.D_E_L_E_T_ = ' ' "
				cQuery += "  JOIN " + RetSqlName("DT6") + " DT6 "
				cQuery += "    ON DT6_FILIAL = '" + xFilial("DT6") + "' "
				cQuery += "   AND DT6_FILDOC = DTC_FILDOC "
				cQuery += "   AND DT6_DOC    = DTC_DOC "
				cQuery += "   AND DT6_SERIE  = DTC_SERIE "
				cQuery += "   AND DT6.D_E_L_E_T_ = ' ' "
				cQuery += "  JOIN " + RetSqlName("DUD") + " DUD "
				cQuery += "    ON DUD_FILIAL = '" + xFilial("DUD") + "' "
				cQuery += "   AND DUD_FILDOC = DT6_FILDOC "
				cQuery += "   AND DUD_DOC    = DT6_DOC "
				cQuery += "   AND DUD_SERIE  = DT6_SERIE "
				cQuery += "   AND DUD_VIAGEM <> '" + Space(Len(DUD->DUD_VIAGEM)) + "' "
				cQuery += "   AND DUD.D_E_L_E_T_ = ' ' "
				cQuery += "  JOIN " + RetSqlName("DTY") + " DTY "
				cQuery += "    ON DTY_FILIAL = '" + xFilial("DTY") + "' "
				cQuery += "   AND DTY_FILORI = DUD_FILORI "
				cQuery += "   AND DTY_VIAGEM = DUD_VIAGEM "
				cQuery += "   AND DTY.D_E_L_E_T_ = ' ' "
				cQuery += "  JOIN " + RetSqlName("SA2") + " SA2FOR "
				cQuery += "    ON SA2FOR.A2_FILIAL = '" + xFilial("SA2") + "' "
				cQuery += "   AND SA2FOR.A2_COD    = DTY_CODFOR "
				cQuery += "   AND SA2FOR.A2_LOJA   = DTY_LOJFOR "
				cQuery += "   AND SA2FOR.D_E_L_E_T_ = ' ' "
				cQuery += "  LEFT OUTER JOIN " + RetSqlName("SA2") + " SA2FAV "
				cQuery += "    ON SA2FAV.A2_FILIAL = '" + xFilial("SA2") + "' "
				cQuery += "   AND SA2FAV.A2_COD    = DTY_CODFAV "
				cQuery += "   AND SA2FAV.A2_LOJA   = DTY_LOJFAV "
				cQuery += "   AND SA2FAV.D_E_L_E_T_ = ' ' "
				cQuery += "  JOIN " + RetSqlName("DA4") + " DA4 "
				cQuery += "    ON DA4.DA4_FILIAL = '" + xFilial("DA4") + "' "
				cQuery += "   AND DA4.DA4_COD    = DTY_CODMOT "
				cQuery += "   AND DA4.D_E_L_E_T_ = ' ' "
				cQuery += " WHERE DF1_FILIAL = '" + xFilial("DF1") + "' "
				cQuery += "   AND DF1_NUMAGE IN (" + cAgenda + ") "
				cQuery += "   AND DF1_ITEAGE IN (" + cItens + ") "
				cQuery += "   AND DF1.D_E_L_E_T_ = ' ' "
				cQuery += " UNION ALL "
				cQuery += "SELECT DISTINCT " + aCampos[1]
				cQuery += "  FROM " + RetSqlName("DF1") + " DF1 "
				cQuery += "  JOIN " + RetSqlName("DUD") + " DUD "
				cQuery += "    ON DUD_FILIAL = '" + xFilial("DUD") + "' "
				cQuery += "   AND DUD_FILDOC = DF1_FILDOC "
				cQuery += "   AND DUD_DOC    = DF1_DOC "
				cQuery += "   AND DUD_SERIE  = 'COL' "
				cQuery += "   AND DUD_VIAGEM <> '" + Space(Len(DUD->DUD_VIAGEM)) + "' "
				cQuery += "   AND DUD.D_E_L_E_T_ = ' ' "
				cQuery += "  JOIN " + RetSqlName("DTY") + " DTY "
				cQuery += "    ON DTY_FILIAL = '" + xFilial("DTY") + "' "
				cQuery += "   AND DTY_FILORI = DUD_FILORI "
				cQuery += "   AND DTY_VIAGEM = DUD_VIAGEM "
				cQuery += "   AND DTY.D_E_L_E_T_ = ' ' "
				cQuery += "  JOIN " + RetSqlName("SA2") + " SA2FOR "
				cQuery += "    ON SA2FOR.A2_FILIAL = '" + xFilial("SA2") + "' "
				cQuery += "   AND SA2FOR.A2_COD    = DTY_CODFOR "
				cQuery += "   AND SA2FOR.A2_LOJA   = DTY_LOJFOR "
				cQuery += "   AND SA2FOR.D_E_L_E_T_ = ' ' "
				cQuery += "  LEFT OUTER JOIN " + RetSqlName("SA2") + " SA2FAV "
				cQuery += "    ON SA2FAV.A2_FILIAL = '" + xFilial("SA2") + "' "
				cQuery += "   AND SA2FAV.A2_COD    = DTY_CODFAV "
				cQuery += "   AND SA2FAV.A2_LOJA   = DTY_LOJFAV "
				cQuery += "   AND SA2FAV.D_E_L_E_T_ = ' ' "
				cQuery += "  JOIN " + RetSqlName("DA4") + " DA4 "
				cQuery += "    ON DA4.DA4_FILIAL = '" + xFilial("DA4") + "' "
				cQuery += "   AND DA4.DA4_COD    = DTY_CODMOT "
				cQuery += "   AND DA4.D_E_L_E_T_ = ' ' "
				cQuery += " WHERE DF1_FILIAL = '" + xFilial("DF1") + "' "
				cQuery += "   AND DF1_NUMAGE IN (" + cAgenda + ") "
				cQuery += "   AND DF1_ITEAGE IN (" + cItens + ") "
				cQuery += "   AND DF1.D_E_L_E_T_ = ' ' "
				cQuery += " ORDER BY DTY_FILORI,DTY_VIAGEM,DTY_NUMCTC"
				Aadd(aRet,{cAlias,aCampos[2],cQuery,.T.})
			ElseIf aRotinas[nCntFor2,1] == "DT6" //Folder "Manut Docto"
				aCampos := TMSF76Cp1(nAcao,aRotinas[nCntFor2,1])
				cAlias := GetNextAlias()
				cQuery := "SELECT DISTINCT " + aCampos[1]
				cQuery += "  FROM " + RetSqlName("DF1") + " DF1 "
				cQuery += "  JOIN " + RetSqlName("DTC") + " DTC "
				cQuery += "    ON DTC_FILIAL = '" + xFilial("DTC") + "' "
				cQuery += "   AND DTC_FILCFS = DF1_FILORI "
				cQuery += "   AND DTC_NUMSOL = DF1_DOC "
				cQuery += "   AND DTC.D_E_L_E_T_ = ' ' "
				cQuery += "  JOIN " + RetSqlName("DT6") + " DT6 "
				cQuery += "    ON DT6_FILIAL = '" + xFilial("DT6") + "' "
				cQuery += "   AND DT6_FILDOC = DTC_FILDOC "
				cQuery += "   AND DT6_DOC    = DTC_DOC "
				cQuery += "   AND DT6_SERIE  = DTC_SERIE "
				cQuery += "   AND DT6.D_E_L_E_T_ = ' ' "
				cQuery += "  JOIN " + RetSqlName("SA1") + " SA1REM "
				cQuery += "    ON SA1REM.A1_FILIAL = '" + xFilial("SA1") + "' "
				cQuery += "   AND SA1REM.A1_COD    = DT6_CLIREM "
				cQuery += "   AND SA1REM.A1_LOJA   = DT6_LOJREM "
				cQuery += "   AND SA1REM.D_E_L_E_T_ = ' ' "
				cQuery += "  JOIN " + RetSqlName("SA1") + " SA1DES "
				cQuery += "    ON SA1DES.A1_FILIAL = '" + xFilial("SA1") + "' "
				cQuery += "   AND SA1DES.A1_COD    = DT6_CLIDES "
				cQuery += "   AND SA1DES.A1_LOJA   = DT6_LOJDES "
				cQuery += "   AND SA1DES.D_E_L_E_T_ = ' ' "
				cQuery += " WHERE DF1_FILIAL = '" + xFilial("DF1") + "' "
				cQuery += "   AND DF1_NUMAGE IN (" + cAgenda + ") "
				cQuery += "   AND DF1_ITEAGE IN (" + cItens + ") "
				cQuery += "   AND DF1.DF1_DOC <> '" + Space(Len(DF1->DF1_DOC)) + "' "
				cQuery += "   AND DF1.D_E_L_E_T_ = ' ' "
				cQuery += " UNION ALL "
				cQuery += "SELECT DISTINCT " + aCampos[1]
				cQuery += "  FROM " + RetSqlName("DF1") + " DF1 "
				cQuery += "  JOIN " + RetSqlName("DT6") + " DT6 "
				cQuery += "    ON DT6_FILIAL = '" + xFilial("DT6") + "' "
				cQuery += "   AND DT6_FILDOC = DF1_FILDOC "
				cQuery += "   AND DT6_DOC    = DF1_DOC "
				cQuery += "   AND DT6_SERIE  = 'COL' "
				cQuery += "   AND DT6.D_E_L_E_T_ = ' ' "
				cQuery += "  JOIN " + RetSqlName("SA1") + " SA1REM "
				cQuery += "    ON SA1REM.A1_FILIAL = '" + xFilial("SA1") + "' "
				cQuery += "   AND SA1REM.A1_COD    = DT6_CLIREM "
				cQuery += "   AND SA1REM.A1_LOJA   = DT6_LOJREM "
				cQuery += "   AND SA1REM.D_E_L_E_T_ = ' ' "
				cQuery += "  JOIN " + RetSqlName("SA1") + " SA1DES "
				cQuery += "    ON SA1DES.A1_FILIAL = '" + xFilial("SA1") + "' "
				cQuery += "   AND SA1DES.A1_COD    = DT6_CLIDES "
				cQuery += "   AND SA1DES.A1_LOJA   = DT6_LOJDES "
				cQuery += "   AND SA1DES.D_E_L_E_T_ = ' ' "
				cQuery += " WHERE DF1_FILIAL = '" + xFilial("DF1") + "' "
				cQuery += "   AND DF1_NUMAGE IN (" + cAgenda + ") "
				cQuery += "   AND DF1_ITEAGE IN (" + cItens + ") "
				cQuery += "   AND DF1.D_E_L_E_T_ = ' ' "
				cQuery += " UNION ALL "
				cQuery += "SELECT DISTINCT " + aCampos[1]
                cQuery += "  FROM " + RetSqlName("DF1") + " DF1 "
                cQuery += "  JOIN " + RetSqlName("DTC") + " DTC "
                cQuery += "    ON DTC_FILIAL = '" + xFilial("DTC") + "' "
                cQuery += "   AND DTC_FILCFS = DF1_FILORI "
                cQuery += "   AND DTC_NUMSOL = DF1_DOC "
                cQuery += "   AND DTC.D_E_L_E_T_ = ' ' "
                cQuery += "  JOIN " + RetSqlName("DT6") + " DT6 "
                cQuery += "    ON DT6_FILIAL = '" + xFilial("DT6") + "' "
                cQuery += "   AND DT6_FILDCO = DTC_FILDOC AND DT6_FILDCO <> '' "
                cQuery += "   AND DT6_DOCDCO = DTC_DOC    AND DT6_DOCDCO <> '' "
                cQuery += "   AND DT6_SERDCO = DTC_SERIE  AND DT6_SERDCO <> '' "
                cQuery += "   AND DT6.D_E_L_E_T_ = ' ' "
                cQuery += "  JOIN " + RetSqlName("SA1") + " SA1REM "
                cQuery += "    ON SA1REM.A1_FILIAL = '" + xFilial("SA1") + "' "
                cQuery += "   AND SA1REM.A1_COD    = DT6_CLIREM "
                cQuery += "   AND SA1REM.A1_LOJA   = DT6_LOJREM "
                cQuery += "   AND SA1REM.D_E_L_E_T_ = ' ' "
                cQuery += "  JOIN " + RetSqlName("SA1") + " SA1DES "
                cQuery += "    ON SA1DES.A1_FILIAL = '" + xFilial("SA1") + "' "
                cQuery += "   AND SA1DES.A1_COD    = DT6_CLIDES "
                cQuery += "   AND SA1DES.A1_LOJA   = DT6_LOJDES "
                cQuery += "   AND SA1DES.D_E_L_E_T_ = ' ' "
                cQuery += " WHERE DF1_FILIAL = '" + xFilial("DF1") + "' "
                cQuery += "   AND DF1_NUMAGE IN (" + cAgenda + ") "
                cQuery += "   AND DF1_ITEAGE IN (" + cItens + ") "
                cQuery += "   AND DF1.D_E_L_E_T_ = ' ' "
				cQuery += " ORDER BY DT6_FILDOC,DT6_DOC,DT6_SERIE"
				Aadd(aRet,{cAlias,aCampos[2],cQuery,.T.})
			ElseIf aRotinas[nCntFor2,1] == "DUA" //Folder "OcorrÍncias"
				aCampos := TMSF76Cp1(nAcao,aRotinas[nCntFor2,1])
				cAlias := GetNextAlias()
				cQuery := "SELECT DISTINCT " + aCampos[1]
				cQuery += "  FROM " + RetSqlName("DF1") + " DF1 "
  				cQuery += "  JOIN " + RetSqlName("DT6") + " DT6 "
				cQuery += "    ON DT6_FILIAL = '" + xFilial("DT6") + "' "
				cQuery += "   AND DT6_FILDOC = DF1_FILDOC "
				cQuery += "   AND DT6_DOC    = DF1_DOC "
				cQuery += "   AND DT6_SERIE  = 'COL' "
				cQuery += "   AND DT6.D_E_L_E_T_ = ' ' "
				cQuery += "  JOIN " + RetSqlName("DUA") + " DUA "
				cQuery += "    ON DUA_FILIAL = '" + xFilial("DUA") + "' "
				cQuery += "   AND DUA_FILDOC = DT6_FILDOC "
				cQuery += "   AND DUA_DOC    = DT6_DOC "
				cQuery += "   AND DUA_SERIE  = DT6_SERIE "
				cQuery += "   AND DUA.D_E_L_E_T_ = ' ' "
				cQuery += "  JOIN " + RetSqlName("DT2") + " DT2 "
				cQuery += "    ON DT2.DT2_FILIAL = '" + xFilial("DT2") + "' "
				cQuery += "   AND DT2.DT2_CODOCO = DUA_CODOCO "
				cQuery += "   AND DT2.D_E_L_E_T_ = ' ' "
				cQuery += " WHERE DF1_FILIAL = '" + xFilial("DF1") + "' "
				cQuery += "   AND DF1_NUMAGE IN (" + cAgenda + ") "
				cQuery += "   AND DF1_ITEAGE IN (" + cItens + ") "
				cQuery += "   AND DF1.D_E_L_E_T_ = ' ' "
				cQuery += "   AND DF1.DF1_DOC <> '" + Space(Len(DF1->DF1_DOC)) + "' "
				cQuery += " UNION ALL "
				cQuery += "SELECT DISTINCT " + aCampos[1]
				cQuery += "  FROM " + RetSqlName("DF1") + " DF1 "
				cQuery += "  JOIN " + RetSqlName("DTC") + " DTC "
				cQuery += "    ON DTC_FILIAL = '" + xFilial("DTC") + "' "
				cQuery += "   AND DTC_FILCFS = DF1_FILDOC "
				cQuery += "   AND DTC_NUMSOL = DF1_DOC "
				cQuery += "   AND DTC.D_E_L_E_T_ = ' ' "
				cQuery += "  JOIN " + RetSqlName("DT6") + " DT6 "
				cQuery += "    ON DT6_FILIAL = '" + xFilial("DT6") + "' "
				cQuery += "   AND DT6_FILDOC = DTC_FILDOC "
				cQuery += "   AND DT6_DOC    = DTC_DOC "
				cQuery += "   AND DT6_SERIE  = DTC_SERIE "
				cQuery += "   AND DT6.D_E_L_E_T_ = ' ' "
				cQuery += "  JOIN " + RetSqlName("DUA") + " DUA "
				cQuery += "    ON DUA_FILIAL = '" + xFilial("DUA") + "' "
				cQuery += "   AND DUA_FILDOC = DT6_FILDOC "
				cQuery += "   AND DUA_DOC    = DT6_DOC "
				cQuery += "   AND DUA_SERIE  = DT6_SERIE "
				cQuery += "   AND DUA.D_E_L_E_T_ = ' ' "
				cQuery += "  JOIN " + RetSqlName("DT2") + " DT2 "
				cQuery += "    ON DT2.DT2_FILIAL = '" + xFilial("DT2") + "' "
				cQuery += "   AND DT2.DT2_CODOCO = DUA_CODOCO "
				cQuery += "   AND DT2.D_E_L_E_T_ = ' ' "
				cQuery += " WHERE DF1_FILIAL = '" + xFilial("DF1") + "' "
				cQuery += "   AND DF1_NUMAGE IN (" + cAgenda + ") "
				cQuery += "   AND DF1_ITEAGE IN (" + cItens + ") "
				cQuery += "   AND DF1.D_E_L_E_T_ = ' ' "
				cQuery += "   AND DF1.DF1_DOC <> '" + Space(Len(DF1->DF1_DOC)) + "' "
				cQuery += " ORDER BY DUA_FILDOC,DUA_DOC,DUA_SERIE,DUA_FILORI,DUA_VIAGEM"
				Aadd(aRet,{cAlias,aCampos[2],cQuery,.T.})
			ElseIf aRotinas[nCntFor2,1] == "DTW" //Folder "OperaÁıes"
				aCampos := TMSF76Cp1(nAcao,aRotinas[nCntFor2,1])
				cAlias := GetNextAlias()
				cQuery := "SELECT DISTINCT " + aCampos[1]
				cQuery += "  FROM " + RetSqlName("DF1") + " DF1 "
				cQuery += "  JOIN " + RetSqlName("DUD") + " DUD "
				cQuery += "    ON DUD_FILIAL = '" + xFilial("DUD") + "' "
				cQuery += "   AND DUD_FILDOC = DF1_FILDOC "
				cQuery += "   AND DUD_DOC    = DF1_DOC "
				cQuery += "   AND DUD_SERIE  = 'COL' "
				cQuery += "   AND DUD_VIAGEM <> '" + Space(Len(DUD->DUD_VIAGEM)) + "' "
				cQuery += "   AND DUD.D_E_L_E_T_ = ' ' "
				cQuery += "  JOIN " + RetSqlName("DTW") + " DTW "
				cQuery += "    ON DTW_FILIAL = '" + xFilial("DTW") + "' "
				cQuery += "   AND DTW_FILORI = DUD_FILORI "
				cQuery += "   AND DTW_VIAGEM = DUD_VIAGEM "
				cQuery += "   AND DTW.D_E_L_E_T_ = ' ' "
				cQuery += "  JOIN " + RetSqlName("SX5") + " SX5SER "
				cQuery += "    ON SX5SER.X5_FILIAL = '" + xFilial("SX5") + "' "
				cQuery += "   AND SX5SER.X5_TABELA = 'L4' "
				cQuery += "   AND SX5SER.X5_CHAVE  = DTW_SERVIC "
				cQuery += "   AND SX5SER.D_E_L_E_T_ = ' ' "
				cQuery += "  JOIN " + RetSqlName("SX5") + " SX5TAR "
				cQuery += "    ON SX5TAR.X5_FILIAL = '" + xFilial("SX5") + "' "
				cQuery += "   AND SX5TAR.X5_TABELA = 'L2' "
				cQuery += "   AND SX5TAR.X5_CHAVE  = DTW_TAREFA "
				cQuery += "   AND SX5TAR.D_E_L_E_T_ = ' ' "
				cQuery += "  JOIN " + RetSqlName("SX5") + " SX5ATI "
				cQuery += "    ON SX5ATI.X5_FILIAL = '" + xFilial("SX5") + "' "
				cQuery += "   AND SX5ATI.X5_TABELA = 'L3' "
				cQuery += "   AND SX5ATI.X5_CHAVE  = DTW_ATIVID "
				cQuery += "   AND SX5ATI.D_E_L_E_T_ = ' ' "
				cQuery += " WHERE DF1_FILIAL = '" + xFilial("DF1") + "' "
				cQuery += "   AND DF1_NUMAGE IN (" + cAgenda + ") "
				cQuery += "   AND DF1_ITEAGE IN (" + cItens + ") "
				cQuery += "   AND DF1.D_E_L_E_T_ = ' ' "
				cQuery += "   AND DF1.DF1_DOC <> '" + Space(Len(DF1->DF1_DOC)) + "' "
				cQuery += " UNION ALL "
				cQuery += "SELECT DISTINCT " + aCampos[1]
				cQuery += "  FROM " + RetSqlName("DF1") + " DF1 "
				cQuery += "  JOIN " + RetSqlName("DTC") + " DTC "
				cQuery += "    ON DTC_FILIAL = '" + xFilial("DTC") + "' "
				cQuery += "   AND DTC_FILCFS = DF1_FILDOC "
				cQuery += "   AND DTC_NUMSOL = DF1_DOC "
				cQuery += "   AND DTC.D_E_L_E_T_ = ' ' "
				cQuery += "  JOIN " + RetSqlName("DT6") + " DT6 "
				cQuery += "    ON DT6_FILIAL = '" + xFilial("DT6") + "' "
				cQuery += "   AND DT6_FILDOC = DTC_FILDOC "
				cQuery += "   AND DT6_DOC    = DTC_DOC "
				cQuery += "   AND DT6_SERIE  = DTC_SERIE "
				cQuery += "   AND DT6.D_E_L_E_T_ = ' ' "
				cQuery += "  JOIN " + RetSqlName("DUD") + " DUD "
				cQuery += "    ON DUD_FILIAL = '" + xFilial("DUD") + "' "
				cQuery += "   AND DUD_FILDOC = DT6_FILDOC "
				cQuery += "   AND DUD_DOC    = DT6_DOC "
				cQuery += "   AND DUD_SERIE  = DT6_SERIE "
				cQuery += "   AND DUD_VIAGEM <> '" + Space(Len(DUD->DUD_VIAGEM)) + "' "
				cQuery += "   AND DUD.D_E_L_E_T_ = ' ' "
				cQuery += "  JOIN " + RetSqlName("DTW") + " DTW "
				cQuery += "    ON DTW_FILIAL = '" + xFilial("DTW") + "' "
				cQuery += "   AND DTW_FILORI = DUD_FILORI "
				cQuery += "   AND DTW_VIAGEM = DUD_VIAGEM "
				cQuery += "   AND DTW.D_E_L_E_T_ = ' ' "
				cQuery += "  JOIN " + RetSqlName("SX5") + " SX5SER "
				cQuery += "    ON SX5SER.X5_FILIAL = '" + xFilial("SX5") + "' "
				cQuery += "   AND SX5SER.X5_TABELA = 'L4' "
				cQuery += "   AND SX5SER.X5_CHAVE  = DTW_SERVIC "
				cQuery += "   AND SX5SER.D_E_L_E_T_ = ' ' "
				cQuery += "  JOIN " + RetSqlName("SX5") + " SX5TAR "
				cQuery += "    ON SX5TAR.X5_FILIAL = '" + xFilial("SX5") + "' "
				cQuery += "   AND SX5TAR.X5_TABELA = 'L2' "
				cQuery += "   AND SX5TAR.X5_CHAVE  = DTW_TAREFA "
				cQuery += "   AND SX5TAR.D_E_L_E_T_ = ' ' "
				cQuery += "  JOIN " + RetSqlName("SX5") + " SX5ATI "
				cQuery += "    ON SX5ATI.X5_FILIAL = '" + xFilial("SX5") + "' "
				cQuery += "   AND SX5ATI.X5_TABELA = 'L3' "
				cQuery += "   AND SX5ATI.X5_CHAVE  = DTW_ATIVID "
				cQuery += "   AND SX5ATI.D_E_L_E_T_ = ' ' "
				cQuery += " WHERE DF1_FILIAL = '" + xFilial("DF1") + "' "
				cQuery += "   AND DF1_NUMAGE IN (" + cAgenda + ") "
				cQuery += "   AND DF1_ITEAGE IN (" + cItens + ") "
				cQuery += "   AND DF1.D_E_L_E_T_ = ' ' "
				cQuery += "   AND DF1.DF1_DOC <> '" + Space(Len(DF1->DF1_DOC)) + "' "
				cQuery += " ORDER BY DTW_FILORI,DTW_VIAGEM,DTW_SEQUEN"
				Aadd(aRet,{cAlias,aCampos[2],cQuery,.T.})
			ElseIf aRotinas[nCntFor2,1] == "DE5" //Folder "EDI"
				aCampos := TMSF76Cp1(nAcao,aRotinas[nCntFor2,1])
				cAlias := GetNextAlias()
				cQuery := "SELECT DISTINCT " + aCampos[1]
				cQuery += "  FROM " + RetSqlName("DF1") + " DF1 "
				cQuery += "  JOIN " + RetSqlName("DTC") + " DTC "
				cQuery += "    ON DTC_FILIAL = '" + xFilial("DTC") + "' "
				cQuery += "   AND DTC_FILCFS = DF1_FILDOC "
				cQuery += "   AND DTC_NUMSOL = DF1_DOC "
				cQuery += "   AND DTC.D_E_L_E_T_ = ' ' "
				cQuery += "  JOIN " + RetSqlName("SA1") + " SA1REM "
				cQuery += "    ON SA1REM.A1_FILIAL = '" + xFilial("SA1") + "' "
				cQuery += "   AND SA1REM.A1_COD    = DTC_CLIREM "
				cQuery += "   AND SA1REM.A1_LOJA   = DTC_LOJREM "
				cQuery += "   AND SA1REM.D_E_L_E_T_ = ' ' "
				cQuery += "  JOIN " + RetSqlName("DE5") + " DE5 "
				cQuery += "    ON DE5_FILIAL = '" + xFilial("DE5") + "' "
				cQuery += "   AND DE5_CGCREM = A1_CGC "
				cQuery += "   AND DE5_DOC    = DTC_NUMNFC "
				cQuery += "   AND DE5_SERIE  = DTC_SERNFC "
				cQuery += "   AND DE5.D_E_L_E_T_ = ' ' "
				cQuery += "  JOIN " + RetSqlName("SA1") + " SA1DES "
				cQuery += "    ON SA1DES.A1_FILIAL = '" + xFilial("SA1") + "' "
				cQuery += "   AND SA1DES.A1_CGC = DE5_CGCDES "
				cQuery += "   AND SA1DES.D_E_L_E_T_ = ' ' "
				cQuery += "  JOIN " + RetSqlName("SB1") + " SB1 "
				cQuery += "    ON SB1.B1_FILIAL = '" + xFilial("SB1") + "' "
				cQuery += "   AND SB1.B1_COD    = DE5_CODPRO "
				cQuery += "   AND SB1.D_E_L_E_T_ = ' ' "
				cQuery += " WHERE DF1_FILIAL = '" + xFilial("DF1") + "' "
				cQuery += "   AND DF1_NUMAGE IN (" + cAgenda + ") "
				cQuery += "   AND DF1_ITEAGE IN (" + cItens + ") "
				cQuery += "   AND DF1.D_E_L_E_T_ = ' ' "
				cQuery += "   AND DF1.DF1_DOC <> '" + Space(Len(DF1->DF1_DOC)) + "' "
				cQuery += " ORDER BY DE5_CGCREM,DE5_DOC,DE5_SERIE"
				Aadd(aRet,{cAlias,aCampos[2],cQuery,.T.})                           
			ElseIf aRotinas[nCntFor2,1] == "DU1" //Folder "Cmp Entrega"
				aCampos := TMSF76Cp1(nAcao,aRotinas[nCntFor2,1])
				cAlias := GetNextAlias()
				cQuery := "SELECT DISTINCT " + aCampos[1]
				cQuery += "  FROM " + RetSqlName("DF1") + " DF1 "
				cQuery += "  JOIN " + RetSqlName("DTC") + " DTC "
				cQuery += "    ON DTC_FILIAL = '" + xFilial("DTC") + "' "
				cQuery += "   AND DTC_FILCFS = DF1_FILDOC "
				cQuery += "   AND DTC_NUMSOL = DF1_DOC "
				cQuery += "   AND DTC.D_E_L_E_T_ = ' ' "
				cQuery += "  JOIN " + RetSqlName("DT6") + " DT6 "
				cQuery += "    ON DT6_FILIAL = '" + xFilial("DT6") + "' "
				cQuery += "   AND DT6_FILDOC = DTC_FILDOC "
				cQuery += "   AND DT6_DOC    = DTC_DOC "
				cQuery += "   AND DT6_SERIE  = DTC_SERIE "
				cQuery += "   AND DT6.D_E_L_E_T_ = ' ' "
				cQuery += "  JOIN " + RetSqlName("DU1") + " DU1 "
  				cQuery += "    ON DU1_FILIAL = '" + xFilial("DU1") + "' "
				cQuery += "   AND DU1_FILDOC = DT6_FILDOC "
				cQuery += "   AND DU1_DOC    = DT6_DOC "
				cQuery += "   AND DU1_SERIE  = DT6_SERIE "
				cQuery += "   AND DU1.D_E_L_E_T_ = ' ' "
				cQuery += "  JOIN " + RetSqlName("SA1") + " SA1 "
				cQuery += "    ON SA1.A1_FILIAL = '" + xFilial("SA1") + "' "
				cQuery += "   AND SA1.A1_COD    = DU1_CODCLI "
				cQuery += "   AND SA1.A1_LOJA   = DU1_LOJCLI "
				cQuery += "   AND SA1.D_E_L_E_T_ = ' ' "
				cQuery += " WHERE DF1_FILIAL = '" + xFilial("DF1") + "' "
				cQuery += "   AND DF1_NUMAGE IN (" + cAgenda + ") "
				cQuery += "   AND DF1_ITEAGE IN (" + cItens + ") "
				cQuery += "   AND DF1.D_E_L_E_T_ = ' ' "
				cQuery += "   AND DF1.DF1_DOC <> '" + Space(Len(DF1->DF1_DOC)) + "' "
				cQuery += " ORDER BY DU1_FILDOC,DU1_DOC,DU1_SERIE"
				Aadd(aRet,{cAlias,aCampos[2],cQuery,.T.})
			ElseIf aRotinas[nCntFor2,1] == "SE1" //Folder "Faturas"
				aCampos := TMSF76Cp1(nAcao,aRotinas[nCntFor2,1])
				cAlias := GetNextAlias()
				cQuery := "SELECT DISTINCT " + aCampos[1]
				cQuery += "  FROM " + RetSqlName("DF1") + " DF1 "
				cQuery += "  JOIN " + RetSqlName("DTC") + " DTC "
				cQuery += "    ON DTC_FILIAL = '" + xFilial("DTC") + "' "
				cQuery += "   AND DTC_FILCFS = DF1_FILDOC "
				cQuery += "   AND DTC_NUMSOL = DF1_DOC "
				cQuery += "   AND DTC.D_E_L_E_T_ = ' ' "
				cQuery += "  JOIN " + RetSqlName("DT6") + " DT6 "
				cQuery += "    ON DT6_FILIAL = '" + xFilial("DT6") + "' "
				cQuery += "   AND DT6_FILDOC = DTC_FILDOC "
				cQuery += "   AND DT6_DOC    = DTC_DOC "
				cQuery += "   AND DT6_SERIE  = DTC_SERIE "
				cQuery += "   AND DT6.D_E_L_E_T_ = ' ' "
				cQuery += "  JOIN " + RetSqlName("SE1") + " SE1 "
				cQuery += "   ON E1_PREFIXO = DT6_PREFIX "
				cQuery += "   AND E1_NUM     = DT6_NUM "
				cQuery += "   AND E1_TIPO    = DT6_TIPO "
				cQuery += "   AND SE1.D_E_L_E_T_ = ' ' "
				cQuery += "  JOIN " + RetSqlName("SA1") + " SA1 "
				cQuery += "    ON SA1.A1_FILIAL = '" + xFilial("SA1") + "' "
				cQuery += "   AND SA1.A1_COD    = E1_CLIENTE "
				cQuery += "   AND SA1.A1_LOJA   = E1_LOJA "
				cQuery += "   AND SA1.D_E_L_E_T_ = ' ' "

				cQuery += "  LEFT OUTER JOIN " + RetSqlName("SA6") + " SA6 "
				cQuery += "    ON SA6.A6_FILIAL = '" + xFilial("SA6") + "' "
				cQuery += "   AND SA6.A6_COD    = E1_PORTADO "
				cQuery += "   AND SA6.D_E_L_E_T_ = ' ' "

				cQuery += " WHERE DF1_FILIAL = '" + xFilial("DF1") + "' "
				cQuery += "   AND DF1_NUMAGE IN (" + cAgenda + ") "
				cQuery += "   AND DF1_ITEAGE IN (" + cItens + ") "
				cQuery += "   AND DF1.D_E_L_E_T_ = ' ' "
				cQuery += "   AND DF1.DF1_DOC <> '" + Space(Len(DF1->DF1_DOC)) + "' "
				cQuery += " ORDER BY E1_PREFIXO,E1_NUM,E1_TIPO"
				Aadd(aRet,{cAlias,aCampos[2],cQuery,.T.})
			EndIf
		Next nCntFor1
	EndIf

EndIf

Return aRet

/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥FunáÑo    ≥ TMSF76Mrk ≥ Autor ≥ Valdemar Roberto    ≥ Data ≥ 20/05/13  ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥DescriáÑo ≥ Marca/Desmarca registros                                   ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Sintaxe   ≥ TMSF76Mrk                                                  ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥ Uso      ≥ TMSAF76                                                    ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/

Function TMSF76Mrk()
Local aAreas    := {DF1->(GetArea()),GetArea()}
Local aListaThr := {}
Local cAlias    := oMarkAge:cAlias
Local cAliasQry := ""
Local cQuery    := ""
Local lMudou    := .F.
Local nLinha    := 0

DF1->(DbSetOrder(1))
If DF1->(DbSeek(xFilial("DF1") + (aBrowseDF1[1])->DF1_NUMAGE + (aBrowseDF1[1])->DF1_ITEAGE))
	If Empty(DF1->DF1_MRKPAN)
		RecLock("DF1",.F.)
		DF1->DF1_MRKPAN := cNumThread
		DF1->(MsUnlock())
		lMudou := .T.
	Else
		If DF1->DF1_MRKPAN != cNumThread
			aListaThr := GetUserInfoArray()
			If (nLinha := Ascan(aListaThr,{|x| StrZero(x[3],20) == DF1->DF1_MRKPAN})) == 0
				TMSF76Lim(DF1->DF1_MRKPAN)
				RecLock("DF1",.F.)
				DF1->DF1_MRKPAN := cNumThread
				DF1->(MsUnlock())
				lMudou := .T.
			Else
				Aviso(STR0003,STR0005 + AllTrim(aListaThr[nLinha,1]) + ".",{"Ok"}) //--"AtenÁ„o !"//--"Este agendamento j· est· sendo utilizado pelo usu·rio "
			EndIf
		Else
			RecLock("DF1",.F.)
			DF1->DF1_MRKPAN := Space(Len(DF1->DF1_MRKPAN))
			DF1->(MsUnlock())
			lMudou := .T.
		EndIf
	EndIf
EndIf

If lMudou
	If RecLock(oMarkAge:cAlias,.F.)
		(cAlias)->DF1_MRKPAN := DF1->DF1_MRKPAN
		(cAlias)->(MsUnlock())
	Endif
EndIf

oMarkAge:oBrowse:Refresh(.T.)

AEval(aAreas,{|x,y| RestArea(x) })

Return

/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥FunáÑo    ≥ TMSF76Rot ≥ Autor ≥ Valdemar Roberto    ≥ Data ≥ 20/05/13  ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥DescriáÑo ≥ Define trajeto                                             ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Sintaxe   ≥ TMSF76Rot                                                  ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥ Uso      ≥ TMSAF76                                                    ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/

Function TMSF76Rot(cAlias,aRota,cCodCli,cLojCli,cEndCli)
Local aRet       := Aclone(aRota)
Local aAreas     := {SA1->(GetArea()),DUL->(GetArea()),GetArea()}
Local aContrato  := {}
Local lTemEnd    := .T.
Local cDeCodCli  := ""
Local cDeLojCli  := ""
Local cAteCodCli := ""
Local cAteLojCli := ""
Local nKmTrecho  := 0
Local nKmUser    := 0

SA1->(DbSeek(xFilial("SA1") + cCodCli + cLojCli))
If Empty(cEndCli)
	lTemEnd := .F.
Else
	DUL->(DbSeek(xFilial("DUL") + cCodCli + cLojCli + cEndCli))
	lTemEnd := .T.
EndIf

If Ascan(aRet,{|x| x[2] + x[3] + x[4] == cCodCli + cLojCli + cEndCli}) == 0
	cSeqEnd := Soma1(cSeqEnd)
	If cSeqEnd == StrZero(1,Len(cSeqEnd))
		cDeCodCli := Space(Len(SA1->A1_COD))
		cDeLojCli := Space(Len(SA1->A1_LOJA))
	Else                                                                          
		cDeCodCli := aRet[Val(cSeqEnd) - 1,2]
		cDeLojCli := aRet[Val(cSeqEnd) - 1,3]
	EndIf
	cAteCodCli := SA1->A1_COD
	cAteLojCli := SA1->A1_LOJA

	DDO->(DbSetOrder(1))
	If DDO->(DbSeek(xFilial("DDO") + cDeCodCli + cDeLojCli + cAteCodCli + cAteLojCli))
		nKmTrecho := DDO->DDO_KM
	EndIf

	If ExistBlock("TMF76Tre")
		If cAlias == "DF1"
			nKmUser := ExecBlock("TMF76Tre",.F.,.F.,{DF1->DF1_CLIREM,DF1->DF1_LOJREM,DF1->DF1_CLIDES,DF1->DF1_LOJDES,DF1->DF1_CLIDEV,DF1->DF1_LOJDEV,;
													 DF1->DF1_NCONTR,,cDeCodCli,cDeLojCli,cAteCodCli,cAteLojCli,nKmTrecho})
		ElseIf cAlias == "DTC"
		    If DTC->DTC_CLIDEV <> DTC->DTC_CLICAL  
		    	aContrato := TMSContrat(DTC->DTC_CLICAL,DTC->DTC_LOJCAL,,,.F.,DTC->DTC_TIPFRE)
			Else				   		
				aContrato := TMSContrat(DTC->DTC_CLIDEV,DTC->DTC_LOJDEV,,,.F.,DTC->DTC_TIPFRE)
			EndIf			
			
			nKmUser := ExecBlock("TMF76Tre",.F.,.F.,{DTC->DTC_CLIREM,DTC->DTC_LOJREM,DTC->DTC_CLIDES,DTC->DTC_LOJDES,DTC->DTC_CLIDEV,DTC->DTC_LOJDEV,;
													 aContrato[1,1],,cDeCodCli,cDeLojCli,cAteCodCli,cAteLojCli,nKmTrecho})
		EndIf
		If ValType(nKmUser) != "N"
			nKmUser := 0
		EndIf
		nKmTrecho := nKmUser
	EndIf

	Aadd(aRet,{cSeqEnd,;
			   SA1->A1_COD,;
			   SA1->A1_LOJA,;
			   cEndCli,;
			   SA1->A1_NOME,;
			   Iif(lTemEnd,DUL->DUL_END,SA1->A1_END),;
			   Iif(lTemEnd,DUL->DUL_BAIRRO,SA1->A1_BAIRRO),;
			   Iif(lTemEnd,DUL->DUL_MUN,SA1->A1_MUN),;
			   Iif(lTemEnd,DUL->DUL_EST,SA1->A1_EST),;
			   nKmTrecho,;
			   .F.})
EndIf

AEval(aAreas,{|x,y| RestArea(x) })

Return Aclone(aRet)

/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥FunáÑo    ≥ TMSF76Cp1 ≥ Autor ≥ Valdemar Roberto    ≥ Data ≥ 20/05/13  ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥DescriáÑo ≥ Define campos                                              ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Sintaxe   ≥ TMSF76Cp1                                                  ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥ Uso      ≥ TMSAF76                                                    ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/

Function TMSF76Cp1(nAcao,cAlias)
Local aRet        := {}
Local aCposWrk    := {}
Local lTMF76CPO   := ExistBlock("TMF76CPO")
Local aCposWrkBkp := {}

If nAcao == 1
	aCposWrk  := {{"DF0_STATUS","DF0_STATUS","DF0_STATUS"},{"DF1_STACOL","DF1_STACOL","DF1_STACOL"},{"DF1_FILORI","DF1_FILORI","DF1_FILORI"},{"DF1_NUMAGE","DF1_NUMAGE","DF1_NUMAGE"},;
				  {"DF1_ITEAGE","DF1_ITEAGE","DF1_ITEAGE"},{"DF1_DATPRC","DF1_DATPRC","DF1_DATPRC"},{"DF1_HORPRC","DF1_HORPRC","DF1_HORPRC"},;
				  {"DF1_CLIREM","DF1_CLIREM","DF1_CLIREM"},{"DF1_LOJREM","DF1_LOJREM","DF1_LOJREM"},{"A1_NOME","SA1REM.A1_NOME","NOMEREM"},;
				  {"DF1_CDRORI","DF1_CDRORI","DF1_CDRORI"},{"DF1_CLIDES","DF1_CLIDES","DF1_CLIDES"},{"DF1_LOJDES","DF1_LOJDES","DF1_LOJDES"},;
				  {"A1_NOME","SA1DES.A1_NOME","NOMEDES"}  ,{"DF1_CDRDES","DF1_CDRDES","DF1_CDRDES"},{"R_E_C_N_O_","DF1.R_E_C_N_O_","REGIST"}}
	aRet := TMSF76Cp2(aCposWrk)
ElseIf nAcao == 2
	If cAlias == "DTQ"
		aCposWrk  := {{"LEGENDA","DTQ_STATUS","DTQ_STATUS"},{"DTQ_FILORI","DTQ_FILORI","DTQ_FILORI"},{"DTQ_VIAGEM","DTQ_VIAGEM","DTQ_VIAGEM"},{"DTQ_SERTMS","DTQ_SERTMS","SERTMS"},;
					  {"DTQ_TIPVIA","DTQ_TIPVIA","DTQ_TIPVIA"},{"DTQ_ROTA","DTQ_ROTA","DTQ_ROTA"},;
					  {"DA8_DESC","DA8_DESC","DA8_DESC"}      ,{"DTQ_DATGER","DTQ_DATGER","DTQ_DATGER"},{"DTQ_HORGER","DTQ_HORGER","DTQ_HORGER"},;
					  {"R_E_C_N_O_","DTQ.R_E_C_N_O_","REGIST"}}
	ElseIf cAlias == "DF8"
		aCposWrk  := {{"DF8_FILORI","DF8_FILORI","DF8_FILORI"},{"DF8_NUMPRG","DF8_NUMPRG","DF8_NUMPRG"},{"DF8_VIAGEM","DF8_VIAGEM","DF8_VIAGEM"},;
					  {"DF8_SERTMS","DF8_SERTMS","SERTMS"}    ,{"DF8_TIPTRA","DF8_TIPTRA","TIPTRA"}    ,{"DF8_STATUS","DF8_STATUS","DF8_STATUS"},;
					  {"DF8_ROTA","DF8_ROTA","DF8_ROTA"}      ,{"DA8_DESC","DA8_DESC","DA8_DESC"}      ,{"DF8_DATGER","DF8_DATGER","DF8_DATGER"},;
					  {"DF8_HORGER","DF8_HORGER","DF8_HORGER"},{"R_E_C_N_O_","DF8.R_E_C_N_O_","REGIST"}}
	ElseIf cAlias == "DF0"
		aCposWrk  := {{"LEGENDA","DF0_STATUS","DF0_STATUS"},{"DF0_NUMAGE","DF0_NUMAGE","DF0_NUMAGE"},{"DF0_DDD","DF0_DDD","DF0_DDD"},{"DF0_TEL","DF0_TEL","DF0_TEL"},;
					  {"DUE_NOME","DUE.DUE_NOME","NOMESOL"}   ,{"DF0_QTDITE","DF0_QTDITE","DF0_QTDITE"},{"DF0_QTDCON","DF0_QTDCON","DF0_QTDCON"},;
					  {"DF0_DATCAD","DF0_DATCAD","DF0_DATCAD"},{"DF0_DATCAN","DF0_DATCAN","DF0_DATCAN"},{"R_E_C_N_O_","DF0.R_E_C_N_O_","REGIST"}}
	ElseIf cAlias == "DT5"
		aCposWrk  := {{"LEGENDA","DT5_STATUS","DT5_STATUS"}   ,{"DT5_FILORI","DT5_FILORI","DT5_FILORI"}   ,{"DT5_NUMSOL","DT5_NUMSOL","DT5_NUMSOL"},;
					  {"DT5_DATSOL","DT5_DATSOL","DT5_DATSOL"}   ,{"DT5_HORSOL","DT5_HORSOL","DT5_HORSOL"},{"DT5_DDD","DT5_DDD","DT5_DDD"},;
					  {"DT5_TEL","DT5_TEL","DT5_TEL"}            ,{"DUE_NOME","DUE.DUE_NOME","NOMESOL"}   ,{"DT5_CDRORI","DT5_CDRORI","DT5_CDRORI"},;
					  {"DUY_DESCRI","DUYORI.DUY_DESCRI","REGORI"},{"DT5_CDRDCA","DT5_CDRDCA","DT5_CDRDCA"},{"DT5_REGDCA","DUYDCA.DUY_DESCRI","DT5_REGDES"},;
					  {"DT5_DATPRV","DT5_DATPRV","DT5_DATPRV"}   ,{"DT5_HORPRV","DT5_HORPRV","DT5_HORPRV"},{"DT5_FILDOC","DT5_FILDOC","DT5_FILDOC"},;
					  {"DT5_DOC","DT5_DOC","DT5_DOC"}            ,{"DT5_SERIE","DT5_SERIE","DT5_SERIE"}   ,{"DT5_CLIDEV","DT5_CLIDEV","DT5_CLIDEV"},;
					  {"DT5_LOJDEV","DT5_LOJDEV","DT5_LOJDEV"}   ,{"A1_NOME","SA1.A1_NOME","NOMEDEV"}     ,{"R_E_C_N_O_","DT5.R_E_C_N_O_","REGIST"}}
	ElseIf cAlias == "DTC"
		aCposWrk  := {{"LEGENDA","DTC_STATUS","DTC_STATUS"},{"DTC_CLIREM","DTC_CLIREM","DTC_CLIREM"},{"DTC_LOJREM","DTC_LOJREM","DTC_LOJREM"},{"A1_NOME","SA1REM.A1_NOME","NOMEREM"},;
					  {"DTC_NUMNFC","DTC_NUMNFC","DTC_NUMNFC"},{"DTC_SERNFC","DTC_SERNFC","DTC_SERNFC"},{"DTC_CODPRO","DTC_CODPRO","DTC_CODPRO"},;
					  {"B1_DESC","SB1.B1_DESC","DESCPRO"}     ,{"DTC_CLIDES","DTC_CLIDES","DTC_CLIDES"},{"DTC_LOJDES","DTC_LOJDES","DTC_LOJDES"},;
					  {"A1_NOME","SA1DES.A1_NOME","NOMEDES"}  ,{"DTC_DATENT","DTC_DATENT","DTC_DATENT"},{"DTC_EMINFC","DTC_EMINFC","DTC_EMINFC"},;
					  {"DTC_QTDVOL","DTC_QTDVOL","DTC_QTDVOL"},{"DTC_PESO","DTC_PESO","DTC_PESO"}      ,{"DTC_VALOR","DTC_VALOR","DTC_VALOR"},;
					  {"DTC_FILDOC","DTC_FILDOC","DTC_FILDOC"},{"DTC_DOC","DTC_DOC","DTC_DOC"}         ,{"DTC_SERIE","DTC_SERIE","DTC_SERIE"},;
					  {"DTC_FILORI","DTC_FILORI","DTC_FILORI"},{"DTC_LOTNFC","DTC_LOTNFC","DTC_LOTNFC"},{"R_E_C_N_O_","DTC.R_E_C_N_O_","REGIST"}}
	ElseIf cAlias == "DTP"
		aCposWrk  := {{"LEGENDA","DTP_STATUS","DTP_STATUS"},{"DTP_FILORI","DTP_FILORI","DTP_FILORI"},{"DTP_LOTNFC","DTP_LOTNFC","DTP_LOTNFC"},{"DTP_DATLOT","DTP_DATLOT","DTP_DATLOT"},;
					  {"DTP_HORLOT","DTP_HORLOT","DTP_HORLOT"},{"DTP_QTDLOT","DTP_QTDLOT","DTP_QTDLOT"},{"DTP_QTDDIG","DTP_QTDDIG","DTP_QTDDIG"},;
					  {"DTP_VIAGEM","DTP_VIAGEM","DTP_VIAGEM"},{"DTP_TIPLOT","DTP_TIPLOT","DTP_TIPLOT"},{"R_E_C_N_O_","DTP.R_E_C_N_O_","REGIST"}}
	ElseIf cAlias == "DTX"
		aCposWrk  := {{"LEGENDA","DTX_NUMCTC","DTXLEGENDA"},{"DTX_FILMAN","DTX_FILMAN","DTX_FILMAN"},{"DTX_MANIFE","DTX_MANIFE","DTX_MANIFE"},{"DTX_FILORI","DTX_FILORI","DTX_FILORI"},;
					  {"DTX_VIAGEM","DTX_VIAGEM","DTX_VIAGEM"},{"DTX_DATMAN","DTX_DATMAN","DTX_DATMAN"},{"DTX_HORMAN","DTX_HORMAN","DTX_HORMAN"},;
					  {"DTX_QTDDOC","DTX_QTDDOC","DTX_QTDDOC"},{"DTX_QTDVOL","DTX_QTDVOL","DTX_QTDVOL"},{"DTX_PESO","DTX_PESO","DTX_PESO"},;
					  {"DTX_PESOM3","DTX_PESOM3","DTX_PESOM3"},{"DTX_PESCOB","DTX_PESCOB","DTX_PESCOB"},{"DTX_VALMER","DTX_VALMER","DTX_VALMER"},;
					  {"DTX_FILDCA","DTX_FILDCA","DTX_FILDCA"},{"DTX_NUMCTC","DTX_NUMCTC","DTX_NUMCTC"},{"R_E_C_N_O_","DTX.R_E_C_N_O_","REGIST"}}
	ElseIf cAlias == "DTY"
		aCposWrk  := {{"LEGENDA","DTY_STATUS","DTY_STATUS"},{"DTY_FILORI","DTY_FILORI","DTY_FILORI"},{"DTY_VIAGEM","DTY_VIAGEM","DTY_VIAGEM"},;
					  {"DTY_NUMCTC","DTY_NUMCTC","DTY_NUMCTC"},{"DTY_DATCTC","DTY_DATCTC","DTY_DATCTC"},{"DTY_HORCTC","DTY_HORCTC","DTY_HORCTC"},;
					  {"DTY_CODFOR","DTY_CODFOR","DTY_CODFOR"},{"DTY_LOJFOR","DTY_LOJFOR","DTY_LOJFOR"},{"A2_NOME","SA2FOR.A2_NOME","NOMEFOR"}  ,;
 	  				  {"DTY_CODMOT","DTY_CODMOT","DTY_CODMOT"},{"DA4_NOME","DA4.DA4_NOME","NOMEMOT"}   ,{"DTY_QTDPER","DTY_QTDPER","DTY_QTDPER"},;
					  {"DTY_QTDKM","DTY_QTDKM","DTY_QTDKM"}   ,{"DTY_CODFAV","DTY_CODFAV","DTY_CODFAV"},{"DTY_LOJFAV","DTY_LOJFAV","DTY_LOJFAV"},;
					  {"A2_NOME","SA2FAV.A2_NOME","NOMEFAV"}  ,{"R_E_C_N_O_","DTY.R_E_C_N_O_","REGIST"}}
	ElseIf cAlias == "DT6"
		aCposWrk  := {{"LEGENDA","DT6_STATUS","DT6_STATUS"} ,{"DT6_FILDOC","DT6_FILDOC","DT6_FILDOC"},{"DT6_DOC","DT6_DOC","DT6_DOC"}         ,;
					  {"DT6_SERIE","DT6_SERIE","DT6_SERIE"}    ,{"DT6_DATEMI","DT6_DATEMI","DT6_DATEMI"},{"DT6_HOREMI","DT6_HOREMI","DT6_HOREMI"},;
					  {"DT6_CLIREM","DT6_CLIREM","DT6_CLIREM"} ,{"DT6_LOJREM","DT6_LOJREM","DT6_LOJREM"},{"A1_NOME","SA1REM.A1_NOME","NOMEREM"}  ,;
					  {"DT6_CLIDES","DT6_CLIDES","DT6_CLIDES"} ,{"DT6_LOJDES","DT6_LOJDES","DT6_LOJDES"},{"A1_NOME","SA1DES.A1_NOME","NOMEDES"}   ,;
					  {"DT6_VOLORI","DT6_VOLORI","DT6_VOLORI"} ,{"DT6_PESO","DT6_PESO","DT6_PESO"}      ,{"DT6_PESOM3","DT6_PESOM3","DT6_PESOM3"},;
					  {"DT6_VALMER","DT6_VALMER","DT6_VALMER"} ,{"R_E_C_N_O_","DT6.R_E_C_N_O_","REGIST"}}
	ElseIf cAlias == "DUA"
		aCposWrk  := {{"DUA_FILDOC","DUA_FILDOC","DUA_FILDOC"},{"DUA_DOC","DUA_DOC","DUA_DOC"}         ,{"DUA_SERIE","DUA_SERIE","DUA_SERIE"},;
					  {"DUA_FILORI","DUA_FILORI","DUA_FILORI"},{"DUA_VIAGEM","DUA_VIAGEM","DUA_VIAGEM"},{"DUA_FILOCO","DUA_FILOCO","DUA_FILOCO"},;
					  {"DUA_NUMOCO","DUA_NUMOCO","DUA_NUMOCO"},{"DUA_SEQOCO","DUA_SEQOCO","DUA_SEQOCO"},{"DUA_DATOCO","DUA_DATOCO","DUA_DATOCO"},;
					  {"DUA_HOROCO","DUA_HOROCO","DUA_HOROCO"},{"DUA_CODOCO","DUA_CODOCO","DUA_CODOCO"},{"DT2_DESCRI","DT2.DT2_DESCRI","DESOCO"},;
					  {"R_E_C_N_O_","DUA.R_E_C_N_O_","REGIST"}}
	ElseIf cAlias == "DTW"
		aCposWrk  := {{"LEGENDA","DTW_STATUS","DTW_STATUS"} ,{"DTW_FILORI","DTW_FILORI","DTW_FILORI"}  ,{"DTW_VIAGEM","DTW_VIAGEM","DTW_VIAGEM"}  ,;
					  {"DTW_SEQUEN","DTW_SEQUEN","DTW_SEQUEN"} ,{"DTW_DATPRE","DTW_DATPRE","DTW_DATPRE"}  ,{"DTW_HORPRE","DTW_HORPRE","DTW_HORPRE"}  ,;
					  {"DTW_HORREA","DTW_HORREA","DTW_HORREA"} ,{"DTW_SERVIC","SX5SER.X5_DESCRI","SERVIC"},{"DTW_TAREFA","SX5TAR.X5_DESCRI","TAREFA"},;
					  {"DTW_DATREA","DTW_DATREA","DTW_DATREA"} ,{"DTW_ATIVID","SX5ATI.X5_DESCRI","ATIVID"},{"R_E_C_N_O_","DTW.R_E_C_N_O_","REGIST"}}
	ElseIf cAlias == "DE5"
		aCposWrk  := {{"DE5_CGCREM","DE5_CGCREM","DE5_CGCREM"},{"A1_NOME","SA1REM.A1_NOME","NOMEREM"}  ,{"DE5_DOC","DE5_DOC","DE5_DOC"},;
					  {"DE5_SERIE","DE5_SERIE","DE5_SERIE"}   ,{"DE5_CGCDES","DE5_CGCDES","DE5_CGCDES"},{"A1_NOME","SA1DES.A1_NOME","NOMEDES"},;
					  {"DE5_TIPTRA","DE5_TIPTRA","TIPTRA"}    ,{"DE5_TIPFRE","DE5_TIPFRE","TIPFRE"}    ,{"DE5_EMINFC","DE5_EMINFC","DE5_EMINFC"},;
					  {"DE5_CODPRO","DE5_CODPRO","DE5_CODPRO"},{"B1_DESC","SB1.B1_DESC","DESCPRO"}     ,{"R_E_C_N_O_","DE5.R_E_C_N_O_","REGIST"}}
	ElseIf cAlias == "DU1"
		aCposWrk  := {{"DU1_FILDOC","DU1_FILDOC","DU1_FILDOC"},{"DU1_DOC","DU1_DOC","DU1_DOC"}         ,{"DU1_SERIE","DU1_SERIE","DU1_SERIE"},;
					  {"DU1_CODCLI","DU1_CODCLI","DU1_CODCLI"},{"DU1_LOJCLI","DU1_LOJCLI","DU1_LOJCLI"},{"A1_NOME","SA1.A1_NOME","NOMECLI"},;
					  {"DU1_NUMNFC","DU1_NUMNFC","DU1_NUMNFC"},{"DU1_SERNFC","DU1_SERNFC","DU1_SERNFC"},{"DU1_LOTCET","DU1_LOTCET","DU1_LOTCET"},;
					  {"DU1_DATLOT","DU1_DATLOT","DU1_DATLOT"},{"R_E_C_N_O_","DU1.R_E_C_N_O_","REGIST"}}
	ElseIf cAlias == "SE1"
		aCposWrk  := {{"LEGENDA","E1_SITFAT","E1_SITFAT"},{"E1_PREFIXO","E1_PREFIXO","E1_PREFIXO"},{"E1_NUM","E1_NUM","E1_NUM"}    ,;
					  {"E1_TIPO","E1_TIPO","E1_TIPO"}	 	 ,{"E1_CLIENTE","E1_CLIENTE","E1_CLIENTE"},{"E1_LOJA","E1_LOJA","E1_LOJA"}      	  ,;
					  {"A1_NOME","SA1.A1_NOME","NOMECLI"}	 ,{"E1_EMISSAO","E1_EMISSAO","E1_EMISSAO"},{"E1_VENCTO","E1_VENCTO","E1_VENCTO"},;
					  {"E1_VALOR","E1_VALOR","E1_VALOR"} 	 ,{"E1_SALDO","E1_SALDO","E1_SALDO"}		,{"E1_PORTADO","E1_PORTADO","E1_PORTADO"},;
					  {"A6_NOME","SA6.A6_NOME","NOMEBCO"}   ,{"E1_SITUACA","E1_SITUACA","E1_SITUACA"},{"R_E_C_N_O_","SE1.R_E_C_N_O_","REGIST"}}
	EndIf
	
	//Ponto de entrada para adicionar outros campos nas abas do painel de agendamento
	If lTMF76CPO
		aCposWrkBkp := aCposWrk
		aCposWrk := ExecBlock("TMF76CPO",.F.,.F.,{ aCposWrk, cAlias })
		If !ValType(aCposWrk) == "A"
			aCposWrk := aCposWrkBkp	
		EndIf
	EndIf
	
	If !Empty(aCposWrk)
		aRet := TMSF76Cp2(aCposWrk)
	EndIf
EndIf

Return Aclone(aRet)

/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥FunáÑo    ≥ TMSF76Cp2 ≥ Autor ≥ Valdemar Roberto    ≥ Data ≥ 20/05/13  ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥DescriáÑo ≥ Define campos                                              ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Sintaxe   ≥ TMSF76Cp2                                                  ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥ Uso      ≥ TMSAF76                                                    ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/

Function TMSF76Cp2(aCposWrk)
Local nCntFor1 := 0
Local nCntFor2 := 0
Local aRet     := {"",{}}
Local aLista1  := {}
Local aLista2  := {}

SX3->(DbSetOrder(2))
For nCntFor1 := 1 To Len(aCposWrk)
	If SX3->(Dbseek(aCposWrk[nCntFor1,1])) .Or. AllTrim(aCposWrk[nCntFor1,1]) == "R_E_C_N_O_" .Or. AllTrim(aCposWrk[nCntFor1,1]) == "LEGENDA"
		If AllTrim(aCposWrk[nCntFor1,1]) $ "DTQ_SERTMS:DE5_TIPTRA:DF8_SERTMS:DF8_TIPTRA"
			aLista1 := TmsValField(aCposWrk[nCntFor1,1],.F.,,.F.,.T.)
			aLista2 := {}
			For nCntFor2 := 1 To Len(aLista1)
				Aadd(aLista2,aLista1[nCntfor2,1] + "=" + aLista1[nCntfor2,2])
			Next nCntFor2
			Aadd(aRet[2],{aCposWrk[nCntFor1,3],RetTitle(SX3->X3_CAMPO),SX3->X3_TIPO,30,SX3->X3_DECIMAL,SX3->X3_PICTURE,aLista2})
		ElseIf AllTrim(aCposWrk[nCntFor1,1]) == "R_E_C_N_O_"
			Aadd(aRet[2],{aCposWrk[nCntFor1,3],"Registro","N",10,0,"@E 9999999999",{}})  
		ElseIf AllTrim(aCposWrk[nCntFor1,1]) == "LEGENDA"			
			Aadd(aRet[2],{aCposWrk[nCntFor1,3],"LEGENDA",'O',SX3->X3_TAMANHO,SX3->X3_DECIMAL,SX3->X3_PICTURE,StrToKArr(SX3->X3_CBOX,";")})
		Else
			Aadd(aRet[2],{aCposWrk[nCntFor1,3],RetTitle(SX3->X3_CAMPO),SX3->X3_TIPO,SX3->X3_TAMANHO,SX3->X3_DECIMAL,SX3->X3_PICTURE,StrToKArr(SX3->X3_CBOX,";")})
		EndIf                                            
		If AllTrim(aCposWrk[nCntFor1,2]) <> "DTC_STATUS"
			aRet[1] += aCposWrk[nCntFor1,2] + " " + aCposWrk[nCntFor1,3] + ","
		EndIf	
	EndIf
Next nCntFor1
aRet[1] := Left(aRet[1],Len(aRet[1]) - 1)

Return Aclone(aRet)

/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥FunáÑo    ≥ TMSF76DUD≥ Autor ≥ Valdemar Roberto      ≥ Data ≥ 18/09/13 ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥DescriáÑo ≥ Pesquisa DUD                                               ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Sintaxe   ≥ TMSF76DUD                                                  ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥ Uso      ≥ TMSAF76                                                    ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/

Function TMSF76DUD(cFilDoc,cDoc,cSerie,cTipTra,cSerTMS)
Local lRet      := .T.
Local aAreas    := {GetArea()}
Local cQuery    := ""
Local cAliasDUD := ""
Local cViagem   := Space(Len(DUD->DUD_VIAGEM)) 
Local cPanStatus   := StrZero(1,Len(DUD->DUD_STATUS)) 

If cSerTms $ "2|3" 
	cPanStatus := '4'
EndIf

DEFAULT cFilDoc := ""
DEFAULT cDoc    := ""
DEFAULT cSerie  := ""
DEFAULT cTipTra := ""
DEFAULT cSerTMS := ""

cAliasDUD := GetNextAlias()
cQuery := "SELECT DUD.R_E_C_N_O_ REGDUD, DUD.DUD_VIAGEM "
cQuery += "  FROM " + RetSqlName("DUD") + " DUD "
cQuery += " WHERE DUD_FILIAL = '" + xFilial("DUD") + "' "
cQuery += "   AND DUD_FILDOC = '" + cFilDoc + "' "
cQuery += "   AND DUD_DOC    = '" + cDoc + "' "
cQuery += "   AND DUD_SERIE  = '" + cSerie + "' "
cQuery += "   AND DUD_TIPTRA = '" + cTipTra + "' "
cQuery += "   AND DUD_SERTMS = '" + cSerTMS + "' "
If cSerTms == '1'
	cQuery += "   AND DUD_VIAGEM = '" + cViagem + "' "
Else
	cQuery += "   AND DUD_VIAGEM  <> ' '	"
EndIf	
cQuery += "   AND DUD_STATUS = '" + cPanStatus + "' "
cQuery += "   AND DUD.D_E_L_E_T_ = ' ' "
cQuery := ChangeQuery(cQuery)
DbUseArea(.T.,'TOPCONN',TCGENQRY(,,cQuery),cAliasDUD,.T.,.T.)
If ((cAliasDUD)->(Eof()) .Or. Empty((cAliasDUD)->REGDUD))
	If cSerTms == '1'
		lRet := .F.
	EndIf	
ElseIf cSerTms $ "2|3"
	lRet := .F.		
EndIf

//Para viagem de Transferencia e Entrega se encontrar a clausula retorno .F.
(cAliasDUD)->(DbCloseArea())

AEval(aAreas,{|x,y| RestArea(x) })

Return lRet

	/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥Programa  ≥MenuDef   ≥ Autor ≥ Marco Bianchi         ≥ Data ≥01/09/2006≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥DescriáÖo ≥ Utilizacao de menu Funcional                               ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Retorno   ≥Array com opcoes da rotina.                                 ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Parametros≥Parametros do array a Rotina:                               ≥±±
±±≥          ≥1. Nome a aparecer no cabecalho                             ≥±±
±±≥          ≥2. Nome da Rotina associada                                 ≥±±
±±≥          ≥3. Reservado                                                ≥±±
±±≥          ≥4. Tipo de TransaáÑo a ser efetuada:                        ≥±±
±±≥          ≥    1 - Pesquisa e Posiciona em um Banco de Dados           ≥±±
±±≥          ≥    2 - Simplesmente Mostra os Campos                       ≥±±
±±≥          ≥    3 - Inclui registros no Bancos de Dados                 ≥±±
±±≥          ≥    4 - Altera o registro corrente                          ≥±±
±±≥          ≥    5 - Remove o registro corrente do Banco de Dados        ≥±±
±±≥          ≥5. Nivel de acesso                                          ≥±±
±±≥          ≥6. Habilita Menu Funcional                                  ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥   DATA   ≥ Programador   ≥Manutencao efetuada                         ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/
Static Function MenuDef76()
Local nCntFor1 := 0
Local aRotinas := {}
Local aRot     := {}
Local aFontes  := {{"Agendamento","TMSAF05" ,"MENUDEF" ,.T.,"DF0"},;
					   {"Coletas"    	,"TMSA460" ,"MENUDEF" ,.T.,"DT5"},;
					   {"EDI"   	  	,"TMSAE55" ,"MENUDEF" ,.T.,"DE5"},;
					   {"Nfs Cliente"	,"TMSA050" ,"MENUDEF" ,.T.,"DTC"},;
					   {"C·lculo"    	,"TMSA200" ,"MENUDEF" ,.T.,"DTP"},;
					   {"Viagem"     	,"TMSA144B","MENUDEF" ,.T.,"DTQ"},;
					   {"Manifesto"   ,"TMSA190" ,+"MENUDEF" ,.T.,"DTX"},;
					   {"Cont Carret"	,"TMSA250" ,"MENUDEF" ,.T.,"DTY"},;
					   {"OperaÁıes"  	,"TMSA350" ,"MenuD350",.F.,"DTW"},;
					   {"OcorrÍncias"	,"TMSA360" ,"MENUDEF" ,.T.,"DUA"},;
					   {"Cmp Entrega"	,"TMSA570" ,"MENUDEF" ,.T.,"DU1"},;
					   {"Faturas"    	,"TMSA850" ,"MENUDEF" ,.T.,"SE1"},;
					   {"Manut Docto" ,"TMSA500" ,"MENUDEF" ,.T.,"DT6"}}
 
For nCntFor1 := 1 To Len(aFontes)
	If aFontes[nCntFor1,4]
		aRot := &("STATICCALL(" + aFontes[nCntFor1,2] + "," + aFontes[nCntFor1,3] + ")")
	Else
		aRot := &(aFontes[nCntFor1,3] + "()")
	EndIf 
	If aFontes[nCntFor1,2] == 'TMSA144B'
		Aadd(aRot,{'Legenda','TmsA140Leg',0,Len(aRot)+1,0,.F.})
	ElseIf aFontes[nCntFor1,2] == 'TMSA050'                       
		Aadd(aRot,{'Legenda','TmsA170Leg',0,Len(aRot)+1,0,.F.})
	ElseIf aFontes[nCntFor1,2] == 'TMSA250'
		Aadd(aRot,{'Legenda','TmsA250Leg("DTY")',0,Len(aRot)+1,0,.F.})		
	EndIf
	If IsAutUsr(1,aFontes[nCntFor1,2])
		Aadd(aRotinas,{aFontes[nCntFor1,5],aFontes[nCntFor1,1],Aclone(aRot),aFontes[nCntFor1,2]})
		Aadd(aPaineis,{,,Array(Len(aRot))})
	Endif
Next nCntFor1

Return(aRotinas)

//-- Mapa do Vetor aFontes
//-- 01 - Titulo do Folder
//-- 02 - Nome do Fonte
//-- 03 - Nome da Rotina Dentro do Fonte
//-- 04 - Indica se a Rotina È Estatica ou n„o
//-- 05 - Alias do Browse Original

//-- Mapa do Vetor aRotinas
//-- 01 - Alias do Filtro do Browse
//-- 02 - Titulo do Folder
//-- 03 - Vetor aRotina do Fonte
//-- 04 - Nome do Fonte do Folder

//-- Mapa do Vetor aPaineis
//-- 01 - Objeto do Painel de cada Folder
//-- 02 - Objeto Browse do Painel de cada Folder
//-- 03 - Vetor com os Objetos dos Botoes de cada Folder de cada Painel
//--------------------------------------------------------------------------

/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥Programa  ≥IsAutUsr  ≥ Autor ≥ Izac S. Ciszevski     ≥ Data ≥01/09/2013≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥DescriáÖo ≥ Verifica se o usu·rio tem permiss„o para acesssar rotina   ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Retorno   ≥lRet                                                        ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Parametros≥                                                            ≥±±
±±≥          ≥1. nMode   - 1- Aba - 2- bot„o                              ≥±±
±±≥          ≥2. cRotina - Nome da Rotina a ser localizada. nMode:=1      ≥±±
±±≥          ≥3. nFolder - N˙mero do folder. nMode:=2                     ≥±±
±±≥          ≥4. nBotao  - N˙mero do bot„o.  nMode:=2                     ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥   DATA   ≥ Programador   ≥Manutencao efetuada                         ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/
Static Function IsAutUsr(nMode,cRotina, nFolder, nBotao)
Local lRet:=.F.
Local cAccess :=''
Local cMessage:=''

If nMode == 1
   If FwChkFuncAccess(cRotina,,.F.)
      lRet:=.T.
   EndIf
Else
   If FwChkFuncAccess(aRotinas[nFolder][4],,.F.,@cAccess,cMessage,__cUserId,.T.,aRotinas[nFolder,3],nBotao)
      lRet:=.T.
   EndIf
Endif

Return lRet

/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥FunáÑo    ≥ TMSF76Fldr≥ Autor ≥ Izac S. Ciszevski   ≥ Data ≥ 24/09/13  ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥DescriáÑo ≥ Atualiza o Folder ativo                                    ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Sintaxe   ≥ TMSF76Fldr()                                               ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥ Uso      ≥ TMSAF76                                                    ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/
Function TMSF76Fldr() 
	If Len(aBrowseOpe) > 0
		If aBrowseOpe[nFldr,4]
			aBrowseOpe[nFldr,4]:= .F.
			cNomeCampo := aBrowseOpe[nFldr][2][1][1]
			(aPaineis[nFldr,2]:Alias())->(DbCloseArea())
			aPaineis[nFldr,2]:SetAlias(aBrowseOpe[nFldr,1])
			aPaineis[nFldr,2]:SetQuery(aBrowseOpe[nFldr,3])
			aPaineis[nFldr,2]:DeActivate(.T.)
			aPaineis[nFldr,2]:Activate()
			aPaineis[nFldr,2]:GoTop()
		EndIf
	Else
		Help('',1,'TMSAF7605',,,03,00) //-- Usu·rio sem permiss„o na rotina. Verifique os acessos.
	EndIf	
Return 

/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥FunáÑo    ≥ TMSF76Leg≥ Autor ≥ Leandro Paulino     ≥ Data ≥ 24/09/13  ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥DescriáÑo ≥ Monta Legenda da rotina ativa                              ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Sintaxe   ≥ TMSF76Leg()                                               ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥ Uso      ≥ TMSAF76                                                    ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/
Function TMSAF76Leg(cConteudo)
Local aCores := {}
Local cCor 	 := 'BR_PRETO'
Local cResult:= ""
Local nPos 	 := 0                

Default cConteudo := ""
If cNomeCampo == 'DF0_STATUS'
	aCores := TMSAF05Cor()
	nPos := Ascan(aCores, {|x| (x[1]) == cNomeCampo+'=='+"'"+AllTrim(cConteudo)+"'"} ) 
ElseIf cNomeCampo == 'DT5_STATUS'
	aCores := TMSA460Cor()                                                             
	nPos := Ascan(aCores, {|x| (x[1]) == cNomeCampo+'=='+"'"+AllTrim(cConteudo)+"'"} ) 
 ElseIf cNomeCampo == 'DTC_STATUS'
	aCores := TMSA050Cor()	                                                                  	
	CResult := TMS050Stlt(Eval(cFilOriDTC),Eval(cLotNFcDTC))                                         	
	nPos := Ascan(aCores, {|x| (x[1]) == "TMS050STLT(DTC->DTC_FILORI, DTC->DTC_LOTNFC)==" + "'" + AllTrim(cResult)+"'"} )
ElseIf cNomeCampo == 'DTP_STATUS'
	aCores := TMSA200Cor()                                                             
	nPos := Ascan(aCores, {|x| (x[1]) == cNomeCampo+'=='+"'"+AllTrim(cConteudo)+"'"} ) 
ElseIf cNomeCampo == 'DTQ_STATUS'
	aCores := TMSA140Cor()                                                             
	nPos := Ascan(aCores,{|x| (x[1]) == cNomeCampo+'=='+"'"+AllTrim(cConteudo)+"'"} ) 
ElseIf cNomeCampo == 'DTXLEGENDA'
	If !Empty(cConteudo)
		cCor := 'BR_VERMELHO'
	Else
		cCor := 'BR_VERDE'			
	EndIf	                                                                            	
ElseIf cNomeCampo == 'DTY_STATUS'
	aCores := TMSA250Cor()                                                             
	nPos := Ascan(aCores,{|x| (x[1]) == cNomeCampo+'=='+"'"+AllTrim(cConteudo)+"'"} ) 
ElseIf cNomeCampo = 'DTW_STATUS'	
	aCores := TMSA350Cor()
	nPos := Ascan(aCores,{|x| (x[1]) == cNomeCampo+'=='+"'"+AllTrim(cConteudo)+"'"} ) 
ElseIf cNomeCampo = 'DT6_STATUS'
	If ValType(cFilDocDT6) == 'B'
		cFilDocDT6 := Eval(cFilDocDT6)
	EndIf
	If ValType(cDocDT6) == 'B'
		cDocDT6    := Eval(cDocDT6)
	EndIf	
	If ValType(cSerieDT6) == 'B'
		cSerieDT6  := Eval(cSerieDT6)
	EndIf	
	If cConteudo == '1' .Or. TMSStatCol(cFilDocDT6,cDocDT6,cSerieDT6,'1')
		cCor := "BR_VERDE"  	//--Em Aberto
	ElseIf cConteudo == '2' .Or. 	TMSStatCol(cFilDocDT6,cDocDT6,cSerieDT6,'2')
		cCor := "BR_VERMELHO"//--Em Aberto 
	ElseIf cConteudo == '3' .Or. 	TMSStatCol(cFilDocDT6,cDocDT6,cSerieDT6,'3')
		cCor := "BR_AMARELO"	//--Em Transito
	ElseIf (cConteudo == '4' .And. cSerieDT6 <> 'COL') .Or. TMSStatCol(cFilDocDT6,cDocDT6,cSerieDT6,'5') 
	   cCor := "BR_LARANJA" //--Chega Parcial ###Documento Informado
	ElseIf (cConteudo == '5' .And. cSerieDT6 <> 'COL') .Or. TMSStatCol(cFilDocDT6,cDocDT6,cSerieDT6,'4') 
		cCor := "BR_AZUL"	//-- Chegada final   ### Encerrada
	ElseIf cConteudo == '6'
		cCor := "BR_CINZA" //--Indicado para Coleta			
	ElseIf cConteudo == '7'
		cCor := "BR_MARRON" //--Entregue
	ElseIf TMSStatCol(cFilDocDT6,cDocDT6,cSerieDT6,'9')	
		cCor := "BR_PRETO"	//-- Ordem de Coleta Cancelada
	ElseIf cConteudo == '8'
		cCor := "BR_PINK" //Entrega Parcial
	ElseIf cConteudo == '9'
		cCor := "BR_CANCEL" //Anulado
	ElseIf cConteudo == 'A'
		cCor := "BR_BRANCO" //Retorno Total
	EndIf	       
ElseIf cNomeCampo == 'E1_SITFAT'               
	If ValType(nSaldoSE1) == "B"
		nSaldoSE1 := Eval(nSaldoSE1)
	EndIf	                         
	If ValType(nValorSE1) == "B"   
		nValorSE1 := Eval(nValorSE1)
	EndIf
	If ValType(cSitSE1) == "B"
		cSitSE1 := Eval(cSitSE1)
	EndIf
	If cConteudo == '3'
		cCor := "BR_PRETO"	//"Fatura Cancelada"
	ElseIf ROUND(nSaldoSE1,2) == ROUND(nValorSE1,2) .And. cSitSE1 $ "F6"
		cCor := "BR_AMARELO" //"Fatura Protestada"               
	ElseIf ROUND(nSaldoSE1,2) = 0
		cCor := "BR_VERMELHO" //"Fatura Baixada"
	ElseIf cConteudo == '2'
		cCor := "BR_AZUL" // "Fatura Impressa"
	Else
		cCor := "BR_VERDE" // "Fatura em Aberto"
	EndIf
EndIf
If nPos > 0
	cCor := aCores[nPos,2]
EndIf

Return cCor		 

/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥FunáÑo    ≥ TMSF76ChkF ≥Autor ≥ Leandro Paulino     ≥ Data ≥ 11/11/13  ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥DescriáÑo ≥ Checa a operacao e funÁ„o a ser executada                  ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Sintaxe   ≥ TMSF76ChkF()                                               ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥ Uso      ≥ TMSAF76                                                    ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/
Static Function TMSF76ChkF (cFonte)
Local lRet  := .T.
Local aArea 	 := GetArea()
Local cQuery	 := ""                            
Local cAliasQry := ""
Local nAgen		 := 0
Local aTotAge	 := {}

Default cFonte := ''

//Verifica se eh Nota Balcao, nota balcao eh se n„o existir agendamento marcado.
//Nao sendo Nota Balcao valida se existe viagem de coleta com status Coleta Efetuada
If (Type("aPanAgeTms") <> "U" .And. !Empty(aPanAgeTms[4]) .And. !Empty(aPanAgeTms[5]))
	cAgen := aPanAgeTms[4]
	cItAge:= aPanAgeTms[5]	
	aAgend := StrTokArr(cAgen ,",")
	aItAge := StrTokArr(cItAge,",")
	
	For nAgen:= 1 To Len(aAgend)
		AAdd(aTotAge,{aAgend[nAgen],aItAge[nAgen]})
	Next nCount                                   

	If Len(aTotAge) > 1 .And. (cFonte == "TMSA050")
		Aviso(STR0003,STR0006,{"Ok"}) //--"AtenÁ„o !"//--"Somente um agendamento poder· ser selecionado."
		lRet := .F.
	ElseIf cFonte == "TMSA050"	
		cAliasQry := GetNextAlias()
		cQuery := " SELECT DISTINCT DT5.DT5_FILORI, DT5.DT5_NUMSOL, DT5_STATUS"
		cQuery += " 	FROM " + RetSqlName("DF1") + " DF1 "
		cQuery += " 		INNER JOIN " + RetSqlName("DF0") + " DF0 "
		cQuery += " 			ON DF0.DF0_FILIAL  = '" + xFilial("DF0") + "' "
		cQuery += " 			AND DF0.DF0_NUMAGE  = DF1.DF1_NUMAGE   	 " 
		cQuery += "				AND DF0.DF0_NUMAGE = DF1.DF1_NUMAGE	  		 "
		cQuery += "				AND DF0.D_E_L_E_T_ = ' ' "   
		cQuery += " 		INNER JOIN " + RetSqlName("DT5") + " DT5 		 "
		cQuery += " 			ON DT5.DT5_FILIAL  = '" + xFilial("DT5") + "'" 
		cQuery += "				AND DT5.DT5_FILORI = DF1.DF1_FILDOC 		 "
		cQuery += "				AND DT5.DT5_NUMSOL = DF1.DF1_DOC   	  		 "
		cQuery += "				AND DT5.D_E_L_E_T_ = ' ' "   
		cQuery += " 	WHERE DF1.DF1_FILIAL = '" + xFilial("DF1") + "' "
		cQuery += " 		AND DF1.DF1_FILORI = '" + cFilAnt       + "' "
		cQuery += " 		AND DF1.DF1_NUMAGE= '" + cAgen       + "' "
		cQuery += " 		AND DF1.DF1_ITEAGE= '" + cItAge       + "' "
		cQuery += " 		AND DF1.D_E_L_E_T_ = ' ' "				
	
		cQuery := ChangeQuery(cQuery)
		dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),cAliasQry, .F., .T.)
		If (cAliasQry)->(!Eof())
			While(cAliasQry)->(!Eof())
				If	!(cAliasQry)->DT5_STATUS $ '2|3|4|7' 	
					Help('',1,'TMSAF7601',,,03,00)			//--A solicitaÁ„o de coleta, n„o existe ou n„o est· encerrada. 
					lRet := .F.		
				EndIf
				(cAliasQry)->(dbSkip())
			EndDo	
		Else
			Help('',1,'TMSAF7601',,,03,00)			//--A solicitaÁ„o de coleta, n„o existe ou n„o est· encerrada.
			lRet := .F.		
		EndIf			
		(cAliasQry)->(DbCloseArea())
	EndIf
EndIf      

RestArea(aArea)
	
Return lRet

/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥FunáÑo    ≥ AjustaHlp ≥Autor ≥ LEandro Paulino     ≥ Data ≥ 11/11/13  ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥DescriáÑo ≥ Ajusta Help															     ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Sintaxe   ≥ AjustaHlp()                                               ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥ Uso      ≥ TMSAF76                                                    ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/
Static Function AjustaHlp()

Local aHelp    := {}

//-- Help's:
AAdd( aHelp,{"A solicitaÁ„o de coleta, n„o existe ", "ou n„o est· encerrada.	"})
AAdd( aHelp,{"La solicitud para la recogida, hay ","o no est· cerrado."} )
AAdd( aHelp,{"The request for collection, there"," or is not closed."})
PutHelp( "PTMSAF7601", aHelp[1], aHelp[2], aHelp[3], .T. )

aHelp := {}
//-- Help's:
AAdd( aHelp,{"Verifique o Status da solicitaÁ„o de ","coleta"})
AAdd( aHelp,{"Compruebe el estado de la recaudaciÛn"," peticiÛn"} )
AAdd( aHelp,{"Check the status of the request ","collection"})
PutHelp( "STMSAF7601", aHelp[1], aHelp[2], aHelp[3], .T. )
       
aHelp := {}
//-- Help's:
AAdd( aHelp,{"Somente um agendamento poder· ser ","selecionado."})
AAdd( aHelp,{"SÛlo un programa se puede seleccionar."} )
AAdd( aHelp,{"Only one schedule can be selected."})
PutHelp( "PTMSAF7602", aHelp[1], aHelp[2], aHelp[3], .F. )

aHelp := {}
AAdd( aHelp,{"N„o existe agendamento selecionado."})
AAdd( aHelp,{"No hay horario seleccionado."} )
AAdd( aHelp,{"There is no selected schedule."})
PutHelp( "PTMSAF7603", aHelp[1], aHelp[2], aHelp[3], .F. )

aHelp := {}
//-- Help's:
AAdd( aHelp,{"Para executar esta operaÁ„o selecione um"," agendamento."})
AAdd( aHelp,{"Para realizar esta operaciÛn, seleccione"," un horario."})
AAdd( aHelp,{"To perform this operation select a ", "schedule."} )
PutHelp( "STMSAF7603", aHelp[1], aHelp[2], aHelp[3], .F. )
       

aHelp := {}
//-- Help's:
AAdd( aHelp,{"N„o existem registros no grid."})
AAdd( aHelp,{"No hay registros en la red."})
AAdd( aHelp,{"There are no records in the grid."} )
PutHelp( "PTMSAF7604", aHelp[1], aHelp[2], aHelp[3], .F. )

aHelp := {}
//-- Help's:
AAdd( aHelp,{"Usu·rio sem permiss„o na rotina"," Verifique os acessos."})
PutHelp( "PTMSAF7605", aHelp[1],,,.F. )
       
Return 
