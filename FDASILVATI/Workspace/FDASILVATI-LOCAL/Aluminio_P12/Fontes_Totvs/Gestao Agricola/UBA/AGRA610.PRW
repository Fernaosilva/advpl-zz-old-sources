#INCLUDE "protheus.ch"
#INCLUDE "AGRA610.CH"
#include "fwmvcdef.ch"
#INCLUDE "APWIZARD.CH"


static cDXL_OP :=  Space(TamSX3("D3_OP")[01])

/*/{Protheus.doc} AGRA610
//Rotina de geração de complementos para os fardões
@author bruna.rocio
@since 05/07/2016
@version undefined

@type function
/*/
Function AGRA610()
	Local oSize     := Nil
	Local oSZ       := Nil
	Local oDlg		:= Nil
	Local oFwLayer  := Nil
	Local oPnCabec  := Nil
	Local oPnDown   := Nil
	Local oPnResto  := Nil
	Local aCampos
	Local oFwLPan   := Nil
	Local nX
	Local oRadio
	Local nRadio := 1
	Local oDXL_UNB
	Local cDXL_UNB := Space(TamSX3("DX3_CODIGO")[01])
	Local oTotA610
	
	
	Private oPnCompl  := Nil
	Private oPnNota   := Nil
	Private oMarkDXL, oMarkDXB
	Private aStrutNF, aHeaderNF, cAliasNF
	Private nTotA610 := 0	
	
	aHeaderNF := {{ STR0029 , "(cAliasNF)->DXB_EMISSA", "D", TamSX3("DXB_EMISSA")[1], 0,     },;
				  { STR0030 , "(cAliasNF)->DXB_DOCNF" , "C", TamSX3("DXB_DOCNF")[1],  0, "@!"},;
				  { STR0031 , "(cAliasNF)->DXB_QUANT" , "N", TamSX3("DXL_PSLIQU")[1], TamSX3("DXL_PSLIQU")[2], PesqPict("DXL","DXL_PSLIQU") },; 
				  { STR0032 , "(cAliasNF)->DXB_SERIE" , "C", TamSX3("DXB_SERIE")[1],  0, "@!"},;
				  { STR0033 , "(cAliasNF)->DXB_CLIENT", "C", TamSX3("DXB_PRDTOR")[1], 0, "@!"},;
				  { STR0034 , "(cAliasNF)->DXB_NOMCLT", "C", TamSX3("A1_NOME")[1]   , 0, "@!"},;
				  { STR0035 , "(cAliasNF)->DXB_LJCLI" , "C", TamSX3("DXB_LJPRO")[1] , 0, "@!"},;
				  { STR0036 , "(cAliasNF)->DXB_SAFRA" , "C", TamSX3("DXB_SAFRA")[1],  0, "@!"},;
				  { STR0037 , "(cAliasNF)->DXB_NUMPED", "C", TamSX3("DXB_NUMPED")[1], 0, "@!"}}
					  
	aStrutNF := {{"OK"        , "C", 1, 0  },;
	             {"DXB_FILIAL", "C", TamSX3("DXB_FILIAL")[1], 0},;
				 {"DXB_EMISSA", "D", TamSX3("DXB_EMISSA")[1], 0},;
				 {"DXB_QUANT" , "N", TamSX3("DXL_PSLIQU")[1], TamSX3("DXL_PSLIQU")[2]},;
				 {"DXB_DOCNF" , "C", TamSX3("DXB_DOCNF")[1],  0},; 
				 {"DXB_SERIE" , "C", TamSX3("DXB_SERIE")[1],  0},;
				 {"DXB_CLIENT", "C", TamSX3("DXB_PRDTOR")[1], 0},;
				 {"DXB_NOMCLT", "C", TamSX3("A1_NOME")[1],    0},;
				 {"DXB_LJCLI" , "C", TamSX3("DXB_LJPRO")[1],  0},;
				 {"DXB_SAFRA" , "C", TamSX3("DXB_SAFRA")[1],  0},;
				 {"DXB_NUMPED", "C", TamSX3("DXB_NUMPED")[1], 0},;
				 {"RECNO"     , "N", 8, 0}}	
				 
				 
	aCampos := {'DXL_CODIGO', 'DXL_SAFRA', 'DXL_CODPRO', 'DXL_PRDTOR', 'DXL_LJPRO', 'DXL_NMPDTR', 'DXL_FAZ',;
	            'DXL_TALHAO', 'DXL_CODVAR', 'DXL_LOCAL', 'DXL_PSESTI', 'DXL_PSLIQU','DXL_DIFCOMP', 'DXL_CODROM', 'DXL_STATUS', 'DXL_CODUNB'}			 
				 
	cAliasNF := AGRCriaTab({aStrutNF,{"DXB_FILIAL+DXB_DOCNF+DXB_SERIE"}})		
	
	AGRFilNota()	 
	
	
	oSize := FWDefSize():New(.T.)
	oSize:AddObject( "ALL", 100, 100, .T., .T. )    
	oSize:lLateral	:= .T.  // Calculo vertical	
	oSize:Process() //executa os calculos
	

	//Montagem da Tela
	oDlg := TDialog():New( oSize:aWindSize[1], oSize:aWindSize[2], oSize:aWindSize[3], oSize:aWindSize[4], STR0016, , , , , CLR_BLACK, CLR_WHITE, , , .t. ) 
		
	oSZ := FwDefSize():New()             
	oSZ:AddObject( "CABECALHO",  100, 10, .T., .T. ) // Totalmente dimensionavel
	oSZ:AddObject( "RODAPE"   ,  100, 50, .T., .T. ) // Totalmente dimensionavel
	oSZ:AddObject( "RESTO"    ,  100, 5, .T., .T. ) // Totalmente dimensionavel         
        
    oSZ:lProp 	 := .T. // Proporcional             
	oSZ:aMargins := { 3, 3, 3, 3 } // Espaco ao lado dos objetos 0, entre eles 3 
	
	oSZ:Process() 	   // Dispara os calculos   
		
	oPnCabec := TPanel():New( oSZ:GetDimension("CABECALHO","LININI"), oSZ:GetDimension("CABECALHO","COLINI"), ,oDlg, , , , , ,oSZ:GetDimension("CABECALHO","COLEND"), oSZ:GetDimension("CABECALHO","LINEND"))			
	oPnCompl := TPanel():New( oSZ:GetDimension("RODAPE","LININI"), oSZ:GetDimension("RODAPE","COLINI"), ,oDlg, , , , , ,oSZ:GetDimension("RODAPE","COLEND"), oSZ:GetDimension("RODAPE","LINEND"))	
	oPnNota  := TPanel():New( oSZ:GetDimension("RODAPE","LININI"), oSZ:GetDimension("RODAPE","COLINI"), ,oDlg, , , , , ,oSZ:GetDimension("RODAPE","COLEND"), oSZ:GetDimension("RODAPE","LINEND"))
	oPnResto := TPanel():New( oSZ:GetDimension("RESTO","LININI"), oSZ:GetDimension("RESTO","COLINI"), ,oDlg, , , , , ,oSZ:GetDimension("RESTO","COLEND"), oSZ:GetDimension("RESTO","LINEND")) 
		
	@ 015,005 Radio oRadio Var nRadio Items OemtoAnsi(STR0017), OemtoAnsi(STR0018) 3D Size 100,10 Of oPnCabec PIXEL 
	@ 017,100  Say STR0019 Of oPnCabec COLOR CLR_BLACK Pixel 
	@ 015,130 MSGET oDXL_UNB  Var cDXL_UNB  Size 30,09  Picture X3Picture("DX3_CODIGO") F3 "DX3"  Of oPnCabec  Pixel When .T.
	
	@ 17,180  Say "OP"  Of oPnCabec COLOR CLR_BLACK Pixel //"Ordem de produção: "
	@ 15,190 MSGET oDXL_OP  Var cDXL_OP     Size 100,09  Picture X3Picture("D3_OP") F3 "SC2"  Of oPnCabec  Pixel When !ExistBlock('AG610OPR') Pixel hasbutton
	
	@ 7,470  Say "Tot Compl"  Of oPnResto COLOR CLR_BLACK Pixel //"Tot Compl"
	@ 5,500 MSGET oTotA610  Var nTotA610  Size 100,09  Picture X3Picture("DXL_PSLIQU")  Of oPnResto  Pixel When .f. 
						
	oRadio:lHoriz  := .T.
	oRadio:bChange := { || A610Filter(nRadio==2,cDXL_UNB) }
	Eval(oRadio:bChange)
	oMarkDXL:=FWMarkBrowse():NEW()   // Cria o objeto oMark - MarkBrowse
	oMarkDXL:SetDescription(STR0016) // Define o titulo do MarkBrowse
	oMarkDXL:SetFilterDefault(FilterMark(Nil))
	oMarkDXL:SetColumns(addCampoGrid())
	oMarkDXL:SetOwner(oPnCompl)
	oMarkDXL:SetAlias("DXL") 	
	oMarkDXL:SetFieldMark("DXL_OK")	// Define o campo utilizado para a marcacao
	oMarkDXL:SetCustomMarkRec({ || A610CHK(oTotA610) })	
	oMarkDXL:SetOnlyFields(aCampos)	
	oMarkDXL:SetSemaphore(.F.)	// Define se utiliza marcacao exclusiva
	oMarkDXL:DisableConfig()	// Desabilita a opcao de configuracao do MarkBrowse
	oMarkDXL:DisableDetails()	// Desabilita a exibicao dos detalhes do MarkBrowse
	oMarkDXL:DisableReport()	// Desabilita a opcao de imprimir
	oMarkDXL:SetMenuDef("")	// Desabilita a opcao de imprimir	
	oMarkDXL:Activate()	// Ativa o MarkBrowse
		
	oMarkDXB:=FWMarkBrowse():NEW()   // Cria o objeto oMark - MarkBrowse
	oMarkDXB:SetDescription(STR0038) // Define o titulo do MarkBrowse
	oMarkDXB:SetTemporary(.t.)
	oMarkDXB:SetAlias(cAliasNF)
	oMarkDXB:SetFields(aHeaderNF) 
	oMarkDXB:SetFieldMark("OK")	// Define o campo utilizado para a marcacao	
	OmarkDXB:SetOwner(oPnNota)
	oMarkDXB:SetSemaphore(.F.)	// Define se utiliza marcacao exclusiva
	oMarkDXB:DisableConfig()	// Desabilita a opcao de configuracao do MarkBrowse
	oMarkDXB:DisableDetails()	// Desabilita a exibicao dos detalhes do MarkBrowse
	oMarkDXB:DisableReport()	// Desabilita a opcao de imprimir
	oMarkDXB:SetMenuDef("")	// Desabilita a opcao de imprimir
	oMarkDXB:Activate()	// Ativa o MarkBrowse
			
	oPnNota:lVisible  := .F.
	oPnCompl:lVisible := .T.
		
	oDlg:Activate( , , , .t., { || .t. }, , { || EnchoiceBar(oDlg,{|| IIf(A610PROCESS(nRadio==2), oMarkDXL:Refresh(), oMarkDXB:Refresh())},{||oDlg:End()},,) } )
		
Return ()


/*/{Protheus.doc} A610CHK
//Função para marcação e desmarcação
@author bruna.rocio
@since 04/08/2016
@version undefined
@param oTotA610, object, descricao
@type function
/*/
Static Function A610CHK(oTotA610)
	Local lMark  := !oMarkDXL:IsMark(oMarkDXL:Mark())
	Local nRecno

	dbSelectArea('DXL')
	RecLock('DXL',.F.)
		DXL->DXL_OK := IIf(lMark, oMarkDXL:Mark(), "  ")
		nRecno := DXL->(Recno())
	DXL->(MsUnLock())
	
	UpCount(oTotA610)
	//DXL->(dbGoTo(nRecno))
	oMarkDXL:Refresh()	
Return .T.

/*/{Protheus.doc} upCount
//Função para atualizar contador
@author bruna.rocio
@since 04/08/2016
@version undefined
@param oTotA610, object, descricao
@type function
/*/
Static Function upCount(oTotA610)
	Local aArea := GetArea()
	Local nSoma := 0
				
	DXL->(dbGoTop())
	While .Not. DXL->( Eof() )
		
		If oMarkDXL:IsMark()
			nSoma += (DXL->DXL_PSLIQU - DXL->DXL_PSESTI)		
		EndIf
		DXL->(dbSkip())
	EndDo
		
	nTotA610 := nSoma
	oTotA610:Refresh()
	RestArea(aArea)
Return .T.


/*/{Protheus.doc} AGRCriaTab
//Cria estrutura da tabela
@author bruna.rocio
@since 29/07/2016
@version undefined
@param aArrStr, array, descricao
@type function
/*/
Static Function AGRCriaTab(aArrStr)

	Local cFileTab  := CriaTrab(aArrStr[1]) // Cria o arquivo físico da tabela temporária com base na estrutura
	Local cAliasTab := GetNextAlias()	    // Obtem o alias para a tabela temporária
	Local aAlfa     := {"A","B","C","D","E","F","G","H","I","J","K","L","M","N","O","P","Q","R","S","T","U","V","W","X","Y","Z"}
	Local nI        := 0
	
	// Disponibiliza a tabela temporária para uso pelo programa
	dbUseArea(.T.,,cFileTab,(cAliasTab),.F.)
	
	// Cria o arquivo de indice para a tabela temporaria
	For nI := 1 to len(aArrStr[2])
		IndRegua(cAliasTab, Left(cFileTab,7) + aAlfa[nI], aArrStr[2,nI],,, STR0039) //"Selecionando Registros..."
	Next nI
	dbClearIndex()
	For nI := 1 to len(aArrStr[2])
		dbSetIndex(Left(cFileTab,7) + aAlfa[nI] + OrdBagExt())
	Next nI

Return cAliasTab


/*/{Protheus.doc} AGRFilNota
//Filtro para criação/atualização da tabela temporaria de notas
@author bruna.rocio
@since 01/08/2016
@version undefined
@type function
/*/
Static Function AGRFilNota() 
	Local aArea    := GetArea()
	Local cAliNota := GetNextAlias()
	
	fZapTRB( cAliasNF )
	
	BeginSql Alias cAliNota
		Select '' AS OK, DXB_FILIAL, DXB_EMISSA, DXB_DOCNF,
		     DXB_SERIE, DXB_SAFRA, DXB_NUMPED,
		     SUM(DXB_QUANT) AS DXB_QUANT FROM  %Table:DXB% DXB
		     WHERE DXB.%notDel%
		       AND DXB.DXB_FILIAL = %xFilial:DXB%
		       AND DXB.DXB_ROTINA = 'AGRA610'
		GROUP BY DXB_FILIAL, DXB_EMISSA, DXB.DXB_DOCNF, DXB.DXB_SERIE, DXB_SAFRA, DXB_NUMPED        
	EndSql
	
	DbselectArea( cAliNota )
	DbGoTop()
	While ( cAliNota )->( !Eof() )
	
		RecLock(cAliasNF, .T.)
			(cAliasNF)->DXB_FILIAL = (cAliNota)->DXB_FILIAL
			(cAliasNF)->DXB_EMISSA = StoD((cAliNota)->DXB_EMISSA)
			(cAliasNF)->DXB_DOCNF  = (cAliNota)->DXB_DOCNF
			(cAliasNF)->DXB_SERIE  = (cAliNota)->DXB_SERIE
			(cAliasNF)->DXB_CLIENT = Posicione("SC5", 1,xFilial('SC5')+(cAliNota)->DXB_NUMPED,"C5_CLIENTE")
			(cAliasNF)->DXB_LJCLI  = Posicione("SC5", 1,xFilial('SC5')+(cAliNota)->DXB_NUMPED,"C5_LOJACLI")
			(cAliasNF)->DXB_NOMCLT = Posicione("SA1", 1,xFilial('SA1')+(cAliasNF)->DXB_CLIENT+(cAliasNF)->DXB_LJCLI,"A1_NOME")
			(cAliasNF)->DXB_SAFRA  = (cAliNota)->DXB_SAFRA
			(cAliasNF)->DXB_NUMPED = (cAliNota)->DXB_NUMPED
			(cAliasNF)->DXB_QUANT  = (cAliNota)->DXB_QUANT		
		(cAliasNF)->(MsUnlock())
	
		(cAliNota)->(dbSkip())
	EndDo
	
	RestArea(aArea)
Return 


/*/{Protheus.doc} fZapTRB
//TODO Descrição auto-gerada.
@author bruna.rocio
@since 01/08/2016
@version undefined
@param pcAliasTRB, , descricao
@type function
/*/
Static Function fZapTRB( pcAliasTRB )
	Local aAreaAtu	 	:= GetArea()
	
	If Select( pcAliasTRB ) > 0
		DbSelectArea( pcAliasTRB )
		Zap
	Endif
	
	RestArea( aAreaAtu )
Return( NIL )


/*/{Protheus.doc} FilterMark
//Monta filtro para o mark browse
@author bruna.rocio
@since 06/07/2016
@version undefined
@param lEstorno, logical, descricao
@type function
/*/
Static Function FilterMark(cUNB)
	Local cQuery := ""

	If Empty(cUNB)
		cQuery := "DXL_FILIAL ='" + xFilial('DXL') + "' .AND. DXL_PSLIQU > 0 .AND. DXL_PSLIQU <> DXL_PSESTI .AND. DXL_COMPL <> '1' "
	Else
		cQuery := "DXL_FILIAL ='" + xFilial('DXL') + "' .AND. DXL_PSLIQU > 0 .AND. DXL_PSLIQU <> DXL_PSESTI .AND. DXL_COMPL <> '1'  .AND. DXL_CODUNB = '" + cUNB + "' "
	Endif
	
Return(cQuery) 


/*/{Protheus.doc} A610Filter
//Função do botão filtrar
@author bruna.rocio
@since 06/07/2016
@version undefined
@type function
/*/
Static Function A610Filter(lEstorno,cUNB)
	
	If lEstorno
		oPnCompl:lVisible := .f.
		oPnNota:lVisible  := .t.
		If Type("oMarkDXB") <> "U"
			oMarkDXB:Refresh()
		EndIf
	Else
		oPnNota:lVisible  := .f.
		oPnCompl:lVisible := .t.
		If Type("oMarkDXL") <> "U"
			oMarkDXL:SetFilterDefault(FilterMark(cUNB))
			oMarkDXL:Refresh()
		EndIf
	Endif	
		
Return .t.

/*/{Protheus.doc} A610PROCESS
//Função para chamado da função de complemento ou de estorno
@author bruna.rocio
@since 06/07/2016
@version undefined
@param lEstorno -> Indica se deve processar o estorno ou a geração de complemento
@type function
/*/
Function A610PROCESS(lEstorno)	
	Local aArea  := GetArea()
	Local lRet   := .T.
	Local cCTR   := ""
	Local cProd  := ""
	Local aNotas := {}
	Local nX     := 0
	
	Private lMsErroAuto := .f.
	
	If !ValidCheck(lEstorno)
		Help('',1,STR0006,,STR0027,1) //"ATENCAO"###"Nenhum registro selecionado. Por favor, selecione ao menos um registro para dar continuidade ao processo."
		lRet := .F.
	Else
		If lEstorno
			
			oMarkDXL:SetFilterDefault(Nil)
			
			aNotas := GetNotas()
		
			If Len(aNotas) > 0
				For nX := 1 to Len(aNotas)
					MsAguarde({||lRet := A610ESTORN(aNotas[nX,1],aNotas[nX,2])},STR0028,STR0040)
				Next nX
			Endif
			
			oMarkDXL:SetFilterDefault(FilterMark(Nil))			
			If lRet
				If Type("oMarkDXB") <> "U"
					AGRFilNota()
					oMarkDXB:SetAlias(cAliasNF)
					oMarkDXB:GoTop(.T.)
					oMarkDXL:GoTop(.T.)
					oMarkDXB:Refresh()
					oMarkDXL:Refresh()
				EndIf
			End
		Else
			cProd := GetProd()
			cCTR := A610BCtr(cProd)
			
			If Empty(cCTR)
				Help('',1,STR0006,,STR0041,1) //"ATENCAO"###"Contrato informado inválido. Favor selecionar um contrato válido."
				lRet := .F.
			Else
				MsAguarde({||lRet := lRet := AGR610COMPL(cCTR)},STR0028,STR0042)//"ATENCAO"###"Complemento de Fardão..."
				
				If Type("oMarkDXL") <> "U"
					AGRFilNota()
					oMarkDXB:SetAlias(cAliasNF)
					oMarkDXB:Refresh()
					oMarkDXL:Refresh()
				EndIf
			Endif	
		Endif
	Endif	
	
	If Type("oMarkDXL") <> "U"
		oMarkDXL:Refresh()
	EndIf
	
	If Type("oMarkDXB") <> "U"
		oMarkDXB:Refresh()
	EndIf
	
	RestArea(aArea)
Return lRet


/*/{Protheus.doc} GetNotas
//Busca as notas que deverão ser estornadas
@author bruna.rocio
@since 28/07/2016
@version undefined
@type function
/*/
Static Function GetNotas()
	Local aNotas := {}
	
	(cAliasNF)->(dbGoTop())
	While .Not. (cAliasNF)->( Eof() )
		
		If oMarkDXB:IsMark()
			aAdd(aNotas,{(cAliasNF)->DXB_DOCNF,(cAliasNF)->DXB_SERIE})
		Endif
		(cAliasNF)->(dbSkip())
	EndDo	

Return aNotas

/*/{Protheus.doc} GetProd
//Retorna produto para filtrar os contratos
@author bruna.rocio
@since 27/07/2016
@version undefined
@type function
/*/
Static Function GetProd() 
	Local cProd := ""
	
	DXL->(dbGoTop())
	While .Not. DXL->( Eof() )
		
		If oMarkDXL:IsMark()
			cProd  := DXL->DXL_CODPRO
			Exit
		EndIf
		DXL->(dbSkip())
	EndDo

Return cProd


/*/{Protheus.doc} ValidCheck
//Verifica se há algum registro marcado
@author bruna.rocio
@since 25/07/2016
@version undefined
@type function
/*/
Static Function ValidCheck(lEstorno)
	Local aArea := GetArea()
	Local lRet  := .F.
	
	If lEstorno
		(cAliasNF)->(dbGoTop())
		While (cAliasNF)->(!Eof())
			If oMarkDXB:IsMark()
				lRet := .T.
				Exit
			Endif
			(cAliasNF)->(dbSkip())
		EndDo
	Else
		DXL->(dbGoTop())
		While DXL->(!Eof())
			If oMarkDXL:IsMark()
				lRet := .T.
				Exit
			Endif
			DXL->(dbSkip())
		EndDo
	Endif	

	RestArea(aArea)
Return lRet


/*/{Protheus.doc} A610ESTORN
//Função agrupadora do processo de estorno dos complementos
@author bruna.rocio
@since 14/07/2016
@version undefined
@type function
/*/
Function A610ESTORN(cNF, cSerie)
	Local aArea   := GetArea()
	Local lRet    := .T.
	Local cNumPed := ""
	Local oMdDXL  := FwLoadModel('AGRA601')
	Local oMdDXB  := FwLoadModel('AGRA605')
		
	Begin Transaction
		dbSelectArea('DXB')
		dbSetOrder(3)
		If dbSeek(xFilial('DXB')+cNF+cSerie)
			While DXB->(!Eof())           .And. ;
				  DXB->DXB_DOCNF = cNF    .And. ;
				  DXB->DXB_SERIE = cSerie
				If !Empty(DXB->DXB_NUMPED)
							
					dbSelectArea('SF2')
					dbSetOrder(1)
					If dbSeek(xFilial('SF2')+DXB->DXB_DOCNF+DXB->DXB_SERIE)			
						//Deleta o documento fiscal do complemento 			
						MsAguarde({||lRet := AGRDLDOCFIS(DXB->DXB_DOCNF,DXB->DXB_SERIE)},STR0028,STR0043) //"ATENCAO"###"Busca do Documento Fiscal"
					Endif	
									
					If lRet 
						dbSelectArea('SC5')
						dbSetOrder(1)
						If dbSeek(xFilial('SC5')+DXB->DXB_NUMPED)
							//Delete o pedido do complemento
							MsAguarde({||lRet := AGRDLPDVEN(DXB->DXB_NUMPED)},STR0028,STR0044) //"ATENCAO"###"Busca do Pedido de Venda" 
						Endif	
																	
						If lRet
						
							SetFunName := "AGRA601"
							//Estorna o apontamento de produção
							MsAguarde({||lRet := AGR601REOP( DXB->DXB_OP, DXB->DXB_CODPRO, DXB->DXB_DOC, .F. )},STR0028,STR0045)//"ATENCAO"###"Estorno do Apontamento de Produção"
							SetFunName := "AGRA610"
							If lRet
								DXL->(dbSelectArea('DXL'))
								DXL->(dbSetOrder(1))
								If DXL->(dbSeek(xFilial('DXL')+;
								         PADR(DXB->DXB_FARDAO,TamSX3('DXL_CODIGO')[1],' ')+;
								         PADR(DXB->DXB_SAFRA, TamSX3('DXL_SAFRA')[1], ' ')+;
								         PADR(DXB->DXB_PRDTOR,TamSX3('DXL_PRDTOR')[1],' ')+;
								         PADR(DXB->DXB_LJPRO,TamSX3('DXL_LJPRO')[1], ' ')+;
								         PADR(DXB->DXB_FAZ,TamSX3('DXL_FAZ')[1],' ')))
									SetFunName("AGRA610")
									//Atualiza o fardão
									lRet := UpdateDXL(oMdDXL, '2') // Complemento Estornado								
								Endif
														
								If lRet
									oMdDXB:SetOperation(5)	
									
									oMdDXB:Activate()
								    If (lRet := oMdDXB:VldData())
								    	oMdDXB:CommitData()
								    Else
								      	oMdDXB:SetErrorMessage( , , , , , oMdDXB:GetErrorMessage()[6]) 
								    End
								    oMdDXB:DeActivate()
								Else	
									DisarmTrans()
								Endif
							Else
								DisarmTrans()
							Endif	
						Else
							DisarmTrans()
						Endif
					Else
						DisarmTrans()
					Endif
				Else
					DisarmTrans()
				Endif
				DXB->(dbSkip())
			EndDo	
		Endif
	End Transaction

	RestArea(aArea)
Return lRet


/*/{Protheus.doc} GetACompl
//Busca os registros a serem complementados
@author bruna.rocio
@since 07/07/2016
@version undefined
@param aCompl, array, Array com os itens que precisam de complemento
@param cLocal, characters, local do produto do complemento
@param cProd, characters, produto do complemento
@type function
/*/
Static Function GetACompl(aCompl, cLocal, cProd, aPedidos)
	Local nQtdOP    := 0
	Local nX, nCont := 0
	Local cTM       := SuperGetMV('MV_AGRTMPR',.F.,'')
	Local nSoma     := 0
		
	DXL->(dbGoTop())
	While .Not. DXL->( Eof() )
		
		If oMarkDXL:IsMark()
						
			DXB->(dbSelectArea('DXB'))
			DXB->(dbSetOrder(2))
			If DXB->(dbSeek(xFilial('DXB')+DXL->DXL_CODIGO+DXL->DXL_SAFRA+"AGRA610"))
				
				If Ascan(aPedidos,{ |x| x[1] == DXB->DXB_NUMPED}) == 0 
					aAdd(aPedidos,{DXB->DXB_NUMPED})
				Endif
				
				cLocal := DXL->DXL_LOCAL
				cProd  := DXL->DXL_CODPRO
				
				aAdd(aCompl, { DXL->DXL_CODPRO     ,;                                        //Produto 
					 	  	   Posicione('SB1',1,xFilial('SB1')+DXL->DXL_CODPRO,"B1_DESC"),; //Descricao
					 	  	   Posicione('SB1',1,xFilial('SB1')+DXL->DXL_CODPRO,"B1_UM"),;   //UM
					 	  	   (DXL->DXL_PSLIQU - DXL->DXL_PSESTI) ,; //Quantidade
					 	  	   DXL->DXL_LOCAL ,; //Local
					 	  	   cTM            ,; //TM
					 	  	   DXL->DXL_SAFRA ,; //SAFRA
					 	  	   DXL->DXL_CODIGO,; //FARDÃO  
					 	  	   DXB->DXB_DOC   ,; //DOC
					 	  	   DXB->DXB_OP    ,; //OP
					 	  	   DXB->DXB_NUMPED,; //Pedido
					 	  	   DXB->DXB_PRDTOR,;
					 	  	   DXB->DXB_LJPRO ,;
					 	  	   DXB->DXB_FAZ })
				
			Else
				cLocal := DXL->DXL_LOCAL
				cProd  := DXL->DXL_CODPRO
				nQtdOP += DXL->DXL_PSLIQU - DXL->DXL_PSESTI
				nCont++
				
				aAdd(aCompl, { DXL->DXL_CODPRO     ,;                                        //Produto 
					 	  	   Posicione('SB1',1,xFilial('SB1')+DXL->DXL_CODPRO,"B1_DESC"),; //Descricao
					 	  	   Posicione('SB1',1,xFilial('SB1')+DXL->DXL_CODPRO,"B1_UM"),;   //UM
					 	  	   (DXL->DXL_PSLIQU - DXL->DXL_PSESTI) ,; //Quantidade
					 	  	   DXL->DXL_LOCAL ,;   //Local
					 	  	   cTM            ,;   //TM
					 	  	   DXL->DXL_SAFRA ,;   //SAFRA
					 	  	   DXL->DXL_CODIGO,;   //FARDÃO  
					 	  	   ""             ,;   //DOC
					 	  	   ""             ,;   //OP
					 	  	   ""             ,;               //Pedidos
					 	  	   DXL->DXL_PRDTOR,;
					 	  	   DXL->DXL_LJPRO ,;
					 	  	   DXL->DXL_FAZ})
			Endif	 	  	   
				 	  	    
		EndIf
		DXL->(dbSkip())
	EndDo
	
	If Len(aCompl) > 0
		For nX := 1 to Len(aCompl)
			If Empty(aCompl[nX,11])
				aCompl[nX,4] := Round(nQtdOP / nCont, 2)
				nSoma        += aCompl[nX,4]
			Endif 
		Next nX
	Endif
	
	nQtdOP := nSoma	
	
Return nQtdOP


/*/{Protheus.doc} AGR610COMPL
// Geração de complemento de produto
@author bruna.rocio
@since 05/07/2016
@version undefined
@type function
/*/
Function AGR610COMPL(cCTR)
	Local aArea         := GetArea()
	Local cNumOP        := ""
	Local aCompl        := {}
	Local aPedidos      := {}
	Local cNumDoc       := ""
	Local cNumPed       := ""
	Local lRet          := .t.
	Local nx            := 0
	Local cLocal, cProd := ""
	Local nQtdOP        := 0
	Local oMdDXL        := FwLoadModel('AGRA601')
	
	//Variaveis privadas utilizadas nas rotinas MATA	
	Private lTransf     := .f.
	Private lLiber      := .t.
	Private lSugere     := .f.
	Private bFiltraBrw  := {|| Nil}
	
	nQtdOP := GetACompl(@aCompl, @cLocal, @cProd, @aPedidos) //Busca os fardões a serem complementados
	
	Begin Transaction
		If ExistBlock('AG610OPR')
			cNumOP := ExecBlock('AG610OPR',.F.,.F.,)
		elseif !Empty(cDXL_OP)
			cNumOP := cDXL_OP
		else
			cNumOP := A601GERAOP( cProd, cLocal, nQtdOP ) //Gera a ordem de produção para o complemento dos fardões
		EndIf		
		
		//****************************************************				 	  
		// IMPORTANTE: o valor complementado para cada fardão
		//             é uma média aritmética entre todos os
		//             fardões selecionados para serem 
		//             complementados na execução corrente
		//****************************************************	  
		For nx := 1 to Len(aCompl)		
		 	If Empty(aCompl[nX,11])  
				If lRet	 	  
				
					MsAguarde({|| lRet := A620APROD(aCompl[nx], cNumOP, @cNumDoc)},STR0014,STR0046) //"Aguarde..."###"Efetuando apontamento de produção..."
							
					aCompl[nX,9]  := cNumDoc //Armazena número do documento do apontamento para criação da tabela de rastreio (DXB)
					aCompl[nX,10] := cNumOP  //Armazena número da ordem de produção para criação da tabela de rastreio (DXB)
					cNumDoc       := ""      //Limpa o número do documento que será único para cada apontamento	
				Else
					DisarmTrans()
				Endif
			Endif
		Next nX		 	  
		
		//Se a quantidade para a geração da Ordem for maior que zero
		If lRet .And. nQtdOP > 0 
			dbSelectArea('ADA')
			dbSetOrder(1)
			If dbSeek(xFilial('ADA')+cCTR)
				cNumPed := GetSXENum('SC5','C5_NUM')
				
				//Função para criação de pedido
				MsAguarde({|| lRet := AGRCRTPED(cNumPed, cCTR, ADA->ADA_CODCLI, ADA->ADA_LOJCLI, nQtdOP,;
				                      ADA->ADA_CONDPG, cProd, cLocal, /*cUM*/, /*cTES*/, /*nPVen*/), "AGRA610"},STR0014,STR0047) //"Aguarde..."###"Gerando pedido de venda..."
							
				If lRet
					aAdd(aPedidos,{cNumPed})
				
					//Atualiza contrato
					Ft400StatCt()
					
					If Len(aCompl) > 0
						For nx := 1 to Len(aCompl)				
							DXL->(dbSelectArea('DXL'))
							DXL->(dbSetOrder(1))
													
							If DXL->(dbSeek(xFilial('DXL')+PADR(aCompl[nX,8],TamSX3('DXL_CODIGO')[1],' ')+;
													   PADR(aCompl[nX,7],TamSX3('DXL_SAFRA')[1],' ')+;
													   PADR(aCompl[nX,12],TamSX3('DXL_PRDTOR')[1],' ')+;
													   PADR(aCompl[nX,13],TamSX3('DXL_LJPRO')[1],' ')+;
													   PADR(aCompl[nX,14],TamSX3('DXL_FAZ')[1],' ')))								
																
								If lRet
									SetFunName("AGRA610")
									
									DbSelectArea('DXL')
									RegToMemory('DXL',.f.,.f.)
												
									//Cria o registro de rastreabilidade							
									lRet := CreateDXB(cNumPed      ,; //Numero do pedido de venda
													  aCompl[nX,9] ,; //Numero do documento
													  aCompl[nX,6] ,; //TM
													  aCompl[nX,10],; //Ordem de Produção
													  aCompl[nX,4] )  //Quantidade
								Else
									DisarmTrans()
								Endif
							Else
								DisarmTrans()
							Endif
						Next nX	
					Endif					
					
					//Verifica se gera o estoque bloqueado
					If lRet
						Pergunte("MTALIB",.F.)
						//³ mv_par01 Ordem Processmento ?  Ped.+Item /Dt.Entrega+Ped.+Item         ³
						//³ mv_par02 Pedido de          ?                                          ³
						//³ mv_par03 Pedido ate         ?                                          ³
						//³ mv_par04 Cliente de         ?                                          ³
						//³ mv_par05 Cliente ate        ?                                          ³
						//³ mv_par06 Dta Entrega de     ?                                          ³
						//³ mv_par07 Dta Entrega ate    ?                                          ³
						//³ mv_par08 Liberar            ? Credito/Estoque Credito                  ³
						MV_PAR01 := 1
						MV_PAR02 := cNumPed  
						MV_PAR03 := cNumPed
						MV_PAR04 := ADA->ADA_CODCLI
						MV_PAR05 := ADA->ADA_CODCLI
						MV_PAR06 := dDatabase
						MV_PAR07 := dDatabase
						MV_PAR08 := 1
		
						//Cria a SC9 e Libera Estoque															
						MsAguarde({|| lRet := a440Proces(,,,@lRet)},STR0014,STR0048) //"Aguarde..."###"Liberando pedido de venda..."
					Endif
	
					If lRet
						//Verifica se gera o crédito bloqueado		
						If SuperGetMv("MV_BLOQUEI")
							//Avalia e Libera Crédito
							dbSelectArea("SC9")
							dbSetOrder(1)
							If dbSeek(xFilial("SC9")+cNumPed)
								If !(SC9->C9_BLCRED == "  " .And. SC9->C9_BLEST == "  ")
									//Função de Liberação de Crédito
									A450LibMan()
								Endif
							Endif	
						Endif					
					Else
						DisarmTrans()
					Endif					
				Else
					DisarmTrans()
				Endif
			Else
				DisarmTrans()		
			Endif									
		Endif	
	
	End Transaction	
	
	//Atualiza o numero do pedido no Array
	For nX := 1 to Len(aCompl)		
		 If Empty(aCompl[nX,11])
		 	aCompl[nX,11] := cNumPed		 	
		 Endif
	Next nX	 	   
			
	If lRet
		//Gera as notas com base nos pedidos
		If Len(aPedidos) > 0 
			For nX := 1 to Len(aPedidos)
				If lRet
					//Posiciona no Pedido
					SC5->(dbSelectArea("SC5"))
					SC5->(dbSetOrder(1))
					SC5->(dbSeek(xFilial('SC5')+aPedidos[nX,1]))
				
					//Emite NF			
					lRet:= AGREMTNF(aPedidos[nX,1], "AGRA610")
				Endif
			Next nX
		Endif
		
		//Atualização da DXL e DXB
		If lRet
			Begin Transaction
				If Len(aCompl) > 0
					For nx := 1 to Len(aCompl)				
						DXL->(dbSelectArea('DXL'))
						DXL->(dbSetOrder(1))
												
						If DXL->(dbSeek(xFilial('DXL')+PADR(aCompl[nX,8],TamSX3('DXL_CODIGO')[1],' ')+;
												   PADR(aCompl[nX,7],TamSX3('DXL_SAFRA')[1],' ')+;
												   PADR(aCompl[nX,12],TamSX3('DXL_PRDTOR')[1],' ')+;
												   PADR(aCompl[nX,13],TamSX3('DXL_LJPRO')[1],' ')+;
												   PADR(aCompl[nX,14],TamSX3('DXL_FAZ')[1],' ')))	
												   
							//Atualiza a DXL para marcar como complementado
							lRet := UpdateDXL(oMdDXL, '1') //Fardao complementado
							
							If lRet
								//Atualiza a DXB com a Série e NF
								lRet := UpdateDXB(aCompl[nX,11]) //Numero do pedido de venda									
							Else
								DisarmTrans()
							Endif
						Else
							DisarmTrans()
						Endif
						
					Next nX	
				Endif
			End Transaction
		Endif
	Endif
		
	RestArea(aArea)
Return lRet

/*/{Protheus.doc} UpdateDXB
//Função para inserção da NF na tabela de rastreabilidade DXB
@author bruna.rocio
@since 07/07/2016
@version undefined
@param cNumPed, characters, descricao
@type function
/*/
Static Function UpdateDXB(cNumPed)
	Local aArea  := GetArea()
	Local lRet   := .T.
	Local cNF, cSerie := ""
	
	DbSelectArea('SC5')
	DbSetOrder(1)
	If DbSeek(xFilial('SC5')+cNumPed)
		cNF    := SC5->C5_NOTA
		cSerie := SC5->C5_SERIE
	Endif

	//Grava a Nota Fiscal e Série
	lRet := AGR605GRVNF( DXL->DXL_CODIGO, DXL->DXL_SAFRA, cNF, cSerie, "AGRA610" )
		
	RestArea(aArea)
Return lRet

/*/{Protheus.doc} CreateDXB
//Função para criação da tabela de rastreabilidade DXB
@author bruna.rocio
@since 07/07/2016
@version undefined
@param cNumPed, characters, descricao
@param cNumDoc, characters, descricao
@param cTM, characters, descricao
@param cOP, characters, descricao
@type function
/*/
Static Function CreateDXB(cNumPed, cNumDoc, cTM, cOP, nQuant)
	Local aArea  := GetArea()
	Local lRet   := .T.
	Local cLocal, cProd, cNumSeq, cCF := ""
	
	DbSelectArea('SD3')
	DbSetOrder(2)
	If DbSeek(xFilial('SD3')+cNumDoc)
		cLocal  := SD3->D3_LOCAL
		cProd   := SD3->D3_COD
		cNumSeq := SD3->D3_NUMSEQ
		cCF     := SD3->D3_CF
	Endif
	
	lRet := AGR605GRVPD( cOP, cProd, cNumDoc, cLocal, cNumSeq, cCF, cTM, cNumPed, nQuant )
		
	RestArea(aArea)
Return lRet


/*/{Protheus.doc} UpdateDXL
//Atualização da tabela DXL - Fardão
@author bruna.rocio
@since 07/07/2016
@version undefined
@param oMdDXL, object, model da tabela DXL
@param cVlCompl, character, valor a ser atribuido ao campo DXL_COMPL (1 - Complementado, 2 - Estornado)
@type function
/*/
Static Function UpdateDXL(oMdDXL, cVlCompl)
	Local aArea := GetArea()
	Local lRet  := .T.

	oMdDXL:GetModel("DXLMASTER"):GetStruct():DeActivate()			
	If !(oMdDXL:GetModel("DXLMASTER"):HasField("DXL_OK"))
		oMdDXL:GetModel("DXLMASTER"):GetStruct():AddField(/*cTitulo*/'',;
		/*cTooltip*/'' ,;
		/*cIdField*/'DXL_OK',;
		/*cTipo*/'C',;
		/*nTamanho*/2,;
		/*nDecimal*/0,;
		/*bValid*/ ,;
		/*bWhen*/,;
		/*aValues*/,;
		/*lObrigat*/ .F.,;
		/*bInit*/ ,;
		/*lKey*/,;
		/*lNoUpd */,;
		/*lVirtual */ .F.)						
	endif
	If !(oMdDXL:GetModel("DXLMASTER"):HasField("DXL_COMPL"))
		oMdDXL:GetModel("DXLMASTER"):GetStruct():AddField(/*cTitulo*/'',;
		/*cTooltip*/'' ,;
		/*cIdField*/'DXL_COMPL',;
		/*cTipo*/TamSX3('DXL_COMPL')[3],;
		/*nTamanho*/TamSX3('DXL_COMPL')[1],;
		/*nDecimal*/TamSX3('DXL_COMPL')[2],;
		/*bValid*/ ,;
		/*bWhen*/,;
		/*aValues*/,;
		/*lObrigat*/ .F.,;
		/*bInit*/ ,;
		/*lKey*/,;
		/*lNoUpd */,;
		/*lVirtual */ .F.)						
	Endif
		
		
	//Seta operação do Fardão como alteração para encerrar o processo
	oMdDXL:SetOperation(MODEL_OPERATION_UPDATE) //Alteração
	//Se for possível ativar o modelo, continua
	If oMdDXL:Activate()
		oMdDXL:GetModel("DXLMASTER"):LoadValue('DXL_OK','')	
		oMdDXL:GetModel("DXLMASTER"):LoadValue('DXL_COMPL',cVlCompl)
									
		If (lRet := oMdDXL:VldData())
			oMdDXL:CommitData()								
		Else
			// Se foi retornado erro da validação do modelo
			// seta o retorno como false, mostra mensagem de erro
			// e interrompe o looping
			lRet := .F.
			oMdDXL:SetErrorMessage( , , , , , oMdDXL:GetErrorMessage()[6])							
		Endif
	Endif	

	//Desativa o modelo
	oMdDXL:DeActivate()	

	RestArea(aArea)
Return lRet

/*/{Protheus.doc} A610BCtr
//Tela para a seleção de contratos
@author bruna.rocio
@since 27/07/2016
@version undefined
@param cProduto, characters, descricao
@type function
/*/
Static Function A610BCtr(cProduto)
	Local aArea     := GetArea()
	Local aOrdem    := {AllTrim(RetTitle("ADA_NUMCTR")),AllTrim(RetTitle("ADA_EMISSA"))}
	Local aChave    := {"ADA_NUMCTR","ADA_EMISSA"}
	Local aPesq     := {{Space(Len(ADA->ADA_NUMCTR)),"@!"},{Ctod(""),"@!"}}
	Local aHeadTrb  := {}
	Local aStruTrb  := {}
	Local aSize     := MsAdvSize( .F. )
	Local aObjects  := {}
	Local aInfo     := {}
	Local aPosObj   := {}
	Local aNomInd   := {}
	Local aIndex    := {}
	Local cContrato := ""
	Local cAliasADA := "ADA"
	Local cAliasADB := "ADB"
	Local cAliasTrb := "FT400PV"
	Local cNomeTrb  := ""
	Local cQuery    := ""
	Local cCombo    := ""
	Local cTexto1   := ""
	Local cTexto2   := ""
	Local cReadVar  := ReadVar()
	Local nHandle   := GetFocus()
	Local nX        := 0
	Local nSldQtd   := 0
	Local nOpcA     := 0
	Local lQuery    := .F.
	Local lValido   := .T.
	Local xPesq     := ""
	Local bWhile1   := {|| .T.}
	Local bWhile2   := {|| .T.}
	Local oDlg
	Local oPanel
	Local oCombo
	Local oGet
	Local oGetDB
	Local aArqTemp := {}
	Local cArqTemp 
	
	// Obs: este array aRotina foi inserido apenas para permitir o
	// funcionamento das rotinas internas da MSGETDB
	If Type("aRotina") != "A"
		Private aRotina := { { "aRotina Falso", "AxInclui", 0 , 1} }
	Endif
		
	//***************************************************
	// Montagem do arquivo temporario dos itens do SD1  
	//***************************************************
	dbSelectArea("SX3")
	dbSetOrder(1)
	MsSeek("ADA")
	While !Eof() .And. SX3->X3_ARQUIVO == "ADA"
		If ( X3USO(SX3->X3_USADO) .And. cNivel >= SX3->X3_NIVEL .And.;
				SX3->X3_CONTEXT<>"V" .And.;
				SX3->X3_TIPO<>"M" )
			Aadd(aHeadTrb,{ TRIM(X3Titulo()),;
				SX3->X3_CAMPO,;
				SX3->X3_PICTURE,;
				SX3->X3_TAMANHO,;
				SX3->X3_DECIMAL,;
				SX3->X3_VALID,;
				SX3->X3_USADO,;
				SX3->X3_TIPO,;
				SX3->X3_ARQUIVO,;
				SX3->X3_CONTEXT,;
				SX3->X3_ORDEM })
			aadd(aStruTRB,{SX3->X3_CAMPO,SX3->X3_TIPO,SX3->X3_TAMANHO,SX3->X3_DECIMAL})
		EndIf
		dbSelectArea("SX3")
		dbSkip()
	EndDo
	
	//*****************************
	// Cria o arquivo temporario 
	//*****************************
	cNomeTrb := CriaTrab(aStruTRB,.T.)
	dbUseArea(.T.,__LocalDrive,cNomeTrb,cAliasTRB,.F.,.F.)
	dbSelectArea(cAliasTRB)
	For nX := 1 To Len(aChave)
		aadd(aNomInd,SubStr(cNomeTrb,1,7)+chr(64+nX))
		IndRegua(cAliasTRB,aNomInd[nX],aChave[nX])
	Next nX
	dbClearIndex()
	For nX := 1 To Len(aNomInd)
		dbSetIndex(aNomInd[nX])
	Next nX
	
	//**********************************************************************
	// Verificacao do aHeader atual  
	//**********************************************************************
	//**********************************************************************
	// Atualizacao do arquivo temporario com base nos itens do SD1         
	//**********************************************************************
	dbSelectArea("ADA")
	dbSetOrder(2)
	dbSelectArea("ADB")
	dbSetOrder(1)
	
	lQuery    := .T.
	cAliasADA := "F4PODER3_SQL"
	cAliasADB := "F4PODER3_SQL"

	cQuery := "SELECT ADA.R_E_C_N_O_ ADARECNO,ADA_FILIAL,ADB_FILIAL,ADB_NUMCTR,ADB_CODPRO,ADB_QUANT,ADB_QTDEMP "
	For nX := 1 To Len(aHeadTRB)
		cQuery += ","+aHeadTRB[nX][2]+" "
	Next nX
	cQuery += "FROM "+RetSqlName("ADA")+" ADA ,"
	cQuery += RetSqlName("ADB")+" ADB "
	cQuery += "WHERE ADA.ADA_FILIAL='"+xFilial("ADA")+"' AND "
	cQuery += "ADA.ADA_STATUS IN('B','C') AND "
	cQuery += "ADA.D_E_L_E_T_=' ' AND "
	cQuery += "ADB.ADB_FILIAL='"+xFilial("ADB")+"' AND "
	cQuery += "ADB.ADB_NUMCTR=ADA.ADA_NUMCTR AND "
	cQuery += "ADB.ADB_CODPRO='" + cProduto + "' AND "
	cQuery += "ADB.ADB_QUANT>ADB.ADB_QTDEMP AND "
	cQuery += "ADB.D_E_L_E_T_=' ' "
	
	cQuery += "ORDER BY "+SqlOrder(ADB->(IndexKey()))
	
	cQuery := ChangeQuery(cQuery)

	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasADA,.T.,.T.)

	For nX := 1 To Len(aStruTRB)
		If aStruTRB[nX][2] <> "C" .And. FieldPos(aStruTRB[nX][1])<>0
			TcSetField(cAliasADA,aStruTRB[nX][1],aStruTRB[nX][2],aStruTRB[nX][3],aStruTRB[nX][4])
		EndIf
	Next nX
	bWhile1 := {|| !Eof() .And. (cAliasADA)->ADA_FILIAL==xFilial("ADA") }
	bWhile2 := {|| !Eof() .And. (cAliasADB)->ADB_FILIAL==xFilial("ADB") .And. (cAliasADB)->ADB_NUMCTR==(cAliasADA)->ADA_NUMCTR .And. (cAliasADB)->ADB_CODPRO==cProduto }
		
	While Eval(bWhile1)
		If !lQuery
			If ADA->ADA_STATUS $ "B,C"
				lValido := .T.
				dbSelectArea("ADB")
				dbSetOrder(1)
				MsSeek(xFilial("ADB")+ADA->ADA_NUMCTR)
			Else
				lValido := .F.
			EndIf
		Else
			lValido := .T.
		EndIf
		While lValido .And. Eval(bWhile2)
			//*********************************************************
			// Atualiza o arquivo temporario com os dados do contrato 
			//*********************************************************
			dbSelectArea(cAliasTRB)
			dbSetOrder(1)
			If !MsSeek((cAliasADA)->ADA_NUMCTR)
				If (cAliasADB)->ADB_QUANT > (cAliasADB)->ADB_QTDEMP
					RecLock(cAliasTRB,.T.)
					For nX := 1 To Len(aStruTRB)
						If (cAliasADA)->(FieldPos(aStruTRB[nX][1]))<>0
							(cAliasTRB)->(FieldPut(nX,(cAliasADA)->(FieldGet(FieldPos(aStruTRB[nX][1])))))
						EndIf
					Next nX
					MsUnLock()
				EndIf
			EndIf
			dbSelectArea(cAliasADB)
			dbSkip()
		EndDo
		dbSelectArea(cAliasADA)
		dbSkip()
	EndDo
	If lQuery
		dbSelectArea(cAliasADA)
		dbCloseArea()
		dbSelectArea("ADA")
	EndIf
	dbSelectArea(cAliasTRB)
	dbSetOrder(1)
	dbGotop()	
	
	PRIVATE aHeader := aHeadTRB
	xPesq := aPesq[(cAliasTRB)->(IndexOrd())][1]
	
	//**************************************
	// Calcula as coordenadas da interface  
	//**************************************
	aSize[1] /= 1.5
	aSize[2] /= 1.5
	aSize[3] /= 1.5
	aSize[4] /= 1.3
	aSize[5] /= 1.5
	aSize[6] /= 1.3
	aSize[7] /= 1.5
	
	AAdd( aObjects, { 100, 020,.T.,.F.,.T.} )
	AAdd( aObjects, { 100, 060,.T.,.T.} )
	AAdd( aObjects, { 100, 020,.T.,.F.} )
	aInfo   := { aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ], 3, 3 }
	aPosObj := MsObjSize( aInfo, aObjects,.T.)
	
	//***************************
	// Interface com o usuario   
	//***************************
	If !(cAliasTRB)->(Eof())
		DEFINE MSDIALOG oDlg TITLE STR0049 FROM aSize[7],000 TO aSize[6],aSize[5] OF oMainWnd PIXEL //"Contrato"
		@ aPosObj[1,1],aPosObj[1,2] MSPANEL oPanel PROMPT "" SIZE aPosObj[1,3],aPosObj[1,4] OF oDlg CENTERED LOWERED
		@ aPosObj[3,1]+00,aPosObj[3,2]+00 SAY STR0050 PIXEL //"Pesquisar por:"
		@ aPosObj[3,1]+12,aPosObj[3,2]+00 SAY STR0051 PIXEL //"Localizar"
		@ aPosObj[3,1]+00,aPosObj[3,2]+40 MSCOMBOBOX oCombo VAR cCombo ITEMS aOrdem SIZE 100,044 OF oDlg PIXEL ;
			VALID ((cAliasTRB)->(dbSetOrder(oCombo:nAt)),(cAliasTRB)->(dbGotop()),xPesq := aPesq[(cAliasTRB)->(IndexOrd())][1],.T.)
		@ aPosObj[3,1]+12,aPosObj[3,2]+40 MSGET oGet VAR xPesq Of oDlg PICTURE aPesq[(cAliasTRB)->(IndexOrd())][2] PIXEL ;
			VALID ((cAliasTRB)->(MsSeek(Iif(ValType(xPesq)=="C",AllTrim(xPesq),xPesq),.T.)),.T.).And.IIf(oGetDb:obrowse:refresh()==NIL,.T.,.T.)
		oGetDb := MsGetDB():New(aPosObj[2,1],aPosObj[2,2],aPosObj[2,3],aPosObj[2,4],1,"Allwaystrue","allwaystrue","",.F., , ,.F., ,cAliasTRB)
		DEFINE SBUTTON FROM aPosObj[3,1]+000,aPosObj[3,4]-030 TYPE 1 ACTION (nOpcA := 1,oDlg:End()) ENABLE OF oDlg
		DEFINE SBUTTON FROM aPosObj[3,1]+012,aPosObj[3,4]-030 TYPE 2 ACTION (nOpcA := 0,oDlg:End()) ENABLE OF oDlg
		ACTIVATE MSDIALOG oDlg CENTERED
	Else
		Help(" ",1,"FT400NOCTR")
	EndIf
	If nOpcA == 1
		cContrato := (cAliasTRB)->ADA_NUMCTR
	EndIf
	
	//***********************************
	// Restaura a integridade da rotina
	//***********************************
	dbSelectArea(cAliasTRB)
	dbCloseArea()
	RestArea(aArea)
	SetFocus(nHandle)
Return(cContrato)


Static function addCampoGrid()
Local aColumns := {}

		Aadd( aColumns,FWBrwColumn():New())
		aColumns[Len(aColumns)]:SetData(&("{||(DXL_PSLIQU - DXL_PSESTI)}"))
		aColumns[Len(aColumns)]:SetType(TAMSX3("DXL_PSLIQU")[3])
		aColumns[Len(aColumns)]:SetID("DXL_DIFCOMP")
		aColumns[Len(aColumns)]:SetTitle("Complemento")
		aColumns[Len(aColumns)]:SetSize(TAMSX3("DXL_PSLIQU")[1])
		aColumns[Len(aColumns)]:SetDecimal(TAMSX3("DXL_PSLIQU")[2])
		aColumns[Len(aColumns)]:SetPicture(X3Picture("DXL_PSLIQU"))
		aColumns[Len(aColumns)]:SetAlign(CONTROL_ALIGN_RIGHT)
		aColumns[Len(aColumns)]:SetReadVar("(DXL->DXL_PSLIQU - DXL->DXL_PSESTI)")
return(aColumns)