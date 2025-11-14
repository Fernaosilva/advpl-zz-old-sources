#include "rwmake.ch"
#INCLUDE "TOPCONN.CH"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณPrograma  ณ HSEDI001 ณ Autor ณ  Wilson Keller / OAJ  ณ Data ณ01/08/2004ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri…o ณ Atualiza arquivo de REMESSA para convenios                 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณUso       ณ Especifico para HOSPITAL SANTANA                           ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function HSEDI001()
Private oLeTxt
Private cPerg:= "ATUREM"
Public _cAgltPr   
Public _cCodCon
Public _lOk:= .F.

ValidPerg()
Pergunte(cPerg,.T.)
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Montagem da tela de processamento.                                  ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
@ 200,1 TO 410,410 DIALOG oLeTxt TITLE OemToAnsi("Atualiza ARQUIVO de REMESSA")
@ 02,10 TO 100,200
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

If _lOk
  OFIIA200()
EndIf

Return(NIL)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัอออออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ OKLETXT  บAutor  ณ  Wilson Keller / OAJ  บ Data ณ  10/14/04   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯอออออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                               บฑฑ
ฑฑบ          ณ                                                               บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                            บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function OkLeTxt
Processa({|| AtuARQS() },"Processando........")  

dbSelectArea("TRBGR0")
dbCloseArea()
dbSelectArea("TRCGR0")
dbCloseArea()
Return(NIL)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัอออออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ Atuarqs  บAutor  ณ  Wilson Keller / OAJ  บ Data ณ 14/10/2004  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯอออออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Aglutina valores e quantidade por ATENDIMENTOS e Medicamentos บฑฑ
ฑฑบ          ณ OU Materias ou procediementos, e grava aglutinado no GR0.     บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                            บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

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

cSql := "SELECT GR0.GR0_REGATE, GR0.GR0_CODSER, GR0.GR0_TIPSER, SUM(GR0.GR0_QTDSER) QTDSER, SUM(GR0.GR0_QTDSER*GR0.GR0_VALSER) VALSER "
cSql += "FROM " + RetSQLName("GR0") + " GR0 INNER JOIN "
cSql += RetSQLName("GA7") + " GA7 ON GR0.GR0_CODSER = GA7.GA7_CODPRO "
cSql += "WHERE GR0.GR0_TIPSER = 'P' AND GR0.D_E_L_E_T_ <> '*' "
cSql += "  AND GA7.GA7_TIPPRO <> '3' "
cSql += "  AND GA7.GA7_CODGDE IN ("+_cGrp+") "
cSql += "GROUP BY GR0.GR0_REGATE, GR0.GR0_CODSER, GR0.GR0_TIPSER "
cSql += "ORDER BY GR0.GR0_REGATE, GR0.GR0_CODSER"
TCQUERY cSql NEW ALIAS "TRCGR0"

// INICIO DA GRAVACAO..............................................................
DbSelectArea("GAD")
DbSetOrder(1)
DbSeek(xFilial("GAD") + TRBGR0->GR0_REGATE)

DbSelectArea("GA9")
DbSetOrder(1)
DbSeek(xFilial("GA9") +GAD->GAD_CODCON)
_CodMat := GA9->GA9_CODMAT
_CodMed := GA9->GA9_CODMed
_cAglMat:= GA9->GA9_AGLMAT
_cCodCon:= GA9->GA9_CODCON

IF MV_PAR01 <> GAD->GAD_CODCON
	MsgSTOP("Este arquivo nao se refere ao convenio "+ALLTRIM(GA9->GA9_NREDUZ)+"... GERE-O NOVAMENTE !!!","ATENCAO")
	Close(oLeTxt)
	Return(.F.)
Else
	_lOk:= .T.
Endif

If _cAglMat == "S"
	
	MarcaDel()
	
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
		GR0->GR0_TIPSER:= IIf(TRBGR0->GBI_TIPO == "0", "1",Iif(TRBGR0->GBI_TIPO == "1","2"," "))
		GR0->GR0_URGDES:= " "
		GR0->GR0_DESSER:= IIf(TRBGR0->GBI_TIPO == "0", "MATERIAIS",Iif(TRBGR0->GBI_TIPO == "1","MEDICAMENTOS","PROCEDIMENTOS"))
		GR0->GR0_UMDESC:= " "
		GR0->GR0_QTDSER:= IIf(GA9->GA9_QTDUNI == "1",1,TRBGR0->QTDSER) // Se sim grava quant. 1
		GR0->GR0_VALSER:= IIf(GA9->GA9_QTDUNI == "1",TRBGR0->VALSER,TRBGR0->VALSER)
		GR0->GR0_TIPPRO:= " "
		MsUnlock()
		dbSelectArea("TRBGR0")
		DbSkip()
	End
EndIf

	
// Gravar Procedimentos
dbSelectArea("TRCGR0")
	
DbSelectArea("GAD")
DbSetOrder(1)
DbSeek(xFilial("GAD") + TRCGR0->GR0_REGATE)

DbSelectArea("VE1")
DbSetOrder(1)
DbSeek(xFilial("VE1") + MV_PAR01)
	
DbSelectArea("GA9")
DbSetOrder(1)
DbSeek(xFilial("GA9") + GAD->GAD_CODCON)
_cAgltPr:= GA9->GA9_AGLTPR
_cAglMat:= GA9->GA9_AGLMAT
_cCodCOn:= GA9->GA9_CODCON

If _cAgltPr == "S"
	
	MarcaDel()
	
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
EndIf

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

Gravatotal()
Close(oLeTxt)

Return(Nil)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ APAGA    บAutor  ณ Otacilio A. Junior บ Data ณ 14/10/2004  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function Apaga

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
//aAdd(aRegs,{"ATUREM","02","Quantidade Unica (1)       ","","","mv_ch2","C",01,0,0,"G","naovazio","mv_par03","Sim","","","","","Nao","","","","","","","","","","","","","","","","","","","",""})
//aAdd(aRegs,{"ATUREM","03","Aglutina Procedimento      ","","","mv_ch3","C",01,0,0,"G","naovazio","mv_par03","Sim","","","","","Nao","","","","","","","","","","","","","","","","","","","",""})
//aAdd(aRegs,{"ATUREM","04","Utiliza Cod.Abrange p/taxa ","","","mv_ch4","C",01,0,0,"G","naovazio","mv_par04","Sim","","","","","Nao","","","","","","","","","","","","","","","","","","","",""})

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

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ MarcaDel บAutor  ณ Otacilio A. Junior บ Data ณ 14/10/2004  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function MarcaDel

DbSelectArea("GR0")
DBOrderNickName("TIPSER")
DbSeek(xFilial("GR0"))

ProcRegua(RECCOUNT()) // Numero de registros a processar
While !Eof()
	_Apagar :="N"
	
	If _cAGLTPR == "S" // Sim Aglutina procedimento
		If GR0->GR0_TIPSER == "M" .or. GR0->GR0_TIPSER == "P"
			_Apagar := "S"
		Endif
	Else
		If GR0->GR0_TIPSER == "M"
			_Apagar := "S"
		Endif
	EndIf
	
	If _Apagar == "S"
		If GR0->GR0_TIPSER == "M"
		   IncProc("Deletando Mat/Med GR0....")
		Else
		   IncProc("Deletando Procedimentos GR0....")
		EndIf
		   
		RecLock("GR0", .F.)
		DbDelete()
		MsUnlock()
	Endif
	DbSelectArea("GR0")
	Dbskip()
End

APAGA()

Return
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
_cTipSer:= " "
DbSelectArea("GR0")
DbSetOrder(1)
DbSeek(xFilial("GR0"))
ProcRegua(RECCOUNT()) // Numero de registros a processar
While !eof()
	IncProc("Gravando VALOR TOTAL no GR0....")
	IF GR0->GR0_TIPSER != "1" .and. GR0->GR0_TIPSER != "2"
	   If GR0->GR0_TIPSER == "M"
	      DbSelectArea("GBI")
	      DbSetOrder(1)
	      If DbSeek(xFilial("GBI")+GR0->GR0_CODSER)
	         _cTipSer:= IIf(GBI->GBI_CODGDE == "29","1",Iif(GBI->GBI_CODGDE == "28","2"," "))
	      EndIf
	    EndIf     
		_CODSER := GR0->GR0_CODSER
		DbSelectArea("GR0")
		Reclock("GR0",.F.)
		GR0->GR0_TIPSER  := _cTipSer
		GR0->GR0_CODSER  := _CODSER
		GR0->GR0_VALSER  := GR0->GR0_QTDSER * GR0->GR0_VALSER
		MsUnlock()
	Endif       
	_cTipSer:= " "
	DbSelectArea("GR0")
	Dbskip()
Enddo

Return(nil)