#INCLUDE "CALX081.ch"
#INCLUDE "FIVEWIN.CH"

/*/
Alteracao: Fernando Roquete
Data:  21/11/02
Programa:Manutencao  do Pedido de Vendas
/*/

Template Function Calx081(nOpc)

Local nCntFor, _ni, i, nn
Local bCampo      := {|nCPO| Field(nCPO)}
Local nOrdSx3     := 0
Private nCasasTam := 8, nCasasDec := 2, cMascVet := ""
Private aTELA[0][0], aGETS[0], Continua:=0

CHKTEMPLATE("CAL")

DbSelectArea("SX3")
nOrdSx3 := IndexOrd()
DbSetOrder(2)
DbSeek("C6_PRCVEN")
nCasasTam 	:= SX3->X3_TAMANHO
nCasasDec 	:= SX3->X3_DECIMAL
cMascVet  	:= SX3->X3_PICTURE
DbSetOrder(nOrdSx3)

aTamSX3    := TamSX3("G1_QUANT")
_nDecimal  := aTamSX3[2]
_Apropri   := GetMV("MV_LOCPROC")
cTitulo    := STR0001 //"P E D I D O   D E   V E N D A "

Do Case
	Case nOpc == 3      // Incluir
		nOpcE := 3
		nOpcG := 3
	Case nOpc == 4      // Alterar
		nOpcE := 4
		nOpcG := 3
		If LAB->LAB_CANCEL == "S" .or. LAB->LAB_BLOQ == "S"
			MsgStop(STR0002) //"Pedido cancelado/Bloqueado, nao pode ser alterado."
			Return(.F.)
		Endif
		
		dbSelectArea("SC5")
		dbSetorder(1)
		dbSeek(xFilial("SC5") + LAB->LAB_NUM,.F.)
		If Found() .And. !Empty(SC5->C5_NOTA)
			MsgStop(STR0003) //"Pedido ja faturado, nao pode ser alterado."
			Return(.F.)
		Endif
		
	Case nOpc == 2  // Visualizar
		nOpcE := 2
		nOpcG := 2
	Case nOpc == 5  //  Excluir
		nOpcE := 5
		nOpcG := 5
		
		If LAB->LAB_CANCEL == "S" .or. LAB->LAB_BLOQ == "S"
			MsgStop(STR0004) //"Pedido cancelado/Bloqueado, nao pode ser excluido"
			Return(.F.)
		Endif
		
		dbSelectArea("SC5")
		dbSetorder(1)
		dbSeek(xFilial("SC5") + LAB->LAB_NUM,.F.)
		If Found() .And. !Empty(SC5->C5_NOTA)
			MsgStop(STR0005) //"Pedido ja faturado, nao pode ser excluido"
			Return(.F.)
		Endif
		
	Case nOpc == 6  //  Copia
		nOpcE := 3
		nOpcG := 3
		cTitulo:=cTitulo+STR0006 //" Copia"
		
	Case nOpc == 7  //  Cancelamento
		nOpcE := 2
		nOpcG := 2
		cTitulo:=cTitulo+STR0007 //" Cancelamento"
		
		If LAB->LAB_BLOQ == "S"
			MsgStop(STR0008) //"Pedido ja Bloqueado, nao pode ser cancelado."
			Return(.F.)
		Endif
		
		If LAB->LAB_CANCEL <> "S"
			dbSelectArea("SC5")
			dbSetorder(1)
			dbSeek(xFilial("SC5") + LAB->LAB_NUM,.F.)
			If Found() .And. !Empty(SC5->C5_NOTA)
				MsgStop(STR0009) //"Pedido ja faturado, nao pode ser cancelado."
				Return(.F.)
			Endif
		Endif
		
	Case nOpc == 8  //  Bloqueio
		nOpcE := 2
		nOpcG := 2
		cTitulo:=cTitulo+STR0010 //" Bloqueio"
		
		If LAB->LAB_CANCEL == "S"
			MsgStop(STR0011) //"Pedido ja Cancelado, nao pode ser Bloqueado"
			Return(.F.)
		Endif
		
		If LAB->LAB_BLOQ <> "S"
			dbSelectArea("SC5")
			dbSetorder(1)
			dbSeek(xFilial("SC5") + LAB->LAB_NUM,.F.)
			If Found() .And. !Empty(SC5->C5_NOTA)
				MsgStop(STR0009) //"Pedido ja faturado, nao pode ser cancelado."
				Return(.F.)
			Endif
		Endif
		
EndCase


_lRet  := .t.

While _lRet
	lPrimVez  := .T.
	aHeader   := {}
	aCols     := {}
	aPosCod   := {}
	aTQtdAnt  := {}
	n := 1
	
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Cria variaveis M->????? da Enchoice                          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	aCpoEnchoice := {}
	DbSelectArea("SX3")
	DbSetOrder(1)
	DbSeek("LAB")
	While !Eof() .And. (X3_Arquivo == "LAB")
		If X3USO(x3_Usado) .And. cNivel > X3_Nivel
			AADD(aCpoEnchoice, X3_Campo)
		Endif
		
		wVar  := "M->" + X3_Campo
		If nOpc#6
			&wVar := CriaVar(X3_Campo) // executa x3_relacao
		Endif
		dbSkip()
	End
	
	If nOpc # 3   // se nao for inclusao
		dbSelectArea("LAB")
		For nCntFor := 1 TO FCount()
			M->&(EVAL(bCampo, nCntFor)) := FieldGet(nCntFor)
		Next
	Endif
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Cria aHeader e aCols da GetDados                             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	nVarUso := 0
	dbSelectArea("SX3")
	dbSeek("LAC")
	While !Eof() .And. (X3_Arquivo == "LAC")
		If X3USO(X3_Usado) .And. cNivel > X3_Nivel .And. Alltrim(x3_campo) <> "LAC_NUM"
			nVarUso++
			Aadd(aPosCod , Alltrim(X3_Campo))
			Aadd(aHeader, {TRIM(X3Titulo()), X3_Campo, X3_Picture, ;
			X3_tamanho, X3_Decimal, X3_Valid, X3_Usado, X3_Tipo, ;
			X3_arquivo, X3_Context, X3_Relacao, X3_Reserv})
			wVar  := "M->" + X3_campo
			&wVar := CriaVar(X3_Campo)
		Endif
		dbSkip()
	End
	
	dbSelectArea("LAC")
	If nOpc == 3 // Incluir
		aCols := {Array(nVarUso + 1)}
		aCols[01, nVarUso + 1] := .F.
		For _ni:=1 to nVarUso
			aCols[1,_ni] := CriaVar(aHeader[_ni, 2])
		Next
	Else
		aCols := {Array(nVarUso + 1)}
		aCols[01, nVarUso + 1] := .F.
		For _ni := 1 to nVarUso
			aCols[01, _ni] := CriaVar(aHeader[_ni, 2])
		Next
		dbSelectArea("LAC")
		dbSetOrder(1)
		If dbSeek(xFilial("LAC") + M->LAB_NUM)
			aCols:={}
		Endif
		
		While LAC->LAC_FILIAL + LAC->LAC_NUM == xFilial("LAC") + M->LAB_NUM .And. !Eof()
			AADD(aCols, Array(nVarUso + 1))
			For _ni := 1 to nVarUso
				aCols[Len(aCols), _ni] := If(aHeader[_ni, 10] # "V", FieldGet(FieldPos(aHeader[_ni, 2])),CriaVar(aHeader[_ni, 2]))
			Next
			aCols[Len(aCols), nVarUso + 1] := .F.
			dbSkip()
		End
	Endif
	
	If  nOpc == 6
		M->LAB_NUM      :=  CriaVar("LAB_NUM",.T.)
		M->LAB_EMISSA   :=  CriaVar("LAB_EMISSA",.T.)
	Endif
	
	nReg  := 0
	nOpca := 0
	
	DEFINE MSDIALOG oDlg TITLE cTitulo From 09, 00 To 40, 100 Of oMainWnd
	EnChoice(cAliasEnchoice, nReg, nOpcE,,,, aCpoEnchoice, {015, 001, 130, 390},, 3,,,,,, .F.)
	oGetDados := MsGetDados():New(135, 001, 209, 390, nOpcG, "T_TcLinOk()", cTudOk,"+LAC_ITEM", .T.,,,,,)
	ACTIVATE MSDIALOG oDlg CENTERED ON INIT Ca081Bar(oDlg, {|| If(oGetDados:TudoOk() .And. Obrigatorio(aGets, aTela), oDlg:End(), .F.), nOpca := 1}, {|| oDlg:End(), nOpca := 2}, nOpc)
	
	If nOpca == 1
		If nOpc==7 // cancelamento
			DbSelectArea("LAB")
			DbSetOrder(1)
			If dbSeek(xFilial("LAB") + M->LAB_NUM,.F.)
				If LAB->LAB_CANCEL == "S"
					RecLock("LAB", .F.)
					LAB->LAB_CANCEL := Space(01)
					LAB->LAB_LIBOK  := Space(01)
					MsUnlock()
					_cOpacao	:= 3
				Else
					If Empty(LAB->LAB_NOTA)
						RecLock("LAB", .F.)
						LAB->LAB_CANCEL := "S"
						LAB->LAB_LIBOK  := Space(01)
						MsUnlock()
						_cOpacao	:= 1
					Endif
				Endif
			Endif
			
			LIMPA_C9()
			ALTERA_C5()
			ALTERA_C6()
			
		Endif
		
		If nOpc == 8 // Bloqueio
			DbSelectArea("LAB")
			DbSetOrder(1)
			If dbSeek(xFilial("LAB") + M->LAB_NUM,.F.)
				If LAB->LAB_BLOQ == "S"
					RecLock("LAB", .F.)
					LAB->LAB_BLOQ  := Space(01)
					LAB->LAB_LIBOK := Space(01)
					MsUnlock()
					_cOpacao	:= 4
				Else
					If Empty(LAB->LAB_NOTA)
						RecLock("LAB", .F.)
						LAB->LAB_BLOQ	:= "S"
						LAB->LAB_LIBOK := Space(01)
						MsUnlock()
						_cOpacao	:= 2
					Endif
				Endif
			Endif
			
			LIMPA_C9()
			ALTERA_C5()
			ALTERA_C6()
			
		Endif			// Endif da nOpc == 7
		
		If nOpcE # 2 .And. nOpc # 7 .And. nOpc # 8  // nao for consulta, cancelamento e bloqueio
			ConfirmSX8()
			
			DbSelectArea("LAB")
			DbSetOrder(1)
			wProcura := dbseek(xFilial("LAB") + M->LAB_NUM)
			If Inclui .Or. Altera
				RecLock("LAB", If(wProcura,.F.,.T.))
				T_FG_GrvCpo("LAB")
				LAB->LAB_LIBOK := Space(01)
				MsUnlock()
			Else  // exclusao
				RecLock("LAB", .F., .T.)
				dbdelete()
				MsUnlock()
				WriteSx2("LAB")
			EndIf
			
			If Alltrim(aCols[1,1]) # Space(02)
				For i := 1 to len(aCols)
					DbSelectArea("LAC")
					wProcura := dbseek(xFilial("LAC") + M->LAB_NUM + aCols[i, 1] + aCols[i,2])
					aAdd(aTQtdAnt, "")
					If Inclui  .or. Altera
						If aCols[i, len(aCols[i])] .And. wProcura // exclusao
							RecLock("LAC",.F.,.T.)
							dbdelete()
							MsUnlock()
							WriteSx2("LAC")
						Else
							If !aCols[i,len(aCols[i])]
								aTQtdAnt[Len(aTQtdAnt)] := LAC->LAC_TQTD
								RecLock("LAC", If(wProcura, .F., .T.))
								T_FG_GrvCpo("LAC", aCols, aHeader, i)
								LAC->LAC_NUM := M->LAB_NUM
								MsUnlock()
							Endif
						Endif
					Else
						If wProcura  // opcao exclusao do menu
							RecLock("LAC", .F., .T.)
							dbdelete()
							MsUnlock()
							WriteSx2("LAC")
						Endif
					Endif
				Next
			Endif
			
			DbSelectArea("SA1")
			dbSetorder(1)
			DbSeek(xFilial("SA1") + M->LAB_Client)
			
			DbSelectArea("SC5")
			DbSetOrder(1)
			wProcura := DbSeek(xFilial("SC5") + M->LAB_NUM,.F.)
			If Inclui .Or. Altera
				RecLock("SC5", !wProcura)
				C5_Filial      	:= xFilial("SC5")
				C5_Cliente	   	:= m->LAB_Client
				C5_Num    		:= m->LAB_Num
				C5_CondPag  	:= m->LAB_CondPa
				C5_Vend1      	:= m->LAB_Vend1
				C5_Comis1   	:= m->LAB_Comis1
				C5_Tabela     	:= m->LAB_Tabela
				C5_Moeda    	:= m->LAB_Moeda
				C5_Tipo     	:= m->LAB_Tipo
				C5_TipoCli  	:= Sa1->a1_Tipo
				C5_LojaEnt  	:= m->LAB_LojaEn
				C5_LojaCli  	:= m->LAB_LojaCL
				C5_Transp   	:= m->LAB_Transp
				C5_Redesp   	:= m->LAB_Redesp
				C5_Emissao  	:= DDataBase
				C5_TpFrete  	:= Sa1->a1_TpFret
				C5_Mennota  	:= m->LAB_Mennot
				C5_Vend2    	:= m->LAB_Vend2
				C5_Vend3    	:= m->LAB_Vend3
				C5_Vend4    	:= m->LAB_Vend4
				C5_Vend5    	:= m->LAB_Vend5
				C5_Desc1    	:= m->LAB_Desc1
				C5_Banco    	:= m->LAB_Banco
				C5_DescFI   	:= m->LAB_DescFI
				C5_Frete    	:= m->LAB_Frete
				C5_Emissao  	:= m->LAB_Emissa
				C5_Cotacao  	:= m->LAB_Cotaca
				C5_Parc1    	:= m->LAB_Parc1
				C5_Data1    	:= m->LAB_Data1
				C5_Parc2    	:= m->LAB_Parc2
				C5_Data2    	:= m->LAB_Data2
				C5_Parc3    	:= m->LAB_Parc3
				C5_Data3    	:= m->LAB_Data3
				C5_Parc4    	:= m->LAB_Parc4
				C5_Data4    	:= m->LAB_Data4
				C5_Seguro   	:= m->LAB_Seguro
				C5_Tabela   	:= m->LAB_Tabela
				C5_TpFrete  	:= m->LAB_TpFret
				C5_Despesa  	:= m->LAB_Despes
				C5_Reajust  	:= m->LAB_Reajus
				C5_Moeda    	:= m->LAB_Moeda
				C5_Pesol    	:= m->LAB_Pesol
				C5_PBruto   	:= m->LAB_PBruto
				C5_ReImp    	:= m->LAB_ReImp
				C5_Redesp   	:= m->LAB_Redesp
				C5_Volume1  	:= m->LAB_Volum1
				C5_Volume2  	:= m->LAB_Volum2
				C5_Volume3  	:= m->LAB_Volum3
				C5_Volume4  	:= m->LAB_Volum4
				C5_Especi1  	:= m->LAB_Espec1
				C5_Especi2  	:= m->LAB_Espec2
				C5_Especi3  	:= m->LAB_Espec3
				C5_Especi4  	:= m->LAB_Espec4
				C5_AcrsFin  	:= m->LAB_AcrsFi
				C5_MenPad   	:= m->LAB_MenPad
				C5_IncIss   	:= m->LAB_IncIss
				C5_FretAut  	:= m->LAB_FretAu
				C5_Ok       	:= m->LAB_Ok
				C5_Serie    	:= m->LAB_Serie
				C5_KitRep   	:= m->LAB_KitRep
				C5_TipLib   	:= m->LAB_TipLib
				C5_Os       	:= m->LAB_Os
				C5_Descont  	:= m->LAB_Descon
				C5_PedExp   	:= m->LAB_PedExp
				C5_TxMoeda  	:= m->LAB_TxMoed
				C5_TpCarga  	:= m->LAB_TpCarg
				C5_DTV      	:= M->LAB_DTV
					C5_Liberok  	:= m->LAB_Libero
					C5_Nota     	:= m->LAB_Nota
				MsUnLock()
			Else
				If wProcura
					RecLock("SC5", .F., .T.)
					dbdelete()
					MsUnlock()
					WriteSx2("SC5")
				EndIf
			EndIf
			             
			// Ponto de Entrada apos a gravacao do Cabecalho do PV
			If ExistTemplate("CALX81C5") 
				ExecTemplate("CALX81C5",.f.,.f.)
			EndIf
						
			
			dbSelectArea("SC9")
			dbSetorder(1)
			If dbSeek(xFilial("SC9") + M->LAB_NUM,.F.)
				While ! Eof() .And. SC9->C9_Filial == xFilial("SC9") .And. SC9->C9_Pedido == M->LAB_NUM
					
					If SC9->C9_BlEst<>"10" .And. SC9->C9_BlCred<>"10"
						If Empty(SC9->C9_BlEst) .And. Empty(SC9->C9_BlCred)
							dbSelectArea("SB2")
							dbSeek(xFilial("SB2")+SC9->C9_Produto+SC9->C9_Local,.F.)
							If Found()
								Reclock("SB2",.F.)
								SB2->B2_Reserva   := SB2->B2_Reserva-SC9->C9_QtdLib
								SB2->B2_QPedVen := SB2->B2_QPedVen+SC9->C9_QtdLib
								MsUnlock()
							Else
								MsgStop(STR0012+SC9->C9_Produto+"/"+SC9->C9_Local) //"Erro. Saldo Nao Existe:"
							Endif
						Endif
						dbSelectArea("SC9")
						Reclock("SC9",.F.)
						dbdelete()
						Msunlock()
					Endif
					
					dbSelectArea("SC9")
					dbSetorder(1)
					dbSkip()
				Enddo
			Endif
			
			_NumSeqIt :=" "
			For nn := 1 to Len(aCols)
				If !Empty(aCols[nn, aScan(aPosCod, "LAC_PRODUT")]) .And. ;
					!Empty(aCols[nn, aScan(aPosCod, "LAC_QUANT" )])
					
					cItem := "01"
					_ItemLac :=aCols[nn, aScan(aPosCod, "LAC_ITEM")]
					aItOp    :={}
					_ExistOp :=.F.
					
					dbSelectArea("SC6")
					dbOrderNickname("SC6_LINGRD")
					dbSeek(xFilial("SC6")+M->LAB_Num+_ItemLac,.F.)
					If Found()
						dbSelectArea("SC6")
						While !Eof() .And. SC6->C6_Filial == xFilial("SC6") .And.;
							SC6->C6_Num   ==M->LAB_Num .And.;
							SC6->C6_LinGrd==_ItemLac
							
							If !Empty(SC6->C6_NumOp) .Or. !Empty(SC6->C6_Nota)
								If !Empty(SC6->C6_NumOp)
									_ExistOp :=.T.
								Endif
								AADD(aItOp,{SC6->C6_NumOp,SC6->C6_ItemOp,SC6->C6_Nota,SC6->C6_Serie,SC6->C6_QtdEnt,SC6->C6_DatFat})
							Endif
							
							dbSelectArea("SB2")
							dbSetorder(1)
							If dbSeek(xFilial("SB2")+SC6->C6_Produto+SC6->C6_Local,.F.)
								Reclock("SB2",.F.)
								SB2->B2_QPedVen := SB2->B2_QPedVen-SC6->C6_QtdVen
								MsUnlock()
							Endif
							
							Reclock("SC6",.F.)
							dbdelete()
							MsUnlock()
							dbSkip()
						End
					Endif
					
					cTQtd    := aCols[nn, aScan(aPosCod, "LAC_TQTD"  )]
					cTCod    := aCols[nn, aScan(aPosCod, "LAC_TCOD"  )]
					cTPRC    := aCols[nn, aScan(aPosCod, "LAC_TPRVEN")]
					nQGra    := aCols[nn, aScan(aPosCod, "LAC_QTEGRA")]
					cTQtdAnt := aTQtdAnt[nn]
					nGrade   := 0
					_ItOp    := 1
					aSort( aItOp,,, { |x, y| x[2]< y[2] } )
					
					While .T.
						If (n1 := At("/", cTCod   )) == 0 .Or. ;
							(n2 := At("/", cTQtd   )) == 0 .Or. ;
							(n3 := At("/", cTPrc   )) == 0
							Exit
						EndIF
						
						n6 := At("/", cTQtdAnt)
						
						nGrade  := nGrade + 1
						wTam    := Left(cTCod, n1 - 1)
						wQte    := Val(Left(cTQtd, n2 - 1))
						wQte    := wQte * nQGra
						wPrc    := Val(Left(cTPrc   , n3 - 1))
						cQtdAnt := Val(Left(cTQtdAnt, n6 - 1))
						cQtdAnt := cQtdAnt * nQGra
						
						cTCod    := Substr(cTCod   , n1 + 1)
						cTQtd    := Substr(cTQtd   , n2 + 1)
						cTPrc    := Substr(cTPrc   , n3 + 1)
						cTQtdAnt := Substr(cTQtdAnt, n6 + 1)
						
						If ! _ExistOp
							lChkProx :=.T.
							If ! Empty(_NumSeqIt)
								cItem := _NumSeqIt
							Endif
							While lChkProx
								dbSelectArea("SC2")
								dbSetorder(1)
								dbSeek(xFilial("SC2")+StrZero(Val(M->LAB_Num),6)+cItem,.F.)
								If Found()
									cItem := T_Cal_IncIt(cItem)
								Else
									lChkProx :=.F.
								Endif
							End
						Else
							cItem :=aItOP[_ItOp,2]
						Endif
						
						DbSelectArea("SB1")
						DbSeek(xFilial("SB1") + ;
						PadR(AllTrim(aCols[nn, aScan(aPosCod, "LAC_PRODUT")]) + ;
						AllTrim(aCols[nn, aScan(aPosCod, "LAC_COR")   ]) + ;
						WTam, Len(B1_COD)))
						cPreco   := "Sb1->B1_Prv" + Sc5->C5_Tabela
						
						nPrcVen  := wPrc
						
						nPerDesc := aCols[nn, aScan(aPosCod, "LAC_DESCON")]
						nValDesc := Round(nPrcVen * (nPerDesc / 100), 2)
						nPrcVen   := nPrcVen - nValDesc // Desconto no valor cheio
						cTes       := aCols[nn, aScan(aPosCod, "LAC_TES"   )]
						vComis1  := aCols[nn, aScan(aPosCod, "LAC_COMIS1")]
						cResGrd := aCols[nn, aScan(aPosCod, "LAC_RESGRD")]
						
						DbSelectArea("SF4")
						DbSeek( xFilial("SF4") + cTes)
						
						cCf := If(Sa1->A1_Tipo == "X", "7", If(Sa1->A1_Est <> cEstado, "6", "5")) + SubStr(SF4->F4_CF, 2)
						
						dbSelectArea("SB2")
						dbsetorder(1)
						dbseek(xFilial("SB2") + ;
						PadR(AllTrim(aCols[nn, aScan(aPosCod, "LAC_PRODUT")]) + ;
						AllTrim(aCols[nn, aScan(aPosCod, "LAC_COR"   )]) + ;
						wTam, Len(B2_COD)) + ;
						Sb1->B1_LocPad)
						
						Reclock("SB2",IIf(Found(), .F., .T.))
						SB2->B2_Filial   := xFilial("SB2")
						SB2->B2_Cod    := PadR(AllTrim(aCols[nn, aScan(aPosCod, "LAC_PRODUT")]) + ;
						AllTrim(aCols[nn, aScan(aPosCod, "LAC_COR"   )]) + ;
						wTam, Len(B2_COD))
						SB2->B2_Local    := Sb1->B1_LocPad
						If !(aCols[nn, nVarUso + 1]) .And. (Inclui .Or. Altera)
							SB2->B2_QPedVend := SB2->B2_QPedVend + wQte
						EndIf
						MsUnlock()
						
						If !aCols[nn, nVarUso + 1]
							If   wQte > 0.00
								If Inclui .Or. Altera
									RecLock("SC6", .T.)
									Replace C6_Filial       With xFilial("SC6")
									Replace C6_Num         	With LAB->LAB_Num
									Replace C6_Item         With cItem
									Replace C6_Produto     	With Trim(aCols[nn, aScan(aPosCod, "LAC_PRODUT")]) + Trim(aCols[nn, aScan(aPosCod, "LAC_COR")]) + WTam
									Replace C6_Descri       With Sb1->B1_Desc
									Replace C6_UM           With Sb1->B1_UM
									Replace C6_QtdVen     	With wQte
									Replace C6_QtdLib      	With wQte
									Replace C6_Descont    	With nPerDesc
									Replace C6_Entreg      	With aCols[nn, aScan(aPosCod, "LAC_ENTREG")]
									Replace C6_PrcVen   	With nPrcVen
									Replace C6_PrUnit     	With nPrcVen
									Replace C6_ValDesc 		With nValDesc
									Replace C6_Descri    	With Sb1->B1_Desc
									Replace C6_Um       	With Sb1->B1_Um
									Replace C6_Valor      	With wQte * nPrcVen
									Replace C6_Tes        	With cTes
									Replace C6_Cf          	With cCf
									Replace C6_Local      	With aCols[nn, aSCan(aPosCod, "LAC_LOCAL")] //Sb1->B1_LocPad
									Replace C6_Cli          With Sc5->C5_Cliente
									Replace C6_Loja        	With Sc5->C5_LojaCli
									Replace C6_Grade      	With "S"
									Replace C6_ItemGrd    	With StrZero(nGrade, 2)
									Replace C6_Menprod   	With aCols[nn, aScan(aPosCod, "LAC_MENPRO")]
									Replace C6_Prior        With "500"
									Replace C6_COMIS1   	With vComis1
									Replace C6_Lingrd      	With aCols[nn, aScan(aPosCod, "LAC_ITEM")]
									Replace C6_QtdEmp   	With   0
									Replace C6_ResGrd    	With cResGrd
									Replace C6_PedCli With aCols[nn, aScan(aPosCod, "LAC_PEDCLI")]
									If Len(aItOP)>0 .And. _ItOp <=Len(aItOP)
										Replace C6_Nota  	With aItOP[_ItOp,3]
										Replace C6_Serie  	With aItOP[_ItOp,4]
										Replace C6_QtdEnt 	With aItOP[_ItOp,5]
										Replace C6_DatFat 	With aItOP[_ItOp,6]
										MsUnLock()
										
										If _ExistOp
											Reclock("SC6",.F.)
											Replace C6_NumOp    With aItOP[_ItOp,1]
											Replace C6_ItemOp  	With aItOP[_ItOp,2]
											MsUnLock()
											
											cQuery1 := "UPDATE   "+RetSqlName("SC2")+" SET C2_ITEMPV='"+cItem+"'"
											cQuery1 := cQuery1 + "  WHERE C2_FILIAL ='" +XFILIAL("SC2")+"' AND  "
											cQuery1 := cQuery1 + "      C2_NUM = '"+aItOP[_ItOp,1]+"'    AND  "
											cQuery1 := cQuery1 + "      C2_ITEM= '"+aItOP[_ItOp,2]+"'    AND  "
											cQuery1 := cQuery1 + "      C2_SEQUEN= '001' AND  "
											cQuery1 := cQuery1 + "      D_E_L_E_T_<>'*'  "
											TCSQLExec(cQuery1)
										Else
											_NumSeqIt := T_Cal_IncIt(cItem)
										Endif
										_ItOp++
									Else
										_NumSeqIt := T_Cal_IncIt(cItem)
									Endif
								Endif                                                     
								
								// Ponto de Entrada para gravacao dos Itens do PV	
								If ExistTemplate("CALX81C6")  
									ExecTemplate("CALX81C6",.f.,.f.)
								EndIf
				
							Endif
						Endif
					End
				Endif
			Next
		EndIf
		If nOpcE <> 3
			_lRet := .F.
		EndIf
	Else
		_lRet := .F.
		If nOpcE # 2
			RollBackSX8()
		EndIf
	EndIf
	
Enddo

dbSelectArea("LAB")
dbSetorder(1)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³TcLinOk   ºAutor  ³Microsiga           º Data ³  22/07/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
=±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Template Function TcLinOk()

lRet     := .T.
nPosTES  := 0
nPosProd := 0

If !(aCols[n, nVarUso + 1])
	nPosTES  := Ascan(aHeader, {|x| Trim(x[2]) == "LAC_TES"   })
	nPosPROD := Ascan(aHeader, {|x| Trim(x[2]) == "LAC_PRODUT"})
	If nPosTES > 0 .And. nPosPROD > 0
		lRet := !Empty(aCols[n][nPosTES]) .And. !Empty(aCols[n][nPosPROD])
		If !lRet
			Help(" ",1,"CHECKCOLS")
		Endif
	Endif
Else
	lRet2:=.T.
	cItemGrd := aCols[n, aScan(aPosCod, "LAC_ITEM"  )]
	
	dbSelectArea("SC6")
	dbOrderNickname("SC6_LINGRD")
	dbSeek(xFilial("SC6")+M->LAB_Num+cItemGrd,.F.)
	While ! Eof() .And. SC6->C6_Filial   ==xFilial("SC6")   .And.;
		SC6->C6_Num   ==M->LAB_Num .And.;
		SC6->C6_LinGrd==cItemGrd
		If ! Empty(SC6->C6_NumOP)
			lRet2 :=.F.
		Endif
		dbskip()
	End
	If ! lRet2
		MsgStop(STR0013) //"<ATENCAO> Item do Pedido ja possui OP,  nao pode ser excluido"
		lRet:=lRet2
	Endif
Endif
Return lRet

Template Function TcFieldOk()
Local cTab_Cor  := GETMV("MV_TABCOR")
Local i
Local cAlias := Alias()
lRet :=.T.

If  ReadVar() == "M->LAC_PRODUT"   .Or. ;
	ReadVar() == "M->LAC_COR"      .Or. ;
	ReadVar() == "M->LAC_QTEGRA"   .Or. ;
	ReadVar() == "M->LAC_RESGRD"
	
	
	lRet2:=.T.
	cItemGrd := aCols[n, aScan(aPosCod, "LAC_ITEM"  )]
	
	dbSelectArea("SC6")
	dbOrderNickname("SC6_LINGRD")
	dbSeek(xFilial("SC6")+M->LAB_Num+cItemGrd,.F.)
	While ! Eof() .And. SC6->C6_Filial   ==xFilial("SC6")   .And.;
		SC6->C6_Num   ==M->LAB_Num .And.;
		SC6->C6_LinGrd==cItemGrd
		If ! Empty(SC6->C6_NumOP)
			lRet2 :=.F.
		Endif
		dbskip()
	End
	If ! lRet2
		MsgStop(STR0014) //"<ATENCAO> Item do Pedido ja possui OP,  a quantidade nao pode ser alterada"
		lRet:=lRet2
	Endif
Endif


IF ReadVar() == "M->LAC_TES"
	If Val(&(ReadVar())) <= 500
		MsgStop("TES Invalida")
		lRet :=.F.
	Endif
Endif

IF ReadVar() == "M->LAC_COR"
	lRet :=EXISTCPO("SBV",cTab_Cor+&(ReadVar()))
	
	_cCor  :=&(ReadVar())
	_cProd := aCols[n, aScan(aPosCod, "LAC_PRODUT"  )]
	dbSelectArea("SB1")
	dbSetorder(1)
	dbSeek(xFilial("SB1")+SubStr(_cProd,1,7)+_cCor,.F.)
	If ! Found()
		MsgStop(STR0015) //"Nao existe este produto com esta Cor."
		lRet :=.F.
	Endif
Endif

IF ReadVar() == "M->LAC_QUANT"    .Or. ;
	ReadVar() == "M->LAC_DESCON" .Or. ;
	ReadVar() == "M->LAC_QTEGRA" .Or. lPrimVez
	lPrimVez := .F.
	M->QTotal := 0.00
	M->Total  := 0.00
	M->TotalF := 0.00
	M->TotalS := 0.00
	For i:=1 to Len(aCols)
		cTQtd  := aCols[i, aScan(aPosCod, "LAC_TQTD"  )]
		cTCod  := aCols[i, aScan(aPosCod, "LAC_TCOD"  )]
		cTPRC  := aCols[i, aScan(aPosCod, "LAC_TPRVEN")]
		If n # i
			nQGra  := aCols[i, aScan(aPosCod, "LAC_QTEGRA")]
		Else
			nQGra  := IIf(ReadVar() == "M->LAC_QTEGRA", &(ReadVar()), aCols[i, aScan(aPosCod, "LAC_QTEGRA")])
		EndIf
		nGrade := 0
		
		While .T.
			If (n1 := At("/", cTCod)) == 0
				Exit
			Endif
			If (n2 := At("/", cTQtd)) == 0
				Exit
			Endif
			If (n3 := At("/", cTPrc)) == 0
				Exit
			Endif
			
			nGrade := nGrade + 1
			wTam   := Left(cTCod, n1 - 1)
			
			wQte   := Val(Left(cTQtd, n2 - 1))
			wQte   := wQte * nQGra
			wPrc   := Val(Left(cTPrc , n3 - 1))
			
			cTCod  := Substr(cTCod , n1 + 1)
			cTQtd  := Substr(cTQtd , n2 + 1)
			cTPrc  := Substr(cTPrc , n3 + 1)
			
			nPrcVen  := wPrc
			IF n # i
				nPerDesc := aCols[i, aScan(aPosCod, "LAC_DESCON")]
			Else
				nPerDesc := IIF(ReadVar() == "M->LAC_DESCON", &(ReadVar()), aCols[i, aScan(aPosCod, "LAC_DESCON")])
			Endif
			
			nValDesc  := Round(nPrcVen * (nPerDesc / 100), 2)
			
			nPrcVen   := nPrcVen   - nValDesc // Desconto no valor cheio
			
			M->QTotal := M->QTotal +  wQte
			M->Total  := M->Total  + (wQte * nPrcVen )
		End
	Next
	
	DbSelectArea("SA1")
	DbSetOrder(1)
	DbSeek(xFilial("SA1") + M->LAB_CLIENT + M->LAB_LOJACL)
	If nOpc == 3
		M->QTotal := 0.00
		M->Total  := 0.00
	Endif
	
	@ 211,002 Say OemToAnsi(STR0016    ) OF oDlg PIXEL //"Cliente"
	@ 221,002 MSGet o01 var SA1->A1_Nome                 Size 100,09 OF oDlg PIXEL COLOR CLR_BLACK when .f.
	
	@ 211,130 SAY OemToAnsi(STR0017) OF oDlg PIXEL //"Qtde. Total"
	@ 221,130 MSGet o02 var M->QTotal PICTURE TM(0,16,2) Size 060,09 OF oDlg PIXEL COLOR CLR_BLACK when .f.
	
	@ 211,200 SAY OemToAnsi(STR0018) OF oDlg PIXEL //"Tot S/Desc"
	@ 221,200 MSGet o03 var M->Total  PICTURE TM(0,16,2) Size 060,09 OF oDlg PIXEL COLOR CLR_BLACK when .f.
	
Endif

DbSelectArea(cAlias)
Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FG_GRVCPO ºAutor  ³Microsiga           º Data ³  07/22/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Template Function FG_GRVCPO(cAliasGrv, aColsGrv, aHeaderGrv, ni)
Local nxi, nix
Local bCampo3   := { |nCPO| FieldName(nCPO) }
Local cSavAlias := Alias()

DbSelectArea(cAliasGrv)

If aColsGrv == NIL
	For nxi:=1 to FCount()
		If Type("M->"+(EVAL(bCampo3,nxi))) != "U"
			&(EVAL(bCampo3,nxi)) := M->&(EVAL(bCampo3,nxi))
		EndIf
	Next
	
	&(Alltrim(cAliasGrv)+"_FILIAL")  := xFilial(cAliasGrv)
Else
	For nix:=1 to Len(aHeaderGrv)
		&(aHeaderGrv[nix,2]) := aColsGrv[ni,nix]
	Next
EndIf

DbSelectArea(cSavAlias)
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Ca081Bar  ºAutor  ³Microsiga           º Data ³  07/22/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function Ca081Bar(oDlg, bOk, bCancel, nOpc)
Local aButtons  := {}
If ( nOpc == 3 .Or. nOpc == 4 )
	aadd(aButtons,{STR0019, {|| If(M->LAB_TIPO == "N" .And. !Empty(M->LAB_CLIENT), a450F4Con(), .F.), Pergunte("MTA410",.F.)}, STR0020}) //"POSCLI"###"Posi‡„o de Cliente"
EndIf
Return(EnchoiceBar(oDlg, bOK, bcancel,, aButtons))

Template Function Cal_IncIt(cItem)
Local rItem := "", nItem := 0, cChr1 := "", cChr2 := ""
cChr1 := IIF(!(SubStr(cItem, 1,1) $ "0123456789"), SubStr(cItem, 1,1), "")
If Empty(cChr1)
	nItem := Val(cItem) + 1
	If nItem <= 99
		rItem := StrZero(nItem, 2)
	Else
		rItem := "A0"
	EndIf
Else
	cChr2 := SubStr(cItem, 2, 1)
	If cChr2 = "9"
		rItem := Chr(Asc(cChr1) + 1) + "0"
	Else
		rItem := cChr1 + AllTrim(Str(Val(cChr2) + 1))
	EndIf
EndIf
Return(rItem)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³EstruFut  ºAutor  ³Microsiga           º Data ³  07/22/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Template Function EstruFut(_ProdPai,_Qtd,_Pedido,_ItemPv,_DtEntr,_Opc)
Local I

If _Opc
	nEstru:=0
	T_EstruEsp(_ProdPai,_Qtd)
	dbSelectArea("LAO")
	dbSetorder(1)
	dbSeek(xFilial("LAO")+_Pedido+_ItemPV,.F.)
	While ! Eof() .And.	LAO->LAO_Filial == xFilial("LAO")  .And.;
		LAO->LAO_Pedido == _Pedido  .And.;
		LAO->LAO_Item   == _ItemPV
		Reclock("LAO",.F.)
		dbdelete()
		MsUnlock()
		dbSkip()
	End
	
	
	For I:=1 to Len(aMP)
		dbSelectArea("LAO")
		Reclock("LAO",.T.)
		LAO->LAO_Filial  := xFilial("LAO")
		LAO->LAO_Cod     := aMP[I,1]
		LAO->LAO_Local   := aMP[I,3]
		LAO->LAO_OP      := ""
		LAO->LAO_Data    := ddatabase
		LAO->LAO_QtdeOr  := aMP[I,2]
		LAO->LAO_Trt     := ""
		LAO->LAO_QtSegu  := 0
		LAO->LAO_Plano   := ""
		LAO->LAO_Pedido  := _Pedido
		LAO->LAO_Item    := _ItemPV
		LAO->LAO_DtEntr  := _DtEntr
		MsUnlock()
	Next
Else
	dbSelectArea("LAO")
	dbSetorder(1)
	dbSeek(xFilial("LAO")+_Pedido+_ItemPV,.F.)
	While ! Eof() .And.	LAO->LAO_Filial == xFilial("LAO")  .And.;
		LAO->LAO_Pedido == _Pedido         .And.;
		LAO->LAO_Item   == _ItemPV
		Reclock("LAO",.F.)
		dbdelete()
		MsUnlock()
		dbSkip()
	End
Endif
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³EstruEsp  ºAutor  ³Microsiga           º Data ³  07/22/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Template Function EstruEsp(_cProduto,_nQuant)
LOCAL _nRegi:=0,_nQuantItem:=0
LOCAL _nRecno

dbSelectArea("SG1")
dbSetOrder(1)
dbSeek(xFilial("SG1")+_cProduto)
While !Eof() .And. G1_FILIAL+G1_COD == xFilial("SG1")+_cProduto
	_nRegi := Recno()
	If G1_COD != G1_COMP
		dbSelectArea("SB1")
		dbSetOrder(1)
		dbSeek(xFilial("SB1")+SG1->G1_COD)
		_nQBase := B1_QB
		
		dbSelectArea("SG1")
		_nG1Quant := G1_QUANT
		
		If G1_FIXVAR $ " V"
			If SubStr(G1_COMP,1,3) <> "MOD"
				_nQuantItem := (_nQuant * _nG1Quant) + ((G1_PERDA * (_nQuant * _nG1Quant)) / 100)
			EndIf
			_nQuantItem := _nQuantItem / Iif(_nQBase <= 0,1,_nQBase)
		Else
			If SubStr(G1_COMP,1,3)<>"MOD"
				_nQuantItem := _nG1Quant + ((G1_PERDA * _nG1Quant) / 100)
			EndIf
		Endif
		_nQuantItem:=Round(_nQuantitem,_nDecimal)
		
		dbSelectArea("SB1")
		dbSetOrder(1)
		dbSeek(xFilial("SB1")+SG1->G1_COMP,.F.)
		If Found()
			_Local := IIf(SB1->B1_Apropri =="I",_Apropri,SB1->B1_LocPad)
			nPos   := Ascan(aMP, {|aVal| aVal[1] == SG1->G1_COMP })
			IF nPos == 0
				aadd(aMP,{SG1->G1_COMP,_nQuantItem,_Local})
			ELSE
				aMp[nPos,2] := aMp[nPos,2] + _nQuantItem
			ENDIF
		Endif
		dbSelectArea("SG1")
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica se existe sub-estrutura                                                               ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		_nRecno:=Recno()
		IF dbSeek(xFilial()+G1_COMP)
			T_EstruEsp(G1_COD,_nQuantItem)
		Endif
	EndIf
	dbGoto(_nRegi)
	dbSkip()
End

Return



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³LIMPA_C9  ºAutor  ³Avelino Santiago    º Data ³  07/22/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Exclui a liberacao dos pedidos bloqueados e cancelados	  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function LIMPA_C9()

dbSelectArea("SC9")
dbSetorder(1)
If dbSeek(xFilial("SC9") + M->LAB_NUM,.F.)
	While ! Eof() .And. SC9->C9_Filial == xFilial("SC9") .And. SC9->C9_Pedido == M->LAB_NUM
		
		If SC9->C9_BlEst<>"10" .And. SC9->C9_BlCred<>"10"
			If Empty(SC9->C9_BlEst) .And. Empty(SC9->C9_BlCred)
				dbSelectArea("SB2")
				dbSetorder(1)
				If dbSeek(xFilial("SB2")+SC9->C9_Produto+SC9->C9_Local,.F.)
					Reclock("SB2",.F.)
					SB2->B2_Reserva   := SB2->B2_Reserva-SC9->C9_QtdLib
					MsUnlock()
				Else
					MsgStop(STR0012+SC9->C9_Produto+"/"+SC9->C9_Local) //"Erro. Saldo Nao Existe:"
				Endif
			Endif
			dbSelectArea("SC9")
			Reclock("SC9",.F.)
			dbdelete()
			Msunlock()
		Endif
		
		dbSelectArea("SC9")
		dbSetorder(1)
		dbSkip()
	Enddo
Endif

Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ALTERA_C5 ºAutor  ³Avelino Santiago    º Data ³  30/07/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Exclui a liberacao dos pedidos bloqueados e cancelados	  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function ALTERA_C5()

dbSelectArea("SC5")
dbSetorder(1)
If dbSeek(xFilial("SC5") + M->LAB_NUM,.F.)
	While !Eof() .And. SC5->C5_FILIAL == xFilial("SC5") .And. SC5->C5_NUM == M->LAB_NUM
		
		If _cOpacao == 1
			dbSelectArea("SC5")
			Reclock("SC5",.F.)
			SC5->C5_LIBEROK := Space(01)
			SC5->C5_CANCEL	:= "S"
			Msunlock()
		Elseif _cOpacao == 2
			dbSelectArea("SC5")
			Reclock("SC5",.F.)
			SC5->C5_LIBEROK := Space(01)
			SC5->C5_BLOQ	 := "S"
			Msunlock()
		Elseif _cOpacao == 3
			dbSelectArea("SC5")
			Reclock("SC5",.F.)
			SC5->C5_LIBEROK := Space(01)
			SC5->C5_CANCEL  := Space(01)
			Msunlock()
		Elseif _cOpacao == 4
			dbSelectArea("SC5")
			Reclock("SC5",.F.)
			SC5->C5_LIBEROK := Space(01)
			SC5->C5_BLOQ	 := Space(01)
			Msunlock()
		Endif
		
		dbSelectArea("SC5")
		dbSetorder(1)
		dbSkip()
	Enddo
Endif

Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ALTERA_C6 ºAutor  ³Avelino Santiago    º Data ³  07/22/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Marca os itens dos pedidos bloqueados e cancelados			  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function ALTERA_C6()

dbSelectArea("SC6")
dbSetorder(1)
If dbSeek(xFilial("SC6") + M->LAB_NUM,.F.)
	While !Eof() .And. SC6->C6_FILIAL == xFilial("SC6") .And. SC6->C6_NUM == M->LAB_NUM
		
		If _cOpacao == 1
			dbSelectArea("SC6")
			Reclock("SC6",.F.)
			SC6->C6_CANCEL := "S"
			Msunlock()
		Elseif _cOpacao == 2
			dbSelectArea("SC6")
			Reclock("SC6",.F.)
			SC6->C6_BLOQ := "S"
			Msunlock()
		Elseif _cOpacao == 3
			dbSelectArea("SC6")
			Reclock("SC6",.F.)
			SC6->C6_CANCEL := Space(01)
			Msunlock()
		Elseif _cOpacao == 4
			dbSelectArea("SC6")
			Reclock("SC6",.F.)
			SC6->C6_BLOQ := Space(01)
			Msunlock()
		Endif
		
		dbSelectArea("SC6")
		dbSetorder(1)
		dbSkip()
	Enddo
Endif

Return(.T.)
