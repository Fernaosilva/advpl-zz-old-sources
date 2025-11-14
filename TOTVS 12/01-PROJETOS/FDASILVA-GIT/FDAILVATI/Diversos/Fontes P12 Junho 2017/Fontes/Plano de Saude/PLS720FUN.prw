#INCLUDE "PROTHEUS.CH"
#INCLUDE "PLSMGER.CH"
#INCLUDE "PLSA720.CH"

#define K_Cancel   8
#define K_Bloqueio 9
#define K_Desbloq  10

#define MUDFASGUIA "1"
#define MUDFASEPEG "2"
#define RETORNAFASE "3"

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

#define __aCdCri032 {"540",STR0001} //"Erro controlado SIGAPLS."
#define __aCdCri049 {"020",STR0002} //"O valor contratato e diferente do valor informado/apresentado."
#define __aCdCri087 {"053",STR0004} //"A quantidade autorizada e diferente da quantidade apresentada/cobrada pela operadora destino."
#define __aCdCri088 {"054",STR0005} //"O usuario autorizado e diferente do usuario que esta sendo cobrado pela operadora destino."
#define __aCdCri089 {"055",STR0006} //"A Data/Hora autorizada e diferente da Data/Hora apresentada/cobrada pela operadora destino."
#define __aCdCri091 {"057",STR0007} //"Usuario importado invalido. Deve ser alterado o usuario para o correto ou glosada a nota."
#define __aCdCri099 {"063",STR0133} //"Participacao de servico informada invalida."
#define __aCdCri215 {"09B",STR0139} //"Participacao informada nao existe para este procedimento"
#define __aCdCri223 {"590",STR0141} //"Unidade com bloqueio automático pela BD3."
#define __aCdCri227 {"592",STR0142} //"Bloqueio da cobranca da PF, porque o pagamento sera feito diretamente a RDA" 

static aCampBD7  := {'BD7_VLRBPF','BD7_VLRBPR','BD7_VLRGLO','BD7_VLRMAN','BD7_VLRPAG','BD7_VLRTPF'}
static aCampBD6  := {'BD6_VLRBPF','BD6_VLRBPR','BD6_VLRGLO','BD6_VLRMAN','BD6_VLRPAG','BD6_VLRPF','BD6_VLRTPF'}

/*/{Protheus.doc} vldDoppler
Tratamento para doppler (Abrir os lancamentos do doppler)
@type function
@author PLSTEAM
@since 26.12.16
@version 1.0
/*/
function dopplerBD7()
local cSequen   	:= BD6->BD6_SEQUEN
local cOldCodPro	:= BD6->BD6_CODPRO
local cChaveAnt		:= ""
local cChaveAntI	:= ""
local cMVPLSUNCD	:= getNewPar("MV_PLSUNCD","FIL")
local nPercCalc 	:= BD6->BD6_PRPRRL
local nVlrEvt		:= 0
local nVlrMAN		:= 0
local nVlrBPR		:= 0
local nAux			:= 0
local lCalcDop		:= .f.
local lFindBD6		:= .f.
local lAchouCmp		:= .f.
local lBD6_SEQREL 	:= BD6->(fieldPos("BD6_SEQREL")) > 0
local aAreaBD6  	:= BD6->(getArea())
local aAreaBD7  	:= {}
local aRegsSalv		:= {}
local aStrucBD7 	:= BD7->(DbStruct())
	
BD7->(dbSetOrder(1))
if BD7->(MsSeek(xFilial("BD7")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)))
	
	while ! BD7->(eof()) .And. BD7->(BD7_FILIAL+BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_SEQUEN) == xFilial("BD7")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)
		
		if allTrim(BD7->BD7_CODUNM) $ "DOP"
			lCalcDop := .t.
		exit
		endIf
		
	BD7->(dbSkip())
	endDo
	
endIf

if lBD6_SEQREL

	cChaveAnt := BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQREL+BD6_CDPDRC+BD6_PROREL)
	BD6->(dbSetOrder(1))//BD6_FILIAL + BD6_CODOPE + BD6_CODLDP + BD6_CODPEG + BD6_NUMERO + BD6_ORIMOV + BD6_SEQUEN + BD6_CODPAD + BD6_CODPRO
	
else

	cChaveAnt := BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_CDPDRC+BD6_PROREL)
	BD6->(dbSetOrder(6))//BD6_FILIAL + BD6_CODOPE + BD6_CODLDP + BD6_CODPEG + BD6_NUMERO + BD6_ORIMOV + BD6_CODPAD + BD6_CODPRO
	
endIf

// Verifica se acha o procedimento relacionado
if lCalcDop
	
	cChaveAntI := BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_CDPDRC+BD6_PROREL)
	
	if BD6->( MsSeek(xFilial("BD6")+cChaveAnt) )
		lFindBD6 := .t.
	else
	
		cONout("Procedimento Relacionado não encontrado - ["+cChaveAnt+"]")
		
		BD6->(dbSetOrder(6))//BD6_FILIAL + BD6_CODOPE + BD6_CODLDP + BD6_CODPEG + BD6_NUMERO + BD6_ORIMOV + BD6_CODPAD + BD6_CODPRO
		if BD6->( MsSeek(xFilial("BD6")+cChaveAntI) )
			
			lFindBD6 := .t.
			
		else
		
			cONout("Procedimento Relacionado não encontrado - ["+cChaveAntI+"]")
			
			BD6->(restArea(aAreaBD6))
			
		endIf
		
	endIf
	
endIf

if lCalcDop .and. lFindBD6
	
	//Recalcula nVlrEvt
	BD7->(dbSetOrder(1))
	if BD7->(MsSeek(xFilial("BD7")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)))
		
		nVlrEvt := 0.00
		
		while ! BD7->(eof()) .and. BD7->(BD7_FILIAL+BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_SEQUEN) == ;
								   xFilial("BD7")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)
			
			if ! (allTrim(BD7->BD7_CODUNM) $ cMVPLSUNCD)
				nVlrEvt += (BD7->BD7_VLRMAN * nPercCalc) / 100
			endIf
			
		BD7->(dbSkip())
		endDo
		
	endIf
	
	if BD7->(MsSeek(xFilial("BD7")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)))
		
		while ! BD7->(eof()) .and. BD7->(BD7_FILIAL+BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_SEQUEN) == xFilial("BD7")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)
			
			if ! ( allTrim(BD7->BD7_CODUNM) $ cMVPLSUNCD )
				
				lAchouCmp 	:= PLCOMPOSI(BD7->BD7_CODRDA, BD7->BD7_CODPAD, BD7->BD7_CODPRO, BD6->BD6_CODLOC + BD6->BD6_lOCAL, BD7->BD7_CODESP, BD7->BD7_CODUNM)
				
				aAreaBD7	:= BD7->(getArea())
				aRegsSalv 	:= {}
				
				nVlrMAN := (BD7->BD7_VLRMAN * nPercCalc) / 100
				nVlrBPR := (BD7->BD7_VLRBPR * nPercCalc) / 100
				
				for nAux := 1 to len(aStrucBD7)
					aadd(aRegsSalv,{"BD7->" + aStrucBD7[nAux,1], &("BD7->" + aStrucBD7[nAux,1]) } )
				next
				
				//inclusao de novo BD7
				BD7->(recLock("BD7",.T.))
				
					for nAux := 1 to len(aRegsSalv)
						&(aRegsSalv[nAux,1]) := aRegsSalv[nAux,2]
					next
					
					BD7->BD7_FILIAL := xFilial("BD7")

					BD7->BD7_SEQUEN := cSequen
					BD7->BD7_CODPRO := cOldCodPro
					
					if !lAchouCmp
						BD7->BD7_VLRBPR := nVlrBPR
						BD7->BD7_VLRMAN := nVlrMAN
						BD7->BD7_VLRPAG := BD7->BD7_VLRMAN
					else
						BD7->BD7_VLRBPR := 0
						BD7->BD7_VLRMAN := 0
						BD7->BD7_VLRPAG := 0
					endIf

					BD7->BD7_CODOPE := BD6->BD6_CODOPE
					BD7->BD7_CODLDP := BD6->BD6_CODLDP
					BD7->BD7_CODPEG := BD6->BD6_CODPEG
					BD7->BD7_NUMERO := BD6->BD6_NUMERO
					BD7->BD7_ORIMOV := BD6->BD6_ORIMOV
				BD7->(msUnLock())
				
				BD7->(restArea(aAreaBD7))
				
			endIf
			
		BD7->(dbSkip())
		endDo
		
	endIf
	
	BD6->(restArea(aAreaBD6))
	
	if BD7->(MsSeek(xFilial("BD7")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)))
		
		while ! BD7->(eof()) .And. BD7->(BD7_FILIAL+BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_SEQUEN) == xFilial("BD7")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)
			
			if allTrim(BD7->BD7_CODUNM) $ "DOP"
			
				BD7->(recLock("BD7",.F.))
					BD7->(DbDelete())
				BD7->(msUnLock())
				
			endIf
			
		BD7->(dbSkip())
		endDo
		
	endIf
	
endIf
	
return


/*/{Protheus.doc} getValBD7
Retorna o valor correto base pagamento, acrescimo e desconto...
@type function
@author PLSTEAM
@since 26.12.16
@version 1.0
/*/
function getValBD7(nVlrBPR, nVlrApr, nTotCenPTU, lRecGlo)
local nVlrMAN		:= 0
local nVlrGlo		:= 0
local lBAU_TPCALC 	:= BAU->(fieldPos("BAU_TPCALC")) > 0

//neste ponto VLRAPR esta multiplicado pela quantidade
if nVlrApr > 0
	
	if lRecGlo
		
		nVlrMAN := nVlrApr
				
	//1=Menor Valor; 2=Valor Contratado; 3=Valor Apresentado	
	elseIf lBAU_TPCALC
		
		if BAU->BAU_TPCALC $ "'', 1"
			
			if nVlrApr < nVlrBPR
				nVlrMAN := nVlrApr
			else
				nVlrMAN := nVlrBPR
				nVlrGlo := nVlrApr - nVlrBPR	
			endIf
			
		elseIf BAU->BAU_TPCALC $ "2"
			
			nVlrMAN := nVlrBPR
				
		elseIf BAU->BAU_TPCALC $ "3"
			
			nVlrMAN := nVlrApr
			
		endIf
		
	else
	
		if nVlrApr < nVlrBPR
			
			nVlrMAN := nVlrApr
			
		else
			
			// MV_PLCEPTU - Solicitacao da Vale do Sinos para indicar quantidade
			// de centavos para tolerancia no PTU A500
			if !empty(BD7->BD7_SEQIMP) .and. (nTotCenPTU <> 0) .and. ((nVlrApr - nVlrBPR) <= (nTotCenPTU/100) )
				nVlrMAN := nVlrApr
			else
				nVlrMAN := nVlrBPR
				nVlrGlo := nVlrApr - nVlrBPR
			endIf
			
		endIf
		
	endIf
else
	nVlrMAN	:= nVlrBPR
endIf	
				
return({ nVlrMAN, nVlrGlo })

/*/{Protheus.doc} getACDE
Verifica se existe acrescimo ou decrescimo
@type function
@author PLSTEAM
@since 26.12.16
@version 1.0
/*/
function getACDE(nVlrMAN, nDesconto)
local nAcrescimo	:= 0
local nTTVlrDes		:= 0
local nValDes		:= 0
local lBD6_VLRDES 	:= BD6->(fieldPos("BD6_VLRDES")) > 0
local lBC1_DATBLO 	:= BC1->(fieldPos("BC1_DATBLO")) > 0
local lBC1_PERACR 	:= BC1->(fieldPos("BC1_PERACR")) > 0

//Corpo clinico
BC1->(DbSetOrder(1))
If BC1->(MsSeek(xFilial("BC1")+BD6->(BD6_CODRDA+BD6_CODLOC+BD6_CODESP+BD7->BD7_CDPFPR))) .and. BC1->BC1_PERDES > 0
	
	nDesconto := BC1->BC1_PERDES
				
	if (lBC1_DATBLO .and. empty(BC1->BC1_DATBLO) .or. BC1->BC1_DATBLO > dDatPro) .or. !lBC1_DATBLO
		
		nValDes := ( ( nVlrMAN * nDesconto ) / 100 )
		
		nTTVlrDes 	+= nValDes
		nVlrMAN 	-= nValDes
		
	endIf
	
else

	if nDesconto > 0 
		
		nValDes := ( ( nVlrMAN * nDesconto ) / 100 )
		
		nTTVlrDes 	+= nValDes
		nVlrMAN		-= nValDes
		
	endIf
		
endIf

// Verifica se tem percentual de acrescimo p/ este corpo clinico...
if lBC1_PERACR .and. BC1->(MsSeek(xFilial("BC1")+BD6->(BD6_CODRDA+BD6_CODLOC+BD6_CODESP+BD7->BD7_CDPFPR))) .and. BC1->BC1_PERACR > 0
	
	nAcrescimo := BC1->BC1_PERACR

	if (lBC1_DATBLO .and. empty(BC1->BC1_DATBLO) .or. BC1->BC1_DATBLO > dDatPro) .or. !lBC1_DATBLO
		nVlrMAN += ( ( nVlrMAN * nAcrescimo ) / 100 )
	endIf
	
else
	nAcrescimo := 0
endIf	

//atualiza o desconto na bd6
if nTTVlrDes > 0 .and. lBD6_VLRDES

	BD6->(recLock("BD6",.F.))
		BD6->BD6_VLRDES := nTTVlrDes
	BD6->(msUnLock())

endIf

return( { nVlrMAN, nDesconto, nAcrescimo })

/*/{Protheus.doc} setDisBD7
distribuicao de valores de pagamento na BD7
@type function
@author PLSTEAM
@since 26.12.16
@version 1.0
/*/
static function setDisBD7(nAux, aAux, nVlrBPRBD6, nVlrMANBD6, nVlrGLOBD6, nVlrAPRBD6, nPrTxPag, dDatPro, nDifUs, nVlrDifUs,;
						  nDesconto, nAcrescimo, nQtdCH, aCri, aUnidsBlo, lFlag, lBloPag, aMatTOTBD7, cLocalExec, nPerInss)
local nInd 			:= 0
local nforUnd		:= 0
local nVlrMANBlo	:= 0
local nVlrGLOBlo	:= 0
local nPercen		:= 0

local cKeyAux		:= ""
local cCodUnd		:= ""
local aRetUnd		:= {}
local aRet			:= {}
local lFoundBD7		:= .f.
local lAchouCmp		:= .f.
local lUnlGlosa	  	:= getNewPar("MV_PLTPUNL",.F.) //Determina que mesmo for tipo de participação 'UNL' devemos Apresentar o Valor de Glosa para analise no Contas Medicas

local lBD7_VTXPCT 	:= BD7->(fieldPos("BD7_VTXPCT")) > 0
local lBD7_PRTXPG 	:= BD7->(fieldPos("BD7_PRTXPG")) > 0
local lBD7_VLRGTX 	:= BD7->(fieldPos("BD7_VLRGTX")) > 0
local lBD7_VLTXPG 	:= BD7->(fieldPos("BD7_VLTXPG")) > 0

local lBD7_PEINPT 	:= BD7->(fieldPos("BD7_PEINPT")) > 0
local lBD7_VLINPT 	:= BD7->(fieldPos("BD7_VLINPT")) > 0
local lBD7_GLINPT 	:= BD7->(fieldPos("BD7_GLINPT")) > 0

local lBD7_TIPCOE 	:= BD7->(fieldPos("BD7_TIPCOE")) > 0
local lBD7_FATMUL 	:= BD7->(fieldPos("BD7_FATMUL")) > 0
local lBD7_REFTDE 	:= BD7->(fieldPos("BD7_REFTDE")) > 0
local lBD7_TIPEVE 	:= BD7->(fieldPos("BD7_TIPEVE")) > 0
local lBD7_UTHRES 	:= BD7->(fieldPos("BD7_UTHRES")) > 0
local lBD7_VLRDIF 	:= BD7->(fieldPos("BD7_VLRDIF")) > 0
local lBD7_TPUSDF 	:= BD7->(fieldPos("BD7_TPUSDF")) > 0
local lBD7_USDIF  	:= BD7->(fieldPos("BD7_USDIF"))  > 0
local lBD7_CONSFT 	:= BD7->(fieldPos("BD7_CONSFT")) > 0
local lBD7_DSCCLI 	:= BD7->(fieldPos("BD7_DSCCLI")) > 0
local lBD7_ACCCLI 	:= BD7->(fieldPos("BD7_ACCCLI")) > 0

for nInd := 1 to len(aAux[nAux,5])
			
	cKeyAux   := iIf(allTrim(aAux[nAux,1]) $ getNewPar("MV_PLSCAUX","AUX"),strZero(aAux[nAux,5,nInd,3],2),"")
	cCodUnd   := aAux[nAux,1]
	
	lFoundBD7 := BD7->(MsSeek(xFilial("BD6")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN + cCodUnd + cKeyAux)))
	
	if ! lFoundBD7
		
		aRetUnd := PLSA720UND(cCodUnd)
		
		for nforUnd := 1 to len(aRetUnd)
			
			cCodUnd   := aRetUnd[nforUnd]
			
			lFoundBD7 := BD7->(MsSeek(xFilial("BD6")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN + cCodUnd + cKeyAux)))
			
			if lFoundBD7
				Exit
			endIf
			
		next
		
	endIf
	
	if lFoundBD7
		
		// Define valores default para os parametros...
		if empty(aAux[nAux,4])
		
			lAchouCmp := PLCOMPOSI(BD7->BD7_CODRDA, BD7->BD7_CODPAD, BD7->BD7_CODPRO, BD6->BD6_CODLOC + BD6->BD6_local, BD7->BD7_CODESP, BD7->BD7_CODUNM)
			
			// Grava valor no bd7
			BD7->( RecLock("BD7",.F.) )
			
			//verificar uma forma de saber se a unidade esta bloqueiada
			if BD7->BD7_BLOPAG <> '1' .and. (lBloPag .or. len(aUnidsBlo) > 0) 
				
				PLSPOSGLO(PLSINTPAD(),__aCdCri223[1],__aCdCri223[2],cLocalExec,"1")

				if lBloPag .or. aScan(aUnidsBlo,{|x| x[1] == BD7->BD7_CODUNM .and. x[2] == BD7->BD7_NLANC}) > 0
				 
					BD7->BD7_BLOPAG := "1"
					BD7->BD7_MOTBLO := __aCdCri223[1]
					BD7->BD7_DESBLO := PLSBCTDESC()
					
				endIf	
				
			endIf	
			
			if !lAchouCmp
				
				BD7->BD7_ALIAUS := aAux[nAux,5,nInd,2]
				BD7->BD7_PERHES := aAux[nAux,17]

				nPercen	:= ( aAux[nAux,5,nInd,4] / nVlrBPRBD6 ) * 100
				
				//e preciso pegar da nVlrMANBD6 pois pode ter valor apresentado
				BD7->BD7_PERCEN := nPercen
				BD7->BD7_VLRBPR := aAux[nAux,5,nInd,4]
				BD7->BD7_VLRMAN := (nVlrMANBD6 * nPercen) / 100 
				BD7->BD7_VLRGLO	:= (nVlrGLOBD6 * nPercen) / 100
				
				if empty(BD7->BD7_SEQIMP)
					BD7->BD7_VLRAPR	:= (nVlrAPRBD6 * nPercen) / 100
				endIf
							
				if lBD7_VLTXPG .and. lBD7_VLRGTX .and. lBD7_PRTXPG .and. nPrTxPag > 0 

					BD7->BD7_PRTXPG := nPrTxPag

					BD7->BD7_VLTXPG := (BD7->BD7_VLRMAN * nPrTxPag) / 100
					
					if empty(BD7->BD7_SEQIMP)
						BD7->BD7_VLTXAP := (BD7->BD7_VLRAPR * nPrTxPag) / 100
					endIf
					
					BD7->BD7_VLRGTX := 0
					
					if BD7->BD7_VLTXAP > 0 .and. (BD7->BD7_VLTXAP * BD6->BD6_QTDPRO) > BD7->BD7_VLTXPG
						BD7->BD7_VLRGTX := (BD7->BD7_VLTXAP * BD6->BD6_QTDPRO) - BD7->BD7_VLTXPG
					endIf
					
				endIf

				BD7->BD7_VLRPAG := BD7->BD7_VLRMAN + BD7->BD7_VLTXPG

				//inss patronal
				if  lBD7_PEINPT .and. lBD7_VLINPT .and. lBD7_GLINPT .and. nPerInss > 0 

					BD7->BD7_PEINPT := nPerInss
					BD7->BD7_GLINPT := (BD7->BD7_VLRGLO * nPerInss) / 100
					BD7->BD7_VLINPT := (BD7->BD7_VLRPAG * nPerInss) / 100

				endIf
				
				//valor contratado
				if lBD7_VTXPCT
					BD7->BD7_VTXPCT := (BD7->BD7_VLRBPR * nPrTxPag) / 100
				endIf
				
				if lBD7_DSCCLI
					BD7->BD7_DSCCLI := nDesconto
				endIf
				
				if lBD7_ACCCLI
					BD7->BD7_ACCCLI := nAcrescimo
				endIf

				if allTrim(BD7->BD7_CODUNM) $ getNewPar("MV_PLSCPA","PA")
					
					BD7->BD7_COEFUT := aAux[nAux,5,nInd,3]
					
				elseif allTrim(BD7->BD7_CODUNM) $ getNewPar("MV_PLSCAUX","AUX")
					
					BD7->BD7_COEFUT := aAux[nAux,5,nInd,1]
					
				else
					
					BD7->BD7_COEFUT := aAux[nAux,5,nInd,3]
					
				endIf
				
			else
				
				BD7->BD7_COEFUT := 0
				BD7->BD7_VLRPAG := 0
				BD7->BD7_VLRMAN := 0
				BD7->BD7_VLRBPR := 0
				BD7->BD7_VLRGLO := 0
				
			endIf
			
			if lBD7_TIPCOE
				BD7->BD7_TIPCOE := aAux[nAux,5,nInd,7]
			endIf
			
			BD7->BD7_FASE   := BD6->BD6_FASE
			BD7->BD7_SITUAC := BD6->BD6_SITUAC
			BD7->BD7_CODPAD := BD6->BD6_CODPAD
			BD7->BD7_CODPRO := BD6->BD6_CODPRO
			
			if lBD7_FATMUL
				BD7->BD7_FATMUL := aAux[nAux,5,nInd,6]
			endIf
			
			if BE4->BE4_REGINT $ getNewPar("MV_FTREGI","")
				BD7->BD7_FATMUL := 1
			endIf
			
			if lBD7_REFTDE
				
				if allTrim(BD7->BD7_CODUNM) $ getNewPar("MV_PLSCAUX","AUX")
					
					BD7->BD7_REFTDE := (BD7->BD7_COEFUT / 100) * nQtdCH
					
				elseif allTrim(BD7->BD7_CODUNM) $ getNewPar("MV_PLSCRCC","RCC")
					
					BD7->BD7_REFTDE := aAux[nAux,9]
					
				elseif allTrim(BD7->BD7_CODUNM) $ getNewPar("MV_PLSCPA","PA")
					
					BD7->BD7_REFTDE := aAux[nAux,5,nInd,1]
					
				//nao necessario criar mais um parametro no sistema
				elseif allTrim(BD7->BD7_CODUNM) $ "PPM"
					
					BD7->BD7_REFTDE := aAux[nAux,5,nInd,1]
					
				else
					
					if len(aAux[nAux]) >= 9
						BD7->BD7_REFTDE := aAux[nAux,9]
					endIf
					
				endIf
				
			endIf
			
			if lBD7_TIPEVE
				BD7->BD7_TIPEVE := if(BAU->BAU_COPCRE == "1","1","2")
			endIf
			
			if lBD7_UTHRES .and. len(aAux[nAux,5,nInd]) >= 11
				BD7->BD7_UTHRES := aAux[nAux,5,nInd,11]
			endIf
			
			if nDifUs <> 1 .and. lBD7_TIPCOE .and. lBD7_USDIF .and. lBD7_VLRDIF .and. lBD7_REFTDE .and. lBD7_TPUSDF .and. subStr(BD7->BD7_TIPCOE,1,3) == "U.S"
				
				BD7->BD7_USDif  := nVlrDifUs
				BD7->BD7_VLRDif := (BD7->BD7_REFTDE * nVlrDifUs) * BD7->BD7_FATMUL
				BD7->BD7_TPUSDF := iIf( nVlrDifUs > BD7->BD7_COEFUT, "2", "1" )
				
			endIf

			if lBD7_CONSFT .and. len(aAux[nAux]) > 13
				BD7->BD7_CONSFT := iIf( empty(aAux[nAux,14]),"0",aAux[nAux,14])
			endIf
			
			BD7->(MsUnLock())
			
		endIf
		
	endIf
	
	//guarda total do bd7 para posterior conferencia
	getTotBD7(aMatTOTBD7)

	if BD7->BD7_BLOPAG == '1'
		nVlrMANBlo += BD7->BD7_VLRMAN
		nVlrGLOBlo += BD7->BD7_VLRGLO
	endIf

	if PlQuatroCasas(aCampBD7,"BD7")
		
		PLSPOSGLO(PLSINTPAD(),__aCdCri032[1],__aCdCri032[2],cLocalExec,"0")
		
		aadd(aCri[2],{__aCdCri032[1],PLSBCTDESC(),"",BCT->BCT_NIVEL,BCT->BCT_TIPO,BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_SEQUEN,BD6->BD6_DESPRO})
		aadd(aCri[2],{""   ,STR0056              ,"","","",BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_SEQUEN,BD6->BD6_DESPRO}) //"Campos do BD7 preenchidos com quatro casas decimais."
		
		lFlag := .t.
		
	endIf

	// Determina que mesmo for tipo de participação 'UNL' devemos Apresentar o Valor de Glosa para analise no Contas Medicas
	if lUnlGlosa .and. PLSPOSGLO(PLSINTPAD(),__aCdCri215[1],__aCdCri215[2],cLocalExec)
		
		if BD7->BD7_CODUNM  == "UNL"

			aadd(aCri[2],{__aCdCri215[1],PLSBCTDESC(),"",BCT->BCT_NIVEL,BCT->BCT_TIPO,BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_SEQUEN,BD6->BD6_DESPRO})
			
			lFlag := .t.
			
		endIf
		
	endIf
	
next

return( { nVlrMANBlo, nVlrGLOBlo } )

/*/{Protheus.doc} PL720GPG
Calcula valor de pagamento
@type function
@author TOTVS
@since 13.02.03
@version 1.0
/*/
function PL720GPG(aAux, nVlrBPRBD6, clocalExec, nPercHEsp, aUnidsBlo, nPrTxPag, aCri, nDifUs, nVlrDifUs, aBDXSeAnGl, lRecGlo, lBloPag, cTipoGuia, nPerInss)
local nAux			:= 0
local nInd      	:= 0
local nQtdCH    	:= 0
local nTotCenPTU	:= getNewPar("MV_PLCEPTU",0)
local nRecBD7 		:= 0

local nTTVlrBPR 	:= 0 
local nTTVlrGLO 	:= 0 
local nTTVlrMAN		:= 0
local nTTVlrPAG		:= 0
local nTTVlrGTX		:= 0
local nTTVlTxPG  	:= 0

local nTTVlrGIP		:= 0
local nTTVlPeIP  	:= 0

local nVlrMANBD6 	:= 0
local nVlrGLOBD6 	:= 0
local nVlrMANBlo	:= 0
local nVlrGLOBlo	:= 0
local nVlrGLOB11	:= 0

local nforUnd		:= 0
local nSomaPerc		:= 0
local nAcrescimo	:= 0
local nDesconto		:= 0
local nQtdPro   	:= BD6->BD6_QTDPRO
local nVlrApr	  	:= BD6->BD6_VLRAPR
local nVlrAPRBD6	:= (BD6->BD6_VLRAPR * BD6->BD6_QTDPRO)
local cKeyAux   	:= ""
local cCodUnd		:= ""
local cMatCob   	:= iIf(BD6->(fieldPos("BD6_MATCOB"))>0,BD6->BD6_MATCOB,"")
local cNomCob   	:= iIf(BD6->(fieldPos("BD6_NOMCOB"))>0,BD6->BD6_NOMCOB,"")
local dDatCob   	:= iIf(BD6->(fieldPos("BD6_DATCOB"))>0,BD6->BD6_DATCOB,stod(""))
local cHorCob   	:= iIf(BD6->(fieldPos("BD6_HORCOB"))>0,BD6->BD6_HORCOB,"")
local cMatrUsr  	:= BD6->(BD6_OPEUSR+BD6_CODEMP+BD6_MATRIC+BD6_TIPREG+BD6_DIGITO)
local dDatPro   	:= BD6->BD6_DATPRO
local cHorPro   	:= BD6->BD6_HORPRO
local cNomUsr   	:= BD6->BD6_NOMUSR
local cMatAnt   	:= BD6->BD6_MATANT
local aRetUnd		:= {}
local aRetFx		:= {}
local aAreaBD5		:= {}
local aAreaBD6		:= {}
local aRet			:= {}
local aMatTOTBD7	:= {}
local lRet      	:= .t.
local lFlag     	:= .f.
local cTipGloPro	:= .f.
local lGlosaApr		:= .f.
local lFoundBD7 	:= .f.
local lAchouCmp   	:= .f.
local lEnGConf	 	:= getNewPar("MV_PLENGCO",.F.) 

local lBD6_PERDES 	:= BD6->(fieldPos("BD6_PERDES")) > 0
local lBD6_VLRDES 	:= BD6->(fieldPos("BD6_VLRDES")) > 0
local lBD6_TABDES 	:= BD6->(fieldPos("BD6_TABDES")) > 0
local lBD6_PRTXPG 	:= BD6->(fieldPos("BD6_PRTXPG")) > 0
local lBD6_VLRGTX 	:= BD6->(fieldPos("BD6_VLRGTX")) > 0
local lBD6_VLTXPG 	:= BD6->(fieldPos("BD6_VLTXPG")) > 0
local lBD6_PEINPT 	:= BD6->(fieldPos("BD6_PEINPT")) > 0
local lBD6_VLINPT 	:= BD6->(fieldPos("BD6_VLINPT")) > 0
local lBD6_GLINPT 	:= BD6->(fieldPos("BD6_GLINPT")) > 0

local lBD7_VLRGTX 	:= BD7->(fieldPos("BD7_VLRGTX")) > 0
local lBD7_VLTXPG 	:= BD7->(fieldPos("BD7_VLTXPG")) > 0

local lBD7_VLINPT 	:= BD7->(fieldPos("BD7_VLINPT")) > 0
local lBD7_GLINPT 	:= BD7->(fieldPos("BD7_GLINPT")) > 0

local lBC1_DATBLO 	:= BC1->(fieldPos("BC1_DATBLO")) > 0

default nPercHEsp 	:= 0
default nPrTxPag  	:= 0
default nPerInss	:= 0
default nDifUs 		:= 1
default nVlrDifUs	:= 0
default aUnidsBlo  	:= {}
default aCri      	:= {.t.,{}}
default aBDXSeAnGl  := {.f.,{}}
default lRecGlo		:= .f.
default lBloPag		:= .f.

if cTipoGuia == "10"
	lRecGlo := .t.
endIf

//bloqueio de pagamento e cobranca pois todas as unidades estao bloqueadas
if lBloPag .and. BD6->BD6_BLOPAG <> '1'

	PLSPOSGLO(PLSINTPAD(),__aCdCri223[1],__aCdCri223[2],clocalExec,"1")
	
	BD6->(recLock("BD6",.f.))
		BD6->BD6_BLOPAG := "1"
		BD6->BD6_MOTBPG := __aCdCri223[1]
		BD6->BD6_DESBPG := PLSBCTDESC()
	BD6->(msUnLock())
	
endIf

// Desconto
if lBD6_PERDES .and. lBD6_VLRDES .and. lBD6_TABDES
	
	aRetFx	:= RetFxDes(BD6->BD6_OPERDA, BD6->BD6_CODRDA, nil, BD6->BD6_CODPLA, BD6->BD6_CODPAD,;
						BD6->BD6_CODPRO, BD6->BD6_VLRPAG, nil,BD6->BD6_CODLOC, dtos(BD6->BD6_DATPRO),;
						BD6->BD6_CODESP, BD7->BD7_CDPFPR)
						
	if len(aRetFx) > 0
	
		BD6->(recLock("BD6",.f.))
			BD6->BD6_VLRDES := aRetFx[1]
			BD6->BD6_TABDES := aRetFx[2]
			BD6->BD6_PERDES := aRetFx[3]
		BD6->(msUnLock())
		
		nDesconto := BD6->BD6_PERDES
		
	endIf	
	
endIf

for nInd := 1 to len(aAux)

	if allTrim(aAux[nInd,1]) $ allTrim(PLSCHMP())
		nQtdCH += aAux[nInd,9]
	endIf
	
next

BD7->(dbSetOrder(1)) //BD7_FILIAL+BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_SEQUEN+BD7_CODUNM+BD7_NLANC

//para casos de tempo cirurgico
if len(aAux) == 0
	
	if BD7->(msSeek(xFilial("BD7")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)))
		
		BD7->(recLock("BD7",.f.))
			BD7->BD7_PERCEN := 100
		BD7->(msUnLock())
		
		nSomaPerc := 100
		
	endIf
	
else
	//regra do valor maior menor 	
	aRet := getValBD7(nVlrBPRBD6, nVlrAPRBD6, nTotCenPTU, lRecGlo)
			
	nVlrMANBD6 := aRet[1]
	nVlrGLOBD6 := aRet[2]

	//busca quantidade ou valor de glosa na B11
	aRet := getValB11(@aCri, cLocalExec, nVlrMANBD6)
	
	nVlrMANBD6 := aRet[1]
	nVlrGLOB11 := aRet[2]
	nVlrGLOBD6 += nVlrGLOB11
	
	//aplica desconto ou acrecimo
	aRet := getACDE(nVlrMANBD6,nDesconto)
	
	nVlrMANBD6 	:= aRet[1]
	nDesconto	:= aRet[2]
	nAcrescimo	:= aRet[3]

	for nAux := 1 to len(aAux)
		
		//Houve alguma falha na valorizacao deste subitem
		if len(aAux[nAux,5]) == 0 
	
			cCodUnd := aAux[nAux,1]
			
			lFoundBD7 := BD7->(msSeek(xFilial("BD6")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN+cCodUnd)))
			
			if ! lFoundBD7
				
				aRetUnd := PLSA720UND(cCodUnd)
				
				for nforUnd := 1 to len(aRetUnd)
					
					cCodUnd   := aRetUnd[nforUnd]
					
					lFoundBD7 := BD7->(msSeek(xFilial("BD6")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN+cCodUnd+cKeyAux)))
					
					if lFoundBD7
						Exit
					endIf
					
				next
				
			endIf
			
			if lFoundBD7
				
				BD7->(recLock("BD7",.f.))
					BD7->BD7_DESCRI := aAux[nAux,4]
				BD7->(msUnLock())
				
			endIf
			
		else
			
			//distribuicao de valores no BD7
			aRet := setDisBD7(nAux, aAux, nVlrBPRBD6, nVlrMANBD6, nVlrGLOBD6, nVlrAPR, nPrTxPag, dDatPro, nDifUs, nVlrDifUs,;
									nDesconto, nAcrescimo, nQtdCH, aCri, aUnidsBlo, @lFlag, lBloPag, @aMatTOTBD7, cLocalExec, nPerInss)
			nVlrMANBlo += aRet[1]
			nVlrGLOBlo += aRet[2]
		endIf
		
	next
	
	//retira os valores que estao bloqueados
	nVlrMANBD6 -= nVlrMANBlo
	nVlrGLOBD6 -= nVlrGLOBlo
	
	//verifica se o total do BD7 esta igual ao BD6 vai verificar o MAN,GLO e VLTXPG
	setAjuGUI(aMatTOTBD7, .t., nPrTxPag, nVlrMANBD6, nVlrGLOBD6)

	nTTVlrBPR := aMatTOTBD7[2,2]
	nTTVlrMAN := aMatTOTBD7[3,2]
	nTTVlrGLO := aMatTOTBD7[4,2]
	nTTVlrPAG := aMatTOTBD7[5,2]
			
	if lBD7_VLRGTX .and. lBD7_VLTXPG
		nTTVlTxPG := aMatTOTBD7[12,2]
		nTTVlrGTX := aMatTOTBD7[13,2]
	endIf	

	if lBD7_VLINPT .and. lBD7_GLINPT
		nTTVlPeIP := aMatTOTBD7[14,2]
		nTTVlrGIP := aMatTOTBD7[15,2]
	endIf	

	BD6->( recLock("BD6",.f.) )
	
		BD6->BD6_VLRBPR := nTTVlrBPR
		BD6->BD6_VLRMAN := nTTVlrMAN
		BD6->BD6_VLRGLO := nTTVlrGLO 
		BD6->BD6_VLRPAG := nTTVlrPAG 
		
		if lBD6_VLTXPG .and. lBD6_VLRGTX .and. lBD6_PRTXPG 
			BD6->BD6_PRTXPG := nPrTxPag
			BD6->BD6_VLTXPG := nTTVlTxPG 
			BD6->BD6_VLRGTX := nTTVlrGTX 
		endIf	

		if lBD6_VLINPT .and. lBD6_GLINPT .and. lBD6_PEINPT 
			BD6->BD6_PEINPT := nPerInss
			BD6->BD6_VLINPT := nTTVlPeIP 
			BD6->BD6_GLINPT := nTTVlrGIP 
		endIf	

	BD6->(msUnLock())
	
endIf

//tratamento para procedimento doppler
if ! empty(BD6->BD6_PROREL)
	dopplerBD7()
endIf	

// Veja se houve glosa...
if nTTVlrGLO > 0 .and. ( ( lEnGConf .and. !empty(BD6->BD6_SEQIMP) ) .or. (nTTVlrMAN + nTTVlrGLO) > (nTTVlrBPR - nVlrMANBlo) ) .and. ( !getNewPar("MV_PLSDTPG",.f.) .or. BD6->BD6_LIBERA <> '1' )
	//MV_PLSRGVA - Regra de glosa de valor apresentado
	//conteudo '1' (padrao) - Glosa considerando subitem a subitem, o apresentado do subitem deve bater com o
	//                        valor contratado.
	//         '2'          - Somente glosa caso a soma dos valores apresentados seja maior que o contratado
	if getNewPar("MV_PLSRGVA","1") == "1"
		lGlosaApr := .t. //Glosa em funcao do valor apresentado ser diferente a nivel de BD7 X BD7
	else
		lGlosaApr := ( nVlrApr <> nTTVlrBPR ) //Somente glosa se o total apresentado for diferente do contratado
	endIf
	
	if lGlosaApr
	
		//a glosa de valor apresentado x valor contratado sera validada por tipo de evento
		//se estiver em branco segue regra do estado da critica na BCT
		cTipGloPro := getNewPar("MV_PLSTPGV","")
		
		//Nao foi criado o parametro, obedece o padrao que seria habilitar ou nao (campo BCT_ATIVO) a critica
		if empty(cTipGloPro)
			lGlosaApr := PLSPOSGLO(PLSINTPAD(),__aCdCri049[1],__aCdCri049[2],clocalExec) .and. PLSCHKCRI( {'BAU',BD6->BD6_CODRDA,__aCdCri049[1]} )
		else
			lGlosaApr := BR8->BR8_TPPROC $ cTipGloPro
			PLSPOSGLO(PLSINTPAD(),__aCdCri049[1],__aCdCri049[2],clocalExec)
		endIf
		
		if lGlosaApr
			
			aadd(aCri[2],{__aCdCri049[1],PLSBCTDESC()		,"",BCT->BCT_NIVEL,BCT->BCT_TIPO,BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_SEQUEN,BD6->BD6_DESPRO})
			aadd(aCri[2],{""   ,STR0041                 	,str(nTTVlrBPR,17,4),"","",BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_SEQUEN,BD6->BD6_DESPRO}) //"Valor Contratado"
			aadd(aCri[2],{""   ,STR0042+" + "+STR0043     	,str( ( nTTVlrMAN + nTTVlrGLO ),17,4),"","",BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_SEQUEN,BD6->BD6_DESPRO}) //"Valor Informado/Apresentado"###"Valor Contratado (caso nao seja apresentado nenhum valor para o subitem)"
			aadd(aCri[2],{""   ,STR0044+"                  ",str(nTTVlrGLO - nVlrGLOB11,17,4),"","",BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_SEQUEN,BD6->BD6_DESPRO}) //"Diferenca"
			
			lFlag := .t.
			
		else
			
			//cria o bdx sem que a guia vá para anlaise de glosas
			
			aBDXSeAnGl[1] := .f.
			
			aadd(aBDXSeAnGl[2],{__aCdCri049[1],PLSBCTDESC()			,"",BCT->BCT_NIVEL,BCT->BCT_TIPO,BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_SEQUEN,BD6->BD6_DESPRO})
			aadd(aBDXSeAnGl[2],{""   ,STR0041                 		,str(nTTVlrBPR,17,4),"","",BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_SEQUEN,BD6->BD6_DESPRO}) //"Valor Contratado"
			aadd(aBDXSeAnGl[2],{""   ,STR0042+" + "+STR0043   		,str(( nTTVlrMAN + nTTVlrGLO ),17,4),"","",BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_SEQUEN,BD6->BD6_DESPRO}) //"Valor Informado/Apresentado"###"Valor Contratado (caso nao seja apresentado nenhum valor para o subitem)"
			aadd(aBDXSeAnGl[2],{""   ,STR0044+"                  "  ,str( nTTVlrGLO - nVlrGLOB11,17,4),"","",BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_SEQUEN,BD6->BD6_DESPRO}) //"Diferenca"
			
		endIf
		
	endIf
	
endIf

//teve valor a cobrar mais % nao somou 100%
if nSomaPerc > 0 .and. len(aAux) > 0 .and. round(nSomaPerc,2) <> 100 
	
	PLSPOSGLO(PLSINTPAD(),__aCdCri032[1],__aCdCri032[2],clocalExec)
	
	aadd(aCri[2],{__aCdCri032[1],PLSBCTDESC(),"",BCT->BCT_NIVEL,BCT->BCT_TIPO,BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_SEQUEN,BD6->BD6_DESPRO})
	aadd(aCri[2],{""   ,STR0045                 ,str(nSomaPerc,17,4),"","",BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_SEQUEN,BD6->BD6_DESPRO}) //"Soma dos percentuais nos subitens para este evento OU nao foi possivel valorizar o pagamento"
	
	lFlag := .t.
	
endIf

if ( ! empty(cMatCob) ) .and. ( ! cMatCob $ cMatrUsr + cMatAnt ) .and. ( PLSPOSGLO(PLSINTPAD(),__aCdCri088[1],__aCdCri088[2],clocalExec) .and. PLSCHKCRI( {'BAU',BD6->BD6_CODRDA,__aCdCri088[1]} ) )
	
	aadd(aCri[2],{__aCdCri088[1],PLSBCTDESC(),"",BCT->BCT_NIVEL,BCT->BCT_TIPO,BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_SEQUEN,BD6->BD6_DESPRO})
	aadd(aCri[2],{""   ,STR0048                 ,cMatrUsr+" - "+cNomUsr,"","",BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_SEQUEN,BD6->BD6_DESPRO}) //"Usuario autorizado"
	
	if ! empty(cMatAnt)
		aadd(aCri[2],{""   ,STR0049+"    "                 ,cMatAnt,"","",BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_SEQUEN,BD6->BD6_DESPRO}) //"Matric. Antiga"
	endIf
	
	aadd(aCri[2],{""   ,STR0050     ,cMatCob+" - "+cNomCob,"","",BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_SEQUEN,BD6->BD6_DESPRO}) //"Usuario cobrado"
	
	lFlag := .t.
	
endIf

if ( ! empty(dDatCob) ) .and. ( dDatCob <> dDatPro ) .and. ( PLSPOSGLO(PLSINTPAD(),__aCdCri089[1],__aCdCri089[2],clocalExec,"0") .and. PLSCHKCRI( {'BAU',BD6->BD6_CODRDA,__aCdCri089[1]} ) )
	
	aadd(aCri[2],{__aCdCri089[1],PLSBCTDESC(),"",BCT->BCT_NIVEL,BCT->BCT_TIPO,BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_SEQUEN,BD6->BD6_DESPRO})
	aadd(aCri[2],{""   ,STR0051                 ,dtoc(dDatPro),"","",BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_SEQUEN,BD6->BD6_DESPRO}) //"Data autorizada"
	aadd(aCri[2],{""   ,STR0052     ,dtoc(dDatCob),"","",BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_SEQUEN,BD6->BD6_DESPRO}) //"Data cobrada"
	
	lFlag := .t.
	
endIf

if ( ! empty(cHorCob) ) .and. ( cHorCob <> cHorPro ) .and. ( PLSPOSGLO(PLSINTPAD(),__aCdCri089[1],__aCdCri089[2],clocalExec,"0") .and. PLSCHKCRI( {'BAU',BD6->BD6_CODRDA,__aCdCri089[1]} ) )
	
	aadd(aCri[2],{__aCdCri089[1],PLSBCTDESC(),"",BCT->BCT_NIVEL,BCT->BCT_TIPO,BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_SEQUEN,BD6->BD6_DESPRO})
	aadd(aCri[2],{""   ,STR0053                 ,cHorPro,"","",BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_SEQUEN,BD6->BD6_DESPRO}) //"Hora autorizada"
	aadd(aCri[2],{""   ,STR0054     ,cHorCob,"","",BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_SEQUEN,BD6->BD6_DESPRO}) //"Hora cobrada"
	
	lFlag := .t.
	
endIf

if PlQuatroCasas(aCampBD6,"BD6")
	
	PLSPOSGLO(PLSINTPAD(),__aCdCri032[1],__aCdCri032[2],clocalExec,"0")
	
	aadd(aCri[2],{__aCdCri032[1],PLSBCTDESC(),"",BCT->BCT_NIVEL,BCT->BCT_TIPO,BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_SEQUEN,BD6->BD6_DESPRO})
	aadd(aCri[2],{""   ,STR0055              ,"","","",BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_SEQUEN,BD6->BD6_DESPRO}) //"Campos do BD6 preenchidos com quatro casas decimais."
	
	lFlag := .t.
	
endIf

// Ponto de Entrada para gerar/manipular BD7
if ExistBlock("PLGERBD7")
	ExecBlock("PLGERBD7",.f.,.f.,{BD6 ->(recno())})
endIf

//Houve pelo menos 1 critica...
if lFlag
	lRet := .f. 
endIf

return( { lRet, aCri[2], nTTVlrPAG, nTTVlTxPG, nTTVlrMAN, nTTVlPeIP, nTTVlrGIP } )

/*/{Protheus.doc} PL720GCP
Grava a composicao da co-participacao
@type function
@author PLSTEAM
@since 12.03.04
@version 1.0
/*/
function PL720GCP(aAux, nPerCop, nValCop, nVlrBPF, nVlrPF, nVlrTPF, nVlrTAD, nPerTAD,;
				 nPrCbHEsp, cAliasEn, cPgNoAto, nPerMaj, aCobertPro, cFranquia,;
				 nSlvTotal, nSlvBase, nLimFra, nPerda, nSlvTx, nSlvPerc, cPdDrRDA, cCDTBRC)				  
				  
local cCodUnd		:= ""
local cCodUndNew	:= ""
local cKeyAux      	:= ""
local lModCTX      	:= getNewPar("MV_PLSMCTA","1") == "1"
local nInd			:= 0
local nAux			:= 0
local nQtdCH       	:= 0
local nPercen		:= 0
local nForUnd		:= 0

local lFoundBD7		:= .f.
local lFlag        	:= .f.
local lRet         	:= .t.
local lDOP         	:= .f.
local lAchouCmp    	:= .f.
local lFoundPerC	:= .f.
local aRetUnd		:= {}
local aUndLidas    	:= {}
local aRetCobLiq	:= {}
local aMatTOTBD7	:= {}

local lBD7_CODUNC   := BD7->(fieldPos("BD7_CODUNC")) > 0
local lBD7_VLRBPF   := BD7->(fieldPos("BD7_VLRBPF")) > 0
local lBD7_VLRTAD   := BD7->(fieldPos("BD7_VLRTAD")) > 0
local lBD7_RFTDEC   := BD7->(fieldPos("BD7_RFTDEC")) > 0
local lBD7_PRCHES   := BD7->(fieldPos("BD7_PRCHES")) > 0
local lBD7_MAJORA   := BD7->(fieldPos("BD7_MAJORA")) > 0

local lBD6_CONSFR   := BD6->(fieldPos("BD6_CONSFR")) > 0
local lBD6_CNTCOP 	:= BD6->(fieldPos("BD6_CNTCOP")) > 0
local lBD6_F_VLPF 	:= BD6->(fieldPos("BD6_F_VLPF")) > 0
local lBD6_PAGRDA 	:= BD6->(fieldPos("BD6_PAGRDA")) > 0
local lBD6_VRPRDA 	:= BD6->(fieldPos("BD6_VRPRDA")) > 0
local lBD6_CDTBRC 	:= BD6->(fieldPos("BD6_CDTBRC")) > 0
local lBD6_MAJORA 	:= BD6->(fieldPos("BD6_MAJORA")) > 0

default cTipPre    	:= BAU->BAU_TIPPRE
default nValCop    	:= 0
default nPrCbHEsp  	:= 0
default aCri       	:= {.t.,{}}

for nInd := 1 to len(aAux)
	
	if allTrim(aAux[nInd,1]) $ allTrim(PLSCHMP())
		nQtdCH += aAux[nInd,9]
	endIf
	
next

BD7->(dbSetOrder(1))
for nAux := 1 to len(aAux)
	
	//Houve alguma falha na valorizacao deste subitem
	if len(aAux[nAux,5]) == 0 
		
		cCodUnd		:= aAux[nAux,1]
		lFoundBD7	:= BD7->(msSeek(xFilial("BD6")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN + cCodUnd)))
		
		if ! lFoundBD7
			
			aRetUnd := PLSA720UND(cCodUnd)
			
			for nForUnd := 1 to len(aRetUnd)
			
				cCodUnd   := aRetUnd[nForUnd]
				lFoundBD7 := BD7->(msSeek(xFilial("BD6")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN + cCodUnd + cKeyAux)))
			
				if lFoundBD7
					Exit
				endIf
				
			next
			
		endIf
		
		if lFoundBD7
		
			BD7->(recLock("BD7",.f.))
				BD7->BD7_DESERR := aAux[nAux,4]
			BD7->(msUnLock())
			
			loop
		endIf
		
	endIf
	
	BD7->(dbSetOrder(1))
	for nInd := 1 to len(aAux[nAux,5])

		cKeyAux := iIf(allTrim(aAux[nAux,1]) $ getNewPar("MV_PLSCAUX","AUX"),strZero(aAux[nAux,5,nInd,3],2),"")
		cCodUnd := padr(aAux[nAux,1],3)
		
		aadd(aUndLidas,cCodUnd)
		
		lFoundBD7 := BD7->(msSeek(xFilial("BD6")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN + cCodUnd + cKeyAux)))
		
		if ! lFoundBD7
			
			aRetUnd := PLSA720UND(cCodUnd)
			
			for nForUnd := 1 to len(aRetUnd)
				
				cCodUnd := padr(aRetUnd[nForUnd],3)
				
				aadd(aUndLidas,cCodUnd)
				
				lFoundBD7 := BD7->(msSeek(xFilial("BD6")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN + cCodUnd + cKeyAux)))
				
				if lFoundBD7
					Exit
				endIf
				
			next
			
		endIf
		
		if lFoundBD7

			// Define valores default para os parametros...
			if empty(aAux[nAux,4])

				lAchouCmp 	:= PLCOMPOSI(BD7->BD7_CODRDA, BD7->BD7_CODPAD, BD7->BD7_CODPRO, BD6->BD6_CODLOC + BD6->BD6_lOCAL, BD7->BD7_CODESP, BD7->BD7_CODUNM)
				lFoundPerC	:= .f.
				nPercen 	:= BD7->BD7_PERCEN
	
				if nPercen == 0
					nPercen 	:= buscaPerc(aAux[nAux,1],aAux,nAux)
					lFoundPerC 	:= .t.
				endIf
	
				BD7->(recLock("BD7",.f.))

					if lBD7_CODUNC
						
						BD7->BD7_CODUNC	:= aAux[nAux,1]
						cCodUndNew		:= padr(aAux[nAux,1],3)
						
					else
						cCodUndNew := BD7->BD7_CODUNM
					endIf
					
					if lFoundPerC
						BD7->BD7_PERCEN := nPercen
					endIf
						
					BD7->BD7_PERPF  := nPerCop
					
					if !lAchouCmp .and. BD6->BD6_BLOCPA <> '1'
						
						if lBD7_VLRBPF
							BD7->BD7_VLRBPF := ( nVlrBPF * nPercen) / 100
						endIf
						
						if lBD7_VLRTAD
							BD7->BD7_VLRTAD := ( nVlrTAD * nPercen) / 100
						endIf
						
						BD7->BD7_VLRTPF := ( nVlrTPF * nPercen) / 100  
						
					else
						
						BD7->BD7_VLRBPF := 0
						BD7->BD7_VLRTAD := 0
						BD7->BD7_VLRTPF := 0
						
					endIf
					
					if allTrim(cCodUndNew) $ getNewPar("MV_PLSCPA","PA")
						
						if !lAchouCmp
							BD7->BD7_COEFPF := aAux[nAux,5,nInd,3]
						else
							BD7->BD7_COEFPF := 0
						endIf
						
						BD7->BD7_TPCOPF := aAux[nAux,5,nInd,7]
						
					elseIf allTrim(cCodUndNew) $ getNewPar("MV_PLSCAUX","AUX")
						
						if !lAchouCmp
							BD7->BD7_COEFPF := aAux[nAux,5,nInd,1]
						else
							BD7->BD7_COEFPF := 0
						endIf
						
						BD7->BD7_TPCOPF := aAux[nAux,5,nInd,7]
						
					else
						
						if nValCop == 0
							
							if !lAchouCmp
								BD7->BD7_COEFPF := aAux[nAux,5,nInd,3]
							else
								BD7->BD7_COEFPF := 0
							endIf
							
							BD7->BD7_TPCOPF := aAux[nAux,5,nInd,7]
							
						else
							
							if !lAchouCmp
								BD7->BD7_COEFPF := nValCop   
							else
								BD7->BD7_COEFPF := 0
							endIf
							
							BD7->BD7_TPCOPF := getNewPar("MV_SIMB1","R$")
							
						endIf
						
					endIf
					
					if lBD7_RFTDEC
						
						if allTrim(cCodUndNew) $ getNewPar("MV_PLSCAUX","AUX")
							
							BD7->BD7_RFTDEC := (BD7->BD7_COEFPF / 100) * nQtdCH
							
						elseIf allTrim(cCodUndNew) $ getNewPar("MV_PLSCRCC","RCC")
							
							BD7->BD7_RFTDEC := aAux[nAux,9]
							
						elseIf allTrim(cCodUndNew) $ getNewPar("MV_PLSCPA","PA")
							
							BD7->BD7_RFTDEC := aAux[nAux,5,nInd,1]
							
						else
							BD7->BD7_RFTDEC := aAux[nAux,9]
						endIf
						
					endIf
					
					if lBD7_PRCHES
						BD7->BD7_PRCHES := nPrCbHEsp
					endIf
					
					BD7->BD7_ALIPF  := aAux[nAux,5,nInd,2]
					BD7->BD7_FTMTPF := aAux[nAux,5,nInd,6]
					
					if lBD7_MAJORA
						BD7->BD7_MAJORA := BD6->BD6_MAJORA
					endIf
				
				BD7->(msUnLock())
					
				if aAux[nAux,1] == "DOP"
					lDOP := .t.
				endIf
					
			endIf
			
		endIf	
		
	next
		
	if ! lDOP
		
		if aScan(aUndLidas,BD7->BD7_CODUNM) > 0
			
			//guarda total do bd7 para posterior conferencia
			getTotBD7(aMatTOTBD7)
								
		endIf
		
	else
		
		BD7->(recLock("BD7",.f.))
		
			if !lAchouCmp
				
				BD7->BD7_VLRBPF := (BD7->BD7_VLRBPF * BD6->BD6_PRPRRL) / 100
				BD7->BD7_VLRTAD := (BD7->BD7_VLRTAD * BD6->BD6_PRPRRL) / 100
				BD7->BD7_VLRTPF := (BD7->BD7_VLRTPF * BD6->BD6_PRPRRL) / 100
				
			else
				BD7->BD7_VLRBPF := 0
				BD7->BD7_VLRTAD := 0
				BD7->BD7_VLRTPF := 0
			endIf
			
		BD7->(msUnLock())
		
	endIf
	
next

BD6->(recLock("BD6",.f.))
	
	//1=Co-Participacao;2=Custo Operacional/VD
	BD6->BD6_TPPF := if( (nPerCop == 100) .or. ( nPerCop == 0 .and. BD6->BD6_MODCOB == "2" ),"2","1")
	
	if lBD6_CNTCOP
		BD6->BD6_CNTCOP := "1"
	endIf
	
	if lBD6_MAJORA
		BD6->BD6_MAJORA := nPerMaj
	endIf
	
	if lBD6_CDTBRC
		BD6->BD6_CDTBRC := cCDTBRC
	endIf
	
	BD6->BD6_ALIAPF := cAliasEn
	BD6->BD6_PAGATO := cPgNoAto
	
	// Atualiza os campos que indicam o nivel da critica ou da autorização.
	// Isso deve existir porque se for liberado pela autidoria, os campos devem conter o conteudo real sobre esses niveis.
	if valType(aCobertPro) == "A" .and.  len(aCobertPro) > 0 .and. aCobertPro[1]
		BD6->BD6_NIVAUT := aCobertPro[3]
		BD6->BD6_CHVNIV := aCobertPro[4]
	endIf

	if cFranquia == "1" .and. lBD6_CONSFR
				
		if lBD6_F_VLPF .and. BD6->BD6_PERCOP > 0
			BD6->BD6_F_VLPF := (nSlvTotal / BD6->BD6_PERCOP) * 100
		endIf
		
		BD6->BD6_CONSFR := cFranquia
		BD6->BD6_F_VLOR := nSlvBase
		BD6->BD6_F_VFRA := nLimFra
		BD6->BD6_F_PPER := nPerda
		BD6->BD6_F_TXOR := nSlvTx
		BD6->BD6_F_TOOR := nSlvTotal
		BD6->BD6_F_POTX := nSlvPerc
		
	endIf
	
	BD6->BD6_PERCOP := nPerCop
	BD6->BD6_VLRBPF := nVlrBPF
	BD6->BD6_VLRPF  := nVlrPF
	BD6->BD6_PERTAD := nPerTAD
	BD6->BD6_VLRTAD := nVlrTAD
	BD6->BD6_VLRTPF := nVlrTPF
	
	//Bloqueio da cobranca da PF, porque o pagamento sera feito diretamente a RDA
	if cPdDrRDA == "1"
   		
   		PLSPOSGLO(PLSINTPAD(),__aCdCri227[1],__aCdCri227[2],"1")
		
		BD6->BD6_BLOCPA := "1" 
		BD6->BD6_MOTBPF	:= __aCdCri227[1]
		BD6->BD6_DESBPF := PLSBCTDESC()
		
		if lBD6_PAGRDA .and. lBD6_VRPRDA
			BD6->BD6_PAGRDA := "1"
			BD6->BD6_VRPRDA := BD6->BD6_VLRPF
		endIf
		
	endIf
	
BD6->(msUnLock())

//verifica se o total do BD7 esta igual ao BD6 e ajusta
setAjuGUI(aMatTOTBD7)

//este ponto de entrada precisa garantir a integridade dos valores entre BD6 e BD7
if existBlock("PLS720DOP")
	aRetDOP := execBlock("PLS720DOP",.f.,.f.,{lDOP,nVlrTPF,nVlrTAD,nVlrBPF})
	nVlrTPF	:= aRetDOP[1]
	nVlrTAD := aRetDOP[2]
	nVlrBPF := aRetDOP[3]
endIf


return(lRet)

/*/{Protheus.doc} BuscaPerc
Busca o total de um subitem em uma guia
@type function
@author PLSTEAM
@since 13.10.05
@version 1.0
/*/
static function BuscaPerc(cCodUnd,aDadosCob,nAux,lVar)
local nVlrTotal := 0
local nValorUnd := 0
local nFor
local nInd
local nRetPer := 100
local nRecBD7 := BD7->(recno())
local nOrdBD7 := BD7->(indexOrd())
local lFoundBD7 := .f.
local aRetUnd	:= {}
local cKeyAux   := ""
local nForUnd	:= 1

default lVar    := .f.

for nFor := 1 To len(aDadosCob)

	for nInd := 1 To len(aDadosCob[nFor,5])
		
		BD7->(dbSetOrder(1))
		cKeyAux := if(allTrim(aDadosCob[nFor,1]) $ getNewPar("MV_PLSCAUX","AUX"),strZero(aDadosCob[nFor,5,nInd,3],2),"")
		
		cCodUnd   := padr(aDadosCob[nFor,1],3)
		lFoundBD7 := BD7->(msSeek(xFilial("BD6")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN+cCodUnd+cKeyAux)))
		
		if ! lFoundBD7
		
			aRetUnd := PLSA720UND(cCodUnd)
			
			for nForUnd := 1 To len(aRetUnd)
			
				cCodUnd   := padr(aRetUnd[nForUnd],3)
				
				lFoundBD7 := BD7->(msSeek(xFilial("BD6")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN+cCodUnd+cKeyAux)))
				
				if lFoundBD7
					Exit
				endIf
				
			next
			
		endIf
		
		if lFoundBD7 .or. lVar
			nVlrTotal += aDadosCob[nFor,5,nInd,4] 
		endIf
		
		if nFor == nAux
			nValorUnd := aDadosCob[nFor,5,nInd,4]
		endIf
		
	next
	
next

if nVlrTotal > 0 .and. nValorUnd > 0
	nRetPer := (nValorUnd / nVlrTotal) * 100 
endIf

BD7->(dbGoto(nRecBD7))
BD7->(dbSetOrder(nOrdBD7))

return(nRetPer)

/*/{Protheus.doc} PL720GMF
Grava a mudanca de fase
@type function
@author tuliocesar
@since 13.06.00
@version 1.0
/*/
function PL720GMF(cNextFase,cCpoFase,aCriticas,lAutori,cAlias,cNumGuia,lValido,lPagAto)
local aArea 		:= getArea()
local nFor			:= 0
local nFor2			:= 0
local nAux			:= 0
local cCodGlo		:= ''
local cCodPad		:= ''
local cCodPro		:= ''
local bCond			:= ''
local cSequen		:= ''
local cChvPeg		:= ''
local nBDX_VLRPAG 	:= 0
local nBDX_VLRMAN 	:= 0
local nBDX_VLRBPR 	:= 0
local nBDX_VLRAPR 	:= 0
local nBDX_VLRGLO 	:= 0
local nBDX_PERGLO 	:= 0
local nBDX_VLRGTX 	:= 0
local nBDX_PERGTX 	:= 0
local nBDX_VLTXPG	:= 0
local nBDX_VLTXAP	:= 0

local lBD6_DTANAL	:= BD6->(fieldPos("BD6_DTANAL")) > 0
local lBD7_DTANAL 	:= BD7->(fieldPos("BD7_DTANAL")) > 0
local lBD7_DTCTBF 	:= BD7->(fieldPos("BD7_DTCTBF")) > 0
local lBD7_DTDIGI 	:= BD7->(fieldPos("BD7_DTDIGI")) > 0

default lValido:= .f.
default lPagAto:= .f.

// Inicia transacao...
Begin Transaction
	
	// Atualiza a guia...
	DbSelectArea(cAlias)
	
	recLock(cAlias,.f.)
	
		if !lPagAto .and. &(cAlias+"->"+cAlias+"_TIPGUI") == G_REEMBOLSO
			&(cAlias+"->"+cAlias+"_FASE")   := PRONTA
		else
			&(cAlias+"->"+cAlias+"_FASE")   := cNextFase
		endIf
		
		if cNextFase = PRONTA
			
			if &(cAlias+"->(fieldPos('"+cAlias+"_DTANAL'"+"))") > 0
				&(cAlias+"->"+cAlias+"_DTANAL") := dDataBase	//Data da mudanca de fase da guia
			endIf
			
		endIf
		
	msUnLock()
	
	BD6->(dbSetOrder(1))
	if BD6->(msSeek(xFilial("BD6")+cNumGuia))
		
		while ! BD6->(eof()) .and. BD6->(BD6_FILIAL+BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV) == xFilial("BD6")+cNumGuia
			
			BD6->(recLock("BD6",.f.))
			
				BD6->BD6_FASE := cNextFase
				
				if cNextFase = PRONTA
					if lBD6_DTANAL
						BD6->BD6_DTANAL := dDataBase
					endIf
				endIf
				
				BD7->(dbSetOrder(1))
				if BD7->(msSeek(xFilial("BD7")+cNumGuia+BD6->BD6_SEQUEN))
					
					while ! BD7->(eof()) .and. BD7->(BD7_FILIAL+BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_SEQUEN) == xFilial("BD7")+cNumGuia+BD6->BD6_SEQUEN
						
						BD7->(recLock("BD7",.f.))
						
						BD7->BD7_FASE := cNextFase
						
						if cNextFase = PRONTA
							
							if lBD7_DTANAL
								BD7->BD7_DTANAL := dDataBase
							endIf
			
							if lBD7_DTDIGI .and. lBD7_DTCTBF .and. empty(BD7->BD7_DTCTBF)
								BD7->BD7_DTCTBF := iIf(empty(BD7->BD7_LAPRO),BD7->BD7_DTDIGI,date())	
							endIf
							
						endIf
						
						BD7->(msUnLock())
						
					BD7->(dbSkip())
					endDo
					
				endIf
				
			BD6->(msUnLock())
			
			// atualiza as glosas sugeridas pelo sistema...
			for nFor := 1 To len(aCriticas)
				
				// Analisa cada procedimento com a respectiva glosa...
				cCodGlo := aCriticas[nFor,1]
				cCodPad := aCriticas[nFor,6]
				cCodPro := aCriticas[nFor,7]
				
				if len(aCriticas[nFor]) < 8
				
					bCond  := { || allTrim(cCodPad+cCodPro) == allTrim(BD6->(BD6_CODPAD+BD6_CODPRO)) }
					
				else
				
					cSequen := aCriticas[nFor,8]
					
					if ! empty(cSequen)
						bCond  := { || cSequen == BD6->BD6_SEQUEN }
					else
						bCond   := { || allTrim(cCodPad+cCodPro) == allTrim(BD6->(BD6_CODPAD+BD6_CODPRO)) }
					endIf
					
				endIf
				
				if ( ! empty(cCodGlo) ) .and. eval(bCond)
					
					BDU->(dbSetOrder(1))
					if ! BDU->(msSeek(xFilial("BDU")+cNumGuia + BD6->(BD6_CODPAD+BD6_CODPRO+BD6_SEQUEN)))
						
						BDU->(recLock("BDU",.t.))
							BDU->BDU_FILIAL := xFilial("BDU")
							BDU->BDU_IMGSTA := "BR_VERMELHO"
							BDU->BDU_CODOPE := &(cAlias+"->"+cAlias+"_CODOPE")
							BDU->BDU_CODLDP := &(cAlias+"->"+cAlias+"_CODLDP")
							BDU->BDU_CODPEG := &(cAlias+"->"+cAlias+"_CODPEG")
							BDU->BDU_NUMERO := &(cAlias+"->"+cAlias+"_NUMERO")
							BDU->BDU_NIVEL  := aCriticas[nFor,4]
							BDU->BDU_CODPAD := cCodPad
							BDU->BDU_CODPRO := cCodPro
							BDU->BDU_DESPRO := if(!empty(BD6->BD6_DESPRO),BD6->BD6_DESPRO,Posicione("BR8",1,xFilial("BR8")+cCodPad+cCodPro,"BR8_DESCRI"))
							BDU->BDU_SEQUEN := BD6->BD6_SEQUEN
							BDU->BDU_TIPO   := aCriticas[nFor,5]
							BDU->BDU_TIPGLO := "1"
							BDU->BDU_ORIMOV := BD6->BD6_ORIMOV
						BDU->(msUnLock())
					endIf
					
					BCT->(dbSetOrder(1))
					BCT->(msSeek(xFilial("BCT")+BDU->BDU_CODOPE+cCodGlo))
					
					// Vai alimentar o BDX. o valor de glosa ja esta calculado
					nBDX_VLRPAG 	:= 0
					nBDX_VLRMAN 	:= 0
					nBDX_VLRBPR 	:= 0
					nBDX_VLRAPR 	:= 0
					nBDX_VLRGLO 	:= 0
					nBDX_PERGLO 	:= 0
					nBDX_VLRGTX 	:= 0
					nBDX_PERGTX 	:= 0
					nBDX_VLTXPG		:= 0
					nBDX_VLTXAP		:= 0
					
					PL720GCR(aCriticas[nFor,4],cCodGlo,aCriticas,nFor,cAlias,cNumGuia,"1",;
							   @nBDX_VLRPAG,@nBDX_VLRMAN,@nBDX_VLRBPR,@nBDX_VLRAPR,@nBDX_VLRGLO,@nBDX_PERGLO,@nBDX_VLRGTX,@nBDX_PERGTX,@nBDX_VLTXPG,@nBDX_VLTXAP,;
							   lValido)
					
					nFor ++
					if nFor <= len(aCriticas) .and. empty(aCriticas[nFor,1])
						
						nFor2 := nFor
						while nFor2 <= len(aCriticas) .and. empty(aCriticas[nFor2,1])
							
							PL720GCR(aCriticas[nFor2,4],cCodGlo,aCriticas,nFor2,cAlias,cNumGuia,"2",;
										nBDX_VLRPAG,nBDX_VLRMAN,nBDX_VLRBPR,nBDX_VLRAPR,nBDX_VLRGLO,nBDX_PERGLO,nBDX_VLRGTX,nBDX_PERGTX,nBDX_VLTXPG,nBDX_VLTXAP,;
										lValido)
							nFor2 ++
							
						endDo
						
						nFor := --nFor2
					else
						nFor --
					endIf
					
				endIf
				
			next
			
		BD6->( dbSkip() )
		endDo
		
	endIf

	// Finaliza transacao...
	if existBlock("PLS720G1")
		execBlock("PLS720G1",.f.,.f.,{cAlias,cNumGuia})
	endIf
	
	// Atualiza status do PEG
	if GetNewPar("MV_PLSTPEG",.F.)
	
		BCI->(dbSetOrder(1))//BCI_FILIAL + BCI_CODOPE + BCI_CODLDP + BCI_CODPEG + BCI_FASE + BCI_SITUAC
		cChvPeg := &(cAlias+"->"+cAlias+"_CODOPE")+&(cAlias+"->"+cAlias+"_CODLDP")+&(cAlias+"->"+cAlias+"_CODPEG")
	
		if BCI->(msSeek(xFilial("BCI")+cChvPeg)) .and. empty(BCI->BCI_PROCES)
			PLSM190Pro(,,,,,,,,,,,.f.,.t.,BCI->(Recno()))
		endIf
		
	endIf
	
end transaction

restArea(aArea)

return

/*/{Protheus.doc} PL720GCR
Grava dados
@type function
@author tuliocesar
@since 13.06.00
@version 1.0
/*/
static function PL720GCR(cNivel,cCodGlo,aCriticas,nFor,cAlias,cNumGuia,cTipReg,;
						 nBDX_VLRPAG,nBDX_VLRMAN,nBDX_VLRBPR,nBDX_VLRAPR,nBDX_VLRGLO,nBDX_PERGLO,nBDX_VLRGTX,nBDX_PERGTX,nBDX_VLTXPG,nBDX_VLTXAP,;
						 lValido)
local cChavePes 	:= ""
local cSQL 			:= ""
local nVlrApr 		:= 0
local nVlrTx		:= 0
local aArea 		:= getArea()
local aRet			:= {}
local lBDX_QTDPRO   := BDX->(fieldPos("BDX_QTDPRO")) > 0
local lBDX_DATPRO   := BDX->(fieldPos("BDX_DATPRO")) > 0
local lBDX_VLRGL2   := BDX->(fieldPos("BDX_VLRGL2")) > 0
local lBDX_VLTXPG   := BDX->(fieldPos("BDX_VLTXPG")) > 0
local lBDX_VLTXAP   := BDX->(fieldPos("BDX_VLTXAP")) > 0
local lUsrGen		:= .f.

default lValido 	:= .f.

BDX->( dbSetOrder(2) )

if ! "BDX_SEQUEN" $ BDX->( IndexKey() )
	Conout("**************************************************************************************************************************************")
	Conout("SIGAPLS - "+STR0040) //"Por favor altere o indice BDX numero 2 para"
	Conout("-> BDX_FILIAL+BDX_CODOPE+BDX_CODLDP+BDX_CODPEG+BDX_NUMERO+BDX_ORIMOV+BDX_CODPAD+BDX_CODPRO+BDX_SEQUEN+BDX_CODGLO+BDX_TIPREG+BDX_INFGLO")
	Conout("**************************************************************************************************************************************")
	cChavePes := cNumGuia+BD6->BD6_CODPAD+BD6->BD6_CODPRO+cCodGlo+cTipReg+allTrim(aCriticas[nFor,3])
else
	cChavePes := cNumGuia+BD6->BD6_CODPAD+BD6->BD6_CODPRO+BD6->BD6_SEQUEN+cCodGlo+cTipReg+allTrim(aCriticas[nFor,3])
endIf

// Determina que mesmo for tipo de participação 'UNL' devemos Apresentar o Valor de Glosa para analise no Contas Medicas
if  getNewPar("MV_PLTPUNL",.f.)
	
	if BD7->(msSeek(xFilial("BD7") + cNumGuia) )
		
		if  BD7->BD7_CODUNM == "UNL"
			
			BD6->( recLock("BD6",.f.) )
				BD6->BD6_VLRGLO	:= (BD6->BD6_VLRAPR * BD6->BD6_QTDPRO)
				BD6->BD6_VLRMAN	:= 0
				BD6->BD6_VLRPAG	:= 0
			BD6->(msUnLock())
			
			BD7->( recLock("BD7",.f.) )
				BD7->BD7_VLRGLO := (BD7->BD7_VLRAPR * BD6->BD6_QTDPRO)
				BD7->BD7_VLRMAN	:= 0
				BD7->BD7_VLRPAG	:= 0
			BD7->(msUnLock())
			
		endIf
		
	endIf
	
endIf

//Incluído para que críticas como a 508 passem a exibir e gravar valor de glosa
BA1->(dbSetOrder(2))
if BA1->(msSeek(xFilial("BA1") + BD6->BD6_CODOPE + BD6->BD6_CODEMP + BD6->BD6_MATRIC + BD6->BD6_TIPREG + BD6->BD6_DIGITO)) .and. allTrim(BA1->BA1_NOMUSR) == "USUARIO GENERICO"  
	
	if BD7->(msSeek(xFilial("BD7") + cNumGuia) )
		
		BD6->( recLock("BD6",.f.) )
			BD6->BD6_VLRGLO	:= BD6->BD6_VLRAPR * BD6->BD6_QTDPRO
			BD6->BD6_VLRMAN	:= 0
			BD6->BD6_VLRPAG	:= 0
		BD6->(msUnLock())
		
		lUsrGen := .t.
		
	endIf
	
endIf

if ! BDX->( msSeek(xFilial("BDX")+cChavePes) ) .or. ( len(aCriticas[nFor]) >= 9 .and. !empty( aCriticas[nFor,9] ) )
	
	BDX->( recLock("BDX",.t.) )
	
		BDX->BDX_FILIAL 	:= xFilial("BDX")
		BDX->BDX_IMGSTA 	:= "BR_VERMELHO"

		BDX->BDX_CODOPE 	:= &(cAlias+"->"+cAlias+"_CODOPE")
		BDX->BDX_CODLDP 	:= &(cAlias+"->"+cAlias+"_CODLDP")
		BDX->BDX_CODPEG 	:= &(cAlias+"->"+cAlias+"_CODPEG")
		BDX->BDX_NUMERO 	:= &(cAlias+"->"+cAlias+"_NUMERO")
		BDX->BDX_ORIMOV 	:= BD6->BD6_ORIMOV
		BDX->BDX_NIVEL  	:= cNivel

		BDX->BDX_SEQUEN 	:= BD6->BD6_SEQUEN
		BDX->BDX_CODPAD 	:= BD6->BD6_CODPAD
		BDX->BDX_CODPRO 	:= BD6->BD6_CODPRO
		BDX->BDX_DESPRO 	:= iIf(!empty(BD6->BD6_DESPRO),BD6->BD6_DESPRO,BR8->(Posicione("BR8",1,xFilial("BR8")+BD6->(BD6_CODPAD+BD6_CODPRO),"BR8_DESCRI")))

		BDX->BDX_CODGLO 	:= cCodGlo
		BDX->BDX_GLOSIS 	:= cCodGlo
		BDX->BDX_DESGLO 	:= aCriticas[nFor,2]
		BDX->BDX_INFGLO 	:= aCriticas[nFor,3]
		
		//1=Eletronica;2=Manual
		BDX->BDX_TIPGLO 	:= iIf( len(aCriticas[nFor]) >= 12 .and. !empty(aCriticas[nFor,12]), aCriticas[nFor,12], "1" )
		BDX->BDX_TIPREG 	:= cTipReg
		
		if lBDX_QTDPRO
			BDX->BDX_QTDPRO := BD6->BD6_QTDPRO
		endIf
		
		if lBDX_DATPRO
			BDX->BDX_DATPRO := BD6->BD6_DATPRO
		endIf

		//1=Principal;2=Descritivos
		if cTipReg == "1"
		
			BDX->BDX_RESPAL := ""
			BDX->BDX_VLRBPR := BD6->BD6_VLRBPR
			BDX->BDX_VLRAPR := BD6->BD6_VLRAPR
			
			BDX->BDX_VLRGLO := BD6->BD6_VLRGLO
			BDX->BDX_VLRPAG := BD6->BD6_VLRPAG
			BDX->BDX_VLRMAN := BD6->BD6_VLRMAN
			BDX->BDX_PERGLO := ( BD6->BD6_VLRGLO / ( BD6->BD6_VLRMAN + BD6->BD6_VLRGLO ) ) * 100
	
			BDX->BDX_PERGTX := ( BD6->BD6_VLRGTX / ( BD6->BD6_VLTXPG + BD6->BD6_VLRGTX ) ) * 100
			BDX->BDX_VLRGTX := BD6->BD6_VLRGTX
			
			if lBDX_VLTXPG
				BDX->BDX_VLTXPG := BD6->BD6_VLTXPG
			endIf	
				
			if lBDX_VLTXAP
				BDX->BDX_VLTXAP := BD6->BD6_VLTXAP
			endIf	

			if lBDX_VLRGL2
				BDX->BDX_VLRGL2 := BDX->BDX_VLRGLO
			endIf
			
			BDX->BDX_PERGL2 := BDX->BDX_PERGLO

			BDX->BDX_ACAO 	:= ''
			BDX->BDX_ACAOTX := ''
			
			nBDX_VLRPAG 	:= BDX->BDX_VLRPAG
			nBDX_VLRMAN 	:= BDX->BDX_VLRMAN
			nBDX_VLRBPR 	:= BDX->BDX_VLRBPR
			nBDX_VLRAPR 	:= BDX->BDX_VLRAPR

			nBDX_VLRGLO 	:= BDX->BDX_VLRGLO
			nBDX_PERGLO 	:= BDX->BDX_PERGLO
			nBDX_PERGTX		:= BDX->BDX_PERGTX
			nBDX_VLRGTX 	:= BDX->BDX_VLRGTX
			
			if lBDX_VLTXPG .and. lBDX_VLTXAP
				nBDX_VLTXPG	:= BDX->BDX_VLTXPG
				nBDX_VLTXAP	:= BDX->BDX_VLTXAP
			endIf	
			
		else
		
			BDX->BDX_VLRPAG := nBDX_VLRPAG
			BDX->BDX_VLRMAN := nBDX_VLRMAN
			BDX->BDX_VLRBPR := nBDX_VLRBPR
			BDX->BDX_VLRAPR := nBDX_VLRAPR
			
			BDX->BDX_VLRGLO := nBDX_VLRGLO
			BDX->BDX_PERGLO := nBDX_PERGLO
			BDX->BDX_VLRGTX := nBDX_VLRGTX 
			BDX->BDX_PERGTX := nBDX_PERGTX 
			
			if lBDX_VLTXPG .and. lBDX_VLTXAP
				BDX->BDX_VLTXPG := nBDX_VLTXPG
				BDX->BDX_VLTXAP := nBDX_VLTXAP
			endIf
			
		endIf
		
	BDX->(msUnLock())
	
elseIf BDX->( found() ) .and. cTipReg == "1"
	
	BDX->( recLock("BDX",.f.) )

		BDX->BDX_PERGLO := ( BD6->BD6_VLRGLO / ( BD6->BD6_VLRMAN + BD6->BD6_VLRGLO ) ) * 100
		BDX->BDX_VLRGLO := BD6->BD6_VLRGLO
		
		BDX->BDX_PERGTX := ( BD6->BD6_VLRGTX / ( BD6->BD6_VLTXPG + BD6->BD6_VLRGTX ) ) * 100
		BDX->BDX_VLRGTX := BD6->BD6_VLRGTX
		
		BDX->BDX_ACAO 	:= iIf(BDX->BDX_PERGLO == 100 .and. BDX->BDX_VLRGLO == 0, '2', iIf(BDX->BDX_PERGLO > 0, '1', '' ) )
		BDX->BDX_ACAOTX := iIf(BDX->BDX_PERGTX == 100 .and. BDX->BDX_VLRGTX == 0, '2', iIf(BDX->BDX_PERGTX > 0, '1', '' ) )

		if lBDX_VLTXPG .and. lBDX_VLTXAP
			BDX->BDX_VLTXPG := BD6->BD6_VLTXPG
			BDX->BDX_VLTXAP := BD6->BD6_VLTXAP
		endIf	
		
		if lBDX_VLRGL2
			BDX->BDX_VLRGL2 := BDX->BDX_VLRGLO
		endIf
		
		BDX->BDX_PERGL2 := BDX->BDX_PERGLO
		
		BDX->BDX_VLRMAN := BD6->BD6_VLRMAN
		BDX->BDX_VLRPAG := BD6->BD6_VLRPAG
		
		nBDX_VLRPAG 	:= BDX->BDX_VLRPAG
		nBDX_VLRMAN 	:= BDX->BDX_VLRMAN
		nBDX_VLRBPR 	:= BDX->BDX_VLRBPR
		nBDX_VLRAPR 	:= BDX->BDX_VLRAPR

		nBDX_VLRGLO 	:= BDX->BDX_VLRGLO
		nBDX_PERGLO 	:= BDX->BDX_PERGLO
		nBDX_PERGTX 	:= BDX->BDX_PERGTX 
		nBDX_VLRGTX 	:= BDX->BDX_VLRGTX  
		
		if lBDX_VLTXPG .and. lBDX_VLTXAP
			nBDX_VLTXPG	:= BDX->BDX_VLTXPG
			nBDX_VLTXAP	:= BDX->BDX_VLTXAP
		endIf	
			
	BDX->(msUnLock())
	
endIf

restArea(aArea)

return

/*/{Protheus.doc} getTotBD6
Monta o total a ser atualizado no cabecalho da guia 
@type function
@author PLSTEAM
@since 06.01.17
@version 1.0
/*/
function getTotBD6(aMatTOTCAB)

if len(aMatTOTCAB) = 0
	aMatTOTCAB	:= {"","",0,0,0,0,0,0,0,0}
endIf

aMatTOTCAB[1]  := BD6->BD6_TIPGUI
aMatTOTCAB[2]  := BD6->BD6_CODOPE
aMatTOTCAB[3]  += BD6->BD6_VLRBPR
aMatTOTCAB[4]  += BD6->BD6_VLRMAN
aMatTOTCAB[5]  += BD6->BD6_VLRGLO
aMatTOTCAB[6]  += BD6->BD6_VLRPAG
aMatTOTCAB[7]  += BD6->BD6_VLRBPF
aMatTOTCAB[8]  += BD6->BD6_VLRPF
aMatTOTCAB[9]  += BD6->BD6_VLRTAD
aMatTOTCAB[10] += BD6->BD6_VLRTPF

return


/*/{Protheus.doc} PLCrit063
Bloqueio pagamento conforme PE + parametro 
@type function
@author PLSTEAM
@since 26.12.16
@version 1.0
/*/
function PLCrit063(cTipoGuia, clocalExec, nRecBD6, nRecBD7, aBDXSeAnGl)
local aAreaBD6 	:= BR6->(getArea())
local aAreaBD7 	:= BR7->(getArea())
local aAreaBR8 	:= BR8->(getArea())
local cAli063	:= ""
local lCrit063 	:= .f.
local aUnds		:= {}
			
// Criado PE para possibilitar a customização da critica 063 ser ou nao
// executado em situações de clientes especificos
// Ex.: Cliente tem uma situação que uma sessão tem critica de periodicidade
// que informa que pode ser executado apenas 2 x por dia, porém a critica 063
// impede a utilização nesse formato
if existBlock("PLS72063")
	lCrit063 := execBlock("PLS72063",.f.,.f.,{nRecBD6, nRecBD7})
endIf

if lCrit063
	
	BR8->(dbSetOrder(1))
	if(BR8->( msSeek(xFilial("BR8") + BD6->BD6_CODPAD + BD6->BD6_CODPRO) ))
		
		//o tipo que estiver contido no parametro não será criticado
		lCrit063 := !(BR8->BR8_TPPROC $ getNewPar('MV_PLSGCOM', ""))
		
	endIf
		
endIf

BR6->(restArea(aAreaBD6))
BR7->(restArea(aAreaBD7))
BR8->(restArea(aAreaBR8))

//Verifica se existe duplicidade de pagamento
//MV_PLSMDIT - Inclusão de mais de um Procedimento

if lCrit063 .and. ( getNewPar('MV_PLSMDIT', .f.) == .f. ) 
	
	if PLSPOSGLO(BD6->BD6_CODOPE,__aCdCri099[1],__aCdCri099[2],clocalExec)
		
		//Retorna a consulta de duplicidade de pagamento
		cAli063 := getNextAlias()
		
		//Executa a consulta
		PlRt063Qry(cAli063,cTipoGuia,nRecBD6,nRecBD7)
		
		if !(cAli063)->(eof())
			
			// foi feito esse tratamento para que esse bloquio não sobreponha outro assim jogo o proximo probleio para o array
			if BD7->BD7_BLOPAG <> "1" .and. empty(BD7->BD7_MOTBLO)
				
				aadd(aUnds,BD7->BD7_CODUNM)
				
				BD7->(recLock("BD7",.f.))
					BD7->BD7_BLOPAG := "1"
					BD7->BD7_MOTBLO := __aCdCri099[1]
					BD7->BD7_DESBLO := PLSBCTDESC() + ' -  Protocolo: ' + (cAli063)->BD6_CODPEG + ' na guia: ' + (cAli063)->BD6_NUMERO
				BD7->(msUnLock())
				
			//cria o bdx sem que a guia vá para anlaise de glosas
			else
				
				aBDXSeAnGl[1] := .f.
				
				aadd(aBDXSeAnGl[2],{__aCdCri099[1],PLSBCTDESC()	,"",BCT->BCT_NIVEL,BCT->BCT_TIPO,BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_SEQUEN,BD6->BD6_DESPRO})
				
			endIf
			
		endIf
		
		if select(cAli063) > 0
			(cAli063)->(dbCloseArea())
		endIf
		
	endIf
	
	if len(aUnds) > 0 .and. BD6->BD6_BLOPAG <> '1'
		 	
	 	PLSPOSGLO(BD6->BD6_CODOPE,__aCdCri099[1],__aCdCri099[2],clocalExec)
	 	
		BD6->( recLock("BD6",.f.) )
			BD6->BD6_BLOPAG := "1"
			BD6->BD6_MOTBPG := __aCdCri099[1]
			BD6->BD6_DESBPG := PLSBCTDESC()
		BD6->( msUnLock() )
		
	endIf
	
endIf 

return

/*/{Protheus.doc} setUsuGer
Usuario generico bloqueia a guia e envia para conferencia
@type function
@author PLSTEAM
@since 26.12.16
@version 1.0
/*/
function setUsuGer()
local cMod			:= modulo11(BD6->BD6_CODOPE+BD6->BD6_CODEMP + "99999999")
local cMatrAntGen 	:= BD6->BD6_CODOPE+BD6->BD6_CODEMP + "99999999" + cMod

//E usuario generico, bloqueia e enviar para conferencia
if allTrim(BD6->BD6_MATANT) == allTrim(cMatrAntGen) 
	
	if PLSPOSGLO(PLSINTPAD(),__aCdCri091[1],__aCdCri091[2],clocalExec,'1')
		
		if !IsInCallStack("PLSA500ACT")
			
			//Bloqueio e envia para conferencia
			BD6->(recLock("BD6",.f.))
				BD6->BD6_BLOPAG := "1"
				BD6->BD6_MOTBPG := __aCdCri091[1]
				BD6->BD6_DESBPG := PLSBCTDESC()
			BD6->(msUnLock())
			
		endIf
		
		if BD7->(dbSeek(xFilial('BD6')+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)))
			
			while !BD7->(eof()) .and. xFilial('BD6')+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN) == ;
									  BD7->(BD7_FILIAL+BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_SEQUEN)
				
				BD7->(recLock("BD7",.f.))
					BD7->BD7_BLOPAG := BD6->BD6_BLOPAG
					BD7->BD7_MOTBLO := BD6->BD6_MOTBPG
					BD7->BD7_DESBLO := BD6->BD6_DESBPG
				BD7->(msUnLock())
				
			BD7->(DbSkip())
			endDo
			
		endIf
		
	endIf
	
endIf
	
return

/*/{Protheus.doc} setCopAT
Função para calcular o valor da coparticipaçao na alta da internacao
@type function
@author TOTVS
@since 12/12/13
@version 1.0
/*/
function setCopAT(cTipoGuia, cCodOPE, cCodLDP, cCodPEG, cNumero, cOriMov, dData,;
				  cOpeUsr, cCodEmp, cMatric, cTipReg, cCodPad, cCodPro,;
				  cGuiInt, aSadt, cTabCop, nVlrPagBru, nValCopF, lAnaGloCP)
local nQtdProc 	 	:= 0
local nValCop	 	:= 0
local nCopPag	 	:= 0
local nValPag	 	:= 0
local nTotPag    	:= 0
local nQdtProPag 	:= 0
local nPgto		 	:= 0
local nDI		 	:= 0
local nG		 	:= 0
local nDadGlo	 	:= 0
local nDadInt	 	:= 0
local cSQL 		 	:= ""
local cCodigo	 	:= ""
local cGuia 		:= ""
local lMatric	 	:= .F.
local lQuery     	:= .F.
local aDadInt	 	:= {}
local aDadGlo	 	:= {}
local aAreaBRT	 	:= BRT->(getArea())
local aAreaBRU	 	:= BRU->(getArea())
local aAreaBD6	 	:= BD6->(getArea())
local aAreaBE4	 	:= BE4->(getArea())
local lGlosado   	:= getNewPar("MV_PLGLOSA",.F.)
local cPegBDX    	:= ""
local nQuant		:= 0
local nDif			:= 0
local nCents		:= 0

default cCodOpe 	:= ""
default cCodLDP 	:= ""
default cCodPEG 	:= ""
default cNumero 	:= ""
default cMatric 	:= ""
default cGuiInt 	:= ""
default cTabCop 	:= ""
default cTipoGuia 	:= ""
default cCodEmp 	:= ""
default cTipReg 	:= ""
default dData 		:= stod("")
default aSadt 		:= {}
default lAnaGloCP	:= .F.

if !lAnaGloCP
	nVlrPag +=  nVlrPagBru
endIf

// Se for uma SADT pego todas as guias que estão
// relacionadas com a internação e pego os valores
// de coparticipação que já foram calculados.
if lGlosa .and. lGlosado
	cSQL := "  SELECT BDX_CODOPE, BDX_CODLDP, BDX_CODPEG, BDX_NUMERO, BDX_ORIMOV, BDX_SEQUEN, BDX_CODPAD, BDX_CODPRO, BDX_ACAO  "
	cSQL += "  FROM " + retSQLName("BDX")+" BDX "
	cSQL += "  INNER JOIN "+retSQLName("BD6")+" BD6 "
	cSQL += "  ON BD6_FILIAL  = '"+xFilial("BD6")+"' "
	cSQL += "  AND BD6_OPEUSR  = '"+cCodOpe+"' "
	cSQL += "  AND BD6_CODLDP = '"+cCodLDP+"' "
	cSQL += "  AND BD6_CODPEG = '"+cCodPEG+"' "
	cSQL += "  AND BD6_NUMERO = '"+cNumero+"' "
	cSQL += "  AND BDX_CODOPE = BD6_CODOPE  "
	cSQL += "  AND BDX_CODLDP = BD6_CODLDP  "
	cSQL += "  AND BDX_CODPEG = BD6_CODPEG  "
	cSQL += "  AND BDX_NUMERO = BD6_NUMERO  "
	cSQL += "  AND BD6.D_E_L_E_T_ <> '*'    "
	cSQL += "  WHERE BDX_FILIAL = '"+xFilial("BDX")+"' "
	cSQL += "  AND BDX_CODOPE = '"+cCodOpe+"' "
	cSQL += "  AND BDX.D_E_L_E_T_ <> '*'  "
	cSQL += "  AND BDX_CODLDP = '"+cCodLDP+"' "
	cSQL += "  AND BDX_CODPEG = '"+cCodPEG+"' "
	cSQL += "  AND BDX_NUMERO = '"+cNumero+"' "
	cSQL += "  AND BDX_ORIMOV = '"+cOriMov+"' "
	cSQL += "  AND (BDX_ACAO = '1' "
	cSQL += "  OR BDX_ACAO = '3') "
	cSQL += "  GROUP BY BDX_CODOPE, BDX_CODLDP, BDX_CODPEG, BDX_NUMERO, BDX_ORIMOV, BDX_SEQUEN, "
	cSQL += "  BDX_CODPAD, BDX_CODPRO, BDX_ACAO "
	
	if Select("PLSGLO") > 0
		PLSINT->(dbCloseArea())
	endIf
	
	PLSQuery(cSQL,"PLSGLO")
	
	PLSGLO->(dbGoTop())
	while !PLSGLO->(eof())
		
		aadd(aDadGlo,{	PLSGLO->BDX_CODOPE,;
						PLSGLO->BDX_CODLDP,;
						PLSGLO->BDX_CODPEG,;
						PLSGLO->BDX_NUMERO,;
						PLSGLO->BDX_ORIMOV,;
						PLSGLO->BDX_SEQUEN,;
						PLSGLO->BDX_CODPAD,;
						PLSGLO->BDX_CODPRO})
		
		cPegBDX := PLSGLO->BDX_CODPEG
		
		PLSGLO->(dbSkip())
	endDo
	
	nDadGlo := len(aDadGlo)
	
	PLSGLO->(dbCloseArea())
endIf

// Se for uma SADT pego todas as guias que estão
// relacionadas com a internação e pego os valores
// de coparticipação que já foram calculados.
if aSadt <> NIL .and. len(aSadt) > 0
	
	cSQL := " SELECT BD6_CODOPE, BD6_CODLDP, BD6_CODPEG, BD6_NUMERO, BD6_ORIMOV, BD6_SEQUEN, "
	cSQL += " BD6_CODPAD, BD6_CODPRO, BD6_VLRPAG, BD6_VLRPF, BD6_FASE, BD6_DATPRO, BD6_MATRIC, BD6_BLOPAG "
	cSQL += " FROM " + retSQLName("BD6")+" BD6 "
	
	cSQL += " INNER JOIN "+retSQLName("BD5")+" BD5 "
	cSQL += " ON BD5_FILIAL  = '"+xFilial("BD5")+"' "
	cSQL += " AND BD5_OPEUSR = '"+aSadt[1][1]+"' "
	cSQL += " AND BD5_CODEMP = '"+aSadt[1][2]+"' "
	cSQL += " AND BD5_MATRIC = '"+aSadt[1][3]+"' "
	cSQL += " AND BD5_TIPREG = '"+aSadt[1][4]+"' "
	cSQL += " AND BD5_DIGITO = '"+aSadt[1][5]+"' "
	cSQL += " AND BD5_DATPRO >= '"+DTOS(aSadt[1][6])+"' "
	cSQL += " AND BD5_DATPRO <= '"+DTOS(dData)+"' "
	cSQL += " AND BD5_HORPRO >= '"+aSadt[1][11]+"' "
	cSQL += " AND BD5_OPEUSR = BD6_OPEUSR "
	cSQL += " AND BD5_CODEMP = BD6_CODEMP "
	cSQL += " AND BD5_MATRIC = BD6_MATRIC "
	cSQL += " AND BD5_TIPREG = BD6_TIPREG "
	cSQL += " AND BD5_DIGITO = BD6_DIGITO "
	cSQL += " AND BD5_DATPRO = BD6_DATPRO "
	cSQL += " AND BD5_HORPRO = BD6_HORPRO "
	cSQL += " AND BD5.D_E_L_E_T_ <> '*' "
	
	cSQL += " WHERE BD6_FILIAL = '" + xFilial("BD6") +"' "
	cSQL += " AND BD6_SITUAC = '1' " //ATIVA
	cSQL += " AND BD6_TIPGUI = '" + G_SADT_ODON + "' "
	cSQL += " AND BD6.D_E_L_E_T_ <> '*' "
	
	if nDadGlo > 0
		
		for nG := 1 to nDadGlo
			cSQL += " AND BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN+BD6_CODPAD+BD6_CODPRO <> '"+aDadGlo[nG][1]+aDadGlo[nG][2]+aDadGlo[nG][3]+aDadGlo[nG][4]+aDadGlo[nG][5]+aDadGlo[nG][6]+aDadGlo[nG][7]+aDadGlo[nG][8]+"' "
		next nG
		
	endIf
	
	cSQL += " GROUP BY BD6_CODOPE, BD6_CODLDP, BD6_CODPEG, BD6_NUMERO, BD6_ORIMOV, BD6_SEQUEN, "
	cSQL += " BD6_CODPAD, BD6_CODPRO, BD6_VLRPAG, BD6_VLRPF, BD6_FASE, BD6_DATPRO, BD6_MATRIC, BD6_BLOPAG "
	
	if Select("PLSINT") > 0
		PLSINT->(dbCloseArea())
	endIf
	
	PLSQuery(cSQL,"PLSINT")
	
	TcSetField("PLSINT","BD6_VLRPAG","N",17,2)
	TcSetField("PLSINT","BD6_VLRPF","N",17,2)
	
	PLSINT->(dbGoTop())
	while !PLSINT->(eof())
		
		if PLSINT->BD6_BLOPAG == '0' .or. empty(PLSINT->BD6_BLOPAG)
			
			//1=Digitacao;2=Conferencia;3=Pronta;4=Faturada
			if PLSINT->BD6_FASE == PRONTA .and. PLSINT->BD6_CODPEG <> cPegBDX
				
				nPgto 	+= PLSINT->BD6_VLRPF
				nValPag += PLSINT->BD6_VLRPAG
				
			endIf
			
		endIf
		
		PLSINT->(dbSkip())
	endDo
	PLSINT->(dbCloseArea())
	
	//Busco as guias de Resumo e de Internação para pegar os
	//valores que já foram calculados de coparticipação.
	cSQL := " SELECT BD6_CODOPE, BD6_CODLDP, BD6_CODPEG, BD6_NUMERO, BD6_ORIMOV, BD6_SEQUEN, "
	cSQL += " BD6_CODPAD, BD6_CODPRO, BD6_VLRPAG, BD6_VLRPF, BD6_FASE, BD6_DATPRO, BD6_MATRIC, "
	cSQL += " BD6_OPEUSR, BD6_CODEMP, BD6_TIPREG, BD6_BLOPAG "
	cSQL += " FROM " + retSQLName("BD6")+" BD6 "
	cSQL += " INNER JOIN "+retSQLName("BE4")+" BE4 "
	cSQL += " ON BE4_FILIAL  = '"+xFilial("BE4")+"' "
	cSQL += " AND BE4_CODOPE  = '"+cCodOpe+"' "
	cSQL += " AND BE4_CODEMP = '"+cCodEmp+"' "
	cSQL += " AND BE4_MATRIC = '"+cMatric+"' "
	cSQL += " AND BE4_TIPREG = '"+cTipReg+"' "
	cSQL += " AND (BE4_DATPRO >= '"+DTOS(aSadt[1][6])+"' "
	cSQL += " AND (BE4_TIPGUI = '" + G_SOL_INTER + "' OR BE4_TIPGUI = '"+ G_RES_INTER +"') "
	
	if !empty(aSadt[1][7]) .and. (aSadt[1][10]) == '03'//internaçao
		cSQL += " AND BE4_DATPRO <= '"+DTOS(aSadt[1][7])+"' "
		cSQL += " OR  BE4_DTALTA <= '"+DTOS(aSadt[1][7])+"' "
	endIf
	
	cSQL += " ) "
	cSQL += " AND BE4_CODOPE = BD6_CODOPE "
	cSQL += " AND BE4_CODLDP = BD6_CODLDP "
	cSQL += " AND BE4_CODPEG = BD6_CODPEG "
	cSQL += " AND BE4_NUMERO = BD6_NUMERO "
	cSQL += " AND BE4_MATRIC = BD6_MATRIC "
	cSQL += " AND BE4.D_E_L_E_T_ <> '*' "
	cSQL += " WHERE BD6_FILIAL = '" + xFilial("BD6") +"' "
	cSQL += " AND BD6_CODOPE = '"+cCodOpe+"' "
	cSQL += " AND BD6_SITUAC = '1' " //ATIVA
	cSQL += " AND BD6.D_E_L_E_T_ <> '*' "
	
	if Select("PLSINT") > 0
		PLSINT->(dbCloseArea())
	endIf
	
	PLSQuery(cSQL,"PLSINT")
	
	TcSetField("PLSINT","BD6_VLRPAG","N",17,2)
	TcSetField("PLSINT","BD6_VLRPF","N",17,2)
	
	PLSINT->(dbGoTop())
	while !PLSINT->(eof())
		
		lQuery := .T.
		
		if PLSINT->BD6_BLOPAG == '0' .or. empty(PLSINT->BD6_BLOPAG)
			
			//1=Digitacao;2=Conferencia;3=Pronta;4=Faturada
			if PLSINT->BD6_FASE == PRONTA
				
				nPgto 	+= PLSINT->BD6_VLRPF
				nValPag += PLSINT->BD6_VLRPAG
				
			endIf
			
		endIf
		PLSINT->(dbSkip())
		
	endDo
	PLSINT->(dbCloseArea())
	
else
	// Se a mudança de fase for de uma internaçao ou de um resumo,
	// verifico se tem alguma SADT e pego os valores de coparticipação
	// já calculados de SADT + Resumo ou + internação.
	cSQL := "SELECT BD6_CODOPE, BD6_CODEMP, BD6_MATRIC, BD6_TIPREG, BD6_DIGITO, BD6_DATPRO, BD6_TIPGUI, "
	cSQL += " BD6_NUMERO, BD6_VLRPF, BD6_VLRPAG, BD6_FASE, BD6_CODLDP, BD6_CODPEG, BD6_ORIMOV, BD6_SEQUEN, "
	cSQL += " BD6_CODPAD, BD6_CODPRO, BD6_MATRIC, BD6_OPEUSR, BD6_CODEMP, BD6_TIPREG, BD6_BLOPAG "
	cSQL += " FROM "+retSQLName("BD6")+" BD6 "
	cSQL += " INNER JOIN "+retSQLName("BD5")+" BD5 "
	cSQL += " ON BD6_FILIAL = '"+xFilial("BD6")+"' AND "
	cSQL += " BD6_CODOPE  = '"+cCodOpe+"' AND "
	cSQL += " BD6_CODEMP  = '"+cCodEmp+"' AND "
	cSQL += " BD6_MATRIC  = '"+cMatric+"' AND "
	cSQL += " BD6_TIPREG  = '"+cTipReg+"' AND "
	cSQL += " (BD6_DATPRO >= '"+dtos(dData)+"' OR "
	cSQL += " BD6_DATPRO  = '' ) AND "
	cSQL += " BD6_OPEUSR  = BD5_OPEUSR AND "
	cSQL += " BD6_CODEMP  = BD5_CODEMP AND "
	
	cSQL += " BD6_TIPREG  = BD5_TIPREG AND "
	cSQL += " BD6_DIGITO  = BD5_DIGITO AND "
	cSQL += " BD5.D_E_L_E_T_ = '' "
	cSQL += " WHERE "
	
	if cTipoGuia == '03'
		
		cSQL += " (BD6_TIPGUI  = '" + G_SADT_ODON + "' "
		cSQL += " OR BD6_TIPGUI  = '" + G_RES_INTER + "') AND "
		
	elseIf cTipoGuia == G_RES_INTER
		
		cSQL += " (BD6_TIPGUI  = '"+ G_SADT_ODON +"' "
		cSQL += " OR BD6_TIPGUI  = '"+ G_SOL_INTER +"') AND "
		
	endIf
	
	cSQL += " BD6.D_E_L_E_T_ = '' "
	cSQL += " GROUP BY BD6_CODOPE,BD6_CODEMP,BD6_MATRIC,BD6_TIPREG, BD6_DIGITO, BD6_DATPRO, BD6_TIPGUI, "
	cSQL += " BD6_NUMERO, BD6_VLRPF, BD6_VLRPAG, BD6_FASE,BD6_CODLDP, BD6_CODPEG, BD6_ORIMOV, BD6_SEQUEN, "
	cSQL += " BD6_CODPAD, BD6_CODPRO, BD6_MATRIC, BD6_OPEUSR, BD6_CODEMP, BD6_TIPREG, BD6_BLOPAG "
	
	if Select("PLSINT") > 0
		PLSINT->(dbCloseArea())
	endIf
	
	PLSQuery(cSQL,"PLSINT")    //SADTS
	
	while !PLSINT->(eof())
		
		if PLSINT->BD6_BLOPAG == '0' .or. empty(PLSINT->BD6_BLOPAG)
			
			if PLSINT->BD6_FASE == PRONTA
				
				nPgto 	+= PLSINT->BD6_VLRPF
				nValPag += PLSINT->BD6_VLRPAG
				
			endIf
			
		endIf
		
		PLSINT->(dbSkip())
		
	endDo
	
	PLSINT->(dbGoTop())
	
	if cTipoGuia == '03'
		
		while !PLSINT->(eof())
			
			aadd(aDadInt,{	PLSINT->BD6_CODOPE,;
				PLSINT->BD6_CODLDP,;
				PLSINT->BD6_CODPEG,;
				PLSINT->BD6_NUMERO,;
				PLSINT->BD6_ORIMOV,;
				PLSINT->BD6_SEQUEN,;
				PLSINT->BD6_CODPAD,;
				PLSINT->BD6_CODPRO})
			PLSINT->(dbSkip())
			
		endDo
		
	endIf
	
	nDadInt := len(aDadInt)
	PLSINT->(dbCloseArea())
endIf

// Pego cada guia na hora da Inclusão ou da Mudança de Fase
// e vou aplicando a nova regra de coparticipação.
if (cTipoGuia == '02' .and. lQuery) .or. cTipoGuia $ '03,05'
	
	cSQL := " SELECT BD6_FILIAL, BD6_CODOPE, BD6_CODLDP, BD6_CODPEG, BD6_NUMERO, BD6_ORIMOV, BD6_SEQUEN, BD6_CODPAD, BD6_CODPRO, "
	cSQL += " BD6_VLRPAG, BD6.BD6_VLRPF, BD6.BD6_FASE, BD6_OPEUSR, BD6_CODEMP, BD6_MATRIC, BD6_TIPREG, BD6_DATPRO, BD6_HORPRO, "
	cSQL += " BD6_BLOPAG, BD6_TIPGUI, BD6.R_E_C_N_O_ AS RECBD6  "
	
	if cTipoGuia $ "03,05" // Internação,Resumo
		cSQL += " , BE4_GUIINT, BE4_MATRIC, BE4_DTALTA, BE4_HRALTA, BE4_TIPALT "
	elseIf cTipoGuia == "02" // Internação,Resumo
		cSQL += " , BD5_MATRIC "
	endIf
	
	cSQL += " FROM " + retSQLName("BD6")+" BD6 "
	
	if cTipoGuia == '02'//SADT
		cSQL += " INNER JOIN "+retSQLName("BD5")+" BD5 "
		cSQL += " ON BD5_FILIAL = '"+xFilial("BD5")+"' "
		cSQL += " AND BD5_OPEUSR  = '"+cCodOpe+"' "
		cSQL += " AND BD5_CODLDP = '"+cCodLDP+"' "
		cSQL += " AND BD5_CODPEG = '"+cCodPEG+"' "
		cSQL += " AND BD5_NUMERO = '"+cNumero+"' "
		cSQL += " AND BD5_MATRIC = '"+cMatric+"' "
		cSQL += " AND BD5_OPEUSR = BD6_CODOPE "
		cSQL += " AND BD5_CODLDP = BD6_CODLDP "
		cSQL += " AND BD5_CODPEG = BD6_CODPEG "
		cSQL += " AND BD5_NUMERO = BD6_NUMERO "
		cSQL += " AND BD5_MATRIC = BD6_MATRIC "
		cSQL += " AND BD5.D_E_L_E_T_ <> '*' "
		
	else
		cSQL += " INNER JOIN "+retSQLName("BE4")+" BE4 "
		cSQL += " ON BD6_FILIAL = BE4_FILIAL "
		cSQL += " AND BD6_CODOPE = BE4_CODOPE "
		cSQL += " AND BE4_MATRIC = BD6_MATRIC "
		cSQL += " AND BE4_FILIAL = '"+xFilial("BE4")+"' "
		cSQL += " AND BE4_CODOPE  = '"+cCodOpe+"' "
		cSQL += " AND BE4_MATRIC = '"+cMatric+"' "
		cSQL += " AND BE4_DTALTA <> '' "
		cSQL += " AND BE4_DATPRO <> '' "
		cSQL += " AND BE4_CODOPE = BD6_CODOPE "
		cSQL += " AND BE4_CODLDP = BD6_CODLDP "
		cSQL += " AND BE4_CODPEG = BD6_CODPEG "
		cSQL += " AND BE4_NUMERO = BD6_NUMERO "
		cSQL += " AND BE4_MATRIC = BD6_MATRIC "
		cSQL += " AND BE4.D_E_L_E_T_ <> '*' "
	endIf
	
	if !empty(cGuiInt)
		cSQL += " AND BE4_GUIINT = '"+cGuiInt+ "'"   //Se houver numero de solicitaçao, filtra por ele tambem para trazer os resumos de internaçao.
		cGuia := cGuiInt
	endIf
	
	cSQL += " WHERE BD6_SITUAC = '1' " //ATIVA
	cSQL += " AND BD6.D_E_L_E_T_ <> '*' "
	
	if empty(cGuiInt) //se a mudança for de uma guia de internaçao filtra os dados desta condiçao
		
		if cTipoGuia $ "03,05" // Internação,Resumo
			
			cSQL += " AND (BE4_GUIINT = '"+cCodOpe+cCodLDP+cCodPEG+cNumero+ "'"
			cSQL += " OR BD6_CODLDP = '"+cCodLDP+"' "
			cSQL += " AND BD6_CODPEG = '"+cCodPEG+"') "
			
		else
			
			cSQL += " AND BD6_CODLDP = '"+cCodLDP+"' "
			cSQL += " AND BD6_CODPEG = '"+cCodPEG+"' "
			
			if nDadGlo > 0
				
				for nG := 1 to nDadGlo
					cSQL += " AND BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN+BD6_CODPAD+BD6_CODPRO <> '"+aDadGlo[nG][1]+aDadGlo[nG][2]+aDadGlo[nG][3]+aDadGlo[nG][4]+aDadGlo[nG][5]+aDadGlo[nG][6]+aDadGlo[nG][7]+aDadGlo[nG][8]+"' "
				next nG
				
			endIf
			
		endIf
		
	endIf
	
	cSQL += " ORDER BY BD6_CODOPE, BD6_CODLDP, BD6_CODPEG, BD6_NUMERO, BD6_ORIMOV, BD6_SEQUEN, BD6_CODPAD, BD6_CODPRO "
endIf

if Select("PLSBD6") > 0
	PLSBD6->(dbCloseArea())
endIf

PLSQuery(cSQL,"PLSBD6")

TcSetField("PLSBD6","BD6_VLRPAG","N",17,2)
TcSetField("PLSBD6","BD6_VLRPF","N",17,2)

dbSelectArea("PLSBD6")
PLSBD6->(dbGoTop())

if !PLSBD6->(eof()) .and. empty(cGuia)
	cGuia := PLSBD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO)
endIf

while !PLSBD6->(eof())
	
	//INTERNAÇAO
	if cTipoGuia == '03'
		
		if BD6->(MsSeek(xFilial("BD6")+PLSBD6->BD6_CODOPE+PLSBD6->BD6_CODLDP+PLSBD6->BD6_CODPEG+PLSBD6->BD6_NUMERO))
			
			if BD6->BD6_BLOPAG == '0' .or. empty(BD6->BD6_BLOPAG)
				
				if BD6->BD6_NUMERO == cNumero .and. BD6->BD6_CODPEG == cCodPEG
					
					nTotPag := BD6->BD6_VLRPAG
					nQtdProc ++
					
				endIf
				
			endIf
			
		endIf
		
	elseIf cTipoGuia == '05'//RESUMO
		
		if PLSBD6->BD6_BLOPAG == '0' .or. empty(PLSBD6->BD6_BLOPAG)
			
			if !lAnaGloCP .and. PLSBD6->BD6_VLRPF > 0
				
				if PLSBD6->BD6_FASE == PRONTA
					
					nTotPag += PLSBD6->BD6_VLRPAG
					nCopPag += PLSBD6->BD6_VLRPF
					
				endIf
				
			elseIf lAnaGloCP
				nTotPag += PLSBD6->BD6_VLRPAG
			endIf
			
			if PLSBD6->BD6_NUMERO == cNumero .and. PLSBD6->BD6_CODPEG == cCodPEG
				nQtdProc ++
			endIf
			
		endIf
		
	//SADT
	elseIf cTipoGuia == '02'
		
		if BD6->(MsSeek(xFilial("BD6")+PLSBD6->BD6_CODOPE+PLSBD6->BD6_CODLDP+PLSBD6->BD6_CODPEG+PLSBD6->BD6_NUMERO+PLSBD6->BD6_ORIMOV+PLSBD6->BD6_SEQUEN+PLSBD6->BD6_CODPAD+PLSBD6->BD6_CODPRO))
			
			if PLSBD6->BD6_BLOPAG == '0' .or. empty(PLSBD6->BD6_BLOPAG)
				
				if PLSBD6->BD6_VLRPF > 0
					
					if PLSBD6->BD6_FASE == DIGITACAO
						
						if PLSBD6->BD6_VLRPAG > 0
							
							nTotPag += PLSBD6->BD6_VLRPAG
							nCopPag += PLSBD6->BD6_VLRPF
							
							nQdtProPag ++
							
						else
							nQtdProc ++
						endIf
						
					else
						nQtdProc ++
					endIf
					
				else
					nQtdProc ++
				endIf
				
			endIf
			
		endIf
		
	endIf
	
	PLSBD6->(dbSkip())
endDo

if nPgto > 0
	nCopPag := nPgto + nCopPag
endIf

if nQtdProc == 0
	
	nQtdProc := nQdtProPag
	
	if nPgto == 0
		nCopPag := 0
	endIf
	
endIf

if nVlrPag == 0 .and. !lAnaGloCP
	
	nVlrPag := BD6->BD6_VLRPAG
	
elseIf lAnaGloCP
	nVlrPag := 0
endIf

nValPag := nValPag + nVlrPag + nTotPag

PLSBD6->(dbGotop())

dbSelectArea("BRT")
dbSetOrder(1)//BRT_FILIAL, BRT_CODIGO, BRT_NOME, BRT_VIGINI, BRT_VIGFIM

if BRT->(MsSeek(xFilial("BRT")+cTabCop))
	
	cCodigo := BRT->BRT_CODIGO
	
	if dDataBase >= BRT->BRT_VIGINI .and. (dDataBase <= BRT->BRT_VIGFIM .or. empty(BRT->BRT_VIGFIM))
		
		dbSelectArea("BRU")
		dbSetOrder(1)//BRT_FILIAL, BRT_CODIGO, BRT_NOME, BRT_VIGINI, BRT_VIGFIM
		
		if BRU->(MsSeek(xFilial("BRU")+cCodigo))
			
			while !BRU->(eof())
				
				if (xFilial("BRU")+BRU->BRU_CODIGO) == (xFilial("BRU")+cCodigo)
					
					if nValPag >= BRU->BRU_VLRINI .and. nValPag <= BRU->BRU_VLRFIM
						
						//Pego o valor sem decimais
						nValCop := (BRU->BRU_VLRCOP - nCopPag) / nQtdProc 
						
						//Pego o valor apenas das decimais
						nDif := (BRU->BRU_VLRCOP - nCopPag) - (BRU->BRU_VLRCOP - nCopPag) 
						
						//Calculo o valor com decimais
						nCents := nValCop + nDif 
						
						nValCopF := (BRU->BRU_VLRCOP - nCopPag)
						
						Exit
					endIf
					
				endIf
				
				BRU->(dbSkip())
			endDo
			
		endIf
		
	endIf
	
endIf

dbSelectArea("BD6")
dbSetOrder(1)//BD6_FILIAL, BD6_CODOPE, BD6_CODLDP, BD6_CODPEG, BD6_NUMERO, BD6_ORIMOV, BD6_SEQUEN, BD6_CODPAD, BD6_CODPRO

while !PLSBD6->(eof())
	
	nQuant ++
	
	if BD6->(MsSeek(xFilial("BD6")+PLSBD6->BD6_CODOPE+PLSBD6->BD6_CODLDP+PLSBD6->BD6_CODPEG+PLSBD6->BD6_NUMERO+PLSBD6->BD6_ORIMOV+PLSBD6->BD6_SEQUEN+PLSBD6->BD6_CODPAD+PLSBD6->BD6_CODPRO))
		
		if (BD6->BD6_FASE == DIGITACAO .or. lGlosa) .and. BD6->BD6_SITUAC == '1' .and. (BD6->BD6_BLOPAG == '0' .or. empty(BD6->BD6_BLOPAG))
			
			// Internação,Resumo
			if cTipoGuia $ "03,05"
				lMatric := BD6->BD6_MATRIC == PLSBD6->BE4_MATRIC
			elseIf cTipoGuia == "02"
				lMatric := BD6->BD6_MATRIC == PLSBD6->BD5_MATRIC
			endIf
			
			if lMatric
				
				BD6->(recLock("BD6",.F.))
				
				if nValCop > 0
					
					if nQuant == nQtdProc
						
						nValCop := nCents //no ultimo registro gravo o valor com decimais
						
						BD6->BD6_VLRPF  := nValCop
						BD6->BD6_VLRTPF := nValCop
						BD6->BD6_CONSOL := '0'
						BD6->BD6_TPPF   := "1"
						
					else
						
						BD6->BD6_VLRPF  := nValCop
						BD6->BD6_VLRTPF := nValCop
						BD6->BD6_CONSOL := '0'
						BD6->BD6_TPPF   := "1"
						
					endIf
					
				endIf
				BD6->( msUnlock() )
				
				dbSelectArea("BE4")
				BE4->(dbSetorder(1)) //BE4_FILIAL, BE4_CODOPE, BE4_CODLDP, BE4_CODPEG, BE4_NUMERO, BE4_SITUAC, BE4_FASE
				
				if BE4->(MsSeek(xFilial("BE4")+cGuia)) //POSIONO NA INTERNAÇAO PARA SABER SE ESTA COM A ALTA FECHADA
					
					if (empty(BE4->BE4_DTALTA) .or. BE4->BE4_DTALTA <= ddataBase) .and. !empty(BE4->BE4_HRALTA) .and. !empty(BE4->BE4_TIPALT)
						
						BD6->(recLock("BD6",.F.))
						BD6->BD6_CONSOL  := '1'
						BD6->( msUnlock() )
						
						dbSelectArea("BD6")
						dbSetOrder(1)//BD6_FILIAL, BD6_CODOPE, BD6_CODLDP, BD6_CODPEG, BD6_NUMERO, BD6_ORIMOV, BD6_SEQUEN, BD6_CODPAD, BD6_CODPRO
						
						for nDI := 1 to nDadInt
							
							if BD6->(MsSeek(xFilial("BD6")+aDadInt[ndi][1]+aDadInt[ndi][2]+aDadInt[ndi][3]+aDadInt[ndi][4]+aDadInt[ndi][5]+aDadInt[ndi][6]+aDadInt[ndi][7]+aDadInt[ndi][8]))
								
								BD6->(recLock("BD6",.F.))
								BD6->BD6_CONSOL  := '1'
								BD6->( msUnlock() )
								
							endIf
							
						next nDI
						
					endIf
					
				else
					
					BE4->(dbSetorder(4)) //BE4_FILIAL, BE4_OPEUSR, BE4_CODEMP, BE4_MATRIC, BE4_TIPREG, BE4_DATPRO, BE4_HORPRO
					if BE4->(MsSeek(xFilial("BE4")+PLSBD6->(BD6_OPEUSR+BD6_CODEMP+BD6_MATRIC+BD6_TIPREG)))
						
						if (empty(BE4->BE4_DTALTA) .or. BE4->BE4_DTALTA <= ddataBase) .and. !empty(BE4->BE4_HRALTA) .and. !empty(BE4->BE4_TIPALT)
							
							BD6->(recLock("BD6",.F.))
							BD6->BD6_CONSOL  := '1'
							BD6->( msUnlock() )
							
							dbSelectArea("BD6")
							dbSetOrder(1)//BD6_FILIAL, BD6_CODOPE, BD6_CODLDP, BD6_CODPEG, BD6_NUMERO, BD6_ORIMOV, BD6_SEQUEN, BD6_CODPAD, BD6_CODPRO
							
							for nDI := 1 to nDadInt
								
								if BD6->(MsSeek(xFilial("BD6")+aDadInt[ndi][1]+aDadInt[ndi][2]+aDadInt[ndi][3]+aDadInt[ndi][4]+aDadInt[ndi][5]+aDadInt[ndi][6]+aDadInt[ndi][7]+aDadInt[ndi][8]))
									
									BD6->(recLock("BD6",.F.))
									BD6->BD6_CONSOL  := '1'
									BD6->( msUnlock() )
									
								endIf
								
							next nDI
							
						endIf
						
					endIf
					
				endIf
				restArea(aAreaBE4)
				
			endIf
			
		endIf
		
	endIf
	PLSBD6->(dbSkip())
	
endDo

PLSBD6->(dbCloseArea())

restArea(aAreaBRU)
restArea(aAreaBRT)
restArea(aAreaBD6)

return

/*/{Protheus.doc} setLimFra
limite de franquia
O tratamento abaixo é para ajustar os valores de coparticipação caso tenha sido informado o mesmo procedimento mais de uma vez na guia
Essa situação pode ocorrer em um xml por exemplo, onde o prestador pode enviar a cobrança de cada participação de um procedimento
separadamente, gerando mais de um BD6 para o mesmo evento, com isso pode ocorrer da coparticipação dos pedaços separados ficarem maior
Que o total da franquia, quando somados.
Se não tem limite de franquia, nem entra aqui
@type function
@author TOTVS
@since 27/12/16
@version 1.0
/*/
function setLimFra(nLimFra, nVlrTAD, nVlrBPF, nVlrTPF, nVlrPF)
local nVlrPFZZZ		:= 0
local nZZ			:= 0
local nRecZZZ		:= BD6->(recno()) //eventualmente vou passar no registro original, não irei considerar
local cChvZZZ		:= BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV) //Chave de busca, vamos olhar a guia toda
local cChvDupZZZ	:= BD6->(BD6_CODPAD+BD6_CODPRO+ dtos(BD6_DATPRO)) //Chave de duplicidade, procedimento + data (vamos olhar na guia, então o beneficiário é sempre o mesmo
local lFoundZZZ		:= .f.
local aCmpBD7ZZ		:= {}
local aCmpwhilZ		:= {}
local aAreaZZZ 		:= BD6->(GetArea())
local aArea7ZZ 		:= BD7->(GetArea())

BD7->(dbSetOrder(1))
if BD7->(msSeek(xFilial("BD7") + cChvZZZ + BD6->BD6_SEQUEN))
	
	while BD7->(BD7_FILIAL+BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_SEQUEN) == cChvZZZ + BD6->BD6_SEQUEN
		
		//Array com as participações do procedimento que estamos verificando
		aAdD(aCmpBD7ZZ, allTrim(BD7->BD7_CODUNM))
		
	BD7->(DbSkip())
	endDo
	
endIf

if BD6->(msSeek(xFilial("BD6") + cChvZZZ))
	
	while ( !(BD6->(eof())) .and. cChvZZZ == BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV) )
		
		aCmpwhilZ	:= {}
		lFoundZZZ	:= .f.
		
		if BD6->(recno()) <> nRecZZZ .and. BD6->(BD6_CODPAD+BD6_CODPRO + dtos(BD6_DATPRO)) == cChvDupZZZ
			
			if BD7->(msSeek(xFilial("BD7") + cChvZZZ + BD6->BD6_SEQUEN))
				
				while BD7->(BD7_FILIAL+BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_SEQUEN) == cChvZZZ + BD6->BD6_SEQUEN
					
					//Array com as participações do outro procedimento encontrado
					aAdD(aCmpwhilZ, allTrim(BD7->BD7_CODUNM))
					
				BD7->(DbSkip())
				endDo
				
			endIf
			
		endIf
		
		//Se não achou ninguém, então nem faz essa parte
		if !(empty(aCmpWhilZ))
			
			for nZZ := 1 to len(aCmpWhilZ)
				
				//Se achar uma composição muda pra .t., pois não vai somar no VlrPFZZZ
				if aScan(aCmpBD7ZZ, aCmpWhilZ[nZZ]) > 0
					lFoundZZZ := .t.
					Exit
				endIf
				
			next
			
			lFoundZZZ := !(lFoundZZZ)
			
			//Se chegou aqui, somamos no total de coparticipação já apurado
			if lFoundZZZ
				nVlrPFZZZ += BD6->BD6_VLRPF
			endIf
			
		endIf
		
		BD6->(DbSkip())
	endDo
	
endIf

//retornamos pro registro certo
restArea(aArea7ZZ)
restArea(aAreaZZZ)

//Vai atingir/passar o limite de franquia a soma dos dois
if (nVlrPFZZZ + nVlrPF) >= nLimFra
	
	//Se ainda não atingiu o limite, pomos a diferença aqui
	if nLimFra - nVlrPFZZZ > 0
		
		nVlrBPF   := nLimFra - nVlrPFZZZ
		nVlrPF    := nLimFra - nVlrPFZZZ
		nVlrTPF   := nVlrPF + nVlrTAD
		
	//Se já ultrapassou o teto, zeramos
	else
		nVlrBPF   := 0
		nVlrPF    := 0
		nVlrTPF   := nVlrTAD
	endIf
	
endIf

return

/*/{Protheus.doc} getQtdPRO
retorna a quantidade regra do maior menor
@type function
@author PLSTEAM
@since 20.02.06
@version 1.0
/*/
function getQtdPRO(nQtdApr, nQtdPro)
local lBAU_TPCALC 	:= BAU->(fieldPos("BAU_TPCALC")) > 0
local nQtdPto		:= 0

if nQtdApr > 0
			
	//1=Menor Valor; 2=Valor Contratado; 3=Valor Apresentado	
	if lBAU_TPCALC
		
		if BAU->BAU_TPCALC $ "'', 1"
			
			if  nQtdApr < nQtdPro
				nQtdPto := nQtdApr
			else
				nQtdPto := nQtdPro
			endIf
			
		elseIf BAU->BAU_TPCALC $ "2"
		
			nQtdPto := nQtdPro
			
		elseIf BAU->BAU_TPCALC $ "3"

			nQtdPto := nQtdApr
			
		endIf
		
	else
	
		if  nQtdApr < nQtdPro
			nQtdPto := nQtdApr
		else
			nQtdPto := nQtdPro
		endIf
		
	endIf
	
endIf

return(nQtdPto)


/*/{Protheus.doc} setCOPBD6
ajusta a coparticipacao conforme aDadBD6
@type function
@author PLSTEAM
@since 20.02.06
@version 1.0
/*/
function setCOPBD6(aDadBD6, nValCopF, lCopPag)
local nX		:= 0
local nDif		:= 0
local nSoma		:= 0
local nValRed 	:= (nValCopF / len(aDadBD6))//valor redondo sem decimais
local nValDec 	:= (nValCopF - nValCopF) 	//valor das decimais
local nValFin 	:= nValRed + nValDec 		//calculo do valor com decimais
local nPerTAD 	:= 0		
local nPerCOP	:= 0	
local nVlrPF	:= 0	
local nRecBd7	:= 0			
local lAchouCmp := .f.	
local lModCTX   := getNewPar("MV_PLSMCTA","1") == "1"
local lValBruto	:= getNewPar("MV_PLCTXPG","1") == "1"

BD7->(dbSetOrder(1)) //BD7_FILIAL, BD7_CODOPE, BD7_CODLDP, BD7_CODPEG, BD7_NUMERO, BD7_ORIMOV, BD7_SEQUEN, BD7_CODUNM, BD7_NLANC
for nX := 1 to len(aDadBD6)

	if nX == len(aDadBD6)
		nValCopF := nValFin
	else
		nValCopF := nValRed
	endIf

	nPerTAD := aDadBD6[nX,8]
	nPerCOP := aDadBD6[nX,9]
	
	if BD7->(msSeek(xFilial("BD7")+aDadBD6[nX][1]+aDadBD6[nX][2]+aDadBD6[nX][3]+aDadBD6[nX][4]+aDadBD6[nX][5]+aDadBD6[nX][6]))
		
		while !BD7->(eof()) .and. xFilial("BD7")+BD7->(BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_SEQUEN) == ;
								  xFilial("BD7")+aDadBD6[nX][1]+aDadBD6[nX][2]+aDadBD6[nX][3]+aDadBD6[nX][4]+aDadBD6[nX][5]+aDadBD6[nX][6]
			
			lAchouCmp := PLCOMPOSI(BD7->BD7_CODRDA, BD7->BD7_CODPAD, BD7->BD7_CODPRO, BD6->BD6_CODLOC + BD6->BD6_LOCAL, BD7->BD7_CODESP, BD7->BD7_CODUNM)

			BD7->(recLock("BD7",.f.))

				if lAchouCmp

					BD7->BD7_VLRTPF := 0
					BD7->BD7_VLRBPF := 0
					BD7->BD7_VLRTAD := 0

				else
				
					if lCopPag
						BD7->BD7_VLRBPF := iIf(lValBruto, BD7->BD7_VLRPAG, BD7->BD7_VLRMAN) 
					else
						BD7->BD7_VLRBPF := ( nValCopF * BD7->BD7_PERCEN ) / 100
					endIf
				
					nVlrPF 			:= ( BD7->BD7_VLRBPF * nPerCOP ) / 100
					BD7->BD7_VLRTAD := ( iIf(lModCTX, nVlrPF, BD7->BD7_VLRBPF ) * nPerTAD ) / 100 
					BD7->BD7_VLRTPF := ( nVlrPF + BD7->BD7_VLRTAD )
					
					nRecBd7 		:= BD7->(recno())
				endIf
				
			BD7->(msUnLock())
			
			nSoma += BD7->BD7_VLRBPF
			
		BD7->(dbSkip())
		endDo
		
		if nSoma <> nValCopF .and. nRecBD7 > 0
			
			nDif := nValCopF - nSoma
			
			BD7->(dbGoto(nRecBD7))
			
			BD7->(recLock("BD7",.f.))
				BD7->BD7_VLRBPF := BD7->BD7_VLRTPF + nDif
			BD7->(msUnLock())
			
		endIf
		
		nSoma := 0
		
	endIf
	
next nX

return

/*/{Protheus.doc} setCOPATP
coparticipacao tipo de guia
@type function
@author PLSTEAM
@since 20.02.06
@version 1.0
/*/
function setCOPATP(cTipoGuia, nVlrPagBru, lValorCobr, nValCopF, lAnaGloCP, lNovaCoP, cMatricUsr)
local cChvBA3		:= ""
local cChvBQC 		:= ""
local cCodOpe 		:= ""
local cCodLdp 		:= ""
local cCodPeg		:= ""
local cNumero 		:= ""
local cOriMov 		:= ""
local cMatric 		:= ""
local cCodEmp 		:= ""
local cTipReg 		:= ""
local cCodPla		:= ""
local cVerPla		:= ""
local cOpeUsr		:= ""
local cGuiInt		:= ""
local cTabCop		:= ""
local dData   		:= stod('')
local lCopAT		:= .f.
local aSadt			:= {}
local aAreaBA3		:= BA3->(getArea())
local aAreaBQC		:= BQC->(getArea())
local aAreaBI3		:= BI3->(getArea())
local lBQC_TABCOP	:= BQC->(fieldPos("BQC_TABCOP")) > 0
local lBI3_TABCOP	:= BQC->(fieldPos("BI3_TABCOP")) > 0

//SADT,Internação,Resumo
if cTipoGuia $ "02,03,05" 
	
	cChvBA3 := BD6->(BD6_OPEUSR + BD6_CODEMP + BD6_MATRIC + BD6_CONEMP + BD6_VERCON + BD6_SUBCON + BD6_VERSUB)
	cChvBQC := BD6->(BD6_CODOPE + BD6_CODEMP + BD6_CONEMP + BD6_VERCON + BD6_SUBCON + BD6_VERSUB)
	
	cCodOpe := BD6->BD6_CODOPE
	cCodLdp := BD6->BD6_CODLDP
	cCodPeg := BD6->BD6_CODPEG
	cNumero := BD6->BD6_NUMERO
	cOriMov := BD6->BD6_ORIMOV
	
	cOpeUsr	:= BD6->BD6_OPEUSR
	cCodEmp := BD6->BD6_CODEMP
	cMatric := BD6->BD6_MATRIC
	cTipReg := BD6->BD6_TIPREG

	cCodPla	:= BD6->BD6_CODPLA
	dData 	:= BD6->BD6_DATPRO

	if cTipoGuia == "02"
		aSadt 	:= PLSPACINT(cMatricUsr,dData,,.t.)
	else 
	 	cGuiInt := BE4->BE4_GUIINT	
	endIf
	
	if !empty(cOpeUsr) .and. !empty(cCodPla)
	
		BA3->(dbSetOrder(1)) //BA3_FILIAL, BA3_CODINT, BA3_CODEMP, BA3_MATRIC, BA3_CONEMP, BA3_VERCON, BA3_SUBCON, BA3_VERSUB
		if BA3->(msSeek(xFilial("BA3") + cChvBA3 ))
		
			cOpeUsr := BA3->BA3_CODINT
			cCodPla := BA3->BA3_CODPLA
			cVerPla := BA3->BA3_VERSAO
			
		endIf
		
	endIf
	
	BQC->(dbSetOrder(1))//BQC_FILIAL, BQC_CODIGO, BQC_NUMCON, BQC_VERCON, BQC_SUBCON, BQC_VERSUB
	if BQC->(msSeek(xFilial("BQC") + cChvBQC + cCodPla))
		
		if lBQC_TABCOP .and. !empty(BQC->BQC_TABCOP)
		
			lValorCobr 	:= .f.
			lNovaCoP 	:= .t.
			
			lCopAT		:= .t.
			cTabCop		:= BQC->BQC_TABCOP
			
			if cTipoGuia == "02" .and. len(aSadt) == 0
				lCopAT := .f.
			endIf
			
		endIf
		
	endIf
	restArea(aAreaBQC)
	
	BI3->(dbSetOrder(1))//BI3_FILIAL, BI3_CODINT, BI3_CODIGO, BI3_VERSAO
	if BI3->(msSeek(xFilial("BI3") + cOpeUsr + cCodPla + cVerPla))
		
		if lBI3_TABCOP .and. !empty(BI3->BI3_TABCOP)
			
			lValorCobr 	:= .f.
			lNovaCoP 	:= .t.
			lCopAT		:= .t.
			cTabCop		:= BI3->BI3_TABCOP
			
			if cTipoGuia == "02" .and. len(aSadt) == 0
				lCopAT := .f.
			endIf
			
		endIf
		
	endIf
	restArea(aAreaBI3)
	restArea(aAreaBA3)
	
	//buscar o valor da coparticipacao
	if lCopAT

		setCopAT(cTipoGuia, cCodOpe, cCodLdp, cCodPeg, cNumero, cOriMov, dData,;
				 cOpeUsr, cCodEmp, cMatric, cTipReg, BD6->BD6_CODPAD, BD6->BD6_CODPRO, ;
				 cGuiInt, aSadt, cTabCop, nVlrPagBru, @nValCopF,  lAnaGloCP )
				 
	endIf
	
endIf

return

/*/{Protheus.doc} getTotBD7
Monta o total a ser atualizado no cabecalho da guia 
@type function
@author PLSTEAM
@since 06.01.17
@version 1.0
/*/
function getTotBD7(aMatTOTBD7)
local lBD7_VLTXPG := BD7->(fieldPos("BD7_VLTXPG")) > 0
local lBD7_VLTXAP := BD7->(fieldPos("BD7_VLTXAP")) > 0
local lBD7_VLRGTX := BD7->(fieldPos("BD7_VLRGTX")) > 0
local lBD7_VLINPT := BD7->(fieldPos("BD7_VLINPT")) > 0
local lBD7_GLINPT := BD7->(fieldPos("BD7_GLINPT")) > 0

local lBloPag 	  := BD7->BD7_BLOPAG == '1'
local lBloCob 	  := BD6->BD6_BLOCPA == '1'

//se esta vazia ou e somatorio de um outro BD6
if len(aMatTOTBD7) == 0 .or. aMatTOTBD7[1,1] <> BD6->(recno())

	aMatTOTBD7 := { {BD6->(recno()), BD7->(recno()) },;
				 	{"VLRBPR", BD7->BD7_VLRBPR },;
				 	{"VLRMAN", iif(lBloPag, 0, BD7->BD7_VLRMAN) },;
				 	{"VLRGLO", iif(lBloPag, 0, BD7->BD7_VLRGLO) },;
				 	{"VLRPAG", iif(lBloPag, 0, BD7->BD7_VLRPAG) },;
				 	{"VLRBPF", BD7->BD7_VLRBPF },;
				 	{"VLRTAD", iif(lBloCob, 0,BD7->BD7_VLRTAD) },;
				 	{"VLRTPF", iif(lBloCob, 0,BD7->BD7_VLRTPF) },;
				 	{"VLRAPR", BD7->BD7_VLRAPR },;
				 	{"PERCEN", BD7->BD7_PERCEN },;
				 	{"VLTXAP", iif(lBD7_VLTXAP,BD7->BD7_VLTXAP,0) },;
				 	{"VLTXPG", iif(lBD7_VLTXPG,iif(lBloPag, 0, BD7->BD7_VLTXPG),0) },;
					{"VLRGTX", iif(lBD7_VLRGTX,iif(lBloPag, 0, BD7->BD7_VLRGTX),0) },;
				 	{"VLINPT", iif(lBD7_VLINPT,BD7->BD7_VLINPT,0) },;
					{"GLINPT", iif(lBD7_GLINPT,BD7->BD7_GLINPT,0) } }
					 

else

	aMatTOTBD7[1,2]  := BD7->(recno())
	aMatTOTBD7[2,2]  += BD7->BD7_VLRBPR
	aMatTOTBD7[3,2]  += iif(lBloPag, 0, BD7->BD7_VLRMAN)
	aMatTOTBD7[4,2]  += iif(lBloPag, 0, BD7->BD7_VLRGLO)
	aMatTOTBD7[5,2]  += iif(lBloPag, 0, BD7->BD7_VLRPAG)
	aMatTOTBD7[6,2]  += BD7->BD7_VLRBPF
	aMatTOTBD7[7,2]  += iif(lBloCob, 0, BD7->BD7_VLRTAD)
	aMatTOTBD7[8,2]  += iif(lBloCob, 0, BD7->BD7_VLRTPF)
	aMatTOTBD7[9,2]  += BD7->BD7_VLRAPR
	aMatTOTBD7[10,2] += BD7->BD7_PERCEN
	
	if lBD7_VLTXAP
		aMatTOTBD7[11,2] += BD7->BD7_VLTXAP
	endIf
		
	if lBD7_VLTXPG
		aMatTOTBD7[12,2] += iif(lBloPag, 0, BD7->BD7_VLTXPG)
	endIf	
	
	if lBD7_VLRGTX
		aMatTOTBD7[13,2] += iif(lBloPag, 0, BD7->BD7_VLRGTX)
	endIf

	if lBD7_VLINPT
		aMatTOTBD7[14,2] += BD7->BD7_VLINPT
	endIf

	if lBD7_GLINPT
		aMatTOTBD7[15,2] += BD7->BD7_GLINPT
	endIf
	
endIf

return

/*/{Protheus.doc} setAjuGUI
ajusta valores da guia
@type function
@author PLSTEAM
@since 03.01.17
@version 1.0
/*/
function setAjuGUI(aMatTOTBD7, lCalc, nPrTxPag, nVlrMANBD6, nVlrGLOBD6)
local aArea 		:= BD7->(getArea())
local nI			:= 0
local nValorBD6		:= 0
local nPercen		:= 100 
local nValorBD7		:= 0
local nDif			:= 0
local nRecBD7		:= 0
local lBD7_VLRGTX 	:= BD7->(fieldPos("BD7_VLRGTX")) > 0
local lBD7_VLTXPG 	:= BD7->(fieldPos("BD7_VLTXPG")) > 0

local lBD7_VLINPT 	:= BD7->(fieldPos("BD7_VLINPT")) > 0
local lBD7_GLINPT 	:= BD7->(fieldPos("BD7_GLINPT")) > 0

default lCalc		:= .f.
default nVlrMANBD6	:= 0
default nVlrGLOBD6	:= 0
default nPrTxPag	:= 0

if len(aMatTOTBD7) > 0 .and. aMatTOTBD7[1,1] <> 0

	nRecBD7 := aMatTOTBD7[1,2]
	
	for nI := 2 to len(aMatTOTBD7)
		
		nValorBD7 := aMatTOTBD7[nI,2] 
		nValorBD6 := 0
	
		if lCalc
		
			if aMatTOTBD7[nI,1] $ 'VLRMAN|VLRGLO|VLTXPG|PERCEN'
				
				if aMatTOTBD7[nI,1] == 'VLTXPG' .and. nPrTxPag > 0
				
					nValorBD6 := round( (nVlrMANBD6 * nPrTxPag) / 100, 2)

				elseIf aMatTOTBD7[nI,1] == 'VLRMAN'

					nValorBD6 := nVlrMANBD6

				elseIf aMatTOTBD7[nI,1] == 'VLRGLO'

					nValorBD6 := nVlrGLOBD6
					
				elseIf aMatTOTBD7[nI,1] == 'PERCEN'

					nValorBD6 := 100
					
				endIf	
			
			else
				loop
			endIf
			
		else
			
			if aMatTOTBD7[nI,1] == 'PERCEN'
				nValorBD6 := 100
			else
				nValorBD6 := &('BD6->BD6_' + aMatTOTBD7[nI,1])
			endif
			
		endIf
		
		if nValorBD6 > 0
		
			//minha base e sempre o BD6
			nDif := (nValorBD6 - nValorBD7)
				
			if nDif != 0
			
				BD7->(dbGoTo(nRecBD7))
				
				BD7->(recLock("BD7",.f.))
					
					//valor original sendo retirado do total
					aMatTOTBD7[nI,2] -= &('BD7->BD7_' + aMatTOTBD7[nI,1])
					
					//ajustado a diferenca
					&('BD7->BD7_' + aMatTOTBD7[nI,1]) += nDif
					
					//tratamento para campos especificos
					if aMatTOTBD7[nI,1] $ 'VLRMAN|VLTXPG' 
						
						//retira valor original
						aMatTOTBD7[5,2] -= BD7->BD7_VLRPAG
						
						//ajusta valor
						if  lBD7_VLTXPG
						
							BD7->BD7_VLRPAG := BD7->BD7_VLRMAN + BD7->BD7_VLTXPG
							
						else
						
							BD7->BD7_VLRPAG := BD7->BD7_VLRMAN
							
						endIf	
						
						//soma valor correto ao total
						aMatTOTBD7[5,2] += BD7->BD7_VLRPAG
						
						//glosa da taxa
						if lBD7_VLRGTX
							
							//retira valor original
							aMatTOTBD7[13,2] -= BD7->BD7_VLRGTX
							
							//ajusta valor
							BD7->BD7_VLRGTX := 0
							
							if BD7->BD7_VLTXAP > 0 .and. (BD7->BD7_VLTXAP * BD6->BD6_QTDPRO) > BD7->BD7_VLTXPG
								BD7->BD7_VLRGTX := (BD7->BD7_VLTXAP * BD6->BD6_QTDPRO) - BD7->BD7_VLTXPG
							endIf
							
							//soma valor correto ao total
							aMatTOTBD7[13,2] += BD7->BD7_VLRGTX
							
						endIf
					
					//se teve diferenca no valor base pagamento e tem glosa
					elseIf aMatTOTBD7[nI,1] $ 'VLRMAN|VLRPAG' .and. lBD7_VLINPT .and. aMatTOTBD7[5,2] > 0 .and. aMatTOTBD7[14,2] > 0				
					 	
					 	aMatTOTBD7[14,2] 				  += nDif
						&('BD7->BD7_' + aMatTOTBD7[14,1]) := aMatTOTBD7[14,2]
						
					//se teve diferenca na glosa acerta tb a glosa do INSS
					elseIf aMatTOTBD7[nI,1] $ 'VLRGLO' .and. lBD7_GLINPT .and. aMatTOTBD7[15,2] > 0				
					 	
					 	aMatTOTBD7[15,2] 				  += nDif
						&('BD7->BD7_' + aMatTOTBD7[15,1]) := aMatTOTBD7[15,2]
						
					endIf
					
				BD7->(msUnLock())
				
				//soma valor correto ao total
				aMatTOTBD7[nI,2] += &('BD7->BD7_' + aMatTOTBD7[nI,1])
				
			endIf
			
		endIf		
		
	next

endIf

BD7->(restArea(aArea))
	
return


/*/{Protheus.doc} setRetSaldo
retorna o saldo da guia
@type function
@author PLSTEAM
@since 03.01.17
@version 1.0
/*/
function setRetSaldo(cAlias, cTipoGuia, lIncre)
local aAreaBD6	:= BD6->(getArea())
local cChavLib 	:= ""

//Se e uma execucao com base em uma liberacao pega o numero da liberacao
if ! empty(BD6->BD6_NRLBOR)
	cChavLib := BD6->BD6_NRLBOR
endIf

if !empty(cChavLib)
	PLSAtuLib(cChavLib,BD6->BD6_SEQUEN,BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_QTDPRO,nil, cTipoGuia $ "05", cTipoGuia $ "06", nil, iIf(lIncre,BD6->BD6_QTDPRO, 0))
endIf

BD6->(restArea(aAreaBD6))

return

/*/{Protheus.doc} getValB11
retorna glosa manual com valor
@type function
@author PLSTEAM
@since 03.01.17
@version 1.0
/*/
function getValB11(aCri, cLocalExec, nVlrMANBD6)
local cChaveBD6 := BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO)
local nVlrUNI	:= 0
local nVlrGLOB11:= 0

if PLSALIASEXI("B11")

	B11->( dbSetOrder(1) )
	if B11->(msSeek(xFilial("B11")+cChaveBD6))
		
		nVlrUNI	:= (BD6->BD6_VLRMAN / BD6->BD6_QTDPRO)
	
		while !B11->( eof() ) .and. B11->(B11_FILIAL+B11_CODOPE+B11_CODLDP+B11_CODPEG+B11_NUMERO) == xFilial("B11") + cChaveBD6

			PLSPOSGLO(PLSINTPAD(),allTrim(B11->B11_CODGLO),allTrim(B11->B11_DESGLO),cLocalExec)
			
			aadd(aCri[2],{allTrim(B11->B11_CODGLO),allTrim(B11->B11_DESGLO),"",BCT->BCT_NIVEL,BCT->BCT_TIPO,BD6->BD6_CODPAD,BD6->BD6_CODPRO,B11->B11_SEQUEN,allTrim(B11->B11_CODTPA),B11->B11_QTDGLO,B11->B11_VLRGLO,"2"} )
			aadd(aCri[2],{""   ,"Valor Glosa" ,str(B11->B11_VLRGLO,17,4),"","",BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_SEQUEN,BD6->BD6_DESPRO})
			aadd(aCri[2],{""   ,"Qtd. Glosa"  ,str(B11->B11_QTDGLO,17,4),"","",BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_SEQUEN,BD6->BD6_DESPRO})
			
			if B11->B11_QTDGLO > 0
				nVlrGLOB11 += (nVlrUNI * B11->B11_QTDGLO)
			else
				nVlrGLOB11	+= B11->B11_VLRGLO
			endIf	
			
			if nVlrGLOB11 > nVlrMANBD6
				nVlrGLOB11 := nVlrMANBD6
				nVlrMANBD6 := 0
				exit
			endIf	
			
		B11->( dbSkip() )
		endDo
		
	endIf
	
endIf

return( { (nVlrMANBD6 - nVlrGLOB11) , nVlrGLOB11 } )


/*/{Protheus.doc} PLS720fun
somente para checagem se esta no repositorio
@type function
@author PLSTEAM
@since 03.01.17
@version 1.0
/*/
function PLS720fun
return
