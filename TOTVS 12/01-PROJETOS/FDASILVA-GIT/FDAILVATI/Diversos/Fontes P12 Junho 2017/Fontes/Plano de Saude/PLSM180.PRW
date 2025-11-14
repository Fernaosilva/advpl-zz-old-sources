#INCLUDE "plsm180.ch"
#INCLUDE "PLSA720.ch"
#include "PLSMGER.CH"
#INCLUDE "APWEBEX.CH"
#INCLUDE "PROTHEUS.CH"

static aCpVrInfo := LancFtCpo(1) // Info de valores de co-participacao
static aTpVrInfo := LancFtCpo(2) // Info de valores de taxa-copart
static aCoVrInfo := LancFtCpo(3) // Info de valores de custo operacional
static aToVrInfo := LancFtCpo(4) // Info de valores de taxa-custo

/*/{Protheus.doc} PLSM180
consolidacao
@type function
@author plsteam
@since 15.08.2002
@version 1.0
/*/                                                                
Function PLSM180
LOCAL cPerg     := "PLS180    "
LOCAL cCadastro := STR0001 //"Consolidacao dos valores de custo operacional x fator modernador"

If PLVLDBLQCO(dDataBase, {"PLS004"}, .T.) //se a data do sistema esta no periodo bloqueado pela contabilidade, não pode executar a ação
	
	//Verifica criacao de indice essencial para a rotina...               
	SIX->(DbSetOrder(1))
	If ! SIX->(MsSeek("BDH6"))
	   MsgStop(STR0002) //"Indice 6 obrigatorio no arquivo BDH nao criado."
	   Return
	Endif
	
	//Verifica criacao de indice essencial para a rotina...               
	SIX->(DbSetOrder(1))
	If ! SIX->(MsSeek("BDH7"))
	   MsgStop(STR0003) //"Indice 7 obrigatorio no arquivo BDH nao criado. Chave [ BDH_FILIAL + BDH_CODINT + BDH_CODEMP + BDH_STATUS ]"
	   Return
	Endif

	//Cria o sx1 sob demanda...                                           
	CRIASX1(cPerg)
	
	tNewProcess():New("PLSM180",cCadastro,{|oSelf| PLSM180Pro(cPerg,oSelf)},STR0001,cPerg,,.F.,,,.t.,.f. )

EndIf

Return

/*/{Protheus.doc} PLSM180Pro

@type function
@author plsteam
@since 15.08.2002
@version 1.0
/*/
Function PLSM180Pro(cPerg,oSelf)
LOCAL cCodOpe	:= ""
LOCAL cCodEmpDe	:= ""
LOCAL cCodEmpAte:= ""
LOCAL cAnoRef	:= ""
LOCAL cMesRef	:= ""
LOCAL cAno	    := ""
LOCAL cMes	    := ""
LOCAL cLocDe	:= ""
LOCAL cLocAte	:= ""
LOCAL cTipPre	:= ""
LOCAL cAlias	:= ""
LOCAL aAnoMes  	:= {}
LOCAL nFor      := 0
LOCAL cAux  	:= ""
LOCAL cSQL2	    := ""
LOCAL cSQL      := ""
LOCAL aRDA      := {}
LOCAL dDatAte   := stod("")
LOCAL aErro     := {}
LOCAL cMatDe    := ""
LOCAL cMatAte   := ""
LOCAL nVlrMax   := 0
LOCAL nVlrAcum  := 0            
LOCAL nVlrBack  := 0            
LOCAL cContrDe  := ""
LOCAL cContrAte := ""
LOCAL cSubconDe := ""
LOCAL cSubconAte:= ""
LOCAL l180Ac 	:= ExistBlock("PLS180AC")
LOCAL aGuiasOK  := {}
LOCAL nTotReg	:= 0
LOCAL cChaveNot	:= ""
LOCAL lGuiaValid:= .T.
LOCAL aGuiasNAO := {}
LOCAL nQtd      := 0
LOCAL nDiasSrvPrt := GetNewPar("MV_PLDIAPZ",150) 
LOCAL xFilialBD5  := xFilial("BD5")
LOCAL xFilialBE4  := xFilial("BE4")
LOCAL xFilialBAU  := xFilial("BAU")
LOCAL cMV_PLSCGIN := GetNewPar("MV_PLSCGIN","1")
LOCAL cMV_PLSTPIN := GetNewPar("MV_PLSTPIN","OPE")
LOCAL lBKGBKL	  := PLSALIASEX("BKG") .and. PLSALIASEX("BKL")
LOCAL lB80Field   := PLSALIASEX("B80") .and. B80->(FieldPos('B80_ANOBAS')) > 0 .and. B80->(FieldPos('B80_MESBAS')) > 0
LOCAL lConsol     := GetNewPar("MV_PCONINT",.F.)
Local lPls180In	 := .T. // Retorno do ponto de entrada PLS180IN

BAU->(DbSetOrder(1))
BD5->(DbSetorder(1))
BE4->(DbSetorder(1))

//Busca dados dos parametros...               
Pergunte(cPerg,.F.)

cCodOpe    := mv_par01
cCodEmpDe  := mv_par02
cCodEmpAte := mv_par03
cAnoRef    := mv_par04
cMesRef    := mv_par05
cLocDe     := mv_par06
cLocAte    := mv_par07
cTipPre    := mv_par08
dDatAte    := mv_par09
cMatDe     := mv_par10
cMatAte    := mv_par11
nVlrMax    := mv_par12
cContrDe   := mv_par13
cContrAte  := mv_par14
cSubconDe  := mv_par15
cSubconAte := mv_par16
cRetro150  := mv_par17

//Fábio Consentino - Custom - 19/02/16
//Ponto de entrada antes de iniciar o processamento
If ExistBlock("PLS180IN")
	
	lPls180In := ExecBlock("PLS180IN",.F.,.F.,{cCodOpe,cCodEmpDe,cCodEmpAte,cAnoRef,cMesRef,cLocDe,cLocAte,cTipPre,dDatAte,cMatDe,cMatAte,nVlrMax,cContrDe,cContrAte,cSubconDe,cSubconAte,cRetro150})
	
	//Valida se o processo de consolidação pode continuar.
	If ValType(lPls180In) == "L" .and. !lPls180In
		return Nil
	EndIf
	
endIf	

aadd(aAnoMes,{cAnoRef,cMesRef})

cAux := PLSDIMAM(cAnoRef,cMesReF,"0")
aadd(aAnoMes,{Subs(cAux,1,4),Subs(cAux,5,2)})

cAux := PLSDIMAM(Subs(cAux,1,4),Subs(cAux,5,2),"0")
aadd(aAnoMes,{Subs(cAux,1,4),Subs(cAux,5,2)})

cAux := PLSDIMAM(Subs(cAux,1,4),Subs(cAux,5,2),"0")
aadd(aAnoMes,{Subs(cAux,1,4),Subs(cAux,5,2)})

cAux := PLSDIMAM(Subs(cAux,1,4),Subs(cAux,5,2),"0")
aadd(aAnoMes,{Subs(cAux,1,4),Subs(cAux,5,2)})
    
cAux := PLSDIMAM(Subs(cAux,1,4),Subs(cAux,5,2),"0")
aadd(aAnoMes,{Subs(cAux,1,4),Subs(cAux,5,2)})

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Conta a qtde das  empresas parametrizados...                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cSQL := "SELECT Count(*) QTD FROM "+RetSQLName("BG9")+" WHERE "
cSQL += "BG9_FILIAL = '"+xFilial("BG9")+"' AND "
cSQL += "BG9_CODINT = '"+cCodOpe+"' AND "
cSQL += "BG9_CODIGO >= '"+cCodEmpDe+"' AND "
cSQL += "BG9_CODIGO <= '"+cCodEmpAte+"' AND "
cSQL += "D_E_L_E_T_ = ''"
OPEN QUERY cSQL ALIAS "Trb"

nQtd := Trb->QTD

CLOSE QUERY "Trb"

oSelf:SetRegua1(nQtd)
                 
cSQL := "SELECT BG9_CODINT,BG9_CODIGO, BG9_DESCRI FROM "+RetSQLName("BG9")+" WHERE "
cSQL += "BG9_FILIAL = '"+xFilial("BG9")+"' AND "
cSQL += "BG9_CODINT = '"+cCodOpe+"' AND "
cSQL += "BG9_CODIGO >= '"+cCodEmpDe+"' AND "
cSQL += "BG9_CODIGO <= '"+cCodEmpAte+"' AND "
cSQL += "D_E_L_E_T_  = ''"

OPEN QUERY cSQL ALIAS "Trb"

While ! Trb->(Eof())

	If oSelf:lEnd
		Exit
	EndIf
	
	oSelf:IncRegua1(Trb->BG9_CODIGO +" - "+Trb->BG9_DESCRI)

	For nFor := 1 To Len(aAnoMes)
		cAno := aAnoMes[nFor,1]
		cMes := aAnoMes[nFor,2]
		
		BD6->(DbSetOrder(9))//BD6_FILIAL + BD6_OPEUSR + BD6_CODEMP + BD6_ANOPAG + BD6_MESPAG + BD6_CONEMP + BD6_VERCON + BD6_SUBCON + BD6_VERSUB
		If !BD6->(MsSeek(xFilial("BD6")+Trb->(BG9_CODINT+BG9_CODIGO)+cAno+cMes))
			loop
		endIf 

		//Excluo todos os BDH em aberto para esssa empresa no ano/mes...      
		BDH->(DbSetOrder(6))//BDH_FILIAL, BDH_CODINT, BDH_CODEMP, BDH_ANOFT, BDH_MESFT, BDH_STATUS
		If BDH->(MsSeek(xFilial("BDH")+Trb->(BG9_CODINT+BG9_CODIGO)+cAno+cMes+"1"))
			
			While ! BDH->(Eof()) .And. BDH->(BDH_FILIAL+BDH_CODINT+BDH_CODEMP+BDH_ANOFT+BDH_MESFT+BDH_STATUS) == xFilial("BDH")+Trb->(BG9_CODINT+BG9_CODIGO)+cAno+cMes+"1"

				BA1->(DbSetOrder(2))
				If BA1->(MsSeek(xFilial("BA1")+BDH->(BDH_CODINT+BDH_CODEMP+BDH_MATRIC+BDH_TIPREG)))
					If  !(BA1->BA1_CONEMP >= cContrDe .And. BA1->BA1_CONEMP <= cContrAte .And. BA1->BA1_SUBCON >= cSubconDe .And. BA1->BA1_SUBCON <= cSubconAte)
						BDH->(DbSkip())
						loop
					Endif
				Endif
				
				If BDH->BDH_CODEMP >= cCodEmpDe .And. BDH->BDH_CODEMP <= cCodEmpAte .And. BDH->BDH_MATRIC >= cMatDe .And. BDH->BDH_MATRIC <= cMatAte
					
					PLSM180Del() //limpa seqpf a partir de um bdh
					
					If lB80Field// Limpa o parcelamento
						PLSM180PAR() 
					EndIf
					
					BDH->(RecLock("BDH",.F.))
						BDH->(DbDelete())
					BDH->(MsUnLock())
				Endif
				
			BDH->(DbSkip())
			Enddo
			
		Endif
		
		cSQL3 := " SELECT R_E_C_N_O_ REC,BD6_FILIAL,BD6_ANOPAG,BD6_MESPAG,BD6_OPEUSR,BD6_CODEMP,BD6_MATRIC,BD6_TIPREG,BD6_CODOPE, "
		cSQL3 += " BD6_CODLDP,BD6_CODPEG,BD6_NUMERO,BD6_CODRDA,BD6_SEQIMP,BD6_TIPGUI,BD6_VLRTPF 
		
		If lConsol .And. BD6->( FieldPos("BD6_CONSOL") ) > 0 .And. BD6->BD6_CONSOL <> '0'
			cSQL3 += " ,BD6_CONSOL "
		EndIf
		
		cSQL3 += " FROM " + RetSqlName("BD6")
		cSQL3 += " WHERE "
		cSQL3 += " BD6_FILIAL =  '"+xFilial("BD6")+"' AND "
		cSQL3 += " BD6_OPEUSR =  '"+Trb->BG9_CODINT+"' AND "
		cSQL3 += " BD6_CODEMP =  '"+Trb->BG9_CODIGO+"' AND "
		cSQL3 += " BD6_ANOPAG =  '"+cAno+"' AND "
		cSQL3 += " BD6_MESPAG =  '"+cMes+"' AND "
		cSQL3 += " BD6_CONEMP >= '"+cContrDe+"' AND BD6_CONEMP <= '"+cContrAte+"' AND "
		cSQL3 += " BD6_SUBCON >= '"+cSubconDe+"' AND BD6_SUBCON <= '"+cSubconAte+"' AND "
		cSQL3 += " BD6_MATRIC >= '"+cMatDe+"' AND BD6_MATRIC <=  '"+cMatAte+"' AND "
		
		cSQL3 += PlReChvEst("BD6",.T.,.F.,.F.,.T.,.F.,.F.)[1]
		
		If cRetro150 == 1		  // Todos
			If !Empty(dDatAte)
				cSQL3 += " BD6_DATPRO < '"+DTOS(dDatAte)+"' AND "
			Endif
		EndIf
		If cRetro150 == 2		 // Nao
			If !Empty(dDatAte)
				cSQL3 += " BD6_DATPRO > '"+DTOS(dDatAte-nDiasSrvPrt)+"' AND "
			Endif
		EndIf
		If cRetro150 == 3		 // Sim
			If !Empty(dDatAte)
				cSQL3 += " BD6_DATPRO <= '"+DTOS(dDatAte-nDiasSrvPrt)+"' AND "
			Endif
		EndIf

		cSQL3 += " BD6_VLRTPF > 0 AND "
		cSQL3 += " BD6_FASE IN ('3','4') AND "
		cSQL3 += " BD6_SITUAC  = '1' AND "
		cSQL3 += " BD6_SEQPF   = ' ' AND "
		cSQL3 += " BD6_CODLDP >= '"+cLocDe+"' AND BD6_CODLDP <= '"+cLocAte+"' AND "
		cSQL3 += " BD6_BLOCPA <> '1' " 
		
		If lConsol .And. BD6->( FieldPos("BD6_CONSOL") ) > 0 .And. BD6->BD6_CONSOL <> '0'
			cSQL3 += " AND BD6_CONSOL <> '0'  "
		EndIf

		cSQL3 += " AND D_E_L_E_T_ = '' AND "
		cSQL3 += " ( SELECT COUNT(*) CONTADOR FROM "+RetSqlName("BD7")
		cSQL3 += " 		WHERE "
		cSQL3 += " 		BD7_FILIAL = BD6_FILIAL AND "
		cSQL3 += " 		BD7_CODOPE = BD6_CODOPE AND "
		cSQL3 += " 		BD7_CODLDP = BD6_CODLDP AND "
		cSQL3 += " 		BD7_CODPEG = BD6_CODPEG AND "
		cSQL3 += " 		BD7_NUMERO = BD6_NUMERO AND "
		cSQL3 += " 		BD7_ORIMOV = BD6_ORIMOV AND "
		cSQL3 += " 		BD7_SEQUEN = BD6_SEQUEN AND "
		cSQL3 += " 		(BD7_BLOPAG <> '1' OR (BD7_BLOPAG = '1' AND BD6_MOTBPG IN ('066','067','068') )) AND "
		cSQL3 += " 		D_E_L_E_T_ = '' ) > 0 "
		cSQL3 += " ORDER BY	BD6_OPEUSR,BD6_CODEMP,BD6_MATRIC,BD6_TIPREG "
		
		OPEN QUERY cSQL3 ALIAS "TrbBD6"
		
		nTotReg	:= 0
		TrbBD6->( dbEval( { || nTotReg++ } ) )
		oSelf:setRegua2(nTotReg)
		TrbBD6->(DbGoTop())     
		
		while ! TrbBD6->(eof())

			oSelf:IncRegua2(STR0005+TrbBD6->(BD6_OPEUSR+BD6_CODEMP+BD6_MATRIC+BD6_TIPREG)+" ...")

			//Verifica se a guia deste tipo de prestador pode ser consolidada     
			nPos := aScan(aRDA,{ |x| x[1] == TrbBD6->BD6_CODRDA})
			
			if  nPos == 0
				
				BAU->(msSeek(xFilialBAU+TrbBD6->BD6_CODRDA))
				
				aadd(aRda,{BAU->BAU_CODIGO,BAU->BAU_TIPPRE})
				
				nPos := len(aRDA)
			endIf   
			
			if  !empty(cTipPre)
				
				if  aRDA[nPos,2] $ cTipPre
					TrbBD6->(dbSkip())
					loop
				endIf
				
			endIf

			//Consolidação: somente cobrar se foi ja foi vincula
			If cMV_PLSCGIN == "2" .And. aRda[nPos,2] == cMV_PLSTPIN .And. empty(TrbBD6->BD6_SEQIMP)
				TrbBD6->(dbSkip())
				Loop
			Endif
			
			//Despreza guias que nao podem ser validadas...                       
			cChaveNot := TrbBD6->(BD6_FILIAL+BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO)
			
			If Ascan(aGuiasNAO,cChaveNot) > 0
				TrbBD6->(dbSkip())
				Loop
			Endif

			//Ponto de entrada que permite desprezar guias para serem consolidadas neste momento   
			If l180Ac
				
				BD6->(DbGoTo(TrbBD6->(REC)))
				If ! ExecBlock("PLS180AC",.F.,.F.)
					TrbBD6->(DbSkip())
					Loop
				Endif
				
			Endif
			
			//Valor maximo
			If nVlrMax > 0
			
				nVlrBack   := nVlrAcum
				lGuiaValid := .T.
				
				If Ascan(aGuiasOK,cChaveNot) == 0

					BD6->(DbSetOrder(1))
					BD6->(MsSeek(cChaveNot))
					
					While ! BD6->(Eof()) .And. BD6->(BD6_FILIAL+BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO) == cChaveNot .And. lGuiaValid
						
						If (nVlrAcum + BD6->BD6_VLRTPF) <= nVlrMax
							nVlrAcum += BD6->BD6_VLRTPF
						Else
							lGuiaValid := .F.
						Endif
						
						BD6->(DbSkip())
					Enddo
					
					If lGuiaValid
						aadd(aGuiasOK,cChaveNot)
					Else
						//essa guia toda nao vai sera consolidada...
						nVlrAcum := nVlrBack
						aadd(aGuiasNAO,cChaveNot)
						TrbBD6->(DbSkip())
						Loop
					Endif
				Endif
				
				nVlrAcum := nVlrBack
				
			Endif
			
			cAlias := IF(TrbBD6->BD6_TIPGUI $ "01,02,04,06","BD5","BE4")
			
			BD6->(DbGoTo(TrbBD6->(REC)))

			// Proteção Financeira.
			if lBKGBKL
				PlsProtecFin()
			endIf	
			
			If cAlias == "BD5"
			
				lAtuBD5 := .t.
			
				if TrbBD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO) <> BD5->(BD5_CODOPE+BD5_CODLDP+BD5_CODPEG+BD5_NUMERO)
					lAtuBD5 := BD5->(MsSeek(xFilialBD5+TrbBD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO)))
				endIf	
			
				if lAtuBD5
					grvPFBDH(TrbBD6->(BD6_OPEUSR+BD6_CODEMP+BD6_MATRIC+BD6_TIPREG),"1",TrbBD6->BD6_ANOPAG,TrbBD6->BD6_MESPAG,cAlias,aErro,IIf(Alltrim(BD5->BD5_TIPPAC)=='1','1','2'))
					nVlrAcum += TrbBD6->BD6_VLRTPF
				endIf	
			
			Else                           
				lAtuBE4 := .t.
			
				if TrbBD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO) <> BE4->(BE4_CODOPE+BE4_CODLDP+BE4_CODPEG+BE4_NUMERO)
					lAtuBE4 := BE4->(MsSeek(xFilialBE4+TrbBD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO)))
				endIf	
			
				if lAtuBE4
					grvPFBDH(TrbBD6->(BD6_OPEUSR+BD6_CODEMP+BD6_MATRIC+BD6_TIPREG),"1",TrbBD6->BD6_ANOPAG,TrbBD6->BD6_MESPAG,cAlias,aErro,"1")
					nVlrAcum += TrbBD6->BD6_VLRTPF
				endIf	
				
			Endif
			
		TrbBD6->(DbSkip())
		Enddo

		CLOSE QUERY "TrbBD6"
	Next
	
	If ( nVlrMax > 0 ) .And. ( nVlrAcum >= nVlrMax )
		Exit
	Endif
	
Trb->(DbSkip())
Enddo

CLOSE QUERY "Trb"

//Ponto de entrada para permitir atualizar campos no BB0  
If  ExistBlock("PLS180F")
	ExecBlock("PLS180F",.F.,.F.)
Endif

//DelCons
If FindFunction("PlDelCons")
	PlDelCons(aErro)
Endif
  
Return

/*/{Protheus.doc} PLSM180Del
DELETA
@type function
@author plsteam
@since 15.08.2002
@version 1.0
/*/
Function PLSM180Del()
LOCAL nOrdBD5 	:= BD5->(IndexOrd())
LOCAL nRecBD5 	:= BD5->(Recno())
LOCAL nOrdBE4 	:= BE4->(IndexOrd())
LOCAL nRecBE4 	:= BE4->(Recno())
LOCAL aRecBD6	:= {}
LOCAL nFor		:= 0

LOCAL lAtuBD5	:= .t.
LOCAL lAtuBE4	:= .t.
LOCAL lFieldPos  := BD6->( FieldPos("BD6_PFORIG") ) > 0
LOCAL xFilialBD5 := xFilial("BD5")
LOCAL xFilialBE4 := xFilial("BE4")
LOCAL xFilialBD7 := xFilial("BD7")

BD5->(DbSetOrder(1))
BE4->(DbSetOrder(1))
BD6->(DbSetOrder(12))
BD7->(DbSetOrder(1))

If BD6->( msSeek( xFilial("BD6")+BDH->(BDH_CODINT+BDH_CODEMP+BDH_MATRIC+BDH_TIPREG+BDH_ANOFT+BDH_MESFT+BDH_SEQPF) ) )
	
	While !BD6->( Eof() ) .and. BDH->(BDH_FILIAL+BDH_CODINT+BDH_CODEMP+BDH_MATRIC+BDH_TIPREG+BDH_ANOFT+BDH_MESFT+BDH_SEQPF) ==;
							     BD6->(BD6_FILIAL+BD6_OPEUSR+BD6_CODEMP+BD6_MATRIC+BD6_TIPREG+BD6_ANOPAG+BD6_MESPAG+BD6_SEQPF)
		aAdd(aRecBD6,BD6->(RecNo()))
		BD6->(dbSkip())
	EndDo
	
	For nFor := 1 to Len(aRecBD6)
	
		// Posiciono no Evento
		BD6->(DbGoTo(aRecBD6[nFor]))
		
		// Inicia processo de estorno da co-participação.
		BD6->(RecLock("BD6",.F.))
			
			BD6->BD6_SEQPF := ""
			
			// Estorno da protecao financeira.
			if lFieldPos .and. BD6->BD6_PFORIG > 0 .and. BD6->BD6_PERCOP > 0
				
				// Salva valores originais
				BD6->BD6_VLRPF  := BD6->BD6_PFORIG
				BD6->BD6_VLRTAD := BD6->BD6_TXORIG
				
				// Mantem integridade com percentual de co-part
				BD6->BD6_VLRBPF := ( BD6->BD6_VLRPF / BD6->BD6_PERCOP) * 100
				
				BD6->BD6_VLRTPF := ( BD6->BD6_VLRPF + BD6->BD6_VLRTAD )
				
				// Zera campos auxiliares.
				BD6->BD6_PFORIG := 0
				BD6->BD6_TXORIG := 0
				BD6->BD6_NIVPRF := ""
				BD6->BD6_CODPRF := ""
				BD6->BD6_LIMPRF := 0
			endIf
			
		BD6->(MsUnLock())
		
		if lFieldPos .and. BD6->BD6_PFORIG > 0
			
			if BD7->(msSeek(xFilialBD7+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)))
				
				While !BD7->( Eof() ) .and. BD7->(BD7_FILIAL+BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_SEQUEN) ==;
											BD6->(BD6_FILIAL+BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)
					
					BD7->( reclock("BD7", .F.) )
					
						// Salva valores originais
						BD7->BD7_VLRBPF := BD7->BD7_PFORIG
						BD7->BD7_VLRTAD := BD7->BD7_TXORIG
						
						// Mantem integridade com percentual de co-part
						BD7->BD7_VLRTPF := (BD7->BD7_VLRBPF + BD7->BD7_VLRTAD) 
						
						// Zera campos auxiliares
						BD7->BD7_PFORIG := 0
						BD7->BD7_TXORIG := 0
						
					BD7->( MsUnlock() )	 

					
				BD7->( dbSkip() )
				Enddo
			endIf
		endIf
		
		If BD6->BD6_TIPGUI $ "  ,01,02,04,06"
			
			lAtuBD5 := .t.
			if BD5->(BD5_CODOPE+BD5_CODLDP+BD5_CODPEG+BD5_NUMERO) <> BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO)
				lAtuBD5 := BD5->(MsSeek(xFilialBD5+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO)))
			endIf
			
			if lAtuBD5
				BD5->(RecLock("BD5",.F.))
				BD5->BD5_SEQPF := ""
				BD5->(MsUnLock())
			endIf
			
		Else
			
			lAtuBE4 := .t.
			
			if BE4->(BE4_CODOPE+BE4_CODLDP+BE4_CODPEG+BE4_NUMERO) <> BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO)
				lAtuBE4 := BE4->(MsSeek(xFilialBE4+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO)))
			endIf
			
			if lAtuBE4
				BE4->(RecLock("BE4",.F.))
				BE4->BE4_SEQPF := ""
				BE4->(MsUnLock())
			endIf
			
		Endif
		
	Next
	
Endif

BE4->(DbSetOrder(nOrdBE4))
BE4->(DbGoTo(nRecBE4))

BD5->(DbSetOrder(nOrdBD5))
BD5->(DbGoTo(nRecBD5))


Return()

/*/{Protheus.doc} PlsProtecFin

@type function
@author plsteam
@since 15.08.2002
@version 1.0
/*/
Static Function PlsProtecFin()
Local cNivel 	:= ""
Local cTipAte 	:= ""
Local cRegAte 	:= ""
Local nLimite	:= 0
Local nValorPF	:= 0
Local aRet		:= {}
Local cTipAgl
Local laPlica	:= .T.
Local cAlias	:= ""
Local cSQL3		:= ""
Local cMesIni 	:= ""
Local cAnoIni 	:= ""
Local cMesFim 	:= ""
Local cAnoFim 	:= ""
Local aProtec	:= {}
LOCAL cCodPrt	:= ""
LOCAL xFilialBD7:= xFilial("BD7")
			
/* Primeiro descobre o nivel em que esta parametrizado a protecao do usuario.
1 - Usuario
2 - Familia
3 - Subcontrato
4 - Produtos
*/
BKG->( dbSetorder(01) )
BKL->( dbSetorder(01) )
BDV->( dbSetorder(01) )
B1V->( dbSetorder(01) )
B1S->( dbSetorder(01) )

If B1S->( dbSeek(xFilial("B1S")+BD6->(BD6_CODOPE+BD6_CODEMP+BD6_MATRIC+BD6_TIPREG) ) )

	// Varre todas as preteções financeiras em busca do procedimento da guia. 
	While !B1S->( Eof() ) .and. B1S->B1S_CODINT+B1S->B1S_CODEMP+B1S->B1S_MATRIC+B1S->B1S_TIPREG ==;
								 BD6->(BD6_CODOPE+BD6_CODEMP+BD6_MATRIC+BD6_TIPREG)
		 
		aProtec := PlsNivProtec((B1S->B1S_CODINT+B1S->B1S_CODPRT),(B1S->B1S_CODINT+B1S->B1S_CODPRT+BD6->BD6_CODPAD+BD6->BD6_CODPRO),"B1S")
		
		If aProtec[1]
			
			// Nivel de parametrização - Usuario.
			cNivel := "1"
		
			// Atualiza Variaveis.
			cTipAte := aProtec[2]                                               
			cTipAdm := aProtec[3]
			cRegAte := aProtec[4]
			cGrauPs := aProtec[5]
			nLimite := aProtec[6]
			cTipAgl := aProtec[7]
			cMesIni := aProtec[8]
			cAnoIni := aProtec[9]
			cMesFim := aProtec[10]
			cAnoFim := aProtec[11] 
			                                           
			cCodPrt := B1S->B1S_CODPRT
			// Encerra procura ao encontrar o primeiro.
			Exit
		Endif
		
		B1S->( dbSkip() )
	Enddo	
	
ElseIf B1V->( dbSeek(xFilial("B1V")+BD6->BD6_CODOPE+BD6->BD6_CODEMP+BD6->BD6_MATRIC) )
	
	// Varre todas as preteções financeiras em busca do procedimento da guia. 
	While !B1V->( Eof() ) .and. B1V->B1V_CODINT+B1V->B1V_CODEMP+B1V->B1V_MATRIC == BD6->BD6_CODOPE+BD6->BD6_CODEMP+BD6->BD6_MATRIC
		 
		aProtec := PlsNivProtec((B1V->B1V_CODINT+B1V->B1V_CODPRT),(B1V->B1V_CODINT+B1V->B1V_CODPRT+BD6->BD6_CODPAD+BD6->BD6_CODPRO),"B1V")
		
		If aProtec[1]
			
			// Nivel de parametrização - Familia.
			cNivel := "2"
		
			// Atualiza Variaveis.
			cTipAte := aProtec[2]                                               
			cTipAdm := aProtec[3]
			cRegAte := aProtec[4]
			cGrauPs := aProtec[5]
			nLimite := aProtec[6]
			cTipAgl := aProtec[7]
			cMesIni := aProtec[8]
			cAnoIni := aProtec[9]
			cMesFim := aProtec[10]
			cAnoFim := aProtec[11]
			
			cCodPrt := B1V->B1V_CODPRT
			
			// Encerra procura ao encontrar o primeiro.
			Exit
		Endif
		
		B1V->( dbSkip() )
	Enddo	
	
Elseif BDV->( dbSeek(xFilial("BDV")+BD6->BD6_CODOPE+BD6->BD6_CODEMP+BD6->BD6_CONEMP+BD6->BD6_VERCON+BD6->BD6_SUBCON+BD6->BD6_VERSUB) )
        
	// Varre todas as preteções financeiras em busca do procedimento da guia. 
	While !BDV->( Eof() ) .and. BDV->BDV_CODINT+BDV->BDV_CODEMP+BDV->BDV_NUMCON+BDV->BDV_VERCON+BDV->BDV_SUBCON+BDV->BDV_VERSUB ==;
								 BD6->BD6_CODOPE+BD6->BD6_CODEMP+BD6->BD6_CONEMP+BD6->BD6_VERCON+BD6->BD6_SUBCON+BD6->BD6_VERSUB
		 
		aProtec := PlsNivProtec((BDV->BDV_CODINT+BDV->BDV_CODPRT),(BDV->BDV_CODINT+BDV->BDV_CODPRT+BD6->BD6_CODPAD+BD6->BD6_CODPRO),"BDV")

		If aProtec[1]
			
			// Nivel de parametrização - Subcontrato.
			cNivel := "3"             
			
			// Atualiza Variaveis.
			cTipAte := aProtec[2]
			cTipAdm := aProtec[3]
			cRegAte := aProtec[4]
			cGrauPs := aProtec[5]
			nLimite := aProtec[6]
			cTipAgl := aProtec[7]
			cMesIni := aProtec[8]
			cAnoIni := aProtec[9]
			cMesFim := aProtec[10]
			cAnoFim := aProtec[11]
			                   
			cCodPrt := BDV->BDV_CODPRT
			// Encerra procura ao encontrar o primeiro.
			Exit
		Endif
		
		BDV->( dbSkip() )
	Enddo	
Endif

// Antes de apurar o que ja foi utilizado, verifica se o procedimento da GUIA Atual, se enquadra nos requisitos de utilização previstos 
// Pela proteção financeira.
cAlias := IF(BD6->BD6_TIPGUI$"01,02,04,06","BD5","BE4")

lAplica := .F.
If !Empty(cNivel)
	
	If cAlias == "BD5"
		
		BD5->(DbSetorder(1))
		If BD5->(MsSeek(xFilial("BD5")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO)))
			If (BD5->BD5_TIPATE == cTipAte .or. Empty(cTipAte)) .and. (BD5->BD5_REGATE == cRegAte .OR. cRegAte == '3' .or. Empty(cRegAte)) 
				lAplica := .T.
			Endif
		Endif
		
	Else
		
		BE4->(DbSetorder(1))
		If BE4->(MsSeek(xFilial("BD5")+ BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO)))
			If (BE4->BE4_TIPATE == cTipAte .or. Empty(cTipAte)) .and. (BE4->BE4_REGATE == cRegAte .OR. cRegAte == '3' .or. Empty(cRegAte)) 
				lAplica := .T.
			Endif	
		Endif
		
	Endif
	
Endif

// Calcula data de inicio e data final.
// Ok, ja tenho o nivel da proteção, agora vou pegar o valor ja utilizado pela proteção fincanceira.
If lAplica
	cSQL3 := " SELECT Sum(BD6_VLRTPF) VALORPF FROM "+RetSqlName("BD6")
	cSQL3 += " WHERE "
	cSQL3 += " BD6_FILIAL = '"+xFilial("BD6")+"' 	AND "
	                    
	If cTipAgl == '1'	// Aglutina pelo subcontrato.
		cSQL3 += " BD6_OPEUSR = '"+BD6->BD6_CODOPE+"' 	AND "
		cSQL3 += " BD6_CODEMP = '"+BD6->BD6_CODEMP+"'	AND "
		cSQL3 += " BD6_CONEMP =	'"+BD6->BD6_CONEMP+"'  	AND "
		cSQL3 += " BD6_VERCON = '"+BD6->BD6_VERCON+"'  	AND "
		cSQL3 += " BD6_SUBCON = '"+BD6->BD6_SUBCON+"' 	AND "
		cSQL3 += " BD6_VERSUB = '"+BD6->BD6_VERSUB+"' 	AND "
		
	Elseif cTipAgl == '2'	// Aglutina pela familia.
		cSQL3 += " BD6_OPEUSR = '"+BD6->BD6_CODOPE+"' 	AND "
		cSQL3 += " BD6_CODEMP = '"+BD6->BD6_CODEMP+"'	AND "
		cSQL3 += " BD6_MATRIC =	'"+BD6->BD6_MATRIC+"'  	AND "
		    
	Elseif cTipAgl == '3'	// Aglutina por usuario.
		cSQL3 += " BD6_OPEUSR = '"+BD6->BD6_CODOPE+"' 	AND "
		cSQL3 += " BD6_CODEMP = '"+BD6->BD6_CODEMP+"'	AND "
		cSQL3 += " BD6_MATRIC =	'"+BD6->BD6_MATRIC+"'  	AND "
		cSQL3 += " BD6_TIPREG =	'"+BD6->BD6_TIPREG+"'  	AND "
	
	Endif

	// Filtro por periodo.	
	If Val(cAnoIni) > 0 .and. Val(cMesIni) > 0
		cSQL3 += " BD6_ANOPAG >= '" + cAnoIni + "' AND "
		cSQL3 += " BD6_MESPAG >= '" + cMesIni + "' AND "
		
	Endif
	If Val(cAnoFim) > 0 .and. Val(cMesFim) > 0
		cSQL3 += " BD6_ANOPAG <= '" + cAnoFim + "' AND "
		cSQL3 += " BD6_MESPAG <= '" + cMesFim + "' AND "
		
	Endif
	  
	// Filtro especifico.
	cSQL3 += PlReChvEst("BD6",.T.,.F.,.F.,.T.,.F.,.F.)[1]
	
	cSQL3 += " BD6_VLRTPF > 0 AND "
	cSQL3 += " BD6_FASE IN ('3','4') AND "
	cSQL3 += " BD6_SITUAC  = '1' AND "
	cSQL3 += " BD6_SEQPF  <> ' ' AND "	// Apenas as ja consolidadas/
	cSQL3 += " BD6_BLOCPA <> '1' AND "
	cSQL3 += " R_E_C_N_O_ <> "+Alltrim(Str(BD6->( Recno() )))+" AND " // Desconsidera o registro atual.
	cSQL3 += " D_E_L_E_T_ = '' "
	
	OPEN QUERY cSQL3 ALIAS "TrbPF"
	
	// Pega o valor utilizado ate agora.
	If !TrbPF->( Eof() ) .and. TrbPF->VALORPF > 0
		nValorPF := TrbPF->VALORPF
	Endif
	
	// Encerra area de trabalho.
	CLOSE QUERY "TrbPF"
	
	// Saldo da proteção Financeira.                         
	nSaldo := (nLimite - nValorPF)
	
	// Se não existir limite para consolidar o valor total do item, consolida apenas o saldo.
	If nSaldo < BD6->BD6_VLRTPF
	
		// Para mudar o valor da Participação Financeira da guia, preciso obedecer a composição desse valor.
		// Primeiro, divide o novo valor em suas respecticas proporções para taxa admin e co-part.
		
		// Percentual da Co-Part em relação ao Total.
		nPercPf := (BD6->BD6_VLRPF / BD6->BD6_VLRTPF)
		 
		// Percentual da Taxa em relação ao Total.
		nPercTx := (BD6->BD6_VLRTAD / BD6->BD6_VLRTPF) 
		
		BD6->( RecLock("BD6", .F.) )
		
			// Salva valores originais
			BD6->BD6_PFORIG := BD6->BD6_VLRPF
			BD6->BD6_TXORIG := BD6->BD6_VLRTAD
			
			BD6->BD6_NIVPRF := cNivel
			BD6->BD6_CODPRF := cCodPrt
			BD6->BD6_LIMPRF := nLimite
			
			// Grava os novos valores
			If nSaldo > 0 .and. BD6->BD6_PERCOP > 0
			
				BD6->BD6_VLRPF  := (nSaldo * nPercPf)
				BD6->BD6_VLRTAD := (nSaldo * nPercTx)
				
				// Mantem integridade com percentual de co-part
				BD6->BD6_VLRBPF := (BD6->BD6_VLRPF / BD6->BD6_PERCOP) * 100

				BD6->BD6_VLRTPF := (BD6->BD6_VLRPF + BD6->BD6_VLRTAD)
				
			Else
			
				// Se nao tiver mais saldo, zera tudo.
				BD6->BD6_VLRPF  := 0
				BD6->BD6_VLRTAD := 0
				BD6->BD6_VLRTPF := 0
				BD6->BD6_VLRBPF := 0
			Endif
			
		BD6->( MsUnlock() )
		
		if BD7->(msSeek(xFilialBD7+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)))

			While !BD7->( Eof() ) .and. BD7->(BD7_FILIAL+BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_SEQUEN) ==;
										 BD6->(BD6_FILIAL+BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)
										 
					// Primeiro, divide o novo valor em suas respecticas proporções para taxa admin e co-part.
					nPercPf := (BD7->BD7_VLRBPF / BD6->BD6_PFORIG) // Percentual da Co-Part do BD7 em relação ao BD6.
					nPercTx := (BD7->BD7_VLRTAD / BD6->BD6_TXORIG) // Percentual da Taxa do BD7 em relação ao BD6.
					
					BD7->( reclock("BD7", .F.) )
					
						// Salva valores originais
						BD7->BD7_PFORIG := BD7->BD7_VLRBPF
						BD7->BD7_TXORIG := BD7->BD7_VLRTAD
					
						// Grava os novos valores
						If nSaldo > 0
							
							BD7->BD7_VLRBPF	:= (BD6->BD6_VLRPF  * BD7->BD7_PERCEN) / 100
							BD7->BD7_VLRTAD := (BD6->BD6_VLRTAD * BD7->BD7_PERCEN) / 100
							
							// Mantem integridade com percentual de co-part
							BD7->BD7_VLRTPF := (BD7->BD7_VLRBPF + BD7->BD7_VLRTAD)
							
						Else
							// Se nao tiver mais saldo algum, zera tudo.
							BD7->BD7_VLRBPF	:= 0
							BD7->BD7_VLRTAD := 0
							BD7->BD7_VLRTPF := 0
						Endif
						
					BD7->( MsUnlock() )
					
			BD7->( dbSkip() )
			Enddo
			
		endIf
			
	Endif
	
Endif

Return(aRet)

/*/{Protheus.doc} PlsNivProtec

@type function
@author plsteam
@since 15.08.2002
@version 1.0
/*/
Static Function PlsNivProtec(cChave1, cChave2, cAliasNiv)
Local aRet := {.F.}
Local cTipAte := ""
Local cTipAdm := ""
Local cRegAte := ""
Local cGrauPs := ""
Local nLimite := 0
Local cTipAgl := ""
Local cCampoIni := ""
Local cCampoFim := ""
Local cMesIni := ""
Local cAnoIni := ""
Local cMesFim := ""
Local cAnoFim := ""
		
// Posiciona cabeçalho da proteção financeira.
If BKG->( dbSeek(xFilial("BKG")+cChave1) )
	
	// Achou o procedimento, paga todos os dados dele.
	cTipAte := BKG->BKG_TIPATE
	cTipAdm := BKG->BKG_TIPADM
	cRegAte := BKG->BKG_TIPO
	cGrauPs := BKG->BKG_CODPAR
	
	// Verifica se o procedimento existe dentro da proteção financeira e se existir, deixa ele posicionado.
	If BKL->( dbSeek(xFilial("BKL")+cChave2) )
		
		// Se nao achar a configuracao no ITEM, pega a configuracao do cabeçalho.
		If !Empty(BKL->BKL_TIPATE)
			cTipAte := BKL->BKL_TIPATE
		Endif
		
		If !Empty(BKL->BKL_TIPADM)
			cTipAdm := BKL->BKL_TIPADM
		Endif
		
		If !Empty(BKL->BKL_TIPO)
			cRegAte := BKL->BKL_TIPO
		Endif
		
		If !Empty(BKL->BKL_CODPAR)
			cGrauPs := BKL->BKL_CODPAR
		Endif
		
		// Pega o valor do LIMITE da protecao financeira
		nLimite := &(cAliasNiv+"->"+cAliasNiv+"_LIMITE")
		cTipAgl := &(cAliasNiv+"->"+cAliasNiv+"_AGLUTI")
		
		// Calcula data inicial e data final.
		// Inicio
		cCampoIni := cAliasNiv+"->"+cAliasNiv+"_VIGINI"
		cCampoFim := cAliasNiv+"->"+cAliasNiv+"_VIGFIM"
		
		cMesIni := StrZero(Month(&(cCampoIni)),2)
		cAnoIni := StrZero(Year( &( cCampoIni)),4)
		
		// Fim
		cMesFim := StrZero(Month(&(cCampoFim)),2)                                                          
		cAnoFim := StrZero(Year( &(cCampoFim)),4)
		
		// Prepara o retorno.
		aRet := {.T., cTipAte, cTipAdm, cRegAte, cGrauPs, nLimite, cTipAgl, cMesIni, cAnoIni, cMesFim, cAnoFim}
	Else
	
		aRet := {.F., "", "", "", "", 0, "", "", "", "", ""}"
	Endif
	
Endif

Return(aRet)     

/*/{Protheus.doc} PLSM180PAR
Realiza exclusao do parcelamento
@type function
@author plsteam
@since 15.08.2002
@version 1.0
/*/
Function PLSM180PAR()
Local cCodigo 	:= ""
Local cCliente	:= ""
Local cLoja 	:= ""  
Local aAreaBDH	:= BDH->(GetArea())         

BA3->(DbSetOrder(1))
If BA3->(MsSeek(xFilial("BA3")+BDH->(BDH_CODINT+BDH_CODEMP+BDH_MATRIC)))
	cCliente 	:= BA3->BA3_CODCLI
	cLoja		:= BA3->BA3_LOJA
Else
	Return(.T.)
EndIf

B80->(DbSetOrder(1))//B80_FILIAL, B80_CODIGO, B80_CODINT, B80_CODEMP, B80_MATRIC, B80_TIPREG, R_E_C_D_E_L_
BK2->(DbSetOrder(6)) 
BDH->(DbSetOrder(1))// BDH_FILIAL, BDH_CODINT, BDH_CODEMP, BDH_MATRIC, BDH_TIPREG, BDH_ANOFT, BDH_MESFT
B78->(DbSetOrder(1))
B79->(DbSetOrder(1)) 

cSQL2 := " SELECT B80.* FROM "+RetSqlName("B80")+" B80 " 
cSQL2 += " INNER JOIN "+RetSqlName("BA3")+" BA3 "
cSQL2 += " 		ON	BA3.BA3_FILIAL	=	B80.B80_FILIAL "
cSQL2 += " 		AND	BA3.BA3_CODINT	=	B80.B80_CODINT "
cSQL2 += " 		AND BA3.BA3_CODEMP	=	B80.B80_CODEMP "
cSQL2 += " 		AND BA3.BA3_MATRIC	=	B80.B80_MATRIC "
cSQL2 += " WHERE "
cSQL2 += " 		BA3.BA3_FILIAL 	= 	'"+xFilial("BA3")+"' AND "
cSQL2 += " 		BA3.BA3_CODINT 	= 	'"+BDH->BDH_CODINT+"' AND "
cSQL2 += " 		BA3.BA3_CODEMP 	= 	'"+BDH->BDH_CODEMP+"' AND "
cSQL2 += " 		BA3.BA3_CODCLI 	= 	'"+cCliente+"' AND "
cSQL2 += " 		BA3.BA3_LOJA 	= 	'"+cLoja+"' AND "
cSQL2 += " 		B80.B80_ANOBAS 	>= 	'"+BDH->BDH_ANOFT+"' AND "
cSQL2 += " 		B80.B80_MESBAS 	>= 	'"+BDH->BDH_MESFT+"' AND "
cSQL2 += " 		B80.D_E_L_E_T_ 	= 	'' AND " 
cSQL2 += " 		BA3.D_E_L_E_T_ 	= 	'' "
cSQL2 += " ORDER BY B80.B80_CODINT ASC, B80.B80_CODEMP ASC, B80.B80_MATRIC ASC, B80.B80_ANOBAS DESC, B80.B80_MESBAS DESC"

OPEN QUERY cSQL2 ALIAS "TrbPar"

While !TrbPar->( Eof() )
		
	If B80->( MsSeek(xFilial("B80")+TrbPar->(B80_CODIGO+B80_CODINT+B80_CODEMP+B80_MATRIC+B80_TIPREG)))
		
		cCodigo := B80->B80_CODIGO
		
		// Apago o parcelamento do saldo
		cChvAnt := TrbPar->(B80_CODINT+B80_CODEMP+B80_MATRIC+B80_TIPREG+B80_ANOBAS+B80_MESBAS)
		
		If 	BK2->(MsSeek(xFilial("BK2")+cChvAnt))
			BK2->(RecLock("BK2",.F.)) 
				BK2->BK2_PARCEL := "N" 
				BK2->BK2_SALDO := B80->B80_VALSAL
			BK2->(MsUnLocK())  
		EndIf
		
		// Deleto o saldo do mes seguinte
		cChave := TrbPar->(B80_CODINT+B80_CODEMP+B80_MATRIC+B80_TIPREG)
		cChave += Iif(Soma1(TrbPar->B80_MESBAS) == "13", Soma1(TrbPar->B80_ANOBAS,4)	, TrbPar->B80_ANOBAS )
		cChave += Iif(Soma1(TrbPar->B80_MESBAS) == "13", "01"							, Soma1(TrbPar->B80_MESBAS,2) )

		If BK2->(MsSeek(xFilial("BK2")+cChave))
			BK2->(RecLock("BK2",.F.)) 
				BK2->(DbDelete())
			BK2->(MsUnLocK())
		EndIf  
		
		// Deleto o valor da parcela
		cChave := TrbPar->(B80_CODINT+B80_CODEMP+B80_MATRIC+B80_TIPREG+B80_ANOBAS+B80_MESBAS)
		If BDH->(MsSeek(xFilial("BDH")+cChave))
			BDH->(RecLock("BDH",.F.)) 
				BDH->BDH_VLRPAR := 0
			BDH->(MsUnLock())
		EndIf
		
		// Deleto o historico
		cChave := TrbPar->(B80_CODINT+B80_CODEMP+B80_MATRIC+B80_TIPREG+B80_ANOBAS+B80_MESBAS)
		If B78->(MsSeek(xFilial("B78")+cChave))
			B78->(RecLock("B78",.F.)) 
				B78->(DbDelete())
			B78->(MsUnLock())
		EndIf 
		
		// Deleto o parcelamento
		B80->(RecLock("B80",.F.)) 
			B80->(DbDelete())
		B80->(MsUnLock())
	EndIf
	
	// Caso so exista um eu deleto o cabecalho do parcelamento
	If !B80->(MsSeek(xFilial("B80")+cCodigo))
		If B79->(MsSeek(xFilial("B79")+cCodigo)) 
			B79->(RecLock("B79",.F.)) 
				B79->(DbDelete())
			B79->(MsUnLock())		
		EndIf
	EndIf
	
TrbPar->(DbSkip())
EndDo

CLOSE QUERY "TrbPar"

RestArea(aAreaBDH)

Return(.T.)

/*/{Protheus.doc} grvPFBDH
Gera o registro de participacao financeira na tabela BDH
@type function
@author plsteam
@since 15.08.2002
@version 1.0
/*/
function grvPFBDH(cMatricUsr, cTipo, cAnoPag, cMesPag, cAliasPri, aErro, cTpPaci)
local nRet      := 0
local cSeq		:= ""
local cAux		:= ""
local cLancF	:= ""
local aRet    	:= {}
local aRetCOV 	:= {}
local aRetTXV 	:= {}
local lNovo 	:= .f.
local lCobPF  	:= .t.
local lCobProPF	:= .f.

default cAnoPag := ""
default cMesPag := ""
default aErro   := {}
default cTpPaci := "1"  // 1= Assitencia 2= Ocupacional

//cTipo "1" Adicao
//      "0" Subtracao
// Gravacao da participacao financeira acumulada...
lCobPF 	:= BD6->BD6_BLOCPA <> "1"

// Proteção Financeira, marca registro zerado porque foi contemplado pela Proteção.
lCobProPF 	:= ( BD6->(fieldPos("BD6_PFORIG")) > 0 .and. BD6->BD6_PFORIG > 0 )

if ! lCobPF
	return
endIf

if ( cTipo == "1" .and. (BD6->BD6_VLRTPF > 0 .or. lCobProPF)) .Or. ( cTipo = "0" )

	// Verifico se eh guia comprada
	if BD6->BD6_GUIACO <> "1"
		
		//co-participacao
		if BD6->BD6_TPPF == "1" 

			// Proteção financeira.
			if (BD6->BD6_VLRTPF == 0 .and. lCobProPF)
				
				//Proteção Financeira: Co-part zerada, so vai preencher o SEQPF do ITEM para controle.
				cLancF := "116"
				grvBDH("BDH_VALOR",cLancF,cTipo,0,cMatricUsr,cAnoPag,cMesPag,cAliasPri,.f.,cTpPaci)
				
			elseIf BD6->BD6_TIPUSR == '1' .and. !existBlock('PLTIPATO') //Fisica

				// Gravacao da participacao financeira
				cLancF := "116"
				grvBDH("BDH_VALOR",cLancF,cTipo,BD6->BD6_VLRPF,cMatricUsr,cAnoPag,cMesPag,cAliasPri,.f.,cTpPaci)
				
			else

				// Apuro os valores e lancamentos coparticipacao
				aRet := PLSTIPOCOP('2')

				if  valType(aRet[1]) == "A"
					aRetCOV := aRet[1]
					aRetTXV := aRet[2]
				else
					aRetCOV := aRet
				endIf

				// Gravacao da participacao financeira
				for nRet := 1 to len(aRetCOV)
				
					//tem que desconsiderar estas posicoes por questoes de compatibilidade com o passado
					if nRet == 2 .or. nRet == 3
						loop
					endIf
					
					if aRetCOV[nRet] > 0
					
						nPos := Ascan(aCpVrInfo, {|x| x[3] == nRet})
						
						if nPos > 0
							cLancF := aCpVrInfo[nPos][2]
							grvBDH(aCpVrInfo[nPos][1],aCpVrInfo[nPos][2],cTipo,aRetCOV[nRet],cMatricUsr,cAnoPag,cMesPag,cAliasPri,.f.,cTpPaci)
						else
							//"Posicao da matriz do PLSTIPOCOP sem campo de referencia no BDH"	
							aadd(aErro, { STR0030,BD6->(' ['+BD6_OPEUSR+'.'+BD6_CODEMP+'.'+BD6_MATRIC+'.'+BD6_TIPREG+'] '+BD6_ANOPAG+'/'+BDH_MESPAG),"","",'0',allTrim( str( BD6->(recno() ) ) ),'09' })
						endIf
						
					endIf
					
				next

				// Gravacao da taxa
				for nRet := 1 to len(aRetTXV)
					
					//tem que desconsiderar estas posicoes por questoes de compatibilidade com o passado
					if nRet == 2 .or. nRet == 3
						loop
					endIf
					
					if aRetTXV[nRet] > 0
						nPos := Ascan(aTpVrInfo, {|x| x[3] == nRet})
						
						//a taxa tem que ficar no mesmo lançamento, do lancamento principal para nao ser necessario criar campo no bd6
						if nPos > 0						
							grvBDH(aTpVrInfo[nPos][1],cLancF,cTipo,aRetTXV[nRet],cMatricUsr,cAnoPag,cMesPag,cAliasPri,.t.,cTpPaci)
						else
							//"Posicao da matriz do PLSTIPOCOP sem campo de referencia no BDH"
							aadd(aErro, { STR0030,BD6->(' ['+BD6_OPEUSR+'.'+BD6_CODEMP+'.'+BD6_MATRIC+'.'+BD6_TIPREG+'] '+BD6_ANOPAG+'/'+BDH_MESPAG),"","",'0',allTrim(str(BD6->(recno()))),'09' })
						endIf
						
					endIf
					
				next
				
			endIf
			
		// Apuro os valores e lancamentos Custo operacional.
		else
		
			// Proteção financeira.
			if (BD6->BD6_VLRTPF == 0 .and. lCobProPF)
		
				//Proteção Financeira: Co-part zerada, so vai preencher o SEQPF do ITEM para controle.
				cLancF := "116"
				grvBDH("BDH_VALOR",cLancF,cTipo,0,cMatricUsr,cAnoPag,cMesPag,cAliasPri,.f.,.t.,cTpPaci)
				
			else
				// Apuro os valores e lancamentos custo operacional
				aRet := PLSTIPOCOP('1')
				
				if  valType(aRet[1]) == "A"
					aRetCOV := aRet[1]
					aRetTXV := aRet[2]
				else
					aRetCOV := aRet
				endIf

				// Gravacao da participacao financeira
				for nRet := 1 to len(aRetCOV)

					if aRetCOV[nRet] > 0

						nPos := Ascan(aCoVrInfo, {|x| x[3] == nRet})

						if nPos > 0
							cLancF := aCoVrInfo[nPos][2]
							grvBDH(aCoVrInfo[nPos][1],aCoVrInfo[nPos][2],cTipo,aRetCOV[nRet],cMatricUsr,cAnoPag,cMesPag,cAliasPri,.f.,cTpPaci)
						else
							//"Posicao da matriz do PLSTIPOCOP sem campo de referencia no BDH"
							aadd(aErro, { STR0030,BD6->(' ['+BD6_OPEUSR+'.'+BD6_CODEMP+'.'+BD6_MATRIC+'.'+BD6_TIPREG+'] '+BD6_ANOPAG+'/'+BDH_MESPAG),"","",'0',allTrim(str(BD6->(recno()))),'09' })
						endIf
						
					endIf
					
				next

				// Gravacao da taxa
				for nRet := 1 to len(aRetTXV)

					if aRetTXV[nRet] > 0

						nPos := Ascan(aToVrInfo, {|x| x[3] == nRet})
						
						//a taxa tem que ficar no mesmo lançamento, do lancamento principal para nao ser necessario criar campo no bd6
						if nPos > 0                     
							grvBDH(aToVrInfo[nPos][1],cLancF,cTipo,aRetTXV[nRet],cMatricUsr,cAnoPag,cMesPag,cAliasPri,.t.,cTpPaci)
						else
							//"Posicao da matriz do PLSTIPOCOP sem campo de referencia no BDH"
							aadd(aErro, { STR0030,BD6->(' ['+BD6_OPEUSR+'.'+BD6_CODEMP+'.'+BD6_MATRIC+'.'+BD6_TIPREG+'] '+BD6_ANOPAG+'/'+BDH_MESPAG),"","",'0',allTrim(str(BD6->(recno()))),'09' })
						endIf
						
					endIf
					
				next

			endIf
			
		endIf

		// Caso nao houve composicao da taxa grava-se a taxa no campo fixo
		if  len(aRetTXV) == 0 .and. !empty(cLancF)
			grvBDH("BDH_VLRTAX",cLancF,cTipo,BD6->BD6_VLRTAD,cMatricUsr,cAnoPag,cMesPag,cAliasPri,.t.,cTpPaci)
		endIf
		
	else
	
		// Paga no Ato
		if BD6->BD6_QUACOB == "1"
		 	
		 	//Co-Participacao
			if BD6->BD6_TPPF == "1" 
				
				grvBDH("BDH_VALCOC","121",cTipo,BD6->BD6_VLRPF,cMatricUsr,cAnoPag,cMesPag,cAliasPri,.f.,cTpPaci)
				grvBDH("BDH_VALCOT","121",cTipo,BD6->BD6_VLRTAD,cMatricUsr,cAnoPag,cMesPag,cAliasPri,.t.,cTpPaci)
				
			// Custo
			else
			 
				grvBDH("BDH_VALCOM","120",cTipo,BD6->BD6_VLRPF,cMatricUsr,cAnoPag,cMesPag,cAliasPri,.f.,cTpPaci)
				grvBDH("BDH_VALCOT","120",cTipo,BD6->BD6_VLRTAD,cMatricUsr,cAnoPag,cMesPag,cAliasPri,.t.,cTpPaci)
				
			endIf
			
		// Paga na proxima fatura
		else 
		
			//Co-Participacao
			if BD6->BD6_TPPF == "1" 
			
				grvBDH("BDH_VALCPF","124",cTipo,BD6->BD6_VLRPF,cMatricUsr,cAnoPag,cMesPag,cAliasPri,.f.,cTpPaci)
				grvBDH("BDH_VALTCF","124",cTipo,BD6->BD6_VLRTAD,cMatricUsr,cAnoPag,cMesPag,cAliasPri,.t.,cTpPaci)

			// Custo
			else 

				grvBDH("BDH_VALCOF","123",cTipo,BD6->BD6_VLRPF,cMatricUsr,cAnoPag,cMesPag,cAliasPri,.f.,cTpPaci)
				grvBDH("BDH_VALTCF","123",cTipo,BD6->BD6_VLRTAD,cMatricUsr,cAnoPag,cMesPag,cAliasPri,.t.,cTpPaci)

			endIf
			
		endIf
		
	endIf
	
endIf

return

/*/{Protheus.doc} grvBDH
BD6 tem que estar posicionado
@type function
@author plsteam
@since 09/11/09
@version 1.0
/*/
function grvBDH(cCampo,cLancF,cTipo,nValor,cMatricUsr,cAnoPag,cMesPag,cAliasPri,lTaxa,cTpPaci)
local cSeq 		:= ""
local lNovo     := .t.
default cTpPaci := "1"

if cPaisLoc <> "BRA"

	BDH->(dbSetOrder(12))
	if !BDH->(msSeek(xFilial("BDH")+cMatricUsr+cAnoPag+cMesPag+cLancF+"1"))
		
		BDH->(dbSetOrder(11)) // Novo indice, pegar o numero
		BDH->(DbSeek(xFilial("BDH")+cMatricUsr+cAnoPag+cMesPag+cLancF+replicate('9',len(BDH->BDH_SEQPF)),.t.)) // Criar novo indice.
		BDH->(dbSkip(-1))
		
		if BDH->(BDH_FILIAL+BDH_CODINT+BDH_CODEMP+BDH_MATRIC+BDH_TIPREG+BDH_ANOFT+BDH_MESFT+BDH_LANCF) == xFilial("BDH")+cMatricUsr+cAnoPag+cMesPag+cLancF
			cSeq := soma1(BDH->BDH_SEQPF)
		else
			cSeq := strZero(1,len(BDH->BDH_SEQPF))
		endIf
		
		lNovo := .t.
		
		BDH->(recLock("BDH",.t.))
			BDH->BDH_FILIAL := xFilial("BDH")
			BDH->BDH_CODINT := Subs(cMatricUsr,atCodOpe[1],atCodOpe[2])
			BDH->BDH_CODEMP := Subs(cMatricUsr,atCodEmp[1],atCodEmp[2])
			BDH->BDH_MATRIC := Subs(cMatricUsr,atMatric[1],atMatric[2])
			BDH->BDH_TIPREG := Subs(cMatricUsr,atTipReg[1],atTipReg[2])
			BDH->BDH_ANOFT  := cAnoPag
			BDH->BDH_MESFT  := cMesPag
			
			if BDH->( fieldPos("BDH_LANCF") ) > 0
				BDH->BDH_LANCF	:= cLancF		// Criar campo.
			endIf
			
			BDH->BDH_VALOR  := 0
			
			if BDH->( fieldPos("BDH_VLCOPA") ) > 0
				BDH->BDH_VLCOPA	:= 0
			endIf
			
			BDH->BDH_OPEFAT := ""
			BDH->BDH_NUMFAT := ""
			BDH->BDH_PREFIX := ""
			BDH->BDH_NUMTIT := ""
			BDH->BDH_PARCEL := ""
			BDH->BDH_TIPTIT := ""
			BDH->BDH_STATUS := "1"
			BDH->BDH_SEQPF  := cSeq
			BDH->BDH_INTERC := BD6->BD6_INTERC
			BDH->BDH_TIPINT := BD6->BD6_TIPINT
			BDH->BDH_OPEORI := BD6->BD6_OPEORI
			
			if BDH->(fieldPos("BDH_EMPORI")) > 0
				BDH->BDH_EMPORI := if(len(allTrim(BD6->BD6_MATANT))==17,SUBS(BD6->BD6_MATANT,5,4),SUBS(BD6->BD6_MATANT,4,4))
			endIf
			
		BDH->( msUnLock() )
		
	else
		cSeq := BDH->BDH_SEQPF
	endIf
	
else

	BDH->(dbSetOrder(1))
	if !BDH->(msSeek(xFilial("BDH")+cMatricUsr+cAnoPag+cMesPag + "1" + cTpPaci))
		
		BDH->(dbSetOrder(3))
		BDH->(DbSeek(xFilial("BDH")+cMatricUsr+cAnoPag+cMesPag+replicate('9',len(BDH->BDH_SEQPF)),.t.)) // Criar novo indice.
		BDH->(dbSkip(-1))
		
		if BDH->(BDH_FILIAL+BDH_CODINT+BDH_CODEMP+BDH_MATRIC+BDH_TIPREG+BDH_ANOFT+BDH_MESFT) == xFilial("BDH")+cMatricUsr+cAnoPag+cMesPag
			cSeq := soma1(BDH->BDH_SEQPF)
		else
			cSeq := strZero(1,len(BDH->BDH_SEQPF))
		endIf
		
		lNovo := .t.
		BDH->(recLock("BDH",.t.))
			BDH->BDH_FILIAL := xFilial("BDH")
			BDH->BDH_CODINT := Subs(cMatricUsr,atCodOpe[1],atCodOpe[2])
			BDH->BDH_CODEMP := Subs(cMatricUsr,atCodEmp[1],atCodEmp[2])
			BDH->BDH_MATRIC := Subs(cMatricUsr,atMatric[1],atMatric[2])
			BDH->BDH_TIPREG := Subs(cMatricUsr,atTipReg[1],atTipReg[2])
			BDH->BDH_ANOFT  := cAnoPag
			BDH->BDH_MESFT  := cMesPag
			BDH->BDH_VALOR  := 0
			BDH->BDH_OPEFAT := ""
			BDH->BDH_NUMFAT := ""
			BDH->BDH_PREFIX := ""
			BDH->BDH_NUMTIT := ""
			BDH->BDH_PARCEL := ""
			BDH->BDH_TIPTIT := ""
			BDH->BDH_STATUS := "1"
			BDH->BDH_SEQPF  := cSeq
			BDH->BDH_INTERC := BD6->BD6_INTERC
			BDH->BDH_TIPINT := BD6->BD6_TIPINT
			BDH->BDH_OPEORI := BD6->BD6_OPEORI
			
			if BDH->(fieldPos("BDH_EMPORI")) > 0
				BDH->BDH_EMPORI := if(len(allTrim(BD6->BD6_MATANT))==17,SUBS(BD6->BD6_MATANT,5,4),SUBS(BD6->BD6_MATANT,4,4))
			endIf
			
			if BDH->(fieldPos("BDH_TIPPAC")) > 0
				BDH->BDH_TIPPAC := cTpPaci
			endIf
			
		BDH->( msUnLock() )
		
	else
		cSeq := BDH->BDH_SEQPF
	endIf
	
endIf

// nao pode ser inclusao e subtracao
if ! ( cTipo == "0" .and. lNovo )

	//adicao
	if cTipo == "1" 
	
		BDH->(recLock("BDH",.f.))
	
			&("BDH->"+cCampo) += nValor
	
			// Alimento o campo de valor para parcelamento bruto
			if 	BDH->( fieldPos("BDH_VLBRPA") ) > 0
				BDH->BDH_VLBRPA	+= nValor
			endIf
	
			// Alimento o campo de valor para parcelamento liquido
			if 	BDH->( fieldPos("BDH_VLCOPA") ) > 0 .and.;
					BR8->(Posicione("BR8",1,xFilial("BR8")+BD6->(BD6_CODPAD+BD6_CODPRO),"BR8_PODPAR")) != "1"
				BDH->BDH_VLCOPA	+= nValor
			endIf
	
			if  !lTaxa
				BDH->BDH_QTDEVE += BD6->BD6_QTDPRO
			endIf
			
		BDH->( msUnLock() )
		
	else
	
		BDH->(recLock("BDH",.f.))

			&("BDH->"+cCampo) -= nValor
		
			// Alimento o campo de valor para parcelamento bruto
			if 	BDH->( fieldPos("BDH_VLBRPA") ) > 0
				BDH->BDH_VLBRPA	-= nValor
			endIf
			
			// Alimento o campo de valor para parcelamento liquido
			if 	BDH->( fieldPos("BDH_VLCOPA") ) > 0 .and.;
					BR8->(Posicione("BR8",1,xFilial("BR8")+BD6->(BD6_CODPAD+BD6_CODPRO),"BR8_PODPAR")) != "1"
				BDH->BDH_VLCOPA -= nValor
			endIf
			
			if  !lTaxa
				BDH->BDH_QTDEVE -= BD6->BD6_QTDPRO
			endIf
			
		BDH->( msUnLock() )
	endIf
endIf

// atualiza o BD6
BD6->(recLock("BD6",.f.))

	BD6->BD6_SEQPF := cSeq
	
	if cPaisLoc <> "BRA"
	
		if !lTaxa .and. BD6->(fieldPos("BD6_LANCF")) > 0
			BD6->BD6_LANCF := cLancF
		endIf
		
	endIf
	
BD6->(msUnLock())

// atualiza o cabecalho
&(cAliasPri+"->(recLock('"+cAliasPri+"',.f.))")

	&(cAliasPri+"->"+cAliasPri+"_SEQPF") := cSeq

	if cPaisLoc <> "BRA"
	
		if !lTaxa .and. (cAliasPri)->(fieldPos((cAliasPri+"_LANCF"))) > 0
			&(cAliasPri+"->"+cAliasPri+"_LANCF") := cLancF
		endIf
	
	endIf
	
&(cAliasPri+"->(msUnLock())")

return

/*/{Protheus.doc} CRIASX1
SX1
@type function
@author plsteam
@since 15.08.2002
@version 1.0
/*/
Static Function CRIASX1(cPerg)

SX1->(DbSetOrder(1))

SX1->(DbSetOrder(1))
If SX1->(MsSeek(cPerg+"12")) .AND. Alltrim(SX1->X1_PICTURE) <> ""
	SX1->(DbGoTop())
	If SX1->(MsSeek(cPerg))
		While !Eof() .and.  SX1->X1_GRUPO == cPerg
		   SX1->(RecLock("SX1",.F.))
		   SX1->(DbDelete())
		   SX1->(MsUnLock())
		   SX1->(DbSkip()) 
		Enddo
	Endif	
Endif   

If ! SX1->(MsSeek(cPerg+"01"))
   SX1->(RecLock("SX1",.T.))
   SX1->X1_GRUPO   := cPerg
   SX1->X1_ORDEM   := "01"
   SX1->X1_PERGUNT := STR0011 // //"Operadora"
   SX1->X1_VARIAVL := "mv_ch1"
   SX1->X1_TIPO    := "C"
   SX1->X1_TAMANHO := 04
   SX1->X1_GSC     := "G"
   SX1->X1_VAR01   := "mv_par01"
   SX1->X1_VALID   := "naoVazio()"
   SX1->(MsUnLock())  
Endif   

SX1->(DbSetOrder(1))
If ! SX1->(MsSeek(cPerg+"02"))
   SX1->(RecLock("SX1",.T.))
   SX1->X1_GRUPO   := cPerg
   SX1->X1_ORDEM   := "02"
   SX1->X1_PERGUNT := STR0012 // //"Grupo Empresa De"
   SX1->X1_VARIAVL := "mv_ch2"
   SX1->X1_TIPO    := "C"
   SX1->X1_TAMANHO := 04
   SX1->X1_GSC     := "G"
   SX1->X1_VAR01   := "mv_par02"
   SX1->(MsUnLock())  
Endif   

SX1->(DbSetOrder(1))
If ! SX1->(MsSeek(cPerg+"03"))
   SX1->(RecLock("SX1",.T.))
   SX1->X1_GRUPO   := cPerg
   SX1->X1_ORDEM   := "033"
   SX1->X1_PERGUNT := STR0013 // //"Grupo Empresa Ate"
   SX1->X1_VARIAVL := "mv_ch3"
   SX1->X1_TIPO    := "C"
   SX1->X1_TAMANHO := 04
   SX1->X1_GSC     := "G"
   SX1->X1_VAR01   := "mv_par03"
   SX1->X1_VALID   := "naoVazio()"
   SX1->(MsUnLock())  
Endif   

SX1->(DbSetOrder(1))
If ! SX1->(MsSeek(cPerg+"04"))
   SX1->(RecLock("SX1",.T.))
   SX1->X1_GRUPO   := cPerg
   SX1->X1_ORDEM   := "04"
   SX1->X1_PERGUNT := STR0015 //"Ano Ref."
   SX1->X1_VARIAVL := "mv_ch4"
   SX1->X1_TIPO    := "C"
   SX1->X1_TAMANHO := 04
   SX1->X1_GSC     := "G"
   SX1->X1_VAR01   := "mv_par04"
   SX1->X1_VALID   := "naoVazio()"
   SX1->(MsUnLock())  
Endif   

SX1->(DbSetOrder(1))
If ! SX1->(MsSeek(cPerg+"05"))
   SX1->(RecLock("SX1",.T.))
   SX1->X1_GRUPO   := cPerg
   SX1->X1_ORDEM   := "05"
   SX1->X1_PERGUNT := STR0017 // //"Mes Ref."
   SX1->X1_VARIAVL := "mv_ch5"
   SX1->X1_TIPO    := "C"
   SX1->X1_TAMANHO := 02
   SX1->X1_GSC     := "G"
   SX1->X1_VAR01   := "mv_par05"
   SX1->X1_VALID   := "naoVazio()"
   SX1->(MsUnLock())  
Endif   

SX1->(DbSetOrder(1))
If ! SX1->(MsSeek(cPerg+"06"))
   SX1->(RecLock("SX1",.T.))
   SX1->X1_GRUPO   := cPerg
   SX1->X1_ORDEM   := "06"
   SX1->X1_PERGUNT := STR0018 // //"Local De"
   SX1->X1_VARIAVL := "mv_ch6"
   SX1->X1_TIPO    := "C"
   SX1->X1_TAMANHO := 04
   SX1->X1_GSC     := "G"
   SX1->X1_VAR01   := "mv_par06"
   SX1->X1_F3      := "BAZ"
   SX1->(MsUnLock())  
Endif

SX1->(DbSetOrder(1))
If ! SX1->(MsSeek(cPerg+"07"))
   SX1->(RecLock("SX1",.T.))
   SX1->X1_GRUPO   := cPerg
   SX1->X1_ORDEM   := "07"
   SX1->X1_PERGUNT := STR0019 // //"Local Ate"
   SX1->X1_VARIAVL := "mv_ch7"
   SX1->X1_TIPO    := "C"
   SX1->X1_TAMANHO := 04
   SX1->X1_GSC     := "G"
   SX1->X1_VAR01   := "mv_par07"
   SX1->X1_F3      := "BAZ"
   SX1->X1_VALID   := "naoVazio()"
   SX1->(MsUnLock())  
Endif

SX1->(DbSetOrder(1))
If ! SX1->(MsSeek(cPerg+"08"))
   SX1->(RecLock("SX1",.T.))
   SX1->X1_GRUPO   := cPerg
   SX1->X1_ORDEM   := "08"
   SX1->X1_PERGUNT := STR0020 // //"Exceto Tipo Prestador"
   SX1->X1_VARIAVL := "mv_ch8"
   SX1->X1_TIPO    := "C"
   SX1->X1_TAMANHO := 30
   SX1->X1_GSC     := "G"
   SX1->X1_VAR01   := "mv_par08"
   SX1->X1_F3      := "BZG"
   SX1->(MsUnLock())  
Endif                          

SX1->(DbSetOrder(1))
If ! SX1->(MsSeek(cPerg+"09"))
   SX1->(RecLock("SX1",.T.))
   SX1->X1_GRUPO   := cPerg
   SX1->X1_ORDEM   := "09"
   SX1->X1_PERGUNT := STR0021 // //"Dt. Proc. Ate"
   SX1->X1_VARIAVL := "mv_ch9"
   SX1->X1_TIPO    := "D"
   SX1->X1_TAMANHO := 8
   SX1->X1_GSC     := "G"
   SX1->X1_VAR01   := "mv_par09"
   SX1->(MsUnLock())  
Endif

SX1->(DbSetOrder(1))
If ! SX1->(MsSeek(cPerg+"10"))
   SX1->(RecLock("SX1",.T.))
   SX1->X1_GRUPO   := cPerg
   SX1->X1_ORDEM   := "10"
   SX1->X1_PERGUNT := STR0022 // //"Matricula De"
   SX1->X1_VARIAVL := "mv_cha"
   SX1->X1_TIPO    := "C"
   SX1->X1_TAMANHO := 06
   SX1->X1_GSC     := "G"
   SX1->X1_VAR01   := "mv_par10"
   SX1->(MsUnLock())  
Endif   

SX1->(DbSetOrder(1))
If ! SX1->(MsSeek(cPerg+"11"))
   SX1->(RecLock("SX1",.T.))
   SX1->X1_GRUPO   := cPerg
   SX1->X1_ORDEM   := "11"
   SX1->X1_PERGUNT := STR0023 // //"Matricula Ate"
   SX1->X1_VARIAVL := "mv_chb"
   SX1->X1_TIPO    := "C"
   SX1->X1_TAMANHO := 06
   SX1->X1_GSC     := "G"
   SX1->X1_VAR01   := "mv_par11"
   SX1->X1_VALID   := "naoVazio()"
   SX1->(MsUnLock())  
Endif   

SX1->(DbSetOrder(1))
If ! SX1->(MsSeek(cPerg+"12")) .Or. SX1->X1_TAMANHO <> 17
   SX1->(RecLock("SX1",.T.))
   SX1->X1_GRUPO   := cPerg
   SX1->X1_ORDEM   := "12"
   SX1->X1_PERGUNT := STR0024 // //"Valor Maximo a Consolidar"
   SX1->X1_VARIAVL := "mv_chc"
   SX1->X1_TIPO    := "N"
   SX1->X1_TAMANHO := 17
   SX1->X1_DECIMAL := 2
   SX1->X1_GSC     := "G"
   SX1->X1_VAR01   := "mv_par12"
   SX1->(MsUnLock())  
Endif   

SX1->(DbSetOrder(1))
If ! SX1->(MsSeek(cPerg+"13"))
   SX1->(RecLock("SX1",.T.))
   SX1->X1_GRUPO   := cPerg
   SX1->X1_ORDEM   := "13"
   SX1->X1_PERGUNT := STR0025 // //"Contrato De"
   SX1->X1_VARIAVL := "mv_chd"
   SX1->X1_TIPO    := "C"
   SX1->X1_TAMANHO := 12
   SX1->X1_GSC     := "G"
   SX1->X1_VAR01   := "mv_par13"
   SX1->X1_CNT01   := "" 
   SX1->X1_F3      := "B7BPLS" 
   SX1->(MsUnLock())  
Endif   

SX1->(DbSetOrder(1))
If ! SX1->(MsSeek(cPerg+"14"))
   SX1->(RecLock("SX1",.T.))
   SX1->X1_GRUPO   := cPerg
   SX1->X1_ORDEM   := "14"
   SX1->X1_PERGUNT := STR0026 // //"Contrato Ate"
   SX1->X1_VARIAVL := "mv_che"
   SX1->X1_TIPO    := "C"
   SX1->X1_TAMANHO := 12
   SX1->X1_GSC     := "G"
   SX1->X1_VAR01   := "mv_par14"
   SX1->X1_CNT01   := "ZZZZZZZZZZZZ"
   SX1->X1_F3      := "B7BPLS"
   SX1->X1_VALID   := "naoVazio()"
   SX1->(MsUnLock())  
Endif   

SX1->(DbSetOrder(1))
If ! SX1->(MsSeek(cPerg+"15"))
   SX1->(RecLock("SX1",.T.))
   SX1->X1_GRUPO   := cPerg
   SX1->X1_ORDEM   := "15"
   SX1->X1_PERGUNT := STR0027 // //"Subcontrato De"
   SX1->X1_VARIAVL := "mv_chf"
   SX1->X1_TIPO    := "C"
   SX1->X1_TAMANHO := 9
   SX1->X1_GSC     := "G"
   SX1->X1_VAR01   := "mv_par15"    
   SX1->X1_CNT01   := ""      
   SX1->X1_F3      := "B7CPLS"
   SX1->(MsUnLock())  
Endif   

SX1->(DbSetOrder(1))
If ! SX1->(MsSeek(cPerg+"16"))
   SX1->(RecLock("SX1",.T.))
   SX1->X1_GRUPO   := cPerg
   SX1->X1_ORDEM   := "16"
   SX1->X1_PERGUNT := STR0028 // //"Subcontrato Ate"
   SX1->X1_VARIAVL := "mv_chg"
   SX1->X1_TIPO    := "C"
   SX1->X1_TAMANHO := 9
   SX1->X1_GSC     := "G"
   SX1->X1_VAR01   := "mv_par16"
   SX1->X1_CNT01   := "ZZZZZZZZZ"
   SX1->X1_F3      := "B7CPLS"
   SX1->X1_VALID   := "naoVazio()"
   SX1->(MsUnLock())  
Endif                  

SX1->(DbSetOrder(1))     
If !SX1->(DbSeek(cPerg+"17"))
   SX1->(RecLock("SX1",.T.))
   SX1->X1_GRUPO   := cPerg
   SX1->X1_ORDEM   := "17"
   SX1->X1_PERGUNT := STR0029 // //"Retroativo"    (150 dias)
   SX1->X1_VARIAVL := "mv_chh"
   SX1->X1_TIPO    := "N"
   SX1->X1_TAMANHO := 1
   SX1->X1_GSC     := "C"
   SX1->X1_VAR01   := "mv_par17"
   SX1->X1_DEF01   := "Todos"
   SX1->X1_DEF02   := "Nao"
   SX1->X1_DEF03   := "Sim" 
   SX1->(MsUnLock())  
Endif   

Return

