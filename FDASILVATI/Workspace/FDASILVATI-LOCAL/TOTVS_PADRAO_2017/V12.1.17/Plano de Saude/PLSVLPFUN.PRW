#INCLUDE "PROTHEUS.CH"
#INCLUDE "TOPCONN.CH"       	
#INCLUDE "PLSMGER.CH"
#INCLUDE "PLSMCCR.CH"

STATIC lPLSBB8SK 	:= existBlock("PLSBB8SK")
STATIC UID_VLTBPR 	:= 'PLVLTBPR'
STATIC lZeroUCO		:= getNewPar("MV_PLZEUCO",.f.)

/*/{Protheus.doc} PLAHESP

@type function
@author PLS TEAM
@since 02.09.2002
@version 1.0
/*/
function PLAHESP(cTrbTpPre,cCodPad,cCodPro)
local lRet    := .f.
local aNiveis := PLSESPNIV(cCodPad)

cSQL := " SELECT R_E_C_N_O_ REC FROM " + BE0->(retSqlName("BE0")) + " WHERE "
cSQL += " BE0_FILIAL = '" + xFilial("BE0") + "' AND "
cSQL += " BE0_CODIGO = '" + cTrbTpPre 	+ "' AND "
cSQL += " BE0_CODPAD = '" + cCodPad 	+ "' AND "

cSQL += PLREQNI("BE0", "BE0_CODPRO", aNiveis[2], allTrim(cCodPro))

cSQL += "D_E_L_E_T_ = '' "

dbUseArea(.t.,"TOPCONN",tcGenQry(,,changeQuery(cSql)),"PLSAUTPDIR",.f.,.t.)

if ! PLSAUTPDIR->(eof())
	lRet := .t.
	BE0->(dbGoTo(PLSAUTPDIR->(REC)))
endIf

PLSAUTPDIR->(dbCloseArea())

return(lRet)

/*/{Protheus.doc} PLINTERC
Retorna se um pagto ou cobr. dever obedecer regras de interc 
@type function
@author PLS TEAM
@since 02.09.2002
@version 1.0
/*/
function PLINTERC(cTipo,cCodRda,cOpeOri,cRegPag,cRegCob)
local aAreaBAU	 := BAU->(getArea())
local cCodOpeInt := ""
local lInterc    := .f.     
local cTipPre    := ""  
local lChangeBAU := .f.    

default cRegPag	 := ""
default cRegCob	 := ""

if BAU->BAU_CODIGO <> cCodRda
   BAU->(dbSetOrder(1))
   BAU->(msSeek(xFilial("BAU")+cCodRda))
   lChangeBAU := .t.
endIf        

cTipPre := BAU->BAU_TIPPRE

if cTipo == "1" //Pagamento
	
	//Estou pagando um usuario meu indo a outra operadora
   	if cTipPre == getNewPar("MV_PLSTPIN","OPE") .or. cRegPag == '2' 
      
		lInterc    := .t.
        cCodOpeInt := BAU->BAU_CODOPE
	
	//Estou pagando uma RDA minha atendendo um usuario de outra operadora
   	elseIf cOpeOri <> PLSINTPAD() 
   
		if getNewPar("MV_PLDEGRP",'0') == "1" .or. cRegPag == '1'
         	lInterc    := .f.
      	else
         	lInterc    := .t.
         	cCodOpeInt := cOpeOri
      	endIf
   
   //nao e intercambio, e um usuario meu rda minha   
   else   
		lInterc    := .f.
		cCodOpeInt := ""
   endIf       

else //Cobranca

   if cOpeOri <> PLSINTPAD() .or. cRegCob == '2'
		
		lInterc    := .t.
		cCodOpeInt := cOpeOri
		
   elseIf cTipPre == getNewPar("MV_PLSTPIN","OPE") .or. cRegCob == '1'
		
		lInterc    := .f. //cobro sempre a regra contratado com meu usuario, mesmo ele sendo atendido em outra
   else
		lInterc    := .f.
   endIf   

endIf   

if lChangeBAU
	BAU->(restArea(aAreaBAU))
endIf	

return({lInterc,cCodOpeInt,cTipPre})


/*/{Protheus.doc} PLCALHE
Funcao criada para otimizar a busca do percentual de horario especial
@type function
@author PLS TEAM
@since 02.09.2002
@version 1.0
/*/
function PLCALHE(cCodAti,dDatCir,cHorCir,cCodRda,cCodLoc)
local nPerHorEsp:= 0
local aHorarios := {}
local cDiaSem	:= iIf(PLSFeriado(dDatCir,.t.,cCodRda,cCodLoc), "8", allTrim(str(Dow(dDatCir))))
local nPos		:= 0

//criei um select para melhorar a performance
cSql := "SELECT DISTINCT BAS_DIASEM, BAR_HORINI,BAR_HORFIN,BAR_VIGINI,BAR_VIGFIN,BAR_PERC "
cSql += "  FROM " + retSqlName("BAS") + " BAS," + retSqlName("BAR") + " BAR"
cSql += " WHERE BAS_FILIAL = '" + xFilial('BAS') + "' "
cSql += "   AND BAS_CODATI = '" + cCodAti + "'"
cSql += "   AND BAS_DIASEM = '" + cDiaSem + "'"
cSql += "   AND BAR_FILIAL = '" + xFilial('BAR') + "' "
cSql += "   AND BAR_CODIGO = BAS_CODIGO "
cSql += "   AND BAS.D_E_L_E_T_ = ' ' "

if empty(cHorCir)
	cSql += " AND BAR_HORFIN = '2359' AND BAR_HORINI = '0000' "
else
	cSql += " AND BAR_HORFIN >= '" + cHorCir + "' AND BAR_HORINI <= '" + cHorCir + "' "
endIf

cSql += " AND BAR_VIGINI <= '" + dtos(dDatCir) + "' "
cSql += " AND BAR.D_E_L_E_T_ = ' ' "

dbUseArea(.t.,"TOPCONN",tcGenQry(,,changeQuery(cSql)),"TrbHesp",.f.,.t.)
	
if !TrbHesp->(eof())

	plsTField("TrbHesp",.f.,{ "BAR_VIGFIN","BAR_VIGFIN","BAR_PERC" } )
						
	while !TrbHesp->(eof())
	
		if ( empty(TrbHesp->BAR_VIGFIN) .or. dDatCir <= TrbHesp->BAR_VIGFIN)
		
			nPerHorEsp := TrbHesp->BAR_PERC
			
			exit
			
		endIf
		
	TrbHesp->(dbSkip())
	endDo
	
endIf

TrbHesp->(dbCloseArea())

return(nPerHorEsp)

/*/{Protheus.doc} PLFATM
Funcao desenvolvida para alterar a taxa de comercializacao de material e medicamento por prestador.
@type function
@author PLS TEAM
@since 02.09.2002
@version 1.0
/*/
function PLFATM(cCodPad,cCodPro,cCodInt,cCodRDA,cCodEsp,cCodLoc,nQtd,cPadInt,cRegAte,aDadUsr,cPadCon,;
                    lCobCoPart,dDatCir,cHorCir,cTipoGuia,lCompra,cConsFt,cCdProduto,cVrProduto,nFatMul,cCodTab)
local I			:= 0
local aNiveis	:= PLSESPNIV(cCodPad)
local nNiveis	:= (aNiveis[1]+1)    
local cCodAux	:= ""
local cChaveBYZ	:= ""
local nForBYZ	:= 1
local lRet      := .f.
local aRetFTM   := {}

//O Fator Multiplicador sera considerado somente se o cConsFt for "1"
if cConsFt == "1"

	cSql := "SELECT BYZ_CODIGO,BYZ_CODPAD,BYZ_CODPRO,BYZ_FATORM "
	cSql += "  FROM " + retSqlName("BYZ") 
	cSql += " WHERE BYZ_FILIAL = '" + xFilial("BYZ") + "'"
	cSql += "   AND BYZ_CODINT = '" + plsIntPad() + "' " 
	cSql += "   AND ( BYZ_CODIGO = '" + cCodRda + "' OR "
	cSql += "         BYZ_CODPRO = '" + cCodPro + "' OR "
	cSql += "         BYZ_CODPAD = '" + cCodPad + "' ) "
	cSql += "  AND D_E_L_E_T_ = ' ' "
	cSql += " ORDER BY BYZ_CODIGO,BYZ_CODPAD,BYZ_CODTDE,BYZ_CODPRO DESC "		
	
	dbUseArea(.t.,"TOPCONN",tcGenQry(,,changeQuery(cSql)),"BYZA",.f.,.t.)
	
	while ! BYZA->(eof())
		
		aFtCmp := {}		
		cifCmp := ""

		aadd(aFtCmp,{BYZA->BYZ_CODIGO,cCodRda,!empty(BYZA->BYZ_CODIGO)})
		aadd(aFtCmp,{BYZA->BYZ_CODPAD,cCodPad,!empty(BYZA->BYZ_CODPAD)})
		aadd(aFtCmp,{BYZA->BYZ_CODPRO,cCodPro,!empty(BYZA->BYZ_CODPRO)})
		
		for I:= 1 to len(aFtCmp)
		
			if aFtCmp[I,3]
			
				if cifCmp > ""
					cifCmp += " .AND. '" + aFtCmp[I,1] + "' == '" + aFtCmp[I,2] + "' "
				else
					cifCmp := "'" + aFtCmp[I,1] + "' == '" + aFtCmp[I,2] + "'"
				endIf
				
			endIf
			
		next I
		
		if &cifCmp
			
			nFatMul := BYZA->BYZ_FATORM
			lRet 	:= .t.					
			exit
			
		else
		
			cSQL := "SELECT R_E_C_N_O_ REC FROM " + BYZ->(retSqlName("BYZ")) + " WHERE "
			cSQL += "BYZ_FILIAL = '" + xFilial("BYZ") + "' AND "
			cSQL += "BYZ_CODIGO = '" + cCodRda + "' AND "
			cSQL += "BYZ_CODINT = '" + cCodInt + "' AND "
			cSQL += "BYZ_CODPAD = '" + cCodPad + "' AND "
			
			cSQL += PLREQNI("BYZ", "BYZ_CODPRO", aNiveis[2], allTrim(cCodPro))
			
			cSQL += "D_E_L_E_T_ = '' "
			
			dbUseArea(.t.,"TOPCONN",tcGenQry(,,changeQuery(cSql)),"PLSAUTPDIR",.f.,.t.)
			
			if ! PLSAUTPDIR->(eof())

				BYZ->(dbGoTo(PLSAUTPDIR->(REC)))

				nFatMul := BYZ->BYZ_FATORM
				lRet := .t.
				
			endIf
			
			PLSAUTPDIR->(dbCloseArea())
		
		endIf
		
	BYZA->(dbSkip())
	endDo
	
	BYZA->(dbCloseArea())

	if lRet
		aRetFTM := { nFatMul, cConsFt }
	endIf
	
endIf

return (aRetFTM)

/*/{Protheus.doc} PLSRFatM
Funcao desenvolvida para alterar a taxa de comercializacao de material e medicamento por prestador.
@type function
@author PLS TEAM
@since 02.09.2002
@version 1.0
/*/
function PLSRFatM(cPadInt,cPadCon,cCodInt)
local nFatMul	:= 1
local lFator    := .f.

default cPadInt := ""
default cPadCon := ""    
default cCodInt := PLSINTPAD()             

//localiza o fator de multiplicacao para o padrao de conforto...
if ! empty(cPadCon)
   
   BN5->( dbSetOrder(1) )
   
   if BN5->(msSeek(xFilial("BN5")+cCodInt+cPadCon)) .and. BN5->BN5_FATMUL > 0
   
      nFatMul := BN5->BN5_FATMUL
      lFator  := .t.
   
   endIf  
    
endIf

//localiza o fator de multiplicacao para a acomodacao   
if ! lFator
 
	if ! empty(cPadInt)

	   BI4->(dbSetOrder(1))

	   if BI4->(msSeek(xFilial("BI4")+cPadInt)) .and. BI4->BI4_FATMUL > 0
	      nFatMul := BI4->BI4_FATMUL
	      lFator  := .t.
	   endIf
	      
	endIf
	                                    
endIf

//Nova implementacao... verificar se no produto tem um  
//fator diferente e valido...                       
if ! lFator

	if ! empty(cPadInt) .and. BI3->BI3_FATMUL > 0
    	nFatMul := BI3->BI3_FATMUL 
    	lFator  := .t.
	endIf
	    
endIf         

return nFatMul

/*/{Protheus.doc} PLCHRETB
Checa se o procedimento existe na TDE amarrada ao estado
@type function
@author PLS TEAM
@since 02.09.2002
@version 1.0
/*/
function PLCHRETB(cCodPro,cCodTab)
local aAreaBA8	:= BA8->(GetArea())
local lRet		:= .f.

if len(allTrim(cCodTab))==3
	cCodTab := plsIntPad()+cCodTab
endIf

BA8->(dbSetOrder(4)) //BA8_FILIAL+BA8_CODPRO+BA8_CODTAB
lRet := BA8->(msSeek(xFilial("BA8")+cCodPro+cCodTab))

RestArea(aAreaBA8)

return lRet

/*/{Protheus.doc} PLMAIPAUX
retorna o evento de maior porte e seus auxiliares
@type function
@author PLS TEAM
@since 02.09.2002
@version 1.0
/*/
function PLMAIPAUX(aAuxCBHPM, cCodTab, cCodPad, cCodPro, cCodOpe, dDatPro, aPreAut, cTipoGuia, cCodRDA, cCodEsp, cCodLoc)
local nI			:= 0
local cTabEve		:= "" 
local cPortEve 		:= "" 	
local aComEve		:= PLSCOMEVE(cCodTab, cCodPad, cCodPro, cCodOpe, dDatPro, cTipoGuia, nil, nil, cCodRDA, cCodEsp, nil, cCodLoc)
local aVetAux  		:= {} 		
local cMVPLSCAUX	:= getNewPar("MV_PLSCAUX","AUX")
local cUndPorte		:= allTrim(PLSCHMP())
local nVPorte		:= 0

default aPreAut	:= {}

if aScan(aComEve, {|x| x[1] $ cMVPLSCAUX } ) > 0
	
	BW4->(dbSetOrder(1))
	
	for nI := 1 to len(aComEve)
	
		if aComEve[nI,1] $ cUndPorte
		
			cTabEve  := aComEve[nI,15]
			cPortEve := aComEve[nI,12]
			
 			if BW4->( msSeek( xFilial("BW4") + cCodOpe + cTabEve + cPortEve ) )
				nVPorte	 := BW4->BW4_VLRREA
 			endIf
			
		endIf

		if aComEve[nI,1] $ cMVPLSCAUX
			aadd(aVetAux, aComEve[nI])
		endIf
		
	next
	
	if len(aVetAux) > 0 .and. nVPorte > 0 .and. nVPorte > aAuxCBHPM[4] 
		aAuxCBHPM := { cCodPad, cCodPro, cPortEve, nVPorte, aVetAux, aPreAut }
	endIf
	
endIf	

return

/*/{Protheus.doc} PLUNMAUA
Funcao criada para criar a composicao nao prevista de anes tesista num evento
@type function
@author PLS TEAM
@since 02.09.2002
@version 1.0
/*/
function PLUNMAUA(pCodInt,pCodTab,pUnMed,pSeqPor,pDatPro,pTamAre)
local aRetUnm := array(pTamAre)
local cQryTrb := ""

BD3->(dbSetOrder(1))
BD3->(msSeek(xFilial("BD3")+pUnMed))

cQryTrb := "SELECT BKF_COEFIC, BKF_VLRREA, BKF_VIGINI, BKF_VIGFIN FROM " + retSqlName("BKF")
cQryTrb += " WHERE BKF_FILIAL = '" + xFilial("BKF") + "' "
cQryTrb += "   AND BKF_CODINT = '" + pCodInt + "' "
cQryTrb += "   AND BKF_CODTAB = '" + pCodTab + "' "
cQryTrb += "   AND ( ( BKF_VIGINI <= '" + dtos(pDatPro) + "' AND BKF_VIGFIN >= '" + dtos(pDatPro) + "') "
cQryTrb += "    OR   ( BKF_VIGINI <= '" + dtos(pDatPro) + "' AND BKF_VIGFIN = '        ') "
cQryTrb += "    OR   ( BKF_VIGINI = '        ' AND BKF_VIGFIN <= '        ') ) "
cQryTrb += "   AND BKF_SEQPOR = '" + pSeqPor + "' "
cQryTrb += "   AND D_E_L_E_T_ = ' ' "

dbUseArea(.t.,"TOPCONN",tcGenQry(,,cQryTrb),"TRBKF",.f.,.t.)

if !TRBKF->(eof())
	aRetUnm[01] := pUnMed
	aRetUnm[02] := BD3->BD3_ORDEM
	aRetUnm[03] := val(pSeqPor)
	aRetUnm[04] := 0
	aRetUnm[05] := 0
	aRetUnm[06] := BD3->BD3_RDMAKE
	aRetUnm[07] := BD3->BD3_UNIDAD
	aRetUnm[08] := BD3->BD3_TIPVAL
	aRetUnm[09] := "0"
	aRetUnm[10] := ""
	aRetUnm[11] := ""
	aRetUnm[12] := ""
	aRetUnm[13] := ""
	aRetUnm[14] := ""
	aRetUnm[15] := pCodTab
	aRetUnm[16] := ""
	aRetUnm[17] := ""
	aRetUnm[18] := .f.
	aRetUnm[19] := 0
else
	aRetUnm := {}
endIf

TRBKF->(dbCloseArea())

return aRetUnm

/*/{Protheus.doc} PLVLTBPR
Retorna a estrutura da nova tabela de preços, com no novo sistema de valorizacao de pagamento.
@type function
@author PLS TEAM
@since 02.09.2002
@version 1.0
/*/
function PLVLTBPR(cTabPre,cCodInt,cCodPad,cCodPro,dDatAnalise,cRegAte,cFinAte,cCodTab,lObsoleto,nPorteOri,;
				  cAlias,cCodEsp,cCodUnd, lCobCoPart)
local aRet    	:= {.f.,{}}
local cSql    	:= ""
local aAux    	:= {}
local nPos    	:= 0
local cTabAux 	:= cTabPre
local cSqlGen 	:= ""
local nI	  	:= 1
local lPLVLRQRY := existBlock("PLVLRQRY")
local cHashCHV	:= ''
local lGHash	:= .f.

default cFinAte 	:= ""
default cCodTab		:= ""
default lObsoleto 	:= .f.
default nPorteOri	:= 0
default cAlias		:= ""
default cCodEsp		:= ""
default cCodUnd    	:= ""
default lCobCoPart  := .F.

cHashCHV := md5( UID_VLTBPR + allTrim(cTabPre) + allTrim(cCodInt) + allTrim(cCodPad) + allTrim(cCodPro) + dtos(dDatAnalise) +;
				 allTrim(cRegAte) + allTrim(cFinAte) + allTrim(cCodTab) + allTrim(cValToChar(nPorteOri)) +;
				 allTrim(cAlias) + allTrim(cCodEsp) + allTrim(cCodUnd), 2 )
				 
lGHash	 := PLGetGD(UID_VLTBPR, cHashCHV, @aRet)

if ! lGHash

	// Ponto de entrada que permite alterar o codigo da tabela de preço na ultima hora.
	if existBlock("PLSTABESP")
	
		if ! empty(cAlias)
		
			cTabAux := execBlock("PLSTABESP",.f.,.f.,{cAlias,&(cAlias)->(recno()),cTabPre,cCodInt,cCodPad,cCodPro,dDatAnalise,;
														cRegAte,cFinAte,cCodTab,lObsoleto,nPorteOri})
			if !empty(cTabAux)
				cTabPre := cTabAux
			endIf
		endIf
				
	endIf
		
	cSqlGen := " SELECT B23_REGATE, B23_FINATE, B23.R_E_C_N_O_ "
	cSqlGen += "   FROM " + retSqlName("B23") + " B23," + retSqlName("B22") + " B22 "
	cSqlGen += "  WHERE B23_FILIAL = '" + xFilial("B23") + "' "
	cSqlGen += "    AND B23_CODINT = '" + cCodInt + "' "
	cSqlGen += "    AND B23_CODTAB = '" + cTabPre + "' "
	
	cSqlGen += "    AND B22_FILIAL = '" + xFilial("B22") + "' "
	cSqlGen += "    AND B22_CODINT = B23_CODINT "
	cSqlGen += "    AND B22_CODTAB = B23_CODTAB "
	
	cSqlGen += " AND ( "
	cSqlGen += " ( '"+dtos(dDatAnalise)+"' >= B22_DATINI ) AND "
	cSqlGen += " ( ( '"+dtos(dDatAnalise)+"' <= B22_DATFIM OR B22_DATFIM = '' ) OR ( B22_DATINI = '' AND B22_DATFIM = '' ) ) "
	cSqlGen += " ) " 
	
	cSqlGen += " AND ( "
	cSqlGen += " ( '" + dtos(dDatAnalise) + "' >= B23_VIGINI ) AND "
	cSqlGen += " ( ( '" + dtos(dDatAnalise) + "' <= B23_VIGFIM OR B23_VIGFIM = '' ) OR ( B23_VIGINI = '' AND B23_VIGFIM = '' ) ) "
	cSqlGen += " ) " 	
	
	if allTrim(cCodUnd) $ "HM,HMR,PPM,RCC,CIR"
		cSqlGen += " AND (B22_TIPO = '' OR B22_TIPO = '1') "
	endIf
	
	if allTrim(cCodUnd) $ "FIL"
		cSqlGen += " AND (B22_TIPO = '' OR B22_TIPO = '2') "
	endIf
	
	if allTrim(cCodUnd) $ "COP,COR,UCO"
		cSqlGen += " AND (B22_TIPO = '' OR B22_TIPO = '3') "
	endIf
	
	if allTrim(cCodUnd) $ "PA,PAP,PAR"
		cSqlGen += " AND (B22_TIPO = '' OR B22_TIPO = '4') "
	endIf
	
	if allTrim(cCodUnd) $ "TCR,VDI,VMD,VMT,VTX,REA"
		cSqlGen += " AND (B22_TIPO = '' OR B22_TIPO = '5') "
	endIf
	
	if allTrim(cCodUnd) $ "AUX,AUR"
		cSqlGen += " AND (B22_TIPO = '' OR B22_TIPO = '6') "
	endIf
	
	cSqlGen += " AND B23.D_E_L_E_T_ = ' ' "
	cSqlGen += " AND B22.D_E_L_E_T_ = ' ' "                  
		
	for nI := 1 to 3	
		
		cSql := cSqlGen
		
		if nI == 1
		
			cSql += " AND B23_CDPAD1 = '"+cCodPad+"' "
			cSql += " AND B23_CDPRO1 = '"+cCodPro+"' "
			cSql += " AND B23_CDPAD2 = '"+cCodPad+"' "
			cSql += " AND B23_CDPRO2 = '"+cCodPro+"' "
			 
		elseIf nI == 2
			
			cSql += " AND B23_CDPAD1 = '"+cCodPad+"' "
			cSql += " AND B23_CDPAD2 = '"+cCodPad+"' "
			cSql += " AND '"+cCodPro+"' BETWEEN B23_CDPRO1 AND B23_CDPRO2 "
			
		elseIf nI == 3
		
			cSql += " AND '"+cCodPro+"' BETWEEN B23_CDPRO1 AND B23_CDPRO2 "
			
		endIf	
		
		cSql += " ORDER BY B22_TIPO DESC "
		
		//Ponto de entrada para manipular a Query que busca o evento dentro da nova rotina de tabela de preço
		if lPLVLRQRY
			cSql :=	execBlock("PLVLRQRY",.f.,.f.,{cSql}) 
		endIf
		
		dbUseArea(.t.,"TOPCONN",tcGenQry(,,changeQuery(cSql)),"TRB1",.f.,.t.)
	
		// Armazena registros encontrados.
		aAux := {}
		
		While !TRB1->(eof())
			aadd(aAux, {TRB1->B23_REGATE, TRB1->B23_FINATE, TRB1->R_E_C_N_O_})
			TRB1->( dbSkip() )
		EndDo
		
		TRB1->( dbCloseArea() )
	
		if len(aAux) > 0
			aRet := PLVLRETB(aAux,cRegAte,cFinAte,dDatAnalise,cCodInt,lObsoleto,nPorteOri,cCodPad,cCodPro,cCodTab, lCobCoPart)
		endIf
		
		if aRet[1]
			exit
		endIf
		
	next
	
	//Ponto de entrada para manipular a aRet com os dados da tabele de preço
	if existBlock("PLVLRET")
		
		if empty(cAlias)
		    cAlias := "BFM"
		endIf
		   
		aRet := execBlock("PLVLRET",.f.,.f.,{cAlias,&(cAlias)->(recno()),aRet,cTabPre,cCodInt,cCodPad,cCodPro,dDatAnalise,cRegAte,cFinAte,cCodTab,lObsoleto,nPorteOri})
		 
	endIf
	
	PLSetGD(UID_VLTBPR, cHashCHV, aRet)
	
endIf

return(aRet)
     
/*/{Protheus.doc} PLVLRETB
@type function
@author PLS TEAM
@since 02.09.2002
@version 1.0
/*/
static function PLVLRETB(aAux,cRegAte,cFinAte,dDatAnalise,cCodInt,lObsoleto,nPorte,cCodPad,cCodPro,cCodTab, lCobCoPart)
local aRet 			:= {.f.,{}}
local _aTabVlrUS	:= {}
local _aTabVlrFM	:= {}
local _aTabVlrUC	:= {}
local _aTabVlrPA	:= {}
local nBandaPorte 	:= 0
local nVlrPorte		:= 0
local _aCompTmp		:= {}

default lObsoleto	:= .f.
default nPorte		:= 0
default cCodTab     := ""
default lCobCoPart  := .F.

// Alinha variaveis.                                         
cFinAte := allTrim(cFinAte)
cRegAte := allTrim(cRegAte)

// pesquisa Regime de Atedimento Especifico + Finalidade de Atendimento.
nPos := aScan(aAux,{|x| allTrim(x[2]) == cFinAte .and. ( allTrim(x[1]) == cRegAte .or. allTrim(x[1]) == "3" .or. allTrim(x[1]) == "" ) }) // ok

//nao precisa mais da chamada recursiva
if getNewPar("MV_PLSCPRC","0") == "1"
	
	// Pesquisa apenas o regime de atendimento especifico.
	if nPos == 0	
		nPos := aScan(aAux,{|x| allTrim(x[2]) == "" .and. ( allTrim(x[1]) == cRegAte .or. allTrim(x[1]) == "3" .or. allTrim(x[1]) == "" )  }) // ok
	endIf 
	
endIf

// Encontrou uma ocorrencia.
if nPos > 0

	// Posiciona o item da tabela de preço.
	B23->( dbGoTo(aAux[nPos][3]) )
	
	if !B23->( eof() )
	
		// Informacoes da tabela de US, caso ela tenha sido preenchida.
		if ! empty(B23->B23_CDTBUS)
			_aTabVlrUS := PLTBVLR(B23->B23_CDTBUS,dDatAnalise,cCodInt,nPorte,.f.)
		else //se Tabela de US não for informada, pegar os valores informados na tela.
		   if ! empty(PLSGETUSR())
		      if PLSGETUSR()[48] == "1"  //pre-pagamento
			     _aTabVlrUS := {1, '', iIf(lCobCoPart, B23->B23_USRPP, B23->B23_USPPP) , B23->B23_VIGINI, B23->B23_VIGFIM} 
			  else                       //custo operacional
			     _aTabVlrUS := {1, '', iIf(lCobCoPart, B23->B23_USRCO, B23->B23_USPCO) , B23->B23_VIGINI, B23->B23_VIGFIM}
			  endif
		   else
		      _aTabVlrUS := {1, '', iIf(lCobCoPart, B23->B23_USRPP, B23->B23_USPPP) , B23->B23_VIGINI, B23->B23_VIGFIM}
		   endif
		endIf
	
		// Informacoes da tabela de Filme, caso ela tenha sido preenchida.
		if !empty(B23->B23_CDTBFM)
			_aTabVlrFM := PLTBVLR(B23->B23_CDTBFM, dDatAnalise,cCodInt,nPorte,.f.)
		endIf
	
		// Informacoes da tabela de UCO, caso ela tenha sido preenchida.
		if !empty(B23->B23_CDTBUC)
			_aTabVlrUC := PLTBVLR(B23->B23_CDTBUC, dDatAnalise,cCodInt,nPorte,.f.)
		endIf
	         
		// Porte anestesico.
		if !empty(B23->B23_CDPTAN)
			
			if !empty(B23->B23_PORTAN) .and. B23->B23_PORTAN <> nPorte
				nPorte := B23->B23_PORTAN
			endIf
			
			_aTabVlrPA := PLTBVLR(B23->B23_CDPTAN, dDatAnalise,cCodInt,nPorte,.t.)
			
			//valor do porte B28_VALOR o porte nPorteOri tem que ser igual ao B28_PTANES
			if len(_aTabVlrPA) > 0 
				nVlrPorte := _aTabVlrPA[3]				
			endIf
			
		endIf
		
		//Se todas as tabelas de referencia de valor estiverem vazias e so o cod da tde estiver preenchido o sistema
		//vai buscar a referencia daquela TDE.. 
       if empty(B23->B23_CDTBUC) .and. empty(B23->B23_CDPTAN) .and. empty(B23->B23_CDTBFM) .and. empty(B23->B23_CDTBUS) .and. !empty(B23->B23_CODTDE) 
		  	_aCompTmp := PLSCOMEVE(B23->B23_CODTDE,cCodPad,cCodPro,cCodInt,dDatAnalise)
		endIf
		
		// Banda para porte anestesico.
		nBandaPorte := B23->B23_BANPTA
	
		aRet := {.t., {	B23->( recno() ),;				// 01 - Nr Registro B23
						B23->B23_CODTAB,;				// 02 - Codigo da tabela de preco
						B23->B23_CDPAD1,;				// 03 - Codigo da tabela de procedimento De
						B23->B23_CDPRO1,;				// 04 - Codigo do procedimento De
						B23->B23_CDPAD2,;				// 05 - Codigo da tabela de procedimento Ate
						B23->B23_CDPRO2,;				// 06 - Codigo do procedimento Ate
						B23->B23_CODTDE,;				// 07 - Codigo da TDE
						_aTabVlrUS,;					// 08
						B23->B23_QTDUS,;				// 09*
						B23->B23_BANDUS,;				// 10
						_aTabVlrFM,;					// 11
						B23->B23_QTDFM,;				// 12*
						B23->B23_BANDFM,;				// 13
						_aTabVlrUC,;					// 14
						B23->B23_QTDUC,;				// 15*
						B23->B23_BANDUC,;				// 16
						"",;							// 17
						nPorte,;						// 18
						B23->B23_REGATE,;				// 19
						B23->B23_FINATE,;				// 20
						B22->B22_DESCRI,;				// 21
						B22->B22_OBSERV,; 				// 22  B22->B22_OBSERV,;				// 22			
						iIf(len(_aTabVlrUS)>0,.t.,.f.),;// 23 Se nao tiver tabela de US, nao poderá considerar o Porte Anestesico.
						nBandaPorte,;					// 24 Banda para o porte anestesico.
						nVlrPorte,;                     // 25 Valor do porte em reais
						_aCompTmp,;						// 26 composicao alternativa da tde
						B23->B23_BANDAR,;				// 27 - banda p rece
						B23->B23_BANDAP,;				// 28 - banda para pagar
						B23->B23_VRPPP,; 				// 29 - valor em real para pgamento PRE PAGAMENTO
						B23->B23_VRRPP,;				// 30 - valor em real para recebimento PRE PAGAMENTO
						B23->B23_VRPCO,;				// 31 - valor em real para pagameto CUSTO
						B23->B23_VRRCO,;				// 32 - valor em real para recebimento CUSTO
						B23->B23_PERACR,;				// 33 - Percentual de Acrescimo
						B23->B23_PERDES}}				// 34 - Percentual de Desconto
	endIf
	
endIf

return(aRet)

/*/{Protheus.doc} PLREQNI
Retorna query conforme nivel
@version 	P12
@since		28.07.17
/*/
function PLREQNI(cAlias, cFieldPro, aNiveis, cCodPro)
local cSql  	:= ""
local nI		:= 0		
local nPosIni	:= 0
local nPosFim	:= 0
local cNivel	:= ""
local cField 	:= ""
local cConteudo := ""

if len(aNiveis) > 0		
	
	for nI := 1 to len(aNiveis)
	
		nPosIni		:= aNiveis[nI,1]
		nPosFim		:= aNiveis[nI,2]
		cNivel		:= aNiveis[nI,3]
		cField 		:= cAlias + '_' + aNiveis[nI,4]
		
		cConteudo 	:= subStr(cCodPro, nPosIni, nPosFim)
		
		if nI == 1
			cSql := " ( " + cFieldPro + " = '" + cCodPro + "' OR "
		endIf	
	
		cSql += cField + " = '" + cConteudo + "' AND " + cAlias + "_NIVEL = '" + cNivel + iIf(nI <= len(aNiveis)-1, "' OR ", "' ) AND " )
			 
	next
	
else
	cSql := cFieldPro + " = '" + cCodPro + "' AND "
endIf

return cSql

/*/{Protheus.doc} SeekBB8E
busca bb8 especialidade
@type function
@author PLS TEAM
@since 02.09.2002
@version 1.0
/*/
function SeekBB8E(cCodRDA,cCodInt,cCodLoc)
local lRet := .f.

lRet := BB8->( msSeek( xFilial("BB8") + cCodRDA + cCodInt + cCodLoc ) )

if lPLSBB8SK
   lRet := execBlock("PLSBB8SK",.f.,.f.,{lRet,cCodRda,cCodInt,cCodLoc } )
endIf

return(lRet)

/*/{Protheus.doc} PLTBVLR
Retorna a referencia de acordo com a tabela e com a vigencia ativa na data do procedimento. 
@type function
@author PLS TEAM
@since 02.09.2002
@version 1.0
/*/
static function PLTBVLR(cCodTab,dDatAnalise,cCodInt,nPorteOri,lPorte)
local aRet 			:= {}
local nValor		:= 0
local lOk			:= .f.
default lPorte 		:= .f.
default nPorteOri 	:= ""

B28->( dbSetOrder(1) ) //B28_FILIAL+B28_CODINT+B28_CODTAB+B28_SEQUEN

if B28->( msSeek(xFilial("B28")+cCodInt+cCodTab) )

	while !B28->( eof() ) .and. B28->B28_CODINT == cCodInt .and. B28->B28_CODTAB == cCodTab
	
		if PLSINTVAL("B28","B28_VIGINI","B28_VIGFIM",dDatAnalise)  		
			
			nValor  := B28->B28_VALOR
			lOk		:= .t.
			
			if lPorte
			 
				if B28->B28_PTANES != nPorteOri
					nValor 	:= 0
					lOk		:= .f.
				endIf  					
			endIf
			
			aRet := {B28->( recno() ), B28->B28_SEQUEN, nValor, B28->B28_VIGINI, B28->B28_VIGFIM }
			
			if lOk
				exit
			endIf	
			
		endIf
		
		B28->( dbSkip() )
	endDo
	
endIf

return( aRet )

/*/{Protheus.doc} PLSVLDBA8
Valida a tabela
@type function
@author PLS TEAM
@since 02.09.2002
@version 1.0
/*/
function PLSVLDBA8(cCodInt,cCodPad,cCodPro,cCodTab,cAlias,aCodTab,dDatAnalise)
local lRet 	:= .f.   
local j		:= 0       
local cSql  := '' 
default dDatAnalise := dDataBase

//Se a tabela ainda nao existe
if ! empty(cCodTab)
	
	//Varifica se existe
	BA8->( dbSetOrder(1) )//BA8_FILIAL, BA8_CODTAB, BA8_CDPADP, BA8_CODPRO

	if !BA8->( msSeek(xFilial("BA8")+ cCodInt + cCodTab + cCodPad + cCodPro) )
		cCodTab := ""
		cAlias  := ""
	else
	
		//nao basta eu procurar o procedimento eu tb tenho que procurar se a vigencia dele esta valida
		cSql := " SELECT R_E_C_N_O_ REC FROM " + retSqlName('BD4')
		cSql += "  WHERE BD4_FILIAL = '" + xFilial('BD4')  + "' "
		cSql += "    AND BD4_CODTAB = '" + BA8->BA8_CODTAB + "' "
		cSql += "    AND BD4_CDPADP = '" + BA8->BA8_CODPAD + "' "
		cSql += "    AND BD4_CODPRO = '" + BA8->BA8_CODPRO + "' "
		
		if ! empty(dDatAnalise)
			cSql += " AND ( '" + dtos(dDatAnalise) + "' >= BD4_VIGINI OR BD4_VIGINI = '' )  "
			cSql += " AND ( '" + dtos(dDatAnalise) + "' <= BD4_VIGFIM OR BD4_VIGFIM = '' )  "
		endIf
		
		cSql += " AND D_E_L_E_T_ = ' ' "

		dbUseArea(.t.,"TOPCONN",tcGenQry(,,changeQuery(cSql)),"TrbBD4",.f.,.t.)
			
		if !TrbBD4->(eof()) .and. TrbBD4->rec > 0
			lRet := .t.
		endIf
		
		TrbBD4->(dbCloseArea())
	endIf
	
elseIf len(aCodTab) > 0
	
	BA8->(dbSetOrder(1))//BA8_FILIAL, BA8_CODTAB, BA8_CDPADP, BA8_CODPRO
	for j := 1 to len(aCodTab)
	
		if ! BA8->( msSeek(xFilial("BA8")+ cCodInt+ aCodTab[j] + cCodPad + cCodPro) )
			
			cCodTab := "" 
			cAlias  := ""
			
		else
		
			//nao basta eu procurar o procedimento eu tb tenho que procurar se a vigencia dele esta valida
		
			cSql := " SELECT R_E_C_N_O_ REC FROM " + retSqlName('BD4')
			cSql += "  WHERE BD4_FILIAL = '" + xFilial('BD4')  + "' "
			cSql += "    AND BD4_CODTAB = '" + BA8->BA8_CODTAB + "' "
			cSql += "    AND BD4_CDPADP = '" + BA8->BA8_CODPAD + "' "
			cSql += "    AND BD4_CODPRO = '" + BA8->BA8_CODPRO + "' "
			
			if ! empty(dDatAnalise)
				cSql += " AND ( '" + dtos(dDatAnalise) + "' >= BD4_VIGINI OR BD4_VIGINI = '' )  "
				cSql += " AND ( '" + dtos(dDatAnalise) + "' <= BD4_VIGFIM OR BD4_VIGFIM = '' )   "
			endIf
		
			cSql += " AND D_E_L_E_T_  = ' ' "

			dbUseArea(.t.,"TOPCONN",tcGenQry(,,changeQuery(cSql)),"TrbBD4",.f.,.t.)
			
			if !TrbBD4->(eof()) .and. TrbBD4->rec > 0					

				cCodTab := aCodTab[j] 
				cAlias  := "BH0"
				lRet 	:= .t.
				 
			endIf
			
		TrbBD4->(dbCloseArea())
		endIf		
		     
		// Sai ao encontrar.
		if lRet
			exit
		endIf
		
    next
    
endIf         

return( lRet )

/*/{Protheus.doc} PLMFORCA
Tranformar uma unidade CALCULADA em INFORMADA
a ideia desta funcao eh a seguinte, caso a unidade seja INFORMADA eu pego o apresentado, isso eh o padraozao
entretanto se a unidade for CALCULADA eu transformo ela em INFORMADA caso seja usuario de intercambio,
seja um pagamento, o valor apresentado esteja maior q zero e o parametro esteja ativo
@type function
@author PLS TEAM
@since 02.09.2002
@version 1.0
/*/
function PLMFORCA(cCodUnd,nVlrApr,lInterc,cTipPre,nVlrAprPag,lCobCoPart,cOpeOri,cCodPad,cCodPro,cCodEmp,cCodLoc,cAno,cMes,aRetTab)
local nOrdBD3     	:= BD3->(indexOrd())
local nRecBD3 	  	:= BD3->(recno())
local bRest       	:= {|| BD3->(dbSetOrder(nOrdBD3)), BD3->(dbGoTo(nRecBD3)) }
local lRet 		  	:= .f.                                      
local lPtoEntr	  	:= .f.
local aCompara		:= {}
default nVlrAprPag 	:= 0                                                          
default lCobCoPart 	:= .f.
default cOpeOri    	:= PLSINTPAD()
default cCodEmp    	:= ""

default aRetTab 	:= {}
       
BD3->(dbSetOrder(1))						
if BD3->(msSeek(xFilial("BD3")+cCodUnd))

    if BD3->BD3_TIPVAL == "1" //calculada                       

		if existBlock("PLSVLPR01")
			lPtoEntr := execBlock("PLSVLPR01",.f.,.f.,{cTipPre,lInterc,nVlrApr,nVlrAprPag,lCobCoPart,cOpeOri,cCodPad,cCodPro,cCodUnd})
		endIf	
		
		if  lPtoEntr
	 		lRet := .t.
	 	endIf
	 	
	 elseIf  BD3->BD3_TIPVAL == "2" //informada 
	 	lRet := .t.
	 endIf
	 
endIf
    
eval(bRest)

//A Ideia desse if é fazer o o lRet (que é o lInformada da função PLSRETVREA) passar como falso e ele
//Entrar nas regras das tabelas de pagamento dos prestadores para a Unidade REA, caso ele passe como
//.t., as regras são desprezadas e a valoração irá ser feita de acordo com a TDE vinculada.
//Caso não tenha sido informado valor que deve sobrepor, o sistema continua pegando o valor da TDE
//Referenciada. Como essa parametrização é mais específica, mesmo que o Cliente utilize o ponto de entrada,
//Deve prevalecer esta configuração.
if lRet .and. cCodUnd == "REA" //Se abaixo ja tem uma condição para REA nao faz sentido rodar o codigo abaixo para outras unidades
	
	if (empty(aRetTab))
		aCompara := PLSRETTAB(	Paramixb[9],Paramixb[10],Paramixb[4],;
								Paramixb[6],Paramixb[5],Paramixb[7],"",cCodLoc,;
								dtos(Paramixb[4]),"1",Paramixb[6],"","1","1",nil,nil,nil,nil,.f.,nil,nil,nil,nil,nil,nil, nil,cCodEmp,cAno,cMes)      
	else
		aCompara := aRetTab
	endIf
				
	if aCompara[6][1]
		if cCodUnd == "REA" .and. (aCompara[6][2][30] > 0 .or. aCompara[6][2][29] > 0)
			lRet := .f.
		endIf
	endIf
endIf

return lRet

/*/{Protheus.doc} PLRTINS
Retorna o percentual do instrumentador	
@type function
@author PLS TEAM
@since 02.09.2002
@version 1.0
/*/
function PLRTINS(cCodOpe,cAno,cMes)
local aAreaBFM:= BFM->(getArea())
local nPerIns := 0
local cAlias  := ""

if BFM->( msSeek( xFilial("BFM") + cCodOpe + cAno + cMes) ) .and. BFM->BFM_PERINS > 0
   nPerIns := BFM->BFM_PERINS
   cAlias  := "BFM"
endIf   

BFM->(restArea(aAreaBFM))

return( { nPerIns, cAlias } )

/*/{Protheus.doc} PLSRTPUS
padronizacao do retorno para nova valoracao

@type function
@author PLS TEAM
@since 02.09.2002
@version 1.0
/*/
function PLSRTPUS(aTabPre, lUndCop, lPorteAnestesico, lPorteMed, lCobCoPart, cAliasInfo, cCodUnd, cAlias, lOK, nUSEspec,;
				  nVlr, nVlrRea, nBandaRec, nBanda, nRef, nAcrescimo, nDesconto, cCodTab, cPorteMed, aVigAtu, dVigIni, dVigFim)
local aCmpTmp 	 := {}
local lRet		 := .f.
local lRefVlr	 := .f.

default dVigIni	 := ctod("")
default dVigFim	 := ctod("")

if aTabPre[1]
								
	// Valor da US.
	if ! lCobCoPart .or. (lCobCoPart .and. nUSEspec == 0)
		
		if lUndCop    
		
			// Usa o valor da tabela de UCO quando a unidade for COP.S
			if len(aTabPre[2][14]) > 0
			
				nVlr 	:= aTabPre[2][14][3]
				dVigIni := aTabPre[2][14][4]
				dVigFim := aTabPre[2][14][5]
				
				if nVlr > 0
					lRefVlr := .t.
				endIf
					
			endIf
											
		else
			
			if len(aTabPre[2][8]) > 0
			
				nVlr 	:= aTabPre[2][8][3]
				dVigIni := aTabPre[2][8][4]
				dVigFim := aTabPre[2][8][5]

				if nVlr > 0
					lRefVlr := .t.
				endIf

			endIf
			
		endIf

	endIf

	if ! empty(aTabPre[2][7])

		// Valor da banda da US para pagar e para receber
		if len(aTabPre[2]) >= 27
			
			if lCobCoPart
				nBandaRec := aTabPre[2][27]
			endIf
			
			if !lCobCoPart
				nBanda := aTabPre[2][28]
			endIf
			
       	endIf
       	 
   	else    	     
	 	
	 	// Valor da banda da US.
		if  aTabPre[2][10] > 0
		
			nBanda 		:= aTabPre[2][iIf(lUCONiv,16,10)]
			nBandaRec 	:= 0
			
		endIf
		
	endIf	
	
	if ! lPorteAnestesico
									
		// Altera o valor da referencia do procedimento, com base na nova regra
		if len(aTabPre[2]) >= 26

			if len(aTabPre[2][26]) >= 1

				aCmpTmp := aClone(aTabPre[2][26])

				if ( nI := aScan(aCmpTmp,{|x| allTrim(x[1]) == allTrim(cCodUnd)}) ) > 0

					if ! empty(aCmpTmp[nI][12])
					
						cCodTab   := aCmpTmp[nI][15]
						cPorteMed := aCmpTmp[nI][12]
						
					endIf

					nRef := aCmpTmp[nI][3]

				endIf

			endIf

		endIf
		
		if lRefVlr	
			
			// Altera o valor da referencia do procedimento.
			if lUndCop
			
				if aTabPre[2][15] > 0
					nRef := aTabPre[2][15]
				endIf
													
			else
				
				if aTabPre[2][9] > 0
					nRef := aTabPre[2][9]
				endIf
				
			endIf
			
		endIf	
		
	else
		
		if aTabPre[2][25] > 0
		
			nVlr := aTabPre[2][25]
			
		elseIf aTabPre[2][18] > 0
		
			nRef := aTabPre[2][18]
			
		endIf
		
	endIf
	
	nAcrescimo 	:= aTabPre[2][33]
	nDesconto  	:= aTabPre[2][34]

	if nVlr > 0 .or. ( lPorteMed .and. nBanda > 0 ) 
		
		lOK		:= .t.
		cAlias 	:= cAliasInfo
		aVigAtu	:= { cAlias, dVigIni, dVigFim }
		lRet	:= .t.
	endIf

endIf

return(lRet)

/*/{Protheus.doc} PLSRTPPA
padronizacao do retorno para nova valoracao

@type function
@author PLS TEAM
@since 02.09.2002
@version 1.0
/*/
function PLSRTPPA(aTabPre, cAliasInfo, nPorteOri, cAlias, lOK, nPorte, nVlrPARea, nBanda, aVigAtu, dVigIni, dVigFim)
local lRet	:= .f.

default dVigIni	 := ctod("")
default dVigFim	 := ctod("")

if aTabPre[1]
								
	if aTabPre[2][18] > 0
				
		nPorte 		:= aTabPre[2][18]
		nVlrPARea 	:= aTabPre[2][25]  
		
		if len(aTabPre[2]) > 23
			nBanda	:= aTabPre[2][24]
		endIf
		
	endIf
	
	if (nPorte > 0 .and. nPorte <> nPorteOri) .or. nVlrPARea > 0
		
		lOK		:= .t.
		cAlias 	:= cAliasInfo
		aVigAtu	:= { cAlias, dVigIni, dVigFim }
		
		lRet	:= .t.
		
	else
		nPorte 		:= 0
		nVlrPARea 	:= 0  
		nBanda		:= 0
	endIf
	
endIf

return(lRet)				  

/*/{Protheus.doc} PLSRTPFI
padronizacao do retorno para nova valoracao

@type function
@author PLS TEAM
@since 02.09.2002
@version 1.0
/*/
function PLSRTPFI(aTabPre, cAliasInfo, cAlias, lOK, nVlrFil, nBanda, nRef, aVigAtu, dVigIni, dVigFim)
local lRet	:= .f.

default dVigIni	 := ctod("")
default dVigFim	 := ctod("")

if aTabPre[1]
								
	if len(aTabPre[2][11]) > 0 .and. aTabPre[2][11][3] > 0
		nVlrFil := aTabPre[2][11][3]
	endIf
	
	if aTabPre[2][13] > 0
		nBanda := aTabPre[2][13]
	endIf
	
	if aTabPre[2][12] > 0
		nRef := aTabPre[2][12]
	endIf
	
	if nVlrFil > 0 .or. nBanda > 0
		
		lOK		:= .t.
		cAlias 	:= cAliasInfo
		aVigAtu	:= { cAlias, dVigIni, dVigFim }
		
		lRet	:= .t.
		
	endIf
	
endIf

return(lRet)

/*/{Protheus.doc} PLSRTPUC
padronizacao do retorno para nova valoracao

@type function
@author PLS TEAM
@since 02.09.2002
@version 1.0
/*/
function PLSRTPUC(aTabPre, cAliasInfo, cAlias, nUCO, nBanda, nRef, aVigAtu, dVigIni, dVigFim)
local lRet	:= .f.

default dVigIni	 := ctod("")
default dVigFim	 := ctod("")

if len(aTabPre) > 0 .and. aTabPre[1]
								
	if len(aTabPre[2][14]) > 0 .and. aTabPre[2][14][3] > 0
		nUCO 	:= aTabPre[2][14][3]
		dVigIni := aTabPre[2][14][4]
		dVigFim := aTabPre[2][14][5]
	endIf

	if aTabPre[2][16] > 0
		nBanda := aTabPre[2][16]
	endIf
	
	if aTabPre[2][15] > 0
		nRef := aTabPre[2][15]
	endIf
	
	if nUco > 0 .or. nBanda > 0 .or. lZeroUCO
		
		cAlias 	:= cAliasInfo
		aVigAtu	:= { cAlias, dVigIni, dVigFim }
		
		lRet	:= .t.
		
	endIf
	
else

	if nUco > 0 .or. nBanda > 0 .or. lZeroUCO
	
		cAlias 	:= cAliasInfo
		aVigAtu	:= { cAlias, dVigIni, dVigFim }
		
		lRet	:= .t.
		
	endIf
	
endIf

return(lRet)

/*/{Protheus.doc} PLSRTPTP 
retorno padrao

@type function
@author PLS TEAM
@since 26.09.2017
@version 1.0
/*/
function PLSRTPTP(cAliasInfo, cCodTab, cAlias, cSlvTab, cSlvAli, aVigAtu, dVigIni, dVigFim)
local lRet 	:= .f.

default dVigIni	 := ctod("")
default dVigFim	 := ctod("")

if ! empty(cCodTab)
								
   	cAlias := cAliasInfo
   
   	if empty(cSlvTab)
		cSlvTab := cCodTab
		cSlvAli := cAlias
   	endIf
	
	aVigAtu	:= { cAlias, dVigIni, dVigFim }
		
	lRet := .t.
	
endIf

return(lRet)	

/*/{Protheus.doc} PLSTBBD4 
como nao foi definido a tabela (TDE) na B23 retorna a tabela da BD4 e o alias do nivel parametrizado o valor

@type function
@author PLS TEAM
@since 26.09.2017
@version 1.0
/*/
function PLSTBBD4(cCodPad, cCodPro, dDatAnalise)
local aArea := BD4->(getArea())

BD4->( dbSetOrder(2) )//BD4_FILIAL+BD4_CODPRO+BD4_CODTAB+BD4_CODIGO
if BD4->( msSeek( xFilial("BD4") + allTrim(cCodPro) ) )	
	
	while ! BD4->(eof()) .and. BD4->BD4_FILIAL + allTrim(BD4->BD4_CODPRO) == xFilial("BD4") + allTrim(cCodPro)
	
		if BD4->BD4_CDPADP == cCodPad .and. PLSINTVAL("BD4","BD4_VIGINI","BD4_VIGFIM",dDatAnalise)
			cCodTab := subStr(BD4->BD4_CODTAB,5,3)
			exit
		endIf
		
	BD4->(dbSkip())
	endDo
	
endIf	

BD4->(restArea(aArea))

return(cCodTab)	
				  