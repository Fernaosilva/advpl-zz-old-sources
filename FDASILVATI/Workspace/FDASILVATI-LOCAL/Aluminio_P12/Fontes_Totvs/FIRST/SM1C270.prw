#Include "Protheus.ch"
#Include "SM1C270.CH" 
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…ao    ³ SM1C270  ³ Autor ³ Guilherme Spadaccia   ³ Data ³ 05/12/2011 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡a…o ³ Impressao da Minuta de Despacho                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function SM1C270()
Local aArea      := GetArea()
Local cPerg      := "M1C270"  
Local aPerg      := {;
					{cPerg,"01",STR0033,STR0033,STR0033,"mv_ch1","C",9,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","",""},; //nota fiscal de?
					{cPerg,"02",STR0034,STR0034,STR0034,"mv_ch2","C",9,0,0,"G","","mv_par02","","","","ZZZZZZZZZ","","","","","","","","","","","","","","","","","","","","",""},;//"Nota Fiscal Até    ?"
					{cPerg,"03",STR0035,STR0035,STR0035,"mv_ch3","C",3,0,0,"G","","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","",""},;//"Série De           ?"
					{cPerg,"04",STR0036,STR0036,STR0036,"mv_ch4","C",3,0,0,"G","","mv_par04","","","","ZZZ","","","","","","","","","","","","","","","","","","","","",""},;//"Série Até          ?"
					{cPerg,"05",STR0037,STR0037,STR0037,"mv_ch5","D",6,0,0,"G","","mv_par05","","","","'01/01/10'","","","","","","","","","","","","","","","","","","","","",""},;//"Data de Emissão De ?"
					{cPerg,"06",STR0038,STR0038,STR0038,"mv_ch6","D",6,0,0,"G","","mv_par06","","","","'01/01/15'","","","","","","","","","","","","","","","","","","","","",""},;//"Data de Emissão Até?"
					{cPerg,"07",STR0039,STR0039,STR0039,"mv_ch7","N",1,0,0,"C","","mv_par07",STR0040,STR0040,STR0040,"",STR0041,STR0041,STR0041,"","","","","","","","","","","","","","","","","",""}}//"Imprimir Itens     ?"

CreateSX1(aPerg)

Pergunte(cPerg,.F.)
If FindFunction("TRepInUse") .And. TRepInUse()
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Interface de impressão                                                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oReport:= ReportDef(cPerg)
	oReport:PrintDialog()
Else
	SetPrint("M1C270",STR0001,"M1C270",130,.F.,.T.)	//Minuta de Despacho
	SetDefault()
	RptStatus({|lEnd| PagMD(@lEnd)},STR0001)//Minuta de Despacho
	EndPrint()
EndIf



RestArea(aArea)
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ReportDef ºAutor  ³David Moraes        º Data ³  16/02/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Definicao do objeto do relatorio personalizavel e das      º±±
±±º          ³ secoes que serao utilizadas                                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ReportDef(cPerg)
Local oReport
Local aCadFil    := FWFilManut( cFilAnt )							//Array com dados da filial.
Local cFilCnpj   := AllTrim(aCadFil[3][1][4])						//CNPJ 
Local cFilNome   := aCadFil[3][1][1]								//Nome 
Local cFilEnd    := FisGetEnd(aCadFil[3][1][3])[1]				//Endereco
Local cFilNum    := FisGetEnd(aCadFil[3][1][3])[3]				//Numero 
Local cFilEst    := aCadFil[3][1][8]								//Estado
Local cFilBai    := aCadFil[3][1][9]								//Bairro
Local cFilCid    := aCadFil[3][1][7]								//Cidade
Local cFilFone   := AllTrim(Str(FisGetTel(aCadFil[3][1][5])[3],15))	//Telefone
Local cString    := ""
Local oSec1
Local oSec11
Local oSec111
Local oSec1111
Local oSec11111
Local oMarca

oReport:= TReport():New("SM1C270",STR0001,If(.F.,Nil,cPerg), {|oReport| ReportPrint(oReport)},STR0001,,,,,.F.)//"Minuta de Despacho"
oReport:SetPortrait()       //Define a orientação de página do relatório como retrato.
oReport:SetTotalInLine(.F.)//Define que o acumulador será impresso em linhas.
oReport:lHeaderVisible := .F. //Desabilita a impressão do cabeçalho
oReport:nFontBody := 8 //Aumenta o tamanho da fonte
oReport:lPrtParamPage := .F.//Imprime os parametros

DbSelectArea("SD2")
DbSetOrder(1)//D2_FILIAL+D2_DOC+D2_SERIE+D2_PESSOA+D2_TIPO+D2_ITEM
					
DbSelectArea("SF2")
DbSetOrder(6)//F2_FILIAL+DTOS(F2_EMISSAO)+F2_DOC+F2_SERIE#Emissao+Documento+Serie

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Dados da Empresa                                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oSec1:= TRSection():New(oReport,STR0051,{},)//"Dados da Empresa"
oSec1:SetTotalInLine(.F.)
oSec1:SetEditCell(.F.)//Desabilita Edicao

oSec1:SetLineStyle(.T.)//Define se imprime as células da seção em linhas

oSec1:SetBorder(1)//Define as bordas da célula - Tipo Numérico: 1-Superior,2-Inferior,3-Esquerda,4-Direita,5-Todas

TRCell():New(oSec1,"cEmpresa"         ,"SF2",STR0058,,Len(Alltrim(cFilNome))+1,/*lPixel*/,{|| Alltrim(cFilNome)},"LEFT")//"EMPRESA"
TRCell():New(oSec1,"cCnpj"            ,"SF2",STR0059,,Len(Alltrim(cFilCnpj)),/*lPixel*/,{||Alltrim(cFilCnpj)},"LEFT")//"CNPJ"
oSec1:Cell("cCnpj"  ):SetCellBreak(.T.)
TRCell():New(oSec1,"cEndereco"        ,"SF2",StrTran(STR0003,":",""),,Len(Alltrim(cFilEnd)),/*lPixel*/,{|| Alltrim(cFilEnd) },"LEFT")//"ENDERECO"
TRCell():New(oSec1,"nNumero"          ,"SF2",STR0060,,Len(Alltrim(cFilNum))+1,/*lPixel*/,{|| Alltrim(cFilNum)  }                   ,"LEFT")//"NUMERO"
TRCell():New(oSec1,"cBairro"          ,"SF2",STR0061,,Len(Alltrim(cFilBai))+1,/*lPixel*/,{|| Alltrim(cFilBai)  },"LEFT")//"BAIRRO"
TRCell():New(oSec1,"cCidade"          ,"SF2",STR0062,,Len(Alltrim(cFilCid))+6,/*lPixel*/,{|| Alltrim(cFilCid)+"/"+Alltrim(cFilEst)  },"LEFT")//"Cidade"
oSec1:Cell("cCidade"):SetCellBreak(.T.)
TRCell():New(oSec1,"cTelefone"        ,"SF2",StrTran(STR0004,":",""),,Len(Alltrim(cFilFone)),/*lPixel*/,{|| Alltrim(cFilFone)},"LEFT")//"ENDERECO"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Dados do Vendedor                                                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oSec11:= TRSection():New(oSec1,STR0052,{"SF2"},)//"Dados do Vendedor"
oSec11:SetTotalInLine(.F.)
oSec11:SetLineStyle(.T.)//Define se imprime as células da seção em linhas

TRCell():New(oSec11,"cTransp"         ,"SF2",StrTran(STR0006,":",""),PesqPict("SA1","A1_NOME" ),TamSX3("A1_NOME" )[1]+10,/*lPixel*/,{|| Alltrim(Posicione("SA1",1,SF2->F2_TRANSP,"A1_PESSOA"))+"-"+;
																																	                       Alltrim(Posicione("SA1",1,SF2->F2_TRANSP,"A1_NOME"))})//"Transportadora:"
oSec11:Cell("cTransp" ):SetCellBreak(.T.)
TRCell():New(oSec11,"cEnd"           ,"SF2",StrTran(STR0007,":",""),PesqPict("SF2","F2_TRANSP" ),TamSX3("F2_TRANSP" )[1]+100,/*lPixel*/,{|| Alltrim(Posicione("SA1",1,SF2->F2_TRANSP,"A1_END"))+" - "+;//"Endereço......:"
								   																                                                               Alltrim(Posicione("SA1",1,SF2->F2_TRANSP,"A1_BAIRRO"))+"/"+;
								   																                                                               Alltrim(Posicione("SA1",1,SF2->F2_TRANSP,"A1_EST"))})
oSec11:Cell("cEnd"    ):SetCellBreak(.T.)
TRCell():New(oSec11,"cFone"        ,"SF2",StrTran(STR0008,":",""),PesqPict("SA1","A1_FONE"   ),TamSX3("A1_FONE" )[1]  ,/*lPixel*/,{|| Alltrim(Posicione("SA1",1,SF2->F2_TRANSP,"A1_FONE"))})//"Telefone......:"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Dados do Cliente                                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oSec111:= TRSection():New(oSec11,STR0053,{"SF2"},)//"Dados do Cliente"
oSec111:SetTotalInLine(.F.)
oSec111:SetLineStyle(.T.)//Define se imprime as células da seção em linhas


TRCell():New(oSec111,"cCliente"     ,"SF2",StrTran(STR0009,":",""),PesqPict("SA1","A1_NOME"  ),TamSX3("A1_NOME" )[1]+10    ,/*lPixel*/,{||Alltrim(Posicione("SA1",1,SF2->F2_PESSOA,"A1_PESSOA"))+"-"+;
	                                                                  															                              Alltrim(Posicione("SA1",1,SF2->F2_PESSOA,"A1_NOME"))})//"Cliente.......:"
oSec111:Cell("cCliente"):SetCellBreak(.T.)
TRCell():New(oSec111,"cEnd"         ,"SF2",StrTran(STR0007,":",""),PesqPict("SF2","F2_PESSOA"  ),TamSX3("F2_PESSOA" )[1]+100,/*lPixel*/,{|| Alltrim(Posicione("SA1",1,SF2->F2_PESSOA,"A1_END"))+" - "+;//"Endereço......:"
								   																                                          			           Alltrim(Posicione("SA1",1,SF2->F2_PESSOA,"A1_BAIRRO"))+"/"+;
								   																                                                               Alltrim(Posicione("SA1",1,SF2->F2_PESSOA,"A1_EST"))})
oSec111:Cell("cEnd"    ):SetCellBreak(.T.)
TRCell():New(oSec111,"cFone"        ,"SF2",StrTran(STR0008,":",""),PesqPict("SA1","A1_FONE"    ),TamSX3("A1_FONE" )[1]      ,/*lPixel*/,{|| Alltrim(Posicione("SA1",1,SF2->F2_PESSOA,"A1_FONE"))})//"Telefone......:"
TRCell():New(oSec111,"cContato"     ,"SF2",StrTran(STR0012,":",""),PesqPict("SA1","A1_CONTATO"),TamSX3("A1_CONTATO" )[1]   ,/*lPixel*/,{|| Alltrim(Posicione("SA1",1,SF2->F2_PESSOA,"A1_CONTATO"))})//"contato:"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Cabeçalho NF                                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oSec1111:= TRSection():New(oSec111,STR0057,{"SF2"},)//"Dados NF"
oSec1111:SetTotalInLine(.F.)
oSec1111:SetLineStyle(.T.)//Define se imprime as células da seção em linhas                                                       															      

TRCell():New(oSec1111,"nValorTot"   ,"SF2",StrTran(STR0013,":",""),PesqPict("SF2","F2_VALBRUT"),TamSX3("F2_VALBRUT" )[1]    ,/*lPixel*/,{|| SF2->F2_VALBRUT},"LEFT")//"Valor Total: R$"
oSec1111:Cell("nValorTot"):SetCellBreak(.T.)
TRCell():New(oSec1111,"nFrete"      ,"SF2",StrTran(STR0014,":",""),PesqPict("SF2","F2_TPFRETE"),TamSX3("F2_TPFRETE" )[1]+3 ,/*lPixel*/,{|| IIF (SF2->F2_TPFRETE $ "0|1",STR0015,STR0016)},"LEFT")//"Frete.........:"
oSec1111:Cell("nFrete"   ):SetCellBreak(.T.)
TRCell():New(oSec1111,"cNF"         ,"SF2",StrTran(STR0017,":",""),PesqPict("SF2","F2_DOC"     ),TamSX3("F2_DOC" )[1]         ,/*lPixel*/,{|| SF2->F2_DOC}    ,"LEFT")//"Nota Fiscal...:"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Cabeçalho dos Produtos                                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oSec11111:= TRSection():New(oSec1111,STR0054,{"SD2"},)//"Produtos"
oSec11111:SetTotalInLine(.F.)
oSec11111:SetLineStyle(.F.)//Define se imprime as células da seção em linhas        

TRCell():New(oSec11111,"cCodProd"           ,"SD2",STR0042,PesqPict("SD2","D2_CODPROD"  ),TamSX3("D2_CODPROD" )[1]     ,/*lPixel*/,{|| Alltrim(SD2->D2_CODPROD)}                          ,"LEFT")//"Código
TRCell():New(oSec11111,"cDescProd"          ,"SD2",STR0043,PesqPict("SD2","D2_CODPROD"  ),TamSX3("D2_CODPROD" )[1]     ,/*lPixel*/,{|| Substr(Alltrim(SD2->D2_DESCRI),1,22)}            ,"LEFT")//"Descrição"
TRCell():New(oSec11111,"nQuantProd"         ,"SD2",STR0044,PesqPict("SD2","D2_QUANT"    ),TamSX3("D2_QUANT"   )[1]      ,/*lPixel*/,{|| SD2->D2_QUANT}                                      ,"RIGHT",,"RIGHT")//"Quantidade"
TRCell():New(oSec11111,"nPesoLiq"           ,"SD2",STR0045,PesqPict("SB1","B1_PESLIQ"   ),TamSX3("B1_PESLIQ"  )[1]     ,/*lPixel*/,{||  Posicione("SB1",1,SD2->D2_CODPROD,"B1_PESLIQ")} ,"RIGHT",,"RIGHT")//"Peso Líquido"
TRCell():New(oSec11111,"nPesoBrut"          ,"SD2",STR0046,PesqPict("SB1","B1_PESO"     ),TamSX3("B1_PESO"  )[1]        ,/*lPixel*/,{|| Posicione("SB1",1,SD2->D2_CODPROD,"B1_PESO")}   ,"RIGHT",,"RIGHT")//"Peso Bruto"

TRCell():New(oSec11111,"cMarca"             ,"SF2",STR0047,PesqPict("SF2","F2_MARCA"      ),TamSX3("F2_MARCA"    )[1]    ,/*lPixel*/,{|| SF2->F2_MARCA}  ,"LEFT")//"Marca"
TRCell():New(oSec11111,"nQuant"             ,"SF2",STR0048,PesqPict("SF2","F2_QTDVOL"     ),TamSX3("F2_QTDVOL"  )[1]    ,/*lPixel*/,{|| SF2->F2_QTDVOL} ,"RIGHT",,"RIGHT")//"Quantidade"
TRCell():New(oSec11111,"cEspecie"           ,"SF2",STR0049,PesqPict("SF2","F2_ESPVOL"     ),TamSX3("F2_ESPVOL"  )[1]    ,/*lPixel*/,{|| SF2->F2_ESPVOL} ,"RIGHT",,"RIGHT")//"Especie"
TRCell():New(oSec11111,"nPeso"              ,"SF2",STR0050,PesqPict("SF2","F2_PESBRUT"     ),TamSX3("F2_PESBRUT" )[1]   ,/*lPixel*/,{|| SF2->F2_PESBRUT},"RIGHT",,"RIGHT")//"Especie"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Declaracao de recebimento                                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oMarca:= TRSection():New(oSec11111,STR0055,{"SD2"},)//"Recebimento"
oMarca:SetTotalInLine(.F.)
oMarca:SetLineStyle(.T.)//Define se imprime as células da seção em linhas    

TRCell():New(oMarca,"cMarca"             ,"SF2",StrTran(STR0022,":",""),PesqPict("SF2","F2_MARCA"     ),TamSX3("F2_MARCA" )[1]          ,/*lPixel*/,{|| SF2->F2_MARCA},"LEFT")//"Marca.........:"
oMarca:Cell("cMarca"  ):SetCellBreak(.T.)
TRCell():New(oMarca,"nQuant"             ,"SF2",StrTran(STR0023,":",""),PesqPict("SF2","F2_QTDVOL"    ),TamSX3("F2_QTDVOL" )[1]         ,/*lPixel*/,{|| SF2->F2_QTDVOL},"LEFT")//"Qtd. Vols.....:"
oMarca:Cell("nQuant"  ):SetCellBreak(.T.)
TRCell():New(oMarca,"cEspecie"           ,"SF2",StrTran(STR0024,":",""),PesqPict("SF2","F2_ESPVOL"    ),TamSX3("F2_ESPVOL" )[1]         ,/*lPixel*/,{|| SF2->F2_ESPVOL},"LEFT")//"Especie Vols..:"
oMarca:Cell("cEspecie"):SetCellBreak(.T.)
TRCell():New(oMarca,"nPesoTot"           ,"SF2",StrTran(STR0025,":",""),PesqPict("SF2","F2_PESBRUT"   ),TamSX3("F2_PESBRUT" )[1]        ,/*lPixel*/,,"LEFT")//"Peso Total....:"
oMarca:Cell("nPesoTot"):SetCellBreak(.T.)
TRCell():New(oMarca,"nValorBrut"         ,"SF2",StrTran(STR0026,":",""),PesqPict("SF2","F2_VALBRUT"   ),TamSX3("F2_VALBRUT" )[1]        ,/*lPixel*/,{|| SF2->F2_VALBRUT},"LEFT")//"Valor Total: R$"

Return oReport

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ReportPrintºAutor ³David Moraes        º Data ³    17/02/12 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³Descrição ³Imprime o relatorio definido pelo usuario de acordo com as  ³±±
±±³          ³secoes/celulas criadas na função ReportDef definida acima.  ³±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ReportPrint(oReport)
Local oSec1      := oReport:Section(1)
Local oSec11     := oSec1:Section(1)
Local oSec111    := oSec11:Section(1)
Local oSec1111   := oSec111:Section(1)
Local oSec11111  := oSec1111:Section(1)
Local oMarca     := oSec11111:Section(1)
Local nPesoTot   := 0
Local cFiltro    := "SF2->F2_FILIAL            =='" + xFilial("SF2") + "'" +;
					  ".And.SF2->F2_DOC          >='" + mv_par01        + "'" +;
			          ".And.SF2->F2_DOC          <='" + mv_par02        + "'" +;
			          ".And.SF2->F2_SERIE        >='" + mv_par03        + "'" +;
			          ".And.SF2->F2_SERIE        <='" + mv_par04        + "'" +;
			          ".And.DtoS(SF2->F2_EMISSAO)>='" + DtoS(mv_par05) + "'" +;
			          ".And.DtoS(SF2->F2_EMISSAO)<='" + DtoS(mv_par06) + "'"

SF2->( DbSetFilter({|| &cFiltro },cFiltro)  ) 
SF2->( DbGoTop() )

While !oReport:Cancel() .And. !Eof()
	
	oSec1:Init()
	oSec1:PrintLine()
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Dados da Empresa                                                        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oReport:SkipLine(2)	
	oReport:PrtCenter(STR0002)//"M  I  N  U  T  A     D  E     D E S P A C H O"
	oReport:SkipLine(2)
	oReport:ThinLine()
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Dados do Vendedor                                                       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	oSec11:Init()
	oSec11:PrintLine()
	oReport:SkipLine(1)
	oReport:ThinLine()
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Dados do Cliente                                                        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oSec111:Init()
	
	If Empty(Alltrim(Posicione("SA1",1,SF2->F2_PESSOA,"A1_CONTATO")))
		oSec111:Cell("cContato"):Disable()
	EndIf
	
	oSec111:PrintLine()
	oReport:SkipLine(1)
	oReport:ThinLine()	
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Desabilita as celular                                                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If mv_par07 == 2//Imprimir Itens = SIM
		oSec1111:Cell("nValorTot"    ):Disable()
		oSec11111:Cell("cMarca"      ):Disable()
		oSec11111:Cell("nQuant"      ):Disable()
		oSec11111:Cell("cEspecie"    ):Disable()
		oSec11111:Cell("nPeso"       ):Disable()
	Else
		oSec11111:Cell("cCodProd"    ):Disable()
		oSec11111:Cell("cDescProd"   ):Disable()
		oSec11111:Cell("nQuantProd"  ):Disable()
		oSec11111:Cell("nPesoLiq"    ):Disable()
		oSec11111:Cell("nPesoBrut"   ):Disable()
		
		oMarca:Cell("cMarca"     ):Disable()
		oMarca:Cell("nQuant"     ):Disable()
		oMarca:Cell("cEspecie"   ):Disable()
		oMarca:Cell("nPesoTot"   ):Disable()
		oMarca:Cell("nValorBrut" ):Disable()
	EndIf
	
	oSec1111:Init()
	oSec1111:PrintLine()
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Cabeçalho dos Produtos                                                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oSec11111:Init()
	If SD2->( DbSeek(xFilial("SD2")+SF2->F2_DOC+SF2->F2_SERIE) )	
		While !oReport:Cancel() .And. !SD2->( EOF() ) .And.  SD2->D2_DOC == SF2->F2_DOC;
		                                                    .And. SD2->D2_SERIE == SF2->F2_SERIE		
			nPesoTot += Posicione("SB1",1,SD2->D2_CODPROD,"B1_PESO") * SD2->D2_QUANT
			
			oSec11111:SetRelation({|| xFilial( "SD2" )+SF2->F2_DOC+SF2->F2_SERIE},"SD2",1,.T.)
			oSec11111:PrintLine()			
			SD2->( DbSkip() )
		EndDo		
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Quando o MV_PAR07 = SIM sera utilizada a section oMarca para a impressao  ³
	//|	em linhas                                                                 ³ 
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oMarca:Init()
	oMarca:SetRelation({|| xFilial( "SD2" )+SF2->F2_DOC+SF2->F2_SERIE},"SD2",1,.T.)
	oMarca:SetParentFilter( {|cParam| SD2->D2_DOC+SD2->D2_SERIE == cParam }, {|| SF2->F2_DOC+SF2->F2_SERIE } )
	TRPosition():New(oMarca,"SD2",1,{|| xFilial( "SD2" )+SF2->F2_DOC+SF2->F2_SERIE})
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Peso Total                                                              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oMarca:Cell("nPesoTot"):SetValue(nPesoTot)
	oMarca:PrintLine()
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Declaracao de recebimento                                               ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cData := Transform(DToC(dDataBase()),"@E 99/99/9999")  
	oReport:SkipLine(2)
	oReport:PrintText("Data: "+cData)
	oReport:PrintText(STR0028+":"+Space(2)+Replicate(".", 50),,800)//"Remetente"
	oReport:SkipLine(2)
	oReport:PrintText(STR0029)//"Declaro ter recebido o(s) volume(s) desta minuta"
	oReport:SkipLine(2)
	oReport:PrintText(STR0056)//"Data: __/__/__"
	oReport:PrintText(STR0030+":"+Space(2)+Replicate(".", 50),,800)
	oReport:SkipLine(2)
	oReport:PrintText(STR0031,,800)//"Nr. RG...: ___________________________"
	oReport:SkipLine(1)
	oReport:PrintText(STR0032,,800)//"Nr. Placa: ___________________________"
	
	//Fim da Pagina
	oReport:EndPage()
	//Nova Pagina
	oReport:SetStartPage(.T.)	
	
	//Finaliza a impressao de todas as Secoes
	oSec1:Finish()
	oSec11:Finish()
	oSec111:Finish()
	oSec1111:Finish()
	oSec11111:Finish()
	oMarca:Finish()
	
	//Limpa a variavel
	nPesoTot := 0
	
	DbSkip()	
EndDo

SF2->( DbClearFilter() )

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…ao    ³ PagMD    ³ Autor ³ Guilherme Spadaccia   ³ Data ³ 05/12/2011 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡a…o ³ Verifica quais titulos serao impressos, de acordo com os     ³±±
±±³          ³ perguntes. Para cada chamada da funcao ImpMD() uma nova      ³±±
±±³          ³ pagina de relatorio sera criada.                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PagMD()
Local cFiltro       := ""
Private oSetPrint  := GetObjPrinter()
SetRegua(LastRec())
oSetPrint:SendPrtInfo()

DbSelectArea("SD2")
DbSetOrder(1)//D2_FILIAL+D2_DOC+D2_SERIE+D2_PESSOA+D2_TIPO+D2_ITEM

DbSelectArea("SF2")
DbSetOrder(6)//F2_FILIAL+DTOS(F2_EMISSAO)+F2_DOC+F2_SERIE#Emissao+Documento+Serie
DbSeek(xFilial("SF2")+DTOS(mv_par05)+mv_par01,.T.)

cFiltro := "SF2->F2_FILIAL            =='" + xFilial("SF2") + "'" +;
			".And.SF2->F2_DOC          >='" + mv_par01        + "'" +;
			".And.SF2->F2_DOC          <='" + mv_par02        + "'" +;
			".And.SF2->F2_SERIE        >='" + mv_par03        + "'" +;
			".And.SF2->F2_SERIE        <='" + mv_par04        + "'" +;
			".And.DtoS(SF2->F2_EMISSAO)>='" + DtoS(mv_par05) + "'" +;
			".And.DtoS(SF2->F2_EMISSAO)<='" + DtoS(mv_par06) + "'"

SF2->( DbSetOrder( 6 ) )
SF2->( dbSetFilter({|| &cFiltro },cFiltro)  ) 
SF2->( dbGoTop() )

While SF2->(!Eof())

	ImpMD()//Imprime a Minuta de Despacho 
	
	SF2->( DbSkip() )
EndDo

SF2->( DbClearFilter() )

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…ao    ³ ImpMD    ³ Autor ³ Guilherme Spadaccia   ³ Data ³ 05/12/2011 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡a…o ³ Imprime a Minuta de Despacho                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ImpMD()
Local nLin       := 0
Local aCadFil    := FWFilManut( cFilAnt )							//Array com dados da filial.
Local cFilCnpj   := AllTrim(aCadFil[3][1][4])						//CNPJ 
Local cFilNome   := aCadFil[3][1][1]								//Nome 
Local cFilEnd    := FisGetEnd(aCadFil[3][1][3])[1]					//Endereco
Local cFilNum    := FisGetEnd(aCadFil[3][1][3])[3]					//Numero 
Local cFilEst    := aCadFil[3][1][8]								//Estado
Local cFilBai    := aCadFil[3][1][9]								//Bairro
Local cFilCid    := aCadFil[3][1][7]								//Cidade
Local cFilFone   := AllTrim(Str(FisGetTel(aCadFil[3][1][5])[3],15))	//Telefone
Local nPesTot    := 0
Local nPeso      := 0
Local aDados     := {}

DbSelectArea("SB1")
DbSetOrder(1)

nLin := 2
nLin++
@ nLin,02 PSAY  Alltrim(cFilNome) + " - CNPJ: " + Alltrim(cFilCnpj) 
nLin++
@ nLin,02 PSAY  STR0003 + Alltrim(cFilEnd) + ", " +;
	 			Alltrim(cFilNum) + " - " + Alltrim(cFilBai) +;
	 			" - " + Alltrim(cFilCid) + "/" + cFilEst //endereco
nLin++
@ nLin,02 PSAY  STR0004 + Alltrim(cFilFone) //telefone
nLin+=3
@ nLin,43 PSAY STR0002 //"M  I  N  U  T  A     D  E     D E S P A C H O" 
nLin++
@ nLin,43 PSAY STR0005 //"=============================================" 
nLin+=2
@ nLin,1  PSAY Replicate("_", 120)
nLin+=2
@ nLin,2  PSAY STR0006 //"Transportadora:" 
aDados := M1C270DADO(SF2->F2_TRANSP)
@ nLin,18 PSAY aDados[1]
nLin++
@ nLin,2  PSAY STR0007 //"Endereço......:"
@ nLin,18 PSAY aDados[2]
nLin++
@ nLin,2  PSAY STR0008 //"Telefone......:"
@ nLin,18 PSAY Iif(!Empty(aDados[4]),aDados[3] + "   " + "Contato: " + aDados[4], aDados[4])
nLin++ 
@ nLin,1  PSAY Replicate("_", 120)
nLin+=2
@ nLin,2  PSAY STR0009 //"Cliente.......:"
aDados := M1C270DADO(SF2->F2_PESSOA)
@ nLin,18 PSAY aDados[1]
nLin++
@ nLin,2  PSAY STR0010 //"Endereço......:"
@ nLin,18 PSAY aDados[2]
nLin++
@ nLin,2  PSAY STR0011 //"Telefone......:"
@ nLin,18 PSAY  Iif(!Empty(aDados[4]),aDados[3] + "   " + STR0012 + aDados[4], aDados[4]) //contato:
nLin++ 
@ nLin,1  PSAY Replicate("_", 120)
nLin+=2
If mv_par07 == 1
	@ nLin,2  PSAY STR0013 //"Valor Total: R$"
	@ nLin,19 PSAY Transform(SF2->F2_VALBRUT,"@E 99,999,999.99") 
	nLin++
	@ nLin,2  PSAY STR0014 //"Frete.........:"
	If SF2->F2_TPFRETE $ "0|1"
		@ nLin,18 PSAY STR0015 //"CIF"
	Else
		@ nLin,18 PSAY STR0016 //"FOB"
	EndIf
	nLin++
	@ nLin,2  PSAY STR0017 //"Nota Fiscal...:"
	@ nLin,18 PSAY Alltrim(SF2->F2_DOC)
	nLin+=2
	@ nLin,2  PSAY STR0018 //"Marca                Quantidade  Especie                 Peso"
	nLin++
	@ nLin,2  PSAY SF2->F2_MARCA
	@ nLin,27 PSAY SF2->F2_QTDVOL
	@ nLin,35 PSAY SF2->F2_ESPVOL
	@ nLin,56 PSAY Transform(SF2->F2_PESBRUT,"@E 99,999,999.9999")
Else
	@ nLin,2  PSAY STR0019 //"Frete.........:"
	If SF2->F2_TPFRETE $ "0|1"
		@ nLin,18 PSAY STR0015 //"CIF"
	Else
		@ nLin,18 PSAY STR0016 //"FOB"
	EndIf
	nLin++
	@ nLin,2  PSAY STR0020 //"Nota Fiscal...:"
	@ nLin,18 PSAY Alltrim(SF2->F2_DOC)
	nLin+=2
	@ nLin,2  PSAY STR0021 //"Código          Descrição                 Quantidade   Peso Liquido    Peso Bruto"
	nLin++
	If SD2->( DbSeek(xFilial("SD2")+SF2->F2_DOC+SF2->F2_SERIE) )
		While !SD2->( EOF() )
			If SD2->D2_DOC == SF2->F2_DOC .And. SD2->D2_SERIE == SF2->F2_SERIE 
				@ nLin,2   PSAY Alltrim(SD2->D2_CODPROD)
				@ nLin,18  PSAY Substr(Alltrim(SD2->D2_DESCRI),1,22)
				@ nLin,41  PSAY Transform(SD2->D2_QUANT, "@E 99,999,999.99")
				@ nLin,58  PSAY Transform(Posicione("SB1",1,SD2->D2_CODPROD,"B1_PESLIQ"), "@E 999,999.999")
				 nPeso := Posicione("SB1",1,SD2->D2_CODPROD,"B1_PESO")
				@ nLin,72  PSAY Transform(nPeso, "@E 999,999.999")
				nPesTot += nPeso * SD2->D2_QUANT
				nLin++
			EndIf
			SD2->( DbSkip() )
		End Do
	nLin+= 3
	@ nLin,2  PSAY STR0022 //"Marca.........:"
	@ nLin,18 PSAY SF2->F2_MARCA
	nLin++
	@ nLin,2  PSAY STR0023 //"Qtd. Vols.....:"
	@ nLin,18 PSAY SF2->F2_QTDVOL
	nLin++
	@ nLin,2  PSAY STR0024 //"Especie Vols..:"
	@ nLin,18 PSAY SF2->F2_ESPVOL
	nLin++
	@ nLin,2  PSAY STR0025 //"Peso Total....:"
	@ nLin,18 PSAY nPesTot
	nLin++
	@ nLin,2  PSAY STR0026 //"Valor Total: R$"
	@ nLin,19 PSAY Alltrim(Transform(SF2->F2_VALBRUT,"@E 99,999,999,999.99")) 
	EndIf
EndIf
nLin+=4
@ nLin,2  PSAY dDataBase()
@ nLin,56 PSAY Replicate(".", 50)
nLin++
@ nLin,3  PSAY STR0027 //"Data"
@ nLin,77 PSAY STR0028 //"Remetente"
nLin+=4
@ nLin,2  PSAY STR0029 //"Declaro ter recebido o(s) volume(s) desta minuta"
nLin+=2
@ nLin,2  PSAY "__/__/__" 
@ nLin,56 PSAY Replicate(".", 50)
nLin++
@ nLin,3  PSAY STR0027 //"Data"
@ nLin,70 PSAY STR0030 //"Assinatura do Recebedor"
nLin+=3
@ nLin,56 PSAY STR0031 //"Nr. RG...: ___________________________"
nLin+=2
@ nLin,56 PSAY STR0032 //"Nr. Placa: ___________________________"
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…ao    ³M1C270DADO³ Autor ³ Guilherme Spadaccia   ³ Data ³ 05/12/2011 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡a…o ³ Funcao para retornar dados do cliente e do fornecedor.       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function M1C270DADO(cPessoa)
Local cRetAux    := ""
Local aRet       := {}

cRetAux := Alltrim(Posicione("SA1",1,cPessoa,"A1_END"))
cRetAux += " - "
cRetAux += Alltrim(SA1->A1_BAIRRO)
cRetAux += "/"
cRetAux += Alltrim(SA1->A1_EST)

Aadd(aRet,Alltrim(SA1->A1_PESSOA)+ " - " + Alltrim(SA1->A1_NOME) )
Aadd(aRet,cRetAux)
Aadd(aRet,Alltrim(SA1->A1_FONE))
Aadd(aRet,Alltrim(SA1->A1_CONTATO))

Return aRet