#INCLUDE "sm4c040.ch" 
#Include "Protheus.ch" 
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o     ³ sm4c040  ³ Autor ³ Fluvio                ³ Data ³08.07.2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o  ³ Relatorio de Comissao de vendedor NOVO                     ³±±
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
Function sm4c040()
Local cPerg      := "M4C040"
Local aStru      := {}
Local aPerg      := {;
						{cPerg,"01","Data Emiss NF De   ?","¨Consid.desde Fch. ?","Consider From Date ?","mv_ch1","D",8,0,0,"G","","mv_par01","","","","'01/01/10'","","","","","","","","","","","","","","","","","","","","",""},;
						{cPerg,"02","Data Emiss NF Ate  ?","¨Hasta la Fecha    ?","To Date            ?","mv_ch2","D",8,0,0,"G","","mv_par02","","","","'31/12/10'","","","","","","","","","","","","","","","","","","","","",""},;
						{cPerg,"03","Do Vendedor        ?","¨De Vendedor       ?","From Sls.Represent.?","mv_ch3","C",6,0,0,"G","","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","","SAV"},;
						{cPerg,"04","Ate o Vendedor     ?","¨A Vendedor        ?","To Sales Represent.?","mv_ch4","C",6,0,0,"G","","mv_par04","","","","ZZZZZZ","","","","","","","","","","","","","","","","","","","","","SAV"},;
						{cPerg,"05","Qual moeda         ?","¨Cual moneda       ?","Which currency     ?","mv_ch5","N",1,0,1,"C","","mv_par05","","","",'&GetMv("MV_MOEDA1")',"","","","",'&GetMv("MV_MOEDA2")',"","","","",'&GetMv("MV_MOEDA3")',"","","","",'&GetMv("MV_MOEDA4")',"","","","",'&GetMv("MV_MOEDA5")',""},;
						{cPerg,"06","Tipo de Comissão   ?","¨Tipo de Comisión  ?","Type of Commission ?","mv_ch6","N",1,0,1,"C","","mv_par06","Geradas","Creación","Generated","","","Previstas","Siempre","Provided","","","Pagas","Pagado","Paid","","","Todas","Todo","All","","","","","","",""},;
						{cPerg,"07","Data comissao De   ?",""                    ,""                    ,"mv_ch7","D",8,0,1,"G","","mv_par07","","","","'01/01/10'","","","","","","","","","","","","","","","","","","","","",""},;
						{cPerg,"08","Data comissao Ate  ?",""                    ,""                    ,"mv_ch8","D",8,0,1,"G","","mv_par08","","","","'31/12/10'","","","","","","","","","","","","","","","","","","","","",""},;
						{cPerg,"09","Imprime resumo     ?","Imprime resumo     ?","Imprime resumo     ?","mv_ch9","N",1,0,0,"C","","mv_par09","Nao","Nao","Nao","","","Sim","Sim","Sim","","","","","","","","","","","","","","","","",""},;
						{cPerg,"10","Layout do relatorio?","Layout do relatorio?","Layout do relatorio?","mv_ch10","N",1,0,0,"C","","mv_par10","Layout 1","Layout 1","Layout 1","","","Layout 2","Layout 2","Layout 2","","","","","","","","","","","","","","","","",""},;
						{cPerg,"11","Produto inicial    ?","Produto inicial    ?","Produto inicial    ?","mv_ch11","C",15,0,0,"G","","mv_par11","","","","","","","","","","","","","","","","","","","","","","","","","SB1"},;
						{cPerg,"12","Produto final      ?","Produto final      ?","Produto final      ?","mv_ch12","C",15,0,0,"G","","mv_par12","","","","ZZZZZZZZZZZZZZZ","","","","","","","","","","","","","","","","","","","","","SB1"},;
						{cPerg,"13","Apenas baixados    ?","Apenas baixados    ?","Apenas baixados    ?","mv_ch13","N",1,0,1,"C","","mv_par13","Nao","Nao","Nao","","","Sim","Sim","Sim","","","","","","","","","","","","","","","","",""};
						}
Static cIndex	:= CriaTrab(,.F.)
//Para customização, caso cliente queira pegar dados da tabela temporária
Private cTabela := cIndex
Static aTotVend := {}
Static aRecsSE3 := {}
CreateSX1(aPerg)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria arquivo temporario para processamento           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aAdd(aStru,{"FILIAL"     ,"C",4,0})
aAdd(aStru,{"NUMERO"     ,"C",Len(SD1->D1_DOC),0})
aAdd(aStru,{"SERIE"      ,"C",3,0})
aAdd(aStru,{"PARCELA"    ,"C",2,0})
aAdd(aStru,{"VENDEDOR"   ,"C",6,0})
aAdd(aStru,{"DESCNOME"   ,"C",25,0})
aAdd(aStru,{"PESSOA"     ,"C",6,0})
aAdd(aStru,{"NOME"       ,"C",30,0})
aAdd(aStru,{"EMISSAO"    ,"D",8,0})
aAdd(aStru,{"EMISSAONF"  ,"D",8,0})
aAdd(aStru,{"BAIXA"      ,"D",8,0})
AAdd(aStru,{"PEREMISSAO" ,"N",6,2})
aAdd(aStru,{"PERBAIXA"   ,"N",6,2})
aAdd(aStru,{"PEDIDO"     ,"C",6,0})
aAdd(aStru,{"BASE"       ,"N",14,2}) 
aAdd(aStru,{"PERC"       ,"N",6,2}) 
aAdd(aStru,{"COMISS"     ,"N",14,2}) 
aAdd(aStru,{"SITUACAO"   ,"C",8,0})
aAdd(aStru,{"TIPO"       ,"C",3,0})
aAdd(aStru,{"PRODUTO"    ,"C",25,0})
aAdd(aStru,{"TIPOCOMI"   ,"C",1,0})
aAdd(aStru,{"CTRCOM"     ,TypeSX3("E3_CTRCOM"),TamSX3("E3_CTRCOM")[1],TamSX3("E3_CTRCOM")[2]})
aAdd(aStru,{"FILORIG"    ,"C",4,0})
DbCreate(cIndex,aStru)
DbUseArea(.T.,,cIndex,cIndex,.F.,.F.)
IndRegua(cIndex,cIndex,"FILIAL+VENDEDOR+NUMERO+SERIE+PARCELA+TIPOCOMI+PEDIDO+SITUACAO+TIPO")

If FindFunction("TRepInUse") .And. TRepInUse()
	If Pergunte(cPerg,.T.)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Interface de impressão                                                  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		oReport:= ReportDef(cPerg)
		oReport:PrintDialog()
	EndIf
Else
	Pergunte(cPerg,.T.)
	
	M4C040Set(cPerg)//Impressão da Rota de Entrega em SetPrint.
		
EndIf

//Exclui tabela temporária
DbSelectArea(cIndex)
DbCloseArea()
FErase(cIndex+GetDbExtension())
FErase(cIndex+OrdBagExt())
	
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ReportDef ºAutor  ³David Moraes        º Data ³  31/01/12   º±±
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
Local oSec1
Local oSec2
Local oSec3
Local oSec4
Local oSec5
Local nLayout := MV_PAR10

oReport:= TReport():New("SM4C040",STR0001,If(.F.,Nil,cPerg), {|oReport| ReportPrint(oReport, nLayout)},STR0001,,,,,.F.)//"Relatório de Comissões"

If mv_par10 == 1
	oReport:SetPortrait()       //Define a orientação de página do relatório como retrato.
Else 
	oReport:SetLandscape()      //Define a orientação de página do relatório como paisagem.	
EndIf

oReport:SetTotalInLine(.F.)//Define que o acumulador será impresso em linhas.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Vendedor                                                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oSec1:= TRSection():New(oReport,STR0041,{"SA1"},,,,,,)//"Vendedor"
oSec1:SetTotalInLine(.F.)

TRCell():New(oSec1,"cVendedor"          ,cIndex,StrTran(STR0015,":","") ,/*Picture*/,TamSX3("F2_VEND1")[1]+3,/*lPixel*/,)//"Vendedor : "
TRCell():New(oSec1,"cNomeVend"          ,cIndex," "                        ,/*Picture*/,TamSX3("A1_NOME")[1]   ,/*lPixel*/,)//"Nome : "
oSec1:Cell("cNomeVend"):SetCellBreak(.T.)

oSec1:SetLineStyle(.T.)
//NÃO imprime cabeçalho das células na quebra de seção.
oSec1:SetHeaderSection(.F.)
oSec1:SetUseQuery(.F.) // Novo compomente tReport para adcionar campos de usuario no relatorio qdo utiliza query
	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Documento Layout 01                                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//Seção filha
oSec2:= TRSection():New(oReport,STR0044,{"SF2"},,,,,,.F.)//"Documento Layout 1"
oSec2:SetTotalInLine(.F.)
oSec2:SetLineStyle(.T.)

TRCell():New(oSec2,"cNum"                   ,"SF2",STR0002                   ,PesqPict("SF2","F2_DOC"        ),TamSX3("F2_DOC")[1]    ,/*lPixel*/,)//"Numero"
TRCell():New(oSec2,"nColuna1"               ,"SF2","",,2,/*lPixel*/,,,,)
TRCell():New(oSec2,"cSerie"                 ,"SF2",STR0030                   ,PesqPict("SF2","F2_SERIE"      ),TamSX3("F2_SERIE")[1] ,/*lPixel*/,)//"Série"
TRCell():New(oSec2,"nColuna2"               ,"SF2","",,2,/*lPixel*/,,,,)
TRCell():New(oSec2,"cDtEmiss"               ,"SF2",StrTran(STR0020,":",""),PesqPict("SF2","F2_EMISSAO"    ),TamSX3("F2_EMISSAO")[1],/*lPixel*/,,"RIGHT",,"RIGHT")//"Emissão"
TRCell():New(oSec2,"nColuna3"               ,"SF2","",,2,/*lPixel*/,,,,)
TRCell():New(oSec2,"nColuna4"               ,"SF2","",,2,/*lPixel*/,,,,)
TRCell():New(oSec2,"cComiss"                ,"SF2",StrTran(STR0021,":",""),PesqPict("SF2","F2_COMIS1"      ),TamSX3("F2_COMIS1")[1] ,/*lPixel*/,,"RIGHT",,"RIGHT")//"Comissão: "
TRCell():New(oSec2,"cPercEmiss"             ,"SF2",StrTran(STR0022,":",""),PesqPict("SF2","F2_PEMISS1"     ),TamSX3("F2_PEMISS1")[1],/*lPixel*/,,"RIGHT",,"RIGHT")//"% Emissão: "
TRCell():New(oSec2,"nColuna5"               ,"SF2","",,2,/*lPixel*/,,,,)
TRCell():New(oSec2,"cPercBaixa"             ,"SF2",StrTran(STR0027,":",""),PesqPict("SF2","F2_PBAIXA1"     ),TamSX3("F2_PBAIXA1")[1],/*lPixel*/,,"RIGHT",,"RIGHT")//"% Baixa"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Gerado/Pago/Prev                                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//Seção Neto
oSec3:= TRSection():New(oReport,STR0042,{"SE1","SE3"},,,,,,.T.)//"Gerado/Pago/Prev"
oSec3:SetTotalInLine(.F.)

TRCell():New(oSec3,"nNumero"         ,cIndex,STR0002,PesqPict("SE3","E3_NUM"        ),TamSX3("E3_NUM")[1]       ,/*lPixel*/,{||(cIndex)->NUMERO},,.T.)//"NUMERO"
TRCell():New(oSec3,"cSerie"          ,cIndex,STR0030,PesqPict("SF2","F2_SERIE"      ),TamSX3("F2_SERIE")[1]     ,/*lPixel*/,{||(cIndex)->SERIE},,.T.)//"SERIE"
TRCell():New(oSec3,"cParc"           ,cIndex,STR0003,PesqPict("SE3","E3_PARCELA"    ),TamSX3("E3_PARCELA")[1]  ,/*lPixel*/,{||(cIndex)->PARCELA},,.T.)//"PARCELA"
TRCell():New(oSec3,"cCodPes"         ,cIndex,STR0005,PesqPict("SE3","E3_PESSOA"     ),TamSX3("E3_PESSOA")[1]   ,/*lPixel*/,{||(cIndex)->PESSOA},,.T.)//"PESSOA"			    
TRCell():New(oSec3,"cDescNome"       ,cIndex,STR0006, ,25                          ,/*lPixel*/,{||(cIndex)->DESCNOME},,.T.)//"NOME"
TRCell():New(oSec3,"cPercEmis"       ,cIndex,STR0033,PesqPict("SF2","F2_PEMISS1"    ),TamSX3("F2_PEMISS1")[1]+5,/*lPixel*/,{||(cIndex)->PEREMISSAO},"RIGHT",.T.,"RIGHT")//"% EMISSAO"
TRCell():New(oSec3,"cPercBaix"       ,cIndex,STR0034,PesqPict("SF2","F2_PBAIXA1"    ),TamSX3("F2_PBAIXA1")[1]  ,/*lPixel*/,{||(cIndex)->PERBAIXA},"RIGHT",.T.,"RIGHT")//"% BAIXA"
TRCell():New(oSec3,"cDtEmiss"        ,cIndex,IIF(MV_PAR10==1,STR0007,STR0031),;
                                                             PesqPict("SF2","F2_EMISSAO"    ),TamSX3("F2_EMISSAO")[1],/*lPixel*/,{||DTOC((cIndex)->EMISSAO)},"RIGHT",.T.,"RIGHT")//"EMISSAO"//"DT COMISS"
TRCell():New(oSec3,"cEmissNF"        ,cIndex,STR0035,PesqPict("SF2","F2_EMISSAO"    ),TamSX3("F2_EMISSAO")[1] ,/*lPixel*/,{||DTOC((cIndex)->EMISSAONF)},"RIGHT",.T.,"RIGHT")//"EMISSAO NF"
TRCell():New(oSec3,"cDtBaixa"        ,cIndex,STR0032,PesqPict("SE3","E3_DATA"       ),TamSX3("E3_DATA")[1]      ,/*lPixel*/,{||DTOC((cIndex)->BAIXA)},,.T.)//"BAIXA"//"PAGTO COMISS"  															
TRCell():New(oSec3,"cPedido"         ,cIndex,STR0009,PesqPict("SC9","C9_PEDIDO"     ),TamSX3("C9_PEDIDO")[1]   ,/*lPixel*/,{||(cIndex)->PEDIDO},,.T.)//"PEDIDO"
TRCell():New(oSec3,"nValBase"        ,cIndex,STR0023,PesqPict("SE3","E3_BASE"       ),TamSX3("E3_BASE")[1]      ,/*lPixel*/,{||(cIndex)->BASE},"RIGHT",.T.,"RIGHT")//"BASE"
TRCell():New(oSec3,"cPerc"           ,cIndex,STR0024,PesqPict("SE3","E3_PORC"       ),TamSX3("E3_PORC")[1]      ,/*lPixel*/,{||(cIndex)->PERC},,.T.)//"% PERC"
TRCell():New(oSec3,"nValComiss"      ,cIndex,STR0025,PesqPict("SE3","E3_COMISS"     ),TamSX3("E3_COMISS")[1]+5 ,/*lPixel*/,{||(cIndex)->COMISS},"RIGHT",.T.,"RIGHT")// "VLR.COMISSÃO"
TRCell():New(oSec3,"cSituacao"       ,cIndex,STR0026,/*Picture*/                     ,10                           ,/*lPixel*/,{||(cIndex)->SITUACAO},,.T.)//"SITUAÇÃO"  
TRCell():New(oSec3,"cTipo"           ,cIndex,STR0036,/*Picture*/                     ,3                             ,/*lPixel*/,{||TipoComis((cIndex)->TIPO)},,.T.)// "TIPO"
TRCell():New(oSec3,"cProduto"       ,cIndex,STR0037,PesqPict("SE3","E3_PRODUTO"    ),TamSX3("E3_PRODUTO")[1]  ,/*lPixel*/,{||Substr((cIndex)->PRODUTO,1,25)},,.T.)// "PRODUTO"

oSec3:SetTotalText(STR0016)//"Totais ..."
TRFunction():New(oSec3:Cell("nValBase" ),/*cName*/,"SUM",/*oBreak*/,"",PesqPict("SE3","E3_BASE"),{|| TotalVend(@aTotVend)}/*uFormula*/,.T./*lEndSection*/,.F./*lEndReport*/,/*lEndPage*/,/*oParent*/,/*bCondition*/,/*lDisable*/,/*bCanPrint*/)
TRFunction():New(oSec3:Cell("nValComiss"),/*cName*/,"SUM",/*oBreak*/,"",PesqPict("SE3","E3_COMISS"),/*uFormula*/,.T./*lEndSection*/,.F./*lEndReport*/,/*lEndPage*/,/*oParent*/,/*bCondition*/,/*lDisable*/,/*bCanPrint*/)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Resumo das Comissões                                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oSec4:= TRSection():New(oReport,STR0040,{cIndex},,,,,,.T.)//"Resumo das Comissões" 	
oSec4:SetTotalInLine(.F.)
oSec4:SetEditCell(.F.)//Desabilita Edicao

TRCell():New(oSec4,"cTotalVend"             ,cIndex,STR0004,/*Picture*/                  ,15,/*lPixel*/,)//"VENDEDOR"
TRCell():New(oSec4,"cDescVend"              ,cIndex,STR0006,/*Picture*/                  ,30,/*lPixel*/,)//"NOME"
TRCell():New(oSec4,"nTotBase"               ,cIndex,STR0028,PesqPict("SE3","E3_BASE")  ,20,/*lPixel*/,,"RIGHT",,"RIGHT")//"TOTAL BASE"
TRCell():New(oSec4,"nTotComis"              ,cIndex,STR0029,PesqPict("SE3","E3_COMISS"),20,/*lPixel*/,,"RIGHT",,"RIGHT")//"TOTAL COMISSAO"

oSec4:SetTotalText(STR0038)//"Total Geral..."
TRFunction():New(oSec4:Cell("nTotBase" ),/*cName*/,"SUM",/*oBreak*/,"",PesqPict("SE3","E3_BASE"),/*uFormula*/,.T./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/,/*oParent*/,/*bCondition*/,/*lDisable*/,/*bCanPrint*/)
TRFunction():New(oSec4:Cell("nTotComis"),/*cName*/,"SUM",/*oBreak*/,"",PesqPict("SE3","E3_COMISS"),/*uFormula*/,.T./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/,/*oParent*/,/*bCondition*/,/*lDisable*/,/*bCanPrint*/)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Total Geral                                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oSec5:= TRSection():New(oReport,"Total Geral",{cIndex},,,,,,.T.)
oSec5:SetTotalInLine(.F.)
oSec5:SetEditCell(.F.)//Desabilita Edicao

TRCell():New(oSec5,"nNumero"         ,cIndex,STR0002,PesqPict("SE3","E3_NUM"        ),TamSX3("E3_NUM")[1]       ,/*lPixel*/,{||(cIndex)->NUMERO},,.T.)//"NUMERO"
oSec5:Cell("nNumero"):Hide()
oSec5:Cell("nNumero"):HideHeader()
TRCell():New(oSec5,"cSerie"          ,cIndex,STR0030,PesqPict("SF2","F2_SERIE"      ),TamSX3("F2_SERIE")[1]     ,/*lPixel*/,{||(cIndex)->SERIE},,.T.)//"SERIE"
oSec5:Cell("cSerie"):Hide()
oSec5:Cell("cSerie"):HideHeader()
TRCell():New(oSec5,"cParc"           ,cIndex,STR0003,PesqPict("SE3","E3_PARCELA"    ),TamSX3("E3_PARCELA")[1]  ,/*lPixel*/,{||(cIndex)->PARCELA},,.T.)//"PARCELA"
oSec5:Cell("cParc"):Hide()
oSec5:Cell("cParc"):HideHeader()
TRCell():New(oSec5,"cCodPes"         ,cIndex,STR0005,PesqPict("SE3","E3_PESSOA"     ),TamSX3("E3_PESSOA")[1]   ,/*lPixel*/,{||(cIndex)->PESSOA},,.T.)//"PESSOA"			    
oSec5:Cell("cCodPes"):Hide()
oSec5:Cell("cCodPes"):HideHeader()
TRCell():New(oSec5,"cDescNome"       ,cIndex,STR0006,PesqPict("SA1","A1_NOME"       ),25                          ,/*lPixel*/,{||SubStr(POSICIONE("SA1",1,(cIndex)->PESSOA,"A1_NOME"),1,25)},,.T.)//"NOME"
oSec5:Cell("cDescNome"):Hide()
oSec5:Cell("cDescNome"):HideHeader()
TRCell():New(oSec5,"cPercEmis"       ,cIndex,STR0033,PesqPict("SF2","F2_PEMISS1"    ),TamSX3("F2_PEMISS1")[1]+5,/*lPixel*/,{||(cIndex)->PEREMISSAO},,.T.)//"% EMISSAO"
oSec5:Cell("cPercEmis"):Hide()
oSec5:Cell("cPercEmis"):HideHeader()
TRCell():New(oSec5,"cPercBaix"       ,cIndex,STR0034,PesqPict("SF2","F2_PBAIXA1"    ),TamSX3("F2_PBAIXA1")[1]  ,/*lPixel*/,{||(cIndex)->PERBAIXA},"RIGHT",.T.,"RIGHT")//"% BAIXA"
oSec5:Cell("cPercBaix"):Hide()
oSec5:Cell("cPercBaix"):HideHeader()
TRCell():New(oSec5,"cDtEmiss"        ,cIndex,IIF(MV_PAR10==1,STR0007,STR0031),;
                                                             PesqPict("SF2","F2_EMISSAO"    ),TamSX3("F2_EMISSAO")[1],/*lPixel*/,{||DTOC((cIndex)->EMISSAO)},"RIGHT",.T.,"RIGHT")//"EMISSAO"//"DT COMISS"
oSec5:Cell("cDtEmiss"):Hide()
oSec5:Cell("cDtEmiss"):HideHeader()                                                          
TRCell():New(oSec5,"cEmissNF"        ,cIndex,STR0035,PesqPict("SF2","F2_EMISSAO"    ),TamSX3("F2_EMISSAO")[1] ,/*lPixel*/,{||DTOC((cIndex)->EMISSAONF)},"RIGHT",.T.,"RIGHT")//"EMISSAO NF"
oSec5:Cell("cEmissNF"):Hide()
oSec5:Cell("cEmissNF"):HideHeader()
TRCell():New(oSec5,"cDtBaixa"        ,cIndex,STR0032,PesqPict("SE3","E3_DATA"       ),TamSX3("E3_DATA")[1]      ,/*lPixel*/,{||DTOC((cIndex)->BAIXA)},"RIGHT",.T.,"RIGHT")//"BAIXA"//"PAGTO COMISS"
oSec5:Cell("cDtBaixa"):Hide() 
oSec5:Cell("cDtBaixa"):HideHeader()                                                      															
TRCell():New(oSec5,"cPedido"         ,cIndex,STR0009,PesqPict("SC9","C9_PEDIDO"     ),TamSX3("C9_PEDIDO")[1]   ,/*lPixel*/,{||(cIndex)->PEDIDO},"RIGHT",.T.,"RIGHT")//"PEDIDO"
oSec5:Cell("cPedido"):Hide()
oSec5:Cell("cPedido"):HideHeader()
TRCell():New(oSec5,"nValBase"        ,cIndex,STR0023,PesqPict("SE3","E3_BASE"       ),TamSX3("E3_BASE")[1]      ,/*lPixel*/,{||(cIndex)->BASE},"RIGHT",.T.,"RIGHT")//"BASE"
oSec5:Cell("nValBase"):Hide()
oSec5:Cell("nValBase"):HideHeader()
TRCell():New(oSec5,"cPerc"           ,cIndex,STR0024,PesqPict("SE3","E3_PORC"       ),TamSX3("E3_PORC")[1]      ,/*lPixel*/,{||(cIndex)->PERC},"RIGHT",.T.,"RIGHT")//"% PERC"
oSec5:Cell("cPerc"):Hide()
oSec5:Cell("cPerc"):HideHeader()
TRCell():New(oSec5,"nValComiss"      ,cIndex,STR0025,PesqPict("SE3","E3_COMISS"     ),TamSX3("E3_COMISS")[1]+5   ,/*lPixel*/,{||(cIndex)->COMISS},"RIGHT",.T.,"RIGHT")// "VLR.COMISSÃO"
oSec5:Cell("nValComiss"):Hide()
oSec5:Cell("nValComiss"):HideHeader()
TRCell():New(oSec5,"cSituacao"       ,cIndex,STR0026,/*Picture*/                     ,10                           ,/*lPixel*/,{||(cIndex)->SITUACAO},,.T.)//"SITUAÇÃO"
oSec5:Cell("cSituacao"):Hide()
oSec5:Cell("cSituacao"):HideHeader()
TRCell():New(oSec5,"cTipo"           ,cIndex,STR0036,/*Picture*/                     ,3                             ,/*lPixel*/,{||TipoComis((cIndex)->TIPO)},,.T.)// "TIPO"
oSec5:Cell("cTipo"):Hide()
oSec5:Cell("cTipo"):HideHeader()
TRCell():New(oSec5,"cProduto"       ,cIndex,STR0037,PesqPict("SE3","E3_PRODUTO"    ),TamSX3("E3_PRODUTO")[1]  ,/*lPixel*/,{||Substr((cIndex)->PRODUTO,1,25)},,.T.)// "PRODUTO"
oSec5:Cell("cProduto"):Hide()
oSec5:Cell("cProduto"):HideHeader()

oSec5:SetTotalText(STR0038)//"Total Geral..."
TRFunction():New(oSec5:Cell("nValBase" ),/*cName*/,"SUM",/*oBreak*/, "",PesqPict("SE3","E3_BASE"),/*uFormula*/,.T./*lEndSection*/,.F./*lEndReport*/,/*lEndPage*/,/*oParent*/,/*bCondition*/,/*lDisable*/,/*bCanPrint*/)
TRFunction():New(oSec5:Cell("nValComiss"),/*cName*/,"SUM",/*oBreak*/,"",PesqPict("SE3","E3_COMISS"),/*uFormula*/,.T./*lEndSection*/,.F./*lEndReport*/,/*lEndPage*/,/*oParent*/,/*bCondition*/,/*lDisable*/,/*bCanPrint*/)

Return oReport

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ReportPrint ºAutor  ³David Moraes        º Data ³  01/02/12 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³Descrição ³Imprime o relatório definido pelo usuario de acordo com as  ³±±
±±³          ³seções/células criadas na função ReportDef definida acima.  ³±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ReportPrint(oReport, nLayout)
Local oSec1      := oReport:Section(1)
Local oSec2      := oReport:Section(2)
Local oSec3      := oReport:Section(3)
Local oSec4      := oReport:Section(4)
Local oSec5      := oReport:Section(5)
Local lRet       := .T.
Local lContImp  := .T.
Local cVendedor := ""
Local cVendedor2:= ""
Local nX         := 1
Local nY         := 0
Local nI         := 0
Local nTotBase  := 0
Local nTotComis := 0
Local nTotal	  := 0
Local nBase	  := 0
Local nTotalT	  := 0
Local nBaseT	  := 0
Local cNumero	  := ""
Local aCelula   := {}
Local aResumo   := {}
Local cProc     := M4C040Temp(.F.,oReport)
Local aTotVend2 := {}

DbSelectArea(cIndex)
DbGoTop()

/*
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³O parametro MV_PAR10 nao pode ser alterado na tela de impressao, porque o layout e definido na³
//³	primeira tela de parametros.                                                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
*/
If nLayout == MV_PAR10
	If !Eof()
		aTotVend2 := GetTotal()
		aTotVend := aClone(aTotVend2)
		DbSelectArea(cIndex)
		DbGoTop()
		oSec1:Init()	
		
		//Desabilita o cabeçalho do resumo
		oSec4:Cell("cTotalVend"):HideHeader()
		oSec4:Cell("cDescVend" ):HideHeader()
		oSec4:Cell("nTotBase"  ):HideHeader()
		oSec4:Cell("nTotComis" ):HideHeader()
		
		
	 	If mv_par10 == 2//Layout 2
			oSec2:Cell("cNum"         ):Disable()
			oSec2:Cell("cSerie"       ):Disable()
			oSec2:Cell("cDtEmiss"     ):Disable()
			oSec2:Cell("cComiss"      ):Disable()
			oSec2:Cell("cPercEmiss"   ):Disable()
			oSec2:Cell("cPercBaixa"   ):Disable()
		Else
			oSec3:Cell("cSerie"       ):Disable()
			oSec3:Cell("cPercEmis"    ):Disable()
			oSec3:Cell("cPercBaix"    ):Disable()
			oSec3:Cell("cTipo"        ):Disable()
			oSec3:Cell("cProduto"     ):Disable()
			oSec3:Cell("cEmissNF"     ):Disable()
			
			oSec5:Cell("cSerie"       ):Disable()
			oSec5:Cell("cPercEmis"    ):Disable()
			oSec5:Cell("cPercBaix"    ):Disable()
			oSec5:Cell("cTipo"        ):Disable()
			oSec5:Cell("cProduto"     ):Disable()
			oSec5:Cell("cEmissNF"     ):Disable()			
		EndIf
		
		cNomeVen := POSICIONE("SA1",1,(cIndex)->VENDEDOR,"A1_NOME")
		oSec1:Cell("cVendedor"):SetValue((cIndex)->VENDEDOR+ " - ")
		oSec1:Cell("cNomeVend"):SetValue(cNomeVen)
		TRPosition():New(oSec1,"SA1",1,{|| xFilial( "SA1" )+(cIndex)->VENDEDOR})
		oSec1:PrintLine()
		oSec1:Finish()
	
		cVendedor := (cIndex)->VENDEDOR
		While !Eof()
			If !EMPTY( (cIndex)->PRODUTO )
				If !((cIndex)->PRODUTO >= mv_par11 .And. (cIndex)->PRODUTO <= mv_par12)
					lContImp := .F.				
					(cIndex)->( DbSkip() )
				Else
			EndIf
				lContImp := .T.
			EndIf
			If lContImp
				IncRegua()
				If cVendedor == (cIndex)->VENDEDOR
				
				    If !Empty((cIndex)->NUMERO) .And. (cNumero <> (cIndex)->NUMERO) .Or. (cVendedor2 <> (cIndex)->VENDEDOR)
						oSec2:Init()
						DbSelectArea("SF2")
						DbSetOrder(1)
						If DbSeek(xFilial("SF2")+(cIndex)->(NUMERO+SERIE+PESSOA))
							
							If MV_PAR10 == 1
								TRPosition():New(oSec2,"SF2",2,{|| xFilial( "SF2" )+SF2->(F2_PESSOA+F2_DOC+F2_SERIE)})
								
								oSec2:Cell("cNum"      ):SetValue(SF2->F2_DOC + " - ")
								oSec2:Cell("cSerie"    ):SetValue(SF2->F2_SERIE)
								oSec2:Cell("cDtEmiss"  ):SetValue(DTOC(SF2->F2_EMISSAO))
								oSec2:Cell("cComiss"   ):SetValue(ComisVenda("F2_COMIS"))
								oSec2:Cell("cPercEmiss"):SetValue(ComisVenda("F2_PEMISS"))
								oSec2:Cell("cPercBaixa"):SetValue(ComisVenda("F2_PBAIXA"))
								oSec2:PrintLine()
							EndIf
							DbSelectArea(cIndex)
						EndIf
						cNumero := (cIndex)->NUMERO
						cVendedor2 := (cIndex)->VENDEDOR
					EndIf
		
					oSec3:Init()
					oSec3:Cell("nNumero"):SetValue((cIndex)->NUMERO)				
					oSec3:PrintLine()

					nBase  += TotalVend(@aTotVend2)
					nTotal += (cIndex)->COMISS
					DbSelectArea(cIndex)
					DbSkip()					
				Else
					oSec2:Finish()
					oSec3:Finish()

					AgrupVenda(@aResumo,cVendedor, cNomeVen,nBase, nTotal)

					nTotalT += nTotal
					nBaseT  += nBase
					
					nTotal  := 0
					nBase   := 0
				
					cNomeVen := POSICIONE("SA1",1,(cIndex)->VENDEDOR,"A1_NOME")
					oSec1:Init()
					oSec1:Cell("cVendedor"):SetValue((cIndex)->VENDEDOR+ " - ")
					oSec1:Cell("cNomeVend"):SetValue(cNomeVen)
					oSec1:PrintLine()
					oSec1:Finish()
					cVendedor := (cIndex)->VENDEDOR
				EndIf
			EndIf
		EndDo
		
		AgrupVenda(@aResumo,cVendedor, cNomeVen,nBase, nTotal)
		
		oSec3:Finish()
	
		//Grava todas as células
		aAdd(aCelula,{"nNumero"    , "cSerie"    ,"cParc"    ,"cCodPes" ,"cDescNome","cPercEmis";
					   ,"cPercBaix"  ,"cDtEmiss"  ,"cEmissNF" ,"cDtBaixa","cPedido","nValBase";
					   ,"cPerc"      ,"nValComiss","cSituacao","cTipo"   ,"cProduto"})
		
		//Desabilita todas as células dos títulos
		For nY := 1 To Len(aCelula[1])
			oSec3:Cell(aCelula[1][nY]):HideHeader()
		Next nY
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Total geral de comissão                                                 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		While !oReport:Cancel() .And. nX <= Len(aResumo) 
			nTotBase += aResumo[nX][3]
			nTotComis+= aResumo[nX][4]
			nX++
		EndDo
		
		oSec5:Init()	
		oSec5:Cell("nValBase"  ):SetValue(nTotBase)
		oSec5:Cell("nValComiss"):SetValue(nTotComis)
		oSec5:PrintLine()
		oSec5:Finish()
			
		If MV_PAR09 == 1//Imprime resumo? NÃO 
			oSec4:Cell("cTotalVend"):Disable()
			oSec4:Cell("cDescVend" ):Disable()
			oSec4:Cell("nTotBase"  ):Disable()
			oSec4:Cell("nTotComis" ):Disable()
			lRet := .F.
		Else
			//Fim da Página
			oReport:EndPage()
			//Nova Página
			oReport:SetStartPage(.T.)
			//Habilita as células 
			oSec4:Cell("cTotalVend"):ShowHeader()
			oSec4:Cell("cDescVend" ):ShowHeader()
			oSec4:Cell("nTotBase"  ):ShowHeader()
			oSec4:Cell("nTotComis" ):ShowHeader()	
		EndIf
		
		oSec4:Init()
		
		ASort(aResumo, , , {|x,y|x[4] > y[4]})
		
		For nI := 1 to Len(aResumo)
			//impressao	
			oSec4:Cell("cTotalVend" ):SetValue(aResumo[nI][1])
			oSec4:Cell("cDescVend"  ):SetValue(aResumo[nI][2])
			oSec4:Cell("nTotBase"   ):SetValue(aResumo[nI][3])
			oSec4:Cell("nTotComis"  ):SetValue(aResumo[nI][4])
			oSec4:PrintLine()
		Next nI
		oSec4:Finish()	
	EndIf
Else
	MsgAlert(STR0045,STR0046)//"O parâmetro MV_PAR10 (Layout do Relatório) não pode ser alterado na tela de impressão!"
	oReport:CancelPrint()//Cancela a impressão do relatório
EndIf	

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³M4C040Set  ºAutor  ³David Moraes       º Data ³  01/02/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Impressão do relatóio de comissões em SetPrint.            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function M4C040Set(cPerg)
Local aArea		:= GetArea()
Local aAreaSF2	    := SF2->(GetArea())
Local aAreaSC5	    := SC5->(GetArea())
Local aAreaSB1	    := SB1->(GetArea()) 
Local lPrint      := .T.
Local nLayout     := 0

nLayout := mv_par10

If mv_par10 == 1
	SetPrint("sm4c040","Relatorio de Comissoes",cPerg,132,.F.,.T.) //'Relatorio de Comissoes Layout 1 (Retrato)
Else
	SetPrint("sm4c040","Relatorio de Comissoes",cPerg,220,.F.,.T.) //'Relatorio de Comissoes Layout 2 (Paisagem)
EndIf

/*
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³O parametro MV_PAR10 nao pode ser alterado na tela de impressao, porque o layout e definido na³
//³	primeira tela de parametros.                                                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
*/
If MV_PAR10 == nLayout
	SetDefault()
	RptStatus({|lEnd| M4CSetPrin(@lEnd)},"Relatorio de Comissoes")  //'Relatorio de Comissoes
	EndPrint()
Else
	MsgAlert(STR0045,STR0046)//"O parâmetro MV_PAR10 (Layout do Relatório) não pode ser alterado na tela de impressão!"
EndIf

RestArea(aAreaSF2)
RestArea(aAreaSC5)
RestArea(aAreaSB1)
RestArea(aArea)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ M4C040Temp³ Autor ³ David Moraes         ³ Data ³08/02/12  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Grava as informações no temporário                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M4C040Temp(lSetPrint,oReport)
Local aSD2      := {}
Local nCount    := 0
Local nBasCom   := 0
Local nTotalTit := 0
Local nSaldo     := 0
Local lFilSF2   := .T.
Local lFilLay1  := .T.
Local lFilVend  := .T.
Local aSaldoRen := {}
Local nI         := 0
Local nImpTot    := 0
Local nImpItem   := 0
Local nImposto   := 0
Local dEmiss     := GetMv("MV_DTCOM")
Local lCompart   := ( IsAceCentr(1) .AND. !(IsAceCentr(4)) )
Local nPercPag   := 0

Private cFilSF2    := ""

DbSelectArea("SA1")
DbSetOrder(1)

DbSelectArea("SF2")
DbSetOrder(5)
If lCompart
	DbGoTop()
Else
	DbSeek(xFilial("SF2")+DTOS(mv_par01),.T.)
EndIF
cFilSF2 := xFilial("SF2")
While !Eof() 
	aSD2 := {}	
	
	If SF2->F2_EMISSAO > mv_par02 .OR. SF2->F2_EMISSAO < mv_par01
		DbSkip()
		Loop
	EndIf
	
	
	If SF2->F2_FILIAL != cFilSF2
		If !( lCompart .AND. LEFT(SF2->F2_FILIAL,2) == LEFT(cFilSF2,2) )
			DbSkip()
			Loop
		EndIf
	EndIf
	
	
	If !lSetPrint
		lFilLay1 := IIF(!Empty(oReport:Section(2):GetAdvplExp("SF2")),&("SF2->("+oReport:Section(2):GetAdvplExp("SF2")+")"),.T.)
		If !lFilLay1
			DbSkip()
			Loop
		EndIf
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Processa as comissoes (Geradas ou Pagas ou estornadas)³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !Empty(SF2->F2_VEND1) .And. (SF2->F2_VEND1 >= mv_par03) .And. (SF2->F2_VEND1 <= mv_par04)
		If !lSetPrint
			SA1->( MsSeek(xFilial("SA1")+SF2->F2_VEND1 ) )
			lFilVend := IIF(!Empty(oReport:Section(1):GetAdvplExp("SA1")),&("SA1->("+oReport:Section(1):GetAdvplExp("SA1")+")"),.T.)
		EndIf
		
		If lFilVend
			GeraPeloE3(SF2->F2_PESSOA,SF2->F2_VEND1,SF2->F2_SERIE,SF2->F2_COMIS1,lSetPrint,oReport) // Gera direto do SE3
		EndIf			
	EndIf	
	
	If !Empty(SF2->F2_VEND2) .And. (SF2->F2_VEND2 >= mv_par03) .And. (SF2->F2_VEND2 <= mv_par04)
		If !lSetPrint
			SA1->( MsSeek(xFilial("SA1")+SF2->F2_VEND2 ) )
			lFilVend := IIF(!Empty(oReport:Section(1):GetAdvplExp("SA1")),&("SA1->("+oReport:Section(1):GetAdvplExp("SA1")+")"),.T.)
		EndIf
		
		If lFilVend		
			GeraPeloE3(SF2->F2_PESSOA,SF2->F2_VEND2,SF2->F2_SERIE,SF2->F2_COMIS2,lSetPrint,oReport) // Gera direto do SE3
		EndIf			
	EndIf
	
	If !Empty(SF2->F2_VEND3) .And. (SF2->F2_VEND3 >= mv_par03) .And. (SF2->F2_VEND3 <= mv_par04)
		If !lSetPrint
			SA1->( MsSeek(xFilial("SA1")+SF2->F2_VEND3 ) )
			lFilVend := IIF(!Empty(oReport:Section(1):GetAdvplExp("SA1")),&("SA1->("+oReport:Section(1):GetAdvplExp("SA1")+")"),.T.)
		EndIf
		
		If lFilVend
			GeraPeloE3(SF2->F2_PESSOA,SF2->F2_VEND3,SF2->F2_SERIE,SF2->F2_COMIS3,lSetPrint,oReport) // Gera direto do SE3
		EndIf			
	EndIf
 
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Processa as comissoes dos lançamentos em aberto (Previstas)      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If ((mv_par06 == 4) .Or. (mv_par06 == 2)) .AND. (mv_par13 == 1)
		
		//gera a previsao de comissao por produto
		If lCompart
			cChaveSD2 := SD2->(LEFT(xFilial("SD2"),2)) + SF2->F2_DOC + SF2->F2_SERIE
		Else
			cChaveSD2 := SD2->(xFilial("SD2")) + SF2->F2_DOC + SF2->F2_SERIE
		EndIf
		If SD2->( MsSeek( cChaveSD2 ) ) 
			While IIF(lCompart, LEFT(cChaveSD2,2) == LEFT(SD2->D2_FILIAL,2) + SD2->D2_DOC + SD2->D2_SERIE ,;
	    						SD2->( cChaveSD2 == xFilial("SD2") + SD2->D2_DOC + SD2->D2_SERIE ))
				If SD2->(D2_COMISS + D2_RGCOMIS) > 0
					If (GetMv("MV_GERCOM") == "1")
						Aadd( aSD2, { SD2->(D2_COMISS+D2_RGCOMIS), SD2->D2_VALBRUT - SD2->D2_FRETE - SD2->D2_DESPESA, SD2->D2_CODPROD, SD2->D2_ICMSRET, SD2->D2_VALIPI } )
					Else
						If SF2->F2_DTDIGIT >= dEmiss  
							Aadd( aSD2, { SD2->(D2_COMISS+D2_RGCOMIS), SD2->D2_BASEDUP - SD2->D2_VALDESC, SD2->D2_CODPROD, SD2->D2_ICMSRET, SD2->D2_VALIPI } )
						Else
							Aadd( aSD2, { SD2->(D2_COMISS+D2_RGCOMIS), SD2->D2_TOTAL - SD2->D2_VALDESC, SD2->D2_CODPROD } )
						EndIf
					EndIf
				EndIf
				SD2->( DbSkip() )
	    	EndDo
		EndIf

		dbSelectArea("SE1")
		dbSetOrder(2)
		dbSeek(xFilial("SE1")+SF2->F2_PESSOA+SF2->F2_DOC)
		While ( !Eof() .And.;
			SF2->F2_PESSOA == SE1->E1_PESSOA .And.;
			SF2->F2_DOC == SE1->E1_NUM .And. ;
			SF2->F2_FILIAL == xFilial("SF2") )

			If SE1->E1_TIPO == '2' .And. SE1->E1_SERIE == SF2->F2_SERIE
				If SE1->E1_SALDO > 0 .Or. VerRen(@aSaldoRen) .Or. !Empty(aSaldoRen)

					//Adiciona sempre uma posição vazia para poder rodar o FOR mesmo quando não houver renegociação
					Aadd(aSaldoRen,{0,"","",""})

					For nI := 1 To Len(aSaldoRen)
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Verifica se gera a comissão a partir do Valor Pago no Lançamento Financeiro ou somente do Valor das Mercadorias ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						If Len(aSaldoRen) > 1 //Se for maior que 1 significa que a função VerRen() localizou um ou mais titulos renegociados
							If nI == Len(aSaldoRen) //desconsidera a ultima posição que foi incluida para rodar o FOR
								Exit
							EndIf					
							nPropor := (aSaldoRen[nI][1]/SF2->F2_VALBRUT)
							If M010ChVend(SE1->E1_FILIAL+aSaldoRen[nI][2]+aSaldoRen[nI][3]+aSaldoRen[nI][5]+aSaldoRen[nI][6]+aSaldoRen[nI][4])
								aRege := GetSalRen(aSaldoRen[nI][2]+aSaldoRen[nI][3]+aSaldoRen[nI][5]+aSaldoRen[nI][6]+aSaldoRen[nI][4])
								nTotRen :=  GetTotRen(aSaldoRen[nI][2]+aSaldoRen[nI][3]+aSaldoRen[nI][5]+aSaldoRen[nI][6]+aSaldoRen[nI][4])
								nSaldoRen := aRege[2]
								nTotalOrig := M010GetTot(SE1->E1_FILIAL+aSaldoRen[nI][2]+aSaldoRen[nI][3]+aSaldoRen[nI][5]+aSaldoRen[nI][6]+aSaldoRen[nI][4],;
															SE1->E1_FILIAL+SE1->E1_NUM+SE1->E1_PARCELA+SE1->E1_TIPO+SE1->E1_PESSOA+SE1->E1_SERIE)
								If nTotRen <> nSaldoRen
									aSaldoRen[nI][1] := nSaldoRen*(nTotalOrig/nTotRen)
								Else
									aSaldoRen[nI][1] := nTotalOrig
								EndIf
							EndIf
						Else
							nPropor  := (SE1->E1_VALOR/SF2->F2_VALBRUT)
							nPercPag := SE1->(E1_SALDO/E1_VALOR)
						EndIf
						If (GetMv("MV_GERCOM") == "1")
							nBasCom := Iif(aSaldoRen[nI][1] > 0,aSaldoRen[nI][1],SE1->E1_SALDO)  - ( SF2->F2_FRETE * nPropor ) - ( SF2->F2_DESPESA * nPropor )
							nBasCom := xMoeda( nBasCom,1,mv_par05,dDatabase)
						Else
							nBasCom := SE1->E1_VALMERC * nPercPag
							nBasCom := xMoeda( nBasCom ,1,mv_par05,dDatabase)
						EndIf	    
	
						If !Empty(SE1->E1_VEND1) .And. (SE1->E1_VEND1 >= mv_par03) .And. (SE1->E1_VEND1 <= mv_par04) .And.;
							SF2->F2_PBAIXA1 > 0
							If !lSetPrint
								SA1->( MsSeek(xFilial("SA1")+SE1->E1_VEND1 ) )
								lFilVend := IIF(!Empty(oReport:Section(1):GetAdvplExp("SA1")),&("SA1->("+oReport:Section(1):GetAdvplExp("SA1")+")"),.T.)
							EndIf
							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³ Calcula a proporcionalidade no caso da baixa seja parcial                                            ³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
							If lFilVend
								If SE1->E1_COMIS1 > 0 //Não grava na temporaria se o percentual for 0
									GeraPeloE1(SE1->E1_PESSOA,SE1->E1_VEND1,SE1->E1_COMIS1,nBasCom,,,oReport,lSetPrint,aSaldoRen,nI, .T.)
								EndIf
								If SF2->F2_COMCLI > 0//gera a previsao de comissao por cliente
									GeraPeloE1(SE1->E1_PESSOA,SE1->E1_VEND1,SF2->F2_COMCLI  * (SF2->F2_PBAIXA1/100) , nBasCom , "C",,oReport,lSetPrint,aSaldoRen,nI)
								EndIf
							
								For nCount :=  1 To Len(aSD2)
									If aSD2[nCount,1] > 0
										If SF2->F2_DTDIGIT >= dEmiss 
											nImposto:= SE1->(E1_IMPIPI + E1_IMPST)
											nBasCom := (( aSD2[nCount][2] - (SD2->D2_FRETE + SD2->D2_DESPESA)) * nPropor) * nPercPag
											nImpItem := 0
											nImpTot := 0
											If SE1->E1_IMPIPI > 0 
												nImpItem += aSD2[nCount][5]
												nImpTot += SF2->F2_VALIPI
											EndIf
											If SE1->E1_IMPST > 0 
												nImpItem += aSD2[nCount][4]
												nImpTot += SF2->F2_ICMSRET
											EndIf	
											nBasCom := Round(nBasCom - (nImposto * nImpItem / nImpTot) * nPercPag, 2)
											GeraPeloE1(SE1->E1_PESSOA,SE1->E1_VEND1, aSD2[nCount,1] * (SF2->F2_PBAIXA1/100) , nBasCom , "P", aSD2[nCount, 3],oReport,lSetPrint,aSaldoRen,nI)
										Else
											GeraPeloE1(SE1->E1_PESSOA,SE1->E1_VEND1, aSD2[nCount,1] * (SF2->F2_PBAIXA1/100) , aSD2[nCount,2] * nPropor , "P", aSD2[nCount, 3],oReport,lSetPrint,aSaldoRen,nI)
										EndIf
									EndIf
								Next nCount
							EndIf
						EndIf
						If !Empty(SE1->E1_VEND2) .And. (SE1->E1_VEND2 >= mv_par03) .And. (SE1->E1_VEND2 <= mv_par04) .And.;
							SF2->F2_PBAIXA2 > 0
							If !lSetPrint
								SA1->( MsSeek(xFilial("SA1")+SE1->E1_VEND2 ) )
								lFilVend := IIF(!Empty(oReport:Section(1):GetAdvplExp("SA1")),&("SA1->("+oReport:Section(1):GetAdvplExp("SA1")+")"),.T.)
							EndIf						
							If lFilVend
								If SE1->E1_COMIS2 > 0 //Não grava na temporaria se o percentual for 0
									GeraPeloE1(SE1->E1_PESSOA,SE1->E1_VEND2,SE1->E1_COMIS2, nBasCom,,,oReport,lSetPrint,aSaldoRen,nI)
								EndIf
								If SF2->F2_COMCLI > 0//gera a previsao de comissao por cliente
									GeraPeloE1(SE1->E1_PESSOA,SE1->E1_VEND2,SF2->F2_COMCLI * (SF2->F2_PBAIXA2/100), nBasCom , "C",,oReport,lSetPrint,aSaldoRen,nI)
								EndIf
								For nCount :=  1 To Len(aSD2)
									If aSD2[nCount,1] > 0
										GeraPeloE1(SE1->E1_PESSOA,SE1->E1_VEND2,aSD2[nCount,1] * (SF2->F2_PBAIXA2/100) , aSD2[nCount,2] * nPropor  , "P", aSD2[nCount, 3],oReport,lSetPrint,aSaldoRen,nI)
									EndIf
								Next nCount
							EndIf
						EndIf
		
						If !Empty(SE1->E1_VEND3) .And. (SE1->E1_VEND3 >= mv_par03) .And. (SE1->E1_VEND3 <= mv_par04) .And.;
							SF2->F2_PBAIXA3 > 0
							If !lSetPrint
								SA1->( MsSeek(xFilial("SA1")+SE1->E1_VEND3 ) )
								lFilVend := IIF(!Empty(oReport:Section(1):GetAdvplExp("SA1")),&("SA1->("+oReport:Section(1):GetAdvplExp("SA1")+")"),.T.)
							EndIf
							
							If lFilVend
								If SE1->E1_COMIS3 > 0 //Não grava na temporaria se o percentual for 0
									GeraPeloE1(SE1->E1_PESSOA,SE1->E1_VEND3,SE1->E1_COMIS3, nBasCom ,,,oReport,lSetPrint,aSaldoRen,nI)
								EndIf
								If SF2->F2_COMCLI > 0//gera a previsao de comissao por cliente
									GeraPeloE1(SE1->E1_PESSOA,SE1->E1_VEND3,SF2->F2_COMCLI * (SF2->F2_PBAIXA3/100), nBasCom , "C",,oReport,lSetPrint,aSaldoRen,nI)
								EndIf
								For nCount :=  1 To Len(aSD2)
									If aSD2[nCount,1] > 0
										GeraPeloE1(SE1->E1_PESSOA,SE1->E1_VEND3,aSD2[nCount,1] * (SF2->F2_PBAIXA3/100), aSD2[nCount,2] * nPropor  , "P", aSD2[nCount, 3],oReport,lSetPrint,aSaldoRen,nI)
									EndIf
								Next nCount
							EndIf
						EndIf
						If cValToChar(aSaldoRen[nI][1]) == cValToChar(SF2->F2_VALBRUT)
							aSaldoRen := {}
							dbSelectArea("SE1")
							dbSkip()
							Exit
						EndIf
					Next nI

				EndIf

			EndIf
			aSaldoRen := {}
			dbSelectArea("SE1")
			dbSkip()
		EndDo

    EndIf
	dbSelectArea("SF2")
	dbSkip()		
End

GeraManE3(lSetPrint,oReport)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o     ³ M4C040IMP ³ Autor ³ Edson Maricate       ³ Data ³09.02.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o  ³ Impressao do Relatorio de Comissoes em SetPrint             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SMALLERP                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function M4CSetPrin()
Local nTotal	  := 0
Local nBase	  := 0
Local nLin	      := 80
Local aResumo   := {}
Local nI         := 0
Local oSetPrint := GetObjPrinter()
Local cVendedor := ""
Local cVendedor2:= ""
Local cNumero	  := ""
Local cNomeVen  := ""
Local nTotalT	  := 0
Local nBaseT	  := 0
Local lContImp	  := .T.

//Layout 1
//NUMERO PARC  PESSOA  NOME                       EMISSAO      BAIXA       PEDIDO         VALOR BASE   %PERC    VLR.COMISSAO  SITUAÇÃO
//XXXXXX  XX   XXXXXX  XXXXXXXXXXXXXXXXXXXXXXXXX  XX/XX/XXXX  XX/XX/XXXX   XXXXXX  99,999,999,999.99  999.99  999,999,999.99  XXXXXXXX

//Layout 2
//NUMERO PARC  PESSOA  NOME                       %EMISSAO  %BAIXA   DT COMISS   EMISSAO NF  PAGTO COMIS   PEDIDO     VALOR BASE     %PERC    VLR.COMISSAO    SITUACAO   TIPO    PRODUTO   
//XXXXXX  XX   XXXXXX  XXXXXXXXXXXXXXXXXXXXXXXXX    XXXX     XXXX    XX/XX/XXXX  XX/XX/XXXX  XX/XX/XXXX    XXXXXXXXX  X.XXX.XXX,XX    XXXX      X.XXX.XXX,XX   XX         X      XXXXXXXXXXXXXX


M4C040Temp(.T.)//Grava os temporários

dbSelectArea(cIndex)
SetRegua(LastRec())
dbGoTop()
If !Eof()

	aTotVend2 := GetTotal()
	aTotVend := aClone(aTotVend2)
	DbSelectArea(cIndex)
	DbGoTop()
		
 	oSetPrint:SendPrtInfo()
 	If mv_par10 == 1
		nLin := Cabec(,STR0014,"","sm4c040") //"NUMERO PARC  PESSOA  NOME                       EMISSAO      BAIXA       PEDIDO         VALOR BASE   %PERC    VLR.COMISSAO  SITUAÇÃO"
	Else
		nLin := Cabec(,STR0018,"","sm4c040") //"NUMERO PARC  PESSOA  NOME                       %EMISSAO  %BAIXA  DT COMISS  EMISSAO NF  PAGTO COMISS   PEDIDO     VALOR BASE   %PERC    VLR. COMISSÃO   SITUAÇÃO   TIPO    PRODUTO"
	EndIf
	nLin++
	SA1->(dbSeek(xFilial("SA1")+(cIndex)->VENDEDOR))
	cNomeVen := SA1->A1_NOME 
	@ nLin,00 PSAY STR0015+(cIndex)->VENDEDOR+"-"+cNomeVen //"Vendedor : " 
	nLin++
	cVendedor := (cIndex)->VENDEDOR
	While !Eof()
		If !EMPTY((cIndex)->PRODUTO)
			If !((cIndex)->PRODUTO >= mv_par11 .And. (cIndex)->PRODUTO <= mv_par12)
				lContImp := .F.
				(cIndex)->( DbSkip() )
			Else
				lContImp := .T.
			EndIf
		EndIf
		If lContImp
			IncRegua()
			If cVendedor == (cIndex)->VENDEDOR
				If nLin > 57
					If mv_par10 == 1
						nLin := Cabec(,STR0014,"","sm4c040") //"NUMERO PARC  PESSOA  NOME                       EMISSAO      BAIXA       PEDIDO         VALOR BASE   %PERC    VLR.COMISSAO  SITUAÇÃO"
					Else
						nLin := Cabec(,STR0018,"","sm4c040") //"NUMERO PARC  PESSOA  NOME                       %EMISSAO  %BAIXA  DT COMISS  EMISSAO NF  PAGTO COMISS   PEDIDO     VALOR BASE   %PERC    VLR. COMISSÃO   SITUAÇÃO   TIPO    PRODUTO"
					EndIf
					nLin++
			    EndIf
	
			    If !Empty((cIndex)->NUMERO) .And. (cNumero <> (cIndex)->NUMERO) .Or. (cVendedor2 <> (cIndex)->VENDEDOR)
					dbSelectArea("SF2")
					dbSetOrder(1)
					If dbSeek(xFilial("SF2")+(cIndex)->(NUMERO+SERIE+PESSOA))
						If mv_par10 == 1
							@ nLin,00 PSAY STR0019 +SF2->F2_DOC+" - "+SF2->F2_SERIE+" - "+;
							STR0020+DTOC(SF2->F2_EMISSAO)+" - "+STR0021+;
							Iif(cVendedor == SF2->F2_VEND1,TransForm(SF2->F2_COMIS1,"@E 999.99")+" - "+" % Emissão: "+TransForm(SF2->F2_PEMISS1,"@E 999.99")+" - "+" % Baixa:  "+TransForm(SF2->F2_PBAIXA1,"@E 999.99"),;
							Iif(cVendedor == SF2->F2_VEND2,TransForm(SF2->F2_COMIS2,"@E 999.99")+" - "+" % Emissão: "+TransForm(SF2->F2_PEMISS2,"@E 999.99")+" - "+" % Baixa:  "+TransForm(SF2->F2_PBAIXA2,"@E 999.99"),;
							TransForm(SF2->F2_COMIS3,"@E 999.99")+" - "+STR0022+TransForm(SF2->F2_PEMISS3,"@E 999.99")+" - "+" % Baixa:  "+TransForm(SF2->F2_PBAIXA3,"@E 999.99")))	
							nLin++
						EndIf
						dbSelectArea(cIndex)
					EndIf
					cNumero := (cIndex)->NUMERO
					cVendedor2 := (cIndex)->VENDEDOR
				EndIf
	
				If nLin > 57
					If mv_par10 == 1
						nLin := Cabec(,STR0014,"","sm4c040") //"NUMERO PARC  PESSOA  NOME                       EMISSAO      BAIXA       PEDIDO         VALOR BASE   %PERC    VLR.COMISSAO  SITUAÇÃO"
					Else
						nLin := Cabec(,STR0018,"","sm4c040") //"NUMERO PARC  PESSOA  NOME                       %EMISSAO  %BAIXA  DT COMISS  EMISSAO NF  PAGTO COMISS   PEDIDO     VALOR BASE   %PERC    VLR. COMISSÃO   SITUAÇÃO   TIPO    PRODUTO"
					EndIf
					nLin++
			    EndIf
	
				dbSelectArea("SA1")
				dbSetOrder(1)
				dbSeek(xFilial("SA1")+(cIndex)->PESSOA)
				If mv_par10 == 1
				    @ nLin,00 PSAY (cIndex)->NUMERO
				    @ nLin,11 PSAY (cIndex)->PARCELA
				    @ nLin,14 PSAY (cIndex)->PESSOA
				    @ nLin,22 PSAY Substr(SA1->A1_NOME,1,25)
				    @ nLin,49 PSAY (cIndex)->EMISSAO
				    @ nLin,61 PSAY (cIndex)->BAIXA
				    @ nLin,74 PSAY (cIndex)->PEDIDO
				    @ nLin,81 PSAY TransForm((cIndex)->BASE,"@E 99,999,999,999.99")
				    @ nLin,100 PSAY TransForm((cIndex)->PERC,"@E 999.99")
				    @ nLin,107 PSAY TransForm((cIndex)->COMISS,"@E 999,999,999.99")
				    @ nLin,123 PSAY (cIndex)->SITUACAO
				Else
					@ nLin,00 PSAY (cIndex)->NUMERO
					@ nLin,12 PSAY (cIndex)->SERIE
				    @ nLin,18 PSAY (cIndex)->PARCELA
				    @ nLin,25 PSAY (cIndex)->PESSOA
				    @ nLin,32 PSAY Substr(SA1->A1_NOME,1,25)
				    @ nLin,60 PSAY TransForm((cIndex)->PEREMISSAO,"@E 999.99")
				    @ nLin,69 PSAY TransForm((cIndex)->PERBAIXA,"@E 999.99")
				    @ nLin,77 PSAY (cIndex)->EMISSAO  
				    @ nLin,89 PSAY (cIndex)->EMISSAONF
				    @ nLin,101 PSAY (cIndex)->BAIXA
				    @ nLin,115 PSAY (cIndex)->PEDIDO
				    @ nLin,121 PSAY TransForm((cIndex)->BASE,"@E 99,999,999,999.99")
				    @ nLin,139 PSAY TransForm((cIndex)->PERC,"@E 999.99")
				    @ nLin,148 PSAY TransForm((cIndex)->COMISS,"@E 999,999,999.99")
				    @ nLin,165 PSAY (cIndex)->SITUACAO
				    If Alltrim((cIndex)->TIPO) == "V"
				    	@ nLin,176 PSAY "VEN"
				    ElseIf Alltrim((cIndex)->TIPO) == "C"
				    	@ nLin,176 PSAY "CLI"
				    Else
				    	@ nLin,176 PSAY "PRO"
				    EndIf
				    @ nLin,184 PSAY Substr((cIndex)->PRODUTO,1,25)   
				EndIf
				
			  	nBase  += TotalVend(@aTotVend2)
				nTotal += (cIndex)->COMISS

				nLin++
				dbSelectArea(cIndex)
				DbSkip()
			Else 
				nLin++
				If mv_par10 == 1
					@ nLin,69 PSAY STR0016 //"Total ..."
					@ nLin,81 PSAY TransForm(nBase,"@E 99,999,999,999.99")
				    @ nLin,107 PSAY TransForm(nTotal,"@E 999,999,999.99")
				Else
					@ nLin,100 PSAY STR0016 //"Totais ..."
					@ nLin,121 PSAY TransForm(nBase,"@E 99,999,999,999.99")
		    		@ nLin,148 PSAY TransForm(nTotal,"@E 999,999,999.99")
				EndIf
	
				If mv_par09 == 2
					AgrupVenda(aResumo,cVendedor, cNomeVen,nBase, nTotal)
				EndIf
				nLin++
				If mv_par10 == 1
					@ nLin,00 PSAY Replicate("-",132)
				Else
					@ nLin,00 PSAY Replicate("-",200)
				EndIf
				nLin++
				
				nTotalT += nTotal
				nBaseT  += nBase
				
				nTotal  := 0
				nBase   := 0
				
				SA1->(dbSeek(xFilial("SA1")+(cIndex)->VENDEDOR))
				cNomeVen := Left(SA1->A1_NOME,25) 
				@ nLin,00 PSAY STR0015+(cIndex)->VENDEDOR+"-"+cNomeVen //"Vendedor : "
				nLin++
				cVendedor := (cIndex)->VENDEDOR
			EndIf
		EndIf
	End
	
	nLin++
	
	If mv_par10 == 1
		@ nLin,69 PSAY STR0016 //"Totais ..."
		@ nLin,81 PSAY TransForm(nBase,"@E 99,999,999,999.99")
	    @ nLin,107 PSAY TransForm(nTotal,"@E 999,999,999.99") //115
	Else
		@ nLin,100 PSAY STR0016 //"Totais ..."
		@ nLin,121 PSAY TransForm(nBase,"@E 99,999,999,999.99")
	    @ nLin,148 PSAY TransForm(nTotal,"@E 999,999,999.99")
	EndIf
	
	If mv_par09 == 2
		AgrupVenda(aResumo,cVendedor, cNomeVen,nBase, nTotal)
	EndIf
	nLin++
	If mv_par10 == 1
		@ nLin,00 PSAY Replicate("-",132)
	Else
		@ nLin,00 PSAY Replicate("-",200)
	EndIf
	nLin++

	nTotalT += nTotal
	nBaseT  += nBase
	
	If mv_par10 == 1
		@ nLin,65  PSAY STR0038 //"Total Geral ..."
		@ nLin,81  PSAY TransForm(nBaseT,"@E 99,999,999,999.99")
		@ nLin,107 PSAY TransForm(nTotalT,"@E 999,999,999.99")
	Else
		@ nLin,100 PSAY STR0038 //"Total Geral ..."
		@ nLin,121 PSAY TransForm(nBaseT,"@E 99,999,999,999.99")
	    @ nLin,148 PSAY TransForm(nTotalT,"@E 999,999,999.99")
	EndIf
	nLin++
	If !Empty(aResumo)
	    nLin := Cabec(,STR0017,"","sm4c040")//"VENDEDOR                                           TOTAL BASE         TOTAL COMISSAO"
		nLin++
	
		ASort(aResumo, , , {|x,y|x[4] > y[4]})

		For nI := 1 to Len(aResumo)
			If nLin > 57
				nLin := Cabec(,STR0017,"","sm4c040") //"VENDEDOR                                           TOTAL BASE         TOTAL COMISSAO"
				nLin++
		    EndIf
			//impressao	
		    @ nLin,00 PSAY aResumo[nI][1]
    	    @ nLin,10 PSAY SubStr(aResumo[nI][2],1,30) 	    
		    @ nLin,60 PSAY TransForm (aResumo[nI][3], "@E 999,999,999.99")
    	    @ nLin,82 PSAY TransForm (aResumo[nI][4], "@E 999,999,999.99")		     
			nLin++  
		Next nI
		nLin++ 
		@ nLin,28  PSAY STR0038  //"Total Geral ..."
		@ nLin,60  PSAY TransForm(nBaseT,"@E 999,999,999.99")
		@ nLin,82 PSAY TransForm(nTotalT,"@E 999,999,999.99")
		    
    EndIf
	Roda()

EndIf	

dbSelectArea("SF2")

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GeraPeloE3ºAutor  ³Flúvio              º Data ³  07/13/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Processa as comissoes geradas (Geradas ou Pagas)           º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ sm4c040                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function GeraPeloE3(cPessoa,cVend,cSerie,nComis1,lSetPrint,oReport)
Local lFilSE3   := .T.
Local aSaldoRen := {}
Local lTitRen   := .F.
Local cNumTit   := ""
Local cSerTit   := ""
Local cParTit   := ""
Local cPedido    := Space(TamSX3("C9_PEDIDO")[1])

Default cSerie   := ""

DbSelectArea("SE3")
DbSetOrder(1)
DbSeek(xFilial("SE3")+cVend+SF2->F2_DOC+cSerie)
While 	SE3->(! EOF()) .And. ;
		(SE3->E3_FILIAL == xFilial("SE3")) .And. (SF2->F2_DOC == SE3->E3_NUM) .And.;
		(SE3->E3_PESSOA == cVend) .And. (cSerie == SE3->E3_SERIE)

	If !lSetPrint
		lFilSE3 := IIF(!Empty(oReport:Section(3):GetAdvplExp("SE3")),&("SE3->("+oReport:Section(3):GetAdvplExp("SE3")+")"),.T.) 
	EndIf
	
	If !SE3->E3_ORIGEM == "E" 
		lTitRen := VerRenE3(@aSaldoRen,SF2->F2_PESSOA)
	EndIf

	dbSelectArea("SC9")				
	dbSetOrder(1)	
	If !lTitRen .And. dbSeek(xFilial("SC9")+SF2->F2_DOC+SF2->F2_SERIE)			
		cPedido := SC9->C9_PEDIDO		
	EndIf

	If lFilSE3
		If (mv_par06 == 4) .Or. (Empty(SE3->E3_DATA) .And. (mv_par06 == 1) .AND. !Empty(SE3->E3_NUMCOM) ) .Or. ;
					 (!Empty(SE3->E3_DATA) .And. (mv_par06 == 3)) .OR.;
						( mv_par06 == 2 .AND. Empty(SE3->E3_DATA)	.AND. Empty(SE3->E3_NUMCOM) )	
			If ( SE3->E3_DTCOMIS >= mv_par07 .And. ;
					SE3->E3_DTCOMIS <= mv_par08 .And. ;
					IIF(SE3->E3_ORIGEM == 'M',; 
			 	  	SE3->E3_PRODUTO >= mv_par11 .And. ;
				   	SE3->E3_PRODUTO <= mv_par12, .T.))
			   If ASCAN(aRecsSE3, SE3->(RECNO())) == 0
				   If !Empty(SE3->E3_TITORIG)
				   		cNumTit   := SE3->E3_TITORIG
						cSerTit   := SE3->E3_SERORIG
						cParTit   := SE3->E3_PARORIG
				   Else
				   		cNumTit   := SE3->E3_NUM
						cSerTit   := SF2->F2_SERIE
						cParTit   := SE3->E3_PARCELA
				   EndIf
			   
			   		AADD(aRecsSE3, SE3->( RECNO() ))
					RecLock(cIndex,.T.) 
					(cIndex)->FILIAL	    := SE3->E3_FILIAL
					(cIndex)->VENDEDOR	:= SE3->E3_PESSOA
					(cIndex)->NUMERO		:= Iif(lTitRen,aSaldoRen[1][2],cNumTit)
					(cIndex)->PARCELA		:= Iif(lTitRen,aSaldoRen[1][3],cParTit)
					(cIndex)->PESSOA		:= cPessoa
					(cIndex)->DESCNOME   := SubStr(Alltrim(POSICIONE("SA1",1,cPessoa,"A1_NOME")),1,25)
					(cIndex)->PRODUTO		:= SE3->E3_PRODUTO
					(cIndex)->EMISSAO		:= SE3->E3_DTCOMIS
					(cIndex)->BAIXA		:= SE3->E3_DATA
					(cIndex)->PERC		:= SE3->E3_PORC
					(cIndex)->SERIE		:= Iif(lTitRen,aSaldoRen[1][4],cSerTit)
					(cIndex)->EMISSAONF	:= SF2->F2_EMISSAO
					(cIndex)->TIPO		:= SE3->E3_TIPO
					(cIndex)->TIPOCOMI	:= SE3->E3_ORIGEM
					(cIndex)->PEREMISSAO	:= ComisVenda("F2_PEMISS")
					(cIndex)->PERBAIXA	:= ComisVenda("F2_PBAIXA")
					(cIndex)->BASE		:= xMoeda(Iif(lTitRen,aSaldoRen[1][1],SE3->E3_BASE) ,1,mv_par05,dDatabase)
					(cIndex)->PERC	 	:= SE3->E3_PORC
					(cIndex)->CTRCOM    := SE3->E3_CTRCOM
					If Empty(SE3->E3_DATA)
						If Empty(SE3->E3_NUMCOM)
								(cIndex)->SITUACAO		:= "PREVISTA"
						Else
							(cIndex)->SITUACAO 		:= "GERADA  "
						EndIf
						(cIndex)->COMISS		    := xMoeda(SE3->E3_COMISS,1,mv_par05,dDatabase)
					Else
						(cIndex)->COMISS		    := xMoeda(SE3->E3_COMISS,1,mv_par05,SE3->E3_DATA)
							(cIndex)->SITUACAO 		:= "PAGA    "
					EndIf
			
					(cIndex)->PEDIDO		:= cPedido
					MsUnlock()
				EndIf
			EndIf
		EndIf
	EndIf
	aSaldoRen := {}
	lTitRen   := .F.
	SE3->(dbSkip())
End	

Return()

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³sm4c040   ºAutor  ³Flúvio              º Data ³  07/13/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Processa as comissoes dos lançamentos em aberto (Previstas)º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ sm4c040                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function GeraPeloE1(cPessoa,cVend,nPercom,nBasCom,cComis, cCodProd,oReport,lSetPrint,aSaldoRen,nI,lVldProd)
Local lFilSE1    := .T.
Local lSaldoRen  := .F.
Local cPedido    := Space(TamSX3("C9_PEDIDO")[1])
Local cNum        := ""
Local cParc      := ""
Local cSerie     := ""
Default cComis	  := "V"
Default cCodProd:= Space(15)
Default lVldProd := .F.
If Len(aSaldoRen) > 1 .And. nI > 0
	lSaldoRen := aSaldoRen[nI][1] > 0
EndIf

If !lSetPrint
	lFilSE1  := IIF(!Empty(oReport:Section(3):GetAdvplExp("SE1")),&("SE1->("+oReport:Section(3):GetAdvplExp("SE1")+")"),.T.)
EndIf

If ((cCodProd >= mv_par11 .And. cCodProd <= mv_par12) .OR. lVldProd) .And. (SE1->E1_VENCREA >= mv_par07 .And. SE1->E1_VENCREA <= mv_par08) .And. lFilSE1 .And. nBasCom > 0 
	dbSelectArea("SC9")				
	dbSetOrder(1)	
	If !lSaldoRen .And. dbSeek(xFilial("SC9")+SF2->F2_DOC+SF2->F2_SERIE)
		cPedido := SC9->C9_PEDIDO		
	EndIf
	cNum := Iif(lSaldoRen,aSaldoRen[nI][2],SE1->E1_NUM)
	cParc := Iif(lSaldoRen,aSaldoRen[nI][3],SE1->E1_PARCELA)
	cSerie := Iif(lSaldoRen,aSaldoRen[nI][4],SE1->E1_SERIE)
	dbSelectArea(cIndex)
	RecLock(cIndex,.T.)
	(cIndex)->FILIAL	    := SE1->E1_FILIAL	
	(cIndex)->VENDEDOR	:= cVend
	(cIndex)->NUMERO		:= Iif(lSaldoRen,aSaldoRen[nI][2],SE1->E1_NUM)
	(cIndex)->PARCELA		:= Iif(lSaldoRen,aSaldoRen[nI][3],SE1->E1_PARCELA)
	(cIndex)->SERIE		:= Iif(lSaldoRen,aSaldoRen[nI][4],SE1->E1_SERIE)
	(cIndex)->PESSOA		:= cPessoa
	(cIndex)->DESCNOME   := SubStr(Alltrim(POSICIONE("SA1",1,cPessoa,"A1_NOME")),1,25)
    (cIndex)->PERC		:= nPercom
	(cIndex)->BASE        := nBasCom
	(cIndex)->COMISS		:= (cIndex)->BASE*(nPercom/100)
	(cIndex)->EMISSAONF	:= SF2->F2_EMISSAO
	(cIndex)->SITUACAO 	:= "PREVISTA"
	(cIndex)->TIPO		:= cComis
	(cIndex)->PEREMISSAO	:= ComisVenda("F2_PEMISS")
	(cIndex)->PERBAIXA	:= ComisVenda("F2_PBAIXA")
	(cIndex)->PRODUTO		:= cCodProd
	(cIndex)->TIPOCOMI	:= "B"
	(cIndex)->PEDIDO     := cPedido
	(cIndex)->FILORIG    := SE1->E1_FILORIG 
	MsUnlock()
EndIf

Return()

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AgrupVenda        ³David Moraes         º Data ³  31/01/12  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Agrupa os vendedores                                        º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AgrupVenda(aResumo,cVendedor, cNomeVen,nTotBase, nTotComis)
Local nProd := 0
Local lRet  := .T.

If(nProd := aScan(aResumo, {|x| x[1] == (cIndex)->VENDEDOR })) > 0
	aResumo[nProd][3] += nTotBase
	aResumo[nProd][4] += nTotComis
Else
	aAdd(aResumo,{cVendedor, cNomeVen, nTotBase, nTotComis})
EndIf

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ TipoComis        ³David Moraes         º Data ³  07/02/12  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Retorna o tipo de comissão                                  º±±
±±º          ³cTipo = (cIndex)->TIPO                                      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function TipoComis(cTipo)
Local cRet := ""

If Alltrim(cTipo) == "V"
  	cRet :=  "VEN"
ElseIf Alltrim(cTipo) == "C"
 	cRet :=  "CLI"
Else
  	cRet := "PRO"
EndIf

Return cRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ ComisVenda ³David Moraes               º Data ³  07/02/12  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Percentual de comissão na emissão e na baixa               º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ComisVenda(cCampo)
Local nRet := 0

If (cIndex)->VENDEDOR == SF2->F2_VEND1
	nRet := &("SF2->"+cCampo+"1")
ElseIf (cIndex)->VENDEDOR == SF2->F2_VEND2
	nRet := &("SF2->"+cCampo+"2")
ElseIf (cIndex)->VENDEDOR == SF2->F2_VEND3
	nRet := &("SF2->"+cCampo+"3")
EndIf

Return nRet

//-------------------------------------------------------------------
/*/{Protheus.doc} VerRen
Verifica se o titulo foi renegociado
@author Guilherme Spadaccia
@since 26/07/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function VerRen(aSaldoRen,cChave)
Local lRet      := .F.
Local nRecSEZ    := 0
Local nRecSE1    := 0
Local nIndSEZ    := 0
Local nIndSE1    := 0

Default cChave    := SE1->(E1_FILIAL+E1_NUM+E1_PARCELA+E1_TIPO+E1_PESSOA+E1_SERIE)

nIndSE1 := SE1->(IndexOrd())
nRecSE1 := SE1->(Recno())
nIndSEZ := SEZ->(IndexOrd())
nRecSEZ := SEZ->(Recno())

If SE1->E1_SALDO == 0 
	DbSelectArea("SEZ")
	DbSetOrder(1)
	If DbSeek(xFilial("SEZ")+"R"+cChave)
		SE1->(DbSetOrder(1))
		While !SEZ->(EOF()) .And. Alltrim(cChave) == Alltrim(SEZ->EZ_CHORIG)
			If SE1->(DbSeek(Alltrim(SEZ->EZ_CHDEST)+E1_FILORIG)) //pega a filial de origem do registro posicionado da SB1 
				lRet := VerRen(@aSaldoRen)
				If !lRet .And. (SE1->E1_SALDO > 0)
					Aadd(aSaldoRen,{SE1->E1_SALDO,SE1->E1_NUM,SE1->E1_PARCELA,SE1->E1_SERIE,SE1->E1_TIPO,SE1->E1_PESSOA,SE1->E1_VALOR})
				EndIf
			EndIf
			SEZ->(DbSkip())
		EndDo
	EndIf
EndIf
SE1->(DbSetOrder(nIndSE1))
SE1->(DbGoTo(nRecSE1))
SEZ->(DbSetOrder(nIndSEZ))
SEZ->(DbGoTo(nRecSEZ))

Return lRet

/*/{Protheus.doc} PosiSE1
Posiciona na SE1 para caso o título tenha sido renegociado e baixado
trazer as informações corretas no relatório.
@author Guilherme Spadaccia
@since 26/07/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function PosiSE1(cChave,cSerie)
Local lRet       := .F.

SE1->(DbSetOrder(1))
If SE1->(DbSeek(cChave))
	While !SE1->(EOF()) .And. cChave == SE1->(E1_FILIAL+E1_NUM)
		If SE1->E1_SERIE == cSerie
			lRet   := .T.
			cChave := SE1->(E1_FILIAL+E1_NUM+E1_PARCELA+E1_TIPO+E1_PESSOA+E1_SERIE)
			Exit
		EndIf
		SE1->(DbSkip())
	EndDo
EndIf
Return lRet

/*/{Protheus.doc} TotalVend
Verifica o saldo para cada vendedor

@param aVend, array, Valores totais para cada vendedor
@return Valor total de cada vendedor

@author Bruno Akyo Kubagawa
@since 31/10/2013
@version 1.0
/*/
Static Function TotalVend(aVend)
Local nRet := 0
Local nPos := 0
Default aVend := {"",0}

If (nPos := aScan(aVend,{|X| X[1] == (cIndex)->VENDEDOR } )) > 0 .And. !aVend[nPos][3]
	nRet := aVend[nPos][2]
	aVend[nPos][3] := .T.
EndIf

Return nRet

/*/{Protheus.doc} VerRenE3
Busca a comissão ja baixada

@param aSaldoRen, Array, armazena os titulos renegociados baixados
@param cPessoa, caracter, codigo da pessoa
@return .T. se encontrou o titulo renegociado baixado

@author Bruno Akyo Kubagawa
@since 31/10/2013
@version 1.0
/*/
Static Function VerRenE3(aSaldoRen,cPessoa)
Local lRet      := .F.
Local cNumOrig  := ""	
Local cSeriOrig := ""
Local cParcOrig := ""
Local cChave     := ""
Local nRecSEZ    := 0
Local nRecSE1    := 0
Local nIndSEZ    := 0
Local nIndSE1    := 0
 
cNumOrig   := SE3->E3_TITORIG
cSeriOrig   := SE3->E3_SERORIG
cParcOrig   := SE3->E3_PARORIG

If !Empty(cNumOrig) .And. !Empty(cSeriOrig)
	DbSelectArea("SEZ")
	nIndSEZ := SEZ->(IndexOrd())
	nRecSEZ := SEZ->(Recno())
	SEZ->(DbSetOrder(2))
	cChave := xFilial("SEZ") + cNumOrig + cParcOrig + "8" + cPessoa + cSeriOrig
	If SEZ->(DbSeek(xFilial("SEZ")+"R"+cChave))
		nIndSE1 := SE1->(IndexOrd())
		nRecSE1 := SE1->(Recno())
		SE1->(DbSetOrder(1))
		While !SEZ->(EOF()) .And. Alltrim(cChave) == Alltrim(SEZ->EZ_CHDEST)
			If SE1->(DbSeek(SEZ->EZ_CHORIG))
				lRet := .T.
				//If (nPos := aScan(aSaldoRen,{|X| X[5] == SEZ->EZ_CHDEST })) == 0 
					Aadd(aSaldoRen,{SE3->E3_BASE,SE3->E3_TITORIG,SE3->E3_PARORIG,SE3->E3_SERORIG,SEZ->EZ_CHDEST})
				//Else
				//	aSaldoRen[nPos][1] += SE3->E3_BASE
				//EndIf
				Exit
			EndIf
			SEZ->(DbSkip())
		EndDo
		SE1->(DbSetOrder(nIndSE1))
		SE1->(DbGoTo(nRecSE1))
	EndIf
	SEZ->(DbSetOrder(nIndSEZ))
	SEZ->(DbGoTo(nRecSEZ))
EndIf

Return lRet

/*/{Protheus.doc} GetSalRen
Busca o valor do titulo original

@param cChave, caracter, chave de pesquisa
@return Vetor com valor do titulo e o saldo

@author Bruno Akyo Kubagawa
@since 31/10/2013
@version 1.0
/*/
Static Function GetSalRen(cChave)
Local nRecSE1    := 0
Local nIndSE1    := 0
Local aRet      := {}

nIndSE1 := SE1->(IndexOrd())
nRecSE1 := SE1->(Recno())
SE1->(DbSetOrder(1))
If SE1->(DbSeek(xFilial("SE1")+cChave))
	aRet := {SE1->E1_VALOR,SE1->E1_SALDO}
EndIf
SE1->(DbSetOrder(nIndSE1))
SE1->(DbGoTo(nRecSE1))

Return aRet

/*/{Protheus.doc} GetTotRen
Busca o valor do titulo renegociado

@param cChave, caracter, chave de pesquisa
@return Valor total da renegociação

@author Bruno Akyo Kubagawa
@since 31/10/2013
@version 1.0
/*/
Static Function GetTotRen(cChave)
Local nTotal := 0
	DbSelectArea("SEZ")
	SEZ->(DbSetOrder(2))
	SE1->(DbSetOrder(1))
	If SEZ->(DbSeek(xFilial("SEZ")+"R"+xFilial("SE1")+cChave))
		While !SEZ->(EOF()) .And. Alltrim(xFilial("SE1")+cChave) == Alltrim(SEZ->EZ_CHDEST)
			nTotal +=  SEZ->EZ_VALOR + SEZ->EZ_DESCREN
			SEZ->(DbSkip())
		EndDo	
	EndIf
Return nTotal

/*/{Protheus.doc} GetTotal
Realiza as buscas totais para cada vendedor


@return Vetor com os totais para cada vendedor

@author Bruno Akyo Kubagawa
@since 31/10/2013
@version 1.0
/*/
Static Function GetTotal()
Local nRec := (cIndex)->(Recno())
Local nTam := Len((cIndex)->VENDEDOR+(cIndex)->PESSOA+(cIndex)->NUMERO+(cIndex)->SERIE)
Local aVendedor := {}
Local aTitulos := {}
Local i, j
Local cVendedor := ""
Local nBase := 0
local nTotalValRe := 0
Local cTit := ""
Local aRet := {}
Local nIndSE1 := SE1->(IndexOrd())
Local nRecSE1 := SE1->(Recno())
Local nIndSEZ := SEZ->(IndexOrd())
Local nRecSEZ := SEZ->(Recno())
Local nItens  := 0
Local cChave
Local cChaveB


	(cIndex)->(DbGoTop())
	While (cIndex)->(!Eof())
		If aScan(aVendedor, (cIndex)->VENDEDOR) == 0 
			aAdd(aVendedor,(cIndex)->VENDEDOR)
		EndIf
		If AllTrim((cIndex)->SERIE) == "REN"
			DbSelectArea("SEZ")
			SEZ->(DbSetOrder(2))
			SE1->(DbSetOrder(1))
			nTotalValRe:= 0
			If SEZ->(DbSeek(xFilial("SEZ")+"R"+(cIndex)->FILIAL+(cIndex)->NUMERO+(cIndex)->PARCELA+"8"+(cIndex)->PESSOA+(cIndex)->SERIE))
				While !SEZ->(EOF()) .And. Alltrim((cIndex)->FILIAL+(cIndex)->NUMERO+(cIndex)->PARCELA+"8"+(cIndex)->PESSOA+(cIndex)->SERIE) == Alltrim(SEZ->EZ_CHDEST)
					nTotalValRe += SEZ->EZ_VALOR
					SEZ->(DbSkip())
				EndDo	
			EndIf
			If SEZ->(DbSeek(xFilial("SEZ")+"R"+(cIndex)->FILIAL+(cIndex)->NUMERO+(cIndex)->PARCELA+"8"+(cIndex)->PESSOA+(cIndex)->SERIE))
				While !SEZ->(EOF()) .And. Alltrim((cIndex)->FILIAL+(cIndex)->NUMERO+(cIndex)->PARCELA+"8"+(cIndex)->PESSOA+(cIndex)->SERIE) == Alltrim(SEZ->EZ_CHDEST)
					If SE1->(DbSeek(SubStr(SEZ->EZ_CHORIG,1,25)+(cIndex)->FILORIG)) 						 
						aAdd(aTitulos,{(cIndex)->VENDEDOR+SE1->E1_PESSOA+SE1->E1_NUM+SE1->E1_SERIE+SE1->E1_PARCELA,SE1->E1_PARCELA,(cIndex)->VENDEDOR,(cIndex)->BASE,"",(cIndex)->TIPO, (cIndex)->SERIE})						
					EndIf
					If (cIndex)->BASE == nTotalValRe
						Exit
					EndIf
					SEZ->(DbSkip())
				EndDo
			EndIf
		Else
			cChave := (cIndex)->VENDEDOR+(cIndex)->PESSOA+(cIndex)->NUMERO+(cIndex)->SERIE
			cChaveB := cChave+(cIndex)->PARCELA+(cIndex)->CTRCOM
			cParc := (cIndex)->PARCELA
			cVendedor := (cIndex)->VENDEDOR
			nBase := (cIndex)->BASE
			nItens := VerificaItens((cIndex)->VENDEDOR, (cIndex)->PESSOA, (cIndex)->NUMERO, (cIndex)->SERIE)
			If (cIndex)->TIPOCOMI == "E"
				If (nPos := aScan(aTitulos, { |X| cChave ==  X[1] .AND. (cIndex)->TIPO == X[6]})) == 0
					aAdd(aTitulos,{cChave,cParc,cVendedor,nBase, "E",(cIndex)->TIPO})
				ElseIf aTitulos[nPos, 5] == "B"
					aTitulos[nPos, 4] := nBase
					aTitulos[nPos, 5] := "E"
				ElseIf AllTrim(Upper((cIndex)->TIPO)) == "P" .And. AllTrim(Upper(aTitulos[nPos, 6])) == "P" .And. aTitulos[nPos, 5] == "E" 
					aTitulos[nPos, 4] += nBase
				EndIf
			Else
				nPos := aScan(aTitulos, { |X| X[1] == cChaveB})
				If nPos == 0
					aAdd(aTitulos,{cChaveB,cParc,cVendedor,0,"B",(cIndex)->TIPO})
					nPos := aScan(aTitulos, { |X| X[1] == cChave})
					If nPos == 0
						aAdd(aTitulos,{cChave,cParc,cVendedor,nBase, "B",(cIndex)->TIPO})
					ElseIf aTitulos[nPos, 5] == "B"
						aTitulos[nPos, 4] += nBase
					EndIf
				ElseIf AllTrim(Upper((cIndex)->TIPO)) == "P" .And. aScan(aTitulos, { |X| X[1] == cChave .And. X[5] == "B"}) > 0 .And. aTitulos[nPos, 4] > 0
					aTitulos[nPos, 4] += nBase
				ElseIf nItens > 1
					aAdd(aTitulos,{cChaveB,cParc,cVendedor,0,"B",(cIndex)->TIPO})
					nPos := aScan(aTitulos, { |X| X[1] == cChave})
					If nPos > 0
						aAdd(aTitulos,{cChave,cParc,cVendedor,nBase, "B",(cIndex)->TIPO})
					ElseIf aTitulos[nPos, 5] == "B"
						aTitulos[nPos, 4] += nBase
					EndIf
				EndIf
			EndIf
		EndIf

		(cIndex)->(DbSkip())
	EndDo
	(cIndex)->(DbGoTo(nRec))
	
	For i := 1 To Len(aVendedor)
		cVendedor := aVendedor[i]
		nBase := 0
		
		For j := 1 To Len(aTitulos)	
			If aTitulos[j][3] == cVendedor
				nBase += aTitulos[j][4]
			EndIf
		Next j
		aAdd(aRet,{cVendedor,nBase,.F.}) 
	Next

SE1->(DbSetOrder(nIndSE1))
SE1->(DbGoTo(nRecSE1))
SEZ->(DbSetOrder(nIndSEZ))
SEZ->(DbGoTo(nRecSEZ))

Return aRet

/*/{Protheus.doc} GeraManE3
Realiza as buscas de todas as comissões lançadas manualmente
@param cVend, caracter, codigo do vendedor
@param lSetPrint, boolean, indice se é setprint
@param oReport, object, objeto do TReport

@author Bruno Akyo Kubagawa
@since 23/12/2013
@version 1.0
/*/
Static Function GeraManE3(lSetPrint,oReport)
Local lFilSE3   := .T.
Local aAreaSE3  := SE3->(GetArea())

DbSelectArea("SE3")
DbSetOrder(8)
SE3->(DbGoTop())
While 	SE3->(! EOF())

	If !(SE3->E3_FILIAL == xFilial("SE3") .And. SE3->E3_PESSOA >= MV_PAR03 .And.;
				 SE3->E3_PESSOA <= MV_PAR04 .And. SE3->E3_ORIGEM == "M")
		SE3->(DbSkip())
		Loop
	EndIf

	If !lSetPrint
		lFilSE3 := IIF(!Empty(oReport:Section(3):GetAdvplExp("SE3")),&("SE3->("+oReport:Section(3):GetAdvplExp("SE3")+")"),.T.) 
	EndIf
	
	If lFilSE3
		If (mv_par06 == 4) .Or. (Empty(SE3->E3_DATA) .And. !Empty(SE3->E3_NUMCOM) .And. (mv_par06 == 1)) .Or. ;
			 (!Empty(SE3->E3_DATA) .And. (mv_par06 == 3))  .OR.;
				( mv_par06 == 2 .AND. Empty(SE3->E3_DATA)	.AND. Empty(SE3->E3_NUMCOM) )	
					
			If SE3->E3_DTCOMIS >= mv_par07 .And. ;
			   SE3->E3_DTCOMIS <= mv_par08 .And. ;
			   IIF(SE3->E3_ORIGEM == 'M',; 
			   SE3->E3_PRODUTO >= mv_par11 .And. ;
			   SE3->E3_PRODUTO <= mv_par12, .T.)
			   	   
				RecLock(cIndex,.T.) 
				(cIndex)->FILIAL		:= SE3->E3_FILIAL
				(cIndex)->VENDEDOR	:= SE3->E3_PESSOA
				(cIndex)->NUMERO		:= SE3->E3_NUM
				(cIndex)->PARCELA		:= SE3->E3_PARCELA
				(cIndex)->PESSOA		:= SE3->E3_CLIENTE
				(cIndex)->DESCNOME   := IIF (Alltrim(POSICIONE("SA1",1,SE3->E3_CLIENTE,"A1_NOME")) = "", "Comissão sem cliente", SubStr(Alltrim(POSICIONE("SA1",1,SE3->E3_CLIENTE,"A1_NOME")),1,25))
				(cIndex)->PRODUTO		:= SE3->E3_PRODUTO
				(cIndex)->EMISSAO		:= SE3->E3_DTCOMIS
				(cIndex)->BAIXA		:= SE3->E3_DATA
				(cIndex)->PERC		:= SE3->E3_PORC
				(cIndex)->SERIE		:= SE3->E3_SERIE
				(cIndex)->EMISSAONF	:= SF2->F2_EMISSAO
				(cIndex)->TIPO		:= SE3->E3_TIPO
				(cIndex)->TIPOCOMI	:= SE3->E3_ORIGEM
				(cIndex)->PEREMISSAO := 0
				(cIndex)->PERBAIXA	:= 0
				(cIndex)->BASE		:= xMoeda(SE3->E3_BASE ,1,mv_par05,dDatabase)
				(cIndex)->PERC	 	:= SE3->E3_PORC
				(cIndex)->CTRCOM     := SE3->E3_CTRCOM
				If Empty(SE3->E3_DATA)
					If Empty(SE3->E3_NUMCOM)
						(cIndex)->SITUACAO 		:= "PREVISTA"
					Else
						(cIndex)->SITUACAO 		:= "GERADA  "
					EndIf
					(cIndex)->COMISS	:= xMoeda(SE3->E3_COMISS,1,mv_par05,dDatabase)
				Else
					(cIndex)->COMISS	:= xMoeda(SE3->E3_COMISS,1,mv_par05,SE3->E3_DATA)
					(cIndex)->SITUACAO 	:= "PAGA    "
				EndIf
				MsUnlock()
			EndIf
		EndIf
	EndIf
	SE3->(dbSkip())
End	

RestArea(aAreaSE3)
Return() 


/*/{Protheus.doc} VerificaItens
Verifica se uma nota possui mais do que um item
@param cVend, caractere, código do vendedor
@param cPessoa, caractere, código do cliente
@param cNum, caractere, número do documento de saída
@param cSerie, caractere, número da série da nota

@author Roberto Soares
@since 21/02/2017
@version 1.0
/*/
Static Function VerificaItens(cVend, cPessoa, cNum, cSerie)
Local nRet  := 0
Local aArea := GetArea()

dbSelectArea("SD2")
dbSetOrder(1) // D2_DOC+D2_SERIE+D2_PESSOA+D2_TIPO+D2_ITEM
dbSeek(xFilial("SD2")+cNum+cSerie+cPessoa, .T.)

While !EoF() .And. SD2->D2_FILIAL == xFilial("SD2") .And. SD2->D2_DOC == cNum;
		.And. SD2->D2_SERIE == cSerie .And. SD2->D2_PESSOA == cPessoa 
	nRet += 1
	dbSkip()
End

RestArea(aArea)

Return nRet