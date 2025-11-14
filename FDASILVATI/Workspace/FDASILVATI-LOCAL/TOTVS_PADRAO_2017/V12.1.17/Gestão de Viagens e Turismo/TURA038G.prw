#INCLUDE 'TOTVS.CH'
#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'FWMVCDEF.CH'
#INCLUDE 'FILEIO.CH'

/*/{Protheus.doc} TURA038G
Função para tratamento da importação de Fatura Aérea padrão Gol
@author    Marcelo Cardoso Barbosa
@version   1.00
@since     11/08/2015
/*/

User Function TURA038G(cArquivo, cPath) 

	Local aMdViG6H     := {}
	Local oViewTu38	   := Nil
	Local oMdlTu38	   := Nil
	Private _nStopHere := 1
	Private cG6ITipoIt := "0"
	Private cNumLinGol := StrZero(1, TamSX3("G6I_NUMLIN")[1])
	Private cG6IItem   := StrZero(1, TamSX3("G6I_ITEM")[1])
	Private nTamCabec  := 10
	Private nAtuLin    := 1
	Private _cLinha    := ""
	Private _aCabec    := {}
	Private _aItem     := {}
	Private _aItens    := {}
	Private _aLinha    := {}
	Private _cFatura   := GetSXENum("G6H", "G6H_FATURA")
	Private _nItem     := 1
	Private _nTotFat   := 0
	Private _cReport   := " "
	Private _aG4SArea  := G4S->(GetArea())	
	Private _cLocali   := ""
	Private _cBilhet   := ""
	Private _dEmissa   := CToD("")
	Private cCiaAerea  := CiaArea()
	
	If MV_PAR01 == 2 .And. Empty(cCiaAerea)
		Help(" ",1,"Atenção",,"Por favor, selecione um fornecedor aéreo que possua o campo Abre IATA (G4S_ABIATA) preenchido corretamente." ,1,0)
		Return .F.
	EndIf
	
	If MV_PAR01 == 2 .And. Empty(MV_PAR06)
		Help(" ",1,"Atenção",,"Para o layout (Aéreo Localizado) é necessário informar a moeda nos parâmetros de importação." ,1,0)
		Return .F.
	EndIf		
	

	DBSelectArea("G6H")
	DBSetOrder(5) // G6H_FILIAL + G6H_ARQUIV
	If DBSeek(xFilial("G6H") + AllTrim(Upper(cArquivo)) ) .and. !Empty(AllTrim(cArquivo))
	
		Help( ,, 'Help',, "Não é possível importar o arquivo, pois já existe uma fatura gravada a partir de um arquivo com este nome: " + UPPER(cArquivo) , 1, 0 ) // Não é possível importar o arquivo, pois já existe uma fatura gravada a partir de um arquivo com este nome: 
	
		lRet       := .F.
		lTURA038OK := .F.
		
		RollBackSX8()
		
		Return
		
	EndIf
	
	DBSelectArea("G4S")
	DBSetOrder(1)
	If DBSeek(xFilial("G4S") + cFornec +	cLoja)
	
		_cReport := G4S->G4S_REPORT 
	
	EndIf 
	
	AAdd(_aCabec, {"G6H_FATURA", _cFatura, NIL })
	AAdd(_aCabec, {"G6H_TIPO",   IIf(nTipoImp == 2, "1", "2"), NIL })
	AAdd(_aCabec, {"G6H_LAYOUT", "4",     NIL })
	AAdd(_aCabec, {"G6H_FORNEC", cFornec, NIL })
	AAdd(_aCabec, {"G6H_LOJA",   cLoja,   NIL })
	AAdd(_aCabec, {"G6H_EFETIV", "2",   NIL })
	AAdd(_aCabec, {"G6H_DTIMP",  dDataBase,   NIL })
	AAdd(_aCabec, {"G6H_ARQUIV", Upper(cArquivo),   NIL })
	AAdd(_aCabec, {"G6H_REPORT", _cReport,   NIL })
	
	FT_FUse(cPath + cArquivo)
	
	While !FT_FEOF()
			  		
		_cLinha := Upper(AllTrim(FT_FReadLn()))
		_aLinha := STRTOKARR(_cLinha, ";")
		
		If nAtuLin <= nTamCabec .or. (IIf(Len(_aLinha) = 2, _aLinha[1] == "GERAÇÃO:", .F. ) )
		
			ProcCabec()
		
		Else
			
			ProcItens()
			
		EndIf
		
		FT_FSkip()
		
		nAtuLin += 1
		
	EndDo
	
	FT_FUse()
	
	AAdd(_aCabec, {"G6H_VALOR",  _nTotFat,   NIL })
	
	If !IsBlind()
		FwMsgRun(,{|| ImportGol( "G6H", "G6I", _aCabec, _aItens)},,"Aguarde... Realizando importação.")
		Ta038Refsh()
	Else
		ImportGol( "G6H", "G6I", _aCabec, _aItens)
	EndIf
Return

Static Function ProcCabec()

	Local cPeriodo := ""

	If Len(_aLinha) > 0

		Do Case
	
		Case AllTrim(_aLinha[1]) == "FATURA:"
		
			AAdd(_aCabec, {"G6H_FATFOR", _aLinha[2], NIL })
		
		Case AllTrim(_aLinha[1]) == "PERÍODO:"
			
			_cPeriodo := IIf(Val(SubsTr(AllTrim(_aLinha[2]),1,2)) > 15, "2", "1")

			AAdd(_aCabec, {"G6H_PERCID", CVALTOCHAR(MV_PAR07) , NIL })
			
			AAdd(_aCabec, {"G6H_PERIOD", CVALTOCHAR(MV_PAR08) , NIL })
			
			AAdd(_aCabec, {"G6H_MES", SubsTr(AllTrim(_aLinha[2]),4,2), NIL })
			
			AAdd(_aCabec, {"G6H_ANO", SubsTr(AllTrim(_aLinha[2]),7,4), NIL })
			
		Case AllTrim(_aLinha[1]) == "GERAÇÃO:"
			
			AAdd(_aCabec, {"G6H_EMISSA", CToD(AllTrim(_aLinha[2])), NIL })
			
		Case AllTrim(_aLinha[1]) == "VENCIMENTO:"
			
			AAdd(_aCabec, {"G6H_VENCTO", CToD(AllTrim(_aLinha[2])), NIL })
			
		EndCase

	EndIf

Return



Static Function ProcItens()

	Local cNumLin  := ""
	Local _nSinal  := 0
	Local _nTarAvi := 0
	Local _nTarCre := 0
	Local _nTarifa := 0
	Local _nTaxas  := 0
	Local _nTaxaDU := 0
	Local _nTxCCDU := 0
	Local _nVlrLiq := 0
	Local _aPula   := {}
		
	AAdd(_aPula, "SUB - TOTAL DOMÉSTICO")	
	AAdd(_aPula, "SEM MOVIMENTO")
	AAdd(_aPula, "SUB - TOTAL INTERNACIONAL")
	AAdd(_aPula, "TOTAL - A VISTA / A CRÉDITO")
	AAdd(_aPula, "ISS")	
	AAdd(_aPula, "INFORMATIVO: TOTAL SU")
	AAdd(_aPula, "FIM DO ARQUIVO")
	
	If Len(_aLinha) >= 1
	
		If AScan(_aPula, AllTrim(_aLinha[1])) <> 0
			
			cG6ITipoIt := "0"		
			
			Return
		
		EndIf 
	
	EndIf
	
	If Upper('Valor Líquido') == Upper(AllTrim(_aLinha[1]))
	
		_nTotFat := Val(StrTran(_aLinha[2], ",", "."))
		
		Return
	
	EndIf
	
	If Len(_aLinha) == 1 

		Do Case

		Case _aLinha[1] == "VENDAS DOMÉSTICAS"
		
			cG6ITipoIt := "1"
		
		Case _aLinha[1] == "VENDAS INTERNACIONAIS"
		
			cG6ITipoIt := "1"
			
		Case _aLinha[1] == "REEMBOLSOS"
			
			cG6ITipoIt := "3"
			
		EndCase

		Return

	Else

		_aItem := {}
	
		IF cG6ITipoIt > "0" 

			// Em comum
			cNumLin    := StrZero(nAtuLin, TamSX3("G6I_NUMLIN")[1])
			
			If nAtuLin == 230
				_nStopHere := 1
			EndIf
			
			If Len(_aLinha) > 2	
				AAdd(_aItem, {"G6I_FATURA", _cFatura, NIL})
				AAdd(_aItem, {"G6I_ITEM", StrZero(_nItem, TamSX3("G6I_ITEM")[1]), NIL})
				AAdd(_aItem, {"G6I_NUMLIN", cNumLin, NIL})
				AAdd(_aItem, {"G6I_NUMCIA",cCiaAerea, NIL})
				AAdd(_aItem, {"G6I_MOEDA", IIf(MV_PAR01==2,MV_PAR06,"BRL"), NIL})
				AAdd(_aItem, {"G6I_ACERTO",  "2", NIL})
				AAdd(_aItem, {"G6I_SITUAC",  "1", NIL})
			EndIf
			
			_nItem += 1

			// Apenas para Venda/Reembolso
			If Len(_aLinha) > 2	

				_nSinal    := IIf(cG6ITipoIt == "3", -1, 1)  
				_nTarAvi   := Val(StrTran(_aLinha[4], ",", ".")) * _nSinal
				_nTarCre   := Val(StrTran(_aLinha[5], ",", ".")) * _nSinal				    
				_nTarifa   := IIf(_nTarAvi == 0, _nTarCre, _nTarAvi)				
				_nTaxaDU   := Val(StrTran(_aLinha[7], ",", ".")) * -1 
				_nTaxas    := (Val(StrTran(_aLinha[6], ",", ".")) -_nTaxaDU) * _nSinal
				_nTxCCDU   := Val(StrTran(_aLinha[8], ",", "."))
				_nVlrLiq   := Val(StrTran(_aLinha[11], ",", ".")) 
				
				_cLocali   := _aLinha[1]
				_cBilhet   := _aLinha[2]
				_dEmissa   := CtoD(_aLinha[3])

				AAdd(_aItem, {"G6I_TIPOIT", cG6ITipoIt, NIL})
				AAdd(_aItem, {"G6I_LOCALI", _cLocali, NIL})
				//AAdd(_aItem, {"G6I_BILHET", _cBilhet, NIL})
				AAdd(_aItem, {"G6I_EMISSA", CtoD(_aLinha[3]), NIL})
				AAdd(_aItem, {"G6I_TARIFA", _nTarifa, NIL})				
				AAdd(_aItem, {"G6I_TAXAS",  _nTaxas , NIL}) 
				AAdd(_aItem, {"G6I_TAXADU",  _nTaxaDU, NIL})								
				AAdd(_aItem, {"G6I_VLRLIQ",  IIF( _nVlrLiq < 0,_nVlrLiq*-1, _nVlrLiq), NIL})
				
				If cG6ITipoIt == '1' //Venda				
					AAdd(_aItem, {"G6I_TPOPER",  IIF(AllTrim(_aLinha[12])=='INV', "1" ,"2"), NIL}) 
				Else					//Reembolso
					AAdd(_aItem, {"G6I_TPOPER",  '2', NIL})
				EndIF
				
				AAdd(_aItem, {"G6I_TPFOP",  IIF( AllTrim(_aLinha[12])=='INV', '1','2'), NIL})
				
				AAdd(_aItem, {"G6I_TXREE",  0, NIL})
				AAdd(_aItem, {"G6I_TXCCDU",  _nTxCCDU, NIL})
				//_nTotFat += _nVlrLiq
			
				AAdd(_aItens, _aItem) 
			// Apenas para taxas Gol
			Else
								
				_nSinal   := IIf(Val(StrTran(_aLinha[2], ",", ".")) < 0, -1, 1)	
				_nTaxaGol := Val(StrTran(_aLinha[2], ",", ".")) * _nSinal
				
				If !Empty(_nTaxaGol)
					If cG6ITipoIt == "1" 	//Venda
						_aItens[Len(_aItens)][12,2] += _nTaxaGol
					
					Else					//Reembolso
						If Upper(AllTrim(_aLinha[1])) $ 'OCPENALTY|XC|OCNOSHOW'
							_aItens[Len(_aItens)][17,2] += _nTaxaGol		//G6I_TXREE
						Else
							_aItens[Len(_aItens)][12,2] += _nTaxaGol		//G6I_TAXAS
						EndIf
					EndIf
				EndIf
					
			EndIf				
			
		EndIf
	
	EndIf

Return

Static Function ImportGol( cMaster, cDetail, aCpoMaster, aCpoDetail)

	Local oModel, oAux, oStruct
	Local nI := 0
	Local nJ := 0
	Local nPos := 0
	Local lRet := .T.
	Local aAux := {}
	Local aC := {}
	Local aH := {}
	Local nItErro := 0
	Local lAux := .T.

	DBSelectArea(cDetail)
	DBSetOrder(1)

	DBSelectArea(cMaster)
	DBSetOrder(1)

	// Aqui ocorre o instânciamento do modelo de dados (Model)
	// Neste exemplo instanciamos o modelo de dados do fonte COMP022_MVC
	// que é a rotina de manutenção de musicas
	oModel := FWLoadModel( 'TURA038' )

	// Temos que definir qual a operação deseja: 3 – Inclusão / 4 – Alteração / 5 - Exclusão
	oModel:SetOperation( 3 )

	// Antes de atribuirmos os valores dos campos temos que ativar o modelo
	oModel:Activate()

	// Instanciamos apenas a parte do modelo referente aos dados de cabeçalho
	oAux := oModel:GetModel( cMaster + 'MASTER' )

	// Obtemos a estrutura de dados do cabeçalho
	oStruct := oAux:GetStruct()
	aAux    := oStruct:GetFields()

	If lRet

		For nI := 1 To Len( aCpoMaster )

			// Verifica se os campos passados existem na estrutura do cabeçalho
			If ( nPos := aScan( aAux, { |x| AllTrim( x[3] ) == AllTrim(	aCpoMaster[nI][1] ) } ) ) > 0

				// É feita a atribuição do dado ao campo do Model do cabeçalho
				If !( lAux := oModel:SetValue( cMaster + 'MASTER', aCpoMaster[nI][1], aCpoMaster[nI][2] ) )
				
					// Caso a atribuição não possa ser feita, por algum motivo (validação, por exemplo)
					// o método SetValue retorna .F.
					lRet := .F.
					Exit
				
				EndIf
				
			EndIf
			
		Next
		
	EndIf

	If lRet
		
		// Instanciamos apenas a parte do modelo referente aos dados do item
		oAux := oModel:GetModel( cDetail + 'DETAIL' )
		
		// Obtemos a estrutura de dados do item
		oStruct := oAux:GetStruct()
		aAux := oStruct:GetFields()
		nItErro := 0
		
		For nI := 1 To Len( aCpoDetail )

			// Incluímos uma linha nova
			// ATENÇÃO: Os itens são criados em uma estrutura de grid (FORMGRID), 
			//portanto já é criada uma primeira linha
			//branco automaticamente, desta forma começamos a inserir novas
			//linhas a partir da 2ª vez
			If nI > 1

				// Incluímos uma nova linha de item
				If ( nItErro := oAux:AddLine() ) <> nI
					
					// Se por algum motivo o método AddLine() não consegue incluir a linha,
					// ele retorna a quantidade de linhas já
					// existem no grid. Se conseguir retorna a quantidade mais 1
					lRet := .F.
					Exit
					
				EndIf
			
			EndIf
			
			For nJ := 1 To Len( aCpoDetail[nI] )
				// Verifica se os campos passados existem na estrutura de item
				If ( nPos := aScan( aAux, { |x| AllTrim( x[3] ) == AllTrim(	aCpoDetail[nI][nJ][1] ) } ) ) > 0
				
					If !( lAux := oModel:SetValue( cDetail + 'DETAIL', aCpoDetail[nI][nJ][1], aCpoDetail[nI][nJ][2] ) )
						
						// Caso a atribuição não possa ser feita, por algum motivo (validação, por exemplo)
						// o método SetValue retorna .F.
						lRet := .F.
						nItErro := nI
						
						Exit
						
					EndIf
					
				EndIf
				
			Next
			
			If !lRet
			
				Exit
				
			EndIf
			
		Next
	
	EndIf
	
	If lRet

		// Faz-se a validação dos dados, note que diferentemente das tradicionais "rotinas automáticas"
		// neste momento os dados não são gravados, são somente validados.
		If ( lRet := oModel:VldData() )

			// Se os dados foram validados faz-se a gravação efetiva dos
			// dados (commit)
			oModel:CommitData()
			
			ConfirmSX8()
			
		EndIf

	EndIf
	
	If !lRet

		// Se os dados não foram validados obtemos a descrição do erro para gerar
		// LOG ou mensagem de aviso
		aErro := oModel:GetErrorMessage()
		
		RollBackSX8()
		
		// A estrutura do vetor com erro é:
		// [1] identificador (ID) do formulário de origem
		// [2] identificador (ID) do campo de origem
		// [3] identificador (ID) do formulário de erro
		// [4] identificador (ID) do campo de erro
		// [5] identificador (ID) do erro
		// [6] mensagem do erro
		// [7] mensagem da solução
		// [8] Valor atribuído
		// [9] Valor anterior
		
		AutoGrLog( "Id do formulário de origem:" + ' [' + AllToChar( aErro[1] ) + ']' )
		AutoGrLog( "Id do campo de origem: " + ' [' + AllToChar( aErro[2] ) + 	']' )
		AutoGrLog( "Id do formulário de erro: " + ' [' + AllToChar( aErro[3] ) + 	']' )
		AutoGrLog( "Id do campo de erro: " + ' [' + AllToChar( aErro[4] ) + 		']' )
		AutoGrLog( "Id do erro: " + ' [' + AllToChar( aErro[5] ) + 	']' )
		AutoGrLog( "Mensagem do erro: " + ' [' + AllToChar( aErro[6] ) + 		']' )
		AutoGrLog( "Mensagem da solução: " + ' [' + AllToChar( aErro[7] ) + 	']' )
		AutoGrLog( "Valor atribuído: " + ' [' + AllToChar( aErro[8] ) + 		']' )
		AutoGrLog( "Valor anterior: " + ' [' + AllToChar( aErro[9] ) + 		']' )
		
		If nItErro > 0
		
			AutoGrLog( "Erro no Item: " + ' [' + AllTrim( AllToChar( nItErro ) ) + ']' )
		
		EndIf
		
		MostraErro()
		
	EndIf
	
	// Desativamos o Model
	oModel:DeActivate()

Return lRet

/*/{Protheus.doc} CiaArea
Realiza a busca do codigo da companhia aérea
@author Enaldo Cardoso Junior
@since 04/05/2016
@version 1.0
/*/
Static Function CiaArea()

Local cCiaRet := ""

	cCiaRet := Posicione("G4S",1,xFilial("G4S")+MV_PAR04,"G4S_ABIATA")

Return cCiaRet



















