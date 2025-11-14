#Include "Protheus.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³CACMIA15  ³ Autor ³ Julio Cesar           ³ Data ³ 26/01/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Exibe Romaneios de Saida, para que o usuario possa          ³±±
±±³          ³seleciona-los.                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³CACMIA15()                             				      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³Template de Cooperativa de Graos							  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Descri‡…o ³ PLANO DE MELHORIA CONTINUA        ³Programa   CACMIA15.PRW ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ITEM PMC  ³ Responsavel              ³ Data       	|BOPS             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³      01  ³                          ³           	|                 ³±±
±±³      02  ³                          ³           	|                 ³±±
±±³      03  ³                          ³           	|                 ³±±
±±³      04  ³ Ricardo Berti            ³ 17/02/2006	| 093509          ³±±
±±³      05  ³                          ³           	|                 ³±±
±±³      06  ³                          ³           	|                 ³±±
±±³      07  ³                          ³           	|                 ³±±
±±³      08  ³                          ³           	|                 ³±±
±±³      09  ³                          ³           	|                 ³±±
±±³      10  ³ Ricardo Berti            ³ 17/02/2006	| 093509          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Template Function CACMIA15()

LOCAL _oDlg,oQual
LOCAL oOk := LoadBitmap( GetResources(), "LBOK")
LOCAL oNo := LoadBitmap( GetResources(), "LBNO")
LOCAL cVarQ      := "  "
LOCAL cCadastro  := "SELECAO DOS ROMANEIOS - Saída"
LOCAL aAreaAtu   := GetArea()
Local aAreaLBT   := {}
Local aAreaLEW   := {}
Local aAreaSA2   := {}
Local aAreaSF4   := {}
Local aAreaAux   := {}
Local nPosCod    := aScan(aHeader,{|x| Trim(x[2]) == "C6_PRODUTO"})
Local nPosQtde   := aScan(aHeader,{|x| Trim(x[2]) == "C6_QTDVEN"})
Local nPosCOpe   := aScan(aHeader,{|x| Trim(x[2]) == "C6_CF"})
Local nPosTES    := aScan(aHeader,{|x| Trim(x[2]) == "C6_TES"}) 
Local nPosVUni   := aScan(aHeader,{|x| Trim(x[2]) == "C6_PRCVEN"})
Local nPosTot    := aScan(aHeader,{|x| Trim(x[2]) == "C6_VALOR"})
Local nPrcCust   := 0
Local _TpMov     :=""
Local _TotQtd    := 0
Local _Produto   := Alltrim(&(ReadVar()))
Local _I         := 0
Local _Flag      := .F.
Local cQuery     := ""
Local _cCodRoman := ""
Local _sCodOp    := ""
Local nDec       := MsDecimais(1)
Local nOpc       := 1
Local lRet       := .T.
Local cTpProd    := Posicione("SB1", 1, xFilial("SB1") + _Produto, "B1_GRAO")
Local cDescrP    := Posicione("SB1", 1, xFilial("SB1") + _Produto, "B1_DESC")
Local cSegUM     := Posicione("SB1", 1, xFilial("SB1") + _Produto, "B1_SEGUM")
Local nFatConv   := Posicione("SB1", 1, xFilial("SB1") + _Produto, "B1_CONV")
Local nMoeda     := Posicione("SB1", 1, xFilial("SB1") + _Produto, "B1_MOEDA")
Local nPosRom    := 0
Local cValid     := ""
Local cRVarAnt   := ReadVar()
Local cProdBKP   := aCols[n][nPosCod]
Local lFixar     := .F.
Local lContinua	 := .T.

If HasTemplate("COL")  .And. ( Type("l310") == "U" .Or. !l310 ) .And. cTpProd$"1|3"  // Grao/Semente
                   
	// Seleciona os arquivos, para que a as areas sejam criadas, caso nao existam
	dbSelectArea("LBT")
	dbSelectArea("LEW")
	
	cQuery := "SELECT LBT_ROMANE, LBT_FORNEC, LBT_CLIENT, LBT_LOJA, LBT_PRODUT, LBT_DATA, LBT_QTDSAI, X5_DESCRI "
	cQuery += "FROM "+RetSqlName("LBT")+" LBT, " + RetSqlName("SX5") + " SX5 "
	cQuery += "WHERE (LBT.LBT_FILIAL = '" + xFilial("LBT") + "') AND "
	cQuery += "(LBT.LBT_PRODUT = '"+M->C6_PRODUTO+"') AND "
	
	If !(M->C5_TIPO $ "B|D")
		cQuery += "(LBT.LBT_CLIENT = '" + M->C5_CLIENTE + "' AND "
	Else
		cQuery += "(LBT.LBT_FORNEC = '" + M->C5_CLIENTE + "' AND "
	EndIf
	
	cQuery += "LBT.LBT_LOJA = '" + M->C5_LOJACLI + "') AND "                      
	cQuery += "LBT.LBT_PESO2 > 0 AND "
	cQuery += "(LBT.LBT_STATUS IN ('RS')) AND "
	cQuery += "(LBT.LBT_ROMANE NOT IN (SELECT LEW_ROMANE "
	cQuery += "FROM "+RetSqlName("LEW")+" LEW "
	cQuery += "WHERE LEW.LEW_FILIAL = '"+xFilial("LEW")+"' AND "
	
	If M->C5_TIPO == "N"
		cQuery += "LEW.LEW_CLIENT = '"+M->C5_CLIENTE+"' AND "
	Else
		cQuery += "LEW.LEW_FORNEC = '"+M->C5_CLIENTE+"' AND "
	EndIf
	
	cQuery += "LEW.LEW_LOJA = '"+M->C5_LOJACLI+"' AND "
	cQuery += "LEW.LEW_PRODUT = '"+M->C6_PRODUTO+"' AND "
	cQuery += "LEW.LEW_ROMANE = LBT.LBT_ROMANE AND "
	cQuery += "LEW.D_E_L_E_T_ <> '*')) AND "                                          
	cQuery += "(SX5.X5_TABELA = 'IO' AND "
	cQuery += "SX5.X5_CHAVE  = LBT.LBT_CODOP) AND "          
	cQuery += "LBT.D_E_L_E_T_<>'*' AND "
	cQuery += "SX5.D_E_L_E_T_<>'*' "
	cQuery += "ORDER BY  LBT_ROMANE "
	cQuery := ChangeQuery(cQuery)
	
	dbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), "QLBT", .F., .T.)
	TCSetField("QLBT", "LBT_QTDSAI"	, "N", TamSx3("LBT_QTDSAI")[1], TamSx3("LBT_QTDSAI")[2])	
	TCSetField("QLBT", "LBT_DATA"	, "D", 8, 0)	
	
	dbGoTop()
	If Eof() 
		If cTpProd$"1|3"
			lRet := MsgYesNo("O Produto é um Grão/Semente, porém não existe nenhum Romaneio de Saída para o mesmo. Deseja continuar a operação assim mesmo?")
		ElseIf Empty(cTpProd)
			lRet := MsgYesNo("Nao foi encontrado nenhum romaneio de saída para o produto. Para determinar se existe "+;
			         "a necessidade do romaneio, é necessário que o campo 'Grao ?' seja informado "+;
			         "no cadastro do produto. Deseja continuar a operação assim mesmo?")
		EndIf
		lContinua := .F.
		dbCloseArea()
	Endif
	
	If lContinua
	
		// Reinicializa o array __aRomaneio
		__aRomaneio := {}                 
		While !Eof()
			_Flag := .F.      
			_Pend := "N"	                             
		
			dbSelectArea("LBT")
			If Empty(aAreaLBT)
				aAreaLBT := GetArea()
			EndIf
			dbSetorder(6)
			If dbSeek(xFilial("LBT")+QLBT->LBT_ROMANE,.F.)
				If M->C5_TIPO $ "B|D"
					dbSelectArea("SA2")
					If Empty(aAreaSA2)
						aAreaSA2 := GetArea()
					EndIf
					dbSetorder(1)
					If dbSeek(xFilial("SA2") + M->C5_CLIENTE + M->C5_LOJACLI, .F.) .And. !(SA2->A2_SEMENT$"S|1")
						MsgStop("Fornecedor Invalido, nao é produtor de Semente/Grao")
						lRet		:= .F.
						lContinua	:= .F.
						Exit
					Endif
				EndIf
			Endif
		
			If !Empty(__aGrvRomaneio)          
				_Result := aScan(__aGrvRomaneio,{|x| Trim(x[7]) == Trim(_Produto) })						
				If _Result == 0
					MsgAlert("Foi selecionado um Grao/Semente diferente do selecionado anteriormente.")
					__aRomaneio := {}
					lRet      := .F.
					lContinua := .F.
					Exit
				EndIf
			EndIf
		
			_Qtd    := QLBT->LBT_QTDSAI
			_Result := aScan(__aRomaneio,{ |aVet| aVet[2] == QLBT->LBT_ROMANE})
			If _Result <> 0
				If __aRomaneio[_Result,1]
					_Flag:=.T.
				Endif                                            
			Endif
			
		    If _Qtd > 0
		    	If !Empty(__aSelRom)
			    	_Result := aScan(__aSelRom,{|x| Trim(x[1])==Trim(QLBT->LBT_ROMANE) .And. Trim(x[3])==AllTrim(_PRODUTO) })
			    Else
					_Result := 0
				EndIf
					    
				If _Result == 0
					AADD(__aRomaneio,{_Flag,QLBT->LBT_ROMANE,QLBT->LBT_DATA,_Qtd,_TpMov,_Pend,AllTrim(_PRODUTO),QLBT->X5_Descri})
					AAdd(__aSelRom,{QLBT->LBT_ROMANE,0,AllTrim(_PRODUTO)})
				Else
					If __aSelRom[_Result][2] == 0 .Or. (__aSelRom[_Result][2] == n)
						AADD(__aRomaneio,{_Flag,QLBT->LBT_ROMANE,QLBT->LBT_DATA,_Qtd,_TpMov,_Pend,alltrim(_PRODUTO),QLBT->X5_Descri})
					EndIf
				EndIf
			EndIf		
			dbSelectArea("QLBT")
			dbSkip()
		End

		dbSelectArea("QLBT")
		dbCloseArea()
			
		If lContinua

			If Len(__aRomaneio) > 0
				aSort(__aRomaneio,,,{|tVet1, tVet2| tVet1[8]+DToC(tVet1[3])+tVet1[2] < tVet2[8]+DToC(tVet2[3])+tVet2[2]})
				
				DEFINE MSDIALOG _oDlg TITLE cCadastro From 145,0 To 500,650 OF oMainWnd PIXEL
				@ 05,010 LISTBOX oQual VAR cVarQ Fields HEADER "",OemToAnsi("Romaneio"),OemToAnsi("Data Romaneio"),OemToAnsi("Qtde"),OemToAnsi("Operacao"),OemToAnsi("Tipo Movto") SIZE 300,150 ON DBLCLICK (__aRomaneio:=CA710Troca(oQual:nAt,__aRomaneio),oQual:Refresh()) ON RIGHT CLICK ListBoxAll(nRow,nCol,@oQual,oOk,oNo,@__aRomaneio) NOSCROLL OF _oDlg  PIXEL
				
				oQual:SetArray(__aRomaneio)
				oQual:bLine := { || {If(__aRomaneio[oQual:nAt,1],oOk,oNo),__aRomaneio[oQual:nAt,2],__aRomaneio[oQual:nAt,3],__aRomaneio[oQual:nAt,4],__aRomaneio[oQual:nAt,8],__aRomaneio[oQual:nAt,5]}}
			
				DEFINE SBUTTON FROM 160,245 TYPE 1 ACTION (GrvRomaneio(@_TotQtd),nOpc:=1,_oDlg:End()) ENABLE OF _oDlg
				DEFINE SBUTTON FROM 160,275 TYPE 2 ACTION (nOpc:=2,_oDlg:End()) ENABLE OF _oDlg
			
				ACTIVATE MSDIALOG _oDlg CENTERED
			Endif
			
			If nOpc == 1
				_cCodRoman   := ""
				_sCodOp      := ""
				For _I:=1 to Len(__aRomaneio)
					If __aRomaneio[_I,1]
						_cCodRoman := __aRomaneio[_I,2]
						
						dbSelectArea("LBT")
						If Empty(aAreaLBT)
							aAreaLBT := GetArea()
						EndIf
						dbSetorder(6)
						dbSeek(xFilial("LBT")+_cCodRoman,.F.)
						If Empty(_sCodOp)
							_sCodOp += RTrim(LBT->LBT_CODOP) // retorna no campo d1_tes da nota o codigo da operação
						Else
							If !RTrim(LBT->LBT_CODOP) $ RTrim(_sCodOp)
								MsgStop("Romaneios com códigos de operação diferentes. Verifique!!!")
							EndIf
						EndIf
			            
				    	_Result := aScan(__aSelRom,{|x| Trim(x[1])==Trim(__aRomaneio[_I,2]) .And. x[3]==__aRomaneio[_I,7] })
				    	__aSelRom[_Result][2] := n
					Endif
				Next _I
			
				SF4->( dbSetOrder(1) )
				If !SF4->( MsSeek(xFilial("SF4")+_sCodOp) )
					MsgInfo("O código de operação não foi encontrado no arquivo de TES (SF4). Caso não deseje que "+;
					        "seja utilizado o TES padrão do produto, por favor, saia da rotina de NF de entrada e "+;
					        "cadastre a operação, informada no Romaneio, no arquivo de TES")
				        
					lRet := .F.
				Else 
					lFixar := SF4->F4_FIXAR $ "1S"
				EndIf
				
				If lRet
					If lFixar
						// Se eh uma devolucao a fixar retorna o preco de custo...
						nPrcCust := Posicione("SB1", 1, xFilial("SB1")+M->C6_PRODUTO,"B1_CUSTD")               
			
						If nPrcCust == 0
							MsgAlert("O produto informado não possui preço de custo cadastrado. Por favor, informe um preço de custo, no cadastro de produtos e depois retorne a rotina de Pedido de Venda.")
							lRet := .F.
						EndIf
					Else
						// caso contrario traz o preco, por kilo, do grao no dia.
						nPrcCust := If(nFatConv==0,0,Round( RecMoeda(dDataBase, nMoeda) / nFatConv, 4 ))
						
						If nPrcCust == 0
							MsgAlert("O produto não possui cotação cadastrada para o dia "+DToC(dDataBase)+". Por favor realize o cadastro e posteriormente retorne a rotina de Entrada de Grãos para realizar a operação de compra a vista do produto.")
							lRet := .F.
						EndIf
			
					EndIf
				EndIf
				
				If lRet
					// Primeiramente eh necessario acertar as variaveis referentes ao campo do Produto
					aCols[n][nPosCod] := M->C6_PRODUTO
					
					// Determina a quantidade
					SX3->( dbSetOrder(2) )
					SX3->( MsSeek("C6_QTDVEN") )
					cValid := RTrim(SX3->X3_VALID)+Iif(!Empty(SX3->X3_VALID) .And. !Empty(SX3->X3_VLDUSER)," .And. "+RTrim(SX3->X3_VLDUSER),Iif(!Empty(SX3->X3_VLDUSER),RTRim(SX3->X3_VLDUSER),"")) 
					aCols[n][nPosQtde] := _TotQtd
					M->C6_QTDVEN := _TotQtd		
					__ReadVar := "M->C6_QTDVEN"
					
					lRet := &(cValid)
			
					// Caso exista, dispara gatilhos para a quantidade
					If lRet .And. ExistTrigger("C6_QTDVEN")
					   RunTrigger(2,n,,"C6_QTDVEN")
					EndIf
					
					// Determina o valor unitario
					If lRet .And. SX3->( MsSeek("C6_PRCVEN") )
						cValid := RTrim(SX3->X3_VALID)+Iif(!Empty(SX3->X3_VALID) .And. !Empty(SX3->X3_VLDUSER)," .And. "+RTrim(SX3->X3_VLDUSER),Iif(!Empty(SX3->X3_VLDUSER),RTrim(SX3->X3_VLDUSER),"")) 
						aCols[n][nPosVUni] := nPrcCust
						M->C6_PRCVEN := nPrcCust
						__ReadVar := "M->C6_PRCVEN"
					
						lRet := &(cValid)
						
						// Caso exista, dispara gatilhos para o preco unitario
						If lRet .And. ExistTrigger("C6_PRCVEN")
						   RunTrigger(2,n,,"C6_PRCVEN")
						EndIf
					EndIf
					
					// Determina o valor total da mercadoria
					If lRet .And. SX3->( MsSeek("C6_VALOR") )
						cValid := RTrim(SX3->X3_VALID)+Iif(!Empty(SX3->X3_VALID) .And. !Empty(SX3->X3_VLDUSER)," .And. "+RTrim(SX3->X3_VLDUSER),Iif(!Empty(SX3->X3_VLDUSER),RTrim(SX3->X3_VLDUSER),"")) 
						aCols[n][nPosTot] := Round(_TotQtd * nPrcCust,nDec)
						M->C6_VALOR := Round(_TotQtd * nPrcCust,nDec)
						__ReadVar := "M->C6_VALOR"
					
						lRet := &(cValid)       
			
						// Caso exista, dispara gatilhos para o valor total da mercadoria
						If lRet .And. ExistTrigger("C6_VALOR")
						   RunTrigger(2,n,,"C6_VALOR")
						EndIf
					EndIf
			
					// Determina que o TES eh igual ao codigo da operacao    
					If lRet .And. SX3->( MsSeek("C6_TES") )
						cValid := RTrim(SX3->X3_VALID)+Iif(!Empty(SX3->X3_VALID) .And. !Empty(SX3->X3_VLDUSER)," .And. "+RTRim(SX3->X3_VLDUSER),Iif(!Empty(SX3->X3_VLDUSER),RTrim(SX3->X3_VLDUSER),"")) 
						aCols[n][nPosTES] := _sCodOp 
						M->C6_TES := _sCodOp
						__ReadVar := "M->C6_TES"
						
						lRet := &(cValid)       			
				
						// Caso exista, dispara gatilhos para o TES
						If lRet .And. ExistTrigger("C6_TES")
						   RunTrigger(2,n,,"C6_TES")
						EndIf
					EndIf
			        
					// Volta o valor original da variavel __ReadVar	
					__ReadVar := cRVarAnt
				EndIf
				                  
				// Restaura area original do arquivo SA2
				If !Empty(aAreaSA2)
					RestArea(aAreaSA2)
				EndIf
				
				// Restaura area original do arquivo LBT
				If !Empty(aAreaLBT)
					RestArea(aAreaLBT)
				EndIf
				
				If !lRet
					// Retornar o codigo original para o aCols
					aCols[n][nPosCod] := cProdBKP            
					lContinua := .F.
				EndIf
				                                 
				If lContinua
					// Valoriza array __aGrvRomaneio, para que ele seja utilizado em outras rotinas.
					If Empty(__aGrvRomaneio)
						__aGrvRomaneio := aClone(__aRomaneio)
					Else
						For _I := 1 To Len(__aRomaneio)
						    _Result := aScan(__aGrvRomaneio,{|x| Trim(x[2]) == Trim(__aRomaneio[_I][02]) .And. x[7]==__aRomaneio[_I,7] })					
						    If __aGrvRomaneio[_Result][1] <> __aRomaneio[_I][01]
					    		__aGrvRomaneio[_Result][1] := __aRomaneio[_I][01]
						    EndIf
						Next _I	
					EndIf
				EndIf

			Else          
				lRet := MsgYesNo("Realmente não será utilizado nenhum Romaneio de Saída para o produto informado?")
			EndIf

		EndIf
	EndIf

	// Restaura area original
	RestArea(aAreaAtu)

EndIf

Return(lRet)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³GrvRomanei³ Autor ³                       ³ Data ³          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Atualiza qtde. (_TotQtd), conf. selecao do usuario 	      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³GrvRomaneio(ExpN1)	                  				      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpN1 = qtde.inicial do grao/semente            		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum             	                 				      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³Template de Cooperativa de Graos							  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function GrvRomaneio(_TotQtd)

Local _I := 0

For _I := 1 To Len(__aRomaneio)
	If __aRomaneio[_I,1]
		_TotQtd += __aRomaneio[_I,4]
	Endif
Next

Return Nil
