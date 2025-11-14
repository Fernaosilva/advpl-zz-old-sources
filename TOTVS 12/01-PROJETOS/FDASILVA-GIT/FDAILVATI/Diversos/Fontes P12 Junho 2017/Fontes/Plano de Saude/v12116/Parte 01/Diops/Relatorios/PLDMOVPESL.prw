#Include 'Protheus.ch'

//-------------------------------------------------------------------
/*/{Protheus.doc} PLDMOVPESL
Função principal para montagem da DIOPS

@author  Rodrigo Morgon
@version P12
@since   03/02/2017
/*/
//-------------------------------------------------------------------
Function PLDMOVPESL()

//Abre pergunte "PLDMOVPESL"
/*
Trimestre 	mv_par01
Ano			mv_par02
*/

local aDados 	:= {}
local cPerg	:= "PLDMOVPESL"
local aMesesTrim := {}

if !Pergunte(cPerg,.t.)
	return
endif

//Cria array com todos mês e anos utilizados no calculo dos quadros baseado nos parametros informados
aMesesTrim := CalcTrimes()

//Chama função para obter os dados
Processa({|| aDados := PLDMOVPDAD(aMesesTrim,.T.) }, "Aguarde", "Gerando dados...", .t.)

//Chama função para gerar o .CSV
if len(aDados) > 0
	PLDMOVPCSV(aDados, aMesesTrim)
else
	MsgAlert("Não foram encontrados dados para este quadro da DIOPS.")
endif

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} PLDMOVPDAD
Dados da DIOPS da movimentação de PESL

@author  Rodrigo Morgon
@version P12
@since   03/02/2017
@param   aDados, array, dados considerados para gerar o CSV

@return  nil, resultado da função é o .CSV gerado na pasta do server.
/*/
//-------------------------------------------------------------------
function PLDMOVPDAD(aMesesTrim,lDadosCSV)

local cQuery		:= ""
local cSql			:= ""
local lContinua 	:= .T.
local aContas 	:= {}
local aDados 		:= {}
local nI 			:= 1
local nX 			:= 1
local nY			:= 1
local nVal 		:= 0
local aDadosTemp	:= {}
local dDtFim		:= nil

default lDadosCSV := .T.
default aMesesTrim := {}

//Busca de dados dos quadros
if lDadosCSV
	//Monta aDados de acordo com o array esperado no CSV
	//aDados[ [ano,mes,codigo,valor] , [ano,mes,codigo,valor] , ... , [ano,mes,codigo,valor] ]	
	
	//Monta régua dos meses
	ProcRegua(len(aMesesTrim)) 
	
	for nI := 1 to len(aMesesTrim)
		
		//Adiciona novo item do mês para o array de dados
		aadd(aDados, {})
				
		//------------- Início 1º quadro ----------------
		// Código 0 - Saldo início do mês
		//-----------------------------------------------
		aadd(aContas,"21111903")
		aadd(aContas,"21112903")
		aadd(aContas,"23111903")
		aadd(aContas,"23112903")
		
		nVal := 0
				
		//Percorre todos os itens das contas e utiliza função do contábil para retornar os dados
		for nX := 1 to len(aContas)
			nVal += SaldoConta(aContas[nX],STOD(aMesesTrim[nI][1]+aMesesTrim[nI][2]+"01"),"01","1",1,1)
		next nX
		
		//Adiciona no array principal os valores para o código 0, primeiro quadro
		aadd(aDados[nI], {{0,nVal}})
		//------------- FIM 1º quadro -------------------
		
		
		//------------- INÍCIO 2º quadro ----------------
		// Código 29 a 32 - Total pago no mês
		//-----------------------------------------------
		//BD7 - Faturado (fase 4) / contabilizado / pago
		// |--- SE2 - Verificar data de baixa
		//Considerar E2_BAIXA como data de baixa (pagamento do título)
								
		//Fazer a query repetidas vezes para n igual 1 até que n seja igual a 3
		for nY := 0 to 3		
			//Cálculo para obter mês e ano corretos			
			if nY > 0
				//Se for da segunda linha em diante
				if cMesAnt == "01"
					//Mes anterior igual a janeiro, diminuo um numero do ano e defino o mês como dezembro (último mês do ano anterior)
					cMesOcorr := AllTrim(STR(Val(cAnoAnt)-1)) + "12"
					cMesAnt := "12"
					cAnoAnt := STR(Val(cAnoAnt)-1)
				else
					//Subtrai um mês para obter os valores da query
					cMesOcorr := cAnoAnt + AllTrim(STRZERO(Val(cMesAnt)-1,2,0))
					cMesAnt := AllTrim(STRZERO(Val(cMesAnt)-1,2,0))										
				endif
			else
				//Primeira linha do quadro, utiliza os dados de ano e mês atuais
				cMesAnt := aMesesTrim[nI][2]
				cAnoAnt := aMesesTrim[nI][1]
				cMesOcorr := aMesesTrim[nI][1]+aMesesTrim[nI][2]
			endif
			
			//Buscar a query, agrupar por ano, mês, where feito com base no aMesesTrim[nI][1] <-- ano e aMesesTrim[nI][2] <-- mes					
			cQuery	:= "SELECT SUM(CT2_VALOR) AS VALOR " //Soma dos valores para a linha do mês correspondente
			cQuery	+= "FROM " + RetSqlName("BD7") + " BD7 "
			
			//Itens da Guia
			cQuery	+= "INNER JOIN " + RetSqlName("BD6") + " BD6 "
			cQuery	+= "ON  BD6_CODOPE = BD7.BD7_CODOPE "
			cQuery	+= "AND BD6_CODLDP = BD7.BD7_CODLDP "
			cQuery	+= "AND BD6_CODPEG = BD7.BD7_CODPEG "
			cQuery	+= "AND BD6_NUMERO = BD7.BD7_NUMERO "
			cQuery	+= "AND BD6_SEQUEN = BD7.BD7_SEQUEN "
			cQuery	+= "AND BD6_CODPAD = BD7.BD7_CODPAD "
			cQuery	+= "AND BD6_CODPRO = BD7.BD7_CODPRO "
			cQuery	+= "AND BD6_MESPAG = BD7.BD7_MESPAG "
			cQuery	+= "AND BD6_ANOPAG = BD7.BD7_ANOPAG "			
					
			//Rede de Atendimento
			cQuery	+= "INNER JOIN "+RetSqlName("BAU")+" BAU "
			cQuery += "ON BAU_FILIAL	= '" + xFilial("BAU") + "' " 
			cQuery	+= "AND BAU_CODIGO = BD6.BD6_CODRDA "
			cQuery	+= "AND BAU.D_E_L_E_T_ = '' "
										
			//Títulos a pagar
			cQuery	+= "INNER JOIN "+RetSqlName("SE2")+" SE2 "
			cQuery	+= "ON  E2_FORNECE	= BAU.BAU_CODSA2 "
			cQuery	+= "AND E2_LOJA		= BAU.BAU_LOJSA2 "
			cQuery	+= "AND E2_ANOBASE	= BD7.BD7_ANOPAG "
			cQuery	+= "AND E2_MESBASE	= BD7.BD7_MESPAG "
			cQuery	+= "AND E2_PLOPELT	= BD7.BD7_OPELOT "
			cQuery	+= "AND E2_PLLOTE		= BD7.BD7_NUMLOT "
			cQuery	+= "AND E2_CODRDA		= BD6.BD6_CODRDA "
			
			//Rastreamento Contábil
			cQuery	+= "INNER JOIN "+RetSqlName("CV3")+" CV3 "
			cQuery += "ON CV3_FILIAL	= '" + xFilial("CV3") + "' "
			If Upper(TcGetDb()) $ "ORACLE,POSTGRES,DB2,INFORMIX"		
				cQuery	+= "AND NVL(CAST(CV3_RECORI as int),0) = BD7.R_E_C_N_O_  "
			Else
				cQuery	+= "AND CONVERT(Int,CV3_RECORI) = BD7.R_E_C_N_O_ "
			EndIf
			cQuery	+= "AND CV3.D_E_L_E_T_ 	= '' "
			
			//Lançamentos Contábeis
			cQuery	+= "INNER JOIN "+RetSqlName("CT2")+" CT2 "
			cQuery += "ON CT2_FILIAL 	= '" + xFilial("CT2") + "' "
			If Upper(TcGetDb()) $ "ORACLE,POSTGRES,DB2,INFORMIX"		
				cQuery	+= "AND NVL(CAST(CV3_RECDES as int),0)= CT2.R_E_C_N_O_ "
			Else
				cQuery	+= "AND CONVERT(Int,CV3_RECDES) = CT2.R_E_C_N_O_ "
			EndIf		
			cQuery	+= "AND CT2.D_E_L_E_T_ = '' "
						
			//----------- Where -----------
			cQuery	+= "WHERE BD7_FILIAL	= '" + xFilial("BD7") + "' "
			cQuery += "AND E2_FILIAL 	= '" + xFilial("SE2") + "' "
			cQuery	+= "AND BD6_FILIAL 	= '" + xFilial('BD6') + "' "
			//Data da baixa no mês iterado de acordo com o mês do trimestre
			cQuery += "AND E2_BAIXA BETWEEN '"+aMesesTrim[nI][1]+aMesesTrim[nI][2]+"01' AND '"+aMesesTrim[nI][1]+aMesesTrim[nI][2]+"31' "
			//Já foi pago e não há saldo
			cQuery += "AND E2_SALDO = '0'"					
			//Data de ocorrência do evento. Para a ultima linha, serão considerados inclusive todos os itens anteriores da base.
			if nY == 3
				cQuery	+= "AND BD7.BD7_DTDIGI <= '" + cMesOcorr + "31' "	
			else
				cQuery	+= "AND BD7.BD7_DTDIGI BETWEEN '" + cMesOcorr + "01' AND '" + cMesOcorr + "31' "	
			endif
			cQuery	+= "AND BD7_SITUAC='1' "
			cQuery	+= "AND BD7_FASE = '4' " 			
			cQuery	+= "AND BD7_NUMLOT > '' "
			cQuery += "AND CV3.CV3_TABORI = 'BD7' "	
			cQuery	+= "AND BD6.D_E_L_E_T_ = '' "			
			cQuery	+= "AND BD7.D_E_L_E_T_ = '' "							
			cQuery	+= "AND SE2.D_E_L_E_T_ = '' "
			
			//Garanto que não está aberto
			If Select("TMPMOVPESL") > 0
				TMPMOVPESL->(dbSelectArea("TMPMOVPESL"))
				TMPMOVPESL->(dbCloseArea())
			EndIf
			
			cQuery	:= ChangeQuery(cQuery)
			dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"TMPMOVPESL",.T.,.F.)
			
			//Armazena valor total encontrado para subtrair os valores de renegociação na próxima query
			if !TMPMOVPESL->(EoF())
				nValTotal := TMPMOVPESL->VALOR
			endif
			
			
			
			//Procedimentos para retirar do valor total os que forem renegociação 		
			//-----------------------------------------------------------------------------
			//Query para buscar títulos renegociados e abater do valor total obtido
			//-----------------------------------------------------------------------------			
			//Contas débito na CT2 
			cSql := " SELECT "
			cSql += " CT2_VALOR, "
			cSql += " CT2_DATA, "
			cSql += " CV3_TABORI, "
			cSql += " CV3_RECORI "
			cSql += " FROM " + RetSqlName("CT2") + " CT2 "
			cSql += " INNER JOIN " + RetSqlName("CV3") + " CV3 ON "
			If Upper(TcGetDb()) $ "ORACLE,POSTGRES,DB2,INFORMIX"		
				cSql += " NVL(CAST(CV3_RECDES as int),0) = CT2.R_E_C_N_O_  "
			Else
				cSql += " CONVERT(Int,CV3_RECDES) = CT2.R_E_C_N_O_ "
			EndIf
			cSql += " WHERE "
			cSql += " CT2_FILIAL = '" + XFILIAL('CT2') + "' "
			cSql += " AND CV3_FILIAL = '" + XFILIAL('CV3') + "' " 
			if nY == 3
				cSql += "AND CT2.CT2_DATA <= '" + cMesOcorr + "31' "	
			else
				cSql += "AND CT2.CT2_DATA BETWEEN '" + cMesOcorr + "01' AND '" + cMesOcorr + "31' "	
			endif
			cSql += " AND CT2.D_E_L_E_T_ = ' ' "
			cSql += " AND CV3.D_E_L_E_T_ = ' ' "
			cSql += " AND (CV3.CV3_TABORI = 'SE2' OR CV3.CV3_TABORI = 'SE5') "
			
			cSql := ChangeQuery(cSql)
			
			If Select("DEBPESL") > 0
				DEBPESL->(dbSelectArea("DEBPESL"))
				DEBPESL->(dbCloseArea())
			EndIf
					
			dbUseArea(.T.,"TOPCONN",TcGenQry(,,cSql),"DEBPESL",.T.,.F.)
						
			SE2->(dbSetOrder(1)) //E2_PREFIXO+E2_NUM+E2_PARCELA+E2_TIPO+E2_FORNECE+E5_LOJA
			
			dDtFim := LastDay(STOD(alltrim(aMesesTrim[nI][1])+alltrim(aMesesTrim[nI][2])+'01'))
			
			//----------------------------------------------------------------------------------------------
			// Percorre títulos encontrados que tem vínculo com a SE2 e CV3
			//    para retirar do valor total baixado os títulos de renegociação que ainda estão em aberto
			//----------------------------------------------------------------------------------------------
			While DEBPESL->(!EOF())					
				//busco o título, pois preciso ver em qual período aconteceu o evento e preciso assegurar que ele foi baixado mesmo
				if(DEBPESL->CV3_TABORI == "SE5")
					SE5->(dbGoTo(val(DEBPESL->CV3_RECORI)))
					SE2->(msSeek(xFilial("SE2")+SE5->(E5_PREFIXO+E5_NUMERO+E5_PARCELA+E5_TIPO+E5_CLIFOR+E5_LOJA)))
				elseif(DEBPESL->CV3_TABORI == "SE2")
					SE2->(dbGoTo(val(DEBPESL->CV3_RECORI)))
				endIf		

				//Com a função saldotit eu asseguro se o titulo está baixado mesmo, se não estiver baixado
				//significa que está em aberto e eu tenho que manter o saldo da PEL
				//Verifico se o titulo foi negociado, se foi, vou desconsiderar,
				//pq dps vou pegar o debito da parcela que estará contabilizada				
				FI8->(dbSetOrder(1)) //FI8_PRFORI+FI8_NUMORI+FI8_PARORI+FI8_TIPORI+FI8_FORORI+FI8_LOJORI
				FI8->(dbGoTop())
				if FI8->(msSeek(xFilial("FI8")+SE2->(E2_PREFIXO+E2_NUM+E2_PARCELA+E2_TIPO+E2_FORNECE+E2_LOJA))) .AND. ;
					(SaldoTit(SE2->E2_PREFIXO,SE2->E2_NUM,SE2->E2_PARCELA,SE2->E2_TIPO,SE2->E2_NATUREZ,'P',SE2->E2_FORNECE,1,,dDtFim,SE2->E2_LOJA,,Nil,1) > 0)			
						
					//verifico se é um título de negociação para fazer o valor proporcional, aqui é a parcela e não o tit origem
					FI8->(dbSetOrder(2)) //FI8_PRFDES+FI8_NUMDES+FI8_PARDES+FI8_TIPDES+FI8_FORDES+FI8_LOJDES
					FI8->(dbGoTop())
						
					if(FI8->(msSeek(xFilial("FI8")+SE2->(E2_PREFIXO+E2_NUM+E2_PARCELA+E2_TIPO+E2_FORNECE+E2_LOJA))))	
						lNeg := .T.
						nVlrTitNeg := SE2->E2_VALOR
						//posiciono no titulo origem
						SE2->(msSeek(xFilial("SE2")+FI8->(FI8_PRFORI+FI8_NUMORI+FI8_PARORI+FI8_TIPORI+FI8_FORORI+FI8_LOJORI)))
					else
						lNeg := .F.
						nVlrTitNeg := 0
					endIf
					
					//verifico se no meu título eu tenho eventos que foram conhecidos no mês da linha atual
					//se eu tiver eventos em apenas um período, não preciso nem olhar o BD7, só pegar o CT2_VALOR da
					//conta debito e subtrair do saldo certo
					//mas se eu tiver eventos nos dois períodos eu preciso subtrair cada um do seu saldo
					cSql := " SELECT "
					cSql += " BD7_DTDIGI, "
					cSql += " BD7_VLRAPR,
					cSql += " BD7_VLRPAG "
					cSql += " FROM " + RetSqlName("BD7") 
					cSql += " WHERE "
					cSql += " BD7_FILIAL = '" + XFILIAL('BD7') + "' "
					cSql += " AND BD7_OPELOT = '" + SE2->E2_PLOPELT + "' " 
					cSql += " AND BD7_NUMLOT = '" + SE2->E2_PLLOTE  + "' "
					cSql += " AND BD7_ANOPAG = '" + SE2->E2_ANOBASE + "' "
					cSql += " AND BD7_MESPAG = '" + SE2->E2_MESBASE + "' "
					cSql += " AND D_E_L_E_T_ = ' ' "
					cSql += " ORDER BY BD7_DTDIGI ASC "
					
					cSql := ChangeQuery(cSql)
					
					If Select("EVEPESL") > 0
						EVEPESL->(dbSelectArea("EVEPESL"))
						EVEPESL->(dbCloseArea())
					EndIf
					
					dbUseArea(.T.,"TOPCONN",TcGenQry(,,cSql),"EVEPESL",.T.,.F.)
					
					//como está ordenado por data, se a primeira e a ultima data estiverem no mesmo
					//mês, sei que não preciso percorrer o while da query para subtrair/ratear o valor nos meses anteriores ou posteriores
					if EVEPESL->(!EOF())						
						//Verifico se a data de conhecimento dos eventos está dentro do mês da linha, caso contrario, percore cada um deles para verificar o intervalo
						if nY == 3 //Ultima linha						
							if (EVEPESL->BD7_DTDIGI <= cMesOcorr + "31")
								nValTotal -= DEBPESL->CT2_VALOR
							endif							
						elseif (EVEPESL->BD7_DTDIGI >= (cMesOcorr + "01")) .and. (EVEPESL->BD7_DTDIGI <= (cMesOcorr + "31"))							
							EVEPESL->(dbGoBottom())	
							//Verifica se a última linha está no mesmo intervalo. Se tiver, retiro o valor em aberto do valor do mês referenciado
							if (EVEPESL->BD7_DTDIGI >= cMesOcorr + "01") .and. (EVEPESL->BD7_DTDIGI <= cMesOcorr + "31")
								nValTotal -= DEBPESL->CT2_VALOR
							endif
						else
							//Se chegar nessa condição, significa que possui eventos tanto no mês referenciado quanto em outros, percorre então todos os itens para								
							While EVEPESL->(!EOF())
								nVlrEvento := iif(EVEPESL->BD7_VLRAPR > 0, EVEPESL->BD7_VLRAPR, EVEPESL->BD7_VLRPAG)
								
								//se for negociação, pego o valor proporcional do evento
								if lNeg
									nVlrEvento := (nVlrEvento/SE2->E2_VALOR)*nVlrTitNeg							
								endif
								
								if nY == 3
									if (EVEPESL->BD7_DTDIGI <= cMesOcorr + "31")
										nValTotal -= nVlrEvento
									endif
								elseif (EVEPESL->BD7_DTDIGI >= cMesOcorr + "01") .and. (EVEPESL->BD7_DTDIGI <= cMesOcorr + "31")
									nValTotal -= nVlrEvento
								endif
								
								EVEPESL->(dbSkip())
							EndDo						
						endIf						
					endIf				
				endIf
								
				DEBPESL->(dbSkip())		
			EndDo
			//Se tiver registro, adiciona no aDadosTemp o codigo correspondente somado com 33 que é o início desse quadro.
			//Ao final do for, será 13 + 33 = 46 que é o último item do quadro.
			aadd(aDadosTemp, {nY + 33, Round(nValTotal,2)})
				
			nValTotal := 0
			
			DEBPESL->(dbCloseArea())	
			TMPMOVPESL->(dbCloseArea())
		next nY
				
		//Adiciona no aDados os registros obtidos no 3º quadro
		aadd(aDados[nI], aDadosTemp)
		
		aDadosTemp := {}
		//------------- FIM 2º quadro -------------------	
		
		
		
		//------------- INÍCIO 3º quadro -----------------------------
		// Código 33 a 46 - Total dos novos avisos reconhecidos no mês 
		//------------------------------------------------------------
		//Lista contas a serem buscadas
		//TODO: Desenvolver forma de customizar as contas
		cContas := "'411111011','411111021','411111031','411111041','411111051','411111061',"
		cContas += "'411121011','411121021','411121031','411121041','411121051','411121061'"
				
		//Fazer a query repetidas vezes para n igual 1 até que n seja igual a 13
		for nY := 0 to 13			
			//Cálculo para obter mês e ano corretos			
			if nY > 0
				//Se for da segunda linha em diante
				if cMesAnt == "01"
					//Mes anterior igual a janeiro, diminuo um numero do ano e defino o mês como dezembro (último mês do ano anterior)
					cMesOcorr := AllTrim(STR(Val(cAnoAnt)-1)) + "12"
					cMesAnt := "12"
					cAnoAnt := AllTrim(STR(Val(cAnoAnt)-1))
				else
					//Subtrai um mês para obter os valores da query
					cMesOcorr := cAnoAnt + AllTrim(STRZERO(Val(cMesAnt)-1,2,0))
					cMesAnt := AllTrim(STRZERO(Val(cMesAnt)-1,2,0))
				endif
			else
				//Primeira linha do quadro, utiliza os dados de ano e mês atuais
				cMesAnt := aMesesTrim[nI][2]
				cAnoAnt := aMesesTrim[nI][1]
				cMesOcorr := aMesesTrim[nI][1]+aMesesTrim[nI][2]
			endif
			
			//Buscar a query, agrupar por ano, mês, where feito com base no aMesesTrim[nI][1] <-- ano e aMesesTrim[nI][2] <-- mes					
			cQuery	:= "SELECT CASE BD7_VLRAPR WHEN 0 THEN SUM(BD7_VLRBPR) ELSE SUM(BD7_VLRAPR) END AS VALOR " 
			cQuery	+= "FROM " + RetSqlName("BD7") + " BD7 "		
			
			// Rastreamento Contábil
			cQuery	+= "INNER JOIN "+RetSqlName("CV3")+" CV3 "
			cQuery	+= "ON CV3_FILIAL = '" + xFilial("CV3") + "' "
			If Upper(TcGetDb()) $ "ORACLE,POSTGRES,DB2,INFORMIX"		
				cQuery	+= "AND NVL(CAST(CV3_RECORI as int),0) = BD7.R_E_C_N_O_  "
			Else
				cQuery	+= "AND CONVERT(Int,CV3_RECORI) = BD7.R_E_C_N_O_ "
			EndIf
			
			// Lançamentos Contábeis
			cQuery	+= "INNER JOIN "+RetSqlName("CT2")+" CT2 "
			cQuery += "ON CT2_FILIAL = '" + xFilial("CT2") + "' "	
			If Upper(TcGetDb()) $ "ORACLE,POSTGRES,DB2,INFORMIX"		
				cQuery	+= "AND NVL(CAST(CV3_RECDES as int),0)= CT2.R_E_C_N_O_ "
			Else
				cQuery	+= "AND CONVERT(Int,CV3_RECDES) = CT2.R_E_C_N_O_ "
			EndIf
			
			//----------- WHERE -------------
			cQuery	+= "WHERE	BD7_FILIAL = '" + xFilial("BD7") + "' "				
			cQuery += "AND BD7.BD7_DTDIGI BETWEEN '"+aMesesTrim[nI][1]+aMesesTrim[nI][2]+"01' AND '"+aMesesTrim[nI][1]+aMesesTrim[nI][2]+"31' "
			
			if nY == 13 //Data de ocorrência do evento. Para a ultima linha, serão considerados inclusive todos os itens anteriores da base.
				cQuery	+= "AND BD7.BD7_DATPRO <= '" + cMesOcorr + "31' "	
			else
				cQuery	+= "AND BD7.BD7_DATPRO BETWEEN '" + cMesOcorr + "01' AND '" + cMesOcorr + "31' "	
			endif
					
			cQuery += "AND CT2.CT2_DEBITO IN (" + cContas + ") " //Contas débito
			cQuery	+= "AND CV3_TABORI		= 'BD7' "
			cQuery	+= "AND BD7.D_E_L_E_T_	= '' "
			cQuery	+= "AND CV3.D_E_L_E_T_	= '' "
			cQuery	+= "AND CT2.D_E_L_E_T_	= '' "
			
			cQuery += "GROUP BY BD7.BD7_VLRBPR, BD7.BD7_VLRAPR"
			
			cQuery	:= ChangeQuery(cQuery)
			dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"TMPMOVPESL",.T.,.F.)
						
			if !TMPMOVPESL->(EoF())
				//Se tiver registro, adiciona no aDadosTemp o codigo correspondente somado com 33 que é o início desse quadro.
				//Ao final do for, será 13 + 33 = 46 que é o último item do quadro.
				aadd(aDadosTemp, {nY + 33, TMPMOVPESL->VALOR})
			else
				//Se não tiver registro, adiciona linha em branco
				aadd(aDadosTemp, {nY + 33, 0}) 
			endif
						
			TMPMOVPESL->(dbCloseArea())
		next nY
				
		//Adiciona no aDados os registros obtidos no 3º quadro
		aadd(aDados[nI], aDadosTemp)
		aDadosTemp := {}
		//------------------- FIM 3º quadro ----------------						



		//----------------- Início 4º quadro ----------------------------	
		// Códigos 47 a 60 - Total de baixa por glosa reconhecidas no mês 
		//---------------------------------------------------------------	
		//TODO: Desenvolver forma de customizar as contas
		//Lista contas a serem buscadas
		cContas := "'411111012','411111022','411111032','411111042','411111052','411111062',"
		cContas += "'411121012','411121022','411121032','411121042','411121052','411121062'"
		
		cMesAnt 	:= ""
		cAnoAnt 	:= ""
		cMesOcorr 	:= ""
		
		//Fazer a query repetidas vezes para n igual 1 até que n seja igual a 13
		for nY := 0 to 13
			//Cálculo para obter mês e ano corretos			
			if nY > 0
				//Se for da segunda linha em diante
				if cMesAnt == "01"
					//Mes anterior igual a janeiro, diminuo um numero do ano e defino o mês como dezembro (último mês do ano anterior)
					cMesOcorr := AllTrim(STR(Val(cAnoAnt)-1)) + "12"
					cMesAnt := "12"
					cAnoAnt := AllTrim(STR(Val(cAnoAnt)-1))
				else
					//Subtrai um mês para obter os valores da query
					cMesOcorr := cAnoAnt + AllTrim(STRZERO(Val(cMesAnt)-1,2,0))
					cMesAnt := AllTrim(STRZERO(Val(cMesAnt)-1,2,0))
				endif
			else
				//Primeira linha do quadro, utiliza os dados de ano e mês atuais
				cMesAnt := aMesesTrim[nI][2]
				cAnoAnt := aMesesTrim[nI][1]
				cMesOcorr := aMesesTrim[nI][1]+aMesesTrim[nI][2]
			endif
			
			//Buscar a query, agrupar por ano, mês, where feito com base no aMesesTrim[nI][1] <-- ano e aMesesTrim[nI][2] <-- mes					
			cQuery	:= "SELECT BD7_VLRGLO AS VALOR " 
			cQuery	+= "FROM " + RetSqlName("BD7") + " BD7 "		
			
			// Rastreamento Contábil
			cQuery	+= "INNER JOIN "+RetSqlName("CV3")+" CV3 "
			If Upper(TcGetDb()) $ "ORACLE,POSTGRES,DB2,INFORMIX"		
				cQuery	+= "ON NVL(CAST(CV3_RECORI as int),0) = BD7.R_E_C_N_O_  "
			Else
				cQuery	+= "ON CONVERT(Int,CV3_RECORI) = BD7.R_E_C_N_O_ "
			EndIf
			
			// Lançamentos Contábeis
			cQuery	+= "INNER JOIN "+RetSqlName("CT2")+" CT2 "
			If Upper(TcGetDb()) $ "ORACLE,POSTGRES,DB2,INFORMIX"		
				cQuery	+= "ON NVL(CAST(CV3_RECDES as int),0)= CT2.R_E_C_N_O_ "
			Else
				cQuery	+= "ON CONVERT(Int,CV3_RECDES) = CT2.R_E_C_N_O_ "
			EndIf
			
			cQuery	+= "WHERE 	BD7_FILIAL = '" + xFilial("BD7") + "' "
			cQuery += "AND	CV3_FILIAL = '" + xFilial("CV3") + "' "
			cQuery += "AND	CT2_FILIAL = '" + xFilial("CT2") + "' "
			cQuery += "AND	CT2.CT2_DATA BETWEEN '"+aMesesTrim[nI][1]+aMesesTrim[nI][2]+"01' AND '"+aMesesTrim[nI][1]+aMesesTrim[nI][2]+"31' "
						
			if nY == 13 //Data de ocorrência. Para a ultima linha, serão considerados inclusive todos os itens anteriores da base.
				cQuery	+= "AND BD7.BD7_DATPRO <= '" + cMesOcorr + "31' "	
			else
				cQuery	+= "AND BD7.BD7_DATPRO BETWEEN '" + cMesOcorr + "01' AND '" + cMesOcorr + "31' "	
			endif		
			
			cQuery += "AND CT2.CT2_DEBITO IN (" + cContas + ") "
			cQuery	+= "AND CV3_TABORI 		= 'BD7' "
			cQuery += "AND BD7.BD7_FASE IN ('3','4') "
			cQuery	+= "AND BD7.D_E_L_E_T_ 	= '' "
			cQuery	+= "AND CV3.D_E_L_E_T_ 	= '' "
			cQuery	+= "AND CT2.D_E_L_E_T_ 	= '' "
			
			cQuery	:= ChangeQuery(cQuery)
			dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"TMPMOVPESL",.T.,.F.)
						
			if !TMPMOVPESL->(EoF())
				//Se tiver registro, adiciona no aDadosTemp o codigo correspondente somado com 33 que é o início desse quadro.
				//Ao final do for, será 13 + 47 = 60 que é o último item do quadro.
				aadd(aDadosTemp, {nY + 47, TMPMOVPESL->VALOR})
			else
				//Se não tiver registro, adiciona linha em branco
				aadd(aDadosTemp, {nY + 47, 0}) 
			endif
			
			TMPMOVPESL->(dbCloseArea())
		next nY
		
		//Adiciona no aDados os registros obtidos no 4º quadro
		aadd(aDados[nI], aDadosTemp)
		aDadosTemp := {}
		//------------------- FIM 4º quadro ----------------
		
		
		
		//----------------- Início 5º quadro ---------------
		// Codigos 61, 62, 63 e 64
		//--------------------------------------------------
		
		//-------------------- Codigo 61 -------------------------	
		nVal61 := SaldoConta('411112',STOD(aMesesTrim[nI][1]+aMesesTrim[nI][2]+"31"),"01","1",1,1)
		
		//Adiciona no array principal os valores para o código 61, primeiro quadro
		aadd(aDados[nI], {{61,nVal61}})
		//--------------------------------------------------------
		
				
		//-------------------- Codigo 62 -------------------------
		aContas := {}
		nVal := 0
		
		aadd(aContas,"21111903")
		aadd(aContas,"21112903")
		aadd(aContas,"23111903")
		aadd(aContas,"23112903")
				
		//Percorre todos os itens das contas e utiliza função do contábil para retornar os dados
		for nX := 1 to len(aContas)
			nVal += SaldoConta(aContas[nX],STOD(aMesesTrim[nI][1]+aMesesTrim[nI][2]+"31"),"01","1",1,1)
		next nX
		
		//Adiciona no array principal os valores para o código 62, primeiro quadro
		aadd(aDados[nI], {{62,nVal}})
		//--------------------------------------------------------
		
		
		//-------------------- Codigo 63 -------------------------
		//Percorre todos os valores de todas as contas no mês com as contas já existentes antes, tira o valor do 61
		aContas := {}
		nVal := 0		
		
		aadd(aContas,"411111011")
		aadd(aContas,"411111021")
		aadd(aContas,"411111031")
		aadd(aContas,"411111041")		
		aadd(aContas,"411111051")
		aadd(aContas,"411111061")
		aadd(aContas,"411111099")
		aadd(aContas,"411121011")		
		aadd(aContas,"411121021")
		aadd(aContas,"411121031")
		aadd(aContas,"411121041")
		aadd(aContas,"411121051")		
		aadd(aContas,"411121061")
		aadd(aContas,"411121099")
				
		//Percorre todos os itens das contas e utiliza função do contábil para retornar os dados
		for nX := 1 to len(aContas)
			nVal += SaldoConta(aContas[nX],STOD(aMesesTrim[nI][1]+aMesesTrim[nI][2]+"31"),"01","1",1,1)
		next nX		
		
		//Adiciona no array principal os valores para o código 63, primeiro quadro
		aadd(aDados[nI], {{63,nVal-nVal61}})
		//--------------------------------------------------------
		
		
		//-------------------- Codigo 64 -------------------------
		//Percorre todos os valores de todas as contas no mês com as contas já existentes antes, tira o valor do 61
		aContas := {}
		nVal := 0		
		
		aadd(aContas,"411111012")
		aadd(aContas,"411111022")
		aadd(aContas,"411111032")
		aadd(aContas,"411111042")		
		aadd(aContas,"411111052")
		aadd(aContas,"411111062")
		aadd(aContas,"411121012")
		aadd(aContas,"411121022")		
		aadd(aContas,"411121032")
		aadd(aContas,"411121042")
		aadd(aContas,"411121052")
		aadd(aContas,"411121062")
				
		//Percorre todos os itens das contas e utiliza função do contábil para retornar os dados
		for nX := 1 to len(aContas)
			nVal += SaldoConta(aContas[nX],STOD(aMesesTrim[nI][1]+aMesesTrim[nI][2]+"31"),"01","1",1,1)
		next nX		
		
		//Adiciona no array principal os valores para o código 64, primeiro quadro
		aadd(aDados[nI], {{64,nVal-nVal61}})
		//--------------------------------------------------------
		
		//------------------- FIM 5º quadro ----------------
						
				
		
		//----------------- Início 6º quadro -------------------------
		// Códigos 65 a 78 - Total de recuperações reconhecidas no mês
		//------------------------------------------------------------		
		//Lista contas a serem buscadas
		//TODO: Desenvolver forma de customizar as contas
		cContas := "'411111013','411111019','411111023','411111029','411111033','411111039',"
		cContas += "'411111043','411111049','411111053','411111059','411111063','411111069',"
		cContas += "'411121013','411121019','411121023','411121029','411121033','411121039',"
		cContas += "'411121043','411121049','411121053','411121059','411121063','411121069'"				
		
		cMesAnt 	:= ""
		cAnoAnt 	:= ""
		cMesOcorr 	:= ""	
		//Fazer a query repetidas vezes para n igual 1 até que n seja igual a 13
		for nY := 0 to 13
			//Cálculo para obter mês e ano corretos			
			if nY > 0
				//Se for da segunda linha em diante
				if cMesAnt == "01"
					//Mes anterior igual a janeiro, diminuo um numero do ano e defino o mês como dezembro (último mês do ano anterior)
					cMesOcorr := AllTrim(STR(Val(cAnoAnt)-1)) + "12"
					cMesAnt := "12"
					cAnoAnt := AllTrim(STR(Val(cAnoAnt)-1))
				else
					//Subtrai um mês para obter os valores da query
					cMesOcorr := cAnoAnt + AllTrim(STRZERO(Val(cMesAnt)-1,2,0))
					cMesAnt := AllTrim(STRZERO(Val(cMesAnt)-1,2,0))
				endif
			else
				//Primeira linha do quadro, utiliza os dados de ano e mês atuais
				cMesAnt := aMesesTrim[nI][2]
				cAnoAnt := aMesesTrim[nI][1]
				cMesOcorr := aMesesTrim[nI][1]+aMesesTrim[nI][2]
			endif
			
			//Buscar a query, agrupar por ano, mês, where feito com base no aMesesTrim[nI][1] <-- ano e aMesesTrim[nI][2] <-- mes					
			cQuery	:= "SELECT BD7_VLRGLO AS VALOR " 
			cQuery	+= "FROM " + RetSqlName("BD7") + " BD7 "		
			
			// Rastreamento Contábil
			cQuery	+= "INNER JOIN "+RetSqlName("CV3")+" CV3 "
			If Upper(TcGetDb()) $ "ORACLE,POSTGRES,DB2,INFORMIX"		
				cQuery	+= "ON NVL(CAST(CV3_RECORI as int),0) = BD7.R_E_C_N_O_  "
			Else
				cQuery	+= "ON CONVERT(Int,CV3_RECORI) = BD7.R_E_C_N_O_ "
			EndIf
			
			// Lançamentos Contábeis
			cQuery	+= "INNER JOIN "+RetSqlName("CT2")+" CT2 "
			If Upper(TcGetDb()) $ "ORACLE,POSTGRES,DB2,INFORMIX"		
				cQuery	+= "ON NVL(CAST(CV3_RECDES as int),0)= CT2.R_E_C_N_O_ "
			Else
				cQuery	+= "ON CONVERT(Int,CV3_RECDES) = CT2.R_E_C_N_O_ "
			EndIf
			
			//------------------ Where ----------------------
			cQuery	+= "WHERE BD7_FILIAL	= '" + xFilial("BD7") + "' "		
			cQuery	+= "AND CV3_FILIAL	= '" + xFilial("CV3") + "' "	
			cQuery	+= "AND CT2_FILIAL	= '" + xFilial("CT2") + "' "
			cQuery += "AND CT2.CT2_DATA BETWEEN '"+aMesesTrim[nI][1]+aMesesTrim[nI][2]+"01' AND '"+aMesesTrim[nI][1]+aMesesTrim[nI][2]+"31' "
			
			if nY == 13 //Data de ocorrência do evento. Para a ultima linha, serão considerados inclusive todos os itens anteriores da base.
				cQuery	+= "AND BD7.BD7_DATPRO <= '" + cMesOcorr + "31' "	
			else
				cQuery	+= "AND BD7.BD7_DATPRO BETWEEN '" + cMesOcorr + "01' AND '" + cMesOcorr + "31' "	
			endif		
			
			cQuery += "AND CT2.CT2_CREDIT IN (" + cContas + ") " //Contas crédito
			cQuery	+= "AND CV3_TABORI		= 'BD7' "
			cQuery += "AND BD7.BD7_FASE IN ('3','4') " 
			cQuery	+= "AND BD7.D_E_L_E_T_	= '' "
			cQuery	+= "AND CV3.D_E_L_E_T_	= '' "
			cQuery	+= "AND CT2.D_E_L_E_T_	= '' "
					
			cQuery	:= ChangeQuery(cQuery)
			dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"TMPMOVPESL",.T.,.F.)
						
			if !TMPMOVPESL->(EoF())
				//Se tiver registro, adiciona no aDadosTemp o codigo correspondente somado com 33 que é o início desse quadro.
				//Ao final do for, será 13 + 65 = 78 que é o último item do quadro.
				aadd(aDadosTemp, {nY + 65, TMPMOVPESL->VALOR})
			else
				//Se não tiver registro, adiciona linha em branco
				aadd(aDadosTemp, {nY + 65, 0}) 
			endif
			
			TMPMOVPESL->(dbCloseArea())
		next nY
		
		//Adiciona no aDados os registros obtidos no 6º quadro
		aadd(aDados[nI], aDadosTemp)
		aDadosTemp := {}
		//------------------- FIM 6º quadro ----------------
		
		
		
		//----------------- Início 7º quadro ---------------
		// Código 79 - PEONA
		//--------------------------------------------------
		aContas := {}
		aadd(aContas,"211119041")
		aadd(aContas,"211129041")
		aadd(aContas,"231119041")
		aadd(aContas,"231129041")
		
		nVal := 0
		
		//Percorre todos os itens das contas e utiliza função do contábil para retornar os dados
		for nX := 1 to len(aContas)
			nVal += SaldoConta(aContas[nX],STOD(aMesesTrim[nI][1]+aMesesTrim[nI][2]+"31"),"01","1",1,1)
		next nX
		
		//Adiciona no array principal os valores para o código 79, primeiro quadro
		//aMesesTrim[nI][1] = Ano
		//aMesesTrim[nI][2] = Mês
		aadd(aDados[nI], {{79,nVal}})
		//------------------- FIM 7º quadro ----------------
	
	//Incrementa a régua	
	IncProc()
			
	next nI //Proximo mês	
else
	//Monta aDados de acordo com padrão esperado na central de obrigações do Protheus. Implementação futura
endif


return aDados

//-------------------------------------------------------------------
/*/{Protheus.doc} PLDMOVPCSV
Função responsável por gerar o CSV a partir dos dados obtidos na função 

@author  Rodrigo Morgon
@version P12
@since   03/02/2017
@param   aDados, array, dados considerados para gerar o CSV

@return  nil, resultado da função é o .CSV gerado na pasta do server.
/*/
//-------------------------------------------------------------------
static function PLDMOVPCSV(aDados, aMesesTrim)

	local nLenMeses := 0
	local cMesesHead := ""
	local nI := 1
	
	cDirCsv := cGetFile("TOTVS","Selecione o diretorio",,"",.T.,GETF_OVERWRITEPROMPT + GETF_NETWORKDRIVE + GETF_LOCALHARD + GETF_RETDIRECTORY)
	nFileCsv := FCreate(cDirCsv+"DIOPS_Movimentacao_PESL.csv",0,,.F.)
	
	//Formato
	//aDados[nMes][nQuadro]
	//		nQuadro == 1: Saldo inicial do mês 													(linha)
	//		nQuadro == 2: Total pago no mês 														(array)
	//		nQuadro == 3: Total dos novos avisos reconhecidos no mês							(array)
	//		nQuadro == 4: Baixa de evento por glosa referentes a eventos ocorridos no mês  	(array)
	//		nQuadro == 5: Saldo final da PSL relacionados a contratos em pós-pagamento (+)	(linha)
	//		nQuadro == 6: Saldo final da PSL														(linha)
	//		nQuadro == 7: Total dos eventos ocorridos, avisados e pagos dentro do mês e... 	(linha)
	//		nQuadro == 8: Total das glosas reconhecidas no mês que não tenham transitado...	(linha)
	//		nQuadro == 9:	Outras recuperações referentes a eventos ocorridos no mês			(array)
	//		nQuadro == 10: PEONA																		(linha)
	
	
	//Cria arquivo CSV
	If nFileCsv > 0
		//Monta título
		FWrite(nFileCSV,"Movimentação da Provisão de Eventos/Sinistros a Liquidar"+CRLF)
		
		nLenMeses := len(aMesesTrim)
		
		for nI := 1 to nLenMeses
			cMesesHead += aMesesTrim[nI][2] + "/" + aMesesTrim[nI][1] + ";"
		next nI
		
		//No cabeçalho, irá incluir os meses referenciados no relatório
		FWrite(nFileCSV,"Código;Descrição;" + cMesesHead + CRLF) //Pegar meses para iterar
		
		//Para montar as linhas do relatório, altero a ordem do array para escrever cada linha.
		FWrite(nFileCSV,"0;Saldo Início do mês;" + RetValPESL(aDados,nLenMeses,1,1) + CRLF)
		FWrite(nFileCSV,"29;Total de eventos pagos no mês para os eventos avisados no mês;" + RetValPESL(aDados,nLenMeses,2,1) + CRLF)
		FWrite(nFileCSV,"30;Total de eventos pagos no mês para os eventos avisados no mês n-1;" + RetValPESL(aDados,nLenMeses,2,2) + CRLF)
		FWrite(nFileCSV,"31;Total de eventos pagos no mês para os eventos avisados no mês n-2;" + RetValPESL(aDados,nLenMeses,2,3) + CRLF)
		FWrite(nFileCSV,"32;Total de eventos pagos no mês para os eventos avisados no mês n-3 e anteriores a essa data;" + RetValPESL(aDados,nLenMeses,2,4) + CRLF)		
		FWrite(nFileCSV,"33;Novos avisos referentes a eventos ocorridos no mês;" + RetValPESL(aDados,nLenMeses,3,1) + CRLF)
		FWrite(nFileCSV,"34;Novos avisos referentes a eventos ocorridos no mês n-1;" + RetValPESL(aDados,nLenMeses,3,2) + CRLF)
		FWrite(nFileCSV,"35;Novos avisos referentes a eventos ocorridos no mês n-2;" + RetValPESL(aDados,nLenMeses,3,3) + CRLF)
		FWrite(nFileCSV,"36;Novos avisos referentes a eventos ocorridos no mês n-3;" + RetValPESL(aDados,nLenMeses,3,4) + CRLF)
		FWrite(nFileCSV,"37;Novos avisos referentes a eventos ocorridos no mês n-4;" + RetValPESL(aDados,nLenMeses,3,5) + CRLF)
		FWrite(nFileCSV,"38;Novos avisos referentes a eventos ocorridos no mês n-5;" + RetValPESL(aDados,nLenMeses,3,6) + CRLF)
		FWrite(nFileCSV,"39;Novos avisos referentes a eventos ocorridos no mês n-6;" + RetValPESL(aDados,nLenMeses,3,7) + CRLF)
		FWrite(nFileCSV,"40;Novos avisos referentes a eventos ocorridos no mês n-7;" + RetValPESL(aDados,nLenMeses,3,8) + CRLF)
		FWrite(nFileCSV,"41;Novos avisos referentes a eventos ocorridos no mês n-8;" + RetValPESL(aDados,nLenMeses,3,9) + CRLF)
		FWrite(nFileCSV,"42;Novos avisos referentes a eventos ocorridos no mês n-9;" + RetValPESL(aDados,nLenMeses,3,10) + CRLF)
		FWrite(nFileCSV,"43;Novos avisos referentes a eventos ocorridos no mês n-10;" + RetValPESL(aDados,nLenMeses,3,11) + CRLF)
		FWrite(nFileCSV,"44;Novos avisos referentes a eventos ocorridos no mês n-11;" + RetValPESL(aDados,nLenMeses,3,12) + CRLF)
		FWrite(nFileCSV,"45;Novos avisos referentes a eventos ocorridos no mês n-12;" + RetValPESL(aDados,nLenMeses,3,13) + CRLF)
		FWrite(nFileCSV,"46;Novos avisos referentes a eventos ocorridos no mês n-13 e anteriores a essa data;" + RetValPESL(aDados,nLenMeses,3,14) + CRLF)
		FWrite(nFileCSV,"47;Baixa de evento por glosa referentes a eventos ocorridos no mês;" + RetValPESL(aDados,nLenMeses,4,1) + CRLF)
		FWrite(nFileCSV,"48;Baixa de evento por glosa referentes a eventos ocorridos no mês n-1;" + RetValPESL(aDados,nLenMeses,4,2) + CRLF)
		FWrite(nFileCSV,"49;Baixa de evento por glosa referentes a eventos ocorridos no mês n-2;" + RetValPESL(aDados,nLenMeses,4,3) + CRLF)
		FWrite(nFileCSV,"50;Baixa de evento por glosa referentes a eventos ocorridos no mês n-3;" + RetValPESL(aDados,nLenMeses,4,4) + CRLF)
		FWrite(nFileCSV,"51;Baixa de evento por glosa referentes a eventos ocorridos no mês n-4;" + RetValPESL(aDados,nLenMeses,4,5) + CRLF)
		FWrite(nFileCSV,"52;Baixa de evento por glosa referentes a eventos ocorridos no mês n-5;" + RetValPESL(aDados,nLenMeses,4,6) + CRLF)
		FWrite(nFileCSV,"53;Baixa de evento por glosa referentes a eventos ocorridos no mês n-6;" + RetValPESL(aDados,nLenMeses,4,7) + CRLF)
		FWrite(nFileCSV,"54;Baixa de evento por glosa referentes a eventos ocorridos no mês n-7;" + RetValPESL(aDados,nLenMeses,4,8) + CRLF)
		FWrite(nFileCSV,"55;Baixa de evento por glosa referentes a eventos ocorridos no mês n-8;" + RetValPESL(aDados,nLenMeses,4,9) + CRLF)
		FWrite(nFileCSV,"56;Baixa de evento por glosa referentes a eventos ocorridos no mês n-9;" + RetValPESL(aDados,nLenMeses,4,10) + CRLF)
		FWrite(nFileCSV,"57;Baixa de evento por glosa referentes a eventos ocorridos no mês n-10;" + RetValPESL(aDados,nLenMeses,4,11) + CRLF)
		FWrite(nFileCSV,"58;Baixa de evento por glosa referentes a eventos ocorridos no mês n-11;" + RetValPESL(aDados,nLenMeses,4,12) + CRLF)
		FWrite(nFileCSV,"59;Baixa de evento por glosa referentes a eventos ocorridos no mês n-12;" + RetValPESL(aDados,nLenMeses,4,13) + CRLF)
		FWrite(nFileCSV,"60;Baixa de evento por glosa referentes a eventos ocorridos no mês n-13 e anteriores a essa data;" + RetValPESL(aDados,nLenMeses,4,14) + CRLF)
		FWrite(nFileCSV,"61;Saldo final da PSL relacionados a contratos em pós-pagamento (+);" + RetValPESL(aDados,nLenMeses,5,1) + CRLF)
		FWrite(nFileCSV,"62;Saldo final da PSL;" + RetValPESL(aDados,nLenMeses,6,1) + CRLF)
		FWrite(nFileCSV,"63;Total dos eventos ocorridos, avisados e pagos dentro do mês e que não tenham transitado pela Provisão de Sinistros a Liquidar;" + RetValPESL(aDados,nLenMeses,7,1) + CRLF)
		FWrite(nFileCSV,"64;Total das glosas reconhecidas no mês que não tenham transitado pela Provisão de Sinistros a Liquidar;" + RetValPESL(aDados,nLenMeses,8,1) + CRLF)
		FWrite(nFileCSV,"65;Outras recuperações referentes a eventos ocorridos no mês;" + RetValPESL(aDados,nLenMeses,9,1) + CRLF)
		FWrite(nFileCSV,"66;Outras recuperações referentes a eventos ocorridos no mês n-1;" + RetValPESL(aDados,nLenMeses,9,2) + CRLF)
		FWrite(nFileCSV,"67;Outras recuperações referentes a eventos ocorridos no mês n-2;" + RetValPESL(aDados,nLenMeses,9,3) + CRLF)
		FWrite(nFileCSV,"68;Outras recuperações referentes a eventos ocorridos no mês n-3;" + RetValPESL(aDados,nLenMeses,9,4) + CRLF)
		FWrite(nFileCSV,"69;Outras recuperações referentes a eventos ocorridos no mês n-4;" + RetValPESL(aDados,nLenMeses,9,5) + CRLF)
		FWrite(nFileCSV,"70;Outras recuperações referentes a eventos ocorridos no mês n-5;" + RetValPESL(aDados,nLenMeses,9,6) + CRLF)
		FWrite(nFileCSV,"71;Outras recuperações referentes a eventos ocorridos no mês n-6;" + RetValPESL(aDados,nLenMeses,9,7) + CRLF)
		FWrite(nFileCSV,"72;Outras recuperações referentes a eventos ocorridos no mês n-7;" + RetValPESL(aDados,nLenMeses,9,8) + CRLF)
		FWrite(nFileCSV,"73;Outras recuperações referentes a eventos ocorridos no mês n-8;" + RetValPESL(aDados,nLenMeses,9,9) + CRLF)
		FWrite(nFileCSV,"74;Outras recuperações referentes a eventos ocorridos no mês n-9;" + RetValPESL(aDados,nLenMeses,9,10) + CRLF)
		FWrite(nFileCSV,"75;Outras recuperações referentes a eventos ocorridos no mês n-10;" + RetValPESL(aDados,nLenMeses,9,11) + CRLF)
		FWrite(nFileCSV,"76;Outras recuperações referentes a eventos ocorridos no mês n-11;" + RetValPESL(aDados,nLenMeses,9,12) + CRLF)
		FWrite(nFileCSV,"77;Outras recuperações referentes a eventos ocorridos no mês n-12;" + RetValPESL(aDados,nLenMeses,9,13) + CRLF)
		FWrite(nFileCSV,"78;Outras recuperações referentes a eventos ocorridos no mês n-13 e anteriores a essa data;" + RetValPESL(aDados,nLenMeses,9,14) + CRLF)
		FWrite(nFileCSV,"79;PEONA;" + RetValPESL(aDados,nLenMeses,10,1) + CRLF)
				
		FClose(nFileCSV)
		
		MsgInfo("Arquivo gerado com sucesso: " + cDirCsv + "DIOPS_Movimentacao_PESL.csv","TOTVS")
	Else
		MsgAlert("Não foi possível criar o arquivo " + cDirCsv + "DIOPS_Movimentacao_PESL","TOTVS")
	EndIf
return

//-------------------------------------------------------------------
/*/{Protheus.doc} CalcTrimes
Calcula os meses e anos de cada trimestre informado na busca

@author  Rodrigo Morgon
@version P12
@since   08/02/2017

@return  aMesesTrim, array de meses e anos baseado no trimestre
/*/
//-------------------------------------------------------------------
static function CalcTrimes()

local aMesesTrim := {}

do case
	case mv_par01 == "1"
		aadd(aMesesTrim, {mv_par02,"01"}) //Jan
		aadd(aMesesTrim, {mv_par02,"02"}) //Fev
		aadd(aMesesTrim, {mv_par02,"03"}) //Mar
	case mv_par01 == "2"
		aadd(aMesesTrim, {mv_par02,"04"}) //Abr
		aadd(aMesesTrim, {mv_par02,"05"}) //Mai
		aadd(aMesesTrim, {mv_par02,"06"}) //Jun
	case mv_par01 == "3"
		aadd(aMesesTrim, {mv_par02,"07"}) //Jul
		aadd(aMesesTrim, {mv_par02,"08"}) //Ago
		aadd(aMesesTrim, {mv_par02,"09"}) //Set
	case mv_par01 == "4"	
		aadd(aMesesTrim, {mv_par02,"10"}) //Out
		aadd(aMesesTrim, {mv_par02,"11"}) //Nov
		aadd(aMesesTrim, {mv_par02,"12"}) //Dez
endcase

return aMesesTrim

//-------------------------------------------------------------------
/*/{Protheus.doc} RetValPESL
Retorna os dados de cada linha dos quadros de acordo com a linha solicitada.

@author  Rodrigo Morgon
@version P12
@since   08/02/2017

@return  cRetValPESL, valor da linha com todas as colunas de todos os meses solicitados
/*/
//-------------------------------------------------------------------
static function RetValPESL(aDados,nLenMeses,nQuadro,nLinha)

local cRetValPESL := ""
local nX := 0

default aDados := {}
default nLenMeses := 0
default nQuadro := 1
default nLinha := 1

//		nQuadro == 1: Saldo inicial do mês 													(linha / array de 1)
//		nQuadro == 2: Total pago no mês 														(array)
//		nQuadro == 3: Total dos novos avisos reconhecidos no mês							(array)
//		nQuadro == 4: Baixa de evento por glosa referentes a eventos ocorridos no mês  	(array)
//		nQuadro == 5: Saldo final da PSL relacionados a contratos em pós-pagamento (+)	(linha / array de 1)
//		nQuadro == 6: Saldo final da PSL														(linha / array de 1)
//		nQuadro == 7: Total dos eventos ocorridos, avisados e pagos dentro do mês e... 	(linha / array de 1)
//		nQuadro == 8: Total das glosas reconhecidas no mês que não tenham transitado...	(linha / array de 1)
//		nQuadro == 9:	Outras recuperações referentes a eventos ocorridos no mês			(array)
//		nQuadro == 10: PEONA																		(linha / array de 1)

if !empty(aDados) .and. nLenMeses > 0
	for nX := 1 to nLenMeses
		//Percorre todos os registros de todos os meses e adiciona na string para retorno
		cRetValPESL += AllTrim(Str(aDados[nX][nQuadro][nLinha][2])) + ";"
	next nX
endif

return cRetValPESL