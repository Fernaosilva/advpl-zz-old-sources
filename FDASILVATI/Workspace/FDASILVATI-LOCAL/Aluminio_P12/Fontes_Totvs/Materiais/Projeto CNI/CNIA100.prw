#INCLUDE "PROTHEUS.CH"
//-------------------------------------------------------------------
/*/{Protheus.doc} CNIA100
Gera Contrato ou Registro de preco

@author Microsiga
@since 06/15/2011
@version 1.0
/*/
//-------------------------------------------------------------------
User Function CNIA100(nOpc,cContr, aDadosCot, aDadosCompl)
Local aArea  	  := GetArea()
Local cQuery    := ''
Local nItem     := 0
Local nVlTtCNA  := 0
Local nVlTtCN9  := 0
Local aParam    := {}
Local nX		  := 0
Local nY 		  := 0   
Local nZ		  := 0 
Local cFornec   := ""
Local cTpCto    := GETMV("FS_GCTCOT")
Local aContrGer := {}
Local cMensagem := ""
Local cContrato := ""
Local aCTBEnt   := If(FindFunction("CTBEntArr"),CTBEntArr(),{})
Local oComa080  := {}
Private aRet    := {}

//Abertura das Tabelas de Contrato
ChkFile("CN9")
ChkFile("CNA")
ChkFile("CNB")
ChkFile("CNN")

//Exibe Tela de Parametros
If !GeraGCTParam(@aRet)
	Return .F.
End If

//Reserva o numero da planilha
cPlanilha := GetSxENum("CNA","CNA_NUMERO")
cPlanilha := StrZero( 1, Len(cPlanilha))

//Separa Ganhadores por Contrato
aDadosContr := SeparaGanhador(aDadosCot, aDadosCompl)

//Contratos a serem gerados (1 por fornecedor vencedor)
For nX := 1 to Len(aDadosContr)
	
	cContrato := GetSXENum("CN9","CN9_NUMERO")
	While CN9->(dbSeek(xFilial("CN9")+cContrato))
		CN9->(ConfirmSX8())
		cContrato := GetSXENum("CN9","CN9_NUMERO")
	EndDo
	nItem := 1
	
	//Itens Contrato
	For nY := 1 to Len(aDadosContr[nX])
		
		//Se o item for o vencedor
		If !Empty( aDadosContr[nX][nY][1] )
			
			DbSelectArea("SC8")
			SC8->( DbSetOrder(1) )
			
			//Busca cotacao
			If SC8->( DbSeek( xFilial("SC8")+cContr+aDadosContr[nX][nY][2]+aDadosContr[nX][nY][3]+;
				aDadosContr[nX][nY][13] ) ) //C8_FILIAL+C8_NUM+C8_FORNECE+C8_LOJA+C8_ITEM+C8_NUMPRO
				
				cNumOld := SC8->C8_NUM
				cFornec := SC8->C8_FORNECE
				cLoja   := SC8->C8_LOJA
				cDtIni  := SC8->C8_EMISSAO
				cCondPg := SC8->C8_COND
				
				SC1->(dbSetOrder(1))
				SC1->(dbSeek(xFilial("SC1")+SC8->C8_NUMSC+SC8->C8_ITEMSC))
				
				//atualiza o Flag da SC para "integra็ใo com o GCT"
				If Empty(SC1->C1_FLAGGCT)
					RecLock("SC1",.F.)
					SC1->C1_FLAGGCT := "1"
					MsUnlock("SC1")
				Endif
				
				RecLock("SC8",.F.)
				SC8->C8_XGCT := cContrato //Numero aditivo contrato
				SC8->(MsUnLock())
				
				//Grava CNB - Itens Contrato
				DbSelectArea("CNB")
				RecLock("CNB", .T.)
				CNB_FILIAL := xFilial("CNB")
				CNB_NUMERO := cPlanilha
				CNB_ITEM   := StrZero(nItem, 3)
				CNB_PRODUT := SC8->C8_PRODUTO
				CNB_DESCRI := Posicione("SB1",1,xFilial("SB1")+SC8->C8_PRODUTO,"SB1->B1_DESC")
				CNB_UM     := SC8->C8_UM
				CNB_QUANT  := SC8->C8_QUANT
				CNB_VLUNIT := SC8->C8_PRECO
				CNB_VLTOT  := SC8->C8_TOTAL
				CNB_VLFUTU := SC8->C8_TOTAL
				CNB_CONTRA := cContrato
				CNB_DTCAD  := aRet[1]
				CNB_SLDMED := SC8->C8_QUANT
				CNB_SLDREC := SC8->C8_QUANT
				CNB_CONTA  := SC1->C1_CONTA
				CNB_CC     := SC1->C1_CC
				CNB_ITEMCT := SC1->C1_ITEMCTA
				CNB_CLVL   := SC1->C1_CLVL
				CNB_NUMSC  := SC1->C1_NUM
				CNB_ITEMSC := SC1->C1_ITEM
				
				SB1->(dbSetOrder(1))
				SB1->(dbSeek(XFilial("SB1")+SC8->C8_PRODUTO))
				
				For nZ := 1 To Len(aCTBEnt)
					If CNB->(FieldPos("CNB_EC"+aCTBEnt[nZ]+"CR")) > 0
						If SC1->(FieldPos("C1_EC"+aCTBEnt[nZ]+"CR")) > 0
							&("CNB_EC"+aCTBEnt[nZ]+"DB") := SC1->&("C1_EC"+aCTBEnt[nZ]+"DB")
							&("CNB_EC"+aCTBEnt[nZ]+"CR") := SC1->&("C1_EC"+aCTBEnt[nZ]+"CR")
						Else
							&("CNB_EC"+aCTBEnt[nZ]+"DB") := SB1->&("B1_EC"+aCTBEnt[nZ]+"DB")
							&("CNB_EC"+aCTBEnt[nZ]+"CR") := SB1->&("B1_EC"+aCTBEnt[nZ]+"CR")
						EndIf
					EndIf
				Next nZ
				
				CNB->(MsUnlock())
				nItem++
				nVlTtCNA += SC8->C8_TOTAL
				
				//Caio.Santos - FSW - 27/02/2012 - Correcao geracao de log Contrato
				BeginSQL Alias "SC1TMP"
					SELECT C1_NUM, C1_ITEM, C1_PRODUTO
					FROM %Table:SC1% SC1
					WHERE C1_FILIAL = %xFilial:SC1% AND C1_COTACAO = %Exp:SC8->C8_NUM% AND SC1.%NotDel%
				EndSQL
				
				SC1TMP->(dbGoTop())
				
				While !SC1TMP->(EOF())
					
					If SC1TMP->C1_PRODUTO == SC8->C8_PRODUTO
						aComa080 := {SC1TMP->C1_NUM,SC1TMP->C1_ITEM}
						COMA080("COI",aComa080,"COI_DTHCTR","COI_UCTR",/*lEstorno*/,/*cUser*/,"COI_DOCCTR",cContrato)

						//Comentado para libera็ใo dos chamados TGAPV7 e TGAR93					
						//COMA080(SC1TMP->C1_NUM,SC1TMP->C1_ITEM,"COI_DTHCTR","COI_UCTR",/*lEstorno*/,/*cUser*/,"COI_DOCCTR",cContrato)
					EndIf
					
					SC1TMP->(dbSkip())
					
				EndDo
				
				SC1TMP->(dbCloseArea())
				
			End If
			
		End If
		
	Next nY
	
	//Grava CNA - Planilha Contrato
	RecLock("CNA", .T.)
	CNA->CNA_FILIAL := xFilial("CNA")
	CNA->CNA_CONTRA := cContrato
	CNA->CNA_NUMERO := cPlanilha
	CNA->CNA_FORNEC := cFornec
	CNA->CNA_LJFORN := cLoja
	CNA->CNA_DTINI  := aRet[1]
	CNA->CNA_VLTOT  := nVlTtCNA
	CNA->CNA_SALDO  := nVlTtCNA
	CNA->(MsUnLock())
	
	nVlTtCN9 += nVlTtCNA
	nVlTtCNA :=	0
	
	//Grava CNN - Usuario x Contrato
	RecLock("CNN", .T.)
	CNN->CNN_FILIAL := xFilial("CNN")
	CNN->CNN_CONTRA := cContrato
	CNN->CNN_USRCOD := aRet[2]
	CNN->CNN_TRACOD := "001"
	CNN->CNN_GRPCOD := ""
	CNN->(MsUnLock())
	
	//Grava CNC - Fornecedor x Contrato
	RecLock("CNC", .T.)
	CNC->CNC_FILIAL := xFilial("CNC")
	CNC->CNC_NUMERO := cContrato
	CNC->CNC_CODIGO := cFornec
	CNC->CNC_LOJA   := cLoja
	CNC->(MsUnLock())
	
	//Grava CN9 - Cabe็alho Contrato
	RecLock("CN9", .T.)
	CN9->CN9_FILIAL 	:= xFilial("CN9")
	CN9->CN9_NUMERO 	:= cContrato
	CN9->CN9_VLINI  	:= nVlTtCN9
	CN9->CN9_VLATU  	:= nVlTtCN9
	CN9->CN9_SALDO		:= nVlTtCN9
	CN9->CN9_SITUAC		:= "02" // EM ELABORACAO
	CN9->CN9_DTINIC 	:= aRet[1]
	CN9->CN9_CONDPG		:= cCondPg
	CN9->CN9_TPCTO		:= aRet[3]
	CN9->CN9_MOEDA		:= 1
	//--------------------------------------------//
	//Autor: Eric do Nascimento Data:16/02/12     //
	//GAP: 104 Desc.: Atualizar Numero de Processo//
	//--------------------------------------------//
	CN9->CN9_NUMPR		:= SC8->C8_NPROC  // PL
	
	If nOpc == '2'
		CN9->CN9_XREGP      :='2' // Registro de preco = Nao
	Elseif  nOpc == '3'
		CN9->CN9_XREGP      :='1' // Registro de preco = Sim
	Endif
	CN9->CN9_XCOT       := cNumOld
	CN9->(MsUnlock())
	
	CN9->(ConfirmSX8())
	CNA->(ConfirmSX8())
	
	aAdd( aContrGer , {cContrato, cFornec + "/" + cLoja} )
	
Next nX

//Atualizo os dados da Cota็ใo para que as nใo seja possivel analisar os perdedores novamente
//Para isso eu preencho os campos C8_NUMPED e C8_ITEMPED com "XXXX" assim como ้ feito no Padrใo
For nX := 1 to Len(aDadosCot)
	For nY := 1 to Len(aDadosCot[nX])
		dbSelectArea("SC8")
		SC8->(dbsetorder(1)) //C8_FILIAL+C8_NUM+C8_FORNECE+C8_LOJA+C8_ITEM+C8_NUMPRO+C8_ITEMGRD                                                                                             
	
		If SC8->(dbSeek(xFilial("SC8")+cContr+aDadosCot[nX][nY][2]+aDadosCot[nX][nY][3]+aDadosCot[nX][nY][13]))
			RecLock("SC8",.F.)
			SC8->C8_NUMPED  := Repl("X",Len(SC8->C8_NUMPED))
			Sc8->C8_ITEMPED := Repl("X",Len(SC8->C8_ITEMPED)) 
			MsUnlock("SC8")
		Endif
			
	Next nY
Next nX

For nX := 1 to Len(aContrGer)
	cMensagem += "Contrato n๚mero: " + aContrGer[nX][1] + " gerado com sucesso para o fornecedor: " + aContrGer[nX][2] + "." + CHR(13)+CHR(10)
Next

If !Empty(aContrGer)
	Aviso( "Gera็ใo de Contrato", cMensagem, {"Ok"} )
EndIf

RestArea(aArea)
Return (.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณCNIA100   บAutor  ณMicrosiga           บ Data ณ  08/07/12   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function ValidaGCT()
Local lRet := .T.
Local aArea := GetArea()

//Valida Codigo de Contrato
DbSelectArea("CN9")
DbSetOrder(1)
If CN9->( DbSeek(xFilial("CN9")+StrZero( Val(MV_PAR02), 15, 0) ) )
	MsgAlert("Numero de Contrato Jแ Existe.")
	lRet := .F.
End If

RestArea(aArea)
Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออออหอออออออัออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณSeparaGanhadorบAutor  ณMicrosiga       บ Data ณ  10/26/11   บฑฑ
ฑฑฬออออออออออุออออออออออออออสอออออออฯออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function SeparaGanhador(aDadosCot, aDadosCompl)
Local aGanhadores 	:= {}
Local aFornecID 	:= {}
Local aFornec		:= {}
Local nX, nY		:= 0

//Verifica ganhadores
For nX := 1 to Len(aDadosCot)
	
	For nY := 1 to Len(aDadosCot[nX])
		
		If !Empty( aDadosCot[nX][nY][1] )
			aAdd( aDadosCot[nX][nY], aDadosCompl[nX][nY][10][2] )
			aAdd( aGanhadores, aDadosCot[nX][nY] )
			
		End If
	Next
	
Next

//Separa Ganhadores por Fornecedor
For nX := 1 to Len(aGanhadores)
	
	nPosFor := aScan( aFornecID, aGanhadores[nX][2] )
	
	If nPosFor = 0
		
		aAdd(  aFornec, {} 								)
		aAdd(  aFornec[Len(aFornec)], aGanhadores[nX]  )
		aAdd( aFornecID, aGanhadores[nX][2] 			)
		
	Else
		
		aAdd( aFornec[nPosFor], aGanhadores[nX] )
		aAdd( aFornecID, aGanhadores[nX][2]     )
		
	End If
	
Next

Return aFornec

/*
User Function CNIA100A(nOpc,cContr)
Local cQuery    := ''
Local nItem     := 0
Local nVlTtCNA  := 0
Local nVlTtCN9  := 0
Local aParam    := {}
Private aRet      := {}

//Abertura das Tabelas de Contrato 
ChkFile("CN9")
ChkFile("CNA")
ChkFile("CNB")
ChkFile("CNN")

DbSelectArea("SC8")

If SC8->C8_XGCT <> ''

aParam    := {}
aRet      := {}

//-- array com o retorno do parambox
AAdd(aRet,dDatabase)   // Data da Assinatura
AAdd(aRet,Space(TAMSX3("CN9_NUMERO")[1]))   	 // Numero do Contrato
AAdd(aRet,Space(15))   	 // Usuario
AAdd(aRet,Space(TamSX3("CN9_TPCTO")[1]))   	 // Tipto Contrato

//-- array com a configuracao do parambox
AAdd(aParam,{1,"Data Assinatura",aRet[1],"@D","","","",50,.T.})
AAdd(aParam,{1,"Nr. Contrato",aRet[2],X3PICTURE("CN9_NUMERO"),"U_ValidaGCT()","","",60,.T.})
AAdd(aParam,{1,"Usuario",aRet[3],"","","USR","",60,.T.})
AAdd(aParam,{1,"Tipo de Contrato",aRet[4],"","","CN1","",60,.T.})

//-- define titulo, indicando o item
cTit1:= "Dados para gera๏ฟฝ๏ฟฝo contrato"
//-- chamada da funcao parambox()
lRet := ParamBox(aParam,cTit1,@aRet,{||.T.},,.T.,80,3)

If ! lRet
Return(.F.)
Endif

//๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝฤฟ
//๏ฟฝReserva o numero de contrato๏ฟฝ
//๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ
If Empty(aRet[2])
cContrato := GetSxENum("CN9","CN9_NUMERO")
Else
cContrato := StrZero( Val(aRet[2]), 15, 0)
EndIf

//๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝฤฟ
//๏ฟฝReserva o numero da planilha๏ฟฝ
//๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ
cPlanilha := GetSxENum("CNA","CNA_NUMERO")


//๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝฤฟ
//๏ฟฝGrava๏ฟฝ๏ฟฝo do Contrato๏ฟฝ
//๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ
Begin Transaction

nItem     := 1

cAliasSC8 := GetNextAlias()
cQuery    := "SELECT C8_NUM, C8_PRODUTO, C8_PRECO, C8_TOTAL, C8_COND, C8_FORNECE,"
cQuery    += "C8_LOJA, C8_EMISSAO,C8_UM, C8_QUANT,B1_DESC, "
cQuery    += "SC8.R_E_C_N_O_ AS RECNOSC8
cQuery    += "FROM "+RetSqlName ("SC8") + " SC8 "
cQuery    += "JOIN "+RetSqlName ("SB1") + " ON B1_COD = C8_PRODUTO "
cQuery    += "WHERE C8_NUM = '" + cContr + "' AND SC8.D_E_L_E_T_ = '' "
cQuery    := ChangeQuery(cQuery)

If Select(cAliasSC8) > 0
(cAliasSC8)->(dbCloseArea())
EndIf

dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasSC8,.T.,.T.)

While (cAliasSC8)->(!EOF())

cNumOld := (cAliasSC8)->C8_NUM
cFornec  := (cAliasSC8)->C8_FORNECE
cLoja    := (cAliasSC8)->C8_LOJA
cDtIni   := (cAliasSC8)->C8_EMISSAO
cCondPg  := (cAliasSC8)->C8_COND

//๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝฤฟ
//๏ฟฝTabela CNB - Itens das planilhas de contratos๏ฟฝ
//๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ
While (cAliasSC8)->(!EOF())  .AND. cNumOld == (cAliasSC8)->C8_NUM
DbSelectArea("CNB")
RecLock("CNB", .T.)
CNB_FILIAL := xFilial("CNB")
CNB_NUMERO := cPlanilha
CNB_ITEM   := StrZero(nItem, 3)
CNB_PRODUT := (cAliasSC8)->C8_PRODUTO
CNB_DESCRI := (cAliasSC8)->B1_DESC
CNB_UM     := (cAliasSC8)->C8_UM
CNB_QUANT  := (cAliasSC8)->C8_QUANT
CNB_VLUNIT := (cAliasSC8)->C8_PRECO
CNB_VLTOT  := (cAliasSC8)->C8_TOTAL
CNB_VLFUTU := (cAliasSC8)->C8_TOTAL
CNB_CONTRA := cContrato
CNB_DTCAD  := aRet[1]
CNB_SLDMED := (cAliasSC8)->C8_QUANT
CNB_SLDREC := (cAliasSC8)->C8_QUANT
CNB->(MsUnlock())
nItem++
nVlTtCNA += (cAliasSC8)->C8_TOTAL


//๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝฤฟ
//๏ฟฝAtualiza o Status do Contrato๏ฟฝ
//๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ
SC8->(DBGOTO((cAliasSC8)->RECNOSC8))
RecLock("SC8", .F.)
SC8->C8_XGCT := cContrato      //Numero aditivo contrato
SC8->(MsUnLock())
(cAliasSC8)->(dbSkip())

Enddo


//๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝฤฟ
//๏ฟฝTabela CNA - Cabe๏ฟฝalho de planilhas de contratos๏ฟฝ
//๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ
RecLock("CNA", .T.)
CNA->CNA_FILIAL := xFilial("CNA")
CNA->CNA_CONTRA := cContrato
CNA->CNA_NUMERO := cPlanilha
CNA->CNA_FORNEC := cFornec
CNA->CNA_LJFORN := cLoja
CNA->CNA_DTINI  := aRet[1]
CNA->CNA_VLTOT  := nVlTtCNA
CNA->CNA_SALDO  := nVlTtCNA
CNA->(MsUnLock())

nVlTtCN9 += nVlTtCNA
nVlTtCNA :=	0


//๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ
//๏ฟฝTabela CNN - Amarra๏ฟฝ๏ฟฝo usuario X contrato๏ฟฝ
//๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ
RecLock("CNN", .T.)
CNN->CNN_FILIAL := xFilial("CNN")
CNN->CNN_CONTRA := cContrato
CNN->CNN_USRCOD := aRet[3]
CNN->CNN_TRACOD := "001"
CNN->CNN_GRPCOD := ""
CNN->(MsUnLock())



//๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝฤฟ
//๏ฟฝTabela CN9 - Contratos๏ฟฝ
//๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ๏ฟฝ
RecLock("CN9", .T.)
CN9->CN9_FILIAL 	:= xFilial("CN9")
CN9->CN9_NUMERO 	:= cContrato
CN9->CN9_VLINI  	:= nVlTtCN9
CN9->CN9_VLATU  	:= nVlTtCN9
CN9->CN9_SALDO		:= nVlTtCN9
CN9->CN9_SITUAC		:= "02" // EM ELABORACAO
CN9->CN9_DTINIC 	:= aRet[1]
CN9->CN9_CONDPG		:= cCondPg
CN9->CN9_TPCTO		:= aRet[4]
CN9->CN9_MOEDA		:= 1
If nOpc == '2'
CN9->CN9_XREGP      :='2' // Registro de preco = Nao
Elseif  nOpc == '3'
CN9->CN9_XREGP      :='1' // Registro de preco = Sim
Endif
CN9->CN9_XCOT       := cNumOld
CN9->(MsUnlock())

Enddo

CN9->(ConfirmSX8())
CNA->(ConfirmSX8())
End Transaction

//Registra operacao na tabela de log
COMA080(SC1->C1_NUM,SC1->C1_ITEM,"COI_DTHCTR","COI_UCTR")

MsgAlert("CONTRATO GERADO COM SUCESSO")

Else
MsgAlert("CONTRATO JA GERADO.")
Return(.F.)
Endif

Return (.T.)
*/

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณCNIA100   บAutor  ณMicrosiga           บ Data ณ  08/07/12   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Exibe tela de parametros para geracao de contrato          บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function GeraGCTParam(aRet)
Local aParam := {}
Local lRet   := .F.

//Array com o retorno do parambox
AAdd(aRet,dDatabase)   						// Data da Assinatura
//AAdd(aRet,GetSXENum("CN9","CN9_NUMERO")/*Space(TAMSX3("CN9_NUMERO")[1])*/)  // Numero do Contrato
AAdd(aRet,Space(15))   	 					// Usuario
AAdd(aRet,Space(TamSX3("CN9_TPCTO")[1]))   // Tipo Contrato

//Array com a configuracao do parambox
AAdd(aParam,{1,"Data Assinatura"	,aRet[1],"@D"						,"",""   ,"",50,.T.})
//AAdd(aParam,{1,"Nr. Contrato"		,aRet[2],X3PICTURE("CN9_NUMERO")	,"ExistChav('CN9')","","",60,.T.})
AAdd(aParam,{1,"Usuario"			,aRet[2],""							,"","USR","",60,.T.})
AAdd(aParam,{1,"Tipo de Contrato"	,aRet[3],""							,"","CN1","",60,.T.})

//Define titulo, indicando o item
cTit1:= "Dados para gera็ใo do contrato"

//Chamada da funcao parambox()
lRet := ParamBox(aParam,cTit1,@aRet,{||.T.},,.T.,80,3)

Return lRet
