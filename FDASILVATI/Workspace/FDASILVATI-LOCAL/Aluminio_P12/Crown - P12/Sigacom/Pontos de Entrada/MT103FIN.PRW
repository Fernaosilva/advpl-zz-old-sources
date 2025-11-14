#INCLUDE "PROTHEUS.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³ MT103FIN ³AUTOR: ³ Felipe Geraldo (MRC)  ³DATA: ³ 09/11/12 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€ŽO:³ Ponto de Entrada que verifica se o usuario alterou a data  ³±±
±±³          ³de vencimento de alguma das parcelas e caso a data informada³±±
±±³          ³seja menor que a data calculada pelo sistema flega a varia- ³±±
±±³          ³vel publica para gerar a divergencia no SD1100I			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³ Chamada padr„o para programas em RDMake. 		          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³USADO EM: ³ Compras - Doc. Entrada - Projeto A017/12 - Chamado: 258041 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€ŽO INICIAL.		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA 				          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alex Borges    ³22/08/14³ chamado 295299 |Não permitir  incluir uma data±±
±±³               ³        ³ de vencimento menor que uma qtd dias baseado ³±±
±±³               ³        ³ na date()                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alex Borges    ³05/09/14³ chamado 304451 |Não permitir  incluir uma data±±
±±³               ³        ³ de vencimento maior que uma qtd dias baseado ³±±
±±³               ³        ³ na date()                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alex Borges    ³16/01/14³ chamado 308922 |Habilitar uma excessao por    ±±
±±³               ³        ³ fornecedor na validação da qtd de dias de    ³±±
±±³               ³        ³ vencimento.                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alex Borges    ³29/04/15³ chamado 320928 |Correçao na inclusão de data ³±±
±±³               ³        ³ válida incluido feriado.                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Felipe (MRC)   ³05/10/15³ CHAMADO 332352 - Nao valida se origem for GFE³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Ricardo Lima   ³22/12/15³ CHAMADO 335740 - muda para 15 dias o minimo  ³±±
±±³               ³        ³ para data de vencimento quando for nota.     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Luiz Cesar     ³28/11/16 CHAMADO 349681 - tratamento dias vencto por  ³±±
±±³               ³        ³ natureza de forma diferenciada.              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Luiz Cesar     ³28/11/16 CHAMADO 349681 - Revisao tratamento vencto   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Luiz Cesar     ³15/12/16 CHAMADO 357803 - Usuarios excecao calculo    ³±±
±±³               ³        ³ considerando database.                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function MT103FIN()

//Variaveis Locais
Local _aLocHead := PARAMIXB[1]      // aHeader do getdados apresentado no folder Financeiro.
Local _aLocCols := PARAMIXB[2]      // aCols do getdados apresentado no fodter Financeiro.
Local _lLocRet  := PARAMIXB[3]      // Flag de validacoes anteriores padroes do sistema.                                    
Local _nPVencto := aScan(_aLocHead ,{ |x| Alltrim(x[2])=="E2_VENCTO"})  //Posicao do campo Vencimento
Local _nPVenOri := aScan(_aLocHead ,{ |x| Alltrim(x[2])=="E2_VENCORI"}) //Posicao do campo Venc. Original
Local _nPParc   := aScan(_aLocHead ,{ |x| Alltrim(x[2])=="E2_PARCELA"}) //Posicao do campo Parcela 
Local _nPosTes  := aScan(aHeader   ,{ |x| alltrim(x[2])=="D1_TES"}) // Posicao TES //Alex Borges 27/08/2014 - Chamado 295299  
Local _lChek    := .F.//Flag de verificacao da data de vencimento //Alex Borges 27/08/2014 - Chamado 295299 
//---------------------------------------------------------		
// Adriano Guedes  chamado 295299  12/05/2014
//--------------------------------------------------------- 
Local cDebAut   := Posicione ("SA2",1,xFilial("SA2")+M->CA100FOR+M->CLOJA,"A2_A_DBAUT") // VERIFICA SE É DEBITO AUTOMATICO  "S"/"N"/" "  
//--------------------------------------------------------- 
//Variaveis Publicas
_lDiminuiuDtVenc := .F. //Flag de diminuiu o vencimento de alguma das parcelas
_aParcANFe := {}        //Parcelas com datas de vencimentos alteradas para menor que o calculado pelo sistema 
_cNaturez := ""  

//Percorre as parcelas para verificar se usuario diminuiu a data de vencimento
If _nPVenOri > 0
	For _nI:=1 To Len(_aLocCols)
	
        if _nI=1
	       _cNaturez := SED->ED_CODIGO
	    endif   
	
		If !Empty(_aLocCols[_nI,_nPVenOri]) .AND. _aLocCols[_nI,_nPVencto] < _aLocCols[_nI,_nPVenOri]
			aAdd(_aParcANFe,_aLocCols[_nI,_nPParc])
		EndIf  
	Next
//---------------------------------------------------------		

	//Flag se foi diminuida alguma data de vencimento de alguma das parcelas
	If Len(_aParcANFe) > 0
		_lDiminuiuDtVenc := .T. 
	Else
		_lDiminuiuDtVenc := .F. 	
	EndIf
	
EndIf

//Verifica se todas as TES gera duplicata, caso não gere, não valida o vencimento // Alex Borges 27/08/2014 - Chamado 295299 
For y:= 1 To Len(aCols)
	cTes := aCols[y,_nPosTes]
	dbSelectArea("SF4")
	dbSetOrder(1)
	If dbSeek(xFilial("SF4")+cTes)
		If SF4->F4_DUPLIC = 'S'
			_lChek := .T.
			Exit
		EndIf
	Endif
Next y

If _lChek
	// Alex Borges - 22/08/2014 - Chamado 295299
	For _nI:=1 To Len(_aLocCols)
		If cDebAut <> "S"  //  Se nao for debito automatico, verifica a data minima
			//_lLocRet :=	u_chkVenc(_aLocCols[_nI,_nPVencto])   Alex Borges - 16/01/14 - chamado 308922
			_lLocRet :=	u_chkVenc("E",_aLocCols[_nI,_nPVencto]) 
		EndIf    
	Next    
EndIf

Return _lLocRet


//User Function chkVenc(dData) Alex Borges - 16/01/14 - chamado 308922
User Function chkVenc(cOrigem,dData)
// cOrigem F=FINANCEIRO  E- DOCUMENTO DE ENTRADA  T- TOTVS COLABORACAO

Local _cForn := space(6)

lRet          := .T.

lValida       := .T.

// Luiz Cesar CHAMADO 349681
if UPPER(ALLTRIM(FUNNAME())) $ "MATA103/MATA116"
   M->E2_FORNECE := M->CA100FOR
endif
_cForn := M->E2_FORNECE
    
//Felipe - 05/10/15 - CHAMADO 332352 - Nao valida se origem for o GFE
If !UPPER(ALLTRIM(FUNNAME())) $ "PETR11/WFHTTPRET/GFEA065/GFEA066/GFEA118" //Quando for aprovação por divergencia não valida - Alex Borges - 22/08/14 -  chamado 295299
	_cUsers    := GetNewPar("CE_DDAUSER","Administrador") //Alex Borges - 22/08/14 -  chamado 295299
    // Luiz Cesar CHAMADO 349681 
	If !(Alltrim(cUserName) $ _cUsers) .AND. !(ALLTRIM(_cForn) $ ALLTRIM(GETMV("CE_FORNVEN")))
		                                                      
		/* Identifica o fornecedor, para identificar se ira verificar ou nao a data de vencimento.
		 Alex Borges - 16/01/14 - chamado 308922 */
		
		If cOrigem = 'F' // FINANCEIRO Titulo a Pagar
		    
// Luiz Cesar CHAMADO 349681
			If !UPPER(ALLTRIM(FUNNAME())) $ "MATA103/MATA116"  
		       _cNaturez := M->E2_NATUREZ
				//Verifica se a Natureza valida data de vencimento
	/*			If (ALLTRIM(M->E2_NATUREZ) $ AllTrim(GETMV("CE_VENCFOR")))
					lValida := .F.
				EndIf */         
				
				// Luiz Cesar - 05/09/2016 - tratamento dias para vencimento
                // Luiz Cesar CHAMADO 349681
								
                if Empty(alltrim(M->E2_NATUREZ))
                   lValida := .F.
                Else   
                    SED->(dbSetorder(1))
                    SED->(dbseek(xFilial("SED")+M->E2_NATUREZ))
                    IF EMPTY(SED->ED_A_BVENC)
                       lValida := .F.
				    endif
				Endif    
				
			EndIf
		EndIf		
		
		If lValida 	// Alex Borges - 16/01/14 - chamado 308922   
		
            // Luiz Cesar - 05/09/2016 - tratamento dias para vencimento
            // Luiz Cesar CHAMADO 349681

            
//            SED->(dbSetorder(1))
//            SED->(dbseek(xFilial("SED")+_cNATUREZ))

            _nposvenc  := val(SED->ED_A_BVENC)+1
		    _adiasvenc := &(GetNewPar("CE_DIAVENC",{0,3,10})) 
		    
//			nQtdDiaMin    :=  iif( UPPER(ALLTRIM(FUNNAME())) $ "MATA103" , 15 ,GETMV("CE_QTDVENC") ) // Ricardo Lima - 22/12/15
			nQtdDiaMin    :=  if(cOrigem='F',_aDiasVenc[_nPosVenc],GETMV("CE_QTDVENC")) 
			nQtdDiaMax    := GETMV("CE_QTDVEN1") //Alex Borges - 05/09/14 -  chamado 304451

            _cUsdtbase := alltrim(GETMV("CE_USDBASE")) // Luiz Cesar - 15/12/16 - chamado 357803

	        If (upper(Alltrim(cUserName)) $ upper(_cUsdtbase)) // Luiz Cesar - 15/12/16 - chamado 357803

			   dDataMin   := ddatabase
			   dDataMax   := Lastday(ddatabase+nQtdDiaMax,3)
			else
			   dDataMin   := date()
			   dDataMax   := Lastday(date()+nQtdDiaMax,3)
			endif
			
			dNewDt     := dData
			
			For i:= 1 To nQtdDiaMin
				//dDataMin := Lastday(dDataMin+1,3) // Alex Borges - 29/04/15 - Chamado 320928
               
                if nQtdDiaMin <=3
//				   dDataMin := DataValida(dDataMin+1)  // Luiz Cesar
				   dDataMin := dDataMin+1  // Luiz Cesar CHAMADO 349681

				else   
				   dDataMin := dDataMin+1  // Luiz Cesar CHAMADO 349681

				endif   
			Next
			
			dDataMin := DataValida(dDataMin)  // Luiz Cesar CHAMADO 349681

			If dData < (dDataMin) // Verifica se o vencimento do titulo é menor que a data minima
			   	// dNewDt := Lastday(dDataMin,3) // Alex Borges - 29/04/15 - Chamado 320928
			   	dNewDt := DataValida(dDataMin)
			    MsgInfo("A Data de Vencimento deverá ser maior ou igual a "+Dtoc(dNewDt)+".") 
			    lRet := .F.    
			Else
				If dData > dDataMax //Alex Borges - 05/09/14 -  chamado 304451
					If !MsgYesNo("O data de vencimento excedeu "+cValTochar(nQtdDiaMax)+" dias, deseja continuar ?" ,"AVISO") 
					   	lRet := .F. 
					EndIf
				EndIf 
			Endif 
		EndIf
	EndIf
EndIf

Return lRet