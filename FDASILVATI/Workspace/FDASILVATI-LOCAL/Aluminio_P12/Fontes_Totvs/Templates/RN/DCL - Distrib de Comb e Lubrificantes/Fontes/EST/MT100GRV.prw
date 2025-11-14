#Include 'Protheus.ch'

//-------------------------------------------------------------------
/*/{Protheus.doc} MT100GRV
Legado da execuação do Template
@return   Nil

@author   José Eulálio
@since    30.04.2014
@version  P11
/*/
//-------------------------------------------------------------------
Template Function MT100GRV()

Local _lRet	:= .T.

// Ponto de entrada mantido para compatibilizacao. A regra deste ponto de 
// entrada foi movida para o T_Function PrcEstZero e chamada pelo ponto de 
// entrada SD1100Ipara garantir a correta atualizacao do custo das notas
// fiscais de saida com base no custo da producao que foi apontada.

Return (_lRet)


//-------------------------------------------------------------------
/*/{Protheus.doc} PrcEstZero
Atualiza movimento provisório quando o parâmetro MV_ESTZERO está ativo e TES que atualiza estoque
@return   Nil

@author   José Eulálio
@since    30.04.2014
@version  P11
/*/
//-------------------------------------------------------------------
Template Function PrcEstZero(cOper)

Local _nPosCod		:= aScan(aHeader,{|x| Upper(Alltrim(x[2])) == "D1_COD"		})
Local _nPosTes		:= aScan(aHeader,{|x| Upper(Alltrim(x[2])) == "D1_TES"		})
Local _nPosQtd		:= aScan(aHeader,{|x| Upper(Alltrim(x[2])) == "D1_QUANT"	})		
Local _nPosItem		:= aScan(aHeader,{|x| Upper(Alltrim(x[2])) == "D1_ITEM"		})
Local aAreaSF4		:= SF4->(GetArea())
Local aArea			:= GetArea()
Local _lRet			:= .T.
Local nX

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Processo de recebimento de Produtos com Estoque Zero         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If (cTipo == 'N') 
	For nX := 1 to Len(aCols)
		IF Alltrim(aCols[nX,_nPosCod]) $ SUPERGETMV('MV_ESTZERO',.F.,'  ')
			SF4->(DbSetOrder(1))
			IF SF4->(DbSeek(xFilial('SF4')+aCols[nX,_nPosTes])) .AND. SF4->F4_ESTOQUE =='S'			
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Inclusao e Alteracao       ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				IF cOper == 1
					_lRet := MT100est(aCols[nX,_nPosCod],aCols[nX,_nPosQtd],nX)
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Exclusao                   ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				ElseIf cOper == 2
					_lRet := ExcPrvMov(CA100FOR+CLOJA+Alltrim(CNFISCAL)+CSERIE+aCols[nX,_nPosItem])
				EndIf
			EndIf
		EndIf
	Next
EndIf

RestArea(aAreaSF4)		
RestArea(aArea)

Return (_lRet)

//-------------------------------------------------------------------
/*/{Protheus.doc} MT100est
Atualiza movimento provisório quando o parâmetro MV_ESTZERO está ativo e TES que atualiza estoque
@return   Nil

@author   José Eulálio
@since    28.04.2014
@version  P11
/*/
//-------------------------------------------------------------------
Static Function MT100est(cProduto,nQtde,nPosAcols)

Local aEstZero		:= {}
Local oSize
Local nValor		:= 0
Local nX			:= 1
Local lRet			:= .F.
Local nPosLocal		:= aScan(aHeader,{|x| Upper(alltrim(x[2])) == "D1_LOCAL"})
Local cLocal		:= aCols[nX,nPosLocal]
Local cChave		:= xFilial("SD3")+cProduto+cLocal+DTOS(DDEMISSAO)
Local aChave		:= {}
Local oOk			:= LoadBitMap(GetResources(), "LBOK")
Local oNo			:= LoadBitMap(GetResources(), "LBNO")
Local aHeadSD3		:= {}
Local aColsSD3		:= {}
Local cTMPRVDEV		:= T_GetTMPRV("DEV")
Local cFilSD3		:= xFilial("SD3")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Calcula dimensões                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oSize := FwDefSize():New()             
oSize:aWorkArea := {000,000, 250, 110 }
oSize:AddObject( "CABECALHO",  100, 20, .T., .T. )	// Totalmente dimensionavel
oSize:AddObject( "GETDADOS" ,  100, 80, .T., .T. )	// Totalmente dimensionavel 
oSize:lProp		:= .T. 								// Proporcional             
oSize:aMargins	:= { 3, 3, 3, 3 }					// Espaco ao lado dos objetos 0, entre eles 3 
oSize:Process()										// Dispara os calculos   

aHeadSD3 := {" ",RetTitle("D3_DOC"),RetTitle("D3_EMISSAO"),RetTitle("D3_COD"),RetTitle("D3_QUANT")}

SD3->(DbSetOrder(7))	//D3_FILIAL+D3_COD+D3_LOCAL+DTOS(D3_EMISSAO)+D3_NUMSEQ
If SD3->(DbSeek(cChave))
	
	While SD3->(!EoF())  .And. SD3->(D3_FILIAL+D3_COD+D3_LOCAL+DTOS(D3_EMISSAO)) == cChave
		If SD3->(D3_FILIAL+D3_COD+D3_X_TMT+D3_TM) == cFilSD3+cProduto+"PR"+cTMPRVDEV .And. SD3->D3_ESTORNO <> "S" .And. Empty(SD3->D3_CHAVEF1)
			aAdd(aColsSD3,{.F.,SD3->D3_DOC,DToC(SD3->D3_EMISSAO),SD3->D3_COD,SD3->D3_QUANT})
			aAdd(aChave,SD3->D3_T_SF2)
		EndIf
		SD3->(DbSkip()) 
	EndDo
	
EndiF		
If !Empty(aColsSD3)
		
	DEFINE MSDIALOG oDlg FROM 100,100 TO 400,595 TITLE 'Ajuste de Movimento Provisório' Of oMainWnd PIXEL //"Ajuste de Movimento Provisório"
	@ oSize:GetDimension("CABECALHO","LININI") ,oSize:GetDimension("CABECALHO","COLINI") SAY RetTitle("D1_ITEM")+": "+ Alltrim(Str(nPosAcols)) OF oDlg PIXEL SIZE 50,09 // XXX Ajustar item
	@ oSize:GetDimension("CABECALHO","LININI") ,oSize:GetDimension("CABECALHO","COLINI")+80 SAY RetTitle("D1_COD")+": "+cProduto OF oDlg PIXEL SIZE 50,09
	@ oSize:GetDimension("CABECALHO","LININI") ,oSize:GetDimension("CABECALHO","COLINI")+143 SAY RetTitle("D1_QUANT")+": "+ AllTrim(Str(nQtde)) OF oDlg PIXEL SIZE 50,09
	  
   oBrowse := TWBrowse():New(oSize:GetDimension("GETDADOS","LININI"),oSize:GetDimension("GETDADOS","COLINI"),;
   								 oSize:GetDimension("GETDADOS","COLEND"),oSize:GetDimension("GETDADOS","LINEND"),,aHeadSD3,,oDlg,,,,,,,,,,,,.F.,,.T.,,.F.,,,)
    		
   	oBrowse:SetArray(aColsSD3)
   	oBrowse:bLine := {|| {If(aColsSD3[oBrowse:nAt,1],oOk,oNo),aColsSD3[oBrowse:nAt,2],aColsSD3[oBrowse:nAt,3],aColsSD3[oBrowse:nAt,4],aColsSD3[oBrowse:nAt,5]}}
	oBrowse:bLDblClick := {|| aColsSD3[oBrowse:nAt,1] := !aColsSD3[oBrowse:nAt,1]}
 			
	ACTIVATE MSDIALOG oDlg CENTERED ON INIT EnchoiceBar(oDlg,{||IIF(lRet := ajustMvPrv(aColsSD3,nPosAcols,aChave),(nOpcA:=1,oDlg:End()),(nOpcA:=0))},{||oDlg:End()},,)

Else
	DbSelectArea('SB1')
	SB1->(DbSetOrder(1))
	If SB1->(DbSeek(xFilial('SB1')+cProduto)) .And. SB1->B1_TOLER == 100
		lRet := .T.
	Else
		Help(,,"DCLEST_Help",,'Não foi possível localizar o movimento associado.',1,0)
		lRet := .F.
	EndIf
EndIf

Return lRet
//-------------------------------------------------------------------
/*/{Protheus.doc} ajustMvPrv
Valida e atualização movimento provisório na SD3
@return   Nil

@author   José Eulálio
@since    29.04.2014
@version  P11
/*/
//-------------------------------------------------------------------
Function ajustMvPrv(aColsSD3,nPosAcols,aChave)
Local lRet			:= .T.
Local lResp			:= .T.
Local lSel			:= .F.
Local nX			:= 0
Local nTotal		:= 0
Local nToler		:= 0 
Local nDif			:= 0
Local nPosCod		:= aScan(aHeader,{|x| Upper(alltrim(x[2])) == "D1_COD"})
Local nPosQnt		:= aScan(aHeader,{|x| Upper(alltrim(x[2])) == "D1_QUANT"})
Local nPosLocal		:= aScan(aHeader,{|x| Upper(alltrim(x[2])) == "D1_LOCAL"})
Local nPosItem		:= aScan(aHeader,{|x| Upper(alltrim(x[2])) == "D1_ITEM"})
Local aEstorna 		:= {}
Local nIndex		:= 0
Local cChaveF1		:= ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Calcula o total dos movimentos PR's selecionados             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nX := 1 to Len(aColsSD3)
	If aColsSD3[nx][1] == .T.
		nTotal := nTotal + aColsSD3[nx][5]
	EndIf	
Next

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se algum movimento PR foi selecionado               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nX := 1 to Len(aColsSD3)
	If aColsSD3[nx][1] == .T.
		lSel := .T.
	EndIf	
Next
If !lSel
	Help(,,"DCLEST_Help",,'Nenhum movimento foi selecionado.',1,0)
	lRet := .F.
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Valida tolerancia do total dos movimentos PR's selecionados  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lRet .And. nTotal <> aCols[nPosAcols][nPosQnt]
	DbSelectArea('SB1')
	SB1->(DbSetOrder(1))
	If (lRet := (SB1->(DbSeek(xFilial('SB1')+(aCols[nPosAcols][nPosCod])+(aCols[nPosAcols][nPosLocal])))))
		nToler := aCols[nPosAcols][nPosQnt]/100 * SB1->B1_TOLER
		If aCols[nPosAcols][nPosQnt] > nTotal
			nDif := aCols[nPosAcols][nPosQnt] - nTotal
		Else
			nDif := nTotal - aCols[nPosAcols][nPosQnt] 
		EndIf
		If nDif > nToler
			lRet := .F.
			Help(,,"DCLEST_Help",,'A somatório dos itens selecionados ('+ AllTrim(Str(nTotal)) +' '+ SB1->B1_UM +') ultrapassou a quantidade de tolerância permitida para este item. Tolerância: '+Alltrim(Str(SB1->B1_TOLER))+'%, Quantidade Original: ('+ AllTrim(Str(aCols[nPosAcols][nPosQnt])) +' '+ SB1->B1_UM +').',1,0)		
		EndIf	
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Realiza a gravacao do movimento PR da entrada e atualizacoes ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lRet
	DbSelectArea('SD3')
	SD3->(DBORDERNICKNAME('DCL_D3F2'))//D3_FILIAL+D3_T_SF2
	nIndex := IndexOrd()
	cChaveF1 := CA100FOR+CLOJA+Alltrim(CNFISCAL)+CSERIE+aCols[nPosAcols][nPosItem]
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Gera o Provisorio para baixa da entrada                      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	lRet := EntPrvMov(cChaveF1,nPosAcols,nTotal)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualiza Provisorio (PR) gerado pela NF Saida                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lRet
		For nX :=1 to Len(aColsSD3)
			If aColsSD3[nx][1] == .T. .And. SD3->(DbSeek(xFilial('SD3')+aChave[nx])) .And. SD3->D3_ESTORNO <> "S"
				RecLock("SD3",.F.)
					SD3->D3_CHAVEF1 := cChaveF1
				MsUnlock()
			EndIf
		Next
	EndIf
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} EntPrvMov
Incluir um movimento provisório de requisição para realizar a baixa do
saldo em estoque gerado pela Inclusão do Documento de Entrada. Apenas
para produtos com conceito de Estoque Zero (MV_ESTZERO).
@author   robson.ribeiro
@since    06.02.2017
@version  P11
/*/
//-------------------------------------------------------------------
Static Function EntPrvMov(cChave,nPosAcols,nTotal)

Local cTMPRVREQ		:= T_GetTMPRV("REQ")
Local aVetor		:= {}
Local aArea			:= GetArea()
Local nPosCod		:= aScan(aHeader,{|x| Upper(alltrim(x[2])) == "D1_COD"})
Local nPosQnt		:= aScan(aHeader,{|x| Upper(alltrim(x[2])) == "D1_QUANT"})
Local nPosLocal		:= aScan(aHeader,{|x| Upper(alltrim(x[2])) == "D1_LOCAL"})
Local nPosItem		:= aScan(aHeader,{|x| Upper(alltrim(x[2])) == "D1_ITEM"})
Local nPosDtDig		:= aScan(aHeader,{|x| Upper(alltrim(x[2])) == "D1_DTDIGIT"})
Local lRet			:= .T.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Gera o movimento de baixa da quantidade do Doc. Entrada      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aADD(aVetor,{"D3_FILIAL"	,xFilial("SD3")					,NIL})
aADD(aVetor,{"D3_TM"		,cTMPRVREQ						,NIL})
aADD(aVetor,{"D3_COD"		,aCols[nPosAcols][nPosCod]		,NIL})
aADD(aVetor,{"D3_DOC"		,CNFISCAL						,NIL})
aADD(aVetor,{"D3_QUANT"		,nTotal							,NIL})
aADD(aVetor,{"D3_LOCAL"		,aCols[nPosAcols][nPosLocal]	,NIL})
aADD(aVetor,{"D3_EMISSAO"	,aCols[nPosAcols][nPosDtDig]	,NIL})
aADD(aVetor,{"D3_X_TMT"		,"PR"							,NIL})
aADD(aVetor,{"D3_CHAVEF1"	,cChave							,NIL})

lMsErroAuto := .F.
MSExecAuto({|x,y| mata240(x,y)},aVetor,3) //Inclusao de Internos

If lMsErroAuto
	MostraErro()
	lRet := .F.
EndIf

RestArea(aArea)

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} GetTMPRV
Retorna o TM para movimento Provisório
@author   robson.ribeiro
@since    06.02.2017
@version  P11
/*/
//-------------------------------------------------------------------
Template Function GetTMPRV(cTipo)

Local aArea		:= GetArea()
Local cTmpPrv	:= SuperGetMv('MV_TMPRV',,'')
Local nTamF5	:= TamSX3("F5_CODIGO")[1]
Local cRet		:= ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Parametro deve ser preenchido da seguinte forma DEV/REQ      ³
//³ Exemplo: 007/501 - Primeiro o TM de DEV depois de REQ.       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cTipo == "REQ"
	cRet := SubStr(cTmpPrv,nTamF5 + 2)
ElseIf cTipo == "DEV"
	cRet := SubStr(cTmpPrv,1,nTamF5)
EndIf

RestArea(aArea)

Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} ExcPrvMov
Exclui um movimento provisório de requisição para realizar a baixa do
saldo em estoque gerado pela Inclusão do Documento de Entrada. Apenas
para produtos com conceito de Estoque Zero (MV_ESTZERO).
@author   robson.ribeiro
@since    06.02.2017
@version  P11
/*/
//-------------------------------------------------------------------
Static Function ExcPrvMov(cChave)

Local aArea			:= GetArea()
Local aEstorna		:= {}
Local lRet			:= .T.
Local aRecnos		:= {}
Local nX

Private lMsErroAuto	:= .F.

dbSelectArea("SD3")
SD3->(DBORDERNICKNAME('DCL_D3F1')) // D3_FILIAL+D3_CHAVEF1

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Guarda os registros referentes a NF                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If SD3->(DbSeek(xFilial('SD3')+cChave))
	While !(SD3->(Eof())) .And. cChave == Alltrim(SD3->D3_CHAVEF1)
		If SD3->D3_ESTORNO <> 'S'
			Aadd(aRecnos,{ SD3->(Recno()) , IIf(Empty(SD3->D3_T_SF2),.T.,.F.) })
		EndIf
		SD3->(dbSkip())
	EndDo
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Limpa flag do PR gerado na inclusao da NF Saida              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nX := 1 To Len(aRecnos)
	SD3->(dbGoTo(aRecnos[nX][1]))
	If !aRecnos[nX][2]
		RecLock("SD3",.F.)
			SD3->D3_CHAVEF1 := ""
		MsUnlock()
	EndIf
Next nX

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Realiza o estorno do PR gerado na inclusao da NF Entrada     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nX := 1 To Len(aRecnos)
	SD3->(dbGoTo(aRecnos[nX][1]))
	If aRecnos[nX][2]
		Aadd(aEstorna,{"D3_FILIAL"	,xFilial("SD3")	,NIL})
		Aadd(aEstorna,{"D3_NUMSEQ"	,SD3->D3_NUMSEQ	,NIL})
		Aadd(aEstorna,{"D3_CHAVE"	,SD3->D3_CHAVE	,NIL})
		Aadd(aEstorna,{"D3_COD"		,SD3->D3_COD	,NIL})
		Aadd(aEstorna,{"INDEX"		,4		 		,Nil})
			
		MsExecAuto({|a,b| Mata240(a,b)},aEstorna,5)//Realiza o Estorno do Documento
	
		If lMsErroAuto
			Mostraerro()
			lRet := .F.
		EndIf
	EndIf
Next nX

RestArea(aArea)

Return lRet