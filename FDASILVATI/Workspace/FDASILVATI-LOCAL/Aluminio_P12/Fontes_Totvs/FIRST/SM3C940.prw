#Include "PROTHEUS.CH"
#Include "SM3C940.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} SM3C940
Relatório de Explosão por item

@param lBrw Tipo: BOOLEAN Indica se está sendo acionado pelo Browse
@author Felipe Leno
@since 20/12/2012

*/
//-------------------------------------------------------------------
Function SM3C940(lBrw)
Local cPerg 		:= "M3C940"
Local cTemp		:= ""


Default lBrw := .F.

//Cria e carrega perguntas
LoadPerg(cPerg,lBrw)

If GetMv("MV_TREPORT", , 2) == 1
	Alert(STR0001)//"Relatório apenas em formato Personalizável. Verifique o parâmetro MV_TREPORT."
Else
	DBSelectArea("SZ4")
		
	oReport := ReportDef(cPerg,@cTemp,lBrw)
	oReport:PrintDialog()
	DbSelectArea(cTemp)
	DbCloseArea()
	FErase(cTemp+GetDbExtension())
	FErase(cTemp+OrdBagExt())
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
@since 20/12/2012
/*/
//-------------------------------------------------------------------
Static Function LoadPerg(cPerg,lBrw)

Local aPerg      := 	{;
						{cPerg,"01",STR0002,STR0002,STR0002,"mv_ch1","D",8,0,0,"G","","mv_par01","","","","01/01/12","","","","","","","","","","","","","","","","","","","","",""},; //"Data de:"
						{cPerg,"02",STR0003,STR0003,STR0003,"mv_ch2","D",8,0,0,"G","","mv_par02","","","","01/01/30","","","","","","","","","","","","","","","","","","","","",""},; //"Data até:"
						{cPerg,"03",STR0004,STR0004,STR0004,"mv_ch3","C",6,0,0,"G","","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","","SZ4"},;//"Número de:"
						{cPerg,"04",STR0005,STR0005,STR0005,"mv_ch4","C",6,0,0,"G","","mv_par04","","","","ZZZZZZ","","","","","","","","","","","","","","","","","","","","","SZ4"},;//"Número até:"
						{cPerg,"05",STR0006,STR0006,STR0006,"mv_ch5","C",15,0,0,"G","","mv_par05","","","","","","","","","","","","","","","","","","","","","","","","","SB1"},;//"Produto de:"
						{cPerg,"06",STR0007,STR0007,STR0007,"mv_ch6","C",15,0,0,"G","","mv_par06","","","","ZZZZZZZZZZZZZZZ","","","","","","","","","","","","","","","","","","","","","SB1"},;//"Produto até:"
						{cPerg,"07",STR0008,STR0008,STR0008,"mv_ch7","N",1,0,0,"C","","mv_par07","Sim","Sim","Sim","","","Não","Não","Não","","","","","","","","","","","","","","","","",""},;//"Considera OP em Proc.:"
						{cPerg,"08",STR0009,STR0009,STR0009,"mv_ch8","N",1,0,0,"C","","mv_par08","Sim","Sim","Sim","","","Não","Não","Não","","","","","","","","","","","","","","","","",""},;//"Considera Estoque:"
						{cPerg,"09",STR0010,STR0010,STR0010,"mv_ch9","N",1,0,0,"C","","mv_par09","Pendentes","Pendentes","Pendentes","4","","Canceladas","Canceladas","Canceladas"," "," ","OP Gerada","OP Gerada","OP Gerada"," "," ","Todas","Todas","Todas"   ," "," "," "," "," "," ",""};//"Status:"
						}


CreateSX1(aPerg)
Pergunte(cPerg,.F.)
//Caso seja acionado pelo Browse, carrega os dados da Explosão posicionada.
If(lBrw)
	mv_par01 := SZ4->Z4_DATA
	mv_par02 := SZ4->Z4_DATA
	mv_par03 := SZ4->Z4_NUM
	mv_par04 := SZ4->Z4_NUM
	mv_par05 := SZ4->Z4_CODPROD
	mv_par06 := SZ4->Z4_CODPROD
	mv_par09 := 4  //Todas
EndIf

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} ReportDef
ReportDef do Relatório de Explosão por itens
@author Felipe Leno
@since 20/12/2012
/*/
//-------------------------------------------------------------------
Static Function ReportDef(cPerg,cTemp,lBrw)

Local oReport
Local oSecAcab
Local oSecComp
Local oSecTipo

oReport:= TReport():New("SM3C940",STR0012, ;//"Relatório de Explosão por Itens"
	Iif(lBrw,Nil,cPerg), {|oReport| ReportPrint(oReport,@cTemp)},STR0013,,,,,.F.)//"Explosão por Itens"
oReport:SetLandscape()
oReport:SetTotalInLine(.F.)

oSecAcab := TRSection():New(oReport,STR0014,{"SZ4"})//Produto Acabado
oSecAcab:SetPageBreak(.T.) //Salta página ao terminar a seção

TRCell():New(oSecAcab,"Z4_NUM"    ,"SZ4") //Número da Explosão
TRCell():New(oSecAcab,"Z4_CODPROD","SZ4") //Código do Produto
TRCell():New(oSecAcab,"Z4_QUANT"  ,"SZ4",STR0024) //Quantidade
TRCell():New(oSecAcab,"Z4_DATA"   ,"SZ4") // Data

oSecTipo := TRSection():New(oSecAcab,STR0015,{})//Tipo de Componente
oSecTipo:SetHeaderBreak(.F.)
oSecTipo:SetHeaderPage(.F.)
oSecTipo:SetHeaderSection(.F.)
oSecTipo:SetEditCell(.F.)

TRCell():New(oSecTipo,"BRANCO",,"","@!",20,/*lPixel*/,{||space(20)},"LEFT") //Espaço em branco
TRCell():New(oSecTipo,"TIPO  ",,"","@!",150,/*lPixel*/,{||GetTpText(cTemp)},"LEFT") //Texto do Tipo de Componente

oSecComp := TRSection():New(oSecAcab,STR0016,{"SZ5"})//Componentes

//Posicionamento na Tabela de componentes
TRPosition():New(oSecComp,"SZ5",2,{|| xFilial("SZ5") + (cTemp)->NUM  + (cTemp)->CODPROD})

TRCell():New(oSecComp,"CODPROD",cTemp,STR0017,PesqPict("SZ5","Z5_CODPROD"),TamSX3("Z5_CODPROD")[1],/*lPixel*/,{||(cTemp)->CODPROD},"LEFT") //"Código do Produto"
TRCell():New(oSecComp,"DESCRI" ,cTemp,STR0018,PesqPict("SZ5","Z5_DESCPROD"),TamSX3("Z5_DESCPROD")[1],/*lPixel*/,{||(cTemp)->DESCRI},"LEFT") //"Descrição do Produto"
TRCell():New(oSecComp,"UNIDADE",cTemp,STR0019,PesqPict("SB1","B1_CODUM"),TamSX3("B1_CODUM")[1],/*lPixel*/,{||(cTemp)->UNIDADE},"LEFT") //"Un."
TRCell():New(oSecComp,"NECESS" ,cTemp,STR0020,PesqPict("SZ5","Z5_QUANT"),TamSX3("Z5_QUANT")[1],/*lPixel*/,{||(cTemp)->QUANT},"RIGHT",,"RIGHT") //"Neces."
TRCell():New(oSecComp,"PROCESS",cTemp,STR0021,PesqPict("SZ5","Z5_QUANT"),TamSX3("Z5_QUANT")[1],/*lPixel*/,{||(cTemp)->PROCESS},"RIGHT",,"RIGHT") //"Em Proces."
TRCell():New(oSecComp,"ESTOQ"  ,cTemp,STR0022,PesqPict("SZ5","Z5_QUANT"),TamSX3("Z5_QUANT")[1],/*lPixel*/,{||(cTemp)->ESTOQ},"RIGHT",,"RIGHT") //"Estoque"
TRCell():New(oSecComp,"SALDO"  ,cTemp,STR0023,PesqPict("SZ5","Z5_QUANT"),TamSX3("Z5_QUANT")[1],/*lPixel*/,{||(cTemp)->SALDO},"RIGHT",,"RIGHT") //"Saldo Neces."


Return oReport

//-------------------------------------------------------------------
/*/{Protheus.doc} ReportPrint
Imprime Relatório de Explosao
@author Felipe Leno
@since 20/12/2012
/*/
//-------------------------------------------------------------------
Static Function ReportPrint(oReport,cTemp)

Local oSecAcab  :=oReport:Section(1)
Local oSecComp  :=oSecAcab:Section(2)
Local oSecTipo  :=oSecAcab:Section(1)
Local cTemp     := {}

Local lConsEst  := mv_par08==1  //COnsidera estoque
Local lConsProce:= mv_par07==1  //Considera OP em Processo

//Constroi arquivo temporário.
M3C940Temp(@cTemp)


//Popula a Tabela temporária
TempProc(cTemp,oReport)

SZ4->(DBGoTop())

oReport:SetMeter((cTemp)->(RecCount()))

//========================================================
// Desabilita a impressão das colunas de estoque caso
// o relatório esteja parametrizado para não mostrá-las.
//========================================================
If !lConsEst
	oSecComp:Cell("PROCESS"):Disable()
	oSecComp:Cell("ESTOQ"):Disable()
	oSecComp:Cell("SALDO"):Disable()
ElseIf !lConsProce
	oSecComp:Cell("PROCESS"):Disable()
EndIf

//Define Filtro correto para o TReport
oSecAcab:SetFilter(SZ4->(DBFilter()))
//Filtro da tabela SZ5 é definido na montagem do arquivo temp.
oSecComp:SetFilter("")
While(! SZ4->(EOF()))
	//Inicia impressão da explosão
	oSecAcab:Init()
	oSecAcab:PrintLine()
	If((cTemp)->(DBSeek(SZ4->Z4_NUM+"2"))) //Impressão de produtos Comprados
		//Realiza a impressão da seção de Tipo (Comprado)
		oSecTipo:Init()
		oSecTipo:PrintLine()
		oSecTipo:Finish()
		oReport:ThinLine()
		oReport:SkipLine()
			
		oSecComp:Init()
		//Enquanto se tratar de itens de uma mesma explosão, imprime
		While( !(cTemp)->(EOF()) .And. (cTemp)->NUM==SZ4->Z4_NUM .And. (cTemp)->TIPO == "2")
			oSecComp:PrintLine()
			(cTemp)->(DBSkip())
			oReport:IncMeter()
		EndDo
		oSecComp:Finish()
	EndIf
	TRPosition():New(oSecComp,"SZ5",1,{|| xFilial("SZ5")+SZ4->Z4_NUM})
	If((cTemp)->(DBSeek(SZ4->Z4_NUM+"1"))) //Impressão de produtos Fabricados
		//Realiza a impressão da seção de Tipo (Fabricado)
		oSecTipo:Init()
		oSecTipo:PrintLine()
		oSecTipo:Finish()
		oReport:ThinLine()
		oReport:SkipLine()
			
		oSecComp:Init()
		//Enquanto se tratar de itens de uma mesma explosão, imprime
		While( !(cTemp)->(EOF()) .And. (cTemp)->NUM==SZ4->Z4_NUM .And. (cTemp)->TIPO == "1")
			oSecComp:PrintLine()
			(cTemp)->(DBSkip())
			oReport:IncMeter()
		EndDo
		oSecComp:Finish()
	
	EndIf
	//Termina impressão da explosão
	oSecAcab:Finish()
			
	SZ4->(DBSkip()) //Próxima explosão
EndDo 
	
Return


//-------------------------------------------------------------------
/*/{Protheus.doc} M3C940Temp
Constroi arquivo temporário
@author Felipe Leno
@since 20/12/2012
/*/
//-------------------------------------------------------------------
Static Function M3C940Temp(cTemp)
Local aArqTemp  := {}

cTemp      := CriaTrab(,.F.)
AAdd(aArqTemp,{"NUM"     ,"C",06,0})
AAdd(aArqTemp,{"CODPROD" ,"C",15,0})
AAdd(aArqTemp,{"DESCRI"  ,"C",100,0})
AAdd(aArqTemp,{"UNIDADE" ,"C",02,0})
AAdd(aArqTemp,{"QUANT"   ,"N",14,5})
AAdd(aArqTemp,{"ESTOQ"   ,"N",14,5})
AAdd(aArqTemp,{"PROCESS" ,"N",14,5})
AAdd(aArqTemp,{"SALDO"   ,"N",14,5})
AAdd(aArqTemp,{"TIPO"    ,"C",01,0})


//-- Cria Arquivo de Trabalho
DbCreate(cTemp,aArqTemp)
DbUseArea(.T.,,cTemp,cTemp,.F.,.F.)

//Define índice
IndRegua(cTemp,cTemp,"NUM+TIPO+CODPROD",,,STR0011)//"Indice Temporário..."

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} TempProc
Popula a Tabela Temporária
@author Felipe Leno
@since 20/12/2012
/*/
//-------------------------------------------------------------------
Static Function TempProc(cTemp,oReport)
Local aArea	 := GetArea()
Local aAreaSZ4 := SZ4->(GetArea())
Local aAreaSZ5 := SZ5->(GetArea())
Local cFilter	 := ""
Local cFiltroZ5:= ""

Local dDataDe  := mv_par01
Local dDataAte := mv_par02
Local cNumDe   := mv_par03
Local cNumAte  := mv_par04
Local cProdDe  := mv_par05
Local cProdAte := mv_par06
Local cStatus  := cValToChar(mv_par09)

cFilter:= "'"+DTOS(dDataDe)+"'<= DTOS(Z4_DATA) .and. DTOS(Z4_DATA)<='"+DTOS(dDataAte)+"'"+;
			".And. '"+cNumDe+"'<= Z4_NUM .and. Z4_NUM<='"+cNumAte+"'.And.'"+cProdDe+"'<= Z4_CODPROD .and. Z4_CODPROD<='"+cProdAte+"'";

//Se não estiver selecionado para imprimir todos, adiciona filtro por status
If	cStatus <> "4" 		
	cFilter += ".And. Z4_STATUS == '"+cStatus+"'"
EndIf

//Adiciona FIltro de Usuário
If !Empty(oReport:Section(1):GetAdvplExp("SZ4"))
	cFilter+=".And.("+oReport:Section(1):GetAdvplExp("SZ4")+")"
EndIf

//Adiciona FIltro de Usuário dos componentes
If !Empty(oReport:Section(1):GetAdvplExp("SZ5"))
	cFiltroZ5:="SZ5->("+oReport:Section(1):GetAdvplExp("SZ5")+")"
EndIf

DBSelectArea("SZ4")
Set Filter To &cFilter
DBGoTop()

//Verifica todas as Explosões que atendem ao parâmetro.
While !SZ4->(EOF())
	GeraTemp(cTemp,cFiltroZ5)	
	SZ4->(DBSkip())
EndDo


RestArea(aAreaSZ4)
RestArea(aAreaSZ5)
RestArea(aArea)
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} GeraTemp
Preenche a tabela temporária com as linhas referentes a uma explosao
@author Felipe Leno
@since 20/12/2012
/*/
//-------------------------------------------------------------------
Static Function GeraTemp(cTemp,cFilter)
Local lImprime  := .T.
Local lConsEst  := mv_par08==1  //COnsidera estoque
Local lConsProce:= mv_par07==1  //Considera OP em Processo

Local aArea     := GetArea()
Local aAreaZ5   := SZ5->(GetArea())

SZ5->(DBSetOrder(1))

//Posiciona nos Itens da Explosão Atual
If (SZ5->(DbSeek(xFilial("SZ5")+SZ4->Z4_NUM)))
	//Gera uma linha do temporário para cada Item da Explosão
	While SZ5->(!EOF() .And. Z5_NUM==SZ4->Z4_NUM)
		lImprime := .T.
		//Avalia Filtro de usuário
		If !Empty(cFilter)
			lImprime := &cFilter
		EndIf
		
		If lImprime
			RecLock(cTemp,.T.)
			(cTemp)->NUM     := SZ5->Z5_NUM
			(cTemp)->CODPROD := SZ5->Z5_CODPROD
			(cTemp)->DESCRI  := Posicione("SB1",1,SZ5->Z5_CODPROD,"B1_DESCRI")
			(cTemp)->UNIDADE := Posicione("SB1",1,SZ5->Z5_CODPROD,"B1_CODUM")
			(cTemp)->QUANT   := SZ5->Z5_QUANT
			(cTemp)->PROCESS := CalcProces(lConsEst,lConsProce) //Calcula quantidades em processo para esta linha da explosão
			(cTemp)->ESTOQ   := CalcEstoq(lConsEst)  //Calcula quantidades em estoque.
			(cTemp)->SALDO   := CalcSal(cTemp)
			(cTemp)->TIPO    := SZ5->Z5_TIPO
		EndIf

		SZ5->(DbSkip())
	EndDo
EndIf

RestArea(aAreaZ5)
RestArea(aArea)

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} CalcProces
Calcula as quantidades em processo para um determinado produto

@param lConsEst Tipo: BOOLEAN Considera Estoque?
@param lConsProce Tipo: BOOLEAN Considera OPs em processo?

@author Felipe Leno
@since 21/12/2012
/*/
//-------------------------------------------------------------------
Function CalcProces(lConsEst,lConsProce)
Local nQuant := 0

//Apenas calcula quantidade em processo se os parâmetros assim determinarem.
If lConsEst .And. lConsProce
	//Recupera grupo de perguntas da ordem de produção
	Pergunte("M3M060",.F.)
	
	//Função q determina Quantidade em processo de OP
	nQuant:= SaldOPProc()
	
	//Recupera perguntas desta rotina
	Pergunte("M3C940",.F.)
EndIf
Return nQuant

//-------------------------------------------------------------------
/*/{Protheus.doc} SaldOPProc
Calcula as quantidades em processo para um determinado produto

@author Felipe Leno
@since 21/12/2012
/*/
//-------------------------------------------------------------------
Static Function SaldOPProc()
Local nRet := 0
Local cFilter  := ""
//-------------------------------------------------------------
//Copiado do AlocSald para buscar corretamente quantidades
// em estoque
//-------------------------------------------------------------
If mv_par01 = 1
	cFilter := " B2_FILIAL        = '" + xFilial("SB2") + "' "
	cFilter += " .And. B2_LOCAL   = '" + SB1->B1_LOCAL  + "' "
	cFilter += " .And. B2_CODPROD = '" + SB1->B1_CODPROD+ "' "

Else
	cFilter := " B2_FILIAL        = '" + xFilial("SB2") + "' "
	cFilter += " .And. B2_LOCAL  >= '" + mv_par02       + "' "
	cFilter += " .And. B2_LOCAL  <= '" + mv_par03       + "' "
	cFilter += " .And. B2_CODPROD = '" + SB1->B1_CODPROD+ "' "

Endif
If SB1->B1_RASTRO == "L"
	cFilter += " .And. !Empty(B2_LOTE) "
Else
	cFilter += " .And. Empty(B2_LOTE) "
EndIf			

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Faco filtro no SB2 de acordo com parametros³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
SB2->( dbSetFilter({|| &cFilter },cFilter)  ) 

If SB1->B1_RASTRO == "L"
	SB2->( DbSetOrder(3) )
Else
	SB2->( DbSetOrder(2) )
EndIf
SB2->( DbGoTop() )

Do While SB2->(!Eof() )
	nRet += SB2->B2_SALOPE
	nRet -= SB2->B2_SALOPS
	SB2->( DbSkip() )
EndDo
SB2->( DbClearFilter() )

Return nRet

//-------------------------------------------------------------------
/*/{Protheus.doc} CalcEstoq
Calcula a quantidade em estoque de algum produto

@param lConsEst Tipo: BOOLEAN Considera Estoque?
@author Felipe Leno
@since 21/12/2012
/*/
//-------------------------------------------------------------------
Function CalcEstoq(lConsEst)
Local nRet    := 0
//Apenas calcula quantidade em processo se os parâmetros assim determinarem.
If lConsEst 
	//Recupera grupo de perguntas da ordem de produção
	Pergunte("M3M060",.F.)
	
	//Função que determina Quantidade em estoque
	nRet:= AlocSald( { SZ5->Z5_CODPROD,SZ5->Z5_LOCAL,,,} ,SZ5->Z5_QUANT,,.F.)
	
	//Recupera perguntas desta rotina
	Pergunte("M3C940",.F.)

EndIf

Return nRet

//-------------------------------------------------------------------
/*/{Protheus.doc} GetTpText
Retorna o texto para o tipo de produto atual (Fabricado ou Comprado)

@param cTemp Tipo: CHARACTER Tabela Temporária
@author Felipe Leno
@since 21/12/2012
/*/
//-------------------------------------------------------------------
Static Function GetTpText(cTemp)
Local cTipo      := (cTemp)->TIPO
Local cRet      := ""
//Verifica se é produto comprado ou fabricado
Do Case 
	Case cTipo == "1" //Fabricado
		cRet := "*** Produtos Fabricados"
	Case cTipo == "2" //Comprado
		cRet := "*** Produtos Comprados"
EndCase
Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} CalcSal
Calcula o Saldo de um produto

@param cTemp Tipo: CHARACTER Tabela Temporária
@author Felipe Leno
@since 21/12/2012
/*/
//-------------------------------------------------------------------
Function CalcSal(cTemp)
Local nRet     := 0

nRet := (cTemp)->(QUANT - PROCESS - Iif(ESTOQ < 0, 0, ESTOQ))

//Caso resulte e saldo negativo, significa que há disponibilidade de estoque para atender à demanda
If (nRet < 0)
	nRet := 0
EndIf


Return nRet
 