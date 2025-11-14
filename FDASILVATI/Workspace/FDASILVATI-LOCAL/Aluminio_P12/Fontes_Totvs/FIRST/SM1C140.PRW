#INCLUDE "sm1c140.ch"
#Include "Protheus.ch"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ SM1C140  ³ Autor ³ Felipe Nunes de Toledo³ Data ³03.09.2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Cheques                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SMALLERP                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³        ³      ³                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function SM1C140()

Local aPerg := {;
{"M1C140","01","Ordenar por        ?","¨Ordenar por       ?","Order by           ?","mv_ch1","N",1,0,1,"C","","mv_par01","Documento","","","","","Chq+Bco+Ag+Cta","","","","","","","","","","","","","","","","","","",""},;
{"M1C140","02","Do Documento       ?","¨                  ?","From Document      ?","mv_ch2","C",6,0,0,"G","","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","SER"},;
{"M1C140","03","Ate Documento      ?","¨                  ?","To Document        ?","mv_ch3","C",6,0,0,"G","","mv_par03","","","","ZZZZZZ","","","","","","","","","","","","","","","","","","","","","SER"},;
{"M1C140","04","De Pessoa          ?","¨De Persona        ?","From Person        ?","mv_ch4","C",6,0,0,"G","","mv_par04","","","","      ","","","","","","","","","","","","","","","","","","","","","SA1"},;
{"M1C140","05","Ate Pessoa         ?","¨A Persona         ?","To Person          ?","mv_ch5","C",6,0,0,"G","","mv_par05","","","","ZZZZZZ","","","","","","","","","","","","","","","","","","","","","SA1"},;
{"M1C140","06","Do Banco           ?","¨De Banco          ?","From Bank          ?","mv_ch6","C",3,0,0,"G","","mv_par06","","","","   ","","","","","","","","","","","","","","","","","","","","","A61"},;
{"M1C140","07","Ate Banco          ?","¨A Banco           ?","To Bank            ?","mv_ch7","C",3,0,0,"G","","mv_par07","","","","ZZZ","","","","","","","","","","","","","","","","","","","","","A61"},;
{"M1C140","08","Da Emissao         ?","¨                  ?","                   ?","mv_ch8","D",8,0,0,"G","","mv_par08","","","","01/01/02","","","","","","","","","","","","","","","","","","","","",""},;
{"M1C140","09","Ate Emissao        ?","¨                  ?","                   ?","mv_ch9","D",8,0,0,"G","","mv_par09","","","","31/12/07","","","","","","","","","","","","","","","","","","","","",""},;
{"M1C140","10","Da Dt. Cheque      ?","¨                  ?","                   ?","mv_cha","D",8,0,0,"G","","mv_par10","","","","01/01/02","","","","","","","","","","","","","","","","","","","","",""},;
{"M1C140","11","Ate Dt. Cheque     ?","¨                  ?","                   ?","mv_chb","D",8,0,0,"G","","mv_par11","","","","31/12/07","","","","","","","","","","","","","","","","","","","","",""},;
{"M1C140","12","Status do Cheque   ?","¨                  ?","                   ?","mv_chc","N",1,0,1,"C","","mv_par12","Todos","Todos","","","","Nao Liberado","","","","","Em Transito","","","","","Compensado","","","","","Avulso","","","",""},;
{"M1C140","13","Exibe Titulos      ?","¨                  ?","                   ?","mv_chd","N",1,0,1,"C","","mv_par13","Sim","Sim","","","","Nao","","","","","","","","","","","","","","","","","","",""},;
{"M1C140","14","Tipo		       ?","¨                  ?","                   ?","mv_chd","N",1,0,1,"C","","mv_par14","Pagamento","Pagamento","","","","Recebimento","","","","","","","","","","","","","","","","","","",""} }

CreateSX1(aPerg)

Pergunte("M1C140",.F.) 

If FindFunction("TRepInUse") .And. TRepInUse()
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Interface de impressão                                                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oReport:= ReportDef("M1C140")
	oReport:PrintDialog()
Else
	SetPrint("SM1C140",STR0001,"M1C140",220,.F.,.T.) //"Cheques"

	SetDefault()
	
	RptStatus({|lEnd| C140IMP(@lEnd)},STR0001) //"Cheques"
	
	EndPrint()
EndIf
                 
Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ReportDef ºAutor  ³Guilherme Spadaccia º Data ³  08/02/12   º±±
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
Local oSection1
Local oSection2  
Local oFunction
Local aProdAgrup := {}
Local cAlias     := ""
Local cCampo     := ""
Local aStatus    := {STR0005,STR0002,STR0003,STR0004} //"Avulso"##"Compensado"##"Em Transito"##"Nao Liberado"
Local bStatus 	 := {|x| x[Val(SER->ER_STATUS)+1]}

DbSelectArea("SER")

oReport:= TReport():New("SM1C140",STR0001,cPerg, {|oReport| ReportPrint(oReport)},STR0001,,,,,.F.)//"Cheques"

oReport:SetLandscape()      //Define a orientação de página do relatório como paisagem.
oReport:SetTotalInLine(.F.)//Define que o acumulador será impresso em linhas.

oSection1:= TRSection():New(oReport,STR0009,{"SER"},,,,,,.T.)//"Dados do Cheque"
oSection1:SetTotalInLine(.F.)

TRCell():New(oSection1,"cPessoa"       ,"SER",STR0011                ,PesqPict("SER","ER_PESSOA")  ,TamSX3("ER_PESSOA")[1]+2   ,/*lPixel*/,{|| ER_PESSOA})
TRCell():New(oSection1,"cDescPes"      ,"SER",STR0010                ,PesqPict("SA1","A1_NOME")    ,TamSX3("A1_NOME")[1]-63    ,/*lPixel*/,{|| Substr(Posicione("SA1", 1, SER->ER_PESSOA, "A1_NOME"),1,37) })
TRCell():New(oSection1,"cBanco"        ,"SER",RetTitle("ER_BANCO")   ,PesqPict("SER","ER_BANCO")   ,TamSX3("ER_BANCO")[1]+2    ,/*lPixel*/,{|| ER_BANCO})
TRCell():New(oSection1,"cAgencia"      ,"SER",RetTitle("ER_AGENCIA") ,PesqPict("SER","ER_AGENCIA") ,TamSX3("ER_AGENCIA")[1]+2  ,/*lPixel*/,{|| ER_AGENCIA})
TRCell():New(oSection1,"cConta"        ,"SER",RetTitle("ER_CONTA")   ,PesqPict("SER","ER_CONTA")   ,TamSX3("ER_CONTA")[1]+2    ,/*lPixel*/,{|| ER_CONTA})
TRCell():New(oSection1,"cNumChk"       ,"SER",STR0016                ,PesqPict("SER","ER_NUMCHK")  ,TamSX3("ER_NUMCHK")[1]+2   ,/*lPixel*/,{|| ER_NUMCHK})
TRCell():New(oSection1,"nValor"        ,"SER",RetTitle("ER_VALOR")   ,PesqPict("SER","ER_VALOR")   ,TamSX3("ER_VALOR")[1]+3    ,/*lPixel*/,{|| ER_VALOR},"RIGHT",,"RIGHT")
TRCell():New(oSection1,"dDtchk"        ,"SER",STR0012                ,PesqPict("SER","ER_DTCHK")   ,TamSX3("ER_DTCHK")[1]+2    ,/*lPixel*/,{|| ER_DTCHK})
TRCell():New(oSection1,"dDtbaixa"      ,"SER",STR0013                ,PesqPict("SER","ER_DTBAIXA") ,TamSX3("ER_DTBAIXA")[1]+2  ,/*lPixel*/,{|| ER_DTBAIXA})
TRCell():New(oSection1,"cStatuc"       ,"SER",STR0014                ,PesqPict("SER","ER_STATUS")  ,TamSX3("ER_STATUS")[1]+10  ,/*lPixel*/,{|| Eval(bStatus, aStatus)})
TRCell():New(oSection1,"cHisto"        ,"SER",RetTitle("ER_HISTORI") ,PesqPict("SER","ER_HISTORI"),TamSX3("ER_HISTORI")[1]-25  ,/*lPixel*/,{|| Substr(ER_HISTORI,1,55)})

If mv_par14 == 2
	cAlias := "SE1"
	cCampo := "E1"
Else
	cAlias := "SE2"
	cCampo := "E2"
EndIf
oSection2:= TRSection():New(oSection1,STR0015,{cAlias},)//"Titulos"
oSection2:SetTotalInLine(.F.)

TRCell():New(oSection2,"cTitulo"       ,cAlias,RetTitle(cCampo+"_NUM")    ,PesqPict(cAlias,cCampo+"_NUM")    ,TamSX3(cCampo+"_NUM")[1]+2     ,/*lPixel*/,{|| &(cCampo+"_NUM") })
TRCell():New(oSection2,"cParc"         ,cAlias,RetTitle(cCampo+"_PARCELA"),PesqPict(cAlias,cCampo+"_PARCELA"),TamSX3(cCampo+"_PARCELA")[1]+2 ,/*lPixel*/,{|| &(cCampo+"_PARCELA") })
TRCell():New(oSection2,"cPessoa"       ,cAlias,RetTitle("A1_NOME")        ,PesqPict("SA1","A1_NOME")         ,TamSX3("A1_NOME")[1]-63        ,/*lPixel*/,{|| Substr(Posicione("SA1",1,&(cCampo+"_PESSOA"),"A1_NOME"),1,37) })
TRCell():New(oSection2,"cCodCat"       ,cAlias,RetTitle(cCampo+"_CODCAT") ,PesqPict(cAlias,cCampo+"_CODCAT") ,TamSX3(cCampo+"_CODCAT")[1]+2  ,/*lPixel*/,{|| &(cCampo+"_CODCAT") })
TRCell():New(oSection2,"dEmissao"      ,cAlias,RetTitle(cCampo+"_EMISSAO"),PesqPict(cAlias,cCampo+"_EMISSAO"),TamSX3(cCampo+"_EMISSAO")[1]+2 ,/*lPixel*/,{|| &(cCampo+"_EMISSAO") })
TRCell():New(oSection2,"dVencto"       ,cAlias,RetTitle(cCampo+"_VENCTO") ,PesqPict(cAlias,cCampo+"_VENCTO") ,TamSX3(cCampo+"_VENCTO")[1]+2  ,/*lPixel*/,{|| &(cCampo+"_VENCTO") })
TRCell():New(oSection2,"dVencRea"      ,cAlias,RetTitle(cCampo+"_VENCREA"),PesqPict(cAlias,cCampo+"_VENCREA"),TamSX3(cCampo+"_VENCREA")[1]+2 ,/*lPixel*/,{|| &(cCampo+"_VENCREA") })
TRCell():New(oSection2,"nVal"          ,cAlias,RetTitle(cCampo+"_VALOR")  ,PesqPict(cAlias,cCampo+"_VALOR")  ,TamSX3(cCampo+"_VALOR")[1]+2   ,/*lPixel*/,{|| &(cCampo+"_VALOR") },"RIGHT",,"RIGHT")
TRCell():New(oSection2,"nSaldo"        ,cAlias,RetTitle(cCampo+"_SALDO")  ,PesqPict(cAlias,cCampo+"_SALDO")  ,TamSX3(cCampo+"_SALDO")[1]+2   ,/*lPixel*/,{|| &(cCampo+"_SALDO") },"RIGHT",,"RIGHT")

//Totalizador
TRFunction():New(oSection1:Cell("nValor")	,/* cID */,"SUM",,"",PesqPict("SER","ER_VALOR"),/*uFormula*/,.F./*lEndSection*/,.T./*lEndReport*/,.F./*lEndPage*/)

Return oReport


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ReportPrint ºAutor  ³Guilherme Spadaccia º Data ³  08/02/12 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³Descrição ³Imprime o relatório definido pelo usuario de acordo com as  ³±±
±±³          ³seções/células criadas na função ReportDef definida acima.  ³±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ReportPrint(oReport)
Local cAlias     := ""
Local cCampo     := ""
Local cFilter    := "" 
Local cTipo		:= Iif(mv_par14 == 1, "P", "R")

cFilter := " ER_FILIAL        == '" + xFilial("SER") + "' .And. "
cFilter += " ER_DOC           >= '" + mv_par02       + "' .And. ER_DOC           <= '" +  mv_par03  + "' .And. "
cFilter += " ER_PESSOA        >= '" + mv_par04       + "' .And. ER_PESSOA        <= '" +  mv_par05  + "' .And. " 
cFilter += " ER_BANCO         >= '" + mv_par06       + "' .And. ER_BANCO         <= '" +  mv_par07  + "' .And. "
cFilter += " Dtos(ER_EMISSAO) >= '" + Dtos(mv_par08) + "' .And. Dtos(ER_EMISSAO) <= '" + Dtos(mv_par09)   + "' .And. "
cFilter += " Dtos(ER_DTCHK)   >= '" + Dtos(mv_par10) + "' .And. Dtos(ER_DTCHK)   <= '" + Dtos(mv_par11)   + "' .And. "
cFilter += " ER_TIPO		  == '" + cTipo			  + "'"

Do Case
	Case mv_par12 == 2 //Nao Liberado
		cFilter += " .And. ER_STATUS == '3' "
	Case mv_par12 == 3 //Em Transito
		cFilter += " .And. ER_STATUS == '2' "
	Case mv_par12 == 4 //Compensado
		cFilter += " .And. ER_STATUS == '1' "
	Case mv_par12 == 5 //Avulso 
		cFilter += " .And. ER_STATUS == '0' "
EndCase

oReport:Section(1):SetFilter(cFilter)

If mv_par14 == 2 .And. mv_par13 == 1
	//Define a fórmula de relacionamento de uma seção filha com sua seção pai
	oReport:Section(1):Section(1):SetRelation({|| xFilial("SE1")+SER->ER_DOC},"SE1",14,.T.)
	
	//Define a regra de saída do loop de impressão das seções filhas.
	oReport:Section(1):Section(1):SetParentFilter( {|cParam| SE1->E1_DOCCHK == cParam}, {|| SER->ER_DOC } )
ElseIf mv_par14 == 1 .And. mv_par13 == 1
	//Define a fórmula de relacionamento de uma seção filha com sua seção pai
	oReport:Section(1):Section(1):SetRelation({|| xFilial("SER")+SER->ER_DOC},"SE2",9,.T.)
	
	//Define a regra de saída do loop de impressão das seções filhas.
	oReport:Section(1):Section(1):SetParentFilter( {|cParam| SE2->E2_DOCCHK == cParam}, {|| SER->ER_DOC } )
Else
	oReport:Section(1):Section(1):Disable()
EndIf
//Executa a impressão
oReport:Section(1):Print()

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ C140IMP  ³ Autor ³ Felipe Nunes de Toledo³ Data ³03.09.2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Relatorio de Cheques                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SMALLERP                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³        ³      ³                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function  C140IMP()
Local aStatus   := {STR0002,STR0003,STR0004,STR0005} //"Compensado"##"Em Transito"##"Nao Liberado"##"Avulso"
Local cStatus   := ""
Local nLin      := 80
Local nI        := 0
Local nTotVal   := 0
Local oSetPrint := GetObjPrinter()
Local aAreaSER  := SER->( GetArea() )
Local aHist     := {}
Private cFilSER := ""
Private cFilSE2 := ""
Private cFilSE1 := ""


//Pessoa Nome                                     Bco. Ag.   Conta      Num. Cheque             Valor      Dt.Emissao  Dt.Baixa  Status                                Historico
//XXXXXX XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX XXX  XXXXX XXXXXXXXXX XXXXXXXXXXXXXXX 999,999,999,999.99 99/99/99    99/99/99  XXXXXXXXXXXXXXX  01234567890123456789012345678901234567890123456789012345678901234567890123456789

//     Titulo Parc. Nome                                      Categoria   Emissao   Vencto.   Vencto.Real       Valor               Saldo         
//     ------ ----- ----------------------------------------- ---------   --------  --------  ----------- ------------------  ------------------  
//     XXXXXX XX    XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX  XXXXXXXXXX  99/99/99  99/99/99  99/99/99    999,999,999,999.99  999,999,999,999.99  


dbSelectArea("SER")
dbSetOrder(mv_par01)

oSetPrint:SendPrtInfo()

M1C140Fil()

While SER->( !Eof()  )
	
	cStatus := If(SER->ER_STATUS=="0","4",SER->ER_STATUS)
	
	If nLin > 60
		nLin := Cabec(,STR0006,"","SM1C140")+1 //" Pessoa Nome                                     Bco. Ag.   Conta      Num. Cheque             Valor      Dt.Emissao  Dt.Baixa  Status                                            Historico"
    EndIf
    
    @ nLin,001 PSay SER->ER_PESSOA
	@ nLin,008 PSay SubStr(POSICIONE("SA1",1,SER->ER_PESSOA,"A1_NOME"),1,37)
	@ nLin,049 PSay SER->ER_BANCO
	@ nLin,054 PSay SER->ER_AGENCIA
	@ nLin,060 PSay SER->ER_CONTA
	@ nLin,071 PSay SER->ER_NUMCHK
	@ nLin,087 PSay Transform(SER->ER_VALOR,"@E 999,999,999,999.99")
	@ nLin,107 PSay SER->ER_EMISSAO
	@ nLin,119 PSay SER->ER_DTBAIXA
	@ nLin,129 PSay aStatus[Val(cStatus)]
	
	aHist := QuebraTexto(StrTran(SER->ER_HISTORI, CRLF, " "), 75, Space(1))

	@ nLin,144 PSay aHist[1]
	
	If Len(aHist) > 1
		For nI := 2 to Len(aHist)
			nLin++
			@ nLin,142 PSay aHist[nI]
		Next nI
	EndIf
	
	nTotVal += SER->ER_VALOR
	
	nLin++
	
	If nLin > 60
		nLin := Cabec(,STR0006,"","SM1C140")+1 //" Pessoa Nome                                     Bco. Ag.   Conta      Num. Cheque             Valor      Dt.Emissao  Dt.Baixa  Status                                            Historico"

		nLin++
		@ nLin,000 PSAY STR0007 //"     Titulo Parc. Nome                                      Categoria   Emissao   Vencto.   Vencto.Real       Valor               Saldo       //     Titulo Parc. Nome                                      Categoria   Emissao   Vencto.   Vencto.Real       Valor               Saldo"
		nLin++
		@ nLin,000 PSAY "     ------ ----- ----------------------------------------- ---------   --------  --------  ----------- ------------------  ------------------"
		nLin++
    EndIf

	If mv_par13 == 1
		If mv_par14 == 2
	   		SE1->( dbSetOrder(14) )
			If SE1->( DbSeek(xFilial("SE1")+ SER->ER_DOC ) )
			
				nLin++
				@ nLin,000 PSAY STR0007 //"     Titulo Parc. Nome                                      Categoria   Emissao   Vencto.   Vencto.Real       Valor               Saldo       //     Titulo Parc. Nome                                      Categoria   Emissao   Vencto.   Vencto.Real       Valor               Saldo"
				nLin++
				@ nLin,000 PSAY "  --------- ----- ----------------------------------------- ---------   --------  --------  ----------- ------------------  ------------------"
				nLin++
				cFilSE1 := xFilial("SE1")
				While SE1->E1_FILIAL == cFilSE1 .And. !SE1->(Eof()) .And. (SE1->E1_DOCCHK == SER->ER_DOC)
			
					If nLin > 60
						nLin := Cabec(,STR0006,"","SM1C140")+1 //" Pessoa Nome                                     Bco. Ag.   Conta      Num. Cheque             Valor      Dt.Emissao  Dt.Baixa  Status                                            Historico"
			
						nLin++
						@ nLin,000 PSAY STR0007 //"     Titulo Parc. Nome                                      Categoria   Emissao   Vencto.   Vencto.Real       Valor               Saldo       //     Titulo Parc. Nome                                      Categoria   Emissao   Vencto.   Vencto.Real       Valor               Saldo"
						nLin++
						@ nLin,000 PSAY "  --------- ----- ----------------------------------------- ---------   --------  --------  ----------- ------------------  ------------------"
						nLin++
				    EndIf
			
					@ nLin,002 PSay SE1->E1_NUM
					@ nLin,012 PSay SE1->E1_PARCELA
					@ nLin,018 PSay SubStr(POSICIONE("SA1",1,SE1->E1_PESSOA,"A1_NOME"),1,37)
					@ nLin,060 PSay SE1->E1_CODCAT
					@ nLin,072 PSay SE1->E1_EMISSAO
					@ nLin,082 PSay SE1->E1_VENCTO
					@ nLin,092 PSay SE1->E1_VENCREA
					@ nLin,104 PSay Transform(SE1->E1_VALOR,"@E 999,999,999,999.99")
					@ nLin,124 PSay Transform(SE1->E1_SALDO,"@E 999,999,999,999.99")
			  			
					nLin++
					SE1->( dbSkip() )
				EndDo
				
				
				nLin++
				@nLin,000 PSAY __PrtThinLine()
				nLin++
			
			EndIf
		Else
			SE2->( dbSetOrder(9) )
			If SE2->( DbSeek(xFilial("SE2")+ SER->ER_DOC ) )

				nLin++
				@ nLin,000 PSAY STR0007 //"     Titulo Parc. Nome                                      Categoria   Emissao   Vencto.   Vencto.Real       Valor               Saldo       //     Titulo Parc. Nome                                      Categoria   Emissao   Vencto.   Vencto.Real       Valor               Saldo"
				nLin++
				@ nLin,000 PSAY "  --------- ----- ----------------------------------------- ---------   --------  --------  ----------- ------------------  ------------------"
				nLin++
				cFilSE2 := xFilial("SE2")
				While SE2->E2_FILIAL == cFilSE2 .And. !SE2->(Eof()) .And. (SE2->E2_DOCCHK == SER->ER_DOC)
			
					If nLin > 60
						nLin := Cabec(,STR0006,"","SM1C140")+1 //" Pessoa Nome                                     Bco. Ag.   Conta      Num. Cheque             Valor      Dt.Emissao  Dt.Baixa  Status                                            Historico"
			
						nLin++
						@ nLin,000 PSAY STR0007 //"     Titulo Parc. Nome                                      Categoria   Emissao   Vencto.   Vencto.Real       Valor               Saldo       //     Titulo Parc. Nome                                      Categoria   Emissao   Vencto.   Vencto.Real       Valor               Saldo"
						nLin++
						@ nLin,000 PSAY "  --------- ----- ----------------------------------------- ---------   --------  --------  ----------- ------------------  ------------------"
						nLin++
				    EndIf
			
					@ nLin,002 PSay SE2->E2_NUM
					@ nLin,012 PSay SE2->E2_PARCELA
					@ nLin,018 PSay SubStr(POSICIONE("SA1",1,SE2->E2_PESSOA,"A1_NOME"),1,37)
					@ nLin,060 PSay SE2->E2_CODCAT
					@ nLin,072 PSay SE2->E2_EMISSAO
					@ nLin,082 PSay SE2->E2_VENCTO
					@ nLin,092 PSay SE2->E2_VENCREA
					@ nLin,104 PSay Transform(SE2->E2_VALOR,"@E 999,999,999,999.99")
					@ nLin,124 PSay Transform(SE2->E2_SALDO,"@E 999,999,999,999.99")
			  			
					nLin++
					SE2->( dbSkip() )
				EndDo
				
				
				nLin++
				@nLin,000 PSAY __PrtThinLine()
				nLin++

			EndIf
		EndIf
	EndIf
	SER->( dbSkip() )
EndDo

SER->( DbClearFilter() )

nLin++
@ nLin,001 PSay STR0008 //"Total Geral dos Cheques....."
@ nLin,084 PSay Transform(nTotVal,"@E 99,999,999,999,999.99")

Roda()

RestArea(aAReaSER)
Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³M1C140Fil ºAutor  ³Guilherme Spadaccia º Data ³  08/02/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Funcao responsavel por fazer o filtro na tabela SER        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function M1C140Fil()
Local cFilter := ""
Local cTipo		:= Iif(mv_par14 == 1, "P", "R")

cFilter := " ER_FILIAL        == '" + xFilial("SER") + "' .And. "
cFilter += " ER_DOC           >= '" + mv_par02       + "' .And. ER_DOC           <= '" +  mv_par03  + "' .And. "
cFilter += " ER_PESSOA        >= '" + mv_par04       + "' .And. ER_PESSOA        <= '" +  mv_par05  + "' .And. " 
cFilter += " ER_BANCO         >= '" + mv_par06       + "' .And. ER_BANCO         <= '" +  mv_par07  + "' .And. "
cFilter += " Dtos(ER_EMISSAO) >= '" + Dtos(mv_par08) + "' .And. Dtos(ER_EMISSAO) <= '" + Dtos(mv_par09)   + "' .And. "
cFilter += " Dtos(ER_DTCHK)   >= '" + Dtos(mv_par10) + "' .And. Dtos(ER_DTCHK)   <= '" + Dtos(mv_par11)   + "' .And. "
cFilter += " ER_TIPO		  == '" + cTipo			  + "'"

Do Case
	Case mv_par12 == 2 //Nao Liberado
		cFilter += " .And. ER_STATUS == '3' "
	Case mv_par12 == 3 //Em Transito
		cFilter += " .And. ER_STATUS == '2' "
	Case mv_par12 == 4 //Compensado
		cFilter += " .And. ER_STATUS == '1' "
	Case mv_par12 == 5 //Avulso 
		cFilter += " .And. ER_STATUS == '0' "
EndCase

SER->( dbSetFilter({|| &cFilter },cFilter)  ) 
SER->( dbGoTop() )                         

Return cFilter
