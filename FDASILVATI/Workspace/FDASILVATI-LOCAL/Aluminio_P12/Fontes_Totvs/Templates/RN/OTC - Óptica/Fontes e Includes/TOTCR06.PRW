#INCLUDE "TOTCR06.ch"
#INCLUDE "rwmake.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณTOTCR06   บ Autor ณ Pricila Premici    บ Data ณ  21/09/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Relatorio de Amarracao de Lente Generica x Lente Pronta x  บฑฑ
ฑฑบ          ณ Bloco.                                                     บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Template de Optica                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/

Template Function TOTCR06


//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Declaracao de Variaveis                                             ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

Local cDesc1       := STR0001 //"Este programa tem como objetivo imprimir relatorio "
Local cDesc2       := STR0002 //"de amarra็ใo de Lente Gen้rica x Lente Pronta e Bloco."
Local cDesc3       := STR0003 //"Especํfico Template de Optica."
Local cPict        := ""
Local titulo       := STR0004 //"Amarracao LG x LP e BL"
Local nLin         := 80
Local cPerg        := "OTCR06"
Local Cabec1       := STR0005 //"Lente Generica  Descricao"
Local Cabec2       := ""
Local imprime      := .T.
Local aOrd         := {}
Private lEnd       := .F.
Private lAbortPrint:= .F.
Private CbTxt      := ""
Private limite     := 220
Private tamanho    := "G"
Private nomeprog   := "TOTCR06" // Coloque aqui o nome do programa para impressao no cabecalho
Private nTipo      := 18
Private aReturn    := { STR0006, 1, STR0007, 1, 2, 1, "", 1} //"Zebrado"###"Administracao"
Private nLastKey   := 0
Private cbcont     := 00
Private CONTFL     := 01
Private m_pag      := 01
Private wnrel      := "TOTCR06" // Coloque aqui o nome do arquivo usado para impressao em disco

Private cString    := "SB1"


//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\
// Perguntas utilizadas:						  \\
// mv_par01 : Lente Generica de	 				  //
// mv_par02 : Lente Generica ate				  \\
// mv_par03 : Imprime  							  //
// mv_par04 : Griffe de     				      \\
// mv_par05 : Griffe ate	    				  //
// mv_par06 : Linha de							  \\
// mv_par07 : Linha ate 						  // 
// mv_par08 : Analitico/Sintetico   			  //
//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\


If pergunte(cPerg,.T.)
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Monta a interface padrao com o usuario...                           ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	
	wnrel := SetPrint(cString,NomeProg,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.F.,aOrd,.F.,Tamanho,,.F.)
	
	If nLastKey == 27
		Return
	Endif
	
	SetDefault(aReturn,cString)
	
	If nLastKey == 27
		Return
	Endif
	
	nTipo := If(aReturn[4]==1,15,18)
	
	If MV_PAR08 == 1
		cabec2 := STR0008 //"Produto         Tipo Referencia           Griffe Linha Cor             Tamanho Olho    Sld.Estoque    Qtd.Empenho    Est.Dispon. Gr.Esf.Min Gr.Esf.Max Gr.Cil.Min Gr.Cil.Max Adicao Min Adicao Max"
	Else
		cabec2 := STR0009 //"Produto         Tipo Referencia           Griffe Linha Cor             Tamanho Olho    Sld.Estoque    Qtd.Empenho    Est.Dispon."
	Endif                                                                    
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Processamento. RPTSTATUS monta janela com a regua de processamento. ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู	
	RptStatus({|| RunReport(Cabec1,Cabec2,Titulo,nLin) },Titulo)
Endif
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuno    ณRUNREPORT บ Autor ณ AP6 IDE            บ Data ณ  21/09/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescrio ณ Funcao auxiliar chamada pela RPTSTATUS. A funcao RPTSTATUS บฑฑ
ฑฑบ          ณ monta a janela com a regua de processamento.               บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Programa principal                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/

Static Function RunReport(Cabec1,Cabec2,Titulo,nLin)

Local _cCDGENER := ""
Local _nQATU := 0
Local _nQEMP := 0
Local _nQDIS := 0 
Local _nCount:= 0
 

cDepPad := T_GetDepPad(SM0->M0_CODFIL)
If empty(cDepPad)
	Return
Endif

SetRegua(RecCount())

dbSelectArea("SB1")
dbOrderNickname("SB1OTC3") 
dbGotop()      

While !EOF() .and. xFilial("SB1") == SB1->B1_FILIAL 
_lSalta := .T. // Variavel para pular linha
	
	//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\
	// Perguntas utilizadas:						  \\
	// mv_par01 : Lente Generica de	 				  //
	// mv_par02 : Lente Generica ate				  \\
	// mv_par03 : Imprime  							  //
	// mv_par04 : Griffe de     				      \\
	// mv_par05 : Griffe ate	    				  //
	// mv_par06 : Linha de							  \\
	// mv_par07 : Linha ate 						  //
	// mv_par08 : Analitico/Sintetico   			  //
	//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\
	
	If  SB1->B1_CDGENER < MV_PAR01 .OR. SB1->B1_CDGENER > MV_PAR02
		DbSelectArea("SB1")
		DbSkip()
		Loop
	Endif
	
	If  (MV_PAR03 == 1 .and. UPPER(SB1->B1_TIPO) <> "LP") .or. (MV_PAR03 == 2 .and. UPPER(SB1->B1_TIPO) <> "BL")
		DbSelectArea("SB1")
		DbSkip()
		Loop
	Endif
	
	
	If  SB1->B1_GRUPO < MV_PAR04 .OR. SB1->B1_GRUPO > MV_PAR05
		DbSelectArea("SB1")
		DbSkip()
		Loop
	Endif
	
	If  SB1->B1_LINHA < MV_PAR06 .OR. SB1->B1_LINHA > MV_PAR07
		DbSelectArea("SB1")
		DbSkip()
		Loop
	Endif
	
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Verifica o cancelamento pelo usuario...                             ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	
	If lAbortPrint
		@nLin,00 PSAY STR0010 //"*** CANCELADO PELO OPERADOR ***"
		Exit
	Endif
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Impressao do cabecalho do relatorio. . .                            ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	
	If nLin > 55 // Salto de Pแgina. Neste caso o formulario tem 55 linhas...
		Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
		nLin := 9
	Endif                                       
	
	//         10        20        30        40        50        60        70        80        90       100       110       120       130       140       150       160       170       180       190
	//0123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789
	//Lente Generica  Descricao
	//999999999999999 AAAAAAAAAAAAAAAAAAAAAAAAAAAAAA
	//Produto         Tipo Referencia           Griffe Linha Cor             Tamanho Olho    Sld.Estoque    Qtd.Empenho    Est.Dispon. Gr.Esf.Min Gr.Esf.Max Gr.Cil.Min Gr.Cil.Max Adicao Min Adicao Max
	//999999999999999 AA   AAAAAAAAAAAAAAAAAAAA 9999   999   AAAAAAAAAAAAAAA   9999   A   999.999.999,99 999.999.999,99 999.999.999,99   999999     999999     999999     999999     999999     999999   
	
    
	If SB1->B1_CDGENER <> _cCDGENER  
		nLin := nLin + 1	        
		If !Empty(_cCDGENER)
			Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
			nLin := 9
		Endif 
		
		@nLin,00 PSAY SB1->B1_CDGENER
		_cCDGENER := SB1->B1_CDGENER
 //		@nLin,16 PSAY POSICIONE("SB1",1,xFilial("SB1")+_cCDGENER,"B1_DESC")
		nLin := nLin + 1 // Avanca a linha de impressao
	Endif
	
	// Impressao dos itens
	@nLin,00 PSAY SB1->B1_COD
	@nLin,16 PSAY SB1->B1_TIPO
	@nLin,21 PSAY SB1->B1_REFER
	@nLin,42 PSAY SB1->B1_GRUPO
	@nLin,49 PSAY SB1->B1_LINHA
	@nLin,55 PSAY SB1->B1_COR
	@nLin,73 PSAY SB1->B1_TAM
	@nLin,81 PSAY SB1->B1_OLHO

	If SB2->(DBSEEK(cDepPad+SB1->B1_COD))
		WHILE !SB2->(EOF()) .AND. SB1->B1_COD == SB2->B2_COD
		_nQATU += SB2->B2_QATU
		_nQEMP += SB2->B2_QEMP + SB2->B2_RESERVA + SB2->B2_QEMPSA
		_nQDIS := _nQATU - _nQEMP
		SB2->(DbSkip())
		Enddo
	Endif	                     
    
	@nLin,084 PSAY _nQATU Picture PesqPict("SB2","B2_QATU") 
	@nLin,099 PSAY _nQEMP Picture PesqPict("SB2","B2_QATU") 
	@nLin,114 PSAY _nQDIS Picture PesqPict("SB2","B2_QATU") 

	If MV_PAR08 == 1
		If UPPER(SB1->B1_TIPO) == "LP"
			@nLin,131 PSAY SB1->B1_GRAUESF Picture PesqPict("SB1","B1_GRAUESF")
			@nLin,142 PSAY SB1->B1_GRAUESF Picture PesqPict("SB1","B1_GRAUESF")
			@nLin,153 PSAY SB1->B1_GRAUCIL Picture PesqPict("SB1","B1_GRAUCIL")
			@nLin,164 PSAY SB1->B1_GRAUCIL Picture PesqPict("SB1","B1_GRAUCIL")
			@nLin,175 PSAY SB1->B1_ADICAO  Picture PesqPict("SB1","B1_ADICAO")
			@nLin,186 PSAY SB1->B1_ADICAO  Picture PesqPict("SB1","B1_ADICAO")
		Endif
		If UPPER(SB1->B1_TIPO) == "BL"
			DbSelectArea("LF3")
			DbSetOrder(1)
			If DbSeek(xFilial("LF3")+SB1->B1_COD)
				_lSalta := .F.
				While !EOF() .and. xFilial("LF3")+SB1->B1_COD == LF3->LF3_FILIAL+LF3->LF3_PRODUT
					@nLin,131 PSAY LF3->LF3_ESFMIN Picture PesqPict("LF3","LF3_ESFMIN")
					@nLin,142 PSAY LF3->LF3_ESFMAX Picture PesqPict("LF3","LF3_ESFMAX")
					@nLin,153 PSAY LF3->LF3_CILMIN Picture PesqPict("LF3","LF3_CILMIN")
					@nLin,164 PSAY LF3->LF3_CILMAX Picture PesqPict("LF3","LF3_CILMAX")
					@nLin,175 PSAY LF3->LF3_ADIMIN Picture PesqPict("LF3","LF3_ADIMIN")
					@nLin,186 PSAY LF3->LF3_ADIMAX Picture PesqPict("LF3","LF3_ADIMAX")
					nLin := nLin + 1 // Avanca a linha de impressao
					DbSkip()
				Enddo
			Endif
		Endif                 
		If _lSalta 
			nLin := nLin + 1 // Avanca a linha de impressao
		Endif
		@nLin,000 PSAY Replicate("-",limite)			
    Endif
		
	// Zera os saldos em estoque
	_nQATU := _nQEMP := _nQDIS := 0
	
	_nCount := _nCount + 1
	nLin := nLin + 1 // Avanca a linha de impressao
	
	DbSelectArea("SB1")
	dbSkip() // Avanca o ponteiro do registro no arquivo

	If SB1->B1_CDGENER <> _cCDGENER  
		@nLin,000 PSAY Replicate("_",limite)
    	nLin := nLin + 2 // Avanca a linha de impressao 
		@nLin,000 PSAY STR0011 + ALLTRIM(_cCDGENER) + " -----------------------> " + ALLTRIM(STR(_nCount)) //"Total de Registros Impressos da LG "
		_nCount := 0	
	Endif

EndDo                                           

DbSelectArea("SB1")
DbClearFilter()
DbSetOrder(1)

DbSelectArea("LF3") 
DbClearFilter()
DbSetOrder(1)

DbSelectArea("SB2") 
DbClearFilter() 
DbSetOrder(1)

IF nLin != 80
    roda(cbcont,cbtxt,Tamanho)
EndIF                 


//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Finaliza a execucao do relatorio...                                 ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

SET DEVICE TO SCREEN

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
