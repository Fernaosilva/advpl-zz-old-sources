#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWBROWSE.CH"       
#INCLUDE "TECA331.CH"

//ListBox da Tela de itens da Ordem de Serviço
#DEFINE LBXODSV	2
#DEFINE LBXITEM	3
#DEFINE LBXPROD	4
#DEFINE LBXNSER	5
#DEFINE LBXOCOR	6
#DEFINE LBXCHAV	7

//------------------------------------------------------------------------------
/*/{Protheus.doc} TECA331
Alocação Automatica dos Atendentes 

@sample 	TECA331(cNumContr, cNumOrcS) 

@author		Bruno O. Rosa
@since		10/05/2013       
@version	P12   
@param		ExpC1,	Numero do Contrato
@param		ExpC2, Código Orçamento de Serviços	
	
@return		ExpL	Verdadeiro
/*/         
//------------------------------------------------------------------------------
Function TECA331(cNumContr,cNumOrcS)
                          
Local oWizard		:= Nil											//objeto que será utilizado como objeto visual tipo wizard
Local oPanel 		:= Nil											//objeto que será usado como painel 
Local oLbxItAloc 	:= Nil											//ListBox Itens de alocação
local oLbxAtend	:= Nil											//Utilizado para ListBox Atendente
Local oLbxItOS	:= Nil											//ListBox para Itens da O.S.
Local oOk			:= Nil											//Check no list de Itens de alocação
Local oNo			:= Nil											//Check no list de Itens de alocação 
Local oAlocDe  	:= Nil		    								// Objeto MSGet alocacao de:
Local oAlocAte 	:= Nil											// Objeto MSGet alocacao ate:    
Local oBrowAtend	:= Nil		   									// Objeto FwFormBrowse atendentes Gestao de Servicos. 
Local oAllAtd		:= Nil  
Local oPnlAA1		:= Nil   
Local dAlocDe		:= dDataBase                       		// Alocacao de:
Local dAlocAte	:= dDataBase                              // Alocacao ate:
Local lTecRh		:= SuperGetMv("MV_TECXRH",,.F.)	 			// Integracao Gestao de Servicos com RH?. 
Local lOK			:= .F.     
Local lFim			:= .F.
Local lCntrManut	:= .T.
Local lContinua	:= .T.

Local aSize			:= FWGetDialogSize( oMainWnd )
Local aItemAloc		:= {}											//Array onde serão carregados os contratos disponíveis para implantação.
Local aAtendente	:= {}											//Array onde serão carregados os atendentes do mesmo centro de custo do contrato.
Local aHeaderAbq	:= {}          
Local aBrowAtend	:= {}
Local aCalendAtd	:= {}
Local aCalendInf	:= {} 
Local aItemOS		:= {}
Local aHeaderAb7	:= {}
Local lRet	   		:= .T.
Local cAliasADY 	:= ""                                                                                

Local  bFinish		:= {||	cTipo:=At330TipAlo(.T.),;
							lOk := At331WzdF(dAlocDe,dAlocAte,oBrowAtend,aItemAloc,aItemOs,@lFim,lCntrManut,cNumOrcS,cTipo) } //Finalizar do Wizard.
Local nQtdRec		:= 0

Default cNumContr	:= ""
Default cNumOrcS	:= ""

Static nPLocal	:= 0											// Posicao da coluna Local no ListBox.
Static nPCargo   	:= 0											// Posicao da coluna Cargo no ListBox.
Static	nPFuncao  	:= 0											// Posicao da coluna Funcao no ListBox.
Static nPPerIni	:= 0											// Posicao da coluna de Periodo inicial no ListBox
Static	nPPerFim	:= 0											// Posicao da coluna de Periodo final no ListBox
Static	nPTurno	:= 0											// Posicao da coluna Turno no ListBox.          
Static	nPRecurso	:= 0											// Posicao da coluna Recursos no ListBox
Static	nPCCusto	:= 0                                      // Posicao da coluna Centro de custo no ListBox
Static	nPSeqTurno	:= 0									   		// Posicao da coluna Sequência de Turno no Listbox
Static	nPIdCfg	:= 0									   		// Posicao da coluna Id da Configuracao da Alocacao no ListBox.

If lTecRh
	nPCargo	:= 5
	nPFuncao	:= 7
	nPPerIni	:= 9
	nPPerFim	:= 10
	nPTurno	:= 11
	nPRecurso	:= 16
	nPCCusto	:= 17
	nPSeqTurno	:= 18
	nPIdCfg	:= 19
Else
	nPFuncao	:= 5
	nPPerIni	:= 7
	nPPerFim	:= 8
	nPTurno	:= 9
	nPRecurso	:= 14
	nPCCusto	:= 15
	nPSeqTurno	:= 16
	nPIdCfg	:= 17
EndIf
      
If !Empty(cNumOrcS) 
	nPLocal 	:= 2
	If lTecRh
		nPCargo 	+= 2
	EndIf
	nPFuncao 	+= 2
	nPPerIni 	+= 2
	nPPerFim 	+= 2
	nPTurno 	+= 2
	nPRecurso 	+= 2
	nPCCusto 	+= 2
	nPSeqTurno 	+= 2
	nPIdCfg 	+= 2
EndIf      
                    
oOk	:= LoadBitMap(GetResources(), "LBOK")
oNo	:= LoadBitMap(GetResources(), "LBNO") 

If !Empty(cNumContr)
	
	If !Empty(cNumOrcS)
		cAliasADY := GetNextAlias()

		BeginSQL Alias cAliasADY       
			SELECT  ADY_TPCONT 
				FROM %Table:ADY% ADY		
			INNER JOIN %Table:TFJ% TFJ ON
				TFJ.TFJ_FILIAL = ADY.ADY_FILIAL AND
				TFJ.TFJ_PROPOS = ADY.ADY_PROPOS AND
				TFJ.TFJ_PREVIS = ADY.ADY_PREVIS AND
				TFJ.TFJ_CODIGO = %Exp:cNumOrcS% AND
				TFJ.%notDel%
			WHERE 
				ADY.ADY_FILIAL = %xFilial:ADY% AND
				ADY.%notDel%	
		EndSql 

		If (cAliasADY)->(!EOF()) .AND. (cAliasADY)->(ADY_TPCONT) == '4' 
			lCntrManut:= .F.
		EndIf
		(cAliasADY)->(DbCloseArea())	
	
	EndIf
	
	If lCntrManut
	
		DbSelectArea("AAH")
		DbSetOrder(1)
		
		If !DbSeek(xFilial("AAH")+cNumContr)
			lRet := .F.
			MsgStop(STR0001,STR0002) // "Contrato não localizado para alocação.","Atenção" 	
		EndIf
		
	EndIf		
		
EndIf

If lRet	

	At331GtABQ(aHeaderAbq,aItemAloc,lTecRh,lCntrManut,cNumContr)		//Popula Array do listBox para iniciar a tela dos contratos.
	If lCntrManut
		At331GtAB7(aHeaderAb7,aItemOS)					//Popula Array do listBox para iniciar a tela de Ordens de Serviços.
		If Len(aItemOS) = 0
			lContinua := .F.
		EndIf 
	EndIf	
	
	If Len(aItemAloc) > 0 .AND. lContinua									
		//Criação de paineis do assistente de alocação automatica
		oWizard := ApWizard():New (STR0003, STR0004, STR0003,STR0004,{ || .T.}, { || .T.}, .T.,/*sem uso*/ ,/*sem uso*/,.T.,{aSize[1],aSize[2],aSize[3]*0.95,aSize[4]}) //"Assistente"#"Assistente de Alocação Automatica"#"Assistente"#"Assistente de Alocação Automatica"
		oWizard:newPanel(STR0005, STR0006, {||.T.}, {|| At331VldIt(aItemAloc,@nQtdRec)}, {||.T.}, .F., {||.T.} ) //"Itens de Alocação","Selecione os Itens"
		If lCntrManut
			oWizard:newPanel(STR0007,STR0008,{|| .T. }, {|| IIF(At331VlOS(aItemOS),At331MkRec(oBrowAtend,nQtdRec),.F.)},{||.T.},.F.,{||.T.}) //"Itens da O.S.","Selecione o item da O.S. para alocar o atendente"
		EndIf
		oWizard:newPanel(STR0009, STR0010, {|| At331LmpMk(oBrowAtend)}, {||.T. }, bFinish, .F.,{||.T.}) //"Atendentes", "Selecione os atendentes para alocar"
	
		//Painel para seleção de Contrato que não foi implantado
		oPanel	:= oWizard:getPanel(2)
			@ 005,005 LISTBOX oLbxItAloc FIELDS;
			HEADER {};
			SIZE (oPanel:nWidth/2.04),(oPanel:nHeight/2)*0.92 OF oPanel PIXEL;
			ON dblClick( aEval(aItemAloc,{|x|x[1] := .F.}),( aItemAloc[oLbxItAloc:nAt][1] := .T.,oLbxItAloc:Refresh(),; 
			;
			MsgRun(STR0011,STR0012,; //"Localizando os atendentes...","Aguarde"
			{|| ApagarTemp(oBrowAtend:Alias()),(dAlocDe:=aItemAloc[oLbxItAloc:nAt][nPPerIni],oAlocDe:CtrlRefresh()),;
			(dAlocAte:=aItemAloc[oLbxItAloc:nAt][nPPerFim],oAlocAte:CtrlRefresh()),;
			aBrowAtend := ListarApoio(dAlocDe,dAlocAte,IIF(lTecRh .And. !Empty(aItemAloc[oLbxItAloc:nAt][nPCargo]),{aItemAloc[oLbxItAloc:nAt][nPCargo]},Nil),; //"Buscar"
			/*Funções*/{aItemAloc[oLbxItAloc:nAt][nPFuncao]},/*Habilidade*/,/*Disponib*/,/*cContIni*/,/*CContFim*/,;
			/*C.Custo*/aItemAloc[oLbxItAloc:nAt][nPCCusto],/*cLista*/,/*nLegenda*/,IIF(lCntrManut,aItemOs[oLbxItOS:nAt][LBXCHAV],Nil),;
			/*Turno*/{aItemAloc[oLbxItAloc:nAt][nPTurno]},/*Regiao*/,/*Estrutura*/,/*Periodos*/,/* cIdCfAbq*/,/*cLocOrc*/,;
			IIF(lTecRh .And. !Empty(aItemAloc[oLbxItAloc:nAt][nPSeqTurno]),{aItemAloc[oLbxItAloc:nAt][nPSeqTurno]},Nil)),;
			At331AtBrw(oBrowAtend,aBrowAtend[1]),dBkpDe := dAlocDe,dBkpAte := dAlocAte})))
							
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Popula o Listbox Configuracao para Alocacao. ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			oLbxItAloc:aHeaders := aHeaderAbq
			oLbxItAloc:SetArray(aClone(aItemAloc))
			oLbxItAloc:bLine := {|| At331bLine(aItemAloc[oLbxItAloc:nAt]) }     
	   	
	   	If lCntrManut	 	                         
			oPanel	:= oWizard:getPanel(3)
				@ 005,005 LISTBOX oLbxItOS FIELDS HEADER {} SIZE (oPanel:nWidth/2.04),(oPanel:nHeight/2)*0.92 OF oPanel PIXEL 
				
				oLbxItOS:bLdblClick := {|| aEval(aItemOS,{|x|x[1] := .F.}),(aItemOS[oLbxItOS:nAt][1] := .T., oLbxItOS:Refresh(),;
				aItemOs[oLbxItOS:nAt][LBXODSV],aItemOs[oLbxItOS:nAt][LBXITEM],aItemOs[oLbxItOS:nAt][LBXPROD],;
				aItemOs[oLbxItOS:nAt][LBXNSER],aItemOs[oLbxItOS:nAt][LBXOCOR])}
		
				oLbxItOS:aHeaders := aHeaderAb7
				oLbxItOS:SetArray(aItemOS)
				oLbxItOS:bLine := {|| At331bLine(aItemOS[oLbxItOS:nAt]) }                       
		
			oPanel	:= oWizard:getPanel(4)
		Else
			oPanel	:= oWizard:getPanel(3)
		EndIf
			
			@ 005, 005 SAY STR0013 OF oPanel PIXEL SIZE 35,10 //"Alocação de:"
			@ 003, 039 MsGet oAlocDe VAR dAlocDe PICTURE "" OF oPanel VALID NaoVazio(dAlocDe) SIZE 40,10 PIXEL
			          
			@ 005, 086 SAY STR0014 OF oPanel PIXEL SIZE 35,10 //"Alocação Ate:"
			@ 003, 123 MsGet oAlocAte VAR dAlocAte PICTURE "" OF oPanel VALID dAlocAte >= dAlocDe SIZE 40,10 PIXEL		                                                      
	
			@ 004, 168 BUTTON STR0015 SIZE 30,10 OF oPanel PIXEL ACTION(ApagarTemp(oBrowAtend:Alias()),;
			aBrowAtend := ListarApoio(dAlocDe,dAlocAte,IIF(lTecRh .And. !Empty(aItemAloc[oLbxItAloc:nAt][nPCargo]),{aItemAloc[oLbxItAloc:nAt][nPCargo]},Nil),; //"Buscar"
			/*Funções*/{aItemAloc[oLbxItAloc:nAt][nPFuncao]},/*Habilidade*/,/*Disponib*/,/*cContIni*/,/*CContFim*/,;
			/*C.Custo*/aItemAloc[oLbxItAloc:nAt][nPCCusto],/*cLista*/,/*nLegenda*/,IIF(lCntrManut,aItemOs[oLbxItOS:nAt][LBXCHAV],Nil),;
			/*Turno*/{aItemAloc[oLbxItAloc:nAt][nPTurno]},/*Regiao*/,/*Estrutura*/,/*Periodos*/,/* cIdCfAbq*/,/*cLocOrc*/,;
			{aItemAloc[oLbxItAloc:nAt][nPSeqTurno]}),;
			(At331AtBrw(oBrowAtend,aBrowAtend[1]),lRfzConsul := .F.,dBkpDe := dAlocDe,dBkpAte := dAlocAte))
	    	
	    	@ 004, 203 BUTTON "Legenda" SIZE 30,10 OF oPanel PIXEL ACTION(At331Leg())
	    	
			oPnlAA1 := TPanel():New(016,001,"",oPanel,,,,,,(oPanel:nWidth/2.04),(oPanel:nHeight/2)*0.96)
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Browse Atendentes do Gestao de Servicos. ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			aBrowAtend := ListarApoio(/*dAlocDe*/,/*dAlocAte*/,/*cCargo*/,/*cFuncao*/,/*aHabil*/,/*cDisponib*/,;
			/*cContIni*/,/*cContFim*/,/*cCusto*/,/*cLista*/,/*nLegenda*/,/*cItemOS*/,/*cTurno*/,/*aRegiao*/,.T.) 
			
			At331BrwA1(oPnlAA1,@oBrowAtend,aBrowAtend,lTecRh,nQtdRec)
	   			 
		oWizard:activate( .T., {|| lFim .OR. MsgYesNo(STR0016) }, /*<bInit>*/, /*<bWhen>*/ ) //"Tem certeza que deseja cancelar o assistente de alocação automatica?"
	
	Else
		MsgStop(STR0042,STR0002) //Não há Ordens de Serviço ou recursos configurado para este contrato#Atenção
	EndIf    
EndIf

Return (.T.) 

//------------------------------------------------------------------------------
/*/{Protheus.doc} At331GtABQ
Busca os produtos de alocacao configurados para o contrato.

@sample 	At331GtABQ(aHeaderAbq,aConfAloc,lTecRh)   

@param		ExpA1	Cabecalho do browse conf. para alocacao.	
			ExpA2	Itens do browse conf. para alocacao.
			ExpL3	Integracao Gestao de Servicos com RH?
			
@return		ExpL	Verdadeiro

/*/
//------------------------------------------------------------------------------
Static Function At331GtABQ(aHeaderAbq,aConfAloc,lTecRh,lCntrManut,cNumContr)

Local lRet				:= .T.						// Retorno da rotina.
Local aArea    		:= GetArea()				// Guarda a area atual.
Local aAreaABQ 		:= ABQ->(GetArea())		// Guarda a area ABQ.
Local aLinAbq  		:= {}						// Linha do array que contem a configuracao da alocacao.
Local cContrato		:= ""

Aadd(aHeaderAbq,"")
If !lCntrManut
	Aadd(aHeaderAbq,"Local") //"Local"
	Aadd(aHeaderAbq,STR0018) //"Descrição"
EndIf
Aadd(aHeaderAbq,STR0017)		// "Produto"
Aadd(aHeaderAbq,STR0018)		// "Descrição"
Aadd(aHeaderAbq,STR0019)		// "Tipo de Produto"
If lTecRh
	Aadd(aHeaderAbq,STR0020)	// "Cargo"
	Aadd(aHeaderAbq,STR0018)	// "Descrição"
EndIf
Aadd(aHeaderAbq,STR0021)    // "Função"
Aadd(aHeaderAbq,STR0018)    // "Descrição"
Aadd(aHeaderAbq,STR0022)   	// "Periodo Inicial"
Aadd(aHeaderAbq,STR0023)    // "Periodo Final"
Aadd(aHeaderAbq,STR0024)    // "Turno"
Aadd(aHeaderAbq,STR0018)    // "Descrição"
Aadd(aHeaderAbq,STR0025)   	// "Horas Contratadas"
Aadd(aHeaderAbq,STR0026)    // "Horas Alocadas"
Aadd(aHeaderAbq,STR0027)		// "Saldo de Horas"
Aadd(aHeaderAbq,STR0028)    // "Recursos"
Aadd(aHeaderAbq,STR0029)   	//"Centro de Custo"
Aadd(aHeaderAbq,"Seq. Turno")   	//"Seq. Turno"

DbSelectArea("ABQ")
DbSetOrder(2) //ABQ_FILIAL+ABQ_CONTRT+ABQ_ORIGEM

If lCntrManut
	cContrato	:= AAH->AAH_CONTRT
	cOrigem	:= Space(3)
Else
	cContrato := cNumContr
	cOrigem	:= "CN9"
EndIf

If DbSeek(xFilial("ABQ")+cContrato+cOrigem)
	While ( ABQ->(!Eof()) .AND. ABQ->ABQ_FILIAL+ABQ_CONTRT == xFilial("ABQ")+cContrato .AND. ABQ->ABQ_ORIGEM == cOrigem )
		
		aLinAbq := {}
		
		Aadd(aLinAbq,.F.)
		If !lCntrManut
			Aadd(aLinAbq,Alltrim(ABQ->ABQ_LOCAL))
			Aadd(aLinAbq,Alltrim(Posicione("ABS",1,xFilial("ABS")+ABQ->ABQ_LOCAL,"ABS_DESCRI")))
		EndIf
		Aadd(aLinAbq,Alltrim(ABQ->ABQ_PRODUT))
		Aadd(aLinAbq,Alltrim(Posicione("SB1",1,xFilial("SB1")+ABQ->ABQ_PRODUT,"B1_DESC")))
		Aadd(aLinAbq,X3Combo("ABQ_TPPROD",ABQ->ABQ_TPPROD))
		If lTecRh
			Aadd(aLinAbq,Alltrim(ABQ->ABQ_CARGO))
			Aadd(aLinAbq,Alltrim(FDESC("SQ3",ABQ->ABQ_CARGO,"Q3_DESCSUM",,ABQ->ABQ_FILIAL)))
 		EndIf
		Aadd(aLinAbq,Alltrim(ABQ->ABQ_FUNCAO))
		Aadd(aLinAbq,Alltrim(FDESC("SRJ",ABQ->ABQ_FUNCAO,"RJ_DESC",,ABQ->ABQ_FILIAL)))
		Aadd(aLinAbq,ABQ->ABQ_PERINI)
		Aadd(aLinAbq,ABQ->ABQ_PERFIM)
		Aadd(aLinAbq,ABQ->ABQ_TURNO)
		Aadd(aLinAbq,Alltrim(FDESC("SR6",ABQ->ABQ_TURNO,"R6_DESC")))
		Aadd(aLinAbq,Transform(ABQ->ABQ_TOTAL,PesqPict("ABQ","ABQ_TOTAL")))
		Aadd(aLinAbq,Transform((ABQ->ABQ_TOTAL-ABQ->ABQ_SALDO),PesqPict("ABQ","ABQ_TOTAL")))
		Aadd(aLinAbq,Transform(ABQ->ABQ_SALDO,PesqPict("ABQ","ABQ_SALDO")))
		Aadd(aLinAbq,ABQ->ABQ_FATOR)
		If lCntrManut
			Aadd(aLinAbq,Alltrim(Posicione("AAH",1,xFilial("AAH")+ABQ->ABQ_CONTRT,"AAH_CCUSTO")))
			Aadd(aLinAbq,"")
		Else
			Aadd(aLinAbq,At331GetCC(ABQ->ABQ_CODTFF))
			Aadd(aLinAbq,Alltrim(Posicione("TFF",1,xFilial("TFF")+ABQ->ABQ_CODTFF,"TFF_SEQTRN")))
		EndIf

		Aadd(aLinAbq,Alltrim(ABQ->ABQ_CONTRT+ABQ->ABQ_ITEM+cOrigem))
		aAdd(aConfAloc,aLinAbq)
		ABQ->(DbSkip())
	End
EndIf

RestArea(aArea)
RestArea(aAreaABQ)

Return( lRet )  

//------------------------------------------------------------------------------
/*/{Protheus.doc} At331GtAB7
Busca os itens da ordem de serviços para alocar o atendente.

@sample 	At331GtAB7(aHeaderAb7,aItemOS)  

@param		ExpA1	Cabecalho do browse conf. para alocacao.	
			ExpA2	Itens do browse conf. para alocacao.
			
@return		ExpL	Verdadeiro
  
/*/
//------------------------------------------------------------------------------                          
Static Function At331GtAB7(aHeaderAb7,aItemOS)
                  
Local lRet			:= .T.						// Retorno da rotina.
Local aArea    		:= GetArea()				// Guarda a area atual.
Local aAreaAB7 		:= AB7->(GetArea())			// Guarda a area AB7.
Local aAreaAB6		:= AB6->(GetArea())			// Guarda a area AB6
Local aLinOS		:= {}						// Linha do array que contem a configuracao da alocacao.

Aadd(aHeaderAb7,"")
Aadd(aHeaderAb7,STR0030)		// "OS"
Aadd(aHeaderAb7,STR0031)		// "Item"
Aadd(aHeaderAb7,STR0032)		// "Produto/Eqto"
Aadd(aHeaderAb7,STR0033) 		// "Id.Unico"
Aadd(aHeaderAb7,STR0034) 		// "Ocorrencia"

DbSelectArea("AB6")
DbSetOrder(6)

If DbSeek(xFilial("AB6")+"1"+AAH->AAH_CONTRT)
	
	While AB6->(!EOF()) .AND. xFILIAL("AB6") == AB6->AB6_FILIAL .AND. AAH->AAH_CONTRT == AB6->AB6_CONTRT
	
		cNumOS := AB6->AB6_NUMOS
		
		DbSelectArea("AB7")
		DbSetOrder(1)
		If DbSeek(xFilial("AB7")+cNumOs)     
	
	    	While AB7->(!EOF()) .AND. XFilial("AB7") == AB7->AB7_FILIAL .AND. cNumOs == AB7->AB7_NUMOS .AND. AB7->AB7_TIPO $ "1/3"
	        
	        	aLinOs := {}
	        	
	        	Aadd(aLinOs,.F.)
	        	Aadd(aLinOs,AB7->AB7_NUMOS)
	        	Aadd(aLinOs,AB7->AB7_ITEM)
	        	Aadd(aLinOs,AB7->AB7_CODPRO)
	        	Aadd(aLinOs,AB7->AB7_NUMSER)
	        	Aadd(aLinOs,Capital(AllTrim(Posicione("AAG",1,xFilial("AAG")+AB7->AB7_CODPRB,"AAG_DESCRI"))))
	        	Aadd(aLinOs,AB7->(AB7_NUMOS+AB7_ITEM))  
	        	Aadd(aItemOS,aLinOS)
	
	        AB7->(DbSkip())
	        End
	
	    EndIf
       
    AB6->(DbSkip())
    End

EndIf

RestArea(aArea)     
RestArea(aAreaAB7)                                                  
RestArea(aAreaAB6)

Return( lRet )

//------------------------------------------------------------------------------
/*/{Protheus.doc} At331BLine
Avalia a linha configuracao da alocacao.

@sample 	At331BLine(aLinha)   

@param		ExpA1	Array com a configuracao da alocacao.	
			
@return		ExpA	Linha da configuracao da alocacao avaliada.	

@since		05/10/2012
@version	P12   
/*/
//------------------------------------------------------------------------------
Static Function At331BLine(aLinha)

Local aBkpLinha := aLinha  						   	   			// Backup da configuracao da alocacao.
Local oOk 		:= LoadBitMap(GetResources(), "LBOK")			// Imagem checkbox marcado.
Local oNo 		:= LoadBitMap(GetResources(), "LBNO")			// Imagem checkbox desmarcado.

If ValType(aBkpLinha[1]) == "L"
	aBkpLinha[1] := Iif(aBkpLinha[1],oOk,oNo)
EndIf

Return( aBkpLinha )  

//------------------------------------------------------------------------------
/*/{Protheus.doc} At331AtBrw 
Atualiza o browse da alocacao de atendentes. 

@sample 	At331AtBrw(oBrowse,cAlias)

@param		ExpO1 	Objeto Browse a ser atualizado.
			ExpC2 	Novo Alias.

@return		ExpL	Verdadeiro.
 
/*/
//------------------------------------------------------------------------------
Function At331AtBrw(oBrowse,cAlias)

Local lRet  	:= .T. 		// Retorno da rotina.
Local lGoTop 	:= .T.		// Posiciona no primeiro registro.

oBrowse:SetAlias(cAlias)
oBrowse:Refresh(lGoTop)     
oBrowse:OnChange() 

Return( lRet )   

//------------------------------------------------------------------------------
/*/{Protheus.doc} At331BrwA1 
Browse atendentes do Gestao de Servicos.

@sample 	At330BrwA1(oAllAtd,oBrowAtend,aBrowAtend,lTecRh)

@param		ExpO1	Objeto Panel atendentes.
			ExpO2 	Objeto FwMarkBrowse atendentes.
			ExpA3 	Array com as informacoes para popular o browse.
			ExpL4	Integracao Gestao de Servicos com RH?

@return		ExpL 	Verdadeiro

/*/
//------------------------------------------------------------------------------
Static Function At331BrwA1(oAllAtd,oBrowAtend,aBrowAtend,lTecRh,nQtdRec)

Local lRet  	:= .T. 					// Retorno da rotina.
Local aSeek		:= {}					// Array com a chaves para busca.
Local cAliasTmp	:= aBrowAtend[1]		// Alias temporario.
Local cAliasIdx	:= aBrowAtend[2] 		// Index temporario.
Local aColumns	:= aBrowAtend[3]		// Colunas que serao exibidas no browse. 

If !lTecRh
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Remove os campos TMP_CARGO / TMP_SITFOL / TMP_DESC . ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	ADel(aColumns,8)
	ADel(aColumns,11)
	ADel(aColumns,12)
	ASize(aColumns,Len(aColumns)-3)
EndIf

DbSelectArea(cAliasTmp)
(cAliasTmp)->( DBSetOrder(1) )
(cAliasTmp)->( DbGoTop() )

aAdd(aSeek,{TxDadosCpo("AA1_CODTEC")[1],{{"","C",TamSX3("AA1_CODTEC")[1],TamSX3("AA1_CODTEC")[2],;
			TxDadosCpo("AA1_CODTEC")[1],PesqPict("AA1","AA1_CODTEC")}} } )

oBrowAtend := FWMarkBrowse():New()
oBrowAtend:SetFieldMark("TMP_OK")                            
oBrowAtend:SetOwner(oAllAtd)
oBrowAtend:oBrowse:SetDataQuery(.F.)
oBrowAtend:oBrowse:SetDataTable(.T.)
oBrowAtend:SetAlias(cAliasTmp)
oBrowAtend:oBrowse:SetSeek(,aSeek)  
oBrowAtend:SetCustomMarkRec({|| At331Mk(oBrowAtend) })
oBrowAtend:SetAllMark({|| At331AMK(oBrowAtend)})
oBrowAtend:SetTemporary()
oBrowAtend:SetDescription("")
oBrowAtend:SetMenuDef("")
 
oBrowAtend:SetColumns(aColumns) 
oBrowAtend:Activate()

Return( lRet )

//------------------------------------------------------------------------------
/*/{Protheus.doc} At331VldIt 
Valida se foi marcada um produto de alocação configurado.

@sample 	At331VldIt(aItemAloc)

@param		ExpO1	Array com os Itens do browse conf. para alocacao.

@return		ExpL 	Verdadeiro

/*/
//------------------------------------------------------------------------------
Static Function At331VldIt(aItemAloc,nQtdRec)         
 
Local lRet 	:= .F.		// Retorno da rotina.
Local nX 	:= 0	    // Incremento utilizado no For. 

For nX := 1 To Len(aItemAloc)
	If  aItemAloc[nX][1]:cName == "LBOK"
		nQtdRec := aItemAloc[nX][nPRecurso]
		lRet := .T.
		Exit
	EndIf
Next nX

If !lRet
	MsgAlert(STR0035,STR0002)  // "Selecione uma configuração de alocação."#"Atenção"
EndIf 

Return( lRet )

//------------------------------------------------------------------------------
/*/{Protheus.doc} At331WzdF
Alocaçao dos atendentes selecionados.
Finaliza o Wizard

@sample 	At330Aloca(dAlocDe,dAlocAte,oBrowAtend,aItemAloc)


@param		ExpD1 	Alocacao De.
			ExpD2	Alocacao Ate.
			ExpO3 	Objeto FwMarkBrowse atendentes.
			ExpA10	Array com as configuracoes da alocacao.

@return		ExpL 	Verdadeiro / Falso

/*/
//------------------------------------------------------------------------------
Static Function At331WzdF(dAlocDe,dAlocAte,oBrowAtend,aItemAloc,aItemOS,lFim,lCntrManut,cNumOrcS,cTipoAgd)

Local lRet 			:= .F.  											// Retorno da validacao.
Local aAreaTmp 		:= (oBrowAtend:Alias())->(GetArea())   		   		// Guarda a area do browse.
Local aCalendAtd	:= {}												// Array com o calendario do RH do atendente.
Local aCalendInf	:= {}								                // Array com as informacoes do calendario do RH do atendente.
Local aAtdXCalen 	:= {} 												// Array com os atendentes X calendario do RH.		
Local cSim			:= STR0036									   		//Sim     
Local nPosAtd		:= 0  
Local nPosItAl		:= 0 
Local nPosItOS		:= 0
Local cNumOs		:= ""           
Local cChave		:= ""  
Local nTotHrsAlo	:= 0

Default cTipoAgd 	:= ""

nPosItAl	:= aScan(aItemAloc,{|x| x[1]:cName == "LBOK" })
nPosItOS	:= aScan(aItemOS,{|x| x[1]:cName == "LBOK" })

(oBrowAtend:Alias())->(DbGoTop())

While (oBrowAtend:Alias())->(!Eof())
	If !Empty((oBrowAtend:Alias())->TMP_OK) .AND. AllTrim((oBrowAtend:Alias())->TMP_DISP) == AllTrim(cSim)
		nPosAtd := aScan(aAtdXCalen,{|x| x[1] == (oBrowAtend:Alias())->TMP_CODTEC })
		If nPosAtd == 0
			lRet := TxCalenAtd(dAlocDe,dAlocAte,AllTrim((oBrowAtend:Alias())->TMP_CODTEC),@aCalendAtd,@aCalendInf,;
								(oBrowAtend:Alias())->TMP_TURNO,Posicione("AA1",1,xFilial("AA1")+(oBrowAtend:Alias())->TMP_CODTEC,"AA1_SEQTUR"))
			If ( lRet .AND. Len(aCalendAtd) > 0 )		
				aAdd(aAtdXCalen,{	(oBrowAtend:Alias())->TMP_CODTEC  					,;
									(oBrowAtend:Alias())->TMP_NOMTEC					,;
									(oBrowAtend:Alias())->TMP_CDFUNC					,;
									(oBrowAtend:Alias())->TMP_TURNO	  					,;
									(oBrowAtend:Alias())->TMP_FUNCAO 					,;
									(oBrowAtend:Alias())->TMP_CARGO	   					,;
									aItemAloc[nPosItAl][nPIdCfg]						,;
									IIf(lCntrManut,aItemOS[nPosItOs][LBXODSV],"")		,;
									IIf(lCntrManut,aItemOs[nPosItOs][LBXCHAV],"")		,;
									aCalendAtd						   						,;
									aCalendInf 				   							,;
									IIf(lCntrManut,"",aItemAloc[nPosItAl][nPLocal]		)})	
				nTotHrsAlo += aCalendInf[1]
			EndIf
		EndIf
	EndIf
	(oBrowAtend:Alias())->(DbSkip())
End

If Len(aAtdXCalen) > 0
	lRet := At330GvAlo(aAtdXCalen,cNumOrcS,cTipoAgd)
	
	If lRet
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Abate o saldo de horas do configurador de alocacao. ³
   		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		TxSaldoCfg(aItemAloc[nPosItAl][nPIdCfg],nTotHrsAlo,.F.)
	EndIf
Else
	lRet := .F.
	MsgStop(STR0043,STR0002) // "O período selecionado não está disponivel."#"Atenção"
Endif

If lRet
	MsgAlert(STR0037)	   			//"Alocação efetuada com sucesso"
	lFim := .T.
EndIf
		
Return ( lRet )		

//------------------------------------------------------------------------------
/*/{Protheus.doc} At331VlOS 
Valida se foi marcada uma ordem de serviço.

@sample  	At331VlOS(aItemOS)

@param		ExpO1	Array com os Itens do browse conf. para alocacao.

@return		ExpL 	Verdadeiro

/*/
//------------------------------------------------------------------------------
Static Function At331VlOS(aItemOS)

Local lRet := .F.
Local nX 		:= 0	    // Incremento utilizado no For. 

For nX := 1 To Len(aItemOS)
	If  aItemOS[nX][1]:cName == "LBOK"
		lRet := .T.
		Exit
	EndIf
Next nX

If !lRet
	MsgAlert(STR0040,STR0002)  // "Selecione um item de OS para alocar."#"Atenção"
EndIf 

Return( lRet)

//------------------------------------------------------------------------------
/*/{Protheus.doc} At331Mk
Marca / Desmarca o atendente no browse.

@sample 	At331Mk(oBrowAtend)

@param		ExpO1 	Objeto FwMarkBrowse atendentes.

@return		ExpL 	Verdadeiro / Falso

/*/
//------------------------------------------------------------------------------
Static Function At331Mk(oBrowAtend)

Local lRet		:= .T.				// Retorno da rotina.
Local cSim		:= STR0036   	// Indica o sim de acordo com o idioma corrente.
Local lTecRh 	:= SuperGetMv("MV_TECXRH",,.F.)	// Integracao Gestao de Servicos com RH?.

If ( !oBrowAtend:IsMark() )
	If AllTrim((oBrowAtend:Alias())->TMP_DISP) == AllTrim(cSim)
		RecLock(oBrowAtend:Alias(),.F.)
		(oBrowAtend:Alias())->TMP_OK  := oBrowAtend:Mark()
		(oBrowAtend:Alias())->(MsUnLock())
	ElseIf lTecRh .AND. (oBrowAtend:Alias())->(FieldPos("TMP_DISPRH")) > 0 .AND. !AllTrim((oBrowAtend:Alias())->TMP_DISPRH) == AllTrim(cSim)
			lRetorno := .F.
			Help("",1,"At331Mk",,STR0047,2,0) //"Atendente possui bloqueio no RH."	
	Else 
		lRet := .F.
		MsgStop(STR0041,STR0002)      // "Atendente não disponível para alocação."#"Atenção"
	EndIf
Else
	RecLock(oBrowAtend:Alias(),.F.)
	(oBrowAtend:Alias())->TMP_OK  := ""
	(oBrowAtend:Alias())->(MsUnLock())
EndIf     

Return( lRet )  

//------------------------------------------------------------------------------
/*/{Protheus.doc} At331AMk
Marca / Desmarca todos os atendentes no browse.

@sample 	At331AMk(oBrowAtend)

@param		ExpA1 	Objeto FwMarkBrowse atendentes.

@return		ExpL 	Verdadeiro
 
/*/
//------------------------------------------------------------------------------
Static Function At331AMk(oBrowAtend)

Local lRet	:= .T.		  	 								// Retorno da rotina.                           
Local aAreaTmp	:= (oBrowAtend:Alias())->(GetArea())		// Guarda a area do browse.
Local cSim		:= STR0036     								// Indica o sim de acordo com o idioma corrente.
Local lTop 	:= .T.	  										// Posiciona no primeiro registro.

(oBrowAtend:Alias())->(DbGoTop())

While (oBrowAtend:Alias())->(!Eof())
	If ( !oBrowAtend:IsMark() )
		If AllTrim((oBrowAtend:Alias())->TMP_DISP) == AllTrim(cSim)
			RecLock(oBrowAtend:Alias(),.F.)
			(oBrowAtend:Alias())->TMP_OK  := oBrowAtend:Mark()
			(oBrowAtend:Alias())->(MsUnLock())
		EndIf
	Else
		RecLock(oBrowAtend:Alias(),.F.)
		(oBrowAtend:Alias())->TMP_OK  := ""
		(oBrowAtend:Alias())->(MsUnLock())
	EndIf
	(oBrowAtend:Alias())->(DbSkip())
End

RestArea(aAreaTmp)  
oBrowAtend:Refresh(lTop)

Return( lRet )   

//------------------------------------------------------------------------------
/*/{Protheus.doc} At331AMk
Marca / Desmarca os atendentes no browse de acordo com o numero de recursos
alocados.

@sample 	At331AMk(oBrowAtend)

@param		ExpA1 	Objeto FwMarkBrowse atendentes.

@return		ExpL 	Verdadeiro
 
/*/
//------------------------------------------------------------------------------ 
Static Function At331MkRec(oBrowAtend,nQtdRec)
            
Local lRet := .T.
Local aAreaTMP := (oBrowAtend:Alias())->(GetArea())
Local cSim		:= STR0036                
Local nRecursos	:= 1  
Local lGTop 	:= .T.

(oBrowAtend:Alias())->(DbGoTop())

While (oBrowAtend:Alias())->(!Eof()) 
	If ( !oBrowAtend:IsMark() )
		If AllTrim((oBrowAtend:Alias())->TMP_DISP) == AllTrim(cSim) .AND. nRecursos <= nQtdRec 
			RecLock(oBrowAtend:Alias(),.F.)
			(oBrowAtend:Alias())->TMP_OK  := oBrowAtend:Mark()
			(oBrowAtend:Alias())->(MsUnLock())
			nRecursos++
		EndIf
	Else
		RecLock(oBrowAtend:Alias(),.F.)
		(oBrowAtend:Alias())->TMP_OK  := ""
		(oBrowAtend:Alias())->(MsUnLock())
	EndIf
	(oBrowAtend:Alias())->(DbSkip())
End

RestArea(aAreaTmp)  
oBrowAtend:Refresh(lGTop)

Return(lRet)  

//------------------------------------------------------------------------------
/*/{Protheus.doc} At331LmpMk
Desmarca todos os atendentes no browse.

@sample 	At331LmpMk(oBrowAtend)

@param		ExpO1 	Objeto FwMarkBrowse atendentes.

@return		ExpL 	Verdadeiro

/*/
//------------------------------------------------------------------------------
Static Function At331LmpMk(oBrowAtend)
            
Local lRet := .T.
Local aAreaTMP := (oBrowAtend:Alias())->(GetArea())

(oBrowAtend:Alias())->(DbGoTop())

While (oBrowAtend:Alias())->(!Eof()) 
	If (oBrowAtend:IsMark())
		RecLock(oBrowAtend:Alias(),.F.)
		(oBrowAtend:Alias())->TMP_OK  := ""
		(oBrowAtend:Alias())->(MsUnLock())
	EndIf
	(oBrowAtend:Alias())->(DbSkip())
End

RestArea(aAreaTmp)  

Return(lRet)

//------------------------------------------------------------------------------
/*/{Protheus.doc} At331Leg
Legenda do browse atendentes.

@sample 	At331Leg()
@since		13/01/2014
@version	P12
@return	Nenhum   
/*/
//------------------------------------------------------------------------------
Function At331Leg()

Local oLegenda  :=  FWLegend():New() 				// Objeto FwLegend.

oLegenda:Add("","BR_BRANCO",STR0044)     		  	// "Disponível / Não Alocado."
oLegenda:Add("","BR_AMARELO",STR0045)				// "Não Disponível / Alocado."
oLegenda:Add("","BR_VERMELHO",STR0046)   	// "Não Disponível / Restrito no RH."

oLegenda:Activate()
oLegenda:View()
oLegenda:DeActivate()

Return Nil


Static Function At331GetCC( cCodTFF )

Local cCC := ""

DbSelectArea("TFF")
DbSetOrder(1) // TFF_FILIAL+TFF_COD

If TFF->(DbSeek(xFilial("TFF")+cCodTFF))
	
	DbSelectArea("TFL")
	DbSetOrder(1) // TFL_FILIAL+TFL_CODIGO
	
	If TFL->(DbSeek(xFilial("TFL")+TFF->TFF_CODPAI))
	
		DbSelectArea("ABS")
		DbSetOrder(1) // ABS_FILIAL+ABS_LOCAL
		
		If ABS->( DbSeek( xFilial("ABS")+TFL->TFL_LOCAL ) )
			cCC := Alltrim(ABS->ABS_CCUSTO)
		EndIf
	EndIf
EndIf

Return cCC