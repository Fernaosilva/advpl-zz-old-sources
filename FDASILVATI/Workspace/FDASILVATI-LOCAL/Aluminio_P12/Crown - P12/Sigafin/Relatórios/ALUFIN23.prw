#INCLUDE "rwmake.ch"
#INCLUDE "TOPCONN.CH"
#INCLUDE "Protheus.ch"
#include "Font.ch"
#include 'Ap5Mail.ch'
            
#xtranslate TRACO_BOLD1  => _oPrn:Line( Linha - 1 , 10 , Linha - 1 , 3500 ) ; //2340 
; _oPrn:Line( Linha     , 10 , Linha     , 3500 ) ;
; _oPrn:Line( Linha + 1 , 10 , Linha + 1 , 3500 )

#xtranslate TRACO1_NORMAL => _oPrn:Line( _nLin , 1600 , _nLin , 2300 )
#xtranslate TRACO2_NORMAL => _oPrn:Line( 2900  , 60   , 2900  , 2420 )
#xtranslate TRACO3_NORMAL => _oPrn:Line( 2900  , 760  , Linha + 3000  ,  760 )
#xtranslate TRACO4_NORMAL => _oPrn:Line( 2900  , 1720 , Linha + 3000  , 1720 )

#xtranslate TRACO_QUADRAC => _oPrn:Line( Linha       , 60   , Linha        ,2420)
#xtranslate TRACO_QUADRAE => _oPrn:Line( Linha       , 60   , Linha + 3000 ,60  )
#xtranslate TRACO_QUADRAD => _oPrn:Line( Linha       , 2420 , Linha + 3000 ,2420)
#xtranslate TRACO_QUADRAB => _oPrn:Line( Linha + 3000, 60   , Linha + 3000 ,2420)
                                                                           
#xtranslate TRACO_QUADRAC1 => _oPrn:Line( Linha1      , 1900 , Linha1      , 2200)
#xtranslate TRACO_QUADRAD1 => _oPrn:Line( Linha1      , 2200 , Linha1 + 75 , 2200)
#xtranslate TRACO_QUADRAE1 => _oPrn:Line( Linha1      , 1900 , Linha1 + 75 , 1900)
#xtranslate TRACO_QUADRAB1 => _oPrn:Line( Linha1 + 75 , 1900 , Linha1 + 75 , 2200)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³ ALUFIN23 ³ AUTOR ³ Felipe Geraldo (MRC)  ³ DATA ³ 27/04/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€ŽO:³ Relatorio de Fechamento de Cambio Eletronico			      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³ SIGAFIN - Compras - Alumínio						          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³USADO EM: ³ Financeiro/Importacao/Materiais         	                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€ŽO INICIAL.		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA 				          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Felipe Geraldo ³07.06.11³ Posiciona SW6 quando rotina eh chamada auto- ³±±  
±±³               ³        ³ maticamente pela FINA050                     ³±±  
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Felipe Geraldo ³03.08.11³ Deixa variavel _lTemSW6 como .T. na funcao   ³±±  
±±³               ³        ³ RunAuto() pois qdo for chamado pelo EIC ja   ³±±
±±³               ³        ³ esta posicionado no registro da SW6	      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Felipe Geraldo ³21.11.11³ Chamado 232120: Posiciona SW9 para imprimir o³±±  
±±³               ³        ³ numero da invoice quando a chamada do relato-³±±
±±³               ³        ³ rio eh feita pelo menu					      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Felipe Geraldo ³21/03/13³ PROJETO ARUMA TERESINA - CHAMADO 265299	  ³±±
±±³               ³        ³Ajuste de dbseek apos compartilhamento do ca- ³±±
±±³               ³        ³dastro de clientes, fornecedores e transporta-³±±
±±³               ³        ³doras										  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Felipe Geraldo ³24/09/13³ Chamado 280528: Impressao de novos campos in-³±±  
±±³               ³        ³formados dos no Ponto de Entrada FA050FIN 	  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/  

User Function ALUFIN23(_lAuto,_cInvoice,_cTipo,_cMotAnt,_cPerAdt,_dDataReg)

//Variaveis Privadas
Private Linha     := 110
Private Linha1    := 580
Private _cPerg    := "Z_ALUFIN23"
Private _nLin     := 0
Private _nOpcA    := 0
Private _lForExc  := .T.

//Inicializacao default de Variaveis
Default _lAuto    := .F.
Default _cInvoice := ""
Default _cTipo    := ""
Default _cMotAnt  := ""
Default _cPerAdt  := ""
Default _dDataReg := StoD("")

//Felipe - 21/03/13 - Ajuste do dbseek passando xFilial do SA2
dbSelectArea("SX2")
dbSetOrder(1)
dbSeek("SA2")
If SX2->X2_MODO == "C"
	_lForExc := .F.
EndIf

//Monta Tela Inicial se for chamado via menu
If !_lAuto
    
	VldPerg()

	_oDlg := oSend( MSDialog(), "New", 8, 10, 18, 63,"Relatório Fechamento de Câmbio Eletrônico",,,.F.,,,,,GetWndDefault(),.F.,,,.F.)
	@ 01,02  SAY "Essa rotina tem como função imprimir o Relatório de Fechamento de Câmbio  "
	@ 02,02  SAY "                   Eletrônico, com base nos parâmetros informados         "
	@ 57,170 BMPBUTTON TYPE 05 ACTION (Pergunte("Z_ALUFIN23"))
	
	bOk     := {||_nOpcA := 1, oSend(_oDlg, "End")}
	bCancel := {||_nOpcA := 0, oSend(_oDlg, "End")}
	bInit   := {|| EnchoiceBar(_oDlg, bOk, bCancel) }
	oSend( _oDlg, "Activate",,,,.T.,,, bInit )
	
	If _nOpca == 0
		Return
	EndIf
	
	MsAguarde({|| RunManu(_cInvoice,_cTipo,_cMotAnt,_cPerAdt,_dDataReg) },"Aguarde","Gerando Formulário de Fechamento de Câmbio...")

Else

	MsAguarde({|| RunAuto(_cInvoice,_cTipo,_cMotAnt,_cPerAdt,_dDataReg) },"Aguarde","Gerando Formulário de Fechamento de Câmbio...")

EndIf

If Select("TSE2") > 0
	TSE2->(dbCloseArea())
EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ RunManu ³ Autor ³ Felipe Geraldo (MRC)  ³ Data ³ 27/04/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Executa o relatorio quando executado via menu             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³  Data  ³ Motivo da Alteracao		                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³                                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function RunManu(_cInvoice,_cTipo,_cMotAnt,_cPerAdt,_dDataReg)

Local _cQuery := ""
Local _cLogin := ""
Local _cNomeU := ""
Local _cSimbM := ""
Local _cRespF := GetNewPar("CE_RESFCFI","Depto Financeiro")
Local _nQtdReg:= 0
Local _nPosUsr:= 0
Local _lTemSW6:= .F.
Local _lTemPBM:= .F.
Local _lServic:= .F.
Local _aRetPSW:= {}
Local _aAllUsr:= {}

If Select("TSE2") > 0
	TSE2->(dbCloseArea())
EndIf
_cQuery  := " SELECT E2_PREFIXO,E2_NUM,E2_MOEDA,E2_A_PREIC,E2_FORNECE,E2_LOJA,E2_USERLGI,E2_VALOR,E2_VENCREA,E2_X_MODOP,E2_HIST,E2.R_E_C_N_O_ REC FROM " + RetSqlName("SE2") + " E2 "
_cQuery  += " INNER JOIN " + RetSqlName("SA2") + " A2 "
//Felipe - 21/03/13 - Ajuste do dbseek passando xFilial do SA2
_cQuery += " ON E2_FORNECE = A2_COD "
_cQuery += " AND E2_LOJA = A2_LOJA "
If _lForExc
	_cQuery += " AND E2_FILIAL = A2_FILIAL "
EndIf
_cQuery  += " WHERE E2_FILIAL = '" + xFilial("SE2") + "' "
_cQuery  += " AND E2_PREFIXO >= '" + MV_PAR01 + "' "
_cQuery  += " AND E2_PREFIXO <= '" + MV_PAR02 + "' "
_cQuery  += " AND E2_NUM >=     '" + MV_PAR03 + "' "
_cQuery  += " AND E2_NUM <=     '" + MV_PAR04 + "' "
_cQuery  += " AND E2_TIPO =     '" + MV_PAR05 + "' "
_cQuery  += " AND E2_EMISSAO >= '" + DTOS(MV_PAR06) + "' "
_cQuery  += " AND E2_EMISSAO <= '" + DTOS(MV_PAR07) + "' "
_cQuery  += " AND E2_A_PREIC <> ' ' "
_cQuery  += " AND A2_EST = 'EX' "
_cQuery  += " AND E2.D_E_L_E_T_ = ' ' "
_cQuery  += " AND A2.D_E_L_E_T_ = ' ' "
_cQuery  += "ORDER BY E2_PREFIXO , E2_NUM"
_cQuery  := ChangeQuery(_cQuery)
dbUseArea(.T., "TOPCONN", TCGENQRY(,,_cQuery), "TSE2", .F.)

dbSelectArea("TSE2")
TSE2->(dbGoTop())
dbEval( {|| _nQtdReg++ })
If _nQtdReg = 0
	MsgStop("Nao há dados a serem gerados com estes parametros.")
	Return nil
EndIf

_oPrn:= TMSPrinter():New("Formulário de Fechamento de Câmbio")
_oPrn:SetPorTrait() //SetLandscape()
_oPrn:StartPage()
_oFont1 := TFont():New("Arial"      ,9,07,.F.,.T.,5,.T.,5,.T.,.F.)
_oFont2 := TFont():New("Arial"      ,9,14,.F.,.T.,5,.F.,5,.T.,.F.)
_oFont3 := TFont():New("Arial"      ,9,10,.F.,.F.,5,.F.,5,.T.,.F.)
_oFont4 := TFont():New("Arial"      ,9,10,.F.,.T.,5,.T.,5,.T.,.F.)
_oFont5 := TFont():New("Arial"      ,9,14,.F.,.T.,5,.T.,5,.T.,.F.)
_oFont6 := TFont():New("Arial"      ,9,16,.F.,.T.,5,.T.,5,.T.,.F.)

dbSelectArea("TSE2")
TSE2->(dbGoTop())
ProcRegua(_nQtdReg)
While TSE2->(!Eof())
    
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualiza a regua ....  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	IncProc( "Prefixo/Titulo: " + TSE2->E2_PREFIXO + "/" + TSE2->E2_NUM )

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Zera variaveis ....    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	_cInvoice := ""
	_cLogin   := ""
	_cNomeU   := ""
	_cSimbM   := GetNewPar("MV_SIMB" + Alltrim(Str(TSE2->E2_MOEDA)) ,"R$")
	_nLin     := 0
	_lTemSW6  := .F.
	_lTemSBM  := .F.
	_lServic  := Iif(Substr(Alltrim(TSE2->E2_A_PREIC),1,3) == "SER",.T.,.F.)
	_aRetPSW  := {}

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Posiciona SE2 ....     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("SE2")
	dbOrderNickName("E2_NUM_PAR")
	dbGoto(TSE2->REC)
	//_cLogin := FWLeUserlg("E2_USERLGI",1)
	_cNomeU := Alltrim(FWLeUserlg("E2_USERLGI",1))

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Posiciona SW6 ....     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("SW6")
	dbSetOrder(1)
	If dbSeek( xFilial("SW6") + TSE2->E2_A_PREIC )
		_lTemSW6 := .T.
	EndIf
	
	//Felipe - 21/11/2011 - Posiciona SW9 para imprimir numero da Invoice
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Posiciona SW9 (Invoice)³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If _lTemSW6
		dbSelectArea("SW9")
		dbSetOrder(3)
		If dbSeek( xFilial("SW9") + SW6->W6_HAWB )
			_cInvoice := Alltrim(SW9->W9_INVOICE)
		EndIf
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Posiciona SA2 ....     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	dbSelectArea("SA2")
	dbSetOrder(1)
	dbSeek( xFilial("SA2") + TSE2->E2_FORNECE + TSE2->E2_LOJA )
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Posiciona PBM ....     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	dbSelectArea("PBM")
	dbSetOrder(1)
	If dbSeek( xFilial("PBM") + SA2->A2_X_BANK ) .AND. !Empty(SA2->A2_X_BANK)
		_lTemPBM := .T.
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualiza variaveis ....³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	//A funcao Allusers esta com problema de lentidao no P11 e por isso ate a TOTVS solucionar sera impresso o login
	//If !Empty(_cLogin)
	//	_aAllUsr := Allusers(.F.,.T.)
	//	_nPosUsr := aScan( _aAllUsr , { |x|  Alltrim(Substr(x[1,2],1,15))  == Alltrim(_cLogin) })

	//	If _nPosUsr > 0
	//		_cNomeU := Alltrim(_aAllUsr[_nPosUsr,1,4])
	//	EndIf

	//Endif
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Imprime Cabecalho .... ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	ImpCabec(_lServic)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Imprime Detalhes ....  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	_oPrn:Say( _nLin , 200 , "De: " + _cNomeU                  , _oFont3 )
	_oPrn:Say( _nLin ,1900 , _cRespF                           , _oFont3 )
	_nLin += 50
	_oPrn:Say( _nLin , 200 , "Suprimentos"                     , _oFont3 )
	_oPrn:Say( _nLin ,1000 , Iif(_lServic,"Título: " ,"Título Invoice: ") + TSE2->E2_NUM , _oFont4 )
	_oPrn:Say( _nLin ,1900 , "Tesouraria"                      , _oFont3 )	
	_nLin += 100
	_oPrn:Say( _nLin , 200 , "Data:  " + DTOC(ddatabase)       , _oFont3 )	
	If _lServic
		_oPrn:Say( _nLin , 1200 , "Re: Processo de Pagto Serv." , _oFont3 )		
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Quadro do Numero do Processo ....  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
	TRACO_QUADRAC1
	TRACO_QUADRAD1
	TRACO_QUADRAE1
	TRACO_QUADRAB1
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Continuacao Detalhes ..³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
	_oPrn:Say( _nLin ,1965 , Alltrim(TSE2->E2_A_PREIC) , _oFont4 )
	_nLin += 100
	_oPrn:Say( _nLin , 250 , "Anexo seguem os documentos abaixo relacionados para suas providencias de contratação" , _oFont3 )	
	_nLin += 50
	_oPrn:Say( _nLin , 200 , "Cambial, e respepctiva liquidação no exterior." , _oFont3 )	
	_nLin += 100
	_oPrn:Say( _nLin , 200 , "1) Anexo"             , _oFont4 )	
	_oPrn:Say( _nLin ,1600 , "2) Dados do Processo" , _oFont4 )	
	_nLin += 70
	_oPrn:Say( _nLin , 200 , "Tipo de Documento"    , _oFont4 )	
	_oPrn:Say( _nLin , 600 , "Numero do Documento"  , _oFont4 )	
	_oPrn:Say( _nLin ,1600 , "Valor FOB:"           , _oFont4 )	
	_nLin += 50	
	_oPrn:Say( _nLin , 200 , "Invoice: "		     , _oFont3 )
	_oPrn:Say( _nLin , 600 , Alltrim(_cInvoice)     , _oFont3 )
	_oPrn:Say( _nLin ,1600 , "Valor EXW: "          , _oFont4 )
	_oPrn:Say( _nLin ,1820 ,  Alltrim(_cSimbM) + " " + Transform(TSE2->E2_VALOR, "@E 9,999,999,999.99") , _oFont3 )
	_nLin += 50
	_oPrn:Say( _nLin , 200 , "HAWB: " , _oFont3 )
	_oPrn:Say( _nLin , 600 , Iif(_lTemSW6,Alltrim(SW6->W6_HOUSE),"")   , _oFont3 )
	_oPrn:Say( _nLin ,1600 , "Valor C&F:"                               , _oFont4 )
	_nLin += 50
	_oPrn:Say( _nLin , 200 , "D.I.#: "                                  , _oFont3 )
	_oPrn:Say( _nLin , 600 , Iif(_lTemSW6,Alltrim(SW6->W6_DI_NUM),"")  , _oFont3 )
	_oPrn:Say( _nLin ,1600 , "Data de Embarque: "                       , _oFont4 )
	_oPrn:Say( _nLin ,1950 , Iif(_lTemSW6,DTOC(SW6->W6_DT_EMB), "   /   /   " ) , _oFont3 )	
	_nLin += 100
	_oPrn:Say( _nLin , 200 , "3) Dados para Transfrência"               , _oFont4 )
	If _lServic
		_oPrn:Say( _nLin ,1600 , "4) Banco requerido p/ Contr. Câmbio"  , _oFont4 )
	Else
		_oPrn:Say( _nLin ,1600 , "4) Detentor da Cobrança"			    , _oFont4 )
	EndIf
	_nLin += 70
	_oPrn:Say( _nLin , 200 , "Banco Dest: "                             , _oFont3 )
	_oPrn:Say( _nLin , 450 , Iif(_lTemPBM,Alltrim(PBM->PBM_NOME),"")   , _oFont3 )	
	_nLin += 50
	_oPrn:Say( _nLin , 200 , "Account: "                                , _oFont3 )
	_oPrn:Say( _nLin , 450 , Iif(_lTemPBM,Alltrim(PBM->PBM_ACCOUN),"") , _oFont3 )	
	TRACO1_NORMAL
	_nLin += 50
	_oPrn:Say( _nLin , 200 , "ABA Routing: "                            , _oFont3 )
	_oPrn:Say( _nLin , 450 , Iif(_lTemPBM,Alltrim(PBM->PBM_ROUTIN),"") , _oFont3 )	
	TRACO1_NORMAL	
	_nLin += 50
	_oPrn:Say( _nLin , 200 , "Swift: "                                  , _oFont3 )
	_oPrn:Say( _nLin , 450 , Iif(_lTemPBM,Alltrim(PBM->PBM_SWIFT),"")  , _oFont3 )
	If _lServic
		_oPrn:Say( _nLin ,1600 , "5) Data requerida para Pagamento"         , _oFont4 )	
	Else
		_oPrn:Say( _nLin ,1600 , "5) Vencimento das Cambiais (Pagto ao Exp)", _oFont4 )	
	EndIf
	_nLin += 50
	_oPrn:Say( _nLin , 200 , "Beneficiary: "                            , _oFont3 )
	_oPrn:Say( _nLin , 450 , Iif(_lTemPBM,Alltrim(PBM->PBM_REMIT),"")  , _oFont3 )
	_oPrn:Say( _nLin ,1600 , DTOC(STOD(TSE2->E2_VENCREA))              , _oFont3 )		
	_nLin += 100
	_oPrn:Say( _nLin , 200 , "6) Modalidade da Operação"                , _oFont4 )
	If _lServic
		_oPrn:Say( _nLin ,1600 , "7) Empresa Requerente do Serviço"     , _oFont4 )
	Else
		_oPrn:Say( _nLin ,1600 , "7) Importador"                        , _oFont4 )
	EndIf
	_nLin += 70
	_oPrn:Say( _nLin , 200 , Alltrim(TSE2->E2_X_MODOP)                 , _oFont3 )	
	_oPrn:Say( _nLin ,1600 , Alltrim(SM0->M0_FILIAL)                   , _oFont3 )		
	_nLin += 100
	If _lServic	
		_oPrn:Say( _nLin , 200 , "8) Tipo de Contratação"                   , _oFont4 )
		_oPrn:Say( _nLin , 900 , "9) Incidência de Tributos"                , _oFont4 )		
	Else
		_oPrn:Say( _nLin , 200 , "8) Vcto das Cambiais no Brasil"           , _oFont4 )
		_oPrn:Say( _nLin , 900 , "9) Importador"                            , _oFont4 )			
	EndIf
	_oPrn:Say( _nLin ,1600 , "10) Observações"                              , _oFont4 )		
	_nLin += 70
	If _lServic
		_oPrn:Say( _nLin ,200 , "Financeiro Venda - 04"          		     , _oFont3 )		
		_oPrn:Say( _nLin ,900 , "X - Imposto de Renda"                      , _oFont3 )		
	Else
		_oPrn:Say( _nLin ,200 , DTOC(STOD(TSE2->E2_VENCREA))               , _oFont3 )		
		_oPrn:Say( _nLin ,900 , "NORMAL"                                    , _oFont3 )	
	EndIf
	_nLin += 50
	If _lServic	
		_oPrn:Say( _nLin ,200 , "Assessoria Técnica"	          		     , _oFont3 )		
	EndIf
	TRACO1_NORMAL
	_nLin += 50
	If _lServic	
		_oPrn:Say( _nLin ,200 , "Treinamento"			          		     , _oFont3 )		
	EndIf	
	TRACO1_NORMAL
	_nLin += 50
	TRACO1_NORMAL
	_nLin += 70
	_oPrn:Say( _nLin , 200 , "11) Histórico"                                , _oFont4 )
	_nLin += 70
	_oPrn:Say( _nLin , 200 , Substr(Alltrim(TSE2->E2_HIST),1,100)          , _oFont3 )	
	_nLin += 50
	_oPrn:Say( _nLin , 200 , Substr(Alltrim(TSE2->E2_HIST),101,100)         , _oFont3 )
	_nLin += 50	
	_oPrn:Say( _nLin , 200 , Substr(Alltrim(TSE2->E2_HIST),201,55)          , _oFont3 )	
	
	TRACO2_NORMAL
	_oPrn:Say( 2915 , 300 , "Visto Importação"         , _oFont1 )
	TRACO3_NORMAL                                   
	_oPrn:Say( 2915 ,1100 , "Aprovação Supervisor"     , _oFont1 )
	TRACO4_NORMAL
	_oPrn:Say( 2915 ,1900 , "Recebido pelo Financeiro" , _oFont1 )	
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Finaliza Pagina ....   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	_oPrn:EndPage()
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Proximo registro ....  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("TSE2")
	TSE2->(dbSkip())
	
End

_oPrn:Preview()  	// Visualiza antes de imprimir
_oFont1:End()
_oFont2:End()
_oFont3:End()
_oFont4:End()
_oFont5:End()
_oFont6:End()

MS_FLUSH()                           

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ RunAuto ³ Autor ³ Felipe Geraldo (MRC)  ³ Data ³ 27/04/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Executa o relatorio quando executado via ponto de entrada ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³  Data  ³ Motivo da Alteracao		                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³                                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function RunAuto(_cInvoice,_cTipo,_cMotAnt,_cPerAdt,_dDataReg)

Local _cQuery := ""
Local _cLogin := ""
Local _cNomeU := ""
Local _cSimbM := GetNewPar("MV_SIMB" + Alltrim(Str(SE2->E2_MOEDA)) ,"R$")
Local _cRespF := GetNewPar("CE_RESFCFI","Depto Financeiro")
Local _lTemPBM:= .F.
Local _lTemSW6:= .F.
Local _lServic:= Iif(Substr(Alltrim(SE2->E2_A_PREIC),1,3) == "SER",.T.,.F.)
Local _aRetPSW:= {}

_oPrn:= TMSPrinter():New("Formulário de Fechamento de Câmbio")
_oPrn:SetPorTrait() //SetLandscape()
_oPrn:StartPage()
_oFont1 := TFont():New("Arial"      ,9,07,.F.,.T.,5,.T.,5,.T.,.F.)
_oFont2 := TFont():New("Arial"      ,9,14,.F.,.T.,5,.F.,5,.T.,.F.)
_oFont3 := TFont():New("Arial"      ,9,10,.F.,.F.,5,.F.,5,.T.,.F.)
_oFont4 := TFont():New("Arial"      ,9,10,.F.,.T.,5,.T.,5,.T.,.F.)
_oFont5 := TFont():New("Arial"      ,9,14,.F.,.T.,5,.T.,5,.T.,.F.)
_oFont6 := TFont():New("Arial"      ,9,16,.F.,.T.,5,.T.,5,.T.,.F.)

If Alltrim(FUNNAME()) == "FINA050"

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Posiciona SW6 ....     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("SW6")
	dbSetOrder(1)
	If dbSeek( xFilial("SW6") + SE2->E2_A_PREIC )
		_lTemSW6 := .T.
	EndIf

Else
	_lTemSW6 := .T.	
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Posiciona PBM ....     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
dbSelectArea("PBM")
dbSetOrder(1)
If dbSeek( xFilial("PBM") + SA2->A2_X_BANK ) .AND. !Empty(SA2->A2_X_BANK)
	_lTemPBM := .T.
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza variaveis ....³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
_cLogin := Alltrim(cUserName)
PSWOrder(2)
If PSWSeek(_cLogin,.T.) .AND. !Empty(_cLogin)
	_aRetPSW := PSWRet(1)
	If Len(_aRetPSW) > 0
		_cNomeU := Alltrim(_aRetPSW[1,4])
	EndIf
EndIf	

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Imprime Cabecalho .... ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ImpCabec(_lServic)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Imprime Detalhes ....  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
_oPrn:Say( _nLin , 200 , "De: " + _cNomeU                  , _oFont3 )
_oPrn:Say( _nLin ,1900 , _cRespF                           , _oFont3 )
_nLin += 50
_oPrn:Say( _nLin , 200 , "Suprimentos"                     , _oFont3 )
_oPrn:Say( _nLin ,1000 , Iif(_lServic,"Título: " , "Título Invoice: ") + SE2->E2_NUM , _oFont4 )
_oPrn:Say( _nLin ,1900 , "Tesouraria"                      , _oFont3 )	
_nLin += 100
_oPrn:Say( _nLin , 200 , "Data:  " + DTOC(ddatabase)       , _oFont3 )	
If _lServic
	_oPrn:Say( _nLin , 1200 , "Re: Processo de Pagto Serv." , _oFont3 )		
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Quadro do Numero do Processo ....  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
TRACO_QUADRAC1
TRACO_QUADRAD1
TRACO_QUADRAE1
TRACO_QUADRAB1

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Continuacao Detalhes ..³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
_oPrn:Say( _nLin ,1965 , Alltrim(SE2->E2_A_PREIC) , _oFont4 )
_nLin += 100
_oPrn:Say( _nLin , 250 , "Anexo seguem os documentos abaixo relacionados para suas providencias de contratação" , _oFont3 )	
_nLin += 50
_oPrn:Say( _nLin , 200 , "Cambial, e respepctiva liquidação no exterior." , _oFont3 )	
_nLin += 100
_oPrn:Say( _nLin , 200 , "1) Anexo"             , _oFont4 )	
_oPrn:Say( _nLin ,1600 , "2) Dados do Processo" , _oFont4 )	
_nLin += 70
_oPrn:Say( _nLin , 200 , "Tipo de Documento"    , _oFont4 )	
_oPrn:Say( _nLin , 600 , "Numero do Documento"  , _oFont4 )	
_oPrn:Say( _nLin ,1600 , "Valor FOB:"           , _oFont4 )	
_nLin += 50	
_oPrn:Say( _nLin , 200 , "Invoice: "		    , _oFont3 )
_oPrn:Say( _nLin , 600 , Alltrim(_cInvoice)		, _oFont3 )
_oPrn:Say( _nLin ,1600 , "Valor EXW: "                               , _oFont4 )
_oPrn:Say( _nLin ,1820 ,  Alltrim(_cSimbM) + " " + Transform(SE2->E2_VALOR, "@E 9,999,999,999.99") , _oFont3 )
_nLin += 50
_oPrn:Say( _nLin , 200 , "HAWB: " , _oFont3 )
_oPrn:Say( _nLin , 600 , Iif(_lTemSW6,Alltrim(SW6->W6_HOUSE),"")   , _oFont3 )
_oPrn:Say( _nLin ,1600 , "Valor C&F:"              , _oFont4 )
_nLin += 50
_oPrn:Say( _nLin , 200 , "D.I.#: "                 , _oFont3 )
_oPrn:Say( _nLin , 600 , Iif(_lTemSW6,Alltrim(SW6->W6_DI_NUM),"")  , _oFont3 )
_oPrn:Say( _nLin ,1600 , "Data de Embarque: "      , _oFont4 )
_oPrn:Say( _nLin ,1950 , Iif(_lTemSW6,DTOC(SW6->W6_DT_EMB), "   /   /   " ) , _oFont3 )	
_nLin += 100
_oPrn:Say( _nLin , 200 , "3) Dados para Transfrência"               , _oFont4 )
If _lServic
	_oPrn:Say( _nLin ,1600 , "4) Banco requerido p/ Contr. Câmbio"  , _oFont4 )
Else
	_oPrn:Say( _nLin ,1600 , "4) Detentor da Cobrança"			    , _oFont4 )
EndIf
_nLin += 70
_oPrn:Say( _nLin , 200 , "Banco Dest: "                             , _oFont3 )
_oPrn:Say( _nLin , 450 , Iif(_lTemPBM,Alltrim(PBM->PBM_NOME),"")   , _oFont3 )	
_nLin += 50
_oPrn:Say( _nLin , 200 , "Account: "                                , _oFont3 )
_oPrn:Say( _nLin , 450 , Iif(_lTemPBM,Alltrim(PBM->PBM_ACCOUN),"") , _oFont3 )	
TRACO1_NORMAL
_nLin += 50
_oPrn:Say( _nLin , 200 , "ABA Routing: "                            , _oFont3 )
_oPrn:Say( _nLin , 450 , Iif(_lTemPBM,Alltrim(PBM->PBM_ROUTIN),"") , _oFont3 )	
TRACO1_NORMAL	
_nLin += 50
_oPrn:Say( _nLin , 200 , "Swift: "                                  , _oFont3 )
_oPrn:Say( _nLin , 450 , Iif(_lTemPBM,Alltrim(PBM->PBM_SWIFT),"")  , _oFont3 )
If _lServic
	_oPrn:Say( _nLin ,1600 , "5) Data requerida para Pagamento"         , _oFont4 )	
Else
	_oPrn:Say( _nLin ,1600 , "5) Vencimento das Cambiais (Pagto ao Exp)", _oFont4 )	
EndIf
_nLin += 50
_oPrn:Say( _nLin , 200 , "Beneficiary: "                            , _oFont3 )
_oPrn:Say( _nLin , 450 , Iif(_lTemPBM,Alltrim(PBM->PBM_REMIT),"")  , _oFont3 )
_oPrn:Say( _nLin ,1600 , DTOC(SE2->E2_VENCREA)		                 , _oFont3 )		
_nLin += 100
_oPrn:Say( _nLin , 200 , "6) Modalidade da Operação"                , _oFont4 )
If _lServic
	_oPrn:Say( _nLin ,1600 , "7) Empresa Requerente do Serviço"     , _oFont4 )
Else
	_oPrn:Say( _nLin ,1600 , "7) Importador"                        , _oFont4 )
EndIf
_nLin += 70
_oPrn:Say( _nLin , 200 , Alltrim(SE2->E2_X_MODOP)                  , _oFont3 )	
_oPrn:Say( _nLin ,1600 , Alltrim(SM0->M0_FILIAL)                   , _oFont3 )		
_nLin += 100
If _lServic	
	_oPrn:Say( _nLin , 200 , "8) Tipo de Contratação"              , _oFont4 )
	_oPrn:Say( _nLin , 900 , "9) Incidência de Tributos"           , _oFont4 )		
Else
	_oPrn:Say( _nLin , 200 , "8) Vcto das Cambiais no Brasil"      , _oFont4 )
	_oPrn:Say( _nLin , 900 , "9) Importador"                       , _oFont4 )			
EndIf
_oPrn:Say( _nLin ,1600 , "10) Observações"                         , _oFont4 )		
_nLin += 70
If _lServic
	_oPrn:Say( _nLin ,200 , "Financeiro Venda - 04"          	   , _oFont3 )		
	_oPrn:Say( _nLin ,900 , "X - Imposto de Renda"                 , _oFont3 )		
Else
	_oPrn:Say( _nLin ,200 , DTOC(SE2->E2_VENCREA)                , _oFont3 )		
	_oPrn:Say( _nLin ,900 , "NORMAL"                               , _oFont3 )	
EndIf
_nLin += 50
If _lServic	
	_oPrn:Say( _nLin ,200 , "Assessoria Técnica"	          	   , _oFont3 )		
EndIf
TRACO1_NORMAL
_nLin += 50
If _lServic	
	_oPrn:Say( _nLin ,200 , "Treinamento"			          	   , _oFont3 )		
EndIf	
TRACO1_NORMAL
_nLin += 50
TRACO1_NORMAL
_nLin += 70
_oPrn:Say( _nLin , 200 , "11) Histórico"                          , _oFont4 )
_nLin += 70
_oPrn:Say( _nLin , 200 , Substr(Alltrim(SE2->E2_HIST),1,100)     , _oFont3 )	
_nLin += 50
_oPrn:Say( _nLin , 200 , Substr(Alltrim(SE2->E2_HIST),101,100)   , _oFont3 )
_nLin += 50	
_oPrn:Say( _nLin , 200 , Substr(Alltrim(SE2->E2_HIST),201,55)    , _oFont3 )	

//Felipe - 24/09/13 - Impressao de novos campos informados dos no PE FA050FIN
_nLin += 70
_oPrn:Say( _nLin , 200 , "12) Tipo:"                              , _oFont4 )
_oPrn:Say( _nLin , 400 , _cTipo			  	                       , _oFont3 )
_nLin += 70
_oPrn:Say( _nLin , 200 , "13) Motivo da Antecipação:"             , _oFont4 )
_oPrn:Say( _nLin , 700 , _cMotAnt		 	                       , _oFont3 )
_nLin += 70
_oPrn:Say( _nLin , 200 , "14) % Adiantado:"			               , _oFont4 )
_oPrn:Say( _nLin , 550 , _cPerAdt		 	                       , _oFont3 )
_nLin += 70
_oPrn:Say( _nLin , 200 , "15) Data da Regularização:"             , _oFont4 )
_oPrn:Say( _nLin , 700 , DtoC(_dDataReg) 	                       , _oFont3 )

TRACO2_NORMAL
_oPrn:Say( 2915 , 300 , "Visto Importação"         , _oFont1 )
TRACO3_NORMAL                                   
_oPrn:Say( 2915 ,1100 , "Aprovação Supervisor"     , _oFont1 )
TRACO4_NORMAL
_oPrn:Say( 2915 ,1900 , "Recebido pelo Financeiro" , _oFont1 )	

//Felipe - 24/09/13 - Impressao de 2 novas caixas para assinaturas
_oPrn:Line( 3110  , 60   , 3320  , 60   )
_oPrn:Line( 3110  , 760  , 3320  , 760  )
_oPrn:Line( 3110  , 1720 , 3320  , 1720 )
_oPrn:Line( 3320  , 60   , 3320  , 1720 )
_oPrn:Say( 3125   , 260  , "Visto Gerente Financeiro" , _oFont1 )
_oPrn:Say( 3125   , 1100 , "Visto Diretor Financeiro" , _oFont1 )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Finaliza Pagina ....   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
_oPrn:EndPage()
	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Visualiza antes de imprimir  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
_oPrn:Preview() 
_oFont1:End()
_oFont2:End()
_oFont3:End()
_oFont4:End()
_oFont5:End()
_oFont6:End()

MS_FLUSH()                           

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³ ImpCabec ³AUTOR: ³ Felipe Geraldo (MRC)       ³DATA: ³ 27/04/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€ŽO:³ Imprime o cabecalho											   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€ŽO INICIAL.		           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA 				               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³               ³        ³                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/  

Static Function ImpCabec(_lServic)

Local _cRazSoc := Alltrim(SM0->M0_NOMECOM)

_oPrn:StartPage()
_nLin := 150

TRACO_QUADRAC
TRACO_QUADRAE
TRACO_QUADRAD
TRACO_QUADRAB

_oPrn:Say( _nLin , 400 , _cRazSoc , _oFont6 )
_nLin += 100
_oPrn:Say( _nLin , 500  , "REMESSA DE DOCUMENTOS PARA CONTRATAÇÃO CAMBIAL"  , _oFont5 )
If _lServic
	_nLin += 100
	_oPrn:Say( _nLin , 1000 , "PAGAMENTO DE SERVIÇOS" , _oFont4 )
	_nLin += 100
Else
	_nLin += 200
EndIf

Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ VldPerg  ³ Autor ³ Felipe Geraldo (MRC)  ³ Data ³ 07/06/2006 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Cria as perguntas no SX1, caso nao existam					³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€ŽO INICIAL.		        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Programador  ³  Data  ³Motivo da Alteracao			                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³        ³                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function VldPerg()

Local _aAlias := GetArea()
Local _aRegs  := {}

//          Grupo/Ordem/Pergunta/PersPa/Pereng/Variavel/Tipo/Tamanho/Decimal/Presel/GSC/Valid/Var01/Def01/Cnt01/Var02/Def02/Cnt02/Var03/Def03/Cnt03/Var04/Def04/Cnt04/Var05/Def05/Cnt05
AADD(_aRegs,{_cPerg,"01","Prefixo De:     ","","","mv_ch1","C",03,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","",""   ,""})
AADD(_aRegs,{_cPerg,"02","Prefixo Ate:    ","","","mv_ch2","C",03,0,0,"G","","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","",""   ,""})
AADD(_aRegs,{_cPerg,"03","Titulo De:      ","","","mv_ch3","C",09,0,0,"G","","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","",""   ,""})
AADD(_aRegs,{_cPerg,"04","Titulo Ate:     ","","","mv_ch4","C",09,0,0,"G","","mv_par04","","","","","","","","","","","","","","","","","","","","","","","","",""   ,""})
AADD(_aRegs,{_cPerg,"05","Tipo:           ","","","mv_ch5","C",03,0,0,"G","","mv_par05","","","","","","","","","","","","","","","","","","","","","","","","","05" ,""})
AADD(_aRegs,{_cPerg,"06","Emissão De:     ","","","mv_ch6","D",08,0,0,"G","","mv_par06","","","","","","","","","","","","","","","","","","","","","","","","",""   ,""})
AADD(_aRegs,{_cPerg,"07","Emissão Ate:    ","","","mv_ch7","D",08,0,0,"G","","mv_par07","","","","","","","","","","","","","","","","","","","","","","","","",""   ,""})

dbSelectArea("SX1")
dbSetOrder(1)
For i:=1 to Len(_aRegs)
	If !dbSeek(_cPerg+_aRegs[i,2])
		RecLock("SX1",.T.)
		For j:=1 to FCount()
			If j <= Len(_aRegs[i])
				FieldPut(j,_aRegs[i,j])
			Endif
		Next
		MsUnlock()
	Endif
Next

RestArea(_aAlias)

Return