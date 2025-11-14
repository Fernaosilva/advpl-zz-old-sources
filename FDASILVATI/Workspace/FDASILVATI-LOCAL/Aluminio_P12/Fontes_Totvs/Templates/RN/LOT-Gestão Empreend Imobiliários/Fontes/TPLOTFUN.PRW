#Include "RWMAKE.CH"
#include "TOPCONN.CH"
#Define CTRL Chr(13)+Chr(10)

#xcommand DEFAULT <uVar1> := <uVal1> ;
      [, <uVarN> := <uValN> ] => ;
    <uVar1> := If( <uVar1> == nil, <uVal1>, <uVar1> ) ;;
   [ <uVarN> := If( <uVarN> == nil, <uValN>, <uVarN> ); ]

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณCYINVFUN  บAutor  ณMicrosiga           บ Data ณ  02/18/03   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณBiblioteca de funcoes genericas - Inventario                บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/


// Soma 1 no campo LE9->LE9_ORDEM na inclusao de uma consulta de credito 
// Qdo. Cliente, Data de Consulta e Entidade forem as mesmas
// Chamado pelo gatilho 002 no campo LE9_ENTIDA
Template Function SomaOrd()
Local aArea := GetArea(), cOrdem := "001" 

DbSelectArea("LE9")
DbSetOrder(1)
If LE9->(DbSeek( xFilial("LE9")+M->LE9_CLIENT+M->LE9_LOJA+DTOS(M->LE9_DTCONS)+M->LE9_ENTIDA ))
   While !LE9->(Eof()) .and. LE9->LE9_FILIAL == xFilial("LE9") .and.;
         LE9->LE9_CLIENT+LE9->LE9_LOJA == M->LE9_CLIENT+M->LE9_LOJA .and.;
         LE9->LE9_DTCONS == M->LE9_DTCONS .and. LE9->LE9_ENTIDA == M->LE9_ENTIDA
         
         cOrdem := LE9->LE9_ORDEM
         
         LE9->(DbSkip())
   End                                   
   
   cOrdem := Strzero( (Val(cOrdem) + 1), 3)   
Endif

RestArea(aArea)
Return cOrdem
                             
// Valida se os percentuais da montagem dos conjuntos nao ultrapassa 100%
// Chamada pelo campo DA1_QTDLOT
Template Function ValidPerc()
Local lRet := .T., _i, nTotal := 0, nPos
                                   
nPos  := aScan(aHeader,{|x| Upper(Alltrim(x[2])) == "DA1_QTDLOT"})                                     

For _i := 1 to Len(aCols)                 
   If n == _i
      nTotal += M->DA1_QTDLOT
   Else
      nTotal += aCols[_i,nPos]   	   
   Endif	   
Next                   

If nTotal > 100
  lRet := .F. 
Endif

Return lRet
                                         
// --------------------------------------------------------------------------------
// Calculo do novo Coeficiente para Price
Template Function CoefPrice(_nTxMes, _nPeri, nRound)
Local _nCoef    := 0
Local lAhead    := .F.
Local _nPosFPrc := 0

If Type("aHeader") == "A"
	_nPosTPrc     := aScan(aHeader,{|e|Trim(e[2])=="DA1_CYFPRC"})
EndIf

DEFAULT nRound := Iif(_nPosTPrc != 0 ,aHeader[_nPosTPrc,5],4)

_nCoef := (((( 1 +_nTxMes/100)^(_nPeri/12))-1))*100
_nCoef := Round(_nCoef,nRound)

Return _nCoef  

// Calcula o price para as parcelas
Template Function CalcPrice(nTaxa,nQtParcelas,nVlTotParc,nBegin)
Local nParcela := 0
Default nBegin := 0
nParcela := Round(nVlTotParc*(((1+nTaxa)^(nQtParcelas-nBegin)*nTaxa))/((1+nTaxa)^nQtParcelas-1),2)
Return nParcela


// --------------------------------------------------------------------------------                                                 
// Barra o cadastro de cgc/cpf com digitos todos iguais
Template Function VldCgcCpf(_cChave)
Local _lRet := .T., _i, _cDig, _nDig := 1

_cDig := Left(Alltrim(_cChave),1) 

For _i := 2 to Len(Alltrim(_cChave))
   If Substr(Alltrim(_cChave),_i,1)  == _cDig
      _nDig++
   Endif   
Next

If _nDig == Len(Alltrim(_cChave))
   Alert("Numero de CPF/CNPJ invalido")
   _lRet := .F.
Endif              

Return _lRet

Template Function VldPref(_cPref)
Local _lRet := .T., aArea := GetArea()
            
SE1->(DbSetOrder(1))
If SE1->(DbSeek(xFilial("SE1")+_cPref))
   Alert("Este prefixo ja esta sendo utilizado. Verifique.")
   _lRet := .F.
Endif

RestArea(aArea)
Return _lRet
    

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณCalcDtCorrบAutor  ณCarlos A. Gomes Jr. บ Data ณ  04/27/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณCalcula a data da proxima correcao baseada no LF8.          บฑฑ
ฑฑบ          ณFuncao original por Beraldo Corrigida por Carlos.           บฑฑ
ฑฑบ          ณDatas como 31/02 inconsistentes.                            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Template Function CalcDtCorr(_dRet,_cIndice)    
Local _xx
Local aArea := GetArea(), _Dia, _Mes, _Ano, _cCond

If Upper(FunName()) = "#CYINVA05"  // Gravacao da venda
   _cCond := 'AAD->AAD_CYPERI > 1'  // so atualiza para periodo de correcao maior que 1 mes      
Else
   _cCond := '.T.' // sempre atualiza a data com o periodo
Endif                                                                           
                       
AAD->(DbSetOrder(1))
If AAD->(DbSeek(xFilial("AAD")+_cIndice))
	If &(_cCond)
		_Mes := Month(_dRet)
		_Ano := Year(_dRet)
		_Dia := Day(_dRet)
		For _xx := 1 to AAD->AAD_CYPERI
			_Mes += 1
			If _Mes > 12
				_Mes := 1
				_Ano += 1       
			EndIf	
		Next

		_dRet := CtoD(Strzero(_Dia,2)+"/"+Strzero(_Mes,2)+"/"+Right(Str(_Ano,4),2))
		Do While Empty(_dRet)
			_Dia--
			If _Dia <= 0
				MsgAlert("Erro na gera็ใo de dia.")
			EndIf
			_dRet := CtoD(Strzero(_Dia,2)+"/"+Strzero(_Mes,2)+"/"+Right(Str(_Ano,4),2))
		EndDo
	Endif                
Endif   
   
RestArea(aArea)   
Return _dRet

Template Function VldUCli(_cCliente)   
Local _lRet := .T.

If _cCliente == M->A1_COD
   _lRet := .F.
Endif

If M->A1_CYCIVIL $ "C|O" 
   If !ExistCpo("SA1",_cCliente)
      _lRet := .F.
   Endif
Else
   M->A1_CYCONJU := Space(06)   
Endif   

Return _lRet


Template Function MSGVLD(_cMsg, _lRet)
   MsgBox(_cMsg,"Atencao","Alert")
Return _lRet

// ------------------------------------------------------------------------------------------
// Retorna o Valor Pago do Contrato
Template Function ValorPago(_cPrefixo, _cContrato)
Local aArea 	:= GetArea()
Local _nJuros	:= 0
Local _nMulta	:= 0
Local _nDescto	:= 0
Local _nPago 	:= 0
Local _nCM		:= 0
Local _nCMATR	:= 0
Local _nCMFIX	:= 0
Local _aRetorno := {}
Local _aCompSld := {}
/*
ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
ณ		INTERPRETACAO DO E5     	ณ
ณฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤณ                               	ณ
ณUtilize o E5_TIPODOC = "VL"    	ณ
ณ                                	ณ
ณJUROS 		= E5_JUROS - E5_CYACRES	ณ
ณMULTA		= E5_MULTA             	ณ
ณDESCTO		= E5_DESCTO             ณ
ณPAGO		= E5_VALOR              ณ
ณCM      	= E5_CYCMP+E5_CYCMJ		ณ
ณCMATR     	= E5_CYCMATR       		ณ
ณCMFIXA  	= E5_CYCMFP+E5_CYCMFJ	ณ
ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
*/

DbSelectArea("SE5")
SE5->(DbSetOrder(7))
If SE5->(DbSeek(xFilial("SE5") + _cPrefixo + _cContrato))
	While !SE5->(Eof()) .and. SE5->E5_PREFIXO == _cPrefixo .and. SE5->E5_NUMERO == _cContrato 

		// Pagamentos
        if SE5->E5_RECPAG == "R" .and. SE5->E5_TIPODOC == "VL" .and. Empty(SE5->E5_CYESTOR)
			_nJuros		+=	(SE5->E5_VLJUROS-SE5->E5_CYACRES)
			_nMulta		+=	(SE5->E5_VLMULTA-SE5->E5_CYCMATR)
			_nDescto	+=	SE5->E5_VLDESCO
			_nPago 		+= 	SE5->E5_VALOR	
			_nCM		+= 	SE5->E5_CYCMP+SE5->E5_CYCMJ	// Correcao Monetaria
			_nCMATR		+= 	SE5->E5_CYCMATR					// Correcao Monetaria de Atraso
			_nCMFIX		+= 	SE5->E5_CYCMFP+E5_CYCMFJ		// Correcao Monetaria Fixada na Parcela


			aAdd(_aCompSld,{	(SE5->E5_VLJUROS-SE5->E5_CYACRES),;
								(SE5->E5_VLMULTA-SE5->E5_CYCMATR),;
								SE5->E5_VLDESCO,;
								SE5->E5_VALOR,;
								SE5->E5_CYCMP+SE5->E5_CYCMJ,;
								SE5->E5_CYCMATR,;
								SE5->E5_CYCMFP+E5_CYCMFJ,;
								SE5->E5_PARCELA,;
								SE5->E5_DATA,;
								(SE5->E5_VALOR-((SE5->E5_VLJUROS-SE5->E5_CYACRES)+(SE5->E5_VLMULTA-SE5->E5_CYCMATR)+SE5->E5_CYCMATR)),;
								_nPago - (_nJuros+_nMulta+_nCMATR)})

    	EndIf        
    	    	
		SE5->(DbSkip())
	End
Endif                                                 

aAdd(_aRetorno,{_nJuros,_nMulta,_nDescto,_nPago,_nCM,_nCMATR,_nCMFIX,_aCompSld})

RestArea(aArea)   	   	

Return _aRetorno

// ------------------------------------------------------------------------------------------
// Retorna o Valor Pago do Contrato
Template Function StatusProposta(_cProposta,_cStatus)
Local aArea := GetArea()

	// "1" = AMARELO	- Proposta
	// "2" = VERMELHO	- Proposta Bloqueada
	// "3" = VERDE 		- Contrato Gerado
	// "4" = PRETO		- Proposta Cancelada
	// "5" = AZUL		- Contrato Encerrado
	// "6" = MARRON		- Contrato Cancelado

	DbSelectArea("LEB")
	DbSetOrder(1)
	If DbSeek(xFilial("LEB") + _cProposta )
	    RecLock("LEB",.F.)
		LEB->LEB_STATUS := _cStatus
		LEB->(MsunLock())
    EndIf
RestArea(aArea)   	   	        
Return

// -----------------------------------------------------------------------------
// Verifica se o contrato pode ser fechado
Template Function FlagFecha(_cProposta,_cContrato, _bGeraResiduo)
Local _nResiduo := 0, _nResiduoP := 0, _nResiduoJ := 0
Local _bFlagSaldo := .F., _bRetorno := .F., _cPrefixo := space(3)
Local aArea := GetArea()
                      
	//	Busca Saldo
	dbSelectArea("LF7")
	LF7->(DbSetOrder(1))
	LF7->(DbSeek(xFilial("LF7")+_cProposta))
    
 	_cPrefixo := LF7->LF7_PREFIX
 
	SE1->(DbSetOrder(1))
	If SE1->(DbSeek(xFilial("SE1")+_cPrefixo+_cContrato))
		While !SE1->(Eof()) .and.	xFilial("SE1")		== 	SE1->E1_FILIAL		.and.;
									SE1->E1_NUM 		==	_cContrato      	.and.;
									SE1->E1_PREFIXO 	==	_cPrefixo
			if SE1->E1_SALDO > 0
				_bFlagSaldo := .T.
			EndIf
			        
	   		SE1->(DbSkip())
		End
	EndIf
        
	//	Busca Residuo 
	_nResiduo  := 0
	_nResiduoP := 0
	_nResiduoJ := 0
		
	LF8->(DbSetOrder(1))
	If LF8->(DbSeek(xFilial("LF8")+_cProposta))
		While !LF8->(Eof()) .and. LF8->LF8_FILIAL == xFilial("LF8") .and. LF8->LF8_PROPOS == _cProposta
			_nResiduo  += LF8->LF8_RESTOT
			_nResiduoP += LF8->LF8_RESTTP
			_nResiduoJ += LF8->LF8_RESTTJ			
			LF8->(DbSkip())
		End
  	Else
  		_nResiduo  := 0	
  		_nResiduoP := 0	
  		_nResiduoJ := 0	  		
  	Endif
  	
  	// Gera Residuo
  	if _bGeraResiduo
  		if !_bFlagSaldo .AND. _nResiduo > 0 
  	  		T_GeraResiduo(_cPrefixo, _cProposta, _cContrato, _nResiduo, _nResiduoP, _nResiduoJ, dDataBase, (dDataBase + 10), "FIM PARCS.", .F.,"","","","00","00")
			T_ZeraResiduo(_cProposta)
  			_nResiduo  := 0
  			_nResiduoP := 0
  			_nResiduoJ := 0  			
  			_bFlagSaldo := .T.
  		EndIf
  	EndIf
  	
  	
  	if !_bFlagSaldo .AND. _nResiduo = 0
  		_bRetorno := .T.
  	Else
  		_bRetorno := .F.
  	EndIf
RestArea(aArea)   	   	  	
Return _bRetorno


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออหออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGeraResiduoบAutor ณMicrosiga           บ Data ณ  02/01/05   บฑฑ
ฑฑฬออออออออออุอออออออออออสออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณGera Parcela de Residuo                                     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Template Function GeraResiduo(_cPrefixo, _cProposta, _cContrato, _nResiduo, _nResiduoP, _nResiduoJ, _dEmissao, _dVencto, _cOrigem, _bBaixar, _cBanco, _cAgencia, _cConta, _cTipoParc, _cSeq)
Local _cQry       := ""
Local aTitulo     := {}
Local aArea       := GetArea()
Local aVetor      := {}
Local cNatRes     := T_LOTVerNat(3)
Local _cE1_TIPO   := ""
Local _cE1_CYPART := ""
Local cNewParc    := ""
Local cChaveLF8   := ""

DEFAULT _dVencto   := dDataBase + 10
DEFAULT _cSeq      := ""
DEFAULT _cTipoParc := ""

If _dVencto < dDataBase
	_dVencto := dDataBase
EndIf

_cSeq      := Iif(Empty(_cSeq),"00",_cSeq)
_cTipoParc := Iif(Empty(_cTipoParc),"00",_cTipoParc)

cChaveLF8 := Iif(_cSeq != "00",_cProposta + _cSeq, _cProposta )

If Empty(cNatRes)
	Return .F.
EndIf

lMsErroAuto := .F.

DbSelectArea("LEB")
DbSetOrder(1)
If DbSeek(xFilial("LEB")+cChaveLF8)
	 
	// busca a ultima parcela do contrato
	_cQry := "SELECT MAX(E1_PARCELA) NPARC"
	_cQry += " FROM "+RetSqlName("SE1")+" E1"
	_cQry += " WHERE E1.E1_PREFIXO = '"+_cPrefixo+"'"
	_cQry += " AND E1.E1_NUM = '"+_cContrato+"'"
	_cQry += " AND E1.D_E_L_E_T_ <> '*' AND E1.E1_MSFIL = '"+xFilial("LEB")+"'"
	_cQry := ChangeQuery(_cQry)
	dbUseArea(.T., "TOPCONN", TCGENQRY(,,_cQry), "TRB2", .F., .T.)
	TRB2->(DbGoTop())
	cNewParc := Strzero((Val(TRB2->NPARC)+1),3)
	TRB2->(DbCloseArea())       	 

   	SE1->(DbSetOrder(1))
	If SE1->(DbSeek(xFilial("SE1")+_cPrefixo+_cContrato))
		_cE1_TIPO	:= SE1->E1_TIPO
		_cE1_CYPART	:= SE1->E1_CYPART
	EndIf

	aTitulo := {}
	
	// Inclui um titulo de residuo no SE1
   	DbSelectArea("SE1")
	Aadd(aTitulo,{"E1_FILIAL" 	,xFilial("SE1")    		,Nil})
	Aadd(aTitulo,{"E1_PREFIXO"	,_cPrefixo       		,Nil})
	Aadd(aTitulo,{"E1_NUM"    	,_cContrato     	 	,Nil})
	Aadd(aTitulo,{"E1_PARCELA"	,cNewParc	      	 	,Nil})
	Aadd(aTitulo,{"E1_TIPO"   	,_cE1_TIPO	 			,Nil})
	Aadd(aTitulo,{"E1_NATUREZ"	,cNatRes	    		,Nil})
	Aadd(aTitulo,{"E1_CLIENTE"	,LEB->LEB_TITULA	 	,Nil})
	Aadd(aTitulo,{"E1_LOJA"   	,LEB->LEB_LOJA			,Nil})
	Aadd(aTitulo,{"E1_EMISSAO"	,dDataBase	     	 	,Nil})				//_dEmissao
	Aadd(aTitulo,{"E1_VENCTO" 	,_dVencto           	,Nil})
	Aadd(aTitulo,{"E1_VALOR"  	,_nResiduo      	 	,Nil})
	Aadd(aTitulo,{"E1_CYPRICE" 	,_nResiduoJ      	 	,Nil})
	Aadd(aTitulo,{"E1_HIST"   	,"PARC. AUT. RESIDUO - " + _cOrigem ,Nil})
	Aadd(aTitulo,{"E1_VEND1"  	,LEB->LEB_VEND			,Nil})
	Aadd(aTitulo,{"E1_PORCJUR"	,(LEB->LEB_JUROS/30)	,Nil})
	Aadd(aTitulo,{"E1_CYPART"	,_cE1_CYPART  	    	,Nil})
	Aadd(aTitulo,{"E1_CYTIPO" 	,"99"					,Nil})
	Aadd(aTitulo,{"E1_CYCCRES" 	,"N"					,Nil})		
	Aadd(aTitulo,{"E1_CYROTQ" 	,Iif(_bBaixar,"S"," ")	,Nil})		

	MsExecAuto({|x,y|FINA040(x,y)},aTitulo,3)  
	
	If lMsErroAuto 
		Alert("1(CYINVFUN) Erro ao Gerar parcela de Residuo no Contas a Receber! (Pref/Num/Parc: " + _cPrefixo + "/" + _cContrato + "/" + cNewParc + ")") 	
		MostraErro()
	Else 	                                            

		// Grava um novo registro no LF7 para o Residuo
		LF8->(DbSetOrder(1))
		LF8->(DbSeek(xFilial("LF8")+cChaveLF8))

  		Reclock("LF7",.T.)
		LF7->LF7_FILIAL := xFilial("LF7")
		LF7->LF7_PROPOS := _cProposta     
		LF7->LF7_PARCEL := cNewParc
		LF7->LF7_VENCTO := _dVencto       
		LF7->LF7_VALOR  := _nResiduo    
		LF7->LF7_CNDPAG := _cSeq+_cTipoParc
		LF7->LF7_STATUS := "A"
		LF7->LF7_TIPO   := _cE1_TIPO
		LF7->LF7_PREFIX := _cPrefixo      
		LF7->LF7_PRICE  := _nResiduoJ
		LF7->LF7_PRINCI := _nResiduoP
		LF7->LF7_ORIGEM := "R"    
		LF7->(MsUnlock())

		T_MovResiduo(0,0,0,(_nResiduo*-1),(_nResiduoP*-1),(_nResiduoJ*-1),0,0,0,_cContrato,SE1->E1_PARCELA,_dVencto,_cTipoParc,"RESID",0,_cSeq)

   		// Baixa do Titulo de Renogociacao		       	
		If _bBaixar

			aVetor	:= {	{"E1_PREFIXO"		,_cPrefixo         	,Nil},;
  							{"E1_NUM"		 	,_cContrato        	,Nil},;
							{"E1_PARCELA"	 	,cNewParc 			,Nil},;
							{"E1_TIPO"	    	,_cE1_TIPO         	,Nil},;
							{"AUTMOTBX"	    	,"NOR"             	,Nil},;
							{"AUTDTBAIXA"	 	,dDataBase         	,Nil},;
							{"AUTDTCREDITO" 	,dDataBase         	,Nil},;
							{"AUTHIST"	    	,'BAIXA AUT. RESIDUO - ' + _cOrigem ,Nil},;
							{"AUTVALREC"	 	,_nResiduo         	,Nil},;
							{"AUTBANCO"			,_cBanco			,Nil},;
							{"AUTAGENCIA"		,_cAgencia			,Nil},;
							{"AUTCONTA"			,_cConta			,Nil}}
   	   	  		
			MSExecAuto({|x,y| fina070(x,y)},aVetor,3)

			If lMsErroAuto
				Alert("2(CYINVFUN) Erro ao Baixar parcela de Residuo no Contas a Receber! (Pref/Num/Parc: " + _cPrefixo + "/" + _cContrato + "/" + cNewParc + ")")
				MostraErro()
			EndIf
		EndIf
	EndIf
EndIf

RestArea(aArea)   	   	
Return lMsErroAuto
                     
// ----------------------------------------------------------------------------------      
// Zera Residuo do Z8
Template Function ZeraResiduo(_cProposta)
Local aArea := GetArea()
LF8->(DbSetOrder(1))
If LF8->(DbSeek(xFilial("LF8")+_cProposta))
	While !LF8->(Eof()) .and. LF8->LF8_FILIAL == xFilial("LF8") .and. LF8->LF8_PROPOS == _cProposta  
  		RecLock("LF8",.F.)
		LF8->LF8_RESTOT  := 0
		LF8->LF8_RESTTP  := 0
		LF8->LF8_RESTTJ  := 0			
		LF8->(MsunLock())
		LF8->(DbSkip())
 	EndDo
Endif                
RestArea(aArea)  	
Return

// Historico do Movimento de residuo
Template Function MovResiduo(_nCMMes, _nCMMesP, _nCMMesJ,_nResAc, _nResAcP, _nResAcJ,_nCMAc, _nCMAcP, _nCMAcJ,_cContrato,_cParcela,_dCorrecao,_cTipo,_cIndice,_nIndice,_nSeq)
Local aArea    := GetArea()

DbSelectArea("LFG")
RecLock("LFG",.T.)
LFG->LFG_FILIAL  := xFilial("LFG")
LFG->LFG_PARCEL  := _cParcela
LFG->LFG_CONTRA  := _cContrato
LFG->LFG_TIPO    := _cTipo
LFG->LFG_BASECO  := _dCorrecao
LFG->LFG_DTCORR  := dDataBase
LFG->LFG_INDICE  := _cIndice
LFG->LFG_VALIND  := _nIndice

LFG->LFG_CORRME  := _nCMMes		// Res Mes
LFG->LFG_CMPMES  := _nCMMesP
LFG->LFG_CMJMES  := _nCMMesJ

LFG->LFG_RESIAC  := _nResAc		// Res Acum
LFG->LFG_RESACP  := _nResAcP	// + _nCMAcJ
LFG->LFG_RESACJ  := _nResAcJ 	// - _nCMAcJ

LFG->LFG_CORRAC  := _nCMAc  		// CM Res Ant
LFG->LFG_CMACP   := _nCMAcP
LFG->LFG_CMACJ   := _nCMAcJ

LFG->LFG_SEQ     := _nSeq
LFG->(MsUnLock())

RestArea(aArea)

Return

// Descricao do Historico de Renegociacao
Template Function DescHistRen(_nHistRen)
Local _cDescricao := ""

Do Case
	Case _nHistRen == 101 	// CESSAO
		_cDescricao := "Cessao"
	Case _nHistRen == 102	// ADITIVO
		_cDescricao := "Aditivo"
	Case _nHistRen == 103	// DISTRATO
		_cDescricao := "Distrato"
	Case _nHistRen == 104	// QUITACAO
		_cDescricao := "Quitacao"
	Case _nHistRen == 105	// VENCIMENTO
		_cDescricao := "Vencimento"
EndCase

Return(_cDescricao)

// Descricao do Status da Proposta
Template Function DescStatus(_cStatus)
//Local aStatus := {"Proposta","Proposta Bloqueada","Contrato Gerado","Proposta Cancelada","Contrato Encerrado","Contrato Cancelado"}
Local aStatus := {"PROPOSTA","PROPOSTA BLOQUEADA","CONTRATO GERADO","PROPOSTA CANCELADA","CONTRATO ENCERRADO","CONTRATO CANCELADO"}
Return(aStatus[Val(_cStatus)])

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณLOTVerNat บAutor  ณMicrosiga           บ Data ณ  10/18/04   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Busca naturezas para geracao de operacoes finamceiras.     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Template Function LOTVerNat(nFat)
Local aNatu    := Array(3) 
Local cRet     := ""
DEFAULT nFat   := 0

If nFat >= 0 .And. nFat <=3
	aNatu[1] := SuperGetMV("MV_LOTNAT1",,"#ERRO#")
	aNatu[2] := SuperGetMV("MV_LOTNAT2",,"#ERRO#")
	aNatu[3] := SuperGetMV("MV_LOTNAT3",,"#ERRO#")
Else
	MsgAlert("Foi informado um parametro invแlido na fun็ใo LOTVerNat!")
	Return ""
EndIf

If nFat == 0 .Or. nFat == 1
	SED->(DbSetOrder(1))
	If !SED->(DbSeek(xFilial("SED")+aNatu[1]))
		MsgAlert("A natureza " + aNatu[1] + " informada em MV_LOTNAT1 nใo estแ cadastrada!")
		Return ""
	EndIf
	If !SED->(DbSeek(xFilial("SED")+aNatu[2]))
		MsgAlert("A natureza " + aNatu[2] + " informada em MV_LOTNAT2 nใo estแ cadastrada!")
		Return ""
	EndIf
	If !SED->(DbSeek(xFilial("SED")+aNatu[3]))
		MsgAlert("A natureza " + aNatu[3] + " informada em MV_LOTNAT3 nใo estแ cadastrada!")
		Return ""
	EndIf
EndIf

cRet := Iif(nFat <> 0, aNatu[nFat], "Ok.")

Return cRet

Template Function ValTPSES(cTipo)
Local cSESTipos := GetSESTipos({||SES->ES_LOTVALI })
DEFAULT cTipo := "###"

If !(cTipo $ cSESTipos)
	MsgAlert("Tipo invแlido para contratos.")
	Return .F.
EndIf

Return .T.
