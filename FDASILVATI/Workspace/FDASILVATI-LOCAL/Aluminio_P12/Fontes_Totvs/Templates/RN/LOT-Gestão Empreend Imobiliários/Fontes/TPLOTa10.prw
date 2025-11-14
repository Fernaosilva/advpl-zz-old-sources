#include "APWizard.ch"
//Extras
#xtranslate bSETGET(<uVar>) => { | u | If( PCount() == 0, <uVar>, <uVar> := u ) }
#xcommand DEFAULT <uVar1> := <uVal1> ;
[, <uVarN> := <uValN> ] => ;
<uVar1> := If( <uVar1> == nil, <uVal1>, <uVar1> ) ;;
[ <uVarN> := If( <uVarN> == nil, <uValN>, <uVarN> ); ]

//Pula Linha
#Define CTRL Chr(13)+Chr(10)

#Include "rwmake.ch"
#include "TOPCONN.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณCYINVA10  บAutor  ณCarlos A. Gomes Jr. บ Data ณ  14/04/03   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณCorrecao monetaria dos valores da venda                     บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Template de Gestใo de Empreendimentos Imobiliแrios         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Template Function CYINVA10()

Local oWizard, oPanel, oGet1, oGet2, oGet3, oGet4, oGet5, oMeter
Local nActual      := 0
Local cHist        := ""
Local lAvanca      := .F.
Local _lProcessado := .F.
Local _cUltCorr    := GetMV("MV_CYULTCM")
Local _cMes        := Left(_cUltCorr,2)
Local _cAno        := Substr(_cUltCorr,3,4)
Local _cContDe     := Space(6)
Local _cContAte    := "ZZZZZZ"

Local cText :=	'Este programa irแ realizar a corre็ใo monetแria'+;
' do grupo de contratos selecionado e para o m๊s informado'+;
' na pr๓xima tela de parโmetros, com base no arquivo de ํndices e taxas.'+;
'.' + CTRL + CTRL + CTRL + ;
'Para continuar clique em avan็ar.'

ChkTemplate("LOT")

Private _dCorrecao, _dDtResid
Private _nVlrReaj       := 0, _nIndice := 0
Private _nSaldo         := 0, _nSaldoP := 0, _nSaldoJ := 0
Private _nSaldoP2       := 0, _nSaldoJ2 := 0
Private	_nPrincipal     := 0, _nPrice	:= 0
Private _nTOTAL         := 0 // Variavel auxiliar para desdobramento do CMP e CMJ

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณInicializacao do Wizardณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
DEFINE WIZARD oWizard TITLE "Corre็ใo Monetแria" ;
HEADER 'Gestใo de Empreendimentos Imobiliแrios.' ;
MESSAGE 'Processo de atualiza็ใo da Corre็ใo Monetแria.' TEXT cText NEXT {|| .T.} FINISH {|| .T.} PANEL

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณPrimeiro Panel - Parametrizacao ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
CREATE PANEL oWizard HEADER "Dados para corre็ใo:" ;
MESSAGE 'Informe os dados para a corre็ใo monetแria.' ;
BACK {|| .T. } NEXT {|| lAvanca  } FINISH {|| .T. } PANEL
oPanel := oWizard:GetPanel(2)

TSay():New(05,08,{|| "Digite o primeiro contrato :" },oPanel,,,,,,.T.)
TSay():New(20,08,{|| "Digite o ๚ltimo contrato :" },oPanel,,,,,,.T.)
TSay():New(35,08,{|| "M๊s :" },oPanel,,,,,,.T.)
TSay():New(50,08,{|| "Ano :" },oPanel,,,,,,.T.)

oGet1 := TGet():New(03,120, bSETGET(_cContDe),oPanel,80,10,"@!",,,,,,,.T.,,,,.T.,,,,,"LEB",)
oGet2 := TGet():New(18,120, bSETGET(_cContAte),oPanel,80,10,"@!",,,,,,,.T.,,,,.T.,,,,,"LEB",)
oGet3 := TGet():New(33,120, bSETGET(_cMes),oPanel,80,10,,{|| '_cMes >= "01" .and. _cMes <= "12"'},,,,,,.T.,,,,.T.,,,,,,)
oGet4 := TGet():New(48,120, bSETGET(_cAno),oPanel,80,10,,{|| 'Empty(_cAno)'},,,,,,.T.,,,,.T.,,,,,,)

TSay():New(65,08,{|| 'Clique em "Processa" para iniciar o processo.'},oPanel,,,,,,.T.)

TSay():New(75,08,{|| "Hist๓rico de processamento :"},oPanel,,,,,,.T.)
oGet5 := TMultiGet():New(85,08, bSETGET(cHist),oPanel,220,25,,,,,,.T.,,,,,,,,,,,)
TButton():New(90,240,"&Processa", oPanel,{|| lAvanca := ProcCorr(_cMes,_cAno,_cContDe,_cContAte,@oMeter,@cHist) },40,13,,,,.T.,,,,{|| !lAvanca },,)

TSay():New(113,08,{|| "Andamento do Processamento :"},oPanel,,,,,,.T.)
oMeter := TMeter():New( 123,08, bSETGET(nActual),, oPanel, 240,10,,.T.,,,,,,,,)
oMeter:nTotal:=50

ACTIVATE WIZARD oWizard CENTER

Return NIL

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณProcCorr  บAutor  ณCarlos A. Gomes Jr. บ Data ณ  03/03/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณPROCESSA A CORRECAO MONETARIA DAS PARCELAS                  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function ProcCorr(_cMes,_cAno,_cContDe,_cContAte,oMeter,cHist)

Local _lFlagParcResid := .T.
Local _cQry, _cContrato, _cProposta, _DtVctoRes, _cConj, _MesAnoAnt, _cPrefixo, nLF8Recno
Local _lParcRes    := .T.
Local _cVenctoReal := Space(6)
Local lResiduo     := .T.
Local aCMCusto     := {}
Local cCoCusto     := ""
Local cPropCus     := ""
Local aCusLotes    := {}
Local nICM1        := 0
Local nICM2        := 0
Local nCMCusto     := 0
Local nCMCusOr     := 0
Local lHist        := .F.
Local nMeter       := 1
Local aRetCM       := {}
Local _lAtuDtCorr  := .T.	// Controla a atualizacao da data de correcao
Local _lCMResTota  := .T.	// Controla a CM sobre o Restota do Conjunto sem parcelas em aberto que nao geraram parcelas no financeiro de residuo
Local _ValResP     := 0
Local _ValResJ     := 0
Local nResacuT     := 0
Local nResacuJ     := 0
Local aAcuJur      := {}

Private _cUltIndice
Private _nResMes    := 0, _nResMesP    := 0, _nResMesJ    	:= 0
Private _nResAtr 	:= 0, _nResAtrP 	:= 0, _nResAtrJ 	:= 0
Private _nResCM   	:= 0, _nResCMP   	:= 0, _nResCMJ   	:= 0

_dCorrecao := StoD(_cAno+_cMes+"01")  // Data da correcao. 1 dia do mes/ano escolhido

cHist += "Verificando Contratos..." + CTRL
oMeter:Set(nMeter)

// SELECIONA O CONTRATO, CONJUNTO, PARCELAS DO CONTRATO E PARCELAS DO FINANCEIRO.
_cQry := "SELECT LEB_PROPOS,LEB_CONTRA,LEB.R_E_C_N_O_ LEBRECNO,"
_cQry += "LF8_DTCORR,LF8_INDICE,LF8_RESIDU,LF8_PRICE,LF8_PERCEN,LF8_SEQ,LF8_TIPO,LFD_INTERV,LF8_DTRESI,LF8_FATORP,LF8.R_E_C_N_O_ LF8RECNO,"
_cQry += "LF7_PARCEL,LF7_VALOR,LF7_VENCTO,LF7_STATUS,LF7_ORIGEM,"
_cQry += "E1_NUM,E1_SALDO,E1_PARCELA,E1_PREFIXO,E1_TIPO,E1_CYPART,E1_VALOR,E1_CYPRICE,E1.R_E_C_N_O_ E1RECNO"
_cQry += " FROM "+RetSqlName("LEB")+" LEB,"+RetSqlName("LF8")+" LF8,"+RetSqlName("LF7")+" LF7,"+RetSqlName("SE1")+" E1,"+RetSqlName("LFD")+" LFD"

_cQry += " WHERE LEB.LEB_FILIAL = '"+xFilial("LEB")+"'"
_cQry += " AND LEB.LEB_CONTRA BETWEEN '"+_cContDe+"' AND '"+_cContAte+"'"  // Contratos a considerar
_cQry += " AND LEB.LEB_STATUS = '3'"
_cQry += " AND LEB.D_E_L_E_T_ <> '*'"

_cQry += " AND	LFD.LFD_COD = LF8.LF8_TIPO"

_cQry += " AND LF8.LF8_FILIAL = '"+xFilial("LF8")+"'"
_cQry += " AND LF8.LF8_PROPOS = LEB.LEB_PROPOS"
_cQry += " AND LF8.LF8_DTCORR < '"+DtoS(_dCorrecao)+"'"
//_cQry += " AND LF8.LF8_INDICE <> '"+SPACE(06)+"'"
_cQry += " AND LF8.D_E_L_E_T_ <> '*'"

_cQry += " AND LF7.LF7_FILIAL = '"+xFilial("LF7")+"'"
_cQry += " AND LF7.LF7_PROPOS = LEB.LEB_PROPOS"
_cQry += " AND SUBSTRING(LF7.LF7_CNDPAG,1,2) = LF8.LF8_SEQ"
_cQry += " AND SUBSTRING(LF7.LF7_CNDPAG,3,2) = LF8.LF8_TIPO"
_cQry += " AND LF7.D_E_L_E_T_ <> '*'"

_cQry += " AND E1.E1_MSFIL = '"+xFilial("LEB")+"'"
_cQry += " AND E1.E1_PREFIXO = LF7.LF7_PREFIX"
_cQry += " AND E1.E1_NUM = LEB.LEB_CONTRA"
_cQry += " AND E1.E1_PARCELA = LF7.LF7_PARCEL"
_cQry += " AND E1.D_E_L_E_T_ <> '*'"
_cQry += " ORDER BY LEB.LEB_CONTRA,LF8.LF8_SEQ, E1.E1_PARCELA"   //Contrato+sequencia de parcelas+no. da parcela

_cQry := ChangeQuery(_cQry)
dbUseArea(.T., "TOPCONN", TCGENQRY(,,_cQry), "TRB", .F., .T.)
TRB->(DbGoTop())

_cContrato      := TRB->LEB_CONTRA
_cProposta      := TRB->LEB_PROPOS
nLF8Recno       := TRB->LF8RECNO
_cConj          := TRB->LF8_SEQ
_lProcessado    := .F.
_cPrefixo       := TRB->E1_PREFIXO
lResiduo        := (TRB->LF8_RESIDU == "S")

_lFlagParcResid := ChkDtResid(_cMes,_cAno)

While !TRB->(Eof())
	_lProcessado := .T.
	If nMeter > 50
		nMeter := 1
	Else
		nMeter++
	EndIf
	cHist += "Contrato "+TRB->LEB_CONTRA+"       Parcela "+TRB->LF7_PARCEL + CTRL
	oMeter:Set(nMeter)

	If Empty(TRB->LF8_INDICE) .And. TRB->LF7_ORIGEM != "R"

		T_AproJurMes(_cMes,_cAno,TRB->E1RECNO,TRB->LF8RECNO,TRB->LFD_INTERV,@aAcuJur)
		TRB->(DbSkip())
		Loop

    Else

		// CACULA A DATA DE ACORDO COM O INDICE
		AAD->(DbSetOrder(1))
		If AAD->(DbSeek(xFilial("AAD")+TRB->LF8_INDICE))
			_cUltIndice := StoD(_cAno+_cMes+"01") + Val(AAD->AAD_CYDIAS)
		Else
			MsgAlert("O Indice ("+Alltrim(TRB->LF8_INDICE)+") do contrato "+TRB->LEB_CONTRA+" parcela "+;
				TRB->E1_PARCELA+" conjunto "+TRB->LF8_SEQ+" nใo cadastrado. Verifique.")
			Exit
		EndIf
		
		// TABELA DE INDICES DE CORRECAO
		AAE->(DbSetOrder(1))
		If AAE->(DbSeek(xFilial("AAE")+TRB->LF8_INDICE+DtoS(_cUltIndice)))
			_nIndice := AAE->AAE_INDICE * Iif(AAE->AAE_SINAL == "2", -1, 1)
		Else
			MsgAlert("O Indice do contrato "+TRB->LEB_CONTRA+" ("+Alltrim(TRB->LF8_INDICE)+") de "+Dtoc(_cUltIndice)+") nao cadastrado. Verifique.")
			Exit
		Endif
		
		// CALCULO DO FATOR DA CM PRINCIPAL E CM JUROS
		_nPrincipal := (TRB->E1_VALOR - TRB->E1_CYPRICE)
		_nPrice     := TRB->E1_CYPRICE
		
		//Atualiza vetor por conjunto de contrato para utiliza็ใo em custos
		If AScan(aCMCusto,{|x| x[1] == TRB->LEB_PROPOS .And. x[2] == TRB->LEB_CONTRA .And. x[3] == TRB->LF8_SEQ }) == 0
			AAdd(aCMCusto,{TRB->LEB_PROPOS,TRB->LEB_CONTRA,TRB->LF8_SEQ,TRB->LF8_PERCEN,_nIndice})
		EndIf
		
		//Posiciona SE1
		SE1->(DbGoTo(TRB->E1RECNO))
		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณNAO GERA RESIDUO - Corrige diretamente na parcela normais ou oriundas de residuo ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		If !lResiduo .Or. TRB->LF7_ORIGEM == "R"
			
			If SE1->E1_SALDO > 0
				// GRAVA HISTORICO DE CM POR PARCELA NO ARQUIVO LF9
				aRetCM := GravaHistCM(TRB->LF8_RESIDU,"A",_cAno,_cMes)
				RecLock("SE1",.F.)
				SE1->E1_ACRESC	+= Round(aRetCM[3],2)
				SE1->E1_SDACRES	+= Round(aRetCM[3],2)
				SE1->E1_CYCMP	+= Round(aRetCM[4],2)
				SE1->E1_CYCMJ	+= Round((Round(aRetCM[3],2)-Round(aRetCM[4],2)),2)
				SE1->E1_CYDTCOR := _cUltIndice
				SE1->(MsunLock())
			EndIf
			
			If _lAtuDtCorr
				_lAtuDtCorr:=AtualDtCorr()
			EndIf
			
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Acumula residuo para geracao da parcela residual ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		Else
			
			// BUSCA O VENCTO DA ULTIMA PARCELA DO CONJUNTO
			_cQry := "SELECT MAX(LF7_VENCTO) VENCTO"
			_cQry += " FROM "+RetSqlName("LF7")+" LF7"
			_cQry += " WHERE LF7.LF7_PROPOS = '"+TRB->LEB_PROPOS+"'"
			_cQry += " AND SUBSTRING(LF7_CNDPAG,1,2) = '"+TRB->LF8_SEQ+"'"
			_cQry += " AND LF7.D_E_L_E_T_ <> '*' AND LF7.LF7_FILIAL = '"+xFilial("LF7")+"'"
			_cQry := ChangeQuery(_cQry)
			dbUseArea(.T., "TOPCONN", TCGENQRY(,,_cQry), "TRB6", .F., .T.)
			TRB6->(DbGoTop())
			_dUltParcVencto := TRB6->VENCTO
			TRB6->(DbCloseArea())
			
			// DATA DA CM MENOR QUE A DATA DA ULTIMA PARCELA DO CONTRATO
			// NESSE CASO TRATA RESIDUO
			If (_cAno+_cMes) <= Substr(_dUltParcVencto,1,6)
				
				If SE1->E1_SALDO > 0
					
					// PARCELA EM ATRASO ou DO MES
					If Substr(Dtos(SE1->E1_VENCREA),1,6) <= (_cAno+_cMes)
						
						LF8->(DbGoTo(TRB->LF8RECNO))
						// GRAVA HISTORICO DA CM POR PARCELA
						aRetCM := GravaHistCM(TRB->LF8_RESIDU,"A",_cAno,_cMes)
						
						_nResMes  	:= Round(aRetCM[3],2)
						_nResMesP 	:= Round(aRetCM[4],2)
						_nResMesJ 	:= _nResMes - _nResMesP
						
						_nSaldo   	:= Round(SE1->E1_CYCMP+SE1->E1_CYCMJ+_nResMes,2)
						_nSaldoP 	:= Round(_nResMesP + SE1->E1_CYCMP,2)
						_nSaldoJ 	:= _nSaldo - _nSaldoP
						
						_nResCM 	:= Round((LF8->LF8_RESTOT * (_nIndice/100)),2)
						_nResCMP 	:= Round((LF8->LF8_RESTTP * (_nIndice/100)),2)
						_nResCMJ 	:= _nResCM - _nResCMP

						nResacuT    := Round((_nSaldo  + LF8->LF8_RESTOT  + _nResCM + _nResAtr),2)
						nResacuJ    := Round((_nSaldoJ + LF8->LF8_RESTTJ + _nResAtrJ),2)

						If !Substr(Dtos(SE1->E1_VENCREA),1,6) == (_cAno+_cMes) //Atrazo
							_nResAtr    += _nSaldo
							_nResAtrP   += (_nSaldo - _nSaldoJ)
							_nResAtrJ   += _nSaldoJ
						EndIf

						RecLock("LF8",.F.)
						LF8->LF8_RESACU	:= nResacuT
						LF8->LF8_RESACP	:= nResacuT - nResacuJ
						LF8->LF8_RESACJ	:= nResacuJ
						LF8->LF8_PARBAS	:= SE1->E1_PARCELA
						LF8->(MsunLock())
						
						RecLock("SE1",.F.)
						SE1->E1_CYCMP  	:= 0
						SE1->E1_CYCMJ  	:= 0
						SE1->E1_CYDTCOR	:= _cUltIndice
						SE1->(MsunLock())
						
						// GRAVA MOVIMENTO DE RESIDUO
						If !Substr(Dtos(SE1->E1_VENCREA),1,6) == (_cAno+_cMes) //Atrazo
							T_MovResiduo(_nSaldo,_nSaldoP,_nSaldoJ,(LF8->LF8_RESTOT+_nResAtr),(LF8->LF8_RESTTP+_nResAtrP),(LF8->LF8_RESTTJ+_nResAtrJ), 0,0,0, SE1->E1_NUM, SE1->E1_PARCELA, _dCorrecao, LF8->LF8_TIPO, LF8->LF8_INDICE, _nIndice, LF8->LF8_SEQ)
						Else
							T_MovResiduo(_nSaldo,_nSaldoP,_nSaldoJ,LF8->LF8_RESACU,LF8->LF8_RESACP,LF8->LF8_RESACJ,0,0,0,	SE1->E1_NUM, SE1->E1_PARCELA,_dCorrecao,LF8->LF8_TIPO, LF8->LF8_INDICE, _nIndice, LF8->LF8_SEQ)
						EndIf
						_lCMResTota := .F.
						
					// PARCELA NAO DO MES
					Else
						aRetCM := GravaHistCM(TRB->LF8_RESIDU,"A",_cAno,_cMes) // Historico da correcao por parcela
						RecLock("SE1",.F.)
						SE1->E1_CYCMP   += Round(aRetCM[4],2)
						SE1->E1_CYCMJ   += Round(Round(aRetCM[3],2)-Round(aRetCM[4],2),2)
						SE1->E1_CYDTCOR := _cUltIndice
						SE1->(MsunLock())
						_nSaldoP2 := SE1->E1_CYCMP
						_nSaldoJ2 := SE1->E1_CYCMJ
					Endif
					
				EndIf
				
				If _lAtuDtCorr
					_lAtuDtCorr:=AtualDtCorr()
				EndIf
				
			// DATA DA CM MAIOR QUE A DATA DA ULTIMA PARCELA DO CONTRATO
			// NESSE CASO NAO TRATA RESIDUO, SOMENTE ACUMULA A CM NA PARCELA
			Else
				// PARCELA EM ABERTO
				If SE1->E1_SALDO > 0
					// HISTORICO DA CM POR PARCELA
					aRetCm := GravaHistCM(TRB->LF8_RESIDU,"E",_cAno,_cMes)
					RecLock("SE1",.F.)
					If SE1->E1_ACRESC == SE1->E1_CYCMP + SE1->E1_CYCMJ + SE1->E1_CYCMFP + SE1->E1_CYCMFJ + ;
										 SE1->E1_CYCCMP + SE1->E1_CYCCMJ + SE1->E1_CYCCMFP + SE1->E1_CYCCMFJ
						SE1->E1_ACRESC	+= Round(aRetCM[3],2)
						SE1->E1_SDACRES	+= Round(aRetCM[3],2)
					EndIf
					SE1->E1_CYCMP += Round(aRetCM[4],2)
					SE1->E1_CYCMJ += Round(Round(aRetCM[3],2)-Round(aRetCM[4],2),2)
					SE1->E1_CYDTCOR	:= _cUltIndice
					SE1->(MsunLock())
				Else
					If _lCMResTota
						_lCMResTota := CMRestota(TRB->LEB_PROPOS,TRB->LF8_SEQ,SE1->E1_PREFIXO,SE1->E1_NUM,aRetCM)
					EndIf
				EndIf
				
				If _lAtuDtCorr
					_lAtuDtCorr:=AtualDtCorr()
				EndIf
				
			EndIf
			
			// VERIFICA A NCESSIDADE DE CRIAR A PARCELA DE RESIDUO
			If _lFlagParcResid
				_cVenctoReal := Substr(Dtos(SE1->E1_VENCREA),1,6)
			Else
				_cVenctoReal := (_cAno+_cMes)
			EndIf
			
			If Substr(TRB->LF8_DTRESI,1,6) <= (_cAno+_cMes) .AND. _lParcRes .AND. _cVenctoReal >= (_cAno+_cMes)
				
				GravaLF8(nLF8Recno)
				_dDtResid := TRB->LF8_DTRESI
				
				// VERIFICA A NECESSIDADE DE CORRIGIR O SALDO DE RESIDUO DO CONJUNTO
				_cQry := "SELECT LF8_RESTOT, LF8_RESTTP, LF8_RESTTJ, LF8_DTCORR, LF8_SEQ,"
				_cQry += " LF8_TIPO, LF8_DTRESI, LF8_INDICE"
				_cQry += " FROM "+RetSqlName("LF8")+" LF8"
				_cQry += " WHERE LF8.D_E_L_E_T_ <> '*' AND LF8.LF8_FILIAL = '"+xFilial("LF8")+"'"
				_cQry += " AND LF8.LF8_PROPOS = '"+_cProposta+"'"
				_cQry += " AND LF8.LF8_SEQ = '"+TRB->LF8_SEQ+"'"
				_cQry += " AND LF8.LF8_TIPO = '"+TRB->LF8_TIPO+"'"
				_cQry += " AND LF8.LF8_RESTOT <> 0"
				_cQry += " AND LF8.LF8_RESIDU = 'S'"
				_cQry += " ORDER BY LF8.LF8_SEQ"   //Contrato+sequencia de parcelas+no. da parcela
				
				_cQry := ChangeQuery(_cQry)
				DbUseArea(.T., "TOPCONN", TCGENQRY(,,_cQry), "TRB7", .F., .T.)
				TRB7->(DbGoTop())
				
				While !TRB7->(Eof())
					_cQry := "SELECT LFG_CORRME"
					_cQry += " FROM "+RetSqlName("LFG")+" ZG"
					_cQry += " WHERE ZG.D_E_L_E_T_ <> '*' AND ZG.LFG_FILIAL = '"+xFilial("LFG")+"'"
					_cQry += " AND ZG.LFG_CONTRA = '"+_cContrato+"'"
					_cQry += " AND SUBSTRING(ZG.LFG_BASECO,1,6) = '"+Substr(TRB7->LF8_DTCORR,1,6)+"'"
					_cQry += " AND ZG.LFG_SEQ = '"+TRB7->LF8_SEQ+"'"
					_cQry += " AND ZG.LFG_TIPO = '"+TRB7->LF8_TIPO+"'"
					
					_cQry := ChangeQuery(_cQry)
					dbUseArea(.T., "TOPCONN", TCGENQRY(,,_cQry), "TRB8", .F., .T.)
					
					TRB8->(DbGoTop())
					If TRB8->(Eof())
						AtuCMLF8(_cProposta,_cContrato)
					EndIf
					TRB8->(DbCloseArea())
					
					TRB7->(DbSkip())
				EndDo
				TRB7->(DbCloseArea())
				
				AtuCorrAcu(_cContrato,_cMes,_cAno,_cProposta)
				
				// PARCELA DE RESIDUO
				ParcResiduo(TRB->LEBRECNO,nLF8Recno,@_ValResP,@_ValResJ)
				
				_nSaldo  	:= 0
				_nSaldoP  	:= 0
				_nSaldoJ  	:= 0
				_nSaldoP2   := 0
				_nSaldoJ2   := 0
				_lParcRes 	:= .F.
			EndIf
			
		EndIf
	EndIf

	If TRB->LF7_ORIGEM != "R"
		T_AproJurMes(_cMes,_cAno,TRB->E1RECNO,TRB->LF8RECNO,TRB->LFD_INTERV,@aAcuJur)
	EndIf

	TRB->(DbSkip())
	
	// QUEBRA DO CONTRATO
	If TRB->(Eof()) .Or. TRB->LEB_CONTRA <> _cContrato
		
		If lResiduo
			// CORRIGE SALDO DO RESIDUO
			If _lCMResTota
				_lCMResTota := CMRestota(_cProposta,_cConj,_cPrefixo,_cContrato,aRetCM)
			EndIf
			
			// Verifica a necessidade de Corrigir o Saldo de Residuo
			_cQry := "SELECT LF8_RESTOT, LF8_RESTTP, LF8_RESTTJ, LF8_DTCORR, LF8_SEQ, LF8_TIPO, LF8_DTRESI, LF8_INDICE"
			_cQry += " FROM "+RetSqlName("LF8")+" LF8"
			_cQry += " WHERE LF8.D_E_L_E_T_ <> '*' AND LF8.LF8_FILIAL = '"+xFilial("LF8")+"'"
			_cQry += " AND LF8.LF8_PROPOS = '"+_cProposta+"'"
			_cQry += " AND LF8.LF8_DTCORR = '"+DTOS(_dCorrecao)+"'"
			_cQry += " AND LF8.LF8_INDICE <> '"+SPACE(06)+"'"  // tem indice de correcao
			_cQry += " AND LF8.LF8_RESTOT <> 0"
			_cQry += " AND LF8.LF8_RESIDU = 'S'"
			_cQry += " ORDER BY LF8.LF8_SEQ"   //Contrato+sequencia de parcelas+no. da parcela
			
			_cQry := ChangeQuery(_cQry)
			dbUseArea(.T., "TOPCONN", TCGENQRY(,,_cQry), "TRB7", .F., .T.)
			TRB7->(DbGoTop())
			
			While !TRB7->(Eof())
				
				_cQry := "SELECT LFG_CORRME"
				_cQry += " FROM "+RetSqlName("LFG")+" ZG"
				_cQry += " WHERE ZG.D_E_L_E_T_ <> '*' AND ZG.LFG_FILIAL = '"+xFilial("LFG")+"'"
				_cQry += " AND ZG.LFG_CONTRA = '"+_cContrato+"'"
				_cQry += " AND SUBSTRING(ZG.LFG_BASECO,1,6) = '"+Substr(TRB7->LF8_DTCORR,1,6)+"'"
//				_cQry += " AND ZG.LFG_BASECO = '"+TRB7->LF8_DTCORR+"'"
				_cQry += " AND ZG.LFG_SEQ = '"+TRB7->LF8_SEQ+"'"
				_cQry += " AND ZG.LFG_TIPO = '"+TRB7->LF8_TIPO+"'"
				
				_cQry := ChangeQuery(_cQry)
				dbUseArea(.T., "TOPCONN", TCGENQRY(,,_cQry), "TRB8", .F., .T.)
				TRB8->(DbGoTop())
				
				if TRB8->(Eof())
					AtuCMLF8(_cProposta,_cContrato)
				EndIf
				TRB8->(DbCloseArea())
				TRB7->(DbSkip())
			EndDo
			
			TRB7 ->(DbCloseArea())
			
			// ATUALIZA AS PARCELAS EM ABERTO COM O VALOR RESIDUAL
			GravaLF8(nLF8Recno)
			
			// ATUALIZA CM ACUMULADA
			AtuCorrAcu(_cContrato,_cMes,_cAno,_cProposta)
			
			If _ValResP + _ValResJ <> 0
				If nMeter > 50
					nMeter := 1
				Else
					nMeter++
				EndIf
				cHist += "Atualizando Parcelas no Financeiro..." + CTRL
				oMeter:Set(nMeter)
				AtualParc(_cContrato,_cConj,_ValResP,_ValResJ)
			Endif
			
		EndIf
		
		_cContrato      := TRB->LEB_CONTRA
		_cProposta      := TRB->LEB_PROPOS
		nLF8Recno       := TRB->LF8RECNO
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
			If _lCMResTota
				_lCMResTota := CMRestota(_cProposta,_cConj,_cPrefixo,_cContrato,aRetCM)
			EndIf
			
			// Verifica a necessidade de Corrigir o Saldo de Residuo
			_cQry := "SELECT LF8_RESTOT, LF8_RESTTP, LF8_RESTTJ, LF8_DTCORR, LF8_SEQ, LF8_TIPO, LF8_DTRESI, LF8_INDICE"
			_cQry += " FROM "+RetSqlName("LF8")+" LF8"
			_cQry += " WHERE LF8.D_E_L_E_T_ <> '*' AND LF8.LF8_FILIAL = '"+xFilial("LF8")+"'"
			_cQry += " AND LF8.LF8_PROPOS = '"+_cProposta+"'"
			_cQry += " AND LF8.LF8_DTCORR = '"+DTOS(_dCorrecao)+"'"
			_cQry += " AND LF8.LF8_INDICE <> '"+SPACE(06)+"'"  // tem indice de correcao
			_cQry += " AND LF8.LF8_RESTOT <> 0"
			_cQry += " AND LF8.LF8_RESIDU = 'S'"
			_cQry += " ORDER BY LF8.LF8_SEQ"   //Contrato+sequencia de parcelas+no. da parcela
			
			_cQry := ChangeQuery(_cQry)
			dbUseArea(.T., "TOPCONN", TCGENQRY(,,_cQry), "TRB7", .F., .T.)
			TRB7->(DbGoTop())
			
			While !TRB7->(Eof())
				
				_cQry := "SELECT LFG_CORRME"
				_cQry += " FROM "+RetSqlName("LFG")+" ZG"
				_cQry += " WHERE ZG.D_E_L_E_T_ <> '*' AND ZG.LFG_FILIAL = '"+xFilial("LFG")+"'"
				_cQry += " AND ZG.LFG_CONTRA = '"+_cContrato+"'"
				_cQry += " AND SUBSTRING(ZG.LFG_BASECO,1,6) = '"+Substr(TRB7->LF8_DTCORR,1,6)+"'"
//				_cQry += " AND ZG.LFG_BASECO = '"+TRB7->LF8_DTCORR+"'"
				_cQry += " AND ZG.LFG_SEQ = '"+TRB7->LF8_SEQ+"'"
				_cQry += " AND ZG.LFG_TIPO = '"+TRB7->LF8_TIPO+"'"
				
				_cQry := ChangeQuery(_cQry)
				dbUseArea(.T., "TOPCONN", TCGENQRY(,,_cQry), "TRB8", .F., .T.)
				TRB8->(DbGoTop())
				
				If TRB8->(Eof())
					AtuCMLF8(_cProposta,_cContrato)
				EndIf
				TRB8->(DbCloseArea())
				
				TRB7->(DbSkip())
				
			EndDo
			
			TRB7 ->(DbCloseArea())
			
			// ATUALIZA AS PARCELAS EM ABERTO COM O VALOR RESIDUAL
			GravaLF8(nLF8Recno)

			// ATUALIZA CM ACUMULADA
			AtuCorrAcu(_cContrato,_cMes,_cAno,_cProposta)
			
			If _ValResP + _ValResJ <> 0
				If nMeter > 50
					nMeter := 1
				Else
					nMeter++
				EndIf
				cHist += "Atualizando Parcelas no Financeiro..." + CTRL
				oMeter:Set(nMeter)
				AtualParc(_cContrato,_cConj,_ValResP,_ValResJ)
			Endif
			
		EndIf
		
		_lParcRes       := .T.
		_lCMResTota	    := .T.
		nLF8Recno       := TRB->LF8RECNO
		_cConj          := TRB->LF8_SEQ
		lResiduo        := (TRB->LF8_RESIDU == "S")
		_lFlagParcResid := ChkDtResid(_cMes,_cAno)
		_nResAtr        := 0
		_nResAtrP       := 0
		_nResAtrJ       := 0
		_lAtuDtCorr	    := .T.
		
	Endif
EndDo
TRB->(DbCloseArea())

If Len(aAcuJur) > 0
	AEval(aAcuJur,{|x,y| GravJAA(x[1],x[2]) })
EndIf

If Len(aCMCusto) > 0
	cHist += "Atualiza correcao dos custos..." + CTRL
	//Atualiza correcao dos custos
	For nICM1 := 1 To Len(aCMCusto)
		If nMeter > 50
			nMeter := 1
		Else
			nMeter++
		EndIf
		oMeter:Set(nMeter)
		//Vetores:
		//aCMCusto  {TRB->LEB_PROPOS,TRB->LEB_CONTRA,TRB->LF8_SEQ,TRB->LF8_PERCEN,_nIndice}
		//aCusLotes {LE8->LE8_COD,LE8->LE8_SLDCST,LE8->LE8_CSTORC,LE8->LE8_AREA,%de area}
		//Busca Lotes e custos atuais no contrato
		If cPropCus != aCMCusto[nICM1,1] .And. cCoCusto != aCMCusto[nICM1,2]
			cPropCus  := aCMCusto[nICM1,1]
			cCoCusto  := aCMCusto[nICM1,2]
			aCusLotes := T_GetCusPro(cPropCus)
		EndIf
		
		For nICM2 := 1 To Len(aCusLotes)
			LE8->(DbSetOrder(1))
			If LE8->(DbSeek(xFilial("LE8")+aCusLotes[nICM2,1])) .And. aCusLotes[nICM2,6]
				nCMCusto := (aCusLotes[nICM2,2] * (aCMCusto[nICM1,4] / 100)) * (aCMCusto[nICM1,5] / 100) // * (aCusLotes[nICM2,5] / 100))
				nCMCusOr := (aCusLotes[nICM2,3] * (aCMCusto[nICM1,4] / 100)) * (aCMCusto[nICM1,5] / 100) // * (aCusLotes[nICM2,5] / 100))
				RecLock("LE8",.F.)
				LE8->LE8_SLDCST += nCMCusto
				LE8->LE8_CSTORC += nCMCusOr
				LE8->LE8_CMTCST += nCMCusto + nCMCusOr
				LE8->LE8_CMSCST += nCMCusto + nCMCusOr
				MsUnLock()
				
				LFA->(DbSetOrder(3))
				// LFA_FILIAL+LFA_IMOVEL+LFA_TIPO+LFA_FORNEC+LFA_LOJAFO
				lHist := LFA->(DbSeek(xFilial("LFA") + aCusLotes[nICM2,1] + "CMCUST" + DtoS(_dCorrecao) ))
				RecLock("LFA",!lHist)
				LFA->LFA_FILIAL := xFilial("LFA")
				LFA->LFA_IMOVEL := aCusLotes[nICM2,1]
				LFA->LFA_TIPO   := "CMCUST"
				LFA->LFA_FORNEC := Left(DtoS(_dCorrecao),6)
				LFA->LFA_LOJAFO := Right(DtoS(_dCorrecao),2)
				LFA->LFA_DATA   := dDataBase
				LFA->LFA_DTMOVM := _dCorrecao
				LFA->LFA_BASE   := aCusLotes[nICM2,2] + aCusLotes[nICM2,3]
				LFA->LFA_CUSTO  += nCMCusto + nCMCusOr
				MsUnLock()
				
			EndIf
		Next
	Next
EndIf

// ATUALIZA O PARAMENTO COM A DATA DA ULTIMA CM RODADA
DbSelectArea("SX6")
DbSetOrder(1)
If DbSeek(xFilial("SX6")+"MV_CYULTCM")
	RecLock("SX6",.F.)
	Replace X6_CONTEUD with _cMes+_cAno
	SX6->(MsUnLock())
Endif

If _lProcessado
	MsgInfo("Processo finalizado com Sucesso. Acompanhe pelo hist๓rico.")
	cHist += "Processo finalizado com Sucesso." + CTRL
Else
	cHist += "Nenhum Contrato Processado!" + CTRL
	MsgAlert("Nenhum Contrato Processado!")
EndIf

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออหออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGravaHistCMบAutor ณMicrosiga           บ Data ณ  01/31/05   บฑฑ
ฑฑฬออออออออออุอออออออออออสออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ ACUMULA O HISTORICO DA CM DO MES E ACUMULADO               บฑฑ
ฑฑบ          ณ GERA PARCELA RESIDUAL SE NECESSARIO, BASEANDO-SE NA        บฑฑ
ฑฑบ          ณ DATA DE VENCTO DO RESIDUO                                  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function GravaHistCM(_cResiduo, _cPosicao,_cAno,_cMes)
Local aArea := GetArea()
Local nBasT := 0
Local nBasP := 0
Local nCmT  := 0
Local nCmP  := 0

SE1->(DbGoTo(TRB->E1RECNO))

//RETIRADO PARA CONSIDERAR CM FIXADA NA PARCELA EM ATRAZO.
If !Empty(SE1->E1_BAIXA)
	nBasT := nBasP := SE1->E1_SALDO + SE1->E1_SDACRES
Else
	nBasT := SE1->E1_SALDO+SE1->E1_CYCMFP+SE1->E1_CYCMFJ+SE1->E1_CYCMP+SE1->E1_CYCMJ
	If Substr(DTOS(SE1->E1_VENCREA),1,6) >= _cAno+_cMes //EM ATRAZO.
		nBasP := (SE1->E1_SALDO-SE1->E1_CYPRICE)+SE1->E1_CYCMFP+SE1->E1_CYCMP+SE1->E1_CYJAA
	Else
		nBasP := nBasT
	EndIf
EndIf

nCmT            := nBasT*(_nIndice/100)
nCmP            := nBasP*(_nIndice/100)

DbSelectArea("LF9")
RecLock("LF9",.T.)
LF9->LF9_FILIAL  := xFilial("LF9")
LF9->LF9_NUM     := SE1->E1_NUM
LF9->LF9_PARCEL  := SE1->E1_PARCELA
LF9->LF9_PREFIX  := SE1->E1_PREFIXO
LF9->LF9_DTBAS   := _dCorrecao
LF9->LF9_DTCM    := dDataBase
LF9->LF9_BASCM   := Round(nBasT,2)
LF9->LF9_BASCMP  := Round(nBasP,2)
LF9->LF9_BASCMJ  := Round(nBasT,2)-Round(nBasP,2)
LF9->LF9_CM      := Round(nCmT,2)
LF9->LF9_CMP     := Round(nCmP,2)
LF9->LF9_CMJ     := Round(nCmT,2)-Round(nCmP,2)
LF9->LF9_INDICE  := _nIndice
LF9->LF9_TIPOIND := TRB->LF8_INDICE
LF9->LF9_RESIDU  := TRB->LF8_RESIDU
LF9->LF9_SEQ     := TRB->LF8_SEQ
LF9->LF9_TIPO    := SE1->E1_CYTIPO
LF9->(MsUnLock())

RestArea(aArea)
Return {nBasT,nBasP,nCmT,nCmP}

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออหออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณParcResiduoบAutor ณMicrosiga           บ Data ณ  02/02/05   บฑฑ
ฑฑฬออออออออออุอออออออออออสออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณGERA PARCELA RESIDUAL                                       บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function ParcResiduo(nLEBRecno,nLF8Recno,_ValResP,_ValResJ)
Local aArea        := GetArea()
Local _nValor      := 0
Local _nValorP     := 0
Local _nValorJ     := 0
Local _lMsgErro    := .T.
Local _dVenctoResi := ctod("")
Local _cDia        := "00"
Local _nMes        := 0
Local _nAno        := 0
Local _xx          := 0
Local _dUltVencto  := STOD("  /  /  ")

// VALOR DO RESIDUO DO CONJUNTO
LEB->(DbGoTo(nLEBRecno))
LF8->(DbGoTo(nLF8Recno))
_nValor  := LF8->LF8_RESTOT
_nValorP := LF8->LF8_RESTTP
_nValorJ := LF8->LF8_RESTTJ
_ValResP := LF8->LF8_RESTTP
_ValResJ := LF8->LF8_RESTTJ 

If _nValor > 0
	// GERA PARCELA DE RESIDUO NO FINANCEIRO
	_lMsgErro := T_GeraResiduo(TRB->E1_PREFIXO, TRB->LEB_PROPOS, TRB->LEB_CONTRA, _nValor, _nValorP, _nValorJ, LF8->LF8_DTRESI, LF8->LF8_DTRESI, "CORRECAO", .F., "", "", "",LF8->LF8_TIPO,LF8->LF8_SEQ)
EndIf

If _nValor > 0 .And. _lMsgErro
	MsgAlert("Tํtulo de resํduo nใo gerado!")
Else
	// REPOSICIONA A DATA DE VENCTO DO RESIDUO E ZERA O RESIDUO ACUMULADO
	// DATA DE VENCTO DO RESIDUO BASEADO NA DATA DO RESIDUO + A QUANTIDADE DE PARCELAS QUE ACUMULA RESIDUO
	LF8->(DbGoTo(nLF8Recno))		
	_dVenctoResi := LF8->LF8_DTRESI
	_cDia        := Strzero(Day(_dVenctoResi),2)
	_nMes        := Month(_dVenctoResi)
	_nAno        := Year(_dVenctoResi)
	For _xx := 1 to LF8->LF8_PARCRE
		_nMes += 1
		If _nMes > 12
			_nMes := 1
			_nAno += 1
		EndIf
	Next
	
	_dVenctoResi := StoD(Str(_nAno,4)+Strzero(_nMes,2)+ _cDia)
	
	// BUSCA A ULTIMA DATA DE VENTCO DAS PARCELAS DO CONTRATO
	_cQry := "SELECT MAX(LF7_VENCTO) VENCTO"
	_cQry += " FROM "+RetSqlName("LF7")+" LF7"
	_cQry += " WHERE LF7.LF7_PROPOS = '"+TRB->LEB_PROPOS+"'"
	_cQry += " AND LF7.D_E_L_E_T_ <> '*' AND LF7.LF7_FILIAL = '"+xFilial("LF7")+"'"
	
	_cQry := ChangeQuery(_cQry)
	dbUseArea(.T., "TOPCONN", TCGENQRY(,,_cQry), "TRB5", .F., .T.)
	TRB5->(DbGoTop())
	_dUltVencto := STOD(VENCTO)
	TRB5->(DbCloseArea())
	
	// AJUSTA A NOVA DATA DO RESIDUO CASO SEJA MAIOR QUE A DATA DA ULTIMA PARCELA DO CONTRATO.
	If _dUltVencto < _dVenctoResi
		_dVenctoResi := _dUltVencto
	EndIf
	
	// ZERA RESIDUO NO CONJUNTO
	If _nValor > 0
		If 	_nSaldo <> 0
			_ValResP := _nSaldoP
			_ValResJ := _nSaldoJ
		Else
			_ValResP := _nSaldoP2
			_ValResJ := _nSaldoJ2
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
Endif

RestArea(aArea)
Return NIL


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAtualParc บAutor  ณMicrosiga           บ Data ณ  02/02/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณATUALIZA A SOMA DO RESIDUO ACUMULADO NA PARCELAS EM ABERTO  บฑฑ
ฑฑบ          ณDO FINANCEIRO - SE1                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function AtualParc(_cContrato,_cConj,_ValResP,_ValResJ)
Local aArea  := GetArea()
Local _cQry  := ""
Local nReCMP := 0
Local nReCMJ := 0

_cQry := "SELECT LEB_PROPOS,LEB_CONTRA,LF8_DTCORR,LF8_INDICE,LF8_RESIDU,LF8_PRICE,LF8_SEQ,LF8_DTRESI,"
_cQry += "E1_VALOR,E1_NUM,E1_SALDO,E1_PARCELA,E1_PREFIXO,E1_TIPO,E1_CYPART,"
_cQry += "LF7_PARCEL,LF7_VALOR,LF7_VENCTO,LF7_STATUS,LF7_ORIGEM"
_cQry += " FROM "+RetSqlName("LEB")+" LEB,"+RetSqlName("LF7")+" LF7,"+RetSqlName("LF8")+" LF8,"+RetSqlName("SE1")+" E1"
_cQry += " WHERE LEB.D_E_L_E_T_ <> '*' AND LEB.LEB_FILIAL = '"+xFilial("LEB")+"'"
_cQry += " AND LEB.LEB_CONTRA = '"+_cContrato+"'"
_cQry += " AND E1.D_E_L_E_T_ <> '*' AND E1.E1_MSFIL = '"+xFilial("LEB")+"'"
_cQry += " AND E1.E1_SALDO = E1_VALOR AND E1.E1_NUM = LEB.LEB_CONTRA"
_cQry += " AND SUBSTRING(E1.E1_VENCREA,1,6) > '"+SUBSTR(_dDtResid,1,6)+"'"
_cQry += " AND LF7.D_E_L_E_T_ <> '*' AND LF7.LF7_FILIAL = '"+xFilial("LF7")+"'"
_cQry += " AND LEB.LEB_PROPOS = LF7.LF7_PROPOS AND LF7.LF7_PARCEL = E1.E1_PARCELA"
_cQry += " AND LF7.LF7_PREFIX = E1.E1_PREFIXO"
_cQry += " AND LF7.LF7_ORIGEM <> 'R'"
_cQry += " AND LF8.D_E_L_E_T_ <> '*' AND LF8.LF8_FILIAL = '"+xFilial("LF8")+"'"
_cQry += " AND LEB.LEB_PROPOS = LF8.LF8_PROPOS AND LF8.LF8_SEQ = '"+_cConj+"'"
_cQry += " AND LF8.LF8_TIPO = SUBSTRING(LF7.LF7_CNDPAG,3,2)"
_cQry += " ORDER BY LEB.LEB_CONTRA,LF8.LF8_SEQ,E1.E1_PARCELA"

_cQry := ChangeQuery(_cQry)
dbUseArea(.T., "TOPCONN", TCGENQRY(,,_cQry), "TRB3", .F., .T.)
TRB3->(DbGoTop())
While TRB3->(!EOF())
	SE1->(DbSetOrder(1))
	If SE1->(DbSeek(xFilial("SE1")+TRB3->E1_PREFIXO+TRB3->E1_NUM+TRB3->E1_PARCELA))
		nReCMP := SE1->E1_CYCMP
		nReCMJ := SE1->E1_CYCMJ

		RecLock("SE1",.F.)
		SE1->E1_ACRESC 	+= _ValResP+_ValResJ
		SE1->E1_SDACRES	+= _ValResP+_ValResJ
		SE1->E1_CYCMFP  += nReCMP	//Round(_ValResP,2)
		SE1->E1_CYCMFJ  += nReCMJ	//Round(_ValResJ,2)
		SE1->E1_CYCMP 	:= 0		// -= Round(_ValResP,2)
		SE1->E1_CYCMJ 	:= 0		// -= Round(_ValResJ,2)
		SE1->(MsunLock())
	Endif
	TRB3->(DbSkip())
End
TRB3->(DbCloseArea())

RestArea(aArea)
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออหออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAtualDtCorrบAutor ณCarlos A. Gomes Jr. บ Data ณ  01/31/05   บฑฑ
ฑฑฬออออออออออุอออออออออออสออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ ATUALIZA A DATA DA PROXIMA CM DO CONJUNTO DE PARCELAS - LF8บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function AtualDtCorr()
Local aArea := GetArea()

LF8->(DbGoTo(TRB->LF8RECNO))
RecLock("LF8",.F.)
LF8->LF8_DTCORR := T_CalcDtCorr(StoD(TRB->LF8_DTCORR),LF8->LF8_INDICE)
LF8->(MsUnLock())

RestArea(aArea)
Return .F.


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGravaLF8  บAutor  ณMicrosiga           บ Data ณ  02/01/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณATUALIZA SALDO DE RESIDUO NO CONJUNTO DAS PARCELAS - LF8    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function GravaLF8(nLF8Recno)

LF8->(DbGoto(nLF8Recno))
RecLock("LF8",.F.)
LF8->LF8_RESTOT  := Round(LF8->LF8_RESACU,2)
LF8->LF8_RESTTP  := Round(LF8->LF8_RESACP,2)
LF8->LF8_RESTTJ  := Round(LF8->LF8_RESACJ,2)
LF8->(MsUnLock())
_nResMes  := 0
_nResMesP := 0
_nResMesJ := 0

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAtuCorrAcuบAutor  ณCarlos A. Gomes Jr. บ Data ณ  02/01/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณATUALIZA A CORRECAO MONETARIA ACUMULADA DO ULTIMO PERIODO   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function AtuCorrAcu(_cContrato,_cMes,_cAno,_cProposta)
Local aArea 		:= GetArea()
Local _cQry 		:= ""
Local _dUltCorrecao := space(8)
Local _dAtuCorrecao := space(8)
Local nCMACT        := 0
Local nCMACJ        := 0

_dAtuCorrecao := DTOS(_dCorrecao)

If Val(_cMes) = 1
	_dUltCorrecao := DTOS(STOD(strzero(Val(_cAno)-1,4)+"1201"))
Else
	_dUltCorrecao := DTOS(STOD(_cAno+strzero(Val(_cMes)-1,2)+"01"))
EndIf

// busca o ultimo numero sequencial do movimento de residuo do contrato.
_cQry := "SELECT LFG_SEQ, MAX(LFG_PARCEL) PARCELA"
_cQry += " FROM "+RetSqlName("LFG")+" ZG"
_cQry += " WHERE ZG.LFG_CONTRA = '"+_cContrato+"'"
_cQry += " AND SUBSTRING(ZG.LFG_BASECO,1,6) = '"+Substr(_dAtuCorrecao,1,6)+"'"
_cQry += " AND ZG.D_E_L_E_T_ <> '*' AND ZG.LFG_FILIAL = '"+xFilial("LFG")+"'"
_cQry += " GROUP BY LFG_SEQ"

_cQry := ChangeQuery(_cQry)
dbUseArea(.T., "TOPCONN", TCGENQRY(,,_cQry), "TRB4", .F., .T.)
TRB4->(DbGoTop())

Do While TRB4->(!EOF())
	
	aValQry := QryCMRes(_cContrato,_dUltCorrecao)

	_cQry := "SELECT LFG.R_E_C_N_O_ RLFG, LF8.R_E_C_N_O_ RLF8 FROM "+RetSQLName("LFG")+" LFG, "+RetSQLName("LF8")+" LF8" 
	_cQry += " WHERE LFG.LFG_CONTRA = '"+_cContrato+"'"
	_cQry += " AND SUBSTRING(LFG.LFG_BASECO,1,6) = '"+Substr(_dAtuCorrecao,1,6)+"'"
	_cQry += " AND LFG.LFG_SEQ = '"+TRB4->LFG_SEQ+"'"
	_cQry += " AND LFG.LFG_PARCEL = '"+TRB4->PARCELA+"'"
	_cQry += " AND LFG.LFG_CORRME <> 0"
	_cQry += " AND LFG.D_E_L_E_T_ <> '*' AND LFG.LFG_FILIAL = '"+xFilial("LFG")+"'"
	_cQry += " AND LF8.LF8_PROPOS = '"+_cProposta+"' AND LF8.LF8_SEQ = '"+TRB4->LFG_SEQ+"'"
	_cQry += " AND LF8.D_E_L_E_T_ <> '*' AND LF8.LF8_FILIAL = '"+xFilial("LF8")+"'"
	
	_cQry := ChangeQuery(_cQry)
	dbUseArea(.T., "TOPCONN", TCGENQRY(,,_cQry), "TMPL", .F., .T.)
	TMPL->(DbGoTop())
	
	Do While TMPL->(!Eof())

		LF8->(DbGoTo(TMPL->RLF8))
		LFG->(DbGoTo(TMPL->RLFG))
		nCMACT        := (LFG->LFG_VALIND / 100) * aValQry[1]
		nCMACJ        := (LFG->LFG_VALIND / 100) * aValQry[3]
		RecLock("LFG",.F.)
		LFG->LFG_CORRAC := nCMACT
		LFG->LFG_CMACP  := nCMACT - nCMACJ
		LFG->LFG_CMACJ  := nCMACJ
		If LFG->LFG_RESIAC != LF8->LF8_RESACU
			LFG->LFG_RESIAC += nCMACT
			LFG->LFG_RESACP += nCMACT - nCMACJ
			LFG->LFG_RESACJ += nCMACJ
		EndIf
		MsUnLock()

		TMPL->(DbSkip())
		
	EndDo
	TMPL->(DbCloseArea())
	TRB4->(DbSkip())
EndDo
TRB4->(DbCloseArea())

RestArea(aArea)

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณChkDtResidบAutor  ณMicrosiga           บ Data ณ  02/01/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณVERIFICA A DATA DE VENCIMENTO DAS PARCELAS PARA GERAR       บฑฑ
ฑฑบ          ณA PARCELA DE RESIDUO                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function ChkDtResid(_cMes,_cAno)
Local lRet := .T.

If Substr(TRB->LF8_DTRESI,1,6) <= (_cAno+_cMes)
	
	// VERIFICA SE A PARCELA DE RESIDUO DEVE SER GERADO NESTE MOMENTO
	_cQry := "SELECT E1_VENCREA"
	_cQry += " FROM "+RetSqlName("SE1")+" E1, "+RetSqlName("LF7")+" LF7"
	
	_cQry += " WHERE E1.E1_MSFIL = '"+xFilial("LEB")+"'"
	_cQry += " AND E1.E1_PREFIXO = '"+TRB->E1_PREFIXO+"'"
	_cQry += " AND E1.E1_NUM = '"+TRB->E1_NUM+"'"
	_cQry += " AND SUBSTRING(E1.E1_VENCREA,1,6) >= '"+(_cAno+_cMes)+"'"
	_cQry += " AND E1.D_E_L_E_T_ <> '*'"
			
	_cQry += " AND E1.E1_PARCELA = LF7.LF7_PARCEL"
	_cQry += " AND SUBSTRING(LF7.LF7_CNDPAG,1,2) = '"+TRB->LF8_SEQ+"'"
	_cQry += " AND LF7.LF7_PROPOS = '"+TRB->LEB_PROPOS+"'"
	_cQry += " AND LF7.D_E_L_E_T_ <> '*' AND LF7.LF7_FILIAL = '"+xFilial("LF7")+"'"
	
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
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ F U N C A O ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ZERA VARIAVEIS NA QUEBRA DO CONTRATO
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function ZeraVar()
_nVlrReaj 		:= 0
_nIndice 		:= 0
_nSaldo 		:= 0
_nSaldoP 		:= 0
_nSaldoJ 		:= 0
_nSaldoP2 		:= 0
_nSaldoJ2       := 0
_nPrincipal 	:= 0
_nPrice			:= 0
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
Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ F U N C A O ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
VERIFICA A NECESSIDADE DE CORRIGIR O SALDO DO RESIDUO, CASO NAO TENHA SOFRIDO
DURANTE O PROCESSAMENTO DO CONJUNTO
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function CMRestota(_cProposta,_cSeq,_cPrefixo,_cNum,aRetCM)

// APLICA CM NO SALDO DE RESIDUO DO CONJUNTO

LF8->(DbSetOrder(1))
If LF8->(DbSeek(xFilial("LF8")+_cProposta+_cSeq))
	
	If LF8->LF8_RESTOT > 0
		_nResMes  	:= Round(LF8->LF8_RESTOT *(_nIndice/100),2)
		_nResMesP 	:= Round(LF8->LF8_RESTTP *(_nIndice/100),2)
		_nResMesJ 	:= _nResMes - _nResMesP
		
		// ATUALIZA RESIDUO DO CONJUNTO
		RecLock("LF8",.F.)
		LF8->LF8_RESACU	+= _nResMes
		LF8->LF8_RESACP	+= _nResMesP
		LF8->LF8_RESACJ	+= _nResMesJ
		LF8->(MsunLock())

		// GRAVA MOVIMENTO DE RESIDUO
		T_MovResiduo(0,0,0,LF8->LF8_RESACU,LF8->LF8_RESACP,LF8->LF8_RESACJ,_nResMes,_nResMesP,_nResMesJ,_cNum, "", _dCorrecao, LF8->LF8_TIPO, LF8->LF8_INDICE, _nIndice, _cSeq)
	EndIf
	
EndIf

Return .F.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAtuCMLF8  บAutor  ณCarlos A. Gomes Jr. บ Data ณ  04/08/04   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Reajusta o Contrato LF8 com a correcao monetaria.          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function AtuCMLF8(_cProposta,_cContrato)
Local _cQry    := ""

_nResCM  := Round((TRB7->LF8_RESTOT*(_nIndice/100)),2)
_nResCMP := Round((TRB7->LF8_RESTTP*(_nIndice/100)),2)
_nResCMJ := _nResCM - Round((TRB7->LF8_RESTTP*(_nIndice/100)),2)

_cQry := "SELECT R_E_C_N_O_ FROM " + RetSQLName("LF8")+" LF8"
_cQry += " WHERE LF8.D_E_L_E_T_ <> '*' AND LF8.LF8_FILIAL = '"+xFilial("LF8")+"'"
_cQry += " AND LF8.LF8_PROPOS = '"+_cProposta+"'"
_cQry += " AND LF8.LF8_SEQ = '"+TRB7->LF8_SEQ+"'"
_cQry += " AND LF8.LF8_TIPO = '"+TRB7->LF8_TIPO+"'"
_cQry += " AND LF8.LF8_RESTOT <> 0"
_cQry += " AND LF8.LF8_RESIDU = 'S'"
_cQry := ChangeQuery(_cQry)
DbUseArea(.T., "TOPCONN", TCGENQRY(,,_cQry), "TRBL", .F., .T.)

TRBL->(DbGoTop())
Do While !TRBL->(Eof())
	LF8->(DbGoTo(TRBL->R_E_C_N_O_))
	RecLock("LF8",.F.)
	LF8->LF8_RESACU += _nResCM
	LF8->LF8_RESACP += _nResCMP
	LF8->LF8_RESACJ += _nResCMJ
	LF8->LF8_RESTOT += _nResCM
	LF8->LF8_RESTTP += _nResCMP
	LF8->LF8_RESTTJ += _nResCMJ
	MSUnlock()
	TRBL->(DbSkip())
EndDo
TRBL->(DbCloseArea())

T_MovResiduo(0,0,0,(TRB7->LF8_RESTOT+_nResCM),(TRB7->LF8_RESTTP+_nResCMP),(TRB7->LF8_RESTTJ+_nResCMJ),_nResCM,_nResCMP,_nResCMJ,_cContrato,"",_dCorrecao,TRB7->LF8_TIPO,TRB7->LF8_INDICE,_nIndice, LF8->LF8_SEQ)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณQryCMRes  บAutor  ณCarlos A. Gomes Jr. บ Data ณ  02/02/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFun็ใo que substitui as querys de verificacao de valor de   บฑฑ
ฑฑบ          ณresiduo.                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function QryCMRes(_cContrato,_dUltCorrecao)
Local _cQry := ""
Local aRet  := Array(3)

_cQry := "SELECT LFG_RESIAC,LFG_RESACJ,LFG_RESACP"
_cQry += " FROM "+RetSqlName("LFG")+" ZG1"

_cQry += " WHERE ZG1.LFG_CONTRA = '"+_cContrato+"'"
_cQry += " AND ZG1.LFG_SEQ = '"+TRB4->LFG_SEQ+"'"
_cQry += " AND SUBSTRING(ZG1.LFG_BASECO,1,6) = '"+Substr(_dUltCorrecao,1,6)+"'"
_cQry += " AND UPPER(ZG1.LFG_INDICE) NOT LIKE 'RESID'"	// Inclusao em 05/02/04
_cQry += " AND ZG1.LFG_PARCEL ="
_cQry += " (SELECT MAX(ZG2.LFG_PARCEL) FROM "+RetSqlName("LFG")+" ZG2 "
_cQry += " WHERE ZG2.LFG_CONTRA = '"+_cContrato+"'"
_cQry += " AND ZG2.LFG_SEQ = '"		+TRB4->LFG_SEQ+"'"
_cQry += " AND SUBSTRING(ZG2.LFG_BASECO,1,6) = '"+Substr(_dUltCorrecao,1,6)+"'"
_cQry += " AND ZG2.D_E_L_E_T_ <> '*' AND ZG2.LFG_FILIAL = '"+xFilial("LFG")+"')"
_cQry += " AND ZG1.D_E_L_E_T_ <> '*' AND ZG1.LFG_FILIAL = '"+xFilial("LFG")+"'"

_cQry := ChangeQuery(_cQry)
DbUseArea(.T., "TOPCONN", TCGENQRY(,,_cQry), "TMPL", .F., .T.)
aRet[1] := Iif(!TMPL->(Eof()),TMPL->LFG_RESIAC,0)
aRet[2] := Iif(!TMPL->(Eof()),TMPL->LFG_RESACP,0)
aRet[3] := Iif(!TMPL->(Eof()),TMPL->LFG_RESACJ,0)
TMPL->(DbCloseArea())

Return aRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGetCusPro บAutor  ณCarlos A. Gomes Jr. บ Data ณ  10/26/04   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Funcao de busca custo dos lotes de uma proposta.           บฑฑ
ฑฑบ          ณ Parametro 1- N. Proposta                                   บฑฑ
ฑฑบ          ณ Retorno Vetor:                                             บฑฑ
ฑฑบ          ณ           1 - Codigo do lote                               บฑฑ
ฑฑบ          ณ           2 - Saldo do Custo                               บฑฑ
ฑฑบ          ณ           3 - Saldo custo Orcado                           บฑฑ
ฑฑบ          ณ           4 - Area do Lote                                 บฑฑ
ฑฑบ          ณ           5 - % de metragem do lote no contrato            บฑฑ
ฑฑบ          ณ           6 - Data livre para correcao (T,F)               บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Template Function GetCusPro(cPropCus)
Local aRet       := {}
Local nATot      := 0
Local dDtIniCor  := SuperGetMv("MV_LOTDTCM")

DEFAULT cPropCus := ""

If Empty(cPropCus)
	MsgAlert("Nใo foi informada uma proposta!")
	Return aRet
EndIf

LE8->(DbSetOrder(1))
LEC->(DbSetOrder(1))
If !LEC->(DbSeek(xFilial("LEC")+cPropCus))
	MsgAlert("Nใo foram encontrados lotes na proposta " + cPropCus)
	Return aRet
EndIf

Do While !LEC->(Eof()) .And. xFilial("LEC")+cPropCus == LEC->LEC_FILIAL+LEC->LEC_PROPOS
	//Localiza Empreendimento
	If LE8->(DbSeek(xFilial("LE8")+LEC->LEC_IMOVEL))
		AAdd(aRet,{ LE8->LE8_COD,LE8->LE8_SLDCST,LE8->LE8_CSTORC,LE8->LE8_AREA,0,(LE8->LE8_AQUISI >= dDtIniCor) })
	Else
		MsgAlert("Problemas ao tentar localizar o im๓vel "+LEC->LEC_IMOVEL+". Verifique!")
	EndIf
	LEC->(DbSkip())
EndDo

If Len(aRet) > 0
	AEval(aRet,{|x,y| nATot += x[4] })
	AEval(aRet,{|x,y| aRet[y,5] := (x[4]*100)/nAtot })
EndIf

Return aRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAproJurMesบAutor  ณCarlos A. Gomes Jr. บ Data ณ  02/14/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณVerifica, calcula e executa funcao de gravacao de           บฑฑ
ฑฑบ          ณde apropriacao de juros para contabilidade.                 บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Template Function AproJurMes(cMes,cAno,nRecTit,nRecLF8,nInterv,aAcuJur,lBx)

Local cQryE1    := ""
Local aArea     := GetArea()
Local aAreaSe1  := SE1->(GetArea())
Local cVencReal := ""
Local nJurApro  := 0
Local nJrMes    := 0
Local nParOpen  := 0
Local nAcuProx  := 0

DEFAULT lBx     := .F.
DEFAULT aAcuJur := {}

SE1->(DbGoto(nRecTit))
cVencReal := StrZero(Year(SE1->E1_VENCREA),4)+StrZero(Month(SE1->E1_VENCREA),2)

LF8->(DbGoTo(nRecLF8))
nJrMes    := Round((1+LF8->LF8_FATORP/100)^(1/12)-1,6)

Do Case
	Case nInterv == 1
		If (cVencReal == cAno+cMes .And. Empty(SE1->E1_CYDTJAA)) .Or. lBx

			nJurApro := Round(SE1->E1_CYPRICE + SE1->E1_CYCMJ + SE1->E1_CYCCMJ + SE1->E1_CYCMFJ + SE1->E1_CYCCMFJ - SE1->E1_CYJAA , 2)
			If LF8->LF8_RESIDU == "S" .And. SE1->E1_CYCMJ + SE1->E1_CYCCMJ == 0
				nJurApro += Posicione("LFG",3,xFilial("LFG")+SE1->E1_NUM+SE1->E1_PARCELA,"LFG_CMJMES")
			EndIf
			If nJurApro != 0
				GravAproJur(nJurApro,lBx)
			Else
				RecLock("SE1",.F.)
				If !lBx
					SE1->E1_CYDTJAA := dDataBase
				EndIf
				MsUnLock()			
			EndIf
			
		EndIf

	Case nInterv > 1 
	
		If cVencReal >= cAno+cMes .And. (Empty(SE1->E1_CYDTJAA) .Or. cAno+cMes >= Left(DtoS(SE1->E1_CYDTJAA),6))
			nJurApro := (SE1->E1_VALOR - SE1->E1_CYPRICE) + SE1->E1_CYCMP + SE1->E1_CYCCMP + SE1->E1_CYCMFP + SE1->E1_CYJAA
			If LF8->LF8_RESIDU == "S" .And. SE1->E1_CYCMJ + SE1->E1_CYCCMJ == 0
				nJurApro += Posicione("LFG",3,xFilial("LFG")+SE1->E1_NUM+SE1->E1_PARCELA,"LFG_CMPMES")
				nAcuProx := Posicione("LFG",3,xFilial("LFG")+SE1->E1_NUM+SE1->E1_PARCELA,"LFG_CMJMES")
			EndIf
			nJurApro := Round( nJurApro * nJrMes,2)

			If nJurApro != 0
				GravAproJur(nJurApro,lBx)
			EndIf
			
			If cVencReal == cAno+cMes .Or. lBx
			
				nAcuProx += SE1->E1_CYPRICE + SE1->E1_CYCMJ + SE1->E1_CYCMFJ - SE1->E1_CYJAA
				
				If nAcuProx != 0
					cQryE1 := "SELECT COUNT(SE1.R_E_C_N_O_) TOTAL FROM "+RetSqlName("SE1")+" SE1, "+RetSqlName("LF7")+" LF7 "
					cQryE1 += "WHERE SE1.E1_NUM = '"+SE1->E1_NUM+"' AND SE1.E1_PREFIXO = '"+SE1->E1_PREFIXO+"' AND SE1.E1_SALDO > 0 AND "
					cQryE1 += "SE1.E1_PARCELA = LF7.LF7_PARCEL AND SUBSTRING(SE1.E1_VENCREA,1,6) > '"+cAno+cMes+"' AND "
					cQryE1 += "LF7.LF7_PROPOS = '"+LF8->LF8_PROPOS+"' AND SUBSTRING(LF7.LF7_CNDPAG,1,2) = '"+LF8->LF8_SEQ+"' AND "
					cQryE1 += "SE1.D_E_L_E_T_ <> '*' AND LF7.D_E_L_E_T_ <> '*' AND SE1.E1_FILIAL = '"+xFilial("SE1")+"' AND LF7.LF7_FILIAL = '"+xFilial("LF7")+"' AND "
					cQryE1 += "SE1.E1_MSFIL = '"+xFilial("LEB")+"'"
					cQryE1 := ChangeQuery(cQryE1)
					dbUseArea(.T., "TOPCONN", TCGENQRY(,,cQryE1), "TRBAPR", .F., .T.)
					TRBAPR->(DbGoTop())
					nParOpen := TRBAPR->TOTAL
					TRBAPR->(DbCloseArea())
				EndIf
				
				If nParOpen != 0
					cQryE1 := "SELECT SE1.R_E_C_N_O_ RECOFSE1 FROM "+RetSqlName("SE1")+" SE1, "+RetSqlName("LF7")+" LF7 "
					cQryE1 += "WHERE SE1.E1_NUM = '"+SE1->E1_NUM+"' AND SE1.E1_PREFIXO = '"+SE1->E1_PREFIXO+"' AND SE1.E1_SALDO > 0 AND "
					cQryE1 += "SE1.E1_PARCELA = LF7.LF7_PARCEL AND SUBSTRING(SE1.E1_VENCREA,1,6) > '"+cAno+cMes+"' AND "
					cQryE1 += "LF7.LF7_PROPOS = '"+LF8->LF8_PROPOS+"' AND SUBSTRING(LF7.LF7_CNDPAG,1,2) = '"+LF8->LF8_SEQ+"' AND "
					cQryE1 += "SE1.D_E_L_E_T_ <> '*' AND LF7.D_E_L_E_T_ <> '*' AND SE1.E1_FILIAL = '"+xFilial("SE1")+"' AND LF7.LF7_FILIAL = '"+xFilial("LF7")+"' AND "
					cQryE1 += "SE1.E1_MSFIL = '"+xFilial("LEB")+"'"
					cQryE1 := ChangeQuery(cQryE1)
					dbUseArea(.T., "TOPCONN", TCGENQRY(,,cQryE1), "TRBAPR", .F., .T.)
					TRBAPR->(DbGoTop())
					Do While !TRBAPR->(Eof())
						AAdd(aAcuJur,{TRBAPR->RECOFSE1,Round(nAcuProx / nParOpen,2)})
						TRBAPR->(DbSkip())
					EndDo
					TRBAPR->(DbCloseArea())
				Else
					Varinfo("Sobrou sem PARCELA",nAcuProx)
				EndIf
				
				If lBx
					AEval(aAcuJur,{|x,y| GravJAA(x[1],x[2]) })
				EndIf				
				
			EndIf
		EndIf
		
		
EndCase

SE1->(RestArea(aAreaSe1))
RestArea(aArea)

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออหออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGravAproJurบAutor ณCarlos A. Gomes Jr. บ Data ณ  02/18/05   บฑฑ
ฑฑฬออออออออออุอออออออออออสออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Grava a apropriacao de juros.                              บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function GravAproJur(nJurApro,lBx)

RecLock("LFA",.T.)
LFA->LFA_FILIAL := xFilial("LFA")
LFA->LFA_DATA   := SE1->E1_VENCREA
LFA->LFA_CUSTO  := nJurApro
LFA->LFA_DTMOVM := dDataBase
LFA->LFA_FORNEC := SE1->E1_NUM
LFA->LFA_TIPO   := "AP"+SE1->E1_PARCELA
MsUnLock()

RecLock("SE1",.F.)
SE1->E1_CYJAA += nJurApro
If !lBx
	SE1->E1_CYDTJAA := dDataBase
EndIf
MsUnLock()
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGravJAA   บAutor  ณCarlos A. Gomes Jr. บ Data ณ  02/23/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Acumula juros apropriados de parcelas com competencia atualบฑฑ
ฑฑบ          ณ nas demais parcelas em aberto.                             บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function GravJAA(nRegSE1,nSalJur)
Local aAreaSe1  := SE1->(GetArea())
SE1->(DbGoTo(nRegSE1))
RecLock("SE1",.F.)
SE1->E1_CYJAA -= nSalJur
SE1->E1_CYDTJAA := dDataBase
MsUnLock()						
SE1->(RestArea(aAreaSe1))
Return