#INCLUDE "PROTHEUS.CH"
#INCLUDE "SM1C280.CH"
#INCLUDE "SDIC.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณSM1C280  บAutor  ณDavid Moraes         บ Data ณ  31/01/12   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Rota de Entrega                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function SM1C280()
Local cPerg      := "M1C280"
Local aPerg      := {}

Aadd(aPerg,{cPerg,"01",STR0017,STR0017,STR0017,"mv_ch1","C",6,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","SZ2"})//"Rota de Entrega "
Aadd(aPerg,{cPerg,"02",STR0018,STR0018,STR0018,"mv_ch2","N",1,0,2,"C","","mv_par02","Nใo","Nใo","Nใo","","","Sim","Sim","Sim","","","","","","","","","","","","","","","","",""})//"Exibe Obs"

CreateSX1(aPerg)

If Pergunte(cPerg,.T.)

	If FindFunction("TRepInUse") .And. TRepInUse()
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณInterface de impressใo                                                  ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		oReport:= ReportDef(cPerg)
		oReport:PrintDialog()
	Else
		M1C280Set()//Impressใo da Rota de Entrega em SetPrint.
	EndIf

EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณReportDef  บAutor  ณDavid Moraes         บ Data ณ  31/01/12 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Defini็ใo do objeto do relat๓rio personalizแvel e das      บฑฑ
ฑฑบ          ณ se็๕es que serใo utilizadas                                บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function ReportDef(cPerg)
Local oReport
Local oSection2
Local oSection3
Local oSection4
Local oFunction
Local aProdAgrup   := {}

oReport:= TReport():New("SM1C280",STR0002,If(.F.,Nil,cPerg), {|oReport| ReportPrint(oReport,aProdAgrup)},STR0001,,,,,.F.)// "R O T E I R O  DE  E N T R E G A"

oReport:SetPortrait()       //Define a orienta็ใo de pแgina do relat๓rio como retrato.
oReport:SetTotalInLine(.F.)//Define que o acumulador serแ impresso em linhas.

oSection1:= TRSection():New(oReport,STR0016,{"SA1"},)//"Endere็o da Transportadora"
oSection1:SetTotalInLine(.F.)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Cabe็alho do Roteiro de Entrega
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
TRCell():New(oSection1,"cEmpresa"       ,"XX1",StrTran(STR0003,":",""),PesqPict("XX1","XX1_DESC"),TamSX3("XX1_DESC")[1],/*lPixel*/,{|| Posicione("XX1", 1, Left(SC5->C5_FILIAL,2), "XX1_DESC") })//Empresa
oSection1:Cell("cEmpresa"):SetCellBreak(.T.)

TRCell():New(oSection1,"cTelefone"      ,"SA1",StrTran(STR0004,":",""),PesqPict("SA1","A1_FONE"),TamSX3("A1_FONE")[1],/*lPixel*/,{||  Alltrim(SA1->A1_FONE) })//Telefone
oSection1:Cell("cTelefone"):SetCellBreak(.T.)

TRCell():New(oSection1,"cEndereco"      ,"SA1",StrTran(STR0005,":",""),/*Picture*/,100/*Tamanho*/,/*lPixel*/,{|| Alltrim(SA1->A1_END) + " - " + ;
																												 Alltrim(SA1->A1_BAIRRO) + " - " +;
																												 Alltrim(SA1->A1_MUN) + "/" + ;
																												 Alltrim(SA1->A1_EST) })//Endere็o
oSection1:Cell("cEndereco"):SetCellBreak(.T.)

TRCell():New(oSection1,"cRoteiro"        ,"SA1",StrTran(STR0006,":",""),/*Picture*/,06/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)//"Roteiro de Entrega de Mercadorias"

TRCell():New(oSection1,"cTransp"         ,"SA1",StrTran(STR0007,":",""),PesqPict("SA1","A1_NOME"),100/*Tamanho*/,/*lPixel*/,{||Alltrim(SA1->A1_NOME) })//Transportadora
oSection1:SetUseQuery(.F.)

oSection1:SetBorder(2)//Define as bordas da c้lula - Tipo Num้rico: 1-Superior,2-Inferior,3-Esquerda,4-Direita,5-Todas

//Define se imprime as c้lulas da se็ใo em linhas
oSection1:SetLineStyle(.T.)

oSection2:= TRSection():New(oReport,STR0015,{"SC5"},)//Cabe็alho dos Pedido 
oSection2:SetTotalInLine(.F.)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Imprime o Cabe็alho dos Pedidos
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
TRCell():New(oSection2,"nPedido"         ,"SC5",StrTran(STR0008,":",""),/*Picture*/,TamSX3("C5_NUM")[1],/*lPixel*/,{|| SC5->C5_NUM})//"Pedido"
oSection2:Cell("nPedido"):SetCellBreak(.T.)

TRCell():New(oSection2,"cCliente"        ,"SC5",StrTran(STR0009,":",""),/*Picture*/,110,/*lPixel*/,{||SC5->C5_PESSOA+" - "+POSICIONE("SA1",1,SC5->C5_PESSOA,"A1_NOME")})//"Cliente"
oSection2:Cell("cCliente"):SetCellBreak(.T.)

TRCell():New(oSection2,"cEnd"            ,"SC5",StrTran(STR0005,":",""),/*Picture*/,100,/*lPixel*/,{|| Alltrim(POSICIONE("SA1",1,SC5->C5_PESSOA,"A1_END"))+ " - " + ;
																								                    Alltrim(POSICIONE("SA1",1,SC5->C5_PESSOA,"A1_BAIRRO"))+ " - " +;
																								                    Alltrim(POSICIONE("SA1",1,SC5->C5_PESSOA,"A1_MUN")) + "/" + ;
																								                    POSICIONE("SA1",1,SC5->C5_PESSOA,"A1_EST")})//"Endere็o: "																								     

If mv_par02 == 2
	TRCell():New(oSection2,"cObs"   ,"SC5",STR0019,PesqPict("SC5","C5_OBS"),145 ,/*lPixel*/,{|| SC5->C5_OBS },"LEFT",.T.,"LEFT")
	oSection2:Cell("cObs" ):SetCellBreak(.T.)
EndIf
oSection2:SetUseQuery(.F.)

//Define se imprime as c้lulas da se็ใo em linhas
oSection2:SetLineStyle(.T.)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Imprime os itens
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oSection3:= TRSection():New(oSection2,STR0014,{"SC6"},)//"Item do Pedido"
oSection3:SetTotalInLine(.F.)

TRCell():New(oSection3,"cCodProd"        ,"SC6","Produto"         ,/*Picture*/                ,TamSX3("C6_CODPROD")[1],/*lPixel*/,{|| SC6->C6_CODPROD})//"Produto"

//NรO imprime cabe็alho das c้lulas na quebra de se็ใo.
oSection3:SetHeaderSection(.F.)

TRCell():New(oSection3,"cDescProd"       ,"SC6","Descri็ใo"       ,/*Picture*/                 ,30                      ,/*lPixel*/,{|| SubStr(SC6->C6_DESCRI,1,30)})//"Descri็ใo"
TRCell():New(oSection3,"nQuant"          ,"SC6","Quantidade"      ,PesqPict("SC6","C6_QUANT"),TamSX3("C6_QUANT")[1],/*lPixel*/,{|| SC6->C6_QUANT})//"Quantidade"
TRCell():New(oSection3,"cCodUm"          ,"SC6","Unid.Medida"     ,/*Picture*/                 ,TamSX3("C6_CODUM")[1],/*lPixel*/,{|| SC6->C6_CODUM})//"Unid.Medida"
TRCell():New(oSection3,"cQtdaCar"        ,"SC6","Qtda. Carregada",/*Picture*/                 ,70                      ,/*lPixel*/,{||STR0010})//"Qtda. Carregada"

oSection3:SetBorder(2)//Define as bordas da c้lula - Tipo Num้rico: 1-Superior,2-Inferior,3-Esquerda,4-Direita,5-Todas

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Aglutina os Itens
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oFunction:= TRFunction():New(oSection3:Cell("nQuant"),NIl,"SUM",NIL,NIL,NIL,NIL,.F.,.F.,.F.,,{|| AgrupaItem(@aProdAgrup)},,)
oFunction:Hide()

oSection4:= TRSection():New(oReport,STR0011,{"SC6"},)// "Resumo dos produtos acumulados:" 	
oSection4:SetTotalInLine(.F.)

TRCell():New(oSection4,"cCodProd"         ,"SC6","Codigo"          ,/*Picture*/                 ,TamSX3("C6_CODPROD")[1],/*lPixel*/,)//"Produto"
TRCell():New(oSection4,"cDesc"            ,"SC6","Descri็ใo"       ,/*Picture*/                 ,30                        ,/*lPixel*/,)//"Descri็ใo"
TRCell():New(oSection4,"nQuant"           ,"SC6","Quantidade"      ,PesqPict("SC6","C6_QUANT"),TamSX3("C6_QUANT")[1]  ,/*lPixel*/,)//"Quantidade"
TRCell():New(oSection4,"cCodUm"           ,"SC6","Unid.Medida"     ,/*Picture*/                 ,TamSX3("C6_CODUM")[1]  ,/*lPixel*/,)//"Unid.Medida"
TRCell():New(oSection4,"cQtdaCar"         ,"SC6","Qtda. Carregada",/*Picture*/                 ,70                        ,/*lPixel*/,{||STR0010})//"Qtd. Carregada:______________________"

//NรO imprime cabe็alho das c้lulas na quebra de se็ใo.
oSection4:SetHeaderSection(.F.)

oSection3:SetUseQuery(.F.)

Return oReport

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณReportPrint บAutor  ณDavid Moraes        บ Data ณ  31/01/12 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑณDescri็ใo ณImprime o relat๓rio definido pelo usuario de acordo com as  ณฑฑ
ฑฑณ          ณse็๕es/c้lulas criadas na fun็ใo ReportDef definida acima.  ณฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function ReportPrint(oReport,aProdAgrup)

//Permite validar a impressใo do registro
oReport:Section(1):SetLineCondition({||  M1C0280Fil()})

//Define a regra de saํda do loop de impressใo das se็๕es filhas.
oReport:Section(1):SetParentFilter( {|cParam|	SC5->C5_ROTENTR == cParam }, {|| SC5->C5_ROTENTR } )

//Define a f๓rmula de relacionamento de uma se็ใo filha com sua se็ใo pai
oReport:Section(2):SetRelation({|| xFilial("SC5")+SC5->C5_ROTENTR},"SC5",7,.T.)

//Define a regra de saํda do loop de impressใo das se็๕es filhas.
oReport:Section(2):SetParentFilter( {|cParam|	SC5->C5_ROTENTR == cParam }, {|| SC5->C5_ROTENTR } )

//Define a f๓rmula de relacionamento de uma se็ใo filha com sua se็ใo pai
oReport:Section(2):Section(1):SetRelation({|| xFilial("SC6")+SC5->C5_NUM},"SC6",1,.T.)

//Define a regra de saํda do loop de impressใo das se็๕es filhas.
oReport:Section(2):Section(1):SetParentFilter( {|cParam|	SC6->C6_NUM == cParam }, {|| SC5->C5_NUM } )

//Executa a impressใo da quebra
oReport:Section(1):Print()

//Executa a impressใo da quebra
oReport:Section(2):Print()

//Salta Linha
oReport:SkipLine(1)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Resumo dos Produtos 
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
nI := 1
oReport:Section(3):Init()

oReport:PrtLeft(STR0011)//"Resumo dos produtos acumulados:"
oReport:SkipLine(1)//Salta Linha

While !oReport:Cancel() .And. nI <= Len(aProdAgrup)
	oReport:Section(3):Cell("cCodProd"):SetValue(aProdAgrup[nI][1])
	oReport:Section(3):Cell("cDesc"   ):SetValue(aProdAgrup[nI][2])
	oReport:Section(3):Cell("nQuant"  ):SetValue(aProdAgrup[nI][3])
	oReport:Section(3):Cell("cCodUm"  ):SetValue(aProdAgrup[nI][4])
	oReport:Section(3):PrintLine()
	nI++
EndDo

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณM1C0280Fil บAutor  ณDavid Moraes        บ Data ณ  31/01/12  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ A fun็ใo executa o filtro do relat๓rio                     บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function M1C0280Fil()
Local lRet       := .F.

DbSelectArea("SC5")
DbSetOrder(7)

DbSelectArea( "SA1" )
DbSetOrder( 1 )

If SC5->(DbSeek(xFilial("SC5")+MV_PAR01))
	IF DbSeek(xFilial("SA1")+SC5->C5_TRANSP)
		If SC5->C5_ROTENTR == MV_PAR01
			lRet := .T.
		EndIf		
	EndIf
EndIf

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณM1C280Set  บAutor  ณDavid Moraes       บ Data ณ  31/01/12   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Impressใo da Rota de Entrega em SetPrint.                  บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function M1C280Set()
Local lRet := .T.

SetPrint("SM1C280",STR0001,"M1C280",132,.F.,.T.) //"Relat๓rio de Roteiro de Entrega"

SetDefault()

If !Empty(MV_PAR01)
	RptStatus({|lEnd| SM1C080Imp(@lEnd)},STR0001) //"Relat๓rio de Roteiro de Entrega"
	EndPrint()
Else
	HELP(2,"",STR0012,STR0013)//"Rota nใo informada.","Favor informar rota."
	lRet := .F.
EndIf

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  SM1C080ImpบAutor  ณDavid Moraes         บ Data ณ  31/01/12   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Impressใo do roteiro de entrega                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function SM1C080Imp(lEnd)
Local aArea      := GetArea()
Local aAreaXX1   := XX1->( GetArea() )
Local aAreaSA1   := SA1->( GetArea() )
Local cTransport := ""
Local cEndereco  := ""
Local cBairro    := ""
Local cMunicipio := ""
Local cEstado    := ""
Local cTranspOld := ""
Local nLin       := 80
Local nX         := 0
Local aProdAgrup := {}
Local oSetPrint  := GetObjPrinter()

/*
  Empresa :XXXXXXXXX
  Telefone:XXXX-XXXX
  Endere็o:XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX
  
  Roteiro de Entrega de Mercadorias
  
  Transportadora:XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX 
*/

DbSelectArea("SC5")
DbSetOrder(7)
DbSeek(xFilial("SC5")+MV_PAR01)

SetRegua(RecCount()) // Total de Elementos da regua

oSetPrint:SendPrtInfo()

cFilSC5 := xFilial("SC5")
While !Eof() .And.  SC5->C5_FILIAL == cFilSC5 .And. SC5->C5_ROTENTR == MV_PAR01
	IncRegua()				// Incrementa a regua

	If  nLin > 56
		nLin := Cabec(,STR0002,"","SM1C280")//"R O T E I R O  DE  E N T R E G A"
	EndIf
    nLin++
	
	DbSelectArea( "SA1" )
	DbSetOrder( 1 )
	DbSeek(xFilial("SA1")+SC5->C5_TRANSP)

	If SC5->C5_TRANSP <> cTransport .And. !Empty(SC5->C5_TRANSP)
		cEndereco  := Alltrim(SA1->A1_END)
		cBairro    := Alltrim(SA1->A1_BAIRRO)
		cMunicipio := Alltrim(SA1->A1_MUN)
		cEstado    := Alltrim(SA1->A1_EST)
		cTransport := SC5->C5_TRANSP
		If Empty(cTranspOld)
			cTranspOld := cTransport//Transportadora principal
		EndIf
        If cTransport == cTranspOld
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณ Cabe็alho do Roteiro de Entrega
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			@ nLin,001 PSAY OemToAnsi(STR0003) + Posicione("XX1", 1, Left(SC5->C5_FILIAL,2), "XX1_DESC")//"Empresa : "
			nLin+=1
			@ nLin,001 PSAY OemToAnsi(STR0004) + Alltrim(SA1->A1_FONE)//"Telefone: "
			nLin+=1
			@ nLin,001 PSAY OemToAnsi(STR0005) + cEndereco + " - " + cBairro + " - " + cMunicipio + "/" + cEstado//"Endere็o: "
			nLin+=2
			@ nLin,001 PSAY OemToAnsi(STR0006) //"Roteiro de Entrega de Mercadorias"
			nLin+=2
			@ nLin,001 PSAY OemToAnsi(STR0007) + Alltrim(SA1->A1_NOME) // "Transportadora: "
			nLin++
			@nLin,000 PSAY __PrtThinLine()
			nLin++
		EndIf
	EndIf
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Imprime os Pedidos
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		DbSelectArea("SC5")
		cEndereco  := Alltrim(POSICIONE("SA1",1,SC5->C5_PESSOA,"A1_END"))
		cBairro    := Alltrim(POSICIONE("SA1",1,SC5->C5_PESSOA,"A1_BAIRRO"))
		cMunicipio := Alltrim(POSICIONE("SA1",1,SC5->C5_PESSOA,"A1_MUN"))
		cEstado    := POSICIONE("SA1",1,SC5->C5_PESSOA,"A1_EST")

		@ nLin,001 PSAY OemToAnsi(STR0008) + SC5->C5_NUM //"Pedido  : "
		nLin+=1
		@ nLin,001 PSAY OemToAnsi(STR0009) + SC5->C5_PESSOA+" - "+POSICIONE("SA1",1,SC5->C5_PESSOA,"A1_NOME") //"Cliente : "
		nLin+=1
		@ nLin,001 PSAY OemToAnsi(STR0005) + cEndereco + " - " + cBairro + " - " + cMunicipio + "/" + cEstado //"Endere็o: "
		nLin+=1

		DbSelectArea("SC6")
		DbSetOrder(1)
		DbSeek(xFilial("SC6")+SC5->C5_NUM)
		While !Eof() .And. SC6->C6_FILIAL == xFilial("SC6") .And. SC6->C6_NUM == SC5->C5_NUM
			nLin++
			@ nLin,001 PSAY SC6->C6_CODPROD + " " + SubStr(SC6->C6_DESCRI,1,30)
			@ nLin,050 PSAY SC6->C6_QUANT Picture PesqPict("SC6","C6_QUANT")
			@ nLin,070 PSAY SC6->C6_CODUM
			@ nLin,080 PSAY OemToAnsi(STR0010) //"Qtd. Carregada:______________________"

			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณ Grava o Array com os produtos para ser aglutinados
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			AgrupaItem(@aProdAgrup)
			
		  	SC6->(DbSkip())
		EndDo
		nLin++
		@nLin,000 PSAY __PrtThinLine()
		SC5->(DbSkip())
EndDo
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Resumo dos Produtos 
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
nLin++
@ nLin,001 PSAY	OemToAnsi(STR0011) //"Resumo dos produtos acumulados:"
nLin += 1
For nX := 1 To Len(aProdAgrup)
	nLin++
	@ nLin,001 PSAY aProdAgrup[nX][1] + " " + SubStr(aProdAgrup[nX][2],1,30)
	@ nLin,050 PSAY aProdAgrup[nX][3] Picture PesqPict("SC6","C6_QUANT")
	@ nLin,070 PSAY aProdAgrup[nX][4]
	@ nLin,080 PSAY OemToAnsi(STR0010) //"Qtd. Carregada:______________________"
Next nX

Roda()//Rodap้ do relat๓rio

//Restaura a area de trabalho
RestArea( aArea )
RestArea( aAreaXX1 )
RestArea( aAreaSA1 )

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma   AgrupaItem        ณDavid Moraes         บ Data ณ  31/01/12  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Aglutina os itens do pedido                                บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function AgrupaItem(aProdAgrup)
Local nProd := 0
Local lRet  := .T.

If(nProd := aScan(aProdAgrup, {|x| x[1] == SC6->C6_CODPROD})) > 0
	aProdAgrup[nProd][3] += SC6->C6_QUANT
Else
	aAdd(aProdAgrup,{SC6->C6_CODPROD,SC6->C6_DESCRI,SC6->C6_QUANT,SC6->C6_CODUM})
EndIf

Return lRet