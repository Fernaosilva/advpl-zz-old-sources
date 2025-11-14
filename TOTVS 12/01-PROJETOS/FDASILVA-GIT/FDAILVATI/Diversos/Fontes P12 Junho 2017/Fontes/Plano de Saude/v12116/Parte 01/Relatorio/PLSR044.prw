#INCLUDE "PLSR044.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PLSR044   ºAutor  ³Armando M. Tessaroliº Data ³  14/10/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Relacao de usuarios com carteirinhas vencidas ou a vencer.  º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³PLS                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PLSR044()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local wnrel   	:= "PLSR044"			// Nome do Arquivo utilizado no Spool
Local Titulo 	:= FunDesc() //"Cartões de Identificação a Vencer"
Local cDesc1 	:= STR0002 //"Este programa ira emitir uma relacao dos usuarios com a data de validade"
Local cDesc2 	:= STR0003 //"das carteirinhas já vencidas ou a vencer."
Local cDesc3 	:= STR0004 //"A emissao ocorrera baseada nos parametros do relatorio"
Local nomeprog	:= "PLSR044.PRW"		// nome do programa
Local cString 	:= "BA1"				// Alias utilizado na Filtragem
Local lDic    	:= .F. 				// Habilita/Desabilita Dicionario
Local lComp   	:= .F. 				// Habilita/Desabilita o Formato Comprimido/Expandido
Local lFiltro 	:= .T. 				// Habilita/Desabilita o Filtro

Private Tamanho := "M" 					// P/M/G
Private Limite  := 132 					// 80/132/220
Private aReturn := { STR0005,;		//[1] Reservado para Formulario //"Zebrado"
					 1,;				//[2] Reservado para N§ de Vias
					 STR0006,;	//[3] Destinatario //"Administração"
					 2,;				//[4] Formato => 1-Comprimido 2-Normal	
					 2,;	    		//[5] Midia   => 1-Disco 2-Impressora
					 1,;				//[6] Porta ou Arquivo 1-LPT1... 4-COM1...
					 "",;				//[7] Expressao do Filtro
					 1 } 				//[8] Ordem a ser selecionada
					 					//[9]..[10]..[n] Campos a Processar (se houver)

Private m_pag   := 1					// Contador de Paginas
Private nLastKey:= 0					// Controla o cancelamento da SetPrint e SetDefault
Private cPerg   := "PLS044"				// Pergunta do Relatorio
Private aOrdem  := {}					// Ordem do Relatorio

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ajusta SX1  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AjustaSX1()

Pergunte("PLS044",.F.)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros                         ³
//³ Mv_Par01           // Grau de Parentesco                     ³
//³ Mv_Par02           // Data da Maioridade                     ³
//³ Mv_Par03           // Data da Maioridade Universitaria       ³
//³ Mv_Par04           // Motivo do Bloqueio                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

wnrel:=SetPrint(cString,wnrel,cPerg,@titulo,cDesc1,cDesc2,cDesc3,lDic,aOrdem,lComp,Tamanho,lFiltro)

If (nLastKey == 27)
	DbSelectArea(cString)
	DbSetOrder(1)
	DbClearFilter()
	Return
Endif

SetDefault(aReturn,cString)

If (nLastKey == 27)
	DbSelectArea(cString)
	DbSetOrder(1)
	DbClearFilter()
	Return
Endif

RptStatus({|lEnd| GeraPLSR044(@lEnd,wnRel,cString,nomeprog,Titulo)},Titulo)

Set Device To Screen
If ( aReturn[5] = 1 )
	Set Printer To
	dbCommitAll()
	OurSpool(wnrel)
Endif
MS_FLUSH()

Return(.T.)



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GeraPLSR044ºAutor ³Armando M. Tessaroliº Data ³  14/10/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Funcao de pesquisa e emissao dos dados do relatorio.        º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³PLS                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function GeraPLSR044(lEnd,wnrel,cString,nomeprog,Titulo)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para Impressao Do Cabecalho e Rodape    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local nLi		:= 0			// Linha a ser impressa
Local nMax		:= 58			// Maximo de linhas suportada pelo relatorio
Local cbCont	:= 0			// Numero de Registros Processados
Local cbText	:= SPACE(10)	// Mensagem do Rodape
Local cCabec1	:= STR0007+"              "+STR0008+"        "+STR0009+"                                      "+STR0010+"    "+STR0011+"    "+STR0012+" "+STR0013 //"MATRICULA"###"GRAU"###"NOME"###"NASCTO"###"VENCTO"###"PLANO"###"DESCRICAO"
Local cCabec2	:= "" 			// Label dos itens

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Declaracao de variaveis especificas para este relatorio³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aStruct	:= &(cString)->(DbStruct())
Local cQuery	:= ""			// Contem a query em SQL para pesquisa no banco de dados
Local nI		:= 0			// Controle de de loop


DbSelectArea("BA1")
DbSetOrder(2)			// BA1_FILIAL + BA1_CODINT + BA1_CODEMP + BA1_MATRIC + BA1_TIPREG + BA1_DIGITO
SetRegua(RecCount())	// Total de Elementos da regua

cQuery :=	" SELECT	BA1.*, BRP.BRP_DESCRI, BED.BED_DATVAL, BA3.BA3_CODPLA, BI3.BI3_DESCRI" +;
			" FROM		" +	RetSqlName("BA1") + " BA1, " +;
							RetSqlName("BRP") + " BRP, " +;
							RetSqlName("BTS") + " BTS, " +;
							RetSqlName("BED") + " BED, " +;
							RetSqlName("BA3") + " BA3, " +;
							RetSqlName("BI3") + " BI3 " +;
			" WHERE		BA1.BA1_FILIAL = '" + xFilial("BA1") + "' AND" +;
			"			BA1.BA1_GRAUPA IN ('" + AllTrim(Mv_Par01) + "') AND"	// '05', '06', '12', '13'
			
If !Empty(Mv_Par02) .AND. !Empty(Mv_Par03)
	cQuery +=	" ((BA1.BA1_DATNAS < '" + DtoS(Mv_Par02) + "' AND BTS.BTS_UNIVER = '0') OR (BA1.BA1_DATNAS < '" + DtoS(Mv_Par03) + "')) AND"
Endif

If !Empty(Mv_Par04)
	cQuery +=	" BA1.BA1_MOTBLO = '" + Mv_Par04 + "' AND "
Else
	cQuery +=	" BA1.BA1_DATBLO = '' AND "
Endif

cQuery +=	" 	BA1.D_E_L_E_T_ = '' AND" +;
			"	BRP.BRP_FILIAL = '" + xFilial("BRP") + "' AND" +;
			"	BRP.BRP_CODIGO = BA1.BA1_GRAUPA AND" +;
			"	BRP.D_E_L_E_T_ = '' AND" +;
			"	BTS.BTS_FILIAL = '" + xFilial("BTS") + "' AND" +;
			"	BTS.BTS_MATVID = BA1.BA1_MATVID AND" +;
			"	BTS.D_E_L_E_T_ = '' AND" +;
			"	BED.BED_FILIAL = '" + xFilial("BED") + "' AND" +;
			"	BED.BED_CODINT = BA1.BA1_CODINT AND" +;
			"	BED.BED_CODEMP = BA1.BA1_CODEMP AND" +;
			"	BED.BED_MATRIC = BA1.BA1_MATRIC AND" +;
			"	BED.BED_TIPREG = BA1.BA1_TIPREG AND" +;
			"	BED.BED_DIGITO = BA1.BA1_DIGITO AND" +;
			"	BED.BED_VIACAR = BA1.BA1_VIACAR AND" +;
			"	BED.D_E_L_E_T_ = '' AND" +;
			"	BA3.BA3_FILIAL = '" + xFilial("BA3") + "' AND" +;
			"	BA3.BA3_CODINT = BA1.BA1_CODINT AND" +;
			"	BA3.BA3_CODEMP = BA1.BA1_CODEMP AND" +;
			"	BA3.BA3_MATRIC = BA1.BA1_MATRIC AND" +;
			"	BA3.D_E_L_E_T_ = '' AND" +;
			"	BI3.BI3_FILIAL = '" + xFilial("BI3") + "' AND" +;
			"	BI3.BI3_CODIGO = BA3.BA3_CODPLA AND" +;
			"	BI3.D_E_L_E_T_ = ''" +;
			" ORDER BY " + SqlOrder(IndexKey())

cQuery	:= ChangeQuery(cQuery)
DbSelectArea("BA1")
DbCloseArea()
DbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), 'BA1', .F., .T.)

For nI := 1 to Len(aStruct)
	TcSetField(cString, aStruct[nI][1], aStruct[nI][2], aStruct[nI][3], aStruct[nI][4])
Next nI
TcSetField(cString, "BED_DATVAL", "D")

While !Eof()
	
	IncRegua()
	
	If lEnd
		@Prow()+1,000 PSay STR0014 //"CANCELADO PELO OPERADOR"
		Exit
	Endif
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Considera filtro do usuario                                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If (!Empty(aReturn[7])) .AND. (!&(aReturn[7]))
		DbSkip()
		Loop
	Endif
	
	TkIncLine(@nLi,1,nMax,titulo,cCabec1,cCabec2,nomeprog,tamanho)
	@ nLi,000		PSay BA1->BA1_CODINT+' '+BA1->BA1_CODEMP+' '+BA1->BA1_MATRIC+' '+BA1->BA1_TIPREG+' '+BA1->BA1_DIGITO
	@ nLi,PCol()+2	PSay PadR(BA1->BRP_DESCRI,10)
	@ nLi,PCol()+2	PSay PadR(BA1->BA1_NOMUSR,40)
	@ nLi,PCol()+2	PSay BA1->BA1_DATNAS
	@ nLi,PCol()+2	PSay BA1->BED_DATVAL
	@ nLi,PCol()+2	PSay BA1->BA3_CODPLA
	@ nLi,PCol()+2	PSay PadR(BA1->BI3_DESCRI,30)
	
	DbSelectarea("BA1")
	DbSkip()
End

If nLi == 0
	TkIncLine(@nLi,3,nMax,titulo,cCabec1,cCabec2,nomeprog,tamanho)
	@ nLi,000 PSay STR0015 //"Não há informaçoes para imprimir neste relatório"
Endif

Roda(cbCont,cbText,Tamanho)

#IFDEF TOP
	DbSelectArea("BA1")
	DbCloseArea()
	ChkFile("BA1")
#ENDIF

Return(.T.)



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³TkIncLine ºAutor  ³Armando M. Tessaroliº Data ³  06/02/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³   Incrementa o contador de linhas para impressão nos relatoº±±
±±º          ³rios e verifica se uma nova pagina sera iniciada.           º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ nLi      - Numero da linha em que sera impresso            º±±
±±º          ³ nInc     - Quantidade de linhas a serem incrementadas      º±±
±±º          ³ nMax     - Numero maximo de linhas por pagina              º±±
±±º          ³ Titulo   - Titulo do cabecalho do relatorio                º±±
±±º          ³ cCabec1  - Primeira linha do lalbel do relatorio           º±±
±±º          ³ cCabec2  - Segunda linha do label do relatorio             º±±
±±º          ³ NomeProg - Nome do programa que sera impresso no cabecalho º±±
±±º          ³ Tamanho  - Tamanho de colunas do relatorio                 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Call Center                                                º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function TkIncLine(	nLi,		nInc,		nMax,		Titulo,;
					cCabec1,	cCabec2,	NomeProg,	Tamanho)

Local nChrComp	:= IIF(aReturn[4]==1,15,18)		// Define se o caracter sera comprimido ou normal

nLi+=nInc
If nLi > nMax .or. nLi < 5
	nLi := Cabec(titulo,cCabec1,cCabec2,nomeprog,tamanho,nChrComp)
	nLi++
Endif

Return(.T.)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡…o    ³AjustaSX1 ³ Autor ³ Julio C.Guerato       ³ Data ³ 18/03/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡…o |Ajusta SX1 com as consultas padrões                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso       ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function AjustaSX1()
Local cF3:="BG3TRA"

SX1->(DbSetOrder(1))

//Ajusta: Motivo Bloqueio
If SX1->(DbSeek(Padr(cPerg,Len(SX1->X1_GRUPO))+"04"))
    If SX1->X1_F3<>cF3
	    RecLock("SX1",.F.)
    	SX1->X1_F3:=cF3
	    SX1->(MsUnlock())
	EndIf
EndIf

Return
