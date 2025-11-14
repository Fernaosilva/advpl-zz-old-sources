#INCLUDE "rwmake.ch"
#INCLUDE "TOPCONN.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ ALUFAT72 ³ AUTOR ³ J.Francisco           ³ DATA ³ 17/01/11   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Rotina de geracao de NCC de Rebate E Acerto Cambial          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³                                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ SIGAFAT                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Faturamento                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Atualizacoes sofridas desde a Construcao Inicial.                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Programador  ³ Data   ³ Motivo da Alteracao                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³        ³Chamado : 208014 Projeto A024/10                 ³±±
±±³ Cristiane    ³14/11/12³Chamado 252029- Comando de gravacao do parametro ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Felipe (MRC)  ³11/12/12³ Projeto A002/12 - Chamado: 258820               ³±±
±±³              ³        ³ Tratamento p/ a retencao dos impostos em rebate ³±±
±±³ 			 ³        ³ separado (tipo RI) do rebate 1					³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Felipe Geraldo³21/03/13³ PROJETO ARUMA TERESINA - CHAMADO 265299    	    ³±±
±±³              ³        ³Ajuste de dbseek apos compartilhamento do cadas- ³±±
±±³              ³        ³tro de clientes, fornecedores e transportadoras  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Felipe Geraldo³05/06/13³ CHAMADO 271159						    	    ³±±
±±³              ³        ³ Ajustes no fonte para gerar um titulo para cada ³±±
±±³              ³        ³linha marcada pelo usuario. A retencao de impos- ³±±
±±³              ³        ³passa a ter uma linha e um titulo exclusivamente ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

USER FUNCTION ALUFAT72()

Private _cPerg := "ALUFAT72  "                 
Private _oGeraNCC
Private _cString	:= "PBR"
Private _nValor   := 0
Private lMsErroAuto := .t.

dbSelectArea("PBR")
dbSetOrder(1)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Montagem da tela de processamento.                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

CriaPerg()
Pergunte(_cPerg,.f.)

@ 200,001 TO 390,390 DIALOG _oGeraNCC TITLE OemToAnsi("Gera‡„o de NCC via Rebate")
@ 002,010 TO 080,180
@ 010,018 Say " Este programa ira gerar NCCs no financeiro baseada nos Rebates"
@ 018,018 Say " e nos parametros definidos  pelo usuario.                     "

@ 080,098 BMPBUTTON TYPE 01 ACTION OkGeraNCC()
@ 080,128 BMPBUTTON TYPE 02 ACTION Close(_oGeraNCC)
@ 080,158 BMPBUTTON TYPE 05 ACTION Pergunte(_cPerg,.T.)

Activate Dialog _oGeraNCC Centered

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFun‡„o    ³ OKGERANCCº AUTOR ³ J.Francisco        º DATA ³ 17/01/11    ³±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescri‡„o ³ Funcao chamada pelo botao OK na tela inicial de processamenº±±
±±º          ³ to. Executa a geracao de NCCs.                             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Programa principal                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function OkGeraNCC

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa a regua de processamento                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Processa({|| RunCont() },"Processando...")

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFun‡„o    ³ RUNCONT  º AUTOR ³ J.Francisco        º DATA ³ 17/01/11    ³±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescri‡„o ³ Funcao auxiliar chamada pela PROCESSA.  A funcao PROCESSA  º±±
±±º          ³ monta a janela com a regua de processamento.               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Programa principal                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function RunCont()

Local _cNumNCC  := ""
Local _nAno     := Year(dDatabase)
Local _cDtVenc  := "31/12/" + Substr(Str(_nAno,4),3,2)
Local _cCpo, _oDlg, _oMark, _cQuery, _aCpoBrow, _aArqBrw
Local _cMarca	:= GetMark()
Local _nOpc		:= 0
Local _nValtot  := 0
Local _nValIPI  := 0
Local _nValPCof := 0
Local _lInverte	:= .f.
Local _lCliExc  := .T.
Local _cTipoTit := ''
Local _cHistTit := ''   
Private aTitulo := {}

//Felipe - 21/03/13 - Ajuste do dbseek passando xFilial do SA1
dbSelectArea("SX2")
dbSetOrder(1)
dbSeek("SA1")
If SX2->X2_MODO == "C"
	_lCliExc := .F.
EndIf
                                   
// Executa a seleção dos registros
_cQuery	:= " SELECT ' ' OK, PBR_A_NUM NUM, PBR_A_CDCL CODCLI, PBR_A_LJCL LOJACL, PBR_A_AAMM ANOMES, PBR_A_TIPO TIPO , PBR_A_TOTR VALOR, PBR_A_VLIP VLRIPI , PBR_A_VLCO VLRPCOF , PBR_A_NCC TITULO, PBR_A_DESG DESG, PBR_A_SEQ SEQ,A1_NREDUZ NREDUZ, PBR.R_E_C_N_O_ RECPBR"
_cQuery	+= " FROM "+RetSqlName("PBR") + " PBR "
_cQuery	+= " INNER JOIN "+RetSqlName("SA1") +" SA1 ON "
//Felipe - 21/03/13 - Ajuste do dbseek passando xFilial do SA1
If _lCliExc
	_cQuery	+= " A1_FILIAL = PBR_FILIAL AND "
EndIf
_cQuery	+= " A1_COD    = PBR_A_CDCL AND "
_cQuery	+= " A1_LOJA   = PBR_A_LJCL "
_cQuery	+= " AND   SA1.D_E_L_E_T_ <> '*'"
_cQuery	+= " WHERE PBR_A_AAMM = '" + MV_PAR01 + MV_PAR02 + "'"
_cQuery	+= " AND   PBR_FILIAL = '" + XFILIAL("PBR") + "'" 
_cQuery	+= " AND   PBR_A_STAT = 'C'"
//Felipe (MRC) - 11/12/12 - Retorna na query os registros referentes a retencao de impostos
_cQuery	+= " AND ( PBR_A_TOTR <> 0 OR PBR_A_TIPO = 'RI' ) "
_cQuery	+= " AND   PBR_A_NCC  = ' ' "
_cQuery	+= " AND   PBR.D_E_L_E_T_ <> '*'"
_cQuery := ChangeQuery(_cQuery)
dbUseArea(.T., "TOPCONN", TCGenQry(,,_cQuery), "TRBPBR", .T., .T.)

// array contendo a formatação dos campos que serão vistos na markbrowse
_aCpoBrw := {{ "TRB_OK" ,, " " , "@!"					},;
{ "TRB_NUM"     ,, "Numero"    , "@!"               	},;
{ "TRB_ANOMES"  ,, "Ano/Mes"   , "9999/99" 			    },;
{ "TRB_DESCRI"  ,, "Descricao" , "@!"                   },;
{ "TRB_VALOR"   ,, "Valor"     , "@E 999,999,999.99"    },;
{ "TRB_CLIENT"  ,, "Cliente"   , "@!"                   },;
{ "TRB_LOJA"    ,, "Loja"      , "@!"                   },;
{ "TRB_NREDUZ"  ,, "Nome"      , "@!"                   },;
{ "TRB_VLIPI"   ,, "Vlr.IPI"    ,"@E 9,999,999,999.99999"},;
{ "TRB_VLPCOF"  ,, "Vlr.PIS/COF","@E 9,999,999,999.99999"}}

// array contendo os campos que serão vistos na markbrowse
_aArqBrw := {{ "TRB_OK"      ,"C", 02, 00},;
{ "TRB_NUM"     ,"C", 06, 00},;
{ "TRB_ANOMES"  ,"N", 06, 00},;
{ "TRB_DESCRI"  ,"C", 15, 00},;
{ "TRB_VALOR"   ,"N", 17, 02},;
{ "TRB_CLIENT"  ,"C", 06, 00},;
{ "TRB_LOJA"    ,"C", 02, 00},;
{ "TRB_SEQ"     ,"C", 01, 00},;
{ "TRB_NREDUZ"  ,"C", 15, 00},;
{ "TRB_TITULO"  ,"C", 12, 00},;
{ "TRB_VLIPI"   ,"N", 15, 05},;
{ "TRB_VLPCOF"  ,"N", 15, 05}}
_cArqBrw := CriaTrab(_aArqBrw,.t.)
dbUseArea(.T., ,_cArqBrw, 'TRB', .T., .F.)

dbSelectArea("TRBPBR")
dbGoTop()
While ! Eof()

	TRB->(RecLock("TRB",.T.))
	TRB->TRB_OK			:= "  "
	TRB->TRB_NUM		:= TRBPBR->NUM
	TRB->TRB_ANOMES   	:= TRBPBR->ANOMES
	TRB->TRB_DESCRI  	:= Iif(Alltrim(TRBPBR->TIPO)=="RI","RETENCAO IMPOSTOS",Alltrim(TRBPBR->DESG))
	TRB->TRB_VALOR   	:= TRBPBR->VALOR
	TRB->TRB_CLIENT   	:= TRBPBR->CODCLI
	TRB->TRB_LOJA   	:= TRBPBR->LOJACL
	TRB->TRB_SEQ    	:= TRBPBR->SEQ
	TRB->TRB_NREDUZ    	:= TRBPBR->NREDUZ
	TRB->TRB_TITULO   	:= TRBPBR->TITULO
	TRB->TRB_VLIPI      := TRBPBR->VLRIPI
	TRB->TRB_VLPCOF     := TRBPBR->VLRPCOF
	TRB->(MsUnlock())
    
	dbSelectArea("TRBPBR")
	TRBPBR->(dbSkip())

Enddo

// Fecha a query
TRBPBR->(dbCloseArea())

dbSelectArea("TRB")
TRB->(dbGoTop())

_oDlg := MSDIALOG():Create()
_oDlg:cName := "_oDlg"
_oDlg:cCaption := "Selecione Clientes a ser gerado NCC"
_oDlg:nLeft := 0
_oDlg:nTop := 0
_oDlg:nWidth := 728
_oDlg:nHeight := 312
_oDlg:lShowHint := .F.
_oDlg:lCentered := .F.

_oMark := MsSelect():New("TRB","TRB_OK",,_aCpoBrw,@_lInverte,_cMarca,{0,0,0,0},,,_oDlg)
_oMark:oBrowse:Refresh()
_oMark:oBrowse:nLeft := 5
_oMark:oBrowse:nTop := 7
_oMark:oBrowse:nWidth := 710
_oMark:oBrowse:nHeight := 225
_oMark:bAval                := { || Cr02Marca(_cMarca) }
_oMark:oBrowse:lhasMark    := .T.
_oMark:oBrowse:lCanAllmark := .F.

_oSbtnOk := SBUTTON():Create(_oDlg)
_oSbtnOk:cName := "_oSbtnOk"
_oSbtnOk:nLeft := 662
_oSbtnOk:nTop := 245
_oSbtnOk:nWidth := 52
_oSbtnOk:nHeight := 22
_oSbtnOk:lShowHint := .F.
_oSbtnOk:lReadOnly := .F.
_oSbtnOk:Align := 0
_oSbtnOk:lVisibleControl := .T.
_oSbtnOk:nType := 1
_oSbtnOk:bAction := {|| _nOpc := 1, _oDlg:End() }

_oSBtnSair := SBUTTON():Create(_oDlg)
_oSBtnSair:cName := "_oSBtnSair"
_oSBtnSair:nLeft := 604
_oSBtnSair:nTop := 245
_oSBtnSair:nWidth := 52
_oSBtnSair:nHeight := 22
_oSBtnSair:lShowHint := .F.
_oSBtnSair:lReadOnly := .F.
_oSBtnSair:Align := 0
_oSBtnSair:lVisibleControl := .T.
_oSBtnSair:nType := 2
_oSBtnSair:bAction := {||  _nOpc := 0,_oDlg:end() }

_oDlg:lCentered := .t.
_oDlg:bInit	:= {|| _oMark:oBrowse:Refresh() }
_oDlg:Activate()

If _nOpc = 1
	
	dbSelectArea("TRB")
	TRB->(dbGoTop())
	
	//Numero de registros a processar
	ProcRegua(RecCount()) 
	
	//Controle de Transacao
	Begin Transaction
	
	While TRB->(!EOF())
		
		//Incrementa a regua
		IncProc()

		//Atualiza as variaveis
		_nValtot := 0
		lMsErroAuto := .F.  
	
		//Se nao esta marcado
		If Empty(TRB->TRB_OK)
			TRB->(dbSkip())
			Loop
		EndIf
		
		//Posiciona PBR
		dbSelectArea("PBR")
		dbSetOrder(1)
		If dbSeek(xFilial("PBR") + TRB->TRB_NUM + STRZERO(TRB->TRB_ANOMES,6) + TRB->TRB_SEQ )
			
			//Valida os status
			If PBR->PBR_A_STAT $ "F,T"
				Alert("Processo ja foi encerrado")
			ElseIf PBR->PBR_A_STAT == "A"
				Alert("Processo Nao Calculado")
			Else

				//Posiciona PBN
				dbSelectArea("PBN")
				dbSetOrder(1)
				dbSeek( xFilial("PBN") + PBR->PBR_A_TIPO )
				
				//Calcula valor do titulo a ser gerado se for retencao de impostos
				If PBN->PBN_A_RECI == 'S'
					If PBR->PBR_A_TOTR + PBR->PBR_A_VLIP + PBR->PBR_A_VLCO > 0
						_cTipoTit := 'NCC'
						_nValtot  := (( PBR->PBR_A_TOTR + PBR->PBR_A_VLIP + PBR->PBR_A_VLCO ) * PBR->PBR_A_PTAF ) / PBR->PBR_A_PTAR 
					Else
						_cTipoTit := 'PR'
						_nValIPI  := Iif( PBR->PBR_A_VLIP < 0 , PBR->PBR_A_VLIP * -1 , PBR->PBR_A_VLIP )
						_nValPCof := Iif( PBR->PBR_A_VLCO < 0 , PBR->PBR_A_VLCO * -1 , PBR->PBR_A_VLCO )
						_nValtot  := (( PBR->PBR_A_TOTR + _nValIPI + _nValPCof ) * PBR->PBR_A_PTAF ) / PBR->PBR_A_PTAR 
					EndIf
					If _nValtot < 0
						_nValtot := _nValtot * -1
					EndIf 
				Else //Calcula valor do titulo a ser gerado para rebate ou acerto cambial 
					If PBR->PBR_A_TOTR > 0
						_nValtot  := PBR->PBR_A_TOTR
						_cTipoTit := 'NCC'
					Else
						_nValtot  := PBR->PBR_A_TOTR * -1
						_cTipoTit := 'PR'
					Endif
				EndIf

				If _nValtot > 0
				
				    //Sequencia de numeracao do titulo
				    If PBN->PBN_A_TIPO == 'AC'
					   _cNumNCC := GetMv("CE_ACCTIT")
					Else   
					   _cNumNCC := GetMv("CE_REBTIT")
					Endif   
					
					//Verifica se ja nao existe o titulo
					dbSelectArea("SE1")
					dbSetOrder(1)
					If !dbSeek( xFilial("SE1") + PBN->PBN_A_PREF + StrZero(Val(_cNumNCC)+1,9) + "1" + _cTipoTit )

						//Incrementa sequencia de numeracao
                        If PBN->PBN_A_TIPO == 'AC'
                            PUTMV("CE_ACCTIT",StrZero(Val(_cNumNCC)+1,9))
						Else   
						    PUTMV("CE_REBTIT",StrZero(Val(_cNumNCC)+1,9))
						Endif   						
                        
						//Moeda do titulo
						_nMoeda := VAL(PBN->PBN_A_MOED)
						
						//Historico do titulo
						If PBN->PBN_A_RECI == 'S' 
							_cHistTit := 'RETENCAO DE IMPOSTOS'
						Else
							_cHistTit := Alltrim(PBR->PBR_A_DESG) + AllTrim(If(PBR->PBR_A_TAMR==0,''," "+Posicione("PBO",1,xFilial("PBO")+transform(PBR->PBR_A_TAMR, "9999") ,"PBO_A_DESC")))
						EndIf
						
						dbSelectArea("SE1")
						aTitulo := 	{{"E1_PREFIXO"	,PBN->PBN_A_PREF     ,Nil},;
						{"E1_FILIAL"	,xFilial("SE1")      ,Nil},;
						{"E1_NUM"		,_cNumNCC       	 ,Nil},;
						{"E1_PARCELA"	,"1"                 ,Nil},;
						{"E1_TIPO"		,_cTipoTit			 ,Nil},;
						{"E1_NATUREZ"	,"101"          	 ,Nil},;
						{"E1_CLIENTE"	,TRB->TRB_CLIENT  	 ,Nil},;
						{"E1_LOJA"		,TRB->TRB_LOJA    	 ,Nil},;
						{"E1_EMISSAO"	,dDataBase  		 ,Nil},;
						{"E1_VENCTO"	,Ctod(_cDtVenc)		 ,Nil},;
						{"E1_VALOR"	    ,_nValtot            ,Nil},;
						{"E1_MOEDA"	    ,_nMoeda             ,Nil},;
						{"E1_TXMOEDA"	,PBR->PBR_A_PTAR     ,Nil},;
						{"E1_HIST"	    ,_cHistTit           ,Nil}}
						
						//MSExecAuto({|x,z,y| FINA040(x,z,y)},aTitulo,,3)
						MSExecAuto({|x,y| FINA040(x,y)},aTitulo,3)
						
						//Se ocorreu erro na rotina automatica
						If lMsErroAuto
							MostraErro()
							DisarmTransaction()
							Break
							Exit
						Endif
						
						//Grava o numero do titulo no rebate
						If PBR->(Reclock("PBR",.F.))
							PBR->PBR_A_NCC  := PBN->PBN_A_PREF + _cNumNCC
							PBR->PBR_A_STAT := "F"
							PBR->(MsUnlock())
						Endif
						
                    Else
		                Aviso( "Erro" , "NCC Ja gerada com mesmo numero do parametro CE_REBTIT " + _cNumNCC , {"Ok"}  )
					Endif
				
				Endif

			Endif
			
		Else
			Aviso( "Erro" , "Processo de Provisao/Rebate nao encontrado." , {"Ok"} )
		Endif
		
		dbSelectArea("TRB")
		TRB->(dbSkip())
		
	End
	
	//Encerra a transacao
	End Transaction
	
	If !lMsErroAuto
		Aviso( "Sucesso" , "NCCs geradas com sucesso !!!" , {"Ok"} )
	Endif
	
Endif

//Fecha TRB
TRB->(dbCloseArea())

//Fecha janela
Close(_oGeraNCC)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFun‡„o    ³ CriaPerg º AUTOR ³ J.Francisco        º DATA ³ 17/01/11    ³±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Cria as perguntas                                          º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function CriaPerg()

Local _aPerg := {}

If SX1->(MsSeek(_cPerg+"01")) .And. AllTrim(SX1->X1_PERGUNT) $ "Numero Processo"
   While !SX1->(EOF()) .AND. _cPerg==SX1->X1_GRUPO 
            RecLock("SX1",.F.)       
            Dbdelete()
            MsUnlock()
            DbSkip()
   EndDo         
Endif 
AAdd(_aPerg, {"Ano (AAAA)"     , "mv_ch1", "C", 4, "G", ""    ,"MV_PAR01"} )
AAdd(_aPerg, {"Mes (MM)"       , "mv_ch2", "C", 2, "G", ""    ,"MV_PAR02"} )

dbSelectArea("SX1")
For _nI := 1 to Len(_aPerg )
	_cOrdem := StrZero(_nI,2)
	If ! dbSeek(_cPerg + _cOrdem )
		RecLock("SX1",.T.)
		SX1->X1_GRUPO		:= _cPerg
		SX1->X1_ORDEM		:= _cOrdem
		SX1->X1_PERGUNT	    := _aPerg[_nI,1]
		SX1->X1_VARIAVL	    := _aPerg[_nI,2]
		SX1->X1_TIPO		:= _aPerg[_nI,3]
		SX1->X1_TAMANHO	    := _aPerg[_nI,4]
		SX1->X1_GSC			:= _aPerg[_nI,5]
		SX1->X1_F3			:= _aPerg[_nI,6]
		SX1->X1_VAR01   	:= _aPerg[_nI,7]
		MsUnlock()
	EndIf
Next _nI

Return(.t.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºFun‡„o    ³ Cr02Marcaº AUTOR ³ J.Francisco        º DATA ³ 17/01/11    ³±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Marca, desmarca os valores de rebates                      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function Cr02Marca(_cMarca)

Local _lMarca	:= IF( TRB->TRB_OK == _cMarca, .f., .t.)

TRB->(RecLock("TRB",.F.))
TRB->TRB_OK := if(_lMarca, _cMarca, "  ")
TRB->(MsUnlock())

Return(.t.)