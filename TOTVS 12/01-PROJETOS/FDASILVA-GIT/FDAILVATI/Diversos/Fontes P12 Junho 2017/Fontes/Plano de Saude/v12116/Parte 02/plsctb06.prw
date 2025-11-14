#INCLUDE 'PROTHEUS.CH'
#INCLUDE "PLSCTB06.CH" 

#DEFINE CHAVEPEG	 	1
#DEFINE QTD_REGISTROS	2
#DEFINE VAR_STATUS		3     
#DEFINE OK		 		"OK"
#DEFINE ERRO		 	"ERRO"

#define DIGITACAO 	"1"
#define CONFERENC 	"2"
#define PRONTA 		"3"
#define FATURADA 	"4"

#define G_CONSULTA  "01"
#define G_SADT_ODON "02"
#define G_SOL_INTER "03"
#define G_REEMBOLSO "04"
#define G_RES_INTER "05"
#define G_HONORARIO "06"
#define G_ANEX_QUIM "07"
#define G_ANEX_RADI "07"
#define G_ANEX_OPME "09"
#define G_REC_GLOSA "10"
#define G_PROR_INTE "11"
                                                                                                  
static lFwCodFil := findFunction("FWCodFil")
static nHorInI   := 0 
static __aMatLOG := {}

/*/{Protheus.doc} PLSCTB06 
Contabilizacao de Guias

@author  PLS TEAM
@version P12
@since   15.11.05
/*/
function PLSCTB06()
local nOpca 	:= 0
local nI		:= 0
local cPerg 	:= "PLSCTB    "
local aSays 	:= {}
local aButtons 	:= {}
local aRecnoSM0 := {}
local lOpen 	:= .f. 
local lVeriFil  := .f. 
local lRet		:= .f.
local lRetAux	:= .f.

private cCadastro 	:= STR0001 //"Contabilização Off-line De Guias"
 
criaSX1(cPerg)

if !pergunte(cPerg, .t. )
	return
endIf

lVeriFil := (MV_PAR08 == 1)

aadd(aSays,STR0002) //"Este programa tem como objectivo criar os movimentos contabilísticos off-line das"
aadd(aSays,STR0003)//"Guias movidas, de forma independente dos títulos criados." ##"guias lancadas, de forma independente dos titulos gerados."

aadd(aButtons,{5, .t. ,{|| pergunte(cPerg, .t.  ) }})
aadd(aButtons,{1, .t. ,{|| nOpca:= 1, if( conaOk(), fechaBatch(), nOpca:=0 ) }})
aadd(aButtons,{2, .t. ,{|| fechaBatch() }})

formBatch(cCadastro,aSays,aButtons)

if nOpca == 1

    //foi necessario acresentar o xFilial do bd7 aqui pois caso a tabela seja compartilhada e o cidadao
    //por alguma razao esqueceu e deixou o parametro igual a sim, o sistema vai executar a query no BD7
    //n vezes iguais, sendo n o numero de filiais o que é um erro... 
    
    if lVeriFil .and. !empty(xFilial('BD7'))
    
        processa( {|| updEmp(aRecnoSM0,lOpen)  }, STR0006 ,STR0005, .f.) // "Aguarde"## "Processando preparação dos arquivos",
        
        if !(empty(aRecnoSM0))
        
            cFilBkp := cFilAnt
            
            for nI := 1 to  len(aRecnoSM0) step 1
            
                if aRecnoSM0[nI,1]

                    dbSelectArea("SM0")
                    dbGotop()
                    msGoTo(aRecnoSM0[nI,9])

                    cFilAnt := iIf(lFwCodFil,iIf(findFunction("FWCODFIL"),fwCodFil(),SM0->M0_CODFIL),SM0->M0_CODFIL)

                    processa( {|lEnd| lRetAux := PLSCTB06PROC() }, STR0006, STR0007 + SM0->M0_CODFIL + "/" + SM0->M0_FILIAL, .f.) //"Aguarde" ##"Gerando Contabilizacao Guias - "
                    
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
        
        processa( {|lEnd| lRet := PLSCTB06PROC() }, STR0006, STR0010) //"Aguarde" ##"Gerando Contabilizacao Guias"
			
    endIf
    
    if (lRet)
		aviso(STR0008,STR0011 + chr(13) + STR0012,{"Ok"})//"Atenção" ##"Movimento gerado!" ## "Para conferir, acesse o modulo contábil."
	else
		aviso(STR0008,STR0013,{"Ok"}) //"Atenção" ## "Nenhum registro encontrado para os parâmetros informados!"
	endIf
    
endIf

return 

/*/{Protheus.doc} PlsCtb06Proc 
Contabilizacao de Guias

@author  PLS TEAM
@version P12
@since   15.11.05
/*/
static function PLSCTB06PROC()
local aArea 		:= getArea()
local nX			:= 0
local nI			:= 0
local nTotReg		:= 0
local nNumProc 		:= iIf(MV_PAR09 == 1, getNewPar("MV_CBD7THR", 0 ), 0 )                             
local cChave 		:= " BD7_FILIAL + BD7_CODOPE + BD7_CODLDP + BD7_CODPEG + BD7_NUMERO + BD7_ORIMOV + BD7_SEQUEN "
local cMsg 			:= ""
local cChavePEG		:= ""
local cTabMult		:= ""
local cSqlMThread	:= ""
local cRaizNome		:= "CTBPLSPROC"
local lAglut 		:= (MV_PAR01 == 1) 
local lRet			:= .f.
local aProcs 		:= {}
local aProcPen		:= {}
local aPadrao 		:= { {"9CN", .f. }, { "9CT", .f. } }

aEval(aPadrao,{|x| x[2] := verPadrao(x[1])})

for nX := 1 to  len(aPadrao) step 1

    if !aPadrao[nX,2]
        
        cMsg += aPadrao[nX,1]
        
        if nX <> len(aPadrao)
        	cMsg += ','
        endIf
    endIf
    
next

if !empty(cMsg)
    aviso(STR0008,STR0014 + cMsg,{"OK"}) //"Atenção" ##"Para contabilizar as guias é necessário criar seguintes Lançamentos Padronizados: "
    return 
endIf

//Monta o arquivo de trabalho
cTabMult := CTBGrvBD7(cChave, @cSqlMThread)

if !empty(cTabMult) .and. (cTabMult)->(!eof())

	lRet := .t.
	
	(cTabMult)->(dbEval({|| nTotReg++ }))
	(cTabMult)->(dbGotop())

	if nNumProc > 15
		nNumProc := 15
	endIf
	
	// MultiThread
	if nNumProc > 1
	 	
		aProcs := CTBMThread(cTabMult,cRaizNome)

	 	if select(cTabMult) > 0
			(cTabMult)->(dbCloseArea())
		endIf

		//Inicializa as Threads Transação controlada nas Threads
		for nX := 1 to len(aProcs)
			
			if proLimTh(aProcPen, nNumProc, aProcs[nX,VAR_STATUS])
				
				startJob("jobCTBMThread", getEnvServer(), .f., cEmpAnt, cFilAnt, aProcs[nX,VAR_STATUS], aProcs[nX,CHAVEPEG], cSqlMThread, lAglut, aProcs[nX,QTD_REGISTROS])
				
			endIf
					
		next nX

		sleep(3000)

		lRet := CTBMonitor(aProcs)
		
	else
	
		lRet := ctbProcBD7(cTabMult, lAglut, nTotReg)

		if select(cTabMult) > 0
			(cTabMult)->(dbCloseArea())
		endIf
		
	endIf
	
endIf

restArea(aArea)

return lRet

/*/{Protheus.doc} CTBGrvBD7 
Seleciona registro para processar a contabilidade 

@author  PLS TEAM
@version P12
@since   15.11.05
/*/
static function CTBGrvBD7(cChave, cSqlMThread)
local aArea			:= getArea()
local nX			:= 0
local cClaRda 		:= ""
local cVarRda		:= ""
local cCodOpe		:= ""
local cTab			:= FINnextAlias()
local cSql			:= ""
local cMesPag		:= ""
local cAnoPag		:= ""
local cRdaInI		:= ""
local cRdaFim		:= ""
local lVeriFil		:= .f.
local lObrPTO 		:= PLSOBRPRDA()
local aStruSQL		:= {}
local lBD7_DTDIGI 	:= BD7->(fieldPos("BD7_DTDIGI")) > 0
default cSqlMThread	:= ''

cCodOpe := MV_PAR02
cMesPag := MV_PAR03
cAnoPag := MV_PAR04
cRdaInI := MV_PAR05
cRdaFim := MV_PAR06  
cClaRda := MV_PAR07
lVeriFil:= iIf( ( BD7->(fieldPos("BD7_MSFIL")) > 0) .and. (BD7->(fieldPos("BD7_MSEMP")) > 0),(MV_PAR08 == 1),.f.)

incProc(STR0015) //"Aguarde, preparando dados..."
processMessage()

if empty(cSqlMThread)

	if lBD7_DTDIGI
		cSql 	:= " SELECT BD7_FILIAL, BD7_DTDIGI, BD7_DTPRO, BD7_CODOPE, BD7_CODLDP, BD7_CODPEG, BD7_NUMERO, "
	else
		cSql 	:= " SELECT BD7_FILIAL, BD7_DTPRO, BD7_CODOPE, BD7_CODLDP, BD7_CODPEG, BD7_NUMERO, "
	endIf	
	
	cSql 	+= "        BD7_ORIMOV, BD7_TIPGUI, BD7_SEQUEN, BD7_CODRDA, BD7_CODUNM, BD7_NLANC,  BD7_CODLOC, "
	cSql 	+= "        BD7.R_E_C_N_O_ BD7Recno, ' ' CTBFLAG, BD7.R_E_C_N_O_ BD7Recno "
	     
	if lVeriFil 
	    cSql += " ,BD7_MSEMP,  BD7_MSFIL "
	endIf
	
	cSql += " FROM " + PLSSQLNAME("BD7")+ " BD7 "
	
	if !empty(cClaRda)
	    cSql += ", " + PLSSQLNAME("BAU") + " BAU "
	endIf
	
	cSql += " WHERE BD7_FILIAL = '" + xFilial("BD7") + "' "
	cSql += "   AND BD7_CODOPE = '" + cCodOpe + "' "
	
	if !empty(cAnoPag) .and. !empty(cMesPag)
		cSql += " AND BD7_ANOPAG =  '" + cAnoPag + "' "
		cSql += " AND BD7_MESPAG =  '" + cMesPag + "' "
	endIf
	
	cSql += " AND BD7_SITUAC <> '2' " // 1 - Ativo / 2 - Cancelado / 3 - Bloqueado
	
	// 1 - Digitacao / 2 - Conferencia / 3 - Pronta / 4 - Faturada
	
	cSql += " AND ( BD7_LAPRO = '" + space( tamSX3("BD7_LAPRO")[1] )+ "' "
	cSql += "  OR BD7_FASE IN ('3','4') AND BD7_LA = '" + space( tamSX3("BD7_LA")[1] ) + "' ) "
	
	if !empty(cRdaIni)
		cSql += " AND BD7_CODRDA >= '" + cRdaInI + "' "
	endIf
	
	if !empty(cRdaFim)
		cSql += " AND BD7_CODRDA <= '" + cRdaFim + "' "
	endIf
	
	if lObrPTO
	    cSql += " AND ( BD7_CODLDP <> '" + PLSRETLDP(9) + "' ) "
	endIf
	
	if lVeriFil
	    cSql += " AND BD7.BD7_MSEMP = '" + cEmpAnt + "' "
	    cSql += " AND BD7.BD7_MSFIL = '" + cFilAnt + "' "
	endIf     
	
	cSql += " AND BD7.D_E_L_E_T_ = ' ' "
	
	if !empty(cClaRda)
	
		cVarRda := strTran(allTrim(cClaRda),",","','") 
		
		cSql += " AND BAU_FILIAL = '" + xFilial('BAU') + "' " 
		cSql += " AND BAU_CODIGO = BD7_CODRDA "
		cSql += " AND BAU_TIPPRE IN ('" + allTrim(cVarRda) + "') "
		cSql += " AND BAU.D_E_L_E_T_ = ' ' "
	endIf
	
	cSql += " ORDER BY " + sqlOrder(cChave)
	
	//ponto de entrada para alteracao de query
	if existBlock("PLSCT06PRC")
	    cSql := execBlock("PLSCT06PRC", .f. , .f. ,{cSql})
	endIf

	cSqlMThread := cSql

//retorna query para multThread
else
	cSql := cSqlMThread 
endIf	 

cSql := changeQuery(cSql)

dbUseArea(.t., "TOPCONN", tcGenQry(,,cSql), cTab, .f., .t.)

aStruSQL := (cTab)->( dbStruct() )

for nX := 1 to len(aStruSQL)

	if aStruSQL[nX][2] <> "C"
		tcSetField(cTab ,aStruSQL[nX][1],aStruSQL[nX][2],aStruSQL[nX][3],aStruSQL[nX][4])
	endIf
	
next nX

(cTab)->(dbGotop())

restarea(aArea)

return(cTab)

/*/{Protheus.doc} CtbProcBD7 

@author  PLS TEAM
@version P12
@since   15.11.05
/*/
static function ctbProcBD7(cTabMult, lAglut, nTotReg) 
local aArea 		:= getArea()
local aAreaBD7		:= {}
local nHdlPrv 		:= 0
local nTotLanc		:= 0
local nValAux		:= 0
local nI			:= 0
local cArquivo 		:= ""
local cAliasCAB		:= ""
local cChaveCAB 	:= ""
local cChaveBD6 	:= ""
local cChaveBD7 	:= ""
local cAuxMatric	:= ""
local cAuxRda		:= ""
local aPadrao 		:= { {"9CN", .f. }, { "9CT", .f. } }
local aFlagBD7 		:= {}
local aDadRDA 		:= {}
local lCabecalho	:= .f.
local lMostraLC 	:= .f.
local lRet			:= .f.
local lFaseDIGI		:= .f.
local lFaseCUS		:= .f.
local dDtLote		:= ctod('')
local dDataCTB 		:= dDataBase

local lBD7_DTCTBF 	:= BD7->(fieldPos("BD7_DTCTBF")) > 0
local lBD7_DTDIGI 	:= BD7->(fieldPos("BD7_DTDIGI")) > 0

private lanceiCTB 	:= .f.
private cLote 		:= space(6)

procRegua(nTotReg)

//posiciona lote CTB                                           
loteCont("PLS")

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
SA2->(dbSetOrder(1)) //A2_FILIAL+A2_COD+A2_LOJA

dbSelectArea( cTabMult )   
(cTabMult)->(dbGotop())

aEval( aPadrao,{ |x| x[2] := verPadrao(x[1]) } )

while !(cTabMult)->(eof())

	//posiciona no cabacalho da guia
	if cChaveCAB <> (cTabMult)->(BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO)
    	
        cChaveCAB := (cTabMult)->(BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO)
       	cAliasCAB := PlRetAlias((cTabMult)->BD7_CODOPE,(cTabMult)->BD7_TIPGUI)
       	  
		dbSelectArea(cAliasCAB)
        (cAliasCAB)->(msSeek( xFilial(cAliasCAB) + cChaveCAB ))

        cMatricUsr 	:= &(cAliasCab+"->"+cAliasCab+"_OPEUSR") + &(cAliasCab+"->"+cAliasCab+"_CODEMP") + &(cAliasCab+"->"+cAliasCab+"_MATRIC") + &(cAliasCab+"->"+cAliasCab+"_TIPREG") + &(cAliasCab+"->"+cAliasCab+"_DIGITO")

   		if cAuxMatric != cMatricUsr	
	    	cAuxMatric	:= cMatricUsr
			aDadUsr		:= PLSDADUSR(cMatricUsr,'1',.t.,dDataCTB)
		else
			aDadUsr := PLSGETUSR()
		endIf

		if cAuxRda != &(cAliasCab+"->"+cAliasCab+"_CODRDA")
		   	
	   		cAuxRda := &(cAliasCab+"->"+cAliasCab+"_CODRDA")
		    aDadRDA := PLSDADRDA(plsIntPad(),cAuxRda,'1',&(cAliasCab+"->"+cAliasCab+"_DATPRO"),&(cAliasCab+"->"+cAliasCab+"_CODLOC"))  
	    	
	    else
	    	aDadRDA := PLSGETRDA()	
	    endIf
	    
		//Posiciona nas tabelas: BAU, BAG, BHU, SA2, BA1, BA3, BG9, BT5 e BQC  
		fPosTabCab( (cTabMult)->(BD7_CODRDA), &(cAliasCab+"->"+cAliasCab+"_OPEUSR"), &(cAliasCab+"->"+cAliasCab+"_CODEMP"), &(cAliasCab+"->"+cAliasCab+"_MATRIC"), &(cAliasCab+"->"+cAliasCab+"_TIPREG"), &(cAliasCab+"->"+cAliasCab+"_DIGITO") )
    endIf
    
	//quebra o movimento por peg, guia    
    cChaveBD7 := (cTabMult)->(BD7_FILIAL + BD7_CODOPE + BD7_CODLDP + BD7_CODPEG + BD7_NUMERO)
    cCondic   := cTabMult + "->(BD7_FILIAL + BD7_CODOPE + BD7_CODLDP + BD7_CODPEG + BD7_NUMERO)"

	incProc( STR0016 + (cTabMult)->(BD7_CODRDA) + STR0017 + (cTabMult)->(BD7_CODOPE) + "." +(cTabMult)->(BD7_CODLDP) + "." + (cTabMult)->(BD7_CODPEG) + "." + (cTabMult)->(BD7_NUMERO) + "]" ) //"Rda [" ## "] Guia ["
	processMessage()
	
    while !(cTabMult)->(eof()) .and. &(cCondic) == cChaveBD7   
    
		BD7->( msGoTo( (cTabMult)->BD7Recno ) )
		
		//posiciona no item da guia
	    if xFilial("BD6") + cChaveBD6 <> BD7->(BD7_FILIAL+BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_SEQUEN)
	
		    cChaveBD6 := xFilial("BD6") + BD7->(+BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_SEQUEN)
	
		    if !BD6->( msSeek( cChaveBD6 ) )
		    	coNout(STR0018) //'Erro de integridade entre BD6 e BD7'
		    	return(.f.)
		    endIf
		
			//verifica a fase
			lFaseCUS := ( BD6->BD6_FASE $ (PRONTA + '|' + FATURADA) )
			lFaseDIGI:= ( BD6->BD6_FASE == DIGITACAO )
			
		endIf    
		
		//guarda os recnos do BD7
		PLSMONFLAG( @aFlagBD7 )
		
		//provisao 9CN
		if aPadrao[1,2] .and. empty(BD7->BD7_LAPRO)

			//Posiciona nas tabelas: BAU, BAG, BHU e SA2
			fPosTabComp( BD7->BD7_OPEUSR, BD7->BD7_CODRDA )
	    	
	        if lFaseDIGI .and. BD6->BD6_VLRAPR > 0 .and. BD7->BD7_VLRAPR == 0 .and. empty(BD7->BD7_SEQIMP)
	        	PLVLDISAPR(cAliasCAB,aDadUsr,aDadRda)
	        endIf
	        
	        //para garantir que a area aberta sera o BD7 
			if alias() <> 'BD7'
				dbSelectArea('BD7')
			endIf
			
			if !lCabecalho
            	PLSCTBCABEC(@nHdlPrv, @cArquivo, .f., @lCabecalho)
            endIf	
        
			//data do lote
			dDtLote := iIf(lBD7_DTDIGI, BD7->BD7_DTDIGI, dDataBase)

    		nValAux := detProva( nHdlPrv, aPadrao[1,1], "PLSCTB06", cLote,,,,,,,, , retArrCTL(aPadrao[1,1]) )
			nTotLanc += nValAux
			
			if nValAux > 0
				PLSMONFLAG( @aFlagBD7, aPadrao[1,1], .t. )
			endIf
    		
    		if empty(cArquivo)
				cArquivo := getHFile()
			endIf
    		
		endIf
		
    	if nTotLanc > 0
    		lRet := .t.
    	endIf
    		
    (cTabMult)->(dbSkip())
    endDo
    
    //mudou a chave finaliza os lancamentos
	if lCabecalho .and. nTotLanc > 0 
		
		lanceiCTB := ( len(aFlagBD7) > 0 )
        
        PLSCTBINCL(@cArquivo, @nHdlPrv, cLote, @nTotLanc, @lCabecalho, @aFlagBD7, dDtLote, lMostraLC, lAglut, aPadrao[1,1])
        
	endIf	 
	
	//custo 9CT
	if lFaseCUS .and. aPadrao[2,2] 
		
		aAreaBD7 := BD7->(getArea())
		
		for nI := 1 to len(aFlagBD7)
	
			BD7->( msGoTo(aFlagBD7[nI,1]) )	
			
			if empty(BD7->BD7_LA)
			
				//Posiciona nas tabelas: BAU, BAG, BHU e SA2
				fPosTabComp( BD7->BD7_OPEUSR, BD7->BD7_CODRDA )

				//para garantir que a area aberta sera o BD7 
				if alias() <> 'BD7'
					dbSelectArea('BD7')
				endIf
			
				if !lCabecalho
            		PLSCTBCABEC(@nHdlPrv, @cArquivo, .f., @lCabecalho)
            	endIf	
            	
				//data do lote
				dDtLote := iIf(lBD7_DTCTBF, BD7->BD7_DTCTBF, dDataBase)
    			
    			nValAux := detProva( nHdlPrv, aPadrao[2,1], "PLSCTB06", cLote,,,,,,,, , retArrCTL(aPadrao[2,1]) )
	    		nTotLanc += nValAux
	    		
	    		if nValAux > 0
					PLSMONFLAG( @aFlagBD7, aPadrao[2,1], .t. )
				endIf
				
	    		if empty(cArquivo)
					cArquivo := getHFile()
				endIf
				
				if nTotLanc > 0
					lRet := .t.
				endIf
			
			endIf
									
		next
			
		 //mudou a chave finaliza os lancamentos
		if lCabecalho .and. nTotLanc > 0 
			
			lanceiCTB := ( len(aFlagBD7) > 0 )
	    	
	        PLSCTBINCL(@cArquivo, @nHdlPrv, cLote, @nTotLanc, @lCabecalho, @aFlagBD7, dDtLote, lMostraLC, lAglut, aPadrao[2,1])
			    
		endIf
		
		BD7->(restArea(aAreaBD7))
			
	endIf  
	
	//Atualiza flag
	PLATUFLAG(@aFlagBD7)
endDo

restarea(aArea)

return(lRet)

/*/{Protheus.doc} PLSCTBCABEC 

@author  PLS TEAM
@version P12
@since   15.11.05
/*/
static function PLSCTBCABEC(nHdlPrv,cArquivo,lCriar,lCabecalho)
local aArea := getArea()

lCriar 		:= iIf(lCriar == nil, .f. ,lCriar)
nHdlPrv 	:= headProva( cLote, "PLSCTB06", substr(cUsuario,7,6), @cArquivo, lCriar )
lCabecalho 	:= .t. 

restarea(aArea)

return 

/*/{Protheus.doc} PLSCTBINCL 

@author  PLS TEAM
@version P12
@since   15.11.05
/*/
function PLSCTBINCL(cArquivo, nHdlPrv, cLote, nTotal, lCabecalho, aFlagBD7, dDtLote, lMostraLC, lAglut, cLP)
local aArea := getArea()
local nI	:= 0

dDtLote := iIf(dDtLote == nil,dDataBase,dDtLote)

if nHdlPrv > 0
	
    rodaProva(nHdlPrv, nTotal)

    CA100INCL(cArquivo, nHdlPrv, 3, cLote, lMostraLC, lAglut,, dDtLote)

	for nI := 1 to len(aFlagBD7)
		
		if aFlagBD7[nI,2,1] == cLP .and. aFlagBD7[nI,2,5]
			aFlagBD7[nI,2,2] := "S"
			aFlagBD7[nI,2,3] := dDtLote
			aFlagBD7[nI,2,4] := CT2->(dtos(CT2_DATA) + CT2_LOTE + CT2_SBLOTE + CT2_DOC)
		endIf	

		if aFlagBD7[nI,3,1] == cLP .and. aFlagBD7[nI,3,5]
			aFlagBD7[nI,3,2] := "S"
			aFlagBD7[nI,3,3] := dDtLote
			aFlagBD7[nI,3,4] := CT2->(dtos(CT2_DATA) + CT2_LOTE + CT2_SBLOTE + CT2_DOC)
		endIf
					
	next
	
    lCabecalho 	:= .f.
    cArquivo	:= "" 
    nHdlPrv 	:= 0
    nTotal 		:= 0
    
endIf

restarea(aArea)

return 

/*/{Protheus.doc} PLSMONFLAG 
guarda recnos posicionados para monta aflag
@author  PLS TEAM
@version P12
@since   15.11.05
/*/
function PLSMONFLAG(aRec, cLP, lProc)
local nCol		:= 0
default lProc 	:= .f.
default cLP		:= ''
   
if empty(cLP)   

	if aScan(aRec,{ |x| x[1] == BD7->(recno()) } ) == 0
		 aadd(aRec, { BD7->( recno() ), { '9CN', '', stod(""), "", lProc } , { '9CT', '', stod(""), "", lProc } } )
	endIf
	
elseIf lProc

	nCol := iIf(cLP == '9CN',2,3)
	
	if ( nPos := aScan( aRec,{ |x| x[1] == BD7->(recno()) } ) ) > 0
		 aRec[nPos, nCol, 5] := lProc
	endIf

endIf	

return()

/*/{Protheus.doc} PLATUFLAG 
atualiza flag BD7
@author  PLS TEAM
@version P12
@since   15.11.05
/*/
function PLATUFLAG(aFlagBD7)
local aAreaBD7 		:= BD7->(getArea())
local nI			:= 0
local lBD7_DTPRO	:= BD7->(fieldPos('BD7_DTPRO')) > 0
local lBD7_CHVPRO	:= BD7->(fieldPos('BD7_CHVPRO')) > 0
local lBD7_DTLA		:= BD7->(fieldPos('BD7_DTLA')) > 0
local lBD7_CHVLA	:= BD7->(fieldPos('BD7_CHVLA')) > 0

//coloca a chave de licacao com BD7 x CT2
if lBD7_DTLA .and.  lBD7_CHVLA .and. lBD7_DTPRO .and. lBD7_CHVPRO

	for nI := 1 to len(aFlagBD7)
	
		BD7->( msGoTo(aFlagBD7[nI,1]) )
			
		BD7->(recLock("BD7",.f.))

			if aFlagBD7[nI,2,1] == '9CN' .and. !empty(aFlagBD7[nI,2,2]) .and. empty(BD7->BD7_LAPRO)
		    	BD7->BD7_LAPRO  := aFlagBD7[nI,2,2]
				BD7->BD7_DTPRO  := aFlagBD7[nI,2,3]
				BD7->BD7_CHVPRO	:= aFlagBD7[nI,2,4]
			endIf
		
			if aFlagBD7[nI,3,1] == '9CT' .and. !empty(aFlagBD7[nI,3,2]) .and. empty(BD7->BD7_LA)    
		    	BD7->BD7_LA  	:= aFlagBD7[nI,3,2]
				BD7->BD7_DTLA  	:= aFlagBD7[nI,3,3]
				BD7->BD7_CHVLA	:= aFlagBD7[nI,3,4]
			endIf	
			
		BD7->(msUnLock())
		
	next
	
	BD7->(restarea(aAreaBD7))	
	
endIf		

aFlagBD7 := {}

return

/*/{Protheus.doc} RetArrCTL 
Rotina responsável por retornar o array com o alias e
recno presentes na CTL vinculados com o lançamento padrão

@author  PLS TEAM
@version P12
@since   15.11.05
/*/
function RetArrCTL(cLctoPadrao)
local aArea 	 := getArea()
local aTabRecOri := {}
local cAliasCTL	 := ''

CTL->(dbSetOrder(1))
 
if CTL->(msSeek(xFilial("CTL")+cLctoPadrao))
 
   	cAliasCTL := CTL->CTL_ALIAS
    
	aadd(aTabRecOri,cAliasCTL)
   	aadd(aTabRecOri,&(cAliasCTL + "->(recno())"))
    	
endIf	

restarea(aArea)

return aTabRecOri

/*/{Protheus.doc} fPosTabCab 

@author  PLS TEAM
@version P12
@since   15.11.05
/*/
static function fPosTabCab(cCodRda,cOpeUsr,cCodEmp,cMatric,cTipReg,cDigito)
local aArea := getArea()

if BAU->(BAU_FILIAL+BAU_CODIGO) <> xFilial("BAU")+cCodRda
    BAU->(msSeek(xFilial("BAU")+cCodRda))
endIf

//Posiciona BAG-Cadastro Classes da RDA                               
if BAG->(BAG_FILIAL+BAG_CODIGO) <> xFilial("BAG")+BAU->BAU_TIPPRE
    BAG->(msSeek(xFilial("BAG")+BAU->BAU_TIPPRE))
endIf

//Posiciona SA2-Cadastro de Fornecedores                              
if SA2->(A2_FILIAL+A2_COD+A2_LOJA) <> xFilial("SA2")+BAU->(BAU_CODSA2+BAU_LOJSA2)
    SA2->(msSeek(xFilial("SA2")+BAU->(BAU_CODSA2+BAU_LOJSA2)))
endIf

//Posiciona BHU-Cadastro Parametros Contabilidade da RDA (RDA Cadastro / Complemento / Parametros Contabilidade) 
//Cod Lan 101 - Producao Medica                                     
if BHU->(BHU_FILIAL+BHU_CODIGO+BHU_CODINT+BHU_CODOCO) <> xFilial("BHU")+cCodRda+cOpeUsr+"101"
    BHU->(msSeek(xFilial("BHU")+cCodRda+cOpeUsr+"101"))
endIf

//Posiciona BA1 - Usuarios                                            
if BA1->(BA1_FILIAL+BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPREG+BA1_DIGITO) <> xFilial("BA1")+cOpeUsr+cCodEmp+cMatric+cTipReg+cDigito
    BA1->(msSeek(xFilial("BA1")+cOpeUsr+cCodEmp+cMatric+cTipReg+cDigito))
endIf

//Posiciona BA3 - Familias                                            
if BA3->(BA3_FILIAL+BA3_CODINT+BA3_CODEMP+BA3_MATRIC+BA3_CONEMP+BA3_VERCON+BA3_SUBCON+BA3_VERSUB) <> xFilial("BA3")+cOpeUsr+BA1->(BA1_CODEMP+BA1_MATRIC+BA1_CONEMP+BA1_VERCON+BA1_SUBCON+BA1_VERSUB)
    if BA3->(msSeek(xFilial("BA3")+cOpeUsr+BA1->(BA1_CODEMP+BA1_MATRIC+BA1_CONEMP+BA1_VERCON+BA1_SUBCON+BA1_VERSUB)))

		//Posiciona BG9 - Grupo/Empresa                                       
        if BG9->(BG9_FILIAL+BG9_CODINT+BG9_CODIGO+BG9_TIPO)<>xFilial("BG9")+cOpeUsr+BA3->(BA3_CODEMP+BA3_TIPOUS)
            BG9->(msSeek(xFilial("BG9")+cOpeUsr+BA3->(BA3_CODEMP+BA3_TIPOUS)))
        endIf
		
		//Posiciona BT5 - Contrato                                            
        if BT5->(BT5_FILIAL+BT5_CODINT+BT5_CODIGO+BT5_NUMCON+BT5_VERSAO)<>xFilial("BT5")+cOpeUsr+BA1->(BA1_CODEMP+BA1_CONEMP+BA1_VERCON)
            BT5->(msSeek(xFilial("BT5")+cOpeUsr+BA1->(BA1_CODEMP+BA1_CONEMP+BA1_VERCON)))
        endIf

		//Posiciona BQC - Sub-Contrato                                        
		//BQC_CODIGO eh composto por COD OPER + COD EMPR                      
        if BQC->(BQC_FILIAL+BQC_CODIGO+BQC_NUMCON+BQC_VERCON+BQC_SUBCON+BQC_VERSUB)<>xFilial("BQC")+cOpeUsr+BA1->(BA1_CODEMP+BA1_CONEMP+BA1_VERCON+BA1_SUBCON+BA1_VERSUB)
            BQC->(msSeek(xFilial("BQC")+cOpeUsr+BA1->(BA1_CODEMP+BA1_CONEMP+BA1_VERCON+BA1_SUBCON+BA1_VERSUB)))
        endIf
    endIf
endIf

// Posiciona BI3-Produto Saude                                     
if BI3->(BI3_FILIAL+BI3_CODINT+BI3_CODIGO) <> xFilial("BI3")+BD6->(BD6_OPEUSR+BD6_CODPLA)
    BI3->(msSeek(xFilial("BI3")+BD6->(BD6_OPEUSR+BD6_CODPLA)))
endIf

// Posiciona BT6-Contrato x Produto                                
if BA3->BA3_TIPOUS == "2" // Contrato Pessoa Juridica
    if BT6->(BT6_FILIAL+BT6_CODINT+BT6_CODIGO+BT6_NUMCON+BT6_VERCON+BT6_SUBCON+BT6_VERSUB+BT6_CODPRO)<>xFilial("BT6")+BA3->(BA3_CODINT+BA3_CODEMP+BA3_CONEMP+BA3_VERCON+BA3_SUBCON+BA3_VERSUB)+BD6->BD6_CODPLA
        BT6->(msSeek(xFilial("BT6")+BA3->(BA3_CODINT+BA3_CODEMP+BA3_CONEMP+BA3_VERCON+BA3_SUBCON+BA3_VERSUB)+BD6->BD6_CODPLA))
    endIf
endIf

restarea(aArea)

return 

/*/{Protheus.doc} fPosTabComp 

@author  PLS TEAM
@version P12
@since   15.11.05
/*/
static function fPosTabComp(cOpeUsr, cCodRda)
local aArea := getArea()

// Posiciona BAU-Cadastro RDA                                          
if BAU->(BAU_FILIAL+BAU_CODIGO) <> xFilial("BAU")+cCodRda
    BAU->(msSeek(xFilial("BAU") + cCodRda ))
endIf

// Posiciona BAG-Cadastro Classes da RDA                               
if BAG->(BAG_FILIAL+BAG_CODIGO) <> xFilial("BAG")+BAU->BAU_TIPPRE
    BAG->(msSeek(xFilial("BAG") + BAU->BAU_TIPPRE))
endIf

// Posiciona SA2-Cadastro de Fornecedores                              
if SA2->(A2_FILIAL+A2_COD+A2_LOJA) <> xFilial("SA2")+BAU->(BAU_CODSA2+BAU_LOJSA2)
    SA2->(msSeek(xFilial("SA2") + BAU->(BAU_CODSA2+BAU_LOJSA2)))
endIf

// Posiciona BHU-Cadastro Parametros Contabilidade da RDA (RDA Cadastro / Complemento / Parametros Contabilidade)              
// Cod Lan 101 - Producao Medica                                       
if BHU->(BHU_FILIAL+BHU_CODIGO+BHU_CODINT+BHU_CODOCO) <> xFilial("BHU") + cCodRda + cOpeUsr + "101"
    BHU->(msSeek(xFilial("BHU") + cCodRda + cOpeUsr + "101"))
endIf

restarea(aArea)

return 

/*/{Protheus.doc} updEmp 

@author  PLS TEAM
@version P12
@since   15.11.05
/*/
static function updEmp(aRecnoSM0)
local aArea 	:= getArea()
local oDlg 		:= nil
local cTitulo 	:= STR0019 //"Escolha a(s) Empresa(s) que será(ão) Atualizada(s)"
local LMARK 	:= .f. 
local OOK 		:= loadBitMap(getResources(),"CHECKED")
local ONO 		:= loadBitMap(getResources(),"UNCHECKED")
local oChk 		:= nil
local nI 		:= 0
local aRecSM0 	:= {}

private lChk 	:=  .f. 
private oLbx 	:= nil

dbSelectArea("SM0")
dbGotop()

aRecSM0 := FWLOADSM0()

for nI := 1 to  len(aRecSM0) step 1
    if aRecSM0[NI,1] == cEmpAnt
        aadd(aRecnoSM0,{LMARK,aRecSM0[NI,1],aRecSM0[NI,6],aRecSM0[NI,2],aRecSM0[NI,3],aRecSM0[NI,4],aRecSM0[NI,5],aRecSM0[NI,7],aRecSM0[NI,12]})
    endIf
next

if  len(aRecnoSM0) == 0
    aviso(cTitulo,STR0020,{"Ok"}) //"Nao existe bancos a consultar"
    return 
endIf

oDlg := msDialog():new(0,0,240,700,cTitulo,,, .f. ,,,,,, .t. ,,, .f. )

oLbx := tWBrowse():new(10,10,430,95,,{" ",STR0021,STR0022,STR0023,STR0024,STR0025,STR0026,STR0022,"recno"},,oDlg,,,,,{|NROW,NCOL,NFLAGS|(aRecnoSM0[oLbx:NAT,1]:=!aRecnoSM0[oLbx:NAT,1],oLbx:REFRESH())},,,,,,, .f. ,, .t. ,, .f.)//"Grupo Emp","Descricao","Codigo","Empresa","Unidade","Filial","Descricao","recno" 

oLbx:setArray(aRecnoSM0)
oLbx:bLine 	:= {|| {iIf(aRecnoSM0[oLbx:NAT,1],OOK,ONO), aRecnoSM0[oLbx:NAT,2], aRecnoSM0[oLbx:NAT,3], aRecnoSM0[oLbx:NAT,4], aRecnoSM0[oLbx:NAT,5], aRecnoSM0[oLbx:NAT,6], aRecnoSM0[oLbx:NAT,7], aRecnoSM0[oLbx:NAT,8], allTrim(STR(aRecnoSM0[oLbx:NAT,9]))}}
oChk 		:= tCheckBox():new(110,10,STR0027,{ | U | if( PCOUNT() == 0, lChk, lChk := U ) },oDlg,60,7,,{|| (aEval(aRecnoSM0,{|X|X[1]:=lChk}),oLbx:REFRESH())},,,,, .f. , .t. ,, .f.) //"Marca/Desmarca"

pixel := sButton():new(107,213,1,{||  oDlg:END()},oDlg, .t.)
oDlg:activate(oDlg:blClicked,oDlg:bMoved,oDlg:bPainted, .t. ,,,,oDlg:brClicked)

restarea(aArea)

return        

/*/{Protheus.doc} PLVLDISAPR
Distribui valor apresentado do bd6 no bd7
@author  PLS TEAM
@version P12
@since   27.10.16
/*/
function PLVLDISAPR(cAliasCAB,aDadUsr,aDadRda)
local aArea			:= getArea()       
local aAreaBD6 		:= BD6->(getArea())
local aAreaBD7 		:= BD7->(getArea())
local nJ			:= 0     
local nVlrTotApr	:= 0
local nVlrTotEve	:= 0
local nPercen		:= 0
local nRecAPRBD7	:= 0
local nPos			:= 0
local cChaveBD7 	:= ""
local cMatricUsr	:= ""
local cRegAte 		:= ""
local cSigla  		:= ""
local cTipoGuia		:= ""
local cOriMov	 	:= ""
local cRegPag		:= ""
local cRegCob		:= ""
local cRegInt		:= ""
local cFinAte		:= ""
local cTipAdm 		:= ""
local cCodPad   	:= BD6->BD6_CODPAD
local cCodPro	  	:= BD6->BD6_CODPRO  
local aRdas			:= {}
local aRetB43		:= {}
local aAux			:= {}
local aPacote 		:= {0,0,{},""}
local lCirurgico	:= .f.
local lReembolso	:= .f.

local lBD7_PEINPT 	:= BD7->(fieldPos("BD7_PEINPT")) > 0
local lBD7_VLINPT 	:= BD7->(fieldPos("BD7_VLINPT")) > 0

if !aDadUsr[1] .or. !aDadRda[1] 
	return	
endIf

BR8->( msSeek( xFilial("BR8") + cCodPad + cCodPro ) )
  
if !(cAliasCAB)->( msSeek( xFilial(cAliasCAB) + BD7->(BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO) ) )
	return	
endIf 

cChaveBD7 	:= BD7->(BD7_FILIAL + BD7_CODOPE + BD7_CODLDP + BD7_CODPEG + BD7_NUMERO + BD7_ORIMOV + BD7_SEQUEN )
cMatricUsr	:= &(cAliasCAB+"->"+cAliasCAB+"_OPEUSR")+&(cAliasCAB+"->"+cAliasCAB+"_CODEMP")+&(cAliasCAB+"->"+cAliasCAB+"_MATRIC")+&(cAliasCAB+"->"+cAliasCAB+"_TIPREG")+&(cAliasCAB+"->"+cAliasCAB+"_DIGITO")
			
if cAliasCAB == 'BE4'

   cRegAte 	:= "1" //regime internacao
   cSigla  	:= &(cAliasCAB+"->"+cAliasCAB+"_SIGLA")
   
else

	cRegAte := if(PLSUSRINTE(cMatricUsr,&(cAliasCAB+"->"+cAliasCAB+"_DATPRO"),&(cAliasCAB+"->"+cAliasCAB+"_HORPRO"),.f.,.t.,),"1","2")
	cSigla  := &(cAliasCAB+"->"+cAliasCAB+"_SIGEXE")
	
endIf

cTipoGuia:= &(cAliasCAB+"->"+cAliasCAB+"_TIPGUI")
cOriMov	 := &(cAliasCAB+"->"+cAliasCAB+"_ORIMOV")

if cTipoGuia == G_REEMBOLSO
	lReembolso := .t.
endIf

//internacao
if cTipoGuia $ G_RES_INTER + "|" + G_HONORARIO  
	cRegInt := BE4->BE4_REGINT
endIf	


if BD6->(fieldPos('BD6_REGPAG')) > 0
	cRegPag := BD6->BD6_REGPAG
endif

if BD6->(fieldPos('BD6_REGCOB')) > 0
	cRegCob := BD6->BD6_REGCOB
endif

if &(cAliasCAB)->( fieldPos( cAliasCAB + "_TIPPAC" ) ) > 0
	cFinAte := &(cAliasCAB + "->" + cAliasCAB + "_TIPPAC")
else
	cFinAte := getNewPar("MV_PLSTPAA","1")
endif


if &(cAliasCAB)->( fieldPos( cAliasCAB + "_TIPADM" ) ) > 0
	cTipAdm := &( cAliasCAB + "->" + cAliasCAB + "_TIPADM" )
endif

// Monta matriz rdas														
aRdas := PLS720IBD7("0",0,BD6->BD6_CODPAD,BD6->BD6_CODPRO,"",;
                    &(cAliasCAB+"->"+cAliasCAB+"_OPERDA"),&(cAliasCAB+"->"+cAliasCAB+"_CODRDA"),&(cAliasCAB+"->"+cAliasCAB+"_REGEXE"),;
                    cSigla,&(cAliasCAB+"->"+cAliasCAB+"_ESTEXE"),&(cAliasCAB+"->"+cAliasCAB+"_CDPFRE"),;
                    &(cAliasCAB+"->"+cAliasCAB+"_CODESP"),&(cAliasCAB+"->"+cAliasCAB+"_CODLOC"),;
                    "3",BD6->BD6_SEQUEN,cOriMov,cTipoGuia)

// Se e cirurgico ou nao													
lCirurgico := (BR8->BR8_TIPEVE == "2") //1=Clinico;2=Cirurgico;3=Ambos

if PLSALIASEXI("B43")
   
	aRetB43 := PlRetPac(&(cAliasCAB+"->"+cAliasCAB+"_OPERDA"),&(cAliasCAB+"->"+cAliasCAB+"_CODRDA"),cCodPad,cCodPro,nil,&(cAliasCAB+"->"+cAliasCAB+"_DATPRO"))
	
	for nJ := 1 To len(aRetB43)
	
		aadd(aPacote[3],{aRetB43[nJ][1],aRetB43[nJ][2],aRetB43[nJ][5],aRetB43[nJ][4],aRetB43[nJ][6],aRetB43[nJ][9]})
		
		aPacote[1] += aRetB43[nJ][5]
		aPacote[2] += aRetB43[nJ][4]
		aPacote[4] := aRetB43[nJ][10]
	next
		
endIf

//Calcula o valor do procedimento				
aValor := PLSCALCEVE(BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_MESPAG,BD6->BD6_ANOPAG,BD6->BD6_OPEORI,;
					  BD6->BD6_CODRDA,BD6->BD6_CODESP,aDadRda[21],BD6->BD6_CODLOC,;
					  BD6->BD6_QTDPRO,BD6->BD6_DATPRO,aDadUsr[48],&(cAliasCAB+"->"+cAliasCAB+"_PADINT"),;
					  cRegAte,BD6->BD6_VLRAPR,aDadUsr,&(cAliasCAB+"->"+cAliasCAB+"_PADCON"),;
					  {},nil,nil,nil,nil,BD6->BD6_HORPRO,aRdas,nil,BD6->BD6_PROREL,BD6->BD6_PRPRRL,{},;
					  lReembolso,BD6->BD6_DATPRO,substr(strtran(BD6->BD6_HORPRO,':',""),1,4),{},cTipoGuia,;
					  .f.,BD6->BD6_VLRAPR,{},nil,lCirurgico,BD6->BD6_PERVIA,cRegPag,cRegCob,BD6->BD6_QTDPRO,;
					  BD6->BD6_QTDAPR,aPacote, BD7->(BD7_CODOPE + BD7_CODLDP + BD7_CODPEG + BD7_NUMERO + BD7_ORIMOV),;
					  BD6->BD6_SEQUEN, nil, nil, cRegInt, cFinAte, nil, nil, nil, .f., nil, cTipAdm, {}, , BD6->BD6_RDAEDI)

aAux	 	:= aValor[1]
nVlrTotEve 	:= aValor[2]					  

//distribui o valor apresentado do bd6 na bd7 conforme valor apresentado
if nVlrTotEve > 0

	BD7->( msSeek(cChaveBD7) )
	
	while !BD7->(eof()) .and. BD7->(BD7_FILIAL+BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_SEQUEN) == cChaveBD7
	
		// Exibe progressao da regua...                                        
	    nPos := ascan(aAux,{|x| allTrim(x[1]) == allTrim(BD7->BD7_CODUNM)})	
	
		if nPos > 0 .and. len(aAux[nPos][5]) > 0 
	
			BD7->(recLock("BD7",.f.))
				
				nPercen			:= ( aAux[nPos][5][1][4] / nVlrTotEve ) * 100
				BD7->BD7_VLRAPR := ( BD6->BD6_VLRAPR * nPercen ) / 100
				BD7->BD7_PERCEN := nPercen
				
				if ( BD7->BD7_VLRAPR > 0 .and. BD7->BD7_PRTXPG > 0 .and. BD7->BD7_VLTXAP == 0 )

					BD7->BD7_VLTXAP := ( BD7->BD7_VLRAPR * BD7->BD7_PRTXPG) / 100

				endIf
				
				//inss patronal
				if  lBD7_PEINPT .and. lBD7_VLINPT .and. BD7->BD7_PEINPT > 0 
					BD7->BD7_VLINPT := (BD7->BD7_VLRAPR * BD7->BD7_PEINPT) / 100
				endIf
				
				nVlrTotApr += BD7->BD7_VLRAPR
				nRecAPRBD7 := BD7->(recno())
				
			BD7->(msUnlock())
		else
			coNout(STR0028 + cChaveBD7 + STR0029 + allTrim(BD7->BD7_CODUNM) + ']')	 //'Unidade não encontrada ou valor não definido na composição do evento! guia [' ##'] unidade ['
		endIf
		 	
	BD7->(dbSkip())
	endDo
	
endIf	
	
//caso tenha diferença ajustar
if BD6->BD6_VLRAPR != nVlrTotApr .and. nRecAPRBD7 > 0

	BD7->(msGoTo(nRecAPRBD7))

	BD7->(RecLock("BD7",.F.))
		BD7->BD7_VLRAPR += (BD6->BD6_VLRAPR - nVlrTotApr)
		BD7->BD7_VLTXAP := ( BD7->BD7_VLRAPR * BD7->BD7_PRTXPG ) / 100
	BD7->(MsUnLock())
	
endIf	

BD6->( restArea(aAreaBD6) )
BD7->( restArea(aAreaBD7) )
restArea(aArea)

return

/*/{Protheus.doc} CriaSX1
Atualiza sx1

@author  PLS TEAM
@version P12
@since   15.11.05
/*/
static function criaSX1(cPerg)
local aRegs	:= {}

SX1->(dbSetOrder(1))
if SX1->( dbseek(cPerg + '10'))

	SX1->(dbGoTop())
	if SX1->(dbseek(cPerg))
	
		while !eof() .and. alltrim(SX1->X1_GRUPO) == alltrim(cPerg)
		
			SX1->(RecLock("SX1",.F.))
				SX1->(DbDelete())
			SX1->(MsUnLock())
			
		SX1->(Dbskip())
		endDo
		
	endIf
	   
endIf

aAdd(aRegs,{cPerg,"01",STR0030,"","","mv_ch1","N", 1,0,1,"C","","mv_par01","Sim"     ,"","","","","Não" 	 ,"","","","","","","","","","","","","","","","","","",""   	,"N","",".PLSCTB02."}) 	//"Aglutina Lanc Contab.?"
aAdd(aRegs,{cPerg,"02",STR0031,"","","mv_ch2","C", 4,0,0,"G","","mv_par02",""        ,"","","","",""    	 ,"","","","","","","","","","","","","","","","","","","B89PLS","N","",".PLSCTB04."}) 	//"Operadora?"	
aAdd(aRegs,{cPerg,"03",STR0032,"","","mv_ch3","C", 2,0,0,"G","","mv_par03",""        ,"","","","",""    	 ,"","","","","","","","","","","","","","","","","","",""   	,"N","",".PLSCTB05."}) 	//"Mes Competencia?"
aAdd(aRegs,{cPerg,"04",STR0033,"","","mv_ch4","C", 4,0,0,"G","","mv_par04",""        ,"","","","",""    	 ,"","","","","","","","","","","","","","","","","","",""   	,"N","",".PLSCTB06."})	//"Ano Competencia?"
aAdd(aRegs,{cPerg,"05",STR0034,"","","mv_ch5","C", 6,0,0,"G","","mv_par05",""        ,"","","","",""    	 ,"","","","","","","","","","","","","","","","","","","BAUPLS","N","",".PLSCTB09."})	//"Prestador de?"
aAdd(aRegs,{cPerg,"06",STR0035,"","","mv_ch6","C", 6,0,0,"G","","mv_par06",""        ,"","","","",""    	 ,"","","","","","","","","","","","","","","","","","","BAUPLS","N","",".PLSCTB10."})	//"Prestador até?"
aAdd(aRegs,{cPerg,"07",STR0036,"","","mv_ch7","C",60,0,0,"G","","mv_par07",""        ,"","","","",""    	 ,"","","","","","","","","","","","","","","","","","","BZ9PLS","N","",".PLSCTB11."}) 	//"Classe do Prestador?"
aAdd(aRegs,{cPerg,"08",STR0037,"","","mv_ch8","N", 1,0,1,"C","","mv_par08","Sim"     ,"","","","","Não"    ,"","","","","","","","","","","","","","","","","","",""   		,"N","",".PLSCTB13."}) 	//"Considera Filial Compartilhada?"
aAdd(aRegs,{cPerg,"09",STR0038,"","","mv_ch9","N", 1,0,1,"C","","mv_par09","Sim"     ,"","","","","Não"    ,"","","","","","","","","","","","","","","","","","",""   		,"N","",""}) 			//"Processo distribuido (MThread)"

PlsVldPerg( aRegs )

Return

/*/{Protheus.doc} proLimTh 
controle o limite de thread conforme parametro MV_CBD7THR 

@author  PLS TEAM
@version P12
@since   15.11.05
/*/
function proLimTh(aProcPen, nNumProc, cStatus)
local lWait := .t.
local nI 	:= 1

if len(aProcPen) == nNumProc
	
	while lWait
		
		for nI := 1 to len(aProcPen)

			if getGlbValue(aProcPen[nI]) $ '3|4'
			
				aProcPen[nI] := cStatus
				lWait 		 := .f.
				exit
				
			endIf
			
		next
		
		if !lWait
			exit
		endIf
		
	sleep(5000)
	endDo
	
 	lWait := .t.
 	
else
	aadd(aProcPen,cStatus)
endIf

return(lWait)

/*/{Protheus.doc} CTBMThread 
Prepara as informacoes para o processamento multithread

@author  PLS TEAM
@version P12
@since   15.11.05
/*/
static function CTBMThread(cTabMult,cRaizNome)
local aArea 	:= getArea()
local nX		:= 0
local nCount	:= 0
local cDirSem  	:= "\semaforo\"
local cChavePEG	:= ""
local aProcs	:= {}

//Cria a pasta do semaforo caso não exista
if !existDir(cDirSem)
	montaDir(cDirSem)
endIf

if (cTabMult)->(!eof())

	while (cTabMult)->(!eof())
		
		cChavePEG := (cTabMult)->(BD7_CODOPE+BD7_CODLDP+BD7_CODPEG)
		nCount	  := 0
		
		while (cTabMult)->(!eof()) .and. cChavePEG == (cTabMult)->(BD7_CODOPE+BD7_CODLDP+BD7_CODPEG)
			
			nCount++
		
		(cTabMult)->(dbSkip())
		endDo
		
		nX++	
		cVarStatus	:= "cFINP" + cEmpAnt + cFilAnt + strZero(nX,10) + cChavePEG
		
		aadd(aProcs, {cChavePEG, nCount, cVarStatus} )
		
		putGlbValue(cVarStatus,"0")
		glbUnLock()
		
	endDo
		
endIf	

restArea(aArea)

return aProcs

/*/{Protheus.doc} jobCTBMThread 
JOB
@author  PLS TEAM
@version P12
@since   15.11.05
/*/
function jobCTBMThread(cEmp, cFil, cVarStatus, cChavePEG, cSqlMThread, lAglut, nTotReg)
local aArea 	:= getArea()
local nPos		:= 0
local cOrderBy	:= ""
local cTabMult	:= ""
local lRet		:= .t.  
local bErro 	:= errorBlock( { |e| putGlbValue(cVarStatus, "4" ), glbUnLock() } )

private lMsErroAuto 	:= .f. 
private lMsHelpAuto		:= .t. 
private lAutoErrNofile	:= .t. 

coNout("starting: " + time() + ' PEG: ' + cChavePEG)

begin sequence

	// STATUS 1 - Iniciando execucao do Job
	putGlbValue(cVarStatus, "1" )
	glbUnLock()
	
	rpcSetType(2)
	rpcSetEnv(cEmp, cFil,,,'PLS')
	
	// STATUS 2 - iniciando o processamento
	putGlbValue(cVarStatus, "2" )
	glbUnLock()

	//monta a query quebrando por peg
	nPos 	 	:= at('order by', lower(cSqlMThread))
	cOrderBy 	:= right(cSqlMThread, len(cSqlMThread) - (nPos-1))
	cSqlMThread	:= left(cSqlMThread, nPos - 1) + " AND (BD7_CODOPE + BD7_CODLDP + BD7_CODPEG) = '" + cChavePEG + "' " + cOrderBy

	cTabMult := CTBGrvBD7(nil, cSqlMThread)
	
	//Realiza o processamento
	lRet := ctbProcBD7(cTabMult, lAglut, nTotReg)
	
	if select(cTabMult) > 0
		(cTabMult)->(dbCloseArea())
	endIf
	
	//conclui a thread
	jobCTBEnd(cVarStatus,lRet)
	
end sequence

errorblock(bErro)

coNout("finished: " + time() + ' PEG: ' + cChavePEG)

restarea(aArea)

return(lRet)

/*/{Protheus.doc} jobCTBEnd
Finaliza a Thread verificando se ocorrer help (erro)

@author  PLS TEAM
@version P12
@since   15.11.05
/*/
static function jobCTBEnd(cVarStatus,lRet)
local nX	:= 0
local aLog  := {}
local cMsg	:= ""

aLog := getAutoGRLog()

if !empty(aLog)

	for nX := 1 to len(aLog)
		cMsg := aLog[nX] 	
	next
	
	putGlbValue(cVarStatus, "4" )
	glbUnLock()
	
	userException( "Error CTB - " + cMsg )
		
else
	
	// STATUS 3 - Processado com Sucesso
	if lRet
		
		putGlbValue(cVarStatus, "3" )
		
	// STATUS 4 - erro
	else	
		
		putGlbValue(cVarStatus, "5" )
		
	endIf
	glbUnLock()
	
endIf

return


/*/{Protheus.doc} CTBMonitor
Monitorar as threads de processamento

@author  PLS TEAM
@version P12
@since   15.11.05
/*/
static function CTBMonitor(aProcs)
local aArea			:= getArea()
local lRet			:= .t.
local lRetAux		:= .f.
local nX			:= 0
local aConcluido	:= {}
local aErros		:= {}
local cMsgErro		:= ""
local cStatus		:= ""

while .t.

	for nX := 1 to len(aProcs)
		
		cStatus := getGlbValue(aProcs[nX,VAR_STATUS])

		if cStatus $ '3|4|5'

			if aScan(aConcluido,{|x| x == aProcs[nX,CHAVEPEG]} ) == 0
				
				aadd(aConcluido, aProcs[nX,CHAVEPEG])
				
				if cStatus != '3'
				
					lRet := .f.
					
					if cStatus == '4'

						cMsgErro := STR0039 + STR0041 + STR0042 + aProcs[nX,CHAVEPEG] //" Erro no processamento  " ## " Erro no processo de contabilização" ## " PROTOCOLO numero "
		
						procLogAtu("ERRO",STR0043,cMsgErro) //"Erro no Processamento"
			
						aadd(aErros,cMsgErro)
						
					endIf	
			
				else 
					lRetAux := .t.	
				endIf
				
			endIf
			
		endIf
		
	next
	
	if len(aConcluido) >= len(aProcs)
		exit
	endIf
	
sleep(3000)
endDo

if !lRet
	
	if len(aErros) > 0 .and. msgYesNo(STR0044) //"Ocorreram inconsistencia no processo, deseja imprimir o relatorio de erros?" 
		ctrConOut(aErros)
	endIf
	
endIf

restArea(aArea)

return lRetAux

/*/{Protheus.doc} FINnextAlias
Proteção para retornar o próximo alias disponivel no Banco

@author  PLS TEAM
@version P12
@since   15.11.05
/*/
function FINnextAlias()
local cNextAlias := ""
local aArea 	 := getArea()

while .t.

	cNextAlias := getNextAlias()
	
	if !TCCanOpen(cNextAlias) .And. select(cNextAlias) == 0
		Exit
	endIf
	
endDo

restArea(aArea)

return cNextAlias        

/*/{Protheus.doc} PlsFlCtbLog
Log da contabilidade

@author  PLS TEAM
@version P12
@since   15.11.05
/*/
function PlsFlCtbLog()
return "PLSCTBLOG_" + dtos(Date()) + "_" + allTrim(Str(ThReadID())) + "_" + allTrim(GetComputerName()) + ".LOG" 

/*/{Protheus.doc} plsHorLOG
Log da contabilidade

@author  PLS TEAM
@version P12
@since   15.11.05
/*/
static function plsHorLOG(cId, lExibe)
local nPos 		:= -1
local nPosEmpty	:= 0
local nI		:= 0
local nSegundoI	:= 0
local nSegundoF	:= 0
default lExibe 	:= .f.

if !lExibe

	nPos := aScan(__aMatLOG, {|x| x[1] == cId })

	if nPos > 0
		nPosEmpty := aScan(__aMatLOG, {|x| x[1] == cId .and. empty(x[3]) } )
	endIf	
	
	if nPos == 0 .or. (nPos > 0 .and. nPosEmpty == 0)
		
		aadd(__aMatLOG, { allTrim(cId), time(), '', '' } )
	
	elseIf nPosEmpty > 0

		__aMatLOG[nPosEmpty,3] := time() 	

		nSegundoI += ( val(subStr(__aMatLOG[nPosEmpty,2],1,2)) * 60 ) * 60
		nSegundoI += val(subStr(__aMatLOG[nPosEmpty,2],4,2)) * 60
		nSegundoI += val(subStr(__aMatLOG[nPosEmpty,2],7,2))

		nSegundoF += ( val(subStr(__aMatLOG[nPosEmpty,3],1,2)) * 60 ) * 60
		nSegundoF += val(subStr(__aMatLOG[nPosEmpty,3],4,2)) * 60
		nSegundoF += val(subStr(__aMatLOG[nPosEmpty,3],7,2))
				
		__aMatLOG[nPosEmpty,4] := allTrim( strZero(nSegundoF - nSegundoI,5) ) 	
	
	endIf
else
	
	aSort(__aMatLOG,,,{|x,y| x[1] < y[1] })
	
	for nI := 1 to len(__aMatLOG)
		plsLogFil(allTrim(__aMatLOG[nI,1]) + space(30 - len(allTrim(__aMatLOG[nI,1])) ) + ": " +  __aMatLOG[nI,4] + ' - inicio: ' + __aMatLOG[nI,2] + ' fim: ' + __aMatLOG[nI,3]  ,"PLSCTB06.LOG")
	next	
endIf
	
return 