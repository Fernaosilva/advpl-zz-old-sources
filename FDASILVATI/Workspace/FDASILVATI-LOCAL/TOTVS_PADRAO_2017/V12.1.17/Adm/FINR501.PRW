#INCLUDE "FINR501.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "FILEIO.CH"
#INCLUDE "fwcommand.ch"

Static _oFINR5011
Static __lExFO0 := .F.

//-------------------------------------------------------------------
/*/{Protheus.doc} FINR501
Relat๓rio de Liquida็๕es Financeiras (Contas a Receber)

@author Alvaro Camillo Neto
@since 04/02/2010
/*/
//-------------------------------------------------------------------
Function FinR501()
Local oReport
Private cPerg := "FIN501"

Fr501MotBx("LIQ","LIQUIDACAO","ANSS")

oReport := ReportDef()
oReport:PrintDialog()

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} ReportDef
Defini็ใo do layout do relat๓rio

@author Daniel Batori
@since  10/07/2006
/*/
//-------------------------------------------------------------------
Static Function ReportDef()
Local oReport		:= Nil
Local oSection1		:= Nil
Local oSection11	:= Nil
Local aTam1			:= {}
Local aTam2			:= {}
Local aTam3			:= {}
Local nTamLiq		:= 0
Local aTamCHQ		:= {}
Local nTamCHQ		:= 0
Local oSecFil		:= Nil
Local nTamE1NUM		:= 0

oReport := TReport():New("FINR501",STR0001,"FIN501",;//"Liquidacoes Financeiras"
{|oReport| ReportPrint(oReport)},STR0002+STR0003)//"Este relatorio irแ imprimir o extrato de Liquidacoes "##"Financeiras."

Pergunte("FIN501", .F.)

aTam1 := TamSX3("E1_NUMLIQ")
aTam2 := TamSX3("E1_CLIENTE")
aTam3 := TamSX3("E1_LOJA")
nTamLiq :=	LEN(STR0004) + aTam1[1] + aTam2[1] + aTam3[1] + 15 //"LIQUIDACAO : "

nTamCHQ := 2 // considerar os 2 tracos
aTamCHQ := TamSX3("E1_BCOCHQ")
nTamCHQ += aTamCHQ[1]
aTamCHQ := TamSX3("E1_AGECHQ")
nTamCHQ += aTamCHQ[1]
aTamCHQ := TamSX3("E1_CTACHQ")
nTamCHQ += aTamCHQ[1]
nTamE1NUM := TamSX3("E1_NUM")[1]+2//Margem

oSection1 := TRSection():New(oReport,STR0005,{"TRB","SE1"},)//"No. da Liquida็ใo"
TRCell():New(oSection1,"LIQUIDA" ,,STR0005,,nTamLiq,.F.,)//"No. da Liquida็ใo"
oSection1:SetHeaderSection(.F.)

nTamStat := 15

oSection11 := TRSection():New(oSection1,STR0006,{"TRB","SE1"},) // "Titulos Liquidados"
TRCell():New(oSection11,"E1_PREFIXO" ,"SE1",STR0007,,,.F.,)  //"PRF"
TRCell():New(oSection11,"E1_NUM" ,"SE1",STR0008,,nTamE1NUM,.F.,)  //"NUMERO"
TRCell():New(oSection11,"E1_PARCELA" ,"SE1",STR0009,,,.F.,)  //"PARCELA"
TRCell():New(oSection11,"E1_TIPO" ,"SE1",STR0010,,,.F.,)  //"TIPO"
TRCell():New(oSection11,"E1_EMISSAO" ,"SE1",STR0011,,,.F.,)  //"EMISSAO"
TRCell():New(oSection11,"E1_EMITCHQ" ,"SE1",STR0012,,,.F.,)  //"EMITENTE"
TRCell():New(oSection11,"VALOR",,STR0013,"@E 9,999,999,999.99",16,.F.,)  //"VALOR"
TRCell():New(oSection11,"VALORLIQ",,STR0035,"@E 9,999,999,999.99",16,.F.,)  //"VALOR LIQUIDADO"
TRCell():New(oSection11,"JUROS",,STR0014,"@E 9,999,999.99",12,.F.,)  //"JUROS"
TRCell():New(oSection11,"DESCONTOS",,STR0015,"@E 9,999,999.99",12,.F.,)  //"DESCONTOS"
TRCell():New(oSection11,"ACESSORIO",,STR0036,"@E 9,999,999.99",12,.F.,)  //"Vlr. Acessorio"
TRCell():New(oSection11,"E1_BCOCHQ" ,"SE1",STR0016+"-"+STR0017+"-"+STR0018,,nTamCHQ,.F.,)  //"BANCO"##"AGENCIA"##"CONTA"
TRCell():New(oSection11,"STATUS" ,,STR0029,,nTamStat,.F.,)  //"STATUS"

oSection11:Cell("E1_EMISSAO"):SetSize(15)

//GESTAO - inicio
//Relacao das filiais selecionadas para compor o relatorio
oSecFil := TRSection():New(oReport,"SECFIL",{"SE1","SED"})
TRCell():New(oSecFil,"CODFIL" ,,STR0030,/*Picture*/,20,/*lPixel*/,/*{|| code-block de impressao }*/)	//"C๓digo"
TRCell():New(oSecFil,"EMPRESA",,STR0031,/*Picture*/,60,/*lPixel*/,/*{|| code-block de impressao }*/)	//"Empresa"
TRCell():New(oSecFil,"UNIDNEG",,STR0032,/*Picture*/,60,/*lPixel*/,/*{|| code-block de impressao }*/)	//"Unidade de neg๓cio"
TRCell():New(oSecFil,"NOMEFIL",,STR0033,/*Picture*/,60,/*lPixel*/,/*{|| code-block de impressao }*/)	//"Filial"
//GESTAO - fim

Return oReport

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณPrograma  ณReportPrintณ Autor ณDaniel Batori          ณ Data ณ10.07.06  ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri…o ณA funcao estatica ReportDef devera ser criada para todos os  ณฑฑ
ฑฑณ          ณrelatorios que poderao ser agendados pelo usuario.           ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณRetorno   ณNenhum                                                       ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณParametrosณExpO1: Objeto Report do Relat๓rio                            ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ   DATA   ณ Programador   ณManutencao efetuada                          ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ          ณ               ณ                                             ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function ReportPrint(oReport)
Local oSection1		:= oReport:Section(1)
Local oSection11	:= oReport:Section(1):Section(1)
Local cAlias1		:= GetNextAlias()
Local cAlias2		:= GetNextAlias()
Local cWhere		:= ""
Local aCampos		:= {}
Local aTam			:= {}
Local cCondE5		:= ""
Local cIndexSE5		:= ""
Local cChaveSE5		:= ""
Local nIndex		:= 0
Local cCondE1		:= ""
Local nTaxa			:= 1
Local nValor		:= 0
Local lParcial		:= .F.
Local cChvTit		:= ""
Local nJurDesc		:= 0
//Gestao
Local cFilAtu		:= cFilAnt
Local lGestao		:= ( FWSizeFilial() > 2 ) 	// Indica se usa Gestao Corporativa
Local lSE1Excl		:= Iif( lGestao, FWModeAccess("SE1",1) == "E", FWModeAccess("SE1",3) == "E")
Local lSE5Excl		:= Iif( lGestao, FWModeAccess("SE5",1) == "E", FWModeAccess("SE5",3) == "E")
Local lQuery		:= IfDefTopCTB() // verificar se pode executar query (TOPCONN)
Local aSelFil		:= {}
Local aTmpFil		:= {}
Local cTmpSE1Fil	:= ""
Local cTmpSE5Fil 	:= ""
Local bWhile 		:= {|| .T. }
Local nX 			:= 0
Local oSecFil		:= oReport:Section("SECFIL")
Local cFilSE1		:= ""
Local cFilSE5		:= ""
Local nVAcess		:= 0
Local cChaveTit 	:= ""
Local aIDORIG		:= {}
Local i 			:= 0

Pergunte(cPerg,.F.)

__lExFO0 := TableInDic('FO0') .And. TableInDic('FO1') .And. TableInDic('FO2')

//Gestao
//Selecao de filiais
nRegSM0 := SM0->(Recno())
If lQuery .And. lSE1Excl .And. lSE5Excl .And. mv_par08 == 1
	aSelFil := FwSelectGC()
EndIf

If Empty(aSelFil)
	aSelFil := {cFilAnt}
EndIf

SM0->(DbGoTo(nRegSM0))

If Len(aSelFil) > 1
	cRngFilSE1 := GetRngFil( aSelFil, "SE1", .T., @cTmpSE1Fil )
	aAdd(aTmpFil, cTmpSE1Fil)
	cRngFilSE5 := GetRngFil( aSelFil, "SE5", .T., @cTmpSE5Fil )
	aAdd(aTmpFil, cTmpSE5Fil)
EndIf

//Gestao
//Imprime a lista de filiais selecionadas para o relatorio
If Len(aSelFil) > 1
	aSM0 := FWLoadSM0()
	nTamEmp := Len(FWSM0LayOut(,1))
	nTamUnNeg := Len(FWSM0LayOut(,2))
	cTitulo := oReport:Title()
	oReport:SetTitle(cTitulo + " (" + STR0034 + ")")		//"Filiais selecionadas para o relatorio"
	nTamTit := Len(oReport:Title())
	oSecFil:Init()
	oSecFil:Cell("CODFIL"):SetBlock({||cFilSel})
	oSecFil:Cell("EMPRESA"):SetBlock({||aSM0[nLinha,SM0_DESCEMP]})
	oSecFil:Cell("UNIDNEG"):SetBlock({||aSM0[nLinha,SM0_DESCUN]})
	oSecFil:Cell("NOMEFIL"):SetBlock({||aSM0[nLinha,SM0_NOMRED]})
	For nX := 1 To Len(aSelFil)
		nLinha := Ascan(aSM0,{|sm0|,sm0[SM0_CODFIL] == aSelFil[nX]})
		If nLinha > 0
			cFilSel := Substr(aSM0[nLinha,SM0_CODFIL],1,nTamEmp)
			cFilSel += " "
			cFilSel += Substr(aSM0[nLinha,SM0_CODFIL],nTamEmp + 1,nTamUnNeg)
			cFilSel += " "
			cFilSel += Substr(aSM0[nLinha,SM0_CODFIL],nTamEmp + nTamUnNeg + 1)
			oSecFil:PrintLine()
		EndIf
	Next nX
	oReport:SetTitle(cTitulo)
	oSecFil:Finish()
	oReport:EndPage()
EndIf

dbSelectArea("SE5")
//Gestao
//Monto expressao para Query
If Len(aSelFil) > 1
	cFilSE5 := " E5_FILIAL "+ cRngFilSE5 + " AND "
Else
	cFilSE5 := " E5_FILIAL = '"+ xFilial("SE5",aSelFil[1]) + "' AND "
Endif
cFilSE5 := "%" + cFilSE5 + "%"

dbSelectArea("SE1")
//Gestao
//Monto expressao para Query
If Len(aSelFil) > 1
	cFilSE1 := " E1_FILIAL "+ cRngFilSE1 + " AND "
Else
	cFilSE1 := " E1_FILIAL = '"+ xFilial("SE1",aSelFil[1]) + "' AND "
Endif
cFilSE1 := "%" + cFilSE1 + "%"

cWhere := " AND E5_DOCUMEN >= '"+ PADR(mv_par01,TamSx3("E5_DOCUMEN")[1]) + "' "
cWhere += " AND E5_DOCUMEN <= '"+ PADR(mv_par02,TamSx3("E5_DOCUMEN")[1]) + "' "
cWhere += " AND E5_DOCUMEN <> '"+ Space(TamSx3("E5_DOCUMEN")[1]) + "'"
cWhere := "%" + cWhere + "%"

//baixados
BeginSql Alias cAlias1

	SELECT SE5.*
	FROM %table:SE5% SE5
	WHERE
			%exp:cFilSE5%
			E5_CLIFOR >= %exp:mv_par03% AND
			E5_CLIFOR <= %exp:mv_par04% AND
			E5_MOTBX = 'LIQ' AND
			E5_SITUACA <> 'C' AND
			E5_RECPAG = 'R' AND
			E5_TIPODOC = 'BA' AND
			SE5.%NotDel%
			%Exp:cWhere%
EndSQL

cWhere := " AND E1_NUMLIQ <> '"+ Space(TamSx3("E1_NUMLIQ")[1]) + "'"
If !__lExFO0
	cWhere := "AND  (E1_BCOCHQ <> ' ' OR E1_TIPO = 'NCC') "
EndIf
cWhere := "%" + cWhere + "%"
//gerados SE1
BeginSql Alias cAlias2
	column E1_EMISSAO as Date
	SELECT SE1.*
	FROM %table:SE1% SE1
	WHERE
			%exp:cFilSE1%
			E1_CLIENTE >= %exp:mv_par03% AND
			E1_CLIENTE <= %exp:mv_par04% AND
			E1_NUMLIQ >=  %exp:mv_par01% AND
			E1_NUMLIQ <= %exp:mv_par02% AND
			SE1.%NotDel%
			%Exp:cWhere%
EndSQL

aTam:=TamSX3("E1_CLIENTE")
AADD(aCampos,{"CLIENTE" ,"C",aTam[1],aTam[2]})
aTam:=TamSX3("E1_LOJA")
AADD(aCampos,{"LOJA"   ,"C",aTam[1],aTam[2]})
aTam:=TamSX3("E1_NUMLIQ")
AADD(aCampos,{"NUMLIQ" ,"C",aTam[1],aTam[2]})
AADD(aCampos,{"PREFIXO","C",3,0})
aTam:=TamSX3("E1_NUM")
AADD(aCampos,{"NUMTIT" ,"C",aTam[1],aTam[2]})
aTam:=TamSX3("E1_PARCELA")
AADD(aCampos,{"PARCELA","C",aTam[1],aTam[2]})
aTam:=TamSX3("E1_TIPO")
AADD(aCampos,{"TIPO"   ,"C",aTam[1],aTam[2]})
AADD(aCampos,{"MOEDA"  ,"N",2,0})
aTam:=TamSX3("E1_EMISSAO")
AADD(aCampos,{"EMISSAO","D",aTam[1],aTam[2]})
AADD(aCampos,{"EMITENTE","C",40,0})
AADD(aCampos,{"VALOR"  ,"N",18,2})
AADD(aCampos,{"VALORLIQ"  ,"N",18,2})
AADD(aCampos,{"JUROS"  ,"N",18,2})
AADD(aCampos,{"DESCONT","N",18,2})
aTam:=TamSX3("E1_BCOCHQ")
AADD(aCampos,{"BANCO","C",aTam[1],aTam[2]})
aTam:=TamSX3("E1_AGECHQ")
AADD(aCampos,{"AGENCIA","C",aTam[1],aTam[2]})
aTam:=TamSX3("E1_CTACHQ")
AADD(aCampos,{"CONTA","C",aTam[1],aTam[2]})
AADD(aCampos,{"BG"     ,"C", 1,0}) // Baixado ou Gerado
AADD(aCampos,{"TIPOBX"  ,"C",1,0})
AADD(aCampos,{"IDORIG"  ,"C",50,0})

If _oFINR5011 <> Nil
	_oFINR5011:Delete()
	_oFINR5011 := Nil
Endif

_oFINR5011 := FWTemporaryTable():New( "Trb" )  
_oFINR5011:SetFields(aCampos) 	
_oFINR5011:AddIndex("1", {"NUMLIQ","BG","PREFIXO","NUMTIT","PARCELA","TIPO"}) 

//------------------
//Cria็ใo da tabela temporaria
//------------------
_oFINR5011:Create()				

// Titulos Gerados na liquidacao - SE1
If mv_par05 != 2
	While (cAlias2)->(!Eof())
		If MV_PAR06 <> 1
			DbSelectArea( "SM2" )
			SM2->( DbSetOrder( 1 ) )
			If SM2->( DbSeek( DtoS( IIf( MV_PAR06 == 2, DDATABASE, (cAlias2)->E1_EMISSAO ) ) ) )
				If FieldPos( "M2_MOEDA" + MV_PAR07 ) > 0
					nTaxa := SM2->&( "M2_MOEDA" + MV_PAR07 )
				EndIf
			EndIf
		EndIf

		DBSelectArea("Trb")
		RecLock("Trb",.T.)
		Trb->CLIENTE	:= (cAlias2)->E1_CLIENTE
		Trb->LOJA		:= (cAlias2)->E1_LOJA
		Trb->NUMLIQ		:= (cAlias2)->E1_NUMLIQ
		Trb->PREFIXO	:= (cAlias2)->E1_PREFIXO
		Trb->NUMTIT		:= (cAlias2)->E1_NUM
		Trb->PARCELA	:= (cAlias2)->E1_PARCELA
		Trb->TIPO		:= (cAlias2)->E1_TIPO
		Trb->EMISSAO	:= (cAlias2)->E1_EMISSAO
		Trb->VALOR		:= iif( MV_PAR06 == 1, (cAlias2)->E1_VALOR, xMoeda((cAlias2)->E1_VALOR, (cAlias2)->E1_MOEDA, val(MV_PAR07), IIf( MV_PAR06 == 2, DDATABASE, (cAlias2)->E1_EMISSAO ) ) )
		Trb->JUROS		:= (cAlias2)->E1_ACRESC
		Trb->BANCO		:= (cAlias2)->E1_BCOCHQ
		Trb->AGENCIA	:= (cAlias2)->E1_AGECHQ
		Trb->CONTA		:= (cAlias2)->E1_CTACHQ
		Trb->EMITENTE 	:= Substr((cAlias2)->E1_EMITCHQ,1,40)
		Trb->BG			:= "G"	// Gerado
		Trb->TIPOBX		:= ""
		MsUnlock()
		(cAlias2)->(dbSkip())
	Enddo
Endif

// Titulos Baixados na liquidacao
If mv_par05 != 3
	While (cAlias1)->(!Eof())
		If MV_PAR06 <> 1
			DbSelectArea( "SM2" )
			SM2->( DbSetOrder( 1 ) )
			If SM2->( DbSeek( IIf( MV_PAR06 == 2, DtoS( DDATABASE ), (cAlias1)->E5_DATA ) ) )
				If FieldPos( "M2_MOEDA" + MV_PAR07 ) > 0
					nTaxa := SM2->&( "M2_MOEDA" + MV_PAR07 )
				EndIf
			EndIf
		EndIf

		SE1->(dbSetOrder(2)) //E1_FILIAL+E1_CLIENTE+E1_LOJA+E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO
		SE1->(MsSeek(xFilial("SE1",(cAlias1)->E5_FILORIG)+(cAlias1)->(E5_CLIFOR+E5_LOJA+E5_PREFIXO+E5_NUMERO+E5_PARCELA+E5_TIPO)))

		DBSelectArea("Trb")
		RecLock("Trb",.T.)
		Trb->CLIENTE	:= (cAlias1)->E5_CLIFOR
		Trb->LOJA		:= (cAlias1)->E5_LOJA
		Trb->NUMLIQ		:= Substr((cAlias1)->E5_DOCUMEN,1,6)
		Trb->PREFIXO	:= (cAlias1)->E5_PREFIXO
		Trb->NUMTIT		:= (cAlias1)->E5_NUMERO
		Trb->PARCELA	:= (cAlias1)->E5_PARCELA
		Trb->TIPO		:= (cAlias1)->E5_TIPO
		Trb->EMISSAO	:= SE1->E1_EMISSAO
		nValor			:= IIf( MV_PAR06 == 1, SE1->E1_VALOR, xMoeda( SE1->E1_VALOR, SE1->E1_MOEDA, VAL(MV_PAR07), IIf( MV_PAR06 == 2, DDATABASE, SE1->E1_EMISSAO ) ) )	
		Trb->VALOR		:= nValor
		Trb->VALORLIQ	:= (cAlias1)->E5_Valor
		Trb->JUROS		:= (cAlias1)->E5_VLJUROS
		Trb->DESCONT	:= (cAlias1)->E5_VLDESCO
		Trb->EMITENTE 	:= SUBSTR(SE1->E1_EMITCHQ,1,40)
		Trb->BG			:= "B"	// Baixado
		
		If (cAlias1)->E5_SITUACA <> 'C' .AND. (cAlias1)->E5_MOTBX == 'LIQ'
			Trb->IDORIG		:= (cAlias1)->E5_IDORIG
		EndIF
		
		//Verifica Baixas Parciais
		cChvTit  := xFilial("SE5",(cAlias1)->E5_FILORIG)+(cAlias1)->(E5_PREFIXO+E5_NUMERO+E5_PARCELA+E5_TIPO+E5_CLIFOR)
		nJurDesc := (cAlias1)->E5_VLJUROS + (cAlias1)->E5_VLDESCO

		aAreaSE5 := SE5->(GetArea())
		dbSelectArea("SE5")
		dbSetOrder(7)

		If dbSeek(cChvTit)
			While SE5->( ! EoF() .And. E5_FILIAL+E5_PREFIXO+E5_NUMERO+E5_PARCELA+E5_TIPO+E5_CLIFOR == cChvTit )
				If SE5->E5_TIPODOC == "BA" 		.And. ;
				   ! SE5->E5_SITUACA $ "C,E,X" 	.And. ;
				   nValor > (SE5->E5_VALOR - nJurDesc)
					If SE1-> E1_SALDO != 0
						lParcial := .T.
						Exit
					EndIf
				EndIf
				SE5->(dbSkip())
			Enddo
		EndIf

		If lParcial
			Trb->TIPOBX := "P" //Parcial
		Else
			Trb->TIPOBX := "T" //Total
		EndIf

		Trb->( MsUnlock() )

		lParcial := .F.

		SE5->(RestArea(aAreaSE5))

		(cAlias1)->(dbSkip())
	EndDo
EndIf

oReport:SetPageFooter(4,{|| If(!oSection11:Printing(),F501Legenda(oReport),"")})

oSection1:Cell("LIQUIDA"):SetBlock( {|| STR0004 + Trb->NUMLIQ + "-" + Trb->CLIENTE + "-" + Trb->LOJA + " - " + STR0020}) //"LIQUIDACAO : "##"A Receber"
TRPosition():New( oSection1, "SA1", 1, {|| xFilial("SA1") + Trb->CLIENTE + Trb->LOJA   })
TRPosition():New( oSection11, "SE1", 1, {|| xFilial("SE1") + Trb->PREFIXO + Trb->NUMTIT + Trb->PARCELA + Trb->TIPO})

oSection11:Cell("E1_PREFIXO"):SetBlock(	{|| Trb->PREFIXO })
oSection11:Cell("E1_NUM"	):SetBlock(	{|| Alltrim(Trb->NUMTIT) })
oSection11:Cell("E1_PARCELA"):SetBlock(	{|| Trb->PARCELA })
oSection11:Cell("E1_TIPO"	):SetBlock(	{|| Trb->TIPO })
oSection11:Cell("E1_EMISSAO"):SetBlock(	{|| Trb->EMISSAO })
oSection11:Cell("E1_EMITCHQ"):SetBlock(	{|| Trb->EMITENTE })
oSection11:Cell("VALOR"	   	):SetBlock(	{|| Trb->VALOR })
oSection11:Cell("VALORLIQ" 	):SetBlock(	{|| Trb->VALORLIQ })
oSection11:Cell("JUROS"	   	):SetBlock(	{|| Trb->JUROS })
oSection11:Cell("DESCONTOS"	):SetBlock(	{|| Trb->DESCONT })
oSection11:Cell("ACESSORIO"	):SetBlock(	{|| CalcVA(Trb->PREFIXO , Trb->NUMTIT , Trb->PARCELA , Trb->TIPO , Trb->CLIENTE , Trb->LOJA, Trb->IDORIG) })
oSection11:Cell("E1_BCOCHQ"	):SetBlock(	{|| If (Empty(Trb->(BANCO+AGENCIA+CONTA))," ", Trb->BANCO+"-"+Trb->AGENCIA+"-"+Trb->CONTA) })
oSection11:Cell("STATUS"   	):SetBlock(	{|| If(Trb->BG == "B",Iif(Trb->TIPOBX == "P",STR0021,STR0022),STR0023) })//"Baixa Parc. "##"Baixado"##"Gerado"

//Faz o alinhamento do cabecalho das celulas
oSection11:Cell("E1_PREFIXO"):SetHeaderAlign("CENTER")
oSection11:Cell("E1_NUM" 	):SetHeaderAlign("CENTER")
oSection11:Cell("E1_PARCELA"):SetHeaderAlign("CENTER")
oSection11:Cell("E1_TIPO"	):SetHeaderAlign("CENTER")
oSection11:Cell("E1_EMISSAO"):SetHeaderAlign("CENTER")
oSection11:Cell("E1_EMITCHQ"):SetHeaderAlign("CENTER")
oSection11:Cell("VALOR"		):SetHeaderAlign("RIGHT")
oSection11:Cell("VALORLIQ"	):SetHeaderAlign("RIGHT")
oSection11:Cell("JUROS" 	):SetHeaderAlign("RIGHT")
oSection11:Cell("ACESSORIO" ):SetHeaderAlign("RIGHT")
oSection11:Cell("DESCONTOS"	):SetHeaderAlign("RIGHT")
oSection11:Cell("E1_BCOCHQ"	):SetHeaderAlign("RIGHT")
oSection11:Cell("STATUS" 	):SetHeaderAlign("LEFT")

oSection11:SetHeaderPage(.T.)

oSection11:SetParentFilter({|cParam| Trb->(NUMLIQ+CLIENTE+LOJA) == cParam},{|| Trb->(NUMLIQ+CLIENTE+LOJA)})

TRFunction():New(oSection11:Cell("VALOR")		,"T_VAL" ,"SUM",,Iif(mv_par05 == 1,STR0024,STR0025),,{|| If(mv_par05==1,If(Trb->BG=="G",Trb->VALOR,Iif(Trb->JUROS>0,Trb->JUROS*(-1),0)), Trb->VALOR) },.T.,.F.) //"Total Liq. "##"Totais "
TRFunction():New(oSection11:Cell("JUROS")		,"T_JUR" ,"SUM",,Iif(mv_par05 == 1,STR0024,STR0025),,,.T.,.F.)//"Total Liq. "##"Totais "
TRFunction():New(oSection11:Cell("DESCONTOS")	,"T_DESC" ,"SUM",,Iif(mv_par05 == 1,STR0024,STR0025),,,.T.,.F.)//"Total Liq. "##"Totais "
TRFunction():New(oSection11:Cell("ACESSORIO")	,"T_ACES" ,"SUM",,Iif(mv_par05 == 1,STR0024,STR0025),,,.T.,.F.)//"Total Liq. "##"Totais "

oSection11:SetTotalInLine(.F.)
oSection11:SetTotalText(Iif(mv_par05 == 1,STR0024,STR0025)) //"Total Liq. "##"Totais "
oSection1:Print()

Trb->(dbCloseArea())

//Deleta tabela temporแria do banco de dados
If _oFINR5011 <> Nil
	_oFINR5011:Delete()
	_oFINR5011 := Nil
Endif

//Gestao
//Apagar o arquivo temporario de filiais criados no banco
For nX := 1 TO Len(aTmpFil)
	CtbTmpErase(aTmpFil[nX])
Next nX

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuncao    ณFR501MotBXบAutor  ณMarcelo Celi Marquesบ Data ณ  23/01/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Funcao criar automaticamente o motivo de baixa LIQ na      บฑฑ
ฑฑบ          ณ tabela Mot baixas                                          บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ FINR501                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function Fr501MotBx(cMot,cNomMot, cConfMot)
	Local lMotBxEsp	:= .F.
	Local aMotbx 	:= ReadMotBx(@lMotBxEsp)
	Local nHdlMot	:= 0
	Local I			:= 0
	Local cFile 	:= "SIGAADV.MOT"
	Local nTamLn	:= 19

	If lMotBxEsp
		nTamLn	:= 20
		cConfMot	:= cConfMot + "N"
	EndIf
	If ExistBlock("FILEMOT")
		cFile := ExecBlock("FILEMOT",.F.,.F.,{cFile})
	Endif

	If Ascan(aMotbx, {|x| Substr(x,1,3) == Upper(cMot)}) < 1
		nHdlMot := FOPEN(cFile,FO_READWRITE)
		If nHdlMot <0
			HELP(" ",1,"SIGAADV.MOT")
			Final("SIGAADV.MOT")
		Endif

		nTamArq:=FSEEK(nHdlMot,0,2)	// VerIfica tamanho do arquivo
		FSEEK(nHdlMot,0,0)			// Volta para inicio do arquivo

		For I:= 0 to  nTamArq step nTamLn // Processo para ir para o final do arquivo
			xBuffer:=Space(nTamLn)
			FREAD(nHdlMot,@xBuffer,nTamLn)
	    Next

		fWrite(nHdlMot,cMot+cNomMot+cConfMot+chr(13)+chr(10))
		fClose(nHdlMot)
	EndIf
Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณF501LegendaบAutor  ณMicrosiga           บ Data ณ  06/02/09   บฑฑ
ฑฑฬออออออออออุอออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Legenda do relatorio.                                       บฑฑ
ฑฑบ          ณ                                                             บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ                                                             บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function F501Legenda(oReport)

oReport:PrintText( STR0026 ) //"Observa็๕es: "
oReport:PrintText( STR0027 ) //"- Os tํtulos baixados sใo impressos com o valor original, independente da forma da baixa. "
oReport:PrintText( STR0028 ) //"- Os totalizadores consideram o valor total da liquida็ใo ou dos tํtulos gerados/baixados."

Return

//----------------------------------------------------------------------------
/*/{Protheus.doc} CalcVA
Fun็ใo responsavel por somar os valores acessorios de acordo com a FxLoadFK6

@author jose.aribeiro
@since 28/09/2016
@param cPrefixo
@param cNum
@param cParcela
@param cTipo
@param cCliente
@param cLoja
@param cIdOrig
@return nValorAce - Valor acessorio calculado
/*/
//----------------------------------------------------------------------------
Static Function CalcVA(cPrefixo,cNum,cParcela,cTipo,cCliente,cLoja,cIDORIG)
Local cChaveFK7		:= ""
Local cChave		:= ""
Local nValorAces	:= 0
Local lFxLoadFK6	:= ExistFunc('FxLoadFK6')
	
cChave := xFilial("SE1") + "|" + cPrefixo + "|" +  cNum + "|" + cParcela + "|" + cTipo + "|" +  cCliente + "|" + cLoja
cChaveFK7 := FINGRVFK7("SE1", cChave)

aAreaSE5 := SE5->(GetArea())

DbSelectArea("SE5")
SE5->( dbGoTop() ) 	
DBSetOrder(21) //E5_FILIAL,E5_IDORGI		
	
If DBSeek(xFilial("SE5") + cIDORIG )
	nValorAces += ( IIf(lFxLoadFK6, FxLoadFK6("FK1",SE5->E5_IDORIG,"VA")[1,2], 0) )
EndIf
	
RestArea( aAreaSE5 )
	
Return nValorAces