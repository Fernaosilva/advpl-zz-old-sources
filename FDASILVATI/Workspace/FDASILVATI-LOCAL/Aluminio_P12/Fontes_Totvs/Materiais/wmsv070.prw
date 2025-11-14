#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'APVT100.CH'
#DEFINE _CRLF CHR(13)+CHR(10)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ WMSV070 | Autor ³ Alex Egydio              ³Data³12.02.2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Conferencia de mercadorias                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function WmsV070(lAltStatus)
Local aAreaAnt		:= GetArea()
//-- Salva todas as teclas de atalho anteriores
Local aSavKey		:= VTKeys()
Local aAreaSDB		:= SDB->(GetArea())
Local aPrdSYS		:= {}
Local aLoteSYS		:= {}
Local aJaConf		:= {}
Local cEndereco		:= Space(Len(SDB->DB_LOCALIZ))
Local cDocto		:= Space(Len(SDB->DB_DOC))
Local cSerie		:= Space(Len(SDB->DB_SERIE))
Local cCarga		:= SDB->DB_CARGA
Local cProduto		:= Space(Len(SDB->DB_PRODUTO))
Local cDescPro		:= ''
Local cLoteCtl		:= ''
Local cServic		:= SDB->DB_SERVIC
Local cTarefa		:= SDB->DB_TAREFA
Local cAtivid		:= SDB->DB_ATIVID
Local cAliasNew		:= 'SDB'
Local cQuery		:= ''
//-- 0=Permanece como antes ate a proxima versao
Local aSize			:= {VTMaxCol()}
Local aUNI			:= {}
Local aTelaAnt		:= {}
//--- Qtde. de tolerancia p/calculos com a 1UM. Usado qdo o fator de conv gera um dizima periodica
Local nToler1UM		:= QtdComp(SuperGetMV("MV_NTOL1UM",.F.,0))
Local cWmsUMI		:= AllTrim(SuperGetMv('MV_WMSUMI',.F.,'0'))
Local nQtdNorma		:= 0

Local cPictQt		:= ''
Local cUM			:= ''
Local cDscUM		:= ''
Local lEncerra		:= .F.
Local lCarga		:= .F.
Local lRet			:= .T.
//-- Se sim leitura atraves codigo de barras, se nao digitacao
Local lDigita		:= (SuperGetMV('MV_DLCOLET',.F.,'N')=='N')
//-- Solicita a confirmacao do lote nas operacoes com radio frequencia
Local lWmsLote		:= SuperGetMv('MV_WMSLOTE',.F.,.F.)
Local lOcorr		:= .F.
Local nMaxConta		:= Val(GetMV('MV_MAXCONT',.F.,'3'))
Local nContagem		:= 0
Local nQtde			:= 0
Local nQtde1UM		:= 0
Local nQtde2UM		:= 0
Local nSeek			:= 0
Local nSeek1		:= 0
Local nItem			:= 0
Local n1Cnt			:= 0
Private cCadastro	:= 'Conferencia'
If	!(cWmsUMI$'0ú1ú2ú3ú4')
	DLVTAviso('WMSV07012','Parametro MV_WMSUMI incorreto...')
	lRet := .F.
	//-- Variavel private definida no programa dlgv001
	lAbandona := .T.
	RestArea(aAreaSDB)
	RestArea(aAreaAnt)
	Return(lRet)
EndIf
//-- Atribui a funcao de JA CONFERIDOS a combinacao de teclas <CTRL> + <Q>
VTSetKey(17,{||WmsV070Con(aJaConf,lOcorr)},'Ja Conferidos')
//-- Indica ao operador o endereco de destino da conferencia
DLVTCabec()
DLVEndereco(0,0,SDB->DB_LOCALIZ,SDB->DB_LOCAL,,,'Va para o Endereco')
If	VTLastKey()==27 .And. DLVTAviso(cCadastro,'Deseja encerrar a conferencia?',{'Sim','Nao'})==1
	lRet := .F.
	//-- Variavel private definida no programa dlgv001
	lAbandona := .T.
EndIf
If	lRet
	DLVTCabec(,.F.,.F.,.T.)
	@ 02, 00 VTSay PadR('Endereco',VTMaxCol())
	@ 03, 00 VTSay PadR(SDB->DB_LOCALIZ,VTMaxCol())
	@ 05, 00 VTSay PadR('Confirme !', VTMaxCol())
	@ 06, 00 VTGet cEndereco Pict '@!' Valid WmsV070End(SDB->DB_LOCALIZ,@cEndereco,lDigita)
	VTRead
	If	VTLastKey()==27 .And. DLVTAviso(cCadastro,'Deseja encerrar a conferencia?',{'Sim','Nao'})==1
		lRet := .F.
		//-- Variavel private definida no programa dlgv001
		lAbandona := .T.
	EndIf
EndIf
If	lRet
	lCarga := WmsCarga(cCarga)
	If	!lCarga
		DLVTCabec(,.F.,.F.,.T.)
		@ 01, 00 VTSay PadR('Documento / Serie',VTMaxCol())
		@ 02, 00 VTGet cDocto Picture '@!'
		@ 02, 12 VTGet cSerie Picture '@!'
		VTRead
		If	VTLastKey()==27 .And. DLVTAviso(cCadastro,'Deseja encerrar a conferencia?',{'Sim','Nao'})==1
			lRet := .F.
			//-- Variavel private definida no programa dlgv001
			lAbandona := .T.
		EndIf
	EndIf
EndIf

If	lRet
	VtAlert('Aguarde... Contando produtos.',cCadastro,.T.,1000,3)
	//-- Adiciona o produto no vetor pq o status ja foi gravado com 3 pelo dlgv001 e a select abaixo filtra status igual a 4
	//-- Formato do vetor aPrdSYS
	//-- [01] = Produto
	//-- [02] = Quantidade registrada pelo sistema
	//-- [03] = Quantidade informada pelo operador
	//-- [04] = Vetor unidimensional contendo os registros do arquivo SDB
	If	!Empty(cDocto)
		If	cDocto==SDB->DB_DOC
			AAdd(aPrdSYS,{SDB->DB_PRODUTO,SDB->DB_QUANT,0,{SDB->(Recno())}})
		EndIf
	Else
		AAdd(aPrdSYS,{SDB->DB_PRODUTO,SDB->DB_QUANT,0,{SDB->(Recno())}})
	EndIf
	#IFDEF TOP
		cAliasNew := GetNextAlias()
		cQuery := " SELECT SDB.R_E_C_N_O_ SDBRECNO"
		cQuery += " FROM " + RetSqlName('SDB')+" SDB"
		cQuery += " WHERE DB_FILIAL = '"+xFilial("SDB")+"'"
		cQuery += " AND DB_ESTORNO  = ' '"
		cQuery += " AND DB_ATUEST   = 'N'"
		cQuery += " AND DB_SERVIC   = '"+cServic+"'"
		cQuery += " AND DB_TAREFA   = '"+cTarefa+"'"
		cQuery += " AND DB_ATIVID   = '"+cAtivid+"'"
		If	lCarga
			cQuery += " AND DB_CARGA = '"+cCarga+"'"
		Else
			If	!Empty(cDocto)
				cQuery += " AND DB_DOC   = '"+cDocto+"'"
				If	!Empty(cSerie)
					cQuery += " AND DB_SERIE = '"+cSerie+"'"
				EndIf
			EndIf
		EndIf
		cQuery += " AND DB_STATUS   = '4'"
		cQuery += " AND DB_LOCALIZ  = '"+cEndereco+"'"
		cQuery += " AND D_E_L_E_T_  = ' '"
		cQuery := ChangeQuery(cQuery)
		DbUseArea(.T.,'TOPCONN',TCGENQRY(,,cQuery),cAliasNew,.F.,.T.)
	#ENDIF
	If	(cAliasNew)->(Eof()) .And. Empty(aPrdSYS)
		If	!Empty(cDocto)
			DLVTAviso('WMSV07001','Documento:'+cDocto+'/'+cSerie+' nao encontrado!')
		Else
			DLVTAviso('WMSV07002','Dados para conferencia nao encontrados!')
		EndIf
		lRet := .F.
		//-- Variavel private definida no programa dlgv001
		lAbandona := .T.
	Else
		//-- Se o operador informou outro documento tira a reserva feita pelo dlgv001
		If	!Empty(cDocto) .And. cDocto!=SDB->DB_DOC
			RecLock('SDB', .F.)  // Trava para gravacao
			SDB->DB_RECHUM := Space(Len(SDB->DB_RECHUM))
			SDB->DB_STATUS := '4'
			SDB->DB_DATA   := CtoD('')
			SDB->DB_HRINI  := Space(Len(SDB->DB_HRINI))
			DbCommit()
		EndIf
		While (cAliasNew)->(!Eof())
			//-- Seta DB_STATUS para Servico em Execucao
			SDB->(MsGoto((cAliasNew)->SDBRECNO))
			RecLock('SDB',.F.)
			SDB->DB_RECHUM := __cUserID
			SDB->DB_STATUS := '3' //Interrompida
			SDB->DB_DATA   := dDataBase
			SDB->DB_HRINI  := Time()
			//-- Inclui produto no array aTotPrdSY
			If	(nSeek:=AScan(aPrdSYS,{|x|x[1]==SDB->DB_PRODUTO})) == 0
				AAdd(aPrdSYS,{SDB->DB_PRODUTO,SDB->DB_QUANT,0,{}})
				nSeek := Len(aPrdSYS)
			Else
				//-- Soma a quantidade
				aPrdSYS[nSeek, 2] += SDB->DB_QUANT
			EndIf
			//-- Inclui nr.do registro do SDB
			AAdd(aPrdSYS[nSeek,4],SDB->(Recno()))
			//-- Inclui lote no array aLoteSYS, para validacao apos a digitacao do lote
			If	AScan(aLoteSYS,SDB->DB_LOTECTL)==0
				AAdd(aLoteSYS,SDB->DB_LOTECTL)
			EndIf
			//-- Libera o registro do arquivo SDB
			MsUnlock()
			(cAliasNew)->(DbSkip())
		EndDo
	EndIf
	DbSelectArea(cAliasNew)
	DbCloseArea()
	RestArea(aAreaSDB)
EndIf
cDscUM	:= ''
cPictQt	:= ''
nItem		:= 0

If	ExistBlock('DLV070PR')
	lRet := ExecBlock('DLV070PR', .F., .F., {cProduto})
EndIf

//-- Inicio da contagem de produtos
While lRet
	aUNI     := {}
	cProduto := Space(Len(SDB->DB_PRODUTO))
	cDescPro := ''
	cLoteCtl := Space(Len(SDB->DB_LOTECTL))
	cUM      := ''
	lEncerra := .F.
	lOcorr   := .F.
	nQtde    := 0
	nSeek    := 0

	//--            1
	//--  01234567890123456789
	//--0 ____Conferencia____
	//--1 Produto
	//--2 PA1
	//--3 NOME DO PRODUTO
	//--4 Lote
	//--5 AUTO000636
	//--6 Quantidade
	//--7     240.00
	
	//-- Escolha do Produto a ser Conferido
	DLVTCabec()
	
	@ 01,00 VTSay PadR('Produto',VTMaxCol())
	@ 02,00 VTGet cProduto Pict '@!' Valid WmsV070Prd(aPrdSYS,@cProduto,@cDescPro,lDigita,lCarga)
	@ 03,00 VTSay PadR(cDescPro,VTMaxCol())
	If	lWmsLote .And. Rastro(cProduto)
		@ 04,00 VTSay PadR('Lote',VTMaxCol())
		@ 05,00 VTGet cLoteCtl Picture PesqPict('SDB','DB_LOTECTL') Valid WmsV070Lot(aLoteSYS,cLoteCtl,lCarga)
	EndIf
	VTRead

	SB1->(DbSetOrder(1))
	lEncerra := ( Empty(cProduto) .Or. SB1->(!MsSeek(xFilial('SB1')+cProduto)) )

	If	!lEncerra

		//-- Indica a unidade de medida utilizada pelas rotinas de -RF-. 1=1a.UM / 2=2a.UM / 3=UNITIZADOR / 4=U.M.I.
		//-- Se db_qtsegum nao estiver preenchido
		If	cWmsUMI $ '2ú3'
			If	(nSeek := ASCan(aPrdSYS,{|x|x[1]==cProduto}))>0
				SDB->(MsGoTo(aPrdSYS[nSeek,4,1]))
				If	SDB->DB_QTSEGUM==0
					cWmsUMI := '1'
				EndIf
			EndIf
		EndIf
		//-- Se parametro MV_WMSUMI = 4, utilizar U.M.I. informada no SB5
		If	cWmsUMI == '4'
			SB5->(DbSetOrder(1))
			SB5->(MsSeek(xFilial('SB5')+cProduto))
			cWmsUMI := SB5->B5_UMIND
			If	!(cWmsUMI$'0ú1ú2ú3ú4')
				cWmsUMI:='0'
			EndIf
		EndIf

		If	cWmsUMI == '3'
			If	nItem==0
				nQtdNorma := DLQtdNorma(cProduto,SDB->DB_LOCAL,SDB->DB_ESTFIS,@cDscUM,.F.)
				nItem := 3
				aAdd(aUNI,{cDscUM})
				aAdd(aUNI,{Posicione('SAH',1,xFilial('SAH')+SB1->B1_SEGUM,'AH_UMRES')})
				aAdd(aUNI,{Posicione('SAH',1,xFilial('SAH')+SB1->B1_UM,   'AH_UMRES')})
				//--            1
				//--  01234567890123456789
				//--0 UNIDADE
				//--1 -------------------
				//--2 PALETE PBRII
				//--3 CAIXA
				//--4 PECA
				//--5 ___________________
				//--6
				//--7  Unidade p/Confer?
				aTelaAnt := VTSave(00, 00, VTMaxRow(), VTMaxCol())
				DLVTRodaPe('Unidade p/Confer?',.F.)
				nItem := VTaBrowse(0,0,VTMaxRow()-3,VTMaxCol(),{'Unidade'},aUNI,{VTMaxCol()},,nItem)
				VTRestore(00, 00, VTMaxRow(), VTMaxCol(), aTelaAnt)
				If	nItem<=0
					nItem := 3
				EndIf
				cDscUM := aUNI[nItem,1]
				If	nItem == 1
					cPictQt:= '@R 9999999999'
					cUM    := ''
				ElseIf nItem == 2
					cPictQt:= PesqPict('SDB','DB_QTSEGUM')
					cUM    := SB1->B1_SEGUM
				ElseIf nItem == 3
					cPictQt:= PesqPict('SDB','DB_QUANT')
					cUM    := SB1->B1_UM
				EndIf
				If	!Empty(cUM)
					SAH->(DbSetOrder(1))
					SAH->(MsSeek(xFilial('SAH')+cUM))
					cDscUM := PadR(SAH->AH_UMRES,VTMaxCol())
				EndIf
			EndIf
		Else
			If	cWmsUMI $ '0ú1'
				cPictQt:= PesqPict('SDB','DB_QUANT')
				cUM    := SB1->B1_UM
			ElseIf cWmsUMI == '2'
				cPictQt:= PesqPict('SDB','DB_QTSEGUM')
				cUM    := SB1->B1_SEGUM
			EndIf
			SAH->(DbSetOrder(1))
			SAH->(MsSeek(xFilial('SAH')+cUM))
			cDscUM := PadR(SAH->AH_UMRES,VTMaxCol())
		EndIf
		@ 06,00 VTSay PadR('Qtde '+cDscUM,VTMaxCol())
		@ 07,00 VTGet nQtde Picture cPictQt Valid WmsV070Qtd(@nQtde,cProduto)
		VTRead
		If	VTLastKey()==27 .And. DLVTAviso(cCadastro,'Deseja encerrar a conferencia?',{'Sim','Nao'})==1
			lEncerra  := .T.
		EndIf
	EndIf

	If	lEncerra
		//-- Verifica se ha ocorrencias
		For n1Cnt := 1 To Len(aPrdSYS)
			If	aPrdSYS[n1Cnt,2]!=aPrdSYS[n1Cnt,3] .And. ABS(QtdComp(aPrdSYS[n1Cnt,2]-aPrdSYS[n1Cnt,3])) > nToler1UM
				lOcorr := .T.
				Exit
			EndIf
		Next
		If	lOcorr
			nContagem += 1
			For n1Cnt := 1 To Len(aJaConf)
				aJaConf[n1Cnt,2]:=0
				aJaConf[n1Cnt,3]:=0
			Next

			If	nContagem >= nMaxConta
				DLVTAviso(cCadastro,'As divergencias encontradas na '+AllTrim(Str(nContagem))+'a. conferencia serao registradas!')
				//-- Grava ocorrencia
				WmsV070Grv(aPrdSYS,cCarga,cDocto,cSerie,nContagem)
				lRet := .F.
				//-- Variavel private definida no programa dlgv001
				lAbandona := .T.
				//-- Variavel definida no programa dlgv001
				lAltStatus := .F.
				Exit
			Else
				If	DLVTAviso(cCadastro,'Divergencias encontradas na '+AllTrim(Str(nContagem))+'a. conferencia!',{'Confere Novamente','Registra Ocorrencia'})==1
					//-- Zera a quantidade informada pelo operador para uma nova contagem
					For n1Cnt := 1 To Len(aPrdSYS)
						aPrdSYS[n1Cnt,3]:=0
					Next
					Loop
				Else
					//-- Grava ocorrencia
					WmsV070Grv(aPrdSYS,cCarga,cDocto,cSerie,nContagem)
					lRet := .F.
					//-- Variavel private definida no programa dlgv001
					lAbandona := .T.
					//-- Variavel definida no programa dlgv001
					lAltStatus := .F.
					Exit
				EndIf
			EndIf
		Else
			//-- Conferencia sem problemas
			WmsV070Grv(aPrdSYS)
			//-- Variavel definida no programa dlgv001
			lAltStatus := .F.
			Exit
		EndIf
	Else
		If	!Empty(cProduto)
			//-- O sistema trabalha sempre na 1a.UM
			If	cWmsUMI == '1'
				nQtde1UM := nQtde
				nQtde2UM := ConvUm(cProduto,nQtde,0,2)
			ElseIf	cWmsUMI == '2'
				//-- Converter de 2a.UM p/ 1a.UM
				nQtde2UM := nQtde
				nQtde    := ConvUm(cProduto,0,nQtde,1)
				nQtde1UM := nQtde
			ElseIf cWmsUMI == '3'
				//-- O nItem corresponde ao item selecionado pela funcao VTaBrowse quando cWmsUMI == '3'
				//-- Converter de U.M.I. p/ 1a.UM
				If	nItem == 1
					nQtde	:= (nQtde*nQtdNorma)
					nQtde1UM := nQtde
					nQtde2UM := ConvUm(cProduto,nQtde,0,2)
				//-- Converter de 2a.UM p/ 1a.UM
				ElseIf nItem == 2
					nQtde2UM := nQtde
					nQtde := ConvUm(cProduto,0,nQtde,1)
					nQtde1UM := nQtde
				EndIf
			EndIf	
			//-- Registra a quantidade informada pelo operador na posicao [03] de aPrdSYS
			nSeek := ASCan(aPrdSYS,{|x|x[1]==cProduto})
			If	nSeek > 0
				aPrdSYS[nSeek,3]+=nQtde
			EndIf
			//-- Registra os produtos JA CONFERIDOS para posterior consulta atraves das teclas <CTRL> + <Q>
			If	( nSeek1 := ASCan(aJaConf,{|x|x[1]==cProduto}) ) == 0
				AAdd(aJaConf,{cProduto,0,0,' '})
				nSeek1 := Len(aJaConf)
			EndIf
			aJaConf[nSeek1,2]+=nQtde1UM
			aJaConf[nSeek1,3]+=nQtde2UM
			aJaConf[nSeek1,4]:=Iif(aPrdSYS[nSeek,2]==aPrdSYS[nSeek,3].Or.ABS(QtdComp(aPrdSYS[nSeek,2]-aPrdSYS[nSeek,3])) <= nToler1UM,' ','*')
		EndIf
	EndIf
EndDo
VTClear()
//-- Restaura as teclas de atalho anteriores
VTKeys(aSavKey)
RestArea(aAreaSDB)
RestArea(aAreaAnt)
Return(lRet)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³WMSV070END| Autor ³ Alex Egydio             ³Data³12.02.2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Valida o endereco                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function WmsV070End(cEnderSYS,cEndereco,lDigita)
Local aAreaAnt	:= GetArea()
Local aAreaSBE	:= SBE->(GetArea())
Local aEndereco	:= {}
Local cTipId	:= ''
Local lRet		:= .T.

If	!lDigita
	cTipId:=CBRetTipo(cEndereco)
	If	cTipId $ "EAN8OU13-EAN14-EAN128"
		lRet := .T.
	Else
		If	cTipId=='02'
			aEndereco := CBRetEti(cEndereco,'02')
		EndIf
		If	Empty(aEndereco)
			DLVTAviso('WMSV07003','Etiqueta invalida!')
			VTKeyBoard(chr(20))
			lRet := .F.
		Else
			cEndereco := PadR(aEndereco[1],Len(SDB->DB_LOCALIZ))
		EndIf
	EndIf
EndIf
If	lRet
	If	cEndereco!=cEnderSYS
		DLVTAviso('WMSV07004','Endereco incorreto!')
		VTKeyBoard(chr(20))
		lRet := .F.
	EndIf
EndIf
If	lRet
	SBE->(DbSetOrder(9))
	If	SBE->( ! MsSeek(xFilial('SBE')+cEndereco))
		DLVTAviso('WMSV07005','O Endereco '+cEndereco+' nao esta cadastrado!')
		VTKeyBoard(chr(20))
		lRet := .F.
	EndIf
EndIf
RestArea(aAreaSBE)
RestArea(aAreaAnt)
Return(lRet)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³WMSV070PRD| Autor ³ Alex Egydio             ³Data³12.02.2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Valida o produto                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function WmsV070Prd(aPrdSYS,cProduto,cDescPro,lDigita,lCarga)
Local aAreaAnt	:= GetArea()
Local aAreaSB1	:= SB1->(GetArea())
Local aProduto	:= {}
Local aRetPE	:= {}

Local cTipId	:= ''
Local lRet		:= .T.

If	ExistBlock('DLV070VL')
	aRetPE   := ExecBlock('DLV070VL', .F., .F., {cProduto, aPrdSYS, lDigita})
	lRet     := aRetPE[1]
	cProduto := aRetPE[2]
	cDescPro := aRetPE[3]
Else
	If	!lDigita
		cTipId:=CBRetTipo(cProduto)
		If	cTipId $ "EAN8OU13-EAN14-EAN128"
			aProduto := CBRetEtiEAN(cProduto)
		Else
			aProduto := CBRetEti(cProduto,'01')
		EndIf
		If	Empty(aProduto)
			DLVTAviso('WMSV07006','Etiqueta invalida!')
			VTKeyBoard(chr(20))
			lRet := .F.
		Else
			cProduto := aProduto[1]
		EndIf
	EndIf
	If	lRet
		SB1->(DbSetOrder(1))
		If	SB1->(MsSeek(xFilial('SB1')+cProduto))
			cDescPro := SB1->B1_DESC
		Else
			DLVTAviso('WMSV07007','O produto '+AllTrim(cProduto)+' nao esta cadastrado!')
			VTKeyBoard(chr(20))
			lRet := .F.
		EndIf
	EndIf
	If	lRet
		If	ASCan(aPrdSYS,{|x|x[1]==cProduto})==0
			DLVTAviso('WMSV07008','O produto '+AllTrim(cProduto)+' nao consta '+Iif(lCarga,'na carga','no documento'))
			VTKeyBoard(chr(20))
			lRet := .F.
		EndIf
	EndIf
EndIf
RestArea(aAreaSB1)
RestArea(aAreaAnt)
Return(lRet)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³WMSV070QTD| Autor ³ Alex Egydio             ³Data³12.02.2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Valida a quantidade                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function WmsV070Qtd(nQtde,cProduto)
Local lRet	:= (nQtde>0)
Local aRetPE:= {}
If ExistBlock('DV070QTD')
	aRetPE:= ExecBlock('DV070QTD', .F., .F., {lRet, nQtde, cProduto})
	lRet	:= aRetPE[01]
	nQtde	:= aRetPE[02]
EndIf
Return lRet
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³WMSV070GRV| Autor ³ Alex Egydio             ³Data³12.02.2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Confirma itens conferidos ou gera ocorrencia               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function WmsV070Grv(aPrdSYS,cCarga,cDocto,cSerie,nContagem)
Local n1Cnt		:= 0
Local n2Cnt		:= 0
//-- Ocorrencia
Local aOcorr	:= {}
Local aLog		:= {}
Local cLogFile	:= ''
Local lOcorr	:= .F.
Local lRet		:= .F.
//--- Qtde. de tolerancia p/calculos com a 1UM. Usado qdo o fator de conv gera um dizima periodica
Local nToler1UM	:= QtdComp(SuperGetMV("MV_NTOL1UM",.F.,0))
Local cWmsDoc	:= SuperGetMV('MV_WMSDOC',.F.,'')
Local nHandle	:= 0

Private lAutoErrNoFile := .T.

Begin Transaction
For n1Cnt := 1 To Len(aPrdSYS)
	lOcorr := aPrdSYS[n1Cnt,2]!=aPrdSYS[n1Cnt,3] .And. ABS(QtdComp(aPrdSYS[n1Cnt,2]-aPrdSYS[n1Cnt,3])) > nToler1UM
	If	lOcorr
		AAdd(aOcorr,{aPrdSYS[n1Cnt,1],aPrdSYS[n1Cnt,2],aPrdSYS[n1Cnt,1],aPrdSYS[n1Cnt,3]})
	EndIf
	For n2Cnt := 1 To Len(aPrdSYS[n1Cnt,4])
		SDB->(MsGoTo(aPrdSYS[n1Cnt,4,n2Cnt]))
		RecLock('SDB',.F.)
		SDB->DB_DATAFIM:= dDataBase
		SDB->DB_HRFIM  := Time()
		If	lOcorr
			SDB->DB_STATUS := '2'
			SDB->DB_ANOMAL := 'S'
			If	Empty(cCarga) .And. Empty(cDocto)
				cDocto := SDB->DB_DOC
			EndIf
		Else
			SDB->DB_STATUS := '1'
		EndIf
		MsUnLock()
	Next
Next
End Transaction	

If	Len(aOcorr)>0
	VTAlert('Aguarde... Gerando o LOG.','Processamento', .T., 3000, 3)
	If	!Empty(cCarga)
		cLogFile := "RF" + PadR(cCarga,6) + ".LOG"
	Else
		cLogFile := "RF" + PadR(cDocto,6) + ".LOG"
	EndIf	
	//-- MV_WMSDOC - Define o diretorio onde serao armazenados os documentos/logs gerados pelo WMS.
	//-- Este parametro deve estar preenchido com um diretorio criado abaixo do RootPath.
	//-- Exemplo: Preencha o parametro com \WMS para o sistema mover o log de ocorrencias do diretorio
	//-- C:\MP8\SYSTEM p/o diretorio C:\MP8\WMS
	If	!Empty(cWmsDoc)
		cWmsDoc := AllTrim(cWmsDoc)
		If	Right(cWmsDoc,1)$"/\"
			cWmsDoc := Left(cWmsDoc,Len(cWmsDoc)-1)
		EndIf
		cLogFile := cWmsDoc+"\"+cLogFile
	EndIf
	//-- Gera array Log
	AutoGrLog(OemToAnsi("Microsiga Protheus WMS - LOG de Ocorrencias na Conferencia (") + cLogFile + ")")
	AutoGrLog(OemToAnsi("Log gerado em ") + DtoC(dDataBase) + OemToAnsi(", as ") + Time())
	AutoGrLog(OemToAnsi("Usuario: ") + AllTrim(SubStr(cUsuario,7,15)))
	If !Empty(cCarga)
		AutoGrLog(OemToAnsi("Carga: ") + AllTrim(cCarga))
	Else
		AutoGrLog(OemToAnsi("Documento: ") + AllTrim(cDocto) + " / Serie: " + AllTrim(cSerie))
	EndIf
	AutoGrLog(OemToAnsi("Contagem no.: ") + AllTrim(Str(nContagem)))
	AutoGrLog(If(Len(aOcorr)>1, OemToAnsi("Ocorrencias (") + AllTrim(Str(Len(aOcorr))) + ") : ", OemToAnsi("Ocorrencia :")))
	AutoGrLog("--------------------------------------++--------------------------------")
	AutoGrLog(PadC("Contagem do Sistema",38)+"||"+PadC("Contagem do Usuario",32))
	AutoGrLog("-----+-----------------+--------------++-----------------+--------------")
	AutoGrLog(PadR("Item",5)+"|"+PadR("Produto",17)+"|"+PadR("Quantidade",14)+"||"+PadR("Produto",17)+"|"+PadR("Quantidade",14))
	AutoGrLog("-----+-----------------+--------------++-----------------+--------------")
	For n1Cnt := 1 To Len(aOcorr)
		AutoGrLog(StrZero(n1Cnt,3) + "  |" +  PadR(aOcorr[n1Cnt,1],16) + " | " + Transform(aOcorr[n1Cnt,2],'@E 999999999.99') + " ||" + PadR(aOcorr[n1Cnt,3],16) + " | " + Transform(aOcorr[n1Cnt,4],'@E 999999999.99'))
	Next
	AutoGrLog("-----+-----------------+--------------++-----------------+--------------")
	//-- Grava Arquivo Log
	aLog := GetAutoGRLog()
	If	!File(cLogFile)
		If	(nHandle := MSFCreate(cLogFile,0)) <> -1
			lRet := .T.
		EndIf
	Else
		If	(nHandle := FOpen(cLogFile,2)) <> -1
			FSeek(nHandle,0,2)
			lRet := .T.
		EndIf
	EndIf
	If	lRet
		For n1Cnt := 1 To Len(aLog)
			FWrite(nHandle,aLog[n1Cnt]+_CRLF)
		Next
		FClose(nHandle)
	EndIf
	DLVTAviso('WMSV07009','O LOG '+cLogFile+' foi gerado. Entre em contato com seu Supervisor.')
	VTClear()
EndIf
Return NIL
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³WMSV070LOT| Autor ³ Alex Egydio             ³Data³12.02.2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Valida o lote                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function WmsV070Lot(aLoteSYS,cLoteCtl,lCarga)
Local lRet := .T.
If	Empty(cLoteCtl)
	lRet := .F.
Else
	If	Len(aLoteSYS)>0 .And. AScan(aLoteSYS,cLoteCtl)==0
		DLVTAviso('WMSV07010','O lote '+AllTrim(cLoteCtl)+' nao consta '+Iif(lCarga,'na carga','no documento')+' atual!')
		lRet := .F.
	EndIf
EndIf
Return(lRet)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³WMSV070CON| Autor ³ Alex Egydio             ³Data³12.02.2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Consulta produtos conferidos                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpA1 = vetor dos produtos ja conferidos                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function WmsV070Con(aJaConf)
Local aCab		:= {'Produto','Quantidade','Quant.2aUM',' '}
Local aSize		:= {Len(SDB->DB_PRODUTO), Len(aCab[2]), Len(aCab[3]), Len(aCab[4])}
Local aTelaAnt	:= VTSave(00, 00, VTMaxRow(), VTMaxCol())
If	Len(aJaConf) > 0
	//--            1
	//--  01234567890123456789
	//--0 Produto    |Quantidade|Quant.2aUM|
	//--1 -----------|----------|----------|-
	//--2 PA1        |       240|*
	//--3 PA2        |       240|*
	//--4
	//--5 ___________________
	//--6
	//--7 * Divergente
	VTClear()
	DLVTRodaPe('* Divergente',.F.)
	VTaBrowse(00, 00, VTMaxRow()-3, VTMaxCol(), aCab, aJaConf, aSize)
	VTRestore(00, 00, VTMaxRow(), VTMaxCol(), aTelaAnt)
Else
	DLVTAviso('WMSV07011','Nenhum produto conferido...')
EndIf
Return NIL
