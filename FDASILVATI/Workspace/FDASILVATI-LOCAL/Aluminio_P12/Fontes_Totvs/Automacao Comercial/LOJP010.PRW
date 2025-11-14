#INCLUDE "Protheus.ch"
#INCLUDE "PanelOnLine.ch"
#INCLUDE "MSGRAPHI.ch" 
#INCLUDE "LOJP010.ch" 
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³LOJP010      ³ Autor ³Norbert Waage Junior ³ Data ³ 26/02/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Cria o array com a media de vendas por PDV/Mes.              ³±±
±±³          ³Atencao: Nao funciona em sistema CodeBase.                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³Automacao Comercial                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Analista  ³ Data/Bops/Ver ³Manutencao Efetuada                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³        ³      ³                                             ³±±
±±³          ³        ³      ³                                             ³±±
±±³          ³        ³      ³                                             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function LOJP010()

Local aArea			:= GetArea()				// Area atual
Local cAliasQry		:= GetNextAlias()			// Alias de conexão TOP
Local aPeriodos		:= {}						// Periodos para calculo
Local aVendasPdv	:= {}						// Array de vendas por pdv por mes
Local aTotal		:= {}						// Linha totalizadora
Local aRet			:= {Nil,{},{}}				// Retorno da rotina
Local nMeses		:= 0						// Numero de meses utilizados no calculo
Local nPeriodos		:= 0						// Numero de periodos utilizados no calculo
Local nCont			:= 0						// Contador de controle de loop
Local nCont2		:= 0						// Contador de controle de loop
Local nPosScan		:= 0						// Controle para busca em vetor
Local nTotal		:= 0						// Total de vendas para o PDV
Local cTipoIgn		:= "D"  					// Tipo do SF2 que deve ser ignorado na query
Local cEmpty		:= ""						// String vazia para comparacao na query
Local cFilialDe		:= ""						// Filtro de filial
Local cFilialAte	:= ""						// Filtro de filial
Local cPDVDe		:= ""						// Filtro de PDV
Local cPDVAte		:= ""						// Filtro de PDV
Local nTamF2_FILIAL	:= TamSx3("F2_FILIAL")[1]	// Tamanho do campo F2_FILIAL
Local nTamF2_PDV   	:= TamSx3("F2_PDV")[1]		// Tamanho do campo F2_PDV
Local dDataIni		 							// Data inicial para calculo da media
Local dDataFim							   		// Data final para calculo da media

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Leitura dos parametros³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Pergunte("LOJP010",.F.)

nMeses		:= MV_PAR01
cFilialDe	:= MV_PAR02
cFilialAte	:= MV_PAR03
cPDVDe		:= MV_PAR04
cPDVAte		:= MV_PAR05

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se os parametros sao validos³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nMeses <= 0
	nMeses := 3
EndIf                  

If Empty(cFilialDe) .And. Empty(cFilialAte)
	cFilialDe	:= ""
	cFilialAte	:= Replicate("Z",nTamF2_FILIAL)
EndIf

If Empty(cPDVDe) .And. Empty(cPDVAte)
	cPDVDe	:= ""
	cPDVAte	:= Replicate("Z",nTamF2_PDV)
EndIf

dDataIni := FirstDay( dDatabase )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Calcula a quantidade de meses dentro dos parametros,³
//³montando o vetor aPeriodos                          ³
//³aPeriodos[1][1] - data inicial do primeiro mes      ³
//³aPeriodos[1][2] - data final do primeiro mes        ³
//³aPeriodos[1][3] - nome do mes ("mm/aaaa")           ³
//³aPeriodos[y][1] - data inicial do mes y             ³
//³aPeriodos[y][2] - data final do mes y               ³
//³aPeriodos[y][3] - nome do mes ("mm/aaaa")           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
While Len(aPeriodos) < nMeses
	dDataFim := LastDay(dDataIni)
	AAdd(aPeriodos,{dDataIni, dDataFim, StrZero(Month(dDataIni),2) + '/' + AllTrim(Str(Year(dDataIni))) })
	dDataIni := FirstDay(dDataIni - 1)
End

//Ordena pela data
aSort(aPeriodos,,,{|x,y| x[1] < y[1] })

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Executa a consulta SQL para calcular quantas vendas foram       ³
//³realizadas em cada PDV em cada periodo, armazenando no          ³
//³array aVendasPDV.                                               ³
//³aVendasPdv[x][1]    - Filial/Numero do Pdv(caractere)           ³
//³aVendasPdv[x][2]    - Total da media                            ³
//³aVendasPdv[x][3][1][1] - Media de vendas para o primeiro periodo³
//³aVendasPdv[x][3][1][2] - Periodo calculado                      ³
//³aVendasPdv[x][3][2][1] - Media de vendas para o segundo periodo ³
//³aVendasPdv[x][3][2][2] - Periodo calculado                      ³
//³aVendasPdv[x][3][y][1] - Media de vendas para o periodo Y       ³
//³aVendasPdv[x][3][y][2] - Periodo Y                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nCont := 1 to nMeses

	dDataIni := aPeriodos[nCont][1]
	dDataFim := aPeriodos[nCont][2]
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Selecao dos dados³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	BeginSql Alias cAliasQry
		SELECT F2_FILIAL AS FILIAL ,F2_PDV AS PDV,(SUM(F2_VALBRUT)/COUNT(F2_PDV)) AS MEDIA
		FROM %table:SF2% SF2
		WHERE SF2.%NotDel%
		AND SF2.F2_PDV <> %exp:cEmpty%
		AND SF2.F2_TIPO <> %exp:cTipoIgn%
		AND SF2.F2_PDV BETWEEN %exp:cPDVDe% AND %exp:cPDVAte%
		AND SF2.F2_FILIAL BETWEEN %exp:cFilialDe% AND %exp:cFilialAte%
		AND SF2.F2_EMISSAO BETWEEN %exp:dDataIni% AND %exp:dDataFim%
		GROUP BY SF2.F2_FILIAL,SF2.F2_PDV
	EndSql       
	
	dbSelectArea(cAliasQry)
	dbGoTop()
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Criacao do vetor³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	While !Eof()
		If (nPosScan := aScan(aVendasPdv,{|x|x[1] == (cAliasQry)->(FILIAL+'/'+PDV) }) ) == 0
			//Inicializa o vetor, gravando o numero do PDV e o total de vendas para o periodo corrente
			AAdd(aVendasPdv,{(cAliasQry)->(FILIAL+'/'+PDV),(cAliasQry)->MEDIA,{{(cAliasQry)->MEDIA, aPeriodos[nCont][3]}}})
		Else		
			//Acrescenta as vendas do mes no vetor ja criado e totaliza
			AAdd(aVendasPdv[nPosScan][3],{(cAliasQry)->MEDIA,aPeriodos[nCont][3]})
			aVendasPdv[nPosScan][2] += (cAliasQry)->MEDIA
		EndIf
		
		DbSkip()
	End 
	
	(cAliasQry)->(DbCloseArea())
	
Next nCont

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Cria o vetor de retorno                        ³
//³aRet[y][1] - Texto da Coluna                   ³
//³aRet[y][2] - Valor exibido ja com a Picture    ³
//³aRet[y][3] - Cor para exibicao dos valores     ³
//³aRet[y][4] - Bloco de codigo executado no click³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Cria o cabecalho do painel³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aRet[2] := {STR0001} // "Filial/PDV"
For nCont := 1 to nMeses
	AAdd(aRet[2],aPeriodos[nCont][3])
Next nCont
AAdd(aRet[2],STR0002)	// "Total"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Preenche o vetor de medias³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//Percorre linhas
For nCont := 1 to Len(aVendasPdv)

	AAdd(aRet[3],{aVendasPdv[nCont][1]})
	
	//Percorre colunas
	For nCont2 := 2 to (Len(aRet[2]) - 1)

		If ( nPosScan := aScan(aVendasPdv[nCont][3],{|x| x[2]== aRet[2][nCont2] })) == 0 
			//Se a nao houve vendas no periodo, a media eh zero
			AAdd(aRet[3][nCont],AllTrim(Transform(0,"@E 99,999,999.99")))
		Else
			//Caso contrario o valor da media eh utilizado ja com a picture aplicada
	   		AAdd(aRet[3][nCont],AllTrim(Transform(aVendasPdv[nCont][3][nPosScan][1],"@E 99,999,999.99")))
		EndIf

	Next nCont2

Next nCont

//Ordena por PDV
ASort(aRet[3],,,{|x,y| x[1] < y[1]})

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Cria os totais por PDV e Geral³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nCont := 1 to Len(aRet[3])
	
	nPosScan := aScan(aVendasPdv,{|x| x[1] == aRet[3][nCont][1]})
	AAdd(aRet[3][nCont],AllTrim(Transform(aVendasPdv[nPosScan][2],"@E 99,999,999.99")))
	
Next nCont

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Cria linha em branco se não houver dados³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Empty(aRet[3])
	
	//Adiciona uma nova linha
	AAdd(aRet[3],{STR0003}) // "Sem dados"

	For nCont2 := 2 to Len(aRet[2]) 
		AAdd(aRet[3][1],Transform(0,"@E 99,999,999.99"))
	Next nCont2
	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Caso contrario cria o total geral³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Else

	aTotal := {STR0002} // "Total"
	
	For nCont := 2 to Len(aRet[2])

		For nCont2 := 1 to Len(aRet[3])
			nTotal += Val(aRet[3][nCont2][nCont])
		Next nCont2

		AAdd(aTotal,AllTrim(Transform(nTotal,"@E 99,999,999.99")))
		nTotal := 0

	Next nCont
	
	//Adiciona a nova linha
	AAdd(aRet[3],aClone(aTotal))

EndIf

RestArea(aArea)

Return aRet