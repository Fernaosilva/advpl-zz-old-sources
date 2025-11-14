#INCLUDE "SM3C960.ch"
#Include "Protheus.ch"

//-------------------------------------------------------------------
/*/{Protheus.doc} SM3C960
Relatório de Apontamentos de Produção
@author Felipe Leno
@since 04/01/2013
/*/
//-------------------------------------------------------------------
Function SM3C960()
Local cPerg 		:= "M3C960"

//Cria e carrega perguntas
LoadPerg(cPerg)

If GetMv("MV_TREPORT", , 2) == 1
	Alert(STR0001)//"Relatório apenas em formato Personalizável. Verifique o parâmetro MV_TREPORT."
Else
	DBSelectArea("SD3")
	
	oReport:= ReportDef(cPerg)
	oReport:PrintDialog()
	
	//Limpa Filtro da SD3
	DbSelectArea("SD3")
	Set Filter To
	DBGoTop()
EndIf

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} LoadPerg
Cria e carrega Perguntas
@author Felipe Leno
@since 04/01/2013
/*/
//-------------------------------------------------------------------
Static Function LoadPerg(cPerg)
Local aPerg      := 	{;
						{cPerg,"01",STR0002,STR0002,STR0002,"mv_ch1","D",8,0,0,"G","","mv_par01","","","","01/01/12","","","","","","","","","","","","","","","","","","","","",""},; //"Data de:"
						{cPerg,"02",STR0003,STR0003,STR0003,"mv_ch2","D",8,0,0,"G","","mv_par02","","","","01/01/30","","","","","","","","","","","","","","","","","","","","",""},; //"Data até:"
						{cPerg,"03",STR0004,STR0004,STR0004,"mv_ch3","C",11,0,0,"G","","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","","AC2"},;//"OP de:"
						{cPerg,"04",STR0005,STR0005,STR0005,"mv_ch4","C",11,0,0,"G","","mv_par04","","","","ZZZZZZZZZZZ","","","","","","","","","","","","","","","","","","","","","AC2"},;//"OP até:"
						{cPerg,"05",STR0006,STR0006,STR0006,"mv_ch5","C",15,0,0,"G","","mv_par05","","","","","","","","","","","","","","","","","","","","","","","","","SB1"},;//"Produto de:"
						{cPerg,"06",STR0007,STR0007,STR0007,"mv_ch6","C",15,0,0,"G","","mv_par06","","","","ZZZZZZZZZZZZZZZ","","","","","","","","","","","","","","","","","","","","","SB1"},;//"Produto até:"
						{cPerg,"07",STR0008,STR0008,STR0008,"mv_ch7","C",6,0,0,"G","","mv_par07","","","","","","","","","","","","","","","","","","","","","","","","","TEC"},;//"Tecnico de:"
						{cPerg,"08",STR0009,STR0009,STR0009,"mv_ch8","C",6,0,0,"G","","mv_par08","","","","ZZZZZZZ"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," ","TEC"},;//"Tecnico até:"
						{cPerg,"09",STR0010,STR0010,STR0010,"mv_ch9","N",1,0,0,"C","","mv_par09","Data","Data","Data","","","Tecnico","Tecnico","Tecnico"," "," ","Produto","Produto","Produto"," "," ","","",""," "," "," "," "," "," ",""};//"Agrupado Por:"
						}

CreateSX1(aPerg)
Pergunte(cPerg,.F.)

Return


//-------------------------------------------------------------------
/*/{Protheus.doc} ReportDef
ReportDef do Relatório de Apontamento de Produção
@author Felipe Leno
@since 04/01/2013
/*/
//-------------------------------------------------------------------
Static Function ReportDef(cPerg)

Local oReport
Local oSecMov
Local oSecGrup

oReport:= TReport():New("SM3C960",STR0011, ;//"Relatório de Apontamentos de Produção"
	cPerg, {|oReport| ReportPrint(oReport)},STR0012,,,,,.F.)//"Apontamentos de Produção"
oReport:SetLandscape()
oReport:SetTotalInLine(.F.)

oSecGrup := TRSection():New(oReport,STR0013,{})//Agrupamento
oSecGrup:SetHeaderBreak(.F.)
oSecGrup:SetHeaderPage(.F.)
oSecGrup:SetHeaderSection(.F.)
oSecGrup:SetEditCell(.F.)

TRCell():New(oSecGrup,"ESPAC",,"","@!",10) //Espaços
TRCell():New(oSecGrup,"AGRUP",,"","@!",200,/*lPixel*/,{||GetAgrupTx()},"LEFT") //Texto Padrão do Agrupamento

oSecMov := TRSection():New(oReport,STR0014,{"SD3"})//Movimentos

TRCell():New(oSecMov,"D3_EMISSAO","SD3",,,9)
TRCell():New(oSecMov,"D3_CODPROD","SD3",,,16)
TRCell():New(oSecMov,"D3_DESCRI" ,"SD3",,,90,,{|oCell|Left(Posicione("SB1",1,SD3->D3_CODPROD,"B1_DESCRI"),80)})
TRCell():New(oSecMov,"D3_LOCAL"  ,"SD3",STR0021,,4) //Arm
TRCell():New(oSecMov,"D3_CODUM"  ,"SD3",STR0018,,4) //Un.
TRCell():New(oSecMov,"D3_QUANT"  ,"SD3",,,17)
TRCell():New(oSecMov,"D3_OP"     ,"SD3",STR0020,,12)//OP
TRCell():New(oSecMov,"D3_CODTEC" ,"SD3",,,8)
TRCell():New(oSecMov,"D3_NOMTEC" ,"SD3",STR0019,,,,{||Posicione("AA1",1,SD3->D3_CODTEC,"AA1_NOMTEC")}) //Nome

//Adicionado espaçamento adicional, pois em algumas impressoras a quantidade ficava colado com o próximo campo.
oReport:nColSpace+=2

Return oReport

//-------------------------------------------------------------------
/*/{Protheus.doc} ReportPrint
Imprime Relatório de Tabela de Preço
@author Felipe Leno
@since 04/01/2013
/*/
//-------------------------------------------------------------------
Static Function ReportPrint(oReport)

Local oSecMov :=oReport:Section(2)
Local oSecGrp	:=oReport:Section(1)
Local cGrp		:= "" //Índice do grupo
Local lInit	:= .F. //Seção já iniciada?

//Filtra a tabela de Movimentos com os parâmetros selecionados
FilterSD3()

//Desabilita a apresentação das células que já aparecem no Agrupamento.
BlockCells(oSecMov)

SD3->(DBGoTop())

oReport:SetMeter(CountRegs())

//Define Filtro correto para o TReport
oSecMov:SetFilter(SD3->(DBFilter()))

While(! SD3->(EOF()))
		
	//Verifica se a chave do agrupamento mudou.
	If(cGrp <> GrpChave())
		//Termina a impressão dos itens se já foi iniciada
		If(lInit)
			oSecMov:Finish()
			oReport:SkipLine()
			lInit:= .F.
		EndIf
		cGrp := GrpChave()
		//Imprime a Seção de agrupamento e inicia a de Item
		oSecGrp:Init()
		oSecGrp:PrintLine()
		oReport:ThinLine()
				  
		oSecGrp:Finish()
		oSecMov:Init()
		lInit:= .T.
	EndIf
	//Imprime os itens	
	oSecMov:PrintLine()
	oReport:IncMeter()	
	SD3->(DBSkip())
EndDo 

oSecMov:Finish()
	
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} GrpChave
Retorna o conteúdo da chave do Agrupamento
@author Felipe Leno
@since 04/01/2013
/*/
//-------------------------------------------------------------------
Static Function GrpChave()
Local nAgrup     := mv_par09
Local cFieldGrp  := GrpField(nAgrup)
Local cRet       := ""

If(!Empty(cFieldGrp))
	cRet := SD3->(&cFieldGrp)
EndIf

//Se estiver com o tipo data, trata-se da data de emissão
If ValType(cRet)=="D"
	cRet := DToC(GravaData(cRet,.T.,1))
EndIf

Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} GetAgrupTx
Retorna o Texto impresso na Quebra de Agrupamento
@author Felipe Leno
@since 04/01/2013
/*/
//-------------------------------------------------------------------
Static Function GetAgrupTx()
Local cField     := GrpField(mv_par09)    //Pega o campo do Agrupamento
Local cRet       := ""
Local cChave     := GrpChave()
Local cDescFld   := DescField(cField)

//Exemplo: Data: 10/08/12
cRet := cDescFld + ": " +AllTrim(cChave)

If(Empty(cChave))
	cRet:= "SEM "+cDescFld
Else
	//Estado não imprime descrição
	Do Case
		Case cField == "D3_CODPROD" //Produto
			cRet+= " - " + Posicione("SB1",1,cChave,"B1_DESCRI")
		Case cField == "D3_CODTEC"
			cRet+= " - " + Posicione("AA1",1,cChave,"AA1_NOMTEC")
	EndCase
EndIf

Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} DescField
Retorna a descrição do campo utilizado na quebra
@author Felipe Leno
@since 04/01/2013
/*/
//-------------------------------------------------------------------
Static Function DescField(cField)
Local cRet      := ""

Do Case
	Case cField == "D3_CODPROD" 
		cRet := STR0015 //"Produto"
	Case cField == "D3_CODTEC"
		cRet := STR0016 //"Técnico"
	Case cField == "D3_EMISSAO"
		cRet := STR0017 //"Data"
EndCase

Return cRet
//-------------------------------------------------------------------
/*/{Protheus.doc} GrpField
Retorna campo do agrupamento
@author Felipe Leno
@since 04/01/2013
/*/
//-------------------------------------------------------------------
Static Function GrpField(nAgrup)
Local cRet     := ""

If nAgrup == 1 //Data
	cRet := "D3_EMISSAO"
ElseIf nAgrup == 2 //Técnico
	cRet := "D3_CODTEC"
ElseIf nAgrup == 3 //Produto
	cRet := "D3_CODPROD"
EndIf

Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} FilterSD3
Filtra SD3 de acordo com os parâmetros
@author Felipe Leno
@since 04/01/2013
/*/
//-------------------------------------------------------------------
Static Function FilterSD3()
Local dDataDe    := mv_par01
Local dDataAte   := mv_par02
Local cOpDe      := mv_par03
Local cOpAte     := mv_par04
Local cProdDe    := mv_par05
Local cProdAte   := mv_par06
Local cTecDe     := mv_par07
Local cTecAte    := mv_par08

Local nAgrup     := mv_par09

Local cFilter    := ""

//Determina Filtro da Tabela
cFilter:= "'"+DToS(dDataDe)+"'<=DToS(D3_EMISSAO) .And. DToS(D3_EMISSAO)<='"+DToS(dDataAte)+"'" //Filtro Data
cFilter+= " .And. "
cFilter+= "'"+cOpDe+"'<=D3_OP .And. D3_OP<='"+cOpAte+"'" //Filtro OP
cFilter+= " .And. "
cFilter+= "'"+cProdDe+"'<=D3_CODPROD .And. D3_CODPROD<='"+cProdAte+"'" //Produto
cFilter+= " .And. "
cFilter+= "'"+cTecDe+"'<=D3_CODTEC .And. D3_CODTEC<='"+cTecAte+"'" //Técnico
cFilter+= " .And. "
cFilter+= "D3_CODTM == '010'" //Somente movimentos de Produção
cFilter+= " .And. "
cFilter+= "D3_FILIAL == '"+xFilial("SD3")+"'" //Filtro de Filial
cFilter+= " .And. "
cFilter+= "D3_ESTORNO <> '1'" //Filtro para não listar OP estornada

//FIltro de Usuário
If !Empty(oReport:Section(2):GetAdvplExp("SD3"))
	cFilter+=".And.("+oReport:Section(2):GetAdvplExp("SD3")+")"
EndIf

//Aplica a Ordem do Agrupamento
If nAgrup == 1 //Data
	SD3->(DBSetOrder(2))//D3_FILIAL+DTOS(D3_EMISSAO)+D3_CODPROD
ElseIf nAgrup == 2 //Técnico
	SD3->(DBSetOrder(8))//D3_FILIAL+D3_CODTEC+DTOS(D3_EMISSAO)+D3_CODPROD
ElseIf nAgrup == 3 //Produto
	SD3->(DBSetOrder(6)) //D3_FILIAL+D3_CODPROD+D3_LOCAL+D3_LOTE+DTOS(D3_EMISSAO)
EndIf

//Aplica o FIltro
DBSelectArea("SD3")
Set Filter To &cFilter
DBGoTop()

Return


//-------------------------------------------------------------------
/*/{Protheus.doc} GetAgrDesc
Pega a descrição do agrupamento
@author Felipe Leno
@since 04/01/2013
/*/
//-------------------------------------------------------------------
Static Function GetAgrDesc()
Local cField := GrpField(mv_par09)    //Pega o campo do Agrupamento
Local cChave := GrpChave()
Local cRet   := ""
Do Case
	Case cField == "GRUPO"
		cRet := Posicione("SBM",1,cChave,"BM_DESCRI")
	Case cField == "REGIAO"
		cRet := Posicione("SA9",1,xFilial("SA9")+cChave,"A9_DESCRI")
EndCase
	
Return cRet 

//-------------------------------------------------------------------
/*/{Protheus.doc} BlockCells
Desabilita as células que já sao apresentadas nos agrupamentos
@author Felipe Leno
@since 04/01/2013
/*/
//-------------------------------------------------------------------
Static Function BlockCells(oSecMov)
Local nAgrup   := mv_par09


If nAgrup == 1 //Data
	oSecMov:Cell("D3_EMISSAO"):Disable()
ElseIf nAgrup == 2 //Técnico
	oSecMov:Cell("D3_CODTEC"):Disable()
	oSecMov:Cell("D3_NOMTEC"):Disable()
ElseIf nAgrup == 3 //Produto
	oSecMov:Cell("D3_CODPROD"):Disable()
	oSecMov:Cell("D3_DESCRI"):Disable()
EndIf


Return 

//-------------------------------------------------------------------
/*/{Protheus.doc} CountRegs
Conta os registros filtrados na SD3
@author Felipe Leno
@since 04/01/2013
/*/
//-------------------------------------------------------------------
Static Function CountRegs()
Local nRet := 0

While !SD3->(EOF())
	nRet++
	SD3->(DBSkip())
EndDo

SD3->(DBGoTop())

Return nRet