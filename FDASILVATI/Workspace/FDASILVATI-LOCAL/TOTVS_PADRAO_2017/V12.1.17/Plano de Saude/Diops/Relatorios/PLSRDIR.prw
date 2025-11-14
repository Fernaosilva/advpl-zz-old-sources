#Include 'Protheus.ch'
#Include 'TopConn.ch'
#Include 'PLSRDIR.ch'


//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PLSRDIR

Relatório de Idade de Saldos a Receber - Função inicial com o Pergunte e as instruções SQL de pesquisa:
CT2 -> CV3 -> BM1 -> SE1 ou FI7
@author Renan Martins
@since 01/2017
/*/
//--------------------------------------------------------------------------------------------------
Function PLSRDIR()

Pergunte("PLSRDIPR",.T.)

// Envia Data de Referencia e lógica se deve imprime (.T.) ou retorna array somente (.F.)
Processa( {|| PLSDISR (MV_PAR01,.T.)}, STR0001) //

Return


//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PLSDISR

Relatório de Idade de Saldos a Receber - Função inicial com o Pergunte e as instruções SQL de pesquisa:
CT2 -> CV3 -> BM1 -> SE1 ou FI7
@author Renan Martins
@since 01/2017
/*/
//--------------------------------------------------------------------------------------------------
Function PLSDISR(dDatAte,lImprime)
Local aPIFPRE	:= {}
Local aPIFPOS	:= {}
Local aPJPRE	:= {}
Local aPJPOS	:= {}
Local aCRAB	:= {}
Local aPBES	:= {}
Local aCROP	:= {}
Local aOCOP	:= {}
Local aOCNRP	:= {}
Local aDadGer	:= {}
Local aPDDGer	:= { { 1000,0,0,0,0,0,0,0,0,0,0 } }
Local aContas	:= {}
	
Local aDefPDD	:= {'123111091,123121091',;
					'123112091,123122091',;
					'123111092,123121092',;
					'123112092,123122092',;
					'123111093,123111094,123112093,123112094,123121093,123121094,123122093,123122094',;
					'123311019,123312019,123321019,123322019',;
					IIf(B3D->B3D_ANO<'2018', '123411091,123412091,123421091,123422091', '123411091,123421091'),;
					IIf(B3D->B3D_ANO<'2018', '', '123412091,123422091'),; 
					'123911019,123911089,123912089,123921019,123921089,123922089',;
					'124119019,124119029,124119089,124129019,124129029,124129089'}

Local cSql		:= ""
Local cCntTmp	:= ""
Local cFilCV3	:= xFilial("CV3")
Local cFilCT2	:= xFilial("CT2")
Local cFilBM1	:= xFilial("BM1")
Local cRNCV3	:= RetSqlName("CV3")
Local cRNCT2	:= RetSqlName("CT2")
Local cRNBM1	:= RetSqlName("BM1")
Local nI		:= 0
Local nJ		:= 0
Local nValor	:= 0
Local nLastCol	:= 0
Local nVar		:= 0
Local nPos		:= 0
Local cConta	:= '' 
Local aSldCta

Default dDatAte	:= dDataBase
Default lImprime:= .F.

aRet := getTrbQuery(CtoD('01/01/2000'),dDatAte,lImprime)

If !aRet[1]		// Se falso nao obteve dados
	Return(aRet)
EndIf

// Prepara Indices para utilização no loop e subfunções
BA0->(dbSetOrder(1))
BA1->(dbSetOrder(2))
BA3->(dbSetOrder(1))
BQC->(dbSetOrder(1))
SA1->(dbSetOrder(1))
BI6->(dbSetOrder(1))
BSQ->(dbSetOrder(1))
BII->(dbSetOrder(1))

// Montar saldo das contas no aPDDGer
// Loop de colunas para preenchimento do array principal de valores do DIOPS
For nVar := 1 to 10
	cStr	:= GetNewPar('MV_PLIR'+StrZero(nVar,2)+'P', aDefPDD[nVar] )
	For nPos := 1 to Len(cStr)
		If Subs(cStr,nPos,1) == ','
			aAdd(aContas, { cConta, nVar } )
			cConta := '' 
		Else
			cConta := cConta + Subs(cStr,nPos,1)
		EndIf   		
	Next nPos
	If !Empty(cConta)
		aAdd(aContas, { cConta, nVar } )
		cConta := '' 
	EndIf
Next nVar

For nVar := 1 to Len(aContas)
	aPDDGer[1,aContas[nVar,2]+1] += SaldoConta(aContas[nVar,1],dDatAte,"01","1",1)
Next nVar

If !lImprime		
	// Adiciona o aPDDGer na posicao 7 do aRet[2] com o código 1000 para retorno na função de migração do PLS para Central de Obrigações (PLSMIGISP.prw)
	aAdd( aRet[2], aPDDGer[1] )
	Return( aRet )
Else
	//Imprimir relatório com os dados
	PLSRDIRELT(aRet[2],aPDDGer)					
EndIf

Return




/*/{Protheus.doc} getTrbQuery
Executa query 

@author DEV
@since 05/03/2016
@version ALL
/*/
Static Function getTrbQuery(dDatDe,dDatAte,lImprime)
local lRet      := .f.
Local aFields := {}
Local oTempTable
Local oTempTabl2
Local nI		:= 0
Local cAlias 	:= "TRBLIV"
Local cQuery
LOCAL nQryfile := 0
Local nPos	:= 0
Local aRecTit	:= 0
Local cWhere	:= ''
Local aSetField := {}
// Os saldos por vencimentos são gravados nas linhas de 1 a 5, a sexta linha (999) é o totalizador
Local aDiopISR	:= {{  0,0,0,0,0,0,0,0,0,0,0 },;	
					{ 30,0,0,0,0,0,0,0,0,0,0 },;
					{ 60,0,0,0,0,0,0,0,0,0,0 },;
					{ 90,0,0,0,0,0,0,0,0,0,0 },;
					{ 99,0,0,0,0,0,0,0,0,0,0 },;
					{999,0,0,0,0,0,0,0,0,0,0 } } 	
						     

local nTFilial	:= tamSX3("E1_FILIAL")[1]
local nPFilial	:= 1

local nTPrefixo	:= tamSX3("E1_PREFIXO")[1]
local nPPrefixo	:= nPFilial + nTFilial + 1

local nTNumero	:= tamSX3("E1_NUM")[1]
local nPNumero	:= nPPrefixo + nTPrefixo + 1

local nTParcela	:= tamSX3("E1_PARCELA")[1]
local nPParcela	:= nPNumero + nTNumero +  1

local nTTipo	:= tamSX3("E1_TIPO")[1]
local nPTipo	:= nPParcela + nTParcela + 1

local nTCliente	:= tamSX3("E1_CLIENTE")[1]
local nPCliente	:= nPTipo + nTTipo + 1

local nTLoja	:= tamSX3("E1_LOJA")[1]
local nPLoja	:= nPCliente + nTCliente + 1

local lDtCTB	:= getNewPar("MV_PLDTREC", '0') == '0'

Local cStr		:= ''
Local cConta	:= '' 
Local nVar		:= 0
Local nVez		:= 0
Local nCta		:= 0


// Array que irá conter as contas a pesquisar e a posição da coluna para gravar o valor
Local aPosCta	:= {}

// Lógica dos Arrays temporários para montagem dinâmica das contas: 
// A- PF Pré / B- PF Pós / C- PJ Pré / D- PJ Pós / E- Créditos a Receber / F- Partic. Benef. Sinistros/
// G- Créditos de Operadoras / H- Outros Créditos Operações / I- Outros Créditos Não Relacionados com Planos
Local aContas	:= {}
// Array default das contas do DIOPS
Local aDefDiops	:= {'123111011,123121011',;
					'123112011,123122011',;
					'123111012,123121012',;
					'123112012,123122012',;
					'123111013,123111014,123112013,123112014,123121013,123121014,123122013,123122014',;
					'123311011,123312011,123321011,123322011',;
					IIf(B3D->B3D_ANO<'2018', '1234', '123411,123421') ,;
					IIf(B3D->B3D_ANO<'2018', '', '123412,123422') ,;
					'1239',;
					'124119011,124119021,124119022,124119088,124129011,124129021,124129022,124129088' }

// Array default das contas Redutoras do DIOPS - será posicionado na mesma somatória e entrará reduzindo o valor 
Local aRedDiops	:= {'',;
					'',;
					'',;
					'',;
					'',;
					'',;
					IIf(B3D->B3D_ANO<'2018', '123411091,123421091,123412091,123422091', '123411091,123421091') ,;
					IIf(B3D->B3D_ANO<'2018', '', '123412091,123422091') ,;
					'123911019,123911089,123912089,123921019,123921089,123922089',;
					'' }

Local lRet	:= .F.

if empty(MV_PAR01) .or. dDatDe > Date() 
    If lImprime
    	msgAlert("O período deve ser determinado.","Atenção") //"O período deve ser determinado."//"Atenção"
    EndIf
    Return({.T.})
endIf

					
// Loop de colunas para preenchimento do array principal de valores do DIOPS
For nVar := 1 to 10
	cStr	:= GetNewPar('MV_PLIR0'+StrZero(nVar,2), aDefDiops[nVar] )
	For nPos := 1 to Len(cStr)
		If Subs(cStr,nPos,1) == ','
			aAdd(aContas, { cConta, nVar } )
			cConta := '' 
		Else
			cConta := cConta + Subs(cStr,nPos,1)
		EndIf   		
	Next nPos
	If !Empty(cConta)
		aAdd(aContas, { cConta, nVar } )
		cConta := '' 
	EndIf
	// Cadastra contas redutoras, posições de 10 a 18
	cStr	:= GetNewPar('MV_PLIR'+StrZero(nVar,2)+'R', aRedDiops[nVar] )
	For nPos := 1 to Len(cStr)
		If Subs(cStr,nPos,1) == ','
			aAdd(aContas, { cConta, nVar+7 } )		// Adiciono 7 na posição do item somente para identificar que é a redutora
			cConta := '' 
		Else
			cConta := cConta + Subs(cStr,nPos,1)
		EndIf   		
	Next nPos
	If !Empty(cConta)
		aAdd(aContas, { cConta, nVar+7 } )			// Adiciono 7 na posição do item somente para identificar que é a redutora
		cConta := '' 
	EndIf
Next nVar


// Filtra registros baixados até o período
cQuery	:= "SELECT BM1_CODINT,BM1_CODEMP,BM1_CONEMP,BM1_VERCON,BM1_SUBCON,BM1_VERSUB,"
cQuery	+= "BM1_MATRIC,BM1_TIPREG,BM1_DIGITO," 
cQuery	+= "BM1_MES,BM1_ANO,BM1_VALOR, BM1.R_E_C_N_O_ AS BM1REG,"
cQuery	+= "BM1_TIPO,BM1_TIPTIT,BM1_PREFIX AS PREFIXO, BM1_NUMTIT AS NUMERO, BM1_PARCEL AS PARCELA,BM1_CODTIP,BM1_CODEVE,"
cQuery	+= "BM1_ALIAS, BM1_ORIGEM, BM1_PLNUCO,"
cQuery	+= "BI3.BI3_MODPAG," 
if lDtCTB
	cQuery += "FK5_DATA AS VENCTO, "
else
	cQuery += "FK5_DTDISP AS VENCTO, "
endIf	
cQuery	+= "SE1.E1_SALDO, SE1.E1_VALOR, SE1.E1_EMISSAO "

cQuery += " FROM " + PLSSQLNAME("FK5") + " FK5 "

cQuery += " INNER JOIN " + PLSSQLNAME("FK7") + " FK7 " 
cQuery += "    ON FK7_FILIAL = '" + xFilial("FK7") + "' "
cQuery += "   AND FK7_ALIAS  = 'SE1' "
cQuery += "   AND FK7.D_E_L_E_T_ = ' ' "
cQuery += "   AND FK7_IDDOC  = (SELECT FK1_A.FK1_IDDOC "
cQuery += "                       FROM " + PLSSQLNAME("FK1") + " FK1_A " 
cQuery += "                      WHERE FK1_A.FK1_FILIAL = '" + xFilial("FK1") + "' "
cQuery += "                        AND FK1_A.D_E_L_E_T_ = ' ' "
cQuery += "                        AND FK1_IDFK1 = (SELECT MIN(FKA_B.FKA_IDORIG) "
cQuery += "                                           FROM " + PLSSQLNAME("FKA") + " FKA_B " 
cQuery += "                                          WHERE FKA_B.FKA_FILIAL = '" + xFilial("FKA") + "' "
cQuery += "                                            AND FKA_B.FKA_TABORI = 'FK1' "
cQuery += "                                            AND FKA_B.D_E_L_E_T_ = ' ' "
cQuery += "                                            AND FKA_B.FKA_IDPROC = (SELECT MIN(FKA_A.FKA_IDPROC) "
cQuery += "                                                                      FROM " + PLSSQLNAME("FKA") + " FKA_A "
cQuery += "                                                                     WHERE FKA_A.FKA_FILIAL = '" + xFilial("FKA") + "' "
cQuery += "                                                                       AND FKA_A.FKA_TABORI = 'FK5' "
cQuery += "                                                                       AND FKA_A.D_E_L_E_T_  = ' ' "
cQuery += "                                                                       AND FKA_A.FKA_IDORIG = FK5.FK5_IDMOV) ) ) "

cQuery += " LEFT JOIN " + PLSSQLNAME("FK6") + " FK6 "
cQuery += "   ON FK6_FILIAL = '" + xFilial("FK6") + "' "
cQuery += "  AND FK6_IDORIG = FK5_IDMOV "
cQuery += "  AND FK6_TABORI = 'FK1' "
cQuery += "  AND FK6.D_E_L_E_T_ = ' ' "

cQuery += " INNER JOIN " + PLSSQLNAME("SE1") + " SE1 "
cQuery += "    ON E1_FILIAL	= SUBSTRING(FK7_CHAVE," + cValToChar(nPFilial)  + "," + cValToChar(nTFilial) + ") " 
cQuery += "   AND E1_PREFIXO	= SUBSTRING(FK7_CHAVE," + cValToChar(nPPrefixo) + "," + cValToChar(nTPrefixo) + ") "
cQuery += "   AND E1_NUM		= SUBSTRING(FK7_CHAVE," + cValToChar(nPNumero)  + "," + cValToChar(nTNumero) + ") "
cQuery += "   AND E1_PARCELA	= SUBSTRING(FK7_CHAVE," + cValToChar(nPParcela) + "," + cValToChar(nTParcela) + ") "
cQuery += "   AND E1_TIPO		= SUBSTRING(FK7_CHAVE," + cValToChar(nPTipo)  	+ "," + cValToChar(nTTipo) + ") "
cQuery += "   AND E1_CLIENTE	= SUBSTRING(FK7_CHAVE," + cValToChar(nPCliente) + "," + cValToChar(nTCliente) + ") "
cQuery += "   AND E1_LOJA		= SUBSTRING(FK7_CHAVE," + cValToChar(nPLoja)  	+ "," + cValToChar(nTLoja) + ") "
//AB-|FB-|FC-|FU-|IR-|IN-|IS-|PI-|CF-|CS-|FE-|IV- //IR- //IN- //NCC //NDF //RA //PA
cQuery += "   AND E1_TIPO NOT IN " + formatIn(MVABATIM+"|"+MVIRABT+"|"+MVINABT+"|"+MV_CRNEG+"|"+MV_CPNEG+"|"+MVPAGANT+"|"+MVRECANT ,"|") 
cQuery += "   AND E1_CODINT='"+MV_PAR02+"' "
cQuery += "   AND E1_CODEMP>='"+MV_PAR03+"' "
cQuery += "   AND E1_CODEMP<='"+MV_PAR04+"' "
cQuery += "   AND E1_TIPO NOT IN ('RA ','PA ',' NCC ',' NDF') "  
cQuery += "   AND SUBSTRING(E1_ORIGEM,1,3) = 'PLS' " 
// a data de emissão deve ser menor que a informada no parâmetro
cQuery += "   AND E1_EMISSAO <='"+DtoS(dDatAte)+"' "	
cQuery += "   AND SE1.D_E_L_E_T_ = ' ' " 

cQuery += " INNER JOIN " + PLSSQLNAME("BM1") + " BM1 "
cQuery += "    ON BM1_FILIAL =  '" + xFilial("BM1") + "' "
cQuery += "   AND BM1_PLNUCO = E1_PLNUCOB "
cQuery += "   AND BM1_PREFIX = E1_PREFIXO "
cQuery += "   AND BM1_NUMTIT = E1_NUM "
cQuery += "   AND BM1_PARCEL = E1_PARCELA " 
cQuery += "   AND BM1_TIPTIT = E1_TIPO " 
cQuery += "   AND BM1.D_E_L_E_T_ = ' ' "

// Família
cQuery += "LEFT JOIN "+RetSqlName("BA3")+" BA3 "
cQuery += "ON BA3_FILIAL='"+xFilial('BA3')+"' "
cQuery += "  AND BA3_CODINT=BM1.BM1_CODINT "
cQuery += "  AND BA3_CODEMP=BM1.BM1_CODEMP "
cQuery += "  AND BA3_MATRIC=BM1.BM1_MATRIC "
cQuery += "  AND BA3.D_E_L_E_T_='' "

// Usuário
cQuery += "LEFT JOIN "+RetSqlName("BA1")+" BA1 "
cQuery += "ON BA1_FILIAL='"+xFilial('BA1')+"' "
cQuery += "  AND BA1_CODINT=BM1.BM1_CODINT "
cQuery += "  AND BA1_CODEMP=BM1.BM1_CODEMP "
cQuery += "  AND BA1_MATRIC=BM1.BM1_MATRIC "
cQuery += "  AND BA1_TIPREG=BM1.BM1_TIPREG "
cQuery += "  AND BA1.D_E_L_E_T_='' "

// Produto Saúde
cQuery += "LEFT JOIN "+RetSqlName("BI3")+" BI3 "
cQuery += "ON BI3_FILIAL='"+xFilial("BI3")+"' "
cQuery += " AND BI3_CODINT=BM1.BM1_CODINT "
If Upper(TcGetDb()) $ "ORACLE,POSTGRES,DB2,INFORMIX"		
	cQuery += "  AND ( BI3_CODIGO = DECODE(BA1.BA1_CODPLA, '    ', BA3.BA3_CODPLA, BA1.BA1_CODPLA) "
	cQuery += "  AND BI3_VERSAO = DECODE(BA1.BA1_VERSAO, '   ', BA3.BA3_VERSAO, BA1.BA1_VERSAO) ) "
Else
	cQuery += "  AND BI3_CODIGO = ("
	cQuery += "CASE WHEN BA1.BA1_CODPLA = '' THEN BA3.BA3_CODPLA "
	cQuery += "ELSE BA1.BA1_CODPLA END) "
	cQuery += "  AND BI3_VERSAO = ("
	cQuery += "CASE WHEN BA1.BA1_VERSAO = '' THEN BA3.BA3_VERSAO "
	cQuery += "ELSE BA1.BA1_VERSAO END) "
EndIf
cQuery += "  AND BI3.D_E_L_E_T_='' "

cQuery += " WHERE FK5_FILIAL = '" + xFilial("FK5") + "' "
cQuery	+= "AND SE1.E1_CODINT='"+MV_PAR02+"' "
cQuery	+= "AND SE1.E1_CODEMP>='"+MV_PAR03+"' "
cQuery	+= "AND SE1.E1_CODEMP<='"+MV_PAR04+"' "
if lDtCTB
	cQuery += "   AND FK5_DATA > '" +  dtos(dDatAte) + "' "
else
	cQuery += "   AND FK5_DTDISP > '" +  dtos(dDatAte) + "' "
endIf	
cQuery	+= "AND SE1.E1_TIPO NOT IN ('RA ','PA ',' NCC ',' NDF') "  
cQuery	+= "AND SUBSTRING(SE1.E1_ORIGEM,1,3) = 'PLS' " 
cQuery	+= "AND SE1.E1_TIPOLIQ NOT IN('LIQ','CAN') "
cQuery += "   AND FK5.D_E_L_E_T_ = ' ' "
cQuery	+= "AND SE1.D_E_L_E_T_=' ' "
cQuery	+= "  AND BM1.D_E_L_E_T_=' ' "

//consulta de titulos negociados
cQuery += " UNION ALL "

cQuery	:= "SELECT BM1_CODINT,BM1_CODEMP,BM1_CONEMP,BM1_VERCON,BM1_SUBCON,BM1_VERSUB,"
cQuery	+= "BM1_MATRIC,BM1_TIPREG,BM1_DIGITO," 
cQuery	+= "BM1_MES,BM1_ANO,BM1_VALOR, BM1.R_E_C_N_O_ AS BM1REG,"
cQuery	+= "BM1_TIPO,BM1_TIPTIT,BM1_PREFIX AS PREFIXO, BM1_NUMTIT AS NUMERO, BM1_PARCEL AS PARCELA,BM1_CODTIP,BM1_CODEVE,"
cQuery	+= "BM1_ALIAS, BM1_ORIGEM, BM1_PLNUCO,"
cQuery	+= "BI3.BI3_MODPAG," 
if lDtCTB
	cQuery += "FK5_DATA AS VENCTO, "
else
	cQuery += "FK5_DTDISP AS VENCTO, "
endIf	
cQuery	+= "SE1.E1_SALDO, SE1.E1_VALOR, SE1.E1_EMISSAO "

cQuery += " FROM " + PLSSQLNAME("FK5") + " FK5 "

cQuery += " INNER JOIN " + PLSSQLNAME("FK7") + " FK7 " 
cQuery += "    ON FK7_FILIAL = '" + xFilial("FK7") + "' "
cQuery += "   AND FK7_ALIAS  = 'SE1' "
cQuery += "   AND FK7.D_E_L_E_T_ = ' ' "
cQuery += "   AND FK7_IDDOC  = (SELECT FK1_A.FK1_IDDOC "
cQuery += "                       FROM " + PLSSQLNAME("FK1") + " FK1_A " 
cQuery += "                      WHERE FK1_A.FK1_FILIAL = '" + xFilial("FK1") + "' "
cQuery += "                        AND FK1_A.D_E_L_E_T_ = ' ' "
cQuery += "                        AND FK1_IDFK1 = (SELECT MIN(FKA_B.FKA_IDORIG) "
cQuery += "                                           FROM " + PLSSQLNAME("FKA") + " FKA_B " 
cQuery += "                                          WHERE FKA_B.FKA_FILIAL = '" + xFilial("FKA") + "' "
cQuery += "                                            AND FKA_B.FKA_TABORI = 'FK1' "
cQuery += "                                            AND FKA_B.D_E_L_E_T_ = ' ' "
cQuery += "                                            AND FKA_B.FKA_IDPROC = (SELECT MIN(FKA_A.FKA_IDPROC) "
cQuery += "                                                                      FROM " + PLSSQLNAME("FKA") + " FKA_A "
cQuery += "                                                                     WHERE FKA_A.FKA_FILIAL = '" + xFilial("FKA") + "' "
cQuery += "                                                                       AND FKA_A.FKA_TABORI = 'FK5' "
cQuery += "                                                                       AND FKA_A.D_E_L_E_T_  = ' ' "
cQuery += "                                                                       AND FKA_A.FKA_IDORIG = FK5.FK5_IDMOV) ) ) "

cQuery += " LEFT JOIN " + PLSSQLNAME("FK6") + " FK6 "
cQuery += "   ON FK6_FILIAL = '" + xFilial("FK6") + "' "
cQuery += "   AND FK6_IDORIG = FK5_IDMOV "
cQuery += "   AND FK6_TABORI = 'FK1' "
cQuery += "   AND FK6.D_E_L_E_T_ = ' ' "

cQuery += " INNER JOIN " + PLSSQLNAME("SE1") + " SE1 "
cQuery += "    ON E1_FILIAL	= SUBSTRING(FK7_CHAVE," + cValToChar(nPFilial)  + "," + cValToChar(nTFilial) + ") " 
cQuery += "   AND E1_PREFIXO	= SUBSTRING(FK7_CHAVE," + cValToChar(nPPrefixo) + "," + cValToChar(nTPrefixo) + ") "
cQuery += "   AND E1_NUM		= SUBSTRING(FK7_CHAVE," + cValToChar(nPNumero)  + "," + cValToChar(nTNumero) + ") "
cQuery += "   AND E1_PARCELA	= SUBSTRING(FK7_CHAVE," + cValToChar(nPParcela) + "," + cValToChar(nTParcela) + ") "
cQuery += "   AND E1_TIPO		= SUBSTRING(FK7_CHAVE," + cValToChar(nPTipo)  	+ "," + cValToChar(nTTipo) + ") "
cQuery += "   AND E1_CLIENTE	= SUBSTRING(FK7_CHAVE," + cValToChar(nPCliente) + "," + cValToChar(nTCliente) + ") "
cQuery += "   AND E1_LOJA		= SUBSTRING(FK7_CHAVE," + cValToChar(nPLoja)  	+ "," + cValToChar(nTLoja) + ") "
//AB-|FB-|FC-|FU-|IR-|IN-|IS-|PI-|CF-|CS-|FE-|IV- //IR- //IN- //NCC //NDF //RA //PA
cQuery += "   AND E1_TIPO NOT IN " + formatIn(MVABATIM+"|"+MVIRABT+"|"+MVINABT+"|"+MV_CRNEG+"|"+MV_CPNEG+"|"+MVPAGANT+"|"+MVRECANT ,"|") 
cQuery += "   AND E1_CODINT='"+MV_PAR02+"' "
cQuery += "   AND E1_CODEMP>='"+MV_PAR03+"' "
cQuery += "   AND E1_CODEMP<='"+MV_PAR04+"' "
cQuery += "   AND SUBSTRING(E1_ORIGEM,1,3) = 'PLS' " 
// a data de emissão deve ser menor que a informada no parâmetro
cQuery += "   AND E1_EMISSAO <='"+DtoS(dDatAte)+"' "	
cQuery += "   AND SE1.D_E_L_E_T_ = ' ' " 

//VERIFICA SE E UM TITULO NEGOCIADO
cQuery += "   INNER JOIN " + PLSSQLNAME("FI7") + " FI7 " 
cQuery += "      ON FI7.FI7_FILIAL = E1_FILIAL "
cQuery += "     AND FI7.FI7_PRFDES = E1_PREFIXO "
cQuery += "     AND FI7.FI7_NUMDES = E1_NUM "
cQuery += "     AND FI7.FI7_PARDES = E1_PARCELA "
cQuery += "     AND FI7.FI7_TIPDES = E1_TIPO "
cQuery += "     AND FI7.FI7_CLIDES = E1_CLIENTE "
cQuery += "     AND FI7.FI7_LOJDES = E1_LOJA "
cQuery += "     AND FI7.D_E_L_E_T_ = ' ' "

//POSICIONA NO TITULO PAI QUE ESTA AMARRADO COM A BM1
cQuery += "   INNER JOIN " + PLSSQLNAME("BM1") + " BM1 " 
cQuery += "      ON BM1.BM1_FILIAL = '" + xFilial("BM1") + "' "
cQuery += "     AND BM1.BM1_PREFIX = FI7.FI7_PRFORI "
cQuery += "     AND BM1.BM1_NUMTIT = FI7.FI7_NUMORI "
cQuery += "     AND BM1.BM1_PARCEL = FI7.FI7_PARORI "
cQuery += "     AND BM1.BM1_TIPTIT = FI7.FI7_TIPORI "
cQuery += "     AND BM1.D_E_L_E_T_ = ' '  "

// Família
cQuery	+= "LEFT JOIN "+RetSqlName("BA3")+" BA3 "
cQuery	+= "ON BA3_FILIAL='"+xFilial('BA3')+"' "
cQuery	+= "  AND BA3_CODINT=BM1.BM1_CODINT "
cQuery	+= "  AND BA3_CODEMP=BM1.BM1_CODEMP "
cQuery	+= "  AND BA3_MATRIC=BM1.BM1_MATRIC "
cQuery	+= "  AND BA3.D_E_L_E_T_='' "

// Usuário
cQuery	+= "LEFT JOIN "+RetSqlName("BA1")+" BA1 "
cQuery	+= "ON BA1_FILIAL='"+xFilial('BA1')+"' "
cQuery	+= "  AND BA1_CODINT=BM1.BM1_CODINT "
cQuery	+= "  AND BA1_CODEMP=BM1.BM1_CODEMP "
cQuery	+= "  AND BA1_MATRIC=BM1.BM1_MATRIC "
cQuery	+= "  AND BA1_TIPREG=BM1.BM1_TIPREG "
cQuery	+= "  AND BA1.D_E_L_E_T_='' "

// Produto Saúde
cQuery	+= "LEFT JOIN "+RetSqlName("BI3")+" BI3 "
cQuery	+= "ON BI3_FILIAL='"+xFilial("BI3")+"' "
cQuery	+= "  AND BI3_CODINT=BM1.BM1_CODINT "
If Upper(TcGetDb()) $ "ORACLE,POSTGRES,DB2,INFORMIX"		
	cQuery	+= "  AND ( BI3_CODIGO = DECODE(BA1.BA1_CODPLA, '    ', BA3.BA3_CODPLA, BA1.BA1_CODPLA) "
	cQuery	+= "  AND BI3_VERSAO = DECODE(BA1.BA1_VERSAO, '   ', BA3.BA3_VERSAO, BA1.BA1_VERSAO) ) "
Else
	cQuery	+= "  AND BI3_CODIGO = ("
	cQuery	+= "CASE WHEN BA1.BA1_CODPLA = '' THEN BA3.BA3_CODPLA "
	cQuery	+= "ELSE BA1.BA1_CODPLA END) "
	cQuery	+= "  AND BI3_VERSAO = ("
	cQuery	+= "CASE WHEN BA1.BA1_VERSAO = '' THEN BA3.BA3_VERSAO "
	cQuery	+= "ELSE BA1.BA1_VERSAO END) "
EndIf
cQuery	+= "  AND BI3.D_E_L_E_T_='' "

cQuery += " WHERE FK5_FILIAL = '" + xFilial("FK5") + "' "
If lDtCTB
	cQuery += "  AND FK5_DATA > '" +  dtos(lastDate(dDatAte)) + "' "
else
	cQuery += "  AND FK5_DTDISP > '" +  dtos(lastDate(dDatAte)) + "' "
endIf	

cQuery += "  AND FK5.D_E_L_E_T_ = ' ' "

cQuery	+= "  AND BM1.D_E_L_E_T_=' ' "
cQuery	+= cWhere		// Adição do conteúdo do ponto de entrada, caso exista.

//Consulta de titulos em aberto
cQuery += " UNION ALL "

cQuery	:= "SELECT BM1_CODINT,BM1_CODEMP,BM1_CONEMP,BM1_VERCON,BM1_SUBCON,BM1_VERSUB,"
cQuery	+= "BM1_MATRIC,BM1_TIPREG,BM1_DIGITO," 
cQuery	+= "BM1_MES,BM1_ANO,BM1_VALOR, BM1.R_E_C_N_O_ AS BM1REG,"
cQuery	+= "BM1_TIPO,BM1_TIPTIT,BM1_PREFIX AS PREFIXO, BM1_NUMTIT AS NUMERO, BM1_PARCEL AS PARCELA,BM1_CODTIP,BM1_CODEVE,"
cQuery	+= "BM1_ALIAS, BM1_ORIGEM, BM1_PLNUCO,"
cQuery	+= "BI3.BI3_MODPAG," 
if lDtCTB
	cQuery += "E1_VENCTO AS VENCTO, "
else
	cQuery += "E1_VENCREA AS VENCTO, "
endIf	
cQuery	+= "SE1.E1_SALDO, SE1.E1_VALOR, SE1.E1_EMISSAO "

cQuery += " FROM " + PLSSQLNAME("SE1") + " SE1 "

//POSICIONA NO TITULO PAI QUE ESTA AMARRADO COM A BM1
cQuery += "   INNER JOIN " + PLSSQLNAME("BM1") + " BM1 " 
cQuery += "      ON BM1.BM1_FILIAL = '" + xFilial("BM1") + "' "
cQuery += "     AND BM1.BM1_PREFIX = SE1.E1_PREFIXO "
cQuery += "     AND BM1.BM1_NUMTIT = SE1.E1_NUM "
cQuery += "     AND BM1.BM1_PARCEL = SE1.E1_PARCELA "
cQuery += "     AND BM1.BM1_TIPTIT = SE1.E1_TIPO  "
cQuery += "     AND BM1.D_E_L_E_T_ = ' '  "

// Família
cQuery	+= "LEFT JOIN "+RetSqlName("BA3")+" BA3 "
cQuery	+= "ON BA3_FILIAL='"+xFilial('BA3')+"' "
cQuery	+= "  AND BA3_CODINT=BM1.BM1_CODINT "
cQuery	+= "  AND BA3_CODEMP=BM1.BM1_CODEMP "
cQuery	+= "  AND BA3_MATRIC=BM1.BM1_MATRIC "
cQuery	+= "  AND BA3.D_E_L_E_T_='' "

// Usuário
cQuery	+= "LEFT JOIN "+RetSqlName("BA1")+" BA1 "
cQuery	+= "ON BA1_FILIAL='"+xFilial('BA1')+"' "
cQuery	+= "  AND BA1_CODINT=BM1.BM1_CODINT "
cQuery	+= "  AND BA1_CODEMP=BM1.BM1_CODEMP "
cQuery	+= "  AND BA1_MATRIC=BM1.BM1_MATRIC "
cQuery	+= "  AND BA1_TIPREG=BM1.BM1_TIPREG "
cQuery	+= "  AND BA1.D_E_L_E_T_='' "

// Produto Saúde
cQuery	+= "LEFT JOIN "+RetSqlName("BI3")+" BI3 "
cQuery	+= "ON BI3_FILIAL='"+xFilial("BI3")+"' "
cQuery	+= "  AND BI3_CODINT=BM1.BM1_CODINT "
If Upper(TcGetDb()) $ "ORACLE,POSTGRES,DB2,INFORMIX"		
	cQuery	+= "  AND ( BI3_CODIGO = DECODE(BA1.BA1_CODPLA, '    ', BA3.BA3_CODPLA, BA1.BA1_CODPLA) "
	cQuery	+= "  AND BI3_VERSAO = DECODE(BA1.BA1_VERSAO, '   ', BA3.BA3_VERSAO, BA1.BA1_VERSAO) ) "
Else
	cQuery	+= "  AND BI3_CODIGO = ("
	cQuery	+= "CASE WHEN BA1.BA1_CODPLA = '' THEN BA3.BA3_CODPLA "
	cQuery	+= "ELSE BA1.BA1_CODPLA END) "
	cQuery	+= "  AND BI3_VERSAO = ("
	cQuery	+= "CASE WHEN BA1.BA1_VERSAO = '' THEN BA3.BA3_VERSAO "
	cQuery	+= "ELSE BA1.BA1_VERSAO END) "
EndIf
cQuery	+= "  AND BI3.D_E_L_E_T_='' "

cQuery += " WHERE E1_FILIAL = '" + xFilial("SE1") + "' "
//AB-|FB-|FC-|FU-|IR-|IN-|IS-|PI-|CF-|CS-|FE-|IV- //IR- //IN- //NCC //NDF //RA //PA
cQuery += "   AND E1_TIPO NOT IN " + formatIn(MVABATIM+"|"+MVIRABT+"|"+MVINABT+"|"+MV_CRNEG+"|"+MV_CPNEG+"|"+MVPAGANT+"|"+MVRECANT ,"|") 
cQuery += "   AND SE1.E1_CODINT='"+MV_PAR02+"' "
cQuery += "   AND SE1.E1_CODEMP>='"+MV_PAR03+"' "
cQuery += "   AND SE1.E1_CODEMP<='"+MV_PAR04+"' "
cQuery += "   AND SUBSTRING(SE1.E1_ORIGEM,1,3) = 'PLS' " 
// a data de emissão deve ser menor que a informada no parâmetro
cQuery += "   AND SE1.E1_EMISSAO <='"+DtoS(dDatAte)+"' "	
cQuery += "   AND SE1.E1_BAIXA > '"+DtoS(dDatAte)+"' OR SE1.E1_BAIXA = '' "	
cQuery += "   AND SE1.D_E_L_E_T_ = ' ' " 

cQuery	+= "  AND BM1.D_E_L_E_T_=' ' "

cQuery	+= "ORDER BY BM1_ANO,BM1_MES,BI3_MODPAG,E1_EMISSAO,"
cQuery	+= "BM1_CODINT,BM1_CODEMP,BM1_CONEMP,BM1_VERCON,BM1_SUBCON,BM1_VERSUB,BM1_MATRIC,BM1_TIPREG "

nHandle := fCreate('QryDISR.sql', 0)
fWrite(nHandle, CHR(13)+CHR(10)+cQuery+CHR(13)+CHR(10) )
fClose(nHandle)

//cQuery := "select * from "+ oTempTable:GetRealName()
MPSysOpenQuery( ChangeQuery(cQuery), 'TRBLIV' )
TCSetField("TRBLIV","BM1_VALOR","N",16,2)
TCSetField("TRBLIV","E1_VALOR","N",16,2)
TCSetField("TRBLIV","E1_SALDO","N",16,2)
TCSetField("TRBLIV","VENCTO","D",08,0)
TCSetField("TRBLIV","BM1REG","N",16,0)


//-------------------
//Criação da Temporaria para Evitar recalculo de saldo do Titulo
//-------------------
aFields := {}
aadd(aFields,{"CHAVE","C",40,0})
aadd(aFields,{"VALOR1","N",16,2})
aadd(aFields,{"VALOR2","N",16,2})
oTempTabl2 := FWTemporaryTable():New( "TITTMP", aFields )
oTempTabl2:AddIndex("INDCHV", {"CHAVE"} )
oTempTabl2:Create()

// Indice para busca: filial + tabela + reg origem
CV3->(dbSetOrder(3))

dbSelectArea('TRBLIV')
dbGoTop()
While !TRBLIV->(EOF())
	BM1->(dbGoTo(TRBLIV->BM1REG))

	// Classifica e armazena os valores, se achou contabilização
	If CV3->(msSeek(xFilial('CV3')+'BM1'+AllTrim(Str(TRBLIV->BM1REG)) ) )

		// Pesquisa se já calculou valor em aberto para este título
		If !TITTMP->(dbSeek(TRBLIV->(PREFIXO+NUMERO+PARCELA+BM1_TIPTIT)+DTOS(dDatAte),.F.) )
			// Função que retona o Valor Recebido e Valor Total, mesmo que haja renegociação de títulos
			aRecTit := PLRETVLRTOT(TRBLIV->(PREFIXO+NUMERO+PARCELA+BM1_TIPTIT),dDatAte)
			// aRecTit[1]	// Valor Recebido 	= E1_VALOR - E1_SALDO
			// aRecTit[2]	// Valor Total		= E1_VALOR
			RecLock('TITTMP',.T.)
			TITTMP->CHAVE	:= TRBLIV->(PREFIXO+NUMERO+PARCELA+BM1_TIPTIT)+DTOS(dDatAte)
			TITTMP->VALOR1	:= aRecTit[1]
			TITTMP->VALOR2	:= aRecTit[2]
			TITTMP->(msUnlock())
		Else
			aRecTit := { TITTMP->VALOR1, TITTMP->VALOR2 }
		EndIf

		// Se não houver valor a receber, vai para o próximo registro.
		If aRecTit[1] == aRecTit[2] 
			TRBLIV->(dbSkip())
			Loop
		EndIf		
		
		nValor := (TRBLIV->BM1_VALOR/aRecTit[2]) * ( aRecTit[2] - aRecTit[1] ) 
		// Se for crédito, deve aparecer subtraindo
		If TRBLIV->BM1_TIPO == '2'		
			nValor := nValor * -1
		EndIf 		  
		
		// Se Debito
		If CV3->CV3_DC == '1'
			cConta	:= CV3->CV3_DEBITO
			nVez	:= 1
		// Se Credito
		ElseIf CV3->CV3_DC == '2'
			cConta	:= CV3->CV3_CREDIT
			nVez	:= 1
		// Se Partida Dobrada
		ElseIf CV3->CV3_DC == '3'
			cConta	:= CV3->CV3_DEBITO		
			cConta2	:= CV3->CV3_CREDIT
			nVez	:= 2
		Else
			TRBLIV->(dbSkip())
			Loop
		EndIf

		nQtDias	:= dDatAte - TRBLIV->VENCTO   
		
		For nVar := 1 to nVez
		
			cConta	:= AllTrim(IIf(nVar==1,cConta,cConta2))		
			For nCta := Len(cConta) to 1 Step -1
				nPos := aScan(aContas, {|x| x[1] == Subs(cConta,1,nCta)} )
				// Se achou, sai do loop
				If nPos > 0 
					Exit
				EndIf
			Next nCta
			
			// Se nao achou, pula registro
			If nPos == 0
				Loop
			EndIf
			
			// Se titulo a vencer
			If nQtDias <= 0
				// Se posicao do aContas[2] maior que 10, volta para menos 9 e inverte o valor, pois é conta redutora
				// Como a primeira posição é o identificador da quantidade de dias, soma 1 na coluna que será posicionada
				aDiopISR[ 1, IIf(aContas[nPos,2]>10,aContas[nPos,2]-9,aContas[nPos,2]+1) ] += IIf(aContas[nPos,2]>10,-nValor,nValor)

			// Vencidos de 1 até 30 dias
			Elseif nQtDias <= 30
				aDiopISR[ 2, IIf(aContas[nPos,2]>10,aContas[nPos,2]-9,aContas[nPos,2]+1) ] += IIf(aContas[nPos,2]>10,-nValor,nValor)

			// Vencidos de 31 até 60 dias	
			ElseIf nQtDias <= 60
				aDiopISR[ 3, IIf(aContas[nPos,2]>10,aContas[nPos,2]-9,aContas[nPos,2]+1) ] += IIf(aContas[nPos,2]>10,-nValor,nValor)
	
			// Vencidos de 61 a 90 dias
			ElseIf nQtDias <= 90
				aDiopISR[ 4, IIf(aContas[nPos,2]>10,aContas[nPos,2]-9,aContas[nPos,2]+1) ] += IIf(aContas[nPos,2]>10,-nValor,nValor)
	
			// Vencidos a mais de 90 dias
			Elseif nQtDias > 90	
				aDiopISR[ 5, IIf(aContas[nPos,2]>10,aContas[nPos,2]-9,aContas[nPos,2]+1) ] += IIf(aContas[nPos,2]>10,-nValor,nValor)
	
			EndIf
			// Adiciona na totalização
			aDiopISR[ 6, IIf(aContas[nPos,2]>10,aContas[nPos,2]-9,aContas[nPos,2]+1) ] += IIf(aContas[nPos,2]>10,-nValor,nValor)
			lRet	:= .T.
		
		Next nVar
		
	EndIf
	TRBLIV->(dbSkip())

EndDo

// Limpa os arrays
aSize(aFields,1)
aDel(aFields,1)
aSize(aContas,1)
aDel(aContas,1)

// Fecha os temporarios
TRBLIV->(dbCloseArea())
TITTMP->(dbCloseArea())

Return({ lRet, aDiopISR })

