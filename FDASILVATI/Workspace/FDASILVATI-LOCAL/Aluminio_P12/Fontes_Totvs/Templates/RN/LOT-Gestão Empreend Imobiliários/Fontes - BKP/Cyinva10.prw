

#Include "rwmake.ch"
#include "TOPCONN.CH"

/*                         
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫Programa  ≥CYINVA10  ∫Autor  ≥Mauricio/Ricardo    ∫ Data ≥  14/04/03   ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Desc.     ≥Correcao monetaria dos valores da venda                     ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Uso       ≥ Template de Gest„o de Empreendimentos Imobili·rios         ∫±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/

Template Function CYINVA10()

Local _oDlg
Local _lProcessado := .F.	
Local _cUltCorr    := GetMV("MV_CYULTCM")
Local _cMes        := Left(_cUltCorr,2)
Local _cAno        := Substr(_cUltCorr,3,4)
Local _cContDe     := Space(6)
Local _cContAte    := "ZZZZZZ"

ChkTemplate("LOT")

Private _dCorrecao, _nValorResi := 0, _dDtResid
Private _nVlrReaj       := 0, _nIndice := 0
Private _nSaldo         := 0, _nSaldoP := 0, _nSaldoJ := 0
Private _nSaldo2        := 0
Private _dVenctoResi    := ctod("")
Private	_nPrincipal     := 0, _nPrice	:= 0, _nFatorP := 0, _nFatorJ 	:= 0
Private _nTOTAL         := 0 // Variavel auxiliar para desdobramento do CMP e CMJ

@ 001,001 TO 165,300 DIALOG _oDlg TITLE "Parametros para Correcao Monetaria"
@ 002,002 TO 080,149
@ 012,015 Say "Informe os dados para a correÁ„o monet·ria."
@ 029,010 Say "Mes"
@ 029,045 Get _cMes Picture "@!" Valid _cMes >= "01" .and. _cMes <= "12"
@ 029,080 Say "Ano"
@ 029,115 Get _cAno Picture "@!" Valid !Empty(_cAno)
@ 047,010 Say "Do Contrato"
@ 047,045 Get _cContDe  Picture "@!" F3 "LEB"
@ 047,080 Say "AtÇ Contrato"
@ 047,115 Get _cContAte Picture "@!" VALID !Empty(_cContAte) F3 "LEB"
@ 064,082 BmpButton Type 01 Action {Processa({|| ProcCorr(_cMes,_cAno,_cContDe,_cContAte) },"Processando a Correcao Monetaria"),Close(_oDlg)}
@ 064,117 BmpButton Type 02 Action Close(_oDlg)
ACTIVATE DIALOG _oDlg CENTER

Return NIL

/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
PROCESSA A CORRECAO MONETARIA DAS PARCELAS                 
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ*/
Static Function ProcCorr(_cMes,_cAno,_cContDe,_cContAte)

Local _lFlagParcResid := .T.
Local _cQry, _cContrato, _cProposta, _cConj, _cPrefixo //_DtVctoRes, _MesAnoAnt
Local _lParcRes 	:= .T.
Local _cVenctoReal 	:= space(6)
Local lResiduo		:= .T.

Private _cUltIndice    
Private _nResMes    := 0, _nResMesP    := 0, _nResMesJ    	:= 0
Private _nResAtr 	:= 0, _nResAtrP 	:= 0, _nResAtrJ 	:= 0
Private _nResCM   	:= 0, _nResCMP   	:= 0, _nResCMJ   	:= 0

Private _lCMRESTOTA	:= .T.	// Controla a CM sobre o Restota do Conjunto sem parcelas em aberto que nao geraram parcelas no financeiro de residuo
Private _lAtuDtCorr	:= .T.	// Controla a atualizacao da data de correcao

_dCorrecao := StoD(_cAno+_cMes+"01")  // Data da correcao. 1 dia do mes/ano escolhido

ProcRegua(1000)

IncProc("Verificando Contratos...")
	
// SELECIONA O CONTRATO, CONJUNTO, PARCELAS DO CONTRATO E PARCELAS DO FINANCEIRO.
_cQry := "SELECT LEB_PROPOS,LEB_CONTRA,"
_cQry += "LF8_DTCORR,LF8_INDICE,LF8_RESIDU,LF8_PRICE,LF8_SEQ,LF8_TIPO,LF8_DTRESI,"
_cQry += "LF7_PARCEL,LF7_VALOR,LF7_VENCTO,LF7_STATUS,LF7_ORIGEM,"
_cQry += "E1_NUM,E1_SALDO,E1_PARCELA,E1_PREFIXO,E1_TIPO,E1_CYPART,E1_VALOR,E1_CYPRICE"
_cQry += " FROM "+RetSqlName("LEB")+" Z5,"+RetSqlName("LF8")+" Z8,"+RetSqlName("LF7")+" Z7,"+RetSqlName("SE1")+" E1"
_cQry += " WHERE Z5.LEB_FILIAL = '"+xFilial("LEB")+"'"
_cQry += " AND Z5.LEB_CONTRA BETWEEN '"+_cContDe+"' AND '"+_cContAte+"'"  // Contratos a considerar
_cQry += " AND Z5.LEB_STATUS = '3'"
_cQry += " AND Z5.D_E_L_E_T_ <> '*'"
_cQry += " AND Z8.LF8_FILIAL = '"+xFilial("LF8")+"'"
_cQry += " AND Z8.LF8_PROPOS = Z5.LEB_PROPOS"
_cQry += " AND Z8.LF8_DTCORR < '"+DtoS(_dCorrecao)+"'" 
_cQry += " AND Z8.LF8_INDICE <> '"+SPACE(06)+"'"  
_cQry += " AND Z8.D_E_L_E_T_ <> '*'"
_cQry += " AND Z7.LF7_FILIAL = '"+xFilial("LF7")+"'"
_cQry += " AND Z7.LF7_PROPOS = Z5.LEB_PROPOS"
_cQry += " AND SUBSTRING(Z7.LF7_CNDPAG,1,2) = Z8.LF8_SEQ"
_cQry += " AND SUBSTRING(Z7.LF7_CNDPAG,3,2) = Z8.LF8_TIPO"
_cQry += " AND Z7.D_E_L_E_T_ <> '*'"
_cQry += " AND E1.E1_MSFIL = '"+xFilial("LEB")+"'"
_cQry += " AND E1.E1_PREFIXO = Z7.LF7_PREFIX"
_cQry += " AND E1.E1_NUM = Z5.LEB_CONTRA"
_cQry += " AND E1.E1_PARCELA = Z7.LF7_PARCEL"
_cQry += " AND E1.D_E_L_E_T_ <> '*'"
_cQry += " ORDER BY Z5.LEB_CONTRA,Z8.LF8_SEQ, E1.E1_PARCELA"   //Contrato+sequencia de parcelas+no. da parcela

_cQry := ChangeQuery(_cQry)
dbUseArea(.T., "TOPCONN", TCGENQRY(,,_cQry), "TRB", .F., .T.)
TRB->(DbGoTop())

_cContrato   := TRB->LEB_CONTRA
_cProposta   := TRB->LEB_PROPOS
_cConj       := TRB->LF8_SEQ
_lProcessado := .F.	
_cPrefixo    := TRB->E1_PREFIXO
lResiduo     := (TRB->LF8_RESIDU == "S")

_lFlagParcResid := ChkDtResid(_cMes,_cAno)

While !TRB->(Eof())                                                         
    _lProcessado := .T.
	IncProc("Contrato "+TRB->LEB_CONTRA+"       Parcela "+TRB->LF7_PARCEL)

	// CACULA A DATA DE ACORDO COM O INDICE
	AAD->(DbSetOrder(1))
	If AAD->(DbSeek(xFilial("AAD")+TRB->LF8_INDICE))
		_cUltIndice := StoD(_cAno+_cMes+"01") + Val(AAD->AAD_CYDIAS)
	Else
		MsgAlert("O Indice do contrato "+TRB->LEB_CONTRA+" ("+Alltrim(TRB->LF8_INDICE)+" nao cadastrado. Verifique.")
		Exit
	EndIf
	
	// TABELA DE INDICES DE CORRECAO
	AAE->(DbSetOrder(1))
	If AAE->(DbSeek(xFilial("AAE")+TRB->LF8_INDICE+DtoS(_cUltIndice)))
		_nIndice := AAE->AAE_INDICE * Iif(AAE->AAE_SINAL == "2", -1, 1)
	Else
		MsgAlert("O Indice do contrato "+TRB->LEB_CONTRA+" ("+Alltrim(TRB->LF8_INDICE)+" de "+Dtoc(_cUltIndice)+") nao cadastrado. Verifique.")
		Exit
	Endif
	
	// CALCULO DO FATOR DA CM PRINCIPAL E CM JUROS
	_nPrincipal := 0
    _nPrice		:= 0
    _nFatorP 	:= 0
    _nFatorJ 	:= 0
    
	_nPrincipal := 	(TRB->E1_VALOR - TRB->E1_CYPRICE)
    _nPrice		:=	TRB->E1_CYPRICE

    _nFatorP 	:= Round(_nPrincipal / TRB->E1_VALOR,15) 	// Fator do Principal
    _nFatorJ 	:= Round(_nPrice / TRB->E1_VALOR,15)  	// Fator do Price
	
	_nFatorT := _nFatorP + _nFatorJ

	//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
	//≥NAO GERA RESIDUO - Corrige diretamente na parcela ≥
	//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
	If !lResiduo
                
    	// PARCELA EM ABERTO 
		If TRB->E1_SALDO > 0
	
			// CM DAS PARCELA EM ABERTO NO SE1       
			// SOMA DO CAMPO ACRESCIMO DO VALOR DA CM ACUMULADO   
			DbSelectArea("SE1")
			DbSetOrder(1)
			If DbSeek(xFilial("SE1")+TRB->E1_PREFIXO+TRB->E1_NUM+TRB->E1_PARCELA)
			
				// GRAVA HISTORICO DE CM POR PARCELA
				GravaHistCM(TRB->LF8_RESIDU,"N","A") 
			
				RecLock("SE1",.F.)

				_nTOTAL := Round((SE1->E1_SALDO+SE1->E1_CYCMFP+SE1->E1_CYCMFJ+SE1->E1_CYCMP+SE1->E1_CYCMJ)*(_nIndice/100),2)
				SE1->E1_ACRESC	+= _nTOTAL
				SE1->E1_SDACRES	+= _nTOTAL
				SE1->E1_CYCMP	+= Round(_nTOTAL *_nFatorP,2)
				SE1->E1_CYCMJ	+= _nTOTAL - Round(_nTOTAL *_nFatorP,2)

				SE1->E1_CYDTCOR := _cUltIndice

				SE1->(MsunLock())
			
				AtualDtCorr()
			EndIf
			
		Endif

	//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
	//≥ Acumula residuo para geracao da parcela residual ≥
	//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
	Else  
		DbSelectArea("SE1")
		DbSetOrder(1)
		If DbSeek(xFilial("SE1")+TRB->E1_PREFIXO+TRB->E1_NUM+TRB->E1_PARCELA)

			// BUSCA O VENCTO DA ULTIMA PARCELA DO CONJUNTO
			_cQry := "SELECT MAX(LF7_VENCTO) VENCTO"
			_cQry += " FROM "+RetSqlName("LF7")+" Z7"
			_cQry += " WHERE Z7.LF7_PROPOS = '"+TRB->LEB_PROPOS+"'"
			_cQry += " AND Z7.D_E_L_E_T_ <> '*' AND Z7.LF7_FILIAL = '"+xFilial("LF7")+"'"

			_cQry := ChangeQuery(_cQry)
			dbUseArea(.T., "TOPCONN", TCGENQRY(,,_cQry), "TRB6", .F., .T.)
			TRB6->(DbGoTop())
			_dUltParcVencto := VENCTO
			TRB6->(DbCloseArea())

			// TRATAMENTO DE PARCELAS ORIUNDAS DE RESIDUO
			If TRB->LF7_ORIGEM = "R"
		    	
		    	// PARCELA EM ABERTO 
				If SE1->E1_SALDO > 0
					GravaHistCM(TRB->LF8_RESIDU,"M","A") // Historico da correcao por parcela
							
					RecLock("SE1",.F.)
					SE1->E1_ACRESC	+= Round((SE1->E1_SALDO+SE1->E1_CYCMFP+SE1->E1_CYCMFJ+SE1->E1_CYCMP+SE1->E1_CYCMJ)*(_nIndice/100),2)	
					SE1->E1_SDACRES	+= Round((SE1->E1_SALDO+SE1->E1_CYCMFP+SE1->E1_CYCMFJ+SE1->E1_CYCMP+SE1->E1_CYCMJ)*(_nIndice/100),2)	

					_nTOTAL := Round((SE1->E1_SALDO+SE1->E1_CYCMFP+SE1->E1_CYCMFJ+SE1->E1_CYCMP+SE1->E1_CYCMJ)*(_nIndice/100),2)	
					SE1->E1_CYCMP	+= Round(_nTOTAL *_nFatorP,2)	
					SE1->E1_CYCMJ	+= _nTOTAL - Round(_nTOTAL *_nFatorP,2)	
					
					SE1->E1_CYDTCOR	:= _cUltIndice
					SE1->(MsunLock())
				EndIf            

		  		AtualDtCorr()  

			// TRATAMENTO DE PARCELAS NAO ORIUNDAS DE RESIDUO			
			Else

				// DATA DA CM MENOR QUE A DATA DA ULTIMA PARCELA DO CONTRATO
				// NESSE CASO TRATA RESIDUO
				If (_cAno+_cMes) <= Substr(_dUltParcVencto,1,6) 
			        
			    	// PARCELA EM ABERTO 
					If SE1->E1_SALDO > 0
					
						// PARCELA EM ATRASO                       
						If Substr(Dtos(SE1->E1_VENCREA),1,6) < (_cAno+_cMes)
					
							LF8->(DbSetOrder(1))  
							If LF8->(DbSeek(xFilial("LF8")+TRB->LEB_PROPOS+TRB->LF8_SEQ))

		   		   				// GRAVA HISTORICO DA CM POR PARCELA					
								GravaHistCM(TRB->LF8_RESIDU,"N","A") 
		
								_nResMes  	:=	Round((SE1->E1_SALDO+SE1->E1_CYCMFP+SE1->E1_CYCMFJ+SE1->E1_CYCMP+SE1->E1_CYCMJ)*(_nIndice/100),2)
						   		_nTOTAL     := _nResMes
						   		_nResMesP 	:= Round(_nTOTAL *_nFatorP,2)
						   		_nResMesJ 	:= _nTOTAL - Round(_nTOTAL *_nFatorP,2)               	             	
               	        	                   
               	             	
               	             	_nSaldo   	:= Round(SE1->E1_CYCMP+SE1->E1_CYCMJ+_nResMes,2)                       
               	  				_nTOTAL     := _nSaldo
						   		_nSaldoP 	:= Round(_nResMesP + SE1->E1_CYCMP,2)
						   		_nSaldoJ 	:= _nTOTAL - Round(_nResMesP + SE1->E1_CYCMP,2)
						   		
						   		               	             	
								_nResCM 	:= Round((LF8->LF8_RESTOT * (_nIndice/100)),2)
               	  				_nTOTAL     := _nResCM
						   		_nResCMP 	:= Round((LF8->LF8_RESTTP * (_nIndice/100)),2)
						   		_nResCMJ 	:= _nTOTAL - Round((LF8->LF8_RESTTP*(_nIndice/100)),2)
						
								_lCMRESTOTA := .F.
						   		
								_nResAtr  += _nSaldo
						   		_nTOTAL   := _nSaldo
						   		_nResAtrP += _nResMesP + SE1->E1_CYCMP
						   		_nResAtrJ += _nTOTAL - (_nResMesP + SE1->E1_CYCMP)
		
               	  				RecLock("LF8",.F.)
								LF8->LF8_RESACU	:= Round((LF8->LF8_RESTOT + _nResAtr  + _nResCM),2)
								LF8->LF8_RESACP	:= Round((LF8->LF8_RESTTP + _nResAtrP + _nResCMP),2)
								LF8->LF8_RESACJ	:= Round((LF8->LF8_RESTTJ + _nResAtrJ + _nResCMJ),2)
								LF8->LF8_PARBAS	:= SE1->E1_PARCELA
								LF8->(MsunLock())		

								RecLock("SE1",.F.)
								SE1->E1_CYCMP  	:= 0
								SE1->E1_CYCMJ  	:= 0
								SE1->E1_CYDTCOR	:= _cUltIndice
								SE1->(MsunLock())                        

								AtualDtCorr()
							
								// GRAVA MOVIMENTO DE RESIDUO     
//								T_MovResiduo(_nResMes,_nResMesP,_nResMesJ, (LF8->LF8_RESTOT+_nResAtr),(LF8->LF8_RESTTP+_nResAtrP),(LF8->LF8_RESTTJ+_nResAtrJ), 0,0,0, SE1->E1_NUM, SE1->E1_PARCELA, _dCorrecao, LF8->LF8_TIPO, LF8->LF8_INDICE, _nIndice, LF8->LF8_SEQ)
								T_MovResiduo(_nSaldo,_nSaldoP,_nSaldoJ, (LF8->LF8_RESTOT+_nResAtr),(LF8->LF8_RESTTP+_nResAtrP),(LF8->LF8_RESTTJ+_nResAtrJ), 0,0,0, SE1->E1_NUM, SE1->E1_PARCELA, _dCorrecao, LF8->LF8_TIPO, LF8->LF8_INDICE, _nIndice, LF8->LF8_SEQ)
							Endif
						Endif
				
						// PARCELA DO MES         
						If Substr(Dtos(SE1->E1_VENCREA),1,6) = (_cAno+_cMes)
           	
							// GRAVA HISTORICO DA CM DA PARCELA 						
							GravaHistCM(TRB->LF8_RESIDU,"M","A") 

			   				// ACUMULA O RESIDUO DO MES POR CONJUNTO						
							LF8->(DbSetOrder(1))  
							If LF8->(DbSeek(xFilial("LF8")+TRB->LEB_PROPOS+TRB->LF8_SEQ))

								_nResMes  	:= Round((SE1->E1_SALDO+SE1->E1_CYCMFP+SE1->E1_CYCMFJ+SE1->E1_CYCMP+SE1->E1_CYCMJ)*(_nIndice/100),2)
						   		_nTOTAL     := _nResMes
						   		_nResMesP 	:= Round(_nTOTAL *_nFatorP,2)
						   		_nResMesJ 	:= _nTOTAL - Round(_nTOTAL *_nFatorP,2)               	             	
               	  				
               	             	
               	             	_nSaldo   	:= Round(SE1->E1_CYCMP+SE1->E1_CYCMJ+_nResMes,2)                       
               	  				_nTOTAL     := _nSaldo
						   		_nSaldoP 	:= Round(_nResMesP + SE1->E1_CYCMP,2)
						   		_nSaldoJ 	:= _nTOTAL - Round(_nResMesP + SE1->E1_CYCMP,2)
						   		
						   		               	             	
								_nResCM 	:= Round((LF8->LF8_RESTOT*(_nIndice/100)),2)
               	  				_nTOTAL     := _nResCM
						   		_nResCMP 	:= Round((LF8->LF8_RESTTP*(_nIndice/100)),2)
						   		_nResCMJ 	:= _nTOTAL - Round((LF8->LF8_RESTTP*(_nIndice/100)),2)
						   		
								_lCMRESTOTA := .F.
						   		
               	  				RecLock("LF8",.F.)
								LF8->LF8_RESACU	:= Round((_nSaldo  + LF8->LF8_RESTOT  + _nResAtr  + _nResCM ),2)
								LF8->LF8_RESACP	:= Round((_nSaldoP + LF8->LF8_RESTTP  + _nResAtrP + _nResCMP),2)
								LF8->LF8_RESACJ	:= Round((_nSaldoJ + LF8->LF8_RESTTJ  + _nResAtrJ + _nResCMJ),2)
								LF8->LF8_PARBAS	:= SE1->E1_PARCELA
								LF8->(MsunLock())
							
								RecLock("SE1",.F.)
								SE1->E1_CYCMP := 0 	
								SE1->E1_CYCMJ := 0
								SE1->E1_CYDTCOR := _cUltIndice
								SE1->(MsunLock())

						  		AtualDtCorr()
												
								// GRAVA MOVIMENTO DE RESIDUO    
								T_MovResiduo(_nSaldo,_nSaldoP,_nSaldoJ,LF8->LF8_RESACU,LF8->LF8_RESACP,LF8->LF8_RESACJ,0,0,0,	SE1->E1_NUM, SE1->E1_PARCELA,_dCorrecao,LF8->LF8_TIPO, LF8->LF8_INDICE, _nIndice, LF8->LF8_SEQ)
							Endif                         
						
						// PARCELA NAO DO MES             
						Else	
							If Substr(Dtos(SE1->E1_VENCREA),1,6) > (_cAno+_cMes)
								GravaHistCM(TRB->LF8_RESIDU,"M","A") // Historico da correcao por parcela

								RecLock("SE1",.F.)                                                                                                     
								_nTOTAL := Round((SE1->E1_SALDO+SE1->E1_CYCMFP+SE1->E1_CYCMFJ+SE1->E1_CYCMP+SE1->E1_CYCMJ)*(_nIndice/100),2)
								SE1->E1_CYCMP	+= Round(_nTOTAL *_nFatorP,2)
								SE1->E1_CYCMJ	+= _nTOTAL - Round(_nTOTAL *_nFatorP,2)
								SE1->E1_CYDTCOR	:= _cUltIndice
								SE1->(MsunLock())

								_nSaldo2 := (SE1->E1_CYCMP+SE1->E1_CYCMJ)

								AtualDtCorr()	
							
							Endif
				  		
						Endif
					Else
				  		AtualDtCorr()					
					EndIf

		   		// DATA DA CM MAIOR QUE A DATA DA ULTIMA PARCELA DO CONTRATO
				// NESSE CASO NAO TRATA RESIDUO, SOMENTE ACUMULA A CM NA PARCELA
				Else
					// PARCELA EM ABERTO 
					If SE1->E1_SALDO > 0
						// HISTORICO DA CM POR PARCELA 
						GravaHistCM(TRB->LF8_RESIDU,"M","E") 
				      
				   		RecLock("SE1",.F.)
				   		
				   		_nTOTAL := Round((SE1->E1_SALDO+SE1->E1_CYCMP+SE1->E1_CYCMJ)*(_nIndice/100),2)
				   		SE1->E1_CYCMP += Round(_nTOTAL *_nFatorP,2)
				   		SE1->E1_CYCMJ += _nTOTAL - Round(_nTOTAL *_nFatorP,2)

						SE1->E1_CYDTCOR	:= _cUltIndice
						SE1->(MsunLock())
					
			  		Else
						CMRestota(TRB->LEB_PROPOS,TRB->LF8_SEQ,SE1->E1_PREFIXO,SE1->E1_NUM)
			  		EndIf

		  			AtualDtCorr()

				EndIf
				
				// VERIFICA A NCESSIDADE DE CRIAR A PARCELA DE RESIDUO
    			If _lFlagParcResid 
        			_cVenctoReal := Substr(Dtos(SE1->E1_VENCREA),1,6)
        		Else                    	
					_cVenctoReal := (_cAno+_cMes)
				EndIf
					
    			If Substr(TRB->LF8_DTRESI,1,6) <= (_cAno+_cMes) .AND. _lParcRes .AND.;
					_cVenctoReal >= (_cAno+_cMes)
					    
					GravaLF8(TRB->LEB_PROPOS,TRB->LF8_SEQ)					
					_dDtResid := TRB->LF8_DTRESI
					
					// VERIFICA A NECESSIDADE DE CORRIGIR O SALDO DE RESIDUO DO CONJUNTO
					_cQry := "SELECT LF8_RESTOT, LF8_RESTTP, LF8_RESTTJ, LF8_DTCORR, LF8_SEQ,"
					_cQry += " LF8_TIPO, LF8_DTRESI, LF8_INDICE"
					_cQry += " FROM "+RetSqlName("LF8")+" Z8"
					_cQry += " WHERE Z8.D_E_L_E_T_ <> '*' AND Z8.LF8_FILIAL = '"+xFilial("LF8")+"'"
					_cQry += " AND Z8.LF8_PROPOS = '"+_cProposta+"'"
					_cQry += " AND Z8.LF8_SEQ = '"+TRB->LF8_SEQ+"'"
					_cQry += " AND Z8.LF8_TIPO = '"+TRB->LF8_TIPO+"'"					   
					_cQry += " AND Z8.LF8_RESTOT <> 0"
					_cQry += " AND Z8.LF8_RESIDU = 'S'"
					_cQry += " ORDER BY Z8.LF8_SEQ"   //Contrato+sequencia de parcelas+no. da parcela
					
					_cQry := ChangeQuery(_cQry)
					DbUseArea(.T., "TOPCONN", TCGENQRY(,,_cQry), "TRB7", .F., .T.)
					TRB7->(DbGoTop())

					While !TRB7->(Eof())                                                         
						_cQry := "SELECT LFG_CORRME"
						_cQry += " FROM "+RetSqlName("LFG")+" ZG"
						_cQry += " WHERE ZG.D_E_L_E_T_ <> '*' AND ZG.LFG_FILIAL = '"+xFilial("LFG")+"'"
						_cQry += " AND ZG.LFG_CONTRA = '"+_cContrato+"'"
						_cQry += " AND ZG.LFG_BASECO = '"+TRB7->LF8_DTCORR+"'"
						_cQry += " AND ZG.LFG_SEQ = '"+TRB7->LF8_SEQ+"'"
						_cQry += " AND ZG.LFG_TIPO = '"+TRB7->LF8_TIPO+"'"
					
						_cQry := ChangeQuery(_cQry)
						dbUseArea(.T., "TOPCONN", TCGENQRY(,,_cQry), "TRB8", .F., .T.)
						TRB8->(DbGoTop())
						if TRB8->(Eof())                                                         			
							_nResCM 	:= Round((TRB7->LF8_RESTOT*(_nIndice/100)),2)
               	  			_nTOTAL     := _nResCM
							_nResCMP 	:= Round((TRB7->LF8_RESTTP*(_nIndice/100)),2)
							_nResCMJ 	:= _nTOTAL - Round((TRB7->LF8_RESTTP*(_nIndice/100)),2)

							_cQry := "UPDATE " + RetSQLName("LF8")+" Z8"
							_cQry += " SET Z8.LF8_RESACU = Z8.LF8_RESACU + " + STR(_nResCM) + ","
							_cQry += " Z8.LF8_RESACP = Z8.LF8_RESACP + " + STR(_nResCMP) + ","
							_cQry += " Z8.LF8_RESACJ = Z8.LF8_RESACJ + " + STR(_nResCMJ) + ","							
							_cQry += " Z8.LF8_RESTOT = Z8.LF8_RESTOT + " + STR(_nResCM) + ","
							_cQry += " Z8.LF8_RESTTP = Z8.LF8_RESTTP + " + STR(_nResCMP) + ","
							_cQry += " Z8.LF8_RESTTJ = Z8.LF8_RESTTJ + " + STR(_nResCMJ)														
							_cQry += " WHERE Z8.D_E_L_E_T_ <> '*' AND Z8.LF8_FILIAL = '"+xFilial("LF8")+"'"   		
							_cQry += " AND Z8.LF8_PROPOS = '"+_cProposta+"'"
							_cQry += " AND Z8.LF8_SEQ = '"+TRB7->LF8_SEQ+"'"
							_cQry += " AND Z8.LF8_TIPO = '"+TRB7->LF8_TIPO+"'"
							_cQry += " AND Z8.LF8_RESTOT <> 0"
							_cQry += " AND Z8.LF8_RESIDU = 'S'"
							
							_cQry := ChangeQuery(_cQry)
							_nStatus := TCSQLEXEC(_cQry)
            
							if _nStatus = 0
								TCSqlExec(ChangeQuery("commit"))
								TCRefresh("LF8")
								T_MovResiduo(0,0,0,(TRB7->LF8_RESTOT+_nResCM),(TRB7->LF8_RESTTP+_nResCMP),(TRB7->LF8_RESTTJ+_nResCMJ),_nResCM,_nResCMP,_nResCMJ,_cContrato,"",_dCorrecao,TRB7->LF8_TIPO,TRB7->LF8_INDICE,_nIndice, LF8->LF8_SEQ)
			    			EndIf
						EndIf	                
						TRB8->(DbCloseArea())	    
		
						TRB7->(DbSkip())

				    EndDo                                        
		
					TRB7->(DbCloseArea())						       
						
					// PARCELA DE RESIDUO
					ParcResiduo()

					_nSaldo  	:= 0
					_nSaldoP  	:= 0
					_nSaldoJ  	:= 0
					_nSaldo2    := 0
					_lParcRes 	:= .F.
				EndIf
			EndIf                                           
		EndIf
	EndIf
	                                  
	TRB->(DbSkip())

	// QUEBRA DO CONTRATO
	If TRB->LEB_CONTRA <> _cContrato .or. TRB->(Eof())

		If lResiduo
			// CORRIGE SALDO DO RESIDUO
			CMRestota(_cProposta,_cConj,_cPrefixo,_cContrato)
									
			// Verifica a necessidade de Corrigir o Saldo de Residuo
			_cQry := "SELECT LF8_RESTOT, LF8_RESTTP, LF8_RESTTJ, LF8_DTCORR, LF8_SEQ, LF8_TIPO, LF8_DTRESI, LF8_INDICE"
			_cQry += " FROM "+RetSqlName("LF8")+" Z8"
			_cQry += " WHERE Z8.D_E_L_E_T_ <> '*' AND Z8.LF8_FILIAL = '"+xFilial("LF8")+"'"
			_cQry += " AND Z8.LF8_PROPOS = '"+_cProposta+"'"
			_cQry += " AND Z8.LF8_DTCORR = '"+DTOS(_dCorrecao)+"'"
			_cQry += " AND Z8.LF8_INDICE <> '"+SPACE(06)+"'"  // tem indice de correcao
			_cQry += " AND Z8.LF8_RESTOT <> 0"
			_cQry += " AND Z8.LF8_RESIDU = 'S'"
			_cQry += " ORDER BY Z8.LF8_SEQ"   //Contrato+sequencia de parcelas+no. da parcela
			
			_cQry := ChangeQuery(_cQry)
			dbUseArea(.T., "TOPCONN", TCGENQRY(,,_cQry), "TRB7", .F., .T.)
			TRB7->(DbGoTop())
	
			While !TRB7->(Eof())                                                         
	
				_cQry := "SELECT LFG_CORRME"
				_cQry += " FROM "+RetSqlName("LFG")+" ZG"
				_cQry += " WHERE ZG.D_E_L_E_T_ <> '*' AND ZG.LFG_FILIAL = '"+xFilial("LFG")+"'"
				_cQry += " AND ZG.LFG_CONTRA = '"+_cContrato+"'"
				_cQry += " AND ZG.LFG_BASECO = '"+TRB7->LF8_DTCORR+"'"
				_cQry += " AND ZG.LFG_SEQ = '"+TRB7->LF8_SEQ+"'"
				_cQry += " AND ZG.LFG_TIPO = '"+TRB7->LF8_TIPO+"'"
	
				_cQry := ChangeQuery(_cQry)
				dbUseArea(.T., "TOPCONN", TCGENQRY(,,_cQry), "TRB8", .F., .T.)
				TRB8->(DbGoTop())
	
				if TRB8->(Eof())                                                         			
					_nResCM := Round((TRB7->LF8_RESTOT*(_nIndice/100)),2)
	   	  			_nTOTAL     := _nResCM
					_nResCMP 	:= Round((TRB7->LF8_RESTTP*(_nIndice/100)),2)
					_nResCMJ 	:= _nTOTAL - Round((TRB7->LF8_RESTTP*(_nIndice/100)),2)
								
					_cQry := "UPDATE " + RetSQLName("LF8")+" Z8"
					_cQry += " SET Z8.LF8_RESACU = Z8.LF8_RESACU + " + STR(_nResCM) + ","
					_cQry += " Z8.LF8_RESACP = Z8.LF8_RESACP + " + STR(_nResCMP) + ","
					_cQry += " Z8.LF8_RESACJ = Z8.LF8_RESACJ + " + STR(_nResCMJ) + ","				
					_cQry += " Z8.LF8_RESTOT = Z8.LF8_RESTOT + " + STR(_nResCM)
					_cQry += " Z8.LF8_RESTTP = Z8.LF8_RESTTP + " + STR(_nResCMP)
					_cQry += " Z8.LF8_RESTTJ = Z8.LF8_RESTTJ + " + STR(_nResCMJ)				
					_cQry += " WHERE Z8.D_E_L_E_T_ <> '*' AND Z8.LF8_FILIAL = '"+xFilial("LF8")+"'"   		
					_cQry += " AND Z8.LF8_PROPOS = '"+_cProposta+"'"
					_cQry += " AND Z8.LF8_SEQ = '"+TRB7->LF8_SEQ+"'"
					_cQry += " AND Z8.LF8_TIPO = '"+TRB7->LF8_TIPO+"'"
					_cQry += " AND Z8.LF8_RESTOT <> 0"
					_cQry += " AND Z8.LF8_RESIDU = 'S'"
					
					_cQry := ChangeQuery(_cQry)
					_nStatus := TCSQLEXEC(_cQry)
		            
					if _nStatus = 0
						TCSQLEXEC(ChangeQuery("commit"))
						TCRefresh("LF8")
						T_MovResiduo(0,0,0,(TRB7->LF8_RESTOT+_nResCM),(TRB7->LF8_RESTTP+_nResCMP),(TRB7->LF8_RESTTJ+_nResCMJ),_nResCM,_nResCMP,_nResCMJ,_cContrato,"",_dCorrecao,TRB7->LF8_TIPO,TRB7->LF8_INDICE,_nIndice, LF8->LF8_SEQ)
	    			EndIf
				EndIf	                
				TRB8->(DbCloseArea())	    
			
				TRB7->(DbSkip())
	
		    EndDo        
			
			TRB7 ->(DbCloseArea())	    
	
			// ATUALIZA AS PARCELAS EM ABERTO COM O VALOR RESIDUAL
			GravaLF8(_cProposta,_cConj)
	
			// ATUALIZA CM ACUMULADA                    
			AtuCorrAcu(_cContrato,_cMes,_cAno)
	
			If _nValorResi <> 0 
				IncProc("Atualizando Parcelas no Financeiro...")
				AtualParc(_cContrato,_cConj)
			Endif
		
		EndIf
			
		_cContrato      := TRB->LEB_CONTRA
		_cProposta      := TRB->LEB_PROPOS
		_cConj          := TRB->LF8_SEQ
		_lParcRes       := .T.
		lResiduo        := (TRB->LF8_RESIDU == "S")
	 	_lAtuDtCorr	    := .T.
		_lFlagParcResid := ChkDtResid(_cMes,_cAno)
    	
    	ZeraVar()
    	
	// QUEBRA DO CONJUNTO
	ElseIf TRB->LF8_SEQ <> _cConj
		
		If lResiduo
			// CORRIGE SALDO DO RESIDUO		        
			CMRestota(_cProposta,_cConj,_cPrefixo,_cContrato)
	
			// Verifica a necessidade de Corrigir o Saldo de Residuo
			_cQry := "SELECT LF8_RESTOT, LF8_RESTTP, LF8_RESTTJ, LF8_DTCORR, LF8_SEQ, LF8_TIPO, LF8_DTRESI, LF8_INDICE"
			_cQry += " FROM "+RetSqlName("LF8")+" Z8"
			_cQry += " WHERE Z8.D_E_L_E_T_ <> '*' AND Z8.LF8_FILIAL = '"+xFilial("LF8")+"'"
			_cQry += " AND Z8.LF8_PROPOS = '"+_cProposta+"'"
			_cQry += " AND Z8.LF8_DTCORR = '"+DTOS(_dCorrecao)+"'"
			_cQry += " AND Z8.LF8_INDICE <> '"+SPACE(06)+"'"  // tem indice de correcao
			_cQry += " AND Z8.LF8_RESTOT <> 0"
			_cQry += " AND Z8.LF8_RESIDU = 'S'"
			_cQry += " ORDER BY Z8.LF8_SEQ"   //Contrato+sequencia de parcelas+no. da parcela
			
			_cQry := ChangeQuery(_cQry)
			dbUseArea(.T., "TOPCONN", TCGENQRY(,,_cQry), "TRB7", .F., .T.)
			TRB7->(DbGoTop())
	
			While !TRB7->(Eof())                                                         
	
				_cQry := "SELECT LFG_CORRME"
				_cQry += " FROM "+RetSqlName("LFG")+" ZG"
				_cQry += " WHERE ZG.D_E_L_E_T_ <> '*' AND ZG.LFG_FILIAL = '"+xFilial("LFG")+"'"
				_cQry += " AND ZG.LFG_CONTRA = '"+_cContrato+"'"
				_cQry += " AND ZG.LFG_BASECO = '"+TRB7->LF8_DTCORR+"'"
				_cQry += " AND ZG.LFG_SEQ = '"+TRB7->LF8_SEQ+"'"
				_cQry += " AND ZG.LFG_TIPO = '"+TRB7->LF8_TIPO+"'"
				
				_cQry := ChangeQuery(_cQry)
				dbUseArea(.T., "TOPCONN", TCGENQRY(,,_cQry), "TRB8", .F., .T.)
				TRB8->(DbGoTop())
	
				if TRB8->(Eof())                                                         			
					_nResCM := Round((TRB7->LF8_RESTOT*(_nIndice/100)),2)
	   	  			_nTOTAL     := _nResCM
					_nResCMP 	:= Round((TRB7->LF8_RESTTP*(_nIndice/100)),2)
					_nResCMJ 	:= _nTOTAL - Round((TRB7->LF8_RESTTP*(_nIndice/100)),2)
								
					_cQry := "UPDATE " + RetSQLName("LF8")+" Z8"
					_cQry += " SET Z8.LF8_RESACU = Z8.LF8_RESACU + " + STR(_nResCM) + ","
					_cQry += " Z8.LF8_RESACP = Z8.LF8_RESACP + " + STR(_nResCMP) + ","
					_cQry += " Z8.LF8_RESACJ = Z8.LF8_RESACJ + " + STR(_nResCMJ) + ","				
					_cQry += " Z8.LF8_RESTOT = Z8.LF8_RESTOT + " + STR(_nResCM)
					_cQry += " Z8.LF8_RESTTP = Z8.LF8_RESTTP + " + STR(_nResCMP)
					_cQry += " Z8.LF8_RESTTJ = Z8.LF8_RESTTJ + " + STR(_nResCMJ)				
					_cQry += " WHERE Z8.D_E_L_E_T_ <> '*' AND Z8.LF8_FILIAL = '"+xFilial("LF8")+"'"   		
					_cQry += " AND Z8.LF8_PROPOS = '"+_cProposta+"'"
					_cQry += " AND Z8.LF8_SEQ = '"+TRB7->LF8_SEQ+"'"
					_cQry += " AND Z8.LF8_TIPO = '"+TRB7->LF8_TIPO+"'"
					_cQry += " AND Z8.LF8_RESTOT <> 0"
					_cQry += " AND Z8.LF8_RESIDU = 'S'"
	
					_cQry := ChangeQuery(_cQry)
					_nStatus := TCSQLEXEC(_cQry)
	
					if _nStatus = 0
						TCSQLEXEC(ChangeQuery("commit"))
						TCRefresh("LF8")					
						T_MovResiduo(0,0,0,(TRB7->LF8_RESTOT+_nResCM),(TRB7->LF8_RESTTP+_nResCMP),(TRB7->LF8_RESTTJ+_nResCMJ),_nResCM,_nResCMP,_nResCMJ,_cContrato,"",_dCorrecao,TRB7->LF8_TIPO,TRB7->LF8_INDICE,_nIndice, LF8->LF8_SEQ)
	    			EndIf
				EndIf	                
				TRB8->(DbCloseArea())	    
			
				TRB7->(DbSkip())
	
		    EndDo        
			
			TRB7 ->(DbCloseArea())	    
			
			// ATUALIZA AS PARCELAS EM ABERTO COM O VALOR RESIDUAL
			GravaLF8(_cProposta,_cConj)                          
	
			If _nValorResi <> 0
				IncProc("Atualizando Parcelas no Financeiro...")
				AtualParc(_cContrato,_cConj)
			Endif
			
		EndIf

		_lParcRes   := .T.
		_lCMRESTOTA	:= .T.	
		_cConj      := TRB->LF8_SEQ
		lResiduo    := (TRB->LF8_RESIDU == "S")
		_nResAtr    := 0
		_nResAtrP   := 0
		_nResAtrJ   := 0
		_lAtuDtCorr	:= .T.
		_lFlagParcResid := ChkDtResid(_cMes,_cAno)
		
	Endif
End

TRB->(DbCloseArea())

// ATUALIZA O PARAMENTO COM A DATA DA ULTIMA CM RODADA
DbSelectArea("SX6")
DbSetOrder(1)
If DbSeek(xFilial("SX6")+"MV_CYULTCM")
	RecLock("SX6",.F.)
	Replace X6_CONTEUD with _cMes+_cAno
	SX6->(MsUnLock())
Endif

if !_lProcessado
	Alert("Nenhum Contrato Processado!")
EndIf

Return NIL

/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
ACUMULA O HISTORICO DA CM DO MES E ACUMULADO 
GERA PARCELA RESIDUAL SE NECESSARIO, BASEANDO-SE NA DATA DE VENCTO DO RESIDUO 
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ*/
Static Function GravaHistCM(_cResiduo, _cTipo, _cPosicao)
Local aArea := GetArea()

SE1->(DbSetOrder(1))
If SE1->(DbSeek(xFilial("SE1")+TRB->E1_PREFIXO+TRB->E1_NUM+TRB->E1_PARCELA))
	DbSelectArea("LF9")
	RecLock("LF9",.T.)
	LF9->LF9_FILIAL  	:= xFilial("LF9")
	LF9->LF9_NUM     	:= SE1->E1_NUM
	LF9->LF9_PARCEL 	:= SE1->E1_PARCELA
	LF9->LF9_PREFIX 	:= SE1->E1_PREFIXO
	LF9->LF9_DTBAS   	:= _dCorrecao
	LF9->LF9_DTCM    	:= dDataBase
	
	If _cResiduo == "N"
		_nTOTAL 		:= Round((SE1->E1_SALDO+SE1->E1_CYCMFP+SE1->E1_CYCMFJ+SE1->E1_CYCMP+SE1->E1_CYCMJ),2)
		LF9->LF9_BASCM 	:= _nTOTAL
		LF9->LF9_BASCMP 	:= Round(_nTOTAL *_nFatorP,2)
		LF9->LF9_BASCMJ 	:= _nTOTAL - Round(_nTOTAL *_nFatorP,2)
		
		_nTOTAL    		:= Round((SE1->E1_SALDO+SE1->E1_CYCMFP+SE1->E1_CYCMFJ+SE1->E1_CYCMP+SE1->E1_CYCMJ)*(_nIndice/100),2)
		LF9->LF9_CM		:= _nTOTAL
		LF9->LF9_CMP		:= Round(_nTOTAL *_nFatorP,2)
		LF9->LF9_CMJ		:= _nTOTAL - Round(_nTOTAL *_nFatorP,2)
		
	Else
		if _cPosicao == "A"
			_nTOTAL    		:= Round((SE1->E1_SALDO+SE1->E1_CYCMFP+SE1->E1_CYCMFJ+SE1->E1_CYCMP+SE1->E1_CYCMJ),2)
			LF9->LF9_BASCM	:= _nTOTAL
			LF9->LF9_BASCMP	:= Round(_nTOTAL *_nFatorP,2)
			LF9->LF9_BASCMJ	:= _nTOTAL - Round(_nTOTAL *_nFatorP,2)
			
			_nTOTAL    		:= Round((SE1->E1_SALDO+SE1->E1_CYCMFP+SE1->E1_CYCMFJ+SE1->E1_CYCMP+SE1->E1_CYCMJ)*(_nIndice/100),2)
			LF9->LF9_CM		:= _nTOTAL
			LF9->LF9_CMP		:= Round(_nTOTAL *_nFatorP,2)
			LF9->LF9_CMJ		:= _nTOTAL - Round(_nTOTAL *_nFatorP,2)

		ElseIf _cPosicao == "E"
			_nTOTAL    		:= Round((SE1->E1_SALDO+SE1->E1_CYCMP+SE1->E1_CYCMJ),2)
			LF9->LF9_BASCM	:= _nTOTAL
			LF9->LF9_BASCMP	:= Round(_nTOTAL *_nFatorP,2)
			LF9->LF9_BASCMJ	:= _nTOTAL - Round(_nTOTAL *_nFatorP,2)
						                  
			_nTOTAL    		:= Round((SE1->E1_SALDO+SE1->E1_CYCMP+SE1->E1_CYCMJ)*(_nIndice/100),2)
			LF9->LF9_CM		:= _nTOTAL
			LF9->LF9_CMP		:= Round(_nTOTAL *_nFatorP,2)
			LF9->LF9_CMJ		:= _nTOTAL - Round(_nTOTAL *_nFatorP,2)			
		EndIf
	Endif
	
	LF9->LF9_INDICE  := _nIndice
	LF9->LF9_TIPOIND := TRB->LF8_INDICE
	LF9->LF9_RESIDU  := TRB->LF8_RESIDU
	LF9->LF9_SEQ     := TRB->LF8_SEQ  	          
	LF9->LF9_TIPO    := SE1->E1_CYTIPO
	LF9->(MsUnLock())
Endif

RestArea(aArea)
Return NIL

/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
GERA PARCELA RESIDUAL  
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ*/
Static Function ParcResiduo()
Local aArea := GetArea(), _nValor := 0, _nValorP := 0, _nValorJ := 0, _lMsgErro := .T.
Local _xx := 0

_dVenctoResi := ctod("")

// VALOR DO RESIDUO DO CONJUNTO
DbSelectArea("LEB")
DbSetOrder(1)
If DbSeek(xFilial("LEB")+TRB->LEB_PROPOS)
	LF8->(DbSetOrder(1))
	If LF8->(DbSeek(xFilial("LF8")+TRB->LEB_PROPOS+TRB->LF8_SEQ))
	   	_nValor 	:= LF8->LF8_RESTOT
	   	_nValorP 	:= LF8->LF8_RESTTP
	   	_nValorJ 	:= LF8->LF8_RESTTJ
	Endif
Endif	

If _nValor > 0	
	// GERA PARCELA DE RESIDUO NO FINANCEIRO 
	_lMsgErro := T_GeraResiduo(TRB->E1_PREFIXO, TRB->LEB_PROPOS, TRB->LEB_CONTRA, _nValor, _nValorP, _nValorJ, LF8->LF8_DTRESI, LF8->LF8_DTRESI, "CORRECAO", .F., "", "", "",LF8->LF8_TIPO)	
EndIf    
   
If _lMsgErro .AND. _nValor > 0
	MostraErro()
Else
	// REPOSICIONA A DATA DE VENCTO DO RESIDUO E ZERA O RESIDUO ACUMULADO
	// DATA DE VENCTO DO RESIDUO BASEADO NA DATA DO RESIDUO + A QUANTIDADE DE PARCELAS QUE ACUMULA RESIDUO
	LF8->(DbSetOrder(1))
	If LF8->(DbSeek(xFilial("LF8")+TRB->LEB_PROPOS+TRB->LF8_SEQ))	
		
		_dVenctoResi := LF8->LF8_DTRESI
		_cDia := Strzero(Day(_dVenctoResi),2)
		_nMes := Month(_dVenctoResi)
		_nAno := Year(_dVenctoResi)
			
		For _xx := 1 to LF8->LF8_PARCRE
			_nMes += 1
			if _nMes > 12
				_nMes := 1
	 			_nAno += 1       
			EndIf	
		Next
		
		_dVenctoResi := StoD(Str(_nAno,4)+Strzero(_nMes,2)+ _cDia)

		// BUSCA A ULTIMA DATA DE VENTCO DAS PARCELAS DO CONTRATO
		_cQry := "SELECT MAX(LF7_VENCTO) VENCTO"
		_cQry += " FROM "+RetSqlName("LF7")+" Z7"
		_cQry += " WHERE Z7.LF7_PROPOS = '"+TRB->LEB_PROPOS+"'"
		_cQry += " AND Z7.D_E_L_E_T_ <> '*' AND Z7.LF7_FILIAL = '"+xFilial("LF7")+"'"
		
		_cQry := ChangeQuery(_cQry)
 		dbUseArea(.T., "TOPCONN", TCGENQRY(,,_cQry), "TRB5", .F., .T.)
		TRB5->(DbGoTop())
		_dUltVencto := STOD(VENCTO)
		TRB5->(DbCloseArea())
		   
		// AJUSTA A NOVA DATO DO RESIDUO CASE SEJA MAIOR QUE A DATA DA ULTIMA PARCELA DO CONTRATO.
	    If _dUltVencto < _dVenctoResi
        	_dVenctoResi := _dUltVencto
	    EndIf
				
		// ZERA RESIDUO NO CONJUNTO				
		If _nValor > 0                           		
			if 	_nSaldo <> 0 
				_nValorResi 		:= _nSaldo			
    		Else         
				_nValorResi 		:= _nSaldo2
			EndIf
			
			RecLock("LF8",.F.)
			LF8->LF8_DTRESI 	:= _dVenctoResi
			LF8->LF8_RESACU  	:= 0
			LF8->LF8_RESACP  	:= 0
			LF8->LF8_RESACJ  	:= 0			
			LF8->LF8_RESTOT  	:= 0
			LF8->LF8_RESTTP  	:= 0
			LF8->LF8_RESTTJ  	:= 0						
			LF8->LF8_PARBAS  	:= ""
			LF8->(MsUnLock())
   		EndIf
   	EndIf
        
Endif

RestArea(aArea)

Return NIL

/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
ATUALIZA A SOMA DO RESIDUO ACUMULADO NA PARCELAS EM ABERTO DO FINANCEIRO - SE1
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ*/
Static Function AtualParc(_cContrato,_cConj)
Local aArea := GetArea(), _cQry := ""
      
LEB->(MsUnLock())
LF8->(MsUnLock())
LF7->(MsUnLock())
SE1->(MsUnLock())

_cQry := "SELECT LEB_PROPOS,LEB_CONTRA,LF8_DTCORR,LF8_INDICE,LF8_RESIDU,LF8_PRICE,LF8_SEQ,LF8_DTRESI,"
_cQry += "E1_VALOR,E1_NUM,E1_SALDO,E1_PARCELA,E1_PREFIXO,E1_TIPO,E1_CYPART,"
_cQry += "LF7_PARCEL,LF7_VALOR,LF7_VENCTO,LF7_STATUS,LF7_ORIGEM"
_cQry += " FROM "+RetSqlName("LEB")+" Z5,"+RetSqlName("LF7")+" Z7,"+RetSqlName("LF8")+" Z8,"+RetSqlName("SE1")+" E1"
_cQry += " WHERE Z5.D_E_L_E_T_ <> '*' AND Z5.LEB_FILIAL = '"+xFilial("LEB")+"'"
_cQry += " AND Z5.LEB_CONTRA = '"+_cContrato+"'"
_cQry += " AND E1.D_E_L_E_T_ <> '*' AND E1.E1_MSFIL = '"+xFilial("LEB")+"'"
_cQry += " AND E1.E1_SALDO = E1_VALOR AND E1.E1_NUM = Z5.LEB_CONTRA"
_cQry += " AND SUBSTRING(E1.E1_VENCREA,1,6) > '"+SUBSTR(_dDtResid,1,6)+"'"
_cQry += " AND Z7.D_E_L_E_T_ <> '*' AND Z7.LF7_FILIAL = '"+xFilial("LF7")+"'"
_cQry += " AND Z5.LEB_PROPOS = Z7.LF7_PROPOS AND Z7.LF7_PARCEL = E1.E1_PARCELA"
_cQry += " AND Z7.LF7_PREFIX = E1.E1_PREFIXO"
_cQry += " AND Z7.LF7_ORIGEM <> 'R'"
_cQry += " AND Z8.D_E_L_E_T_ <> '*' AND Z8.LF8_FILIAL = '"+xFilial("LF8")+"'"
_cQry += " AND Z5.LEB_PROPOS = Z8.LF8_PROPOS AND Z8.LF8_SEQ = '"+_cConj+"'"
_cQry += " AND Z8.LF8_TIPO = SUBSTRING(Z7.LF7_CNDPAG,3,2)"
_cQry += " ORDER BY Z5.LEB_CONTRA,Z8.LF8_SEQ,E1.E1_PARCELA"

_cQry := ChangeQuery(_cQry)
dbUseArea(.T., "TOPCONN", TCGENQRY(,,_cQry), "TRB3", .F., .T.)
TRB3->(DbGoTop())   

While TRB3->(!EOF())
	SE1->(DbSetOrder(1))
	If SE1->(DbSeek(xFilial("SE1")+TRB3->E1_PREFIXO+TRB3->E1_NUM+TRB3->E1_PARCELA))
		RecLock("SE1",.F.)
		SE1->E1_ACRESC 	+= _nValorResi
		SE1->E1_SDACRES	+= _nValorResi
		
		_nTOTAL := _nValorResi
		SE1->E1_CYCMFP += Round(_nTOTAL * _nFatorP,2)
		SE1->E1_CYCMFJ += _nTOTAL - Round(_nTOTAL * _nFatorP,2)
		
		_nTOTAL := Round(((SE1->E1_CYCMP+SE1->E1_CYCMJ) - _nValorResi),2)
		SE1->E1_CYCMP 	:= Round(_nTOTAL * _nFatorP,2)
		SE1->E1_CYCMJ 	:= _nTOTAL - Round(_nTOTAL * _nFatorP,2)
		SE1->(MsunLock())
	Endif
	TRB3->(DbSkip())
End

_nValorResi := 0

TRB3->(DbCloseArea())

RestArea(aArea)

Return

/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
ATUALIZA A DATA DA PROXIMA CM DO CONJUNTO DE PARCELAS - LF8
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ*/
Static Function	AtualDtCorr()
Local aArea := GetArea()

if _lAtuDtCorr
	LF8->(DbSetOrder(1))
	IF LF8->(DbSeek(xFilial("LF8")+TRB->LEB_PROPOS+TRB->LF8_SEQ))
		RecLock("LF8",.F.)
		LF8->LF8_DTCORR := T_CalcDtCorr(StoD(TRB->LF8_DTCORR),LF8->LF8_INDICE)
		LF8->(MsUnLock())
	
		_lAtuDtCorr	:= .F.
	Endif
EndIf
	
RestArea(aArea)

Return NIL
      
/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
ATUALIZA SALDO DE RESIDUO NO CONJUNTO DAS PARCELAS - LF8
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ*/
Static Function GravaLF8(_cProposta, _cConj)

LF8->(DbSetOrder(1))
IF LF8->(DbSeek(xFilial("LF8")+_cProposta+_cConj))
	RecLock("LF8",.F.)
	LF8->LF8_RESTOT  := Round(LF8->LF8_RESACU,2)
	LF8->LF8_RESTTP  := Round(LF8->LF8_RESACP,2)
	LF8->LF8_RESTTJ  := Round(LF8->LF8_RESACJ,2)
	LF8->(MsUnLock())
	_nResMes  := 0	
	_nResMesP := 0	
	_nResMesJ := 0			
EndIf
Return

/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹ F U N C A O ‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
ATUALIZA A CORRECAO MONETARIA ACUMULADA DO ULTIMO PERIODO
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ*/
Static Function AtuCorrAcu(_cContrato_cMes,_cAno)
Local aArea 		:= GetArea()
Local _cQry 		:= ""
Local _dUltCorrecao := space(8)
Local _dAtuCorrecao := space(8)

	_dAtuCorrecao := DTOS(_dCorrecao)
	
	If Val(_cMes) = 1
		_dUltCorrecao := DTOS(STOD(strzero(Val(_cAno) - 1,4)+"1201"))
	Else
		_dUltCorrecao := DTOS(STOD(_cAno+strzero(Val(_cMes) - 1,2)+"01"))		
	EndIf
              
	// busca o ultimo numero sequencial do movimento de residuo do contrato.     	 
	_cQry := "SELECT LFG_SEQ, MAX(LFG_PARCEL) PARCELA"
	_cQry += " FROM "+RetSqlName("LFG")+" ZG"
	_cQry += " WHERE ZG.LFG_CONTRA = '"+_cContrato+"'"
	_cQry += " AND ZG.LFG_BASECO = '"+_dAtuCorrecao+"'"
	_cQry += " AND ZG.D_E_L_E_T_ <> '*' AND ZG.LFG_FILIAL = '"+xFilial("LFG")+"'"
	_cQry += " GROUP BY LFG_SEQ"

	_cQry := ChangeQuery(_cQry)
	dbUseArea(.T., "TOPCONN", TCGENQRY(,,_cQry), "TRB4", .F., .T.)
	TRB4->(DbGoTop())
   
	While TRB4->(!EOF())
	
		_cQry := "UPDATE " + RetSQLName("LFG")
		_cQry += " SET LFG_CORRAC = (LFG_VALIND / 100) * "
			_cQry += "(SELECT ZG1.LFG_RESIAC"
			_cQry += " FROM "+RetSqlName("LFG")+" ZG1"
			_cQry += " WHERE ZG1.LFG_CONTRA = '"+_cContrato+"'"
			_cQry += " AND ZG1.LFG_SEQ = '"		+TRB4->LFG_SEQ+"'"
			_cQry += " AND ZG1.LFG_BASECO = '"	+_dUltCorrecao+"'"
			_cQry += " AND UPPER(ZG1.LFG_INDICE) NOT LIKE 'RESID'"	// Inclusao em 05/02/04
			_cQry += " AND ZG1.LFG_PARCEL ="
				_cQry += " (SELECT MAX(ZG2.LFG_PARCEL) FROM "+RetSqlName("LFG")+" ZG2 "
				_cQry += " WHERE ZG2.LFG_CONTRA = '"+_cContrato+"'"
				_cQry += " AND ZG2.LFG_SEQ = '"		+TRB4->LFG_SEQ+"'"
				_cQry += " AND ZG2.LFG_BASECO = '"	+_dUltCorrecao+"'"
				_cQry += " AND ZG2.D_E_L_E_T_ <> '*' AND ZG2.LFG_FILIAL = '"+xFilial("LFG")+"')"
			_cQry += " AND ZG1.D_E_L_E_T_ <> '*' AND ZG1.LFG_FILIAL = '"+xFilial("LFG")+"'),"			
                                                                                                        
		_cQry += " LFG_CMACP = (LFG_VALIND / 100) * "
			_cQry += "(SELECT ZG1.LFG_RESACP"
			_cQry += " FROM "+RetSqlName("LFG")+" ZG1"
			_cQry += " WHERE ZG1.LFG_CONTRA = '"+_cContrato+"'"
			_cQry += " AND ZG1.LFG_SEQ = '"		+TRB4->LFG_SEQ+"'"
			_cQry += " AND ZG1.LFG_BASECO = '"	+_dUltCorrecao+"'"
			_cQry += " AND UPPER(ZG1.LFG_INDICE) NOT LIKE 'RESID'"	// Inclusao em 05/02/04
			_cQry += " AND ZG1.LFG_PARCEL ="
				_cQry += " (SELECT MAX(ZG2.LFG_PARCEL) FROM "+RetSqlName("LFG")+" ZG2 "
				_cQry += " WHERE ZG2.LFG_CONTRA = '"+_cContrato+"'"
				_cQry += " AND ZG2.LFG_SEQ = '"		+TRB4->LFG_SEQ+"'"
				_cQry += " AND ZG2.LFG_BASECO = '"	+_dUltCorrecao+"'"
				_cQry += " AND ZG2.D_E_L_E_T_ <> '*' AND ZG2.LFG_FILIAL = '"+xFilial("LFG")+"')"
			_cQry += " AND ZG1.D_E_L_E_T_ <> '*' AND ZG1.LFG_FILIAL = '"+xFilial("LFG")+"'),"			
    
		_cQry += " LFG_CMACJ = (LFG_VALIND / 100) * "
			_cQry += "(SELECT ZG1.LFG_RESACJ"
			_cQry += " FROM "+RetSqlName("LFG")+" ZG1"
			_cQry += " WHERE ZG1.LFG_CONTRA = '"+_cContrato+"'"
			_cQry += " AND ZG1.LFG_SEQ = '"		+TRB4->LFG_SEQ+"'"
			_cQry += " AND ZG1.LFG_BASECO = '"	+_dUltCorrecao+"'"
			_cQry += " AND UPPER(ZG1.LFG_INDICE) NOT LIKE 'RESID'"	// Inclusao em 05/02/04
			_cQry += " AND ZG1.LFG_PARCEL ="
				_cQry += " (SELECT MAX(ZG2.LFG_PARCEL) FROM "+RetSqlName("LFG")+" ZG2 "
				_cQry += " WHERE ZG2.LFG_CONTRA = '"+_cContrato+"'"
				_cQry += " AND ZG2.LFG_SEQ = '"		+TRB4->LFG_SEQ+"'"
				_cQry += " AND ZG2.LFG_BASECO = '"	+_dUltCorrecao+"'"
				_cQry += " AND ZG2.D_E_L_E_T_ <> '*' AND ZG2.LFG_FILIAL = '"+xFilial("LFG")+"')"
			_cQry += " AND ZG1.D_E_L_E_T_ <> '*' AND ZG1.LFG_FILIAL = '"+xFilial("LFG")+"')"						

		_cQry += " WHERE LFG_CONTRA = '"	+_cContrato		+"'"
		_cQry += " AND LFG_BASECO = '"		+_dAtuCorrecao	+"'"
		_cQry += " AND LFG_SEQ = '"			+TRB4->LFG_SEQ	+"'"
		_cQry += " AND LFG_PARCEL = '"		+TRB4->PARCELA	+"'"			
		_cQry += " AND LFG_CORRME <> 0"		
		_cQry += " AND D_E_L_E_T_ <> '*' AND LFG_FILIAL = '"+xFilial("LFG")+"'"

		_cQry := ChangeQuery(_cQry)		
		_nErro := TCSQLEXEC(_cQry)

		TCSQLEXEC(ChangeQuery("commit"))
		TCRefresh("LFG")
		
		TRB4->(DbSkip())
	End

	TRB4->(DbCloseArea())       	 

	RestArea(aArea)

Return


/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹ F U N C A O ‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
VERIFICA A DATA DE VENCIMENTO DAS PARCELAS PARA GERAR A PARCELA DE RESIDUO
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ*/
Static Function ChkDtResid(_cMes,_cAno)

Local lRet := .T.

If Substr(TRB->LF8_DTRESI,1,6) <= (_cAno+_cMes)
	    
	// VERIFICA SE A PARCELA DE RESIDUO DEVE SER GERADO NESTE MOMENTO
	_cQry := "SELECT E1_VENCREA"
	_cQry += " FROM "+RetSqlName("SE1")+" E1"
	_cQry += " WHERE E1.E1_MSFIL = '"+xFilial("LEB")+"'"
	_cQry += " AND E1.E1_PREFIXO = '"+TRB->E1_PREFIXO+"'"
	_cQry += " AND E1.E1_NUM = '"+TRB->E1_NUM+"'"
	_cQry += " AND SUBSTRING(E1.E1_VENCREA,1,6) >= '"+(_cAno+_cMes)+"'"					   
	_cQry += " AND E1.D_E_L_E_T_ <> '*'"
	
	_cQry := ChangeQuery(_cQry)
	dbUseArea(.T., "TOPCONN", TCGENQRY(,,_cQry), "TRB9", .F., .T.)
	TRB9->(DbGoTop())

	If !TRB9->(Eof())                                                         
    	lRet := .T.
    Else
    	lRet := .F.
    EndIf                      
    
	TRB9->(DbCloseArea())
EndIf

Return lRet


/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹ F U N C A O ‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
ZERA VARIAVEIS NA QUEBRA DO CONTRATO
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ*/
Static Function ZeraVar()
	_nVlrReaj 		:= 0
	_nIndice 		:= 0
	_nValorResi 	:= 0
	_nSaldo 		:= 0
	_nSaldoP 		:= 0
	_nSaldoJ 		:= 0
	_nSaldo2 		:= 0
	_dVenctoResi 	:= ctod("")
	_nPrincipal 	:= 0
	_nPrice			:= 0
	_nFatorP 		:= 0
	_nFatorJ 		:= 0
	_nTOTAL 		:= 0 
	_lParcRes 		:= .T.
	_cVenctoReal 	:= space(6)
	_nResMes    	:= 0
	_nResMesP   	:= 0
	_nResMesJ  		:= 0
	_nResAtr 		:= 0
	_nResAtrP 		:= 0
	_nResAtrJ 		:= 0
	_nResCM   		:= 0
	_nResCMP   		:= 0
	_nResCMJ   		:= 0
	_lCMRESTOTA 	:= .T.	
Return


/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹ F U N C A O ‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
VERIFICA A NECESSIDADE DE CORRIGIR O SALDO DO RESIDUO, CASO NAO TENHA SOFRIDO
DURANTE O PROCESSAMENTO DO CONJUNTO
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ*/
Static Function CMRestota(_cProposta,_cSeq,_cPrefixo,_cNum)

	// APLICA CM NO SALDO DE RESIDUO DO CONJUNTO
	if _lCMRESTOTA 
			
		LF8->(DbSetOrder(1))  
		If LF8->(DbSeek(xFilial("LF8")+_cProposta+_cSeq))

			if LF8->LF8_RESTOT > 0             	
				_nResMes  	:=	Round(LF8->LF8_RESTOT *(_nIndice/100),2)
	  	 		_nTOTAL     := _nResMes
	   			_nResMesP 	:= Round(_nTOTAL *_nFatorP,2)
	   			_nResMesJ 	:= _nTOTAL - Round(_nTOTAL *_nFatorP,2)               	             	
             	        	    
       	    	// ATUALIZA RESIDUO DO CONJUNTO                
	   			RecLock("LF8",.F.)
//				LF8->LF8_RESTOT	+= _nResMes
//				LF8->LF8_RESTTP	+= _nResMesP
//				LF8->LF8_RESTTJ	+= _nResMesJ
				LF8->LF8_RESACU	+= _nResMes
				LF8->LF8_RESACP	+= _nResMesP
				LF8->LF8_RESACJ	+= _nResMesJ
				LF8->(MsunLock())		
							
				// GRAVA HISTORICO DA CM POR PARCELA					
				RecLock("LF9",.T.)
				LF9->LF9_FILIAL  := xFilial("LF9")
				LF9->LF9_NUM     := _cNum
				LF9->LF9_PARCEL  := "   "
				LF9->LF9_PREFIX  := _cPrefixo
				LF9->LF9_DTBAS   := _dCorrecao
				LF9->LF9_DTCM    := dDataBase
			
		   		_nTOTAL    		:= Round((LF8->LF8_RESACU),2)
				LF9->LF9_BASCM	:= _nTOTAL
				LF9->LF9_BASCMP	:= Round(_nTOTAL *_nFatorP,2)
				LF9->LF9_BASCMJ	:= _nTOTAL - Round(_nTOTAL *_nFatorP,2)
		
				LF9->LF9_CM		:= _nResMes
				LF9->LF9_CMP	:= _nResMesP
				LF9->LF9_CMJ	:= _nResMesJ

		 		LF9->LF9_INDICE  := _nIndice
				LF9->LF9_TIPOIND := TRB->LF8_INDICE
				LF9->LF9_RESIDU  := TRB->LF8_RESIDU
				LF9->LF9_TIPO    := SE1->E1_CYTIPO
				LF9->(MsUnLock())

				// GRAVA MOVIMENTO DE RESIDUO     
				T_MovResiduo(0,0,0,LF8->LF8_RESACU,LF8->LF8_RESACP,LF8->LF8_RESACJ,_nResMes,_nResMesP,_nResMesJ,_cNum, "", _dCorrecao, LF8->LF8_TIPO, LF8->LF8_INDICE, _nIndice, _cSeq)
			EndIf
						
			_lCMRESTOTA := .F.
						
		EndIf
	Endif

Return
