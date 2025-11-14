#INCLUDE "TOTCM02.ch"
#INCLUDE "PROTHEUS.CH"
/*                                
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษอออออออออออหออออออออออออหอออออออหอออออออออออออออออออหออออออหออออออออออปฑฑ
ฑฑบPrograma   บ TOTCM02    บ Autor บ Microsiga         บ Data บ AGO/2005 บฑฑ
ฑฑฬอออออออออออฬออออออออออออสอออออออสอออออออออออออออออออสออออออสออออออออออนฑฑ
ฑฑบDescricao  บ Buscar o codigo de lente ou bloco que corresponde ao     บฑฑ
ฑฑบ           บ codigo generico digitado.                                บฑฑ
ฑฑฬอออออออออออฬออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso        บ Template de Oticas                                       บฑฑ
ฑฑฬอออออออออออสออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบ                        ALTERACOES REALIZADAS		        	     บฑฑ
ฑฑฬอออออออออออหออออออออหออออออหออออออออออออออออออออออออออออออออออออออออออนฑฑ                         
ฑฑบProgramadorบ Data   บ BOPS บ  Motivo da Alteracao                     บฑฑ
ฑฑฬอออออออออออฬออออออออฬออออออฬออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบThiago H.  บ06/04/06บ96164 บProblema corrigido na confirmacao do      บฑฑ
ฑฑบ           บ        บ      บcadastro de dioptria na tela de vendas    บฑฑ
ฑฑบ           บ        บ      บ(Venda Balcao / Venda Assistida)          บฑฑ
ฑฑบ           บ        บ      บO problema ocorria quando a venda         บฑฑ
ฑฑบ           บ        บ      บeh acionada atraves de outras rotinas     บฑฑ
ฑฑบ           บ        บ      บcomo por exemplo, quando eh chamada       บฑฑ
ฑฑบ           บ        บ      บpela rotina de Troca de Mercadorias       บฑฑ
ฑฑบThiago H.  บ03/10/06บ97103 บAlterado o modo de escolha dos produtos   บฑฑ
ฑฑบ           บ        บ      บagora e' verifica o conteudo do parametro บฑฑ
ฑฑบ           บ        บ      บMV_PESQLG                                 บฑฑ
ฑฑบ           บ        บ      บCaso este parametro esteja como .T., apos บฑฑ
ฑฑบ           บ        บ      บa digitacao do codigo do produto,         บฑฑ
ฑฑบ           บ        บ      บo sistema automaticamete solicitara' a    บฑฑ
ฑฑบ           บ        บ      บescolha da dioptria(receita mediaca) e o  บฑฑ
ฑฑบ           บ        บ      บolho. Informando estes dados, ja' ira'    บฑฑ
ฑฑบ           บ        บ      บtrazer a as LP's ou os BL's atrelados a   บฑฑ
ฑฑบ           บ        บ      บLG em questao                             บฑฑ
ฑฑศอออออออออออสออออออออสออออออสออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Template Function TOTCM02()

Local aArea 		:= GetArea()     		 // Recebe area vigente
Local lTransposicao := .F.
Local _nPosRece 	:= 0
Local _nPosGene 	:= aScan(aHeader	 ,{|z| Alltrim(UPPer(z[2])) == "LR_PRODUTO" })
Local nPosQuant		:= aScan(aHeader	 ,{|z| Alltrim(UPPer(z[2])) == "LR_QUANT" })
Local _nPosDesc 	:= 0    
Local _nPosOlho     := 0
Local _nPosProd     := 0
Local _nPosRece 	:= 0
Local _cNumero      := ''
Local lRet 			:= .T.						// retorno da funcao
Local cFilSB2       := ""                       //Filial do arquivo SB2
Local cAliasSB1     := "SB1"
Local cQuery        := ""
Local lAdicLente    := .T.
Local xRet         
Local cTipo         := ""                      //Tipo do produto se eh "LP,BL,LG,PA"
Local cCodProd      := ""                      //Codigo do produto
Local oDlg
Local oConjOc
Local oDlgMsg
Private cCodGen     := aCols[n][_nPosGene]
Private cNomGen     := ALLTRIM(SB1->B1_DESC)
Private cVarOlho    := ''


//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Validacao a Autorizacao de Uso de Template                          ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
CHKTEMPLATE("OTC")   

_nPosProd  := aScan(aHeader	 ,{|z| Alltrim(UPPer(z[2])) == "LR_PRODUTO" }) 
cCodprod   := aCols[n,_nPosProd]
DbSelectArea("SB1")
DbSetOrder(1)	
If DbSeek(xFilial("SB1") + cCodProd)
    cTipo := SB1->B1_TIPO
EndIf	                                                

DbSelectArea("SLJ")
DbSetOrder(1)
DbGoTop()
If SLJ->(EOF()) .AND. cTipo $("LG,LP,BL")
    MsgAlert(STR0038 ) //"Para o Template de Otica ้ necessแrio o Cadastramento de Indetifica็ใo de lojas"  
	Return .F.
EndIf

If !(T_OtcValQuant(aCols[n][nPosQuant])) // Caso a quantidade seja informada antes do produto
	Return .F.
EndIf

If !SuperGetMV("MV_PESQLG")
	If FunName() $ "LOJA010|LOJA020"
	   _cNumero := M->L1_NUM
	   cVarOlho := M->L2_OLHO
	Else 
	   _cNumero := M->LQ_NUM             
	   cVarOlho := M->LR_OLHO
	Endif

	DbSelectarea("LF4")
	DbSetOrder(2) // Numero Orcamento
	If !DbSeek(xFilial("LF4")+_cNumero)
		MsgStop(STR0001,STR0002) //'Receita escolhida nao foi encontrada. Nao e possivel continuar !'###'Receita Invalida'
		lRet := .F.
	Else
		cReceita  := LF4->LF4_RECEIT
		cGrRecEsf := 'LF4->LF4_LO' + cVarOlho + 'ESFE'
		cGrRecCil := 'LF4->LF4_LO' + cVarOlho + 'CILI'
		nGrRecEsf := &cGrRecEsf.
		nGrRecCil := &cGrRecCil.
		nAdicao   := LF4->LF4_ADICAO	
		//Em alguns casos o paciente somente usa oculos para perto
		//e na receita somente sao informados os dados para perto
		If LF4->LF4_LOEESF == 0 .AND. LF4->LF4_LODESF == 0 .AND. LF4->LF4_LOECIL == 0 .AND. LF4->LF4_LODCIL == 0 .AND. nAdicao == 0
			cGrRecEsf := 'LF4->LF4_PO' + cVarOlho + 'ESFE'
			cGrRecCil := 'LF4->LF4_PO' + cVarOlho + 'CILI'
			nGrRecEsf := &cGrRecEsf.
			nGrRecCil := &cGrRecCil.
		Endif
	Endif
Else

	SB1->( dbSetOrder(1) )
	If FunName() $ "LOJA010|LOJA020"
		SB1->( DbSeek( xFilial("SB1") + M->L2_PRODUTO ))
	Else
		SB1->( DbSeek( xFilial("SB1") + M->LR_PRODUTO ))
	Endif
	
	If !( SB1->B1_TIPO $ ("LG|LP|BL") )
		_nPosProd  := aScan(aHeader	 ,{|z| Alltrim(UPPer(z[2])) == "LR_CODGENE" }) 
	    aCols[n,_nPosProd] := cCodGen
		Return .T.      	
	EndIf

	// Pergunta a receita associada e o olho (direito/esquerdo) que o produto se refere
	ValidPerg('LJCKPR')
	If !Pergunte('LJCKPR',.T.) 
		Otcm2LaCol( n ) //Usado para zerar o aCols
   		Return .F.
	EndIf

	cReceita := MV_PAR01
	cVarOlho := If(MV_PAR02 == 1,'D','E')

	DbSelectarea("LF4")
	DbSetOrder(1) // Numero Orcamento
	If !DbSeek(xFilial("LF4")+cReceita)
		MsgStop(STR0001,STR0002) //'Receita escolhida nao foi encontrada. Nao e possivel continuar !'###'Receita Invalida'
		lRet := .F.
	Else
		cReceita  := LF4->LF4_RECEIT
		cGrRecEsf := 'LF4->LF4_LO' + cVarOlho + 'ESFE'
		cGrRecCil := 'LF4->LF4_LO' + cVarOlho + 'CILI'
		nGrRecEsf := &cGrRecEsf.
		nGrRecCil := &cGrRecCil.
		nAdicao   := LF4->LF4_ADICAO	
		//Em alguns casos o paciente somente usa oculos para perto
		//e na receita somente sao informados os dados para perto
		If LF4->LF4_LOEESF == 0 .AND. LF4->LF4_LODESF == 0 .AND. LF4->LF4_LOECIL == 0 .AND. LF4->LF4_LODCIL == 0 .AND. nAdicao == 0
			cGrRecEsf := 'LF4->LF4_PO' + cVarOlho + 'ESFE'
			cGrRecCil := 'LF4->LF4_PO' + cVarOlho + 'CILI'
			nGrRecEsf := &cGrRecEsf.
			nGrRecCil := &cGrRecCil.
		Endif
	Endif
EndIf	

// Procura Receita em LF4, pede confirmacao do grau para a lente procurada e armazena
// a DIOPTRIA em variaveis
If lRet
	// Verifica qual o deposito que fornece para a loja que esta executando a venda,
	// analisando os parametros mv_dlloj01 e mv_dlloj02 ('dep padrao').
	cDepPad := T_GetDepPad(SM0->M0_CODFIL)
	If Empty(cDepPad)
		lRet := .F.
	Endif
	
	// Verifica lentes prontas que atendam receita (grau) no SB1
	aLentesL := {}
	aLentesA := {}
Endif	
If lRet

	lTransposicao := .F.

	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณFORMULA DA TRANSPOSICAO                              ณ
	//ณ                                                     ณ
	//ณSE O ESFERICO E O CILINDRICO FOR POSITIVO OU         ณ
	//ณO ESFERICO FOR NEGATIVO E CILINDRICO FOR POSITIVO    ณ
	//ณO SISTEMA AUTOMATICAMENTE DEVERA REALIZAR A          ณ
	//ณTRANSPOSICAO QUE CONSISTE NA SEGUINTE FORMULA:       ณ
	//ณ                                                     ณ
	//ณESFERICO = ESFERICO + CILINDRICO                     ณ
	//ณCILINDRICO = CILINDRICO * (-1) (PASSAR PARA NEGATIVO)ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	If nGrRecEsf >= 0 .AND. nGrRecCil > 0
		nGrRecEsf := nGrRecEsf + nGrRecCil
		nGrRecCil := nGrRecCil * (-1)
		lTransposicao := .T.
	ElseIf nGrRecEsf < 0 .AND. nGrRecCil > 0
		nGrRecEsf := nGrRecEsf + nGrRecCil
		nGrRecCil := nGrRecCil * (-1)
		lTransposicao := .T.
	EndIf
    
    If SB1->B1_TIPO == "LG"
		DbSelectArea("SB1")
		DbOrderNickname("SB1OTC3") // Cod Generico + Tipo + Codigo
		If !SB1->(DbSeek(xFilial('SB1')+cCodGen+'LP'))
			//essa condicao serve para nao mostrar a mensagem duas vezes, ja que
			//pode ser calculada a transposicao e passar por aqui novamente
			MsgStop(STR0005+Alltrim(cCodGen)+STR0006,STR0007) //'Nao ha lentes prontas associadas ao codigo '###' no Cadastro de Produtos. Blocos serao analisados !'###'Lentes Prontas nao cadastradas'
			lRet := .F.
		Else
			#IFDEF TOP
				cQuery := "SELECT * FROM "+RetSQLName("SB1")+" WHERE "
				cQuery += "B1_FILIAL = '"+xFilial("SB1")+"' AND "
				cQuery += "B1_GRAUESF = "+STR(nGrRecEsf,6,2)+" AND "
				cQuery += "B1_GRAUCIL = "+STR(nGrRecCil,6,2)+" AND "
				cQuery += "B1_TIPO    = 'LP' AND "
				cQuery += "B1_CDGENER = '"+cCodGen+"' AND "
				cQuery += "D_E_L_E_T_ = ' ' "
				cQuery += "ORDER BY "+SQLOrder( SB1->( IndexKey() ))
				
				cQuery := ChangeQuery( cQuery )
				cAliasSB1 := GetNextAlias()
				
				dbUseArea( .T., "TOPCONN", TcGenQry( ,,cQuery ), cAliasSB1, .F., .T. )
				
				aEval(SB1->( dbStruct() ), {|x| If(x[2] <> "C", TcSetField(cAliasSB1,x[1],x[2],x[3],x[4]),Nil)})
			#ENDIF
		
			While !(cAliasSB1)->(EOF()) .AND. (cAliasSB1)->B1_CDGENER+(cAliasSB1)->B1_TIPO == cCodGen+'LP' .AND. xFilial("SB1") == (cAliasSB1)->B1_FILIAL
				// Testa se Grau da lente cadastrado no B1 eh igual ao da Receita
				// Procura Quantidades disponiveis em SB2
				If STR((cAliasSB1)->B1_GRAUESF,6,2) == STR(nGrRecEsf,6,2) .AND. ;
					STR((cAliasSB1)->B1_GRAUCIL,6,2) == STR(nGrRecCil,6,2)
					If nAdicao > 0 .AND. STR((cAliasSB1)->B1_ADICAO ,6,2) <> STR(nAdicao,6,2)
						(cAliasSB1)->(DbSkip())
					ElseIf !EMPTY((cAliasSB1)->B1_OLHO) .AND. (cAliasSB1)->B1_OLHO <> cVarOlho
						(cAliasSB1)->(DbSkip())
					Else
						SB2->(DbSetOrder(1)) // Filial + Codigo + Local
						SX2->( dbSetOrder( 1 ) )
						SX2->( DbSeek( "SB2" ))
						cFilSB2 := cDepPad
						If SX2->X2_MODO == "C"
							cFilSB2 := xFilial("SB2")
						EndIf	
						If SB2->(DbSeek( cFilSB2 + (cAliasSB1)->B1_COD + SB1->B1_LOCPAD ))
							While !SB2->(EOF()) .AND. (cAliasSB1)->B1_COD == SB2->B2_COD .AND. SB2->B2_FILIAL == cFilSB2
								//'C๓digo           Descri็ใo                                Refer๊ncia           Local          Atual         Reservado        Disponํvel'
								//'999999999999999 AAAAAAAAAAAAAAAAAAAAAAAAAAAAAA AAAAAAAAAAAAAAAAAAAA 99    99999999999999    99999999999999    99999999999999
								//Ponto de entrada especifo para customizar a selecao da lente
								If ExistBlock("OTCPE03")
									If xRet  := ExecBlock("OTCPE03",.F.,.F.,{"SB2"})
									   If ValType(xRet) == "L"
									       If !xRet
										      dbSkip()
										      Loop
										   EndIf   
									   EndIf   
									EndIf
								EndIf
								AADD(aLentesL,{PadR((cAliasSB1)->B1_COD,TamSX3("B1_COD")[1]),PadR((cAliasSB1)->B1_DESC,TamSX3("B1_DESC")[1]),PadR((cAliasSB1)->B1_REFER,TamSX3("B1_REFER")[1]),SB2->B2_LOCAL,STR(SB2->B2_QATU,14,2),STR(SB2->B2_RESERVA,14,2),if(SB2->(EOF()),'          0,00',STR(SB2->B2_QATU-SB2->B2_RESERVA,14,2))})
								AADD(aLentesA,{(cAliasSB1)->B1_COD,(cAliasSB1)->B1_DESC,(cAliasSB1)->B1_REFER,SB2->B2_LOCAL,SB2->B2_QATU,SB2->B2_RESERVA,if(SB2->(EOF()),0.00,SB2->B2_QATU-SB2->B2_RESERVA)})
								SB2->(DbSkip())
							End
						Else
							lAdicLente    := .T.
							//Ponto de entrada especifo para customizar a selecao da lente
							If ExistBlock("OTCPE03")
								lAdicLente := ExecBlock("OTCPE03",.F.,.F.,{"SB1"})
							EndIf
							If lAdicLente
								AADD(aLentesL,{PadR((cAliasSB1)->B1_COD,TamSX3("B1_COD")[1]),PadR((cAliasSB1)->B1_DESC,TamSX3("B1_DESC")[1]),PadR((cAliasSB1)->B1_REFER,TamSX3("B1_REFER")[1]),(cAliasSB1)->B1_LOCPAD,'          0,00', '          0,00' , '          0,00'})
								AADD(aLentesA,{(cAliasSB1)->B1_COD,(cAliasSB1)->B1_DESC,(cAliasSB1)->B1_REFER,(cAliasSB1)->B1_LOCPAD,0.00,0.00,0.00})
							EndIf
						Endif
					Endif
				Endif
				(cAliasSB1)->(DbSkip())
			End
			
			#IFDEF TOP
				If Select( cAliasSB1 ) > 0
					(cAliasSB1)->( dbCloseArea() )
					dbSelectArea("SB1")
				EndIf
			#ENDIF
			
			If Len(aLentesL) == 0
				//essa condicao serve para nao mostrar a mensagem duas vezes, ja que
				//pode ser calculada a transposicao e passar por aqui novamente
				MsgStop(STR0008,STR0009) //'Nao ha lentes prontas que atendam o Grau solicitado. Blocos serao analisados !'###'Lentes Prontas nao atendem Dioptria'
				lRet := .F.
			Else
				// Mostra Lentes Prontas que atendem receita e chama rotina de browse para selecao
				cProdSel := ''
				
				If !SelLenBlo('L',.F.)
					MsgStop(STR0010,STR0011) //'Nao foi possํvel selecionar uma lente pronta. Blocos serao analisados !'###'Lente Pronta nao selecionada'
					lRet := .F.
				Else
					If EMPTY(cProdSel)
						MsgStop(STR0012,STR0011) //'Nao foi selecionada uma lente pronta. Blocos serao analisados !'###'Lente Pronta nao selecionada'
						lRet := .F.
					Else
						// Busca de Lente Pronta Ok - Produto Especifico encontrado
						// Atualizar colunas do Acols relacionadas
						lRet := .T.
					Endif
				Endif
			Endif
		Endif
		If !lRet
			// Se Lente nao foi selecionada, procura blocos que atendam receita em LF3
			If !SB1->(DbSeek(xFilial('SB1')+cCodGen+'BL'))
				//essa condicao serve para nao mostrar a mensagem duas vezes, ja que
				//pode ser calculada a transposicao e passar por aqui novamente
				MsgStop(STR0013,STR0014) //'Nao ha Blocos que atendam o Grau solicitado !'###'Blocos nao atendem Dioptria'
				lRet := .F.
			Else
			
				#IFDEF TOP
					cQuery := "SELECT * FROM "+RetSQLName("SB1")+" WHERE "
					cQuery += "B1_FILIAL = '" + xFilial("SB1") + "' AND "
					cQuery += "B1_ADICAO = " + STR(nAdicao,6,2) + " AND "
					cQuery += "B1_TIPO    = 'BL' AND "
					cQuery += "B1_CDGENER = '"+cCodGen+"' AND "
					cQuery += "D_E_L_E_T_ = ' ' "
					cQuery += "ORDER BY "+SQLOrder( SB1->( IndexKey() ))
					
					cQuery := ChangeQuery( cQuery )
					cAliasSB1 := GetNextAlias()
					
					dbUseArea( .T., "TOPCONN", TcGenQry( ,,cQuery ), cAliasSB1, .F., .T. )
					
					aEval(SB1->( dbStruct() ), {|x| If(x[2] <> "C", TcSetField(cAliasSB1,x[1],x[2],x[3],x[4]),Nil)})
				#ENDIF
			
				aBlocosL := {}
				aBlocosA := {}
				While !(cAliasSB1)->(EOF()) .AND. (cAliasSB1)->B1_CDGENER+(cAliasSB1)->B1_TIPO == cCodGen+'BL' .AND. (cAliasSB1)->B1_FILIAL == xFilial("SB1")
					// Busca bloco no LF3 e verifica se grau eh atendido pela especificacao do Bloco
					// Procura Quantidades disponiveis em SB2
					If !EMPTY((cAliasSB1)->B1_OLHO) .AND. (cAliasSB1)->B1_OLHO <> cVarOlho
						(cAliasSB1)->(DbSkip())
					ElseIF LF3->(DbSeek(xFilial('LF3')+(cAliasSB1)->B1_COD))
						While LF3->LF3_PRODUT == (cAliasSB1)->B1_COD .AND. LF3->LF3_FILIAL == xFilial("LF3")
							//Esse While foi criado para que seja procurado em todos os blocos
							//cadastrados uma dioptria que se encaixe na condicao abaixo
							If nGrRecEsf >= LF3->LF3_ESFMIN .AND. nGrRecEsf <= LF3->LF3_ESFMAX .AND. ;
								nGrRecCil >= LF3->LF3_CILMIN .AND. nGrRecCil <= LF3->LF3_CILMAX .AND. ;
								nAdicao >= LF3->LF3_ADIMIN .AND. nAdicao <= LF3->LF3_ADIMAX  //Verifica se esta dentro dos parametros
								SB2->(DbSetOrder(1)) // Filial + Codigo + Local
								SX2->( dbSetOrder( 1 ) )
								SX2->( DbSeek( "SB2" ))
								cFilSB2 := cDepPad
								If SX2->X2_MODO == "C"
									cFilSB2 := xFilial("SB2")
								EndIf	
								If SB2->(DbSeek(cFilSB2+(cAliasSB1)->B1_COD))
									While !SB2->(EOF()) .AND. LF3->LF3_PRODUT == SB2->B2_COD .AND. SB2->B2_FILIAL == cFilSB2
										//Ponto de entrada especifo para customizar a selecao da lente
										If ExistBlock("OTCPE03")
											If !ExecBlock("OTCPE03",.F.,.F.,{"SB2"})
												dbSkip()
												Loop
											EndIf
										EndIf
			
										AADD(aBlocosL,{PadR((cAliasSB1)->B1_COD,TamSX3("B1_COD")[1]),PadR((cAliasSB1)->B1_DESC,TamSX3("B1_DESC")[1]),PadR((cAliasSB1)->B1_REFER,TamSX3("B1_REFER")[1]),SB2->B2_LOCAL,STR(SB2->B2_QATU,14,2),STR(SB2->B2_RESERVA,14,2),if(SB2->(EOF()),'          0,00',STR(SB2->B2_QATU-SB2->B2_RESERVA,14,2))})
										AADD(aBlocosA,{(cAliasSB1)->B1_COD,(cAliasSB1)->B1_DESC,(cAliasSB1)->B1_REFER,SB2->B2_LOCAL,SB2->B2_QATU,SB2->B2_RESERVA,if(SB2->(EOF()),0.00,SB2->B2_QATU-SB2->B2_RESERVA)}) 
										SB2->(DbSkip())
									End
								Else
									lAdicLente    := .T.
									//Ponto de entrada especifo para customizar a selecao da lente
									If ExistBlock("OTCPE03")
										lAdicLente := ExecBlock("OTCPE03",.F.,.F.,,{"SB1"})
									EndIf
									If lAdicLente
										AADD(aBlocosL,{PadR((cAliasSB1)->B1_COD,TamSX3("B1_COD")[1]),PadR((cAliasSB1)->B1_DESC,TamSX3("B1_DESC")[1]),PadR((cAliasSB1)->B1_REFER,TamSX3("B1_REFER")[1]),(cAliasSB1)->B1_LOCPAD,'          0,00','          0,00','          0,00'})
										AADD(aBlocosA,{(cAliasSB1)->B1_COD,(cAliasSB1)->B1_DESC,(cAliasSB1)->B1_REFER,(cAliasSB1)->B1_LOCPAD,0.00,0.00,0.00})
									EndIf
								Endif
							Endif
							LF3->(DbSkip())
						End
						(cAliasSB1)->(DbSkip())
					Else
						(cAliasSB1)->(DbSkip())
					Endif
				End
				
				#IFDEF TOP
					If Select( cAliasSB1 ) > 0
						(cAliasSB1)->( dbCloseArea() )
						DbSelectArea("SB1")
					EndIf
				#ENDIF
				
				If LEN(aBlocosL) == 0
					//essa condicao serve para nao mostrar a mensagem duas vezes, ja que
					//pode ser calculada a transposicao e passar por aqui novamente
					MsgStop(STR0013,STR0014) //'Nao ha Blocos que atendam o Grau solicitado !'###'Blocos nao atendem Dioptria'
	                lRet := .F.
				Else
					// Mostra Blocos que atendem receita e chama rotina de browse para selecao
					cProdSel := ''
					If Len(aLentesL) == 0
						SelLenBlo('B',.T.) // .T. = Permite selecao lente com estoque zerado
					Else
						SelLenBlo('B',.F.) // .F. = Nao Permite selecao lente com estoque zerado
					Endif
					
					If Empty(cProdSel)
						MsgStop(STR0015,STR0016) //'Nao foi selecionado um bloco de lente. !'###'Bloco nao selecionado'
						lRet := .F.
					Else
						lRet := .T.					
					Endif
				Endif
			Endif
		Endif
	Else        
		_nPosOlho	:= aScan(aHeader	,{|z| Alltrim(UPPer(z[2])) == "LR_OLHO"    })
		_nPosProd  	:= aScan(aHeader	,{|z| Alltrim(UPPer(z[2])) == "LR_CODGENE" })
		_nPosRece	:= aScan(aHeader	,{|z| Alltrim(Upper(z[2])) == "LR_RECEITA" })
		aCols[n,_nPosOlho] := cVarOlho
        aCols[n,_nPosProd] := cCodGen
        aCols[n,_nPosRece] := cReceita
	Endif
Endif
 
RestArea(aArea)

Return lRet
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณSelLenBlo บAutor  ณMicrosiga           บ Data ณ  04/07/06   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณBrowse e selecao de lentes prontas e blocos                 บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Template Opticas                                           บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function SelLenBlo( cTpSel, lBxSem )

Private oJanSelPro

oSelIte  := NIL
nSelIte  := 0
aSelIte  := If(cTpSel == 'L', ACLONE(aLentesL) , ACLONE(aBlocosL) )
cTitSel  := If(cTpSel == 'L', STR0017 , STR0018 ) //'Lentes Prontas'###'Blocos (Bases)'

DEFINE MSDIALOG oJanSelPro TITLE STR0019 + cTitSel FROM 200,001 TO 610,700 OF oMainWnd PIXEL

IW_SAY(05,010,STR0020+Alltrim(cCodGen)+' - '+cNomGen) //'Produto Digitado : '
IW_SAY(20,010,STR0021+LF4->LF4_RECEIT+' / '+IF(cVarOlho=='D',STR0022,STR0023)) //'Numero da Receita: '###'OLHO DIREITO'###'OLHO ESQUERDO'
IW_SAY(05,240,STR0024+ALLTRIM(STR(nGrRecEsf,6,2))+STR0025+ALLTRIM(STR(nGrRecCil,6,2))) //'Dioptria: ESF '###' ; CIL '
IW_SAY(20,240,STR0026+ALLTRIM(STR(nAdicao,6,2))) //'Adicao: '

oDelIte := TLISTBOX():New(45,10, {|ExpN1| If(PCount() > 0,nSelIte := ExpN1,nSelIte) } ,aSelIte,320,120,,,,,,.T.,,,,,,,,,,.F.)

@ 045, 10 LISTBOX oDelIte FIELDS HEADER "C๓digo","Descri็ใo","Local","Atual","Reservado","Disponํvel","Refer๊ncia" SIZE 320, 120 OF oJanSelPro PIXEL //FONT oFont
oDelIte:SetArray( aSelIte )
oDelIte:bLdbLClick := {|| CkProSel(cTpSel,lBxSem) }
oDelIte:bLine      := {||{AllTrim(aSelIte[oDelIte:nAt,1]),aSelIte[oDelIte:nAt,2],AllTrim(aSelIte[oDelIte:nAt,4]),AllTrim(aSelIte[oDelIte:nAt,5]),AllTrim(aSelIte[oDelIte:nAt,6]),AllTrim(aSelIte[oDelIte:nAt,7]),AllTrim(aSelIte[oDelIte:nAt,3]) }}

DEFINE SBUTTON FROM 180,240 TYPE 01 ACTION (CkProSel(cTpSel,lBxSem)) ENABLE OF oJanSelPro
DEFINE SBUTTON FROM 180,290 TYPE 02 ACTION (oJanSelPro:End()) ENABLE OF oJanSelPro

ACTIVATE MSDIALOG oJanSelPro CENTERED

Return .T.
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณCkProSel  บAutor  ณMicrosiga           บ Data ณ  04/07/06   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณValida produto selecionado                                  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Template Opticas                                           บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function CkProSel( cTpSel, lBxSem )
Local nInd 		:= oDelIte:nAt
Local _nPosRece := 0
Local _nPosGene := 0
Local _nPosDesc := 0  
Local cLocalT 	:= ""  

If FunName() $ "LOJA010|LOJA020"
	_nPosRece := aScan(aHeader,{|z| Alltrim(Upper(z[2])) == "L2_RECEITA" })
	_nPosGene := aScan(aHeader,{|z| Alltrim(Upper(z[2])) == "L2_CODGENE" })
	_nPosDesc := aScan(aHeader,{|z| Alltrim(UPPer(z[2])) == "L2_DESCRI2" })
	_nPosLoca := aScan(aHeader,{|z| Alltrim(UPPer(z[2])) == "L2_LOCAL"   })
	_nPosOlho := aScan(aHeader,{|z| Alltrim(UPPer(z[2])) == "L2_OLHO"    })  	
Else
	_nPosRece := aScan(aHeader,{|z| Alltrim(Upper(z[2])) 		== "LR_RECEITA" })
	_nPosGene := aScan(aHeader,{|z| Alltrim(Upper(z[2])) 		== "LR_CODGENE" })
	_nPosDesc := aScan(aHeader   ,{|z| Alltrim(UPPer(z[2])) 	== "LR_DESCRI2" })
	_nPosLoca := aScan(aHeaderDet,{|z| Alltrim(UPPer(z[2]))	== "LR_LOCAL"   })	
	_nPosOlho := aScan(aHeader	 ,{|z| Alltrim(UPPer(z[2])) 	== "LR_OLHO"    }) 
Endif 
If nInd == 0
	MsgStop(STR0028,STR0029) //'Nao foi selecionado Produto para baixa. Posisione sobre a linha do produto desejado antes de confirmar '###'Produto nao foi selecionado'
Else
	If cTpSel == 'L'
		If UPPER(SuperGetmv("MV_ESTNEG")) == "N" // Verifica se permite trabalhar com estoque negativo.
			If empty(aLentesA[nInd,5]) .OR. aLentesA[nInd,5] <= 0  .OR. !lBxSem
				Alert(STR0030,STR0031) //'Produto nao possui disponibilidade de Estoque.'###'Estoque Zerado'
				oJanSelPro:End()
			Else
				cProdSel := aLentesA[nInd,1]
				cLocalT  := aLentesA[nInd,4]
			    If FunName() $ "LOJA010|LOJA020"
					aCols[n,_nPosRece]     := cReceita + ' ' + IF(cVarOlho='D',STR0032,STR0033) //'DIR'###'ESQ'
					aCols[n,_nPosGene]     := cProdSel
					aCols[n,_nPosDesc]     := IIf(Subs(aCols[n,_nPosDesc],1,1) == "#","#","") + Posicione("SB1", 1, xFilial("SB1") + cProdSel, "B1_DESC") // A primeira posi็ใo foi reservada para uso de flag na importa็ใo quando OS baixada
					aCols[n,_nPosLoca]     := cLocalT
					If SuperGetMV("MV_PESQLG")
						aCols[n,_nPosOlho] := cVarOlho
					EndIf
				Else	
					aCols[n,_nPosRece] 		:= cReceita + ' ' + IF(cVarOlho='D',STR0032,STR0033) //'DIR'###'ESQ'
					aCols[n,_nPosGene] 		:= cProdSel
					aCols[n,_nPosDesc]    	:= IIf(Subs(aCols[n,_nPosDesc],1,1) == "#","#","") + Posicione("SB1", 1, xFilial("SB1") + cProdSel, "B1_DESC") // A primeira posi็ใo foi reservada para uso de flag na importa็ใo quando OS baixada
					aColsDet[n,_nPosLoca] 	:= cLocalT
					If SuperGetMV("MV_PESQLG")
						aCols[n,_nPosOlho] := cVarOlho
					EndIf
				Endif			
				Aviso (STR0034, STR0035+cProdSel,{'Ok'}) //'Atencao'###'Sera baixado o produto '
				oJanSelPro:End()
			Endif
		Else
			cProdSel := aLentesA[nInd,1]
			cLocalT  := aLentesA[nInd,4]
            If FunName() $ "LOJA010|LOJA020"
				aCols[n,_nPosRece] 	   := cReceita + ' ' + IF(cVarOlho='D',STR0032,STR0033) //'DIR'###'ESQ'
				aCols[n,_nPosGene] 	   := cProdSel
				aCols[n,_nPosDesc] 	   := IIf(Subs(aCols[n,_nPosDesc],1,1) == "#","#","") + Posicione("SB1", 1, xFilial("SB1") + cProdSel, "B1_DESC") // A primeira posi็ใo foi reservada para uso de flag na importa็ใo quando OS baixada
				aCols[n,_nPosLoca] 	   := cLocalT
				If SuperGetMV("MV_PESQLG")
					aCols[n,_nPosOlho] := cVarOlho
				EndIf
			Else 
				aCols[n,_nPosRece]  	:= cReceita + ' ' + IF(cVarOlho='D',STR0032,STR0033) //'DIR'###'ESQ'
				aCols[n,_nPosGene]  	:= cProdSel
				aCols[n,_nPosDesc]     := IIf(Subs(aCols[n,_nPosDesc],1,1) == "#","#","") + Posicione("SB1", 1, xFilial("SB1") + cProdSel, "B1_DESC") // A primeira posi็ใo foi reservada para uso de flag na importa็ใo quando OS baixada
				aColsDet[n,_nPosLoca]  := cLocalT
				If SuperGetMV("MV_PESQLG")
					aCols[n,_nPosOlho] := cVarOlho
				EndIf
			Endif
			Aviso (STR0034, STR0035+cProdSel,{'Ok'}) //'Atencao'###'Sera baixado o produto '
			oJanSelPro:End()
		Endif
	Else
		If Upper(SuperGetmv("MV_ESTNEG")) == "N" // Verifica se permite trabalhar com estoque negativo.
			If empty(aBlocosA[nInd,5]) .OR. aBlocosA[nInd,5] <= 0  .OR. !lBxSem
				MsgStop(STR0030,STR0031) //'Produto nao possui disponibilidade de Estoque.'###'Estoque Zerado'
				oJanSelPro:End()
			Else
				cProdSel := aBlocosA[nInd,1]
				cLocalT  := aBlocosA[nInd,4]
	            If FunName() $ "LOJA010|LOJA020"
					aCols[n,_nPosRece]     := cReceita + ' ' + IF(cVarOlho='D',STR0032,STR0033) //'DIR'###'ESQ'
					aCols[n,_nPosGene]     := cProdSel
					aCols[n,_nPosDesc] 	   := IIf(Subs(aCols[n,_nPosDesc],1,1) == "#","#","") + Posicione("SB1", 1, xFilial("SB1") + cProdSel, "B1_DESC") // A primeira posi็ใo foi reservada para uso de flag na importa็ใo quando OS baixada
					aCols[n,_nPosLoca] 	   := cLocalT
					If SuperGetMV("MV_PESQLG")
						aCols[n,_nPosOlho] := cVarOlho
					EndIf					
				Else 
					aCols[n,_nPosRece]  	:= cReceita + ' ' + IF(cVarOlho='D',STR0032,STR0033) //'DIR'###'ESQ'
					aCols[n,_nPosGene]  	:= cProdSel
					aCols[n,_nPosDesc]     	:= IIf(Subs(aCols[n,_nPosDesc],1,1) == "#","#","") + Posicione("SB1", 1, xFilial("SB1") + cProdSel, "B1_DESC") // A primeira posi็ใo foi reservada para uso de flag na importa็ใo quando OS baixada
					aColsDet[n,_nPosLoca]  	:= cLocalT
					If SuperGetMV("MV_PESQLG")
						aCols[n,_nPosOlho] := cVarOlho
					EndIf										
				Endif
				Aviso (STR0034, STR0035+cProdSel,{'Ok'}) //'Atencao'###'Sera baixado o produto '
				oJanSelPro:End()
			Endif
		Else
			cProdSel := aBlocosA[nInd,1]
			cLocalT  := aBlocosA[nInd,4]
            If FunName() $ "LOJA010|LOJA020"
				aCols[n,_nPosRece] := cReceita + ' ' + IF(cVarOlho='D',STR0032,STR0033) //'DIR'###'ESQ'
				aCols[n,_nPosGene] := cProdSel
				aCols[n,_nPosDesc] := IIf(Subs(aCols[n,_nPosDesc],1,1) == "#","#","") + Posicione("SB1", 1, xFilial("SB1") + cProdSel, "B1_DESC") // A primeira posi็ใo foi reservada para uso de flag na importa็ใo quando OS baixada
				aCols[n,_nPosLoca] := cLocalT
				If SuperGetMV("MV_PESQLG")
					aCols[n,_nPosOlho] := cVarOlho
				EndIf					
			Else 
				aCols[n,_nPosRece]  	:= cReceita + ' ' + IF(cVarOlho == 'D',STR0032,STR0033) //'DIR'###'ESQ'
				aCols[n,_nPosGene]  	:= cProdSel
				aCols[n,_nPosDesc]     	:= IIf(Subs(aCols[n,_nPosDesc],1,1) == "#","#","") + Posicione("SB1", 1, xFilial("SB1") + cProdSel, "B1_DESC") // A primeira posi็ใo foi reservada para uso de flag na importa็ใo quando OS baixada
				aColsDet[n,_nPosLoca]  	:= cLocalT
				If SuperGetMV("MV_PESQLG")
					aCols[n,_nPosOlho] := cVarOlho
				EndIf					
			Endif
			Aviso (STR0034, STR0035+cProdSel,{'Ok'}) //'Atencao'###'Sera baixado o produto '
			oJanSelPro:End()
		Endif
	Endif
Endif

Return .T.
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษอออออออออออหออออออออออออหอออออออหอออออออออออออออออออหออออออหออออออออออปฑฑ
ฑฑบ Programa  บ GetDepPad  บ Autor บ FabioXavier       บ Data บ JAN/2002 บฑฑ
ฑฑฬอออออออออออฬออออออออออออสอออออออสอออออออออออออออออออสออออออสออออออออออนฑฑ
ฑฑบ Descricao บ Verifica e retorna deposito de lente padrao              บฑฑ
ฑฑศอออออออออออสออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Template Function GetDepPad( _cFilial )
Local cDepPad := '' // codigo do deposito

If AllTrim(_cFilial) $ SuperGetMv( 'MV_DLLOJ01' )  
	cDepPad := SubStr(PADR(SuperGetMv( 'MV_DLDEP01' ),Len(cFilant)),1,Len(cFilant))
Elseif _cFilial $ SuperGetMv( 'MV_DLLOJ02' )
	cDepPad := SuperGetMv( 'MV_DLDEP02' )
Endif                                   

If Empty(cDepPad)
	MsgStop(STR0036,STR0037) //'Deposito Padrao nao foi definido para esta loja. Nao e possivel prosseguir !'###'Deposito de Lentes/Blocos Invalido'
Endif

Return cDepPad
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษอออออออออออหออออออออออออหอออออออหอออออออออออออออออออหออออออหออออออออออปฑฑ
ฑฑบ Programa  บ GetLocal   บ Autor บ Pricila Premici   บ Data บ NOV/2004 บฑฑ
ฑฑฬอออออออออออฬออออออออออออสอออออออสอออออออออออออออออออสออออออสออออออออออนฑฑ
ฑฑบ Descricao บ Verifica e retorna o local padrao do produto             บฑฑ
ฑฑศอออออออออออสออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Template Function GetLocal()
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Validacao a Autorizacao de Uso de Template                          ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
CHKTEMPLATE("OTC")

Return cLocalT

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณValidPerg บAutor  ณFernando Salvatori  บ Data ณ  06/02/06   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณAdiciona grupo de perguntas para esta rotina                บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Template de Oticas                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function ValidPerg( cPerg )

PutSx1(cPerg,"01","Optometria","Optometria","Optometria","MV_CH1","C",6,0,1,"G","","LF4","","","MV_PAR01","","",""," ","","","","","","","","","","","","")
PutSx1(cPerg,"02","Olho"      ,"Ojo"       ,"Eye"       ,"MV_CH2","N",01,0,1,"C","","","","","MV_PAR02","Direito","Derecho","Right"," ","Esquerdo","Esquierdo","Left","","","","","","","","","")

Return NIL

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณOtcm2LaColบAutor  ณVendas CRM			 บ Data ณ  06/10/11   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณApaga o conteudo do aCols quando a tela de optometria eh    บฑฑ
ฑฑบ          ณ   chamada e cancelada pelo usuario.                        บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณ  nItem - numero do item corrente do aCols				  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Template de Oticas                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function Otcm2LaCol( nItem )    
Local nQtdeItens:= Len(aCols[nItem])
Local nCount	:= 0

Default nItem	:=	1

For nCount := 2 To nQtdeItens
	If ValType(aCols[nItem,nCount]) == "C"
		aCols[nItem,nCount]	:= ""
	ElseIf ValType(aCols[nItem,nCount]) == "N"
		aCols[nItem,nCount]	:= 0	
	ElseIf ValType(aCols[nItem,nCount]) == "L"
		aCols[nItem,nCount]	:= .F.			
	EndIf
Next

Return 