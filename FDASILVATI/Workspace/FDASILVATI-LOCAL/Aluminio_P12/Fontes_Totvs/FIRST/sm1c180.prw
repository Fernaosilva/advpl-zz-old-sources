#INCLUDE "sm1c180.ch"
#Include "Protheus.ch"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ sm1c180  ³ Autor ³ Wellington A Santos   ³ Data ³25/10/2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Titulos a Pagar/ a Receber por venc/Pessoa                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ FIRST                                                      ³±±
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
Function sm1c180(nTipo)
Local cCabec     := ""
Local lImprime   := .T.
Local nImpAgrup  := 0
Local cPerg   := "M1C180"
Local aPerg   := SmPergunte(cPerg)
Local lTReport	:= FindFunction("TRepInUse") .And. TRepInUse()
//Variaveis privadas utilizadas no relatorio TReport
Private cRetNome   := ""
Private cTabela    := ""
Private cCampo     := ""
Private nTipoRel   := 0
Private nPValor    := 0
Private nPSaldo    := 0
Private nPTotFVal  := 0
Private nPTotFSal  := 0
Private nPTotEVal  := 0
Private nPTotESal  := 0
Private cPCodFil   := cPCodEmp  := ""
Private cFil       := MV_PAR17

Default nTipo := 1



SA1->( DbSetOrder(1) )

//Atribui o valor de nTipo a variavel que sera usada pelo TReport
nTipoRel := nTipo
	
If nTipo == 1 //a receber
	If lTReport
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Interface de impressão                                                  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If Pergunte("M1C180",.T.)
			oReport:= ReportDef("M1C180")
			oReport:PrintDialog()
		EndIf
	Else
		Pergunte("M1C180",.T.)
		
		If mv_par01 == 1//por cliente
			cCabec := STR0019+STR0029 //'Titulos a receber'
		ElseIf mv_par01 == 2
			cCabec := STR0019+STR0028 //'Titulos a receber'
		ElseIf mv_par01 == 3
			cCabec := STR0019+STR0053 //'Banco/Conta'
		EndIf
		
		nImpAgrup := MV_PAR01
		
		SetPrint("sm1c180R",cCabec,"M1C180",220,.F.,.T.)
		
		If nImpAgrup <> MV_PAR01
			lImprime   := .F.
		EndIf
		
		If lImprime
			SetDefault()
			RptStatus({|lEnd| C180IMP(@lEnd,nTipo)},STR0019+STR0029) //'Titulos a receber'
			EndPrint()
		Else
			MsgAlert(STR0046,STR0047)//"O parâmetro MV_PAR01 (Agrupar por) não pode ser alterado na tela de impressão!"
		EndIf
	EndIf
ElseIf nTipo == 2 //a pagar
	If lTReport
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Interface de impressão                                                  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If Pergunte("M1C180",.T.)
			oReport:= ReportDef("M1C180")
			oReport:PrintDialog()
		EndIf
	Else
		Pergunte("M1C180",.T.)
		
		If mv_par01 == 1
			cCabec := STR0027+STR0029  //'Titulos a Pagar'
		ElseIf mv_par01 == 2
			cCabec := STR0027+STR0028  //'Titulos a Pagar'
		ElseIf mv_par01 == 3
			cCabec := STR0027+STR0053  //'Banco/Conta'
		EndIf
		nImpAgrup := MV_PAR01
					
		SetPrint("sm1c180P",cCabec,"M1C180",220,.F.,.T.)
		
		If nImpAgrup <> MV_PAR01
			lImprime   := .F.			
		EndIf
		
		If lImprime
			SetDefault()
			RptStatus({|lEnd| C180IMP(@lEnd,nTipo)},STR0027) //'Titulos a Pagar'
			EndPrint()
		Else
			MsgAlert(STR0046,STR0047)//"O parâmetro MV_PAR01 (Agrupar por) não pode ser alterado na tela de impressão!"					
		EndIf
	EndIf
EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ReportDef ºAutor  ³Guilherme Spadaccia º Data ³  24/02/12   º±±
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
Local oSec1      //Empresa
Local oSec11    //Filial
Local oSec111   //Pessoa
Local oSec1111 //Titulos
Local oSec2    //Total Filial
Local oSec3    //Total Empresa
Local cCabec     := ""
Local nAgrupImp := MV_PAR01

If nTipoRel == 1
	cTabela := "SE1"
	cCampo := "E1"
Else
	cTabela := "SE2"
	cCampo := "E2"
EndIf

If nTipoRel == 1 
	If mv_par01 == 1//por cliente
		cCabec := STR0019+STR0029 //'Titulos a receber'
	ElseIf mv_par01 == 2
		cCabec := STR0019+STR0028 //'Titulos a receber'
	ElseIf mv_par01 == 3
		cCabec := STR0027+STR0053  //'Banco/Conta'
	EndIf
Else
	If mv_par01 == 1
		cCabec := STR0027+STR0029  //'Titulos a Pagar'
	ElseIf mv_par01 == 2
		cCabec := STR0027+STR0028  //'Titulos a Pagar'
	ElseIf mv_par01 == 3
		cCabec := STR0027+STR0053  //'Banco/Conta'
	EndIf
EndIf

DbselectArea(cTabela)

oReport:= TReport():New("SM1C180",cCabec,cPerg, {|oReport| ReportPrint(oReport,nAgrupImp)},cCabec,,,,,.F.)

oReport:SetLandscape()      //Define a orientação de página do relatório como paisagem.
oReport:SetTotalInLine(.F.)//Define que o acumulador será impresso em linhas.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Empresa                      |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//section(1)
oSec1 := TRSection():New(oReport,StrTran(STR0037,":",""),{cTabela},,,,,,.F.)//"Empresa"
oSec1:SetTotalInLine(.F.)
oSec1:SetLineStyle(.T.)

TRCell():New(oSec1,"cEmpresa"      ,cTabela,"Empresa"                          ,PesqPict(cTabela,cCampo + "_FILIAL")   ,TamSX3(cCampo+"_FILIAL")[1]+30   ,/*lPixel*/,{|| GetName(1)})

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Filial                       |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//section(1):section(1)
oSec11 := TRSection():New(oSec1,StrTran(STR0038,":",""),{cTabela},,,,,,.F.,.F.,.F.)//"Filial"
oSec11:SetTotalInLine(.F.)
oSec11:SetLineStyle(.T.)

TRCell():New(oSec11,"cFilial"      ,cTabela,RetTitle(cCampo+"_FILIAL")        ,PesqPict(cTabela,cCampo+"_FILIAL")   ,TamSX3(cCampo+"_FILIAL")[1]+30     ,/*lPixel*/,{|| GetName(2)})

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Pessoa                       |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//section(1):section(1):section(1)
oSec111 := TRSection():New(oSec11,STR0044,{cTabela},,,,,,.F.)//"Dados da Pessoa"
oSec111:SetTotalInLine(.F.)
oSec111:SetLineStyle(.T.)

TRCell():New(oSec111,"cPessoa"       ,cTabela,RetTitle(cCampo + "_PESSOA")        ,PesqPict(cTabela,cCampo + "_PESSOA")   ,TamSX3(cCampo + "_PESSOA")[1]+1      ,/*lPixel*/,{|| Alltrim(&(cCampo+"_PESSOA")) + "-" })
TRCell():New(oSec111,"cNome"          ,cTabela,""                                     ,PesqPict(cTabela,cCampo + "_NOME")         ,100                                      ,/*lPixel*/,{|| POSICIONE("SA1",1,&(cCampo+"_PESSOA"),"A1_NOME") },,.T.)
TRCell():New(oSec111,"dVencimento"   ,cTabela,RetTitle(cCampo + "_VENCTO")        ,PesqPict(cTabela,cCampo + "_VENCTO")   ,TamSX3(cCampo + "_VENCTO")[1]+12     ,/*lPixel*/,{|| &(cCampo+"_VENCTO")})
TRCell():New(oSec111,"cConta"			,cTabela,"Banco"        ,""   ,TamSX3("A6_NOME")[1]     ,/*lPixel*/,{|| Alltrim(Left(Posicione("SA6",1,&(cCampo+"_BANCO")+&(cCampo+"_AGENCIA")+&(cCampo+"_CONTA"),"A6_NOME"),20)) + "(" + Alltrim(&(cCampo+"_CONTA"))+")"},,.T.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Desativa os campo que nao seram usados	 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If mv_par01 == 1
	oSec111:Cell("dVencimento"):Disable()
	oSec111:Cell("cConta"):Disable()
ElseIf mv_par01 == 2
	oSec111:Cell("cPessoa"):Disable()
	oSec111:Cell("cNome"):Disable()
	oSec111:Cell("cConta"):Disable()
ElseIf mv_par01 == 3
	oSec111:Cell("dVencimento"):Disable()
	oSec111:Cell("cPessoa"):Disable()
	oSec111:Cell("cNome"):Disable()
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Documento                    |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//section(1):section(1):section(1):section(1)
oSec1111 := TRSection():New(oSec111,STR0045,{cTabela},,,,,,.T.)//"Dados do Documento"
oSec1111:SetTotalInLine(.F.)

TRCell():New(oSec1111,"cNumTit"      ,cTabela,RetTitle(cCampo + "_NUM")         , PesqPict(cTabela,cCampo + "_NUM")     ,TamSX3(cCampo + "_NUM")[1]+05      ,/*lPixel*/,{|| &(cCampo+"_NUM")})
TRCell():New(oSec1111,"cParcela"     ,cTabela,RetTitle(cCampo + "_PARCELA")    ,PesqPict(cTabela,cCampo + "_PARCELA")  ,TamSX3(cCampo + "_PARCELA")[1]     ,/*lPixel*/,{|| &(cCampo+"_PARCELA")})
TRCell():New(oSec1111,"cSerie"       ,cTabela,RetTitle(cCampo + "_SERIE")       ,PesqPict(cTabela,cCampo + "_SERIE")    ,TamSX3(cCampo + "_SERIE")[1]       ,/*lPixel*/,{|| &(cCampo+"_SERIE")})
TRCell():New(oSec1111,"cTipo"        ,cTabela,RetTitle(cCampo + "_TIPO")        ,PesqPict(cTabela,cCampo + "_TIPO")     ,TamSX3(cCampo + "_TIPO")[1]         ,/*lPixel*/,{|| &(cCampo+"_TIPO")})
TRCell():New(oSec1111,"cPessoa"      ,cTabela,Left (STR0049,6)                   ,PesqPict(cTabela,cCampo + "_PESSOA")   ,TamSX3(cCampo + "_PESSOA")[1]      ,/*lPixel*/,{|| Alltrim(&(cCampo+"_PESSOA"))})
TRCell():New(oSec1111,"cNome"        ,cTabela,Right(STR0049,4)                   ,PesqPict(cTabela,cCampo + "_NOME")      ,25                                    ,/*lPixel*/,{|| SubStr(&(cCampo+"_NOME"),1,25)},,)

TRCell():New(oSec1111,"cCategoria"   ,cTabela,RetTitle(cCampo + "_CODCAT")       ,PesqPict(cTabela,cCampo + "_CODCAT")   ,TamSX3(cCampo + "_CODCAT")[1]+03 ,/*lPixel*/,{|| &(cCampo+"_CODCAT")},"RIGHT",,"RIGHT")
TRCell():New(oSec1111,"dEmissao"     ,cTabela,RetTitle(cCampo + "_EMISSAO")      ,PesqPict(cTabela,cCampo + "_EMISSAO")  ,TamSX3(cCampo + "_EMISSAO")[1]   ,/*lPixel*/,{|| &(cCampo+"_EMISSAO")},"RIGHT",,"RIGHT")
TRCell():New(oSec1111,"dVencimento"  ,cTabela,RetTitle(cCampo + "_VENCTO")       ,PesqPict(cTabela,cCampo + "_VENCTO")   ,TamSX3(cCampo + "_VENCTO")[1]    ,/*lPixel*/,{|| &(cCampo+"_VENCTO")},"RIGHT",,"RIGHT")

//Desabilita o vencimento
If MV_PAR01 == 2
	TRCell():New(oSec1111,"dVencReal"    ,cTabela,RetTitle(cCampo + "_VENCREA")      ,PesqPict(cTabela,cCampo + "_VENCREA")  ,TamSX3(cCampo + "_VENCREA")[1]     ,/*lPixel*/,{|| &(cCampo+"_VENCREA")},"RIGHT",,"RIGHT")
	TRCell():New(oSec1111,"nAtraso"      ,cTabela,STR0039                               ,/*PICTURE*/                              ,4                                      ,/*lPixel*/,{|| Iif( &(cCampo+"_VENCTO") >= dDatabase , 0, -1 * ( &(cCampo+"_VENCTO") - dDatabase)  )})
Else
	TRCell():New(oSec1111,"nAtraso"      ,cTabela,STR0039                               ,/*PICTURE*/                              ,4                                      ,/*lPixel*/,{|| Iif( &(cCampo+"_VENCTO") >= dDatabase , 0, -1 * ( &(cCampo+"_VENCTO") - dDatabase)  )})
	TRCell():New(oSec1111,"dVencReal"    ,cTabela,RetTitle(cCampo + "_VENCREA")      ,PesqPict(cTabela,cCampo + "_VENCREA")  ,TamSX3(cCampo + "_VENCREA")[1]     ,/*lPixel*/,{|| &(cCampo+"_VENCREA")},"RIGHT",,"RIGHT")
EndIf

TRCell():New(oSec1111,"nValor"       ,cTabela,RetTitle(cCampo + "_VALOR")        ,PesqPict(cTabela,cCampo + "_VALOR")    ,TamSX3(cCampo + "_VALOR")[1]+3     ,/*lPixel*/,{|| nPValor},"RIGHT",,"RIGHT")
TRCell():New(oSec1111,"nSaldo"       ,cTabela,RetTitle(cCampo + "_SALDO")        ,PesqPict(cTabela,cCampo + "_SALDO")    ,TamSX3(cCampo + "_SALDO")[1]       ,/*lPixel*/,{|| nPSaldo},"RIGHT",,"RIGHT")
TRCell():New(oSec1111,"cBanco"       ,cTabela,STR0040                               ,PesqPict(cTabela,cCampo + "_BANCO")    ,TamSX3(cCampo + "_BANCO")[1]+15   ,/*lPixel*/,{|| Alltrim(Left(Posicione("SA6",1,&(cCampo+"_BANCO")+&(cCampo+"_AGENCIA")+&(cCampo+"_CONTA"),"A6_NOME"),20)) + "(" + Alltrim(&(cCampo+"_CONTA"))+")"},,.T.)
TRCell():New(oSec1111,"cFilial"      ,cTabela,RetTitle(cCampo + "_FILORIG")      ,PesqPict(cTabela,cCampo + "_FILORIG")  ,TamSX3(cCampo + "_FILORIG")[1]    ,/*lPixel*/,{|| &(cCampo+"_FILORIG")})
TRCell():New(oSec1111,"cVendedor"    ,cTabela,STR0041                               ,PesqPict(cTabela,cCampo + "_NUM")      ,TamSX3(cCampo + "_NUM")[1]         ,/*lPixel*/,{|| Iif(RetVend(),cRetNome,"")})
oSec1111:Cell("cVendedor"):SetCellBreak(.T.)

oSec1111:SetTotalText(STR0042)//"Total"
TRFunction():New(oSec1111:Cell("nValor")	    ,/* cID */,"SUM",,"",PesqPict(cTabela,cCampo + "_VALOR"),/*uFormula*/,.T./*lEndSection*/,.F./*lEndReport*/,/*lEndPage*/)
TRFunction():New(oSec1111:Cell("nSaldo")	    ,/* cID */,"SUM",,"",PesqPict(cTabela,cCampo + "_SALDO"),/*uFormula*/,.T./*lEndSection*/,.F./*lEndReport*/,/*lEndPage*/)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Total da Filial              |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oSec2 := TRSection():New(oReport,STR0035,{cTabela},,,,,,.F.)//"Total Filial"
oSec2:SetTotalInLine(.F.)
oSec2:SetEditCell(.F.)//Desabilita Edicao

If MV_PAR01 == 2
	TRCell():New(oSec2,"cNumTit"      ,cTabela,RetTitle(cCampo + "_NUM")          ,PesqPict(cTabela,cCampo + "_NUM")      ,TamSX3(cCampo + "_NUM")[1]         ,/*lPixel*/,{||})
Else
	TRCell():New(oSec2,"cNumTit"      ,cTabela,RetTitle(cCampo + "_NUM")          ,PesqPict(cTabela,cCampo + "_NUM")      ,TamSX3(cCampo + "_NUM")[1]+05      ,/*lPixel*/,{||})
EndIf

TRCell():New(oSec2,"cParcela"     ,cTabela,RetTitle(cCampo + "_PARCELA")      ,PesqPict(cTabela,cCampo + "_PARCELA") ,TamSX3(cCampo + "_PARCELA")[1]    ,/*lPixel*/,{||})
TRCell():New(oSec2,"cSerie"       ,cTabela,RetTitle(cCampo + "_SERIE")        ,PesqPict(cTabela,cCampo + "_SERIE")    ,TamSX3(cCampo + "_SERIE")[1]      ,/*lPixel*/,{|| })
TRCell():New(oSec2,"cTipo"        ,cTabela,RetTitle(cCampo + "_TIPO")         ,PesqPict(cTabela,cCampo + "_TIPO")     ,TamSX3(cCampo + "_TIPO")[1]        ,/*lPixel*/,{|| })
TRCell():New(oSec2,"cPessoa"      ,cTabela,STR0049                              ,PesqPict(cTabela,cCampo + "_PESSOA")   ,TamSX3(cCampo + "_PESSOA")[1]     ,/*lPixel*/,{|| })
TRCell():New(oSec2,"cNome"        ,cTabela,""                                    ,PesqPict(cTabela,cCampo + "_NOME")      ,25                                    ,/*lPixel*/,{|| },,)
TRCell():New(oSec2,"cCategoria"   ,cTabela,RetTitle(cCampo + "_CODCAT")       ,PesqPict(cTabela,cCampo + "_CODCAT")   ,TamSX3(cCampo + "_CODCAT")[1]+03 ,/*lPixel*/,{|| })
TRCell():New(oSec2,"dEmissao"     ,cTabela,RetTitle(cCampo + "_EMISSAO")      ,PesqPict(cTabela,cCampo + "_EMISSAO")  ,TamSX3(cCampo + "_EMISSAO")[1]    ,/*lPixel*/,{||})
TRCell():New(oSec2,"dVencimento"  ,cTabela,RetTitle(cCampo + "_VENCTO")       ,PesqPict(cTabela,cCampo + "_VENCTO")   ,TamSX3(cCampo + "_VENCTO")[1]     ,/*lPixel*/,{||})

//Desabilita o vencimento
If MV_PAR01 == 2
	TRCell():New(oSec2,"dVencReal"    ,cTabela,RetTitle(cCampo + "_VENCREA")      ,PesqPict(cTabela,cCampo + "_VENCREA")  ,TamSX3(cCampo + "_VENCREA")[1]     ,/*lPixel*/,{|| },"RIGHT",,"RIGHT")
	TRCell():New(oSec2,"nAtraso"      ,cTabela,STR0039                               ,/*PICTURE*/                              ,4                                      ,/*lPixel*/,{|| })
Else
	TRCell():New(oSec2,"nAtraso"      ,cTabela,STR0039                               ,/*PICTURE*/                              ,4                                      ,/*lPixel*/,{|| })
	TRCell():New(oSec2,"dVencReal"    ,cTabela,RetTitle(cCampo + "_VENCREA")      ,PesqPict(cTabela,cCampo + "_VENCREA")  ,TamSX3(cCampo + "_VENCREA")[1]     ,/*lPixel*/,{|| },"RIGHT",,"RIGHT")
EndIf

TRCell():New(oSec2,"cTotalFil"    ,cTabela,RetTitle(cCampo + "_VALOR")         ,PesqPict(cTabela,cCampo + "_VALOR")    ,TamSX3(cCampo + "_VALOR")[1]+3     ,/*lPixel*/,{||},"RIGHT",,"RIGHT")
TRCell():New(oSec2,"cTotalFil2"   ,cTabela,RetTitle(cCampo + "_SALDO")         ,PesqPict(cTabela,cCampo + "_SALDO")    ,TamSX3(cCampo + "_SALDO")[1]       ,/*lPixel*/,{|| },"RIGHT",,"RIGHT")
TRCell():New(oSec2,"cBanco"        ,cTabela,STR0040                               ,PesqPict(cTabela,cCampo + "_BANCO")    ,TamSX3(cCampo + "_BANCO")[1]+15    ,/*lPixel*/,{||})
TRCell():New(oSec2,"cFilial"       ,cTabela,RetTitle(cCampo + "_FILORIG")      ,PesqPict(cTabela,cCampo + "_FILORIG")  ,TamSX3(cCampo + "_FILORIG")[1]     ,/*lPixel*/,{|| })
TRCell():New(oSec2,"cVendedor"     ,cTabela,STR0041                               ,PesqPict(cTabela,cCampo + "_NUM")      ,TamSX3(cCampo + "_NUM")[1]          ,/*lPixel*/,{|| })
oSec2:Cell("cVendedor"):SetCellBreak(.T.)

oSec2:Cell("cNumTit"    ):HideHeader()
oSec2:Cell("cSerie"     ):HideHeader()
oSec2:Cell("cParcela"   ):HideHeader()
oSec2:Cell("cTipo"      ):HideHeader()
oSec2:Cell("cPessoa"    ):HideHeader()
oSec2:Cell("cNome"      ):HideHeader()
oSec2:Cell("cCategoria" ):HideHeader()
oSec2:Cell("dEmissao"   ):HideHeader()
oSec2:Cell("dVencimento"):HideHeader()
oSec2:Cell("dVencReal"   ):HideHeader()
oSec2:Cell("nAtraso"     ):HideHeader()		
oSec2:Cell("cTotalFil"   ):HideHeader()
oSec2:Cell("cTotalFil2"  ):HideHeader()
oSec2:Cell("cBanco"      ):HideHeader()
oSec2:Cell("cVendedor"  ):HideHeader()
oSec2:Cell("cFilial"    ):HideHeader()
oSec2:Cell("cVendedor"  ):HideHeader()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Total da Empresa             |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oSec3 := TRSection():New(oReport,STR0036,{cTabela},,,,,,.F.)//"Total Empresa"
oSec3:SetTotalInLine(.F.)
oSec3:SetEditCell(.F.)//Desabilita Edicao

If MV_PAR01 == 2
	TRCell():New(oSec3,"cNumTit"      ,cTabela,RetTitle(cCampo + "_NUM")          ,PesqPict(cTabela,cCampo + "_NUM")      ,TamSX3(cCampo + "_NUM")[1]          ,/*lPixel*/,{|| })
Else
	TRCell():New(oSec3,"cNumTit"      ,cTabela,RetTitle(cCampo + "_NUM")          ,PesqPict(cTabela,cCampo + "_NUM")      ,TamSX3(cCampo + "_NUM")[1]+05      ,/*lPixel*/,{|| })
EndIF
TRCell():New(oSec3,"cParcela"     ,cTabela,RetTitle(cCampo + "_PARCELA")     ,PesqPict(cTabela,cCampo + "_PARCELA")  ,TamSX3(cCampo + "_PARCELA")[1]     ,/*lPixel*/,{|| })
TRCell():New(oSec3,"cSerie"       ,cTabela,RetTitle(cCampo + "_SERIE")        ,PesqPict(cTabela,cCampo + "_SERIE")    ,TamSX3(cCampo + "_SERIE")[1]       ,/*lPixel*/,{|| })
TRCell():New(oSec3,"cTipo"        ,cTabela,RetTitle(cCampo + "_TIPO")         ,PesqPict(cTabela,cCampo + "_TIPO")     ,TamSX3(cCampo + "_TIPO")[1]        ,/*lPixel*/,{|| })
TRCell():New(oSec3,"cPessoa"      ,cTabela,STR0049                              ,PesqPict(cTabela,cCampo + "_PESSOA")   ,TamSX3(cCampo + "_PESSOA")[1]      ,/*lPixel*/,{|| })
TRCell():New(oSec3,"cNome"        ,cTabela,""                                    ,PesqPict(cTabela,cCampo + "_NOME")      ,25                                    ,/*lPixel*/,{|| },,)
TRCell():New(oSec3,"cCategoria"   ,cTabela,RetTitle(cCampo + "_CODCAT")      ,PesqPict(cTabela,cCampo + "_CODCAT")   ,TamSX3(cCampo + "_CODCAT")[1]+03  ,/*lPixel*/,{|| })
TRCell():New(oSec3,"dEmissao"     ,cTabela,RetTitle(cCampo + "_EMISSAO")     ,PesqPict(cTabela,cCampo + "_EMISSAO")  ,TamSX3(cCampo + "_EMISSAO")[1]     ,/*lPixel*/,{||})
TRCell():New(oSec3,"dVencimento"  ,cTabela,RetTitle(cCampo + "_VENCTO")      ,PesqPict(cTabela,cCampo + "_VENCTO")   ,TamSX3(cCampo + "_VENCTO")[1]      ,/*lPixel*/,{||})

//Desabilita o vencimento
If MV_PAR01 == 2
	TRCell():New(oSec3,"dVencReal"    ,cTabela,RetTitle(cCampo + "_VENCREA")      ,PesqPict(cTabela,cCampo + "_VENCREA")  ,TamSX3(cCampo + "_VENCREA")[1]     ,/*lPixel*/,{|| },"RIGHT",,"RIGHT")
	TRCell():New(oSec3,"nAtraso"      ,cTabela,STR0039                               ,/*PICTURE*/                              ,4                                      ,/*lPixel*/,{|| })
Else
	TRCell():New(oSec3,"nAtraso"      ,cTabela,STR0039                               ,/*PICTURE*/                              ,4                                      ,/*lPixel*/,{|| })
	TRCell():New(oSec3,"dVencReal"    ,cTabela,RetTitle(cCampo + "_VENCREA")      ,PesqPict(cTabela,cCampo + "_VENCREA")  ,TamSX3(cCampo + "_VENCREA")[1]     ,/*lPixel*/,{|| },"RIGHT",,"RIGHT")
EndIf

TRCell():New(oSec3,"cTotalEmp"    ,cTabela,RetTitle(cCampo + "_VALOR")        ,PesqPict(cTabela,cCampo + "_VALOR")    ,TamSX3(cCampo + "_VALOR")[1]+3     ,/*lPixel*/,{||nPTotEVal},"RIGHT",,"RIGHT")
TRCell():New(oSec3,"cTotalEmp2"   ,cTabela,RetTitle(cCampo + "_SALDO")        ,PesqPict(cTabela,cCampo + "_SALDO")    ,TamSX3(cCampo + "_SALDO")[1]       ,/*lPixel*/,{||nPTotESal },"RIGHT",,"RIGHT")
TRCell():New(oSec3,"cBanco"       ,cTabela,STR0040                               ,PesqPict(cTabela,cCampo + "_BANCO")    ,TamSX3(cCampo + "_BANCO")[1]+15    ,/*lPixel*/,{||})
TRCell():New(oSec3,"cFilial"      ,cTabela,RetTitle(cCampo + "_FILORIG")      ,PesqPict(cTabela,cCampo + "_FILORIG")  ,TamSX3(cCampo + "_FILORIG")[1]     ,/*lPixel*/,{|| })
TRCell():New(oSec3,"cVendedor"    ,cTabela,STR0041                               ,PesqPict(cTabela,cCampo + "_NUM")      ,TamSX3(cCampo + "_NUM")[1]         ,/*lPixel*/,{|| })
oSec3:Cell("cVendedor"):SetCellBreak(.T.)

oSec3:Cell("cNumTit"    ):HideHeader()
oSec3:Cell("cSerie"     ):HideHeader()
oSec3:Cell("cParcela"   ):HideHeader()
oSec3:Cell("cTipo"      ):HideHeader()
oSec3:Cell("cPessoa"    ):HideHeader()
oSec3:Cell("cNome"      ):HideHeader()
oSec3:Cell("cCategoria" ):HideHeader()
oSec3:Cell("dEmissao"   ):HideHeader()
oSec3:Cell("dVencimento"):HideHeader()
oSec3:Cell("dVencReal"   ):HideHeader()
oSec3:Cell("nAtraso"     ):HideHeader()		
oSec3:Cell("cTotalEmp"   ):HideHeader()
oSec3:Cell("cTotalEmp2"  ):HideHeader()
oSec3:Cell("cBanco"      ):HideHeader()
oSec3:Cell("cVendedor"  ):HideHeader()
oSec3:Cell("cFilial"    ):HideHeader()
oSec3:Cell("cVendedor"  ):HideHeader()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Total Banco                                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oSec4:= TRSection():New(oReport,STR0051,{"SA6"},,,,,,.T.)//"Total Banco"	
oSec4:SetTotalInLine(.F.)

TRCell():New(oSec4,"cNomeBanco"             ,"SA6",RetTitle("A6_NOME")         ,PesqPict("SA6","A6_NOME")  ,TamSX3("A6_NOME")[1]  ,/*lPixel*/,)//"Banco"
TRCell():New(oSec4,"nBancoVal"              ,"SA6",RetTitle(cCampo + "_VALOR"),PesqPict("SE3","E3_BASE")  ,TamSX3("E3_BASE")[1]  ,/*lPixel*/,,"RIGHT",,"RIGHT")//"TOTAL BASE"
TRCell():New(oSec4,"nBancoSal"              ,"SA6",RetTitle(cCampo + "_SALDO"),PesqPict("SE3","E3_COMISS"),TamSX3("E3_COMISS")[1],/*lPixel*/,,"RIGHT",,"RIGHT")//"TOTAL COMISSAO"

If MV_PAR27 == 1
	oSec4:SetTotalText(StrTran (STR0030,":", ""))//"Total Banco"
	TRFunction():New(oSec4:Cell("nBancoVal" ),/*cName*/,"SUM",/*oBreak*/,"",PesqPict("SE3","E3_BASE"  ),/*uFormula*/,.T./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/,/*oParent*/,/*bCondition*/,/*lDisable*/,/*bCanPrint*/)
	TRFunction():New(oSec4:Cell("nBancoSal" ),/*cName*/,"SUM",/*oBreak*/,"",PesqPict("SE3","E3_COMISS"),/*uFormula*/,.T./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/,/*oParent*/,/*bCondition*/,/*lDisable*/,/*bCanPrint*/)
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ "Total Geral"                |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oSec5 := TRSection():New(oReport,STR0052,{cTabela},,,,,,.F.)//"Total Geral"
oSec5:SetTotalInLine(.F.)
oSec5:SetEditCell(.F.)//Desabilita Edicao

If MV_PAR01 == 2
	TRCell():New(oSec5,"cNumTit"      ,cTabela,RetTitle(cCampo + "_NUM")          ,PesqPict(cTabela,cCampo + "_NUM")      ,TamSX3(cCampo + "_NUM")[1]         ,/*lPixel*/,{||})
Else
	TRCell():New(oSec5,"cNumTit"      ,cTabela,RetTitle(cCampo + "_NUM")          ,PesqPict(cTabela,cCampo + "_NUM")      ,TamSX3(cCampo + "_NUM")[1]+05      ,/*lPixel*/,{||})
EndIf

TRCell():New(oSec5,"cParcela"     ,cTabela,RetTitle(cCampo + "_PARCELA")     ,PesqPict(cTabela,cCampo + "_PARCELA")  ,TamSX3(cCampo + "_PARCELA")[1]     ,/*lPixel*/,{||})
TRCell():New(oSec5,"cSerie"       ,cTabela,RetTitle(cCampo + "_SERIE")        ,PesqPict(cTabela,cCampo + "_SERIE")    ,TamSX3(cCampo + "_SERIE")[1]       ,/*lPixel*/,{|| })
TRCell():New(oSec5,"cTipo"        ,cTabela,RetTitle(cCampo + "_TIPO")         ,PesqPict(cTabela,cCampo + "_TIPO")     ,TamSX3(cCampo + "_TIPO")[1]        ,/*lPixel*/,{|| })
TRCell():New(oSec5,"cPessoa"      ,cTabela,STR0049                              ,PesqPict(cTabela,cCampo + "_PESSOA")   ,TamSX3(cCampo + "_PESSOA")[1]      ,/*lPixel*/,{|| })
TRCell():New(oSec5,"cNome"        ,cTabela,""                                    ,PesqPict(cTabela,cCampo + "_NOME")      ,25                                    ,/*lPixel*/,{|| },,)
TRCell():New(oSec5,"cCategoria"   ,cTabela,RetTitle(cCampo + "_CODCAT")      ,PesqPict(cTabela,cCampo + "_CODCAT")   ,TamSX3(cCampo + "_CODCAT")[1]+03   ,/*lPixel*/,{|| })
TRCell():New(oSec5,"dEmissao"     ,cTabela,RetTitle(cCampo + "_EMISSAO")     ,PesqPict(cTabela,cCampo + "_EMISSAO")  ,TamSX3(cCampo + "_EMISSAO")[1]     ,/*lPixel*/,{||})
TRCell():New(oSec5,"dVencimento"  ,cTabela,RetTitle(cCampo + "_VENCTO")      ,PesqPict(cTabela,cCampo + "_VENCTO")   ,TamSX3(cCampo + "_VENCTO")[1]      ,/*lPixel*/,{||})

//Desabilita o vencimento
If MV_PAR01 == 2
	TRCell():New(oSec5,"dVencReal"    ,cTabela,RetTitle(cCampo + "_VENCREA")      ,PesqPict(cTabela,cCampo + "_VENCREA")  ,TamSX3(cCampo + "_VENCREA")[1],/*lPixel*/,{|| },"RIGHT",,"RIGHT")
	TRCell():New(oSec5,"nAtraso"      ,cTabela,STR0039                               ,/*PICTURE*/                              ,4                                  ,/*lPixel*/,{|| })
Else
	TRCell():New(oSec5,"nAtraso"      ,cTabela,STR0039                               ,/*PICTURE*/                              ,4                                  ,/*lPixel*/,{|| })
	TRCell():New(oSec5,"dVencReal"    ,cTabela,RetTitle(cCampo + "_VENCREA")      ,PesqPict(cTabela,cCampo + "_VENCREA"),TamSX3(cCampo + "_VENCREA")[1] ,/*lPixel*/,{|| },"RIGHT",,"RIGHT")
EndIf

TRCell():New(oSec5,"nValor"       ,cTabela,RetTitle(cCampo + "_VALOR")        ,PesqPict(cTabela,cCampo + "_VALOR")    ,TamSX3(cCampo + "_VALOR")[1]+3    ,/*lPixel*/,{||},"RIGHT",,"RIGHT")
TRCell():New(oSec5,"nSaldo"       ,cTabela,RetTitle(cCampo + "_SALDO")        ,PesqPict(cTabela,cCampo + "_SALDO")    ,TamSX3(cCampo + "_SALDO")[1]      ,/*lPixel*/, {||},"RIGHT",,"RIGHT")
TRCell():New(oSec5,"cBanco"       ,cTabela,STR0040                               ,PesqPict(cTabela,cCampo + "_BANCO")    ,TamSX3(cCampo + "_BANCO")[1]+15   ,/*lPixel*/,{||})
TRCell():New(oSec5,"cFilial"      ,cTabela,RetTitle(cCampo + "_FILORIG")     ,PesqPict(cTabela,cCampo + "_FILORIG")  ,TamSX3(cCampo + "_FILORIG")[1]    ,/*lPixel*/,{|| })
TRCell():New(oSec5,"cVendedor"    ,cTabela,STR0041                              ,PesqPict(cTabela,cCampo + "_NUM")      ,TamSX3(cCampo + "_NUM")[1]         ,/*lPixel*/,{|| })
oSec5:Cell("cVendedor"):SetCellBreak(.T.)

oSec5:Cell("cNumTit"      ):HideHeader()
oSec5:Cell("cSerie"       ):HideHeader()
oSec5:Cell("cParcela"     ):HideHeader()
oSec5:Cell("cTipo"        ):HideHeader()
oSec5:Cell("cPessoa"      ):HideHeader()
oSec5:Cell("cNome"        ):HideHeader()
oSec5:Cell("cCategoria"  ):HideHeader()
oSec5:Cell("dEmissao"    ):HideHeader()
oSec5:Cell("dVencimento" ):HideHeader()
oSec5:Cell("dVencReal"   ):HideHeader()
oSec5:Cell("nAtraso"     ):HideHeader()		
oSec5:Cell("nSaldo"      ):HideHeader()
oSec5:Cell("nValor"      ):HideHeader()
oSec5:Cell("cBanco"      ):HideHeader()
oSec5:Cell("cVendedor"   ):HideHeader()
oSec5:Cell("cFilial"     ):HideHeader()
oSec5:Cell("cVendedor"   ):HideHeader()

oSec6:= TRSection():New(oSec1111,RetTitle(cCampo + "_OBSERV"),{""})
oSec6:SetLineStyle(.T.)
oSec6:SetEditCell(.F.)//Desabilita Edicao

TRCell():New(oSec6,"cObservacao"  ,cTabela,RetTitle(cCampo + "_OBSERV")       ,PesqPict(cTabela,cCampo + "_OBSERV")   ,TamSX3(cCampo + "_OBSERV")[1] ,/*lPixel*/,{|| },,.T.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Agrupar por Vendedor                                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oSection7 := TRSection():New(oReport,"Vendedor: ",{"SA1"},,,,,,.F.)//"Vendedor"
oSection7:SetLineStyle(.T.)//Define se imprime as células da seção em linhas

TRCell():New(oSection7,"cVend1"    ,"SE1",RetTitle("E1_VEND1" ),PesqPict("SA1","E1_VEND1"   ),TamSX3("E1_VEND1")[1]   ,/*lPixel*/,)//"Vendedor1"
TRCell():New(oSection7,"cDescri1"  ,"SE1",RetTitle("A1_NOME"  ),PesqPict("SA1","A1_NOME"    ),TamSX3("A1_NOME" )[1]   ,/*lPixel*/,)//"Descrição1"
oSection7:Cell("cDescri1"  ):SetCellBreak(.T.)
TRCell():New(oSection7,"cVend2"    ,"SE1",RetTitle("E1_VEND2" ),PesqPict("SA1","E1_VEND2"   ),TamSX3("E1_VEND2")[1]   ,/*lPixel*/,)//"Vendedor2"
TRCell():New(oSection7,"cDescri2"  ,"SE1",RetTitle("A1_NOME"  ),PesqPict("SA1","A1_NOME"    ),TamSX3("A1_NOME" )[1]   ,/*lPixel*/,)//"Descrição2"
oSection7:Cell("cDescri2"  ):SetCellBreak(.T.)
TRCell():New(oSection7,"cVend3"    ,"SE1",RetTitle("E1_VEND3" ),PesqPict("SA1","E1_VEND3"   ),TamSX3("E1_VEND3")[1]   ,/*lPixel*/,)//"Vendedor3"
TRCell():New(oSection7,"cDescri3"  ,"SE1",RetTitle("A1_NOME"  ),PesqPict("SA1","A1_NOME"    ),TamSX3("A1_NOME" )[1]   ,/*lPixel*/,)//"Descrição1"

Return oReport

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ReportPrintºAutor ³Guilherme Spadaccia º Data ³  25/02/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³Descrição ³Imprime o relatório definido pelo usuario de acordo com as  ³±±
±±³          ³seções/células criadas na função ReportDef definida acima.  ³±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ReportPrint(oReport,nAgrupImp)
Local oSec1      := oReport:Section(1)//Empresa
Local oSec11     := oReport:Section(1):Section(1)//Filial
Local oSec111    := oReport:Section(1):Section(1):Section(1)//Pessoa
Local oSec1111   := oReport:Section(1):Section(1):Section(1):Section(1)//Titulos
Local oSec2      := oReport:Section(2)//Empresa
Local oSec3      := oReport:Section(3)//Empresa
Local oSec4      := oReport:Section(4)//Total Banco
Local oSec5      := oReport:Section(5)//Total Geral
Local oSec11111  := oReport:Section(1):Section(1):Section(1):Section(1):Section(1)//"Observacao"
Local oSec6	   := oReport:Section(6)//Vendedores
Local nContPag   := 0
Local nMoeda     := 0
Local aTotbco    := {}
Local cFilter    := RetFiltro() 
Local cOrdem     := ""
Local cNomPes    := ""
Local dDataVenc  := ""
Local cConta     := ""
Local aInd       := {}
Local cIndex     := ""
Local cFil       := ""
Local lImprime   := .T.
Local bCompara
Local nBancoSal, nBancoVal := 0
Local nPosBco    := 0
Local cNomBco    := ""
Local nCount     := 0
Local nFilTotVal := 0
Local nTotVal    := 0
Local nFilTotSal := 0
Local nTotSal    := 0
Local cBanco     := ""
Local lFilBanco  := .F.
Local oTH
Local nBcoTot := 0
Local nBcoSalTot := 0
Local cAgrup     := ""
Local aArea
Local lVends	   := .T.	//Usado para que os showsets apareçam apenas uma vez
Local lPrint	   := .F.	//Usado para que os agrupamentos não fiquem duplicados
Local cPrint	   := ""  	//Usado para guardar o último agrupamento gerado
Local cCompPrint := ""	//Usado para comparar o último agrupamento gerado
Local lSkip	   := .F.	//Usado para que o "próximo" IF de cFiltro saiba se o Skip é necessário ou não
Local aVendBs    := {}	//Guarda os vendedores da SA1 
Local aVendAux   := {}	//Auxiliar para não alterar o valor de aVendBs
Local aVendRec   := {}	//Guarda os vendedores selecionados pelo cliente no showset
Local cFiltro1   := ""
Local cFiltro2   := ""
Local cFiltro3   := ""
Local nX
Local cVend1     := ""
Local cVend2	   := ""
Local cVend3	   := ""
Local cCompVend1 := "" // Usado para comparar mudança de vendedor 1 após Skip()
Local cCompVend2 := "" // Usado para comparar mudança de vendedor 2 após Skip()
Local cCompVend3 := "" // Usado para comparar mudança de vendedor 3 após Skip()
Local cCompAux   := ""
Local cComp	   := "" // Usado para comparar mudança de agrupamento após Skip()

DbSelectArea("SA6")
DbSetOrder(1)

If nTipoRel == 1
	cTabela := "SE1"
	cCampo := "E1"
	oTH := TableHash():New("SE1")
Else
	cTabela := "SE2"
	cCampo := "E2"
	oTH := TableHash():New("SE2")
EndIf
			
If nAgrupImp <> MV_PAR01
	lImprime   := .F.
EndIf			
			
If lImprime

	If nTipoRel == 2
		oSec1111:Cell("cVendedor"):Disable()
		oSec2:Cell("cVendedor"):Disable()
		oSec3:Cell("cVendedor"):Disable()
		oSec5:Cell("cVendedor"):Disable()
	EndIf

	If MV_PAR01 == 1
		oSec1111:Cell("cPessoa"):Disable()
		oSec1111:Cell("cNome"  ):Disable()
		oSec2:Cell("cPessoa"):Disable()
		oSec2:Cell("cNome"  ):Disable()
		oSec3:Cell("cPessoa"):Disable()
		oSec3:Cell("cNome"  ):Disable()
		oSec5:Cell("cPessoa"):Disable()
		oSec5:Cell("cNome"  ):Disable()
	Else
		oSec1111:Cell("dVencimento"):Disable()
		oSec2:Cell("dVencimento"):Disable()
		oSec3:Cell("dVencimento"):Disable()
		oSec5:Cell("dVencimento"):Disable()
	EndIf
	
	//Desabilita o banco
	If MV_PAR18 == 2   
		oSec1111:Cell("cBanco"):Disable()
		oSec2:Cell("cBanco"):Disable()
		oSec3:Cell("cBanco"):Disable()
		oSec5:Cell("cBanco"):Disable()
	EndIf
		
	//Desabilita o cabeçalho do resumo
	oSec4:Cell("cNomeBanco" ):HideHeader()
	oSec4:Cell("nBancoSal"  ):HideHeader()
	oSec4:Cell("nBancoVal"  ):HideHeader()

	If mv_par01 == 1//agrupamento por clientes
		cOrdem := cCampo+"_FILIAL+"+cCampo+"_NOME+"+cCampo+"_PESSOA+DTOS("+cCampo+"_VENCTO)"
	ElseIf mv_par01 == 2//agrupamento por vencimento
		cOrdem := cCampo+"_FILIAL+DTOS("+cCampo+"_VENCTO)+"+cCampo+"_NOME"
	ElseIf mv_par01 == 3//agrupamento por banco/conta
		cOrdem := cCampo+"_FILIAL+"+cCampo+"_BANCO+"+cCampo+"_AGENCIA+"+cCampo+"_CONTA"
	EndIf
	
	If nTipoRel == 1
		If MV_PAR28 == 2
			cAgrup     := "E1_VEND1"
		EndIf
		If MV_PAR29 == 2 .And. !Empty(cAgrup)
			cAgrup     += "+E1_VEND2"
		ElseIf MV_PAR29 == 2
			cAgrup     := "E1_VEND2"
		EndIf
		If MV_PAR30 == 2 .And. !Empty(cAgrup)
			cAgrup     += "+E1_VEND3"
		ElseIf MV_PAR30 == 2
			cAgrup     := "E1_VEND3"
		EndIf
		If !Empty(cAgrup)
			cOrdem := cOrdem + "+" + cAgrup
		EndIf
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Cria Indice Condicional de SF1 para processar entradas.	 	 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cIndex := CriaTrab(Nil,.F.)
	AADD(aInd,cIndex)
	dbSelectArea(cTabela)
	
	IndRegua(cTabela,cIndex,cOrdem,,cFilter,"Selecionando Registros...")
	
	nIndex := RetIndex(cTabela)
	dbSelectArea(cTabela)
	
	#IFNDEF TOP
		dbSetIndex(cIndex+OrdBagExt())/*/
		dbSetOrder(nIndex+1)
	#ELSE
		If mv_par01 == 1//agrupamento por clientes
			dbSetOrder(2)//cOrdem := cCampo+"_FILIAL+"+cCampo+"_NOME+"+cCampo+"_PESSOA+DTOS("+cCampo+"_VENCTO)"
		ElseIf mv_par01 == 2 //agrupamento por vencimento
			dbSetOrder(4)//cOrdem := cCampo+"_FILIAL+DTOS("+cCampo+"_VENCTO)+"+cCampo+"_NOME"
		Else //agrupamento por Banco
			If cTabela == "SE1"
				dbSetOrder(15)//cOrdem := cCampo+"_BANCO"+cCampo+"_AGENCIA"+cCampo+"_CONTA"
			Else
				dbSetOrder(16)//cOrdem := cCampo+"_BANCO"+cCampo+"_AGENCIA"+cCampo+"_CONTA"
			EndIf
		EndIf/*/
	#ENDIF
	dbSetOrder(nIndex+1)
	SetRegua(LastRec())
	DbGoTop()
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Executa o filtro 	 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oSec1:SetFilter(cFilter)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Desativa os campo que nao seram usados	 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If mv_par01 == 1
		oSec111:Cell("dVencimento"):Disable()
	Else
		oSec111:Cell("cPessoa"):Disable()
		oSec111:Cell("cNome"):Disable()
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Retorna a filial correta de acordo com a filial selecionada nos parametros	  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If MV_PAR19 == 2
		If Empty(cFil)
			(cTabela)->( DbSeek( cFil,.T.) )
			cFil := (cTabela)->&(cCampo+"_FILIAL")
		EndIf
	Else
		cFil := xFilial(cTabela)
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Retorna o nome ou a data de referencia 	 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If mv_par01 == 1
		If Empty(cNomPes)
			cNomPes  := &(cCampo+"_PESSOA")
			bCompara := {|| cNomPes == &(cCampo+"_PESSOA")}
		EndIf
	ElseIf  mv_par01 == 2
		If Empty(dDataVenc)
			dDataVenc := &(cCampo+"_VENCTO")
			bCompara  :=  {|| dDataVenc == &(cCampo+"_VENCTO")}
		EndIf
	Else
		If Empty(cNomPes)
			cConta  := &(cCampo+"_BANCO") + " " + &(cCampo+"_AGENCIA")+ " " + &(cCampo+"_CONTA")
			bCompara := {|| cConta == &(cCampo+"_BANCO") + " " + &(cCampo+"_AGENCIA")+ " " + &(cCampo+"_CONTA")}
		EndIf
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Inicia a impressao do relatorio       	 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	While !(cTabela)->( EOF() )

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Filtro TReport por Banco                 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		SA6->(DbSeek(xFilial("SA6")+ (cTabela)->(&(cCampo+"_BANCO")+&(cCampo+"_AGENCIA")+&(cCampo+"_CONTA"))))
		lFilBanco := IIF(!Empty(oSec4:GetAdvplExp("SA6")),&("SA6->("+oSec4:GetAdvplExp("SA6")+")"),.T.)
		If !lFilBanco
			(cTabela)->(DbSkip())
			Loop
		EndIf			
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Empresa   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÙ
		If nContPag > 0
			oReport:EndPage()
			oReport:SetStartPage(.T.)
		EndIf
		If !Empty(left(&(cCampo+"_FILIAL"),2)) .And. mv_par19 == 2 
			oSec1:Init()
			oSec1:PrintLine()
			oSec1:Finish()
		EndIf
		nContPag += 1
		
		If (MV_PAR28 == 2 .Or. MV_PAR29 == 2 .Or. MV_PAR30 == 2) .AND. lVends .And. nTipoRel == 1
			lVends := .F.
			aArea := GetArea()
			DbSelectArea("SA1")
			DBSetOrder(1)
			DbGoTop()
			DbSeek(xFilial("SA1") + SPACE(6), .T.)
			AADD(aVendBs, {SPACE(6), "TÍTULOS SEM VENDEDOR"})
			While !(EOF()) .AND. SA1->A1_FILIAL == xFilial("SA1") 
				If SA1->A1_VEND == "S"
					AADD(aVendBs, {SA1->A1_PESSOA, A1_NOME})
				EndIf
				SA1->(DbSkip())
			EndDo
			
			If MV_PAR28 == 2
				aVendAux := ACLONE(aVendBs)
				aVendRec := ShowSet(aVendAux, { "Codigo", "Nome"}, "Selecione os Vendedores 1", 1) //Mostrar vendedores para seleção 
				For nX := 1 to LEN(aVendRec)
					cFiltro1 += aVendRec[nX][1] + "|"
				Next
				If Empty(cFiltro1) .Or. cFiltro1 == "      |"
					cFiltro1 := SPACE(6)
				EndIf
				aVendAux := {}
				aVendRec := {}
			EndIf
			If MV_PAR29 == 2
				aVendAux := ACLONE(aVendBs)
				aVendRec := ShowSet(aVendAux, { "Codigo", "Nome"}, "Selecione os Vendedores 2", 1)
				For nX := 1 to LEN(aVendRec)
					cFiltro2 += aVendRec[nX][1] + "|"
				Next
				If Empty(cFiltro2) .Or. cFiltro2 == "      |"
					cFiltro2 := SPACE(6)
				EndIf
				aVendAux := {}
				aVendRec := {}
			EndIf
			If MV_PAR30 == 2
				aVendAux := ACLONE(aVendBs)
				aVendRec := ShowSet(aVendAux, { "Codigo", "Nome"}, "Selecione os Vendedores 3", 1)
				For nX := 1 to LEN(aVendRec)
					cFiltro3 += aVendRec[nX][1] + "|"
				Next
				If Empty(cFiltro3) .Or. cFiltro3 == "      |"
					cFiltro3 := SPACE(6)
				EndIf
			EndIf
			RestArea(aArea)
	
		EndIf		
		
		// *********************************************** //
 		While !(cTabela)->( EOF() ) .And. Substr(cFil,1,2) == Substr(&(cCampo+"_FILIAL"),1,2)
	
			If !Empty(right(&(cCampo+"_FILIAL"),2)) .And. mv_par19 == 2
				//ÚÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Filial    ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÙ
				oSec11:Init()
				oSec11:PrintLine()
				oSec11:Finish()
			EndIf
			
			While !(cTabela)->( EOF() ) .And. cFil == &(cCampo+"_FILIAL")
				nPTotFVal := 0
				nPTotFSal := 0
				
				If Eval(bCompara) //Verifica o campo nome ou vencimento dependendo do agrupamento selecionado
					IF nTipoRel == 1
						lSkip := .T.
						IF !EMPTY(cFiltro1)
							IF !((cTabela)->E1_VEND1 $ cFiltro1)
								If Empty(cFiltro2+cFiltro3)
									(cTabela)->(DbSkip())
									Loop
								EndIf
							Else
								lSkip := .F.
							EndIf
						Else
							If !((cTabela)->E1_VEND1 == SPACE(6)) .And. cFiltro1 == SPACE(6)
								(cTabela)->(DbSkip())
								Loop
							EndIf
						EndIf
						
						If !EMPTY(cFiltro2)
							IF !((cTabela)->E1_VEND2 $ cFiltro2)
								If Empty(cFiltro3)
									(cTabela)->(DbSkip())
									Loop
								EndIf
							Else
								lSkip := .F.
							EndIf
						Else
							If !((cTabela)->E1_VEND2 == SPACE(6)) .And. cFiltro2 == SPACE(6)
								(cTabela)->(DbSkip())
								Loop
							EndIf
						EndIf
						
						If !EMPTY(cFiltro3)
							IF !((cTabela)->E1_VEND3 $ cFiltro3) .And. lSkip
								(cTabela)->(DbSkip())
								Loop
							EndIf
						Else
							If !((cTabela)->E1_VEND3 == SPACE(6)) .And. cFiltro3 == SPACE(6)
								(cTabela)->(DbSkip())
								Loop
							EndIf
						EndIF
					EndIf
					//ÚÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Pessoa    ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÙ
					oSec111:Init()
					oSec111:PrintLine()
					oSec111:Finish()
				EndIf
				
				While !(cTabela)->( EOF() ) .And. Eval(bCompara) .And. cFil == &(cCampo+"_FILIAL")
					IF nTipoRel == 1
						lSkip := .T.
						IF !EMPTY(cFiltro1)
							IF !((cTabela)->E1_VEND1 $ cFiltro1)
								If Empty(cFiltro2+cFiltro3)
									(cTabela)->(DbSkip())
									Loop
								EndIf
							Else
								lSkip := .F.
							EndIf
						Else
							If !((cTabela)->E1_VEND1 == SPACE(6)) .And. cFiltro1 == SPACE(6)
								(cTabela)->(DbSkip())
								Loop
							EndIf
						EndIf
						
						If !EMPTY(cFiltro2)
							IF !((cTabela)->E1_VEND2 $ cFiltro2)
								If Empty(cFiltro3)
									(cTabela)->(DbSkip())
									Loop
								EndIf
							Else
								lSkip := .F.
							EndIf
						Else
							If !((cTabela)->E1_VEND2 == SPACE(6)) .And. cFiltro2 == SPACE(6)
								(cTabela)->(DbSkip())
								Loop
							EndIf
						EndIf
						
						If !EMPTY(cFiltro3)
							IF !((cTabela)->E1_VEND3 $ cFiltro3) .And. lSkip
								(cTabela)->(DbSkip())
								Loop
							EndIf
						Else
							If !((cTabela)->E1_VEND3 == SPACE(6)) .And. cFiltro3 == SPACE(6)
								(cTabela)->(DbSkip())
								Loop
							EndIf
						EndIF
						
						cCompVend1 := (cTabela)->E1_VEND1
						cCompVend2 := (cTabela)->E1_VEND2
						cCompVend3 := (cTabela)->E1_VEND3
						
						oSec6:Cell("cVend1"	 ):Disable()
						oSec6:Cell("cDescri1" ):Disable()
						oSec6:Cell("cVend2"	 ):Disable()
						oSec6:Cell("cDescri2" ):Disable()
						oSec6:Cell("cVend3"	 ):Disable()
						oSec6:Cell("cDescri3" ):Disable()
						If mv_par01 == 1//agrupamento por clientes
							cComp := (cTabela)->(E1_FILIAL+E1_NOME+E1_PESSOA)
						ElseIf mv_par01 == 2//agrupamento por vencimento
							cComp := (cTabela)->(E1_FILIAL+DTOS(E1_VENCTO))
						ElseIf mv_par01 == 3//agrupamento por banco/conta
							cComp := (cTabela)->(E1_FILIAL+E1_BANCO+E1_AGENCIA+E1_CONTA)
						EndIf
						
						If !(cVend1 == cCompVend1 .And. cVend2 == cCompVend2 .And. cVend3 == cCompVend3) .Or. cComp <> cCompAux
							lPrint := .F.
							If !Empty(cFiltro1) .And. !Empty(cFiltro2) .And. !Empty(cFiltro3) //Se todos os cFiltros foram preenchidos == .T.
								If 	cCompVend1 $ cFiltro1 .And. !Empty(cCompVend1)
									oSec6:Cell("cDescri1"):lHeaderVisible:= .F.
									oSec6:Cell("cVend1"	):Enable()
									oSec6:Cell("cDescri1"):Enable()						
									oSec6:Cell("cVend1"	):SetValue(cCompVend1)
									oSec6:Cell("cDescri1"):SetValue(POSICIONE("SA1",1,cCompVend1,"A1_NOME"))
									lPrint := .T.
								EndIf
								If 	cCompVend2 $ cFiltro2 .And. !Empty(cCompVend2)
									oSec6:Cell("cDescri2"):lHeaderVisible:= .F.
									oSec6:Cell("cVend2"	):Enable()
									oSec6:Cell("cDescri2"):Enable()
									oSec6:Cell("cVend2"	):SetValue(cCompVend2)
									oSec6:Cell("cDescri2"):SetValue(POSICIONE("SA1",1,cCompVend2,"A1_NOME"))
									lPrint := .T.
								EndIf
								If 	cCompVend3 $ cFiltro3 .And. !Empty(cCompVend3)
									oSec6:Cell("cDescri3"):lHeaderVisible:= .F.
									oSec6:Cell("cVend3"	):Enable()
									oSec6:Cell("cDescri3"):Enable()
									oSec6:Cell("cVend3"	):SetValue(cCompVend3)
									oSec6:Cell("cDescri3"):SetValue(POSICIONE("SA1",1,cCompVend3,"A1_NOME"))
									lPrint := .T.
								EndIf
							Else //Se um dos cFiltros estiver vazio é feita validação de mudança para cada um dos vendedores
								cPrint := ""
								If 	cCompVend1 $ cFiltro1 .And. !Empty(cCompVend1) .And. (!Empty(cFiltro1) .Or. cFiltro1 == SPACE(6))
									cPrint += "1|"
								EndIf
								If 	cCompVend2 $ cFiltro2 .And. !Empty(cCompVend2) .And. (!Empty(cFiltro2) .Or. cFiltro2 == SPACE(6))
									cPrint += "2|"
								EndIf
								If 	cCompVend3 $ cFiltro3 .And. !Empty(cCompVend3) .And. (!Empty(cFiltro3) .Or. cFiltro3 == SPACE(6))
									cPrint += "3|"
								EndIf
								
								If !(cPrint == cCompPrint) .And. !Empty(cPrint) //Se cPrint mudou e não está vazio
									If "1" $ cPrint
										oSec6:Cell("cDescri1"):lHeaderVisible:= .F.
										oSec6:Cell("cVend1"	):Enable()
										oSec6:Cell("cDescri1"):Enable()
										oSec6:Cell("cVend1"	):SetValue(cCompVend1)
										oSec6:Cell("cDescri1"):SetValue(POSICIONE("SA1",1,cCompVend1,"A1_NOME"))							
										lPrint := .T.
									EndIf
									
									If "2" $ cPrint
										oSec6:Cell("cDescri2"):lHeaderVisible:= .F.
										oSec6:Cell("cVend2"	):Enable()
										oSec6:Cell("cDescri2"):Enable()
										oSec6:Cell("cVend2"	):SetValue(cCompVend2)
										oSec6:Cell("cDescri2"):SetValue(POSICIONE("SA1",1,cCompVend2,"A1_NOME"))	
										lPrint := .T.
									EndIf
								
									If "3" $ cPrint
										oSec6:Cell("cDescri3"):lHeaderVisible:= .F.
										oSec6:Cell("cVend3"	):Enable()
										oSec6:Cell("cDescri3"):Enable()
										oSec6:Cell("cVend3"	):SetValue(cCompVend3)
										oSec6:Cell("cDescri3"):SetValue(POSICIONE("SA1",1,cCompVend3,"A1_NOME"))
										lPrint := .T.
									EndIf
									cCompPrint := cPrint
								EndIf
							EndIf
										
							If lPrint
								oSec6:Init()
								oSec6:PrintLine()
								oSec6:Finish()
								
								cVend1   := cCompVend1
								cVend2   := cCompVend2
								cVend3   := cCompVend3
								cCompAux := cComp
							EndIf
						EndIf
					EndIf						
					oSec1111:Init()
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Titulos   ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÙ
					nMoeda := Max(Val(&(cCampo+"_MOEDA")),1) 
					If mv_par08 == 1
						nPValor  :=  xMoeda(SmTitValor(oTH),nMoeda,MV_PAR06,dDataBase())
						nPSaldo  :=  xMoeda(SmTitSaldo(oTH),nMoeda,MV_PAR06,dDataBase())
						nPTotFVal += nPValor
						nPTotFSal += nPSaldo
						nPTotEVal += nPValor
						nPTotESal += nPSaldo
						nFilTotVal+= nPValor
						nFilTotSal+= nPSaldo
						nTotVal   += nPSaldo //Total Geral Saldo
						nTotSal   += nPValor //Total Geral Valor
					Else
						nPValor  :=  xMoeda(SmTitValor(oTH),nMoeda,MV_PAR06,oTH:Get("VENCREA"))
						nPSaldo  :=  xMoeda(SmTitSaldo(oTH),nMoeda,MV_PAR06,oTH:Get("VENCREA"))
						nPTotFVal += nPValor
						nPTotFSal += nPSaldo
						nPTotEVal += nPValor
						nPTotESal += nPSaldo
						nFilTotVal+= nPValor
						nFilTotSal+= nPSaldo
						nTotVal   += nPSaldo //Total Geral Valor
						nTotSal   += nPValor //Total Geral Saldo
					EndIf

					//Grava no array os dados do Banco
				 	If MV_PAR18 == 1
				 		cBanco := (cTabela)->(&(cCampo+"_BANCO")+&(cCampo+"_AGENCIA")+&(cCampo+"_CONTA"))
				 		cNomBco := RTRIM(Posicione("SA6",1,cBanco,"A6_NOME"))+"("+AllTrim((cTabela)->&(cCampo+"_CONTA"))+")"

				 		nPosBco := Ascan( aTotbco, { |x| x[1] == &(cCampo+"_BANCO")+&(cCampo+"_CONTA") } )

						If nPosBco == 0
							Aadd(aTotbco,{ (cTabela)->(&(cCampo+"_BANCO")+&(cCampo+"_CONTA")), cNomBco , nPValor,nPSaldo,cBanco} )
						Else
							aTotBco[nPosBco,3] += nPValor
							aTotBco[nPosBco,4] += nPSaldo
						EndIf
					EndIf

				    If MV_PAR07 == 2
				       If nMoeda != MV_PAR06
				          DbSkip()
				          Loop
				       EndIf
				    EndIf
				    oSec1111:PrintLine()
					If !Empty(&(cCampo+"_OBSERV")) .And. MV_PAR13 == 1
				    	oSec11111:Cell("cObservacao"):Enable()
				      	oSec11111:Init()
					   	oSec11111:Cell("cObservacao"):SetValue(&(cCampo+"_OBSERV"))
					    
					    oSec11111:PrintLine()
					    oSec11111:Finish()
					 Else
					 	oSec11111:Cell("cObservacao"):Disable()
					 EndIf
					(cTabela)->( DbSkip())	
				EndDo
				cNomPes   := &(cCampo+"_PESSOA")
				dDataVenc := &(cCampo+"_VENCTO")
				cConta    := &(cCampo+"_BANCO") + " " + &(cCampo+"_AGENCIA")+ " " + &(cCampo+"_CONTA")
				oSec1111:Finish()
			EndDo
			cFil := Substr(cFil,1,2) + Substr(&(cCampo+"_FILIAL"),3,2)
			DbSkip(-1)//volta um registro para verificar qual a filial do ultimo registro
			If !Empty(right(&(cCampo+"_FILIAL"),2)) .And. mv_par19 == 2
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Total da Filal   ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				oSec2:Init()
				oReport:PrintText(STR0035+" - "+ cPCodFil,oReport:Row()+30)
				If oReport:nDevice == 4 .And. !oReport:lEmptyLineExcel
					oSec2:lEnabled:=.F.
				EndIf
				oSec2:Cell("cTotalFil" ):SetValue(nFilTotSal)
				oSec2:Cell("cTotalFil2"):SetValue(nFilTotVal)
				
				//Limpa as variveis da Filial
				nFilTotSal := 0
				nFilTotVal := 0						
					
				oSec2:PrintLine()
				oSec2:Finish()
			EndIf
			DbSkip()
		EndDo
		cFil := &(cCampo+"_FILIAL")
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Total da Empresa ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If MV_PAR19 == 2
			oSec3:Init()
			oReport:PrintText(STR0036 +" - "+ cPCodEmp,oReport:Row()+30)
			If oReport:nDevice == 4 .And. !oReport:lEmptyLineExcel
				oSec3:lEnabled:=.F.
			EndIf
			oSec3:PrintLine()
			oSec3:Finish()
			nPTotEVal  := 0
			nPTotESal  := 0
			
			//Limpa as variaveis da Filial
			nFilTotSal := 0
			nFilTotVal := 0	
		EndIf
	EndDo

	//Total Geral
	If MV_PAR27 == 2   
		oSec1111:Init()
		oSec1111:Cell("cNumTit"):SetValue("")
		oSec1111:Cell("cParcela"):SetValue("")
		oSec1111:Cell("cSerie"):SetValue("")
		oSec1111:Cell("cTipo"):SetValue("")
		oSec1111:Cell("cPessoa"):SetValue("")
		oSec1111:Cell("cNome"  ):SetValue("")
		oSec1111:Cell("cCategoria"  ):SetValue("")
		oSec1111:Cell("dEmissao"    ):SetValue(nil)
		oSec1111:Cell("dVencimento"  ):SetValue(nil)
		oSec1111:Cell("dVencReal"):SetValue(nil)
		oSec1111:Cell("nAtraso"   ):SetValue(nil)
		oSec1111:Cell("nAtraso"    ):SetValue(nil)
		oSec1111:Cell("dVencReal" ):SetValue(nil)
		oSec1111:Cell("cBanco"    ):SetValue("")
		oSec1111:Cell("cFilial"   ):SetValue("")
		oSec1111:Cell("cVendedor" ):SetValue("")
		oSec1111:Cell("nValor" ):SetValue(nTotSal)
		oSec1111:Cell("nSaldo" ):SetValue(nTotVal)
		oSec1111:PrintLine()
		oSec1111:Finish()
	else
		oSec5:Init()
		oReport:PrintText(STR0052,oReport:Row()+30)
		oSec5:Cell("nValor" ):SetValue(nTotSal)
		oSec5:Cell("nSaldo" ):SetValue(nTotVal)
		oSec5:PrintLine()
		oSec5:Finish()
	endif
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Imprime Total Banco  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If MV_PAR18 == 1
		oSec1111:Cell("cNumTit"      ):lHeaderVisible:= .F.
		oSec1111:Cell("cSerie"       ):lHeaderVisible:= .F.
		oSec1111:Cell("cParcela"     ):lHeaderVisible:= .F.
		oSec1111:Cell("cTipo"        ):lHeaderVisible:= .F.
		oSec1111:Cell("cPessoa"      ):lHeaderVisible:= .F.
		oSec1111:Cell("cNome"        ):lHeaderVisible:= .F.
		oSec1111:Cell("cCategoria"  ):lHeaderVisible:= .F.
		oSec1111:Cell("dEmissao"    ):lHeaderVisible:= .F.
		oSec1111:Cell("dVencimento" ):lHeaderVisible:= .F.
		oSec1111:Cell("dVencReal"   ):lHeaderVisible:= .F.
		oSec1111:Cell("nAtraso"     ):lHeaderVisible:= .F.		
		oSec1111:Cell("nValor"      ):lHeaderVisible:= .F.
		oSec1111:Cell("nSaldo"      ):lHeaderVisible:= .F.
		oSec1111:Cell("cBanco"      ):lHeaderVisible:= .F.
		oSec1111:Cell("cVendedor"   ):lHeaderVisible:= .F.
		oSec1111:Cell("cFilial"     ):lHeaderVisible:= .F.
		oSec1111:Cell("cVendedor"   ):lHeaderVisible:= .F.
	
		oSec4:Cell("cNomeBanco" ):ShowHeader()
		oSec4:Cell("nBancoSal"  ):ShowHeader()
		oSec4:Cell("nBancoVal"  ):ShowHeader()

		//Fim da Página
		oReport:EndPage()
		//Nova Página
		oReport:SetStartPage(.T.)

		oSec4:Init()		
		For nCount := 1 To Len(aTotBco)
			If MV_PAR27 == 1
				TRPosition():New(oSec4,"SA6",1,{|| xFilial( "SA6" )+aTotBco[nCount,5]})
			EndIf
			oSec4:Cell("cNomeBanco"):SetValue(aTotBco[nCount,2])
			oSec4:Cell("nBancoVal" ):SetValue(aTotBco[nCount,3])
			nBcoTot += aTotBco[nCount,3]
			oSec4:Cell("nBancoSal" ):SetValue(aTotBco[nCount,4])
			nBcoSalTot += aTotBco[nCount,4]
			oSec4:PrintLine()
		Next nCount
		If MV_PAR27 == 2   
			oReport:ThinLine()	
			oSec4:Cell("cNomeBanco"):SetValue("Total Geral: ")
			oSec4:Cell("nBancoVal"):SetValue(nBcoTot)
			oSec4:Cell("nBancoSal"  ):SetValue(nBcoSalTot)
			oSec4:PrintLine()
		EndIf
		oSec4:Finish()
	EndIf                         

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Limpa o Incicie criado ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	(cTabela)->( DbClearFilter() )
	RetIndex(cTabela)
	FErase( cIndex+OrdBagExt())
Else
	MsgAlert(STR0046,STR0047)//"O parâmetro MV_PAR01 (Agrupar por) não pode ser alterado na tela de impressão!"
	oReport:CancelPrint()//Cancela a impressão do relatório	
EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ sm1c190  ³ Autor ³ Wellington A Santos   ³ Data ³25/10/2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Titulos a Pagar/ a Receber por venc/Pessoa                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ FIRST                                                      ³±±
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
Function sm1c190()

sm1c180(2)
                 
Return



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ sm1c180  ³ Autor ³ Wellington A Santos   ³ Data ³25/10/2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Titulos a Pagar/ a Receber por venc/Pessoa                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ FIRST                                                      ³±±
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
Static Function C180IMP(lEnd,nTipo)

Local nLin      := 80             
Local nValor    := 0
Local nSaldo    := 0
Local nMoeda    := 0
Local nTotVal   := 0
Local nTotSal   := 0
Local nQueVal   := 0
Local nQueSal   := 0
Local nBcoVal   := 0
Local nBcoSal   := 0
Local aTotBco   := {}
Local cBcoAtu   := ""
Local cConAtu   := ""
Local cTConta   := ""
Local lPriVez   := .T. 		// Primeira passagem pelo while
Local cMascNat  := GetMv("MV_MASCNAT")
Local nTotMasc  := 0      	// Tamanho total da mascara
Local nI        := 0
Local nPos      := 0	// Auxiliar
Local aNiveis	:= {}		// Array dos niveis
Local oSetPrint := GetObjPrinter()
Local cFilter   := ""
Local mQuebra 
Local cTNatur   := ""
Local nTValor   := 0
Local nTSaldo   := 0
Local cTNum     := ""
Local cTParcel  := ""
Local cTSerie   := ""
Local cTNome    := ""
Local dTEmiss   := ctoD("")
Local dTVencto  := ctoD("")
Local dTVencRe  := ctoD("")
Local cTFilOri  := ""
Local cTCodCt   := ""
Local cTBanco   := ""
Local cTAgenc   := ""
Local cTVend    := ""
Local nCount    := 0
Local cNomBco   := ""
Local cTPessoa  := ""
Local cTTipo    := ""
Local cAgrEmp   := "" // Agrupamento da empresa
Local cAgrFil   := "" // Agrupamento da filial
Local cEmpBak   := cEmpAnt
Local cFilBak   := cFilAnt
Local nEmpVal   := 0  // Valor total da empresa
Local nEmpSal   := 0  // Saldo total da empresa
Local nFilVal   := 0  // Valor total da empresa
Local nFilSal   := 0  // Saldo total da empresa
Local aAreaXX1  := XX1->( GetArea() )
Local aAreaXX2  := XX2->( GetArea() )
Local nColTotal, nColVal, nColSal, nColTotFil := 0
Local cFil,cEof := ""   

Private cFilRel := ""
Private cQuebra := ""
                                  
// variavel nTipo indica qual relatorio deve ser utilizado
// nTipo  == 1  a Receber
// nTipo  == 2  a pagar


If nTipo == 1
	cAliasRel := "SE1"
	oTH := TableHash():New("SE1")

	dbSelectArea(cAliasRel)
	If mv_par01 == 1//agrupamento por clientes
		cOrdem := "E1_FILIAL+E1_NOME+E1_PESSOA+DTOS(E1_VENCTO)"
	ElseIf mv_par01 == 2//agrupamento por vencimento
		cOrdem := "E1_FILIAL+DTOS(E1_VENCTO)+E1_NOME"
	ElseIf mv_par01 == 3 // agrupamento por banco
		cOrdem := "E1_FILIAL+E1_BANCO+E1_AGENCIA+E1_CONTA"
	EndIf
	
	If MV_PAR19 == 2 
		cFilter :=  SmFiltrFil(mv_par20, mv_par21, "SE1")
	Else
		cFilter := 	" E1_FILIAL == '" + xFilial("SE1") + "' .And. "
	EndIf
	cFilter +=  " DtoS(E1_VENCREA) >= '" + Dtos(mv_par04) + "' .And. Dtos(E1_VENCREA) <= '" + Dtos(mv_par05) + "' .And. "
	cFilter +=  " DtoS(E1_EMISSAO) >= '" + Dtos(mv_par02) + "' .And. Dtos(E1_EMISSAO) <= '" + Dtos(mv_par03) + "' .And. "
	cFilter +=  " E1_CODCAT  >= '" + mv_par09 + "' .And. E1_CODCAT  <= '" + mv_par10 + "' .And. "
	cFilter +=  " E1_FILORIG >= '" + mv_par11 + "' .And. E1_FILORIG <= '" + mv_par12 + "' .And. "
	cFilter +=  " E1_PESSOA  >= '" + mv_par14 + "' .And. E1_PESSOA  <= '" + mv_par15 + "' .And. "
	cFilter +=  " E1_SALDO   > 0 .And. "
	cFilter +=  " E1_TIPO    >= '" + mv_par16 + "' .And. E1_TIPO    <= '" + mv_par17 + "'" 
	//cFilter +=  "E1_TIPO <> 'A'" //Títulos de RA não devem ser impressos, pois já geraram financeiro
    
    If !Empty(MV_PAR22) 
		cFilter += " .And. E1_BANCO == '" + MV_PAR22 + "' .And. E1_AGENCIA == '" + MV_PAR23 + "' .And. E1_CONTA == '" + MV_PAR24 + "'"
    EndIf
	
ElseIf nTipo == 2    
	cAliasRel := "SE2"
	oTH := TableHash():New("SE2")

	dbSelectArea(cAliasRel)
	If mv_par01 == 1//agrupamento por clientes
		cOrdem := "E2_FILIAL+E2_NOME+E2_PESSOA+DTOS(E2_VENCTO)"
	ElseIf mv_par01 == 2//agrupamento por vencimento
		cOrdem := "E2_FILIAL+DTOS(E2_VENCTO)+E2_NOME"
	ElseIf mv_par01 == 3 // agrupamento por banco
		cOrdem := "E2_FILIAL+E2_BANCO+E2_AGENCIA+E2_CONTA"
	EndIf

	If MV_PAR19 == 2 
		cFilter :=  SmFiltrFil(mv_par20, mv_par21, "SE2")
	Else
		cFilter := 	" E2_FILIAL == '" + xFilial("SE2") + "' .And. "	    	
	EndIf	
	cFilter +=  " DtoS(E2_VENCREA) >= '" + Dtos(mv_par04) + "' .And. Dtos(E2_VENCREA) <= '" + Dtos(mv_par05) + "' .And. "
	cFilter +=  " DtoS(E2_EMISSAO) >= '" + Dtos(mv_par02) + "' .And. Dtos(E2_EMISSAO) <= '" + Dtos(mv_par03) + "' .And. "
	cFilter +=  " E2_CODCAT  >= '" + mv_par09 + "' .And. E2_CODCAT  <= '" + mv_par10 + "' .And. "
	cFilter +=  " E2_FILORIG >= '" + MV_PAR11 + "' .And. E2_FILORIG <= '" + MV_PAR12 + "' .And. "
	cFilter +=  " E2_PESSOA  >= '" + mv_par14 + "' .And. E2_PESSOA  <= '" + mv_par15 + "' .And. "
	cFilter +=  " E2_SALDO > 0 .And. "
	cFilter +=  " E2_TIPO    >= '" + mv_par16 + "' .And. E2_TIPO    <= '" + mv_par17 + "'" 
	//cFilter +=  "E2_TIPO <> 'B'" //Títulos de PA não devem ser impressos, pois já geraram financeiro 	
	
	If !Empty(MV_PAR22) 
		cFilter += " .And. E2_BANCO == '" + MV_PAR22 + "' .And. E2_AGENCIA == '" + MV_PAR23 + "' .And. E2_CONTA == '" + MV_PAR24 + "'"
	EndIf

EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria Indice Condicional de SF1 para processar entradas.	 	  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

aInd := {}
cIndex := CriaTrab(Nil,.F.)
AADD(aInd,cIndex)
dbSelectArea(cAliasRel)

IndRegua(cAliasRel,cIndex,cOrdem,,cFilter,"Seleccionando Registros...")

nIndex := RetIndex(cAliasRel)
dbSelectArea(cAliasRel)

#IFNDEF TOP
	dbSetIndex(cIndex+OrdBagExt())
	dbSetOrder(nIndex+1)
#ELSE
	If mv_par01 == 1//agrupamento por clientes
		dbSetOrder(2)//cOrdem := cCampo+"_FILIAL+"+cCampo+"_NOME+"+cCampo+"_PESSOA+DTOS("+cCampo+"_VENCTO)"
	ElseIf mv_par01 == 2 //agrupamento por vencimento
		dbSetOrder(4)//cOrdem := cCampo+"_FILIAL+DTOS("+cCampo+"_VENCTO)+"+cCampo+"_NOME"
	Else //agrupamento por Banco
		If cAliasRel == "SE1"
			dbSetOrder(15)//cOrdem := cCampo+"_BANCO"+cCampo+"_AGENCIA"+cCampo+"_CONTA"
		Else
			dbSetOrder(16)//cOrdem := cCampo+"_BANCO"+cCampo+"_AGENCIA"+cCampo+"_CONTA"
		EndIf
	EndIf
#ENDIF
dbGoTop()


oSetPrint:SendPrtInfo()
nQueVal := 0                      
nQueSal := 0                                   
nTotVal := 0                      
nTotSal := 0
If mv_par01 == 1
	If nTipo == 1
		cQuebra := SE1->E1_FILIAL+SE1->E1_PESSOA
		mQuebra := " cQuebra == SE1->E1_FILIAL+SE1->E1_PESSOA "
		cFil 	:= "SE1->E1_FILIAL"
		cEof 	:= "SE1->(Eof())"
	ElseIf nTipo == 2
		cQuebra := SE2->E2_FILIAL+SE2->E2_PESSOA
		mQuebra := " cQuebra == SE2->E2_FILIAL+SE2->E2_PESSOA "
		cFil 	:= "SE2->E2_FILIAL"
		cEof 	:= "SE2->(Eof())"
	EndIf
ElseIf mv_par01 == 2
	If nTipo == 1
		cQuebra := SE1->E1_FILIAL+dToC(SE1->E1_VENCTO)
		mQuebra := " cQuebra == SE1->E1_FILIAL+dToC(SE1->E1_VENCTO) "
		cFil 	:= "SE1->E1_FILIAL"
		cEof 	:= "SE1->(Eof())"
	ElseIf nTipo == 2
		cQuebra := SE2->E2_FILIAL+dToC(SE2->E2_VENCTO)
		mQuebra := " cQuebra == SE2->E2_FILIAL+dToC(SE2->E2_VENCTO) "
		cFil 	:= "SE2->E2_FILIAL" 		
		cEof 	:= "SE2->(Eof())"
	EndIf
ElseIf mv_par01 == 3
	If nTipo == 1
		cQuebra := SE1->E1_FILIAL+SE1->E1_BANCO+SE1->E1_AGENCIA+SE1->E1_CONTA
		mQuebra := " cQuebra == SE1->E1_FILIAL+SE1->E1_BANCO+SE1->E1_AGENCIA+SE1->E1_CONTA "
		cFil 	:= "SE1->E1_FILIAL"
		cEof 	:= "SE1->(Eof())"
	ElseIf nTipo == 2
		cQuebra := SE2->E2_FILIAL+SE2->E2_BANCO+SE2->E2_AGENCIA+SE2->E2_CONTA
		mQuebra := " cQuebra == SE2->E2_FILIAL+SE2->E2_BANCO+SE2->E2_AGENCIA+SE2->E2_CONTA "
		cFil 	:= "SE2->E2_FILIAL" 		
		cEof 	:= "SE2->(Eof())"
	EndIf
EndIf

While (cAliasRel)-> ( !Eof() ) .And. !lEnd

   If nLin > 45 .Or. ;//Sim
		(MV_PAR19 == 2 .And. ;// SIM  
		!Empty(cAgrEmp).And. !&cEof .And. (cAgrEmp <> Left(&cFil,2)))
		
		If 	MV_PAR13 == 1					 
			If mv_par01 == 1//por clientes
				If nTipo == 1//contas a receber
					If mv_par18 == 1
						nLin := Cabec(,STR0020,STR0023,"sm1c180")+1
					Else
						nLin := Cabec(,STR0031,STR0023,"sm1c180")+1
					EndIf
				ElseIf nTipo == 2//por a pagar
					If mv_par18 == 1
						nLin := Cabec(,STR0025,STR0023,"sm1c180")+1
					Else 
						nLin := Cabec(,STR0032,STR0023,"sm1c180")+1
					EndIf
				EndIf
			Else//por vencimento
				If nTipo == 1//contas a receber
					If mv_par18 == 1
						nLin := Cabec(,STR0024,STR0023,"sm1c180")+1
					Else
						nLin := Cabec(,STR0033,STR0023,"sm1c180")+1
					EndIf
				ElseIf nTipo == 2//por a pagar
					If mv_par18 == 1
						nLin := Cabec(,STR0026,STR0023,"sm1c180")+1
	   				Else
						nLin := Cabec(,STR0034,STR0023,"sm1c180")+1
   					EndIf
				EndIf
			EndIf
		Else // No
			If mv_par01 == 1//por clientes
				If nTipo == 1//contas a receber
					If mv_par18 == 1
						nLin := Cabec(,STR0020,"","sm1c180")+1
					Else
						nLin := Cabec(,STR0031,"","sm1c180")+1
					EndIf
				ElseIf nTipo == 2//por a pagar
					If mv_par18 == 1
						nLin := Cabec(,STR0025,"","sm1c180")+1
					Else
						nLin := Cabec(,STR0032,"","sm1c180")+1
					EndIf
				EndIf
			Else//por vencimento
				If nTipo == 1//contas a receber
					If mv_par18 == 1
						nLin := Cabec(,STR0024,"","sm1c180")+1
					Else
						nLin := Cabec(,STR0033,"","sm1c180")+1
					EndIf
				ElseIf nTipo == 2//por a pagar
					If mv_par18 == 1
						nLin := Cabec(,STR0026,"","sm1c180")+1
					Else
						nLin := Cabec(,STR0033,"","sm1c180")+1
					EndIf
				EndIf
			EndIf
		EndIf
	EndIf
	If MV_PAR19 == 2
		If cAgrEmp <> Left(&cFil,2) 
			cAgrEmp   := Left(&cFil,2)
			cEmpAnt   := cAgrEmp //Altera empresa corrente
			cAliasEsp := GetAliasEsp() //Variável Pública que conterá todas as tabelas específicas do First 
			nEmpVal   := 0
			nEmpSal	  := 0
			cAgrFil	  := ""
				
			@ nLin,001 PSay STR0037 + cAgrEmp + "-" + Posicione("XX1", 1, Left(&cFil,2), "XX1_DESC")
			nLin++
		EndIf
				
		If !Empty(Right(&cFil,2))
			If  cAgrEmp+cAgrFil <> &cFil 
				cAgrFil := Right(&cFil,2)
				cFilAnt := cAgrEmp+cAgrFil//Altera filial corrente 
				nFilVal := 0
				nFilSal := 0
				DbSelectArea("XX2")
				DbSetOrder(1)
				
				If DbSeek(&cFil)
					@ nLin,004 PSay STR0038 + cAgrFil + "-" + XX2_DSCFIL
				EndIf
				nLin++
			EndIf
			DbSelectArea(cAliasRel)
		EndIf
	EndIf
	
	If nTipo == 1
		cPessoa := SE1->E1_PESSOA
	Else
		cPessoa := SE2->E2_PESSOA
	EndIf
	If mv_par01 == 1

		SA1->( DbSeek(xFilial("SA1") + cPessoa ) ) 
		@ nLin,019 Psay STR0005 + ":  " + SA1->A1_PESSOA  + " - " +  SA1->A1_NOME // "Pessoa"
	ElseIf mv_par01 == 2
		@ nLin,019 Psay STR0007 + ":  " + Right(cQuebra,8) // "Vencimento"
	ElseIf mv_par01 == 3
		If nTipo == 1
			cTBanco := SE1->E1_BANCO
			cTAgenc := SE1->E1_AGENCIA
			cTConta := SE1->E1_CONTA
		ElseIf nTipo == 2    
			cTBanco := SE2->E2_BANCO
			cTAgenc := SE2->E2_AGENCIA
			cTConta := SE2->E2_CONTA
		EndIf
		DbSelectArea("SA6")
		SA6->( DbSetOrder(1) )
		SA6->( DbSeek( xFilial("SA6") + cTBanco +cTAgenc + cTConta) ) 
		cNomBco := RTRIM(SA6->A6_NOME)+"("+AllTrim(cTConta)+")"
		@ nLin,019 Psay STR0040 + ":  " + RTRIM(SA6->A6_NOME)+"("+AllTrim(cTConta)+")" // "Banco"
	EndIf
	nLin++
	@ nLin,000 Psay __PrtThinLine() 
	nLin++
	While (cAliasRel)-> ( !Eof() ) .And. &mQuebra .And. !lEnd
		If nTipo == 1
		  	cTNatur := SE1->E1_CODCAT
			nTValor := SmTitValor(oTH)
			nTSaldo := SmTitSaldo(oTH)
			cTNum   := SE1->E1_NUM
			cTParcel:= SE1->E1_PARCELA
			cTSerie := SE1->E1_SERIE
			cTNome  := Substr(SE1->E1_NOME,1,30)
			dTEmiss := SE1->E1_EMISSAO
			dTVencto:= SE1->E1_VENCTO
			dTVencRe:= SE1->E1_VENCREA
			cTFilOri:= SE1->E1_FILORIG
			nMoeda  := Max(Val(SE1->E1_MOEDA),1)
			cTCodCt := SE1->E1_CODCAT
			cTBanco := SE1->E1_BANCO
			cTAgenc := SE1->E1_AGENCIA
			cTConta := SE1->E1_CONTA
			cTPessoa:= SE1->E1_PESSOA
			cTTipo  := SE1->E1_TIPO
			DbSelectArea("SF2")
			SF2->( DbSetOrder(1) ) 
			If SF2->( DbSeek(xFilial("SF2")+(cAliasRel)->(E1_NUM+E1_SERIE+E1_PESSOA) ) )
				cTVend  := AllTrim(SF2->F2_VEND1)
			EndIf

		ElseIf nTipo == 2    
		  	cTNatur := SE2->E2_CODCAT
			nTValor := SmTitValor(oTH)
			nTSaldo := SmTitSaldo(oTH)
			cTNum   := SE2->E2_NUM
			cTParcel:= SE2->E2_PARCELA
			cTSerie := SE2->E2_SERIE
			cTNome  := Substr(SE2->E2_NOME,1,30)
			dTEmiss := SE2->E2_EMISSAO
			dTVencto:= SE2->E2_VENCTO
			dTVencRe:= SE2->E2_VENCREA
			cTFilOri:= SE2->E2_FILORIG
			nMoeda  := Max(Val(SE2->E2_MOEDA),1)
			cTCodCt := SE2->E2_CODCAT
			cTBanco := SE2->E2_BANCO
			cTAgenc := SE2->E2_AGENCIA
			cTConta := SE2->E2_CONTA
			cTPessoa:= SE2->E2_PESSOA
			cTTipo  := SE2->E2_TIPO
		EndIf
		DbSelectArea("SA6")
		SA6->( DbSetOrder(1) )
		SA6->( DbSeek( xFilial("SA6") + cTBanco +cTAgenc + cTConta) ) 
		cNomBco := RTRIM(SA6->A6_NOME)+"("+AllTrim(cTConta)+")"
	    If MV_PAR07 == 2
	       If nMoeda != MV_PAR06
	          dbSkip()
	          Loop
	       EndIf
	    EndIf
		
		If nLin > 60
			If MV_PAR13 == 1 //Sim
				If mv_par01 == 1//por clientes
					If nTipo == 1//contas a receber
						If mv_par18 == 1
							nLin := Cabec(,STR0020,STR0023,"sm1c180")+1
						Else
							nLin := Cabec(,STR0031,STR0023,"sm1c180")+1
						EndIf
					ElseIf nTipo == 2//por a pagar
						If mv_par18 == 1
							nLin := Cabec(,STR0025,STR0023,"sm1c180")+1
						Else 
							nLin := Cabec(,STR0032,STR0023,"sm1c180")+1
						EndIf
					EndIf
				Else//por vencimento
					If nTipo == 1//contas a receber
						If mv_par18 == 1
							nLin := Cabec(,STR0024,STR0023,"sm1c180")+1
						Else
							nLin := Cabec(,STR0033,STR0023,"sm1c180")+1
						EndIf
					ElseIf nTipo == 2//por a pagar
						If mv_par18 == 1
							nLin := Cabec(,STR0026,STR0023,"sm1c180")+1
		   				Else
							nLin := Cabec(,STR0034,STR0023,"sm1c180")+1
		   				EndIf
					EndIf
				EndIf
			Else // No
				If mv_par01 == 1//por clientes
					If nTipo == 1//contas a receber
						If mv_par18 == 1
							nLin := Cabec(,STR0020,"","sm1c180")+1
						Else
							nLin := Cabec(,STR0031,"","sm1c180")+1
						EndIf
					ElseIf nTipo == 2//por a pagar
						If mv_par18 == 1
							nLin := Cabec(,STR0025,"","sm1c180")+1
						Else
							nLin := Cabec(,STR0032,"","sm1c180")+1
						EndIf
					EndIf
				Else//por vencimento
					If nTipo == 1//contas a receber
						If mv_par18 == 1
							nLin := Cabec(,STR0024,"","sm1c180")+1
						Else
							nLin := Cabec(,STR0033,"","sm1c180")+1
						EndIf
					ElseIf nTipo == 2//por a pagar
						If mv_par18 == 1
							nLin := Cabec(,STR0026,"","sm1c180")+1
						Else
							nLin := Cabec(,STR0033,"","sm1c180")+1
						EndIf
					EndIf
				EndIf
			EndIf	    
		EndIf
		If mv_par08 == 1
			nValor  :=  xMoeda(nTValor,nMoeda,MV_PAR06,dDataBase())
			nSaldo  :=  xMoeda(nTSaldo,nMoeda,MV_PAR06,dDataBase())
		Else
			nValor  :=  xMoeda(nTValor,nMoeda,MV_PAR06,dTVencRe)
			nSaldo  :=  xMoeda(nTSaldo,nMoeda,MV_PAR06,dTVencRe)
		EndIf

		If mv_par18 == 1
	 		nPosBco := Ascan( aTotbco, { |x| x[1] == cTBanco+cTConta } )
			If nPosBco == 0
	
				Aadd(aTotbco,{ cTBanco+cTConta, cNomBco , nValor,nSaldo } )
			Else
				aTotBco[nPosBco,3] += nValor
				aTotBco[nPosBco,4] += nSaldo
			EndIf
		EndIf
		If mv_par01 == 1
			//mv_par01 == 1 por cliente
			//Numero Parc Serie Tipo  Categoria      Emissao      Vencto.     Atrazo  Vencto.Real              Valor                  Saldo  Banco/Conta                                          Fil.Origem  Vendedor
			//XXXXXX  XXX   XXX XXX   XXXXXXXXXX  99/99/9999   99/99/9999        999   99/99/9999  99,999,999,999.99      99,999,999,999.99  XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX(XXXXXXXXX)          XX    XXXXXX
			//12345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
			//         1         2         3         4         5         6         7         8         9         10        11        12        13        14        15        16		   17        18        19
			@ nLin,001 PSay cTNum
			@ nLin,011 PSay cTParcel
			@ nLin,016 Psay cTSerie
			@ nLin,020 Psay cTTipo
			@ nLin,025 PSay Space(Len(SE1->E1_CODCAT) - Len(AllTrim(cTCodCt)) ) + AllTrim(cTCodCt)
			@ nLin,037 PSay dTEmiss
			@ nLin,050 PSay dTVencto
			@ nLin,068 Psay Iif( dTVencto >= dDatabase , 0, -1 * ( dTVencto - dDatabase)  )
			@ nLin,074 PSay dTVencRe
			@ nLin,086 PSay Transform(nValor,"@E 99,999,999,999.99")
			@ nLin,109 PSay Transform(nSaldo,"@E 99,999,999,999.99")
			If mv_par18 == 1
				@ nLin,128 Psay cNomBco
				@ nLin,187 PSay cTFilOri
				If nTipo == 1 //contas a receber
					@ nLin,193 Psay Space(Len(SF2->F2_VEND1) - Len(AllTrim(cTVend)) ) + AllTrim(cTVend)
				EndIf
			Else
			//Numero Parc Serie Tipo  Categoria      Emissao      Vencto.     Atrazo  Vencto.Real              Valor                  Saldo  Fil.Origem  Vendedor
			//XXXXXX  XXX   XXX XXX   XXXXXXXXXX  99/99/9999   99/99/9999        999   99/99/9999  99,999,999,999.99      99,999,999,999.99          XX    XXXXXX
			//12345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
			//         1         2         3         4         5         6         7         8         9         10        11        12        13        14        15        16		   17        18        19
				@ nLin,128 PSay cTFilOri
				If nTipo == 1 //contas a receber
					@ nLin,142 Psay Space(Len(SF2->F2_VEND1) - Len(AllTrim(cTVend)) ) + AllTrim(cTVend)
				EndIf
			EndIf
		Else
			//mv_par01 == 2 por Vencimento
			//"Numero Parc Serie Tipo  Codigo/Nome                              Categoria    Emissao  Vencto.Real Atrazo             Valor             Saldo  Banco/Conta                                         Fil.Origem  Vendedor"
			//XXXXXX  XXX   XXX  XXX   XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX XXXXXXXXXX 99/99/9999  99/99/9999    999 99,999,999,999.99 99,999,999,999.99  XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX(XXXXXXXXX)         XX    XXXXXX
			//1234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
			//         1         2         3         4         5         6         7         8         9         10        11        12        13        14        15        16        17        18        19        20        21
			@ nLin,001 PSay cTNum
			@ nLin,011 PSay cTParcel
			@ nLin,015 Psay cTSerie
			@ nLin,020 Psay cTTipo
			@ nLin,026 PSay cTPessoa + " - " + SubStr(cTNome,1,25)
			@ nLin,067 PSay Space(Len(SE1->E1_CODCAT) - Len(AllTrim(cTCodCt)) ) + AllTrim(cTCodCt)
			@ nLin,078 PSay dTEmiss
			@ nLin,090 PSay dTVencRe
			@ nLin,104 Psay Iif( dTVencto >= dDatabase , 0, -1 * ( dTVencto - dDatabase ) )
			@ nLin,108 PSay Transform(nValor,"@E 99,999,999,999.99")
			@ nLin,126 PSay Transform(nSaldo,"@E 99,999,999,999.99")
			If mv_par18 == 1
				@ nLin,145 Psay cNomBco
				@ nLin,205 PSay cTFilOri
				If nTipo == 1 //contas a receber
					@ nLin,211 Psay Space(Len(SF2->F2_VEND1) - Len(AllTrim(cTVend)) ) + AllTrim(cTVend)
				EndIf
			Else
			//mv_par01 == 2 por Vencimento
			//"Numero Parc Serie Tipo  Codigo/Nome                                Categoria    Emissao  Vencto.Real Atrazo             Valor             Saldo  Fil.Origem  Vendedor"
			//XXXXXX  XXX   XXX  XXX   XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX XXXXXXXXXX 99/99/9999  99/99/9999    999 99,999,999,999.99 99,999,999,999.99          XX    XXXXXX
			//1234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
			//         1         2         3         4         5         6         7         8         9         10        11        12        13        14        15        16        17        18        19        20        21

				@ nLin,145 PSay cTFilOri
				If nTipo == 1 //contas a receber
					@ nLin,159 Psay Space(Len(SF2->F2_VEND1) - Len(AllTrim(cTVend)) ) + AllTrim(cTVend)
				EndIf
			EndIf
		EndIf
 		If MV_PAR13 == 1 //Imprimi observacao
			PrintObs(@nLin,nTipo)
		EndIf	
		nLin++
		nQueVal += nValor
		nQueSal += nSaldo
		nTotVal += nValor
		nTotSal += nSaldo
		nBcoVal += nValor
		nBcoSal += nSaldo
		
		//Total Empresa.
		nEmpVal += nValor
		nEmpSal += nSaldo

		//Total Filial.	
		If !Empty(cAgrFil)
			nFilVal += nValor
			nFilSal += nSaldo
		EndIf
		(cAliasRel)-> ( dbSkip() ) ´
	EndDo
	@ nLin,000 Psay __PrtThinLine() 
	nLin++
	@ nLin,019 PSay STR0021 // "Total....."
	If mv_par01 == 1
		@ nLin,086 PSay Transform(nQueVal,"@E 99,999,999,999.99")
		@ nLin,109 PSay Transform(nQueSal,"@E 99,999,999,999.99")
	Else
		@ nLin,108 PSay Transform(nQueVal,"@E 99,999,999,999.99")
		@ nLin,126 PSay Transform(nQueSal,"@E 99,999,999,999.99")
	EndIf
	nLin++
	nLin++
	If MV_PAR01 == 1 //Agrupar por pessoa 
		nColTotal := 001
		nColTotFil:= 004
		nColVal   := 086
		nColSal   := 109
	Else
		nColTotal := 001
		nColTotFil:= 004
		nColVal   := 108
		nColSal   := 126
	EndIf 
	If MV_PAR19 == 2  // SIM, verifica 
		  If !Empty(cAgrFil)
			If &cEof .Or. ((cAgrEmp+cAgrFil) <> &cFil .And. (!Empty(nFilVal) .Or. !Empty(nFilSal)))
				@ nLin,nColTotFil PSay STR0035 + cAgrFil 
				@ nLin,nColVal 	  PSay Transform(nFilVal,"@E 99,999,999,999.99")
				@ nLin,nColSal 	  PSay Transform(nFilSal,"@E 99,999,999,999.99")
				nLin++
				nFilVal := 0
				nFilSal := 0
			EndIf
		EndIf					      
		If (!Empty(nEmpVal) .Or. !Empty(nEmpSal))
			If &cEof 		.Or. (cAgrEmp <> Left(&cFil,2))
				@ nLin,nColTotal PSay STR0036 + cAgrEmp
				@ nLin,nColVal	 PSay Transform(nEmpVal,"@E 99,999,999,999.99")
				@ nLin,nColSal 	 PSay Transform(nEmpSal,"@E 99,999,999,999.99")
				nLin++
				nEmpVal := 0
				nEmpSal := 0 
			EndIf
		EndIf
	EndIf 
	

	nLin := nLin + 2
	nQueVal := 0
	nQueSal := 0
	
	If mv_par01 == 1
		If nTipo == 1
			cQuebra := SE1->E1_FILIAL+SE1->E1_PESSOA
		ElseIf nTipo == 2
			cQuebra := SE2->E2_FILIAL+SE2->E2_PESSOA
		EndIf
	ElseIf mv_par01 == 2
		If nTipo == 1
			cQuebra := SE1->E1_FILIAL+dToC(SE1->E1_VENCTO)
		ElseIf nTipo == 2
			cQuebra := SE2->E2_FILIAL+dToC(SE2->E2_VENCTO)
		EndIf
	ElseIf mv_par01 == 3
		If nTipo == 1
			cQuebra := SE1->E1_FILIAL+SE1->E1_BANCO+SE1->E1_AGENCIA+SE1->E1_CONTA
		ElseIf nTipo == 2
			cQuebra := SE2->E2_FILIAL+SE2->E2_BANCO+SE2->E2_AGENCIA+SE2->E2_CONTA
		EndIf
	EndIf
EndDo

If MV_PAR18 == 1
	For nCount := 1 To Len(aTotBco)
		@ nLin,012 Psay STR0030
		@ nLin,025 Psay aTotBco[nCount,2]
		@ nLin,086 PSay Transform(aTotBco[nCount,3],"@E 99,999,999,999.99")
		@ nLin,109 PSay Transform(aTotBco[nCount,4],"@E 99,999,999,999.99")

		nLin++
	Next nCount
EndIf                         
nLin++
@ nLin,000 Psay __PrtThinLine() 
nLin++

If mv_par01 == 1
	@ nLin,013 PSay STR0022 // "Total Geral:"
	@ nLin,086 PSay Transform(nTotVal,"@E 99,999,999,999.99")
	@ nLin,109 PSay Transform(nTotSal,"@E 99,999,999,999.99")
Else
	@ nLin,013 PSay STR0022 // "Total Geral:"
	@ nLin,108 PSay Transform(nTotVal,"@E 99,999,999,999.99")
	@ nLin,126 PSay Transform(nTotSal,"@E 99,999,999,999.99")
EndIf
Roda()    

(cAliasRel)->( DbClearFilter() )

RetIndex(cAliasRel)
FErase( cIndex+OrdBagExt())

// Restaura o cEmpAnt e cFilAnt
cEmpAnt 	:= cEmpBak
cFilAnt 	:= cFilBak
cAliasEsp 	:= GetAliasEsp() //Variável Pública que conterá todas as tabelas específicas do First	

RestArea( aAreaXX2 )
RestArea( aAreaXX1 )

Return 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ PrintObs ³ Autor ³ Wilson Jorge Tedokon  ³ Data ³10.11.2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Imprime a observacao                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ FIRST                                                      ³±±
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
Static Function PrintObs(nLin,nTipo)
Local aObs       := {}
Local aObsPrint  := {}
Local nI         := 0
Local nIni       := 0
Local nFim       := 0
Local nTam       := 0
Local cCodObs    := ""      
If nTipo == 1 // contas a receber
	cCodObs := SE1->E1_OBSERV
ElseIf nTipo == 2
	cCodObs := SE2->E2_OBSERV
EndIf
If !Empty(cCodObs)

	If nTipo == 1
			aObs := StrtoKArr(SE1->E1_OBSERV, CRLF)
	ElseIf nTipo == 2
			aObs := StrtoKArr(SE2->E2_OBSERV, CRLF)
	EndIf
	
	For nI := 1 to Len(aObs)
		If Len(aObs[nI]) <= 210
			aAdd(aObsPrint, aObs[nI])
		Else
			nIni := 1
			nFim := 210
			nTam := 210

			While nIni <> nFim   
			    If ' ' $ SubStr(aObs[nI],nIni, nFim)
					If SubStr(aObs[nI],nFim, 1) == ' '
						nTam := nFim - nIni
						aAdd(aObsPrint, SubStr(aObs[nI], nIni, nTam))
						
						If Len(aObs[nI]) > nFim
							nIni := nFim
							nFim += 210
							
							If Len(aObs[nI]) < nFim
							
								nTam := Len(aObs[nI]) - nIni
								aAdd(aObsPrint, SubStr(aObs[nI], nIni, nTam))
								
								nIni := nFim	
							EndIf
						Else
							nIni := nFim	
						EndIf
						
					EndIf
	
					If Len(aObs[nI]) > nFim
						nFim--
					EndIf
				Else 
					nTam := nFim + 1 - nIni
					aAdd(aObsPrint, SubStr(aObs[nI], nIni, nTam))

					If Len(aObs[nI]) > nFim
						nIni := nFim
						nFim += 210
						
						If Len(aObs[nI]) < nFim
						
							nTam := Len(aObs[nI]) + 1 - nIni
							aAdd(aObsPrint, SubStr(aObs[nI], nIni, nTam))
							nIni := nFim	
							
						EndIf
					Else
						nIni := nFim	
					EndIf
				EndIf	

			EndDo
			
		EndIf
	Next nI
	If Len(aObsPrint) > 0
		nLin++	
	EndIf
	For nI := 1 to Len(aObsPrint)
		If nLin > 60
			If MV_PAR13 == 1 //Sim
				If mv_par01 == 1//por clientes
					If nTipo == 1//contas a receber
						nLin := Cabec(,STR0020,STR0023,"sm1c180")+1
					ElseIf nTipo == 2//por a pagar
						nLin := Cabec(,STR0025,STR0023,"sm1c180")+1
					EndIf
				ElseIf mv_par01 == 2//por vencimento
					If nTipo == 1//contas a receber
						nLin := Cabec(,STR0024,STR0023,"sm1c180")+1
					ElseIf nTipo == 2//por a pagar
						nLin := Cabec(,STR0026,STR0023,"sm1c180")+1
					EndIf
				EndIf
			Else // No
				If mv_par01 == 1//por clientes
					If nTipo == 1//contas a receber
						nLin := Cabec(,STR0020,"","sm1c180")+1
					ElseIf nTipo == 2//por a pagar
						nLin := Cabec(,STR0025,"","sm1c180")+1
					EndIf
				ElseIf mv_par01 == 2//por vencimento
					If nTipo == 1//contas a receber
						nLin := Cabec(,STR0024,"","sm1c180")+1
					ElseIf nTipo == 2//por a pagar
						nLin := Cabec(,STR0026,"","sm1c180")+1
					EndIf
				EndIf
			EndIf
		EndIf
	    
		@ nLin,001 PSay aObsPrint[nI]
		nLin++
	Next nI
EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³RetVend   ºAutor  ³Guilherme Spadaccia º Data ³  25/02/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescrição ³Retorna o nome do vendedor para o relatorio de TReport      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function RetVend()
Local lRet := .F.

If nTipoRel == 1
	SF2->( DbSetOrder(1) ) 
	If SF2->( DbSeek(xFilial("SF2")+SE1->(E1_NUM+E1_SERIE+E1_PESSOA) ) )
		cRetNome := AllTrim(SF2->F2_VEND1)
		lRet     := .T.
	EndIf
EndIf
	
Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³RetFiltro ºAutor  ³Guilherme Spadaccia º Data ³  25/02/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescrição ³Retorna o filtro a ser executado pelo reltorio TReport      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function RetFiltro()
Local cFilter := ""

If nTipoRel == 1
	If MV_PAR19 == 2 
		cFilter := SmFiltrFil(mv_par20, mv_par21, "SE1")
	Else
		cFilter := " E1_FILIAL == '" + xFilial("SE1") + "'.And."
	EndIf
	cFilter +=  " DtoS(E1_VENCREA) >= '" + Dtos(mv_par04) + "'.And. Dtos(E1_VENCREA) <= '" + Dtos(mv_par05) + "' .And. "+;
				" DtoS(E1_EMISSAO) >= '" + Dtos(mv_par02) + "'.And. Dtos(E1_EMISSAO) <= '" + Dtos(mv_par03) + "' .And. "+;
				" E1_CODCAT  >= '" + mv_par09 + "' .And. E1_CODCAT  <= '" + mv_par10 + "' .And. "+;
				" E1_FILORIG >= '" + mv_par11 + "' .And. E1_FILORIG <= '" + mv_par12 + "' .And. "+;
				" E1_PESSOA  >= '" + mv_par14 + "' .And. E1_PESSOA  <= '" + mv_par15 + "' .And. "+;
				" E1_SALDO   > 0 .And. "+;
				" E1_TIPO    >= '" + mv_par16 + "' .And. E1_TIPO    <= '" + mv_par17 + "'"
				
				
If !Empty(MV_PAR22) 
	cFilter += " .And. E1_BANCO == '" + MV_PAR22 + "' .And. E1_AGENCIA == '" + MV_PAR23 + "' .And. E1_CONTA == '" + MV_PAR24 + "'"
EndIf

ElseIf nTipoRel == 2
	If MV_PAR19 == 2 
		cFilter :=  SmFiltrFil(mv_par20, mv_par21, "SE2")
	Else
		cFilter := 	" E2_FILIAL == '" + xFilial("SE2") + "'.And."
	EndIf
	cFilter +=  " DtoS(E2_VENCREA) >= '" + Dtos(mv_par04) + "'.And. Dtos(E2_VENCREA) <= '" + Dtos(mv_par05) + "' .And. "+;
				" DtoS(E2_EMISSAO) >= '" + Dtos(mv_par02) + "'.And. Dtos(E2_EMISSAO) <= '" + Dtos(mv_par03) + "' .And. "+;
				" E2_CODCAT  >= '" + mv_par09 + "' .And. E2_CODCAT  <= '" + mv_par10 + "' .And. "+;
				" E2_FILORIG >= '" + mv_par11 + "' .And. E2_FILORIG <= '" + mv_par12 + "' .And. "+;
				" E2_PESSOA  >= '" + mv_par14 + "' .And. E2_PESSOA  <= '" + mv_par15 + "' .And. "+;
				" E2_SALDO   > 0 .And. "+;
				" E2_TIPO    >= '" + mv_par16 + "' .And. E2_TIPO    <= '" + mv_par17 + "'"
				
If !Empty(MV_PAR22) 
	cFilter += " .And. E2_BANCO == '" + MV_PAR22 + "' .And. E2_AGENCIA == '" + MV_PAR23 + "' .And. E2_CONTA == '" + MV_PAR24 + "'"
EndIf

EndIf

Return cFilter 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GetName   ºAutor  ³Guilherme Spadaccia º Data ³  24/02/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescrição ³Atualiza o nome da filial conforme o registro posicionado   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function GetName(nEmpFil)
Local cRet       := ""
Local cAgrEmp    := ""
Local cAgrFil    := ""
Local aAreaXX1   := XX1->( GetArea() )
Local aAreaXX2   := XX2->( GetArea() )

If nEmpFil == 1
	DbSelectArea("XX1")
	DbSetOrder(1)
	If DbSeek(Left((cTabela)->&(cCampo+"_FILIAL"),2))
		cAgrEmp := Left((cTabela)->&(cCampo+"_FILIAL"),2)
		cRet    := cAgrEmp + "-" + XX1_DESC
	EndIf
Else
	DbSelectArea("XX2")
	DbSetOrder(1)
	If DbSeek((cTabela)->&(cCampo+"_FILIAL"))
		cAgrFil :=  Right((cTabela)->&(cCampo+"_FILIAL"),2)
		cRet    :=  cAgrFil +"-"+XX2_DSCFIL
	EndIf
EndIf

cPCodFil := Right((cTabela)->&(cCampo+"_FILIAL"),2)
cPCodEmp := Left((cTabela)->&(cCampo+"_FILIAL"),2)

RestArea( aAreaXX2 )
RestArea( aAreaXX1 )

Return cRet