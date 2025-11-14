#INCLUDE "PROTHEUS.CH"
#INCLUDE "TOPCONN.CH"
#INCLUDE "PLSMGER.CH"
#INCLUDE "TBICONN.CH"
#INCLUDE "SHELL.CH"


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณPLSR447   บAutor  ณMicrosiga           บ Data ณ  06/18/13   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Function PLSR447()
Local aArea 		:= GetArea()

Local oReport
Private cPerg := PADR("PLR447",Len(SX1->X1_GRUPO))

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Ajusta perguntas                                                         ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
CriaSX1() //cria pergunta...
CriaSXB() //cria CONSULTA



//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณInterface de impressao                                                  ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oReport := ReportDef()
oReport:PrintDialog()


RestArea(aArea)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณReportDef บAutor  ณMicrosiga           บ Data ณ  06/18/13   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function ReportDef()
Local cPerg		:= PADR("PLR447",Len(SX1->X1_GRUPO))
Local cDesc1    := "Este programa tem como objetivo imprimir relatorio "
Local cDesc2    := "de acordo com os parametros informados pelo usuario."
Local cDesc3    := "RELATORIO CONFERสNCIA CONTมBIL PLS"
Local cTitulo   := "RELATORIO CONFERสNCIA CONTมBIL PLS"
Local oReport
Local oSection1,oSection2
Local aOrdem 	:= {}                                        
Local oBreak

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณCriacao do componente de impressao                                      ณ
//ณ                                                                        ณ
//ณTReport():New                                                           ณ
//ณExpC1 : Nome do relatorio                                               ณ
//ณExpC2 : Titulo                                                          ณ
//ณExpC3 : Pergunte                                                        ณ
//ณExpB4 : Bloco de codigo que sera executado na confirmacao da impressao  ณ
//ณExpC5 : Descricao                                                       ณ
//ณ                                                                        ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	
cPerg := PADR("PLR447",Len(SX1->X1_GRUPO))
	

oReport := TReport():New("PLR447",cTitulo, cPerg,{|oReport| ReportPrint(oReport)},"RELATORIO CONFERสNCIA CONTมBIL PLS")

Pergunte(cPerg,.F.)

oReport:SetLandscape()

//oSection1 := TRSection():New(oReport,"Vendedores","TRB") 
//TRCell():New(oSection1,"F2_VEND1","TRB","Vendedor")
//TRCell():New(oSection1,"A3_NOME","TRB")
//TRFunction():New(oSection1:Cell("F2_VEND1"),NIL,"COUNT",NIL,NIL,NIL,NIL,.F.)
                                             

oSection1 := TRSection():New(oReport,cTitulo,"TRB")  //TRSection():New(oReport, "", {"TRB"}, aOrdem /*{}*/, .F., .F.)
                                                     
TRCell():New( oSection1 ,"BD7_DTDIG1" ,"BD7","DATA AVISO"		,"@R 99/99/9999",10,/*lPixel*/,/*{|| bloco-de-impressao }*/)
TRCell():New( oSection1 ,"VLRTPF"  ,"TRB","VLR COBRANวA" 		,"@E 9,999,999.99",15,/*lPixel*/,/*{|| bloco-de-impressao }*/)
TRCell():New( oSection1 ,"VLPRV",,"VLR PROVISAO" 		,"@E 9,999,999.99",15,/*lPixel*/,/*{|| bloco-de-impressao }*/)
TRCell():New( oSection1 ,"VLRGLO"  ,"TRB",'VLR GLOSA'    		,"@E 9,999,999.99",15,/*lPixel*/,/*{|| bloco-de-impressao }*/)
TRCell():New( oSection1 ,"VLRPAG"  ,"TRB",'VLR PAGO'     		,"@E 9,999,999.99",15,/*lPixel*/,/*{|| bloco-de-impressao }*/)
TRCell():New( oSection1 ,"RDA"  ,"TRB",'PROFISSIONAL '		,"@!",50,/*lPixel*/,{|| alltrim(TRB->CODRDA)+ '-' + alltrim(TRB->NOME)})
TRCell():New( oSection1 ,"BAU_TIPPE"  ,"TRB","PESSOA","@!",8,/*lPixel*/,/*{|| IIF(TRB->BAU_COPCRE=='1','COOPERADO',IIF(TRB->BAU_COPCRE=='2','CREDENCIADO','FUNCIONARIO'))}*/)
TRCell():New( oSection1 ,"BAU_COPCRE" ,"TRB","TP PRESTADOR","@!",12,/*lPixel*/,/*{|| IIF(TRB->BAU_TIPPE=='F','FISICA','JURIDICA')}*/)
TRCell():New( oSection1 ,"BD7_CODOPE"      ,"TRB","OPE ","@!",5,/*lPixel*/,/*{|| bloco-de-impressao }*/)
TRCell():New( oSection1 ,"BD7_CODLDP"   ,"TRB","CODLDP ","@!",5,/*lPixel*/,/*{|| bloco-de-impressao }*/)
TRCell():New( oSection1 ,"BD7_CODPEG" ,"TRB","PROTOCOLO ","@!",9,/*lPixel*/,/*{|| bloco-de-impressao }*/)
TRCell():New( oSection1 ,"BD7_NUMERO"     ,"TRB","GUIA","@!",7,/*lPixel*/,/*{|| bloco-de-impressao }*/)
TRCell():New( oSection1 ,"BD7_ORIMOV"     ,"TRB","ORI","@!",2,/*lPixel*/,/*{|| bloco-de-impressao }*/)
TRCell():New( oSection1 ,"BD7_SEQUEN"     ,"TRB","SEQ","@!",4,/*lPixel*/,/*{|| bloco-de-impressao }*/)
TRCell():New( oSection1 ,"BD7_FASE" ,"TRB","FASE","@!",6,/*lPixel*/,/*{|| bloco-de-impressao }*/)
TRCell():New( oSection1 ,"PROCEDIM","TRB","PROCEDIMENTO"        ,"@!",15,/*lPixel*/,/*{|| bloco-de-impressao }*/)
TRCell():New( oSection1 ,"SEQUEN"  ,"TRB","SEQ"                 ,"@!",06,/*lPixel*/,/*{|| bloco-de-impressao }*/)
TRCell():New( oSection1 ,"CODUNID" ,"TRB","UNM"                 ,"@!",06,/*lPixel*/,/*{|| bloco-de-impressao }*/)
TRCell():New( oSection1 ,"BENEF"   ,"TRB","BENEFIC"             ,"@!",19,/*lPixel*/,/*{|| bloco-de-impressao }*/)
TRCell():New( oSection1 ,"DUPLIC" ,,"DUPLICADA"                ,"@!",05,/*lPixel*/,/*{|| bloco-de-impressao }*/)


//oBreak := TRBreak():New(oSection1,oSection1:Cell("VLPRV"),"Totalizador",.F.) //"Totalizador"

//oTotaliz := 
TRFunction():new(oSection1:Cell("VLRTPF")	,,"SUM",oBreak, 	,"@E 999,999,999.99") //"Total"  
TRFunction():new(oSection1:Cell("VLPRV")	,,"SUM",oBreak,  	,"@E 999,999,999.99") //"Total"            ?
TRFunction():new(oSection1:Cell("VLRGLO")	,,"SUM",oBreak,  	,"@E 999,999,999.99") //"Total"            ?
TRFunction():new(oSection1:Cell("VLRPAG")	,,"SUM",oBreak,  	,"@E 999,999,999.99") //"Total"            ?



oReport:SetTotalInLine(.F.)
Return(oReport)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณPLSR446   บAutor  ณMicrosiga           บ Data ณ  06/18/13   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function ReportPrint(oReport)

Local oSection1 	:= oReport:Section(1)
Local oBreak
Local cChave    	:= "F2_VEND1"
Local "TRB" 	:= GetNextAlias()


Local lDuplic  := GETNEWPAR("MV_PLSGDCT", .F. )
Local LOBRPTO := PLSOBRPRDA()
Local nVlrprv := 0
//Insere no Titulo do relat๓rio informa็๕es de conversใo da moeda
oReport:SetTitle( oReport:Title())

//
// Motagem da query de SELECT dos campos desejados e os devidos "JOINS" referentes aos pedidos de compras associados com projeto e tarefa
//

If Select('TRB') <> 0
	DbSelectArea('TRB')
	DbCloseArea()
EndIf




cSql:= "SELECT BD7_DATPRO, BD7_DTDIG1, BAU_TIPPRE,BAU_COPCRE,BAU_TIPPE, BD7_CODRDA AS CODRDA, BD7_NOMRDA AS NOME,BD7_VLRPAG as VLRPAG,BD7_VLRGLO AS VLRGLO,BD7_CODESP, "
cSql+=" BD7_VLRBPR AS VLRBPR,BD7_VLRTPF AS VLRTPF, BD7_VLPRV VLRPRV, BD7_CODPEG, BD7_NUMERO, BD7_DTPAGT, BD7_NUMLOT, BD7_MOTBLO, BD7_DESBLO, "
cSql+=" BD7_CODOPE,BD7_CODLDP,BD7_CODPEG,BD7_NUMERO,BD7_ORIMOV,BD7_SEQUEN,BD7_FASE, "
cSql+= "BD7_CODPRO AS PROCEDIM, "
cSql+= "BD7_SEQUEN AS SEQUEN, "
cSql+= "BD7_CODUNM AS CODUNID, "
cSql+= "BD7_CODEMP||'.'||BD7_MATRIC||'.'||BD7_TIPREG AS BENEF, "
cSql+= "BD7.R_E_C_N_O_ AS BD7RECNO "
cSql+=" FROM "+RetSqlName("BD7")+" BD7, "+ RetSqlName("BAU")+" BAU "
cSql+=" WHERE BD7.BD7_FILIAL = '"+xFilial("BD7")+"' "
cSql+=" AND BD7.D_E_L_E_T_ = ' ' "
cSql+=" AND BAU.D_E_L_E_T_ = ' ' "
cSql+=" AND BD7_CODRDA = BAU_CODIGO "
cSql+=" AND BD7_DTDIG1 BETWEEN '"+Dtos(MV_PAR01)+"' AND '"+Dtos(MV_PAR02)+"' "      
 

If MV_PAR03 == 1
	cSql+=" AND BD7_FASE ='1' "
Elseif MV_PAR03 == 2
	cSql+=" AND BD7_FASE IN ( '2','3','4') "
Endif
if lObrpto
	cSql += " AND ( BD7_CODLDP <> '"+PLSRETLDP(9)+"' )  "
endif
If !Empty(MV_PAR04)    
	cClsRda := "'" + StrTran(AllTrim(MV_PAR04),",","','",1) + "'"
	cSql += " AND BAU_TIPPRE IN (" + cClsRda + ") "
EndIf                    


cSql+="ORDER BY BD7_CODOPE,BD7_CODLDP,BD7.BD7_CODPEG,BD7.BD7_NUMERO,BD7_ORIMOV,BD7_SEQUEN "

cSql := ChangeQuery(cSql)
If Select("Trb") > 0
	Trb->( dbCloseArea() )
EndIf




dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSql),"TRB",.F.,.T.)

oSection1:Init()



//cDebug := GetLastQuery()[2]		//Para debugar a query

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณExecuta a impressao dos dados, de acordo com o filtro ou queryณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
dbSelectArea("TRB")
While !oReport:Cancel() .And. !TRB->(Eof())
	
	cDuplic:= ""
	If oReport:Cancel()
		Exit
	EndIf
	
	cChave:= TRB->(BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_SEQUEN)
	BD7->(Dbgoto(TRB->BD7RECNO))
	If !BD6->(DbSeek(xFilial("BD6")+BD7->(BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_SEQUEN)))
		TRB->(DbSkip())
		Loop
	Endif
	
	
	cAliasCab:=PlRetAlias(BD7->BD7_CODOPE,BD7->BD7_TIPGUI)
	DbSelectArea(cAliasCab)
	DbSeek(XFILIAL(cAliasCab)+BD7->(BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO))
	
	cMatricUsr= &(cAliasCab+"->"+cAliasCab+"_OPEUSR")+&(cAliasCab+"->"+cAliasCab+"_CODEMP")+&(cAliasCab+"->"+cAliasCab+"_MATRIC")+&(cAliasCab+"->"+cAliasCab+"_TIPREG")+&(cAliasCab+"->"+cAliasCab+"_DIGITO")
	aDadRDA := PLSDADRDA(Plsintpad(),BD7->BD7_CODRDA,'1',BD7->BD7_DATPRO,BD7->BD7_CODLOC)
	aDadUsr	:=  PLSDADUSR(cMatricUsr,'1',.T.,ddatabase)
	If    MV_PAR03==1 .AND. BD7->BD7_VLPRV == 0 .AND. MV_PAR05==1
		PLVLPROD(cAliasCab,aDadUsr,aDadRDA)
		
		BD7->(Dbgoto(TRB->BD7RECNO))
	Endif
	If lduplic 
		If  aDadUsr[1] .and. (Len(aDadRda) > 0 .and. aDadRda[1]) 
			aRet:={.T.}
			PLSDUPGUI(BD6->BD6_CODPAD,BD6->BD6_CODPRO,aDadUsr,BD6->(recno()),aDadRDA,BD6->BD6_OPEUSR,@aRet,BD6->BD6_DATPRO,BD6->BD6_CODESP,.T.,BD6->BD6_NRLBOR)
			If !aRet[1]
				cduplic:= "SIM"
			Endif
		Else
			cduplic:= "BENEF. INVAL"		
		Endif 			
	Endif
	While !oReport:Cancel() .And. !TRB->(Eof()) .And. TRB->(BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_SEQUEN)==cChave
		BD7->(Dbgoto(TRB->BD7RECNO))
		nVlrprv:= BD7->BD7_VLPRV
		oSection1:Cell("DUPLIC"  ):SetValue(cduplic)
		oSection1:Cell("VLPRV"  ):SetValue(nVlrprv)
		oSection1:Cell("BENEFIC"  ):SetValue(BD6->BD6_OPEUSR+"."+BD6->BD6_CODEMP+"."+BD6->BD6_MATRIC+"."+BD6->BD6_TIPREG+"-"+BD6->BD6_DIGITO)
		
		
		
		
		oSection1:PrintLine()
		TRB->(dbSkip())
	Enddo
	
Enddo
/*/
TRFunction():New ( oSection1:Cell("VLRBPR")  , , "SUM" ,  oBreak , , , , .F. ,  )
TRFunction():New ( oSection1:Cell("VLPRV") , , "SUM" , oBreak , , , , .F. ,  )
TRFunction():New ( oSection1:Cell("VLRGLO" ) , , "SUM" , oBreak , , , , .F. ,  )
TRFunction():New ( oSection1:Cell("VLRPAG"), , "SUM" ,oBreak , , , , .F. ,  )
/*/
oSection1:Finish()
oReport:SkipLine()
oReport:SkipLine()

TRB->(DbCloseArea())

oSection1:Finish()
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณPrograma   ณ CriaSX1   ณ Autor ณ TOTVS PLS		     ณ Data ณ 15.10.12 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescricao  ณ Atualiza SX1                                               ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function CriaSX1()

LOCAL aRegs	 :=	{}
If SX1->(DbSeek(cPerg+"04")) .and. SX1->X1_F3 <> "BYTPLS"
	SX1->(Reclock("SX1",.F.))		
	SX1->(Dbdelete())
	SX1->(MsUnlock())
Endif
 
If SX1->(DbSeek(cPerg+"03")).and. Empty(SX1->X1_DEF03)
	SX1->(Reclock("SX1",.F.))		
	SX1->(Dbdelete())
	SX1->(MsUnlock())
Endif

aadd(aRegs,{cPerg,"01","Data  De?"  		,"","","mv_ch1","D",08,0,0,"G","","mv_par01",""       		,"","","","",""       	,"","","","",""         	,"","","","","","","","","","","","","",""			,""})
aadd(aRegs,{cPerg,"02","Data  At้?"			,"","","mv_ch2","D",08,0,0,"G","","mv_par02",""       		,"","","","",""       	,"","","","",""         	,"","","","","","","","","","","","","",""			,""})
aadd(aRegs,{cPerg,"03","Fase ?" 	        ,"","","mv_ch3","N",01,0,0,"C","","mv_par03","Provisao (digitacao) "		,"","","","","Outros"	,"","","","","Todos"	,"","","","","","","","","","","","","",""			,""})
aadd(aRegs,{cPerg,"04","Classe do prestador ?","","","mv_ch4","C",99,0,0,"G","","mv_par04",""         	,"","","","",""        	,"","","","",""           	,"","","","","","","","","","","","","","BYTPLS"	,""})
aadd(aRegs,{cPerg,"05","Atualiza Valores Fase 1?","","","mv_ch5","N",01,0,0,"C","","mv_par05","Sim"	,"","","","","Nao","","","","",""			,"","","","","","","","","","","","","",""			,""})


PlsVldPerg( aRegs )

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณPLSR447   บAutor  ณMicrosiga           บ Data ณ  08/19/13   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function CriaSXB()

Local aSXB   	:= {}
Local aEstrut	:= {}
Local i      	:= 0
Local j      	:= 0


aEstrut:= {"XB_ALIAS","XB_TIPO","XB_SEQ","XB_COLUNA","XB_DESCRI","XB_DESCSPA","XB_DESCENG","XB_CONTEM","XB_WCONTEM"}

SXB->( dbSetorder(01) )
If !SXB->( dbSeek("BYTPLS") )
			aAdd(aSXB,{	"BYTPLS",;					// ALIAS
			"1",;						// TIPO
			"01",;						// SEQUENCIA
			"RE",;						// COLUNA
			"Tp Rede Atendimento",;	     	// DESCRICAO
			"",;			// DESCRICAO SPA
			"",;				// DESCRICAL ENG
			"BAU",;						// CONTEUDO
			''})						// CONTEUDO WEB
	
	aAdd(aSXB,{	"BYTPLS",;					// ALIAS
			"2",;						// TIPO
			"01",;						// SEQUENCIA
			"01",;						// COLUNA
			"Codigo",;    	// DESCRICAO
			"",;	    // DESCRICAO SPA
			"",;			// DESCRICAL ENG
			"PLSTIPPRE(@MV_PAR04)",;						// CONTEUDO
			''})			// CONTEUDO WEB

	aAdd(aSXB,{	"BYTPLS",;					// ALIAS
			"5",;						// TIPO
			"01",;						// SEQUENCIA
			"01",;						// COLUNA
			"",;    	// DESCRICAO
			"",;	    // DESCRICAO SPA
			"",;			// DESCRICAL ENG
			"xx",;						// CONTEUDO
			''})			// CONTEUDO WEB		
	
Endif

ProcRegua(Len(aSXB))

dbSelectArea("SXB")
SXB->(DbSetOrder(1))
For i:= 1 To Len(aSXB)
	RecLock("SXB",.T.)
	
	For j:=1 To Len(aSXB[i])
		If !Empty(FieldName(FieldPos(aEstrut[j]))) .And. aSXB[i,j] != NIL
			FieldPut(FieldPos(aEstrut[j]),aSXB[i,j])
		EndIf
	Next j
	
	dbCommit()
	MsUnLock()
	IncProc("Atualizando consultas padroes...")
Next i

Return
