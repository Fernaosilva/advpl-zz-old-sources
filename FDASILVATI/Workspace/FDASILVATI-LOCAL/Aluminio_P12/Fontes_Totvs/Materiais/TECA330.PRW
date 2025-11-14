#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWBROWSE.CH"
#INCLUDE "TECA330.CH"             
//------------------------------------------------------------------------------
/*/{Protheus.doc} TECA330
Alocacao de Atendentes

@sample 	TECA330() 

@param		ExpC1	Numero do Contrato.
@param		ExpC2	Codigo orçamento de serviços.
	
@return		ExpL	Verdadeiro / Falso

@author		Anderson Silva
@since		05/10/2012       
@version	P12   
/*/         
//------------------------------------------------------------------------------
Function TECA330(cNrContrat, cNrOrcSrv)
  
Local lRetorno 		:= .T.                                                                                             	// Retorno da rotina.
Local oDlg 			:= Nil   												   		   									// Janela Principal.
Local aSize	 		:= FWGetDialogSize( oMainWnd ) 																		// Array com tamanho da janela.
Local oFWLayer		:= Nil															   									// Objeto FwLayer.
Local oDlgCfgAlo	:= Nil											   													// Janela Configuracao para Alocacao.
Local oLbxCfgAlo	:= Nil															   									// Listbox Configuracao para Alocacao.
Local oDlgDetFil	:= Nil																								// Janela Detalhes do Atendente | Filtro.
Local oMnuDtFil		:= Nil															  	   								// Objeto menu popup.
Local oMnuItDFil	:= {}															   									// Itens do menu popup.
Local oTreeDtFil	:= Nil															   									// Tree Detalhes do Atendente | Filtro.
Local oDlgAllAtd 	:= Nil   														   									// Janela dos atendentes Gestao de Servicos.
Local oDlgAtdAlo	:= Nil																								// Janela dos atendentes alocado no contrato.
Local oTreeOS	    := Nil 															   									// Tree Ordem de Servicos.
Local aHeaderAbq	:= {}  															   									// Header Configuracao para Alocacao.
Local aConfAloc		:= {}																								// Array com as configuracoes da alocacao.
Local oMnuOS		:= Nil																								// Objeto menu popup.
Local oMnuItOS 		:= {}																								// Itens do menu popup.
Local oMrkAllAtd	:= Nil															   									// Objeto FwFormBrowse atendentes Gestao de Servicos.
Local oMrkAtdAlo	:= Nil																								// Objeto FwFormBrowse atendentes alocado no contrato.
Local aMrkAllAtd 	:= {}															  									// Array atendentes alocado.
Local aMrkAtdAlo 	:= {} 															   									// Array atendentes alocado no contrato.
Local oPnlParams 	:= Nil	                                                            								// Panel com os parametros de alocacao.
Local oPnlBrwA1 	:= Nil              																				// Panel com o browse atendentes Gestao de Servicos.
Local oPnlTree 		:= Nil                                                             									// Panel com Tree de O/S.
Local oPnlBrwA2 	:= Nil																								// Panel com o browse atendentes alocacados no contrato.
Local oMGAlocDe  	:= Nil																								// Objeto MSGet alocacao de:
Local dAlocDe		:= dDataBase                                                                          			   	// Alocacao de:
Local oMGAlocAte 	:= Nil																								// Objeto MSGet alocacao ate:
Local dAlocAte		:= dDataBase                                                                                       	// Alocacao de:
Local oCbxFilt 		:= Nil  														   									// Combo para filtrar "1=Banco de Apoio","2=Reserva Técnica","3=Bco.Apoio / Res.Téc","4=Todos Atendentes".
Local cItCbxSel 	:= "1"  															   								// Item selecionado no combo de filtro.
Local aFiltCbx		:= {STR0001,STR0002,STR0186}  			 															// Tipos de Filtros {"1=Banco de Apoio","2=Reserva Técnica","3=Todos Atendentes"}.
Local lTecXRh 		:= SuperGetMv("MV_TECXRH",,.F.)	 																// Integracao Gestao de Servicos com RH?.
Local oTBParmsOk 	:= Nil   																							// Botao OK utilizado para buscar os atendente de acordo com os parametros.
Local lRfzConsul   	:= .F.																								// Refaz a consulta?
Local dBkpDe 		:= dDataBase																						// DataBase.
Local dBkpAte 		:= dDataBase                                                                                       	// DataBase.
Local nPosPerIni    := 0																								// Periodo Inicial.
Local nPosPerFim    := 0 																								// Periodo Final.
Local lGoTop 		:= .T.																								// Posiciona no primeiro registro.
Local lPermFiltr	:= SuperGetMv("MV_TECPRMF",,.T.)
Local cAliasADY := ""
Local lPosAAH := .T.
Local cLocal := ""					//Retorna Local de Atendimento
Local l119		:= FindFunction("Tx119Rel") .AND. Tx119Rel()//Versão 11.9


Default cNrContrat 	:= ""			// Numero do Contrato.
Default cNrOrcSrv	  	:= "" 			// Codigo orçamento de serviços

Static nPosCargo   := 0 																								// Posicao da coluna Cargo no ListBox.
Static	nPosFuncao  := 0																								// Posicao da coluna Funcao no ListBox.
Static	nPosTurno	:= 0																								// Posicao da coluna Turno no ListBox.
Static nPosSeqTrn := 0
Static	nPosHrsCtr	:= 0																								// Posicao da coluna Horas Contradas no ListBox.
Static	nPosHrsAlo	:= 0																								// Posicao da coluna Horas Alocadas no ListBox.
Static	nPosSaldo	:= 0   																								// Posicao da coluna Saldo de Horas no ListBox.
Static	nPosIdCfg  := 0																								// Posicao da coluna Id da Configuracao da Alocacao no ListBox.
Static nPosLocal  := 0 																								// Posicao da coluna Local de atendimento.
Static nPosCC		:= 0
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Salva status das variaveis private e public.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SaveInter()     

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Limpa a variavel aRotina para nao carregar nos browses.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aRotina	:= {}

If lTecXRh
	nPosCargo     := 5
	nPosFuncao    := 7
	nPosPerIni    := 9
	nPosPerFim    := 10
	nPosTurno	  := 11
	nPosSeqTrn	  := 13
	nPosHrsCtr	  := 14
	nPosHrsAlo	  := 15
	nPosSaldo	  := 16
	nPosCC		:= 18
	nPosIdCfg     := 19	
Else
	nPosFuncao    := 5
	nPosPerIni    := 7
	nPosPerFim    := 8
	nPosTurno	  := 9
	nPosSeqTrn	  := 11
	nPosHrsCtr	  := 12
	nPosHrsAlo	  := 13
	nPosSaldo	  := 14
	nPosCC		:= 16		
	nPosIdCfg     := 17
	
EndIf

If !Empty(cNrOrcSrv) //reposiciona todos campos para suprir a necessidade
	nPosLocal := 2
	If lTecXRh
		nPosCargo 	+= 2
	EndIf
	nPosFuncao	+= 2
	nPosPerIni	+= 2
	nPosPerFim	+= 2
	nPosTurno	+= 2
	nPosSeqTrn	+= 2
	nPosHrsCtr	+= 2
	nPosHrsAlo	+= 2
	nPosSaldo	+= 2
	nPosCC += 2
	nPosIdCfg 	+= 2
EndIf


If !Empty(cNrContrat)
	
	If l119 .AND. !Empty(cNrOrcSrv)		
		cAliasADY := GetNextAlias()

		BeginSQL Alias cAliasADY       
			SELECT  ADY_TPCONT 
				FROM %Table:ADY% ADY		
			INNER JOIN %Table:TFJ% TFJ ON
				TFJ.TFJ_FILIAL = ADY.ADY_FILIAL AND
				TFJ.TFJ_PROPOS = ADY.ADY_PROPOS AND
				TFJ.TFJ_PREVIS = ADY.ADY_PREVIS AND
				TFJ.TFJ_CODIGO = %Exp:cNrOrcSrv% AND
				TFJ.%notDel%
			WHERE 
				ADY.ADY_FILIAL = %xFilial:ADY% AND
				ADY.%notDel%	
		EndSql 

		If (cAliasADY)->(!EOF()) .AND. (cAliasADY)->(ADY_TPCONT) == '4' 
			lPosAAH:= .F.
		EndIf
		(cAliasADY)->(DbCloseArea())		
	EndIf
	
	If lPosAAH
		DbSelectArea("AAH")
		DbSetOrder(1)	
		If !DbSeek(xFilial("AAH")+cNrContrat)
			lRetorno := .F.
			MsgStop(STR0156,STR0031) // "Contrato não localizado para alocação.","Atenção"	
		EndIf
	EndIf	
EndIf

If lRetorno

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Busca os produtos de alocacao configurados para o contrato. ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	At330GtABQ(@aHeaderAbq,@aConfAloc,lTecXRh,cNrOrcSrv)
	
	If Len(aConfAloc) > 0
		
		DEFINE DIALOG oDlg TITLE STR0005 FROM aSize[1],aSize[2] TO aSize[3],aSize[4] PIXEL	// "Alocação de Atendentes"
		
		oFWLayer := FWLayer():New()
		oFWLayer:Init(oDlg,.F.)
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Janela configuracao para alocacao. ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		oFWLayer:AddLine("LINETOP",30,.F.)
		oFWLayer:AddCollumn("CONFALOC",50,.F.,"LINETOP")
		oFWLayer:AddWindow("CONFALOC","oDlgCfgAlo",STR0006,100,.F.,.F.,,"LINETOP",{||})	// "Configuração para Alocação"
				
		oDlgCfgAlo := oFWLayer:GetWinPanel("CONFALOC","oDlgCfgAlo","LINETOP")
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ ListBox Configuracoes para Alocacao. ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If !l119 .OR. Empty(cNrOrcSrv)
						
			@ 000,000 LISTBOX oLbxCfgAlo FIELDS;
			HEADER {};
			SIZE oDlgCfgAlo:nWidth/2,oDlgCfgAlo:nHeight/2 OF oDlgCfgAlo PIXEL;
			ON dblClick( aEval(aConfAloc,{|x|x[1] := .F.}),( aConfAloc[oLbxCfgAlo:nAt][1] := .T.,oLbxCfgAlo:Refresh(),;
			/*Limpa os filtros*/At330ClrFl(oTreeDtFil,lTecXRh),;
			/*Carrega os Cargos*/IIF(lTecXRh,At330VAddC(oTreeDtFil,aConfAloc[oLbxCfgAlo:nAt][nPosCargo]),Nil),; 
			/*Carrega as Funções*/At330VAddF(oTreeDtFil,aConfAloc[oLbxCfgAlo:nAt][nPosFuncao]),;
			/*Carrega o Turno Trab*/At330VAddT(oTreeDtFil,aConfAloc[oLbxCfgAlo:nAt][nPosTurno]),;
			/*Carrega o C.Custo*/At330VAdCc(oTreeDtFil,AAH->AAH_CCUSTO)),;
			MsgRun(STR0007,STR0008,{|| At330ClrDt(oTreeDtFil),ApagarTemp(oMrkAllAtd:Alias()),;
			/*Busca o periodo inicial da alocação*/( dAlocDe  := aConfAloc[oLbxCfgAlo:nAt][nPosPerIni],oMGAlocDe:CtrlRefresh()),;
			/*Busca o periodo final da alocação*/( dAlocAte := aConfAloc[oLbxCfgAlo:nAt][nPosPerFim],oMGAlocAte:CtrlRefresh()),;
			aMrkAllAtd := ListarApoio(dAlocDe,dAlocAte,IIF(lTecXRh,{aConfAloc[oLbxCfgAlo:nAt][nPosCargo]},Nil),{aConfAloc[oLbxCfgAlo:nAt][nPosFuncao]},At330GTree(oTreeDtFil,"FILHAB"),;
			/*cDisponib*/,/*cContIni*/,/*cContFim*/,AAH->AAH_CCUSTO,cItCbxSel,/*nLegenda*/,/*cItemOS*/,{aConfAloc[oLbxCfgAlo:nAt][nPosTurno]},At330GTree(oTreeDtFil,"FILREG")),;
			/*Atualiza o browse da alocacao de atendentes*/At330AtBrw(oMrkAllAtd,aMrkAllAtd[1]),lRfzConsul := .F.,dBkpDe := dAlocDe,dBkpAte := dAlocAte}))	// "Localizando os atendentes..."##"Aguarde"
			
		Else	
			
			@ 000,000 LISTBOX oLbxCfgAlo FIELDS;
			HEADER {};
			SIZE oDlgCfgAlo:nWidth/2,oDlgCfgAlo:nHeight/2 OF oDlgCfgAlo PIXEL;
			ON dblClick( aEval(aConfAloc,{|x|x[1] := .F.}),( aConfAloc[oLbxCfgAlo:nAt][1] := .T.,oLbxCfgAlo:Refresh(),;
			/*Limpa os filtros*/At330ClrFl(oTreeDtFil,lTecXRh),;
			/*Carrega os Cargos*/IIF(lTecXRh,At330VAddC(oTreeDtFil,aConfAloc[oLbxCfgAlo:nAt][nPosCargo]),Nil),; 
			/*Carrega as Funções*/At330VAddF(oTreeDtFil,aConfAloc[oLbxCfgAlo:nAt][nPosFuncao]),;
			/*Carrega o Turno Trab*/At330VAddT(oTreeDtFil,aConfAloc[oLbxCfgAlo:nAt][nPosTurno]),;
			/*Carrega a Sequecia do turno*/At330VAddS(oTreeDtFil,aConfAloc[oLbxCfgAlo:nAt][nPosSeqTrn]),;
			/*Carrega o C.Custo*/At330VAdCc(oTreeDtFil,aConfAloc[oLbxCfgAlo:nAt][nPosCC])),;
			MsgRun(STR0007,STR0008,{|| At330ClrDt(oTreeDtFil),ApagarTemp(oMrkAllAtd:Alias()),ApagarTemp(oMrkAtdAlo:Alias()),;
			/*Busca o periodo inicial da alocação*/( dAlocDe  := aConfAloc[oLbxCfgAlo:nAt][nPosPerIni],oMGAlocDe:CtrlRefresh()),;
			/*Busca o periodo final da alocação*/( dAlocAte := aConfAloc[oLbxCfgAlo:nAt][nPosPerFim],oMGAlocAte:CtrlRefresh()),;
			/*Busca Atendentes*/aMrkAllAtd := ListarApoio(dAlocDe,dAlocAte,IIF(lTecXRh,{aConfAloc[oLbxCfgAlo:nAt][nPosCargo]},Nil),{aConfAloc[oLbxCfgAlo:nAt][nPosFuncao]},At330GTree(oTreeDtFil,"FILHAB"),;
								/*cDisponib*/,/*cContIni*/,/*cContFim*/,AAH->AAH_CCUSTO,cItCbxSel,/*nLegenda*/,/*cItemOS*/,{aConfAloc[oLbxCfgAlo:nAt][nPosTurno]},At330GTree(oTreeDtFil,"FILREG"),;
								/*lEstrut*/,/*aPeriodos*/, /*cIdCfAbq*/, /*cLocOrc*/, At330GTree(oTreeDtFil,"FILSEQ") ),;
			/*Atualiza o browse da alocacao de atendentes*/At330AtBrw(oMrkAllAtd,aMrkAllAtd[1]),;
			/*Busca Atendentes Alocados*/aMrkAtdAlo := ListarApoio(dAlocDe,dAlocAte,IIF(lTecXRh,{aConfAloc[oLbxCfgAlo:nAt][nPosCargo]},Nil),{aConfAloc[oLbxCfgAlo:nAt][nPosFuncao]},At330GTree(oTreeDtFil,"FILHAB"),;
			"A",/*cContIni*/,/*cContFim*/,/*cCCusto*/,"2",2,/*cItemOS*/,{aConfAloc[oLbxCfgAlo:nAt][nPosTurno]},At330GTree(oTreeDtFil,"FILREG"),/*lEstrut*/,/*aPeriodos*/,aConfAloc[oLbxCfgAlo:nAt][nPosIdCfg],aConfAloc[oLbxCfgAlo:nAt][nPosLocal]),;
			/*Atualiza o browse de atendentes alocados*/At330AtBrw(oMrkAtdAlo,aMrkAtdAlo[1]),lRfzConsul := .F.,dBkpDe := dAlocDe,dBkpAte := dAlocAte}))	// "Localizando os atendentes..."##"Aguarde"							
			
		EndIf
		
		
		oLbxCfgAlo:Align := CONTROL_ALIGN_ALLCLIENT
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Popula o Listbox Configuracao para Alocacao. ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		oLbxCfgAlo:aHeaders := aHeaderAbq
		oLbxCfgAlo:SetArray(aConfAloc)
		oLbxCfgAlo:bLine := {|| At330bLine(aConfAloc[oLbxCfgAlo:nAt]) }
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Janela Detalhes do Atendente | Filtro. ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		oFWLayer:AddCollumn("DETFIL",50,.F.,"LINETOP")
		oFWLayer:AddWindow("DETFIL","oDlgDetFil",STR0009,100,.F.,.F.,,"LINETOP",{||})  // "Detalhes do Atendente | Filtro"
		oDlgDetFil	:= oFWLayer:GetWinPanel("DETFIL","oDlgDetFil","LINETOP")
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Inicializa Tree Detalhes do Atendente | Filtro. ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		oTreeDtFil := At330MTree(oDlgDetFil,lTecXRh) 

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Cria o Menu POP-UP  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		MENU oMnuDtFil POPUP OF oTreeDtFil
			aAdd(oMnuItDFil,MenuAddItem(STR0014,,,.T.,,,,oMnuDtFil,{|| At330AddIt(oTreeDtFil,lTecXRh) },,,,,{ || .T. } ))	// Adicionar
			aAdd(oMnuItDFil,MenuAddItem(STR0015,,,.T.,,,,oMnuDtFil,{|| At330RemIt(oTreeDtFil,lTecXRh) },,,,,{ || .T. } ))	// Remover
			aAdd(oMnuItDFil,MenuAddItem(STR0163,,,.T.,,,,oMnuDtFil,{|| At330ClrPt(oTreeDtFil) },,,,,{ || .T. }))       		// Limpar Pasta
			aAdd(oMnuItDFil,MenuAddItem(STR0016,,,.T.,,,,oMnuDtFil,{|| IIF(lPermFiltr,At330ClrFl(oTreeDtFil,lTecXRh),MsgAlert(STR0187)) },,,,,{ || .T. }))		// "Limpar Filtro"#"Usuário não tem permissão para limpar o filtro"	
			
			If l119
				aAdd(oMnuItDFil,MenuAddItem(STR0017,,,.T.,,,,oMnuDtFil,{|| IIF(At330VMCfg(aConfAloc),MsgRun(STR0007,STR0008,{||( At330ClrDt(oTreeDtFil),ApagarTemp(oMrkAllAtd:Alias()),;
				aMrkAllAtd := ListarApoio(dAlocDe,dAlocAte,IIF(lTecXRh,{aConfAloc[oLbxCfgAlo:nAt][nPosCargo]},Nil),{aConfAloc[oLbxCfgAlo:nAt][nPosFuncao]},;
				At330GTree(oTreeDtFil,"FILHAB"),/*cDisponib*/,/*cContIni*/,/*cContFim*/,AAH->AAH_CCUSTO,cItCbxSel,/*nLegenda*/,/*cItemOS*/,{aConfAloc[oLbxCfgAlo:nAt][nPosTurno]},;
				At330GTree(oTreeDtFil,"FILREG"),/*lEstrut*/,/*aPeriodos*/,Iif(Empty(cNrOrcSrv),/*cIdCfAbq*/,aConfAloc[oLbxCfgAlo:nAt][nPosIdCfg]),/*cLocal*/,At330GTree(oTreeDtFil,"FILSEQ")),;
				At330AtBrw(oMrkAllAtd,aMrkAllAtd[1]),lRfzConsul := .F.,dBkpDe := dAlocDe,dBkpAte := dAlocAte)}),.F.)},,,,,{ || .T. }))  // "Executar Filtro"#"Localizando os atendentes..."#"Aguarde"
			Else
				aAdd(oMnuItDFil,MenuAddItem(STR0017,,,.T.,,,,oMnuDtFil,{|| IIF(At330VMCfg(aConfAloc),MsgRun(STR0007,STR0008,{||( At330ClrDt(oTreeDtFil),ApagarTemp(oMrkAllAtd:Alias()),;
				aMrkAllAtd := ListarApoio(dAlocDe,dAlocAte,IIF(lTecXRh,{aConfAloc[oLbxCfgAlo:nAt][nPosCargo]},Nil),{aConfAloc[oLbxCfgAlo:nAt][nPosFuncao]},;
				At330GTree(oTreeDtFil,"FILHAB"),/*cDisponib*/,/*cContIni*/,/*cContFim*/,AAH->AAH_CCUSTO,cItCbxSel,/*nLegenda*/,/*cItemOS*/,{aConfAloc[oLbxCfgAlo:nAt][nPosTurno]},;
				At330GTree(oTreeDtFil,"FILREG")),At330AtBrw(oMrkAllAtd,aMrkAllAtd[1]),lRfzConsul := .F.,dBkpDe := dAlocDe,dBkpAte := dAlocAte)}),.F.)},,,,,{ || .T. }))  // "Executar Filtro"#"Localizando os atendentes..."#"Aguarde"				
			EndIf

		ENDMENU
		                                
		oTreeDtFil:bRClicked := {|oTreeDtFil,x,y| oMnuDtFil:Activate(x-650,y-160,oTreeDtFil) } // Posição x,y em relação a Dialog
		
		oFWLayer:SetColSplit("DETFIL", CONTROL_ALIGN_RIGHT,"LINETOP")
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Janela Atendentes do Gestao de Servicos. ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		oFWLayer:AddLine("LINEBOTTOM",70,.F.)
		oFWLayer:AddCollumn("ALLATEND",49,.T.,"LINEBOTTOM")
		
		oFWLayer:AddWindow("ALLATEND","oDlgAllAtd",STR0018,100,.F.,.F.,,"LINEBOTTOM",{||})  // "Atendentes"
		oDlgAllAtd := oFWLayer:GetWinPanel("ALLATEND","oDlgAllAtd","LINEBOTTOM")
		
		oPnlParams := TPanel():New(000,000,"",oDlgAllAtd,,,,,,(oDlgAllAtd:nWidth/2),(oDlgAllAtd:nHeight/2)*0.10)
		oPnlParams:Align := CONTROL_ALIGN_TOP
		
		@000,002 TO (oPnlParams:nHeight/2),(oPnlParams:nWidth/2)-2 LABEL STR0019 PIXEL OF oPnlParams     // "Parametros"
		
		@008,008 SAY STR0020 SIZE 35,10 OF oPnlParams PIXEL  // "Alocação de:"
		@006,042 MSGET oMGAlocDe VAR dAlocDe PICTURE ""  SIZE 40,10 OF oPnlParams VALID NaoVazio(dAlocDe) ON CHANGE ( IIF(dBkpDe<>dAlocDe,lRfzConsul := .T.,lRfzConsul := .F.)) PIXEL
		
		@008,086 SAY STR0151 SIZE 35,10 OF oPnlParams PIXEL  // "Alocação até:"
		@006,123 MSGET oMGAlocAte VAR dAlocAte PICTURE ""  SIZE 40,10 OF oPnlParams VALID dAlocAte >= dAlocDe ON CHANGE ( IIF(dBkpAte<>dAlocAte,lRfzConsul := .T.,lRfzConsul := .F.)) PIXEL
		
		@008,168 SAY STR0021 SIZE 35,10 OF oPnlParams PIXEL  // "Filtrar por:"
		@007,196 COMBOBOX oCbxFilt VAR cItCbxSel ITEMS aFiltCbx SIZE 66, 10 OF oPnlParams PIXEL
		
		oTBParmsOk	:= TButton():New(007,266,STR0022,oPnlParams,{|| IIF(At330VMCfg(aConfAloc),MsgRun(STR0007,STR0008,{|| (  At330ClrDt(oTreeDtFil),ApagarTemp(oMrkAllAtd:Alias()),;
		aMrkAllAtd := ListarApoio(dAlocDe,dAlocAte,IIF(lTecXRh,At330GTree(oTreeDtFil,"FILCAR"),Nil),At330GTree(oTreeDtFil,"FILFUN"),At330GTree(oTreeDtFil,"FILHAB"),/*cDisponib*/,;
		/*cContIni*/,/*cContFim*/,AAH->AAH_CCUSTO,cItCbxSel,/*nLegenda*/,/*cItemOS*/,At330GTree(oTreeDtFil,"FILTUR"),At330GTree(oTreeDtFil,"FILREG"),;
		/*lEstrut*/,/* aPeriodos*/,/* cIdCfAbq*/, /*cLocOrc*/, If (l119, At330GTree(oTreeDtFil,"FILSEQ"), Nil)),;
		At330AtBrw(oMrkAllAtd,aMrkAllAtd[1]),lRfzConsul := .F.,dBkpDe := dAlocDe,dBkpAte := dAlocAte)}),.F.)},15,10,,,.F.,.T.,.F.,STR0022,.F.,,,.F. ) // "Ok"#"Localizando os atendentes..."#"Aguarde"
		
		oPnlBrwA1 := TPanel():New(000,000,"",oDlgAllAtd,,,,,,(oDlgAllAtd:nWidth/2),(oDlgAllAtd:nHeight/2)*0.90)
		oPnlBrwA1:Align := CONTROL_ALIGN_BOTTOM
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Browse Atendentes do Gestao de Servicos. ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aMrkAllAtd := ListarApoio(/*dAlocDe*/,/*dAlocAte*/,/*cCargo*/,/*cFuncao*/,/*aHabil*/,/*cDisponib*/,;
		/*cContIni*/,/*cContFim*/,/*cCusto*/,/*cLista*/,/*nLegenda*/,/*cItemOS*/,/*cTurno*/,/*aRegiao*/,.T.)
		
		At330BrwA1(oPnlBrwA1,@oMrkAllAtd,aMrkAllAtd,lTecXRh, @dAlocDe, @dAlocAte)
		
		oMrkAllAtd:SetChange({|| At330TStDt(oTreeDtFil,(oMrkAllAtd:Alias())->TMP_CODTEC,aMrkAllAtd[4],aMrkAllAtd[5],lTecXRh)})
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Acoes para Alocar e Desalocar Atendentes. ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		oFWLayer:AddCollumn("ACOES",2,.F.,"LINEBOTTOM")
		oDlgAcoes 	:= oFWLayer:GetColPanel("ACOES","LINEBOTTOM")	
						
		oTbAlocar 	:= TButton():New((oDlgAcoes:nHeight/2*((1/11)*4))-5,(oDlgAcoes:nWidth/2)*0.09,">>",oDlgAcoes,{|| IIF(At330VdAlo(oMrkAllAtd,oTreeOS,lRfzConsul,cNrOrcSrv),;
		MsgRun(STR0023,STR0008,{|| At330Aloca(dAlocDe,dAlocAte,oMrkAllAtd,oMrkAtdAlo,oTreeOS,oTreeDtFil,oLbxCfgAlo,cItCbxSel,lTecXRh,@aConfAloc,@aMrkAllAtd,@aMrkAtdAlo,Iif(Empty(cNrOrcSrv),/*cNrOrcSrv*/,cNrOrcSrv))}),.F.)};
		,10,10,,,.F.,.T.,.F.,STR0024,.F.,,,.F. ) // "Montando alocação dos atendentes..."#"Aguarde"#"Alocar"
		
		oTbDesaloc	:= TButton():New((oDlgAcoes:nHeight/2*((1/11)*5))-5,(oDlgAcoes:nWidth/2)*0.09,"<<",oDlgAcoes,{|| IIF(At330VdDes(oMrkAtdAlo),;
		MsgRun(STR0025,STR0008,{|| At330Deslo(dAlocDe,dAlocAte,oMrkAllAtd,@aMrkAllAtd,cItCbxSel,oMrkAtdAlo,@aMrkAtdAlo,oTreeOS,@aConfAloc,oLbxCfgAlo,oTreeDtFil,lTecXRh,Iif(Empty(cNrOrcSrv),/*cNrOrcSrv*/,cNrOrcSrv))}),.F.)},10,10,,,.F.,.T.,.F.,STR0159,.F.,,,.F. ) // "Buscando os agendamentos dos atendentes..."#"Aguarde"#"Deslocar"	
			
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Janela Atendentes Alocado no Contrato. ³                                                      
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ                                                                   
		oFWLayer:AddCollumn("ATDALOCADO",49,.F.,"LINEBOTTOM")
		oFWLayer:AddWindow("ATDALOCADO","oDlgAtdAlo",STR0026,100,.F.,.F.,,"LINEBOTTOM",{||}) // "Atendentes Alocados"
		oDlgAtdAlo := oFWLayer:GetWinPanel("ATDALOCADO","oDlgAtdAlo","LINEBOTTOM")
					
		// Verifica o preenchimento do codigo do orçamento de serviços
		If !l119 .OR. Empty(cNrOrcSrv)				
			
			oPnlTree := TPanel():New(000,000,"",oDlgAtdAlo,,,,,,(oDlgAtdAlo:nWidth/2),(oDlgAtdAlo:nHeight/2)*0.30)
			oPnlTree:Align := CONTROL_ALIGN_TOP
			
			oPnlBrwA2 := TPanel():New(000,000,"",oDlgAtdAlo,,,,,,(oDlgAtdAlo:nWidth/2),(oDlgAtdAlo:nHeight/2)*0.70)
			oPnlBrwA2:Align := CONTROL_ALIGN_BOTTOM	                                                                                             
					
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Tree Ordens de Servicos do Contrato. ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			oTreeOS := DBTree():New(000,000,(oPnlTree:nHeight/2),(oPnlTree:nWidth/2),oPnlTree,{|| At330GAtIt(oTreeOS,oMrkAtdAlo)},{|| At330GAtIt(oTreeOS,oMrkAtdAlo)},.T.)
			At330TOS(@oTreeOS)
			oPnlTree:Align := CONTROL_ALIGN_TOP			
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Cria o Menu POP-UP  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			MENU oMnuOS POPUP Of oTreeOS
			aAdd(oMnuItOS,MenuAddItem(STR0027,,,.T.,,,,oMnuOS,{|| At330VisOS(oTreeOS) },,,,,{|| .T. } ) )  // "Ordem de  Serviço"
			aAdd(oMnuItOS,MenuAddItem(STR0028,,,.T.,,,,oMnuOS,{|| At330VBase(oTreeOS) },,,,,{|| .T. } ) )  // "Base de Atendimento"
			aAdd(oMnuItOS,MenuAddItem(STR0029,,,.T.,,,,oMnuOS,{|| At330LtOs(oTreeOS) },,,,,{|| .T. } ) )   // "Legenda"
			ENDMENU
			
			oTreeOS:bRClicked := {|oTreeOS,x,y| oMnuOS:Activate(x-650,y-405,oTreeOS) } // Posição x,y em relação a Dialog			
											
		Else			
		
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Exibe somente a janela dos atendentes alocados. ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			oPnlBrwA2 := TPanel():New(000,000,"",oDlgAtdAlo,,,,,,(oDlgAtdAlo:nWidth/2),(oDlgAtdAlo:nHeight/2)*1)
			oPnlBrwA2:Align := CONTROL_ALIGN_BOTTOM
										
		Endif	
			
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Browse Atendentes Alocado no Contrato. ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aMrkAtdAlo := ListarApoio(/*dAlocDe*/,/*dAlocAte*/,/*cCargo*/,/*cFuncao*/,/*aHabil*/,/*cDisponib*/,;
		/*cContIni*/,/*cContFim*/,/*cCusto*/,/*cLista*/,/*nLegenda*/,/*cItemOS*/,/*cTurno*/,/*aRegiao*/,.T.)
		
		At330BrwA2(oPnlBrwA2,@oMrkAtdAlo,aMrkAtdAlo,lTecXRh)
		
		ACTIVATE DIALOG oDlg CENTERED
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Apaga a tabela temporaria. ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		ApagarTemp(aMrkAllAtd[1])
		ApagarTemp(aMrkAtdAlo[1])
	Else
		MsgStop(STR0030,STR0031)  // "Não há recursos configurado para este contrato."#"Atenção"
	EndIf
	
EndIf      

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Restaura o status das variaveis private e public.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
RestInter()

Return( lRetorno )

//------------------------------------------------------------------------------
/*/{Protheus.doc} At330MTree
Cria o componente DbTree Detalhes do Atendente | Filtro.

@sample 	At330MTree(oDlgDetFil,lTecXRh,lSubst) 

@param		ExpO1 	Dialog para criacao do componente. 
			ExpL2	Integracao Gestao de Servicos com RH? 
			ExpL3	Rotina de Substituicao de Atendentes?
	
@return		ExpO	Objeto DbTree  Detalhes do Atendente | Filtro.

@author		Anderson Silva
@since		30/01/2012       
@version	P12   
/*/
//------------------------------------------------------------------------------
Function At330MTree(oDlgDetFil,lTecXRh,lSubst) 

Local oTreeDtFil := Nil																							// Tree Detalhes do Atendente | Filtro.
Local nTamTree	 := IIf(lTecXRh,TAMSX3("RBG_DESC")[1]+TAMSX3("RBK_DESCRI")[1]+TAMSX3("RBL_DESCRI")[1],100)	// Tamanho horizontal do Tree.
Local l119			:= FindFunction("Tx119Rel") .AND. Tx119Rel()//Versão 11.9

Default lSubst	 := .F.  																						// Rotina de Substituicao de Atendentes.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Tree Detalhes do Atendente | Filtro. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oTreeDtFil 	:= DBTree():New(000,000,oDlgDetFil:nHeight/2,(oDlgDetFil:nWidth/2),oDlgDetFil,,,.T.)
oTreeDtFil:Cargo := {}
oTreeDtFil:Align := CONTROL_ALIGN_ALLCLIENT
oTreeDtFil:AddItem(PadR(STR0010,nTamTree),"DETATD","FOLDER5","FOLDER6",,,1)	// "Detalhes do Atendente"
oTreeDtFil:AddItem(STR0011,"HABATEND","FOLDER5","FOLDER6",,,2)   	   			// "Habilidades"
oTreeDtFil:AddItem(STR0012,"REGATEND","FOLDER5","FOLDER6",,,2)					// "Região de Atendimento"
oTreeDtFil:AddItem(STR0013,"FILTRAR","FOLDER5","FOLDER6",,,1)          		// "Filtrar por:"
oTreeDtFil:TreeSeek("FILTRAR")
oTreeDtFil:AddItem(STR0011,"FILHAB","FOLDER5","FOLDER6",,,2)          			// "Habilidades"
aAdd(oTreeDtFil:Cargo,{"FILHAB"})
oTreeDtFil:AddItem(STR0012,"FILREG","FOLDER5","FOLDER6",,,2)   				// "Região de Atendimento"
aAdd(oTreeDtFil:Cargo,{"FILREG"})  
If lTecxRh
	oTreeDtFil:AddItem(STR0164,"FILCAR","FOLDER5","FOLDER6",,,2)         	// "Cargo"   
	aAdd(oTreeDtFil:Cargo,{"FILCAR"})
EndIf
oTreeDtFil:AddItem(STR0165,"FILFUN","FOLDER5","FOLDER6",,,2)   			// "Função"	  
aAdd(oTreeDtFil:Cargo,{"FILFUN"})
oTreeDtFil:AddItem(STR0166,"FILTUR","FOLDER5","FOLDER6",,,2)   			// "Turno de Trabalho"	
aAdd(oTreeDtFil:Cargo,{"FILTUR"})
If l119
	oTreeDtFil:AddItem(STR0112,"FILSEQ","FOLDER5","FOLDER6",,,2)   			// "Sequência do Turno"	
	aAdd(oTreeDtFil:Cargo,{"FILSEQ"})  	
EndIf
oTreeDtFil:AddItem(STR0189,"FILCC","FOLDER5","FOLDER6",,,2)  			// "Centro de Custo"	
aAdd(oTreeDtFil:Cargo,{"FILCC"})  


Return( oTreeDtFil )


//------------------------------------------------------------------------------
/*/{Protheus.doc} At330GtABQ
Busca os produtos de alocacao configurados para o contrato.

@sample 	At330GtABQ(aHeaderAbq,aConfAloc,lTecXRh)   

@param		ExpA1	Cabecalho do browse conf. para alocacao.	
			ExpA2	Itens do browse conf. para alocacao.
			ExpL3	Integracao Gestao de Servicos com RH?
			ExpC4	Codigo orçamento de serviços
			
@return		ExpL	Verdadeiro

@author		Anderson Silva
@since		05/10/2012
@version	P12   
/*/
//------------------------------------------------------------------------------
Static Function At330GtABQ(aHeaderAbq,aConfAloc,lTecXRh,cNrOrcSrv)

Local lRetorno		:= .T.						// Retorno da rotina.
Local aArea    		:= GetArea()				// Guarda a area atual.
Local aAreaABQ 		:= ABQ->(GetArea())		// Guarda a area ABQ.
Local aLinCfgAll		:= {}						// Linha do array que contem a configuracao da alocacao.
Local cSeek			:= ""
Local cWhere			:= "% %"
Local cAliasABQ		:= GetNextAlias()
Local cRetorno		:= ""
Local l119				:= FindFunction("Tx119Rel") .AND. Tx119Rel()//Versão 11.9
Local lFilTFF        := FindFunction("ExistFilTFF") .And. ExistFilTFF()

Default cNrOrcSrv 	:= ""

Aadd(aHeaderAbq,"")

If l119 .AND. !Empty(cNrOrcSrv)
	Aadd(aHeaderAbq,STR0199)	// "Código"
	Aadd(aHeaderAbq,STR0033)		// "Descrição"
EndIf
Aadd(aHeaderAbq,STR0032)		// "Produto"
Aadd(aHeaderAbq,STR0033)		// "Descrição"
Aadd(aHeaderAbq,STR0034)		// "Tipo de Produto"
If lTecXRh
	Aadd(aHeaderAbq,STR0035)	// "Cargo"
	Aadd(aHeaderAbq,STR0036)	// "Descrição"
EndIf
Aadd(aHeaderAbq,STR0037)        // "Função"
Aadd(aHeaderAbq,STR0038)     	// "Descrição"
Aadd(aHeaderAbq,STR0039)   		// "Periodo Inicial"
Aadd(aHeaderAbq,STR0040)    	// "Periodo Final"
Aadd(aHeaderAbq,STR0041)       	// "Turno"
Aadd(aHeaderAbq,STR0038)      	// "Descrição"
Aadd(aHeaderAbq,STR0204)       	// "Seq.  turno"
Aadd(aHeaderAbq,STR0042)   		// "Horas Contratadas"
Aadd(aHeaderAbq,STR0043)      	// "Horas Alocadas"
Aadd(aHeaderAbq,STR0044)		// "Saldo de Horas"
Aadd(aHeaderAbq,STR0188)		// "Recursos"
Aadd(aHeaderAbq,STR0189)		//"Centro de Custo"

If !l119 .OR. Empty(cNrOrcSrv)

	cSeek := AAH->AAH_CONTRT
	
	If ABQ->(FieldPos("ABQ_ORIGEM")) > 0
		cWhere := "%ABQ.ABQ_ORIGEM = '   ' AND %"
	EndIf
	
	BeginSql Alias cAliasABQ

		SELECT 
			ABQ.ABQ_FILIAL, ABQ.ABQ_CONTRT, "  " ABQ_CODTFF, "  " ABQ_LOCAL,
			"  " ABS_DESCRI, ABQ.ABQ_PRODUT, SB1.B1_DESC,    ABQ.ABQ_TPPROD,
			ABQ.ABQ_CARGO,  SQ3.Q3_DESCSUM, ABQ.ABQ_FUNCAO, SRJ.RJ_DESC,
			ABQ.ABQ_PERINI, ABQ.ABQ_PERFIM, ABQ.ABQ_TURNO,  SR6.R6_DESC,
			ABQ.ABQ_TOTAL,  ABQ.ABQ_SALDO,  ABQ.ABQ_FATOR,  AAH.AAH_CCUSTO,
			ABQ.ABQ_ITEM,   "   " ABQ_ORIGEM
		FROM 
			%table:ABQ% ABQ 			
			LEFT JOIN %table:SB1% SB1 
				   ON SB1.B1_FILIAL = %xFilial:SB1%
			      AND SB1.B1_COD    = ABQ.ABQ_PRODUT
			      AND SB1.D_E_L_E_T_ <> '*'
			LEFT JOIN %table:SQ3% SQ3 
				   ON SQ3.Q3_FILIAL = %xFilial:SQ3%
			      AND SQ3.Q3_CARGO  = ABQ.ABQ_CARGO
			      AND SQ3.D_E_L_E_T_ <> '*'
			LEFT JOIN %table:SRJ% SRJ 
				   ON SRJ.RJ_FILIAL = %xFilial:SRJ%
			      AND SRJ.RJ_FUNCAO = ABQ.ABQ_FUNCAO
			      AND SRJ.D_E_L_E_T_ <> '*'
			LEFT JOIN %table:SR6% SR6 
				   ON SR6.R6_FILIAL = %xFilial:SR6%
			      AND SR6.R6_TURNO  = ABQ.ABQ_TURNO
			      AND SR6.D_E_L_E_T_ <> '*'	
			LEFT JOIN %table:AAH% AAH
				   ON AAH.AAH_FILIAL = %xFilial:AAH%
			      AND AAH.AAH_CONTRT = ABQ.ABQ_CONTRT	      
			      AND AAH.D_E_L_E_T_ <> '*'
		WHERE
			ABQ.ABQ_FILIAL = %xFilial:AAH% 	AND 
			ABQ.ABQ_CONTRT = %Exp:cSeek%	AND
			%Exp:cWhere%
			ABQ.%NotDel%
	EndSql
		
Else
	IF ! lFilTFF

		BeginSql Alias cAliasABQ
	
			SELECT 
				ABQ.ABQ_FILIAL, ABQ.ABQ_CONTRT, ABQ.ABQ_CODTFF, ABQ.ABQ_LOCAL,
				ABS.ABS_DESCRI, ABQ.ABQ_PRODUT, SB1.B1_DESC,    ABQ.ABQ_TPPROD,
				ABQ.ABQ_CARGO,  SQ3.Q3_DESCSUM, ABQ.ABQ_FUNCAO, SRJ.RJ_DESC,
				ABQ.ABQ_PERINI, ABQ.ABQ_PERFIM, ABQ.ABQ_TURNO,  SR6.R6_DESC,
				ABQ.ABQ_TOTAL,  ABQ.ABQ_SALDO,  ABQ.ABQ_FATOR,  ABS.ABS_CCUSTO,
				ABQ.ABQ_ITEM,   ABQ.ABQ_ORIGEM, ADY.ADY_TPCONT		
			FROM 
				%table:ABQ% ABQ 
				
				INNER JOIN %table:TFF% TFF ON 
					TFF.TFF_FILIAL = %xFilial:TFF%
					AND TFF.TFF_COD = ABQ.ABQ_CODTFF			
					AND TFF.%NotDel%
							
				INNER JOIN %table:TFL% TFL ON
					TFL.TFL_FILIAL = %xFilial:TFL%
					AND TFL.TFL_CODIGO = TFF.TFF_CODPAI
					AND TFL.TFL_CODPAI = %Exp:cNrOrcSrv% 
					AND TFL.%NotDel%
				
				LEFT JOIN %table:ABS% ABS 
					   ON ABS.ABS_FILIAL = %xFilial:ABS%
				      AND ABS.ABS_LOCAL  = ABQ.ABQ_LOCAL	      
				      AND ABS.D_E_L_E_T_ <> '*'
				LEFT JOIN %table:SB1% SB1 
					   ON SB1.B1_FILIAL = %xFilial:SB1%
				      AND SB1.B1_COD    = ABQ.ABQ_PRODUT
				      AND SB1.D_E_L_E_T_ <> '*'
				LEFT JOIN %table:SQ3% SQ3 
					   ON SQ3.Q3_FILIAL = %xFilial:SQ3%
				      AND SQ3.Q3_CARGO  = ABQ.ABQ_CARGO
				      AND SQ3.D_E_L_E_T_ <> '*'
				LEFT JOIN %table:SRJ% SRJ 
					   ON SRJ.RJ_FILIAL = %xFilial:SRJ%
				      AND SRJ.RJ_FUNCAO = ABQ.ABQ_FUNCAO
				      AND SRJ.D_E_L_E_T_ <> '*'
				LEFT JOIN %table:SR6% SR6 
					   ON SR6.R6_FILIAL = %xFilial:SR6%
				      AND SR6.R6_TURNO  = ABQ.ABQ_TURNO
				      AND SR6.D_E_L_E_T_ <> '*'	,
				      			      	      
				%table:TFJ% TFJ, %table:ADY% ADY 
			WHERE
				ABQ.ABQ_FILIAL = %xFilial:AAH% 		AND 
				TFJ.TFJ_FILIAL = %xFilial:TFJ% 		AND
				TFL.TFL_FILIAL = %xFilial:TFL% 		AND			
				ADY.ADY_FILIAL = %xFilial:ADY% 		AND
				TFJ.TFJ_CODIGO = %Exp:cNrOrcSrv% 	AND
				TFJ.TFJ_CODIGO = TFL.TFL_CODPAI		AND
				ABQ.ABQ_CONTRT = TFL.TFL_CONTRT		AND			
				TFJ.TFJ_PROPOS = ADY.ADY_PROPOS 	AND 
				TFJ.TFJ_PREVIS = ADY.ADY_PREVIS		AND
			   ((ADY.ADY_TPCONT = "4" 				AND 
				ABQ.ABQ_ORIGEM = "CN9") 				OR 
				ABQ.ABQ_ORIGEM = "   ")				AND
				ABQ.%NotDel% 							AND 
				TFJ.%NotDel% 							AND
				TFL.%NotDel% 							AND			
				ADY.%NotDel% 
				      
		EndSql
	Else
		BeginSql Alias cAliasABQ
	
			SELECT 
				ABQ.ABQ_FILIAL, ABQ.ABQ_CONTRT, ABQ.ABQ_CODTFF, ABQ.ABQ_LOCAL,
				ABS.ABS_DESCRI, ABQ.ABQ_PRODUT, SB1.B1_DESC,    ABQ.ABQ_TPPROD,
				ABQ.ABQ_CARGO,  SQ3.Q3_DESCSUM, ABQ.ABQ_FUNCAO, SRJ.RJ_DESC,
				ABQ.ABQ_PERINI, ABQ.ABQ_PERFIM, ABQ.ABQ_TURNO,  SR6.R6_DESC,
				ABQ.ABQ_TOTAL,  ABQ.ABQ_SALDO,  ABQ.ABQ_FATOR,  ABS.ABS_CCUSTO,
				ABQ.ABQ_ITEM,   ABQ.ABQ_ORIGEM, ADY.ADY_TPCONT, ABQ.ABQ_FILTFF		
			FROM 
				%table:ABQ% ABQ 
				
				INNER JOIN %table:TFF% TFF ON 
					TFF.TFF_FILIAL = %xFilial:TFF%
					AND TFF.TFF_FILIAL = ABQ.ABQ_FILTFF
					AND TFF.TFF_COD = ABQ.ABQ_CODTFF			
					AND TFF.%NotDel%
							
				INNER JOIN %table:TFL% TFL ON
					TFL.TFL_FILIAL = %xFilial:TFL%
					AND TFL.TFL_CODIGO = TFF.TFF_CODPAI
					AND TFL.TFL_CODPAI = %Exp:cNrOrcSrv% 
					AND TFL.%NotDel%
				
				LEFT JOIN %table:ABS% ABS 
					   ON ABS.ABS_FILIAL = %xFilial:ABS%
				      AND ABS.ABS_LOCAL  = ABQ.ABQ_LOCAL	      
				      AND ABS.D_E_L_E_T_ <> '*'
				LEFT JOIN %table:SB1% SB1 
					   ON SB1.B1_FILIAL = %xFilial:SB1%
				      AND SB1.B1_COD    = ABQ.ABQ_PRODUT
				      AND SB1.D_E_L_E_T_ <> '*'
				LEFT JOIN %table:SQ3% SQ3 
					   ON SQ3.Q3_FILIAL = %xFilial:SQ3%
				      AND SQ3.Q3_CARGO  = ABQ.ABQ_CARGO
				      AND SQ3.D_E_L_E_T_ <> '*'
				LEFT JOIN %table:SRJ% SRJ 
					   ON SRJ.RJ_FILIAL = %xFilial:SRJ%
				      AND SRJ.RJ_FUNCAO = ABQ.ABQ_FUNCAO
				      AND SRJ.D_E_L_E_T_ <> '*'
				LEFT JOIN %table:SR6% SR6 
					   ON SR6.R6_FILIAL = %xFilial:SR6%
				      AND SR6.R6_TURNO  = ABQ.ABQ_TURNO
				      AND SR6.D_E_L_E_T_ <> '*'	,
				      			      	      
				%table:TFJ% TFJ, %table:ADY% ADY 
			WHERE
				ABQ.ABQ_FILIAL = %xFilial:AAH% 		AND 
				TFJ.TFJ_FILIAL = %xFilial:TFJ% 		AND
				TFL.TFL_FILIAL = %xFilial:TFL% 		AND			
				ADY.ADY_FILIAL = %xFilial:ADY% 		AND
				TFJ.TFJ_CODIGO = %Exp:cNrOrcSrv% 	AND
				TFJ.TFJ_CODIGO = TFL.TFL_CODPAI		AND
				ABQ.ABQ_CONTRT = TFL.TFL_CONTRT		AND			
				TFJ.TFJ_PROPOS = ADY.ADY_PROPOS 	AND 
				TFJ.TFJ_PREVIS = ADY.ADY_PREVIS		AND
			   ((ADY.ADY_TPCONT = "4" 				AND 
				ABQ.ABQ_ORIGEM = "CN9") 				OR 
				ABQ.ABQ_ORIGEM = "   ")				AND
				ABQ.%NotDel% 							AND 
				TFJ.%NotDel% 							AND
				TFL.%NotDel% 							AND			
				ADY.%NotDel% 
				      
		EndSql	
	EndIf	
EndIf

While (cAliasABQ)->(!Eof())

	aLinCfgAll := {}
	
	Aadd(aLinCfgAll,.F.)
	
	If l119 .AND. !Empty(cNrOrcSrv)
		Aadd(aLinCfgAll,Alltrim((cAliasABQ)->ABQ_LOCAL))
		Aadd(aLinCfgAll,Alltrim((cAliasABQ)->ABS_DESCRI))
	Endif
		
	Aadd(aLinCfgAll,Alltrim((cAliasABQ)->ABQ_PRODUT))
	Aadd(aLinCfgAll,Alltrim((cAliasABQ)->B1_DESC))
	Aadd(aLinCfgAll,X3Combo("ABQ_TPPROD",(cAliasABQ)->ABQ_TPPROD))
	If lTecXRh
		Aadd(aLinCfgAll,Alltrim((cAliasABQ)->ABQ_CARGO))
		Aadd(aLinCfgAll,Alltrim((cAliasABQ)->Q3_DESCSUM))
	EndIf
	Aadd(aLinCfgAll,Alltrim((cAliasABQ)->ABQ_FUNCAO))
	Aadd(aLinCfgAll,Alltrim((cAliasABQ)->RJ_DESC))
	Aadd(aLinCfgAll,sTod((cAliasABQ)->ABQ_PERINI))
	Aadd(aLinCfgAll,sTod((cAliasABQ)->ABQ_PERFIM))
	Aadd(aLinCfgAll,(cAliasABQ)->ABQ_TURNO)	
	Aadd(aLinCfgAll,Alltrim((cAliasABQ)->R6_DESC))
	If l119 .AND. TFF->(FieldPos("TFF_SEQTRN")) > 0
		Aadd(aLinCfgAll,If(Empty(cNrOrcSrv),"",Posicione("TFF",1,xFilial("TFF")+(cAliasABQ)->ABQ_CODTFF,"TFF_SEQTRN")))
	Else
		Aadd(aLinCfgAll, "" )
	EndIf
	Aadd(aLinCfgAll,Transform((cAliasABQ)->ABQ_TOTAL,PesqPict("ABQ","ABQ_TOTAL")))
	Aadd(aLinCfgAll,Transform(((cAliasABQ)->ABQ_TOTAL-(cAliasABQ)->ABQ_SALDO),PesqPict("ABQ","ABQ_TOTAL")))
	Aadd(aLinCfgAll,Transform((cAliasABQ)->ABQ_SALDO,PesqPict("ABQ","ABQ_SALDO")))
	Aadd(aLinCfgAll,(cAliasABQ)->ABQ_FATOR)
	If !l119 .OR. Empty(cNrOrcSrv)	
		Aadd(aLinCfgAll,Alltrim((cAliasABQ)->AAH_CCUSTO))
	Else
		Aadd(aLinCfgAll,Alltrim((cAliasABQ)->ABS_CCUSTO))
	EndIf
	If !l119 .OR. !Empty(cNrOrcSrv) .And. (cAliasABQ)->(FieldPos("ABQ_ORIGEM")) > 0
		Aadd(aLinCfgAll,Alltrim((cAliasABQ)->ABQ_CONTRT+(cAliasABQ)->ABQ_ITEM+(cAliasABQ)->ABQ_ORIGEM))
	Else
		Aadd(aLinCfgAll,Alltrim((cAliasABQ)->ABQ_CONTRT+(cAliasABQ)->ABQ_ITEM))
	EndIf
	aAdd(aConfAloc,aLinCfgAll)
	
	(cAliasABQ)->(dbSkip())

EndDo

RestArea(aArea)
RestArea(aAreaABQ)

(cAliasABQ)->(dbCloseArea())

//Ordena Configuração de alocação por Local, Função, Turno, Sequencia
aSort(aConfAloc, , ,{|x, y| x[nPosLocal]+x[nPosFuncao]+x[nPosTurno]+x[nPosSeqTrn] < y[nPosLocal]+y[nPosFuncao]+y[nPosTurno]+y[nPosSeqTrn] })

Return

//------------------------------------------------------------------------------
/*/{Protheus.doc} At330BLine
Avalia a linha configuracao da alocacao.

@sample 	At330BLine(aLinha)   

@param		ExpA1	Array com a configuracao da alocacao.	
			
@return		ExpA	Linha da configuracao da alocacao avaliada.	

@author		Anderson Silva
@since		05/10/2012
@version	P12   
/*/
//------------------------------------------------------------------------------
Static Function At330BLine(aLinha)

Local aBkpLinha := aLinha  						   	   			// Backup da configuracao da alocacao.
Local oOk 		:= LoadBitMap(GetResources(), "LBOK")			// Imagem checkbox marcado.
Local oNo 		:= LoadBitMap(GetResources(), "LBNO")			// Imagem checkbox desmarcado.

If ValType(aBkpLinha[1]) == "L"
	aBkpLinha[1] := Iif(aBkpLinha[1],oOk,oNo)
EndIf

Return( aBkpLinha )

//------------------------------------------------------------------------------
/*/{Protheus.doc} At330TStDt
Seta os detalhes do atendente no Tree. 

@sample 	At330TStDt(oTreeDtFil,cCodAtend,aHabAtend,aRegAtend,lTecXRh)  

@param		ExpO1	Objeto DBTree Detalhes do Atendente / Filtro.
			ExpC2 	Codigo do Atendente.
 			ExpA3 	Habilidades do Atendente.
			ExpA4 	Região de Atendimento do Atendente.
			ExpL5	Integracao Gestao de Servicos com RH?
			 						
@return		ExpL 	Verdadeiro	

@author		Anderson Silva
@since		30/10/2012
@version	P12   
/*/
//------------------------------------------------------------------------------
Function At330TStDt(oTreeDtFil,cCodAtend,aHabAtend,aRegAtend,lTecXRh)

Local lRetorno 		:= .T.									// Retorno da rotina.
Local aArea 		:= GetArea()							// Guarda a area atual.
Local aAreaAA2 		:= AA2->(GetArea())					// Guarda a area AA2.
Local cIdTree		:= StrZero(0,6)							// Id utilizado para identificar o item do tree.
Local nPosAtd		:= 0									// Posicao do codigo do atendente no array aHabAtend.
Local nX			:= 0 									// Incremento utilizado no laco for.

Default cCodAtend 	:= ""									// Codigo do atendente.
Default aHabAtend 	:= {}									// Habilidades do atendente.
Default aRegAtend	:= {}									// Regiao de atendimento do atendente.

If !oTreeDtFil:IsEmpty()
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Deleta a pasta habilidades do ultimo atendente selecionado no grid. ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oTreeDtFil:TreeSeek("DETATD")
	oTreeDtFil:TreeSeek("HABATEND")
	oTreeDtFil:DelItem()
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Deleta a pasta regiao de atendimento do ultimo atendente selecionado no grid. ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oTreeDtFil:TreeSeek("DETATD")
	oTreeDtFil:TreeSeek("REGATEND")
	oTreeDtFil:DelItem()
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Adiciona uma nova pasta habilidade para atendente selecionado no grid. ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oTreeDtFil:TreeSeek("DETATD")
	oTreeDtFil:AddItem(STR0011,"HABATEND","FOLDER5","FOLDER6",,,2) // "Habilidades"
	oTreeDtFil:TreeSeek("HABATEND")
	
	If lTecXRh
		
		nPosAtd := aScan(aHabAtend,{|x| x[1] == cCodAtend })
		
		If nPosAtd > 0
			For nX := 2 To Len(aHabAtend[nPosAtd])
				cIdTree	 := "HabAtd"  
				oTreeDtFil:AddItem(STR0045+aHabAtend[nPosAtd][nX][2]+STR0046+aHabAtend[nPosAtd][nX][5]+;
				STR0047+aHabAtend[nPosAtd][nX][7],cIdTree,"PMSTASK4",,,,2) // "Habilidade: "#" | Escala: "#" | Item da Escala: "
			Next nX
		EndIf
		
	Else
		
		nPosAtd := aScan(aHabAtend,{|x| x[1] == cCodAtend })
		
		If nPosAtd > 0
			For nX := 2 To Len(aHabAtend[nPosAtd])
				cIdTree	 := "HabAtd"
				oTreeDtFil:AddItem(STR0045+aHabAtend[nPosAtd][nX][2]+STR0048+;
				cValToChar(aHabAtend[nPosAtd][nX][3]),cIdTree,"PMSTASK4",,,,2) // "Habilidade: "#" | Nivel: "
			Next nX
		EndIf
		
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Adiciona uma nova pasta regiao de atendimento para atendente selecionado no grid. ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oTreeDtFil:TreeSeek("DETATD")
	oTreeDtFil:AddItem(STR0012,"REGATEND","FOLDER5","FOLDER6",,,2) // "Região de Atendimento"
	oTreeDtFil:TreeSeek("REGATEND")
	
	nPosAtd := aScan(aRegAtend,{|x| x[1] == cCodAtend })
	
	If nPosAtd > 0
		For nX := 2 To Len(aRegAtend[nPosAtd])
			cIdTree	 := "RegAtd"
			oTreeDtFil:AddItem(STR0049+aRegAtend[nPosAtd][nX][2],cIdTree,"PMSTASK4",,,,2) // "Região: "
		Next nX
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Indica o termino da contrução da Tree. ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oTreeDtFil:EndTree()
	
EndIf

RestArea(aArea)
RestArea(aAreaAA2)

Return( lRetorno )

//------------------------------------------------------------------------------
/*/{Protheus.doc} At330AddIt
Chamada da interface para adicionar informacoes nas pastas de filtro.

@sample 	At330AddIt(oTreeDtFil,lTecXRh)  

@param		ExpO1 	Objeto DBTree Detalhes do Atendente | Filtro. 
			ExpL2	Integracao Gestao de Servicos com RH?

@return		ExpL 	Verdadeiro / Falso

@author		Anderson Silva
@since		30/10/2012
@version	P12   
/*/
//------------------------------------------------------------------------------
Function At330AddIt(oTreeDtFil,lTecXRh)

Local lRetorno  	:= .T.								// Retorno da rotina.
Local lPermFiltr	:= SuperGetMv("MV_TECPRMF",,.T.)    // Usuario tem permissão para manipular filtro

If lPermFiltr
	If AllTrim(oTreeDtFil:GetCargo()) == "FILHAB"
		lRetorno := At330IntHb(oTreeDtFil,lTecXRh)
	ElseIf AllTrim(oTreeDtFil:GetCargo()) == "FILREG"
		lRetorno := At330IntRg(oTreeDtFil)
	ElseIf AllTrim(oTreeDtFil:GetCargo()) == "FILCAR"   
		lRetorno := At330IntCg(oTreeDtFil)  
	ElseIf AllTrim(oTreeDtFil:GetCargo()) == "FILFUN"   
		lRetorno := At330IntFu(oTreeDtFil)
	ElseIf AllTrim(oTreeDtFil:GetCargo()) == "FILTUR"   
		lRetorno := At330IntTu(oTreeDtFil)
	ElseIf AllTrim(oTreeDtFil:GetCargo()) == "FILSEQ"   
		lRetorno := At330IntSe(oTreeDtFil)
	ElseIf AllTrim(oTreeDtFil:GetCargo()) == "FILCC"   
		lRetorno := At330IntCc(oTreeDtFil)	
	Else
		lRetorno := .F.
		MsgAlert(STR0050,STR0051) // "Selecione uma pasta de filtro para adicionar."#"Atenção"
	EndIf
Else
	If AllTrim(oTreeDtFil:GetCargo()) == "FILHAB"
		lRetorno := At330IntHb(oTreeDtFil,lTecXRh)
	ElseIf AllTrim(oTreeDtFil:GetCargo()) == "FILREG"
		lRetorno := At330IntRg(oTreeDtFil)
	ElseIf AllTrim(oTreeDtFil:GetCargo()) $ ("FILCAR|FILFUN|FILTUR|FILCC|FILSEQ")
        MsgAlert(STR0190,STR0051)	//"Usuário não tem permissao para adicionar"
   	Else
		lRetorno := .F.
		MsgAlert(STR0050,STR0051) // "Selecione uma pasta de filtro para adicionar."#"Atenção"  
    EndIf    
EndIf             

Return( lRetorno ) 

//------------------------------------------------------------------------------
/*/{Protheus.doc} At330IntHb
Interface para adicionar habilidades.

@sample 	At330IntHb(oTreeDtFil,lTecXRh)  

@param		ExpO1 	Objeto DBTree Detalhes do Atendente | Filtro. 
			ExpL2	Integracao Gestao de Servicos com RH?

@return		ExpL 	Verdadeiro

@author		Anderson Silva
@since		30/10/2012
@version	P12   
/*/
//------------------------------------------------------------------------------
Static Function At330IntHb(oTreeDtFil,lTecXRh)

Local lRetorno  := .T.												// Retorno da rotina.
Local oDlg 		:= Nil     											// Janela principal.
Local aSize     := MsAdvSize()										// Dimensao da janela criada pelo Protheus.
Local aObjects  := {{100,100,.T.,.T.}} 							// Deficao do objeto.
Local aInfo     := {aSize[1],aSize[2],aSize[3],aSize[4],3,3}		// Area de trabalho dos objetos.
Local aPosObj   := MsObjSize( aInfo, aObjects )	   					// Dimensoes da janela principal.
Local cTitulo	:= STR0014											// Titulo da janela principal.
Local oGCodHabi	:= Nil												// Objeto MsGet habilidades.
Local cCodHabi	:= Space(6)                                       	// Codigo da habilidade.
Local oGEscala  := Nil 												// Objeto MsGet escala.
Local bEscala 	:= {||}												// Bloco de codigo para buscar a Escala.
Local oGItEsc	:= Nil 												// Objeto MsGet item da escala.
Local cItEscala := ""                                              	// Item da escala.
Local oGNivHabi	:= Nil												// Objeto MsGet.
Local nNivHabi	:= 0   												// Nivel da habilidade.
Local oBtnOk	:= Nil												// Botao OK.

Private cEscala	:= ""												// Codigo da escala.

If lTecXRh
	
	cCodHabi  := Padr("",TAMSX3("RBG_HABIL")[1])
	bEscala   := {|| cEscala := Posicione("RBG",1,xFilial("RBG")+cCodHabi,"RBG_ESCALA") }
	cItEscala := Padr("",TAMSX3("RBL_ITEM")[1])
	
	DEFINE MSDIALOG oDlg TITLE cTitulo From aSize[7]*0.05,0 to aSize[6]*0.05,aSize[5]*0.35 OF oMainWnd PIXEL
	
		@ aPosObj[1,1]+2,aPosObj[1,2] SAY STR0052 SIZE 35,10 OF oDlg PIXEL  // "Habilidade:"
		@ aPosObj[1,1]+1,aPosObj[1,2]+30 MSGET oGCodHabi VAR cCodHabi PICTURE PesqPict("RBG","RBG_HABIL") F3 "RBG" SIZE TAMSX3("RBG_HABIL")[1],5 OF oDlg VALID ExistCpo("RBG",cCodHabi,1) PIXEL
		
		@ aPosObj[1,1]+2,aPosObj[1,2]+68 SAY STR0053 SIZE 35,10 OF oDlg PIXEL  // "Escala:"
		@ aPosObj[1,1]+1,aPosObj[1,2]+90 MSGET oGEscala VAR Eval(bEscala) PICTURE PesqPict("RBK","RBK_ESCALA") SIZE TAMSX3("RBK_ESCALA")[1],5 OF oDlg WHEN .F. PIXEL
		
		@ aPosObj[1,1]+2,aPosObj[1,2]+110 SAY STR0054 SIZE 45,10 OF oDlg PIXEL  // "Item da Escala:"
		@ aPosObj[1,1]+1,aPosObj[1,2]+150 MSGET oGItEsc VAR cItEscala PICTURE PesqPict("RBL","RBL_ITEM") F3 "RBL02" SIZE TAMSX3("RBL_ITEM")[1],5 OF oDlg VALID ExistCpo("RBL",cEscala+cItEscala,1) PIXEL
		
   		DEFINE SBUTTON oBtnOk FROM aPosObj[1,1]+1,aPosObj[1,2]+179 TYPE 1  ACTION (IIF(At330VAddH(oTreeDtFil,cCodHabi,cEscala,cItEscala,nNivHabi,lTecXRh),oDlg:End(),lRetorno := .F.))  ENABLE OF oDlg
	
	ACTIVATE DIALOG oDlg CENTERED
	
Else                            
	
	DEFINE MSDIALOG oDlg TITLE cTitulo From aSize[7]*0.05,0 to aSize[6]*0.05,aSize[5]*0.30 OF oMainWnd PIXEL
	
		@ aPosObj[1,1]+2,aPosObj[1,2] SAY STR0052 SIZE 35,10 OF oDlg PIXEL  //"Habilidade:" 
		@ aPosObj[1,1]+1,aPosObj[1,2]+30 MSGET oGCodHabi VAR cCodHabi PICTURE "@!" F3 "A4" SIZE 15,5 OF oDlg VALID ExistCpo("SX5","A4"+cCodHabi) PIXEL
		@ aPosObj[1,1]+2,aPosObj[1,2]+68 SAY STR0055 SIZE 35,10 OF oDlg PIXEL  // "Nível Mínimo:"
		@ aPosObj[1,1]+1,aPosObj[1,2]+103 MSGET oGNivHabi VAR nNivHabi PICTURE PesqPict("AA2","AA2_NIVEL") SIZE 35,5 OF oDlg VALID Positivo(nNivHabi) PIXEL
		
		DEFINE SBUTTON oBtnOk FROM aPosObj[1,1]+1,aPosObj[1,2]+150 TYPE 1  ACTION (IIF(At330VAddH(oTreeDtFil,cCodHabi,cEscala,cItEscala,nNivHabi,lTecXRh),oDlg:End(),lRetorno := .F.))  ENABLE OF oDlg
	
	ACTIVATE DIALOG oDlg CENTERED
	
EndIf

Return( lRetorno )

//------------------------------------------------------------------------------
/*/{Protheus.doc} At330IntRg
Interface para adicionar regioes de atendimento.

@sample 	At330IntRg(oTreeDtFil)

@param		ExpO1 	Objeto DBTree Detalhes do Atendente | Filtro. 

@return		ExpL 	Verdadeiro

@author		Anderson Silva
@since		30/10/2012
@version	P12   
/*/
//------------------------------------------------------------------------------
Static Function At330IntRg(oTreeDtFil)

Local lRetorno	:= .T.												// Retorno da rotina.
Local oDlg 		:= Nil     											// Janela principal.
Local aSize     := MsAdvSize()										// Dimensao da janela criada pelo Protheus.
Local aObjects  := {{100,100,.T.,.T.}} 							// Deficao do objeto.
Local aInfo     := {aSize[1],aSize[2],aSize[3],aSize[4],3,3}		// Area de trabalho dos objetos.
Local aPosObj   := MsObjSize( aInfo, aObjects )	   					// Dimensoes da janela principal.
Local cTitulo	:= STR0056											// Titulo da janela principal (Adicionar).
Local oGCodReg	:= Nil												// Objeto MsGet habilidades.
Local cCodReg	:= Space(3)                                       	// Codigo da habilidade.
Local oBtnOk	:= Nil												// Botao OK.

DEFINE MSDIALOG oDlg TITLE cTitulo From aSize[7]*0.05,0 to aSize[6]*0.05,aSize[5]*0.15 OF oMainWnd PIXEL

	@ aPosObj[1,1]+2,aPosObj[1,2] SAY STR0049 SIZE 35,10 OF oDlg PIXEL  // "Região:"
	@ aPosObj[1,1]+1,aPosObj[1,2]+22 MSGET oGCodReg VAR cCodReg PICTURE "@!" F3 "A2" SIZE 3,5 OF oDlg VALID ExistCpo("SX5","A2"+cCodReg) PIXEL
	
	DEFINE SBUTTON oBtnOk FROM aPosObj[1,1]+1,aPosObj[1,2]+58 TYPE 1  ACTION (IIF(At330VAddR(oTreeDtFil,cCodReg),oDlg:End(),lRetorno := .F.))  ENABLE OF oDlg
	
ACTIVATE DIALOG oDlg CENTERED

Return( lRetorno )   


//------------------------------------------------------------------------------
/*/{Protheus.doc} At330IntCg
Interface para adicionar cargos do RH.

@sample 	At330IntCg(oTreeDtFil)

@param		ExpO1 	Objeto DBTree Detalhes do Atendente | Filtro. 

@return		ExpL 	Verdadeiro

@author		Anderson Silva
@since		24/01/2013
@version	P12   
/*/
//------------------------------------------------------------------------------
Static Function At330IntCg(oTreeDtFil)

Local lRetorno 	:= .T.												// Retorno da rotina.
Local oDlg 		:= Nil     											// Janela principal.
Local aSize     := MsAdvSize()										// Dimensao da janela criada pelo Protheus.
Local aObjects  := {{100,100,.T.,.T.}} 							// Deficao do objeto.
Local aInfo     := {aSize[1],aSize[2],aSize[3],aSize[4],3,3}		// Area de trabalho dos objetos.
Local aPosObj   := MsObjSize( aInfo, aObjects )	   					// Dimensoes da janela principal.
Local cTitulo	:= STR0056											// Titulo da janela principal (Adicionar).
Local oGCodCar	:= Nil												// Objeto MsGet habilidades.
Local cCodCar	:= Space(5)                                       	// Codigo da habilidade.
Local oBtnOk	:= Nil												// Botao OK.

DEFINE MSDIALOG oDlg TITLE cTitulo From aSize[7]*0.05,0 to aSize[6]*0.05,aSize[5]*0.16 OF oMainWnd PIXEL

	@ aPosObj[1,1]+2,aPosObj[1,2] SAY STR0167 SIZE 35,10 OF oDlg PIXEL  // "Cargo:"
	@ aPosObj[1,1]+1,aPosObj[1,2]+23 MSGET oGCodCar VAR cCodCar PICTURE "@!" F3 "SQ3ABO" SIZE 3,5 OF oDlg VALID ExistCpo("SQ3",cCodCar) PIXEL
	
	DEFINE SBUTTON oBtnOk FROM aPosObj[1,1]+1,aPosObj[1,2]+66 TYPE 1  ACTION (IIF(At330VAddC(oTreeDtFil,cCodCar),oDlg:End(),lRetorno := .F.))  ENABLE OF oDlg
	
ACTIVATE DIALOG oDlg CENTERED

Return( lRetorno )            

//------------------------------------------------------------------------------
/*/{Protheus.doc} At330IntFu
Interface para adicionar funcoes do RH.

@sample 	At330IntFu(oTreeDtFil)

@param		ExpO1 	Objeto DBTree Detalhes do Atendente | Filtro. 

@return		ExpL 	Verdadeiro

@author		Anderson Silva
@since		24/01/2013
@version	P12   
/*/
//------------------------------------------------------------------------------
Static Function At330IntFu(oTreeDtFil)

Local lRetorno 	:= .T.												// Retorno da rotina.
Local oDlg 		:= Nil     											// Janela principal.
Local aSize     := MsAdvSize()										// Dimensao da janela criada pelo Protheus.
Local aObjects  := {{100,100,.T.,.T.}} 							// Deficao do objeto.
Local aInfo     := {aSize[1],aSize[2],aSize[3],aSize[4],3,3}		// Area de trabalho dos objetos.
Local aPosObj   := MsObjSize( aInfo, aObjects )	   					// Dimensoes da janela principal.
Local cTitulo	:= STR0056											// Titulo da janela principal (Adicionar).
Local oGCodFun	:= Nil												// Objeto MsGet funcao.
Local cCodFun	:= Space(5)                                       	// Codigo da funcao.
Local oBtnOk	:= Nil												// Botao OK.

DEFINE MSDIALOG oDlg TITLE cTitulo From aSize[7]*0.05,0 to aSize[6]*0.05,aSize[5]*0.16 OF oMainWnd PIXEL

	@ aPosObj[1,1]+2,aPosObj[1,2] SAY STR0168 SIZE 35,10 OF oDlg PIXEL  // "Função:"
	@ aPosObj[1,1]+1,aPosObj[1,2]+24 MSGET oGCodFun VAR cCodFun PICTURE "@!" F3 "SRJ" SIZE 3,5 OF oDlg VALID ExistCpo("SRJ",cCodFun) PIXEL
	
	DEFINE SBUTTON oBtnOk FROM aPosObj[1,1]+1,aPosObj[1,2]+66 TYPE 1  ACTION (IIF(At330VAddF(oTreeDtFil,cCodFun),oDlg:End(),lRetorno := .F.))  ENABLE OF oDlg
	
ACTIVATE DIALOG oDlg CENTERED

Return( lRetorno )     


//------------------------------------------------------------------------------
/*/{Protheus.doc} At330IntTu
Interface para adicionar turnos de trabalho do RH.

@sample 	At330IntTu(oTreeDtFil)

@param		ExpO1 	Objeto DBTree Detalhes do Atendente | Filtro. 

@return		ExpL 	Verdadeiro

@author		Anderson Silva
@since		24/01/2013
@version	P12   
/*/
//------------------------------------------------------------------------------
Static Function At330IntTu(oTreeDtFil)

Local lRetorno  := .T.												// Retorno da rotina.
Local oDlg 		:= Nil     											// Janela principal.
Local aSize     := MsAdvSize()										// Dimensao da janela criada pelo Protheus.
Local aObjects  := {{100,100,.T.,.T.}} 							// Deficao do objeto.
Local aInfo     := {aSize[1],aSize[2],aSize[3],aSize[4],3,3}		// Area de trabalho dos objetos.
Local aPosObj   := MsObjSize( aInfo, aObjects )	   					// Dimensoes da janela principal.
Local cTitulo	:= STR0056											// Titulo da janela principal (Adicionar).
Local oGCodTur	:= Nil												// Objeto MsGet funcao.
Local cCodTur	:= Space(3)                                       	// Codigo da funcao.
Local oBtnOk	:= Nil												// Botao OK.

DEFINE MSDIALOG oDlg TITLE cTitulo From aSize[7]*0.05,0 to aSize[6]*0.05,aSize[5]*0.15 OF oMainWnd PIXEL

	@ aPosObj[1,1]+2,aPosObj[1,2] SAY STR0169 SIZE 35,10 OF oDlg PIXEL  // "Turno:"
	@ aPosObj[1,1]+1,aPosObj[1,2]+21 MSGET oGCodTur VAR cCodTur PICTURE "@!" F3 "SR6" SIZE 3,5 OF oDlg VALID ExistCpo("SR6",cCodTur) PIXEL
	
	DEFINE SBUTTON oBtnOk FROM aPosObj[1,1]+1,aPosObj[1,2]+57 TYPE 1  ACTION (IIF(At330VAddT(oTreeDtFil,cCodTur),oDlg:End(),lRetorno := .F.))  ENABLE OF oDlg
	
ACTIVATE DIALOG oDlg CENTERED

Return( lRetorno )

//------------------------------------------------------------------------------
/*/{Protheus.doc} At330IntSe
Interface para adicionar Sequencia do turno de trabalho

@sample 	At330IntSe(oTreeDtFil)

@param		ExpO1 	Objeto DBTree Detalhes do Atendente | Filtro. 

@return		ExpL 	Verdadeiro

@since		24/01/2013
@version	P12   
/*/
//------------------------------------------------------------------------------
Static Function At330IntSe(oTreeDtFil)

Local lRetorno  := .T.												// Retorno da rotina.
Local oDlg 		:= Nil     											// Janela principal.
Local aSize     := MsAdvSize()										// Dimensao da janela criada pelo Protheus.
Local aObjects  := {{100,100,.T.,.T.}} 							// Deficao do objeto.
Local aInfo     := {aSize[1],aSize[2],aSize[3],aSize[4],3,3}		// Area de trabalho dos objetos.
Local aPosObj   := MsObjSize( aInfo, aObjects )	   					// Dimensoes da janela principal.
Local cTitulo	:= STR0056											// Titulo da janela principal (Adicionar).
Local oGCodSeq	:= Nil												// Objeto MsGet funcao.
Local cCodSeq	:= Space(2)                                       	// Codigo da funcao.
Local oBtnOk	:= Nil												// Botao OK.

DEFINE MSDIALOG oDlg TITLE cTitulo From aSize[7]*0.05,0 to aSize[6]*0.05,aSize[5]*0.15 OF oMainWnd PIXEL

	@ aPosObj[1,1]+2,aPosObj[1,2] SAY STR0205 SIZE 35,10 OF oDlg PIXEL  // "Sequencia:"
	@ aPosObj[1,1]+1,aPosObj[1,2]+21 MSGET oGCodSeq VAR cCodSeq PICTURE "@!" F3 "SPJTEC" SIZE 3,5 OF oDlg PIXEL
	
	DEFINE SBUTTON oBtnOk FROM aPosObj[1,1]+1,aPosObj[1,2]+57 TYPE 1  ACTION (IIF(At330VAddS(oTreeDtFil,cCodSeq ),oDlg:End(),lRetorno := .F.))  ENABLE OF oDlg
	
ACTIVATE DIALOG oDlg CENTERED

Return( lRetorno )


//------------------------------------------------------------------------------
/*/{Protheus.doc} At330IntCc
Interface para adicionar centro de custo do RH.

@sample 	At330IntCc(oTreeDtFil)

@param		ExpO1 	Objeto DBTree Detalhes do Atendente | Filtro. 

@return		ExpL 	Verdadeiro

@author		
@since		09/05/2013
@version	P12   
/*/
//------------------------------------------------------------------------------
Static Function At330IntCc(oTreeDtFil)
                 
Local lRetorno  := .T.												// Retorno da rotina.
Local oDlg 		:= Nil     											// Janela principal.
Local aSize     := MsAdvSize()										// Dimensao da janela criada pelo Protheus.
Local aObjects  := {{100,100,.T.,.T.}} 							// Deficao do objeto.
Local aInfo     := {aSize[1],aSize[2],aSize[3],aSize[4],3,3}		// Area de trabalho dos objetos.
Local aPosObj   := MsObjSize( aInfo, aObjects )	   					// Dimensoes da janela principal.
Local cTitulo	:= STR0056											// Titulo da janela principal (Adicionar).
Local oGCodCc	:= Nil												// Objeto MsGet centro de custo.
Local cCodCc	:= Space(9)                                       	// Codigo do centro de custo.
Local oBtnOk	:= Nil												// Botao OK.

DEFINE MSDIALOG oDlg TITLE cTitulo From aSize[7]*0.05,0 to aSize[6]*0.05,aSize[5]*0.16 OF oMainWnd PIXEL

	@ aPosObj[1,1]+2,aPosObj[1,2] SAY STR0196 SIZE 35,10 OF oDlg PIXEL  // "C.Custo:"
	@ aPosObj[1,1]+1,aPosObj[1,2]+22 MSGET oGCodCc VAR cCodCc PICTURE "@!" F3 "CTT" SIZE 3,5 OF oDlg VALID ExistCpo("CTT",cCodCc) PIXEL
	
	DEFINE SBUTTON oBtnOk FROM aPosObj[1,1]+1,aPosObj[1,2]+67 TYPE 1  ACTION (IIF(At330VAdCC(oTreeDtFil,cCodCc),oDlg:End(),lRetorno := .F.))  ENABLE OF oDlg
	
ACTIVATE DIALOG oDlg CENTERED

Return( lRetorno )

//------------------------------------------------------------------------------
/*/{Protheus.doc} At330VAddH
Valida e adiciona a habilidade na pasta Filtrar Atendentes por Habilidades.	

@sample 	At330VAddH(oTreeDtFil,cCodHabi,cEscala,cItEscala,nNivHabi,lTecXRh)

@param		ExpO1 	Objeto DBTree Detalhes do Atendente / Filtro.
			ExpC2	Habilidade.
			ExpC3	Escala.
			ExpC4	Item da Escala
			ExpN5	Nivel minino da Habilidade
			ExpL6	Integracao Gestao de Servicos com RH?
			 

@return		ExpL 	Verdadeiro / Falso

@author		Anderson Silva
@since		30/10/2012
@version	P12   
/*/
//------------------------------------------------------------------------------
Function At330VAddH(oTreeDtFil,cCodHabi,cEscala,cItEscala,nNivHabi,lTecXRh)

Local lRetorno	  := .T.			   					// Retorno da rotina.
Local cIdTree	  := ""					   				// Id utilizado para identificar o item do tree.
Local cDescHab	  := ""   								// Descricao da habilidade.
Local nPosPasta   := 0									// Posicao da pasta de habilidades na carga do Tree.
Local nPosItem    := 0									// Posicao de uma determinada habilidade.

Default cCodHabi  := "" 								// Codigo da habilidade.
Default cEscala   := ""									// Codigo da escala.
Default cItEscala := ""									// Item da escala.
Default nNivHabi  := 0 									// Nivel da habilidade.

If lTecXRh                

	If !Empty(cCodHabi)
		If ExistCpo("RBG",cCodHabi,1) .AND. ExistCpo("RBL",cEscala+cItEscala,1)
			nPosPasta := aScan(oTreeDtFil:Cargo,{|x| x[1] == "FILHAB"  })
			If nPosPasta > 0
				nPosItem := aScanX(oTreeDtFil:Cargo[nPosPasta],{|x,y| y > 1 .AND. x[2] == cCodHabi .AND. x[4] == cItEscala  })
				If nPosItem == 0
					If oTreeDtFil:TreeSeek("FILTRAR") .AND. oTreeDtFil:TreeSeek("FILHAB")
						cIdTree := Soma1(StrZero(oTreeDtFil:Total(),6))
						cDescHabil := Capital(AllTrim(FDesc("RBG",cCodHabi,"RBG_DESC")))
						cDescEscal := Capital(AllTrim(FDesc("RBK",cEscala,"RBK_DESCRI")))
						cDescItEsc := Capital(AllTrim(FDesc("RBL",cEscala+cItEscala ,"RBL_DESCRI")))
						oTreeDtFil:AddItem(STR0045+cDescHabil+STR0046+cDescEscal+STR0047+cDescItEsc,cIdTree,"PMSTASK4",,,,2) // "Habilidade: "#" | Escala: "#" | Item da Escala: "
						aAdd(oTreeDtFil:Cargo[nPosPasta],{cIdTree,cCodHabi,nNivHabi,cItEscala}) 
						oTreeDtFil:EndTree()
					EndIf
				Else     
					lRetorno := .F.
					MsgStop(STR0057+chr(10)+STR0058,STR0059) // "Habilidade duplicada!"#"Remova esta habilidade do filtro e adicione novamente."#"Atenção"
				EndIf
			EndIf
		Else 
			lRetorno := .F.
		EndIf
	Else 
		lRetorno := .F.                                                                               
		MsgAlert(STR0060,STR0059)	// "Habilidade não informada!"#"Atenção"
	EndIf
Else
	If !Empty(cCodHabi)
		If ExistCpo("SX5","A4"+cCodHabi)
			nPosPasta := aScan(oTreeDtFil:Cargo,{|x| x[1] == "FILHAB"  })
			If nPosPasta > 0
				nPosItem := aScanX(oTreeDtFil:Cargo[nPosPasta],{|x,y| y > 1 .AND. x[2] == cCodHabi })
				If nPosItem == 0
					If oTreeDtFil:TreeSeek("FILTRAR") .AND. oTreeDtFil:TreeSeek("FILHAB")
						cIdTree  := Soma1(StrZero(oTreeDtFil:Total(),6))
						cDescHab := Posicione("SX5",1,xFilial("SX5")+"A4"+cCodHabi,"X5_DESCRI")
						cDescHab := Capital(Alltrim(cDescHab))
						oTreeDtFil:AddItem(STR0052+cDescHab+STR0162+cValToChar(nNivHabi),cIdTree,"PMSTASK4",,,,2) // "Habilidade: "#" | Nivel Mínimo: "
						aAdd(oTreeDtFil:Cargo[nPosPasta],{cIdTree,cCodHabi,nNivHabi,cItEscala})
						oTreeDtFil:EndTree()
					EndIf
				Else 
					lRetorno := .F.
					MsgStop(STR0057+chr(10)+STR0058,STR0059) // "Habilidade duplicada!"#"Remova esta habilidade do filtro e adicione novamente."#"Atenção"
				EndIf
			EndIf
		Else
			lRetorno := .F.
		EndIf
	Else 
		lRetorno := .F.
		MsgAlert(STR0060,STR0059)	// "Habilidade não informada!"#"Atenção"
	EndIf
EndIf

Return( lRetorno )

//------------------------------------------------------------------------------
/*/{Protheus.doc} At330VAddR
Valida e adiciona a regiao na pasta Filtrar Atendentes por Regiao de Atendimento.

@sample 	At330VAddR(oTreeDtFil,cCodReg)

@param		ExpO1 	Objeto DBTree Detalhes do Atendente / Filtro.
			ExpC2	Regiao de Atendimento.

@return		ExpL 	Verdadeiro / Falso

@author		Anderson Silva
@since		30/10/2012
@version	P12   
/*/
//------------------------------------------------------------------------------
Function At330VAddR(oTreeDtFil,cCodReg)

Local lRetorno	  := .T.			// Retorno da rotina.
Local cIdTree	  := ""				// Id utilizado para identificar o item do tree.
Local cDescReg	  := ""     		// Descricao da regiao.
Local nPosPasta   := 0				// Posicao da pasta de regioes de atendimento na carga do Tree.
Local nPosItem    := 0				// Posicao de uma determinada regiao de atendimento.

Default cCodReg  := "" 				// Codigo da regiao.


If !Empty(cCodReg)
	If ExistCpo("SX5","A2"+cCodReg)
		nPosPasta := aScan(oTreeDtFil:Cargo,{|x| x[1] == "FILREG"  })
		If nPosPasta > 0
			nPosItem := aScanX(oTreeDtFil:Cargo[nPosPasta],{|x,y| y > 1 .AND. x[2] == cCodReg })
			If nPosItem == 0
				If oTreeDtFil:TreeSeek("FILTRAR") .AND. oTreeDtFil:TreeSeek("FILREG")
					cIdTree  := Soma1(StrZero(oTreeDtFil:Total(),6))
					cDescReg := Posicione("SX5",1,xFilial("SX5")+"A2"+cCodReg,"X5_DESCRI")
					cDescReg := Capital(Alltrim(cDescReg))
					oTreeDtFil:AddItem(STR0049+cDescReg,cIdTree,"PMSTASK4",,,,2) // "Região: "
					aAdd(oTreeDtFil:Cargo[nPosPasta],{cIdTree,cCodReg})
					oTreeDtFil:EndTree()
				EndIf
			Else
				lRetorno := .F.
				MsgStop(STR0062+chr(10)+STR0063,STR0061)  // "Região duplicada!"#"Remova esta região do filtro e adicione novamente."#"Atenção"
			EndIf
		EndIf
	Else
		lRetorno := .F.
	EndIf
Else
	lRetorno := .F.
	MsgAlert(STR0064,STR0061)  // "Região não informada!"#"Atenção"
EndIf


Return( lRetorno )  

//------------------------------------------------------------------------------
/*/{Protheus.doc} At330VAddC
Valida e adiciona o cargo na pasta Filtrar Atendentes por Cargo.

@sample 	At330VAddR(oTreeDtFil,cCodCar)

@param		ExpO1 	Objeto DBTree Detalhes do Atendente / Filtro.
			ExpC2	Cargo.

@return		ExpL 	Verdadeiro / Falso

@author		Anderson Silva
@since		24/01/2013
@version	P12   
/*/
//------------------------------------------------------------------------------
Function At330VAddC(oTreeDtFil,cCodCar)

Local lRetorno	  := .T.			// Retorno da rotina.
Local cIdTree	  := ""				// Id utilizado para identificar o item do tree.
Local cDescCar	  := ""     		// Descricao da regiao.
Local nPosPasta   := 0				// Posicao da pasta de cargos na carga do Tree.
Local nPosItem    := 0				// Posicao de um determinado cargo.

Default cCodCar  := "" 				// Codigo da regiao.


If !Empty(cCodCar)
	If ExistCpo("SQ3",cCodCar)
		nPosPasta := aScan(oTreeDtFil:Cargo,{|x| x[1] == "FILCAR"  })
		If nPosPasta > 0
			nPosItem := aScanX(oTreeDtFil:Cargo[nPosPasta],{|x,y| y > 1 .AND. x[2] == cCodCar })
			If nPosItem == 0
				If oTreeDtFil:TreeSeek("FILTRAR") .AND. oTreeDtFil:TreeSeek("FILCAR")
					cIdTree  := Soma1(StrZero(oTreeDtFil:Total(),6))
					cDescCar := FDESC("SQ3",cCodCar,"Q3_DESCSUM",,xFilial("SQ3"))                               
					cDescCar := Capital(Alltrim(cDescCar))
					oTreeDtFil:AddItem(STR0173+cDescCar,cIdTree,"PMSTASK4",,,,2) // "Cargo: "
					aAdd(oTreeDtFil:Cargo[nPosPasta],{cIdTree,cCodCar})
					oTreeDtFil:EndTree()
				EndIf
			Else
				lRetorno := .F.
				MsgStop(STR0170+chr(10)+STR0171,STR0172)  // "Cargo duplicado!"#"Remova este cargo do filtro e adicione novamente."#"Atenção"
			EndIf
		EndIf
	Else
		lRetorno := .F.
	EndIf
Else
	lRetorno := .F.
	MsgAlert(STR0174,STR0172)  // "Cargo não informado!"#"Atenção"*/
EndIf


Return( lRetorno )   

//------------------------------------------------------------------------------
/*/{Protheus.doc} At330VAddF
Valida e adiciona a funcao na pasta Filtrar Atendentes por Funcao.

@sample 	At330VAddF(oTreeDtFil,cCodFun)

@param		ExpO1 	Objeto DBTree Detalhes do Atendente / Filtro.
			ExpC2	Funcao.

@return		ExpL 	Verdadeiro / Falso

@author		Anderson Silva
@since		24/01/2013
@version	P12   
/*/
//------------------------------------------------------------------------------
Function At330VAddF(oTreeDtFil,cCodFun)

Local lRetorno	  := .T.			// Retorno da rotina.
Local cIdTree	  := ""				// Id utilizado para identificar o item do tree.
Local cDescFun	  := ""     		// Descricao da funcao.
Local nPosPasta   := 0				// Posicao da pasta de funcoes na carga do Tree.
Local nPosItem    := 0				// Posicao de uma determinada funcao.

Default cCodFun  := "" 				// Codigo da funcao.


If !Empty(cCodFun)
	If ExistCpo("SRJ",cCodFun)
		nPosPasta := aScan(oTreeDtFil:Cargo,{|x| x[1] == "FILFUN"  })
		If nPosPasta > 0
			nPosItem := aScanX(oTreeDtFil:Cargo[nPosPasta],{|x,y| y > 1 .AND. x[2] == cCodFun })
			If nPosItem == 0
				If oTreeDtFil:TreeSeek("FILTRAR") .AND. oTreeDtFil:TreeSeek("FILFUN")
					cIdTree  := Soma1(StrZero(oTreeDtFil:Total(),6))
					cDescFun := FDESC("SRJ",cCodFun,"RJ_DESC",,xFilial("SRJ"))                                
					cDescFun := Capital(Alltrim(cDescFun))
					oTreeDtFil:AddItem(STR0175+cDescFun,cIdTree,"PMSTASK4",,,,2) // "Função: "
					aAdd(oTreeDtFil:Cargo[nPosPasta],{cIdTree,cCodFun})
					oTreeDtFil:EndTree()
				EndIf
			Else  
				lRetorno := .F.
				MsgStop(STR0176+chr(10)+STR0177,STR0172)  // "Função duplicada!"#"Remova esta função do filtro e adicione novamente."#"Atenção"
			EndIf
		EndIf
	Else
		lRetorno := .F.
	EndIf
Else
	lRetorno := .F.
	MsgAlert(STR0178,STR0172)  // "Função não informada!"#"Atenção"
EndIf

Return( lRetorno )     

//------------------------------------------------------------------------------
/*/{Protheus.doc} At330VAddT
Valida e adiciona o turno de trabalho na pasta Filtrar Atendentes por Turno de Trabalho.

@sample 	At330VAddT(oTreeDtFil,cCodTur)

@param		ExpO1 	Objeto DBTree Detalhes do Atendente / Filtro.
			ExpC2	Turno de Trabalho.

@return		ExpL 	Verdadeiro / Falso

@author		Anderson Silva
@since		24/01/2013
@version	P12   
/*/
//------------------------------------------------------------------------------
Function At330VAddT(oTreeDtFil,cCodTur)

Local lRetorno	  := .T.			// Retorno da rotina.
Local cIdTree	  := ""				// Id utilizado para identificar o item do tree.
Local cDescTur	  := ""     		// Descricao do turno de trabalho.
Local nPosPasta   := 0				// Posicao da pasta de funcoes na carga do Tree.
Local nPosItem    := 0				// Posicao de uma determinada funcao.

Default cCodTur  := "" 				// Codigo do turno de trabalho.


If !Empty(cCodTur)
	If ExistCpo("SR6",cCodTur)
		nPosPasta := aScan(oTreeDtFil:Cargo,{|x| x[1] == "FILTUR"  })
		If nPosPasta > 0
			nPosItem := aScanX(oTreeDtFil:Cargo[nPosPasta],{|x,y| y > 1 .AND. x[2] == cCodTur })
			If nPosItem == 0
				If oTreeDtFil:TreeSeek("FILTRAR") .AND. oTreeDtFil:TreeSeek("FILTUR")
					cIdTree  := Soma1(StrZero(oTreeDtFil:Total(),6))
					cDescTur := FDESC("SR6",cCodTur,"R6_DESC",,xFilial("SR6"))                               
					cDescTur := Capital(Alltrim(cDescTur))
					oTreeDtFil:AddItem(STR0179+cDescTur,cIdTree,"PMSTASK4",,,,2) // "Turno: "
					aAdd(oTreeDtFil:Cargo[nPosPasta],{cIdTree,cCodTur})
					oTreeDtFil:EndTree()
				EndIf
			Else
				lRetorno := .F.
				MsgStop(STR0180+chr(10)+STR0181,STR0172)  // "Turno duplicado!"#"Remova este turno do filtro e adicione novamente."#"Atenção"
			EndIf
		EndIf
	Else
		lRetorno := .F.
	EndIf
Else 
	lRetorno := .F.
	MsgAlert(STR0182,STR0172)  // "Turno não informado!"#"Atenção"
EndIf

Return( lRetorno )


//------------------------------------------------------------------------------
/*/{Protheus.doc} At330VAddS
Valida e adiciona o sequencia do turno de trabalho na pasta Filtrar Atendentes por Sequencia do Turno de Trabalho.

@sample 	At330VAddS(oTreeDtFil,cCodSeq)

@param		ExpO1 	Objeto DBTree Detalhes do Atendente / Filtro.
			ExpC2	Sequencia do Turno de Trabalho.

@return		ExpL 	Verdadeiro / Falso

@since		22/08/2014
@version	P11.9
/*/
//------------------------------------------------------------------------------
Function At330VAddS(oTreeDtFil,cCodSeq)

Local lRetorno	  := .T.			// Retorno da rotina.
Local cIdTree	  := ""				// Id utilizado para identificar o item do tree.
Local cDescTur	  := ""     		// Descricao do turno de trabalho.
Local nPosPasta   := 0				// Posicao da pasta de funcoes na carga do Tree.
Local nPosItem    := 0				// Posicao de uma determinada funcao.

Default cCodSeq  := "" 				// Codigo do turno de trabalho.

If !Empty(cCodSeq)
	nPosPasta := aScan(oTreeDtFil:Cargo,{|x| x[1] == "FILSEQ"  })
	If nPosPasta > 0
		nPosItem := aScanX(oTreeDtFil:Cargo[nPosPasta],{|x,y| y > 1 .AND. x[2] == cCodSeq })
		If nPosItem == 0
			If oTreeDtFil:TreeSeek("FILTRAR") .AND. oTreeDtFil:TreeSeek("FILSEQ")
				cIdTree  := Soma1(StrZero(oTreeDtFil:Total(),6))                             
				cDescTur := Capital(Alltrim(cCodSeq))
				oTreeDtFil:AddItem(STR0205+cDescTur,cIdTree,"PMSTASK4",,,,2) // "Sequencia: "
				aAdd(oTreeDtFil:Cargo[nPosPasta],{cIdTree,cCodSeq})
				oTreeDtFil:EndTree()
			EndIf
		Else
			lRetorno := .F.
			MsgStop(STR0206+chr(10)+STR0207,STR0172)  // "Sequência duplicada!"#"Remova esta sequência do filtro e adicione novamente."#"Atenção"
		EndIf
	EndIf
EndIf

Return( lRetorno )



//------------------------------------------------------------------------------
/*/{Protheus.doc} At330VAdCC
Valida e adiciona o centro de custo na pasta Filtrar Atendentes por Centro de custo.

@sample 	At330VAdCC(oTreeDtFil,cCodCc)

@param		ExpO1 	Objeto DBTree Detalhes do Atendente / Filtro.
			ExpC2	Cargo.

@return		ExpL 	Verdadeiro / Falso

@author		
@since		09/05/2013
@version	P12   
/*/
//------------------------------------------------------------------------------
Function At330VAdCC(oTreeDtFil,cCodCc)

Local lRetorno	  := .T.			// Retorno da rotina.
Local cIdTree	  := ""				// Id utilizado para identificar o item do tree.
Local cDescCc	  := ""     			// Descricao do centro de custo.
Local nPosPasta   := 0				// Posicao da pasta de cargos na carga do Tree.
Local nPosItem    := 0				// Posicao de um determinado cargo.


Default cCodCc  := "" 				// Codigo da regiao.


If !Empty(cCodCc)
	If ExistCpo("CTT",cCodCc)
		nPosPasta := aScan(oTreeDtFil:Cargo,{|x| x[1] == "FILCC"  })
		If nPosPasta > 0
			nPosItem := aScanX(oTreeDtFil:Cargo[nPosPasta],{|x,y| y > 1 .AND. x[2] == cCodCc })
			If nPosItem == 0
				If oTreeDtFil:TreeSeek("FILTRAR") .AND. oTreeDtFil:TreeSeek("FILCC")
					cIdTree  := Soma1(StrZero(oTreeDtFil:Total(),6))
					cDescCc := FDESC("CTT",cCodCc,"CTT_CUSTO",,xFilial("CTT"))                               
					cDescCc := Capital(Alltrim(cDescCc))
					oTreeDtFil:AddItem(STR0196+cDescCc,cIdTree,"PMSTASK4",,,,2) // "C.Custo:"
					aAdd(oTreeDtFil:Cargo[nPosPasta],{cIdTree,cCodCc})
					oTreeDtFil:EndTree()
				EndIf
			Else
				lRetorno := .F.
				MsgStop(STR0191+chr(10)+STR0192,STR0172)  // "Centro de Custo duplicado"#"Remova este centro de custo do filtro e adicione novamente."#"Atenção"
			EndIf
		EndIf
	Else
		lRetorno := .F.
		MsgAlert(STR0193,STR0172)  // "Centro de Custo não informado!"#"Atenção"
	EndIf

EndIf

Return( lRetorno )

//------------------------------------------------------------------------------
/*/{Protheus.doc} At330RemIt
Remove item do filtro.

@sample 	At330RemIt(oTreeDtFil,lTecXRh)

@param		ExpO1 	Objeto DBTree Detalhes do Atendente | Filtro. 
			ExpL2	Integracao Gestao de Servicos com RH?

@return		ExpL 	Verdadeiro / Falso

@author		Anderson Silva
@since		30/10/2012
@version	P12   
/*/
//------------------------------------------------------------------------------
Function At330RemIt(oTreeDtFil,lTecXRh)

Local lRetorno		:= .T.								// Retorno da rotina.
Local nPos		:= 0        						// Posicao do elemento.
Local nTam		:= 0      							// Tamanho do array.
Local nPosItem  	:= 0								// Posicao de uma determinada habilidade.
Local nX		:= 0								// Incremento utilizado no laco for.
Local lPermFiltr	:= SuperGetMv("MV_TECPRMF",,.T.)    // Usuario tem permissão para manipular filtro

Do Case
	Case oTreeDtFil:Nivel() == 1 .OR. oTreeDtFil:Nivel() == 2
		lRetorno := .F.
		MsgStop(STR0065,STR0061) // "Não é possivel remover esta pasta."#"Atenção"
	Case ( oTreeDtFil:Nivel() == 3 .AND. AllTrim(oTreeDtFil:GetCargo()) $ "HabAtd|RegAtd" )
		lRetorno := .F.
		MsgStop(STR0066,STR0061)  // "Não é possivel remover este item."#"Atenção"
	OtherWise
		If lPermFiltr
			For nX := 1 To Len(oTreeDtFil:Cargo)
				nPosItem := aScanX(oTreeDtFil:Cargo[nX],{|x,y| y > 1 .AND. x[1] == AllTrim(oTreeDtFil:GetCargo()) })
				If nPosItem > 0
					ADel(oTreeDtFil:Cargo[nX],nPosItem) 
					nTam := Len(oTreeDtFil:Cargo[nX])-1
					ASize(oTreeDtFil:Cargo[nX],nTam)
					oTreeDtFil:DelItem()
					Exit
				EndIf
			Next nX
		Else	
			MsgAlert(STR0194,STR0051) 	//"Usuário não tem permissao para remover item"
		EndIf
EndCase


Return( lRetorno )
  
//------------------------------------------------------------------------------
/*/{Protheus.doc} At330ClrPt 
Limpa a pasta selecionada do filtro.

@sample 	At330ClrPt(oTreeDtFil)

@param		ExpO1 	Objeto DBTree Detalhes do Atendente | Filtro. 

@return		ExpL 	Verdadeiro / Falso

@author		Anderson Silva
@since		30/10/2012
@version	P12   
/*/
//------------------------------------------------------------------------------
Function At330ClrPt(oTreeDtFil)

Local lRetorno 		:= .T.		// Retorno da rotina.
Local nPosPasta 	:= 0		// Posicao dos itens habilidades na carga do Tree.  
Local lPermFiltr	:= SuperGetMv("MV_TECPRMF",,.T.)	// Usuario tem permissão para manipular filtro

Do Case
	
	Case oTreeDtFil:Nivel() == 2 .AND. Alltrim(oTreeDtFil:GetCargo()) $ "FILHAB"
		oTreeDtFil:DelItem()
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Limpa o array Habilidades ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		nPosPasta := aScan(oTreeDtFil:Cargo,{|x| x[1] == "FILHAB"  })
		oTreeDtFil:Cargo[nPosPasta] := {"FILHAB"}
		
		oTreeDtFil:TreeSeek("FILTRAR")
		oTreeDtFil:AddItem(STR0067,"FILHAB","FOLDER5","FOLDER6",,,2) // "Habilidades"
		oTreeDtFil:EndTree()
	Case oTreeDtFil:Nivel() == 2 .AND. Alltrim(oTreeDtFil:GetCargo()) $ "FILREG"
		oTreeDtFil:DelItem()
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Limpa o array Regiao de Atendimento ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		nPosPasta := aScan(oTreeDtFil:Cargo,{|x| x[1] == "FILREG"  })
		oTreeDtFil:Cargo[nPosPasta] := {"FILREG"}
		
		oTreeDtFil:TreeSeek("FILTRAR")
		oTreeDtFil:AddItem(STR0068,"FILREG","FOLDER5","FOLDER6",,,2) // "Região de Atendimento"
		oTreeDtFil:EndTree()
	Case oTreeDtFil:Nivel() == 2 .AND. Alltrim(oTreeDtFil:GetCargo()) $ "FILCAR"
		If lPermFiltr
			oTreeDtFil:DelItem()
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Limpa o array Cargo ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			nPosPasta := aScan(oTreeDtFil:Cargo,{|x| x[1] == "FILCAR"  })
			oTreeDtFil:Cargo[nPosPasta] := {"FILCAR"}
			
			oTreeDtFil:TreeSeek("FILTRAR")
			oTreeDtFil:AddItem(STR0164,"FILCAR","FOLDER5","FOLDER6",,,2) // "Cargo"
			oTreeDtFil:EndTree()
		Else
			MsgAlert(STR0195,STR0051) //"Usuário não tem permissao para limpar pasta"#"Atenção"
		EndIf	
	Case oTreeDtFil:Nivel() == 2 .AND. Alltrim(oTreeDtFil:GetCargo()) $ "FILFUN"
		If lPermFiltr
			oTreeDtFil:DelItem()
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Limpa o array Funcao ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			nPosPasta := aScan(oTreeDtFil:Cargo,{|x| x[1] == "FILFUN"  })
			oTreeDtFil:Cargo[nPosPasta] := {"FILFUN"}
			
			oTreeDtFil:TreeSeek("FILTRAR")
			oTreeDtFil:AddItem(STR0165,"FILFUN","FOLDER5","FOLDER6",,,2) // "Função"
			oTreeDtFil:EndTree()
		Else
			MsgAlert(STR0195,STR0051) //"Usuário não tem permissao para limpar pasta"#"Atenção"
		EndIf	
	Case oTreeDtFil:Nivel() == 2 .AND. Alltrim(oTreeDtFil:GetCargo()) $ "FILTUR"
		If lPermFiltr
			oTreeDtFil:DelItem()
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Limpa o array Turno de Trabalho ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			nPosPasta := aScan(oTreeDtFil:Cargo,{|x| x[1] == "FILTUR"  })
			oTreeDtFil:Cargo[nPosPasta] := {"FILTUR"}
			
			oTreeDtFil:TreeSeek("FILTRAR")
			oTreeDtFil:AddItem(STR0166,"FILTUR","FOLDER5","FOLDER6",,,2) // "Turno de Trabalho"
			oTreeDtFil:EndTree()
		Else
			MsgAlert(STR0195,STR0051) //"Usuário não tem permissao para limpar pasta"#"Atenção" 
		EndIf	
	Case l119 .AND. oTreeDtFil:Nivel() == 2 .AND. Alltrim(oTreeDtFil:GetCargo()) $ "FILSEQ"
		If lPermFiltr
			oTreeDtFil:DelItem()
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Limpa o array Sequencia do turno ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			nPosPasta := aScan(oTreeDtFil:Cargo,{|x| x[1] == "FILSEQ"  })
			oTreeDtFil:Cargo[nPosPasta] := {"FILSEQ"}
			
			oTreeDtFil:TreeSeek("FILTRAR")
			oTreeDtFil:AddItem(STR0112,"FILSEQ","FOLDER5","FOLDER6",,,2) // "Sequencia do turno"
			oTreeDtFil:EndTree()
		Else
			MsgAlert(STR0195,STR0051) //"Usuário não tem permissao para limpar pasta"#"Atenção" 
		EndIf		
	Case oTreeDtFil:Nivel() == 2 .AND. Alltrim(oTreeDtFil:GetCargo()) $ "FILCC"
		If lPermFiltr
			oTreeDtFil:DelItem()
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Limpa o array centro de custo ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
		    nPosPasta := aScan(oTreeDtFil:Cargo,{|x| x[1] == "FILCC" })
		    oTreeDtFil:Cargo[nPosPasta] := {"FILCC"}
		    
		    oTreeDtFil:TreeSeek("FILTRAR")
			oTreeDtFil:AddItem(STR0189,"FILCC","FOLDER5","FOLDER6",,,2)  // "Centro de Custo"	
			oTreeDtFil:EndTree()
		Else
			MsgAlert(STR0195,STR0051) //"Usuário não tem permissao para limpar pasta"#"Atenção"
		EndIf		
	OtherWise
		lRetorno := .F.
		MsgAlert(STR0069,STR0061)  // "Selecione uma pasta de filtro para limpar."#"Atenção"
EndCase

Return( lRetorno )

//------------------------------------------------------------------------------
/*/{Protheus.doc} At330ClrFl
Limpa todas as pastas do filtro.

@sample 	At330ClrFl(oTreeDtFil)

@param		ExpO1 	Objeto DBTree Detalhes do Atendente | Filtro. 
			ExpL2	Integracao Gestao de Servicos com RH? 
			ExpL3	Rotina de Substituicao de Atendentes?

@return		ExpL	Verdadeiro.

@author		Anderson Silva
@since		30/10/2012
@version	P12   
/*/
//------------------------------------------------------------------------------
Function At330ClrFl(oTreeDtFil,lTecXRh,lSubst)

Local lRetorno := .T.	// Retorno da rotina.
Local nPosPasta := 0	// Posicao dos itens habilidades na carga do Tree.
Local l119		:= FindFunction("Tx119Rel") .AND. Tx119Rel()//Versão 11.9

Default lSubst := .F.	// Rotina de Substituicao de Atendentes?

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Deleta a pasta habilidades da pasta de filtro. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If oTreeDtFil:TreeSeek("FILTRAR")
	If oTreeDtFil:TreeSeek("FILHAB") 
		oTreeDtFil:DelItem()
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Limpa o array habilidades ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		nPosPasta := aScan(oTreeDtFil:Cargo,{|x| x[1] == "FILHAB"  })
		oTreeDtFil:Cargo[nPosPasta] := {"FILHAB"}
	EndIf
EndIf
 
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Deleta a pasta regiao de atendimento da pasta de filtro. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If oTreeDtFil:TreeSeek("FILTRAR")
	If oTreeDtFil:TreeSeek("FILREG")
   		oTreeDtFil:DelItem()
   		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Limpa o array regiao de atendimento ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		nPosPasta := aScan(oTreeDtFil:Cargo,{|x| x[1] == "FILREG"  })
		oTreeDtFil:Cargo[nPosPasta] := {"FILREG"}
 	EndIf
EndIf
                                                 
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Deleta a pasta cargo da pasta de filtro. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If oTreeDtFil:TreeSeek("FILTRAR") .AND. lTecXRh		
	If oTreeDtFil:TreeSeek("FILCAR")
   		oTreeDtFil:DelItem()
   		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Limpa o array cargo ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		nPosPasta := aScan(oTreeDtFil:Cargo,{|x| x[1] == "FILCAR"  })
		oTreeDtFil:Cargo[nPosPasta] := {"FILCAR"}
 	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Deleta a pasta funcao da pasta de filtro. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If oTreeDtFil:TreeSeek("FILTRAR")
	If oTreeDtFil:TreeSeek("FILFUN")
   		oTreeDtFil:DelItem()
   		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Limpa o array funcao ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		nPosPasta := aScan(oTreeDtFil:Cargo,{|x| x[1] == "FILFUN"  })
		oTreeDtFil:Cargo[nPosPasta] := {"FILFUN"}
 	EndIf
EndIf  

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Deleta a pasta turno de trabalho da pasta de filtro. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If oTreeDtFil:TreeSeek("FILTRAR")
	If oTreeDtFil:TreeSeek("FILTUR")
   		oTreeDtFil:DelItem()
   		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Limpa o array turno de trabalho ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		nPosPasta := aScan(oTreeDtFil:Cargo,{|x| x[1] == "FILTUR"  })
		oTreeDtFil:Cargo[nPosPasta] := {"FILTUR"}
 	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Deleta a pasta sequencia do turno da pasta de filtro. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If l119 .AND. oTreeDtFil:TreeSeek("FILTRAR")
	If oTreeDtFil:TreeSeek("FILSEQ")
   		oTreeDtFil:DelItem()
   		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Limpa o array sequencia do turno ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		nPosPasta := aScan(oTreeDtFil:Cargo,{|x| x[1] == "FILSEQ"  })
		oTreeDtFil:Cargo[nPosPasta] := {"FILSEQ"}
 	EndIf
EndIf

If oTreeDtFil:TreeSeek("FILTRAR")
	If oTreeDtFil:TreeSeek("FILCC")
		oTreeDtFil:DelItem()
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Limpa o array centro de custo ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		nPosPasta := aScan(oTreeDtFil:Cargo,{|x| x[1] == "FILCC" })
		oTreeDtFil:Cargo[nPosPasta] := {"FILCC"}
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Adiciona as pastas no Tree ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If oTreeDtFil:TreeSeek("FILTRAR")
	oTreeDtFil:AddItem(STR0011,"FILHAB","FOLDER5","FOLDER6",,,2)          			// "Habilidades" 
	aAdd(oTreeDtFil:Cargo,{"FILHAB"})  
	oTreeDtFil:AddItem(STR0012,"FILREG","FOLDER5","FOLDER6",,,2)   				// "Região de Atendimento"
	aAdd(oTreeDtFil:Cargo,{"FILREG"})
	If lTecxRh
		oTreeDtFil:AddItem(STR0164,"FILCAR","FOLDER5","FOLDER6",,,2)      		// "Cargo"   
		aAdd(oTreeDtFil:Cargo,{"FILCAR"})
	EndIf 
	oTreeDtFil:AddItem(STR0165,"FILFUN","FOLDER5","FOLDER6",,,2)   			// "Função"	  
	aAdd(oTreeDtFil:Cargo,{"FILFUN"})
	oTreeDtFil:AddItem(STR0166,"FILTUR","FOLDER5","FOLDER6",,,2)   	   		// "Turno de Trabalho"	
	aAdd(oTreeDtFil:Cargo,{"FILTUR"})
	If l119
		oTreeDtFil:AddItem(STR0112,"FILSEQ","FOLDER5","FOLDER6",,,2)   	   		// "Sequencia Turno de Trabalho"	
		aAdd(oTreeDtFil:Cargo,{"FILSEQ"})    	
	EndIf
	oTreeDtFil:AddItem(STR0189,"FILCC","FOLDER5","FOLDER6",,,2)  			// "Centro de Custo"	
	aAdd(oTreeDtFil:Cargo,{"FILCC"})  
EndIf

Return( lRetorno )   


//------------------------------------------------------------------------------
/*/{Protheus.doc} At330TOS 
Tree com as Ordem de Servicos para alocacao.

@sample 	At330TOS(oTreeOS)

@param		ExpO1	Objeto DBTree Ordem de Servico.

@return		ExpL 	Verdadeiro

@author		Anderson Silva
@since		30/10/2012
@version	P12   
/*/
//------------------------------------------------------------------------------
Static Function At330TOS(oTreeOS)

Local lRetorno	 := .T.						// Retorno da rotina.
Local aArea 	 := GetArea()     			// Guarda area atual.
Local aAreaAB6	 := AB6->(GetArea())		// Guarda area AB6. 
Local aAreaAB7	 := AB7->(GetArea())		// Guarda area AB7.
Local aAreaAA3	 := AA3->(GetArea())		// Guarda area AA3.  
Local cIdTree	 := StrZero(0,6)			// Id utilizado para identificar o item do tree.
Local aCargo	 := {}   					// Array utilizado para carga das O/S no objeto DBTree.
Local cItemAB7	 := ""						// Item da O/S que sera utilizado para alocar o atendente no contrato.
Local cCodPro	 := ""						// Base de atendimento.
Local cIdUnico	 := ""						// Id unico da base de atendimento.
Local cTpContrt	 := "1"      				// Contrato de Manutencao.
Local cOS		 := ""                     	// Codigo da Ordem de Servico.
Local cUltIdTree := StrZero(0,6)			// Id do tree da ultima O/S adicionada no tree.
Local cBaseAtd	 := ""						// Base de atendimento

DbSelectArea("AB6")
DbSetOrder(6)

DbSelectArea("AB7")      
DbSetOrder(1)

DbSelectArea("AA3")
DbSetOrder(2)

If AB6->(DbSeek(xFilial("AB6")+cTpContrt+AAH->AAH_CONTRT))
	
	While ( AB6->(!Eof()) .AND. AB6->AB6_FILIAL == xFilial("AB6") .AND. AB6->AB6_TPCONT == cTpContrt .AND. AB6->AB6_CONTRT == AAH->AAH_CONTRT )
		
		If AB6->AB6_STATUS == "A"
			
			If AB7->(DbSeek(xFilial("AB7")+AB6->AB6_NUMOS))
				
				lCriaNivel := .T.
				
				While ( AB7->(!Eof()) .AND. AB7->AB7_FILIAL == xFilial("AB7") .AND. AB7->AB7_NUMOS == AB6->AB6_NUMOS )
					
					If AB7->AB7_TIPO $ "1|3"
						
						If AA3->( DbSeek(xFilial("AA3")+AAH->AAH_CONTRT+AB6->AB6_CODCLI+AB6->AB6_LOJA+AB7->AB7_CODPRO+AB7->AB7_NUMSER))
							
							If lCriaNivel
								cOS 	 	:= AB6->AB6_NUMOS
								cIdTree 	:= Soma1(cIdTree)
								cUltIdTree 	:= cIdTree
								lCriaNivel	:= .F.
								oTreeOS:AddItem(At330Title("AB6_NUMOS")+" - "+AB6->AB6_NUMOS+Space(100),cIdTree,"BR_VERDE",,,,1)
								aAdd(aCargo,{cIdTree,"OS",cOS,"",""})
							EndIf
							
							If oTreeOS:TreeSeek(cUltIdTree)
								cIdTree  := Soma1(cIdTree)
								cItemAB7 := AllTrim(AB7->AB7_ITEM)
								cCodPro	 := AllTrim(AA3->AA3_CODPRO)
								cIdUnico := AllTrim(AA3->AA3_NUMSER)
								cDesOcor := Capital(AllTrim(Posicione("AAG",1,xFilial("AAG")+AB7->AB7_CODPRB,"AAG_DESCRI")))
								cString	 := At330Title("AB7_ITEM")+": "+cItemAB7+" | "+At330Title("AB7_CODPRO")+": "+cCodPro+" | "+At330Title("AB7_NUMSER")+": "+cIdUnico+" | "+At330Title("AB7_CODPRB")+": "+cDesOcor
								cBaseAtd := AA3->AA3_CONTRT+AA3->AA3_CODCLI+AA3->AA3_LOJA+AA3->AA3_CODPRO+AA3->AA3_NUMSER
								cItemAB7 := AB7->AB7_NUMOS+AB7->AB7_ITEM
								oTreeOS:AddItem(cString,cIdTree,IIF(AB7->AB7_TIPO == "1","PMSTASK4","PMSTASK2"),,,,2)
								aAdd(aCargo,{cIdTree,"ITEM",cOS,cBaseAtd,cItemAB7})
							Endif
							
						EndIf
					EndIf
					AB7->(DbSkip())
				End
				
			EndIf
		EndIf
		
		AB6->(DbSkip())
	End
	
EndIf
 
If Len(aCargo) > 0
	oTreeOS:Cargo := aCargo
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Indica o termino da contrução da Tree. ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oTreeOS:EndTree()
Else
	oTreeOS:Cargo := {}	
EndIf	

RestArea(aArea)   
RestArea(aAreaAB6)
RestArea(aAreaAB7)
RestArea(aAreaAA3)

Return( lRetorno )

//------------------------------------------------------------------------------
/*/{Protheus.doc} At330VisOS 
Visualizacao da ordem de servico pelo Tree de O/S.

@sample 	At330VisOS(oTreeOS)

@param		ExpO1	Objeto DBTree Ordem de Servico.

@return		ExpL 	Verdadeiro

@author		Anderson Silva
@since		30/10/2012
@version	P12   
/*/
//------------------------------------------------------------------------------
Static Function At330VisOS(oTreeOS)

Local lRetorno  := .T. 							// Retorno da rotina.
Local nReg	 	:= 0  		   					// Numero do registro.
Local cAlias	:= "AB6"	   					// Tabela AB6.
Local nPos 		:= 0                            // Posicao da Ordem de Servico no Tree.

Private cCadastro	:= STR0070 					// "Ordem de Serviço"
Private aRotina		:= {}		  				// Variavel com a opcao visualizar.
Private Inclui		:= .F.						// Caso for inclusao.
Private Altera		:= .F.						// Caso for alteracao.

nPos := aScan(oTreeOS:Cargo,{|x| x[1] == AllTrim(oTreeOS:GetCargo())})

If nPos > 0
	
	DbSelectArea("AB6")
	DbSetOrder(1)       
	
	If DbSeek(xFilial("AB6")+oTreeOS:Cargo[nPos][3])
		nReg := AB6->(Recno())
		aRotina := {{STR0071,"AT450Visua",0,2}} 	// "Visualizar"
		AT450Visua(cAlias,nReg,1)
	EndIf
	
EndIf

Return( lRetorno )

//------------------------------------------------------------------------------
/*/{Protheus.doc} At330VBase 
Visualizacao da base de atendimento pelo Tree de O/S.

@sample 	At330VBase(oTreeOS)

@param		ExpO1	Objeto DBTree Ordem de Servico.

@return		ExpL 	Verdadeiro

@author		Anderson Silva
@since		30/10/2012
@version	P12   
/*/
//------------------------------------------------------------------------------
Static Function At330VBase(oTreeOS)

Local lRetorno 		 := .T. 						// Retorno da rotina.
Local nReg			 := 0  							// Numero do registro.
Local cAlias		 := "AA3"	   					// Tabela AA3.
Local nPos 	 		 := 0                           // Posicao da Ordem de Servico no Tree.

Private cCadastro	:= STR0072 						// "Ordem de Serviço"
Private aRotina		:= {}							// Variavel com a opcao visualizar.
Private Inclui		:= .F.		   					// Caso for inclusao.
Private Altera		:= .F.							// Caso for alteracao.

nPos := aScan(oTreeOS:Cargo,{|x| x[1] == AllTrim(oTreeOS:GetCargo())})

If nPos > 0 .AND. !Empty(oTreeOS:Cargo[nPos][4])
	
	DbSelectArea("AA3")
	DbSetOrder(2)                            
	
	If DbSeek(xFilial("AA3")+oTreeOS:Cargo[nPos][4])
		nReg := AA3->(Recno())
		aRotina := {{STR0071,"At040Visua",0,2}} 	// "Visualizar"
		At040Visua(cAlias,nReg,1)
	EndIf
Else
	MsgAlert(STR0073,STR0059) // Selecione um item da O/S para visualizar a base de atendimento."#"Atenção"
EndIf

Return( lRetorno )

//------------------------------------------------------------------------------
/*/{Protheus.doc} At330LtOs 
Legenda do Tree de O/S.

@sample 	At330LtOs()

@param		Nenhum

@return		Nenhum

@author		Anderson Silva
@since		30/10/2012
@version	P12   
/*/
//------------------------------------------------------------------------------
Function At330LtOs()

Local oLegenda  :=  FWLegend():New() 		// Objeto FwLegend.
                                                  	
oLegenda:Add("","BR_VERDE",STR0074)       	// "O/S - Aberta" 					
oLegenda:Add("","PMSTASK4",STR0075)  		// "Situação do Item - O/S"
oLegenda:Add("","PMSTASK2",STR0076)  		// "Situação do Item - Em Atendimento"

oLegenda:Activate()
oLegenda:View()
oLegenda:DeActivate()

Return Nil

//------------------------------------------------------------------------------
/*/{Protheus.doc} At330BrwA1 
Browse atendentes do Gestao de Servicos.

@sample 	At330BrwA1(oDlgAllAtd,oMrkAllAtd,aMrkAllAtd,lTecXRh)

@param		ExpO1	Objeto Panel atendentes.
			ExpO2 	Objeto FwMarkBrowse atendentes.
			ExpA3 	Array com as informacoes para popular o browse.
			ExpL4	Integracao Gestao de Servicos com RH?
			ExpA5	Data Inicial de alocação
			ExpA6	Data Final de alocação
@return		ExpL 	Verdadeiro

@author		Anderson Silva
@since		30/10/2012
@version	P12   
/*/
//------------------------------------------------------------------------------
Static Function At330BrwA1(oDlgAllAtd,oMrkAllAtd,aMrkAllAtd,lTecXRh, dAlocDe, dAlocAte)

Local lRetorno  := .T. 					// Retorno da rotina.
Local aSeek		:= {}					// Array com a chaves para busca.
Local aIndex	:= {}					// Array com indice.
Local cAliasTmp	:= aMrkAllAtd[1]		// Alias temporario.
Local cAliasIdx	:= aMrkAllAtd[2] 		// Index temporario.
Local aColumns	:= aMrkAllAtd[3]		// Colunas que serao exibidas no browse.
Local l119			:= FindFunction("Tx119Rel") .AND. Tx119Rel()//Versão 11.9

If !lTecXRh
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Remove os campos TMP_CARGO / TMP_SITFOL / TMP_DESC . ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	ADel(aColumns,8)
	ADel(aColumns,11)
	ADel(aColumns,12)
	ASize(aColumns,Len(aColumns)-3)
EndIf

DbSelectArea(cAliasTmp)
(cAliasTmp)->( DBSetIndex(cAliasIdx) )
(cAliasTmp)->( DbGoTop() )

aAdd(aSeek,{TxDadosCpo("AA1_CODTEC")[1],{{"","C",TamSX3("AA1_CODTEC")[1],TamSX3("AA1_CODTEC")[2],;
			TxDadosCpo("AA1_CODTEC")[1],PesqPict("AA1","AA1_CODTEC")}} } )

oMrkAllAtd := FWMarkBrowse():New()
oMrkAllAtd:SetFieldMark("TMP_OK")
oMrkAllAtd:SetOwner(oDlgAllAtd)
oMrkAllAtd:oBrowse:SetDataQuery(.F.)
oMrkAllAtd:oBrowse:SetDataTable(.T.)
oMrkAllAtd:SetAlias(cAliasTmp)
oMrkAllAtd:oBrowse:SetSeek(,aSeek)
oMrkAllAtd:SetCustomMarkRec({|| At330CMkB1(oMrkAllAtd) })
oMrkAllAtd:SetAllMark({|| At330AMkB1(oMrkAllAtd) })
oMrkAllAtd:SetTemporary()
oMrkAllAtd:SetDescription("")
oMrkAllAtd:SetMenuDef("")
oMrkAllAtd:AddButton(STR0077,{|| At330VsAtd((oMrkAllAtd:Alias())->TMP_CODTEC)},,,,.F.,1) 	// "Visualizar Atendente"
oMrkAllAtd:AddButton(STR0078,{|| At330CAloc((oMrkAllAtd:Alias())->TMP_CODTEC)},,,,.F.,1) 	// "Controle de Alocação"
oMrkAllAtd:AddButton(STR0079,{|| At330LMkA1() },,,,.F.,2)                      			// "Legenda"

If l119 .AND. lTecXRh .AND. FindFunction("At570Detal")
	oMrkAllAtd:AddButton(STR0198,{|| At570Detal((oMrkAllAtd:Alias())->TMP_CODTEC, {{dAlocDe, "", dAlocAte, ""}} )},,,,.F.,1) 	// "Detalhes no RH"
EndIf
 
oMrkAllAtd:SetColumns(aColumns)
oMrkAllAtd:Activate()

Return( lRetorno )

//------------------------------------------------------------------------------
/*/{Protheus.doc} At330BrwA2 
Browse atendentes alocados do Gestao de Servicos

@sample 	At330BrwA2(oDlgAtdAlo,oMrkAtdAlo,aMrkAtdAlo,lTecXRh)

@param		ExpO1	Objeto Panel atendentes alocados.
			ExpO2 	Objeto FwMarkBrowse atendentes alocados.
			ExpA3 	Array com as informacoes para popular o browse.
			ExpL4	Integracao Gestao de Servicos com RH?   
			
@return		ExpL 	Verdadeiro

@author		Anderson Silva
@since		30/10/2012
@version	P12   
/*/
//------------------------------------------------------------------------------
Static Function At330BrwA2(oDlgAtdAlo,oMrkAtdAlo,aMrkAtdAlo,lTecXRh)

Local lRetorno  := .T. 					// Retorno da rotina.
Local aSeek		:= {}					// Array com a chaves para busca.
Local cAliasTmp	:= aMrkAtdAlo[1]		// Alias temporario.
Local cAliasIdx	:= aMrkAtdAlo[2] 		// Index temporario.
Local aColumns	:= aMrkAtdAlo[3]		// Colunas que serao exibidas no browse.

If lTecXRh
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Remove os campos TMP_DISP / TMP_SITFOL / TMP_DESC.  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	ADel(aColumns,9)
	ADel(aColumns,11)
	ADel(aColumns,12)
	ASize(aColumns,Len(aColumns)-3)
Else
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Remove os campos TMP_CARGO / TMP_DISP / TMP_SITFOL / TMP_DESC.  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	ADel(aColumns,8)
	ADel(aColumns,9)
	ADel(aColumns,11)
	ADel(aColumns,12)
	ASize(aColumns,Len(aColumns)-4)
EndIf

DbSelectArea(cAliasTmp)
(cAliasTmp)->( DBSetIndex(cAliasIdx) )
(cAliasTmp)->( DbGoTop() )

aAdd(aSeek,{TxDadosCpo("AA1_CODTEC")[1],{{"","C",TamSX3("AA1_CODTEC")[1],TamSX3("AA1_CODTEC")[2],TxDadosCpo("AA1_CODTEC")[1],PesqPict("AA1","AA1_CODTEC")}} } )

oMrkAtdAlo:= FWMarkBrowse():New()
oMrkAtdAlo:SetFieldMark("TMP_OK")
oMrkAtdAlo:SetOwner(oDlgAtdAlo)
oMrkAtdAlo:oBrowse:SetDataQuery(.F.)
oMrkAtdAlo:oBrowse:SetDataTable(.T.)
oMrkAtdAlo:SetAlias(cAliasTmp)
oMrkAtdAlo:oBrowse:SetSeek(,aSeek) 
oMrkAtdAlo:SetAllMark({|| At330AMkB2(oMrkAtdAlo) })  
oMrkAtdAlo:SetTemporary()
oMrkAtdAlo:SetDescription("")
oMrkAtdAlo:SetMenuDef("")
oMrkAtdAlo:AddButton(STR0077,{|| At330VsAtd((oMrkAtdAlo:Alias())->TMP_CODTEC)},,,,.F.,1) 		// "Visualizar Atendente"
oMrkAtdAlo:AddButton(STR0078,{|| At330CAloc((oMrkAtdAlo:Alias())->TMP_CODTEC)},,,,.F.,1)  	// "Controle de Alocação"
oMrkAtdAlo:AddButton(STR0079,{|| At330LMkA2()},,,,.F.,2)                               		// "Legenda"
                                           
oMrkAtdAlo:SetColumns(aColumns)
oMrkAtdAlo:Activate()

Return( lRetorno )

//------------------------------------------------------------------------------
/*/{Protheus.doc} At330Title 
Retorna o titulo do campo.

@sample 	At330Title(cCampoX3)

@param		ExpC1	Titulo do Campo.

@return		ExpC	Nome do campo 

@author		Anderson Silva
@since		30/10/2012
@version	P12   
/*/
//------------------------------------------------------------------------------
Function At330Title(cCampoX3)

Local cTitulo := ""			// Titulo do campo

Default cCampoX3 := ""		// Nome do Campo no SX3.

DbSelectArea("SX3")
DbSetOrder(2)

If DbSeek(cCampoX3)
	cTitulo := Alltrim(X3Titulo())
EndIf

Return( cTitulo )

//------------------------------------------------------------------------------
/*/{Protheus.doc} At330FEsc 
Filtro da Escala.

@sample 	At330FEsc()

@param		Nenhum

@return		ExpL - Condicao do Filtro.

@author		Anderson Silva
@since		30/10/2012
@version	P12   
/*/
//------------------------------------------------------------------------------
Function At330FEsc()

Local lCondicao := (RBL->RBL_ESCALA == cEscala)    // Codicao do Filtro.

Return( lCondicao )
     
//------------------------------------------------------------------------------
/*/{Protheus.doc} At330AtBrw 
Atualiza o browse da alocacao de atendentes. 

@sample 	At330AtBrw(oBrowse,cAlias)

@param		ExpO1 	Objeto Browse a ser atualizado.
			ExpC2 	Novo Alias.

@return		ExpL	Verdadeiro.

@author		Anderson Silva
@since		27/11/2012
@version	P12   
/*/
//------------------------------------------------------------------------------
Function At330AtBrw(oBrowse,cAlias)

Local lRetorno  := .T. 		// Retorno da rotina.
Local lGoTop 	:= .T.		// Posiciona no primeiro registro.

oBrowse:SetAlias(cAlias)
oBrowse:Refresh(lGoTop)     
oBrowse:OnChange() 

Return( lRetorno )

//------------------------------------------------------------------------------
/*/{Protheus.doc} At330VsAtd 
Visualiza o Atendente.

@sample 	At330VsAtd(cCodAtend)

@param		ExpC1	Codigo do Atendente.

@return		ExpL	Verdadeiro.

@author		Anderson Silva
@since		27/11/2012
@version	P12   
/*/
//------------------------------------------------------------------------------
Function At330VsAtd(cCodAtend)

Local lRetorno := .T. 		// Retorno na rotina.

If !Empty(cCodAtend)
	
	DbSelectArea("AA1")
	DbSetOrder(1)
	
	If DbSeek(xFilial("AA1")+cCodAtend)
		FWExecView(Upper(STR0071),"VIEWDEF.TECA020",1,/*oDlg*/,/*bCloseOnOk*/,/*bOk*/,/*nPercReducao*/)    // Visualizar
	EndIf
	
Else
	MsgAlert(STR0157,STR0158) // "Selecione um atendente para visualizar."###"Atenção"
EndIf

Return( lRetorno )
  
//------------------------------------------------------------------------------
/*/{Protheus.doc} At330LMkA1
Legenda do browse atendentes.

@sample 	At330LMkA1()

@param		Nenhum

@return		Nenhum

@author		Anderson Silva
@since		30/10/2012
@version	P12   
/*/
//------------------------------------------------------------------------------
Function At330LMkA1()

Local oLegenda  :=  FWLegend():New() 				// Objeto FwLegend.

oLegenda:Add("","BR_BRANCO",STR0080)     		  	// "Disponível / Não Alocado."
oLegenda:Add("","BR_AMARELO",STR0081)				// "Não Disponível / Alocado."
oLegenda:Add("","BR_VERMELHO",STR0082)      		// "Não Disponível / Restrito no RH."

oLegenda:Activate()
oLegenda:View()
oLegenda:DeActivate()

Return Nil
 
//------------------------------------------------------------------------------
/*/{Protheus.doc} At330LMkA2
Legenda do Browse Atendentes Alocado no Contrato.

@sample 	At330LMkA2()

@param		Nenhum

@return		Nenhum

@author		Anderson Silva
@since		30/10/2012
@version	P12   
/*/
//------------------------------------------------------------------------------
Function At330LMkA2()

Local oLegenda  :=  FWLegend():New() 		// Objeto FwLegend.

oLegenda:Add("","BR_PRETO",STR0083)     	// "Alocado."

oLegenda:Activate()
oLegenda:View()
oLegenda:DeActivate()

Return Nil
   
//------------------------------------------------------------------------------
/*/{Protheus.doc} At330ClrDt
Limpa as pastas do detalhes do atendente.

@sample 	At330ClrDt(oTreeDtFil)

@param		ExpO1 	Objeto DBTree Detalhes do Atendente / Filtro.

@return		ExpL	Verdadeiro.

@author		Anderson Silva
@since		30/10/2012
@version	P12   
/*/
//------------------------------------------------------------------------------
Function At330ClrDt(oTreeDtFil)

Local lRetorno := .T.   // Retorno da rotina.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Deleta a pasta habilidades do ultimo atendente selecionado no grid. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oTreeDtFil:TreeSeek("DETATD")
oTreeDtFil:TreeSeek("HABATEND")
oTreeDtFil:DelItem()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Deleta a pasta regiao de atendimento do ultimo atendente selecionado no grid. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oTreeDtFil:TreeSeek("DETATD")
oTreeDtFil:TreeSeek("REGATEND")
oTreeDtFil:DelItem()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Adiciona uma nova pasta habilidade para atendente selecionado no grid. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oTreeDtFil:TreeSeek("DETATD")
oTreeDtFil:AddItem(STR0067,"HABATEND","FOLDER5","FOLDER6",,,2) 	// "Habilidades" 
oTreeDtFil:AddItem(STR0012,"REGATEND","FOLDER5","FOLDER6",,,2)		// "Região de Atendimento"

Return( lRetorno )   


//------------------------------------------------------------------------------
/*/{Protheus.doc} At330GAtIt
Retorna os atendentes no item da O.S. 

@sample 	At330GAtIt(oTreeOS,oMrkAtdAlo)

@param		ExpO1	Objeto DBTree Ordem de Servico.
			ExpO2 	Objeto FwMarkBrowse atendentes alocados.
			
@return		ExpL	Verdadeiro.

@author		Anderson Silva
@since		27/11/2012
@version	P12   
/*/
//------------------------------------------------------------------------------
Static Function At330GAtIt(oTreeOS,oMrkAtdAlo)

Local lRetorno	:= .T.	   	// Retorno da rotina
Local nPosItOS 	:= 0		// Posicao do elemento no array.

nPosItOS := aScan(oTreeOS:Cargo,{|x| x[1] == AllTrim(oTreeOS:GetCargo()) .AND. x[2] == "ITEM" })

If nPosItOS > 0
	MsgRun(STR0084,STR0085,{|| ApagarTemp(oMrkAtdAlo:Alias()), aMrkAtdAlo := ListarApoio(/*dAlocDe*/,/*dAlocAte*/,/*cCargo*/,;
	/*cFuncao*/,/*aHabil*/,"A",/*cContIni*/,/*cContFim*/,/*cCCusto*/,"2",2,oTreeOS:Cargo[nPosItOS][5],/*cTurno*/,/*Regiao*/),;
	At330AtBrw(oMrkAtdAlo,aMrkAtdAlo[1])})	// "Localizando os atendentes alocados..."#"Aguarde"
EndIf
        
Return( lRetorno )


//------------------------------------------------------------------------------
/*/{Protheus.doc} At330GTree
Retorna os itens de uma determinada pasta de filtro do Tree.

@sample 	At330GTree(oTreeDtFil,cIdFolder)

@param		ExpO1	Objeto DBTree Detalhes do Atendente / Filtro.
			ExpC2	Id da pasta de filtro.	
			
@return		ExpA - Itens da pasta de filtro. 

@author		Anderson Silva
@since		24/01/2013
@version	P12   
/*/
//------------------------------------------------------------------------------
Function At330GTree(oTreeDtFil,cIdFolder)

Local aRet		:= {}			// Array com os itens do Tree.
Local nX		:= 0 			// Incremento utilizado no laco For.
Local nPosPasta := 0   			// Posicao dos itens habilidades na carga do Tree.

Default cIdFolder := ""

Do Case

Case ( cIdFolder == "FILHAB" )
	nPosPasta := aScan(oTreeDtFil:Cargo,{|x| x[1] == cIdFolder })		
	If nPosPasta > 0
		For nX := 2 To Len(oTreeDtFil:Cargo[nPosPasta])
			aAdd(aRet,{	oTreeDtFil:Cargo[nPosPasta][nX][2] ,;
						oTreeDtFil:Cargo[nPosPasta][nX][3]	,;
						oTreeDtFil:Cargo[nPosPasta][nX][4]	})
		Next nX
	EndIf  
Case ( cIdFolder == "FILREG" )
	nPosPasta := aScan(oTreeDtFil:Cargo,{|x| x[1] == cIdFolder })	
	If nPosPasta > 0
		For nX := 2 To Len(oTreeDtFil:Cargo[nPosPasta])
			aAdd(aRet,oTreeDtFil:Cargo[nPosPasta][nX][2])
		Next nX
	EndIf
Case ( cIdFolder == "FILCAR" )
	nPosPasta := aScan(oTreeDtFil:Cargo,{|x| x[1] == cIdFolder })	
	If nPosPasta > 0
		For nX := 2 To Len(oTreeDtFil:Cargo[nPosPasta])
			aAdd(aRet,oTreeDtFil:Cargo[nPosPasta][nX][2])
		Next nX
	EndIf   
Case ( cIdFolder == "FILFUN" )
	nPosPasta := aScan(oTreeDtFil:Cargo,{|x| x[1] == cIdFolder })	
	If nPosPasta > 0
		For nX := 2 To Len(oTreeDtFil:Cargo[nPosPasta])
			aAdd(aRet,oTreeDtFil:Cargo[nPosPasta][nX][2])
		Next nX
	EndIf
Case ( cIdFolder == "FILTUR" )
	nPosPasta := aScan(oTreeDtFil:Cargo,{|x| x[1] == cIdFolder })	
	If nPosPasta > 0
		For nX := 2 To Len(oTreeDtFil:Cargo[nPosPasta])
			aAdd(aRet,oTreeDtFil:Cargo[nPosPasta][nX][2])
		Next nX
	EndIf
Case ( cIdFolder == "FILSEQ" )
	nPosPasta := aScan(oTreeDtFil:Cargo,{|x| x[1] == cIdFolder })	
	If nPosPasta > 0
		For nX := 2 To Len(oTreeDtFil:Cargo[nPosPasta])
			aAdd(aRet,oTreeDtFil:Cargo[nPosPasta][nX][2])
		Next nX
	EndIf	  	
EndCase

Return( aRet )

//------------------------------------------------------------------------------
/*/{Protheus.doc} At330CAloc
Retorna as regioes adicionada no filtro do Tree.

@sample 	At330CAloc(cCodAtend)

@param		ExpC1	Codigo Atendente.
			
@return		ExpL	Verdadeiro / Falso

@author		Anderson Silva
@since		27/11/2012
@version	P12   
/*/
//------------------------------------------------------------------------------
Function At330CAloc(cCodAtend)

Local lRetorno := .T.    // Retorno da rotina.

If !Empty(cCodAtend)
	TECA510(,cCodAtend)
Else 
	lRetorno := .F.
	MsgAlert(STR0152,STR0147) // "Selecione um atendente para visualizar a sua alocação."#"Atenção"
EndIf	

Return( lRetorno )   

//------------------------------------------------------------------------------
/*/{Protheus.doc} At330VdAlo 
Valida as informacoes do browse atendentes antes de alocar.

@sample 	At330VdAlo(oMrkAllAtd,oTreeOS,lRfzConsul)

@param		ExpO1 	Objeto FwMarkBrowse atendentes alocados.
			ExpO2 	Objeto DBTree Ordem de Servico.
			ExpL3 	Refaz a consulta de atendentes?
			ExpC4 	Codigo orçamento de serviços 

@return		ExpL 	Verdadeiro / Falso

@author		Anderson Silva
@since		18/12/2012
@version	P12   
/*/
//------------------------------------------------------------------------------
Static Function At330VdAlo(oMrkAllAtd,oTreeOS,lRfzConsul,cNrOrcSrv)

Local lRetorno  := .F. 									// Retorno da rotina.
Local aAreaTmp	:= (oMrkAllAtd:Alias())->(GetArea())	// Guarda area do browse.	
Local nPosItOS	:= 0									// Posicao do item da O/S.
Local lOrcSrv		:= .F.
Local l119			:= FindFunction("Tx119Rel") .AND. Tx119Rel()//Versão 11.9

Default cNrOrcSrv := ""

lOrcSrv := (l119 .AND. !Empty(cNrOrcSrv))

If !lRfzConsul
	(oMrkAllAtd:Alias())->(DbGoTop())
	
	While (oMrkAllAtd:Alias())->(!Eof())
		If !Empty((oMrkAllAtd:Alias())->TMP_OK)
			lRetorno := .T.
			Exit
		EndIf
		(oMrkAllAtd:Alias())->(DbSkip())
	End
	
	If !lRetorno
		MsgStop(STR0086,STR0059) // "Não há atendentes marcados para alocação."#"Atenção"
	EndIf	
	
	If !lOrcSrv .And. lRetorno 
		If Len(oTreeOS:Cargo) > 0
			nPosItOS := aScan(oTreeOS:Cargo,{|x| x[1] == AllTrim(oTreeOS:GetCargo()) .AND. x[2] == "ITEM" })
			If nPosItOS == 0
				lRetorno := .F.
				MsgAlert(STR0087,STR0059) // "Selecione um item da O/S para alocar este atendente"#"Atenção"
			EndIf
		Else
			lRetorno := .F.
			MsgAlert(STR0197,STR0059) //"Para realizar a alocação de atendentes inclua uma ordem de serviço para este contrato!"
		EndIf
	EndIf	
Else
	Aviso(STR0059,STR0088+Chr(10)+STR0089,{STR0161},2) // "Atenção"#"O período de alocação foi alterado."#"Em parâmetros clique no botão Ok para localizar os atendentes no período desejado." 
EndIf

RestArea(aAreaTmp)

Return( lRetorno )

//------------------------------------------------------------------------------
/*/{Protheus.doc} At330Aloca
Monta a alocacao dos atendentes selecionados no browse(Atendentes).

@sample 	At330Aloca(dAlocDe,dAlocAte,oMrkAllAtd,oMrkAtdAlo,oTreeOS,oTreeDtFil,
			oLbxCfgAlo,cItCbxSel,lTecXRh,aConfAloc,aMrkAllAtd,aMrkAtdAlo,cNrOrcSrv)


@param		ExpD1 	Alocacao De.
			ExpD2	Alocacao Ate.
			ExpO3 	Objeto FwMarkBrowse atendentes.
			ExpO4 	Objeto FwMarkBrowse atendentes alocados.
			ExpO5 	Objeto DBTree Ordem de Servico. 
			ExpO6	Objeto DBTree Detalhes do Atendente / Filtro.
			ExpO7 	Objeto ListBox Configuracao da Alocacao.
			ExpC8	Item selecionado no objeto ComboBox.
			ExpL9	Integracao Gestao de Servicos com RH?  
			ExpA10	Array com as configuracoes da alocacao.
			ExpA11	Array com atendentes do Gestao de Servicos.
			ExpA12	Array com os atendentes alocados no contrato.
			ExpC13 Codigo orçamento de serviços

@return		ExpL 	Verdadeiro / Falso

@author		Anderson Silva
@since		19/12/2012
@version	P12   
/*/
//------------------------------------------------------------------------------
Static Function At330Aloca( dAlocDe,dAlocAte,oMrkAllAtd,oMrkAtdAlo,oTreeOS,oTreeDtFil,;
							oLbxCfgAlo,cItCbxSel,lTecXRh,aConfAloc,aMrkAllAtd,aMrkAtdAlo,cNrOrcSrv ) 

Local lRetorno 		:= .F.  											// Retorno da validacao.
Local aAreaTmp 		:= (oMrkAllAtd:Alias())->(GetArea())   			// Guarda a area do browse.
Local cAlocDe	 	:= dToc(dAlocDe) 									// Alocacao De.
Local cAlocAte 		:= dToc(dAlocAte) 									// Alocacao Ate.
Local cCodAtend		:= "" 												// Codigo do Atendente.
Local cSim			:= STR0090   		  								// Indica o sim de acordo com o idioma corrente.
Local nPosAtd		:= 0 				   								// Posicao do atendente no array.
Local nPosCfgAlo	:= 0                                              	// Posicao da configuracao da alocacao (selecionada).
Local nPosItOS      := 0												// Posicao do item da O/S selecionada no Tree de OS.
Local aCalendAtd	:= {}												// Array com o calendario do RH do atendente.
Local aCalendInf	:= {}								                // Array com as informacoes do calendario do RH do atendente.
Local aAtdXCalen 	:= {} 												// Array com os atendentes X calendario do RH.		
Local cHrsCtrt		:= "" 												// Horas contratada (Caracter).
Local nHrsCtrt		:= 0 												// Horas contratada (Numerico).
Local cHrsAloc		:= "" 												// Horas alocadas (Caracter).
Local nHrsAloc		:= 0												// Horas alocadas (Numerico).
Local cSldHrs		:= ""												// Saldo de horas (Caracter).
Local nSldHrs		:= 0                                               	// Saldo de horas (Numerico).
Local nTotHrsAlo	:= 0  												// Total de horas para alocar.
Local nOpcA			:= 0 												// Opcao escolhida pelo usuario (1-Confirmar ou 2-Fechar).
Local l119			:= FindFunction("Tx119Rel") .AND. Tx119Rel()//Versão 11.9

Default cNrOrcSrv := ""
 
nPosCfgAlo	:= aScan(aConfAloc,{|x| Valtype(x[1]) == "O" .And. x[1]:cName == "LBOK" })

If Empty(cNrOrcSrv)
	nPosItOS 	:= aScan(oTreeOS:Cargo,{|x| x[1] == AllTrim(oTreeOS:GetCargo()) .AND. x[2] == "ITEM" })
EndIf

cHrsCtrt 	:= StrTran(aConfAloc[nPosCfgAlo][nPosHrsCtr],".","")
nHrsCtrt  	:= Val(StrTran(cHrsCtrt,",","."))

cHrsAloc 	:= StrTran(aConfAloc[nPosCfgAlo][nPosHrsAlo],".","")
nHrsAloc  	:= Val(StrTran(cHrsAloc,",","."))

cSldHrs 	:= StrTran(aConfAloc[nPosCfgAlo][nPosSaldo],".","")
nSldHrs		:= Val(StrTran(cSldHrs,",","."))

(oMrkAllAtd:Alias())->(DbGoTop())

While (oMrkAllAtd:Alias())->(!Eof())
	//Na versão 11.9 é possivel realizar alocação de atendente "Indisponivel" validando o horario alocado. 
	//Esta situação atende o processo de alocação do atendente no periodo da manhã em um contrato e no periodo da tarde em outro contrato
	If !Empty((oMrkAllAtd:Alias())->TMP_OK) .AND. (l119 .OR. AllTrim((oMrkAllAtd:Alias())->TMP_DISP) == AllTrim(cSim))
			lRetorno := TxCalenAtd(dAlocDe,dAlocAte,AllTrim((oMrkAllAtd:Alias())->TMP_CODTEC),@aCalendAtd,@aCalendInf,aConfAloc[nPosCfgAlo][nPosTurno],If(!Empty(aConfAloc[nPosCfgAlo][nPosSeqTrn]),aConfAloc[nPosCfgAlo][nPosSeqTrn], '01' ) )
			If ( lRetorno .AND. Len(aCalendAtd) > 0 )				
								aAdd(aAtdXCalen,{	(oMrkAllAtd:Alias())->TMP_CODTEC  							,;
									(oMrkAllAtd:Alias())->TMP_NOMTEC							,;
									(oMrkAllAtd:Alias())->TMP_CDFUNC							,;
									aConfAloc[nPosCfgAlo][nPosTurno]	  						,;									
									(oMrkAllAtd:Alias())->TMP_FUNCAO 							,;
									(oMrkAllAtd:Alias())->TMP_CARGO	   							,;
									aConfAloc[nPosCfgAlo][nPosIdCfg]   						,;
									Iif(!l119 .OR. Empty(cNrOrcSrv),oTreeOS:Cargo[nPosItOS][3], "")		,;
									Iif(!l119 .OR. Empty(cNrOrcSrv),oTreeOS:Cargo[nPosItOS][5], "")		,;
									aCalendAtd						   								,;
									aCalendInf 				   									,;
									Iif(Empty(cNrOrcSrv),"",aConfAloc[nPosCfgAlo][nPosLocal]),;
									aConfAloc[nPosCfgAlo][nPosSeqTrn]	  						})
									
				nTotHrsAlo += aCalendInf[1]
			EndIf		
	EndIf
	(oMrkAllAtd:Alias())->(DbSkip())
End

If Len(aAtdXCalen) > 0
	
	nOpcA := At330MntAl(aAtdXCalen,nSldHrs,nTotHrsAlo,lTecXRh,cNrOrcSrv)
	
	If nOpcA == 1
	
		MsgRun(STR0091,STR0092,{||( At330ClrDt(oTreeDtFil),ApagarTemp(oMrkAllAtd:Alias()),aMrkAllAtd := ListarApoio(dAlocDe,dAlocAte,;
		IIF(lTecXRh,{aConfAloc[oLbxCfgAlo:nAt][nPosCargo]},Nil),{aConfAloc[oLbxCfgAlo:nAt][nPosFuncao]},At330GTree(oTreeDtFil,"FILHAB"),;
		/*cDisponib*/,/*cContIni*/,/*cContFim*/,AAH->AAH_CCUSTO,cItCbxSel,/*nLegenda*/,/*cItemOS*/,{aConfAloc[oLbxCfgAlo:nAt][nPosTurno]},;
		At330GTree(oTreeDtFil,"FILREG"),/*lEstrut*/,/*aPeriodos*/,/*cIdCfg*/,/*cLocal*/,At330GTree(oTreeDtFil,"FILSEQ")),;
		At330AtBrw(oMrkAllAtd,aMrkAllAtd[1]))}) // "Atualizado o browse atendentes"#"Aguarde"

		If !l119 .OR. Empty(cNrOrcSrv)
			MsgRun(STR0093,STR0092,{|| ApagarTemp(oMrkAtdAlo:Alias()),aMrkAtdAlo := ListarApoio(/*dAlocDe*/,/*dAlocAte*/,/*cCargo*/,;
			/*cFuncao*/,/*aHabil*/,"A",/*cContIni*/,/*cContFim*/,/*cCCusto*/,"2",2,oTreeOS:Cargo[nPosItOS][5],/*cTurno*/,/*Regiao*/),;
			At330AtBrw(oMrkAtdAlo,aMrkAtdAlo[1])}) // "Atualizado o browse atendentes alocados..."#"Aguarde"
		Else
			MsgRun(STR0093,STR0092,{|| ApagarTemp(oMrkAtdAlo:Alias()),aMrkAtdAlo := ListarApoio(/*dAlocDe*/,/*dAlocAte*/,/*cCargo*/,;
			/*cFuncao*/,/*aHabil*/,"A",/*cContIni*/,/*cContFim*/,/*cCCusto*/,"2",2,/*cItemOS*/,/*aTurnos*/,/*aRegiao*/,/*lEstrut*/,/*aPeriodos*/,aConfAloc[oLbxCfgAlo:nAt][nPosIdCfg],aConfAloc[oLbxCfgAlo:nAt][nPosLocal]),;
			At330AtBrw(oMrkAtdAlo,aMrkAtdAlo[1])}) // "Atualizado o browse atendentes alocados..."#"Aguarde"
		EndIf		
		
		aConfAloc[nPosCfgAlo][nPosSaldo]	:= Transform(( nSldHrs - nTotHrsAlo ),PesqPict("ABQ","ABQ_SALDO"))
		aConfAloc[nPosCfgAlo][nPosHrsAlo]	:= Transform(( nHrsCtrt - ( nSldHrs - nTotHrsAlo ) ),PesqPict("ABQ","ABQ_TOTAL"))
		oLbxCfgAlo:Refresh()    
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Abate o saldo de horas do configurador de alocacao. ³
   		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		TxSaldoCfg(aConfAloc[nPosCfgAlo][nPosIdCfg],nTotHrsAlo,.F.)
		
	EndIf
	
Else
	lRetorno := .F.
	If lTecXRh
		MsgStop(STR0094,STR0061) // "O período selecionado não está disponivel no calendário do RH."#"Atenção"
	Else
		MsgStop(STR0095,STR0061) // "O período selecionado não está disponivel."#"Atenção"
	EndIf
EndIf

RestArea(aAreaTmp)

Return( lRetorno )                                                   

//------------------------------------------------------------------------------
/*/{Protheus.doc} At330MntAl
Monta a interface da previsao de alocacao.

@sample 	At330MntAl(aAtdXCalen,nSldHrs,nTotHrsAlo,lTecXRh)

@param		ExpA1 	Array com os atendentes X calendario do RH.
			ExpN2	Saldo de horas.
			ExpN3 	Total de Horas para alocar.
			ExpL4	Integracao Gestao de Servicos com RH?
			ExpC5 	Codigo orçamento de serviços

@return		ExpN 	Opcao escolhida pelo usuario (Confirmar ou Fechar).

@author		Anderson Silva
@since		19/12/2012
@version	P12   
/*/
//------------------------------------------------------------------------------
Function At330MntAl(aAtdXCalen,nSldHrs,nTotHrsAlo,lTecXRh, cNrOrcSrv)

Local oDlg 	   		:= Nil     											// Janela principal.
Local aSize    		:= MsAdvSize()										// Dimensao da janela criada pelo Protheus.
Local aObjects  	:= {{100,100,.T.,.T.}} 							// Deficao do objeto.
Local aInfo     	:= {aSize[1],aSize[2],aSize[3],aSize[4],3,3}		// Area de trabalho dos objetos.
Local aPosObj   	:= MsObjSize( aInfo, aObjects )	   					// Dimensoes da janela principal.
Local oFWLayer		:= Nil 												// Objeto FwLayer.
Local oDlgAtend		:= Nil 												// Janela atendentes.								
Local oDlgCalend	:= Nil 												// Janela calendario do atendente.
Local oBrwAtend		:= Nil												// Browse atendentes.
Local oBrwCalend	:= Nil												// Browse calendario do atendente.
Local oColAtend 	:= Nil												// Colunas do Browse atendentes.
Local oColCalend	:= Nil												// Colunas do Browse calendario do atendente.
Local oDlgInfAlo	:= Nil												// Janela informacoes da alocacao.
Local oDlgTotais	:= Nil												// Janela totais.
Local oMGHrsAlo		:= Nil												// Objeto MsGet horas alocadas.												
Local nHrsAlo		:= aAtdXCalen[1][11][1] 							// Horas alocadas.
Local oMGDiasTrb	:= Nil   											// Objeto MsGet dias trabalhados.	 													
Local nDiasTrb 		:= aAtdXCalen[1][11][2]							// Dias trabalhados.	
Local oMGSldHrs		:= Nil    											// Objeto MsGet saldo de horas.
Local nSdHrs		:= nSldHrs 											// Saldo de horas.
Local oMGTotAlo		:= Nil 												// Objeto MsGet total de horas para alocar.
Local nTHrsAlo		:= nTotHrsAlo 										// Total de horas para alocar.
Local oMGSHrsPrv	:= Nil    											// Objeto MsGet saldo de horas previsto.
Local nSHrsPrv		:= (nSldHrs-nTotHrsAlo) 						    // Saldo de horas previsto.
Local nOpcA			:= 0												// Opcao escolhida pelo usuario (1-Confirmar ou 2-Fechar).
Local lGoTop 		:= .T.												// Posiciona no primeiro registro.

Default cNrOrcSrv := ""

DEFINE MSDIALOG oDlg TITLE STR0096 From aSize[7],aSize[2] TO aSize[6],aSize[5] OF oMainWnd PIXEL  // "Previsão da Alocação dos Atendentes"

	oFWLayer := FWLayer():New()
	oFWLayer:Init(oDlg,.F.)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Janela configuracao para alocacao. ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oFWLayer:AddLine("LINEATD",40,.F.)	
	oFWLayer:AddCollumn("ATEND",100,.F.,"LINEATD")
	oFWLayer:AddWindow("ATEND","oDlgAtend",STR0097,100,.F.,.F.,,"LINEATD",{||})  // "Atendentes"
	
	oDlgAtend := oFWLayer:GetWinPanel("ATEND","oDlgAtend","LINEATD")


	DEFINE FWBROWSE oBrwAtend DATA ARRAY ARRAY aAtdXCalen LINE BEGIN 1 OF oDlgAtend

		ADD COLUMN oColAtend DATA &("{ || aAtdXCalen[oBrwAtend:At()][1] }") TITLE STR0098 SIZE TamSX3("AA1_CODTEC")[1] OF oBrwAtend   	   											   				// "Atendente"
		ADD COLUMN oColAtend DATA &("{ || aAtdXCalen[oBrwAtend:At()][2] }") TITLE STR0099 SIZE TamSX3("AA1_NOMTEC")[1] OF oBrwAtend   																// "Nome do Atend."
		ADD COLUMN oColAtend DATA &("{ || aAtdXCalen[oBrwAtend:At()][3] }") TITLE STR0100 SIZE TamSX3("AA1_CDFUNC")[1]  OF oBrwAtend	   															// "Cód.Func."
		ADD COLUMN oColAtend DATA &("{ || aAtdXCalen[oBrwAtend:At()][4] }") TITLE STR0101 SIZE TamSX3("AA1_TURNO")[1]  OF oBrwAtend   		   														// "Turno"
		ADD COLUMN oColAtend DATA &("{ || aAtdXCalen[oBrwAtend:At()][13] }") TITLE STR0204 SIZE TamSX3("RA_SEQTURN")[1]  OF oBrwAtend   		   														// "Seq. Turno"
		ADD COLUMN oColAtend DATA &("{ || Alltrim(FDESC('SR6',aAtdXCalen[oBrwAtend:At()][4],'R6_DESC'))}") TITLE STR0102 SIZE TamSX3("R6_DESC")[1]  OF oBrwAtend  					   				// "Descrição"
		ADD COLUMN oColAtend DATA &("{ || aAtdXCalen[oBrwAtend:At()][5] }") TITLE STR0103 SIZE TamSX3("AA1_FUNCAO")[1] OF oBrwAtend   																// "Função"
		ADD COLUMN oColAtend DATA &("{ || Alltrim(FDESC('SRJ',aAtdXCalen[oBrwAtend:At()][5],'RJ_DESC',,ABQ->ABQ_FILIAL)) }") TITLE STR0102 SIZE TamSX3("RJ_DESC")[1]  OF oBrwAtend    				// "Descrição"
		
		If lTecXRh
			ADD COLUMN oColAtend DATA &("{ || aAtdXCalen[oBrwAtend:At()][6] }") TITLE STR0104 SIZE TamSX3('RA_CARGO')[1]  OF oBrwAtend                                                				// "Cargo" 
			ADD COLUMN oColAtend DATA &("{ || Alltrim(FDESC('SQ3',aAtdXCalen[oBrwAtend:At()][6],'Q3_DESCSUM',,ABQ->ABQ_FILIAL)) }") TITLE STR0105 SIZE TamSX3("Q3_DESCSUM")[1]  OF oBrwAtend   		// "Descrição"
		EndIf
		
		

	ACTIVATE FWBROWSE oBrwAtend

	oFWLayer:AddLine("LINEPRV",40,.F.)
	oFWLayer:AddCollumn("CALEND",100,.F.,"LINEPRV")
	oFWLayer:AddWindow("CALEND","oDlgCalend",STR0106,100,.F.,.F.,,"LINEPRV",{||})		// "Calendário do Atendente"
	
	oDlgCalend := oFWLayer:GetWinPanel("CALEND","oDlgCalend","LINEPRV")


	DEFINE FWBROWSE oBrwCalend DATA ARRAY ARRAY aAtdXCalen[1][10] LINE BEGIN 1 OF oDlgCalend
	
		ADD COLUMN oColCalend DATA &("{ || aAtdXCalen[oBrwAtend:At()][10][oBrwCalend:At()][1] }") TITLE STR0107 SIZE 8 ALIGN 1 OF oBrwCalend		// "Data"
		ADD COLUMN oColCalend DATA &("{ || aAtdXCalen[oBrwAtend:At()][10][oBrwCalend:At()][2] }") TITLE STR0108 SIZE 5 ALIGN 1 OF oBrwCalend 		// "Dia da Semana"
		ADD COLUMN oColCalend DATA &("{ || aAtdXCalen[oBrwAtend:At()][10][oBrwCalend:At()][3] }") TITLE STR0109 SIZE 5 ALIGN 1 OF oBrwCalend  	 	// "Entrada"
		ADD COLUMN oColCalend DATA &("{ || aAtdXCalen[oBrwAtend:At()][10][oBrwCalend:At()][4] }") TITLE STR0110 SIZE 5 ALIGN 1 OF oBrwCalend       	// "Saída"
		ADD COLUMN oColCalend DATA &("{ || aAtdXCalen[oBrwAtend:At()][10][oBrwCalend:At()][5] }") TITLE STR0111 SIZE 5 ALIGN 1 OF oBrwCalend   		// "Horas Trab."
		ADD COLUMN oColCalend DATA &("{ || aAtdXCalen[oBrwAtend:At()][10][oBrwCalend:At()][6] }") TITLE STR0112 SIZE 2 ALIGN 1 OF oBrwCalend   		// "Sequência do Turno"
		
	ACTIVATE FWBROWSE oBrwCalend

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Janela configuracao para alocacao. ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oFWLayer:AddLine("LINEINFTOT",20,.F.)   
	oFWLayer:AddCollumn("INFOALO",38,.F.,"LINEINFTOT")
	oFWLayer:AddCollumn("TOTAIS",62,.F.,"LINEINFTOT")
	oFWLayer:AddWindow("INFOALO","oDlgInfAlo",STR0113,100,.F.,.F.,,"LINEINFTOT",{|| })									// "Informações da Alocação"
	oFWLayer:AddWindow("TOTAIS","oDlgTotais",STR0114,100,.F.,.F.,,"LINEINFTOT",{|| })	   									// "Saldos / Total"
	
	oDlgInfAlo := oFWLayer:GetWinPanel("INFOALO","oDlgInfAlo","LINEINFTOT")
	oDlgTotais := oFWLayer:GetWinPanel("TOTAIS","oDlgTotais","LINEINFTOT")

	@002,001 SAY STR0115 SIZE 40,10 OF oDlgInfAlo PIXEL       													   			// "Horas Alocar:"
	@001,038 MSGET oMGHrsAlo VAR nHrsAlo PICTURE PesqPict("ABQ","ABQ_SALDO")  WHEN .F.  SIZE 60,5 OF oDlgInfAlo PIXEL
	@002,104 SAY STR0116 SIZE 40,10 OF oDlgInfAlo PIXEL     														   		// "Dias Trab.:"
	@001,134 MSGET oMGDiasTrb VAR nDiasTrb PICTURE "@!"  WHEN .F.  SIZE 60,5 OF oDlgInfAlo PIXEL
	                                                            	
	@002,001 SAY STR0117 SIZE 50,10 OF oDlgTotais PIXEL         												   			// "Saldo de Hrs:"
	@001,038 MSGET oMGSldHrs VAR nSdHrs PICTURE PesqPict("ABQ","ABQ_SALDO")  WHEN .F.  SIZE 60,5 OF oDlgTotais PIXEL
	@002,103 SAY STR0118 SIZE 50,10 OF oDlgTotais PIXEL          										   					// "Total de Hrs. Alocar:"
	@001,158 MSGET oMGTotAlo VAR nTHrsAlo PICTURE PesqPict("ABQ","ABQ_SALDO")  WHEN .F.  SIZE 60,5 OF oDlgTotais PIXEL
	@002,223 SAY STR0119 SIZE 62,10 OF oDlgTotais PIXEL                           					   						// "Saldo de Hrs. (Estimado):"
	@001,289 MSGET oMGSHrsPrv VAR nSHrsPrv PICTURE PesqPict("ABQ","ABQ_SALDO")  WHEN .F.  SIZE 60,5 OF oDlgTotais PIXEL

	EnchoiceBar(oDlg, {|| MsgRun(STR0120,STR0121,{|| nOpcA := 1,At330GvAlo(aAtdXCalen,cNrOrcSrv) }),oDlg:End()},{|| nOpcA := 2,oDlg:End() })  // "Alocando os atendentes..."#"Aguarde"

	oBrwAtend:SetChange({||	oBrwCalend:SetArray(aAtdXCalen[oBrwAtend:At()][10]) , oBrwCalend:Refresh(lGoTop),;
	( nHrsAlo := aAtdXCalen[oBrwAtend:At()][11][1],oMGHrsAlo:CtrlRefresh()),;
	( nDiasTrb := aAtdXCalen[oBrwAtend:At()][11][2],oMGDiasTrb:CtrlRefresh())})

ACTIVATE DIALOG oDlg CENTERED

Return( nOpcA )

//------------------------------------------------------------------------------
/*/{Protheus.doc} At330CMkB1
Marca / Desmarca o atendente no browse.

@sample 	At330CMkB1(oMrkAllAtd)

@param		ExpO1 	Objeto FwMarkBrowse atendentes.

@return		ExpL 	Verdadeiro / Falso

@author		Anderson Silva
@since		19/12/2012
@version	P12   
/*/
//------------------------------------------------------------------------------
Static Function At330CMkB1(oMrkAllAtd)

Local lRetorno	:= .T.			// Retorno da rotina.
Local cSim		:= STR0090   	// Indica o sim de acordo com o idioma corrente.
Local lTecXRh 		:= SuperGetMv("MV_TECXRH",,.F.)	// Integracao Gestao de Servicos com RH?.

If ( !oMrkAllAtd:IsMark() )
	If AllTrim((oMrkAllAtd:Alias())->TMP_DISP) == AllTrim(cSim) .Or. ((((oMrkAllAtd:Alias())->TMP_DISP) <> Alltrim(cSim) ) .And. ((oMrkAllAtd:Alias())->TMP_ALOC == AllTrim(cSim)))
		RecLock(oMrkAllAtd:Alias(),.F.)
		(oMrkAllAtd:Alias())->TMP_OK  := oMrkAllAtd:Mark()
		(oMrkAllAtd:Alias())->(MsUnLock())
	ElseIf lTecXRh .AND. (oMrkAllAtd:Alias())->(FieldPos("TMP_DISPRH")) > 0 .AND. !AllTrim((oMrkAllAtd:Alias())->TMP_DISPRH) == AllTrim(cSim)
			lRetorno := .F.
			Help("",1,"At330CMkB1",,STR0197,2,0) //"Atendente possui bloqueio no RH."			
	Else 
		
		RecLock(oMrkAllAtd:Alias(),.F.)
		(oMrkAllAtd:Alias())->TMP_OK  := oMrkAllAtd:Mark()
		(oMrkAllAtd:Alias())->(MsUnLock())
		
	EndIf
Else
	RecLock(oMrkAllAtd:Alias(),.F.)
	(oMrkAllAtd:Alias())->TMP_OK  := ""
	(oMrkAllAtd:Alias())->(MsUnLock())
EndIf     

Return( lRetorno )

//------------------------------------------------------------------------------
/*/{Protheus.doc} At330AMkB1
Marca / Desmarca todos os atendentes no browse.

@sample 	At330AMkB1(oMrkAllAtd)

@param		ExpA1 	Objeto FwMarkBrowse atendentes.

@return		ExpL 	Verdadeiro

@author		Anderson Silva
@since		19/12/2012
@version	P12   
/*/
//------------------------------------------------------------------------------
Static Function At330AMkB1(oMrkAllAtd)

Local lRetorno	:= .T.		   								// Retorno da rotina.                           
Local aAreaTmp	:= (oMrkAllAtd:Alias())->(GetArea())		// Guarda a area do browse.
Local cSim		:= STR0090     								// Indica o sim de acordo com o idioma corrente.
Local lGoTop 	:= .T.										// Posiciona no primeiro registro.

(oMrkAllAtd:Alias())->(DbGoTop())

While (oMrkAllAtd:Alias())->(!Eof())
	If ( !oMrkAllAtd:IsMark() )
		If AllTrim((oMrkAllAtd:Alias())->TMP_DISP) == AllTrim(cSim)
			RecLock(oMrkAllAtd:Alias(),.F.)
			(oMrkAllAtd:Alias())->TMP_OK  := oMrkAllAtd:Mark()
			(oMrkAllAtd:Alias())->(MsUnLock())
		EndIf
	Else
		RecLock(oMrkAllAtd:Alias(),.F.)
		(oMrkAllAtd:Alias())->TMP_OK  := ""
		(oMrkAllAtd:Alias())->(MsUnLock())
	EndIf
	(oMrkAllAtd:Alias())->(DbSkip())
End

RestArea(aAreaTmp)  
oMrkAllAtd:Refresh(lGoTop)

Return( lRetorno )    

//------------------------------------------------------------------------------
/*/{Protheus.doc} At330AMkB2
Marca / Desmarca todos os atendentes alocados no browse.

@sample 	At330AMkB2(oMrkAtdAlo)

@param		ExpO1 	Objeto FwMarkBrowse atendentes alocados.

@return		ExpL 	Verdadeiro

@author		Anderson Silva
@since		19/12/2012
@version	P12   
/*/
//------------------------------------------------------------------------------
Static Function At330AMkB2(oMrkAtdAlo)

Local lRetorno	:= .T.									// Retorno da rotina.  
Local aAreaTmp	:= (oMrkAtdAlo:Alias())->(GetArea()) 	// Guarda area do browse. 
Local lGoTop 	:= .T.									// Posiciona no primeiro registro.


(oMrkAtdAlo:Alias())->(DbGoTop())

While (oMrkAtdAlo:Alias())->(!Eof())
	If ( !oMrkAtdAlo:IsMark() )
		RecLock(oMrkAtdAlo:Alias(),.F.)
		(oMrkAtdAlo:Alias())->TMP_OK  := oMrkAtdAlo:Mark()
		(oMrkAtdAlo:Alias())->(MsUnLock())
	Else
		RecLock(oMrkAtdAlo:Alias(),.F.)
		(oMrkAtdAlo:Alias())->TMP_OK  := ""
		(oMrkAtdAlo:Alias())->(MsUnLock())
	EndIf
	(oMrkAtdAlo:Alias())->(DbSkip())
End

RestArea(aAreaTmp) 
oMrkAtdAlo:Refresh(lGoTop)

Return( lRetorno )

//------------------------------------------------------------------------------
/*/{Protheus.doc} At330GvAlo
Grava a alocacao dos atendentes na tabela ABB.

@sample 	At330GvAlo(aAtdXCalen)

@param		ExpA1 	Array com os atendentes X calendario do RH.
			ExpC2 	Codigo orçamento de serviços

@return		ExpL 	Verdadeiro

@author		Anderson Silva
@since		19/12/2012
@version	P12   
/*/
//------------------------------------------------------------------------------
Function At330GvAlo(aAtdXCalen,cNrOrcSrv)

Local lRetorno 	:= .T.		 			// Retorno da rotina.
Local aAreaABB	:= ABB->(GetArea())  // Area da tabela ABB.
Local nX 		:= 0          			// Incremento utilizado no laco for.
Local nI 		:= 0					// Incremento utilizado no laco for.
Local l119		:= FindFunction("Tx119Rel") .AND. Tx119Rel()//Versão 11.9

Default cNrOrcSrv := ""

Begin Transaction

DbSelectArea("ABB")
DbSetOrder(1)

For nX := 1 To Len(aAtdXCalen)
	
	For nI := 1 To Len(aAtdXCalen[nX][10])
		RecLock("ABB",.T.)
		Replace ABB->ABB_FILIAL	With xFilial("ABB")
		Replace ABB->ABB_CODIGO	With GetSXENum("ABB","ABB_CODIGO")
		Replace ABB->ABB_CODTEC	With aAtdXCalen[nX][1]		
				
		If !l119 .OR. Empty(cNrOrcSrv)
			Replace ABB->ABB_ENTIDA	With "AB7"			
			Replace ABB->ABB_CHAVE	With aAtdXCalen[nX][9]		
			Replace ABB->ABB_NUMOS	With aAtdXCalen[nX][8]
		ElseIf ABB->(FieldPos("ABB_LOCAL")) > 0
			Replace ABB->ABB_LOCAL	With aAtdXCalen[nX][12]
		EndIf
		
		Replace ABB->ABB_DTINI	With aAtdXCalen[nX][10][nI][1]
		Replace ABB->ABB_HRINI	With aAtdXCalen[nX][10][nI][3]
		Replace ABB->ABB_DTFIM	With IIF(aAtdXCalen[nX][10][nI][4] < aAtdXCalen[nX][10][nI][3],1,0)+aAtdXCalen[nX][10][nI][1]
		Replace ABB->ABB_HRFIM	With aAtdXCalen[nX][10][nI][4]
		Replace ABB->ABB_HRTOT	With AtTotHora(aAtdXCalen[nX][10][nI][1],aAtdXCalen[nX][10][nI][3],aAtdXCalen[nX][10][nI][1],aAtdXCalen[nX][10][nI][4])
		Replace ABB->ABB_SACRA 	With "S"
		Replace ABB->ABB_CHEGOU	With "N"
		Replace ABB->ABB_ATENDE	With "2"
		Replace ABB->ABB_MANUT	With "2"
		Replace ABB->ABB_ATIVO	With "1"
		Replace ABB->ABB_IDCFAL	With aAtdXCalen[nX][7]
		MsUnLock()
		ConfirmSX8()	
	Next nI
	
Next nX

End Transaction

RestArea(aAreaABB) 

Return( lRetorno )

//------------------------------------------------------------------------------
/*/{Protheus.doc} At330VdDes
Valida o browse atendentes alocados.

@sample 	At330VdDes(oMrkAtdAlo)  

@param		ExpO1 	Objeto FwMarkBrowse atendentes alocados.

@return		ExpL 	Verdadeiro / Falso

@author		Anderson Silva
@since		19/12/2012
@version	P12   
/*/
//------------------------------------------------------------------------------
Static Function At330VdDes(oMrkAtdAlo)

Local lRetorno := .F.     								// Retorno da validacao.     
Local aAreaTmp := (oMrkAtdAlo:Alias())->(GetArea()) 	// Guarda a area do browse.

(oMrkAtdAlo:Alias())->(DbGoTop())

While (oMrkAtdAlo:Alias())->(!Eof())
	If !Empty((oMrkAtdAlo:Alias())->TMP_OK)
		lRetorno := .T.
		Exit
	EndIf
	(oMrkAtdAlo:Alias())->(DbSkip())
End

If !lRetorno
	MsgStop(STR0124,STR0125)   // "Não há atendentes marcados para desalocar."#"Atenção"
EndIf

RestArea(aAreaTmp) 

Return( lRetorno )

//------------------------------------------------------------------------------
/*/{Protheus.doc} At330Deslo
Desaloca os atendentes selecionados no browse(Atendentes Alocados).

@sample 	At330Deslo(dAlocDe,dAlocAte,oMrkAllAtd,aMrkAllAtd,cItCbxSel,oMrkAtdAlo,aMrkAtdAlo,oTreeOS,aConfAloc,oLbxCfgAlo,oTreeDtFil,lTecXRh)

@param		ExpD1 	Alocacao De.
			ExpD2	Alocacao Ate.	
			ExpO1 	Objeto FwMarkBrowse atendentes.
			ExpA2	Array com atendentes do Gestao de Servicos.
			ExpC3	Item selecionado no objeto ComboBox.
			ExpO4 	Objeto FwMarkBrowse atendentes alocados.
			ExpA5 	Array com os atendentes alocados.
			ExpO6 	Objeto DBTree Ordem de Servico. 
			ExpA7 	Array com a Configuracao da Alocacao.
			ExpO8 	Objeto ListBox Configuracao da Alocacao.
			ExpO9	Objeto DBTree Detalhes do Atendente / Filtro.
			ExpL10	Integracao Gestao de Servicos com RH?  
			ExpC11 	Codigo orçamento de serviços
			
@return		ExpL 	Verdadeiro / Falso

@author		Anderson Silva
@since		19/12/2012
@version	P12   
/*/
//------------------------------------------------------------------------------       
Static Function At330Deslo(dAlocDe,dAlocAte,oMrkAllAtd,aMrkAllAtd,cItCbxSel,oMrkAtdAlo,aMrkAtdAlo,oTreeOS,aConfAloc,oLbxCfgAlo,oTreeDtFil,lTecXRh,cNrOrcSrv)

Local lRetorno 		:= .T.										// Retorno da rotina.
Local aAreaTmp 		:= (oMrkAtdAlo:Alias())->(GetArea())  		// Guarda a area do browse.
Local nPosAtd		:= 0  										// Posicao do atendente no array aAtdXAgend. 
Local aAgenda		:= {}										// Array com a agenda do atendente.
Local aAtdXAgend	:= {}										// Atendente X Agenda.
Local nPosCfgAlo 	:= 0										// Posicao da configuracao da alocacao no array aConfAloc.
Local nPosItOS 		:= 0 										// Posicao do item da O/S selecionado no Tree de OS.
Local nTotAlo 		:= 0										// Total de horas alocadas.
Local cHrsCtrt		:= ""										// Total de horas contratadas no configurador (Caracter).
Local nHrsCtrt		:= 0  										// Total de horas contratadas no configurador (Numerico).										
Local cHrsAloc		:= "" 										// Total de horas alocadas no configurador (Caracter).										
Local nHrsAloc		:= 0 										// Total de horas alocadas no configurador (Numerico).
Local cSldHrs		:= ""										// Saldo de horas no configurador (Caracter).
Local nSldHrs		:= 0										// Saldo de horas no configurador (Numerico).
Local aSaldoCfg 	:= {} 										// Saldo de horas apos desalocar os atendentes.
Local nX 			:= 0 										// Incremento utilizado no laco for.
Local nOpcA			:= 0
Local l119		:= FindFunction("Tx119Rel") .AND. Tx119Rel()//Versão 11.9									// Opcao escolhida pelo usuario (1-Confirmar ou 2-Fechar).

Default cNrOrcSrv := ""
    
If !l119 .OR. Empty(cNrOrcSrv)
	nPosItOS 	:= aScan(oTreeOS:Cargo,{|x| x[1] == AllTrim(oTreeOS:GetCargo()) .AND. x[2] == "ITEM" })
EndIf

(oMrkAtdAlo:Alias())->(DbGoTop())

While (oMrkAtdAlo:Alias())->(!Eof())
	If !Empty((oMrkAtdAlo:Alias())->TMP_OK )
		
		nPosAtd := aScan(aAtdXAgend,{|x| x[1] == (oMrkAtdAlo:Alias())->TMP_CODTEC })
		
		If nPosAtd == 0			
				
			aAgenda := At330GtABB((	oMrkAtdAlo:Alias())->TMP_CODTEC,;
										Iif(!l119 .OR. Empty(cNrOrcSrv), oTreeOS:Cargo[nPosItOS][5] , Nil),;
										Iif(!l119 .OR. Empty(cNrOrcSrv), Nil, aConfAloc[oLbxCfgAlo:nAt][nPosIdCfg]))
										
			If ( Len(aAgenda) > 0 )
				aAdd(aAtdXAgend,{	(oMrkAtdAlo:Alias())->TMP_CODTEC 	,;
									(oMrkAtdAlo:Alias())->TMP_NOMTEC	,;
									(oMrkAtdAlo:Alias())->TMP_CDFUNC	,;
									(oMrkAtdAlo:Alias())->TMP_TURNO	  	,;
									(oMrkAtdAlo:Alias())->TMP_FUNCAO 	,;
									(oMrkAtdAlo:Alias())->TMP_CARGO		,;
									aAgenda[1]                          ,;
									aAgenda[2]                          ,;
									aAgenda[3]	 							})
									nTotAlo += aAgenda[2]
			EndIf
		EndIf
	EndIf
	
	(oMrkAtdAlo:Alias())->(DbSkip())
End

If Len(aAtdXAgend) > 0
	
	nOpcA := At330MntDS(aAtdXAgend,nTotAlo,lTecXRh,@aSaldoCfg)
	
	If 	nOpcA == 1
		For nX := 1 To Len(aSaldoCfg)
			nPosCfgAlo	:= aScan(aConfAloc,{|x| AllTrim(x[nPosIdCfg]) == AllTrim(aSaldoCfg[nX][1]) })
			If nPosCfgAlo > 0
				cHrsCtrt := StrTran(aConfAloc[nPosCfgAlo][nPosHrsCtr],".","")
				nHrsCtrt  := Val(StrTran(cHrsCtrt,",","."))
				
				cHrsAloc := StrTran(aConfAloc[nPosCfgAlo][nPosHrsAlo],".","")
				nHrsAloc  := Val(StrTran(cHrsAloc,",","."))
				
				cSldHrs := StrTran(aConfAloc[nPosCfgAlo][nPosSaldo],".","")
				nSldHrs	:= Val(StrTran(cSldHrs,",","."))
								
				aConfAloc[nPosCfgAlo][nPosSaldo]  := Transform(( nSldHrs + aSaldoCfg[nX][2] ),PesqPict("ABQ","ABQ_SALDO"))
				aConfAloc[nPosCfgAlo][nPosHrsAlo] := Transform(( nHrsCtrt - ( nSldHrs + aSaldoCfg[nX][2] ) ),PesqPict("ABQ","ABQ_TOTAL"))
				oLbxCfgAlo:Refresh()
			EndIf
		Next nX
		
		
		MsgRun(STR0091,STR0092,{||( At330ClrDt(oTreeDtFil),ApagarTemp(oMrkAllAtd:Alias()),aMrkAllAtd := ListarApoio(dAlocDe,dAlocAte,;
		IIF(lTecXRh,{aConfAloc[oLbxCfgAlo:nAt][nPosCargo]},Nil),{aConfAloc[oLbxCfgAlo:nAt][nPosFuncao]},At330GTree(oTreeDtFil,"FILHAB"),;
		/*cDisponib*/,/*cContIni*/,/*cContFim*/,AAH->AAH_CCUSTO,cItCbxSel,/*nLegenda*/,/*cItemOS*/,{aConfAloc[oLbxCfgAlo:nAt][nPosTurno]},;
		At330GTree(oTreeDtFil,"FILREG"),/*lEstrut*/,/*aPeriodos*/,/*cIdCfg*/,/*cLocal*/, At330GTree(oTreeDtFil,"FILSEQ")),;		
		At330AtBrw(oMrkAllAtd,aMrkAllAtd[1]))}) // "Atualizado o browse atendentes"#"Aguarde"
		
		If !l119 .OR. Empty(cNrOrcSrv)
			MsgRun(STR0126,STR0121,{|| ApagarTemp(oMrkAtdAlo:Alias()), aMrkAtdAlo := ListarApoio(/*dAlocDe*/,/*dAlocAte*/,;		
			/*cCargo*/,/*cFuncao*/,/*aHabil*/,"A",/*cContIni*/,/*cContFim*/,/*cCCusto*/,"2",2,oTreeOS:Cargo[nPosItOS][5],;
			/*cTurno*/,/*Regiao*/),At330AtBrw(oMrkAtdAlo,aMrkAtdAlo[1])}) // "Atualizado o browse atendentes alocados..."#"Aguarde"
		Else
			MsgRun(STR0126,STR0121,{|| ApagarTemp(oMrkAtdAlo:Alias()), aMrkAtdAlo := ListarApoio(/*dAlocDe*/,/*dAlocAte*/,;		
			/*cCargo*/,/*cFuncao*/,/*aHabil*/,"A",/*cContIni*/,/*cContFim*/,/*cCCusto*/,"2",2,/*cItemOs*/,;
			/*aTurnos*/,/*aRegiao*/,/*lEstrut*/,/*aPeriodos*/,aConfAloc[oLbxCfgAlo:nAt][nPosIdCfg],aConfAloc[oLbxCfgAlo:nAt][nPosLocal]),At330AtBrw(oMrkAtdAlo,aMrkAtdAlo[1])}) // "Atualizado o browse atendentes alocados..."#"Aguarde"
		Endif			
		
		
	EndIf
Else
	lRetorno := .F.
	MsgStop(STR0127+chr(10)+STR0183,STR0125)   // "Não será possível desalocar."+"Verifique os agendamentos dos atendentes marcado no browse."#""Atenção" 
EndIf

RestArea(aAreaTmp)

Return( lRetorno )

//------------------------------------------------------------------------------
/*/{Protheus.doc} At330GtABB
Busca a agenda do atendente na ABB.

@sample 	At330GtABB(cCodAtend,cItemOS,cNrOrcSrv)

@param		ExpC1 	Atendente
			ExpC2 	Item da O/S.
			ExpC3	Codigo do relacionamento da ABQ

@return		ExpA 	Agenda do Atendente / Totais

@author		Anderson Silva
@since		19/12/2012
@version	P12   
/*/
//------------------------------------------------------------------------------
Function At330GtABB(cCodAtend,cItemOS,cIdCFal)

Local aAreaABB 	 := ABB->(GetArea())   // Guarda area atual da tabela ABB.
Local aAgenda 	 := {}  				// Array com  a agenda do atendente.
Local nHrsTrb := 0					    // Horas trabalhadas.
Local nTotalHrs	 := 0					// Total de horas alocada.					 
Local nTotAgend	 := 0					// Total de agendamentos.					
Local aRet 		 := {}					// Array com agenda,total de horas e total de agendamentos.
Local cAliasABB	 := GetNextAlias()	
Local cWhere		 := ""
Local l119		:= FindFunction("Tx119Rel") .AND. Tx119Rel()//Versão 11.9

Default cIdCFal := ""

If !l119 .OR. Empty(cIdCFal)
	cWhere := "%ABB.ABB_ENTIDA = 'AB7' AND LTrim(RTrim(ABB.ABB_CHAVE)) = '" + cItemOS + "'%"
Else
	cWhere := "%ABB.ABB_IDCFAL ='" + cIdCFal + "'%"
EndIf

BeginSql Alias cAliasABB
      
   SELECT ABB.ABB_DTINI, ABB.ABB_HRINI, ABB.ABB_DTFIM, ABB.ABB_HRFIM
   FROM %table:ABB% ABB 
   WHERE	ABB.ABB_FILIAL	= %xFilial:ABB% 		AND
   			ABB.ABB_CODTEC	= %Exp:cCodAtend% 	AND	
   			ABB.ABB_ATENDE 	= "2" 					AND 
   			ABB.ABB_ATIVO 	= "1" 					AND
   			ABB.%NotDel% 								AND  
   			%Exp:cWhere%
   			   			          
EndSql

While (cAliasABB)->(!Eof())
	
	nHrsTrb := SubtHoras(sTod(	(cAliasABB)->ABB_DTINI),;
						   		 	(cAliasABB)->ABB_HRINI,;
						   	sTod(	(cAliasABB)->ABB_DTFIM),;
						   			(cAliasABB)->ABB_HRFIM)						   	
						   	
	aAdd(aAgenda,{.F.,	sTod(	(cAliasABB)->ABB_DTINI),;
					 				(cAliasABB)->ABB_HRINI,;
					 		sTod(	(cAliasABB)->ABB_DTFIM),;
					 				(cAliasABB)->ABB_HRFIM,;
					 		IntToHora(nHrsTrb)})
					 		
	nTotalHrs += nHrsTrb
	nTotAgend += 1	
	
	(cAliasABB)->(dbSkip())
		
End

(cAliasABB)->(dbCloseArea())

If Len(aAgenda) > 0
	aRet := {aAgenda,nTotalHrs,nTotAgend}
EndIf

RestArea(aAreaABB)

Return( aRet )

//------------------------------------------------------------------------------
/*/{Protheus.doc} At330MntDS
Monta a interface para desalocar os atendentes.

@sample 	At330MntDS(aAtdXAgend,nTotAloc,lTecXRh,aSaldoCfg)

@param		ExpA1 	Atendente X Agenda
			ExpN2	Total de horas alocadas.
			ExpL3	Integracao Gestao de Servicos com RH?  
			ExpA4	Array com saldo de horas por configuracao de alocacao.

@return		ExpN 	Opcao escolhida pelo usuario (Confirmar ou Fechar).

@author		Anderson Silva
@since		19/12/2012
@version	P12   
/*/
//------------------------------------------------------------------------------
Function At330MntDS(aAtdXAgend,nTotAloc,lTecXRh,aSaldoCfg)

Local oDlg 			:= Nil     											// Janela principal.
Local aSize     	:= MsAdvSize()										// Dimensao da janela criada pelo Protheus.
Local aObjects  	:= {{100,100,.T.,.T.}} 							// Deficao do objeto.
Local aInfo     	:= {aSize[1],aSize[2],aSize[3],aSize[4],3,3}		// Area de trabalho dos objetos.
Local aPosObj   	:= MsObjSize( aInfo, aObjects )	   					// Dimensoes da janela principal.
Local oFWLayer		:= Nil												// Objeto FwLayer.
Local oDlgAtend		:= Nil												// Janela atendente.
Local oDlgAgend		:= Nil 												// Janela agenda do atendente.
Local oBrwAtend		:= Nil 												// Browse do atendente. 
Local oBrwAgend		:= Nil 												// Browse agenda do atendente.
Local oColAtend 	:= Nil												// Coluna do browse atendente.
Local oColAgend		:= Nil 												// Coluna do browse agenda atendente. 
Local oDlgInfAge	:= Nil												// Janela informacoes da agenda.
Local oDlgTotais	:= Nil 												// Janela totais.
Local oMGHrsAlo  	:= Nil  											// Objeto MsGet horas alocadas.
Local nHrsAlo 	 	:= aAtdXAgend[1][8]   								// Horas alocadas.
Local oMGHrsDes  	:= Nil  											// Objeto MsGet horas a desalocar.
Local nHrsDes    	:= 0												// Horas a desalocar.
Local oMGTotAgen 	:= Nil												// Objeto MsGet total de agendamentos.
Local nTotAgend  	:= aAtdXAgend[1][9]  								// Total de agendamentos.
Local oMGTotAlo  	:= Nil  											// Objeto MsGet total de horas alocadas
Local nTotAlo	 	:= nTotAloc                                        	// Total de horas alocadas.
Local oMGTotDes  	:= Nil 												// Objeto MsGet total de horas a desalocar.
Local nTotDes    	:= 0												// Total de horas a desalocar.
Local nOpcA			:= 0												// Opcao escolhida pelo usuario (1-Confirmar ou 2-Fechar).
Local aButtons      := {}                                              	// Botoes da EnchoiceBar.
Local lGoTop 		:= .T.												// Posiciona no primeiro registro.


DEFINE MSDIALOG oDlg TITLE STR0128 From aSize[7],aSize[2] TO aSize[6],aSize[5] OF oMainWnd PIXEL  // "Agenda dos Atendentes"

	oFWLayer := FWLayer():New()
	oFWLayer:Init(oDlg,.F.)
	         
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Janela configuracao para alocacao. ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oFWLayer:AddLine("LINEATD",40,.F.)
	oFWLayer:AddCollumn("ATEND",100,.F.,"LINEATD")
	oFWLayer:AddWindow("ATEND","oDlgAtend",STR0129,100,.F.,.F.,,"LINEATD",{||})   // "Atendentes"

	oDlgAtend := oFWLayer:GetWinPanel("ATEND","oDlgAtend","LINEATD")


	DEFINE FWBROWSE oBrwAtend DATA ARRAY ARRAY aAtdXAgend LINE BEGIN 1 OF oDlgAtend

		ADD COLUMN oColAtend DATA &("{ || aAtdXAgend[oBrwAtend:At()][1] }") TITLE STR0098 SIZE TamSX3("AA1_CODTEC")[1] OF oBrwAtend          														// "Atendente"
		ADD COLUMN oColAtend DATA &("{ || aAtdXAgend[oBrwAtend:At()][2] }") TITLE STR0099 SIZE TamSX3("AA1_NOMTEC")[1] OF oBrwAtend   	 															// "Nome do Atend."
		ADD COLUMN oColAtend DATA &("{ || aAtdXAgend[oBrwAtend:At()][3] }") TITLE STR0100 SIZE TamSX3("AA1_CDFUNC")[1]  OF oBrwAtend     															// "Cód.Func."
		ADD COLUMN oColAtend DATA &("{ || aAtdXAgend[oBrwAtend:At()][4] }") TITLE STR0101 SIZE TamSX3("AA1_TURNO")[1]  OF oBrwAtend          														// "Turno"
		ADD COLUMN oColAtend DATA &("{ || Alltrim(FDESC('SR6',aAtdXAgend[oBrwAtend:At()][4],'R6_DESC'))}") TITLE STR0102 SIZE TamSX3("R6_DESC")[1]  OF oBrwAtend 									// "Descrição"
		ADD COLUMN oColAtend DATA &("{ || aAtdXAgend[oBrwAtend:At()][5] }") TITLE STR0103 SIZE TamSX3("AA1_FUNCAO")[1] OF oBrwAtend           														// "Função" 
		ADD COLUMN oColAtend DATA &("{ || Alltrim(FDESC('SRJ',aAtdXAgend[oBrwAtend:At()][5],'RJ_DESC',,ABQ->ABQ_FILIAL)) }") TITLE STR0102 SIZE TamSX3("RJ_DESC")[1]  OF oBrwAtend      			// "Descrição"
		
		If lTecXRh
			ADD COLUMN oColAtend DATA &("{ || aAtdXAgend[oBrwAtend:At()][6] }") TITLE STR0104 SIZE TamSX3("RA_CARGO")[1]  OF oBrwAtend      													 	// "Cargo"
			ADD COLUMN oColAtend DATA &("{ || Alltrim(FDESC('SQ3',aAtdXAgend[oBrwAtend:At()][6],'Q3_DESCSUM',,ABQ->ABQ_FILIAL)) }") TITLE STR0105 SIZE TamSX3("Q3_DESCSUM")[1]  OF oBrwAtend   		// "Descrição"
		EndIf

	ACTIVATE FWBROWSE oBrwAtend

	oFWLayer:AddLine("LINEAGEN",40,.F.)
	oFWLayer:AddCollumn("PAGENDA",100,.F.,"LINEAGEN")
	oFWLayer:AddWindow("PAGENDA","oDlgAgend",STR0130,100,.F.,.F.,,"LINEAGEN",{||}) // "Agendamentos do Atendente"
	
	oDlgAgend := oFWLayer:GetWinPanel("PAGENDA","oDlgAgend","LINEAGEN")
	

	DEFINE FWBROWSE oBrwAgend DATA ARRAY ARRAY aAtdXAgend[1][7] LINE BEGIN 1 OF oDlgAgend

		ADD MARKCOLUMN oColPAgend DATA &('{ || IIf(aAtdXAgend[oBrwAtend:At()][7][oBrwAgend:At()][1],"BR_BRANCO","BR_PRETO") }') ;
		DOUBLECLICK { |oBrwAgend| aAtdXAgend[oBrwAtend:At()][7][oBrwAgend:At()][1] := !aAtdXAgend[oBrwAtend:At()][7][oBrwAgend:At()][1],;
		At330AtInf(oBrwAtend,oBrwAgend,aAtdXAgend,oMGHrsDes,@nHrsDes,oMGTotDes,@nTotDes,.F.) } HEADERCLICK { |oBrwAgend| ,;
		AEval(aAtdXAgend[oBrwAtend:At()][7],{|x| x[1] := !x[1]}),;
		At330AtInf(oBrwAtend,oBrwAgend,aAtdXAgend,oMGHrsDes,@nHrsDes,oMGTotDes,@nTotDes,.T.),oBrwAgend:Refresh(lGoTop) } OF oBrwAgend
		
		ADD COLUMN oColPAgend DATA &("{ || aAtdXAgend[oBrwAtend:At()][7][oBrwAgend:At()][2] }") TITLE STR0131 SIZE 5 ALIGN 1 OF oBrwAgend
		ADD COLUMN oColPAgend DATA &("{ || aAtdXAgend[oBrwAtend:At()][7][oBrwAgend:At()][3] }") TITLE STR0132 SIZE 5 ALIGN 1 OF oBrwAgend
		ADD COLUMN oColPAgend DATA &("{ || aAtdXAgend[oBrwAtend:At()][7][oBrwAgend:At()][4] }") TITLE STR0133 SIZE 5 ALIGN 1 OF oBrwAgend
		ADD COLUMN oColPAgend DATA &("{ || aAtdXAgend[oBrwAtend:At()][7][oBrwAgend:At()][5] }") TITLE STR0134 SIZE 5 ALIGN 1 OF oBrwAgend
		ADD COLUMN oColPAgend DATA &("{ || aAtdXAgend[oBrwAtend:At()][7][oBrwAgend:At()][6] }") TITLE STR0135 SIZE 5 ALIGN 1 OF oBrwAgend
		
	ACTIVATE FWBROWSE oBrwAgend

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Janela configuracao para alocacao. ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oFWLayer:AddLine("LINEINFTOT",20,.F.)
	oFWLayer:AddCollumn("INFOAGEN",60,.F.,"LINEINFTOT")
	oFWLayer:AddCollumn("TOTAIS",40,.F.,"LINEINFTOT")
	oFWLayer:AddWindow("INFOAGEN","oDlgInfAge",STR0136,100,.F.,.F.,,"LINEINFTOT",{|| })  	// "Informações do Agendamento"
	oFWLayer:AddWindow("TOTAIS","oDlgTotais",STR0137,100,.F.,.F.,,"LINEINFTOT",{|| })    	// "Totais"

	oDlgInfAge  := oFWLayer:GetWinPanel("INFOAGEN","oDlgInfAge","LINEINFTOT")
	oDlgTotais := oFWLayer:GetWinPanel("TOTAIS","oDlgTotais","LINEINFTOT")


	@002,001 SAY STR0138 SIZE 50,10 OF oDlgInfAge PIXEL        																// "Horas Alocadas:" 
	@001,047 MSGET oMGHrsAlo VAR nHrsAlo PICTURE PesqPict("ABQ","ABQ_SALDO")  WHEN .F.  SIZE 60,5 OF oDlgInfAge PIXEL
	
	@002,115 SAY STR0139 SIZE 50,10 OF oDlgInfAge PIXEL              										   				// "Horas à Desalocar:"
	@001,167 MSGET oMGHrsDes VAR nHrsDes PICTURE PesqPict("ABQ","ABQ_SALDO")  WHEN .F.  SIZE 60,5 OF oDlgInfAge PIXEL
	
	@002,235 SAY STR0140 SIZE 50,10 OF oDlgInfAge PIXEL               														// "Agendamentos:"
	@001,278 MSGET oMGTotAgen VAR nTotAgend PICTURE "@!"  WHEN .F.  SIZE 60,5 OF oDlgInfAge PIXEL
	
	@002,001 SAY STR0141 SIZE 50,10 OF oDlgTotais PIXEL      																// "Horas Alocadas:"
	@001,044 MSGET oMGTotAlo VAR nTotAlo PICTURE PesqPict("ABQ","ABQ_SALDO")  WHEN .F.  SIZE 60,5 OF oDlgTotais PIXEL
	
	@002,108 SAY STR0142  SIZE 50,10 OF oDlgTotais PIXEL         											  				// "Horas à Desalocar:"
	@001,162 MSGET oMGTotDes VAR nTotDes PICTURE PesqPict("ABQ","ABQ_SALDO")  WHEN .F.  SIZE 60,5 OF oDlgTotais PIXEL

	oBrwAtend:SetChange({||	oBrwAgend:SetArray(aAtdXAgend[oBrwAtend:At()][7]), oBrwAgend:Refresh(lGoTop),;
	At330AtInf(oBrwAtend,oBrwAgend,aAtdXAgend,oMGHrsDes,@nHrsDes,oMGTotDes,@nTotDes,.T.),;
	(nTotAgend := aAtdXAgend[oBrwAtend:At()][9],oMGTotAgen:CtrlRefresh()),;
	(nHrsAlo := aAtdXAgend[oBrwAtend:At()][8],oMGHrsAlo:CtrlRefresh())})
	
	aAdd(aButtons, {"", {|| IIF(At330IDesP(oBrwAtend,oBrwAgend,aAtdXAgend),;
	At330AtInf(oBrwAtend,oBrwAgend,aAtdXAgend,oMGHrsDes,@nHrsDes,oMGTotDes,@nTotDes,.T.),Nil) },;
	STR0143,STR0143}) //"Deslocar por Período"     
	
	aAdd(aButtons, {"", {|| At330LDspe() },STR0155,STR0155})	// "Legenda"     

	EnchoiceBar(oDlg, {|| IIF(At330VdIDs(aAtdXAgend),(MsgRun(STR0144,STR0145,{|| nOpcA := 1,aSaldoCfg := At330GvDes(aAtdXAgend) }),oDlg:End()),Nil)},{|| nOpcA := 2,oDlg:End() },,aButtons)  // "Desalocando os atendentes..."#"Aguarde" 
	                     
ACTIVATE DIALOG oDlg CENTERED

Return( nOpcA )

//------------------------------------------------------------------------------
/*/{Protheus.doc} At330MntDS
Atualiza as informacoes os da interface agenda dos atendentes.

@sample 	At330AtInf( oBrwAtend,oBrwAgend,aAtdXAgend,oMGHrsDes,nHrsDes,;
						oMGTotDes,nTotDes,lAllLine )  

@param		ExpO1 	Browse do atendente.
			ExpO2 	Browse agendamentos do atendente.
			ExpA3	Array Atendente X Agendamentos.
			ExpO4	MsGet horas a desalocar.
			ExpC5	Horas a desalocar. 
			ExpO6	MsGet total de horas a desalocar.
			ExpC7	Horas total a desalocar.
			ExpL8	Avalia todas as linhas do Browse?

@return		ExpL 	Verdadeiro

@author		Anderson Silva
@since		20/12/2012
@version	P12   
/*/
//------------------------------------------------------------------------------
Static Function At330AtInf( oBrwAtend,oBrwAgend,aAtdXAgend,oMGHrsDes,nHrsDes,oMGTotDes,nTotDes,lAllLine )    

Local lRetorno	:= .T. 			// Retorno da rotina.
Local nX 		:= 0 			// Incremento utilizado no for.
Local nI		:= 0			// Incremento utilizado no for

Default lAllLine := .F. 		// Avalia todas as linhas do Browse?

If lAllLine
	(nHrsDes := 0,oMGHrsDes:CtrlRefresh())
	(nTotDes := 0,oMGTotDes:CtrlRefresh())
	
	For nI := 1 To Len(aAtdXAgend[oBrwAtend:At()][7])
		If aAtdXAgend[oBrwAtend:At()][7][nI][1]
			nHrsDes += HoraToInt(aAtdXAgend[oBrwAtend:At()][7][nI][6])
		EndIf
	Next nI
	
	For nX := 1 To Len(aAtdXAgend)
		For nI := 1 To Len(aAtdXAgend[nX][7])
			If aAtdXAgend[nX][7][nI][1]
				nTotDes += HoraToInt(aAtdXAgend[nX][7][nI][6])
			EndIf
		Next nI
	Next nX
Else
	If aAtdXAgend[oBrwAtend:At()][7][oBrwAgend:At()][1]
		nHrsDes += HoraToInt(aAtdXAgend[oBrwAtend:At()][7][oBrwAgend:At()][6])
		nTotDes += HoraToInt(aAtdXAgend[oBrwAtend:At()][7][oBrwAgend:At()][6])
	Else
		nHrsDes -= HoraToInt(aAtdXAgend[oBrwAtend:At()][7][oBrwAgend:At()][6])
		nTotDes -= HoraToInt(aAtdXAgend[oBrwAtend:At()][7][oBrwAgend:At()][6])
	EndIf
EndIf

oMGHrsDes:CtrlRefresh()
oMGTotDes:CtrlRefresh()

Return( lRetorno )

//------------------------------------------------------------------------------
/*/{Protheus.doc} At330GvDes
Desaloca os atendentes na tabela ABB.

@sample 	At330GvDes(aAtdXAgend)

@param		ExpA1 	Array Atendente X Agendamentos.

@return		ExpA 	Saldo de horas por configuracao de alocacao

@author		Anderson Silva
@since		20/12/2012
@version	P12   
/*/
//------------------------------------------------------------------------------
Function At330GvDes(aAtdXAgend)

Local aAreaABB	:= ABB->(GetArea()) 	// Guarda area atual da tabela ABB. 
Local aAreaABR	:= ABR->(GetArea()) 	// Guarda area atual da tabela ABR. 
Local nX 		:= 0					// Incremento utilizado no laco for.
Local nI		:= 0					// Incremento utilizado no laco for
Local nTotDes   := 0					// Total de horas a desalocar.
Local aSaldoCfg	:= {}					// Array com saldo de horas por configuracao de alocacao.
Local nPos		:= 0					// Posicao da configuracao da alocacao no array aSaldoCfg.
					 
DbSelectArea("ABB")
DbSetOrder(1)

DbSelectArea("ABR") 
DbSetOrder(1)

Begin Transaction

For nX := 1 To Len(aAtdXAgend)
	For nI := 1 To Len(aAtdXAgend[nX][7])
		If aAtdXAgend[nX][7][nI][1]   
			//ABB_FILIAL+ABB_CODTEC+DTOS(ABB_DTINI)+ABB_HRINI+DTOS(ABB_DTFIM)+ABB_HRFIM
			If ABB->( DbSeek(xFilial("ABB")+aAtdXAgend[nX][1]+dTos(aAtdXAgend[nX][7][nI][2])+;
					  aAtdXAgend[nX][7][nI][3]+dTos(aAtdXAgend[nX][7][nI][4])+aAtdXAgend[nX][7][nI][5]) )
				ABB->(RecLock("ABB",.F.))
				ABB->(DbDelete())
				ABB->(MsUnlock())
				If ABR->(DbSeek(xFilial("ABR")+ABB->ABB_CODIGO))
					While ABR->(!Eof()) .AND. ABR->ABR_FILIAL == xFilial("ABR") .AND.  ABR->ABR_AGENDA == ABB->ABB_CODIGO
						ABR->(RecLock("ABR",.F.))
						ABR->(DbDelete())
						ABR->(MsUnlock())
						ABR->(DbSkip())
					End
				EndIf
				nPos := aScan(aSaldoCfg,{|x| x[1] == ABB->ABB_IDCFAL})
				If nPos == 0
					aAdd(aSaldoCfg,{ABB->ABB_IDCFAL,HoraToInt(aAtdXAgend[nX][7][nI][6])})
				Else
					aSaldoCfg[nPos][2] += HoraToInt(aAtdXAgend[nX][7][nI][6])
				EndIf
			EndIf
		EndIf
	Next nI
Next nX

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Devolve o saldo de horas para configuracao da alocacao. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nX := 1 To Len(aSaldoCfg)	
	TxSaldoCfg(aSaldoCfg[nX][1],aSaldoCfg[nX][2],.T.)
Next nX

End Transaction

RestArea(aAreaABB)
RestArea(aAreaABR)

Return( aSaldoCfg )

//------------------------------------------------------------------------------
/*/{Protheus.doc} At330VMCfg
Verifica se ha pelo menos uma configuracao de alocacao marcada.

@sample 	At330VMCfg(aConfAloc)

@param		ExpA1 	Array com a configuracao da alocacao.

@return		ExpL Verdadeiro / Falso

@author		Anderson Silva
@since		20/12/2012
@version	P12   
/*/
//------------------------------------------------------------------------------
Static Function At330VMCfg(aConfAloc)

Local lRetorno	:= .F.		// Retorno da rotina.
Local nX 		:= 0	    // Incremento utilizado no For.

For nX := 1 To Len(aConfAloc)
	If  Valtype(aConfAloc[nX][1]) == "O" .And. aConfAloc[nX][1]:cName == "LBOK"
		lRetorno := .T.
		Exit
	EndIf
Next nX

If !lRetorno
	MsgAlert(STR0146,STR0147)  // "Selecione uma configuração de alocação."#"Atenção"
EndIf

Return( lRetorno )  

//------------------------------------------------------------------------------
/*/{Protheus.doc} At330VdIDs()
Verifica se ha pelo menos um agendamento desalocado.

@sample 	At330VdIDs(aAtdXAgend)

@param		ExpA1 	Array com os agendamentos.

@return		ExpL Verdadeiro / Falso

@author		Anderson Silva
@since		01/02/2012
@version	P12   
/*/
//------------------------------------------------------------------------------
Static Function At330VdIDs(aAtdXAgend)

Local lRetorno	:= .F.					// Retorno da rotina.
Local nX 		:= 0 					// Incremento utilizado no For.
Local nI		:= 0					// Incremento utilizado no For. 
            
For nX := 1 To Len(aAtdXAgend)
	For nI := 1 To Len(aAtdXAgend[nX][7])
		If aAtdXAgend[nX][7][nI][1] 
			lRetorno := .T.
			Exit  
		EndIf
	Next nI   
	If lRetorno  
		Exit
	EndIf
Next nX

If !lRetorno
	MsgAlert(STR0184+chr(10)+STR0185,STR0147)  // "Não há agendamentos para desalocar."##"Desaloque com um duplo clique do mouse na legenda do agendamento."#"Atenção"
EndIf
            
Return( lRetorno )

//------------------------------------------------------------------------------
/*/{Protheus.doc} At330IDesP
Interface para desalocar o atendente por periodo.

@sample 	At330IDesP(oBrwAtend,oBrwAgend,aAtdXAgend)
 
@param		ExpO1 	Browse do atendente.
			ExpO2 	Browse agendamentos do atendente.
			ExpA3	Array Atendente X Agendamentos.
		
@return		ExpL 	Verdadeiro

@author		Anderson Silva
@since		20/12/2012
@version	P12   
/*/
//------------------------------------------------------------------------------
Static Function At330IDesP(oBrwAtend,oBrwAgend,aAtdXAgend)

Local lRetorno  := .F.												// Retorno da validacao.
Local oDlg 		:= Nil     											// Janela principal.
Local aSize     := MsAdvSize()										// Dimensao da janela criada pelo Protheus.
Local aObjects  := {{100,100,.T.,.T.}} 							// Deficao do objeto.
Local aInfo     := {aSize[1],aSize[2],aSize[3],aSize[4],3,3}		// Area de trabalho dos objetos.
Local aPosObj   := MsObjSize( aInfo, aObjects )	   					// Dimensoes da janela principal.
Local cTitulo	:= STR0148						   					// Titulo da janela principal.
Local oGDtIni	:= Nil   											// Objeto MsGet data inicial.
Local dDtIni	:= cTod("//") 										// Data inicial.
Local oGDtFim	:= Nil    											// Objeto MsGet data final.
Local dDtFim	:= cTod("//")										// Data inicial.
Local oBtnOk	:= Nil												// Botao OK.

DEFINE MSDIALOG oDlg TITLE cTitulo From aSize[7]*0.05,0 to aSize[6]*0.05,aSize[5]*0.30 OF oMainWnd PIXEL

	@ aPosObj[1,1]+2,aPosObj[1,2] SAY STR0149 SIZE 35,10 OF oDlg PIXEL  // "Data Inicial:"
	@ aPosObj[1,1]+1,aPosObj[1,2]+30 MSGET oGDtIni VAR dDtIni SIZE 40,5 OF oDlg VALID NaoVazio(dDtIni) PIXEL
	@ aPosObj[1,1]+2,aPosObj[1,2]+75 SAY STR0150 SIZE 35,10 OF oDlg PIXEL  // "Data Final:"
	@ aPosObj[1,1]+1,aPosObj[1,2]+103 MSGET oGDtFim VAR dDtFim SIZE 40,5 OF oDlg VALID dDtFim >= dDtIni PIXEL

	DEFINE SBUTTON oBtnOk FROM aPosObj[1,1]+1,aPosObj[1,2]+150 TYPE 1 ACTION ( IIF(NaoVazio(dDtIni) .AND. NaoVazio(dDtFim),;
	(At330ADesP(dDtIni,dDtFim,oBrwAtend,oBrwAgend,aAtdXAgend),lRetorno := .T.,oDlg:End()),lRetorno := .F.) )  ENABLE OF oDlg

ACTIVATE DIALOG oDlg CENTERED

Return( lRetorno )

//------------------------------------------------------------------------------
/*/{Protheus.doc} At330ADesP
Desaloca o atendente no browse (Agendamentos do Atendente)

@sample 	At330ADesP(dDtIni,dDtFim,oBrwAtend,oBrwAgend,aAtdXAgend)
 
@param		ExpD1 	Data inicial.
			ExpD2	Data final.
			ExpO3	Browse atendentes.
			ExpO4	Browse agendamentos do atendentes.
			ExpA5	Array Atendentes X Agendamentos.
		
@return		ExpL 	Verdadeiro

@author		Anderson Silva
@since		20/12/2012
@version	P12   
/*/
//------------------------------------------------------------------------------
Static Function At330ADesP(dDtIni,dDtFim,oBrwAtend,oBrwAgend,aAtdXAgend)

Local lRetorno	:= .T.   		// Retorno da rotina
Local nPosDia	:= 0  			// Posicao da data no array.
Local nGoLine	:= 0			// Posiciona no grid a primeira data que foi desalocada.

While ( dDtIni <= dDtFim )
	nPosDia := aScan(aAtdXAgend[oBrwAtend:At()][7],{|x| x[2] == dDtIni })
	If ( nPosDia > 0 )
		aAtdXAgend[oBrwAtend:At()][7][nPosDia][1] := .T. 	
	   	If nGoLine == 0
	   		nGoLine := nPosDia
	   	EndIf	
	EndIf
	dDtIni += 1
End

If nGoLine > 0
	oBrwAgend:GoTo(nGoLine)
EndIf
	
oBrwAgend:Refresh()

Return( lRetorno )         
                        
//------------------------------------------------------------------------------
/*/{Protheus.doc} At330LDspe 
Legenda da interface desalocacao de atendentes.

@sample 	At330LDspe()

@param		Nenhum
                             
@return		Nenhum

@author		Anderson Silva
@since		28/12/2012
@version	P12   
/*/
//------------------------------------------------------------------------------
Function At330LDspe()

Local oLegenda  :=  FWLegend():New() 		// Objeto FwLegend.
                                                  	
oLegenda:Add("","BR_PRETO",STR0153)    		// "Alocado" 
oLegenda:Add("","BR_BRANCO",STR0154)   		// "Desalocado"					

oLegenda:Activate()
oLegenda:View()
oLegenda:DeActivate()

Return Nil

//------------------------------------------------------------------------------
/*/{Protheus.doc} At330VldOrc 

Consistência para a configuração da alocação do atendente
@sample 	At330VldOrc
@param		ExpC1	Codigo do recursos humanos da proposta
@param		ExpC2	Codigo orçamento de serviços
                             
@return	ExpL	Verdadeiro

@author	Serviços
@since		02/10/2013
@version	P12   
/*/
//------------------------------------------------------------------------------
Function At330VldOrc(cCodTFF, cNrOrcSrv)

Local lRet 	  := .F. 
Local cAliasORC := GetNextAlias()

Default cNrOrcSrv := ""

lRet := (Empty(cNrOrcSrv))

If ! lRet   		
	  		   	
	BeginSql Alias cAliasORC    	
		SELECT	COUNT(*) QTD
		FROM 
			%Table:TFF% TFF, %Table:TFL% TFL  
		WHERE 
			TFF.TFF_FILIAL=%xFilial:TFF% 		AND 
			TFL.TFL_FILIAL=%xFilial:TFL% 		AND
			TFF.TFF_COD 	=%Exp:cCodTFF% 		AND 
			TFF.TFF_CODPAI=TFL.TFL_CODIGO 		AND
			TFL.TFL_CODPAI=%Exp:cNrOrcSrv%		AND			
			TFF.%NotDel%							AND
			TFL.%NotDel%									               			
	EndSql
	
	lRet := ((cAliasORC)->QTD > 0)

EndIf

Return(lRet)

