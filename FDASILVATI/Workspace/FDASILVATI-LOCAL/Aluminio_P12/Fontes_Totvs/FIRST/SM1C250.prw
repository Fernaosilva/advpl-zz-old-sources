#IncluDe "PROTHEUS.CH"
#IncluDe "SM1C250.CH"
#INCLUDE "ISAMQry.ch"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o     ³ SM1C250  ³ Autor ³ Guilherme Spadaccia   ³ Data ³ 28.10.2011 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o  ³ Funcao responsavel pela impressao do relatorio de OS         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³                                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function SM1C250()
Local aArea      := GetArea()
Local cPerg      := "M1C250"
Local aStru 	   := {}
Local lImprime   := .T.
Local lImpItem   := .F.
Local lImpAgrup  := .F.
Local cIndice    := ""
Local lTReport  := FindFunction("TRepInUse") .And. TRepInUse() //Verifica se utiliza TReport

Local aPerg       := {;
					{cPerg,"01","Produto De         ?","Produto De         ?","Produto De         ?","mv_ch1","C",15,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","SB1"},;
					{cPerg,"02","Produto Ate        ?","Produto Ate        ?","Produto Ate        ?","mv_ch2","C",15,0,0,"G","","mv_par02","","","","ZZZZZZZZZZZZZZZ","","","","","","","","","","","","","","","","","","","","","SB1"},;
					{cPerg,"03","OS De              ?","OS De              ?","OS De              ?","mv_ch3","C",6,0,0,"G","","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","",""},;
					{cPerg,"04","OS Ate             ?","OS Ate             ?","OS Ate             ?","mv_ch4","C",6,0,0,"G","","mv_par04","","","","ZZZZZZ","","","","","","","","","","","","","","","","","","","","",""},;
					{cPerg,"05","Cliente De         ?","Cliente De         ?","Cliente De         ?","mv_ch5","C",6,0,0,"G","","mv_par05","","","","","","","","","","","","","","","","","","","","","","","","","SA1"},;
					{cPerg,"06","Cliente Ate        ?","Cliente Ate        ?","Cliente Ate        ?","mv_ch6","C",6,0,0,"G","","mv_par06","","","","ZZZZZZ","","","","","","","","","","","","","","","","","","","","","SA1"},;
					{cPerg,"07","Data De Emissão De ?","Data De Emissão De ?","Data De Emissão De ?","mv_ch7","D",6,0,0,"G","","mv_par07","","","","'01/01/10'","","","","","","","","","","","","","","","","","","","","",""},;
					{cPerg,"08","Data De Emissão Ate?","Data De Emissão Ate?","Data De Emissão Ate?","mv_ch8","D",6,0,0,"G","","mv_par08","","","","'01/01/15'","","","","","","","","","","","","","","","","","","","","",""},;
					{cPerg,"09","Exibir Itens       ?","Exibir Itens       ?","Exibir Itens       ?","mv_ch9","N",6,0,0,"C","","mv_par09","Não","Não","Não","","","Sim","Sim","Sim","","","","","","","","","","","","","","","","",""},;
					{cPerg,"10","Serviço De         ?","Serviço De         ?","Serviço De         ?","mv_ch10","C",6,0,0,"G","","mv_par10","","","","","","","","","","","","","","","","","","","","","","","","","AA5"},;
					{cPerg,"11","Serviço Ate        ?","Serviço Ate        ?","Serviço Ate        ?","mv_ch11","C",6,0,0,"G","","mv_par11","","","","ZZZZZZ","","","","","","","","","","","","","","","","","","","","","AA5"},;
					{cPerg,"12","Status De          ?","Status De          ?","Status De          ?","mv_ch12","C",1,0,0,"G","","mv_par12","","","","","","","","","","","","","","","","","","","","","","","","",""},;
					{cPerg,"13","Status Ate         ?","Status Ate         ?","Status Ate         ?","mv_ch13","C",1,0,0,"G","","mv_par13","","","","ZZ","","","","","","","","","","","","","","","","","","","","",""},;
					{cPerg,"14","Agrupar Prod. Por  ?","Agrupar Prod. Por  ?","Agrupar Prod. Por  ?","mv_ch14","N",1,0,0,"C","","mv_par14","Cliente","Cliente","Cliente","","","O.S.","O.S.","O.S.","","","Data de Entrega","Data de Entrega","Data de Entrega","","","Status","Status","Status","","","Produto","Produto","Produto","",""},;
					{cPerg,"15","Tecnico De         ?","Tecnico De         ?","Tecnico De         ?","mv_ch15","C",TAMSX3("AB7_CODTEC")[1],0,0,"G","","mv_par15","","","","","","","","","","","","","","","","","","","","","","","","","TEC"},;
					{cPerg,"16","Tecnico Ate        ?","Tecnico Ate        ?","Tecnico Ate        ?","mv_ch16","C",TAMSX3("AB7_CODTEC")[1],0,0,"G","","mv_par16","","","","ZZZZZZ","","","","","","","","","","","","","","","","","","","","","TEC"};
					}

Private cTrab	  := CriaTrab(,.F.)


CreateSX1(aPerg)

If Pergunte(cPerg,.T.)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Cria arquivo temporario para processamento           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aAdd(aStru,{"TRB_FILIAL"		,"C",4,0})
	aAdd(aStru,{"TRB_NUMOS"			,"C",6,0})
	aAdd(aStru,{"TRB_CODCLI"		,"C",6,0})
	aAdd(aStru,{"TRB_ITEM"			,"C",2,0})
	aAdd(aStru,{"TRB_SITEM"			,"C",2,0})
	aAdd(aStru,{"TRB_EMISSA"		,"C",8,0})
	aAdd(aStru,{"TRB_ENTREG"		,"C",8,0})
	aAdd(aStru,{"TRB_NUMPV"			,"C",8,0})
	aAdd(aStru,{"TRB_ATEND"			,"C",25,0})
	aAdd(aStru,{"TRB_CPAG"			,"C",3,0})
	aAdd(aStru,{"TRB_STATUS"		,"C",1,0})
	aAdd(aStru,{"TRB_CODPRO"		,"C",15,0})
	aAdd(aStru,{"TRB_NUMSER"		,"C",8,0})
	aAdd(aStru,{"TRB_QUANT"			,"N",12,2})
	aAdd(aStru,{"TRB_VUNIT"			,"N",12,2})
	aAdd(aStru,{"TRB_ETOTAL"		,"N",12,2})
	aAdd(aStru,{"TRB_CSERV"			,"C",6,0})
	aAdd(aStru,{"TRB_HORPRE"		,"C",7,0}) 
	aAdd(aStru,{"TRB_HORAPT"		,"C",7,0}) 
	aAdd(aStru,{"TRB_CODTEC"	,"C",TAMSX3("AB7_CODTEC")[1],0})
	aAdd(aStru,{"TRB_DSCTEC"	,"C",TAMSX3("AB7_NOMTEC")[1],0})
		
	//dependendo do filtro selecionado cria um indicie para a tabela temporaria
	If mv_par09 == 1
		cIndice := "TRB_CODCLI+TRB_NUMOS+TRB_ITEM+TRB_SITEM"
	Else
		Do Case
			Case mv_par14 == 1
				cIndice := "TRB_CODCLI+TRB_NUMOS+TRB_ITEM+TRB_SITEM"
			Case mv_par14 == 2
				cIndice := "TRB_NUMOS+TRB_ITEM+TRB_SITEM"
			Case mv_par14 == 3
				cIndice := "TRB_ENTREG+TRB_NUMOS+TRB_ITEM+TRB_SITEM"	
			Case mv_par14 == 4
				cIndice := "TRB_STATUS+TRB_NUMOS+TRB_ITEM+TRB_SITEM"
			Case mv_par14 == 5
				cIndice := "TRB_CODPRO+TRB_NUMOS+TRB_ITEM+TRB_SITEM"			
		End Case
	EndIf

	DbCreate(cTrab,aStru)
	DbUseArea(.T.,,cTrab,cTrab,.F.,.F.)
	IndRegua(cTrab,cTrab,cIndice)

	If lTReport

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Interface de impressão                                                  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		oReport:= ReportDef(cPerg)
		oReport:PrintDialog()
	
	Else
		nImpAgrup := MV_PAR14
		nImpItem  := MV_PAR09
		
		SetPrint("M1C250",STR0021,"M1C250",220,.F.,.T.)//"Relatório de Ordem de Serviço"
		
		If  MV_PAR09 <> nImpItem
			lImprime    := .F.
			lImpItem    := .T.
		ElseIf  MV_PAR14 <> nImpAgrup .And. lImprime
			lImprime    := .F.
			lImpAgrup   := .T.
		EndIf
		
		If lImprime 
			SetDefault()
			RptStatus({|lEnd| M1C250Set(@lEnd)},STR0021)//"Relatorio de Ordem de Serviço"
			EndPrint()
		Else
			If lImpItem
				MsgAlert(STR0025,STR0026)//"O parâmetro MV_PAR09 (Exibir Itens) não pode ser alterado na tela de impressão!"				
			Else
				MsgAlert(STR0024,STR0026)//"O parâmetro MV_PAR14 (Agrupar Prod. Por) não pode ser alterado na tela de impressão!"				
			EndIf			 
		EndIf
	EndIf

	RestArea(aArea)
	
	//Exclui tabela temporária
	DbSelectArea(cTrab)
	DbCloseArea()
	FErase(cTrab+GetDbExtension())
	FErase(cTrab+OrdBagExt())
EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ReportDef  ºAutor  ³David Moraes         º Data ³  08/02/12 º±±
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
Local oSec11
Local nImpAgrup := MV_PAR14
Local nImpItem  := MV_PAR09
		

oReport:= TReport():New("SM1C250",STR0021,If(.F.,Nil,cPerg), {|oReport| ReportPrint(oReport,nImpAgrup,nImpItem)},STR0022,,,,,.F.)//"Relatório de Ordem de Serviço"
oReport:SetLandscape() //Define a orientação de página do relatório como paisagem.	
oReport:SetTotalInLine(.F.)//Define que o acumulador será impresso em linhas.

oSec1:= TRSection():New(oReport,STR0023,{cTrab},,.F.)//"Cabeçalho da O.S."
oSec1:SetTotalInLine(.F.)
oSec1:SetEditCell(.F.)//Desabilita Edicao

oSec1:SetLineStyle(.T.)

TRCell():New(oSec1,"cAgrup"         ,cTrab,"",,14)//"NUMERO"

TRCell():New(oSec1,"cDescri"       ,cTrab,"",PesqPict("SA1","A1_NOME"    ),TamSX3("A1_NOME" )[1] ,/*lPixel*/,{||})//"Descrição Nome

TRCell():New(oSec1,"cDescProd"     ,cTrab,"",PesqPict("SB1","B1_DESCRI" ),TamSX3("B1_DESCRI" )[1],/*lPixel*/,{||})//"Descrição do Produto

oSec1:SetUseQuery(.F.) // Novo compomente tReport para adcionar campos de usuario no relatorio qdo utiliza query

oSec2:= TRSection():New(oReport,STR0003,{"AB6","AB7","AB8"},,,,,,.T.)//"O.S."
oSec2:SetTotalInLine(.F.)

TRCell():New(oSec2,"cNumOS"         ,cTrab,STR0016,PesqPict("AB6","AB6_NUMOS"   ),TamSX3("AB6_NUMOS" )[1],/*lPixel*/,{||(cTrab)->TRB_NUMOS})//"O.S."
TRCell():New(oSec2,"cItem"          ,cTrab,STR0004,PesqPict("AB8","AB8_ITEM"    ),TamSX3("AB8_ITEM"  )[1],/*lPixel*/,{||(cTrab)->TRB_ITEM})//"Item"
TRCell():New(oSec2,"cSubItem"       ,cTrab,STR0005,PesqPict("AB8","AB8_SUBITE"  ),TamSX3("AB8_SUBITE")[1],/*lPixel*/,{||(cTrab)->TRB_SITEM})//"SubIt."
TRCell():New(oSec2,"cCliente"       ,cTrab,STR0006,PesqPict("AB6","AB6_CODCLI"  ),TamSX3("AB6_CODCLI")[1],/*lPixel*/,{||(cTrab)->TRB_CODCLI})//"Cliente"
TRCell():New(oSec2,"cEmissao"       ,cTrab,STR0007,PesqPict("AB8","AB8_ENTREG"  ),TamSX3("AB8_ENTREG")[1],/*lPixel*/,{||(cTrab)->TRB_EMISSA})//"Emissão"
TRCell():New(oSec2,"cAtendente"     ,cTrab,STR0008,PesqPict("AB6","AB6_ATEND"   ),TamSX3("AB6_ATEND" )[1],/*lPixel*/,{||(cTrab)->TRB_ATEND})//"Atendente"
TRCell():New(oSec2,"cCondPag"       ,cTrab,STR0009,PesqPict("AB6","AB6_CONPAG"  ),TamSX3("AB6_CONPAG")[1],/*lPixel*/,{||(cTrab)->TRB_CPAG},"RIGHT",,"RIGHT")//"Cond. Pagto."
TRCell():New(oSec2,"cStatus"        ,cTrab,STR0017,PesqPict("AB6","AB6_STATUS"  ),TamSX3("AB6_STATUS")[1]+15,/*lPixel*/,{||Substr(RetStatus((cTrab)->TRB_STATUS),1,13)})//"Status
TRCell():New(oSec2,"cCodProd"       ,cTrab,STR0018,PesqPict("AB8","AB8_CODPRO"  ),TamSX3("AB8_CODPRO")[1],/*lPixel*/,{||(cTrab)->TRB_CODPRO})//"Prod.SubItem"
TRCell():New(oSec2,"cNumSerie"      ,cTrab,STR0010,PesqPict("AB8","AB8_NUMSER"  ),TamSX3("AB8_NUMSER")[1],/*lPixel*/,{||(cTrab)->TRB_NUMSER})//"Nº Série"
TRCell():New(oSec2,"nQuant"         ,cTrab,STR0011,PesqPict("AB8","AB8_QUANT"   ),TamSX3("AB8_QUANT")[1] ,/*lPixel*/,{||(cTrab)->TRB_QUANT} ,"RIGHT",,"RIGHT")// "Quant."
TRCell():New(oSec2,"nValTotal"      ,cTrab,STR0012,PesqPict("AB8","AB8_TOTAL"   ),TamSX3("AB8_TOTAL")[1] ,/*lPixel*/,{||(cTrab)->TRB_ETOTAL},"RIGHT",,"RIGHT")//"Val. Total"
TRCell():New(oSec2,"cServico"       ,cTrab,STR0013,PesqPict("AB8","AB8_CODSER"  ),TamSX3("AB8_CODSER")[1],/*lPixel*/,{||(cTrab)->TRB_CSERV})//"Serviço"
TRCell():New(oSec2,"cPrevisto"      ,cTrab,STR0014,PesqPict("AB8","AB8_HORPRE"  ),TamSX3("AB8_HORPRE")[1],/*lPixel*/,{||(cTrab)->TRB_HORPRE})//"Previsto"
TRCell():New(oSec2,"cRealizado"     ,cTrab,STR0015,PesqPict("AB8","AB8_HORAPT"  ),TamSX3("AB8_HORAPT")[1],/*lPixel*/,{||(cTrab)->TRB_HORAPT})//"Realizado"
TRCell():New(oSec2,"cCodTec"         ,cTrab,STR0027,PesqPict("AB7","AB7_CODTEC"  ),TamSX3("AB7_CODTEC")[1],/*lPixel*/,{||(cTrab)->TRB_CODTEC})//"Tecnico"
TRCell():New(oSec2,"cNomeTec"        ,cTrab,STR0028,PesqPict("AB7","AB7_NOMTEC"  ),TamSX3("AB7_NOMTEC")[1],/*lPixel*/,{||(cTrab)->TRB_DSCTEC})//"Nome"

If MV_PAR09 == 1//"Exibir Itens? = Não
	oSec2:Cell("cCodProd"    ):Disable()
	oSec2:Cell("cItem"       ):Disable()
	oSec2:Cell("cSubItem"    ):Disable()
	oSec2:Cell("cCliente"    ):Disable()
	oSec2:Cell("cNumSerie"   ):Disable()
	oSec2:Cell("nQuant"      ):Disable()
	oSec2:Cell("nValTotal"   ):Disable()
	oSec2:Cell("cServico"    ):Disable()
	oSec2:Cell("cPrevisto"   ):Disable()	
	oSec2:Cell("cRealizado"  ):Disable()
	oSec2:Cell("cCodTec"  ):Disable()
	oSec2:Cell("cNomeTec"  ):Disable()
EndIf

oSec2:SetTotalText("Totais")//"Total Geral..."
TRFunction():New(oSec2:Cell("nQuant"   ),/*cName*/,"SUM",/*oBreak*/,"",PesqPict("AB8","AB8_QUANT"),/*uFormula*/,.T./*lEndSection*/,.T./*lEndReport*/,.F./*lEndPage*/,/*oParent*/,)
TRFunction():New(oSec2:Cell("nValTotal"),/*cName*/,"SUM",/*oBreak*/,"",PesqPict("AB8","AB8_TOTAL"),/*uFormula*/,.T./*lEndSection*/,.T./*lEndReport*/,.F./*lEndPage*/,/*oParent*/,)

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
Static Function ReportPrint(oReport,nImpAgrup,nImpItem)
Local oSec1      := oReport:Section(1)
Local oSec2      := oReport:Section(2)
Local cOrdena    := ""
Local cIndice    := ""
Local cQuebra    := ""
Local cAgrup     := ""
Local lImprime   := .T.
Local lImpItem   := .F.
Local lImpAgrup  := .F.

If  MV_PAR09 <> nImpItem
	lImprime    := .F.
	lImpItem    := .T.
ElseIf  MV_PAR14 <> nImpAgrup .And. lImprime
	lImprime    := .F.
	lImpAgrup   := .T.
EndIf

If lImprime

	TempOS(.F.,oReport)
	
	DbSelectArea(cTrab)
	DbGoTop()
	
	AB6->( DbSetOrder(1) )
	AB6->( DbSeek((cTrab)->(TRB_FILIAL+TRB_NUMOS))) 
	
	AB7->( dbSetOrder(1) )
	AB7->( DbSeek((cTrab)->(TRB_FILIAL+TRB_NUMOS+TRB_ITEM)) )
	
	AB8->( dbSetOrder(1) )
	AB8->( DbSeek((cTrab)->(TRB_FILIAL+TRB_NUMOS+TRB_ITEM+TRB_SITEM)) )	
	
	If mv_par09 == 1
			cString := STR0006 //"Cliente"
			cAgrup  := "TRB_CODCLI"
			cOrdena := "TRB_CODCLI"
			cIndice := "TRB_CODCLI+TRB_NUMOS+TRB_ITEM+TRB_SITEM"		
	Else
		Do Case
			Case mv_par14 == 1
				cString := STR0006 //"Cliente"
				cAgrup  := "TRB_CODCLI"
				cOrdena := "TRB_CODCLI"
				cIndice := "TRB_CODCLI+TRB_NUMOS+TRB_ITEM+TRB_SITEM"				
			Case mv_par14 == 2
				cString :=STR0003 //"O.S"
				cAgrup  := "TRB_NUMOS"
				cOrdena := "TRB_NUMOS"
				cIndice := "TRB_NUMOS+TRB_ITEM+TRB_SITEM"			
			Case mv_par14 == 3
				cString := STR0020 //"Data de Entrega"
				cAgrup  :=	"TRB_ENTREG"
				cOrdena := "TRB_ENTREG"
				cIndice := "TRB_ENTREG+TRB_NUMOS+TRB_ITEM+TRB_SITEM"	
			Case mv_par14 == 4
				cString := STR0017 //"Status"
				cAgrup  := "TRB_STATUS"
				cOrdena := "TRB_STATUS"
				cIndice := "TRB_STATUS+TRB_NUMOS+TRB_ITEM+TRB_SITEM"
			Case mv_par14 == 5
				cString := STR0019 //"Produto"
				cAgrup  := "TRB_CODPRO"
				cOrdena := "TRB_CODPRO"
				cIndice := "TRB_CODPRO+TRB_NUMOS+TRB_ITEM+TRB_SITEM"	
		End Case	
	EndIf
	
	While  !(cTrab)->(EOF()) .And. !oReport:Cancel()
		oSec1:Init()
		oSec1:Cell("cAgrup"):SetTitle(cString)
		oSec1:Cell("cAgrup"):SetValue((cTrab)->&cAgrup)
	
		oSec1:Cell("cDescri"):SetValue(IIF(MV_PAR14==1 .Or. MV_PAR09 == 1,Posicione("SA1", 1, (cTrab)->&cAgrup, "A1_NOME"),""))
	
		oSec1:Cell("cDescProd"):SetValue(IIF(MV_PAR14==5,Posicione("SB1",1,(cTrab)->&cAgrup,"B1_DESCRI"),""))		
		
		//Executa a impressão do cabeçalho de acordo com o mv_ch14
		oSec1:PrintLine()
		oSec1:Finish()
		cQuebra := (cTrab)->&cAgrup
		
		oSec2:Init()
		
		If MV_PAR09 == 1 //"Exibir Itens? = Não
			oSec2:SetBorder(2)//Define as bordas da célula - Tipo Numérico: 1-Superior,2-Inferior,3-Esquerda,4-Direita,5-Todas
		EndIf
		While (cTrab)->&cOrdena == cQuebra
			//Define a fórmula de relacionamento de uma seção filha com sua seção pai
			oSec2:SetRelation({|| (cTrab)->&cIndice },cTrab,1,.T.)
			//oSec2:SetParentFilter( {|cParam| (cTrab)->&cOrdena == cParam }, {||(cTrab)->&cOrdena } )
			AB6->( MSSeek((cTrab)->(TRB_FILIAL+TRB_NUMOS))) 
			AB7->( MSSeek((cTrab)->(TRB_FILIAL+TRB_NUMOS+TRB_ITEM)) )
			AB8->( MSSeek((cTrab)->(TRB_FILIAL+TRB_NUMOS+TRB_ITEM+TRB_SITEM)) )	

			//Executa a impressão da quebra
			oSec2:PrintLine()
	
			(cTrab)->(DbSkip())
		EndDo
		oSec2:Finish()
	EndDo
Else
	If lImpItem
		MsgAlert(STR0025,STR0026)//"O parâmetro MV_PAR09 (Exibir Itens) não pode ser alterado na tela de impressão!"
		oReport:CancelPrint()//Cancela a impressão do relatório
	Else
		MsgAlert(STR0024,STR0026)//"O parâmetro MV_PAR14 (Agrupar Prod. Por) não pode ser alterado na tela de impressão!"
		oReport:CancelPrint()//Cancela a impressão do relatório	
	EndIf
EndIf

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o     ³ TempOS   ³ Autor ³ Guilherme Spadaccia   ³ Data ³ 28.10.2011 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o  ³ Funcao responsavel pela selecao dos dados a serem impressos  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³                                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function TempOS(lSetPrint,oReport)
Local cItem		:= ""
Local lImprime  := .F.
Local aArray    := {}                                  
Local lFilAB6   := .T.
Local lFilAB7   := .T.
Local lFilAB8   := .T.
Local oAB7Filt

Private nQuanttp := 0
Private nValtp	 := 0
Private nQaunttg := 0
Private nValtg	 := 0
Private nLin	 := 0

AB6->( DbSetOrder(1) )
AB6->( DbSeek(xFilial("AB6") + mv_par03, .T.) )

AB7->( dbSetOrder(1) )
AB7->( DbSeek(xFilial("AB7") + mv_par03, .T.) )

AB8->( dbSetOrder(1) )
AB8->( DbSeek(xFilial("AB8") + mv_par03, .T.) )

If mv_par09 == 1
	oAB7Filt := PREPARE SELECT #(.T.) ;
		FROM (TAB AB7 ;
			WHERE AB7_NUMOS == ?AB6->AB6_NUMOS? .And.;
			AB7_CODCLI >= ?mv_par05? .And. AB7_CODCLI <= ?mv_par06? .And.;
			DTOS(AB7_EMISSA) >= ?mv_par07? .And. DTOS(AB7_EMISSA) <= ?mv_par08? .And.;
			AB7_CODTEC >= ?mv_par15? .And. AB7_CODTEC <= ?mv_par16?) ;
		TOP 1
EndIf

//inicia as validacoes para especificar quais registros serao incluidos na tabela temporaria
While AB6->(!EOF()) .And. AB6->AB6_FILIAL == xFilial("AB6") .And. ;
	AB6->AB6_NUMOS >= mv_par03 .And. AB6->AB6_NUMOS  <= mv_par04
	//Cabecalho da OS
	If 	!(AB6->AB6_CODCLI 	>= mv_par05 .And. AB6->AB6_CODCLI <= mv_par06 .And.;
		  AB6->AB6_EMISSA 	>= mv_par07 .And. AB6->AB6_EMISSA <= mv_par08 .And.;
		  AB6->AB6_STATUS 	>= mv_par12 .And. AB6->AB6_STATUS <= mv_par13)
		AB6->(DbSkip())
		Loop
	EndIf             

	//Filtro da personalização do TReport
	If !lSetPrint
		lFilAB6 := IIF(!Empty(oReport:Section(2):GetAdvplExp("AB6")),&("AB6->("+oReport:Section(2):GetAdvplExp("AB6")+")"),.T.)
		If !lFilAB6
			AB6->(DbSkip())
			Loop
		EndIf
	EndIf

	If mv_par09 == 1
		If ValType(oAB7Filt:Execute()) == "U"
			AB6->(DbSkip())
			Loop
		EndIf
		RecLock(cTrab, .T.)
		(cTrab)->TRB_NUMOS		:= AB6->AB6_NUMOS
		(cTrab)->TRB_CODCLI		:= AB6->AB6_CODCLI
		(cTrab)->TRB_EMISSA		:= Dtoc(AB6->AB6_EMISSA)
		(cTrab)->TRB_ATEND		:= AB6->AB6_ATEND
		(cTrab)->TRB_CPAG		    := AB6->AB6_CONPAG
		(cTrab)->TRB_STATUS		:= AB6->AB6_STATUS
		MsUnlock()
		lImprime := .T.
	EndIf
	
	AB7->( MSSeek(xFilial("AB7") + AB6->AB6_NUMOS) )

	//Itens da OS   
	While AB7->(!EOF()) .And. AB7->AB7_FILIAL == xFilial("AB7") ;
		.And. AB7->AB7_NUMOS == AB6->AB6_NUMOS ;
		.And. mv_par09 == 2
		//
		If !(AB7->AB7_CODCLI >= mv_par05 .And. AB7->AB7_CODCLI <= mv_par06 .And.;
			AB7->AB7_EMISSA >= mv_par07 .And. AB7->AB7_EMISSA <= mv_par08 .And.;
			AB7->AB7_CODTEC >= mv_par15 .And. AB7->AB7_CODTEC <= mv_par16) 
			//
			AB7->(DbSkip())
			Loop
		Else
	  		cItem := AB7->AB7_ITEM
		EndIf

		//Filtro da personalização do TReport
		If !lSetPrint
			lFilAB7 := IIF(!Empty(oReport:Section(2):GetAdvplExp("AB7")),&("AB7->("+oReport:Section(2):GetAdvplExp("AB7")+")"),.T.)
			If !lFilAB7
				AB7->(DbSkip())
				Loop
			EndIf
		EndIf

		AB8->( MSSeek(xFilial("AB8") + AB7->(AB7_NUMOS + AB7_ITEM)) )

		//Subitens da OS
		While AB8->(!EOF()) .And. AB8->AB8_FILIAL == xFilial("AB8") ;
			.And. AB8->AB8_NUMOS == AB7->AB7_NUMOS ;
 			.And. AB8->AB8_ITEM == cItem ;
			.And. mv_par09 == 2
			//
	  		If !(AB8->AB8_CODCLI 	>= mv_par05 .And. AB8->AB8_CODCLI <= mv_par06 .And.;
	  		   AB8->AB8_CODSER 	>= mv_par10 .And. AB8->AB8_CODSER <= mv_par11 .And.;
	  		   mv_par12 <= AB6->AB6_STATUS .And.;
	  		   mv_par13 >= AB6->AB6_STATUS)
				//
	  		   AB8->(DbSkip())
	  		   Loop
  			EndIf
  			
			//Filtro da personalização do TReport
			If !lSetPrint
				lFilAB8 := IIF(!Empty(oReport:Section(2):GetAdvplExp("AB8")),&("AB8->("+oReport:Section(2):GetAdvplExp("AB8")+")"),.T.)
				If !lFilAB8
					AB8->(DbSkip())
					Loop
				EndIf
			EndIf

	  		If AB8->AB8_CODPRO >= mv_par01 .And. AB8->AB8_CODPRO <= mv_par02
		  		//Alimenta a tabela temporaria
		  		RecLock(cTrab, .T.)
		  		(cTrab)->TRB_FILIAL		:= AB8->AB8_FILIAL
		 		(cTrab)->TRB_NUMOS		:= AB8->AB8_NUMOS
		 		(cTrab)->TRB_ITEM		    := AB8->AB8_ITEM
		 		(cTrab)->TRB_SITEM		:= AB8->AB8_SUBITE
		 		(cTrab)->TRB_EMISSA		:= Dtoc(AB6->AB6_EMISSA)
		 		(cTrab)->TRB_CODCLI		:= AB6->AB6_CODCLI
		 		(cTrab)->TRB_ENTREG		:= Dtoc(AB8->AB8_ENTREG)
		 		(cTrab)->TRB_NUMPV		:= AB8->AB8_NUMPV
				(cTrab)->TRB_ATEND		:= Substr(AB6->AB6_ATEND,1,20)
		 		(cTrab)->TRB_CPAG		    := AB6->AB6_CONPAG
		 		(cTrab)->TRB_STATUS		:= AB6->AB6_STATUS
		 		(cTrab)->TRB_CODPRO		:= AB8->AB8_CODPRO
		 		(cTrab)->TRB_NUMSER		:= AB8->AB8_NUMSER
		 		(cTrab)->TRB_QUANT		:= AB8->AB8_QUANT
		 		(cTrab)->TRB_VUNIT		:= AB8->AB8_VUNIT
		 		(cTrab)->TRB_ETOTAL		:= AB8->AB8_TOTAL
		 		(cTrab)->TRB_CSERV		:= AB8->AB8_CODSER
		 		(cTrab)->TRB_HORPRE    	:= AB8->AB8_HORPRE
		 		(cTrab)->TRB_HORAPT		:= AB8->AB8_HORAPT
		 		(cTrab)->TRB_CODTEC		:= AB7->AB7_CODTEC
		 		(cTrab)->TRB_DSCTEC		:= Posicione("AA1",1,AB7->AB7_CODTEC,"AA1_NOMTEC")
		  		MsUnlock()
		  		nQaunttg += AB8->AB8_QUANT
		        nValtg	 += AB8->AB8_TOTAL
		  		lImprime := .T.
		  	EndIf
	  		AB8->(DbSkip())
		End
		AB7->(DbSkip())	  
	End
	AB6->(DbSkip())
End

aAdd(aArray,{lImprime,nQaunttg,nValtg})

Return aArray

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o     ³ M1C250Set   ³ Autor ³ Guilherme Spadaccia ³ Data ³ 28.10.2011 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o  ³ Funcao responsavel pela selecao dos dados a serem impressos  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³                                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function M1C250Set()
Local aProc       := TempOS(.T.)
Local oSetPrint   := GetObjPrinter()
Local cCliente	  := ""
Local cOrdSer	  := ""
Local cEntrega	  := ""
Local cEntImp	  := ""
Local cStatus	  := ""
Local cProduto	  := ""
Local cCliTot	  := ""
Local cDatTot	  := ""
Local cOSTot	  := ""
Local cStaTot	  := ""
Local cProTot	  := ""
Local nValtp      := 0
Local nQuanttp    := 0

Private nLin      := 0

If aProc[1][1]
	dbSelectArea(cTrab)
	SetRegua(LastRec())
	oSetPrint:SendPrtInfo()
	
	If mv_par09 == 1
		nLin := Cabec(,STR0001,"","SM1C250")
		nLin++
		(cTrab)->(DbGoTop())
		
		While (cTrab)->(!EOF())
			cCliente := (cTrab)->TRB_CODCLI
			@ nLin,00 PSAY  "Cliente: " + (cTrab)->TRB_CODCLI + " - " + Posicione("SA1", 1, (cTrab)->TRB_CODCLI, "A1_NOME")
			nLin+=2
			While (cTrab)->TRB_CODCLI == cCliente
				@ nLin,02 PSAY  (cTrab)->TRB_NUMOS
				@ nLin,15 PSAY  (cTrab)->TRB_EMISSA
				@ nLin,31 PSAY  (cTrab)->TRB_ATEND
				@ nLin,66 PSAY  (cTrab)->TRB_CPAG
				@ nLin,86 PSAY  RetStatus((cTrab)->TRB_STATUS)
				nLin++
				(cTrab)->(DbSkip())
			End
			@ nLin,00 PSAY Replicate("-", 120)
	 		nLin++	
		End
	Else
		nLin := Cabec(,STR0002,"","SM1C250")
		(cTrab)->(DbGoTop())
		nLin++
		Do Case
		Case mv_par14 == 1
			While (cTrab)->(!EOF())
				cCliente := (cTrab)->TRB_CODCLI
				nLin++
				cCliTot := "Cliente: " + (cTrab)->TRB_CODCLI + " - " + Posicione("SA1", 1, (cTrab)->TRB_CODCLI, "A1_NOME")
				@ nLin,00 PSAY cCliTot  
				nLin+=2
				While (cTrab)->TRB_CODCLI == cCliente
					Impressao()
					nQuanttp += (cTrab)->TRB_QUANT
					nValtp	 += (cTrab)->TRB_ETOTAL
					(cTrab)->(DbSkip())
		 		End 
		 		nLin++
		 		@ nLin,50 PSAY "Total " + Alltrim(Substr(cCliTot,1,55))
		 		@ nLin,125 PSAY TransForm(nQuanttp,"@E 999,999,999.99")
		 		@ nLin,139 PSAY TransForm(nValtp,"@E 999,999,999.99")
		 		nQuanttp := 0
		 		nValtp	 := 0
		 		nLin++
		 		@ nLin,00 PSAY Replicate("-", 210)
	 		End
		Case mv_par14 == 2
			While (cTrab)->(!EOF())
				cOrdSer := (cTrab)->TRB_NUMOS
				nLin++
				cOsTot := "OS: " + (cTrab)->TRB_NUMOS
				@ nLin,00 PSAY   cOsTot
				nLin+=2
				While (cTrab)->TRB_NUMOS == cOrdSer
					Impressao()
					nQuanttp += (cTrab)->TRB_QUANT
					nValtp	 += (cTrab)->TRB_ETOTAL
					(cTrab)->(DbSkip())
		 		End 
		 		nLin++
		 		@ nLin,50 PSAY "Total " + cOsTot
		 		@ nLin,125 PSAY TransForm(nQuanttp,"@E 999,999,999.99")
		 		@ nLin,139 PSAY TransForm(nValtp,"@E 999,999,999.99")
		 		nQuanttp := 0
		 		nValtp	 := 0
		 		nLin++
		 		@ nLin,00 PSAY Replicate("-", 210)
	 		End
		Case mv_par14 == 3
			While (cTrab)->(!EOF())
				cEntImp  := (cTrab)->TRB_ENTREG
				cEntrega := (cTrab)->TRB_ENTREG
				nLin++
				cDatTot := "Data de Entrega: " + cEntImp
				@ nLin,00 PSAY  cDatTot
				nLin+=2
				While (cTrab)->TRB_ENTREG == cEntrega
					Impressao()
					nQuanttp += (cTrab)->TRB_QUANT
					nValtp	 += (cTrab)->TRB_ETOTAL
					(cTrab)->(DbSkip())
		 		End 
		 		nLin++
		 		@ nLin,50 PSAY "Total " + cDatTot
		 		@ nLin,125 PSAY TransForm(nQuanttp,"@E 999,999,999.99")
		 		@ nLin,139 PSAY TransForm(nValtp,"@E 999,999,999.99")
		 		nQuanttp := 0
		 		nValtp	 := 0
		 		nLin++
		 		@ nLin,00 PSAY Replicate("-", 210)
	 		End
		Case mv_par14 == 4
			While (cTrab)->(!EOF())
				cStatus := (cTrab)->TRB_STATUS
				nLin++
				cStaTot := "Status: " + RetStatus((cTrab)->TRB_STATUS)
				@ nLin,00 PSAY  cStaTot
				nLin+=2
				While (cTrab)->TRB_STATUS == cStatus
					Impressao()
					nQuanttp += (cTrab)->TRB_QUANT
					nValtp	 += (cTrab)->TRB_ETOTAL
					(cTrab)->(DbSkip())
		 		End 
		 		nLin++
		 		@ nLin,50 PSAY "Total " + cStaTot
		 		@ nLin,125 PSAY TransForm(nQuanttp,"@E 999,999,999.99")
		 		@ nLin,139 PSAY TransForm(nValtp,"@E 999,999,999.99")
		 		nQuanttp := 0
		 		nValtp	 := 0
		 		nLin++
		 		@ nLin,00 PSAY Replicate("-", 210)
	 		End
		Case mv_par14 == 5
			While (cTrab)->(!EOF())
				cProduto := (cTrab)->TRB_CODPRO
				nLin++
				cProTot := "Produto: " + Alltrim((cTrab)->TRB_CODPRO) + " - " + Posicione("SB1",1,(cTrab)->TRB_CODPRO,"B1_DESCRI")
				@ nLin,00 PSAY  cProTot
				nLin+=2
				While (cTrab)->TRB_CODPRO == cProduto
					Impressao()
					nQuanttp += (cTrab)->TRB_QUANT
					nValtp	 += (cTrab)->TRB_ETOTAL
					(cTrab)->(DbSkip())
		 		End 
		 		nLin++
		 		@ nLin,50 PSAY "Total " + Alltrim(Substr(cProTot,1,55))
		 		@ nLin,125 PSAY TransForm(nQuanttp,"@E 999,999,999.99")
		 		@ nLin,139 PSAY TransForm(nValtp,"@E 999,999,999.99")
		 		nQuanttp := 0
		 		nValtp	 := 0
		 		nLin++
		 		@ nLin,00 PSAY Replicate("-", 210)
	 		End
		End Case
		nLin++
		@ nLin,50 PSAY "Total geral:"
		@ nLin,125 PSAY TransForm(aProc[1][2],"@E 999,999,999.99")
		@ nLin,139 PSAY TransForm(aProc[1][3],"@E 999,999,999.99")
	EndIf
EndIf

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o     ³ Impressao³ Autor ³ Guilherme Spadaccia   ³ Data ³ 28.10.2011 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o  ³Dados que serao impressos no reltorio que lista os itens da OS³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³                                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Impressao()

@ nLin,02 PSAY  (cTrab)->TRB_NUMOS
@ nLin,11 PSAY  (cTrab)->TRB_ITEM
@ nLin,16 PSAY  (cTrab)->TRB_SITEM
@ nLin,24 PSAY  (cTrab)->TRB_CODCLI
@ nLin,38 PSAY  (cTrab)->TRB_ENTREG
@ nLin,49 PSAY  Substr((cTrab)->TRB_ATEND,1,20)
@ nLin,70 PSAY  (cTrab)->TRB_CPAG
@ nLin,80 PSAY  Substr(RetStatus((cTrab)->TRB_STATUS),1,13)
@ nLin,94 PSAY  (cTrab)->TRB_CODPRO
@ nLin,115 PSAY  (cTrab)->TRB_NUMSER
@ nLin,125 PSAY  TransForm((cTrab)->TRB_QUANT,"@E 999,999,999.99")
@ nLin,139 PSAY  TransForm((cTrab)->TRB_ETOTAL,"@E 999,999,999.99")
@ nLin,158 PSAY  (cTrab)->TRB_CSERV
@ nLin,170 PSAY  (cTrab)->TRB_HORPRE
@ nLin,182 PSAY  (cTrab)->TRB_HORAPT
@ nLin,195 PSAY  (cTrab)->TRB_CODTEC
@ nLin,208 PSAY  (cTrab)->TRB_DSCTEC
nLin++

Return
