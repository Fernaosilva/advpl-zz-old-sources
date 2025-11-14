#include "PROTHEUS.CH"
#include "FILEIO.CH"
#INCLUDE "KEXA902A.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณKEXA902A  บAutor  ณMarcelo L. Hruschka บ Data ณ  14/08/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณCaptacao de Envelopes no Microterminal                      บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณAP5 - KRMS - MICROTERMINAL VERSAO DLL                       บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Function Kexa902a()

Local _nEnvelope 
Local _lInicio   := .F.
Local _lSinal    := GetNewPar("MV_MICTSIN",.F.)

Private _cEnvelope := Space(10)
Private _cCliente  := Space(06)
Private _cLoja	    := Space(02)
Private _cNome     := Space(16)
Private _cTelefone := Space(11)
Private _cVendedor := Space(06)
Private _aItens    := {}
Private _nSinal    := 0
Private _lAcumula  := .F.
Private _cAcuCli   := Space(06)
Private _cAcuLoj   := Space(02)
Private _aSinal    := {}
      
TerCBuffer()

While .T.
	_cEnvelope := Space(10)
	_nEnvelope := Space(10)
   _cCliente  := Space(06)
   _cLoja	  := Space(02)
	_cNome     := Space(16)
	_cTelefone := Space(11)
	_cVendedor := Space(06)
	_aItens    := {}
	_lInicio   := .F.
	TerCls()
//	TerCBuffer()
	TerSay(00,00,STR0001)  //"Envelope:"
	TerGetRead(00,10,@_nEnvelope,"XXXXXXXXXX@",{||IIF( Val(_nEnvelope)<=0,.F.,.T.)})
	_nEnvelope := Val(_nEnvelope)    


	If TerEsc()
		If _lAcumula
			K902a_Orcam("S")
		Endif	
		Return
	EndIf
	While .T.
		_cEnvelope := StrZero(_nEnvelope,10)
		TerCls()
		TerSay(00,00,STR0002 + _cEnvelope)  //"Envelope: "
//		TerCBuffer()
		TerSay(00,23,STR0003)  //"Cliente:"
		_cCliente := Space(06)
		_cLoja    := Space(02)
		TerGetRead(00,32,@_cCliente,"XXXXXX@",)
		If TerEsc()
			Exit
		Endif

		TerGetRead(00,38,@_cLoja,"XX@",)
		If TerEsc()
			Exit
		Endif
				
		If Empty(_cCliente)
			_cCliente := Trim(GetMv("MV_CLIPAD"))
			_cLoja	 := "01"
		Endif
		If Len(AllTrim(_cCliente)) < 6 .And. Empty(_cLoja)
//			_cCliente := PadR(AllTrim(_cCliente),6," ") + "01"
			_cLoja := "01"
		Endif
		If Len(AllTrim(_cCliente)) == 6 .And. Empty(_cLoja)
//			_cCliente := AllTrim(_cCliente)+"01"
			_cLoja := "01"
		Endif
		TerSay(00,23,STR0004 + _cCliente + _cLoja)  //"Cliente: "
		DbSelectArea("SA1")
		DbSetOrder(1)
		If DbSeek(_xSA1+_cCliente+_cLoja)
			_cNome     := Substr(SA1->A1_NOME,1,16)
			_cTelefone := Substr(SA1->A1_TEL,1,11)
			DbSelectArea("PA1")
			DbSetOrder(1)
			If DbSeek( _xPA1 + _cEnvelope + _cCliente + _cLoja ) .And. PA1->PA1_FLGSTA # "C"
				TerSay(01,00,STR0005)  //"Envelope ja foi registrado !!!"
				TerInkey(0)
			Else
				TerSay(01,00,SA1->A1_NOME)
				TerInkey(0.1)
				If TerEsc()
					Loop
				Endif
				While .T.
					K902_Limpa(01)
					TerSay(01,00,STR0006)  //"Vendedor:"
//					TerCBuffer()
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
					If DbSeek( _xSA3 + _cVendedor )
						TerSay(01,17,"- " + Substr(SA3->A3_NOME,1,21))
						TerInkey(0.1)
						If TerEsc()
							Loop
						Endif
						While .T.
							K902_Limpa(01)
							TerSay(01,00,STR0007)  //"Nome:"
//							TerCBuffer()
							TerGetRead(01,07,@_cNome,"XXXXXXXXXXXXXXXX@",)
//							TerSay(01,06,_cNome)
//     		                TerInkey(0)							
							If TerEsc()
								Exit
							Endif
							If Empty(_cNome)
								_cNome := STR0008   //"CONSUMIDOR"
								TerSay(01,06,_cNome)
							Endif
							While .T.
								TerSay(01,23,STR0009)  //"Fone:"
//								TerCBuffer()
								TerGetRead(01,29,@_cTelefone,"XXXXXXXXXXX@",)
								TerSay(01,29,_cTelefone)
								TerInkey(0)	
								If TerEsc()
									Exit
								Endif
								If Empty(_cTelefone)
									_cTelefone := "0"
									TerSay(01,29,_cTelefone)
								Endif
								If _lSinal .And. GetMv("MV_IMFISC") $ "D|E|F" .And. SA1->A1_FATBAT # "S"
									If _lAcumula .And. _cAcuCli+_cAcuLoj # _cCliente+_cLoja	//grava orcamento
										K902a_Orcam("S")													//pq mudou o cliente
										TerCls()
										TerSay(00,00,STR0002 + _cEnvelope)  //"Envelope: "
										TerSay(00,23,STR0004 + _cCliente + _cLoja)  //"Cliente: "
									Endif								
									K902_Limpa(01)
									_nSinal := 0
									TerSay(01,00,STR0010)  //"Sinal:"
									TerCBuffer()
									TerGetRead(01,07,@_nSinal,"999999.99@",{||IIF(_nSinal<0,.F.,.T.)})
									If TerEsc()
										_nSinal := 0
										Exit
									EndIf	
									If _nSinal > 0 
										If !_lAcumula
											K902a_Sinal()									
										Else
											//Adiciona na matriz para gravar o sinal acumulado
											AADD(_aSinal,{_cEnvelope,_cCliente,_cLoja,_nSinal,_cVendedor})			
										EndIf
									EndIf	
								EndIf
								If K902a_Itens()
									_lInicio := .T.
									Exit
								Else
									TerCls()
									TerSay(00,00,STR0002 + _cEnvelope)  //"Envelope: "
									TerSay(00,23,STR0004 + _cCliente + _cLoja)  //"Cliente: "
									TerSay(01,00,STR0011 + _cNome)  //"Nome: "
								Endif
							End
							If _lInicio
								Exit
							Endif
						End
					Else
						TerSay(01,17,STR0012 )  //"- Vendedor inexistente!"
						TerInkey(0)
					Endif
					If _lInicio
						Exit
					Endif
				End
			Endif
		Else
			TerSay(01,00,STR0013)  //"Cliente nao cadastrado!"
			TerInkey(0)
		Endif
		If _lInicio
			Exit
		Endif
	End
End

If _lAcumula
	K902a_Orcam("S")
Endif

Return nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณK902a_ItenบAutor  ณ                    บ Data ณ  14/08/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณAP7 - KRMS - MICROTERMINAL VERSAO DLL                       บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function K902a_Itens()

Local _cProduto := Space(15)
Local _nQuant   := 0
Local _nQtdBkp  := 0
Local _nQtdKit  := 0
Local _nSubTot  := 0
Local _lProduto := .F.
Local _nPreco   := 000000.00
Local _cGrvOrc  := Space(01)
Local nValItImpDisc := 0
Local _nI 

_aItens := {}

While .T.
	TerCls()
	TerSay(01,24,STR0014 + Str(_nSubTot,9,2))  //"Total: "
	TerSay(00,00,STR0015)  //"Quantidade:"
	_nQuant := 0
	TerCBuffer()
	TerGetRead(00,12,@_nQuant,"999@",{||IIF(_nQuant<=0,.F.,.T.)})
	If TerEsc()
		Exit
	Endif
	_nQtdBkp := _nQuant
	While .T.
		TerCls()
		TerSay(00,00,STR0016 + Str(_nQuant,3,0))  //"Quantidade: "
		_cProduto := Space(15)
		_lProduto := .F.
		TerCBuffer()
		TerSay(00,17,STR0017)  //"Codigo:"
		TerGetRead(00,25,@_cProduto,"XXXXXXXXXXXXXXX@",{||IIF(Empty(AllTrim(_cProduto)),.F.,.T.)})
		If TerEsc()
			Exit
		Endif
		DbSelectArea("SB1")
		DbSetOrder(1)
		If DbSeek(_xSB1+_cProduto,.F.)
			_lProduto := .T.
			TerSay(01,00,SB1->B1_DESC)
		Else
			// Verifica o campo B1_CODBAR (Novo implementacao em relacao a versao Grav20.Dll)
			DbSelectArea("SB1")
			DbSetOrder(5)
			If DbSeek( _xSB1 + _cProduto )
				_lProduto := .T.
				_cProduto := SB1->B1_COD
				TerSay(00,25,_cProduto)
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
						_nQuant   := _nQuant * SLK->LK_QUANT
						TerSay(00,12,Str(_nQuant,3,0))
						TerSay(00,25,_cProduto)
						TerSay(01,00,SB1->B1_DESC)
					Else
						TerSay(01,00,STR0018)  //"Produto nao cadastrado !!!"
					Endif
				Else
					TerSay(01,00,STR0018)  //"Produto nao cadastrado !!!"
				Endif
			Endif
		Endif
		TerInkey(0)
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
							TerSay(00,17,STR0019 + _cProduto)  //"Codigo: "
							TerCBuffer()
							TerSay(01,00, + AllTrim(PB5->PB5_CODPRO) + STR0021)  //"Item: "###" com preco Zerado: "
							TerGetRead(01,30,@_nPreco,"999999.99@",{||IIF(_nPreco<=0,.F.,.T.)})
							If _nPreco > 0
								Exit
							Endif
						End
					Endif
					AADD(_aItens,{PB5->PB5_CODPRO,_nQtdKit,_nPreco})
					_nSubTot += Round(_nQtdKit*_nPreco,2)
					PB5->(DbSkip())
				End
				Exit
			Else
				_nPreco := 000000.00
				DbSelectArea("SB0")
				DbSetOrder(1)
				If DbSeek( _xSB0 + _cProduto )
					_nPreco := VerTab(2)
				Endif
				If _nPreco <= 0
					While .T.
						TerCls()
						TerSay(00,00,STR0016 + Str(_nQuant,3,0))  //"Quantidade: "
						TerSay(00,17,STR0019 + _cProduto)  //"Codigo: "
						TerCBuffer()
						TerSay(01,00,STR0022)  //"Preco nao cadastrado:"
						TerGetRead(01,22,@_nPreco,"999999.99@",{||IIF(_nPreco<=0,.F.,.T.)})
						If _nPreco > 0
							Exit
						Endif
					End
				Endif
				AADD(_aItens,{_cProduto,_nQuant,_nPreco})
				_nSubTot += Round(_nQuant*_nPreco,2)
				Exit
			Endif
		Else
			_nQuant := _nQtdBkp
			TerSay(00,12,Str(_nQuant,3,0))
		Endif
	End
End

TerCls()
TerSay(00,00,STR0023)  //"Aguarde... gravando envelope!"

//Se o envelope ja existir e estiver cancelado apago para criar um novo
DbSelectArea("PA1")
DbSetOrder(1)
If DbSeek(_xPA1+_cEnvelope+Substr(_cCliente,1,6)+_cLoja)
	If RecLock("PA1",.f.)
		dbDelete()
		PA1->(MsUnlock())
		PA1->(DbCommit())
	EndIf
	DbSelectArea("PA2")
	DbSetOrder(1)
	If DbSeek(_xPA2+_cEnvelope+Substr(_cCliente,1,6)+_cLoja)
		While !Eof() .And. PA2->PA2_FILIAL == _xPA2 .And. PA2->PA2_ENVELO == _cEnvelope .And. ;
			PA2->PA2_CLIENT == Substr(_cCliente,1,6) .And. PA2->PA2_LOJA == _cLoja
			If RecLock("PA2",.f.)
				dbDelete()
				PA2->(MsUnlock())
				PA2->(DbCommit())
			EndIf
			DbSkip()
		End
	EndIf
EndIf

//Efetuo a gravacao do novo envelope
DbSelectArea("PA1")
If RecLock("PA1",.T.)
	Replace PA1_FILIAL with _xPA1
	Replace PA1_ENVELO with _cEnvelope
	Replace PA1_RESPON with STR0024 + StrZero(TerNumTer(),2)  //"MICROTERMINAL "
	Replace PA1_DTAINC with dDataBase
	Replace PA1_DTAPRE with dDataBase
	Replace PA1_CODCLI with Substr(_cCliente,1,6)
	Replace PA1_LOJA   with _cLoja
	Replace PA1_NOMCLI with _cNome
	Replace PA1_TELCLI with _cTelefone
	Replace PA1_FLGSTA with "R"
	Replace PA1_VEND   with _cVendedor
	Replace PA1_FLGACU with .F.
	Replace PA1_HRCAP  with Substr(Time(),1,5)
	Replace PA1_SINAL  with _nSinal
	PA1->(MsUnlock())
	PA1->(DbCommit())
Endif
If Len(_aItens) > 0
	DbSelectArea("PA2")
	For _nI := 1 To Len(_aItens)
		If RecLock("PA2",.T.)
			Replace PA2_FILIAL with _xPA2
			Replace PA2_ENVELO with _cEnvelope
			Replace PA2_ITEM   with StrZero(_nI,2)
			Replace PA2_PRODUT with _aItens[_nI,1]
			Replace PA2_QUANT  with _aItens[_nI,2]
			Replace PA2_VRUNIT with _aItens[_nI,3]
			Replace PA2_CLIENT with Substr(_cCliente,1,6)
			Replace PA2_LOJA   with _cLoja
			PA2->(msUnlock())
			PA2->(dbCommit())
		Endif
	Next
Endif
GravaPA5(dDataBase,_cEnvelope,"R",STR0024 + StrZero(TerNumTer(),2),Substr(_cCliente,1,6),_cLoja,_xPA5,Time())  //"MICROTERMINAL "

If _lAcumula
	While .T.
		TerCls()
		TerSay(00,00,STR0025)  //"Grava orcamento acumulado (S/N)"
		TerCBuffer()
		TerGetRead(00,33,@_cGrvOrc,"X",{||IIF(_cGrvOrc$"S/N",.T.,.F.)})
		If _cGrvOrc == "S"
			K902a_Orcam("S")
			_lAcumula := .F.
			Exit
		ElseIf _cGrvOrc == "N"
			Exit
		Endif
	End
Else
	If _nSinal > 0
		K902a_Orcam("N")
	EndIf
EndIf

_nSinal := 0

Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณK902a_SinaบAutor  ณ                    บ Data ณ  14/08/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณAP7 - KRMS - MICROTERMINAL VERSAO DLL                       บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function K902a_Sinal()

Local cOpcao := Space(01)

While .T.
	
	_cAcuCli := Space(06)
	_cAcuLoj := Space(02)
	
	TerCls()
	TerSay(00,00,STR0026)  //"1-Grava_orcamento   2-Acumula_sinal"         
   cOpcao := TerInkey(0)	
   If cOpcao == "1"		//Grava Orcamento
      _lAcumula := .F.
		//Adiciona na matriz para gravar o sinal      
		AADD(_aSinal,{_cEnvelope,_cCliente,_cLoja,_nSinal,_cVendedor})			
		Exit
   ElseIf cOpcao == "2"		//Acumula
      _lAcumula := .T.
		AADD(_aSinal,{_cEnvelope,_cCliente,_cLoja,_nSinal,_cVendedor})			      
      _cAcuCli := _cCliente
      _cAcuLoj := _cLoja
      Exit
   Else
      TerSay(01,00,STR0027)  //"Opcao nao disponivel...."
      TerInkey(1)
		K902_Limpa(01)
   EndIf
   
   cOpcao:= Space(01)
   
	If TerEsc()
		Exit
	Endif

End

Return(.T.)                      		

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณK902a_OrcaบAutor  ณ                    บ Data ณ  14/08/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณAP7 - KRMS - MICROTERMINAL VERSAO DLL                       บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function K902a_Orcam(_cMensAcu)

Local _nX, _nS
Local _cNumOrc := ""
Local _cItem   := ""
Local _cTes    := GetMv("MV_SINATES")
Local _cProduto:= GetMv("MV_SINAPRO")
Local _nSoma   := 0
Local nI       := 0
Local nPosCpo  := 0  
Local nValItImpDisc := 0

While .T.
	
	TerCls()
	If _cMensAcu == "S"
		TerSay(00,00,STR0028)  //"Aguarde... gravando sinal acumulado do"
		TerSay(01,00,STR0029 + _cAcuCli + _cAcuLoj)  //"cliente: "
	Else
		TerSay(00,00,STR0030)  //"Aguarde... gravando sinal!"
	EndIf
	
	//incluir aqui gravacao do sinal
	If Len(_aSinal) > 0
		
		For _nS := 1 to Len(_aSinal)
			_nSoma := _nSoma + _aSinal[_nS,4]
		Next _nS

		//Posiciona no cliente
		DbSelectArea("SA1")
		DbSetOrder(1)
		DbSeek(_xSA1+_aSinal[1,2]+_aSinal[1,3])

		If cPaisLoc != "BRA"
		   //Posiciona no produto
		   DbSelectArea("SB1")
		   DbSetOrder(1)
		   DbSeek(_xSB1+_cProduto)
		
		   For _nS := 1 to Len(_aSinal)  
		      nValItImpDisc  := 0
		      K902a_ImpsVar(_cTes,;
				           1,;
				           _aSinal[_nS,4],;
				           _aSinal[_nS,4],;
				           .T.,;
				           @aImpsSL1,@aImpsSL2,@nImpVarDisc,@nImpVarIncl,@nImpTmpDisc,@nImpTmpIncl,;
				           @nValItImpDisc)		   
		   Next _nS
		EndIf
				
		// Encontra o numero do Orcamento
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
			Replace L1_CLIENTE with _aSinal[1,2]
			Replace L1_LOJA    with _aSinal[1,3]
			Replace L1_TIPOCLI with SA1->A1_TIPO
			Replace L1_NUM     with _cNumOrc
			Replace L1_VEND    with _aSinal[1,5]
			Replace L1_EMISSAO with dDataBase
			Replace L1_DTLIM   with dDataBase+1
			Replace L1_VALBRUT with _nSoma
			Replace L1_VALMERC with _nSoma
			Replace L1_VLRTOT  with _nSoma
			Replace L1_VLRLIQ  with _nSoma
			Replace L1_OPERACA with "O"
			Replace L1_PARCELA with 1
			Replace L1_CONDPG  with ""
			Replace L1_FORMPG  with ""
			Replace L1_IMPRIME with AllTrim(Str(GetMv("MV_LOJAOPI"))) + "N"
            //Atualiza os dados referentes aos impostos variaveis no arquivo SL1...
	        If cPaisLoc <> "BRA"
		       For nI := 1 To Len(aImpsSL1)
			      //Valor do Imposto
			      nPosCpo := SL1->(FieldPos(aImpsSL1[nI][2]))
			      SL1->(FieldPut(nPosCpo, aImpsSL1[nI][3]))
			                    
			      //Base do Imposto		                                          
			      nPosCpo := SL1->(FieldPos(aImpsSL1[nI][4]))
			      SL1->(FieldPut(nPosCpo, aImpsSL1[nI][5]))
		       Next nI
		       SL1->L1_VLRTOT  += nImpVarDisc
		       SL1->L1_VALBRUT += nImpVarDisc
	           SL1->L1_MOEDA   := 1
	        EndIf                       
			
			SL1->(MsUnlock())
			SL1->(DbCommit())
		EndIf
		
		// Grava itens do orcament
		DbSelectArea("SL2")
		DbSetOrder(1)
		_cItem := "01"
		For _nX := 1 To Len(_aSinal)
			If RecLock("SL2", .T.)
				Replace L2_FILIAL  with _xSL2
				Replace L2_NUM     with _cNumOrc
				Replace L2_ITEM    with _cItem
				Replace L2_PRODUTO with _cProduto
				Replace L2_DESCRI  with _aSinal[_nX,1]+Substr(POSICIONE("SB1",1,_xSB1+_cProduto,"B1_DESC"),1,15)
				Replace L2_TABELA  with "0"
				Replace L2_QUANT   with 1
				Replace L2_VRUNIT  with _aSinal[_nX,4]	
				Replace L2_PRCTAB  with _aSinal[_nX,4]	
				Replace L2_TES     with _cTes
				Replace L2_CF      with POSICIONE("SF4",1,_xSF4+_cTes,"F4_CF")
				Replace L2_EMISSAO with dDataBase
				Replace L2_UM      with POSICIONE("SB1",1,_xSB1+_cProduto,"B1_UM")
				Replace L2_LOCAL   with POSICIONE("SB1",1,_xSB1+_cProduto,"B1_LOCPAD")
				Replace L2_DESCPRO with 0
				Replace L2_VLRITEM with _aSinal[_nX,4]	
				Replace L2_VEND    with _aSinal[_nX,5]
				Replace L2_GRADE   with "N"
	            //Atualiza os dados referentes aos impostos variaveis no arquivo SL2...
		        If cPaisLoc != "BRA"			
			       For nI := 1 To Len(aImpsSL2[_nX][3])
				      //Valor do Imposto
				      nPosCpo := SL2->(FieldPos(aImpsSL2[_nX][3][nI][6]))
				      SL2->(FieldPut(nPosCpo, aImpsSL2[_nX][3][nI][4]))
			                    
				      //Base do Imposto		                                          
				      nPosCpo := SL2->(FieldPos(aImpsSL2[_nX][3][nI][7]))
				      SL2->(FieldPut(nPosCpo, aImpsSL2[_nX][3][nI][3]))
				      				
				      //Aliquota do Imposto
				      nPosCpo := SL2->(FieldPos("L2_ALQIMP"+SubStr(aImpsSL2[_nX][3][nI][7],10,1)))
			          SL2->(FieldPut(nPosCpo, aImpsSL2[_nX][3][nI][2]))
			       Next nI
		        EndIf                       		
								
				SL2->(MsUnlock())
			Endif
			_cItem := Soma1(_cItem)
			
			// Marca numero do orcamento no envelope
			DbSelectArea("PA1")
			DbSetOrder(1)
			If DbSeek(_xPA1+_aSinal[_nX,1]+_aSinal[_nX,2]+_aSinal[_nX,3])
				If RecLock("PA1",.F.)
					Replace PA1->PA1_NUM with _cNumOrc
					PA1->(MsUnlock())
					PA1->(DbCommit())
				Endif
			Endif			
			
		Next _nX
		SL2->(DbCommit())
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
		TerCBuffer()		
		If _cMensAcu == "S"		
		   TerSay(00,00,STR0031 + _cAcuCli + _cAcuLoj)  //"Gerado orcamento para o cliente:"
			TerSay(01,00,STR0032 + _cNumOrc)  //"Numero do Orcamento do Sinal: "
		Else
			TerSay(00,00,STR0032 + _cNumOrc)  //"Numero do Orcamento do Sinal: "
		EndIf	
		TerInkey(0)
		_aSinal := {}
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
			
	EndIf
	
	_lAcumula := .F.
	_cAcuCli := Space(06)
	_cAcuLoj := Space(02)
	_nSinal  := 0
	
	Exit
	
End

Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณK902a_ImpsVบAutor  ณFernando Machima    บ Data ณ  26/08/02   บฑฑ
ฑฑฬออออออออออุอออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Realiza o calculo dos impostos variaveis.                   บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ KEXA902A                                                    บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function K902a_ImpsVar(cTES,nQuant,nVlrUnit,nVlrItem,lPrimItem,aImpsSL1,;
                       aImpsSL2,nImpVarDisc,nImpVarIncl,nImpTmpDisc,nImpTmpIncl,;
                       nValItImpDisc)

Local cIndImp   := ""
Local cCampoVal := ""
Local cCampoAlq := ""
Local aImpsInfInf := {}
Local aImposto    := {}
Local nDecs   := MsDecimais(1)
Local nValImp := 0
Local nTotImp := 0
Local nI      := 0
Local nE      := 0

DEFAULT nValItImpDisc  := 0
//Verifica os dados basicos para o calculo do imposto.
//Caso algum dos dados esteja inconsistente o impostos nao eh calculado... 
If Empty(cTes) .Or. ((nQuant == 0) .Or. (nVlrUnit == 0) .Or. (nVlrItem == 0))
	Return Nil
EndIf

MaFisIni(SA1->A1_COD, SA1->A1_LOJA, "C", "S", SA1->A1_TIPO,,, .F., "SBI")
MaFisAdd(SB1->B1_COD, cTES, nQuant, nVlrUnit, 0, "", "",, 0, 0, 0, 0, nVlrItem, 0, SB1->(RecNo()))			

aImpsInf := TesImpInf(cTES)

AAdd(aImpsSL2,{SB1->B1_COD,cTES,{}})

For nI := 1 to Len(aImpsInf)                                                 
    If (nE := Ascan( aImpsSL1,{|x| x[1] == aImpsInf[nI,1]})) == 0
	   AAdd(aImpsSL1,{aImpsInf[nI][1],"L1_"+Substr(aImpsInf[nI][6],4,7),0,"L1_"+Substr(aImpsInf[nI][8],4,7),0,aImpsInf[nI][3],aImpsInf[nI][9]})		    		    
	   nE := Len(aImpsSL1)
    EndIf
	cIndImp   := Substr(aImpsInf[nI][2],10,1)               
	cCampoVal := "IT_VALIV"+cIndImp		    
	cCampoAlq := "IT_ALIQIV"+cIndImp	 
	nValImp   := Round(MaFisRet(1,cCampoVal),nDecs)		       	    		       
	K902a_GerImp(@aImposto,aImpsInf[nI],nValImp,nQuant,nVlrUnit,1,cIndImp,nDecs)			   
	AAdd(aImpsSL2[len(aImpsSL2)][3],aClone(aImposto))
	If aImposto[10,Val(Subs(aImposto[5],2,1))] == 1
	   nImpVarDisc += nValImp // Total dos Impostos Discriminados
	   nValItImpDisc += nValImp //Valor dos Impostos Discriminados do item	corrente
	Else
	   nImpVarIncl += nValImp // Total dos Impostos Incluidos
	EndIf
	aImpsSL1[ nE,3 ] += aImpsSL2[len(aImpsSL2)][3][nI][4]	//Valor do imposto no cabecalho		   			   
	aImpsSL1[ nE,5 ] += aImpsSL2[len(aImpsSL2)][3][nI][3]	//Base do imposto no cabecalho		   			   		   
Next nI

MaFisEnd()

Return Nil
		
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณK902a_GerIบAutor  ณFernando Machima    บ Data ณ  01/08/01   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Gera o array com os dados dos impostos incidentes em um    บฑฑ
ฑฑบ          ณ determinado produto                                        บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ LjTer01                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function K902a_GerImp(aImposto,aInfo,nValImp,nQuant,nVlrUnit,nX,cIndImp,nDecs)

Local cCpoVlrItem := ""
Local cCpoBaseIte := ""
Local cCpoVlrCab  := ""
Local cCpoBaseCab := ""
Local cCpoBas     := "IT_BASEIV"+cIndImp	 
Local nValBas     := Round(MaFisRet(nX,cCpoBas),nDecs)		       	    		       

cCpoVlrItem := "L2_"+Subs(aInfo[2],4,7)   //Campo de gravacao do valor do imposto no item
cCpoBaseIte := "L2_"+Subs(aInfo[7],4,7)   //Campo de gravacao da base do imposto no item
cCpoVlrCab  := "L1_"+Subs(aInfo[6],4,7)   //Campo de gravacao do valor do imposto no cabecalho
cCpoBaseCab := "L1_"+Subs(aInfo[8],4,7)   //Campo de gravacao da base do imposto no cabecalho

aImposto := {}                   //Limpa o array para que armazene somente os 
							      //dados do imposto que estแ sendo calculado

AAdd( aImposto, aInfo[1] )       //Codigo do imposto
AAdd( aImposto, aInfo[9] )       //Aliquota do imposto  
AAdd( aImposto, nValBas )        //Base do Imposto
AAdd( aImposto, nValImp  )                         //Valor do imposto
AAdd( aImposto, aInfo[4] + aInfo[3] + aInfo[5] )  //FC_INCDUPL/FC_INCNOTA/FC_CREDITA
AAdd( aImposto, cCpoVlrItem )
AAdd( aImposto, cCpoBaseIte )
AAdd( aImposto, cCpoVlrCab )
AAdd( aImposto, cCpoBaseCab )
AAdd( aImposto, {1,-1,0} )                
AAdd( aImposto, nQuant )  
AAdd( aImposto, nVlrUnit )

Return Nil
