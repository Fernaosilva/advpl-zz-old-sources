#INCLUDE 'PROTHEUS.CH'
#INCLUDE "PLSCTBFUN.CH" 

#DEFINE LP_PROVISAO_11		"9A1" 
#DEFINE LP_PROVISAO_06		"9CN" 
#DEFINE LP_CUSTO_06		    "9CT"

#DEFINE DIGITACAO 	"1"

#DEFINE G_REEMBOLSO "04"
#DEFINE G_SOL_INTER "03"
#DEFINE G_RES_INTER "05"
#DEFINE G_HONORARIO "06"

static nHorInI   	:= 0
static __aMatLOG 	:= {}
static __aCtbPERROS := {}

/*/{Protheus.doc} jobTHREnd
Finaliza a Thread verificando se ocorrer help (erro)

@author  PLS TEAM
@version P12
@since   15.11.05
/*/
function jobTHREnd(cVarStatus,lRet)

// STATUS 3 - Processado com Sucesso
if lRet

	putGlbValue(cVarStatus, "3" )

// STATUS 5 - nao achou valor total
elseIf getGlbValue(cVarStatus) <> "4"	

	putGlbValue(cVarStatus, "5" )
	
endIf

glbUnLock()
	
return

/*/{Protheus.doc} proLimTh 
controle o limite de thread conforme parametro MV_CBD7THR 
segura até achar a possibilidade de colocar um processamento na fila

@author  PLS TEAM
@version P12
@since   15.11.05
/*/
function proLimTh(cRotina, cLP, nNumProc, cPath, cSemaforo, nProc)
local lProcessa := .f.

while !lProcessa

	if killApp()
		userException( "*** Processo Interrompido em proLimTh ***" )
	endIf
	
	nProc++
	
	cSemaforo := cPath + cRotina + '_' + cLP + strZero(nProc,10) 
	
	if ( nH := plsAbreSem(cSemaforo, .t.) ) > 0
		
		lProcessa := .t.
		
		exit
		
	elseIf nProc == nNumProc
		
		nProc := 0
		
	endIf
	
endDo

if nProc == nNumProc
	nProc := 0
endIf

if lProcessa
	PLSFechaSem(nH,cSemaforo)
endIf

return(lProcessa)

/*/{Protheus.doc} jobTHRMoni
Monitorar as threads de processamento

@author  PLS TEAM
@version P12
@since   15.11.05
/*/
function jobTHRMoni(aProcs, nPosStatus, nPosChv, nPosCount, nPosReg, cPath, cRotina, nNumProc, cLP)
local aArea			:= getArea()
local lRetAux		:= .f.
local nProc			:= 1
local nH			:= 0
local cStatus		:= ""
local cSemaforo		:= ""

default cLP			:= "INDEF"

sleep(1000)

FWLogMsg('WARN',, 'SIGAPLS', funName(), '', '01','Aguardando o termino dos ultimos processos - [' + dtos(date()) + ' - ' + time() + ']' , 0, 0, {})

while nProc <= len(aProcs)
	
	if killApp()
		userException( "*** Processo Interrompido em jobTHRMoni ***" )
	endIf
	
	cSemaforo := cPath + cRotina + '_' + cLP + strZero(nProc,10)

	//aguarda ate o processo que esta rodando terminar	
	if ( nH := plsAbreSem(cSemaforo, .t.) ) > 0

		//elimina semaforo criado
		PLSFechaSem(nH,cSemaforo)
		
		nProc++
	endIf
	
	sleep(500)
		 
endDo	

sleep(1000)

FWLogMsg('WARN',, 'SIGAPLS', funName(), '', '01','Status dos processos' , 0, 0, {})

for nProc := 1 to len(aProcs)
	
	cStatus := getGlbValue(aProcs[nProc,nPosStatus])
	
	if cStatus <> '3'
	
		aadd(__aCtbPERROS,{ STR0001 + iIf(cLp != "INDEF",cLP + ' - ','') + aProcs[nProc,nPosReg] + allTrim(aProcs[nProc,nPosChv]) + STR0002 + "[" + cStatus + "] - " + iIf(cStatus == '4',STR0004 + PLSLogCTB(cRotina) + ' ]', 'Não foi possível processar movimento' ) }) //'Chave: '##' - Status: '##'Gerou exceção - verifique na pasta logpls [ '
	
	else 
		
		lRetAux := .t.
			
	endIf
	
	FWLogMsg('WARN',, 'SIGAPLS', funName(), '', '01', cLP + ' - ' + STR0023 + cStatus + STR0024 + ' ' + strZero(aProcs[nProc,nPosCount],10) + ' ] - ' + aProcs[nProc,nPosReg] + allTrim(aProcs[nProc,nPosChv]) , 0, 0, {})//'Status - ['##'] - Chave - ['
	
	clearGlbValue(aProcs[nProc,nPosStatus])
		
next

FWLogMsg('WARN',, 'SIGAPLS', funName(), '', '01', STR0026 + dtos(date()) + ' - ' + time() + '] - ' + cLP , 0, 0, {})//'Concluido - ['

if len(__aCtbPERROS) > 0 
	PLSCRIGEN(__aCtbPERROS,{ {STR0005,"@C",300} }, STR0006,NIL,NIL,NIL,NIL,NIL,NIL,"G",220)//"Descrição"## "Registro(s) não Processado(s)"
endIf
	
restArea(aArea)

return lRetAux

/*/{Protheus.doc} PROMThread 
Prepara as informacoes para o processamento multithread

@author  PLS TEAM
@version P12
@since   15.11.05
/*/
function PROMThread(cTabMult, cRaizNome, cTipo, nTipo, cLp, cAliasPri)
local aArea 	:= getArea()
local nCount 	:= 0
local cDirSem  	:= "\semaforo\"
local cChave	:= ""
local cCondic	:= ""
local cReg		:= ""
local aProcs	:= {}
local lVal		:= .t.

default cLp		:= "INDEF"

__aCtbPERROS := {}

//despesa - chave definida na quebra de querys do processo thread
if cTipo == 'DES'

	//quebra por peg e protocolo
	if nTipo == 1 .or. nTipo == 2

		cReg  	:= 'BD7 - REG -> ' 
		cCondic := cTabMult + "->(BD7_CODOPE + BD7_CODLDP + BD7_CODPEG + BD7_PROTOC)"
		lVal	:= .f.		
		
	//quebra titulo
	elseIf nTipo == 3

		cReg   	 := 'SE2 - REG -> '
		cCondic  := cTabMult + "->SE2Recno" 
	
	//quebra baixa ou cancelamento da baixa
	elseIf nTipo == 4

		cReg   	 := 'FK2 - REG -> '
		cCondic  := cTabMult + "->FK2Recno" 

	endIf
	
//receita - chave definida na quebra de querys do processo thread	
elseIf cTipo == 'REC'

	//quebra por recno SE1 ou FK5
	if nTipo == 1
	
		cReg  	:= 'SE1 - REG -> '
		cCondic := cTabMult + "->SE1Recno"
		
	else
	
		cReg  	:= 'FK5 - REG -> '
		cCondic := cTabMult + "->FK5Recno"
		
	endIf
	
//outros - PEG 	
elseIf cTipo == 'PEG'		
	
	cReg  	:= cAliasPri + ' - REG -> '
	cCondic := cTabMult + "->REG "

endIf

//Cria a pasta do semaforo caso não exista
if !existDir(cDirSem)
	montaDir(cDirSem)
endIf

if (cTabMult)->(!eof())

	while (cTabMult)->(!eof())
		
        if cChave <> iIf(lVal, allTrim( cValToChar( &(cCondic) ) ), &(cCondic) ) 
		   
            cChave := iIf(lVal, allTrim( cValToChar( &(cCondic) ) ), &(cCondic) ) 
		    nCount++
			
		    FWLogMsg('WARN',, 'SIGAPLS', funName(), '', '01', STR0007 + strZero(nCount,10 ) + ' ] - ' + cReg + allTrim(cChave) , 0, 0, {})//'Lendo registro [ '
		    
		    cVarStatus := cLp + cEmpAnt + cFilAnt + strZero(nCount,10) + allTrim(cChave) + "_" + allTrim(str(thReadID()))
		
		    aadd(aProcs, { strTran(strTran(cChave,chr(13),''),chr(10),'') , cVarStatus, nCount, cReg } )
		
		    putGlbValue(cVarStatus, "0" )
		    glbUnLock()
		
		endIf
			
	(cTabMult)->(dbSkip())	
	endDo
		
endIf	

restArea(aArea)

return aProcs


/*/{Protheus.doc} ctbErro
Mostra erro na console

@author  PLS TEAM
@version P12
@since   15.11.05
/*/
function ctbErro(cChave, cVarStatus, obj, cRotina, cLP)
default cLP := "INDEF"

putGlbValue(cVarStatus, "4") 
glbUnLock()

PlsLogFil(STR0008 + cLP + ' - ' + cChave + STR0002 + '4' ,PLSLogCTB(cRotina))//'ErroBlock - Chave: '##' - Status: '
PlsLogFil(STR0009 + obj:errorStack ,PLSLogCTB(cRotina))//'Stack: '

FWLogMsg('WARN',, 'SIGAPLS', funName(), '', '01', STR0010 + obj:description , 0, 0, {})//' ErroBlock: '
FWLogMsg('WARN',, 'SIGAPLS', funName(), '', '01', STR0009 + obj:errorStack , 0, 0, {})//'Stack: '

return() 

/*/{Protheus.doc} PLSMONFLAG 
guarda recnos posicionados para monta aflag
@author  PLS TEAM
@version P12
@since   15.11.05
/*/
function PLSMONFLAG(aRec, nTipo, cLp, lProc)
local nCol		:= 0
default lProc 	:= .f.
default cLP		:= ''

//despesas
if nTipo == 1   

	if empty(cLP)   

		if aScan(aRec,{ |x| x[1] == BD7->(recno()) } ) == 0
			 aadd(aRec, { BD7->( recno() ), { LP_PROVISAO_06, '', stod(""), "", lProc } , { LP_CUSTO_06, '', stod(""), "", lProc } } )
		endIf
		
	elseIf lProc
	
		nCol := iIf(cLP == LP_PROVISAO_06,2,3)
		
		if ( nPos := aScan( aRec,{ |x| x[1] == BD7->(recno()) } ) ) > 0
			 aRec[nPos, nCol, 5] := lProc
		endIf
	
	endIf
	
//receita	
else

	if aScan(aRec,{ |x| x[1] == BM1->(recno()) } ) == 0
		 aadd(aRec, { BM1->( recno() ), { cLP, '', stod(""), "", lProc } } )
	endIf
	
endIf		

return()

/*/{Protheus.doc} PLSCA100 

@author  PLS TEAM
@version P12
@since   15.11.05
/*/
function PLSCA100(cArquivo, nHdlPrv, cLote, nTotal, lCabecalho, aFlagPLS, dDtLote, lMostraLC, lAglut, cLP, nTipo, cThReadID, cRotina, aFlagCTB)
local aArea 		:= getArea()
local nI			:= 0
local lBM1_DTPRO	:= BM1->(fieldPos('BM1_DTPRO')) > 0
local lBM1_CHVPRO	:= BM1->(fieldPos('BM1_CHVPRO')) > 0
local lBD7_DTPRO	:= BD7->(fieldPos('BD7_DTPRO')) > 0
local lBD7_CHVPRO	:= BD7->(fieldPos('BD7_CHVPRO')) > 0
local lBD7_DTLA		:= BD7->(fieldPos('BD7_DTLA')) > 0
local lBD7_CHVLA	:= BD7->(fieldPos('BD7_CHVLA')) > 0
local nH 			:= 0
local cSemaforo		:= cRotina + '_' + cLP + '_' + cArquivo + '_' + cThReadID

default aFlagCTB	:= {}

dDtLote := iIf(dDtLote == nil,dDataBase,dDtLote)

nH := PLSAbreSem(cSemaforo)

if nHdlPrv > 0
	
    rodaProva(nHdlPrv, nTotal)
	
    CA100INCL(cArquivo, nHdlPrv, 3, cLote, lMostraLC, lAglut,, dDtLote,, @aFlagCTB)
		
	//Despesas
	if nTipo == 1	
	
		//coloca a chave de licacao com BD7 x CT2
		if lBD7_DTLA .and.  lBD7_CHVLA .and. lBD7_DTPRO .and. lBD7_CHVPRO
			
			for nI := 1 to len(aFlagPLS)
	
				BD7->( msGoTo(aFlagPLS[nI,1]) )
				
				if ( aFlagPLS[nI,2,5] .and. empty(BD7->BD7_LAPRO) ) .or. ( aFlagPLS[nI,3,5] .and. empty(BD7->BD7_LA) )
					
					BD7->(recLock("BD7",.f.))
			
						if aFlagPLS[nI,2,1] == cLP .and.  aFlagPLS[nI,2,5] .and. empty(BD7->BD7_LAPRO)
					    	BD7->BD7_LAPRO  := "S"
							BD7->BD7_DTPRO  := dDtLote
							BD7->BD7_CHVPRO	:= CT2->(dtos(CT2_DATA) + CT2_LOTE + CT2_SBLOTE + CT2_DOC)
						endIf
					
						if aFlagPLS[nI,3,1] == cLP .and.  aFlagPLS[nI,3,5] .and. empty(BD7->BD7_LA)    
					    	BD7->BD7_LA  	:= "S"
							BD7->BD7_DTLA  	:= dDtLote
							BD7->BD7_CHVLA	:= CT2->(dtos(CT2_DATA) + CT2_LOTE + CT2_SBLOTE + CT2_DOC)
						endIf	
						
					BD7->(msUnLock())
					
				endIf	
							
			next
		
		endIf
		
	//receita	
	else
	
		if ( cLP == LP_PROVISAO_11 .and. lBM1_DTPRO .and. lBM1_CHVPRO ) 
		
			for nI := 1 to len(aFlagPLS)

				BM1->( msGoTo(aFlagPLS[nI,1]) )

				if aFlagPLS[nI,2,1] == LP_PROVISAO_11 .and. aFlagPLS[nI,2,5] .and. empty(BM1->BM1_LAPRO)

					BM1->(recLock("BM1",.f.))
				    	BM1->BM1_LAPRO  := "S"
						BM1->BM1_DTPRO  := dDtLote
						BM1->BM1_CHVPRO	:= CT2->(dtos(CT2_DATA) + CT2_LOTE + CT2_SBLOTE + CT2_DOC)
					BM1->(msUnLock())
					
				endIf
						
			next
			
		endIf		
		
	endIf	
	
    lCabecalho 	:= .f.
    cArquivo	:= "" 
    nHdlPrv 	:= 0
    nTotal 		:= 0
    
	aFlagCTB 	:= aSize(aFlagCTB, 0)
	aFlagCTB 	:= {}
endIf

restarea(aArea)

PLSFechaSem(nH,cSemaforo)

return

/*/{Protheus.doc} PLBM1RAT

@description Retorna valor proporcional BM1, conforme titulo ou baixa posicionado
@author PLSTEAM
@since 05/04/2017
@version P12
@return Retorna valor da BM1 (total ou proporcional)
/*/
function PLBM1RAT(nValBM1, cLp, cImp, lInclusao)
local nVlrCal 	:= 0
local nTotRAT	:= 0
local nTotRAD	:= 0
local nPercen	:= 0
local nPerImp	:= 0
local nValorTit := 0
local nImposto	:= 0
local nValorBx  := 0
local nVlrAux	:= 0
local cSql		:= ""
local cChvRATV 	:= "" 
local cChvRATD  := ""
local cChvRATX  := ""
local cChvRATY 	:= "Y" + "PLBM1RAT" + "_" + allTrim(str(thReadID())) + "_" + allTrim(getComputerName())
local cChvRATR 	:= "R" + "PLBM1RAT" + "_" + allTrim(str(thReadID())) + "_" + allTrim(getComputerName())
local cChvRATT 	:= "T" + "PLBM1RAT" + "_" + allTrim(str(thReadID())) + "_" + allTrim(getComputerName())
local cChvRATC 	:= "C" + "PLBM1RAT" + "_" + allTrim(str(thReadID())) + "_" + allTrim(getComputerName())
local cChvRATF 	:= "F" + "PLBM1RAT" + "_" + allTrim(str(thReadID())) + "_" + allTrim(getComputerName())

default cLp	 		:= ""
default cImp 		:= ""
default lInclusao 	:= .f.

cChvRATV := "V" + "PLBM1RAT" + "_" + allTrim(str(thReadID())) + "_" + allTrim(getComputerName()) + "_" + cLp
cChvRATD := "D" + "PLBM1RAT" + "_" + allTrim(str(thReadID())) + "_" + allTrim(getComputerName()) + "_" + cLp
cChvRATX := "X" + "PLBM1RAT" + "_" + allTrim(str(thReadID())) + "_" + allTrim(getComputerName()) + "_" + cLp

//limpar totais por lp sequencia
if  !( cLp $ getGlbValue(cChvRATC) ) 
	
	putGlbValue(cChvRATC, getGlbValue(cChvRATC) + cLp + '|'  ) 
	glbUnLock()

	clearGlbValue(cChvRATV)
	clearGlbValue(cChvRATD)
	clearGlbValue(cChvRATX)
	
endIf	

//se o titulo for diferente
if val(getGlbValue(cChvRATR)) <> SE1->(recno()) .or. ( !FK5->(eof()) .and. val(getGlbValue(cChvRATF)) <> FK5->(recno()) )
	
	recGLBPub(1)

	putGlbValue(cChvRATR, cValToChar( SE1->(recno()) ) ) 
	glbUnLock()

	putGlbValue(cChvRATF, cValToChar( FK5->(recno()) ) ) 
	glbUnLock()
	
	//posiciona no titulo pai
	if !FI7->(eof()) .and. SE1->(E1_FILIAL+E1_CLIENTE+E1_LOJA+E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO) <> xFilial("SE1") + FI7->(FI7_CLIORI+FI7_LOJORI+FI7_PRFORI+FI7_NUMORI+FI7_PARORI+FI7_TIPORI)
		
		SE1->( dbSetOrder(2) )//E1_FILIAL+E1_CLIENTE+E1_LOJA+E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO
		
		if SE1->( msSeek( xFilial("SE1") + FI7->(FI7_CLIORI+FI7_LOJORI+FI7_PRFORI+FI7_NUMORI+FI7_PARORI+FI7_TIPORI) ) )
			nValorTit := valBruto('SE1')
		endIf
		
		SE1->( dbGoTo( val( getGlbValue(cChvRATR) ) ) )
		
	else
				
		nValorTit := valBruto('SE1')
				
	endIf
	
	if !empty(cImp)
		nImposto := &('SE1->(' + cImp + ')' )
		nPerImp	 := ( nImposto / nValorTit )
	endIf	
	
	putGlbValue(cChvRATT, cValToChar(nValorTit) ) 
	glbUnLock()
	
elseIf getGlbValue(cChvRATY) <> cValToChar( BM1->( recno() ) ) + '|' + cLp

	nValorTit := val(getGlbValue(cChvRATT))	

	if !empty(cImp)
		nImposto := &( 'SE1->(' + cImp + ')' )
		nPerImp	 := ( nImposto / nValorTit )
	endIf	

endIf

if getGlbValue(cChvRATY) <> cValToChar( BM1->( recno() ) ) + '|' + cLp

	putGlbValue(cChvRATY, cValToChar( BM1->( recno() ) ) + '|' + cLp ) 
	glbUnLock()
	
	nPercen := ( nValBM1 / nValorTit )
	
	//calcula valor proporcional
	if nValBM1 > 0 .and. nValorTit > 0
	
		if ! empty(cImp) .and. nPerImp == 0
		
			nVlrCal := 0
			
		else
	
			if lInclusao
			
				nVlrCal := ( nImposto * nPercen )
				
			else
				
				if nPerImp > 0
				
					nValorBx := nValorTit - SE1->E1_SALDO
					nImposto := ( nValorBx * nPerImp )
					nVlrCal  := ( nImposto * nPercen )
					
				else	
					nVlrCal := ( FK5->FK5_VALOR * nPercen )
				endIf
				
			endIf
			
		endIf
			
	else
		nVlrCal := iIf( nValBM1 < 0, 0, nValBM1 )
	endIf
	
	//totais e arredondamento
	nTotRAT := val(getGlbValue(cChvRATV))
	nTotRAD := val(getGlbValue(cChvRATD))
	
	if nTotRAT <> nTotRAD
		nVlrAux := (nTotRAD - nTotRAT)
	endIf

	nTotRAD += nVlrCal
	
	nVlrCal := round(nVlrCal + nVlrAux,2)
	nTotRAT += nVlrCal
	
	//somente para registrar o lancamento da CTK e CV3
	if nVlrCal <= 0 
		nVlrCal := 0.000001
	endIf
	
	putGlbValue( cChvRATV, cValToChar(nTotRAT) ) 
	glbUnLock()
	
	putGlbValue( cChvRATD, cValToChar(nTotRAD) ) 
	glbUnLock()
	
	//verifica se tem diferenca	
	if lInclusao
	
		if nTotRAT > 0 .and. nTotRAT > nImposto 
	
			nVlrCal -= (nTotRAT - nImposto)
	
			putGlbValue(cChvRATV, cValToChar(nImposto) ) 
			glbUnLock()
			
		endIf	
		
	else
	
		if nTotRAT > 0 .and. nTotRAT > iIf( nPerImp > 0, nImposto, FK5->FK5_VALOR )
	
			nVlrCal -= ( nTotRAT - iIf( nPerImp > 0, nImposto, FK5->FK5_VALOR ) )
			
			putGlbValue(cChvRATV, cValToChar(iIf(nPerImp > 0, nImposto, FK5->FK5_VALOR )) ) 
			glbUnLock()
				
		endIf
	
	endIf
	
	putGlbValue(cChvRATX, cValToChar(nVlrCal) ) 
	glbUnLock()
	
else
	nVlrCal := val(getGlbValue(cChvRATX))
endIf	

return nVlrCal

/*/{Protheus.doc} recGLBPub
limpa variaveis publicas recita

@author  PLS TEAM
@version P12
@since   15.11.05
/*/
function recGLBPub(nTp)
local cChvRATY := "Y" + "PLBM1RAT" + "_" + allTrim(str(thReadID())) + "_" + allTrim(getComputerName())
local cChvRATR := "R" + "PLBM1RAT" + "_" + allTrim(str(thReadID())) + "_" + allTrim(getComputerName())
local cChvRATT := "T" + "PLBM1RAT" + "_" + allTrim(str(thReadID())) + "_" + allTrim(getComputerName())
local cChvRATF := "F" + "PLBM1RAT" + "_" + allTrim(str(thReadID())) + "_" + allTrim(getComputerName())
local cChvRATC := "C" + "PLBM1RAT" + "_" + allTrim(str(thReadID())) + "_" + allTrim(getComputerName())

default nTp := 0

clearGlbValue(cChvRATY)
clearGlbValue(cChvRATR)
clearGlbValue(cChvRATT)
clearGlbValue(cChvRATF)

if nTp == 0 
	clearGlbValue(cChvRATC)
endIf

return

/*/{Protheus.doc} PLBD7RAT

@description Retorna valor proporcional BD7, conforme titulo ou baixa posicionado
@author PLSTEAM
@since 05/04/2017
@version P12
@return Retorna valor da BD7 (total ou proporcional)
/*/
function PLBD7RAT(nValBD7, cLp, cImp, lInclusao)
local nVlrCal 	:= 0
local nTotRAT	:= 0
local nTotRAD	:= 0
local nPercen	:= 0
local nPerImp	:= 0
local nValorTit := 0
local nImposto	:= 0
local nValorBx  := 0
local nVlrAux	:= 0
local cSql		:= ""

local cChvRATV 	:= "" 
local cChvRATD 	:= "" 
local cChvRATX 	:= ""
local cChvRATY 	:= "Y" + "PLBD7RAT" + "_" + allTrim(str(thReadID())) + "_" + allTrim(getComputerName())
local cChvRATR 	:= "R" + "PLBD7RAT" + "_" + allTrim(str(thReadID())) + "_" + allTrim(getComputerName())
local cChvRATT 	:= "T" + "PLBD7RAT" + "_" + allTrim(str(thReadID())) + "_" + allTrim(getComputerName())
local cChvRATC 	:= "C" + "PLBD7RAT" + "_" + allTrim(str(thReadID())) + "_" + allTrim(getComputerName())
local cChvRATF 	:= "F" + "PLBD7RAT" + "_" + allTrim(str(thReadID())) + "_" + allTrim(getComputerName())

default cLp	 		:= ""
default cImp 		:= ""
default lInclusao 	:= .f.

cChvRATV := "V" + "PLBD7RAT" + "_" + allTrim(str(thReadID())) + "_" + allTrim(getComputerName()) + "_" + cLp
cChvRATD := "D" + "PLBD7RAT" + "_" + allTrim(str(thReadID())) + "_" + allTrim(getComputerName()) + "_" + cLp
cChvRATX := "X" + "PLBD7RAT" + "_" + allTrim(str(thReadID())) + "_" + allTrim(getComputerName()) + "_" + cLp

//limpar totais por lp sequencia
if  !( cLp $ getGlbValue(cChvRATC) ) 
	
	putGlbValue(cChvRATC, getGlbValue(cChvRATC) + cLp + '|'  ) 
	glbUnLock()

	clearGlbValue(cChvRATV)
	clearGlbValue(cChvRATD)
	clearGlbValue(cChvRATX)
	
endIf

//se o titulo for diferente
if val(getGlbValue(cChvRATR)) <> SE2->(recno()) .or. ( !FK2->(eof()) .and. val(getGlbValue(cChvRATF)) <> FK2->(recno()) )
	
	desGLBPub(1)

	putGlbValue(cChvRATR, cValToChar( SE2->(recno()) ) ) 
	glbUnLock()

	putGlbValue(cChvRATF, cValToChar( FK2->(recno()) ) ) 
	glbUnLock()
	
	//posiciona no titulo pai
	if !FI8->(eof()) .and. SE2->(E2_FILIAL+E2_PREFIXO+E2_NUM+E2_PARCELA+E2_TIPO+E2_FORNECE+E2_LOJA) <> xFilial("SE2") + FI8->(FI8_PRFORI+FI8_NUMORI+FI8_PARORI+FI8_TIPORI+FI8_FORORI+FI8_LOJORI)
		
		SE2->(dbSetOrder(1)) //E2_FILIAL+E2_PREFIXO+E2_NUM+E2_PARCELA+E2_TIPO+E2_FORNECE+E2_LOJA
		
		if SE2->( msSeek( xFilial("SE2") + FI8->(FI8_PRFORI+FI8_NUMORI+FI8_PARORI+FI8_TIPORI+FI8_FORORI+FI8_LOJORI) ) )
			nValorTit := valBruto('SE2')
		endIf
		
		SE2->( dbGoTo( val( getGlbValue(cChvRATR) ) ) )
		
	else
				
		nValorTit := valBruto('SE2')
		
	endIf

	if !empty(cImp)
		nImposto	:= &('SE2->(' + cImp + ')' )
		nPerImp		:= ( nImposto / nValorTit )
	endIf	
	
	putGlbValue(cChvRATT, cValToChar(nValorTit) ) 
	glbUnLock()
	
elseIf getGlbValue(cChvRATY) <> cValToChar( BD7->( recno() ) ) + '|' + cLp

	nValorTit := val(getGlbValue(cChvRATT))	
	
	if !empty(cImp)
		nImposto	:= &('SE2->(' + cImp + ')' )
		nPerImp		:= ( nImposto / nValorTit )
	endIf	

endIf

if getGlbValue(cChvRATY) <> cValToChar( BD7->( recno() ) ) + '|' + cLp

	putGlbValue(cChvRATY, cValToChar( BD7->( recno() ) ) + '|' + cLp ) 
	glbUnLock()

	nPercen := ( nValBD7 / nValorTit )
	
	//calcula valor proporcional
	if nValBD7 > 0 .and. nValorTit > 0
		
		if ! empty(cImp) .and. nPerImp == 0
		
			nVlrCal := 0
			
		else
		
			if lInclusao
			
				nVlrCal := ( nImposto * nPercen )
	
			else
				
				if nPerImp > 0
					
					nValorBx := nValorTit - SE2->E2_SALDO
					nImposto := ( nValorBx * nPerImp )
					nVlrCal  := ( nImposto * nPercen )
					
				else	
					nVlrCal := ( FK2->FK2_VALOR * nPercen )
				endIf
				
			endIf
			
		endIf	
			
	else
		nVlrCal := iIf( nValBD7 < 0, 0, nValBD7 )
	endIf
	
	//totais e arredondamento
		
	nTotRAT := val(getGlbValue(cChvRATV))
	nTotRAD := val(getGlbValue(cChvRATD))
	
	if nTotRAT <> nTotRAD
		nVlrAux := (nTotRAD - nTotRAT)
	endIf

	nTotRAD += nVlrCal
	
	nVlrCal := round(nVlrCal + nVlrAux,2)
	nTotRAT += nVlrCal
	
	//somente para registrar o lancamento da CTK e CV3
	if nVlrCal <= 0 
		nVlrCal := 0.000001
	endIf
	
	putGlbValue( cChvRATV, cValToChar(nTotRAT) ) 
	glbUnLock()
	
	putGlbValue( cChvRATD, cValToChar(nTotRAD) ) 
	glbUnLock()
	
	//verifica se tem diferenca		
	if lInclusao
	
		if nTotRAT > 0 .and. nTotRAT > nImposto
			
			nVlrCal -= (nTotRAT - nImposto)
	
			putGlbValue(cChvRATV, cValToChar(nImposto) ) 
			glbUnLock()
	
		endIf
		
	else
	
		if nTotRAT > 0 .and. nTotRAT > iIf(nPerImp > 0, nImposto, FK2->FK2_VALOR )
			
			nVlrCal -= ( nTotRAT - iIf(nPerImp > 0, nImposto, FK2->FK2_VALOR ) )
	
			putGlbValue(cChvRATV, cValToChar(iIf(nPerImp > 0, nImposto, FK2->FK2_VALOR )) ) 
			glbUnLock()
	
		endIf
	
	endIf
	
	putGlbValue(cChvRATX, cValToChar(nVlrCal) ) 
	glbUnLock()
	
else
	nVlrCal := val(getGlbValue(cChvRATX))
endIf		

return nVlrCal

/*/{Protheus.doc} desGLBPub
limpa variaveis publicas despesa

@author  PLS TEAM
@version P12
@since   15.11.05
/*/
function desGLBPub(nTp)
local cChvRATY := "Y" + "PLBD7RAT" + "_" + allTrim(str(thReadID())) + "_" + allTrim(getComputerName())
local cChvRATR := "R" + "PLBD7RAT" + "_" + allTrim(str(thReadID())) + "_" + allTrim(getComputerName())
local cChvRATT := "T" + "PLBD7RAT" + "_" + allTrim(str(thReadID())) + "_" + allTrim(getComputerName())
local cChvRATF := "F" + "PLBD7RAT" + "_" + allTrim(str(thReadID())) + "_" + allTrim(getComputerName())
local cChvRATC := "C" + "PLBD7RAT" + "_" + allTrim(str(thReadID())) + "_" + allTrim(getComputerName())

default nTp := 0

clearGlbValue(cChvRATY)
clearGlbValue(cChvRATR)
clearGlbValue(cChvRATT)
clearGlbValue(cChvRATF)

if nTp == 0 
	clearGlbValue(cChvRATC)
endIf

return

/*/{Protheus.doc} updEmp 

@author  PLS TEAM
@version P12
@since   15.11.05
/*/
function updEmp(aRecnoSM0)
local aArea 	:= getArea()
local oDlg 		:= nil
local cTitulo 	:= STR0011 //"Escolha a(s) Empresa(s) que será(ão) Atualizada(s)"
local lMark 	:= .f. 
local oOk 		:= loadBitMap(getResources(),"CHECKED")
local oNo 		:= loadBitMap(getResources(),"UNCHECKED")
local oChk 		:= nil
local nI 		:= 0
local aRecSM0 	:= {}

private lChk 	:= .f. 
private oLbx 	:= nil

dbSelectArea("SM0")
dbGotop()

aRecSM0 := FWLOADSM0()

for nI := 1 to  len(aRecSM0) step 1
    if aRecSM0[nI,1] == cEmpAnt
        aadd(aRecnoSM0,{lMark,aRecSM0[nI,1],aRecSM0[nI,6],aRecSM0[nI,2],aRecSM0[nI,3],aRecSM0[nI,4],aRecSM0[nI,5],aRecSM0[nI,7],aRecSM0[nI,12]})
    endIf
next

if  len(aRecnoSM0) == 0
    aviso(cTitulo,STR0012,{"Ok"}) //"Nao existe bancos a consultar"
    return 
endIf

oDlg := msDialog():new(0,0,240,700,cTitulo,,, .f. ,,,,,, .t. ,,, .f. )

oLbx := tWBrowse():new(10,10,430,95,,{" ",STR0013,STR0014,STR0015,STR0016,STR0017,STR0018,STR0014,STR0019},,oDlg,,,,,{|NROW,NCOL,NFLAGS|(aRecnoSM0[olBx:nAt,1]:=!aRecnoSM0[olBx:nAt,1],oLbx:REFRESH())},,,,,,, .f. ,, .t. ,, .f.)//"Grupo Emp","Descricao","Codigo","Empresa","Unidade","Filial","Descricao","recno" 

oLbx:setArray(aRecnoSM0)
oLbx:bLine 	:= {|| {iIf(aRecnoSM0[olBx:nAt,1],oOk,oNo), aRecnoSM0[olBx:nAt,2], aRecnoSM0[olBx:nAt,3], aRecnoSM0[olBx:nAt,4], aRecnoSM0[olBx:nAt,5], aRecnoSM0[olBx:nAt,6], aRecnoSM0[olBx:nAt,7], aRecnoSM0[olBx:nAt,8], allTrim(STR(aRecnoSM0[olBx:nAt,9]))}}
oChk 		:= tCheckBox():new(110,10,STR0022,{ | U | if( PCOUNT() == 0, lChk, lChk := U ) },oDlg,60,7,,{|| (aEval(aRecnoSM0,{|X|X[1]:=lChk}),oLbx:REFRESH())},,,,, .f. , .t. ,, .f.) //"Marca/Desmarca"

pixel := sButton():new(107,213,1,{||  oDlg:END()},oDlg, .t.)
oDlg:activate(oDlg:blClicked,oDlg:bMoved,oDlg:bPainted, .t. ,,,,oDlg:brClicked)

restarea(aArea)

return        

/*/{Protheus.doc} PLSCTBCABEC 

@author  PLS TEAM
@version P12
@since   15.11.05
/*/
function PLSCTBCABEC(nHdlPrv, cArquivo, lCriar, lCabecalho, cRotina)
local aArea := getArea()

lCriar 		:= iIf(lCriar == nil, .f. ,lCriar)
nHdlPrv 	:= headProva( cLote, cRotina, substr(cUsuario,7,6), @cArquivo, lCriar )
lCabecalho 	:= .t. 

restarea(aArea)

return 

/*/{Protheus.doc} PLSNAlias
Proteção para retornar o próximo alias disponivel no Banco

@author  PLS TEAM
@version P12
@since   15.11.05
/*/
function PLSNAlias()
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

/*/{Protheus.doc} PLSRACTL 
Rotina responsável por retornar o array com o alias e
recno presentes na CTL vinculados com o lançamento padrão

@author  PLS TEAM
@version P12
@since   15.11.05
/*/
function PLSRACTL(cLctoPadrao)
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

/*/{Protheus.doc} PLVLDISAPR
Distribui valor apresentado do bd6 no bd7
@author  PLS TEAM
@version P12
@since   27.10.16
/*/
function PLVLDISAPR(cAliasCAB,cMatricUsr,dDataCTB,cCodRda,dDatPro,cCodLoc,cChaveBD7)
local aArea			:= getArea()       
local aAreaBD6 		:= BD6->(getArea())
local aAreaBD7 		:= BD7->(getArea())
local nJ			:= 0     
local nVlrTotEve	:= 0
local nPercen		:= 0
local nRecAPRBD7	:= 0
local nTotPerCen	:= 0
local nPos			:= 0
local nVlTxApBD6	:= 0
local nVlTxInBD6	:= 0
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
local aDadUsr		:= {}
local aDadRDA		:= {}
local aMatTOTBD7	:= {}
local aPacote 		:= {0,0,{},""}
local lCirurgico	:= .f.
local lReembolso	:= .f.

if BD6->BD6_FASE == DIGITACAO
	
	aDadUsr := PLSGETUSR()
	
	if ( empty(aDadUsr) .or. aDadUsr[2] != cMatricUsr )	
		aDadUsr	:= PLSDADUSR(cMatricUsr,'1',.t.,dDataCTB)
	endIf

    aDadRDA := PLSGETRDA()
    	
	if ( empty(aDadRDA) .or. aDadRDA[2] != cCodRda )
	    aDadRDA := PLSDADRDA(plsIntPad(),cCodRda,'1',dDatPro,cCodLoc)  
    endIf

	if ( len(aDadUsr) > 0 .and. !aDadUsr[1]) .or. ( len(aDadRda) .and. !aDadRda[1] ) 
		FWLogMsg('WARN',, 'SIGAPLS', funName(), '', '01', 'problemas na aDatUsr ou aDadRda - chave [' +  BD7->(BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO) + '] ' , 0, 0, {})
		return	
	endIf
	
	BR8->( msSeek( xFilial("BR8") + cCodPad + cCodPro ) )
	  
	if !(cAliasCAB)->( msSeek( xFilial(cAliasCAB) + BD7->(BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO) ) )
		FWLogMsg('WARN',, 'SIGAPLS', funName(), '', '01', 'não encontrado cabecalho da guia - chave [' +  BD7->(BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO) + '] ' , 0, 0, {})
		return	
	endIf 
	
	cMatricUsr	:= (cAliasCAB)->&(cAliasCAB+"_OPEUSR") + (cAliasCAB)->&(cAliasCAB+"_CODEMP") + (cAliasCAB)->&(cAliasCAB+"_MATRIC") + (cAliasCAB)->&(cAliasCAB+"_TIPREG") + (cAliasCAB)->&(cAliasCAB+"_DIGITO")
				
	if cAliasCAB == 'BE4'
	
	   cRegAte 	:= "1" //regime internacao
	   cSigla  	:= (cAliasCAB)->&(cAliasCAB+"_SIGLA")
	   
	else
	
		if cTipoGuia $ ( G_SOL_INTER + "|" + G_RES_INTER )
			cRegAte := '1'
		else
			cRegAte := (cAliasCAB)->&(cAliasCAB+"_REGATE")
		endIf
	
		cSigla  := (cAliasCAB)->&(cAliasCAB+"_SIGEXE")
		
	endIf
	
	cTipoGuia:= (cAliasCAB)->&(cAliasCAB+"_TIPGUI")
	cOriMov	 := (cAliasCAB)->&(cAliasCAB+"_ORIMOV")
	
	if cTipoGuia == G_REEMBOLSO
		lReembolso := .t.
	endIf
	
	//internacao
	if cTipoGuia $ (G_RES_INTER + "|" + G_HONORARIO)  
		cRegInt := BE4->BE4_REGINT
	endIf	
	
	if BD6->(fieldPos('BD6_REGPAG')) > 0
		cRegPag := BD6->BD6_REGPAG
	endif
	
	if BD6->(fieldPos('BD6_REGCOB')) > 0
		cRegCob := BD6->BD6_REGCOB
	endif
	
	if &(cAliasCAB)->( fieldPos( cAliasCAB + "_TIPPAC" ) ) > 0
		cFinAte := (cAliasCAB)->&(cAliasCAB + "_TIPPAC")
	else
		cFinAte := getNewPar("MV_PLSTPAA","05")
	endif
	
	if &(cAliasCAB)->( fieldPos( cAliasCAB + "_TIPADM" ) ) > 0
		cTipAdm := (cAliasCAB)->&(cAliasCAB + "_TIPADM" )
	endif
	
	// Monta matriz rdas														
	aRdas := PLS720IBD7("0",0,BD6->BD6_CODPAD,BD6->BD6_CODPRO,"",;
	                    (cAliasCAB)->&(cAliasCAB+"_OPERDA"),(cAliasCAB)->&(cAliasCAB+"_CODRDA"),(cAliasCAB)->&(cAliasCAB+"_REGEXE"),;
	                    cSigla,(cAliasCAB)->&(cAliasCAB+"_ESTEXE"),(cAliasCAB)->&(cAliasCAB+"_CDPFRE"),;
	                    (cAliasCAB)->&(cAliasCAB+"_CODESP"),(cAliasCAB)->&(cAliasCAB+"_CODLOC"),;
	                    "3",BD6->BD6_SEQUEN,cOriMov,cTipoGuia)
	
	// Se e cirurgico ou nao													
	lCirurgico := (BR8->BR8_TIPEVE == "2") //1=Clinico;2=Cirurgico;3=Ambos
	
	if PLSALIASEXI("B43")
	   
		aRetB43 := PlRetPac((cAliasCAB)->&(cAliasCAB+"_OPERDA"),(cAliasCAB)->&(cAliasCAB+"_CODRDA"),cCodPad,cCodPro,nil,(cAliasCAB)->&(cAliasCAB+"_DATPRO"))
		
		for nJ := 1 To len(aRetB43)
		
			aadd(aPacote[3],{aRetB43[nJ][1],aRetB43[nJ][2],aRetB43[nJ][5],aRetB43[nJ][4],aRetB43[nJ][6],aRetB43[nJ][9]})
			
			aPacote[1] += aRetB43[nJ][5]
			aPacote[2] += aRetB43[nJ][4]
			aPacote[4] := aRetB43[nJ][10]
		next
			
	endIf
	
	//Calcula o valor do procedimento				
	aValor := PLSCALCEVE(BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_MESPAG,BD6->BD6_ANOPAG,BD6->BD6_OPEORI,;
						  BD6->BD6_CODRDA,BD6->BD6_CODESP,iIf(len(aDadRda)>0,aDadRda[21],''),BD6->BD6_CODLOC,;
						  BD6->BD6_QTDPRO,BD6->BD6_DATPRO,iIf(len(aDadUsr),aDadUsr[48],''),(cAliasCAB)->&(cAliasCAB+"_PADINT"),;
						  cRegAte,BD6->BD6_VLRAPR,aDadUsr,(cAliasCAB)->&(cAliasCAB+"_PADCON"),;
						  {},nil,nil,nil,nil,BD6->BD6_HORPRO,aRdas,nil,BD6->BD6_PROREL,BD6->BD6_PRPRRL,{},;
						  lReembolso,BD6->BD6_DATPRO,substr(strtran(BD6->BD6_HORPRO,':',""),1,4),{},cTipoGuia,;
						  .f.,BD6->BD6_VLRAPR,{},nil,lCirurgico,BD6->BD6_PERVIA,cRegPag,cRegCob,BD6->BD6_QTDPRO,;
						  nil,aPacote, BD7->(BD7_CODOPE + BD7_CODLDP + BD7_CODPEG + BD7_NUMERO + BD7_ORIMOV),;
						  BD6->BD6_SEQUEN, nil, nil, cRegInt, cFinAte, nil, nil, nil, .f., nil, cTipAdm, {}, , BD6->BD6_RDAEDI)
	
	if len(aValor) > 0
	
		aAux	 	:= aValor[1]
		nVlrTotEve 	:= aValor[2]					  
		
		//distribui o valor apresentado do bd6 na bd7 conforme valor apresentado
		if nVlrTotEve > 0
		
			plTRBBD7("TRBBD7", BD6->BD6_CODOPE, BD6->BD6_CODLDP, BD6->BD6_CODPEG, BD6->BD6_NUMERO, BD6->BD6_ORIMOV, BD6->BD6_SEQUEN)
					
			while ! TRBBD7->(eof())

				BD7->( dbGoTo( TRBBD7->REC ) )
			
			    nPos := ascan(aAux,{|x| allTrim(x[1]) == allTrim(BD7->BD7_CODUNM)})	
			
				if nPos > 0 .and. len(aAux[nPos][5]) > 0 
					
					PLDISBD7(nVlrTotEve, aAux[nPos][5][1][4])
					
					//guarda total do bd7 para posterior conferencia
					getTotBD7(aMatTOTBD7)
					
				else
					FWLogMsg('WARN',, 'SIGAPLS', funName(), '', '01',STR0020 + BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN) + STR0021 + allTrim(BD7->BD7_CODUNM) + ']' , 0, 0, {})//'Unidade não encontrada ou valor não definido na composição do evento! guia [' ##'] unidade ['
				endIf
				 	
			TRBBD7->(dbSkip())
			endDo
			
			TRBBD7->(dbCloseArea())

		endIf
	else
		FWLogMsg('WARN',, 'SIGAPLS', funName(), '', '01','problemas na PLSCALCEVE - chave [' +  BD7->(BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO) + '] ' , 0, 0, {})
	endIf		
	
else

	BD7->( msSeek(cChaveBD7) )
	
	while ! BD7->(eof()) .and. BD7->(BD7_FILIAL+BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_SEQUEN) == cChaveBD7
	
		if BD7->BD7_PERCEN > 0
	
			PLDISBD7(BD6->BD6_VLRBPR, BD7->BD7_VLRBPR)
			
			//guarda total do bd7 para posterior conferencia
			getTotBD7(aMatTOTBD7)
			
		endIf	
			 	
	BD7->(dbSkip())
	endDo
	
endIf

//verifica se o total do BD7 esta igual ao BD6 e ajusta
if len(aMatTOTBD7) > 0
	setAjuGUI(aMatTOTBD7)
endIf

BD6->( restArea(aAreaBD6) )
BD7->( restArea(aAreaBD7) )

restArea(aArea)

return

/*/{Protheus.doc} PLSLogCTB
Log da contabilidade

@author  PLS TEAM
@version P12
@since   15.11.05
/*/
function PLSLogCTB(cRotina)
return cRotina + "_" + dtos(Date()) + "_" + allTrim(Str(thReadID())) + "_" + allTrim(getComputerName()) + ".LOG" 

/*/{Protheus.doc} plsHorLOG
Log da contabilidade

@author  PLS TEAM
@version P12
@since   15.11.05
/*/
function plsHorLOG(cId, lExibe)
local nPos 		:= -1
local nPosEmpty	:= 0
local nI		:= 0
local cFileName := ""

default lExibe 	:= .f.

if !lExibe

	nPos := aScan(__aMatLOG, {|x| allTrim(x[1]) == allTrim(cId) })

	if nPos > 0
		nPosEmpty := aScan(__aMatLOG, {|x| allTrim(x[1]) == allTrim(cId) .and. empty(x[3]) } )
	endIf	
	
	if nPos == 0 .or. (nPos > 0 .and. nPosEmpty == 0)
		
		aadd(__aMatLOG, { allTrim(cId), time(), '', '', seconds(), 0 } )
	
	elseIf nPosEmpty > 0

		__aMatLOG[nPosEmpty,3] := time() 	
		__aMatLOG[nPosEmpty,6] := seconds() 	

		__aMatLOG[nPosEmpty,4] := allTrim(cValToChar(__aMatLOG[nPosEmpty,6] - __aMatLOG[nPosEmpty,5]))
		__aMatLOG[nPosEmpty,4] := __aMatLOG[nPosEmpty,4] + space( 5 - len(__aMatLOG[nPosEmpty,4]) ) 	
	
	endIf
	
else
	
	cFileName := "PLSCTLOG_" + cValToChar(seconds()) + ".LOG" 
	
	aSort(__aMatLOG,,,{|x,y| x[1]+x[4] < y[1]+y[4] })
	
	for nI := 1 to len(__aMatLOG)
		plsLogFil( allTrim(__aMatLOG[nI,1]) + space(50 - len(allTrim(__aMatLOG[nI,1])) ) + ": Segundo(s): " +  __aMatLOG[nI,4] + ' - inicio: ' + __aMatLOG[nI,2] + ' fim: ' + __aMatLOG[nI,3]  ,cFileName)
	next
	
	__aMatLOG := {}
		
endIf
	
return

/*/{Protheus.doc} plGetTC
retorna campos conforme SX para usar na tcSetField

@author  PLS TEAM
@version P12
@since   15.11.05
/*/
function plGetTC(cAlias,cCampos)
local nX		:= 0
local nI		:= 0
local aStr		:= {}
local aStruct 	:= {}
local aAlias	:= strTokArr( cAlias, "," )

if select('SX2') > 0

	for nI := 1 to len(aAlias)
		
		cAlias := aAlias[nI]
		
		aStr := (cAlias)->(dbStruct())
		
		for nX := 1 to len(aStr)
			
			if aStr[nX][2] != "C" .and. aStr[nX][1] $ cCampos
				aAdd(aStruct, aClone(aStr[nX]) )
			endIf
			
		next nX
		
	next	
	
endIf

return aStruct

/*/{Protheus.doc} valBruto
Obtem o valor bruto do titulo
@author TOTVS
@since 02/09/2016
/*/
static function valBruto(cAlias)
local nValBruto  := 0
local lIsIssBx	 := findFunction("IsIssBx")
local lIRPFBaixa := iIf( cPaisLoc == "BRA", SA2->A2_CALCIRF == "2", .f.) 	
local lCalcIssBx :=	iIf(lIsIssBx, isIssBx("P"), superGetMv("MV_MRETISS",.f.,"1") == "2" )
local lInssBx 	 :=	superGetMv("MV_INSBXCP",.f.,"2") == "1"                
local nVlrIR	 := 0
local nVlrINSS	 := 0

//Contas a Pagar 
if cAlias == 'SE2'
	
	//IRRF	
	nVlrIR := iIf(lIRPFBaixa,SE2->E2_VRETIRF,SE2->E2_IRRF)
	nVlrIR := iIf( nVlrIR >= getNewPar("MV_VLRETIR",10), nVlrIR, 0)	
	
	//INSS
	nVlrINSS := iIf(lInssBx,SE2->E2_VRETINS,SE2->E2_INSS)
	nVlrINSS := iIf( nVlrINSS >= getNewPar("MV_VLRETIN",10), nVlrINSS, 0)	
	
	nValBruto := SE2->E2_VALOR
	nValBruto += nVlrIR
	nValBruto += nVlrINSS
	nValBruto += iIf(lCalcIssBx,SE2->E2_VRETISS,SE2->E2_ISS)
	
//Contas a Receber
elseIf cAlias == 'SE1'

	nValBruto := SE1->E1_VALOR
	nValBruto += SE1->E1_VRETIRF
	nValBruto += SE1->E1_VRETISS
	
endIf

return nValBruto