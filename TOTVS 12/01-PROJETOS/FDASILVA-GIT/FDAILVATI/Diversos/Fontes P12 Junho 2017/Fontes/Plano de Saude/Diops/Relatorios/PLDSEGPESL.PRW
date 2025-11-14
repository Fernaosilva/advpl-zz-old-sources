#INCLUDE "PROTHEUS.CH"
#INCLUDE "PLDSEGPESL.CH"
                               
/*/{Protheus.doc} PLDSEGPESL
Diops Saldo da Provisão de Eventos/Sinistros a liquidar

@author Karine Riquena Limp
@since 06/02/2017
@version 12

/*/
Function PLDSEGPESL()
LOCAL aReg := {} 	
Local dDtIni 
Local dDtFim 

/*	Parâmetros:
		MV_PAR01: Mes de referência
		MV_PAR02: Ano de referência
		MV_PAR03: Dias de aviso: (0=30 dias;1=60 dias)
		MV_PAR04: Código da empresa
	*/
	
	If Pergunte("PLDSEGPESL", .T.)
	
		dDtIni := STOD(alltrim(str(MV_PAR02))+alltrim(strzero(MV_PAR01-(MV_PAR03-1),2))+'01')
		dDtFim := LastDay(STOD(alltrim(str(MV_PAR02))+alltrim(strzero(MV_PAR01,2))+'01'))
		
		//Se é mês referência janeiro
		if MV_PAR01 == 1 
			//se o MV_PAR03 é 30 dias então é o proprio mês, senão é o mês anterior
			//30 dias = 01/01/20xx até 31/01/20xx
			//60 dias = 01/12/20xx até 31/01/20xx
			
			dDtIni := STOD(alltrim(str(MV_PAR02))+iif(MV_PAR03 == 1, '01', '12')+'01')
		endIf
		
		
		//Faz busca dos registros
		processa({|| aReg := PLSegPESL(dDtIni, dDtFim) }, STR0001/*"Aguarde"*/, STR0002 /*"Gerando dados..."*/, .t.)
		if aReg[1]+aReg[2] > 0
			
			//Monta esquema CSV
			aReg := SegToArray(aReg)
			
			If Len(aReg) > 0
				PLSCSVPESL(aReg)
			EndIf	
			
		Else
			msgAlert(STR0003)/*"Não foram encontrados registros para gerar o quadro DIOPS de Saldo da Provisão de Eventos/Sinistros a liquidar"*/
		EndIf		
	EndIf
	
Return

/*/{Protheus.doc} PLSegPESL
Query Segregação dos dados

@author Karine Riquena Limp
@since 06/02/2017
@version 12

/*/
Function PLSegPESL(dDtIni, dDtFim)
Local nVlrLastDays := 0
Local nVlrRemaining := 0
Local nQtdBen := PLQtdBen()
Local aValores := {}

aValores := PLCREDPESL(dDtIni, dDtFim)
aValores := PLDEBPESL(dDtIni, dDtFim, aValores[1],aValores[2])

nVlrLastDays := aValores[1]
nVlrRemaining := aValores[2]

Return {nVlrLastDays, nVlrRemaining, nQtdBen}

/*/{Protheus.doc} PLCREDPESL
Query para o saldo das contas crédito da PESL
@author Karine Riquena Limp
@since 13/02/2017
@version 12

/*/
Static Function PLCREDPESL(dDtIni, dDtFim)
		
Local cSql := ""
Local nVlrLastDays := 0
Local nVlrRemaining := 0
	
//Contas crédito na CT2 que ainda estão em aberto
cSql += " SELECT "
cSql += " SUM(CT2_VALOR) AS VALOR, "
cSql += " (CASE WHEN CT2_DATA >= '" + DTOS(dDtIni) + "' THEN 1 ELSE 0 END) AS DIAS "
cSql += " FROM " + RetSqlName("CT2") + " CT2 "
cSql += " WHERE "
cSql += " CT2_FILIAL = '" + XFILIAL('CT2') + "' "
cSql += " AND CT2.CT2_LP = '9CN' "
cSql += " AND CT2.D_E_L_E_T_ = ' ' "
cSql += " AND CT2.CT2_DATA <= '" + DTOS(dDtFim) + "' " 
cSql += " AND SUBSTRING(CT2_CREDIT,1,9) "
cSql += " IN('211119021','211119022','211119024', "
cSql += " '211119031','211119032','211119033','211119034','211119035', "
cSql += " '211129022','211129023', "
cSql += " '211129031','211129032','211129033','211129034','211129035', "
cSql += " '231119021','231119022', "
cSql += " '231119031','231119032','231119033','231119034','231119035', "
cSql += " '231129022', "
cSql += " '231129031','231129032','231129033','231129034','231129035') "
cSql += "  GROUP BY "
cSql += "  (CASE WHEN CT2_DATA >= '" + DTOS(dDtIni) + "' THEN 1 ELSE 0 END) "

cSql := ChangeQuery(cSql)

If Select("CREDPESL") > 0
	CREDPESL->(dbSelectArea("CREDPESL"))
	CREDPESL->(dbCloseArea())
EndIf
		
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cSql),"CREDPESL",.T.,.F.)
CREDPESL->(dbSelectArea("CREDPESL"))

CREDPESL->(dbGoTop())

ProcRegua(CREDPESL->(RecCount())) 

CREDPESL->(dbGoTop())

While CREDPESL->(!EOF())		
	IncProc(STR0004) /*"Processando registros em aberto..."*/
	if CREDPESL->DIAS == 1
		nVlrLastDays += CREDPESL->VALOR
	else
		nVlrRemaining += CREDPESL->VALOR
	endIf	
	CREDPESL->(dbSkip())			
EndDo	

CREDPESL->(dbCloseArea())

Return {nVlrLastDays, nVlrRemaining}

/*/{Protheus.doc} PLDEBPESL
Query para pegar as contas dédito da PESL e substrair do saldo encontrado
nas contas crédito de acordo com a data de conhecimento do evento
@author Karine Riquena Limp
@since 13/02/2017
@version 12

/*/
Static Function PLDEBPESL(dDtIni, dDtFim, nVlrLastDays,nVlrRemaining)
		
Local cSql := ""
Local nVlrTitNeg := 0
Local lNeg := .F.
Local dDtMaior 
Local dDtMenor  
Local nVlrEvento := 0
Local cCodOpe := PLSINTPAD()

//Contas débito na CT2 
cSql += " SELECT "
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
cSql += " AND CT2.D_E_L_E_T_ = ' ' "
cSql += " AND CV3.D_E_L_E_T_ = ' ' "
cSql += " AND CT2.CT2_LP = '9BD' "
cSql += " AND CV3.CV3_TABORI = 'SE5' "
cSql += " AND SUBSTRING(CT2_DEBITO,1,9) "
cSql += " IN('211119021','211119022','211119024', "
cSql += " '211119031','211119032','211119033','211119034','211119035', "
cSql += " '211129022','211129023', "
cSql += " '211129031','211129032','211129033','211129034','211129035', "
cSql += " '231119021','231119022', "
cSql += " '231119031','231119032','231119033','231119034','231119035', "
cSql += " '231129022', "
cSql += " '231129031','231129032','231129033','231129034','231129035') "

cSql := ChangeQuery(cSql)

If Select("DEBPESL") > 0
	DEBPESL->(dbSelectArea("DEBPESL"))
	DEBPESL->(dbCloseArea())
EndIf
		
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cSql),"DEBPESL",.T.,.F.)
DEBPESL->(dbSelectArea("DEBPESL"))
DEBPESL->(dbGoTop())

ProcRegua(DEBPESL->(RecCount())) 

DEBPESL->(dbGoTop())

SE2->(dbSetOrder(1)) //E2_PREFIXO+E2_NUM+E2_PARCELA+E2_TIPO+E2_FORNECE+E5_LOJA

While DEBPESL->(!EOF())		
	
	IncProc(STR0005)/*"Processando registros baixados..."*/
	//busco o título, pois preciso ver em qual período aconteceu o evento,
	//e preciso assegurar que ele foi baixado mesmo
	//se foi nos últimos 30/60 dias ou se foi a mais de 30/60 dias para subtrair do saldo certo
	SE5->(dbGoTo(val(DEBPESL->CV3_RECORI)))
	SE2->(msSeek(xFilial("SE2")+SE5->(E5_PREFIXO+E5_NUMERO+E5_PARCELA+E5_TIPO+E5_CLIFOR+E5_LOJA)))
	
	//Com a função saldotit eu asseguro se o titulo está baixado mesmo, se não estiver baixado
	//significa que está em aberto e eu tenho que manter o saldo da PEL
	//Verifico se o titulo foi negociado, se foi, vou desconsiderar, 
	//pq dps vou pegar o debito da parcela que estará contabilizada
	
	FI8->(dbSetOrder(1)) //FI8_PRFORI+FI8_NUMORI+FI8_PARORI+FI8_TIPORI+FI8_FORORI+FI8_LOJORI
	FI8->(dbGoTop())
	if !FI8->(msSeek(xFilial("FI8")+SE2->(E2_PREFIXO+E2_NUM+E2_PARCELA+E2_TIPO+E2_FORNECE+E2_LOJA))) .AND. ;
		!(SaldoTit( SE2->E2_PREFIXO, SE2->E2_NUM, SE2->E2_PARCELA, SE2->E2_TIPO, SE2->E2_NATUREZ, 'P', SE2->E2_FORNECE, 1, ,;
				dDtFim,SE2->E2_LOJA,,Nil,1) > 0)

		//verifico se a data do CT2 é anterior ao período dos meus últimos 30/60 dias, 
		//pois não é possível a liquidação do evento antes da data do conhecimento
		if(stod(DEBPESL->CT2_DATA) < dDtIni)
			
			nVlrRemaining -= DEBPESL->CT2_VALOR
			
		else
					
			FI8->(dbSetOrder(2)) //FI8_PRFDES+FI8_NUMDES+FI8_PARDES+FI8_TIPDES+FI8_FORDES+FI8_LOJDES
			FI8->(dbGoTop())
			
			//verifico se é um título de negociação para fazer o valor proporcional, aqui é a parcela e não o tit origem
			if(FI8->(msSeek(xFilial("FI8")+SE2->(E2_PREFIXO+E2_NUM+E2_PARCELA+E2_TIPO+E2_FORNECE+E2_LOJA))))
			
				lNeg := .T.
				nVlrTitNeg := SE2->E2_VALOR
				//posiciono no titulo origem
				SE2->(msSeek(xFilial("SE2")+FI8->(FI8_PRFORI+FI8_NUMORI+FI8_PARORI+FI8_TIPORI+FI8_FORORI+FI8_LOJORI)))
			
			else
			
				lNeg := .F.
				nVlrTitNeg := 0
			
			endIf
		
			//verifico se no meu título eu tenho eventos que foram conhecidos nos últimos 30/60 dias e 
			//eventos que foram conhecidos há mais de 30/60 dias
			//se eu tiver eventos em apenas um período, não preciso nem olhar o BD7, só pegar o CT2_VALOR da
			//conta debito e subtrair do saldo certo
			//mas se eu tiver eventos nos dois períodos eu preciso subtrair cada um do seu saldo
			cSql := " SELECT "
			cSql += " BD7_DTDIGI, "
			cSql += " BD7_VLRAPR,
			cSql += " BD7_VLRPAG "
			
			cSql += " FROM " + RetSqlName("SD1") + " SD1 "
			
			cSql += " INNER JOIN " + PLSSQLNAME("SC7") + " SC7 " 
          	cSql += "   ON C7_FILIAL = D1_FILIAL "  
          	cSql += "   AND C7_NUM   = D1_PEDIDO "  
          	cSql += "   AND C7_ITEM  = D1_ITEMPC "
          	cSql += "   AND SC7.D_E_L_E_T_ = ' ' "   
          	//fornc
          	//loja              
			
			cSql += " INNER JOIN " + PLSSQLNAME("BD7") + " BD7 " 
          	cSql += "   ON BD7_FILIAL = '" + xFilial("BD7") + "' "
          	cSql += "   AND BD7_CODOPE = '" + cCodOpe + "' "
          	cSql += "   AND BD7_CODLDP <> '" + PLSRETLDP(9) + "' "
          	cSql += "   AND BD7_OPELOT = C7_PLOPELT " 
          	cSql += "   AND BD7_NUMLOT = C7_LOTPLS "  
          	cSql += "   AND BD7_SITUAC <> '2' " // 1 - Ativo / 2 - Cancelado / 3 - Bloqueado
          	cSql += "   AND BD7.D_E_L_E_T_ = ' ' "
			                
			
			cSql += " WHERE "
			cSql += "   D1_FILIAL      	   = '" + xFilial("SD1") + "' "
          	cSql += "   AND D1_DOC         = '" + SE2->E2_NUM + "' "
          	cSql += "   AND D1_FORNECE     = '" + SE2->E2_FORNECE + "' "   
          	cSql += "   AND D1_LOJA        = '" + SE2->E2_LOJA + "' "
          	cSql += "   AND D1_DTDIGIT     = '" + DTOS(SE2->E2_EMIS1) + "' "

			cSql += " ORDER BY BD7_DTDIGI ASC "
		
			cSql := ChangeQuery(cSql)
		
			If Select("EVEPESL") > 0
				EVEPESL->(dbSelectArea("EVEPESL"))
				EVEPESL->(dbCloseArea())
			EndIf
		
			dbUseArea(.T.,"TOPCONN",TcGenQry(,,cSql),"EVEPESL",.T.,.F.)
			EVEPESL->(dbSelectArea("EVEPESL"))
			EVEPESL->(dbGoTop())
		
			//como está ordenado por data, se a primeira e a ultima data estiverem no mesmo
			//periodo, sei que não preciso percorrer o while da query para segregar os valores
			if EVEPESL->(!EOF())	
				dDtMenor := EVEPESL->BD7_DTDIGI
				//se a minha menor data da BD7 já está dentro do meu período dos ultimos dias não preciso nem olhar a maior data
				if(stod(dDtMenor) >= dDtIni)
					nVlrLastDays -= DEBPESL->CT2_VALOR
				else
					//se a menor data não estiver no período dos ultimos dias
					//preciso olhar se a maior data também não está no período, pq ai só subtraio do saldo a mais de 30/60 dias
					EVEPESL->(dbGoBottom())
					dDtMaior := EVEPESL->BD7_DTDIGI
				
					if(stod(dDtMaior) < dDtIni)
				
						nVlrRemaining -= DEBPESL->CT2_VALOR
					
					else
					
						//esse else significa que eu tenho eventos nos dois períodos, então preciso
						//olha a data do conhecimento de cada um deles para subtrair do valor certo
						EVEPESL->(dbGoTop())
					
						While EVEPESL->(!EOF())	
					
							nVlrEvento := iif(EVEPESL->BD7_VLRAPR > 0, EVEPESL->BD7_VLRAPR, EVEPESL->BD7_VLRPAG)
						
							//se for negociação, pego o valor proporcional do evento
							if lNeg
								nVlrEvento := (nVlrEvento/SE2->E2_VALOR)*nVlrTitNeg							
							endIf
											
							if(stod(EVEPESL->BD7_DTDIGI) >= dDtIni)
								nVlrLastDays -= nVlrEvento
							else
								nVlrRemaining -= nVlrEvento
							endIf
						
							EVEPESL->(dbSkip())
						
						EndDo
					
					endIf
				
				endIf
			
			endIf	
		
		endIf
	
	endIf
	
	DEBPESL->(dbSkip())		
		
EndDo	

DEBPESL->(dbCloseArea())

If Select("EVEPESL") > 0
	EVEPESL->(dbSelectArea("EVEPESL"))
	EVEPESL->(dbCloseArea())
EndIf

Return {nVlrLastDays, nVlrRemaining}

/*/{Protheus.doc} PLQtdBen
Query para buscar a quantidade de beneficiários ativos na data 31/12 
do ano anterior ao ano da data referência

@author Karine Riquena Limp
@since 06/02/2017
@version 12

/*/
Static Function PLQtdBen()
	
	/*	Parâmetros:
		MV_PAR01: Mes de referência
		MV_PAR02: Ano de referência
		MV_PAR03: Dias de aviso: (0=30 dias;1=60 dias)
	*/
	
Local cSql := ""
Local cMotBloExc := GETNEWPAR("MV_PLBLOEX", "")
Local aMotBloExc := {}
Local nI := 1
Local cData := ALLTRIM(STR(MV_PAR02-1))+'1231'

cSql += " SELECT "
		
cSql += "	COUNT(*) AS QTDE "
                                                   
cSql += " FROM " + RetSqlName("BA1") + "  BA1 "

cSql += " LEFT JOIN " + RetSqlName("BCA") + " BCA "

cSql += " ON( " 
cSql += " BCA.BCA_FILIAL ='" + xFilial("BCA") + "' "
cSql += " AND BCA.BCA_MATRIC = (BA1_CODINT || BA1_CODEMP || BA1_MATRIC) "
cSql += " AND BCA.BCA_TIPREG = BA1.BA1_TIPREG "
cSql += " AND BCA.BCA_TIPO = '0' "
cSql += " AND ((BCA_DATA = ' ' OR BCA_DATA >= '" + cData + "') "
cSql += " OR (BCA.R_E_C_N_O_ = (SELECT MAX(R_E_C_N_O_) FROM " + RetSqlName("BCA") + "  WHERE BCA_DATA <= '" + cData  + "'  AND BCA_MATRIC = BA1_CODINT || BA1_CODEMP || BA1_MATRIC AND BCA_TIPREG = BA1_TIPREG AND D_E_L_E_T_= ' ') "


if !empty(cMotBloExc)
	
	aMotBloExc := Separa(cMotBloExc, ",")
	cMotBloExc := ""
	
	for nI := 1 to len(aMotBloExc)
		cMotBloExc += "'" + aMotBloExc[nI] + "',"
	next nI
	
	cMotBloExc := left(cMotBloExc, (len(cMotBloExc)-1))
	
	cSql += "	AND BCA_MOTBLO NOT IN (" + cMotBloExc + ") "
	
endIf

cSql += " ) ) "


cSql += " AND BCA.D_E_L_E_T_ = ' ' "
cSql += " ) "

cSql += " WHERE BA1_FILIAL= '" + xFilial("BA1") + "' "
cSql += " AND BA1_DATINC <= '" + cData + "' "
If !Empty(MV_PAR04)
	cSql += " AND BA1.BA1_CODEMP = '" + MV_PAR04 + "' "
EndIf
cSql += " AND BA1.D_E_L_E_T_ = ' ' "

cSql := ChangeQuery(cSql)

If Select("QTDBEN") > 0
	QTDBEN->(dbSelectArea("QTDBEN"))
	QTDBEN->(dbCloseArea())
EndIf
		
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cSql),"QTDBEN",.T.,.F.)
QTDBEN->(dbSelectArea("QTDBEN"))

Return iif(QTDBEN->(!EOF()),QTDBEN->QTDE ,0 )

//-------------------------------------------------------------------
/*/{Protheus.doc} SegToArray
Converte o arquivo temporário em array de dados para posterior criação do arquivo CSV.

@author	Karine Riquena Limp
@since		06/02/2017
@version	P12
/*/
//-------------------------------------------------------------------
Static Function SegToArray(aReg)

	Local aDados := {}
	Local nI := 0
	Local nQtdBen := PLQtdBen()
	Local nVlrLastDays := 0
	Local nVlrRemaining := 0
	Local nVlrTotal := 0
	Local cQtdDias := iif(MV_PAR03 == 1, "30", "60")
	
	aadd(aDados, STR0006 + ";" + STR0007 + " " + cQtdDias + " " + STR0008 + ";" + STR0009 + " " + cQtdDias + " " + STR0008 + ";" + STR0010)	
	nVlrTotal := aReg[1] + aReg[2]
	
	aadd(aDados, ALLTRIM(STR(aReg[3])) + ";" + alltrim(TRANSFORM(ROUND(aReg[1],2),"@E 999,999,999.99")) + ";" + alltrim(TRANSFORM(ROUND(aReg[2],2),"@E 999,999,999.99")) + ";" + alltrim(TRANSFORM(ROUND(nVlrTotal,2),"@E 999,999,999.99")) )
	
	
Return aDados    

//-------------------------------------------------------------------
/*/{Protheus.doc} PLSCSVPESL
Monta arquivo CSV com o layout definido a partir da busca do saldo da PESL

@author	Karine Riquena Limp
@since		06/02/2017
@version	P12
/*/
//-------------------------------------------------------------------
Function PLSCSVPESL(aReg)

	Local cDirCsv 	:= ""
	Local nFileCsv 	:= 0
	Local cTitulo 	:= ""
	Local nI 			:= 1
	Local cFileName	:= STR0011 + alltrim(strZero(MV_PAR01,2)) + "-" + alltrim(str(MV_PAR02)) + ".csv"
	Local cCabec		:= STR0012 + ": " + alltrim(strZero(MV_PAR01,2)) + "/" + alltrim(str(MV_PAR02)) + "."
	
	//Gera arquivo CSV
	PLSGerCSV(cFileName, cCabec, aReg)	
Return                