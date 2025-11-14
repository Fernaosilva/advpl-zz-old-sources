#INCLUDE "RWMAKE.CH"
#Include "TopConn.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³ EICGI400 ³ AUTOR ³ Alex Borges           ³ DATA ³23/10/2014³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€ŽO:³ Ponto Entrada para atualizar definir o Grupo de aprovacao  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³ SIGAEIC - Alumínio - Chamado pela rotina EICPO400          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³USADO EM: ³ Importacao - Chamado:                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€ŽO INICIAL.              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Alex Borges   ³24/07/14³ Chamado 301935 - Projeto SEA II Define o grupo±±
±±³               ³        ³ de aprovacao da PO                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

USER FUNCTION EICGI400()

If PARAMIXB ="ANTESMaAlcDoc"
	_aArea    := GetArea()	
	_cNumPed  := SW2->W2_PO_SIGA
	_cParNum  := ""
	_cNumSC   := ""
	_cItSC    := ""
	_cCenCus  := ""
	_cCodProd := ""
	_cGrpApr  := ""
	lContinua := .F.
	
	
	If INCLUI
		// Busca a SI
		lContinua := .T.
		dbSelectArea("SW0")
		dbSetOrder(1)
		If dbSeek( xFilial("SW0") +WORK->WKCC + WORK->WKSI_NUM)
			// Busca a solicitacao de compra
			dbSelectArea("SC1")
	   		dbSetOrder(1)
	   		If dbSeek( xFilial("SC1") + SW0->W0_C1_NUM)
	   			While (SC1->(!EOF()) .AND. xFilial("SC1")= SC1->C1_FILIAL .AND. SW0->W0_C1_NUM = SC1->C1_NUM	)
	   				_cNumSC   := SC1->C1_NUM
					_cItSC    := SC1->C1_ITEM
	   				_cParNum  := Alltrim(SC1->C1_PARNUM)
	   				_cCodProd := SC1->C1_PRODUTO
	   			    Exit
				    SC1->(dbSkip())
				EndDo
			EndiF
		EndIf
	Else
		DbSelectArea("SC7")
		DbSetOrder(1)
		if DbSeek(xFilial("SC7") + alltrim(SW2->W2_PO_SIGA) ) // Alex Borges 09/09/2014 - Chamado 301935	 
			WHILE SC7->(!EOF()) .AND. xFilial("SC7")=SC7->C7_FILIAL .AND. SW2->W2_PO_SIGA = SC7->C7_NUM	 
				If SC7->C7_ENCER <> 'E'
					lContinua := .T.
					_cNumSC   := SC7->C7_NUMSC
					_cItSC    := SC7->C7_ITEMSC
					_cCenCus  := SC7->C7_CC
					_cCodProd := SC7->C7_PRODUTO
					If !Empty(SC7->C7_PARNUM)
					    _cParNum  := SC7->C7_PARNUM
					EndIf
					Exit
				EndIf
				SC7->(DbSkip())
			ENDDO
		endif
	EndIf
	
	If !Empty(_cParNum) //Grupo de aprovacao pela PAR

		//Posiciona no cadastro da PAR
		dbSelectArea("ZZA")
		dbSetOrder(1)
		If dbSeek( xFilial("ZZA") + _cParNum )
			If Empty(ZZA->ZZA_A_GAPR)
				MsgInfo( "A PAR informada no item " + _cItemPC + " do pedido não possui grupo de aprovação cadastrada. Favor verificar o cadastro da PAR " + _cParNum + " !!!" , "Não Permitido" )
			Else
				_cGrpApr := Alltrim(ZZA->ZZA_A_GAPR)
			EndIf
		EndIf
			
    Else 
       	
    	//Busca a solicitacao de compra
		dbSelectArea("SC1")                                  
		dbSetOrder(1)
		If dbSeek( xFilial("SC1") + _cNumSC + _cItSC )
			// Se for do RH, o grupo de aprovação sera o especifico
			If SC1->C1_A_RH = 'S'
				_cGrpApr := GETMV("CE_GRPRH")
				lContinua := .F.
			EndIf
		EndIf
        
    	If lContinua
		    If !Empty(_cCenCus) //Grupo de aprovacao pelo centro de custo

				//Posiciona no cadastro do centro de custo
				dbSelectArea("CTT")
				dbSetOrder(1)
				If dbSeek( xFilial("CTT") + _cCenCus )
					If Empty(CTT->CTT_A_GAPR)
						MsgInfo( "O Centro de Custo informado no item " + _cItemPC + " do pedido não possui grupo de aprovação cadastrado. Favor verificar o cadastro do Centro de Custo " + Alltrim(_cCenCus) + " !!!" , "Não Permitido" )
					Else
						If Empty(_cGrpApr)
							_cGrpApr := Alltrim(CTT->CTT_A_GAPR)
							lContinua := .F.
						Else
							If _cGrpApr <> Alltrim(CTT->CTT_A_GAPR)
								MsgInfo( "Existem itens no pedido com grupos de aprovações diferentes. Favor verificar os campos PAR, Centro de Custo e Produto!!!" , "Não Permitido" )
							EndIf
						EndIf
					EndIf
				Else
				EndIf
            EndIf
			
			If lContinua 
			
				//Posiciona no cadastro do grupo do produto
				If Empty(_cCodProd)
					_cCodProd:= WORK->WKCOD_I
				EndIf
				_cGrpProd := Posicione("SB1" , 1 , xFilial("SB1") + _cCodProd , "B1_GRUPO" )
				dbSelectArea("SBM")
				dbSetOrder(1)
				If dbSeek( xFilial("SBM") + _cGrpProd )
					If Empty(SBM->BM_A_GAPR)
						_lRet := .F.
						MsgInfo( "O grupo do produto informado no item " + _cItemPC + " do pedido não possui grupo de aprovação cadastrado. Favor verificar o cadastro do Grupo do Produto " + Alltrim(_cCodProd) + " !!!" , "Não Permitido" )
					Else
						If Empty(_cGrpApr)
							_cGrpApr := Alltrim(SBM->BM_A_GAPR)
						Else
							If _cGrpApr <> Alltrim(SBM->BM_A_GAPR)
								MsgInfo( "Existem itens no pedido com grupos de aprovações diferentes. Favor verificar os campos PAR, Centro de Custo e Produto!!!" , "Não Permitido" )
							EndIf
						EndIf
					EndIf
				EndIf
			EndIf
		EndIf
	EndIf
	
	If Empty(_cGrpApr)// Quando nao encontrar nenhum grupo, busca o grupo generico no parametro padrao de PC
		_cGrpApr := GETMV("MV_PCAPROV")
	EndIf
	
	dbSelectArea("SC7")
	SC7->(dbGoTop())
	SC7->(dbSetOrder(1))
	If SC7->(dbSeek(xFilial("SC7")+_cNumPed))
		While !SC7->(EOF()) .AND. SC7->C7_FILIAL == xFilial("SC7") .AND. SC7->C7_NUM == _cNumPed
			RecLock("SC7",.F.)
			SC7->C7_CRWUSUL := ""
			SC7->C7_APROV := _cGrpApr
			SC7->(MsUnLock())
			SC7->(dbSkip())
		EndDo
	EndIf
	RestArea (_aArea)
	
	//Define a variavel padrao com o grupo de aprovação desejado
	cGrAprov := _cGrpApr
	
	dbSelectArea("SY1")
	SY1->(DBSetOrder(1))
	IF SY1->(DbSeek(xFilial("SY1")+SW2->W2_COMPRA))
	   	RecLock("SY1",.F.)
		SY1->Y1_GRAPROV := cGrAprov 
		SC7->(MsUnLock())  
	ENDIF
	
EndIf

Return