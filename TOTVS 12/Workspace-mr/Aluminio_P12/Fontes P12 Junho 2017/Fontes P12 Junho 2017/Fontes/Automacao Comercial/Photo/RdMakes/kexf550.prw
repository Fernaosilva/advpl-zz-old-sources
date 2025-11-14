#INCLUDE "Rwmake.ch"
#INCLUDE "KEXF550.CH"
/*                                   
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³KEXF550  ºAutor  ³Sergio M. Rodrigues º Data ³  10/01/01   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Ponto de entrada para emissao de NF ou cupom nao fiscal na  º±±
±±º          ³finalizacao da venda rapida ou venda balcao.                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ KRMS                                                       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Alterado ³Priscila Prado   - 19/11/04                                 ³±±
±±³          ³Alteracao: a impressao das vendas poderao ser feitas em fatu³±±
±±³          ³ra ou ticket; checar o combo selecionado e executar o pro-  ³±±
±±³          ³grama correspondente. Contempla Nicaragua.                  ³±±
±±³	Alterado ³Danilo Calil	   - 13/03/06								  ³±±
±±³	         ³Conforme Coord. Fábio Fongaro (KRMS), o parametro MV_KMSGNF ³±±
±±³	         ³pode ter validade para Brasil.							  ³±±
±±³	         ³															  ³±±
±±³	Alterado ³Erik Belluco	   - 13/07/07								  ³±±
±±³	         ³Foi feita validacao para nao aparecer a mensagem de se      ³±±
±±³	         ³deseja imprimir ou cancelar NF para o Brasil - de acordo com³±±
±±³	         ³a legislacao												  ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function KEXF550()

Local cTipoEmissao := GetNewPar("MV_IMPNFVD", "N")   	//Pega o parametro que diz o que emitir
Local lRet         := .F.								//Retorno de funcao
Local cTipoForm    := GetNewPar("MV_TIPFORM","C") 		//Define tipo de impressao C - cupom, F - factura
Local _aArea       := {}								//Area

Private nVias      := GetNewPar("MV_CNUMVIA",1) 	   	//Numero de vias para a Fatura na Venezuela
Private _lMensagem := GetNewPar("MV_KMSGNF",.T.) 		//Verifica se apresenta mensagem confirmando a impressao  ou emite direto
Private _cSeriePE8 := ""  								//Serie usada na busca do modelo no arq. PE8 - Localizacoes

If Alltrim(FunName()) == "LOJA920"
	Private nCheck := 1
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Parametros utilizados:                                                                          ³
//³MV_IMPNFVD: Tipo de emissao (Nada, Cupom ou nota Fiscal                                         ³
//³                                                                                                ³
//³Pega o parametro que diz que tipo de emissao sera' feita no case abaixo. os tipos possíveis são:³
//³N: Nada e' emitido                                                                              ³
//³C: Cupom de venda (nao fiscal)                                                                  ³
//³F: Nota fiscal de serviços/produtos, configurada ou customizada.                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³	Os parametros abaixo nao tem mais funcao no KEXF550, porque serao solicitados para confirmacao   ³
//³    na tela.																						  ³
//³    MV_INFPORT: Porta padrao para emissao da nota fiscal											  ³
//³    MV_INFDRIV: Driver a ser usado para emitir a nf												  ³
//³    MV_MODNFK : Modelo da nf a ser emitida														  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Do Case
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Reemissao de Nota Fiscal  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		Case Alltrim(FunName()) $ "LOJR110|MATA467N"		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Nao reimprime para Guatemala³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If cPaisLoc <> "GUA"
			ReemiteNF()
		Endif
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Nao emite nenhum comprovante³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Case cTipoEmissao == "N" .AND. !(Alltrim(FunName()) $ ("LOJR130"))          

		Return(.T.)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Cupom de venda (orcamento, nao fiscal)³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Case cTipoEmissao == "C" .AND. !(Alltrim(FunName()) $ ("LOJR130"))          
		If MsgYesNo(STR001, STR002)    // Deseja imprimir o cupom de venda ? / "Emissao de Cupom"
			If Alltrim(FunName()) $ "LOJA010|LOJA220|LOJA020|LOJA021"
				_aArea := GetArea()
				DbSelectArea("SX1")
				DbSetOrder(1)
				If MsSeek("ORCAM1")
					While !SX1->(Eof()) .AND. SX1->X1_GRUPO == "ORCAM1"
						RecLock("SX1",.F.)
						X1_CNT01 := SL1->L1_NUM
						MsUnlock()
						SX1->(DbSkip())
					End
				EndIf
				RestArea(_aArea)
			EndIf
			ORCAM()
		EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Nota fiscal customizada/configurada ou Nf para Cupom Fiscal³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Case cTipoEmissao == "F"  .OR. Alltrim(FunName()) $ ("LOJR130")        
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Se for Mexico e Guatemala pode inibir a pergunta³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		IF (cPaisLoc $ "MEX|GUA|BRA" .AND. _lMensagem) .OR. !cPaisLoc $ "MEX|GUA|BRA"
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Mudar a mensagem padrao, por exigencia legal no mexico, onde eh obrigatorio a impressao da NF³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If cPaisLoc <> "MEX" 
				If cPaisLoc == "BRA" .OR. Alltrim(FunName()) $ ("LOJR130")  // Seo pais corrente for BRASIL ou a rotina for loja130 não aparece a mesnsagem
					lRet := .T.
				Else
					lRet := IIf(Alltrim(FunName()) $ ("LOJR130"),.T.,MsgYesNo(IIF(cPaisLoc=="SAL",STR010,STR003), IIF(cPaisLoc=="SAL",STR011,STR004)))    // Deseja emitir a Nota Fiscal ? / Emissao de NF
				EndIf

			Else
				lRet := IIf(Alltrim(FunName()) $ ("LOJR130"),.T.,MsgYesNo(STR009, IIF(cPaisLoc=="SAL",STR011,STR004)))    // Deseja emitir a Nota Fiscal ? / Emissao de NF
			EndIf
		Else
			lRet := .T.                                     

		EndIf
		
		If lRet
			Do Case
				//ÚÄÄÄÄÄÄ¿
				//³Mexico³
				//ÀÄÄÄÄÄÄÙ
				Case cPaisLoc == "MEX" .AND. Alltrim(FunName()) <> "LOJR130"             
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Funcao para emitir cupom nao fiscal para Mexico³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					EmiteCupom()
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Venezuela/Nicaragua³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				Case cPaisLoc $ "VEN|NIC"      
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Imprime Cupom³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If AllTrim(Upper(cTipoForm)) == "C"             
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Emite cupom sem quebra pelo SL2 atraves do KEXR620³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						EmiteCupom()          
					Else                     
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Imprime Fatura³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Emite Fatura pelo SD2 atraves do KEXR600³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						EmiteNF()             
					EndIf
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Brasil ou Guatemala³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				Case (cPaisLoc == "BRA" .OR. cPaisLoc=="GUA")    
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Para permitir que os clientes do Brasil possam usar o EmiteCupom, pois³
					//³Existem clientes que desejam emitir cupom nao fiscal                  ³
					//³                                                                      ³
					//³Para isso o parametro MV_IMPNFVD estara como "N"                      ³
					//³e a variavel "nCheck" que guarda o valor da opcao "Cupom Controle"    ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If Alltrim(FunName()) <> "LOJR130"
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Cupom controle³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						IF nCheck == 3 
							EmiteCupom()
						ELSE
							EmiteNF()
						ENDIF
					Else
						EmiteNF()
					Endif
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Chile                ³
				//³Funcao para emitir NF³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				OtherWise            
					EmiteNF()       
			EndCase
		Else
		   SetPgEject(.F.)    
		EndIf
EndCase

Return(.t.)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿ ±±
±±³Fun‡„o	 ³ EmiteNF    ³ Autor ³ Almeida               ³ Data ³ 15/03/00 ³ ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´ ±±
±±³Descri‡„o ³ Emissao de Nota Fiscal na Venda Rapida, Venda Balcao e NF    ³ ±±
±±³			 ³ de Cupom Fiscal.												³ ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´ ±±
±±³                         ATUALIZACOES SOFRIDAS                           ³ ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´ ±±
±±³ Analista ³ Data   ³ BOPS ³          Motivo da Alteracao        	     	³ ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´ ±±
±±³Danilo    ³09/05/06³098302³Incluido o pais Chile para quando trabalhar 	³ ±±
±±³			 ³		  ³      ³com o conceito do parametro MV_KCLICUP		³ ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´ ±±
±±³ Uso		 ³ Kodak    	              									³ ±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function EmiteNF()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Portanto devo estar ponteirado em SL1 para poder gerar todas as NF       ³
//³envolvidas no Processo.                                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local   aArea    := GetArea()														//GetArea
Local   aAreaSL1 := SL1->(GetArea())												//Area SL1
Local   aAreaSL2 := SL2->(GetArea())												//Area SL2
Local   aAreaSF2 := SF2->(GetArea())												//Area SF2
Local   aAreaSD2 := SD2->(GetArea())												//Area SD2
Local   yn       := 0																//Controle de For
Local   cCliNota := SL1->L1_CLIENTE,cLojNota := SL1->L1_LOJA						//Cliente Nota
Local   cSer     := SL1->L1_SERIE,cDoc := SL1->L1_DOC,cOrcamen := SL1->L1_NUM		//Serie Nota
Local   cNota    := CriaVar("F2_DOC")												//Space(6)
Local   cClientePad  := SuperGetMV("MV_CLIPAD")+SuperGetMv("MV_LOJAPAD")  			//Codigo do cliente padrao
Local   aDadosCli := {}																//Array dados do cliente
Local   nContVias																	//Quantidades de vias
Local 	nAntVias																	//Quantidades de vias
Local   lSaiMat  := If(Alltrim(FunName())$"LOJA920",.T.,.F.) 						//Verifica se foi chamado pela
Local   lFoundNF := .F.                                                     		//Rotina de Saida de Materiais
Local   lDigDados := .F.  															//Determina se deve permitir os dados do cliente na impressao do documento
Local   lKCliCup  := SuperGetMV("MV_KCLICUP",,"N")  								//Conteudo do parametro MV_KCLICUP

Private MV_PAR01 := CriaVar("F2_DOC")       										//Da NF
Private MV_PAR02 := Criavar("F2_DOC")       										//Ate NF
Private MV_PAR03 := Criavar("F2_SERIE")     										//Serie
Private MV_PAR04 := 2																//Nf entrada/saida
Private MV_PAR05 := 2                 												//Pergunta dados do cliente
Private MV_PAR06 := 1                 												//Servico/Envelopes
Private aNota    := {}																//Dados da Nota
Private aConfImp := {}																//Confirma impressao
Private lRetorno  := .t.															//Retorno da variavel
Private lSaida    := .t.															//Saida

Private m_pag     := 1																//Pagina
Private li        := 80																//Linhas
Private nOrdem    := 0																//Ordem
Private tamanho   := "G"															//Tamanho
Private limite    := 220															//Limite
Private cArquivo  := "SF2" 															//SF2
Private titulo    := PadC(OemToAnsi(IIF(cPaisLoc=="SAL",STR012,STR007)),74)		//"Nota Fiscal"
Private cDesc1    := PadC(OemToAnsi(IIF(cPaisLoc=="SAL",STR013,STR008)),74)		//"Este programa ira emitir a Nota Fiscal de Entrada/Saida"
Private cDesc2    := ""																//Descricao 2
Private cDesc3    := ""																//Descricao 3
Private wnrel     := "KEXR600"														//KEXR600
Private aReturn   := {}																//Retorno com informacoes
Private nLastKey  := 0                                                            	//LastKey
Private cPerg     := "KEX600"														//Grupo de Perguntas

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Gera uma matriz com todas as Notas Fiscais³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If lSaiMat // Saida de Materiais

	While .T.
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Posiciona no SD2³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	   DbSelectArea("SD2")

	   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	   //³  DbSetOrder(12)	 Filial + D2_SERIE + D2_DOC + D2_ITEM³
	   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	   DbOrderNickName("KEXSD24")
	   MsSeek(SF2->F2_FILIAL+SF2->F2_SERIE+SF2->F2_DOC)
	   While !Eof() .AND. 	SD2->D2_FILIAL == SF2->F2_FILIAL .AND. ;
		     SD2->D2_SERIE == SF2->F2_SERIE .AND. ;
			 SD2->D2_DOC == SF2->F2_DOC
			 
		   If cPaisLoc != "BRA"
		      If SD2->D2_TIPODOC != "01"  //Filtro para NF de vendas
			     DbSkip()
				 Loop
			  EndIf
		   EndIf

		   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		   //³Gera uma matriz com todas as notas fiscais, quando o numero de itens     ³
		   //³ultrapassar o conteudo do paramete MV_NUMITEN									 ³
		   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		   nNota := Ascan(aNota, { |x| x[1] = SD2->D2_DOC+SD2->D2_SERIE+SD2->D2_CLIENTE+SD2->D2_LOJA } )
		   If !nNota > 0
			   Aadd(aNota, {SD2->D2_DOC+SD2->D2_SERIE+SD2->D2_CLIENTE+SD2->D2_LOJA,SD2->D2_DOC,SD2->D2_SERIE,SD2->D2_CLIENTE,SD2->D2_LOJA} )
		   EndIf
		   DbSkip()
	   End   
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Marcelo Luis Hruschka em 15/01³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	   If Empty(SF2->F2_NEXTDOC)
	      Exit
	   Else
	      _cProxDoc := SF2->F2_NEXTDOC + SF2->F2_SERIE
	      DbSelectArea("SF2")
	      DbSetOrder(1)               
	      If !MsSeek(xFilial("SF2")+_cProxDoc)
	         Exit
	      Endif   
	   Endif   
	End   

Else
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Posiciona no SL2³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DbselectArea("SL2")
	DbSetOrder(1)
	If MsSeek(xFilial("SL2")+SL1->L1_NUM)
	
		While !Eof() .AND. SL2->L2_FILIAL == xFilial("SL2") .AND. SL2->L2_NUM == cOrcamen
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Posiciona no SD2³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		
			DbSelectArea("SD2")
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³DbSetOrder(12)		 Filial + D2_SERIE + D2_DOC + D2_ITEM ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			DbOrderNickName("KEXSD24")
			If MsSeek(xFilial("SD2")+SL2->L2_SERIE+SL2->L2_DOC)
			
				While !Eof() .AND. 	SD2->D2_FILIAL == xFilial("SD2") .AND. SD2->D2_SERIE == SL2->L2_SERIE .AND. ;
			  						SD2->D2_DOC == SL2->L2_DOC
				    
				    If cPaisLoc != "BRA"
				       If SD2->D2_TIPODOC != "01"  //Filtro para NF de vendas
				          DbSkip()
				          Loop
				       EndIf
				    EndIf
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Gera uma matriz com todas as notas fiscais, quando o numero de itens     ³
					//³ultrapassar o conteudo do paramete MV_NUMITEN									 ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					DbSelectArea("SF2")
					DbSetOrder(1)	
					If MsSeek(xFilial("SF2")+SD2->D2_DOC+SD2->D2_SERIE+SD2->D2_CLIENTE+SD2->D2_LOJA)
					    If cPaisLoc != "BRA"
					       lFoundNF  := .F.
					       While !Eof() .AND. xFilial("SF2") == SF2->F2_FILIAL .AND.;
					             SD2->D2_DOC+SD2->D2_SERIE+SD2->D2_CLIENTE+SD2->D2_LOJA == ;
					             SF2->F2_DOC+SF2->F2_SERIE+SF2->F2_CLIENTE+SF2->F2_LOJA .AND.;
					             !lFoundNF
					             
					             If SF2->F2_TIPODOC != "01"  //Filtro para NF de vendas
				                    DbSkip()
				                    Loop
				                 EndIf 
				                 
				                 lFoundNF  := .T.
					       End      
					    EndIf
					    
						nNota := Ascan(aNota, { |x| x[1] = SD2->D2_DOC+SD2->D2_SERIE+SD2->D2_CLIENTE+SD2->D2_LOJA } )
						If !nNota > 0
							Aadd(aNota, {SD2->D2_DOC+SD2->D2_SERIE+SD2->D2_CLIENTE+SD2->D2_LOJA,SD2->D2_DOC,SD2->D2_SERIE,SD2->D2_CLIENTE,SD2->D2_LOJA} )
						EndIf
					EndIf
				
					DbSelectArea("SD2")
					DbSkip()
				End
			EndIf
		
			DbSelectArea("SL2")
			DbSkip()
		End
	Endif
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Parametro MV_KCLICUP:     ³
//³T - todos os clientes     ³
//³P - apenas cliente padrao ³
//³N - nao pergunta          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
lDigDados := .F.
If lKCliCup == "T"
   lDigDados  := .T.
ElseIf lKCliCup == "P"
   lDigDados  := SA1->A1_COD+SA1->A1_LOJA == cClientePad
Endif
If cPaisLoc == "GUA"
   lDigDados  := SA1->A1_COD+SA1->A1_LOJA == cClientePad
EndIf
	
lSaida:= .F.
For yn := 1 to len(aNota)
	
	DbSelectArea("SF2")
	DbSetOrder(1)
	MsSeek(xFilial("SF2")+aNota[yn,1])
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Esta etapa do programa somente e executada quando ³
	//³ o usuario entra pela primeira vez ou quando ocorre³
	//³ um erro na rotina de impressao.                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	if !lSaida
		aConfImp  := {}
		lRetorno  := .t.
		lSaida    := .t.
		
		_cSeriePE8  := aNota[yn,3]
		
		aConfImp := ConfImpres()   
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³aConfImp[1] - Drive da Impressora                ³
		//³aConfImp[2] - Porta da Impressora                ³
		//³aConfImp[3] - Arquivo configurador de Nota Fiscal³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If Len(aConfImp)=0            //Ocorreu erro
			Return
		Endif
		
		
		IF !FILE(aConfImp[1,3])
			Help(" ",1,"NOARQPAR")
			Return (.F.)
		endIf
		
      If  !(Alltrim(FunName())$("LOJR130"))   // Nao executa em disco
  	   	aReturn := { "", 1, "" , 2, 3, aConfImp[1,2] , "",IndexOrd() }
  	   	set printer off
	   	SetPrint(Alias(),"","","",,,,.F.,,,,,,,aConfImp[1,1],.T.,,aConfImp[1,2])
      Endif
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³   aReturn := { "", 1, "" , 2, 2, aConfImp[1,2] , "",IndexOrd() }          ³
		//³   WNRel := SetPrint(cArquivo,wnrel,cPerg,@Titulo,cDesc1,cDesc2,cDesc3,.F.)³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If nLastKey == 27
			Return(.f.)
		Endif
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Abre uma janela caso o cliente for igual ao parametro  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aDadosCli := {}
		
		If Alltrim(FunName()) $ ("LOJR130") .OR. (cPaisLoc == "SAL" .AND. (Type("lCredFisc")#"L" .OR. (Type("lCredFisc")=="L" .AND. !lCredFisc)));
		   .OR. cPaisLoc == "GUA" .OR. cPaisLoc == "CHI"
			If lDigDados
				aDadosCli := TelaDados()
		       //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		       //³ Grava o nome do cliente no SF2 caso for Guatemala.     ³
		       //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
               If cPaisLoc == "GUA"
				  RecLock("SF2",.F.)
                  If !Empty(aDadosCli[1][1])
                     SF2->F2_KNOMCLI := STRTRAN(aDadosCli[1][1],"'")
                  Else
                     RecLock("SF2",.F.)						
                     SF2->F2_KNOMCLI := SA1->A1_NOME
                  Endif
			      msUnlock()
               Endif
			Endif
		EndIf
		
	endif
	
	MV_PAR01 := aNota[yn,2]
	MV_PAR02 := aNota[yn,2]
	MV_PAR03 := aNota[yn,3]
	
	If Alltrim(FunName()) $ ("LOJR130") // Nota Fiscal soGetMV("MV_CLIPAD")GetMV("MV_CLIPAD")GetMV("MV_CLIPAD")GetMV("MV_CLIPAD")bre Cupom
	   cNota := Right(SF2->F2_NFCUPOM,TamSX3("F2_DOC")[1])
	Else
		cNota := SF2->F2_DOC
	EndIf

/*	RETIRADO PORQUE NAO ESTAVA CONSEGUINDO IMPRIMIR DIRETAMENTE NA PORTA, SOMENTE NA 609
    If  !(Alltrim(FunName())$("LOJR130"))   // Nao executa em disco
      	SetDefault(aReturn,cArquivo)
  	 Endif
*/
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica posicionamento da impressora                    ³
	//³ VerImp()                                              ³
	//³ Inicia Impressao da Nota Fiscal                         ³
	//³ Caso tudo algum erro tenha ocorrido retorna lsaida = .f.³
	//³ Dados do Cliente                                        ³
	//³ Modelo da NF                                            ³
	//³ Alias do SF2 Temporario                                 ³
	//³ Alias do SD2 Temporario                                 ³
	//³ Indica se ira utilizar o SD2 padrao para posicionar     ³
	//³ Esta funcao esta no KEXR600                             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	RptStatus({|| lSaida:=NFSaida(cNota,aDadosCli,aConfImp[1,3],"TSF2","TSD2",.T.)})
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³O processo abaixo serve para impressao do cupom em varias vias para a Venezuela³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   If cPaisLoc == "VEN"	//Venezuela
		If nVias > 1
		   nAntVias := nVias   //Guarda quantidade de vias que devem ser impressas
			nVias    := nVias - 1   //Desconta uma via ja impressa na funcao RptStatus() anterior
			For nContVias := 1 to nVias
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Este ponto e para imprimir a 2a. via no formulario das faturas na Venezuela³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If lSaida 
					RptStatus({|| lSaida:=NFSaida(cNota,aDadosCli,aConfImp[1,3],"TSF2","TSD2",.T.)})	
				EndIf
			Next nContVias	
			nVias := nAntVias			//Retorna quantidade de vias para a variavel nVias
		EndIf
	Endif
	
	If  !lSaida
		Set Device To Screen
    	Set Printer TO
		yn:=yn-1
	Endif
	
Next yn
      
If !(Alltrim(FunName())$("LOJR130")) // Esta Sendo Executado pelo lojr130.
   SetPgEject(.F.)    
   
   If aReturn[5] == 1
   	   Set Printer TO
	   dbcommitAll()
	   ourspool(wnrel)
   Endif

   MS_FLUSH()

Endif

Set Printer To
Set Device  To Screen


RestArea(aAreaSL1)
RestArea(aAreaSL2)
RestArea(aAreaSF2)
RestArea(aAreaSD2)
RestArea(aArea)

Return (.t.)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿ ±±
±±³Fun‡„o	 ³ EmiteCupom ³ Autor ³ Almeida               ³ Data ³ 15/03/00 ³ ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´ ±±
±±³Descri‡„o ³ Emissao de Cupom nao Fiscal com base no Numero do Orcamento  ³ ±±
±±³			 ³ Esta funcao e utilizada no Mexico quando nao for NF de cupom.³ ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´ ±±
±±³ Uso		 ³ Kodak    	              									³ ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´ ±±
±±³	Alterado ³Danilo Calil	   - 20/03/06								    ³ ±±
±±³	         ³Posiciona no cliente. Pois caso antes seja executada as funcao³ ±±
±±³	         ³a funcao L070IncSA1(), desposiciona.						    ³ ±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function EmiteCupom()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Portanto devo estar ponteirado em SL1 para poder gerar todas as NF       ³
//³envolvidas no Processo.                                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local   aArea    := GetArea()												//Realiza GetArea
Local   aAreaSL1 := SL1->(GetArea())										//GetArea SL1
Local   aAreaSL2 := SL2->(GetArea())										//GetArea SL2
Local   aAreaSF2 := SF2->(GetArea())										//GetArea SF2
Local   aAreaSD2 := SD2->(GetArea())										//GetArea SD2
Local 	aAreaSA1 := SA1->(GetArea())										//GerArea SA1
Local   yn       := 0														//Controle de For
Local   cCliNota := SL1->L1_CLIENTE											//Cliente SL1
Local 	cLojNota := SL1->L1_LOJA											//Loja SL1
Local   cSer     := SL1->L1_SERIE											//Serie SL1
Local 	cDoc 	 := SL1->L1_DOC												//Documento SL1
Local 	cOrcamen := SL1->L1_NUM												//Orcamento SL1
Local   cNota    := CriaVar("L1_DOC")           							//Space(6)
Local   cClientePad  := SuperGetMV("MV_CLIPAD")+SuperGetMv("MV_LOJAPAD")  	//Codigo do cliente padrao
Local   aDadosCli := {}														//Dados do Cliente Padrao
Local   lDigDados := .F.  													//Determina se deve permitir os dados do cliente na impressao do documento
Local   lKCliCup  := SuperGetMV("MV_KCLICUP",,"N")  						//Conteudo do parametro MV_KCLICUP

Private MV_PAR01 := CriaVar("L1_DOC")       								// da NF
Private MV_PAR02 := Criavar("L1_DOC")       								// ate' nf
Private MV_PAR03 := 2                 										// pergunta dados do cliente
Private MV_PAR04 := 1                 										// servico / envelopes
Private aNota    := {}														// dados da nota
Private nLastKey := 0														// LastKey para impressao
Private aReturn  := {}														// Return como array
Private aConfImp := {}														// Dados da impressao

_cSeriePE8  := SL1->L1_SERIE

aConfImp := ConfImpres()    //aConfImp[1] - Drive da Impressora
													//aConfImp[2] - Porta da Impressora
													//aConfImp[3] - Arquivo configurador de Nota Fiscal

If Len(aConfImp)=0                  //Ocorreu erro
	Return
Endif

aReturn := { "", 1, "" , 2, 3, aConfImp[1,2] , "",IndexOrd() }

IF !FILE(aConfImp[1,3])
	Help(" ",1,"NOARQPAR")
	Return .F.
endIf 
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Limpar qualquer fluxo de mensagens³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SET PRINT OFF
SET PRINT TO
SET DEVICE TO SCREEN
SET CONSOLE ON
MS_FLUSH()
MS_FLUSH()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Set printer off³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

SetPrint(Alias(),"","","",,,,.F.,,,,,,,aConfImp[1,1],.T.,,aConfImp[1,2])

If nLastKey == 27
	Return(.F.)
EndIf

SetDefault(aReturn,Alias())

aDadosCli := {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Posiciona no cliente. Pois caso antes seja executada³
//³a funcao L070IncSA1(), desposiciona.                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea("SA1")
DbSetOrder(1)
MsSeek(xFilial("SA1")+cCliNota+cLojNota)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Parametro MV_KCLICUP:     ³
//³T - todos os clientes     ³
//³P - apenas cliente padrao ³
//³N - nao pergunta          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
lDigDados := .F.
If lKCliCup == "T"
   lDigDados  := .T.
ElseIf lKCliCup == "P"
   lDigDados  := SA1->A1_COD+SA1->A1_LOJA == cClientePad
Endif
If cPaisLoc == "GUA"
   lDigDados  := SA1->A1_COD+SA1->A1_LOJA == cClientePad
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Tela para digitacao dos dados do cliente                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lDigDados                                                     
   aDadosCli := TelaDados()   
   If cPaisLoc == "GUA"
      RecLock("SF2",.F.)
      If Len(aDadosCli) >= 1
	      If !Empty(aDadosCli[1][1])
	         SF2->F2_KNOMCLI := STRTRAN(aDadosCli[1][1],"'")
	      Else
	         RecLock("SF2",.F.)
	         SF2->F2_KNOMCLI := SA1->A1_NOME
	      EndIf   
      Else
		RecLock("SF2",.F.)
		SF2->F2_KNOMCLI := SA1->A1_NOME      
      EndIf
      msUnlock()
   Endif
Endif

cNota := SL1->L1_DOC

MV_PAR01 := cNota
MV_PAR02 := cNota
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Esta funcao esta no KEXR620³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

NFCupom(cNota,aDadosCli,aConfImp[1,3])  	

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Numero do Orcamento³
//³Dados do Cliente   ³
//³Modelo da NF       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Set Device To Screen
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Comando para nao pular linhas apos impressao da ultima pagina³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SetPgEject(.F.)

MS_FLUSH()

Set Printer To
Set Device  To Screen

RestArea(aAreaSL1)
RestArea(aAreaSL2)
RestArea(aAreaSF2)
RestArea(aAreaSD2)
RestArea(aAreaSA1)
RestArea(aArea)

Return (.t.)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿ ±±
±±³Fun‡„o	 ³ ReemiteNF  ³ Autor ³ Almeida               ³ Data ³ 25/05/01 ³ ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´ ±±
±±³Descri‡„o ³ Reemissao de Nota Fiscal chamado pelo LOJR110.			    ³ ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´ ±±
±±³ Uso		 ³ Kodak    	              								    ³ ±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ReemiteNF()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Portanto devo estar ponteirado em SL1 para poder gerar todas as NF       ³
//³envolvidas no Processo.                                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local   aArea    := GetArea()
Local   aAreaSF2 := SF2->(GetArea())
Local   aAreaSD2 := SD2->(GetArea())
Local   cNota    := CriaVar("F2_DOC")	
Local   aDadosCli := {}
Local lFoundNF  := .F.

Private MV_PAR01 := mv_par01       // da NF
Private MV_PAR03 := mv_par02     	// serie
Private MV_PAR02 := mv_par01       // ate' nf
Private MV_PAR04 := 2								// nf entrada/saida
Private MV_PAR05 := 2                 			// pergunta dados do cliente
Private MV_PAR06 := 1                 			// servico / envelopes
Private aConfImp := {}
Private lRetorno  := .t.
Private lSaida    := .t. 
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Posiciona no SF2³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbselectArea("SF2")
DbSetOrder(1)
IF !MsSeek(xFilial("SF2")+mv_par01+mv_par03)
   Set Printer To
   Set Device  To Screen
   Return(.T.)
Else
   If cPaisLoc != "BRA"
	   lFoundNF  := .F.
	   While !Eof() .AND. xFilial("SF2") == SF2->F2_FILIAL .AND. mv_par01+mv_par03 == ;
	         SF2->F2_DOC+SF2->F2_SERIE .AND. !lFoundNF
	      
	      If SF2->F2_TIPODOC != "01"
	         DbSkip()
	         Loop
	      EndIf
	      
	      lFoundNF  := .T.	      
	   End
	   If !lFoundNF
          Set Printer To
          Set Device  To Screen
          Return(.T.)	   
	   EndIf
	EndIf	   
Endif

while .t.
    aConfImp  := {}
    lRetorno  := .t.
    lSaida    := .t.

    _cSeriePE8  := mv_par03
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Solicita dados para ativacao da Impressora³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aConfImp:= ConfImpres()  
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³aConfImp[1,1] - Drive da Impressora                ³
	//³aConfImp[1,2] - Porta da Impressora                ³
	//³aConfImp[1,3] - Arquivo configurador de Nota Fiscal³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If Len(aConfImp)=0                    //Ocorreu erro
		Return(.f.)
	Endif
	
	IF !FILE(aConfImp[1,3])
		Help(" ",1,"NOARQPAR")
		Return(.f.)
	endIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica posicionamento da impressora³
	//³VerImp()                           ³
	//³aDadosCli := {}                      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If SF2->F2_CLIENTE == SuperGetMV("MV_CLIPAD")
		If MsgYesNo(OemToAnsi(STR006),OemToAnsi(IIF(cPaisLoc=="SAL",STR011,STR004)))		//"Deseja Informar os dados do Cliente"  ###   "Emissao de NF"
			aDadosCli := TelaDados()
		Endif
   Endif
		
	cNota := SF2->F2_DOC
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Esta funcao esta no KEXR600³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	RptStatus({|| lSaida:=NFSaida(cNota,aDadosCli,aConfImp[1,3],"TSF2","TSD2",.T.)})       
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³lSaida:=NFSaida(cNota,aDadosCli,aConfImp[1,3],"TSF2","TSD2",.T.)    // Numero da nota³
	//³ Dados do Cliente                                                                      ³
	//³ Modelo da NF                                                                          ³
	//³ Alias do SF2 Temporario                                                               ³
	//³ Alias do SD2 Temporario                                                               ³
	//³ Indica se ira utilizar o SD2 padrao para posicionar                                   ³
	//³ Inicia Impressao da Nota Fiscal                                                       ³
	//³ Caso tudo algum erro tenha ocorrido retorna lsaida = .f.                              ³
	//³                                                                                       ³
	//³Set Device To Screen                                                                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !lSaida
	   Loop
   Endif
 
   Exit
    	
End

RestArea(aAreaSF2)
RestArea(aAreaSD2)
RestArea(aArea)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Comando para nao pular linhas apos impressao da ultima pagina ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

SetPgEject(.F.)    

Return
