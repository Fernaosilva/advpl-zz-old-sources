#INCLUDE "PROTHEUS.CH"
#INCLUDE "SM4C220.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} SM4C220
Relatório de Carga
@author Guilherme Spadaccia
@since 02/07/2013
/*/
//-------------------------------------------------------------------
Function SM4C220(lRota)
Local cPerg      := "M4C220"
Local aPerg      := {;
  	{cPerg,"01",STR0001,STR0001,STR0001,"mv_ch1","C",6,0,0,"G","VerfMV01","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","SZ2"},;//"Rota de Entrega "
	{cPerg,"02",STR0002,STR0002,STR0002,"mv_ch2","N",1,0,0,"C","","mv_par02","Não","Não","Não","","","Sim","Sim","Sim","","","","","","","","","","","","","","","","",""},;//"Imprime Resumo "
	{cPerg,"03",STR0017,STR0017,STR0017,"mv_ch3","D",8,0,0,"G","","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","",""},;//Data de Carregamento
	{cPerg,"04",STR0018,STR0018,STR0018,"mv_ch4","N",1,0,0,"C","","mv_par04","Grupo Prod.","Grupo Prod.","Grupo Prod.","","","Nota","Nota","Nota","","","","","","","","","","","","","","","","",""}}//Agrupa Por

CreateSX1(aPerg)

Pergunte(cPerg,.F.)

If lRota
	
	//se for chamada pela rota carrega o código da rota posicionado.
	SX1->(DbSetOrder(1))
	If SX1->(DbSeek(cPerg+"01"))
		RecLock("SX1",.F.)
		SX1->X1_CNT01 := SZ2->Z2_CODROTA
		MsUnlock()
		mv_par01 := SZ2->Z2_CODROTA
	EndIf
EndIf

If cValToChar(GetMv("MV_TREPORT")) $ "2|3"
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Interface de impressão                                                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oReport:= ReportDef(cPerg)
	oReport:PrintDialog()
	
	//Pergunta se deseja imprimir os pedidos de venda
	If MsgYesNo(STR0031,STR0032)
		SM4C150(,,,.T.,SZ2->Z2_CODROTA)
	EndIf
Else
	MsgInfo("Relatório disponível apenas na tecnologia TReport")
EndIf

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} ReportDef
Definição do objeto do relatório personalizável e das seções que serão utilizadas
@author Guilherme Spadaccia
@since 02/07/2013
/*/
//-------------------------------------------------------------------
Static Function ReportDef(cPerg)
Local oReport
Local oSection1
Local oSection11
Local oSection2
Local oSection21

oReport:= TReport():New("SM4C220",STR0003,cPerg, {|oReport| ReportPrint(oReport)},STR0003,,,,,.F.)// "Relatório de Carga"

oReport:SetPortrait()       //Define a orientação de página do relatório como retrato.
oReport:SetTotalInLine(.F.)//Define que o acumulador será impresso em linhas.

//-------------------------------------------------------------------
// Cabeçalho do Roteiro de Entrega
//-------------------------------------------------------------------
oSection1:= TRSection():New(oReport,STR0004,{""},)//"Cabeçalho"
oSection1:SetTotalInLine(.F.)
oSection1:SetLineStyle(.T.)//Define se imprime as células da seção em linhas

TRCell():New(oSection1,"cData"      ,"SZ2",STR0005,PesqPict("SZ2","Z2_DATA")   ,TamSX3("Z2_DATA")[1]   ,/*lPixel*/,{|| SZ2->Z2_DATA    })//Data
oSection1:Cell("cData"   ):SetCellBreak(.T.)
TRCell():New(oSection1,"cRota"      ,"SZ2",STR0006,PesqPict("SZ2","Z2_CODROTA"),TamSX3("Z2_CODROTA")[1],/*lPixel*/,{|| SZ2->Z2_CODROTA })//Rota de Entrega

//-------------------------------------------------------------------
// Resumo dos Pedidos de Venda
//-------------------------------------------------------------------
oSection11:= TRSection():New(oSection1,STR0007,{"SC5"},/*{Array com as ordens do relatório}*/,/*Campos do SX3*/,.F.,STR0011)//"Resumo dos Pedidos"
oSection11:SetTotalInLine(.F.)

TRCell():New(oSection11,"cPedido"    ,"SC5",STR0008,PesqPict("SC5","C5_NUM")    ,TamSX3("C5_NUM")[1]    ,/*lPixel*/,{|| SC5->C5_NUM     })//Pedido de Venda
TRCell():New(oSection11,"cRazao"     ,"SC5",STR0009,PesqPict("SC5","C5_DESCPES"),TamSX3("C5_DESCPES")[1],/*lPixel*/,{|| Posicione("SA1",1,SC5->C5_PESSOA,"A1_NOME") })//Razao Social
TRCell():New(oSection11,"cValor"     ,"SC5",STR0010,PesqPict("SC5","C5_VALBRUT"),TamSX3("C5_VALBRUT")[1],/*lPixel*/,{|| SC5->C5_VALBRUT },"RIGHT",,"RIGHT")//Valor

TRFunction():New(oSection11:Cell("cValor")	,/* cID */,"SUM"  ,,"",PesqPict("SC5","C5_VALBRUT"),/*uFormula*/,.T./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)  
TRFunction():New(oSection11:Cell("cRazao")	,/* cID */,"COUNT",,"",PesqPict("SC5","C5_DESCPES"),/*uFormula*/,.T./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)

//-------------------------------------------------------------------
// Cabeçalho da listagem
//-------------------------------------------------------------------
oSection2:= TRSection():New(oReport,STR0012,{""},)//"Cabeçalho"
oSection2:SetTotalInLine(.F.)
oSection2:SetLineStyle(.T.)//Define se imprime as células da seção em linhas

TRCell():New(oSection2,"cRota"      ,"SZ2",STR0006,PesqPict("SZ2","Z2_CODROTA"),TamSX3("Z2_CODROTA")[1],/*lPixel*/,{|| SZ2->Z2_CODROTA })//Rota de Entrega
oSection2:Cell("cRota"):SetCellBreak(.T.)
TRCell():New(oSection2,"cRegioes"   ,"SC5",STR0013,"@!"                        ,60                     ,/*lPixel*/,{||   })//Regioes
oSection2:Cell("cRegioes"   ):SetCellBreak(.T.)
TRCell():New(oSection2,"cEspaco1"   ,"SZ2",STR0021,"@!"                        ,15                     ,/*lPixel*/,{|| })//Espaco
oSection2:Cell("cEspaco1"):SetCellBreak(.T.)
TRCell():New(oSection2,"cConf"      ,"SZ2",STR0014,"@!"                        ,15                     ,/*lPixel*/,{|| "__/__/____"       })//Conferencia
TRCell():New(oSection2,"cResp"      ,"SZ2",STR0015,"@!"                        ,50                     ,/*lPixel*/,{|| Replicate("_",40)  })//Responsavel
TRCell():New(oSection2,"cVisto"     ,"SZ2",STR0016,"@!"                        ,30                     ,/*lPixel*/,{|| Replicate("_",20)  })//visto
oSection2:Cell("cVisto"):SetCellBreak(.T.)
TRCell():New(oSection2,"cEspaco2"   ,"SZ2",STR0021,"@!"                        ,15                     ,/*lPixel*/,{|| })//Espaco
oSection2:Cell("cEspaco2"):SetCellBreak(.T.)
TRCell():New(oSection2,"dConf2"      ,"SZ2",STR0019,"@!"                        ,15                     ,/*lPixel*/,{|| })//carregado
TRCell():New(oSection2,"cResp2"      ,"SZ2",STR0020,"@!"                        ,50                     ,/*lPixel*/,{|| Replicate("_",40)  })//veiculo/motorista
TRCell():New(oSection2,"cVisto2"     ,"SZ2",STR0016,"@!"                        ,30                     ,/*lPixel*/,{|| Replicate("_",20)  })//visto

//-------------------------------------------------------------------
// Listagem dos produtos
//-------------------------------------------------------------------
oSection21:= TRSection():New(oSection2,STR0022,{"SC6"},)//"Listagem dos produtos"
oSection21:SetTotalInLine(.F.)

TRCell():New(oSection21,"cCodProd"  ,"SC6",STR0023,PesqPict("SC6","C6_CODPROD"),TamSX3("C6_CODPROD")[1],/*lPixel*/,{|| SC6->C6_CODPROD })//Codigo do produto
TRCell():New(oSection21,"nQuant"    ,"SC6",STR0024,PesqPict("SC6","C6_QUANT")  ,TamSX3("C6_QUANT")[1]  ,/*lPixel*/,{|| SC6->C6_QUANT   },"RIGHT",,"RIGHT")//Quantidade
TRCell():New(oSection21,"cUni"      ,"SC6",STR0025,PesqPict("SC6","C6_CODUM")  ,TamSX3("C6_CODUM")[1]  ,/*lPixel*/,{|| SC6->C6_CODUM   },"CENTER",,"CENTER")//Unidade
TRCell():New(oSection21,"cDescri"   ,"SC6",STR0026,PesqPict("SC6","C6_DESCRI") ,TamSX3("C6_DESCRI")[1] ,/*lPixel*/,{|| Posicione("SB1",1,SC6->C6_CODPROD,"B1_DESCRI") })//Unidade  
TRCell():New(oSection21,"cOK"       ,"SC6",STR0027,"@!"                        ,5                      ,/*lPixel*/,{|| "|   |"})//OK

Return oReport 

//-------------------------------------------------------------------
/*/{Protheus.doc} ReportPrint
@Imprime o relatório definido pelo usuario de acordo com as
@seções/células criadas na função ReportDef definida acima.
@author Guilherme Spadaccia
@since 02/07/2013
/*/
//-------------------------------------------------------------------
Static Function ReportPrint(oReport)
Local oSec1      := oReport:Section(1)
Local oSec11     := oReport:Section(1):Section(1)
Local oSec2      := oReport:Section(2)
Local oSec21     := oReport:Section(2):Section(1)
Local dDtCarga   := Iif(Empty(MV_PAR03),dDataBase(),MV_PAR03)
Local cQuebra    := ""
Local cTxtQubr   := ""
Local cRegiao    := "" 
Local nI         := 0
Local lSegunda   := .F.
Local cUsrFilt   := oReport:Section(1):GetAdvplExp('SC5')
Private aRegioes := {}
Private cTrab	   := CriaTrab(,.F.)

DbSelectArea("SC5")
DbSetOrder(7)

DbSelectArea("SC6")
DbSetOrder(1)

DbSelectArea( "SZ2" )
DbSetOrder( 1 )
DbSeek(xFilial("SZ2")+mv_par01)

//Cria tabela temporaria (cTrab)
CriaTmp()
//Popula tabela temporaria
PopTmp()

For nI := 1 To Len(aRegioes)
	cRegiao += Alltrim(aRegioes[nI]) + ", "
Next nI
cRegiao := Left(cRegiao, Len(cRegiao)-2)

oSec2:Cell("cEspaco1"):SetTitle("")
oSec2:Cell("cEspaco2"):SetTitle("")
oSec2:Cell("cResp"):SetTitle(STR0015)
oSec2:Cell("cRegioes"):SetValue(cRegiao)
oSec21:Cell("cOK"):SetTitle(STR0027)

SC5->(DbGoTop())
//reposiciona a tabela SZ2
DbSeek(xFilial("SZ2")+mv_par01)
(cTrab)->(DbGoTop())

//-----------------------------
// Imprime página de Resumo
//-----------------------------
If MV_PAR02 == 2	
	If SZ2->(DbSeek(xFilial("SZ2")+MV_PAR01))
		oSec1:Init()
		oSec1:PrintLine()
		If SC5->(DbSeek(xFilial("SC5")+MV_PAR01))	
			oSec11:Init()
			While SC5->C5_ROTENTR == MV_PAR01
				If !Empty(cUsrFilt)
					If !&("SC5->("+cUsrFilt+")")
						SC5->(DbSkip())
						Loop
					EndIf
				EndIf
				
				oSec11:PrintLine()
				
				SC5->(DbSkip())
			EndDo	
			oSec11:Finish()	
		EndIf
		oSec1:Finish()
	EndIf
	oReport:EndPage()//Fim da Página
	oReport:SetStartPage(.T.)//Nova Página
EndIf

//-------------------------------
// Imprime página de Listagem
//-------------------------------
(cTrab)->(DbGoTop())

oSec2:Init()
oSec2:Cell("dConf2"):SetValue(dDtCarga)
oSec2:PrintLine()

oReport:SkipLine(3)

oSec21:Init()
oSec21:lPrintHeader := .F.
oSec21:PrintHeader()
While !(cTrab)->(EOF())
	If MV_PAR04 == 1
		cQuebra  := (cTrab)->(GRPPROD)
		cComp    := "(cTrab)->(GRPPROD)"
		cTxtQubr := "Grupo: "
	Else
		cQuebra  := (cTrab)->(NUMERO)
		cComp    := "(cTrab)->(NUMERO)"
		cTxtQubr := "Nota: "
	EndIf 
	oReport:PrintText(cTxtQubr + cQuebra + Iif(MV_PAR04 == 1," - " + Posicione("SBM",1,cQuebra,"BM_DESCRI"),""))
	//Para deixar o relatório simétrica pula linha a partir da segunda quebra
	If lSegunda
		oReport:SkipLine(1)
	EndIf
	While !(cTrab)->(EOF()) .And. cQuebra == &cComp
		SC6->(DbSeek(xFilial("SC6")+Left((cTrab)->(NUMERO),6)+(cTrab)->(ITEM)))
		
		oSec21:Cell("cCodProd"):SetValue((cTrab)->(CODPROD))
		oSec21:Cell("nQuant"):SetValue((cTrab)->(QUANT))
		oSec21:Cell("cUni"):SetValue((cTrab)->(UN))
		oSec21:Cell("cDescri"):SetValue(Posicione("SB1",1,(cTrab)->(CODPROD),"B1_DESCRI"))
		
		oSec21:PrintLine()
				
		(cTrab)->(DBSkip())
		lSegunda := .T.
	EndDo
	oReport:ThinLine()
	
EndDo
oSec21:Finish()
oSec2:Finish()

//Apaga o arquivo temporário
DbSelectArea(cTrab)
DbCloseArea()
FErase(cTrab+GetDbExtension())
FErase(cTrab+OrdBagExt())

//Reposiciona a tabela SZ2 para caso o cliente queira imprimir os PVs
SZ2->(DbSeek(xFilial("SZ2")+MV_PAR01))

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} CriaTmp
@ Cria arquivo tamporario para impressão do relatório.
@author Guilherme Spadaccia
@since 03/07/2013
/*/
//-------------------------------------------------------------------
Static Function CriaTmp()
Local aStru      := {}

aAdd(aStru,{"FILIAL"     ,"C",4,0})
aAdd(aStru,{"ITEM"       ,"C",2,0})
aAdd(aStru,{"NUMERO"     ,"C",9,0})
aAdd(aStru,{"CODPROD"    ,"C",15,0})
aAdd(aStru,{"QUANT"      ,"N",14,2})
aAdd(aStru,{"UN"         ,"C",3,0})
aAdd(aStru,{"GRPPROD"    ,"C",4,0})

DbCreate(cTrab,aStru)
DbUseArea(.T.,,cTrab,cTrab,.F.,.F.)
If MV_PAR04 == 1 //por grupo de produto
	IndRegua(cTrab,cTrab,"FILIAL+GRPPROD+CODPROD")
Else //por pedido de venda
	IndRegua(cTrab,cTrab,"FILIAL+NUMERO+CODPROD")
EndIf
	
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} PopTmp
@ Popula a tabela temporaria 
@author Guilherme Spadaccia
@since 03/07/2013
/*/
//-------------------------------------------------------------------
Static Function PopTmp()
Local cNumPV     := ""
Local cVerf      := .F.
Local cRegiao    := ""
Local cUsrFilt   := oReport:Section(2):GetAdvplExp('SC6')

If SC5->(DbSeek(xFilial("SC5")+MV_PAR01))
	While !SC5->(EOF()) .And. SC5->C5_ROTENTR == MV_PAR01
		cRegiao := Posicione("SA9",1,Posicione("SA1",1,SC5->C5_PESSOA,"A1_REGIAO"),"A9_DESCRI")
		If aScan(aRegioes, cRegiao) == 0
			Aadd(aRegioes, cRegiao)
		EndIf
		
		cNumPV := SC5->C5_NUM
		If SC6->(DbSeek(xFilial("SC6")+SC5->C5_NUM))
			While !SC6->(EOF()) .And. cNumPV == SC6->C6_NUM
				
				If !Empty(cUsrFilt)
					If !&("SC6->("+cUsrFilt+")")
						SC6->(DbSkip())
						Loop
					EndIf
				EndIf
					
				If MV_PAR04 == 1
					cVerf := (cTrab)->(DbSeek(xFilial("SC6")+Posicione("SB1",1,SC6->C6_CODPROD,"B1_CODGRP")+SC6->C6_CODPROD))
				Else
					cVerf := .F.
				EndIf
				
				If cVerf
					RecLock(cTrab, .F.)
					(cTrab)->(QUANT)   += SC6->C6_QUANT					
					MsUnlock()
				Else
					RecLock(cTrab, .T.)
					(cTrab)->(FILIAL)  := xFilial("SC6")
					(cTrab)->(ITEM)    := SC6->C6_ITEM
					(cTrab)->(NUMERO)  := SC6->C6_NUM
					(cTrab)->(CODPROD) := SC6->C6_CODPROD
					(cTrab)->(QUANT)   := SC6->C6_QUANT
					(cTrab)->(UN)      := SC6->C6_CODUM
					(cTrab)->(GRPPROD) := Posicione("SB1",1,SC6->C6_CODPROD,"B1_CODGRP")
					MsUnlock()
				EndIf
				
				(cTrab)->(DbSeek(xFilial("SC6")+SC6->C6_NUM))
				
				SC6->(DbSkip())
			EndDo
		EndIf
		SC5->(DbSkip())
	EndDo
EndIf

SC6->(DbGoTop())

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} PopTmp
@ Popula a tabela temporaria 
@author Guilherme Spadaccia
@since 03/07/2013
/*/
//-------------------------------------------------------------------
Function VerfMV01()
Local lRet       := .T.

If Empty(MV_PAR01)
	Help(2,"Parametro",STR0029,STR0030)//Código da rota não pode estar em branco.##Verifique o código da rota nos parâmetros.
	lRet := .F.
EndIf

Return lRet