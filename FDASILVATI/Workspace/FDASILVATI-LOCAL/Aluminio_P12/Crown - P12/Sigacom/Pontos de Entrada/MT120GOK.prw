#INCLUDE "rwmake.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ MT120GOK ³ Autor ³ FABRICIO F. SANTOS    ³ Data ³ 16/09/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ No momento da alteração de um pedido de compras limpa o    ³±±
±±³          ³ campo C7_CRWUSUL                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SIGACOM - Ao gravar um pedido de compras (MATA120)    	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³						Historico de Alteracoes                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Data      ³ Analista				 	                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ 03/07/13 ³ Felipe Geraldo (MRC) - PROJETO A009/13 SEA - Chamado 275364³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alteracao ³ Chama funcao de envio do WF para solicitante e aprovador   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ 09/09/13 ³ Felipe Geraldo (MRC) - Chamado 279428					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alteracao ³ Verifica parametro p/ enviar emails de aviso a solicitante,³±±
±±³          ³ comprador e aprovador									  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ 13/11/13 ³ Felipe Geraldo (MRC) - Chamado 284465					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alteracao ³ Na alteracao, no caso do grupo de aprovacao for diferente, ³±±
±±³          ³ o sistema nao esta alterando o campo C7_APROV			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ 04/08/14 ³ Alex Borges (MRC) - Chamado 301935 - Projeto SEA II.  	  ³±±
±±³          ³ Verificar se o Item do Pedido possui informações na PCF.   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ 13/10/14 ³ Alex Borges (MRC) - Chamado 301935 - Projeto SEA II.  	  ³±±
±±³          ³ Mudança de escopo, buscar na solicitacao de compra se o grp³±±
±±³          ³ a solicitacao pertence ao RH.                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ 16/09/15 ³ Alex Borges (MRC) - Chamado 331095 - Definição do Grupo de ³±±
±±³          ³ aprovação quando a AE pertencer ao RH.                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ 02/01/17 ³ Ricardo Lima - Chamado 358103 - Preenche campo OBS na SCR  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function MT120GOK()

Local _aArea    := GetArea()
Local _SC7Area  := SC7->(GetArea())
Local _cNroPar  := ""
Local _cCodCC   := ""
Local _cCodPro  := ""
Local _cNumPed  := ParamIXB[1]
Local _cGrpPC   := Iif(ParamIXB[2],Alltrim(SC7->C7_APROV),"")
Local _cGrpSX6  := Alltrim(GetNewPar("MV_PCAPROV","000001"))
Local _lContAlc := GetNewPar("CE_CONTALC",.T.)
Local _lEnvSoli := GetNewPar("CE_PARWF03",.T.)
Local _lEnvComp := GetNewPar("CE_PARWF04",.T.)
Local _lEnvApro := GetNewPar("CE_PARWF05",.T.)
Local _lAutEnt  := Iif(Alltrim(FunName())=="MATA122",.T.,.F.) // 16/09/15 - Alex Borges (MRC) - Chamado 331095     
Local _cMsgObs  := ""     // Ricardo Lima - 02/01/17


    // Ricardo Lima - 02/01/17
    SC7->(dbSetOrder(1))
	If SC7->(dbSeek(xFilial("SC7") + ParamIXB[1] ))
		While !SC7->(EOF()) .AND. SC7->C7_FILIAL == xFilial("SC7") .AND. SC7->C7_NUM == ParamIXB[1]
			  _cMsgObs  += ALLTRIM(SC7->C7_OBS) + ", "
			SC7->(dbSkip())
		EndDo
	EndIf

	DbSelectArea("SCR")
	DbSetOrder(4)
	if DbSeek( xFilial("SCR") + _cNumPed )
		While !SCR->(EOF()) .AND. SCR->CR_FILIAL == xFilial("SCR") .AND. alltrim(SCR->CR_NUM) == ParamIXB[1]
			  RecLock("SCR",.F.)
			    SCR->CR_OBS := _cMsgObs
			  SCR->(MsUnLock())
			SCR->(dbSkip())
		EndDo
	endif

If ParamIXB[3]

	//Felipe (MRC) - 13/11/13 - Atualiza as variaveis para buscar o novo grupo de aprovacao
	_cNroPar := Alltrim(aCols[ n,aScan(aHeader , {|x| Trim(x[2])=="C7_PARNUM"   }) ])
	_cCodCC  := Alltrim(aCols[ n,aScan(aHeader , {|x| Trim(x[2])=="C7_CC"       }) ])
	_cCodPro := Alltrim(aCols[ n,aScan(aHeader , {|x| Trim(x[2])=="C7_PRODUTO"  }) ])
    _cNumSC  := Alltrim(aCols[ n,aScan(aHeader , {|x| Trim(x[2])=="C7_NUMSC"    }) ])
    _cItSC   := Alltrim(aCols[ n,aScan(aHeader , {|x| Trim(x[2])=="C7_ITEMSC"   }) ])
	
	_lCheckGrp := .T. // Alex Borges - 02/09/2014 - Chamado 301935
	
	//busca o grupo de aprovação na tabela PCF.  // Alex Borges - 02/09/2014 - Chamado 301935
	If Empty(_cNroPar)
		/*_cGrupo := POSICIONE("SB1",1,xFilial("SB1")+_cCodPro,"B1_GRUPO")     
		_cTipo  := POSICIONE("SB1",1,xFilial("SB1")+_cCodPro,"B1_TIPO")
		dbSelectArea("PCF")
		dbSetOrder(1)
		If dbSeek(xFilial("PCF")+_cTipo+_cGrupo)
			_cGrpPC := PCF->PCF_APROV 
			_lCheckGrp := .F.
		EndIf*/  // Alex Borges 13/10/2014 - Chamado 301935 - Mudanca de escopo
		//Busca a solicitacao de compra
		
		// 16/09/15 - Alex Borges (MRC) - Chamado 331095
		If _lAutEnt
			dbSelectArea("SC3")                                  
			dbSetOrder(1)
			If dbSeek( xFilial("SC3") + _cNumSC + _cItSC )
				// Se for do RH, o grupo de aprovação sera o especifico
				If SC3->C3_A_RH = 'S'
					_cGrpPC := GETMV("CE_GRPRH")
					_lCheckGrp := .F.
				EndIf
			EndIf	
		Else
			dbSelectArea("SC1")                                  
			dbSetOrder(1)
			If dbSeek( xFilial("SC1") + _cNumSC + _cItSC )
				// Se for do RH, o grupo de aprovação sera o especifico
				If SC1->C1_A_RH = 'S'
					_cGrpPC := GETMV("CE_GRPRH")
					_lCheckGrp := .F.
				EndIf
			EndIf
		EndIf
    EndIf
        
    If  _lCheckGrp
    	//Felipe (MRC) - 13/11/13 - Retorna o novo grupo de aprovacao
		_cGrpPC := U_GetGrpAp(_cNroPar,_cCodCC,_cCodPro)
    EndIf

	SC7->(dbSetOrder(1))
	If SC7->(dbSeek(xFilial()+ParamIXB[1]))
		While !SC7->(EOF()) .AND. SC7->C7_FILIAL == xFilial("SC7") .AND. SC7->C7_NUM == ParamIXB[1]
			RecLock("SC7",.F.)
			SC7->C7_CRWUSUL := ""
			//Felipe (MRC) - 13/11/13 - Atualiza o grupo de aprovacao
			If Alltrim(SC7->C7_APROV) <> Alltrim(_cGrpPC)
				SC7->C7_APROV := _cGrpPC
			EndIf
			SC7->(MsUnLock())
			SC7->(dbSkip())
		EndDo
	EndIf
	
EndIf

//Felipe (MRC) - 03/07/13 - Chamada da funcao para envio de email WF
If ParamIXB[2] //Se eh inclusao ou copia
    
	/*
	//Alex Borges - 04/08/14 - Chamado 301935
	_cCodPro := Alltrim(aCols[ n,aScan(aHeader , {|x| Trim(x[2])=="C7_PRODUTO"}) ])
	_cNroPar := Alltrim(aCols[ n,aScan(aHeader , {|x| Trim(x[2])=="C7_PARNUM"}) ])
	
	//busca o grupo de aprovação na tabela PCF.  // Alex Borges - 02/09/2014 - Chamado 301935
	If Empty(_cNroPar)
		_cGrupo := POSICIONE("SB1",1,xFilial("SB1")+_cCodPro,"B1_GRUPO")     
		_cTipo  := POSICIONE("SB1",1,xFilial("SB1")+_cCodPro,"B1_TIPO")
		dbSelectArea("PCF")
		dbSetOrder(1)
		//Se encontrar registro, atualiza o grupo de aprovação do Pedido de Compra
		If dbSeek(xFilial("PCF")+_cTipo+_cGrupo)
			SC7->(dbSetOrder(1))
			If SC7->(dbSeek(xFilial()+ParamIXB[1]))
				While !SC7->(EOF()) .AND. SC7->C7_FILIAL == xFilial("SC7") .AND. SC7->C7_NUM == ParamIXB[1]
					// Atualiza o Grupo de Aprovacao
					RecLock("SC7",.F.)
					SC7->C7_APROV := PCF->PCF_APROV
					SC7->(MsUnLock())
					SC7->(dbSkip())
				EndDo
			EndIf 
		EndIf
    EndIf */ //Alex Borges 13/10/2014 - Chamado 301935 - Mudança de escopo.
    
    _cNroPar := Alltrim(aCols[ n,aScan(aHeader , {|x| Trim(x[2])=="C7_PARNUM"   }) ])
    
    If Empty(_cNroPar)
    	
    	//Verifica se a solicitação de compra pertence ao RH
    	SC7->(dbSetOrder(1))
		If SC7->(dbSeek(xFilial()+ParamIXB[1]))
			While !SC7->(EOF()) .AND. SC7->C7_FILIAL == xFilial("SC7") .AND. SC7->C7_NUM == ParamIXB[1]
				dbSelectArea("SC1")                                  
				dbSetOrder(1)
				If dbSeek( xFilial("SC1") + SC7->C7_NUMSC + SC7->C7_ITEMSC )
					// Se for do RH, o grupo de aprovação sera o especifico
					If SC1->C1_A_RH = 'S'
						_cGrpPC := GETMV("CE_GRPRH")
						Exit
					EndIf
				EndIf
				SC7->(dbSkip())
			EndDo
		EndIf 
		
		// se for do RH atualiza o grupo de aprovacao
		If !Empty(_cGrpPC)
			SC7->(dbSetOrder(1))
			If SC7->(dbSeek(xFilial()+ParamIXB[1]))
				While !SC7->(EOF()) .AND. SC7->C7_FILIAL == xFilial("SC7") .AND. SC7->C7_NUM == ParamIXB[1]
					// Atualiza o Grupo de Aprovacao
					RecLock("SC7",.F.)
					SC7->C7_APROV := _cGrpPC
					SC7->(MsUnLock())
					SC7->(dbSkip())
				EndDo
			EndIf 
		EndIf
    EndIf
    
    
    
	If _lEnvSoli //Felipe (MRC) - 09/09/13 - Se envia email aos solicitantes

		//Busca os solicitantes
		_aSolicit := U_GetSolic(_cNumPed)

		//Envia email aos solicitantes e comprador
		If Len(_aSolicit) > 0
			U_ALUCOM44(0,_cNumPed,_aSolicit,3)
		EndIf

	EndIf
	
	//Envia email ao aprovador N1
	If _lContAlc .AND. _cGrpPC <> _cGrpSX6
		U_ALUCOM44(1,_cNumPed,_cGrpPC,3)
	EndIf

ElseIf ParamIXB[3] //Se eh alteracao

	If _lEnvSoli //Felipe (MRC) - 09/09/13 - Se envia email aos solicitantes

		//Busca os solicitantes
		_aSolicit := U_GetSolic(_cNumPed)

		//Envia email aos solicitantes e comprador
		If Len(_aSolicit) > 0
			U_ALUCOM44(0,_cNumPed,_aSolicit,4)
		EndIf
	
	EndIf
	
	//Envia email ao aprovador N1
	If _lContAlc .AND. _cGrpPC <> _cGrpSX6
		U_ALUCOM44(1,_cNumPed,_cGrpPC,4)
	EndIf

EndIf

RestArea(_SC7Area)
RestArea(_aArea)

Return