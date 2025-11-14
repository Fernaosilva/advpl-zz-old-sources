#Include "PROTHEUS.CH"
#Include "SMPRTOS.CH"

Function SmPrtOs()                 

Local aAreaOld	  := GetArea() 
Local cPerg     := "SMPRTO"

Local aPerg     := {;
					{cPerg,"01","Imp. descri. aux.  ?","Imp. Descri. Aux.  ?","Imp. Descri. Aux.  ?","mv_ch1","N",1,0,0,"C","","mv_par01","Não","Não","Não","","","Sim","Sim","Sim","","","","","","","","","","","","","","","","",""},;
					{cPerg,"02","Imprimir end. alt. ?","Imprimir end. alt. ?","Imprimir end. alt. ?","mv_ch2","N",1,0,3,"C","","mv_par02","Cobrança","Cobrança","Cobrança","","","Entrega","Entrega","Entrega","","","Não","Não","Não","","","","","","","","","","","",""},;
					{cPerg,"03","Imprimir cabeçalho ?","Imprimir cabeçalho ?","Imprimir cabeçalho ?","mv_ch3","N",1,0,0,"C","","mv_par03","Não","Não","Não","","","Sim","Sim","Sim","","","","","","","","","","","","","","","","",""},;
					{cPerg,"04","Imp. Tab. Variaveis?","Imp. Tab. Variaveis?","Imp. Tab. Variaveis?","mv_ch4","N",1,0,0,"C","","mv_par04","Não","Não","Não","","","Sim","Sim","Sim","","","","","","","","","","","","","","","","",""}}

Private oPrtOS
         
CreateSX1(aPerg)
If Pergunte(cPerg,.T.)
	If FindFunction("TRepInUse") .And. TRepInUse()
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Interface de impressão                                                  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		oReport:= ReportDef(cPerg)
		oReport:PrintDialog()
	Else
		oPrtOS:= TMSPrinter():New(STR0001)//"Ordem de Serviço"
		oPrtOS:SetPortrait()
		RptStatus({|lEnd| ProcOS()},"Imprimindo O.S....")
		ProcOS()
	EndIf
EndIf

RestArea(aAreaOld)

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ReportDef ºAutor  ³David Moraes        º Data ³  10/02/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Definicao do objeto do relatorio personalizavel e das      º±±
±±º          ³ secoes que serao utilizadas                                º±±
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
Local oSec111
Local oSec2
Local oSubItem
Local oSecMemo

oReport:= TReport():New("SMPTROS","Ordem de Serviço",If(.F.,Nil,cPerg), {|oReport| ReportPrint(oReport)},STR0001,,,,,.F.)//"Ordem de Serviço"
oReport:SetPortrait()  //Define a orientação de página do relatório como retrato.
oReport:SetTotalInLine(.F.)//Define que o acumulador será impresso em linhas.
oReport:nFontBody  := 8 //Aumenta o tamanho da fonte
oReport:lParamPage := .F.//Não imprime os parametros

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Cabeçalho da OS                                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oSec1:= TRSection():New(oReport,STR0002,{"AB6"},)//"Cabeçalho da O.S."
oSec1:SetTotalInLine(.F.)

oSec1:SetLineStyle(.T.)

oSec1:SetBorder(2)//Define as bordas da célula - Tipo Numérico: 1-Superior,2-Inferior,3-Esquerda,4-Direita,5-Todas

TRCell():New(oSec1,"cOS"            ,"AB6",STR0008,PesqPict("AB6","AB6_NUMOS"   ),TamSX3("AB6_NUMOS" )[1]+50,/*lPixel*/,{||AB6->AB6_NUMOS})//"O.S."
TRCell():New(oSec1,"cEmiss"        ,"AB6",STR0009,PesqPict("AB6","AB6_EMISSA"  ),TamSX3("AB6_EMISSA")[1]+20,/*lPixel*/,{||DTOC(AB6->AB6_EMISSA)})//"Emissão"
TRCell():New(oSec1,"cHora"         ,"AB6",STR0010,PesqPict("AB6","AB6_HORA"    ),TamSX3("AB6_HORA")[1]  ,/*lPixel*/,{||AB6->AB6_HORA})//"Hora

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³"Dados do Cliente"                                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oSec11:= TRSection():New(oSec1,STR0003,{"SA1"},) //"Dados do Cliente"
oSec11:SetTotalInLine(.F.)

oSec11:SetLineStyle(.T.)

TRCell():New(oSec11,"cCliente"         ,"SA1",STR0011,PesqPict("SA1","A1_NOME"         ),TamSX3("A1_NOME" )[1]-30  ,/*lPixel*/,{|| Substr(AllTrim(SA1->A1_PESSOA)+" - "+AllTrim(SA1->A1_NOME),1,60)},,,,,,,,,)//"Cliente"
TRCell():New(oSec11,"cContato"         ,"SA1",STR0012,PesqPict("AB6","AB6_CONTAT"      ),23                          ,/*lPixel*/,{|| Substr(AB6->AB6_CONTAT,1,35)})//"Contato"	
oSec11:Cell("cContato"):SetCellBreak(.T.)
TRCell():New(oSec11,"cEndereco"        ,"SA1",STR0013,PesqPict("SA1","A1_END"          ),TamSX3("A1_END" )[1]+29   ,/*lPixel*/,{||})//"Endereço"
TRCell():New(oSec11,"cCidade"          ,"SA1",STR0014,PesqPict("SA1","A1_MUN"          ),TamSX3("A1_MUN" )[1]      ,/*lPixel*/,{|| AllTrim(SA1->A1_MUN)+"/"+AllTrim(SA1->A1_EST)})//"Cidade/Estado"
oSec11:Cell("cCidade"):SetCellBreak(.T.)
TRCell():New(oSec11,"cTel"             ,"SA1",STR0015,PesqPict("SA1","A1_FONE"         ),TamSX3("A1_FONE" )[1]+30   ,/*lPixel*/,{|| SA1->A1_FONE})//"Telefone"
TRCell():New(oSec11,"cCel"             ,"SA1",STR0016,PesqPict("SA1","A1_CELULAR"      ),TamSX3("A1_CELULAR")[1]+10 ,/*lPixel*/,{|| SA1->A1_CELULAR})//"Celular"
TRCell():New(oSec11,"cFax"             ,"SA1",STR0017,PesqPict("SA1","A1_FAX"          ),TamSX3("A1_FAX" )[1]       ,/*lPixel*/,{|| SA1->A1_FAX})//"Fax"
oSec11:Cell("cFax"):SetCellBreak(.T.)
TRCell():New(oSec11,"cEmail"          ,"SA1",STR0018,PesqPict("SA1","A1_EMAIL"        ),TamSX3("A1_EMAIL" )[1]     ,/*lPixel*/,{|| SA1->A1_EMAIL})//"Email"
oSec11:Cell("cEmail"):SetCellBreak(.T.)
TRCell():New(oSec11,"cConPag"          ,"SA1",STR0019,PesqPict("SE6","E6_DESCRI"      ),TamSX3("E6_DESCRI" )[1]+19,	/*lPixel*/,{|| SE6->E6_DESCRI})//"Cond.Pagamento"
TRCell():New(oSec11,"cTabela"          ,"SA1",STR0020,PesqPict("AB6","AB6_TABELA"     ),TamSX3("AB6_TABELA")[1]+23,/*lPixel*/,{|| AB6->AB6_TABELA})//"Tabela"
TRCell():New(oSec11,"cValor"           ,"SA1",STR0021,PesqPict("AB8","AB8_TOTAL"      ),TamSX3("AB8_TOTAL" )[1]    ,/*lPixel*/,)//"Valor Total"
oSec11:Cell("cValor"):SetCellBreak(.T.)

TRCell():New(oSec11,"cTabVar1"         ,"SA1",NomTabVar("01"),                                     ,150                              ,/*lPixel*/,{|| Alltrim(AB6->AB6_TVAR1) + " - " +;
																																		                       Alltrim(Posicione("SX5",1,"1001       " + AB6->AB6_TVAR1,"X5_DESCRI"))})//"cTabVar1"
oSec11:Cell("cTabVar1"):SetCellBreak(.T.)
																																	   
TRCell():New(oSec11,"cTabVar2"         ,"SA1",NomTabVar("02"),                                    ,150                              ,/*lPixel*/,{|| Alltrim(AB6->AB6_TVAR2) + " - " +;
																																		                      Alltrim(Posicione("SX5",1,"1002       " + AB6->AB6_TVAR2,"X5_DESCRI"))})//"cTabVar2"
oSec11:Cell("cTabVar2"):SetCellBreak(.T.)
																																		                    
TRCell():New(oSec11,"cTabVar3"         ,"SA1",NomTabVar("03"),                                    ,150                              ,/*lPixel*/,{|| Alltrim(AB6->AB6_TVAR3) + " - " +;
																																		                      Alltrim(Posicione("SX5",1,"1003       " + AB6->AB6_TVAR3,"X5_DESCRI"))})//"cTabVar3"
oSec11:Cell("cTabVar3"):SetCellBreak(.T.)

TRCell():New(oSec11,"cTabVar4"         ,"SA1",NomTabVar("04"),                                    ,150                             ,/*lPixel*/,{|| Alltrim(AB6->AB6_TVAR4) + " - " +;
																																     		                  Alltrim(Posicione("SX5",1,"1004       " + AB6->AB6_TVAR4,"X5_DESCRI"))})//"cTabVar4"
oSec11:Cell("cTabVar4"):SetCellBreak(.T.)

TRCell():New(oSec11,"cObserv"          ,"SA1",STR0022,PesqPict("AB6","AB6_OBS"         ),100      ,/*lPixel*/,{|| AB6->AB6_OBS},,.T.)//"Observação"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Atendente                                                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oSec111:= TRSection():New(oSec11,STR0004,{"AB6"},)//"Atendente"
oSec111:SetTotalInLine(.F.)

oSec111:SetLineStyle(.T.)

TRCell():New(oSec111,"cAdmin"          ,"AB6",STR0004,PesqPict("AB6","AB6_ATEND"       ),TamSX3("AB6_ATEND" )[1]    ,/*lPixel*/,{|| AB6->AB6_ATEND})//"Atendente"

oSec111:SetBorder(2)//Define as bordas da célula - Tipo Numérico: 1-Superior,2-Inferior,3-Esquerda,4-Direita,5-Todas

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Pasta Item                                                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oSec2:= TRSection():New(oReport,STR0005,{"AB7"},)//"Itens da O.S."
oSec2:SetTotalInLine(.F.) 
oSec2:SetLineStyle(.F.)//Define se imprime as células da seção em linhas

TRCell():New(oSec2,"cItem"           ,"AB7",STR0023,PesqPict("AB7","AB7_ITEM"          ),TamSX3("AB7_ITEM"   )[1]+05 ,/*lPixel*/,)//"Item"
TRCell():New(oSec2,"cCodProd"        ,"AB7",STR0024,PesqPict("SB1","B1_CODPROD"        ),TamSX3("B1_CODPROD" )[1]+05,/*lPixel*/,)//"Produto"
TRCell():New(oSec2,"cNumSerie"       ,"AB7",STR0025,PesqPict("AB7","AB7_NUMSER"        ),TamSX3("AB7_NUMSER" )[1]   ,/*lPixel*/,)//"Num. Série"
TRCell():New(oSec2,"cDescProd"       ,"AB7",STR0026,PesqPict("AB7","AB7_DESPRO"        ),25                            ,/*lPixel*/,,"LEFT",.T.,"LEFT")//"Descrição"
TRCell():New(oSec2,"cDtEntreg"       ,"AB7",STR0039,PesqPict("AB7","AB7_ENTREG"        ),TamSX3("AB7_ENTREG" )[1]+06,/*lPixel*/,,"LEFT",.T.,"LEFT")//"Dt da Entrega"
TRCell():New(oSec2,"cCodTec"         ,"AB7",STR0040,PesqPict("AB7","AB7_CODTEC"        ),TamSX3("AB7_CODTEC" )[1]+02,/*lPixel*/,,"LEFT",.T.,"LEFT")//"Codido do Tecnico"
TRCell():New(oSec2,"cNomeTec"        ,"AB7",STR0041,PesqPict("AB7","AB7_NOMTEC"        ),25                            ,/*lPixel*/,,"LEFT",.T.,"LEFT")//"Nome do Tecnico"
   
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Pasta SubItem                                                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oSubItem:= TRSection():New(oSec2,STR0006,{"AB8"},)//"SubItens da O.S."
oSubItem:SetTotalInLine(.F.)
oSubItem:SetLineStyle(.F.)//Define se imprime as células da seção em linhas

TRCell():New(oSubItem,"cItem"           ,"AB8",STR0027,PesqPict("AB8","AB8_SUBITE")         ,TamSX3("AB8_SUBITE"   )[1]   ,/*lPixel*/,)//"Sub-Item"
TRCell():New(oSubItem,"cCodProd"        ,"AB8",STR0028,PesqPict("SB1","B1_CODPROD")        ,TamSX3("B1_CODPROD"  )[1]+10 ,/*lPixel*/,)//"Código"
TRCell():New(oSubItem,"cDescProd"       ,"AB8",STR0029,PesqPict("AB8","AB8_DESPRO")        ,43                              ,/*lPixel*/,,,.T.)//"Descrição"
TRCell():New(oSubItem,"nQuant"          ,"AB8",STR0030,/*PesqPict("AB8","AB8_QUANT")*/ ,TamSX3("AB8_QUANT"   )[1]    ,/*lPixel*/,,"RIGHT",,"RIGHT")//"Quantidade"
TRCell():New(oSubItem,"nValorUnit"      ,"AB8",STR0031,/*PesqPict("AB8","AB8_VUNIT")*/ ,TamSX3("AB8_VUNIT"   )[1]   ,/*lPixel*/,,"RIGHT",,"RIGHT")//"Valor Unitário"
TRCell():New(oSubItem,"nValTotal"       ,"AB8",STR0032,/*PesqPict("AB8","AB8_TOTAL")*/ ,TamSX3("AB8_TOTAL"   )[1]   ,/*lPixel*/,,"RIGHT",,"RIGHT")//"Total"
TRCell():New(oSubItem,"dDataGaran"      ,"AB8",STR0033,/*PesqPict("AB8","AB8_DTGAR")*/ ,TamSX3("AB8_DTGAR"   )[1]   ,/*lPixel*/,,"RIGHT",,"RIGHT")//"Data de Garantia"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Campo Memo de Ocorrencia e Solucao                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oSecMemo:= TRSection():New(oSec2,STR0007,{},) //Ocorrência e Solução
oSecMemo:SetTotalInLine(.F.)

oSecMemo:SetLineStyle(.T.)

TRCell():New(oSecMemo,"cOcorre"           ,"AB7",STR0034,,TamSX3("AB7_MEMO2")[1],/*lPixel*/,,,.T.)//"Ocorrencia"
oSecMemo:Cell("cOcorre"):SetCellBreak(.T.)
TRCell():New(oSecMemo,"cSolucao"          ,"AB7",STR0035,,TamSX3("AB7_MEMO4")[1],/*lPixel*/,,,.T.)//"Solucao"

Return oReport

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ReportPrintºAutor ³David Moraes        º Data ³    10/02/12 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³Descrição ³Imprime o relatorio definido pelo usuario de acordo com as  ³±±
±±³          ³secoes/celulas criadas na função ReportDef definida acima.  ³±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ReportPrint(oReport)
Local oSec1      := oReport:Section(1)
Local oSec11     := oReport:Section(1):Section(1)
Local oSec111    := oReport:Section(1):Section(1):Section(1)
Local oSec2      := oReport:Section(2)
Local oSubItem   := oReport:Section(2):Section(1)
Local oSecMemo   := oReport:Section(2):Section(2)
Local nI         := 0
Local nX         := 0
Local cEndereco  := ""
Local cMunEst    := ""   
Local cEmail     := ""
Local cFone      := ""
Local cBusca     := ""
Local cDesAuxIt  := ""
Local cDesAuxSub := ""

Private aItens     :={}
Private aSubItens  := {}
Private nValTotal  := 0// Valor total da O.S.

FLoadIteOs(.F.,oReport)//Grava o array com os Itens e Sub-Itens da O.S.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Imprime Cabeçalho customizado                                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
oReport:SetCustomText( SmPrtCab() )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Cabeçalho da OS                                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oSec1:Init()
oSec1:SetRelation({|| xFilial( "SA1" )+AB6->AB6_CODCLI},"SA1",1,.T.)
oSec1:SetParentFilter( {|cParam|AB6->(AB6_NUMOS+AB6_CODCLI) == cParam }, {|| AB6->(AB6_NUMOS+AB6_CODCLI) } )
TRPosition():New(oSec1,"SA1",1,{|| xFilial( "SA1" )+AB6->AB6_CODCLI})

oSec1:PrintLine()
oSec1:Finish()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³"Dados do Cliente"                                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oSec11:Init()
oSec11:SetRelation({|| xFilial( "SE6" )+AB6->AB6_CONPAG},"SE6",1,.T.)
oSec11:SetParentFilter( {|cParam| AB6->(AB6_CODCLI+DTOS(AB6_EMISSA)+AB6_CONPAG)+SA1->A1_PESSOA == cParam }, {|| AB6->(AB6_CODCLI+DTOS(AB6_EMISSA)+AB6_CONPAG)+SA1->A1_PESSOA } )
TRPosition():New(oSec11,"SE6",1,{|| xFilial( "SE6" )+AB6->AB6_CONPAG})

If mv_par02 == 3
	cEndereco := AllTrim(SA1->A1_END)+" - "+AllTrim(SA1->A1_BAIRRO)
	cMunEst   := AllTrim(SA1->A1_MUN)+"/"+AllTrim(SA1->A1_EST)
	cEmail    := SA1->A1_EMAIL
	cFone     := SA1->A1_FONE
	cCel      := SA1->A1_CELULAR
	cFax      := SA1->A1_FAX
ElseIf mv_par02 == 1 //Cobrança
	cEndereco := Alltrim(Posicione("SA2",1,AB6->AB6_CODCLI+cValToChar(mv_par02),"A2_END"))+" - "+Posicione("SA2",1,AB6->AB6_CODCLI+cValToChar(mv_par02),"A2_BAIRRO")
	cMunEst   := Alltrim(Posicione("SA2",1,AB6->AB6_CODCLI+cValToChar(mv_par02),"A2_MUN"))+"/"+Posicione("SA2",1,AB6->AB6_CODCLI+cValToChar(mv_par02),"A2_EST")
	cEmail    := Posicione("SA2",1,AB6->AB6_CODCLI+cValToChar(mv_par02),"A2_EMAIL")
	cFone     := Posicione("SA2",1,AB6->AB6_CODCLI+cValToChar(mv_par02),"A2_FONE")
	oSec11:Cell("cFax"      ):SetValue()
	oSec11:Cell("cCel"      ):SetValue()
ElseIf mv_par02 == 2 
	If Empty(AB6->AB6_ENTREG)
		cBusca = "AB6->AB6_CODCLI+cValToChar(mv_par02)"
	Else
		cBusca = "AB6->AB6_CODCLI+cValToChar(mv_par02)+AB6->AB6_ENTREG"
	EndIf
	cEndereco := Alltrim(Posicione("SA2",1,&(cBusca),"A2_END")) +" - "+Posicione("SA2",1,&(cBusca),"A2_BAIRRO")
	cMunEst   := Alltrim(Posicione("SA2",1,&(cBusca),"A2_MUN")) +"/"+Posicione("SA2",1,&(cBusca),"A2_EST")
	cEmail    := Posicione("SA2",1,&(cBusca),"A2_EMAIL")
	cFone     := Posicione("SA2",1,&(cBusca),"A2_FONE")
	oSec11:Cell("cFax"      ):SetValue()
	oSec11:Cell("cCel"      ):SetValue()
EndIf 

oSec11:Cell("cEndereco" ):SetValue(cEndereco)            
oSec11:Cell("cCidade"   ):SetValue(cMunEst)
oSec11:Cell("cEmail"    ):SetValue(cEmail)
oSec11:Cell("cTel"      ):SetValue(cFone)
oSec11:Cell("cValor"    ):SetValue(nValTotal)

If Empty(AB6->AB6_OBS)
	oSec11:Cell("cObserv"       ):Disable()
EndIf

If mv_par04 == 2 
	If Empty(AB6->AB6_TVAR1)
		oSec11:Cell("cTabVar1"       ):Disable()
	EndIf
	If Empty(AB6->AB6_TVAR2)
		oSec11:Cell("cTabVar2"       ):Disable()
	EndIf
	If Empty(AB6->AB6_TVAR3)
		oSec11:Cell("cTabVar3"       ):Disable()
	EndIf
	If Empty(AB6->AB6_TVAR4)
		oSec11:Cell("cTabVar4"       ):Disable()
	EndIf
Else
   	oSec11:Cell("cTabVar1"       ):Disable()
   	oSec11:Cell("cTabVar2"       ):Disable()
   	oSec11:Cell("cTabVar3"       ):Disable()
   	oSec11:Cell("cTabVar4"       ):Disable()
EndIf

oSec11:PrintLine()
oSec11:Finish()

oReport:SkipLine()
oReport:ThinLine()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Atendente                                                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oSec111:Init()
oSec111:SetRelation({|| xFilial( "SE6" )+AB6->AB6_CONPAG},"SE6",1,.T.)
oSec111:SetParentFilter( {|cParam| AB6->(AB6_CODCLI+DTOS(AB6_EMISSA)+AB6_CONPAG)+SA1->A1_PESSOA == cParam }, {|| AB6->(AB6_CODCLI+DTOS(AB6_EMISSA)+AB6_CONPAG)+SA1->A1_PESSOA } )

oSec111:PrintLine()
oSec111:Finish()

oReport:SkipLine()
oReport:ThinLine()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Imprime os Itens e SubItens da O.S.                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nI  := 1 To Len(aItens)

	oReport:SkipLine()
	If nI > 1
		oReport:ThinLine()
	EndIf

	oSec2:Init()
	
	If MV_PAR01 == 2
		cDesAuxIt  := Alltrim(aItens[nI][8])				
	EndIf         
	
	//Imprime os itens
	TRPosition():New(oSec2,"AB7",1,{|| AB6->(AB6_FILIAL+AB6_NUMOS)+aItens[nI][1] })
	oSec2:Cell("cItem"     ):SetValue(aItens[nI][1] )
	oSec2:Cell("cCodProd" ):SetValue(aItens[nI][2] )
	oSec2:Cell("cDescProd"):SetValue(Alltrim(aItens[nI][3])+IIF(!Empty(cDesAuxIt)," - "+cDesAuxIt,""))
	oSec2:Cell("cNumSerie"):SetValue(aItens[nI][4])
	oSec2:Cell("cDtEntreg"):SetValue(aItens[nI][9])
	oSec2:Cell("cCodTec"  ):SetValue(aItens[nI][10])
	oSec2:Cell("cNomeTec"  ):SetValue(POSICIONE("AA1",1,aItens[nI][10],"AA1_NOMTEC"))
	oSec2:PrintLine()
	oSec2:Finish()
			
	If Len(aSubItens) > 0
		oSubItem:Init()
		For nX := 1 To Len(aSubItens)
			If aSubItens[nX][1] == aItens[nI][1]			
				If MV_PAR01 == 2
	   				cDesAuxSub := Alltrim(aSubItens[nX][10])
				EndIf                                  
				TRPosition():New(oSubItem,"AB8",1,{|| AB6->(AB6_FILIAL+AB6_NUMOS)+aItens[nI][1]+aSubItens[nX][2]  })
				oSubItem:Cell("cItem"        ):SetValue(aSubItens[nX][2] )
				oSubItem:Cell("cCodProd"     ):SetValue(aSubItens[nX][3] )
				oSubItem:Cell("cDescProd"    ):SetValue(aSubItens[nX][4]+IIF(!Empty(cDesAuxSub)," - "+cDesAuxSub,""))
				oSubItem:Cell("nQuant"       ):SetValue(aSubItens[nX][5] )
				oSubItem:Cell("nValorUnit"  ):SetValue(aSubItens[nX][6] )
				oSubItem:Cell("nValTotal"   ):SetValue(aSubItens[nX][7] )
				oSubItem:Cell("dDataGaran"  ):SetValue(aSubItens[nX][8] )
				If !Empty(cDesAuxSub) .And. MV_PAR01 == 2
					oReport:SkipLine()	    
			    EndIf
			    oSubItem:PrintLine()
			EndIf
		Next
		oSubItem:Finish()
		oReport:SkipLine()
	EndIf
	oReport:ThinLine()
	
	oSecMemo:Init()
	oSecMemo:Cell("cOcorre"    ):Enable()
	oSecMemo:Cell("cOcorre"    ):SetValue(aItens[nI][6])
	oSecMemo:Cell("cSolucao"   ):Disable()
	oSecMemo:Printline()
	oSecMemo:Finish()
	
	oReport:ThinLine()
	
	oSecMemo:Init()
	oSecMemo:Cell("cSolucao"   ):Enable()
	oSecMemo:Cell("cOcorre"    ):Disable()
	oSecMemo:Cell("cSolucao"   ):SetValue(aItens[nI][7])
	oSecMemo:Printline()
	oSecMemo:Finish()
		
Next nI

//Desenha uma linha com altura grossa
oReport:FatLine()

oReport:SkipLine(20)
oReport:PrintText(STR0038)//"Técnico: ________________________       Atendente: ________________________       Cliente: ________________________"

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³SmPrtCab  ºAutor  ³ David Moraes       º Data ³  14/02/12   º±±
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
Local aCabec    :={}    
Local cChar	  := chr(160)  // caracter dummy para alinhamento do cabeçalho
Local cEmpresa  := Alltrim(aFilInfo[3][1][1])
Local cEnd      := Alltrim(aFilInfo[3][1][3])
Local cBairro   := Alltrim(aFilInfo[3][1][9])
Local cCpf      := Alltrim(aFilInfo[3][1][4])
Local cTel      := Alltrim(aFilInfo[3][1][5])
Local cEmail    := Alltrim(aFilInfo[3][1][13])
Local cStrCpf   := "CNPJ/CPF:" + cCpf
Local cStrTelMai:= " Tel:" + cTel + " Email:" + cEmail

If MV_PAR03 = 2
	aCabec:= {	"__LOGOEMP__" ,;
				cChar + "       " + "Ordem de Serviço"   + "       " + cChar ,;
	            cChar + "       " + cEmpresa              + "       " + cChar ,;
	            cChar + "       " + cEnd + "-" +cBairro  + "       " + cChar,;
	            cChar + "       " +  cStrCpf              + "       " + cChar,;
	            cChar + "       " +  cStrTelMai           + "       " + cChar }
Else
	aCabec:= {	"__LOGOEMP__" ,;
				  cChar + "       " + "Ordem de Serviço"   + "       " + cChar,;
				  cChar + "       " + "                "   + "       " + cChar }	         	
EndIf

Return aCabec

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ProcOs    ºAutor  ³                    º Data ³    10/02/12 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³Descrição ³Impressão da O.S. em TMSPrinter                             ³±±
±±³          ³                                                            ³±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ProcOs()       

Private aItens		:= {}
Private aSubItens	:= {}
Private cStartPath:= GetSrvProfString("Startpath","")
Private cLogo		:= cStartPath + GetLogoFst()
Private cCliente	:= ""
Private cEndereco	:= ""
Private cCidEst		:= ""
Private cConPag		:= ""                                  

Private nLinha		:= 100    
Private nUltLin	:= 0 
Private nValTotal	:= 0// Valor total da O.S.

Private oFont10	:= TFont():New("Arial",10,10,,.F.,,,,.T.,.F.)
Private oFont10N	:= TFont():New("Arial",10,10,,.T.,,,,.T.,.F.)
Private oFont14N	:= TFont():New("Arial",14,14,,.T.,,,,.T.,.F.)

oPrtOS:StartPage()     
oPrtOS:SetPaperSize(Val(GetProfString(GetPrinterSession(),"PAPERSIZE","1",.T.)))

nUltLin := oPrtOS:nVertRes()-100
//oPrtOS:Say(oprtos:nVertRes()-100,oprtos:nHorzRes()-200,"Horizontal1"	,oFont10 )

dbSelectArea("AB6")

dbSelectArea("SA1")
dbSetOrder(1)
dbSeek(xFilial("SA1")+AB6->AB6_CODCLI)
If SA1->(Eof())               
	Help(2,"ERRPRT_OS","Erro ao imprimir O.S.","Cliente não encontrado!")
	Return Nil
EndIf          

cCliente	:= AllTrim(SA1->A1_PESSOA)+" - "+SubStr(AllTrim(SA1->A1_NOME),1,70)
cEndereco	:= AllTrim(SA1->A1_END)+" - "+AllTrim(SA1->A1_BAIRRO)
cCidEst	:= AllTrim(SA1->A1_MUN)+"/"+AllTrim(SA1->A1_EST)
          
dbSelectArea("SE6")
dbSetOrder(1)
dbSeek(xFilial("SE6")+AB6->AB6_CONPAG)
cConPag := AllTrim(SE6->E6_DESCRI)

FLoadIteOs(.T.)
//Cabeçalho da O.S.
nLinha:=  80
FCabecOS()//nLinha == 1050
//nLinha := 800
FItemOS()

FIncLinha(@nLinha,0,nUltLin,"",0,0)

If nLinha >= 2850
	oPrtOS:Say(nUltLin,0100,"Continua..."	,oFont10N)
	nLinha		:= 100    
	oPrtOS:EndPage()
	oPrtOS:StartPage()     
	oPrtOS:SetPaperSize(Val(GetProfString(GetPrinterSession(),"PAPERSIZE","1",.T.)))
	
	oPrtOS:SayBitmap(nLinha,0080,cLogo,400,090)
	oPrtOS:Say(nLinha,0600,"Ordem de Serviço"	,oFont14N)
	oPrtOS:Say(nLinha,2300,"Página:"+AllTrim(Str(oPrtOS:nPage))	,oFont10 )
	nUltLin := nLinha + 300
Else	
	nUltLin -= 320
EndIf

oPrtOS:Line(nUltLin,0100,nUltLin,0700)
oPrtOS:Say(nUltLin + 5,350,"Técnico"	,oFont10 )
oPrtOS:Line(nUltLin,0900,nUltLin,1500)
oPrtOS:Say(nUltLin + 5,1100,"Atendente"	,oFont10 )
oPrtOS:Line(nUltLin,1600,nUltLin,2200)
oPrtOS:Say(nUltLin + 5,1850,"Cliente"	,oFont10 )
oPrtOS:EndPage()
oPrtOS:Preview()

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FCabecOS  ºAutor  ³                    º Data ³    15/02/12 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FCabecOS()
Local cEndCobEnt := ""
Local cCidEst    := ""
Local cEmail     := ""
Local cFone      := ""
Local cCel       := ""
Local cFax       := ""
Local aObs		 := {}
Local aObs1		 := {}
Local nI		 := 0
local nJ		 := 0

If mv_par02 == 1//Cobrança
	cEndCobEnt := Alltrim(Posicione("SA2",1,AB6->AB6_CODCLI+cValToChar(mv_par02),"A2_END")) +" - "+Alltrim(Posicione("SA2",1,AB6->AB6_CODCLI+cValToChar(mv_par02),"A2_BAIRRO"))
	cCidEst    := Alltrim(Posicione("SA2",1,AB6->AB6_CODCLI+cValToChar(mv_par02),"A2_MUN"))+"/"+Posicione("SA2",1,AB6->AB6_CODCLI+cValToChar(mv_par02),"A2_EST")
	cEmail     := Posicione("SA2",1,AB6->AB6_CODCLI+cValToChar(mv_par02),"A2_EMAIL")
	cFone      := Posicione("SA2",1,AB6->AB6_CODCLI+cValToChar(mv_par02),"A2_FONE")
	cCel       := ""
	cFax       := ""
ElseIf mv_par02 == 2//Entrega
	If Empty(AB6->AB6_ENTREG)
		cBusca = "AB6->AB6_CODCLI+cValToChar(mv_par02)"
	Else
		cBusca = "AB6->AB6_CODCLI+cValToChar(mv_par02)+AB6->AB6_ENTREG"
	EndIf
	cEndCobEnt := Alltrim(Posicione("SA2",1,&(cBusca),"A2_END")) +" - "+Alltrim(Posicione("SA2",1,&(cBusca),"A2_BAIRRO"))
	cCidEst    := Alltrim(Posicione("SA2",1,&(cBusca),"A2_MUN")) +"/"+Posicione("SA2",1,&(cBusca),"A2_EST")
	cEmail     := Posicione("SA2",1,&(cBusca),"A2_EMAIL")
	cFone      := Posicione("SA2",1,&(cBusca),"A2_FONE")
	cCel       := ""
	cFax       := ""
Else
	cEndCobEnt := AllTrim(SA1->A1_END)+" - "+AllTrim(SA1->A1_BAIRRO)
	cCidEst    := Alltrim(SA1->A1_MUN) +"/"+SA1->A1_EST
	cEmail     := SA1->A1_EMAIL
	cFone      := SA1->A1_FONE
	cCel       := SA1->A1_CELULAR
	cFax       := SA1->A1_FAX
EndIf
If 	mv_par03 == 1
	oPrtOS:SayBitmap(nLinha,0080,cLogo,400,160)
Else
	oPrtOS:SayBitmap(nLinha,0080,cLogo, 0360, 0260)
EndIf
oPrtOS:Say(nLinha,0600,"Ordem de Serviço"	,oFont14N)
oPrtOS:Say(nLinha,2200,"Página:"+AllTrim(Str(oPrtOS:nPage))	,oFont10 )
nLinha+=50

//Imprime Cabeçalho = 2 - SIM 
If mv_par03 == 2
	oPrtOS:Say(nLinha,0600,aFilInfo[3][1][1]	,oFont10)
	nLinha+=50
	oPrtOS:Say(nLinha,0600,Alltrim(aFilInfo[3][1][3])+"- "+aFilInfo[3][1][9],oFont10)
	nLinha+=50      
	oPrtOS:Say(nLinha,0600,"CNPJ/CPF: " + aFilInfo[3][1][4]	,oFont10) 
	oPrtOS:Say(nLinha,1170,"Tel: " + aFilInfo[3][1][5]	,oFont10) 
	oPrtOS:Say(nLinha,1580,"Email: " + aFilInfo[3][1][13]	,oFont10)
EndIf 
         
nLinha += 100 //180
oPrtOS:Line(nLinha,0500,nLinha,2500) //1ªLinha
nLinha += 10 //190
oPrtOS:Line(nLinha,0500,nLinha,2500) //2ªLinha -  Cabeçalho

//Cabec - OS
nLinha += 050 //240
oPrtOS:Say(nLinha,0100,"O.S.:"				,oFont10N)
oPrtOS:Say(nLinha,0200,AB6->AB6_NUMOS		,oFont10 )
oPrtOS:Say(nLinha,1080,"Emissão:"			,oFont10N)
oPrtOS:Say(nLinha,1300,DtoC(AB6->AB6_EMISSA),oFont10 )
oPrtOS:Say(nLinha,1580,"Hora:"				,oFont10N)
oPrtOS:Say(nLinha,1700,AB6->AB6_HORA		,oFont10 )

nLinha += 50 //290
oPrtOS:Line(nLinha,0100,nLinha,2500) //3ªLinha -  Cabeçalho

//Imprime Cabeçalho do Cliente
nLinha += 050 //340
oPrtOS:Say(nLinha,0100,"Cliente:"			,oFont10N)
oPrtOS:Say(nLinha,0300,Substr(cCliente,1,60),oFont10 )
oPrtOS:Say(nLinha,1580,"Contato: "			,oFont10N)
oPrtOS:Say(nLinha,1740,Substr(AB6->AB6_CONTAT,1,35),oFont10 )

nLinha += 50 //390
oPrtOS:Say(nLinha,0100,"Endereço:"			,oFont10N)    

If mv_par02 == 3
	oPrtOS:Say(nLinha,0300,cEndereco			,oFont10 )
ElseIf mv_par02 == 2 //Entrega
	oPrtOS:Say(nLinha,0300,cEndCobEnt	,oFont10)
ElseIf mv_par02 == 1 //Cobranca
	oPrtOS:Say(nLinha,0300,cEndCobEnt	,oFont10)
EndIf
nLinha += 50 //440 
oPrtOS:Say(nLinha,0100,"Cidade/Est.:"		,oFont10N)
oPrtOS:Say(nLinha,0300,cCidEst				,oFont10 )

nLinha += 50 //440
oPrtOS:Say(nLinha,0100,"Telefone:"			,oFont10N)
oPrtOS:Say(nLinha,0300,cFone     			,oFont10 )
oPrtOS:Say(nLinha,1080,"Celular:"			,oFont10N)
oPrtOS:Say(nLinha,1280,cCel          		,oFont10 )
oPrtOS:Say(nLinha,1580,"Fax:"				,oFont10N)
oPrtOS:Say(nLinha,1680,cFax					,oFont10 )    
                   
nLinha += 50 //490
oPrtOS:Say(nLinha,0100,"E-mail:"			,oFont10N)
oPrtOS:Say(nLinha,0300,cEmail 				,oFont10 )

nLinha += 50 //540
oPrtOS:Say(nLinha,0100,"Cond.Pagamento:"	,oFont10N)
oPrtOS:Say(nLinha,0500,cConPag				,oFont10 )
oPrtOS:Say(nLinha,1080,"Tabela:"			,oFont10N)
oPrtOS:Say(nLinha,1250,AB6->AB6_TABELA		,oFont10 )
oPrtOS:Say(nLinha,1580,"Valor Total:"		,oFont10N)
oPrtOS:Say(nLinha,1780,Transform(nValTotal,PesqPict("AB8","AB8_TOTAL"))			,oFont10 )

If mv_par04 == 2
	If !Empty(AB6->AB6_TVAR1)
		nLinha += 50
		oPrtOS:Say(nLinha,0100,NomTabVar("01") + ":"    ,oFont10N)
		oPrtOS:Say(nLinha,0300, Alltrim(AB6->AB6_TVAR1) + " - " + Alltrim(Posicione("SX5",1,"1001       " + AB6->AB6_TVAR1,"X5_DESCRI")) 	,oFont10 )
	EndIf
	If !Empty(AB6->AB6_TVAR2)
		nLinha += 50
		oPrtOS:Say(nLinha,0100,NomTabVar("02") + ":"    ,oFont10N)
		oPrtOS:Say(nLinha,0300, Alltrim(AB6->AB6_TVAR2) + " - " + Alltrim(Posicione("SX5",1,"1002       " + AB6->AB6_TVAR2,"X5_DESCRI")) 	,oFont10 )
	EndIf
	If !Empty(AB6->AB6_TVAR3)
		nLinha += 50
		oPrtOS:Say(nLinha,0100,NomTabVar("03") + ":"    ,oFont10N)
		oPrtOS:Say(nLinha,0300, Alltrim(AB6->AB6_TVAR3) + " - " + Alltrim(Posicione("SX5",1,"1003       " + AB6->AB6_TVAR3,"X5_DESCRI")) 	,oFont10 )
	EndIf
	If !Empty(AB6->AB6_TVAR4)
		nLinha += 50
		oPrtOS:Say(nLinha,0100,NomTabVar("04") + ":"    ,oFont10N)
		oPrtOS:Say(nLinha,0300, Alltrim(AB6->AB6_TVAR4) + " - " + Alltrim(Posicione("SX5",1,"1004       " + AB6->AB6_TVAR4,"X5_DESCRI")) 	,oFont10 )
	EndIf
EndIf

If !Empty(AB6->AB6_OBS)
	nLinha += 50
	oPrtOS:Say(nLinha,0100,"Observação:"    ,oFont10N)
	aObs := StrToKArr(AB6->AB6_OBS, CRLF)
	For nI := 1 To Len(aObs)
		aObs1 := QuebraTexto(aObs[nI], 90, Space(1))
		For nJ := 1 To Len(aObs1)
			oPrtOS:Say(nLinha,0330,aObs1[nJ]	,oFont10 )    
			nLinha += 50
		Next nJ
	Next nI
EndIf

nLinha += 50 //590
oPrtOS:Line(nLinha,0100,nLinha,2500) //4ªLinha -  Cabeçalho

nLinha += 50 //640
oPrtOS:Say(nLinha,0100,"Atendente:"			,oFont10N)
oPrtOS:Say(nLinha,0350,AB6->AB6_ATEND		,oFont10 )

nLinha += 50 //690
oPrtOS:Line(nLinha,0100,nLinha,2500) //5ªLinha -  Cabeçalho
nLinha += 10 //700
oPrtOS:Line(nLinha,0100,nLinha,2500) //6ªLinha -  Cabeçalho

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FLoadIteOsºAutor  ³                    º Data ³  31/01/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Grava o array com os itens e sub-itens da O.S              º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FLoadIteOs(lSetPrint,oReport)
Local lFilAB7   := .T.
Local lFilAB8   := .T.
Local cDesAuxIt := ""
Local cDesAuxSIt:= ""
Local nQtd       := 0
Local nTot       := 0
Local cMemo2    := ""
Local cMemo4    := ""
Local cTemp2	  := ""
Local cTemp4    := ""
Local nXi		  := 0

dbSelectArea("AB8")
dbSelectArea(1)

dbSelectArea("AB7")
dbSetOrder(1)
dbSeek(xFilial("AB7")+AB6->AB6_NUMOS)
While AB7->(!Eof()) .And. AB7->AB7_NUMOS == AB6->AB6_NUMOS 
	cTemp2 := ""
	cTemp4 := ""
	cMemo2 := AB7->AB7_MEMO2
	cMemo4 := AB7->AB7_MEMO4
	
	For nXi := 1 To LEN(cMemo2)
		If (ASC(SUBSTR(cMemo2, nXi, 1)) = 10) .OR. (ASC(SUBSTR(cMemo2, nXi, 1)) = 13)
			If nXi != LEN(cMemo2) .AND. (ASC(SUBSTR(cMemo2,(nXi + 1), 1)) != 10 .AND. ASC(SUBSTR(cMemo2,(nXi + 1), 1)) != 13)
				cTemp2 += CRLF
			EndIf
		Else
			cTemp2 += SUBSTR(cMemo2, nXi ,1)
		EndIF
	Next nXi
	
	For nXi := 1 To LEN(cMemo4)
		If (ASC(SUBSTR(cMemo4, nXi, 1)) = 10) .OR. (ASC(SUBSTR(cMemo4, nXi, 1)) = 13)
			If nXi != LEN(cMemo4) .AND. (ASC(SUBSTR(cMemo4,(nXi + 1), 1)) != 10 .AND. ASC(SUBSTR(cMemo4,(nXi + 1), 1)) != 13)
				cTemp4 += CRLF
			EndIf
		Else
			cTemp4 += SUBSTR(cMemo4, nXi ,1)
		EndIF
	Next nXi
	
	//Filtro da personalização do TReport
	If !lSetPrint
		lFilAB7 := IIF(!Empty(oReport:Section(2):GetAdvplExp("AB7")),&("AB7->("+oReport:Section(2):GetAdvplExp("AB7")+")"),.T.)
		If !lFilAB7
			AB7->(DbSkip())
			Loop
		EndIf
	EndIf
			
	cDesAuxIt  := Alltrim(Posicione("SB1",1,AB7->AB7_CODPRO,"B1_DESCAUX"))
	If cDesAuxIt == Nil
    	cDesAuxIt := ""
    EndIf
	aAdd(aItens,{	AB7->AB7_ITEM		,;//Item da OS
					AB7->AB7_CODPROD	,;//Codigo do Produto
					AB7->AB7_DESPRO		,;//Descriçaõ do Produto
					AB7->AB7_NUMSER		,;//Numero de serie do Produto
					AB7->AB7_CODFAB		,;//Codigo do fabricante
					cTemp2					,;//Ocorrencia
					cTemp4					,;//Solucao
					cDesAuxIt              ,;
					AB7->AB7_ENTREG       ,;//Data de Entrega
					AB7->AB7_CODTEC      })//Codigo do Tecnico
					                                                                           
	dbSelectArea("AB8")
	dbSeek(xFilial("AB8")+AB6->AB6_NUMOS+AB7->AB7_ITEM)       
	While AB8->(!Eof()) .And. (AB8->AB8_NUMOS == AB6->AB6_NUMOS) .And. (AB8->AB8_ITEM == AB7->AB7_ITEM) 

		//Filtro da personalização do TReport
		If !lSetPrint
			lFilAB8 := IIF(!Empty(oReport:Section(2):GetAdvplExp("AB8")),&("AB8->("+oReport:Section(2):GetAdvplExp("AB8")+")"),.T.)
			If !lFilAB8
				AB6->(DbSkip())
				Loop
			EndIf
		EndIf
	
   		cDesAuxSIt  := Alltrim(Posicione("SB1",1,AB8->AB8_CODPROD,"B1_DESCAUX"))
		nQtd := AB8->AB8_QUANT*(Posicione("AA5",1,AB8->AB8_CODSER,"AA5_PRCCLI")/100)
		nTot := AB8->AB8_VUNIT*nQtd

		aAdd(aSubItens,{	AB8->AB8_ITEM,;		//Item da OS
							AB8->AB8_SUBITE,;	//SubItem
				 			AB8->AB8_CODPROD,;	//Codigo do Produto
							Alltrim(AB8->AB8_DESPRO),; 	// Descrição do Produto
							Transform(nQtd,PesqPict("AB8","AB8_QUANT")),;//Quantidade
							Transform(AB8->AB8_VUNIT,PesqPict("AB8","AB8_VUNIT")),;//Valor Unitario
							Transform(nTot,PesqPict("AB8","AB8_TOTAL")),;//Total
							DtoC(AB8->AB8_DTGAR),;//Data Garantia
							AB8->AB8_NUMPV		,;//Num. Pedido de Venda	
							cDesAuxSIt      	})

		nValTotal += AB8->AB8_TOTAL*(Posicione("AA5",1,AB8->AB8_CODSER,"AA5_PRCCLI")/100)
		AB8->(dbSkip())
	EndDo

	AB7->(dbSkip())
EndDo

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FItemOS   ºAutor  ³                    º Data ³    31/01/12 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Imprime Itens da OS                                        º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FItemOS()             

Local nXi			:= 1
Local nXj			:= 1                
Local nQtdColMem	:= 147 //Qtd de colunas nos campos memo.
Local cOcorrencia	:= ""
Local cSolucao		:= ""
Local aDescProd   := {}
Local aNomeTec    := {}
Local aDesAux     := {}
Local nY           := 0
Local nLinOrig    := 0
Local nLinProd    := 0
Local aCodPr
Local aNumSr

For nXi := 1 To Len(aItens)

	FIncLinha(@nLinha,0,nUltLin,"",0,1)

	FIncLinha(@nLinha,50,nUltLin,"",0,0)//	nLinha+=050                        
	oPrtOS:Say(nLinha,0100,aItens[nXi][1]	,oFont10 )
	oPrtOS:Say(nLinha,0200,aItens[nXi][2]	,oFont10 )
	aNumSr := QuebraTexto(aItens[nXi][4],15,Space(1))
	//Imprime o número de série
	If Len(aNumSr) > 0
		nLinOrig := nLinha //nLinha Original
		For nY := 1 To Len(aNumSr)
			nLinha+=(nY-1)*50
			oPrtOS:Say(nLinha,0600,aNumSr[nY],oFont10 )
		Next nY
		nLinha := nLinOrig	//Retorna para linha original	
	EndIf
	
	aDescProd := QuebraTexto(aItens[nXi][3],23,Space(1))
	
	oPrtOS:Say(nLinha,1000,aDescProd[1],oFont10 )
	
	aDesAux := QuebraTexto(aItens[nXi][8],25,Space(1))
	
	aNomeTec :=  QuebraTexto(POSICIONE("AA1",1,aItens[nXi][10] ,"AA1_NOMTEC"),20,Space(1))
		
	oPrtOS:Say(nLinha,1600,DToc(aItens[nXi][09]),oFont10 )//Data de Entrega
	oPrtOS:Say(nLinha,1800,aItens[nXi][10]       ,oFont10 )//Codigo do Tecnico
	oPrtOS:Say(nLinha,2000,aNomeTec[1],oFont10 )//Nome do Tecnico
	
	//Imprime a continuaco da descricao do produto
	If Len(aDescProd) > 1
		nLinOrig := nLinha //nLinha Original
		For nY := 2 To Len(aDescProd)
			nLinha+=50
			oPrtOS:Say(nLinha,1000,aDescProd[nY],oFont10 )
		Next nY
		nLinProd := nLinha		
	EndIf
	
	If mv_par01 == 2 .And. aItens[nXi][8] != ""
		nLinha+=50
		oPrtOS:Say(nLinha,1000,aDesAux[1]	,oFont10 )
		
			//Imprime a continuaco da descricao do produto
   		If Len(aDesAux) > 1
			nLinOrig := nLinha //nLinha Original
			For nY := 2 To Len(aDesAux)
				nLinha+=50
				oPrtOS:Say(nLinha,1000,aDesAux[nY],oFont10 )
			Next nY
			nLinProd := nLinha		
		EndIf
		
	EndIf
	//Imprime a continuaco do nome do tecnico
	If Len(aNomeTec) > 1
		If !EMPTY(nLinOrig)
			nLinha := nLinOrig//Volta a linha original
		Endif
		For nY := 2 To Len(aNomeTec)
			nLinha+=50
			oPrtOS:Say(nLinha,2000,aNomeTec[nY],oFont10 )
		Next nY
		//Se o tamanho da descricao do produto for maior que a descricao
		//do nome do Tecnico nLinha passa a ser o tamanho da descricao do Produto
		If nLinProd > nLinha
			nLinha := nLinProd
		EndIf
		
	EndIf
	
	FIncLinha(@nLinha,50,nUltLin,"",0,0)//nLinha+=050	             
	//FIncLinha(@nLinha,100,nUltLin,"",0,0)//nLinha += 100                
	
	If Len(aSubItens) > 0
		FIncLinha(@nLinha,50,nUltLin,"",0,2)
		FIncLinha(@nLinha,50,nUltLin,"",0,0)
		For nXj := 1 To Len(aSubItens)
			If aSubItens[nXj][1] == aItens[nXi][1]
				oPrtOS:Say(nLinha,0100,aSubItens[nXj][2]	,oFont10 )//Sub-Item da OS
				aCodPr := QuebraTexto(aSubItens[nXj][3],12,Space(1))
				
				//Imprime o código de produto
				If Len(aCodPr) > 0
					nLinOrig := nLinha //nLinha Original
					For nY := 1 To Len(aCodPr)
						nLinha+=(nY-1)*40
						oPrtOS:Say(nLinha,0300,aCodPr[nY],oFont10 )
					Next nY
					nLinha := nLinOrig	//Retorna para linha original	
				EndIf


				// Tamanho maximo da descricao = 100 caracteres, quebrar em 4 linhas			
				oPrtOS:Say(nLinha,0625,Alltrim(Substr(aSubItens[nXj][4],1,30)))			
				
				If Len(Alltrim(Substr(aSubItens[nXj][4],31,30))) > 0 
					nLinha += 40				
					oPrtOS:Say(nLinha,0625,Alltrim(Substr(aSubItens[nXj][4],31,30)))				
				Endif
				
				If Len(Alltrim(Substr(aSubItens[nXj][4],61,30))) > 0 
					nLinha += 40				
					oPrtOS:Say(nLinha,0625,Alltrim(Substr(aSubItens[nXj][4],61,30)))
				Endif
				
				If Len(Alltrim(Substr(aSubItens[nXj][4],91,11))) > 0 
					nLinha += 40				
					oPrtOS:Say(nLinha,0625,Alltrim(Substr(aSubItens[nXj][4],91,11)))
				Endif

				oPrtOS:Say(nLinha,1300,aSubItens[nXj][5]	,oFont10 )//Quantidade
				oPrtOS:Say(nLinha,1600,aSubItens[nXj][6]	,oFont10 )//Valor Unitario
				oPrtOS:Say(nLinha,1900,RTrim(aSubItens[nXj][7])	,oFont10 )//Total
				oPrtOS:Say(nLinha,2200,aSubItens[nXj][8]	,oFont10 )//Data de Garantia
				If mv_par01 == 2 .And. aSubItens[nXi][10] != ""
					nLinha+=50
					oPrtOS:Say(nLinha,0625,aSubItens[nXj][10]	,oFont10 )//Descrição auxiliar
				EndIf	
				FIncLinha(@nLinha,40,nUltLin,"",0,0)//nLinha+=050	
			EndIf
		Next
	EndIf            
	oPrtOS:Line(nLinha,0100,nLinha,2500) 
    
	oPrtOS:Say(nLinha,0100,"Ocorrência:"	,oFont10N)
	FIncLinha(@nLinha,50,nUltLin,"Ocorrência:",0,0)//nLinha += 50

	cOcorrencia := AllTrim(aItens[nXi][6])
	For nXj := 1 to MlCount(cOcorrencia,nQtdColMem)
			oPrtOS:Say( nLinha,0100,MemoLine(cOcorrencia,nQtdColMem,nXj),oFont10)

			// Cálculo da próxima linha.
			FIncLinha(@nLinha,(10*50)/9,nUltLin,"Ocorrência:",0,0)//nLinha += (10*50)/9						
	Next 

	FIncLinha(@nLinha,50,nUltLin,"",0,0)//nLinha+=050	
	oPrtOS:Line(nLinha,0100,nLinha,2500) 
	oPrtOS:Say(nLinha,0100,"Solução:"	,oFont10N)
	FIncLinha(@nLinha,50,nUltLin,"",0,0)//nLinha += 50
                  
	cSolucao := AllTrim(aItens[nXi][7])
	For nXj := 1 to MlCount(cSolucao,nQtdColMem)
			oPrtOS:Say( nLinha,0100,MemoLine(cSolucao,nQtdColMem,nXj),oFont10)

			// Cálculo da próxima linha.
			FIncLinha(@nLinha,(10*50)/9,nUltLin,"Solução:",0,0)//nLinha += (10*50)/9						
	Next 	        
Next

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FIncLinha  ºAutor  ³                     º Data ³  31/01/12 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Itens da O.S                                               º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FIncLinha(nLinha,nQtdInc,nUltLin,cSubTit,nImpLin,nCabecIt)

Default nLinha	:= 0
Default nUltLin := 0
Default nQtdInc := 0                                                     
Default cSubTit := ""                                                    
Default nImpLin	:= 0                                                     
Default nCabecIt:= 0

If nLinha == 0 .Or. nUltLin == 0 
	Return Nil
EndIf
nLinha += nQtdInc

If nLinha >= nUltLin
	oPrtOS:Say(nUltLin,0100,"Continua..."	,oFont10N)
	nLinha		:= 100    
	oPrtOS:EndPage()
	oPrtOS:StartPage()     
	oPrtOS:SetPaperSize(Val(GetProfString(GetPrinterSession(),"PAPERSIZE","1",.T.)))
	
	oPrtOS:SayBitmap(nLinha,0080,cLogo,400,090)
	oPrtOS:Say(nLinha,0600,"Ordem de Serviço"	,oFont14N)
	oPrtOS:Say(nLinha,2300,"Página:"+AllTrim(Str(oPrtOS:nPage))	,oFont10 )
	
	nLinha += 100 //180
	oPrtOS:Line(nLinha,0500,nLinha,2500) //1ªLinha
	nLinha += 10 //190
	oPrtOS:Line(nLinha,0500,nLinha,2500) //2ªLinha -  Cabeçalho
	
	nLinha += 050 //240
	oPrtOS:Say(nLinha,0100,"O.S.:"				,oFont10N)
	oPrtOS:Say(nLinha,0200,AB6->AB6_NUMOS		,oFont10 )
	oPrtOS:Say(nLinha,1080,"Emissão:"			,oFont10N)
	oPrtOS:Say(nLinha,1300,DtoC(AB6->AB6_EMISSA),oFont10 )
	oPrtOS:Say(nLinha,1580,"Hora:"				,oFont10N)
	oPrtOS:Say(nLinha,1700,AB6->AB6_HORA		,oFont10 )
	
	nLinha += 50 //290
	oPrtOS:Line(nLinha,0100,nLinha,2500) //3ªLinha -  Cabeçalho
	nLinha += 050 //340

	If nImpLin == 1       
		oPrtOS:Line(nLinha,0500,nLinha,2500)
		nLinha += 050 
	EndIf     
	
	If !Empty(cSubTit)
		oPrtOS:Say(nLinha,0100,cSubTit,oFont10N)
		nLinha += 050 
	EndIf
EndIf     

If nCabecIt == 1 //Imprime o cabeçalho dos itens.
	oPrtOS:Line(nLinha,0100,nLinha,2500) 
	oPrtOS:Say(nLinha,0100,"Item"			,oFont10N)
	oPrtOS:Say(nLinha,0200,"Produto"		,oFont10N)
	oPrtOS:Say(nLinha,0600,"Num. Série"	,oFont10N)
	oPrtOS:Say(nLinha,1000,"Descrição"		,oFont10N)
	oPrtOS:Say(nLinha,1600,STR0039          ,oFont10N)//Dt.Entrega
	oPrtOS:Say(nLinha,1800,STR0040          ,oFont10N)//"Técnico"
	oPrtOS:Say(nLinha,2000,STR0041          ,oFont10N)//"Nome Técnico" 
ElseIf 	nCabecIt == 2 //Imprime o cabeçalho dos sub-itens.
	oPrtOS:Line(nLinha,0100,nLinha,2500) 
	oPrtOS:Say(nLinha,0100,"Sub-Item"			,oFont10N)
	oPrtOS:Say(nLinha,0300,"Código"				,oFont10N)
	oPrtOS:Say(nLinha,0630,"Descrição"			,oFont10N)
	oPrtOS:Say(nLinha,1300,"Quantidade"			,oFont10N)
	oPrtOS:Say(nLinha,1600,"Valor Unitário"		,oFont10N)
	oPrtOS:Say(nLinha,2000,"Total"				,oFont10N)
	oPrtOS:Say(nLinha,2150,"Dt. Garantia"	    ,oFont10N)
EndIf

Return Nil