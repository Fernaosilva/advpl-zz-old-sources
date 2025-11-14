#INCLUDE "SM4C170.ch"
#Include "Protheus.ch"

//-------------------------------------------------------------------
/*/{Protheus.doc} SM4C170
Relatório de Tabela de Preços
@author Felipe Leno
@since 22/08/2012
/*/
//-------------------------------------------------------------------
Function SM4C170()
Local cPerg 		:= "M4C170"
Local cTemp		:= ""
//Cria e carrega perguntas
LoadPerg(cPerg)

If GetMv("MV_TREPORT", , 2) == 1
	Alert(STR0001)//"Relatório apenas em formato Personalizável. Verifique o parâmetro MV_TREPORT."
Else
	DBSelectArea("DA1")
	
	//Ordem por código do produto
	DBSetOrder(1) //DA1_FILIAL+DA1_CODTAB+DA1_CODPRO+DA1_INDLOT+DA1_ITEM
		
	oReport:= ReportDef(cPerg,@cTemp)
	oReport:PrintDialog()
	DbSelectArea(cTemp)
	DbCloseArea()
	FErase(cTemp+GetDbExtension())
	FErase(cTemp+OrdBagExt())
	//Limpa Filtro da DA0
	DbSelectArea("DA0")
	Set Filter To
	DBGoTop()
EndIf

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} LoadPerg
Cria e carrega Perguntas
@author Felipe Leno
@since 22/08/2012
/*/
//-------------------------------------------------------------------
Static Function LoadPerg(cPerg)

Local aPerg      := 	{;
						{cPerg,"01",STR0002,STR0002,STR0002,"mv_ch1","C",3,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","DA0"},; //"Tabela de:"
						{cPerg,"02",STR0003,STR0003,STR0003,"mv_ch2","C",3,0,0,"G","","mv_par02","","","","ZZZ","","","","","","","","","","","","","","","","","","","","","DA0"},; //"Tabela até:"
						{cPerg,"03",STR0004,STR0004,STR0004,"mv_ch3","C",15,0,0,"G","","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","","SB1"},;//"Produto de:"
						{cPerg,"04",STR0005,STR0005,STR0005,"mv_ch4","C",15,0,0,"G","","mv_par04","","","","ZZZZZZZZZZZZZZZ","","","","","","","","","","","","","","","","","","","","","SB1"},;//"Produto até:"
						{cPerg,"05",STR0006,STR0006,STR0006,"mv_ch5","C",4,0,0,"G","","mv_par05","","","","","","","","","","","","","","","","","","","","","","","","","SBM"},;//"Grupo de:"
						{cPerg,"06",STR0007,STR0007,STR0007,"mv_ch6","C",4,0,0,"G","","mv_par06","","","","ZZZZ","","","","","","","","","","","","","","","","","","","","","SBM"},;//"Grupo até:"
						{cPerg,"07",STR0008,STR0008,STR0008,"mv_ch7","C",2,0,0,"G","","mv_par07","","","","","","","","","","","","","","","","","","","","","","","","","SA8"},;//"Estado de:"
						{cPerg,"08",STR0009,STR0009,STR0009,"mv_ch8","C",2,0,0,"G","","mv_par08","","","","ZZ"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," ","SA8"},;//"Estado até:"
						{cPerg,"09",STR0010,STR0010,STR0010,"mv_ch9","N",1,0,0,"C","","mv_par09","Nenhum","Nenhum","Nenhum","","","Grupo","Grupo","Grupo"," "," ","Estado","Estado","Estado"," "," ","Região","Região","Região"," "," "," "," "," "," ",""},;//"Agrupamento Por:"
						{cPerg,"10",STR0011,STR0011,STR0011,"mv_cha","N",1,0,0,"C","","mv_par10","Cod. Produto","Cod. Produto","Cod. Produto","","","Desc. Produto","Desc. Produto","Desc. Produto"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," ",""},;//"Ordem Por:"
						{cPerg,"11",STR0012,STR0012,STR0012,"mv_chb","N",1,0,0,"C","","mv_par11","Sim","Sim","Sim","","","Não","Não","Não"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," ",""};//"Imprime Prc Zerado?"
						}


CreateSX1(aPerg)
Pergunte(cPerg,.F.)

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} M4C170Temp
Constroi arquivo temporário
@author Felipe Leno
@since 22/08/2012
/*/
//-------------------------------------------------------------------
Static Function M4C170Temp(cTemp,aArqTemp,nOrd)
Local cFieldGrp	:= "" //Campo do índice relacionado ao agrupamento
Local cFieldOrd	:= "" //Campo do índice relacionado à ordem

cTemp      := CriaTrab(,.F.)
AAdd(aArqTemp,{"FILIAL"     ,"C",04,0})
AAdd(aArqTemp,{"CODPRO"     ,"C",15,0})
AAdd(aArqTemp,{"DESCRI"     ,"C",100,0})
AAdd(aArqTemp,{"GRUPO"      ,"C",04,0})
AAdd(aArqTemp,{"UNIDADE"    ,"C",02,0})
AAdd(aArqTemp,{"PRCVEN"     ,"N",14,5})
AAdd(aArqTemp,{"ESTADO"     ,"C",02,0})
AAdd(aArqTemp,{"REGIAO"     ,"C",06,0})
AAdd(aArqTemp,{"QTDLOT"     ,"N",09,2})
AAdd(aArqTemp,{"CODTAB"     ,"C",03,0})
AAdd(aArqTemp,{"ITEM"       ,"C",04,0})

//-- Cria Arquivo de Trabalho
DbCreate(cTemp,aArqTemp)
DbUseArea(.T.,,cTemp,cTemp,.F.,.F.)

//Prepara variáveis que compõem o índice
Do Case
	Case nOrd==1  //Por código
		cFieldOrd := "+CODPRO"
	Case nOrd==2 // Por descrição
		cFieldOrd := "+UPPER(DESCRI)"
EndCase

//Pega Campo de quebra por Agrupamento
cFieldGrp:=GrpField()
If(!Empty(cFieldGrp))
	cFieldGrp := "+"+cFieldGrp
EndIf

//Define índice
IndRegua(cTemp,cTemp,"FILIAL+CODTAB"+cFieldGrp+cFieldOrd,,,STR0013)//"Indice Temporário..."

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} ReportDef
ReportDef do Relatório de Tabela de Preço
@author Felipe Leno
@since 22/08/2012
/*/
//-------------------------------------------------------------------
Static Function ReportDef(cPerg,cTemp)

Local oReport
Local oSecCab
Local oSecItem
Local oSecGrup

oReport:= TReport():New("SM4C170",STR0014, ;//"Relatório de Tabela de Preço"
	cPerg, {|oReport| ReportPrint(oReport,@cTemp)},STR0015,,,,,.F.)//"Tabela de Preços"
oReport:SetLandscape()
oReport:SetTotalInLine(.F.)

oSecCab := TRSection():New(oReport,STR0016,{"DA0"})//Cabeçalho
oSecCab:SetPageBreak(.T.) //Salta página ao terminar a seção

TRCell():New(oSecCab,"DA0_CODTAB","DA0") //Código da Tabela
TRCell():New(oSecCab,"DA0_DESCRI","DA0") //Descrição da Tabela
TRCell():New(oSecCab,"DA0_DATDE"	,"DA0") //Data De:
TRCell():New(oSecCab,"DA0_DATATE","DA0") // Data até:
TRCell():New(oSecCab,"DA0_CONDPG","DA0") //Condição de pagt

oSecGrup := TRSection():New(oSecCab,STR0017,{})//Agrupamento
oSecGrup:SetHeaderBreak(.F.)
oSecGrup:SetHeaderPage(.F.)
oSecGrup:SetHeaderSection(.F.)
oSecGrup:SetEditCell(.F.)

TRCell():New(oSecGrup,"BRANCO",,"","@!",20,/*lPixel*/,{||space(20)},"LEFT") //Espaço em branco
TRCell():New(oSecGrup,"AGRUP",,"","@!",150,/*lPixel*/,{||GetAgrupTx(cTemp)},"LEFT") //Texto Padrão do Agrupamento


oSecItem := TRSection():New(oSecCab,STR0018,{"DA1"})//Itens

//Posicionamento na Tabela de Itens da Tabela
TRPosition():New(oSecItem,"DA1",2,{|| xFilial("DA1") + (cTemp)->CODPRO + (cTemp)->CODTAB + (cTemp)->ITEM})

TRCell():New(oSecItem,"CODPRO",cTemp,STR0019,PesqPict("DA1","DA1_CODPRO"),TamSX3("DA1_CODPRO")[1]+5,/*lPixel*/,{||(cTemp)->CODPRO},"LEFT") //"Código do Produto"
TRCell():New(oSecItem,"DESCRI",cTemp,STR0020,PesqPict("DA1","DA1_DESCRI"),TamSX3("DA1_DESCRI")[1],/*lPixel*/,{||(cTemp)->DESCRI},"LEFT") //"Descrição do Produto"
TRCell():New(oSecItem,"GRUPO",cTemp,STR0021,PesqPict("SB1","B1_CODGRP"),TamSX3("B1_CODGRP")[1],/*lPixel*/,{||(cTemp)->GRUPO},"LEFT") //"Grupo"
TRCell():New(oSecItem,"UNIDADE",cTemp,STR0022,PesqPict("SB1","B1_CODUM"),TamSX3("B1_CODUM")[1],/*lPixel*/,{||(cTemp)->UNIDADE},"LEFT") //"Un."
TRCell():New(oSecItem,"PRCVEN",cTemp,STR0023,PesqPict("DA1","DA1_PRCVEN"),TamSX3("DA1_PRCVEN")[1]+5,/*lPixel*/,{||(cTemp)->PRCVEN},"RIGHT") //"Preço de Venda"
TRCell():New(oSecItem,"ESTADO",cTemp,STR0024,PesqPict("DA1","DA1_ESTADO"),6,/*lPixel*/,{||(cTemp)->ESTADO},"LEFT") //"Estado"
TRCell():New(oSecItem,"REGIAO",cTemp,STR0025,PesqPict("DA1","DA1_REGIAO"),6,/*lPixel*/,{||(cTemp)->REGIAO},"LEFT") //"Regiao"
TRCell():New(oSecItem,"QTDLOT",cTemp,STR0026,PesqPict("DA1","DA1_QTDLOT"),TamSX3("DA1_QTDLOT")[1]+2,/*lPixel*/,{||(cTemp)->QTDLOT},"RIGHT") //"Faixa"

Return oReport

//-------------------------------------------------------------------
/*/{Protheus.doc} ReportPrint
Imprime Relatório de Tabela de Preço
@author Felipe Leno
@since 22/08/2012
/*/
//-------------------------------------------------------------------
Static Function ReportPrint(oReport,cTemp)

Local oSecCab:=oReport:Section(1)
Local oSecItem:=oSecCab:Section(2)
Local oSecGrp	:=oSecCab:Section(1)
Local cGrp		:= "" //Índice do grupo
Local lInit	:= .F. //Seção já iniciada?
Local aArqTemp	:= {}

//Constroi arquivo temporário.
M4C170Temp(@cTemp,@aArqTemp,mv_par10,mv_par11)


//Popula a Tabela temporária
TempProc(mv_par01,mv_par02,cTemp,oReport)

DA0->(DBGoTop())

oReport:SetMeter((cTemp)->(RecCount()))

//Define Filtro correto para o TReport
oSecCab:SetFilter(DA0->(DBFilter()))
//Filtro da tabela DA1 é definido na montagem do arquivo temp.
oSecItem:SetFilter("")
While(! DA0->(EOF()))
	If((cTemp)->(DBSeek(xFilial("DA1")+DA0->DA0_CODTAB)))
		oSecCab:Init()
		oSecCab:PrintLine()
		//Se não houver agrupamento Inicia seção de Itens
		If(Empty(GrpField()))
			oSecItem:Init()
		EndIf
			
		While((cTemp)->FILIAL==xFilial("DA1").And. (cTemp)->CODTAB==DA0->DA0_CODTAB)
			//Verifica se o agrupamento mudou.
			If(cGrp != GrpChave(cTemp))
				//Termina a impressão dos itens se já foi iniciada
				If(lInit)
					oSecItem:Finish()
					lInit:= .F.
				EndIf
				cGrp := GrpChave(cTemp)
				//Imprime a Seção de agrupamento e inicia a de Item
				oSecGrp:Init()
				
				oReport:SkipLine()
				oSecGrp:PrintLine()
				oReport:ThinLine()
								  
				oSecGrp:Finish()
				oSecItem:Init()
				lInit:= .T.
			EndIf
			//Imprime os itens	
			oSecItem:PrintLine()
			(cTemp)->(DBSkip())
			oReport:IncMeter()
		EndDo
		oSecItem:Finish()
		cGrp:= ""
		oSecCab:Finish()
	EndIf		
	DA0->(DBSkip())
EndDo 
  
  

	
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} GrpChave
Retorna o conteúdo da chave do Agrupamento
@author Felipe Leno
@since 24/08/2012
/*/
//-------------------------------------------------------------------
Static Function GrpChave(cTemp)
Local cField := ""
Local cFieldGrp := GrpField()

If(!Empty(cFieldGrp))
	cField := (cTemp)->(&cFieldGrp)
EndIf


Return cField

//-------------------------------------------------------------------
/*/{Protheus.doc} GrpField
Retorna qual campo é considerado como chave do agrupamento
@author Felipe Leno
@since 24/08/2012
/*/
//-------------------------------------------------------------------
Static Function GrpField()
Local nAgrup := mv_par09
Do Case
	Case nAgrup==1 //Sem Agrupamento
		cFieldGrp	:= ""
	Case nAgrup==2 //Agrupa por Grupo de Produto
		cFieldGrp	:= "GRUPO"
	Case nAgrup==3 //Agrupa por Estado
		cFieldGrp	:= "ESTADO"
	Case nAgrup==4 //Agrupa por Região
		cFieldGrp	:= "REGIAO"
EndCase

Return cFieldGrp

//-------------------------------------------------------------------
/*/{Protheus.doc} GetAgrupTx
Retorna o Texto impresso na Quebra de Agrupamento
@author Felipe Leno
@since 24/08/2012
/*/
//-------------------------------------------------------------------
Static Function GetAgrupTx(cTemp)
Local cField := GrpField()    //Pega o campo do Agrupamento
Local cText  := space(15)	  //Espaço em branco inicial
Local cChave := GrpChave(cTemp)
cText += cField + ":" + space(2) //Exemplo: Grupo:  1

If(Empty(cChave))
	cText+= "SEM "+cField
Else
	cText+= cChave + space(2)
	//Estado não imprime descrição
	Do Case
		Case cField == "GRUPO"
			cText+= Posicione("SBM",1,cChave,"BM_DESCRI")
		Case cField == "REGIAO"
			cText+= Posicione("SA9",1,cChave,"A9_DESCRI")
	EndCase
EndIf


Return cText


//-------------------------------------------------------------------
/*/{Protheus.doc} TempProc
Popula a Tabela temporária
@author Felipe Leno
@since 22/08/2012
/*/
//-------------------------------------------------------------------
Static Function TempProc(cIniTab,cFimTab,cTemp,oReport)
Local aArea	 := GetArea()
Local aAreaDA0 := DA0->(GetArea())
Local aAreaDA1 := DA1->(GetArea())
Local cFilter	 := ""

cFilter:= "'"+cIniTab+"'<= DA0_CODTAB .and. DA0_CODTAB<='"+cFimTab+"'.And. DA0_FILIAL=='"+xFilial("DA0")+"'"

If !Empty(oReport:Section(1):GetAdvplExp("DA0"))
	cFilter+=".And.("+oReport:Section(1):GetAdvplExp("DA0")+")"
EndIf

DBSelectArea("DA0")
Set Filter To &cFilter
DBGoTop()

//Verifica todas as tabelas de preço dentro dos parâmetros informados
While !DA0->(EOF())
	//Se for tabela 1,2 ou 3, deve pegar o preço unitário do cadastro
	If(DA0->DA0_CODTAB $ "001|002|003")
		LoadPrcCad(cTemp)
	Else
		LoadPrcDA1(cTemp,oReport)
	EndIf	
	
	DA0->(DBSkip())
EndDo


RestArea(aAreaDA0)
RestArea(aAreaDA1)
RestArea(aArea)
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} LoadPrcCad
Carrega dados do cadastro do Produto para a tabela temporária
@author Felipe Leno
@since 22/08/2012
/*/
//-------------------------------------------------------------------
Static Function LoadPrcCad(cTemp)
Local cIniProd	:= mv_par03 	  //Produto inicial
Local cFimProd	:= mv_par04	  //Produto Final
Local lListaZero	:= mv_par11==1  //Indica se lista produto com preço unitário zerado
Local cGrpInic	:= mv_par05	  //Grupo Inicial
Local cGrpFim		:= mv_par06	  //Grupo final
Local cFieldPrc	:= ""			  //Nome do campo com o preço Unitário
Local cFilter		:= ""			  //Filtro da tabela

Local aArea		:= GetArea()
Local aAreaB1		:= SB1->(GetArea())


//Define se é tabela 1,2 ou 3
Do Case
	Case DA0->DA0_CODTAB=="001"
		cFieldPrc:="B1_PRV1"
	Case DA0->DA0_CODTAB=="002"
		cFieldPrc:="B1_PRV2"
	Case DA0->DA0_CODTAB=="003"
		cFieldPrc:="B1_PRV3"
EndCase

//Determina Filtro da Tabela
cFilter:= "'"+cIniProd+"'<=B1_CODPROD .And. B1_CODPROD<='"+cFimProd+"'" //Filtro código do Produto
cFilter+= " .And. "
cFilter+= "'"+cGrpInic+"'<=B1_CODGRP .And. B1_CODGRP<='"+cGrpFim+"'" //Filtro código do Grupo
cFilter+= " .And. "
cFilter+= "B1_FILIAL=='"+xFilial("SB1")+"'"

//Somente lista preço zerado se estiver parametrizado
If(!lListaZero)
	cFilter+= " .And. "
	cFilter+= cFieldPrc+">0"
EndIf


DBSelectArea("SB1")
//Aplica Filtro
Set Filter To &cFilter 
DBGoTop()

//Inclui todos os produtos dentro do Filtro no arquivo temporário
While !SB1->(EOF())
	//Somente lista preço zerado se estiver parametrizado
	If(lListaZero .Or. SB1->(&cFieldPrc)>0)
		RecLock(cTemp,.T.)
		
		(cTemp)->FILIAL	:= SB1->B1_FILIAL
		(cTemp)->CODPRO	:= SB1->B1_CODPROD
		(cTemp)->DESCRI	:= SB1->B1_DESCRI
		(cTemp)->UNIDADE	:= SB1->B1_CODUM
		(cTemp)->PRCVEN	:= SB1->(&cFieldPrc)
		(cTemp)->ESTADO	:= ""
		(cTemp)->REGIAO	:= ""
		(cTemp)->QTDLOT	:= CriaVar("DA1","DA1_QTDLOT",.T.)
		(cTemp)->CODTAB	:= DA0->DA0_CODTAB
		(cTemp)->GRUPO	:= SB1->B1_CODGRP
		(cTemp)->ITEM 	:= "XXXX"
		
		MsUnlock()
	EndIf
	SB1->(DBSkip())
EndDo

DBSelectArea("SB1")
Set Filter To //Limpa Filtro
DBGoTop()
RestArea(aAreaB1)
RestArea(aArea)
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} LoadPrcDA1
Carrega dados da tabela DA1 para a tabela temporária
@author Felipe Leno
@since 22/08/2012
/*/
//-------------------------------------------------------------------
Static Function LoadPrcDA1(cTemp,oReport)
Local cIniProd	:= mv_par03 	  //Produto inicial
Local cFimProd	:= mv_par04	  //Produto Final
Local cEstInic	:= mv_par07	 //Estado Inicial
Local cEstFim		:= mv_par08	 //Estado final
Local cGrpInic	:= mv_par05
Local cGrpFim		:= mv_par06
Local lListaZero	:= mv_par11==1  //Indica se lista produto com preço unitário zerado
Local cFilter		:= ""

Local aArea		:= GetArea()
Local aAreaDA1	:= DA1->(GetArea())


//Determina o Filtro da Tabela
cFilter:= "DA1_CODTAB=='"+DA0->DA0_CODTAB+"'"
cFilter+= " .And. "
cFilter+= "'"+cIniProd+"'<=DA1_CODPRO .And. DA1_CODPRO<='"+cFimProd+"'" //Produto
cFilter+= " .And. "
cFilter+= "'"+cEstInic+"'<=DA1_ESTADO .And. DA1_ESTADO<='"+cEstFim+"'" //Estado
cFilter+= " .And. "
cFilter+= "DA1_FILIAL=='"+xFilial("DA1")+"'"

//Somente lista preço zerado se estiver parametrizado
If(!lListaZero)
	cFilter+= " .And. "
	cFilter+= "DA1_PRCVEN>0"
EndIf

If !Empty(oReport:Section(1):GetAdvplExp("DA1"))
	cFilter+=".And.("+oReport:Section(1):GetAdvplExp("DA1")+")"
EndIf


DBSelectArea("DA1")
Set Filter To &cFilter  //Aplica o filtro
DBGoTop()


While(!DA1->(EOF()))
	//Posicione fora do filtro para funcionar em Top
	If(cGrpInic<=Posicione('SB1',1,DA1->DA1_CODPRO,'B1_CODGRP') .And. ;
	Posicione('SB1',1,DA1->DA1_CODPRO,'B1_CODGRP')<=cGrpFim)	
				
		RecLock(cTemp,.T.)
			
		(cTemp)->FILIAL	:= DA1->DA1_FILIAL
		(cTemp)->CODPRO	:= DA1->DA1_CODPRO
		(cTemp)->DESCRI	:= DA1->DA1_DESCRI
		(cTemp)->UNIDADE	:= Posicione("SB1",1,DA1->DA1_CODPRO,"B1_CODUM")
		(cTemp)->PRCVEN	:= DA1->DA1_PRCVEN
		(cTemp)->ESTADO	:= DA1->DA1_ESTADO
		(cTemp)->REGIAO	:= DA1->DA1_REGIAO
		(cTemp)->QTDLOT	:= DA1->DA1_QTDLOT
		(cTemp)->CODTAB	:= DA1->DA1_CODTAB
		(cTemp)->GRUPO	:= Posicione("SB1",1,DA1->DA1_CODPRO,"B1_CODGRP")
		(cTemp)->ITEM		:= DA1->DA1_ITEM
						
		MsUnlock()
	EndIf
	
	DA1->(DBSKip())
EndDo


DBSelectArea("DA1")
Set Filter To //Limpa Filtro
DBGoTop()
RestArea(aAreaDA1)
RestArea(aArea)
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} GetAgrDesc
Pega a descrição do agrupamento
@author Felipe Leno
@since 24/08/2012
/*/
//-------------------------------------------------------------------
Static Function GetAgrDesc(cTemp)
Local cField := GrpField()    //Pega o campo do Agrupamento
Local cChave := GrpChave(cTemp)
Local cText  := ""
Do Case
	Case cField == "GRUPO"
		cText:= Posicione("SBM",1,cChave,"BM_DESCRI")
	Case cField == "REGIAO"
		cText:= Posicione("SA9",1,xFilial("SA9")+cChave,"A9_DESCRI")
EndCase
	
Return cText


