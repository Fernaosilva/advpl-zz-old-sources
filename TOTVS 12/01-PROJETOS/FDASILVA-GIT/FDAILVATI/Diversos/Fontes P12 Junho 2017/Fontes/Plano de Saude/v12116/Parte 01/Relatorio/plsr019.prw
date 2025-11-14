
#include "PLSMGER.CH"

#IFDEF TOP
       #include "TOPCONN.CH"
#ENDIF       

#include "PROTHEUS.CH"
#include "COLORS.CH"

#define ANTES_LACO 1
#define COND_LACO 2
#define PROC_LACO 3
#define DEPOIS_LACO 4

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออหอออออออัอออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณPLSR019    บAutor  ณPaulo Carnelossi   บ Data ณ  22/01/04   บฑฑ
ฑฑฬออออออออออุอออออออออออสอออออออฯอออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณImprime relacao de utilizacao de servicos medicos p/        บฑฑ
ฑฑบ          ณEmpresa/Familia                                             บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function PLSR019()  
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Define Variaveis                                             ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
Local wnrel
Local cDesc1 := "Este programa tem como objetivo imprimir a relacao de utilizacao"
Local cDesc2 := "de servicos rdaดs por empresa/familia"
Local cDesc3 := ""
Local cString := "BD6"

Local aOrd := {"Codigo","Nome"}

PRIVATE cTitulo:= "Rela็ใo de utiliza็ใo de Servi็os M้dicos"
PRIVATE cabec1
PRIVATE cabec2
Private aReturn := { "Zebrado", 1,"Administracao", 2, 2, 1, "",1 }
Private cPerg   := "PLR019"
Private nomeprog:= "PLSR019" 
Private nLastKey:=0
Private Tamanho := "M"
Private nTipo
Private cChavAnt := ""
Private nPerINSS := 0 //GetNewPar("MV_PLSINSS", 15)

BD5->(DbSetOrder(1))
BE4->(DbSetOrder(1))
SX1->(DbSetOrder(1))       


//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Envia controle para a funcao SETPRINT                        ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
wnrel := "PLSR019"

CriaNovoParSX1()
Pergunte(cPerg,.T.)

M->BF8_CODINT := MV_PAR01 //para utilizar sxb BI5
M->BTC_CODPAD := MV_PAR14 //para utilizar sxb B24
nPerINSS      := MV_PAR31
lConsol  := mv_par32==1

wnrel := SetPrint(cString,wnrel,cPerg,@cTitulo,cDesc1,cDesc2,cDesc3,.F.,aOrd,,Tamanho,,.F.)

If nLastKey == 27
   Return
End

SetDefault(aReturn,cString)

If nLastKey == 27
   Return ( NIL )
End

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Definicao dos cabecalhos                                     ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
cabec1:= "Codigo do Usuario     Nome do Titular da Familia"
If MV_PAR30 == 1
	cabec2 := "      TR.D  Dt.Atend.N.Debito               Rda     Senha     Quant. Codigo AMB         Procedimento                           Valor"
Else
	cabec2 := "      TR.D  Dt.Atend.N.Debito               Rda     Quant. Codigo AMB         Procedimento                                     Valor"
Endif

RptStatus({|lEnd| PLSR019Imp(@lEnd,wnRel,cString)},cTitulo)

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณ Fun…o    ณPLSR019Impณ Autor ณ Paulo Carnelossi      ณ Data ณ 22/01/04 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Descri…o ณRelacao de Utilizacao de Servicos Medicos p/ Empresa/Familiaณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Sintaxe   ณPLSR019Imp(lEnd,wnRel,cString)                              ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso       ณ                                                            ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function PLSR019Imp(lEnd,wnRel,cString)
Local cbcont,cbtxt

LOCAL cSQL
Local cArqTrab  := CriaTrab(nil,.F.)
Local aR019Cond
Local aQuebra  := { "", "", "", "", "", "", "" }
Local aBQuebra := {		{||(cArqTrab)->(BD6_OPEUSR)},;
						{||(cArqTrab)->(BD6_CODEMP)},;
						{||(cArqTrab)->(BD6_ANOMES)},;
						{||(cArqTrab)->(BD6_CONTRATO)},;
						{||(cArqTrab)->(BD6_SUBCONTR)},;
						{||(cArqTrab)->(BD6_MATRIC)} 	}

Local aTotal  := { 0, 0, 0, 0, 0, 0, 0, 0 }
Local lImpr   := (mv_par08+mv_par09 != mv_par10+mv_par11)
Local lCentr  := .F.
Local nOrdSel := aReturn[8]

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Variaveis utilizadas para Impressao do Cabecalho e Rodape    ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
cbtxt    := SPACE(10)
cbcont   := 0
li       := 80
m_pag    := 1

nTipo:=GetMv("MV_COMP")
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Monta novo nome do titulo do relatorio mostrando mes/ano                 ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If mv_par08+mv_par09 == mv_par10+mv_par11
	cTitulo := AllTrim(cTitulo)+" - "+PLRETMES(Val(mv_par09))+"/"+mv_par08
EndIf	

dbSelectArea("BD7")
dbSelectArea("BD6")

cSQL := "SELECT BD6.BD6_OPEUSR, BD6.BD6_CODEMP, BD6.BD6_MATRIC, BD6.BD6_TIPREG,  "
cSQL += "BD6.BD6_DIGITO, BD6.BD6_ANOPAG+BD6.BD6_MESPAG AS BD6_ANOMES, BD6.BD6_ORIMOV, BD6_SEQUEN, "
cSQL += "BD6.BD6_CONEMP+BD6_VERCON AS BD6_CONTRATO, BD6.BD6_SUBCON+BD6. BD6_VERSUB AS BD6_SUBCONTR, "
cSQL += "BD6.BD6_NOMUSR, BD6.BD6_CODRDA, BD6.BD6_NOMRDA, "
cSQL += "BD6.BD6_DATPRO, BD6.BD6_NUMIMP, BD6.BD6_CODLDP, BD6.BD6_CODPEG, BD6.BD6_NUMERO, BD6.BD6_QTDPRO, "
cSQL += "BD6.BD6_CODPAD, BD6.BD6_CODPRO, BD6.BD6_DESPRO, "
cSQL += "BD6.BD6_VLRPAG, BD6.BD6_VLRTPF, BD6.BD6_SEQPF, BD6.BD6_BLOCPA  FROM "
cSQL += RetSQLName("BD6")+" BD6 "

cSQL += "WHERE "
cSQL += "BD6.BD6_FILIAL  = '"+xFilial("BD6")+"' AND "
cSQL += "BD6.BD6_OPEUSR  = '"+MV_PAR01+"' AND " 
cSQL += "BD6.BD6_CODEMP >= '"+MV_PAR02+"' AND " 
cSQL += "BD6.BD6_CODEMP <= '"+MV_PAR03+"' AND " 
cSQL += "BD6.BD6_CONEMP+BD6.BD6_VERCON >= '"+MV_PAR04+"' AND " 
cSQL += "BD6.BD6_CONEMP+BD6.BD6_VERCON <= '"+MV_PAR05+"' AND " 
cSQL += "BD6.BD6_SUBCON+BD6.BD6_VERSUB >= '"+MV_PAR06+"' AND " 
cSQL += "BD6.BD6_SUBCON+BD6.BD6_VERSUB <= '"+MV_PAR07+"' AND " 
cSQL += "BD6.BD6_ANOPAG+BD6.BD6_MESPAG >= '"+MV_PAR08+MV_PAR09+"' AND " 
cSQL += "BD6.BD6_ANOPAG+BD6.BD6_MESPAG <= '"+MV_PAR10+MV_PAR11+"' AND " 
cSQL += "BD6.BD6_DATPRO >= '"+DTOS(MV_PAR12)+"' AND " 
cSQL += "BD6.BD6_DATPRO <= '"+DTOS(MV_PAR13)+"' AND " 
cSQL += "BD6.BD6_CODPAD >= '"+MV_PAR14+"' AND " 
cSQL += "BD6.BD6_CODPAD <= '"+MV_PAR16+"' AND " 
cSQL += "BD6.BD6_CODPRO >= '"+MV_PAR15+"' AND " 
cSQL += "BD6.BD6_CODPRO <= '"+MV_PAR17+"' AND " 
If mv_par26 == 1
	cSQL += "BD6.BD6_VLRPAG >= "+Str(MV_PAR18,17,2)+" AND " 
	cSQL += "BD6.BD6_VLRPAG <= "+Str(MV_PAR19,17,2)+" AND " 
Else
	cSQL += "BD6.BD6_VLRTPF >= "+Str(MV_PAR18,17,2)+" AND " 
	cSQL += "BD6.BD6_VLRTPF <= "+Str(MV_PAR19,17,2)+" AND " 
EndIf

If mv_par28 == 1
	cSQL += "BD6.BD6_FASE IN ('2','3','4') AND BD6_SITUAC = '1' AND " 
ElseIf mv_par28 == 2
	cSQL += "BD6.BD6_FASE = '2' AND BD6_SITUAC = '1' AND " 
ElseIf mv_par28 == 3
	cSQL += "BD6.BD6_FASE = '3' AND BD6_SITUAC = '1' AND " 
ElseIf mv_par28 == 4
	cSQL += "BD6.BD6_FASE = '4' AND BD6_SITUAC = '1' AND " 
ElseIf mv_par28 == 5
	cSQL += "BD6.BD6_FASE IN ('3','4') AND BD6_SITUAC = '1' AND " 
EndIf

If lConsol
   cSQL += "BD6_SEQPF <> '"+Space(Len(BD6->BD6_SEQPF))+"' AND "
Endif

//--considerar somente registros validos
cSQL += "BD6.D_E_L_E_T_ <> '*' "
cSQL += " ORDER BY "
cSQL += " BD6.BD6_CODEMP, BD6.BD6_ANOPAG, BD6.BD6_MESPAG, "
cSQL += " BD6.BD6_CONEMP, BD6.BD6_VERCON, BD6.BD6_SUBCON, BD6.BD6_VERSUB, "
If mv_par29 == 2 .and. nOrdSel == 2
	cSQL += " BD6.BD6_NOMUSR, "
Endif
cSQL += " BD6.BD6_MATRIC, BD6.BD6_TIPREG, BD6.BD6_DIGITO, "
cSQL += " BD6.BD6_DATPRO, BD6.BD6_CODLDP, BD6.BD6_CODPEG, BD6.BD6_NUMERO"

PLSQuery(cSQL,cArqTrab)

//monta array contendo blocos de codigos que serao executados 
// antes while - cond. while - processamento while - apos while      

// Elemento 1 - ANTES_LACO
// Elemento 2 - COND_LACO
// Elemento 3 - PROC_LACO
// Elemento 4 - DEPOIS_LACO
// Elemento 5 - Variavel para comparacao
// Elemento 6 - Contador
// Elemento 7 - Nome do Campo
// Elemento 8 - Titulo do Campo
aR019Cond := {}

//Quebra enquanto nao fim de Arquivo  -----> BD6_CODEMP
aAdd( aR019Cond, ;
		   { ;
		   	{|nNivel|aR019Cond[nNivel][5] := ""}, ;
	   		{|nNivel|!Eof()}, ;
		   	{|nNivel|.T.}, ;
		   	{|nNivel|Impr_TotGer(cArqTrab, aTotal[nNivel], aR019Cond[nNivel][8], mv_par25 == 1)}, ;
	   		Nil,;
		   	0, ;
		   	"BD6_OPEUSR",;  //pode ser qq campo
		   	IIF(MV_PAR30 == 1,"                Total Geral ","      Total Geral ");
	   } )

//1a. Quebra por Grupo Empresa  -----> BD6_CODEMP
aAdd( aR019Cond, ;
		   { ;
		   	{|nNivel|aR019Cond[nNivel][5] := FieldGet(FieldPos(aR019Cond[nNivel][7]))}, ;
	   		{|nNivel|FieldGet(FieldPos(aR019Cond[nNivel][7])) == aR019Cond[nNivel][5]}, ;
		   	{|nNivel|Impr_Empresa(aQuebra, aBQuebra, nNivel, .F.)}, ;
		   	{|nNivel|Impr_TotEmp(aTotal, aQuebra, aBQuebra, nNivel, aR019Cond[nNivel][8], mv_par24 == 1)}, ;
	   		Nil,;
		   	0, ;
		   	"BD6_CODEMP",;
		   	IIF(MV_PAR30 == 1,"                Sub-Total da Empresa","      Sub-Total da Empresa");
	   } )

//2a. Quebra por Ano/Mes Pag -----> BD6_ANOPAG
aAdd( aR019Cond, ;
		   { ;
		   	{|nNivel|aR019Cond[nNivel][5] := FieldGet(FieldPos(aR019Cond[nNivel][7]))}, ;
	   		{|nNivel|FieldGet(FieldPos(aR019Cond[nNivel][7])) == aR019Cond[nNivel][5]}, ;
		   	{|nNivel|Impr_AnoMes(aQuebra, aBQuebra, nNivel, lImpr, lCentr, .F.)}, ;
		   	{|nNivel|Impr_TotAnoMes(aTotal, aQuebra, aBQuebra, nNivel, aR019Cond[nNivel][8], mv_par23 == 1) }, ;
	   		Nil,;
		   	0, ;
		   	"BD6_ANOMES",;
			IIF(MV_PAR30 == 1,"                Sub-Total do Mes/Ano","      Sub-Total do Mes/Ano");
	   } )


//3a. Quebra por CONTRATO -----> BD6_CONTRATO
aAdd( aR019Cond, ;
		   { ;
		   	{|nNivel|aR019Cond[nNivel][5] := FieldGet(FieldPos(aR019Cond[nNivel][7]))}, ;
	   		{|nNivel|FieldGet(FieldPos(aR019Cond[nNivel][7])) == aR019Cond[nNivel][5]}, ;
		   	{|nNivel|Impr_Contrato(aQuebra, aBQuebra, nNivel, .F.)}, ;
		   	{|nNivel|Impr_TotContrato(aTotal, aQuebra, aBQuebra, nNivel, aR019Cond[nNivel][8], mv_par22 == 1)}, ;
	   		Nil,;
		   	0, ;
		   	"BD6_CONTRATO",;
			IIF(MV_PAR30 == 1,"                Sub-Total do Contrato","      Sub-Total do Contrato");
	   } )

//4a. Quebra por SUB-CONTRATO  -----> BD6_SUBCONTR
aAdd( aR019Cond, ;
		   { ;
		   	{|nNivel|aR019Cond[nNivel][5] := FieldGet(FieldPos(aR019Cond[nNivel][7]))}, ;
	   		{|nNivel|FieldGet(FieldPos(aR019Cond[nNivel][7])) == aR019Cond[nNivel][5]}, ;
		   	{|nNivel|Impr_SubContr(aQuebra, aBQuebra, nNivel, .F.)}, ;
		   	{|nNivel|Impr_TotSubContr(aTotal, aQuebra, aBQuebra, nNivel, aR019Cond[nNivel][8], mv_par21 == 1)}, ;
	   		Nil,;
		   	0, ;
		   	"BD6_SUBCONTR",;
			IIF(MV_PAR30 == 1,"                Sub-Total do Sub - Contrato","      Sub-Total do Sub - Contrato");
	   } )

//6a. Quebra por FAMILIA (Matricula/Titular) -----> BD6_MATRIC
aAdd( aR019Cond, ;
		   { ;
		   	{|nNivel|aR019Cond[nNivel][5] := FieldGet(FieldPos(aR019Cond[nNivel][7]))}, ;
	   		{|nNivel|FieldGet(FieldPos(aR019Cond[nNivel][7])) == aR019Cond[nNivel][5]}, ;
		   	{|nNivel|Impr_Titular(aQuebra, aBQuebra, nNivel, .F.,cArqTrab),;
		   			 Impr_Detalhe(cArqTrab, aTotal, aQuebra, aBQuebra, nNivel) }, ;
		   	{|nNivel|Impr_TotTitular(aTotal, aQuebra, aBQuebra, nNivel, aR019Cond[nNivel][8], mv_par20 == 1) }, ;
	   		Nil,;
		   	0, ;
		   	"BD6_MATRIC",;
			IIF(MV_PAR30 == 1,"                Sub-Total da Familia","      Sub-Total da Familia");
	   } )

dbSelectArea(cArqTrab)
(cArqTrab)->(DbGoTop())

SetRegua(RecCount())

// Impressao do detalhe do relatorio com quebra
DetalheRel(aR019Cond, 1, cArqTrab)

//If li != 80
Roda(cbcont,cbtxt,tamanho)
//EndIf

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Recupera a Integridade dos dados                             ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
dbSelectArea(cArqTrab)
dbCloseArea()

dbSelectArea("BD6")

Set Device To Screen

If aReturn[5] = 1
   Set Printer To
	dbCommitAll()
   OurSpool(wnrel)
Endif

MS_FLUSH()

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออออหอออออออัอออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณImpr_Detalhe บAutor  ณPaulo Carnelossi บ Data ณ  06/01/04   บฑฑ
ฑฑฬออออออออออุอออออออออออออสอออออออฯอออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณImprime linha de detalhe do relatorio                       บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function Impr_Detalhe(cArqTrab, aTotal, aQuebra, aBQuebra, nNivel)

Local cSenhaPLS := replicate("0",9)
Local nTotal	:= 0

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Posiciona no cabecalho da Nota								 ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If MV_PAR30 == 1
	If (cArqTrab)->(BD6_ORIMOV) == "1"
		If BD5->(DbSeek(xFilial("BD5")+MV_PAR01+(cArqTrab)->(BD6_CODLDP+BD6_CODPEG+BD6_NUMERO)))
			cSenhaPLS := BD5->BD5_SENHA
		Endif
	Else
		If BE4->(DbSeek(xFilial("BE4")+MV_PAR01+(cArqTrab)->(BD6_CODLDP+BD6_CODPEG+BD6_NUMERO)))
			cSenhaPLS := BE4->BE4_SENHA
		Endif
	Endif
Endif

If cChavAnt <> (cArqTrab)->(BD6_TIPREG+BD6_DIGITO+DTOS(BD6_DATPRO)+BD6_CODLDP+"-"+BD6_CODPEG+"-"+BD6_NUMERO)
	@ li, 006 PSay (cArqTrab)->(BD6_TIPREG+"."+BD6_DIGITO)
	@ li, 012 PSay (cArqTrab)->BD6_DATPRO
	@ li, 021 PSay (cArqTrab)->(BD6_CODLDP+"-"+BD6_CODPEG+"-"+BD6_NUMERO) //BD6_NUMIMP
	@ li, 044 PSay (cArqTrab)->BD6_CODRDA
	If MV_PAR30 == 1
		@ li, 051 PSay cSenhaPLS
	Endif
	cChavAnt := (cArqTrab)->(BD6_TIPREG+BD6_DIGITO+DTOS(BD6_DATPRO)+BD6_CODLDP+"-"+BD6_CODPEG+"-"+BD6_NUMERO)
EndIf

If MV_PAR30 == 1
	@ li, 061 PSay (cArqTrab)->BD6_QTDPRO Picture PesqPict("BD6","BD6_QTDPRO")
	@ li, 069 PSay (cArqTrab)->BD6_CODPAD+"-"+Transform(BD6_CODPRO,PesqPict("BD6","BD6_CODPRO"))
	@ li, 088 PSay Subs((cArqTrab)->BD6_DESPRO,1,30)
Else
	@ li, 051 PSay (cArqTrab)->BD6_QTDPRO Picture PesqPict("BD6","BD6_QTDPRO")
	@ li, 059 PSay (cArqTrab)->BD6_CODPAD+"-"+Transform(BD6_CODPRO,PesqPict("BD6","BD6_CODPRO"))
	@ li, 078 PSay Subs((cArqTrab)->BD6_DESPRO,1,40)
Endif

If (cArqTrab)->BD6_BLOCPA == "1"          
	If mv_par26==1	
		@ li, 118 PSay Transform((cArqTrab)->BD6_VLRPAG,"@E 999,999,999.99")		
		nTotal := (cArqTrab)->(If(mv_par26==1,BD6_VLRPAG,BD6_VLRTPF))
	Else 
		@ li, 118 PSay Transform(0,"@E 999,999,999.99")
		nTotal := 0
	EndIf
Else
	@ li, 118 PSay Transform((cArqTrab)->(If(mv_par26==1,BD6_VLRPAG,BD6_VLRTPF)),"@E 999,999,999.99")		
	nTotal := (cArqTrab)->(If(mv_par26==1,BD6_VLRPAG,BD6_VLRTPF))
EndIf             

li++

aTotal[nNivel] += nTotal

If mv_par26==1 .And.;
	BD7->(dbSeek(xFilial("BD7")+(cArqTrab)->(BD6_OPEUSR+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN))) .And. ;
   	ALLTRIM(BD7->BD7_UNITDE) == mv_par27
	aTotal[7] += (cArqTrab)->BD6_VLRPAG
EndIf
(cArqTrab)->(DbSkip())

Return NIL

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออออออหออออออัออออออออออออออออออหออออออัอออออออออออปฑฑ
ฑฑบPrograma  ณImpr_Empresa   บAutor ณPaulo Carnelossi  บ Data ณ 22/01/04  บฑฑ
ฑฑฬออออออออออุอออออออออออออออสออออออฯออออออออออออออออออสออออออฯอออออออออออนฑฑ
ฑฑบDesc.     ณImprime dados da Empresa que se refere a qb do relatorio    บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function	Impr_Empresa(aQuebra, aBQuebra, nNivel, lForce)
Local cCompara 

DEFAULT lForce := .T.

cCompara := R019Quebra(aBQuebra, nNivel)

If aQuebra[nNivel] <> cCompara .OR. lForce
	If li > 55
		cabec(cTitulo,cabec1,cabec2,nomeprog,tamanho,nTipo)
		//Impr_Operadora(mv_par01)
	EndIf
	
	@ li, 005 PSay "Empresa: "+Eval(aBQuebra[nNivel])+" - "+;
					Posicione("BG9",1,xFilial("BG9")+cCompara,"BG9_DESCRI")
	li++
	li++
EndIf               

If ! lForce
	aQuebra[nNivel]  := cCompara
EndIf	

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออออออหออออออัอออออออออออออออออหออออออัออออออออออออปฑฑ
ฑฑบPrograma  ณImpr_TotEmp    บAutor ณPaulo Carnelossi บ Data ณ 22/01/04   บฑฑ
ฑฑฬออออออออออุอออออออออออออออสออออออฯอออออออออออออออออสออออออฯออออออออออออนฑฑ
ฑฑบDesc.     ณImprime total por empresa                                   บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function Impr_TotEmp(aTotal, aQuebra, aBQuebra, nNivel, cTexto, lImpSubTot)
Local lQuebPag   := ! Eof() 

If lImpSubTot

    If Li > 55
		cabec(cTitulo,cabec1,cabec2,nomeprog,tamanho,nTipo)
		//Impr_Operadora(mv_par01)
	EndIf	

	cTexto += "("+Right(aQuebra[nNivel], Len(Eval(aBQuebra[nNivel])))+;
					" - "+Alltrim(Posicione("BG9",1,xFilial("BG9")+aQuebra[nNivel],"BG9_DESCRI")) + ")"

	If mv_par26==1
		@ Li, 000 PSay PadC("*** BASE DE CALCULO INSS PARA A EMPRESA     "+;
				Transform(aTotal[8], "@E 999,999,999.99")+;
				"     VALOR DO INSS ("+StrZero(nPerINSS, 2)+"%) SERVICOS RDAดs  "+;
				Transform(aTotal[8]*(nPerINSS/100), "@E 9,999,999.99") + "  ***", 132)
		Li += 2
		aTotal[8] := 0
		aTotal[7] := 0
	EndIf
						
	Impr_SubTot(000,cTexto, .F., "-", .T., .T., aTotal[nNivel], lQuebPag)

EndIf	

aTotal[nNivel-1]+= aTotal[nNivel]
aTotal[nNivel] := 0 

Return NIL	

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออออออหออออออัออออออออออออออออออหออออออัอออออออออออปฑฑ
ฑฑบPrograma  ณImpr_AnoMes    บAutor ณPaulo Carnelossi  บ Data ณ 06/01/04  บฑฑ
ฑฑฬออออออออออุอออออออออออออออสออออออฯออออออออออออออออออสออออออฯอออออออออออนฑฑ
ฑฑบDesc.     ณImprime Ano/Mes de Pagto a que se refere a qb do relatorio  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function	Impr_AnoMes(aQuebra, aBQuebra, nNivel, lImpr, lCentr, lForce)

Static aMeses := {"Jan","Fev","Mar","Abr","Mai","Jun",;
					"Jul", "Ago", "Set", "Out", "Nov", "Dez"}
Local cString := ""					
Local cCompara, cAnoMesAux 

DEFAULT lForce := .T.


cCompara := R019Quebra(aBQuebra, nNivel)
cAnoMesAux := Eval(aBQuebra[nNivel])

If lImpr .And. (aQuebra[nNivel] <> cCompara .OR. lForce)

	If li > 48
		cabec(cTitulo,cabec1,cabec2,nomeprog,tamanho,nTipo)
		//Impr_Operadora(mv_par01)
		Impr_Empresa(aQuebra, aBQuebra, nNivel-1)
	EndIf

	If Val(Right(cAnoMesAux,2)) > 0 .And. Val(Right(cAnoMesAux,2)) <= 12
	    cString := "*** Mes --> " + aMeses[Val(Right(cAnoMesAux,2))]+"/"+Left(cAnoMesAux,4)+" ***"
	Else
	    cString := "*** Mes --> " + Right(cAnoMesAux,2)+"/"+Left(cAnoMesAux,4)+" ***"
	EndIf

	If lCentr
		@ li, 000 PSay PadC(cString, 132)
	Else
		@ li, 005 PSay cString
	EndIf
	Li++
	
EndIf

If ! lForce
	aQuebra[nNivel]  := cCompara
EndIf	

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออออหออออออัอออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณImpr_TotAnoMesบAutor ณPaulo Carnelossi บ Data ณ  06/01/04   บฑฑ
ฑฑฬออออออออออุออออออออออออออสออออออฯอออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณImprime Total por Ano/Mes                                   บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function Impr_TotAnoMes(aTotal, aQuebra, aBQuebra, nNivel, cTexto, lImprSubTot)
Static aMeses := {"Jan","Fev","Mar","Abr","Mai","Jun",;
					"Jul", "Ago", "Set", "Out", "Nov", "Dez"}
Local cAnoMesAux := Right(aQuebra[nNivel], 6), cString
Local lImpr   := (mv_par08+mv_par09 != mv_par10+mv_par11)
Local lQuebPag   := lImpr .And. (R019Quebra(aBQuebra, nNivel-1)==aQuebra[nNivel-1])

If Val(Right(cAnoMesAux,2)) > 0 .And. Val(Right(cAnoMesAux,2)) <= 12
    cString := aMeses[Val(Right(cAnoMesAux,2))]+"/"+Left(cAnoMesAux,4)
Else
    cString := Right(cAnoMesAux,2)+"/"+Left(cAnoMesAux,4)
EndIf

If lImprSubTot
	cTexto += "("+cString+")"
	Impr_SubTot(015,cTexto, .F., "-", .T., .F., aTotal[nNivel], lQuebPag)
EndIf

aTotal[nNivel-1] += aTotal[nNivel]
aTotal[nNivel] := 0 

Return NIL	

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออออออหออออออัออออออออออออออออออหออออออัอออออออออออปฑฑ
ฑฑบPrograma  ณImpr_Contrato  บAutor ณPaulo Carnelossi  บ Data ณ 22/01/04  บฑฑ
ฑฑฬออออออออออุอออออออออออออออสออออออฯออออออออออออออออออสออออออฯอออออออออออนฑฑ
ฑฑบDesc.     ณImprime dados do Contrato                                   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function	Impr_Contrato(aQuebra, aBQuebra, nNivel, lForce)
Local cCompara 
Local lCentr := .F.
Local lImpr  := mv_par08+mv_par09 != mv_par10+mv_par11

DEFAULT lForce := .T.

cCompara := R019Quebra(aBQuebra, nNivel)

If aQuebra[nNivel] <> cCompara .OR. lForce
  	If li > 55
		cabec(cTitulo,cabec1,cabec2,nomeprog,tamanho,nTipo)
		//Impr_Operadora(mv_par01)
		Impr_Empresa(aQuebra, aBQuebra, nNivel-2)
		Impr_AnoMes(aQuebra, aBQuebra, nNivel-1, lImpr, lCentr, .F.)
	EndIf
	
	@ li, 005 PSay "Contrato: "+Eval(aBQuebra[nNivel]) + iif(BT5->(FieldPos("BT5_YDESC")) > 0," - " + Posicione("BT5",1,xFilial("BT5")+PLSINTPAD()+Eval(aBQuebra[nNivel-2])+Eval(aBQuebra[nNivel]),"BT5_YDESC"),"")                             
	li++
	
EndIf               

If ! lForce
	aQuebra[nNivel]  := cCompara
EndIf	

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออออออออหออออออัอออออออออออออออออหออออออัออออออออออปฑฑ
ฑฑบPrograma  ณImpr_TotContrato บAutor ณPaulo Carnelossi บ Data ณ 22/01/04 บฑฑ
ฑฑฬออออออออออุอออออออออออออออออสออออออฯอออออออออออออออออสออออออฯออออออออออนฑฑ
ฑฑบDesc.     ณImprime total por Contrato                                  บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function Impr_TotContrato(aTotal, aQuebra, aBQuebra, nNivel, cTexto, lImpSubTot)
Local lQuebPag   := ! Eof() .And. (R019Quebra(aBQuebra, nNivel-1)==aQuebra[nNivel-1])

If lImpSubTot

    If Li > 55
		cabec(cTitulo,cabec1,cabec2,nomeprog,tamanho,nTipo)
		//Impr_Operadora(mv_par01)
	EndIf	
	cTexto += "("+Right(aQuebra[nNivel], Len(Eval(aBQuebra[nNivel])))+")"
	Impr_SubTot(000,cTexto, .F., "-", .T., .F., aTotal[nNivel], lQuebPag)
EndIf	

aTotal[nNivel-1]+= aTotal[nNivel]
aTotal[nNivel] := 0 

Return NIL	

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออออออออหออออออัอออออออออออออออออหอออออัอออออออออออปฑฑ
ฑฑบPrograma  ณImpr_SubContr    บAutor ณPaulo Carnelossi บData ณ 22/01/04  บฑฑ
ฑฑฬออออออออออุอออออออออออออออออสออออออฯอออออออออออออออออสอออออฯอออออออออออนฑฑ
ฑฑบDesc.     ณImprime dados do Sub-Contrato                                   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function	Impr_SubContr(aQuebra, aBQuebra, nNivel, lForce)
Local cCompara 
Local lCentr := .F.
Local lImpr  := mv_par08+mv_par09 != mv_par10+mv_par11

DEFAULT lForce := .T.

cCompara := R019Quebra(aBQuebra, nNivel)

If aQuebra[nNivel] <> cCompara .OR. lForce
	If li > 55
		cabec(cTitulo,cabec1,cabec2,nomeprog,tamanho,nTipo)
		//Impr_Operadora(mv_par01)
		Impr_Empresa(aQuebra, aBQuebra, nNivel-3)
		Impr_AnoMes(aQuebra, aBQuebra, nNivel-2, lImpr, lCentr)
		Impr_Contrato(aQuebra, aBQuebra, nNivel-1)
  	EndIf
	
	@ li, 005 PSay "Sub-Contrato: "+Eval(aBQuebra[nNivel]) + iif(BQC->(FieldPos("BQC_DESCRI")) > 0," - " + Posicione("BQC",1,xFilial("BQC")+PLSINTPAD()+Eval(aBQuebra[nNivel-3])+Eval(aBQuebra[nNivel-1])+Eval(aBQuebra[nNivel]),"BQC_DESCRI"),"")                             
	
	li++
	li++
	
EndIf               

If ! lForce
	aQuebra[nNivel]  := cCompara
EndIf	

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออออออออหออออออัอออออออออออออออออหออออออัออออออออออปฑฑ
ฑฑบPrograma  ณImpr_TotSubContr บAutor ณPaulo Carnelossi บ Data ณ 22/01/04 บฑฑ
ฑฑฬออออออออออุอออออออออออออออออสออออออฯอออออออออออออออออสออออออฯออออออออออนฑฑ
ฑฑบDesc.     ณImprime total por Contrato                                  บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function Impr_TotSubContr(aTotal, aQuebra, aBQuebra, nNivel, cTexto, lImpSubTot)
Local lQuebPag   := (R019Quebra(aBQuebra, nNivel-1)==aQuebra[nNivel-1])

If lImpSubTot
    If Li > 55
		cabec(cTitulo,cabec1,cabec2,nomeprog,tamanho,nTipo)
		//Impr_Operadora(mv_par01)
	EndIf	
	cTexto += "("+Right(aQuebra[nNivel], Len(Eval(aBQuebra[nNivel])))+")"
	Impr_SubTot(000,cTexto, .F., "-", .T., .F., aTotal[nNivel], lQuebPag)
EndIf	

aTotal[nNivel-1]+= aTotal[nNivel]
aTotal[nNivel] := 0

Return NIL	


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออออออหออออออัออออออออออออออออออหออออออัอออออออออออปฑฑ
ฑฑบPrograma  ณImpr_Titular   บAutor ณPaulo Carnelossi  บ Data ณ 23/01/04  บฑฑ
ฑฑฬออออออออออุอออออออออออออออสออออออฯออออออออออออออออออสออออออฯอออออออออออนฑฑ
ฑฑบDesc.     ณImprime dados do Titular  que se refere a qb do relatorio   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function	Impr_Titular(aQuebra, aBQuebra, nNivel, lForce, cArqTrab)
Local cAlias  := Alias()
Local lCentr  := .F.
Local lImpr   := mv_par08+mv_par09 != mv_par10+mv_par11
Local cCompara 
Local cCodUsr

If MV_PAR29 == 1
	cCodUsr := MV_PAR01 + (cArqTrab)->(BD6_CODEMP) + (cArqTrab)->(BD6_MATRIC)
Else
	cCodUsr := MV_PAR01 + (cArqTrab)->(BD6_CODEMP) + (cArqTrab)->(BD6_MATRIC) + (cArqTrab)->(BD6_TIPREG)
Endif

DEFAULT lForce := .T.

cCompara := R019Quebra(aBQuebra, nNivel)

dbSelectArea("BA1")
dbSetOrder(2)

If dbSeek(xFilial("BA1")+cCodUsr)
	If aQuebra[nNivel] <> cCompara .OR. lForce
		If li > 45
			cabec(cTitulo,cabec1,cabec2,nomeprog,tamanho,nTipo)
			//Impr_Operadora(mv_par01)
			Impr_Empresa(aQuebra, aBQuebra, nNivel-4)
			Impr_AnoMes(aQuebra, aBQuebra, nNivel-3, lImpr, lCentr, .F.)
			Impr_Contrato(aQuebra, aBQuebra, nNivel-2)
			Impr_SubContr(aQuebra, aBQuebra, nNivel-1)
		EndIf
	    
		@ li, 000 PSay BA1->(MV_PAR01+"."+BA1_CODEMP+"."+BA1_MATRIC+"."+BA1_TIPREG+"."+BA1_DIGITO+" "+;
		               		BA1_NOMUSR )
		li++
	EndIf
Else
		If li > 45 .OR. lForce
			cabec(cTitulo,cabec1,cabec2,nomeprog,tamanho,nTipo)
			//Impr_Operadora(mv_par01)
			Impr_Empresa(aQuebra, aBQuebra, nNivel-4)
			Impr_AnoMes(aQuebra, aBQuebra, nNivel-3, lImpr, lCentr, .F.)
			Impr_Contrato(aQuebra, aBQuebra, nNivel-2)
			Impr_SubContr(aQuebra, aBQuebra, nNivel-1)
		EndIf
	    
		@ li, 010 PSay Transform(Left(cCompara,8)+Right(cCompara,6),"@R 9999.9999.999999") + "*** NAO ENCONTRADO CADASTRO ***"
		li++

EndIf

If ! lForce
	aQuebra[nNivel]  := cCompara
EndIf

dbSelectArea(cAlias)

Return                                                                 


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออออออออหออออออัอออออออออออออออออหออออออัออออออออออปฑฑ
ฑฑบPrograma  ณImpr_TotTitular  บAutor ณPaulo Carnelossi บ Data ณ 22/01/04 บฑฑ
ฑฑฬออออออออออุอออออออออออออออออสออออออฯอออออออออออออออออสออออออฯออออออออออนฑฑ
ฑฑบDesc.     ณImprime total por Familia (matricula/titular)               บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function Impr_TotTitular(aTotal, aQuebra, aBQuebra, nNivel, cTexto, lImpSubTot)

If lImpSubTot

    If Li > 55
		cabec(cTitulo,cabec1,cabec2,nomeprog,tamanho,nTipo)
		//Impr_Operadora(mv_par01)
	EndIf	
	cTexto += "("+Right(aQuebra[nNivel], Len(Eval(aBQuebra[nNivel])))+")"
	Impr_SubTot(000,cTexto, .F., "-", .T., .F., aTotal[nNivel], .F.)
EndIf	

aTotal[nNivel-1]+= aTotal[nNivel]
aTotal[nNivel] := 0 
If mv_par26==1
	@ Li, 000 PSay PadC("*** BASE DE CALCULO INSS PARA O TITULAR     "+;
				Transform(aTotal[7], "@E 999,999,999.99")+;
				"     VALOR DO INSS DO TITULAR ("+StrZero(nPerINSS, 2)+"%)       "+;
				Transform(aTotal[7]*(nPerINSS/100), "@E 9,999,999.99"), 132)
	Li += 2
	aTotal[8] += aTotal[7]
	aTotal[7] := 0
EndIf

Return NIL	

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออออออหออออออัอออออออออออออออออหออออออัออออออออออออปฑฑ
ฑฑบPrograma  ณImpr_TotGer    บAutor ณPaulo Carnelossi บ Data ณ 22/01/04   บฑฑ
ฑฑฬออออออออออุอออออออออออออออสออออออฯอออออออออออออออออสออออออฯออออออออออออนฑฑ
ฑฑบDesc.     ณImprime total geral por operadora                           บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function Impr_TotGer(cArqTrab, nTotGer, cTexto, lImpSubTot)

If lImpSubTot
    If Li > 55
		cabec(cTitulo,cabec1,cabec2,nomeprog,tamanho,nTipo)
		//Impr_Operadora(mv_par01)
	EndIf	

	@ li, 000 PSay "*** TOTAL GERAL ***"
    li++
	
	Impr_SubTot(000,cTexto, .F., "-", .T., .T., nTotGer, .F.)

EndIf	

Return NIL	

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออออออหออออออัออออออออออออออออออหออออออัอออออออออออปฑฑ
ฑฑบPrograma  ณR019Quebra     บAutor ณPaulo Carnelossi  บ Data ณ 22/01/04  บฑฑ
ฑฑฬออออออออออุอออออออออออออออสออออออฯออออออออออออออออออสออออออฯอออออออออออนฑฑ
ฑฑบDesc.     ณRetorna string com dados do aBQuebra ate o nivel informado  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function R019Quebra(aBQuebra, nNivel)
Local cRetorno := ""

AEVAL(aBQuebra, { |cX,nX| cRetorno += Eval(aBQuebra[nX]) } ,  1,  nNivel) 

Return(cRetorno)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออหออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณDetalheRel บAutor ณPaulo Carnelossi    บ Data ณ  23/09/03   บฑฑ
ฑฑฬออออออออออุอออออออออออสออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณImprime detalhe do relatorio quando existir agrupamentos    บฑฑ
ฑฑบ          ณde acordo com aCondicao (array contendo blocos de codigos)  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function DetalheRel(aCondicao, nNivel, cArqTrab)

AEVAL(aCondicao,;
				{|cX, nX| (cArqTrab)->(Eval(aCondicao[nX][ANTES_LACO],nX)) } ,  1,  nNivel)

//zerar contador
aCondicao[nNivel][6] := 0

While (cArqTrab)->( ! Eof() .And. AvaliaCondicao(aCondicao, nNivel, cArqTrab) )

         If lConsol
            BDH->(DbSetOrder(3))
            If ! ( BDH->(DbSeek(xFilial("BDH")+(cArqTrab)->(BD6_OPEUSR+BD6_CODEMP+BD6_MATRIC+BD6_TIPREG+BD6_ANOMES+BD6_SEQPF))) .And. BDH->BDH_STATUS == "1" )
               (cArqTrab)->(DbSkip())
               Loop
            Endif
         Endif      

		(cArqTrab)->(Eval(aCondicao[nNivel][PROC_LACO], nNivel))
		
		If nNivel < Len(aCondicao)  // avanca para proximo nivel
			DetalheRel(aCondicao, nNivel+1, cArqTrab)
		EndIf	
	   
End

(cArqTrab)->(Eval(aCondicao[nNivel][DEPOIS_LACO],nNivel))

If nNivel > 1
	aCondicao[nNivel-1][6] += aCondicao[nNivel][6]
EndIf
						
Return NIL


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออออหออออออัออออออออออออออออออออหออออออัออออออออออปฑฑ
ฑฑบPrograma  ณAvaliaCondicaoบAutor ณPaulo Carnelossi    บ Data ณ 23/09/03 บฑฑ
ฑฑฬออออออออออุออออออออออออออสออออออฯออออออออออออออออออออสออออออฯออออออออออนฑฑ
ฑฑบDesc.     ณavalia condicao while (auxiliar a funcao DetalheRel()       บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function AvaliaCondicao(aCondicao, nNivel, cArqTrab)
Local aAux := {}, lCond := .T., lRet := .T., nY
AEVAL(aCondicao,;
				{|cX, nX| aAdd(aAux,lCond:=(cArqTrab)->(Eval(aCondicao[nX][COND_LACO], nX))) } ,  1,  nNivel) 

For nY := 1 TO Len(aAux)
    If ! aAux[nY]
    	 lRet := .F.
    	 Exit
    EndIf
Next    

Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออหออออออัอออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณImpr_SubTot บAutor ณPaulo Carnelossi   บ Data ณ  23/09/03   บฑฑ
ฑฑฬออออออออออุออออออออออออสออออออฯอออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณImprime linha de sub-total/total geral                      บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function Impr_SubTot(nCol,cTexto,lAlinDir, cSinal, lImprTot, lImprLinSep, nQuant, lQuebra)

nCol := If(nCol == NIL, 000, nCol)
lAlinDir := If(lAlinDir == NIL, .T., lAlinDir)
cTexto := If(cTexto == NIL, "Total", cTexto)
cSinal := If(cSinal == NIL, "-", cSinal)
lImprTot := If(lImprTot == NIL, .T., lImprTot)

If lImprTot
	If lAlinDir
		@ li, nCol Psay PadR(cTexto+IIF(MV_PAR30==1,": ","..........: ")+Transform(nQuant,"@E 999,999,999.99"),132-nCol)
	Else
		@ li, nCol Psay PadL(cTexto+IIF(MV_PAR30==1,": ","..........: ")+Transform(nQuant,"@E 999,999,999.99"),132-nCol)
	EndIf
	li++
EndIf	

If lImprLinSep
	@ li, nCol Psay Repl(cSinal,132-nCol)
	li++
EndIf	

If lQuebra
	Li := 80
EndIf
	
Return NIL

Static Function CriaNovoParSX1()
Local cPerg := "PLR019" 

SX1->(DbSetOrder(1))
If ! SX1->(DbSeek(cPerg+Space(Len(SX1->X1_GRUPO)- Len(cPerg))+"28"))
   SX1->(RecLock("SX1",.T.))
   SX1->X1_GRUPO   := "PLR019"
   SX1->X1_ORDEM   := "28"
   SX1->X1_PERGUNT := "Fase"
   SX1->X1_VARIAVL := "mv_cht"
   SX1->X1_TIPO    := "C"
   SX1->X1_TAMANHO := 1
   SX1->X1_GSC     := "C"
   SX1->X1_VAR01   := "mv_par28"
   SX1->X1_DEF01   := "Conf/Pronta/Fat"
   SX1->X1_DEF02   := "Em Conferencia"
   SX1->X1_DEF03   := "Pronta"
   SX1->X1_DEF04   := "Faturada"
   SX1->X1_DEF05   := "Pronta/Faturada"
   SX1->(MsUnLock())  
Endif   

If ! SX1->(DbSeek(cPerg+Space(Len(SX1->X1_GRUPO)- Len(cPerg))+"29"))
   SX1->(RecLock("SX1",.T.))
   SX1->X1_GRUPO   := "PLR019"
   SX1->X1_ORDEM   := "29"
   SX1->X1_PERGUNT := "Imprimir Nome"
   SX1->X1_VARIAVL := "mv_chu"
   SX1->X1_TIPO    := "C"
   SX1->X1_TAMANHO := 1
   SX1->X1_GSC     := "C"
   SX1->X1_VAR01   := "mv_par29"
   SX1->X1_DEF01   := "Titular"
   SX1->X1_DEF02   := "Usuario"
   SX1->(MsUnLock())  
Endif   

If ! SX1->(DbSeek(cPerg+Space(Len(SX1->X1_GRUPO)- Len(cPerg))+"30"))
   SX1->(RecLock("SX1",.T.))
   SX1->X1_GRUPO   := "PLR019"
   SX1->X1_ORDEM   := "30"
   SX1->X1_PERGUNT := "Imprime Senha"
   SX1->X1_VARIAVL := "mv_chv"
   SX1->X1_TIPO    := "C"
   SX1->X1_TAMANHO := 1
   SX1->X1_GSC     := "C"
   SX1->X1_VAR01   := "mv_par30"
   SX1->X1_DEF01   := "Sim"
   SX1->X1_DEF02   := "Nao"
   SX1->(MsUnLock())  
Endif   
     
If ! SX1->(DbSeek(cPerg+Space(Len(SX1->X1_GRUPO)- Len(cPerg))+"31"))
   SX1->(RecLock("SX1",.T.))
   SX1->X1_GRUPO   := "PLR019"
   SX1->X1_ORDEM   := "31"
   SX1->X1_PERGUNT := "% INSS"
   SX1->X1_VARIAVL := "mv_chx"
   SX1->X1_TIPO    := "N"
   SX1->X1_TAMANHO := 17  
   SX1->X1_DECIMAL := 2
   SX1->X1_GSC     := "G"
   SX1->X1_VAR01   := "mv_par31"
   SX1->(MsUnLock())
Endif            

If ! SX1->(DbSeek(cPerg+Space(Len(SX1->X1_GRUPO)- Len(cPerg))+"32"))
   SX1->(RecLock("SX1",.T.))
   SX1->X1_GRUPO   := "PLR019"
   SX1->X1_ORDEM   := "32"
   SX1->X1_PERGUNT := "Somente guias nao cobradas?"
   SX1->X1_VARIAVL := "mv_chz"
   SX1->X1_TIPO    := "C"
   SX1->X1_TAMANHO := 1
   SX1->X1_GSC     := "C"
   SX1->X1_VAR01   := "mv_par32"
   SX1->X1_DEF01   := "Sim"
   SX1->X1_DEF02   := "Nao"
   SX1->(MsUnLock())  
Else
   SX1->(RecLock("SX1",.F.))
   SX1->X1_PERGUNT := "Somente guias nao cobradas?"
   SX1->(MsUnLock())  
Endif   

Return
