#INCLUDE "sm2m200.ch"
#INCLUDE "PROTHEUS.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} SM2M200

Recalculo do custo de entrada.

@author Edson Maricate
@since 12/11/2002
@version 1.0
/*/
//-------------------------------------------------------------------
Function SM2M200()

Local nOpca			:= 0
Local aSays			:= {}
Local aButtons		:= {}

Private cCadastro	:= STR0001 //"Calculo do Custo de Entrada"

#IFDEF TOP
	TCInternal(5, "*OFF")   // Desliga Refresh no Lock do Top
#ENDIF

aADD(aSays,STR0002) //"Este programa tem como objetivo calcular o custo de entrada"
aADD(aSays,STR0003) //"dos  produtos  digitados na rotina de documentos de entrada."
	
aADD(aButtons, { 1,.T.,{|o| nOpca:= 1,IF(M2M200Ok(),o:oWnd:End(),nOpca:=0) } } )
aADD(aButtons, { 2,.T.,{|o| o:oWnd:End() }} )

FormBatch( cCadastro, aSays, aButtons,,200,405 )
	
If nOpca == 1
	Processa({ |lEnd| M2M200Proc()})
Endif	

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} M2M200Ok

Chama funcao MsgYesNo.

@author Edson Maricate
@since 12/11/2002
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function M2M200Ok()

Return(MsgYesNo(OemToAnsi(STR0004),OemToAnsi(STR0005))) //"Confirma calculo do custo de entrada ?"###"Aten‡„o"

//-------------------------------------------------------------------
/*/{Protheus.doc} M2M200Proc

Calculo do custo de entrada.

@author Edson Maricate
@since 12/11/2002
@version 1.0
/*/
//-------------------------------------------------------------------
Function M2M200Proc(cChave, nIndex, bCond, cTransp)

Local aArea			:= GetAreas({ "SD1" })
Local nValItem		:= 0
Local dDtMAx		:= GETMV("MV_ULMES")
Local aRelImp		:= MaFisRelImp("MT100",{"SF1","SD1"})
Local aDupl 		:= {}
Local aCusto  		:= {}
Local cEmpLog 		:= xFilial("SD1")
Local nTxPis  		:= GetMV("MV_TXPIS")
Local nTxCof  		:= GetMV("MV_TXCOFIN")
Local aRet     		:= {{0, 0, 0, 0, 0}}
Local cPessoa 		:= ""
Local aRes
Local ny
Local cTipo
Local cWhile
Local aArea2
Local oLogger 		:= Logger():New("Log do Custo de Entrada")
Local lMsg				:= .F.
Local dDtRetro	:= GetMV("MV_DTRETRO")
Private aRecnoRem	:= {}
Private aNFBasRet 	:= {}

//Quando não houver chave personalizada, o índice padrão será o 8, para que as notas sejam pesquisadas
//pela data de digitação agilizando, assim, o processamento
Default nIndex	:= IIF(Empty(cChave), 8, 1)

//Não havendo chave personalizada, por padrão, notas de complememento não serão consideradas no cálculos
//As mesmas terão seus custos calculados quando a nota de origem for reprocessada
//Via chamada recursiva
Default bCond	:= IIF(Empty(cChave), {|| D1_TIPO $ "367" }, {|| .F.})

If Empty(cChave)
	nIndex := 8 //Forçar índice 8 se não for informada chave diferenciada, para a pesquisa funcionar
EndIf

dbSelectArea("SD1")
dbSetOrder(nIndex)

IF cChave <> nil
	cWhile := IndexKey()+" = '"+cChave+"'"
Else
	//Se não há filtro, nunca deverá calcular o custo de notas de complemento
	//O mesmo será obtido via chamada recursiva a partir da nota de origem
	cWhile := ".T."
EndIf

If cChave == Nil
	DbSeek(cEmpLog+DTOS(dDtMAx+1), .T.)
Else
	dbSeek(cChave)
EndIf
	
ProcRegua(SD1->(RecCount())*5)

While !Eof() .And. SD1->(&cWhile) .And. SD1->D1_FILIAL == cEmpLog .And. IIf(Empty(dDtRetro), .T., SD1->D1_DTDIGIT <= dDtRetro)
	
	IncProc()

	If SD1->(D1_DTDIGIT <= dDtMax .Or. Eval(bCond))
		dbSkip()
		Loop
	Endif
	
    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
    //³ Remito classificado, seu custo e o mesmo da NF que gerou³
    //³ Caso a NF nao tenha sido processada, esta atualiza o    ³    
    //³ custo do remito que a originou                          ³        
    //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	If cPaisLoc != "BRA" 
	   If SD1->D1_TIPO == "4"  //Remito
	      If Ascan(aRecnoRem,Recno()) > 0  
	         DbSkip()                      	         
	         Loop	                       
	      EndIf	      	      	      	      
	   EndIf
	EndIf
	
	dbSelectArea("SF4")
	dbSetOrder(1)
	dbSeek(xFilial("SF4")+SD1->D1_TES)

	dbSelectArea("SE2")
	dbSetOrder(2)
	If dbSeek(xFilial("SE2")+SD1->D1_PESSOA+SD1->D1_DOC)
	    aDupl := {}
		While ( !Eof() .And.;
			SD1->D1_PESSOA == SE2->E2_PESSOA .And.;
			SD1->D1_DOC == SE2->E2_NUM )
			If SE2->E2_TIPO == "1" .And. SE2->E2_SERIE == SD1->D1_SERIE
				aAdd( aDupl, {SE2->E2_VENCTO,SE2->E2_VALOR} )
			EndIf
			dbSelectArea("SE2")
			dbSkip()
		EndDo
	Else
		aDupl:={}
	EndIf

	Do Case
		Case SD1->D1_TIPO == "1"
			cTipo := "N"
		Case SD1->D1_TIPO == "2"
			cTipo := "D"
		Case SD1->D1_TIPO == "3" 
			cTipo := "C"
		Case SD1->D1_TIPO == "4"			
		    cTipo := "R"
		Case SD1->D1_TIPO == "6"
		    cTipo := "I"
		Case SD1->D1_TIPO == "7"			
		    cTipo := "P"
	EndCase
	If !MaFisFound("NF")
		MaFisIni(SD1->D1_PESSOA,If(SD1->D1_TIPO$"2","C","F"),cTipo,Nil,aRelImp,,.F.)
	EndIf
	
	MaFisIniLoad(1)
	For ny := 1 To Len(aRelImp)
		If aRelImp[ny][1]=="SD1"
			MaFisLoad(aRelImp[ny][3],SD1->(FieldGet(FieldPos(aRelImp[ny][2]))),1)
		EndIf
	Next ny
	MaFisEndLoad(1,2)
    
    If cPaisLoc == "BRA"
       nValItem  := MaFisRet(1,"IT_TOTAL")-IIF(SF4->F4_IPI=="3",0,MaFisRet(1,"IT_VALIPI"))+MaFisRet(1,"IT_VALCMP")-If(SF4->F4_INCSOL=="1",MaFisRet(1,"IT_VALSOL"),0)
    Else 
       nValItem  := MaFisRet(1,"IT_VALMERC")
    EndIf   
    
	aCusto := {}
	aArea2 := GetArea()
	DbSelectArea("SWN")
	DbSetOrder(1)
	DbGoTop()
	If DBSeek(SD1->D1_FILIAL + SD1->D1_DOC + SD1->D1_SERIE + SD1->D1_PESSOA + "2" + SD1->D1_ITEM) .AND. ;
			POSICIONE("SF4",1,SD1->D1_TES, "F4_IITOT") == "1"
		nValItem += SWN->WN_VII
	EndIf
	RestArea(aArea2)
	aADD(aCusto,{	    nValItem,;																	//1
						Iif(cPaisLoc=="BRA",MaFisRet(1,"IT_VALIPI"),MaFisRet(1,"IT_VALIMP")),;		//2
						MaFisRet(1,"IT_VALICM"),;													//3
						SF4->F4_CREDIPI,;															//4
						SF4->F4_CREDICM,;															//5
						MaFisRet(1,"IT_NFORI"),;													//6
						MaFisRet(1,"IT_SERORI"),;													//7
						SD1->D1_CODPROD,;															//8
						SD1->D1_LOCAL,;																//9
						SD1->D1_QUANT,;																//10
						If(SF4->F4_IPI=="3",MaFisRet(1,"IT_VALIPI"),0) ,;							//11
						"N",;																		//12
						MaFisRet(1,"IT_VALSOL"),;													//13
						SF4->F4_PISCOF,;															//14
						SF4->F4_PISCRED,;															//15
						MaFisRet( 1, "IT_VALPIS" ), ;												//16
						MaFisRet( 1, "IT_VALCOF" ), ;												//17	
						SD1->D1_LOTE,;																//18
						SD1->D1_DTVALID,;															//19
						SD1->D1_DTFABRI ;															//20
					,	SD1->(D1_DOC+D1_SERIE+D1_PESSOA+"2"+D1_ITEM) ;								//21
					,	SD1->(Max(0, (IIF(D1_ALIQPIS == 0, 0, nTxPis/D1_ALIQPIS)))) ;				//22 - Desconto PIS
					,	SD1->(Max(0, (IIF(D1_ALIQCOF == 0, 0, nTxCof/D1_ALIQCOF)))) ;				//23 - Desconto COFINS
					,	SF4->F4_INPISCO == "1" ;													//24
		})
	
	aRes := SmCustEnt(aDupl,aCusto,SD1->D1_TIPO)

	If !(SD1->D1_TIPO $ "367")
		SmArrSum(aRes[1], M2M200Proc(SD1->D1_FILIAL+SD1->D1_PESSOA+SD1->D1_DOC+SD1->D1_SERIE+SD1->D1_ITEM, 13, {|| !(D1_TIPO $ '367')})[1], 1, 5)
		
		// Considera o custo do complemento de frete se tiver frete.
		cPessoa:= SmPess(SD1->D1_PESSOA, SD1->D1_DOC, SD1->D1_SERIE)		
		If !Empty(cPessoa)
			SmArrSum(aRes[1], M2M200Proc(SD1->D1_FILIAL+cPessoa+SD1->D1_DOC+SD1->D1_SERIE+SD1->D1_ITEM, 13, {|| !(D1_TIPO $ '367')})[1], 1, 5)
		EndIf
	EndIf
	For ny := 1 TO LEN(aRes[1])
		IF Valtype(aRes[1][ny]) == 'N' .AND. aRes[1][ny] > 99999999.99999
		 	lMsg := .T.
		 	aRes[1][ny] := 0
		 	oLogger:Put("Valor Inváido. O valor das operações ultrapassou 100 milhões. O valor das transações abaixo foi alterado para 0",;
		 	"Operação: Calculo do custo de entrada (D1_CUSTO" + cValToChar(ny) + ")" + CRLF;
		 	+ "Número NF: " + SD1->D1_DOC + CRLF;
		 	+ "Série: " + SD1->D1_SERIE + CRLF;
		 	+ "Pessoa: " + SD1->D1_PESSOA + CRLF;
		 	+ "Produto: " + Alltrim(SD1->D1_CODPROD);
		 	)
		EndIf
	Next
	RecLock("SD1",.F.)
		SD1->D1_CUSTO1	:= aRes[1][1]
		SD1->D1_CUSTO2	:= aRes[1][2]
		SD1->D1_CUSTO3	:= aRes[1][3]
		SD1->D1_CUSTO4	:= aRes[1][4]
		SD1->D1_CUSTO5	:= aRes[1][5]
	MsUnlock()

	MaFisEnd()
	SmArrSum(aRet[1], aRes[1], 1, 5)

	dbSelectArea("SD1")
	dbSkip()
EndDo

If lMsg
	oLogger:Show()
EndIf
oLogger:Finalize()

RestAreas(aArea)

Return aRet

//-------------------------------------------------------------------
/*/{Protheus.doc} SmCustEnt

Recalculo do custo de entrada.

@author Edson Maricate
@since 12/11/2002
@version 1.0
@param aDupl, array, Array contendo vencimentos dos titulos
@param aCusto, array, Array a ser gravado os custos 
@param cTipo, caracter, Define o Tipo da Nota
@param lDevCompra, logico, Indica se a nota e uma devolucao de Compra
/*/
//-------------------------------------------------------------------
Function SmCustEnt(aDupl,aCusto,cTipo,lDevCompra)

LOCAL aDVenc:={}
LOCAL aValor:={}
LOCAL nTotDupl:=0
LOCAL aCustoEnt:=Array(Len(aCusto), 20)//
LOCAL i, j, dAux,nValTot:=0, nValIpi:=0, nValIcm:=0,nIpiAtc:=0,nValIcmret:=0
LOCAL cParamCus := GetMV("MV_CUSENT")
LOCAL nCalcImpV := GetMV("MV_GERIMPV")
LOCAL nValImp := 0
LOCAL aSaveSD1  :={SD1->(IndexOrd()),SD1->(Recno())}
Local aRemito   :={}
Local aInfTES   := {}
Local dData     := SD1->D1_DTDIGIT
LOCAL lCredPIS  := .F. 
LOCAL lCredCOF  := .F. 
LOCAL nValPisPas:= 0  
LOCAL nCusto1   := 0
LOCAL nQtde1    := 0
LOCAL nC 		:= 0
Local nDI       := 0

nTaxa		:=	Iif(Type("nTaxa")=="U",0,nTaxa)
nMoedaNF    :=	Iif(Type("nMoedaNF")=="U",1,nMoedaNF)

aDupl:=IF(aDupl==NIL,{},aDupl)
cTipo:=IF(cTipo==NIL," ",cTipo)
lDevCompra := If(lDevCompra==Nil,.F.,lDevCompra)
     
//Caso o pais seja diferente de Brasil eh necessario guardar os dados do remito...
If cPaisLoc != "BRA"
	aRemito := {SD1->D1_REMITO,SD1->D1_SERIREM,SD1->D1_PESSOA,SD1->D1_ITEMREM,SD1->D1_QUANT}
	If cTipo == "4"  //Posiciona no cabecalho do remito
	   SF1->(DbSetOrder(1))
	   SF1->(DbSeek(xFilial("SF1")+SD1->D1_DOC+SD1->D1_SERIE+SD1->D1_PESSOA+"4"))
	EndIf   
EndIf

If lDevCompra
	cTipo := "2"
	SD1->(dbSetOrder(2))
	cSeekSD1:=SD2->D2_CODPROD+SD2->D2_NFORI+SD2->D2_SERIORI+SD2->D2_PESSOA+SD2->D2_ITEMORI
	If !(SD1->(dbSeek(xFilial("SD1")+cSeekSD1)))
		cTipo:=" "
	EndIf
	dData	:=	SD2->D2_EMISSAO
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Avalia duplicatas digitadas p/ separar valores e venctos³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
IF !Empty(aDupl)
	For i:=1 To Len(aDupl)
		AADD(aDVenc, { DataValida(aDupl[i][1], POSICIONE("SA1",1,SD1->D1_PESSOA,"A1_VENCIM")) , 0 } )
		AADD(aValor, aDupl[i][2] )
		nTotDupl += aDupl[i][2]
	Next i
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Calcula proporcionalidade dos vencimentos            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	For i:=1 To Len(aDVenc)
		aDVenc[i][2] := (aValor[i] / nTotDupl)
	Next i
Else
	dAux := IF(cTipo == "2",SD2->D2_EMISSAO,If(lDevCompra,SD2->D2_EMISSAO,SD1->D1_DTDIGIT))
	AADD(aDVenc, { dAux, 1 } )
Endif

If nCalcImpV == 1 .And. (Len(aCusto)>0 .And. ValType(aCusto[1][2])=="A")
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ C lculo do Custo considerando os Impostos Variaveis, Clientes  ³
	//³ Internacionais...                                              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄLucasÄÙ
	For i:=1 To Len(aCusto)
		For j:=1 To 5
			aCustoEnt[i][j]:=0.00
		Next j
	Next i

	For i:=1 To Len(aCusto)
		If cTipo != "2" .And. ValType(aCusto[i][2])=="A"
			For j:=1 To 5
				nValimp	:=	0
				IF j > 1
					IF !cParamCus $ "1" .And. Len(aDupl) > 0
						nValTot := CSoma(  aDVenc, aCusto[i][1], j )
						If cPaisLoc == "BRA"
							For nC := 1 To Len(aCusto[i][2])
								If 	Subs(aCusto[i][2][nC][5],3,1 ) == "1" //Quando incide no custo
									nValImp += CImposVar(aCusto[i][2][nC][4],j,aCusto[i][2][nC][1],dData)
								ElseIf Subs(aCusto[i][2][nC][5],3,1 ) == "2" //Quando nao incide no custo
									nValImp -= CImposVar(aCusto[i][2][nC][4],j,aCusto[i][2][nC][1],dData)
								Endif
							Next nC
						ElseIf Len(aCusto[i][2]) > 0
							aInfTES := TesImpInf(MaFisRet(1,"IT_TES"))
							For nC := 1 To Len(aInfTES)
								If aInfTES[nC][7] == "1" //Quando incide no custo
									nValImp += CImposVar(aCusto[i][2][Val(aInfTES[nC][5])],j,aInfTES[nC][1],dData)
								ElseIf aInfTES[nC][7] == "2" //Quando nao incide no custo
									nValImp -= CImposVar(aCusto[i][2][Val(aInfTES[nC][5])],j,aInfTES[nC][1],dData)
								Endif
							Next nC							
						EndIf
					Else
						nValTot := aCusto[i][1] / IIF(nTaxa<>0 .And. nMoedaNF==j,nTaxa,RecMoeda(dData , j))
						If cPaisLoc == "BRA"
							For nC := 1 To Len(aCusto[i][2])
								If 	Subs(aCusto[i][2][nC][5],3,1 ) == "1" //Quando incide no custo
									nValImp += (aCusto[i][2][nC][4] / RecMoeda(dData , j))
								ElseIf Subs(aCusto[i][2][nC][5],3,1 ) == "2" //Quando nao incide no custo
									nValImp -= (aCusto[i][2][nC][4] / RecMoeda(dData , j))
								Endif
							Next nC
						ElseIf Len(aCusto[i][2]) > 0
							aInfTES := TesImpInf(MaFisRet(1,"IT_TES"))
							For nC := 1 To Len(aInfTES)
								If aInfTES[nC][7] == "1"    //Quando incide no custo
									nValImp += (aCusto[i][2][Val(aInfTES[nC][5])] / RecMoeda(dData, j))
								ElseIf aInfTES[nC][7] == "2" //Quando nao incide no custo
									nValImp -= (aCusto[i][2][Val(aInfTES[nC][5])] / RecMoeda(dData, j))
								Endif
							Next nC
						EndIf
					Endif
				Else
					nValTot := aCusto[i][1]
					If cPaisLoc == "BRA"
						For nC := 1 To Len(aCusto[i][2])
							If 	Subs(aCusto[i][2][nC][5],3,1 ) == "1" //Quando incide no custo
								nValImp += aCusto[i][2][nC][4]
							ElseIf Subs(aCusto[i][2][nC][5],3,1 ) == "2" //Quando nao incide no custo
								nValImp -= aCusto[i][2][nC][4]
							Endif
						Next nC
					ElseIf Len(aCusto[i][2]) > 0
						aInfTES := TesImpInf(MaFisRet(1,"IT_TES"))
						For nC := 1 To Len(aInfTES)
							If aInfTES[nC][7] == "1"    //Quando soma no custo
								nValImp += aCusto[i][2][Val(aInfTES[nC][5])]
							ElseIf aInfTES[nC][7] == "2" //Quando subtrai do custo
								nValImp -= aCusto[i][2][Val(aInfTES[nC][5])]
							Endif
						Next nC
					EndIf  
				Endif
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Calcula o Custo de Entrada                           ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If cTipo != "4"
				   aCustoEnt[i][j] := nValTot + nValimp
				Else   //Tratamento para Remito
				   If j > 1
				      nCusto1  := aCustoEnt[i][1]/nQtde1				      
				      aCustoEnt[i][j] := (nCusto1/IIF(nTaxa <> 0 .And. nMoedaNF == j,;
				                           nTaxa, RecMoeda(dData, j)))  * aCusto[i][10]      				   
				   Else
				      aCustoEnt[i][j] := M2CalcRem(nValTot,aCusto,j) * aCusto[i][10]
				      nQtde1   :=  aCusto[i][10]
				   EndIf      
				EndIf   
			Next j
		Else
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Na devolucao de Venda,busca o custo da Nf Origem      ³
			//³aCusto[i][6] -> Numero da nf Origem                   ³
			//³aCusto[i][7] -> Serie da nf Origem                    ³
			//³aCusto[i][8] -> Produto                               ³
			//³aCusto[i][9] -> Local (almoxarifado)                  ³
			//³aCusto[i][10] -> Quantidade devolvida                 ³
			//³aCusto[i][18] -> Lote				                 ³
			//³aCusto[i][19] -> Validade do lote                     ³
			//³aCusto[i][20] -> Fabricacao do lote                   ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			aCustoDev := PegaCmDev(.t.,aCusto[i][6],aCusto[i][7],aCusto[i][8],aCusto[i][9],aCusto[i][10],lDevCompra,aCusto[i][18],aCusto[i][19],aCusto[i][20])

			For j := 1 to 5
				aCustoEnt[i][j] := aCustoDev[j]
			Next
		Endif
	Next i
Else
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ C lculo do Custo Normal considerando IPI, ICMS e PIS.          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	For i:=1 To Len(aCusto)
	
		lCredPIS := .F. 	
		lCredCOF := .F.
					
		If cTipo != "2"
		
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Verifica se efetua o credito do PIS / Pasep                    ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If Len( aCusto[i] ) > 15
				lCredPIS := aCusto[i,14] $ "13" .And. aCusto[i,15] == "1"
			EndIf
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Verifica se efetua o credito do COFINS                         ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If Len( aCusto[i] ) > 16
				lCredCOF := aCusto[i,14] $ "23" .And. aCusto[i,15] == "1"
			EndIf
					
			For j:=1 To 5
				IF j > 1
					IF !cParamCus $ "1" .And. Len(aDupl) > 0
						nValTot := CSoma(  aDVenc, aCusto[i][1]+aCusto[i][2], j )
						nValIpi := CImpos( aCusto[i][2], j, "P",dData )
						nValIcm := CImpos( aCusto[i][3], j, "I",dData )
						If Len(aCusto[i]) > 12
							nValIcmRet := CImpos( aCusto[i][13],j, "I",dData )
						Else
							nvalIcmRet := 0
						EndIf
						IF Len(aCusto[i]) > 10
							nIpiAtc := Cimpos(aCusto[i][11],j,"P",dData )
						Else
							nIpiAtc :=0
						Endif
						
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Apura o valor do PIS / Pasep                                   ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						If lCredPIS
							nValPisPas := aCusto[i,16]
							If aCusto[i,24] .And. GetMV("MV_CALCDOU") == "S"
								nValPisPas *= aCusto[i,22]
							EndIf
							nValPisPas := Cimpos(nValPisPas, j, "S", dData)
						Else
							nValPisPas := 0 	
						EndIf 
						
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Apura o valor do COFINS                                        ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						If lCredCOF
							nValCOF := aCusto[i,17]
							If aCusto[i,24] .And. GetMV("MV_CALCDOU") == "S"
								nValCOF *= aCusto[i,23]
							EndIf
							nValCOF := Cimpos(nValCOF, j, "S", dData)
						Else
							nValCOF := 0 	
						EndIf
						
						//-------------------------------------------------------------------
						//	Apura valores da DI
						//-------------------------------------------------------------------
						If Len(aCusto[i]) > 17
							nDI := Posicione("SWN", 1, aCusto[i,21], "WN_IOF+WN_VII+WN_VDESADU")
							nDI := Cimpos(nDI,j,"S",dData )
						EndIf
					Else
						nValTot    := (aCusto[i][1]+aCusto[i][2]) / RecMoeda(dData , j)
						nValIpi := aCusto[i][2] / RecMoeda(dData , j)
						nValIcm := aCusto[i][3] / RecMoeda(dData , j)
						If Len(aCusto[i]) > 12
							nValIcmRet := aCusto[i][13]/ RecMoeda(dData , j)
						Else
							nValIcmRet := 0
						EndIf
						IF Len(aCusto[i]) > 10
							nIpiAtc := aCusto[i][11] / RecMoeda(dData ,j)
						Else
							nIpiAtc :=0
						Endif
						
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Apura o valor do PIS / Pasep                                   ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						If lCredPIS
							nValPisPas := aCusto[i,16]
							If aCusto[i,24] .And. GetMV("MV_CALCDOU") == "S"
								nValPisPas *= aCusto[i,22]
							EndIf
							nValPisPas /= RecMoeda(dData ,j)
						Else
							nValPisPas := 0 	
						EndIf 
						
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Apura o valor do COFINS                                        ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						If lCredCOF
							nValCOF := aCusto[i,17]
							If aCusto[i,24] .And. GetMV("MV_CALCDOU") == "S"
								nValCOF *= aCusto[i,23]
							EndIf
							nValCOF /= RecMoeda(dData ,j)
						Else
							nValCOF := 0 	
						EndIf						

						//-------------------------------------------------------------------
						//	Apura valores da DI
						//-------------------------------------------------------------------
						If Len(aCusto[i]) > 17
							nDI := Posicione("SWN", 1, aCusto[i,21], "WN_IOF+WN_VII+WN_VDESADU")
							nDI /= RecMoeda(dData ,j)
						EndIf
					Endif
				Else
					nValTot := aCusto[i][1]
					nValIpi := aCusto[i][2]
					nValIcm := aCusto[i][3]
					If Len(aCusto[i]) > 12
						nValIcmRet := aCusto[i][13]
					Else
						nValIcmRet := 0
					EndIf
					IF Len(aCusto[i]) > 10
						nIpiAtc := aCusto[i][11]
					Else
						nIpiAtc :=0
					Endif
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Apura o valor do PIS / Pasep                                   ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If lCredPIS
						nValPisPas := aCusto[i,16]
						If aCusto[i,24] .And. GetMV("MV_CALCDOU") == "S"
							nValPisPas *= aCusto[i,22]
						EndIf
					Else
						nValPisPas := 0 	
					EndIf 
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Apura o valor do COFINS                                        ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If lCredCOF
						nValCOF := aCusto[i,17]
						If aCusto[i,24] .And. GetMV("MV_CALCDOU") == "S"
							nValCOF *= aCusto[i,23]
						EndIf
					Else
						nValCOF := 0 	
					EndIf

				Endif
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³           Calcula o Custo de Entrada                 ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				IF  aCusto[i][5] == "2"			// Credito de ICMS? 
				   
					If cTipo == "6" // Complemento de ICMS 
						aCustoEnt[i][j] := 0  // zerar o custo quando NF compl. de ICMS
					EndIf 						
						
				Else  
					If cTipo == "6" 
						// Se tem credito e eh complemento de icms, o custo fica negativo 
						aCustoEnt[i][j] := nValIcm * -1
					Else 
						IF nValTot != 0
							aCustoEnt[i][j] := nValTot - nValIcm
						Else
							aCustoEnt[i][j] := nValIcm * -1
						Endif
					EndIf	
						
				Endif
				//Lembrando que o IPI foi retirado da base de calculo antes desta funcao
				//Verificando se e creditado IPI
				If aCusto[i][4] == "2"//nao e creditado
					If j = 1
						If ValType( aCustoEnt[i][j] ) == "U"
							aCustoEnt[i][j] := nValTot + nValIpi
						Else
							aCustoEnt[i][j] += nValIpi // ja' somei para outras
						EndIf
					Endif
				Else     
					//Ao creditar
					If cTipo != "7"
						If ValType( aCustoEnt[i][j] ) == "U"
							aCustoEnt[i][j] := nValTot - nIpiAtc
						Else
							aCustoEnt[i][j] -= nIpiAtc
						EndIf
					Else
						aCustoEnt[i][j] := 0
					Endif
						
				Endif

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³           Efetua o credito do ICMS Retido            ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If Len(aCusto[i]) > 11
					If aCusto[i][12] != "1"
						If ValType( aCustoEnt[i][j] ) == "U"
							aCustoEnt[i][j] := nValTot + nValIcmRet
						Else
							aCustoEnt[i][j] += nValIcmRet
						EndIf
					EndIf
				EndIf
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³           Efetua o credito do PIS / Pasep            ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If lCredPIS
					If ValType( aCustoEnt[i][j] ) == "U"
						aCustoEnt[i][j] := nValTot + nValPisPas
					Else
						aCustoEnt[i][j] -= nValPisPas 
					EndIf
				EndIf
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³           Efetua o credito do COFINS                 ³ 
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If lCredCOF
					If ValType( aCustoEnt[i][j] ) == "U"
						aCustoEnt[i][j] := nValTot + nValCOF
					Else
						aCustoEnt[i][j] -= nValCOF
					EndIf
				EndIf

				//-------------------------------------------------------------------
				//	Soma valores da DI
				//-------------------------------------------------------------------
				aCustoEnt[i][j] += nDI
			Next j
		Else
			//--------------------------------------------------------
			// Na devolucao de Venda,busca o custo da Nf Origem
			// aCusto[i][6] -> Numero da nf Origem
			// aCusto[i][7] -> Serie da nf Origem
			// aCusto[i][8] -> Produto
			// aCusto[i][9] -> Local (almoxarifado)
			// aCusto[i][10] -> Quantidade devolvida
			// aCusto[i][18] -> Lote
			// aCusto[i][19] -> Validade do lote
			// aCusto[i][20] -> Fabricacao do lote
			//--------------------------------------------------------
			aCustoDev := PegaCmDev(.t.,aCusto[i][6],aCusto[i][7],aCusto[i][8],aCusto[i][9],aCusto[i][10],lDevCompra,aCusto[i][18],aCusto[i][19],aCusto[i][20])			
			
			For j := 1 to 5
				aCustoEnt[i][j] := aCustoDev[j]
			Next
		Endif
	Next i
EndIf

If cPaisLoc != "BRA" .And. !Empty(aRemito[1])
	SD1->(dbSetOrder(6))
	cSeekSD1 := "4"+aRemito[1]+aRemito[2]+aRemito[3]+aRemito[4]
	If SD1->(dbSeek(xFilial("SD1")+cSeekSD1))        
	    //Armazena o Recno do item do remito para identificar remitos classificados, os
	    //quais assumem o custo das NFs que geraram
	    Aadd(aRecnoRem,SD1->(Recno()))
		If SD1->D1_QUANT != aRemito[5]
			RecLock("SD1",.F.)
			SD1->D1_CUSTO1	:= (aCustoEnt[1][1]/aRemito[5]) * SD1->D1_QUANT
			SD1->D1_CUSTO2	:= (aCustoEnt[1][2]/aRemito[5]) * SD1->D1_QUANT
			SD1->D1_CUSTO3	:= (aCustoEnt[1][3]/aRemito[5]) * SD1->D1_QUANT
			SD1->D1_CUSTO4	:= (aCustoEnt[1][4]/aRemito[5]) * SD1->D1_QUANT
			SD1->D1_CUSTO5	:= (aCustoEnt[1][5]/aRemito[5]) * SD1->D1_QUANT
			MsUnlock()
		Else
			RecLock("SD1",.F.)
			SD1->D1_CUSTO1	:= aCustoEnt[1][1]
			SD1->D1_CUSTO2	:= aCustoEnt[1][2]
			SD1->D1_CUSTO3	:= aCustoEnt[1][3]
			SD1->D1_CUSTO4	:= aCustoEnt[1][4]
			SD1->D1_CUSTO5	:= aCustoEnt[1][5]
			MsUnlock()
		EndIf
	EndIf
EndIf
SD1->(dbSetOrder(aSaveSD1[1]))
SD1->(dbGoto(aSaveSD1[2]))

Return aCustoEnt

//-------------------------------------------------------------------
/*/{Protheus.doc} CImpos

Calcula Somatoria de valores por vencimentos p/ moeda forte

@author Edson Maricate
@since 12/11/2002
@version 1.0
@param nValor, numerico, Valor a ser calculado. 
@param nMoeda, numerico, Moeda do custo calculado
@param cCalcr, caracter, Se ‚ calculo de <I>cms, i<P>i 
@param dDataDoc, data, data de calculo  
/*/
//-------------------------------------------------------------------
FUNCTION CImpos( nValor, nMoeda, cCalc, dDataDoc )

LOCAL cDay, cMonth, cYear, nRet := 0, cPeriodo

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se o calculo deve ser feito para i<P>i ou <I>cms ou <P>is     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dDataDoc := If(Empty(dDataDoc),dDataBase,dDataDoc)
IF cCalc == "I"
	cDay   := GetMV("MV_ICMVENC")
Elseif cCalc == "P"
	cDay   := GetMV("MV_IPIVENC")
Elseif cCalc == "S"
	cDay   := GetMV("MV_PISVENC")
Endif
cPeriodo:=Substr(cDay,4,1)
cDay	:=Substr(cDay,1,2)
cPeriodo:=IF(Empty(cPeriodo),"1",cPeriodo)

If Val(cDay) < 1 .or. Val(cDay) > 28  // Acerta caso o parametro esteja errado
	cDay:= "01"
Else
	cDay:=Strzero(Val(cDay),2)
Endif


cMonth := StrZero(Month( dDataDoc ),2)
cYear  := Subs(Str(Year( dDataDoc ),4),3,2)
dDataVenc := CTOD(cDay+"/"+cMonth+"/"+cYear)

Do Case
Case cPeriodo=="1"
	IF Day( dDataDoc ) < 11
		dDataVenc += 10
	ElseIf Day( dDataDoc ) < 21
		dDataVenc += 20
	Else
		dDataVenc := Lastday( dDataDoc,0)+Val(cDay)
	Endif
Case cPeriodo=="2"
	IF Day( dDataDoc ) < 15
		dDataVenc += 15
	Else
		dDataVenc := Lastday( dDataDoc,0)+Val(cDay)
	Endif
Otherwise
	dDataVenc := Lastday( dDataDoc,0)+Val(cDay)
EndCase

nRet := ( nValor / RecMoeda( dDataVenc, nMoeda ) )

Return nRet

//-------------------------------------------------------------------
/*/{Protheus.doc} CSoma

Calcula Somatoria de valores por vencimentos p/ moeda forte

@author Claudinei M. Benzi
@since 07/06/1993
@version 1.0
@param aDVenc, data, Array contendo vencimentos dos titulos.  
@param nValor, numerico, Valor a ser calculado.  
@param nMoeda, numerico, Moeda do custo calculado
/*/
//-------------------------------------------------------------------
Static Function CSoma(aDVenc,nValor,nMoeda)

LOCAL i, nRet:=0

For i:=1 To Len(aDVenc)
	nRet += ( (nValor*aDVenc[i][2]) / RecMoeda( aDVenc[i][1], nMoeda ) )
Next i

Return nRet

//-------------------------------------------------------------------
/*/{Protheus.doc} M2PrecoPed

Busca o ultimo preco de compra ou entrada 

@author Fernando Machima
@since 19/02/2003
@version 1.0
@param nValor, numerico, Valor a ser calculado.  
@param nMoeda, numerico, Moeda do custo calculado
@param cImposto, caracter, Sigla ou Nome do imposto. 
@param dDataDoc, data, Data do Documento (Nota Fiscal)
/*/
//-------------------------------------------------------------------
FUNCTION cImposVar( nValor, nMoeda, cImposto, dDataDoc )

LOCAL cDay, cMonth, cYear, cPeriodo, nValorCalc := 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Pesquisar o imposto e obter o dia de vencimento.             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SFB->( dbSetOrder(1) )
SFB->( dbSeek( xFilial("SFB")+Alltrim(cImposto)) )

cDay     := SFB->FB_DIAVENC
cPeriodo := SFB->FB_PERIODO

cPeriodo := If(Empty(cPeriodo),"1",cPeriodo)

If Val(cDay) < 1 .or. Val(cDay) > 28  // Acerta caso o campos esteja errado
	cDay:= "01"
Else
	cDay:=Strzero(Val(cDay),2)
Endif

cMonth    := StrZero(Month( dDataDoc ),2)
cYear     := Subs(Str(Year( dDataDoc ),4),3,2)
dDataVenc := CTOD(cDay+"/"+cMonth+"/"+cYear)

Do Case
Case cPeriodo=="1"
	IF Day( dDataDoc ) < 11
		dDataVenc += 10
	ElseIf Day( dDataDoc ) < 21
		dDataVenc += 20
	Else
		dDataVenc := Lastday( dDataDoc,0)+Val(cDay)
	Endif
Case cPeriodo=="2"
	IF Day( dDataDoc ) < 15
		dDataVenc += 15
	Else
		dDataVenc := Lastday( dDataDoc,0)+Val(cDay)
	Endif
Otherwise
	dDataVenc := Lastday( dDataDoc,0)+Val(cDay)
EndCase
nValorCalc := ( nValor / RecMoeda( dDataVenc, nMoeda ) )

Return( nValorCalc )

//-------------------------------------------------------------------
/*/{Protheus.doc} M2CalcRem

Busca o ultimo preco de compra ou entrada 

@author Fernando Machima
@since 19/02/2003
@version 1.0
@param nValTot, numerico, Valor do item  
@param aCusto, array, array com os dados do item
@param nMoeda, numerico, Moeda do custo calculado
/*/
//-------------------------------------------------------------------
Static Function M2CalcRem(nValTot,aCusto,nMoeda)     

LOCAL nCusto    := 0
LOCAL cCalcRem  := GetMV("MV_CUSTREM")  //Forma de calculo do custo do remito nao-classificado
LOCAL nX        := 1
LOCAL nQuant    := MaFisRet(1,"IT_QUANT")
LOCAL aSaldo    := {}

cOpcao  := SubStr(cCalcRem,1,1)  //Primeira opcao de calculo
While nCusto == 0 .And. nX <= 2  //Permite somente duas opcoes de calculo de custo
   Do Case                        //para o remito nao-classificado
      Case cOpcao == "1"  //Custo digitado
         nCusto  := nValTot/nQuant
      Case cOpcao == "2"  //Custo medio
         aSaldo  := SMCalEst(SD1->D1_CODPROD,SD1->D1_LOCAL,SD1->D1_EMISSAO,SD1->D1_LOTE)
         nCusto  := aSaldo[nMoeda+1]/aSaldo[1]
      Case cOpcao == "3"  //Ultimo preco de compra
         nCusto  := M2UltPreco(SD1->D1_CODPROD,SD1->D1_LOCAL,SD1->D1_EMISSAO,cOpcao,nMoeda)
      Case cOpcao == "4"  //Ultimo custo de entrada
         nCusto  := M2UltPreco(SD1->D1_CODPROD,SD1->D1_LOCAL,SD1->D1_EMISSAO,cOpcao,nMoeda)
      Case cOpcao == "5"  //Preco do pedido de compra
         nCusto  := M2PrecoPed(SD1->D1_NUMPED,SD1->D1_ITEMPC,nMoeda)
      OtherWise
         nCusto  := 0   
   EndCase
   cOpcao  := Substr(cCalcRem,2,1)  //Segunda opcao de calculo
   nX++
EndDo   

Return (nCusto)

//-------------------------------------------------------------------
/*/{Protheus.doc} M2UltPreco

Busca o ultimo preco de compra ou entrada 

@author Fernando Machima
@since 19/02/2003
@version 1.0
@param cProduto, caracter, Codigo do Produto 
@param cLocal, caracter, Local do Produto
@param dDtDigit, data, Data de digitacao
@param cOpcao, caracter, Opcao(3=Compra/4=Entrada) 
@param nMoeda, numerico, Moeda do custo calculado
/*/
//-------------------------------------------------------------------
Static Function M2UltPreco(cProduto,cLocal,dDtDigit,cOpcao,nMoeda)      

LOCAL nCusto  := 0
LOCAL nRecnoSF1 := SF1->(Recno())
LOCAL aArea   := GetArea()
LOCAL dDataSD1

DbSelectArea("SD1")
DbSetOrder(3)
DbSeek(xFilial("SD1")+cProduto+cLocal+DTOS(dDtDigit),.T.)
	
If !Found() .Or. SD1->D1_TIPO != "1" .Or. SD1->D1_TIPO == "4"
   DbSkip(-1)
   While !BOF() .And. SD1->D1_TIPO != "1"
      DbSkip(-1)
   EndDo
EndIf
	
If cProduto+cLocal == SD1->D1_CODPROD+SD1->D1_LOCAL
   If cOpcao  == "4"   //Ultimo custo de entrada
      nCusto   := &(SD1->D1_CUSTO+AllTrim(Str(nMoeda))) / SD1->D1_QUANT
      dDataSD1 := SD1->D1_DTDIGIT
   Else                //Ultimo preco de compra
      SF1->(DbSetOrder(1))
      SF1->(DbSeek(xFilial("SF1")+SD1->D1_DOC+SD1->D1_SERIE+SD1->D1_PESSOA+"1"))      
      nCusto   := xMoeda(SD1->D1_PRCUNI,Max(Val(SF1->F1_MOEDA),1),nMoeda,SD1->D1_DTDIGIT,,SF1->F1_TXMOEDA)
   EndIf
EndIf

If cOpcao == "4"
   DbSelectArea("SD3")
   DbSetOrder(1)
   DbSeek(xFilial("SD3")+cProduto+cLocal+DTOS(dDtDigit),.T.)
	
   If !Found()
      dbSkip(-1)
   EndIf
		
   If cProduto+cLocal == D3_CODPROD+D3_LOCAL .And. dDataSD1 < D3_EMISSAO
	  nCusto   := &(SD3->D3_CUSTO+AllTrim(Str(nMoeda))) /SD3->D3_QUANT
   EndIf
EndIf

SF1->(DbGoto(nRecnoSF1))
RestArea(aArea)

Return (nCusto)

//-------------------------------------------------------------------
/*/{Protheus.doc} M2PrecoPed

Busca o ultimo preco de compra ou entrada 

@author Fernando Machima
@since 19/02/2003
@version 1.0
@param cPedido, caraceter, Numero do pedido 
@param cItemPC, caracter, Item do pedido
@param nMoeda, numerico, Moeda do custo calculado
/*/
//-------------------------------------------------------------------
Static Function M2PrecoPed(cPedido,cItemPC,nMoeda)

LOCAL nCusto  := 0
LOCAL aArea   := GetArea()
LOCAL lFoundSC7  := .F.
LOCAL lFoundSC8  := .F.

DbSelectArea("SC7")
DbSetOrder(1)
lFoundSC7  := DbSeek(xFilial("SC7")+cPedido)

DbSelectArea("SC8")
DbSetOrder(1)
lFoundSC8  := DbSeek(xFilial("SC8")+cPedido+cItemPC)

If lFoundSC7 .And. lFoundSC8
   nCusto   := xMoeda(SC8->C8_PRCUNI,Max(Val(SC7->C7_MOEDA),1),nMoeda,SC7->C7_EMISSAO,,SC7->C7_TXMOEDA)
EndIf

RestArea(aArea)

Return (nCusto)

//-------------------------------------------------------------------
/*/{Protheus.doc} SmPess
Busca a transportadora caso a nota possua conhecimento de frete.

@Param cPessoa, caracter, Pessoa da nota de origem
@Param cDoc, caracter, Numeração do Documento de origem
@Param cSerie, caracter, Serie do documento de origem 

@author Janaina Jesus
@since 06/08/2014
@version 1.0
/*/
//-------------------------------------------------------------------
Function SmPess(cPessoa, cDoc, cSerie)
Local aArea      := GetArea()
Local cRet       := ""

dbSelectArea("SF8")
dbSetOrder(2) //F8_FILIAL+F8_NFORIG+F8_SERORIG+F8_FORNECE

If dbSeek( xFilial("SF8") + cDoc + cSerie + cPessoa )		
	cRet:= SF8->F8_TRANSP 
EndIf

RestArea(aArea)

Return cRet