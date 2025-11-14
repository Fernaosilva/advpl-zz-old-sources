#include "protheus.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ MT120APV ³ Autor ³ Felipe Geraldo - MRC  ³ Data ³ 01/07/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Ponto de entrada para gravar o grupo de aprovacao do PC	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Ponto de entrada padrao.                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SIGACOM - PROJETO A009/13 SEA - CHAMADO 275364             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³Chamado³ Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alex Borges ³11/08/14³301935 ³PROJETO A025/13 SEA II busca na tabela PCF±±
±±³            ³        ³       ³pelo Tipo e Grupo de produto, se existir ³±±
±±³            ³        ³       ³o grupo de aprovação é a da PCF, caso    ³±±
±±³            ³        ³       ³contrario continua os criterios de defini³±±
±±³            ³        ³       ³ção de Grupo de aprovação.               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alex Borges ³13/10/14³301935 ³PROJETO A025/13 SEA II. Mudanca de escopo ±±
±±³            ³        ³       ³verficiar se a solicitacao de compra      ±±
±±³            ³        ³       ³pertence ao RH, se sim, direciona p/ o grp±±
±±³            ³        ³       ³ de aprovacao correto.                    ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alex Borges ³16/09/15³331093 ³Correção da definição do grupo de aprovação±
±±³            ³        ³       ³quando for de RH vindo da cotação.        ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alex Borges ³12/01/18³362811 ³Revisão Protheus 12                       ±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function MT120APV()

//Variaveis Locais
Local _aAreaAtu  := GetArea()
Local _aAreaSC1  := SC1->(GetArea())
Local _aAreaSC3  := SC3->(GetArea())
Local _aAreaZZA  := ZZA->(GetArea())
Local _aAreaCTT  := CTT->(GetArea())
Local _aAreaSBM  := SBM->(GetArea())
Local _aAreaSB1  := SB1->(GetArea())
//Local _lCotacao := Iif( Alltrim(FUNNAME())=="MATA160",.T.,.F. ) Alex Borges - 12/01/18 - Chamado 362811
Local _lCotacao := Iif( Alltrim(FUNNAME())=="MATA161",.T.,.F. )
Local _cMensagem := "Aguarde, buscando o grupo de Aprovação..."

//Variaveis Privadas
Private _cGrupoAp := ""
Private _lContAlc := GetNewPar("CE_CONTALC",.T.)

//Rotina que valida o pedido/cotacao
If _lCotacao
	Processa({|| GetGrpCo() }, _cMensagem )
Else
	Processa({|| GetGrpPc() }, _cMensagem )
EndIf

//Caso nao seja localizado o grupo de aprovacao grava com o grupo padrao
If Empty(_cGrupoAp)
	_cGrupoAp := GetNewPar("MV_PCAPROV","000001")
	//Se o controle de alcada esta habilitado
	If _lContAlc 
		MsgInfo( "Falha ao localizar o grupo de aprovação. Verifique o pedido " + SC7->C7_NUM  + " pois não será enviado para aprovação via Workflow!!!" , "Sem aprovador" )
	EndIf
EndIf

//Restaura Areas
RestArea(_aAreaSC1)
RestArea(_aAreaSC3)
RestArea(_aAreaZZA)
RestArea(_aAreaCTT)
RestArea(_aAreaSBM)
RestArea(_aAreaSB1)
RestArea(_aAreaAtu)

Return _cGrupoAp

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ GetGrpPc ³ Autor ³ Felipe Geraldo        ³ Data ³ 01/07/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Busca e retorna o grupo de aprovacao do PC				  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function GetGrpPc()

//Variaveis Locais
Local _nPosParNu := aScan(aHeader,{|x| Trim(x[2])=="C7_PARNUM"})
Local _nPosCeCus := aScan(aHeader,{|x| Trim(x[2])=="C7_CC"})
Local _nPosCodPr := aScan(aHeader,{|x| Trim(x[2])=="C7_PRODUTO"})
Local _nPosNumSC := aScan(aHeader,{|x| Trim(x[2])=="C7_NUMSC"})
Local _nPosItSC  := aScan(aHeader,{|x| Trim(x[2])=="C7_ITEMSC"})  
Local _cParNum   := ""
Local _cCenCus   := ""
Local _cCodProd  := ""
Local _cNumSC    := "" 
Local _cItSC     := ""
Local _cGrpProd  := ""
Local _lAutEnt   := Iif(Alltrim(FunName())=="MATA122",.T.,.F.)

//Regra de processamento
ProcRegua(1)

For _ni:=1 To Len(aCols)

	//Incrementa reggua de processamento
	IncProc("Localizando Grupo de Aprovação para o Pedido: " + Alltrim(SC7->C7_NUM) )

	//Se a linha nao esta deletada
	If !aCols[_ni,Len(aHeader)+1]  
	
		//Atualiza as variaveis conforme o item
		_cCodProd := Alltrim(aCols[_ni,_nPosCodPr])
		_cNumSC   := Alltrim(aCols[_ni,_nPosNumSC])
		_cItSC    := Alltrim(aCols[_ni,_nPosItSC])
		_cCenCus  := Alltrim(aCols[_ni,_nPosCeCus])

		//Busca o nro da PAR na SC pois ainda nao esta gravado no PC (GRVSC7 eh executado apos esse PE)
		If Empty(_cNumSC)
			_cParNum := Alltrim(aCols[_ni,_nPosParNu])
		Else
			If !_lAutEnt
				dbSelectArea("SC1")
				dbSetOrder(1)
				If dbSeek( xFilial("SC1") + _cNumSC + _cItSC )
					_cParNum  := Alltrim(SC1->C1_PARNUM)
				EndIf
			Else
				_cParNum := Alltrim(aCols[_ni,_nPosParNu])
			EndIf
		EndIf
	
		If !Empty(_cParNum) //Grupo de aprovacao pela PAR
	
			//Posiciona no cadastro da PAR
			dbSelectArea("ZZA")
			dbSetOrder(1)
			If dbSeek( xFilial("ZZA") + _cParNum )
				_cGrupoAp := Alltrim(ZZA->ZZA_A_GAPR)
				Exit
			EndIf
				
	    Else
	    	lContinua := .T. // Alex Borges - 02/09/14 - Chamado 301935
			
			/*//busca o grupo de aprovação na tabela PCF.
			_cGrupo := POSICIONE("SB1",1,xFilial("SB1")+_cCodProd,"B1_GRUPO")
			_cTipo  := POSICIONE("SB1",1,xFilial("SB1")+_cCodProd,"B1_TIPO")
			dbSelectArea("PCF")
			dbSetOrder(1)
			If dbSeek(xFilial("PCF")+_cTipo+_cGrupo)
				_cGrupoAp := PCF->PCF_APROV
				Exit
			Else
				lContinua := .T.
			EndIf*/ // Alex Borges 13/10/2014 - Chamado 301935 - Mudanca de escopo.
			
			//Alex Borges - 16/09/2015 - Chamados 331093,331095
			If _lAutEnt   
				//Busca o contrato
				dbSelectArea("SC3")                                  
				dbSetOrder(1)
				If dbSeek( xFilial("SC3") + _cNumSC + _cItSC )
					// Se for do RH, o grupo de aprovação sera o especifico
					If SC3->C3_A_RH = 'S'
						_cGrupoAp := GETMV("CE_GRPRH")
						lContinua := .F.
					EndIf
				EndIf		
			Else	
				//Busca a solicitacao de compra
				dbSelectArea("SC1")                                  
				dbSetOrder(1)
				If dbSeek( xFilial("SC1") + _cNumSC + _cItSC )
					// Se for do RH, o grupo de aprovação sera o especifico
					If SC1->C1_A_RH = 'S'
						_cGrupoAp := GETMV("CE_GRPRH")
						lContinua := .F.
					EndIf
				EndIf
			EndIf
		
	    	If lContinua
		    	If !Empty(_cCenCus) //Grupo de aprovacao pelo centro de custo
					//Posiciona no cadastro do centro de custo
					dbSelectArea("CTT")
					dbSetOrder(1)
					If dbSeek( xFilial("CTT") + _cCenCus )
						_cGrupoAp := Alltrim(CTT->CTT_A_GAPR)
						Exit
					EndIf
	
				Else //Grupo de aprovacao pelo grupo de produto
					//Posiciona no cadastro do grupo do produto
					_cGrpProd := Posicione("SB1" , 1 , xFilial("SB1") + _cCodProd , "B1_GRUPO" )
					dbSelectArea("SBM")
					dbSetOrder(1)
					If dbSeek( xFilial("SBM") + _cGrpProd )
						_cGrupoAp := Alltrim(SBM->BM_A_GAPR)
						Exit
					EndIf
			
				EndIf
			EndIf
		EndIF
	EndIf
	
Next
		        
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ GetGrpCo ³ Autor ³ Felipe Geraldo        ³ Data ³ 01/07/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Busca e retorna o grupo de aprovacao da cotacao para o PC  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function GetGrpCo()

//Variaveis Locais
Local _cNumSC   := SC7->C7_NUMSC
Local _cItSC    := SC7->C7_ITEMSC
Local _cCodProd := Alltrim(SC7->C7_PRODUTO)
Local _cCenCus  := Alltrim(SC7->C7_CC)
Local _cGrpProd := ""
Local _cParNum  := ""
Local _cPertRH  := ""

//Regra de processamento
ProcRegua(1)

//Incrementa reggua de processamento
IncProc("Localizando Grupo de Aprovação para o Pedido: " + Alltrim(SC7->C7_NUM) )

//Busca o nro da PAR na SC pois ainda nao esta gravado no PC (GRVSC7 eh executado apos esse PE)
dbSelectArea("SC1")
dbSetOrder(1)
If dbSeek( xFilial("SC1") + _cNumSC + _cItSC )
	_cParNum := Alltrim(SC1->C1_PARNUM)
	_cPertRH := Alltrim(SC1->C1_A_RH)
EndIf

If !Empty(_cParNum) //Grupo de aprovacao pela PAR

	//Posiciona no cadastro da PAR
	dbSelectArea("ZZA")
	dbSetOrder(1)
	If dbSeek( xFilial("ZZA") + _cParNum )
		_cGrupoAp := Alltrim(ZZA->ZZA_A_GAPR)
	EndIf

//Alex Borges - 16/09/15 - Chamado 331093		
ElseIf _cPertRH = "S"
	_cGrupoAp := GETMV("CE_GRPRH")

ElseIf !Empty(_cCenCus) //Grupo de aprovacao pelo centro de custo

	//Posiciona no cadastro do centro de custo
	dbSelectArea("CTT")
	dbSetOrder(1)
	If dbSeek( xFilial("CTT") + _cCenCus )
		_cGrupoAp := Alltrim(CTT->CTT_A_GAPR)
	EndIf

Else //Grupo de aprovacao pelo grupo de produto

	//Posiciona no cadastro do grupo do produto
	_cGrpProd := Posicione("SB1" , 1 , xFilial("SB1") + _cCodProd , "B1_GRUPO" )
	dbSelectArea("SBM")
	dbSetOrder(1)
	If dbSeek( xFilial("SBM") + _cGrpProd )
		_cGrupoAp := Alltrim(SBM->BM_A_GAPR)
	EndIf

EndIf

Return