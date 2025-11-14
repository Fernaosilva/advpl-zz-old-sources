#INCLUDE "sm3c350.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "SDIC.CH"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ MATR470  ³ Autor ³ Nereu Humberto Junior ³ Data ³ 04.08.06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Kardex fisico - financeiro                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function SM3C350()

MATR470R3()

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MATR470R3 ³ Autor ³ Gilson do Nascimento  ³ Data ³ 11.11.92 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Kardex fisico - financeiro (Antigo)                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Rodrigo Sart³27/03/98³14593A³Acerto na quebra de linhas/paginas        ³±±
±±³Rodrigo     ³24/06/98³XXXXXX³Acerto no tamanho do documento para 12    ³±±
±±³            ³        ³      ³posicoes                                  ³±±
±±³Rodrigo     ³10/09/98³17543A³Impressao das colunas de especie de Doc.  ³±±
±±³Rodrigo Sart³05/11/98³XXXXXX³ Acerto p/ Bug Ano 2000                   ³±±
±±³Rodrigo     ³02/03/99³xxxxxx³Correcao na impressao do custo do SD3     ³±±
±±³CesarValadao³30/03/99³XXXXXX³Manutencao na SetPrint()                  ³±±
±±³Andreia     ³18/06/99³Proth.³Impressao Termo Abert. e Encerr.          ³±±
±±³CesarValadao³15/07/99³22274A³Correcao Impressao dos Ultimos Registros  ³±±
±±³Rodrigo Sart³29/07/99³xxxxxx³Correcao impressao prod. sem movimento    ³±±
±±³Patricia Sal³17/01/00³xxxxxx³Inclusao do mv_par16 para imprimir ou nao ³±±
±±³            ³        ³      ³produtos sem movimentacao com saldo.      ³±±
±±³Marcello    ³25/08/00³oooooo³Impressao da relacao em outras moedas     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Marcos Hirak³11/03/04³XXXXXX³Imprimir B1_CODITE quando for gestao de   ³±±
±±³            ³        ³      ³Concessionarias ( MV_VEICULO = "S").      ³±±
±±³            ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Descri‡ao ³ PLANO DE MELHORIA CONTINUA        ³Programa :  MATR470.PRX ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ITEM PMC  ³ Responsavel              ³ Data                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³      01  ³                          ³                                 ³±±
±±³      02  ³ Flavio Luiz Vicco        ³ 09/02/2006                      ³±±
±±³      03  ³                          ³                                 ³±±
±±³      04  ³                          ³                                 ³±±
±±³      05  ³ Nereu Humberto Junior    ³ 11/05/2006 - BOPS 00000098480   ³±±
±±³      06  ³ Nereu Humberto Junior    ³ 11/05/2006 - BOPS 00000098480   ³±±
±±³      07  ³ Flavio Luiz Vicco        ³ 24/02/2006 - BOPS 00000093979   ³±±
±±³      08  ³                          ³                                 ³±±
±±³      09  ³ Flavio Luiz Vicco        ³ 24/02/2006 - BOPS 00000093979   ³±±
±±³      10  ³ Flavio Luiz Vicco        ³ 09/02/2006                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function MATR470R3()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
LOCAL WnRel
LOCAL Tamanho  := "G"
LOCAL titulo   := STR0001	//"Registro de Controle de Producao e Estoque"
LOCAL cDesc1   := STR0002	//"Este programa emitira' o Registro de Controle de Producao"
LOCAL cDesc2   := STR0003	//"e Estoque dos produtos Selecionados,Ordenados por Dia."
LOCAL cDesc3   := STR0004	//"Este relatorio nao lista a Mao de Obra. NOTA: Os Valores Totais serao impressos conforme o Modelo Legal."

LOCAL aOrd     := {STR0005,STR0006,STR0007,STR0008}			//" Por Codigo         "###" Por Tipo           "###" Por Descricao     "###" Por Grupo        "
LOCAL nomeprog := "SM3C350"
LOCAL cString  := "SB1"
LOCAL nTipo    := 0
LOCAL lEnd	   := .F.
LOCAL aPerg    := {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizada na selecao de filiais                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
LOCAL aFilsCalc:={}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis tipo Private para SIGAVEI, SIGAPEC e SIGAOFI       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//THIAGO RETIRAR
PRIVATE lVEIC  := .F. //Upper(GetMV("MV_VEICULO"))=="S"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas no relatorio                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
PRIVATE aReturn  := { STR0009, 1,STR0010, 2, 2, 1, "",1 }			//"Zebrado"###"Administracao"
PRIVATE aLinha   := { }
PRIVATE nLastKey := 0
PRIVATE cPerg    := "M3C350"
PRIVATE nPaginas := 0
PRIVATE bBloco   := { |nV,nX| Trim(nV)+IIf(Valtype(nX)='C',"",Str(nX,1)) }
PRIVATE aDriver  := {} //ReadDriver()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se utiliza custo unificado por empresa              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
PRIVATE lCusUnif := .F.//IIf(FindFunction("A330CusFil"),A330CusFil(),GetMV("MV_CUSFIL",.F.)) // Identifica qdo utiliza custo por empresa

PRIVATE aFilInfo := FWFilManut(cFilAnt)

aAdd(aPerg,{cPerg,"01",STR0042,STR0042,STR0042,"mv_ch1","C",15,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","SB1"})
aAdd(aPerg,{cPerg,"02",STR0043,STR0043,STR0043,"mv_ch2","C",15,0,0,"G","","mv_par02","","","","ZZZZZZZZZZZZZZZ","","","","","","","","","","","","","","","","","","","","","SB1"})
aAdd(aPerg,{cPerg,"03",STR0044,STR0044,STR0044,"mv_ch3","C",1,0,0,"G","","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","",""})
aAdd(aPerg,{cPerg,"04",STR0045,STR0045,STR0045,"mv_ch4","C",1,0,0,"G","","mv_par04","","","","Z","","","","","","","","","","","","","","","","","","","","",""})
aAdd(aPerg,{cPerg,"05",STR0046,STR0046,STR0046,"mv_ch5","D",8,0,0,"G","","mv_par05","","","","'01/01/02'","","","","","","","","","","","","","","","","","","","","",""})
aAdd(aPerg,{cPerg,"06",STR0047,STR0047,STR0047,"mv_ch6","D",8,0,0,"G","","mv_par06","","","","'31/12/05'","","","","","","","","","","","","","","","","","","","","",""})
aAdd(aPerg,{cPerg,"07",STR0048,STR0048,STR0048,"mv_ch7","N",1,0,1,"C","","mv_par07","Sim","Si","Yes","","","Nao","No","No","","","","","","","","","","","","","","","","",""})
aAdd(aPerg,{cPerg,"08",STR0049,STR0049,STR0048,"mv_ch8","C",2,0,0,"G","","mv_par08","","","","01","","","","","","","","","","","","","","","","","","","","",""})
aAdd(aPerg,{cPerg,"09",STR0050,STR0050,STR0050,"mv_ch9","C",2,0,0,"G","","mv_par09","","","","01","","","","","","","","","","","","","","","","","","","","",""})
aAdd(aPerg,{cPerg,"10",STR0051,STR0051,STR0051,"mv_ch10","N",1,0,0,"C","","mv_par10","Doc","Doc","Doc","","","Sequencia","Secuencia","Sequence","","","","","","","","","","","","","","","","",""}) 
aAdd(aPerg,{cPerg,"11",STR0052,STR0052,STR0052,"mv_cha","N",1,0,1,"C","","mv_par11","1a Moeda","1a Moneda","Currency 1","","","2a Moeda","2a Moneda","Currency 2","","","3a Moeda","3a Moneda","Currency 3","","","4a Moeda","4a Moneda","Currency 4","","","5a Moeda","5a Moneda","Currency 5","",""})
aAdd(aPerg,{cPerg,"12",STR0053,STR0053,STR0053,"mv_chB","N",5,0,0,"G","","mv_par12","","","","1","","","","","","","","","","","","","","","","","","","","",""})
aAdd(aPerg,{cPerg,"13",STR0054,STR0054,STR0054,"mv_chc","N",5,0,0,"G","","mv_par13","","","","500","","","","","","","","","","","","","","","","","","","","",""})
aAdd(aPerg,{cPerg,"14",STR0055,STR0055,STR0055,"mv_chd","N",1,0,1,"C","","mv_par14","Sim","Si","Yes","","","Nao","No","No","","","","","","","","","","","","","","","","",""})
aAdd(aPerg,{cPerg,"15",STR0056,STR0056,STR0056,"mv_che","C",1,0,2,"C","","mv_par15","Lista","Lista","Lista","","","Nao Lista","Nao Lista","Nao Lista","","","","","","","","","","","","","","","","",""})
aAdd(aPerg,{cPerg,"16",STR0057,STR0057,STR0057,"mv_chf","N",1,0,1,"C","","mv_par16","Converter","Convertir","Convert","","","Nao imprimir","No imprimir","Do Not Print","","","","","","","","","","","","","","","","",""})
aAdd(aPerg,{cPerg,"17",STR0058,STR0058,STR0058,"mv_chg","N",1,0,1,"C","","mv_par17","Por Feixe","Por Fajo","Per Sheaf","","","Por Mes/Feixe","Por Mes/Fajo","Per Month/Sheaf","","","","","","","","","","","","","","","","",""})
aAdd(aPerg,{cPerg,"18",STR0059,STR0059,STR0059,"mv_chh","N",1,0,1,"C","","mv_par18","Nao Soma","No Suma","Do Not Add","","","Soma","Suma","Add","","","","","","","","","","","","","","","","",""})
aAdd(aPerg,{cPerg,"19",STR0060,STR0060,STR0060,"mv_chi","N",1,0,1,"C","","mv_par19","Sim","Si","Yes","","","Nao","No","No","","","","","","","","","","","","","","","","",""})
aAdd(aPerg,{cPerg,"20",STR0061,STR0061,STR0061,"mv_chj","N",1,0,1,"C","","mv_par20","Sim","Si","Yes","","","Nao","No","No","","","","","","","","","","","","","","","","",""})

CreateSX1(aPerg)

Pergunte(cPerg,.F.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica as perguntas selecionadas                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros                                    ³
//³ mv_par01        // Do produto                                           ³
//³ mv_par02        // Ate o produto                                        ³
//³ mv_par03        // Do tipo                                              ³
//³ mv_par04        // Ate o tipo                                           ³
//³ mv_par05        // Da data                                              ³
//³ mv_par06        // Ate a data                                           ³
//³ mv_par07        // Lista produtos s/movim                               ³
//³ mv_par08        // Do Armazem                                           ³
//³ mv_par09        // Ate o Armazem                                        ³
//³ mv_par10        // (D)ocumento/(S)equencia                              ³
//³ mv_par11        // Moeda                                                ³
//³ mv_par12        // Pagina Inicial                                       ³
//³ mv_par13        // Qtd de Paginas                                       ³
//³ mv_par14        // Totaliza por Dia   Sim / Nao                         ³
//³ mv_par15        // "Prod. sem mov. c/ Saldo ?" Lista / Nao Lista        ³
//³ mv_par16        // Outras moedas                                        ³
//³ mv_par17        // Quebrar Paginas Por Feixe/Por Mes/Feixe              ³
//³ mv_par18        // Despesa nas NFs sem IPI    Nao Soma / Soma           ³
//³ mv_par19        // Reiniciar paginas                                    ³
//³ mv_par20        // Seleciona Filiais ? (Sim/Nao)   				    	³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Pergunte(cPerg,.F.)

dbSelectArea("SB1")
dbSetOrder(1)

dbSelectArea("SB2")
dbSetOrder(1)

dbSelectArea("SD1")
dbSetOrder(1)

dbSelectArea("SD2")
dbSetOrder(1)

dbSelectArea("SD3")
dbSetOrder(1)

dbSelectArea("SF4")
dbSetOrder(1)

dbSelectArea("SF1")
dbSetOrder(1)

dbSelectArea("SF2")
dbSetOrder(1)

If FindFunction("TRepInUse") .And. TRepInUse()
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Interface de impressão                                                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oReport:= ReportDef(cPerg)
	oReport:PrintDialog()
Else
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Envia controle para a funcao SETPRINT                        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	wnrel    :="SM3C350"
	
	SetPrint("SM3C350",titulo,"M3C350",220,.F.,.T.)
	
	If nLastKey = 27
		dbClearFilter()
		Return
	Endif
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ MatFilCalc - Funcao utilizada para selecao de filiais        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aFilsCalc:= MatFilCalc( mv_par20 == 1 ) 
	
	If Empty(aFilsCalc)
		dbClearFilter()
		Return
	Endif
	
	SetDefault()
	If nLastKey = 27
		dbClearFilter()
		Return
	Endif
	
	RptStatus( { |lEnd| R947Imp( @lEnd, wnRel, cString, Titulo, .F., Nil, Nil, aFilsCalc ) }, titulo )  // Chamada do Relatorio
	
	EndPrint()
EndIf

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ReportDef ºAutor  ³Guilherme Spadaccia º Data ³  06/08/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Definição do objeto do relatório personalizável e das      º±±
±±º          ³ seções que serão utilizadas                                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ReportDef(cPerg)
Local oReport

oReport:= TReport():New("SM3C350",STR0039,cPerg, {|oReport| ReportPrint(oReport)},STR0039,,,,,.F.)//"Reg. Kardex Mod. 3"
oReport:SetTotalInLine(.F.)
oReport:SetLandscape()    
oReport:HideParamPage() 
oReport:HideHeader() 
oReport:HideFooter()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Reg. Kardex Mod. 3                                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oSection1:= TRSection():New(oReport,STR0039,{""},,,,,,.F.)//"Reg. Kardex Mod. 3"
oSection1 :SetTotalInLine(.F.)
oSection1 :SetReadOnly()  // Desabilita a edicao das celulas permitindo filtro

Return oReport

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ReportPrintºAutor  ³Guilherme Spadaccia º Data ³  18/07/12  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³Descrição ³Imprime o relatório definido pelo usuario de acordo com as  ³±±
±±³          ³seções/células criadas na função ReportDef definida acima.  ³±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ReportPrint(oReport)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ MatFilCalc - Funcao utilizada para selecao de filiais        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aFilsCalc:= MatFilCalc( mv_par20 == 1 )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Impressao do relatorio                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !Empty(aFilsCalc)   
	If oReport:nDevice != 5
		R947Imp(,,,,.T.,nil,oReport,aFilsCalc)  
	Else
		Help(2,"HTML",STR0040,STR0041)
	EndIf
EndIf


Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ R947Imp  ³ Autor ³ Gilson do Nascimento  ³ Data ³ 16.09.93 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MATR470                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function R947Imp( lEnd, WnRel, cString, Titulo, lGraph, nOrdem, oReport, aFilsCalc )

Local cProdAnt  := ''
Local cLocalAnt := ''
Local cDia      := ''
Local cPer      := ''
Local cProd     := ''
Local cRetPE    := ''
Local cTRBSeek  := ''

Local lFirst1     := .T.
Local lInverteMov := .F.
Local lPriApropri := .T.

Local nRec1     := 0
Local nSavRec   := 0
Local nD1Qt     := 0
Local nD2Qt     := 0
Local nD3Qt     := 0
Local i         := 0
Local nImpInc   := 0
Local nSalEst   := 0
Local nPos      := 0
Local nY	    := 0

Local aImpostos := {}
Local aSalEst   := {}
Local aCampos   := {}
Local aSalAlmo  := {}
Local aInfocabec:= {}
Local aSalAtu   := {}

Local cPicD1Qt  := FieldDic("D1_QUANT",SD_FPICTURE,"SD1")
Local lEntrSai  := .F.//ExistBlock("MTR470ES")
Local cTRBSD1   := CriaTrab(,.F.)
Local cTRBSD2   := Subs(cTrbSD1,1,7)+"A"
Local cTRBSD3   := Subs(cTrbSD1,1,7)+"B"
Local cLocProc	:= "" //SuperGetMv("MV_LOCPROC")
Local nTamSX1   := 6//Len(SX1->X1_GRUPO)

Local dDataIni,dDataFim,dCntData

// Indica se esta listando relatorio TAMBEM do almox. de processo
Local lLocProc :=  cLocProc >= mv_par08 .And. cLocProc <= mv_par09

// Indica se armazem e' armazem de terceiros
Local cLocTerc := "" //SuperGetMv("MV_ALMTERC",.F.,"")

// Indica quais as TES serão utilizadas para o tipo de documento 3
Local cTipoDoc := "" //SuperGetMv("MV_TIPODOC",.F.,"")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis tipo Local para SIGAVEI, SIGAPEC e SIGAOFI         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local cPerg    := "M3C350"
Local cArq1    := ""
Local cInd1    := ""
Local cNewLocal:= ""
Local nInd1    := 0
Local nOrd     := 0    
Local lT	   := .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para Tratamento da impressao por Filiais³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local nForFilial :=0
Local cFilBack   :=cFilAnt
Local lImp  	 := .T.//GetNewPar("MV_IMPCABE",.F.)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se utiliza custo unificado por empresa              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
PRIVATE lCusUnif := .F.//IIf(FindFunction("A330CusFil"),A330CusFil(),GetMV("MV_CUSFIL",.F.)) // Identifica qdo utiliza custo por empresa

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis tipo PRIVATE para SIGAVEI, SIGAPEC e SIGAOFI       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
PRIVATE lVEIC    := .F. //Upper(GeTMV("MV_VEICULO"))=="S"
PRIVATE cCODITE  := ''
PRIVATE bBloco   := { |nV,nX| Trim(nV)+IIf(Valtype(nX)='C',"",Str(nX,1)) }
PRIVATE aDriver  := {}//ReadDriver()

DEFAULT lGraph   := .F.

mv_par08 := Upper(mv_par08)
mv_par09 := Upper(mv_par09)
mv_par08 := If(Trim(mv_par08)=="","01",mv_par08)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se utiliza custo unificado por empresa              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
lCusUnif := lCusUnif .And. mv_par08 == "**"
mv_par09 := If(lCusUnif,"**",mv_par09)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis tipo DEFINE para SIGAVEI, SIGAPEC e SIGAOFI        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lVEIC
	#IFDEF STR0018
		#UNDEF STR0018
		#IFDEF SPANISH
			#DEFINE STR0018 "| PRODUC.: ###########################################################################  UM: ##  CLASIFICACION FISCAL: ###############  DEPOSITO:  ## |                                                   |"
		#ELSE
			#IFDEF ENGLISH
				#DEFINE STR0018 "| PRODUCT: ###########################################################################  UM: ##  FISCAL CLASSIFICAT.:  ###############  WAREHOUSE: ## |                                                   |"
			#ELSE
				#DEFINE STR0018 "| PRODUTO: ###########################################################################  UM: ##  CLASSIFICACAO FISCAL: ###############  ARMAZEM:   ## |                                                   |"
			#ENDIF
		#ENDIF
	#ENDIF
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Lay-Out de Impressao do Relatorio                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
PRIVATE aL    :=Array(19)
PRIVATE aDados:=Array(14)
PRIVATE cCampImp

aL[01]:=		  "+--------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------+"
	If lImp
		aL[02]:=STR0038 //"|                                                  REGISTRO DE CONTROLE DA PRODUCAO E DO ESTOQUE  - P3                                               |     (*)  CODIGO DE ENTRADAS E SAIDAS              |"
    Else
aL[02]:=STR0011	//"|                                                  REGISTRO DE CONTROLE DA PRODUCAO E DO ESTOQUE                                                     |          CODIGO DE ENTRADAS E SAIDAS              |"
    Endif
aL[03]:=		  "|                                                                                                                                                    |---------------------------------------------------|"
aL[04]:=STR0034	//"| FIRMA: #############################################     FILIAL: ###############                                                                   |                                                   |"
aL[05]:=STR0013	//"|                                                                                                                                                    | 1 - NO PROPRIO ESTABELECIMENTO                    |"
aL[06]:=STR0014	//"| INSCR.ESTADUAL: ################           C.G.C.(M.F.): ############                                                                              |                                                   |"
aL[07]:=STR0015	//"|                                                                                                                                                    | 2 - EM OUTRO ESTABELECIMENTO                      |"
aL[08]:=STR0016	//"| FOLHA: ####              MES OU PERIODO/ANO: ########                                                                                              |                                                   |"
aL[09]:=STR0017	//"|                                                                                                                                                    | 3 - DIVERSAS                                      |"
aL[10]:=STR0018	//"| PRODUTO: ###############################################                      UM: ## CLASSIFICACAO FISCAL: ############### ALMOXARIFADO: ##        |                                                   |"
aL[11]:=		  "|                                                                                                                                                    |                                                   |"
aL[12]:=		  "|--------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|"
aL[13]:=STR0019	//"|               DOCUMENTO               |            LANCAMENTO             |                         ENTRADAS E SAIDAS                              |                      |                            |"
aL[14]:=		  "|---------------------------------------|-----------------------------------|------------------------------------------------------------------------|                      |                            |"
aL[15]:=STR0020	//"|ESPECIE|SERIE|              |          |     |         CODIFICACAO         |   |   |                      |                    |                    |        ESTOQUE       |         OBSERVACOES        |"
aL[16]:=STR0021	//"|       |SUB- |              |          |     |-----------------------------|E/S|COD|                      |                    |                    |                      |                            |"
If ( cPaisLoc=="BRA" )
	aL[17]:=STR0022//"|       |SERIE|    NUMERO    |   DATA   | DIA |       CONTABIL       |FISCAL|   |(*)|      QUANTIDADE      |       VALOR        |        IPI         |                      |                            |"
	aL[18]:=			  "|=======+=====+==============+==========|=====+======================+======|===+===+======================+====================+====================|======================|============================|"
	aL[19]:=			  "| ##### | ### | ############ |##########|  ## | ###############      | #### |###| # | #################### | ################## | ################## | #################### | ########################## |"
Else
	aL[17]:=STR0028//"|       |SERIE|    NUMERO    |   DATA   | DIA |       CONTABIL              |   |(*)|      QUANTIDADE      |       VALOR        |      IMPUESTOS     |                      |                            |"
	aL[18]:=			  "|=======+=====+==============+==========|=====+=============================|===+===+======================+====================+====================|======================|============================|"
	aL[19]:=			  "| ##### | ### | ############ |##########|  ## | ###############        #### |###| # |   ################   | ################## | ################## |   ################   | ########################## |"
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para Impressao do Cabecalho e Rodape    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
li       := 80
dDataIni := mv_par05
dDataFim := mv_par06
nPaginas := IIf(mv_par12<1,1,mv_par12)
nQuebra	 := IIf(mv_par13<=2,500,mv_par13)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa o codigo de caracter Normal da impressora ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nTipo  := 18

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria array para gerar arquivo de trabalho            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AADD(aCampos,{ "PERIODO"	,"C",06,0 } )
AADD(aCampos,{ "PRODUTO"	,"C",15,0 } )
AADD(aCampos,{ "ESPECIE"	,"C",05,0 } )
AADD(aCampos,{ "SERIE"		,"C",03,0 } )
AADD(aCampos,{ "NUMERO"		,"C",12,0 } )
AADD(aCampos,{ "EMISSAO"	,"D",08,0 } )
AADD(aCampos,{ "DTDIGIT"	,"D",08,0 } )
AADD(aCampos,{ "DIA"		,"C",02,0 } )
AADD(aCampos,{ "CC"			,"C",15,0 } )
AADD(aCampos,{ "CF"			,"C",04,0 } )
AADD(aCampos,{ "ES"			,"C",03,0 } )
AADD(aCampos,{ "COD"		,"C",01,0 } )
AADD(aCampos,{ "QTDE"		,"N",16,TamSX3("D1_QUANT")[2] } )
AADD(aCampos,{ "VALOR"		,"N",16,2 } )
AADD(aCampos,{ "IPI"		,"N",16,2 } )
AADD(aCampos,{ "ESTOQUE"	,"N",16,TamSX3("D1_QUANT")[2] } )
AADD(aCampos,{ "DESCRICAO"	,"C",30,0 } )
AADD(aCampos,{ "UM"			,"C",02,0 } )
AADD(aCampos,{ "POSIPI"		,"C",10,0 } )
AADD(aCampos,{ "FLAG"		,"C",01,0 } )
AADD(aCampos,{ "TIPO"		,"C",02,0 } )
AADD(aCampos,{ "GRUPO"		,"C",04,0 } )
AADD(aCampos,{ "LOCAL"		,"C",02,0 } )
AADD(aCampos,{ "NUMSEQ"		,"C",06,0 } )
AADD(aCampos,{ "LOTE"		,"C",TamSX3("D1_LOTE")[1],0 } )

For nForFilial := 1 To Len(aFilsCalc)
	
	If aFilsCalc[nForFilial,1]
		
		// Altera filial corrente
		cFilAnt := aFilsCalc[nForFilial,2]

		If !lGraph
			nOrd := aReturn[8]
		Else
			nOrd := 1
		EndIf

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Cria arquivo de trabalho                                        ³
		//³ O indice devera ser sempre pela DTDIGIT conforme IOB - 25/02/02 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If !lVEIC
			If nOrd == 1
				//Por Codigo
				cIndice1  := "PERIODO+PRODUTO+FLAG+DTOS(DTDIGIT)"
				cTRBSeek  := "SB1->B1_CODPROD"
			ElseIf nOrd == 2
				//Por Tipo
				cIndice1  := "PERIODO+TIPO+PRODUTO+FLAG+DTOS(DTDIGIT)"
				cTRBSeek  := "SB1->B1_TIPO"
			ElseIf nOrd == 3
				//Por Descricao
				cIndice1  := "PERIODO+DESCRICAO+PRODUTO+FLAG+DTOS(DTDIGIT)"
				cTRBSeek  := "SB1->B1_DESCRI"
			ElseIf nOrd == 4	
				//Por Grupo
				cIndice1  := "PERIODO+GRUPO+PRODUTO+FLAG+DTOS(DTDIGIT)"
				cTRBSeek  := "SB1->B1_CODGRP"
			EndIf
		Else
			AADD(aCampos,{ "CODITE"		,"C",TamSX3("B1_CODITE")[1],0 } )
			If nOrd == 1
				//Por Codigo
				cIndice1  := "PERIODO+CODITE+FLAG+DTOS(DTDIGIT)"
				cTRBSeek  := "SB1->B1_CODITE"
			ElseIf nOrd == 2
				//Por Tipo
				cIndice1  := "PERIODO+TIPO+CODITE+FLAG+DTOS(DTDIGIT)"
				cTRBSeek  := "SB1->B1_TIPO"
			ElseIf nOrd == 3
				//Por Descricao
				cIndice1  := "PERIODO+DESCRICAO+CODITE+FLAG+DTOS(DTDIGIT)"
				cTRBSeek  := "SB1->B1_DESCRI"
			ElseIf nOrd == 4
				//Por Grupo
				cIndice1  := "PERIODO+GRUPO+CODITE+FLAG+DTOS(DTDIGIT)"
				cTRBSeek  := "SB1->B1_CODGRP"
			EndIf
		EndIf
		If !lCusUnif
			cIndice1 := "LOCAL+"+cIndice1
		EndIf

		cArqTrab1 := CriaTrab(aCampos)
		USE &cArqTrab1 ALIAS TRB NEW
		IndRegua("TRB",Left(cArqTrab1,7)+"I",cIndice1,,,STR0012)	//"Selecionando Registros..."
		#IFNDEF TOP
			dbClearIndex()
			dbSetIndex(Left(cArqTrab1,7)+"I"+OrdBagExt())
		#ENDIF

		//--> TRB : Processar sempre com ordem 1 (Por Produto)
		dbSetOrder(1)
		dbGoTop()
		//------------------------- Pega a data inicial ideal no SD1
		dbSelectArea("SD1")
		nSavRec  := recno()
		dbSetOrder(8)
		dbSeek( xFilial("SD1") + DTOS(mv_par05), .T. )
		If Day(D1_DTDIGIT) > 0
			dDataIni := D1_DTDIGIT
		EndIf
		//------------------------- Pega a data final ideal no SD1
		dbSeek( xFilial("SD1") + DTOS(mv_par06) + "zzzz", .T. )
		If !BOF()
			dbSkip(-1)
		Endif
		If Day(D1_DTDIGIT) > 0 .and. D1_DTDIGIT <= mv_par06
			dDataFim := D1_DTDIGIT
		EndIf
		GoTo nSavRec
		//------------------------- Pega a data inicial ideal no SD2
		dbSelectArea("SD2")
		nSavRec := recno()
		dbSetOrder(8)
		dbSeek( xFilial("SD2") + DTOS(mv_par05), .T. )
		If !EOF() .And. D2_EMISSAO < dDataIni
			If Day(D2_EMISSAO) > 0
				dDataIni := D2_EMISSAO
			EndIf
		Endif
		//------------------------- Pega a data final ideal no SD2
		dbSeek( xFilial("SD2") + DTOS(mv_par06)+"zzzz", .T. )
		If !BOF()
			dbSkip(-1)
		EndIf
		If D2_EMISSAO > dDataFim .and. D2_EMISSAO <= mv_par06
			dDataFim := D2_EMISSAO
		EndIf
		GoTo nSavRec
		//------------------------- Pega a data inicial ideal no SD3
		dbSelectArea("SD3")
		nSavRec := recno()
		dbSetOrder(2)
		dbSeek( xFilial("SD3") + DTOS(mv_par05), .T. )
		If !EOF() .And. D3_EMISSAO < dDataIni
			If Day(D3_EMISSAO) > 0
				dDataIni := D3_EMISSAO
			EndIf
		EndIf
		//------------------------- Pega a data final ideal no SD3
		dbSeek( xFilial("SD3") + DTOS(mv_par06)+"zzzz", .T. )
		If !BOF()
			dbSkip(-1)
		EndIf
		If D3_EMISSAO > dDataFim .and. D3_EMISSAO <= mv_par06
			dDataFim := D3_EMISSAO
		EndIf
		GoTo nSavRec
		//-------------------------------------------------------------

		dbSelectArea("SB2")
		dbSetOrder(1)

		If lCusUnif
			cIndice:="D1_FILIAL+D1_CODPROD+DTOS(D1_DTDIGIT)"
			dbSelectArea("SD1")
			INDREGUA("SD1",cTrbSD1,cIndice,,,STR0019)	//"Selecionando Registros"
			nInd := RetIndex("SD1")
			#IFNDEF TOP
				dbSetIndex(cTrbSD1+OrdBagExt())
			#ENDIF
			dbSetOrder(nInd+1)
		
			cIndice:="D2_FILIAL+D2_CODPROD+DTOS(D2_EMISSAO)"
			dbSelectArea("SD2")
			INDREGUA("SD2",cTrbSD2,cIndice,,,STR0019)	//"Selecionando Registros"
			nInd := RetIndex("SD2")
			#IFNDEF TOP
				dbSetIndex(cTrbSD2+OrdBagExt())
			#ENDIF
			dbSetOrder(nInd+1)
		
			cIndice:="D3_FILIAL+D3_CODPROD+DTOS(D3_EMISSAO)"
			dbSelectArea("SD3")
			INDREGUA("SD3",cTrbSD3,cIndice,,,STR0019)	//"Selecionando Registros"
			nInd := RetIndex("SD3")
			#IFNDEF TOP
				dbSetIndex(cTrbSD3+OrdBagExt())
			#ENDIF
			dbSetOrder(nInd+1)
		EndIf

		If lLocProc .And. !lCusUnif
			cIndice:="D3_FILIAL+D3_CODPROD+DTOS(D3_EMISSAO)+D3_LOCAL"
			dbSelectArea("SD3")
			INDREGUA("SD3",cTrbSD3,cIndice,,,STR0019)	//"Selecionando Registros"
			nInd := RetIndex("SD3")
			#IFNDEF TOP
				dbSetIndex(cTrbSD3+OrdBagExt())
			#ENDIF
			dbSetOrder(nInd+1)
		Endif

		dbSelectArea("SB1")
		If !lVEIC
			dbSetOrder(nOrd)
		Else
			If nOrd == 4 // Por Grupo
				dbSetOrder(7) // B1_FILIAL+B1_CODGRP+B1_CODITE
			ElseIf nOrd == 3  // Por Descricao
				dbSetOrder(nOrd)
			Else
				// Por Codigo         "###" Por Tipo
				cArq1 := CriaTrab(,.f.)
				If nOrd == 2
					// Por Tipo
					cInd1 := "B1_FILIAL+B1_TIPO+B1_CODPRODITE"
				Else
					// Por Codigo
					cInd1 := "B1_FILIAL+B1_CODPRODITE"
				EndIf
				INDREGUA("SB1",cArq1,cInd1,,,STR0019)	//"Selecionando Registros"
				nInd1 := RetIndex("SB1")
				#IFNDEF TOP
					dbSetIndex(cArq1+OrdBagExt())
				#ENDIF
				dbSetOrder(nInd1+1)
			EndIf
		EndIf

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Impressao de Termo / Livro                                   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		/*
		Do Case
			Case mv_par15==1 ; lImpLivro:=.T. ; lImpTermos:=.F.
			Case mv_par15==2 ; lImpLivro:=.T. ; lImpTermos:=.T.
			Case mv_par15==3 ; lImpLivro:=.F. ; lImpTermos:=.T.
		EndCase
        */
        lImpLivro:=.T.
        lImpTermos:=.F.
        
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Atualiza com o valor do primeiro Local						 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cNewLocal := mv_par08

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Processa por Armazem 										 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		Do While cNewLocal >= mv_par08 .And. cNewLocal <= mv_par09
		
			If !lGraph
				If lEnd
					@PROW()+1,001 PSAY STR0023	//"CANCELADO PELO OPERADOR"
					Exit
				EndIf
			EndIf
		
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Nao processar produtos sem movimentacao                      ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			/* ver daniel
			If !lCusUnif
				SB2->(dbSetOrder(2))
				If !SB2->(dbSeek(xFilial("SB2")+cNewLocal))
					cNewLocal := Soma1(cNewLocal,2)
					Loop
				EndIf
			EndIf
			*/
			//Posiciona produto
			If nOrd == 1
				SB1->( dbseek( xFilial("SB1") + mv_par01, .T. ) )
			Else
				SB1->( dbSeek( xFilial("SB1"), .T. ) )
			EndIf
		
			aSalAtu:= {}
			nTamReg:=LastRec()
			nTamReg:=IIf(nTamReg>0,nTamReg,1)
			If !lGraph
				SetRegua(nTamReg)
			Endif	

			While !Eof() .And. B1_FILIAL = xFilial("SB1") .And. lImpLivro
				If !lGraph
					IncRegua()
				EndIf	
				SysRefresh()
				If !lGraph
					If lEnd
						@PROW()+1,001 PSAY STR0023	//"CANCELADO PELO OPERADOR"
						Exit
					EndIf
				EndIf
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Nao processar produtos sem movimentacao na tabela SB2        ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If lCusUnif
					SB2->(dbSetOrder(1))
					If !SB2->(dbSeek(xFilial("SB2")+SB1->B1_CODPROD))
						dbSkip()
						Loop
					EndIf
				Else
					SB2->(dbSetOrder(1))
					If !SB2->(dbSeek(xFilial("SB2")+SB1->B1_CODPROD+cNewLocal))
						dbSkip()
						Loop
					EndIf
				EndIf
	
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Filtra pelo intervalo do tipos e Mao de Obra   ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				dbSelectArea("SB1")
				lT := .F.
				If ! lVEIC
					If nOrd == 1 .And. B1_CODPROD > mv_par02
						Exit
					EndIf
					If ( B1_TIPO < mv_par03 .Or. B1_TIPO > mv_par04 ) .Or. ;
						B1_CODPROD > mv_par02 .Or. ;
						B1_CODPROD < mv_par01
						lT := .T.
					EndIf
				Else
					If nOrd == 1 .And. B1_CODPRODITE > mv_par02
						Exit
					EndIf
		
					If ( B1_TIPO < mv_par03 .Or. B1_TIPO > mv_par04 ) .Or. ;
						B1_CODPRODITE > mv_par02 .Or. ;
						B1_CODPRODITE < mv_par01
						lT := .T.
					EndIf
				EndIf
				If lT
					dbSkip()
					Loop
				EndIf
				If lCusUnif
					dbSelectArea("SB2")
					dbSetOrder(1)
					If dbSeek(xFilial("SB2") + SB1->B1_CODPROD)
						aSalAtu:={}
						While !SB2->(Eof()) .And. (B2_FILIAL + B2_COD == xFilial("SB2") + SB1->B1_CODPROD)
							aSalAlmo:= SMCalEst(SB1->B1_CODPROD,SB2->B2_LOCAL,mv_par05,SB2->B2_LOTE)	
							If Len(aSalAtu) == 0
								aSalAtu:=ACLONE(aSalAlmo)
							Else
								For ny:=1 to Len(aSalAtu)
									aSalAtu[ny] += aSalAlmo[ny]
								Next ny
							EndIf
							dbSkip()
						End
					Else
						aSalAtu := SMCalEst(SB1->B1_CODPROD,mv_par08,mv_par05,NIL)
					EndIf
				Else
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Analisa se o Produto/Armazem possui saldo, caso ³
					//| nao possua nao chama novamente a CalcEst.       |
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					dbSelectArea("SB2")
					dbSetOrder(1)
					If dbSeek(xFilial("SB2") + SB1->B1_CODPROD + cNewLocal)
						While SB2->(!Eof()) .And. SB1->B1_CODPROD == SB2->B2_CODPROD .And. SB2->B2_LOCAL == cNewLocal .And. xFilial("SB2") == SB2->B2_FILIAL
							aSalAtu := SMCalEst(SB1->B1_CODPROD,cNewLocal,mv_par05,SB2->B2_LOTE)
							
							SB2->(dbSkip())
						EndDo
					Else
						aSalAtu := {0,0,0,0,0,0,0}
					EndIf
				EndIf
				aSalAtu[1] 	:= aSalAtu[1]
				cProdAnt 	:= SB1->B1_CODPROD
				cLocalAnt 	:= cNewLocal
				dCntData  	:= dDataIni
				nRec1		:= 0
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Posiciona Arq. de Movimentacoes.   ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				dbSelectArea("SD1")
				If !lCusUnif
					dbSetOrder(3)
				EndIf
				dbSeek(xFilial("SD1") +SB1->B1_CODPROD+If(lCusUnif,dtos(mv_par05),cNewLocal+dtos(mv_par05)),.t.)
				dbSelectArea("SD2")
				If !lCusUnif
					dbSetOrder(3)
				EndIf
				dbSeek(xFilial("SD2") +SB1->B1_CODPROD+If(lCusUnif,dtos(mv_par05),cNewLocal+dtos(mv_par05)),.t.)
				dbSelectArea("SD3")
				If !lCusUnif .And. !lLocProc
					dbSetOrder(6)
				EndIf
				dbSeek(xFilial("SD3") +SB1->B1_CODPROD+If(lCusUnif .Or. lLocProc,dtos(mv_par05),cNewLocal+dtos(mv_par05)),.t.)
				dbSelectArea("SF1")
				dbSetOrder(1)
				dbSelectArea("SF2")
				dbSetOrder(1)

				While dCntData <= dDataFim
		
					cPer := STR(Year(dCntData),4)+STR(Month(dCntData),2)
		
					dbSelectArea("SD1")
					While !Eof() .And. D1_DTDIGIT == dCntData .And. D1_CODPROD == cProdAnt .And. If(lCusUnif,.T.,D1_LOCAL == cLocalAnt)
						#IFDEF SHELL
							If SD1->D1_CANCEL == "S"
								dbSkip()
								Loop
							End
						#ENDIF
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Despreza Notas Fiscais Lancadas Pelo Modulo do Livro Fiscal  ³
						//³ e de complemento de ICMS.                                    ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						If (D1_TIPO=="6")
							dbSkip()
							Loop
						EndIf
						nD1Qt := SD1->D1_QUANT
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Verifica se o TES atualiza estoque  ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						dbSelectArea("SF4")
						dbSeek(xFilial("SF4") + SD1->D1_TES)
						dbSelectArea("SD1")
						If SF4->F4_ESTOQUE # "1"
							dbSkip()
							Loop
						EndIf

						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Verifica Moeda                                               ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						SF1->(dbseek(xFilial("SF1") +SD1->D1_DOC+SD1->D1_SERIE+SD1->D1_PESSOA)) //posiciona o cabecalho da nota
						If mv_par16==2  //nao imprimir notas com moeda diferente da escolhida
							If If(SF1->F1_MOEDA==0,1,SF1->F1_MOEDA)!=mv_par11
								dbskip()
								Loop
							EndIf
						EndIf
		                
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿ 
						//³ Verifica se nota é cancelada                                 ³ 
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		                 
						If SF1->F1_STATUS=="2"//nao imprimir notas cancelada
							dbskip()
							Loop
						EndIf
		
						lT := .F.
						If !lVEIC
							If TRB->(dbSeek(If(lCusUnif,"",cNewLocal) + cPer + &(cTRBSeek) + If(nOrd <> 1, &("SB1->B1_CODPROD"), "") + 'S'))
								lT := .T.
							EndIf
						Else
							If TRB->(dbSeek(If(lCusUnif,"",cNewLocal) + cPer + &(cTRBSeek) + If(nOrd <> 1, &("SB1->B1_CODPRODITE"), "") + 'S'))
								lT := .T.
							EndIf
						EndIf
						If lT
							RecLock("TRB",.F.)
							TRB->FLAG := " "
						Else	
							RecLock("TRB",.T.)
						EndIf
		
						If lVEIC
							TRB->CODITE	:= SB1->B1_CODPRODITE
						EndIf

						TRB->PERIODO  := STR(Year(SD1->D1_DTDIGIT),4)+STR(Month(SD1->D1_DTDIGIT),2)
						TRB->PRODUTO  := SD1->D1_CODPROD
						TRB->DESCRICAO:= SB1->B1_DESCRI
						TRB->TIPO     := SB1->B1_TIPO
						TRB->GRUPO    := SB1->B1_CODGRP
						TRB->UM       := SB1->B1_CODUM
						TRB->POSIPI   := SB1->B1_CLFISC
						If SF1->(dbSeek(xFilial("SF1") +SD1->D1_DOC+SD1->D1_SERIE+SD1->D1_PESSOA))
							TRB->ESPECIE := SF1->F1_ESPECIE
						Else
							TRB->ESPECIE := "  "
						EndIf
						TRB->SERIE  := SD1->D1_SERIE
						TRB->NUMERO := SD1->D1_DOC
						TRB->NUMSEQ := SD1->D1_NUMSEQ
						TRB->EMISSAO:= SD1->D1_EMISSAO
						TRB->DTDIGIT:= SD1->D1_DTDIGIT
						TRB->CC     := ""//SD1->D1_CC
						TRB->CF     := IIf(cPaisLoc=="BRA",SD1->D1_CFOP," ")
						TRB->ES     := " E "    
						If lCusUnif						
							TRB->COD    := If(SD1->D1_LOCAL $ cLocTerc,"2",IIf(SD1->D1_TES $ cTipoDoc,"3","1"))
						Else
							TRB->COD    := If(cNewLocal $ cLocTerc,"2",IIf(SD1->D1_TES $ cTipoDoc,"3","1"))
						EndIf						
						TRB->LOCAL  := SD1->D1_LOCAL
						TRB->LOTE	:= SD1->D1_LOTE
						TRB->QTDE   := nD1QT
						If cPaisLoc <> "BRA"
							TRB->VALOR := xMoeda(If(SD1->D1_BASEIPI>0,SD1->D1_BASEIPI,SD1->D1_TOTAL+If(mv_par18==1,0,SD1->D1_DESPESA)),1,MV_PAR11,SD1->D1_EMISSAO,SF1->F1_TXMOEDA)
						Else
							TRB->VALOR := If(SD1->D1_BASEIPI>0,SD1->D1_BASEIPI,SD1->D1_TOTAL+If(mv_par18==1,0,SD1->D1_DESPESA))
						EndIf
						If ( cPaisLoc=="BRA" )
							TRB->IPI := If(SF4->F4_CREDIPI=='1',SD1->D1_VALIPI,0)
						Else
							nImpInc :=0
							aImpostos:=TesImpInf(SD1->D1_TES)
							For nY:=1 to Len(aImpostos)
								cCampImp:="SD1->"+(aImpostos[nY][2])
								If ( aImpostos[nY][3]=="1" )
									nImpInc += xMoeda(&cCampImp,1,MV_PAR11,SD1->D1_EMISSAO,,SF1->F1_TXMOEDA)
								EndIf
							Next
							TRB->IPI := nImpInc
						EndIf
						aSalAtu[2] += &(Eval(bBloco,"SD1->D1_CUSTO",mv_par11))
						aSalAtu[1] += nD1QT
						//aSalAtu[7] += SD1->D1_QTSEGUM
						TRB->ESTOQUE := aSalAtu[1]
						MsUnlock()
						nRec1++
						dbSelectArea("SD1")
						dbSkip()
					EndDo

					dbSelectArea("SD3")
					While !Eof() .And. D3_EMISSAO == dCntData .And. D3_CODPROD == cProdAnt .And. If(lCusUnif.Or.lLocProc,.T.,D3_LOCAL = cLocalAnt)
						nD3Qt := SD3->D3_QUANT
						If !D3Valido()
							dbSkip()
							Loop
						EndIf
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Quando movimento ref apropr. indireta, so considera os         ³
						//³ movimentos com destino ao almoxarifado de apropriacao indireta.³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						lInverteMov:=.F.
						If D3_LOCAL != cLocalAnt .Or. lCusUnif
							If !(Substr(D3_CF,3,1) == "3")
								If !lCusUnif
									dbSkip()
									Loop
								EndIf
							ElseIf lPriApropri
								lInverteMov:=.T.
							EndIf
						EndIf

						lT := .F.
						If !lVEIC
							If TRB->(dbSeek(If(lCusUnif,"",cNewLocal) + cPer + &(cTRBSeek) + If(nOrd <> 1, &("SB1->B1_CODPROD"), "") + 'S'))
								lT := .T.
							EndIf
						Else
							If TRB->(dbSeek(If(lCusUnif,"",cNewLocal) + cPer + &(cTRBSeek) + If(nOrd <> 1, &("SB1->B1_CODPRODITE"), "") + 'S'))
								lT := .T.
							EndIf
						EndIf
		
						If lT
							RecLock("TRB",.F.)
							TRB->FLAG := " "
						Else	
							RecLock("TRB",.T.)
						EndIf
		
						If lVEIC
							TRB->CODITE	:= SB1->B1_CODPRODITE
						EndIf

						TRB->PERIODO  := STR(Year(SD3->D3_EMISSAO),4)+STR(Month(SD3->D3_EMISSAO),2)
						TRB->PRODUTO  := SD3->D3_CODPROD
						TRB->DESCRICAO:= SB1->B1_DESCRI
						TRB->TIPO     := SB1->B1_TIPO
						TRB->GRUPO    := SB1->B1_CODGRP
						TRB->UM       := SB1->B1_CODUM
						TRB->POSIPI   := SB1->B1_CLFISC
						TRB->NUMERO   := SD3->D3_DOC
						TRB->NUMSEQ   := SD3->D3_NUMSEQ
						TRB->EMISSAO  := SD3->D3_EMISSAO
						TRB->DTDIGIT  := SD3->D3_EMISSAO
						TRB->CC       := ""//SD3->D3_CC
						If lInverteMov
							TRB->CF       := IIf(cPaisLoc=="BRA",allTrim(SD3->D3_CF)+"*"," ")
						Else
							TRB->CF       := IIf(cPaisLoc=="BRA",SD3->D3_CF," ")
						EndIf
						TRB->ES       := IIF( If(lInverteMov,(Val(SD3->D3_CODTM) > 500),Val(SD3->D3_CODTM) <= 500) ," E "," S ")  
						If lCusUnif						
							TRB->COD    := If(SD3->D3_LOCAL $ cLocTerc,"2","1")
							TRB->LOCAL  := SD3->D3_LOCAL
							TRB->LOTE  := SD3->D3_LOTE
						Else
							TRB->COD    := If(cNewLocal $ cLocTerc,"2","1")
							TRB->LOCAL  := cNewLocal
						EndIf									
						TRB->QTDE    := nD3QT
						TRB->VALOR   := &(Eval(bBloco,"SD3->D3_CUSTO",mv_par11))
						If lInverteMov
							If SD3->D3_CODTM > "500"
								aSalAtu[1]	+= nD3QT
								aSalAtu[2]	+= &(Eval(bBloco,"SD3->D3_CUSTO",mv_par11))
								//aSalAtu[7]	+= SD3->D3_QTSEGUM
							Else
								aSalAtu[1]	-= nD3QT
								aSalAtu[2]	-= &(Eval(bBloco,"SD3->D3_CUSTO",mv_par11))
								//aSalAtu[7]	-= SD3->D3_QTSEGUM
							EndIf
							If lCusUnif
								lPriApropri:=.F.
							EndIf
						Else
							If SD3->D3_CODTM <= "500"
								aSalAtu[1]	+= nD3QT
								aSalAtu[2]	+= &(Eval(bBloco,"SD3->D3_CUSTO",mv_par11))
								//aSalAtu[7]	+= SD3->D3_QTSEGUM
							Else
								aSalAtu[1]	-= nD3QT
								aSalAtu[2]	-= &(Eval(bBloco,"SD3->D3_CUSTO",mv_par11))
								//aSalAtu[7]	-= SD3->D3_QTSEGUM
							EndIf
							If lCusUnif
								lPriApropri:=.T.
							EndIf
						EndIf
						TRB->ESTOQUE := asalAtu[1]
						MsUnlock()
						nRec1++
						dbSelectArea("SD3")
						If !lInverteMov .Or. (lInverteMov .And. lPriApropri)
							dbSkip()
						EndIf
					EndDo

					dbSelectArea("SD2")
					While !Eof() .And. D2_EMISSAO == dCntData .And. D2_CODPROD == cProdAnt .And. If(lCusUnif,.T.,D2_LOCAL == cLocalAnt)
						#IFDEF SHELL
							If SD2->D2_CANCEL == "S"
								dbSkip()
								Loop
							End
						#ENDIF
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Despreza Notas Fiscais Lancadas Pelo Modulo do Livro Fiscal  ³
						//³ e de complementos de preco e impostos.                       ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						If !(SD2->D2_TIPO$"1|2|4")
							dbSkip()
							Loop
						EndIf
						nD2Qt := SD2->D2_QUANT
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Verifica se o TES atualiza estoque ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						dbSelectArea("SF4")
						dbSeek(xFilial("SF4") +SD2->D2_TES)
						dbSelectArea("SD2")
						If SF4->F4_ESTOQUE # "1"
							dbSkip()
							Loop
						EndIf

						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Verifica Moeda                                               ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						SF2->(dbseek(xFilial("SF2") +SD2->D2_DOC+SD2->D2_SERIE+SD2->D2_PESSOA)) //posiciona o cabecalho da nota
						If mv_par16==2  //nao imprimir notas com moeda diferente da escolhida
							If If(SF2->F2_MOEDA==0,1,SF2->F2_MOEDA)!=mv_par11
								dbskip()
								Loop
							EndIf
						EndIf
		                
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Verifica se nota é cancelada                                 ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		                 
						If SF2->F2_STATUS=="2"//nao imprimir notas cancelada
							dbskip()
							Loop
						EndIf
		
						lT := .F.
						If !lVEIC
							If TRB->(dbSeek(If(lCusUnif,"",cNewLocal) + cPer + &(cTRBSeek) + If(nOrd <> 1, &("SB1->B1_CODPROD"), "") + 'S'))
								lT := .T.
							EndIf
						Else
							If TRB->(dbSeek(If(lCusUnif,"",cNewLocal) + cPer + &(cTRBSeek) + If(nOrd <> 1, &("SB1->B1_CODPRODITE"), "") + 'S'))
								lT := .T.
							EndIf
						EndIf
		
						If lT
							RecLock("TRB",.F.)
							TRB->FLAG := " "
						Else	
							RecLock("TRB",.T.)
						EndIf

						If lVEIC
							TRB->CODITE	:= SB1->B1_CODPRODITE
						EndIf
		
						TRB->PERIODO  := STR(Year(SD2->D2_EMISSAO),4)+STR(Month(SD2->D2_EMISSAO),2)
						TRB->PRODUTO  := SD2->D2_CODPROD
						TRB->DESCRICAO:= SB1->B1_DESCRI
						TRB->TIPO     := SB1->B1_TIPO
						TRB->GRUPO    := SB1->B1_CODGRP
						TRB->UM       := SB1->B1_CODUM
						TRB->POSIPI   := SB1->B1_CLFISC
						If SF2->(dbSeek(xFilial("SF2") +SD2->D2_DOC+SD2->D2_SERIE+SD2->D2_PESSOA))
							TRB->ESPECIE := SF2->F2_ESPECIE
						Else
							TRB->ESPECIE := "  "
						EndIf
						TRB->SERIE    := SD2->D2_SERIE
						TRB->NUMERO   := SD2->D2_DOC
						TRB->NUMSEQ   := SD2->D2_NUMSEQ
						TRB->EMISSAO  := SD2->D2_EMISSAO
						TRB->DTDIGIT  := SD2->D2_EMISSAO
						TRB->CF       := IIf(cPaisLoc=="BRA",SD2->D2_CFOP," ")
						TRB->ES       := " S "
						If lCusUnif						
							TRB->COD    := If(SD2->D2_LOCAL $ cLocTerc,"2",IIf(SD2->D2_TES $ cTipoDoc,"3","1"))
						Else
							TRB->COD    := If(cNewLocal $ cLocTerc,"2",IIf(SD2->D2_TES $ cTipoDoc,"3","1"))
						EndIf						
						TRB->LOCAL  := SD2->D2_LOCAL
						TRB->LOTE  := SD2->D2_LOTE
						
						TRB->QTDE    := nD2QT
						If cPaisLoc == "BRA"
							TRB->VALOR := If(SD2->D2_BASEIPI>0,SD2->D2_BASEIPI,SD2->D2_TOTAL)
						Else
							TRB->VALOR := xMoeda(SD2->D2_TOTAL,1,MV_PAR11,SD2->D2_EMISSAO,,SF2->F2_TXMOEDA)
						EndIf
						If ( cPaisLoc=="BRA" )
							TRB->IPI := SD2->D2_VALIPI
						Else
							nImpInc  :=0
							aImpostos:=TesImpInf(SD2->D2_TES)
							For nY:=1 to Len(aImpostos)
								cCampImp:="SD2->"+(aImpostos[nY][2])
								If ( aImpostos[nY][3]=="1" )
									nImpInc += xMoeda(&cCampImp,1,MV_PAR11,SD2->D2_EMISSAO,,SF2->F2_TXMOEDA)
								EndIf
							Next
							TRB->IPI := nImpInc
						EndIf
						aSalAtu[2]	-= &(Eval(bBloco,"SD2->D2_CUSTO",mv_par11))
						aSalAtu[1]	-= nD2QT
						//aSalAtu[7]	-= SD2->D2_QTSEGUM
						TRB->ESTOQUE := aSalAtu[1]
						MsUnlock()
						nRec1++
						dbSelectArea("SD2")
						dbSkip()
					EndDo

					If nRec1 == 0
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Verifica se deve ou nao listar os produtos s/movimento ³
						//³ Caso liste o produto, grava produto com TRB->FLAG = S  ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						If mv_par07 == 1 .Or. (aSalAtu[1] > 0 .And. mv_par15 ==1)
							lT	:= .F.
							If !lVEIC
								If TRB->(dbSeek(If(lCusUnif,"",cNewLocal) + cPer + &(cTRBSeek) + If(nOrd <> 1, &("SB1->B1_CODPROD"), "") + 'S'))
									lT := .T.
								EndIf
							Else
								If TRB->(dbSeek(If(lCusUnif,"",cNewLocal) + cPer + &(cTRBSeek) + If(nOrd <> 1, &("SB1->B1_CODPRODITE"), "") + 'S'))
									lT := .T.
								EndIf
							EndIf
							If lT
								RecLock("TRB",.F.)
							Else
								RecLock("TRB",.T.)
								If lVEIC
									TRB->CODITE	:= SB1->B1_CODPRODITE
								EndIf
								TRB->PERIODO  := cPer
								TRB->PRODUTO  := SB1->B1_CODPROD
								TRB->FLAG     := 'S'
								TRB->DESCRICAO:= SB1->B1_DESCRI
								TRB->TIPO     := SB1->B1_TIPO
								TRB->GRUPO    := SB1->B1_CODGRP
								TRB->UM       := SB1->B1_CODUM
								TRB->POSIPI   := SB1->B1_CLFISC
								TRB->LOCAL	  := cNewLocal
							EndIf
							If mv_par15 == 1
								TRB->ESTOQUE  := aSalAtu[1]
							EndIf
							MsUnlock()
						EndIf
					EndIf
					dCntData++
		
					If cPer <> (STR(Year(dCntData),4)+STR(Month(dCntData),2))
						nRec1 := 0
					EndIf
				EndDo
		
				dbSelectArea("SB1")
				dbSkip()
			EndDo

			// Proximo armazem. Se custo unif. encerre laco.
			cNewLocal := if(lCusUnif,"zz",Soma1(cNewLocal,2))
		EndDo

		dbSelectArea( "TRB" )
		If !lVEIC
			If nOrd > 1
				If nOrd == 2	
					cIndice2 := "PERIODO+TIPO+PRODUTO+FLAG+DTOS(DTDIGIT)"
				ElseIf nOrd == 3	
					cIndice2 := "PERIODO+DESCRICAO+PRODUTO+FLAG+DTOS(DTDIGIT)"
				ElseIf nOrd == 4	
					cIndice2 := "PERIODO+GRUPO+PRODUTO+FLAG+DTOS(DTDIGIT)"
				EndIf
				If !lCusUnif
					cIndice2 := "LOCAL+"+cIndice2
				EndIf
				cArqTrab2 := CriaTrab(Nil,.F.)
				IndRegua("TRB",cArqTrab2,cIndice2,,,STR0012)				//"Selecionando Registros..."
				#IFNDEF TOP
					dbClearIndex()
					dbSetIndex(Left(cArqTrab1,7)+"I"+OrdBagExt())
					dbSetIndex(cArqTrab2+OrdBagExt())
				#ENDIF
			EndIf
		Else
			If nOrd > 1
				If nOrd == 2
					cIndice2 := "PERIODO+TIPO+CODITE+FLAG+DTOS(DTDIGIT)"
				ElseIf nOrd == 3
					cIndice2  := "PERIODO+DESCRICAO+CODITE+FLAG+DTOS(DTDIGIT)"
				ElseIf nOrd == 4
					cIndice2 := "PERIODO+GRUPO+CODITE+FLAG+DTOS(DTDIGIT)"
				EndIf
				If !lCusUnif
					cIndice2 := "LOCAL+"+cIndice2
				EndIf
				cArqTrab2 := CriaTrab(Nil,.F.)
				IndRegua("TRB",cArqTrab2,cIndice2,,,STR0012)				//"Selecionando Registros..."
				#IFNDEF TOP
					dbClearIndex()
					dbSetIndex(Left(cArqTrab1,7)+"I"+OrdBagExt())
					dbSetIndex(cArqTrab2+OrdBagExt())
				#ENDIF
			EndIf
		EndIf

		dbGoTop()
		If !lGraph
			SetRegua(LastRec())
		Else
			oReport:SetMeter(LastRec())
		EndIf	

		nEntDay :=nSaiDay:=nValEntDay:=nValSaiDay:=nIpiEntDay:=nIpiSaiDay:=0
		nEntPer :=nSaiPer:=nValEntPer:=nValSaiPer:=nIpiEntPer:=nIpiSaiPer:=0
		nSalEst :=0
		aSalAtu :={}

		While TRB->( !EOF() )
			dbSelectArea( "TRB" )
			If !lGraph
				IncRegua()
			Else
				oReport:IncMeter()	
			EndIf	
			SysRefresh()
			
			If !lGraph
				If lEnd
					@PROW()+1,001 PSAY STR0023	//"CANCELADO PELO OPERADOR"
					Exit
				EndIf
		    EndIf
			If li > 59
				R470Cabec( @Li, @nPaginas, , lGraph, oReport, aFilsCalc[ nForFilial, 3 ] )
			EndIf

			lImpr:= .t.
			cDia :=StrZero(Day(TRB->DTDIGIT),2)
			cProd:=TRB->PRODUTO
			cLocalAnt := TRB->LOCAL
			If lVEIC
				cCODITE	:=TRB->CODITE
			EndIf	
			cPer :=TRB->PERIODO
			If !lVEIC
				aInfoCabec:=	{	TRB->PRODUTO+" - "+SUBS(TRB->DESCRICAO,1,30),;
								 	TRB->UM,;
									TRB->POSIPI,;
									IIf(lCusUnif,"",TRB->LOCAL),;
									TRB->PERIODO;
								}
		
			Else
				aInfoCabec:=	{	TRB->CODITE + " -" + SUBS(TRB->DESCRICAO,1,30) + "-" + TRB->PRODUTO ,;
									TRB->UM,;
									TRB->POSIPI,;
									IIf(lCusUnif,"",TRB->LOCAL),;
									TRB->PERIODO;
								}
			EndIf
			If nSalEst == 0
				dbSelectArea("SB2")
				dbSetOrder(1)
				dbSeek(xFilial("SB2") + cProd+If(lCusUnif,"",TRB->LOCAL))
				nPos := aScan(aSalEst,{|x| x[1] == If(lCusUnif,cProd,cProd+cLocalAnt)})
				If !Eof() .And. nPos == 0
					If lCusUnif
						aSalAtu:={}
						While !Eof() .And. B2_FILIAL+B2_COD == xFilial("SB2") + cProd
							aSalAlmo:= SMCalEst(cProd,SB2->B2_LOCAL,mv_par05,NIL)
							If Len(aSalAtu) == 0
								aSalAtu:=ACLONE(aSalAlmo)
							Else
								For ny:=1 to Len(aSalAtu)
									aSalAtu[ny] += aSalAlmo[ny]	
								Next ny
							EndIf
							dbSkip()
						End
					Else
						// Calcula o Saldo Inicial do Produto
						aSalAtu := SMCalEst(cProd,TRB->LOCAL,mv_par05,TRB->LOTE)
					EndIf
					nSalEst := aSalAtu[1]
				EndIf
				dbSelectArea( "TRB" )
			EndIf
		
			If TRB->FLAG == 'S'
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Verifica se ha produtos sem movimentos				   ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				aDados:=Array(14)
				If mv_par15 == 1
					aDados[06]:=STR0024	//"Saldo Inicial:"
					aDados[13]:=Transform(nSalEst,cPicD1Qt)
					If !lGraph
						FmtLin(@aDados,aL[19],,,@Li)
					Else
						FmtLinR4(oReport,@aDados,aL[19],,,@Li)
					EndIf	
				EndIf
				aDados[01]:=STR0027		//"Nao houve movimentacao para este produto."
				If mv_par15 == 1
					If !lGraph
						FmtLin(@aDados,aL[19],,,@Li)
					Else
						FmtLinR4(oReport,@aDados,aL[19],,,@Li)
					EndIf	
					aDados[06]:=STR0026	//"Total do Periodo:"
					aDados[08]:=IIf(cPaisLoc=="BRA","EST","STK")
					aDados[13]:=Transform(nSalEst,cPicD1Qt)
				EndIf
				If !lGraph
					FmtLin(@aDados,aL[19],,,@Li)
				Else
					FmtLinR4(oReport,@aDados,aL[19],,,@Li)
				EndIf	
				While Li<60
					If !lGraph
						FmtLin(@aDados,aL[19],,,@Li)
					Else
						FmtLinR4(oReport,@aDados,aL[19],,,@Li)
					EndIf	
				End
				If !lGraph
					FmtLin(,aL[01],,,@Li)
				Else
					FmtLinR4(oReport,,aL[01],,,@Li)
				EndIf
				Li:=80
				lImpr  := .F.
				lFirst1:= .F.
			EndIf

			If lFirst1
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Imprime Saldo Inicial do Produto ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				aDados:=Array(14)
				aDados[06]:=STR0024		//"Saldo Inicial:"
				aDados[13]:=Transform(nSalEst,cPicD1Qt)
				If !lGraph
					FmtLin(@aDados,aL[19],,,@Li)
				Else
					FmtLinR4(oReport,@aDados,aL[19],,,@Li)
				Endif	
				lFirst1 := .F.
			EndIf

			If lImpr
				aDados:=Array(14)
				aDados[01] := TRB->ESPECIE
				aDados[02] := TRB->SERIE
				aDados[03] := IF(MV_PAR10==1,TRB->NUMERO,TRB->NUMSEQ)
				aDados[04] := TRB->EMISSAO
				aDados[05] := StrZero(Day(TRB->DTDIGIT),2)
				aDados[06] := TRB->CC
				aDados[07] := TRB->CF
				aDados[08] := TRB->ES
				aDados[09] := TRB->COD
				aDados[10] := Transform(TRB->QTDE,cPicD1Qt)
				aDados[11] := Transform(TRB->VALOR,"@E 999,999,999,999.99")
				aDados[12] := Transform(TRB->IPI,"@E 999,999,999,999.99")
				aDados[13] := Transform(TRB->ESTOQUE,cPicD1Qt)
				If !lGraph
					FmtLin(@aDados,aL[19],,,@Li)
				Else
					FmtLinR4(oReport,@aDados,aL[19],,,@Li)
				EndIf	

				// Saldo Em Estoque do Produto
				nSalEst := TRB->ESTOQUE
		
				If TRB->ES == " S "
					// Total da Qtde de Saida
					nSaiDay    += TRB->QTDE
					nSaiPer    += TRB->QTDE
					// Total do IPI de Saida
					nIpiSaiDay += TRB->IPI
					nIpiSaiPer += TRB->IPI
					// Total do Valor de Saida
					nValSaiDay += TRB->VALOR
					nValSaiPer += TRB->VALOR
				ElseIf TRB->ES == " E "	
					// Total da Qtde de Entrada
					nEntDay    += TRB->QTDE
					nEntPer    += TRB->QTDE
					// Total do IPI de Entrada
					nIpiEntDay += TRB->IPI
					nIpiEntPer += TRB->IPI
					// Total do Valor de Entrada
					nValEntDay += TRB->VALOR
					nValEntPer += TRB->VALOR
				EndIf
			EndIf
		
			dbSelectArea( "TRB" )
			dbSkip()

			// Total do Dia
			If (nEntDay+nSaiDay) > 0 .And. mv_par14 == 1 .And. cDia <> StrZero(Day(TRB->DTDIGIT),2)
				If li > 56
					aDados:=Array(14)
					R470Cabec( @Li, @nPaginas, aInfoCabec, lGraph, oReport, aFilsCalc[ nForFilial, 3 ] )
				EndIf
				aDados:=Array(14)
				If !lGraph
					FmtLin(@aDados,aL[19],,,@Li)
				Else
					FmtLinR4(oReport,@aDados,aL[19],,,@Li)
				Endif	
				aDados[06]:=STR0025+cDIA+":"		//"Sub-Total do Dia "
				aDados[08]:=" E "
				aDados[10]:=Transform(nEntDay,cPicD1Qt)
				aDados[11]:=Transform(nValEntDay,"@E 999,999,999,999.99")
				aDados[12]:=Transform(nIPIEntDay,"@E 999,999,999,999.99")
				If !lGraph
					FmtLin(@aDados,aL[19],,,@Li)
				Else
					FmtLinR4(oReport,@aDados,aL[19],,,@Li)
				Endif	
				aDados[08]:=" S "
				aDados[10]:=Transform(nSaiDay,cPicD1Qt)
				aDados[11]:=Transform(nValSaiDay,"@E 999,999,999,999.99")
				aDados[12]:=Transform(nIPISaiDay,"@E 999,999,999,999.99")
				If !lGraph
					FmtLin(@aDados,aL[19],,,@Li)
				Else
					FmtLinR4(oReport,@aDados,aL[19],,,@Li)
				EndIf	
				aDados:=Array(14)
				aDados[08]:=IIf(cPaisLoc=="BRA","EST","STK")
				aDados[13]:=Transform(nSalEst,cPicD1Qt)
				If !lGraph
					FmtLin(@aDados,aL[19],,,@Li)
				Else
					FmtLinR4(oReport,@aDados,aL[19],,,@Li)
				Endif	
				nEntDay:=nSaiDay:=nValEntDay:=nValSaiDay:=nIpiEntDay:=nIpiSaiDay:=0
				If Li > 56
					If !lGraph
						While Li < 60
							FmtLin(@aDados,aL[19],,,@Li)
							If Li == 60
								FmtLin(,aL[01],,,@Li)
							EndIf
						EndDo
					Else
						While Li < 60
							FmtLinR4(oReport,@aDados,aL[19],,,@Li)
							If Li == 60
								FmtLinR4(oReport,,aL[01],,,@Li)
							EndIf
						EndDo			
						oReport:EndPage()
					EndIf
				Else	
					If !lGraph
						FmtLin(@aDados,aL[19],,,@Li)
					Else
						FmtLinR4(oReport,@aDados,aL[19],,,@Li)
					EndIf
				EndIf
			EndIf

			// Total do Periodo
			If ((!lVEIC) .And. cProd <> TRB->PRODUTO) .Or. (lVEIC .And. cCODITE <> TRB->CODITE) ;
				.Or. cPer <> TRB->PERIODO .Or. If(lCusUnif,.F.,TRB->LOCAL <> cLocalAnt)
		
				If lImpr
					If li > 56
						aDados:=Array(14)
						R470Cabec( @Li, @nPaginas, aInfoCabec, lGraph, oReport, aFilsCalc[ nForFilial, 3 ] )
					EndIf
					aDados:=Array(14)
					If !lGraph
						FmtLin(@aDados,aL[19],,,@Li)
					Else
						FmtLinR4(oReport,@aDados,aL[19],,,@Li)
					EndIf
					aDados[06]:=STR0026	//"Total do Periodo:"
					aDados[08]:=" E "
					aDados[10]:=Transform(nEntPer,cPicD1Qt)
					aDados[11]:=Transform(nValEntPer,"@E 999,999,999,999.99")
					aDados[12]:=Transform(nIPIEntPer,"@E 999,999,999,999.99")
					If !lGraph
						FmtLin(@aDados,aL[19],,,@Li)
					Else
						FmtLinR4(oReport,@aDados,aL[19],,,@Li)
					EndIf
					aDados[08]:=" S "
					aDados[10]:=Transform(nSaiPer,cPicD1Qt)
					aDados[11]:=Transform(nValSaiPer,"@E 999,999,999,999.99")
					aDados[12]:=Transform(nIPISaiPer,"@E 999,999,999,999.99")
					If !lGraph
						FmtLin(@aDados,aL[19],,,@Li)
					Else
						FmtLinR4(oReport,@aDados,aL[19],,,@Li)
					EndIf
					aDados:=Array(14)
					aDados[08]:=IIf(cPaisLoc=="BRA","EST","STK")
					aDados[13]:=Transform(nSalEst,cPicD1Qt)
					If !lGraph
						FmtLin(@aDados,aL[19],,,@Li)
						While Li < 60
							FmtLin(@aDados,aL[19],,,@Li)
							If Li == 60
								FmtLin(,aL[01],,,@Li)
							EndIf
						End
					Else
						FmtLinR4(oReport,@aDados,aL[19],,,@Li)
						While Li < 60
							FmtLinR4(oReport,@aDados,aL[19],,,@Li)
							If Li == 60
								FmtLinR4(oReport,,aL[01],,,@Li)
							EndIf
						End			
						oReport:EndPage()
					Endif
				EndIf

				lFirst1 := .T.
				// Procurar Totais do Produto no aSalEst
				nPos := aScan(aSalEst,{|x| x[1] == If(lCusUnif,cProd,cProd+cLocalAnt)})
				If nPos == 0
					AADD(aSalEst,{If(lCusUnif,cProd,cProd+cLocalAnt),nSalEst})
				Else
					// Grava Saldos do Produto Totalizado no Periodo no aSalEst
					aSalEst[nPos,2]:=nSalEst
				EndIf
		
				nEntDay:=nSaiDay:=nValEntDay:=nValSaiDay:=nIpiEntDay:=nIpiSaiDay:=0
				nEntPer:=nSaiPer:=nValEntPer:=nValSaiPer:=nIpiEntPer:=nIpiSaiPer:=nSalEst:=0
		
				// Procura Saldos Iniciais do Proximo Produto no aSalEst
				nPos := aScan(aSalEst,{|x| x[1] == If(lCusUnif,TRB->PRODUTO,TRB->PRODUTO+TRB->LOCAL)})
				If nPos > 0
					If mv_par17 == 2 .And. 	cPer <> TRB->PERIODO
						nPaginas:= IIf(mv_par12<=1,2,mv_par12)
					EndIf
					nSalEst := aSalEst[nPos,2]
				EndIf
			EndIf
		EndDo

		dbSelectArea("SB1")
		dbClearFilter()
		If !Empty(cArq1) .And. File(cArq1 + OrdBagExt())
			RetIndex('SB1')
			FERASE(cArq1 + OrdBagExt())
		EndIf
		dbSetOrder(1)
		dbSelectArea("SB2")
		dbSetOrder(1)
		
		dbSelectArea("SD1")
		If lCusUnif
			RetIndex("SD1")
			Ferase(cTrbSD1+OrdBagExt())
		EndIf
		dbSetOrder(1)

		dbSelectArea("SD2")
		If lCusUnif
			RetIndex("SD2")
			Ferase(cTrbSD1+OrdBagExt())
		EndIf
		dbSetOrder(1)

		dbSelectArea("SD3")
		If lCusUnif
			RetIndex("SD3")
			Ferase(cTrbSD1+OrdBagExt())
		EndIf
		dbSetOrder(1)

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Impressao de Termos Abertura e Encerramento                  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If lImpTermos // Impressao dos Termos
			cArqAbert:=GetMv("MV_LMOD3AB")
			cArqEncer:=GetMv("MV_LMOD3EN")
			
			If !lGraph
				XFIS_IMPTERM(cArqAbert,cArqEncer,cPerg,aDriver[4])
		    Else
				dbSelectArea("SM0")
				aVariaveis:={}
			
				For i:=1 to FCount()
					If FieldName(i)=="M0_CGC"
						AADD(aVariaveis,{FieldName(i),Transform(FieldGet(i),"@R 99.999.999/9999-99")})
					Else
						If FieldName(i)=="M0_NOME"
							Loop
						EndIf
						AADD(aVariaveis,{FieldName(i),FieldGet(i)})
					EndIf
				Next
			
				dbSelectArea("SX1")
				dbSeek(PADR("MTR470",nTamSX1)+"01")
			
				While SX1->X1_GRUPO==PADR("MTR470",nTamSX1)
					AADD(aVariaveis,{Rtrim(Upper(X1_VAR01)),&(X1_VAR01)})
					dbSkip()
				EndDo
							
				AADD(aVariaveis,{"M_DIA",StrZero(Day(dDataBase),2)})
				AADD(aVariaveis,{"M_MES",MesExtenso()})
				AADD(aVariaveis,{"M_ANO",StrZero(Year(dDataBase),4)})
			
				cDriver:=aDriver[4]
			    oReport:HideHeader()
				If cArqAbert#NIL
					oReport:EndPage()
					ImpTerm(cArqAbert,aVariaveis,&cDriver,,,.T.,oReport)
				EndIf
			
				If cArqEncer#NIL
					oReport:EndPage()
					ImpTerm(cArqEncer,aVariaveis,&cDriver,,,.T.,oReport)
				EndIf
		    EndIf
		EndIf
		If lGraph
			oReport:EndPage()
		EndIf

		//-- Apaga o arquivo de trabalho temporario
		dbSelectArea("TRB")
		dbCloseArea()
		Ferase(cArqTrab1+".DBF")
		Ferase(Left(cArqTrab1,7)+"I"+OrdBagExt())
		If nOrd > 1
			Ferase(cArqTrab2+OrdBagExt())
		EndIf

	EndIf

Next nForFilial

// Restaura filial original apos processamento
cFilAnt := cFilBack 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Restaura Ambiente                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !lGraph
	If aReturn[5] = 1
		Set Printer TO
		dbCommitAll()
		ourspool(wnrel)
	EndIf

	MS_FLUSH()
EndIf	

RETURN
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ R470Cabec³ Autor ³ Gilson do Nascimento  ³ Data ³ 16.09.93 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Cabecalho do Relatorio do Kardex,     Registro Modelo 3    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MATR470                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function R470Cabec( Li, nPaginas, aInfoCabec, lGraph, oReport, cFilNome )
Local cPeriodo
Local cPicCgc

DEFAULT aInfoCabec:={}
DEFAULT lGraph := .F.

If (cPaisLoc=="BRA")
	cPicCgc:="@R 99.999.999/9999-99"
Else
	cPicCgc:=PesqPict("SA1","A1_CGC")
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Reinicia a Numeracao das Paginas por feixe                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nPaginas >= nQuebra .And. mv_par19 == 1 .And. mv_par17 == 1
	nPaginas := IIf(mv_par13<=1,2,mv_par13)
Endif

If Li <= 60
	If !lGraph
		While Li<60
			FmtLin(@aDados,aL[19],,,@Li)
		End
		FmtLin(,aL[01],,,@Li)
	Else
		While Li<60
			FmtLinR4(oReport,@aDados,aL[19],,,@Li)
		End
		FmtLinR4(oReport,,aL[01],,,@Li)		
	EndIf
EndIf
Li:=00
If Len(aInfocabec) = 0
	cPeriodo:=Right(TRB->PERIODO,2)+"/"+Left(TRB->PERIODO,4)
Else
	cPeriodo:=Right(aInfoCabec[5],2)+"/"+Left(aInfoCabec[5],4)
EndIf

If !lGraph
	@ Li++,000 PSAY ""//AvalImp(220) 
	FmtLin(,{aL[01],aL[02],aL[03]},,,@Li)
	//FmtLin({SM0->M0_NOMECOM,cFilNome},aL[04],,,@Li)
	FmtLin({AllTrim(aFilInfo[3][1][1]),cFilNome},aL[04],,,@Li)		
	FmtLin(,aL[05],,,@Li)
	FmtLin({aFilInfo[3][1][11],aFilInfo[3][1][4]},aL[06],,,@Li)
	FmtLin(,aL[07],,,@Li)
	FmtLin({StrZero(nPaginas,5),cPeriodo},aL[08],,,@Li)
	FmtLin(,aL[09],,,@Li)
Else
	oReport:EndPage()
	FmtLinR4(oReport,,{aL[01],aL[02],aL[03]},,,@Li)
	//FmtLinR4({SM0->M0_NOMECOM,cFilNome},aL[04],,,@Li)
	FmtLinR4(oReport,{AllTrim(aFilInfo[3][1][1]),cFilNome},aL[04],,,@Li)		
	FmtLinR4(oReport,,aL[05],,,@Li)
	FmtLinR4(oReport,{aFilInfo[3][1][11],aFilInfo[3][1][4]},aL[06],,,@Li)
	FmtLinR4(oReport,,aL[07],,,@Li)
	FmtLinR4(oReport,{StrZero(nPaginas,5),cPeriodo},aL[08],,,@Li)
	FmtLinR4(oReport,,aL[09],,,@Li)
EndIf

If Len(aInfocabec) = 0
	If ! lVEIC
		If !lGraph
			FmtLin(;
			{ TRB->PRODUTO+" - "+SUBS(TRB->DESCRICAO,1,30),;
			  TRB->UM,;
			  TRB->POSIPI,;
			  If(lCusUnif,"",TRB->LOCAL);
			};
			,aL[10],;
			,;
			,@Li;
			)
		Else
			FmtLinR4(oReport,;
			{ TRB->PRODUTO+" - "+SUBS(TRB->DESCRICAO,1,30),;
			  TRB->UM,;
			  TRB->POSIPI,;
			  If(lCusUnif,"",TRB->LOCAL);
			};
			,aL[10],;
			,;
			,@Li;
			)
		EndIf	
	Else
		If !lGraph
			FmtLin(;
			{ TRB->CODITE+ " -" +TRB->PRODUTO+"-"+SUBS(TRB->DESCRICAO,1,30),;
			  TRB->UM,;
			  TRB->POSIPI,;
			  If(lCusUnif,"",TRB->LOCAL);
			};
			,aL[10],;
			,;
			,@Li;
			)
		Else
			FmtLinR4(oReport,;
			{ TRB->CODITE+ " -" +TRB->PRODUTO+"-"+SUBS(TRB->DESCRICAO,1,30),;
			  TRB->UM,;
			  TRB->POSIPI,;
			  If(lCusUnif,"",TRB->LOCAL);
			};
			,aL[10],;
			,;
			,@Li;
			)
		EndIf	
	EndIf
Else
	If !lGraph
		FmtLin(aInfoCabec,aL[10],,,@Li)
	Else
		FmtLinR4(oReport,aInfoCabec,aL[10],,,@Li)
	EndIf	
EndIf
If !lGraph
	FmtLin(,{aL[11],aL[12],aL[13],aL[14],aL[15],aL[16],aL[17],aL[18]},,,@Li)
Else
	FmtLinR4(oReport,,{aL[11],aL[12],aL[13],aL[14],aL[15],aL[16],aL[17],aL[18]},,,@Li)
EndIf	

NovaPg(@nPaginas,nQuebra)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MTR470CUnf ³ Autor ³Rodrigo de A. Sartorio ³ Data ³26/06/00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Ajusta grupo de perguntas p/ Custo Unificado                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MATR470                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function MTR470CUnf(lCusUnif)
Local aSvAlias:=GetArea()
Local nTamSX1 :=Len(SX1->X1_GRUPO)

dbSelectArea("SX1")
If dbSeek(PADR("MTR470",nTamSX1)+"08",.F.)
	If !("MTR470VAlm" $ X1_VALID)
		RecLock("SX1",.F.)
		If Empty(X1_VALID)
			Replace X1_VALID With "MTR470VAlm"
		Else
			Replace X1_VALID With X1_VALID+".And.MTR470VAlm"
		EndIf
		MsUnlock()
	EndIf
	If lCusUnif .And. X1_CNT01 != "**"
		RecLock("SX1",.F.)
		Replace X1_CNT01 With "**"
		MsUnlock()
	EndIf
EndIf
RestArea(aSvAlias)
Return(NIL)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MTR470VAlm ³ Autor ³Rodrigo de A. Sartorio ³ Data ³26/06/00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Valida Almoxarifado do KARDEX com relacao a custo unificado ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MATR470                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function MTR470VAlm
Local lRet:=.T.
Local cConteudo:=&(ReadVar())
Local nOpc:=2
Local lCusUnif := IIf(FindFunction("A330CusFil"),A330CusFil(),GetMV("MV_CUSFIL",.F.)) // Identifica qdo utiliza custo por empresa

If lCusUnif .And. cConteudo != "**"
	nOpc := Aviso(STR0030,STR0031,{STR0032,STR0033})	//"Aten‡„o"###"Ao alterar o almoxarifado o custo medio unificado sera desconsiderado."###"Confirma"###"Abandona"
	If nOpc == 2
		lRet:=.F.
	EndIf
EndIf
Return lRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o  ³ FmtLin() ³ Autor ³ Juan Jose Pereira   ³ Data ³ 04.01.96 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Formata linha para impressao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso    ³ Generico                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
FUNCTION FmtLin(aValores,cFundo,cPictN,cPictC,nLin,lImprime,bCabec,nTamLin)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis da funcao                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local cConteudo:='', cLetra:=''
Local nPos:=0, i:=0, j:=0
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Sets para a Funcao, mudar se necessario               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local cPictNPad:='@E 999,999,999.99'
Local cPictCPad:='@!'
Local cCharOld  :='#'
Local cCharBusca:='±'
Local cTipoFundo:=ValType(cFundo)
Local nFor:=1
Local cAlias := Alias()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Troca # por cCharBusca pois existem dados com # que devem    ³
//³ ser impressos corretamente.                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cTipoFundo == "C"
	cFundo:=StrTran(cFundo,cCharOld,cCharBusca)
ElseIf cTipoFundo == "A"
	For i:=1 to Len(cFundo)
		cFundo[i]:=StrTran(cFundo[i],cCharOld,cCharBusca)
	Next i
EndIf

aValores:=Iif(Empty(aValores),{},aValores)
aValores:=Iif(cTipoFundo=="C",aValores,{})
lImprime:=Iif(lImprime==NIL,.t.,lImprime)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Substitue o caracter cCharBusca por "_" nas strings          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nFor:=1 To Len(aValores)
	If ValType(aValores[nFor])=="C"
		If At(cCharBusca,aValores[nFor]) > 0
			aValores[nFor]:=StrTran(aValores[nFor],cCharBusca,"_")
		EndIf
	EndIf
Next
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Efetua quebra de pagina com impressao de cabecalho        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If bCabec!=NIL .and. nLin>55
	nTamLin:=Iif(nTamLin==NIL,220,nTamLin)
	@ nLin++,00 PSAY "+"+Replic("-",nTamLin-2)+"+"
	Eval(bCabec)
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Rotina de substituicao                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For i:=1 to Len(aValores)
	If ValType(aValores[i])=='A'
		If !Empty(aValores[i,2])
			cConteudo:=Transform(aValores[i,1],aValores[i,2])
		Else
			If Type(aValores[i,1])=='N'
				cConteudo:=Str(aValores[i,1])
			Else
				cConteudo:=aValores[i,1]
			EndIf
		EndIf
	Else
		cPictN:=Iif(Empty(cPictN),cPictNPad,cPictN)
		cPictC:=Iif(Empty(cPictC),cPictCPad,cPictC)
		aValores[i]:=Iif(aValores[i]==NIL,"",aValores[i])
		If ValType(aValores[i])=='N'
			cConteudo:=Transform(aValores[i],cPictN)
		Else
			cConteudo:=Transform(aValores[i],cPictC)
		EndIf
	EndIf
	nPos:=0
	cFormato:=""
	nPos:=At(cCharBusca,cFundo)
	If nPos>0
		cLetra:=cCharBusca
		j:=nPos
		While cLetra==cCharBusca
			cLetra:=Substr(cFundo,j,1)
			If cLetra==cCharBusca
				cFormato+=cLetra
			EndIf
			j++
		End
		If Len(cFormato)>Len(cConteudo)
			If ValType(aValores[i]) <> 'N'
				cConteudo+=Space(Len(cFormato)-Len(cConteudo))
			Else
				cConteudo := Space(Len(cFormato)-Len(cConteudo))+ cConteudo	
			EndIf
		Endif
		cFundo:=Stuff(cFundo,nPos,Len(cConteudo),cConteudo)
	EndIf
Next
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Imprime linha formatada                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lImprime
	If cTipoFundo=="C"
		@ nLin++,00 PSAY cFundo
	Else
		For i:=1 to Len(cFundo)
			@ nLin++,00 PSAY cFundo[i]
		Next
	EndIf
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Devolve array de dados com mesmo tamanho mas vazio        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Len(aValores)>0
	aValores:=Array(Len(aValores))
EndIf
DbSelectArea(cAlias)
RETURN (cFundo)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim da Funcao                                 ³




/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³D3Valido  ºAutor  ³Fernando J. Siquini º Data ³ 18/10/2004  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Avalia se o registro posicionado no SD3 eh valido.         º±±
±±º          ³ !!!Atencao!!! Deve-se posicionar no SD3 a ser testado      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ Void                                                       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³ .T. se o registro for valido, .F. se o registro nao for    º±±
±±º          ³ valido.                                                    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Advanced Protheus                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function D3Valido(cAlias)

Static lEstornado := Nil

Local lRet       := .T.

Default cAlias     := 'SD3'

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se considera registros estornados no SD3            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
lEstornado := .F.//If(lEstornado==NIL, GetMV('MV_D3ESTOR', .F., 'N')=='S', lEstornado)

Do While lRet
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Nao considera Registros Estornados                           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !lEstornado .And. !Empty((cAlias)->D3_ESTORNO)
		lRet := .F.
		Exit
	EndIf 

	Exit
EndDo

Return lRet



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ NovaPg() ³ Autor ³ Juan Jose Pereira     ³ Data ³02/02/1996³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Controla numeracao de paginas dos livros fiscais           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
FUNCTION NovaPg(nPagina,nQtdPag,lReiniPg)

Local lFeixe:=.f.

lReiniPg:=IIF(lReiniPg==NIL,.f.,lReiniPg)
nQtdPag:=IIf(Empty(nQtdPag) .or. nQtdPag<=0,500,nQtdPag)

nPagina++
If nPagina%nQtdPag==0
	If lReiniPg
		nPagina:=0
	Endif
	nPagina:=nPagina+2
	lFeixe:=.t.
Endif

Return (lFeixe)