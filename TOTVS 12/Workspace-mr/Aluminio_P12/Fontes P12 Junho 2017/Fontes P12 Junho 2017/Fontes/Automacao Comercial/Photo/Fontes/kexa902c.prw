#include "PROTHEUS.CH"
#include "FILEIO.CH"
#INCLUDE "KEXA902A.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณKEXA902C  บAutor  ณMarcelo L. Hruschka บ Data ณ  14/08/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณOrcamento de Vendas/Envelopes no MicroTerminal              บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณAP5 - KRMS - MICROTERMINAL VERSAO DLL                       บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Function KEXA902C()

Local _lInicio     := .F.
Private _cVendedor := Space(06)
Private _cCliente  := Space(06)
Private _cLoja		 := Space(02)
Private _cTipoCli  := Space(01)
Private _aItensOrc := {}

TerCBuffer()

While .T.
	_lInicio   := .F.
	_cCliente  := Space(06)
	_cLoja	  := Space(02)
	_cVendedor := Space(06)
	_aItensOrc := {}
	TerCls()
//	TerCBuffer()
	TerSay(00,00,STR0067)  //"Cliente.:"
	_cCliente := Space(06)
	_cLoja 	 := Space(02)
	TerGetRead(00,10,@_cCliente,"XXXXXX@",)
	If TerEsc()
		Exit
	Endif
	
	TerGetRead(00,16,@_cLoja,"XX@",)
	If TerEsc()
		Exit
	Endif	
	
	If Empty(_cCliente)
		_cCliente := Trim(GetMv("MV_CLIPAD"))
		_cLoja	 := "01"
	Endif
	If Len(AllTrim(_cCliente)) < 6 .And. Empty(_cLoja)
//		_cCliente := PadR(AllTrim(_cCliente),6," ") + "01"
		_cLoja := "01"
	Endif
	If Len(AllTrim(_cCliente)) == 6 .And. Empty(_cLoja)
//		_cCliente := AllTrim(_cCliente)+"01"
		_cLoja := "01"
	Endif
	TerSay(00,00,STR0068 + _cCliente+_cLoja)  //"Cliente.: "
	DbSelectArea("SA1")
	DbSetOrder(1)
	If DbSeek(_xSA1+_cCliente+_cLoja)
		TerSay(00,18,Substr(" - " + AllTrim(SA1->A1_NOME),1,21))
		_cTipoCli := SA1->A1_TIPO
		TerInkey(0.1)
		If TerEsc()
			Loop
		Endif
		While .T.
			K902_Limpa(01)
			TerSay(01,00,STR0006)  //"Vendedor:"
//			TerCBuffer()
			_cVendedor := Space(06)
			TerGetRead(01,10,@_cVendedor,"XXXXXX@",)
			If TerEsc()
				Exit
			Endif
			If Empty(_cVendedor)
				_cVendedor := Trim(GetMv("MV_VENDPAD"))
				TerSay(01,10,_cVendedor)
			Endif
			DbSelectArea("SA3")
			DbSetOrder(1)
			If DbSeek(_xSA3+_cVendedor)
				TerSay(01,17,"- " + Substr(SA3->A3_NOME,1,21))
				TerInkey(0.1)
				If TerEsc()
					Loop
				Endif
				If K902c_ItensOrc()
					_lInicio := .T.
					Exit
				Else
					TerCls()
					TerSay(00,00,STR0068 + _cCliente + _cLoja)  //"Cliente.: "
					TerSay(00,18,Substr(" - " + AllTrim(SA1->A1_NOME),1,21))
				Endif
			Else
				TerSay(01,17,STR0012)  //"- Vendedor inexistente!"
				TerInkey(0)
			Endif
			If _lInicio
				Exit
			Endif
		End
	Else
		TerSay(01,00,STR0013)  //"Cliente nao cadastrado!"
		TerInkey(0)
	Endif
End

Return(.T.)


Static Function K902c_ItensOrc()

Local _cProduto  := Space(15)
Local _cItem     := ""
Local _nQuant    := 0
Local _nQtdBkp   := 0
Local _nQtdKit   := 0
Local _nSubTot   := 0
Local _lProduto  := .F.
Local _nPreco    := 000000.00
Local _cEnvelope := Space(10)
Local _lEnvelope := .F.
Local _cStatus   := ""
Local _nVlrEnv   := 0
Local _aEnvelope := {}
Local _aPromocao := {}
Local _cNumOrc   := ""
Local _nI
Local nPosCpo
Local _cTes      := ""
Local nValItImpDisc := 0
Local _nZ
_aItensOrc := {}

If GetNewPar("MV_MICTQTD",.F.)
	While .T.
		TerCls()
		TerSay(01,24,STR0014 + Str(_nSubTot,9,2))  //"Total: "
		_nQuant := 0
		TerCBuffer()
		TerSay(00,00,STR0015)  //"Quantidade:"
		TerGetRead(00,12,@_nQuant,"999@",)
		If TerEsc()
			Exit
		Endif
		If _nQuant == 0
			_nQuant := 1
			TerSay(00,12,Str(_nQuant,3,0))
		Endif
		_nQtdBkp := _nQuant
		While .T.
			_cProduto := Space(15)
			_lProduto := .F.
			TerCBuffer()
			TerSay(00,16,STR0017)  //"Codigo:"
			TerGetRead(00,24,@_cProduto,"XXXXXXXXXXXXXXX@",{||IIF(Empty(AllTrim(_cProduto)),.F.,.T.)})
			If TerEsc()
				Exit
			Endif
			If Substr(AllTrim(_cProduto),1,1) == "."  // E' envelope
				_cEnvelope := StrZero(Val(Substr(AllTrim(_cProduto),2,10)),10)
				_lEnvelope := .F.
				TerCls()
				TerSay(00,00,STR0002 + _cEnvelope)  //"Envelope: "
				DbSelectArea("PA1")
				DbSetOrder(1)
				If DbSeek(_xPA1+_cEnvelope+_cCliente+_cLoja)
					If PA1->PA1_FLGSTA $ "NP" .And. ASCAN(_aEnvelope,_cEnvelope) == 0
						DbSelectArea("PA2")
						DbSetOrder(1)
						_nVlrEnv := 0
						If DbSeek(_xPA2+_cEnvelope+_cCliente+_cLoja)
							While !PA2->(Eof()) .And. PA2->PA2_FILIAL == _xPA2 .And. ;
								PA2->PA2_ENVELO == _cEnvelope .And. ;
								(PA2->PA2_CLIENT+PA2->PA2_LOJA) == _cCliente+_cLoja
								_nVlrEnv += (PA2->PA2_QUANT * PA2->PA2_VRUNIT)
								PA2->( DbSkip() )
							End
							If _nVlrEnv > 0
								_lEnvelope := .T.
							Endif
							TerSay(00,21,Substr(PA1->PA1_NOMCLI,1,18))
							TerSay(01,00,STR0069 + Str(_nVlrEnv,9,2))  //"Valor...:  "
						Endif
					Else
						If ASCAN(_aEnvelope,_cEnvelope) > 0
							_cStatus := STR0070  //"ENV JA INCLUIDO"
						Else
							DbSelectArea("PC6")
							If DbSeek(_xPC6+PA1->PA1_FLGSTA)
								_cStatus := PC6->PC6_DESCRI
							Else
								_cStatus := STR0071  //"Status nao cadastrado"
							Endif
						Endif
						TerSay(01,00,STR0072 + _cStatus)  //"Status do Envelope: "
					Endif
				Else
					TerSay(01,00,STR0073)  //"Envelope nao encontrado, verifique!"
				Endif
				TerInkey(0)
				If TerEsc() .Or. !_lEnvelope
					Exit
				Endif
				// Grava Itens do Envelope e Verifica promocoes
				DbSelectArea("PA2")
				DbSetOrder(1)
				If DbSeek(_xPA2+_cEnvelope+_cCliente+_cLoja)
					While !PA2->(Eof()) .And. PA2->PA2_FILIAL == _xPA2 .And. ;
						PA2->PA2_ENVELO == _cEnvelope .And. ;
						(PA2->PA2_CLIENT+PA2->PA2_LOJA) == _cCliente+_cLoja
						If PA2->PA2_QUANT > 0 .And. PA2->PA2_VRUNIT > 0
							_nQuant := PA2->PA2_QUANT
							_nPreco := PA2->PA2_VRUNIT
							_aPromocao := K902b_Promo(_nPreco,_nQuant,PA2->PA2_PRODUT)
							If Len(_aPromocao) > 0
								If _aPromocao[1,1] $ "D/V"
									_nPreco := _aPromocao[1,2]
									AADD(_aItensOrc,{PA2->PA2_PRODUT,_nQuant,_nPreco,"","",PA2->PA2_ITEM,_cEnvelope,_cCliente+_cLoja})
								ElseIf _aPromocao[1,1] == "B"
									AADD(_aItensOrc,{PA2->PA2_PRODUT,_nQuant,_nPreco,"","",PA2->PA2_ITEM,_cEnvelope,_cCliente+_cLoja})
									AADD(_aItensOrc,{_aPromocao[1,3],_aPromocao[1,4],_aPromocao[1,2],PA2->PA2_PRODUT+StrZero(Len(_aItensOrc),3)+"S","","","",""})
									_nSubTot += (_aPromocao[1,4]*_aPromocao[1,2])
								ElseIf _aPromocao[1,1] == "N"
									AADD(_aItensOrc,{PA2->PA2_PRODUT,_nQuant,_nPreco,"","",PA2->PA2_ITEM,_cEnvelope,_cCliente+_cLoja})
								Endif
							Else
								AADD(_aItensOrc,{PA2->PA2_PRODUT,_nQuant,_nPreco,"","",PA2->PA2_ITEM,_cEnvelope,_cCliente+_cLoja})
							Endif
							_nSubTot += (_nQuant * _nPreco)
						Endif
						PA2->( DbSkip() )
					End
				Endif
				AADD(_aEnvelope,_cEnvelope)
				Exit
			Else
				K902_Limpa(01)
				_lProduto := .F.
				_lCodBar  := .F.
				DbSelectArea("SB1")
				DbSetOrder(1)
				If DbSeek(_xSB1+_cProduto,.F.)
					_lProduto := .T.
					TerSay(01,00,SB1->B1_DESC)
				Else
					// Verifica o campo B1_CODBAR (Novo implementacao em relacao a versao Grav20.Dll)
					DbSelectArea("SB1")
					DbSetOrder(5)
					If DbSeek(_xSB1+_cProduto)
						_lProduto := .T.
						_lCodBar  := .T.
						_cProduto := SB1->B1_COD
					Else
						// Verifica se existe no SLK
						DbSelectArea("SLK")
						DbSetOrder(1)
						DbSeek(_xSLK+_cProduto)
						If AllTrim(_cProduto) == AllTrim(SLK->LK_CODBAR)
							_cProduto := SLK->LK_CODIGO
							DbSelectArea("SB1")
							DbSetOrder(1)
							If DbSeek(_xSB1+_cProduto,.F.)
								_lProduto := .T.
								_lCodBar := .T.
								_cProduto := SLK->LK_CODIGO
								_nQuant := _nQuant * SLK->LK_QUANT
							Else
								TerSay(01,00,STR0018)  //"Produto nao cadastrado !!!"
							Endif
						Else
							TerSay(01,00,STR0018)  //"Produto nao cadastrado !!!"
						Endif
					Endif
				Endif
				If !_lCodBar
					TerInkey(0)
					If TerEsc() .Or. !_lProduto
						_nQuant := _nQtdBkp
						TerSay(00,12,Str(_nQuant,3,0))
						Loop
					Endif
				Endif
				If _lProduto .And. !TerEsc()
					// Verifica Kits
					DbSelectArea("PB5")
					DbSetOrder(1)
					If DbSeek(_xPB5+_cProduto,.F.) .And. Upper(Trim(GetMv("MV_FATKITS"))) == "S"
						While !PB5->(EOF()) .And. PB5->PB5_CODKIT == _cProduto
							_nPreco  := 000000.00
							_nQtdKit := IIf(Upper(PB5->PB5_FIXVAR)=="V",PB5->PB5_QUANT*_nQuant,PB5->PB5_QUANT)
							DbSelectArea("SB0")
							DbSetOrder(1)
							If DbSeek(_xSB0+PB5->PB5_CODPRO,.F.)
								_nPreco := VerTab(2)
							Endif
							If _nPreco <= 0
								While .T.
									TerCls()
									TerSay(00,00,STR0016 + Str(_nQuant,3,0))  //"Quantidade: "
									TerSay(00,16,STR0019 + _cProduto)  //"Codigo: "
									TerCBuffer()
									TerSay(01,00,STR0020 + AllTrim(PB5->PB5_CODPRO) + STR0021)  //"Item: "###" com preco Zerado: "
									TerGetRead(01,30,@_nPreco,"999999.99@",{||IIF(_nPreco<=0,.F.,.T.)})
									If _nPreco > 0
										Exit
									Endif
								End
							Endif
							// Verifica se tem promocao
							_aPromocao := K902b_Promo(_nPreco,_nQtdKit,PB5->PB5_CODPRO)
							If Len(_aPromocao) > 0
								If _aPromocao[1,1] $ "D/V"
									_nPreco := _aPromocao[1,2]
									AADD(_aItensOrc,{PB5->PB5_CODPRO,_nQtdKit,_nPreco,"","S","","",""})
								ElseIf _aPromocao[1,1] == "B"
									AADD(_aItensOrc,{PB5->PB5_CODPRO,_nQtdKit,_nPreco,"","S","","",""})
									AADD(_aItensOrc,{_aPromocao[1,3],_aPromocao[1,4],_aPromocao[1,2],PB5->PB5_CODPRO+StrZero(Len(_aItensOrc),3)+"S","S","","",""})
									_nSubTot += (_aPromocao[1,4]*_aPromocao[1,2])
								ElseIf _aPromocao[1,1] == "N"
									AADD(_aItensOrc,{PB5->PB5_CODPRO,_nQtdKit,_nPreco,"","S","","",""})
								Endif
							Else
								AADD(_aItensOrc,{PB5->PB5_CODPRO,_nQtdKit,_nPreco,"","S","","",""})
							Endif
							_nSubTot += Round(_nQtdKit*_nPreco,2)
							PB5->(DbSkip())
						End
						Exit
					Else
						_nPreco := 000000.00
						DbSelectArea("SB0")
						DbSetOrder(1)
						If DbSeek(_xSB0+_cProduto)
							_nPreco := VerTab(2)
						Endif
						If _nPreco <= 0
							While .T.
								TerCls()
								TerSay(00,00,STR0016 + Str(_nQuant,3,0))  //"Quantidade: "
								TerSay(00,16,STR0019 + _cProduto)  //"Codigo: "
								TerCBuffer()
								TerSay(01,00,STR0022)  //"Preco nao cadastrado:"
								TerGetRead(01,22,@_nPreco,"999999.99@",{||IIF(_nPreco<=0,.F.,.T.)})
								If _nPreco > 0
									Exit
								Endif
							End
						Endif
						// Verifica se tem promocao
						_aPromocao := K902b_Promo(_nPreco,_nQuant,_cProduto)
						If Len(_aPromocao) > 0
							If _aPromocao[1,1] $ "D/V"
								_nPreco := _aPromocao[1,2]
								AADD(_aItensOrc,{_cProduto,_nQuant,_nPreco,"","","","",""})
							ElseIf _aPromocao[1,1] == "B"
								AADD(_aItensOrc,{_cProduto,_nQuant,_nPreco,"","","","",""})
								AADD(_aItensOrc,{_aPromocao[1,3],_aPromocao[1,4],_aPromocao[1,2],_cProduto+Strzero(Len(_aItensOrc),3)+"S","","","",""})
								_nSubTot += (_aPromocao[1,4]*_aPromocao[1,2])
							ElseIf _aPromocao[1,1] == "N"
								AADD(_aItensOrc,{_cProduto,_nQuant,_nPreco,"","","","",""})
							Endif
						Else
							AADD(_aItensOrc,{_cProduto,_nQuant,_nPreco,"","","","",""})
						Endif
						_nSubTot += Round(_nQuant*_nPreco,2)
		                If cPaisLoc != "BRA"
		                   //Posiciona no produto
		                   DbSelectArea("SB1")
		                   DbSetOrder(1)
		                   DbSeek(_xSB1+_cProduto)
				                   
		                   _cTes      := IIf(Empty(SB1->B1_TS),GetMv("MV_TESSAI"),SB1->B1_TS)
		                   nValItImpDisc := 0
		                   K902a_ImpsVar(_cTes,;
				                         _nQuant,;
				                         _nPreco,;
				                         _nQuant * _nPreco,;
				                         .T.,;
				                         @aImpsSL1,@aImpsSL2,@nImpVarDisc,@nImpVarIncl,@nImpTmpDisc,@nImpTmpIncl,;
				                         @nValItImpDisc)		   
                           _nSubTot += nValItImpDisc
		                EndIf
						
						Exit
					Endif
				Endif
			Endif
		End
	End
Else
	While .T.
		TerCls()
		TerSay(01,24,STR0014 + Str(_nSubTot,9,2))  //"Total: "
		_cProduto := Space(15)
		_lProduto := .F.
		TerCBuffer()
		TerSay(00,00,STR0017)  //"Codigo:"
		TerGetRead(00,08,@_cProduto,"XXXXXXXXXXXXXXX@",{||IIF(Empty(AllTrim(_cProduto)),.F.,.T.)})
		If TerEsc()
			Exit
		Endif
		While .T.
			If Substr(AllTrim(_cProduto),1,1) == "."  // E' envelope
				_cEnvelope := StrZero(Val(Substr(AllTrim(_cProduto),2,10)),10)
				_lEnvelope := .F.
				TerCls()
				TerSay(00,00,STR0002 + _cEnvelope)  //"Envelope: "
				DbSelectArea("PA1")
				DbSetOrder(1)
				If DbSeek(_xPA1+_cEnvelope+_cCliente+_cLoja)
					If PA1->PA1_FLGSTA == "NP" .And. ASCAN(_aEnvelope,_cEnvelope) == 0
						DbSelectArea("PA2")
						DbSetOrder(1)
						_nVlrEnv := 0
						If DbSeek(_xPA2+_cEnvelope+_cCliente+_cLoja)
							While !PA2->(Eof()) .And. PA2->PA2_FILIAL == _xPA2 .And. ;
								PA2->PA2_ENVELO == _cEnvelope .And. ;
								(PA2->PA2_CLIENT+PA2->PA2_LOJA) == _cCliente+_cLoja
								_nVlrEnv += (PA2->PA2_QUANT * PA2->PA2_VRUNIT)
								PA2->( DbSkip() )
							End
							If _nVlrEnv > 0
								_lEnvelope := .T.
							Endif
							TerSay(00,21,Substr(PA1->PA1_NOMCLI,1,18))
							TerSay(01,00,STR0069 + Str(_nVlrEnv,9,2))  //"Valor...:  "
						Endif
					Else
						If ASCAN(_aEnvelope,_cEnvelope) > 0
							_cStatus := STR0070  //"ENV JA INCLUIDO"
						Else
							DbSelectArea("PC6")
							If DbSeek(_xPC6+PA1->PA1_FLGSTA)
								_cStatus := PC6->PC6_DESCRI
							Else
								_cStatus := STR0071  //"Status nao cadastrado"
							Endif
						Endif
						TerSay(01,00,STR0072 + _cStatus)  //"Status do Envelope: "
					Endif
				Else
					TerSay(01,00,STR0073)  //"Envelope nao encontrado, verifique!"
				Endif
				TerInkey(0)
				If TerEsc() .Or. !_lEnvelope
					Exit
				Endif
				// Grava Itens do Envelope e Verifica promocoes
				DbSelectArea("PA2")
				DbSetOrder(1)
				If DbSeek(_xPA2+_cEnvelope+_cCliente+_cLoja)
					While !PA2->(Eof()) .And. PA2->PA2_FILIAL == _xPA2 .And. ;
						PA2->PA2_ENVELO == _cEnvelope .And. ;
						(PA2->PA2_CLIENT+PA2->PA2_LOJA) == _cCliente+_cLoja
						If PA2->PA2_QUANT > 0 .And. PA2->PA2_VRUNIT > 0
							_nQuant := PA2->PA2_QUANT
							_nPreco := PA2->PA2_VRUNIT
							_aPromocao := K902b_Promo(_nPreco,_nQuant,PA2->PA2_PRODUT)
							If Len(_aPromocao) > 0
								If _aPromocao[1,1] $ "D/V"
									_nPreco := _aPromocao[1,2]
									AADD(_aItensOrc,{PA2->PA2_PRODUT,_nQuant,_nPreco,"","",PA2->PA2_ITEM,_cEnvelope,_cCliente+_cLoja})
								ElseIf _aPromocao[1,1] == "B"
									AADD(_aItensOrc,{PA2->PA2_PRODUT,_nQuant,_nPreco,"","",PA2->PA2_ITEM,_cEnvelope,_cCliente+_cLoja})
									AADD(_aItensOrc,{_aPromocao[1,3],_aPromocao[1,4],_aPromocao[1,2],PA2->PA2_PRODUT+StrZero(Len(_aItensOrc),3)+"S","","","",""})
									_nSubTot += (_aPromocao[1,4]*_aPromocao[1,2])
								ElseIf _aPromocao[1,1] == "N"
									AADD(_aItensOrc,{PA2->PA2_PRODUT,_nQuant,_nPreco,"","",PA2->PA2_ITEM,_cEnvelope,_cCliente+_cLoja})
								Endif
							Else
								AADD(_aItensOrc,{PA2->PA2_PRODUT,_nQuant,_nPreco,"","",PA2->PA2_ITEM,_cEnvelope,_cCliente+_cLoja})
							Endif
							_nSubTot += (_nQuant * _nPreco)
						Endif
						PA2->( DbSkip() )
					End
				Endif
				AADD(_aEnvelope,_cEnvelope)
				Exit
			Else
				K902_Limpa(01)
				_lProduto := .F.
				_nQuant   := 0
				DbSelectArea("SB1")
				DbSetOrder(1)
				If DbSeek(_xSB1+_cProduto,.F.)
					_lProduto := .T.
					TerSay(01,00,SB1->B1_DESC)
				Else
					// Verifica o campo B1_CODBAR (Novo implementacao em relacao a versao Grav20.Dll)
					DbSelectArea("SB1")
					DbSetOrder(5)
					If DbSeek(_xSB1+_cProduto)
						_lProduto := .T.
						_cProduto := SB1->B1_COD
						TerSay(00,08,_cProduto)
						TerSay(01,00,SB1->B1_DESC)
					Else
						// Verifica se existe no SLK
						DbSelectArea("SLK")
						DbSetOrder(1)
						DbSeek(_xSLK+_cProduto)
						If AllTrim(_cProduto) == AllTrim(SLK->LK_CODBAR)
							_cProduto := SLK->LK_CODIGO
							DbSelectArea("SB1")
							DbSetOrder(1)
							If DbSeek(_xSB1+_cProduto,.F.)
								_lProduto := .T.
								_cProduto := SLK->LK_CODIGO
								TerSay(00,08,_cProduto)
								TerSay(01,00,SB1->B1_DESC)
								_nQuant := SLK->LK_QUANT
							Else
								TerSay(01,00,STR0018)  //"Produto nao cadastrado !!!"
								TerInkey(0)								
							Endif
						Else
							TerSay(01,00,STR0018)  //"Produto nao cadastrado !!!"
							TerInkey(0)							
						Endif
					Endif
				Endif
//				TerInkey(0)
				If TerEsc() .Or. !_lProduto
					Exit
				Endif
				TerSay(00,25,STR0015)  //"Quantidade:"
				TerCBuffer()
				TerGetRead(00,37,@_nQuant,"999@",{||IIF(_nQuant<=0,.F.,.T.)})
				If TerEsc()
					Exit
				Endif
				If _lProduto .And. !TerEsc()
					// Verifica Kits
					DbSelectArea("PB5")
					DbSetOrder(1)
					If DbSeek(_xPB5+_cProduto,.F.) .And. Upper(Trim(GetMv("MV_FATKITS"))) == "S"
						While !PB5->(EOF()) .And. PB5->PB5_CODKIT == _cProduto
							_nPreco  := 000000.00
							_nQtdKit := IIf(Upper(PB5->PB5_FIXVAR)=="V",PB5->PB5_QUANT*_nQuant,PB5->PB5_QUANT)
							DbSelectArea("SB0")
							DbSetOrder(1)
							If DbSeek(_xSB0+PB5->PB5_CODPRO,.F.)
								_nPreco := VerTab(2)
							Endif
							If _nPreco <= 0
								While .T.
									TerCls()
									TerSay(00,00,STR0019 + _cProduto)  //"Codigo: "
									TerSay(00,25,STR0016 + Str(_nQuant,3,0))  //"Quantidade: "
									TerCBuffer()
									TerSay(01,00,STR0020 + AllTrim(PB5->PB5_CODPRO) + STR0021)  //"Item: "###" com preco Zerado: "          
									TerGetRead(01,30,@_nPreco,"999999.99@",{||IIF(_nPreco<=0,.F.,.T.)})
									If _nPreco > 0
										Exit
									Endif
								End
							Endif
							// Verifica se tem promocao
							_aPromocao := K902b_Promo(_nPreco,_nQtdKit,PB5->PB5_CODPRO)
							If Len(_aPromocao) > 0
								If _aPromocao[1,1] $ "D/V"
									_nPreco := _aPromocao[1,2]
									AADD(_aItensOrc,{PB5->PB5_CODPRO,_nQtdKit,_nPreco,"","S","","",""})
								ElseIf _aPromocao[1,1] == "B"
									AADD(_aItensOrc,{PB5->PB5_CODPRO,_nQtdKit,_nPreco,"","S","","",""})
									AADD(_aItensOrc,{_aPromocao[1,3],_aPromocao[1,4],_aPromocao[1,2],PB5->PB5_CODPRO+StrZero(Len(_aItensOrc),3)+"S","S","","",""})
									_nSubTot += (_aPromocao[1,4]*_aPromocao[1,2])
								ElseIf _aPromocao[1,1] == "N"
									AADD(_aItensOrc,{PB5->PB5_CODPRO,_nQtdKit,_nPreco,"","S","","",""})
								Endif
							Else
								AADD(_aItensOrc,{PB5->PB5_CODPRO,_nQtdKit,_nPreco,"","S","","",""})
							Endif
							_nSubTot += Round(_nQtdKit*_nPreco,2)
							PB5->(DbSkip())
						End
						Exit
					Else
						_nPreco := 000000.00
						DbSelectArea("SB0")
						DbSetOrder(1)
						If DbSeek(_xSB0+_cProduto)
							_nPreco := VerTab(2)
						Endif
						If _nPreco <= 0
							While .T.
								TerCls()
								TerSay(00,00,STR0019 + _cProduto)  //"Codigo: "
								TerSay(00,25,STR0016 + Str(_nQuant,3,0))  //"Quantidade: "
								TerCBuffer()
								TerSay(01,00,STR0022)  //"Preco nao cadastrado:"
								TerGetRead(01,22,@_nPreco,"999999.99@",{||IIF(_nPreco<=0,.F.,.T.)})
								If _nPreco > 0
									Exit
								Endif
							End
						Endif
						// Verifica se tem promocao
						_aPromocao := K902b_Promo(_nPreco,_nQuant,_cProduto)
						If Len(_aPromocao) > 0
							If _aPromocao[1,1] $ "D/V"
								_nPreco := _aPromocao[1,2]
								AADD(_aItensOrc,{_cProduto,_nQuant,_nPreco,"","","","",""})
							ElseIf _aPromocao[1,1] == "B"
								AADD(_aItensOrc,{_cProduto,_nQuant,_nPreco,"","","","",""})
								AADD(_aItensOrc,{_aPromocao[1,3],_aPromocao[1,4],_aPromocao[1,2],_cProduto+StrZero(Len(_aItensOrc),3)+"S","","","",""})
								_nSubTot += (_aPromocao[1,4]*_aPromocao[1,2])
							ElseIf _aPromocao[1,1] == "N"
								AADD(_aItensOrc,{_cProduto,_nQuant,_nPreco,"","","","",""})
							Endif
						Else
							AADD(_aItensOrc,{_cProduto,_nQuant,_nPreco,"","","","",""})
						Endif
						_nSubTot += Round(_nQuant*_nPreco,2)
		                If cPaisLoc != "BRA"
		                   //Posiciona no produto
		                   DbSelectArea("SB1")
		                   DbSetOrder(1)
		                   DbSeek(_xSB1+_cProduto)
				                   
		                   _cTes      := IIf(Empty(SB1->B1_TS),GetMv("MV_TESSAI"),SB1->B1_TS)
		                   nValItImpDisc := 0
		                   K902a_ImpsVar(_cTes,;
				                         _nQuant,;
				                         _nPreco,;
				                         _nQuant * _nPreco,;
				                         .T.,;
				                         @aImpsSL1,@aImpsSL2,@nImpVarDisc,@nImpVarIncl,@nImpTmpDisc,@nImpTmpIncl,;
				                         @nValItImpDisc)		   
                           _nSubTot += nValItImpDisc
		                EndIf						
						
						Exit
					Endif
				Endif
			Endif
		End
	End
Endif

// Efetua a gravacao do orcamento
If Len(_aItensOrc) > 0
   // Solicitacao Fabio Fongaro em 07/05/03
   // Colocar pergunta se confirma gravacao do orcamento
   // So funciona se existir o parametro abaixo com o conteudo .T. (verdadeiro)
   If GetNewPar("MV_MICTORP",.F.)
   	TerCls()   
	   TerSay(00,00,STR0074)  //"Tecle <ENTER> para confirmar o orcamento"
	   TerSay(01,00,STR0075)  //"ou <DEL> para cancelar a gravacao"
	   TerCBuffer()
	   TerInkey(0)
	   If TerEsc()
	      Return(.T.)
 	   Endif
 	Endif   
	// Encontra o numero do Orcamento
	TerCls()
	TerSay(00,00,STR0076)  //"Aguarde... gravando o orcamento!"
	_cNumOrc := ""
	DbSelectArea("SL1")
	DbSetOrder(1)
	While .T.
		_cNumOrc := GetSx8Num("SL1","L1_NUM")
		If !DbSeek(_xSL1+_cNumOrc)
			ConfirmSX8()
			Exit
		Else
			ConfirmSX8()
		Endif
	End                        
	// Grava Cabecalho do Orcamento
	If RecLock("SL1",.T.)
		Replace L1_FILIAL  with _xSL1
		Replace L1_CLIENTE with Substr(_cCliente,1,6)
		Replace L1_LOJA    with _cLoja
		Replace L1_TIPOCLI with _cTipoCli
		Replace L1_NUM     with _cNumOrc
		Replace L1_VEND    with _cVendedor
		Replace L1_EMISSAO with dDataBase
		Replace L1_DTLIM   with dDataBase
		Replace L1_VALBRUT with _nSubTot
		Replace L1_VALMERC with _nSubTot
		Replace L1_VLRTOT  with _nSubTot
		Replace L1_VLRLIQ  with _nSubTot
		Replace L1_OPERACA with "O"
		Replace L1_PARCELA with 1
		Replace L1_CONDPG  with ""
		Replace L1_FORMPG  with ""
		Replace L1_IMPRIME with AllTrim(Str(GetMv("MV_LOJAOPI"))) + "N"
        //Atualiza os dados referentes aos impostos variaveis no arquivo SL1...
	    If cPaisLoc <> "BRA"
		   For _nI := 1 To Len(aImpsSL1)
		      //Valor do Imposto
			  nPosCpo := SL1->(FieldPos(aImpsSL1[_nI][2]))
			  SL1->(FieldPut(nPosCpo, aImpsSL1[_nI][3]))
			                    
			  //Base do Imposto		                                          
			  nPosCpo := SL1->(FieldPos(aImpsSL1[_nI][4]))
			  SL1->(FieldPut(nPosCpo, aImpsSL1[_nI][5]))
		   Next _nI		   
		   SL1->L1_VALMERC -= nImpVarDisc
		   SL1->L1_VLRLIQ  -= nImpVarDisc
	       SL1->L1_MOEDA   := 1
	    EndIf                       
		
		SL1->(MsUnlock())
		SL1->(DbCommit())
	EndIf
	// Grava itens do orcamento
	DbSelectArea("SL2")
	DbSetOrder(1)
	_cItem := "01"
	For _nI := 1 To Len(_aItensOrc)
		If RecLock("SL2", .T.)
			Replace L2_FILIAL  with _xSL2
			Replace L2_NUM     with _cNumOrc
			Replace L2_ITEM    with _cItem
			Replace L2_PRODUTO with _aItensOrc[_nI,1]
			Replace L2_DESCRI  with Substr(POSICIONE("SB1",1,_xSB1+_aItensOrc[_nI,1],"B1_DESC"),1,15)
			Replace L2_TABELA  with GetMv("MV_TABPAD")
			Replace L2_QUANT   with _aItensOrc[_nI,2]
			Replace L2_VRUNIT  with _aItensOrc[_nI,3]
			Replace L2_PRCTAB  with _aItensOrc[_nI,3]
			Replace L2_TES     with IIf(Empty(SB1->B1_TS),GetMv("MV_TESSAI"),SB1->B1_TS)
			Replace L2_CF      with POSICIONE("SF4",1,_xSF4+IIf(Empty(SB1->B1_TS),GetMv("MV_TESSAI"),SB1->B1_TS),"F4_CF")
			Replace L2_EMISSAO with dDataBase
			Replace L2_UM      with POSICIONE("SB1",1,_xSB1+_aItensOrc[_nI,1],"B1_UM")
			Replace L2_LOCAL   with POSICIONE("SB1",1,_xSB1+_aItensOrc[_nI,1],"B1_LOCPAD")
			Replace L2_DESCPRO with 0
			Replace L2_VLRITEM with Round(_aItensOrc[_nI,2]*_aItensOrc[_nI,3],2)
			Replace L2_VEND    with _cVendedor
			Replace L2_BRINDE  with _aItensOrc[_nI,4]
			Replace L2_KIT     with _aItensOrc[_nI,5]
			Replace L2_GRADE   with "N"
			Replace L2_PA2ITEM with _aItensOrc[_nI,6]
			Replace L2_ENVELO  with _aItensOrc[_nI,7]
			Replace L2_CLIENV  with Substr(_aItensOrc[_nI,8],1,6)
			Replace L2_LOJENV  with Substr(_aItensOrc[_nI,8],7,2)
	        //Atualiza os dados referentes aos impostos variaveis no arquivo SL2...
		    If cPaisLoc != "BRA"			
			   For _nZ := 1 To Len(aImpsSL2[_nI][3])
			      //Valor do Imposto
				  nPosCpo := SL2->(FieldPos(aImpsSL2[_nI][3][_nZ][6]))
				  SL2->(FieldPut(nPosCpo, aImpsSL2[_nI][3][_nZ][4]))
			                    
				  //Base do Imposto		                                          
				  nPosCpo := SL2->(FieldPos(aImpsSL2[_nI][3][_nZ][7]))
				  SL2->(FieldPut(nPosCpo, aImpsSL2[_nI][3][_nZ][3]))
				      				
				  //Aliquota do Imposto
				  nPosCpo := SL2->(FieldPos("L2_ALQIMP"+SubStr(aImpsSL2[_nI][3][_nZ][7],10,1)))
			      SL2->(FieldPut(nPosCpo, aImpsSL2[_nI][3][_nZ][2]))
			   Next _nZ
		    EndIf                       					
			SL2->(MsUnlock())
		Endif
		_cItem := Soma1(_cItem)
	Next
	SL2->(DbCommit())
	// Altera o status do envelopes do orcamento
	If Len(_aEnvelope) > 0
		For _nI := 1 to Len(_aEnvelope)
			DbSelectArea("PA1")
			DbSetOrder(1)
			If DbSeek(_xPA1+_aEnvelope[_nI]+_cCliente+_cLoja)
				If RecLock("PA1",.F.)
					Replace PA1->PA1_FLGSTA with "O"
					PA1->(MsUnlock())
					PA1->(DbCommit())
				Endif
			Endif
			GravaPA5(dDataBase,_aEnvelope[_nI],"O",STR0024+StrZero(TerNumTer(),2),Substr(_cCliente,1,6),_cLoja,_xPA5,Time())  //"MICROTERMINAL "
		Next
	Endif	
	DbCommitAll()

	//Zera os arrays referentes aos impostos variaveis...
	If cPaisLoc <> "BRA"
	   aImpsSL1 := {}
	   aImpsSL2 := {}
	   nImpVarDisc := 0
	   nImpVarIncl := 0  
	   nImpTmpDisc := 0
	   nImpTmpIncl := 0						
	EndIf
		
	// Exibe o numero do orcamento gerado...
	TerCls()
	TerSay(00,00,STR0077 + _cNumOrc)  //"Numero do Orcamento: "
	TerInkey(0)
	// Verifica se existe script de impresso ao orcamento, e executa-o
	_cScript := GetNewPar("MV_MICTORC","")
	If !Empty(_cScript)
	   If ExistBlock(_cScript)
	      _lImprime := .T.
	      If GetNewPar("MV_MICTORL",.T.)
	         TerCls()
			   TerSay(00,00,STR0033)  //"Tecle <ENTER> para confirmar a impressao" 
			   TerSay(01,00,STR0034)  //"do orcamento, ou <DEL> para cancelar."   
		   	TerCBuffer()
			   TerInkey(0)
			   If TerEsc()
				   _lImprime := .F.
			   Endif
			Endif   
         If _lImprime
	         TerCls()
	         TerSay(00,00,STR0035)  //"*  A G U A R D E   I M P R I M I N D O *"
	         ExecBlock(_cScript,.F.,.F.)
	         TerCls()
	      Endif
	   Endif
	Endif
	Return(.T.)
Endif

Return nil