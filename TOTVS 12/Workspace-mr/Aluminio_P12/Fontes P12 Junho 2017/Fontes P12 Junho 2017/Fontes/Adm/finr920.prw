#INCLUDE "finr920.ch"
#INCLUDE "Protheus.ch"

//Tradu็ใo PTG 20080721
//Tradu็ใo PTG 20080721


 
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFinr920   บ Autor ณ Nilton Pereira     บ Data ณ  22/02/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Relacao de titulos a pagar pendente liberacao.             บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Financeiro                                                 บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Function Finr920()

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Declaracao de Variaveis                                             ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
Local cDesc1      := STR0001 //"Imprime rela็ใo de titulos a pagar mostrando quais "
Local cDesc2      := STR0002 //"titulos ja foram liberados ou que ainda estใo "
Local cDesc3      := STR0003 //"aguardando libera็ใo."
Local cPict       := ""
Local titulo      := STR0004 //"Libera็ใo de Titulos a Pagar"
Local nLin        := 80
Local Cabec1      := "" 
Local Cabec2      := ""
Local imprime		:= .T.
Local aOrd			:= {STR0005,STR0006,STR0007} //"Por Codigo Fornecedor"###"Por Nome Fornecedor"###"Por Data de Emissao"
Local cPerg       := "FIN920"
Private lEnd         := .F.
Private lAbortPrint  := .F.
Private CbTxt        := ""
Private limite       := 132
Private tamanho      := "M"
Private nomeprog     := "Finr920"
Private nTipo        := 18
Private aReturn      := { STR0008, 1, STR0009, 2, 2, 1, "", 1} //"Zebrado"###"Administracao"
Private nLastKey     := 0
Private cbcont       := 00
Private CONTFL       := 01
Private m_pag        := 01
Private wnrel        := "Finr920"
Private cString      := "SE2"

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ So imprime caso o parametro MV_CTLIPAG estiver ligado.              ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If !GetMV("MV_CTLIPAG")
	MsgInfo(STR0010,STR0011) //"Para impressao deste relat๓rio, os titulos devem esta usando controle de libera็ใo manual (MV_CTLIPAG)"###"Relat๓rio Desativado"
	Return
Endif	

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Verifica as perguntas selecionadas                    ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
SetKey (VK_F12,{|a,b| AcessaPerg(cPerg,.T.)})

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Variaveis utilizadas para parametros                  ณ
//ณ mv_par01		 // Fornecedor de?                      ณ
//ณ mv_par02		 // Fornecedor ate?                     ณ
//ณ mv_par03		 // Da Loja ?                           ณ
//ณ mv_par04		 // Ate Loja ?                          ณ
//ณ mv_par05		 // De Emissao?	                      ณ
//ณ mv_par06		 // Ate Emissao?                        ณ
//ณ mv_par07		 // Imprime: (Pendentes/Liberados/Ambos)ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
Pergunte(cPerg,.F.)

dbSelectArea("SE2")
dbSetOrder(1)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Monta a interface padrao com o usuario...                           ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
wnrel := SetPrint(cString,NomeProg,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.T.,aOrd,.F.,Tamanho,,.T.)

If nLastKey == 27
	Return
Endif

SetDefault(aReturn,cString)

If nLastKey == 27
	Return
Endif

nTipo := If(aReturn[4]==1,15,18)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Processamento. RPTSTATUS monta janela com a regua de processamento. ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
RptStatus({|| Fr920Imp(Cabec1,Cabec2,Titulo,nLin) },Titulo)

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuno    ณFr920Imp  บ Autor ณ Nilton Pereira     บ Data ณ  22/02/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescrio ณ Funcao auxiliar chamada pela RPTSTATUS. A funcao RPTSTATUS บฑฑ
ฑฑบ          ณ monta a janela com a regua de processamento.               บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Programa principal                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/

Static Function Fr920Imp(Cabec1,Cabec2,Titulo,nLin)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Declaracao de Variaveis                                             ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
Local nOrdem    := aReturn[8]   
Local aCampos   := {}
Local cIndexSe2 := ""
Local cArqTrab  := ""                         
Local nCondFil  := mv_par07
Local nValSub   := 0
Local nValTot   := 0
Local cQuery    := ""
Local nCount    := 0

aCampos	:= {  {"PREFIXO"  ,"C",TamSx3("E2_PREFIXO")[1] ,0 },;
					{"NUM"		,"C",TamSx3("E2_NUM")[1]     ,0 },;
					{"PARCELA"	,"C",TamSx3("E2_PARCELA")[1] ,0 },;
					{"TIPO"		,"C",TamSx3("E2_TIPO")[1]    ,0 },;
					{"CODIGO"	,"C",TamSx3("E2_FORNECE")[1] ,0 },;
					{"LOJA"	   ,"C",TamSx3("E2_LOJA")[1]    ,0 },;
					{"NOMEFOR"	,"C",TamSx3("E2_NOMFOR")[1]  ,0 },;
					{"EMISSAO"	,"D",TamSx3("E2_EMISSAO")[1] ,0 },;
					{"VENCTO"	,"D",TamSx3("E2_VENCTO")[1] ,0 },;
					{"VALOR"	   ,"N",TamSx3("E2_VALOR")[1] ,2 },;
					{"DTLIBERA"	,"D",TamSx3("E2_DATALIB")[1] ,0 },;
					{"USULIBERA","C",TamSx3("E2_USUALIB")[1] ,0 }}

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Filtra conforme o ambiente.                                         ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
#IFDEF TOP
	If nOrdem == 1      //Por Codigo
		cOrder := "CODIGO,LOJA"
	ElseIf nOrdem == 2  //Por Nome
		cOrder := "NOMEFOR"
	ElseIf nOrdem == 3  //Emissao
		cOrder := "EMISSAO"
	Endif
	
	cQuery := "SELECT A2_COD CODIGO,A2_LOJA LOJA,A2_NOME NOMEFOR,E2_PREFIXO PREFIXO,"
	cQuery += "E2_NUM NUM,E2_PARCELA PARCELA,E2_TIPO TIPO,E2_EMISSAO EMISSAO,E2_VENCREA VENCTO,"
	cQuery += "E2_VALOR VALOR,E2_DATALIB DTLIBERA, E2_USUALIB USULIBERA "
	cQuery += "FROM "+RetSqlName("SE2")+" SE2,"
	cQuery +=         RetSqlName("SA2")+" SA2 "
	cQuery += " WHERE SE2.E2_FILIAL = '" + xFilial("SE2") + "'"
	cQuery += " AND SA2.A2_FILIAL   = '" + xFilial("SA2") + "'"
	cQuery += " AND SE2.D_E_L_E_T_  <> '*' "
	cQuery += " AND SA2.D_E_L_E_T_  <> '*' "
	cQuery += " AND SE2.E2_FORNECE  =  SA2.A2_COD"
	cQuery += " AND SE2.E2_LOJA	  =  SA2.A2_LOJA"
	cQuery += " AND SE2.E2_FORNECE  between '" + mv_par01 + "' AND '" + mv_par02 + "'"
	cQuery += " AND SE2.E2_LOJA     between '" + mv_par03 + "' AND '" + mv_par04 + "'"
	cQuery += " AND SE2.E2_SALDO = SE2.E2_VALOR "
	cQuery += " AND SE2.E2_EMISSAO  between '" + DTOS(mv_par05)  + "' AND '" + DTOS(mv_par06) + "'"
	If mv_par07 == 1
		cQuery += "AND E2_DATALIB = ''"
	ElseIf mv_par07 == 2
		cQuery += "AND E2_DATALIB <> ''"
	Endif
	cQuery += " ORDER BY "+ cOrder
	cQuery := ChangeQuery(cQuery)
	
	dbSelectArea("SE2")
	dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), 'TRB', .F., .T.)

	IncProc()
	dbSelectArea("TRB")
	dbgotop()
	dbeval({||nCount++})
	dbgotop()
	IncProc()
	SetRegua(nCount)

	TcSetField("TRB","EMISSAO"   ,"D", 08,0)
	TcSetField("TRB","VENCTO"    ,"D", 08,0)
	TcSetField("TRB","DTLIBERA"  ,"D", 08,0)
#ELSE
	cChaveSe2 := IndexKey()
	cIndexSe2 := CriaTrab(nil,.f.)
	IndRegua("SE2",cIndexSe2,cChaveSe2,,FR920IndR(nCondFil),"Selecionando Registros...")
	nIndexSE2 := RetIndex("SE2")
	dbSetIndex(cIndexSe2+OrdBagExt())
	dbSetOrder(nIndexSE2+1)
	dbSeek(xFilial("SE2"))
	
	cArqTrab := CriaTrab( aCampos )
	dbUseArea( .T.,, cArqTrab, "TRB", if(.F. .OR. .F., !.F., NIL), .F. )
	If nOrdem == 1        //Por Codigo
		IndRegua("TRB",cArqTrab,"CODIGO+LOJA",,,)
	ElseIf nOrdem == 2    //Por Nome
		IndRegua("TRB",cArqTrab,"NOMEFOR",,,)
	Else                  //Por Data de emissao
		IndRegua("TRB",cArqTrab,"EMISSAO",,,)
	Endif
	
	dbSetIndex( cArqTrab+OrdBagExt())
	
	dbSelectArea("SE2")
	While !Eof()   // SE2
		dbSelectArea("SA2")
		dbSetOrder(1)
		If dbSeek(xFilial()+SE2->(E2_FORNECE+E2_LOJA))
			dbSelectArea("TRB")
			RecLock("TRB",.T.)
			TRB->CODIGO		:= SA2->A2_COD
			TRB->LOJA		:= SA2->A2_LOJA
			TRB->NOMEFOR	:= SA2->A2_NOME
			TRB->PREFIXO	:= SE2->E2_PREFIXO
			TRB->NUM	      := SE2->E2_NUM
			TRB->PARCELA	:= SE2->E2_PARCELA
			TRB->TIPO		:= SE2->E2_TIPO
			TRB->EMISSAO	:= SE2->E2_EMISSAO
			TRB->DTLIBERA  :=	SE2->E2_DATALIB
			TRB->USULIBERA :=	SE2->E2_USUALIB                     
			TRB->VENCTO    := SE2->E2_VENCTO
			TRB->VALOR     := SE2->E2_VALOR
			MsUnlock()
			dbSelectArea("SE2")
			dbSkip()
		Endif
	EndDo
	dbSelectArea("TRB")
	dbGoTop()
	SetRegua(RecCount())
#ENDIF

If nOrdem == 1 .Or. nOrdem == 2  //Por Codigo ou Nome
	If nOrdem == 1 //Por Codigo 
		titulo := STR0012 //"Libera็ใo de Titulos a Pagar - Por Codigo Fornecedor"
	Else // Por Nome
		titulo := STR0013	 //"Libera็ใo de Titulos a Pagar - Por Nome Fornecedor"
	Endif
	Cabec1      := STR0014 //"                                     Prf  Numero  Pc Tipo Emissao    Vencto.              Valor     Dt. Lib.    Usuario"
Else // Por Emissao 
	titulo      := STR0015	 //"Libera็ใo de Titulos a Pagar - Por Emissao"
	Cabec1      := STR0016 //" Cod.   Loja   Nome                  Pre  Numero  Pc Tipo            Vencto.              Valor     Dt. Lib.    Usuario"
Endif

dbGoTop()
While !EOF()
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Verifica o cancelamento pelo usuario...                             ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	If lAbortPrint
		@nLin,00 PSAY STR0017 //"*** CANCELADO PELO OPERADOR ***"
		Exit
	Endif          
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Impressao do cabecalho do relatorio. . .                            ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	If nLin > 55 
		Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
		nLin := 8
	Endif
	If nOrdem == 1 .Or. nOrdem == 2
		cForLoj := TRB->CODIGO + TRB->LOJA
		cCondFil := "cForLoj == TRB->CODIGO + TRB->LOJA" 
		cTexSub  := STR0018            //"Sub-Total Por Fornecedor  : "
		If nOrdem == 1
	   	@nLin, 001 PSAY STR0019 + cForLoj + " - " + TRB->NOMEFOR //"Codigo Fornecedor: "
			nLin     := nLin + 1 		
		Else
			@nLin, 001 PSAY STR0020 + cForLoj + " - " + TRB->NOMEFOR //"Nome Fornecedor: "
			nLin     := nLin + 1 		
		Endif
	Else
	   dEmissao := TRB->EMISSAO
	   cCondFil := "dEmissao == TRB->EMISSAO"
	   cTexSub  := STR0021 //"Sub-Total Por Emissao     : "
   	@nLin, 001 PSAY STR0022 + dtoc(dEmissao) //"Data de Emissao: "
		nLin     := nLin + 1 		
	Endif	

	While !Eof() .And. &cCondFil
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Impressao do cabecalho do relatorio. . .                            ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		If nLin > 55 
			Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
			nLin := 8
		Endif
		IncRegua(TRB->(PREFIXO+NUM+PARCELA+TIPO))
		If nOrdem == 3
			@nLin, 001 PSAY TRB->CODIGO + " " + TRB->LOJA
			@nLin, 015 PSAY Substr(TRB->NOMEFOR,1,20)
		Endif
		@nLin, 037 PSAY TRB->PREFIXO	                
		@nLin, 042 PSAY TRB->NUM	
		@nLin, 050 PSAY TRB->PARCELA	
		@nLin, 053 PSAY TRB->TIPO             
		If nOrdem <> 3
			@nLin, 058 PSAY TRB->EMISSAO          
		Endif
		@nLin, 069 PSAY TRB->VENCTO
		@nLin, 080 PSAY TRB->VALOR PICTURE Tm(TRB->VALOR ,15)		
		@nLin, 0100 PSAY TRB->DTLIBERA
		@nLin, 0112 PSAY TRB->USULIBERA 
		                
		nValSub += TRB->VALOR
		nLin    := nLin + 1 
		DbSkip()    
	Enddo
	If nValSub <> 0
		nLin    := nLin + 1 
		@nLin,000 PSAY Replicate("-",132)
		nLin    := nLin + 1 
		@nLin, 053 PSAY cTexSub
		@nLin, 080 PSAY nValSub PICTURE Tm(TRB->VALOR ,15)				  
		nLin    := nLin + 1 
		@nLin,000 PSAY Replicate("-",132)
		nValTot += nValSub
		nValSub := 0
	Endif
	nLin := nLin + 2 
//	dbSkip() // Avanca o ponteiro do registro no arquivo
EndDo        

If nValTot <> 0      
	nLin    := nLin + 1 
	@nLin,000 PSAY Replicate("_",132)
	nLin    := nLin + 2 
	@nLin, 053 PSAY 	STR0023 //"Total Geral              : "
	@nLin, 080 PSAY nValTot PICTURE Tm(TRB->VALOR ,15)				  
	nLin    := nLin + 1 
	@nLin,000 PSAY Replicate("_",132)
	nValTot += nValSub
	nValSub := 0
Endif

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Finaliza a execucao do relatorio...                                 ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
SET DEVICE TO SCREEN


//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Efetua limpeza dos filtros e dos arquivos temporarios...            ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
#IFNDEF TOP
	dbSelectArea("SE2")
	dbClearFil()
	RetIndex( "SE2" )
	If !Empty(cIndexSE2)
		FErase (cIndexSE2+OrdBagExt())
	Endif
	dbSetOrder(1)
	TRB->(dbCloseArea())
	fErase( cArqTrab + GetDBExtension() )
	fErase( cArqTrab + OrdBagExt() )
#ELSE
	dbSelectArea("SE2")
	dbCloseArea()
	ChKFile("SE2")
	dbSelectArea("SE2")
	dbSetOrder(1)
	TRB->(dbCloseArea())
#ENDIF

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Se impressao em disco, chama o gerenciador de impressao...          ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If aReturn[5]==1
	dbCommitAll()
	SET PRINTER TO
	OurSpool(wnrel)
Endif

MS_FLUSH()

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFR920IndR บAutor  ณNilton Pereira      บ Data ณ  02/24/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Monta expressao de filtro a ser executado pela Indregua.   บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Funcao Principal                                           บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
#IFNDEF TOP
	Static Function FR920IndR(nCondFil)
	
	Local cFiltro
	
	cFiltro := 'E2_FILIAL=="'+xFilial("SE2")+'".And.'
	cFiltro += 'DTOS(E2_EMISSAO)>="'+DTOS(mv_par05)+'".And.DTOS(E2_EMISSAO)<="'+DTOS(mv_par06)+'".And.'
	cFiltro += 'E2_FORNECE>="'+mv_par01+'".and.E2_FORNECE<="'+mv_par02+'".And.'
	cFiltro += 'E2_LOJA>="'+mv_par03+'".And.E2_LOJA<="'+mv_par04+'".And.'
	cFiltro += 'DTOS(E2_EMISSAO)>="'+DTOS(mv_par05)+'".And.DTOS(E2_EMISSAO)<="'+DTOS(mv_par06)+'".And.'
	cFiltro += 'E2_SALDO == E2_VALOR '
	If nCondFil == 1
		cFiltro += '.And. !Empty(E2_DATALIB)'
	ElseIf nCondFil == 2
		cFiltro += '.And. Empty(E2_DATALIB)'
	Endif
	
	Return cFiltro
#ENDIF 
