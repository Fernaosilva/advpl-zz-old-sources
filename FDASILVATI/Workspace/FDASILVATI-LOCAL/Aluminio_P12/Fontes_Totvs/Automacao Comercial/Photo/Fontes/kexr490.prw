#INCLUDE "RWMAKE.CH" 
#INCLUDE "KEXR490.CH"

Function KEXR490()
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณKEXR490   บAutor  ณMarcos Farineli     บ Data ณ  03/11/00   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณGeracao de Notas Fiscais de entrada a partir dos envelopes  บฑฑ
ฑฑบ          ณcaptados em um determinado periodo                          บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบAlteracao ณLuiz Eduardo Fael TI0920                           29/06/01 บฑฑ
ฑฑบ          ณ- Inclusao do tratamento de cPaisloc para a variavel cNota, บฑฑ
ฑฑบ          ณ  para o Brasil STRZERO de 6, para fora do Brasil STRZERO deบฑฑ
ฑฑบ          ณ  10.Obs: Chile e especifico em 8                           บฑฑ
ฑฑบ          ณ- Alteracao do tamanho da terceira pergunta no SX1, mv_par03บฑฑ
ฑฑบ          ณ  com tratamento de cPaisLoc. Para o Brasil caracter de 6,  บฑฑ
ฑฑบ          ณ  para fora do Brasil caracter de 10                        บฑฑ
ฑฑบ          ณ  Obs: Chile especifico em 8                                บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Especifico - KODAK EXPRESS                                 บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Private ctitulo  := STR0001
Private cDesc1   := STR0002
Private cDesc2   := STR0003
Private cDesc3   := ""
Private cabec1   := ""
Private cabec2   := "" 
Private tamanho  := "G"
Private nomeprog := "KEXR490"
Private cPerg    := "KXR490"
Private wnrel    := "KEXR490"
Private lContinua:= .T.
Private lEnd     := .F.
Private nLastKey := 0
Private m_pag    := 1
Private li       := 70
Private limite   := 80
Private nTipo    := 15
Private cString  := "PA1"
Private aReturn  := {STR0006, 1,STR0007, 2, 2, 1, "", 1}
Private lProxNota := .T.
Private nLinFalt
Private cNota
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณSegundo  Leandro - Projetos, atraves de levantamento no   ณ
//ณcliente, nao eh necessaria a geracao de SF1/SD1/SF3 em    ณ
//ณfuncao de particularidades da legislacao de Minas Gerais, ณ
//ณonde esta rotina estara sendo utilizada. - Farineli       ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณParametros da rotina        ณ
//ณmv_par01 - Data do movimentoณ
//ณmv_par02 - Layout da Nota   ณ
//ณmv_par03 - Numero da Nota   ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณSeleciona as perguntasณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

ValidPerg()

Pergunte(cPerg,.F.)               // Pergunta no SX1

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณEnvia o controle para a funcao  SETPRINTณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

Wnrel := SetPrint(cString,Wnrel,cPerg,cTitulo,cDesc1,cDesc2,cDesc3,.F., , ,tamanho, , )

If nLastKey == 27
   Return
Endif

SetDefault(aReturn,cString)

If nLastKey == 27
   Return(Nil)
Endif

RptStatus({|| KR490Exec()})

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณKR490Exec บAutor  ณMarcos Farineli     บ Data ณ  06/11/00   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Executa a impressao do relatorio                           บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP5                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function KR490Exec()

Local cChavPA1, cIndPA1, cNomeArq, aCampos
Local cFiltro := "DTOS(PA1->PA1_DTAINC) == DTOS(mv_par01)"

aStru := {}

dbSelectArea("SX3")
dbSetOrder(1)
dbSeek("PA1")
aCampos  :={}
cTitulo:= ""
While !Eof() .And. (X3_ARQUIVO == "PA1")
	cTitulo := TRIM(X3_CAMPO)
	AADD(aCampos,{cTitulo, X3_TIPO, X3_TAMANHO, X3_DECIMAL} )
	DbSkip()
End

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณCriando indice temporario p/  selecao de registrosณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
cIndPA1 := CriaTrab(NIL,.F.)

DbSelectArea("PA1")
DbSetorder(5)
cChavPA1:= "PA1_FILIAL+DTOS(PA1_DTAINC)+PA1_ENVELO"

IndRegua("PA1",cIndPA1,cChavPA1,,cFiltro, STR0008)
dbSelectArea("PA1")
#IFNDEF TOP
	dbSetIndex(cIndPA1+OrdBagExt())
#ENDIF

If Bof() .And. EOF()
	Help(" ",1,"RECNO")
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Restaura os indices caso nao haja registros       ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	RetIndex("PA1")
	Ferase(cIndPA1+OrdBagExt())
	Return
End

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณCria area de trabalho ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

cNomeArq  := CriaTrab(aCampos)           //CRIACAO DE AREA DE TRABALHO PARA TRATAMENTO
dbUseArea( .T.,, cNomeArq, "TRB", , , .F. )

DbSelectArea("PA1")

SetRegua(RecCount())

While !Eof() .and. DTOS(PA1_DTAINC) == DTOS(mv_par01)
	GravaTRB() // Grava o conteudo no arquivo de trabalho
	DbSkip()
	IncRegua()
End

DbSelectArea("TRB")
DbGoTop()

nLinFalt := RecCount()

SetRegua(nLinFalt)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณImprime a nota                                 ณ
//ณLocalizar o tamnho da nota para fora do brasil ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

cNota := StrZero(Val(mv_par03),TamSX3("F2_DOC")[1])

While !Eof()
	If lProxNota
		CabNota()
	EndIf
	ImpDet()
    cNota := StrZero(Val(cNota)+1,TamSX3("F2_DOC")[1])
End

dbSelectArea("TRB")
dbCloseArea()
If File(cNomeArq)
	Ferase(cNomeArq)
EndIf

RetIndex("PA1")

If File(cIndPA1+OrdBagExt())
	Ferase(cIndPA1+OrdBagExt())
EndIf

If aReturn[5] = 1
	Set Printer TO
	dbCommitAll()
	ourspool(Wnrel)
Endif

MS_FLUSH()

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณValidPerg บAutor  ณMarcos Farineli     บ Data ณ  09/08/00   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณValida Perguntas no SX1                                     บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP5                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function ValidPerg()

Local sAlias := Alias()
Local aRegs  :={}
Local i, j
DbSelectArea("SX1")
DbSetOrder(1)
cPerg := PADR(cPerg,6)

// Grupo/Ordem/Pergunta/Variavel/Tipo/Tamanho/Decimal/Presel/GSC/Valid/Var01/Def01/Cnt01/Var02/Def02/Cnt02/Var03/Def03/Cnt03/Var04/Def04/Cnt04/Var05/Def05/Cnt05/f3
AADD(aRegs,{cPerg,"01",STR0009,"" ,"" ,"mv_ch1","D",8,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"02",STR0010,"" ,"" ,"mv_ch2","C",3,0,0,"G","","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","PB9",""})
AADD(aRegs,{cPerg,"03",STR0011,STR0011,STR0011,"mv_ch3","C",TamSX3("F2_DOC")[1],0,0,"G","","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","","",""})

For i:=1 to Len(aRegs)
	If !dbSeek(cPerg+aRegs[i,2])
		RecLock("SX1",.T.)
		For j:=1 to FCount()
         If j <= Len(aRegs[i])		
				FieldPut(j,aRegs[i,j])
			EndIf
		Next
		MsUnlock()
		dbCommit()
	Endif
Next
DbSelectArea(sAlias)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGravaTRB  บAutor  ณMarcos Farineli     บ Data ณ  06/11/00   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณGrava registro do arquivo de trabalho                       บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP5                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function GravaTRB()

Local aAreaTRB := GetArea()

RecLock("TRB",.T.)
TRB->PA1_FILIAL  := PA1->PA1_FILIAL
TRB->PA1_ENVELO  := PA1->PA1_ENVELO
TRB->PA1_CODCLI  := PA1->PA1_CODCLI
TRB->PA1_NOMCLI  := PA1->PA1_NOMCLI
TRB->PA1_DTAINC  := PA1->PA1_DTAINC
TRB->PA1_DTAPRE  := PA1->PA1_DTAPRE
TRB->PA1_TELCLI  := PA1->PA1_TELCLI
TRB->PA1_VEND    := PA1->PA1_VEND
TRB->PA1_LOJA    := PA1->PA1_LOJA
TRB->PA1_HRCAP   := PA1->PA1_HRCAP
TRB->PA1_HRPRE   := PA1->PA1_HRPRE
TRB->PA1_RESPON  := PA1->PA1_RESPON
MsUnlock()	

RestArea(aAreaTRB)

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณImpDet()  บAutor  ณMarcos Farineli     บ Data ณ  11/06/00   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Imprime linhas de deatlhe da nota fiscal                   บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Especifico - KODAK EXPRESS                                 บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function ImpDet()

Local nMaxLin, nCont := 0, nLin, nCol, nTam
Local cCampoCli := "", cCampoEnv := ""
Local nUltLin, i, nDet 

DbSelectArea("PB4")
DbSetOrder(1)
DbSeek(xFilial("PB4")+mv_par02+"85") // Numero de linhas de detalhe (envelopes)
nMaxLin := Val(PB4->PB4_TAM) // numero de linha de detalhe

DbSeek(xFilial("PB4")+mv_par02+"66")
nLinCli := Val(PB4->PB4_LINHA)
nColCli := Val(PB4->PB4_COLUNA)
nTamCli := Val(PB4->PB4_TAM)

DbSeek(xFilial("PB4")+mv_par02+"78")
nLinEnv := Val(PB4->PB4_LINHA)
nColEnv := Val(PB4->PB4_COLUNA)
nTamEnv := Val(PB4->PB4_TAM)

DbSeek(xFilial("PB4")+mv_par02+"77")
nUltLin := Val(PB4->PB4_TAM)

DbSelectArea("TRB")

nDet := IIF(nLinFalt >= nMaxLin, nMaxLin, nLinFalt)

For i := 1 to nDet  
	cCampoCli := TRB->PA1_NOMCLI
	cCampoCli := IIF(Len(cCampoCli)>nTamCli,Substr(cCampoCli,1,nTamCli),cCampoCli)
	cCampoEnv := TRB->PA1_ENVELO
	cCampoEnv := IIF(Len(cCampoEnv)>nTamEnv,Substr(cCampoEnv,1,nTamEnv),cCampoEnv)
	
	@ nLinEnv, nColEnv PSay OemToAnsi(cCampoEnv)
	@ nLinCli, nColCli PSay OemToAnsi(cCampoCli)
	
	nLinEnv++
	nLinCli++
	nLinFalt--
	nCont++
	DbSelectArea("TRB")
	DbSkip()
	IncRegua()
Next i
    
@ nUltLin,0 Psay OemToAnsi(" ")	
	
If nLinFalt >0
	lProxNota := .T.
EndIf

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณCabNota() บAutor  ณMarcos Farineli     บ Data ณ  07/11/00   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณImprime o cabecalho da nota                                 บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP5                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function CabNota()

Local aAreaCab := GetArea()

DbSelectArea("PB9") // Cabecalho de layout de Notas
DbSetOrder(1)
DbSeek(xFilial("PB9")+mv_par02)

DbSelectArea("PB4")
DbSetOrder(3)
DbSeek(xFilial("PB4")+mv_par02)

While !Eof() .and. PB4->PB4_NOTA == mv_par02
	If Val(PB4->PB4_LINHA) == 0 .and. Val(PB4->PB4_COLUNA) == 0
		DbSelectArea("PB4")
		DbSkip()
		Loop
	EndIf
	nLin   := Val(PB4->PB4_LINHA)
	nCol   := Val(PB4->PB4_LINHA)
	nTam   := Val(PB4->PB4_TAM)
	cCampo := ""
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณImprime o valor do item de acordo com o conteudo ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	If PB4->PB4_ITEM == "08"
		cCampo := DTOC(dDataBase)
		cCampo := IIF(Len(Alltrim(cCampo))>nTam,Substr(cCampo,1,nTam),cCampo)
		@ nLin, nCol PSay OemToAnsi(cCampo)
	ElseIf PB4->PB4_ITEM == "06"
		cCampo := SM0->M0_NOMECOM
		cCampo := IIF(Len(Alltrim(cCampo))>nTam,Substr(cCampo,1,nTam),cCampo)
		@ nLin, nCol PSay OemToAnsi(cCampo)
	ElseIf PB4->PB4_ITEM == "09"
		cCampo := SM0->M0_ENDENT
		cCampo := IIF(Len(Alltrim(cCampo))>nTam,Substr(cCampo,1,nTam),cCampo)
		@ nLin, nCol PSay OemToAnsi(cCampo)
	ElseIf PB4->PB4_ITEM == "13"
		cCampo := SM0->M0_CIDENT
		cCampo := IIF(Len(Alltrim(cCampo))>nTam,Substr(cCampo,1,nTam),cCampo)
		@ nLin, nCol PSay OemToAnsi(cCampo)
	ElseIf PB4->PB4_ITEM == "10"
		cCampo := SM0->M0_BAIRENT
		cCampo := IIF(Len(Alltrim(cCampo))>nTam,Substr(cCampo,1,nTam),cCampo)
		@ nLin, nCol PSay OemToAnsi(cCampo)
	ElseIf PB4->PB4_ITEM == "15"
		cCampo := SM0->M0_ESTENT
		cCampo := IIF(Len(Alltrim(cCampo))>nTam,Substr(cCampo,1,nTam),cCampo)
		@ nLin, nCol PSay OemToAnsi(cCampo)
	ElseIf PB4->PB4_ITEM == "01"
		cCampo := cNota
		cCampo := IIF(Len(Alltrim(cCampo))>nTam,Substr(cCampo,1,nTam),cCampo)
		@ nLin, nCol PSay OemToAnsi(cCampo)		
	EndIf
	DbSelectArea("PB4")
	DbSkip()
End

RestArea(aAreaCab)

Return
