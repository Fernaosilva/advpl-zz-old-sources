#Include "rwmake.ch"
#Include "TbiConn.ch"
#Include "TbiCode.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออหออออออออออหอออออออหออออออออออออออออออออหออออออหอออออออออออออปฑฑ
ฑฑบPrograma  บ Rcomw07  บAutor  บ Sergio Oliveira    บ Data บ  Dez/2006   บฑฑ
ฑฑฬออออออออออหออออออออออสอออออออสออออออออออออออออออออสออออออสอออออออออออออนฑฑ
ฑฑบDesc.     บ Recebimento da cotacao do Fornecedor.                      บฑฑ
ฑฑฬออออออออออหออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       บ Crown                                                      บฑฑ
ฑฑฬออออออออออสออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบ	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€O INICIAL.		      บฑฑ
ฑฑฬอออออออออออออออหออออออออหออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบ  PROGRAMADOR  บ  DATA  บ ALTERACAO OCORRIDA 				          บฑฑ
ฑฑฬอออออออออออออออหออออออออหออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบFelipe Geraldo บ07.06.11บ Limpeza no fonte + inclusao de deatlhes no arบฑฑ  
ฑฑบ               บ        บ quivo de LOG que eh gerado pelo retorno      บฑฑ
ฑฑฬอออออออออออออออหออออออออหออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบFelipe Geraldo บ21/03/13บ PROJETO ARUMA TERESINA - CHAMADO 265299	  บฑฑ
ฑฑบ               บ        บAjuste de dbseek apos compartilhamento do ca- บฑฑ
ฑฑบ               บ        บdastro de clientes, fornecedores e transporta-บฑฑ
ฑฑบ               บ        บdoras										  บฑฑ  
ฑฑศอออออออออออออออสออออออออสออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑบBruno Silva    บ28/07/16บ CHAMADO 350055                         	  บฑฑ
ฑฑบ               บ        บ Inclusao da C8_MOEDA, que nao era preenchido บฑฑ
ฑฑบ               บ        บ em cota็๕es fetias via workflow              บฑฑ  
ฑฑศอออออออออออออออสออออออออสออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/         

User Function Rcomw07(aParams, oProcess)

WfPrepEnv( aParams[1], aParams[2] )

Private _lForaData := .f.
Private _cNumero, _cFORNECE, _cLOJA, _cTpFrete, _nTotFrete ,;
_nDesc1, _nDesc2, _nDesc3, _nTotDesc, _nTotalCot ,;
_cItem, _nPreco, _nValor, _nIPI, _nPrazo, _dDatprf, _cPgto, _cContato, _lProcesso := .f.
Private _nQuant := 0, _nDescApl := 0
Private cVerifica := "", cEol := Chr(13)+Chr(10)

ChkFile("SC1")
ChkFile("SC8")
ChkFile("SA2")

//cFilAnt      := oProcess:oHtml:RetByName("C8_FILIAL"  )
_cNumero     := oProcess:oHtml:RetByName("C8_NUM"     )
_cFornece    := oProcess:oHtml:RetByName("C8_ForNECE" )
_cLoja       := oProcess:oHtml:RetByName("C8_LOJA"    )
_cContato    := oProcess:oHtml:RetByName("CONTATO"    )
_cTpFrete    := oProcess:oHtml:RetByName("FRETE")
_nTotFrete   := Val(alltrim(oProcess:oHtml:RetByName("ValFRE" )))
_cProps      := oProcess:oHtml:RetByName("C8_NUMPRO")
_nTotDesc    := 0
_cCond       := alltrim(oProcess:oHtml:RetByName("condpgto"))
_cC8_x_OBS   := alltrim(oProcess:oHtml:RetByName("obs"))
_nDescIt     := 0

ConOut("----------- Valores recebidos no retorno ")
ConOut(" Filial     " + cFilAnt      )
ConOut(" Numero     " + _cNumero     )
ConOut(" Fornecedor " + _cFornece    )
ConOut(" Loja       " + _cLoja       )
ConOut(" Tipo Frete " + _cTpFrete    )
ConOut(" Vlr. Frete " + Str( _nTotFrete ))
ConOut(" Proposta   " + _cProps )
ConOut(" OBS:       " + _cC8_x_OBS)
cVerifica += "Cotacao: "+PADR(_cNumero,6)+cEol

//Felipe - 21/03/13 - Ajuste do dbseek passando xFilial do SA2
DbSelectArea('SA2')
DbSetOrder(1)
DbSeek( xFilial("SA2") + PADR(_cFornece,6) + _cLoja )

DbSelectArea("SC8")
DbSetOrder(1)
If DbSeek( xFilial("SC8") +  PADR(_cNumero,6) + PADR(_cFornece,6) + _cLoja )
	
	ConOut('antes de checar a atualizacao do C8_TOTAL')
	cVerifica += "Entrei na cotacao"+cEol
	_lProcesso := .t.
	
	// Verificar se o fornecedor esta respondendo fora do prazo estabelecido:
	
	/*  Tratamento do Frete
	1 - O Valor do frete e calculado por item, assim quando For alterado o campo
	Valor do frete no rodape, devera ser rateado o Valor do frete nos itens.
	2 - Caso o rodape nao For alterado nใo devera ser efetuado o rateio.
	*/
	If _cTpFrete == "FOB"
		_cC8_RATFRE := 0
	Else
		// (Qtd * Unitario)\Total * Vlr. Frete
		_cC8_RATFRE := _nTotFrete / Len(oProcess:oHtml:RetByName("it.preco"))
	EndIf
	_nTotVal := 0
	_nTLiqIt := 0
	_nDscApl := 0
	//_nNroIt := Len(oProcess:oHtml:RetByName("it.dscto"))
	
	For _nind := 1 To Len(oProcess:oHtml:RetByName("it.preco"))
		_cItem  := oProcess:oHtml:RetByName("it.item")[_nind]
		_nQuant := Val(oProcess:oHtml:RetByName("it.quant")[_nind])
		_nPreco := Val(oProcess:oHtml:RetByName("it.preco")[_nind])
		_nALIIPI:= Val(oProcess:oHtml:RetByName("it.ipi"  )[_nind])
		//_nPrazo := Val(oProcess:oHtml:RetByName("it.prazo")[_nind])
		_dDatprf:= CTOD(oProcess:oHtml:RetByName("it.datprf")[_nind])
		_nIcms  := Val(oProcess:oHtml:RetByName("it.icms")[_nind])
		//	_cObs   := oProcess:oHtml:RetByName("it.obs")[_nind]
		
		ConOut('Chave do seek ITEM :: '+ xFilial("SC8") +  PADR(_cNumero,6) + PADR(_cFornece,6)+ PADR(_cLoja,2) + _cItem)
		DbSelectArea("SC8")
		DbSetOrder(1)
		If DbSeek( xFilial("SC8") +  PADR(_cNumero,6) + PADR(_cFornece,6) + PADR(_cLoja,2) + _cItem + _cProps ) .And. Empty(SC8->C8_NUMPED)
			
				// Sergio em Fev/2007: Caso a cotacao seja em Dolar, converter o valor para reais e preencher
				//                     o campo de preco. Tambem devera ser preenchido o campo de valor em Dolar:
				_nDolar := 0
				If Left(oProcess:oHtml:RetByName("it.moeda")[_nind],1) == 'D'
				   _nDolar := _nPreco
				   _nPreco := xMoeda( _nPreco,2,1,dDataBase )				   
				EndIf			
				
				U_MT150GRV() // APROVA AUTOMATICAMENTE OU BLOQUEIA

				cVerifica += "A data da validade da cotacao PERMITIU resposta; " + cEol
				cVerifica += "ITEM:" + _cItem + " / VALOR UNIT.:" + Alltrim(Str(_nPreco)) + " " + cEol
				RecLock("SC8",.f.)
				SC8->C8_PRECO  := _nPreco
				SC8->C8_TOTAL  := Round(_nQuant * _nPreco,2)
				SC8->C8_ALIIPI := Round(_nALIIPI,2)
				SC8->C8_PRAZO  := (_dDatprf - SC8->C8_EMISSAO)
				SC8->C8_DATPRF := _dDatprf
				SC8->C8_COND   := _cCond
				//SC8->C8_OBS    := _cObs -> Retirado por solicitacao do Moizes(Compras)
				SC8->C8_CONTATO:= _cContato
				SC8->C8_TPFRETE:= SubStr(_cTpFrete,1,1)
				//SC8->C8_DESC   := ( Val(oProcess:oHtml:RetByName("it.dscto")[_nind] ) / Round(_nQuant * _nPreco,2) ) * 100
				//SC8->C8_DESC1  := ( Val(oProcess:oHtml:RetByName("it.dscto")[_nind] ) / Round(_nQuant * _nPreco,2) ) * 100
				SC8->C8_PICM   := Round(_nIcms,2)
				SC8->C8_VALICM := Round(_nQuant * _nPreco,2) * (Round(_nIcms,2) / 100 )
				SC8->C8_VALIPI := Round(_nQuant * _nPreco,2) * (Round(_nALIIPI,2) / 100 )
				SC8->C8_X_ENVFR:= 'R'
				SC8->C8_CRWVLUS:= _nDolar
				SC8->C8_CRWMOED:= Left(oProcess:oHtml:RetByName("it.moeda")[_nind],1)
		      	SC8->C8_MOEDA:=   IIf(Left(oProcess:oHtml:RetByName("it.moeda")[_nind],1) == 'D',2,1)  //Bruno Silva    บ28/07/16บ CHAMADO 350055  
				
				// Se existir o campo de Observacao do Fornecedor, gravar o comentario:
				If SC8->(FieldPos("C8_X_OBS")) > 0
					SC8->C8_X_OBS := _cC8_x_OBS
				EndIf
				
				If _cTpFrete == "FOB"
					SC8->C8_ValFRE := 0
				Else
					SC8->C8_ValFRE := Round(_nTotFrete / Len(oProcess:oHtml:RetByName("it.preco")),2 )
				EndIf
				
				SC8->(MsUnlock())

		EndIf
	Next
	
EndIf

oProcess:Finish()

If _lProcesso
	cVerifica += "Houve processamento"+cEol
	ConOut('Termino de Processamento')
	
	DbSelectArea('SA2')
	DbSetOrder(1)
	DbSeek( xFilial("SA2")+SC8->(C8_FORNECE+C8_LOJA) )	
	
	nVerAoTodo := VerAoTodo()
	nVerQtos   := VerQtos()
	
	ConOut("nVerAoTodo: "+Str(nVerAoTodo))
	ConOut("nVerQtos: "+Str(nVerQtos))
	
	cVerifica += "Notificando o C8_USER: "+UsrRetMail(SC8->C8_USER)+"."+cEol
	cAssunto := "Cotacao Respondida pelo Fornecedor. Cota็ใo: "+SC8->C8_NUM
	cTitulo  := 'Cotacao Respondida Nro. '+SC8->C8_NUM+' - Fornecedor: '+AllTrim(Str(nVerQtos))+' de '+AllTrim(Str(nVerAoTodo))
	cDetalhe := 'A cotacao '+SC8->C8_NUM+' acaba de ser Respondida pelo Fornecedor '
	cDetalhe += Trim(SA2->A2_NOME)+' / Loja '+SA2->A2_LOJA
	cDetalhe += 'Observacoes: '+_cC8_x_OBS
	_cUsuario := SC8->C8_USER
	U_Rcomw06(cAssunto, cTitulo, cDetalhe, _cUsuario)	
	
Else
	cVerifica += "Nao Houve processamento."+cEol
	ConOut('Nao Houve Processamento')
EndIf

MemoWrite( GetSrvProfString('StartPath','')+'Cotacao_WF\'+'Verifica'+PADR(_cNumero,6)+ "_" + _cFornece + "_" + _cLoja +'.log',cVerifica )

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ VerQtos  บAutor  ณ Sergio Oliveira    บ Data ณ  Fev/2007   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Retornar quantos sao os fornecedores da cotacao sendo res- บฑฑ
ฑฑบ          ณ pondida.                                                   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Rcomw07.prw                                                บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function VerQtos()

Local cSelect, nCntView := 0

cSelect := " SELECT DISTINCT C8_FILIAL, C8_NUM, C8_FORNECE, C8_LOJA "
cSelect += " FROM "+RetSqlName('SC8')
cSelect += " WHERE C8_FILIAL = '"+xFilial("SC8")+"' "
cSelect += " AND   C8_NUM  = '"+PADR(_cNumero,6)+"' "
cSelect += " AND   C8_PRECO > 0 "      // Numero de fornecedores/cotacao respondidos - de (nro. total de fornecedores /cotacao)
cSelect += " AND   C8_NUMPRO = '"+_cProps+"' "
cSelect += " AND   D_E_L_E_T_ = ' ' "

nCntView := U_MontaView( cSelect, 'QtdFors' )

ConOut("Query VerQtos: "+cSelect)

Return( nCntView )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVerAoTodo บAutor  ณ Sergio Oliveira    บ Data ณ  Fev/2007   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Retornar quantos sao os fornecedores da cotacao(geral).    บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Rcomw07.prw                                                บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function VerAoTodo()

Local cSelect, nCntView := 0

cSelect := " SELECT DISTINCT C8_FILIAL, C8_NUM, C8_FORNECE, C8_LOJA "
cSelect += " FROM "+RetSqlName('SC8')
cSelect += " WHERE C8_FILIAL = '"+xFilial("SC8")+"' "
cSelect += " AND   C8_NUM  = '"+PADR(_cNumero,6)+"' "
cSelect += " AND   C8_NUMPRO = '"+_cProps+"' "
cSelect += " AND   D_E_L_E_T_ = ' ' "

nCntView := U_MontaView( cSelect, 'QtdFors' )

ConOut("Query VerAoTodo: "+cSelect)

Return( nCntView )