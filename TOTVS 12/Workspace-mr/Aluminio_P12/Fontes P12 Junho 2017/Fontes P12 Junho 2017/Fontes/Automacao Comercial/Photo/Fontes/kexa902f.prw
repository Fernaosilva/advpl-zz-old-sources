#include "PROTHEUS.CH"
#include "FILEIO.CH"
#INCLUDE "KEXA902A.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณKEXA902F  บAutor  ณRonaldo Ricardo     บ Data ณ  10/03/03   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณEstorno da captacao ou da precificacao				      บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณAP5 - KRMS - MICROTERMINAL VERSAO DLL                       บฑฑ
ฑฑฬออออออออออออออัออออออออัออออออัออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบ PROGRAMADOR  ณ DATA   ณ BOPS ณ  MOTIVO DA ALTERACAO                   บฑฑ
ฑฑฬออออออออออออออุออออออออุออออออุออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบMachima       ณ15/09/05ณ083448ณExcluir o orcamento do sinal no estorno บฑฑ
ฑฑบ              ณ        ณ      ณda captacao do envelope quando MV_IMFISCบฑฑ
ฑฑบ              ณ        ณ      ณigual a D,E ou F                        บฑฑ
ฑฑศออออออออออออออฯออออออออฯออออออฯออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Function Kexa902F(cTipo)

Local _nEnvelope 
Local _lInicio   := .F.
Local cEnvAnt    :=  Space(10)
Local	cCliAnt  :=  Space(06)
Local cLojAnt    :=  Space(02)
Local _cDStatus  := ""
Local cMV_IMFISC := SuperGetMv("MV_IMFISC")     //Conteudo do parametro MV_IMFISC - controle do sinal
Local cNumOrc    := Space(TamSX3("L1_NUM")[1]) //Numero do orcamento do sinal

Private _cEnvelope := Space(10)
Private _cCliente  := Space(06)
Private _cLoja	    := Space(02)
Private _cNome     := Space(16)
Private _cTelefone := Space(11)
Private _cVendedor := Space(06)
Private _aItens  := {}
Private _cEstorno := Space(1)
Private _cStatus := Space(1)
Private UltimoStatus := ""
Private _nRevInic  := Nil
Private _nImpInic  := Nil
Private _cMiniLab  := Space(06)
Private  _cCodMot   := Space(06)
Private  _mObs      := Space(30)
Private _cStaAtu    := Space(1)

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
	
	TerSay(00,00,STR0001)  //"Envelope:"
	TerGetRead(00,10,@_nEnvelope,"XXXXXXXXXX@",{||IIF( Val(_nEnvelope)<=0,.F.,.T.)})
	_nEnvelope := Val(_nEnvelope)

	If TerEsc()
		Return
	EndIf
	
	While .T.
	
		_cEnvelope := StrZero(_nEnvelope,10)
		
		TerCls()
		TerSay(00,00,STR0002 + _cEnvelope)  //"Envelope: "
		
		TerSay(00,23,STR0003)  //"Cliente:"
		_cCliente := Space(06)
		_cLoja := Space(02)
		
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
			_cLoja    := "01"
		Endif
		If Len(AllTrim(_cCliente)) < 6 .And. Empty(_cLoja)
			_cLoja := "01"
		Endif
		If Len(AllTrim(_cCliente)) == 6	.And. Empty(_cLoja)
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
			If DbSeek( _xPA1 + _cEnvelope + _cCliente + _cLoja )
			
				_cStatus := PA1->PA1_FLGSTA
				
				If (cTipo == "P" .And. _cStatus == "P") .Or. (cTipo == "R" .And. _cStatus == "R")
					
					TerSay(01,00,SA1->A1_NOME)
					DbSelectArea("PC6")
					If DbSeek(_xPC6+_cStatus)
						_cDStatus := AllTrim(PC6->PC6_DESCRI)
					Endif
					TerSay(01,23,_cDStatus)
					TerInkey(0)
					If TerEsc()
						Loop
					Endif
					
					K902_Limpa(01)
					
					TerSay(01,00,STR0086)  //"Confirma estorno (S/N)?"
					
					_cEstorno := Space(1)
					TerCBuffer()
					TerGetRead(01,38,@_cEstorno,"X",{||IIF(_cEstorno$"S/N",.T.,.F.)})
					If TerEsc() .Or. _cEstorno == "N"
						Exit
					Endif
					
					// Verifica Se MiniLab Foi Aberto e/ou escolha do MiniLab
					If cTipo == "P"
						_cMiniLab  := Space(06)
						_nRevInic  := Nil
						_nImpInic  := Nil						
						K902b_MiniLab()
						If TerEsc()
							Exit
						EndIf
					EndIf
					
					While .T.
						
						TerCls()
						
						//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
						//ณProcura o ultimo Status no Historico do Envelope                ณ
						//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
						If cTipo == "P"
							
							dbSelectArea("PA5")
							dbSetOrder(1)
							dbSeek(_xPA5+_cEnvelope+_cCliente+_cLoja)
							
							UltimoStatus:=""
							While !Eof() .and. (PA5->PA5_FILIAL+PA5->PA5_ENVELO+PA5->PA5_CLIENT+PA5->PA5_LOJA) == (PA1->PA1_FILIAL+PA1->PA1_ENVELO+PA1->PA1_CODCLI+PA1->PA1_LOJA)
								If PA5->PA5_STATUS == "R"  .OR. PA5->PA5_STATUS == "I"
									UltimoStatus:=PA5->PA5_STATUS  // Indica que passo pela Captacao logo nao posso
								Endif                              // Cancelar direto.
								dbSkip()
							EndDo
							
						EndIf
						
						//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
						//ณCaso o este envelope tenha sido CAPTADO E                       ณ
						//ณPRECIFICADO PELA PRECIFICACAO ja cancelo o envelope totalmente  ณ
						//ณdesta forma o usuario nao necessita passar pela Captacao para   ณ
						//ณEstornar.                                                       ณ
						//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
						
						// Conclusao a Janela de Mensagem so Abre no final do cancelamento.
						If UltimoStatus==""

							_cStaAtu := "C"
														
							//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
							//ณEsta funcao permite que o usuario digite o .ณ
							//ณmotivo do cancelamento                      ณ
							//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
							k902_MotCan()
							
							dbSelectArea("PA1")
							dbSetOrder(1)
							dbSeek(_xPA1+_cEnvelope+_cCliente+_cLoja)
							If RecLock("PA1",.F.)
								Replace PA1_FLGSTA With "C"	
								Replace PA1_CODMOT With _cCodMot
								MSMM(,45,,_mObs,1,4,.t.,"PA1","PA1_OBS")
								PA1->(MsUnlock())
								PA1->(DbCommit())

								//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
								//ณExclui o orcamento no estorno do envelope seณ
								//ณMV_IMFISC = D, E ou F					   ณ
								//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู								
								If PA1->PA1_SINAL > 0 .AND. cMV_IMFISC $ "D|E|F" .AND. SA1->A1_FATBAT <> "S" .AND. ;
								   !Empty(PA1->PA1_NUM)
								   
								   cNumOrc  := PA1->PA1_NUM      
								   DbSelectArea("SL1")
								   DbSetOrder(1)
								   If MsSeek(_xSL1+cNumOrc)
								      DbSelectArea("SL2")
								      DbSetOrder(1)								   
								      MsSeek(_xSL2+cNumOrc)
								      While !Eof() .AND. _xSL2+cNumOrc == SL2->L2_FILIAL+SL2->L2_NUM
									      RecLock("SL2",.F.)   
									      DbDelete()
									      MsUnlock()								         									      
									      
									      DbSkip()
								      End
								      RecLock("SL1",.F.)   
								      DbDelete()
								      MsUnlock()
								   Endif
								Endif
							EndIf
							
							
							// Nao cancela o Financeiro devido se o usuario
							// Captou o envelope pela precificacao nao foi gerado
							// financeiro devido a captacao somente estar disponivel
							// pela Captacao.
							
						Else

							_cStaAtu := "C"							
						
							dbSelectArea("PA1")
							dbSetOrder(1)
							dbSeek(_xPA1+_cEnvelope+_cCliente+_cLoja)
							If RecLock("PA1",.f.)
								Replace PA1_FLGSTA  with  "R"
								PA1->(MsUnlock())
								PA1->(DbCommit())
							EndIf
							
							// Elimina Brindes caso confirmado e Reprecificacao
							// Pois pode ser reprecificado.
							Elim_Brind()
							
						EndIf
						
						GravaPA5(dDataBase,_cEnvelope,iif(UltimoStatus=="","C","R"),STR0024 + StrZero(TerNumTer(),2),Substr(_cCliente,1,6),_cLoja,_xPA5,Time())  //"MICROTERMINAL "
						
						DbCommitAll()

						//Zera campos de quantidade e valor, colocando seu conteudo no campo PA2_QTDANT
						//para estornar o consumo e os contadores do Minilab						
						If cTipo == "P"

							//Rotina para verificar se o cliente e faturamento em batch e
							//cancelar o pedido de venda						
							Canc_pedido()
						
							dbSelectArea("PA2")
							dbSetOrder(1)
							If dbSeek(_xPA2+_cEnvelope+_cCliente+_cLoja)
								cEnvAnt  :=  PA2->PA2_ENVELO
								cCliAnt  :=  PA2->PA2_CLIENT
								cLojAnt  :=  PA2->PA2_LOJA
								While cEnvAnt  ==  _cEnvelope  .and. cCliAnt == _cCliente .and. cLojAnt == _cLoja  ;
									.AND. PA2->PA2_FILIAL == _xPA2
									If Reclock("PA2",.F.)
										PA2->PA2_QTDANT  := PA2->PA2_QUANT
										PA2->PA2_QUANT   := 0
										PA2->PA2_VRUNIT  := 0
										PA2->(MsUnlock())
										PA2->(DbCommit())
									EndIf
									dbSkip()
									cEnvAnt  :=  PA2->PA2_ENVELO
									cCliAnt  :=  PA2->PA2_CLIENT
									cLojAnt  :=  PA2->PA2_LOJA
								EndDo
							EndIF
							
							// Grava Consumo / Contadores
							KEXA450(_cStatus,_cEnvelope,Substr(_cCliente,1,6),_cLoja,_cStaAtu)

							//Se for cancelamento da precificacao apago todos os itens para que
							//o envelope possa ser reprecificado							
							If cTipo == "P"
								DbSelectArea("PA2")
								DbsetOrder(1)
								If DbSeek(_xPA2+_cEnvelope+_cCliente+_cLoja)
									While !Eof() .And. PA2->PA2_FILIAL == _xPA2 .And. PA2->PA2_ENVELO == _cEnvelope .And. ;
											PA2->PA2_CLIENT == _cCliente .And. PA2->PA2_LOJA == _cLoja
											
										If RecLock("PA2",.f.)
											dbDelete()
											PA2->(MsUnlock())
											PA2->(DbCommit())
										EndIf											
										
										DbSkip()
									End
								EndIf
							EndIf
							
						EndIf
						
						TerSay(00,00,STR0002+_cEnvelope+STR0087+_cCliente+"/"+_cLoja)  //"Envelope: "###" Cliente: "
						TerSay(01,00,STR0088)  //"Estorno Efetuado !!!"
						
						TerInkey(0)
						
						_lInicio := .T.
						
						If _lInicio
							Exit
						Endif
						
					End
				Else
					TerSay(01,00,STR0089)  //"Envelope nao pode ser estornado!"
					TerInkey(0)
				EndIf
			Else
				TerSay(01,00,STR0090)  //"Envelope nao existe!"
				TerInkey(0)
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

Return nil
*********************
Static Function k902_MotCan()

Local _cDesc := Space(20)

While .T.
	
	TerCls()
	
	TerCBuffer()
	TerSay(00,00,STR0091)  //"Cod.Motivo: "
	TerGetRead(00,12,@_cCodMot,"XXXXXX@",)
	If TerEsc()
		Loop
	Endif
	
	DbSelectArea("SX5")
	DbSetOrder(1)
	If DbSeek(xFilial("SX5")+"K1"+_cCodMot)
		_cDesc := SX5->X5_DESCRI
		TerSay(00,19,SubStr(_cDesc,1,20))
	Else
		TerSay(01,00,STR0092)  //"Codigo do motivo nao existe!"
		_cCodMot := Space(06)
		TerInkey(0)
		Loop
	EndIf
	
	TerSay(01,00,STR0093)  //"OBS: "
	TerGetRead(01,05,@_mObs,"XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX@",)
	If TerEsc()
		Loop
	Endif
	
	TerInkey(0)
	
	Exit
	
End

TerCls()

Return .T.
**************************
Static Function Elim_Brind()

DbSelectArea("PA2")
DbSetOrder(1)
DbSeek(_xPA2+_cEnvelope+_cCliente+_cLoja)
Do while !eof() .and. PA2->PA2_FILIAL == _xPA2 .and. ;
	PA2->PA2_ENVELO == _cEnvelope  .and.;
	PA2->PA2_CLIENT == _cCliente  .and.;
	PA2->PA2_LOJA   == _cLoja
	
	If !Empty(PA2->PA2_BRINDE) 	//PA2_BRINDE == "B"
		If RecLock("PA2",.f.)
			dbDelete()
			PA2->(MsUnlock())
			PA2->(DbCommit())
		EndIf
	Endif
	
	Dbskip()
	
Enddo

Return