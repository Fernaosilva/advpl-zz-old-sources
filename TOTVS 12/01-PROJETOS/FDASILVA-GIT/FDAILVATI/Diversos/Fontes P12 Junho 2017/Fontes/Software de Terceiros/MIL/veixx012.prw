// ÉÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍ»
// º Versao º 13     º
// ÈÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍ¼ 

#Include "PROTHEUS.CH"
#Include "VEIXX012.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ VEIXX012 º Autor ³ Andre Luis Almeida º Data ³  22/04/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Validacoes na Selecao e Digitacao do Veiculo               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ nTp     ( 1=Digitacao / 2=Finalizacao )                    º±±
±±º          ³ cFilVei ( Filial de Pesquisa do Veiculo )                  º±±
±±º          ³ cChaInt ( Chassi Interno do Veiculo )                      º±±
±±º          ³ cCodTes ( Codigo do TES )                                  º±±
±±º          ³ cNumAte ( Numero do Atendimento )                          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Veiculos -> Novo Atendimento                               º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function VEIXX012(nTp,cFilVei,cChaInt,cCodTes,cNumAte)
Local lRet        := .t.
Local cMsg        := ""
Local cLocVei     := ""
Local lReserv     := .f.
Local dDatRes     := ctod("")
Local cHorTmp     := ""
Local cQuery      := ""
Local cQAlAux     := "SQLAUX"
Local cGruVei     := left(GetMv("MV_GRUVEI")+space(10),len(SB1->B1_GRUPO))
Local cBloqStat   := GetNewPar("MV_BLQSTAV","LO") // Nao mostrar veiculos que estao em Atendimentos com os STATUS informados neste Parametro
Local lSelVeiUti  := ( GetNewPar("MV_MIL0018","1") == "1" ) // Seleciona o veiculo quando o mesmo ja esta relacionado em outro atendimento? (0=Nao/1=Sim)
Local aFilAtu     := FWArrFilAtu()
Local aSM0        := FWAllFilial( aFilAtu[3] , aFilAtu[4] , aFilAtu[1] , .f. )
Local cBkpFilAnt  := cFilAnt
Local nCont       := 0
Local lVVA_HORVAL := ( VVA->(FieldPos("VVA_HORVAL")) <> 0 )
Local nRecSB1     := 0
Default nTp       := 1
Default cFilVei   := xFilial("VV1")
Default cChaInt   := VV1->VV1_CHAINT
Default cCodTes   := ""
dbSelectArea("VV1")
dbSetOrder(1) //Filial+ChaInt
dbSeek(cFilVei+cChaInt)
// Se for Finalizacao, verifica se existe VV1, 
// pois pode se tratar de Progresso ou venda futura 
If nTp == 1 // Selecao do Veiculo
	If ExistBlock("VX012VAL")
		lRet := ExecBlock("VX012VAL",.f.,.f.,{xFilial("VVA"),cNumAte,VV1->VV1_CHASSI})
		If !lRet 
			dbSelectArea("VV1")
			Return(.f.)		
		EndIf		
	EndIf
ElseIf nTp == 2 // Validacao na Finalizacao
	If !VV1->(Found())
		cMsg := STR0001 // Veiculo nao cadastrado na tabela VV1!
		lRet := .f.
	EndIf
EndIf
If lRet
	lRet := VX016VALID(cNumAte,cChaInt) // Prioridade de Venda -> Reserva Temporaria (Valida Veiculo)
EndIf
If lRet
	If VV1->VV1_RESERV $ "1/3" // Reservado
		If !Empty(VV1->VV1_DTHVAL)
			lReserv := .t.
			dDatRes := ctod(subs(VV1->VV1_DTHVAL,1,8))
			if dDataBase > dDatRes
				lReserv := .f.
			Elseif dDataBase == dDatRes
				cHorTmp := subs(VV1->VV1_DTHVAL,10,2)+":"+subs(VV1->VV1_DTHVAL,12,2)
				if Substr(Time(),1,5) > cHorTmp
					lReserv := .f.
				Endif
			Endif
			If lReserv
				cQuery := "SELECT VV0.VV0_FILIAL , VV0.VV0_NUMTRA , VV0.VV0_CODVEN , "
				If lVVA_HORVAL
					cQuery += "VVA.VVA_RESERV AS RESERV , VVA.VVA_DATVAL AS DATVAL , VVA.VVA_HORVAL AS HORVAL "
				Else
					cQuery += "VV0.VV0_RESERV AS RESERV , VV0.VV0_DATVAL AS DATVAL , VV0.VV0_HORVAL AS HORVAL "
				EndIf
				cQuery += "FROM "+RetSqlName("VVA")+" VVA "
				cQuery += "JOIN "+RetSqlName("VV0")+" VV0 ON ( VV0.VV0_FILIAL=VVA.VVA_FILIAL AND VV0.VV0_NUMTRA=VVA.VVA_NUMTRA AND VV0.D_E_L_E_T_=' ' ) "
				cQuery += "WHERE VVA.VVA_FILIAL='"+xFilial("VVA")+"' AND VVA.VVA_NUMTRA<>'"+cNumAte+"' AND VVA.VVA_CHAINT='"+VV1->VV1_CHAINT+"' AND VVA.D_E_L_E_T_=' '"
				dbUseArea( .T., "TOPCONN", TcGenQry( ,, cQuery ), cQAlAux, .F., .T. )
				Do While !( cQAlAux )->( Eof() )
					If ( cQAlAux )->( RESERV ) $ "1/3"
						dDtRes	:= stod(( cQAlAux )->( DATVAL ))
						If dDtRes == dDataBase // data da reserva for igual a data de hoje
							cHorTmp	:= ( cQAlAux )->( HORVAL )
							If cHorTmp < SUBSTR(TIME(),1,2)+SUBSTR(TIME(),4,2)//se a hora for menor que a hora atual
								cMsg := STR0002+CHR(13)+CHR(10)+CHR(13)+CHR(10) // Veiculo Reservado!
								cMsg += STR0019+" "+( cQAlAux )->( VV0_FILIAL )+CHR(13)+CHR(10) // Filial:
								cMsg += STR0020+" "+( cQAlAux )->( VV0_NUMTRA )+CHR(13)+CHR(10) // Atendimento: 
								cMsg += STR0021+" "+( cQAlAux )->( VV0_CODVEN )+" - "+left(FM_SQL("SELECT A3_NOME FROM "+RetSqlName("SA3")+" WHERE A3_FILIAL='"+xFilial("SA3")+"' AND A3_COD='"+( cQAlAux )->( VV0_CODVEN )+"' AND D_E_L_E_T_=' '"),25) // Vendedor:
								lRet := .f.
								Exit
			                EndIf
			     		ElseIf dDtRes > dDataBase // data da reserva for maior que a data de hoje
							cMsg := STR0002+CHR(13)+CHR(10)+CHR(13)+CHR(10) // Veiculo Reservado!
							cMsg += STR0019+" "+( cQAlAux )->( VV0_FILIAL )+CHR(13)+CHR(10) // Filial:
							cMsg += STR0020+" "+( cQAlAux )->( VV0_NUMTRA )+CHR(13)+CHR(10) // Atendimento: 
							cMsg += STR0021+" "+( cQAlAux )->( VV0_CODVEN )+" - "+left(FM_SQL("SELECT A3_NOME FROM "+RetSqlName("SA3")+" WHERE A3_FILIAL='"+xFilial("SA3")+"' AND A3_COD='"+( cQAlAux )->( VV0_CODVEN )+"' AND D_E_L_E_T_=' '"),25) // Vendedor:
							lRet := .f.
							Exit
		                EndIf
	                EndIf
	                ( cQAlAux )->( DbSkip() ) 
				EndDo
	     		( cQAlAux )->( DbCloseArea() ) 
			EndIf
		EndIf
	EndIf
EndIf
If lRet
	Do Case
		Case VV1->VV1_SITVEI == "2" // Transito
			cMsg := STR0003 // Veiculo em Transito!
		Case VV1->VV1_SITVEI == "3" // Remessa
			cMsg := STR0004 // Veiculo em Remessa!
		Case VV1->VV1_SITVEI == "4" // Consignado
			cMsg := STR0005 // Veiculo Consignado!
		Case VV1->VV1_SITVEI == "8" // Pedido
			cMsg := STR0018 // Veiculo em Pedido!
	EndCase
EndIf
If lRet
	aRet := VM060VEIBLO(VV1->VV1_CHAINT,"B") // Verifica se o Veiculo esta Bloqueado, retorna registro do Bloqueio.
	If len(aRet) > 0
		cMsg := STR0006+" "+aRet[1,1]+CHR(13)+CHR(10)+CHR(13)+CHR(10) 	// Veiculo Bloqueado por
		cMsg += STR0007+CHR(13)+CHR(10)+aRet[1,2]+CHR(13)+CHR(10)+CHR(13)+CHR(10)  // Motivo:
		cMsg += STR0008+" "+aRet[1,3] // Validade:
		lRet := .f.
	EndIf
EndIf
If lRet
	If !lSelVeiUti .or. !Empty(cBloqStat) // Nao mostrar veiculos que estao em Atendimentos com os STATUS informados neste Parametro

		For nCont := 1 to Len(aSM0)
			//
			cFilAnt := aSM0[nCont]
			//
			cQuery := "SELECT VV9.VV9_STATUS , VV9.VV9_FILIAL , VV9.VV9_NUMATE , VV0.VV0_CODVEN FROM "+RetSQLName("VVA")+" VVA , "+RetSQLName("VV0")+" VV0 , "+RetSQLName("VV9")+" VV9 "
			cQuery += "WHERE VVA.VVA_FILIAL='"+xFilial("VVA")+"' AND VVA.VVA_CHAINT='"+VV1->VV1_CHAINT+"' AND VVA.VVA_NUMTRA<>'"+cNumAte+"' AND VVA.D_E_L_E_T_ = ' ' AND "
			cQuery += "VV0.VV0_FILIAL=VVA.VVA_FILIAL AND VV0.VV0_NUMTRA=VVA.VVA_NUMTRA AND VV0.D_E_L_E_T_ = ' ' AND "
			cQuery += "VV9.VV9_FILIAL=VVA.VVA_FILIAL AND VV9.VV9_NUMATE=VVA.VVA_NUMTRA AND VV9.VV9_STATUS NOT IN ('C','F','T','R','D') AND VV9.D_E_L_E_T_ = ' '"
			dbUseArea( .T., "TOPCONN", TcGenQry( ,, cQuery ), cQAlAux , .F., .T. )
			While !( cQAlAux )->( Eof() )
				If !lSelVeiUti .or. ( cQAlAux )->( VV9_STATUS ) $ cBloqStat // STATUS de outro Atendimento do mesmo Veiculo que bloqueia novo Atendimento
    	    	   	cMsg := STR0009+CHR(13)+CHR(10)+CHR(13)+CHR(10) // Veiculo ja esta bloqueado!
    	    	   	cMsg += STR0019+" "+( cQAlAux )->( VV9_FILIAL )+CHR(13)+CHR(10) // Filial:
    	    	   	cMsg += STR0020+" "+( cQAlAux )->( VV9_NUMATE )+CHR(13)+CHR(10) // Atendimento:
					cMsg += STR0021+" "+( cQAlAux )->( VV0_CODVEN )+" - "+left(FM_SQL("SELECT A3_NOME FROM "+RetSqlName("SA3")+" WHERE A3_FILIAL='"+xFilial("SA3")+"' AND A3_COD='"+( cQAlAux )->( VV0_CODVEN )+"' AND D_E_L_E_T_=' '"),25) // Vendedor:
					lRet := .f.
		           	Exit
				EndIf
				( cQAlAux )->( dbSkip() )
			EndDo
			( cQAlAux )->( dbCloseArea() )
			If !lRet
				Exit
			EndIf
		Next
		cFilAnt := cBkpFilAnt
		
	EndIf
EndIf
If lRet .and. !Empty(cCodTes)
	cLocVei := VV1->VV1_LOCPAD
	if Empty(VV1->VV1_LOCPAD)
		cLocVei := GETMV("MV_LOCVEIN") //Novo
		if VV1->VV1_ESTVEI == '1'
			cLocVei := GETMV("MV_LOCVEIU") //Usado
		Endif
	Endif
	SB1->(dbSetOrder(7))
	if !SB1->(dbSeek(xFilial("SB1")+cGruVei+VV1->VV1_CHAINT))
		cMsg := STR0010 // Veiculo nao encontrado na tabela de produtos (SB1).
		lRet := .f.
	endif
	SB1->(dbSetOrder(1))
	nRecSB1 := SB1->(RecNo())
	If GetNewPar("MV_MIL0010","0") == "1" // Agrupa Itens por Modelo? ( 1-Sim / 0-Nao )
		VV2->(DbSetOrder(1))
		If VV2->(DbSeek(xFilial("VV2")+VV1->VV1_CODMAR+VV1->VV1_MODVEI)) .and. !Empty(VV2->VV2_PRODUT)
			If !SB1->(dbSeek(xFilial("SB1")+VV2->VV2_PRODUT)) // SB1 agrupado por Modelo
				SB1->(DbGoTo(nRecSB1)) // Volta SB1 do veiculo
				cMsg := STR0010 // Veiculo nao encontrado na tabela de produtos (SB1).
				lRet := .f.
			EndIf
		EndIf
	EndIf
	If Empty(cLocVei)
		cLocVei := SB1->B1_LOCPAD
	EndIf
	SB2->(dbSetOrder(1))
	If !SB2->(dbSeek(xFilial("SB2")+SB1->B1_COD+cLocVei)) .or. SB2->B2_QATU <= 0
		SF4->(dbSetOrder(1))
		SF4->(dbSeek(xFilial("SF4")+cCodTes))
		If SF4->F4_ESTOQUE == "S" // TES Movimenta Estoque
			If FGX_USERVL(xFilial("VAI"),__cUserID,"VAI_ESTNEG","<>","1") // nao Permite Faturar sem Estoque
				cMsg := STR0011 // Veiculo nao esta no estoque ou pertence a outra filial.
				lRet := .f.
			EndIf
		EndIf
	EndIf
	SB1->(DbGoTo(nRecSB1)) // Volta SB1 do veiculo
EndIf
If !Empty(cMsg)
	cMsg += chr(13)+chr(10)+chr(13)+chr(10)+STR0022+chr(13)+chr(10)+Alltrim(IIf(!Empty(VV1->VV1_CHASSI),VV1->VV1_CHASSI,VV1->VV1_CHAINT))+" - "+Alltrim(VV1->VV1_CODMAR)+" "+Alltrim(VV1->VV1_MODVEI) // Veiculo:
EndIf
If lRet

	For nCont := 1 to Len(aSM0)

		cFilAnt := aSM0[nCont]

		cSQL := "SELECT VVA.VVA_FILIAL, VV0.VV0_CODVEN, VV9.VV9_STATUS, VV9.VV9_NUMATE, SA3.A3_NOME "
		cSQL += "FROM "+RetSQLName("VVA")+" VVA , "+RetSQLName("VV0")+" VV0, "+RetSQLName("VV9")+" VV9, "+RetSQLName("SA3")+" SA3 "
		cSQL += "WHERE VVA.VVA_FILIAL='"+xFilial("VVA")+"' AND VVA.VVA_CHAINT='"+VV1->VV1_CHAINT+"' AND VVA.VVA_NUMTRA<>'"+cNumAte+"' AND VVA.D_E_L_E_T_=' ' AND "
		cSQL += "VV0.VV0_FILIAL=VVA.VVA_FILIAL AND VV0.VV0_NUMTRA=VVA.VVA_NUMTRA AND VV0.D_E_L_E_T_=' ' AND "
		cSQL += "VV9.VV9_FILIAL=VVA.VVA_FILIAL AND VV9.VV9_NUMATE=VVA.VVA_NUMTRA AND VV9.VV9_STATUS='A' AND VV9.D_E_L_E_T_=' ' AND " // Considerar somente atendimento em aberto 
		cSQL += "SA3.A3_FILIAL='"+xFilial("SA3")+"' AND SA3.A3_COD=VV0.VV0_CODVEN AND SA3.D_E_L_E_T_=' ' "
		cSQL += "ORDER BY VVA.VVA_FILIAL, VV9.VV9_NUMATE"
		dbUseArea( .T., "TOPCONN", TcGenQry( ,, cSQL ), "TATEND" , .F., .T. )
		cSQL := ""
		While !TATEND->(Eof())
			cSQL += AllTrim(RetTitle("VVA_FILIAL"))+": "+TATEND->VVA_FILIAL +" - "+AllTrim(RetTitle("VV9_NUMATE"))+": "+TATEND->VV9_NUMATE +" - "+AllTrim(RetTitle("VV0_CODVEN"))+": "+AllTrim(TATEND->A3_NOME)+CHR(13)+CHR(10)+ ;
					  AllTrim(RetTitle("VV9_STATUS"))+": "+IIf(VV1->VV1_SITVEI == "1",STR0012,STR0013)+CHR(13)+CHR(10)+Replicate("-",80)+CHR(13)+CHR(10) // Em Aberto com Veiculo ja Vendido / Atendimento em Aberto
			TATEND->(dbSkip())
		EndDo
		TATEND->(dbCloseArea())
		If !Empty(cSQL)
			If !Empty(cMsg)
				cMsg += chr(13)+chr(10)+chr(13)+chr(10)
			EndIf
			cMsg += STR0014+chr(13)+chr(10)+ Replicate("-",80)+CHR(13)+CHR(10)+cSQL // Chassi selecionado no(s) seguinte(s) atendimento(s):
			Exit
		EndIf

	Next
	cFilAnt := cBkpFilAnt

EndIf
If !Empty(cMsg)
	If lRet // Informativo!
		If nTp == 1 // Selecao do Veiculo
			Aviso(STR0015,cMsg,{STR0017},3) // Informativo! / OK
		EndIf
	Else // Validacao - Impossivel continuar!
		Aviso(STR0016,cMsg,{STR0017},3) // Impossivel continuar! / OK
	EndIf
EndIf
dbSelectArea("VV1")
Return(lRet)