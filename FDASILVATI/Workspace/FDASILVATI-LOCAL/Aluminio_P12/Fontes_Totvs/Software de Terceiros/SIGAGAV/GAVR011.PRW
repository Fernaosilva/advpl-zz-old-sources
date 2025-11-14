#INCLUDE "GAVR011.ch"
#INCLUDE "Protheus.ch"

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ GAVR011 ³ Autor ³Joeudo Santana Ferreira ³ Data ³10/08/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Relatório de despesas no período por assunto               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAGAV                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
/*/   

Function GAVR011()
Local oReport
Private cPerg := "GVR11A"       

If FindFunction("TRepInUse") .And. TRepInUse()
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Interface de impressao                                                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oReport:= ReportDef()
	oReport:PrintDialog()
Else
	GAVR011R3()
EndIf
Return  
                                      
                                                                 
/*     
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ ReportDef³Autor  ³Joeudo Santana Ferreira³Data  ³10/08/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Relatório de faturas emitidas no período                   ³±±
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
Local cTitle 	:= STR0004 //"Relatório de Despesas - Analítico Por Assunto"
Local aSituacao := { STR0008,STR0009,STR0010,STR0011,STR0012 } //"ABERTO"###"ENCERRADO"###"LIB.FATUR."###"PARC.FAT."###"FATURADO"
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros                                   ³
//ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
//³ mv_par01  //  Armazem De  ?                                            ³
//³ mv_par02  //          Ate ?                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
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
oReport := TReport():New("GAVR011",cTitle,"GVR11A",{|oReport| ReportPrint(oReport)},STR0004) //"Relatório de Despesas - Analítico Por Assunto"
oReport:SetLandscape() 
oReport:SetTotalinline(.F.) 
oReport:SetTotalText(STR0015)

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
//³Criacao da celulas da secao do relatorio                                ³
//³                                                                        ³
//³TRCell():New                                                            ³
//³ExpO1 : Objeto TSection que a secao pertence                            ³
//³ExpC2 : Nome da celula do relatório. O SX3 será consultado              ³
//³ExpC3 : Nome da tabela de referencia da celula                          ³
//³ExpC4 : Titulo da celula                                                ³
//³        Default : X3Titulo()                                            ³
//³ExpC5 : Picture                                                         ³
//³        Default : X3_PICTURE                                            ³
//³ExpC6 : Tamanho                                                         ³
//³        Default : X3_TAMANHO                                            ³
//³ExpL7 : Informe se o tamanho esta em pixel                              ³
//³        Default : False                                                 ³
//³ExpB8 : Bloco de código para impressao.                                 ³
//³        Default : ExpC2                                                 ³
//³                                                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

oSection1:= TRSection():New(oReport,STR0004,{"FSI"},/*aOrdem*/)  //'ANALISE DE CARGA X PEDIDO'
oSection1:SetHeaderPage()                      
                                
                                                                                                                          
TRCell():New(oSection1,"FSI_ASSUNT"	,"FSI",STR0016,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/) // "Assunto"
TRCell():New(oSection1,"FSI_TIPOD"	,"FSI",STR0017,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)  // "Cód."
TRCell():New(oSection1,"DESCRI"		,"FSI",STR0018,/*Picture*/,50,/*lPixel*/,{|| GavIdioma("FSG",('QRYFSI')->FSI_TIPOD) })      // "Descrição"
TRCell():New(oSection1,"FSI_DATA"	,"FSI",STR0019,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)  // "Data"
TRCell():New(oSection1,"FTJ_TIPDOC"	,"FTJ",STR0020,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/) // "T. D."
TRCell():New(oSection1,"FTO_DESCRI"	,"FTO",STR0021,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/) // "Descrição do Tipo de Documento"
TRCell():New(oSection1,"FSI_REFER"	,"FSI",STR0022,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)   // "Grupo"
TRCell():New(oSection1,"FTI_STATUS"	,"FTI",STR0023,/*Picture*/,10,/*lPixel*/,{|| aSituacao[Val(('QRYFSI')->FTI_STATUS)] }) // "St. Grp."
TRCell():New(oSection1,"FSI_QUANT"	,"FSI",STR0024,"@E 99999,999.99",15) // "Qtde(A)"
TRCell():New(oSection1,"FSI_VLRUNI"	,"FSI",STR0025,"@E 99999,999.99",15) // "Vlr. Unit.(B)"
TRCell():New(oSection1,"VLRTOW"		,"FSI",STR0026,"@E 99999,999.99",15) // "Vlr. Tot.(A*B)"
  

oBreak:= TRBreak():New(oSection1, oSection1:Cell(1), STR0014)       //TOTAL DO ASSUNTO
TRFunction():New(oSection1:Cell("FSI_QUANT"	)	,/* cID */,"SUM",oBreak,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.T./*lEndReport*/,.F./*lEndPage*/)
TRFunction():New(oSection1:Cell("VLRTOW")		,/* cID */,"SUM",oBreak,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.T./*lEndReport*/,.F./*lEndPage*/)

Return(oReport)



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ReportPrintºAutor ³Joeudo Santana Ferreira º Data ³ 10/08/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Query de impressao do relatorio                                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SIGAGAV                                                       º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/      
 
Static Function ReportPrint(oReport)
Local oSection1 := oReport:Section(1)
Local cFilter := "%%"
If !Empty(AllTrim(oReport:Section(1):GetSqlExp("FSL")))
	cFilter := "%AND " + oReport:Section(1):GetSqlExp("FSL")+"%"
Endif
                                                     
oSection1:BeginQuery()
BeginSql Alias 'QRYFSI'      
	Select FSI.*,FSI.FSI_QUANT * FSI.FSI_VLRUNI VLRTOW,
	FTO.FTO_DESCRI,
	FTI.FTI_STATUS,
	FTJ.FTJ_TIPDOC
	From %table:FSI% FSI, %table:FTJ% FTJ, %table:FTO% FTO, %table:FTI% FTI 
	Where FSI.FSI_FILIAL = %xfilial:FSI% 
	And FSI.FSI_ASSUNT Between %exp:mv_par01% And %exp:mv_par02% 
	And FSI.FSI_TIPOD Between %exp:mv_par03% And %exp:mv_par04% 
	And FSI.FSI_DATA Between %exp:mv_par05% And %exp:mv_par06% 
	And FSI.FSI_APPRIM != '1'
	And FSI.%NotDel% %exp:cFilter%
	And FTJ.FTJ_FILIAL = %xfilial:FTJ%  
	And FTJ.FTJ_CODIGO = FSI.FSI_CODDOC 
	And FTJ.%NotDel% 
	And FTO.FTO_FILIAL = %xfilial:FTO% 
	And FTO.FTO_CODIGO = FTJ.FTJ_TIPDOC 
	And FTO.%NotDel%
	And FTI.FTI_FILIAL = %xfilial:FTI% 
	And FTI.FTI_CODIGO = FSI.FSI_REFER 
	And FTI.%NotDel% %exp:cFilter%
	Order By FSI.FSI_ASSUNT, FSI.FSI_TIPOD, FSI.FSI_DATA
EndSql
		
oSection1:EndQuery() 
                   
oSection1:Print() // processa as informacoes da tabela principal		
Return( NIL )
                
//------------------------------RELEASE 3--------------------------------------

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GAVR011   º Autor ³ Alexandre B. Silva º Data ³  26/12/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Relatório de despesas no período por assunto               º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SIGAGAV                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function GAVR011R3

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Local cDesc1	:= STR0001 //"Este programa tem como objetivo imprimir relatorio "
Local cDesc2	:= STR0002 //"de acordo com os parametros informados pelo usuario."
Local cDesc3	:= STR0003 //"Relatório de Despesas"
Local cPict		:= ""
Local titulo	:= STR0004 //"Relatório de Despesas - Analítico Por Assunto"
Local nLin		:= 80

Local Cabec1	:= STR0005 //"Assunto      Cod.  Descricao                                           Data    T.D   DESCRICAO DO TIPO DE DOCUMENTO               GRUPO     ST.GRP.          QTDE. (A)    VLR.UNIT.(B)    VLR.TOT.(A*B)"
Local Cabec2	:= ""
Local Imprime	:= .T.
Local aOrd 		:= {}
Local cPerg		:= "GVR11A"

Private lEnd         := .F.
Private lAbortPrint  := .F.
Private CbTxt        := ""
Private limite       := 220
Private tamanho      := "G"
Private nomeprog     := "GAVR011" // Coloque aqui o nome do programa para impressao no cabecalho
Private nTipo        := 15
Private aReturn      := { STR0006, 1, STR0007, 1, 2, 1, "", 1} //"Zebrado"###"Administracao"
Private nLastKey     := 0
Private cbcont     	:= 00
Private CONTFL     	:= 01
Private m_pag      	:= 01
Private wnrel      	:= "GAVR011" // Coloque aqui o nome do arquivo usado para impressao em disco

Private cString := "FSI"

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

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFun‡„o    ³RUNREPORT º Autor ³ Alexandre B. Silva º Data ³  23/12/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescri‡„o ³ Funcao auxiliar chamada pela RPTSTATUS. A funcao RPTSTATUS º±±
±±º          ³ monta a janela com a regua de processamento.               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ GAVR007                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function RunReport(Cabec1,Cabec2,Titulo,nLin)

Local cQuery	:= ""
Local nCont		:= 0
Local aArea		:= GetArea()

Local cLinha	:= "###########  ###   ################################################  ########   #    ########################################    ######    ##########    ############    ############     ############"
Local aLinha	:= Array(11)
Local cPictNum	:= "@E 9,999,999.99"

Local aTotAssun := Array(2)
Local aTotGeral := Array(2)

Local aSituacao := { STR0008,STR0009,STR0010,STR0011,STR0012 } //"ABERTO"###"ENCERRADO"###"LIB.FATUR."###"PARC.FAT."###"FATURADO"

Local cAssunAnt	:= ""

Local bCabec	:= { ||	Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo), ;
      						nLin := 8 }

Local nValAux	:= 0.00

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Criação da área temporaria (query) com os registros selecionados    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If Select("RPTFSI") > 0

	RPTFSI->(DbCloseArea())
	
EndIf

cQuery := "Select FSI.*, FSI.FSI_QUANT * FSI.FSI_VLRUNI VLRTOW, "//FSI_REFER, FSI.FSI_ASSUNT, FSI.FSI_TIPOD, FSI.FSI_DATA,  "
cQuery += "       FTO.FTO_DESCRI, " //FSI.FSI_QUANT, FSI.FSI_VLRUNI, FSI.FSI_QUANT * FSI.FSI_VLRUNI FSI_VLRTOT, "
cQuery += "       FTI.FTI_STATUS, FTJ.FTJ_TIPDOC "
cQuery += "  From " + RetSqlName("FSI") + " FSI, "
cQuery += RetSqlName("FTJ") + " FTJ, "
cQuery += RetSqlName("FTO") + " FTO, "
cQuery += RetSqlName("FTI") + " FTI "
cQuery += " Where FSI.FSI_FILIAL = '" + xFilial("FSI") + "' "
cQuery += "   And FSI.FSI_ASSUNT Between '" + mv_par01 + "' And '" + mv_par02 + "' "
cQuery += "   And FSI.FSI_TIPOD Between '" + mv_par03 + "' And '" + mv_par04 + "' "
cQuery += "   And FSI.FSI_DATA Between '" + DtoS(mv_par05) + "' And '" + DtoS(mv_par06) + "' "
cQuery += "   And FSI.FSI_APPRIM <> '1' "
cQuery += "   And FSI.D_E_L_E_T_ = ' ' "
cQuery += "   And FTJ.FTJ_FILIAL = '" + xFilial("FTJ") + "' "
cQuery += "   And FTJ.FTJ_CODIGO = FSI.FSI_CODDOC "
cQuery += "   And FTJ.D_E_L_E_T_ = ' ' "
cQuery += "   And FTO.FTO_FILIAL = '" + xFilial("FTO") + "' "
cQuery += "   And FTO.FTO_CODIGO = FTJ.FTJ_TIPDOC "
cQuery += "   And FTO.D_E_L_E_T_ = ' ' "
cQuery += "   And FTI.FTI_FILIAL = '" + xFilial("FTI") + "' "
cQuery += "   And FTI.FTI_CODIGO = FSI.FSI_REFER "
cQuery += "   And FTI.D_E_L_E_T_ = ' ' "
cQuery += " Order By FSI.FSI_ASSUNT, FSI.FSI_TIPOD, FSI.FSI_DATA"

dbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), 'RPTFSI', .F., .T.)

TcSetField("RPTFSI","FSI_DATA","D",8,0)
TcSetField("RPTFSI","FSI_QUANT","N",12,2)
TcSetField("RPTFSI","FSI_VLRUNI","N",12,2)
TcSetField("RPTFSI","VLRTOW","N",12,2)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ SETREGUA -> Indica quantos registros serao processados para a regua ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

COUNT TO nCont
SetRegua(nCont)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Processamento e impressão                                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AFill(aTotAssun,0.00)
AFill(aTotGeral,0.00)

RPTFSI->(DbGoTop())

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se há dados a imprimir, e havendo, roda o cabecalho na primeira pagina³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If RPTFSI->( !EOF() )
	nLin := 8
	Cabec( Titulo , Cabec1 , Cabec2 , NomeProg , Tamanho , nTipo)
EndIf

While !RPTFSI->(EOF())

   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Verifica o cancelamento pelo usuario...                             ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

   If lAbortPrint     
   
      @nLin,00 PSAY STR0013 //"*** CANCELADO PELO OPERADOR ***"
      Exit
      
   Endif
   
   If !Empty(aReturn[7]) .And. !RPTFSI->(&(aReturn[7]))
	
		RPTFSI->(DbSkip())
		Loop
		
	EndIf

	If RPTFSI->FSI_ASSUNT != cAssunAnt
	
		If !Empty(cAssunAnt)
		
			nLin++
		
		   aLinha[1]	:= ""
		   aLinha[2]	:= ""
		   aLinha[3]	:= ""
		   aLinha[4]	:= ""
		   aLinha[5]	:= ""
		   aLinha[6]	:= STR0014 //"TOTAL DO ASSUNTO : "
		   aLinha[7]	:= ""
		   aLinha[8]	:= ""
		   aLinha[9]	:= Transform(aTotAssun[1],cPictNum)
		   aLinha[10]	:= ""
		   aLinha[11]	:= Transform(aTotAssun[2],cPictNum)
		   
	   	FmtLin(aLinha,cLinha,,,@nLin,.T.,bCabec)
		   
		   nLin++

		EndIf
	
		cAssunAnt := RPTFSI->FSI_ASSUNT
		aEval(aTotAssun, { | _nTot, _nInd | aTotGeral[_nInd]+=_nTot } )
		aFill(aTotAssun,0.00)

   EndIf
   
   aLinha[1]	:= RPTFSI->FSI_ASSUNT
   aLinha[2]	:= RPTFSI->FSI_TIPOD
   aLinha[3]	:= GavIdioma("FSG",RPTFSI->FSI_TIPOD)
   aLinha[4]	:= dtoc(RPTFSI->FSI_DATA)
   aLinha[5]	:= RPTFSI->FTJ_TIPDOC
   aLinha[6]	:= RPTFSI->FTO_DESCRI
   aLinha[7]	:= RPTFSI->FSI_REFER
   aLinha[8]	:= aSituacao[Val(RPTFSI->FTI_STATUS)]
   aLinha[9]	:= Transform(RPTFSI->FSI_QUANT,cPictNum)
   aLinha[10]	:= Transform(RPTFSI->FSI_VLRUNI,cPictNum)
   aLinha[11]	:= Transform(RPTFSI->VLRTOW,cPictNum)
   
	FmtLin(aLinha,cLinha,,,@nLin,.T.,bCabec)
	
	aTotAssun[1] += RPTFSI->FSI_QUANT
	aTotAssun[2] += RPTFSI->VLRTOW

	RPTFSI->(dbSkip()) // Avanca o ponteiro do registro no arquivo
   
	IncRegua()

EndDo

nValAux := 0
aEval(aTotAssun,{ | _nVal | nValAux += _nVal } )

If nValAux  != 0

	nLin++

   aLinha[1]	:= ""
   aLinha[2]	:= ""
   aLinha[3]	:= ""
   aLinha[4]	:= ""
   aLinha[5]	:= ""
   aLinha[6]	:= STR0014 //"TOTAL DO ASSUNTO : "
   aLinha[7]	:= ""
   aLinha[8]	:= ""
   aLinha[9]	:= Transform(aTotAssun[1],cPictNum)
   aLinha[10]	:= ""
   aLinha[11]	:= Transform(aTotAssun[2],cPictNum)
   
	FmtLin(aLinha,cLinha,,,@nLin,.T.,bCabec)   

EndIf

nValAux := 0
aEval( aTotAssun, { | _nTot, _nInd | aTotGeral[_nInd]+=_nTot, nValAux += _nTot } )
		
If nValAux  != 0

	nLin++

   aLinha[1]	:= ""
   aLinha[2]	:= ""
   aLinha[3]	:= ""
   aLinha[4]	:= ""
   aLinha[5]	:= ""
   aLinha[6]	:= STR0015 //"TOTAL GERAL DAS DESPESAS : "
   aLinha[7]	:= ""
   aLinha[8]	:= ""
   aLinha[9]	:= Transform(aTotGeral[1],cPictNum)
   aLinha[10]	:= ""
   aLinha[11]	:= Transform(aTotGeral[2],cPictNum)
	
	FmtLin(aLinha,cLinha,,,@nLin,.T.,bCabec)

EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Finaliza a execucao do relatorio...                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

RPTFSI->(DbCloseArea())
RestArea(aArea)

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
