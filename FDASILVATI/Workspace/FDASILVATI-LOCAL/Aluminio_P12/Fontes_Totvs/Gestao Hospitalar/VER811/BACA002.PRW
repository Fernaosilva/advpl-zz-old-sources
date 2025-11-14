#include "rwmake.ch"
#INCLUDE "TOPCONN.CH"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณPrograma  ณ BACA002  ณ Autor ณ  Wilson Keller / OAJ  ณ Data ณ01/08/2004ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri…o ณ Atualiza arquivo de REMESSA para convenios                 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณUso       ณ Especifico para HOSPITAL SANTANA                           ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function BACA002()
Private oLeTxt
Private cPerg       := "ATUREM"

ValidPerg()

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Montagem da tela de processamento.                                  ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
@ 200,1 TO 410,410 DIALOG oLeTxt TITLE OemToAnsi("Atualiza ARQUIVO de REMESSA")
@ 02,10 TO 080,200
@ 10,018 Say " Este programa ira gerar novo arquivo de REMESSA para os lancamentos"
@ 18,018 Say " do convenio. Para isto ้ necessario gerar a Fatura de remessa"
//@ 26,018 Say
@ 34,018 Say " Sera gravado o campo GAD_CODSP com o Servico Principal"
//@ 42,018 Say
@ 52,018 Say " Especifico para HOSPITAL SANTANA "
@ 70,098 BMPBUTTON TYPE 01 ACTION OkLeTxt()
@ 70,128 BMPBUTTON TYPE 02 ACTION Close(oLeTxt)
@ 70,158 BMPBUTTON TYPE 05 ACTION Pergunte(cPerg,.T.)
Activate Dialog oLeTxt Centered

OFIIA200()

Return(NIL)

Static Function OkLeTxt
Processa({|| AtuARQS() },"Processando........")
dbSelectArea("TRBGR0")
dbCloseArea()
Return(NIL)


// Aglutina valores e quantidade por ATENDIMENTOS e Medicamentos OU Materias.
// Apos grava aglutinado no GR0
Static Function AtuARQS
Local cSql := ""
_CodMat:= ""
_CodMed:= ""
_CodPro:= ""
_cGrp  := GETMV("MV_GRPDESP")

cSql := "SELECT GR0.GR0_REGATE, GBI.GBI_TIPO, SUM(GR0.GR0_QTDSER) QTDSER, SUM(GR0.GR0_QTDSER*GR0.GR0_VALSER) VALSER "
cSql += "FROM " + RetSQLName("GR0") + " GR0 INNER JOIN "
cSql += RetSQLName("GBI") + " GBI ON GR0.GR0_CODSER = GBI.GBI_PRODUT "
cSql += "WHERE GR0.GR0_TIPSER = 'M' AND GR0.D_E_L_E_T_ <> '*' "
cSql += "GROUP BY GR0.GR0_REGATE, GBI.GBI_TIPO "
cSql += "ORDER BY GR0.GR0_REGATE, GBI.GBI_TIPO"
TCQUERY cSql NEW ALIAS "TRBGR0"

cSql := ""

cSql := "SELECT GR0.GR0_REGATE, GR0.GR0_CODSER, SUM(GR0.GR0_QTDSER) QTDSER, SUM(GR0.GR0_QTDSER*GR0.GR0_VALSER) VALSER "
cSql += "FROM " + RetSQLName("GR0") + " GR0 INNER JOIN "
cSql += RetSQLName("GA7") + " GA7 ON GR0.GR0_CODSER = GA7.GA7_CODPRO "
cSql += "WHERE GR0.GR0_TIPSER = 'P' AND GR0.D_E_L_E_T_ <> '*' "
cSql += "  AND GA7.GA7_TIPPRO <> '3' "
cSql += "  AND GA7.GA7_CODGDE IN ("+_cGrp+") "
cSql += "GROUP BY GR0.GR0_REGATE, GR0.GR0_CODSER"
cSql += "ORDER BY GR0.GR0_REGATE, GR0.GR0_CODSER"
TCQUERY cSql NEW ALIAS "TRCGR0"

// INICIO DA GRAVACAO..............................................................
DbSelectArea("GAD")
DbSetOrder(1)
DbSeek(xFilial("GAD") + TRBGR0->GR0_REGATE)

DbSelectArea("GA9")
DbSetOrder(1)
DbSeek(xFilial("GA9") +GAD->GAD_CODCON)
_CodMat :=  GA9->GA9_CODMAT
_CodMed :=  GA9->GA9_CODMed

IF MV_PAR01 <> GAD->GAD_CODCON
	MsgSTOP("Este arquivo nao se refere ao convenio "+ALLTRIM(GA9->GA9_NREDUZ)+"... GERE-O NOVAMENTE !!!","ATENCAO")
	Return(Nil)
Endif

DbSelectArea("GR0")
DBOrderNickName("TIPSER")
DbSeek(xFilial("GR0"))

ProcRegua(RECCOUNT()) // Numero de registros a processar
While !Eof()
	_Apagar :="N"
	
	If VE1->VE1_AGLTPR == "S" // Sim Aglutina procedimento
		If GR0->GR0_TIPSER == "M" .or. GR0->GR0_TIPSER == "P"
			_Apagar := "S"
		Endif
	Else
		If GR0->GR0_TIPSER == "M"
			_Apagar := "S"
		Endif
	EndIf
	
	If _Apagar == "S"
		IncProc("Deletando Mast/Med GR0....")
		RecLock("GR0", .F.)
		DbDelete()
		MsUnlock()
	Endif
	DbSelectArea("GR0")
	Dbskip()
End

APAGA()

// Gravar medicamentos / materiais
dbSelectArea("TRBGR0")
DbGoTop()
While !Eof()
	
	DbSelectArea("GR0")
	Reclock("GR0",.T.)
	GR0->GR0_FILIAL:= xFilial("GR0")
	GR0->GR0_REGATE:= TRBGR0->GR0_REGATE
	GR0->GR0_DATSER:= Posicione("GAD", 1, xFilial("GAD") + TRBGR0->GR0_REGATE, "GAD_DATATE")
	GR0->GR0_CODSER:= IIf(TRBGR0->GBI_TIPO == "0", _CodMat,IIF(TRBGR0->GBI_TIPO == "1",_CodMed,GR0->GR0_CODSER))
	GR0->GR0_HORDES:= Posicione("GAD", 1, xFilial("GAD") + TRBGR0->GR0_REGATE, "GAD_HORATE")
	GR0->GR0_TIPSER:= IIf(TRBGR0->GBI_TIPO == "0", "1",Iif(TRBGR0->GBI_TIPO == "1","2",""))
	GR0->GR0_URGDES:= " "
	GR0->GR0_DESSER:= IIf(TRBGR0->GBI_TIPO == "0", "MATERIAIS",Iif(TRBGR0->GBI_TIPO == "1","MEDICAMENTOS","PROCEDIMENTOS"))
	GR0->GR0_UMDESC:= " "
	GR0->GR0_QTDSER:= IIf(VE1->VE1_QTDUNI == "1",1,TRBGR0->QTDSER) // Se sim grava quant. 1
	GR0->GR0_VALSER:= IIf(VE1->VE1_QTDUNI == "1",TRBGR0->VALSER,TRBGR0->VALSER/TRBGR0->QTDSER)
	GR0->GR0_TIPPRO:= " "
	MsUnlock()
	dbSelectArea("TRBGR0")
	DbSkip()
End

// Gravar Procedimentos
dbSelectArea("TRCGR0")

DbSelectArea("GAD")
DbSetOrder(1)
DbSeek(xFilial("GAD") + TRCGR0->GR0_REGATE)

DbSelectArea("GA9")
DbSetOrder(1)
DbSeek(xFilial("GA9") + GAD->GAD_CODCON)

dbSelectArea("TRCGR0")
DbGoTop()
While !Eof()
	DbSelectArea("GA7")
	DbSetOrder(1)
	DbSeek(xFilial("GA7") + TRCGR0->GR0_CODSER)
	
	DbSelectArea("GR0")
	Reclock("GR0",.T.)
	GR0->GR0_FILIAL:= xFilial("GR0")
	GR0->GR0_REGATE:= TRCGR0->GR0_REGATE
	GR0->GR0_DATSER:= Posicione("GAD", 1, xFilial("GAD") + TRCGR0->GR0_REGATE, "GAD_DATATE")
	GR0->GR0_CODSER:= TRCGR0->GR0_CODSER
	GR0->GR0_HORDES:= Posicione("GAD", 1, xFilial("GAD") + TRCGR0->GR0_REGATE, "GAD_HORATE")
	GR0->GR0_TIPSER:= TRCGR0->GR0_TIPSER
	GR0->GR0_URGDES:= " "
	GR0->GR0_DESSER:= GA7->GA7_DESC
	GR0->GR0_UMDESC:= " "
	GR0->GR0_QTDSER:= TRCGR0->QTDSER
	GR0->GR0_VALSER:= TRCGR0->VALSER /TRCGR0->QTDSER
	GR0->GR0_TIPPRO:= " "
	MsUnlock()
	dbSelectArea("TRCGR0")
	DbSkip()
End

// logica para armazenar no ATENDIMENTO o Codigo do Servico PRINCIPAL
// Campo criado no GAD para guardar qual o servico principal do atendimento faturado.
DbSelectArea("GR0")
DbSetOrder(2)  // GR0_FILIAL+GR0_TIPSER+GR0_REGATE+GR0_VALSER
DbGoTop()
DbSeek(xFilial("GR0")+"P")
While !Eof() .AND. GR0->GR0_TIPSER == "P"
	_REGATE    := GR0->GR0_REGATE
	_CODSER    := "00020010"
	While !eof() .and. _REGATE == GR0->GR0_REGATE .and. GR0->GR0_TIPSER == "P"
		IF SUBSTR(GR0->GR0_CODSER,1,2)>="39"
			_CODSER := GR0->GR0_CODSER
			Exit
		Endif
		Dbskip()
	Enddo
	DbSelectArea("GAD")
	DbSetOrder(1)
	If DbSeek(xFilial("GAD") + _REGATE)
		Reclock("GAD",.F.)
		GAD->GAD_CODSPU := _CODSER
		MsUnlock()
	Endif
	DbSelectArea("GR0")
	DbSetOrder(2)  // GR0_FILIAL+GR0_TIPSER+GR0_REGATE+GR0_VALSER
	Dbskip()
Enddo

Return(Nil)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGravaTotalบAutor  ณ                    บ Data ณ  10/14/04   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ ACERTA VALOR TOTAL  QTDSER   *   VALSER                    บฑฑ
ฑฑบ          ณ Esta gravando no GR0 o valor UNITARIO ... Modificado o     บฑฑ
ฑฑบ          ณ valor e gravado o total                                    บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Funcao em desuso, mudado a logica de gravacao dos Valores  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function GravaTOTAL
//
//
DbSelectArea("GR0")
DbSetOrder(1)
DbSeek(xFilial("GR0"))
ProcRegua(RECCOUNT()) // Numero de registros a processar
While !eof()
	IncProc("Gravando VALOR TOTAL no GR0....")
	IF GR0->GR0_TIPSER != "1" .and. GR0->GR0_TIPSER != "2"
		_CODSER := GR0->GR0_CODSER
		/*
		DbSelectArea("SZA")
		DbSetOrder(1)
		IF DbSeek(xFilial("SZA")+GR0->GR0_CODSER) .and.MV_PAR04 =="1"
		// Utiliza Codigo da Abrange p/taxa
		_CODSER:=SZA->ZA_CODEDI
		Endif
		*/
		DbSelectArea("GR0")
		Reclock("GR0",.F.)
		GR0->GR0_TIPSER  := "0"
		//GR0->GR0_CODSER  := _CODSER
		GR0->GR0_VALSER  := GR0->GR0_QTDSER * GR0->GR0_VALSER
		MsUnlock()
	Endif
	Dbskip()
Enddo

Return(nil)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ APAGA    บAutor  ณ Otacilio A. Junior บ Data ณ  10/14/04   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function apaga

cQuery := 'SELECT MAX(R_E_C_N_O_) RECNO FROM ' + RetSQLName("GR0")
dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), 'CONT', .F., .T.)
nCont := 1
While nCont <= CONT->RECNO
	cQuery := "DELETE FROM "+ RetSQLName("GR0")
	cQuery := cQuery + " WHERE D_E_L_E_T_ = '*'"
	cQuery := cQuery + "   AND R_E_C_N_O_ between "+Str(nCont)+" AND "+Str(nCont+1024)
	nCont := nCont + 1024
	TCSQLEXEC(cQuery)
End
dbSelectArea("CONT")
dbCloseArea()

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณPrograma  ณ Cad_SZA  ณ Autor ณ  Wilson Keller        ณ Data ณ01/08/2004ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri…o ณ AxCadastro para guardar relacao Cod.HS X Cod.ABRANGE       ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณUso       ณ Especifico para HOSPITAL SANTANA                           ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
Especifico para o EDI que relaciona o codigo do Hospital para taxas com os utilizados
pelo Convenio
/*/
User Function Cad_SZA()

Local cVldAlt := ".T." // Validacao para permitir a alteracao. Pode-se utilizar ExecBlock.
Local cVldExc := ".T." // Validacao para permitir a exclusao. Pode-se utilizar ExecBlock.
Private cString := "SZA"
dbSelectArea("SZA")
dbSetOrder(1)
AxCadastro(cString,"Relacao Codigo HS x Abrange - EDI",cVldAlt,cVldExc)

Return


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuno    ณVALIDPERG บ Autor ณ W.Keller           บ Data ณ  15/12/01   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescrio ณ Verifica a existencia das perguntas criando-as caso seja   บฑฑ
ฑฑบ          ณ necessario (caso nao existam).                             บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Programa principal                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/

Static Function ValidPerg

Local _sAlias := Alias()
Local aRegs := {}
Local i,j

dbSelectArea("SX1")
dbSetOrder(1)
cPerg := PADR(cPerg,6)

// Grupo/Ordem/Pergunta/Variavel/Tipo/Tamanho/Decimal/Presel/GSC/Valid/Var01/Def01/Cnt01/Var02/Def02/Cnt02/Var03/Def03/Cnt03/Var04/Def04/Cnt04/Var05/Def05/Cnt05
aAdd(aRegs,{"ATUREM","01","Plano de Saude             ","","","mv_ch1","C",03,0,0,"G","naovazio","mv_par01","","","","","","","","","","","","","","","","","","","","","","","GA9","","",""})
aAdd(aRegs,{"ATUREM","02","Quantidade Unica (1)       ","","","mv_ch2","C",01,0,0,"G","naovazio","mv_par03","Sim","","","","","Nao","","","","","","","","","","","","","","","","","","","",""})
aAdd(aRegs,{"ATUREM","03","Aglutina Procedimento      ","","","mv_ch3","C",01,0,0,"G","naovazio","mv_par03","Sim","","","","","Nao","","","","","","","","","","","","","","","","","","","",""})
aAdd(aRegs,{"ATUREM","04","Utiliza Cod.Abrange p/taxa ","","","mv_ch4","C",01,0,0,"G","naovazio","mv_par04","Sim","","","","","Nao","","","","","","","","","","","","","","","","","","","",""})

For i:=1 to Len(aRegs)
	If !dbSeek(cPerg+aRegs[i,2])
		RecLock("SX1",.T.)
		For j:=1 to FCount()
			If j <= Len(aRegs[i])
				FieldPut(j,aRegs[i,j])
			Endif
		Next
		MsUnlock()
	Endif
Next


dbSelectArea(_sAlias)

Return
