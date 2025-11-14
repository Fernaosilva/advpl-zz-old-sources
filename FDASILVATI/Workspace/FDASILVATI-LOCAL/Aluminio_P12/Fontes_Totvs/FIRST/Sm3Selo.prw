#include 'totvs.ch'
#INCLUDE "PROTHEUS.CH"
#INCLUDE 'ISAMQRy.Ch'

/*/{Protheus.doc} SmPergSelo
Pergunte dos parâmetros e busca das DIs
@author mateus.boiani
@since 29/06/2015
@version 1.0
@description
Pergunte dos parâmetros, cria tabelas temporárias,
Busca documentos de Importação (selecionando apenas produtos
cujo campo B1_CLASSE esteja preenchido)
/*/

Function SmPergSelo()
Local cPerg      := "SM3IPI"
Local aPerg      := {}
Local cArqu1     := ""
Local cArqu2     := ""
Local cArqu3     := ""
Local nX         := 0
Local nY         := 0
Local nZ		   := 0
Local nLen       := 0
Local nLen2      := 0
Local aProdDI    := {}
Local aSeqCancel := {}
Local cDI
Local dDate
Local cHora
Local aProds
Local cNumSeq
Local aDIs		   := {}
Local aStruct1   := {{"NDI",       "C",12,0},;
						{"DATE",      "D",08,0},;
						{"HORA",      "C",08,0},;
                     {"CLASSE",    "C",60,0},;
                     {"SALDO",     "N",14,3};
                    }

Local aStruct2   := {{"NDI",       "C",12,0},;
						{"DATE", 		"D",08,0},;
                     {"SERIE", 		"C",03,0},;
                     {"DOC",  		"C",09,0},;
                     {"PESSOA",		"C",06,0},;
                     {"CFOP",  		"C",05,0},;
                     {"NUMSEQ",		"C",06,0},;
                     {"HORA", 		"C",08,0},;
                     {"TIPO",		"C",01,0},;
                     {"QUANTM",		"N",14,3},;
                     {"OBS",  		"C",20,0};
                    }

Local aStruct3   := {{"NDI",       "C",12,0},;
                     {"SERIE", 		"C",03,0},;
                     {"DOC",  		"C",09,0},;
                     {"PESSOA",		"C",06,0},;
                     {"QUANTM",		"N",14,3},;
                     {"DESCRI",		"C",100,0},;
                     {"TIPO",		"C",01,0},;
                     {"CODPROD",	"C",15,0};
                    }

aPerg := SmPergunte(cPerg)

If Pergunte(cPerg,.T.)
//----------------------//
// TRBT - Cabeçalho     //
// TRBU - Movimentos    //
// TRBV - Detalhes      //
//----------------------//
	cArqu1 := CriaTrab(aStruct1,.T.)
	DbUseArea(.T.,,cArqu1,"TRBT",.F.,.F.)
	IndRegua("TRBT",cArqu1,"NDI+DTOS(DATE)+HORA",,,"Selecionando Registros...")

	cArqu2 := CriaTrab(aStruct2,.T.)
	DbUseArea(.T.,,cArqu2,"TRBU",.F.,.F.)
	IndRegua("TRBU",cArqu2,"NDI+DTOS(DATE)+SERIE+DOC+PESSOA+CFOP+NUMSEQ",,,"Selecionando Registros...")
	
	cArqu3 := CriaTrab(aStruct3,.T.)
	DbUseArea(.T.,,cArqu3,"TRBV",.F.,.F.)
	IndRegua("TRBV",cArqu3,"NDI+SERIE+DOC+PESSOA",,,"Selecionando Registros...")

	oReport:= ReportDef("SM3IPI")

	DbSelectArea("SWN")
	DbSetOrder(1)
	DbGoTop()
	While !EOF()
		If EMPTY(aDIs) .OR. ASCAN(aDIs, SWN->WN_DOC) = 0
			AADD(aDIs,SWN->WN_DOC)
			If Posicione("SF1", 1, SWN->(WN_DOC+WN_SERIE+WN_PESSOA+"1"),"F1_STATUS") == "2"
				AADD(aSeqCancel,{SWN->WN_DOC,Posicione("SD1",1,SWN->(WN_DOC+WN_SERIE+WN_PESSOA+"1"+WN_ITEM),"D1_NUMSEQ"),SWN->WN_NDI})
			EndIf
		EndIf
		DbSelectArea("SWN")
		DbSkip()
	EndDo
	
	XSELECT 	#(SWN->WN_NDI),;                                                           // 1 - DI
				#(SD1->D1_EMISSAO),;                                                       // 2 - Data de Emissão
				#(Posicione("SF1", 1, SWN->(WN_DOC+WN_SERIE+WN_PESSOA+"1"),"F1_HREMIS")),; // 3 - Hora de Emissão
 				#(GetClasse(SD1->D1_CODPROD, SD1->D1_LOTE)),;                              // 4 - Classe do Produto
 				#SUM(SD1->D1_QUANT),;                                                      // 5 - Quantidade
 				#ARRCONCAT(SD1->(D1_CODPROD + D1_LOTE)),;                                  // 6 - Produtos da DI
 				#(SD1->D1_NUMSEQ),;                                                        // 7 - Numero Sequencial
 				#(SWN->WN_DOC),;                                                           // 8 - Numero Doc
 				#(SWN->WN_SERIE),;                                                         // 9 - Serie
 				#(SWN->WN_PESSOA);                                                         // 10 - Pessoa
			FROM (TAB SWN ;
					ORDER 2 ;
					WHERE WN_FILIAL == ?xFilial('SWN')? .And. WN_NDI >= ?MV_PAR01? ;
							.And. WN_NDI <= ?MV_PAR02? ;
							.And. WN_TIPODOC == '2', ;
				TAB SD1 ;
                  ORDER 1 ;
                  FOR !Empty(Posicione("SB1", 1, SD1->D1_CODPROD, "B1_CLASSE")) .AND. ;
               		  POSICIONE("SF1", 2, SD1->(D1_PESSOA + D1_DOC + D1_SERIE), "F1_STATUS") != "2" .AND. ;
                      !Empty(Posicione("SB2", 2, SD1->(D1_CODPROD + D1_LOTE), "B2_CODPROD")) ;
                  WHERE D1_FILIAL == ?xFilial("SD1")? .AND.;
                        D1_DOC == ?SWN->WN_DOC? .AND.;
                        D1_SERIE == ?SWN->WN_SERIE? .AND.;
                        D1_PESSOA== ?SWN->WN_PESSOA? .AND. ;
                        D1_ITEM == ?SWN->WN_ITEM? .AND. ;
                        D1_TIPO == "1" ;
				);
			GROUP BY (SWN->WN_NDI) ;
			PROC (GrupoDI(aLine, aProdDI))

    nLen := Len(aProdDI)
    For nX     := 1 To nLen
		cDI     := aProdDI[nX, 1, 1]
		dDate   := aProdDI[nX, 1, 2]
		cHora   := aProdDI[nX, 1, 3]
		cNumSeq := aProdDI[nX, 1, 4]
		If !EMPTY(aSeqCancel)
			For nZ	:=	1 to Len(aSeqCancel)
				If ASCAN(aSeqCancel[nZ], cDI) != 0 .AND. cNumSeq > aSeqCancel[nZ][2]
					cNumSeq := aSeqCancel[nZ][2]
				EndIf
			Next
		EndIf
		GetDetails(aProdDI[nX, 2], cDI, aProdDI[nX, 1, 5], aProdDI[nX, 1, 6], aProdDI[nX, 1, 7])
		aProds  := aProdDI[nX, 2]
		GetMovimento(cDI, dDate, LEFT(cHora,5), aProds, cNumSeq, aDIs)
	Next
	SmFreeObj(aProdDI)

	oReport:PrintDialog()

	dbSelectArea("TRBT")
	dbCloseArea()
	FErase(cArqu1+".*")

	dbSelectArea("TRBU")
	dbCloseArea()
	FErase(cArqu2+".*")
	
	dbSelectArea("TRBV")
	dbCloseArea()
	FErase(cArqu3+".*")

EndIf

Return

/*/{Protheus.doc} GrupoDI
Grava dados na tabela temporário TRBT
@param aLine, Informações da DI
@param aProdDI, Array com os produtos na DI

@author mateus.boiani
@since 30/06/2015
@version 1.0
/*/

Static Function GrupoDI(aLine, aProdDI)

dbSelectArea("TRBT")
RecLock("TRBT", .T.)
TRBT->NDI       := aLine[1]
TRBT->DATE      := aLine[2]
TRBT->HORA      := aLine[3]
TRBT->CLASSE    := aLine[4]
TRBT->SALDO     := aLine[5]
MSUnlock()

aAdd(aProdDI, {{aLine[1], aLine[2], aLine[3], aLine[7], aLine[8], aLine[9], aLine[10]}, aLine[6]})

Return

/*/{Protheus.doc} GetClasse
Retorna o range de selos do produto.
@param cCODPROD, Código do produto 
@param cLOTE, Lote do produto

@author mateus.boiani
@since 30/06/2015
@version 1.0
/*/

Static Function GetClasse(cCODPROD, cLOTE)

Return Posicione("SB1",1, cCODPROD,"B1_CLASSE")

/*/{Protheus.doc} GetMovimento
Faz a busca para localizar movimentos no estoque.
@param cDI, Número do DI
@param dDate, Data do DI
@param cHora, Hora do documento de entrada, vinculado ao DI
@param aProds, Array com os produtos no documento de entrada, vinculado ao DI
@param cNumSeq, Número sequencia de movimentação (da DI)

@author mateus.boiani
@since 30/06/2015
@version 1.0
/*/

Function GetMovimento(cDI, dDate, cHora, aProds, cNumSeq, aDIs)

//--------------------------------------//
//  MOVIMENTAÇÕES: DOC. DE SÁIDA - SD2  //
//--------------------------------------//

XSELECT #(D2_TIPO),;                                                //01 - Tipo
		 #(D2_EMISSAO),;                                             //02 - Data Emissão
		 #(D2_DOC),;                                                 //03 - Nº Documento
		 #(D2_SERIE),;                                               //04 - Série
		 #(D2_CODPROD),;                                             //05 - Cod Prod
		 #SUM(D2_QUANT),;                                            //06 - Quantidade
		 #(D2_CFOP),;                                                //07 - CFOP
		 #(Posicione("SF2", 1, SD2->(D2_DOC+D2_SERIE),"F2_HORA")),;  //08 - Hora de Emissão
		 #(D2_NUMSEQ),;                                              //09 - Numero Sequencial
		 #(D2_PESSOA),;                                              //10 - Pessoa
		 #(D2_CODPROD);                                              //11 - Cod Prod
FROM (	ARR aProds, ;
		TAB SD2 ;
			FOR (Posicione("SF4", 1, D2_TES, "F4_ESTOQUE") == "1" .And. ;
				Posicione("SF2", 1, D2_DOC + D2_SERIE + D2_PESSOA + D2_TIPO, "F2_STATUS") != "2") ;
			ORDER 9 ;
			WHERE  D2_FILIAL == ?xFilial("SD2")?						 	 .AND. ;
				D2_CODPROD == ?Left(pTab1, Len(SB1->B1_CODPROD))?	 	 .AND. ;
				D2_LOTE == ?SubStr(pTab1, Len(SB1->B1_CODPROD) + 1)? 	 .AND. ;
				D2_NUMSEQ > ?cNumSeq?				.AND. ;
				(D2_TIPO == "1" .OR. D2_TIPO == "2" .OR. ;
				D2_TIPO == "4") ;
	) ;
GROUP BY (DTOS(SD2->D2_EMISSAO)+D2_SERIE+D2_DOC+D2_CFOP) ;
PARAMS { ;
		{"dDate", dDate},;
		{"cNumSeq", cNumSeq},;
		{"cHora", cHora};
		} ;
PROC (GrvTRBU(cDI, aLine[2], aLine[8], aLine[4], aLine[3], aLine[7], "S", aLine[6], "", aLine[9], aLine[10],,aLine[11]), SmFreeObj(aLine))

//--------------------------------------//
//  MOVIMENTAÇÕES: DOC.  ENTRADA - SD1  //
//--------------------------------------//

XSELECT #(D1_TIPO),;                                                //01 - Tipo
		 #(D1_EMISSAO),;                                             //02 - Data Emissão
		 #(D1_DOC),;                                                 //03 - Nº Documento
		 #(D1_SERIE),;                                               //04 - Série
		 #(D1_CODPROD),;                                             //05 - Cod Prod
		 #SUM(D1_QUANT),;                                            //06 - Quantidade
		 #(D1_CFOP),;                                                //07 - CFOP
		 #(Posicione("SF1", 1, SD1->(D1_DOC+D1_SERIE),"F1_HORA")),;  //08 - Hora de Emissão
		 #(D1_NUMSEQ),;                                              //09 - Numero Sequencial
		 #(D1_PESSOA),;                                              //10 - Pessoa
		 #(D1_CODPROD);                                              //11 - Cod Prod
FROM (	ARR aProds, ;
		TAB SD1 ;
			FOR (Posicione("SF4", 1, D1_TES, "F4_ESTOQUE") == "1" .And. ;
				POSICIONE("SF1", 2, SD1->(D1_PESSOA + D1_DOC + D1_SERIE), "F1_STATUS") != "2");
			ORDER 9 ;
			WHERE  D1_FILIAL == ?xFilial("SD1")?							.AND. ;
				D1_CODPROD == ?Left(pTab1, Len(SB1->B1_CODPROD))? 		.AND. ;
				D1_LOTE == ?SubStr(pTab1, Len(SB1->B1_CODPROD) + 1)?  	.AND. ;
				D1_NUMSEQ > ?cNumSeq?										.AND. ;
				(D1_TIPO == "1" .OR. D1_TIPO == "2" 						.OR.  ;
				D1_TIPO == "4") ;
	) ;
GROUP BY (DTOS(SD1->D1_EMISSAO)+D1_SERIE+D1_DOC+D1_CFOP) ;
PARAMS { ;
		{"dDate", dDate},;
		{"cNumSeq", cNumSeq},;
		{"cHora", cHora};
		} ;
PROC (GrvTRBU(cDI, aLine[2], aLine[8], aLine[4], aLine[3], aLine[7], "E", aLine[6], "", aLine[9], aLine[10], aDIs, aLine[11]), SmFreeObj(aLine))

//--------------------------------------//
//  MOVIMENTAÇÕES: MOV. INTERNAS - SD3  //
//--------------------------------------//
If MV_PAR03 == 1
	XSELECT	#(D3_CODTM),;													//1 - Codigo do Tipo do Movimento
				#(D3_CODPROD),;												//2 - Cod Prod
				#(D3_EMISSAO),;												//3 - Emissão
				#(D3_QUANT),;													//4 - Quantidade
				#(Posicione("SF5", 1, SD3->D3_CODTM, "F5_DESCRI")),;		//5 - Descrição
				#(D3_NUMSEQ),;												//6 - Numero Sequencial
				#(Posicione("SF5", 1, SD3->D3_CODTM, "F5_TIPO")),;		//7 - Tipo
				#(D3_CODPROD);												//8 - Cod Prod
	FROM ( ARR aProds, ;
			TAB SD3 ;
			ORDER 2 ;
			WHERE D3_FILIAL == ?xFilial("SD3")?						.AND.;
	          DTOS(D3_EMISSAO) >= ?DTOS(dDate)?						.AND.;
	          D3_CODPROD == ?Left(pTab1, Len(SB1->B1_CODPROD))?    .AND.;
	          D3_NUMSEQ > ?cNumSeq?										.AND.;
	          D3_LOTE == ?SubStr(pTab1, Len(SB1->B1_CODPROD) + 1)?      ;
	     ) ;
	PARAMS { ;
			{"cNumSeq", cNumSeq},;
			{"dDate", dDate};
			} ;	
	PROC (GrvTRBU(cDI, aLine[3], "", "", "INTERNO", "", IIF(aLine[7] == "2","S","E"), aLine[4], aLine[5], aLine[6],,,aLine[8]), SmFreeObj(aLine))
EndIf
Return

/*/{Protheus.doc} GrvTRBU
Grava dados na tabela temporário TRBU e TRBV
@param cDI, número do Documento de Importação
@param dDate, Data do documento
@param cHora, hora do documento
@param cSerie, série do documento
@param cDoc, número do documento
@param cCFOP, CFOP do item
@param cTipo, Tipo da nota - Entrada ou Saída de mercadorias
@param nQuant, quantidade total de selos
@param cOBS, Observações - apenas mara movimentações internas
@param cNumSeq, número sequencial do movimento
@param cPessoa, pessoa do documento
@param aDIs, array com Nº de Documento relacionados a uma DI
@param cDescri, B1_DESCRI do produto.
@author mateus.boiani
@since 30/06/2015
@version 1.0
/*/

Function GrvTRBU(cDI, dDate, cHora, cSerie, cDoc, cCFOP, cTipo, nQuant, cOBS, cNumSeq, cPessoa, aDIs, cDescri)
Local aArea := GetArea()
Local lItsNotADI := .T.
Default aDIs := {}
Default cDescri := ""
dbSelectArea("TRBU")

If !EMPTY(aDIs) .AND. !EMPTY(ASCAN(aDIs, cDoc))
	lItsNotADI := .F.
EndIf

If lItsNotADI
	If cDoc != "INTERNO" .AND. TRBU->(DbSeek(cDI + DTOS(dDate) + cSerie + cDoc + cPessoa + cCFOP))
		RecLock("TRBU", .F.)
		TRBU->QUANTM  += nQuant
	Else
		RecLock("TRBU", .T.)
		TRBU->NDI  	:= cDI
		TRBU->DATE  	:= dDate
		TRBU->SERIE   := cSerie
		TRBU->DOC     := cDoc
		TRBU->PESSOA  := cPessoa
		TRBU->CFOP    := cCFOP
		TRBU->NUMSEQ  := cNumSeq
		TRBU->HORA		:= cHora
		TRBU->TIPO    := cTipo
		TRBU->QUANTM  := nQuant
		TRBU->OBS		:= cObs
	EndIf
	MSUnlock()
EndIf

dbSelectArea("TRBV")
RecLock("TRBV", .T.)
TRBV->NDI  	:= cDI
TRBV->SERIE   := cSerie
TRBV->DOC     := cDoc
TRBV->PESSOA  := cPessoa
TRBV->QUANTM  := nQuant
TRBV->DESCRI  := ""
TRBV->TIPO    := "M" //Movimento
TRBV->CODPROD	:= cDescri
MSUnlock()

RestArea(aArea)
Return
/*/{Protheus.doc} ReportDef
ReportDef
@author mateus.boiani
@since 30/06/2015
@version 1.0
/*/
Static Function ReportDef(cPerg)
Local oReport
Local oSection1
Local oSection2
Local oSection3
Local oSection4
Local cDetails  := "    -> QUANT:"
Local cDetails2 := "    ** QUANT:"
Local lParam04 := mv_par04 == 1

oReport:= TReport():New("SM3IPI","Relatório de Controle de Selos",cPerg, {|oReport| ReportPrint(oReport)},"Relatório de Controle de Selos",,,,,.F.)

oReport:SetPortrait()
oReport:SetTotalInLine(.F.)

//-------------------------//
//  Cabecalho - TRBT       //
//-------------------------//

oSection1 := TRSection():New(oReport,"Selecionando Registros",{"TRBT"},,,,,,.F.)
oSection1:SetTotalInLine(.F.)
oSection1:SetLineStyle(.T.)

TRCell():New(oSection1,"cNdi"    ,"",,/*Picture*/,12,/*lPixel*/,{|| TRBT->NDI},,,,,,,,,.T.)
TRCell():New(oSection1,"dDate"   ,"",,/*Picture*/,10,/*lPixel*/,{|| TRBT->DATE},,,,,,,,,.T.)
TRCell():New(oSection1,"nSaldo"  ,"",,/*Picture*/,14,/*lPixel*/,{|| TRBT->SALDO},"LEFT",,"LEFT",,,,,,.T.)
TRCell():New(oSection1,"cClasse" ,"",,/*Picture*/,60,/*lPixel*/,{|| TRBT->CLASSE},,,,,,,,,.T.)

//-------------------------//
//  Movimentos - TRBU      //
//-------------------------//

oSection2 := TRSection():New(oReport,"",{"TRBU"},,,,,,.T.)
oSection2:SetTotalInLine(.F.)
oSection2:SetLineStyle(.F.)

TRCell():New(oSection2,"Data"         ,"",,/*Picture*/,10,/*lPixel*/,{|| TRBU->DATE},,,,,,,,,lParam04)
TRCell():New(oSection2,"Hora"         ,"",,/*Picture*/,8 ,/*lPixel*/,{|| TRBU->HORA},,,,,,,,,lParam04)
TRCell():New(oSection2,"Quantidade"   ,"",,/*Picture*/,14,/*lPixel*/,{|| TRBU->QUANTM},"LEFT",,"LEFT",,,,,,lParam04)
TRCell():New(oSection2,"Série"        ,"",,/*Picture*/,5 ,/*lPixel*/,{|| TRBU->SERIE},"RIGHT",,"RIGHT",,,,,,lParam04)
TRCell():New(oSection2,"Nº Doc."      ,"",,/*Picture*/,9 ,/*lPixel*/,{|| TRBU->DOC},,,,,,,,,lParam04)
TRCell():New(oSection2,"CFOP"         ,"",,/*Picture*/,5 ,/*lPixel*/,{|| TRBU->CFOP},,,,,,,,,lParam04)
TRCell():New(oSection2,"Saída/Entrada","",,/*Picture*/,1 ,/*lPixel*/,{|| TRBU->TIPO},,,,,,,,,lParam04)
TRCell():New(oSection2,"Totalizador"  ,"",,/*Picture*/,14,/*lPixel*/,{|| },"LEFT",,"LEFT",,,,,,lParam04)
TRCell():New(oSection2,"Obs"          ,"",,/*Picture*/,30,/*lPixel*/,{|| TRBU->OBS},,,,,,,,,lParam04)

//-------------------------//
//  Detalhes - TRBV        //
//-------------------------//

oSection3 := TRSection():New(oReport,"",,,,,,,.T.)
oSection3:SetTotalInLine(.F.)
oSection3:SetLineStyle(.F.)

TRCell():New(oSection3,"","",,/*Picture*/,13,/*lPixel*/,{|| cDetails})	
TRCell():New(oSection3,"","",,/*Picture*/,14,/*lPixel*/,{|| TRBV->QUANTM},"LEFT",,"LEFT")
TRCell():New(oSection3,"","",,/*Picture*/,5,/*lPixel*/,{|| "SALDO:"})
TRCell():New(oSection3,"Qtd","",,/*Picture*/,14,/*lPixel*/,{|| },"LEFT",,"LEFT")
TRCell():New(oSection3,"","",,/*Picture*/,15,/*lPixel*/,{|| TRBV->CODPROD})

oSection4 := TRSection():New(oReport,"",,,,,,,.T.)
oSection4:SetTotalInLine(.F.)
oSection4:SetLineStyle(.F.)

TRCell():New(oSection4,"","",,/*Picture*/,13,/*lPixel*/,{|| cDetails2})	
TRCell():New(oSection4,"","",,/*Picture*/,14,/*lPixel*/,{|| TRBV->QUANTM},"LEFT",,"LEFT")
TRCell():New(oSection4,"","",,/*Picture*/,9,/*lPixel*/,{|| TRBV->DOC})
TRCell():New(oSection4,"","",,/*Picture*/,15,/*lPixel*/,{|| TRBV->CODPROD})
TRCell():New(oSection4,"","",,/*Picture*/,100,/*lPixel*/,{|| TRBV->DESCRI})

Return oReport
/*/{Protheus.doc} ReportPrint
Report Print
@author mateus.boiani
@since 30/06/2015
@version 1.0
/*/
Static Function ReportPrint(oReport)
Local oSec1      := oReport:Section(1)
Local oSec2      := oReport:Section(2)
Local oSec3      := oReport:Section(3)
Local oSec4      := oReport:Section(4)
Local nSaldo     := 0
Local aSaldo		:= {}
Local nX			:= 0

DbSelectArea("TRBV")
DbGoTop()
DbSelectArea("TRBU")
DbGoTop()
DbSelectArea("TRBT")
DbGoTop()

oSec1:Cell("cNdi"):SetTitle("NÚMERO DI")
oSec1:Cell("dDate"):SetTitle("DATA")
oSec1:Cell("cClasse"):SetTitle("RANGE DE SELOS")
oSec1:Cell("nSaldo"):SetTitle("QUANT.")

While TRBT->(!EOF())
	aSaldo := {}
	oSec1:Init()
	nSaldo := TRBT->SALDO
	oSec1:PrintLine()
	oReport:ThinLine()
	If mv_par04 == 1
		DbSelectArea("TRBV")
		DbClearFilter()
		DbGoTop()
		ApplyFilter("TIPO == 'I' .AND. NDI == '" + TRBT->NDI + "'")
		While TRBV->(!EOF())
			oSec4:Init()
			oSec4:PrintLine()
			AADD(aSaldo, {TRBV->CODPROD, TRBV->QUANTM})
			DbSkip()
		EndDo
		oReport:ThinLine()
	EndIf
	DbSelectArea("TRBU")
	DbClearFilter()
	DbGoTop()
	ApplyFilter("NDI == '" + TRBT->NDI + "'")
	While TRBU->(!EOF())
		oSec2:Init()
		If TRBU->TIPO == "S"
			nSaldo -= TRBU->QUANTM
		Else
			nSaldo += TRBU->QUANTM
		EndIf
		oSec2:Cell("Totalizador"):SetValue(nSaldo)
		oSec2:PrintLine()
		If mv_par04 == 1
			DbSelectArea("TRBV")
			DbClearFilter()
			DbGoTop()
			ApplyFilter("NDI == '" + TRBU->NDI + "' .AND. DOC == '" + TRBU->DOC + ;
							"' .AND. SERIE == '" + TRBU->SERIE + "' .AND. PESSOA == '" +;
							TRBU->PESSOA + "'")
			While TRBV->(!EOF())
				oSec3:Init()
				For nX := 1 to Len(aSaldo)
					If AScan(aSaldo[nX],TRBV->CODPROD) != 0
						If TRBU->TIPO == "S"
							aSaldo[nX][2] -= TRBV->QUANTM
						Else
							aSaldo[nX][2] += TRBV->QUANTM
						EndIf
						oSec3:Cell("Qtd"):SetValue(aSaldo[nX][2])
					EndIf
				Next
				oSec3:PrintLine()
				DbSkip()
			EndDo
		EndIf
		DbSelectArea("TRBU")
		DbSkip()
	EndDo
	DbSelectArea("TRBT")
	DbSkip()
	oReport:ThinLine()
EndDo

Return

/*/{Protheus.doc} SmFreeObj
Verifica se a função FWFreeObj está no RPO
@author mateus.boiani
@since 30/06/2015
@version 1.0
/*/

Static Function SmFreeObj(uObj)

If FindFunction("FWFreeObj")
	FWFreeObj(uObj)
EndIf

Return

/*/{Protheus.doc} GetDetails
Grava na TRBV os detalhes da nota de importação
@author mateus.boiani
@since 08/09/2015
@version 1.0
/*/

Static Function GetDetails(aItens, cDI, cDoc, cSerie, cPessoa)
Local nX := 0
Local nQuant := 0
Local cProd := ""
Local cDescri := ""
Local aArea  := GetArea()

If Len(aItens) > 1
	For nX := 1 to Len(aItens)
		nQuant := 0
		DbSelectArea("SD1")
		DbClearFilter()
		DbSetOrder(1)
		DbGoTop()
		ApplyFilter("D1_FILIAL == '" + xFilial('SD1') + "' .And. D1_DOC == '" + cDoc +;
					"' .And. D1_SERIE == '" + cSerie + "' .And. D1_PESSOA == '" + cPessoa + "'")

		While SD1->(!EOF())
			If Alltrim(SD1->D1_CODPROD) == Alltrim(aItens[nX])
				cProd := Alltrim(aItens[nX])
				cDescri := Alltrim(SD1->D1_DESCRI)
				nQuant := SD1->D1_QUANT
			EndIf
			dbSkip()
		EndDo
		
		dbSelectArea("TRBV")
		RecLock("TRBV", .T.)
		TRBV->NDI  	:= cDI
		TRBV->SERIE   := cSerie
		TRBV->DOC     := cDoc
		TRBV->PESSOA  := cPessoa
		TRBV->QUANTM  := nQuant
		TRBV->DESCRI  := cDescri
		TRBV->TIPO    := "I" //Importação
		TRBV->CODPROD	:= cProd
		MSUnlock()
	Next
EndIf

RestArea(aArea)
Return