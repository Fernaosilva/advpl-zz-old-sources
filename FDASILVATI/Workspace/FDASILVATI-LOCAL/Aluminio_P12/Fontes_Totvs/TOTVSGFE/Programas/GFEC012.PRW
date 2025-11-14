#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'FWMVCDEF.CH'

//---------------------------------------------------------------------------------------------------
/*{Protheus.doc} GFEC012
Análise de Despesa de Transporte por Períodos
Generico

@sample
GFEC012()

@author Felipe M. / Alan Victor Lamb
@since 26/07/12
@version 1.0                                                                                      
*/
//------------------------------------------------------------------------------------------------  
Function GFEC012()      
	Local aStruct := {}, nCont 
	Private oBrowse, cAlias, aCampos
	
	AjustaSX1()
	
	//Array principal com os campos.. *fazer manutenção aqui*
	aCampos := {{""                ,"M0_OK"         ,"C",01,0, ""  },;
				{"Código Filial"   ,"M0_CODFIL"   	,"C",FWSizeFilial(),0, ""  },;
				{"Nome Filial"	 ,"M0_FILIAL"	    ,"C",25,0, "@!"},;
	            {"Nome Comercial"  ,"M0_NOMECOM"    ,"C",25,0, ""  },;
	            {"Cid. de Entrega" ,"M0_CIDENT"     ,"C",15,0, ""  },;
	            {"UF de Entrega"   ,"M0_ESTENT"     ,"C",2 ,0, ""  }}
	             
	For nCont := 2 to Len(aCampos)
		aADD(aStruct,{ aCampos[nCont][1],;
					   aCampos[nCont][2],;
					   aCampos[nCont][3],;
					   aCampos[nCont][4],;
					   aCampos[nCont][5],;
					   aCampos[nCont][6]} )
	Next nCont            
	
	cAlias := GFEC011TAB() // Cria a tabela
	GFEC011FIL(cAlias) // Carrega as filiais
				
	oBrowse := FWMarkBrowse():New()
	oBrowse:SetTemporary(.T.)
	oBrowse:SetAlias(cAlias)						    // Alias da tabela utilizada
	oBrowse:SetMenuDef("GFEC012")				        // Nome do fonte onde esta a função MenuDef
	oBrowse:SetDescription("Despesa de Transporte por Períodos")	// Descrição do browse   
	oBrowse:SetFieldMark("M0_OK")
	oBrowse:SetFields(aStruct)
	
	oBrowse:Activate()
	GFEDelTab(cAlias)
Return Nil 

//-------------------------------------------------------------------
Static Function MenuDef()
	Local aRotina := {}
	ADD OPTION aRotina TITLE "Previsto"  ACTION "GFEC012OPC(1)" OPERATION 2 ACCESS 0 
	ADD OPTION aRotina TITLE "Realizado" ACTION "GFEC012OPC(2)" OPERATION 4 ACCESS 0
Return aRotina

Function GFEC012OPC(nOpcao)
	Local aParam := {}, aFiliais := {}
	
	dbSelectArea(cAlias)
	dbGotop()
	While (cAlias)->(!Eof())
		If !Empty((cAlias)->M0_OK) 
	    	aADD( aFiliais, (cAlias)->M0_CODFIL )
		EndIf
		
		(cAlias)->(dbSkip())
	EndDo
	
	//Validação
	If Len(aFiliais) == 0
		Alert("É necessario escolher pelo menos uma filial")
		Return
	EndIf
	
	If !Pergunte("GFEC012")
		Return
	EndIf

	If Vazio(MV_PAR02)
		Help( ,, 'HELP',, "Data final não informada.", 1, 0,)
		Return Nil
	EndIf
	
	If !(MV_PAR03 > 0)
		Help( ,, 'HELP',, "Quantidade de períodos deve ser maior que 0.", 1, 0,)
		Return Nil
	EndIf

	aADD( aParam, aFiliais )
	aADD( aParam, MV_PAR01 ) //Tipo de Periodo
	aADD( aParam, MV_PAR02 ) //Data Final
	aADD( aParam, MV_PAR03 ) //Qtd de periodos
	aADD( aParam, MV_PAR06 ) //Grupo de Transp 
	aADD( aParam, MV_PAR04 ) //Transp de
	aADD( aParam, MV_PAR05 ) //Transp até
	
	If nOpcao == 1 // Previsto
		GFEC012A(aParam)
	ElseIf nOpcao == 2 // Realizado
		GFEC012B(aParam)
	EndIf
Return Nil

//--------------------------------------------------------------------
// Função de atualização de dicionário SX1 - Perguntas
// Remove os itens duplicados do pergunte GFEC012
//--------------------------------------------------------------------
Static Function AjustaSX1()
Local cGrupo := PadR('GFEC012',Len(SX1->X1_GRUPO))
Local aOrdem := {'1','2','3','4','5','6'}
Local nX     := 1

	SX1->(DbSetOrder(1)) // X1_GRUPO+X1_ORDEM
	// Identifica que o dicionário está incorreto
	If SX1->(DbSeek(cGrupo+'1')) .And. SX1->(DbSeek(cGrupo+'01'))
		For nX := 1 To Len(aOrdem)
			If SX1->(DbSeek(cGrupo+aOrdem[nX]))
				RecLock('SX1',.F.)
				SX1->(DbDelete())
				SX1->(MsUnlock())
			EndIf
		Next
	EndIf

Return