#INCLUDE "sm4c070.ch"
#Include "Protheus.ch"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ SM4C070  ³ Autor ³ Thiago Cachello       ³ Data ³11.04.2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Relatorio Gerencial de vendas (Vendedor/Produto/Regiao)    ³±±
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
Function SM4C070()
               
Local aArea		:= GetArea()
Local aAreaSF2	    := SF2->(GetArea())
Local aAreaSD2	    := SD2->(GetArea())  
Local cPerg        := "M4C070"
Local aPerg        := SmPergunte(cPerg)
Local lImpLayout  := .T.
Local nQuebra1	, nQuebra2, nQuebra3 := 0
Local lQuebra1, lQuebra2, lQuebra3 := .F.
                        
Private cArquivo  := CriaTrab(,.F.)
Private cAgrFil   := "  " // Agrupamento da filial

If FindFunction("TRepInUse") .And. TRepInUse()
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Interface de impressão                                                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If Pergunte(cPerg,.T.)
		oReport:= ReportDef(cPerg)
		oReport:PrintDialog()
	EndIf
Else
	Pergunte(cPerg,.T.)
	
	nQuebra1	 := mv_par10 
	nQuebra2    := mv_par11
	nQuebra3    := mv_par12
	
	SetPrint("SM4C070",STR0001,cPerg,132,.F.,.T.) //'Relatorio de Vendas'
	
	/*
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Os parametros Quebra1, Quebra2 e Quebra3 nao podem ser alterados na tela de impressao,        ³
	//³porque o layout e definido na primeira tela de parametros.                                    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	*/
	If nQuebra1 <> MV_PAR10
		lImpLayout := .F.
		lQuebra1   := .T.
	ElseIf nQuebra2 <> MV_PAR11 .And. lImpLayout
		lImpLayout := .F.
		lQuebra2   := .T.
	ElseIf nQuebra3 <> MV_PAR12 .And. lImpLayout
		lImpLayout := .F.
		lQuebra3   := .T.
	EndIf
	
	If lImpLayout
		SetDefault()
	
		lSetPrint := .T.
		RptStatus({|lEnd| M4C070IMP(@lEnd,lSetPrint)},STR0001)  //'Relatorio de Vendas'
	
		EndPrint()
	Else		
		If lQuebra1
			MsgAlert(STR0045,STR0044)//"O parâmetro MV_PAR10 (Quebra 1) não pode ser alterado na tela de impressão!"
		ElseIf lQuebra2
			MsgAlert(STR0046,STR0044)//"O parâmetro MV_PAR11 (Quebra 2) não pode ser alterado na tela de impressão!"
		Else
			MsgAlert(STR0047,STR0044)//"O parâmetro MV_PAR12 (Quebra 3) não pode ser alterado na tela de impressão!"
		EndIf
	EndIf
EndIf


RestArea(aAreaSF2)
RestArea(aAreaSD2)
RestArea(aArea)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ReportDef ºAutor  ³David Moraes        º Data ³  05/03/12   º±±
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
Local nValidQuebra := 0
Local oSec1
Local oSec2
Local oSec21
Local oTotFil
Local oTotEmp
Local nQuebra1	 := mv_par10 
Local nQuebra2 := mv_par11
Local nQuebra3 := mv_par12  

If nQuebra1 == 1 .And. nQuebra2 == 1 .And. nQuebra3 == 1
	nValidQuebra := 1
	cString      := STR0018 	//"VENDEDOR - PRODUTO  - REGIAO"			
ElseIf nQuebra1 == 1 .And. nQuebra2 == 2 .And. nQuebra3 == 3	
	nValidQuebra := 2
	cString       := STR0019 //"VENDEDOR - REGIAO   - PRODUTO"
ElseIf nQuebra1 == 2 .And. nQuebra2 == 3 .And. nQuebra3 == 1	
	nValidQuebra := 3	
	cString       := STR0020 //"PRODUTO  - VENDEDOR - REGIAO"		
ElseIf nQuebra1 == 2 .And. nQuebra2 == 2 .And. nQuebra3 == 2 	
	nValidQuebra := 4
	cString       := STR0021 //"PRODUTO  - REGIAO   - VENDEDOR"
ElseIf nQuebra1 == 3 .And. nQuebra2 == 3 .And. nQuebra3 == 3//
	nValidQuebra := 5
	cString       := STR0022 //"REGIAO   - VENDEDOR - PRODUTO"
ElseIf nQuebra1 == 3 .And. nQuebra2 == 1 .And. nQuebra3 == 2
	nValidQuebra := 6
	cString       := STR0023 //"REGIAO   - PRODUTO  - VENDEDOR"
Else
	cString       := STR0024
	nValidQuebra := 0
EndIf

oReport:= TReport():New("SM4C070",STR0001+" Por "+cString,If(.F.,Nil,cPerg), {|oReport| ReportPrint(oReport,nValidQuebra,nQuebra1,nQuebra2,nQuebra3)},STR0001,,,,,.F.)//'Relatorio de Vendas'
oReport:SetPortrait()       //Define a orientação de página do relatório como retrato.
oReport:SetTotalInLine(.F.)//Define que o acumulador será impresso em linhas.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ "Cabeçalho Empresa/Filial"   |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oSec1:= TRSection():New(oReport,STR0029,{cArquivo},,,,,,.T.)//"Cabeçalho Empresa/Filial"
oSec1:SetTotalInLine(.F.)
oSec1:SetEditCell(.F.)//Desabilita Edicao

oSec1:SetLineStyle(.T.)

TRCell():New(oSec1,"cEmpresa"         ,cArquivo,StrTran(STR0027,":",""),PesqPict("XX1","XX1_DESC"     ),TamSX3("XX1_DESC" )[1],/*lPixel*/,)//"Empresa"
oSec1:Cell("cEmpresa"  ):SetCellBreak(.T.)
TRCell():New(oSec1,"cFilial"          ,cArquivo,StrTran(STR0028,":",""),PesqPict("XX2","XX2_DSCFIL"   ),TamSX3("XX2_DSCFIL" )[1],/*lPixel*/,)//"Filial"
oSec1:Cell("cFilial"  ):SetCellBreak(.T.)

oSec2:= TRSection():New(oReport,cString,{"SD2","SF2"},,,,,,.T.)//Paramentros de Quebra
oSec2:SetTotalInLine(.T.)

TRCell():New(oSec2,"cAno"             ,cArquivo,STR0035,PesqPict("SF2","F2_EMISSAO"    ),Len(Str(Year(SF2->F2_EMISSAO),4))+2   ,/*lPixel*/,                      ,"LEFT")//"ANO"
TRCell():New(oSec2,"cMes"             ,cArquivo,STR0036,PesqPict("SF2","F2_EMISSAO"    ),Len(StrZero(Month(SF2->F2_EMISSAO),2)),/*lPixel*/,{||(cArquivo)->MES},"LEFT")//"MES"
If nValidQuebra == 1 
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ IMPRESSAO - OPCAO 1    (VENDEDOR+PRODUTO+REGIAO+DESCRICAO) ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	TRCell():New(oSec2,"cVend"            ,cArquivo,STR0037,PesqPict("SA1","A1_NOME"         ),35                         ,/*lPixel*/,,"LEFT",.T.)//"VENDEDOR"
	TRCell():New(oSec2,"cProduto"         ,cArquivo,STR0038,PesqPict("SD2","D2_DESCRI"      ),35                         ,/*lPixel*/,,"LEFT",.T.)//"PRODUTO"
	TRCell():New(oSec2,"cRegiao"          ,cArquivo,STR0039,PesqPict("SA1","A1_REGIAO"      ),TamSX3("A1_REGIAO" )[1],/*lPixel*/,,"LEFT")//"REGIAO"
	TRCell():New(oSec2,"cDescricao"       ,cArquivo,""     ,PesqPict("SA9","A9_DESCRI"      ),15,/*lPixel*/,,"LEFT",.T.)//"DESCRICAO"
ElseIf nValidQuebra == 2
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ IMPRESSAO - OPCAO 2    (VENDEDOR+REGIAO+DESCRICAO+PRODUTO) ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	TRCell():New(oSec2,"cVend"            ,cArquivo,STR0037,PesqPict("SA1","A1_NOME"         ),35                            ,/*lPixel*/,,"LEFT",.T.)//"VENDEDOR"
	TRCell():New(oSec2,"cRegiao"          ,cArquivo,STR0039,PesqPict("SA1","A1_REGIAO"       ),TamSX3("A1_REGIAO" )[1]+15,/*lPixel*/,,"LEFT")//"REGIAO"
	TRCell():New(oSec2,"cProduto"         ,cArquivo,STR0038,PesqPict("SD2","D2_DESCRI"       ),35,/*lPixel*/,,"LEFT",.T.)//"PRODUTO"
ElseIf nValidQuebra == 3
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ IMPRESSAO - OPCAO 3    (PRODUTO+VENDEDOR+REGIAO+DESCRICAO) ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	TRCell():New(oSec2,"cProduto"         ,cArquivo,STR0038,PesqPict("SD2","D2_DESCRI"       ),35                        ,/*lPixel*/,,"LEFT",.T.)//"PRODUTO"
	TRCell():New(oSec2,"cVend"            ,cArquivo,STR0037,PesqPict("SA1","A1_NOME"          ),35                        ,/*lPixel*/,,"LEFT",.T.)//"VENDEDOR"
	TRCell():New(oSec2,"cRegiao"          ,cArquivo,STR0039,PesqPict("SA1","A1_REGIAO"       ),TamSX3("A1_REGIAO" )[1],/*lPixel*/,,"LEFT")//"REGIAO"
	TRCell():New(oSec2,"cDescricao"       ,cArquivo,""     ,PesqPict("SA9","A9_DESCRI"       ),15,/*lPixel*/,,"LEFT",.T.)//"DESCRICAO"
ElseIf nValidQuebra == 4
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ IMPRESSAO - OPCAO 4    (PRODUTO+REGIAO+DESCRICAO+VENDEDOR) ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	TRCell():New(oSec2,"cProduto"         ,cArquivo,STR0038,PesqPict("SD2","D2_DESCRI"       ),35                           ,/*lPixel*/,,"LEFT",.T.)//"PRODUTO"
	TRCell():New(oSec2,"cRegiao"          ,cArquivo,STR0039,PesqPict("SA1","A1_REGIAO"       ),TamSX3("A1_REGIAO" )[1]+15,/*lPixel*/,,"LEFT")//"REGIAO"
	TRCell():New(oSec2,"cVend"            ,cArquivo,STR0037,PesqPict("SA1","A1_NOME"          ),35                           ,/*lPixel*/,,"LEFT",.T.)//"VENDEDOR"
ElseIf nValidQuebra == 5
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ IMPRESSAO - OPCAO 5    (REGIAO+DESCRICAO+VENDEDOR+PRODUTO) ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	TRCell():New(oSec2,"cRegiao"          ,cArquivo,STR0039,PesqPict("SA1","A1_REGIAO"       ),TamSX3("A1_REGIAO" )[1]+15,/*lPixel*/,,"LEFT")//"REGIAO"
	TRCell():New(oSec2,"cVend"            ,cArquivo,STR0037,PesqPict("SA1","A1_NOME"          ),35                           ,/*lPixel*/,,"LEFT",.T.)//"VENDEDOR"
	TRCell():New(oSec2,"cProduto"         ,cArquivo,STR0038,PesqPict("SD2","D2_DESCRI"       ),35                           ,/*lPixel*/,,"LEFT",.T.)//"PRODUTO"
ElseIf nValidQuebra == 6
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ IMPRESSAO - OPCAO 6    (REGIAO+DESCRICAO+PRODUTO+VENDEDOR) ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	TRCell():New(oSec2,"cRegiao"          ,cArquivo,STR0039,PesqPict("SA1","A1_REGIAO"       ),TamSX3("A1_REGIAO" )[1]+15,/*lPixel*/,,"LEFT")//"REGIAO"
	TRCell():New(oSec2,"cProduto"         ,cArquivo,STR0038,PesqPict("SD2","D2_DESCRI"       ),35                           ,/*lPixel*/,,"LEFT",.T.)//"PRODUTO"
	TRCell():New(oSec2,"cVend"            ,cArquivo,STR0037,PesqPict("SA1","A1_NOME"          ),35                          ,/*lPixel*/,,"LEFT",.T.)//"VENDEDOR"
EndIf
TRCell():New(oSec2,"nVolume"          ,cArquivo,STR0041,PesqPict("SEA","EA_VALOR"       ),TamSX3("EA_VALOR" )[1],/*lPixel*/,,"RIGHT",,"RIGHT")//"QUANTIDADE"
TRCell():New(oSec2,"cEspaco"          ,cArquivo,"",PesqPict("SEA","EA_VALOR"             ),5,/*lPixel*/,,"RIGHT",,"RIGHT")//"Quantidade"
TRCell():New(oSec2,"nFatura"          ,cArquivo,STR0042,PesqPict("SEA","EA_VALOR"       ),TamSX3("EA_VALOR" )[1],/*lPixel*/,,"RIGHT",,"RIGHT")//"FATURAMENTO

TRFunction():New(oSec2:Cell("nVolume"   ),/*cName*/,"SUM",/*oBreak*/,"",PesqPict("SEA","EA_VALOR"),/*uFormula*/,.F./*lEndSection*/,.T./*lEndReport*/,.F./*lEndPage*/,/*oParent*/,)
TRFunction():New(oSec2:Cell("nFatura"   ),/*cName*/,"SUM",/*oBreak*/,"",PesqPict("SEA","EA_VALOR"),/*uFormula*/,.F./*lEndSection*/,.T./*lEndReport*/,.F./*lEndPage*/,/*oParent*/,)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ "Total quebra"                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oSec21:= TRSection():New(oSec2,STR0043,{cArquivo},,,,,,.T.)//"Total quebra"
oSec21:SetEditCell(.F.)//Desabilita Edicao

TRCell():New(oSec21,"cQuebra"          ,cArquivo,"","!@" ,28 ,/*lPixel*/,,"LEFT")

If nValidQuebra == 1 
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ IMPRESSAO - OPCAO 1    (VENDEDOR+PRODUTO+REGIAO+DESCRICAO) ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	TRCell():New(oSec21,"cEspaco1"       ,cArquivo,"",PesqPict("SA1","A1_NOME"        ),35                         ,/*lPixel*/,,"LEFT",.T.)//"VENDEDOR"
	TRCell():New(oSec21,"cEspaco2"       ,cArquivo,"",PesqPict("SD2","D2_DESCRI"      ),17                         ,/*lPixel*/,,"LEFT",.T.)//"PRODUTO"
	TRCell():New(oSec21,"cEspaco3"       ,cArquivo,"",PesqPict("SA1","A1_REGIAO"      ),TamSX3("A1_REGIAO" )[1] ,/*lPixel*/,,"LEFT")//"REGIAO"
	TRCell():New(oSec21,"cEspaco4"       ,cArquivo,"",PesqPict("SA9","A9_DESCRI"      ),15                         ,/*lPixel*/,,"LEFT")//"DESCRICAO"
ElseIf nValidQuebra == 2
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ IMPRESSAO - OPCAO 2    (VENDEDOR+REGIAO+DESCRICAO+PRODUTO) ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	TRCell():New(oSec21,"cEspaco1"       ,cArquivo,"",PesqPict("SA9","A9_DESCRI"     ),35                              ,/*lPixel*/,,"LEFT")//"DESCRICAO"
	TRCell():New(oSec21,"cEspaco2"       ,cArquivo,"",PesqPict("SA1","A1_NOME"        ),16                             ,/*lPixel*/,,"LEFT",.T.)//"VENDEDOR"
	TRCell():New(oSec21,"cEspaco3"       ,cArquivo,"",PesqPict("SA1","A1_REGIAO"      ),TamSX3("A1_REGIAO" )[1]    ,/*lPixel*/,,"LEFT")//"REGIAO"
	TRCell():New(oSec21,"cEspaco4"       ,cArquivo,"",PesqPict("SD2","D2_DESCRI"      ),15                            ,/*lPixel*/,,"LEFT",.T.)//"PRODUTO"
ElseIf nValidQuebra == 3
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ IMPRESSAO - OPCAO 3    (PRODUTO+VENDEDOR+REGIAO+DESCRICAO) ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	TRCell():New(oSec21,"cEspaco1"        ,cArquivo,"",PesqPict("SD2","D2_DESCRI"      ),35                        ,/*lPixel*/,,"LEFT",.T.)//"PRODUTO"
	TRCell():New(oSec21,"cEspaco2"        ,cArquivo,"",PesqPict("SA1","A1_NOME"        ),17                        ,/*lPixel*/,,"LEFT",.T.)//"VENDEDOR"
	TRCell():New(oSec21,"cEspaco3"        ,cArquivo,"",PesqPict("SA1","A1_REGIAO"      ),TamSX3("A1_REGIAO" )[1],/*lPixel*/,,"LEFT")//"REGIAO"
	TRCell():New(oSec21,"cEspaco4"        ,cArquivo,"",PesqPict("SA9","A9_DESCRI"      ),15                        ,/*lPixel*/,,"LEFT")//"DESCRICAO"
ElseIf nValidQuebra == 4
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ IMPRESSAO - OPCAO 4    (PRODUTO+REGIAO+DESCRICAO+VENDEDOR) ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	TRCell():New(oSec21,"cProduto"         ,cArquivo,"",PesqPict("SD2","D2_DESCRI"       ),35                           ,/*lPixel*/,,"LEFT",.T.)//"PRODUTO"
	TRCell():New(oSec21,"cRegiao"          ,cArquivo,"",PesqPict("SA1","A1_REGIAO"       ),TamSX3("A1_REGIAO" )[1]    ,/*lPixel*/,,"LEFT")//"REGIAO"
	TRCell():New(oSec21,"cVend"            ,cArquivo,"",PesqPict("SA1","A1_NOME"          ),32                           ,/*lPixel*/,,"LEFT",.T.)//"VENDEDOR"
ElseIf nValidQuebra == 5
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ IMPRESSAO - OPCAO 5    (REGIAO+DESCRICAO+VENDEDOR+PRODUTO) ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	TRCell():New(oSec21,"cRegiao"          ,cArquivo,"",PesqPict("SA1","A1_REGIAO"       ),TamSX3("A1_REGIAO" )[1]   ,/*lPixel*/,,"LEFT")//"REGIAO"
	TRCell():New(oSec21,"cVend"            ,cArquivo,"",PesqPict("SA1","A1_NOME"          ),35                           ,/*lPixel*/,,"LEFT",.T.)//"VENDEDOR"
	TRCell():New(oSec21,"cProduto"         ,cArquivo,"",PesqPict("SD2","D2_DESCRI"       ),32                           ,/*lPixel*/,,"LEFT",.T.)//"PRODUTO"
ElseIf nValidQuebra == 6
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ IMPRESSAO - OPCAO 6    (REGIAO+DESCRICAO+PRODUTO+VENDEDOR) ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	TRCell():New(oSec21,"cRegiao"          ,cArquivo,"",PesqPict("SA1","A1_REGIAO"       ),TamSX3("A1_REGIAO" )[1]   ,/*lPixel*/,,"LEFT")//"REGIAO"
	TRCell():New(oSec21,"cProduto"         ,cArquivo,"",PesqPict("SD2","D2_DESCRI"       ),35                           ,/*lPixel*/,,"LEFT",.T.)//"PRODUTO"
	TRCell():New(oSec21,"cVend"            ,cArquivo,"",PesqPict("SA1","A1_NOME"          ),32                           ,/*lPixel*/,,"LEFT",.T.)//"VENDEDOR"
EndIf

TRCell():New(oSec21,"nTotVol"          ,cArquivo,"TOTAL Quantidade"/*STR0033*/,PesqPict("SEA","EA_VALOR"       ),TamSX3("EA_VALOR" )[1],/*lPixel*/,,"RIGHT",,"RIGHT")//"TOTAL QUANTIDADE"
oSec21:Cell("nTotVol"):HideHeader()
TRCell():New(oSec21,"cEspaco6"          ,cArquivo,"",,5,/*lPixel*/,,"RIGHT",,"RIGHT")
TRCell():New(oSec21,"nTotFat"          ,cArquivo,""/*STR0034*/,PesqPict("SEA","EA_VALOR"       ),TamSX3("EA_VALOR" )[1],/*lPixel*/,,"RIGHT",,"RIGHT")//"TOTAL FATURAMENTO"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ "Total Filial "              |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oTotFil:= TRSection():New(oReport,STR0025,{cArquivo},,,,,,.T.)
oTotFil:SetEditCell(.F.)//Desabilita Edicao

TRCell():New(oTotFil,"cQuebra"          ,cArquivo,"","!@" ,28 ,/*lPixel*/,,"LEFT")

If nValidQuebra == 1 
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ IMPRESSAO - OPCAO 1    (VENDEDOR+PRODUTO+REGIAO+DESCRICAO) ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	TRCell():New(oTotFil,"cEspaco1"       ,cArquivo,"",PesqPict("SA1","A1_NOME"        ),35                         ,/*lPixel*/,,"LEFT",.T.)//"VENDEDOR"
	TRCell():New(oTotFil,"cEspaco2"       ,cArquivo,"",PesqPict("SD2","D2_DESCRI"      ),17                         ,/*lPixel*/,,"LEFT",.T.)//"PRODUTO"
	TRCell():New(oTotFil,"cEspaco3"       ,cArquivo,"",PesqPict("SA1","A1_REGIAO"      ),TamSX3("A1_REGIAO" )[1] ,/*lPixel*/,,"LEFT")//"REGIAO"
	TRCell():New(oTotFil,"cEspaco4"       ,cArquivo,"",PesqPict("SA9","A9_DESCRI"      ),15                         ,/*lPixel*/,,"LEFT")//"DESCRICAO"
ElseIf nValidQuebra == 2
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ IMPRESSAO - OPCAO 2    (VENDEDOR+REGIAO+DESCRICAO+PRODUTO) ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	TRCell():New(oTotFil,"cEspaco1"       ,cArquivo,"",PesqPict("SA9","A9_DESCRI"      ),35                              ,/*lPixel*/,,"LEFT")//"DESCRICAO"
	TRCell():New(oTotFil,"cEspaco2"       ,cArquivo,"",PesqPict("SA1","A1_NOME"        ),16                             ,/*lPixel*/,,"LEFT",.T.)//"VENDEDOR"
	TRCell():New(oTotFil,"cEspaco3"       ,cArquivo,"",PesqPict("SA1","A1_REGIAO"      ),TamSX3("A1_REGIAO" )[1]    ,/*lPixel*/,,"LEFT")//"REGIAO"
	TRCell():New(oTotFil,"cEspaco4"       ,cArquivo,"",PesqPict("SD2","D2_DESCRI"      ),15                            ,/*lPixel*/,,"LEFT",.T.)//"PRODUTO"
ElseIf nValidQuebra == 3
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ IMPRESSAO - OPCAO 3    (PRODUTO+VENDEDOR+REGIAO+DESCRICAO) ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	TRCell():New(oTotFil,"cEspaco1"        ,cArquivo,"",PesqPict("SD2","D2_DESCRI"      ),35                        ,/*lPixel*/,,"LEFT",.T.)//"PRODUTO"
	TRCell():New(oTotFil,"cEspaco2"        ,cArquivo,"",PesqPict("SA1","A1_NOME"        ),17                        ,/*lPixel*/,,"LEFT",.T.)//"VENDEDOR"
	TRCell():New(oTotFil,"cEspaco3"        ,cArquivo,"",PesqPict("SA1","A1_REGIAO"      ),TamSX3("A1_REGIAO" )[1],/*lPixel*/,,"LEFT")//"REGIAO"
	TRCell():New(oTotFil,"cEspaco4"        ,cArquivo,"",PesqPict("SA9","A9_DESCRI"      ),15                        ,/*lPixel*/,,"LEFT")//"DESCRICAO"
ElseIf nValidQuebra == 4
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ IMPRESSAO - OPCAO 4    (PRODUTO+REGIAO+DESCRICAO+VENDEDOR) ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	TRCell():New(oTotFil,"cProduto"         ,cArquivo,"",PesqPict("SD2","D2_DESCRI"       ),35                           ,/*lPixel*/,,"LEFT",.T.)//"PRODUTO"
	TRCell():New(oTotFil,"cRegiao"          ,cArquivo,"",PesqPict("SA1","A1_REGIAO"       ),TamSX3("A1_REGIAO" )[1]    ,/*lPixel*/,,"LEFT")//"REGIAO"
	TRCell():New(oTotFil,"cVend"            ,cArquivo,"",PesqPict("SA1","A1_NOME"          ),32                           ,/*lPixel*/,,"LEFT",.T.)//"VENDEDOR"
ElseIf nValidQuebra == 5
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ IMPRESSAO - OPCAO 5    (REGIAO+DESCRICAO+VENDEDOR+PRODUTO) ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	TRCell():New(oTotFil,"cRegiao"          ,cArquivo,"",PesqPict("SA1","A1_REGIAO"       ),TamSX3("A1_REGIAO" )[1]   ,/*lPixel*/,,"LEFT")//"REGIAO"
	TRCell():New(oTotFil,"cVend"            ,cArquivo,"",PesqPict("SA1","A1_NOME"          ),35                           ,/*lPixel*/,,"LEFT",.T.)//"VENDEDOR"
	TRCell():New(oTotFil,"cProduto"         ,cArquivo,"",PesqPict("SD2","D2_DESCRI"       ),32                           ,/*lPixel*/,,"LEFT",.T.)//"PRODUTO"
ElseIf nValidQuebra == 6
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ IMPRESSAO - OPCAO 6    (REGIAO+DESCRICAO+PRODUTO+VENDEDOR) ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	TRCell():New(oTotFil,"cRegiao"          ,cArquivo,"",PesqPict("SA1","A1_REGIAO"       ),TamSX3("A1_REGIAO" )[1]   ,/*lPixel*/,,"LEFT")//"REGIAO"
	TRCell():New(oTotFil,"cProduto"         ,cArquivo,"",PesqPict("SD2","D2_DESCRI"       ),35                           ,/*lPixel*/,,"LEFT",.T.)//"PRODUTO"
	TRCell():New(oTotFil,"cVend"            ,cArquivo,"",PesqPict("SA1","A1_NOME"          ),32                           ,/*lPixel*/,,"LEFT",.T.)//"VENDEDOR"
EndIf

TRCell():New(oTotFil,"nFilVol"          ,cArquivo,"TOTAL Quantidade"/*STR0033*/,PesqPict("SEA","EA_VALOR"       ),TamSX3("EA_VALOR" )[1],/*lPixel*/,,"RIGHT",,"RIGHT")//"TOTAL Quantidade"
oTotFil:Cell("nFilVol"):HideHeader()
TRCell():New(oTotFil,"cEspaco"          ,cArquivo,"",,5,/*lPixel*/,,"RIGHT",,"RIGHT")
TRCell():New(oTotFil,"nFilFat"          ,cArquivo,""/*STR0034*/,PesqPict("SEA","EA_VALOR"       ),TamSX3("EA_VALOR" )[1],/*lPixel*/,,"RIGHT",,"RIGHT")//"TOTAL FATURAMENTO"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ "Total Empresa "             |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oTotEmp:= TRSection():New(oReport,STR0026,{cArquivo},,,,,,.T.)
oTotEmp:HideHeader()
oTotEmp:SetEditCell(.F.)//Desabilita Edicao

TRCell():New(oTotEmp,"cQuebra"          ,cArquivo,"","!@" ,28 ,/*lPixel*/,,"LEFT")

If nValidQuebra == 1 
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ IMPRESSAO - OPCAO 1    (VENDEDOR+PRODUTO+REGIAO+DESCRICAO) ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	TRCell():New(oTotEmp,"cEspaco1"       ,cArquivo,"",PesqPict("SA1","A1_NOME"        ),35                         ,/*lPixel*/,,"LEFT",.T.)//"VENDEDOR"
	TRCell():New(oTotEmp,"cEspaco2"       ,cArquivo,"",PesqPict("SD2","D2_DESCRI"      ),17                         ,/*lPixel*/,,"LEFT",.T.)//"PRODUTO"
	TRCell():New(oTotEmp,"cEspaco3"       ,cArquivo,"",PesqPict("SA1","A1_REGIAO"      ),TamSX3("A1_REGIAO" )[1] ,/*lPixel*/,,"LEFT")//"REGIAO"
	TRCell():New(oTotEmp,"cEspaco4"       ,cArquivo,"",PesqPict("SA9","A9_DESCRI"      ),15                         ,/*lPixel*/,,"LEFT")//"DESCRICAO"
ElseIf nValidQuebra == 2
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ IMPRESSAO - OPCAO 2    (VENDEDOR+REGIAO+DESCRICAO+PRODUTO) ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	TRCell():New(oTotEmp,"cEspaco1"       ,cArquivo,"",PesqPict("SA9","A9_DESCRI"      ),35                              ,/*lPixel*/,,"LEFT")//"DESCRICAO"
	TRCell():New(oTotEmp,"cEspaco2"       ,cArquivo,"",PesqPict("SA1","A1_NOME"        ),16                             ,/*lPixel*/,,"LEFT",.T.)//"VENDEDOR"
	TRCell():New(oTotEmp,"cEspaco3"       ,cArquivo,"",PesqPict("SA1","A1_REGIAO"      ),TamSX3("A1_REGIAO" )[1]    ,/*lPixel*/,,"LEFT")//"REGIAO"
	TRCell():New(oTotEmp,"cEspaco4"       ,cArquivo,"",PesqPict("SD2","D2_DESCRI"      ),15                            ,/*lPixel*/,,"LEFT",.T.)//"PRODUTO"
ElseIf nValidQuebra == 3
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ IMPRESSAO - OPCAO 3    (PRODUTO+VENDEDOR+REGIAO+DESCRICAO) ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	TRCell():New(oTotEmp,"cEspaco1"        ,cArquivo,"",PesqPict("SD2","D2_DESCRI"      ),35                        ,/*lPixel*/,,"LEFT",.T.)//"PRODUTO"
	TRCell():New(oTotEmp,"cEspaco2"        ,cArquivo,"",PesqPict("SA1","A1_NOME"        ),17                        ,/*lPixel*/,,"LEFT",.T.)//"VENDEDOR"
	TRCell():New(oTotEmp,"cEspaco3"        ,cArquivo,"",PesqPict("SA1","A1_REGIAO"      ),TamSX3("A1_REGIAO" )[1],/*lPixel*/,,"LEFT")//"REGIAO"
	TRCell():New(oTotEmp,"cEspaco4"        ,cArquivo,"",PesqPict("SA9","A9_DESCRI"      ),15                        ,/*lPixel*/,,"LEFT")//"DESCRICAO"
ElseIf nValidQuebra == 4
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ IMPRESSAO - OPCAO 4    (PRODUTO+REGIAO+DESCRICAO+VENDEDOR) ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	TRCell():New(oTotEmp,"cProduto"         ,cArquivo,"",PesqPict("SD2","D2_DESCRI"       ),35                           ,/*lPixel*/,,"LEFT",.T.)//"PRODUTO"
	TRCell():New(oTotEmp,"cRegiao"          ,cArquivo,"",PesqPict("SA1","A1_REGIAO"       ),TamSX3("A1_REGIAO" )[1]    ,/*lPixel*/,,"LEFT")//"REGIAO"
	TRCell():New(oTotEmp,"cVend"            ,cArquivo,"",PesqPict("SA1","A1_NOME"          ),32                           ,/*lPixel*/,,"LEFT",.T.)//"VENDEDOR"
ElseIf nValidQuebra == 5
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ IMPRESSAO - OPCAO 5    (REGIAO+DESCRICAO+VENDEDOR+PRODUTO) ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	TRCell():New(oTotEmp,"cRegiao"          ,cArquivo,"",PesqPict("SA1","A1_REGIAO"       ),TamSX3("A1_REGIAO" )[1]   ,/*lPixel*/,,"LEFT")//"REGIAO"
	TRCell():New(oTotEmp,"cVend"            ,cArquivo,"",PesqPict("SA1","A1_NOME"          ),35                           ,/*lPixel*/,,"LEFT",.T.)//"VENDEDOR"
	TRCell():New(oTotEmp,"cProduto"         ,cArquivo,"",PesqPict("SD2","D2_DESCRI"       ),32                           ,/*lPixel*/,,"LEFT",.T.)//"PRODUTO"
ElseIf nValidQuebra == 6
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ IMPRESSAO - OPCAO 6    (REGIAO+DESCRICAO+PRODUTO+VENDEDOR) ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	TRCell():New(oTotEmp,"cRegiao"          ,cArquivo,"",PesqPict("SA1","A1_REGIAO"       ),TamSX3("A1_REGIAO" )[1]   ,/*lPixel*/,,"LEFT")//"REGIAO"
	TRCell():New(oTotEmp,"cProduto"         ,cArquivo,"",PesqPict("SD2","D2_DESCRI"       ),35                           ,/*lPixel*/,,"LEFT",.T.)//"PRODUTO"
	TRCell():New(oTotEmp,"cVend"            ,cArquivo,"",PesqPict("SA1","A1_NOME"          ),32                           ,/*lPixel*/,,"LEFT",.T.)//"VENDEDOR"
EndIf

TRCell():New(oTotEmp,"nEmpVol"          ,cArquivo,"TOTAL Quantidade"/*STR0033*/,PesqPict("SEA","EA_VALOR"       ),TamSX3("EA_VALOR" )[1],/*lPixel*/,,"RIGHT",,"RIGHT")//"TOTAL Quantidade"
oTotEmp:Cell("nEmpVol"):HideHeader()
TRCell():New(oTotEmp,"cEspaco"          ,cArquivo,"",,5,/*lPixel*/,,"RIGHT",,"RIGHT")
TRCell():New(oTotEmp,"nEmpFat"          ,cArquivo,""/*STR0034*/,PesqPict("SEA","EA_VALOR"       ),TamSX3("EA_VALOR" )[1],/*lPixel*/,,"RIGHT",,"RIGHT")//"TOTAL FATURAMENTO"

Return oReport

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ReportPrint ºAutor  ³David Moraes      º Data ³ 05/03/12    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³Descrição ³Imprime o relatório definido pelo usuario de acordo com as  ³±±
±±³          ³seções/células criadas na função ReportDef definida acima.  ³±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ReportPrint(oReport,nValidQuebra,nQuebra1,nQuebra2,nQuebra3)
Local cProc     :=  M4C070IMP(,.F.,oReport)
Local oSec2     := oReport:Section(2)
Local oSec21    := oReport:Section(2):Section(1)
Local cVendedor := ""
Local cEmissao  := "" 
Local cProduto  := ""
Local cRegiao   := ""
Local cVend     := ""
Local cProd     := ""
Local cReg      := ""
Local cAgrEmp   := "" // Agrupamento da empresa
Local nTotVol   := 0
Local nTotFat   := 0
Local cQuebra1  := ""
Local cQuebra2  := ""
Local cQuebra3  := ""
Local nEmpVol   := 0
Local nEmpFat   := 0
Local nFilVol   := 0
Local nFilFat   := 0
Local nRegVol   := 0
Local nRegFat   := 0
Local nVendFat  := 0
Local nVendVol  := 0
Local lImprime  := .F.
Local lRet      := (MV_PAR16 == 2)
Local lImpLayout:= .T.
Local lQuebra1, lQuebra2, lQuebra3 := .F.
Local aAreaSD2  := SD2->( GetArea() )

DbSelectArea("SD2")
DbSetOrder(1)

DbSelectArea(cArquivo)
DbGotop()

If mv_par13 == 1// NAO
	cVend  := "(cArquivo)->VENDEDOR"	
	cProd  := "(cArquivo)->PRODUTO"
	cReg   := "(cArquivo)->REGIAO"
Else
	cVend  := "(cArquivo)->VENDEDOR+(cArquivo)->FILIAL"	
	cProd  := "(cArquivo)->PRODUTO+(cArquivo)->FILIAL"
	cReg   := "(cArquivo)->REGIAO+(cArquivo)->FILIAL"
EndIf

If nQuebra1 <> MV_PAR10
	lImpLayout := .F.
	lQuebra1   := .T.
ElseIf nQuebra2 <> MV_PAR11 .And. lImpLayout
	lImpLayout := .F.
	lQuebra2   := .T.
ElseIf nQuebra3 <> MV_PAR12 .And. lImpLayout
	lImpLayout := .F.
	lQuebra3   := .T.
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ IMPRESSAO - OPCAO 1    (VENDEDOR+PRODUTO+REGIAO+DESCRICAO) ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nValidQuebra == 1 .And. lImpLayout

   	While !oReport:Cancel() .And. (cArquivo)->(!Eof())

   		oSec2:Init()
   		
		cQuebra1 := &cVend
		cQuebra2 := &cProd
		cQuebra3 := &cReg
		
		If cVendedor <>  (cArquivo)->(FILIAL+VENDEDOR)
			cVendedor  := ""
		ElseIf  cProduto <> (cArquivo)->(FILIAL+PRODUTO)
			cProduto   := ""
		ElseIf cEmissao <> (cArquivo)->(FILIAL+ANO+MES) 
			cEmissao   := ""
		ElseIf cRegiao <>  (cArquivo)->(FILIAL+REGIAO)
			cRegiao    := ""
		EndIf
		
		While  (cArquivo)->(!Eof()) .And. cQuebra1 ==  &cVend .And. cQuebra2 == &cProd .And. cQuebra3 ==  &cReg
			
			SF2->( MSSEEK((cArquivo)->(FILIAL+DOC+SERIE)) )
			SD2->( MSSEEK((cArquivo)->(FILIAL+DOC+SERIE+PESSOA+TIPO+ITEM)) )
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Imprime  Empresa/Filial                                    ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			M4C070Fil(oReport,@cAgrEmp,@cAgrFil)
		
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Imprime Ano e Mes                                          ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If  lRet .Or. cEmissao <>  (cArquivo)->(FILIAL+ANO+MES)
				oSec2:Cell("cAno" ):SetValue((cArquivo)->ANO)
				oSec2:Cell("cMes" ):SetValue((cArquivo)->MES)		
				cEmissao := (cArquivo)->(FILIAL+ANO+MES)	
			Else
				oSec2:Cell("cAno" ):SetValue()
				oSec2:Cell("cMes" ):SetValue()
			EndIf
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Imprime Vendedor                                           ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If lRet .Or. cVendedor <> (cArquivo)->(FILIAL+VENDEDOR)
				oSec2:Cell("cVend"):SetValue(POSICIONE("SA1",1,(cArquivo)->VENDEDOR,"A1_NOME"))
				cVendedor := (cArquivo)->(FILIAL+VENDEDOR)				
			Else
				oSec2:Cell("cVend"):SetValue()
			EndIf
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Imprime Produto                                            ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If lRet .Or. cProduto <> (cArquivo)->(FILIAL+VENDEDOR+PRODUTO)
				oSec2:Cell("cProduto"):SetValue((cArquivo)->D2_DESCRI)
				cProduto := (cArquivo)->(FILIAL+VENDEDOR+PRODUTO)
			Else
				oSec2:Cell("cProduto"):SetValue()
			EndIf
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Imprime Regiao                                             ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If lRet .Or. cRegiao <> (cArquivo)->(FILIAL+REGIAO)
				oSec2:Cell("cRegiao"):SetValue((cArquivo)->REGIAO)
				oSec2:Cell("cDescricao"):SetValue((cArquivo)->DESCRICAO)
				cRegiao := (cArquivo)->(FILIAL+REGIAO)
			Else
				oSec2:Cell("cRegiao"):SetValue()
				oSec2:Cell("cDescricao"):SetValue()				
			EndIf
			
			nTotVol  += (cArquivo)->QUANTIDADE
			nTotFat  += (cArquivo)->VALORITM
			
			nRegVol  += (cArquivo)->QUANTIDADE
			nRegFat  += (cArquivo)->VALORITM
			
			nVendVol += (cArquivo)->QUANTIDADE
			nVendFat += (cArquivo)->VALORITM		
			
			nEmpVol  += (cArquivo)->QUANTIDADE
			nEmpFat  +=(cArquivo)->VALORITM
			
			nFilVol  += (cArquivo)->QUANTIDADE
			nFilFat  +=(cArquivo)->VALORITM
			
			
			oSec2:Cell("nVolume"):SetValue((cArquivo)->QUANTIDADE)
			oSec2:Cell("nFatura"):SetValue((cArquivo)->VALORITM)
	
	   		oSec2:PrintLine()
			(cArquivo)->(DbSkip())
		EndDo
		
		//Suprime o total
		If oReport:nDevice == 4 .And. !oReport:lEmptyLineExcel
			oSec21:lEnabled:=.F.
		EndIf	
		
		oReport:ThinLine()
		
		oSec21:Init()
			
		oSec21:Cell("cQuebra"):SetValue("TOTAL REGIAO")
			
		oSec21:Cell("nTotVol"):SetValue(nRegVol)
		oSec21:Cell("nTotFat"):SetValue(nRegFat)
		
		oSec21:PrintLine()
		oSec21:Finish()
		
		If  cQuebra2 <> &cProd
			oReport:ThinLine()
			
			oSec21:Init()
			
			oSec21:Cell("cQuebra"):SetValue("TOTAL PRODUTO")
			
			oSec21:Cell("nTotVol"):SetValue(nTotVol)
			oSec21:Cell("nTotFat"):SetValue(nTotFat)
		
			nTotVol := 0
			nTotFat := 0	

			//Para impressão em Excel, é necessário imprimir uma linha em branco para a sec anterior
			If oReport:nDevice == 4
				oSec2:Cell("cRegiao"):SetValue()
				oSec2:Cell("cVend"):SetValue()
				oSec2:Cell("cProduto"):SetValue()
				oSec2:Cell("nVolume"):SetValue()
				oSec2:Cell("nFatura"):SetValue()
				oSec2:PrintLine()
			EndIf

			oSec21:PrintLine()
			oSec21:Finish()
		EndIf
		
		If cQuebra1 <> &cVend 
			oReport:ThinLine()
			
			oSec21:Init()
			
			oSec21:Cell("cQuebra"):SetValue("TOTAL VENDEDOR")
			
			oSec21:Cell("nTotVol"):SetValue(nVendVol)
			oSec21:Cell("nTotFat"):SetValue(nVendFat)
			
			nVendFat := 0
			nVendVol := 0

			//Para impressão em Excel, é necessário imprimir uma linha em branco para a sec anterior
			If oReport:nDevice == 4
				oSec2:Cell("cRegiao"):SetValue()
				oSec2:Cell("cVend"):SetValue()
				oSec2:Cell("cProduto"):SetValue()
				oSec2:Cell("nVolume"):SetValue()
				oSec2:Cell("nFatura"):SetValue()
				oSec2:PrintLine()
			EndIf

			oSec21:PrintLine()
			oSec21:Finish()
		EndIf		
				
		nRegVol := 0
		nRegFat := 0	

			
		oReport:ThinLine()
		oSec2:Finish()
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Imprime Total Empresa/Filial                               ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		TotEmpFil(oReport,@cAgrFil,@cAgrEmp,@nEmpVol,@nEmpFat,@nFilVol,@nFilFat)
	EndDo
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ IMPRESSAO - OPCAO 2    (VENDEDOR+REGIAO+DESCRICAO+PRODUTO) ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ     
ElseIf nValidQuebra == 2 .And. lImpLayout
   	While !oReport:Cancel() .And. (cArquivo)->(!Eof())

   		oSec2:Init()
   		
		cQuebra1 := &cVend
		cQuebra2 := &cProd
		cQuebra3 := &cReg
		
		If cVendedor <>  (cArquivo)->VENDEDOR
			cVendedor  := ""
		ElseIf  cProduto <> (cArquivo)->PRODUTO
			cProduto   := ""
		ElseIf cEmissao <> (cArquivo)->ANO+(cArquivo)->MES 
			cEmissao   := ""
		ElseIf cRegiao <>  (cArquivo)->REGIAO
			cRegiao    := ""
		EndIf
		
		While  (cArquivo)->(!Eof()) .And. cQuebra1 ==  &cVend .And. cQuebra2 == &cProd .And. cQuebra3 ==  &cReg			
			SF2->( MSSEEK((cArquivo)->(FILIAL+DOC+SERIE)) )
			SD2->( MSSEEK((cArquivo)->(FILIAL+DOC+SERIE+PESSOA+TIPO+ITEM)) )
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Imprime  Empresa/Filial                                    ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			M4C070Fil(oReport,@cAgrEmp,@cAgrFil,@lRet)
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Imprime Ano e Mes                                          ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ			
			If  cEmissao <>  (cArquivo)->ANO+(cArquivo)->MES .Or. lRet
				oSec2:Cell("cAno" ):SetValue((cArquivo)->ANO)
				oSec2:Cell("cMes" ):SetValue((cArquivo)->MES)		
				cEmissao := (cArquivo)->ANO+(cArquivo)->MES	
			Else
				oSec2:Cell("cAno" ):SetValue()
				oSec2:Cell("cMes" ):SetValue()
			EndIf
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Imprime Vendedor                                           ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If cVendedor <> (cArquivo)->VENDEDOR .Or. lRet
				oSec2:Cell("cVend"):SetValue(POSICIONE("SA1",1,(cArquivo)->VENDEDOR,"A1_NOME"))
				cVendedor := (cArquivo)->VENDEDOR				
			Else
				oSec2:Cell("cVend"):SetValue()
			EndIf 
				
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Imprime Regiao                                             ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
			If cRegiao <> (cArquivo)->REGIAO .Or. lRet .Or. cVendedor <> (cArquivo)->VENDEDOR .Or.;
			   cProduto <> (cArquivo)->PRODUTO 
				oSec2:Cell("cRegiao"):SetValue(Alltrim((cArquivo)->REGIAO)+"/"+(cArquivo)->DESCRICAO)
				cRegiao := (cArquivo)->REGIAO
			Else
				oSec2:Cell("cRegiao"):SetValue()				
			EndIf
						
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Imprime Produto                                            ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ			
			If cProduto <> (cArquivo)->PRODUTO .Or. lRet
				oSec2:Cell("cProduto"):SetValue((cArquivo)->D2_DESCRI)
				cProduto := (cArquivo)->PRODUTO
			Else
				oSec2:Cell("cProduto"):SetValue()
			EndIf
			
			lRet := .F.
			
			nTotVol  += (cArquivo)->QUANTIDADE
			nTotFat  += (cArquivo)->VALORITM
			
			nRegVol  += (cArquivo)->QUANTIDADE
			nRegFat  += (cArquivo)->VALORITM
			
			nVendVol += (cArquivo)->QUANTIDADE
			nVendFat += (cArquivo)->VALORITM		
			
			nEmpVol  += (cArquivo)->QUANTIDADE
			nEmpFat  +=(cArquivo)->VALORITM
			
			nFilVol  += (cArquivo)->QUANTIDADE
			nFilFat  +=(cArquivo)->VALORITM
			
			oSec2:Cell("nVolume"):SetValue((cArquivo)->QUANTIDADE)
			oSec2:Cell("nFatura"):SetValue((cArquivo)->VALORITM)

	   		 oSec2:PrintLine()
			(cArquivo)->(DbSkip())
		EndDo
		
		//Suprime o total
		If oReport:nDevice == 4 .And. !oReport:lEmptyLineExcel
			oSec21:lEnabled:=.F.
		EndIf	
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Imprime Total da Quebra                                    ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If  cQuebra2 <> &cProd
			oReport:ThinLine()
			
			oSec21:Init()
			
			oSec21:Cell("cQuebra"):SetValue("TOTAL PRODUTO")
			
			oSec21:Cell("nTotVol"):SetValue(nTotVol)
			oSec21:Cell("nTotFat"):SetValue(nTotFat)
			
			nTotVol := 0
			nTotFat := 0			
			
			//Para impressão em Excel, é necessário imprimir uma linha em branco para a sec anterior
			If oReport:nDevice == 4
				oSec2:Cell("cRegiao"):SetValue()
				oSec2:Cell("cVend"):SetValue()
				oSec2:Cell("cProduto"):SetValue()
				oSec2:Cell("nVolume"):SetValue()
				oSec2:Cell("nFatura"):SetValue()
				oSec2:PrintLine()
			EndIf
			
			oSec21:PrintLine()
			oSec21:Finish()
		EndIf
		
		If cQuebra3 <>  &cReg
			oReport:ThinLine()
			
			oSec21:Init()
				
			oSec21:Cell("cQuebra"):SetValue("TOTAL REGIAO")
				
			oSec21:Cell("nTotVol"):SetValue(nRegVol)
			oSec21:Cell("nTotFat"):SetValue(nRegFat)
			
			//Para impressão em Excel, é necessário imprimir uma linha em branco para a sec anterior
			If oReport:nDevice == 4
				oSec2:Cell("cRegiao"):SetValue()
				oSec2:Cell("cVend"):SetValue()
				oSec2:Cell("cProduto"):SetValue()
				oSec2:Cell("nVolume"):SetValue()
				oSec2:Cell("nFatura"):SetValue()
				oSec2:PrintLine()
			EndIf
			
			oSec21:PrintLine()
			oSec21:Finish()
			
			nRegVol := 0
			nRegFat := 0	
		EndIf

		If cQuebra1 <> &cVend
			oReport:ThinLine()
			
			oSec21:Init()
			
			oSec21:Cell("cQuebra"):SetValue("TOTAL VENDEDOR")
			
			oSec21:Cell("nTotVol"):SetValue(nVendVol)
			oSec21:Cell("nTotFat"):SetValue(nVendFat)
			
			//Para impressão em Excel, é necessário imprimir uma linha em branco para a sec anterior
			If oReport:nDevice == 4
				oSec2:Cell("cRegiao"):SetValue()
				oSec2:Cell("cVend"):SetValue()
				oSec2:Cell("cProduto"):SetValue()
				oSec2:Cell("nVolume"):SetValue()
				oSec2:Cell("nFatura"):SetValue()
				oSec2:PrintLine()
			EndIf
			
			oSec21:PrintLine()
			oSec21:Finish()		
			
			nVendVol := 0
			nVendFat := 0
		EndIf		
		
		oReport:ThinLine()
		oSec2:Finish()
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Imprime Total Empresa/Filial                               ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		TotEmpFil(oReport,@cAgrFil,@cAgrEmp,@nEmpVol,@nEmpFat,@nFilVol,@nFilFat)
	EndDo
	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ IMPRESSAO - OPCAO 3    (PRODUTO+VENDEDOR+REGIAO+DESCRICAO) ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ElseIf nValidQuebra == 3 .And. lImpLayout
   	While !oReport:Cancel() .And. (cArquivo)->(!Eof())

   		oSec2:Init()
   		
		cQuebra1 := &cVend
		cQuebra2 := &cProd
		cQuebra3 := &cReg
		
		If cVendedor <>  (cArquivo)->VENDEDOR
			cVendedor  := ""
		ElseIf  cProduto <> (cArquivo)->PRODUTO
			cProduto   := ""
		ElseIf cEmissao <> (cArquivo)->ANO+(cArquivo)->MES 
			cEmissao   := ""
		ElseIf cRegiao <>  (cArquivo)->REGIAO
			cRegiao    := ""
		EndIf
		
		While  (cArquivo)->(!Eof()) .And. cQuebra1 ==  &cVend .And. cQuebra2 == &cProd .And. cQuebra3 ==  &cReg
		
			SF2->( MSSEEK((cArquivo)->(FILIAL+DOC+SERIE)) )
			SD2->( MSSEEK((cArquivo)->(FILIAL+DOC+SERIE+PESSOA+TIPO+ITEM)) )
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Imprime  Empresa/Filial                                    ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			M4C070Fil(oReport,@cAgrEmp,@cAgrFil,@lRet)
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Imprime Ano e Mes                                          ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ			
			If  cEmissao <>  (cArquivo)->ANO+(cArquivo)->MES .Or. lRet
				oSec2:Cell("cAno" ):SetValue((cArquivo)->ANO)
				oSec2:Cell("cMes" ):SetValue((cArquivo)->MES)		
				cEmissao := (cArquivo)->ANO+(cArquivo)->MES	
			Else
				oSec2:Cell("cAno" ):SetValue()
				oSec2:Cell("cMes" ):SetValue()
			EndIf
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Imprime Regiao                                             ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
			If cRegiao <> (cArquivo)->REGIAO .Or. lRet .Or. cVendedor <> (cArquivo)->VENDEDOR .Or.;
			   cProduto <> (cArquivo)->PRODUTO 
				oSec2:Cell("cRegiao"):SetValue((cArquivo)->REGIAO)
				oSec2:Cell("cDescricao"):SetValue((cArquivo)->DESCRICAO)
				cRegiao := (cArquivo)->REGIAO
			Else
				oSec2:Cell("cRegiao"):SetValue()
				oSec2:Cell("cDescricao"):SetValue()				
			EndIf
						
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Imprime Produto                                            ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ						
			If cProduto <> (cArquivo)->PRODUTO .Or. lRet
				oSec2:Cell("cProduto"):SetValue((cArquivo)->D2_DESCRI)
				cProduto := (cArquivo)->PRODUTO
			Else
				oSec2:Cell("cProduto"):SetValue()
			EndIf
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Imprime Vendedor                                           ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ			
			If cVendedor <> (cArquivo)->VENDEDOR .Or. lRet
				oSec2:Cell("cVend"):SetValue(POSICIONE("SA1",1,(cArquivo)->VENDEDOR,"A1_NOME"))
				cVendedor := (cArquivo)->VENDEDOR				
			Else
				oSec2:Cell("cVend"):SetValue()
			EndIf
			
			lRet := .F.
			
			nTotVol  += (cArquivo)->QUANTIDADE
			nTotFat  += (cArquivo)->VALORITM
			
			nRegVol  += (cArquivo)->QUANTIDADE
			nRegFat  += (cArquivo)->VALORITM
			
			nVendVol += (cArquivo)->QUANTIDADE
			nVendFat += (cArquivo)->VALORITM	
			
			nEmpVol  += (cArquivo)->QUANTIDADE
			nEmpFat  +=(cArquivo)->VALORITM
			
			nFilVol  += (cArquivo)->QUANTIDADE
			nFilFat  +=(cArquivo)->VALORITM
			
					
			oSec2:Cell("nVolume"):SetValue((cArquivo)->QUANTIDADE)
			oSec2:Cell("nFatura"):SetValue((cArquivo)->VALORITM)

	   		 oSec2:PrintLine()
			(cArquivo)->(DbSkip())
		EndDo
		
		//Suprime o total
		If oReport:nDevice == 4 .And. !oReport:lEmptyLineExcel
			oSec21:lEnabled:=.F.
		EndIf	
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Imprime Total da Quebra                                    ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		oReport:ThinLine()
		
		oSec21:Init()
			
		oSec21:Cell("cQuebra"):SetValue("TOTAL REGIAO")
			
		oSec21:Cell("nTotVol"):SetValue(nRegVol)
		oSec21:Cell("nTotFat"):SetValue(nRegFat)

		//Para impressão em Excel, é necessário imprimir uma linha em branco para a sec anterior
		If oReport:nDevice == 4
			oSec2:Cell("cRegiao"):SetValue()
			oSec2:Cell("cVend"):SetValue()
			oSec2:Cell("cProduto"):SetValue()
			oSec2:Cell("nVolume"):SetValue()
			oSec2:Cell("nFatura"):SetValue()
			oSec2:PrintLine()
		EndIf

		oSec21:PrintLine()
		oSec21:Finish()
		
		nRegVol := 0
		nRegFat := 0
		
		oReport:ThinLine()
		
		oSec21:Init()
			
		oSec21:Cell("cQuebra"):SetValue("TOTAL VENDEDOR")
			
		oSec21:Cell("nTotVol"):SetValue(nVendVol)
		oSec21:Cell("nTotFat"):SetValue(nVendFat)
		
		oSec21:PrintLine()
		oSec21:Finish()		
			
		nVendVol := 0
		nVendFat := 0
			
		oReport:ThinLine()
		
		oSec21:Init()
		
		oSec21:Cell("cQuebra"):SetValue("TOTAL PRODUTO")
		
		oSec21:Cell("nTotVol"):SetValue(nTotVol)
		oSec21:Cell("nTotFat"):SetValue(nTotFat)
		
		oSec21:PrintLine()
		oSec21:Finish()
	
		nTotVol := 0
		nTotFat := 0				
		
		
		oReport:ThinLine()
		oSec2:Finish()		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Imprime Total Empresa/Filial                               ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		TotEmpFil(oReport,@cAgrFil,@cAgrEmp,@nEmpVol,@nEmpFat,@nFilVol,@nFilFat)
	EndDo
	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ IMPRESSAO - OPCAO 4    (PRODUTO+REGIAO+DESCRICAO+VENDEDOR) ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ElseIf nValidQuebra == 4 .And. lImpLayout
	   	While !oReport:Cancel() .And. (cArquivo)->(!Eof())

   		oSec2:Init()
   		
		cQuebra1 := &cVend
		cQuebra2 := &cProd
		cQuebra3 := &cReg
		
		If cVendedor <>  (cArquivo)->VENDEDOR
			cVendedor  := ""
		ElseIf  cProduto <> (cArquivo)->PRODUTO
			cProduto   := ""
		ElseIf cEmissao <> (cArquivo)->ANO+(cArquivo)->MES 
			cEmissao   := ""
		ElseIf cRegiao <>  (cArquivo)->REGIAO
			cRegiao    := ""
		EndIf
		
		While  (cArquivo)->(!Eof()) .And. cQuebra1 ==  &cVend .And. cQuebra2 == &cProd .And. cQuebra3 ==  &cReg
			
			SF2->( MSSEEK((cArquivo)->(FILIAL+DOC+SERIE)) )
			SD2->( MSSEEK((cArquivo)->(FILIAL+DOC+SERIE+PESSOA+TIPO+ITEM)) )
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Imprime  Empresa/Filial                                    ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			M4C070Fil(oReport,@cAgrEmp,@cAgrFil,@lRet)
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Imprime Ano e Mes                                          ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If  cEmissao <>  (cArquivo)->ANO+(cArquivo)->MES .Or. lRet
				oSec2:Cell("cAno" ):SetValue((cArquivo)->ANO)
				oSec2:Cell("cMes" ):SetValue((cArquivo)->MES)		
				cEmissao := (cArquivo)->ANO+(cArquivo)->MES	
			Else
				oSec2:Cell("cAno" ):SetValue()
				oSec2:Cell("cMes" ):SetValue()
			EndIf
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Imprime Produto                                            ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If cProduto <> (cArquivo)->PRODUTO .Or. lRet
				oSec2:Cell("cProduto"):SetValue((cArquivo)->D2_DESCRI)
				cProduto := (cArquivo)->PRODUTO
			Else
				oSec2:Cell("cProduto"):SetValue()
			EndIf
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Imprime Vendedor                                           ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If cRegiao <> (cArquivo)->REGIAO .Or. cVendedor <> (cArquivo)->VENDEDOR .Or. lRet
				oSec2:Cell("cRegiao"):SetValue(Alltrim((cArquivo)->REGIAO)+"/"+(cArquivo)->DESCRICAO)
				cRegiao := (cArquivo)->REGIAO
			Else
				oSec2:Cell("cRegiao"):SetValue()				
			EndIf
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Imprime Regiao                                             ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If cVendedor <> (cArquivo)->VENDEDOR .Or. lRet
				oSec2:Cell("cVend"):SetValue(POSICIONE("SA1",1,(cArquivo)->VENDEDOR,"A1_NOME"))
				cVendedor := (cArquivo)->VENDEDOR				
			Else
				oSec2:Cell("cVend"):SetValue()
			EndIf
			lRet  := .F.
			
			nTotVol  += (cArquivo)->QUANTIDADE
			nTotFat  += (cArquivo)->VALORITM
			
			nRegVol  += (cArquivo)->QUANTIDADE
			nRegFat  += (cArquivo)->VALORITM
			
			nVendVol += (cArquivo)->QUANTIDADE
			nVendFat += (cArquivo)->VALORITM	
			
			nEmpVol  += (cArquivo)->QUANTIDADE
			nEmpFat  +=(cArquivo)->VALORITM
			
			nFilVol  += (cArquivo)->QUANTIDADE
			nFilFat  +=(cArquivo)->VALORITM
			
			oSec2:Cell("nVolume"):SetValue((cArquivo)->QUANTIDADE)
			oSec2:Cell("nFatura"):SetValue((cArquivo)->VALORITM)

	   		 oSec2:PrintLine()
			(cArquivo)->(DbSkip())
		EndDo
		
		//Suprime o total
		If oReport:nDevice == 4 .And. !oReport:lEmptyLineExcel
			oSec21:lEnabled:=.F.
		EndIf	

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Imprime Total da Quebra                                    ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				
		If cQuebra2 <> &cProd
			lImprime := .T.
		EndIf
		
		If (cArquivo)->(Eof()) .Or. cQuebra1 <> &cVend .Or. lImprime
			oReport:ThinLine()
			
			oSec21:Init()
			
			oSec21:Cell("cQuebra"):SetValue("TOTAL VENDEDOR")
			
			oSec21:Cell("nTotVol"):SetValue(nVendVol)
			oSec21:Cell("nTotFat"):SetValue(nVendFat)
			
			nVendFat := 0
			nVendVol := 0

			//Para impressão em Excel, é necessário imprimir uma linha em branco para a sec anterior
			If oReport:nDevice == 4
				oSec2:Cell("cRegiao"):SetValue()
				oSec2:Cell("cVend"):SetValue()
				oSec2:Cell("cProduto"):SetValue()
				oSec2:Cell("nVolume"):SetValue()
				oSec2:Cell("nFatura"):SetValue()
				oSec2:PrintLine()
			EndIf

			oSec21:PrintLine()
			oSec21:Finish()
		EndIf
		
		If (cArquivo)->(Eof()) .Or. cQuebra3 <>  &cReg .Or. lImprime
			oReport:ThinLine()
			
			oSec21:Init()
				
			oSec21:Cell("cQuebra"):SetValue("TOTAL REGIAO")
				
			oSec21:Cell("nTotVol"):SetValue(nRegVol)
			oSec21:Cell("nTotFat"):SetValue(nRegFat)
	
			nRegVol := 0
			nRegFat := 0	

			//Para impressão em Excel, é necessário imprimir uma linha em branco para a sec anterior
			If oReport:nDevice == 4
				oSec2:Cell("cRegiao"):SetValue()
				oSec2:Cell("cVend"):SetValue()
				oSec2:Cell("cProduto"):SetValue()
				oSec2:Cell("nVolume"):SetValue()
				oSec2:Cell("nFatura"):SetValue()
				oSec2:PrintLine()
			EndIf

			oSec21:PrintLine()
			oSec21:Finish()
		EndIf
		
		If  (cArquivo)->(Eof()) .Or. cQuebra2 <> &cProd .Or. lImprime
			oReport:ThinLine() 
			
			oSec21:Init()
			
			oSec21:Cell("cQuebra"):SetValue("TOTAL PRODUTO")
			
			oSec21:Cell("nTotVol"):SetValue(nTotVol)
			oSec21:Cell("nTotFat"):SetValue(nTotFat)
					
			nTotVol := 0
			nTotFat := 0

			//Para impressão em Excel, é necessário imprimir uma linha em branco para a sec anterior
			If oReport:nDevice == 4
				oSec2:Cell("cRegiao"):SetValue()
				oSec2:Cell("cVend"):SetValue()
				oSec2:Cell("cProduto"):SetValue()
				oSec2:Cell("nVolume"):SetValue()
				oSec2:Cell("nFatura"):SetValue()
				oSec2:PrintLine()
			EndIf

			oSec21:PrintLine()
			oSec21:Finish()
		EndIf
		
		lImprime := .F.			

		oReport:ThinLine()
		oSec2:Finish()
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Imprime Total Empresa/Filial                               ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
		TotEmpFil(oReport,@cAgrFil,@cAgrEmp,@nEmpVol,@nEmpFat,@nFilVol,@nFilFat)
	EndDo
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ IMPRESSAO - OPCAO 5    (REGIAO+DESCRICAO+VENDEDOR+PRODUTO) ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ElseIf nValidQuebra == 5 .And. lImpLayout
	While !oReport:Cancel() .And. (cArquivo)->(!Eof())

   		oSec2:Init()
   		
		cQuebra1 := &cVend
		cQuebra2 := &cProd
		cQuebra3 := &cReg
		
		If cVendedor <>  (cArquivo)->VENDEDOR
			cVendedor  := ""
		ElseIf  cProduto <> (cArquivo)->PRODUTO
			cProduto   := ""
		ElseIf cEmissao <> (cArquivo)->ANO+(cArquivo)->MES 
			cEmissao   := ""
		ElseIf cRegiao <>  (cArquivo)->REGIAO
			cRegiao    := ""
		EndIf
		
		While  (cArquivo)->(!Eof()) .And. cQuebra1 ==  &cVend .And. cQuebra2 == &cProd .And. cQuebra3 ==  &cReg
			
			SF2->( MSSEEK((cArquivo)->(FILIAL+DOC+SERIE)) )
			SD2->( MSSEEK((cArquivo)->(FILIAL+DOC+SERIE+PESSOA+TIPO+ITEM)) )
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Imprime  Empresa/Filial                                    ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			M4C070Fil(oReport,@cAgrEmp,@cAgrFil,@lRet)
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Imprime Ano e Mes                                          ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If  cEmissao <>  (cArquivo)->ANO+(cArquivo)->MES .Or. lRet
				oSec2:Cell("cAno" ):SetValue((cArquivo)->ANO)
				oSec2:Cell("cMes" ):SetValue((cArquivo)->MES)		
				cEmissao := (cArquivo)->ANO+(cArquivo)->MES	
			Else
				oSec2:Cell("cAno" ):SetValue()
				oSec2:Cell("cMes" ):SetValue()
			EndIf
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Imprime Regiao                                             ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If cRegiao <> (cArquivo)->REGIAO .Or. lRet
				oSec2:Cell("cRegiao"):SetValue(Alltrim((cArquivo)->REGIAO)+"/"+(cArquivo)->DESCRICAO)
				cRegiao := (cArquivo)->REGIAO
			Else
				oSec2:Cell("cRegiao"):SetValue()				
			EndIf
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Imprime Vendedor                                           ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ			
			If cVendedor <> (cArquivo)->VENDEDOR .Or. lRet
				oSec2:Cell("cVend"):SetValue(POSICIONE("SA1",1,(cArquivo)->VENDEDOR,"A1_NOME"))
				cVendedor := (cArquivo)->VENDEDOR				
			Else
				oSec2:Cell("cVend"):SetValue()
			EndIf
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Imprime Produto                                            ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If cProduto <> (cArquivo)->PRODUTO .Or. lRet .Or. cVendedor <> (cArquivo)->VENDEDOR
				oSec2:Cell("cProduto"):SetValue((cArquivo)->D2_DESCRI)
				cProduto := (cArquivo)->PRODUTO
			Else
				oSec2:Cell("cProduto"):SetValue()
			EndIf
		
			lRet  := .F.
			
			nTotVol  += (cArquivo)->QUANTIDADE
			nTotFat  += (cArquivo)->VALORITM
			
			nRegVol  += (cArquivo)->QUANTIDADE
			nRegFat  += (cArquivo)->VALORITM
			
			nVendVol += (cArquivo)->QUANTIDADE
			nVendFat += (cArquivo)->VALORITM	
			
			nEmpVol  += (cArquivo)->QUANTIDADE
			nEmpFat  +=(cArquivo)->VALORITM
			
			nFilVol  += (cArquivo)->QUANTIDADE
			nFilFat  +=(cArquivo)->VALORITM
			
			oSec2:Cell("nVolume"):SetValue((cArquivo)->QUANTIDADE)
			oSec2:Cell("nFatura"):SetValue((cArquivo)->VALORITM)

	   		 oSec2:PrintLine()
			(cArquivo)->(DbSkip())
		EndDo
		
		//Suprime o total
		If oReport:nDevice == 4 .And. !oReport:lEmptyLineExcel
			oSec21:lEnabled:=.F.
		EndIf	
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Imprime Total da Quebra                                    ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If  (cArquivo)->(Eof()) .Or. cQuebra2 <> &cProd
			oReport:ThinLine() 
			
			oSec21:Init()
			
			oSec21:Cell("cQuebra"):SetValue("TOTAL PRODUTO")
			
			oSec21:Cell("nTotVol"):SetValue(nTotVol)
			oSec21:Cell("nTotFat"):SetValue(nTotFat)
			
			nTotVol := 0
			nTotFat := 0

			//Para impressão em Excel, é necessário imprimir uma linha em branco para a sec anterior
			If oReport:nDevice == 4
				oSec2:Cell("cRegiao"):SetValue()
				oSec2:Cell("cVend"):SetValue()
				oSec2:Cell("cProduto"):SetValue()
				oSec2:Cell("nVolume"):SetValue()
				oSec2:Cell("nFatura"):SetValue()
				oSec2:PrintLine()
			EndIf

			oSec21:PrintLine()
			oSec21:Finish()
		EndIf
		
		If (cArquivo)->(Eof()) .Or. cQuebra1 <> &cVend
			oReport:ThinLine()
			
			oSec21:Init()
			
			oSec21:Cell("cQuebra"):SetValue("TOTAL VENDEDOR")
			
			oSec21:Cell("nTotVol"):SetValue(nVendVol)
			oSec21:Cell("nTotFat"):SetValue(nVendFat)
			
			nVendFat := 0
			nVendVol := 0

			//Para impressão em Excel, é necessário imprimir uma linha em branco para a sec anterior
			If oReport:nDevice == 4
				oSec2:Cell("cRegiao"):SetValue()
				oSec2:Cell("cVend"):SetValue()
				oSec2:Cell("cProduto"):SetValue()
				oSec2:Cell("nVolume"):SetValue()
				oSec2:Cell("nFatura"):SetValue()
				oSec2:PrintLine()
			EndIf

			oSec21:PrintLine()
			oSec21:Finish()
		EndIf
		
		If (cArquivo)->(Eof()) .Or. cQuebra3 <>  &cReg
			oReport:ThinLine()
			
			oSec21:Init()
				
			oSec21:Cell("cQuebra"):SetValue("TOTAL REGIAO")
				
			oSec21:Cell("nTotVol"):SetValue(nRegVol)
			oSec21:Cell("nTotFat"):SetValue(nRegFat)
					
			nRegVol := 0
			nRegFat := 0	

			//Para impressão em Excel, é necessário imprimir uma linha em branco para a sec anterior
			If oReport:nDevice == 4
				oSec2:Cell("cRegiao"):SetValue()
				oSec2:Cell("cVend"):SetValue()
				oSec2:Cell("cProduto"):SetValue()
				oSec2:Cell("nVolume"):SetValue()
				oSec2:Cell("nFatura"):SetValue()
				oSec2:PrintLine()
			EndIf

			oSec21:PrintLine()
			oSec21:Finish()
		EndIf
	
		oReport:ThinLine()
		oSec2:Finish()
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Imprime Total Empresa/Filial                               ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		TotEmpFil(oReport,@cAgrFil,@cAgrEmp,@nEmpVol,@nEmpFat,@nFilVol,@nFilFat)
	EndDo
	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ IMPRESSAO - OPCAO 6    (REGIAO+DESCRICAO+PRODUTO+VENDEDOR) ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ElseIf nValidQuebra == 6 .And. lImpLayout
	While !oReport:Cancel() .And. (cArquivo)->(!Eof())

   		oSec2:Init()
   		
		cQuebra1 := &cVend
		cQuebra2 := &cProd
		cQuebra3 := &cReg
		
		If cVendedor <>  (cArquivo)->VENDEDOR
			cVendedor  := ""
		ElseIf  cProduto <> (cArquivo)->PRODUTO
			cProduto   := ""
		ElseIf cEmissao <> (cArquivo)->ANO+(cArquivo)->MES 
			cEmissao   := ""
		ElseIf cRegiao <>  (cArquivo)->REGIAO
			cRegiao    := ""
		EndIf
		
		While  (cArquivo)->(!Eof()) .And. cQuebra1 ==  &cVend .And. cQuebra2 == &cProd .And. cQuebra3 ==  &cReg
			
			SF2->( MSSEEK((cArquivo)->(FILIAL+DOC+SERIE)) )
			SD2->( MSSEEK((cArquivo)->(FILIAL+DOC+SERIE+PESSOA+TIPO+ITEM)) )
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Imprime  Empresa/Filial                                    ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			M4C070Fil(oReport,@cAgrEmp,@cAgrFil,@lRet)
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Imprime Ano e Mes                                          ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If  cEmissao <>  (cArquivo)->ANO+(cArquivo)->MES .Or. lRet
				oSec2:Cell("cAno" ):SetValue((cArquivo)->ANO)
				oSec2:Cell("cMes" ):SetValue((cArquivo)->MES)		
				cEmissao := (cArquivo)->ANO+(cArquivo)->MES				
			Else
				oSec2:Cell("cAno" ):SetValue()
				oSec2:Cell("cMes" ):SetValue()
			EndIf
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Imprime Regiao                                             ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If cRegiao <> (cArquivo)->REGIAO .Or. lRet
				oSec2:Cell("cRegiao"):SetValue(Alltrim((cArquivo)->REGIAO)+"/"+(cArquivo)->DESCRICAO)
				cRegiao := (cArquivo)->REGIAO
				lImprime := .T.
			Else
				oSec2:Cell("cRegiao"):SetValue()				
			EndIf
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Imprime Vendedor                                           ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If cVendedor <> (cArquivo)->VENDEDOR .Or. lRet
				oSec2:Cell("cVend"):SetValue(POSICIONE("SA1",1,(cArquivo)->VENDEDOR,"A1_NOME"))
				cVendedor := (cArquivo)->VENDEDOR
				lImprime := .T.				
			Else
				oSec2:Cell("cVend"):SetValue()
			EndIf
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Imprime Produto                                            ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If cProduto <> (cArquivo)->PRODUTO .Or. lRet .Or. lImprime
				oSec2:Cell("cProduto"):SetValue((cArquivo)->D2_DESCRI)
				cProduto := (cArquivo)->PRODUTO
				lImprime := .F.
			Else
				oSec2:Cell("cProduto"):SetValue()
			EndIf
			lRet  := .F.
			
			nTotVol  += (cArquivo)->QUANTIDADE
			nTotFat  += (cArquivo)->VALORITM
			
			nRegVol  += (cArquivo)->QUANTIDADE
			nRegFat  += (cArquivo)->VALORITM
			
			nVendVol += (cArquivo)->QUANTIDADE
			nVendFat += (cArquivo)->VALORITM	
			
			nEmpVol  += (cArquivo)->QUANTIDADE
			nEmpFat  +=(cArquivo)->VALORITM
			
			nFilVol  += (cArquivo)->QUANTIDADE
			nFilFat  +=(cArquivo)->VALORITM
			
			oSec2:Cell("nVolume"):SetValue((cArquivo)->QUANTIDADE)
			oSec2:Cell("nFatura"):SetValue((cArquivo)->VALORITM)

	   		 oSec2:PrintLine()
			(cArquivo)->(DbSkip())
		EndDo
		
		//Suprime o total
		If oReport:nDevice == 4 .And. !oReport:lEmptyLineExcel
			oSec21:lEnabled:=.F.
		EndIf		
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Imprime Total da Quebra                                    ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If (cArquivo)->(Eof()) .Or. cQuebra1 <> &cVend 
			oReport:ThinLine()
			
			oSec21:Init()
			
			oSec21:Cell("cQuebra"):SetValue("TOTAL VENDEDOR")
			
			oSec21:Cell("nTotVol"):SetValue(nVendVol)
			oSec21:Cell("nTotFat"):SetValue(nVendFat)
			
			nVendVol := 0
			nVendFat := 0

			//Para impressão em Excel, é necessário imprimir uma linha em branco para a sec anterior
			If oReport:nDevice == 4
				oSec2:Cell("cRegiao"):SetValue()
				oSec2:Cell("cVend"):SetValue()
				oSec2:Cell("cProduto"):SetValue()
				oSec2:Cell("nVolume"):SetValue()
				oSec2:Cell("nFatura"):SetValue()
				oSec2:PrintLine()
			EndIf

			oSec21:PrintLine()
			oSec21:Finish()
		EndIf	
		
		If (cArquivo)->(Eof()) .Or. cQuebra2 <> &cProd
			oReport:ThinLine()
			
			oSec21:Init()
			
			oSec21:Cell("cQuebra"):SetValue("TOTAL PRODUTO")
			
			oSec21:Cell("nTotVol"):SetValue(nTotVol)
			oSec21:Cell("nTotFat"):SetValue(nTotFat)
			
		 	nTotVol := 0
			nTotFat := 0

			//Para impressão em Excel, é necessário imprimir uma linha em branco para a sec anterior
			If oReport:nDevice == 4
				oSec2:Cell("cRegiao"):SetValue()
				oSec2:Cell("cVend"):SetValue()
				oSec2:Cell("cProduto"):SetValue()
				oSec2:Cell("nVolume"):SetValue()
				oSec2:Cell("nFatura"):SetValue()
				oSec2:PrintLine()
			EndIf

			oSec21:PrintLine()
			oSec21:Finish()
		EndIf
		
		If (cArquivo)->(Eof()) .Or. cQuebra3 <>  &cReg
			oReport:ThinLine()
			
			oSec21:Init()
				
			oSec21:Cell("cQuebra"):SetValue("TOTAL REGIAO")
				
			oSec21:Cell("nTotVol"):SetValue(nRegVol)
			oSec21:Cell("nTotFat"):SetValue(nRegFat)
			
			nRegVol := 0
			nRegFat := 0	

			//Para impressão em Excel, é necessário imprimir uma linha em branco para a sec anterior
			If oReport:nDevice == 4
				oSec2:Cell("cRegiao"):SetValue()
				oSec2:Cell("cVend"):SetValue()
				oSec2:Cell("cProduto"):SetValue()
				oSec2:Cell("nVolume"):SetValue()
				oSec2:Cell("nFatura"):SetValue()
				oSec2:PrintLine()
			EndIf

			oSec21:PrintLine()
			oSec21:Finish()	
		EndIf
		
		oReport:ThinLine()
		oSec2:Finish()
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Imprime Total Empresa/Filial                               ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		TotEmpFil(oReport,@cAgrFil,@cAgrEmp,@nEmpVol,@nEmpFat,@nFilVol,@nFilFat)
	EndDo
Else
	oReport:PrintText(STR0017)
	oReport:SkipLine()
	oReport:PrintText(STR0024)
	oReport:SkipLine()
	
	oReport:PrintText("1)" + STR0018)
	oReport:PrintText("2)" + STR0019)
	oReport:PrintText("3)" + STR0020)
	oReport:PrintText("4)" + STR0021)
	oReport:PrintText("5)" + STR0022)
	oReport:PrintText("6)" + STR0023)
EndIf

If lQuebra1
	MsgAlert(STR0045,STR0044)//"O parâmetro MV_PAR10 (Quebra 1) não pode ser alterado na tela de impressão!"
	oReport:CancelPrint()//Cancela a impressão do relatório
ElseIf lQuebra2
	MsgAlert(STR0046,STR0044)//"O parâmetro MV_PAR11 (Quebra 2) não pode ser alterado na tela de impressão!"
	oReport:CancelPrint()//Cancela a impressão do relatório
ElseIf lQuebra3
	MsgAlert(STR0047,STR0044)//"O parâmetro MV_PAR12 (Quebra 3) não pode ser alterado na tela de impressão!"
	oReport:CancelPrint()//Cancela a impressão do relatório
EndIf

DbSelectArea(cArquivo)
DbCloseArea()
FErase(cArquivo+GetDbExtension())
FErase(cArquivo+OrdBagExt())	

RestArea(aAreaSD2)
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ M4C070Fil³ Autor ³ David Moraes          ³ Data ³06/03/2012³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Imprime  Empresa/Filial                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ FIRST                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function M4C070Fil(oReport,cAgrEmp,cAgrFil,lRet)
Local oSec1     := oReport:Section(1)
Local cNovaPag   := cAgrEmp

If MV_PAR13 == 2
	If cNovaPag <> Left((cArquivo)->FILIAL,2)
		oReport:EndPage()//Fim da Página
		oReport:SetStartPage(.T.)//Nova Página
		cNovaPag := Left((cArquivo)->FILIAL,2) 
	EndIf
	If cAgrEmp <> Left((cArquivo)->FILIAL,2) .Or. cAgrEmp <> Right((cArquivo)->FILIAL,2)
		oSec1:Init()
		oSec1:Cell("cFilial"):Enable()
		If cAgrEmp <> Left((cArquivo)->FILIAL,2)
			oSec1:Cell("cEmpresa" ):Enable()
			cAgrEmp   := Left((cArquivo)->FILIAL,2)
			cEmpAnt   := cAgrEmp //Altera empresa corrente
			cAgrFil   := ""
		
			oSec1:Cell("cEmpresa" ):SetValue(cAgrEmp + "-" +Posicione("XX1", 1,Left((cArquivo)->FILIAL,2), "XX1_DESC"))					
		EndIf

		If !Empty(Right((cArquivo)->FILIAL,2))
			If !(cAgrEmp+cAgrFil == (cArquivo)->FILIAL)
				cAgrFil  := Right((cArquivo)->FILIAL,2)	
				cFilAnt  := cEmpAnt+cAgrFil //Altera filial corrente
				DbSelectArea("XX2")
				DbSetOrder(1)
				If DbSeek((cArquivo)->FILIAL)
					oSec1:Cell("cFilial" ):SetValue(cAgrFil + "-" + XX2_DSCFIL)
				EndIf
			Else
				oSec1:Cell("cFilial"):Disable()
			
				lRet := .T.
			DbSelectArea(cArquivo)
			EndIf	
		Else
			oSec1:Cell("cFilial"):Disable()			
		EndIf
		oSec1:PrintLine()
		oSec1:Cell("cEmpresa" ):Disable()
		
		oSec1:Finish()
	EndIf
EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ TotEmpFil³ Autor ³ David Moraes          ³ Data ³22/02/2012³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Imprime total Empresa/Filial                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ FIRST                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
					
Static Function TotEmpFil(oReport,cAgrFil,cAgrEmp,nEmpVol,nEmpFat,nFilVol,nFilFat)
Local oTotFil   := oReport:Section(3)
Local oTotEmp   := oReport:Section(4)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ "Total Filial "              |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
If MV_PAR13 == 2
	If !Empty(cAgrFil)
		If (cArquivo)->(Eof()) .Or. ((cAgrEmp+cAgrFil) <> (cArquivo)->FILIAL .And. (!Empty(nFilVol) .Or. !Empty(nFilFat)))
			oTotFil:Init()
			//Suprime o total
			If oReport:nDevice == 4 .And. !oReport:lEmptyLineExcel
				oTotFil:lEnabled:=.F.
			EndIf		
			oTotFil:Cell("cQuebra"):SetValue(STR0025 + cAgrFil)
			oTotFil:Cell("nFilVol"   ):SetValue(nFilVol )
			oTotFil:Cell("nFilFat"   ):SetValue(nFilFat )
			oTotFil:PrintLine()
			oTotFil:Finish()
			nFilVol   := 0
			nFilFat  := 0
		EndIf
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ "Total Empresa "             |
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If cAgrEmp <> Left((cArquivo)->FILIAL,2)
		oTotEmp:Init()
		If oReport:nDevice == 4 .And. !oReport:lEmptyLineExcel
			oTotEmp:lEnabled:=.F.
		EndIf		
		oTotEmp:Cell("cQuebra"   ):SetValue(STR0026 + cAgrEmp)
		oTotEmp:Cell("nEmpVol"   ):SetValue(nEmpVol  )
		oTotEmp:Cell("nEmpFat"   ):SetValue(nEmpFat  )
		oTotEmp:PrintLine()
		oTotEmp:Finish()
		nEmpVol   := 0
		nEmpFat   := 0
		nFilVol   := 0
		nFilFat   := 0	
	EndIf
Else	
	oTotFil:Disable()
	oTotEmp:Disable()
EndIf
	
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ M4C070IMP ³ Autor ³ Thiago Cachello      ³ Data ³11.04.2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Impressao do Relatorio de Vendas                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SMALLERP                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function  M4C070IMP(lEnd,lSetPrint,oReport)

Local aStru		:= {}  
Local oSetPrint   := GetObjPrinter()
Local nMoedaOrig  := 1, nMoedaDest, nTxMoeda := 0
Local nTotQ1V     := 0
Local nTotQ1Q     := 0
Local nQuebra2V   := 0
Local nQuebra2Q   := 0	 
Local nQuebra3V   := 0
Local nQuebra3Q   := 0
Local nTotalV     := 0
Local nTotalQ     := 0
Local lRet 		:= .T. 
Local cData		:= ""
Local cTitulo 
Local cFilFilial  := "" // Filtro da filial
Local cAgrEmp     := "" // Agrupamento da empresa
Local cEmpBak     := cEmpAnt
Local cFilBak     := cFilAnt
Local nEmpFat	    := 0
Local nEmpVol 	    := 0
Local nFilFat     := 0 //valor total Faturamento
Local nFilVol	    := 0 //Valor total QUANTIDADE
Local nEmpTotal   := 0 
Local nEmplQ      := 0
Local nFilTotal   := 0
Local nFillQ      := 0	
Local aAreaXX1    := XX1->( GetArea() )
Local aAreaXX2    := XX2->( GetArea() )
Local lReport     := .F.
Local cFilter     := ""
Local lFilSD2     := .F.
Local lFilSF2     := .F.
Local nX           := 0

dDataDe    	 := mv_par01
dDataAte   	 := mv_par02
cVendDe	   	 := mv_par03
cVendAte   	 := mv_par04
cProdDe    	 := mv_par05
cProdAte   	 := mv_par06
cRegDe     		 := mv_par07
cRegAte    	 := mv_par08
nMoedaDest 	 := mv_par09
nQuebra1		 := mv_par10 
nQuebra2		 := mv_par11
nQuebra3		 := mv_par12  
cConsEmp		 := mv_par13
cEmpFilDe		 := mv_par14
cEmpFilAte	     := mv_par15

dDataDe    	 := If(Empty(dDataDe),  dDataBase(),    dDataDe)
dDataAte   	 := If(Empty(dDataAte), dDataDe + 30, dDataAte)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria arquivo temporario para processamento          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aAdd(aStru,{"FILIAL","C",4,0})
aAdd(aStru,{"VENDEDOR","C",Len(SA1->A1_NOME),0})
aAdd(aStru,{"PRODUTO","C",Len(SB1->B1_CODPROD),0})
aAdd(aStru,{"D2_DESCRI","C",Len(SB1->B1_DESCRI),0})
aAdd(aStru,{"DESCRICAO","C",15,0})
aAdd(aStru,{"REGIAO","C",Len(SA1->A1_REGIAO),0}) 
aAdd(aStru,{"ANO","C",4,0})
aAdd(aStru,{"MES","C",2,0})
aAdd(aStru,{"QUANTIDADE","N",10,2})
aAdd(aStru,{"VALORITM","N",14,2})
aAdd(aStru,{"VALORTOT","N",14,2})
aAdd(aStru,{"DOC","C",9,0})
aAdd(aStru,{"SERIE","C",3,0})
aAdd(aStru,{"TIPO","C",1,0})
aAdd(aStru,{"ITEM","C",2,0})
aAdd(aStru,{"PESSOA","C",6,0})

dbCreate(cArquivo,aStru)
dbUseArea(.T.,,cArquivo,cArquivo,.F.,.F.)

cTitulo := STR0001

If nQuebra1 == 1 .And. nQuebra2 == 1 .And. nQuebra3 == 1 
	IndRegua(cArquivo,cArquivo,IIF(cConsEmp==2,"FILIAL+","")+"VENDEDOR+PRODUTO+REGIAO+DESCRICAO")
	nValidQuebra := 1
	cTitulo += " Por Vendedor + Produto + Regiao"		
ElseIf nQuebra1 == 1 .And. nQuebra2 == 2 .And. nQuebra3 == 3 
	IndRegua(cArquivo,cArquivo,IIF(cConsEmp==2,"FILIAL+","")+"VENDEDOR+REGIAO+DESCRICAO+PRODUTO")
	nValidQuebra := 2	
	cTitulo += " Por Vendedor + Regiao + Produto"			
ElseIf nQuebra1 == 2 .And. nQuebra2 == 3 .And. nQuebra3 == 1 	
	IndRegua(cArquivo,cArquivo,IIF(cConsEmp==2,"FILIAL+","")+"VENDEDOR+REGIAO+DESCRICAO")
	nValidQuebra := 3 
	cTitulo += " Por Produto + Vendedor + Regiao"			
ElseIf nQuebra1 == 2 .And. nQuebra2 == 2 .And. nQuebra3 == 2 	
	IndRegua(cArquivo,cArquivo,IIF(cConsEmp==2,"FILIAL+","")+"PRODUTO+REGIAO+DESCRICAO+VENDEDOR")
	nValidQuebra := 4          	
	cTitulo += " Por Produto + Regiao + Vendedor"		
ElseIf nQuebra1 == 3 .And. nQuebra2 == 1 .And. nQuebra3 == 2 	
	IndRegua(cArquivo,cArquivo,IIF(cConsEmp==2,"FILIAL+","")+"REGIAO+DESCRICAO+PRODUTO+VENDEDOR")
	nValidQuebra := 5	        		
	cTitulo := STR0001 + " Por Regiao + Produto + Vendedor"	
ElseIf nQuebra1 == 3 .And. nQuebra2 == 3 .And. nQuebra3 == 3 	
	IndRegua(cArquivo,cArquivo,IIF(cConsEmp==2,"FILIAL+","")+"REGIAO+DESCRICAO+VENDEDOR+PRODUTO")
	nValidQuebra := 6	
	cTitulo += " Por Regiao + Vendedor + Produto"		
Else
	nValidQuebra := 0		
EndIf

If nValidQuebra <> 0
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Processa as Notas Fiscais de Saida do Periodo        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
	SF2->(SetRegua(LastRec()))
	dbSelectArea("SF2")
	dbSetOrder(1)        
	
	dbSelectArea("SA1")
	dbSetOrder(1)        
	
	dbSelectArea("SA9")
	dbSetOrder(1)
	
	dbSelectArea("SF4")
	dbSetOrder(1)        

	dbSelectArea("SD2")
	dbSetOrder(8)

	If cConsEmp == 1// NAO
		cFilter    := 	"SD2->D2_FILIAL == '" + xFilial("SD2") + "' .And. "
	Else
		cFilter    :=  SmFiltrFil(cEmpFilDe, cEmpFilAte, "SD2")
	EndIf
	cFilter    +=  "Dtos(SD2->D2_EMISSAO) >= '" + Dtos(dDataDe) + "' .And. Dtos(SD2->D2_EMISSAO) <= '" + Dtos(dDataAte) +"'"
	SD2->( dbSetFilter({|| &cFilter },cFilter)  ) 
	SD2->( dbGoTop() )	
	
	While SD2->(!Eof())
	
		SF2->(dbSeek(SD2->D2_FILIAL+SD2->D2_DOC+SD2->D2_SERIE+SD2->D2_PESSOA+SD2->D2_TIPO))
		
		//Filtro da personalização do TReport
		If !lSetPrint
			lFilSD2 := IIF(!Empty(oReport:Section(2):GetAdvplExp("SD2")),&("SD2->("+oReport:Section(2):GetAdvplExp("SD2")+")"),.T.)
			If !lFilSD2
				SD2->(DbSkip())
				Loop
			EndIf
			
			lFilSF2 := IIF(!Empty(oReport:Section(2):GetAdvplExp("SF2")),&("SF2->("+oReport:Section(2):GetAdvplExp("SF2")+")"),.T.)
			If !lFilSF2
				SD2->(DbSkip())
				Loop
			EndIf			
		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Considera somente NF e Complemento. Rafael Almeida   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
		If SF2->F2_TIPO != "1" .And. SF2->F2_TIPO != "3" 
			SD2->(DbSkip())
			Loop
		EndIf   

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica se mostra cancelados.      ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
		If SF2->F2_STATUS !="1"
		    SD2->(DbSkip())
		   	Loop
		EndIf	
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Somente itens que geram financeiro  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
		SF4->( DbSeek(xFilial("SF4")+SD2->D2_TES))
		If 	SF4->F4_DUPLIC <> "1"
			SD2->(DbSkip())
			Loop
		EndIf   
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica filtro produto.            ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ				
		If 	SD2->D2_CODPROD < cProdDe .or. SD2->D2_CODPROD > cProdAte
			SD2->(DbSkip())
			Loop
		EndIf   
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Fator para o rateio da quantidade e valores entre os ³
		//³ vendedores. 2 Vendedores a quantidade e valores serão³
		//³ 50% para cada vendedor. 3 Vendedores a quantidade e  ³
		//³ valores serão  33% para cada vendedor.               ³
		//³ Rafael Almeida.                                      ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
		Do Case
		Case !Empty(SF2->F2_VEND1) .And. !Empty(SF2->F2_VEND2) .And. !Empty(SF2->F2_VEND3)
		nFator := 300
		Case !Empty(SF2->F2_VEND1) .And. !Empty(SF2->F2_VEND2) .And. Empty(SF2->F2_VEND3)
		nFator := 200
		Case !Empty(SF2->F2_VEND1) .And. Empty(SF2->F2_VEND2) .And. !Empty(SF2->F2_VEND3)
		nFator := 200                                                                
		Case Empty(SF2->F2_VEND1) .And. !Empty(SF2->F2_VEND2) .And. !Empty(SF2->F2_VEND3)
		nFator := 200                     
		OtherWise                             
		nFator := 100                 			
		EndCase		
		
		SA1->(dbSeek(xFilial("SA1")+SF2->F2_PESSOA))
		SA9->(dbSeek(xFilial("SA9")+SA1->A1_REGIAO))			
		If SA9->(!Eof())
			cCod	:= SA9->A9_CODIGO
			cDesc	:= SA9->A9_DESCRI
		Else
			cCod 	:= "XX"
			cDesc 	:= "OUTROS"			
		EndIf		
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica filtro regiao.             ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
		If 	AllTrim(cCod) < AllTrim(cRegDe) .or. AllTrim(cCod) > AllTrim(cRegAte)
			SD2->(DbSkip())
			Loop
		EndIf   
		
		If cPaisLoc <> "BRA"
			nMoedaOrig := Max(Val(SF2->F2_MOEDA), 1)
			nTxMoeda   := SF2->F2_TXMOEDA
		EndIf
		
		cAno := Str(Year(SF2->F2_EMISSAO),4)
		cMes := StrZero(Month(SF2->F2_EMISSAO),2)		
		
		nValTot	:= xMoeda(SF2->F2_VALBRUT, nMoedaOrig, nMoedaDest, SF2->F2_EMISSAO, , nTxMoeda)	
		nValItm := xMoeda(SD2->D2_VALBRUT, nMoedaOrig, nMoedaDest, SD2->D2_Emissao, , nTxMoeda)
		
		cProd 	:= SD2->D2_CODPROD
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Grava informações para NF sem vendedor.              ³
		//³ Rafael Almeida.                                      ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
		
		If Empty(cVendDe) .and. Empty(SF2->F2_VEND1) .And. Empty(SF2->F2_VEND2) .And. Empty(SF2->F2_VEND3)           
			cVend := ""
			
			RecLock(cArquivo,.T.)
			(cArquivo)->FILIAL 	    := SD2->D2_FILIAL
			(cArquivo)->DOC	        := SD2->D2_DOC
			(cArquivo)->SERIE	        := SD2->D2_SERIE												
			(cArquivo)->VENDEDOR	    := cVend
			(cArquivo)->PRODUTO		:= cProd
			(cArquivo)->DESCRICAO	:= Substr(cDesc,1,10)
			(cArquivo)->D2_DESCRI	:= SD2->D2_DESCRI
			(cArquivo)->REGIAO		:= cCod
			(cArquivo)->ANO			:= cAno
			(cArquivo)->MES			:= cMes												
			(cArquivo)->QUANTIDADE	:= SD2->D2_Quant*100/nFator
			(cArquivo)->VALORITM	:= nValItm*100/nFator
			(cArquivo)->VALORTOT	:= nValTot*100/nFator
			(cArquivo)->TIPO       := SD2->D2_TIPO
			(cArquivo)->ITEM       := SD2->D2_ITEM
			(cArquivo)->PESSOA     := SD2->D2_PESSOA
		dbSelectArea(cArquivo)
		MsUnlock()																				  													                                           
		
		EndIf                     
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Grava informações para o vendedor 1. Rafael Almeida. ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
		
		If !Empty(SF2->F2_VEND1) .and. (AllTrim(SF2->F2_VEND1) >= AllTrim(cVendDe) .and. AllTrim(SF2->F2_VEND1) <= AllTrim(cVendAte))
			cVend := SF2->F2_VEND1
			
			RecLock(cArquivo,.T.)
			(cArquivo)->FILIAL 	    := SD2->D2_FILIAL
			(cArquivo)->DOC	        := SD2->D2_DOC
			(cArquivo)->SERIE	        := SD2->D2_SERIE										
			(cArquivo)->VENDEDOR	    := cVend
			(cArquivo)->PRODUTO		:= cProd
			(cArquivo)->DESCRICAO	:= Substr(cDesc,1,10)
			(cArquivo)->D2_DESCRI	:= SD2->D2_DESCRI
			(cArquivo)->REGIAO		:= cCod
			(cArquivo)->ANO			:= cAno
			(cArquivo)->MES			:= cMes												
			(cArquivo)->QUANTIDADE	:= SD2->D2_Quant*100/nFator
			(cArquivo)->VALORITM	:= nValItm*100/nFator
			(cArquivo)->VALORTOT	:= nValTot*100/nFator
			(cArquivo)->TIPO       := SD2->D2_TIPO
			(cArquivo)->ITEM       := SD2->D2_ITEM
			(cArquivo)->PESSOA     := SD2->D2_PESSOA
		dbSelectArea(cArquivo)
		MsUnlock()																				  													                                           
		
		EndIf                                                    
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Grava informações para o vendedor 2. Rafael Almeida. ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
		If !Empty(SF2->F2_VEND2) .and. (AllTrim(SF2->F2_VEND2) >= AllTrim(cVendDe) .and. AllTrim(SF2->F2_VEND2) <= AllTrim(cVendAte))
			cVend := SF2->F2_VEND2
			
			RecLock(cArquivo,.T.)
			If cConsEmp == 2 
				(cArquivo)->FILIAL 	:= SD2->D2_FILIAL
			EndIf
			(cArquivo)->DOC	        := SD2->D2_DOC
			(cArquivo)->SERIE	        := SD2->D2_SERIE
			(cArquivo)->VENDEDOR	    := cVend
			(cArquivo)->PRODUTO		:= cProd
			(cArquivo)->DESCRICAO	:= cDesc
			(cArquivo)->D2_DESCRI	:= SD2->D2_DESCRI
			(cArquivo)->REGIAO		:= cCod
			(cArquivo)->ANO			:= cAno
			(cArquivo)->MES			:= cMes												
			(cArquivo)->QUANTIDADE	:= SD2->D2_Quant*100/nFator
			(cArquivo)->VALORITM	:= nValItm*100/nFator
			(cArquivo)->VALORTOT	:= nValTot*100/nFator
			(cArquivo)->TIPO       := SD2->D2_TIPO
			(cArquivo)->ITEM       := SD2->D2_ITEM
			(cArquivo)->PESSOA     := SD2->D2_PESSOA
			dbSelectArea(cArquivo)
			MsUnlock()											
		
		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Grava informações para o vendedor 3. Rafael Almeida. ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
		If !Empty(SF2->F2_VEND3) .and. (AllTrim(SF2->F2_VEND3) >= AllTrim(cVendDe) .and. AllTrim(SF2->F2_VEND3) <= AllTrim(cVendAte))
			cVend := SF2->F2_VEND3
			
			RecLock(cArquivo,.T.)
			If cConsEmp == 2 
				(cArquivo)->FILIAL 	:= SD2->D2_FILIAL
			EndIf										
			(cArquivo)->VENDEDOR	:= cVend
			(cArquivo)->PRODUTO		:= cProd
			(cArquivo)->DESCRICAO	:= cDesc 
			(cArquivo)->D2_DESCRI	:= SD2->D2_DESCRI
			(cArquivo)->REGIAO		:= cCod
			(cArquivo)->ANO			:= cAno
			(cArquivo)->MES			:= cMes												
			(cArquivo)->QUANTIDADE	:= SD2->D2_Quant*100/nFator
			(cArquivo)->VALORITM	:= nValItm*100/nFator
			(cArquivo)->VALORTOT	:= nValTot*100/nFator
			(cArquivo)->TIPO       := SD2->D2_TIPO
			(cArquivo)->ITEM       := SD2->D2_ITEM
			(cArquivo)->PESSOA     := SD2->D2_PESSOA
			dbSelectArea(cArquivo)
			MsUnlock()											
		
		EndIf
		
		SD2->(dbSkip())
	EndDo
EndIf

SD2->( DbClearFilter() )

If lSetPrint	 	
	dbSelectArea(cArquivo)
	SetRegua(LastRec())
	dbGotop() 
	
	oSetPrint:SendPrtInfo()
	oSetPrint:cTitle := cTitulo
EndIf

If cConsEmp == 1// NAO 	
	cEmpVen    := "cVendedor == (cArquivo)->VENDEDOR"
	cEmpPro    := "cProduto  == (cArquivo)->PRODUTO"   
	cEmpReg    := "cRegiao   == (cArquivo)->REGIAO"
				
Else	 	
	cEmpVen    := "Alltrim(cEmpAnt+cAgrFil+cVendedor) == Alltrim((cArquivo)->(FILIAL+VENDEDOR))"
	cEmpPro    := "Alltrim(cEmpAnt+cAgrFil+cProduto)  == Alltrim((cArquivo)->(FILIAL+PRODUTO))"
    cEmpReg    := "Alltrim(cEmpAnt+cAgrFil+cRegiao)   == Alltrim((cArquivo)->(FILIAL+REGIAO))"
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ IMPRESSAO - OPCAO 1    (VENDEDOR+PRODUTO+REGIAO+DESCRICAO) ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nValidQuebra == 1 .And. lSetPrint

	If (cArquivo)->(!Eof())
		nLin := Cabec(,STR0002,"","SM4C070") // "ANO   MES  VENDEDOR              PRODUTO                                   REGIAO                        QUANTIDADE    FATURAMENTO"  
		nLin++ 
		
  		If cConsEmp == 2 // SIM
			If cAgrEmp <> Left((cArquivo)->FILIAL,2)
				cAgrEmp 	:= Left((cArquivo)->FILIAL,2)
				cEmpAnt 	:= cAgrEmp //Altera empresa corrente 
		 		cAliasEsp	:= GetAliasEsp() //Variável Pública que conterá todas as tabelas específicas do First
				nEmpVol 	:= 0
				nEmpFat  	:= 0
				cAgrFil	:= "  "
			
				@ nLin,000 PSay STR0027 + cAgrEmp + "-" + Posicione("XX1", 1, Left((cArquivo)->FILIAL,2), "XX1_DESC")
				nLin++
			EndIf
			If !Empty(Right((cArquivo)->FILIAL,2))
				If cAgrEmp+cAgrFil <> (cArquivo)->FILIAL
					cAgrFil := Right((cArquivo)->FILIAL,2)
					cFilAnt := cEmpAnt+cAgrFil //Altera filial corrente 
					nFilVol := 0
					nFilFat := 0
					DbSelectArea("XX2")
					DbSetOrder(1)
					
					If DbSeek((cArquivo)->FILIAL)
						@ nLin,004 PSay STR0028 + cAgrFil + "-" + XX2_DSCFIL
					EndIf
					nLin++
				EndIf
				DbSelectArea("SD2")
			EndIf
		EndIf
				
		// primeira quebra - por vendedor
		SA1->(dbSeek(xFilial("SA1")+(cArquivo)->VENDEDOR))
		@ nLin,00  PSAY (cArquivo)->ANO	
		@ nLin,07  PSAY (cArquivo)->MES	
		@ nLin,11  PSAY Substr(SA1->A1_NOME,1,20)
		cVendedor := (cArquivo)->VENDEDOR
		cData := AllTrim((cArquivo)->ANO)+AllTrim((cArquivo)->MES)        
						
		While (cArquivo)->(!Eof())
		 	IncRegua()
		 	
			If nLin > 60
				nLin := Cabec(,STR0002,"","SM4C070")//"ANO   MES  VENDEDOR              PRODUTO                                   REGIAO                        QUANTIDADE    FATURAMENTO"
				nLin++
		    EndIf		     
    					    	    	    
		 	If &cEmpVen
		 	
	   	        If lRet // exibe apenas uma vez o produto
			 		@ nLin,33  PSAY Substr((cArquivo)->D2_DESCRI,1,40) 
			 		
			 		If Len(Alltrim(Substr((cArquivo)->D2_DESCRI,41,40))) > 0
			 			nLin ++
						@ nLin,33  PSAY Substr((cArquivo)->D2_DESCRI,41,40) 			 			
					Endif
					
			 		If Len(Alltrim(Substr((cArquivo)->D2_DESCRI,81,20))) > 0
			 			nLin ++
						@ nLin,33  PSAY Substr((cArquivo)->D2_DESCRI,81,20) 			 			
					Endif

					cProduto    := (cArquivo)->PRODUTO
				EndIf 
					        
				If &cEmpPro
	                If cData <> AllTrim((cArquivo)->ANO)+AllTrim((cArquivo)->MES)
					  	@ nLin,00  PSAY (cArquivo)->ANO	
						@ nLin,07  PSAY (cArquivo)->MES				
			  			cData := AllTrim((cArquivo)->ANO)+AllTrim((cArquivo)->MES)
		  			EndIf        
		  			
			        If lRet // exibe apenas uma vez a regiao
				        SA9->(dbSeek(xFilial("SA9")+(cArquivo)->REGIAO))
				 		@ nLin,75  PSAY Substr((cArquivo)->REGIAO,1,6)
				 		@ nLin,82  PSAY Substr((cArquivo)->DESCRICAO,1,10)
				   		cRegiao   := (cArquivo)->REGIAO
						lRet	  := .F.					
					EndIf 
					If &cEmpReg
					    dbSelectArea("SA1")
						dbSetOrder(1)
						dbSeek(xFilial("SA1")+(cArquivo)->VENDEDOR)

				 		

					    @ nLin,094 PSAY (cArquivo)->QUANTIDADE PICTURE "@E 99,999,999,999.99"
					    @ nLin,113 PSAY (cArquivo)->VALORITM PICTURE "@E 99,999,999,999.99"
					    			
					    nQuebra1V := (cArquivo)->VALORITM 
					    nQuebra1Q := (cArquivo)->QUANTIDADE
					                          
					    nTotQ1V   += nQuebra1V
					    nTotQ1Q   += nQuebra1Q
					    
					    nQuebra2V += nQuebra1V
					    nQuebra2Q += nQuebra1Q
					    
					    nQuebra3V += nQuebra1V
					    nQuebra3Q += nQuebra1Q
					    
					    nTotalV   += nQuebra1V
					    nTotalQ   += nQuebra1Q
					    
					    //Total Empresa Geral
						nEmpTotal += (cArquivo)->VALORITM 
						nEmplQ    += (cArquivo)->QUANTIDADE
						
						//Total Filial Geral
						If !Empty(cAgrFil)
							nFilTotal += (cArquivo)->VALORITM 
							nFillQ    += (cArquivo)->QUANTIDADE
						EndIf 
					    
					    nQuebra1V := 0
					    nQuebra1Q := 0
							
					 	nLin++
						dbSelectArea(cArquivo)
						dbSkip()
					Else
						nLin++
						@ nLin,00 PSAY Replicate("-",132)
						nLin++	
						@ nLin,72 PSAY STR0013 //"TOTAL REGIAO ..."
						
					    @ nLin,094 PSAY nTotQ1Q PICTURE "@E 99,999,999,999.99"
					    @ nLin,113 PSAY nTotQ1V PICTURE "@E 99,999,999,999.99"
						
						nLin++
						@ nLin,00 PSAY Replicate("-",132)
						nLin++           
						
					    // limpa as variaveis
						lRet      := .T.
					    nTotQ1V   := 0
					    nTotQ1Q   := 0
				        
				        // manda o novo REGIAO caso existir
						cRegiao   := (cArquivo)->REGIAO				
					EndIf							
				Else			
					nLin++
					@ nLin,00 PSAY Replicate("-",132)
					nLin++	
					@ nLin,72 PSAY STR0013 //"TOTAL REGIAO ..."

				    @ nLin,094 PSAY nTotQ1Q PICTURE "@E 99,999,999,999.99"
				    @ nLin,113 PSAY nTotQ1V PICTURE "@E 99,999,999,999.99"

					nLin++
	
					@ nLin,00 PSAY Replicate("-",132)
					nLin++					
					@ nLin,72 PSAY STR0010 //"TOTAL PRODUTO ..."

				    @ nLin,094 PSAY nQuebra2Q PICTURE "@E 99,999,999,999.99"
				    @ nLin,113 PSAY nQuebra2V PICTURE "@E 99,999,999,999.99"

					nLin++
					@ nLin,00 PSAY Replicate("-",132)
					nLin++ 				
				    
				    // limpa as variaveis
					lRet      := .T.
				    nTotQ1V   := 0
				    nTotQ1Q   := 0
				    nQuebra2V := 0
				    nQuebra2Q := 0
			        
			        // manda o novo produto caso existir
					cProduto  := (cArquivo)->PRODUTO			  			
				EndIf				
			Else		
				nLin++
				@ nLin,00 PSAY Replicate("-",132)
				nLin++	
				@ nLin,72 PSAY STR0013 //"TOTAL REGIAO ..."

			    @ nLin,094 PSAY nTotQ1Q PICTURE "@E 99,999,999,999.99"
			    @ nLin,113 PSAY nTotQ1V PICTURE "@E 99,999,999,999.99"
				
				nLin++
	
				@ nLin,00 PSAY Replicate("-",132)
				nLin++					
				@ nLin,72 PSAY STR0010 //"TOTAL PRODUTO ..."
			    @ nLin,094 PSAY nQuebra2Q PICTURE "@E 99,999,999,999.99"
			    @ nLin,113 PSAY nQuebra2V PICTURE "@E 99,999,999,999.99"
				
				nLin++
				@ nLin,00 PSAY Replicate("_",132)
				nLin++	
				@ nLin,72 PSAY STR0011 //"TOTAL VENDEDOR ..."
			    @ nLin,094 PSAY nQuebra3Q PICTURE "@E 99,999,999,999.99"
			    @ nLin,113 PSAY nQuebra3V PICTURE "@E 99,999,999,999.99"

				nLin++
				@ nLin,00 PSAY Replicate("_",132)
				nLin++
				nLin++
				
				//Total Empresa
			    nEmpVol   += nQuebra3Q
				nEmpFat   += nQuebra3V
		
				//Total Filial
				If !Empty(cAgrFil)
					nFilVol   += nQuebra3Q
					nFilFat   += nQuebra3V
				EndIf 
				
				// limpa as variaveis
				nTotQ1V   := 0
				nTotQ1Q   := 0
				nQuebra2V := 0
				nQuebra2Q := 0	 
				nQuebra3V := 0
				nQuebra3Q := 0
				 
				lRet      := .F.
							
				If cConsEmp == 2 // SIM                          

					If Empty(cAgrFil)
						cAgrFil := Right((cArquivo)->FILIAL,2)						
					EndIf										
					If !Empty(cAgrFil)
						If (cArquivo)->(Eof()) .Or. ((cAgrEmp+cAgrFil) <> (cArquivo)->FILIAL .And. (!Empty(nFilVol) .Or. !Empty(nFilFat)))
							@ nLin,004 PSay STR0025 + cAgrFil 
							@ nLin,094 PSay Transform(nFilVol,"@E 99,999,999,999.99")
							@ nLin,113 PSay Transform(nFilFat,"@E 99,999,999,999.99")				
							nLin++
							nLin++
							nFilVol 	:= 0
							nFilFat 	:= 0
							nFilTotal	:= 0
							nFillQ 		:= 0
						EndIf
					EndIf
						
					If (!Empty(nEmpVol) .Or. !Empty(nEmpFat))
						If (cArquivo)->(Eof()) .Or. (cAgrEmp <> Left((cArquivo)->FILIAL,2)) 
							@ nLin,000 PSay STR0026 + cAgrEmp
							@ nLin,094 PSay Transform(nEmpVol,"@E 99,999,999,999.99")
							@ nLin,113 PSay Transform(nEmpFat,"@E 99,999,999,999.99")
							nLin++
							nEmpVol 	:= 0
							nEmpFat 	:= 0
							nEmpTotal	:= 0
							nEmplQ		:= 0
						EndIf
					EndIf	
		  
					If !Empty(cAgrEmp)    	
				 		If (cArquivo)->(!Eof()) .And. (cAgrEmp <> Left((cArquivo)->FILIAL,2))
							nLin := Cabec(,STR0002,"","SM4C070")//"ANO   MES  VENDEDOR              PRODUTO                                   REGIAO                        QUANTIDADE    FATURAMENTO"
					 	 	nLin++
				 	 	Endif
				 	EndIf		           
				
					If cAgrEmp <> Left((cArquivo)->FILIAL,2)
						cAgrEmp 	:= Left((cArquivo)->FILIAL,2)
						cEmpAnt 	:= cAgrEmp //Altera empresa corrente 
			 			cAliasEsp	:= GetAliasEsp() //Variável Pública que conterá todas as tabelas específicas do First
						nEmpVol 	:= 0
						nEmpFat  	:= 0
						cAgrFil	  	:= ""
						lRet 		:= .T.
														
						@ nLin,000 PSay STR0027 + cAgrEmp + "-" + Posicione("XX1", 1, Left((cArquivo)->FILIAL,2), "XX1_DESC")
						nLin++
					EndIf
					
					If !Empty(Right((cArquivo)->FILIAL,2))
						If cAgrEmp+cAgrFil <> (cArquivo)->FILIAL
							cAgrFil := Right((cArquivo)->FILIAL,2)
							cFilAnt := cEmpAnt+cAgrFil //Altera filial corrente 
							nFilVol := 0
							nFilFat := 0
							DbSelectArea("XX2")
							DbSetOrder(1)
							
							If DbSeek((cArquivo)->FILIAL)
								@ nLin,004 PSay STR0028 + cAgrFil + "-" + XX2_DSCFIL
							EndIf
							nLin++
						EndIf
						DbSelectArea("SD2")
					EndIf			
				EndIf	
				// exibe o novo vendedor caso existir
				nLin++
				SA1->(dbSeek(xFilial("SA1")+(cArquivo)->VENDEDOR))
				@ nLin,11  PSAY Substr(SA1->A1_NOME,1,20)
			  	If 	lRet
			  		@ nLin,00  PSAY (cArquivo)->ANO	
   					@ nLin,07  PSAY (cArquivo)->MES
   				EndIf				
				cVendedor := (cArquivo)->VENDEDOR
				//Limpa a variavel
				lRet := .T.	
			EndIf
					
		EndDo 
	         
		If nLin > 50
			nLin := Cabec(,STR0002,"","SM4C070") //"ANO   MES  VENDEDOR              PRODUTO                                   REGIAO                        QUANTIDADE    FATURAMENTO"
			nLin++
	    EndIf     
    	nLin++
		@ nLin,00 PSAY Replicate("-",132)
		nLin++	
		@ nLin,72 PSAY STR0013 //"TOTAL REGIAO ..."
	    @ nLin,094 PSAY nTotQ1Q PICTURE "@E 99,999,999,999.99"
	    @ nLin,113 PSAY nTotQ1V PICTURE "@E 99,999,999,999.99"
		nLin++
	
		@ nLin,00 PSAY Replicate("-",132)
		nLin++					
		@ nLin,72 PSAY STR0010 //"TOTAL PRODUTO ..."
	    @ nLin,094 PSAY nQuebra2Q PICTURE "@E 99,999,999,999.99"
	    @ nLin,113 PSAY nQuebra2V PICTURE "@E 99,999,999,999.99"
		nLin++

		@ nLin,00 PSAY Replicate("_",132)
		nLin++	
		@ nLin,72 PSAY STR0011 //"TOTAL VENDEDOR (ULTIMO) ..."
	    @ nLin,094 PSAY nQuebra3Q PICTURE "@E 99,999,999,999.99"
	    @ nLin,113 PSAY nQuebra3V PICTURE "@E 99,999,999,999.99"
		nLin++
		@ nLin,00 PSAY Replicate("_",132)
		nLin++  
						
		If cConsEmp == 2 // SIM
			If !Empty(cAgrFil)
				If (cArquivo)->(Eof()) .Or. ((cAgrEmp+cAgrFil) <> (cArquivo)->FILIAL .And. (!Empty(nFilTotal) .Or. !Empty(nFillQ)))
					@ nLin,004 PSay STR0025 + cAgrFil 
					@ nLin,094 PSay Transform(nFillQ,"@E 99,999,999,999.99")
					@ nLin,113 PSay Transform(nFilTotal,"@E 99,999,999,999.99")				
					nLin++
					nLin++
			   		nFilTotal  := 0
			   		nFillQ     := 0	
				EndIf
			EndIf
				
			If (!Empty(nEmpTotal) .Or. !Empty(nEmplQ))
				If (cArquivo)->(Eof()) .Or. (cAgrEmp <> Left((cArquivo)->FILIAL,2)) 
					@ nLin,000 PSay STR0026 + cAgrEmp
					@ nLin,094 PSay Transform(nEmplQ,"@E 99,999,999,999.99")
					@ nLin,113 PSay Transform(nEmpTotal,"@E 99,999,999,999.99")
					nLin++
					nEmpTotal  := 0
			   		nEmplQ     := 0
				EndIf
			EndIf	
		EndIf   
		nLin++
		@ nLin,00 PSAY Replicate("-",132)
		nLin++	
		@ nLin,72 PSAY STR0016 //"TOTAL GERAL ..."
	    @ nLin,094 PSAY nTotalQ PICTURE "@E 99,999,999,999.99"
	    @ nLin,113 PSAY nTotalV PICTURE "@E 99,999,999,999.99"

		nLin++
		@ nLin,00 PSAY Replicate("-",132)
		nLin++
			
		Roda()
	EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ IMPRESSAO - OPCAO 2    (VENDEDOR+REGIAO+DESCRICAO+PRODUTO) ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ     
ElseIf nValidQuebra == 2 .And. lSetPrint

	If (cArquivo)->(!Eof())
		nLin := Cabec(,STR0003,"","SM4C070") // "ANO   MES  VENDEDOR              REGIAO             PRODUTO                                              QUANTIDADE    FATURAMENTO"
		nLin++ 
		
		If cConsEmp == 2 // SIM
			If cAgrEmp <> Left((cArquivo)->FILIAL,2)
				cAgrEmp 	:= Left((cArquivo)->FILIAL,2)
				cEmpAnt 	:= cAgrEmp //Altera empresa corrente 
		 		cAliasEsp	:= GetAliasEsp() //Variável Pública que conterá todas as tabelas específicas do First
				nEmpVol 	:= 0
				nEmpFat  	:= 0
				cAgrFil	  	:= "  "
			
				@ nLin,000 PSay STR0027 + cAgrEmp + "-" + Posicione("XX1", 1, Left((cArquivo)->FILIAL,2), "XX1_DESC")
				nLin++
			EndIf
			If !Empty(Right((cArquivo)->FILIAL,2))
				If cAgrEmp+cAgrFil <> (cArquivo)->FILIAL
					cAgrFil := Right((cArquivo)->FILIAL,2)
					cFilAnt := cEmpAnt+cAgrFil //Altera filial corrente 
					nFilVol := 0
					nFilFat := 0
					DbSelectArea("XX2")
					DbSetOrder(1)
					
					If DbSeek((cArquivo)->FILIAL)
						@ nLin,004 PSay STR0028 + cAgrFil + "-" + XX2_DSCFIL
					EndIf
					nLin++
				EndIf
				DbSelectArea("SD2")
			EndIf
		EndIf 

		// primeira quebra - por vendedor
		SA1->(dbSeek(xFilial("SA1")+(cArquivo)->VENDEDOR))
	  	@ nLin,00  PSAY (cArquivo)->ANO	
		@ nLin,07  PSAY (cArquivo)->MES	
		@ nLin,11  PSAY Substr(SA1->A1_NOME,1,20)

		cVendedor := (cArquivo)->VENDEDOR        
		cData := AllTrim((cArquivo)->ANO)+AllTrim((cArquivo)->MES)
		
		While (cArquivo)->(!Eof())
		 	IncRegua()                                 		 			                                                                     				 	 	
		 				                        
			If nLin > 60
				nLin := Cabec(,STR0003,"","SM4C070")//"ANO   MES  VENDEDOR              REGIAO             PRODUTO                                              QUANTIDADE    FATURAMENTO"
				nLin++
		    EndIf	 				
	
		 	If &cEmpVen		 		     
		        If lRet // exibe apenas uma vez a regiao
			        SA9->(dbSeek(xFilial("SA9")+(cArquivo)->REGIAO))
			 		@ nLin,33  PSAY Alltrim(Substr((cArquivo)->REGIAO,1,6)) + "/" + Substr((cArquivo)->DESCRICAO,1,10)
			   		cRegiao   := (cArquivo)->REGIAO					
				EndIf		 		     
               					                            	        	        			        
				If &cEmpReg
			        If lRet // exibe apenas uma vez o produto
			 			@ nLin,52  PSAY Substr((cArquivo)->D2_DESCRI,1,40) 

				 		If Len(Alltrim(Substr((cArquivo)->D2_DESCRI,41,40))) > 0
				 			nLin ++
							@ nLin,52  PSAY Substr((cArquivo)->D2_DESCRI,41,40) 			 			
						Endif
						
				 		If Len(Alltrim(Substr((cArquivo)->D2_DESCRI,81,20))) > 0
				 			nLin ++
							@ nLin,52  PSAY Substr((cArquivo)->D2_DESCRI,81,20) 			 			
						Endif
	
						cProduto  := (cArquivo)->PRODUTO
						lRet	  := .F.					
					EndIf
							
					If &cEmpPro
				       If cData <> AllTrim((cArquivo)->ANO)+AllTrim((cArquivo)->MES)
						  	@ nLin,00  PSAY (cArquivo)->ANO	
							@ nLin,07  PSAY (cArquivo)->MES				
				  			cData := AllTrim((cArquivo)->ANO)+AllTrim((cArquivo)->MES)
		  				EndIf
						dbSelectArea("SA1")
						dbSetOrder(1)
						dbSeek(xFilial("SA1")+(cArquivo)->VENDEDOR)
		
					    @ nLin,094 PSAY (cArquivo)->QUANTIDADE PICTURE "@E 99,999,999,999.99"
					    @ nLin,113 PSAY (cArquivo)->VALORITM PICTURE "@E 99,999,999,999.99"
					    			
					    nQuebra1V := (cArquivo)->VALORITM 
					    nQuebra1Q := (cArquivo)->QUANTIDADE
					                          
					    nTotQ1V   += nQuebra1V
					    nTotQ1Q   += nQuebra1Q
					    
					    nQuebra2V += nQuebra1V
					    nQuebra2Q += nQuebra1Q
					    
					    nQuebra3V += nQuebra1V
					    nQuebra3Q += nQuebra1Q
					    
					    nTotalV   += nQuebra1V
					    nTotalQ   += nQuebra1Q
					    
					    //Total Empresa Geral
						nEmpTotal += (cArquivo)->VALORITM 
						nEmplQ    += (cArquivo)->QUANTIDADE
						
						//Total Filial Geral
						If !Empty(cAgrFil)
							nFilTotal += (cArquivo)->VALORITM 
							nFillQ    += (cArquivo)->QUANTIDADE
						EndIf 
					    
					    nQuebra1V := 0
					    nQuebra1Q := 0
							
					 	nLin++
						dbSelectArea(cArquivo)
						dbSkip()
					Else
						nLin++
						@ nLin,00 PSAY Replicate("-",132)
						nLin++	
						@ nLin,72 PSAY STR0010 //"TOTAL PRODUTO ..."
					    @ nLin,094 PSAY nTotQ1Q PICTURE "@E 99,999,999,999.99"
					    @ nLin,113 PSAY nTotQ1V PICTURE "@E 99,999,999,999.99"
						nLin++
						@ nLin,00 PSAY Replicate("-",132)
						nLin++           
						
					    // limpa as variaveis
						lRet      := .T.
					    nTotQ1V   := 0
					    nTotQ1Q   := 0
				        
				        // manda o novo produto caso existir
						cProduto  := (cArquivo)->PRODUTO
					EndIf							
				Else			
					nLin++
					@ nLin,00 PSAY Replicate("-",132)
					nLin++	
					@ nLin,72 PSAY STR0010 //"TOTAL PRODUTO ..."
				    @ nLin,094 PSAY nTotQ1Q PICTURE "@E 99,999,999,999.99"
				    @ nLin,113 PSAY nTotQ1V PICTURE "@E 99,999,999,999.99"
					nLin++
	
					@ nLin,00 PSAY Replicate("-",132)
					nLin++					
					@ nLin,72 PSAY STR0013 //"TOTAL REGIAO ..."
				    @ nLin,094 PSAY nQuebra2Q PICTURE "@E 99,999,999,999.99"
				    @ nLin,113 PSAY nQuebra2V PICTURE "@E 99,999,999,999.99"
					nLin++
					@ nLin,00 PSAY Replicate("-",132)
					nLin++ 				
				    
				    // limpa as variaveis
					lRet      := .T.
				    nTotQ1V   := 0
				    nTotQ1Q   := 0
				    nQuebra2V := 0
				    nQuebra2Q := 0
			        
			        // manda o novo REGIAO caso existir
					cRegiao   := (cArquivo)->REGIAO							  			
				EndIf				
			Else		
				nLin++
				@ nLin,00 PSAY Replicate("-",132)
				nLin++	
				@ nLin,72 PSAY STR0010 //"TOTAL PRODUTO ..."
			    @ nLin,094 PSAY nTotQ1Q PICTURE "@E 99,999,999,999.99"
			    @ nLin,113 PSAY nTotQ1V PICTURE "@E 99,999,999,999.99"
				nLin++
	
				@ nLin,00 PSAY Replicate("-",132)
				nLin++					
				@ nLin,72 PSAY STR0013 //"TOTAL REGIAO ..."
			    @ nLin,094 PSAY nQuebra2Q PICTURE "@E 99,999,999,999.99"
			    @ nLin,113 PSAY nQuebra2V PICTURE "@E 99,999,999,999.99"
			 	
				nLin++
				@ nLin,00 PSAY Replicate("_",132)
				nLin++	
				@ nLin,72 PSAY STR0011 //"TOTAL VENDEDOR ..."
			    @ nLin,094 PSAY nQuebra3Q PICTURE "@E 99,999,999,999.99"
			    @ nLin,113 PSAY nQuebra3V PICTURE "@E 99,999,999,999.99"
				nLin++
				@ nLin,00 PSAY Replicate("_",132)
				nLin++
				nLin++
				
				//Total Empresa
			    nEmpVol   += nQuebra3Q 
				nEmpFat   += nQuebra3V		

				//Total Filial
				If !Empty(cAgrFil)
					nFilVol   += nQuebra3Q
					nFilFat   += nQuebra3V
				EndIf
				       
				// limpa as variaveis
				lRet      := .T.
				nTotQ1V   := 0
				nTotQ1Q   := 0
				nQuebra2V := 0
				nQuebra2Q := 0	 
				nQuebra3V := 0
				nQuebra3Q := 0
										
				If cConsEmp == 2 // SIM 

					If Empty(cAgrFil)
						cAgrFil := Right((cArquivo)->FILIAL,2)
					EndIf
					If !Empty(cAgrFil)
						If (cArquivo)->(Eof()) .Or. ((cAgrEmp+cAgrFil) <> (cArquivo)->FILIAL .And. (!Empty(nFilVol) .Or. !Empty(nFilFat)))
							@ nLin,004 PSay STR0025 + cAgrFil 
							@ nLin,094 PSay Transform(nFilVol,"@E 99,999,999,999.99")
							@ nLin,113 PSay Transform(nFilFat,"@E 99,999,999,999.99")				
							nLin++
							nLin++
							nFilVol 	:= 0
							nFilFat 	:= 0
							nFilTotal	:= 0
							nFillQ 		:= 0
						EndIf
					EndIf
						
					If (!Empty(nEmpVol) .Or. !Empty(nEmpFat))
						If (cArquivo)->(Eof()) .Or. (cAgrEmp <> Left((cArquivo)->FILIAL,2)) 
							@ nLin,000 PSay STR0026 + cAgrEmp
							@ nLin,094 PSay Transform(nEmpVol,"@E 99,999,999,999.99")
							@ nLin,113 PSay Transform(nEmpFat,"@E 99,999,999,999.99")
							nLin++
							nEmpVol 	:= 0
							nEmpFat 	:= 0
							nEmpTotal	:= 0
							nEmplQ		:= 0
						EndIf
					EndIf	
		  
					If !Empty(cAgrEmp)    	
				 		If (cArquivo)->(!Eof()) .And. (cAgrEmp <> Left((cArquivo)->FILIAL,2))
							nLin := Cabec(,STR0002,"","SM4C070")//"ANO   MES  VENDEDOR              PRODUTO                                   REGIAO                        QUANTIDADE    FATURAMENTO"
					 	 	nLin++
				 	 	Endif
				 	EndIf		           
				
					If cAgrEmp <> Left((cArquivo)->FILIAL,2)
						cAgrEmp 	:= Left((cArquivo)->FILIAL,2)
						cEmpAnt 	:= cAgrEmp //Altera empresa corrente 
			 			cAliasEsp	:= GetAliasEsp() //Variável Pública que conterá todas as tabelas específicas do First
						nEmpVol 	:= 0
						nEmpFat  	:= 0
						cAgrFil	  	:= ""
		
						@ nLin,000 PSay STR0027 + cAgrEmp + "-" + Posicione("XX1", 1, Left((cArquivo)->FILIAL,2), "XX1_DESC")
						nLin++
					EndIf
					
					If !Empty(Right((cArquivo)->FILIAL,2))
						If cAgrEmp+cAgrFil <> (cArquivo)->FILIAL
							cAgrFil := Right((cArquivo)->FILIAL,2)
							cFilAnt := cEmpAnt+cAgrFil //Altera filial corrente 
							nFilVol := 0
							nFilFat := 0
							DbSelectArea("XX2")
							DbSetOrder(1)
							
							If DbSeek((cArquivo)->FILIAL)
								@ nLin,004 PSay STR0028 + cAgrFil + "-" + XX2_DSCFIL
							EndIf
							nLin++
						EndIf
						DbSelectArea("SD2")
					EndIf
				EndIf					
   		   		nLin++
   		   		// primeira quebra - por vendedor
				SA1->(dbSeek(xFilial("SA1")+(cArquivo)->VENDEDOR))
			  	@ nLin,00  PSAY (cArquivo)->ANO	
				@ nLin,07  PSAY (cArquivo)->MES				
				@ nLin,11  PSAY Substr(SA1->A1_NOME,1,20)
				cVendedor := (cArquivo)->VENDEDOR		
			EndIf
		EndDo 
	         
		If nLin > 50
			nLin := Cabec(,STR0003,"","SM4C070")//"ANO   MES  VENDEDOR              REGIAO             PRODUTO                                              QUANTIDADE    FATURAMENTO"
			nLin++
	    EndIf	          
	     
		nLin++
		@ nLin,00 PSAY Replicate("-",132)
		nLin++	
		@ nLin,72 PSAY STR0010 //"TOTAL PRODUTO ..." 
	    @ nLin,094 PSAY nTotQ1Q PICTURE "@E 99,999,999,999.99"
	    @ nLin,113 PSAY nTotQ1V PICTURE "@E 99,999,999,999.99"
		nLin++
	
		@ nLin,00 PSAY Replicate("-",132)
		nLin++					
		@ nLin,72 PSAY STR0013 //"TOTAL REGIAO ..." 
	    @ nLin,094 PSAY nQuebra2Q PICTURE "@E 99,999,999,999.99"
	    @ nLin,113 PSAY nQuebra2V PICTURE "@E 99,999,999,999.99"
		
		nLin++
		@ nLin,00 PSAY Replicate("_",132)
		nLin++	
		@ nLin,72 PSAY STR0011 //"TOTAL VENDEDOR (ULTIMO) ..."
	    @ nLin,094 PSAY nQuebra3Q PICTURE "@E 99,999,999,999.99"
	    @ nLin,113 PSAY nQuebra3V PICTURE "@E 99,999,999,999.99"
		nLin++
		@ nLin,00 PSAY Replicate("_",132)
		nLin++		
		If cConsEmp == 2 // SIM
			If !Empty(cAgrFil)
				If (cArquivo)->(Eof()) .Or. ((cAgrEmp+cAgrFil) <> (cArquivo)->FILIAL .And. (!Empty(nFillQ) .Or. !Empty(nFilTotal)))
					@ nLin,004 PSay STR0025 + cAgrFil 
					@ nLin,094 PSay Transform(nFillQ,"@E 99,999,999,999.99")
					@ nLin,113 PSay Transform(nFilTotal,"@E 99,999,999,999.99")				
					nLin++
					nLin++
					nFillQ    := 0
				    nFilTotal := 0
				EndIf
			EndIf
				
			If (!Empty(nEmplQ) .Or. !Empty(nEmpTotal))
				If (cArquivo)->(Eof()) .Or. (cAgrEmp <> Left((cArquivo)->FILIAL,2)) 
					@ nLin,000 PSay STR0026 + cAgrEmp
					@ nLin,094 PSay Transform(nEmplQ,"@E 99,999,999,999.99")
					@ nLin,113 PSay Transform(nEmpTotal,"@E 99,999,999,999.99")
					nLin++
					nEmplQ    := 0
					nEmpTotal := 0
				EndIf
			EndIf	
		EndIf 
		nLin++
		@ nLin,00 PSAY Replicate("-",132)
		nLin++	
		@ nLin,72 PSAY STR0016 //"TOTAL GERAL ..."
	    @ nLin,094 PSAY nTotalQ PICTURE "@E 99,999,999,999.99"
	    @ nLin,113 PSAY nTotalV PICTURE "@E 99,999,999,999.99"
		nLin++
		@ nLin,00 PSAY Replicate("-",132)
		nLin++
			
		Roda()
	
	EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ IMPRESSAO - OPCAO 3    (PRODUTO+VENDEDOR+REGIAO+DESCRICAO) ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ElseIf nValidQuebra == 3 .And. lSetPrint

	If (cArquivo)->(!Eof())
		nLin := Cabec(,STR0004,"","SM4C070") // "ANO   MES  PRODUTO                                   VENDEDOR              REGIAO                        QUANTIDADE    FATURAMENTO"
		nLin++
		
		If cConsEmp == 2 // SIM
			If cAgrEmp <> Left((cArquivo)->FILIAL,2)
				cAgrEmp 	:= Left((cArquivo)->FILIAL,2)
				cEmpAnt 	:= cAgrEmp //Altera empresa corrente 
		 		cAliasEsp	:= GetAliasEsp() //Variável Pública que conterá todas as tabelas específicas do First
				nEmpVol 	:= 0
				nEmpFat  	:= 0
				cAgrFil	  	:= "  "
			
				@ nLin,000 PSay STR0027 + cAgrEmp + "-" + Posicione("XX1", 1, Left((cArquivo)->FILIAL,2), "XX1_DESC")
				nLin++
			EndIf
			If !Empty(Right((cArquivo)->FILIAL,2))
				If cAgrEmp+cAgrFil <> (cArquivo)->FILIAL
					cAgrFil := Right((cArquivo)->FILIAL,2)
					cFilAnt := cEmpAnt+cAgrFil //Altera filial corrente 
					nFilVol := 0
					nFilFat := 0
					DbSelectArea("XX2")
					DbSetOrder(1)
					
					If DbSeek((cArquivo)->FILIAL)
						@ nLin,004 PSay STR0028 + cAgrFil + "-" + XX2_DSCFIL
					EndIf
					nLin++
				EndIf
				DbSelectArea("SD2")
			EndIf
		EndIf  

		// primeira quebra - por produto
	  	@ nLin,00  PSAY (cArquivo)->ANO	
		@ nLin,07  PSAY (cArquivo)->MES	        
 		@ nLin,11  PSAY Substr((cArquivo)->D2_DESCRI,1,40) 
 		
 		If Len(Alltrim(Substr((cArquivo)->D2_DESCRI,41,40))) > 0
 			nLin ++
			@ nLin,11  PSAY Substr((cArquivo)->D2_DESCRI,41,40) 			 			
		Endif
		
 		If Len(Alltrim(Substr((cArquivo)->D2_DESCRI,81,20))) > 0
 			nLin ++
			@ nLin,11  PSAY Substr((cArquivo)->D2_DESCRI,81,20) 			 			
		Endif

		cProduto    := (cArquivo)->PRODUTO		
		cData		:= AllTrim((cArquivo)->ANO)+AllTrim((cArquivo)->MES)
				
		While (cArquivo)->(!Eof())
		 	IncRegua()                                 		 			                                                                     				 	 	
		 				                        
			If nLin > 60
				nLin := Cabec(,STR0004,"","SM4C070")//"ANO   MES  PRODUTO                                   VENDEDOR              REGIAO                        QUANTIDADE    FATURAMENTO"
				nLin++
		    EndIf	 				
	
		 	If &cEmpPro 
	 	       If cData <> AllTrim((cArquivo)->ANO)+AllTrim((cArquivo)->MES)
				  	@ nLin,00  PSAY (cArquivo)->ANO	
					@ nLin,07  PSAY (cArquivo)->MES				
		  			cData := AllTrim((cArquivo)->ANO)+AllTrim((cArquivo)->MES)
	  			EndIf
		 		                                            	        	        
		        If lRet // exibe apenas uma vez o vendedor
					SA1->(dbSeek(xFilial("SA1")+(cArquivo)->VENDEDOR))
					@ nLin,53  PSAY Substr(SA1->A1_NOME,1,20)
					cVendedor := (cArquivo)->VENDEDOR
				EndIf
			        
				If &cEmpVen
			        If lRet // exibe apenas uma vez a regiao
				        SA9->(dbSeek(xFilial("SA9")+(cArquivo)->REGIAO))
				 		@ nLin,75  PSAY Alltrim(Substr((cArquivo)->REGIAO,1,6))
				 		@ nLin,82  PSAY Substr((cArquivo)->DESCRICAO,1,10)
				   		cRegiao   := (cArquivo)->REGIAO
						lRet	  := .F.					
					EndIf
							
					If &cEmpReg 
						dbSelectArea("SA1")
						dbSetOrder(1)
						dbSeek(xFilial("SA1")+(cArquivo)->VENDEDOR)
		
					    
					    
					    @ nLin,094 PSAY (cArquivo)->QUANTIDADE PICTURE "@E 99,999,999,999.99"
					    @ nLin,113 PSAY (cArquivo)->VALORITM PICTURE "@E 99,999,999,999.99"
					    			
					    nQuebra1V := (cArquivo)->VALORITM 
					    nQuebra1Q := (cArquivo)->QUANTIDADE
					                          
					    nTotQ1V   += nQuebra1V
					    nTotQ1Q   += nQuebra1Q
					    
					    nQuebra2V += nQuebra1V
					    nQuebra2Q += nQuebra1Q
					    
					    nQuebra3V += nQuebra1V
					    nQuebra3Q += nQuebra1Q
					    
					    nTotalV   += nQuebra1V
					    nTotalQ   += nQuebra1Q
					    
					    //Total Empresa
						nEmpTotal += (cArquivo)->VALORITM
						nEmplQ    += (cArquivo)->QUANTIDADE
						
						//Total Filial
						If !Empty(cAgrFil)
							nFilTotal += (cArquivo)->VALORITM
							nFillQ    += (cArquivo)->QUANTIDADE
						EndIf 
					    
					    nQuebra1V := 0
					    nQuebra1Q := 0
							
					 	nLin++
						dbSelectArea(cArquivo)
						dbSkip()
					Else
						nLin++
						@ nLin,00 PSAY Replicate("-",132)
						nLin++	
						@ nLin,72 PSAY STR0013 //"TOTAL REGIAO ..."
					    @ nLin,094 PSAY nTotQ1Q PICTURE "@E 99,999,999,999.99"
					    @ nLin,113 PSAY nTotQ1V PICTURE "@E 99,999,999,999.99"
						nLin++
						@ nLin,00 PSAY Replicate("-",132)
						nLin++           
						
					    // limpa as variaveis
						lRet      := .T.
					    nTotQ1V   := 0
					    nTotQ1Q   := 0
				        
				        // manda o novo REGIAO caso existir
						cRegiao   := (cArquivo)->REGIAO				
					EndIf							
				Else			
					nLin++
					@ nLin,00 PSAY Replicate("-",132)
					nLin++	
					@ nLin,72 PSAY STR0013 //"TOTAL REGIAO ..."
				    @ nLin,094 PSAY nTotQ1Q PICTURE "@E 99,999,999,999.99"
				    @ nLin,113 PSAY nTotQ1V PICTURE "@E 99,999,999,999.99"
					nLin++
	
					@ nLin,00 PSAY Replicate("-",132)
					nLin++					
					@ nLin,72 PSAY STR0011 //"TOTAL VENDEDOR ..."
				    @ nLin,094 PSAY nQuebra2Q PICTURE "@E 99,999,999,999.99"
				    @ nLin,113 PSAY nQuebra2V PICTURE "@E 99,999,999,999.99"
					nLin++
					@ nLin,00 PSAY Replicate("-",132)
					nLin++ 				
				    
				    // limpa as variaveis
					lRet      := .T.
				    nTotQ1V   := 0
				    nTotQ1Q   := 0
				    nQuebra2V := 0
				    nQuebra2Q := 0
			        
			        // manda o novo vendedor caso existir
					cVendedor := (cArquivo)->VENDEDOR			  			
				EndIf				
			Else		
				nLin++
				@ nLin,00 PSAY Replicate("-",132)
				nLin++	
				@ nLin,72 PSAY STR0013 //"TOTAL REGIAO ..."
			    @ nLin,094 PSAY nTotQ1Q PICTURE "@E 99,999,999,999.99"
			    @ nLin,113 PSAY nTotQ1V PICTURE "@E 99,999,999,999.99"
				nLin++
	
				@ nLin,00 PSAY Replicate("-",132)
				nLin++					
				@ nLin,72 PSAY STR0011 //"TOTAL VENDEDOR ..." 
			    @ nLin,094 PSAY nQuebra2Q PICTURE "@E 99,999,999,999.99"
			    @ nLin,113 PSAY nQuebra2V PICTURE "@E 99,999,999,999.99"
				
				nLin++
				@ nLin,00 PSAY Replicate("_",132)
				nLin++	
				@ nLin,72 PSAY STR0010 //"TOTAL PRODUTO ..."
			    @ nLin,094 PSAY nQuebra3Q PICTURE "@E 99,999,999,999.99"
			    @ nLin,113 PSAY nQuebra3V PICTURE "@E 99,999,999,999.99"
			
				nLin++
				@ nLin,00 PSAY Replicate("_",132)
				nLin++
				nLin++
				
				//Total Empresa
			    nEmpVol   += nQuebra3Q 
				nEmpFat   += nQuebra3V		

				//Total Filial
				If !Empty(cAgrFil)
					nFilVol   += nQuebra3Q
					nFilFat   += nQuebra3V
				EndIf
				       
				// limpa as variaveis
				lRet      := .T.
				nTotQ1V   := 0
				nTotQ1Q   := 0
				nQuebra2V := 0
				nQuebra2Q := 0	 
				nQuebra3V := 0
				nQuebra3Q := 0 
				
							
				If cConsEmp == 2 // SIM 

					If Empty(cAgrFil)
						cAgrFil := Right((cArquivo)->FILIAL,2)
					EndIf
					If !Empty(cAgrFil)
						If (cArquivo)->(Eof()) .Or. ((cAgrEmp+cAgrFil) <> (cArquivo)->FILIAL .And. (!Empty(nFilVol) .Or. !Empty(nFilFat)))
							@ nLin,004 PSay STR0025 + cAgrFil 
							@ nLin,094 PSay Transform(nFilVol,"@E 99,999,999,999.99")
							@ nLin,113 PSay Transform(nFilFat,"@E 99,999,999,999.99")				
							nLin++
							nLin++
							nFilVol 	:= 0
							nFilFat 	:= 0
							nFilTotal	:= 0
							nFillQ 		:= 0
						EndIf
					EndIf
						
					If (!Empty(nEmpVol) .Or. !Empty(nEmpFat))
						If (cArquivo)->(Eof()) .Or. (cAgrEmp <> Left((cArquivo)->FILIAL,2)) 
							@ nLin,000 PSay STR0026 + cAgrEmp
							@ nLin,094 PSay Transform(nEmpVol,"@E 99,999,999,999.99")
							@ nLin,113 PSay Transform(nEmpFat,"@E 99,999,999,999.99")
							nLin++
							nEmpVol 	:= 0
							nEmpFat 	:= 0
							nEmpTotal	:= 0
							nEmplQ		:= 0
						EndIf
					EndIf	
		  
					If !Empty(cAgrEmp)    	
				 		If (cArquivo)->(!Eof()) .And. (cAgrEmp <> Left((cArquivo)->FILIAL,2))
							nLin := Cabec(,STR0002,"","SM4C070")//"ANO   MES  VENDEDOR              PRODUTO                                   REGIAO                        QUANTIDADE    FATURAMENTO"
					 	 	nLin++
				 	 	Endif
				 	EndIf		           
				
					If cAgrEmp <> Left((cArquivo)->FILIAL,2)
						cAgrEmp 	:= Left((cArquivo)->FILIAL,2)
						cEmpAnt 	:= cAgrEmp //Altera empresa corrente 
			 			cAliasEsp	:= GetAliasEsp() //Variável Pública que conterá todas as tabelas específicas do First
						nEmpVol 	:= 0
						nEmpFat  	:= 0
						cAgrFil	  	:= ""
		
						@ nLin,000 PSay STR0027 + cAgrEmp + "-" + Posicione("XX1", 1, Left((cArquivo)->FILIAL,2), "XX1_DESC")
						nLin++
					EndIf
					
					If !Empty(Right((cArquivo)->FILIAL,2))
						If cAgrEmp+cAgrFil <> (cArquivo)->FILIAL
							cAgrFil := Right((cArquivo)->FILIAL,2)
							cFilAnt := cEmpAnt+cAgrFil //Altera filial corrente 
							nFilVol := 0
							nFilFat := 0
							DbSelectArea("XX2")
							DbSetOrder(1)
							
							If DbSeek((cArquivo)->FILIAL)
								@ nLin,004 PSay STR0028 + cAgrFil + "-" + XX2_DSCFIL
							EndIf
							nLin++
						EndIf
						DbSelectArea("SD2")
					EndIf
				EndIf
				// exibe o novo produto caso existir
				nLin++				
			  	@ nLin,00  PSAY (cArquivo)->ANO	
				@ nLin,07  PSAY (cArquivo)->MES	        
				
		 		@ nLin,11  PSAY Substr((cArquivo)->D2_DESCRI,1,40) 
		 		
		 		If Len(Alltrim(Substr((cArquivo)->D2_DESCRI,41,40))) > 0
		 			nLin ++
					@ nLin,11  PSAY Substr((cArquivo)->D2_DESCRI,41,40) 			 			
				Endif
				
		 		If Len(Alltrim(Substr((cArquivo)->D2_DESCRI,81,20))) > 0
		 			nLin ++
					@ nLin,11  PSAY Substr((cArquivo)->D2_DESCRI,81,20) 			 			
				Endif
		
				cProduto    := (cArquivo)->PRODUTO						
			EndIf
					
		EndDo 
	         
		If nLin > 50
			nLin := Cabec(,STR0004,"","SM4C070")//"ANO   MES  PRODUTO                                   VENDEDOR              REGIAO                        QUANTIDADE    FATURAMENTO"
			nLin++
	    EndIf     
	     
		nLin++
		@ nLin,00 PSAY Replicate("-",132)
		nLin++	
		@ nLin,72 PSAY STR0013 //"TOTAL REGIAO ..."
	    @ nLin,094 PSAY nTotQ1Q PICTURE "@E 99,999,999,999.99"
	    @ nLin,113 PSAY nTotQ1V PICTURE "@E 99,999,999,999.99"
		nLin++
	
		@ nLin,00 PSAY Replicate("-",132)
		nLin++					
		@ nLin,72 PSAY STR0011 //"TOTAL VENDEDOR ..." 
	    @ nLin,094 PSAY nQuebra2Q PICTURE "@E 99,999,999,999.99"
	    @ nLin,113 PSAY nQuebra2V PICTURE "@E 99,999,999,999.99"
		nLin++
		@ nLin,00 PSAY Replicate("_",132)
		nLin++	
		@ nLin,72 PSAY STR0010 //"TOTAL PRODUTO (ULTIMO) ..." 
	    @ nLin,094 PSAY nQuebra3Q PICTURE "@E 99,999,999,999.99"
	    @ nLin,113 PSAY nQuebra3V PICTURE "@E 99,999,999,999.99"
		nLin++
		@ nLin,00 PSAY Replicate("_",132)
		nLin++ 
	
		If cConsEmp == 2 // SIM
			If !Empty(cAgrFil)
				If (cArquivo)->(Eof()) .Or. ((cAgrEmp+cAgrFil) <> (cArquivo)->FILIAL .And. (!Empty(nFillQ) .Or. !Empty(nFilTotal)))
					@ nLin,004 PSay STR0025 + cAgrFil 
					@ nLin,094 PSay Transform(nFillQ,"@E 99,999,999,999.99")
					@ nLin,113 PSay Transform(nFilTotal,"@E 99,999,999,999.99")				
					nLin++
					nLin++
					nFillQ    := 0
				    nFilTotal := 0
				EndIf
			EndIf
				
			If (!Empty(nEmplQ) .Or. !Empty(nEmpTotal))
				If (cArquivo)->(Eof()) .Or. (cAgrEmp <> Left((cArquivo)->FILIAL,2)) 
					@ nLin,000 PSay STR0026 + cAgrEmp
					@ nLin,094 PSay Transform(nEmplQ,"@E 99,999,999,999.99")
					@ nLin,113 PSay Transform(nEmpTotal,"@E 99,999,999,999.99")
					nLin++
					nEmplQ    := 0
					nEmpTotal := 0
				EndIf
			EndIf	
		EndIf 		
		nLin++
		@ nLin,00 PSAY Replicate("-",132)
		nLin++	
		@ nLin,72 PSAY STR0016 //"TOTAL GERAL ..."
	    @ nLin,094 PSAY nTotalQ PICTURE "@E 99,999,999,999.99"
	    @ nLin,113 PSAY nTotalV PICTURE "@E 99,999,999,999.99"
		nLin++
		@ nLin,00 PSAY Replicate("-",132)
		nLin++
			
		Roda()
	
	EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ IMPRESSAO - OPCAO 4    (PRODUTO+REGIAO+DESCRICAO+VENDEDOR) ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ElseIf nValidQuebra == 4 .And. lSetPrint

	If (cArquivo)->(!Eof())
		nLin := Cabec(,STR0005,"","SM4C070") // "ANO   MES  PRODUTO                                   REGIAO             VENDEDOR                         QUANTIDADE    FATURAMENTO"
		nLin++ 
		
		If cConsEmp == 2 // SIM
			If cAgrEmp <> Left((cArquivo)->FILIAL,2)
				cAgrEmp 	:= Left((cArquivo)->FILIAL,2)
				cEmpAnt 	:= cAgrEmp //Altera empresa corrente 
		 		cAliasEsp	:= GetAliasEsp() //Variável Pública que conterá todas as tabelas específicas do First
				nEmpVol 	:= 0
				nEmpFat  	:= 0
				cAgrFil	  	:= "  "
			
				@ nLin,000 PSay STR0027 + cAgrEmp + "-" + Posicione("XX1", 1, Left((cArquivo)->FILIAL,2), "XX1_DESC")
				nLin++
			EndIf
			If !Empty(Right((cArquivo)->FILIAL,2))
				If cAgrEmp+cAgrFil <> (cArquivo)->FILIAL
					cAgrFil := Right((cArquivo)->FILIAL,2)
					cFilAnt := cEmpAnt+cAgrFil //Altera filial corrente 
					nFilVol := 0
					nFilFat := 0
					DbSelectArea("XX2")
					DbSetOrder(1)
					
					If DbSeek((cArquivo)->FILIAL)
						@ nLin,004 PSay STR0028 + cAgrFil + "-" + XX2_DSCFIL
					EndIf
					nLin++
				EndIf
				DbSelectArea("SD2")
			EndIf
		EndIf  
		// primeira quebra - por produto
        
	  	@ nLin,00  PSAY (cArquivo)->ANO	
		@ nLin,07  PSAY (cArquivo)->MES	        
		
 		@ nLin,11  PSAY Substr((cArquivo)->D2_DESCRI,1,40) 
 		
 		If Len(Alltrim(Substr((cArquivo)->D2_DESCRI,41,40))) > 0
 			nLin ++
			@ nLin,11  PSAY Substr((cArquivo)->D2_DESCRI,41,40) 			 			
		Endif
		
 		If Len(Alltrim(Substr((cArquivo)->D2_DESCRI,81,20))) > 0
 			nLin ++
			@ nLin,11  PSAY Substr((cArquivo)->D2_DESCRI,81,20) 			 			
		Endif

		cProduto    := (cArquivo)->PRODUTO		
		cData		:= AllTrim((cArquivo)->ANO)+AllTrim((cArquivo)->MES)		
		
		While (cArquivo)->(!Eof())
		 	IncRegua()                                 		 			                                                                     				 	 	
		 				                        
			If nLin > 60
				nLin := Cabec(,STR0005,"","SM4C070")//"ANO   MES  PRODUTO                                   REGIAO             VENDEDOR                         QUANTIDADE    FATURAMENTO"
				nLin++
		    EndIf	 				
 
		 	If &cEmpPro 

				If cData <> AllTrim((cArquivo)->ANO)+AllTrim((cArquivo)->MES)
					  @ nLin,00  PSAY (cArquivo)->ANO	
					  @ nLin,07  PSAY (cArquivo)->MES				
					  cData := AllTrim((cArquivo)->ANO)+AllTrim((cArquivo)->MES)
				EndIf
		        If lRet // exibe apenas uma vez a regiao
			        SA9->(dbSeek(xFilial("SA9")+(cArquivo)->REGIAO))
					@ nLin,53  PSAY Alltrim(Substr((cArquivo)->REGIAO,1,6)) + "/" + Substr((cArquivo)->DESCRICAO,1,10)			 		
			   		cRegiao   := (cArquivo)->REGIAO				   				        
				EndIf
			        
				If &cEmpReg 
			        If lRet // exibe apenas uma vez o vendedor
						SA1->(dbSeek(xFilial("SA1")+(cArquivo)->VENDEDOR))
						@ nLin,72  PSAY Substr(SA1->A1_NOME,1,20)
						cVendedor := (cArquivo)->VENDEDOR
						lRet	  := .F.					
					EndIf
							
					If &cEmpVen
						dbSelectArea("SA1")
						dbSetOrder(1)
						dbSeek(xFilial("SA1")+(cArquivo)->VENDEDOR)
		
					    @ nLin,094 PSAY (cArquivo)->QUANTIDADE PICTURE "@E 99,999,999,999.99"
					    @ nLin,113 PSAY (cArquivo)->VALORITM PICTURE "@E 99,999,999,999.99"
					    			
					    nQuebra1V := (cArquivo)->VALORITM 
					    nQuebra1Q := (cArquivo)->QUANTIDADE
					                          
					    nTotQ1V   += nQuebra1V
					    nTotQ1Q   += nQuebra1Q
					    
					    nQuebra2V += nQuebra1V
					    nQuebra2Q += nQuebra1Q
					    
					    nQuebra3V += nQuebra1V
					    nQuebra3Q += nQuebra1Q
					    
					    nTotalV   += nQuebra1V
					    nTotalQ   += nQuebra1Q
					    
					    //Total Empresa Geral
						nEmpTotal += (cArquivo)->VALORITM 
						nEmplQ    += (cArquivo)->QUANTIDADE
						
						//Total Filial Geral
						If !Empty(cAgrFil)
							nFilTotal += (cArquivo)->VALORITM 
							nFillQ    +=  (cArquivo)->QUANTIDADE
						EndIf 
					    
					    nQuebra1V := 0
					    nQuebra1Q := 0
							
					 	nLin++
						dbSelectArea(cArquivo)
						dbSkip()
					Else
						nLin++
						@ nLin,00 PSAY Replicate("-",132)
						nLin++	
						@ nLin,72 PSAY STR0011 //"TOTAL VENDEDOR ..."
					    @ nLin,094 PSAY nTotQ1Q PICTURE "@E 99,999,999,999.99"
					    @ nLin,113 PSAY nTotQ1V PICTURE "@E 99,999,999,999.99"
						nLin++
						@ nLin,00 PSAY Replicate("-",132)
						nLin++           
						
					    // limpa as variaveis
						lRet      := .T.
					    nTotQ1V   := 0
					    nTotQ1Q   := 0
				        
				        // manda o novo vendedor caso existir
						cVendedor := (cArquivo)->VENDEDOR				
					EndIf							
				Else			
					nLin++
					@ nLin,00 PSAY Replicate("-",132)
					nLin++	
					@ nLin,72 PSAY STR0011 //"TOTAL VENDEDOR ..."
				    @ nLin,094 PSAY nTotQ1Q PICTURE "@E 99,999,999,999.99"
				    @ nLin,113 PSAY nTotQ1V PICTURE "@E 99,999,999,999.99"
					nLin++
	
					@ nLin,00 PSAY Replicate("-",132)
					nLin++					
					@ nLin,72 PSAY STR0013 //"TOTAL REGIAO ..."
				    @ nLin,094 PSAY nQuebra2Q PICTURE "@E 99,999,999,999.99"
				    @ nLin,113 PSAY nQuebra2Q PICTURE "@E 99,999,999,999.99"
					nLin++
					@ nLin,00 PSAY Replicate("-",132)
					nLin++ 				
				    
				    // limpa as variaveis
					lRet      := .T.
				    nTotQ1V   := 0
				    nTotQ1Q   := 0
				    nQuebra2V := 0
				    nQuebra2Q := 0
			        
			        // manda o novo REGIAO caso existir
					cRegiao := (cArquivo)->REGIAO			  			
				EndIf				
			Else		
				nLin++
				@ nLin,00 PSAY Replicate("-",132)
				nLin++	
				@ nLin,72 PSAY STR0011 //"TOTAL VENDEDOR ..." 
			    @ nLin,094 PSAY nTotQ1Q PICTURE "@E 99,999,999,999.99"
			    @ nLin,113 PSAY nTotQ1V PICTURE "@E 99,999,999,999.99"
				nLin++
	
				@ nLin,00 PSAY Replicate("-",132)
				nLin++					
				@ nLin,72 PSAY STR0013 //"TOTAL REGIAO ..."  
			    @ nLin,094 PSAY nQuebra2Q PICTURE "@E 99,999,999,999.99"
			    @ nLin,113 PSAY nQuebra2V PICTURE "@E 99,999,999,999.99"
				nLin++
				@ nLin,00 PSAY Replicate("_",132)

				nLin++	
				@ nLin,72 PSAY STR0010 //"TOTAL PRODUTO ..."
			    @ nLin,094 PSAY nQuebra3Q PICTURE "@E 99,999,999,999.99"
			    @ nLin,113 PSAY nQuebra3V PICTURE "@E 99,999,999,999.99"
				nLin++
				@ nLin,00 PSAY Replicate("_",132)
				nLin++
				nLin++
				
				//Total Empresa
			    nEmpVol   += nQuebra3Q 
				nEmpFat   += nQuebra3V		

				//Total Filial
				If !Empty(cAgrFil)
					nFilVol   += nQuebra3Q
					nFilFat   += nQuebra3V
				EndIf
				       
				// limpa as variaveis
				lRet      := .T.
				nTotQ1V   := 0
				nTotQ1Q   := 0
				nQuebra2V := 0
				nQuebra2Q := 0	 
				nQuebra3V := 0
				nQuebra3Q := 0
				
								
				If cConsEmp == 2 // SIM 

					If Empty(cAgrFil)
						cAgrFil := Right((cArquivo)->FILIAL,2)
					EndIf
					If !Empty(cAgrFil)
						If (cArquivo)->(Eof()) .Or. ((cAgrEmp+cAgrFil) <> (cArquivo)->FILIAL .And. (!Empty(nFilVol) .Or. !Empty(nFilFat)))
							@ nLin,004 PSay STR0025 + cAgrFil 
							@ nLin,094 PSay Transform(nFilVol,"@E 99,999,999,999.99")
							@ nLin,113 PSay Transform(nFilFat,"@E 99,999,999,999.99")				
							nLin++
							nLin++
							nFilVol 	:= 0
							nFilFat 	:= 0
							nFilTotal	:= 0
							nFillQ 		:= 0
						EndIf
					EndIf
						
					If (!Empty(nEmpVol) .Or. !Empty(nEmpFat))
						If (cArquivo)->(Eof()) .Or. (cAgrEmp <> Left((cArquivo)->FILIAL,2)) 
							@ nLin,000 PSay STR0026 + cAgrEmp
							@ nLin,094 PSay Transform(nEmpVol,"@E 99,999,999,999.99")
							@ nLin,113 PSay Transform(nEmpFat,"@E 99,999,999,999.99")
							nLin++
							nEmpVol 	:= 0
							nEmpFat 	:= 0
							nEmpTotal	:= 0
							nEmplQ		:= 0
						EndIf
					EndIf	
		  
					If !Empty(cAgrEmp)    	
				 		If (cArquivo)->(!Eof()) .And. (cAgrEmp <> Left((cArquivo)->FILIAL,2))
							nLin := Cabec(,STR0002,"","SM4C070")//"ANO   MES  VENDEDOR              PRODUTO                                   REGIAO                        QUANTIDADE    FATURAMENTO"
					 	 	nLin++
				 	 	Endif
				 	EndIf		           
				
					If cAgrEmp <> Left((cArquivo)->FILIAL,2)
						cAgrEmp 	:= Left((cArquivo)->FILIAL,2)
						cEmpAnt 	:= cAgrEmp //Altera empresa corrente 
			 			cAliasEsp	:= GetAliasEsp() //Variável Pública que conterá todas as tabelas específicas do First
						nEmpVol 	:= 0
						nEmpFat  	:= 0
						cAgrFil	  	:= ""
		
						@ nLin,000 PSay STR0027 + cAgrEmp + "-" + Posicione("XX1", 1, Left((cArquivo)->FILIAL,2), "XX1_DESC")
						nLin++
					EndIf
					
					If !Empty(Right((cArquivo)->FILIAL,2))
						If cAgrEmp+cAgrFil <> (cArquivo)->FILIAL
							cAgrFil := Right((cArquivo)->FILIAL,2)
							cFilAnt := cEmpAnt+cAgrFil //Altera filial corrente 
							nFilVol := 0
							nFilFat := 0
							DbSelectArea("XX2")
							DbSetOrder(1)
							
							If DbSeek((cArquivo)->FILIAL)
								@ nLin,004 PSay STR0028 + cAgrFil + "-" + XX2_DSCFIL
							EndIf
							nLin++
						EndIf
						DbSelectArea("SD2")
					EndIf
				EndIf
				// exibe o novo produto caso existir
				nLin++				
		        SB1->(dbSeek(xFilial("SB1")+(cArquivo)->PRODUTO))
			  	@ nLin,00  PSAY (cArquivo)->ANO	
				@ nLin,07  PSAY (cArquivo)->MES	        
		 		@ nLin,11  PSAY Substr(SB1->B1_DESCRI,1,28)
				cProduto    := (cArquivo)->PRODUTO						
			EndIf
					
		EndDo 
	         
		If nLin > 50
			nLin := Cabec(,STR0005,"","SM4C070") // "ANO   MES  PRODUTO                                   REGIAO             VENDEDOR                         QUANTIDADE    FATURAMENTO"
			nLin++
	    EndIf     
	     
		nLin++
		@ nLin,00 PSAY Replicate("-",132)
		nLin++	
		@ nLin,72 PSAY STR0011 //"TOTAL VENDEDOR ..." 
	    @ nLin,094 PSAY nTotQ1Q PICTURE "@E 99,999,999,999.99"
	    @ nLin,113 PSAY nTotQ1V PICTURE "@E 99,999,999,999.99"
		nLin++
	
		@ nLin,00 PSAY Replicate("-",132)
		nLin++					
		@ nLin,72 PSAY STR0013 //"TOTAL REGIAO ..." 
	    @ nLin,094 PSAY nQuebra2Q PICTURE "@E 99,999,999,999.99"
	    @ nLin,113 PSAY nQuebra2V PICTURE "@E 99,999,999,999.99"
		nLin++

		@ nLin,00 PSAY Replicate("_",132)
		nLin++	
		@ nLin,72 PSAY STR0010 //"TOTAL PRODUTO (ULTIMO) ..." 
	    @ nLin,094 PSAY nQuebra3Q PICTURE "@E 99,999,999,999.99"
	    @ nLin,113 PSAY nQuebra3V PICTURE "@E 99,999,999,999.99"
		nLin++
		@ nLin,00 PSAY Replicate("_",132)
		nLin++
		
		If cConsEmp == 2 // SIM
			If !Empty(cAgrFil)
				If (cArquivo)->(Eof()) .Or. ((cAgrEmp+cAgrFil) <> (cArquivo)->FILIAL .And. (!Empty(nFillQ) .Or. !Empty(nFilTotal)))
					@ nLin,004 PSay STR0025 + cAgrFil 
					@ nLin,094 PSay Transform(nFillQ,"@E 99,999,999,999.99")
					@ nLin,113 PSay Transform(nFilTotal,"@E 99,999,999,999.99")				
					nLin++
					nLin++
					nFillQ    := 0
				    nFilTotal := 0
				EndIf
			EndIf
				
			If (!Empty(nEmplQ) .Or. !Empty(nEmpTotal))
				If (cArquivo)->(Eof()) .Or. (cAgrEmp <> Left((cArquivo)->FILIAL,2)) 
					@ nLin,000 PSay STR0026 + cAgrEmp
					@ nLin,094 PSay Transform(nEmplQ,"@E 99,999,999,999.99")
					@ nLin,113 PSay Transform(nEmpTotal,"@E 99,999,999,999.99")
					nLin++
					nEmplQ    := 0
					nEmpTotal := 0
				EndIf
			EndIf	
		EndIf 		
		nLin++
		@ nLin,00 PSAY Replicate("-",132)
		nLin++	
		@ nLin,72 PSAY STR0016 //"TOTAL GERAL ..."
	    @ nLin,094 PSAY nTotalQ PICTURE "@E 99,999,999,999.99"
	    @ nLin,113 PSAY nTotalV PICTURE "@E 99,999,999,999.99"
		nLin++
		@ nLin,00 PSAY Replicate("-",132)
		nLin++
			
		Roda()
		
	EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ IMPRESSAO - OPCAO 5    (REGIAO+DESCRICAO+PRODUTO+VENDEDOR) ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ElseIf nValidQuebra == 5 .And. lSetPrint

	If (cArquivo)->(!Eof())
		nLin := Cabec(,STR0006,"","SM4C070") // "ANO   MES  REGIAO             PRODUTO                                   VENDEDOR                         QUANTIDADE    FATURAMENTO"
		nLin++
		
		If cConsEmp == 2 // SIM
			If cAgrEmp <> Left((cArquivo)->FILIAL,2)
				cAgrEmp 	:= Left((cArquivo)->FILIAL,2)
				cEmpAnt 	:= cAgrEmp //Altera empresa corrente 
		 		cAliasEsp	:= GetAliasEsp() //Variável Pública que conterá todas as tabelas específicas do First
				nEmpVol 	:= 0
				nEmpFat  	:= 0
				cAgrFil	  	:= "  "
			
				@ nLin,000 PSay STR0027 + cAgrEmp + "-" + Posicione("XX1", 1, Left((cArquivo)->FILIAL,2), "XX1_DESC")
				nLin++
			EndIf
			If !Empty(Right((cArquivo)->FILIAL,2))
				If cAgrEmp+cAgrFil <> (cArquivo)->FILIAL
					cAgrFil := Right((cArquivo)->FILIAL,2)
					cFilAnt := cEmpAnt+cAgrFil //Altera filial corrente 
					nFilVol := 0
					nFilFat := 0
					DbSelectArea("XX2")
					DbSetOrder(1)
					
					If DbSeek((cArquivo)->FILIAL)
						@ nLin,004 PSay STR0028 + cAgrFil + "-" + XX2_DSCFIL
					EndIf
					nLin++
				EndIf
				DbSelectArea("SD2")
			EndIf
		EndIf
		// primeira quebra - por regiao                             
        SA9->(dbSeek(xFilial("SA9")+(cArquivo)->REGIAO))
	  	@ nLin,00  PSAY (cArquivo)->ANO	
		@ nLin,07  PSAY (cArquivo)->MES	        
 		@ nLin,11  PSAY Alltrim(Substr((cArquivo)->REGIAO,1,6)) + "/" + Substr((cArquivo)->DESCRICAO,1,10)

   		cRegiao	:= (cArquivo)->REGIAO	
   		cData	:= AllTrim((cArquivo)->ANO)+AllTrim((cArquivo)->MES)
				
		While (cArquivo)->(!Eof())
		 	IncRegua()                                 		 			                                                                     				 	 	
		 				                        
			If nLin > 60
				nLin := Cabec(,STR0006,"","SM4C070")//"ANO   MES  REGIAO             PRODUTO                                   VENDEDOR                         QUANTIDADE    FATURAMENTO"
				nLin++
		    EndIf	 				
	
		 	If  &cEmpReg
		 		                                            	        	        
		        If lRet // exibe apenas uma vez o produto
			 		@ nLin,30  PSAY Substr((cArquivo)->D2_DESCRI,1,40) 
			 		
			 		If Len(Alltrim(Substr((cArquivo)->D2_DESCRI,41,40))) > 0
			 			nLin ++
						@ nLin,30  PSAY Substr((cArquivo)->D2_DESCRI,41,40) 			 			
					Endif
					
			 		If Len(Alltrim(Substr((cArquivo)->D2_DESCRI,81,20))) > 0
			 			nLin ++
						@ nLin,30  PSAY Substr((cArquivo)->D2_DESCRI,81,20) 			 			
					Endif
					
					cProduto    := (cArquivo)->PRODUTO
				EndIf
			        
				If &cEmpPro
					If cData <> AllTrim((cArquivo)->ANO)+AllTrim((cArquivo)->MES)
						@ nLin,00  PSAY (cArquivo)->ANO	
						@ nLin,07  PSAY (cArquivo)->MES				
				  		cData := AllTrim((cArquivo)->ANO)+AllTrim((cArquivo)->MES)
			  		EndIf
			  		
			        If lRet // exibe apenas uma vez o vendedor
						SA1->(dbSeek(xFilial("SA1")+(cArquivo)->VENDEDOR))
						@ nLin,72  PSAY Substr(SA1->A1_NOME,1,20)
						cVendedor := (cArquivo)->VENDEDOR
						lRet	  := .F.											      					
					EndIf
							
					If &cEmpVen
						dbSelectArea("SA1")
						dbSetOrder(1)
						dbSeek(xFilial("SA1")+(cArquivo)->VENDEDOR)
					    			
			    		@ nLin,094 PSAY (cArquivo)->QUANTIDADE	PICTURE "@E 99,999,999,999.99"
					    @ nLin,113 PSAY (cArquivo)->VALORITM	PICTURE "@E 99,999,999,999.99"

					    nQuebra1V := (cArquivo)->VALORITM 
					    nQuebra1Q := (cArquivo)->QUANTIDADE
					                          
					    nTotQ1V   += nQuebra1V
					    nTotQ1Q   += nQuebra1Q
					    
					    nQuebra2V += nQuebra1V
					    nQuebra2Q += nQuebra1Q
					    
					    nQuebra3V += nQuebra1V
					    nQuebra3Q += nQuebra1Q
					    
					    nTotalV   += nQuebra1V
					    nTotalQ   += nQuebra1Q
					    
					    //Total Empresa
						nEmpTotal += (cArquivo)->VALORITM 
						nEmplQ    += (cArquivo)->QUANTIDADE
						
						//Total Filial
			 			If !Empty(cAgrFil)
							nFilTotal += (cArquivo)->VALORITM 
							nFillQ    += (cArquivo)->QUANTIDADE
						EndIf 
		    
					    nQuebra1V := 0
					    nQuebra1Q := 0
							
					 	nLin++
						dbSelectArea(cArquivo)
						dbSkip()
					Else
						nLin++
						@ nLin,00 PSAY Replicate("-",132)
						nLin++	
						@ nLin,72 PSAY STR0011 //"TOTAL VENDEDOR ..."

					    @ nLin,094 PSAY nTotQ1Q PICTURE "@E 99,999,999,999.99"
					    @ nLin,113 PSAY nTotQ1V PICTURE "@E 99,999,999,999.99"

						nLin++
						@ nLin,00 PSAY Replicate("-",132)
						nLin++           									
					    
					    // limpa as variaveis
						lRet      := .T.
					    nTotQ1V   := 0
					    nTotQ1Q   := 0
				        
				        // manda o novo vendedor caso existir
						cVendedor := (cArquivo)->VENDEDOR				        				
					EndIf							
				Else			
					nLin++
					@ nLin,00 PSAY Replicate("-",132)
					nLin++	
					@ nLin,72 PSAY STR0011 //"TOTAL VENDEDOR ..." 
				    @ nLin,094 PSAY nTotQ1Q	PICTURE "@E 99,999,999,999.99"
				    @ nLin,113 PSAY nTotQ1V	PICTURE "@E 99,999,999,999.99"
					nLin++
	
					@ nLin,00 PSAY Replicate("-",132)
					nLin++					
					@ nLin,72 PSAY STR0010 //"TOTAL PRODUTO ..."
				    @ nLin,094 PSAY nQuebra2Q PICTURE "@E 99,999,999,999.99"
				    @ nLin,113 PSAY nQuebra2V PICTURE "@E 99,999,999,999.99"
					nLin++
					@ nLin,00 PSAY Replicate("-",132)
					nLin++ 								    				     	    
				    
				    // limpa as variaveis
					lRet      := .T.
				    nTotQ1V   := 0
				    nTotQ1Q   := 0
				    nQuebra2V := 0
				    nQuebra2Q := 0
			        
			        // manda o novo produto caso existir
					cProduto  := (cArquivo)->PRODUTO			  			
				EndIf				
			Else		
				nLin++
				@ nLin,00 PSAY Replicate("-",132)
				nLin++	
				@ nLin,72 PSAY STR0011 //"TOTAL VENDEDOR ..."
			    @ nLin,094 PSAY nTotQ1Q	PICTURE "@E 99,999,999,999.99"
			    @ nLin,113 PSAY nTotQ1V	PICTURE "@E 99,999,999,999.99"
				nLin++
	
				@ nLin,00 PSAY Replicate("-",132)
				nLin++					
				@ nLin,72 PSAY STR0010 //"TOTAL PRODUTO ..."
			    @ nLin,094 PSAY nQuebra2Q PICTURE "@E 99,999,999,999.99"
			    @ nLin,113 PSAY nQuebra2V PICTURE "@E 99,999,999,999.99"
			 	
				nLin++
				@ nLin,00 PSAY Replicate("_",132)
				nLin++	
				@ nLin,72 PSAY STR0013 //"TOTAL REGIAO ..."
			    @ nLin,094 PSAY nQuebra3Q PICTURE "@E 99,999,999,999.99"
			    @ nLin,113 PSAY nQuebra3V PICTURE "@E 99,999,999,999.99"
				nLin++
				@ nLin,00 PSAY Replicate("_",132)
				nLin++
				nLin++
				
				//Total Empresa
			    nEmpVol   += nQuebra3Q 
				nEmpFat   += nQuebra3V		

				//Total Filial
				If !Empty(cAgrFil)
					nFilVol   += nQuebra3Q
					nFilFat   += nQuebra3V
				EndIf
				       				
				// limpa as variaveis
				lRet      := .T.
				nTotQ1V   := 0
				nTotQ1Q   := 0
				nQuebra2V := 0
				nQuebra2Q := 0	 
				nQuebra3V := 0
				nQuebra3Q := 0
				
							
				If cConsEmp == 2 // SIM 

					If Empty(cAgrFil)
						cAgrFil := Right((cArquivo)->FILIAL,2)
					EndIf
					If !Empty(cAgrFil)
						If (cArquivo)->(Eof()) .Or. ((cAgrEmp+cAgrFil) <> (cArquivo)->FILIAL .And. (!Empty(nFilVol) .Or. !Empty(nFilFat)))
							@ nLin,004 PSay STR0025 + cAgrFil 
							@ nLin,094 PSay Transform(nFilVol,"@E 99,999,999,999.99")
							@ nLin,113 PSay Transform(nFilFat,"@E 99,999,999,999.99")				
							nLin++
							nLin++
							nFilVol 	:= 0
							nFilFat 	:= 0
							nFilTotal	:= 0
							nFillQ 		:= 0
						EndIf
					EndIf
						
					If (!Empty(nEmpVol) .Or. !Empty(nEmpFat))
						If (cArquivo)->(Eof()) .Or. (cAgrEmp <> Left((cArquivo)->FILIAL,2)) 
							@ nLin,000 PSay STR0026 + cAgrEmp
							@ nLin,094 PSay Transform(nEmpVol,"@E 99,999,999,999.99")
							@ nLin,113 PSay Transform(nEmpFat,"@E 99,999,999,999.99")
							nLin++
							nEmpVol 	:= 0
							nEmpFat 	:= 0
							nEmpTotal	:= 0
					 		nEmplQ		:= 0
						EndIf
					EndIf	
		  
					If !Empty(cAgrEmp)    	
				 		If (cArquivo)->(!Eof()) .And. (cAgrEmp <> Left((cArquivo)->FILIAL,2))
							nLin := Cabec(,STR0002,"","SM4C070")//"ANO   MES  VENDEDOR              PRODUTO                                   REGIAO                        QUANTIDADE    FATURAMENTO"
					 	 	nLin++
				 	 	Endif
				 	EndIf		           
				
					If cAgrEmp <> Left((cArquivo)->FILIAL,2)
						cAgrEmp 	:= Left((cArquivo)->FILIAL,2)
						cEmpAnt 	:= cAgrEmp //Altera empresa corrente 
			 			cAliasEsp	:= GetAliasEsp() //Variável Pública que conterá todas as tabelas específicas do First
						nEmpVol 	:= 0
						nEmpFat  	:= 0
						cAgrFil	  	:= ""
		
						@ nLin,000 PSay STR0027 + cAgrEmp + "-" + Posicione("XX1", 1, Left((cArquivo)->FILIAL,2), "XX1_DESC")
						nLin++
					EndIf
					
					If !Empty(Right((cArquivo)->FILIAL,2))
						If cAgrEmp+cAgrFil <> (cArquivo)->FILIAL
							cAgrFil := Right((cArquivo)->FILIAL,2)
							cFilAnt := cEmpAnt+cAgrFil //Altera filial corrente 
							nFilVol := 0
							nFilFat := 0
							DbSelectArea("XX2")
							DbSetOrder(1)
							
							If DbSeek((cArquivo)->FILIAL)
								@ nLin,004 PSay STR0028 + cAgrFil + "-" + XX2_DSCFIL
							EndIf
							nLin++
						EndIf
						DbSelectArea("SD2")
					EndIf
				EndIf		
				
				// exibe o novo REGIAO caso existir
				nLin++				
		        SA9->(dbSeek(xFilial("SA9")+(cArquivo)->REGIAO))

			  	@ nLin,00  PSAY (cArquivo)->ANO	
				@ nLin,07  PSAY (cArquivo)->MES	        
		 		@ nLin,11  PSAY Alltrim(Substr((cArquivo)->REGIAO,1,6)) + "/" + Substr((cArquivo)->DESCRICAO,1,10)
		
		   		cRegiao   := (cArquivo)->REGIAO		
			EndIf
					
		EndDo 
	         
		If nLin > 50
			nLin := Cabec(,STR0006,"","SM4C070")//"ANO   MES  REGIAO             PRODUTO                                   VENDEDOR                         QUANTIDADE    FATURAMENTO"
			nLin++
	    EndIf     
	     
		nLin++
		@ nLin,00 PSAY Replicate("-",132)
		nLin++	
		@ nLin,72 PSAY STR0011 //"TOTAL VENDEDOR ..."
	    @ nLin,094 PSAY nTotQ1Q	PICTURE "@E 99,999,999,999.99"
	    @ nLin,113 PSAY nTotQ1V	PICTURE "@E 99,999,999,999.99"
		nLin++
	
		@ nLin,00 PSAY Replicate("-",132)
		nLin++					
		@ nLin,72 PSAY STR0010 //"TOTAL PRODUTO ..."
	    @ nLin,094 PSAY nQuebra2Q PICTURE "@E 99,999,999,999.99"
	    @ nLin,113 PSAY nQuebra2V PICTURE "@E 99,999,999,999.99"
		
		nLin++
		@ nLin,00 PSAY Replicate("_",132)
		nLin++	
		@ nLin,72 PSAY STR0013 //"TOTAL REGIAO (ULTIMO) ..."
	    @ nLin,094 PSAY nQuebra3Q PICTURE "@E 99,999,999,999.99"
	    @ nLin,113 PSAY nQuebra3V PICTURE "@E 99,999,999,999.99"
		nLin++
		@ nLin,00 PSAY Replicate("_",132)
		nLin++

		If cConsEmp == 2 // SIM
			If !Empty(cAgrFil)
				If (cArquivo)->(Eof()) .Or. ((cAgrEmp+cAgrFil) <> (cArquivo)->FILIAL .And. (!Empty(nFillQ) .Or. !Empty(nFilTotal)))
					@ nLin,004 PSay STR0025 + cAgrFil 
					@ nLin,094 PSay Transform(nFillQ,"@E 99,999,999,999.99")
					@ nLin,113 PSay Transform(nFilTotal,"@E 99,999,999,999.99")				
					nLin++
					nLin++
					nFillQ    := 0
				    nFilTotal := 0
				EndIf
			EndIf
				
			If (!Empty(nEmplQ) .Or. !Empty(nEmpTotal))
				If (cArquivo)->(Eof()) .Or. (cAgrEmp <> Left((cArquivo)->FILIAL,2)) 
					@ nLin,000 PSay STR0026 + cAgrEmp
					@ nLin,094 PSay Transform(nEmplQ,"@E 99,999,999,999.99")
					@ nLin,113 PSay Transform(nEmpTotal,"@E 99,999,999,999.99")
					nLin++
					nEmplQ    := 0
					nEmpTotal := 0
				EndIf
			EndIf	
		EndIf 		
		nLin++
		@ nLin,00 PSAY Replicate("-",132)
		nLin++	
		@ nLin,72 PSAY STR0016 //"TOTAL GERAL ..."
	    @ nLin,094 PSAY nTotalQ	PICTURE "@E 99,999,999,999.99"
	    @ nLin,113 PSAY nTotalV	PICTURE "@E 99,999,999,999.99"
		nLin++
		@ nLin,00 PSAY Replicate("-",132)
		nLin++
			
		Roda()
	
	EndIf                                                                

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ IMPRESSAO - OPCAO 6    (REGIAO+DESCRICAO+VENDEDOR+PRODUTO) ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ElseIf nValidQuebra == 6 .And. lSetPrint

	If (cArquivo)->(!Eof())
		nLin := Cabec(,STR0007,"","SM4C070") // "ANO   MES  REGIAO             VENDEDOR              PRODUTO                                              QUANTIDADE    FATURAMENTO"
		nLin++ 
		
		If cConsEmp == 2 // SIM
			If cAgrEmp <> Left((cArquivo)->FILIAL,2)
				cAgrEmp 	:= Left((cArquivo)->FILIAL,2)
				cEmpAnt 	:= cAgrEmp //Altera empresa corrente 
		 		cAliasEsp	:= GetAliasEsp() //Variável Pública que conterá todas as tabelas específicas do First
				nEmpVol 	:= 0
				nEmpFat  	:= 0
				cAgrFil	  	:= "  "
			
				@ nLin,000 PSay STR0027 + cAgrEmp + "-" + Posicione("XX1", 1, Left((cArquivo)->FILIAL,2), "XX1_DESC")
				nLin++
			EndIf
			If !Empty(Right((cArquivo)->FILIAL,2))
				If cAgrEmp+cAgrFil <> (cArquivo)->FILIAL
					cAgrFil := Right((cArquivo)->FILIAL,2)
					cFilAnt := cEmpAnt+cAgrFil //Altera filial corrente 
					nFilVol := 0
					nFilFat := 0
					DbSelectArea("XX2")
					DbSetOrder(1)
					
					If DbSeek((cArquivo)->FILIAL)
						@ nLin,004 PSay STR0028 + cAgrFil + "-" + XX2_DSCFIL
					EndIf
					nLin++
				EndIf
				DbSelectArea("SD2")
			EndIf
		EndIf

		// primeira quebra - por regiao   
        SA9->(dbSeek(xFilial("SA9")+(cArquivo)->REGIAO))
	  	@ nLin,00  PSAY (cArquivo)->ANO	
		@ nLin,07  PSAY (cArquivo)->MES	        
 		@ nLin,11  PSAY Alltrim(Substr((cArquivo)->REGIAO,1,6)) + "/" + Substr((cArquivo)->DESCRICAO,1,10)

   		cRegiao   := (cArquivo)->REGIAO	
   		cData		:= AllTrim((cArquivo)->ANO)+AllTrim((cArquivo)->MES)
				
		While (cArquivo)->(!Eof())
		 	IncRegua()                                 		 			                                                                     				 	 	
		 				                        
			If nLin > 60
				nLin := Cabec(,STR0007,"","SM4C070")//"ANO   MES  REGIAO             VENDEDOR              PRODUTO                                              QUANTIDADE    FATURAMENTO"
				nLin++
		    EndIf	 				
	
		 	If &cEmpReg 
		 		                                            	        	        
		        If lRet // exibe apenas uma vez o vendedor
					SA1->(dbSeek(xFilial("SA1")+(cArquivo)->VENDEDOR))
					@ nLin,30  PSAY Substr(SA1->A1_NOME,1,20)
					cVendedor := (cArquivo)->VENDEDOR								        
				EndIf
			        
				If &cEmpVen
			        If lRet // exibe apenas uma vez o produto
				 		@ nLin,53  PSAY Substr((cArquivo)->D2_DESCRI,1,40) 
				 		
				 		If Len(Alltrim(Substr((cArquivo)->D2_DESCRI,41,40))) > 0
				 			nLin ++
							@ nLin,53  PSAY Substr((cArquivo)->D2_DESCRI,41,40) 			 			
						Endif
						
				 		If Len(Alltrim(Substr((cArquivo)->D2_DESCRI,81,20))) > 0
				 			nLin ++
							@ nLin,53  PSAY Substr((cArquivo)->D2_DESCRI,81,20) 			 			
						Endif
				 		
						cProduto  := (cArquivo)->PRODUTO 			
					EndIf
					
					If &cEmpPro
						If cData <> AllTrim((cArquivo)->ANO)+AllTrim((cArquivo)->MES)
							@ nLin,00  PSAY (cArquivo)->ANO	
							@ nLin,07  PSAY (cArquivo)->MES				
					  		cData := AllTrim((cArquivo)->ANO)+AllTrim((cArquivo)->MES)
				  		EndIf
			  		
				        If lRet // exibe apenas uma vez o vendedor
							SA1->(dbSeek(xFilial("SA1")+(cArquivo)->VENDEDOR))
							@ nLin,72  PSAY Substr(SA1->A1_NOME,1,20)
							cVendedor := (cArquivo)->VENDEDOR
							lRet	  := .F.											      					
						EndIf 
					EndIf	 
							
					If cProduto  == (cArquivo)->PRODUTO
						dbSelectArea("SA1")
						dbSetOrder(1)
						dbSeek(xFilial("SA1")+(cArquivo)->VENDEDOR)

					    @ nLin,094 PSAY (cArquivo)->QUANTIDADE PICTURE "@E 99,999,999,999.99"
					    @ nLin,113 PSAY (cArquivo)->VALORITM PICTURE "@E 99,999,999,999.99"
					    			
					    nQuebra1V := (cArquivo)->VALORITM 
					    nQuebra1Q := (cArquivo)->QUANTIDADE
					                          
					    nTotQ1V   += nQuebra1V
					    nTotQ1Q   += nQuebra1Q
					    
					    nQuebra2V += nQuebra1V
					    nQuebra2Q += nQuebra1Q
					    
					    nQuebra3V += nQuebra1V
					    nQuebra3Q += nQuebra1Q
					    
					    nTotalV   += nQuebra1V
					    nTotalQ   += nQuebra1Q
					    
					    //Total Empresa Geral
						nEmpTotal += (cArquivo)->VALORITM 
						nEmplQ    += (cArquivo)->QUANTIDADE
						
						//Total Filial Geral
			 			If !Empty(cAgrFil)
							nFilTotal += (cArquivo)->VALORITM 
							nFillQ    += (cArquivo)->QUANTIDADE
						EndIf 
					    							  
					    nQuebra1V := 0
					    nQuebra1Q := 0
							
					 	nLin++
						dbSelectArea(cArquivo)
						dbSkip()
					Else
						nLin++
						@ nLin,00 PSAY Replicate("-",132)
						nLin++	
						@ nLin,72 PSAY STR0010 //"TOTAL PRODUTO ..."
					    @ nLin,094 PSAY nTotQ1Q PICTURE "@E 99,999,999,999.99"
					    @ nLin,113 PSAY nTotQ1V PICTURE "@E 99,999,999,999.99"
						nLin++
						@ nLin,00 PSAY Replicate("-",132)
						nLin++           								
					    
					    // limpa as variaveis
						lRet      := .T.
					    nTotQ1V   := 0
					    nTotQ1Q   := 0
				        
				        // manda o novo produto caso existir
						cProduto  := (cArquivo)->PRODUTO
					EndIf							
				Else			
					nLin++
					@ nLin,00 PSAY Replicate("-",132)
					nLin++	
					@ nLin,72 PSAY STR0010 //"TOTAL PRODUTO ..."
				    @ nLin,094 PSAY nTotQ1Q PICTURE "@E 99,999,999,999.99"
				    @ nLin,113 PSAY nTotQ1V PICTURE "@E 99,999,999,999.99"
					nLin++
	
					@ nLin,00 PSAY Replicate("-",132)
					nLin++					
					@ nLin,72 PSAY STR0011 //"TOTAL VENDEDOR ..." 
				    @ nLin,094 PSAY nQuebra2Q PICTURE "@E 99,999,999,999.99"
				    @ nLin,113 PSAY nQuebra2V PICTURE "@E 99,999,999,999.99"
					nLin++
					@ nLin,00 PSAY Replicate("-",132)
					nLin++ 								    				  	    
				    
				    // limpa as variaveis
					lRet      := .T.
				    nTotQ1V   := 0
				    nTotQ1Q   := 0
				    nQuebra2V := 0
				    nQuebra2Q := 0
			        
			        // manda o novo vendedor caso existir
					cVendedor := (cArquivo)->VENDEDOR
				EndIf				
			Else		
				nLin++
				@ nLin,00 PSAY Replicate("-",132)
				nLin++	
				@ nLin,72 PSAY STR0010 //"TOTAL PRODUTO ..."
			    @ nLin,094 PSAY nTotQ1Q PICTURE "@E 99,999,999,999.99"
			    @ nLin,113 PSAY nTotQ1V PICTURE "@E 99,999,999,999.99"
				nLin++
	
				@ nLin,00 PSAY Replicate("-",132)
				nLin++					
				@ nLin,72 PSAY STR0011 //"TOTAL VENDEDOR ..."
			    @ nLin,094 PSAY nQuebra2Q PICTURE "@E 99,999,999,999.99"
			    @ nLin,113 PSAY nQuebra2V PICTURE "@E 99,999,999,999.99"
		 	
				nLin++
				@ nLin,00 PSAY Replicate("_",132)
				nLin++	
				@ nLin,72 PSAY STR0013 //"TOTAL REGIAO ..."
			    @ nLin,094 PSAY nQuebra3Q PICTURE "@E 99,999,999,999.99"
			    @ nLin,113 PSAY nQuebra3V PICTURE "@E 99,999,999,999.99"
				nLin++
				@ nLin,00 PSAY Replicate("_",132)
				nLin++
				nLin++
									
				//Total Empresa
			    nEmpVol   += nQuebra3Q 
				nEmpFat   += nQuebra3V

				//Total Filial
				If !Empty(cAgrFil)
					nFilVol   += nQuebra3Q
					nFilFat   += nQuebra3V
				EndIf			
			       				
				// limpa as variaveis
				lRet      := .T.
				nTotQ1V   := 0
				nTotQ1Q   := 0
				nQuebra2V := 0
				nQuebra2Q := 0	 
				nQuebra3V := 0
				nQuebra3Q := 0
								
				If cConsEmp == 2 // SIM
					If Empty(cAgrFil)
						cAgrFil := Right((cArquivo)->FILIAL,2)
					EndIf
					If !Empty(cAgrFil)
						If (cArquivo)->(Eof()) .Or. ((cAgrEmp+cAgrFil) <> (cArquivo)->FILIAL .And. (!Empty(nFilVol) .Or. !Empty(nFilFat)))
							@ nLin,004 PSay STR0025 + cAgrFil 
							@ nLin,094 PSay Transform(nFilVol,"@E 99,999,999,999.99")
							@ nLin,113 PSay Transform(nFilFat,"@E 99,999,999,999.99")				
							nLin++
							nLin++
							nFilVol  := 0
							nFilFat  := 0
							nFilTotal:= 0
							nFillQ   := 0								
						EndIf
					EndIf 
					
					If (!Empty(nEmpVol) .Or. !Empty(nEmpFat))
						If (cArquivo)->(Eof()) .Or. (cAgrEmp <> Left((cArquivo)->FILIAL,2)) 
							@ nLin,000 PSay STR0026 + cAgrEmp
							@ nLin,094 PSay Transform(nEmpVol,"@E 99,999,999,999.99")
							@ nLin,113 PSay Transform(nEmpFat,"@E 99,999,999,999.99")
							nLin++
							nEmpVol 	:= 0
							nEmpFat 	:= 0
							nEmpTotal:= 0
							nEmplQ   := 0					
						EndIf
					EndIf	
			  
					If !Empty(cAgrEmp)    	
				 		If (cArquivo)->(!Eof()) .And. (cAgrEmp <> Left((cArquivo)->FILIAL,2))
							nLin := Cabec(,STR0002,"","SM4C070")//"ANO   MES  VENDEDOR              PRODUTO                                   REGIAO                        QUANTIDADE    FATURAMENTO"
					 	 	nLin++
				 	 	Endif
				 	EndIf		           
				
					If cAgrEmp <> Left((cArquivo)->FILIAL,2)
						cAgrEmp 	:= Left((cArquivo)->FILIAL,2)
						cEmpAnt 	:= cAgrEmp //Altera empresa corrente 
			 			cAliasEsp	:= GetAliasEsp() //Variável Pública que conterá todas as tabelas específicas do First
						nEmpVol 	:= 0
						nEmpFat  	:= 0
						cAgrFil	  	:= ""
				
						@ nLin,000 PSay STR0027 + cAgrEmp + "-" + Posicione("XX1", 1, Left((cArquivo)->FILIAL,2), "XX1_DESC")
						nLin++	
					EndIf
					
					If !Empty(Right((cArquivo)->FILIAL,2))
						If cAgrEmp+cAgrFil <> (cArquivo)->FILIAL
							cAgrFil := Right((cArquivo)->FILIAL,2)
							cFilAnt := cEmpAnt+cAgrFil //Altera filial corrente 
							nFilVol := 0
							nFilFat := 0
							DbSelectArea("XX2")
							DbSetOrder(1)
							
							If DbSeek((cArquivo)->FILIAL)
								@ nLin,004 PSay STR0028 + cAgrFil + "-" + XX2_DSCFIL
							EndIf
							nLin++
						EndIf
						DbSelectArea("SD2")
					EndIf					
   		   		EndIf				
				                                    
				// exibe o novo REGIAO caso existir
				nLin++				
		        SA9->(dbSeek(xFilial("SA9")+(cArquivo)->REGIAO))
			  	@ nLin,00  PSAY (cArquivo)->ANO	
				@ nLin,07  PSAY (cArquivo)->MES	        
				@ nLin,11  PSAY Alltrim(Substr((cArquivo)->REGIAO,1,6)) + "/" + Substr((cArquivo)->DESCRICAO,1,10)
		   		cRegiao   := (cArquivo)->REGIAO		
			EndIf
					
		EndDo 
	         
		If nLin > 50
			nLin := Cabec(,STR0007,"","SM4C070")//"ANO   MES  REGIAO             VENDEDOR              PRODUTO                                              QUANTIDADE    FATURAMENTO"
			nLin++
	    EndIf     
	     
		nLin++
		@ nLin,00 PSAY Replicate("-",132)
		nLin++	
		@ nLin,72 PSAY STR0010 //"TOTAL PRODUTO ..."
	    @ nLin,094 PSAY nTotQ1Q PICTURE "@E 99,999,999,999.99"
	    @ nLin,113 PSAY nTotQ1V PICTURE "@E 99,999,999,999.99"
		nLin++
	
		@ nLin,00 PSAY Replicate("-",132)
		nLin++					
		@ nLin,72 PSAY STR0011 //"TOTAL VENDEDOR ..."
	    @ nLin,094 PSAY nQuebra2Q PICTURE "@E 99,999,999,999.99"
	    @ nLin,113 PSAY nQuebra2V PICTURE "@E 99,999,999,999.99"
		
		nLin++
		@ nLin,00 PSAY Replicate("_",132)
		nLin++	
		@ nLin,72 PSAY STR0013 //"TOTAL REGIAO (ULTIMO) ..."
	    @ nLin,094 PSAY nQuebra3Q PICTURE "@E 99,999,999,999.99"
	    @ nLin,113 PSAY nQuebra3V PICTURE "@E 99,999,999,999.99"
		nLin++
		@ nLin,00 PSAY Replicate("_",132)
		nLin++
				
		If cConsEmp == 2 // SIM
			If !Empty(cAgrFil)
				If (cArquivo)->(Eof()) .Or. ((cAgrEmp+cAgrFil) <> (cArquivo)->FILIAL .And. (!Empty(nFillQ) .Or. !Empty(nFilTotal)))
					@ nLin,004 PSay STR0025 + cAgrFil 
					@ nLin,094 PSay Transform(nFillQ,"@E 99,999,999,999.99")
					@ nLin,113 PSay Transform(nFilTotal,"@E 99,999,999,999.99")				
					nLin++
					nLin++
					nFillQ    := 0
				    nFilTotal := 0
				EndIf
			EndIf
				
			If (!Empty(nEmplQ) .Or. !Empty(nEmpTotal))
				If (cArquivo)->(Eof()) .Or. (cAgrEmp <> Left((cArquivo)->FILIAL,2)) 
					@ nLin,000 PSay STR0026 + cAgrEmp
					@ nLin,094 PSay Transform(nEmplQ,"@E 99,999,999,999.99")
					@ nLin,113 PSay Transform(nEmpTotal,"@E 99,999,999,999.99")
					nLin++
					nEmplQ    := 0
					nEmpTotal := 0
				EndIf
			EndIf	
		EndIf 		
		nLin++
		@ nLin,00 PSAY Replicate("-",132)
		nLin++	
		@ nLin,72 PSAY STR0016 //"TOTAL GERAL ..."
	    @ nLin,094 PSAY nTotalQ PICTURE "@E 99,999,999,999.99"
	    @ nLin,113 PSAY nTotalV PICTURE "@E 99,999,999,999.99"
		nLin++
		@ nLin,00 PSAY Replicate("-",132)
		nLin++
			
		Roda()
	
	EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ OUTPUT - TRATAMENTO DE ERRO NO CASO DE QUEBRA INVALIDA     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ElseIf nValidQuebra == 0 .And. lSetPrint                                    
	
	nLin := Cabec(,STR0012,"","SM4C070") // "INCONSISTENCIA NA MONTAGEM DA QUEBRA DO RELATORIO"
	nLin++		
	@ nLin,30  PSAY  STR0017
	nLin++
	@ nLin,30  PSAY  " "
	nLin++	
	@ nLin,33  PSAY  STR0024
	nLin++
	@ nLin,30  PSAY  " "
	nLin++		
	@ nLin,30  PSAY  "1) "+STR0018
	nLin++
	@ nLin,30  PSAY  "2) "+STR0019
	nLin++
	@ nLin,30  PSAY  "3) "+STR0020
	nLin++
	@ nLin,30  PSAY  "4) "+STR0021
	nLin++
	@ nLin,30  PSAY  "5) "+STR0022
	nLin++
	@ nLin,30  PSAY  "6) "+STR0023
	nLin++	
EndIf

If lSetPrint	
	DbSelectArea(cArquivo)
	DbCloseArea()
	FErase(cArquivo+GetDbExtension())
	FErase(cArquivo+OrdBagExt())
	dbSelectArea("SF2")
	
	cEmpAnt 	:= cEmpBak
	cFilAnt 	:= cFilBak
	cAliasEsp 	:= GetAliasEsp() //Variável Pública que conterá todas as tabelas específicas do First	
	
	RestArea( aAreaXX2 )
	RestArea( aAreaXX1 )
EndIf

Return