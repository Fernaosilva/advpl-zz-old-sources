#INCLUDE "PROTHEUS.CH"
#INCLUDE "GAVR002.CH"
/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ GAVR002 ³ Autor ³Joeudo Santana Ferreira ³ Data ³10/08/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Relatorio de Sumario de Horas			                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAGAV                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
/*/   

Function GAVR002()
Local oReport
Private cPerg := "GVR002"       

If FindFunction("TRepInUse") .And. TRepInUse()
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Interface de impressao                                                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oReport:= ReportDef()
	oReport:PrintDialog()
Else
	GAVR002R3()
EndIf
Return  
                                      
                                                                 
/*     
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ ReportDef³Autor  ³Joeudo Santana Ferreira³Data  ³10/08/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Relatorio de Sumario de Horas			                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ nExp01: nReg = Registro posicionado do SC3 apartir Browse  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ oExpO1: Objeto do relatorio                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/                                                                         
Static Function ReportDef()
Local oReport 
Local oSection1    
Local oCell
Local cDesc1	:= STR0001 // "Este programa tem como objetivo imprimir relatorio "
Local cDesc2	:= STR0002 // "de acordo com os parametros informados pelo usuario."
Local cDesc3	:= STR0003 // "Relatório de Horas Trabalhadas"
Local cPict		:= " "
Local cTitle 	:= STR0003 // "Relatório de Horas Trabalhadas"

Pergunte(cPerg,.F.)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Criacao do componente de impressao                                      ³
//³                                                                        ³
//³TReport():New                                                           ³
//³ExpC1 : Nome do relatorio                                               ³
//³ExpC2 : Titulo                                                          ³
//³ExpC3 : Pergunte                                                        ³
//³ExpB4 : Bloco de codigo que sera executado na confirmacao da impressao  ³
//³ExpC5 : Descricao                                                       ³
//³                                                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oReport := TReport():New("GAVR002",cTitle,"GVR002",{|oReport| ReportPrint(oReport)},cDesc3+cPict+cDesc1+cDesc2) 
oReport:SetLandscape()  
oReport:HideParamPage() 
oReport:SetTotalInLine(.F.) 
oReport:SetTotalText(STR0004) // "TOTAL GERAL "
oReport:ShowHeader()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Criacao da secao utilizada pelo relatorio                               ³
//³                                                                        ³
//³TRSection():New                                                         ³
//³ExpO1 : Objeto TReport que a secao pertence                             ³
//³ExpC2 : Descricao da seçao                                              ³
//³ExpA3 : Array com as tabelas utilizadas pela secao. A primeira tabela   ³
//³        sera considerada como principal para a seção.                   ³
//³ExpA4 : Array com as Ordens do relatório                                ³
//³ExpL5 : Carrega campos do SX3 como celulas                              ³
//³        Default : False                                                 ³
//³ExpL6 : Carrega ordens do Sindex                                        ³
//³        Default : False                                                 ³
//³                                                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³                                                                        ³
//³                      Definicao das Secoes                              ³
//³                                                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Secao 01                                                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oSection1:= TRSection():New(oReport,STR0005 ,{"FSL"},/*aOrdem*/)  //"Horas Trabalhadas"

TRCell():New(oSection1,"FSL_ASSUNT","FSL",STR0006 /*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/) //"Assunto"
TRCell():New(oSection1,"DESCRI",,STR0007 /*Titulo*/,/*Picture*/,120,/*lPixel*/,/*{|| code-block de impressao }*/) // "Descrição"

oSection1:SetHeaderSection(.F.) //Nao imprime o cabeçalho da secao      



//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Secao 02                                                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

oSection2:= TRSection():New(oSection1,STR0005,{"FSL"},/*aOrdem*/)  //"Horas Trabalhadas"

TRCell():New(oSection2,"FSL_ASSUNT","FSL", /*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oSection2,"FSL_DATA","FSL",STR0008  /*Titulo*/,/*Picture*/,TamSx3("FSL_DATA")[1],/*lPixel*/,/*{|| code-block de impressao }*/) // "Data"
TRCell():New(oSection2,"FSL_TIMEK","FSL",STR0009 /*Titulo*/,/*Picture*/,TamSx3("FSL_TIMEK")[1],/*lPixel*/,/*{|| code-block de impressao }*/) // "Timek."
TRCell():New(oSection2,"FSA_NOME","FSA",STR0010 /*Titulo*/,/*Picture*/,TamSx3("FSA_NOME")[1],/*lPixel*/,/*{|| code-block de impressao }*/) // "Nome do Timekeeper"
TRCell():New(oSection2,"FSA_CATEG","FSA",STR0011 /*Titulo*/,/*Picture*/,TamSx3("FSA_CATEG")[1],/*lPixel*/,/*{|| code-block de impressao }*/) // "Cat."
TRCell():New(oSection2,"FSL_AREAPR","FSL",STR0012 /*Titulo*/,/*Picture*/,TamSx3("FSL_AREAPR")[1],/*lPixel*/,/*{|| code-block de impressao }*/) // "Prat."
TRCell():New(oSection2,"NARRAT",,STR0013 /*Titulo*/,/*Picture*/,50,/*lPixel*/,/*{|| code-block de impressao }*/) // "Narrativa"
TRCell():New(oSection2,"FSL_VLRUNI","FSL",STR0014 /*Titulo*/,Tm(0,17) ,TamSx3("FSL_VLRUNI")[1],/*lPixel*/,/*{|| code-block de impressao }*/) // "Valor Hora"
TRCell():New(oSection2,"HRCENT",,STR0015  /*Titulo*/,"@E 9999.99",10,/*lPixel*/,/*{|| code-block de impressao }*/) // "Hrs Apont."
TRCell():New(oSection2,"APONTAMENTOS",,STR0016 /*Titulo*/,Tm(0,17),17,/*lPixel*/,/*{|| code-block de impressao }*/) // "Valor do Apont."
TRCell():New(oSection2,"RET",,STR0017  /*Titulo*/,"@E 9999.99",7,/*lPixel*/,/*{|| code-block de impressao }*/) // "Hrs Retif"
TRCell():New(oSection2,"RETIFIC",,STR0018 /*Titulo*/,Tm(0,21),21,/*lPixel*/,/*{|| code-block de impressao }*/) // "Valor da Retif."
TRCell():New(oSection2,"VALORCOBR",,STR0019 /*Titulo*/,Tm(0,17),17,/*lPixel*/,/*{|| code-block de impressao }*/) // "Valor Cobrado"
TRCell():New(oSection2,"PREFAT","",STR0020 /*Titulo*/,/*Picture*/,TamSx3("FSP_NUMPFA")[1],/*lPixel*/,/*{|| code-block de impressao }*/) // "Pré-Fatura"
TRCell():New(oSection2,"FATURA","",STR0021 /*Titulo*/,/*Picture*/,TamSx3("FTR_NUMFAT")[1],/*lPixel*/,/*{|| code-block de impressao }*/) // "Fatura"
TRCell():New(oSection2,"CONT","","" /*Titulo*/,/*Picture*/,5,/*lPixel*/,/*{|| code-block de impressao }*/)

//Oculta as celulas
oSection2:Cell("FSL_ASSUNT"):Hide()                    

oSection2:SetHeaderSection() //Define o cabecalho da secao como padrao

oBreak:= TRBreak():New(oSection2, oSection2:Cell(1), STR0022)       //TOTAL DO ASSUNTO
TRFunction():New(oSection2:Cell("HRCENT"	),/* cID */,"SUM",oBreak,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.T./*lEndReport*/,.F./*lEndPage*/)
TRFunction():New(oSection2:Cell("APONTAMENTOS"	),/* cID */,"SUM",oBreak,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.T./*lEndReport*/,.F./*lEndPage*/)
TRFunction():New(oSection2:Cell("RET"	),/* cID */,"SUM",oBreak,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.T./*lEndReport*/,.F./*lEndPage*/)
TRFunction():New(oSection2:Cell("RETIFIC"	),/* cID */,"SUM",oBreak,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.T./*lEndReport*/,.F./*lEndPage*/)
TRFunction():New(oSection2:Cell("VALORCOBR"	),/* cID */,"SUM",oBreak,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.T./*lEndReport*/,.F./*lEndPage*/)



//TRFunction():New(oSection2:Cell("FSI_VLRTOT"),/* cID */,"SUM",oBreak,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.T./*lEndReport*/,.F./*lEndPage*/)
//Faz o alinhamento do cabecalho das celulas
//oSection2:Cell("HRCENT"):SetHeaderAlign("CENTER")
//oSection2:Cell("APONTAMENTOS"  ):SetHeaderAlign("CENTER")
//oSection2:Cell("RET"  ):SetHeaderAlign("CENTER")
//oSection2:Cell("RETIFIC"  ):SetHeaderAlign("CENTER")
//oSection2:Cell("VALORCOBR"  ):SetHeaderAlign("CENTER")



//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Secao 03                                                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

//oSection3 := TRSection():New(oSection2, "Totais por Assunto") //"Totais por Assunto"

//TRCell():New(oSection3,"TXTTOTAL"	,     ,"TOTAL" 	,								     , 48,/*lPixel*/,/*CodeBlock*/) //"Totais"	
//TRCell():New(oSection3,"FSL_DATA","FSL",STR0011  /*Titulo*/,/*Picture*/,TamSx3("FSL_DATA")[1],/*lPixel*/,/*{|| code-block de impressao }*/)
//TRCell():New(oSection3,"FSL_TIMEK","FSL",STR0012 /*Titulo*/,/*Picture*/,TamSx3("FSL_TIMEK")[1],/*lPixel*/,/*{|| code-block de impressao }*/)
//TRCell():New(oSection3,"FSA_NOME","FSA",STR0013 /*Titulo*/,/*Picture*/,TamSx3("FSA_NOME")[1],/*lPixel*/,/*{|| code-block de impressao }*/)
//TRCell():New(oSection3,"FSA_CATEG","FSA",STR0014 /*Titulo*/,/*Picture*/,TamSx3("FSA_CATEG")[1],/*lPixel*/,/*{|| code-block de impressao }*/)
//TRCell():New(oSection3,"FSL_AREAPR","FSL",STR0015 /*Titulo*/,/*Picture*/,TamSx3("FSL_AREAPR")[1],/*lPixel*/,/*{|| code-block de impressao }*/)
//TRCell():New(oSection3,"NARRAT",,STR0016 /*Titulo*/,/*Picture*/,50,/*lPixel*/,/*{|| code-block de impressao }*/)
//TRCell():New(oSection3,"FSL_VLRUNI","FSL",STR0017 /*Titulo*/,Tm(0,17) ,TamSx3("FSL_VLRUNI")[1],/*lPixel*/,/*{|| code-block de impressao }*/)
//TRCell():New(oSection3,"HRCENT",,STR0018  /*Titulo*/,"@E 9999.99",10,/*lPixel*/,/*{|| code-block de impressao }*/)
//TRCell():New(oSection3,"APONTAMENTOS",,STR0019 /*Titulo*/,Tm(0,21),21,/*lPixel*/,/*{|| code-block de impressao }*/)
//TRCell():New(oSection3,"RET",,STR0020  /*Titulo*/,"@E 9999.99",7,/*lPixel*/,/*{|| code-block de impressao }*/)
//TRCell():New(oSection3,"RETIFIC",,STR0021 /*Titulo*/,Tm(0,21),21,/*lPixel*/,/*{|| code-block de impressao }*/)
//TRCell():New(oSection3,"VALORCOBR",,STR0022 /*Titulo*/,Tm(0,17),17,/*lPixel*/,/*{|| code-block de impressao }*/)

//Oculta as celulas
//oSection3:Cell("FSA_NOME"):Hide()
//oSection3:Cell("FSA_CATEG"):Hide()
//oSection3:Cell("FSL_AREAPR"):Hide()
//oSection3:Cell("NARRAT"):Hide()   
//oSection3:Cell("FSL_VLRUNI"):Hide()

//Faz o alinhamento do cabecalho das celulas
//oSection3:Cell("HRCENT"):SetHeaderAlign("CENTER")
//oSection3:Cell("APONTAMENTOS"  ):SetHeaderAlign("CENTER")
//oSection3:Cell("RET"  ):SetHeaderAlign("CENTER")
//oSection3:Cell("RETIFIC"  ):SetHeaderAlign("CENTER")
//oSection3:Cell("VALORCOBR"  ):SetHeaderAlign("CENTER")


//oSection3:SetHeaderSection(.F.)	//Nao imprime o cabeçalho da secao

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Secao 04                                                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//oSection4 := TRSection():New(oSection3, "Total Geral") //"Totais/Filial"

//TRCell():New(oSection4,"TXTTOTAL"	,     , 	,								     , 20 ,/*lPixel*/,/*CodeBlock*/) //"Totais"	
//TRCell():New(oSection4,"FSL_DATA","FSL",STR0011  /*Titulo*/,/*Picture*/,TamSx3("FSL_DATA")[1],/*lPixel*/,/*{|| code-block de impressao }*/)
//TRCell():New(oSection4,"FSL_TIMEK","FSL",STR0012 /*Titulo*/,/*Picture*/,TamSx3("FSL_TIMEK")[1],/*lPixel*/,/*{|| code-block de impressao }*/)
//TRCell():New(oSection4,"FSA_NOME","FSA",STR0013 /*Titulo*/,/*Picture*/,TamSx3("FSA_NOME")[1],/*lPixel*/,/*{|| code-block de impressao }*/)
//TRCell():New(oSection4,"FSA_CATEG","FSA",STR0014 /*Titulo*/,/*Picture*/,TamSx3("FSA_CATEG")[1],/*lPixel*/,/*{|| code-block de impressao }*/)
//TRCell():New(oSection4,"FSL_AREAPR","FSL",STR0015 /*Titulo*/,/*Picture*/,TamSx3("FSL_AREAPR")[1],/*lPixel*/,/*{|| code-block de impressao }*/)
//TRCell():New(oSection4,"NARRAT",,STR0016 /*Titulo*/,/*Picture*/,50,/*lPixel*/,/*{|| code-block de impressao }*/)
//TRCell():New(oSection4,"FSL_VLRUNI","FSL",STR0017 /*Titulo*/, ,TamSx3("FSL_VLRUNI")[1],/*lPixel*/,/*{|| code-block de impressao }*/)
//TRCell():New(oSection4,"HRCENT",,STR0018  /*Titulo*/,"@E 999.99",12,/*lPixel*/,/*{|| code-block de impressao }*/)
//TRCell():New(oSection4,"APONTAMENTOS",,STR0019 /*Titulo*/,Tm(0,17),17,/*lPixel*/,/*{|| code-block de impressao }*/)
//TRCell():New(oSection4,"RET",,STR0020  /*Titulo*/,"@E 999.99",18,/*lPixel*/,/*{|| code-block de impressao }*/)
//TRCell():New(oSection4,"RETIFIC",,STR0021 /*Titulo*/,Tm(0,17),TamSx3("FSL_VLRUNI")[1],/*lPixel*/,/*{|| code-block de impressao }*/)
//TRCell():New(oSection4,"VALORCOBR",,STR0022 /*Titulo*/,Tm(0,17),TamSx3("FSL_VLRUNI")[1],/*lPixel*/,/*{|| code-block de impressao }*/)

//Oculta as celulas
//oSection4:Cell("FSL_DATA"):Hide()
//oSection4:Cell("FSL_TIMEK"):Hide()
//oSection4:Cell("FSA_NOME"):Hide()
//oSection4:Cell("FSA_CATEG"):Hide()
//oSection4:Cell("FSL_AREAPR"):Hide()
//oSection4:Cell("NARRAT"):Hide()   
//oSection4:Cell("FSL_VLRUNI"):Hide()

//oSection4:SetHeaderSection(.F.)	//Nao imprime o cabeçalho da secao 
                            

//TRFunction():New(oSection2:Cell("HRCENT"	),/* cID */,"SUM",,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.T./*lEndReport*/,.F./*lEndPage*/)
//TRFunction():New(oSection2:Cell("APONTAMENTOS"	),/* cID */,"SUM",,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.T./*lEndReport*/,.F./*lEndPage*/)
//TRFunction():New(oSection2:Cell("RET"	),/* cID */,"SUM",,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.T./*lEndReport*/,.F./*lEndPage*/)
//TRFunction():New(oSection2:Cell("RETIFIC"	),/* cID */,"SUM",,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.T./*lEndReport*/,.F./*lEndPage*/)
//TRFunction():New(oSection2:Cell("VALORCOBR"	),/* cID */,"SUM",,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.T./*lEndReport*/,.F./*lEndPage*/)
Return(oReport)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³ReportPrint ºAutor  |Joeudo Santana Ferreira º Data ³ 09/28/06 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Funcao para exibição dos dados utilizados no relatorio        º±±
±±º          ³ Imprime cabecalho e corpo.                                    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP8                                                           º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ReportPrint(oReport)
                                           
Local oSection1 := oReport:Section(1)
Local oSection2 := oReport:Section(1):Section(1) 
//Local oSection3 := oReport:Section(1):Section(1):Section(1)                        
//Local oSection4 := oReport:Section(1):Section(1):Section(1):Section(1)

//Local cPreFat	:= ""	
Local cAssunt	:= ""       
Local nHorRet   := 0
Local nValRet   := 0 
Local nValCob   := 0
Local mNarrat                    
//Local aArea		:= GetArea()      
Local nTot1		:=0
Local nTot2		:=0
Local nTot3		:=0
Local nTot4		:=0
Local nTot5		:=0
Local nTotG1	:=0
Local nTotG2	:=0
Local nTotG3	:=0
Local nTotG4	:=0
Local nTotG5	:=0
Local cTamSeq	:= Space(TamSX3("FSA_SEQ")[1])
Local cTamIDP	:=Space(TamSX3("FSL_IDPFAT")[1])
Local nRet 		:= 0                                               
Local aFatura	:= {}
Local cFilter 	:= "%%"
If !Empty(AllTrim(oReport:Section(1):GetSqlExp("FSL")))
	cFilter 	:= "%AND " + oReport:Section(1):GetSqlExp("FSL")+"%"
Endif	



If MV_PAR11 == 1
	// Em Aberto
	oSection1:BeginQuery()	
	BeginSql Alias 'QRYFSL'      	
		SELECT 
		FSL.* ,
		FSA.FSA_NOME, 
		FSA.FSA_CATEG,
		ISNULL(( SELECT DISTINCT FSP_NUMPFA FROM %table:FSP% FSP  WHERE FSP.FSP_FILIAL = %xFilial:FSP%  AND FSP.%NotDel%  AND  FSL.FSL_IDPFAT = FSP.FSP_IDPFAT  ),' ') PREFATURA 
		FROM %table:FSL% FSL , %table:FSA% FSA 
		WHERE FSL.FSL_FILIAL = %xfilial:FSL% 
		 AND  FSL.%NotDel%      
		 AND 	FSA.FSA_FILIAL = %xfilial:FSA%
		 AND  FSA.FSA_CODIGO = FSL.FSL_TIMEK 
		 AND  FSA.%NotDel% %Exp:cFilter%
		 AND  FSL_DATA BETWEEN %Exp:mv_par01% AND %Exp:mv_par02% 
		 AND  FSL_ASSUNT BETWEEN %Exp:mv_par03% AND %Exp:mv_par04% 
		 AND  FSL_AREAPR BETWEEN %Exp:mv_par07% AND %Exp:mv_par08% 
		 AND  FSL_TIMEK BETWEEN %Exp:mv_par09% AND %Exp:mv_par10% 
		 AND  FSA.FSA_CATEG  BETWEEN %Exp:mv_par05% AND %Exp:mv_par06%
	  	 AND  FSA.FSA_SEQ = %Exp:cTamSeq% 
	  	 AND  FSL.FSL_IDPFAT = %Exp:cTamIDP%
		ORDER BY FSL.FSL_ASSUNT, FSL.FSL_DATA, FSL.FSL_TIMEK, FSL.FSL_AREAPR, FSA.FSA_CATEG 
	EndSql		                                 				
	oSection1:EndQuery() 	


Elseif MV_PAR11 == 2
	// Em Pré-Fatura
	oSection1:BeginQuery()	
	BeginSql Alias 'QRYFSL'      
	
		SELECT 
		FSL.* ,
		FSA.FSA_NOME, 
		FSA.FSA_CATEG,
		ISNULL(( SELECT DISTINCT FSP_NUMPFA FROM %table:FSP% FSP  WHERE FSP.FSP_FILIAL = %xFilial:FSP%  AND FSP.%NotDel%  AND  FSL.FSL_IDPFAT = FSP.FSP_IDPFAT  ),' ') PREFATURA 
		FROM %table:FSL% FSL , %table:FSA% FSA 
		WHERE FSL.FSL_FILIAL = %xfilial:FSL% 
		 AND  FSL.%NotDel%      
		 AND 	FSA.FSA_FILIAL = %xfilial:FSA%
		 AND  FSA.FSA_CODIGO = FSL.FSL_TIMEK 
		 AND  FSA.%NotDel% %Exp:cFilter%
		 AND  FSL_DATA BETWEEN %Exp:mv_par01% AND %Exp:mv_par02% 
		 AND  FSL_ASSUNT BETWEEN %Exp:mv_par03% AND %Exp:mv_par04% 
		 AND  FSL_AREAPR BETWEEN %Exp:mv_par07% AND %Exp:mv_par08% 
		 AND  FSL_TIMEK BETWEEN %Exp:mv_par09% AND %Exp:mv_par10% 
		 AND  FSA.FSA_CATEG  BETWEEN %Exp:mv_par05% AND %Exp:mv_par06%
	  	 AND  FSA.FSA_SEQ = %Exp:cTamSeq% 
	  	 AND  FSL.FSL_IDPFAT <> %Exp:cTamIDP%
	  	 AND  FSL.FSL_IDPFAT NOT IN (SELECT FSX_IDPFAT FROM %table:FSX% FSX WHERE FSX.FSX_FILIAL = %xFilial:FSX% AND FSX.%NotDel%)
		ORDER BY FSL.FSL_ASSUNT, FSL.FSL_DATA, FSL.FSL_TIMEK, FSL.FSL_AREAPR, FSA.FSA_CATEG 

	EndSql		                                 				
	oSection1:EndQuery() 

Elseif MV_PAR11 == 3
	// Em Fatura
	oSection1:BeginQuery()	
	BeginSql Alias 'QRYFSL'      	
		SELECT 
		FSL.* ,
		FSA.FSA_NOME, 
		FSA.FSA_CATEG,
		ISNULL(( SELECT DISTINCT FSP_NUMPFA FROM %table:FSP% FSP  WHERE FSP.FSP_FILIAL = %xFilial:FSP%  AND FSP.%NotDel%  AND  FSL.FSL_IDPFAT = FSP.FSP_IDPFAT  ),' ') PREFATURA 
		FROM %table:FSL% FSL , %table:FSA% FSA 
		WHERE FSL.FSL_FILIAL = %xfilial:FSL% 
		 AND  FSL.%NotDel%      
		 AND 	FSA.FSA_FILIAL = %xfilial:FSA%
		 AND  FSA.FSA_CODIGO = FSL.FSL_TIMEK 
		 AND  FSA.%NotDel% %Exp:cFilter%
		 AND  FSL_DATA BETWEEN %Exp:mv_par01% AND %Exp:mv_par02% 
		 AND  FSL_ASSUNT BETWEEN %Exp:mv_par03% AND %Exp:mv_par04% 
		 AND  FSL_AREAPR BETWEEN %Exp:mv_par07% AND %Exp:mv_par08% 
		 AND  FSL_TIMEK BETWEEN %Exp:mv_par09% AND %Exp:mv_par10% 
		 AND  FSA.FSA_CATEG  BETWEEN %Exp:mv_par05% AND %Exp:mv_par06%
	  	 AND  FSA.FSA_SEQ = %Exp:cTamSeq% 
	  	 AND  FSL.FSL_IDPFAT <> %Exp:cTamIDP%
	  	 AND  FSL.FSL_IDPFAT IN (SELECT FSX_IDPFAT FROM %table:FSX% FSX WHERE FSX.FSX_FILIAL = %xFilial:FSX% AND FSX.%NotDel%)
		ORDER BY FSL.FSL_ASSUNT, FSL.FSL_DATA, FSL.FSL_TIMEK, FSL.FSL_AREAPR, FSA.FSA_CATEG 
	EndSql		                                 				
	oSection1:EndQuery() 
Elseif MV_PAR11 == 4	
	oSection1:BeginQuery()	
	BeginSql Alias 'QRYFSL'      	
		SELECT 
		FSL.* ,
		FSA.FSA_NOME, 
		FSA.FSA_CATEG,
		ISNULL(( SELECT DISTINCT FSP_NUMPFA FROM %table:FSP% FSP  WHERE FSP.FSP_FILIAL = %xFilial:FSP%  AND FSP.%NotDel%  AND  FSL.FSL_IDPFAT = FSP.FSP_IDPFAT  ),' ') PREFATURA 
		FROM %table:FSL% FSL , %table:FSA% FSA 
		WHERE FSL.FSL_FILIAL = %xfilial:FSL% 
		 AND  FSL.%NotDel%      
		 AND 	FSA.FSA_FILIAL = %xfilial:FSA%
		 AND  FSA.FSA_CODIGO = FSL.FSL_TIMEK 
		 AND  FSA.%NotDel% %Exp:cFilter%
		 AND  FSL_DATA BETWEEN %Exp:mv_par01% AND %Exp:mv_par02% 
		 AND  FSL_ASSUNT BETWEEN %Exp:mv_par03% AND %Exp:mv_par04% 
		 AND  FSL_AREAPR BETWEEN %Exp:mv_par07% AND %Exp:mv_par08% 
		 AND  FSL_TIMEK BETWEEN %Exp:mv_par09% AND %Exp:mv_par10% 
		 AND  FSA.FSA_CATEG  BETWEEN %Exp:mv_par05% AND %Exp:mv_par06%
	  	 AND  FSA.FSA_SEQ = %Exp:cTamSeq% 
		ORDER BY FSL.FSL_ASSUNT, FSL.FSL_DATA, FSL.FSL_TIMEK, FSL.FSL_AREAPR, FSA.FSA_CATEG 
	EndSql		                                 				
	oSection1:EndQuery() 
Endif
oReport:SetMeter(('QRYFSL')->(Reccount()))
While !oReport:Cancel() .And. ('QRYFSL')->(!Eof())


	If cAssunt != ('QRYFSL')->FSL_ASSUNT .And. ('QRYFSL')->(!Eof())                         		          
		oSection1:init()   		
		Osection1:Cell("FSL_ASSUNT"):SetValue(('QRYFSL')->FSL_ASSUNT)	
		Osection1:Cell("DESCRI"):SetValue( Posicione("FSB",1,xFilial("FSB")+('QRYFSL')->FSL_ASSUNT,"FSB_DESCRI"))			
  		oSection1:PrintLine()  	
  		oSection1:finish()
		cAssunt := ('QRYFSL')->FSL_ASSUNT	  				
	EndIf    		                     
       
	Do While !oReport:Cancel() .And. ('QRYFSL')->(!Eof()) .And. cAssunt ==  ('QRYFSL')->FSL_ASSUNT 
		aFatura:={}
 		FSX->(DbSetOrder(1))
 		If FSX->(DbSeek(xFilial("FSX")+('QRYFSL')->FSL_IDPFAT))
			FTR->(DbSetOrder(2))
			FTR->(DbSeek(xFilial("FTR")+FSX->FSX_IDFAT))
			While !FTR->(EOF()) .And. FSX->FSX_IDFAT == FTR->FTR_IDFAT .And. FTR->FTR_FILIAL ==xFilial("FTR")
			    aAdd(aFatura,FTR->FTR_NUMFAT)	
				FTR->(DbSkip())
            Enddo
		Endif			
	   oSection2:init()      
	   Osection2:Cell("FSL_DATA"):SetValue(DtoC(('QRYFSL')->FSL_DATA))     
	   Osection2:Cell("FSL_TIMEK"):SetValue(('QRYFSL')->FSL_TIMEK)
	   Osection2:Cell("FSA_NOME"):SetValue(('QRYFSL')->FSA_NOME)
	   Osection2:Cell("FSA_CATEG"):SetValue(('QRYFSL')->FSA_CATEG)   
	   Osection2:Cell("FSL_AREAPR"):SetValue(('QRYFSL')->FSL_AREAPR)       
	  	mNarrat := MSMM( ('QRYFSL')->FSL_CODRAT,,,,,,,,,"FTZ")
		If !Empty( mNarrat ) 				 
			Osection2:Cell("NARRAT"):SetValue(mNarrat)      
	   EndIf	    
		nRet := ('QRYFSL')->FSL_VLRUNI  * ('QRYFSL')->FSL_HRCENT
	   Osection2:Cell("FSL_VLRUNI"):SetValue(('QRYFSL')->FSL_VLRUNI)                                                                     
	   Osection2:Cell("HRCENT"):SetValue(('QRYFSL')->FSL_HRCENT)//SetValue(BMKCent2Hr( ('QRYFSL')->FSL_HRCENT, .T. ))    
	   Osection2:Cell("APONTAMENTOS"):SetValue(nRet)
	          			  		     
		If !Empty( ('QRYFSL')->FSL_MSIDEN ) .And. FS8->( MsSeek( xFilial("FS8") + "FSL" + ('QRYFSL')->FSL_MSIDEN  ))
	        
			nHorRet := FS8->FS8_VLROP
			nValRet := ('QRYFSL')->FSL_VLRUNI * FS8->FS8_VLROP
			nValCob := Abs((('QRYFSL')->FSL_VLRUNI * ('QRYFSL')->FSL_HRCENT) - (('QRYFSL')->FSL_VLRUNI * FS8->FS8_VLROP))
		Else
			nHorRet := 0
			nValRet := 0
			nValCob := ('QRYFSL')->FSL_VLRUNI * ('QRYFSL')->FSL_HRCENT
		EndIf  
	   Osection2:Cell("RET"):SetValue(nHorRet)//SetValue(BMKCent2Hr( nHorRet , .T. ))     
		Osection2:Cell("RETIFIC"):SetValue(nValRet) 
	 	Osection2:Cell("VALORCOBR"):SetValue(nValCob)				          	
		Osection2:Cell("PREFAT"):SetValue(('QRYFSL')->PREFATURA)				          		 	
		Osection2:Cell("FATURA"):SetValue(If(!Empty(aFatura),aFatura[1],""))				          		 					
		Osection2:Cell("CONT"):SetValue(If(Len(aFatura) > 1 ,"...",""))				          		 					
	  	oSection2:PrintLine()                                   

	  	nTot1 += ('QRYFSL')->FSL_HRCENT
	  	nTot2 += ('QRYFSL')->FSL_VLRUNI  * ('QRYFSL')->FSL_HRCENT
	  	nTot3 += nHorRet
	  	nTot4 +=	nValRet  		  	
	  	nTot5 +=	nValCob  		  		  	
	 		
	 	('QRYFSL')->(dbSkip())     
	 	oReport:IncMeter()		        		
	EndDo                                
	oReport:ThinLine()
	oSection2:finish()  
	oReport:EndPage()
//	oSection3:Init()
// Osection3:Cell("TXTTOTAL"):SetValue("TOTAL POR ASSUNTO ("+cAssunt+") :")       
//   Osection3:Cell("HRCENT"):SetValue(nTot1)          
//   Osection3:Cell("APONTAMENTOS"):SetValue(nTot2)             
   
//oSection3:Cell("TXTTOTAL"):SetBlock( { || "TOTAL POR ASSUNTO ("+cAssunt+") :" } )	//"Totais : " ### "TOTAL GERAL : "
//oSection3:Cell("HRCENT" ):SetBlock( { || nTot1 } )
//oSection3:Cell("APONTAMENTOS" ):SetBlock( { || nTot2 } )
//oSection3:Cell("RET" ):SetBlock( { || nTot3 } )
//oSection3:Cell("RETIFIC" ):SetBlock( { || nTot4 } )
//oSection3:Cell("VALORCOBR" ):SetBlock( { || nTot5 } )
   
   
//	oSection3:PrintLine()
//	oSection3:Finish()
//	oReport:ThinLine()	
	
	nTotG1+= nTot1
	nTotG2+= nTot2
	nTotG3+= nTot3	
	nTotG4+= nTot4	
	nTotG5+= nTot5	
	nTot1 := 0
	nTot2 := 0
	nTot3 := 0	
	nTot4 := 0	
	nTot5 := 0	
EndDo	

//oSection4:Init()  
//oSection4:PrintLine()
//oSection4:Finish()
//oReport:ThinLine()

Return( NIL ) 
//ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
//±±ºPrograma  ³GAVR002   º Autor ³Roberto Vagner      º Data ³  12/03/07   º±±
//±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
//±±ºDescricao ³ Relatório de Horas de Trabalhadas                          º±±
//±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
//±±ºUso       ³ SIGAGAV                                                    º±±
//±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß

Function GAVR002R3

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Local cDesc1	:= STR0001 // "Este programa tem como objetivo imprimir relatorio "
Local cDesc2	:= STR0002 // "de acordo com os parametros informados pelo usuario."
Local cDesc3	:= STR0003 // "Relatório de Horas Trabalhadas "
Local cPict		:= ""
Local Titulo	:= STR0003 // "Relatório de Horas Trabalhadas "
Local nLin		:= 80

Local Cabec1	:= ""
Local Cabec2	:= ""
Local Imprime	:= .T.
Local aOrd 		:= {}
Local cPerg		:= "GVR002"

Private lEnd        := .F.
Private lAbortPrint := .F.
Private CbTxt       := ""
Private limite      := 220
Private tamanho     := "G"
Private nomeprog    := "GAVR002"
Private nTipo       := 18
Private aReturn     := { STR0023, 1, STR0024, 1, 2, 1, "", 1} //"Zebrado"###"Administracao"
Private nLastKey    := 0
Private cbcont     	:= 00
Private CONTFL     	:= 01
Private m_pag      	:= 01
Private wnrel      	:= "GAVR002" // Coloque aqui o nome do arquivo usado para impressao em disco

Private cString := "FSL"

// Criação das variáveis de parametrização
Pergunte(cPerg,.F.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta a interface padrao com o usuario...                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
wnrel := SetPrint(cString,NomeProg,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.F.,aOrd,.T.,Tamanho,,.T.)

If nLastKey == 27
	Return
Endif

SetDefault(aReturn,cString)

If nLastKey == 27
	Return
Endif

nTipo := If(aReturn[4]==1,15,18)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Processamento. RPTSTATUS monta janela com a regua de processamento. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ


RptStatus({|| RunReport(Cabec1,Cabec2,Titulo,nLin) },Titulo)

Return

//ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
//±±ºFun‡„o    ³RUNREPORT º Autor ³ Ricardo Camargo    º Data ³  26/12/05   º±±
//±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
//±±ºDescri‡„o ³ Funcao auxiliar chamada pela RPTSTATUS. A funcao RPTSTATUS º±±
//±±º          ³ monta a janela com a regua de processamento.               º±±
//±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
//±±ºUso       ³ RGAV004                                                    º±±
//±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
Static Function RunReport(Cabec1,Cabec2,Titulo,nLin)

Local cQuery	:= ""
Local nCont		:= 0
Local aArea		:= GetArea()
Local nVlBru    := 0
Local nVlImp    := 0
Local nVlLiq    := 0
Local nSaldo    := 0


// Layout de linhas de impressão
//                        "Data        Timek.    Nome do Timekeeper    Cat.  Prat   Narrativa                                         Valor Hora  Hrs Apont.  Valor do Apont.   Hrs Retif. Valor da Retif.  Valor Cobrado  Pré-Fatura  Fatura "
Local aDesLinha 	 := { "##########  ########  ####################  ####  ####   #############################################  #############   #########    #############    #########   #############  #############    ######    ######  ###" }


// Array de dados para impressão da linha
Local aLinha	:= Array(17)
Local aTotal	:= Array(17)
Local aSubTotal	:= Array(17)
Local nVlrLiq	:= 0.00
Local bCabec 	:= {	|| Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo), ;
nLin := 10 } 			// Bloco de código para chamada da função FmtLin e impressão de cabeçalho


Local cFilFSL		:= xFilial("FSL")
Local cFilFSA		:= xFilial("FSA")
Local cFilFSX		:= xFilial("FSX")
Local cFilFSP		:= xFilial("FSP")
Local cFilFTR		:= xFilial("FTR")
Local nRegSE1		:= 0
Local aAreaFSL		:= FSL->(GetArea())
Local ltot       	:= .F.
Local cAssunto   	:= ""
Local nMemo      	:= 0
Local aTexMemo   	:= {}
Local nx		 	:= 0
Local aFatura    	:= {}


Local nSubTValHor 	:= 0
Local nSubTHorAp  	:= 0
Local nSubTVlrAp  	:= 0
Local nSubTHorRe  	:= 0
Local nSubTVlrRe  	:= 0
Local nSubTVlrCob 	:= 0

Local nTotHorAp 	:= 0
Local nTotVlrAp  	:= 0
Local nTotHorRe  	:= 0
Local nTotVlrRe  	:= 0
Local nTotVlrCob 	:= 0

Local aStruFSL		:= FSL->(DbStruct())

//				  "##########  ########  ####################  ####  ####   #############################################  #############    #####       #############      #####     #############  #############    ######    ######  ###"
Cabec2	      := STR0025 // "Data        Timek.    Nome do Timekeeper    Cat.  Prat   Narrativa                                         Valor Hora  Hrs Apont.  Valor do Apont.   Hrs Retif. Valor da Retif.  Valor Cobrado  Pré-Fatura  Fatura "  
				  
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Criação da área temporaria (query) com os registros selecionados    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Select("RPTFSL") > 0
	
	RPTFSL->(DbCloseArea())
	
EndIf

// Query não traz descrição da despesa utilizar o GavIdioma no While para isso
//cQuery += " ISNULL(( SELECT FTR_NUMFAT FROM " +RetSQLName("FSX")+" FSX," +RetSQLName("FTR")+" FTR  WHERE FTR.FTR_FILIAL '" + cFilFTR + "'  AND FTR.D_E_L_E_T_=' '  AND FSX.FSX_FILIAL  '" + cFilFSX + "' AND FSL.FSL_IDPFAT = FSX.FSX_IDPFAT AND FTR.FTR_IDFAT = FSX.FSX_IDFAT AND FSX.D_E_L_E_T_=' '  ),' ') FATURA "
//cQuery += "  ISNULL( "

cQuery := "SELECT FSL.*, "
//cQuery += "  FSL.FSL_ASSUNT,FSL.FSL_CODRAT,FSL.FSL_DATA,FSL.FSL_TIMEK,FSL.FSL_AREAPR,FSL.FSL_VLRUNI,FSL.FSL_HRCENT,FSL.FSL_MSIDEN,FSL.FSL_IDPFAT, "
cQuery += "  FSA.FSA_NOME, "
cQuery += "  FSA.FSA_CATEG, "
cQuery += " ISNULL(( SELECT DISTINCT FSP_NUMPFA FROM " +RetSQLName("FSP")+" FSP  WHERE FSP.FSP_FILIAL = '" + cFilFSP + "'  AND FSP.D_E_L_E_T_=' '  AND  FSL.FSL_IDPFAT = FSP.FSP_IDPFAT  ),' ') PREFATURA "
cQuery += "FROM "+RetSQLName("FSL")+" FSL, "
cQuery += "     "+RetSQLName("FSA")+" FSA  "
cQuery += "WHERE FSL.FSL_FILIAL = '"+ cFilFSL +"' "
cQuery += "  AND FSL.D_E_L_E_T_ <> '*' "
cQuery += "  AND FSA.FSA_FILIAL = '"+ cFilFSA +"' "
cQuery += "  AND FSA.FSA_CODIGO = FSL.FSL_TIMEK "	
cQuery += "  AND FSA.D_E_L_E_T_ <> '*' "
cQuery += "  AND FSL.FSL_DATA   BETWEEN '"+DtoS(MV_PAR01)+"' AND '"+DtoS(MV_PAR02)+"' "
cQuery += "  AND FSL.FSL_ASSUNT BETWEEN '"+ MV_PAR03 +"' AND '"+ MV_PAR04 +"' "
cQuery += "  AND FSL.FSL_AREAPR BETWEEN '"+ MV_PAR07 +"' AND '"+ MV_PAR08 +"' "
cQuery += "  AND FSL.FSL_TIMEK  BETWEEN '"+ MV_PAR09 +"' AND '"+ MV_PAR10 +"' "
cQuery += "  AND FSA.FSA_CATEG  BETWEEN '"+ MV_PAR05 +"' AND '"+ MV_PAR06 +"' "	
cQuery += "  AND FSA.FSA_SEQ    = '"+Space(TamSX3("FSA_SEQ")[1])+"' "

If MV_PAR11 == 1
	// Em Aberto
	cQuery += "  AND FSL.FSL_IDPFAT = '" +Space(TamSX3("FSL_IDPFAT")[1])+"' "
Elseif MV_PAR11 == 2
	// Em Pré-Fatura
	cQuery += "  AND FSL.FSL_IDPFAT <> '" +Space(TamSX3("FSL_IDPFAT")[1])+"' "	
	cQuery += " AND FSL.FSL_IDPFAT NOT IN (SELECT  FSX_IDPFAT FROM "    
	cQuery +=   RetSqlName("FSX") + " FSX "
	cQuery += " WHERE FSX.FSX_FILIAL = '" + cFilFSX + "' "     
	cQuery += " AND FSX.D_E_L_E_T_ = '')" 	
Elseif MV_PAR11 == 3
	// Em Fatura
	cQuery += "  AND FSL.FSL_IDPFAT <> '" +Space(TamSX3("FSL_IDPFAT")[1])+"' "	
	cQuery += " AND FSL.FSL_IDPFAT IN (SELECT  FSX_IDPFAT FROM "    
	cQuery +=   RetSqlName("FSX") + " FSX "
	cQuery += " WHERE FSX.FSX_FILIAL = '" + cFilFSX + "' "     
	cQuery += " AND FSX.D_E_L_E_T_ = '')" 	
Endif

cQuery += "ORDER BY FSL.FSL_ASSUNT, FSL.FSL_DATA, FSL.FSL_TIMEK, FSL.FSL_AREAPR, FSA.FSA_CATEG "

cQuery := ChangeQuery(cQuery)

dbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), 'RPTFSL', .F., .T.)

aEval(aStruFSL,{ | _Stru | If(_Stru[2] != "C",TcSetField("RPTFSL",_Stru[1],_Stru[2],_Stru[3],_Stru[4]),Nil) } )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Altera tipos das variaveis, pois o padrao SQL eh sempre string      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//TCSetField("RPTFSL", "FSL_VLRUNI", "N" , TamSX3("FSL_VLRUNI")[1] , TamSX3("FSL_VLRUNI")[2] )
//TCSetField("RPTFSL", "FSL_HRCENT", "N" , TamSX3("FSL_HRCENT")[1] , TamSX3("FSL_HRCENT")[2] )
//TCSetField("RPTFSL", "FSL_DATA"  , "D" , TamSX3("FSL_DATA")[1]   , TamSX3("FSL_DATA")[2]   )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ SETREGUA -> Indica quantos registros serao processados para a regua ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

COUNT TO nCont
SetRegua(nCont)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Processamento e impressão                                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
RPTFSL->(DbGoTop())

While !RPTFSL->(EOF())
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica o cancelamento pelo usuario...                             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	If lAbortPrint
		
		@nLin,00 PSAY STR0026 // "*** CANCELADO PELO OPERADOR ***"
		Exit
		
	Endif
	
	If !Empty(aReturn[7]) .And. !RPTFSL->(&(aReturn[7]))
		
		RPTFSL->(DbSkip())
		Loop
		
	EndIf



	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica se há dados a imprimir, e havendo, roda o cabecalho na primeira pagina³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If RPTFSL->( !EOF() ) .And. cAssunto != RPTFSL->FSL_ASSUNT
		cAssunto := RPTFSL->FSL_ASSUNT
		Cabec1 := STR0027 + RPTFSL->FSL_ASSUNT + " - " + Posicione("FSB",1,xFilial("FSB")+RPTFSL->FSL_ASSUNT,"FSB_DESCRI") // "Assunto :  "
		nLin := 10
		Cabec( Titulo , Cabec1 , Cabec2 , NomeProg , Tamanho , nTipo)
	EndIf		

			
	While RPTFSL->( !EOF() ) .And. cAssunto == RPTFSL->FSL_ASSUNT
		
		mNarrat     := MSMM( RPTFSL->FSL_CODRAT,,,,,,,,,"FTZ")
		aTextMemo   := aClone( BMKMem2Arr(mNarrat, 45) )
		nMemo 		:= Len(aTextMemo)
		aFatura		:= {}
 		FSX->(DbSetOrder(1))
 		If FSX->(DbSeek(xFilial("FSX")+RPTFSL->FSL_IDPFAT))
			FTR->(DbSetOrder(2))
			FTR->(DbSeek(xFilial("FTR")+FSX->FSX_IDFAT))
			While !FTR->(EOF()) .And. FSX->FSX_IDFAT == FTR->FTR_IDFAT .And. FTR->FTR_FILIAL == cFilFTR
			    aAdd(aFatura,FTR->FTR_NUMFAT)	
				FTR->(DbSkip())
            Enddo
		Endif			
			
		aLinha[1]	:= DTOC(RPTFSL->FSL_DATA)
		aLinha[2]	:= RPTFSL->FSL_TIMEK
		aLinha[3]	:= RPTFSL->FSA_NOME
		aLinha[4]	:= RPTFSL->FSA_CATEG
		aLinha[5]	:= RPTFSL->FSL_AREAPR
		aLinha[6]   := If(!Empty(aTextMemo),aTextMemo[1],Space(30)) 
		aLinha[7]	:= Transform(RPTFSL->FSL_VLRUNI,"@E 99,999,999.99")
		aLinha[8]	:= Transform(RPTFSL->FSL_HRCENT,"@E 99,999.99") //BMKCent2Hr( RPTFSL->FSL_HRCENT, .T. ) Conforme solicitação do Adriano
		aLinha[9]	:= Transform(RPTFSL->FSL_VLRUNI * RPTFSL->FSL_HRCENT,"@E 99,999,999.99")
		
		If !Empty( RPTFSL->FSL_MSIDEN ) .And. FS8->( MsSeek( xFilial("FS8") + "FSL" + RPTFSL->FSL_MSIDEN  ))
			nHorRet := FS8->FS8_VLROP
			nValRet := RPTFSL->FSL_VLRUNI * FS8->FS8_VLROP
			nValCob := Abs((RPTFSL->FSL_VLRUNI * RPTFSL->FSL_HRCENT) - (RPTFSL->FSL_VLRUNI * FS8->FS8_VLROP))
		Else
			nHorRet := 0
			nValRet := 0
			nValCob := RPTFSL->FSL_VLRUNI * RPTFSL->FSL_HRCENT
		EndIf
		
		aLinha[10] := Transform(nHorRet,"@E 99,999.99") // BMKCent2Hr( nHorRet , .T. )Conforme solicitação do Adriano
		aLinha[11] := Transform(nValRet,"@E 99,999,999.99")
		aLinha[12] := Transform(nValCob,"@E 99,999,999.99") 		
		aLinha[13] := RPTFSL->PREFATURA
		aLinha[14] := If(!Empty(aFatura),aFatura[1],"")
		aLinha[15] := If(Len(aFatura) > 1 ,"...","")
		
		FmtLin(aLinha,aDesLinha[1],,,@nLin,.T.,bCabec)		

		For nx:= 2 to nMemo
			aLinha[6]   := aTextMemo[nx]                   
			FmtLin(aLinha,aDesLinha[1],,,@nLin,.T.,bCabec)										
		Next nx                                                                     
	
//		FmtLin(aLinha,aDesLinha[1],,,@nLin,.T.,bCabec)

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Faz o acumulo do sub-total para impressao da quebra                 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

		nSubTValHor += RPTFSL->FSL_VLRUNI
		nSubTHorAp  += RPTFSL->FSL_HRCENT
		nSubTVlrAp  += RPTFSL->FSL_VLRUNI * RPTFSL->FSL_HRCENT
		nSubTHorRe  += nHorRet
		nSubTVlrRe  += nValRet
		nSubTVlrCob += nValCob	

		RPTFSL->(dbSkip()) // Avanca o ponteiro do registro no arquivo	
		IncRegua()
	
	EndDo
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Acumulo totais para impressao.                                      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nTotHorAp  += nSubTHorAp
	nTotVlrAp  += nSubTVlrAp
	nTotHorRe  += nSubTHorRe
	nTotVlrRe  += nSubTVlrRe
	nTotVlrCob += nSubTVlrCob
	@ nLin, 000 PSAY Replicate("-", Limite )	
	nLin++
	aSubTotal[6] := STR0022 + " ("+cAssunto+"):" // "TOTAL DO ASSUNTO"
	aSubTotal[8] := Transform(nSubTHorAp,"@E 99,999.99") //BMKCent2Hr(nSubTHorAp , .T.)Conforme solicitação do Adriano
	aSubTotal[9]:= Transform(nSubTVlrAp,"@E 99,999,999.99")
	aSubTotal[10]:= Transform(nSubTHorRe,"@E 99,999.99")//BMKCent2Hr(nSubTHorRe , .T.)Conforme solicitação do Adriano
	aSubTotal[11]:= Transform(nSubTVlrRe,"@E 99,999,999.99")	
	aSubTotal[12]:= Transform(nSubTVlrCob,"@E 99,999,999.99")		
	FmtLin(aSubTotal,aDesLinha[1],,,@nLin,.T.,bCabec)		
	
	nSubTValHor := 0
	nSubTHorAp  := 0
	nSubTVlrAp  := 0
	nSubTHorRe  := 0
	nSubTVlrRe  := 0
	nSubTVlrCob := 0
	
Enddo	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Imprime o total geral do relatorio.                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nCont > 0
	nLin++
	@ nLin, 000 PSAY Replicate("-", Limite )	
	aTotal[6] := STR0004 // "TOTAL GERAL "
	aTotal[8] := Transform(nTotHorAp,"@E 99,999.99") //BMKCent2Hr(nTotHorAp , .T.) Conforme solicitação do Adriano
	aTotal[9] := Transform(nTotVlrAp,"@E 99,999,999.99")
	aTotal[10] := Transform(nTotHorRe,"@E 99,999.99") //BMKCent2Hr(nTotHorRe , .T.)Conforme solicitação do Adriano
	aTotal[11] := Transform(nTotVlrRe,"@E 99,999,999.99")
	aTotal[12] := Transform(nTotVlrCob,"@E 99,999,999.99")
	nLin++
	FmtLin(aTotal,aDesLinha[1],,,@nLin,.T.,bCabec)
	
Endif	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Finaliza a execucao do relatorio...                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

RPTFSL->(DbCloseArea())
RestArea(aArea)
RestArea(aAreaFSL)

SET DEVICE TO SCREEN

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se impressao em disco, chama o gerenciador de impressao...          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If aReturn[5]==1
	
	dbCommitAll()
	SET PRINTER TO
	OurSpool(wnrel)
	
Endif

MS_FLUSH()

Return