#include "rwmake.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ExecBlock ³TDCFG002  ³ Por: Antonio Cordeiro de Moura³ Data ³JULHO/2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Retorna valor unitario com reducao de impostos a partir da ³±±
±±³          ³ tabela de precos. (DA1)                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Especifico Template Combustivel / Lubrificantes            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±³Update    ³ Irina Sanches Pires                                        ³±±
±±³ 25/07/03 ³ Utilizacao da Nova tabela de MVA modificando a busca das   ³±±
±±³          ³ informacoes necessarias                                    ³±±
±±³          ³															  ³±±
±±³ 28/06/12 ³ Rodrigo Aguilar								              ³±±
±±³          ³ Realizada alteracao para o Estado "BA", onde o sistema     ³±±
±±³          ³ deve calcular o valor do produto pelo MVA e pelo PMPF      ³±±
±±³          ³ utilizando sempre o maior valor calculado                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Template Function TDCFG002()

Local _aArea		:= GetArea()
Local _nPosCOD   	:= aScan(aHeader,{|x| Upper(alltrim(x[2])) == "C6_PRODUTO"})	
Local _nPosPRCVEN	:= aScan(aHeader,{|x| Upper(alltrim(x[2])) == "C6_PRCVEN"})	
Local _nPosX_VLVEN	:= aScan(aHeader,{|x| Upper(alltrim(x[2])) == "C6_X_VLVEN"})
Local _nPosX_PDESC	:= aScan(aHeader,{|x| Upper(alltrim(x[2])) == "C6_X_PDESC"})

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Preco de Lista³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local _nPosPRUNIT	:= aScan(aHeader,{|x| Upper(alltrim(x[2])) == "C6_PRUNIT"})	
Local _nPosVALOR  	:= aScan(aHeader,{|x| Upper(alltrim(x[2])) == "C6_VALOR"})
Local _nPosQTDVEN   := aScan(aHeader,{|x| Upper(alltrim(x[2])) == "C6_QTDVEN"})
Local _nPosX_TPOP	:= aScan(aHeader,{|x| Upper(alltrim(x[2])) == "C6_X_TPOP"})
Local _nPosFRETE	:= aScan(aHeader,{|x| Upper(alltrim(x[2])) == "C6_X_FRETE"})
Local _nPosTes  	:= aScan(aHeader,{|x| Upper(alltrim(x[2])) == "C6_TES"})
Local _nRedutor		:= 1
Local _nQtde		:= aCols[n,_nPosQTDVEN]
Local _nVlRedut		:= 0
Local _aAreaSX3		:= SX3->(GetArea())
Local _lC6_X_PDESC
Local _nVlLiq		:= aCols[n,_nPosPRUNIT] + aCols[n,_nPosFRETE] - aCols[n,_nPosX_PDESC]
Local _nBcRed       :=0   
Local _nBcRedPmPf   :=0   
Local _nBcRedMva    :=0   
Local _nRedPP       :=1
Local _nRedST       :=1 

Local cMvEstado     := GetNewPar("MV_ESTADO","") 
Local lRecPrcQ   	:= GetNewPar("MV_RECPRC",.F.)  // Permite o recalculo do preço final 

CHKTEMPLATE("DCLFIS")   

lNewTab := .T.

SX3->(dbSetOrder(2))
If !SX3->(dbSeek("LLA_PROD"))
	If (GetVersao(.F.)=="11" .Or. GetRpoRelease()<"12.1.016")
		lNewTab := .F.
	Else
		Final("Ambiente desatualizado. Entre em contato com o suporte.")
	Endif
Endif

SX3->(dbSetOrder(2))
_lC6_X_PDESC := SX3->(dbSeek("C6_X_PDESC"))
SX3->(RestArea(_aAreaSX3))

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Posiciono no Produto³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SB1->(dbSetOrder(1))
SB1->(MsSeek(xFilial("SB1")+aCols[n,_nPosCOD]))

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Posiciono do Tipo de Entrada e Saida³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SF4->(dbSetOrder(1))
SF4->(MsSeek(xFilial("SF4")+aCols[n,_nPosTes]))

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Se possuir redução da base de calculo do icms PP ou do icms ST ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if SF4->F4_BASEICM > 0 
   _nRedPP := SF4->F4_BASEICM / 100
endif 
if SF4->F4_BSICMST > 0 
   _nRedST := SF4->F4_BSICMST / 100
endif 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Somente irei alterar o valor liquido quando for um preco digitado, ou houver desconto. Caso³
//³contrario considero o valor de venda como sendo o preco de tabela                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if ReadVar() $ "M->C6_X_VLVEN|M->C6_QTDVEN"
	_nVlLiq := aCols[n,_nPosX_VLVEN]
elseif _lC6_X_PDESC
	IF _nVlliq <> 0
		_nVlLiq	:= aCols[n,_nPosPRUNIT] + aCols[n,_nPosFRETE] - aCols[n,_nPosX_PDESC]
	endif
endif

If _nVlLiq == 0
	(_nVlLiq) := aCols[n,_nPosPRCVEN] 
EndIf

_nBcRed:=_nVlLiq * _nQtde

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Calculando o redutor a partir do MVA E PMPF³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
IF SF4->F4_SITTRIB $ GetMV("MV_ICMSST") .and. !EMPTY(aCols[n,_nPosX_TPOP])
	_nAliqST  := 0
	_nAliqPP  := 0
	_nMVA     := 0
	_nPMPF    := 0
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Buscando as Aliquotas de ICMS Proprio e Substituto³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("LBX")
	dbSetOrder(2)
	dbSeek(xFilial("LBX")+aCols[n,_nPosX_TPOP])
	While !Eof() .And. LBX_FILIAL == xFilial("LBX") .And. LBX_TPOP == aCols[n,_nPosX_TPOP]
		//Filtra a redução de ST no Destino para aplicar na formala a baixo
		if LBX->LBX_REDDES > 0
			_nRedST := LBX->LBX_REDDES /100
		Endif
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verificando os registros validos (data) e qual o tipo de operacao valido.³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If  dtos(dDataBase) >= dtos(LBX->LBX_DATADE) .and.;
			dtos(dDataBase) <= dtos(LBX->LBX_DATAAT) .and.;
			SB1->B1_X_CT $ LBX->LBX_PROD .and.;
			SA1->A1_EST $ LBX->LBX_UF .and.;
			M->C5_X_CTCLI $ LBX->LBX_CTCLI
						
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Busca as aliquotas de ICMS proprio e substituto³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			_nAliqST   := LBX->LBX_ICMSST
			_nAliqPP   := LBX->LBX_ICMSPP
			Exit
		Endif
		dbSkip()
	EndDo

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Buscando a margem de valor agregado e pmpf³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lNewTab
		dbSelectArea("LLB")
		dbSetOrder(1)
		dbSeek(xFilial("LLB")+SA1->A1_EST+SB1->B1_X_CT+aCols[n,_nPosX_TPOP])
		While !Eof() .And. LLB->LLB_FILIAL == xFilial("LLB") .And. LLB->LLB_PROD == SB1->B1_X_CT .And.;
			SA1->A1_EST == LLB->LLB_UF .And. LLB->LLB_TPOP$aCols[n,_nPosX_TPOP]
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ©¿
			//³Verificando os registros validos (data) e qual o tipo de operacao valido. ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ©Ù
			If  dtos(dDataBase) >= dtos(LLB->LLB_DATADE) .And.;
				dtos(dDataBase) <= dtos(LLB->LLB_DATAAT)
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Calculo pelo PMPF³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				_nPMPF := LLB->LLB_PMPF
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Calculo pelo MVA Interno ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If SA1->A1_EST == SM0->M0_ESTENT
					_nMVA := LLB->LLB_MVAI
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Calculo pelo MVA InterEstadual³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				Else
					_nMVA := LLB->LLB_MVAE
				Endif
				Exit
			EndIf
			dbSkip()
		EndDo
	Else
		dbSelectArea("LEY")
		dbSetOrder(1)
		dbSeek(xFilial("LEY")+SA1->A1_EST+SB1->B1_X_CT+aCols[n,_nPosX_TPOP])
		While !Eof() .And. LEY->LEY_FILIAL == xFilial("LEY") .And. LEY->LEY_PROD == SB1->B1_X_CT .And.;
			SA1->A1_EST == LEY->LEY_UF .And. LEY->LEY_TPOP$aCols[n,_nPosX_TPOP]
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ©¿
			//³Verificando os registros validos (data) e qual o tipo de operacao valido. ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ©Ù
			If  dtos(dDataBase) >= dtos(LEY->LEY_DATADE) .And.;
				dtos(dDataBase) <= dtos(LEY->LEY_DATAAT)
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Calculo pelo PMPF³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				_nPMPF := LEY->LEY_PMPF
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Calculo pelo MVA Interno ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If SA1->A1_EST == SM0->M0_ESTENT
					_nMVA := LEY->LEY_MVAI
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Calculo pelo MVA InterEstadual³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				Else
					_nMVA := LEY->LEY_MVAE
				Endif
				Exit
			EndIf
			dbSkip()
		EndDo
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Calculando o Redutor pelo PMPF³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If _nPMPF > 0
		_nBcRedPmPf := ((((_nPMPF*_nRedST) * (_nAliqST/100))-_nVlLiq)/(((_nAliqPP/100)*_nRedPP)-1)) * _nQtde	
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Calculando o Redutor pelo MVA ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	If _nMVA > 0
		_nBcRedMva := _nQtde*_nVlLiq/(1+((1+(_nMVA/100))*(_nAliqST/100))-(_nAliqPP/100))
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Para o Estado da Bahia calcula-se o valor do produto pelo MVA e pelo    ³
	//³PMPF, verifica-se o maior valor e utilza o mesmo  no pedido/nota fiscal!³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If _nBcRedPmPf	> _nBcRedMva
		_nBcRed := _nBcRedPmPf
	Else
		_nBcRed := _nBcRedMva
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Para os demais Estados utilizo o valor de produto de acordo com os cadastros          ³
	//³do sistema, as variavies _nBcRedPmPf e _nBcRedMva nesta situacao se anulam, ou seja,  ³
	//³SEMPRE apenas uma sera maior do que 0, por isso posso somar os valores conforme abaixo³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

ENDIF


// Não considerar o recalculo do preço final - Petrobahia
//Alterado por Pinheiro em 10/10/2014. Solicitado pela Petrobahia
If lRecPrcQ 
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Validacao de valores³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aCols[n,_nPosX_VLVEN] := _nVlLiq
	IF _nBcRed > _nVlLiq * _nQtde
		MsgBox("Houve um problema na Redução do Preço","Atenção","Informação")
		_nBcRed:=_nVlLiq * _nQtde
	ENDIF
	aCols[n,_nPosPRCVEN] := ROUND(_nBcRed,2)/_nQtde
	aCols[n,_nPosVALOR]  := ROUND(_nBcRed,2)
Else
	aCols[n,_nPosPRCVEN] := (_nVlLiq)
	aCols[n,_nPosVALOR]  := (_nVlLiq)*_nQtde
Endif

//_nBcRed:=0
RestArea(_aArea)

Return(_nQtde)
