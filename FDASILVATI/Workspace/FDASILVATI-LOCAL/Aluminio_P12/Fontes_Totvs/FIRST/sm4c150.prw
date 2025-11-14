#INCLUDE "sm4c150.ch" 
#INCLUDE "Protheus.ch"
#INCLUDE "SDIC.CH"       
#INCLUDE "smlprt.ch"
#DEFINE SEPARADOR Space(1)  

Static cDescCFOP := ""

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ IMPRPED  ³ Autor ³ Paulo Carnelossi      ³ Data ³10.10.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Impressao do Pedido de Venda                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ PROTHEUS FIRST                                             ³±±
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
Function SM4C150(cAlias, nReg, aBrwfil, lRotaPos, cRota)
Local aArea	:= GetAreas({"SA1", "SB1", "SC5", "SC6"})
Local nCont       := 0
Local cPerg       := "M4C150"
Local cJsonPed   := GetMV("MV_JSONPED")
Local nBw		    := 0
Local cBrwFil
Local lBrwfil	    := .F.
Local cMvImpPed   := GetMv('MV_IMPPED')
Local aPVs        := {}
Local aAtu        := {}
Local nX          := 0
Local aPerg       := {;
				{cPerg,"01",STR0053,STR0053,STR0053,"mv_ch1","C",Len(SC5->C5_NUM),0,0,"G","","mv_par01","","","","      ","","","","","","","","","","","","","","","","","","","","",""},;
				{cPerg,"02",STR0054,STR0054,STR0054,"mv_ch2","C",Len(SC5->C5_NUM),0,0,"G","","mv_par02","","","",Replicate("Z",Len(SC5->C5_NUM)),"","","","","","","","","","","","","","","","","","","","",""},;
				{cPerg,"03",STR0055,STR0055,STR0055,"mv_ch3","D",8,0,0,"G","","mv_par03","","","","01/01/10","","","","","","","","","","","","","","","","","","","","",""},;
				{cPerg,"04",STR0056,STR0056,STR0056,"mv_ch4","D",8,0,0,"G","","mv_par04","","","","31/12/10","","","","","","","","","","","","","","","","","","","","",""},;
				{cPerg,"05",STR0057,STR0057,STR0057,"mv_ch5","N",1,0,1,"C","","mv_par05","Imprime","Imprime","Print","","","Nao Imprime","No Imprime","Do Not Print","","","","","","","","","","","","","","","","",""},;
				{cPerg,"06",STR0058,STR0058,STR0058,"mv_ch6","N",1,0,1,"C","","mv_par06","Imprime","Imprime","Print","","","Nao Imprime","No Imprime","Do Not Print","","","","","","","","","","","","","","","","",""},; 
				{cPerg,"07",STR0059,STR0059,STR0059,"mv_ch7","N",1,0,1,"C","","mv_par07","Caracter","Caracter","Caracter","","","Gráfica","Gráfica","Gráfica","","","","","","","","","","","","","","","","",""},;
				{cPerg,"08",STR0060,STR0060,STR0060,"mv_ch8","N",1,0,1,"C","","mv_par08","Sim","Si","Yes","","","Nao","No","No","","","","","","","","","","","","","","","","",""} ,;
				{cPerg,"09",STR0061,STR0061,STR0061,"mv_ch9","N",1,0,1,"C"," ","mv_par09","Primeira","Primeira","Primeira"," "," ","Segunda","Segunda","Segunda"," "," ","","",""," "," ","","",""," "," "," "," "," "," "," "},;
				{cPerg,"10",STR0062,STR0062,STR0062,"mv_cha","N",1,0,1,"C"," ","mv_par10","Não","Não","Não"," "," ","Tamanho 1","Tamanho 1","Tamanho 1"," "," ","Tamanho 2","Tamanho 2","Tamanho 2"," "," ","","",""," "," "," "," "," "," "," "},;
				{cPerg,"11",STR0094,STR0094,STR0094,"mv_chb","N",1,0,1,"C"," ","mv_par11","Não","Não","Não"," "," ","Sim","Sim","Sim"," "," "," "," "," "," "," ","","",""," "," "," "," "," "," "," "},;
				{cPerg,"12",STR0095,STR0095,STR0095,"mv_chc","N",1,0,1,"C"," ","mv_par12","Não","Não","Não"," "," ","Sim","Sim","Sim"," "," "," "," "," "," "," ","","",""," "," "," "," "," "," "," "}}
		
CreateSX1(aPerg)
Default aBrwfil    := {}
Default lRotaPos   := .F.
Default cRota      := ""
Private lAuto      := (nReg != Nil)  //nao excluir esta linha pois e utilizado
										  // para imprimir PV a partir do mBrowse
Pergunte(cPerg,.F.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Filtro do Browse                                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Len(aBrwfil) > 0 .And. FunName()=="SM4M010"
	cBrwFil := " C5_FILIAL ==	'"	+ xFilial("SC5") + "'"
	For nBw := 1 To Len(aBrwfil)
		If aBrwfil[nBw][6]
			cBrwFil += " .And. "	+ aBrwfil[nBw][2]
		EndIf
	Next nBw
	lBrwfil := .T.
	SC5->( dbSetFilter({|| &cBrwFil },cBrwFil)  ) 
	SC5->( dbGoTop() )
EndIf

//---------------------------------------------------------
//Se for impressão da Rota de Entrega altera os perguntes
//---------------------------------------------------------
If lRotaPos
	If !Empty(cRota)
		Pergunte(cPerg,.F.)
		aPVs := LocPVs(cRota)
		
		aAdd(aAtu,aPVs[1])
		aAdd(aAtu,aPVs[Len(aPVs)])
		aAdd(aAtu,"'01/01/10'")
		aAdd(aAtu,"'01/01/49'")
		
		//Atualiza ta tabela
		DbSelectArea("SX1")
		DbSetOrder(1)
		DbSeek("M4C15001")
		For nX := 1 To 4
			RecLock("SX1")
			SX1->X1_CNT01 := aAtu[nX]
			MSUnlock()
			SX1->(DbSkip())
		Next nX
				
		//Atualiza na memória
		mv_par01 := aPVs[1]//define os parâmetros para iniciar no menor numero de PV
		mv_par02 := aPVs[Len(aPVs)]//define os parâmetros para terminar no maior numero de PV
		mv_par03 := CTOD("01/01/10")
		mv_par04 := CTOD("01/01/49")
		
		SC5->(DbSetOrder(1))
		SC5->(DbSeek(xFilial("SC5")+mv_par01))
	EndIf
EndIf

If lRotaPos .Or. Pergunte(cPerg,.T.)
If Empty(cJsonPed) .And. FindFunction("TRepInUse") .And. TRepInUse()
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Interface de impressão                                                  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		oReport:= ReportDef(cPerg,cRota)
		oReport:PrintDialog()
Else
		If MV_PAR10 <> 1 .And. Empty(cJsonPed)
			MsgAlert(STR0063,STR0064)//"O parâmetro MV_PAR10(Imprime Imagem) não tem efeito nas impressões Gráfica e Caracter.","Parâmetro alterado"
		EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Nao retirar este bloco pois e utilizado para imprimir PV a partir do mbrowse³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If mv_par07 == 1
			If !Empty(cJsonPed)
				SmHtmlImp( mv_par01, mv_par02, mv_par03, mv_par04, mv_par05, mv_par06, lAuto, mv_par08 )
			Else
				//nao retirar a instrucao If(lAuto, Nil, cPerg) pois e utilizado Impr PV mBrowse
				SetPrint("SM4C150",STR0001,If(lAuto, Nil, cPerg),080,.F.,.T.) //"Impressao da Nota Fiscal"
				
				SetDefault()
				
				RptStatus({|lEnd| PEDIMPRES(@lEnd, cRota)},STR0001) //"Impressao da Nota Fiscal"
				
				EndPrint()
			EndIf
		Else
			//Rotina Default de impressão de Pedido
			If(Empty(cMvImpPed))
				cMvImpPed := 'SM4C090'
			EndIf
			//Valida a rotina inserida no parâmetro
			If(VldRotImp(cMvImpPed))
				&(cMvImpPed +' ( mv_par01,mv_par02,mv_par03,mv_par04,mv_par05,mv_par06,lAuto,mv_par08 )')	
			Else
				Help(2,'ROTINAINVALIDA',STR0091,STR0092)//"A Rotina inserida no parâmetro MV_IMPPED é inválida."##"Insira uma rotina válida (A Rotina padrão é SM4C090)"
			EndIf	
		EndIf
	EndIf	
EndIf

If lBrwfil
	SC5->( DbClearFilter() )
EndIf

RestAreas(aArea)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ReportDef ºAutor  ³David Moraes        º Data ³  22/02/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Definicao do objeto do relatorio personalizavel e das      º±±
±±º          ³ secoes que serao utilizadas                                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ReportDef(cPerg,cRota)
Local oReport
Local oSec1
Local oSec11
Local oSec12
Local oSec13
Local oSec14
Local cString   := ""
Local lFly01 := (FindFunction("PtGetTheme") .AND. PtGetTheme() == 'FLY01')

oReport:= TReport():New("SM4C150",STR0001,If(.F.,Nil,cPerg), {|oReport| ReportPrint(oReport,cRota)},STR0001,,,,,.F.)//"Impressao do Pedido de Venda"
oReport:SetPortrait()       //Define a orientação de página do relatório como retrato.

oReport:SetTotalInLine(.F.)//Define que o acumulador será impresso em linhas.
oReport:lParamPage = .F.//Não imprime os parametros

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³"Cabec. Pedido"                                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oSec1:= TRSection():New(oReport,STR0049,{"SC5"},)//"Cabec. Pedido"
oSec1:SetTotalInLine(.F.)
oSec1:SetLineStyle(.T.)//Define se imprime as células da seção em linhas

TRCell():New(oSec1,"cImagem"   ,"SC5",STR0069                             ,/*Picture*/                    ,100                      ,/*lPixel*/,{|| })//"Logo"
TRCell():New(oSec1,"cPedido"   ,"SC5",StrTran(STR0003,":","")             ,IIF(lFly01,NIL,PesqPict("SC5","C5_NUM"))       ,TamSX3("C5_NUM" )[1]+78  ,/*lPixel*/,{|| SC5->C5_NUM            },"LEFT")//"Pedido de Venda"
TRCell():New(oSec1,"cOrcamento","SC5",StrTran(STR0041,":","")             ,PesqPict("SC5","C5_NUM")       ,TamSX3("C5_NUM" )[1]+84  ,/*lPixel*/,{|| SC5->C5_NUM            },"LEFT")//"Orçamento"
TRCell():New(oSec1,"dEmissao"  ,"SC5",StrTran(STR0004,":","")             ,PesqPict("SC5","C5_EMISSAO")   ,TamSX3("C5_EMISSAO" )[1]+2 ,/*lPixel*/,{|| DToc(SC5->C5_EMISSAO)  },"LEFT")//"Emissao: "
oSec1:Cell("dEmissao"   ):SetCellBreak(.T.)
TRCell():New(oSec1,"cClasFis"  ,"SC5",StrTran(STR0005,":","")             ,/* */                          ,100                      ,/*lPixel*/,{||FDescCfIt("SC6",xFilial("SC5")+RetVal("SC5","C5_NUM"),"SC6->C6_FILIAL+SC6->C6_NUM",81,2) },"LEFT")//"Class. Fiscal: "
oSec1:Cell("cClasFis"   ):SetCellBreak(.T.)
TRCell():New(oSec1,"cRazao"    ,"SA1",StrTran(STR0006,":","")             ,IIF(lFly01,NIL,PesqPict("SA1","A1_NOME"))      ,TamSX3("A1_NOME"   )[1]  ,/*lPixel*/,{||SubStr(POSICIONE("SA1",1,SC5->C5_PESSOA,"A1_NOME"),1,60)},"LEFT")//"Pedido de Venda"
oSec1:Cell("cRazao"     ):SetCellBreak(.T.)
TRCell():New(oSec1,"cEndereco" ,"SA1",StrTran(STR0007,":","")             ,PesqPict("SA1","A1_END	")    ,TamSX3("A1_END"     )[1] ,/*lPixel*/ ,{||SA1->A1_END}   ,"LEFT")//"Endereco: "
oSec1:Cell("cEndereco"  ):SetCellBreak(.T.)
TRCell():New(oSec1,"cBairro"   ,"SA1",StrTran(STR0042,":","")             ,IIF(lFly01,NIL,PesqPict("SA1","A1_BAIRRO"))    ,TamSX3("A1_BAIRRO" )[1]  ,/*lPixel*/ ,{||SA1->A1_BAIRRO},"LEFT")//"Bairro: "
oSec1:Cell("cBairro"    ):SetCellBreak(.T.)
TRCell():New(oSec1,"cMun"      ,"SA1",StrTran(STR0008,":","")             ,IIF(lFly01,NIL,PesqPict("SA1","A1_MUN"))       ,TamSX3("A1_MUN" )[1]+58  ,/*lPixel*/ ,{||SA1->A1_MUN}   ,"LEFT")//"Bairro: "
TRCell():New(oSec1,"cEst"      ,"SA1",StrTran(STR0009,":","")             ,PesqPict("SA1","A1_EST")       ,TamSX3("A1_EST" )[1]     ,/*lPixel*/ ,{||SA1->A1_EST}   ,"LEFT")//"UF:"
oSec1:Cell("cEst"      ):SetCellBreak(.T.)
TRCell():New(oSec1,"cCep"      ,"SA1",StrTran(STR0010,":","")             ,PesqPict("SA1","A1_CEP")       ,TamSX3("A1_CEP" )[1]+88  ,/*lPixel*/ ,{||SA1->A1_CEP}   ,"LEFT")//"Cep: "
TRCell():New(oSec1,"cTel"      ,"SA1",StrTran(STR0011,":","")             ,PesqPict("SA1","A1_FONE")      ,TamSX3("A1_FONE" )[1]    ,/*lPixel*/ ,{||SA1->A1_FONE}  ,"LEFT")//"Telefone: "
oSec1:Cell("cTel"      ):SetCellBreak(.T.)
TRCell():New(oSec1,"cCNPJ"     ,"SA1",FieldDic("A1_CGC",SD_FTITLE,"SA1")  ,""							  ,TamSX3("A1_CGC" )[1]+73  ,/*lPixel*/ , {|| Transform(SmJustDig(SA1->A1_CGC), SmDocPict(SA1->A1_TPCGC)) }, "LEFT")//"CNPJ"/CPF
TRCell():New(oSec1,"cInscEst"  ,"SA1",StrTran(STR0013,":","")             ,PesqPict("SA1","A1_INSCR")     ,TamSX3("A1_INSCR" )[1]   ,/*lPixel*/ ,{||SA1->A1_INSCR} ,"LEFT")//"Inscr.Est.: "
oSec1:Cell("cInscEst" ):SetCellBreak(.T.)
TRCell():New(oSec1,"cTransp"   ,"SA1",StrTran(STR0044,":","")             ,PesqPict("SA1","A1_NOME")      ,TamSX3("A1_NOME" )[1]-15 ,/*lPixel*/ ,{||SubStr(Posicione("SA1",1,SC5->C5_TRANSP,"A1_NOME"),1,60)},"LEFT")//"Transportadora:"
TRCell():New(oSec1,"cTpFrete"  ,"SC5",STR0089                             ,IIF(lFly01,NIL,PesqPict("SC5","C5_TPFRETE"))   ,TamSX3("C5_TPFRETE")[1]+5,/*lPixel*/ ,{||Iif(SC5->C5_TPFRETE == "1","CIF",Iif(SC5->C5_TPFRETE == "2","FOB",""))},"LEFT")//"Tipo Frete:"
oSec1:Cell("cTpFrete"):SetCellBreak(.T.)
TRCell():New(oSec1,"cCondPagto","SC5",STR0090                             ,IIF(lFly01,NIL,PesqPict("SC5","C5_COND"))      ,TamSX3("C5_COND")[1]+85  ,/*lPixel*/ ,{||SC5->C5_COND + " - " + Posicione("SE6",1,SC5->C5_COND,"E6_DESCRI")},"LEFT")//"Transportadora:"
oSec1:Cell("cCondPagto"):SetCellBreak(.T.)
TRCell():New(oSec1,"cSituacao","SC5",STR0093                              ,PesqPict("SC5","C5_STATUS")      ,TamSX3("C5_STATUS")[1]+10  ,/*lPixel*/ ,{||"BLOQUEADO"} ,"LEFT")//"Situação do pedido:"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Duplicatas                                                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oSec11:= TRSection():New(oSec1,STR0048,{"SEA"},,,,,,.T.)//"Duplicatas"
oSec11:SetTotalInLine(.F.)

TRCell():New(oSec11,"nPedido"    ,"SEA",STR0065 ,PesqPict("SEA","EA_NUM")       ,TamSX3("EA_NUM" )[1]+01      ,/*lPixel*/,{|| SEA->EA_NUM+"/"         },"LEFT")//"Duplicatas"
TRCell():New(oSec11,"cParcela"   ,"SEA",STR0066 ,PesqPict("SEA","EA_PARCELA")   ,TamSX3("EA_PARCELA" )[1]+10  ,/*lPixel*/,{|| SEA->EA_PARCELA          },"LEFT")//"Parcela"
TRCell():New(oSec11,"dVenci"     ,"SEA",STR0067 ,PesqPict("SEA","EA_VENCREA")   ,TamSX3("EA_VENCREA" )[1]+10  ,/*lPixel*/,{|| SEA->EA_VENCREA          },"LEFT")//"Vencimento"
TRCell():New(oSec11,"cValor"     ,"SEA",STR0068 ,PesqPict("SEA","EA_VALOR")     ,TamSX3("EA_VALOR" )[1]       ,/*lPixel*/,{|| SEA->EA_VALOR             },"LEFT")//"Valor"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Itens do Pedido Venda                                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oSec12:= TRSection():New(oSec1,STR0047,{"SC6"},,,,,,)//"Itens do Pedido Venda"
oSec12:SetTotalInLine(.F.) 
oSec12:SetLineStyle(.F.)//Define se imprime as células da seção em linhas
oSec12:SetLineBreak(.F.)
oSec12:SetColSpace(3)
TRCell():New(oSec12,"cCodigo"    ,"SC6",STR0015,PesqPict("SC6","C6_CODPROD")       ,TamSX3("C6_CODPROD" )[1]+10      ,/*lPixel*/,{|| SC6->C6_CODPROD      },"LEFT")//"CODIGO"
TRCell():New(oSec12,"cDescri"    ,"SC6",STR0016,PesqPict("SC6","C6_DESCRI")        ,50                               ,/*lPixel*/,{|| IIF (MV_PAR08 == 1,Alltrim(SC6->C6_DESCRI)+" "+;
																																	 Alltrim(POSICIONE("SB1",1,SC6->C6_CODPROD,"B1_DESCAUX")),SC6->C6_DESCRI)},"LEFT",.T.,)//"DESCRICAO"
TRCell():New(oSec12,"cNCM"       ,"SC6",STR0017,PesqPict("SB1","B1_NCM")           ,TamSX3("B1_NCM" )[1]             ,/*lPixel*/,{|| POSICIONE("SB1",1,SC6->C6_CODPROD,"B1_NCM")},"LEFT",,"LEFT")//"NCM"
TRCell():New(oSec12,"cUniMed"    ,"SC6",STR0018,PesqPict("SC6","C6_CODUM")         ,TamSX3("C6_CODUM" )[1]           ,/*lPixel*/,{|| SC6->C6_CODUM       },"RIGHT",,"RIGHT")//"UNIDADE DE MEDIDA"
TRCell():New(oSec12,"nQuant"     ,"SC6",STR0019,PesqPict("SC6","C6_QUANT")         ,TamSX3("C6_QUANT" )[1]           ,/*lPixel*/,{|| SC6->C6_QUANT       },"RIGHT",,"RIGHT")//"Quantidade"
TRCell():New(oSec12,"cSegum"     ,"SC6",STR0018,PesqPict("SC6","C6_SEGUM")         ,TamSX3("C6_SEGUM" )[1]           ,/*lPixel*/,{|| SC6->C6_SEGUM       },"RIGHT",,"RIGHT")//"UNIDADE DE MEDIDA"
TRCell():New(oSec12,"nUnsVen"    ,"SC6",STR0019,PesqPict("SC6","C6_UNSVEN")        ,TamSX3("C6_UNSVEN" )[1]          ,/*lPixel*/,{|| SC6->C6_UNSVEN      },"RIGHT",,"RIGHT")//"Quantidade"
TRCell():New(oSec12,"nPrcUni"    ,"SC6",STR0020,PesqPict("SC6","C6_PRCUNI")        ,TamSX3("C6_PRCUNI" )[1]          ,/*lPixel*/,{|| SC6->C6_PRCUNI		 },"RIGHT",,"RIGHT")//"PRC.UNIT."
TRCell():New(oSec12,"nTotMerc"   ,"SC6",STR0021,PesqPict("SC6","C6_TOTAL")         ,TamSX3("C6_TOTAL" )[1]+3         ,/*lPixel*/,{|| SC6->C6_TOTAL       },"RIGHT",,"RIGHT")//"PRC.TOTAL"
TRCell():New(oSec12,"nColuna"    ,"SC6",STR0070,/*Picture*/                        ,TamSX3("C6_IPI" )[1]          ,/*lPixel*/,,"RIGHT",,"RIGHT")
TRCell():New(oSec12,"nAliqIpi"   ,"SC6",STR0022,PesqPict("SC6","C6_IPI")           ,TamSX3("C6_IPI" )[1]+07          ,/*lPixel*/,{||SC6->C6_IPI          },"RIGHT",,"RIGHT")//"Aliq.IPI "
TRCell():New(oSec12,"nAliqICSN"  ,"SC6",STR0051,/*Picture*/                        ,TamSX3("C6_IPI" )[1]+09          ,/*lPixel*/,{||GetMV("MV_ALICMSN") },"RIGHT",,"RIGHT")
TRCell():New(oSec12,"nAliqIcm"   ,"SC6",STR0023,PesqPict("SC6","C6_PICM")          ,TamSX3("C6_PICM" )[1]+09         ,/*lPixel*/,{||SC6->C6_PICM        },"RIGHT",,"RIGHT")//"Aliq.ICMS"
TRCell():New(oSec12,"nValIpi"    ,"SC6",STR0024,PesqPict("SC6","C6_VALIPI")        ,TamSX3("C6_VALIPI" )[1]+3        ,/*lPixel*/,{||SC6->C6_VALIPI      },"RIGHT",,"RIGHT")//"Valor IPI"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Imagem do Cadastro de Produto                                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oSec121:= TRSection():New(oSec12,STR0052,{"SB1"},,,,,,.F.)//"Imagem do Produto"

TRCell():New(oSec121,"cImagem"      ,"SC6",STR0088,/*Picture*/,200,/*lPixel*/,{||},"RIGHT",,"LEFT")//"Imagem"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Mensagem da NOTA                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
oSec13:= TRSection():New(oSec1,STR0046,{"SC6"},,,,,,.F.)//"Mensagem da Nota"
oSec13:SetTotalInLine(.F.)
oSec13:SetLineStyle(.T.)//Define se imprime as células da seção em linhas

TRCell():New(oSec13,"cMensNota"   ,"SC5",STR0071,PesqPict("SC5","C5_MENNOTA"),145  ,/*lPixel*/,{|| SC5->C5_MENNOTA },"LEFT",.T.,"LEFT")
oSec13:Cell("cMensNota" ):SetCellBreak(.T.)
oSec13:Cell("cMensNota" ):HideHeader()
If mv_par12 == 2
	TRCell():New(oSec13,"cObs"   ,"SC5",STR0071,PesqPict("SC5","C5_OBS"),145  ,/*lPixel*/,{|| SC5->C5_OBS },"LEFT",.T.,"LEFT")
	oSec13:Cell("cObs" ):SetCellBreak(.T.)
	oSec13:Cell("cObs" ):HideHeader()
EndIf
TRCell():New(oSec13,"cMenPad1"    ,"SC5",STR0072,                            ,100                       ,/*lPixel*/,,"LEFT",.T.,"LEFT")
oSec13:Cell("cMenPad1"  ):SetCellBreak(.T.)
oSec13:Cell("cMenPad1"  ):HideHeader()
TRCell():New(oSec13,"cMenPad2"    ,"SC5",STR0073,                            ,100                       ,/*lPixel*/,,"LEFT",.T.,"LEFT")
oSec13:Cell("cMenPad2" ):SetCellBreak(.T.)
oSec13:Cell("cMenPad2" ):HideHeader()
TRCell():New(oSec13,"cMenPad3"    ,"SC5",STR0074,                            ,100                       ,/*lPixel*/,,"LEFT",.T.,"LEFT")
oSec13:Cell("cMenPad3" ):SetCellBreak(.T.)
oSec13:Cell("cMenPad3" ):HideHeader()
TRCell():New(oSec13,"cMenPad4"    ,"SC5",STR0075,                            ,100                       ,/*lPixel*/,,"LEFT",.T.,"LEFT")
oSec13:Cell("cMenPad4" ):SetCellBreak(.T.)
oSec13:Cell("cMenPad4" ):HideHeader()
TRCell():New(oSec13,"cMenPad5"    ,"SC5",STR0076,                            ,100                       ,/*lPixel*/,,"LEFT",.T.,"LEFT")
oSec13:Cell("cMenPad5" ):SetCellBreak(.T.)
oSec13:Cell("cMenPad5" ):HideHeader()
TRCell():New(oSec13,"nTamanho"    ,"SC5",STR0070,                            ,99                        ,/*lPixel*/,,"LEFT",.T.,"LEFT")//Espaço para alinha a celula
oSec13:Cell("nTamanho" ):HideHeader()
oSec13:Cell("nTamanho" ):Hide()
TRCell():New(oSec13,"nValTotal"   ,"SC5",STR0077,PesqPict("SC6","C6_TOTAL")  ,TamSX3("C6_TOTAL" )[1]    ,/*lPixel*/,{||SC5->C5_VALBRUT},"RIGHT",,"LEFT")//Valor Total

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Total Pedido                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
oSec14:= TRSection():New(oSec1,STR0045,{"SC5"},,,,,,)//"Total Pedido"
oSec14:SetTotalInLine(.F.)
oSec14:SetLineStyle(.T.)//Define se imprime as células da seção em linhas

TRCell():New(oSec14,"nValMerc"   ,"SC5",STR0078                ,PesqPict("SC5","C5_VALMERC") ,TamSX3("C5_VALMERC" )[1]     ,/*lPixel*/,{|| SC5->C5_VALMERC},"RIGHT",,"LEFT")//"Valor Mercadorias: "
TRCell():New(oSec14,"nTamanho1"  ,"SC5",STR0070                ,/*Picture*/                  ,60                           ,/*lPixel*/,,"LEFT",,"LEFT")//Espaco entre as celulas
TRCell():New(oSec14,"nValDesc"   ,"SC5",STR0079                ,PesqPict("SC5","C5_VALDESC") ,TamSX3("C5_VALDESC" )[1]     ,/*lPixel*/,{||SC5->C5_VALDESC} ,"RIGHT",,"LEFT")//"Valor Descto. : "
oSec14:Cell("nValDesc" ):SetCellBreak(.T.)
TRCell():New(oSec14,"nValFrete"  ,"SC5",STR0080                ,PesqPict("SC5","C5_FRETE" )  ,TamSX3("C5_FRETE" )[1]       ,/*lPixel*/,{||SC5->C5_FRETE}   ,"RIGHT",,"LEFT")//"Valor Frete: "
TRCell():New(oSec14,"nTamanho2"  ,"SC5",STR0070                ,/*Picture*/                  ,60                           ,/*lPixel*/,,"LEFT",,"LEFT")//Espaco entre as celulas
TRCell():New(oSec14,"nDespesa"   ,"SC5",STR0081                ,PesqPict("SC5","C5_DESPESA") ,TamSX3("C5_DESPESA" )[1]     ,/*lPixel*/,{||SC5->C5_DESPESA} ,"RIGHT",,"LEFT")//"Despesa: "
oSec14:Cell("nDespesa" ):SetCellBreak(.T.)
TRCell():New(oSec14,"nBaseICMS"  ,"SC5",STR0082                ,PesqPict("SC5","C5_BASEICM") ,TamSX3("C5_BASEICM" )[1]     ,/*lPixel*/,{||SC5->C5_BASEICM} ,"RIGHT",,"LEFT")//"Base ICMS: "
TRCell():New(oSec14,"nTamanho3"  ,"SC5",STR0070                ,/*Picture*/                  ,60                           ,/*lPixel*/,,"LEFT",,"LEFT")//Espaco entre as celulas
TRCell():New(oSec14,"nValorICMS" ,"SC5",STR0083                ,PesqPict("SC5","C5_VALICM" ) ,TamSX3("C5_VALICM" )[1]      ,/*lPixel*/ ,                   ,"RIGHT",,"LEFT")//"Valor ICMS: "
oSec14:Cell("nValorICMS"  ):SetCellBreak(.T.)
TRCell():New(oSec14,"nBasIcmRet" ,"SC5",STR0084                ,PesqPict("SC5","C5_BRICMS" ) ,TamSX3("C5_BRICMS"  )[1]     ,/*lPixel*/,{||SC5->C5_BRICMS}  ,"RIGHT",,"LEFT")//"Base ICMS Retido: "
TRCell():New(oSec14,"nTamanho4"  ,"SC5",STR0070                ,/*Picture*/                  ,60                           ,/*lPixel*/,,"LEFT",,"LEFT")//Espaco entre as celulas
TRCell():New(oSec14,"nValIcmRet" ,"SC5",STR0085                ,PesqPict("SC5","C5_ICMSRET") ,TamSX3("C5_ICMSRET" )[1]     ,/*lPixel*/,{||SC5->C5_ICMSRET} ,"RIGHT",,"LEFT")//"Valor ICMS Retido: "
oSec14:Cell("nValIcmRet"  ):SetCellBreak(.T.)
TRCell():New(oSec14,"nValIPI"    ,"SC5",STR0086                ,PesqPict("SC5","C5_DESPESA") ,TamSX3("C5_DESPESA" )[1]     ,/*lPixel*/,{||SC5->C5_VALIPI}  ,"RIGHT",,"LEFT")//"Valor IPI"
oSec14:Cell("nValIPI"   ):SetCellBreak(.T.)
TRCell():New(oSec14,"nTamanho5"  ,"SC5",STR0070                ,/*Picture*/                  ,99                           ,/*lPixel*/,,"LEFT",,"LEFT")//Espaco entre as celulas
TRCell():New(oSec14,"nValTot"    ,"SC5",STR0087                ,PesqPict("SC5","C5_VALBRUT") ,TamSX3("C5_VALBRUT" )[1]     ,/*lPixel*/,{||SC5->C5_VALBRUT} ,"RIGHT",,"LEFT")//"Valor Total: "
oSec14:Cell("nValTot"   ):SetCellBreak(.T.)
TRCell():New(oSec14,"cPedido"    ,"SC5",StrTran(STR0003,":",""),IIF(lFly01,NIL,PesqPict("SC5","C5_NUM"))     ,TamSX3("C5_NUM" )[1]+2         ,/*lPixel*/,{||SC5->C5_NUM}     ,"RIGHT",,"LEFT")//"Pedido de Venda
TRCell():New(oSec14,"cOrcamento" ,"SC5",StrTran(STR0041,":",""),PesqPict("SC5","C5_NUM")     ,TamSX3("C5_NUM" )[1]         ,/*lPixel*/,{||SC5->C5_NUM}     ,"RIGHT",,"LEFT")//"Orçamento"

Return oReport

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ReportPrintºAutor ³David Moraes        º Data ³    17/02/12 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³Descrição ³Imprime o relatorio definido pelo usuario de acordo com as  ³±±
±±³          ³secoes/celulas criadas na função ReportDef definida acima.  ³±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ReportPrint(oReport,cRota)
Local oSec1      := oReport:Section(1)
Local oSec11     := oReport:Section(1):Section(1)
Local oSec12     := oReport:Section(1):Section(2)
Local oSec13     := oReport:Section(1):Section(3)
Local oSec14     := oReport:Section(1):Section(4)
Local oSec121    := oReport:Section(1):Section(2):Section(1)
Local lTotal     := .F.
Local nX         := 0
Local aPVs       := LocPVs(cRota)
Local nMerc      := 0
Local nVal       := 0
Local nValIpi    := 0
Local nValIcsn   := 0
Local nValIcm    := 0
Local nTotalIpi  := 0
Local nBaseICMS  := 0
Local nBaseIcsn  := 0
Local nBasIcmRet := 0
Local nValIcmRet := 0
Local nParcela   := 0
Local nTotalBrut := 0
Local lDescCalc
Local nValue
Local nValDup
Local nTotDesp
Local nItemDesp

//Limpa os titulos das celulas que nao devem ser impressos
oSec11:Cell("nPedido"):SetTitle("")
oSec11:Cell("cParcela"):SetTitle("")
oSec11:Cell("dVenci"):SetTitle("")
oSec11:Cell("cValor"):SetTitle("")
oSec12:Cell("nColuna"):SetTitle("")
oSec121:Cell("cImagem"):SetTitle("")
oSec13:Cell("cMensNota"):SetTitle("")
If mv_par12 == 2
	oSec13:Cell("cObs"):SetTitle("")
EndIf
oSec13:Cell("cMenPad1"):SetTitle("")
oSec13:Cell("cMenPad2"):SetTitle("")
oSec13:Cell("cMenPad3"):SetTitle("")
oSec13:Cell("cMenPad4"):SetTitle("")
oSec13:Cell("cMenPad5"):SetTitle("")
oSec13:Cell("nTamanho"):SetTitle("")
oSec14:Cell("nTamanho1"):SetTitle("")
oSec14:Cell("nTamanho2"):SetTitle("")
oSec14:Cell("nTamanho3"):SetTitle("")
oSec14:Cell("nTamanho4"):SetTitle("")
oSec14:Cell("nTamanho5"):SetTitle("")

oSec1:Cell("cImagem"):SetTitle("")

While  !oReport:Cancel() .And. SC5->(!Eof())
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³"Filtro"		                                                           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    If !((SC5->C5_FILIAL==xFilial("SC5")) .And.;
		(DtoS(SC5->C5_EMISSAO)>=DtoS(mv_par03)) .And. (DtoS(SC5->C5_EMISSAO)<=DtoS(mv_par04)) .And.;
		(SC5->C5_NUM>=mv_par01) .And. (SC5->C5_NUM<=mv_par02))

		SC5->( dbSkip() )
		Loop
	EndIf
    
    If !Empty(cRota)
    	If aScan(aPVs, SC5->C5_NUM) == 0
    		SC5->( dbSkip() )
    		Loop
    	EndIf
    EndIf
    
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³"Cabec. Pedido"                                                         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oSec1:Init()

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Imprime Cabeçalho customizado                                           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If MV_PAR06 == 1 
		oReport:SetCustomText( SmPrtCab() )
		//Imprime o logo
		If Empty(GetMv("MV_LOGPDV"))
			oSec1:Cell("cImagem"):SetValue(oReport:SayBitMap(25,20, GetLogoFst(),190,135))
		Else
			oSec1:Cell("cImagem"):SetValue(oReport:SayBitMap(25,20, GetMv("MV_LOGPDV"),190,135))
		EndIf
	Else
		oReport:lHeaderVisible := .F.
	EndIf

	If !EMPTY(SC5->C5_Transp) .Or. oReport:nDevice == 4 //sempre imprime coluna transportador em excel
		oSec1:Cell("cTransp"):Enable()
	Else
		oSec1:Cell("cTransp"):Disable()
	EndIf
	If SC5->C5_STATUS $ '7/8'
		oSec1:Cell("cOrcamento"):Enable()
		oSec1:Cell("cPedido"    ):Disable()
	Else
		oSec1:Cell("cPedido"   ):Enable()
		oSec1:Cell("cOrcamento"):Disable()		 
	EndIf
	
	If SC5->C5_STATUS $ '4/A'
		oSec1:Cell("cSituacao"):Enable()
	Else
		oSec1:Cell("cSituacao"):Disable()
	EndIf
	
	If FindFunction("PtGetTheme") .AND. PtGetTheme() == 'FLY01'
	
		oSec1:Cell("cPedido"):SetValue("  " + SC5->C5_NUM)
		oSec1:Cell("cClasFis"):SetValue("  " + FDescCfIt("SC6",xFilial("SC5")+;
														RetVal("SC5","C5_NUM"),"SC6->C6_FILIAL+SC6->C6_NUM",;
														81,2))
		oSec1:Cell("cRazao"):SetValue("  " + Alltrim(SubStr(POSICIONE("SA1",1,SC5->C5_PESSOA,"A1_NOME"),1,58)))
		oSec1:Cell("cEndereco"):SetValue("  " + SA1->A1_END)
		oSec1:Cell("cBairro"):SetValue("  " + SA1->A1_BAIRRO)
		oSec1:Cell("cMun"):SetValue("  " + SA1->A1_MUN)
		oSec1:Cell("cCNPJ"):SetValue("  " + SA1->A1_CGC)
		oSec1:Cell("cTpFrete"):SetValue("  " + Iif(SC5->C5_TPFRETE == "1","CIF",;
													Iif(SC5->C5_TPFRETE == "2","FOB","")))
		oSec1:Cell("cCondPagto"):SetValue("  " + SC5->C5_COND + " - " + Posicione("SE6",;
														1,SC5->C5_COND,"E6_DESCRI"))
	EndIf

	oSec1:PrintLine()
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Duplicatas                                                              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	lDescCalc := .F.
	nValDup   := 0
	If SC6->(DbSeek(xFilial("SC6")+SC5->C5_NUM))
		While SC6->(!Eof()) .And. SC5->C5_NUM == SC6->C6_NUM .And. SC6->C6_FILIAL == xFilial("SC6")
			nItemDesp := SC6->(C6_FRETE + C6_DESPESA)
			nValue := SC6->C6_BASEDUP - nItemDesp
			If !Empty(SC6->C6_DESCALC)//Condição pra ver se existe desconto calculado
				lDescCalc := .T.
				nValue := (CalcDesc(SC6->C6_DESCALC, nValue))
			EndIf
			nValDup += nValue + nItemDesp
			SC6->(dbSkip())
		EndDo
	EndIf
	
	oSec11:Init()
	oReport:ThinLine()
	oReport:PrtLeft(STR0014 )//"Duplicatas: "
	
	DbSelectArea("SEA")
	DbSetOrder(1)
	DbSeek(xFilial("SEA")+SC5->C5_NUM)

	If lDescCalc //Imprimir a mesma quantidade de duplicatas mas recalculando o valor das parcelas em cima de nValDup
		While !Eof()  .And. SEA->EA_FILIAL == SC5->C5_FILIAL .And. SEA->EA_NUM == SC5->C5_NUM
			nParcela ++ 
			DbSkip()			
		EndDo
		nValDup:= nValDup / nParcela		
		DbSelectArea("SEA")
		DbSetOrder(1)
		DbSeek(xFilial("SEA")+SC5->C5_NUM)
		While !Eof() .And. SEA->EA_FILIAL == SC5->C5_FILIAL .And. SEA->EA_NUM == SC5->C5_NUM
			oSec11:Cell("cValor"):SetValue(nValDup) //"Valor"
			oSec11:PrintLine()
			DbSkip()
		EndDo
	Else		
		While !Eof() .And. SEA->EA_FILIAL == SC5->C5_FILIAL .And. SEA->EA_NUM == SC5->C5_NUM
			oSec11:PrintLine()
			DbSkip()
		EndDo
	EndIf
	DbSelectArea("SC6")
	
	oSec11:Finish()
	
	oReport:SkipLine()
	oReport:ThinLine()
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Inicia a impressao dos itens do Pedido Venda         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oSec12:Init()	
	oSec121:Init()
	If SC6->(DbSeek(xFilial("SC6")+SC5->C5_NUM))	
		nMerc      := 0	
		nValIpi    := 0	 
		nValIcsn   := 0
		nValIcm    := 0
		nTotalIpi  := 0
		nBaseICMS  := 0
		nBaseIcsn  := 0
		nBasIcmRet := 0
		nValIcmRet := 0
		While SC6->(!Eof()) .And. SC5->C5_FILIAL == SC6->C6_FILIAL .And. SC5->C5_NUM == SC6->C6_NUM
			
			If mv_par10 != 1 .And. oReport:Row() > 2426
				oReport:EndPage()//Fim da Página
				oReport:SetStartPage(.T.)//Nova Página
			EndIf
			If MV_PAR09 == 2 .And. !Empty(SB1->B1_SEGUM)
				oSec12:Cell("cSegum" ):Enable()
				oSec12:Cell("nUnsVen"):Enable()
				oSec12:Cell("cUniMed"):Disable()
				oSec12:Cell("nQuant" ):Disable()
			Else
				oSec12:Cell("cUniMed"):Enable()
				oSec12:Cell("nQuant" ):Enable()
				oSec12:Cell("cSegum" ):Disable()
				oSec12:Cell("nUnsVen"):Disable()
			EndIf
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Imposto do Item                                                         ³   
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If MV_PAR05 == 1				
				oSec12:Cell("nAliqIpi" ):SetValue(SC6->C6_IPI)// Aliq.ICMS
				If !Empty(SC5->C5_VALICSN) //optante do simples nacional
					oSec12:Cell("nAliqICSN" ):SetValue(GetMV("MV_ALICMSN"))//// Aliq.ICSN
					oSec12:Cell("nAliqIcm" ):Disable()					 
				Else
					oSec12:Cell("nAliqICSN"):Disable() 
					oSec12:Cell("nAliqIcm" ):SetValue(SC6->C6_PICM)// Aliq.ICMS			
				EndIf			
				oSec12:Cell("nValIpi" ):SetValue(SC6->C6_VALIPI)// Valor do IPI
				If MV_PAR11 == 2 .And. !Empty(SC6->C6_DESCALC)
					nValIpi:= CalcDesc(SC6->C6_DESCALC, SC6->C6_VALIPI)
					oSec12:Cell("nValIpi" ):SetValue(nValIpi)// Valor do IPI
				EndIf
				
				nTotalIpi += nValIpi
			Else
				oSec12:Cell("nAliqICSN"):Disable() 
				oSec12:Cell("nAliqIpi" ):Disable()
				oSec12:Cell("nAliqIcm" ):Disable()
				oSec12:Cell("nValIpi"  ):Disable()				
			EndIf			
			
			If MV_PAR11 == 2 .And. !Empty(SC6->C6_DESCALC)
				nValIpi:= CalcDesc(SC6->C6_DESCALC, SC6->C6_VALIPI)
				oSec12:Cell("nPrcUni" ):SetValue(CalcDesc(SC6->C6_DESCALC, SC6->C6_PRCUNI))	
				oSec12:Cell("nTotMerc"):SetValue(CalcDesc(SC6->C6_DESCALC, C6_TOTAL))
				nBaseICMS  += CalcDesc(SC6->C6_DESCALC, SC6->C6_BASEICM)
				nBaseIcsn  += CalcDesc(SC6->C6_DESCALC, SC6->C6_BASICSN)
				nValIcsn   += CalcDesc(SC6->C6_DESCALC, SC6->C6_VALICSN)
				nValIcm    += CalcDesc(SC6->C6_DESCALC, SC6->C6_VALICM)	
				nBasIcmRet += CalcDesc(SC6->C6_DESCALC, SC6->C6_BRICMS)
				nValIcmRet += CalcDesc(SC6->C6_DESCALC, SC6->C6_ICMSRET)			
			EndIf
			oSec12:PrintLine()

			//Nao imprime a imagem no excel
			If oReport:nDevice <> 4
				If MV_PAR10 == 1 
					oSec121:Disable()
				ElseIf MV_PAR10 == 2 .And. !Empty(Posicione("SB1",1,SC6->C6_CODPROD,"B1_BITMAP"))
					oSec121:Cell("cImagem"):SetValue(oReport:SayBitMap(oReport:Row(),95, Posicione("SB1",1,SC6->C6_CODPROD,"B1_BITMAP"),170,170))
					oReport:SkipLine(5)
				ElseIf !Empty(Posicione("SB1",1,SC6->C6_CODPROD,"B1_BITMAP"))
					oSec121:Cell("cImagem"):SetValue(oReport:SayBitMap(oReport:Row(),95, Posicione("SB1",1,SC6->C6_CODPROD,"B1_BITMAP"),700,700))
					oReport:SkipLine(25)
				EndIf

				oSec121:PrintLine()
			EndIf

			//Verifica o proximo registro para imprimir o valor total e a mensagem padrao no final
			//do Pedido
			SC6->(DbSkip(+1))
			If  SC5->C5_FILIAL <> SC6->C6_FILIAL .Or. SC5->C5_NUM <> SC6->C6_NUM	
				lTotal := .T.
			EndIf
			SC6->(DbSkip(-1))
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Mensagem da NOTA                                     ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			oSec13:Enable()
			oSec13:Init()	
			If  lTotal
				oSec13:SetRelation({|| xFilial("SC5")+SC6->C6_NUM},"SC5",1,.F.)
				oSec13:Cell("cMenPad1" ):SetValue(Alltrim(Formula(RetVal("SC5","C5_MENPAD1"))))
				oSec13:Cell("cMenPad2" ):SetValue(Alltrim(Formula(RetVal("SC5","C5_MENPAD2"))))
				oSec13:Cell("cMenPad3" ):SetValue(Alltrim(Formula(RetVal("SC5","C5_MENPAD3"))))
				oSec13:Cell("cMenPad4" ):SetValue(Alltrim(Formula(RetVal("SC5","C5_MENPAD4"))))
				oSec13:Cell("cMenPad5" ):SetValue(Alltrim(Formula(RetVal("SC5","C5_MENPAD5"))))
			Else
				oSec13:Disable()			
			EndIf
			
			If MV_PAR11 == 2 .AND. !Empty(SC6->C6_DESCALC)
				nMerc += CalcDesc(SC6->C6_DESCALC, C6_TOTAL) + nValIpi
				If POSICIONE("SF4", 1, SC6->C6_TES,"F4_AGREG")	== "I"
					nTotalBrut += nMerc + nValIcm
				ElseIf POSICIONE("SF4", 1, SC6->C6_TES,"F4_AGREG")	== "N"
					nTotalBrut += nValIcm
				EndIf 	
				oSec13:Cell("nValTotal"):SetValue(nTotalBrut)
			EndIf
			
			oSec13:PrintLine()
			oSec13:Finish()

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Total Pedido                                         ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
			If  lTotal
				oSec14:Init()
				oSec14:SetRelation({|| xFilial("SC5")+SC5->C5_NUM},"SC5",1,.T.)		
				oReport:ThinLine()
								
				If SC5->C5_STATUS $ '7/8'
					oSec14:Cell("cOrcamento"):Enable()
					oSec14:Cell("cPedido"   ):Disable()
				Else
					oSec14:Cell("cPedido"   ):Enable()
					oSec14:Cell("cOrcamento"):Disable()		 
				EndIf
				
				If MV_PAR11 == 2 .and. !Empty(SC6->C6_DESCALC)
					oSec14:Cell("nValMerc"):SetValue(nMerc-nValIpi)
					oSec14:Cell("nValIPI"):SetValue(nTotalIpi)
					oSec14:Cell("nBaseICMS"):SetValue(nBaseICMS)
					oSec14:Cell("nBasIcmRet"):SetValue(nBasIcmRet)
					oSec14:Cell("nValIcmRet"):SetValue(nValIcmRet)		
				Else
					oSec14:Cell("nValMerc" ):SetValue(SC5->C5_VALMERC)
					oSec14:Cell("nValDesc" ):SetValue(SC5->C5_VALDESC)			
				EndIf
				
				If MV_PAR05 == 2
					oSec14:Cell("nBaseICMS" ):Disable()
					oSec14:Cell("nValorICMS"):Disable()
					oSec14:Cell("nBasIcmRet"):Disable()
					oSec14:Cell("nValIcmRet"):Disable()
					oSec14:Cell("nValIPI"   ):Disable()
				EndIf					
				
				If MV_PAR11 == 2 .and. !Empty(SC6->C6_DESCALC)
					If !Empty(SC5->C5_VALICSN) //optante do simples nacional
						oSec14:Cell("nValorICMS" ):SetValue(nValIcsn)
					Else
						oSec14:Cell("nValorICMS" ):SetValue(nValIcm)
					EndIf
				Else
					If !Empty(SC5->C5_VALICSN) //optante do simples nacional
						oSec14:Cell("nValorICMS" ):SetValue(SC5->C5_VALICSN)
					Else
						oSec14:Cell("nValorICMS" ):SetValue(SC5->C5_VALICM)
					EndIf
				EndIf
				
				If MV_PAR11 == 2 .And. !Empty(SC6->C6_DESCALC)
					nTotDesp  := SC5->(C5_FRETE + C5_DESPESA)
					oSec14:Cell("nValTot"):SetValue(nTotalBrut + nTotDesp - SC5->C5_VALDESC)
				EndIf
				If FindFunction("PtGetTheme") .AND. PtGetTheme() == 'FLY01'
					oSec14:Cell("cPedido"):SetValue("  " + SC5->C5_NUM)
				EndIf
				oSec14:PrintLine()
				oSec14:Finish()
			EndIf

			SC6->(DbSkip())
		EndDo
		oSec121:Finish()
		oSec12:Finish()
						
		lTotal := .F.
		nValTotal := 0	
		oReport:SkipLine(5)
	EndIf

	oReport:EndPage()//Fim da Página
	oReport:SetStartPage(.T.)//Nova Página
	
	SC5->(DbSkip())
EndDo

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³SmPrtCab  ºAutor  ³ David Moraes       º Data ³    02/03/12 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Cabeçalho customizado                                      º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function SmPrtCab()
Local aCabec     :={}
Local cChar	     := chr(160)  // caracter dummy para alinhamento do cabeçalho
Local aCadFil    := FWFilManut( cFilAnt )
Local cEmpresa   := AllTrim(aCadFil[3][1][1])
Local cEnd       := AllTrim(aCadFil[3][1][3])
Local cBairro    := AllTrim(aCadFil[3][1][9])
Local cCpf       := Alltrim(aCadFil[3][1][4])
Local cCidade    := AllTrim(aCadFil[3][1][7])+"/"+AllTrim(aCadFil[3][1][8])
Local cCep       := AllTrim(aCadFil[3][1][10])
Local cTel       := Alltrim(aCadFil[3][1][5])
Local cFax       := Alltrim(aCadFil[3][1][12])
Local cEmail     := Alltrim(POSICIONE("XX2",1,cFilAnt,"XX2_MAIL",.F.))
Local cInscEst   := Alltrim(aCadFil[3][1][11])
Local cStrCpf    := "CNPJ/CPF:" + cCpf +" INSC.EST.:" + cInscEst
Local cStrTelMai:= "Tel:" + cTel + " Fax:" + cFax +  " Email:" + cEmail
	            
aCabec:= {	    Replicate(cChar,15) + Space(1) + cEmpresa              +  cChar ,;
	            Replicate(cChar,15) + Space(1) + cEnd + "-" +cBairro  +  cChar,;
	            Replicate(cChar,15) + Space(1) + cCidade + "  CEP: " +cCep  +  cChar,;
	            Replicate(cChar,15) + Space(1) +  cStrCpf              +  cChar,;
	            Replicate(cChar,15) + Space(1) +  cStrTelMai           +  cChar ,;
	            " "} 

Return aCabec

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ PEDIMPRES ³ Autor ³ Paulo Carnelossi     ³ Data ³10.10.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Impressao do Pedido de Venda                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SMALLERP                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function  PEDIMPRES(lEnd, cRota)

Local nz
Local cCodNCM		:= " "
Local aIss			:= {}
Local lContinua 	:= .T.
Local aRefNCM		:= {"A","B","C","D","E","F","G","H","I","J","K","L","M","N","O","P","Q","R","S","T","U","V","X","Y","Z"}
Local cAliasCab		:= "SC5"
Local cAliasIt		:= "SC6"
Local cPrefixCab	:= "C5"
Local cPrefixIt		:= "C6"
Local aInfImps  	:= {}
Local aNCM         := {}
Local nI        	:= 0
Local nX 			:= 0
Local nCont 		:= 0
Local oSetPrint		:= GetObjPrinter()
Local cMsg          := ""
Local aMsg          := {} 
Local nNCM       := 1 //usado na função M4c150Ncm
Local aPVs       := LocPVs(cRota)
Local nValUnit   := 0
Local nValIpi    := 0
Local nValIcsn   := 0
Local nValIcm    := 0
Local nTotalIpi  := 0
Local nBaseICMS  := 0
Local nBaseIcsn  := 0
Local nBasIcmRet := 0
Local nValIcmRet := 0
Local nMerc      := 0
Local nValBrut   := 0
Local nTotDesp   := 0
Local lDescCalc  := .F.

Private cArray   := {}
Private aImpsInc := {0,0}
Private aImpsDisc:= {0,0}
Private nLin

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Seta as configuracoes da impressora                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oSetPrint:SendPrtInfo()

(cAliasCab)->(SetRegua(LastRec()))
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Seta a ordem utilizada no processamento              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SA1->(dbSetOrder(1))
SB1->(dbSetOrder(1))
(cAliasIt)->(dbSetOrder(1))

dbSelectArea(cAliasCab)
dbSetOrder(1)
dbSeek(xFilial(cAliasCab)+mv_par01,.T.)
While !Eof() .And. lContinua .And. RetVal(cAliasCab,cPrefixCab+"_NUM") <= mv_par02 .And. RetVal(cAliasCab,cPrefixCab+"_FILIAL") == xFilial(cAliasCab)
	
	IncRegua()
	If SC5->C5_EMISSAO < mv_par03 .Or. SC5->C5_EMISSAO > mv_par04
		(cAliasCab)->( DbSkip() )
		Loop
	EndIf
	
	If !Empty(cRota)
    	If aScan(aPVs, SC5->C5_NUM) == 0
    		SC5->( dbSkip() )
    		Loop
    	EndIf
    EndIf
	
	aNCM := {}
	aIss := {}
    aImpsInc := {0,0}
    aImpsDisc:= {0,0}	
    cDescCFOP:= ""
	SA1->(dbSeek(xFilial("SA1")+RetVal(cAliasCab,cPrefixCab+"_PESSOA")))
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Posiciona no primeiro item da Pedido de Venda        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	(cAliasIt)->(dbSeek(xFilial(cAliasIt)+RetVal(cAliasCab,cPrefixCab+"_NUM")))
	
	SF4->(dbSeek(xFilial("SF4")+RetVal(cAliasIt,cPrefixIt+"_TES")))
	If lEnd
		@ 00,01 PSAY STR0002 //"** CANCELADO PELO OPERADOR **"
		lContinua := .F.
		Exit
	EndIf
	
	Cabecalho(cAliasCab, cPrefixCab)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Inicia a impressao dos itens do Pedido Venda         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea(cAliasIt)
	dbSetOrder(1)
	dbSeek(xFilial(cAliasIt)+RetVal(cAliasCab,cPrefixCab+"_NUM"))
	nValIpi    := 0
	nValIcsn   := 0
	nValIcm    := 0
	nTotalIpi  := 0
	nBaseICMS  := 0
	nBaseIcsn  := 0
	nBasIcmRet := 0
	nValIcmRet := 0
	nMerc      := 0
	While !Eof() .And. lContinua .And. RetVal(cAliasCab,cPrefixCab+"_NUM") == RetVal(cAliasIt,cPrefixIt+"_NUM") .And. ;
										RetVal(cAliasIt,cPrefixIt+"_FILIAL") == xFilial(cAliasIt)
		If cPaisLoc == "BRA"								
		   aAdd(aIss,RetVal(cAliasIt,cPrefixIt+"_ALIQISS"))		
		EndIf   
		If lEnd
			@ 00,01 PSAY STR0002 //"** CANCELADO PELO OPERADOR **"
			lContinua := .F.
			Exit
		EndIf
		If nLin > 55
		   @ nLin+2,000 PSAY __PrtThinLine()
			@ nLin+3,003 PSAY Padl(STR0034, 77)                   // "Pedido Continua na Proxima Pagina"
  			@ nLin+4,000 PSAY __PrtThinLine()
			Cabecalho(cAliasCab, cPrefixCab)
		EndIf		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica o codigo da NCM para impressao              ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		M4c150Ncm(aNCM,aRefNCM,@nNCM)
		
		If mv_par08 == 1 //Imprime Auxiliar
			aDescPro := QuebraTexto(SC6->C6_DESCRI+" "+SB1->B1_DESCAUX, 19, Space(1))
		Else
			aDescPro := QuebraTexto(SC6->C6_DESCRI, 19, Space(1))		
		EndIf

		@ nLin,003  PSAY RetVal(cAliasIt,cPrefixIt+"_CODPROD") // CODIGO PRODUTO
		@ nLin,019  PSAY aDescPro[1]			// Descricao do Produto
		@ nLin,039 - Len(cCodNCM) PSAY cCodNCM				// Codigo da NCM
		If MV_PAR09 == 2 .And. !Empty(SB1->B1_SEGUM)
			@ nLin,041  PSAY AllTrim(RetVal(cAliasIt,cPrefixIt+"_SEGUM")) //UNIDADE MEDIDA
		   	@ nLin,045  PSAY RetVal(cAliasIt,cPrefixIt+"_UNSVEN") Picture "@E 99,999.99" // Quantidade
		
			If SB1->B1_TIPCONV == "M"	
				If MV_PAR11 == 1 .Or. Empty(SC6->C6_DESCALC)
					nValUnit:= RetVal(cAliasIt,cPrefixIt+"_PRCUNI")/SB1->B1_CONV                              
					@ nLin,054  PSAY nValUnit Picture "@E 999,999.99999" // Preco Unitario
				Else
					nValUnit:= CalcDesc(SC6->C6_DESCALC, RetVal(cAliasIt,cPrefixIt+"_PRCUNI")/SB1->B1_CONV)                              
					@ nLin,054  PSAY nValUnit Picture "@E 999,999.99999" // Preco Unitario
				EndIf
			Else
				If MV_PAR11 == 1 .Or. Empty(SC6->C6_DESCALC)
					nValUnit:= RetVal(cAliasIt,cPrefixIt+"_PRCUNI")*SB1->B1_CONV
					@ nLin,054  PSAY nValUnit Picture "@E 999,999.99999" // Preco Unitario
				Else
					nValUnit:= CalcDesc(SC6->C6_DESCALC, RetVal(cAliasIt,cPrefixIt+"_PRCUNI")*SB1->B1_CONV)
					@ nLin,054  PSAY nValUnit Picture "@E 999,999.99999" // Preco Unitario
				EndIf
			EndIf			
		Else
			@ nLin,041  PSAY RetVal(cAliasIt,cPrefixIt+"_CODUM") //UNIDADE MEDIDA
			@ nLin,045  PSAY RetVal(cAliasIt,cPrefixIt+"_QUANT") Picture "@E 99,999.99" // Quantidade
			If MV_PAR11 == 1 .Or. Empty(SC6->C6_DESCALC)
				nValUnit:= RetVal(cAliasIt,cPrefixIt+"_PRCUNI")
				@ nLin,054  PSAY nValUnit Picture "@E 999,999.99999" // Preco Unitario
			Else
				nValUnit:= CalcDesc(SC6->C6_DESCALC, RetVal(cAliasIt,cPrefixIt+"_PRCUNI"))
				@ nLin,054  PSAY nValUnit Picture "@E 999,999.99999" // Preco Unitario
			EndIf	
		EndIf
		
		If MV_PAR11 == 1 .Or. Empty(SC6->C6_DESCALC)
			nTotal:= RetVal(cAliasIt,cPrefixIt+"_TOTAL")
			@ nLin,067  PSAY nTotal Picture "@E 99,999,999.99" // Total da mercadoria
		Else
			nTotal:= CalcDesc(SC6->C6_DESCALC, RetVal(cAliasIt,cPrefixIt+"_TOTAL"))
			@ nLin,067  PSAY nTotal Picture "@E 99,999,999.99" // Total da mercadoria
		EndIf
	
		If Len(aDescPro) > 1
			nLin++
			@ nLin,019  PSAY aDescPro[2]
		EndIf	
		
		If cPaisLoc == "BRA"
		   If mv_par05 == 1
		      nLin += If(Len(aDescPro) > 1 , 0, 1)
				@ nLin,052  PSAY RetVal(cAliasIt,cPrefixIt+"_IPI") Picture "99"  // Aliq. IPI
				If !Empty(SC5->C5_VALICSN) //optante do simples nacional
					@ nLin,064  PSAY GetMV("MV_ALICMSN") Picture "@E" // Aliq.ICSN
				Else 
					@ nLin,064  PSAY RetVal(cAliasIt,cPrefixIt+"_PICM") Picture "99" // Aliq.ICMS
				EndIf
				If MV_PAR11 == 1 .Or. Empty(SC6->C6_DESCALC)
					nValIPI:= RetVal(cAliasIt,cPrefixIt+"_VALIPI")
					@ nLin,068  PSAY nValIPI Picture "@E 9,999,999.99" // Valor do IPI
				Else
					nValIPI:= CalcDesc(SC6->C6_DESCALC, RetVal(cAliasIt,cPrefixIt+"_VALIPI"))
					@ nLin,068  PSAY nValIPI Picture "@E 9,999,999.99" // Valor do IPI
				EndIf
			EndIf
			If MV_PAR11 == 2 .And. !Empty(SC6->C6_DESCALC)
				nValIPI:= CalcDesc(SC6->C6_DESCALC, RetVal(cAliasIt,cPrefixIt+"_VALIPI"))
				nBaseICMS  += CalcDesc(SC6->C6_DESCALC, RetVal(cAliasIt,cPrefixIt+"_BASEICM"))
				nBaseIcsn  += CalcDesc(SC6->C6_DESCALC, RetVal(cAliasIt,cPrefixIt+"_BASICSN"))
				nValIcsn   += CalcDesc(SC6->C6_DESCALC, RetVal(cAliasIt,cPrefixIt+"_VALICSN"))
				nValIcm    += CalcDesc(SC6->C6_DESCALC, RetVal(cAliasIt,cPrefixIt+"_VALICM"))	
				nBasIcmRet += CalcDesc(SC6->C6_DESCALC, RetVal(cAliasIt,cPrefixIt+"_BRICMS"))
				nValIcmRet += CalcDesc(SC6->C6_DESCALC, RetVal(cAliasIt,cPrefixIt+"_ICMSRET"))
				nTotalIPI  += nValIPI
				nMerc      += nTotal + nValIpi
				If POSICIONE("SF4", 1, SC6->C6_TES,"F4_AGREG")	== "I"
					nValBrut:= CalcDesc(SC6->C6_DESCALC, C6_TOTAL) + nValIpi + nValIcm
				ElseIf POSICIONE("SF4", 1, SC6->C6_TES,"F4_AGREG")	== "N"
					nValBrut:= nValIcm
				EndIf 	
			EndIf			
			nLin++
			
			For nX := 3 TO Len(aDescPro)
				@ nLin,019  PSAY aDescPro[nX]
				nLin++
					If mv_par08 == 1 //Imprime Auxiliar
					If nLin > 55
						@ nLin+2,000 PSAY __PrtThinLine()
						@ nLin+3,003 PSAY Padl(STR0034, 77)                   // "Pedido Continua na Proxima Pagina"
				  		@ nLin+4,000 PSAY __PrtThinLine()
						Cabecalho(cAliasCab, cPrefixCab)
					EndIf	
				EndIf
			Next
		Else 
			aInfImps := TesImpInf(&(cPrefixIt+"_TES"))
			For nI := 1 To Len(aInfImps)
				cArray   := If(aInfImps[nI][2]=="1","aImpsDisc","aImpsInc")
				If MV_PAR11 == 1 .Or. Empty(SC6->C6_DESCALC)
					&(cArray)[01] += RetVal(cAliasIt,cPrefixIt+"_BASIMP"+aInfImps[nI][5])
					&(cArray)[02] += RetVal(cAliasIt,cPrefixIt+"_VALIMP"+aInfImps[nI][5])
				Else
					&(cArray)[01] += CalcDesc(SC6->C6_DESCALC, RetVal(cAliasIt,cPrefixIt+"_BASIMP"+aInfImps[nI][5]))
					&(cArray)[02] += CalcDesc(SC6->C6_DESCALC, RetVal(cAliasIt,cPrefixIt+"_VALIMP"+aInfImps[nI][5]))
				EndIf
				If RetVal(cAliasIt,cPrefixIt+"_VALIMP"+aInfImps[nI][5]) > 0
					nLin++	
					@ nLin,019  PSAY aInfImps[nI][1]
					If(aInfImps[nI][2]=="1")
						@ nLin,047  PSAY RetVal(cAliasIt,cPrefixIt+"_ALQIMP"+aInfImps[nI][5]) Picture PesqPict("SD1","D1_ALQIMP1")  // Aliq. Imposto Discriminado
						If MV_PAR11 == 1 .Or. Empty(SC6->C6_DESCALC)
							nValIPI:= RetVal(cAliasIt,cPrefixIt+"_VALIMP"+aInfImps[nI][5])
							@ nLin,065  PSAY nValIPI Picture "@E 9,999,999.99" // Valor do Imposto Discriminado
						Else
							nValIPI:= CalcDesc(SC6->C6_DESCALC, RetVal(cAliasIt,cPrefixIt+"_VALIMP"+aInfImps[nI][5]))
							@ nLin,065  PSAY nTotalIPI Picture "@E 9,999,999.99" // Valor do Imposto Discriminado
						EndIf
					Else
						@ nLin,052  PSAY RetVal(cAliasIt,cPrefixIt+"_ALQIMP"+aInfImps[nI][5]) Picture PesqPict("SD1","D1_ALQIMP1") // Aliq.Imposto Incluido
					EndIf
				EndIf
			Next nI
			nLin := nLin + 2			
		EndIf
		If !Empty(SC6->C6_DESCALC)
			lDescCalc:= .T.
		EndIf
		dbSelectArea(cAliasIt)
		dbSkip()
	End
	If nLin > 34
		@ nLin+2,000 PSAY __PrtThinLine()
		@ nLin+3,003 PSAY Padl(STR0034, 77)                   // "Pedido Continua na Proxima Pagina"
  		@ nLin+4,000 PSAY __PrtThinLine()
		Cabecalho(cAliasCab, cPrefixCab)
	EndIf		
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Imprime a mensagem na Nota Fiscal ( Saida )          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If	Empty(aIss) .or.	cPaisLoc <> "BRA"
		@ 34,003 PSAY UPPER(SUBSTR(RetVal(cAliasCab,cPrefixCab+"_MENNOTA"),1,150))
		@ 35,003 PSAY UPPER(SUBSTR(RetVal(cAliasCab,cPrefixCab+"_MENNOTA"),151,150))
		@ 36,003 PSAY UPPER(SUBSTR(RetVal(cAliasCab,cPrefixCab+"_MENNOTA"),301,150))
	EndIf

	If !Empty(aIss) 
		cMsg := RetVal(cAliasCab,cPrefixCab+"_MENNOTA")

		If !Empty(RetVal(cAliasCab,cPrefixCab+"_MENPAD1"))
			cMsg += " " + Formula(RetVal(cAliasCab,cPrefixCab+"_MENPAD1"))
		EndIf
		
		If !Empty(RetVal(cAliasCab,cPrefixCab+"_MENPAD2"))
			cMsg += " " + Formula(RetVal(cAliasCab,cPrefixCab+"_MENPAD2"))
		EndIf
		
		If !Empty(RetVal(cAliasCab,cPrefixCab+"_MENPAD3"))
			cMsg += " " + Formula(RetVal(cAliasCab,cPrefixCab+"_MENPAD3"))
		EndIf

		If !Empty(RetVal(cAliasCab,cPrefixCab+"_MENPAD4"))
			cMsg += " " + Formula(RetVal(cAliasCab,cPrefixCab+"_MENPAD4"))
		EndIf
		
		If !Empty(RetVal(cAliasCab,cPrefixCab+"_MENPAD5"))
			cMsg += " " + Formula(RetVal(cAliasCab,cPrefixCab+"_MENPAD5"))
		EndIf
		
		aMsg := QuebraTexto(cMsg, 75, Space(1))
		
		If nLin < 43 - Len(aMsg)
			nLin := 43 - Len(aMsg)
		EndIf
		
		For nI := 1 to Len(aMsg)
			@ nLin,003 PSAY UPPER(aMsg[nI])			
			
			nLin++
			If nLin > 43
				@ nLin+2,000 PSAY __PrtThinLine()
				@ nLin+3,003 PSAY Padl(STR0034, 77)                   // "Pedido Continua na Proxima Pagina"
		  		@ nLin+4,000 PSAY __PrtThinLine()
				Cabecalho(cAliasCab, cPrefixCab)
			EndIf
		Next nI

		If MV_PAR11 == 1 .Or. !lDescCalc
			@ 44,045 PSAY STR0025+Transform(RetVal(cAliasCab,cPrefixCab+"_VALBRUT"),"@E 999,999,999.99")// Valor do Servico
		Else
			@ 44,045 PSAY STR0025+Transform(nValBrut, "@E 999,999,999.99")// Valor do Servico
		EndIf
	EndIf

	If cPaisLoc == "BRA" .And. mv_par05 == 1
			If MV_PAR11 == 1 .Or. Empty(SC6->C6_DESCALC)
				@ 47,003  PSAY STR0026+Transform(RetVal(cAliasCab,cPrefixCab+"_BASEICM"), "@E 999,999,999.99")  //  "Base ICMS: "
			Else
				@ 47,003  PSAY STR0026+Transform(nBaseICMS, "@E 999,999,999.99")  //  "Base ICMS: "
			EndIf
 		If !Empty(SC5->C5_VALICSN) //optante do simples nacional
			If MV_PAR11 == 1 .Or. !lDescCalc
				@ 47,045  PSAY STR0027+Transform(RetVal(cAliasCab,cPrefixCab+"_VALICSN"), "@E 999,999,999.99")  //  "Valor ICSN: "
			Else
				@ 47,045  PSAY STR0027+Transform(nValIcsn, "@E 999,999,999.99")  //  "Valor ICSN: "
			EndIf
		Else
			If MV_PAR11 == 1 .Or. !lDescCalc
				@ 47,045  PSAY STR0027+Transform(RetVal(cAliasCab,cPrefixCab+"_VALICM"), "@E 999,999,999.99")  //  "Valor ICMS: "
			Else
				@ 47,045  PSAY STR0027+Transform(nValIcm, "@E 999,999,999.99")  //  "Valor ICMS: "
			EndIf
		EndIf
		If MV_PAR11 == 1 .Or. !lDescCalc
			@ 48,003  PSAY STR0028+Transform(RetVal(cAliasCab,cPrefixCab+"_BRICMS"), "@E 999,999,999.99")  // "Base ICMS Retido: "
			@ 48,045  PSAY STR0029+Transform(RetVal(cAliasCab,cPrefixCab+"_ICMSRET"),"@E 999,999,999.99")  //  "Valor ICMS Retido: "
		Else
			@ 48,003  PSAY STR0028+Transform(nBasIcmRet, "@E 999,999,999.99")  // "Base ICMS Retido: "
			@ 48,045  PSAY STR0029+Transform(nValIcmRet, "@E 999,999,999.99")  //  "Valor ICMS Retido: "
		EndIf
	EndIf
	If MV_PAR11 == 1 .Or. !lDescCalc
		@ 49,003 PSAY STR0030 + Transform(RetVal(cAliasCab,cPrefixCab+"_VALMERC"), "@E 999,999,999.99")  //  "Valor Mercadorias: "
	Else
		@ 49,003 PSAY STR0030 + Transform(nMerc-nTotalIPI, "@E 999,999,999.99")  //  "Valor Mercadorias: "
	EndIf
	@ 49,045 PSAY STR0040 + Transform(RetVal(cAliasCab,cPrefixCab+"_VALDESC"), "@E 999,999,999.99")  //  "Valor Descto. : "
	
	@ 50,003 PSAY STR0031 + Transform(RetVal(cAliasCab,cPrefixCab+"_FRETE"), "@E 999,999,999.99")  //  "Valor Frete: "
	@ 50,045 PSAY STR0043 + Transform(RetVal(cAliasCab,cPrefixCab+"_DESPESA"), "@E 999,999,999.99")  //  "Valor Descto. : "

	If cPaisLoc == "BRA"
		If mv_par05 == 1
			If MV_PAR11 == 1 .Or. !lDescCalc
				@ 51,003  PSAY STR0032+Transform(RetVal(cAliasCab,cPrefixCab+"_VALIPI"), "@E 999,999,999.99")  //  "Valor IPI: "
			Else
				@ 51,003  PSAY STR0032+Transform(nTotalIPI, "@E 999,999,999.99")  //  "Valor IPI: "
			EndIf
		EndIf	
	    If MV_PAR11 == 1 .Or. !lDescCalc
	   		@ 52,045  PSAY STR0025+Transform(RetVal(cAliasCab,cPrefixCab+"_VALBRUT"), "@E 999,999,999.99") //  "Valor Total: "		
		Else
			nTotDesp  := SC5->(C5_FRETE + C5_DESPESA)
			@ 52,045  PSAY STR0025+Transform(nValBrut + nTotDesp, "@E 999,999,999.99") //  "Valor Total: "		
		EndIf
	Else 
		@ 51,003  PSAY STR0039+Transform(aImpsDisc[2],"@E 999,999,999.99")  // Total Imp. Discr.:
		@ 52,003  PSAY STR0038+Transform(aImpsInc[2],"@E 999,999,999.99")   // Valor Imp. Incl.:		
	    @ 53,003  PSAY Padl(STR0025+Transform(RetVal(cAliasCab,cPrefixCab+"_VALBRUT"), "@E 999,999,999.99"),77)  //  "Valor Total: "				
	EndIf
	nLin := 55	
	If !Empty(aNCM)
		If Len(aNCM) > 3
			@ nLin+2,000 PSAY __PrtThinLine()
			@ nLin+3,003 PSAY Padl(STR0034, 77)                   // "Pedido Continua na Proxima Pagina"
			@ nLin+4,000 PSAY __PrtThinLine()
			nLin := CabNCM(cAliasCab, cPrefixCab)
		Else
			@ nLin,003 PSAY STR0033 //"Classificacao Fiscal"
			nLin++         
		EndIf
		For nCont := 1 to Len(aNCM) Step 3
			nCol := 7 - Len( aNCM[nCont][1] )
			@ nLin, nCol   PSAY aNCM[nCont][1] + " -"
		    nCol+=8 
		    @ nLin, nCol  PSAY Transform(aNCM[nCont][2],"@R 9999.99.99")   
		    nCol+=11                                                                                      
			If nCont+1 <= Len(aNCM)
			   nCol+=5
			   @ nLin, nCol   PSAY aNCM[nCont+1][1] + " -"
			   nCol += 8
			   @ nLin, nCol PSAY Transform(aNCM[nCont+1][2],"@R 9999.99.99")
			   nCol+=11
			EndIf
			
			If nCont+2 <= Len(aNCM)
			   nCol+=5
			   @ nLin, nCol   PSAY aNCM[nCont+2][1] + " -"
			   nCol+=8
			   @ nLin, nCol PSAY Transform(aNCM[nCont+2][2],"@R 9999.99.99")
			EndIf
			nLin++                 
		Next
	EndIf

   @ nLin+2,000 PSAY __PrtThinLine()
	@ nLin+3,003 PSAY Padl(Iif(RetVal(cAliasCab,cPrefixCab+"_STATUS") $ '7/8',STR0041,STR0003)+RetVal(cAliasCab,cPrefixCab+"_NUM"), 77)                   // "Pedido de Venda: "
   @ nLin+4,000 PSAY __PrtThinLine()
    
/*  
	@ nLin+5,000 PSAY "0123456789"+"0123456789"+"0123456789"+"0123456789"+"0123456789"+"0123456789"+"0123456789"+"0123456789"
   @ nLin+6,000 PSAY "0         "+"1         "+"2         "+"3         "+"4         "+"5         "+"6         "+"7         " 
*/
    
	dbSelectArea(cAliasCab)
	dbSkip()
End

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ Cabecalho ³ Autor ³ Paulo Carnelossi     ³ Data ³10.10.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Impressao do Cabeçalho                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SMALLERP                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function Cabecalho(cAliasCab, cPrefixCab)
Local aArea      := GetArea()
Local cCab1, cCab2
Local cDescCNPJ  := FieldDic("A1_CGC",SD_FTITLE,"SA1")
Local lDescCalc  
Local nValDup    := 0
Local nParcela   := 0
Local nValue     := 0
local nItemDesp

If Empty(cDescCFOP)
	cDescCFOP:=FDescCfIt("SC6",xFilial("SC5")+RetVal(cAliasCab,cPrefixCab+"_NUM"),"SC6->C6_FILIAL+SC6->C6_NUM",81,2)
EndIf

nLin := 0
			
If mv_par06 == 1
	nLin++
	aCadFil := FWFilManut( cFilAnt )
	@ nLin, 000 PSay PadC(AllTrim(aCadFil[3][1][1]),80)
	nlin++
	@ nLin, 000 PSay PadC(AllTrim(aCadFil[3][1][3])+" "+;
								 AllTrim(aCadFil[3][1][9]),80)
	nlin++
	@ nLin, 000 PSay PadC(AllTrim(aCadFil[3][1][7])+"/"+;
								 AllTrim(aCadFil[3][1][8])+" "+;
								 AllTrim("CEP: "+aCadFil[3][1][10]),80)
	nlin++
	@ nLin, 000 PSay PadC(AllTrim("CNPJ/CPF: "+aCadFil[3][1][4])+" "+"INSC.EST.: "+aCadFil[3][1][11],80)
	nlin++
	@ nLin, 000 PSay PadC(AllTrim("TEL: "+aCadFil[3][1][5])+" "+AllTrim("FAX: "+aCadFil[3][1][12])+" "+AllTrim("EMAIL: "+POSICIONE("XX2",1,cFilAnt,"XX2_MAIL",.F.)),80)
	nlin++
EndIf

@ nLin+01, 000 PSay __PrtThinLine()
@ nLin+02, 000 PSAY Iif(RetVal(cAliasCab,cPrefixCab+"_STATUS") $ '7/8',STR0041,STR0003)+RetVal(cAliasCab,cPrefixCab+"_NUM")	//  "Pedido de Venda: "
@ nLin+02, 050 PSAY STR0004+DTOC(RetVal(cAliasCab,cPrefixCab+"_EMISSAO"))	// "Emissao: "
                                                                                                       
@ nLin+03, 000 PSAY STR0005
@ nLin+04, 000 PSAY cDescCFOP//SF4->F4_DESCRI							//  "Class. Fiscal: "
//@ nLin+04, 050 PSAY SF4->F4_CF Picture PesqPict("SF4","F4_CF")	// Codigo da Natureza de Operacao

@ nLin+06, 000 PSAY STR0006+SubStr(SA1->A1_NOME	,1,60)					// "Razao Social: "
@ nLin+07, 000 PSAY STR0007+SA1->A1_END									// "Endereco: "
@ nLin+08, 000 PSAY STR0042+SA1->A1_BAIRRO						// "Bairro: "
@ nLin+09, 000 PSAY STR0008+SA1->A1_MUN                         //  "Cidade: "
@ nLin+09, 050 PSAY STR0009+Transform(SA1->A1_EST, PesqPict("SA1","A1_EST")) //  "UF: "
@ nLin+10, 000 PSAY STR0010+Transform(SA1->A1_CEP, PesqPict("SA1","A1_CEP"))  // "Cep: "
@ nLin+10, 050 PSAY STR0011+Transform(SA1->A1_FONE, PesqPict("SA1","A1_FONE")) //  "Telefone: "

@ nLin+11, 000 PSAY cDescCNPJ+": "+ Transform(SmJustDig(SA1->A1_CGC), SmDocPict(SA1->A1_TPCGC))//  "CNPJ"/CPF
If cPaisLoc == "BRA"
   @ nLin+11, 050 PSAY STR0013+Transform(SA1->A1_INSCR, PesqPict("SA1","A1_INSCR"))	//  "Inscr.Est.: "
EndIf

If !EMPTY(SC5->C5_Transp)
	@ nLin+12,  000 PSAY STR0044+SubStr(Posicione("SA1",1,SC5->C5_TRANSP,"A1_NOME"),1,60)	// "Transportadora:
	nLin++
EndIf
@ nLin+12,  000 PSAY STR0090+": "+SC5->C5_COND + " - " + Posicione("SE6",1,SC5->C5_COND,"E6_DESCRI") // Condição de Pagamento
@ nLin+12,  050 PSAY STR0089+": "+Iif(SC5->C5_TPFRETE == "1","CIF",Iif(SC5->C5_TPFRETE == "2","FOB","")) // Tipo Frete

If SC5->C5_STATUS $ '4/A'
	@ nLin+14,  000 PSAY STR0093+": "+"BLOQUEADO" // "Situação do pedido:"
EndIf

@ nLin+16,000 PSay __PrtThinLine()
nLin+=17

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Impressao das Previsoes de Duplicatas  			     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

nValDup   := 0
If SC6->(DbSeek(xFilial("SC6")+SC5->C5_NUM))
	While SC6->(!Eof()) .And. SC6->C6_FILIAL == xFilial("SC6") .And. SC5->C5_NUM == SC6->C6_NUM
		nItemDesp := SC6->(C6_FRETE + C6_DESPESA)
		nValue := SC6->C6_BASEDUP - nItemDesp
		If !Empty(SC6->C6_DESCALC)//Condição pra ver se existe desconto calculado
			lDescCalc := .T.
			nValue := (CalcDesc(SC6->C6_DESCALC, nValue))
		EndIf
		nValDup += nValue + nItemDesp
		SC6->(dbSkip())
	EndDo
EndIf
	
DbSelectArea("SEA")
DbSetOrder(1)
DbSeek(xFilial("SEA")+SC5->C5_NUM)
If lDescCalc //Imprimir a mesma quantidade de duplicatas mas recalculando o valor das parcelas em cima de nValDup
	While !Eof()  .And. SEA->EA_FILIAL == xFilial("SEA") .And. SEA->EA_NUM ==	RetVal(cAliasCab,cPrefixCab+"_NUM")
		nParcela ++ 
		DbSkip()			
	EndDo
	nValDup:= nValDup / nParcela
	dbSelectArea("SEA")
	dbSetOrder(1)
	dbSeek(xFilial("SEA")+RetVal(cAliasCab,cPrefixCab+"_NUM"))
	@ nLin,07 PSAY STR0014 //"Duplicatas: "
	nLin++
	While !Eof() .And. SEA->EA_FILIAL == xFilial("SEA") .And. SEA->EA_NUM ==	RetVal(cAliasCab,cPrefixCab+"_NUM")
		@ nLin, 07 PSAY SEA->EA_NUM + "/" + SEA->EA_PARCELA
		@ nLin, 23 PSAY SEA->EA_VENCREA
		@ nLin, 38 PSAY nValDup Picture "@E 9,999,999.99"
		nLin++
		dbSelectArea("SEA")
		dbSkip()
	End		
Else
	If SF4->F4_DUPLIC = "1"
		dbSelectArea("SEA")
		dbSetOrder(1)
		dbSeek(xFilial("SEA")+RetVal(cAliasCab,cPrefixCab+"_NUM"))
		@ nLin,07 PSAY STR0014 //"Duplicatas: "
		nLin++
		While !Eof()  .And. SEA->EA_FILIAL == xFilial("SEA") .And. SEA->EA_NUM ==	RetVal(cAliasCab,cPrefixCab+"_NUM")
			@ nLin, 07 PSAY SEA->EA_NUM + "/" + SEA->EA_PARCELA
			@ nLin, 23 PSAY SEA->EA_VENCREA
			@ nLin, 38 PSAY SEA->EA_VALOR Picture "@E 9,999,999.99"
			nLin++
			dbSelectArea("SEA")
			dbSkip()
		End
	EndIf
EndIf

@ nLin,000 PSay __PrtThinLine()
nLin++
cCab1 := Padr(STR0015, LEN(SB1->B1_CODPROD))+SEPARADOR  //  "CODIGO"
cCab1 += Padr(STR0016, 17)+SEPARADOR  							// "DESCRICAO"
cCab1 += Padr(STR0017, 3)+SEPARADOR  							//  "NCM"
cCab1 += Padr(STR0018, 6)											//	 "UM"
cCab1 += Padl(STR0019, 7)											//  "QTDE"
cCab1 += Padl(STR0020, 13)											//  "PRC.UNIT."
cCab1 += Padl(STR0021, 13)											//  "PRC.TOTAL"

cCab2 := Space(LEN(SB1->B1_CODPROD)+20+3)
If cPaisLoc == "BRA"
   cCab2 += Padl(STR0022,14)+SEPARADOR								//	 "Aliq.IPI "
   cCab2 += Padl(STR0023,10)											//  "Aliq.ICMS"
   cCab2 += Padl(STR0024,14)											//  "Valor IPI"
Else
   cCab2 += Padl(STR0035,14)+SEPARADOR								    //"Aliq. Imposto"   
   cCab2 += Padl(STR0036,22)											//"Valor Imposto"   
EndIf   
@ nLin,003 PSAY cCab1
nLin++
   
If mv_par05 = 1
   @ nLin,003 PSAY cCab2
	nLin++
EndIf	

@ nLin,000 PSAY __PrtThinLine()
nLin++                                             

RestArea(aArea)
Return NIL

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³   RetVal   ³ Autor ³ Edson Maricate      ³ Data ³09.02.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Retorna o conteudo do campo.                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SMALLERP                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function RetVal(cAlias,cCampo)

Return (cAlias)->(FieldGet(FieldPos(cCampo)))

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M4C150NCM   ³ Autor ³David Moraes         ³ Data ³05/03/12  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Verifica o codigo da NCM para impressao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SMALLERP                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function M4c150Ncm(aNCM,aRefNCM,nNCM)
Local cCodNCM2  := ""
Local nPos		  := 0


SB1->(DbSeek(xFilial("SB1")+RetVal("SC6","C6_CODPROD")))
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica o codigo da NCM para impressao              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !Empty(SB1->B1_NCM)
	If (nz := aScan(aNCM,{|x|x[2]==SB1->B1_NCM})) > 0
		cCodNCM := aNCM[nz][1]
	Else
		If nNCM > 25
			If Len(cCodNCM2) == 0
				cCodNCM2 := cCodNCM2 + aRefNCM[1]
			ElseIf Len(cCodNCM2) == 1
				nPos     := aScan(aRefNCM,{|x|x == cCodNCM2 })
				cCodNCM2 := aRefNCM[nPos + 1]
			EndIf
			
			nNCM := 1
			cCodNCM := aRefNCM[nNCM]
		Else
			cCodNCM := aRefNCM[nNCM]
		EndIf
		cCodNCM := cCodNCM2 + cCodNCM
		aAdd(aNCM,{cCodNCM,SB1->B1_NCM})
		nNCM++
	EndIf
Else
	cCodNCM	:= " "
EndIf

Return aNCM

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³CabNCM      ³ Autor ³David Moraes         ³ Data ³05/03/12  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SMALLERP                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function CabNCM(cAliasCab, cPrefixCab)
Local cDescCNPJ  := FieldDic("A1_CGC",SD_FTITLE,"SA1")

If Empty(cDescCFOP)
	cDescCFOP:=FDescCfIt("SC6",xFilial("SC5")+RetVal(cAliasCab,cPrefixCab+"_NUM"),"SC6->C6_FILIAL+SC6->C6_NUM",81,2)
EndIf

nLin := 0
			
If mv_par06 == 1
	nLin++
	aCadFil := FWFilManut( cFilAnt )
	@ nLin, 000 PSay PadC(AllTrim(aCadFil[3][1][1]),80)
	nlin++
	@ nLin, 000 PSay PadC(AllTrim(aCadFil[3][1][3])+" "+;
								 AllTrim(aCadFil[3][1][9]),80)
	nlin++
	@ nLin, 000 PSay PadC(AllTrim(aCadFil[3][1][7])+"/"+;
								 AllTrim(aCadFil[3][1][8])+" "+;
								 AllTrim("CEP: "+aCadFil[3][1][10]),80)
	nlin++
	@ nLin, 000 PSay PadC(AllTrim("CNPJ/CPF: "+aCadFil[3][1][4])+" "+"INSC.EST.: "+aCadFil[3][1][11],80)
	nlin++
	@ nLin, 000 PSay PadC(AllTrim("TEL: "+aCadFil[3][1][5])+" "+AllTrim("FAX: "+aCadFil[3][1][12])+" "+AllTrim("EMAIL: "+POSICIONE("XX2",1,cFilAnt,"XX2_MAIL",.F.)),80)
	nlin++
EndIf

@ nLin+01, 000 PSay __PrtThinLine()
@ nLin+02, 000 PSAY Iif(RetVal(cAliasCab,cPrefixCab+"_STATUS") $ '7/8',STR0041,STR0003)+RetVal(cAliasCab,cPrefixCab+"_NUM")	//  "Pedido de Venda: "
@ nLin+02, 050 PSAY STR0004+DTOC(RetVal(cAliasCab,cPrefixCab+"_EMISSAO"))	// "Emissao: "
                                                                                                       
@ nLin+03, 000 PSAY STR0005
@ nLin+04, 000 PSAY cDescCFOP//SF4->F4_DESCRI							//  "Class. Fiscal: "
//@ nLin+04, 050 PSAY SF4->F4_CF Picture PesqPict("SF4","F4_CF")	// Codigo da Natureza de Operacao

@ nLin+06, 000 PSAY STR0006+SubStr(Posicione("SA1",1,SC5->C5_PESSOA,"A1_NOME"),1,60)// "Razao Social: "
@ nLin+07, 000 PSAY STR0007+SA1->A1_END									// "Endereco: "
@ nLin+08, 000 PSAY STR0042+SA1->A1_BAIRRO						// "Bairro: "
@ nLin+09, 000 PSAY STR0008+SA1->A1_MUN                         //  "Cidade: "
@ nLin+09, 050 PSAY STR0009+Transform(SA1->A1_EST, PesqPict("SA1","A1_EST")) //  "UF: "
@ nLin+10, 000 PSAY STR0010+Transform(SA1->A1_CEP, PesqPict("SA1","A1_CEP"))  // "Cep: "
@ nLin+10, 050 PSAY STR0011+Transform(SA1->A1_FONE, PesqPict("SA1","A1_FONE")) //  "Telefone: "

@ nLin+11, 000 PSAY cDescCNPJ+": "+ Transform(SmJustDig(SA1->A1_CGC), SmDocPict(SA1->A1_TPCGC))//  "CNPJ"/CPF
If cPaisLoc == "BRA"
   @ nLin+11, 050 PSAY STR0013+Transform(SA1->A1_INSCR, PesqPict("SA1","A1_INSCR"))	//  "Inscr.Est.: "
EndIf
@ nLin+12,000 PSay __PrtThinLine()
nLin+=13
@ nLin,003 PSAY STR0033 //"Classificacao Fiscal"
@ nLin+1,000 PSay __PrtThinLine()

Return (nLin+2)


//-------------------------------------------------------------------
/*/{Protheus.doc} VldRotImp
Valida a rotina informada no parâmetro MV_IMPPED para verificar
se é uma rotina válida.

@param cRotina, Tipo: CHARACTER rotina informada
@author Felipe Leno
@since 21/11/2012

/*/
//-------------------------------------------------------------------
Static Function VldRotImp(cRotina)
Local lRet     := .F.
Local aRotinas := {'SM4C090','SM4C091'} //Rotinas válidas
Local nI       := 1

cRotina := AllTrim(Upper(cRotina)) //Retira espaços e deixa maiúsculo para facilitar comparação
While nI<=Len(aRotinas) .And. !lRet
	//Verifica se é uma das rotinas válidas.
	If(cRotina==aRotinas[nI])
		lRet := .T.
	EndIf
	nI++
EndDo


Return lRet


//-------------------------------------------------------------------
/*/{Protheus.doc} LocPVs
@Define qual o intervalo de Pedidos de Venda devem ser impressos para
melhorar a performance da impressão 
@author Guilherme Spadaccia
@since 10/12/2013
/*/
//-------------------------------------------------------------------
Static Function LocPVs(cRota)
Local aRet   := {}

DbSelectArea("SZ2")
If DbSeek(xFilial("SZ2")+cRota)
	While !SZ2->(EOF()) .And. SZ2->Z2_CODROTA == cRota
		Aadd(aRet,SZ2->Z2_PEDVEND)
		
		SZ2->(DbSkip())
	EndDo
EndIf
aSort(aRet)
Return aSort(aRet)