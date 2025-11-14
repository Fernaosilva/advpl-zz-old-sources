#include "rwmake.ch"
#include "kexr340.ch"

/*
+----------+----------+----------------------------+--------------------+
|Programa  | KEXR340  |Autor  TI1469 - Paulo Felix | Data   24/08/2000  |
+----------+----------+----------------------------+--------------------|
|Descricao | Acumulado de Transacoes de Inventario                      |
+----------+------------------------------------------------------------|
|Funcao    | Emitir um relatorio por data por produto relacionando as   |
|          | transacoes de estoque classificadas em entradas e saidas.  |
+----------+------------------------------------------------------------|
|Uso       | Especifico projeto Kodak                                   |
+-----------------------------------------------------------------------+
|Atualizacoes/Revisoes deste programa                                   |
|                                                                       |
|Autor       : Marcos Farineli                Data Solicit:             |
|Solicitante : Anderson  /  KODAK                                       |
|Alteracoes  : Inclusao de campos de grupo de materiais, nome de grupo  |
|              Cliente/fornecedor e nome de cli/for, alteracoes nos     |
|              perguntes com inclusao e exclusao de perguntas           |
|                                                                       |
|Autor       : Marcos Farineli                Data Solicit:             |
|Solicitante : Anderson  /  KODAK                                       |
|Alteracoes  : Compatibilizacao com a versao 5.08                       |
|                                                                       |
|Autor       : TI1469 - PAULO FELIX           Data Solicit: 21/09/2000  |
|Solicitante : ANDERSON GUSMON                                          |
|Alteracoes  : Implementada opcao para emitir o relatorio sintetico.    |
|                                                                       |
|Autor       : Kelly Christine                Data Solicit: 22/11/2000  |
|Solicitante : Anderson Gusmon                                          |
|Alteracoes  : Correcao do Filtro por Data, pois nao estava imprimindo  |
|              para pequenos intervalos.                                |
|                                                                       |
|Autor       : Fabio Fongaro                  Data Solicit: 14/07/2003  |
|Solicitante : Corporacion Sami - Fotosol / Aprovado S.Morilo           |
|Alteracoes  : Criar a opcao de indice por:                             |
|       Data + Filial + Tipo de Transacao + Serie + Documento + Produto |
|              Implementar filtro por parametros para os campos:        |
|                 - SERIE                                               |
|                 - N.DOCUMENTO                                         |
+-----------------------------------------------------------------------+
*/
FUNCTION KEXR340()

//+--------------------------------------------------------------+
//| Parametros do programa                                       |
//| "Da Filial          ?"			"MV_PAR01"                      |
//| "Ate a Filial       ?"			"MV_PAR02"                      |
//| "Da Transacao       ?"			"MV_PAR03"                      |
//| "Ate a Transacao    ?"			"MV_PAR04"                      |
//| "Da Data            ?"			"mv_par05"                      |
//| "Ate a Data         ?"			"mv_par06"                      |
//| "Do Grupo           ?"			"mv_par07"                      |
//| "Ate o Grupo        ?"			"mv_par08"                      |
//| "Do Produto         ?"			"mv_par09"                      |
//| "Ate o Produto      ?"			"mv_par10"                      |
//| "Cliente de         ?"			"mv_par11"                      |
//| "Cliente ate        ?"			"mv_par12"                      |
//| "Fornecedor de      ?"			"mv_par13"                      |
//| "Fornecedor ate     ?"			"mv_par14"                      |
//| "Tipo de Relatorio  ?"			"mv_par15"                      |
//| "De Serie           ?"			"mv_par16"                      |
//| "Ate Serie          ?"			"mv_par17"                      |
//| "De Documento       ?"			"mv_par18"                      |
//| "Ate Documento      ?"			"mv_par19"                      |
//+--------------------------------------------------------------+
PRIVATE ctitulo  := STR001
PRIVATE cDesc1   := STR002
PRIVATE cDesc2   := STR003
PRIVATE cDesc3   := " "
PRIVATE cabec1   := STR006
PRIVATE cabec2   := STR007
PRIVATE tamanho  := "G"
PRIVATE nomeprog := "KEXR340"
PRIVATE cPerg    := "KEX340"
PRIVATE cwnrel   := "KEXR340"
PRIVATE cString  := "SD1"
PRIVATE lContinua:= .T.
PRIVATE lEnd     := .F.
PRIVATE nLastKey := 0
PRIVATE m_pag    := 1
PRIVATE li       := 70
PRIVATE limite   := 80
PRIVATE nTipo    := 15
PRIVATE aReturn  := {STR004, 1,STR005, 2, 2, 1, "", 1}
PRIVATE aRegs    := {}
PRIVATE aOrd     := {OemToAnsi(STR083) , OemToAnsi(STR084)}  // "Dt Transacao + Filial + Tipo Trans. + Produto" // "Dt Transacao + Filial + Tipo Trans. + Documento + Serie + Produto"

//+------------------------------------------+
//| Verifica as perguntas selecionadas       |
//+------------------------------------------+

//           *   1    2            3                4     5   6  7 8  9  10   11        12    13 14    15    16 17 18 19 20 21 22 23 24 25  26
//           *ÚÄÄÄÄÄÂÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÂÄÄÂÄÂÄÂÄÄÄÂÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÂÄÄÂÄÄÄÄÄÄÄÄÂÄÄÂÄÄÂÄÄÂÄÄÂÄÄÂÄÄÂÄÄÂÄÄÂÄÄÂÄÄÂÄÄÄÄÄ¿
//           *³G    ³ O  ³ PERGUNT              ³V       ³T  ³T ³D³P³ G ³V ³V         ³ D    ³C ³V ³D       ³C ³V ³D ³C ³V ³D ³C ³V ³D ³C ³F    ³
//           *³ R   ³ R  ³                      ³ A      ³ I ³A ³E³R³ S ³A ³ A        ³  E   ³N ³A ³ E      ³N ³A ³E ³N ³A ³E ³N ³A ³E ³N ³3    ³
//           *³  U  ³ D  ³                      ³  R     ³  P³MA³C³E³ C ³ L³  R       ³   F  ³ T³ R³  F     ³ T³R ³F ³ T³R ³F ³ T³R ³F ³ T³     ³
//           *³   P ³ E  ³                      ³   I    ³  O³NH³ ³S³   ³ I³   0      ³    0 ³ 0³ 0³   0    ³ 0³0 ³0 ³ 0³0 ³0 ³ 0³0 ³0 ³ 0³     ³
//           *³    O³ M  ³                      ³    AVL ³   ³ O³ ³E³   ³ D³    1     ³    1 ³ 1³ 2³    2   ³ 2³3 ³3 ³ 3³4 ³4 ³ 4³5 ³5 ³ 5³     ³
           
AADD(aRegs,{cPerg,"01",OemToAnsi(STR012),OemToAnsi(STR012),OemToAnsi(STR012), "mv_ch1","C",02,0,0,"G","                    ","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"02",OemToAnsi(STR013),OemToAnsi(STR013),OemToAnsi(STR013), "mv_ch2","C",02,0,0,"G","(mv_par02>=mv_par01)","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"03",OemToAnsi(STR016),OemToAnsi(STR016),OemToAnsi(STR016), "mv_ch3","C",01,0,0,"G","                    ","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"04",OemToAnsi(STR017),OemToAnsi(STR017),OemToAnsi(STR017), "mv_ch4","C",01,0,0,"G","(mv_par04>=mv_par03)","mv_par04","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"05",OemToAnsi(STR018),OemToAnsi(STR018),OemToAnsi(STR018), "mv_ch5","D",08,0,0,"G","                    ","mv_par05","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"06",OemToAnsi(STR019),OemToAnsi(STR019),OemToAnsi(STR019), "mv_ch6","D",08,0,0,"G","(mv_par06>=mv_par05)","mv_par06","","","","","","","","","","","","","","","","","","","","","","","","","",""}) 
AADD(aRegs,{cPerg,"07",OemToAnsi(STR020),OemToAnsi(STR020),OemToAnsi(STR020), "mv_ch7","C",04,0,0,"G","                    ","mv_par07","","","","","","","","","","","","","","","","","","","","","","","","","SBM",""})
AADD(aRegs,{cPerg,"08",OemToAnsi(STR021),OemToAnsi(STR021),OemToAnsi(STR021), "mv_ch8","C",04,0,0,"G","(mv_par08>=mv_par07)","mv_par08","","","","","","","","","","","","","","","","","","","","","","","","","SBM",""})  
AADD(aRegs,{cPerg,"09",OemToAnsi(STR022),OemToAnsi(STR022),OemToAnsi(STR022), "mv_ch9","C",15,0,0,"G","                    ","mv_par09","","","","","","","","","","","","","","","","","","","","","","","","","SB1",""})  
AADD(aRegs,{cPerg,"10",OemToAnsi(STR023),OemToAnsi(STR023),OemToAnsi(STR023), "mv_chA","C",15,0,0,"G","(mv_par10>=mv_par09)","mv_par10","","","","","","","","","","","","","","","","","","","","","","","","","SB1",""}) 
AADD(aRegs,{cPerg,"11",OemToAnsi(STR028),OemToAnsi(STR028),OemToAnsi(STR028), "mv_chB","C",06,0,0,"G","                    ","mv_par11","","","","","","","","","","","","","","","","","","","","","","","","","SA1",""})
AADD(aRegs,{cPerg,"12",OemToAnsi(STR029),OemToAnsi(STR029),OemToAnsi(STR029), "mv_chC","C",06,0,0,"G","(mv_par12>=mv_par11)","mv_par12","","","","","","","","","","","","","","","","","","","","","","","","","SA1",""})
AADD(aRegs,{cPerg,"13",OemToAnsi(STR030),OemToAnsi(STR030),OemToAnsi(STR030), "mv_chD","C",06,0,0,"G","                    ","mv_par13","","","","","","","","","","","","","","","","","","","","","","","","","SA2",""})
AADD(aRegs,{cPerg,"14",OemToAnsi(STR031),OemToAnsi(STR031),OemToAnsi(STR031), "mv_chE","C",06,0,0,"G","(mv_par14>=mv_par13)","mv_par14","","","","","","","","","","","","","","","","","","","","","","","","","SA2",""})
AADD(aRegs,{cPerg,"15",OemToAnsi(STR032),OemToAnsi(STR032),OemToAnsi(STR032), "mv_chF","N",01,0,1,"C","                    ","mv_par15",OemToAnsi(STR033),OemToAnsi(STR033),OemToAnsi(STR033),"","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"16",OemToAnsi(STR085),OemToAnsi(STR085),OemToAnsi(STR085), "mv_chG","C",03,0,0,"G","                    ","mv_par16","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"17",OemToAnsi(STR086),OemToAnsi(STR086),OemToAnsi(STR086), "mv_chH","C",03,0,0,"G","(mv_par17>=mv_par16)","mv_par17","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"18",OemToAnsi(STR087),OemToAnsi(STR087),OemToAnsi(STR087), "mv_chI","C",TamSX3("F2_DOC")[1],0,0,"G","                    ","mv_par18","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"19",OemToAnsi(STR088),OemToAnsi(STR088),OemToAnsi(STR088), "mv_chJ","C",TamSX3("F2_DOC")[1],0,0,"G","(mv_par19>=mv_par18)","mv_par19","","","","","","","","","","","","","","","","","","","","","","","","","",""})

/* RETIRADA POIS NAO TEM MOEDA NO SD3
If cPaisLoc <> "BRA"
	AADD(aRegs,{cPerg,"16",OemToAnsi(STR0044),OemToAnsi(STR0044),OemToAnsi(STR0044),"mv_chG","N",2,0,1,"C","","mv_par16",OemToAnsi(STR0046),OemToAnsi(STR0046),OemToAnsi(STR0046),"","",OemToAnsi(STR0047),OemToAnsi(STR0047),OemToAnsi(STR0047),"","",OemToAnsi(STR0048),OemToAnsi(STR0048),OemToAnsi(STR0048),"","",OemToAnsi(STR0049),OemToAnsi(STR0049),OemToAnsi(STR0049),"","",OemToAnsi(STR0050),OemToAnsi(STR0050),OemToAnsi(STR0050),"","",""})
    AADD(aRegs,{cPerg,"17",OemToAnsi(STR0045),OemToAnsi(STR0045),OemToAnsi(STR0045), "mv_chH","N",1,0,1,"C","","mv_par17",OemToAnsi(STR0051),OemToAnsi(STR0051),OemToAnsi(STR0051),"","",OemToAnsi(STR0052),OemToAnsi(STR0052),OemToAnsi(STR0052),"","","","","","","","","","","","","","","","","",""})
Endif	
*/

ValidPerg(aRegs,cPerg)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica as perguntas selecionadas ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Pergunte(cPerg,.F.)               // Pergunta no SX1

//+--------------------------------------------------------------+
//| Envia controle para a funcao SETPRINT                        |
//+--------------------------------------------------------------+
cWnrel := SetPrint(cString,cWnrel,cPerg,cTitulo,cDesc1,cDesc2,cDesc3,.F.,aOrd, ,tamanho, , )

If nLastKey == 27
   Return
Endif

//+--------------------------------------------------------------+
//| Verifica Posicao do Formulario na Impressora                 |
//+--------------------------------------------------------------+
SetDefault(aReturn,cString)

If nLastKey == 27
   Return(Nil)
Endif

RptStatus({|| Kx340Exec()})

Return(Nil)
/*
+----------+----------+----------------------------+--------------------+
|Programa  |Kx340Exec |Autor  TI1469 - Paulo Felix | Data   24/08/2000  |
+----------+----------+----------------------------+--------------------|
|Funcao    | Imprimir os detalhes do relatorio                          |
+----------+------------------------------------------------------------|
|Uso       | Especifico projeto Kodak                                   |
+-----------------------------------------------------------------------+
*/
STATIC FUNCTION Kx340Exec()
LOCAL   aTrabStru
LOCAL   nFor, nLin, nRecno, nQtdPed, nQtdRec, nQtdAju, nQtdTrans, nValor
LOCAL   nIndSD3, nIndSC7
LOCAL   cNomInd, cIndChave
LOCAL   cFil, cCodPro, cDescPro, cGrupo, cSerieDoc, cNumDoc, cTpTrans, cTES, cCliFor, cLoja, cNome, cDescGru, cD3CF
LOCAL   cIndSD3, cChaveSD3, cIndSC7, cChaveSC7
LOCAL   dDataTrans
Local   cD3Doc  := Alltrim(GetNewPar("MV_MOVAUT","MOVAUT"))
Local   nOrdem  := aReturn[8]

// Redefine cabecalhos
IF mv_par15 == 1       // Analitico
   cabec1   := Iif(cPaisLoc == "BRA",STR006,STR081)
   cabec2   := Iif(cPaisLoc == "BRA",STR007,STR082)
ELSE                   // Sintetico
   cabec1   := Iif(cPaisLoc == "BRA",STR076,STR079)
   cabec2   := Iif(cPaisLoc == "BRA",STR077,STR080)
ENDIF
//
// Monta estrutura do arquivo temporario para transacao
//
aTrabStru := {{"FILIAL"   ,"C",02,0},;
              {"PRODUTO"  ,"C",15,0},;
              {"DESCRICAO","C",30,0},;
              {"GRUPO"    ,"C",04,0},;
              {"DESCGRUPO","C",30,0},;
              {"SERIEDOC" ,"C",03,0},;
              {"NUMDOC"   ,"C",08,0},;
              {"DATATRANS","D",08,0},;
              {"TIPOTRANS","C",04,0},;
              {"QTDPEDIDA","N",16,2},;
              {"QTDRECEB" ,"N",16,2},;
              {"QTDAJUST" ,"N",16,2},;
              {"QTDTRANSF","N",16,2},;
              {"VALOR"    ,"N",16,2},;
              {"CLIFOR"   ,"C",06,0},;
              {"LOJA"     ,"C",02,0},;
              {"NOME"     ,"C",40,0}}
cGrupo    := "0000"
              
//
// Cria arquivo temporario e inicializa indice
//
cNomArq   := CriaTrab(aTrabStru)
dbUseArea(.T.,,cNomArq,"TRB",.F.,.F.)

cNomInd   := CriaTrab(NIL, .F.)  
IF nOrdem == 1
   cIndChave := "DTOS(DATATRANS)+FILIAL+TIPOTRANS+PRODUTO"
ELSEIF nOrdem == 2
   cIndChave := "DTOS(DATATRANS)+FILIAL+TIPOTRANS+SERIEDOC+NUMDOC+PRODUTO"
ENDIF
IndRegua("TRB", cNomInd, cIndChave,,,STR007)  // Organizando arquivo temporario
dbClearIndex()
dbSetIndex(cNomInd+OrdBagExt())
dbSetOrder(1)

//
// Inicia verificacao do arquivo SD1 (NOTAS FISCAIS DE ENTRADA)
// 

dbSelectArea("SD1")
dbSetOrder(3)
dbGoTop()
dbSeek(mv_par01 + DTOS(mv_par05),.T.)

SetRegua(LASTREC())

WHILE !EOF() .AND. SD1->D1_FILIAL  >= mv_par01       .AND. SD1->D1_FILIAL        <= mv_par02 

	IncRegua()

	 // Compara as datas
    If	DTOS(SD1->D1_EMISSAO) < DTOS(mv_par05) .OR. DTOS(SD1->D1_EMISSAO) > DTOS(mv_par06)
    	dbSkip()
    	Loop
   // Compara os produtos 	
	ElseIf SD1->D1_COD < mv_par09 .OR. SD1->D1_COD > mv_par10
		dbSkip()
		LOOP               
		
	// Compara as series
	ElseIf SD1->D1_SERIE < mv_par16 .OR. SD1->D1_SERIE > mv_par17
	   DbSkip()
	   LOOP
	   
	ElseIf SD1->D1_DOC < mv_par18 .OR. SD1->D1_DOC > mv_par19
	   DbSkip()
	   LOOP   
	ENDIF
   //
   // Define Variaveis 
   //
   cCodPro := SD1->D1_COD
   //
   
   // Localiza dados do produto
   //
   dbSelectArea("SB1")
   dbSetOrder(1)
   dbSeek(xFilial("SB1")+cCodPro)
   cDescPro := SB1->B1_DESC
   cGrupo   := SB1->B1_GRUPO
   If ALLTRIM(cVersao) == "5.07"
		cDescGru := Tabela("03",Alltrim(cGrupo))
	Else
		dbSelectArea("SBM")
		dbSetOrder(1)
		If DbSeek(xFilial("SBM")+cGrupo)
			cDescGru := SBM->BM_DESC
		Else
			cDescGru := ""			
		EndIf
	EndIf							
	//
   // Verifica se os outros parametros estao sendo atendidos
   //
   If SD1->D1_TIPO == "D"  // NF Devolucao -> Cliente
   	If SD1->D1_FORNECE < mv_par11 .or. SD1->D1_FORNECE > mv_par12
   		dbSelectArea("SD1")
   		dbSkip()
   		Loop	
		EndIf   		
   Else                    // NF Normal/Beneficiamento/Complementos -> Fornecedores
   	If SD1->D1_FORNECE < mv_par13 .or. SD1->D1_FORNECE > mv_par14
   		dbSelectArea("SD1")
   		dbSkip()
   		Loop	
		EndIf   		 
	EndIf
   IF cGrupo < mv_par07 .OR. cGrupo >mv_par08
      dbSelectArea("SD1")
      dbSkip()
      Loop
   ENDIF
   
   //
   // Verifica se este movimento atualiza o estoque
   //
   cTES := SD1->D1_TES
   
   dbSelectArea("SF4")
   dbSeek(xFilial("SF4") + cTES)
   
   IF SF4->F4_ESTOQUE <> "S"
      dbSelectArea("SD1")
      dbSkip()
      Loop
   ENDIF
   
   // 
   // Inicializa variaveis 
   //
   cFil       := SD1->D1_FILIAL
   cSerieDoc  := SD1->D1_SERIE
   cNumDoc    := SD1->D1_DOC
   dDataTrans := SD1->D1_EMISSAO
   cTpTrans   := "R"
   nQtdPed    := 0
   nQtdRec    := SD1->D1_QUANT
   nQtdAju    := 0
   nQtdTrans  := 0           
   
   nValor  := SD1->D1_TOTAL
   
   cCliFor    := SD1->D1_FORNECE
   cLoja      := SD1->D1_LOJA
   cD3CF      := ""    
   
   If SD1->D1_TIPO == "D"  // NF Devolucao -> Cliente
   	DbSelectArea("SA1")
   Else                    // NF Normal/Beneficiamento/Complementos -> Fornecedores
		DbSelectArea("SA2")
	EndIf
   DbSetOrder(1)           // Indices Iguais
   If DbSeek(xFilial()+cCliFor+cLoja)
   	If SD1->D1_TIPO == "D" 
   	 	cNome := SA1->A1_NOME
   	Else
   		cNome := SA2->A2_NOME
		EndIf   		
	Else
		cNome := ""
	EndIf	
	
	If Alltrim(Upper(cTpTrans)) >= Alltrim(Upper(mv_par03)) .And. Alltrim(Upper(cTpTrans)) <= Alltrim(Upper(mv_par04))
	   //
	   // Chama função para gravar informações no arquivo temporário
	   //
	   Kx340Grava({cFil, cCodPro, cDescPro, cGrupo, cDescGru, cSerieDoc, cNumDoc, dDataTrans, cTpTrans, ;
	              nQtdPed, nQtdRec, nQtdAju, nQtdTrans, nValor, cCliFor, cLoja, cNome})
 	EndIf
   
   dbSelectArea("SD1")
   dbSkip()
END

//
// Inicia verificacao do arquivo SD3 (MOVIMENTACOES INTERNAS)
// 

dbSelectArea("SD3")
//
// Processa o indice temporario
//
cIndSD3   := CriaTrab(NIL, .F.)  
cChaveSD3 := "D3_FILIAL+DTOS(D3_EMISSAO)+D3_COD"
IndRegua("SD3", cIndSD3, cChaveSD3,,,"")  // Organizando arquivo temporario
nIndSD3   := RetIndex("SD3")
#IFNDEF TOP
   dbSetIndex(cIndSD3+OrdBagExt())
#ENDIF
nIndSD3++
dbSetOrder(nIndSD3)
dbGoTop()

SetRegua(LASTREC())

dbSeek(mv_par01 + DTOS(mv_par05),.T.)

WHILE !EOF() .AND. SD3->D3_FILIAL >= mv_par01       .AND. SD3->D3_FILIAL        <= mv_par02 

	IncRegua()

    // Compara a data de emissao
    If	DTOS(SD3->D3_EMISSAO) < DTOS(mv_par05) .OR. DTOS(SD3->D3_EMISSAO) > DTOS(mv_par06)
    	dbSkip()
    	Loop
    	
   // Compara o codigo do produto 	
	ElseIf SD3->D3_COD < mv_par09 .OR. SD3->D3_COD > mv_par10
		dbSkip()
		LOOP                       
	
	// Compara o numero do documento	
	ElseIf SD3->D3_DOC < mv_par18 .OR. SD3->D3_DOC > mv_par19
	   DbSkip()
	   LOOP	
	ENDIF
   //
   // Define Variaveis 
   //
   cCodPro := SD3->D3_COD
   //
   // Localiza dados do produto
   //
   dbSelectArea("SB1")
   dbSetOrder(1)
   dbSeek(xFilial("SB1")+cCodPro)
   cDescPro := SB1->B1_DESC
   cGrupo   := SB1->B1_GRUPO
	If ALLTRIM(cVersao) == "5.07"
		cDescGru := Tabela("03",Alltrim(cGrupo))
	Else
		DbSelectArea("SBM")
		DbSetOrder(1)
		If DbSeek(xFilial("SBM")+cGrupo)
			cDescGru := SBM->BM_DESC
		Else
			cDescGru := ""			
		EndIf
	EndIf							

   //
   // Verifica se os outros parametros estao sendo atendidos
   //
   IF cGrupo < mv_par07 .OR. cGrupo >mv_par08
      dbSelectArea("SD3")
      dbSkip()
      Loop
   ENDIF
   
   // 
   // Inicializa variaveis 
   //
   dbSelectArea("SD3")
   cFil       := SD3->D3_FILIAL
   cSerieDoc  := "   "        
   cNumDoc    := SD3->D3_DOC
   dDataTrans := SD3->D3_EMISSAO
   nQtdPed    := 0
   nValor     := SD3->D3_CUSTO1

   cCliFor    := ""
   cLoja      := ""
   cNome      := ""
   cD3CF      := SD3->D3_CF 
   
	IF SD3->D3_TM == "499" .OR. SD3->D3_TM == "999" // Detecta se é uma movimentacao interna
		IF     SD3->D3_DOC == "INVENT"
			cTpTrans   := "I"
	      nQtdRec    := 0
			nQtdTrans  := 0
	      nQtdAju    := IIF(VAL(SD3->D3_TM) <= 500, SD3->D3_QUANT, SD3->D3_QUANT * (-1))
		ELSEIF SD3->D3_DOC == cD3Doc		//"MOVAUT"
			cTpTrans   := "M"
	      nQtdRec    := 0
			nQtdTrans  := 0
	      nQtdAju    := IIF(VAL(SD3->D3_TM) <= 500, SD3->D3_QUANT, SD3->D3_QUANT * (-1))
		ELSE
			cTpTrans   := "T"
	      nQtdRec    := 0
	      nQtdAju    := 0
         nQtdTrans  := IIF(VAL(SD3->D3_TM) <= 500, SD3->D3_QUANT, SD3->D3_QUANT * (-1))
		ENDIF
	ELSE
		cTpTrans   := "T" + cD3CF
      nQtdRec    := 0
		nQtdTrans  := 0
      nQtdAju    := IIF(VAL(SD3->D3_TM) <= 500, SD3->D3_QUANT, SD3->D3_QUANT * (-1))
	ENDIF
	
	If Alltrim(Upper(cTpTrans)) >= Alltrim(Upper(mv_par03)) .And. Alltrim(Upper(cTpTrans)) <= Alltrim(Upper(mv_par04))
	   //
	   // Chama função para gravar informações no arquivo temporário
	   //
	   Kx340Grava({cFil, cCodPro, cDescPro, cGrupo, cDescGru, cSerieDoc, cNumDoc, dDataTrans, cTpTrans, ;
	               nQtdPed, nQtdRec, nQtdAju, nQtdTrans, nValor, cCliFor, cLoja, cNome})   
 	EndIf
 	
   dbSelectArea("SD3")
   dbSkip()
END

//
// Inicia verificacao do arquivo SC7 (PEDIDOS DE COMPRA)
// 

dbSelectArea("SC7")
//
// Processa o indice temporario
//
cIndSC7   := CriaTrab(NIL, .F.)  
cChaveSC7 := "C7_FILIAL+DTOS(C7_EMISSAO)+C7_PRODUTO"
IndRegua("SC7", cIndSC7, cChaveSC7,,,"")  // Organizando arquivo temporario
nIndSC7   := RetIndex("SC7")
#IFNDEF TOP
   dbSetIndex(cIndSC7+OrdBagExt())
#ENDIF
nIndSC7++
dbSetOrder(nIndSC7)
dbGoBottom()

dbGoTop()
dbSeek(mv_par01 + DTOS(mv_par05),.T.)

WHILE !EOF() .AND. SC7->C7_FILIAL >= mv_par01       .AND. SC7->C7_FILIAL        <= mv_par02 

	IncRegua()
    
    // compara a data de emissao
    If	DTOS(SC7->C7_EMISSAO) < DTOS(mv_par05) .OR. DTOS(SC7->C7_EMISSAO) > DTOS(mv_par06)
    	dbSkip()
    	Loop
   
   // compara o codigo do produto 	
	ElseIf SC7->C7_PRODUTO < mv_par09 .OR. SC7->C7_PRODUTO > mv_par10
		dbSkip()
		LOOP                       
		
	// compara o numero do documento
	ElseIf SC7->C7_NUM < mv_par18 .OR. SC7->C7_NUM > mv_par19
	   DbSkip()
	   Loop
	   	
	ENDIF

   //
   // Define Variaveis 
   //
   cCodPro := SC7->C7_PRODUTO
   //
   // Localiza dados do produto
   //
   dbSelectArea("SB1")
   dbSetOrder(1)
   dbSeek(xFilial("SB1")+cCodPro)
   cDescPro := SB1->B1_DESC
   cGrupo   := SB1->B1_GRUPO
   If ALLTRIM(cVersao) == "507"                         
		cDescGru := Tabela("03",Alltrim(cGrupo))
	Else
		DbSelectArea("SBM")
		DbSetOrder(1)
		If DbSeek(xFilial("SBM")+cGrupo)
			cDescGru := SBM->BM_DESC
		Else
			cDescGru := ""			
		EndIf
	EndIf							
   //
   // Verifica se os outros parametros estao sendo atendidos
   //
  	If SC7->C7_FORNECE < mv_par13 .or. SC7->C7_FORNECE > mv_par14
		DbSelectArea("SC7")
  		DbSkip()
  		Loop	
   EndIf
   IF cGrupo < mv_par07 .OR. cGrupo >mv_par08
      dbSelectArea("SC7")
      dbSkip()
      Loop
   ENDIF
   // 
   // Inicializa variaveis 
   //
   cFil       := SC7->C7_FILIAL
   cSerieDoc  := "PED"
   cNumDoc    := SC7->C7_NUM
   dDataTrans := SC7->C7_EMISSAO
   nQtdPed    := SC7->C7_QUANT
   //Claudia Gusmão
   nValor     := SC7->C7_TOTAL
   //Claudia Gusmão
   cTpTrans   := "P"
   nQtdRec    := 0
   nQtdAju    := 0
   nQtdTrans  := 0
   cCliFor    := SC7->C7_FORNECE
   cLoja      := SC7->C7_LOJA
   cD3CF      := "" 
   DbSelectArea("SA2")
   DbSetOrder(1)
   If DbSeek(xFilial()+cCliFor+cLoja)
   	cNome := SA2->A2_NOME
	Else
		cNome := ""
	EndIf
	
	If Alltrim(Upper(cTpTrans)) >= Alltrim(Upper(mv_par03)) .And. Alltrim(Upper(cTpTrans)) <= Alltrim(Upper(mv_par04))
		//
	   // Chama função para gravar informações no arquivo temporário
	   //
	   Kx340Grava({cFil, cCodPro, cDescPro, cGrupo, cDescGru, cSerieDoc, cNumDoc, dDataTrans, cTpTrans, ;
	              nQtdPed, nQtdRec, nQtdAju, nQtdTrans, nValor, cCliFor, cLoja, cNome})   
	EndIf
	
   dbSelectArea("SC7")
   dbSkip()
END

//
// Direciona a impressao para o grupo correto
//
dbSelectArea("TRB")

IF TRB->(RECCOUNT()) = 0
   MSGBOX(STR010,STR011,"ALERT")
ELSE                            
   Kx340Det()
ENDIF

dbSelectArea("TRB")
dbCloseArea()
FErase(cNomArq+".DBF")
FERASE(cNomInd+".IDX")
RetIndex("SD1")
RetIndex("SD3")
RetIndex("SC7")

Return(Nil)

/*
+----------+----------+----------------------------+--------------------+
|Programa  | Kx340Det |Autor  TI1469 - Paulo Felix | Data    03/ago/00  |
+----------+----------+----------------------------+--------------------|
|Descricao | Impressao dos detalhes do relatorio                        |
+----------+------------------------------------------------------------|
|Uso       | Especifico projeto Kodak                                   |
+-----------------------------------------------------------------------+
*/
STATIC FUNCTION Kx340Det()
LOCAL nUlRec, nSub1Val, nSub1Ped, nSub1Rec, nSub1Aju, nSub1Trans
LOCAL nSub2Val, nSub2Ped, nSub2Rec, nSub2Aju, nSub2Trans
LOCAL nSub3Val, nSub3Ped, nSub3Rec, nSub3Aju, nSub3Trans
LOCAL nTotVal, nTotPed, nTotRec, nTotAju, nTotTrans
LOCAL aTotDoc,cAntDoc,cAtuDoc,nOrdem


/* ==> Movido para a criacao do arquivo, para ganhar performance
//
// Processa o indice temporario
//
cNomInd   := CriaTrab(NIL, .F.)  
cIndChave := "DTOS(DATATRANS)+FILIAL+TIPOTRANS+PRODUTO"
IndRegua("TRB", cNomInd, cIndChave,,,STR007)  // Organizando arquivo temporario
dbClearIndex()
dbSetIndex(cNomInd+OrdBagExt())
dbSetOrder(1)
*/

dbGoBottom() 
nUlRec := RECNO()
dbGoTop()

//
// Inicializa variáveis de controle de grupo
//
dDataAtu := CTOD("  /  /  ")
cFilAtu  := "  "
cTipoAtu := "    "
cAntDoc  := "XXXXXXXXXX"
cAtuDoc  := SPACE(2)
nOrdem   := aReturn[8]  

//
// Inicializa variáveis de totalização 
//
aTotDoc   := {0,0,0,0,0}

nTotVal   := 0
nTotPed   := 0
nTotRec   := 0
nTotAju   := 0
nTotTrans := 0

nSub1Val  := 0
nSub1Ped  := 0
nSub1Rec  := 0
nSub1Aju  := 0
nSub1Trans:= 0

nSub2Val  := 0
nSub2Ped  := 0
nSub2Rec  := 0
nSub2Aju  := 0
nSub2Trans:= 0

nSub3Val  := 0
nSub3Ped  := 0
nSub3Rec  := 0
nSub3Aju  := 0
nSub3Trans:= 0
     
SetRegua(LastRec())

dDataAtu := TRB->DATATRANS
cFilAtu  := TRB->FILIAL
cTipoAtu := TRB->TIPOTRANS
cAntDoc  := TRB->SERIEDOC+TRB->NUMDOC

WHILE !EOF()
	//              Data      Fl  Produto          Descricao                         Grupo Descricao     Operacao              Valor     Recebida       Pedida     Ajustada  Transferida  Doc/Serie   Cli/For Nome                          
   //
   //              00/00/00  00  123456789012345  123456789012345678901234567890    1234  1234567890    INVENTARIO  9999.999.999.99  9999.999.99  9999.999.99  9999.999.99  9999.999.99  000000/000  123456  123456789012345678901234567890
   //              01234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
   //              0         1         2         3         4         5         6         7         8         9         10        11        12        13        14        15        16        17        18        19        20        21        22
   IncRegua()
   
	IF li > 55
		li:= cabec(ctitulo,cabec1,cabec2,nomeprog,tamanho,nTipo)
		li++
	ENDIF

   IF     LEFT(TRB->TIPOTRANS,1) == "I"
      cOperacao := STR069  // INVENTARIO
   ELSEIF LEFT(TRB->TIPOTRANS,1) == "R"
      cOperacao := STR070  // RECEBIMENTO
   ELSEIF LEFT(TRB->TIPOTRANS,1) == "P"
      cOperacao := STR071	// PEDIDO
   ELSEIF LEFT(TRB->TIPOTRANS,1) == "T"
      cOperacao := STR072  // TRANSFERENCIA
   ELSEIF LEFT(TRB->TIPOTRANS,1) == "M"
      cOperacao := SUBSTR(TRB->TIPOTRANS,2,3) + "/" + STR078  // AJUSTE MANUAL
   ELSE
      dbSkip()
      LOOP
   ENDIF
   cAtuDoc := TRB->NUMDOC + IIF(!EMPTY(TRB->SERIEDOC),"/" + TRB->SERIEDOC,"")
   
   IF mv_par15 == 1
      @ li, 000 PSAY DTOC(TRB->DATATRANS)
      @ li, 010 PSAY TRB->FILIAL
      @ li, 014 PSAY TRB->PRODUTO
      @ li, 031 PSAY TRB->DESCRICAO
      @ li, 065 PSAY TRB->GRUPO
      @ li, 071 PSAY Substr(TRB->DESCGRUPO,1,10)
      @ li, 085 PSAY cOperacao
//      @ li, 098 PSAY TRB->VALOR        PICTURE "@E 999,999,999.99"
    //Claudia Gusmão 
      @ li,98 PSay TRB->VALOR   Picture PesqPict("SD1","D1_TOTAL")
    //Claudia Gusmão
    //
      @ li, 114 PSAY TRB->QTDRECEB     PICTURE "@E 9999,999.99"
      @ li, 127 PSAY TRB->QTDPEDIDA    PICTURE "@E 9999,999.99"
      @ li, 140 PSAY TRB->QTDAJUST     PICTURE "@E 9999,999.99"
      @ li, 153 PSAY TRB->QTDTRANSF    PICTURE "@E 9999,999.99"
      @ li, 166 PSAY TRB->NUMDOC + IIF(!EMPTY(TRB->SERIEDOC),"/" + TRB->SERIEDOC,"")
      
      If cPaisLoc == "BRA"
   			@ li, 180 PSAY TRB->CLIFOR 
   			@ li, 189 PSAY Substr(TRB->NOME,1,30)
   	Else
   	      @ li, 184 PSAY TRB->CLIFOR
   	      @ li, 193 PSAY Substr(TRB->NOME,1,30)
   	Endif
	
		/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³     Pega o tipo de apropriacao do material                   ³
		//³==============================================================³
		//³ 0 = Requisicao Manual de material Direto                     ³
		//³ 1 = Requisicao Automatica de material Direto                 ³
		//³ 2 = Requisicao Automatica de material Indireto               ³
		//³ 3 = Requisicao Manual de material Indireto                   ³
		//³ 4 = Transferencias em geral                                  ³
		//³ 5 = Apropriacao direta de entrada na Op                      ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
      */
      
      li++
   ENDIF
      
   //
   // Incrementa acumuladores
   //
   aTotDoc[1] += TRB->VALOR       // Por Serie + Documento
   aTotDoc[2] += TRB->QTDPEDIDA
   aTotDoc[3] += TRB->QTDRECEB
   aTotDoc[4] += TRB->QTDAJUST
   aTotDoc[5] += TRB->QTDTRANSF 
   
   nTotVal   += TRB->VALOR
   nTotPed   += TRB->QTDPEDIDA
   nTotRec   += TRB->QTDRECEB
   nTotAju   += TRB->QTDAJUST
   nTotTrans += TRB->QTDTRANSF
   
   nSub1Val  += TRB->VALOR        // Tipo de Transacao
   nSub1Ped  += TRB->QTDPEDIDA
   nSub1Rec  += TRB->QTDRECEB
   nSub1Aju  += TRB->QTDAJUST
   nSub1Trans+= TRB->QTDTRANSF
   
   nSub2Val  += TRB->VALOR        // Loja
   nSub2Ped  += TRB->QTDPEDIDA
   nSub2Rec  += TRB->QTDRECEB
   nSub2Aju  += TRB->QTDAJUST
   nSub2Trans+= TRB->QTDTRANSF
   
   nSub3Val  += TRB->VALOR        // Data
   nSub3Ped  += TRB->QTDPEDIDA
   nSub3Rec  += TRB->QTDRECEB
   nSub3Aju  += TRB->QTDAJUST
   nSub3Trans+= TRB->QTDTRANSF

   dDataAtu := TRB->DATATRANS
   cFilAtu  := TRB->FILIAL
   cTipoAtu := TRB->TIPOTRANS
   cAntDoc  := TRB->SERIEDOC+TRB->NUMDOC
   //
   // Verifica quebra de grupos
   //
   IF nUlRec == RECNO()  
      IF nOrdem == 2
         Kx340Sub("S",cAtuDoc,aTotDoc[1],aTotDoc[2],aTotDoc[3],aTotDoc[4],aTotDoc[5])
      ENDIF
      Kx340Sub("T",cOperacao,nSub1Val,nSub1Ped,nSub1Rec,nSub1Aju,nSub1Trans)
      Kx340Sub("F",cFilAtu,nSub2Val,nSub2Ped,nSub2Rec,nSub2Aju,nSub2Trans)
      Kx340Sub("D",DTOC(dDataAtu),nSub3Val,nSub3Ped,nSub3Rec,nSub3Aju,nSub3Trans)
      EXIT
   ENDIF

   dbSkip()
   
   IF nOrdem == 2 .AND. (TRB->SERIEDOC+TRB->NUMDOC # cAntDoc .OR. TRB->TIPOTRANS # cTipoAtu .OR. TRB->FILIAL # cFilAtu  .OR. TRB->DATATRANS # dDataAtu)
      Kx340Sub("S",cAtuDoc,aTotDoc[1],aTotDoc[2],aTotDoc[3],aTotDoc[4],aTotDoc[5])
      aTotDoc := { 0,0,0,0,0 }
   ENDIF

   IF TRB->TIPOTRANS # cTipoAtu .OR. TRB->FILIAL # cFilAtu  .OR. TRB->DATATRANS # dDataAtu 
      Kx340Sub("T",cOperacao,nSub1Val,nSub1Ped,nSub1Rec,nSub1Aju,nSub1Trans)   // Emite o subtotal por quebra de transação
      nSub1Val := nSub1Ped := nSub1Rec := nSub1Aju := nSub1Trans := 0
   ENDIF
   
   IF TRB->FILIAL    # cFilAtu  .OR. TRB->DATATRANS # dDataAtu 
      Kx340Sub("F",cFilAtu,nSub2Val,nSub2Ped,nSub2Rec,nSub2Aju,nSub2Trans)   // Emite o subtotal por quebra de filial
      nSub2Val := nSub2Ped := nSub2Rec := nSub2Aju := nSub2Trans := 0
   ENDIF

   IF TRB->DATATRANS # dDataAtu 
      Kx340Sub("D",DTOC(dDataAtu),nSub3Val,nSub3Ped,nSub3Rec,nSub3Aju,nSub3Trans)    // Emite o subtotal por quebra de data de emissao
      nSub3Val := nSub3Ped := nSub3Rec := nSub3Aju := nSub3Trans := 0
   ENDIF


ENDDO

IF mv_par15 == 1
   @ li,000 PSAY STR026
   //Claudia Gusmão
// @ li,098 PSAY nTotVal   PICTURE "@E 999,999,999.99"
   @ li,98 PSay nTotVal    Picture PesqPict("SD1","D1_TOTAL")
//Claudia Gusmão
   @ li,114 PSAY nTotRec   PICTURE "@E 9999,999.99"
   @ li,127 PSAY nTotPed   PICTURE "@E 9999,999.99"
   @ li,140 PSAY nTotAju   PICTURE "@E 9999,999.99"
   @ li,153 PSAY nTotTrans PICTURE "@E 9999,999.99"
   li++
ELSE
   @ li,000 PSAY STR026
//Claudia gusmão
//   @ li,034 PSAY nTotVal   PICTURE "@E 9999,999,999.99"
   @ li,34 PSay nTotval   Picture PesqPict("SD1","D1_TOTAL")
//Claudia gusmão
   @ li,055 PSAY nTotRec   PICTURE "@E 9999,999.99"
   @ li,072 PSAY nTotPed   PICTURE "@E 9999,999.99"
   @ li,089 PSAY nTotAju   PICTURE "@E 9999,999.99"
   @ li,106 PSAY nTotTrans PICTURE "@E 9999,999.99"
   li++
ENDIF

Roda(0,"",tamanho)

Set Filter To

If aReturn[5] == 1
   Set Printer To
   Commit
   ourspool(cWnrel) //Chamada do Spool de Impressao
Endif

MS_FLUSH() //Libera fila de relatorios em spool

RETURN

/*
+----------+----------+----------------------------+--------------------+
|Programa  | Kx340Sub |Autor  TI1469 - Paulo Felix | Data   25/08/2000  |
+----------+----------+----------------------------+--------------------|
|Descricao | Executa os subtotais do relatorio                          |
+----------+------------------------------------------------------------|
|Uso       | Especifico projeto Kodak                                   |
+-----------------------------------------------------------------------+
*/

STATIC Function Kx340Sub(cOper,cPar,nValor,nPedido,nRecebida,nAjustada,nTransfer)
//                                                       ******************** Q U A N T I D A D E S *******************
//Referencia                        Valor                Recebida         Pedida           Ajustada         Transferida
//                                           
//Data : 00/00/00                   9999.999.999.99      9999.999.99      9999.999.99      9999.999.99      9999.999.99
//0123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567
//0         1         2         3         4         5         6         7         8         9         10        11      
IF cOper == "T"  // Imprime subtotais por grupo de transação
   IF mv_par15 == 1
      @ li,031 PSAY STR027 // Totals of this Transaction:"
      @ li,060 PSAY cPar
   ELSE
      @ li,000 PSAY STR073
      @ li,013 PSAY cPar
   ENDIF   
ENDIF	

IF cOper == "F" // Imprime subtotais por grupo de filial
   IF mv_par15 == 1
      @ li,010 PSAY STR024
      @ li,031 PSAY cPar
   ELSE
      @ li,000 PSAY STR074
      @ li,013 PSAY cPar
   ENDIF
ENDIF

IF cOper == "D" // Imprime subtotais por grupo de data
   IF mv_par15 == 1
      @ li,000 PSAY STR025
      @ li,025 PSAY cPar
   ELSE
      @ li,000 PSAY STR075
      @ li,013 PSAY cPar
   ENDIF   
ENDIF

IF cOper == "S" // Imprime subtotais por Serie+Documeto
   IF mv_par15 == 1
      @ li,000 PSAY STR089 // "Total Serie+Doc:"
      @ li,018 PSAY cPar
   ELSE
      @ li,000 PSAY STR090 // "Serie+Doc:"
      @ li,013 PSAY cPar
   ENDIF   
ENDIF


IF mv_par15 == 1
   @ li,098 PSay nValor    Picture PesqPict("SD1","D1_TOTAL")
   @ li,114 PSAY nRecebida PICTURE "@E 9999,999.99"
   @ li,127 PSAY nPedido   PICTURE "@E 9999,999.99"
   @ li,140 PSAY nAjustada PICTURE "@E 9999,999.99"
   @ li,153 PSAY nTransfer PICTURE "@E 9999,999.99"
   li += 2
ELSE
   @ li,034 PSay nValor    Picture PesqPict("SD1","D1_TOTAL")
   @ li,055 PSAY nRecebida PICTURE "@E 9999,999.99"
   @ li,072 PSAY nPedido   PICTURE "@E 9999,999.99"
   @ li,089 PSAY nAjustada PICTURE "@E 9999,999.99"
   @ li,106 PSAY nTransfer PICTURE "@E 9999,999.99"
 	li += 1
ENDIF

RETURN NIL

/*
+----------+----------+----------------------------+--------------------+
|Programa  |Kx340Grava|Autor  TI1469 - Paulo Felix | Data   25/08/2000  |
+----------+----------+----------------------------+--------------------|
|Descricao | Grava dados do arquivo temporario de transacao do relatorio|
+----------+------------------------------------------------------------|
|Uso       | Especifico projeto Kodak                                   |
+-----------------------------------------------------------------------+
*/
STATIC Function Kx340Grava(aGravaDados)
LOCAL nFor 

//
// Seleciona a área de trabalho e grava os dados informador via parametro
//
dbSelectArea("TRB")
RecLock("TRB",.T.)

FOR nFor := 1 TO FCOUNT()
    FIELDPUT(nFor, aGravaDados[nFor])
NEXT

MsUnlock()

RETURN NIL

