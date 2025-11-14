#include "rwmake.ch"     
#INCLUDE "TOPCONN.CH"
       
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ ALUFAT77 ³ AUTOR ³ J.Francisco           ³ DATA ³ 17/01/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Exclusao de Notas de Credito do Rebate                     ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ Motivo da Alteracao                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³Chamado : 208014 Projeto A024/10                 ³±±
±±³ Cristiane  ³14/01/13³Chamado 252887-novo tratamento para fina070      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

USER FUNCTION ALUFAT77

Private _cPerg   := ''
Private _cTitulo   := ''
Private _dDataBaix := dDataBase
Private _dDataCred := dDataBase
Private _cMudaPar  := Space(06)

_aCampos    := {}
_Linha      := 0
_nOpcA      := 0

_cMudaPar := GetMv("CE_REBNCC")

MsAguarde({|| FilREB77() },"Aguarde","Este processamento poderá levar alguns minutos...")

Return Nil                             

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ FILREB77 ³ AUTOR ³ J.Francisco           ³ DATA ³ 17/01/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Cria tabela Auxiliar de Notas de Credito do Rebate         ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ Motivo da Alteracao                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³Chamado : 208014 Projeto A024/10                 ³±±
±±³            ³        ³                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function FILREB77 

Local _nTamLin, _cLin, _cCpo, _oDlg, _oMark
Local _cQuery, _acpobrw,_aCampos,_aStru
Local _nOpc		:= 0
Local _lInverte	:= .f.

Private _cEol := CHR(13)+CHR(10)

Private _cMarca	:= GetMark()

PRIVATE _cE1PREB,_cdatai,_cdataf,_cCliini,_clojini,_cClifin,_clojfin,_cAss1,_cAss2,_cAss3,_cAss4,_cCreditoi,_cCreditof

_cE1PREB := GetMv("CE_PRFREB")
_nccreb  := GetMv("CE_REBNCC")
if _cMudaPar <> _nccreb .And. !Empty(_cMudaPar)
   _nccreb := _cMudaPar
Endif  

_acpobrw := {}
_aCampos := {}
_aStru   := {}

// Executa a seleção dos registros
_cQuery := "SELECT E1_OK,E1_PREFIXO,E1_NUM,E1_PARCELA,E1_TIPO,E1_NATUREZ,E1_CLIENTE," + _cEol
_cQuery += " E1_LOJA,E1_EMISSAO,E1_VENCTO,E1_VALOR,E1_MOEDA,E1_TXMOEDA,E1_HIST, E1_A_REB " + _cEol
_cQuery += "  FROM "+RetSqlName("SE1") + " SE1 " + _cEol
_cQuery += " WHERE E1_FILIAL = '"+xFilial("SE1")+"'" + _cEol
_cQuery += "   AND E1_TIPO IN ('" +_cE1PREB+ "')" + _cEol
_cQuery += "   AND E1_PREFIXO IN ('" +_cE1PREB+ "')" + _cEol
_cQuery += "   AND E1_A_REB = E1_NUM  " + _cEol
_cQuery += "   AND SE1.D_E_L_E_T_<>'*'" + _cEol
_cQuery += "   AND E1_BAIXA = ' ' " + _cEol

_cQuery += "ORDER BY E1_FILIAL,E1_OK,E1_CLIENTE,E1_LOJA,E1_PREFIXO,E1_NUM,E1_PARCELA" + _cEol


_aCampos := {"E1_OK",;
            "E1_CLIENTE",;
            "E1_LOJA",;
            "E1_PREFIXO",;
            "E1_NUM",;
            "E1_PARCELA",;
            "E1_TIPO",;
            "E1_VALOR",;
            "E1_EMISSAO",;
            "E1_VENCTO",;
            "E1_MOEDA",;
            "E1_TXMOEDA",;
            "E1_HIST",;
            "E1_A_REB"}

For i:=1 to Len(_aCampos)
    SX3->(dbsetorder(2))
    IF SX3->(dbseek(_aCampos[i]))
       // array contendo a formatação dos campos que serão vistos na markbrowse
       aadd(_acpobrw,{SX3->X3_CAMPO,,SX3->X3_TITULO,SX3->X3_PICTURE})
       // array contendo os campos que serão vistos na markbrowse
       aadd(_aStru,{SX3->X3_CAMPO,SX3->X3_TIPO,SX3->X3_TAMANHO,SX3->X3_DECIMAL})
    endif   
Next i


//memowrit(CurDir()+"Query\alufat77"+cEmpant+".sql",_cquery)//monta query de sql

_cArqTrab := CriaTrab(_aStru,.T.) // Nome do arquivo temporario
dbUseArea(.T.,__LocalDriver,_cArqTrab,"TRBREB",.T.,.F.)

Processa({||SqlToTrb(_cQuery, _aStru, "TRBREB")}) // Cria arquivo temporario

// array contendo a formatação dos campos que serão vistos na markbrowse

// GERA E IMPRIME RELATORIO DE NOTA DE CREDITO DE REBATE


   dbSelectArea("TRBREB")
   dbgotop()

   _oDlg := MSDIALOG():Create()
   _oDlg:cName := "_oDlg"
   _oDlg:cCaption := "Selecione as Notas de Creditos a ser Excluida"
   _oDlg:nLeft := 0
   _oDlg:nTop := 0
   _oDlg:nWidth := 728
   _oDlg:nHeight := 312
   _oDlg:lShowHint := .F.
   _oDlg:lCentered := .F.

   _oMark := MsSelect():New("TRBREB","E1_OK",,_acpobrw,@_lInverte,_cMarca,{0,0,0,0},,,_oDlg)
   _oMark:oBrowse:Refresh()
   _oMark:oBrowse:nLeft := 5
   _oMark:oBrowse:nTop := 7
   _oMark:oBrowse:nWidth := 710
   _oMark:oBrowse:nHeight := 225
   _oMark:bAval               := { || Cr77Marca(_cMarca) }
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
   _oSBtnSair:bAction := {|| _nOpc := 0,_oDlg:end() }

   _oDlg:lCentered := .t.
   _oDlg:bInit	:= {|| _oMark:oBrowse:Refresh() }
   _oDlg:Activate()

                 
   if _nOpc=0
      DBSELECTAREA("TRBREB")
      dbCloseArea()
      return (.t.)
   endif



               
MsAguarde({|| IMPALUFAT77() },"Aguarde","Excluindo Carta de Credito...")


return (.t.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³IMPALUFAT77³AUTOR ³ J.Francisco           ³ DATA ³ 17/01/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Processa Exclusao de Notas de Credito do Rebate            ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ Motivo da Alteracao                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³Chamado : 208014 Projeto A024/10                 ³±±
±±³            ³        ³                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function IMPALUFAT77

Local   _nVez := 1                       
Local   _nTotal := 0            
Local   _cQueryw := '' 
Private lMsErroAuto := .F.

ProcRegua(RecCount()) // Numero de registros a processar

Begin Transaction


dbSelectArea("TRBREB")
dbgotop()

Do While !TRBREB->(eof())
	
	IncProc()
	
	IF Empty(TRBREB->E1_OK)
		dbSkip()
		Loop
	EndIf
	_aTitulo := 	{{"E1_PREFIXO"	,TRBREB->E1_PREFIXO     ,Nil},;
	{"E1_FILIAL"	,xFilial("SE1")      ,Nil},;
	{"E1_NUM"		,TRBREB->E1_NUM	 ,Nil},;
	{"E1_PARCELA"	,TRBREB->E1_PARCELA                 ,Nil},;
	{"E1_TIPO"		,TRBREB->E1_TIPO			 ,Nil},;
	{"E1_CLIENTE"	,TRBREB->E1_CLIENTE			 ,Nil},;
	{"E1_LOJA"   	,TRBREB->E1_LOJA			 ,Nil}}
	MSExecAuto({|x,y| FINA040(x,y)},_aTitulo,5)
	If lMsErroAuto
		MostraErro()
		DisarmTransaction()
		Break
	Endif
	                                         
	
	_cQueryw := "SELECT E1_PREFIXO,E1_NUM,E1_PARCELA,E1_TIPO,E1_NATUREZ,E1_CLIENTE," + _cEol
	_cQueryw += " E1_LOJA, E1_A_REB " + _cEol
	_cQueryw += "  FROM "+RetSqlName("SE1") + " SE1 " + _cEol
	_cQueryw += " WHERE E1_FILIAL = '"+xFilial("SE1")+"'" + _cEol
	_cQueryw += "   AND E1_TIPO IN ('NCC','PR')" + _cEol
	_cQueryw += "   AND E1_PREFIXO IN ('REB','ACC')" + _cEol
	_cQueryw += "   AND E1_A_REB = '"+TRBREB->E1_A_REB + "' " + _cEol
	_cQueryw += "   AND E1_A_PREB = '"+_cE1PREB +"' " + _cEol
	_cQueryw += "   AND SE1.D_E_L_E_T_<>'*'" + _cEol
	_cQueryw += "   AND E1_BAIXA <> ' ' " + _cEol
	_cQueryw += "ORDER BY E1_FILIAL,E1_OK,E1_CLIENTE,E1_LOJA,E1_PREFIXO,E1_NUM,E1_PARCELA" + _cEol
	
	//memowrit(CurDir()+"Query\alufat77a"+cEmpant+".sql",_cQueryw)//monta query de sql
	
	_cQueryw  := ChangeQuery(_cQueryw)
	DbUseArea( .T., "TopConn", TCGenQry(,,_cQueryw), "TRBTRAB", .F., .F. )
	
	dbSelectArea("TRBTRAB")
	Do While !TRBTRAB->(eof())
		_cTitulo  := TRBTRAB->E1_PREFIXO+TRBTRAB->E1_NUM+TRBTRAB->E1_PARCELA+TRBTRAB->E1_TIPO
		If  U_M077canBx(_cTitulo,dDatabase,dDatabase)
			Break
		Endif
		
		_cQueryx := "SELECT PBR_A_NCC,PBR_A_TOTR,PBR_A_CDCL,PBR_A_LJCL,PBR_A_VENR,PBR_A_NUM,PBR_A_AAMM,PBR_A_SEQ" + _cEol
		_cQueryx += "  FROM "+RetSqlName("PBR") + " PBR " + _cEol
		_cQueryx += " WHERE PBR_FILIAL = '"+xFilial("PBR")+"'" + _cEol
		_cQueryx += "   AND PBR_A_NCC IN ('"+TRBTRAB->E1_PREFIXO+TRBTRAB->E1_NUM+"')" + _cEol
		_cQueryx += "   AND PBR_A_STAT = 'T' " + _cEol
		_cQueryx += "   AND PBR.D_E_L_E_T_<>'*'" + _cEol
		
		//memowrit(CurDir()+"Query\alufat77a"+cEmpant+".sql",_cQueryx)//monta query de sql
		
		_cQueryx  := ChangeQuery(_cQueryx)
		DbUseArea( .T., "TopConn", TCGenQry(,,_cQueryx), "TRBPBR", .F., .F. )
		dbSelectArea("TRBPBR")
		dbSelectArea("PBR")
		DbSeek(xFilial("PBR")+TRBPBR->PBR_A_NUM+STR(TRBPBR->PBR_A_AAMM,6,0)+TRBPBR->PBR_A_SEQ)
		if Reclock("PBR",.F.)
		   PBR->PBR_A_STAT  := 'F'
		   MsUnlock()
		Endif
		dbSelectArea("SE1")
		if Reclock("SE1",.F.)
			SE1->E1_A_REB  := ''
			SE1->E1_A_PREB := ''
			IF SE1->E1_TIPO == 'NCC ' .AND. TRBPBR->PBR_A_TOTR < 0
				SE1->E1_TIPO    := 'PR'
			ENDIF
			SE1->E1_VENCTO  := STOD(TRBPBR->PBR_A_VENR)
			SE1->E1_VENCREA := STOD(TRBPBR->PBR_A_VENR)
			MsUnlock()
		Endif
		dbSelectArea("TRBPBR")
		dbclosearea()
	    dbSelectArea("TRBTRAB")
		TRBTRAB->(dbskip())
	Enddo
    dbSelectArea("TRBTRAB")
	dbclosearea()
	dbSelectArea("TRBREB")
	TRBREB->(dbskip())
	
Enddo
End Transaction

dbSelectArea("TRBREB")
dbclosearea()

Return     

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±³Programa  ³U_M077canBxº AUTOR³ J.Francisco        º DATA ³    07/01/11 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Exclui Baixa do titulo por Dacao                           º±±
±±º          ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function M077canBx(_cTitulo,_dDataBaix,_dDataCred) 

Local _nSalvRec := 0
Local _nTotAbat := 0
Local _aCabItem := {}
Local _aArea    := GetArea()
Local _dDataAnt := dDataBase
Local _lRet     := .F.

Private lMsErroAuto := .F.

dbSelectArea("SE1")
dbsetOrder(1)
If dbSeek(xFilial("SE1")+_cTitulo)
	
	//---Somente aqueles que foram baixados !!!
	If !Empty(E1_BAIXA) 
		_nSalvRec 	:= SE1->(RecNO())
		SE1->( dbGoTo( _nSalvRec ) )
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Monta o array de importacao de dados para a funcao Fina070  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//----------------------------------------
// Alterado por Cristiane  - 14/01/13
//----------------------------------------
		_aCabItem := {}		
		aAdd( _aCabItem , {"E1_PREFIXO",   E1_PREFIXO,       NIL})
		aAdd( _aCabItem , {"E1_NUM",       E1_NUM    ,       NIL})
		aAdd( _aCabItem , {"E1_TIPO",      E1_TIPO   ,       NIL})
		aAdd( _aCabItem , {"E1_PARCELA",   E1_PARCELA,       NIL})
		aAdd( _aCabItem , {"E1_CLIENTE",   E1_CLIENTE,       NIL})
		aAdd( _aCabItem , {"E1_BAIXA",     E1_BAIXA,       NIL})
		aAdd( _aCabItem , {"E1_LOJA",      E1_LOJA   ,       NIL})
		If Len(_aCabItem) > 0
			_cNum := AllTrim( SE1->E1_NUM )
			lMSErroAuto := .F.
			dDataBase := E1_BAIXA
//			Fina070( _aCabItem , 5,,52)     
			MSExecAuto({|x,y| FINA070(x,y)},_aCabItem , 6)
//----------------------------------------			
			dDataBase := _dDataAnt			
			If lMSErroAuto
				_lRet := .F.
				ApMsgAlert( "Erro ao efetuar Exclusão de baixa por Dacao do titulo" + _cTitulo )  // Erro ao efetuar baixa por Dacao do titulo ...
				DisarmTransaction()
				MostraErro()
				Break
			EndIf
			
		EndIf
	Else
		lMSErroAuto := .T.   // Nao foi baixado o titulo 
	EndIf
Else
	lMSErroAuto := .T.   // Nao achou o titulo, nao pode cancelar baixar
Endif

RestArea(_aArea)

Return(lMSErroAuto)



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CR77marca º AUTOR ³ J.Francisco        º DATA ³ 07/01/11    ³±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Marca, desmarca os valores de rebates                      º±±
±±º          ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function Cr77Marca(_cMarca)

Local _lMarca	:= IF( TRBREB->E1_OK == _cMarca, .f., .t.)

RecLock("TRBREB",.F.)
TRBREB->E1_OK := if(_lMarca, _cMarca, "  ")
MsUnlock()

Return(.t.)

