#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"                            	

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ JA204CFA ³ Autor ³ Alexandre B. Silva    ³ Data ³27/12/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Ponto de Entrada para complemento de cancelamento de fatura³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ JA204CFA()                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAJUR - Especifico PNA - JURA204                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/ 
User Function JA204CFA()

Local aArea    := GetArea()
Local aAreaNXA := NXA->(GetArea())
Local aAreaNVV := NVV->(GetArea())
Local aAreaNXB := NXB->(GetArea())
Local aAreaNT0 := NT0->(GetArea())
Local dDataEmi := CtoD("")
Local dDataVen := CtoD("")
Local aValConv := {}
Local nValorFT := 0

If NXA->NXA__PRFOR == '1' //Verifica se e originada de pro-forma


	If !Empty(NXA->NXA_CFTADC)
		NVV->(DbSetOrder(1))
		
		If NVV->(DbSeek(xFilial('NVV')+NXA->NXA_CFTADC))
		
			RecLock('NVV',.F.)
			NVV->NVV__PRCAN := '1'
			NVV->(MsUnLock())
		
		EndIf
	EndIf

	//Verifica motivo de cancelamento
	NSA->(DbSetOrder(1))
	
	If NSA->(DbSeek(xFilial('NSA')+NXA->NXA_CMOTCA)) .And. NSA->NSA__PRFOR == '1'	
		GeraAdi()
	EndIf

EndIf

DbSelectArea("NXG")
NXG->(dbSetOrder(2)) //NXG_FILIAL+NXG_CPREFT+NXG_CLIPG+NXG_LOJAPG
If (NXG->(DbSeek(xFilial("NXG")+ NXA->NXA_CPREFT + NXA->NXA_CLIPG + NXA->NXA_LOJPG + NXA->NXA_CFTADC + NXA->NXA_CFIXO)))

	dDataEmi := JurGetDados('NX0',1,xFilial('NX0')+NXA->NXA_CPREFT,'NX0_DTEMI')
	dDataVen := U_PNAPVENC( NXG->NXG_CCDPGT, dDataEmi, NXG->NXG_CMOE )

	RecLock("NXG", .F.)
	If !Empty( NXA->NXA__DDESC )
		NXG->NXG__DDESC	:= NXA->NXA__DDESC
	EndIf
	
	If !Empty(dDataVen)
		NXG->NXG__PVENC := dDataVen
	EndIf
	NXG->(MsUnLock())
	NXG->(DbCommit())
	
EndIf

//Faz o ajuste de valor de teto nos contratos da fatura
If NT0->(FieldPos('NT0__VLFAT')) > 0 .And. NXA->NXA_TIPO == 'FT' .And. NXA->NXA_SITUAC == '2' // Fatura cancelada
	NXB->( dbSetOrder(3) ) // NXB_FILIAL+NXB_CESCR+NXB_CFATUR+NXB_CCONTR
	If NXB->( DbSeek( xFilial("NXB") + NXA->NXA_CESCR + NXA->NXA_COD  ) )
		While ( NXB->(NXB_FILIAL+NXB_CESCR+NXB_CFATUR) == xFilial("NXB") + NXA->NXA_CESCR + NXA->NXA_COD )
			NT0->(DbSetOrder(1)) // NT0_FILIAL + NT0_COD
			If NT0->( DbSeek( xFilial("NT0") + NXB->NXB_CCONTR ) )
				If NXB->(FieldPos('NXB_VTAB')) > 0
					nValorFT :=  NXB->NXB_VLFATH - NXB->NXB_VTAB	
				Else
					nValorFT :=  NXB->NXB_VLFATH
				EndIf
				
				aValConv := JA201FConv(NT0->NT0_CMOE, NXA->NXA_CMOEDA, nValorFT, "8", NXA->NXA_DTEMI, NXA->NXA_CFILA,/*cpreft*/, /*cXfilial*/ , NXA->NXA_CESCR, NXA->NXA_COD) //rotina do produto padrão para fazer a conversão de moedas
				RecLock('NT0', .F.)
				NT0->NT0__VLFAT :=  NT0->NT0__VLFAT - aValConv[1] //Decrementa o valor faturado no contrato
				NT0->(MsUnlock())
			EndIf
			NXB->(DbSkip())
		EndDo
	EndIf
EndIf

NXB->(RestArea(aAreaNXB))
NT0->(RestArea(aAreaNT0))
NVV->(RestArea(aAreaNVV))
NXA->(RestArea(aAreaNXA))
RestArea(aArea)

Return Nil   

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GeraAdi  ³ Autor ³ Alexandre B. Silva    ³ Data ³25/08/2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Gera adiantamento de forma automatica apos o cancelamento  ³±±
±±³Descri‡…o ³ de fatura pro-forma                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ GeraAdi()                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAJUR - Especifico PNA                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function GeraAdi

Local aArea := GetArea()

//Variaveis para "execauto" do MVC
Local oModel
Local oAux
Local oStruct
Local nLoop   := 0
Local nPos    := 0
Local aAux    := {}
Local lRet    := .T.
Local aErr    := {}
//Dados para inclusao
Local aDados  := {	{ 'NWF_CCLIEN', Posicione('NXC',1,xFilial('NXC')+NXA->(NXA_CESCR+NXA_COD),'NXC_CCLIEN') }, ;
					{ 'NWF_CLOJA' , Posicione('NXC',1,xFilial('NXC')+NXA->(NXA_CESCR+NXA_COD),'NXC_CLOJA')  }, ;
					{ 'NWF_CCLIAD', Space(TamSX3('NWF_CCLIAD')[1]) },; //Primeiro deixa um campo em branco para cliente pagador, para nao ter problemas com validacao de loja (gatilho do NWF_CCLIEN)
					{ 'NWF_CCLIAD', If(!Empty(NXA->NXA_CLIPG),NXA->NXA_CLIPG,NXA->NXA_CCLIEN) }, ;
					{ 'NWF_CLOJAD', If(!Empty(NXA->NXA_LOJPG),NXA->NXA_LOJPG,NXA->NXA_CLOJA ) }, ; 
					{ 'NWF_CMOE'  , NXA->NXA_CMOEDA }, ;
					{ 'NWF_VALOR' , If(Val(NXA->NXA_CMOEDA) == 1,;
					                NXA->NXA_FATHMN + NXA->NXA_FATDMN + NXA->NXA_ACREMN - NXA->NXA_DESCMN - NXA->NXA_IRRF - NXA->NXA_PIS - NXA->NXA_COFINS - NXA->NXA_CSLL - NXA->NXA_INSS, ;
					                NXA->NXA_VLFATH + NXA->NXA_VLFATD + NXA->NXA_VLACRE - NXA->NXA_VLDESC - NXA->NXA_IRRF - NXA->NXA_PIS - NXA->NXA_COFINS - NXA->NXA_CSLL - NXA->NXA_INSS) }, ;
					{ 'NWF_HIST'  , 'Adto.Pró-Forma ' + NXA->NXA_COD  }, ;
					{ 'NWF_BANCO' , NXA->NXA_CBANCO }, ;
					{ 'NWF_AGENCI', NXA->NXA_CAGENC }, ;
					{ 'NWF_CONTA' , NXA->NXA_CCONTA }, ;
					{ 'NWF__FATPF', NXA->NXA_COD    }, ;
					{ 'NWF_VENCTO', dDataBase /*NXA->NXA_DTVENC*/ }, ;
					{ 'NWF_TPADI' , If(NXA->NXA_FATHMN > 0 .And. NXA->NXA_FATDMN > 0,'3',If(NXA->NXA_FATHMN > 0,'2','1')) }, ; 
					{ 'NWF_CCASO' , Posicione('NXC',1,xFilial('NXC')+NXA->(NXA_CESCR+NXA_COD),'NXC_CCASO') } }

//Controle de erros
lRet := .T.

//Instanciamento do modelo de dados
oModel := FWLoadModel( 'JURA069' )

//Definicao da operacao (inclusao)
oModel:SetOperation( 3 )

//Tem que ativar o modelo antes de atribuir os valores
oModel:Activate()

//Instanciamento apenas referente aos dados
oAux    := oModel:GetModel( 'NWFMASTER' )

oStruct := oAux:GetStruct()
aAux	:= oStruct:GetFields()

//Carga dos valores
For nLoop := 1 To Len(aDados)

	// Verifica se os campos passados existem na estrutura do modelo
	If ( nPos := aScan( aAux, { |x| AllTrim( x[3] ) ==  AllTrim( aDados[nLoop][1] ) } ) ) > 0
	
		// Atribuicao do dado ao campo do Model -- SetValue ativa as validacoes, enquanto LoadValue "chumba" as informacoes sem validar
		If !( lAux := oModel:SetValue( 'NWFMASTER', aDados[nLoop][1], aDados[nLoop][2] ) )
//				If !( lAux := oModel:LoadValue( 'NWFMASTER', aDados[nLoop][1], aDados[nLoop][2] ) )
			// Caso a atribuição não possa ser feita, por algum motivo (validação, por exemplo)
  			// o método SetValue retorna .F.
			lRet    := .F.
			Exit
			
		EndIf

	EndIf
			
Next nLoop
	
If lRet

	// Faz-se a validação dos dados, note que diferentemente das tradicionais "rotinas automáticas"
	// neste momento os dados não são gravados, são somente validados.
	If ( lRet := oModel:VldData() )

		// Se o dados foram validados faz-se a gravação efetiva dos dados (commit)
		oModel:CommitData()
		
	EndIf

EndIf

If !lRet
	// Se os dados não foram validados obtemos a descrição do erro para gerar LOG ou mensagem de aviso
	aErr   := oModel:GetErrorMessage()
	// A estrutura do vetor com erro é:
	//  [1] Id do formulário de origem
	//  [2] Id do campo de origem
	//  [3] Id do formulário de erro
	//  [4] Id do campo de erro
	//  [5] Id do erro
	//  [6] mensagem do erro
	//  [7] mensagem da solução
	//  [8] Valor atribuido
	//  [9] Valor anterior
	
	AutoGrLog( "Id do formulário de origem:" + ' [' + AllToChar( aErr[1]  ) + ']' )
	AutoGrLog( "Id do campo de origem:     " + ' [' + AllToChar( aErr[2]  ) + ']' )
	AutoGrLog( "Id do formulário de erro:  " + ' [' + AllToChar( aErr[3]  ) + ']' )
	AutoGrLog( "Id do campo de erro:       " + ' [' + AllToChar( aErr[4]  ) + ']' )
	AutoGrLog( "Id do erro:                " + ' [' + AllToChar( aErr[5]  ) + ']' )
	AutoGrLog( "Mensagem do erro:          " + ' [' + AllToChar( aErr[6]  ) + ']' )
	AutoGrLog( "Mensagem da solução:       " + ' [' + AllToChar( aErr[7]  ) + ']' )
	AutoGrLog( "Valor atribuido:           " + ' [' + AllToChar( aErr[8]  ) + ']' )
	AutoGrLog( "Valor anterior:            " + ' [' + AllToChar( aErr[9]  ) + ']' )
	
	MostraErro() 
	
EndIf

// Desativamos o Model 
oModel:DeActivate()

RestArea(aArea)

Return Nil


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ J204MCAN ³ Autor ³ Luciano P. Santos     ³ Data ³10/07/2013³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Pontos de Entrada para custumizar a tela de motivo de      ³±±
±±³Descri‡…o ³ cancelamento de fatura                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ J204MCAN()                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAJUR - Especifico PNA                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
User Function J204MCAN()
Local cQuery     := ''
Local cCodMot    := ''
Local nI         := 0
Local nAt        := 0
Local cTrab      := GetNextAlias()
Local aCampos    := {}
Local aStru      := {}
Local aAux       := {}
Local aCodMot    := {} 
Local cRotina    := 'MotEnc' 
Local oBrowse, oColumn, oDlg, oTela, oPnlBrw, oPnlRoda   
Local oBtnOk, oBtnCancel  

	cQuery += " SELECT NSA_COD, NSA_DESC "
	cQuery += "   FROM "+RetSqlName("NSA")  
	cQuery += "  WHERE NSA_FILIAL  = '"+xFilial("NSA")+"'"
	cQuery += "    AND D_E_L_E_T_  = ' '"

	Define MsDialog oDlg FROM 0, 0 To 400, 600 Title "Motivo de cancelamento de fatura" Pixel style DS_MODALFRAME   
	
	nAt := aScan(aCodMot, {|aX|  aX[1] == PadR( cRotina, 10 ) } )
	
	oTela     := FWFormContainer():New( oDlg )
	cIdBrowse := oTela:CreateHorizontalBox( 84 )
	cIdRodape := oTela:CreateHorizontalBox( 16 )
	oTela:Activate( oDlg, .F. )
	oPnlBrw   := oTela:GeTPanel( cIdBrowse )
	oPnlRoda  := oTela:GeTPanel( cIdRodape )
	
	If !Empty( cRotina )	
		If nAt == 0
			aAdd( aCodMot, { PadR( cRotina, 10 ) , cQuery, {} } )
		Else
			cQuery := aCodMot[nAt][2]
		EndIf	
	EndIf
  
	//-------------------------------------------------------------------
	// Define o Browse
	//-------------------------------------------------------------------
	Define FWBrowse oBrowse DATA QUERY ALIAS cTrab QUERY cQuery DOUBLECLICK {||cCodMot := AllTrim((cTrab)->(FieldGet(1))),oDlg:End()} NO LOCATE Of oPnlBrw
	
	If !Empty( cRotina )	
		If nAt == 0	
			aStru := ( cTrab )->( dbStruct())	
			For nI := 1 To Len( aStru )
				aAux    := {}
				aAdd( aAux, aStru[nI][1] )	
				If AvSX3( aStru[nI][1],, cTrab, .T. )
					aAdd( aAux, RetTitle( aStru[nI][1] ) )
					aAdd( aAux, AvSX3( aStru[nI][1], 6, cTrab ) )
				Else
					aAdd( aAux, aStru[nI][1] )
					aAdd( aAux, '' )
				EndIf	
				aAdd( aCampos, aAux )
			Next	
			If !Empty( cRotina )
				aCodMot[Len( aCodMot ) ][3] := aCampos
			EndIf
		Else
			aCampos := aClone( aCodMot[nAt][3] )
		EndIf	
	EndIf
	
	//-------------------------------------------------------------------
	// Adiciona as colunas do Browse
	//-------------------------------------------------------------------
	For nI := 1 To Len( aCampos )
		ADD COLUMN oColumn DATA &( ' { || ' + aCampos[nI][1] + ' } ' ) Title aCampos[nI][2]  PICTURE aCampos[nI][3] Of oBrowse
	Next	
	//-------------------------------------------------------------------
	// Ativação do Browse
	//-------------------------------------------------------------------
	Activate FWBrowse oBrowse              			                                                                                     
		                                                   
	//Botão Ok                                                   
	@ oPnlRoda:nTop + 05, oPnlRoda:nLeft + 221 Button oBtnOk  Prompt 'Ok' ;
	  Size 30 , 12 Of oPnlRoda Pixel Action ( cCodMot := AllTrim((cTrab)->(FieldGet(1))), oDlg:End()) 
	                                                       
	//Botão Cancelar
	@ oPnlRoda:nTop + 05, oPnlRoda:nLeft + 263 Button oBtnCancel Prompt 'Cancelar';
	  Size 30 , 12 Of oPnlRoda Pixel Action ( oDlg:End() ) 	
	If NXA->NXA__PRFOR == '1'
		oBtnCancel:Disable()
		oBtnCancel:Refresh()	
	EndIF
	
	
	//-------------------------------------------------------------------
	// Ativação do janela
	//-------------------------------------------------------------------
	Activate MsDialog oDlg Centered

Return cCodMot



