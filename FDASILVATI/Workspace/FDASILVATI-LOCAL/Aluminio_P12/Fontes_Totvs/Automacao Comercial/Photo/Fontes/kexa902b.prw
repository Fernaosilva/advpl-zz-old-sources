#INCLUDE "PROTHEUS.CH"
#INCLUDE "FILEIO.CH"
#INCLUDE "KEXA902A.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัอออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณKEXA902B  บAutor  ณMarcelo L. Hruschka  บ Data ณ  14/08/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯอออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Precificacao no Microterminal.                              บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณ                                                             บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Sigaloja - KODAK                                            บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบAnalista  ณ Data/Bops/Ver ณManutencao Efetuada                      	   บฑฑ
ฑฑฬออออออออออุออออออออัออออออุอออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบSIGA1838  ณ20/09/05ณ7.10  ณ- Adicionado tratamento de Rolo.         	   บฑฑ
ฑฑศออออออออออฯออออออออฯออออออฯอออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function KEXA902B()

Local _nEnvelope 
Local _nQtdEnvCl 	:= 0
Local _nPosi     	:= 0
Local _lInicio   	:= .F.

Private _cEnvelope 	:= Space( 10 )
Private _cCliente  	:= Space( 6 )
Private _cLoja     	:= Space( 2 )
Private _cFatBatch 	:= Space( 8 )
Private _cNome     	:= Space( 16 )
Private _cTelefone 	:= Space( 11 )
Private _cVendedor 	:= Space( 6 )
Private _aItensPre 	:= {}
Private _nSubTot   	:= 0
Private _nRevInic  	:= NIL
Private _nImpInic  	:= NIL
Private _cMiniLab  	:= Space( 6 )
Private _nCopia    	:= 0
Private _nRevel    	:= 0
Private _cRolo		:= Space( 10 )

TerCBuffer()

While .T.
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณVerifica Se MiniLab Foi Aberto e/ou escolha do MiniLabณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	K902b_MiniLab()

	If TerEsc() .AND. !_lInicio
		Exit
	Endif

	_cEnvelope 	:= Space( 10 )
	_nEnvelope 	:= Space( 10 )
	_nQtdEnvCl 	:= 0
	_cCliente  	:= Space( 6 )
	_cLoja	  	:= Space( 2 )
	_cFatBatch 	:= Space( 1 )
	_cNome     	:= Space( 16 )
	_cTelefone 	:= Space( 11 )
	_cVendedor 	:= Space( 6 )
	_nSubTot   	:= 0
	_aItensPre 	:= {}
	_lInicio   	:= .F.

	TerCls()

	TerSay( 00, 00, STR0001 )  //"Envelope:"
	TerGetRead( 00, 10, @_nEnvelope, "XXXXXXXXXX@", { || IIF( Val( _nEnvelope ) <= 0, .F., .T. ) } )

	_nEnvelope := Val( _nEnvelope )
	
	If TerEsc()
		Return
	Endif

	While .T.
		_cEnvelope := StrZero( _nEnvelope, 10 )

		TerCls()
		TerSay( 00, 00, STR0002 + _cEnvelope )  	//"Envelope: "
		TerSay( 00, 23, STR0003 )  					//"Cliente:"

		If !GetMv( "MV_ENTRVIA" )
			DbSelectArea( "PA1" )
			DbSetOrder( 1 )

			If MsSeek( _xPA1 + _cEnvelope )
				_nPosi := PA1->( Recno() )

				While !PA1->( EOF() ) .AND. PA1->PA1_FILIAL == _xPA1 .AND. PA1->PA1_ENVELO == _cEnvelope
					_nQtdEnvCl++

					PA1->( DbSkip() )
				End

				If _nQtdEnvCl == 1
					DbGoTo( _nPosi )

					_cCliente 	:= PA1->PA1_CODCLI
					_cLoja	 	:= PA1->PA1_LOJA
				Endif
			Endif
		Endif

		If !Empty( AllTrim( _cCliente ) ) .AND. !Empty( AllTrim( _cLoja ) )
			DbSelectArea( "SA1" )
			DbSetOrder( 1 )

			MsSeek( _xSA1 + _cCliente + _cLoja )

			_cFatBatch := SA1->A1_FATBAT

			TerSay( 00, 32, _cCliente + _cLoja )
			TerSay( 01, 00, STR0011 + Substr( AllTrim( PA1->PA1_NOMCLI ), 1, 16 ) )  //"Nome: "

			_cStatus := STR0036  //"SEM STATUS"

			DbSelectArea( "PC6" )

			If MsSeek( _xPC6 + PA1->PA1_FLGSTA )
				_cStatus := AllTrim( PC6->PC6_DESCRI )
			Endif

			TerSay( 01, 23, _cStatus )
			TerInkey( 0 )

			If TerEsc() .OR. !( PA1->PA1_FLGSTA $ "R/P" )
				_lInicio := .T.
				Exit
			Endif

			If PA1->PA1_FLGSTA == "P"
				_cAbrir := Space( 1 )
				TerCls()
				TerSay( 00, 00, STR0037 + _cEnvelope + STR0038 )  //"Envelope "###" ja precificado."
				TerSay( 01, 00, STR0039 )  //"Deseja precifica-lo novamente (S/N)"
				TerCBuffer()
				TerGetRead( 01, 37, @_cAbrir, "X", { || IIF( _cAbrir $ "S/N", .T., .F. ) } )

				If TerEsc() .OR. _cAbrir == "N"
					Exit
				Endif
			Endif
			
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณDigitacao Roloณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			K902B_Rolo()

			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณZera contadores de copia e revelacaoณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			_nCopia := 0
			_nRevel := 0

			K902b_Precifica()
			TerCls()
			TerSay( 00, 00, STR0040 )  //"Tecle <ENTER> para incluir mais itens,"
			TerSay( 01, 00, STR0041 + Str( _nSubTot, 9, 2 ) )  //"ou <DEL> para encerrar. Total:"
			TerInkey( 0 )

			If !TerEsc()
				K902b_ItensPre()
			Endif

			_lInicio := .T.

			K902b_Grava()

			Exit
		Else
			While .T.
				_cCliente 	:= Space( 6 )
				_cLoja	 	:= Space( 2 )

				TerSay( 00, 38, "  " )
				K902_Limpa( 1 )
				TerGetRead( 00, 32, @_cCliente, "XXXXXX@", )

				If TerEsc()
					_lInicio := .T.

					Exit
				Endif
				
				TerGetRead( 00, 38, @_cLoja, "XX@", )

				If TerEsc()
					_lInicio := .T.
					Exit
				Endif
				
				If Empty( _cCliente )
					_cCliente 	:= Trim( GetMv( "MV_CLIPAD" ) )
					_cLoja	 	:= "01"
				Endif

				If Len( AllTrim( _cCliente ) ) < 6 .AND. Empty( _cLoja )
					_cLoja := "01"
				Endif

				If Len( AllTrim( _cCliente ) ) == 6 .AND. Empty( _cLoja )
					_cLoja := "01"
				Endif

				TerSay( 00, 23, STR0004 + _cCliente + _cLoja )  //"Cliente: "

				DbSelectArea( "PA1" )
				DbSetOrder( 1 )

				If !MsSeek( _xPA1 + _cEnvelope + _cCliente + _cLoja )
					DbSelectArea( "SA1" )
					DbSetOrder( 1 )

					If MsSeek( _xSA1 + _cCliente )
						_cFatBatch 	:= SA1->A1_FATBAT
						_cNome     	:= Substr( SA1->A1_NOME, 1, 16 )
						_cTelefone 	:= Substr( SA1->A1_TEL, 1, 11 )

						TerSay( 01, 00, SA1->A1_NOME )
						TerInkey( 0.1 )

						If TerEsc()
							Loop
						Endif

						While .T.
							K902_Limpa( 1 )
							TerSay( 01, 00, STR0006 )  //"Vendedor:"

							_cVendedor := Space( 6 )

							TerGetRead( 01, 10, @_cVendedor, "XXXXXX@", )

							If TerEsc()
								Exit
							Endif

							If Empty( _cVendedor )
								_cVendedor := Trim( GetMv( "MV_VENDPAD" ) )

								TerSay( 01, 10, _cVendedor )
							Endif

							DbSelectArea( "SA3" )
							DbSetOrder( 1 )

							If MsSeek( _xSA3 + _cVendedor )
								TerSay( 01, 17, "- " + Substr( SA3->A3_NOME, 1, 21 ) )
								TerInkey( 0.1 )

								If TerEsc()
									Loop
								Endif

								While .T.
									K902_Limpa( 1 )
									TerSay( 01, 00, STR0007 )  //"Nome:"
									TerGetRead( 01, 06, @_cNome, "XXXXXXXXXXXXXXXX@", )

									If TerEsc()
										Exit
									Endif

									If Empty( _cNome )
										_cNome := STR0008   //"CONSUMIDOR"

										TerSay( 01, 06, _cNome )
									Endif

									While .T.
										TerSay( 01, 23, STR0009 )  //"Fone:"
										TerGetRead( 01, 29, @_cTelefone, "XXXXXXXXXXX@", )

										If TerEsc()
											Exit
										Endif

										If Empty( _cTelefone )
											_cTelefone := "0"

											TerSay( 01, 29, _cTelefone )
										Endif

										_nSubTot := 0
										//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
										//ณZera contadores de copia e revelacaoณ
										//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
										_nCopia := 0
										_nRevel := 0

										If K902b_ItensPre()
											K902b_Grava()

											_lInicio := .T.
											Exit
										Else
											TerCls()
											TerSay( 00, 00, STR0002 + _cEnvelope )  //"Envelope: "
											TerSay( 00, 23, STR0004 + _cCliente + _cLoja )  //"Cliente: "
											TerSay( 01, 00, STR0011 + _cNome )  //"Nome: "
										Endif
									End

									If _lInicio
										Exit
									Endif
								End
							Else
								TerSay( 01, 17, STR0012 )  //"- Vendedor inexistente!"
								TerInkey( 0 )
							Endif

							If _lInicio
								Exit
							Endif
						End
					Else
						TerSay( 01, 00, STR0013 )  //"Cliente nao cadastrado!"
						TerInkey( 0 )
					Endif
				Else
					DbSelectArea( "SA1" )
					DbSetOrder( 1 )

					MsSeek( _xSA1 + _cCliente + _cLoja )

					_cFatBatch := SA1->A1_FATBAT

					TerSay( 01, 00, STR0011 + Substr( AllTrim( PA1->PA1_NOMCLI ), 1, 16 ) )  //"Nome: "

					_cStatus := STR0036  //"SEM STATUS"

					DbSelectArea( "PC6" )

					If MsSeek( _xPC6 + PA1->PA1_FLGSTA )
						_cStatus := AllTrim( PC6->PC6_DESCRI )
					Endif

					TerSay( 01, 23, _cStatus )
					TerInkey( 0 )

					If TerEsc()
						Loop
					Endif

					If !( PA1->PA1_FLGSTA $ "R/P" )
						_lInicio := .T.
						Exit
					Endif

					If PA1->PA1_FLGSTA == "P"
						_cAbrir := Space( 1 )

						TerCls()
						TerSay( 00, 00, STR0037 + _cEnvelope + STR0038 )  //"Envelope "###" ja precificado."
						TerSay( 01, 00, STR0039 )  //"Deseja precifica-lo novamente (S/N)"
						TerCBuffer()
						TerGetRead( 01, 37, @_cAbrir, "X", { || IIF( _cAbrir $ "S/N", .T., .F. ) } )

						If TerEsc() .OR. _cAbrir == "N"
							_lInicio := .T.
							Exit
						Endif
					Endif

					//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
					//ณZera contadores de copia e revelacaoณ
					//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
					_nCopia := 0
					_nRevel := 0

					K902b_Precifica()
					TerCls()
					TerSay( 00, 00, STR0040 )  //"Tecle <ENTER> para incluir mais itens,"
					TerSay( 01, 00, STR0041 + Str( _nSubTot, 9, 2) )  //"ou <DEL> para encerrar. Total:"
					TerInkey( 0 )

					If !TerEsc()
						K902b_ItensPre()
					Endif
					
					_lInicio := .T.
					
					K902b_Grava()
					Exit
				Endif

				If _lInicio
					Exit
				Endif
			End
		Endif

		If _lInicio
			Exit
		Endif
	End
End

Return NIL

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัอออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณK902b_MiniบAutor  ณ Luiz Felipe Couto   บ Data ณ  20/09/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯอออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Tela para digitacao do MiniLab.                             บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณ                                                             บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Sigaloja - KODAK                                            บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบAnalista  ณ Data/Bops/Ver ณManutencao Efetuada                      	   บฑฑ
ฑฑฬออออออออออุออออออออัออออออุอออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑศออออออออออฯออออออออฯออออออฯอออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function K902b_MiniLab()

Local _lMiniLab := .F.
Local _lMiniAbr := .F.
Local _cAbrir   := Space(01)
Local _nRevFim  := 0
Local _nImpFim  := 0
Local _lGravou  := .F.

If Type("_nRevInic") == "U" .OR. Type("_nImpInic") == "U"
	_nRevInic := 0
	_nImpInic := 0
	_cMiniLab := Space(06)
	While .T.
		TerCls()
		TerSay(00,00,STR0042)  //"Digite o codigo do Mini-Lab: "
		TerCBuffer()
		TerGetRead(00,29,@_cMiniLab,"XXXXXX@",{||IIF(!Empty(_cMiniLab),.T.,.F.)})
		If TerEsc()
			Exit
		Endif
		DbSelectArea("PB7")
		DbSetOrder(1)
		If MsSeek( _xPB7 + _cMiniLab )
			DbSelectArea("PB8")
			DbSetOrder(2)
			If MsSeek( _xPB8 + _cMiniLab + Dtos(dDataBase) )
				If PB8->PB8_REVFIM > 0 .OR. PB8->PB8_IMPFIM > 0 .OR. !Empty(PB8->PB8_REFECH)
					TerSay(01,00,STR0043)  //"MiniLab fechado nesta data. Verifique!!!"
					TerInkey(0)
					_lMiniAbr := .F.
					_lMiniLab := .F.
				Else
					_lMiniLab := .T.
					_lMiniAbr := .F.
				Endif
			Else
				_cAbrir := Space(01)
				TerSay(01,00,STR0044)  //"MiniLab fechado. Deseja abrir (S/N)?"
				TerCBuffer()
				TerGetRead(01,37,@_cAbrir,"X",{||IIF(_cAbrir$"S/N",.T.,.F.)})
				If TerEsc() .OR. _cAbrir == "N"
					Loop
					_lMiniLab := .F.
					_lMiniAbr := .F.
				Else
					_lMiniLab := .T.
					_lMiniAbr := .T.
				Endif
			Endif
		Else
			TerSay(01,00,STR0045)  //"Maquina MiniLab nao cadastrada !!!"
			TerInkey(0)
			_lMiniLab := .F.
			_lMiniAbr := .F.
		Endif
		If _lMiniLab .AND. !_lMiniAbr
			Exit
		ElseIf _lMiniLab .AND. _lMiniAbr
			// Verifica qual foram os valores do ultimo fechamento
			DbSelectArea("PB8")
			While .T.
				If Bof()
					_nRevFim := NIL
					_nImpFim := NIL
					Exit
				Else
					PB8->(DbSkip(-1))
					If _cMiniLab == PB8->PB8_NUMMAQ
						_nRevFim := PB8->PB8_REVFIM
						_nImpFim := PB8->PB8_IMPFIM
						Exit
					Endif
				Endif
			End
			// Pergunta valores de abertura
			While .T.
				TerCls()
				TerSay(00,00,STR0046 + _cMiniLab )  //"Abertura do MiniLab: "
				TerSay(01,00,STR0047 )  //"Rev.Inicial:"
				TerCBuffer()
				_nRevInic := 0
				TerGetRead(01,13,@_nRevInic,"999999@",)
				If TerEsc()
					Exit
				Endif
				TerSay(01,21,STR0048)  //"Imp.Inicial:"
				TerCBuffer()
				_nImpInic := 0
				TerGetRead(01,34,@_nImpInic,"999999@",)
				If TerEsc()
					Loop
				Endif
				If _nRevFim <> NIL .AND. _nImpFim <> NIL
					If _nRevInic <> _nRevFim .OR. _nImpInic <> _nImpFim
						TerCls()
						TerSay(00,00,STR0049)  //"Houve uma diferenca entre o fechamento,"
						TerSay(01,00,)  //"e a abertura de hoje. Confirma (S/N)? "
						_cAbrir := Space(1)
						TerCBuffer()
						TerGetRead(01,38,@_cAbrir,"X",{||IIF(_cAbrir$"S/N",.T.,.F.)})
						If TerEsc() .OR. _cAbrir == "N"
							Exit
						Endif
					Endif
				Endif
				DbSelectArea("PB8")
				If RecLock("PB8",.T.)
					Replace PB8_FILIAL with _xPB8
					Replace PB8_NUMMAQ with _cMiniLab
					Replace PB8_NOMMAQ with PB7->PB7_NOMMAQ
					Replace PB8_REVINI with _nRevInic
					Replace PB8_IMPINI with _nImpInic
					Replace PB8_DATA   with dDataBase
					Replace PB8_REABER with STR0024 + StrZero(TerNumTer(),2)  //"MICROTERMINAL "
					_lGravou := .T.
					PB8->(DbCommit())
					PB8->(MsUnlock())
					Exit
				Endif
			End
		Endif
		If _lGravou
			Exit
		Endif
	End
Endif

Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัอออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณK902b_ItenบAutor  ณ Luiz Felipe Couto   บ Data ณ  20/09/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯอออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Itens para precificacao.                                    บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณ                                                             บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Sigaloja - KODAK                                            บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบAnalista  ณ Data/Bops/Ver ณManutencao Efetuada                      	   บฑฑ
ฑฑฬออออออออออุออออออออัออออออุอออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑศออออออออออฯออออออออฯออออออฯอออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function K902b_ItensPre()

Local _cProduto := Space(15)
Local _nQuant   := 0
Local _nQtdBkp  := 0
Local _nQtdKit  := 0
Local _lProduto := .F.
Local _nPreco   := 000000.00
Local _nItem    := 0
Local _nI 

For _nI := 1 to Len(_aItensPre)
	If Val(_aItensPre[_nI,1]) > _nItem
		_nItem := Val(_aItensPre[_nI,1])
	Endif
Next


While .T.
	TerCls()
	TerSay(01,24,STR0014 + Str(_nSubTot,9,2))  //"Total: "
	TerSay(00,00,STR0015)  //"Quantidade:"
	_nQuant := 0
	TerCBuffer()
	TerGetRead(00,12,@_nQuant,"999@",{||IIF(_nQuant<=0,.F.,.T.)})
	If TerEsc()
		If Len(_aItensPre) > 0
			Return(.T.)
		Endif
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
		If MsSeek(_xSB1+_cProduto,.F.)
			_lProduto := .T.
			TerSay(01,00,SB1->B1_DESC)
		Else
			// Verifica o campo B1_CODBAR (Novo implementacao em relacao a versao Grav20.Dll)
			DbSelectArea("SB1")
			DbSetOrder(5)
			If MsSeek( _xSB1 + _cProduto )
				_lProduto := .T.
				_cProduto := SB1->B1_COD
				TerSay(00,25,_cProduto)
				TerSay(01,00,SB1->B1_DESC)
			Else
				// Verifica se existe no SLK
				DbSelectArea("SLK")
				DbSetOrder(1)
				MsSeek(_xSLK+_cProduto)
				If AllTrim(_cProduto) == AllTrim(SLK->LK_CODBAR)
					_cProduto := SLK->LK_CODIGO
					DbSelectArea("SB1")
					DbSetOrder(1)
					If MsSeek(_xSB1+_cProduto,.F.)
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
		If _lProduto .AND. !TerEsc()
			// Verifica Kits
			DbSelectArea("PB5")
			DbSetOrder(1)
			If MsSeek(_xPB5+_cProduto,.F.) .AND. Upper(Trim(GetMv("MV_FATKITS"))) == "S"
				While !PB5->(EOF()) .AND. PB5->PB5_CODKIT == _cProduto
					_nPreco  := 000000.00
					_nQtdKit := IIf(Upper(PB5->PB5_FIXVAR)=="V",PB5->PB5_QUANT*_nQuant,PB5->PB5_QUANT)
					DbSelectArea("SB0")
					DbSetOrder(1)
					If MsSeek(_xSB0+PB5->PB5_CODPRO,.F.)
						_nPreco := VerTab(2)
					Endif
					If _nPreco <= 0
						While .T.
							TerCls()
							TerSay(00,00,STR0016 + Str(_nQuant,3,0))  //"Quantidade: "
							TerSay(00,17,STR0019 + _cProduto)  //"Codigo: "
							TerCBuffer()
							TerSay(01,00,STR0020 + AllTrim(PB5->PB5_CODPRO) + STR0021)  //"Item: "###" com preco Zerado: "
							TerGetRead(01,30,@_nPreco,"999999.99@",{||IIF(_nPreco<=0,.F.,.T.)})
							If _nPreco > 0
								Exit
							Endif
						End
					Endif
					_nItem++
					If _cFatBatch == "S"
						_aPromocao := K902b_Promo(_nPreco,_nQtdKit,PB5->PB5_CODPRO)
						If Len(_aPromocao) > 0
							If _aPromocao[1,1] $ "D/V"
								_nPreco := _aPromocao[1,2]
								AADD(_aItensPre,{StrZero(_nItem,2),PB5->PB5_CODPRO,_nQtdKit,_nPreco,""})
							ElseIf _aPromocao[1,1] == "B"
								AADD(_aItensPre,{StrZero(_nItem,2),PB5->PB5_CODPRO,_nQtdKit,_nPreco,""})
								_nItem++
								AADD(_aItensPre,{StrZero(_nItem,2),_aPromocao[1,3],_aPromocao[1,4],_aPromocao[1,2],StrZero(_nItem-1,2)})
								_nSubTot += (_aPromocao[1,4]*_aPromocao[1,2])
							ElseIf _aPromocao[1,1] == "N"
								AADD(_aItensPre,{StrZero(_nItem,2),PB5->PB5_CODPRO,_nQtdKit,_nPreco,""})
							Endif
						Else
							AADD(_aItensPre,{StrZero(_nItem,2),PB5->PB5_CODPRO,_nQtdKit,_nPreco,""})
						Endif
					Else
						AADD(_aItensPre,{StrZero(_nItem,2),PB5->PB5_CODPRO,_nQtdKit,_nPreco,""})
					Endif
					_nSubTot += Round(_nQtdKit*_nPreco,2)
					_nPosProd := SB1->(Recno())
					DbSelectArea("SB1")
					DbSetOrder(1)
					MsSeek(_xSB1+PB5->PB5_CODPRO,.F.)
					If SB1->B1_PROD == "R"
						_nRevel += _nQtdKit
					ElseIf SB1->B1_PROD == "C"
						_nCopia += _nQtdKit
					Endif
					SB1->(DbGoTo(_nPosProd))
					PB5->(DbSkip())
				End
				Exit
			Else
				_nPreco := 000000.00
				DbSelectArea("SB0")
				DbSetOrder(1)
				If MsSeek( _xSB0 + _cProduto )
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
				_nItem++
				If _cFatBatch == "S"
					_aPromocao := K902b_Promo(_nPreco,_nQuant,_cProduto)
					If Len(_aPromocao) > 0
						If _aPromocao[1,1] $ "D/V"
							_nPreco := _aPromocao[1,2]
							AADD(_aItensPre,{StrZero(_nItem,2),_cProduto,_nQuant,_nPreco,""})
						ElseIf _aPromocao[1,1] == "B"
							AADD(_aItensPre,{StrZero(_nItem,2),_cProduto,_nQuant,_nPreco,""})
							_nItem++
							AADD(_aItensPre,{StrZero(_nItem,2),_aPromocao[1,3],_aPromocao[1,4],_aPromocao[1,2],StrZero(_nItem-1,2)})
							_nSubTot += (_aPromocao[1,4]*_aPromocao[1,2])
						ElseIf _aPromocao[1,1] == "N"
							AADD(_aItensPre,{StrZero(_nItem,2),_cProduto,_nQuant,_nPreco,""})
						Endif
					Else
						AADD(_aItensPre,{StrZero(_nItem,2),_cProduto,_nQuant,_nPreco,""})
					Endif
				Else
					AADD(_aItensPre,{StrZero(_nItem,2),_cProduto,_nQuant,_nPreco,""})
				Endif
				_nSubTot += Round(_nQuant*_nPreco,2)
				If SB1->B1_PROD == "R"
					_nRevel += _nQuant
				ElseIf SB1->B1_PROD == "C"
					_nCopia += _nQuant
				Endif
				Exit
			Endif
		Else
			_nQuant := _nQtdBkp
			TerSay(00,12,Str(_nQuant,3,0))
		Endif
	End
End
Return nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัอออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณK902b_GravบAutor  ณ Luiz Felipe Couto   บ Data ณ  20/09/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯอออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Gravacao da Precificacao.                                   บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณ                                                             บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Sigaloja - KODAK                                            บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบAnalista  ณ Data/Bops/Ver ณManutencao Efetuada                      	   บฑฑ
ฑฑฬออออออออออุออออออออัออออออุอออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑศออออออออออฯออออออออฯออออออฯอออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function K902b_Grava()

Local _cStaAnt 	:= " "
Local _cStaAtu 	:= ""
Local _lUsaRolo := GetNewPar( "MV_KUSAROL", .F. )
Local _nI

Private aEnvelopes := {}

If Len(_aItensPre) > 0
	TerCls()
	TerSay(00,00,STR0023)  //"Aguarde... gravando envelope!"
	DbSelectArea("PA1")
	DbSetOrder(1)
	If !MsSeek(_xPA1+_cEnvelope+_cCliente+_cLoja)
		_cStaAnt := " "
		_cStaAtu := "P"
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
			Replace PA1_FLGSTA with "P"
			Replace PA1_VEND   with _cVendedor
			Replace PA1_FLGACU with .F.
			Replace PA1_HRCAP  with Substr(Time(),1,5)
			Replace PA1_MAQUIN with _cMiniLab
			Replace PA1_OPERAD with STR0024 + StrZero(TerNumTer(),2)  //"MICROTERMINAL "
			Replace PA1_DTPREC with dDataBase
			PA1->(MsUnlock())
			PA1->(DbCommit())
		Endif
	Else
		_cStaAnt := PA1->PA1_FLGSTA
		_cStaAtu := "P"
		If RecLock("PA1",.F.)
			Replace PA1_FLGSTA with "P"
			Replace PA1_MAQUIN with _cMiniLab
			Replace PA1_OPERAD with STR0024 + StrZero(TerNumTer(),2)  //"MICROTERMINAL "
			Replace PA1_DTPREC with dDataBase
			PA1->(MsUnlock())
			PA1->(DbCommit())
		Endif
	Endif
	DbSelectArea("PA2")
	DbSetOrder(1)
	For _nI := 1 To Len(_aItensPre)
		DbSelectArea("PA2")
		DbSetOrder(1)
		If !MsSeek(_xPA2+_cEnvelope+_cCliente+_cLoja+_aItensPre[_nI,1])
			If RecLock("PA2",.T.)
				Replace PA2_FILIAL with _xPA2
				Replace PA2_ENVELO with _cEnvelope
				Replace PA2_ITEM   with _aItensPre[_nI,1]
				Replace PA2_PRODUT with _aItensPre[_nI,2]
				Replace PA2_QUANT  with _aItensPre[_nI,3]
				Replace PA2_VRUNIT with _aItensPre[_nI,4]
				Replace PA2_BRINDE with _aItensPre[_nI,5]
				Replace PA2_CLIENT with Substr(_cCliente,1,6)
				Replace PA2_LOJA   with _cLoja
				
				If _lUsaRolo
					Replace PA2_ROLO With _cRolo
				Endif

				PA2->(msUnlock())
				PA2->(dbCommit())
			Endif
		Else
			If RecLock("PA2",.F.)
				Replace PA2_PRODUT with _aItensPre[_nI,2]
				Replace PA2_QUANT  with _aItensPre[_nI,3]
				Replace PA2_VRUNIT with _aItensPre[_nI,4]

				If _lUsaRolo
					Replace PA2_ROLO With _cRolo
				Endif

				PA2->(msUnlock())
				PA2->(dbCommit())
			Endif
		Endif
		_nPosProd := SB1->(Recno())
		DbSelectArea("SB1")
		DbSetOrder(1)
		MsSeek(_xSB1+_aItensPre[_nI,2],.F.)
		
		AADD(aEnvelopes,{PA2->PA2_ENVELO,PA2->PA2_CLIENT,PA2->PA2_LOJA,PA2->PA2_PRODUT,PA2->PA2_QUANT,PA2->PA2_VRUNIT,SB1->B1_DESC})
		SB1->(DbGoTo(_nPosProd))
	Next
	GravaPA5(dDataBase,_cEnvelope,"P",STR0024 + StrZero(TerNumTer(),2),Substr(_cCliente,1,6),_cLoja,_xPA5,Time())  //"MICROTERMINAL "
	DbCommitAll()
	
	// Grava Consumo / Contadores
	KEXA450(_cStaAnt,_cEnvelope,Substr(_cCliente,1,6),_cLoja,_cStaAtu)
	
	// Grava Pedido se for Faturamento em batch
	If _cFatBatch == "S"
		TerCls()
		TerSay(00,00,STR0051)  //"Aguarde... Gravando pedido de vendas!"
		KEXA310( _cEnvelope, Substr(_cCliente,1,6), _cLoja, _cStaAtu )
	Endif
	
	// Imprime autenticacao
	If StrZero(TerNumTer(),2) $ AllTrim(GetNewPar("MV_MICTAUT","99/99"))
		If AllTrim(GetMv("MV_AUTENTI")) == "C"  // Imprime Cupom e Autentica
			K902b_Cupom()
			K902b_Autenti()
		ElseIf AllTrim(GetMv("MV_AUTENTI")) == "A" // Somente Autentica
			K902b_Autenti()
		Endif
	Endif
Endif

Return nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัอออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณK902b_PrecบAutor  ณ Luiz Felipe Couto   บ Data ณ  20/09/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯอออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Precifica os itens.                                         บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณ                                                             บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Sigaloja - KODAK                                            บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบAnalista  ณ Data/Bops/Ver ณManutencao Efetuada                      	   บฑฑ
ฑฑฬออออออออออุออออออออัออออออุอออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑศออออออออออฯออออออออฯออออออฯอออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function K902b_Precifica()

Local _nQtdReal := 0
_nSubTot := 0
_aItensPre := {}


While .T.
	DbSelectArea("PA2")
	DbSetOrder(1)
	MsSeek(_xPA2+_cEnvelope+_cCliente+_cLoja)
	While !PA2->(EOF()) .AND. _xPA2 == PA2->PA2_FILIAL .AND. PA2->PA2_ENVELO == _cEnvelope .AND. ;
		(PA2->PA2_CLIENT+PA2->PA2_LOJA) == _cCliente+_cLoja
		TerCls()
		DbSelectArea("SB1")
		DbSetOrder(1)
		If MsSeek( _xSB1 + PA2->PA2_PRODUT )
			TerSay(00,00,Substr(STR0052+AllTrim(PA2->PA2_PRODUT)+" - "+AllTrim(SB1->B1_DESC),1,40))  //"Serv.: "
			TerSay(01,00,STR0053+Str(PA2->PA2_QUANT,3))  //"Qtd.Captada: "
			TerSay(01,20,STR0054)  //"Qtd.Real: "
			TerCBuffer()
			_nQtdReal := 0
			TerGetRead(01,30,@_nQtdReal,"999@",)
			If TerEsc()
				Loop
			Endif
			If _nQtdReal == 0
				_nQtdReal := PA2->PA2_QUANT
			Endif
			AADD(_aItensPre,{PA2->PA2_ITEM,PA2->PA2_PRODUT,_nQtdReal,PA2->PA2_VRUNIT,""})
			_nSubTot += Round(_nQtdReal*PA2->PA2_VRUNIT,2)
			If SB1->B1_PROD == "R"
				_nRevel += _nQtdReal
			ElseIf SB1->B1_PROD == "C"
				_nCopia += _nQtdReal
			Endif
		Else
			TerSay(STR0055)  //"Problemas com este envelope/servico!"
			TerInkey(0)
		Endif
		DbSelectArea("PA2")
		PA2->(DbSkip())
	End
	Exit
End

Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัอออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณK902b_MiniบAutor  ณ Luiz Felipe Couto   บ Data ณ  20/09/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯอออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Tela de promocao.                                           บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณ                                                             บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Sigaloja - KODAK                                            บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบAnalista  ณ Data/Bops/Ver ณManutencao Efetuada                      	   บฑฑ
ฑฑฬออออออออออุออออออออัออออออุอออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑศออออออออออฯออออออออฯออออออฯอออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function K902b_Promo(_xPreco,_xQuant,_xCodProd)

Local _lVerCli   := .F.
Local _lVerPro   := .F.
Local _aPromocao := {}
Local _aRetPromo := {}
Local _cPromocao := Space(06)
Local _nPos      := 0
Local _nValor    := 0
Local _nTotIt    := 0
Local _lPromo    := .F.
Local _lBrinde   := .F.
Local _nQtdBri   := 0
Local _lTrunca  := GetNewPar("MV_KTRUNCA",.F.)		//Parametro que define se ira truncar o calculo do desconto. Ex: 0,525 - truncado para 0,52

DbSelectArea("PA9")
PA9->(DbGoTop())
While !PA9->(EOF())
	
	_lVerCli := .F.
	_lVerPro := .F.
	
	// Verifica por data de Validade e Origem Venda
	If (dDataBase >= PA9->PA9_DATA1 .AND. dDataBase <= PA9->PA9_DATA2) .AND. ;
		(SM0->M0_CODFIL >= PA9->PA9_FIL1 .AND. SM0->M0_CODFIL <= PA9->PA9_FIL2)
		// Caso o Cliente esteja em Branco
		If Empty(PA9->PA9_CLI1) .AND. Empty(PA9->PA9_CLI2)
			DbSelectArea("PB1")
			DbSetOrder(1)
			// Verifica o cliente pelo intervalo
			If MsSeek(xFilial("PB1")+PA9->PA9_PROMO+SA1->A1_COD+SA1->A1_LOJA)
				_lVerCli := .T.
			Else
				// Verifica o cliente por atividade
				If Empty(PA9->PA9_ATIV1) .AND. Empty(PA9->PA9_ATIV2)
					DbSelectArea("PB1")
					DbSetOrder(2)
					If MsSeek(xFilial("PB1")+PA9->PA9_PROMO+SA1->A1_ATIVIDA)
						_lVerCli := .T.
					Endif
					RetIndex("PB1")
				Else
					// Verifica o cliente por intervalo de atividade
					If (SA1->A1_ATIVIDA >= PA9->PA9_ATIV1 .AND. SA1->A1_ATIVIDA <= PA9->PA9_ATIV2)
						_lVerCli := .T.
					Endif
				Endif
			Endif
		Else
			//Verifica pelo Cliente                             ณ
			If (SA1->A1_COD+SA1->A1_LOJA >= PA9->PA9_CLI1+PA9->PA9_LOJA1  .AND. ;
				SA1->A1_COD+SA1->A1_LOJA <= PA9->PA9_CLI2+PA9->PA9_LOJA2)
				_lVerCli := .T.
			Endif
		Endif
		
		If !_lVerCli              // Promocao sobre Cliente
			DbSelectArea("PA9")
			PA9->(DbSkip())
			Loop
		Endif
		
		// Verifica se o Produto esta cadastrado na promocao
		If Empty(PA9->PA9_PROD1) .AND. Empty(PA9->PA9_PROD2)
			// Verifica se o Produto esta cadastrado no Intervalo
			DbSelectArea("PB2")
			DbSetOrder(1)
			If MsSeek(xFilial("PB2")+PA9->PA9_PROMO+_xCodProd)
				_lVerPro := .T.
			Else
				If Empty(PA9->PA9_GRUPO1) .AND. Empty(PA9->PA9_GRUPO2)
					DbSelectArea("PB2")
					DbSetOrder(2)
					If MsSeek(xFilial("PB2")+PA9->PA9_PROMO+SB1->B1_GRUPO)
						_lVerPro := .T.
					Endif
				Else
					If (SB1->B1_GRUPO >= PA9->PA9_GRUPO1  .AND. SB1->B1_GRUPO <= PA9->PA9_GRUPO2)
						_lVerPro := .T.
					Endif
				Endif
			Endif
		Else
			If (_xCodProd >= PA9->PA9_PROD1 .AND. _xCodProd <= PA9->PA9_PROD2)
				_lVerPro := .T.
			Endif
		Endif
		// Caso o registro nao seja uma promocao para o item
		// vai para o proximo registro
		If !_lVerPro           // Promocao sobre Produto
			DbSelectArea("PA9")
			PA9->(DbSkip())
			Loop
		Endif
		
		DbSelectArea("PB3")
		DbSetOrder(1)
		If MsSeek(xFilial("PB3")+PA9->PA9_PROMO+_xCodProd)
			If PB3->PB3_QTDEPR > _xQuant
				DbSelectArea("PA9")
				PA9->(DbSkip())
				Loop
			Else
				// Gravo em um array temporario todos as promocoes
				// que Contemplam o produto.
				AADD(_aPromocao,{PA9->PA9_PROMO,PA9->PA9_DESCRI,PB3->PB3_DESCON,PB3->PB3_VLUNIT,PB3->PB3_PRODBR,PB3->PB3_QTDEBR})
			Endif
		Else
			DbSelectArea("PA9")
			PA9->(dbSkip())
			Loop
		Endif
	Endif
	DbSelectArea("PA9")
	PA9->(DbSkip())
End

// Parametro MV_PROMTOD ou seja abre a tela em qualquer
// Instancia Independente do Numero de Promocoes

// Na tela do microterminal, nao sera exibido uma listagem, mas sim sera solicitado para que o mesmo escolha
// a promocao a partir do codigo da mesma.

_nPos := 0
If Len(_aPromocao) > 1 .OR. (GetMv("MV_PROMTOD") .AND. Len(_aPromocao) # 0)
	While .T.
		TerCls()
		TerSay(00,00,STR0056 + _xCodProd + STR0057 +  Str(_xQuant,3))  //"Produto: "###" Qtde.: "
		TerSay(01,00,STR0058)  //"Digite o codigo da promocao: "
		TerCBuffer()
		_cPromocao := Space(06)
		TerGetRead(01,30,@_cPromocao,"XXXXXX@",{||IIF(Empty(_cPromocao),.F.,.T.)})
		If TerEsc()
			_nPos := 0
			Exit
		Endif
		_nPos := ASCAN(_aPromocao,{|aAux| Upper(Alltrim(aAux[1])) == _cPromocao})
		If _nPos > 0
			Exit
		Endif
	End
Else
	_nPos := 1
Endif

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณO array ja esta posicionado no 1 caso nao tenha   ณ
//ณoutros itens ou no item escolhido.                ณ
//ณAgora o sistema ira calcular com base neste item  ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
_aRetPromo:={}
If _nPos == 0
	AADD(_aRetPromo,{"N",0,"",0})
Else
	_lPromo  := .F.
	_lBrinde := .F.
	If Len(_aPromocao) > 0
		DbSelectArea("PB3")
		DbSetOrder(1)
		MsSeek(xFilial("PB3")+_aPromocao[_nPos,1]+_xCodProd)
		Do case
			// Calcula o Valor da Promocao utilizando o Desconto
			Case !Empty(PB3->PB3_DESCON)
				_lPromo    := .T.
				If _lTrunca
					_nValor    := NoRound(_xPreco-(_xPreco * (PB3->PB3_DESCON/100)),2)
					_nTotIt    := NoRound(_nValor,2) * _xQuant
				Else
					_nValor    := Round(_xPreco-(_xPreco * (PB3->PB3_DESCON/100)),2)
					_nTotIt    := Round(_nValor,2) * _xQuant
				Endif
				If _nTotit <= 0
					_nTotIt := .01
				Endif
				AADD(_aRetPromo,{"D",_nValor,"",PB3->PB3_DESCON})
				// Calcula o Valor unitario
			Case !EMPTY(PB3->PB3_VLUNIT)
				_lPromo    := .T.
				_nValor    := Round(PB3->PB3_VLUNIT,2)
				_nTotIt    := Round(PB3->PB3_VLUNIT,2) * _xQuant
				If _nTotit <= 0
					_nTotIt := .01
				Endif
				AADD(_aRetPromo,{"V",_nValor,"",0})
				// Calcula o Valor para Brinde
			Otherwise
				_lPromo    := .T.
				_lBrinde   := .T.
				_nQtdBri   := Int(_xQuant/PB3->PB3_QTDEPR)
				If _nQtdBri > 0
					_nQtdBri := _nQtdBri * PB3->PB3_QTDEBR
					AADD(_aRetPromo,{"B",0.01,PB3->PB3_PRODBR,_nQtdBri})
				Endif
		EndCase
	Endif
	If Len(_aRetPromo) == 0
		AADD(_aRetPromo,{"N",0,"",0})
	Endif
Endif

Return(_aRetPromo)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัอออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณK902b_AuteบAutor  ณ Luiz Felipe Couto   บ Data ณ  20/09/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯอออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Realiza a autenticacao do envelope.                         บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณ                                                             บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Sigaloja - KODAK                                            บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบAnalista  ณ Data/Bops/Ver ณManutencao Efetuada                      	   บฑฑ
ฑฑฬออออออออออุออออออออัออออออุอออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑศออออออออออฯออออออออฯออออออฯอออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function K902b_Autenti()

Local _cString := ""
Local _cConfIm := ""
Local _lFlagIm := .T.
Local _cImpInicial	:= Alltrim(GetNewPar("MV_MICTINI",""))	//Comando inicial para habilitar autenticacao
Local _cImpFinal 	:= Alltrim(GetNewPar("MV_MICTFIM",""))	//Comando final para desabilitar autenticacao
Local cConteudo   := ""
Local cConteudo2  := ""

If StrZero(TerNumTer(),2) $ AllTrim(GetNewPar("MV_MICTAUT","99/99"))

	KDStrAutent(PA1->PA1_NOMCLI,_cEnvelope,_nRevel,_nCopia,_nSubTot,@cConteudo,@cConteudo2)	

	If GetNewPar("MV_AUTUNIC",.F.)
		// Envia comando de impressao
		If GetNewPar("MV_MICTPIM","PARALELA") $ "PARALELA"
			TerPBegin(,"P",10)
		Else
			TerPBegin(,"S",10)
		Endif
		//Monta comando de autenticacao para as impressoras que necessitam de comandos especiais
		cConteudo := IIF(EMPTY(_cImpInicial),"",&(_cImpInicial))+cConteudo+IIF(EMPTY(_cImpFinal),"",&(_cImpFinal))
		// Imprime linha de autenticacao
		TerPrint(cConteudo)

		If !Empty(cConteudo2)

			TerCls()
			TerSay(00,00,STR0094)  //"Tecle [ENTER] para impressao dos dados"
			TerSay(01,00,STR0095)  //"complemetares da autenticacao. "
			TerCBuffer()
			TerInkey(0)

			// Imprime linha de autenticacao
			TerPrint(cConteudo2)

             Endif

		// Finaliza impressao
		TerPEnd()

	Else
		// Solicita confirmacao do usuario...
		TerCls()
		TerSay(00,00,STR0059 + _cEnvelope + " ?")  //"Conf. Autenticao Envelope: "
		TerSay(01,00,STR0060)  //"    [ENTER] Confirma   [DEL] Cancela    "
		TerCBuffer()
		TerInkey(0)
		If TerEsc()
			Return nil
		Endif
		While .T.
			If !_lFlagIm
				// Verifica se deseja imprimir novamente
				TerCls()
				TerSay(00,00,STR0061)  //"Deseja autenticar novamente o envelope ?"
				TerSay(01,00,STR0060)  //"    [ENTER] Confirma   [DEL] Cancela    "
				TerCBuffer()
				TerInkey(0)
				If TerEsc()
					Return nil
				Endif
			Endif
			// Envia comando de impressao
			If GetNewPar("MV_MICTPIM","PARALELA") $ "PARALELA"
				TerPBegin(,"P",10)
			Else
				TerPBegin(,"S",10)
			Endif
			//Monta comando de autenticacao para as impressoras que necessitam de comandos especiais
			cConteudo := IIF(EMPTY(_cImpInicial),"",&(_cImpInicial))+cConteudo+IIF(EMPTY(_cImpFinal),"",&(_cImpFinal))
						
			// Imprime linha de autenticacao
			TerPrint(cConteudo)

			If !Empty(cConteudo2)

				TerCls()
				TerSay(00,00,STR0094)  //"Tecle [ENTER] para impressao dos dados"
				TerSay(01,00,STR0095)  //"complemetares da autenticacao. "
				TerCBuffer()
				TerInkey(0)
	
				// Imprime linha de autenticacao
				TerPrint(cConteudo2)

             Endif
             
			// Finaliza impressao
			TerPEnd()
			_lFlagIm := .F.
		End
	Endif
Endif

Return nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัอออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณK902b_CupoบAutor  ณ Kelly Christine     บ Data ณ  12/08/03   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯอออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Emite o Cupom na Precificacao do Envelope, para o parametro บฑฑ
ฑฑบ          ณ MV_AUTENTI = C, emite cupom e autentica envelope.           บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณ                                                             บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Sigaloja - KODAK                                            บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบAnalista  ณ Data/Bops/Ver ณManutencao Efetuada                      	   บฑฑ
ฑฑฬออออออออออุออออออออัออออออุอออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑศออออออออออฯออออออออฯออออออฯอออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function K902b_Cupom()

Local _nColunas	:= GetNewPar("MV_MICTORQ",40)
Local _cImpInicial:= Alltrim(GetNewPar("MV_MICTINI",""))	//Comando inicial para habilitar autenticacao
Local _cImpFinal 	:= Alltrim(GetNewPar("MV_MICTFIM",""))	//Comando final para desabilitar autenticacao
Local aMatriz		:={}
Local xCont 		:= 0
Local nVlrEnvelo	:= 0
Local _cString 	:= ""
Local _nKAvCup:= GetNewPar("MV_KAVCUP",10)	//numero de linhas que ira avancar o cupom

// Solicita confirmacao do usuario...
TerCls()
TerSay(00,00,STR0062 + _cEnvelope + " ?")  //"Conf.Impressao Controle Env.:"
TerSay(01,00,STR0060)  //"    [ENTER] Confirma   [ESC] Cancela    "
//TerCBuffer()
TerInkey(0)
If TerEsc()
	Return nil
Endif

// Envia comando de impressao
If GetNewPar("MV_MICTPIM","PARALELA") $ "PARALELA"
	TerPBegin(,"P",10)
Else
	TerPBegin(,"S",10)
Endif

// Monta as Linhas de Impressao
AADD(aMatriz,"")
AADD(aMatriz,PADC(STR0063+_cEnvelope,_nColunas))  //"ENTRADA DE ENVELOPE: "
AADD(aMatriz,PADC(DTOC(DATE())+" "+TIME()+" "+STR(Len(aEnvelopes),2)+STR0064+Substr(_cCliente,1,6),_nColunas))  //" CLIENTE: "
AADD(aMatriz,STR0065)  //"CODIGO            QTDE    VR.UNIT.     VR.TOTAL"

For xCont := 1 to Len(aEnvelopes)
	AADD(aMatriz,	aEnvelopes[xCont,4]+"   "+; 		// Codigo do Servico
	STRZERO(aEnvelopes[xCont,5],4)+" "+; // Quantidade do Servico
	Transform(aEnvelopes[xCont,6],"@E 999,999.99")+"    "+; // Valor Unitario
	Transform(aEnvelopes[xCont,5] * aEnvelopes[xCont,6],"@E 999,999.99")) // Valor Total
	AADD(aMatriz, aEnvelopes[xCont,7]) // Descricao do Produto
	nVlrEnvelo := nVlrEnvelo + (aEnvelopes[xCont,5] * aEnvelopes[xCont,6])
Next

AADD(aMatriz,(STR0066+Transform(nVlrEnvelo,"@E 9,999.99")+" "))  //"          TOTAL==>            "
AADD(aMatriz,(_cEnvelope+" "+DTOC(DATE())+" "+TIME()+" "+STR(Len(aEnvelopes),2)+"        "+Transform(nVlrEnvelo,"@E 9,999.99")+" "))

// Adiciona 10 Linhas em branco para avanco do cupom
For xCont:= 1 TO _nKAvCup	//numero de linha que ira avancar o cupom MV_KAVCUP
	AADD(aMatriz,"")
Next

For xCont:= 1 To Len(aMatriz)
	_cString := aMatriz[xCont]
	TerPrint(IIF(EMPTY(_cImpInicial)," ",&(_cImpInicial))+_cString+IIF(EMPTY(_cImpFinal)," ",&(_cImpFinal)))
Next

// Finaliza impressao
TerPEnd()

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัอออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณKEXA902B_RบAutor  ณLuiz Felipe Couto    บ Data ณ  20/09/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯอออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Digitacao e Verificacao de Rolo.                            บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณ                                                             บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณPortal Protheus                                              บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบAnalista  ณ Data/Bops/Ver ณManutencao Efetuada                      	   บฑฑ
ฑฑฬออออออออออุออออออออัออออออุอออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑศออออออออออฯออออออออฯออออออฯอออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function K902B_Rolo()

Local _lUsaRolo := GetNewPar( "MV_KUSAROL", .F. )

If _lUsaRolo
	_cRolo := Space( 10 )
	
	While .T.
		TerCls()
		TerSay( 00, 00, STR0096 ) //"Numero do Rolo: "
		TerCBuffer()
		TerGetRead( 00, Len( STR0096 ), @_cRolo, "XXXXXXXXXX@", ) //"Numero do Rolo: "
		
		If TerEsc()
			TerSay( 01, 00, STR0097 ) //"Obrigatorio preencher um rolo."
			TerInkey( 0 )

			Loop
		Endif
		
		If !Empty( _cRolo )
			DbSelectArea( "PD7" )
			DbSetOrder( 1 )
	
			If PD7->( MsSeek( xFilial( "PD7" ) + _cRolo ) )
				If Empty( PD7->PD7_DTFECH )
					Exit
				Else
					TerCls()
					TerSay( 00, 00, STR0098 + Alltrim( _cRolo ) + STR0099 ) //"O rolo numero "###" ja esta fechado"
					TerSay( 01, 00, STR0100 ) //"Verifique!"
					TerInkey( 0 )
					
					Loop
				Endif
			Else
				TerCls()
				TerSay( 00, 00, STR0101 ) //"Este rolo nao existe."
				TerSay( 01, 00, STR0102 ) //"Informe um rolo valido!"
				TerInkey( 0 )
				
				Loop
			Endif
		Else
			TerSay( 01, 00, STR0103 ) //"Favor digitar um rolo"
			TerInkey( 0 )
			
			Loop
		Endif
	End
Endif

Return 