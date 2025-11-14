#INCLUDE "PROTHEUS.CH"
#INCLUDE "PLSCTB06.CH" 

#DEFINE VAR_CHAVE	 	 1
#DEFINE VAR_STATUS		 2     
#DEFINE VAR_COUNT		 3
#DEFINE VAR_REG			 4

#DEFINE LP_PROVISAO		 "9CN" 
#DEFINE LP_CUSTO		 "9CT"

#DEFINE LP_INCLUSAO		 "9AG"
#DEFINE LP_BAIXA		 "9BD"
#DEFINE LP_CANCELA_BAIXA "9BL"  

#DEFINE CTBPLSROT		 "PLSCTB06"

#DEFINE PRONTA 		"3"
#DEFINE FATURADA 	"4"
#DEFINE REEMBOLSO   "04"
                                                                                                  
static lFwCodFil := findFunction("FWCodFil")
static aPadrao 	 := { { LP_PROVISAO, .f. }, { LP_CUSTO, .f. }, { LP_INCLUSAO, .f. }, { LP_BAIXA, .f. }, { LP_CANCELA_BAIXA, .f. } }

/*/{Protheus.doc} PLSCTB06 
Contabilizacao de Despesas - Provisão , Inclusao, Baixa e Cancelamento de Baixa

@author  PLS TEAM
@version P12
@since   21.03.27
/*/
function PLSCTB06()
local nOpca 		:= 0
local nI			:= 0
local cPerg 		:= "PLSCTB06  "
local aSays 		:= {}
local aButtons 		:= {}
local aRecnoSM0 	:= {}
local lOpen 		:= .f. 
local lVeriFil  	:= .f. 
local lRet			:= .f.
local lRetAux		:= .f.
local cLT 			:= loteCont("PLSDES")
local lBD7_PROTOC 	:= BD7->(fieldPos("BD7_PROTOC")) > 0
local lBD7_DTCTBF 	:= BD7->(fieldPos("BD7_DTCTBF")) > 0
local lBD7_DTDIGI 	:= BD7->(fieldPos("BD7_DTDIGI")) > 0
local lBD7_CHKSE2	:= BD7->(fieldPos("BD7_CHKSE2")) > 0

private cCadastro   := STR0001 //"Contabilização Off-line de Despesa"

if !lBD7_PROTOC .or. !lBD7_DTCTBF .or. !lBD7_DTDIGI .or. !lBD7_CHKSE2
	aviso(STR0008,'Necessário criar campo(s) BD7_PROTOC, BD7_DTCTBF, BD7_CHKSE2 ou BD7_DTDIGI',{"Ok"}) //"Atenção" ## 'Necessário criar campo(s) BD7_PROTOC, BD7_DTCTBF ou BD7_DTDIGI'
	return
endIf

if empty(cLT)
	aviso(STR0008,'Lote não encontrado - chave [PLSDES]',{"Ok"}) //"Atenção" 
	return
endIf

if !pergunte(cPerg, .t. )
	return
endIf

lVeriFil := (MV_PAR06 == 1)

//verifica se foi informado mes e ano
if empty(MV_PAR03) .or. empty(MV_PAR04)
	aviso(STR0008,STR0049,{"Ok"}) //"Atenção" ## 'Necessário informar o mês e ano!'
	return
endIf

aadd(aSays,STR0002) //"Este programa tem como objectivo criar movimento contábil de Despesa."                                                                                                                                                                                                                                                                                                                                                                                                                                             
aadd(aSays,STR0003)//"Provisão/Custo, Inclusão, Baixa e Cancelamento de Baixa"                                                                                                                                                                                                                                                                                                                                                                                                                                                           

aadd(aButtons,{5, .t. ,{|| pergunte(cPerg, .t.  ) }})
aadd(aButtons,{1, .t. ,{|| nOpca:= 1, if( conaOk(), fechaBatch(), nOpca := 0 ) }})
aadd(aButtons,{2, .t. ,{|| fechaBatch() }})

formBatch(cCadastro,aSays,aButtons)

if nOpca == 1

    if lVeriFil
    
        processa( {|| updEmp(aRecnoSM0,lOpen)  }, STR0006 ,STR0005, .f.) // "Aguarde"## "Processando..."
        
        if !(empty(aRecnoSM0))
        
            cFilBkp := cFilAnt
            
            for nI := 1 to  len(aRecnoSM0) step 1
            
                if aRecnoSM0[nI,1]

                    dbSelectArea("SM0")
                    dbGotop()
                    msGoTo(aRecnoSM0[nI,9])

                    cFilAnt := iIf(lFwCodFil,iIf(findFunction("FWCODFIL"),fwCodFil(),SM0->M0_CODFIL),SM0->M0_CODFIL)

                    processa( {|lEnd| lRetAux := PLINFDAD(cLT) }, STR0006, STR0007 + SM0->M0_CODFIL + "/" + SM0->M0_FILIAL, .f.) //"Aguarde" ##"Gerando Contabilização de Despesas"
                    
                endIf
                
                if lRetAux
                	lRet := lRetAux
                endIf
            next

            cFilAnt := cFilBkp
        else 
            aviso(STR0008,STR0009,{"OK"}) //"Atenção" ##"Não foram selecionadas as filiais a serem processadas"
            return 
        endIf
        
    else
        
        processa( {|lEnd| lRet := PLINFDAD(cLT) }, STR0006, STR0007) //"Aguarde" ##"Gerando Contabilizacao Guias"
			
    endIf
    
    if (lRet)
		aviso(STR0008,STR0011 + chr(13) + STR0012,{"Ok"})//"Atenção" ##"Movimento gerado!" ## "Para conferir, acesse o modulo contábil."
	else
		aviso(STR0008,STR0013,{"Ok"}) //"Atenção" ## "Nenhum registro encontrado para os parâmetros informados!"
	endIf
    
endIf

return 

/*/{Protheus.doc} PLINFDAD 
Contabilizacao de Guias

@author  PLS TEAM
@version P12
@since   21.03.17
/*/
static function PLINFDAD(cLT)
local aArea 		:= getArea()
local nProc			:= 0
local nX			:= 0
local nTotReg		:= 0
local nH			:= 0
local nNumProc 		:= iIf(MV_PAR07 == 1, getNewPar("MV_CBD7THR", 0 ), 0 )      
local nTipo			:= MV_PAR05                        
local cMsg 			:= ""
local cTabMult		:= ""
local cSqlMThread	:= ""
local cInicio		:= ""
local cFim			:= ""
local cSemaforo		:= ""
local cDesLP		:= iIf(nTipo == 1, LP_PROVISAO, iIf(nTipo == 2, LP_CUSTO, iIf(nTipo == 3, LP_INCLUSAO, LP_BAIXA+LP_CANCELA_BAIXA) ) )
local cPath	 		:= getPathSemaforo()
local cRaizNome		:= "CTBPLSDES"
local cSemaApp		:= CTBPLSROT + '_' + cRaizNome + '_' + cDesLP + ".smf"
local lAglut 		:= (MV_PAR01 == 1) 
local lRet			:= .f.
local aProcs 		:= {}

aEval(aPadrao,{|x| x[2] := verPadrao(x[1])})

if ( nTipo == 1 .and. !aPadrao[1,2] ) .or. ( nTipo == 2 .and. !aPadrao[2,2] ) .or. ( nTipo == 3 .and. !aPadrao[3,2] ) .or. ( nTipo == 4 .and. ( !aPadrao[4,2] .and. !aPadrao[5,2] ) )
  
    if nTipo == 1

    	cMsg := aPadrao[1,1]
    	
  	elseIf nTipo == 2

    	cMsg := aPadrao[2,1]

    elseIf nTipo == 3

    	cMsg := aPadrao[3,1] 

    else

    	cMsg := aPadrao[4,1] + ', ' + aPadrao[5,1]

    endIf	
    
endIf

if !empty(cMsg)
    aviso(STR0008,STR0014 + cMsg,{"OK"}) //"Atenção" ##"Para contabilizar as guias é necessário criar seguintes Lançamentos Padronizados: "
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
	 	
		aProcs := PROMThread(cTabMult, cRaizNome, 'DES', nTipo, cDesLP)

	 	if select(cTabMult) > 0
			(cTabMult)->(dbCloseArea())
		endIf
		
		procRegua(len(aProcs))

		cInicio := strZero(1,10)
		cFim	:= strZero(len(aProcs),10)
		
		//Inicializa as Threads Transação controlada
		for nX := 1 to len(aProcs)
			
			if proLimTh(CTBPLSROT, cDesLP, nNumProc, cPath, @cSemaforo, @nProc)
				
				incProc('Proc. Movimento de [' + cInicio + '] até [' + cFim + '] - ' + strZero(aProcs[nX,VAR_COUNT],10))						
				
				startJob("JOBRPCTB06", getEnvServer(), .f., cEmpAnt, cFilAnt, aProcs[nX,VAR_STATUS], aProcs[nX,VAR_CHAVE], aProcs[nX,VAR_COUNT], aProcs[nX,VAR_REG], cSqlMThread, lAglut, CTBPLSROT, cDesLP, nTipo, cSemaforo, cLT)
				
				sleep(2000)
				
			endIf
								
		next
		
		incProc( 'Finalizando Movimentação - [' + cDesLP + ']' )
		processMessage()
				
		lRet 	:= jobTHRMoni(aProcs, VAR_STATUS, VAR_CHAVE, VAR_COUNT, VAR_REG, cPath, CTBPLSROT, nNumProc, cDesLP)
		
		aProcs 	:= aSize(aProcs,0)
		aProcs 	:= {}

	else
		
		nTotReg := (cTabMult)->(LASTREC())
		
		procRegua(nTotReg)
	
		if nTipo == 1 .or. nTipo == 2
			lRet := PLPRODADGUI(cTabMult, lAglut, nTotReg, nTipo, cLT)
		else
			lRet := PLPRODADTIT(cTabMult, lAglut, nTotReg, nTipo, cLT)
		endIf	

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
local cTab			:= PLSNAlias()
local cClaRda 		:= ""
local cVarRda		:= ""
local cCodOpe		:= ""
local cSql			:= ""
local cMes			:= ""
local cAno			:= ""
local cRdaInI		:= ""
local cRdaFim		:= ""
local cMovBAN		:= ""
local nTipo			:= 1

local nTFilial		:= tamSX3("E2_FILIAL")[1]
local nPFilial		:= 1

local nTPrefixo		:= tamSX3("E2_PREFIXO")[1]
local nPPrefixo		:= nPFilial + nTFilial + 1

local nTNumero		:= tamSX3("E2_NUM")[1]
local nPNumero		:= nPPrefixo + nTPrefixo + 1

local nTParcela		:= tamSX3("E2_PARCELA")[1]
local nPParcela		:= nPNumero + nTNumero +  1

local nTTipo		:= tamSX3("E2_TIPO")[1]
local nPTipo		:= nPParcela + nTParcela + 1

local nTFornecedor	:= tamSX3("E2_FORNECE")[1]
local nPFornecedor	:= nPTipo + nTTipo + 1

local nTLoja		:= tamSX3("E2_LOJA")[1]
local nPLoja		:= nPFornecedor + nTFornecedor + 1

local dData			:= stod("")
local lVeriFil		:= .f.
local aStruSQL		:= {}
local aMotBx 		:= {}
default cSqlMThread	:= ''

incProc(STR0015) //"Aguarde, preparando dados..."

if empty(cSqlMThread)

	cCodOpe := MV_PAR02
	cMes 	:= MV_PAR03
	cAno 	:= MV_PAR04
	nTipo	:= MV_PAR05
	
	dData 	:= stod( cAno + cMes + '01' )
	
	lVeriFil:= iIf( ( BD7->(fieldPos("BD7_MSFIL")) > 0) .and. (BD7->(fieldPos("BD7_MSEMP")) > 0),(MV_PAR06 == 1),.f.)
	cRdaInI := MV_PAR08
	cRdaFim := MV_PAR09  
	cClaRda := MV_PAR10

	//provisao e custo
	if nTipo = 1 .or. nTipo = 2

		cSql 	:= " SELECT BD7_FILIAL, BD7_DTDIGI, BD7_DTCTBF, BD7_DTPRO, BD7_CODOPE, BD7_CODLDP, BD7_CODPEG, BD7_NUMERO, BD7_OPELOT, BD7_NUMLOT, BD7_CODRDA, BD7_PROTOC, "
		cSql 	+= "        BD7_ORIMOV, BD7_TIPGUI, BD7_SEQUEN, BD7_CODRDA, BD7_CODUNM, BD7_NLANC, BD7_CODLOC, BD7_LAPRO, BD7_LA, BD7_FASE, "
		cSql 	+= "        BD7.R_E_C_N_O_ BD7Recno "
		     
		if lVeriFil 
		    cSql += " ,BD7_MSEMP,  BD7_MSFIL "
		endIf
		
		cSql += " FROM " + retSQLName("BD7") + " BD7 "
		
		if !empty(cClaRda)
		    cSql += ", " + retSQLName("BAU") + " BAU "
		endIf
		
		cSql += " WHERE BD7_FILIAL = '" + xFilial("BD7") + "' "
		cSql += "   AND BD7_CODOPE = '" + cCodOpe + "' "
		cSql += "   AND BD7_DTDIGI BETWEEN '" + dtos(firstDate(dData)) + "' AND '" +  dtos(lastDate(dData)) + "' "
		cSql += "   AND BD7_SITUAC <> '2' " // 1 - Ativo / 2 - Cancelado / 3 - Bloqueado
		cSql += "   AND BD7_CODLDP NOT IN( '" + PLSRETLDP(9) + "', '" + PLSRETLDP(4) + "') "
		cSql += "   AND BD7.D_E_L_E_T_ = ' ' "
		
		if nTipo == 1 
			
			cSql += " AND BD7_LAPRO = '" + space( tamSX3("BD7_LAPRO")[1] )+ "' "
			
		elseIf nTipo == 2
			
			cSql += " AND BD7_FASE IN ('3','4') AND BD7_LA = '" + space( tamSX3("BD7_LA")[1] ) + "' "
			
		endIf
		
		if lVeriFil
		    cSql += " AND BD7.BD7_MSEMP = '" + cEmpAnt + "' "
		    cSql += " AND BD7.BD7_MSFIL = '" + cFilAnt + "' "
		endIf     
		
		if !empty(cRdaIni)
			cSql += " AND BD7_CODRDA >= '" + cRdaInI + "' "
		endIf
		
		if !empty(cRdaFim)
			cSql += " AND BD7_CODRDA <= '" + cRdaFim + "' "
		endIf

		if !empty(cClaRda)
		
			cVarRda := strTran(allTrim(cClaRda),",","','") 
			
			cSql += " AND BAU_FILIAL = '" + xFilial('BAU') + "' " 
			cSql += " AND BAU_CODIGO = BD7_CODRDA "
			cSql += " AND BAU_TIPPRE IN ('" + allTrim(cVarRda) + "') "
			cSql += " AND BAU.D_E_L_E_T_ = ' ' "
			
		endIf
		
		cSql += " ORDER BY  BD7_FILIAL, BD7_CODOPE, BD7_CODLDP, BD7_CODPEG, BD7_NUMERO, BD7_ORIMOV, BD7_SEQUEN, BD7_PROTOC, BD7_DTDIGI "
	
	//inclusao
	elseIf nTipo == 3
	
		cSql := " SELECT E2_EMIS1 EMISSAO, E2_FILIAL, E2_PREFIXO, E2_NUM, E2_PARCELA, E2_FORNECE, E2_LOJA, E2_NATUREZ, E2_TIPO, " 
	
		cSql += "        SE2.R_E_C_N_O_ SE2Recno, "
		cSql += "        0 FI8Recno, "
		cSql += "        0 FK2Recno, "

		cSql += " BD7_FILIAL, BD7_DTDIGI, BD7_DTCTBF, BD7_DTPRO, BD7_CODOPE, BD7_CODLDP, BD7_CODPEG, BD7_NUMERO, BD7_OPELOT, BD7_NUMLOT, BD7_CODRDA, "
		cSql += " BD7_ORIMOV, BD7_TIPGUI, BD7_SEQUEN, BD7_CODRDA, BD7_CODUNM, BD7_NLANC, BD7_CODLOC, BD7_LAPRO, BD7_LA, BD7_FASE, "
		cSql += " BD7.R_E_C_N_O_ BD7Recno "
		     
		if lVeriFil 
		    cSql += " ,BD7_MSEMP,  BD7_MSFIL "
		endIf
	
		cSql += " FROM " + retSQLName("SE2") + " SE2 " 
		
		cSql += " INNER JOIN " + retSQLName("BD7") + " BD7 "
		cSql += "    ON BD7_FILIAL = '" + xFilial("BD7") + "' "
		cSql += "   AND BD7_CHKSE2 = E2_FILIAL || '|' || E2_PREFIXO || '|' || E2_NUM || '|' || E2_PARCELA || '|' || E2_TIPO || '|' || E2_FORNECE || '|' || E2_LOJA "
		cSql += "   AND BD7_SITUAC <> '2' " // 1 - Ativo / 2 - Cancelado / 3 - Bloqueado
		cSql += "   AND BD7_CODLDP NOT IN( '" + PLSRETLDP(9) + "', '" + PLSRETLDP(4) + "') "
		cSql += "   AND BD7.D_E_L_E_T_ = ' ' "

		if lVeriFil
		    cSql += " AND BD7_MSEMP = '" + cEmpAnt + "' "
		    cSql += " AND BD7_MSFIL = '" + cFilAnt + "' "
		endIf     

		if !empty(cRdaIni)
			cSql += " AND BD7_CODRDA >= '" + cRdaInI + "' "
		endIf
		
		if !empty(cRdaFim)
			cSql += " AND BD7_CODRDA <= '" + cRdaFim + "' "
		endIf

		if !empty(cClaRda)
		
			cVarRda := strTran(allTrim(cClaRda),",","','") 
			
			cSql += " AND BAU_FILIAL = '" + xFilial('BAU') + "' " 
			cSql += " AND BAU_CODIGO = BD7_CODRDA "
			cSql += " AND BAU_TIPPRE IN ('" + allTrim(cVarRda) + "') "
			cSql += " AND BAU.D_E_L_E_T_ = ' ' "
			
		endIf

		cSql += " WHERE E2_FILIAL  = '" + xFilial("SE2") + "' "	
		cSql += "   AND E2_EMIS1 BETWEEN '" + dtos(firstDate(dData)) + "' AND '" +  dtos(lastDate(dData)) + "' "
		cSql += "   AND E2_LA = '" + space( tamSX3("E2_LA")[1] ) + "' "
		cSql += "   AND E2_TIPO NOT IN " + formatIn(MVABATIM+"|"+MVIRABT+"|"+MVINABT,"|") //AB-|FB-|FC-|FU-|IR-|IN-|IS-|PI-|CF-|CS-|FE-|IV-//IR-//IN- 
		cSql += "   AND SE2.D_E_L_E_T_ = ' ' "
		cSql += " ORDER BY E2_FILIAL, E2_PREFIXO, E2_NUM, E2_PARCELA, E2_TIPO, E2_FORNECE, E2_LOJA, BD7.R_E_C_N_O_ "
		
	//baixa cancelamento da baixa
	else
	
		//motivos de baixa que faz movimentacao bancaria
	    aMotBx := readMotBx() 
        
        for nX = 1 to len(aMotBx)
        
            if subStr(aMotBx[nX],19,1) == 'S'
            
                if nX > 1
                    cMovBAN += "|"
                endIf
                
                cMovBAN += subStr(aMotBx[nX],01,03)
                
            endIf
            
        next
	
		cSql := " SELECT E2_FILIAL, E2_PREFIXO, E2_NUM, E2_PARCELA, E2_FORNECE, E2_LOJA, E2_NATUREZ, E2_TIPO, " 

		cSql += "        SE2.R_E_C_N_O_ SE2Recno, "
		cSql += "        0 FI8Recno, "
		cSql += "        FK2.R_E_C_N_O_ FK2Recno, "
		
		cSql += "        FK6.R_E_C_N_O_ FK6Recno,FK6_VALCAL, FK6_VALMOV, FK6_RECPAG,FK6_TPDOC, "
		
		cSql += "        FK2_FILIAL, FK2_DATA EMISSAO, FK2_NATURE, FK2_MOTBX, FK2_RECPAG, FK2_TPDOC, FK2_IDDOC, FK2_SEQ, "
		   
		cSql += "        ( SELECT MAX(FK5_R.R_E_C_N_O_) "
		
		cSql += "            FROM " + retSQLName("FKA") + " FKA_R, " + retSQLName("FK5") + " FK5_R " 
		
		cSql += "           WHERE FKA_R.FKA_FILIAL = '" + xFilial("FKA") + "' "
		cSql += "             AND FKA_R.FKA_IDPROC = FKA.FKA_IDPROC "
		cSql += "             AND FKA_R.FKA_TABORI = 'FK5' "
		cSql += "             AND FKA_R.D_E_L_E_T_ = ' ' "
		
		cSql += "             AND FK5_R.FK5_FILIAL = '" + xFilial("FK5") + "' "
		cSql += "             AND FK5_R.FK5_IDMOV = FKA_R.FKA_IDORIG "
		cSql += "             AND FK5_R.D_E_L_E_T_ = ' ' ) FK5Recno, " 
   
   		cSql += "        ( SELECT MAX(SEF_R.R_E_C_N_O_) "
		
		cSql += "            FROM " + retSQLName("FKA") + " FKA_R, " + retSQLName("SEF") + " SEF_R " 
		
		cSql += "           WHERE FKA_R.FKA_FILIAL = '" + xFilial("FKA") + "' "
		cSql += "             AND FKA_R.FKA_IDPROC = FKA.FKA_IDPROC "
		cSql += "             AND FKA_R.FKA_TABORI = 'SEF' "
		cSql += "             AND FKA_R.D_E_L_E_T_ = ' ' "
		
		cSql += "             AND SEF_R.EF_FILIAL = '" + xFilial("SEF") + "' "
		cSql += "             AND SEF_R.EF_IDSEF = FKA_R.FKA_IDORIG " 
		cSql += "             AND SEF_R.D_E_L_E_T_ = ' ' ) SEFRecno, " 

		cSql += " BD7_FILIAL, BD7_DTDIGI, BD7_DTCTBF, BD7_DTPRO, BD7_CODOPE, BD7_CODLDP, BD7_CODPEG, BD7_NUMERO, BD7_OPELOT, BD7_NUMLOT, BD7_CODRDA,"
		cSql += " BD7_ORIMOV, BD7_TIPGUI, BD7_SEQUEN, BD7_CODRDA, BD7_CODUNM, BD7_NLANC,  BD7_CODLOC, BD7_LAPRO, BD7_LA, BD7_FASE, "
		cSql += " BD7.R_E_C_N_O_ BD7Recno "
		     
		if lVeriFil 
		    cSql += " ,BD7_MSEMP, BD7_MSFIL "
		endIf
		
		cSql += " FROM " + retSQLName("FK2") + " FK2 "

		cSql += " INNER JOIN " + retSQLName("FKA") + " FKA " 
		cSql += "    ON FKA_FILIAL = '" + xFilial("FKA") + "' "
		cSql += "   AND FKA_IDORIG = FK2_IDFK2 " 
		cSql += "   AND FKA_TABORI = 'FK2' " 
		cSql += "   AND FKA.D_E_L_E_T_ = ' ' "

		cSql += " LEFT JOIN " + retSQLName("FK6") + " FK6 "
		cSql += "   ON FK6_FILIAL = '" + xFilial("FK6") + "' "
		cSql += "  AND FK6_IDORIG = FK2_IDFK2 "
		cSql += "  AND FK6_TABORI = 'FK2' "
		cSql += "  AND FK6.D_E_L_E_T_ = ' ' "

		cSql += " INNER JOIN " + retSQLName("FK7") + " FK7 " 
		cSql += "    ON FK7_FILIAL = '" + xFilial("FK7") + "' "
		cSql += "   AND FK7_ALIAS  = 'SE2' "
		cSql += "   AND FK7_IDDOC  = FK2_IDDOC "
		cSql += "   AND FK7.D_E_L_E_T_ = ' ' "
		
		cSql += " INNER JOIN " + retSQLName("SE2") + " SE2 "
		cSql += "    ON E2_FILIAL	= SUBSTRING(FK7_CHAVE," + cValToChar(nPFilial)  	+ "," + cValToChar(nTFilial) + ")" 
		cSql += "   AND E2_PREFIXO	= SUBSTRING(FK7_CHAVE," + cValToChar(nPPrefixo) 	+ "," + cValToChar(nTPrefixo) + ") "
		cSql += "   AND E2_NUM		= SUBSTRING(FK7_CHAVE," + cValToChar(nPNumero)  	+ "," + cValToChar(nTNumero) + ") "
		cSql += "   AND E2_PARCELA	= SUBSTRING(FK7_CHAVE," + cValToChar(nPParcela)  	+ "," + cValToChar(nTParcela) + ") "
		cSql += "   AND E2_TIPO		= SUBSTRING(FK7_CHAVE," + cValToChar(nPTipo)  		+ "," + cValToChar(nTTipo) + ") "
		cSql += "   AND E2_FORNECE	= SUBSTRING(FK7_CHAVE," + cValToChar(nPFornecedor)  + "," + cValToChar(nTFornecedor) + ") "
		cSql += "   AND E2_LOJA		= SUBSTRING(FK7_CHAVE," + cValToChar(nPLoja)  		+ "," + cValToChar(nTLoja) + ") "	
		cSql += "   AND E2_TIPO NOT IN " + formatIn(MVABATIM+"|"+MVIRABT+"|"+MVINABT,"|")//AB-|FB-|FC-|FU-|IR-|IN-|IS-|PI-|CF-|CS-|FE-|IV-//IR-//IN- 
		cSql += "   AND SE2.D_E_L_E_T_ = '' "
		
		cSql += " INNER JOIN " + retSQLName("BD7") + " BD7 " 
		cSql += "    ON BD7_FILIAL = '" + xFilial("BD7") + "' "
		cSql += "   AND BD7_CHKSE2 = E2_FILIAL || '|' || E2_PREFIXO || '|' || E2_NUM || '|' || E2_PARCELA || '|' || E2_TIPO || '|' || E2_FORNECE || '|' || E2_LOJA "
		cSql += "   AND BD7_SITUAC <> '2' " // 1 - Ativo / 2 - Cancelado / 3 - Bloqueado
		cSql += "   AND BD7_CODLDP NOT IN( '" + PLSRETLDP(9) + "', '" + PLSRETLDP(4) + "') "
		cSql += "   AND BD7.D_E_L_E_T_ = ' ' "
		
		if lVeriFil
		    cSql += " AND BD7_MSEMP = '" + cEmpAnt + "' "
		    cSql += " AND BD7_MSFIL = '" + cFilAnt + "' "
		endIf     

		if !empty(cRdaIni)
			cSql += " AND BD7_CODRDA >= '" + cRdaInI + "' "
		endIf
		
		if !empty(cRdaFim)
			cSql += " AND BD7_CODRDA <= '" + cRdaFim + "' "
		endIf

		if !empty(cClaRda)
		
			cVarRda := strTran(allTrim(cClaRda),",","','") 
			
			cSql += " AND BAU_FILIAL = '" + xFilial('BAU') + "' " 
			cSql += " AND BAU_CODIGO = BD7_CODRDA "
			cSql += " AND BAU_TIPPRE IN ('" + allTrim(cVarRda) + "') "
			cSql += " AND BAU.D_E_L_E_T_ = ' ' "
			
		endIf

		cSql += " WHERE FK2_FILIAL = '" + xFilial("FK2") + "' "
		cSql += "   AND FK2_DATA BETWEEN '" + dtos(firstDate(dData)) + "' AND '" +  dtos(lastDate(dData)) + "' "
		cSql += "   AND FK2_LA <> 'S' " 
		  
		//lista motivo de baixa que gera movimentacao bancaria ou baixa de PA
		cSql += "   AND ( FK2_MOTBX IN " + formatIn(cMovBAN,"|")		
		cSql += "         OR FK2_MOTBX = 'CMP' AND FK2_TPDOC = 'CP' )"		
		cSql += "   AND FK2.D_E_L_E_T_ = ' ' "
		
		//resultado de titulos negociados ou aglutinados em fatura.
		cSql += " UNION ALL "

		cSql += " SELECT E2_FILIAL, E2_PREFIXO, E2_NUM, E2_PARCELA, E2_FORNECE, E2_LOJA, E2_NATUREZ, E2_TIPO, " 

		cSql += "        SE2.R_E_C_N_O_ SE2Recno, "
		cSql += "        FI8.R_E_C_N_O_ FI8Recno, "
		cSql += "        FK2.R_E_C_N_O_ FK2Recno, "
		
		cSql += "        FK6.R_E_C_N_O_ FK6Recno,FK6_VALCAL, FK6_VALMOV, FK6_RECPAG,FK6_TPDOC, "
		
		cSql += "        FK2_FILIAL, FK2_DATA EMISSAO, FK2_NATURE, FK2_MOTBX, FK2_RECPAG, FK2_TPDOC, FK2_IDDOC, FK2_SEQ, "
		
		cSql += "        ( SELECT MAX(FK5_R.R_E_C_N_O_) "
		
		cSql += "            FROM " + retSQLName("FKA") + " FKA_R, " + retSQLName("FK5") + " FK5_R " 
		
		cSql += "           WHERE FKA_R.FKA_FILIAL = '" + xFilial("FKA") + "' "
		cSql += "             AND FKA_R.FKA_IDPROC = FKA.FKA_IDPROC "
		cSql += "             AND FKA_R.FKA_TABORI = 'FK5' "
		cSql += "             AND FKA_R.D_E_L_E_T_ = ' ' "
		
		cSql += "             AND FK5_R.FK5_FILIAL = '" + xFilial("FK5") + "' "
		cSql += "             AND FK5_R.FK5_IDMOV = FKA_R.FKA_IDORIG "
		cSql += "             AND FK5_R.D_E_L_E_T_ = ' ' ) FK5Recno, " 
   
   		cSql += "        ( SELECT MAX(SEF_R.R_E_C_N_O_) "
		
		cSql += "            FROM " + retSQLName("FKA") + " FKA_R, " + retSQLName("SEF") + " SEF_R " 
		
		cSql += "           WHERE FKA_R.FKA_FILIAL = '" + xFilial("FKA") + "' "
		cSql += "             AND FKA_R.FKA_IDPROC = FKA.FKA_IDPROC "
		cSql += "             AND FKA_R.FKA_TABORI = 'SEF' "
		cSql += "             AND FKA_R.D_E_L_E_T_ = ' ' "
		
		cSql += "             AND SEF_R.EF_FILIAL = '" + xFilial("SEF") + "' "
		cSql += "             AND SEF_R.EF_IDSEF = FKA_R.FKA_IDORIG " 
		cSql += "             AND SEF_R.D_E_L_E_T_ = ' ' ) SEFRecno, " 

		cSql += " BD7_FILIAL, BD7_DTDIGI, BD7_DTCTBF, BD7_DTPRO, BD7_CODOPE, BD7_CODLDP, BD7_CODPEG, BD7_NUMERO, BD7_OPELOT, BD7_NUMLOT, BD7_CODRDA,"
		cSql += " BD7_ORIMOV, BD7_TIPGUI, BD7_SEQUEN, BD7_CODRDA, BD7_CODUNM, BD7_NLANC,  BD7_CODLOC, BD7_LAPRO, BD7_LA, BD7_FASE, "
		cSql += " BD7.R_E_C_N_O_ BD7Recno "
		     
		if lVeriFil 
		    cSql += " ,BD7_MSEMP,  BD7_MSFIL "
		endIf
		
		cSql += " FROM " + retSQLName("FK2") + " FK2 "

		cSql += " INNER JOIN " + retSQLName("FKA") + " FKA " 
		cSql += "    ON FKA_FILIAL = '" + xFilial("FKA") + "' "
		cSql += "   AND FKA_IDORIG = FK2_IDFK2 " 
		cSql += "   AND FKA_TABORI = 'FK2' " 
		cSql += "   AND FKA.D_E_L_E_T_ = ' ' "

		cSql += " LEFT JOIN " + retSQLName("FK6") + " FK6 "
		cSql += "   ON FK6_FILIAL = '" + xFilial("FK6") + "' "
		cSql += "  AND FK6_IDORIG = FK2_IDFK2 "
		cSql += "  AND FK6_TABORI = 'FK2' "
		cSql += "  AND FK6.D_E_L_E_T_ = ' ' "
		
		cSql += " INNER JOIN " + retSQLName("FK7") + " FK7 " 
		cSql += "    ON FK7_FILIAL = '" + xFilial("FK7") + "' "
		cSql += "   AND FK7_ALIAS  = 'SE2' "
		cSql += "   AND FK7_IDDOC  = FK2_IDDOC "
		cSql += "   AND FK7.D_E_L_E_T_ = ' ' "
		
		cSql += " INNER JOIN " + retSQLName("SE2") + " SE2 "
		cSql += "    ON E2_FILIAL	= SUBSTRING(FK7_CHAVE," + cValToChar(nPFilial)  	+ "," + cValToChar(nTFilial) + ")" 
		cSql += "   AND E2_PREFIXO	= SUBSTRING(FK7_CHAVE," + cValToChar(nPPrefixo) 	+ "," + cValToChar(nTPrefixo) + ") "
		cSql += "   AND E2_NUM		= SUBSTRING(FK7_CHAVE," + cValToChar(nPNumero)  	+ "," + cValToChar(nTNumero) + ") "
		cSql += "   AND E2_PARCELA	= SUBSTRING(FK7_CHAVE," + cValToChar(nPParcela)  	+ "," + cValToChar(nTParcela) + ") "
		cSql += "   AND E2_TIPO		= SUBSTRING(FK7_CHAVE," + cValToChar(nPTipo)  		+ "," + cValToChar(nTTipo) + ") "
		cSql += "   AND E2_FORNECE	= SUBSTRING(FK7_CHAVE," + cValToChar(nPFornecedor)  + "," + cValToChar(nTFornecedor) + ") "
		cSql += "   AND E2_LOJA		= SUBSTRING(FK7_CHAVE," + cValToChar(nPLoja)  		+ "," + cValToChar(nTLoja) + ") "	
		cSql += "   AND E2_TIPO NOT IN " + formatIn(MVABATIM+"|"+MVIRABT+"|"+MVINABT,"|") //AB-|FB-|FC-|FU-|IR-|IN-|IS-|PI-|CF-|CS-|FE-|IV-//IR-//IN-
		cSql += "   AND SE2.D_E_L_E_T_ = '' "
		
		//titulos negociados ou aglutinados em fatura
		cSql += " INNER JOIN " + retSQLName("FI8") + " FI8 "
		cSql += "    ON FI8_FILIAL = '" + xFilial("FI8") + "' "
		cSql += "   AND FI8_PRFDES = E2_PREFIXO "
		cSql += "   AND FI8_NUMDES = E2_NUM "
		cSql += "   AND FI8_PARDES = E2_PARCELA "
		cSql += "   AND FI8_TIPDES = E2_TIPO "
		cSql += "   AND FI8_FORDES = E2_FORNECE "
		cSql += "   AND FI8_LOJDES = E2_LOJA "
		cSql += "   AND FI8.D_E_L_E_T_ = ' ' "

		cSql += " INNER JOIN " + retSQLName("BD7") + " BD7 " 
		cSql += "    ON BD7_FILIAL = '" + xFilial("BD7") + "' "
		cSql += "   AND BD7_CHKSE2 = '" + xFilial("SE2") + "' || '|' || FI8_PRFORI || '|' || FI8_NUMORI || '|' || FI8_PARORI || '|' || FI8_TIPORI || '|' || FI8_FORORI || '|' || FI8_LOJORI "
		cSql += "   AND BD7_SITUAC <> '2' " // 1 - Ativo / 2 - Cancelado / 3 - Bloqueado
		cSql += "   AND BD7_CODLDP NOT IN( '" + PLSRETLDP(9) + "', '" + PLSRETLDP(4) + "') "
		cSql += "   AND BD7.D_E_L_E_T_ = ' ' "
		
		if lVeriFil
		    cSql += " AND BD7_MSEMP = '" + cEmpAnt + "' "
		    cSql += " AND BD7_MSFIL = '" + cFilAnt + "' "
		endIf   
		  
		if !empty(cRdaIni)
			cSql += " AND BD7_CODRDA >= '" + cRdaInI + "' "
		endIf
		
		if !empty(cRdaFim)
			cSql += " AND BD7_CODRDA <= '" + cRdaFim + "' "
		endIf

		if !empty(cClaRda)
		
			cVarRda := strTran(allTrim(cClaRda),",","','") 
			
			cSql += " AND BAU_FILIAL = '" + xFilial('BAU') + "' " 
			cSql += " AND BAU_CODIGO = BD7_CODRDA "
			cSql += " AND BAU_TIPPRE IN ('" + allTrim(cVarRda) + "') "
			cSql += " AND BAU.D_E_L_E_T_ = ' ' "
			
		endIf

		cSql += " WHERE FK2_FILIAL = '" + xFilial("FK2") + "' "
		cSql += "   AND FK2_DATA BETWEEN '" + dtos(firstDate(dData)) + "' AND '" +  dtos(lastDate(dData)) + "' "
		cSql += "   AND FK2_LA <> 'S' " 
		  
		//lista motivo de baixa que gera movimentacao bancaria ou baixa de PA
		cSql += "   AND ( FK2_MOTBX IN " + formatIn(cMovBAN,"|")		
		cSql += "         OR FK2_MOTBX = 'CMP' AND FK2_TPDOC = 'CP' ) "		
		cSql += "   AND FK2.D_E_L_E_T_ = ' ' "
		
		cSql += " ORDER BY E2_FILIAL, E2_PREFIXO, E2_NUM, E2_PARCELA, E2_TIPO, E2_FORNECE, E2_LOJA, FK2RECNO, BD7RECNO"
		
	endIf
	
	//ponto de entrada para alteracao de query
	if existBlock("PLSCT06PRC")
	    cSql := execBlock("PLSCT06PRC", .f. , .f. ,{cSql})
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

/*/{Protheus.doc} PLPRODADGUI 

@author  PLS TEAM
@version P12
@since   15.11.05
/*/
static function PLPRODADGUI(cTabMult, lAglut, nTotReg, nTipo, cLT, cThReadID) 
local nHdlPrv 		:= 0
local nTotLanc		:= 0
local nValAux		:= 0
local nI			:= 0
local cArquivo 		:= ""
local cAliasCAB		:= ""
local cChaveCAB 	:= ""
local cChaveBD6 	:= ""
local cChaveBD7 	:= ""
local cMatricUsr	:= ""
local cCodRda		:= ""
local cCodLoc		:= ""
local dDatPro		:= ctod("")
local aFlagPLS 		:= {}
local lCabecalho	:= .f.
local lMostraLC 	:= .f.
local lRet			:= .f.
local lReembolso	:= .f.
local dDtLote		:= ctod('')
local dDataCTB 		:= dDataBase
local nTamDec		:= PLGetDec('BD7_VLRMAN')
 
private cLote			:= cLT
private lanceiCTB 		:= .f.
private lMsErroAuto 	:= .f. 
private lMsHelpAuto		:= .t. 
private lAutoErrNofile	:= .t. 

default cThReadID 	:= allTrim(str(thReadID()))

BA1->(dbSetOrder(2)) //BA1_FILIAL+BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPREG+BA1_DIGITO
BA3->(dbSetOrder(1)) //BA3_FILIAL+BA3_CODINT+BA3_CODEMP+BA3_MATRIC+BA3_CONEMP+BA3_VERCON+BA3_SUBCON+BA3_VERSUB
BAG->(dbSetOrder(1)) //BAG_FILIAL+BAG_CODIGO
BAU->(dbSetOrder(1)) //BAU_FILIAL+BAU_CODIGO
BD5->(dbSetOrder(1)) //BD5_FILIAL+BD5_CODOPE+BD5_CODLDP+BD5_CODPEG+BD5_NUMERO+BD5_SITUAC+BD5_FASE+dtos(BD5_DATPRO)+BD5_OPERDA+BD5_CODRDA
BD6->(dbSetOrder(1)) //BD6_FILIAL+BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN+BD6_CODPAD+BD6_CODPRO
BE4->(dbSetOrder(1)) //BE4_FILIAL+BE4_CODOPE+BE4_CODLDP+BE4_CODPEG+BE4_NUMERO+BE4_SITUAC+BE4_FASE
BG9->(dbSetOrder(1)) //BG9_FILIAL+BG9_CODINT+BG9_CODIGO+BG9_TIPO
BHU->(dbSetOrder(1)) //BHU_FILIAL+BHU_CODIGO+BHU_CODINT+BHU_CODOCO
BI3->(dbSetOrder(5)) //BI3_FILIAL+BI3_CODINT+BI3_CODIGO
BQC->(dbSetOrder(1)) //BQC_FILIAL+BQC_CODIGO+BQC_NUMCON+BQC_VERCON+BQC_SUBCON+BQC_VERSUB
BT5->(dbSetOrder(1)) //BT5_FILIAL+BT5_CODINT+BT5_CODIGO+BT5_NUMCON+BT5_VERSAO
BT6->(dbSetOrder(1)) //BT6_FILIAL+BT6_CODINT+BT6_CODIGO+BT6_NUMCON+BT6_VERCON+BT6_SUBCON+BT6_VERSUB+BT6_CODPRO+BT6_VERSAO
B44->(dbSetOrder(1)) //B44_FILIAL+B44_OPEMOV+B44_ANOAUT+B44_MESAUT+B44_NUMAUT
BOW->(dbSetOrder(1)) //BOW_FILIAL+BOW_PROTOC

aEval( aPadrao,{ |x| x[2] := verPadrao(x[1]) } )

begin transaction

//provisao 9CN
if nTipo == 1 .and. aPadrao[1,2]

	while !(cTabMult)->(eof())
	  	
	    //nao estiver contabilizado
		if ! empty((cTabMult)->BD7_LAPRO)
			(cTabMult)->(dbSkip())
			loop    	
		endIf
	    
		//quebra o movimento por peg, protocolo e data dtdigi
		//esta chave nao tem relacao com a chave da query principal nem com a quebra da thread
	    cChaveBD7 := (cTabMult)->(BD7_FILIAL + BD7_CODOPE + BD7_CODLDP + BD7_CODPEG + BD7_PROTOC + BD7_DTDIGI)
	    cCondic   := cTabMult + "->(BD7_FILIAL + BD7_CODOPE + BD7_CODLDP + BD7_CODPEG + BD7_PROTOC + BD7_DTDIGI)"
	
		incProc( STR0016 + aPadrao[1,1] + ' - ' + (cTabMult)->(BD7_CODRDA) + STR0017 + (cTabMult)->(BD7_CODOPE) + "." +(cTabMult)->(BD7_CODLDP) + "." + (cTabMult)->(BD7_CODPEG) + "." + (cTabMult)->(BD7_NUMERO) + "]" ) //"Rda [" ## "] Guia ["
		
	    while !(cTabMult)->(eof()) .and. &(cCondic) == cChaveBD7   

			BD7->( msGoTo( (cTabMult)->BD7Recno ) )

			//posiciona no cabacalho da guia
			if cChaveCAB <> (cTabMult)->(BD7_FILIAL+BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO)
		    	
		       	cAliasCAB := PlRetAlias((cTabMult)->BD7_CODOPE,(cTabMult)->BD7_TIPGUI)
		        cChaveCAB := (cTabMult)->(BD7_FILIAL+BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO)
		       	  
		        (cAliasCAB)->( msSeek( cChaveCAB ) )
		        
		        //guia de reembolso
	       		lReembolso := (cTabMult)->(BD7_TIPGUI) == REEMBOLSO
	        	if lReembolso
		        	B44->( msSeek( xFilial("B44") + (cAliasCAB)->(BD5_OPEMOV+BD5_ANOAUT+BD5_MESAUT+BD5_NUMAUT) ) )
			        BOW->( msSeek( xFilial("BOW") + B44->B44_PROTOC ) )
	        	endIf
	        	
		    endIf
		
		    cMatricUsr 	:= (cAliasCab)->&(cAliasCab+"_OPEUSR") + (cAliasCab)->&(cAliasCab+"_CODEMP") + (cAliasCab)->&(cAliasCab+"_MATRIC") + (cAliasCab)->&(cAliasCab+"_TIPREG") + (cAliasCab)->&(cAliasCab+"_DIGITO")
			cCodRda 	:= (cAliasCab)->&(cAliasCab+"_CODRDA")
			dDatPro		:= (cAliasCab)->&(cAliasCab+"_DATPRO")
			cCodLoc		:= (cAliasCab)->&(cAliasCab+"_CODLOC")
	    
			//posiciona no item da guia
		    if cChaveBD6 <> BD7->(BD7_FILIAL+BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_SEQUEN)
		
			    cChaveBD6 := xFilial("BD6") + BD7->(BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_SEQUEN)
		
			    if !BD6->( msSeek( cChaveBD6 ) )
					
					FWLogMsg('WARN',, 'SIGAPLS', funName(), '', '01',STR0018 + ' - [ ' + cChaveBD6 + ' ]' , 0, 0, {})//'Erro de integridade entre BD6 e BD7'
					
					disarmTransaction()
			    	
			    	return(.f.)
			    	
			    endIf
			    
				//Posiciona nas tabelas auxliares  
				fPosTabCab(lReembolso)
				
			endIf    
			
			//guarda os recnos do BD7
			PLSMONFLAG( @aFlagPLS, 1 )
			
			//distribui valor apresentado do bd6 na bd7
	        if BD6->BD6_VLRAPR > 0 .and. BD7->BD7_VLRAPR == 0 .and. empty(BD7->BD7_SEQIMP)
	        	PLVLDISAPR(cAliasCAB,cMatricUsr,dDataCTB,cCodRda,dDatPro,cCodLoc,cChaveBD7)
	        endIf
	        
	        //para garantir que a area aberta sera o BD7 
			if alias() <> 'BD7'
				dbSelectArea('BD7')
			endIf
			
			if !lCabecalho
            	PLSCTBCABEC(@nHdlPrv, @cArquivo, .f., @lCabecalho, CTBPLSROT)
            endIf	
        
			//data do lote
			dDtLote := BD7->BD7_DTDIGI

    		nValAux := detProva( nHdlPrv, aPadrao[1,1], CTBPLSROT, cLote,,,,,,,,, PLSRACTL(aPadrao[1,1]) )
			nTotLanc += nValAux
			
			if nValAux > 0
				PLSMONFLAG( @aFlagPLS, 1, aPadrao[1,1], .t. )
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
			
			lanceiCTB := ( len(aFlagPLS) > 0 )
	        
	        PLSCA100(@cArquivo, @nHdlPrv, cLote, @nTotLanc, @lCabecalho, @aFlagPLS, dDtLote, lMostraLC, lAglut, aPadrao[1,1], 1, cThReadID, CTBPLSROT)
	        
		endIf	 
		
		aFlagPLS := aSize(aFlagPLS, 0)
		aFlagPLS := {}
		
	endDo
	
endIf

//custo 9CT
if nTipo == 2 .and. aPadrao[2,2]
	
	while !(cTabMult)->(eof())
		
	    //verifica a fase
		if !empty((cTabMult)->BD7_LA) .or. ! ( (cTabMult)->BD7_FASE $ (PRONTA + '|' + FATURADA) )
			(cTabMult)->(dbSkip())
			loop    	
		endIf
	
		//quebra o movimento por peg, protocolo e data dtctbf
		//esta chave nao tem relacao com a chave da query principal nem com a quebra da thread
	    cChaveBD7 := (cTabMult)->(BD7_FILIAL + BD7_CODOPE + BD7_CODLDP + BD7_CODPEG + BD7_PROTOC + BD7_DTCTBF)
	    cCondic   := cTabMult + "->(BD7_FILIAL + BD7_CODOPE + BD7_CODLDP + BD7_CODPEG + BD7_PROTOC + BD7_DTCTBF)"
	
		incProc( STR0016 + aPadrao[2,1] + ' - ' + (cTabMult)->(BD7_CODRDA) + STR0017 + (cTabMult)->(BD7_CODOPE) + "." +(cTabMult)->(BD7_CODLDP) + "." + (cTabMult)->(BD7_CODPEG) + "." + (cTabMult)->(BD7_NUMERO) + "]" ) //"Rda [" ## "] Guia ["
		
	    while !(cTabMult)->(eof()) .and. &(cCondic) == cChaveBD7   

			BD7->( msGoTo( (cTabMult)->BD7Recno ) )

			//posiciona no cabacalho da guia
			if cChaveCAB <> (cTabMult)->(BD7_FILIAL+BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO)
		    	
		       	cAliasCAB := PlRetAlias((cTabMult)->BD7_CODOPE,(cTabMult)->BD7_TIPGUI)
		        cChaveCAB := (cTabMult)->(BD7_FILIAL+BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO)
		       	  
		        (cAliasCAB)->( msSeek( cChaveCAB ) )
		        
		        //guia de reembolso
		        lReembolso := (cTabMult)->(BD7_TIPGUI) == REEMBOLSO
		        if lReembolso
			        B44->( msSeek( xFilial("B44") + (cAliasCAB)->(BD5_OPEMOV+BD5_ANOAUT+BD5_MESAUT+BD5_NUMAUT) ) )
			        BOW->( msSeek( xFilial("BOW") + B44->B44_PROTOC ) )
		        endIf
			    
		    endIf
	    
			//posiciona no item da guia
		    if cChaveBD6 <> BD7->(BD7_FILIAL+BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_SEQUEN)
		
			    cChaveBD6 := xFilial("BD6") + BD7->(BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_SEQUEN)
		
			    if !BD6->( msSeek( cChaveBD6 ) )

					FWLogMsg('WARN',, 'SIGAPLS', funName(), '', '01',STR0018 + ' - [ ' + cChaveBD6 + ' ]'  , 0, 0, {})//'Erro de integridade entre BD6 e BD7'
					
					disarmTransaction()
			    	
			    	return(.f.)
			    	
			    endIf
	
				//Posiciona nas tabelas auxliares  
				fPosTabCab(lReembolso)
				
			endIf    
			
			//guarda os recnos do BD7
			PLSMONFLAG( @aFlagPLS, 1 )
			
	        //para garantir que a area aberta sera o BD7 
			if alias() <> 'BD7'
				dbSelectArea('BD7')
			endIf
			
			if !lCabecalho
            	PLSCTBCABEC(@nHdlPrv, @cArquivo, .f., @lCabecalho, CTBPLSROT)
            endIf	
        
			//data do lote
			dDtLote := BD7->BD7_DTCTBF

    		nValAux := detProva( nHdlPrv, aPadrao[2,1], CTBPLSROT, cLote,,,,,,,,, PLSRACTL(aPadrao[2,1]) )
			nTotLanc += nValAux
			
			if nValAux > 0
				PLSMONFLAG( @aFlagPLS, 1, aPadrao[2,1], .t. )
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
			
			lanceiCTB := ( len(aFlagPLS) > 0 )
	        
	        PLSCA100(@cArquivo, @nHdlPrv, cLote, @nTotLanc, @lCabecalho, @aFlagPLS, dDtLote, lMostraLC, lAglut, aPadrao[2,1], 1, cThReadID, CTBPLSROT)
	        
		endIf	 
		
		aFlagPLS := aSize(aFlagPLS, 0)
		aFlagPLS := {}
		
	endDo
	
endIf

end transaction

return(lRet)

/*/{Protheus.doc} PLPRODADTIT 
Despesas TITULOS SE2 e FK2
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
local nChaveTIT 	:= 0
local cCondic		:= ""
local cChaveBD6		:= ""
local cAliasRec		:= ""
local cAliasCAB		:= ""
local cChaveCAB 	:= ""
local aFlagCTB		:= {}
local aRegBLR 		:= {}
local lCabecalho	:= .f.
local lMostraLC 	:= .f.
local lRet			:= .f.
local lReembolso	:= .f.
local lPlsAtiv		:= getNewPar("MV_PLATCT", .f.)
local dDtLote		:= ctod('')
local nTamDec		:= PLGetDec('E2_VALOR')

private cLote			:= cLT
private lanceiCTB 		:= .f.
private lMsErroAuto 	:= .f. 
private lMsHelpAuto		:= .t. 
private lAutoErrNofile	:= .t. 

default cThReadID 	:= allTrim(str(thReadID()))

BA1->(dbSetOrder(2)) //BA1_FILIAL+BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPREG+BA1_DIGITO
BA3->(dbSetOrder(1)) //BA3_FILIAL+BA3_CODINT+BA3_CODEMP+BA3_MATRIC+BA3_CONEMP+BA3_VERCON+BA3_SUBCON+BA3_VERSUB
BAG->(dbSetOrder(1)) //BAG_FILIAL+BAG_CODIGO
BAU->(dbSetOrder(1)) //BAU_FILIAL+BAU_CODIGO
BD5->(dbSetOrder(1)) //BD5_FILIAL+BD5_CODOPE+BD5_CODLDP+BD5_CODPEG+BD5_NUMERO+BD5_SITUAC+BD5_FASE+dtos(BD5_DATPRO)+BD5_OPERDA+BD5_CODRDA
BD6->(dbSetOrder(1)) //BD6_FILIAL+BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN+BD6_CODPAD+BD6_CODPRO
BE4->(dbSetOrder(1)) //BE4_FILIAL+BE4_CODOPE+BE4_CODLDP+BE4_CODPEG+BE4_NUMERO+BE4_SITUAC+BE4_FASE
BG9->(dbSetOrder(1)) //BG9_FILIAL+BG9_CODINT+BG9_CODIGO+BG9_TIPO
BHU->(dbSetOrder(1)) //BHU_FILIAL+BHU_CODIGO+BHU_CODINT+BHU_CODOCO
BI3->(dbSetOrder(5)) //BI3_FILIAL+BI3_CODINT+BI3_CODIGO
BQC->(dbSetOrder(1)) //BQC_FILIAL+BQC_CODIGO+BQC_NUMCON+BQC_VERCON+BQC_SUBCON+BQC_VERSUB
BT5->(dbSetOrder(1)) //BT5_FILIAL+BT5_CODINT+BT5_CODIGO+BT5_NUMCON+BT5_VERSAO
BT6->(dbSetOrder(1)) //BT6_FILIAL+BT6_CODINT+BT6_CODIGO+BT6_NUMCON+BT6_VERCON+BT6_SUBCON+BT6_VERSUB+BT6_CODPRO+BT6_VERSAO
BMS->(dbSetOrder(1)) //BMS_FILIAL+BMS_OPERDA+BMS_CODRDA+BMS_OPELOT+BMS_ANOLOT+BMS_MESLOT+BMS_NUMLOT+BMS_CODLAN+BMS_CODPLA+BMS_CC
SED->(dbSetOrder(1)) //ED_FILIAL+ED_CODIGO
SA6->(dbSetOrder(1)) //A6_FILIAL+A6_COD+A6_AGENCIA+A6_NUMCON
BLR->(dbSetOrder(1)) //BLR_FILIAL+BLR_CODINT+BLR_PROPRI+BLR_CODLAN
BBB->(dbSetOrder(1)) //BBB_FILIAL+BBB_CODSER
BGQ->(dbSetOrder(4)) //BGQ_FILIAL+BGQ_CODOPE+BGQ_CODIGO+BGQ_ANO+BGQ_MES+BGQ_CODLAN+BGQ_OPELOT+BGQ_NUMLOT
BHT->(dbSetOrder(2)) //BHT_FILIAL+BHT_CODIGO+BHT_TIPPRE
B44->(dbSetOrder(1)) //B44_FILIAL+B44_OPEMOV+B44_ANOAUT+B44_MESAUT+B44_NUMAUT
BOW->(dbSetOrder(1)) //BOW_FILIAL+BOW_PROTOC

//carrega lancamento de pagamento
if  lPlsAtiv

	BLR->(dbGoTop())
	
	do while ! BLR->(eof())
	
		aadd( aRegBLR, { BLR->BLR_FILIAL, BLR->BLR_CODINT, BLR->BLR_PROPRI, BLR->BLR_CODLAN, BLR->BLR_CONTAB } )
	
	BLR->(dbSkip())
	endDo
	
endIf

aEval( aPadrao,{ |x| x[2] := verPadrao(x[1]) } )

begin transaction	

while !(cTabMult)->(eof())
	
	SE2->( msGoTo( (cTabMult)->SE2Recno ) )
	FI8->( msGoTo( (cTabMult)->FI8Recno ) )
	FK2->( msGoTo( (cTabMult)->FK2Recno ) )
	
	cAliasRec := ''
	
	//inclusao 9AG
	if nTipo == 3 
		
		nLP := 3
		
		if aScan(aFlagCTB,{ |x| x[4] == (cTabMult)->(SE2Recno) } ) == 0
			aAdd(aFlagCTB,{"E2_LA","S","SE2",(cTabMult)->(SE2Recno),0,0,0})
		endIf
		
	//baixa 9BD ou 9BL cancelamento da baixa		
	elseIf nTipo == 4

		if !empty( (cTabMult)->FK6Recno )
			FK6->( msGoTo( (cTabMult)->FK6Recno ) )
		endIf

		if !empty( (cTabMult)->FK5Recno )
			cAliasRec := 'FK5'
			FK5->( msGoTo( (cTabMult)->FK5Recno ) )
		endIf

		if !empty( (cTabMult)->SEFRecno )
			cAliasRec := 'SEF'
			SEF->( msGoTo( (cTabMult)->SEFRecno ) )
		endIf
		
		//baixa
		nLP := 4

		//cancelamento da baixa
		if FK2->FK2_TPDOC == 'ES' .and. FK2->FK2_RECPAG == 'R'
			nLP := 5
		endIf
		
		//verifica se baixa ou cancelamento da baixa estao ativos
		if !aPadrao[nLP,2]
			(cTabMult)->(dbSkip())
			loop
		endIf	

		if aScan(aFlagCTB,{ |x| x[4] == (cTabMult)->(FK2Recno) } ) == 0
			aAdd(aFlagCTB,{"FK2_LA","S","FK2",(cTabMult)->(FK2Recno),0,0,0})
		endIf
			
	endIf
	
	//limpa variavies publicas
	desGLBPub()
	
	//quebra o movimento por titulo e sequencia 
	//esta chave nao tem relacao com a chave da query principal nem com a quebra da thread
	if nTipo == 3      

    	nChaveTIT := (cTabMult)->SE2Recno
    	cCondic   := cTabMult + "->SE2Recno"
	
	elseIf nTipo == 4

    	nChaveTIT := (cTabMult)->FK2Recno
    	cCondic   := cTabMult + "->FK2Recno"
	
	endIf
	
	incProc( STR0016 + (cTabMult)->(BD7_CODRDA) + STR0017 + (cTabMult)->(BD7_CODOPE) + "." +(cTabMult)->(BD7_CODLDP) + "." + (cTabMult)->(BD7_CODPEG) + "." + (cTabMult)->(BD7_NUMERO) + "]" ) //"Rda [" ## "] Guia ["
	
    while !(cTabMult)->(eof()) .and. &(cCondic) == nChaveTIT   

		BD7->( msGoTo( (cTabMult)->BD7Recno ) )

		//posiciona no cabacalho da guia
		if cChaveCAB <> (cTabMult)->(BD7_FILIAL+BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO)
	    	
	       	cAliasCAB := PlRetAlias((cTabMult)->BD7_CODOPE,(cTabMult)->BD7_TIPGUI)
	        cChaveCAB := (cTabMult)->(BD7_FILIAL+BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO)
	       	  
	        (cAliasCAB)->( msSeek( cChaveCAB ) )
	        
	        //guia de reembolso
	        lReembolso := (cTabMult)->(BD7_TIPGUI) == REEMBOLSO
	        if lReembolso
		        B44->( msSeek( xFilial("B44") + (cAliasCAB)->(BD5_OPEMOV+BD5_ANOAUT+BD5_MESAUT+BD5_NUMAUT) ) )
			    BOW->( msSeek( xFilial("BOW") + B44->B44_PROTOC ) )
	        endIf
	        
	    endIf
			
		//posiciona no item da guia
	    if cChaveBD6 <> BD7->(BD7_FILIAL+BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_SEQUEN)
	
		    cChaveBD6 := xFilial("BD6") + BD7->(BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_SEQUEN)
	
		    if !BD6->( msSeek( cChaveBD6 ) )

				FWLogMsg('WARN',, 'SIGAPLS', funName(), '', '01',STR0018 + ' - [ ' + cChaveBD6 + ' ]'  , 0, 0, {})//'Erro de integridade entre BD6 e BD7'
				
				disarmTransaction()
				
		    	return(.f.)
		    	
		    endIf
		
			//posicionamento de tabelas auxiliares  
			fPosTabCab(lReembolso, nTipo, cAliasRec)
			
		endIf    

		if lPlsAtiv
			
			if ( aScan( aRegBLR, { |x| x[1] + x[2] + x[3] + x[4] == xFilial("BLR") + BMS->( BMS_OPERDA + BMS_CODLAN ) .and. x[5] == '1' } ) ) == 0 
				
				FWLogMsg('WARN',, 'SIGAPLS', funName(), '', '01','BLR Desativado - ' + BMS->(BMS_OPERDA + BMS_CODLAN) , 0, 0, {})//'BLR Desativado'
				
				(cTabMult)->(dbSkip())
				loop
			endIf
					
    	endIf
    	
  	    //inclusao
	    if nTipo == 3

			if alias() <> 'SE2'
				dbSelectArea('SE2')
			endIf
			
		//baixa e cancelamento da baixa	
		elseIf nTipo == 4
			
			if alias() <> 'FK2'
				dbSelectArea('FK2')
			endIf
			
		endIf	
			
		if !lCabecalho
        	PLSCTBCABEC(@nHdlPrv, @cArquivo, .f., @lCabecalho, CTBPLSROT)
        endIf	

		//data do lote
		dDtLote  := stod((cTabMult)->(EMISSAO))
		nValAux  := detProva( nHdlPrv, aPadrao[nLP,1], CTBPLSROT, cLote,,,,,,,,, PLSRACTL(aPadrao[nLP,1]) )
		nTotLanc += nValAux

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
    
    	PLSCA100(@cArquivo, @nHdlPrv, cLote, @nTotLanc, @lCabecalho, {}, dDtLote, lMostraLC, lAglut, aPadrao[nLP,1], 2, cThReadID, CTBPLSROT, @aFlagCTB)
    
	endIf	
		
endDo

end transaction

return(lRet)

/*/{Protheus.doc} JOBRPCTB06 
JOB
@author  PLS TEAM
@version P12
@since   15.11.05
/*/
function JOBRPCTB06(cEmp, cFil, cVarStatus, cChave, nCount, cReg, cSqlMThread, lAglut, cRotina, cLp, nTipo, cSemaforo, cLT)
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

	FWLogMsg('WARN',, 'SIGAPLS', funName(), '', '01',STR0050 + 'thID [' + cThReadID + '] - ' + dtos(date()) + ' - ' + time() + STR0047 + cLP + ' - [ ' + strZero(nCount,10) + ' ] - ' + cReg + allTrim(cChave) , 0, 0, {})//"starting: "##' Registro: '
	
	//monta a query quebrando por peg
	nPosUnion 	:= at('union all', lower(cSqlMThread))
	nPos 	 	:= at('order by', lower(cSqlMThread))
	cOrderBy 	:= right(cSqlMThread, len(cSqlMThread) - (nPos-1))
	
	//quebra por peg e protocolo - chave vem da funcao PROMThread
	if nTipo == 1 .or. nTipo == 2
 
		cCompWhere  := " AND (BD7_FILIAL = '" + xFilial("BD7") + "' "
		cCompWhere  += " AND BD7_CODOPE  = '" + SUBSTR(cChave,1,4)+ "' " 
		cCompWhere  += " AND BD7_CODLDP  = '" + SUBSTR(cChave,5,4)+ "' " 
		cCompWhere  += " AND BD7_CODPEG  = '" + SUBSTR(cChave,9,8)+ "' " 
		cCompWhere  += " AND BD7_PROTOC  = '" + SUBSTR(cChave,17,20)+ "' ) " 				
		
		cSqlMThread	:= left(cSqlMThread, nPos - 1) + cCompWhere + cOrderBy
		
		if nPosUnion > 0
			cBeForUnion := left(cSqlMThread, nPosUnion - 1) + cCompWhere
			cSqlMThread	:= cBeForUnion + right(cSqlMThread, len(cSqlMThread) - (nPosUnion-1))
		endIf
		
	//quebra por titulo - chave vem da funcao PROMThread
	elseIf nTipo == 3 

		cCompWhere  := " AND SE2.R_E_C_N_O_ = '" + cChave + "' " 
		cSqlMThread	:= left(cSqlMThread, nPos - 1) + cCompWhere + cOrderBy
		
		if nPosUnion > 0
			cBeForUnion := left(cSqlMThread, nPosUnion - 1) + cCompWhere
			cSqlMThread	:= cBeForUnion + right(cSqlMThread, len(cSqlMThread) - (nPosUnion-1))
		endIf
		
	//quebra por titulo e sequencia - chave vem da funcao PROMThread
	elseIf nTipo == 4
	
		cCompWhere  := " AND FK2.R_E_C_N_O_ = '" + cChave + "' "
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
	if nTipo == 1 .or. nTipo == 2
		lRet := PLPRODADGUI(cTabMult, lAglut, nTotReg, nTipo, cLT, cThReadID)
	else
		lRet := PLPRODADTIT(cTabMult, lAglut, nTotReg, nTipo, cLT, cThReadID)
	endIf	
	
	if select(cTabMult) > 0
		(cTabMult)->(dbCloseArea())
	endIf
	
	//conclui a thread
	jobTHREnd(cVarStatus,lRet)
	
	//elimina semaforo criado
	PLSFechaSem(nH,cSemaforo)

	FWLogMsg('WARN',, 'SIGAPLS', funName(), '', '01',STR0051 + 'thID [' + cThReadID + '] - ' + dtos(date()) + ' - ' + time() + STR0047 + cLP + ' - [ ' + strZero(nCount,10) + ' ] - ' + cReg + allTrim(cChave) , 0, 0, {})//"finished: "##' Registro: '

	rpcClearEnv()

end sequence

errorblock(bErro)

return(lRet)
 
 /*/{Protheus.doc} fPosTabCab 

@author  PLS TEAM
@version P12
@since   21.03.17
/*/
static function fPosTabCab(lReembolso, nTipo, cAliasRec)
local aArea 	  := getArea()
default nTipo	  := 0
default cAliasRec := ''
 
if BAU->(BAU_FILIAL+BAU_CODIGO) <> xFilial("BAU") + BD7->BD7_CODRDA
    BAU->( msSeek( xFilial("BAU") + BD7->BD7_CODRDA ) )
endIf

//Posiciona BAG-Cadastro Classes da RDA                               
if BAG->(BAG_FILIAL+BAG_CODIGO) <> xFilial("BAG")+BAU->BAU_TIPPRE
    BAG->(msSeek(xFilial("BAG")+BAU->BAU_TIPPRE))
endIf

//Posiciona BA1 - Usuarios                                            
if BA1->(BA1_FILIAL+BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPREG+BA1_DIGITO) <> xFilial("BA1") + BD6->( BD6_OPEUSR + BD6_CODEMP + BD6_MATRIC + BD6_TIPREG + BD6_DIGITO )
    BA1->( msSeek( xFilial("BA1") + BD6->( BD6_OPEUSR + BD6_CODEMP + BD6_MATRIC + BD6_TIPREG + BD6_DIGITO ) ) )
endIf

//Posiciona SA2-Cadastro de Fornecedores
if !lReembolso                             
	
	if SA2->(A2_FILIAL+A2_COD+A2_LOJA) <> xFilial("SA2") + BAU->(BAU_CODSA2+BAU_LOJSA2)
		SA2->( dbSetOrder(1) ) //A2_FILIAL+A2_COD+A2_LOJA
    	SA2->( msSeek( xFilial("SA2") + BAU->(BAU_CODSA2+BAU_LOJSA2) ) )
	endIf
	
else
	
	if SA2->(A2_FILIAL+A2_CGC) <> xFilial("SA2") + BA1->BA1_CPFUSR
		SA2->( dbSetOrder(3) ) //A2_FILIAL+A2_CGC
		SA2->( msSeek( xFilial("SA2") + BA1->BA1_CPFUSR ))
	endIf
		
endIf	

//Posiciona BA3 - Familias                                            
if BA3->(BA3_FILIAL+BA3_CODINT+BA3_CODEMP+BA3_MATRIC+BA3_CONEMP+BA3_VERCON+BA3_SUBCON+BA3_VERSUB) <> xFilial("BA3") + BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_CONEMP+BA1_VERCON+BA1_SUBCON+BA1_VERSUB)

    if BA3->( msSeek( xFilial("BA3") + BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_CONEMP+BA1_VERCON+BA1_SUBCON+BA1_VERSUB)))

		//Posiciona BG9 - Grupo/Empresa                                       
        if BG9->(BG9_FILIAL+BG9_CODINT+BG9_CODIGO+BG9_TIPO) <> xFilial("BG9") + BA3->(BA3_CODINT+BA3_CODEMP+BA3_TIPOUS)
            BG9->(msSeek(xFilial("BG9") + BA3->(BA3_CODINT+BA3_CODEMP+BA3_TIPOUS)))
        endIf
		
		//Posiciona BT5 - Contrato                                            
        if BT5->(BT5_FILIAL+BT5_CODINT+BT5_CODIGO+BT5_NUMCON+BT5_VERSAO) <> xFilial("BT5") + BA1->(BA1_CODINT+BA1_CODEMP+BA1_CONEMP+BA1_VERCON)
            BT5->(msSeek(xFilial("BT5") + BA1->(BA1_CODINT+BA1_CODEMP+BA1_CONEMP+BA1_VERCON)))
        endIf

		//Posiciona BQC - Sub-Contrato                                        
		//BQC_CODIGO eh composto por COD OPER + COD EMPR                      
        if BQC->(BQC_FILIAL+BQC_CODIGO+BQC_NUMCON+BQC_VERCON+BQC_SUBCON+BQC_VERSUB) <> xFilial("BQC") + BA1->(BA1_CODINT+BA1_CODEMP+BA1_CONEMP+BA1_VERCON+BA1_SUBCON+BA1_VERSUB)
            BQC->(msSeek(xFilial("BQC") + BA1->(BA1_CODINT+BA1_CODEMP+BA1_CONEMP+BA1_VERCON+BA1_SUBCON+BA1_VERSUB)))
        endIf
        
    endIf
    
endIf

// Posiciona BI3-Produto Saude                                     
if BI3->(BI3_FILIAL+BI3_CODINT+BI3_CODIGO) <> xFilial("BI3") + BD6->(BD6_OPEUSR+BD6_CODPLA)
    BI3->( msSeek( xFilial("BI3") + BD6->(BD6_OPEUSR+BD6_CODPLA) ) )
endIf
	
// Posiciona BT6-Contrato x Produto                                
if BA3->BA3_TIPOUS == "2" // Contrato Pessoa Juridica
    if BT6->(BT6_FILIAL+BT6_CODINT+BT6_CODIGO+BT6_NUMCON+BT6_VERCON+BT6_SUBCON+BT6_VERSUB+BT6_CODPRO) <> xFilial("BT6")+BA3->(BA3_CODINT+BA3_CODEMP+BA3_CONEMP+BA3_VERCON+BA3_SUBCON+BA3_VERSUB)+BD6->BD6_CODPLA
        BT6->(msSeek(xFilial("BT6")+BA3->(BA3_CODINT+BA3_CODEMP+BA3_CONEMP+BA3_VERCON+BA3_SUBCON+BA3_VERSUB)+BD6->BD6_CODPLA))
    endIf
endIf

//composicao do pagamento	
if BD7->( BD7_FILIAL + BD7_CODOPE + BD7_OPELOT + BD7_NUMLOT + BD7_CODRDA ) <> xFilial("BD7") + BMS->(BMS_OPERDA + BMS_OPELOT + BMS_ANOLOT + BMS_MESLOT + BMS_NUMLOT + BMS_CODRDA)

	if BMS->( msSeek( xFilial("BMS") + BD7->( BD7_CODOPE + BD7_CODRDA + BD7_OPELOT + BD7_NUMLOT ) ) )

		if  BMS->( BMS_FILIAL + BMS_OPERDA + BMS_CODLAN ) <> xFilial('BMS') + BLR->( BLR_CODINT + BLR_PROPRI + BLR_CODLAN )
			BLR->( msSeek( xFilial("BLR") + BMS->( BMS_OPERDA + BMS_CODLAN ) ) )
		endIf
		
		if  BMS->(BMS_FILIAL + BMS_CODRDA + BMS_OPERDA + BMS_CODLAN) <> xFilial('BMS') + BHU->( BHU_CODIGO + BHU_CODINT + BHU_CODOCO )
			BHU->( msSeek( xFilial("BHU") + BMS->(BMS_CODRDA + BMS_OPERDA + BMS_CODLAN ) ) )
		endIf

		if ! empty(BMS->BMS_CODSER) .and. BMS->(BMS_FILIAL + BMS->BMS_CODSER) <> xFilial('BMS') + BBB->BBB_CODSER

			BGQ->( msSeek( xFilial("BGQ") + BMS->(BMS_OPERDA+BMS_CODRDA+BMS_ANOLOT+BMS_MESLOT+BMS_CODLAN+BMS_OPELOT+BMS_NUMLOT)) )
			BBB->( msSeek( xFilial("BBB") + BMS->BMS_CODSER) )
			
		endIf
		
		if BMS->(BMS_FILIAL + BMS_OPERDA + BMS_CODPLA ) + BAU->BAU_TIPPRE <> xFilial('BMS') + BHT->( BHT_CODIGO + BHT_TIPPRE)
			BHT->( msSeek( xFilial("BHT") + BMS->(BMS_OPERDA+BMS_CODPLA)+BAU->BAU_TIPPRE) )
		endIf

	endIf
	
endIf

//inclusao baixa e cancelamento da baixa
if nTipo == 3 .or. nTipo == 4
	
	//natureza	
	if xFilial("SED") + SE2->E2_NATUREZ <> SED->( ED_FILIAL + ED_CODIGO )	
		SED->( msSeek( xFilial("SED") + SE2->E2_NATUREZ ) )
	endIf
	
endIf		

//baixa e cancelamento da baixa
if nTipo == 4

	if xFilial("SED") + FK2->FK2_NATURE <> SED->( ED_FILIAL + ED_CODIGO )
		SED->( msSeek( xFilial("SED") + FK2->FK2_NATURE) )
	endIf

	if cAliasRec == 'FK5'
	
		if xFilial("SA6") + FK5->( FK5_BANCO + FK5_AGENCI + FK5_CONTA ) <> SA6->( A6_FILIAL + A6_COD + A6_AGENCIA + A6_NUMCON )
			SA6->( msSeek( xFilial("SA6") + FK5->( FK5_BANCO + FK5_AGENCI + FK5_CONTA ) ) )
		endIf
			
	elseIf cAliasRec == 'SEF'
		
		if xFilial("SA6") + SEF->( EF_BANCO + EF_AGENCIA + EF_CONTA ) <> SA6->( A6_FILIAL + A6_COD + A6_AGENCIA + A6_NUMCON )
			SA6->( msSeek( xFilial("SA6") + SEF->( EF_BANCO + EF_AGENCIA + EF_CONTA ) ) )
		endIf
		
	endIf		
	
endIf

if existBlock("PLSCTBP2")
	execBlock("PLSCTBP2",.F.,.F.)
endIf

restarea(aArea)

return 