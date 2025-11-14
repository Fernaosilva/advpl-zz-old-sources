#include "PROTHEUS.CH"
#include "PLSMGER.CH"                    
#INCLUDE "PLSR453.CH"
/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFun┤┘o    Ё PLSR453  Ё Autor Ё Ricardo Berti         Ё Data Ё02/10/2008Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescricao ЁEstatistica de usuarios por idade x grau de parentesco	  Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁSintaxe   Ё PLSR453()                                                  Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё Uso      Ё Generico                                                   Ё╠╠
╠╠цддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function PlsR453()

Local oReport
Private cPerg  := "PLR453"

If FindFunction("TRepInUse") .And. TRepInUse()
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//ЁInterface de impressao                                                Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	PRIVATE aCritica  := {}
	oReport:= ReportDef()
	oReport:PrintDialog()
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Exibe criticas															 Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If Len(aCritica) > 0
	   PLSCRIGEN(aCritica,{ {OemtoAnsi(STR0032),"@C",200} , {OemtoAnsi(STR0033),"@C",70 } },STR0034) //"Critica do relatorio de usuarios por idade (Tipo - Mensalidade)"
	EndIf
Else
	PlsR453R3()
EndIf
                                               
Return

/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁPrograma  Ё ReportDefЁAutor  Ё Ricardo Berti         ЁData  Ё02/10/2008Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescricao ЁEstatistica de usuarios por idade x grau de parentesco	  Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁRetorno   Ё oExpO1: Objeto do relatorio                                Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Static Function ReportDef()

Local cTitulo     := STR0001      
Local oReport 
Local oSection1 
Local oSection2 
Local oCell         
Local oBreak
Local cPicQuan	  := "@E 999999"
Local cPicTot
Local oMediaPon
LOCAL nQtdIdaT	  := 0

Private dDataDe
Private dDataAte
Private cEmpDe
Private cEmpAte
Private cProDe
Private cProAte


//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Testa ambiente do relatorio somente top...                               Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If ! PLSRelTop()
   Return
Endif    
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Atualiza SX1                                                             Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
CriaSX1(cPerg)

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Ajusta SX1                                                               Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
AjustaSX1()

Pergunte(cPerg,.F.)
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//ЁCriacao do componente de impressao                                      Ё
//Ё                                                                        Ё
//ЁTReport():New                                                           Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
oReport:=TReport():New("PLSR453",cTitulo,cPerg, {|oReport| ReportPrint(oReport,@nQtdIdat)},"RelatСrio de utilizadores por idade")//"RelatСrio de utilizadores por idade"
oReport:SetTotalInLine(.F.)
oReport:SetTotalText("Totais")
oReport:SetPortrait() 

If Mv_Par13 == 1
	cPicTot	  := "@E 999999" 
Else
	cPicTot	  := "@E 999999.99"
EndIf

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//ЁCriacao da secao utilizada pelo relatorio                               Ё
//Ё                                                                        Ё
//ЁTRSection():New                                                         Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//ЁCriacao da celulas da secao do relatorio                                Ё
//Ё                                                                        Ё
//ЁTRCell():New                                                            Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды

oSection1:= TRSection():New(oReport,"Usuarios",{"BA1","BA3"},/*aOrdem*/)  // 15o.param=lAutoSize
oSection1:SetNoFilter("BA3")
oSection1:SetTotalInLine(.F.)

TRCell():New(oSection1,"TIT_AGE" ,     ,CRLF+CRLF+"Idade","@E 99999",5/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,"RIGHT")
TRCell():New(oSection1,"TIT_MAS" ,     ,CRLF+"--------"+CRLF+"Masc",cPicQuan,8,/*lPixel*/,/*{|| code-block de impressao }*/,,,"RIGHT")
TRCell():New(oSection1,"TIT_FEM" ,     ,CRLF+"TITULAR-"+CRLF+"Fem"	,cPicQuan,8,/*lPixel*/,/*{|| code-block de impressao }*/,,,"RIGHT")
TRCell():New(oSection1,"TIT_TOT" ,     ,CRLF+"--------"+CRLF+"Total",cPicQuan,8,/*lPixel*/,/*{|| code-block de impressao }*/,,,"RIGHT")
TRCell():New(oSection1,"TIT_PER" ,     ,CRLF+"--------"+CRLF+"%"	,"@E 999.99",8,/*lPixel*/,/*{|| code-block de impressao }*/,,,"RIGHT")

TRCell():New(oSection1,"DEP_MAS" ,     ,CRLF+"--------"+CRLF+"Masc",cPicQuan,8,/*lPixel*/,/*{|| code-block de impressao }*/,,,"RIGHT")
TRCell():New(oSection1,"DEP_FEM" ,     ,"DEPEN"+CRLF+"---DENTE"+CRLF+"Fem"	,cPicQuan,8,/*lPixel*/,/*{|| code-block de impressao }*/,,,"RIGHT")
TRCell():New(oSection1,"DEP_TOT" ,     ,CRLF+"--------"+CRLF+"Total",cPicQuan,8,/*lPixel*/,/*{|| code-block de impressao }*/,,,"RIGHT")
TRCell():New(oSection1,"DEP_PER" ,     ,CRLF+"--------"+CRLF+"%"	,"@E 999.99",8,/*lPixel*/,/*{|| code-block de impressao }*/,,,"RIGHT")

TRCell():New(oSection1,"AGR_MAS" ,     ,CRLF+"--------"+CRLF+"Masc",cPicQuan,8,/*lPixel*/,/*{|| code-block de impressao }*/,,,"RIGHT")
TRCell():New(oSection1,"AGR_FEM" ,     ,CRLF+"AGREGADO"+CRLF+"Fem"	,cPicQuan,8,/*lPixel*/,/*{|| code-block de impressao }*/,,,"RIGHT")
TRCell():New(oSection1,"AGR_TOT" ,     ,CRLF+"--------"+CRLF+"Total",cPicQuan,8,/*lPixel*/,/*{|| code-block de impressao }*/,,,"RIGHT")
TRCell():New(oSection1,"AGR_PER" ,     ,CRLF+"--------"+CRLF+"%"	,"@E 999.99",8,/*lPixel*/,/*{|| code-block de impressao }*/,,,"RIGHT")

TRCell():New(oSection1,"RES_MAS" ,     ,CRLF+"--------"+CRLF+"Masc",cPicQuan,8,/*lPixel*/,/*{|| code-block de impressao }*/,,,"RIGHT")
TRCell():New(oSection1,"RES_FEM" ,     ,CRLF+"--RESUMO"+CRLF+"Fem"	,cPicQuan,8,/*lPixel*/,/*{|| code-block de impressao }*/,,,"RIGHT")
TRCell():New(oSection1,"RES_TOT" ,     ,CRLF+"GERAL---"+CRLF+"Total",cPicQuan,8,/*lPixel*/,/*{|| code-block de impressao }*/,,,"RIGHT")
TRCell():New(oSection1,"RES_PER" ,     ,CRLF+"--------"+CRLF+"%"	,"@E 999.99",8,/*lPixel*/,/*{|| code-block de impressao }*/,,,"RIGHT")

oSection2:= TRSection():New(oSection1,"Categoria",{"BA1"},/*aOrdem*/)
oSection2:SetLineStyle()
oSection2:SetNoFilter("BA1")
oSection2:SetCharSeparator("")

TRCell():New(oSection2,"DataIni"   ," ","Periodo De "	 ,  ,8,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oSection2,"DataAte"   ," ","Ate "/*Titulo*/,  ,8,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oSection2,"EmpDe"     ," ","- Empresa De " ,  ,4,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oSection2,"EmpAte"    ," ","Ate "/*Titulo*/,  ,4,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oSection2,"ProDe"     ," ","- Produto De " ,  ,4,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oSection2,"ProAte"    ," ","Ate "/*Titulo*/,  ,4,/*lPixel*/,/*{|| code-block de impressao }*/)

TRFunction():New(oSection1:Cell("TIT_AGE") ,NIL,"ONPRINT",/*Break*/,,/*Picture*/,{|| nQtdIdaT }/*uFormula*/,.F.,.T.) //"Total Geral
TRFunction():New(oSection1:Cell("TIT_MAS") ,NIL,"SUM",/*Break*/,,cPicTot/*Picture*/,/*uFormula*/,.F.,.T.) //"Total Geral
TRFunction():New(oSection1:Cell("TIT_FEM") ,NIL,"SUM",/*Break*/,,cPicTot/*Picture*/,/*uFormula*/,.F.,.T.) //"Total Geral
TRFunction():New(oSection1:Cell("TIT_TOT") ,NIL,"SUM",/*Break*/,,cPicTot/*Picture*/,/*uFormula*/,.F.,.T.) //"Total Geral
TRFunction():New(oSection1:Cell("TIT_PER") ,NIL,"ONPRINT",/*Break*/,,"@E 999.99"/*Picture*/,{|| 100 }/*uFormula*/,.F.,.T.) //"Total Geral
TRFunction():New(oSection1:Cell("DEP_MAS") ,NIL,"SUM",/*Break*/,,cPicTot/*Picture*/,/*uFormula*/,.F.,.T.) //"Total Geral
TRFunction():New(oSection1:Cell("DEP_FEM") ,NIL,"SUM",/*Break*/,,cPicTot/*Picture*/,/*uFormula*/,.F.,.T.) //"Total Geral
TRFunction():New(oSection1:Cell("DEP_TOT") ,NIL,"SUM",/*Break*/,,cPicTot/*Picture*/,/*uFormula*/,.F.,.T.) //"Total Geral
TRFunction():New(oSection1:Cell("DEP_PER") ,NIL,"ONPRINT",/*Break*/,,"@E 999.99"/*Picture*/,{|| 100 }/*uFormula*/,.F.,.T.) //"Total Geral
TRFunction():New(oSection1:Cell("AGR_MAS") ,NIL,"SUM",/*Break*/,,cPicTot/*Picture*/,/*uFormula*/,.F.,.T.) //"Total Geral
TRFunction():New(oSection1:Cell("AGR_FEM") ,NIL,"SUM",/*Break*/,,cPicTot/*Picture*/,/*uFormula*/,.F.,.T.) //"Total Geral
TRFunction():New(oSection1:Cell("AGR_TOT") ,NIL,"SUM",/*Break*/,,cPicTot/*Picture*/,/*uFormula*/,.F.,.T.) //"Total Geral
TRFunction():New(oSection1:Cell("AGR_PER") ,NIL,"ONPRINT",/*Break*/,,"@E 999.99"/*Picture*/,{|| 100 }/*uFormula*/,.F.,.T.) //"Total Geral
TRFunction():New(oSection1:Cell("RES_MAS") ,NIL,"SUM",/*Break*/,,cPicTot/*Picture*/,/*uFormula*/,.F.,.T.) //"Total Geral
TRFunction():New(oSection1:Cell("RES_FEM") ,NIL,"SUM",/*Break*/,,cPicTot/*Picture*/,/*uFormula*/,.F.,.T.) //"Total Geral
TRFunction():New(oSection1:Cell("RES_TOT") ,NIL,"SUM",/*Break*/,,cPicTot/*Picture*/,/*uFormula*/,.F.,.T.) //"Total Geral
TRFunction():New(oSection1:Cell("RES_PER") ,NIL,"ONPRINT",/*Break*/,,"@E 999.99"/*Picture*/,{|| 100 }/*uFormula*/,.F.,.T.) //"Total Geral

oMediaPon := TRSection():New( oReport,"Media Ponderada",,, .F., .F. )
TRCell():New( oMediaPon,"MEDIAPON",, STR0019,/*Picture*/,12,/*lPixel*/,/*{|| code-block de impressao }*/)
oMediaPon:SetLineStyle()

Return(oReport)

/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁPrograma  ЁReportPrinЁ Autor Ё Ricardo Berti         ЁData  Ё02/10/2008Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescricao ЁEstatistica de usuarios por idade x grau de parentesco	  Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁRetorno   ЁNenhum                                                      Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁParametrosЁExpO1: Objeto Report do RelatСrio                           Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Static Function ReportPrint(oReport,nQtdIdat)

Local oSection1 := oReport:Section(1) 
Local oSection2 := oReport:Section(1):Section(1)
Local oMediaPon := oReport:Section(2)
Local nMediaPon	  :=0
Local cOpeDe  	:= Mv_Par01
Local cOpeAte	:= Mv_Par02
Local cConDe	:= Mv_Par05
Local cConAte	:= Mv_Par06
Local cSubDe	:= Mv_Par07
Local cSubAte	:= Mv_Par08
Local nTipo		:= Mv_Par13	
Local cAno		:= Mv_Par14	
Local cMes		:= Mv_Par15	
Local nConsInt	:= Mv_Par16
Local cMunDe	:= Mv_Par17
Local cMunAte	:= Mv_Par18
LOCAL nI
LOCAL cSQL
LOCAL nIdade
LOCAL cCodPro
LOCAL cTipint
LOCAL nQtdTitM	:= 0
LOCAL nQtdTitTM	:= 0
LOCAL nQtdTitF	:= 0
LOCAL nQtdTitTF	:= 0
LOCAL nQtdDepM	:= 0
LOCAL nQtdDepTM	:= 0
LOCAL nQtdDepF	:= 0
LOCAL nQtdDepTF	:= 0
LOCAL nQtdAgrM	:= 0
LOCAL nQtdAgrTM	:= 0
LOCAL nQtdAgrF	:= 0
LOCAL nQtdAgrTF	:= 0
LOCAL nValor    := 1
LOCAL nTotTitM	:= 0
LOCAL nTotTitF	:= 0
LOCAL nTotDepM	:= 0
LOCAL nTotDepF	:= 0
LOCAL nTotAgrM	:= 0
LOCAL nTotAgrF	:= 0
LOCAL aMat		:= {}      
LOCAL aUsuarios := {}
LOCAL aRetMen   := {}
Local cPicVal   := "@E 9,999,999.99"
Local nTamVal	:= 12

cProDe	:= Mv_Par09
cProAte	:= Mv_Par10
dDataDe	:= Mv_Par11
dDataAte:= Mv_Par12	
cEmpDe	:= Mv_Par03
cEmpAte	:= Mv_Par04

If nTipo == 2 // Mensalidade
	oReport:SetLandscape() 
	oReport:SetTitle(STR0031)   
	oSection1:Cell("TIT_MAS"):SetPicture(cPicVal)
	oSection1:Cell("TIT_MAS"):SetPicture(cPicVal)
	oSection1:Cell("TIT_FEM"):SetPicture(cPicVal)
	oSection1:Cell("TIT_TOT"):SetPicture(cPicVal)
	oSection1:Cell("DEP_MAS"):SetPicture(cPicVal)
	oSection1:Cell("DEP_FEM"):SetPicture(cPicVal)
	oSection1:Cell("DEP_TOT"):SetPicture(cPicVal)
	oSection1:Cell("AGR_MAS"):SetPicture(cPicVal)
	oSection1:Cell("AGR_FEM"):SetPicture(cPicVal)
	oSection1:Cell("AGR_TOT"):SetPicture(cPicVal)
	oSection1:Cell("RES_MAS"):SetPicture(cPicVal)
	oSection1:Cell("RES_FEM"):SetPicture(cPicVal)
	oSection1:Cell("RES_TOT"):SetPicture(cPicVal)
	oSection1:Cell("TIT_MAS"):SetSize(nTamVal)
	oSection1:Cell("TIT_FEM"):SetSize(nTamVal)
	oSection1:Cell("TIT_TOT"):SetSize(nTamVal)
	oSection1:Cell("DEP_MAS"):SetSize(nTamVal)
	oSection1:Cell("DEP_FEM"):SetSize(nTamVal)
	oSection1:Cell("DEP_TOT"):SetSize(nTamVal)
	oSection1:Cell("AGR_MAS"):SetSize(nTamVal)
	oSection1:Cell("AGR_FEM"):SetSize(nTamVal)
	oSection1:Cell("AGR_TOT"):SetSize(nTamVal)
	oSection1:Cell("RES_MAS"):SetSize(nTamVal)
	oSection1:Cell("RES_FEM"):SetSize(nTamVal)
	oSection1:Cell("RES_TOT"):SetSize(nTamVal)
EndIf

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Faz filtro no arquivo...                                                 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды                                                    
cSQL := " SELECT BA3_CODINT,BA3_CODEMP, BA3_CONEMP , BA3_VERCON, BA3_MATRIC,BA3_CODPLA,BA3_FORPAG,BA1_TIPREG,BA1_DIGITO,BA1_CODPLA,BA1_DATNAS,BA1_TIPUSU,BA1_SEXO   "
cSQL += " FROM "+RetSQLName("BA3")+", "+RetSQLName("BA1")
cSQL += " WHERE BA3_CODINT BETWEEN '"+cOpeDe+"' AND '"+cOpeAte+"' "
cSQL += "   AND BA3_CODEMP BETWEEN '"+cEmpDe+"' AND '"+cEmpAte+"' "
cSQL += "   AND BA3_CONEMP BETWEEN '"+cConDe+"' AND '"+cConAte+"' "
cSQL += "   AND BA3_SUBCON BETWEEN '"+cSubDe+"' AND '"+cSubAte+"' "
cSQL += "   AND BA3_MOTBLO = '' "
cSQL += "   AND "+RetSQLName("BA3")+".D_E_L_E_T_ = ' ' "

cSQL += "   AND BA1_CODINT = BA3_CODINT "
cSQL += "   AND BA1_CODEMP = BA3_CODEMP "
cSQL += "   AND BA1_CONEMP = BA3_CONEMP "
cSQL += "   AND BA1_SUBCON = BA3_SUBCON "
cSQL += "   AND BA1_MATRIC = BA3_MATRIC "
cSQL += "   AND BA1_DATINC BETWEEN '"+DtoS(dDataDe)+"' AND '"+DtoS(dDataAte)+"' "
cSQL += "   AND BA1_CODMUN BETWEEN '"+cMunDe+"' AND '"+cMunAte+"' "
cSQL += "   AND BA1_MOTBLO = '' "   
cSQL += "   AND "+RetSQLName("BA1")+".D_E_L_E_T_ = ' ' " 
cSQL += " ORDER BY BA1_DATNAS DESC "
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Processa																 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
PLSQuery(cSQL,"TRB")   
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Checa se tem registro													 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If TRB->( Eof() )
   MsgInfo(STR0007)
   TRB->(DbCloseArea())
   Return
EndIf

oReport:SetMeter(BA3->(LastRec()))		
TRB->( DbGotop() )
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Atualiza variaveis													     Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
nIdade := Calc_Idade(dDataBase,TRB->BA1_DATNAS)
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Inicio do calculo do relatorio                                           Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
While !oReport:Cancel() .And. TRB->(!Eof()) 
	
	  If oReport:Cancel()
	     Exit
	  EndIf

	  oReport:IncMeter()
	  //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	  //Ё Verifica Contrato de Intercambio		 Ё
	  //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	  If nConsInt = 2
	  	 cTipInt := Posicione("BT5",1,xFilial("BT5")+TRB->(BA3_CODINT+BA3_CODEMP+BA3_CONEMP+BA3_VERCON),"BT5_INTERC")
	  	 If !Empty(cTipInt) .And.;
	  	    cTipInt = "1"
	  	    TRB->(DbSkip())
	  	    Loop	  	 
	  	 EndIf
	  EndIf 	  
 	  //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
      //Ё Checa Produto														 Ё
      //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
      cCodPro := If( Empty(TRB->BA1_CODPLA),TRB->BA3_CODPLA,TRB->BA1_CODPLA )
   	  //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	  //Ё Se e o produto esta na faixa											   Ё
	  //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	  If cCodPro < cProDe .Or. cCodPro > cProAte
    	 //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		 //Ё Proximo																  Ё
		 //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	     TRB->( DbSkip() )
	     //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	     //Ё Volta																	  Ё
	     //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	     Loop
	  EndIf                          
   	  //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	  //Ё Se for por valor														   Ё
	  //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	  If nTipo == 2
	   	 //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		 //Ё Matriz do Usuarios para pegar o valor da mensalidade				      Ё
		 //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		 aUsuarios := PLSLOADUSR(TRB->BA3_CODINT,TRB->BA3_CODEMP,TRB->BA3_MATRIC,cAno,cMes,TRB->BA1_TIPREG,.T.)	  
	   	 //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		 //Ё Checa se carregou dados do usuario										  Ё
		 //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		 If Len(aUsuarios) == 0
  		    AaDd(aCritica,{STR0036,TransForm(TRB->(BA3_CODINT+BA3_CODEMP+BA3_MATRIC+BA1_TIPREG+BA1_DIGITO),"@R !!!!.!!!!.!!!!!!.!!-!") } ) 
		    //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		    //Ё Proximo																     Ё
		    //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	        TRB->( DbSkip() )
            Loop
		 EndIf
	   	 //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		 //Ё Retorna o valor da mensalidade										   	  Ё
		 //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		 aRetMen := PLSVLRFAI(TRB->(BA3_CODINT+BA3_CODEMP+BA3_MATRIC),cAno,cMes,TRB->BA3_FORPAG,aUsuarios,.T.,,)	  
	   	 //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		 //Ё Se nao achou o valor da mensalidade pula o usuario						  Ё
		 //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		 If Len(aRetMen) > 0
			nValor := aRetMen[1,2]
		 Else
		    AaDd(aCritica,{STR0037,TransForm(TRB->(BA3_CODINT+BA3_CODEMP+BA3_MATRIC+BA1_TIPREG+BA1_DIGITO),"@R !!!!.!!!!.!!!!!!.!!-!")} ) 
		    //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		    //Ё Proximo																     Ё
		    //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	        TRB->( DbSkip() )
            Loop
		 EndIf	    
	  EndIf	  
	  //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	  //Ё While Idade x Tipo de Usuarios x Sexo									   Ё
	  //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
      While !oReport:Cancel() .And. !TRB->( Eof() ) .And. nIdade == Calc_Idade(dDataBase,TRB->BA1_DATNAS) 
		  Do Case 
			   Case TRB->BA1_TIPUSU == 'T'
			        If TRB->BA1_SEXO == '1'
				        nQtdTitM  := nQtdTitM  + nValor
				        nQtdTitTM := nQtdTitTM + nValor
				        nTotTitM++
				    Else 
				        nQtdTitF  := nQtdTitF  + nValor
				        nQtdTitTF := nQtdTitTF + nValor
				        nTotTitF++
				    EndIf    
			   Case TRB->BA1_TIPUSU == 'D'
			        If TRB->BA1_SEXO == '1'
				        nQtdDepM  := nQtdDepM  + nValor
				        nQtdDepTM := nQtdDepTM + nValor
				        nTotDepM++
				    Else 
				        nQtdDepF  := nQtdDepF  + nValor
				        nQtdDepTF := nQtdDepTF + nValor
				        nTotDepF++
				    EndIf    
			   OtherWise 
			        If TRB->BA1_SEXO == '1'
				        nQtdAgrM  := nQtdAgrM  + nValor
				        nQtdAgrTM := nQtdAgrTM + nValor
				        nTotAgrM++
				    Else 
				        nQtdAgrF  := nQtdAgrF  + nValor
				        nQtdAgrTF := nQtdAgrTF + nValor
				        nTotAgrF++
				    EndIf    
		  EndCase			
 		  //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		  //Ё Proximo																   Ё
		  //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
    	  TRB->( DbSkip() )
      EndDo                                
      //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
   	  //Ё Alimenta Matriz												 Ё
      //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды        
      AaDd(aMat,{nIdade,nQtdTitM,nQtdTitF,nQtdDepM,nQtdDepF,nQtdAgrM,nQtdAgrF} )
      //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	  //Ё Quantidade Total de Idade										 Ё
	  //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды        
	  If nTipo = 2
		  nQtdIdaT ++
	  Else	  
		  nQtdIdaT += Iif(nIdade = 0,1*((nTotTitM+nTotDepM+nTotAgrM)+(nTotTitF+nTotDepF+nTotAgrF)),;
	                  nIdade*((nTotTitM+nTotDepM+nTotAgrM)+(nTotTitF+nTotDepF+nTotAgrF)))	                  
	  EndIf
      //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	  //Ё Atualiza variaveis													   Ё
	  //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	  nIdade    := Calc_Idade(dDataBase,TRB->BA1_DATNAS)
	  nQtdTitM  := 0
	  nQtdTitF  := 0
	  nQtdDepM  := 0
	  nQtdDepF  := 0
	  nQtdAgrM  := 0
	  nQtdAgrF  := 0
	  nTotTitM	:= 0
      nTotTitF	:= 0
	  nTotDepM	:= 0
	  nTotDepF	:= 0
	  nTotAgrM	:= 0
	  nTotAgrF	:= 0
EndDo          

//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Sempre executa no inicio da pagina o CodeBlock com o PrintLine da Secao 2				Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
oReport:onPageBreak( { || oSection2:Init(),;
		oSection2:Cell("DataIni"):SetValue(DtoC(dDataDe)),;
		oSection2:Cell("DataAte"):SetValue(DtoC(dDataAte)),;
		oSection2:Cell("EmpDe"  ):SetValue(cEmpDe),;
		oSection2:Cell("EmpAte" ):SetValue(cEmpAte),;
		oSection2:Cell("ProDe"  ):SetValue(cProDe),;
		oSection2:Cell("ProAte" ):SetValue(cProAte),;
		oSection2:PrintLine(), 	oReport:FatLine()  })

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Inicio impressao relatorio							   		   Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды        
oSection1:Init()
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Media														   Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды        
If nTipo = 2
	nMediaPon := ((nQtdTitTF+nQtdDepTF+nQtdAgrTF)+(nQtdTitTM+nQtdDepTM+nQtdAgrTM)) / nQtdIdaT
	oMediaPon:Cell("MEDIAPON"):SetTitle(STR0030)
Else
	nMediaPon := nQtdIdaT / ((nQtdTitTF+nQtdDepTF+nQtdAgrTF)+(nQtdTitTM+nQtdDepTM+nQtdAgrTM))
EndIf
oMediaPon:Cell("MEDIAPON"):SetPicture(cPicVal)
oMediaPon:Cell("MEDIAPON"):SetBlock( { || nMediaPon } )
oMediaPon:Init()
oMediaPon:PrintLine()
oReport:ThinLine()
oMediaPon:Finish()

For nI := 1 To Len(aMat)
    //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
   	//Ё Imprime	detalhe												   Ё
    //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды        
	oSection1:Cell("TIT_AGE"):SetValue(aMat[nI,1])

	oSection1:Cell("TIT_MAS"):SetValue(aMat[nI,2])
	oSection1:Cell("TIT_FEM"):SetValue(aMat[nI,3])
	oSection1:Cell("TIT_TOT"):SetValue(aMat[nI,2]+aMat[nI,3])
	oSection1:Cell("TIT_PER"):SetValue(((aMat[nI,2]+aMat[nI,3]) / (nQtdTitTM+nQtdTitTF) * 100))

	oSection1:Cell("DEP_MAS"):SetValue(aMat[nI,4])
	oSection1:Cell("DEP_FEM"):SetValue(aMat[nI,5])
	oSection1:Cell("DEP_TOT"):SetValue(aMat[nI,4]+aMat[nI,5])
	oSection1:Cell("DEP_PER"):SetValue(((aMat[nI,4]+aMat[nI,5]) / (nQtdDepTM+nQtdDepTF) * 100))

	oSection1:Cell("AGR_MAS"):SetValue(aMat[nI,6])
	oSection1:Cell("AGR_FEM"):SetValue(aMat[nI,7])
	oSection1:Cell("AGR_TOT"):SetValue(aMat[nI,6]+aMat[nI,7])
	oSection1:Cell("AGR_PER"):SetValue(((aMat[nI,6]+aMat[nI,7]) / (nQtdAgrTM+nQtdAgrTF) * 100))

	oSection1:Cell("RES_MAS"):SetValue(aMat[nI,2]+aMat[nI,4]+aMat[nI,6])
	oSection1:Cell("RES_FEM"):SetValue(aMat[nI,3]+aMat[nI,5]+aMat[nI,7])
	oSection1:Cell("RES_TOT"):SetValue((aMat[nI,2]+aMat[nI,4]+aMat[nI,6])+(aMat[nI,3]+aMat[nI,5]+aMat[nI,7]))
	oSection1:Cell("RES_PER"):SetValue(((aMat[nI,2]+aMat[nI,4]+aMat[nI,6]+aMat[nI,3]+aMat[nI,5]+aMat[nI,7]) / (nQtdTitTM+nQtdTitTF+nQtdDepTM+nQtdDepTF+nQtdAgrTM+nQtdAgrTF) ) * 100)

	oSection1:PrintLine()
	
Next
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fecha secao e arquivo...                                           Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
oSection1:Finish()
TRB->( DbCloseArea() )

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fim do Relat╒rio                                                         Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Return


/*/
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбдддддддддбдддддддбддддддддддддддддддддддддбддддддбдддддддддд©╠╠╠
╠╠ЁFuncao    ЁPLSR453R3Ё Autor Ё Alexander Santos       Ё Data Ё 15.03.06 Ё╠╠╠
╠╠цддддддддддедддддддддадддддддаддддддддддддддддддддддддаддддддадддддддддд╢╠╠╠
╠╠ЁDescricao ЁEstatistica de usuarios por idade x grau de parentesco	  Ё╠╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠╠
╠╠ЁSintaxe   Ё PLSR453                                                    Ё╠╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠╠
╠╠Ё Uso      Ё Advanced Protheus                                          Ё╠╠╠
╠╠цддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠╠
╠╠Ё Alteracoes desde sua construcao inicial                               Ё╠╠╠
╠╠цддддддддддбддддддбдддддддддддддбддддддддддддддддддддддддддддддддддддддд╢╠╠╠
╠╠Ё Data     Ё BOPS Ё Programador Ё Breve Descricao                       Ё╠╠╠
╠╠цддддддддддеддддддедддддддддддддеддддддддддддддддддддддддддддддддддддддд╢╠╠╠
╠╠Ё			 Ё      Ё  			  Ё 						              Ё╠╠╠
╠╠юддддддддддаддддддадддддддддддддаддддддддддддддддддддддддддддддддддддддды╠╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Define nome da funcao                                                    Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Function PLSR453R3()

LOCAL cOpeDe
LOCAL cOpeAte
LOCAL cEmpDe
LOCAL cEmpAte
LOCAL cConDe
LOCAL cConAte
LOCAL cSubDe
LOCAL cSubAte
LOCAL cProDe
LOCAL cProAte
LOCAL dDataDe
LOCAL dDataAte
LOCAL nTipo
LOCAL cAno
LOCAL cMes

PRIVATE aResumo		:= {}
PRIVATE pMoeda      := "@E 999.99"
PRIVATE pMoeda1     := "@E 9999.99"
PRIVATE pMoeda2     := "@E 9,999,999.99"
PRIVATE nQtdLin     := 64     
PRIVATE nLimite     := 132     
PRIVATE cTamanho    := "M"     
PRIVATE cDesc1      := ""
PRIVATE cDesc2      := "" 
PRIVATE cDesc3      := ""
PRIVATE cAlias      := "BA1"
PRIVATE nLi         := 1   
PRIVATE m_pag       := 1    
PRIVATE lCompres    := .F. 
PRIVATE lDicion     := .F. 
PRIVATE lFiltro     := .T. 
PRIVATE lCrystal    := .F. 
PRIVATE aOrderns    := {} 
PRIVATE lAbortPrint := .F.
PRIVATE nColuna     := 01 
PRIVATE aLinha      := {}
PRIVATE cRel        := "PLSR453"
PRIVATE cTitulo     := STR0001      
PRIVATE cCabec1     := ""
PRIVATE cCabec2 	:= ""
PRIVATE aReturn     := { "", 1,"", 1, 1, 1, "",1 } 
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Testa ambiente do relatorio somente top...                               Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If ! PLSRelTop()
   Return
Endif    
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Atualiza SX1                                                             Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
CriaSX1(cPerg)

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Ajusta SX1                                                               Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
AjustaSX1()

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Chama SetPrint (padrao)                                                  Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cRel  := SetPrint(cAlias,cRel,cPerg,@cTitulo,cDesc1,cDesc2,cDesc3,lDicion,aOrderns,lCompres,cTamanho,{},lFiltro,lCrystal)
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Verifica se foi cancelada a operacao (padrao)                            Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If nLastKey  == 27 
   Return
Endif
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Busca os parametros...  Sai se o usuario clicar no X                     Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If Pergunte(cPerg,.F.)   
   Return 
Endif             
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Alimenta variaveis conforme parametros									 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cOpeDe  := Mv_Par01
cOpeAte	:= Mv_Par02
cEmpDe	:= Mv_Par03
cEmpAte	:= Mv_Par04
cConDe	:= Mv_Par05
cConAte	:= Mv_Par06
cSubDe	:= Mv_Par07
cSubAte	:= Mv_Par08
cProDe	:= Mv_Par09
cProAte	:= Mv_Par10
dDataDe	:= Mv_Par11
dDataAte:= Mv_Par12	
nTipo	:= Mv_Par13	
cAno	:= Mv_Par14	
cMes	:= Mv_Par15	
nConsInt:= Mv_Par16
cMunDe	:= Mv_Par17
cMunAte	:= Mv_Par18
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Se vor por mensalidade redimenciona o relatorio							 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If nTipo == 2
   nLimite  := 220     
   cTamanho := "G"     
   //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
   //Ё Emite relat╒rio                                                          Ё
   //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
   cTitulo := STR0031
Else
   //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
   //Ё Emite relat╒rio                                                          Ё
   //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
   cTitulo := STR0001
EndIf
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Verifica ano e mes quando for por valor mensalidade						 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If nTipo == 2 .And. Empty(cAno) .Or. Empty(cMes)
   MsgAlert(STR0035)
   Return
EndIf
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Configura impressora (padrao)                                            Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
SetDefault(aReturn,cAlias) 
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Cabecalho																 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cCabec1 := 	STR0002+STR0020+DtoC(dDataDe)+STR0003+DtoC(dDataAte)+STR0023+;
			STR0021+STR0020+cEmpDe+STR0003+cEmpAte+STR0023+;
			STR0024+STR0020+cProDe+STR0003+cProAte+STR0023
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Gerando																	 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
MsAguarde({|| RTRBImp(cOpeDe,cOpeAte,cEmpDe,cEmpAte,cConDe,cConAte,cSubDe,cSubAte,cProDe,cProAte,dDataDe,dDataAte,nTipo,cAno,cMes,nConsInt) },;
			  		  cTitulo, STR0004, .T.)
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fim da rotina                                                            Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Return
/*/
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠здддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁPrograma   Ё RTRBImp	 Ё Autor Ё Alexander Santos      Ё Data Ё 13.03.06 Ё╠╠
╠╠цдддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescricao  Ё Imprime detalhe do relatorio...                            Ё╠╠
╠╠юдддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
/*/
Static Function RTRBImp(cOpeDe,cOpeAte,cEmpDe,cEmpAte,cConDe,cConAte,cSubDe,cSubAte,cProDe,cProAte,dDataDe,dDataAte,nTipo,cAno,cMes,nConsInt)
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Define variaveis...                                                      Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
LOCAL nI
LOCAL cSQL
LOCAL nIdade
LOCAL cCodPro
LOCAL cComand
LOCAL cComple
LOCAL cComple1
LOCAL cTipint
LOCAL nMais		:= 0
LOCAL nMais1	:= 0
LOCAL nQtdTitM	:= 0
LOCAL nQtdTitTM	:= 0
LOCAL nQtdTitF	:= 0
LOCAL nQtdTitTF	:= 0
LOCAL nQtdDepM	:= 0
LOCAL nQtdDepTM	:= 0
LOCAL nQtdDepF	:= 0
LOCAL nQtdDepTF	:= 0
LOCAL nQtdAgrM	:= 0
LOCAL nQtdAgrTM	:= 0
LOCAL nQtdAgrF	:= 0
LOCAL nQtdAgrTF	:= 0
LOCAL nQtdIdaT 	:= 0
LOCAL nValor    := 1
LOCAL nTotTitM	:= 0
LOCAL nTotTitF	:= 0
LOCAL nTotDepM	:= 0
LOCAL nTotDepF	:= 0
LOCAL nTotAgrM	:= 0
LOCAL nTotAgrF	:= 0
LOCAL aMat		:= {}      
LOCAL aUsuarios := {}
LOCAL aRetMen   := {}
LOCAL aCritica  := {}
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Exibe mensagem...                                                        Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
MsProcTxt(STR0005)                                                                           
ProcessMessage()
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Faz filtro no arquivo...                                                 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды                                                    
cSQL := " SELECT BA3_CODINT,BA3_CODEMP, BA3_CONEMP , BA3_VERCON, BA3_MATRIC,BA3_CODPLA,BA3_FORPAG,BA1_TIPREG,BA1_DIGITO,BA1_CODPLA,BA1_DATNAS,BA1_TIPUSU,BA1_SEXO   "
cSQL += " FROM "+RetSQLName("BA3")+", "+RetSQLName("BA1")
cSQL += " WHERE BA3_CODINT BETWEEN '"+cOpeDe+"' AND '"+cOpeAte+"' "
cSQL += "   AND BA3_CODEMP BETWEEN '"+cEmpDe+"' AND '"+cEmpAte+"' "
cSQL += "   AND BA3_CONEMP BETWEEN '"+cConDe+"' AND '"+cConAte+"' "
cSQL += "   AND BA3_SUBCON BETWEEN '"+cSubDe+"' AND '"+cSubAte+"' "
cSQL += "   AND BA3_MOTBLO = '' "
cSQL += "   AND "+RetSQLName("BA3")+".D_E_L_E_T_ = ' ' "

cSQL += "   AND BA1_CODINT = BA3_CODINT "
cSQL += "   AND BA1_CODEMP = BA3_CODEMP "
cSQL += "   AND BA1_CONEMP = BA3_CONEMP "
cSQL += "   AND BA1_SUBCON = BA3_SUBCON "
cSQL += "   AND BA1_MATRIC = BA3_MATRIC "
cSQL += "   AND BA1_DATINC BETWEEN '"+DtoS(dDataDe)+"' AND '"+DtoS(dDataAte)+"' "
cSQL += "   AND BA1_CODMUN BETWEEN '"+cMunDe+"' AND '"+cMunAte+"' "
cSQL += "   AND BA1_MOTBLO = '' "   
cSQL += "   AND "+RetSQLName("BA1")+".D_E_L_E_T_ = ' ' " 
cSQL += " ORDER BY BA1_DATNAS DESC "
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Processa																 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
PLSQuery(cSQL,"TRB")   
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Checa se tem registro													 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If TRB->( Eof() )
   MsgInfo(STR0007)
   TRB->(DbCloseArea())
   Return
EndIf
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Primeiro																 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
TRB->( DbGotop() )
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Atualiza variaveis													     Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
nIdade := Calc_Idade(dDataBase,TRB->BA1_DATNAS)
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Inicio da impressao dos detalhes...                                      Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
While !TRB->( Eof() ) 
	  //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	  //Ё Verifica Contrato de Intercambio		 Ё
	  //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	  If nConsInt = 2
	  	 cTipInt := Posicione("BT5",1,xFilial("BT5")+TRB->(BA3_CODINT+BA3_CODEMP+BA3_CONEMP+BA3_VERCON),"BT5_INTERC")
	  	 If !Empty(cTipInt) .And.;
	  	    cTipInt = "1"
	  	    TRB->(DbSkip())
	  	    Loop	  	 
	  	 EndIf
	  EndIf 	  
 	  //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
      //Ё Exibe mensagem...                                                  Ё
      //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
      MsProcTXT(STR0008)
      ProcessMessage()
 	  //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
      //Ё Checa Produto														 Ё
      //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
      cCodPro := If( Empty(TRB->BA1_CODPLA),TRB->BA3_CODPLA,TRB->BA1_CODPLA )
   	  //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	  //Ё Se e o produto esta na faixa											   Ё
	  //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	  If cCodPro < cProDe .Or. cCodPro > cProAte
    	 //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		 //Ё Proximo																  Ё
		 //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	     TRB->( DbSkip() )
	     //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	     //Ё Volta																	  Ё
	     //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	     Loop
	  EndIf                          
   	  //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	  //Ё Se for por valor														   Ё
	  //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	  If nTipo == 2
	 	 //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	     //Ё Processando														Ё
	     //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	     MsProcTXT(STR0025)
	     ProcessMessage()
	   	 //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		 //Ё Matriz do Usuarios para pegar o valor da mensalidade				      Ё
		 //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		 aUsuarios := PLSLOADUSR(TRB->BA3_CODINT,TRB->BA3_CODEMP,TRB->BA3_MATRIC,cAno,cMes,TRB->BA1_TIPREG,.T.)	  
	   	 //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		 //Ё Checa se carregou dados do usuario										  Ё
		 //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		 If Len(aUsuarios) == 0
  		    AaDd(aCritica,{STR0036,TransForm(TRB->(BA3_CODINT+BA3_CODEMP+BA3_MATRIC+BA1_TIPREG+BA1_DIGITO),"@R !!!!.!!!!.!!!!!!.!!-!") } ) 
		    //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		    //Ё Proximo																     Ё
		    //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	        TRB->( DbSkip() )
		    //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		    //Ё Volta																	 Ё
		    //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
            Loop
		 EndIf
	   	 //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		 //Ё Retorna o valor da mensalidade										   	  Ё
		 //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		 aRetMen := PLSVLRFAI(TRB->(BA3_CODINT+BA3_CODEMP+BA3_MATRIC),cAno,cMes,TRB->BA3_FORPAG,aUsuarios,.T.,,)	  
	   	 //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		 //Ё Se nao achou o valor da mensalidade pula o usuario						  Ё
		 //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		 If Len(aRetMen) > 0
			nValor := aRetMen[1,2]
		 Else
		    AaDd(aCritica,{STR0037,TransForm(TRB->(BA3_CODINT+BA3_CODEMP+BA3_MATRIC+BA1_TIPREG+BA1_DIGITO),"@R !!!!.!!!!.!!!!!!.!!-!")} ) 
		    //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		    //Ё Proximo																     Ё
		    //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	        TRB->( DbSkip() )
		    //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		    //Ё Volta																	 Ё
		    //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
            Loop
		 EndIf	    
	     //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	     //Ё Para posicionar														  Ё
	     //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	 	 nMais  := 1
	 	 nMais1 := 78
	  EndIf	  
	  //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	  //Ё While Idade x Tipo de Usuarios x Sexo									   Ё
	  //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
      While !TRB->( Eof() ) .And. nIdade == Calc_Idade(dDataBase,TRB->BA1_DATNAS) 
			Do Case 
			   Case TRB->BA1_TIPUSU == 'T'
			        If TRB->BA1_SEXO == '1'
				        nQtdTitM  := nQtdTitM  + nValor
				        nQtdTitTM := nQtdTitTM + nValor
				        nTotTitM++
				    Else 
				        nQtdTitF  := nQtdTitF  + nValor
				        nQtdTitTF := nQtdTitTF + nValor
				        nTotTitF++
				    EndIf    
			   Case TRB->BA1_TIPUSU == 'D'
			        If TRB->BA1_SEXO == '1'
				        nQtdDepM  := nQtdDepM  + nValor
				        nQtdDepTM := nQtdDepTM + nValor
				        nTotDepM++
				    Else 
				        nQtdDepF  := nQtdDepF  + nValor
				        nQtdDepTF := nQtdDepTF + nValor
				        nTotDepF++
				    EndIf    
			   OtherWise 
			        If TRB->BA1_SEXO == '1'
				        nQtdAgrM  := nQtdAgrM  + nValor
				        nQtdAgrTM := nQtdAgrTM + nValor
				        nTotAgrM++
				    Else 
				        nQtdAgrF  := nQtdAgrF  + nValor
				        nQtdAgrTF := nQtdAgrTF + nValor
				        nTotAgrF++
				    EndIf    
			EndCase			
	  //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	  //Ё Proximo																   Ё
	  //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
      TRB->( DbSkip() )
      EndDo                                
      //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
   	  //Ё Alimenta Matriz												 Ё
      //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды        
      AaDd(aMat,{nIdade,nQtdTitM,nQtdTitF,nQtdDepM,nQtdDepF,nQtdAgrM,nQtdAgrF} )
      //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	  //Ё Quantidade Total de Idade										 Ё
	  //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды        
	  If nTipo = 2
	     nQtdIdaT ++
	  Else	  
		 nQtdIdaT += Iif(nIdade = 0,1*((nTotTitM+nTotDepM+nTotAgrM)+(nTotTitF+nTotDepF+nTotAgrF)),;
	                  nIdade*((nTotTitM+nTotDepM+nTotAgrM)+(nTotTitF+nTotDepF+nTotAgrF)))	                  
	   EndIf
      //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	  //Ё Atualiza variaveis													   Ё
	  //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	  nIdade    := Calc_Idade(dDataBase,TRB->BA1_DATNAS)
	  nQtdTitM  := 0
	  nQtdTitF  := 0
	  nQtdDepM  := 0
	  nQtdDepF  := 0
	  nQtdAgrM  := 0
	  nQtdAgrF  := 0
	  nTotTitM	:= 0
      nTotTitF	:= 0
	  nTotDepM	:= 0
	  nTotDepF	:= 0
	  nTotAgrM	:= 0
	  nTotAgrF	:= 0

EndDo          
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Prepara modelo												   Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды        
If nTipo == 1
   cComand := 'Str('
   cComple := ',5)'
   cComple1 := ',6)'
Else   
   cComand := 'TransForm('
   cComple := ',pMoeda2)'
   cComple1 := ',pMoeda2)'
EndIf   
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Processa Matriz										   		   Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды        
For nI := 1 To Len(aMat)
 	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
    //Ё Imprimir														   Ё
    //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
    MsProcTXT(STR0006)
    ProcessMessage()
    //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
    //Ё Imprime cabecalho...                                                     Ё
    //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
    If nLi > nQtdLin .Or. nLi == 1
       RTRBCabec(nTipo)
    Endif                 
    //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
   	//Ё Imprime														   Ё
    //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды        
	@ ++nLi,nColuna	 pSay Str(aMat[nI,1],5)					   														+Space(2)+;//Idade
			        	  &(cComand+Str(aMat[nI,2])+cComple)															+Space(2)+;//Titular Masculino
			        	  &(cComand+Str(aMat[nI,3])+cComple)															+Space(2)+;//Titular Feminino
			        	  &(cComand+Str(aMat[nI,2]+aMat[nI,3])+cComple)												+Space(2)+;//Total Titular Masculino/Feminino
			        	  TransForm( ( (aMat[nI,2]+aMat[nI,3]) / (nQtdTitTM+nQtdTitTF) * 100),pMoeda)					+Space(2)+;//Percentual Titular Masculino/Feminino
			        	  &(cComand+Str(aMat[nI,4])+cComple)			   												+Space(2)+;//Dependente Masculino
			        	  &(cComand+Str(aMat[nI,5])+cComple)															+Space(2)+;//Dependente Feminino
			        	  &(cComand+Str(aMat[nI,4]+aMat[nI,5])+cComple) 												+Space(2)+;//Total Dependente Masculino/Feminino
			        	  TransForm( ( (aMat[nI,4]+aMat[nI,5]) / (nQtdDepTM+nQtdDepTF) * 100),pMoeda)					+Space(2)+;//Percentual Dependente Masculino/Feminino
			        	  &(cComand+Str(aMat[nI,6])+cComple)			   												+Space(2)+;//Agregado Masculino
			        	  &(cComand+Str(aMat[nI,7])+cComple)														    +Space(2)+;//Agregado Feminino
			        	  &(cComand+Str(aMat[nI,6]+aMat[nI,7])+cComple) 												+Space(2)+;//Total Agregado Masculino/Feminino
			        	  TransForm( ( (aMat[nI,6]+aMat[nI,7]) / (nQtdAgrTM+nQtdAgrTF) * 100),pMoeda)					+Space(2)+;//Percentual Agregado Mascunilo/Feminino
			        	  &(cComand+Str(aMat[nI,2]+aMat[nI,4]+aMat[nI,6])+cComple)									+Space(2)+;//Resumo Masculino
			        	  &(cComand+Str(aMat[nI,3]+aMat[nI,5]+aMat[nI,7])+cComple)									+Space(2)+;//Resumo Feminino
			        	  &(cComand+Str((aMat[nI,2]+aMat[nI,4]+aMat[nI,6])+(aMat[nI,3]+aMat[nI,5]+aMat[nI,7]))+cComple)	+Space(2)+;//Total Resumo
			        	  TransForm( ( (aMat[nI,2]+aMat[nI,4]+aMat[nI,6]+aMat[nI,3]+aMat[nI,5]+aMat[nI,7]) / (nQtdTitTM+nQtdTitTF+nQtdDepTM+nQtdDepTF+nQtdAgrTM+nQtdAgrTF) ) * 100,pMoeda)//Percentual Resumo
Next
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Soma Linha													   Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды        
nLi++
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Imprime	Totais 												   Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды        
@ ++nLi,nColuna	 pSay STR0018
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Soma Linha													   Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды        
nLi++

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Imprime	Conteudo Totais 									   Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды        
@ ++nLi,nColuna	 pSay Str(nQtdIdaT,5)																			+Space(2)+;
		        	  &(cComand+Str(nQtdTitTM)+cComple)														   		+Space(2)+;//Titular Masculino
		        	  &(cComand+Str(nQtdTitTF)+cComple)																+Space(nMais+1)+;//Titular Feminino
		        	  &(cComand+Str( (nQtdTitTM+nQtdTitTF) )+cComple1)												+Space(2)+;//Total Titular Masculino/Feminino
		        	  TransForm(100,pMoeda)														   					+Space(2)+;//Percentual Titular Masculino/Feminino
		        	  &(cComand+Str(nQtdDepTM)+cComple)																+Space(nMais+1)+;//Dependente Masculino
		        	  &(cComand+Str(nQtdDepTF)+cComple)																+Space(2)+;//Dependente Feminino
		        	  &(cComand+Str( (nQtdDepTM+nQtdDepTF) )+cComple1)												+Space(2)+;//Total Dependente Masculino/Feminino
		        	  TransForm(100,pMoeda)														   					+Space(2)+;//Percentual Dependente Masculino/Feminino
		        	  &(cComand+Str(nQtdAgrTM)+cComple)																+Space(nMais+1)+;//Agregado Masculino
		        	  &(cComand+Str(nQtdAgrTF)+cComple)																+Space(2)+;//Agregado Feminino
		        	  &(cComand+Str( (nQtdAgrTM+nQtdAgrTF) )+cComple1)		   										+Space(2)+;//Total Agregado Masculino/Feminino
		        	  TransForm(100,pMoeda)																			+Space(2)+;//Percentual Agregado Mascunilo/Feminino
		        	  &(cComand+Str(nQtdTitTM+nQtdDepTM+nQtdAgrTM)+cComple) 										+Space(2)+;//Resumo Masculino
		        	  &(cComand+Str(nQtdTitTF+nQtdDepTF+nQtdAgrTF)+cComple)  										+Space(nMais+1)+;//Resumo Feminino
		        	  &(cComand+Str( (nQtdTitTM+nQtdDepTM+nQtdAgrTM)+(nQtdTitTF+nQtdDepTF+nQtdAgrTF) )+cComple1)	+Space(2)+;//Total Resumo
		        	  TransForm(100,pMoeda)																		//Percentual Resumo
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Soma Linha													   Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды        
nLi++
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Media														   Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды        
If nTipo = 2
	@ ++nLi,nColuna	 pSay Space(nMais1+76)+Iif(nTipo==1,STR0019,STR0030)+Space(3)+TransForm( ( ((nQtdTitTF+nQtdDepTF+nQtdAgrTF)+(nQtdTitTM+nQtdDepTM+nQtdAgrTM)) / nQtdIdaT   ),pMoeda1)
Else
	@ ++nLi,nColuna	 pSay Space(nMais1+76)+Iif(nTipo==1,STR0019,STR0030)+Space(3)+TransForm( ( nQtdIdaT / ((nQtdTitTF+nQtdDepTF+nQtdAgrTF)+(nQtdTitTM+nQtdDepTM+nQtdAgrTM))),pMoeda1)
EndIf
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Imprime rodape do relatorio...                                     Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Roda(0,space(10),cTamanho)
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fecha arquivo...                                                   Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
TRB->( DbCloseArea() )
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Libera															   Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If aReturn[5] == 1 
   Set Printer To
   Ourspool(cRel)
End                      
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Exibe criticas															 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If Len(aCritica) > 0
   PLSCRIGEN(aCritica,{ {OemtoAnsi(STR0032),"@C",200} , {OemtoAnsi(STR0033),"@C",70 } },STR0034) //"Critica do relatorio de usuarios por idade (Tipo - Mensalidade)"
EndIf
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fim do Relat╒rio                                                         Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Return
/*/
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠здддддддддддбдддддддддддбдддддддбддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁPrograma   Ё RTRBCabec Ё Autor Ё Alexander Santos     Ё Data Ё 13.03.06 Ё╠╠
╠╠цдддддддддддедддддддддддадддддддаддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescricao  Ё Imprime Cabecalho                                          Ё╠╠
╠╠юдддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
/*/
Static Function RTRBCabec(nTipo)      

LOCAL nMais := 0
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Imprime cabecalho...                                                     Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
nLi := Cabec(cTitulo,cCabec1,cCabec2,cRel,cTamanho,IIF(aReturn[4]==1,GetMv("MV_COMP"),GetMv("MV_NORM")))
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Monta linha cabecalho 1													 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If nTipo == 1                                    
	@ ++nLi,3 pSay	Space(7)+STR0014+Space(1)+STR0015+Space(1)+STR0016+Space(1)+STR0017
Else
	nMais := 7
	@ ++nLi,3 pSay	Space(7)+STR0026+Space(2)+STR0027+Space(2)+STR0028+Space(2)+STR0029
EndIf	
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Monta linha cabecalho 2													 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
@ ++nLi,3 pSay	STR0009	+Space(01)+;//Idade
				STR0010	+Space(nMais+3)+;//Masculino
			    STR0011	+Space(nMais+4)+;//Feminino
			    STR0012	+Space(nMais+4)+;//Total
			    STR0013	+Space(05)+;//%
			    STR0010	+Space(nMais+3)+;
			    STR0011 +Space(nMais+4)+;
			    STR0012	+Space(nMais+4)+;
			    STR0013	+Space(05)+;
			    STR0010	+Space(nMais+3)+;
			    STR0011	+Space(nMais+4)+;
			    STR0012	+Space(nMais+4)+;
			    STR0013	+Space(05)+;
			    STR0010	+Space(nMais+3)+;
			    STR0011	+Space(nMais+4)+;			
			    STR0012	+Space(nMais+4)+;
			    STR0013	
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё --------------															 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
@ ++nLi,0   pSay Replicate('_',Iif(nTipo = 2,220,132))
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Incremento																 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
nLi++
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fim da Rotina...                                                         Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Return                                                                       
/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFuncao    Ё CriaSX1  Ё Autor Ё Alexander Santos      Ё Data Ё 13.03.06 Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescricao Ё Atualiza perguntas                                         Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁSintaxe   Ё CriaSX1()                                                  Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Static Function CriaSX1(cPerg)
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Iniciliza variaveis                                                      Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
LOCAL aRegs	:=	{}
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Verifica versao do sistema												 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If PlsGetVersao() >= 8
	If  SX1->(msSeek(cPerg+Space(Len(SX1->X1_GRUPO)- Len(cPerg))+"01"))
		If Alltrim(SX1->X1_F3) == "B89" 
			   If SX1->(msSeek(cPerg+Space(Len(SX1->X1_GRUPO)- Len(cPerg))+"18"))
		           SX1->(RecLock("SX1",.F.))
	    	       SX1->(dbDelete())
	        	   SX1->(msUnLock())
	           Endif
	    Endif
	Endif
Endif
If  ! SX1->(msSeek(cPerg+Space(Len(SX1->X1_GRUPO)- Len(cPerg))+"18"))
    While .T.
       If  SX1->(MsSeek(cPerg))
           SX1->(RecLock("SX1",.F.))
           SX1->(DbDelete())
           SX1->(MsUnLock())
       Else
           Exit
       Endif
    Enddo
Endif
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Insere no Array															 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
AaDd(aRegs,{cPerg,"01","Operadora De		","","","mv_ch1","C",04,0,0	,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","",IIf(PlsGetVersao() >= 8,"B89PLS","B89")	,""})
AaDd(aRegs,{cPerg,"02","Operadora Ate		","","","mv_ch2","C",04,0,0	,"G","","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","",IIf(PlsGetVersao() >= 8,"B89PLS","B89")	,""})
Aadd(aRegs,{cPerg,"03","Grupo/Empresa De   	","","","mv_ch3","C",04,0,0	,"G","","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","",IIf(PlsGetVersao() >= 8,"B7APLS","BJL")	,""})
Aadd(aRegs,{cPerg,"04","Grupo/Empresa Ate  	","","","mv_ch4","C",04,0,0	,"G","","mv_par04","","","","","","","","","","","","","","","","","","","","","","","","",IIf(PlsGetVersao() >= 8,"B7APLS","BJL")	,""})
Aadd(aRegs,{cPerg,"05","Contrato De	   		","","","mv_ch5","C",12,0,0	,"G","","mv_par05","","","","","","","","","","","","","","","","","","","","","","","","",IIf(PlsGetVersao() >= 8,"B7BPLS","B7B")	,""})
Aadd(aRegs,{cPerg,"06","Contrato Ate		","","","mv_ch6","C",12,0,0	,"G","","mv_par06","","","","","","","","","","","","","","","","","","","","","","","","",IIf(PlsGetVersao() >= 8,"B7BPLS","B7B")	,""})
Aadd(aRegs,{cPerg,"07","Sub-Contrato De		","","","mv_ch7","C",09,0,0	,"G","","mv_par07","","","","","","","","","","","","","","","","","","","","","","","","",IIf(PlsGetVersao() >= 8,"B7CPLS","B7C")	,""})
Aadd(aRegs,{cPerg,"08","Sub-Contrato Ate	","","","mv_ch8","C",09,0,0	,"G","","mv_par08","","","","","","","","","","","","","","","","","","","","","","","","",IIf(PlsGetVersao() >= 8,"B7CPLS","B7C")	,""})
Aadd(aRegs,{cPerg,"09","Produto	De			","","","mv_ch9","C",04,0,0	,"G","","mv_par09","","","","","","","","","","","","","","","","","","","","","","","","",IIf(PlsGetVersao() >= 8,"B2DPLS","B2D")	,""})
Aadd(aRegs,{cPerg,"10","Produto	Ate			","","","mv_cha","C",04,0,0	,"G","","mv_par10","","","","","","","","","","","","","","","","","","","","","","","","",IIf(PlsGetVersao() >= 8,"B2DPLS","B2D")	,""})
AaDd(aRegs,{cPerg,"11","Data Inclusao De	","","","mv_chb","D",08,0,0	,"G","","mv_par11","","","","","","","","","","","","","","","","","","","","","","","","",""	,""})
AaDd(aRegs,{cPerg,"12","Data Inclusao Ate	","","","mv_chc","D",08,0,0	,"G","","mv_par12","","","","","","","","","","","","","","","","","","","","","","","","",""	,""})
aadd(aRegs,{cPerg,"13","Tipo do Relatorio	","","","mv_chd","N",01,0,0    ,"C","","mv_par13","UsuАrios","","","","","Valor Mensalid.","","","","","","","","","","","","","","","","","","","",""})
aadd(aRegs,{cPerg,"14","Ano					","","","mv_che","C",04,0,0	,"G","","mv_par14","","","","","","","","","","","","","","","","","","","","","","","","","",""})
aadd(aRegs,{cPerg,"15","Mes					","","","mv_chf","C",02,0,0	,"G","","mv_par15","","","","","","","","","","","","","","","","","","","","","","","","","",""})
aadd(aRegs,{cPerg,"16","Consid. Ctr. Int.	","","","mv_chg","N",01,0,0	,"C","","mv_par16","Sim","","","","","NЦo","","","","","","","","","","","","","","","","","","","",""})
aadd(aRegs,{cPerg,"17","Municipio De     	","","","mv_chh","C",07,0,0	    ,"G","","mv_par17","","","","","","","","","","","","","","","","","","","","","","","","",IIf(PlsGetVersao() >= 8,"B57PLS","B57")	,""})
aadd(aRegs,{cPerg,"18","Municipio Ate    	","","","mv_chi","C",07,0,0	    ,"G","","mv_par18","","","","","","","","","","","","","","","","","","","","","","","","",IIf(PlsGetVersao() >= 8,"B57PLS","B57")	,""})
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Atualiza SX1                                                             Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
PlsVldPerg(aRegs)
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fim da funcao                                                            Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Return

/*/
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠здддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠Ё Fun┤┘o    ЁAjustaSX1 Ё Autor Ё Julio C.Guerato       Ё Data Ё 18/03/10 Ё╠╠
╠╠цдддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠Ё Descri┤┘o |Ajusta SX1 com as consultas padrУes                         Ё╠╠
╠╠цдддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё Uso       Ё                                                            Ё╠╠
╠╠цдддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Static Function AjustaSX1()
Local cF3:="B7APLS"

SX1->(DbSetOrder(1))   

//Ajusta: Grupo Empresa: de
If SX1->(DbSeek(Padr(cPerg,Len(SX1->X1_GRUPO))+"03"))
    If SX1->X1_F3<>cF3
	    RecLock("SX1",.F.)
    	SX1->X1_F3:=cF3
	    SX1->(MsUnlock())
	EndIf
EndIf

//Ajusta: Grupo Empresa: ate
If SX1->(DbSeek(Padr(cPerg,Len(SX1->X1_GRUPO))+"04"))
    If SX1->X1_F3<>cF3
	    RecLock("SX1",.F.)
        SX1->X1_F3:=cF3
        SX1->(MsUnlock())
    EndIf
EndIf

Return
