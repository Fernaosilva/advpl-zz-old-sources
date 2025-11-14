#INCLUDE "rwmake.ch"
#INCLUDE "TOPCONN.CH"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณCRWM02    บ Autor ณ Alessandro Freire  บ Data ณ  06/10/04   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Gera o arquivo de envio para a SITCAR.                     บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ EDI SITCAR                                                 บฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ  PROGRAMADOR  ณ  DATA  ณ ALTERACAO OCORRIDA 				          ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณJ.Francisco    ณ17/01/11ณTratamento para tipos pelo Grupo              ณฑฑ
ฑฑณ               ณ        ณChamado : 208014 Projeto A024/10              ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
User Function CRWM02()

Private cPerg		:= "CRWM02"
Private oGeraTxt
Private cString	:= "SF2"

dbSelectArea("SF2")
dbSetOrder(1)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Montagem da tela de processamento.                                  ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

CriaPerg()
Pergunte(cPerg,.f.)

@ 200,1 TO 390,390 DIALOG oGeraTxt TITLE OemToAnsi("Gerao de Arquivo Texto")
@ 02,10 TO 080,180
@ 10,018 Say " Este programa ira gerar um arquivo texto, conforme os parame- "
@ 18,018 Say " tros definidos  pelo usuario,  com os registros do arquivo de "
@ 26,018 Say " SF2 - Notas fiscais de saํda para o EDI entre Crown e Sitcar. "

@ 80,098 BMPBUTTON TYPE 01 ACTION OkGeraTxt()
@ 80,128 BMPBUTTON TYPE 02 ACTION Close(oGeraTxt)
@ 80,158 BMPBUTTON TYPE 05 ACTION Pergunte(cPerg,.T.)

Activate Dialog oGeraTxt Centered

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuno    ณ OKGERATXTบ Autor ณ Alessandro Freire  บ Data ณ  06/10/04   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescrio ณ Funcao chamada pelo botao OK na tela inicial de processamenบฑฑ
ฑฑบ          ณ to. Executa a geracao do arquivo texto.                    บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Programa principal                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function OkGeraTxt

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Cria o arquivo texto                                                ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

Private cArqTxt := "c:\edi_sitcar\E"+StrTran(Time(),":","")+".EDI"
Private nHdl    := fCreate(cArqTxt)

Private cEOL    := "CHR(13)+CHR(10)"
If Empty(cEOL)
	cEOL := CHR(13)+CHR(10)
Else
	cEOL := Trim(cEOL)
	cEOL := &cEOL
Endif

If nHdl == -1
	MsgAlert("O arquivo de nome "+cArqTxt+" nao pode ser executado! Verifique os parametros.","Atencao!")
	Return
Endif

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Inicializa a regua de processamento                                 ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

Processa({|| RunCont() },"Processando...")
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuno    ณ RUNCONT  บ Autor ณ Alessandro freire  บ Data ณ  06/10/04   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescrio ณ Funcao auxiliar chamada pela PROCESSA.  A funcao PROCESSA  บฑฑ
ฑฑบ          ณ monta a janela com a regua de processamento.               บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Programa principal                                         บฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€O INICIAL.		      ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ  PROGRAMADOR  ณ  DATA  ณ ALTERACAO OCORRIDA 				          ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณJ.Francisco    ณ17/01/11ณTratamento para tipos pelo Grupo-Proj. A024/10ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function RunCont()

Local nTamLin, cLin, cCpo, oDlg, oMark
Local cQuery, aCpoBrow
Local cMarca	:= GetMark()
Local nOpc		:= 0
Local lInverte	:= .f.

// Executa a sele็ใo dos registros
cQuery	:= "SELECT    ' ' F2_OK, F2.F2_DOC, F2.F2_SERIE, F2.F2_TPFRETE, F2.F2_EMISSAO, F2.F2_CLIENTE, F2.F2_LOJA, A1.A1_NREDUZ, F2_VALBRUT, F2_PBRUTO, A1_CGC "
cQuery	+= "FROM      "+RetSqlName("SF2")+" F2, "+RetSqlName("SA1")+" A1 "
cQuery	+= "WHERE     F2.F2_EMISSAO BETWEEN '"+DTOS(mv_par01)+"' AND '"+DTOS(mv_par02)+"' "
cQuery	+= "AND       F2.F2_CLIENTE  BETWEEN '"+mv_par03+"' AND '"+mv_par04+"' "
cQuery	+= "AND       F2.F2_DOC  BETWEEN '"+mv_par05+"' AND '"+mv_par06+"' "
cQuery	+= "AND       F2_SERIE = '" +mv_par07+ "' "
cQuery	+= "AND       F2.F2_TRANSP  BETWEEN '"+mv_par08+"' AND '"+mv_par09+"' "
cQuery	+= "AND       F2.F2_TIPO = 'N' "
cQuery	+= "AND       F2.D_E_L_E_T_ <> '*' "
cQuery	+= "AND       F2.F2_FILIAL = '"+xFilial("SF2")+"' "
cQuery	+= "AND       A1.D_E_L_E_T_ <> '*' "
cQuery	+= "AND       A1.A1_FILIAL = '"+xFilial("SA1")+"' "
cQuery	+= "AND       A1.A1_COD||A1.A1_LOJA = F2.F2_CLIENTE||F2_LOJA "
cQuery	+= "ORDER BY  F2_DOC, F2_SERIE "

cQuery := ChangeQuery(cQuery)
dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), "TRBF2", .T., .T.)
// Acerta os tipos dos campos
//TcSetField("TRBF2","F2_VALBRUT","N",20,2)
//TcSetField("TRBF2","F2_PBRUTO" ,"N",20,2)

// array contendo a formata็ใo dos campos que serใo vistos na markbrowse
aCpoBrw := {{ "TRB_OK"     ,, " "         , "@!"					},;
{ "TRB_DOC"    ,, "Nota"      , "999999"				},;
{ "TRB_SERIE"  ,, "S้rie"     , "@!"					},;
{ "TRB_TPFRET" ,, "Frete"     , "@!"      			},;
{ "TRB_EMISSA" ,, "Emissao"	, "@!"					},;
{ "TRB_CLIENT" ,, "Cliente"	, "@!"					},;
{ "TRB_LOJA"   ,, "Loja"		, "@!"					},;
{ "TRB_NREDUZ" ,, "Nome Reduz", "@!"					},;
{ "TRB_VALBRU" ,, "Valor"		, "@E 9,999,999.99"	},;
{ "TRB_PBRUTO" ,, "Peso"		, "@E 999,999.99"		},;
{ "TRB_CNPJ"   ,, "CNPJ"      , "@R 99.999.999/9999-99" } }

// array contendo os campos que serใo vistos na markbrowse
aArqBrw := {{ "TRB_OK"     ,"C", 02, 00},;
{ "TRB_DOC"    ,"C", 06, 00},;
{ "TRB_SERIE"  ,"C", 03, 00},;
{ "TRB_TPFRET" ,"C", 01, 00},;
{ "TRB_EMISSA" ,"C", 08, 00},;
{ "TRB_CLIENT" ,"C", 06, 00},;
{ "TRB_LOJA"   ,"C", 02, 00},;
{ "TRB_NREDUZ" ,"C", 20, 00},;
{ "TRB_VALBRU" ,"N", 20, 02},;
{ "TRB_PBRUTO" ,"N", 20, 02},;
{ "TRB_CNPJ"   ,"C", 14, 02} }

cArqBrw := CriaTrab(aArqBrw,.t.)
dbUseArea(.T., ,cArqBrw, 'TRB', .T., .F.)

// Grava os campos selecionados no arquivo de trabalho
dbSelectArea("TRBF2")
dbGoTop()
While ! Eof()
	RecLock("TRB",.T.)
	TRB->TRB_OK			:= "  "
	TRB->TRB_DOC		:= TRBF2->F2_DOC
	TRB->TRB_SERIE		:= TRBF2->F2_SERIE
	TRB->TRB_TPFRET	:= TRBF2->F2_TPFRETE
	TRB->TRB_EMISSA	:= TRBF2->F2_EMISSAO
	TRB->TRB_CLIENT	:= TRBF2->F2_CLIENTE
	TRB->TRB_LOJA		:= TRBF2->F2_LOJA
	TRB->TRB_NREDUZ	:= TRBF2->A1_NREDUZ
	TRB->TRB_VALBRU	:= TRBF2->F2_VALBRUT
	TRB->TRB_PBRUTO	:= TRBF2->F2_PBRUTO
	TRB->TRB_CNPJ		:= TRBF2->A1_CGC
	MsUnlock()
	dbSelectArea("TRBF2")
	dbSkip()
Enddo

// Fecha a query
dbCloseArea()
dbSelectArea("TRB")
dbgotop()

oDlg := MSDIALOG():Create()
oDlg:cName := "oDlg"
oDlg:cCaption := "EDI SITCAR - Selecione as notas para enviar"
oDlg:nLeft := 0
oDlg:nTop := 0
oDlg:nWidth := 728
oDlg:nHeight := 312
oDlg:lShowHint := .F.
oDlg:lCentered := .F.

oMark := MsSelect():New("TRB","TRB_OK",,aCpoBrw,@lInverte,cMarca,{0,0,0,0},,,oDlg)
oMark:oBrowse:Refresh()
oMark:oBrowse:nLeft := 5
oMark:oBrowse:nTop := 7
oMark:oBrowse:nWidth := 710
oMark:oBrowse:nHeight := 225
oMark:bAval               := { || Cr02Marca(cMarca) }
oMark:oBrowse:lhasMark    := .T.
oMark:oBrowse:lCanAllmark := .F.

oSbtnOk := SBUTTON():Create(oDlg)
oSbtnOk:cName := "oSbtnOk"
oSbtnOk:nLeft := 662
oSbtnOk:nTop := 245
oSbtnOk:nWidth := 52
oSbtnOk:nHeight := 22
oSbtnOk:lShowHint := .F.
oSbtnOk:lReadOnly := .F.
oSbtnOk:Align := 0
oSbtnOk:lVisibleControl := .T.
oSbtnOk:nType := 1
oSbtnOk:bAction := {|| nOpc := 1, oDlg:End() }

oSBtnSair := SBUTTON():Create(oDlg)
oSBtnSair:cName := "oSBtnSair"
oSBtnSair:nLeft := 604
oSBtnSair:nTop := 245
oSBtnSair:nWidth := 52
oSBtnSair:nHeight := 22
oSBtnSair:lShowHint := .F.
oSBtnSair:lReadOnly := .F.
oSBtnSair:Align := 0
oSBtnSair:lVisibleControl := .T.
oSBtnSair:nType := 2
oSBtnSair:bAction := {|| oDlg:end() }

oDlg:lCentered := .t.
oDlg:bInit	:= {|| oMark:oBrowse:Refresh() }
oDlg:Activate()

dbSelectArea("TRB")
dbGoTop()

ProcRegua(RecCount()) // Numero de registros a processar

While !EOF()
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Incrementa a regua                                                  ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	
	IncProc()
	
	IF Empty(TRB->TRB_OK)
		dbSkip()
		Loop
	EndIf
	
	cCpo	:= "1"
	cCpo	+= "331743350000185"
	cCpo	+= TRB->TRB_TPFRET
	cCpo	+= SubStr(TRB->TRB_EMISSAO,7,2)+SubStr(TRB->TRB_EMISSAO,5,2)+SubStr(TRB->TRB_EMISSAO,1,4)
	cCpo	+= TRB->TRB_SERIE
	cCpo	+= TRB->TRB_DOC+Space(04)
	cCpo	+= StrZero( TRB->TRB_VALBRU * 100, 16 )
	cCpo	+= StrZero( TRB->TRB_PBRUTO * 100, 15 )
	cCpo	+= Repl("0",28)
	cCpo	+= TRB->TRB_CNPJ
	cCpo	+=	cEol
	
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Gravacao no arquivo texto. Testa por erros durante a gravacao da    ณ
	//ณ linha montada.                                                      ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	
	If fWrite(nHdl,cCpo,Len(cCpo)) != Len(cCpo)
		If !MsgAlert("Ocorreu um erro na gravacao do arquivo. Continua?","Atencao!")
			Exit
		Else
			dbSkip()
			Loop
		Endif
	Endif
	
	dbSelectArea("SD2")
	dbSetOrder(3)
	dbSeek(xFilial()+TRB->TRB_DOC+TRB->TRB_SERIE+TRB->TRB_CLIENT+TRB->TRB_LOJA)
	
	While xFilial()+TRB->TRB_DOC+TRB->TRB_SERIE+TRB->TRB_CLIENT+TRB->TRB_LOJA == ;
		xFilial()+SD2->D2_DOC+SD2->D2_SERIE+SD2->D2_CLIENTE+SD2->D2_LOJA
		
*-----------------------------------------*
*Alterado por J.Francisco em 17/01/11 - A024/10 *
*-----------------------------------------*		
		cGrp	:= posicione("SBM",1,xFilial("SBM") + SD2->D2_GRUPO, "BM_A_TIPO")
*-----------------------------------------*		

		cCpo	:= "2"
		cCpo	+= StrZero( Val( SD2->D2_COD ), 09 )
		cCpo	+= StrZero( SD2->D2_QUANT * 100, 15 )
		
*-----------------------------------------*
*Alterado por J.Francisco em 17/01/11 - A024/10 *
*-----------------------------------------*
	if cGrp <> "O"
		cCpo	+= cGrp
	endif
*-----------------------------------------*
		
		cCpo	+= cEol
		
		If fWrite(nHdl,cCpo,Len(cCpo)) != Len(cCpo)
			If !MsgAlert("Ocorreu um erro na gravacao do arquivo. Continua?","Atencao!")
				Exit
			Else
				dbSkip()
				Loop
			Endif
		Endif
		
		dbSkip()
	Enddo
	
	dbSelectArea("TRB")
	dbSkip()
EndDo

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ O arquivo texto deve ser fechado, bem como o dialogo criado na fun- ณ
//ณ cao anterior.                                                       ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

fClose(nHdl)
Close(oGeraTxt)

DBSELECTAREA("TRB")
dbCloseArea()
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณCR02marca บAutor  ณ Alessandro Freire  บ Data ณ  10/07/04   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Marca, desmarca as notas fiscais                           บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function Cr02Marca(cMarca)

Local lMarca	:= IIF( TRB->TRB_OK == cMarca, .f., .t.)

RecLock("TRB",.F.)
TRB->TRB_OK := iif(lMarca, cMarca, "  ")
MsUnlock()

Return(.t.)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณCriaPerg  บAutor  ณ Alessandro Freire  บ Data ณ  10/07/04   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Cria as perguntas                                          บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function CriaPerg()

Local aPerg := {}
Local _aRegs := {}
Local _CPERG := ""

/*AAdd( aPerg, {"Emissใo Inicial",	 		"mv_ch1",	"D", 08, "G", ""    } )
AAdd( aPerg, {"Emissใo Inicial", 			"mv_ch2",	"D", 08, "G", ""    } )
AAdd( aPerg, {"Cliente Inicial", 			"mv_ch3",	"C", 06, "G", "CLI" } )
AAdd( aPerg, {"Cliente Final  ",	 		"mv_ch4",	"C", 06, "G", "CLI" } )
AAdd( aPerg, {"Nota Inicial   ", 			"mv_ch5",	"C", 06, "G", ""    } )
AAdd( aPerg, {"Nota Final     ", 			"mv_ch6",	"C", 06, "G", ""    } )
AAdd( aPerg, {"S้rie          ", 	   		"mv_ch7",	"C", 03, "G", ""    } )
AAdd( aPerg, {"Transportadora Inicial",		"mv_ch8",	"C", 06, "G", "SA4" } )
AAdd( aPerg, {"Transportadora Final  ", 	"mv_ch9",	"C", 06, "G", "SA4" } )
//AAdd( aPerg, {"Produto Inicial", 			"mv_chA", 	"C", 15, "G", "SB1"} )
//AAdd( aPerg, {"Produto Final", 				"mv_chB", 	"C", 15, "G", "SB1"} )
//AAdd( aPerg, {"Grupo Inicial", 				"mv_chC", 	"C", 04, "G", "SBM"} )
//AAdd( aPerg, {"Grupo Final", 				"mv_chD", 	"C", 04, "G", "SBM"} )

dbSelectArea("SX1")
For nI := 1 to Len( aPerg )
	cOrdem := StrZero(ni,2)
	If ! dbSeek( cPerg + cOrdem )
		RecLock("SX1",.T.)
		SX1->X1_GRUPO		:= cPerg
		SX1->X1_ORDEM		:= cOrdem
		SX1->X1_PERGUNT	:= aPerg[nI,1]
		SX1->X1_VARIAVL	:= aPerg[nI,2]
		SX1->X1_TIPO		:= aPerg[nI,3]
		SX1->X1_TAMANHO	:= aPerg[nI,4]
		SX1->X1_GSC			:= aPerg[nI,5]
		SX1->X1_F3			:= aPerg[nI,6]
		MsUnlock()
	EndIf
Next nI*/

aAdd(_aRegs,{_cPerg,"01","Emissใo Inicial","","","MV_CH1","D",8,0,0,"G","","MV_PAR01","","","","","","","","","","","","","","","","","","","","","","","","","","","","","",""})
aAdd(_aRegs,{_cPerg,"02","Emissใo Inicial","","","MV_CH2","D",8,0,0,"G","","MV_PAR02","","","","","","","","","","","","","","","","","","","","","","","","","","","","","",""})
aAdd(_aRegs,{_cPerg,"03","Cliente Inicial" ,"","","MV_CH3","C",6,0,0,"G","","MV_PAR03","","","","","","","","","","","","","","","","","","","","","","","","","CLI","","","","",""})
aAdd(_aRegs,{_cPerg,"04","Cliente Final" ,"","","MV_CH4","C",6,0,0,"G","","MV_PAR04","","","","","","","","","","","","","","","","","","","","","","","","","CLI","","","","",""})
aAdd(_aRegs,{_cPerg,"05","Nota Inicial" ,"","","MV_CH5","C",9,0,0,"G","","MV_PAR05","","","","","","","","","","","","","","","","","","","","","","","","","","","","","",""})
aAdd(_aRegs,{_cPerg,"06","Nota Final" ,"","","MV_CH6","C",9,0,0,"G","","MV_PAR06","","","","","","","","","","","","","","","","","","","","","","","","","","","","","",""})
aAdd(_aRegs,{_cPerg,"07","S้rie" ,"","","MV_CH7","C",3,0,0,"G","","MV_PAR07","","","","","","","","","","","","","","","","","","","","","","","","","","","","","",""})
aAdd(_aRegs,{_cPerg,"08","Transportadora Inicial" ,"","","MV_CH8","C",6,0,0,"G","","MV_PAR08","","","","","","","","","","","","","","","","","","","","","","","","","SA4","","","","",""})
aAdd(_aRegs,{_cPerg,"09","Transportadora Final" ,"","","MV_CH9","C",6,0,0,"G","","MV_PAR09","","","","","","","","","","","","","","","","","","","","","","","","","SA4","","","","",""})

//Atualizacao do SX1 com os parametros criados
dbSelectArea("SX1")
dbSetorder(1)
For _i:=1 to Len(_aRegs)
	If !dbSeek(_cPerg + _aRegs[_i,2] )
		RecLock("SX1",.t.)
		For _j := 1 to FCount()
			If _j <= Len(_aRegs[_i])
				FieldPut( _j, _aRegs[_i,_j] )
			Endif
		Next
		MsUnlock()
	Endif
Next

Return(.t.)
