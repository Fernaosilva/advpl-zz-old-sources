#INCLUDE "kexA340.ch"
#INCLUDE "PROTHEUS.CH"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³KEXA340   ºAutor  ³Vendas e CRM	     º Data ³  11/08/04   º±± 
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Criacao de um arquivo XML e relatorio para apuracao mensal da±±
±±º          ³solucao Kodak Inteligencia Express. O arquivo XML padrao    º±±
±±º          ³segue os principios gerais da especificacao 1.0 do XML.     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³KRMS                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function KEXA340()
 
Local cCadastro := STR0001 //"Geração do arquivo XML"
Local aSays		:= {}
Local aButtons	:= {}
Local nOpca     := 0
Local cPerg		
Local aAreaSM0 	:= SM0->(GetArea())
                                
cPerg     		:= "KEX341"
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Validando os parametros no SX1³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ValidPerg()					
Pergunte(cPerg,.F.)

Aadd( aSays, STR0002) //Este programa tem como objetivo a geração de um arquivo padrão XML 1.0,
Aadd( aSays, STR0003) //conforme os parametros definidos pelo usuario. 
Aadd( aSays, STR0004) //Apos a geração do arquivo XML, sera solicitada a confirmacao da impressao
Aadd( aSays, STR0005) //do relatorio. 

AADD(aButtons, { 5,.T.,{|| Pergunte(cPerg,.T.) } } )
AADD(aButtons, { 1,.T.,{|| nOpca:= 1, FechaBatch() } } )
AADD(aButtons, { 2,.T.,{|| FechaBatch() }} )

FormBatch( cCadastro, aSays, aButtons )
	
If nOpca = 1			
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Geracao do XML³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Processa({|lEnd| KGeraDados(), STR0008})	//"Processando....."
	//Processa({|lEnd| ProcXML(), STR0008})	//"Processando....."
EndIf
	
DbSelectArea("SB1")
DbSetOrder(1)

RestArea(aAreaSM0)
	
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ »±±
±±ºFuction  KGeraDados  º Autor ³ Luiz Enrique       º Data ³  12/2004     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ ¹±±
±±ºDescricao ³ Esta funcao foi criada para permitir a utilizacao de uma    º±±
±±º          ³ outra function (Processa), com objetivo de enviar ao        º±±
±±º          ³ usuario mensagens de orientacao dos processos em questao.   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ ¹±±
±±ºUso       ³ KODAK		                                               º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ ¼±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/  	
 
Function KGeraDados()

Local lEnd      := .F.
Local aEstrut   := {}
Local nQuant    := 0
Local nTotal    := 0
Local nCont     := 0
Local dMesAno   :=CTOD(Space(8))
Local dMesAno2  :=CTOD(Space(8))
Local aGrava    := {} 
Local aGravaFatHor    := {} 
Local cHoraIni  := "07:30"
Local cHoraFim  := "23:30"
Local nQuant2   := 0
Local nTotal2   := 0 
Local _aFilial  := {}
Local nPos, nPosCont
Local aContTot := {}
Local nCon, nPosIt
Local lRet     := .T.
Local cAux     := ""
Public nCustoInvt	:= 0
		
dMesANo   := CTOD("01"+"/"+Subs(mv_par03,1,2)+"/"+Subs(mv_par03,4,4))
dMesANo2  := LastDay(CTOD("01"+"/"+Subs(mv_par03,1,2)+"/"+Subs(mv_par03,4,4)))

#IFNDEF TOP
	
	DbSelectArea("PE9")
	DbsetOrder(1)
	DbSelectArea("SB1")
	DbSetOrder(1)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Faz a busca para cada filial do SM0³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DbSelectArea("SM0")
	DbSetOrder(1)
	DbSeek(SubStr(cNumEmp,1,2))

	ProcRegua(reccount())
		 
	While !SM0->(Eof()) .And. SM0->M0_CODIGO == SubStr(cNumEmp,1,2)
	
		IncProc("Processando filial " + SM0->M0_CODFIL ) 

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica se a filial esta dentro dos parametros³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If SM0->M0_CODFIL < mv_par01 .Or. SM0->M0_CODFIL > mv_par02
			DbSelectArea("SM0")
			DbSkip()
			Loop
		EndIf
		
		nCustoInvt := 0
		cAux 	:= GetMv("MV_KNUMK"+SM0->M0_CODFIL,,"F")
		
		If cAux == "F"
			MsgAlert(STR0040+SM0->M0_CODFIL+CHR(13)+STR0041,STR0039)	//Nao existe o parametro MV_KNUMK"+Alltrim(SM0->M0_CODFIL)+" para a filial : "  ###³
																		//Os dados para esta filial nao serao gerados! Atencao 
			DbSelectArea("SM0")
			DbSkip()
			Loop
		Endif
						
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³TRATAMENTO DAS VENDAS³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		DbSelectArea("SD2")
		DbSetOrder(5)
		DbSeek(SM0->M0_CODFIL+DTOS(dMesANo),.T.)
		nCustoInvt := 0
		
		If trim(SM0->M0_CODFIL) == "02"
				nCustoInvt := 0
		endif
								
		While !SD2->(Eof()) .And. SD2->D2_FILIAL == SM0->M0_CODFIL .And. SD2->D2_EMISSAO >= dMesANo .And. ;
			SD2->D2_EMISSAO <= dMesANo2

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Verifica se o produto atualiza financeiro³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			SF4->(DbSeek(IIF(Empty(xFilial("SF4")),xFilial("SF4"),SD2->D2_FILIAL)+SD2->D2_TES))
			If SF4->F4_DUPLIC <> "S"
				SD2->(DbSkip())
				Loop
			EndIf
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Verifica se o produto esta inserido em alguma subcategoria³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If SB1->(dbSeek(xFilial("SB1")+SD2->D2_COD)) .And. !Empty(SB1->B1_CATKIEX)				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		   		//³Busca a subcategoria na tabela PE9  (PE9_CODIGO+PE9_CODCAT)³
		   		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If PE9->(DbSeek(xFilial("PE9")+SB1->B1_CATKIEX))					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Soma quantos produtos tem em cada subcategoria³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					nPosCont := ASCAN(aContTot, { |x| x[1]+x[2]+x[3] == SM0->M0_CODFIL+PE9->PE9_CODIGO+SB1->B1_COD } )
					If nPosCont == 0
						AADD(aContTot, {SM0->M0_CODFIL, PE9->PE9_CODIGO, SB1->B1_COD, 1})
					EndIf					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Adiciona produto no array acumulando por subcategoria³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				   	nPos := ASCAN(aGrava, { |x| x[3]+x[2]+x[1] == SM0->M0_CODFIL+PE9->PE9_CODIGO+PE9->PE9_CODCAT })
					If nPos == 0
						Aadd(aGrava, {PE9->PE9_CODCAT, ;
						PE9->PE9_CODIGO, ;
						SM0->M0_CODFIL, ;
						SM0->M0_NOME, ;
						SD2->D2_QUANT, ;
						SD2->D2_TOTAL, ;
						0, ;
						(SD2->D2_TOTAL - SD2->D2_CUSTO1)/SD2->D2_TOTAL, ;
						PE9->PE9_TOTAL,;
						SD2->D2_CUSTO1,;
						IIF (PE9->PE9_TOTAL == "1","999",PE9->PE9_ORDEM )})
					Else
						aGrava[nPos,5] += SD2->D2_QUANT
						aGrava[nPos,6] += SD2->D2_TOTAL
						aGrava[nPos,10] += SD2->D2_CUSTO1  //Somatoria do Custo
						aGrava[nPos,8] += (aGrava[nPos,6] - aGrava[nPos,10])/aGrava[nPos,6]
					EndIf
					
					If PE9->PE9_UTILIZ == "1" // Considerado em todos os Nos
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Calcula CustoInventario³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						nCustoInvt += SD2->D2_CUSTO1
					Endif
					
				EndIf
			EndIf
			
			DbSelectArea("SD2")
			DbSkip()
						
		Enddo 
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³TRATAMENTO DAS DEVOLUCOES³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		DbselectArea("SD1")
		DbSetOrder(6)
		DbSeek(SM0->M0_CODFIL+DTOS(dMesANo),.T.)
				
		While !SD1->(Eof()) .And. SD1->D1_FILIAL == SM0->M0_CODFIL .And. SD1->D1_DTDIGIT >= dMesANo .And. ;
			SD1->D1_DTDIGIT <= dMesANo2

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³So considera se a nota for de devolucao³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If SD1->D1_TIPO <> "D"
				DbSelectArea("SD1")
				DbSkip()
				Loop
			EndIf
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Verifica se o produto esta inserido em alguma subcategoria³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If SB1->(dbSeek(xFilial("SB1")+SD1->D1_COD)) .And. !Empty(SB1->B1_CATKIEX)
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		   		//³Busca a subcategoria na tabela PE9 ³
		   		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If PE9->(DbSeek(xFilial("PE9")+SB1->B1_CATKIEX))
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Soma quantos produtos tem em cada subcategoria³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					nPosCont := ASCAN(aContTot, { |x| x[1]+x[2]+x[3] == SM0->M0_CODFIL+PE9->PE9_CODIGO+SB1->B1_COD } )
					If nPosCont == 0
						AADD(aContTot, {SM0->M0_CODFIL, PE9->PE9_CODIGO, SB1->B1_COD, 1})
					EndIf					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Adiciona produto no array acumulando por subcategoria³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					nPos := ASCAN(aGrava, { |x| x[3]+x[2]+x[1] == SM0->M0_CODFIL+PE9->PE9_CODIGO+PE9->PE9_CODCAT })
					If nPos == 0						
						Aadd(aGrava, {PE9->PE9_CODCAT,;
						PE9->PE9_CODIGO,;
						SM0->M0_CODFIL,;
						SM0->M0_NOME,;
						SD1->D1_QUANT,;
						SD1->D1_TOTAL,;
						0,;
						(SD1->D1_TOTAL - SD1->D1_CUSTO)/SD1->D1_TOTAL,;
						PE9->PE9_TOTAL,;
						SD1->D1_CUSTO1,;
						IIF (PE9->PE9_TOTAL == "1","999",PE9->PE9_ORDEM )})
					Else
						aGrava[nPos,5] -= SD1->D1_QUANT
						aGrava[nPos,6] -= SD1->D1_TOTAL
						aGrava[nPos,10] -= SD1->D1_CUSTO  //Somatoria do Custo
						aGrava[nPos,8] -= (aGrava[nPos,6] - aGrava[nPos,10])/aGrava[nPos,6]
					EndIf
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Calcula CustoInventario³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If PE9->PE9_UTILIZ = "1" // Considerado em todos os Nos
						nCustoInvt -= SD1->D1_CUSTO
					Endif
					
				EndIf
				
			EndIf
			
			DbSelectArea("SD1")
			DbSkip()
						
		Enddo
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Atualiza numero de itens na subcategoria³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		For nCon := 1 to Len(aContTot)
			nPosIt := ASCAN(aGrava, { |x| x[3]+x[2] == aContTot[nCon,1]+aContTot[nCon,2] })
			If nPosIt > 0
				aGrava[nPosIt,7] := aGrava[nPosIt,7] + 1
			EndIf
		Next nCon
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Zera a variavel de controle do numero de itens na subcategoria³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aContTot := {}
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica se adicionou a filial para o controle de busca do KEXNUMBER³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If ASCAN(_aFilial, { |x| x[1] == SM0->M0_CODFIL }) = 0
			AADD(_aFilial,{SM0->M0_CODFIL})
		EndIf

   		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   		//³*** F A T U R A M E N T O    P O R    H O R A R I O  ***           ³
   		//³Criado por Luiz Enrique - Em: 11/2004                              ³
   		//³NAO SERAO CONSIDERADAS AS DEVOLUCOES                               ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		DbSelectArea("SF2")
		DbSetOrder(1)
		DbSelectArea("SD2")
		DbSetOrder(5)
		DbSeek(SM0->M0_CODFIL+DTOS(dMesANo),.T.)
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica se houveram vendas para esta filial.³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If SD2->D2_FILIAL == SM0->M0_CODFIL
					
			While !SD2->(Eof()) .And. SD2->D2_FILIAL == SM0->M0_CODFIL .And. SD2->D2_EMISSAO >= dMesANo .And. ;
				SD2->D2_EMISSAO <= dMesANo2
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Verifica se o produto atualiza financeiro³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				SF4->(DbSeek(IIF(Empty(xFilial("SF4")),xFilial("SF4"),SD2->D2_FILIAL)+SD2->D2_TES))
				If SF4->F4_DUPLIC <> "S"
					SD2->(DbSkip())
					Loop
				EndIf
			
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Verifica se o produto esta inserido em alguma subcategoria³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If SB1->(dbSeek(xFilial("SB1")+SD2->D2_COD)) .And. !Empty(SB1->B1_CATKIEX)
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Busca a subcategoria na tabela PE9³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If PE9->(DbSeek(xFilial("PE9")+SB1->B1_CATKIEX))						
						If PE9->PE9_UTILIZ # "1" // Considerado em todos os Nos
							DbSkip()
							Loop
						Endif						
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Busca Data e Horario do faturamento³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						If SF2->(DbSeek(xFilial("SF2")+SD2->D2_DOC+;
							SD2->D2_SERIE+;
							SD2->D2_CLIENTE+;
							SD2->D2_LOJA+;
							SD2->D2_FORMUL))
							
							Aadd(aGravaFatHor, {SM0->M0_CODFIL, ;
							SF2->F2_HORA, ;
							SD2->D2_TOTAL, ;
							PE9->PE9_CODCAT, ;
							PE9->PE9_CODIGO, ;
							SM0->M0_NOME} )	
						Endif
					Endif
				Endif
			
				DbSelectArea("SD2")
				DbSkip()
									
			Enddo  
		
		Else			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Insercao de faixa Horaria, mesmo sem faturamento. Nao houveram vendas para esta filial.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			Aadd(aGravaFatHor, {SM0->M0_CODFIL, ;
						   		"07:30", ;
								0, ;
								0, ;
						   		0, ;
								SM0->M0_NOME} ) 
		Endif
				
		DbSelectArea("SM0")
		DBSkip()
					
	Enddo 

#Else
	
	ProcRegua(3)
	cQuery := "SELECT A.PE9_CODCAT, A.PE9_CODIGO, A.D2_FILIAL, A.PE9_TOTAL, MIX, A.PE9_ORDEM, "
	cQuery += "SUM(QUANTIDADE) QUANTIDADE, "
	cQuery += "SUM(TOTAL) TOTAL, "
	cQuery += "SUM(D2_CUSTO) D2_CUSTO, " 			//Calcula CUSTO da SubCategoria
	cQuery += "SUM(D1_CUSTO_DEV) D1_CUSTO_DEV, " 	//Calcula CUSTO da SubCategoria Devoução
	cQuery += "SUM(DEV_QUANT) DEV_QUANT, "
	cQuery += "SUM(DEV_TOTAL) DEV_TOTAL " 			//cQuery += "SUM(INV_CUSTO) INV_CUSTO "
	cQuery += "FROM "
	cQuery += "(SELECT PE9.PE9_CODCAT, PE9.PE9_CODIGO, SB1.B1_COD, SD2.D2_FILIAL, PE9.PE9_TOTAL, PE9_ORDEM, "
	cQuery += "SUM(D2_QUANT) QUANTIDADE, SUM(D2_TOTAL) TOTAL, SUM(D2_CUSTO1) D2_CUSTO, "
	
	cQuery += "(    SELECT SUM(D1_QUANT) FROM " + RetSQLName("SD1") + " SD1 "
	cQuery += " WHERE SD1.D1_DTDIGIT BETWEEN '" + DTOS(dMesAno) + "' AND '" + DTOS(dMesAno2) + "'"
	cQuery += " AND SD1.D_E_L_E_T_ = ' ' AND SD1.D1_TIPO = 'D' AND SD1.D1_FILIAL = SD2.D2_FILIAL "
	cQuery += " AND SD1.D1_COD = SB1.B1_COD  ) AS DEV_QUANT, "
	
	cQuery += "(    SELECT SUM(D1_TOTAL) FROM " + RetSQLName("SD1") + " SD1 "
	cQuery += " WHERE SD1.D1_DTDIGIT BETWEEN '" + DTOS(dMesAno) + "' AND '" + DTOS(dMesAno2) + "'"
	cQuery += " AND SD1.D_E_L_E_T_ = ' ' AND SD1.D1_TIPO = 'D' AND SD1.D1_FILIAL = SD2.D2_FILIAL AND"
	cQuery += " SD1.D1_COD = SB1.B1_COD  ) AS DEV_TOTAL, "
	
	cQuery += "(    SELECT SUM(D1_CUSTO) FROM " + RetSQLName("SD1") + " SD1 "
	cQuery += " WHERE SD1.D1_DTDIGIT BETWEEN '" + DTOS(dMesAno) + "' AND '" + DTOS(dMesAno2) + "'"
	cQuery += " AND SD1.D_E_L_E_T_ = ' ' AND SD1.D1_TIPO = 'D' AND SD1.D1_FILIAL = SD2.D2_FILIAL AND"
	cQuery += " SD1.D1_COD = SB1.B1_COD  ) AS D1_CUSTO_DEV, "
	
	cQuery += "(    SELECT COUNT(*) FROM " + RetSQLName("SB1") + " SB1 "
	cQuery += " WHERE SB1.D_E_L_E_T_ = ' ' AND SB1.B1_CATKIEX = PE9.PE9_CODIGO   ) AS MIX "	
	//.....................................................................................
	cQuery += " FROM " + RetSQLName("PE9") + " PE9, " + RetSQLName("SD2") + " SD2, "
	cQuery += +RetSQLName("SF4") + " SF4, " + RetSQLName("SB1") + " SB1"
	
	cQuery += " WHERE SD2.D_E_L_E_T_ = ' '"
	cQuery += " AND SD2.D2_FILIAL BETWEEN  '" + mv_par01 + "' AND '" + mv_par02 + "'"
	cQuery += " AND SD2.D2_EMISSAO BETWEEN '" + DTOS(dMesAno) + "' AND '" + DTOS(dMesAno2) + "'"
	cQuery += " AND PE9.D_E_L_E_T_ = ' '"
	cQuery += " AND PE9.PE9_CODIGO = SB1.B1_CATKIEX "
	
	IF !EMPTY(XFILIAL("PE9"))
		cQuery += "	AND PE9.PE9_FILIAL = SD2.D2_FILIAL "
	ENDIF
	
	cQuery += " AND SB1.D_E_L_E_T_ = ' '"
	cQuery += " AND SB1.B1_COD = SD2.D2_COD "
	cQuery += " AND SF4.D_E_L_E_T_ = ' '"
	cQuery += " AND SF4.F4_DUPLIC = 'S' "
	cQuery += " AND SF4.F4_CODIGO = SD2.D2_TES "
	
	IF !EMPTY(XFILIAL("SF4"))
		cQuery += "	AND SF4.F4_FILIAL = SD2.D2_FILIAL "
	ENDIF
	
	cQuery += "GROUP BY PE9.PE9_CODCAT, PE9_CODIGO, SB1.B1_COD, SD2.D2_FILIAL, PE9.PE9_TOTAL,PE9_ORDEM) A "
	cQuery += "GROUP BY A.PE9_CODCAT, A.PE9_CODIGO, A.D2_FILIAL, A.MIX , A.PE9_TOTAL,A.PE9_ORDEM "
	 
	IncProc("Processando DADOS VENDAS")
	cQuery := ChangeQuery(cQuery)
	dbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), 'QRY', .F., .T.)
	
	_aFilial := {}
	
	DbSelectArea("QRY")
	
	While QRY->(!Eof())

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Formula usada em versoes anterires³
		//³Altera da por Luiz Enrique        ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		//((QRY->TOTAL - QRY->DEV_TOTAL)/(QRY->QUANTIDADE - QRY->DEV_QUANT)) , ; (anterior)
		
		Aadd(aGrava, {QRY->PE9_CODCAT ,;
		QRY->PE9_CODIGO, ;
		QRY->D2_FILIAL, ;
		Posicione("SM0",1,SubStr(cNumEmp,1,2)+QRY->D2_FILIAL,"M0_NOME"), ;
		(QRY->QUANTIDADE - QRY->DEV_QUANT), ;
		(QRY->TOTAL - QRY->DEV_TOTAL), ;
		QRY->MIX, ;
		((QRY->TOTAL - QRY->DEV_TOTAL) - (QRY->D2_CUSTO - D1_CUSTO_DEV))/(QRY->TOTAL - QRY->DEV_TOTAL) , ;
		QRY->PE9_TOTAL,;
		(QRY->TOTAL - QRY->DEV_TOTAL),;
		IIF (QRY->PE9_TOTAL == "1","999",QRY->PE9_ORDEM )})

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica se adicionou a filial para o controle de busca do KEXNUMBER³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If ASCAN(_aFilial, { |x| x[1] == QRY->D2_FILIAL }) = 0
			AADD(_aFilial,{QRY->D2_FILIAL})
		EndIf
		
		QRY->(dbSkip())
	Enddo
	
	DbSelectArea("QRY")
	DbCloseArea("QRY")
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Calcula Total Custo Inventario       ³
	//³Criado por Luiz Enrique - Em: 11/2004³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cQuery := "SELECT SUM(SD2.D2_CUSTO1) INV_CUSTO "
	cQuery += " FROM " + RetSQLName("SB1") + " SB1, " + RetSQLName("SD2") + " SD2, " + RetSQLName("PE9") + " PE9 "
	cQuery += " WHERE SD2.D_E_L_E_T_ = ' '"
	cQuery += " AND SD2.D2_FILIAL BETWEEN  '" + mv_par01 + "' AND '" + mv_par02 + "'"
	cQuery += " AND SD2.D2_EMISSAO BETWEEN '" + DTOS(dMesAno) + "' AND '" + DTOS(dMesAno2) + "'"
	cQuery += " AND SB1.B1_COD = SD2.D2_COD "
	cQuery += " AND PE9.D_E_L_E_T_ = ' '"
	cQuery += " AND SB1.D_E_L_E_T_ = ' '"
	cQuery += " AND PE9.PE9_CODIGO = SB1.B1_CATKIEX "
	cQuery += " AND PE9.PE9_UTILIZ = 1 "	
	IncProc("Processando CUSTO INVENTÁRIO")
	cQuery := ChangeQuery(cQuery)
	dbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), 'QRY', .F., .T.)
	nCustoInvt := QRY->INV_CUSTO	
	DbSelectArea("QRY")
	DbCloseArea("QRY")	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³MONTA INSTRUCAO PARA NO DO FATURMANETO POR HORARIO³
	//³Criado por Luiz Enrique - Em: 11/2004             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cQuery := "SELECT PE9.PE9_CODCAT, PE9.PE9_CODIGO, SD2.D2_FILIAL, "
	cQuery += "PE9.PE9_TOTAL, PE9.PE9_ORDEM, SD2.D2_TOTAL, SF2.F2_HORA "
	cQuery += " FROM " + RetSQLName("PE9") + " PE9, " + RetSQLName("SD2") + " SD2, "
	cQuery += +RetSQLName("SF4") + " SF4, " + RetSQLName("SB1") + " SB1, " + RetSQLName("SF2") + " SF2"
	cQuery += " WHERE SD2.D_E_L_E_T_ = ' '"
	cQuery += " AND SD2.D2_FILIAL BETWEEN  '" + mv_par01 + "' AND '" + mv_par02 + "'"
	cQuery += " AND SD2.D2_EMISSAO BETWEEN '" + DTOS(dMesAno) + "' AND '" + DTOS(dMesAno2) + "'"
	cQuery += " AND SD2.D2_DOC = SF2.F2_DOC "
	cQuery += " AND SD2.D2_SERIE = SF2.F2_SERIE "
	cQuery += " AND PE9.D_E_L_E_T_ = ' '"
	cQuery += " AND PE9.PE9_CODIGO = SB1.B1_CATKIEX "
	cQuery += " AND PE9.PE9_UTILIZ = 1 "
	IF !EMPTY(XFILIAL("PE9"))
		cQuery += "	AND PE9.PE9_FILIAL = SD2.D2_FILIAL "
	ENDIF
	cQuery += " AND SB1.D_E_L_E_T_ = ' '"
	cQuery += " AND SB1.B1_COD = SD2.D2_COD "
	cQuery += " AND SF4.D_E_L_E_T_ = ' '"
	cQuery += " AND SF4.F4_DUPLIC = 'S' "
	cQuery += " AND SF4.F4_CODIGO = SD2.D2_TES "
	IF !EMPTY(XFILIAL("SF4"))
		cQuery += "	AND SF4.F4_FILIAL = SD2.D2_FILIAL "
	ENDIF
	
	cQuery += "  Group By PE9.PE9_CODCAT,PE9.PE9_CODIGO, "
	cQuery += " SD2.D2_FILIAL,PE9.PE9_TOTAL,PE9.PE9_ORDEM,SD2.D2_TOTAL,SF2.F2_HORA "
	
	IncProc("Processando FATURAMENTO HORÁRIO")
	cQuery := ChangeQuery(cQuery)
	
	dbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), 'QRY', .F., .T.)
	
	DbSelectArea("QRY")
	
	While QRY->(!Eof())
		//Adiciona produto no array
		Aadd(aGravaFatHor, {QRY->D2_FILIAL, ;
		QRY->F2_HORA, ;
		QRY->D2_TOTAL, ;
		QRY->PE9_CODCAT, ;
		QRY->PE9_CODIGO, ;
		Posicione("SM0",1,SubStr(cNumEmp,1,2)+QRY->D2_FILIAL,"M0_NOME")} )
		QRY->(dbSkip())
	Enddo
	
	DbSelectArea("QRY")
	DbCloseArea("QRY")
	
	If !Empty(aGravaFatHor)
		asort ( aGravaFatHor ,,5, )
	Endif
	
#ENDIF


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Executa rotina de gravacao para <DADOSVENDAS>³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
lRet := K340GRAVA(aGrava,_aFilial)
If !lRet
	Return 
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Executa rotina de gravacao para <FATURAMENTOHORARIO>³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
lRet := K340HORAGR(aGravaFatHor,_aFilial)
If !lRet
	Return
Endif

Processa({|lEnd| ProcXML(), STR0008})	//"Processando....." 

DbSelectArea("PROD")		
DbCloseArea("PROD")
DbSelectArea("PRODFATHOR")
DbCloseArea("PRODFATHOR")

Return	
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³KEXA340   ºAutor  ³Vendas e CRM        º Data ³  11/08/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Criacao de um arquivo XML e relatório para apuracao mensal da±±
±±º          ³solucao Kodak Inteligencia Express. O arquivo XML padrao    º±±
±±º          ³segue os principios gerais da especificacao 1.0 do XML.     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³KRMS                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ProcXML()

Local xFim 		:= CHR(13)+CHR(10)       // Caracter(es) para final de linha
Local cLinha, cLinha2, cLinha3, cLinha4, cLinha5, cLinha6, cLinha7, cLinha8, cLinha9, cLinha10 := "" 
Local cLinha1a, cLinha11, cLinha12, cLinha13, cLinha14, cLinha15, cLinha16 := "" 
Local cFixo     := ""
Local cDigito   := ""
Local aDir      := {}
Local cDir
Local cArq		:= ""
Private nHdl

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Montando o 1o. No "DADOS"³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
                
DbSelectArea("PRODFATHOR")
DbGoTop()
 
DbSelectArea("PROD")
DbSetOrder(1)
DbGoTop()  

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria Arquivo Fisicamente no Caminho Selecionado.                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
procregua(reccount())

While PROD->(!Eof())
     
	cDir    := Alltrim(mv_par04)		
	cDir    := IIF(SubStr(cDir,Len(cDir))=="\",SubStr(cDir,1,Len(cDir)-1),cDir)
	cArq 	:= (GetMv("MV_KNUMK"+PROD->FILIAL)+".XML")
	aDir    := Directory(cDir,"D")
	                        
	If Len(aDir) == 0
	   MontaDir(cDir)	
	EndIf
		
	nHdl	:=	fCreate(cDir+"\"+cArq)

	If nHdl==-1
		MsgAlert(STR0009,STR0010) //"Nao foi possivel criar o arquivo!"###"Arquivo XML"
		Return
	Endif
	
	cFixo := '<?xml version="1.0" standalone="yes"?>'+xFim
	If FWrite(nHdl,cFixo,Len(cFixo)) != Len(cFixo)
		MsgAlert(STR0011,"Arquivo XML") //"Ocorreu um erro na geracao da linha fixa"
		Return
	EndIf
	
	ckFilial := (GetMv("MV_KNUMK"+PROD->FILIAL))
	cDigito  := KIEXMOD11(cKFilial)
	
	cLinha1 := '<DADOS KEXNUMBER="'+cKFilial+'-'+Alltrim(Str(cDigito))+;
				'"'+' MES="'+Subs(mv_par03,1,2)+;
				'" ANO="'+Subs(mv_par03,4,4)+;
				'" CUSTOINVENTARIO="' +Alltrim(Str(nCustoInvt))+'">'+xFim   
				
	If FWrite(nHdl,cLinha1,Len(cLinha1)) != Len(cLinha1)
		MsgAlert(STR0012,STR0010) //"Ocorreu um erro na geracao da linha 1"###"Arquivo XML"
		Return
	EndIf  
	
	cLinha1a := space(5)+"<DADOSVENDAS>"+xFim
	If FWrite(nHdl,cLinha1a,Len(cLinha1a)) != Len(cLinha1a)
		MsgAlert(STR0013,STR0010) //"Ocorreu um erro na geracao da linha 2"###"Arquivo XML"
		Return
	EndIf
	
	cKfilial := PROD->FILIAL
	
	While PROD->(!Eof()) .And. cKfilial == PROD->FILIAL
		  	
		cCateg := PROD->CATEG
		
		While PROD->(!Eof()) .And. cCateg == PROD->CATEG
			
			cLinha2 := space(10)+"<LINHA>"+xFim
			If FWrite(nHdl,cLinha2,Len(cLinha2)) != Len(cLinha2)
				MsgAlert(STR0013,STR0010) //"Ocorreu um erro na geracao da linha 2"###"Arquivo XML"
				Return
			EndIf
			
			cLinha3 := space(15)+"<SUBCATEGORIAID>"+Alltrim(PROD->CATEG)+"</SUBCATEGORIAID>"+xFim
			If FWrite(nHdl,cLinha3,Len(cLinha3)) != Len(cLinha3)
				MsgAlert(STR0014,STR0010) //"Ocorreu um erro na geracao da linha 3"###"Arquivo XML"
				Return
			EndIf
			
			cLinha4 := space(15)+"<VOLVENDAS>"+Alltrim(STR(PROD->QUANT))+"</VOLVENDAS>"+xFim
			If FWrite(nHdl,cLinha4,Len(cLinha4)) != Len(cLinha4)
				MsgAlert(STR0015,STR0010) //"Ocorreu um erro na geracao da linha 4"###"Arquivo XML"
				Return
			EndIf
			
			cLinha5 := space(15)+"<FATTOTAL>"+Alltrim(STR(PROD->VLRLIQ))+  "</FATTOTAL>"+xFim
			If FWrite(nHdl,cLinha5,Len(cLinha5)) != Len(cLinha5)
				MsgAlert(STR0016,STR0010) //"Ocorreu um erro na geracao da linha 5"###"Arquivo XML"
				Return
			EndIf
			
			cLinha6 := space(15)+"<MARGEM>"+Alltrim(STR(PROD->CUSTO))+  "</MARGEM>"+xFim
			If FWrite(nHdl,cLinha6,Len(cLinha6)) != Len(cLinha6)
				MsgAlert(STR0017,STR0010) //"Ocorreu um erro na geracao da linha 6"###"Arquivo XML"
				Return
			EndIf
			
			cLinha7 := space(15)+"<MIXLOJA>"+Alltrim(STR(PROD->ITENS))+  "</MIXLOJA>"+xFim
			If FWrite(nHdl,cLinha7,Len(cLinha7)) != Len(cLinha7)
				MsgAlert(STR0018,STR0010) //"Ocorreu um erro na geracao da linha 7"###"Arquivo XML"
				Return
			EndIf
			
			cLinha8 := space(15)+"<EXPOSICAO>"+  "</EXPOSICAO>"+xFim
			If FWrite(nHdl,cLinha8,Len(cLinha8)) != Len(cLinha8)
				MsgAlert(STR0019,STR0010) //"Ocorreu um erro na geracao da linha 8"###"Arquivo XML"
				Return
			EndIf
			
			PROD->(dbSkip())
			cLinha9 := space(10)+"</LINHA>"+xFim
			If FWrite(nHdl,cLinha9,Len(cLinha9)) != Len(cLinha9)
				MsgAlert(STR0020,STR0010) //"Ocorreu um erro na geracao da linha 9"###"Arquivo XML"
				Return
			EndIf
			
		Enddo
	Enddo
	  
	cLinha10 := space(5)+"</DADOSVENDAS>"+xFim
	If FWrite(nHdl,cLinha10,Len(cLinha10)) != Len(cLinha10)
		MsgAlert(STR0020,STR0010) //"Ocorreu um erro na geracao da linha 9"###"Arquivo XML"
		Return
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄd
	//³Cria No Faturamento Horario.          ³
	//³Criado por Luiz Enrique - Em: 11/2004 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄd

	cLinha11 := space(5)+"<FATURAMENTOHORARIO>"+xFim
	If FWrite(nHdl,cLinha11,Len(cLinha11)) != Len(cLinha11)
		MsgAlert(STR0013,STR0010) //"Ocorreu um erro na geracao da linha 11"###"Arquivo XML"
		Return
	EndIf
	
	cKfilial := PRODFATHOR->FILIAL
	
	While PRODFATHOR->(!Eof()) .And. cKfilial == PRODFATHOR->FILIAL  
	
		cLinha12 := space(10)+"<LINHA>"+xFim
		If FWrite(nHdl,cLinha12,Len(cLinha12)) != Len(cLinha12)
			MsgAlert(STR0013,STR0010) //"Ocorreu um erro na geracao da linha 12"###"Arquivo XML"
			Return
		EndIf
			
		cLinha13 := space(15)+"<HORA>"+Alltrim(PRODFATHOR->HORA)+"</HORA>"+xFim
		If FWrite(nHdl,cLinha13,Len(cLinha13)) != Len(cLinha13)
			MsgAlert(STR0014,STR0010) //"Ocorreu um erro na geracao da linha 13"###"Arquivo XML"
			Return
		EndIf			
		cLinha14 := space(15)+"<VALOR>"+Alltrim(STR(PRODFATHOR->VLFAIXA))+"</VALOR>"+xFim
		If FWrite(nHdl,cLinha14,Len(cLinha14)) != Len(cLinha14)
			MsgAlert(STR0015,STR0010) //"Ocorreu um erro na geracao da linha 14"###"Arquivo XML"
			Return
		EndIf 
		
		cLinha15 := space(10)+"</LINHA>"+xFim
		If FWrite(nHdl,cLinha15,Len(cLinha15)) != Len(cLinha15)
			MsgAlert(STR0013,STR0010) //"Ocorreu um erro na geracao da linha 12"###"Arquivo XML"
			Return
		EndIf	
		
		PRODFATHOR->(dbSkip())	
	
	Enddo
	
	cLinha16 := space(5)+"</FATURAMENTOHORARIO>"+xFim
	If FWrite(nHdl,cLinha16,Len(cLinha16)) != Len(cLinha16)
		MsgAlert(STR0013,STR0010) //"Ocorreu um erro na geracao da linha 16"###"Arquivo XML"
   		Return
	EndIf
	
	cLinha10:= STR0021+xFim //"</DADOS>"
	If FWrite(nHdl,cLinha10,Len(cLinha10)) != Len(cLinha10)
		MsgAlert(STR0022,STR0010) //"Ocorreu um erro na geracao da linha 10"###"Arquivo XML"
		Return
	EndIf 
	
	fClose(nHdl)
	
Enddo

MsgInfo(STR0023,STR0024) //"Arquivo gerado com sucesso!"###"Arquivo Eletronico"
dbSelectArea("PROD")

Processa({|lEnd| KXIMPDADOS(), STR0002}) //"Processando....."
//Processa({|lEnd| KEXR830(), STR0008}) //"Processando....."

Return	
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³K340Grava º Autor ³ Vendas e CRM 		 º Data ³  17/08/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Este programa imprime os dados do arquivo XML.             º±±
±±º          ³						                                      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SIGAPHOTO	                                              º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
	
Function K340Grava(aGrava, _aFilial)

Local aEstrut := {}
Local nQuant  := 0
Local nVlrLiq := 0
Local nItens  := 0
Local nPos    := 0, _nX 

AADD(aEstrut,{"FILIAL"  ,"C",002,0})
AADD(aEstrut,{"NOMFIL"  ,"C",15,0}) 
AADD(aEstrut,{"ORDEM"   ,"C",03,0})
AADD(aEstrut,{"CATEG"   ,"C",TamSX3("PE9_CODIGO")[1],0})
AADD(aEstrut,{"QUANT"   ,"N",012,0})
AADD(aEstrut,{"VLRLIQ"  ,"N",012,2})
AADD(aEstrut,{"ITENS"   ,"N",012,0})
AADD(aEstrut,{"CUSTO"   ,"N",012,2})
AADD(aEstrut,{"CODCAT"  ,"C",TamSX3("PE9_CODCAT")[1],0})
AADD(aEstrut,{"TOTAL"   ,"C",1,0})

cArqProd := CriaTrab(aEstrut,.t.)
dbUseArea(.t.,"FILIAL+CODCAT+ORDEM",cArqProd,"PROD",.T.)  //...+CATEG

If Empty(aGrava)
	MsgAlert(STR0038,STR0039)  //"Não existe dados para gerar o arquivo"###"Atenção"
	PROD->(dbCloseArea())
	Return(.F.)
Endif

//Grava os dados ja selecionados
For nPos := 1 to Len(aGrava)

	DbSelectArea( "PROD" )
	RecLock( "PROD",.T. )
	REPLACE PROD->FILIAL   WITH aGrava[nPos,3] 			//xFilial("PE9")
	REPLACE PROD->NOMFIL   WITH NomFilial(PROD->FILIAL)	//Posicione("SM0",1,aGrava[nPos,4],"M0_NOME")
	REPLACE PROD->ORDEM    WITH aGrava[nPos,11] 		//Quando Subcategoria for totalizadora, Ordem = "999"
	REPLACE PROD->CATEG    WITH aGrava[nPos,2] 	 		//PE9->PE9_CODIGO
	REPLACE PROD->QUANT    WITH aGrava[nPos,5] 			//nQuant
	REPLACE PROD->VLRLIQ   WITH aGrava[nPos,6] 			//nTotal
	REPLACE PROD->ITENS    WITH aGrava[nPos,7] 			//nCont
	REPLACE PROD->CUSTO    WITH aGrava[nPos,8]         // Custo
	REPLACE PROD->CODCAT   WITH aGrava[nPos,1] 			// CODCAT
	REPLACE PROD->TOTAL    WITH aGrava[nPos,9] 			// CODCAT
	MsUnlock()

Next

ASort(aGrava,,,{|x,y| x[3]+x[1]+x[2] < y[3]+y[1]+y[2]  })

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica a gravacao dos "nos" obrigatorios e dos totais³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For _nX := 1 to Len(_aFilial)
    
   	nQuant  := 0
   	nVlrLiq := 0
   	nItens  := 0
   	
	DbSelectArea("PE9")
	DbSetOrder(2)
	DbGotop()
	cCat := PE9->PE9_CODCAT
	While PE9->(!Eof())
 
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Se mudou de categoria zera as variaveis de total³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
	    If PE9->PE9_CODCAT # cCat
	    	nQuant  := 0
	    	nVlrLiq := 0
	    	nItens  := 0
	    EndIf
	    
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Busca a subcategoria no array³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
		nPos:=Ascan( aGrava, { |x| x[3]+x[2] == _aFilial[_nX,1]+PE9->PE9_CODIGO })

		If nPos > 0			
			nQuant    += aGrava[nPos,5]
			nVlrLiq   += aGrava[nPos,6]
			nItens    += aGrava[nPos,7]			
		Else //Se nao encontrou verifica se e obrigatorio ou de total

			If PE9->PE9_OBRIGA == '1' .Or. (PE9->PE9_TOTAL == '1' .And. nQuant > 0)

				DbSelectArea( "PROD" )
				RecLock( "PROD",.T. )
				REPLACE PROD->FILIAL   WITH _aFilial[_nX,1]
				REPLACE PROD->NOMFIL   WITH Posicione("SM0",1,SubStr(cNumEmp,1,2)+_aFilial[_nX,1],"M0_NOME")
				REPLACE PROD->ORDEM    WITH IIF (PE9->PE9_TOTAL == "1","999",PE9->PE9_ORDEM )
				REPLACE PROD->CATEG    WITH PE9->PE9_CODIGO
				REPLACE PROD->QUANT    WITH IIF(PE9->PE9_TOTAL == '1',nQuant,0)
				REPLACE PROD->VLRLIQ   WITH IIF(PE9->PE9_TOTAL == '1',nVlrLiq,0)
				REPLACE PROD->ITENS    WITH IIF(PE9->PE9_TOTAL == '1',nItens,0)
				REPLACE PROD->CUSTO    WITH IIF(PE9->PE9_TOTAL == '1',nVlrLiq/nQuant,0)
				REPLACE PROD->CODCAT   WITH PE9->PE9_CODCAT
				REPLACE PROD->TOTAL    WITH PE9->PE9_TOTAL
				MsUnlock()

			EndIf		
			
		EndIf	

		cCat := PE9->PE9_CODCAT        
        PE9->(DbSkip())
        
    Enddo
    
Next _nX    

cIndP := Criatrab(Nil,.F.)  
IndRegua("PROD",cIndP,"PROD->FILIAL+PROD->CODCAT+PROD->ORDEM+PROD->CATEG",,,STR0037) //"Selecionando registros PROD..."
dbGotop()

Return (.T.)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º       *** F A T U R A M E N T O    P O R    H O R A R I O  ***        º±±
±±ºPrograma  K340HORAGR º Autor ³ Vendas e CRM       º Data ³  11/2004    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Este programa calcula o faturamento das subcategorias por  º±±
±±º            filial, em intervalos de meia em meia hora, iniciando as   º±±
±±º            07:30, finalizando as 23:59, não considerando as devoluçõesº±±
±±º          ³						                                      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ KODAK		                                              º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/  

Function K340HORAGR(aGravaFatHor, _aFilial)

Local aFathor 		:= {}
Local nPos    		:= 0
Local nPos2			:= 0 
Local nPosFaixa		:= 0
Local nTotalFaixa	:= 0
Local nHoraDec		:= 0 
Local nHoraNor    	:= 0
Local nFaixa	    := 0
Local nNumFaixa	    := 0
Local cCodFilial	:= ""
Local lTrocou		:= .F.
Local lFIM			:= .F.
Local lHoraZero		:= .F.
Local cHora			:= ""
Local nNovaFil		:= 0

AADD(aFathor,{"FILIAL"  	,"C",002,0})
AADD(aFathor,{"NOMFIL"  	,"C",15,0}) 
AADD(aFathor,{"HORA"   		,"C",005,0})
AADD(aFathor,{"VLFAIXA"  	,"N",012,2})

cArqFathor := CriaTrab(aFathor,.t.)
dbUseArea(.t.,"FILIAL+HORA",cArqFathor,"PRODFATHOR",.T.)  

If Empty(aGravaFatHor)
	MsgAlert(STR0038,STR0039)  //"Não existe dados para gerar o arquivo"###"Atenção"
	PRODFATHOR->(dbCloseArea())
	Return(.F.)
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Ordena o Array aGaravaFatHor  (Filial + Hora)³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ASORT(aGravaFatHor,,,{ |x,y| x[1] +x[2] < y[1] + y[2] })

cCodFilial 	:= aGravaFatHor[1,1]
nHoraDec	:= 7.5
nHoraNor 	:= 730 
nFaixa		:= 30
nPos 		:= 1
nPos2		:= 1
 
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Numero de Faixas de 30 minutos - Das 07:30 as 23:30	             ³
//³Para os registros que estiverem com o campo Hora em branco (Null) ³
//³serao totalizados para a faixa horaria 00.00                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

For nNumFaixa = 1 to 33 

	nTotalFaixa :=0 
	       
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Totaliza faturamento por Filial no Range de 30 em 30 minutos³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ      	 
   	While 	((Val(Strtran(aGravaFatHor[nPos,2],":","")) >= nHoraNor .And.;
   			Val(Strtran(aGravaFatHor[nPos,2],":","")) <= (nHoraNor + 29)) .Or. ;
   			trim(aGravaFatHor[nPos,2]) == "" ) .And. !lFIM
				
		If trim(aGravaFatHor[nPos,2]) == ""
			lHoraZero := .T.
		Endif
				
		If cCodFilial = aGravaFatHor[nPos,1]
			nTotalFaixa += aGravaFatHor[nPos,3]
		else 
			lTrocou := .T.
			nNovaFil = nPos
			exit				 
		Endif        
			
		nPos2 := nPos  				
		nPos += 1
		 
		If nPos > Len(aGravaFatHor)
			lFIM := .T.
			nPos := 1  
			nPos2 := 1
			exit
		Endif
			
	Enddo 
		  
	If !lFIM
		IF nPos2 < Len(aGravaFatHor)
			nPos2 += 1
		Else
			nPos2 := nPos		 
		Endif
		If cCodFilial <> aGravaFatHor[nPos2,1] .And. nNovaFil = 0
			nNovaFil = nPos2
			nPos2 := nPos
		Endif
	Endif
			
	DbSelectArea( "PRODFATHOR" )
	RecLock( "PRODFATHOR",.T. ) 
	 
	cHora := IIF(len(alltrim(str(nHoraDec)))<3,alltrim(str(nHoraDec))+".0",alltrim(str(nHoraDec))) 	
	
	PRODFATHOR->FILIAL   := cCodFilial 
	PRODFATHOR->NOMFIL   := NomFilial(cCodFilial)	//Posicione("SM0",1,aGravaFatHor[nPos,6],"M0_NOME")
	If !lHoraZero
		PRODFATHOR->HORA     := IIF( len(cHora) == 3, "0"+cHora,cHora)
	Else
		PRODFATHOR->HORA     := "00.0"
	Endif 
	PRODFATHOR->VLFAIXA  := nTotalFaixa 
	MsUnlock()
	
	If lTrocou	.Or. (nNumFaixa = 33 .And. nNovaFil > 0)		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Processa a proxima Filial apos os 33 periodos da filial anterior.³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cCodFilial 	:= aGravaFatHor[nNovaFil,1]
		nHoraDec	:= 7.5
		nHoraNor 	:= 730 
		nNumFaixa 	:= 0
		nPos		:= nNovaFil
		nPos2		:= nNovaFil
		nNovaFil	:= 0
		lTrocou 	:= .F.
		lHoraZero 	:= .F.	
	else
		If !lHoraZero
			If nFaixa = 70 			
				nFaixa =   30
			else
				nFaixa =70
   			Endif	
   			nHoraNor +=  nFaixa
			nHoraDec += .5
		else
			lHoraZero := .F.
			nNumFaixa := 0
		Endif
	endif
					
Next  

cIndP := Criatrab(Nil,.F.)  
IndRegua("PRODFATHOR",cIndP,"PRODFATHOR->FILIAL+PRODFATHOR->HORA",,,STR0037) //"Selecionando registros PROD..."
dbGotop()

Return (.T.)

//ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
//±±³Fun‡…o    ³VALIDPERG ³ Autor ³  Marcos Farineli      ³ Data ³ 18/07/00 ³±± 
//±±³          Implementado neste programa por: Luiz Enrique - em 02/12/2004³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Descri‡…o ³ Verifica as perguntas incluindo-as caso nao existam        ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Uso       ³ Especifico - KLOJ02                                        ³±±
//±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
Static Function ValidPerg()

Local cPerg	:= "KEX341"
Local aHelp1 := {}
Local aHelp2 := {}
Local aHelp3 := {}
Local aHelp4 := {}	                        
Local i , j

sAlias := Alias()
DbSelectArea("SX1")
DbSetOrder(1)
cPerg := PADR(cPerg,6)
aRegs:={}

// Grupo/Ordem/Pergunta/Variavel/Tipo/Tamanho/Decimal/Presel/GSC/Valid/Var01/Def01/Cnt01/Var02/Def02/Cnt02/Var03/Def03/Cnt03/Var04/Def04/Cnt04/Var05/Def05/Cnt05/f3/../../X1_Help
AAdd(aRegs,{cPerg,"01",STR0042,STR0042,STR0042,"mv_ch1","C",02,0,0,"G","","","","","","","","","","","","","","","","","","","","","","","","","","","SM0","","",".KEX34101."})                		// "Filial de  ?"
AAdd(aRegs,{cPerg,"02",STR0043,STR0043,STR0043,"mv_ch2","C",02,0,0,"G","","","","ZZ","","","","","","","","","","","","","","","","","","","","","","","SM0","","",".KEX34102."})                	// "Filial até ?"
AAdd(aRegs,{cPerg,"03",STR0044,STR0044,STR0044,"mv_ch3","C",07,0,0,"G","KChecaMes()","","","06/2004","","","","","","","","","","","","","","","","","","","","","","","","","",".KEX34103."})    // "Mês e Ano  ?"
AAdd(aRegs,{cPerg,"04",STR0045,STR0045,STR0045,"mv_ch4","C",50,0,0,"G","naovazio()","","","c:\teste\Xml","","","","","","","","","","","","","","","","","","","","","","","","","",".KEX34104."})  // "Diretório  ?"

For i:=1 to Len(aRegs)
	If !dbSeek(cPerg+aRegs[i,2])
		RecLock("SX1",.T.)
		For j:=1 to FCount()
         If j <= Len(aRegs[i])		
				FieldPut(j,aRegs[i,j])
			EndIf
		Next
		MsUnlock()
		dbCommit()
	Endif
Next 

AADD(aHelp1,STR0046)	// "Informe o menor código da filial"     
AADD(aHelp1,STR0047)	// "entre as que serão processadas."     
PutSX1Help("P.KEX34101.",aHelp1)  

AADD(aHelp2,STR0048)	// Informe o maior código da filial"
AADD(aHelp2,STR0047)	// "entre as que serão processadas. 
PutSX1Help("P.KEX34102.",aHelp2) 
 
AADD(aHelp3,STR0049)	// Data de abrangência do processamento.               
AADD(aHelp3,STR0050)	// Ex.: 02/2004. Será considerado todos 
AADD(aHelp3,STR0051)	// os dias do mês especificado.
PutSX1Help("P.KEX34103.",aHelp3)

AADD(aHelp4,STR0052) 	// Local onde será gravado o XML      
AADD(aHelp4,STR0053) 	// cujo nome será atribuido pelo sistema.
AADD(aHelp4,STR0054) 	// Ex: C:\pastaXml
PutSX1Help("P.KEX34104.",aHelp4)  


DbSelectArea(sAlias)

Return