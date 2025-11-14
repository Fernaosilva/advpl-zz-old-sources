#INCLUDE "PLSR444.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "FILEIO.CH"
STATIC ADLei := CtoD('31/12/1999')
                               
/*/{Protheus.doc} PLSR444
Registro de Eventos Ressarcidos e Recuperados - Coparticipacao

@author DEV
@since 05/03/2016
@version ALL
Remodelado em 2016/10/25 para atendimento a RN 390
/*/
function PLSR444()
local oReport := nil
local cPerg	  := "PLR444"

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
//local oHISTORICO	:= nil
local oOCORRENCIAS	:= nil
local oBMESANO		:= nil
local oBSEGMDADL	:= nil
local oBTPCONTRATO	:= nil
local OBGERAL		:= nil
Local dDatDe		:= CtoD('01/'+MV_PAR01+'/'+MV_PAR02)
local dDatAte       := LastDay(dDatDe)
local aTpForn       := retSx3Box(X3CBox(Posicione('SX3' , 2 ,"BI3_TPFORN",'X3_CBOX')    ),,,1)
local aModPag       := retSx3Box(X3CBox(Posicione('SX3' , 2 ,"BI3_MODPAG",'X3_CBOX')    ),,,1)

//objeto report
oReport := TReport():new("PLSR444",STR0001,nil,{|oReport| ReportPrint(oReport,OBGERAL,dDatDe,dDatAte,aTpForn,aModPag)},STR0002) //"Registro de Eventos Pagos"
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

// Campos para quebra
/*
TRcell():new(oSTITULO,"MESANO"		,"TRBLIV", "Mês/Ano:" ,"@!", 07)
TRcell():new(oSTITULO,"SEGMENTACAO"	,"TRBLIV", "Cobertura" ,"@!", 60)
TRcell():new(oSTITULO,"MODPAG"		,"TRBLIV", "Modal. de Pag." ,"@!", 30)
TRcell():new(oSTITULO,"ADLEI"		,"TRBLIV", "A/D da Lei" ,"@!", 30)
TRcell():new(oSTITULO,"TPCONTRATO"	,"TRBLIV", "Natureza" ,"@!", 30)
*/
// Campos para impressão
TRCell():new(oSTITULO,"NUM"		,"TRBLIV", STR0078, "@R 9999-9999-99999999-99999999-999", 27)//"Número Ope/LDP/Peg/Guia/Seq"
TRCell():new(oSTITULO,"CONTRATO","TRBLIV", STR0009,, 21)//"Contrato"
TRCell():new(oSTITULO,"MATRIC"	,"TRBLIV", STR0049,, 17)//"Matrícula"
TRCell():new(oSTITULO,"EMISSAO"	,"TRBLIV", STR0007, PesqPict("SE1","E1_EMISSAO"), 10)//"Emissao"
TRCell():new(oSTITULO,"VENCTO"	,"TRBLIV", STR0063, PesqPict("SE1","E1_VENCREA") , 10)//"Vct Cont"
TRCell():new(oSTITULO,"DTCONH"	,"TRBLIV", STR0050, PesqPict("SE5","E5_DATA"), 10) // "Dt Conh"
TRCell():new(oSTITULO,"NOMETIT"	,"TRBLIV", STR0018,, 35)//"Nome Titular"    
TRCell():new(oSTITULO,"CNPJTIT"	,"TRBLIV", STR0017,, 20) //"CPF Titular"
TRCell():new(oSTITULO,"NOMEBEN"	,"TRBLIV", STR0051,, 35)//"Beneficiário"    
TRCell():new(oSTITULO,"DTOCORR"	,"TRBLIV", STR0052, PesqPict("SE5","E5_DATA"), 10) //"Dt Ocorr"
TRCell():new(oSTITULO,"CNPJPR"	,"TRBLIV", STR0015+" "+STR0053,"@R 99.999.999/9999-99", 18)//"CNPJ/CPF Prest"
TRCell():new(oSTITULO,"NOMEPR"	,"TRBLIV", STR0064,, 34) // "Nome Prestador" 
TRCell():new(oSTITULO,"TIPDOC"	,"TRBLIV", STR0054, "@!", 04)//"Tp Doc"       
TRCell():new(oSTITULO,"DOCCTB"	,"TRBLIV", STR0055+" "+STR0065,"@R XXXXXX-XXX-XXXXXX-XXX", 21)//"Nr° Doc Contábil"
TRcell():new(oSTITULO,"DTCTB"	,"TRBLIV", STR0056, PesqPict("SE5","E5_DATA"), 10) // "Dt Contab"
TRCell():new(oSTITULO,"VLREVE"	,"TRBLIV", STR0019, "@E 9,999,999,999.99", 14)//"Valor"
TRCell():new(oSTITULO,"VLINPT"	,"TRBLIV", STR0057, "@E 9,999,999,999.99", 14)//"Vlr INSS Pat"
TRCell():new(oSTITULO,"VLTXPG"	,"TRBLIV", STR0058, "@E 9,999,999,999.99", 14)//"Vlr Tx Adm"
TRCell():new(oSTITULO,"VLRTPF"	,"TRBLIV", STR0076, "@E 9,999,999,999.99", 14)//"Vlr CoPart"
TRCell():new(oSTITULO,"TIPEVE"	,"TRBLIV", STR0060, "@!", 03)//"Tp Evento"       
TRcell():new(oSTITULO,"DTALT"	,"TRBLIV", STR0061, PesqPict("SE5","E5_DATA"), 10) // "Dt Alter"
TRCell():new(oSTITULO,"REGPRO"	,"TRBLIV", STR0055+STR0062,, 10) //"Nr° Reg Prod"
TRCell():new(oSTITULO,"DTGER"	,"TRBLIV", STR0083, PesqPict("SE1","E1_EMISSAO"), 10)//"Dt Ger"
TRCell():new(oSTITULO,"DTVENC"	,"TRBLIV", STR0008, PesqPict("SE1","E1_VENCREA") , 10)//"Vencto"
//Ocorrências
oOCORRENCIAS:= TRSection():New(oReport, "OCORRENCIA", {"TRB"},,.f.,.t.)
TRCell():new(oOCORRENCIAS,"DESC" ,"TRB"	,STR0040,,500)


// Geração em PDF com totalizações
If MV_PAR06 == 1

    //quebra/totalizadores da sessao tipo de contratacao
    oBTPCONTRATO := TRBreak():new(oSTPCONTRATO,oSTPCONTRATO:cell("TPCONTRATO"),"Valor Contrato:",.f.)   
    TRFunction():new(oSTITULO:cell("VLREVE"),  'VLR_TPC', "SUM", oBTPCONTRATO,, "@E 999,999,999.99",, .f., .f.)
    TRFunction():new(oSTITULO:cell("VLINPT"),  'VIP_TPC', "SUM", oBTPCONTRATO,, "@E 999,999,999.99",, .f., .f.)
    TRFunction():new(oSTITULO:cell("VLTXPG"),  'VTA_TPC', "SUM", oBTPCONTRATO,, "@E 999,999,999.99",, .f., .f.)
    TRFunction():new(oSTITULO:cell("VLRTPF"),  'VGL_TPC', "SUM", oBTPCONTRATO,, "@E 999,999,999.99",, .f., .f.)
    
    //quebra/totalizadores da sessao cobertura, preco e ad da lei
    oBSEGMDADL := TRBreak():new(oSSEGMPADL,oSSEGMPADL:cell("SEGMODADLEI"),"Sub-Total - (Cobertura, Modalidade de Pag. e Ante/Depois da Lei):",.f.)   
    TRFunction():new(oSTITULO:cell("VLREVE"), 'VLR_SMA', "SUM", oBSEGMDADL,, "@E 999,999,999.99",, .f., .f.)
    TRFunction():new(oSTITULO:cell("VLINPT"), 'VIP_SMA', "SUM", oBSEGMDADL,, "@E 999,999,999.99",, .f., .f.)
    TRFunction():new(oSTITULO:cell("VLTXPG"), 'VTA_SMA', "SUM", oBSEGMDADL,, "@E 999,999,999.99",, .f., .f.)
    TRFunction():new(oSTITULO:cell("VLRTPF"), 'VGL_SMA', "SUM", oBSEGMDADL,, "@E 999,999,999.99",, .f., .f.)

    //quebra/totalizadores da sessao dados mes/ano
    oBMESANO := TRBreak():new(oSMESANO,oSMESANO:cell("MESANO"), OemToAnsi("Total Mês/Ano:"),.f.)   
    TRFunction():new(oSTITULO:cell("VLREVE"), 'VLR_MESANO', "SUM", oBMESANO,, "@E 999,999,999.99",, .f., .f.)
    TRFunction():new(oSTITULO:cell("VLINPT"), 'VIP_MESANO', "SUM", oBMESANO,, "@E 999,999,999.99",, .f., .f.)
    TRFunction():new(oSTITULO:cell("VLTXPG"), 'VTA_MESANO', "SUM", oBMESANO,, "@E 999,999,999.99",, .f., .f.)
    TRFunction():new(oSTITULO:cell("VLRTPF"), 'VGL_MESANO', "SUM", oBMESANO,, "@E 999,999,999.99",, .f., .f.)
    
	//quebra/totalizadores geral
    oTGERAL := TRBreak():new(oSGERAL,oSGERAL:cell("GERAL"), OemToAnsi("Total Geral:"),.f.)   
	TRFunction():new(oSTITULO:cell("VLREVE"), 'VLR_GERAL', "SUM", oTGERAL,, "@E 999,999,999.99",, .f., .f.)
    TRFunction():new(oSTITULO:cell("VLINPT"), 'VIP_GERAL', "SUM", oTGERAL,, "@E 999,999,999.99",, .f., .f.)
    TRFunction():new(oSTITULO:cell("VLTXPG"), 'VTA_GERAL', "SUM", oTGERAL,, "@E 999,999,999.99",, .f., .f.)
    TRFunction():new(oSTITULO:cell("VLRTPF"), 'VGL_GERAL', "SUM", oTGERAL,, "@E 999,999,999.99",, .f., .f.)
    
EndIf

Return(oReport)



/*/{Protheus.doc} ReportPrint
Impressao

@author DEV
@since 05/03/2016
@version ALL
/*/
static function ReportPrint(oReport,OBGERAL,dDatDe,dDatAte,aTpForn,aModPag)
local lLivro 		:= .f.
local lLog   		:= .t.
local lFoundBI3		:= .f.
local nRecBA1		:= 0
local nTmp			:= 0
local nSeq     		:= 1
local nLog			:= 0
local cChave		:= ""
local cTipFat		:= ""
local cTmp 			:= ""	
local cMesAno		:= ""
local cSeMpADl		:= ""
local cModPag 		:= ""
local cADLei  		:= "" 
local cTipCon 		:= ""
Local cCodSeg		:= ""
local cDescSeg		:= ""
local cSusEp 		:= ""
local cNumCon		:= ""
local cNomEmp		:= ""
local cCpfCnpj		:= ""
local cCodUsu		:= ""
local dIniCon		:= stod("")
local dTerCon		:= stod("")
local dRegAns 		:= stod("")
local dDatCan       := stod("")
local aLog 	   		:= {}
local aStru			:= {}
local aFicha		:= {}
local aTmp			:= {}
local aRet			:= {}
local oSGERAL		:= IIf(MV_PAR06==1, oReport:section(1), oReport:section(3))
local oSMESANO 		:= IIf(MV_PAR06==1, oReport:section(2), oReport:section(4))
local oSSEGMPADL	:= IIf(MV_PAR06==1, oReport:section(3), oReport:section(5))
local oSTPCONTRATO	:= IIf(MV_PAR06==1, oReport:section(4), oReport:section(6))
local oSTITULO		:= IIf(MV_PAR06==1, oReport:section(5), oReport:section(1)) 
local oOCORRENCIAS	:= IIf(MV_PAR06==1, oReport:section(6), oReport:section(2))
Local cPlsCDIE		:= getNewPar("MV_PLSCDIE","1")

private cNroLvr     := "0001"
private cDesc1      := STR0001
private cSigaadv    := Upper(AllTrim(GetPvProfString( GetEnvServer(), "StartPath", "", GetADV97() )))
private nPagina     := 0

aRet := getTrbQuery(@lLivro,@lLog,dDatDe,dDatAte)
If aRet[1]
    return()
Else
	oTempTable := aRet[2]
EndIf

if lLivro
	if oReport:page() == 1
		oReport:setTitle(STR0024 + cNroLvr) //"LIVRO AUXILIAR NR. "
	endIf
endIf

oReport:onPageBreak({|| oReport:setTitle(STR0001),.T.} ) //"Registro de Contratos e Contraprestacoes Emitidas"

// Prepara Indices para utilização no loop e subfunções
BA0->(dbSetOrder(1))
BA1->(dbSetOrder(2))
BA3->(dbSetOrder(1))
BG9->(dbSetOrder(1))
BQB->(dbSetOrder(2))
BQC->(dbSetOrder(1))
BT5->(dbSetOrder(1))
SA1->(dbSetOrder(1))

//define regua
oReport:setMeter(TRBLIV->(lastRec()))	
dbSelectArea('TRBLIV')
TRBLIV->(dbGoTop())
If !TRBLIV->(EoF())

	If MV_PAR06 == 1
		//inicia sessao
		oSGERAL:init()	
	EndIf
	
	//Processa SE1-Contas a Receber
	while !oReport:cancel() .and. !TRBLIV->(eof())
		
		oReport:incMeter()

		if oReport:Cancel()
			Exit
		endIf
		
		// Valida registro, se retornar .T. descarta o registro
        If SetValidDat(@aLog,@cTipFat,cPlsCDIE)
            TRBLIV->(dbSkip())
            Loop
        EndIf
        
   		If cMesAno <> TRBLIV->(BD7_MESPAG+BD7_ANOPAG) .and. MV_PAR06 == 1 
			
			nSeq := 1
			
			If !empty(cMesAno)
				//reiniciar ar quebras por tipo de contrato, cobertura, modpag e ad lei
				cSeMpADl := ''
		 		cTipCon	 := ''
				oSTPCONTRATO:finish()
				oSSEGMPADL:finish()
				oSMESANO:finish()
			EndIf
			
			cMesAno := TRBLIV->(BD7_MESPAG+BD7_ANOPAG)

			//inicia sessao
			oSMESANO:init()	
			//alimenta celulas
			oSMESANO:cell("MESANO"):setValue(cMesAno)
			//imprime o conteudo das celulas na linha
			oSMESANO:printLine()
		endIf
	
		//Alimenta o numero do contrato...
		do case
			case cTipFat == "F"
				cNumCon := TRBLIV->BD7_OPEUSR + "." + TRBLIV->BD7_CODEMP + "." + TRBLIV->BD7_MATRIC + space(16) 
				cNomEmp := substr(BG9->BG9_DESCRI,1,40)
			case cTipFat == "J"
				cNumCon := TRBLIV->BD7_OPEUSR+ "." + TRBLIV->BD7_CODEMP + "." + TRBLIV->BD7_CONEMP + "." + TRBLIV->BD7_SUBCON
				cNomEmp := substr(BG9->BG9_DESCRI,1,40)
			otherWise
				cNumCon := TRBLIV->BD7_OPEUSR + "." + TRBLIV->BD7_CODEMP + "." + TRBLIV->BD7_CONEMP + space(10)
				cNomEmp := substr(BA0->BA0_NOMINT,1,40)
		endCase
		
		//Alimenta data de inicio e termino do contrato... posicionados na funçao SetValidDat
		If cTipFat $ "F#J"
			dIniCon := BA1->BA1_DATINC
			dTerCon := VerifBloq(TRBLIV->(BD7_OPEUSR + BD7_CODEMP + BD7_MATRIC),TRBLIV->BD7_TIPREG, dDatAte)
		Else
			dIniCon := BQB->BQB_DATINI
			dTerCon := BQB->BQB_DATFIN
		EndIf
			
		cSusEp	:= TRBLIV->BI3_SUSEP
		dRegAns	:= TRBLIV->BI3_DTAPPR
		cCodSeg := TRBLIV->BI3_CODSEG
		
		If BI6->(msSeek(xfilial('BI6')+cCodSeg))
			cDescSeg := allTrim(BI6->BI6_DESCRI)
		EndIf
			
		//1=Pre-Pagamento;2=Demais Modalidades;3=Pos-Estabelecido;4=Misto (Pre/Pos); 9=Nao Definida
		nPos := ascan(aModPag,{|x| x[2] == allTrim(TRBLIV->BI3_MODPAG)})
		If nPos > 0 
			cModPag := allTrim(aModPag[nPos,3])
		Else
			cModPag := ""
		EndIf	 
	
		//data aprovacao do produto pela ans
		cADLei := IIf( TRBLIV->BI3_DTAPPR <= ADLei, 'Antes da lei','Depois da lei' )

		If MV_PAR06 == 1
			If !empty(cTipCon) .and. cTipCon <> TRBLIV->BI3_TIPCON
				//reiniciar quebra tipo de contrato
				cTipCon := ''
				
				oSTPCONTRATO:finish()
			EndIf
			
			If !empty(cSeMpADl) .and. cSeMpADl <> cCodSeg+cModPag+cADLei
				
				if !empty(cTipCon)
					oSTPCONTRATO:finish()
				endIf
				//reiniciar quebra tipo de contrato
				cTipCon := ''
					
				oSSEGMPADL:finish()
			EndIf	
		
			//segregado por seguimento, modalidade de pagamento e Ad lei			
			If cSeMpADl <> cCodSeg+cModPag+cADLei
			
				cSeMpADl := cCodSeg+cModPag+cADLei
				
				//inicia sessao
				oSSEGMPADL:init()	
				
				//alimenta celulas
				oSSEGMPADL:cell("SEGMODADLEI"):setValue(cDescSeg + " | " + cModPag + " | " + cADLei)
				
				//imprime o conteudo das celulas na linha
				oSSEGMPADL:printLine()
			EndIf

			//Tipo de contrato - TPCONTRATO
			If cTipCon <> TRBLIV->BI3_TIPCON 
				
				cTipCon := TRBLIV->BI3_TIPCON 
	
				//inicia sessao
				oSTPCONTRATO:init()	
				
				//alimenta celulas
				oSTPCONTRATO:cell("TPCONTRATO"):setValue(BII->( posicione( "BII", 1 , xFilial("BII") + cTipCon, "BII_DESCRI") ))
				
				//imprime o conteudo das celulas na linha
				oSTPCONTRATO:printLine()
			EndIf
		EndIf

		//informacoes do titulo
		oSTITULO:init()	
		oSTITULO:cell("NUM"):setValue(TRBLIV->(BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_SEQUEN))
		oSTITULO:cell("CONTRATO"):setValue(TRBLIV->(BD7_CONEMP+BD7_VERCON+BD7_SUBCON+BD7_VERSUB))
		oSTITULO:cell("MATRIC"):setValue(TRBLIV->(BD7_OPEUSR+BD7_CODEMP+BD7_MATRIC+BD7_TIPREG+BA1_DIGITO))
        oSTITULO:cell("EMISSAO"):setValue(dIniCon)
		oSTITULO:cell("VENCTO"):setValue(TRBLIV->VENCTO)
//		oSTITULO:cell("TPCONTRATO"):setValue(TRBLIV->BI3_TIPCON)
//		oSTITULO:cell("SEGMENTACAO"):setValue(cCodSeg)
        oSTITULO:cell("DTCONH"):setValue(TRBLIV->BD7_DTDIGI)
		oSTITULO:cell("NOMETIT"):setValue(TRBLIV->NOMTIT)
		oSTITULO:cell("CNPJTIT"):setValue(TRBLIV->CPFTIT)
  		oSTITULO:cell("NOMEBEN"):setValue(TRBLIV->BA1_NOMUSR)
		oSTITULO:cell("DTOCORR"):setValue(TRBLIV->BD7_DATPRO)
		oSTITULO:cell("CNPJPR"):setValue(TRBLIV->BAU_CPFCGC)
		oSTITULO:cell("NOMEPR"):setValue(TRBLIV->BAU_NOME)
		oSTITULO:cell("TIPDOC"):setValue(TRBLIV->TIPDOC)
		oSTITULO:cell("DOCCTB"):setValue(TRBLIV->(CT2_LOTE+CT2_SBLOTE+CT2_DOC+CT2_LINHA))
		oSTITULO:cell("DTCTB"):setValue(TRBLIV->CT2_DATA)
		oSTITULO:cell("VLREVE"):setValue(TRBLIV->BD7TVLRAPR)
		oSTITULO:cell("VLINPT"):setValue(TRBLIV->BD7TVLINPT)
		oSTITULO:cell("VLTXPG"):setValue(TRBLIV->BD7TVLTXPG)
		oSTITULO:cell("VLRTPF"):setValue(TRBLIV->BD7TVLRTPF)
		oSTITULO:cell("DTGER"):setValue(TRBLIV->BD7_DTPAGT)
		oSTITULO:cell("DTVENC"):setValue(TRBLIV->DTVENC)
		oSTITULO:cell("TIPEVE"):setValue(TRBLIV->TPEVCT)
		oSTITULO:cell("DTALT"):setValue(Ctod(''))
		oSTITULO:cell("REGPRO"):setValue(TRBLIV->BI3_SUSEP)
	
		oSTITULO:printLine()
		oSTITULO:finish()
		TRBLIV->(dbSkip())		
		nSeq ++
		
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
TRBLIV->(dbCloseArea())

//---------------------------------
//Exclui a tabela temporária 
//---------------------------------
oTempTable:Delete() 
Return


/*/{Protheus.doc} setValidDat
Valida registro

@author DEV
@since 05/03/2016
@version ALL
/*/
static function setValidDat(aLog,cTipFat,cPlsCDIE)
local lRet := .f.
local cMsg := ''

//Posiciona BG9...
If !BG9->(dbSeek(xFilial("BG9")+TRBLIV->(BD7_OPEUSR+BD7_CODEMP)))
	cMsg := "Grupo Empresa (BG9) nao cadastrado."
	cMsg += "Usuario: " + TRBLIV->(BD7_OPEUSR+BD7_CODEMP+BD7_MATRIC+BD7_TIPREG)
	aadd(aLog,cMsg)
    Return(.t.)
Else
    If BG9->BG9_TIPO == "1" //PF
        cTipFat := "F"     
    Else
        If !BT5->(dbSeek(xFilial("BT5")+TRBLIV->(BD7_OPEUSR+BD7_CODEMP+BD7_CONEMP+BD7_VERCON)))
			cMsg := "Contrato (BT5) nao cadastrado."
			cMsg += "Usuario: " + TRBLIV->(BD7_OPEUSR+BD7_CODEMP+BD7_MATRIC+BD7_TIPREG)
			aadd(aLog,cMsg)
		    Return(.t.)
        Else
            If BT5->BT5_TIPOIN == cPlsCDIE
                cTipFat := "E" // Eventual
            ElseIf BT5->BT5_TIPOIN == '02'
                cTipFat := "R" // Repasse
            ElseIf BT5->BT5_TIPOIN == '03'
                cTipFat := "RC" // Reciprocidade
            Else
                cTipFat := "J" // PJ
            EndIf
        EndIf    
    EndIf
EndIf    

Return(lRet)

/*/{Protheus.doc} getTrbQuery
Executa query 

@author DEV
@since 05/03/2016
@version ALL
/*/
static function getTrbQuery(lLivro,lLog,dDatDe,dDatAte)
local lRet      := .f.
local cMovBco   := ''
local nX        := 0
local cAliasSE1 := retSqlName("SE1")
local cAliasBM1 := retSqlName("BM1")
local cAliasBA3 := retSqlName("BA3")
local cAliasBA1 := retSqlName("BA1")
local cAliasBI3 := retSqlName("BI3")
local cAliasSE5 := retSqlName("SE5")
local cAliasBMN := retSqlName("BMN")
local aMotBx    := {}
Local aFields := {}
Local oTempTable
Local nI		:= 0
Local cAlias 	:= "TRBLIV"
Local cQuery
LOCAL nQryfile := 0
Local aPadProd	:= {}
Local aBauVenc	:= {}
Local nPos	:= 0
if empty(MV_PAR01) .OR. Empty(MV_PAR02) .or. dDatDe > Date() .or. dDatAte > Date() 
    msgAlert(STR0042,STR0046) //"O período deve ser determinado."//"Atenção"
    Return({.T.})
endIf

if !lRet .and. empty(MV_PAR03)
    msgAlert(STR0043,STR0046) //"Operadora deve ser informada."//"Atenção"
    Return({.T.})
endIf

if !lRet .and. empty(MV_PAR04+MV_PAR05)
    msgAlert(STR0044,STR0046) //"Parametros de Empresa devem ser informados."//"Atenção"
    Return({.T.})
endIf

//--------------------------
//Monta os campos da tabela
//--------------------------
aadd(aFields,{"BD7_CODOPE","C",04,0})
aadd(aFields,{"BD7_CODLDP","C",04,0})
aadd(aFields,{"BD7_CODPEG","C",08,0})
aadd(aFields,{"BD7_NUMERO","C",08,0})
aadd(aFields,{"BD7_SEQUEN","C",03,0})
aadd(aFields,{"BD7_CONEMP","C",12,0})
aadd(aFields,{"BD7_VERCON","C",03,0})
aadd(aFields,{"BD7_SUBCON","C",08,0})
aadd(aFields,{"BD7_VERSUB","C",03,0})
aadd(aFields,{"BD7_OPEUSR","C",04,0})
aadd(aFields,{"BD7_CODEMP","C",04,0})
aadd(aFields,{"BD7_MATRIC","C",06,0})
aadd(aFields,{"BD7_TIPREG","C",02,0})
aadd(aFields,{"BD7_DTDIGI","D",08,0})
aadd(aFields,{"BD7_DATPRO","D",08,0})
aadd(aFields,{"BD7_TIPGUI","C",02,0})
// Regra para quando existir o campo 
If !BD7->(FieldPos('BD7_TPEVCT'))>0
	aadd(aFields,{"BD7_CODPAD","C",02,0})
	aadd(aFields,{"BD7_CODPRO","C",16,0})
EndIf
aadd(aFields,{"TPEVCT","C",03,0})
aadd(aFields,{"BD7_MESPAG","C",02,0})
aadd(aFields,{"BD7_ANOPAG","C",04,0})
aadd(aFields,{"BD7_ORIMOV","C",01,0})
aadd(aFields,{"BD7_DTPAGT","D",08,0})
aadd(aFields,{"BD6_CODRDA","C",06,0})
aadd(aFields,{"BAU_CPFCGC","C",14,0})
aadd(aFields,{"BAU_NOME","C",40,0})
aadd(aFields,{"BAU_TIPPRE","C",03,0})
aadd(aFields,{"BA3_DATBAS","D",08,0})
aadd(aFields,{"BI3_CODIGO","C",04,0})
aadd(aFields,{"BI3_VERSAO","C",03,0})
aadd(aFields,{"BI3_CODSEG","C",03,0})
aadd(aFields,{"BI3_MODPAG","C",03,0})
aadd(aFields,{"BI3_DTAPPR","D",08,0})
aadd(aFields,{"BI3_TIPCON","C",03,0})
aadd(aFields,{"BI3_SUSEP","C",12,0})
aadd(aFields,{"BI3_TPFORN","C",01,0})
aadd(aFields,{"BR8_ODONTO","C",01,0})
aadd(aFields,{"NOMTIT","C",40,0})
aadd(aFields,{"CPFTIT","C",40,0})
aadd(aFields,{"BA1_NOMUSR","C",40,0})
aadd(aFields,{"BA1_LOCSIB","C",01,0})
aadd(aFields,{"BA1_DIGITO","C",01,0})
aadd(aFields,{"CV3_RECDES","C",17,0})
aadd(aFields,{"CT2_LOTE","C",06,0})
aadd(aFields,{"CT2_SBLOTE","C",03,0})
aadd(aFields,{"CT2_DOC","C",06,0})
aadd(aFields,{"CT2_LINHA","C",03,0})
aadd(aFields,{"BD7_LA","C",1,0}) 
aadd(aFields,{"BD7_LAPRO","C",1,0}) 
aadd(aFields,{"BD7_FASE","C",1,0}) 
aadd(aFields,{"CT2_DATA","D",8,0})
aadd(aFields,{"BD7TVLRMAN","N",16,2})
aadd(aFields,{"BD7TVLRAPR","N",16,2})
aadd(aFields,{"BD7TVLRPAG","N",16,2})
aadd(aFields,{"BD7TVLRTPF","N",16,2})
aadd(aFields,{"BD7TVLINPT","N",16,2})
aadd(aFields,{"BD7TVLTXPG","N",16,2})
aadd(aFields,{"BD7TVLRGTX","N",16,2})
aadd(aFields,{"BD7TGLINPT","N",16,2})
aadd(aFields,{"BCI_DTDIGI","D",8,0})
aadd(aFields,{"VENCTO","D",08,0})
aadd(aFields,{"TIPDOC","C",04,0})
aadd(aFields,{"BD5_TIPATE","C",02,0})
aadd(aFields,{"DTVENC","D",08,0})

//-------------------
//Criação do objeto
//-------------------
oTempTable := FWTemporaryTable():New( cAlias, aFields )
// oTemptable:SetFields( aFields )
oTempTable:AddIndex("indice1", {"TIPDOC","BD7_DTDIGI","BI3_CODSEG","BI3_MODPAG","BI3_DTAPPR","BI3_TIPCON","BD6_CODRDA","BD7_CODOPE", "BD7_CODLDP", "BD7_CODPEG", "TPEVCT" } )
//oTempTable:AddIndex("indice2", {"CONTR", "ALIAS"} )
//------------------
//Criação da tabela
//------------------
oTempTable:Create()

// Query principal na Composição dos Itens da Guia
cQuery	:= "SELECT BD7_CODOPE,BD7_CODLDP,BD7_CODPEG,BD7_NUMERO,BD7_SEQUEN,BD7_CONEMP,BD7_VERCON,BD7_SUBCON,"
cQuery	+= "BD7_VERSUB,BD7_OPEUSR,BD7_CODEMP,BD7_MATRIC,BD7_TIPREG,BD7_DTDIGI,BD7_DATPRO,BD7_TIPGUI,"
// Regra para quando existir o campo 
If BD7->(FieldPos('BD7_TPEVCT'))>0
	cQuery	+= "BD7_TPEVCT AS TPEVCT, "
Else
	cQuery	+= "BD7_CODPAD,BD7_CODPRO,'   ' AS TPEVCT, "
EndIf
cQuery	+= "BD7_MESPAG,BD7_ANOPAG,BD7_ORIMOV,BD7_DTPAGT,BD6.BD6_CODRDA,BAU.BAU_CPFCGC,BAU.BAU_NOME,BAU.BAU_TIPPRE,BA3.BA3_DATBAS," 
cQuery	+= "BI3.BI3_CODIGO,BI3.BI3_VERSAO,BI3.BI3_CODSEG,BI3.BI3_MODPAG,BI3.BI3_DTAPPR,BI3.BI3_TIPCON,BI3.BI3_SUSEP," 
cQuery	+= "BI3.BI3_TPFORN,BR8.BR8_ODONTO," 
cQuery	+= "TIT.BA1_NOMUSR NOMTIT, TIT.BA1_CPFUSR CPFTIT," 
cQuery	+= "BA1.BA1_NOMUSR, BA1.BA1_LOCSIB,BA1.BA1_DIGITO," 
cQuery	+= "CV3.CV3_RECDES," 
cQuery	+= "CT2.CT2_LOTE,CT2.CT2_SBLOTE,CT2.CT2_DOC,CT2.CT2_LINHA,"
cQuery	+= "BD7_LA,BD7_LAPRO,BD7_FASE,CT2.CT2_DATA,"
cQuery	+= "SUM(BD7_VLRMAN) AS BD7TVLRMAN, SUM(BD7_VLRAPR) AS BD7TVLRAPR, "
cQuery	+= "SUM(BD7_VLRPAG) AS BD7TVLRPAG, SUM(BD7_VLRTPF) AS BD7TVLRTPF, "
If BD7->(FieldPos('BD7_VLINPT'))>0 .and. BD7->(FieldPos('BD7_VLTXPG'))>0 .and. BD7->(FieldPos('BD7_VLRGTX'))>0 ;
	.and. BD7->(FieldPos('BD7_GLINPT'))>0 
	cQuery	+= "SUM(BD7_VLINPT) AS BD7TVLINPT, SUM(BD7_VLTXPG) AS BD7TVLTXPG,"
	cQuery	+= "SUM(BD7_VLRGTX) AS BD7TVLRGTX, SUM(BD7_GLINPT) AS BD7TGLINPT,"
Else
	cQuery	+= "0 AS BD7TVLINPT,0 AS BD7TVLTXPG,0 AS BD7TVLRGTX,0 AS BD7TGLINPT,"
EndIf
cQuery	+= "BCI.BCI_DTDIGI,"
cQuery	+= "'        ' AS VENCTO, '    ' AS TIPDOC, BD5.BD5_TIPATE, "
cQuery	+= "'        ' AS DTVENC "
cQuery	+= "FROM "+RetSqlName("BD7")+" BD7 "
// Itens da Guia
cQuery	+= "INNER JOIN "+RetSqlName("BD6")+" BD6 "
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
// Cabeçalho da Guia de Atendimento
cQuery	+= "LEFT JOIN "+RetSqlName("BD5")+" BD5 "
cQuery	+= "ON BD5_FILIAL='"+xFilial('BD5')+"' "
cQuery	+= "AND BD5_CODOPE=BD7.BD7_CODOPE "
cQuery	+= "AND BD5_CODLDP=BD7.BD7_CODLDP "
cQuery	+= "AND BD5_CODPEG=BD7.BD7_CODPEG "
cQuery	+= "AND BD5_NUMERO=BD7.BD7_NUMERO "
cQuery	+= "AND BD5_MESPAG = BD7.BD7_MESPAG "
cQuery	+= "AND BD5_ANOPAG = BD7.BD7_ANOPAG "
cQuery	+= "AND BD5.D_E_L_E_T_ = '' "
// PEG´s
cQuery	+= "INNER JOIN "+RetSqlName("BCI")+" BCI "
cQuery	+= "ON BCI_FILIAL='"+xFilial('BCI')+"' "
cQuery	+= "AND BCI_OPERDA=BD6.BD6_OPERDA "
cQuery	+= "AND BCI_CODRDA=BD6.BD6_CODRDA "
cQuery	+= "AND BCI_CODOPE=BD6.BD6_CODOPE "
cQuery	+= "AND BCI_CODLDP=BD6.BD6_CODLDP "
cQuery	+= "AND BCI_CODPEG=BD6.BD6_CODPEG "
cQuery	+= "AND BCI_MES = BD7.BD7_MESPAG "
cQuery	+= "AND BCI_ANO = BD7.BD7_ANOPAG "
cQuery	+= "AND BCI_TIPGUI = BD7.BD7_TIPGUI "
cQuery	+= "AND BCI.D_E_L_E_T_='' "
// Família
cQuery	+= "LEFT JOIN "+RetSqlName("BA3")+" BA3 "
cQuery	+= "ON BA3_FILIAL='"+xFilial('BA3')+"' "
cQuery	+= "AND BA3_CODINT=BD7.BD7_OPEUSR "
cQuery	+= "AND BA3_CODEMP=BD7.BD7_CODEMP "
cQuery	+= "AND BA3_MATRIC=BD7.BD7_MATRIC "
cQuery	+= "AND BA3.D_E_L_E_T_='' "
// Usuário
cQuery	+= "LEFT JOIN "+RetSqlName("BA1")+" BA1 "
cQuery	+= "ON BA1_FILIAL='"+xFilial('BA1')+"' "
cQuery	+= "AND BA1_CODINT=BD7.BD7_OPEUSR "
cQuery	+= "AND BA1_CODEMP=BD7.BD7_CODEMP "
cQuery	+= "AND BA1_MATRIC=BD7.BD7_MATRIC "
cQuery	+= "AND BA1_TIPREG=BD7.BD7_TIPREG "
cQuery	+= "AND BA1.D_E_L_E_T_='' "
// Usuário Titular
cQuery	+= "LEFT JOIN "+RetSqlName("BA1")+" TIT "
cQuery	+= "ON TIT.BA1_FILIAL='"+xFilial("BA1")+"' "
cQuery	+= "AND TIT.BA1_CODINT=BD7.BD7_OPEUSR "
cQuery	+= "AND TIT.BA1_CODEMP=BD7.BD7_CODEMP "
cQuery	+= "AND TIT.BA1_MATRIC=BD7.BD7_MATRIC "
cQuery	+= "AND TIT.BA1_TIPREG='"+GetNewPar("MV_PLTRTIT",'00')+"' "	//Codigo do Grau de Parentesco do Titular.
cQuery	+= "AND TIT.D_E_L_E_T_='' "
// Rede de Atendimento
cQuery	+= "LEFT JOIN "+RetSqlName("BAU")+" BAU "
cQuery	+= "ON BAU_FILIAL='"+xFilial("BAU")+"' "
cQuery	+= "AND BAU_CODIGO=BD6.BD6_CODRDA "
cQuery	+= "AND BAU.D_E_L_E_T_='' "

// Produto Saúde
cQuery	+= "LEFT JOIN "+RetSqlName("BI3")+" BI3 "
cQuery	+= "ON BI3_FILIAL='"+xFilial("BI3")+"' "
cQuery	+= "AND BI3_CODINT=BD7.BD7_CODOPE "
If Upper(TcGetDb()) $ "ORACLE,POSTGRES,DB2,INFORMIX"		
	cQuery	+= "AND ( BI3_CODIGO = DECODE(BA1.BA1_CODPLA, '    ', BA3.BA3_CODPLA, BA1.BA1_CODPLA) "
	cQuery	+= "AND BI3_VERSAO = DECODE(BA1.BA1_VERSAO, '   ', BA3.BA3_VERSAO, BA1.BA1_VERSAO) ) "
Else
	cQuery	+= "AND BI3_CODIGO = ("
	cQuery	+= "CASE WHEN BA1.BA1_CODPLA = '' THEN BA3.BA3_CODPLA "
	cQuery	+= "ELSE BA1.BA1_CODPLA END) "
	cQuery	+= "AND BI3_VERSAO = ("
	cQuery	+= "CASE WHEN BA1.BA1_VERSAO = '' THEN BA3.BA3_VERSAO "
	cQuery	+= "ELSE BA1.BA1_VERSAO END) "
EndIf
cQuery	+= "AND BI3.D_E_L_E_T_='' "

// Tabela Padrão 
cQuery	+= "LEFT JOIN "+RetSqlName("BR8")+" BR8 "
cQuery	+= "ON BR8_FILIAL='"+xFilial("BR8")+"' "
cQuery	+= "AND BR8_CODPAD=BD7.BD7_CODPAD "
cQuery	+= "AND BR8_CODPSA=BD7.BD7_CODPRO "
cQuery	+= "AND BR8.D_E_L_E_T_='' "
// Rastreamento Contábil
cQuery	+= "LEFT JOIN "+RetSqlName("CV3")+" CV3 "
cQuery	+= "ON CV3_FILIAL='"+xFilial("CV3")+"' "
cQuery	+= "AND CV3_TABORI='BD7' "

If Upper(TcGetDb()) $ "ORACLE,POSTGRES,DB2,INFORMIX"		
	cQuery	+= "AND NVL(CAST(CV3_RECORI as int),0) = BD7.R_E_C_N_O_  "
Else
	cQuery	+= "AND CONVERT(Int,CV3_RECORI) = BD7.R_E_C_N_O_ "
EndIf
cQuery	+= "AND CV3.D_E_L_E_T_='' "
// Lançamentos Contábeis
cQuery	+= "LEFT JOIN "+RetSqlName("CT2")+" CT2 "
cQuery	+= "ON CT2_FILIAL='"+xFilial("CT2")+"' "

If Upper(TcGetDb()) $ "ORACLE,POSTGRES,DB2,INFORMIX"		
	cQuery	+= "AND NVL(CAST(CV3_RECDES as int),0)= CT2.R_E_C_N_O_ "
Else
	cQuery	+= "AND CONVERT(Int,CV3_RECDES) = CT2.R_E_C_N_O_ "
EndIf

cQuery	+= "AND CT2.D_E_L_E_T_='' "

cQuery	+= "WHERE BD7_FILIAL='"+xFilial("BD7")+"' "
cQuery	+= "AND BD7_CODOPE='"+MV_PAR03+"' "
cQuery	+= "AND BD7_CODEMP>='"+MV_PAR04+"' "
cQuery	+= "AND BD7_CODEMP<='"+MV_PAR05+"' "
cQuery	+= "AND BD7_DTDIGI>='"+DtoS(dDatDe)+"' "
cQuery	+= "AND BD7_DTDIGI<='"+DtoS(dDatAte)+"' "
cQuery	+= "AND BD7.D_E_L_E_T_=' ' "

cQuery	+= "GROUP BY BD7_CODOPE,BD7_CODLDP,BD7_CODPEG,BD7_NUMERO,BD7_SEQUEN,BD7_CONEMP,BD7_VERCON,BD7_SUBCON,"
cQuery	+= "BD7_VERSUB,BD7_OPEUSR,BD7_CODEMP,BD7_MATRIC,BD7_TIPREG,BD7_DTDIGI,BD7_DATPRO,BD7_TIPGUI,"
// Regra para quando existir o campo 
If BD7->(FieldPos('BD7_TPEVCT'))>0
	cQuery	+= "BD7_TPEVCT, "
Else
	cQuery	+= "BD7_CODPAD,BD7_CODPRO,"
EndIf
cQuery	+= "BD7_MESPAG,BD7_ANOPAG,BD7_ORIMOV,BD7_DTPAGT,BD6.BD6_CODRDA,BAU.BAU_CPFCGC,BAU.BAU_NOME,BAU.BAU_TIPPRE,BA3.BA3_DATBAS," 
cQuery	+= "BI3.BI3_CODIGO,BI3.BI3_VERSAO,BI3.BI3_CODSEG,BI3.BI3_MODPAG,BI3.BI3_DTAPPR,BI3.BI3_TIPCON,BI3.BI3_SUSEP," 
cQuery	+= "BI3.BI3_TPFORN,BR8.BR8_ODONTO," 
cQuery	+= "TIT.BA1_NOMUSR, TIT.BA1_CPFUSR," 
cQuery	+= "BA1.BA1_NOMUSR, BA1.BA1_LOCSIB,BA1.BA1_DIGITO," 
cQuery	+= "CV3.CV3_RECDES," 
cQuery	+= "CT2.CT2_LOTE,CT2.CT2_SBLOTE,CT2.CT2_DOC,CT2.CT2_LINHA,"
cQuery	+= "BD7_LA,BD7_LAPRO,BD7_FASE,CT2.CT2_DATA,"
cQuery	+= "BCI.BCI_DTDIGI,"
cQuery	+= "BD5.BD5_TIPATE "

cQuery	+= "ORDER BY BCI_DTDIGI,BI3_CODSEG,BI3_MODPAG,BI3_DTAPPR,BI3_TIPCON,TIPDOC,BD6_CODRDA,BD7_CODOPE,"
cQuery	+= "BD7_CODLDP,BD7_CODPEG,BD7_NUMERO,BD7_SEQUEN,TPEVCT "

cQuery	:= ChangeQuery(cQuery)
//--------------------------------------------------------------------------
// Caso o INSERT SELECT preencha todos os campos, este será um método facilitador
// Caso contrário deverá ser chamado o InsertIntoSelect():
// oTempTable:InsertIntoSelect( {"DESCR", "CONTR" } , RetSqlName("CT0") , { "CT0_DESC", "CT0_CONTR" } )
//--------------------------------------------------------------------------
//oTempTable:InsertSelect( RetSqlName("CT0") , { "CT0_DESC", "CT0_CONTR", "CT0_ALIAS" } )

//------------------------------------
//Executa query para leitura da tabela
//------------------------------------
// msgalert("Consultando os registros das tabelas " )

//cQuery := "select * from "+ oTempTable:GetRealName()
MPSysOpenQuery( cQuery, 'QRYTMP' )
TCSetField("QRYTMP","BD7_DTDIGI","D",08,0)
TCSetField("QRYTMP","BD7_DATPRO","D",08,0)
TCSetField("QRYTMP","BA3_DATBAS","D",08,0)
TCSetField("QRYTMP","BI3_DTAPPR","D",08,0)
TCSetField("QRYTMP","CT2_DATA","D",8,0)
TCSetField("QRYTMP","BD7TVLRMAN","N",16,2)
TCSetField("QRYTMP","BD7TVLRAPR","N",16,2)
TCSetField("QRYTMP","BD7TVLRPAG","N",16,2)
TCSetField("QRYTMP","BD7TVLRTPF","N",16,2)
TCSetField("QRYTMP","BD7TVLINPT","N",16,2)
TCSetField("QRYTMP","BD7TVLTXPG","N",16,2)
TCSetField("QRYTMP","BD7TVLRGTX","N",16,2)
TCSetField("QRYTMP","BD7TGLINPT","N",16,2)
TCSetField("QRYTMP","BCI_DTDIGI","D",8,0)
TCSetField("QRYTMP","BD7_DTPAGT","D",8,0)
TCSetField("QRYTMP","DTVENC","D",08,0)
TCSetField("QRYTMP","VENCTO","D",08,0)

// Prepara indices para loop
BD6->(dbSetOrder(1))
BD7->(dbSetOrder(2))
BAU->(dbSetOrder(1))

dbSelectArea("QRYTMP")
dbGoTop()
//msgalert("Classificando os registros das tabelas " )

cTipEve	:= ''
cChvGui	:= ''
cPadPro	:= ''
cTipDoc	:= ''
dVencto	:= CtoD('')
While !QRYTMP->(EOF())
	
	// Não considera procedimentos odontológicos se não for o plano odontológico (se for opcional do produto)
	If QRYTMP->BR8_ODONTO == '1' .and. !QRYTMP->BI3_TPFORN == '2'
		QRYTMP->(dbSkip())
		Loop
	EndIf

	// Se estiver na mesma guia e for internação ou estiver na mesma tabela e procedimento
	// não refaz o calculo do tipo de serviço, vencimento e tipo de documento
	// Caso contrário irá fazer.
	If !cChvGui == QRYTMP->(BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_SEQUEN) .or.;
		cTipEve <> '06' .and. cPadPro <> QRYTMP->(BD7_CODPAD+BD7_CODPRO) 

		// Se manteve a mesma guia não preciso recalcular estes campos
		If !cChvGui == QRYTMP->(BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_SEQUEN)
			// TIPO DE DOCUMENTO
			// Reembolso - Tipo de Guia = 04
			If QRYTMP->BD7_TIPGUI == '04'	
				cTipDoc	:= 'REM'
			// Fatura 
			// - guia diferente de reembolso
			// - prestador diferente de reciprocidade
			// - tipo de atendimento diferente de saude ocupacional
			ElseIf QRYTMP->BAU_TIPPRE <> 'REP' .AND. QRYTMP->BD5_TIPATE < '14'
				cTipDoc	:= 'FAT'
			// Reciprocidade
			// - Tipo de Prestador = Rep
			// - não especificado os tipos de atendimentos
			ElseIf QRYTMP->BAU_TIPPRE == 'REP'			 
				cTipDoc	:= 'RECT'

			// Exceções não serão listadas
			Else
				QRYTMP->(dbSkip())
				Loop			
			EndIf

			// DATA DE VENCIMENTO PARA O USUÁRIO
			aRetBlq	:= PLSIBBLQ(DtoS(dDatAte),DtoS(dDatAte),,QRYTMP->(BD7_OPEUSR+BD7_CODEMP+BD7_MATRIC),QRYTMP->BD7_TIPREG,QRYTMP->BA1_LOCSIB,'')
			If Len(aRetBlq) > 0 .and. ValType("aRetBlq[Len(aRetBlq)]")=='L'
				dVencto	:= IIf(aRetBlq[Len(aRetBlq),7], IIf(aRetBlq[Len(aRetBlq)]=='0', aRetBlq[Len(aRetBlq),3], aRetBlq[Len(aRetBlq),4] ), CtoD('') )
			Else
				dVencto	:= CtoD('')
			EndIf 			

			cChvGui := QRYTMP->(BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_SEQUEN)
			 
		EndIf 

		// TIPO DE EVENTO
		If !Empty(QRYTMP->TPEVCT)
			cTipEve	:= QRYTMP->TPEVCT 			
		Else
			If cPadPro <> QRYTMP->(BD7_CODPAD+BD7_CODPRO)
				cPadPro	:= QRYTMP->(BD7_CODPAD+BD7_CODPRO)
				nPos := ascan(aPadProd,{|x| x[1] == cPadPro })
				If nPos == 0 
					BD6->(dbSeek(xFilial('BD6')+QRYTMP->(BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_SEQUEN+BD7_CODPAD+BD7_CODPRO)))
					BD7->(dbSeek(xFilial('BD7')+QRYTMP->(BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_CODPAD+BD7_CODPRO)))
					cTipEve := PlTpServ('',QRYTMP->BD7_CODPAD,QRYTMP->BD7_CODPRO,'','BD5')
					aAdd( aPadProd, { cPadPro, cTipEve } )
				Else
					cTipEve	:= aPadProd[nPos,2]
				EndIf
			EndIf
		EndIf
	EndIf

	RecLock('TRBLIV',.T.)
	For nI := 1 to fCount()
        TRBLIV->(FieldPut( nI, QRYTMP->(FieldGet(nI)) ) )
	Next
	TRBLIV->TPEVCT	:= cTipEve
	TRBLIV->VENCTO	:= dVencto 
	TRBLIV->TIPDOC	:= cTipDoc

	If Empty(TRBLIV->DTVENC)
		nPos := ascan(aBauVenc,{|x| x[1] == TRBLIV->BD6_CODRDA })
		If nPos == 0 
			BAU->(dbSeek(TRBLIV->BD6_CODRDA))
			TRBLIV->DTVENC := PlsChknCal(TRBLIV->BD7_MESPAG)
			aAdd( aBauVenc, { TRBLIV->BD6_CODRDA, TRBLIV->DTVENC } )
		Else
			TRBLIV->DTVENC := aBauVenc[nPos,2]
		EndIf
	EndIf 

	TRBLIV->(msUnlock())
	QRYTMP->(dbSkip())
EndDo

//msgalert("Classificacao concluida" )

// Limpa os arrays
aSize(aBauVenc,1)
aDel(aBauVenc,1)

aSize(aPadProd,1)
aDel(aPadProd,1)

// Fecha o temporario
QRYTMP->(dbCloseArea())

Return({ .F., oTempTable })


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

aadd(aStru,{"TipReg" ,"C",003,0})
aadd(aStru,{"DESC" ,"C",500,0})

cTrb := criaTrab(aStru,.T.)
dbUseArea(.t.,__LocalDriver,cTrb,"TRB")

for nTmp := 1 to len(aLog)
	recLock("TRB",.t.)
		TRB->DESC := aLog[nTmp]
	TRB->(MsUnlock())
next

oOcorrencias:setMeter(("TRB")->(lastRec()))
oOcorrencias:pageBreak(.t.)

dbSelectArea("TRB")
TRB->(dbGoTop())
while ! TRB->(eof())
	oOcorrencias:init()
	oOcorrencias:cell("DESC"):setValue(TRB->DESC)
	oOcorrencias:printLine()
	oOcorrencias:finish()
	TRB->(dbSkip())
endDo

TRB->(dbCloseArea())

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
			if BG3->(dbSeek(xFilial("BG3")+BCAQRY->BCA_MOTBLO))
				if ! empty(BG3->BG3_BLQANS)
					lBlqAns := .T.
				endIf
			endIf
		case BCAQRY->BCA_NIVBLQ == 'F' //Nivel de Familia
			if BG1->(dbSeek(xFilial("BG1")+BCAQRY->BCA_MOTBLO))
				if ! empty(BG1->BG1_BLQANS)
					lBlqAns := .T.
				endIf
			endIf
		case BCAQRY->BCA_NIVBLQ == 'S' //Nivel de Sub-Contrato
			if BQU->(dbSeek(xFilial("BQU")+BCAQRY->BCA_MOTBLO))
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
