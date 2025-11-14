#INCLUDE "TOTCM01.ch"
#INCLUDE "rwmake.ch"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa º TOTCM01  º Autor º Microsiga          º Data º AGO/2005    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³  Funcoes Auxiliares                                        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP7                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa º REPOSSB1 º Autor º Microsiga          º Data º AGO/2005    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³  Funcoes Auxiliares                                        º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP7                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Template Function ReposSB1( cRet )

SB1->(DbSetOrder(1))
SB1->(DbSeek(xFilial()+M->B1_COD))

Return ( cRet )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa  º GRAVEND    º Autor º Microsiga         º Data º AGO/2005 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÌÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao º Gatilho chamado na gravacao do banco                     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÌÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Uso       º Template de Oticas                                       º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Template Function GraVend()

Local _cCodVend := ""
Local _nComissa := 0
Local _lExec    := .T.

CHKTEMPLATE("OTC")

While _nComissa == 0 .AND. _lExec
	// Interface para digitacao da comissao
	@ 01,01 To 90,265 Dialog dComis Title STR0002//"Cobrador externo"
	@ 10,10 Say STR0003 Size 35,10 //"Comissao %"
	@ 10,42 Get _nComissa picture "@E 99.99" Size 35,10
	@ 25,40 BMPBUTTON TYPE 01 ACTION (_lExec := .T.,Close(dComis))
	@ 25,85 BMPBUTTON TYPE 02 ACTION (_lExec := .F.,Close(dComis))
	ACTIVATE DIALOG dComis CENTERED
	If _nComissa == 0 .AND. _lExec
		MsgBox(STR0004) //'Deve ser especificada uma comissao para este cobrador!'
	Endif
End
If _lExec
	If Empty(M->A6_NOME) .OR. Empty(M->A6_NREDUZ) .OR. Empty(M->A6_COD)
		MsgBox(STR0005) //'Preencha os dados obrigatorios do Banco primeiro!'
	Else
		// Verifica o proximo codigo de vendedor valido
		
		_cCodVend := GetSxeNum("SA3","A3_COD")
		ConfirmSx8()
		
		// Se encontrou proximo codigo de vendedor valido
		DbSelectArea("SA3")
		If _cCodVend <> ""
			RecLock("SA3",.T.)
			A3_COD		:= _cCodVend
			A3_NOME	    := M->A6_NOME
			A3_NREDUZ	:= M->A6_NREDUZ
			A3_GEREN	:= SuperGetmv("MV_BCOVEND")
			A3_COMIS	:= _nComissa
			A3_ALBAIXA	:= 100
			A3_BCO1	    := M->A6_COD
			A3_GERASE2  := "S"
			MsUnlock()
			DbCommit()
		Else
			MsgBox(STR0006) //'Nao foi possivel gravar o codigo do vendedor!'
		Endif
		DbCloseArea()
	Endif
Endif
Return _cCodVend

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma   ³RESERVVB  ºAutor  ³Microsiga           º Data ³  AGO/2005 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.      ³ Funcao de Reserva especifica para o Template de Opticas. º±±
±±º           ³ Verificar parametro MV_RESESPE. 						 º±±
±±º           ³ Esta funcao tem como objetivo efetuar a reserva para o 	 º±±
±±º           ³ estoque da loja local. 									 º±±
±±º           ³ ################## VENDA BALCAO #####################	 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso        ³ Template de Opticas                                      º±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³                        ALTERACOES REALIZADAS						 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Thiago H.  ³06/04/06³96164 ³Correcao na gravacao da reserva           ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/                  
Template Function ReservVB()
Local _aArea 		:= GetArea()
Local cClientePad	:= Padr(SuperGetmv("MV_CLIPAD"),TamSx3("A1_COD")[1])+SuperGetmv("MV_LOJAPAD")
Local cEmp          := SM0->M0_CODIGO
Local cFil          := ALLTRIM(SM0->M0_CODFIL)
Local nDiasres      := 1
Local cProduto      := ""                 
Local nPosproduto   := AScan( aHeader,{ |x| UPPer( alltrim( x[2] ) ) == "L2_PRODUTO" } )
Local nPosreserva   := AScan( aHeader,{ |x| UPPer( alltrim( x[2] ) ) == "L2_RESERVA" } )
Local nPosCodGene   := AScan( aHeader,{ |x| UPPer( alltrim( x[2] ) ) == "L2_CODGENE" } )
Local nPoslocal     := AScan( aHeader,{ |x| UPPer( alltrim( x[2] ) ) == "L2_LOCAL"   } )
Local nPosreceita   := AScan( aHeader,{ |x| UPPer( alltrim( x[2] ) ) == "L2_RECEITA" } )
Local nPoslocalIZ   := AScan( aHeader,{ |x| UPPer( alltrim( x[2] ) ) == "L2_LOCALIZ" } )
Local nPosnserie    := AScan( aHeader,{ |x| UPPer( alltrim( x[2] ) ) == "L2_NSERIE"  } )
Local nPosquant     := AScan( aHeader,{ |x| UPPer( alltrim( x[2] ) ) == "L2_QUANT"   } )
Local nI			:= 0  	// variavel de loop                          
Local _cFilial      := Space(FWSizeFilial())
Local _cFilBkp    	:= cFilAnt
Local _aAreaM0   	:= SM0->( GetArea() )

SLJ->(DbSetOrder(3))
If SLJ->(DbSeek(xFilial("SLJ")+cEmp+cFil))
	nDiasres := SLJ->LJ_DIASRES
Endif

If FWModeAccess("SC0",3) = "E"
	_cFilial := T_GetDepPad( cFilAnt ) 
Else
	_cFilial := xFilial("SC0")
Endif
                       
If !Empty(aCols)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica se o cliente e cliente padrao, se nao efetua a reserva.                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If SA1->A1_COD+SA1->A1_LOJA == cClientePad
		MsgStop(STR0001) //"Não é permitido fazer reserva para o cliente padrão."
	Else
		For nI := 1 to Len( aCols )
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Verifica se nao estah deletado E se nao tem reserva gerada para o item³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If !aCols[nI][Len(aHeader) + 1]  .AND. Empty(aCols[nI][nPosreserva])
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Verifica se deve pegar o conteudo da Acols NLOTE ou PRODUTO.                       ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				SB1->(DbSetOrder(1))
				SB1->(DbSeek(xFilial("SB1")+ aCols[nI][nPosproduto]))
				
				If Upper(SB1->B1_TIPO) $ ("LG/BL/LP")
					If Upper(SB1->B1_TIPO) == "LG"
						cProduto := aCols[nI][nPosnlote]
					Else
						cProduto := aCols[nI][nPosproduto]
					Endif			        
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Para que a reserva busque a sequencia da filial do deposito,   ³
					//³forco a troca da filial (para o caso da reserva ser exclusiva).³
					//³e restauro sua originalidade logo abaixo.                      ³
					//³O motivo da troca da filial e o conflito de sequencia numerica ³
					//³entre o numero da reserva para diversas filiais na filial do   ³
					//³deposito.                                                      ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If !Empty( _cFilial )
						SM0->( DbSetOrder(1) )
						SM0->( DbSeek( cEmpAnt + _cFilial ) )
						
						cFilAnt := _cFilial
					EndIf
					
					DbSelectArea("SC0")
					DbSetOrder(1)
					BEGIN TRANSACTION
					RecLock("SC0",.T.)
					SC0->C0_FILIAL	:= xFilial("SC0")
					SC0->C0_NUM     := GetSx8Num("SC0","C0_NUM")
					SC0->C0_TIPO    := "CL"
					SC0->C0_SOLICIT := Subst(cUsuario,7,15)
					SC0->C0_FILRES  := xFilial("SC0")
					SC0->C0_QUANT	:= aCols[nI][nPosquant]
					SC0->C0_VALIDA  := dDataBase  + nDiasres
					SC0->C0_EMISSAO := dDataBase
					SC0->C0_QTDORIG := aCols[nI][nPosquant]
					SC0->C0_QTDPED  := aCols[nI][nPosquant]
					SC0->C0_DOCRES  := M->L1_NUM
					SC0->C0_PRODUTO := cProduto
					SC0->C0_LOCAL   := aCols[nI][nPoslocal]
					SC0->C0_NUMLOTE := ""
					SC0->C0_LOTECTL := ""    
					SC0->C0_LOCALIZ := aCols[nI][nPoslocalIZ]
					SC0->C0_NUMSERI := aCols[nI][nPosnserie]
	
					MsUnlock()
					ConfirmSX8()
					SC0->(FkCommit())
					
					M->L1_RESERVA := "S"
					aCols[nI][nPosreserva] := SC0->C0_NUM
					
					DbSelectArea("SX2")
					DbSetOrder(1)
					DbSeek("SB2")
					If X2_MODO = "E"
						_cFilial := T_GetDepPad(cFilAnt)
					Else
						_cFilial :=  xFilial("SB2")
					Endif
					
					SB2->(DbSetOrder(1))
					If SB2->(DbSeek(xFilial("SB2")+cProduto+aCols[nI][nPoslocal]))
						SB2->(RecLock("SB2",.F.))
						SB2->B2_RESERVA += aCols[nI][nPosquant]
						SB2->(MsUnlock())
					Else
						SB2->(RecLock("SB2",.T.))
						SB2->B2_FILIAL  := _cFilial
						SB2->B2_COD     := cProduto
						SB2->B2_LOCAL   := aCols[nI][nPoslocal]
						SB2->B2_RESERVA += aCols[nI][nPosquant]
						SB2->(MsUnlock())
					Endif
					END TRANSACTION
				Endif
			Endif
		Next nI
	Endif
Else
	MsgInfo(STR0010)//"Não foi incluido nenhum produto" 
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Retorno do backups de variaveis publicas do sistema³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cFilAnt := _cFilBkp
RestArea(_aAreaM0)
RestArea( _aArea )

Return .T.
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma   ³RESERVVA  ºAutor  ³Microsiga           º Data ³  AGO/2005 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.      ³ Funcao de Reserva especifica para o Template de Opticas. º±±
±±º           ³ Verificar parametro MV_RESESPE. 						 º±±
±±º           ³ Esta funcao tem como objetivo efetuar a reserva para o 	 º±±
±±º           ³ estoque da loja local. 									 º±±
±±º           ³ ################## VENDA ASSISTIDA ##################### º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso        ³ Template de Opticas                                      º±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³                        ALTERACOES REALIZADAS						 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Thiago H.  ³06/04/06³96164 ³Correcao na gravacao da reserva           ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Template Function ReservVA()
Local _aArea 		:= GetArea()
Local cClientePad	:= Padr(SuperGetmv("MV_CLIPAD"),TamSx3("A1_COD")[1])+SuperGetmv("MV_LOJAPAD")
Local cEmp          := SM0->M0_CODIGO
Local cFil          := ALLTRIM(SM0->M0_CODFIL)
Local cProduto      := ""
Local nDiasres      := 1                                                             
Local nPosproduto   := aScan( aHeader   ,{ |x| UPPer( alltrim( x[2] ) ) == "LR_PRODUTO" } )
Local nPosreserva   := aScan( aHeaderDet,{ |x| UPPer( alltrim( x[2] ) ) == "LR_RESERVA" } )
Local nPosProdGen   := aScan( aHeader,   { |x| UPPer( alltrim( x[2] ) ) == "LR_CODGENE" } )
Local nPoslocal     := aScan( aHeaderDet,{ |x| UPPer( alltrim( x[2] ) ) == "LR_LOCAL"   } )
Local nPoslotectl   := aScan( aHeaderDet,{ |x| UPPer( alltrim( x[2] ) ) == "LR_LOTECTL" } )
Local nPoslocaliz   := aScan( aHeaderDet,{ |x| UPPer( alltrim( x[2] ) ) == "LR_LOCALIZ" } )
Local nPosnserie    := aScan( aHeaderDet,{ |x| UPPer( alltrim( x[2] ) ) == "LR_NSERIE"  } )
Local nPosquant     := aScan( aHeader   ,{ |x| UPPer( alltrim( x[2] ) ) == "LR_QUANT"   } )
Local nPosLojaRes  	:= aScan(aHeaderDet,{ |x| UPPer(alltrim(x[2]))=="LR_LOJARES" } )

Local _cFilial      := Space(FWSizeFilial())
Local cLojaLocal	:= "" // Loja corrente
Local _nI			:= 0 // variavel de loop

SLJ->(DbSetOrder(3))
If SLJ->(DbSeek(xFilial("SLJ")+cEmp+cFil))
 	cLojaLocal := SLJ->LJ_CODIGO
	nDiasres := SLJ->LJ_DIASRES
Endif

If FWModeAccess("SC0",3) = "E"
	_cFilial := T_GetDepPad(SM0->M0_CODFIL)
Else
	_cFilial :=  xFilial("SC0") 
Endif     
If !Empty(aColsDet)
	For _nI := 1 to Len( aColsDet )
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica se nao estah deletado E se nao tem reserva gerada para o item³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If !aColsDet[_nI][Len(aHeaderDet) + 1] .AND. Empty(aColsDet[_nI][nPosreserva])
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Verifica se deve pegar o conteudo da aColsDet NLOTE ou PRODUTO.                    ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			SB1->(DbSetOrder(1))
			SB1->(DbSeek(xFilial("SB1")+ aCols[_nI][nPosproduto]))
			
			If Upper(SB1->B1_TIPO) $ ("LG/BL/LP")
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Verifica se o cliente e cliente padrao, se nao efetua a reserva.                   ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If SA1->A1_COD+SA1->A1_LOJA == cClientePad
					MsgStop(STR0001) //"Não é permitido fazer reserva para o cliente padrão."
					Return .F.
				Endif
			
				If Upper(SB1->B1_TIPO) == "LG"
					cProduto := aCols[_nI][nPosProdGen]
				Else
					cProduto := aCols[_nI][nPosproduto]
				Endif			
				
				DbSelectArea("SC0")
				DbSetOrder(1)
				BEGIN TRANSACTION
				RecLock("SC0",.T.)
				SC0->C0_FILIAL	:= _cFilial
				SC0->C0_NUM     := GetSx8Num("SC0","C0_NUM")
				SC0->C0_TIPO    := "CL"
				SC0->C0_SOLICIT := Subst(cUsuario,7,15)
				SC0->C0_FILRES  := xFilial("SC0")
				SC0->C0_QUANT	:= 0
				SC0->C0_VALIDA  := dDataBase  + nDiasres
				SC0->C0_EMISSAO := dDataBase
				SC0->C0_QTDORIG := aCols[_nI][nPosquant]
				SC0->C0_QTDPED  := aCols[_nI][nPosquant]
				SC0->C0_DOCRES  := M->LQ_NUM
				SC0->C0_PRODUTO := cProduto
				SC0->C0_LOCAL   := aColsDet[_nI][nPoslocal]
				SC0->C0_NUMLOTE := ""
				SC0->C0_LOTECTL := ""
				SC0->C0_LOCALIZ := aColsDet[_nI][nPoslocalIZ]
				SC0->C0_NUMSERI := aColsDet[_nI][nPosnserie]
				
				MsUnlock()
				ConfirmSX8()

				M->LQ_RESERVA := "S"
				aColsDet[_nI][nPosreserva] := SC0->C0_NUM
				aColsDet[_nI][nPosLojaRes] := cLojaLocal
				
				DbSelectArea("SX2")
				DbSetOrder(1)
				DbSeek("SB2")
				If X2_MODO = "E"
					_cFilial := T_GetDepPad(SM0->M0_CODFIL)
				Else
					_cFilial :=  xFilial("SB2")
				Endif
				
				SB2->( DbSetOrder(1) )
				If SB2->(DbSeek(_cFilial+cProduto+aColsDet[_nI][nPoslocal]))
					SB2->(RecLock("SB2",.F.))
					SB2->B2_RESERVA += aCols[_nI][nPosquant]
					SB2->(MsUnlock())
				Else
					SB2->(RecLock("SB2",.T.))
					SB2->B2_FILIAL  := _cFilial
					SB2->B2_COD     := cProduto
					SB2->B2_LOCAL   := aColsDet[_nI][nPoslocal]
					SB2->B2_RESERVA += aCols[_nI][nPosquant]
					SB2->(MsUnlock())
				Endif
				END TRANSACTION
			Endif
 		Elseif aColsDet[_nI][Len(aHeaderDet) + 1] .AND. !Empty(aColsDet[_nI][nPosreserva])	
			DbSelectArea("SC0")
			DbSetOrder(1)  
			If DbSeek (xFilial("SC0")+aColsDet[_nI][nPosreserva])   
				RecLock("SC0",.F.) 
				SC0->C0_FILIAL	:= _cFilial
				SC0->C0_NUM     := GetSx8Num("SC0","C0_NUM")
				SC0->C0_TIPO    := "CL"
				SC0->C0_SOLICIT := Subst(cUsuario,7,15)
				SC0->C0_FILRES  := xFilial("SC0")
				SC0->C0_QUANT	:= aCols[_nI][nPosquant]
				SC0->C0_VALIDA  := dDataBase  + nDiasres
				SC0->C0_EMISSAO := dDataBase
				SC0->C0_QTDORIG := aCols[_nI][nPosquant]
				SC0->C0_QTDPED  := 0 
				SC0->C0_DOCRES  := M->LQ_NUM
				SC0->C0_PRODUTO := cProduto
				SC0->C0_LOCAL   := aColsDet[_nI][nPoslocal]
				SC0->C0_NUMLOTE := ""
				SC0->C0_LOTECTL := ""
				SC0->C0_LOCALIZ := aColsDet[_nI][nPoslocalIZ]
				SC0->C0_NUMSERI := aColsDet[_nI][nPosnserie]
 			        SC0->(Dbdelete())
		   		MsUnlock() 
		   	Endif
		Endif
	Next _nI
Else
	MsgInfo( STR0010 ) //"Não foi incluido nenhum produto" 
Endif
RestArea( _aArea )

Return .T.
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa  º LIMPAVB    º Autor º Microsiga         º Data º AGO/2005 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÌÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao º Limpa a aCols quando o produto nao for do tipo LG.       º±± 
±±º  		  º Verifica se o item pode ser alterado ou nao.             º±±
±±º           º ################## VENDA BALCAO #####################    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÌÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Uso       º Template de Oticas                                       º±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³                        ALTERACOES REALIZADAS						 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Thiago H.  ³06/04/06³96164 ³Alterado o parametro que eh passado na    ³±±
±±³           ³        ³      ³funcao GetDepPad                          ³±±
±±³           ³        ³      ³Modo antigo = T_GetDepPad(SL1->L1_FILIAL) ³±±
±±³           ³        ³      ³Modo atual  = T_GetDepPad(cFilAnt)        ³±±
±±³Fernando S.³29/05/06³97103 ³Alteracao dos dados de pesquisa do C.V.   ³±±
±±³           ³        ³      ³para o indice 9.                          ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Template Function LimpaVB()
Local _aArea      := GetArea()
Local _nPosNLot   := AScan( aHeader,{ |x| UPper( Alltrim( x[2] ) ) == "L2_NLOTE"   } )
Local _nPosProd   := AScan( aHeader,{ |x| UPper( Alltrim( x[2] ) ) == "L2_PRODUTO" } )
Local _nPosRece   := aScan( aHeader,{ |x| Upper( Alltrim( x[2] ) ) == "L2_LOTECTL" } )
Local _nPosGene   := aScan( aHeader,{ |x| Upper( Alltrim( x[2] ) ) == "L2_NLOTE"   } )
Local _nPosDesc   := aScan( aHeader,{ |x| Upper( Alltrim( x[2] ) ) == "L2_DESCRI2" } )
Local _nPosOlho   := aScan( aHeader,{ |x| Upper( Alltrim( x[2] ) ) == "L2_OLHO"    } )
Local _cRece      := aCols[n,_nPosRece]                       
Local _cGene      := aCols[n,_nPosGene]
Local _cDesc      := Subs(aCols[n,_nPosDesc],IIf(Subs(aCols[n,nPosDesc],1,1) == "#",2,1),TamSx3("L2_DESCRI2")[1]) // A primeira posição foi reservada para uso de flag na importação quando OS baixada
Local _cOlho      := aCols[n,_nPosOlho]
Local _cFilial    := ""
Local _lGrava     := .T.
Local _cCodProd   := ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Limpa os registros da aCols quando Tipo de Produto for diferente de Lente Generica.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If SB1->B1_TIPO <> "LG"
	aCols[n,_nPosRece] := ""
	aCols[n,_nPosGene] := ""
	aCols[n,_nPosDesc] := ""
	aCols[n,_nPosOlho] := ""
Endif

If !INCLUI
	
	_cFilial  := T_GetDepPad( cFilAnt )
	If Empty(_cFilial)
		_lGrava := .F.
	Endif
	
	If _lGrava
		DbSelectArea("LF5")
		DbSetOrder(9)
		If DbSeek(cFilAnt + SL1->L1_NUM + STRZERO(n,2))
			If LF5->LF5_COD <> aCols[n][_nPosNLot]
				_cCodProd := Iif(M->L2_PRODUTO <> aCols[n][_nPosProd],M->L2_PRODUTO, aCols[n][_nPosProd] )
				If LF5->LF5_COD <> _cCodProd
					If  LF5->LF5_TM <> SuperGetmv("MV_TM001")
						_lGrava := .F.
						aCols[n,_nPosRece] := _cRece
						aCols[n,_nPosGene] := _cGene
						aCols[n,_nPosDesc] := IIf(Subs(aCols[n,_nPosDesc],1,1)=="#","#"," ") + AllTrim(_cDesc) // A primeira posição foi reservada para uso de flag na importação quando OS baixada
						aCols[n,_nPosOlho] := _cOlho
						MsgBox(STR0007 +LF5->LF5_CV+ STR0008+AllTrim(LF5->LF5_COD)+STR0009) //'OS: '###' não se encontra em status aberto. Alterações ao produto '###', NÃO SERÃO CONSIDERADAS. Entre em contato com o laboratório ! ! !'
					Endif
				Endif
			Endif
		Endif
    Endif
Endif

RestArea(_aArea)

Return( _lGrava )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa  º LIMPAVA    º Autor º Microsiga         º Data º AGO/2005 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÌÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao º Limpa a aCols quando o produto nao for do tipo LG.       º±±
±±º           º ################## VENDA ASSISTIDA ##################### º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÌÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Uso       º Template de Oticas                                       º±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³                        ALTERACOES REALIZADAS						 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Thiago H.  ³06/04/06³96164 ³Alterado o parametro que eh passado na    ³±±
±±³           ³        ³      ³funcao GetDepPad                          ³±±
±±³           ³        ³      ³Modo antigo = T_GetDepPad(SL1->L1_FILIAL) ³±±
±±³           ³        ³      ³Modo atual  = T_GetDepPad(cFilAnt)        ³±±
±±³Fernando S.³29/05/06³97103 ³Alteracao dos dados de pesquisa do C.V.   ³±±
±±³           ³        ³      ³para o indice 9.                          ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Template Function LimpaVA()

Local _aArea    := GetArea()
Local _nPosRece := aScan( aHeader   ,{|z| Alltrim( Upper(z[2] ) ) == "LR_RECEITA" } )
Local _nPosGene := aScan( aHeader   ,{|z| Alltrim( Upper(z[2] ) ) == "LR_CODGENE" } )
Local _nPosDesc := aScan( aHeader   ,{|z| Alltrim( Upper(z[2] ) ) == "LR_DESCRI2" } )
Local _nPosOlho := aScan( aHeader   ,{|z| Alltrim( Upper(z[2] ) ) == "LR_OLHO"    } )
Local _nPosProd := aScan( aHeaderDet,{|z| Alltrim( Upper(z[2] ) ) == "LR_PRODUTO" } )
Local _cRece    := aCols[n,_nPosRece]
Local _cGene    := aCols[n,_nPosGene]
Local _cDesc    := Subs(aCols[n,_nPosDesc],IIf(Subs(aCols[n,_nPosDesc],1,1) == "#",2,1),TamSX3("L2_DESCRI2")[1])  // A primeira posição foi reservada para uso de flag na importação quando OS baixada
Local _cOlho    := aCols[n,_nPosOlho]
Local _cFilial  := ""
Local _lGrava   := .T.
Local _cCodProd := ""       
Local lInclusao := .T.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Validacao a Autorizacao de Uso de Template                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
CHKTEMPLATE("OTC")

// Verifica se o codigo digitado foi de uma lente generica. Se nao retorna a tela da venda balcao
If SB1->B1_TIPO <> "LG"
	aCols[n,_nPosRece]    := ""
	aCols[n,_nPosGene]    := ""
	aCols[n,_nPosDesc]    := ""
	aCols[n,_nPosOlho]    := ""
Endif   

If Type("INCLUI") <> "L"
   lInclusao := .T.
Else
   lInclusao := INCLUI
EndIf 

If !lInclusao
	_cFilial  := T_GetDepPad( cFilAnt )
	If Empty(_cFilial)
		_lGrava := .F.
	Endif
	If _lGrava
		DbSelectArea("LF5")
		DbSetOrder(9)
		If DbSeek(cFilAnt + M->LQ_NUM + STRZERO(n,2))  // LF5_COD + LF5_NUMITE  (NR ORC + ITEM)
			If LF5->LF5_COD <> aCols[n][_nPosGene]
				_cCodProd := Iif(M->LR_PRODUTO <> aColsDet[n][_nPosProd],M->LR_PRODUTO, aColsDet[n][_nPosProd] )
				If LF5->LF5_COD <> _cCodProd                                              
					If LF5->LF5_TM <> SuperGetmv("MV_TM001")
						_lGrava := .F.
		    			aCols[n,_nPosRece]    := _cRece
		    			aCols[n,_nPosGene]    := _cGene
			    		aCols[n,_nPosDesc]    := IIf(Subs(aCols[n, _nPosDesc],1,1) == "#","#"," ") + AllTrim(_cDesc) // A primeira posição foi reservada para uso de flag na importação quando OS baixada
				    	aCols[n,_nPosOlho]    := _cOlho
						MsgBox(STR0007 +LF5->LF5_CV+ STR0008+ALLTRIM(LF5->LF5_COD)+STR0009) //'OS: '###' não se encontra em status aberto. Alterações ao produto '###', NÃO SERÃO CONSIDERADAS. Entre em contato com o laboratório ! ! !'
					Endif
				Endif
			Endif
		Endif          
	Endif
Endif

RestArea( _aArea )

Return( _lGrava )