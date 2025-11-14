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
Local dDatDe	:= CtoD('')
Local dDatRef	:= CtoD('')

/*	Parâmetros:
		MV_PAR01: Mes de referência
		MV_PAR02: Ano de referência
*/

If Pergunte("PLDSEGPESL", .T.)

	dDatRef := LastDay(STOD(alltrim(str(MV_PAR02))+alltrim(strzero(MV_PAR01,2))+'01'))
	// Obrigatoriedade de apresentação de dados até 36 meses anteriores
	dDatDe	:= FirstDay( dDatRef - (36*30) )
	//Faz busca dos registros
	Processa({|| aReg := PLSEGPESL(dDatDe, dDatRef, .T. ) }, STR0001/*"Aguarde"*/, STR0002 /*"Gerando dados..."*/, .t.)

	// Se não ocorreu erro e retornou algum valor da PESL ou quantidade de beneficiarios 
	If aReg[1] .and. aReg[2,1]+aReg[2,2]+aReg[2,3] > 0
		//Monta esquema CSV
		aReg := SegToArray(aReg[2])
		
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
@version 12 ++RogerC

/*/
Function PLSEGPESL(dDatDe, dDatRef, lMsg) 
Local nQtdBen 	:= 0
Local aValores 	:= {}
Local nQtdLim	:= 100000	// Limite de beneficiario que determina se é uma pequena ou grande empresa

Default dDatRef:= dDataBase
// Obrigatoriedade de apresentação de dados até 36 meses anteriores
Default dDatDe := dDatRef - (36*30)
Default lMsg	:= .T.

nQtdBen 	:= PLQtdBen(dDatRef, lMsg)

// Normativa RN 430 insere campos a partir da competencia 2018
If B3D->B3D_ANO >= '2018'
	nQtdLim	:= 20000
EndIf

// Tipo de Aviso: 0 - Avisados últimos 30 dias (Qtde Benef < 100k), 1 - Avisados últimos 60 Dias (Qtde Benef >= 100k)
nTpAviso:= IIf(nQtdBen <= nQtdLim, 0, 1 )
	

If lMsg
	Processa({|| aValores := PLVlrPESL(dDatDe, nTpAviso, dDatRef, lMsg) }, STR0001/*"Aguarde"*/, STR0002 /*"Gerando dados..."*/, .t.)
Else
	aValores 	:= PLVlrPESL(dDatDe, nTpAviso, dDatRef, lMsg)
EndIf
	
Return { ( aValores[2,1]+aValores[2,2]+aValores[2,3]+aValores[2,4]+nQtdBen > 0 ), IIf( aValores[1],{aValores[2,1], aValores[2,2], aValores[2,3], aValores[2,4], nQtdBen}, {0, 0, 0, 0, nQtdBen} )  }



/*/{Protheus.doc} PLQtdBen
Query para buscar a quantidade de beneficiários ativos na data 31/12 
do ano anterior ao ano da data referência

@author Karine Riquena Limp
@since 06/02/2017
@version Roger C.

/*/
Static Function PLQtdBen(dDatRef, lMsg)
	
Local cSql := ""
Local cMotBloExc := GETNEWPAR("MV_PLBLOEX", "")
Local aMotBloExc := {}
Local nI 		:= 1
Local cData		:= CtoD('')
Local nQtdBen	:= 0
Local nQtdBlqF	:= 0
Local nQtdBlqB	:= 0
Local lMsSql	:= Upper(TcGetDb()) $ "MSSQL"

Default dDatRef	:= dDataBase

cData	:= ALLTRIM(STR(Year(dDatRef)-1))+'1231'

// Tratamento para conteudo do parametro
aMotBloExc := Separa(cMotBloExc, ",")
cMotBloExc := ""
for nI := 1 to len(aMotBloExc)
	cMotBloExc += "'" + aMotBloExc[nI] + "',"
next nI
cMotBloExc := left(cMotBloExc, (len(cMotBloExc)-1))

If lMsg
	ProcRegua( 4 )
	IncProc( 'Calculando quantidade de beneficiários Pessoa Física' )
EndIf

// Calcula Quantidade de Beneficiarios Pessoa Física
cSql := " SELECT "
cSql += " COUNT(*) AS QTDE "
cSql += " FROM " + RetSqlName("BA1") + "  BA1 "+ Iif( lMsSql, '  (NOLOCK) ', '' )
cSql += " WHERE BA1_FILIAL= '" + xFilial("BA1") + "' "
cSql += " AND BA1_CODINT = '" + PlsIntPad() + "' "
cSql += " AND BA1_DATINC <= '" + cData + "' "
cSql += " AND BA1_CONEMP = '"+Space(Len(BA1->BA1_CONEMP))+"' "
cSql += " AND BA1.D_E_L_E_T_ = ' ' "
cSql := ChangeQuery(cSql)

If Select("QTDBEN") > 0
	QTDBEN->(dbSelectArea("QTDBEN"))
	QTDBEN->(dbCloseArea())
EndIf
		
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cSql),"QTDBEN",.T.,.F.)
QTDBEN->(dbSelectArea("QTDBEN"))

If QTDBEN->(!EOF())
	nQtdBen	:= QTDBEN->QTDE
EndIf
QTDBEN->(dbSelectArea("QTDBEN"))
QTDBEN->(dbCloseArea())

If lMsg
	IncProc( 'Calculando quantidade de beneficiários Pessoa Juridica ' )
EndIf

// Calcula Quantidade de Beneficiarios Juridico menos Intercâmbio
cSql := " SELECT "
cSql += " COUNT(*) AS QTDE "
cSql += " FROM " + RetSqlName("BA1") + "  BA1 "+ Iif( lMsSql, '  (NOLOCK) ', '' )

// Contrato
cSql += "INNER JOIN "+RetSqlName("BT5")+" BT5 "+ Iif( lMsSql, '  (NOLOCK) ', '' )
cSql += "ON BT5_FILIAL='"+xFilial('BT5')+"' "
cSql += "  AND BT5_CODINT=BA1.BA1_CODINT "
cSql += "  AND BT5_CODIGO=BA1.BA1_CODEMP "
cSql += "  AND BT5_NUMCON=BA1.BA1_CONEMP "
cSql += "  AND BT5_VERSAO=BA1.BA1_VERCON "
cSql += "  AND BT5_INTERC <> '1' "
cSql += "  AND BT5_INFANS = '1' "
cSql += "  AND BT5.D_E_L_E_T_='' "

cSql += " WHERE BA1_FILIAL= '" + xFilial("BA1") + "' "
cSql += " AND BA1_CODINT = '" + PlsIntPad() + "' "
cSql += " AND BA1_DATINC <= '" + cData + "' "
cSql += " AND BA1_CONEMP > '"+Space(Len(BA1->BA1_CONEMP))+"' "
cSql += " AND BA1.D_E_L_E_T_ = ' ' "

cSql := ChangeQuery(cSql)

If Select("QTDBEN") > 0
	QTDBEN->(dbSelectArea("QTDBEN"))
	QTDBEN->(dbCloseArea())
EndIf
		
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cSql),"QTDBEN",.T.,.F.)
QTDBEN->(dbSelectArea("QTDBEN"))

If QTDBEN->(!EOF())
	nQtdBen	+= QTDBEN->QTDE
EndIf
QTDBEN->(dbSelectArea("QTDBEN"))
QTDBEN->(dbCloseArea())

If lMsg
	IncProc( 'Calculando bloqueio de famílias ' )
EndIf

// Calcula bloqueios de família para descontar do total de beneficiários
cSql := " SELECT BC3.BC3_MATRIC"
cSql += " FROM " + RetSqlName("BC3") + " BC3 "+ Iif( lMsSql, '  (NOLOCK) ', '' )
cSql += " WHERE BC3.BC3_FILIAL ='" + xFilial("BC3") + "' "
cSql += " AND BC3.BC3_TIPO = '0' "
cSql += " AND ((BC3_DATA = ' ' OR BC3_DATA >= '" + cData + "') "
cSql += " AND (BC3.R_E_C_N_O_ = (SELECT MAX(R_E_C_N_O_) FROM " + RetSqlName("BC3") 
cSql += " 						 WHERE BC3_DATA <= '" + cData  
cSql += "'  					 AND BC3_MATRIC = BC3.BC3_MATRIC AND D_E_L_E_T_= ' ' "
if !empty(cMotBloExc)	
	cSql += "					AND BC3_MOTBLO NOT IN (" + cMotBloExc + ") ) ) ) "
	cSql += " AND BC3_MOTBLO NOT IN (" + cMotBloExc + ") "
Else
	cSql += " ) ) ) "
endIf
cSql += " AND BC3.D_E_L_E_T_ = ' ' "

cSql := ChangeQuery(cSql)
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cSql),"QTDBEN",.T.,.F.)
QTDBEN->(dbGoTop())


// Se achou registros
If QTDBEN->(!EOF())
	
	//-------------------
	//Criação da Temporaria para Evitar recalculo de beneficiario para familias ja bloqueadas
	//-------------------
	aFields := {}
	aadd(aFields,{"CHAVE","C",40,0})
	oTempTabl2 := FWTemporaryTable():New( "BLQTMP", aFields )
	oTempTabl2:AddIndex("INDCHV", {"CHAVE"} )
	//------------------
	//Criação da tabela
	//------------------
	oTempTabl2:Create()
	
	// Posiciona indice para busca
	BA1->(dbSetOrder(1))
	
	While QTDBEN->(!Eof())
		If !BLQTMP->(dbSeek(QTDBEN->BC3_MATRIC))
			RecLock('BLQTMP', .T. )
			BLQTMP->CHAVE := QTDBEN->BC3_MATRIC
			BLQTMP->(msUnlock())
		EndIf
		BA1->(dbSeek(xFilial('BA1')+QTDBEN->BC3_MATRIC))
		While !BA1->(Eof()) .and.  BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC) == QTDBEN->BC3_MATRIC
			nQtdBlqF ++
			BA1->(dbSkip())
		EndDo
		QTDBEN->(dbSkip())
	EndDo

EndIf

QTDBEN->(dbSelectArea("QTDBEN"))
QTDBEN->(dbCloseArea())

If lMsg
	IncProc( 'Calculando bloqueio de beneficiários ' )
EndIf

cSql := " SELECT BCA.BCA_MATRIC "
cSql += " FROM " + RetSqlName("BCA") + " BCA "+ Iif( lMsSql, '  (NOLOCK) ', '' )
cSql += " WHERE BCA.BCA_FILIAL ='" + xFilial("BCA") + "' "
cSql += " AND BCA.BCA_TIPO = '0' "
cSql += " AND ((BCA_DATA = ' ' OR BCA_DATA >= '" + cData + "') "
cSql += " AND (BCA.R_E_C_N_O_ = (SELECT MAX(R_E_C_N_O_) FROM " + RetSqlName("BCA") 
cSql += "						 WHERE BCA_DATA <= '" + cData  
cSql += "' 						 AND BCA_MATRIC = BCA.BCA_MATRIC AND BCA_TIPREG = BCA.BCA_TIPREG AND D_E_L_E_T_= ' ' "
if !empty(cMotBloExc)	
	cSql += "					AND BCA_MOTBLO NOT IN (" + cMotBloExc + ") ) ) ) "
	cSql += " AND BCA_MOTBLO NOT IN (" + cMotBloExc + ") "
Else
	cSql += " ) ) ) "
endIf
cSql += " AND BCA.D_E_L_E_T_ = ' ' "
cSql := ChangeQuery(cSql)
	
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cSql),"QTDBEN",.T.,.F.)
QTDBEN->(dbSelectArea("QTDBEN"))

// Se achou registros
If QTDBEN->(!EOF())

	While QTDBEN->(!Eof())
		// Se achar no temporário é porque já contou
		If BLQTMP->(dbSeek(QTDBEN->BCA_MATRIC))
			QTDBEN->(dbSkip())
			Loop
		EndIf
		nQtdBlqB ++
		QTDBEN->(dbSkip())
	EndDo

EndIf

// Fecha os temporários
If Select('QTDBEN') > 0
	QTDBEN->(dbCloseArea())
EndIf
If Select('BLQTMP') > 0
	BLQTMP->(dbCloseArea())
EndIf

Return( nQtdBen-nQtdBlqF-nQtdBlqB )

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
Static Function PLSCSVPESL(aReg)

Local cDirCsv 	:= ""
Local nFileCsv 	:= 0
Local cTitulo 	:= ""
Local nI 			:= 1
Local cFileName	:= STR0011 + alltrim(strZero(MV_PAR01,2)) + "-" + alltrim(str(MV_PAR02)) + ".csv"
Local cCabec		:= STR0012 + ": " + alltrim(strZero(MV_PAR01,2)) + "/" + alltrim(str(MV_PAR02)) + "."

//Gera arquivo CSV
PLSGerCSV(cFileName, cCabec, aReg)	

MsgAlert("Arquivo: "+cFileName+" gerado com sucesso!")

Return                



/*/{Protheus.doc} PLVlrPESL(dDatDe, nTpAviso, dDatRef, lMsg)
Impressao

@author Roger 
@since 15/10/2017
@version ALL
/*/
Static Function PLVlrPESL(dDatDe, nTpAviso, dDatRef, lMsg)
local cLastBD7		:= ""
local aRet			:= {}
local lCT2Ativo		:= .f.
Local nPosSE2		:= 0
Local lSaldoSE2		:= .F.
Local cTexto		:= "Provisão de Eventos e Sinistros a Liquidar"
// Tipo de Aviso: 0 - Avisados últimos 30 dias, 1 - Avisados últimos 60 Dias
Local dDatAviso		:= dDatRef - IIf(nTpAviso == 0, 29, 59 )
Local nVlrUltimos	:= 0
Local nVlrPrevio	:= 0 
Local nVlrCAUlt		:= 0
Local nVlrCAPrev	:= 0 
Local nTotReg		:= 0
Local nCont			:= 0
Local cLastProd		:= ''
Local cTpBen		:= ''

Default dDatDe		:= dDataBase
Default nTpAviso	:= 0
Default dDatRef		:= dDataBase
Default lMsg		:= .T.

aRet := GetTrbQuery(dDatDe,dDatRef,lMsg)

if aRet[1]		// Se .T. não encontrou dados
	If lMsg
		MsgAlert("Não foi possível obter os dados referente ao movimento da "+cTexto+".")
	EndIf
    Return( { .F., { 0,0,0,0 } } )
endIf

// Prepara Indices para utilização no loop e subfunções
BT5->(dbSetOrder(1)) //BT5_FILIAL+BT5_CODINT+BT5_CODIGO+BT5_NUMCON+BT5_VERSAO
BI3->(dbSetOrder(5)) //BI3_FILIAL+BI3_CODINT+BI3_CODIGO
CV3->(dbSetOrder(3)) //CV3_FILIAL+CV3_RECORI

lSaldoSE2	:= .T.	// Verifica se há saldo, senão pula registro
 
//define regua
If lMsg
	TRBLIV->(dbEval({|| nTotReg++ }))
	ProcRegua(nTotReg)
EndIf
	
TRBLIV->(dbGotop())
While !TRBLIV->(eof())
		
	If lMsg
		nCont ++
		IncProc("Calculando " + cTexto + "- Reg: " + Str(nCont,16,0) + "/" + Str(nTotReg,16,0) )
	EndIf
	
	SE2->( msGoTo( TRBLIV->SE2Recno ) )	
	// Controle de arredondamento de títulos
	// Se Titulo diferente do recno e recno válido
	If nPosSE2 <> TRBLIV->SE2Recno  .and. TRBLIV->SE2Recno > 0    
		nPosSE2 := TRBLIV->SE2Recno
		nAcuPerc	:= 0	// Acumula o percentual do valor pago para ajuste do último registro do título
		lArred		:= .F.	// Flag de controle de arredondamento
		lSaldoSE2	:= ( nSaldo:= SaldoTit(SE2->E2_PREFIXO, SE2->E2_NUM, SE2->E2_PARCELA, SE2->E2_TIPO, SE2->E2_NATUREZ, 'P', SE2->E2_FORNECE, 1, , dDatRef, SE2->E2_LOJA, xFilial('SE2'), , 2 ) ) > 0
		If !lSaldoSE2
			TRBLIV->(dbSkip())
			Loop
		EndIf				

	// Se Mesmo titulo e recno válido, avalia se tem saldo a considerar
	ElseIf TRBLIV->SE2Recno > 0 .and. !lSaldoSE2
		TRBLIV->(dbSkip())
		Loop
					
	EndIf

	BD6->( msGoTo( TRBLIV->BD6Recno ) )
	// Posicionar CV3
	lCT2Ativo 	:= .F.
	cLastBD7 	:= allTrim( str( TRBLIV->BD7Recno ) )
	CV3->( msSeek( xFilial('CV3') + 'BD7' + cLastBD7 ,.f.) )
	While !lCT2Ativo .and. !CV3->(eof()) .and. allTrim(CV3->CV3_RECORI) == cLastBD7
		CT2->( msGoTo( val( CV3->CV3_RECDES ) ) )
		if CT2->(deleted())
			CV3->(dbSkip())
			loop
		else
			lCT2Ativo 	:= .t.
		endIf
	endDo

	// Limpa variaveis a cada registro para nao influenciar na soma dos totalizadores
	nVlrLiq := 0

	// Forcar limpeza para registro sem titulo
	// Vlr.Liq.de Glosa= Vlr,Evento + Tx.Adm. - Glosas (VLLIQG)
	// Se fase 1 e Glosa = 0, trazer mesmo valor que apresentado (atentar que há ponto de entrada, não dá para fixar BD7TVLRPAG)
	nVlrLiq := IIf( BD7->BD7_FASE == '1' .AND. TRBLIV->BD7TVLRPAG == 0, TRBLIV->BD7TVLRAPR, TRBLIV->BD7TVLRPAG )   

	// Se já tem título, confirma se foi emitido até a data parametrizada e se o valor a pagar é maior que zero
	If TRBLIV->SE2Recno > 0 .and. SE2->E2_EMISSAO <= dDatRef .and. nVlrLiq > 0
		nValBrut:= SE2->(E2_VALOR+E2_INSS+E2_IRRF+E2_ISS+E2_DESCONT)
		// Fator de representacao desse item no total do titulo
		nFator := IIf( TRBLIV->BD7TVLRPAG/nValBrut >0, NoRound(TRBLIV->BD7TVLRPAG/nValBrut,16) , 1 )		
		// No fator, aplica o percentual que já foi pago desse título, para sobrar o que há em aberto
		nFator := nFator * ( nSaldo / SE2->E2_VALOR )

		// Viro o registro antes de fechar a linha para recalcular arredondamento, se foi o último registro do título
		TRBLIV->(dbSkip())		
		If ( TRBLIV->(Eof()) .or. nPosSE2 <> TRBLIV->SE2Recno  ) //.and. nVlrLiqG > 0
			nAcuPerc	:= IIf(nAcuPerc+nFator > 1, 1, nAcuPerc+nFator)		// Mata arredondamentos que excedam 100%
			nFator		:= IIf(nAcuPerc+nFator > 1, 1-nAcuPerc, nFator)
		EndIf
		nVlrLiq	:= nVlrLiq * nFator
		
	Else
		TRBLIV->(dbSkip())						

	EndIf

	// Normativa RN 430 insere campos a partir da competencia 2018 - Divide entre Corresponsabilidade Assumida e Beneficiários Próprios
	If B3D->B3D_ANO >= '2018'
		If cLastProd <> BD7->BD7_CODPLA
			BI3->(msSeek(xFilial('BI3')+BD7->BD7_CODOPE+BD7->BD7_CODPLA,.F.))
			cTipBen		:= BI3->BI3_TPBEN
			cLastProd 	:= BD7->BD7_CODPLA
		EndIf

		If cTipBen == '1'
			If BD7->BD7_DTDIGI <= dDatAviso
				nVlrUltimos	+= nVlrLiq 
			Else
				nVlrPrevio	+= nVlrLiq
			EndIf
		Else
			If BD7->BD7_DTDIGI <= dDatAviso
				nVlrCAUlt	+= nVlrLiq 
			Else
				nVlrCAPrev	+= nVlrLiq
			EndIf
		EndIf
				
	Else
		If BD7->BD7_DTDIGI <= dDatAviso
			nVlrUltimos	+= nVlrLiq 
		Else
			nVlrPrevio	+= nVlrLiq
		EndIf
	EndIf

EndDo

//Fecha a tabela temporária 
TRBLIV->(dbCloseArea())

Return{ .T., { nVlrUltimos, nVlrPrevio, nVlrCaUlt, nVlrCaPrev } }

/*/{Protheus.doc} PLSVlrPESL
Executa query 

@author DEV
@since 05/03/2016
@version ALL
/*/
Static Function GetTrbQuery(dDatDe,dDatRef,lMsg)
local nX		 := 0
local nFator	 := 0  
local cQuery	 := ''
local aStruSQL 	 := {}
Local lMsSql     := Upper(TcGetDb()) $ "MSSQL"

// Query principal na Composição dos Itens da Guia
cQuery	+= "SELECT BD7_DTDIGI, MIN(BD7.R_E_C_N_O_) AS BD7Recno, "
cQuery	+= "MIN(BD6.R_E_C_N_O_) AS BD6Recno, "
cQuery	+= "SUM(BD7_VLRPAG) AS BD7TVLRPAG, "
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Executa ponto de entrada para trocar o campo valor apresentado           |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Existblock("PLR44XP2")
	cQuery += "SUM("+ExecBlock("PLR44XP2",.f.,.f.,{ '442O' })+") AS BD7TVLRAPR, "
Else
	cQuery	+= "SUM(BD7_VLRAPR*BD6.BD6_QTDPRO) AS BD7TVLRAPR, "
Endif
cQuery	+= "SE2.R_E_C_N_O_ AS SE2Recno " 

cQuery += " FROM " + PLSSQLNAME("SE2") + " SE2 " + Iif( lMsSql, ' (NOLOCK) ', '' ) 

// Composição dos Itens da Guia		
cQuery += " INNER JOIN " + PLSSQLNAME("BD7") + " BD7 " + Iif( lMsSql, ' (NOLOCK) ', '' )
cQuery += "    ON BD7_FILIAL = '" + xFilial("BD7") + "' "
cQuery += "   AND BD7_CHKSE2 = E2_FILIAL || '|' || E2_PREFIXO || '|' || E2_NUM || '|' || E2_PARCELA || '|' || E2_TIPO || '|' || E2_FORNECE || '|' || E2_LOJA "
cQuery += "   AND BD7_SITUAC <> '2' " // 1 - Ativo / 2 - Cancelado / 3 - Bloqueado
cQuery += "   AND BD7_DTDIGI  >= '" + DtoS(dDatDe) + "' "
cQuery += "   AND BD7_DTDIGI  <= '" + DtoS(dDatRef) + "' "
cQuery += "   AND BD7_CODLDP NOT IN( '" + PLSRETLDP(9) + "', '" + PLSRETLDP(4) + "') "
cQuery += "   AND BD7.D_E_L_E_T_ = ' ' "

// Itens da Guia
cQuery	+= "INNER JOIN "+RetSqlName("BD6")+" BD6 " + Iif( lMsSql, ' (NOLOCK) ', '' )
cQuery	+= "ON BD6_FILIAL='"+xFilial('BD6')+"' "
cQuery	+= "AND BD6_CODOPE=BD7.BD7_CODOPE "
cQuery	+= "AND BD6_CODLDP=BD7.BD7_CODLDP "
cQuery	+= "AND BD6_CODPEG=BD7.BD7_CODPEG "
cQuery	+= "AND BD6_NUMERO=BD7.BD7_NUMERO "
cQuery	+= "AND BD6_SEQUEN=BD7.BD7_SEQUEN "
cQuery	+= "AND BD6_CODPAD = BD7.BD7_CODPAD "
cQuery	+= "AND BD6_CODPRO = BD7.BD7_CODPRO "
cQuery	+= "AND BD6_MESPAG = BD7_MESPAG "
cQuery	+= "AND BD6_ANOPAG = BD7_ANOPAG "
cQuery	+= "AND BD6.D_E_L_E_T_ = '' "

cQuery += " WHERE E2_FILIAL  = '" + xFilial("SE2") + "' "	
cQuery += "   AND E2_TIPO NOT IN " + formatIn(MVABATIM+"|"+MVIRABT+"|"+MVINABT,"|") //AB-|FB-|FC-|FU-|IR-|IN-|IS-|PI-|CF-|CS-|FE-|IV-//IR-//IN- 
cQuery += "   AND ( E2_SALDO > 0 OR E2_BAIXA > '" + dtoS(dDatRef) + "' ) "
cQuery += "   AND SE2.D_E_L_E_T_ = ' ' "
cQuery += "   AND BD7_FILIAL = '" + xFilial("BD7") + "' "
cQuery += "   AND BD7_SITUAC <> '2' " // 1 - Ativo / 2 - Cancelado / 3 - Bloqueado
cQuery += "   AND BD7_BLOPAG <> '1' "	// Pagamento liberado 
cQuery += "   AND BD7_DTDIGI  >= '" + DtoS(dDatDe) + "' "
cQuery += "   AND BD7_DTDIGI  <= '" + DtoS(dDatRef) + "' "
cQuery += "   AND BD7_CODLDP NOT IN( '" + PLSRETLDP(9) + "', '" + PLSRETLDP(4) + "') "
cQuery += "   AND BD7.D_E_L_E_T_ = ' ' "

cQuery	+= " GROUP BY SE2.R_E_C_N_O_,BD7_DTDIGI "

cQuery += " UNION ALL "

cQuery	+= "SELECT BD7_DTDIGI, MIN(BD7.R_E_C_N_O_) AS BD7Recno, "
cQuery	+= "MIN(BD6.R_E_C_N_O_) AS BD6Recno, "
cQuery	+= "SUM(BD7_VLRPAG) AS BD7TVLRPAG, "
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Executa ponto de entrada para trocar o campo valor apresentado           |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Existblock("PLR44XP2")
	cQuery += "SUM("+ExecBlock("PLR44XP2",.f.,.f.,{ '442O' })+") AS BD7TVLRAPR, "
Else
	cQuery	+= "SUM(BD7_VLRAPR*BD6.BD6_QTDPRO) AS BD7TVLRAPR, "
Endif
cQuery	+= " 0 AS SE2Recno " 

cQuery	+= "FROM " + RetSqlName("BD7") + " BD7 " + Iif( lMsSql, ' (NOLOCK) ', '' )

// Itens da Guia
cQuery	+= "INNER JOIN "+RetSqlName("BD6")+" BD6 " + Iif( lMsSql, ' (NOLOCK) ', '' )
cQuery	+= "ON BD6_FILIAL='"+xFilial('BD6')+"' "
cQuery	+= "AND BD6_CODOPE=BD7.BD7_CODOPE "
cQuery	+= "AND BD6_CODLDP=BD7.BD7_CODLDP "
cQuery	+= "AND BD6_CODPEG=BD7.BD7_CODPEG "
cQuery	+= "AND BD6_NUMERO=BD7.BD7_NUMERO "
cQuery	+= "AND BD6_SEQUEN=BD7.BD7_SEQUEN "
cQuery	+= "AND BD6_CODPAD = BD7.BD7_CODPAD "
cQuery	+= "AND BD6_CODPRO = BD7.BD7_CODPRO "
cQuery	+= "AND BD6_MESPAG = BD7_MESPAG "
cQuery	+= "AND BD6_ANOPAG = BD7_ANOPAG "
cQuery	+= "AND BD6.D_E_L_E_T_ = '' "

cQuery	+= " WHERE BD7_FILIAL   = '" + xFilial("BD7") + "' "
cQuery	+= "   AND BD7_CODOPE   = '" + PlsIntPad() + "' "
cQuery	+= "   AND BD7_DTDIGI  >= '" + DtoS(dDatDe) + "' "
cQuery	+= "   AND BD7_DTDIGI  <= '" + DtoS(dDatRef) + "' "
cQuery	+= "   AND BD7_SITUAC <> '2' " // 1 - Ativo / 2 - Cancelado / 3 - Bloqueado
cQuery  += "   AND BD7_BLOPAG <> '1' "	// Pagamento liberado 
cQuery	+= "   AND BD7_CODLDP NOT IN( '" + PLSRETLDP(9) + "', '" + PLSRETLDP(4) + "') "
cQuery	+= "   AND BD7_CHKSE2 = ' ' "
cQuery	+= "   AND BD7.D_E_L_E_T_= ' ' "

cQuery	+= " GROUP BY BD7_DTDIGI "

cQuery	+= " ORDER BY SE2Recno, BD7_DTDIGI "

nHandle := FCREATE('QRYDPESLEV.SQL',0)
FWRITE(nHandle, cQuery)
FCLOSE(nHandle)

MPSysOpenQuery( changeQuery(cQuery), 'TRBLIV' )

aStruSQL := TRBLIV->( dbStruct() )
for nX := 1 to len(aStruSQL)
	if aStruSQL[nX][2] <> "C"
		tcSetField('TRBLIV' ,aStruSQL[nX][1],aStruSQL[nX][2],aStruSQL[nX][3],aStruSQL[nX][4])
	endIf
next nX
TRBLIV->(dbGotop())

Return( { TRBLIV->(Eof()) } )

