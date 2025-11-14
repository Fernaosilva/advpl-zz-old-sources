#INCLUDE "PLSR461.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "FILEIO.CH"
STATIC ADLei := CtoD('31/12/1999')

/*/{Protheus.doc} PLSR464
Registro de Contraprestações Canceladas - Operadora

@author DEV
@since 07/12/2016
@version ALL
Remodelado para atendimento a RN 390 - RC
/*/
Function PLSR464()
local oReport := nil
local cPerg	  := "PLR464"

Pergunte(cPerg,.t.)

If findFunction("TRepInUse") .And. TRepInUse()
	oReport := reportDef(cPerg)
	oReport:printDialog()
	freeObj(oReport)
Else
	msgAlert(STR0001)
EndIf

Return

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
local oBGERAL		:= nil
local dDatDe        := CtoD('01/'+StrZero(Val(MV_PAR01),2)+'/'+StrZero(Val(MV_PAR02),4))
local dDatAte       := LastDay(dDatDe)
local aTpForn       := retSx3Box(X3CBox(Posicione('SX3' , 2 ,"BI3_TPFORN",'X3_CBOX')    ),,,1)
local aModPag       := retSx3Box(X3CBox(Posicione('SX3' , 2 ,"BI3_MODPAG",'X3_CBOX')    ),,,1)
Local cTipRel		:= IIF(MV_PAR07==1, STR0040, STR0041 )

//objeto report
oReport := TReport():new("PLSR464",STR0002+" "+STR0045+" "+cTipRel,nil,{|oReport| ReportPrint(oReport,oBGERAL,dDatDe,dDatAte,aTpForn,aModPag)},STR0003+" "+STR0045+" "+cTipRel) //"Registro de Contraprestações Canceladas"
oReport:setTotalInLine(.f.)
oReport:setLandscape()

// Geração de listagem em PDF com totalizações
if MV_PAR06 == 1
    //celulas da sessao GERAL
    oSGERAL := TRSection():new(oReport, "GERAL", {"SE5"},,.f.,.t.)
    oSGERAL:setPageBreak(.t.)
    TRcell():new(oSGERAL,"GERAL", "TRBLIV", STR0004+":","@E 9,999,999,999.99", 16)//"Total Geral"
    
    //celulas da sessao MES/ANO
    oSMESANO := TRSection():new(oReport, "MESANO", {"SE5"},,.f.,.t.)
    TRcell():new(oSMESANO,"MESANO", "TRBLIV", STR0005+":","@R 99/9999", 07)//"Mês/Ano"
    
    //celulas da sessao SEGMODADLEI
    oSSEGMPADL := TRSection():new(oReport, "SEGMODADLEI", {"SE5"},,.f.,.t.)
    TRcell():new(oSSEGMPADL,"SEGMODADLEI","TRBLIV", STR0006+":","@!", 300)//"Cobertura, Modalidade de Pag. e Ante/Depois da Lei" 
    
    //celulas da sessao TPCONTRATO
    oSTPCONTRATO := TRSection():new(oReport, "TPCONTRATO", {"SE5"},,.f.,.t.)
    TRcell():new(oSTPCONTRATO,"TPCONTRATO","TRBLIV", STR0007+":","@!", 100)//"Natureza"
  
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
TRcell():new(oSTITULO,"MODPAG"		,"TRBLIV", "Modal. de Pag." ,"@!", 30)
TRcell():new(oSTITULO,"ADLEI"		,"TRBLIV", "A/D da Lei" ,"@!", 30)
*/

// Campos para impressão
TRCell():new(oSTITULO,"CODEMP"		,"TRBLIV", STR0008, "@R 9999", 04)//"Empresa"
TRCell():new(oSTITULO,"CONTRATO"	,"TRBLIV", STR0009+"-"+STR0010+"."+STR0011+"-"+STR0010, "@R 999999999999-999.999999999-999", 31)//"Contrato-Vers.Subcontrato-Vers"
TRCell():new(oSTITULO,"ZNCONT"		,"TRBLIV", STR0012+" "+STR0009,	"@!", 40)//"Nome"+"Contrato"    
TRCell():new(oSTITULO,"MATRIC"		,"TRBLIV", STR0013,	"@!", 17)//"Matrícula"
TRCell():new(oSTITULO,"INICON"		,"TRBLIV", STR0014, "@D", 10)//"Ini.Cont"
TRCell():new(oSTITULO,"TERCON"		,"TRBLIV", STR0015, "@D", 10)//"Term.Cont"
TRcell():new(oSTITULO,"TPCONTRATO"	,"TRBLIV", STR0016,	"@!", 30) //"Natureza" 
TRcell():new(oSTITULO,"SEGMENTACAO"	,"TRBLIV", STR0017,	"@!", 60) //"Cobertura" 
TRCell():new(oSTITULO,"NOMETIT"		,"TRBLIV", STR0012+" "+STR0018, "@!", 35)//"Nome"+"Titular"    
TRCell():new(oSTITULO,"CNPJTIT"		,"TRBLIV", STR0019+" "+STR0018, "@R 999.999.999-99", 20) //"CPF"+" "+"Titular"
TRCell():new(oSTITULO,"VALEVE"		,"TRBLIV", STR0039, "@E 9,999,999,999.99", 14)//"Vlr.Eve"
TRCell():new(oSTITULO,"TIPDOC"		,"TRBLIV", STR0020, "@!", 04)//"Tipo"
TRCell():new(oSTITULO,"PREFIXO"		,"TRBLIV", STR0036, "@!", 04)//"Pref"
TRCell():new(oSTITULO,"NUMERO"		,"TRBLIV", STR0037, "@!", 09)//"Numero"
TRCell():new(oSTITULO,"PARCELA"		,"TRBLIV", STR0035, "@!", 04)//"Parc"    
TRCell():new(oSTITULO,"DESCDOC"		,"TRBLIV", STR0033, "@!", 55)//"Descrição"       
TRcell():new(oSTITULO,"MESANO"		,"TRBLIV", STR0005,	"@R 99/9999", 07)//"Mês/Ano"
TRCell():new(oSTITULO,"VENCTO"		,"TRBLIV", STR0021, "@D", 10)//"Vct.Tit"
TRCell():new(oSTITULO,"CANCEL"		,"TRBLIV", STR0038, "@D", 10)//"Dt Canc"
TRCell():new(oSTITULO,"VALOR"		,"TRBLIV", STR0022, "@E 9,999,999,999.99", 14)//"Valor"
TRCell():new(oSTITULO,"TIPCOB"		,"TRBLIV", STR0023, "@!", 15)//"Tipo Mensal."       
TRcell():new(oSTITULO,"MESLCT"		,"TRBLIV", STR0024,	"@!", 07)//"Mês Lct"

//Ocorrências
oOCORRENCIAS:= TRSection():New(oReport,,{"TRB"})
TRCell():new(oOCORRENCIAS,"DESC" ,"TRB"	,STR0025,,500)//"Ocorrências"


// Geração em PDF com totalizações
If MV_PAR06 == 1

    //quebra/totalizadores da sessao tipo de contratacao
    oBTPCONTRATO := TRBreak():new(oSTPCONTRATO,oSTPCONTRATO:cell("TPCONTRATO"),STR0022+" "+STR0009+":",.f.)//"Valor Contrato:"   
    TRFunction():new(oSTITULO:cell("VALEVE"), 'VLE_TPC', "SUM", oBTPCONTRATO,, "@E 999,999,999.99",, .f., .f.)
    TRFunction():new(oSTITULO:cell("VALOR"), 'VLR_TPC', "SUM", oBTPCONTRATO,, "@E 999,999,999.99",, .f., .f.)

    //quebra/totalizadores da sessao cobertura, preco e ad da lei
    oBSEGMDADL := TRBreak():new(oSSEGMPADL,oSSEGMPADL:cell("SEGMODADLEI"),STR0026+" - "+STR0006+":",.f.)//"Sub-Total - (Cobertura, Modalidade de Pag. e Ante/Depois da Lei):"   
    TRFunction():new(oSTITULO:cell("VALEVE"), 'VLE_SMA', "SUM", oBSEGMDADL,, "@E 999,999,999.99",, .f., .f.)
    TRFunction():new(oSTITULO:cell("VALOR"), 'VLR_SMA', "SUM", oBSEGMDADL,, "@E 999,999,999.99",, .f., .f.)

    //quebra/totalizadores da sessao dados mes/ano
    oBMESANO := TRBreak():new(oSMESANO,oSMESANO:cell("MESANO"), STR0027+" "+STR0005+":",.f.)//"Total Mês/Ano:"
    TRFunction():new(oSTITULO:cell("VALEVE"), 'VLE_MESANO', "SUM", oBMESANO,, "@E 999,999,999.99",, .f., .f.)
    TRFunction():new(oSTITULO:cell("VALOR"), 'VLR_MESANO', "SUM", oBMESANO,, "@E 999,999,999.99",, .f., .f.)
    
	//quebra/totalizadores geral
    oBGERAL := TRBreak():new(oSGERAL,oSGERAL:cell("GERAL"), STR0004+":",.f.)//"Total Geral:"   
	TRFunction():new(oSTITULO:cell("VALEVE"), 'VLE_GERAL', "SUM", oBGERAL,, "@E 999,999,999.99",, .f., .f.)
	TRFunction():new(oSTITULO:cell("VALOR"), 'VLR_GERAL', "SUM", oBGERAL,, "@E 999,999,999.99",, .f., .f.)
    
EndIf

Return(oReport)



/*/{Protheus.doc} ReportPrint
Impressao

@author DEV
@since 05/03/2016
@version ALL
/*/
Static Function ReportPrint(oReport,oBGERAL,dDatDe,dDatAte,aTpForn,aModPag)
local lLivro 		:= .f.
local lLog   		:= .f.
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
private cDesc1      := STR0002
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
		oReport:setTitle(STR0028 + cNroLvr) //"REGISTRO AUXILIAR NR. "
	endIf
endIf

oReport:onPageBreak({|| oReport:setTitle(STR0002),.T.} ) //"Registro de Contraprestacoes Emitidas"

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

		cMesLct := ''       
   		If cMesAno <> TRBLIV->(BMN_MES+BMN_ANO) .and. MV_PAR06 == 1 
			
			nSeq := 1
			
			If !empty(cMesAno)
				//reiniciar ar quebras por tipo de contrato, cobertura, modpag e ad lei
				cSeMpADl := ''
		 		cTipCon	 := ''
				oSTPCONTRATO:finish()
				oSSEGMPADL:finish()
				oSMESANO:finish()
			EndIf
			
			cMesAno := TRBLIV->(BMN_MES+BMN_ANO)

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
				cNumCon := TRBLIV->BMN_CODINT + "." + TRBLIV->BMN_CODEMP + "." + TRBLIV->BMN_MATRIC + space(16) 
				cNomEmp := substr(BG9->BG9_DESCRI,1,40)
			case cTipFat == "J"
				cNumCon := TRBLIV->BMN_CODINT+ "." + TRBLIV->BMN_CODEMP + "." + TRBLIV->BMN_CONEMP + "-" + TRBLIV->BMN_VERCON + "." + TRBLIV->BMN_SUBCON + "-" + TRBLIV->BMN_VERSUB 
				cNomEmp := substr(BG9->BG9_DESCRI,1,40)
			otherWise
				cNumCon := TRBLIV->BMN_CODINT + "." + TRBLIV->BMN_CODEMP + "." + TRBLIV->BMN_CONEMP + space(10)
				cNomEmp := substr(BA0->BA0_NOMINT,1,40)
		endCase
		
		//Alimenta data de inicio e termino do contrato... posicionados na funçao SetValidDat
		If cTipFat $ "F#J"
			dIniCon := BA1->BA1_DATINC
			dTerCon := VerifBloq(TRBLIV->(BMN_CODINT + BMN_CODEMP + BMN_MATRIC),TRBLIV->BMN_TIPREG, dDatAte)
		Else
			dIniCon := BQB->BQB_DATINI
			dTerCon := BQB->BQB_DATFIN
		EndIf
			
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
		
		//informacoes do REGISTRO
		oSTITULO:init()	
		oSTITULO:cell("CODEMP"):setValue(TRBLIV->(BMN_CODEMP))
		oSTITULO:cell("CONTRATO"):setValue(cNumCon)
		oSTITULO:cell("ZNCONT"):setValue(cNomEmp)
		oSTITULO:cell("MATRIC"):setValue(TRBLIV->(BMN_CODINT+BMN_CODEMP+BMN_MATRIC+BMN_TIPREG+BA1_DIGITO))
        oSTITULO:cell("INICON"):setValue(dIniCon)
        oSTITULO:cell("TERCON"):setValue(dTerCon)
        oSTITULO:cell("TPCONTRATO"):setValue(cTipCon)
        oSTITULO:cell("SEGMENTACAO"):setValue(cSeMpADl)
		oSTITULO:cell("NOMETIT"):setValue(TRBLIV->NOMTIT)
		oSTITULO:cell("CNPJTIT"):setValue(TRBLIV->CPFTIT)
		oSTITULO:cell("VALEVE"):setValue(TRBLIV->BMN_VALOR)	
		oSTITULO:cell("TIPDOC"):setValue(TRBLIV->BMN_TIPTIT)
		oSTITULO:cell("PREFIXO"):setValue(TRBLIV->PREFIXO)
		oSTITULO:cell("NUMERO"):setValue(TRBLIV->NUMERO)
		oSTITULO:cell("PARCELA"):setValue(TRBLIV->PARCELA)
		oSTITULO:cell("DESCDOC"):setValue(TRBLIV->DESCDOC)
		oSTITULO:cell("MESANO"):setValue(cMesAno)
		oSTITULO:cell("VENCTO"):setValue(TRBLIV->VENCTO)
		oSTITULO:cell("CANCEL"):setValue(TRBLIV->CANCEL)
		oSTITULO:cell("VALOR"):setValue(TRBLIV->E5_VALOR)
		oSTITULO:cell("TIPCOB"):setValue(IIf(TRBLIV->TIPCOB=='1','Participante','Patronal'))
		oSTITULO:cell("MESLCT"):setValue(cMesLct)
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

	oReport:finish()
	oReport:endPage()
		
	if  lLog .and. len(aLog) > 0
		ocorrencias(oOcorrencias,aLog)
	else
		oOcorrencias:hide()
	endIf
	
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
If !BG9->(dbSeek(xFilial("BG9")+TRBLIV->(BMN_CODINT+BMN_CODEMP)))
	cMsg := "Grupo Empresa (BG9) nao cadastrado."
	cMsg += "Usuario: " + TRBLIV->(BMN_CODINT+BMN_CODEMP+BMN_MATRIC+BMN_TIPREG)
	aadd(aLog,cMsg)
    Return(.t.)
Else
    If BG9->BG9_TIPO == "1" //PF
        cTipFat := "F"     
    Else
        If !BT5->(dbSeek(xFilial("BT5")+TRBLIV->(BMN_CODINT+BMN_CODEMP+BMN_CONEMP+BMN_VERCON)))
			cMsg := "Contrato (BT5) nao cadastrado."
			cMsg += "Usuario: " + TRBLIV->(BMN_CODINT+BMN_CODEMP+BMN_MATRIC+BMN_TIPREG)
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
Static Function getTrbQuery(lLivro,lLog,dDatDe,dDatAte)

Local lRet		:= .f.
Local aFields	:= {}
Local oTempTable
Local nI		:= 0
Local cAlias	:= "TRBLIV"
Local cQuery
LOCAL nQryfile	:= 0
Local aPtoQuery	:= {}
Local aPtoTpDoc	:= {}
Local nPos		:= 0
Local nSldTit	:= 0
Local aTipRel	:= { "O", "C" }		// Tipo de Relatório (MV_PAR07): Operadora, Coparticipação 
Local cWhere	:= '' 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Executa ponto de entrada para filtragem de Tipos de Cobrança...         |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Existblock("PLR46XP1")
	aPtoQuery := ExecBlock("PLR46XP1",.f.,.f.,{ '464'+aTipRel[MV_PAR07] })
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Executa ponto de entrada para Descrição de Tipos de Documento...         |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Existblock("PLR46XP2")
	aPtoTpDoc := ExecBlock("PLR46XP2",.f.,.f.,{ '464'+aTipRel[MV_PAR07] })
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Executa ponto de entrada para Complemento de Filtro no BM1...         |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Existblock("PLR46XP3")
	cWhere := ExecBlock("PLR46XP3",.f.,.f.,{ '464'+aTipRel[MV_PAR07] })
Endif

// Elimina array
aSize(aTipRel,1)
aDel(aTipRel,1)

if empty(MV_PAR01) .OR. Empty(MV_PAR02) .or. dDatDe > Date() .or. dDatAte > Date() 
    msgAlert(STR0029,STR0030) //"O período deve ser determinado."//"Atenção"
    Return({.T.})
endIf

if empty(MV_PAR03)
    msgAlert(STR0031,STR0030) //"Operadora deve ser informada."//"Atenção"
    Return({.T.})
endIf

if empty(MV_PAR04+MV_PAR05)
    msgAlert(STR0032,STR0030) //"Parametros de Empresa devem ser informados."//"Atenção"
    Return({.T.})
endIf

//--------------------------
//Monta os campos da tabela
//--------------------------
aadd(aFields,{"BMN_CODINT","C",04,0})
aadd(aFields,{"BMN_CODEMP","C",04,0})
aadd(aFields,{"BMN_CONEMP","C",12,0})
aadd(aFields,{"BMN_VERCON","C",03,0})
aadd(aFields,{"BMN_SUBCON","C",08,0})
aadd(aFields,{"BMN_VERSUB","C",03,0})
aadd(aFields,{"BMN_MATRIC","C",06,0})
aadd(aFields,{"BMN_TIPREG","C",02,0})
aadd(aFields,{"BA1_DIGITO","C",01,0})
aadd(aFields,{"BMN_MES","C",02,0})
aadd(aFields,{"BMN_ANO","C",04,0})
aadd(aFields,{"BMN_VALOR","N",16,2})
aadd(aFields,{"BMNREG","N",16,0})
aadd(aFields,{"BMN_TIPO","C",01,0})
aadd(aFields,{"BMN_TIPTIT","C",03,0})
aadd(aFields,{"BMN_CODTIP","C",03,0})
aadd(aFields,{"BMN_CODEVE","C",10,0})
aadd(aFields,{"PREFIXO","C",03,0})
aadd(aFields,{"NUMERO","C",09,0})
aadd(aFields,{"PARCELA","C",03,0})
aadd(aFields,{"BI3_DTAPPR","D",08,0})
aadd(aFields,{"BI3_CODSEG","C",03,0})
aadd(aFields,{"BI3_MODPAG","C",03,0})
aadd(aFields,{"BI3_TIPCON","C",03,0})
aadd(aFields,{"NOMTIT","C",40,0})
aadd(aFields,{"CPFTIT","C",40,0})
aadd(aFields,{"VENCTO","D",08,0})
aadd(aFields,{"E5_SALDO","N",16,2})
aadd(aFields,{"E5_VALOR","N",16,2})
aadd(aFields,{"E5_EMISSAO","D",08,0})
aadd(aFields,{"CANCEL","D",08,0})
aadd(aFields,{"DESCDOC","C",55,0})
aadd(aFields,{"TIPCOB","C",15,0})
aadd(aFields,{"MESLCT","C",06,0})

//-------------------
//Criação do objeto
//-------------------
oTempTable := FWTemporaryTable():New( cAlias, aFields )
// oTemptable:SetFields( aFields )
oTempTable:AddIndex("indice1", {"BMN_TIPTIT","BMN_ANO","BMN_MES","BI3_CODSEG","BI3_MODPAG","BI3_DTAPPR","BI3_TIPCON" } )
//oTempTable:AddIndex("indice2", {"CONTR", "ALIAS"} )
//------------------
//Criação da tabela
//------------------
oTempTable:Create()

// Query principal na Composição dos Itens da Guia
cQuery	:= "SELECT BMN_CODINT,BMN_CODEMP,BMN_CONEMP,BMN_VERCON,BMN_SUBCON,BMN_VERSUB,"
cQuery	+= "BMN_MATRIC,BMN_TIPREG,BMN_DIGITO,BMN_MES,BMN_ANO,BMN_VALOR, BMN.R_E_C_N_O_ AS BMNREG,"
cQuery	+= "BMN_TIPO,BMN_TIPTIT,BMN_CODTIP,BMN_CODEVE,BMN_PREFIX AS PREFIXO, BMN_NUMTIT AS NUMERO, BMN_PARCEL AS PARCELA,"
cQuery	+= "BI3.BI3_DTAPPR,BI3.BI3_CODSEG,BI3.BI3_MODPAG,BI3.BI3_TIPCON,"
cQuery	+= "TIT.BA1_NOMUSR NOMTIT, TIT.BA1_CPFUSR CPFTIT," 
cQuery	+= "SE1.E1_VENCREA AS VENCTO, SE1.E1_SALDO, SE5.E5_VALOR, SE1.E1_EMISSAO, SE5.E5_DATA AS CANCEL, "
cQuery	+= "SX5.X5_DESCRI AS DESCDOC,"
cQuery	+= " ' ' AS TIPCOB, '      ' AS MESLCT "
cQuery	+= "FROM "+RetSqlName("SE5")+" SE5 "

// Composição do Faturamento
cQuery	+= "INNER JOIN "+RetSqlName("BMN")+" BMN "
cQuery	+= "ON BMN.BMN_FILIAL='"+xFilial("BMN")+"' "
cQuery	+= "AND BMN.BMN_CODINT='"+MV_PAR03+"' "
cQuery	+= "AND BMN.BMN_PREFIX=SE5.E5_PREFIXO "
cQuery	+= "AND BMN.BMN_NUMTIT=SE5.E5_NUMERO "
cQuery	+= "AND BMN.BMN_PARCEL=SE5.E5_PARCELA "
cQuery	+= "AND BMN.BMN_TIPTIT=SE5.E5_TIPO "
cQuery	+= "AND BMN.D_E_L_E_T_='' "

// Título a Receber
cQuery	+= "INNER JOIN "+RetSqlName("SE1")+" SE1 "
cQuery	+= "ON SE1.E1_FILIAL='"+xFilial("SE1")+"' "
cQuery	+= "AND SE1.E1_PREFIXO=SE5.E5_PREFIXO "
cQuery	+= "AND SE1.E1_NUM=SE5.E5_NUMERO "
cQuery	+= "AND SE1.E1_PARCELA=SE5.E5_PARCELA "
cQuery	+= "AND SE1.E1_TIPO=SE5.E5_TIPO "
cQuery	+= "AND SE1.D_E_L_E_T_='' "

// Família
cQuery	+= "LEFT JOIN "+RetSqlName("BA3")+" BA3 "
cQuery	+= "ON BA3_FILIAL='"+xFilial('BA3')+"' "
cQuery	+= "AND BA3_CODINT=BMN.BMN_CODINT "
cQuery	+= "AND BA3_CODEMP=BMN.BMN_CODEMP "
cQuery	+= "AND BA3_MATRIC=BMN.BMN_MATRIC "
cQuery	+= "AND BA3.D_E_L_E_T_='' "

// Usuário
cQuery	+= "LEFT JOIN "+RetSqlName("BA1")+" BA1 "
cQuery	+= "ON BA1_FILIAL='"+xFilial('BA1')+"' "
cQuery	+= "AND BA1_CODINT=BMN.BMN_CODINT "
cQuery	+= "AND BA1_CODEMP=BMN.BMN_CODEMP "
cQuery	+= "AND BA1_MATRIC=BMN.BMN_MATRIC "
cQuery	+= "AND BA1_TIPREG=BMN.BMN_TIPREG "
cQuery	+= "AND BA1.D_E_L_E_T_='' "

// Usuário Titular
cQuery	+= "LEFT JOIN "+RetSqlName("BA1")+" TIT "
cQuery	+= "ON TIT.BA1_FILIAL='"+xFilial("BA1")+"' "
cQuery	+= "AND TIT.BA1_CODINT=BMN.BMN_CODINT "
cQuery	+= "AND TIT.BA1_CODEMP=BMN.BMN_CODEMP "
cQuery	+= "AND TIT.BA1_MATRIC=BMN.BMN_MATRIC "
cQuery	+= "AND TIT.BA1_TIPREG='"+GetNewPar("MV_PLTRTIT",'00')+"' "	//Codigo do Grau de Parentesco do Titular.
cQuery	+= "AND TIT.D_E_L_E_T_='' "

// Produto Saúde
cQuery	+= "LEFT JOIN "+RetSqlName("BI3")+" BI3 "
cQuery	+= "ON BI3_FILIAL='"+xFilial("BI3")+"' "
cQuery	+= "AND BI3_CODINT=BMN.BMN_CODINT "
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

// Tabela Tipos de Títulos
cQuery	+= "INNER JOIN "+RetSqlName("SX5")+" SX5 "
cQuery	+= "ON SX5.X5_FILIAL='"+xFilial('SX5')+"' "
cQuery	+= "AND SX5.X5_TABELA='05' "
cQuery	+= "AND SX5.X5_CHAVE=SE5.E5_TIPO "
cQuery	+= "AND SX5.D_E_L_E_T_='' "

cQuery	+= "WHERE SE5.E5_FILIAL='"+xFilial("SE5")+"' "
cQuery	+= "AND SE1.E1_CODINT='"+MV_PAR03+"' "
cQuery	+= "AND SE1.E1_CODEMP>='"+MV_PAR04+"' "
cQuery	+= "AND SE1.E1_CODEMP<='"+MV_PAR05+"' "
cQuery	+= "AND SE5.E5_DATA >='"+DtoS(dDatDe)+"' "	// a data de emissão deve ser menor que a informada no parâmetro
cQuery	+= "AND SE5.E5_DATA <='"+DtoS(dDatAte)+"' "// a data de baixa deve ser maior ou não existir
cQuery	+= "AND SE5.E5_TIPODOC = 'BA' "
cQuery	+= "AND SE5.E5_MOTBX = 'CAN' "
cQuery	+= "AND SE5.E5_SITUACA = ' ' "
cQuery	+= "AND SE5.D_E_L_E_T_=' ' "

// Filtra Lançamentos conforme retorno do ponto de entrada
If Len(aPtoQuery) > 0
	For nPos := 1 to Len(aPtoQuery)
		If Empty(aPtoQuery[nPos,2])
			cQuery += IIf(nPos==1,"AND (","")+" BMN_CODTIP = '"+aPtoQuery[nPos,1]+"' "
		Else
			cQuery += IIf(nPos==1,"AND (","")+" BMN_CODTIP = '"+aPtoQuery[nPos,1]+"' "
			cQuery += "AND BMN_CODEVE = '"+aPtoQuery[nPos,2]+"' "
		EndIf
		cQuery += IIf(Len(aPtoQuery)>1, IIf(Len(aPtoQuery)==nPos, ") ", "OR "), ") ")
	Next
Else
	If MV_PAR07 == 1		// Beneficiário da Operadora 
		cQuery	+= "AND BMN_CODTIP IN ('101','102','103','107','109','110','111','117') "
	ElseIf MV_PAR07 == 2	// Coparticipação
		cQuery	+= "AND BMN_CODTIP = '116' "
	EndIf
EndIf
cQuery	+= cWhere		// Adição do conteúdo do ponto de entrada, caso exista.
cQuery	+= "AND BMN.D_E_L_E_T_=' ' "
cQuery	+= "ORDER BY BMN_ANO,BMN_MES,BI3_CODSEG,BI3_MODPAG,BI3_DTAPPR,BI3_TIPCON,E5_DATA,"
cQuery	+= "BMN_CODINT,BMN_CODEMP,BMN_CONEMP,BMN_VERCON,BMN_SUBCON,BMN_VERSUB,BMN_MATRIC,BMN_TIPREG,"
cQuery	+= "BMN_TIPTIT,BMN_PREFIX,BMN_NUMTIT,BMN_PARCEL "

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
TCSetField("QRYTMP","BMN_VALOR","N",16,2)
TCSetField("QRYTMP","E5_VALOR","N",16,2)
TCSetField("QRYTMP","E5_SALDO","N",16,2)
TCSetField("QRYTMP","BI3_DTAPPR","D",08,0)
TCSetField("QRYTMP","VENCTO","D",08,0)
TCSetField("QRYTMP","E5_EMISSAO","D",08,0)
TCSetField("QRYTMP","E5_DATA","D",08,0)
TCSetField("QRYTMP","BMNREG","N",16,0)

dbSelectArea("QRYTMP")
dbGoTop()
While !QRYTMP->(EOF())
	RecLock('TRBLIV',.T.)
	For nI := 1 to fCount()
        TRBLIV->(FieldPut( nI, QRYTMP->(FieldGet(nI)) ) )
	Next
	BMN->(dbGoTo(TRBLIV->BMNREG))
	nSldTit := PLRETVLREC(TRBLIV->(PREFIXO+NUMERO+PARCELA+BMN_TIPTIT))
	If nSldTit > 0  
		TRBLIV->BMN_VALOR := (TRBLIV->BMN_VALOR/TRBLIV->E5_VALOR) * nSldTit
	Else
		TRBLIV->BMN_VALOR := (TRBLIV->BMN_VALOR/TRBLIV->E5_VALOR) * TRBLIV->E5_SALDO
	EndIf 
	// Se for crédito, deve aparecer subtraindo
	If TRBLIV->BMN_TIPO == '2'		
		TRBLIV->BMN_VALOR := TRBLIV->BMN_VALOR * -1
	EndIf 		  
	// Se ponto de entrada para classificar cobrança retornou algo
	If Len(aPtoQuery) > 0 .and. ( nPos := ascan(aPtoTpDoc,{|x| x[1]+x[2] == TRBLIV->(BMN_CODTIP+BMN_CODEVE) }) ) > 0
		TRBLIV->TIPCOB	:= aPtoQuery[nPos,3]
	ElseIf Len(aPtoQuery) > 0 .and. ( nPos := ascan(aPtoTpDoc,{|x| x[1] == TRBLIV->BMN_CODTIP }) ) > 0
		TRBLIV->TIPCOB	:= aPtoQuery[nPos,3]
	EndIf
	// Se ponto de entrada para alteração de descrição retornou algo
	If Len(aPtoTpDoc) > 0 .and. ( nPos := ascan(aPtoTpDoc,{|x| x[1] == AllTrim(TRBLIV->BMN_TIPTIT)}) ) > 0
		TRBLIV->DESCDOC	:= aPtoTpDoc[nPos,2]
	EndIf
	TRBLIV->(msUnlock())
	QRYTMP->(dbSkip())
EndDo

// Limpa os arrays
aSize(aPtoQuery,1)
aDel(aPtoQuery,1)
aSize(aPtoTpDoc,1)
aDel(aPtoTpDoc,1)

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
dbSelectArea("TRB")

TRB->(dbGoTop())

oOcorrencias:pageBreak(.t.)
oOcorrencias:init()

while ! TRB->(eof())

	oOcorrencias:cell("DESC"):setValue(TRB->DESC)
	oOcorrencias:printLine()

	TRB->(dbSkip())
endDo
oOcorrencias:finish()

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
