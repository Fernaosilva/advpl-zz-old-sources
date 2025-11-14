#Include "PROTHEUS.CH"
#Include "SM3C950.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} SM3C950
Relatório de Explosões

@author Felipe Leno
@since 21/12/2012

/*/
//-------------------------------------------------------------------
Function SM3C950()
Local cPerg       := "M3C950"
Local cTemp       := CriaTrab(,.F.)

//Cria e carrega perguntas
LoadPerg(cPerg)

If GetMv("MV_TREPORT", , 2) == 1
	Alert(STR0001)//"Relatório apenas em formato Personalizável. Verifique o parâmetro MV_TREPORT."
Else
	DBSelectArea("SZ4")
	
	//Cria tabela temporária
	CriTabTemp(cTemp)
	
	//Imprime o relatório		
	oReport := ReportDef(cPerg,cTemp)
	oReport:PrintDialog()
	
	//Limpa Filtro da SZ4
	DbSelectArea("SZ4")
	Set Filter To
	DBGoTop()
EndIf

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} LoadPerg
Cria e carrega Perguntas
@author Felipe Leno
@since 21/12/2012
/*/
//-------------------------------------------------------------------
Static Function LoadPerg(cPerg)

Local aPerg      := 	{;
						{cPerg,"01",STR0002,STR0002,STR0002,"mv_ch1","D",8,0,0,"G","","mv_par01","","","","01/01/12","","","","","","","","","","","","","","","","","","","","",""},; //"Data de:"
						{cPerg,"02",STR0003,STR0003,STR0003,"mv_ch2","D",8,0,0,"G","","mv_par02","","","","01/01/30","","","","","","","","","","","","","","","","","","","","",""},; //"Data até:"
						{cPerg,"03",STR0004,STR0004,STR0004,"mv_ch3","C",6,0,0,"G","","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","","SZ4"},;//"Número de:"
						{cPerg,"04",STR0005,STR0005,STR0005,"mv_ch4","C",6,0,0,"G","","mv_par04","","","","ZZZZZZ","","","","","","","","","","","","","","","","","","","","","SZ4"},;//"Número até:"
						{cPerg,"05",STR0006,STR0006,STR0006,"mv_ch5","C",15,0,0,"G","","mv_par05","","","","","","","","","","","","","","","","","","","","","","","","","SB1"},;//"Produto de:"
						{cPerg,"06",STR0007,STR0007,STR0007,"mv_ch6","C",15,0,0,"G","","mv_par06","","","","ZZZZZZZZZZZZZZZ","","","","","","","","","","","","","","","","","","","","","SB1"},;//"Produto até:"
						{cPerg,"07",STR0008,STR0008,STR0008,"mv_ch7","N",1,0,0,"C","","mv_par07","Pendentes","Pendentes","Pendentes","4","","Canceladas","Canceladas","Canceladas"," "," ","OP Gerada","OP Gerada","OP Gerada"," "," ","Todas","Todas","Todas"   ," "," "," "," "," "," ",""},;//"Status:"
						{cPerg,"08",STR0013,STR0013,STR0013,"mv_ch8","N",1,0,0,"C","","mv_par08","Nenhuma","Nenhuma","Nenhuma","","","Compras","Compras","Compras"," "," ","Produções","Produções","Produções"," "," ","Ambas","Ambas","Ambas"," "," "," "," "," "," ",""};//"Inforç.Consolidadas:"
						}


CreateSX1(aPerg)
Pergunte(cPerg,.F.)

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} ReportDef
ReportDef do Relatório de Explosões
@author Felipe Leno
@since 21/12/2012
/*/
//-------------------------------------------------------------------
Static Function ReportDef(cPerg, cTemp)

Local oReport
Local oSection
Local oSecComp
Local oSecProd

oReport:= TReport():New("SM3C950",STR0009,cPerg, {|oReport| ReportPrint(oReport,cTemp)},STR0010,,,,,.F.)//"Explosões"
oReport:SetLandscape()
oReport:SetTotalInLine(.F.)

//--------------------------------------
//Explosões
//--------------------------------------
oSection := TRSection():New(oReport,STR0010,{"SZ4"})//Explosões
TRCell():New(oSection,"Z4_NUM"    ,"SZ4") //Número da Explosão
TRCell():New(oSection,"Z4_DATA"   ,"SZ4") // Data
TRCell():New(oSection,"Z4_CODPROD","SZ4") //Código do Produto
TRCell():New(oSection,"Z4_DESCRI" ,"SZ4",STR0012,"@!",100,/*lPixel*/,{||Posicione("SB1",1,SZ4->Z4_CODPROD,"B1_DESCRI")},"LEFT") //Descrição
TRCell():New(oSection,"Z4_CODUM"  ,"SZ4") //Unidade de medida
TRCell():New(oSection,"Z4_LOCAL"  ,"SZ4") //Armazem
TRCell():New(oSection,"Z4_QUANT"  ,"SZ4",STR0011) //Quantidade

//--------------------------------------
//Compras
//--------------------------------------
oSecComp := TRSection():New(oReport,STR0014,{"SZ5"})//Compras
TRCell():New(oSecComp,"CODPROD",cTemp,STR0016,PesqPict("SZ5","Z5_CODPROD"),TamSX3("Z5_CODPROD")[1],/*lPixel*/,{||(cTemp)->CODPROD},"LEFT") //"Código do Produto"
TRCell():New(oSecComp,"DESCRI" ,cTemp,STR0017,PesqPict("SZ5","Z5_DESCPROD"),TamSX3("Z5_DESCPROD")[1],/*lPixel*/,{||(cTemp)->DESCRI},"LEFT") //"Descrição do Produto"
TRCell():New(oSecComp,"UNIDADE",cTemp,STR0018,PesqPict("SB1","B1_CODUM"),TamSX3("B1_CODUM")[1],/*lPixel*/,{||(cTemp)->UNIDADE},"LEFT") //"Un."
TRCell():New(oSecComp,"NECESS" ,cTemp,STR0019,PesqPict("SZ5","Z5_QUANT"),TamSX3("Z5_QUANT")[1],/*lPixel*/,{||(cTemp)->QUANT},"RIGHT",,"RIGHT") //"Neces."
TRCell():New(oSecComp,"ESTOQ"  ,cTemp,STR0021,PesqPict("SZ5","Z5_QUANT"),TamSX3("Z5_QUANT")[1],/*lPixel*/,{||(cTemp)->ESTOQ},"RIGHT",,"RIGHT") //"Estoque"
TRCell():New(oSecComp,"SALDO"  ,cTemp,STR0022,PesqPict("SZ5","Z5_QUANT"),TamSX3("Z5_QUANT")[1],/*lPixel*/,{||(cTemp)->SALDO},"RIGHT",,"RIGHT") //"Saldo Neces."

//--------------------------------------
//Produções
//--------------------------------------
oSecProd := TRSection():New(oReport,STR0015,{"SZ5"})//Compras
TRCell():New(oSecProd,"CODPROD",cTemp,STR0016,PesqPict("SZ5","Z5_CODPROD"),TamSX3("Z5_CODPROD")[1],/*lPixel*/,{||(cTemp)->CODPROD},"LEFT") //"Código do Produto"
TRCell():New(oSecProd,"DESCRI" ,cTemp,STR0017,PesqPict("SZ5","Z5_DESCPROD"),TamSX3("Z5_DESCPROD")[1],/*lPixel*/,{||(cTemp)->DESCRI},"LEFT") //"Descrição do Produto"
TRCell():New(oSecProd,"UNIDADE",cTemp,STR0018,PesqPict("SB1","B1_CODUM"),TamSX3("B1_CODUM")[1],/*lPixel*/,{||(cTemp)->UNIDADE},"LEFT") //"Un."
TRCell():New(oSecProd,"NECESS" ,cTemp,STR0019,PesqPict("SZ5","Z5_QUANT"),TamSX3("Z5_QUANT")[1],/*lPixel*/,{||(cTemp)->QUANT},"RIGHT",,"RIGHT") //"Neces."
TRCell():New(oSecProd,"ESTOQ"  ,cTemp,STR0021,PesqPict("SZ5","Z5_QUANT"),TamSX3("Z5_QUANT")[1],/*lPixel*/,{||(cTemp)->ESTOQ},"RIGHT",,"RIGHT") //"Estoque"
TRCell():New(oSecProd,"SALDO"  ,cTemp,STR0022,PesqPict("SZ5","Z5_QUANT"),TamSX3("Z5_QUANT")[1],/*lPixel*/,{||(cTemp)->SALDO},"RIGHT",,"RIGHT") //"Saldo Neces."

Return oReport

//-------------------------------------------------------------------
/*/{Protheus.doc} ReportPrint
Imprime Relatório de Explosao
@author Felipe Leno
@since 21/12/2012
/*/
//-------------------------------------------------------------------
Static Function ReportPrint(oReport,cTemp)
Local oSection1  := oReport:Section(1)
Local oSection2  := oReport:Section(2)
Local oSection3  := oReport:Section(3)
Local cFilter    := ""
Local dDataDe    := mv_par01
Local dDataAte   := mv_par02
Local cNumDe     := mv_par03
Local cNumAte    := mv_par04
Local cProdDe    := mv_par05
Local cProdAte   := mv_par06
Local cStatus    := cValToChar(mv_par07)

DbSelectArea("SZ5")
DbSetOrder(1)

DbSelectArea("SZ4")
DbSetOrder(1)

cFilter:= "'"+DTOS(dDataDe)+"'<= DTOS(Z4_DATA) .and. DTOS(Z4_DATA)<='"+DTOS(dDataAte)+"'"+;
			".And. '"+cNumDe+"'<= Z4_NUM .and. Z4_NUM<='"+cNumAte+"'.And.'"+cProdDe+"'<= Z4_CODPROD .and. Z4_CODPROD<='"+cProdAte+"'";

//Se não estiver selecionado para imprimir todos, adiciona filtro por status
If	cStatus <> "4" 		
	cFilter += ".And. Z4_STATUS == '"+cStatus+"'"
EndIf

//Filtra a tabela
DbSetFilter({||&cFilter},cFilter)
DbGoTop()

oSection1:Init()
While SZ4->(!EOF())
	//Faz a impressão das Explosões
	oSection1:PrintLine()
	
	If mv_par08 > 1
		If SZ5->(DbSeek(xFilial("SZ5")+SZ4->Z4_NUM))
			While SZ5->(!EOF()) .And. SZ4->Z4_FILIAL+SZ4->Z4_NUM == SZ5->Z5_FILIAL+SZ5->Z5_NUM
			
				If SZ5->Z5_QTACOM == 0 //apenas se houver quantidade a comprar ou a produzir
					SZ5->(DbSkip())
					Loop
				EndIf
				//Preenche a tabela temporária com as informações pertinentes a essa explosão
				If (cTemp)->(DbSeek(SZ5->Z5_CODPROD))
					RecLock(cTemp, .F.)
					(cTemp)->QUANT   += SZ5->Z5_QUANT
					(cTemp)->SALDO   += SZ5->Z5_QTACOM
					MsUnlock()
				Else
					RecLock(cTemp, .T.)
					(cTemp)->NUM     := SZ5->Z5_NUM
					(cTemp)->CODPROD := SZ5->Z5_CODPROD
					(cTemp)->DESCRI  := Posicione("SB1",1,SZ5->Z5_CODPROD,"B1_DESCRI")
					(cTemp)->UNIDADE := Posicione("SB1",1,SZ5->Z5_CODPROD,"B1_CODUM")
					(cTemp)->QUANT   := SZ5->Z5_QUANT
					(cTemp)->ESTOQ   := SZ5->Z5_SLDESTQ
					(cTemp)->SALDO   := SZ5->Z5_QTACOM
					(cTemp)->TIPO    := SZ5->Z5_TIPO
					MsUnlock()
				EndIf
				SZ5->(DbSkip())
			End
		EndIf
	EndIf
	
	SZ4->(DbSkip())
End
oSection1:Finish()

//altera o indice da tabela temporaria
IndRegua(cTemp,cTemp,"TIPO+NUM+CODPROD",,,STR0023)//"Indice Temporário..."
If mv_par08 == 2 .Or. mv_par08 == 4
	If (cTemp)->(DbSeek("2"))
		oReport:SkipLine(2)
		oReport:PrintText("Produtos a Comprar")
		oReport:ThinLine()
		oSection2:Init()
		While (cTemp)->(!EOF()) .And. (cTemp)->TIPO == "2"
			oSection2:PrintLine()
			(cTemp)->(DbSkip())
		End
		oSection2:Finish()
	EndIf
EndIf

If mv_par08 == 3 .Or. mv_par08 == 4
	If (cTemp)->(DbSeek("1"))
		oReport:SkipLine(2)
		oReport:PrintText("Produtos a Fabricar")
		oReport:ThinLine()
		oSection3:Init()
		While (cTemp)->(!EOF()) .And. (cTemp)->TIPO == "1"
			oSection3:PrintLine()
			(cTemp)->(DbSkip())
		End
	EndIf
	oSection3:Finish()
EndIf

//Limpa o Filtro
DbSelectArea("SZ4")
DbClearFilter()

//Apaga a tabela temporária
DbSelectArea(cTemp)
DbCloseArea()
FErase(cTemp+GetDbExtension())
FErase(cTemp+OrdBagExt())

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} CriTabTemp(cTemp)
Cria a tabela temporária
@author Guilherme Spadaccia
@since 18/12/2013
/*/
//-------------------------------------------------------------------
Static Function CriTabTemp(cTemp)
Local aArqTemp := {}

//Define estrutura da tabela
AAdd(aArqTemp,{"NUM"     ,"C",06,0})
AAdd(aArqTemp,{"CODPROD" ,"C",15,0})
AAdd(aArqTemp,{"DESCRI"  ,"C",100,0})
AAdd(aArqTemp,{"UNIDADE" ,"C",02,0})
AAdd(aArqTemp,{"QUANT"   ,"N",14,5})
AAdd(aArqTemp,{"ESTOQ"   ,"N",14,5})
AAdd(aArqTemp,{"PROCESS" ,"N",14,5})
AAdd(aArqTemp,{"SALDO"   ,"N",14,5})
AAdd(aArqTemp,{"TIPO"    ,"C",01,0})

//Cria arquivo temporário
DbCreate(cTemp,aArqTemp)
DbUseArea(.T.,,cTemp,cTemp,.F.,.F.)

//Define Indice da tabela temporária
IndRegua(cTemp,cTemp,"CODPROD+NUM",,,STR0023)//"Indice Temporário..."

Return