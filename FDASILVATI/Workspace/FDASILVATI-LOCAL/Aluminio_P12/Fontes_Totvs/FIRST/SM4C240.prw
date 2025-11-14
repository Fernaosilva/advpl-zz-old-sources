#Include 'Protheus.ch'
#Include 'SM4C240.ch'

//-------------------------------------------------------------------
/*/{Protheus.doc} SM4C240
Comparativo de tabelas de preço

@author Guilherme Spadaccia
@since 23/01/2014

/*/
//-------------------------------------------------------------------
Function SM4C240()
Local cPerg       := "M4C240"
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
	
	//Apaga a tabela temporária
	DbSelectArea(cTemp)
	DbCloseArea()
	FErase(cTemp+GetDbExtension())
	FErase(cTemp+OrdBagExt())
EndIf

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} LoadPerg
Cria e carrega Perguntas
@author Guilherme Spadaccia
@since 21/01/2013
/*/
//-------------------------------------------------------------------
Static Function LoadPerg(cPerg)

Local aPerg      := 	{;
						{cPerg,"01",STR0002,STR0002,STR0002,"mv_ch1","C",15,0,0,"G","","mv_par01","","","",Space(15),"","","","","","","","","","","","","","","","","","","","","SB1"},; //"produto de:"
						{cPerg,"02",STR0003,STR0003,STR0003,"mv_ch2","C",15,0,0,"G","","mv_par02","","","",Replicate("Z",15),"","","","","","","","","","","","","","","","","","","","","SB1"},; //"produto até:"
						{cPerg,"03",STR0004,STR0004,STR0004,"mv_ch3","C",4,0,0,"G","","mv_par03","","","","    ","","","","","","","","","","","","","","","","","","","","","SBM"},;//"Grupo de:"
						{cPerg,"04",STR0005,STR0005,STR0005,"mv_ch4","C",6,0,0,"G","","mv_par04","","","","ZZZZ","","","","","","","","","","","","","","","","","","","","","SBM"},;//"Grupo até:"
						{cPerg,"05",STR0006,STR0006,STR0006,"mv_ch5","C",3,0,0,"G","","mv_par05","","","","   ","","","","","","","","","","","","","","","","","","","","","DA0"},;//"Tabela 1:"
						{cPerg,"06",STR0007,STR0007,STR0007,"mv_ch6","C",3,0,0,"G","","mv_par06","","","","   ","","","","","","","","","","","","","","","","","","","","","DA0"},;//"Tabela 2:"
						{cPerg,"07",STR0008,STR0008,STR0008,"mv_ch7","C",3,0,0,"G","","mv_par07","","","","   ","","","","","","","","","","","","","","","","","","","","","DA0"},;//"Tabela 3:"
						{cPerg,"08",STR0009,STR0009,STR0009,"mv_ch8","C",3,0,0,"G","","mv_par08","","","","   ","","","","","","","","","","","","","","","","","","","","","DA0"},;//"Tabela 4:"
						{cPerg,"09",STR0010,STR0010,STR0010,"mv_ch9","C",3,0,0,"G","","mv_par09","","","","   ","","","","","","","","","","","","","","","","","","","","","DA0"},;//"Tabela 5:"
						{cPerg,"10",STR0011,STR0011,STR0011,"mv_ch10","C",3,0,0,"G","","mv_par10","","","","   ","","","","","","","","","","","","","","","","","","","","","DA0"};//"Tabela 6:"
						}

CreateSX1(aPerg)
Pergunte(cPerg,.F.)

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
AAdd(aArqTemp,{"CODPROD" ,"C",15,0})
AAdd(aArqTemp,{"DESPROD" ,"C",60,0})
AAdd(aArqTemp,{"ESTADO"  ,"C",02,0})
AAdd(aArqTemp,{"REGIAO"  ,"C",06,0})
AAdd(aArqTemp,{"FAIXA"   ,"N",09,2})
AAdd(aArqTemp,{"PRCVEN1" ,"N",14,5})
AAdd(aArqTemp,{"PRCVEN2" ,"N",14,5})
AAdd(aArqTemp,{"PRCVEN3" ,"N",14,5})
AAdd(aArqTemp,{"PRCVEN4" ,"N",14,5})
AAdd(aArqTemp,{"PRCVEN5" ,"N",14,5})
AAdd(aArqTemp,{"PRCVEN6" ,"N",14,5})

//Cria arquivo temporário
DbCreate(cTemp,aArqTemp)
DbUseArea(.T.,,cTemp,cTemp,.F.,.F.)

//Define Indice da tabela temporária
IndRegua(cTemp,cTemp,"CODPROD+ESTADO+cValToChar(FAIXA)+REGIAO",,,STR0014)//"Indice Temporário..."

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} ReportDef
ReportDef do Relatório de Explosões
@author Guilherme Spadaccia
@since 23/01/2014
/*/
//-------------------------------------------------------------------
Static Function ReportDef(cPerg, cTemp)
Local oReport
Local oSec1

oReport:= TReport():New("M4C240",STR0012,cPerg, {|oReport| ReportPrint(oReport, cTemp)},STR0012,,,,,.F.)//"Comparativo de tabela de preço
oReport:SetLandScape()
oReport:SetTotalInLine(.F.)

//-----------------------------------
// Informações dos prosdutos e das tabelas
//-----------------------------------
oSec1 := TRSection():New(oReport,STR0013,{"SB1"})//Produtos/valores
TRCell():New(oSec1,"CODPROD","SB1",RetTitle("B1_CODPROD"),PesqPict("SB1","B1_CODPROD"),15,/*lPixel*/,{||(cTemp)->CODPROD},"LEFT") //"Código do Produto"
TRCell():New(oSec1,"DESPROD","SB1",RetTitle("B1_DESCRI") ,PesqPict("SB1","B1_DESCRI") ,60,/*lPixel*/,{||Left((cTemp)->DESPROD,60)},"LEFT") //"Dscrição do Produto"
TRCell():New(oSec1,"ESTADO" ,"DA1",RetTitle("DA1_ESTADO"),PesqPict("DA1","DA1_ESTADO"),2 ,/*lPixel*/,{||(cTemp)->ESTADO},"LEFT") //"Estado"
TRCell():New(oSec1,"REGIAO" ,"DA1",RetTitle("DA1_REGIAO"),PesqPict("DA1","DA1_REGIAO"),6 ,/*lPixel*/,{||(cTemp)->REGIAO},"LEFT") //"Regiao"
TRCell():New(oSec1,"FAIXA"  ,"DA1",RetTitle("DA1_QTDLOT"),PesqPict("DA1","DA1_QTDLOT"),10,/*lPixel*/,{||(cTemp)->FAIXA},"RIGHT",,"RIGHT") //"Faixa"
TRCell():New(oSec1,"PRCVEN1","DA1",RetTitle("DA1_PRCVEN"),PesqPict("DA1","DA1_PRCVEN"),14,/*lPixel*/,{||(cTemp)->PRCVEN1},"RIGHT",,"RIGHT") //"tabela 1"
TRCell():New(oSec1,"PRCVEN2","DA1",RetTitle("DA1_PRCVEN"),PesqPict("DA1","DA1_PRCVEN"),14,/*lPixel*/,{||(cTemp)->PRCVEN2},"RIGHT",,"RIGHT") //"tabela 2"
TRCell():New(oSec1,"PRCVEN3","DA1",RetTitle("DA1_PRCVEN"),PesqPict("DA1","DA1_PRCVEN"),14,/*lPixel*/,{||(cTemp)->PRCVEN3},"RIGHT",,"RIGHT") //"tabela 3"
TRCell():New(oSec1,"PRCVEN4","DA1",RetTitle("DA1_PRCVEN"),PesqPict("DA1","DA1_PRCVEN"),14,/*lPixel*/,{||(cTemp)->PRCVEN4},"RIGHT",,"RIGHT") //"tabela 4"
TRCell():New(oSec1,"PRCVEN5","DA1",RetTitle("DA1_PRCVEN"),PesqPict("DA1","DA1_PRCVEN"),14,/*lPixel*/,{||(cTemp)->PRCVEN5},"RIGHT",,"RIGHT") //"tabela 5"
TRCell():New(oSec1,"PRCVEN6","DA1",RetTitle("DA1_PRCVEN"),PesqPict("DA1","DA1_PRCVEN"),14,/*lPixel*/,{||(cTemp)->PRCVEN6},"RIGHT",,"RIGHT") //"tabela 6"

Return oReport

//-------------------------------------------------------------------
/*/{Protheus.doc} ReportPrint
Imprime Relatório de Comparativo de Tabela de Preço
@author Guilherme Spadaccia
@since 23/01/2014
/*/
//-------------------------------------------------------------------
Static Function ReportPrint(oReport,cTemp)
Local oSec1  := oReport:Section(1)

If Empty(mv_par05)
	oSec1:Cell("PRCVEN1"):Disable()
Else
	oSec1:Cell("PRCVEN1"):SetTitle(Left(Posicione("DA0",1,mv_par05,"DA0_DESCRI"),14))
EndIf
If Empty(mv_par06)
	oSec1:Cell("PRCVEN2"):Disable()
Else
	oSec1:Cell("PRCVEN2"):SetTitle(Left(Posicione("DA0",1,mv_par06,"DA0_DESCRI"),14))
EndIf
If Empty(mv_par07)
	oSec1:Cell("PRCVEN3"):Disable()
Else
	oSec1:Cell("PRCVEN3"):SetTitle(Left(Posicione("DA0",1,mv_par07,"DA0_DESCRI"),14))
EndIf
If Empty(mv_par08)
	oSec1:Cell("PRCVEN4"):Disable()
Else
	oSec1:Cell("PRCVEN4"):SetTitle(Left(Posicione("DA0",1,mv_par08,"DA0_DESCRI"),14))
EndIf
If Empty(mv_par09)
	oSec1:Cell("PRCVEN5"):Disable()
Else
	oSec1:Cell("PRCVEN5"):SetTitle(Left(Posicione("DA0",1,mv_par09,"DA0_DESCRI"),14))
EndIf
If Empty(mv_par10)
	oSec1:Cell("PRCVEN6"):Disable()
Else
	oSec1:Cell("PRCVEN6"):SetTitle(Left(Posicione("DA0",1,mv_par10,"DA0_DESCRI"),14))
EndIf

//Inclui no temporário dados das tabelas incluidas manualmente
MontTmpInc(cTemp)

//Inclui no temporário dados das tabelas 001,002 e 003
MontTempPad(cTemp)

(cTemp)->(DbGoTop())

oSec1:Init()
While (cTemp)->(!EOF())
	oSec1:PrintLine()
	(cTemp)->(DbSkip())
End
oSec1:Finish()

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} MontTempPad
Popula tabela temporária com dados da SB1

@Param cTemp,caracter, tabela temporária

@author Guilherme Spadaccia
@since 23/01/2014
/*/
//-------------------------------------------------------------------
Static Function MontTempPad(cTemp)
Local cFilter    := ""
Local nI          := 0

cFilter += "SB1->B1_CODPROD >= '" + Upper(mv_par01) + "' .And. SB1->B1_CODPROD <= '" + Upper(mv_par02) + "' .And. "
cFilter += "SB1->B1_CODGRP  >= '" + mv_par03 + "' .And. SB1->B1_CODGRP  <= '" + mv_par04 + "'"

DbSelectArea("SB1")
DbSetOrder(1)
DbSetFilter({|| &cFilter}, cFilter)
DbGoTop()

If ImpPadr()
	While SB1->(!EOF())
		If SB1->B1_PRV1 > 0 .Or. SB1->B1_PRV2 > 0 .Or. SB1->B1_PRV3 > 0
			If (cTemp)->(DbSeek(SB1->B1_CODPROD))
				RecLock(cTemp,.F.)
				For nI := 5 To 10
					If &(Iif(nI>9,"mv_par","mv_par0")+cValToChar(nI)) == "001"
						(cTemp)->&("(PRCVEN"+cValToChar(nI-4)+")")	:= SB1->B1_PRV1
					EndIf
					If &(Iif(nI>9,"mv_par","mv_par0")+cValToChar(nI)) == "002"
						(cTemp)->&("(PRCVEN"+cValToChar(nI-4)+")")	:= SB1->B1_PRV2
					EndIf
					If &(Iif(nI>9,"mv_par","mv_par0")+cValToChar(nI)) == "003"
						(cTemp)->&("(PRCVEN"+cValToChar(nI-4)+")")	:= SB1->B1_PRV3
					EndIf
				Next nI
				MsUnlock()
			Else
				RecLock(cTemp,.T.)
				(cTemp)->(CODPROD)	:= SB1->B1_CODPROD
				(cTemp)->(DESPROD)	:= SB1->B1_DESCRI
				(cTemp)->(ESTADO)		:= "  "
				(cTemp)->(REGIAO)		:= "      "
				(cTemp)->(FAIXA)		:= 999999.99
				For nI := 5 To 10
					If &(Iif(nI>9,"mv_par","mv_par0")+cValToChar(nI)) == "001"
						(cTemp)->&("(PRCVEN"+cValToChar(nI-4)+")")	:= SB1->B1_PRV1
					EndIf
					If &(Iif(nI>9,"mv_par","mv_par0")+cValToChar(nI)) == "002"
						(cTemp)->&("(PRCVEN"+cValToChar(nI-4)+")")	:= SB1->B1_PRV2
					EndIf
					If &(Iif(nI>9,"mv_par","mv_par0")+cValToChar(nI)) == "003"
						(cTemp)->&("(PRCVEN"+cValToChar(nI-4)+")")	:= SB1->B1_PRV3
					EndIf
				Next nI
				MsUnlock()
				
			EndIf
		EndIf
		SB1->(DbSkip())
	End
EndIf
Return


//-------------------------------------------------------------------
/*/{Protheus.doc} MontTmpInc
Popula tabela temporária com dados da DA1

@Param cTemp,caracter, tabela temporária

@author Guilherme Spadaccia
@since 23/01/2014
/*/
//-------------------------------------------------------------------
Static Function MontTmpInc(cTemp)
Local cFilter    := ""
Local cFiltTP    := ""
Local cGrupPro   := ""
Local nI          := 0
Local nX          := 0

cFiltTP := Iif(!Empty(mv_par05),mv_par05+"|","") + Iif(!Empty(mv_par06),mv_par06+"|","") + Iif(!Empty(mv_par07),mv_par07+"|","") + ;
			Iif(!Empty(mv_par08),mv_par08+"|","") + Iif(!Empty(mv_par09),mv_par09+"|","") + Iif(!Empty(mv_par10),mv_par10+"|","")

cFilter += "DA1->DA1_CODPRO >= '" + Upper(mv_par01) + "' .And. DA1->DA1_CODPRO <= '" + Upper(mv_par02) + "' .And. "
cFilter += "Posicione('SB1',1,DA1->DA1_CODPRO,'B1_CODGRP') >= '" + mv_par03 + "' .And. Posicione('SB1',1,DA1->DA1_CODPRO,'B1_CODGRP') <= '" + mv_par04 + "' .And. "
cFilter += "DA1->DA1_CODTAB $ '" + cFiltTP + "'"

DbSelectArea("DA1")
DbSetOrder(1)
DbSetFilter({|| &cFilter}, cFilter)
DbGoTop()

While DA1->(!EOF())
	If (cTemp)->(DbSeek(DA1->DA1_CODPRO+DA1->DA1_ESTADO+cValToChar(DA1->DA1_QTDLOT)+DA1->DA1_REGIAO))//CODPROD+ESTADO+FAIXA+REGIAO
		RecLock(cTemp,.F.)
		For nX := 1 To 6
			If DA1->DA1_CODTAB == &(Iif(nX<6,"mv_par0","mv_par")+cValtoChar(nX+4))
				(cTemp)->&("(PRCVEN"+cValtoChar(nX)+")")	:= DA1->DA1_PRCVEN
			EndIf
		Next nX
		MsUnlock()
	Else
		RecLock(cTemp,.T.)
		(cTemp)->(CODPROD)	:= DA1->DA1_CODPRO
		(cTemp)->(DESPROD)	:= Posicione("SB1",1,DA1->DA1_CODPRO,"B1_DESCRI")
		(cTemp)->(ESTADO)		:= DA1->DA1_ESTADO
		(cTemp)->(REGIAO)		:= DA1->DA1_REGIAO
		(cTemp)->(FAIXA)		:= DA1->DA1_QTDLOT
		
		For nX := 1 To 6
			If DA1->DA1_CODTAB == &(Iif(nX<6,"mv_par0","mv_par")+cValtoChar(nX+4))
				(cTemp)->&("(PRCVEN"+cValtoChar(nX)+")")	:= DA1->DA1_PRCVEN
			EndIf
		Next nX
		
		MsUnlock()
	EndIf
	DA1->(DbSkip())
End

//Limpa o Filtro
DbSelectArea("DA1")
DbClearFilter()

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} ImpPadr
Verifica se imprime as tabelas padrões do sistema

@author Guilherme Spadaccia
@since 23/01/2014
/*/
//-------------------------------------------------------------------
Static Function ImpPadr()
Local lRet := .F.
If mv_par05 $ "001|002|003" .Or. mv_par06 $ "001|002|003" .Or. mv_par07 $ "001|002|003" .Or. mv_par08 $ "001|002|003" .Or.;
    mv_par09 $ "001|002|003" .Or. mv_par10 $ "001|002|003" 

	lRet := .T.
EndIf
Return lRet