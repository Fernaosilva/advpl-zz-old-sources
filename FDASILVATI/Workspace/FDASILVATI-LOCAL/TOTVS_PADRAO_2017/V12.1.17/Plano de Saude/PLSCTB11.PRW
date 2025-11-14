#INCLUDE 'PROTHEUS.CH'
#INCLUDE "PLSCTB11.CH" 

#DEFINE VAR_CHAVE	 	 1
#DEFINE VAR_STATUS		 2     
#DEFINE VAR_COUNT		 3
#DEFINE VAR_REG		 	 4

#DEFINE LP_PROVISAO		 "9A1" 
#DEFINE LP_BAIXA		 "9AX"
#DEFINE LP_CANCELA_BAIXA "9B6"  

#DEFINE CTBPLSROT		 "PLSCTB11"

static lFwCodFil := findFunction("FWCodFil")
static aPadrao 	 := { { LP_PROVISAO, .f. }, { LP_BAIXA, .f. }, { LP_CANCELA_BAIXA, .f. } }

/*/{Protheus.doc} PLSCTB11 
Contabilizacao de Receita - Provisão , Inclusao, Baixa e Cancelamento de Baixa

@author  PLS TEAM
@version P12
@since   21.03.27
/*/
function PLSCTB11()
local nOpca 	:= 0
local nI		:= 0
local cPerg 	:= "PLSCTB11 "
local aSays 	:= {}
local aButtons 	:= {}
local aRecnoSM0 := {}
local lOpen 	:= .f. 
local lVeriFil  := .f. 
local lRet		:= .f.
local lRetAux	:= .f.
local cLT       := loteCont("PLSREC")

private cCadastro := STR0001 //"Contabilização Off-line de Receita"

//posiciona lote CTB                                           
if empty(cLT)
	aviso(STR0008,'Lote não encontrado - chave [PLSREC]',{"Ok"}) //"Atenção" 
	return
endIf

if !pergunte(cPerg, .t. )
	return
endIf

lVeriFil := (MV_PAR04 == 1)

if empty(MV_PAR02) .or. empty(MV_PAR03)
	aviso(STR0007,STR0035,{"Ok"}) //"Atenção" ## 'Necessário informar o mês e ano!'
	return
endIf

aadd(aSays,STR0002) //"Este programa tem como objectivo criar movimento contábil de Receita."
aadd(aSays,STR0003) //"Inclusão, Baixa e Cancelamento de Baixa"

aadd(aButtons,{5, .t. ,{|| pergunte(cPerg, .t.  ) }})
aadd(aButtons,{1, .t. ,{|| nOpca:= 1, if( conaOk(), fechaBatch(), nOpca:=0 ) }})
aadd(aButtons,{2, .t. ,{|| fechaBatch() }})

formBatch(cCadastro,aSays,aButtons)

if nOpca == 1

    if lVeriFil 
    
        processa( {|| updEmp(aRecnoSM0,lOpen)  }, STR0004 ,STR0005, .f.) // "Aguarde"## "Processando..."
        
        if !(empty(aRecnoSM0))
        
            cFilBkp := cFilAnt
            
            for nI := 1 to  len(aRecnoSM0) step 1
            
                if aRecnoSM0[nI,1]

                    dbSelectArea("SM0")
                    dbGotop()
                    msGoTo(aRecnoSM0[nI,9])

                    cFilAnt := iIf(lFwCodFil,iIf(findFunction("FWCODFIL"),fwCodFil(),SM0->M0_CODFIL),SM0->M0_CODFIL)

                    processa( {|lEnd| lRetAux := PLINFDAD(cLT) }, STR0004, STR0006 + SM0->M0_CODFIL + "/" + SM0->M0_FILIAL, .f.) //"Aguarde" ##"Gerando Contabilização de Receitas"
                    
                endIf
                
                if lRetAux
                	lRet := lRetAux
                endIf
            next

            cFilAnt := cFilBkp
        else 
            aviso(STR0007,STR0008,{"OK"}) //"Atenção" ##"Não foram selecionadas as filiais a serem processadas"
            return 
        endIf
        
    else
        
        processa( {|lEnd| lRet := PLINFDAD(cLT) }, STR0004, STR0006) //"Aguarde" ##"Gerando Contabilização de Receitas"
			
    endIf
    
    if (lRet)
		aviso(STR0007,STR0009 + chr(13) + STR0010,{"Ok"})//"Atenção" ##"Movimento gerado!" ## "Para conferir, acesse o modulo contábil."
	else
		aviso(STR0007,STR0011,{"Ok"}) //"Atenção" ## "Nenhum registro encontrado para os parâmetros informados!"
	endIf
    
endIf

return 

/*/{Protheus.doc} PLINFDAD 
Contabilizacao de Titulos

@author  PLS TEAM
@version P12
@since   21.03.17
/*/
static function PLINFDAD(cLT)
local aArea 		:= getArea()
local nProc			:= 0
local nX			:= 0
local nTotReg		:= 0
local nNumProc 		:= iIf( MV_PAR05 == 1, getNewPar("MV_CBD7THR", 0), 0 )
local nTipo			:= MV_PAR06                            
local cDesLP		:= iIf(nTipo == 1, LP_PROVISAO, LP_BAIXA+LP_CANCELA_BAIXA)
local cMsg 			:= ""
local cTabMult		:= ""
local cSqlMThread	:= ""
local cInicio		:= ""
local cFim			:= ""
local cSemaforo		:= ""
local cRaizNome		:= "CTBPLSREC"
local lAglut 		:= (MV_PAR01 == 1) 
local lRet			:= .f.
local aProcs 		:= {}
local cPath	 		:= getPathSemaforo()
local cSemaApp		:= CTBPLSROT + '_' + cRaizNome + '_' + cDesLP + ".smf"
local nH			:= 0

aEval( aPadrao,{|x| x[2] := verPadrao(x[1]) } )

if ( nTipo == 1 .and. !aPadrao[1,2]) .or. (nTipo == 2 .and. (!aPadrao[2,2] .and. !aPadrao[3,2]))
  
    if nTipo == 1
    	cMsg := aPadrao[1,1]
    else
    	cMsg := aPadrao[2,1] + ', ' + aPadrao[3,1]
    endIf	
    
endIf
    
if !empty(cMsg)
    aviso( STR0007,STR0012 + cMsg,{"OK"} ) //"Atenção" ##"Para contabilizar é necessário criar os seguintes Lançamentos Padronizados: "
    return 
endIf

if ( nH := plsAbreSem(cSemaApp, .f.) ) == 0
	aviso(STR0008,'Existe outro processo sendo executado, por favor, aguarde!',{"Ok"}) //"Atenção" 
	return
endIf

//Monta o arquivo de trabalho
cTabMult := PLRETDAD(@cSqlMThread)

if !empty(cTabMult) .and. (cTabMult)->(!eof())

	lRet := .t.
	
	if nNumProc > 15
		nNumProc := 15
	endIf

	// MultiThread
	if nNumProc >= 1
	 	
		aProcs := PROMThread(cTabMult, cRaizNome, 'REC', nTipo, cDesLP)

	 	if select(cTabMult) > 0
			(cTabMult)->( dbCloseArea() )
		endIf

		procRegua(len(aProcs))
		
		cInicio := strZero(1,10)
		cFim	:= strZero(len(aProcs),10)
		
		//Inicializa as Threads Transação controlada
		for nX := 1 to len(aProcs)
			
			if proLimTh(CTBPLSROT, cDesLP, nNumProc, cPath, @cSemaforo, @nProc)
				
				incProc('Proc. Movimento de [' + cInicio + '] até [' + cFim + '] - ' + strZero(aProcs[nX,VAR_COUNT],10))						
				
				startJob("JOBRPCTB11", getEnvServer(), .f., cEmpAnt, cFilAnt, aProcs[nX,VAR_STATUS], aProcs[nX,VAR_CHAVE], aProcs[nX,VAR_COUNT], aProcs[nX,VAR_REG], cSqlMThread, lAglut, CTBPLSROT, cDesLP, nTipo, cSemaforo, cLT)
				
				sleep(2000)
				
			endIf
			
		next
		
		incProc( 'Finalizando Movimentação - [' + cDesLP + ']' )
		processMessage()
				
		lRet 	:= jobTHRMoni(aProcs, VAR_STATUS, VAR_CHAVE, VAR_COUNT, VAR_REG, cPath, CTBPLSROT, nNumProc, cDesLP)

		aProcs 	:= aSize(aProcs,0)
		aProcs 	:= {}

	else
	
		(cTabMult)->(dbEval({|| nTotReg++ }))
		(cTabMult)->(dbGotop())
		
		procRegua(nTotReg)
	
		lRet := PLPRODADTIT(cTabMult, lAglut, nTotReg, nTipo, cLT)

		if select(cTabMult) > 0
			(cTabMult)->(dbCloseArea())
		endIf
		
	endIf
	
endIf

restArea(aArea)

PLSFechaSem(nH,cSemaApp)

return lRet

/*/{Protheus.doc} PLRETDAD
Seleciona registro para processar a contabilidade 

@author  PLS TEAM
@version P12
@since   21.03.17
/*/
static function PLRETDAD(cSqlMThread)
local aArea			:= getArea()
local nX			:= 0
local cSql			:= ""
local cTab			:= PLSNAlias()
local cMes			:= ""
local cAno			:= ""
local nTipo			:= 1

local nTFilial		:= tamSX3("E1_FILIAL")[1]
local nPFilial		:= 1

local nTPrefixo		:= tamSX3("E1_PREFIXO")[1]
local nPPrefixo		:= nPFilial + nTFilial + 1

local nTNumero		:= tamSX3("E1_NUM")[1]
local nPNumero		:= nPPrefixo + nTPrefixo + 1

local nTParcela		:= tamSX3("E1_PARCELA")[1]
local nPParcela		:= nPNumero + nTNumero +  1

local nTTipo		:= tamSX3("E1_TIPO")[1]
local nPTipo		:= nPParcela + nTParcela + 1

local nTCliente		:= tamSX3("E1_CLIENTE")[1]
local nPCliente		:= nPTipo + nTTipo + 1

local nTLoja		:= tamSX3("E1_LOJA")[1]
local nPLoja		:= nPCliente + nTCliente + 1

local lDtCTB		:= getNewPar("MV_PLDTREC", '0') == '0'

local lVeriFil		:= .f.
local dData			:= stod('')
local aStruSQL		:= {}
local aMotBx		:= {}

default cSqlMThread	:= ''

incProc(STR0013) //"Aguarde, preparando dados..."

if empty(cSqlMThread)
	
	cMes	:= MV_PAR02
	cAno	:= MV_PAR03
	dData	:= stod( cAno + cMes + '01' )
	lVeriFil:= (MV_PAR04 == 1)
	nTipo	:= MV_PAR06
	
	//inclusao
	if nTipo = 1

		cSql := " SELECT E1_EMISSAO EMISSAO, E1_FILIAL, E1_PREFIXO, E1_NUM, E1_PARCELA, E1_CLIENTE, E1_LOJA, E1_NATUREZ, E1_TIPO, " 

		cSql += "        SE1.R_E_C_N_O_ SE1Recno, "
		cSql += "        0 FI7Recno, "
		cSql += "        0 FK5Recno, "
		
		cSql += "        BM1_FILIAL, BM1_CODINT, BM1_CODEMP, BM1_MATRIC, BM1_TIPREG, BM1_DIGITO, BM1_SEQ, "
		cSql += "        BM1_CONEMP, BM1_VERCON, BM1_SUBCON, BM1_VERSUB, BM1_MATUSU, BM1_MES, BM1_ANO, BM1_TIPO, "
		cSql += "        BM1_VALOR, BM1_CODTIP, BM1_CODEVE, BM1_ANOBAI, BM1_MESBAI, BM1_INTERC, BM1_TIPINT, BM1_NIVCOB, "
		cSql += "        BM1_PLNUCO, BM1_PREFIX, BM1_NUMTIT, BM1_PARCEL, BM1_TIPTIT, BM1_ORIGEM, BM1_NUMPAR, BM1_ALIAS, "
		cSql += "        BM1_ORIGEM, BM1.R_E_C_N_O_ BM1Recno "
		
		cSql += " FROM " + retSQLName("SE1") + " SE1, " + retSQLName("BM1") + " BM1 " 

		if lVeriFil
			cSql += " WHERE E1_FILORIG = '" + cFilAnt + "' "
		else
			cSql += " WHERE E1_FILIAL = '" + xFilial("SE1") + "' "
		endIf
		
		cSql += " AND E1_EMISSAO BETWEEN '" + dtos(firstDate(dData)) + "' AND '" +  dtos(lastDate(dData)) + "' "
		cSql += " AND E1_LA = '" + space( tamSX3("E1_LA")[1] ) + "' "
		
		//AB-|FB-|FC-|FU-|IR-|IN-|IS-|PI-|CF-|CS-|FE-|IV- //IR- //IN- //NCC //NDF //RA //PA
		cSql += " AND E1_TIPO NOT IN " + formatIn(MVABATIM+"|"+MVIRABT+"|"+MVINABT+"|"+MV_CRNEG+"|"+MV_CPNEG+"|"+MVPAGANT+"|"+MVRECANT ,"|") 
		cSql += " AND SE1.D_E_L_E_T_ = ' ' "

		cSql += " AND BM1_FILIAL     = '" + xFilial("BM1") + "' "
		cSql += " AND BM1_PLNUCO     = E1_PLNUCOB "
		cSql += " AND BM1_PREFIX     = E1_PREFIXO "
		cSql += " AND BM1_NUMTIT     = E1_NUM "
		cSql += " AND BM1_PARCEL     = E1_PARCELA "
		cSql += " AND BM1_TIPTIT     = E1_TIPO "
		cSql += " AND BM1_LAPRO      = '" + space( tamSX3("BM1_LAPRO")[1] ) + "' "	
		cSql += " AND BM1.D_E_L_E_T_ = ' ' "

		cSql += " ORDER BY E1_FILIAL, E1_PREFIXO, E1_NUM, E1_PARCELA, E1_TIPO, BM1_SEQ "
	
	//baixa e cancelamento da baixa
	else
		
		cSql := " SELECT E1_FILIAL, E1_PREFIXO, E1_NUM, E1_PARCELA, E1_CLIENTE, E1_LOJA, E1_NATUREZ, E1_TIPO, " 
		
		cSql += "        SE1.R_E_C_N_O_ SE1Recno, "
		cSql += "        0 FI7Recno, "
		cSql += "        FK5.R_E_C_N_O_ FK5Recno, "
				
		cSql += "        FK5_FILIAL, FK5_DATA EMISSAO, FK5_DTDISP DISPONIBILIDADE, FK5_NATURE, FK5_RECPAG, FK5_TPDOC, FK5_IDDOC, FK5_SEQ, "

		cSql += "        FK6.R_E_C_N_O_ FK6Recno,FK6_VALCAL, FK6_VALMOV, FK6_RECPAG,FK6_TPDOC, "
		
		cSql += "        BM1.BM1_FILIAL,BM1.BM1_CODINT,BM1.BM1_CODEMP,BM1.BM1_MATRIC,BM1.BM1_TIPREG,BM1.BM1_DIGITO,BM1.BM1_SEQ,BM1.BM1_CONEMP, "
		cSql += "        BM1.BM1_VERCON,BM1.BM1_SUBCON,BM1.BM1_VERSUB,BM1.BM1_MATUSU,BM1.BM1_MES,BM1.BM1_ANO,BM1.BM1_TIPO,BM1.BM1_VALOR, "
		cSql += "        BM1.BM1_CODTIP,BM1.BM1_CODEVE,BM1.BM1_ANOBAI,BM1.BM1_MESBAI,BM1.BM1_INTERC,BM1.BM1_TIPINT,BM1.BM1_NIVCOB, "
		cSql += "        BM1.BM1_PLNUCO,BM1.BM1_PREFIX,BM1.BM1_NUMTIT,BM1.BM1_PARCEL,BM1.BM1_TIPTIT,BM1.BM1_ORIGEM, "
		cSql += "        BM1.BM1_NUMPAR,BM1.BM1_ALIAS,BM1.BM1_ORIGEM,BM1.R_E_C_N_O_ BM1Recno  " 

		cSql += " FROM " + retSQLName("FK5") + " FK5 "

		cSql += " INNER JOIN " + retSQLName("FK7") + " FK7 " 
		cSql += "    ON FK7_FILIAL = '" + xFilial("FK7") + "' "
		cSql += "   AND FK7_ALIAS  = 'SE1' "
		cSql += "   AND FK7.D_E_L_E_T_ = ' ' "
		cSql += "   AND FK7_IDDOC  = (SELECT FK1_A.FK1_IDDOC "
		cSql += "                       FROM " + retSQLName("FK1") + " FK1_A " 
		cSql += "                      WHERE FK1_A.FK1_FILIAL = '" + xFilial("FK1") + "' "
		cSql += "                        AND FK1_A.D_E_L_E_T_ = ' ' "
		cSql += "                        AND FK1_IDFK1 = (SELECT MIN(FKA_B.FKA_IDORIG) "
		cSql += "                                           FROM " + retSQLName("FKA") + " FKA_B " 
		cSql += "                                          WHERE FKA_B.FKA_FILIAL = '" + xFilial("FKA") + "' "
		cSql += "                                            AND FKA_B.FKA_TABORI = 'FK1' "
		cSql += "                                            AND FKA_B.D_E_L_E_T_ = ' ' "
		cSql += "                                            AND FKA_B.FKA_IDPROC = (SELECT MIN(FKA_A.FKA_IDPROC) "
		cSql += "                                                                      FROM " + retSQLName("FKA") + " FKA_A "
		cSql += "                                                                     WHERE FKA_A.FKA_FILIAL = '" + xFilial("FKA") + "' "
		cSql += "                                                                       AND FKA_A.FKA_TABORI = 'FK5' "
		cSql += "                                                                       AND FKA_A.D_E_L_E_T_  = ' ' "
		cSql += "                                                                       AND FKA_A.FKA_IDORIG = FK5.FK5_IDMOV) ) ) "
	
		cSql += " LEFT JOIN " + retSQLName("FK6") + " FK6 "
		cSql += "   ON FK6_FILIAL = '" + xFilial("FK6") + "' "
		cSql += "  AND FK6_IDORIG = FK5_IDMOV "
		cSql += "  AND FK6_TABORI = 'FK1' "
		cSql += "  AND FK6.D_E_L_E_T_ = ' ' "
	
		cSql += " INNER JOIN " + retSQLName("SE1") + " SE1 "
		cSql += "    ON E1_FILIAL	= SUBSTRING(FK7_CHAVE," + cValToChar(nPFilial)  + "," + cValToChar(nTFilial) + ")" 
		cSql += "   AND E1_PREFIXO	= SUBSTRING(FK7_CHAVE," + cValToChar(nPPrefixo) + "," + cValToChar(nTPrefixo) + ") "
		cSql += "   AND E1_NUM		= SUBSTRING(FK7_CHAVE," + cValToChar(nPNumero)  + "," + cValToChar(nTNumero) + ") "
		cSql += "   AND E1_PARCELA	= SUBSTRING(FK7_CHAVE," + cValToChar(nPParcela) + "," + cValToChar(nTParcela) + ") "
		cSql += "   AND E1_TIPO		= SUBSTRING(FK7_CHAVE," + cValToChar(nPTipo)  	+ "," + cValToChar(nTTipo) + ") "
		cSql += "   AND E1_CLIENTE	= SUBSTRING(FK7_CHAVE," + cValToChar(nPCliente) + "," + cValToChar(nTCliente) + ") "
		cSql += "   AND E1_LOJA		= SUBSTRING(FK7_CHAVE," + cValToChar(nPLoja)  	+ "," + cValToChar(nTLoja) + ") "

		//AB-|FB-|FC-|FU-|IR-|IN-|IS-|PI-|CF-|CS-|FE-|IV- //IR- //IN- //NCC //NDF //RA //PA
		cSql += "   AND E1_TIPO NOT IN " + formatIn(MVABATIM+"|"+MVIRABT+"|"+MVINABT+"|"+MV_CRNEG+"|"+MV_CPNEG+"|"+MVPAGANT+"|"+MVRECANT ,"|") 
		cSql += "   AND SE1.D_E_L_E_T_ = ' ' " 

		cSql += " INNER JOIN " + retSQLName("BM1") + " BM1 "
		cSql += "    ON BM1_FILIAL =  '" + xFilial("BM1") + "' "
		cSql += "   AND BM1_PLNUCO = E1_PLNUCOB "
		cSql += "   AND BM1_PREFIX = E1_PREFIXO "
		cSql += "   AND BM1_NUMTIT = E1_NUM "
		cSql += "   AND BM1_PARCEL = E1_PARCELA " 
		cSql += "   AND BM1_TIPTIT = E1_TIPO " 
		cSql += "   AND BM1.D_E_L_E_T_ = ' ' "

		if lVeriFil
			cSql += " WHERE FK5_FILORI = '" + cFilAnt + "' "
		else
			cSql += " WHERE FK5_FILIAL = '" + xFilial("FK5") + "' "
		endIf

		if lDtCTB
			cSql += "   AND FK5_DATA BETWEEN '" + dtos(firstDate(dData)) + "' AND '" +  dtos(lastDate(dData)) + "' "
		else
			cSql += "   AND FK5_DTDISP BETWEEN '" + dtos(firstDate(dData)) + "' AND '" +  dtos(lastDate(dData)) + "' "
		endIf	

		cSql += "   AND FK5_LA <> 'S' " 
		cSql += "   AND FK5.D_E_L_E_T_ = ' ' "

		//resultado de titulos negociados
		cSql += " UNION ALL "

		cSql += " SELECT E1_FILIAL, E1_PREFIXO, E1_NUM, E1_PARCELA, E1_CLIENTE, E1_LOJA, E1_NATUREZ, E1_TIPO, " 
		
		cSql += "        SE1.R_E_C_N_O_ SE1Recno, "
		cSql += "        FI7.R_E_C_N_O_ FI7Recno, "
		cSql += "        FK5.R_E_C_N_O_ FK5Recno, "
				
		cSql += "        FK5_FILIAL, FK5_DATA EMISSAO, FK5_DTDISP DISPONIBILIDADE, FK5_NATURE, FK5_RECPAG, FK5_TPDOC, FK5_IDDOC, FK5_SEQ, "

		cSql += "        FK6.R_E_C_N_O_ FK6Recno,FK6_VALCAL, FK6_VALMOV, FK6_RECPAG,FK6_TPDOC, "

		cSql += "        BM1.BM1_FILIAL,BM1.BM1_CODINT,BM1.BM1_CODEMP,BM1.BM1_MATRIC,BM1.BM1_TIPREG,BM1.BM1_DIGITO,BM1.BM1_SEQ,BM1.BM1_CONEMP, "
		cSql += "        BM1.BM1_VERCON,BM1.BM1_SUBCON,BM1.BM1_VERSUB,BM1.BM1_MATUSU,BM1.BM1_MES,BM1.BM1_ANO,BM1.BM1_TIPO,BM1.BM1_VALOR, "
		cSql += "        BM1.BM1_CODTIP,BM1.BM1_CODEVE,BM1.BM1_ANOBAI,BM1.BM1_MESBAI,BM1.BM1_INTERC,BM1.BM1_TIPINT,BM1.BM1_NIVCOB, "
		cSql += "        BM1.BM1_PLNUCO,BM1.BM1_PREFIX,BM1.BM1_NUMTIT,BM1.BM1_PARCEL,BM1.BM1_TIPTIT,BM1.BM1_ORIGEM, "
		cSql += "        BM1.BM1_NUMPAR,BM1.BM1_ALIAS,BM1.BM1_ORIGEM,BM1.R_E_C_N_O_ BM1Recno  " 

		cSql += " FROM " + retSQLName("FK5") + " FK5 "

		cSql += " INNER JOIN " + retSQLName("FK7") + " FK7 " 
		cSql += "    ON FK7_FILIAL = '" + xFilial("FK7") + "' "
		cSql += "   AND FK7_ALIAS  = 'SE1' "
		cSql += "   AND FK7.D_E_L_E_T_ = ' ' "
		cSql += "   AND FK7_IDDOC  = (SELECT FK1_A.FK1_IDDOC "
		cSql += "                       FROM " + retSQLName("FK1") + " FK1_A " 
		cSql += "                      WHERE FK1_A.FK1_FILIAL = '" + xFilial("FK1") + "' "
		cSql += "                        AND FK1_A.D_E_L_E_T_ = ' ' "
		cSql += "                        AND FK1_IDFK1 = (SELECT MIN(FKA_B.FKA_IDORIG) "
		cSql += "                                           FROM " + retSQLName("FKA") + " FKA_B " 
		cSql += "                                          WHERE FKA_B.FKA_FILIAL = '" + xFilial("FKA") + "' "
		cSql += "                                            AND FKA_B.FKA_TABORI = 'FK1' "
		cSql += "                                            AND FKA_B.D_E_L_E_T_ = ' ' "
		cSql += "                                            AND FKA_B.FKA_IDPROC = (SELECT MIN(FKA_A.FKA_IDPROC) "
		cSql += "                                                                      FROM " + retSQLName("FKA") + " FKA_A "
		cSql += "                                                                     WHERE FKA_A.FKA_FILIAL = '" + xFilial("FKA") + "' "
		cSql += "                                                                       AND FKA_A.FKA_TABORI = 'FK5' "
		cSql += "                                                                       AND FKA_A.D_E_L_E_T_  = ' ' "
		cSql += "                                                                       AND FKA_A.FKA_IDORIG = FK5.FK5_IDMOV) ) ) "
		
		
		cSql += " LEFT JOIN " + retSQLName("FK6") + " FK6 "
		cSql += "   ON FK6_FILIAL = '" + xFilial("FK6") + "' "
		cSql += "  AND FK6_IDORIG = FK5_IDMOV "
		cSql += "  AND FK6_TABORI = 'FK1' "
		cSql += "  AND FK6.D_E_L_E_T_ = ' ' "

		cSql += " INNER JOIN " + retSQLName("SE1") + " SE1 "
		cSql += "    ON E1_FILIAL	= SUBSTRING(FK7_CHAVE," + cValToChar(nPFilial)  + "," + cValToChar(nTFilial) + ")" 
		cSql += "   AND E1_PREFIXO	= SUBSTRING(FK7_CHAVE," + cValToChar(nPPrefixo) + "," + cValToChar(nTPrefixo) + ") "
		cSql += "   AND E1_NUM		= SUBSTRING(FK7_CHAVE," + cValToChar(nPNumero)  + "," + cValToChar(nTNumero) + ") "
		cSql += "   AND E1_PARCELA	= SUBSTRING(FK7_CHAVE," + cValToChar(nPParcela) + "," + cValToChar(nTParcela) + ") "
		cSql += "   AND E1_TIPO		= SUBSTRING(FK7_CHAVE," + cValToChar(nPTipo)  	+ "," + cValToChar(nTTipo) + ") "
		cSql += "   AND E1_CLIENTE	= SUBSTRING(FK7_CHAVE," + cValToChar(nPCliente) + "," + cValToChar(nTCliente) + ") "
		cSql += "   AND E1_LOJA		= SUBSTRING(FK7_CHAVE," + cValToChar(nPLoja)  	+ "," + cValToChar(nTLoja) + ") "

		//AB-|FB-|FC-|FU-|IR-|IN-|IS-|PI-|CF-|CS-|FE-|IV- //IR- //IN- //NCC //NDF //RA //PA
		cSql += "   AND E1_TIPO NOT IN " + formatIn(MVABATIM+"|"+MVIRABT+"|"+MVINABT+"|"+MV_CRNEG+"|"+MV_CPNEG+"|"+MVPAGANT+"|"+MVRECANT ,"|") 
		cSql += "   AND SE1.D_E_L_E_T_ = ' ' " 

		//VERIFICA SE E UM TITULO NEGOCIADO
		cSql += "   INNER JOIN " + retSQLName("FI7") + " FI7 " 
		cSql += "      ON FI7.FI7_FILIAL = E1_FILIAL "
		cSql += "     AND FI7.FI7_PRFDES = E1_PREFIXO "
		cSql += "     AND FI7.FI7_NUMDES = E1_NUM "
		cSql += "     AND FI7.FI7_PARDES = E1_PARCELA "
		cSql += "     AND FI7.FI7_TIPDES = E1_TIPO "
		cSql += "     AND FI7.FI7_CLIDES = E1_CLIENTE "
		cSql += "     AND FI7.FI7_LOJDES = E1_LOJA "
		cSql += "     AND FI7.D_E_L_E_T_ = ' ' "
		
		//POSICIONA NO TITULO PAI QUE ESTA AMARRADO COM A BM1
		cSql += "   INNER JOIN " + retSQLName("BM1") + " BM1 " 
		cSql += "      ON BM1.BM1_FILIAL = '" + xFilial("BM1") + "' "
		cSql += "     AND BM1.BM1_PREFIX = FI7.FI7_PRFORI "
		cSql += "     AND BM1.BM1_NUMTIT = FI7.FI7_NUMORI "
		cSql += "     AND BM1.BM1_PARCEL = FI7.FI7_PARORI "
		cSql += "     AND BM1.BM1_TIPTIT = FI7.FI7_TIPORI "
		cSql += "     AND BM1.D_E_L_E_T_ = ' '  "

		if lVeriFil
			cSql += " WHERE FK5_FILORI = '" + cFilAnt + "' "
		else
			cSql += " WHERE FK5_FILIAL = '" + xFilial("FK5") + "' "
		endIf
		
		if lDtCTB
			cSql += "   AND FK5_DATA BETWEEN '" + dtos(firstDate(dData)) + "' AND '" +  dtos(lastDate(dData)) + "' "
		else
			cSql += "   AND FK5_DTDISP BETWEEN '" + dtos(firstDate(dData)) + "' AND '" +  dtos(lastDate(dData)) + "' "
		endIf	
		
		cSql += "   AND FK5_LA <> 'S' " 
		cSql += "   AND FK5.D_E_L_E_T_ = ' ' "
		
		cSql += " ORDER BY E1_FILIAL, E1_PREFIXO, E1_NUM, E1_PARCELA, E1_TIPO, E1_CLIENTE, E1_LOJA, FK5Recno, BM1Recno "
			
	endIf
	
	//ponto de entrada para alteracao de query
	if existBlock("PLSCT11PRC")
	    cSql := execBlock("PLSCT11PRC", .f. , .f. ,{cSql})
	endIf

	cSqlMThread := cSql

//retorna query para multThread
else
	cSql := cSqlMThread 
endIf

MPSysOpenQuery(changeQuery(cSql),cTab) 

aStruSQL := (cTab)->( dbStruct() )

for nX := 1 to len(aStruSQL)

	if aStruSQL[nX][2] <> "C"
		tcSetField(cTab ,aStruSQL[nX][1],aStruSQL[nX][2],aStruSQL[nX][3],aStruSQL[nX][4])
	endIf
	
next nX

(cTab)->(dbGotop())

restarea(aArea)

return(cTab)

/*/{Protheus.doc} PLPRODADTIT 
Receita - Contas a Receber SE1 - BM1
@author  PLS TEAM
@version P12
@since   21.03.17
/*/
static function PLPRODADTIT(cTabMult, lAglut, nTotReg, nTipo, cLT, cThReadID) 
local nHdlPrv 		:= 0
local nTotLanc		:= 0
local nValAux		:= 0
local nLP			:= 1
local cArquivo 		:= ""
local cChaveUSU 	:= ""
local nChaveTIT		:= 0
local cCondic		:= ""
local cAliasRec		:= ""
local lDtCTB		:= getNewPar("MV_PLDTREC", '0') == '0'
local aFlagPLS 		:= {}
local aFlagCTB		:= {}
local aRegBFQ 		:= {}
local lCabecalho	:= .f.
local lMostraLC 	:= .f.
local lRet			:= .f.
local lPlsAtiv		:= getNewPar("MV_PLATCT", .f.)
local dDtLote		:= ctod('')
local nTamDec		:= PLGetDec('E1_VALOR')

private cLote			:= cLT
private lanceiCTB 		:= .f.
private lMsErroAuto 	:= .f. 
private lMsHelpAuto		:= .t. 
private lAutoErrNofile	:= .t. 

default cThReadID 	:= allTrim(str(thReadID()))

BDC->(dbSetOrder(1))//BDC_FILIAL+BDC_CODOPE+BDC_NUMERO
BBT->(dbSetOrder(7))//BBT_FILIAL+BBT_PREFIX+BBT_NUMTIT+BBT_PARCEL+BBT_TIPTIT+BBT_RECPAG
BFQ->(dbSetOrder(1))//BFQ_FILIAL+BFQ_CODINT+BFQ_PROPRI+BFQ_CODLAN
BED->(dbSetOrder(3))//BED_FILIAL+BED_PREFIX+BED_NUMTIT+BED_PARCEL+BED_TIPTIT
BA3->(dbSetOrder(1))//BA3_FILIAL+BA3_CODINT+BA3_CODEMP+BA3_MATRIC+BA3_CONEMP+BA3_VERCON+BA3_SUBCON+BA3_VERSUB
BA1->(dbSetOrder(2))//BA1_FILIAL+BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPREG+BA1_DIGITO
BI3->(dbSetOrder(1))//BI3_FILIAL+BI3_CODINT+BI3_CODIGO+BI3_VERSAO
BT6->(dbSetOrder(1))//BT6_FILIAL+BT6_CODINT+BT6_CODIGO+BT6_NUMCON+BT6_VERCON+BT6_SUBCON+BT6_VERSUB+BT6_CODPRO+BT6_VERSAO
BQC->(dbSetOrder(1))//BQC_FILIAL+BQC_CODIGO+BQC_NUMCON+BQC_VERCON+BQC_SUBCON+BQC_VERSUB
BHT->(dbSetOrder(3))//BHT_FILIAL+BHT_CODIGO+BHT_CODOCO
BSQ->(dbSetOrder(1))//BSQ_FILIAL+BSQ_CODSEQ+BSQ_USUARI+BSQ_ANO+BSQ_MES
BSP->(dbSetOrder(1))//BSP_FILIAL+BSP_CODSER
BTO->(dbSetOrder(3))//BTO_FILIAL+BTO_CODOPE+BTO_NUMERO+BTO_OPEORI
BF4->(dbSetOrder(1))//BF4_FILIAL+BF4_CODINT+BF4_CODEMP+BF4_MATRIC+BF4_TIPREG+BF4_CODPRO
BMK->(dbSetOrder(1))//BMK_FILIAL+BMK_RELBMO+BMK_CODSEQ
SA1->(dbSetOrder(1))//A1_FILIAL+A1_COD+A1_LOJA
SED->(dbSetOrder(1))//ED_FILIAL+ED_CODIGO
SA6->(dbSetOrder(1))//A6_FILIAL+A6_COD+A6_AGENCIA+A6_NUMCON
FI7->(dbSetOrder(1))//FI7_FILIAL+FI7_PRFORI+FI7_NUMORI+FI7_PARORI+FI7_TIPORI+FI7_CLIORI+FI7_LOJORI
SE1->(dbSetOrder(1))//E1_FILIAL+E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO
BFQ->(dbSetOrder(1))//BFQ_FILIAL+BFQ_CODINT+BFQ_PROPRI+BFQ_CODLAN

//carrega lancamento de faturamento
if  lPlsAtiv

	BFQ->(dbGoTop())
	
	do while ! BFQ->(eof())
	
		aadd( aRegBFQ, { BFQ->BFQ_FILIAL, BFQ->BFQ_CODINT, BFQ->BFQ_PROPRI, BFQ->BFQ_CODLAN, BFQ->BFQ_CONTAB } )
	
	BFQ->(dbSkip())
	endDo
	
endIf

aEval( aPadrao,{ |x| x[2] := verPadrao(x[1]) } )

begin transaction	

while !(cTabMult)->(eof())
	
	SE1->( msGoTo( (cTabMult)->SE1Recno ) )
	FI7->( msGoTo( (cTabMult)->FI7Recno ) )

	cAliasRec := ''

	//provisao 9A1
	if nTipo == 1 
		
		nLP := 1
		
		if aScan(aFlagCTB,{ |x| x[4] == (cTabMult)->(SE1Recno) } ) == 0
			aAdd(aFlagCTB,{"E1_LA","S","SE1",(cTabMult)->(SE1Recno),0,0,0})
		endIf
		
	//baixa 9AX ou 9B6 cancelamento da baixa		
	elseIf nTipo == 2
		
		if !empty( (cTabMult)->FK6Recno )
			FK6->( msGoTo( (cTabMult)->FK6Recno ) )
		endIf
		
		FK5->( msGoTo( (cTabMult)->FK5Recno ) )
		
		//baixa
		nLP := 2
		
		//cancelamento da baixa
		if FK5->FK5_TPDOC == 'ES' .and. FK5->FK5_RECPAG == 'P'
			nLP := 3
		endIf
		
		//verifica se baixa ou cancelamento da baixa estao ativos
		if !aPadrao[nLP,2]
			(cTabMult)->(dbSkip())
			loop
		endIf	 

		if aScan(aFlagCTB,{ |x| x[4] == (cTabMult)->(FK5Recno) } ) == 0
			aAdd(aFlagCTB,{"FK5_LA","S","FK5",(cTabMult)->(FK5Recno),0,0,0})
		endIf
			
	endIf
	
	//limpa publicas para controle do rateio
	recGLBPub()	
		
	//quebra o movimento por titulo 
	//esta chave nao tem relacao com a chave da query principal nem com a quebra da thread
	if nTipo == 1      
    	nChaveTIT := (cTabMult)->SE1Recno
    	cCondic   := cTabMult + "->SE1Recno"
    else
    	nChaveTIT := (cTabMult)->FK5Recno
    	cCondic   := cTabMult + "->FK5Recno"
    endIf	

	incProc( aPadrao[nLP,1] + ' - ' + STR0014  + allTrim((cTabMult)->(BM1_FILIAL + BM1_PREFIX + BM1_NUMTIT + BM1_PARCEL + BM1_TIPTIT)) + STR0015 + (cTabMult)->(BM1_CODINT + BM1_CODEMP + BM1_MATRIC + BM1_TIPREG) + "]" ) //"Lote [" ## "] Familia ["

    while !(cTabMult)->(eof()) .and. &(cCondic) == nChaveTIT   
		
		BM1->( msGoTo( (cTabMult)->BM1Recno ) )
		
		if lPlsAtiv
			
			if ( aScan( aRegBFQ, { |x| x[1] + x[2] + x[3] + x[4] == xFilial("BFQ") + BM1->(BM1_CODINT + BM1_CODTIP) .and. x[5] == '1' } ) ) == 0 
				
				FWLogMsg('WARN',, 'SIGAPLS', funName(), '', '01',STR0046 + (cTabMult)->(BM1_CODINT + BM1_CODTIP) , 0, 0, {})//'BFQ Desativado - '
				
				(cTabMult)->(dbSkip())
				loop
			endIf
					
    	endIf
    	
		//posiciona no cabacalho da guia
		if cChaveUSU <> BM1->(BM1_CODINT+BM1_CODEMP+BM1_MATRIC+BM1_TIPREG+BM1_CODTIP)
	    	
	        cChaveUSU := BM1->(BM1_CODINT+BM1_CODEMP+BM1_MATRIC+BM1_TIPREG+BM1_CODTIP)
	
			//Posiciona tabelas auxiliares  
			fPosTabCab( nTipo, cAliasRec )
			
	    endIf
  
  	    //para garantir que a area aberta sera o BM1 
	    if nTipo == 1
			if alias() <> 'BM1'
				dbSelectArea('BM1')
			endIf
		else
			if alias() <> 'FK5'
				dbSelectArea('FK5')
			endIf
		endIf	
						
		if !lCabecalho
        	PLSCTBCABEC(@nHdlPrv, @cArquivo, .f., @lCabecalho, CTBPLSROT)
        endIf	

		//data do lote
		if nTipo == 2 .and. !lDtCTB
			dDtLote  := stod((cTabMult)->(DISPONIBILIDADE))
		else
			dDtLote  := stod((cTabMult)->(EMISSAO))
		endIf
		
		nValAux  := detProva( nHdlPrv, aPadrao[nLP,1], CTBPLSROT, cLote,,,,,,,,, PLSRACTL(aPadrao[nLP,1]) )
		nTotLanc += nValAux

		if round(nValAux, nTamDec) > 0 .and. nLP == 1
		    PLSMONFLAG( @aFlagPLS, 2, aPadrao[nLP,1], (nValAux > 0) )
		endIf
		
		if empty(cArquivo)
			cArquivo := getHFile()
		endIf

    	if round(nTotLanc, nTamDec) > 0
    		lRet := .t.
    	endIf
    		
    (cTabMult)->(dbSkip())
    endDo
	
	//mudou a chave finaliza os lancamentos
	if lCabecalho .and. round(nTotLanc, nTamDec) > 0 
	
		lanceiCTB := ( len(aFlagCTB) > 0 )
    
    	PLSCA100(@cArquivo, @nHdlPrv, cLote, @nTotLanc, @lCabecalho, @aFlagPLS, dDtLote, lMostraLC, lAglut, aPadrao[nLP,1], 2, cThReadID, CTBPLSROT, @aFlagCTB)
    
	endIf	
		
endDo

end transaction

return(lRet)

/*/{Protheus.doc} JOBRPCTB11 
JOB
@author  PLS TEAM
@version P12
@since   15.11.05
/*/
function JOBRPCTB11(cEmp, cFil, cVarStatus, cChave, nCount, cReg, cSqlMThread, lAglut, cRotina, cLp, nTipo, cSemaforo, cLT)
local nPos		:= 0
local nPosUnion	:= 0
local cOrderBy	:= ""
local cTabMult	:= ""
local cCompWhere:= ""
local lRet		:= .t.  
local nTotReg	:= 0
local nH		:= 0
local bErro 	:= errorBlock( { |e| ctbErro( cChave, cVarStatus, e, cRotina, cLp ) } )
local cThReadID := allTrim(str(thReadID()))

begin sequence

	// STATUS 1 - Iniciando execucao do Job
	putGlbValue(cVarStatus, "1" )
	glbUnLock()

	rpcSetType(3)
	rpcSetEnv(cEmp, cFil,,,'PLS')
	
    nH := plsAbreSem(cSemaforo)

	FWLogMsg('WARN',, 'SIGAPLS', funName(), '', '01',STR0044 + 'thID [' + cThReadID + '] - ' + dtos(date()) + ' - ' + time() + STR0033 + cLP + ' - [ ' + strZero(nCount,10) + ' ] - ' + cReg + allTrim(cChave) , 0, 0, {})//"starting: "## ' Registro: '

	//monta a query quebrando por peg
	nPosUnion 	:= at('union all', lower(cSqlMThread))
	nPos 	 	:= at('order by', lower(cSqlMThread))
	cOrderBy 	:= right(cSqlMThread, len(cSqlMThread) - (nPos-1))
	
	//quebra por titulo - chave vem da funcao PROMThread
	if nTipo == 1
	
		cCompWhere  := " AND SE1.R_E_C_N_O_ = '" + cChave + "' " 
		cSqlMThread	:= left(cSqlMThread, nPos - 1) + cCompWhere + cOrderBy
		
		if nPosUnion > 0
			cBeForUnion := left(cSqlMThread, nPosUnion - 1) + cCompWhere
			cSqlMThread	:= cBeForUnion + right(cSqlMThread, len(cSqlMThread) - (nPosUnion-1))
		endIf

	//quebra por titulo e sequencia - chave vem da funcao PROMThread
	else
		
		cCompWhere  := " AND FK5.R_E_C_N_O_ = '" + cChave + "' "
		cSqlMThread	:= left(cSqlMThread, nPos - 1) + cCompWhere + cOrderBy
				
		if nPosUnion > 0
			cBeForUnion := left(cSqlMThread, nPosUnion - 1) + cCompWhere
			cSqlMThread	:= cBeForUnion + right(cSqlMThread, len(cSqlMThread) - (nPosUnion-1))
		endIf
		
	endIf
	
	// STATUS 2 - iniciando o processamento
	putGlbValue(cVarStatus, "2" )
	glbUnLock()
	
	cTabMult := PLRETDAD(cSqlMThread)

	//Realiza o processamento
	lRet := PLPRODADTIT(cTabMult, lAglut, nTotReg, nTipo, cLT, cThReadID)

	if select(cTabMult) > 0
		(cTabMult)->(dbCloseArea())
	endIf
	
	//conclui a thread
	jobTHREnd(cVarStatus,lRet)
	
	//elimina semaforo criado
	PLSFechaSem(nH,cSemaforo)

	FWLogMsg('WARN',, 'SIGAPLS', funName(), '', '01',STR0045 + 'thID [' + cThReadID + '] - ' + dtos(date()) + ' - ' + time() + STR0033 + cLP + ' - [ ' + strZero(nCount,10) + ' ] - ' + cReg + allTrim(cChave) , 0, 0, {})//"starting: "## ' Registro: '

	rpcClearEnv()

end sequence

errorblock(bErro)

return(lRet)

/*/{Protheus.doc} fPosTabCab 

@author  PLS TEAM
@version P12
@since   21.03.17
/*/
static function fPosTabCab(nTipo, cAliasRec)
local aArea 		:= getArea()
local cCodPro		:= ''
local cVerPro		:= ''
local nTam1			:= tamSX3("BSQ_CODSEQ")[1]
default nTipo	  	:= 0
default cAliasRec 	:= ''

if xFilial("SA1") + SE1->( E1_CLIENTE + E1_LOJA ) <> SA1->( A1_FILIAL + A1_COD + A1_LOJA )
	SA1->( msSeek( xFilial("SA1") + SE1->( E1_CLIENTE + E1_LOJA ) ) )
endIf

if xFilial("SED") + SE1->( E1_NATUREZ ) <> SED->( ED_FILIAL + ED_CODIGO )	
	SED->( msSeek( xFilial("SED") + SE1->( E1_NATUREZ ) ) )
endIf	

//baixa e cancelamento da baixa	
if nTipo == 2

	if xFilial("SED") + FK5->FK5_NATURE <> SED->( ED_FILIAL + ED_CODIGO )
		SED->( msSeek( xFilial("SED") + FK5->FK5_NATURE) )
	endIf
	
	if xFilial("SA6") + FK5->( FK5_BANCO + FK5_AGENCI + FK5_CONTA ) <> SA6->( A6_FILIAL + A6_COD + A6_AGENCIA + A6_NUMCON )
		SA6->( msSeek( xFilial("SA6") + FK5->( FK5_BANCO + FK5_AGENCI + FK5_CONTA ) ) )
	endIf
	
endIf

//Posiciona no cabecalho do lote
if xFilial("BDC") + BM1->(BM1_PLNUCO) <> BDC->(BDC_FILIAL+BDC_CODOPE+BDC_NUMERO)
	BDC->( msSeek( xFilial("BDC") + BM1->(BM1_PLNUCO) ) )
endIf	

if xFilial("BBT") + BM1->(BM1_PREFIX + BM1_NUMTIT + BM1_PARCEL + BM1_TIPTIT) <> BBT->(BBT_FILIAL + BBT_PREFIX + BBT_NUMTIT + BBT_PARCEL + BBT_TIPTIT) 
	
	if BBT->( msSeek( xFilial("BBT") + BM1->(BM1_PREFIX + BM1_NUMTIT + BM1_PARCEL + BM1_TIPTIT) ) ) .and. !empty(BBT->BBT_CODTIP)

		// Posiciona BFQ - Lancamentos do Faturamento                          
		if BFQ->( msSeek( xFilial("BFQ") + BBT->(BBT_CODOPE + BBT_CODTIP) ) )
		
			// Cobranca de carteirinha
			if  BBT->BBT_CODTIP == "107" 
		
				// localiza a cobranca de identificacao que originou o titulo
				BED->( msSeek( xFilial("BED") + BM1->(BM1_PREFIX + BM1_NUMTIT + BM1_PARCEL + BM1_TIPTIT) ) )
				
			endIf
			
		endIf
		
	endIf
			
endIf

//posiciona no lancamento de faturamento
if  xFilial("BFQ") + BM1->(BM1_CODINT + BM1_CODTIP) <> BFQ->(BFQ_FILIAL + BFQ_CODINT + (BFQ_PROPRI + BFQ_CODLAN) )
	BFQ->( msSeek( xFilial("BFQ") + BM1->(BM1_CODINT + BM1_CODTIP) ) )
endIf	

// Posiciona BA3-Familia                                           
if   xFilial("BA3") + BM1->(BM1_CODINT + BM1_CODEMP + BM1_MATRIC) <> BA3->(BA3_FILIAL + BA3_CODINT + BA3_CODEMP + BA3_MATRIC)
	BA3->( msSeek( xFilial("BA3") + BM1->(BM1_CODINT + BM1_CODEMP + BM1_MATRIC) ) )
endIf

// Posiciona BA1-Usuario                                               
if  xFilial("BA1") + BM1->(BM1_CODINT+BM1_CODEMP+BM1_MATRIC+BM1_TIPREG) <> BA1->(BA1_FILIAL+BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPREG)
	BA1->( msSeek( xFilial("BA1") + BM1->(BM1_CODINT+BM1_CODEMP+BM1_MATRIC+BM1_TIPREG) ) )
endIf

// Identifica codigo do produto a ser posicionado                      
if  ! empty(BA1->BA1_CODPLA)
	cCodPro := BA1->BA1_CODPLA
	cVerPro := BA1->BA1_VERSAO
else
	cCodPro := BA3->BA3_CODPLA
	cVerPro := BA3->BA3_VERSAO
endIf

// Posiciona BI3-Produto Saude                                     
if  xFilial("BI3") + BA3->(BA3_CODINT+BA3_CODPLA+BA3_VERSAO) <> BI3->(BI3_FILIAL+BI3_CODINT+BI3_CODIGO+BI3_VERSAO)
	BI3->( msSeek( xFilial("BI3") + BA3->BA3_CODINT + cCodPro + cVerPro ) )
endIf

// Posiciona BT6-Subcontrato - Contrato Pessoa Juridica                                       
if  BA3->BA3_TIPOUS == "2" 
	BT6->( msSeek( xFilial("BT6") + BA3->(BA3_CODINT+BA3_CODEMP+BA3_CONEMP+BA3_VERCON+BA3_SUBCON+BA3_VERSUB+BA3_CODPLA+BA3_VERSAO) ) )
endIf

// Verifica se tem o subcontrato informado no SE1                      
if  !empty( BM1->(BM1_CODINT+BM1_CODEMP+BM1_CONEMP+BM1_VERCON+BM1_SUBCON+BM1_VERSUB) )
	
	// Posiciona BQC-Subcontrato                                       
	if  xFilial("BQC") + BM1->(BM1_CODINT+BM1_CODEMP+BM1_CONEMP+BM1_VERCON+BM1_SUBCON+BM1_VERSUB) <> BQC->(BQC_FILIAL+BQC_CODIGO+BQC_NUMCON+BQC_VERCON+BQC_SUBCON+BQC_VERSUB)
		
		BQC->( msSeek( xFilial("BQC") + BM1->(BM1_CODINT+BM1_CODEMP+BM1_CONEMP+BM1_VERCON+BM1_SUBCON+BM1_VERSUB) ) )
	
	endIf
	
endIf

// Posiciona BHT-Cadastro Parametros Produto x Contabilidade (Produto Saude / Alterar / Parametros Contabilizacao)     
//   Obs: o campo CODIGO na chave do BHT = Operadora+Produto           
if   xFilial("BHT") + BM1->(BM1_CODINT) + cCodPro + BM1->(BM1_CODTIP) <> BHT->(BHT_FILIAL+BHT_CODIGO+BHT_CODOCO)
	
	BHT->( msSeek( xFilial("BHT") + BM1->(BM1_CODINT) + cCodPro + BM1->(BM1_CODTIP) ) )
	
endIf

// Posiciona BSQ-Debito/Credito Cobranca  (Faturamento / Debitos/Creditos)                          
// Posiciona BSP-Cadastro Debitos/Creditos Cobranca (Faturamento / Tp Lanc Deb/Cred)                          
if  BM1->(BM1_ALIAS) == "BSQ"

	if  xFilial("BSQ") + substr( BM1->(BM1_ORIGEM), 1, nTam1) <> BSQ->(BSQ_FILIAL+BSQ_CODSEQ)
		
		BSQ->( msSeek( xFilial("BSQ") + substr( BM1->(BM1_ORIGEM), 1, nTam1) ) )
		
	endIf
	
	if  xFilial("BSP") + BSQ->BSQ_CODLAN <> BSP->(BSP_FILIAL+BSP_CODSER)
		BSP->( msSeek( xFilial("BSP") + BSQ->BSQ_CODLAN ) )
	endIf
	
else

	BSQ->(dbGoBottom())
	BSQ->(dbSkip())
	BSP->(dbGoBottom())
	BSP->(dbSkip())
	
endIf

// Verifica se eh opcional Opcionais/Termos Aditivos                           
if BM1->(BM1_CODTIP) == "102" 
	
	if  xFilial("BF4") + BM1->(BM1_CODINT+BM1_CODEMP+BM1_MATRIC+BM1_TIPREG) + alltrim( BM1->(BM1_CODEVE) ) <> BF4->(BF4_FILIAL+BF4_CODINT+BF4_CODEMP+BF4_MATRIC+BF4_TIPREG+BF4_CODPRO)

		BF4->( msSeek( xFilial("BF4") + BM1->(BM1_CODINT+BM1_CODEMP+BM1_MATRIC+BM1_TIPREG) + alltrim( BM1->(BM1_CODEVE) ) ) )

	endIf
	
else
	
	BF4->(dbGoBottom())
	BF4->(dbSkip())
	
endIf

//Posiciona na BTO
if xFilial('BTO') + BM1->(BM1_PREFIX + BM1_NUMTIT + BM1_PARCEL + BM1_TIPTIT) <> BTO->(BTO_FILIAL + BTO_PREFIX + BTO_NUMTIT + BTO_PARCEL + BTO_TIPTIT)
	
	BTO->( msSeek( xFilial('BTO') + BM1->(BM1_PREFIX + BM1_NUMTIT + BM1_PARCEL + BM1_TIPTIT) ) )
	
endIf

if existBlock("PLSCTBP1")
	execBlock("PLSCTBP1",.F.,.F.)
endIf

restarea(aArea)

return 