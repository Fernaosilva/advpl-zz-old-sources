#INCLUDE "PLSR443.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "FILEIO.CH"

#define REEMBOLSO   "04"

STATIC ADLei := CtoD('31/12/1999')
                               
/* {Protheus.doc} PLSR443
Registro de Eventos Pagos

@author DEV
@since 05/03/2016
@version ALL
Remodelado em 2016/10/25 para atendimento a RN 390
*/
function PLSR443()
local oReport := nil
local cPerg	  := "PLR443"

if BD7->(fieldPos("BD7_DTDIGI")) == 0
	msgInfo('É preciso atualizar o dicionário campo não existe BD7_DTDIGI')
	return
endIf

Pergunte(cPerg,.t.)
if findFunction("TRepInUse") .And. TRepInUse()
	oReport := reportDef(cPerg)
	oReport:printDialog()
	freeObj(oReport)
else
	msgAlert(STR0041)
endIf

return

/*/{Protheus.doc} ReportDef
Definicoes

@author DEV
@since 05/03/2016
@version ALL
/*/
static function reportDef(cPerg)
local oReport       := nil
local oSMESANO		:= nil
local oSSEGMPADL	:= nil
local oSTPCONTRATO	:= nil
local oSTITULO		:= nil
local oSGERAL		:= nil
local oOCORRENCIAS	:= nil
local oBMESANO		:= nil
local oBSEGMDADL	:= nil
local oBTPCONTRATO	:= nil
local OBGERAL		:= nil
Local dDatDe		:= CtoD('01/'+MV_PAR01+'/'+MV_PAR02)
local dDatAte       := LastDay(dDatDe)
local aTpForn       := retSx3Box(X3CBox(Posicione('SX3' , 2 ,"BI3_TPFORN",'X3_CBOX')    ),,,1)
local aModPag       := retSx3Box(X3CBox(Posicione('SX3' , 2 ,"BI3_MODPAG",'X3_CBOX')    ),,,1)
Local cTexto		:= STR0001
local lConsTxPg		:= BD7->(fieldPos('BD7_VLTXPG')) > 0 .and. BD7->(fieldPos('BD7_VLRGTX')) > 0

Do Case
	Case MV_PAR07 == 1
		cTexto	+= ' - '+STR0087		// Operadora 	
	Case MV_PAR07 == 2
		cTexto	+= ' - '+STR0088		// Corresponsabilidade Assumida 	
	Case MV_PAR07 == 3
		cTexto	+= ' - '+STR0089		// Não Rel.Plano Med.Hospitalar  	
	Case MV_PAR07 == 4
		cTexto	+= ' - '+STR0090		// Ressarcimento ao SUS  	
	Case MV_PAR07 == 5
		cTexto	+= ' - '+STR0091		// Não Rel.Serviço Odontológico  	
EndCase
//objeto report
oReport := TReport():new("PLSR443",cTexto,nil,{|oReport| ReportPrint(oReport,oBGERAL,dDatDe,dDatAte,aTpForn,aModPag,cTexto)},cTexto) //"Registro de Eventos Pagos"
oReport:setTotalInLine(.f.)
oReport:setLandscape()

// Geração de listagem em PDF com totalizações
if MV_PAR06 == 1
    //celulas da sessao GERAL
    oSGERAL := TRSection():new(oReport, "GERAL", {"SE1"},,.f.,.t.)
    oSGERAL:setPageBreak(.t.)
    TRcell():new(oSGERAL,"GERAL", "TRBLIV", OemToAnsi("Total Geral:") ,"@E 9,999,999,999.99", 16)
    
    //celulas da sessao MES/ANO
    oSMESANO := TRSection():new(oReport, "MESANO", {"SE1"},,.f.,.t.)
    TRcell():new(oSMESANO,"MESANO", "TRBLIV", OemToAnsi("Mês/Ano:") ,"@R 99/9999", 07)
    
    //celulas da sessao SEGMODADLEI
    oSSEGMPADL := TRSection():new(oReport, "SEGMODADLEI", {"SE1"},,.f.,.t.)
    TRcell():new(oSSEGMPADL,"SEGMODADLEI","TRBLIV", "Cobertura, Modalidade de Pag. e Ante/Depois da Lei:" ,"@!", 300)
    
    //celulas da sessao TPCONTRATO
    oSTPCONTRATO := TRSection():new(oReport, "TPCONTRATO", {"SE1"},,.f.,.t.)
    TRcell():new(oSTPCONTRATO,"TPCONTRATO","TRBLIV", "Natureza:" ,"@!", 100)
  
Else    
// Geração do arquivo em lista
    oReport:cFontBody       := 'Courier New'
    oReport:nFontBody       := 6
    oReport:lEmptyLineExcel := .t.
    oReport:lHeaderVisible  := .f.
    oReport:onPageBreak(,.f.)
EndIf

//celulas da sessao oSTITULO
oSTITULO := TRSection():new(oReport, "TITULO", {"TRBLIV"},,.f.,.t.)
oSTITULO:setPageBreak(.F.)
oSTITULO:setLineBreak(.T.)
oSTITULO:setHeaderPage(.T.)
oSTITULO:SetAutoSize(.T.)
oSTITULO:SetHeaderSection(.T.) 

// Campos para impressão
TRCell():new(oSTITULO,"CODLDP"	,"TRBLIV", "Ldp", "@R 9999", 04)//"Nrº" COD.LDP
TRCell():new(oSTITULO,"NUMPRT"	,"TRBLIV", "Num.Prt.", "@R 99999999", 08)//"Nrº"
TRCell():new(oSTITULO,"NUMGUI"	,"TRBLIV", "Guia", "@R 99999999", 08)//"Nrº"
TRCell():new(oSTITULO,"CONTRATO","TRBLIV", STR0009,, 21)//"Contrato"
TRCell():new(oSTITULO,"MATRIC"	,"TRBLIV", STR0049,, 17)//"Matrícula"
TRCell():new(oSTITULO,"INICON"	,"TRBLIV", STR0007, "@D", 10)//"Emissao"
TRCell():new(oSTITULO,"TERCON"	,"TRBLIV", STR0063, "@D", 10)//"Venc.Cont"
TRcell():new(oSTITULO,"TPCONTRATO"	,"TRBLIV", "Natureza" ,"@!", 30)
TRcell():new(oSTITULO,"SEGMENTACAO"	,"TRBLIV", "Cobertura" ,"@!", 60)
TRCell():new(oSTITULO,"REGPRO"	,"TRBLIV", STR0055+STR0062,, 10) //"Nr° Reg Prod"
TRCell():new(oSTITULO,"DTCONH"	,"TRBLIV", STR0050, PesqPict("SE5","E5_DATA"), 10) // "Dt Conh"
TRCell():new(oSTITULO,"NOMETIT"	,"TRBLIV", STR0018,, 35)//"Nome Titular"    
TRCell():new(oSTITULO,"CNPJTIT"	,"TRBLIV", STR0017,, 20) //"CPF Titular"
TRCell():new(oSTITULO,"NOMEBEN"	,"TRBLIV", STR0051,, 35)//"Beneficiário"    
TRCell():new(oSTITULO,"DTOCORR"	,"TRBLIV", STR0052, PesqPict("SE5","E5_DATA"), 10) //"Dt Ocorr"
TRCell():new(oSTITULO,"CODPRE"	,"TRBLIV", "Prest.", "@R XXXXXX", 06)//"Prest"
TRCell():new(oSTITULO,"CNPJPR"	,"TRBLIV", STR0015+" "+STR0053,"@R 99.999.999/9999-99", 18)//"CNPJ/CPF Prest"
TRCell():new(oSTITULO,"NOMEPR"	,"TRBLIV", STR0064,, 34) // "Nome Prestador" 
TRCell():new(oSTITULO,"PFPJ"	,"TRBLIV", "PF/PJ",, 06) // "" 
TRCell():new(oSTITULO,"FORNECE"	,"TRBLIV", "Fornec", "@R XXXXXX-XX", 09)//"Fornecedor+Loja"
TRCell():new(oSTITULO,"TIPDOC"	,"TRBLIV", STR0054, "@!", 04)//"Tp Doc"       
TRCell():new(oSTITULO,"DOCCTB"	,"TRBLIV", STR0055+" "+STR0065,"@R XXXXXX-XXX-XXXXXX", 18)//"Nr° Doc Contábil"
TRcell():new(oSTITULO,"DTCTB"	,"TRBLIV", STR0056, PesqPict("SE5","E5_DATA"), 10) // "Dt Contab"
TRCell():new(oSTITULO,"VLREVE"	,"TRBLIV", STR0019, "@E 9,999,999,999.99", 14)//"Valor"

if lConsTxPg 
	TRCell():new(oSTITULO,"VLTXPG"	,"TRBLIV", STR0058, "@E 9,999,999,999.99", 14)//"Vlr Tx Adm"
endIf
TRCell():new(oSTITULO,"VLRGLO"	,"TRBLIV", STR0076, "@E 9,999,999,999.99", 14)//"Vlr Glosa"
if lConsTxPg 
	TRCell():new(oSTITULO,"VLRGTX"	,"TRBLIV", STR0084, "@E 9,999,999,999.99", 14)//"Vlr Gl Tx Adm"
endIf
TRCell():new(oSTITULO,"VLLIQG"	,"TRBLIV", "Vlr.Liq.de Glosa", "@E 9,999,999,999.99", 14)//""
TRCell():new(oSTITULO,"VLINSS"	,"TRBLIV", STR0079, "@E 9,999,999,999.99", 14)//"Vlr INSS"
TRCell():new(oSTITULO,"VLISS"	,"TRBLIV", STR0081, "@E 9,999,999,999.99", 14)//"Vlr ISS"
TRCell():new(oSTITULO,"VLIRRF"	,"TRBLIV", STR0080, "@E 9,999,999,999.99", 14)//"Vlr IRRF"
TRCell():new(oSTITULO,"VLPIS"	,"TRBLIV", "Vlr.PIS", "@E 9,999,999,999.99", 14)//""
TRCell():new(oSTITULO,"VLCOF"	,"TRBLIV", "Vlr.COF.", "@E 9,999,999,999.99", 14)//""
TRCell():new(oSTITULO,"VLCSLL"	,"TRBLIV", "Vlr.CSLL", "@E 9,999,999,999.99", 14)//""
TRCell():new(oSTITULO,"VLDESC"	,"TRBLIV", STR0082, "@E 9,999,999,999.99", 14)//"Vlr Desc"    
TRCell():new(oSTITULO,"TITULO"	,"TRBLIV", STR0005, "@R XXXX-999999999-999-XXX", 22)//"Titulo"
TRCell():new(oSTITULO,"TIPEVE"	,"TRBLIV", STR0060, "@!", 30)//"Tp Evento"       
TRCell():new(oSTITULO,"DTVENC"	,"TRBLIV", STR0008, PesqPict("SE1","E1_VENCREA") , 10)//"Vencto"
TRCell():new(oSTITULO,"DTGER"	,"TRBLIV", STR0083, PesqPict("SE1","E1_EMISSAO"), 10)//"Dt Ger"
TRCell():new(oSTITULO,"VLLIQR"	,"TRBLIV", "Vlr.Pago", "@E 9,999,999,999.99", 14)//""
TRCell():new(oSTITULO,"DTBAIX"	,"TRBLIV", STR0086, PesqPict("SE1","E1_VENCREA") , 10)//"baixa"
//Ocorrências
oOCORRENCIAS:= TRSection():New(oReport, "OCORRENCIA", {"TRB"},,.f.,.t.)
TRCell():new(oOCORRENCIAS,"DESCR" ,"TRB"	,STR0040,,500)

// Geração em PDF com totalizações
If MV_PAR06 == 1

    //quebra/totalizadores da sessao tipo de contratacao
    oBTPCONTRATO := TRBreak():new(oSTPCONTRATO,oSTPCONTRATO:cell("TPCONTRATO"),"Valor Contrato:",.f.)   
    TRFunction():new(oSTITULO:cell("VLREVE"),  'VLR_TPC', "SUM", oBTPCONTRATO,, "@E 999,999,999.99",, .f., .f.)

	if lConsTxPg 
    	TRFunction():new(oSTITULO:cell("VLTXPG"),  'VTA_TPC', "SUM", oBTPCONTRATO,, "@E 999,999,999.99",, .f., .f.)
	    TRFunction():new(oSTITULO:cell("VLRGTX"),  'VGA_TPC', "SUM", oBTPCONTRATO,, "@E 999,999,999.99",, .f., .f.)
	endIf
	
    TRFunction():new(oSTITULO:cell("VLRGLO"),  'VGL_TPC', "SUM", oBTPCONTRATO,, "@E 999,999,999.99",, .f., .f.)
    TRFunction():new(oSTITULO:cell("VLLIQR"),  'VAL_TPC', "SUM", oBTPCONTRATO,, "@E 999,999,999.99",, .f., .f.)
    TRFunction():new(oSTITULO:cell("VLINSS"),  'VLN_TPC', "SUM", oBTPCONTRATO,, "@E 999,999,999.99",, .f., .f.)
    TRFunction():new(oSTITULO:cell("VLIRRF"),  'VLR_TPC', "SUM", oBTPCONTRATO,, "@E 999,999,999.99",, .f., .f.)
    TRFunction():new(oSTITULO:cell("VLISS"),   'VLI_TPC', "SUM", oBTPCONTRATO,, "@E 999,999,999.99",, .f., .f.)
    TRFunction():new(oSTITULO:cell("VLPIS"),   'VLP_TPC', "SUM", oBTPCONTRATO,, "@E 999,999,999.99",, .f., .f.)
    TRFunction():new(oSTITULO:cell("VLCOF"),   'VLC_TPC', "SUM", oBTPCONTRATO,, "@E 999,999,999.99",, .f., .f.)
    TRFunction():new(oSTITULO:cell("VLCSLL"),  'VLL_TPC', "SUM", oBTPCONTRATO,, "@E 999,999,999.99",, .f., .f.)
    TRFunction():new(oSTITULO:cell("VLDESC"),  'VLD_TPC', "SUM", oBTPCONTRATO,, "@E 999,999,999.99",, .f., .f.)
    
    //quebra/totalizadores da sessao cobertura, preco e ad da lei
    oBSEGMDADL := TRBreak():new(oSSEGMPADL,oSSEGMPADL:cell("SEGMODADLEI"),"Sub-Total - (Cobertura, Modalidade de Pag. e Ante/Depois da Lei):",.f.)   
    TRFunction():new(oSTITULO:cell("VLREVE"), 'VLR_SMA', "SUM", oBSEGMDADL,, "@E 999,999,999.99",, .f., .f.)
	
	if lConsTxPg 
	    TRFunction():new(oSTITULO:cell("VLTXPG"), 'VTA_SMA', "SUM", oBSEGMDADL,, "@E 999,999,999.99",, .f., .f.)
	    TRFunction():new(oSTITULO:cell("VLRGTX"), 'VGA_SMA', "SUM", oBSEGMDADL,, "@E 999,999,999.99",, .f., .f.)
	endIf
	
    TRFunction():new(oSTITULO:cell("VLRGLO"), 'VGL_SMA', "SUM", oBSEGMDADL,, "@E 999,999,999.99",, .f., .f.)
    TRFunction():new(oSTITULO:cell("VLLIQR"), 'VAL_SMA', "SUM", oBSEGMDADL,, "@E 999,999,999.99",, .f., .f.)
    TRFunction():new(oSTITULO:cell("VLINSS"), 'VLN_SMA', "SUM", oBSEGMDADL,, "@E 999,999,999.99",, .f., .f.)
    TRFunction():new(oSTITULO:cell("VLIRRF"), 'VLR_SMA', "SUM", oBSEGMDADL,, "@E 999,999,999.99",, .f., .f.)
    TRFunction():new(oSTITULO:cell("VLISS"),  'VLI_SMA', "SUM", oBSEGMDADL,, "@E 999,999,999.99",, .f., .f.)
    TRFunction():new(oSTITULO:cell("VLPIS"),  'VLP_SMA', "SUM", oBSEGMDADL,, "@E 999,999,999.99",, .f., .f.)
    TRFunction():new(oSTITULO:cell("VLCOF"),  'VLC_SMA', "SUM", oBSEGMDADL,, "@E 999,999,999.99",, .f., .f.)
    TRFunction():new(oSTITULO:cell("VLCSLL"), 'VLL_SMA', "SUM", oBSEGMDADL,, "@E 999,999,999.99",, .f., .f.)
    TRFunction():new(oSTITULO:cell("VLDESC"), 'VLD_SMA', "SUM", oBSEGMDADL,, "@E 999,999,999.99",, .f., .f.)

    //quebra/totalizadores da sessao dados mes/ano
    oBMESANO := TRBreak():new(oSMESANO,oSMESANO:cell("MESANO"), OemToAnsi("Total Mês/Ano:"),.f.)   
    TRFunction():new(oSTITULO:cell("VLREVE"), 'VLR_MESANO', "SUM", oBMESANO,, "@E 999,999,999.99",, .f., .f.)
	if lConsTxPg 
	    TRFunction():new(oSTITULO:cell("VLTXPG"), 'VTA_MESANO', "SUM", oBMESANO,, "@E 999,999,999.99",, .f., .f.)
    	TRFunction():new(oSTITULO:cell("VLRGTX"), 'VGA_MESANO', "SUM", oBMESANO,, "@E 999,999,999.99",, .f., .f.)
	endIf
	
    TRFunction():new(oSTITULO:cell("VLRGLO"), 'VGL_MESANO', "SUM", oBMESANO,, "@E 999,999,999.99",, .f., .f.)
    TRFunction():new(oSTITULO:cell("VLLIQR"), 'VAL_MESANO', "SUM", oBMESANO,, "@E 999,999,999.99",, .f., .f.)
    TRFunction():new(oSTITULO:cell("VLINSS"), 'VLN_MESANO', "SUM", oBMESANO,, "@E 999,999,999.99",, .f., .f.)
    TRFunction():new(oSTITULO:cell("VLIRRF"), 'VLR_MESANO', "SUM", oBMESANO,, "@E 999,999,999.99",, .f., .f.)
    TRFunction():new(oSTITULO:cell("VLISS"),  'VLI_MESANO', "SUM", oBMESANO,, "@E 999,999,999.99",, .f., .f.)
    TRFunction():new(oSTITULO:cell("VLPIS"),  'VLP_MESANO', "SUM", oBMESANO,, "@E 999,999,999.99",, .f., .f.)
    TRFunction():new(oSTITULO:cell("VLCOF"),  'VLC_MESANO', "SUM", oBMESANO,, "@E 999,999,999.99",, .f., .f.)
    TRFunction():new(oSTITULO:cell("VLCSLL"), 'VLL_MESANO', "SUM", oBMESANO,, "@E 999,999,999.99",, .f., .f.)
    TRFunction():new(oSTITULO:cell("VLDESC"), 'VLD_MESANO', "SUM", oBMESANO,, "@E 999,999,999.99",, .f., .f.)
    
	//quebra/totalizadores geral
    OBGERAL := TRBreak():new(oSGERAL,oSGERAL:cell("GERAL"), OemToAnsi("Total Geral:"),.f.)   
	TRFunction():new(oSTITULO:cell("VLREVE"), 'VLR_GERAL', "SUM", OBGERAL,, "@E 999,999,999.99",, .f., .f.)

    if lConsTxPg 
	    TRFunction():new(oSTITULO:cell("VLTXPG"), 'VTA_GERAL', "SUM", OBGERAL,, "@E 999,999,999.99",, .f., .f.)
	    TRFunction():new(oSTITULO:cell("VLRGTX"), 'VGA_GERAL', "SUM", OBGERAL,, "@E 999,999,999.99",, .f., .f.)
	endIf

    TRFunction():new(oSTITULO:cell("VLRGLO"), 'VGL_GERAL', "SUM", OBGERAL,, "@E 999,999,999.99",, .f., .f.)
    TRFunction():new(oSTITULO:cell("VLLIQR"), 'VAL_GERAL', "SUM", OBGERAL,, "@E 999,999,999.99",, .f., .f.)
    TRFunction():new(oSTITULO:cell("VLINSS"), 'VLN_GERAL', "SUM", OBGERAL,, "@E 999,999,999.99",, .f., .f.)
    TRFunction():new(oSTITULO:cell("VLIRRF"), 'VLR_GERAL', "SUM", OBGERAL,, "@E 999,999,999.99",, .f., .f.)
    TRFunction():new(oSTITULO:cell("VLISS") , 'VLI_GERAL', "SUM", OBGERAL,, "@E 999,999,999.99",, .f., .f.)
    TRFunction():new(oSTITULO:cell("VLPIS"),  'VLP_GERAL', "SUM", oBGERAL,, "@E 999,999,999.99",, .f., .f.)
    TRFunction():new(oSTITULO:cell("VLCOF"),  'VLC_GERAL', "SUM", oBGERAL,, "@E 999,999,999.99",, .f., .f.)
    TRFunction():new(oSTITULO:cell("VLCSLL"), 'VLL_GERAL', "SUM", oBGERAL,, "@E 999,999,999.99",, .f., .f.)
    TRFunction():new(oSTITULO:cell("VLDESC"), 'VLD_GERAL', "SUM", OBGERAL,, "@E 999,999,999.99",, .f., .f.)

EndIf

Return(oReport)

/*/{Protheus.doc} ReportPrint
Impressao

@author DEV
@since 05/03/2016
@version ALL
/*/
static function ReportPrint(oReport,OBGERAL,dDatDe,dDatAte,aTpForn,aModPag,cTexto)
local lLivro 		:= .f.
local lLog   		:= .t.
local nTmp			:= 0
local nSeq     		:= 1
local cTipFat		:= ""
local cMesAno		:= ""
local cSeMpADl		:= ""
local cModPag 		:= ""
local cADLei  		:= "" 
local cTipCon 		:= ""
Local cCodSeg		:= ""
local cDescSeg		:= ""
local cSusEp 		:= ""
local cNumCon		:= ""
local cLastBD7		:= ""
local dIniCon		:= stod("")
local dTerCon		:= stod("")
local dRegAns 		:= stod("")
local aLog 	   		:= {}
local aStru			:= {}
local aRet			:= {}
local oSGERAL		:= IIf(MV_PAR06==1, oReport:section(1), oReport:section(3))
local oSMESANO 		:= IIf(MV_PAR06==1, oReport:section(2), oReport:section(4))
local oSSEGMPADL	:= IIf(MV_PAR06==1, oReport:section(3), oReport:section(5))
local oSTPCONTRATO	:= IIf(MV_PAR06==1, oReport:section(4), oReport:section(6))
local oSTITULO		:= IIf(MV_PAR06==1, oReport:section(5), oReport:section(1)) 
local oOCORRENCIAS	:= IIf(MV_PAR06==1, oReport:section(6), oReport:section(2))
Local cPlsCDIE		:= getNewPar("MV_PLSCDIE","1")
local aPadProd		:= {}
local aBauVenc		:= {}
local cLastUser		:= ''	// Grava chave do último usuário processado
local cLastRDA		:= ''	// Grava código do último RDA processado 
local cLastProd		:= ''	// Grava código do último Produto (BI3)
local cAliasCAB 	:= ''
local cChaveCAB 	:= ''
local cChaveBD7		:= ''
local cTipDoc		:= ''
local dDtVenc		:= ctod('')
local lCT2Ativo		:= .f.
local lEnd			:= .f.
local nLastBD7		:= 0 
local nTotReg		:= 0
local lBD7_TPEVCT	:= BD7->(fieldPos('BD7_TPEVCT')) > 0
local lConsTxPg		:= BD7->(fieldPos('BD7_VLTXPG')) > 0 .and. BD7->(fieldPos('BD7_VLRGTX')) > 0
local cPlTpRec	 	:= getNewPar("MV_PLTPREC","016")
local cRDASUS	 	:= getNewPar("MV_RDASUS","SUS")
Local cLastFam		:= ''
Local cNomTit		:= ''
Local cCpfTit		:= ''
Local cMatTit		:= ''
Local lReemb		:= .F.
Local nPosBA1		:= 0
Local cTpEvCt		:= '' 
Local nPosSE2		:= 0
Local nAcuIRRF		:= 0
Local nAcuISS		:= 0
Local nAcuINSS		:= 0
Local nAcuPIS		:= 0
Local nAcuCOF		:= 0
Local nAcuCSLL		:= 0
Local cLastCon		:= ''
Local nAcuDesc		:= 0
Local cLastPEG		:= ''
Local nLimFat		:= GetNewPar("MV_PLREGAX",0.0000004)
Local cBCIDtDigi	:= ""
private cNroLvr     := "0001"
private cSigaadv    := Upper(AllTrim(GetPvProfString( GetEnvServer(), "StartPath", "", GetADV97() )))
private nPagina     := 0
Default cTexto		:= STR0001

aRet := getTrbQuery(@lLivro,@lLog,dDatDe,dDatAte)
If aRet[1]
    return()
EndIf

if lLivro
	if oReport:page() == 1
		oReport:setTitle(STR0024 + cNroLvr) //"LIVRO AUXILIAR NR. "
	endIf
endIf

oReport:onPageBreak({|| oReport:setTitle(cTexto),.T.} ) //"Registro de Eventos Pagos"

// Prepara Indices para utilização no loop e subfunções
BAU->(dbSetOrder(1)) //BAU_FILIAL+BAU_CODIGO
BA1->(dbSetOrder(2)) //BA1_FILIAL+BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPREG+BA1_DIGITO
BA3->(dbSetOrder(1)) //BA3_FILIAL+BA3_CODINT+BA3_CODEMP+BA3_MATRIC+BA3_CONEMP+BA3_VERCON+BA3_SUBCON+BA3_VERSUB
BG9->(dbSetOrder(1)) //BG9_FILIAL+BG9_CODINT+BG9_CODIGO+BG9_TIPO
BT5->(dbSetOrder(1)) //BT5_FILIAL+BT5_CODINT+BT5_CODIGO+BT5_NUMCON+BT5_VERSAO
BI3->(dbSetOrder(5)) //BI3_FILIAL+BI3_CODINT+BI3_CODIGO
BI6->(dbSetOrder(1)) //BI6_FILIAL+BI6_CODSEG
BII->(dbSetOrder(1)) //BII_FILIAL+BII_CODIGO
BOW->(dbSetOrder(1)) //BOW_FILIAL+BOW_PROTOC
BR8->(dbSetOrder(1)) //BR8_FILIAL+BR8_CODPAD+BR8_CODPSA+BR8_ANASIN
BQB->(dbSetOrder(2)) //BQB_FILIAL+BQB_CODINT+BQB_CDEMP+BQB_NUMCON+BQB_VERSAO+DTOS(BQB_DATINI)
SX5->(dbSetOrder(1)) //X5_FILIAL+X5_TABELA+X5_CHAVE
CV3->(dbSetOrder(3)) //CV3_FILIAL+CV3_RECORI
B45->(dbSetOrder(1)) //B45_FILIAL+B45_OPEMOV+B45_ANOAUT+B45_MESAUT+B45_NUMAUT+B45_SEQUEN
BK6->(dbSetOrder(4)) //BK6_FILIAL+BK6_CGC
TRBLIV->(dbEval({|| nTotReg++ }))
TRBLIV->(dbGotop())

//define regua
oReport:setMeter(TRBLIV->(nTotReg))
	
If !TRBLIV->(EoF())

	If MV_PAR06 == 1
		//inicia sessao
		oSGERAL:init()	
	EndIf
	
	while !oReport:cancel() .and. !TRBLIV->(eof())

		oReport:incMeter()
		
		SE2->( msGoTo( TRBLIV->SE2Recno ) )	
		BD7->( msGoTo( TRBLIV->BD7Recno ) )
		
		// GUSTAVO BARCELOS - 07/02/2018 - Posiciona em BCI para buscar BCI_DTDIGI
		BCI->( DBSetOrder(1) )
		If BCI->( MSSeek( xFilial("BCI") + BD7->( BD7_CODOPE+BD7_CODLDP+BD7_CODPEG ) ) )
			cBCIDtDigi := DtoC(BCI->BCI_DTDIGI)
		Else
			cBCIDtDigi := ""
		EndIf

		// Controle de arredondamento de títulos
		// Se Peg diferente ou Titulo diferente do recno e recno válido
		If ( nPosSE2 <> TRBLIV->SE2Recno .and. TRBLIV->SE2Recno > 0 )		// cLastPEG <> BD7->(BD7_CODOPE+BD7_CODLDP+BD7_CODPEG) .or.    
			nPosSE2 := TRBLIV->SE2Recno
			cLastPEG:= BD7->(BD7_CODOPE+BD7_CODLDP+BD7_CODPEG)
			nAcuIRRF	:= 0	// Acumula o IR em valor
			nAcuISS		:= 0	// Acumula o ISS em valor
			nAcuINSS	:= 0	// Acumula o INSS em valor
			nAcuPIS		:= 0	// Acumula o PIS em valor
			nAcuCOF		:= 0	// Acumula o COFINS em valor
			nAcuCSLL	:= 0	// Acumula o CSLL em valor
			nAcuDesc	:= 0	// Acumula o Desconto em valor
			nAcuPerc	:= 0	// Acumula o percentual do valor pago para ajuste do último registro do título
			nSaldo		:= SaldoTit(SE2->E2_PREFIXO, SE2->E2_NUM, SE2->E2_PARCELA, SE2->E2_TIPO, SE2->E2_NATUREZ, 'P', SE2->E2_FORNECE, 1, SE2->E2_BAIXA, SE2->E2_BAIXA, SE2->E2_LOJA, xFilial('SE2'), 1, 2 ) 
		EndIf

		BD6->( msGoTo( TRBLIV->BD6Recno ) )

		//posiciona no cabecalho da guia
		if cChaveCAB <> BD7->(BD7_FILIAL+BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO)
	    	
	       	cAliasCAB := PlRetAlias( BD7->BD7_CODOPE,BD7->BD7_TIPGUI)
	        cChaveCAB := BD7->(BD7_FILIAL+BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO)
	       	  
	        (cAliasCAB)->( msSeek( cChaveCAB ) )
	        
	        lReemb	:= .F.
	        //guia de reembolso
	        if BD7->BD7_TIPGUI == REEMBOLSO
		        B44->( msSeek( xFilial("B44") + (cAliasCAB)->(BD5_OPEMOV+BD5_ANOAUT+BD5_MESAUT+BD5_NUMAUT) ) )
		        BOW->( msSeek( xFilial("BOW") + B44->B44_PROTOC ) )
		        lReemb	:= Month(BD7->BD7_DTDIGI) == Month(BD7->BD7_DTCTBF) 	        
	        endIf
		    
		    //Posiciona nas tabelas auxliares  
			fposTAux(lBD7_TPEVCT)
		    
			// DATA DE VENCIMENTO PARA O USUÁRIO
			aRetBlq	:= PLSIBBLQ(dtos(dDatAte),dtos(dDatAte),,BD7->(BD7_OPEUSR+BD7_CODEMP+BD7_MATRIC),BD7->BD7_TIPREG,BA1->BA1_LOCSIB,'')
			if Len(aRetBlq) > 0 .and. valType("aRetBlq[Len(aRetBlq)]") == 'L'
				dTerCon	:= iIf(aRetBlq[len(aRetBlq),7], Iif(aRetBlq[len(aRetBlq)]=='0', aRetBlq[len(aRetBlq),3], aRetBlq[len(aRetBlq),4] ), ctod('') )
			else
				dTerCon	:= ctod('')
			endIf 		
				
			cChvGui := BD7->(BD7_CODLDP+BD7_CODPEG+BD7_NUMERO)
	    
	    EndIf

		// Classificações abaixo ficam fora do if de cabeçalho porque pode rejeitar o primeiro registro		

	    // Classifica o tipo de documento
		If BD7->BD7_TIPGUI == REEMBOLSO
			cTipDoc	:= 'REM'
		ElseIf BAU->BAU_TIPPRE = cPlTpRec
			cTipDoc	:= 'RECT'
		ElseIf cAliasCab == 'BE4' .or. ( cAliasCab == 'BD5' .and. BD5->BD5_TIPATE < '14' )
			cTipDoc	:= 'FAT'
		Else
			// Descarta o que não consegue classificar
			TRBLIV->(dbSkip())
			Loop					
		EndIf

		// Classifica o tipo de faturamento
	    if BG9->BG9_TIPO == "1" //PF
			cTipFat := "F"     
		else
	        if empty(BA1->BA1_CONEMP)
				cMsg := "Contrato (BT5) não cadastrado."
				cMsg += "Usuário: " + BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPREG)
				aadd(aLog,cMsg)
	            TRBLIV->(dbSkip())
	        	loop
	        	
	        else
	        	// Eventual
	            if BT5->BT5_TIPOIN == cPlsCDIE
	                cTipFat := "E" 
	            // Repasse
	            elseIf BT5->BT5_TIPOIN == '02'
	                cTipFat := "R"
	            // Reciprocidade
	            elseIf BT5->BT5_TIPOIN == '03'
	                cTipFat := "RC"
	            // PJ
	            else
	                cTipFat := "J" 
	            endIf
		    endIf
		endIf    
		
		//Alimenta data de inicio, e término do contrato quando outro tipo de faturamento. 
		If cTipFat $ "F#J"
			dIniCon := BA1->BA1_DATINC
		Else
			dIniCon := BQB->BQB_DATINI
			dTerCon := IIf(Empty(dTerCon), BQB->BQB_DATFIN, dTerCon )
		EndIf

		//Alimenta o numero do contrato...
		Do Case
			Case cTipFat == "F"
				cNumCon := BA1->BA1_CODINT + "." + BA1->BA1_CODEMP + "." + BA1->BA1_MATRIC + space(16) 
			Case cTipFat == "J"
				cNumCon := BA1->BA1_CODINT + "." + BA1->BA1_CODEMP + "." + BA1->BA1_CONEMP + "." + BA1->BA1_SUBCON
			OtherWise
				cNumCon := BA1->BA1_CODINT + "." + BA1->BA1_CODEMP + "." + BA1->BA1_CONEMP + space(10)
		EndCase
		
		//Checa se repete item da guia para posicionamentos 
		If cChaveBD7 <> BD7->(BD7_FILIAL+BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_SEQUEN)
		    cChaveBD7 := xFilial("BD7") + BD7->(BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_SEQUEN)
			//posiciona na tabela YR - por Item
			If lBD7_TPEVCT
				If SX5->( X5_FILIAL + X5_TABELA + AllTrim(X5_CHAVE) ) <> xFilial("SX5") + 'YR' + BD7->BD7_TPEVCT 	
					SX5->( msSeek( xFilial("SX5") + 'YR' + BD7->BD7_TPEVCT  ) )
					cTpEvCt	:= SX5->X5_DESCRI
				EndIf
			EndIf	
	        //guia de reembolso
	        If BD7->BD7_TIPGUI == REEMBOLSO
				B45->( msSeek( xFilial("B45") + (cAliasCAB)->(BD5_OPEMOV+BD5_ANOAUT+BD5_MESAUT+BD5_NUMAUT) + BD7->BD7_SEQUEN  ) )
				BK6->( msSeek( xFilial("BK6") + B45->B45_CODREF ) )
		        lReemb	:= Month(BD7->BD7_DTDIGI) == Month(BD7->BD7_DTCTBF) 	        
	        EndIf
		EndIf 	
		
		// Nao considera se nao conseguiu classificar
		if empty(cTipDoc)
			TRBLIV->(dbSkip())
			loop
		endIf		
	
		//Se Benef.Operadoras, não deve considerar outras operadoras               
		if MV_PAR07 == 1 .and. BT5->BT5_INTERC == '1'
			TRBLIV->(dbSkip())
			loop
		endIf	
		
		//Se Benef.Outras Operadoras, não deve considerar guias de reembolsos.     
		if MV_PAR07 == 2 .and. ( BT5->BT5_INTERC <> '1' .or. BD7->BD7_TIPGUI == '04' )
			TRBLIV->(dbSkip())
			loop
		endIf	
		
		//Se N.Rel.Atd Medico/Hospitalar, filtra Atendimentos de Saúde Ocupacional.
		if MV_PAR07 == 3 .and. ( BT5->BT5_INTERC == '1' .or. BD5->BD5_TIPATE < '14' )
			TRBLIV->(dbSkip())
			loop
		endIf	
		
		//Se Ressarcimento ao SUS, filtra atendimentos por RDA = MV_RDASUS         
		if MV_PAR07 == 4 .and. ( BT5->BT5_INTERC == '1' .or. BD7->BD7_CODRDA != cRDASUS )
			TRBLIV->(dbSkip())
			loop
		endIf
	
		if oReport:Cancel()
			exit
		endIf
		
		// Valida registro, se retornar .T. nao reposiciona
		if cLastFam <> BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC)
			nPosBA1	:= BA1->(Recno())
   			cLastFam := BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC)
		    BA1->( msSeek( xFilial("BA1") + TRBLIV->( BD7_OPEUSR + BD7_CODEMP + BD7_MATRIC )+ getNewPar("MV_PLTRTIT",'00') ) ) 
			cMatTit := BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPREG+BA1_DIGITO)
			cCpfTit := BA1->BA1_CPFUSR
			cNomTit := BA1->BA1_NOMUSR
			BA1->(msGoTo(nPosBA1))
		EndIf
		
		if Empty(dDtVenc) .or. BD7->BD7_CODRDA+DtoS(BD7->BD7_DTDIGI) <> cLastRDA
			cLastRDA := BD7->BD7_CODRDA+DtoS(BD7->BD7_DTDIGI)
			nPos	 := ascan(aBauVenc,{|x| x[1] == BD7->BD7_CODRDA+DtoS(BD7->BD7_DTDIGI) })
			if nPos == 0
				// Retorna a data de pagamento em função do conhecimento da guia
				dDtVenc := PlsChknCal( StrZero(Month(BD7->BD7_DTDIGI),2) )

				If dDtVenc <= BD7->BD7_DTDIGI
					cDiaPag	:= StrZero( Day(dDtVenc), 2 )
					cMesAux := StrZero( Month(dDtVenc), 2 )
					cAnoAux := StrZero( Year(dDtVenc), 4 )
					If cMesAux == "12"
						cMesPag := "01"
						cAnoPag := Soma1(cAnoAux)
					else
						cMesPag := Soma1(cMesAux)
						cAnoPag := cAnoAux
					EndIf
					dDtVenc	:= CtoD(cDiaPag + "/" + cMesPag + "/" + cAnoPag)
				EndIf							

				aAdd( aBauVenc, { BD7->BD7_CODRDA+DtoS(BD7->BD7_DTDIGI), dDtVenc } )

			else
				dDtVenc	:= aBauVenc[nPos,2]

			endIf
		endIf 

   		if cMesAno <> BD7->(BD7_MESPAG+BD7_ANOPAG)  
			//reiniciar ar quebras por tipo de contrato, cobertura, modpag e ad lei
			if !empty(cMesAno) .and. MV_PAR06 == 1 
				cSeMpADl := ''
		 		cTipCon	 := ''
				oSTPCONTRATO:finish()
				oSSEGMPADL:finish()
				oSMESANO:finish()
			endIf
			
			cMesAno := BD7->(BD7_MESPAG+BD7_ANOPAG)
			
			if MV_PAR06 == 1 
				//inicia sessao
				oSMESANO:init()	
				//alimenta celulas
				oSMESANO:cell("MESANO"):setValue(cMesAno)
				//imprime o conteudo das celulas na linha
				oSMESANO:printLine()
			endIf
		endIf
	
		if cLastProd <> BI3->BI3_CODIGO
			cLastProd 	:= BI3->BI3_CODIGO  			
			cSusEp		:= BI3->BI3_SUSEP
			dRegAns		:= BI3->BI3_DTAPPR
			cCodSeg 	:= BI3->BI3_CODSEG
			cDescSeg 	:= allTrim(BI6->BI6_DESCRI)
								
			//1=Pre-Pagamento;2=Demais Modalidades;3=Pos-Estabelecido;4=Misto (Pre/Pos); 9=Nao Definida
			nPos := ascan(aModPag,{|x| x[2] == allTrim(BI3->BI3_MODPAG)})
			if nPos > 0 
				cModPag := allTrim(aModPag[nPos,3])
			else
				cModPag := ""
			endIf
			//data aprovacao do produto pela ans
			cADLei := Iif( BI3->BI3_DTAPPR <= ADLei, 'Antes da lei','Depois da lei' )
		endIf
				
		if MV_PAR06 == 1
			if !empty(cTipCon) .and. cTipCon <> BI3->BI3_TIPCON
				//reiniciar quebra tipo de contrato
				cTipCon := ''
				oSTPCONTRATO:finish()
			endIf
			
			if !empty(cSeMpADl) .and. cSeMpADl <> cCodSeg+' - '+cModPag+' - '+cADLei			
				if !empty(cTipCon)
					oSTPCONTRATO:finish()
				endIf
				//reiniciar quebra de segmento
				cTipCon := ''
				oSSEGMPADL:finish()
			endIf	
		
			//segregado por seguimento, modalidade de pagamento e Ad lei			
			if cSeMpADl <> cCodSeg + ' - ' + cModPag + ' - ' + cADLei
				cSeMpADl := cCodSeg + ' - ' + cModPag + ' - ' + cADLei
				//inicia sessao
				oSSEGMPADL:init()	
				//alimenta celulas
				oSSEGMPADL:cell("SEGMODADLEI"):setValue(cDescSeg + " | " + cModPag + " | " + cADLei)
				//imprime o conteudo das celulas na linha
				oSSEGMPADL:printLine()
			endIf

			//Tipo de contrato - TPCONTRATO
			if cTipCon <> BI3->BI3_TIPCON 
				cTipCon := BI3->BI3_TIPCON 
				//inicia sessao
				oSTPCONTRATO:init()	
				//alimenta celulas
				oSTPCONTRATO:cell("TPCONTRATO"):setValue( BII->BII_DESCRI )			
				//imprime o conteudo das celulas na linha
				oSTPCONTRATO:printLine()
			endIf
			
		else
			//segregado por seguimento, modalidade de pagamento e Ad lei			
			if cSeMpADl <> cCodSeg + ' - ' + cModPag + ' - ' + cADLei
				cSeMpADl := cCodSeg + ' - ' + cModPag + ' - ' + cADLei
				cTipCon := ''
			endIf
			//Tipo de contrato - TPCONTRATO
			if cTipCon <> BI3->BI3_TIPCON
				cTipCon := BI3->BI3_TIPCON 
			endIf
		endIf
		
		// Posicionar CV3
		lCT2Ativo 	:= .F.
		cLastBD7 	:= allTrim( str( TRBLIV->BD7Recno ) )
		CV3->( msSeek( xFilial('CV3') + 'BD7' + cLastBD7 ,.f.) )
		While !lCT2Ativo .and. !CV3->(eof()) .and. allTrim(CV3->CV3_RECORI) == cLastBD7
			CT2->( msGoTo( val( CV3->CV3_RECDES ) ) )
			if CT2->(deleted())
				CV3->(dbSkip())
				loop
			else
				lCT2Ativo 	:= .t.
				cDocCtb		:= CT2->(CT2_LOTE+CT2_SBLOTE+CT2_DOC)
				dDtCtb		:= CT2->CT2_DATA
			endIf
		endDo

		// Limpa variaveis a cada registro para nao influenciar na soma dos totalizadores
		nValINSS := 0
		nValIRRF := 0
		nValISS  := 0
		nValDesc := 0
		nVlrLiqG := 0
		nValBrut := 0		

		//informacoes do titulo
		oSTITULO:init()	
		oSTITULO:cell("CODLDP"):setValue(BD7->BD7_CODLDP)		
		oSTITULO:cell("NUMPRT"):setValue(BD7->BD7_CODPEG)		
		oSTITULO:cell("NUMGUI"):setValue(BD7->BD7_NUMERO)		
		oSTITULO:cell("CONTRATO"):setValue(BA1->(BA1_CONEMP+BA1_VERCON+BA1_SUBCON+BA1_VERSUB))
		oSTITULO:cell("MATRIC"):setValue(cMatTit)
        oSTITULO:cell("INICON"):setValue(dIniCon)
        oSTITULO:cell("TERCON"):setValue(IIf(Empty(dTerCon), CtoD('31/12/9999'), dTerCon))
        oSTITULO:cell("DTCONH"):setValue(cBCIDtDigi)						//setValue(BD7->BD7_DTDIGI)
		
		oSTITULO:cell("NOMETIT"):setValue(cNomTit)	// posicione("BA1",1,xFilial("BA1") + BD7->(BD7_OPEUSR+BD7_CODEMP+BD7_MATRIC) + getNewPar("MV_PLTRTIT",'00'), "BA1_NOMUSR")
		oSTITULO:cell("CNPJTIT"):setValue(cCpfTit)
  		oSTITULO:cell("NOMEBEN"):setValue(BA1->BA1_NOMUSR)
  		
		oSTITULO:cell("DTOCORR"):setValue(BD7->BD7_DATPRO)
		oSTITULO:cell("CODPRE"):setValue(BD7->BD7_CODRDA)
		cCnpjPre := IIf( BD7->BD7_TIPGUI == REEMBOLSO, IIf(!Empty(B45->B45_CODREF), IIf(!Empty(BK6->BK6_CGC) ,BK6->BK6_CGC ,cCpfTit), IIf(!Empty(BOW->BOW_CODREF),BOW->BOW_CODREF, cCpfTit ) ), BAU->BAU_CPFCGC )
		oSTITULO:cell("CNPJPR"):setValue( cCnpjPre )
		oSTITULO:cell("NOMEPR"):setValue( IIf( BD7->BD7_TIPGUI == REEMBOLSO, IIf(!Empty(B45->B45_CODREF), IIf(!Empty(BK6->BK6_NOME),BK6->BK6_NOME,cNomTit), IIf(!Empty(BOW->BOW_NOMREF),BOW->BOW_NOMREF, cNomTit ) ), BAU->BAU_NOME   ) )
		oSTITULO:cell("FORNECE"):setValue(IIf( BD7->BD7_TIPGUI == REEMBOLSO, BOW->BOW_CODCLI, BAU->BAU_CODSA2 ) )
		oSTITULO:cell("TIPDOC"):setValue(cTipDoc)
		
		oSTITULO:cell("DOCCTB"):setValue( Iif(lCT2Ativo,cDocCtb,'') )
		oSTITULO:cell("DTCTB"):setValue( Iif(lCT2Ativo,dDtCtb,ctod('') ) )
		
		oSTITULO:cell("VLREVE"):setValue( IIf(lReemb, TRBLIV->BD7TVLRPAG, TRBLIV->BD7TVLRAPR) )

		If lConsTxPg 
			oSTITULO:cell("VLTXPG"):setValue(TRBLIV->BD7TVLTXPG)
			oSTITULO:cell("VLRGTX"):setValue(TRBLIV->BD7TVLRGTX)
		EndIf	

		oSTITULO:cell("VLRGLO"):setValue(IIf(BD7->BD7_FASE>'1',IIf(lReemb, 0, IIf( BD7->BD7_DTCTBF <= dDatAte, TRBLIV->BD7TVLRGLO, 0 ) ), 0))
		oSTITULO:cell("DTGER"):setValue(BD7->BD7_DTPAGT)
		
		oSTITULO:cell("TIPEVE"):setValue( iIf(lBD7_TPEVCT, cTpEvCt, '') ) 
		
		oSTITULO:cell("REGPRO"):setValue(cSusEp)
		
		If MV_PAR06 == 2
			oSTITULO:cell("SEGMENTACAO"):setValue(cDescSeg + " | " + cModPag + " | " + cADLei)			
			oSTITULO:cell("TPCONTRATO"):setValue( BII->BII_DESCRI )			
		EndIf
		
		oSTITULO:cell("DTBAIX"):setValue(SE2->E2_BAIXA)
		// PFPJ
		oSTITULO:cell("PFPJ"):setValue(IIf(Len(cCnpjPre)<14, 'PF', 'PJ' ))

		oSTITULO:cell("TITULO"):setValue(SE2->(E2_PREFIXO+E2_NUM+E2_PARCELA+E2_TIPO))
			oSTITULO:cell("DTVENC"):setValue(SE2->E2_VENCREA)
		nValBrut:= SE2->(E2_VALOR+E2_INSS+E2_IRRF+E2_ISS+E2_DESCONT)
		// Fator de representacao desse item no total do titulo
		nFator := IIf( TRBLIV->BD7TVLRPAG/nValBrut >0, NoRound(TRBLIV->BD7TVLRPAG/nValBrut,8) , 1 )
		// No fator, aplica o percentual que pagou desse título, analisando o que está em aberto
		If nSaldo > 0 
			nFator := nFator * ( 1- NoRound(nSaldo / SE2->E2_VALOR,8) )
		EndIf

		nAcuPerc	+= nFator		// Acumula o percentual do valor pago para ajuste do último registro do título

		If nFator > nLimFat	
			nValINSS	:= NoRound(SE2->E2_INSS*nFator,2)
			oSTITULO:cell("VLINSS"):setValue(nValINSS)
			nAcuINSS	+= nValINSS		// Acumula o INSS em valor
	
			nValIRRF	:= NoRound(SE2->E2_IRRF*nFator,2)
			oSTITULO:cell("VLIRRF"):setValue(nValIRRF)
			nAcuIRRF	+= nValIRRF		// Acumula o IR em valor
	
			nValISS		:= NoRound(SE2->E2_ISS*nFator,2)
			oSTITULO:cell("VLISS"):setValue(nValISS)
			nAcuISS		+= nValISS		// Acumula o ISS em valor
	
			nValPIS		:= NoRound(SE2->E2_PIS*nFator,2)
			oSTITULO:cell("VLPIS"):setValue(nValPIS)
			nAcuPIS		+= nValPIS		// Acumula o PIS em valor
	
			nValCOF		:= NoRound(SE2->E2_COFINS*nFator,2)
			oSTITULO:cell("VLCOF"):setValue(nValCOF)
			nAcuCOF		+= nValCOF		// Acumula o COFINS em valor
	
			nValCSLL	:= NoRound(SE2->E2_CSll*nFator,2)
			oSTITULO:cell("VLCSLL"):setValue(nValCSLL)
			nAcuCSLL	+= nValCSLL		// Acumula o CSLL em valor
	
			nValDesc	:= NoRound(SE2->E2_DESCONT*nFator,2)
			oSTITULO:cell("VLDESC"):setValue(nValDesc)
			nAcuDesc	+= nValDesc	// Acumula o Desconto em valor
		Else
			// Zera variaveis
			nValINSS	:= 0
			oSTITULO:cell("VLINSS"):setValue(nValINSS)

			nValIRRF	:= 0
			oSTITULO:cell("VLIRRF"):setValue(nValIRRF)

			nValISS		:= 0
			oSTITULO:cell("VLISS"):setValue(nValISS)

			nValDesc	:= 0
			oSTITULO:cell("VLDESC"):setValue(nValDesc)
		
		EndIf
		// Vlr.Liq.de Glosa= Vlr,Evento + Tx.Adm. - Glosas (VLLIQG)
		If lConsTxPg 
			nVlrLiqG := TRBLIV->BD7TVLRPAG + TRBLIV->BD7TVLTXPG - TRBLIV->BD7TVLRGTX + IIf(BD7->BD7_FASE>'1',IIf(lReemb, 0, IIf( BD7->BD7_DTCTBF <= dDatAte, TRBLIV->BD7TVLRGLO, 0 ) ), 0) 
		Else
			nVlrLiqG := TRBLIV->BD7TVLRPAG + IIf(BD7->BD7_FASE>'1',IIf(lReemb, 0, IIf( BD7->BD7_DTCTBF <= dDatAte, TRBLIV->BD7TVLRGLO, 0 ) ), 0)   
		EndIf	
		oSTITULO:cell("VLLIQG"):setValue(nVlrLiqG)

		// Viro o registro antes de fechar a linha para recalcular arredondamento, se foi o último registro do título
		TRBLIV->(dbSkip())		
		If ( TRBLIV->(Eof()) .or. nPosSE2 <> TRBLIV->SE2Recno) .and. nVlrLiqG > 0
			nAcuPerc	:= IIf(nAcuPerc > 1, 1, nAcuPerc)		// Mata arredondamentos que excedam 100%

			If nAcuINSS <> SE2->E2_INSS .and. Round(SE2->E2_INSS*nAcuPerc,2) <> nAcuINSS
				nValDif := Round(SE2->E2_INSS*nAcuPerc,2) - nAcuINSS
				nValINSS += nValDif
				oSTITULO:cell("VLINSS"):setValue(nValINSS)
			EndIf

			If nAcuIRRF <> SE2->E2_IRRF .and. Round(SE2->E2_IRRF*nAcuPerc,2) <> nAcuIRRF
				nValDif := Round(SE2->E2_IRRF*nAcuPerc,2) - nAcuIRRF
				nValIRRF += nValDif
				oSTITULO:cell("VLIRRF"):setValue(nValIRRF)
			EndIf

			If nAcuISS <> SE2->E2_ISS .and. Round(SE2->E2_ISS*nAcuPerc,2) <> nAcuISS
				nValDif := Round(SE2->E2_ISS*nAcuPerc,2) - nAcuISS
				nValISS += nValDif
				oSTITULO:cell("VLISS"):setValue(nValISS)
			EndIf

			If nAcuPIS <> SE2->E2_PIS .and. Round(SE2->E2_PIS*nAcuPerc,2) <> nAcuPIS
				nValDif := Round(SE2->E2_PIS*nAcuPerc,2) - nAcuPIS
				nValPIS += nValDif
				oSTITULO:cell("VLPIS"):setValue(nValPIS)
			EndIf

			If nAcuCOF <> SE2->E2_COFINS .and. Round(SE2->E2_COFINS*nAcuPerc,2) <> nAcuCOF
				nValDif := Round(SE2->E2_COFINS*nAcuPerc,2) - nAcuCOF
				nValCOF += nValDif
				oSTITULO:cell("VLCOF"):setValue(nValCOF)
			EndIf

			If nAcuCSLL <> SE2->E2_CSLL .and. Round(SE2->E2_CSLL*nAcuPerc,2) <> nAcuCSLL
				nValDif  := Round(SE2->E2_CSLL*nAcuPerc,2) - nAcuCSLL
				nValCSLL += nValDif
				oSTITULO:cell("VLCSLL"):setValue(nValCSLL)
			EndIf

			If nAcuDesc <> SE2->E2_DESCONT .and. Round(SE2->E2_DESCONT*nAcuPerc,2) <> nAcuDesc
				nValDif  := Round(SE2->E2_DESCONT*nAcuPerc,2) - nAcuDesc
				nValDesc += nValDif
				oSTITULO:cell("VLDESC"):setValue(nValDesc)
			EndIf								

		EndIf

		// Vlr.Liq.de Ret.= Vlr.Eve + Tx.Adm -Glosas -Impostos na Fonte - Descontos (VLLIQR)
		oSTITULO:cell("VLLIQR"):setValue( nVlrLiqG - ( nValINSS + nValIRRF + nValISS + nValPIS + nValCOF + nValCSLL + nValDesc ) )

		oSTITULO:printLine()
		oSTITULO:finish()
	EndDo

	If MV_PAR06 == 1	
		oSTPCONTRATO:finish()
		oSSEGMPADL:finish()
		oSMESANO:finish()
		oSGERAL:finish()	
	EndIf

	if  lLog .and. len(aLog) > 0
		ocorrencias(oOcorrencias,aLog)
	else
		oOcorrencias:hide()
	endIf

	oReport:finish()
	oReport:endPage()
	
EndIf

//Fecha a tabela temporária 
TRBLIV->(dbCloseArea())

// Limpa os arrays
aSize(aBauVenc,1)
aDel(aBauVenc,1)

aSize(aPadProd,1)
aDel(aPadProd,1)

Return

/*/{Protheus.doc} getTrbQuery
Executa query 

@author DEV
@since 05/03/2016
@version ALL
/*/
static function getTrbQuery(lLivro,lLog,dDatDe,dDatAte)
local nX		 := 0
local nPos		 := 0
local nFator	 := 0  
local cQuery	 := ''
local cWhere	 := '' 
local aStruSQL 	 := {}
local aPadProd	 := {}
local aTipEvct	 := {}
local aSetField	 := {}
local aTipRel	 := { "O", "C", "M", "S", "D" }		// Tipo de Relatório: Operadora, Corresp.Assumida, N.Rel.Pl.Med.Hosp, Ressar.SUS, N.Rel.Pl.Odonto 
local lBD7_TPEVCT:= BD7->(fieldPos('BD7_TPEVCT')) > 0
local lConsTxPg		:= BD7->(fieldPos('BD7_VLTXPG')) > 0 .and. BD7->(fieldPos('BD7_VLRGTX')) > 0
local cPlTpRec	 	:= getNewPar("MV_PLTPREC","016")
Local cRDASUS	:= getNewPar("MV_RDASUS","SUS")
Local aMotBx	:= {}
Local cMovBan	:= ''

local nTFilial		:= tamSX3("E2_FILIAL")[1]
local nPFilial		:= 1
local nTPrefixo		:= tamSX3("E2_PREFIXO")[1]
local nPPrefixo		:= nPFilial + nTFilial + 1
local nTNumero		:= tamSX3("E2_NUM")[1]
local nPNumero		:= nPPrefixo + nTPrefixo + 1
local nTParcela		:= tamSX3("E2_PARCELA")[1]
local nPParcela		:= nPNumero + nTNumero +  1
local nTTipo		:= tamSX3("E2_TIPO")[1]
local nPTipo		:= nPParcela + nTParcela + 1
local nTFornecedor	:= tamSX3("E2_FORNECE")[1]
local nPFornecedor	:= nPTipo + nTTipo + 1
local nTLoja		:= tamSX3("E2_LOJA")[1]
local nPLoja		:= nPFornecedor + nTFornecedor + 1
Local lMsSql     := Upper(TcGetDb()) $ "MSSQL"

if empty(MV_PAR01) .OR. Empty(MV_PAR02) .or. dDatDe > Date() .or. dDatAte > Date() 
    msgAlert(STR0042,STR0046) //"Insira um período válido."//"Atenção"
    Return({.T.})
endIf

if empty(MV_PAR03)
    msgAlert(STR0043,STR0046) //"Operadora deve ser informada."//"Atenção"
    Return({.T.})
endIf

if empty(MV_PAR04+MV_PAR05)
    msgAlert(STR0044,STR0046) //"Parametros de Empresa devem ser informados."//"Atenção"
    Return({.T.})
endIf
		
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Executa ponto de entrada para Complemento de Filtro principal.           |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Existblock("PLR44XP1")
	cWhere += ExecBlock("PLR44XP1",.f.,.f.,{ '443'+aTipRel[MV_PAR07] })
Endif

//motivos de baixa que faz movimentacao bancaria
aMotBx := readMotBx() 
for nX = 1 to len(aMotBx)
    if subStr(aMotBx[nX],19,1) == 'S'  
        if nX > 1
            cMovBAN += "|"
        endIf  
        cMovBAN += subStr(aMotBx[nX],01,03)
    endIf
next

// Elimina array
aSize(aMotBx,1)
aDel(aMotBx,1)

// Query principal na Composição dos Itens da Guia
cQuery	+= " SELECT BD7_TIPGUI,BE4.BE4_TIPPRE,BD5.BD5_TIPPRE,BD5.BD5_TIPATE,BD7_DTDIGI,BI3_CODSEG,BI3_MODPAG,BI3_DTAPPR,"
cQuery	+= "BI3_TIPCON,BD7_CODRDA,BD7_CODOPE,BD7_CODLDP,BD7_CODPEG,BD7_NUMERO,BD7_OPEUSR,BD7_CODEMP,BD7_MATRIC,BD7_TIPREG,"
If lBD7_TPEVCT
	cQuery	+= "BD7_TPEVCT,BD7_DATPRO,  "
Else
	cQuery	+= "BD7_CODPAD,BD7_CODPRO,BD7_DATPRO,  "
EndIf
cQuery	+= "BD7_CONEMP,"
cQuery	+= "BD7_FASE,MIN(BD7.R_E_C_N_O_) AS BD7Recno, "
cQuery	+= "MIN(BD6.R_E_C_N_O_) AS BD6Recno, "
cQuery	+= "SUM(BD7_VLRMAN) AS BD7TVLRMAN, "
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Executa ponto de entrada para trocar o campo valor apresentado           |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Existblock("PLR44XP2")
	cQuery += "SUM("+ExecBlock("PLR44XP2",.f.,.f.,{ '443'+aTipRel[MV_PAR07] })+") AS BD7TVLRAPR, "
Else
	cQuery	+= "SUM(BD7_VLRAPR*BD6.BD6_QTDPRO) AS BD7TVLRAPR, "
Endif
cQuery	+= "SUM(BD7_VLRPAG) AS BD7TVLRPAG, SUM(BD7_VLRGLO) AS BD7TVLRGLO, "
If lConsTxPg 
	cQuery	+= "SUM(BD7_VLINPT) AS BD7TVLINPT, SUM(BD7_VLTXPG) AS BD7TVLTXPG,"
	cQuery	+= "SUM(BD7_VLRGTX) AS BD7TVLRGTX, SUM(BD7_GLINPT) AS BD7TGLINPT,"
EndIf
cQuery	+= "        SE2.R_E_C_N_O_ AS SE2Recno " 

cQuery	+= " FROM " + PLSSQLNAME("FK7") + " FK7 "+ Iif( lMsSql, ' (NOLOCK) ', '' )
	
cQuery += " INNER JOIN " + PLSSQLNAME("SE2") + " SE2 "+ Iif( lMsSql, ' (NOLOCK) ', '' )
cQuery += "    ON E2_FILIAL	= SUBSTRING(FK7_CHAVE," + cValToChar(nPFilial)  	+ "," + cValToChar(nTFilial) + ")" 
cQuery += "   AND E2_PREFIXO	= SUBSTRING(FK7_CHAVE," + cValToChar(nPPrefixo) 	+ "," + cValToChar(nTPrefixo) + ") "
cQuery += "   AND E2_NUM		= SUBSTRING(FK7_CHAVE," + cValToChar(nPNumero)  	+ "," + cValToChar(nTNumero) + ") "
cQuery += "   AND E2_PARCELA	= SUBSTRING(FK7_CHAVE," + cValToChar(nPParcela)  	+ "," + cValToChar(nTParcela) + ") "
cQuery += "   AND E2_TIPO		= SUBSTRING(FK7_CHAVE," + cValToChar(nPTipo)  		+ "," + cValToChar(nTTipo) + ") "
cQuery += "   AND E2_FORNECE	= SUBSTRING(FK7_CHAVE," + cValToChar(nPFornecedor)  + "," + cValToChar(nTFornecedor) + ") "
cQuery += "   AND E2_LOJA		= SUBSTRING(FK7_CHAVE," + cValToChar(nPLoja)  		+ "," + cValToChar(nTLoja) + ") "	
cQuery += "   AND E2_TIPO NOT IN " + formatIn(MVABATIM+"|"+MVIRABT+"|"+MVINABT,"|")//AB-|FB-|FC-|FU-|IR-|IN-|IS-|PI-|CF-|CS-|FE-|IV-//IR-//IN- 
cQuery += "   AND SE2.D_E_L_E_T_ = '' "
		
cQuery += " INNER JOIN " + PLSSQLNAME("BD7") + " BD7 " + Iif( lMsSql, ' (NOLOCK) ', '' )
cQuery += "    ON BD7_FILIAL = '" + xFilial("BD7") + "' "
cQuery += "   AND BD7_CHKSE2 = E2_FILIAL || '|' || E2_PREFIXO || '|' || E2_NUM || '|' || E2_PARCELA || '|' || E2_TIPO || '|' || E2_FORNECE || '|' || E2_LOJA "
cQuery += "   AND BD7_CODOPE   = '" + MV_PAR03 + "' "
cQuery += "   AND BD7_CODEMP  >= '" + MV_PAR04 + "' "
cQuery += "   AND BD7_CODEMP  <= '" + MV_PAR05 + "' "
cQuery += "   AND BD7_SITUAC <> '2' " // 1 - Ativo / 2 - Cancelado / 3 - Bloqueado
cQuery += "   AND BD7_CODLDP NOT IN( '" + PLSRETLDP(9) + "', '" + PLSRETLDP(4) + "') "
cQuery += "   AND BD7_VLRPAG > 0  " 	// Não deve considerar item glosado 100%
cQuery += "   AND BD7_DTDIGI  <= '"+DtoS(dDatAte)+"' "
cQuery += "   AND BD7.D_E_L_E_T_ = ' ' "
if !empty(MV_PAR08 + MV_PAR09)
	cQuery	+= " AND BD7.BD7_CODRDA >= '" + MV_PAR08 + "' "
	cQuery	+= " AND BD7.BD7_CODRDA <= '" + MV_PAR09 + "' "
endIf

// Itens da Guia
cQuery	+= "INNER JOIN "+RetSqlName("BD6")+" BD6 "+ Iif( lMsSql, ' (NOLOCK) ', '' )
cQuery	+= "ON BD6_FILIAL='"+xFilial('BD6')+"' "
cQuery	+= "AND BD6_CODOPE=BD7.BD7_CODOPE "
cQuery	+= "AND BD6_CODLDP=BD7.BD7_CODLDP "
cQuery	+= "AND BD6_CODPEG=BD7.BD7_CODPEG "
cQuery	+= "AND BD6_NUMERO=BD7.BD7_NUMERO "
cQuery	+= "AND BD6_SEQUEN=BD7.BD7_SEQUEN "
cQuery	+= "AND BD6_CODPAD = BD7.BD7_CODPAD "
cQuery	+= "AND BD6_CODPRO = BD7.BD7_CODPRO "
cQuery	+= "AND BD6_MESPAG = BD7_MESPAG "
cQuery	+= "AND BD6_ANOPAG = BD7_ANOPAG "
cQuery	+= "AND BD6.D_E_L_E_T_ = '' "

// Cabeçalho da Guia de Internação
cQuery	+= "LEFT JOIN "+RetSqlName("BE4")+" BE4 "+ Iif( lMsSql, ' (NOLOCK) ', '' )
cQuery	+= "ON BE4_FILIAL ='"+xFilial('BE4')+"' "
cQuery	+= "AND BE4_CODOPE = BD7.BD7_CODOPE "
cQuery	+= "AND BE4_CODLDP = BD7.BD7_CODLDP "
cQuery	+= "AND BE4_CODPEG = BD7.BD7_CODPEG "
cQuery	+= "AND BE4_NUMERO = BD7.BD7_NUMERO "
cQuery	+= "AND BE4_MESPAG = BD7.BD7_MESPAG "
cQuery	+= "AND BE4_ANOPAG = BD7.BD7_ANOPAG "
cQuery	+= "AND BD7.BD7_TIPGUI = '03'  "
cQuery	+= "AND BE4.D_E_L_E_T_ = '' "

// Cabeçalho das Guias
cQuery	+= "LEFT JOIN "+RetSqlName("BD5")+" BD5 "+ Iif( lMsSql, ' (NOLOCK) ', '' )
cQuery	+= "ON BD5_FILIAL='"+xFilial('BD5')+"' "
cQuery	+= "AND BD5_CODOPE=BD7.BD7_CODOPE "
cQuery	+= "AND BD5_CODLDP=BD7.BD7_CODLDP "
cQuery	+= "AND BD5_CODPEG=BD7.BD7_CODPEG "
cQuery	+= "AND BD5_NUMERO=BD7.BD7_NUMERO "
cQuery	+= "AND BD5_MESPAG = BD7.BD7_MESPAG "
cQuery	+= "AND BD5_ANOPAG = BD7.BD7_ANOPAG "
cQuery	+= "AND BD7.BD7_TIPGUI <> '03'  "
cQuery	+= "AND BD5.D_E_L_E_T_ = '' "

// Produto Saúde
cQuery	+= "LEFT JOIN "+RetSqlName("BI3")+" BI3 "+ Iif( lMsSql, ' (NOLOCK) ', '' )
cQuery	+= "ON BI3_FILIAL='"+xFilial("BI3")+"' "
cQuery	+= "AND BI3_CODINT=BD7.BD7_CODOPE "
cQuery	+= "AND BI3_CODIGO=BD7.BD7_CODPLA "
cQuery	+= "AND BI3_VERSAO='001' "
cQuery	+= "AND BI3.D_E_L_E_T_='' "

cQuery += " WHERE FK7_FILIAL = '" + xFilial("FK7") + "' "
cQuery += "   AND FK7_ALIAS  = 'SE2' "
cQuery += "   AND FK7_IDDOC IN "
// Gera subselecao filtrando datas para identificar os titulos que sofreram movimentacao no periodo
cQuery += " ( SELECT DISTINCT(FK2_IDDOC) FROM " + PLSSQLNAME("FK2") + " FK2 " 
cQuery += " WHERE FK2_FILIAL = '" + xFilial("FK2") + "' "
cQuery += "   AND FK2_DATA BETWEEN '" + dtos(dDatDe) + "' AND '" +  dtos(dDatAte) + "' "
cQuery += "   AND ( FK2_MOTBX IN " + formatIn(cMovBAN,"|")		//lista motivo de baixa que gera movimentacao bancaria ou baixa de PA		
cQuery += "         OR FK2_MOTBX = 'CMP' AND FK2_TPDOC = 'CP' )"		
cQuery += "   AND FK2.D_E_L_E_T_ = ' ' ) "
cQuery += "   AND FK7.D_E_L_E_T_ = ' ' "

cQuery += "   AND BD7_FILIAL = '" + xFilial("BD7") + "' "
cQuery += "   AND BD7_CODOPE   = '" + MV_PAR03 + "' "
cQuery += "   AND BD7_CODEMP  >= '" + MV_PAR04 + "' "
cQuery += "   AND BD7_CODEMP  <= '" + MV_PAR05 + "' "
cQuery += "   AND BD7_SITUAC <> '2' " // 1 - Ativo / 2 - Cancelado / 3 - Bloqueado
cQuery += "   AND BD7_BLOPAG <> '1' "	// Pagamento liberado 
cQuery += "   AND BD7_DTDIGI  > ' ' "
cQuery += "   AND BD7_CODLDP NOT IN( '" + PLSRETLDP(9) + "', '" + PLSRETLDP(4) + "') "
cQuery += "   AND BD7_VLRPAG > 0  " 	// Não deve considerar item glosado 100%
cQuery += "   AND BD7_DTDIGI  <= '"+DtoS(dDatAte)+"' "
cQuery += "   AND BD7.D_E_L_E_T_ = ' ' "
if !empty(MV_PAR08 + MV_PAR09)
	cQuery	+= " AND BD7.BD7_CODRDA >= '" + MV_PAR08 + "' "
	cQuery	+= " AND BD7.BD7_CODRDA <= '" + MV_PAR09 + "' "
endIf

cQuery += cWhere

cQuery	+= " GROUP BY SE2.R_E_C_N_O_,BD7_TIPGUI,BD5.BD5_TIPPRE,BE4.BE4_TIPPRE,BD5.BD5_TIPATE,BD7_DTDIGI,BI3_CODSEG,BI3_MODPAG,BI3_DTAPPR,BI3_TIPCON,BD7_CODRDA,"
cQuery	+= "BD7_CODOPE,BD7_CODLDP,BD7_CODPEG,BD7_NUMERO,BD7_OPEUSR,BD7_CODEMP,BD7_CONEMP,BD7_MATRIC,BD7_TIPREG,BD7_FASE,"

If lBD7_TPEVCT
	cQuery	+= "BD7_TPEVCT,BD7_DATPRO"
Else
	cQuery	+= "BD7_CODPAD,BD7_CODPRO,BD7_DATPRO"
EndIf

//resultado de titulos negociados ou aglutinados em fatura.
cQuery += " UNION ALL "

cQuery	+= " SELECT BD7_TIPGUI,BE4.BE4_TIPPRE,BD5.BD5_TIPPRE,BD5.BD5_TIPATE,BD7_DTDIGI,BI3_CODSEG,BI3_MODPAG,BI3_DTAPPR,"
cQuery	+= "BI3_TIPCON,BD7_CODRDA,BD7_CODOPE,BD7_CODLDP,BD7_CODPEG,BD7_NUMERO,BD7_OPEUSR,BD7_CODEMP,BD7_MATRIC,BD7_TIPREG,"
If lBD7_TPEVCT
	cQuery	+= "BD7_TPEVCT,BD7_DATPRO,  "
Else
	cQuery	+= "BD7_CODPAD,BD7_CODPRO,BD7_DATPRO,  "
EndIf
cQuery	+= "BD7_CONEMP,"
cQuery	+= "BD7_FASE,MIN(BD7.R_E_C_N_O_) AS BD7Recno, "
cQuery	+= "MIN(BD6.R_E_C_N_O_) AS BD6Recno, "
cQuery	+= "SUM(BD7_VLRMAN) AS BD7TVLRMAN, "
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Executa ponto de entrada para trocar o campo valor apresentado           |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Existblock("PLR44XP2")
	cQuery += "SUM("+ExecBlock("PLR44XP2",.f.,.f.,{ '444'+aTipRel[MV_PAR07] })+") AS BD7TVLRAPR, "
Else
	cQuery	+= "SUM(BD7_VLRAPR*BD6.BD6_QTDPRO) AS BD7TVLRAPR, "
Endif
cQuery	+= "SUM(BD7_VLRPAG) AS BD7TVLRPAG, SUM(BD7_VLRGLO) AS BD7TVLRGLO, "
If lConsTxPg 
	cQuery	+= "SUM(BD7_VLINPT) AS BD7TVLINPT, SUM(BD7_VLTXPG) AS BD7TVLTXPG,"
	cQuery	+= "SUM(BD7_VLRGTX) AS BD7TVLRGTX, SUM(BD7_GLINPT) AS BD7TGLINPT,"
EndIf
cQuery	+= "        SE2.R_E_C_N_O_ AS SE2Recno " 

cQuery += " FROM " + PLSSQLNAME("FK7") + " FK7 "+ Iif( lMsSql, ' (NOLOCK) ', '' )

cQuery += " INNER JOIN " + PLSSQLNAME("SE2") + " SE2 "+ Iif( lMsSql, ' (NOLOCK) ', '' )
cQuery += "    ON E2_FILIAL	= SUBSTRING(FK7_CHAVE," + cValToChar(nPFilial)  	+ "," + cValToChar(nTFilial) + ")" 
cQuery += "   AND E2_PREFIXO	= SUBSTRING(FK7_CHAVE," + cValToChar(nPPrefixo) 	+ "," + cValToChar(nTPrefixo) + ") "
cQuery += "   AND E2_NUM		= SUBSTRING(FK7_CHAVE," + cValToChar(nPNumero)  	+ "," + cValToChar(nTNumero) + ") "
cQuery += "   AND E2_PARCELA	= SUBSTRING(FK7_CHAVE," + cValToChar(nPParcela)  	+ "," + cValToChar(nTParcela) + ") "
cQuery += "   AND E2_TIPO		= SUBSTRING(FK7_CHAVE," + cValToChar(nPTipo)  		+ "," + cValToChar(nTTipo) + ") "
cQuery += "   AND E2_FORNECE	= SUBSTRING(FK7_CHAVE," + cValToChar(nPFornecedor)  + "," + cValToChar(nTFornecedor) + ") "
cQuery += "   AND E2_LOJA		= SUBSTRING(FK7_CHAVE," + cValToChar(nPLoja)  		+ "," + cValToChar(nTLoja) + ") "	
cQuery += "   AND E2_TIPO NOT IN " + formatIn(MVABATIM+"|"+MVIRABT+"|"+MVINABT,"|") //AB-|FB-|FC-|FU-|IR-|IN-|IS-|PI-|CF-|CS-|FE-|IV-//IR-//IN-
cQuery += "   AND SE2.D_E_L_E_T_ = '' "

//titulos negociados ou aglutinados em fatura
cQuery += " INNER JOIN " + PLSSQLNAME("FI8") + " FI8 "+ Iif( lMsSql, ' (NOLOCK) ', '' )
cQuery += "    ON FI8_FILIAL = '" + xFilial("FI8") + "' "
cQuery += "   AND FI8_PRFDES = E2_PREFIXO "
cQuery += "   AND FI8_NUMDES = E2_NUM "
cQuery += "   AND FI8_PARDES = E2_PARCELA "
cQuery += "   AND FI8_TIPDES = E2_TIPO "
cQuery += "   AND FI8_FORDES = E2_FORNECE "
cQuery += "   AND FI8_LOJDES = E2_LOJA "
cQuery += "   AND FI8.D_E_L_E_T_ = ' ' "

cQuery += " INNER JOIN " + PLSSQLNAME("BD7") + " BD7 " + Iif( lMsSql, ' (NOLOCK) ', '' )
cQuery += "    ON BD7_FILIAL = '" + xFilial("BD7") + "' "
cQuery += "   AND BD7_CHKSE2 = FI8_FILIAL || '|' || FI8_PRFORI || '|' || FI8_NUMORI || '|' || FI8_PARORI || '|' || FI8_TIPORI || '|' || FI8_FORORI || '|' || FI8_LOJORI "
cQuery += "   AND BD7_CODOPE   = '" + MV_PAR03 + "' "
cQuery += "   AND BD7_CODEMP  >= '" + MV_PAR04 + "' "
cQuery += "   AND BD7_CODEMP  <= '" + MV_PAR05 + "' "
cQuery += "   AND BD7_SITUAC <> '2' " // 1 - Ativo / 2 - Cancelado / 3 - Bloqueado
cQuery += "   AND BD7_BLOPAG <> '1' "	// Pagamento liberado 
cQuery += "   AND BD7_CODLDP NOT IN( '" + PLSRETLDP(9) + "', '" + PLSRETLDP(4) + "') "
cQuery += "   AND BD7_VLRPAG > 0  " 	// Não deve considerar item glosado 100%
cQuery += "   AND BD7_DTDIGI  <= '"+DtoS(dDatAte)+"' "
cQuery += "   AND BD7.D_E_L_E_T_ = ' ' "
if !empty(MV_PAR08 + MV_PAR09)
	cQuery	+= " AND BD7.BD7_CODRDA >= '" + MV_PAR08 + "' "
	cQuery	+= " AND BD7.BD7_CODRDA <= '" + MV_PAR09 + "' "
endIf

// Itens da Guia
cQuery	+= "INNER JOIN "+RetSqlName("BD6")+" BD6 "+ Iif( lMsSql, ' (NOLOCK) ', '' )
cQuery	+= "ON BD6_FILIAL='"+xFilial('BD6')+"' "
cQuery	+= "AND BD6_CODOPE=BD7.BD7_CODOPE "
cQuery	+= "AND BD6_CODLDP=BD7.BD7_CODLDP "
cQuery	+= "AND BD6_CODPEG=BD7.BD7_CODPEG "
cQuery	+= "AND BD6_NUMERO=BD7.BD7_NUMERO "
cQuery	+= "AND BD6_SEQUEN=BD7.BD7_SEQUEN "
cQuery	+= "AND BD6_CODPAD = BD7.BD7_CODPAD "
cQuery	+= "AND BD6_CODPRO = BD7.BD7_CODPRO "
cQuery	+= "AND BD6_MESPAG = BD7_MESPAG "
cQuery	+= "AND BD6_ANOPAG = BD7_ANOPAG "
cQuery	+= "AND BD6.D_E_L_E_T_ = '' "

// Cabeçalho da Guia de Internação
cQuery	+= "LEFT JOIN "+RetSqlName("BE4")+" BE4 "+ Iif( lMsSql, ' (NOLOCK) ', '' )
cQuery	+= "ON BE4_FILIAL ='"+xFilial('BE4')+"' "
cQuery	+= "AND BE4_CODOPE = BD7.BD7_CODOPE "
cQuery	+= "AND BE4_CODLDP = BD7.BD7_CODLDP "
cQuery	+= "AND BE4_CODPEG = BD7.BD7_CODPEG "
cQuery	+= "AND BE4_NUMERO = BD7.BD7_NUMERO "
cQuery	+= "AND BE4_MESPAG = BD7.BD7_MESPAG "
cQuery	+= "AND BE4_ANOPAG = BD7.BD7_ANOPAG "
cQuery	+= "AND BD7.BD7_TIPGUI = '03'  "
cQuery	+= "AND BE4.D_E_L_E_T_ = '' "

// Cabeçalho das Guias
cQuery	+= "LEFT JOIN "+RetSqlName("BD5")+" BD5 "+ Iif( lMsSql, ' (NOLOCK) ', '' )
cQuery	+= "ON BD5_FILIAL='"+xFilial('BD5')+"' "
cQuery	+= "AND BD5_CODOPE=BD7.BD7_CODOPE "
cQuery	+= "AND BD5_CODLDP=BD7.BD7_CODLDP "
cQuery	+= "AND BD5_CODPEG=BD7.BD7_CODPEG "
cQuery	+= "AND BD5_NUMERO=BD7.BD7_NUMERO "
cQuery	+= "AND BD5_MESPAG = BD7.BD7_MESPAG "
cQuery	+= "AND BD5_ANOPAG = BD7.BD7_ANOPAG "
cQuery	+= "AND BD7.BD7_TIPGUI <> '03'  "
cQuery	+= "AND BD5.D_E_L_E_T_ = '' "

// Produto Saúde
cQuery	+= "LEFT JOIN "+RetSqlName("BI3")+" BI3 "+ Iif( lMsSql, ' (NOLOCK) ', '' )
cQuery	+= "ON BI3_FILIAL='"+xFilial("BI3")+"' "
cQuery	+= "AND BI3_CODINT=BD7.BD7_CODOPE "
cQuery	+= "AND BI3_CODIGO=BD6.BD6_CODPLA "
cQuery	+= "AND BI3_VERSAO='001' "
cQuery	+= "AND BI3.D_E_L_E_T_='' "

cQuery += " WHERE FK7_FILIAL = '" + xFilial("FK7") + "' "
cQuery += "   AND FK7_ALIAS  = 'SE2' "
cQuery += "   AND FK7_IDDOC IN "
// Gera subselecao filtrando datas para identificar os titulos que sofreram movimentacao no periodo, sem repeticao de codigo que gerava duplicidades
cQuery += " ( SELECT DISTINCT(FK2_IDDOC) FROM " + PLSSQLNAME("FK2") + " FK2 " + Iif( lMsSql, ' (NOLOCK) ', '' )
cQuery += " WHERE FK2_FILIAL = '" + xFilial("FK2") + "' "
cQuery += "   AND FK2_DATA BETWEEN '" + dtos(dDatDe) + "' AND '" +  dtos(dDatAte) + "' "
cQuery += "   AND ( FK2_MOTBX IN " + formatIn(cMovBAN,"|")		//lista motivo de baixa que gera movimentacao bancaria ou baixa de PA		
cQuery += "         OR FK2_MOTBX = 'CMP' AND FK2_TPDOC = 'CP' )"		
cQuery += "   AND FK2.D_E_L_E_T_ = ' ' ) "
cQuery += "   AND FK7.D_E_L_E_T_ = ' ' "
cQuery	+= "   AND BD7_DTDIGI  > ' ' "
cQuery += "   AND BD7_FILIAL = '" + xFilial("BD7") + "' "
cQuery += "   AND BD7_CODOPE   = '" + MV_PAR03 + "' "
cQuery += "   AND BD7_CODEMP  >= '" + MV_PAR04 + "' "
cQuery += "   AND BD7_CODEMP  <= '" + MV_PAR05 + "' "
cQuery += "   AND BD7_SITUAC <> '2' " // 1 - Ativo / 2 - Cancelado / 3 - Bloqueado
cQuery += "   AND BD7_CODLDP NOT IN( '" + PLSRETLDP(9) + "', '" + PLSRETLDP(4) + "') "
cQuery += "   AND BD7_VLRPAG > 0  " 	// Não deve considerar item glosado 100%
cQuery += "   AND BD7_DTDIGI  <= '"+DtoS(dDatAte)+"' "
cQuery += "   AND BD7.D_E_L_E_T_ = ' ' "
if !empty(MV_PAR08 + MV_PAR09)
	cQuery	+= " AND BD7.BD7_CODRDA >= '" + MV_PAR08 + "' "
	cQuery	+= " AND BD7.BD7_CODRDA <= '" + MV_PAR09 + "' "
endIf

cQuery += cWhere

cQuery	+= " GROUP BY SE2.R_E_C_N_O_,BD7_TIPGUI,BD5.BD5_TIPPRE,BE4.BE4_TIPPRE,BD5.BD5_TIPATE,BD7_DTDIGI,BI3_CODSEG,BI3_MODPAG,BI3_DTAPPR,BI3_TIPCON,BD7_CODRDA,"
cQuery	+= "BD7_CODOPE,BD7_CODLDP,BD7_CODPEG,BD7_NUMERO,BD7_OPEUSR,BD7_CODEMP,BD7_CONEMP,BD7_MATRIC,BD7_TIPREG,BD7_FASE,"

If lBD7_TPEVCT
	cQuery	+= "BD7_TPEVCT,BD7_DATPRO"
Else
	cQuery	+= "BD7_CODPAD,BD7_CODPRO,BD7_DATPRO"
EndIf

cQuery  += " ORDER BY SE2RECNO, BD7_TIPGUI, BD5_TIPPRE, BE4_TIPPRE, BD5_TIPATE,BD7_DTDIGI, BI3_CODSEG, BI3_MODPAG, BI3_DTAPPR, BI3_TIPCON, BD7_CODRDA, BD7_CODOPE, BD7_CODLDP,"
cQuery  += "BD7_CODPEG, BD7_NUMERO, BD7_OPEUSR, BD7_CODEMP, BD7_CONEMP, BD7_MATRIC, BD7_TIPREG,"
If lBD7_TPEVCT
    cQuery  += "BD7_TPEVCT, BD7_DATPRO  "
Else
    cQuery  += "BD7_CODPAD, BD7_CODPRO, BD7_DATPRO  "
EndIf

If Existblock("PLR44XP3")
	cQuery := ExecBlock("PLR44XP3",.f.,.f.,{ '443'+aTipRel[MV_PAR07], cQuery } ) 
EndIf

nHandle := FCREATE('QRY443.SQL',0)
FWRITE(nHandle, cQuery)
FCLOSE(nHandle)

MPSysOpenQuery( changeQuery(cQuery), 'TRBLIV' )

aStruSQL := TRBLIV->( dbStruct() )

for nX := 1 to len(aStruSQL)

	if aStruSQL[nX][2] <> "C"
		tcSetField('TRBLIV' ,aStruSQL[nX][1],aStruSQL[nX][2],aStruSQL[nX][3],aStruSQL[nX][4])
	endIf
	
next nX

TRBLIV->(dbGotop())

// Elimina array
aSize(aTipRel,1)
aDel(aTipRel,1)

return( {.f.} )


/*/{Protheus.doc} ocorrencias
Ocorrencias

@author DEV
@since 05/03/2016
@version ALL
/*/
static function ocorrencias(oOcorrencias,aLog)
local nTmp 	:= 0
local cTrb 	:= ""
local aStru := {}
local oTempTable

aadd(aStru,{"TIPREG" ,"C",003,0})
aadd(aStru,{"DESCR" ,"C",500,0})

//--< Criação do objeto FWTemporaryTable >---
oTempTable := FWTemporaryTable():New( "TRB" )
oTemptable:SetFields( aStru )
oTempTable:AddIndex( "INDTRB",{ "TIPREG" } )

if( select( "TRB" ) > 0 )
	TRB->( dbCloseArea() )
endIf

oTempTable:Create()

for nTmp := 1 to len(aLog)
	recLock("TRB",.t.)
	TRB->DESCR := aLog[nTmp]
	TRB->(MsUnlock())
next

oOcorrencias:setMeter(("TRB")->(lastRec()))
oOcorrencias:pageBreak(.t.)

dbSelectArea("TRB")
TRB->(dbGoTop())
while ! TRB->(eof())
	oOcorrencias:init()
	oOcorrencias:cell("DESCR"):setValue(TRB->DESCR)
	oOcorrencias:printLine()
	oOcorrencias:finish()
	TRB->(dbSkip())
endDo

if( select( "TRB" ) > 0 )
	oTempTable:Delete()
endIf

return()


/*/{Protheus.doc} VerifBloq
VerifBloq

@author DEV
@since 05/03/2016
@version ALL
/*/
static function VerifBloq(cMatricula,cTipoReg,dFim)
local cBCAName 	:= retSQLName("BCA") 
local cQuery 	:= ""
local lBlqAns	:= .f. 
local dDatBlo	:= stod("")

//Verifica se o usuario esta bloqueado.
cQuery  := " SELECT BCA_TIPO, BCA_DATA, BCA_MOTBLO, BCA_NIVBLQ FROM " + cBCAName
cQuery  += " WHERE BCA_MATRIC = '" + cMatricula + "' AND"
cQuery  += " BCA_TIPREG = '" + cTipoReg + "' AND"
cQuery  += " BCA_DATA <= '" + dtos(dFim) + "' AND "
cQuery  += cBCAName + ".D_E_L_E_T_ <> '*' "
cQuery  += " ORDER BY BCA_DATA, R_E_C_N_O_"

cQuery 	:= 	ChangeQuery (cQuery)

dbUseArea (.T., "TOPCONN", TcGenQry (,,cQuery), "BCAQRY", .T., .T.)

while ! BCAQRY->(eof())

	lBlqAns := .F.

	do case
		case BCAQRY->BCA_NIVBLQ == 'U' //Nivel de Usuario
			if BG3->(msSeek(xFilial("BG3")+BCAQRY->BCA_MOTBLO))
				if ! empty(BG3->BG3_BLQANS)
					lBlqAns := .T.
				endIf
			endIf
		case BCAQRY->BCA_NIVBLQ == 'F' //Nivel de Familia
			if BG1->(msSeek(xFilial("BG1")+BCAQRY->BCA_MOTBLO))
				if ! empty(BG1->BG1_BLQANS)
					lBlqAns := .T.
				endIf
			endIf
		case BCAQRY->BCA_NIVBLQ == 'S' //Nivel de Sub-Contrato
			if BQU->(msSeek(xFilial("BQU")+BCAQRY->BCA_MOTBLO))
				if ! empty(BQU->BQU_BLQANS)
					lBlqAns := .T.
				endIf
			endIf
	endcase

	if lBlqAns .and. BCAQRY->BCA_TIPO == "0" //Bloqueio
		dDatBlo := Stod(BCAQRY->BCA_DATA)
	else
		dDatBlo := stod("        ")
	endIf

	BCAQRY->(dbSkip())
endDo

BCAQRY->(dbCloseArea())

return dDatBlo

/*/{Protheus.doc} fposTAux 

@author  PLS TEAM
@version P12
@since   15.11.05
/*/
static function fposTAux(lBD7_TPEVCT)
local aArea 	  	:= getArea()
Default lBD7_TPEVCT	:= BD7->(fieldPos('BD7_TPEVCT')) > 0

if BAU->(BAU_FILIAL+BAU_CODIGO) <> xFilial("BAU") + BD7->BD7_CODRDA
    BAU->( msSeek( xFilial("BAU") + BD7->BD7_CODRDA ) )
endIf

//Posiciona BA1 - Usuarios                                            
if BA1->(BA1_FILIAL+BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPREG) <> xFilial("BA1") + BD7->( BD7_OPEUSR + BD7_CODEMP + BD7_MATRIC + BD7_TIPREG  )
    BA1->( msSeek( xFilial("BA1") + BD7->( BD7_OPEUSR + BD7_CODEMP + BD7_MATRIC + BD7_TIPREG ),.F. ) )
endIf

//Posiciona BA3 - Familias                                            
if BA3->(BA3_FILIAL+BA3_CODINT+BA3_CODEMP+BA3_MATRIC+BA3_CONEMP+BA3_VERCON+BA3_SUBCON+BA3_VERSUB) <> xFilial("BA3") + BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_CONEMP+BA1_VERCON+BA1_SUBCON+BA1_VERSUB)

    if BA3->( msSeek( xFilial("BA3") + BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_CONEMP+BA1_VERCON+BA1_SUBCON+BA1_VERSUB)))

		//Posiciona BG9 - Grupo/Empresa                                       
        if BG9->(BG9_FILIAL+BG9_CODINT+BG9_CODIGO+BG9_TIPO) <> xFilial("BG9") + BA3->(BA3_CODINT+BA3_CODEMP+BA3_TIPOUS)
            BG9->(msSeek(xFilial("BG9") + BA3->(BA3_CODINT+BA3_CODEMP+BA3_TIPOUS)))
        endIf
		
		//Posiciona BT5 - Contrato                                            
        if BT5->(BT5_FILIAL+BT5_CODINT+BT5_CODIGO+BT5_NUMCON+BT5_VERSAO) <> xFilial("BT5") + BA1->(BA1_CODINT+BA1_CODEMP+BA1_CONEMP+BA1_VERCON)
            BT5->(msSeek(xFilial("BT5") + BA1->(BA1_CODINT+BA1_CODEMP+BA1_CONEMP+BA1_VERCON)))
        endIf
        
    endIf
    
endIf

// Posiciona BI3-Produto Saude                                     
If BI3->(BI3_FILIAL+BI3_CODINT+BI3_CODIGO) <> xFilial("BI3") + BD7->BD7_OPEUSR + BD6->BD6_CODPLA
    BI3->( msSeek( xFilial("BI3") + BD7->BD7_OPEUSR + BD6->BD6_CODPLA ) )
endIf

//Segmentação
if BI6->(BI6_FILIAL+BI6->BI6_CODSEG) <> xFilial("BI6") + BI3->BI3_CODSEG
	BI6->( msSeek( xfilial('BI6') + BI3->BI3_CODSEG ) )
endIf	

//Tipos de Contratos
if BII->(BII_FILIAL+BII_CODIGO) <> xFilial("BII") + BI3->BI3_TIPCON
	BII->( msSeek( xFilial("BII") + BI3->BI3_TIPCON ) )
endIf	
	
//posiciona tabela padrao
If !lBD7_TPEVCT .and. BR8->(BR8_FILIAL+BR8_CODPAD+BR8_CODPSA) <> xFilial("BR8") + BD7->(BD7_CODPAD+BD7_CODPRO)
	BR8->( msSeek( xFilial("BR8") + BD7->(BD7_CODPAD+BD7_CODPRO)) )
endIf	

//Versões dos Contratos
if BA1->(BA1_FILIAL+BA1_CODINT+BA1_CODEMP+BA1_CONEMP+BA1_VERCON) <> xFilial("BQB") + BQB->(BQB_CODINT+BQB_CDEMP+BQB_NUMCON+BQB_VERSAO)
	BQB->( msSeek( xFilial('BQB') + BA1->(BA1_CODINT+BA1_CODEMP+BA1_CONEMP+BA1_VERCON) ) )
endIf	

restarea(aArea)

return 
