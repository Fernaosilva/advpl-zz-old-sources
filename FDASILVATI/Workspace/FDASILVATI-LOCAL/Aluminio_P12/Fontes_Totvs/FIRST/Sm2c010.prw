#INCLUDE "SM2C010.CH"

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ SM2C010  ³ Autor ³ Eduardo de Souza      ³ Data ³ 07/03/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Acompanhamento de Solicitacao de Compra                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SM2C010                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR     ³ DATA      ³ BOPS  ³  MOTIVO DA ALTERACAO            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Thiago Cachello  ³07-03-2005 ³ 78454 ³ Impr. da SC a partir do mbrowse.³±±
±±³Waldir Oliveira  ³06-10-2009 ³       ³ Calc. de totais                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function SM2C010(cAlias, nReg)
Local oReport
Local cPerg      := "M2C010"
Local aPerg      := {} 
Local lAuto      := (nReg != Nil)

Aadd(aPerg,{"M2C010","01","A partir do Numero ?","De Numero          ?","From Number        ?","mv_ch1","C",6,0,0,"G"," ","mv_par01"," "," "," ","000001"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "})
Aadd(aPerg,{"M2C010","02","Ate o Numero       ?","A Numero           ?","To Number          ?","mv_ch2","C",6,0,0,"G"," ","mv_par02"," "," "," ","999999"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "})
Aadd(aPerg,{"M2C010","03","A partir de        ?","Desde              ?","From Date          ?","mv_ch3","D",8,0,0,"G"," ","mv_par03"," "," "," ","'01/01/02'"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "})
Aadd(aPerg,{"M2C010","04","Ate a Data         ?","A Fecha            ?","To Date            ?","mv_ch4","D",8,0,0,"G"," ","mv_par04"," "," "," ","'31/12/05'"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "})
Aadd(aPerg,{"M2C010","05","Imprime            ?","Imprime            ?","Print              ?","mv_ch5","N",1,0,1,"C"," ","mv_par05","Todos","Todos","All"," "," ","Em Aberto","Em Abierto","Open"," "," ","Pedido Parcial","Pedido Parcial","Order Partial"," "," ","Pedido Atendido","Pedido Atendido","Order Attend"," "," "," "," "," "," "," "})

CreateSX1(aPerg)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica as perguntas selecionadas                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Pergunte(cPerg,.F.)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros                         ³
//³ mv_par01    Do Numero                                        ³
//³ mv_par02    Ate o Numero                                     ³
//³ mv_par03    De Data Emissao                                  ³
//³ mv_par04    Ate Data Emissao                                 ³
//³ mv_par05    Imprime(Todos\Em Aberto\Ped. Parcial\Ped.Colocado³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lAuto
	mv_par01 := (cAlias)->C0_NUMSOL              //Do Numero
	mv_par02 := (cAlias)->C0_NUMSOL             //Ate o Numero
	mv_par03 := (cAlias)->C0_EMISSAO            //A partir da data de emissao
	mv_par04 := (cAlias)->C0_EMISSAO            //Ate a data de emissao
	mv_par05 := 1							    //Imprime(Todos\Em Aberto\Ped. Parcial\Ped.Colocado	
EndIf

If Empty(cAlias)
	cAlias := "SC0"
EndIf

If FindFunction("TRepInUse") .And. TRepInUse()
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Interface de impressao                                                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oReport:= ReportDef(cAlias, nReg, cPerg, lAuto)
	oReport:PrintDialog()
Else
	SM2C010R3(cAlias, nReg, cPerg, lAuto)
EndIf

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ReportDef ³ Autor ³Wilson Jorge Tedokon   ³ Data ³10.01.2012³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…ção ³Definição do objeto do relatório personalizável e das       ³±±
±±³          ³secões que serão utilizadas                                 ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ExpO1: Objeto do relatorio                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                      ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ReportDef(cAlias, nReg, cPerg, lAuto)
Local oReport 
Local oSection1
Local cCod		     := ""
Local cDesc		 := ""
Local nQuant	     := 0

DbSelectArea("SC0") 
DbSetOrder(1) //C0_FILIAL+C0_NUMSOL

DbSelectArea("SC1")
DbSetOrder(1) //C1_FILIAL+C1_NUMSOL

oReport:= TReport():New("SM2C010",STR0001,If(lAuto,Nil,cPerg), {|oReport| ReportPrint(oReport, cAlias)},"Relatório de acompanhamento de solicitação de compras.")

oReport:SetPortrait()//Retrato
oReport:SetTotalInLine(.F.)

// Sintetico
oSection1 := TRSection():New(oReport,STR0001,{"SC1"},/*{Array com as ordens do relatório}*/,/*Campos do SX3*/,.F.,STR0006)//Total
oSection1:SetTotalInLine(.F.)
TRCell():New(oSection1,"cNumSol"	,"SC1",STR0007               	,PesqPict("SC1","C1_NUMSOL")	,TamSX3("C1_NUMSOL")[1]+10  ,/*lPixel*/,{|| C1_NUMSOL })
TRCell():New(oSection1,"cCod"		,"SC1",RetTitle("C1_CODPROD")	,PesqPict("SC1","C1_CODPROD")	,TamSX3("C1_CODPROD")[1]+10,/*lPixel*/,{|| C1_CODPROD })
TRCell():New(oSection1,"cDesc"		,"SC1",RetTitle("C1_DESCRI")	,PesqPict("SC1","C1_DESCRI")	,TamSX3("C1_DESCRI")[1]    ,/*lPixel*/,{|| C1_DESCRI })
TRCell():New(oSection1,"cCodUm"     ,"SC1",STR0008                  ,PesqPict("SC1","C1_CODUM")     ,TamSX3("C1_CODUM")[1]     ,/*lPixel*/,{|| C1_CODUM })
TRCell():New(oSection1,"nQuant"		,"SC1",STR0009           		,PesqPict("SC1","C1_QUANT")		,TamSX3("C1_QUANT")[1]	  ,/*lPixel*/,{|| C1_QUANT },,,"RIGHT")
TRCell():New(oSection1,"nQuje"		,"SC1",RetTitle("C1_QUJE")		,PesqPict("SC1","C1_QUJE")		,TamSX3("C1_QUJE")[1]	  ,/*lPixel*/,{|| C1_QUJE },,,"RIGHT")

//Soma o campo quantidade
TRFunction():New(oSection1:Cell("NQUANT")	,/* cID */,"SUM",/*oBreak*/,"Total",PesqPict("SC1","C1_QUANT"),/*uFormula*/,.T./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)  
TRFunction():New(oSection1:Cell("NQUJE")	,/* cID */,"SUM",/*oBreak*/,"Total",PesqPict("SC1","C1_QUJE"),/*uFormula*/,.T./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)  

oReport:Section(1):SetUseQuery(.F.) // Novo compomente tReport para adcionar campos de usuario no relatorio qdo utiliza query    

Return oReport

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ReportPrin³ Autor ³Wilson Jorge Tedokon   ³ Data ³11.01.2012³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descrição ³Imprime o relatório definido pelo usuario de acordo com as  ³±±
±±³          ³seções/células criadas na função ReportDef definida acima.  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function ReportPrint(oReport)

oReport:Section(1):SetLineCondition({||  M2C010Fil()})

oReport:Section(1):Print()

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³M2C010Fil ³ Autor ³Wilson Jorge Tedokon   ³ Data ³11.01.2012³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³A função executa o filtro do relatório                        ³±±
±±³          ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function M2C010Fil()
Local lRet       := .F.

If SC0->( DbSeek(xFilial("SC0")+SC1->C1_NUMSOL) )
	If 	SC0->C0_NUMSOL >= mv_par01 .And. SC0->C0_NUMSOL <= mv_par02 .And.;
		DTOS(SC0->C0_EMISSAO) >= DTOS(mv_par03) .And. DTOS(SC0->C0_EMISSAO) <= DTOS(mv_par04)

		If mv_par05 == 2
			If SC0->C0_STATUS == "1" // Em Aberto
				lRet       := .T.
			EndIf
		ElseIf mv_par05 == 3
			If SC0->C0_STATUS == "3" // Pedido Colocado Parcial
				lRet       := .T.
			EndIf
		ElseIf mv_par05 == 4
			If SC0->C0_STATUS == "2" // Pedido colocado
				lRet      := .T.
			EndIf
		Else
			lRet      := .T. // Todos
		EndIf
	EndIf
EndIf

Return lRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ SM2C010  ³ Autor ³ Eduardo de Souza      ³ Data ³ 07/03/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Acompanhamento de Solicitacao de Compra                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SM2C010                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR     ³ DATA      ³ BOPS  ³  MOTIVO DA ALTERACAO            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Thiago Cachello  ³07-03-2005 ³ 78454 ³ Impr. da SC a partir do mbrowse.³±±
±±³Waldir Oliveira  ³06-10-2009 ³       ³ Calc. de totais                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function SM2C010R3(cAlias, nReg, cPerg, lAuto)
Local cTitulo := OemToAnsi(STR0001) //"Acompanhamento de Solicitacao de Compras"
Local Tamanho := "M"
Local aPerg   := {} 

//SetPrint(<nome do programa>,<titulo>,<pergunta>,<tamanho*>,<impressao sem interface>,<mostrar janela de impressao)
wnRel:= SetPrint("SM2C010",cTitulo,If(lAuto,Nil,cPerg),Tamanho,.F.,.T.)

SetDefault()

RptStatus({|lEnd| SM2C010Imp(@lEnd,wnRel,Tamanho)},cTitulo)

EndPrint()

Return .T.

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³SM2C010Imp³ Autor ³ Eduardo de Souza      ³ Data ³ 07/03/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Envia para funcao que faz a impressao do relatorio.        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ SM2C010Imp(ExpL1,ExpC1,ExpC2)                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpL1 - lEnd                                               ³±±
±±³          ³ ExpC1 - Nome do Relatorio                                  ³±±
±±³          ³ ExpC2 - Tamanho do Relatorio (P/M/G)                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SM2C010                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function SM2C010Imp(lEnd,wnRel,Tamanho)

Local cCabec1:= " "
Local cCabec2:= " "
Local nLin   := 080
Local cFiltro:= " "
Local cNomArq:= CriaTrab("",.F.)
Local nIndex := 0
Local oSetPrint := GetObjPrinter()
Local aDescPro  := {}
Local nX    
Local nTotalSol := 0 // total solicitado
Local nTotalPed := 0 // total pedido

// 0        1         2         3         4         5         6         7         8
//012345678901234567890123456789012345678901234567890123456789012345678901234567890//
//SOLIC. PRODUTO         DESCRICAO                      UN.       QUANTIDADE
//                                                           SOLICITADA   ENTREGUE

cCabec1:= OemToAnsi(STR0002) //SOLIC. PRODUTO         DESCRICAO                      UN.       QUANTIDADE
cCabec2:= OemToAnsi(STR0003) //                                                           SOLICITADA   ENTREGUE

DbSelectArea("SC1")
DbSetOrder(1)

DbSelectArea("SC0") 
DbSetOrder(1)
cFiltro := 'SC0->C0_FILIAL == "' + xFilial("SC0") + '" .And. SC0->C0_NUMSOL >= "' +mv_par01+'" .And. SC0->C0_NUMSOL <= "' +mv_par02+'" .And. '
cFiltro += 'DTOS(SC0->C0_EMISSAO) >= "'+DTOS(mv_par03)+'" .And. DTOS(SC0->C0_EMISSAO) <= "'+DTOS(mv_par04)+'"'
If mv_par05 == 2
	cFiltro += ' .And. SC0->C0_STATUS == "1"' // Em Aberto
ElseIf mv_par05 == 3
	cFiltro += ' .And. SC0->C0_STATUS == "3"' // Pedido Colocado Parcial
ElseIf mv_par05 == 4
	cFiltro += ' .And. SC0->C0_STATUS == "2"' // Pedido colocado
EndIf

IndRegua("SC0",cNomArq,"C0_NUMSOL",,cFiltro,OemToAnsi(STR0005))  //"Selecionando Registros..."
nIndex:= RetIndex("SC0")

#IFNDEF TOP
	DbSetIndex(cNomArq+OrdBagExt())
#ENDIF      
DbSetOrder(nIndex+1)
dbGoTop()

SetRegua(RecCount()) // Total de Elementos da Regua

oSetPrint:SendPrtInfo()

While SC0->(!Eof())
	If lEnd
		nLin++
		@ PROW()+1,001 PSAY OemToAnsi(STR0004) // "CANCELADO PELO OPERADOR"
		Exit
	EndIf
	If nLin > 60
		Cabec(,cCabec1,cCabec2,wnrel,Tamanho)
		nLin:= 9
	EndIf

   @ nLin,000 PSay SC0->C0_NUMSOL
	If SC1->(DbSeek(xFilial("SC1")+SC0->C0_NUMSOL))
		While SC1->(!Eof()) .And. SC1->C1_NUMSOL == SC0->C0_NUMSOL
			aDescPro := QuebraTexto(SC1->C1_DESCRI, 30, Space(1))
			nx := 1   

		   @ nLin,007 PSay SC1->C1_CODPROD
		   @ nLin,023 PSay aDescPro[nx]
		   @ nLin,054 PSay SC1->C1_CODUM
		   @ nLin,060 PSay Transform(SC1->C1_QUANT,"@E 99,999,999,999.99999")
		   @ nLin,081 PSay Transform(SC1->C1_QUJE ,"@E 99,999,999,999.99999")

		   nTotalSol += SC1->C1_QUANT
		   nTotalPed += SC1->C1_QUJE

			While nx < len(aDescPro)
				If nLin > 60
					Cabec(,cCabec1,cCabec2,wnrel,Tamanho)
					nLin:= 9
				EndIf
				nLin++
				nX++
				@ nLin,023 PSay aDescPro[nx]
			EndDo

			SC1->(DbSkip())
			nLin++

			If nLin > 60
				Cabec(,cCabec1,cCabec2,wnrel,Tamanho)
				nLin:= 9
			EndIf
		EndDo
	EndIf
	@ nLin,000 PSAY __PrtThinLine()
	nLin++
	IncRegua()
	SC0->(DbSkip())
EndDo


nLin++
@ nLin,54 PSAY STR0006  // colocar string no arquivo str...
@ nLin,060 PSay Transform(nTotalSol ,"@E 99,999,999,999.99999")
@ nLin,081 PSay Transform(nTotalPed ,"@E 99,999,999,999.99999")



If nLin <> 80
	Roda()
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Devolve a condicao original do arquivo principal             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
RetIndex("SC0")
Set Filter to
SC0->(DbSetOrder(1))

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Apaga indices de trabalho                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If File(cNomArq+OrdBagExt())
	FErase(cNomArq+OrdBagExt())
EndIf

Return