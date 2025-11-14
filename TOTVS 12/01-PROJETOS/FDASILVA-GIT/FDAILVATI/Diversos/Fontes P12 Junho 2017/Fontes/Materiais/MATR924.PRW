#INCLUDE "MATR924.CH"
#INCLUDE "Protheus.CH"  

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³MATR924   ºAutor  ³Mary C. Hergert     º Data ³ 28/07/2004  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Relatorio Livro Especifico para registro de movimentacoes   º±±
±±º          ³de medicamentos controlados pelo Governo.                   º±±
±±º          ³Baseado no MATR470 - Ficha Kardex do Produto                º±±
±±º          ³Apenas quantidades de entrada/saida/estoque, sem valores    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³SigaFis                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function MATR924()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local WnRel
Local Tamanho	:= "G"
Local titulo	:= STR0001	//"Livro de Registro Especifico de Medicamentos"
Local cDesc1	:= STR0002	//"Este programa emitira o Livro de Registro Especifico de Medicamentos, visando o registro"
Local cDesc2	:= STR0003	//"das movimentacoes diarias de medicamentos controlados pelo Governo."
Local cDesc3	:= STR0004	//"Sera impressa uma pagina por medicamento do grupo selecionado"

Local aOrd		:= {STR0005,STR0006} // Em Ordem de: Codigo/Descricao
Local nomeprog	:= "MATR924"
Local cString	:= "SB1"
Local nTipo		:= 0
Local lEnd		:= .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis para impressao dos Termos de Abertura e Encerramento ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local cPagina	:= ""
Local cGrupo	:= ""
Local cDtExt	:= ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis tipo Local para SIGAVEI, SIGAPEC e SIGAOFI         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aArea1	:= Getarea() 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis tipo Private para SIGAVEI, SIGAPEC e SIGAOFI       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private aSB1Cod	:= {}
Private aSB1Ite	:= {}
PRIVATE xSB1		:= ""
PRIVATE xSB2		:= ""
PRIVATE xSB5		:= ""
PRIVATE xSD1		:= ""
PRIVATE xSD2		:= ""
PRIVATE xSD3		:= ""
PRIVATE xSF4		:= ""
PRIVATE xSF1		:= ""
PRIVATE xSF2		:= ""

PRIVATE aReturn:= { STR0009, 1,STR0010, 2, 2, 1, "",1 }			//"Zebrado"###"Administracao"
PRIVATE aLinha := { },nLastKey := 0
PRIVATE cPerg  := "MTR924"
PRIVATE nPaginas:=0
PRIVATE bBloco := { |nV,nX| Trim(nV)+IIf(Valtype(nX)='C',"",Str(nX,1)) }
PRIVATE aDriver:= ReadDriver()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica as perguntas selecionadas                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Pergunte("MTR924",.F.)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros                                    ³
//³ mv_par01        // Do produto                                           ³
//³ mv_par02        // Ate o produto                                        ³
//³ mv_par03        // Do Grupo                                             ³
//³ mv_par04        // Da data                                              ³
//³ mv_par05        // Ate a data                                           ³
//³ mv_par06        // Lista produtos s/movim                               ³
//³ mv_par07        // Qual Local (almoxarifado)                            ³
//³ mv_par08        // Pagina Inicial                                       ³
//³ mv_par09        // Nr do Livro                                          ³
//³ mv_par10        // Livro / Livro+Termos / Termos                        ³
//³ mv_par11        // Totaliza por Dia   Sim / Nao                         ³
//³ mv_par12        // Nome do Farmaceutico responsavel                     |
//³ mv_par13        // Quantidade de paginas por feixe                      |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ajustar o SX1 para SIGAVEI, SIGAPEC e SIGAOFI                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DBSELECTAREA("SB1")
DBSETORDER(1)
xSB1		:= XFILIAL("SB1")
DBSELECTAREA("SB2")
DBSETORDER(1)
xSB2		:= XFILIAL("SB2")
DBSELECTAREA("SB5")
DBSETORDER(1)
xSB5		:= XFILIAL("SB5")
DBSELECTAREA("SD1")
DBSETORDER(1)
xSD1		:= XFILIAL("SD1")
DBSELECTAREA("SD2")
DBSETORDER(1)
xSD2		:= XFILIAL("SD2")
DBSELECTAREA("SB3")
DBSETORDER(1)
xSD3		:= XFILIAL("SD3")
DBSELECTAREA("SF4")
DBSETORDER(1)
xSF4		:= XFILIAL("SF4")
DBSELECTAREA("SF1")
DBSETORDER(1)
xSF1		:= XFILIAL("SF1")
DBSELECTAREA("SF2")
DBSETORDER(1)
xSF2		:= XFILIAL("SF2")

aSB1Cod	:= TAMSX3("B1_COD")
aSB1Ite	:= TAMSX3("B1_CODITE")

DBSELECTAREA("SX1")
DBSETORDER(1)
DBSEEK(cPerg)
DO WHILE SX1->X1_GRUPO == cPerg .AND. !SX1->(EOF())
   IF "PRODU" $ UPPER(SX1->X1_PERGUNT) .AND. UPPER(SX1->X1_TIPO) == "C" .AND. ;
   (SX1->X1_TAMANHO <> aSB1Cod[1] .OR. UPPER(SX1->X1_F3) <> "SB1")

      RECLOCK("SX1",.F.)
      SX1->X1_TAMANHO := aSB1Cod[1]
      SX1->X1_F3 := "SB1"
      DBCOMMIT()
      MSUNLOCK()
         
   ENDIF
   DBSKIP()
ENDDO
DBCOMMITALL()
RESTAREA(aArea1)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Envia controle para a funcao SETPRINT                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
wnrel    :="MATR924"
wnrel    := SetPrint(cString,wnrel,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.F.,aOrd,,Tamanho)
If nLastKey = 27
	dbClearFilter()
	Return
Endif
SetDefault(aReturn,cString)
If nLastKey = 27
	dbClearFilter()
	Return
Endif

RptStatus({|lEnd| R947Imp(@lEnd,wnRel,cString,Titulo)},titulo)  // Chamada do Relatorio

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ R947Imp  ³ Autor ³ Mary C. Hergert       ³ Data ³30/07/2004³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³ Carrega arquivo de trabalho com os movimentos de entrada,  ³±±
±±³Descricao ³ saida e estoque, conforme movimento Kardex e parametros    ³±±
±±³          ³ informados pelo usuario. Sera processado por GRUPO.        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MATR924                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/ 

Static FUNCTION R947Imp(lEnd,WnRel,cString,Titulo)
Local CbTxt,CbCont1
Local cProdAnt  := ""
Local cLocalAnt := ""
Local lFirst1   := .T.
Local aSalAtu   := {}
Local cCusto    :=""
Local nRec1,nRec2,nRec3,nSavRec,dDataIni,dDataFim,dCntData
Local nD1Qt,nD2Qt,nD3Qt
Local cPicD1Qt  := PesqPictQt("D1_QUANT" ,14)
Local cPicD2Qt  := PesqPictQt("D2_QUANT" ,14)
Local cPicD3Qt  := PesqPictQt("D3_QUANT" ,14)
Local nImpInc   := 0, aImpostos:={}
Local cDia,cPer,cProd,nSalEst,nPos:=0,aSalEst:={},aCampos:={}
Local cRetPE    := ""
Local aSalAlmo  :={}
Local cTRBSD1   := CriaTrab(,.f.)
Local cTRBSD2   := Subs(cTrbSD1,1,7)+"A"
Local cTRBSD3   := Subs(cTrbSD1,1,7)+"B"
Local aInfocabec:={}
Local cTRBSeek  := ""
Local nY		 :=0
Local lPerda    := .F.    
Local nQuantPerda := 0 
Local cPrAtivo  := GetNewPar("MV_PRATIVO","")
Local lImpPeri  := GetNewPar("MV_IMPPERI",.F.)
Local aTempDro	:= {'','',''}
Local lTempDro	:= HasTemplate("DRO")  
Local nQtdePerda :=0   
Local lPerdanf := .F.
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis tipo Local para SIGAVEI, SIGAPEC e SIGAOFI         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local cArq1 := "" 
Local nInd1 := 0
Local cInd1 := ""
Local lT	:= .F.
Local cImp	:= ""     
Local aArea := {}
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis tipo PRIVATE para SIGAVEI, SIGAPEC e SIGAOFI       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
PRIVATE cCODITE:= ''

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Lay-Out de Impressao do Relatorio                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
PRIVATE aL:=Array(19)
PRIVATE aDados:=Array(14)
Private cCampImp
Private nTamHist := 31

aL[01]:=		  "+--------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------+"
aL[02]:=STR0011	//"|                                                                 LIVRO DE REGISTRO ESPECIFICO                                                                                                           |"
aL[03]:=		  "|                                                                                                                                                                                                        |"
aL[04]:=STR0012	//"| EMPRESA:        #############################################                                                                                                                                          |"
aL[05]:=		  "|                                                                                                                                                                                                        |"
aL[06]:=STR0014	//"| INSCR.ESTADUAL: ################               C.N.P.J: ############                                                                                                                                   |"
aL[07]:=		  "|                                                                                                                                                                                                        |"
If lImpPeri
	aL[08]:=STR0016	//"| FOLHA:          ####                           PERIODO: ############################ de ####                                                                                                           |"
Else
	aL[08]:=	  "| FOLHA:          ####                       PERIODO: ########                                                                                                                                           |"
EndIf
aL[09]:=		  "|                                                                                                                                                                                                        |"
aL[10]:=STR0018	//"| PRODUTO:        ############################## PRINCIPIO ATIVO: ####################          GRUPO: ###################################                                                               |"
aL[11]:=		  "|                                                                                                                                                                                                        |"
aL[12]:=		  "|--------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|"
aL[13]:=STR0019	//"|         DATA          |                                 |                   MOVIMENTO                   |               |                                |                                             |"
aL[14]:=STR0020	//"|-----------------------|            HISTORICO            |-----------------------------------------------|    ESTOQUE    |  ASSINATURA DO RESP. TECNICO   |                OBSERVACOES                  |"
aL[15]:=STR0021	//"|  DIA  |  MES  |  ANO  |                                 |    ENTRADA    |     SAIDA     |    PERDAS     |               |                                |                                             |"
aL[16]:=		  "|=======+=======+=======+=================================|===============+===============+===============+===============+================================+=============================================|"
aL[17]:=		  "|  ##   |  ##   |  #### | ############################### | ############# | ############# | ############# | ############# |                                | ########################################### |"
aL[18]:=		  "|--------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|"

If lTempDro
	aL[13]:=	  "|         DATA          |                                                     |                   MOVIMENTO                   |               |                                |                         |"
	aL[14]:=	  "|-----------------------|            HISTORICO                                |-----------------------------------------------|    ESTOQUE    |  ASSINATURA DO RESP. TECNICO   |       OBSERVACOES       |"
	aL[15]:=	  "|  DIA  |  MES  |  ANO  |                                                     |    ENTRADA    |     SAIDA     |    PERDAS     |               |                                |                         |"
	aL[16]:=	  "|=======+=======+=======+=====================================================|===============+===============+===============+===============+================================+=========================|"
	aL[17]:=   	  "|  ##   |  ##   |  #### | ################################################### | ############# | ############# | ############# | ############# |                                | ####################### |"
    nTamHist := 51
EndIf	

If Empty(cPrAtivo) .Or. SB5->(FieldPos(cPrAtivo)) == 0
	cPrAtivo := ""
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para Impressao do Cabecalho e Rodape    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
li       := 80
dDataIni := mv_par04
dDataFim := mv_par05
nPaginas := IIF(mv_par08<=1,2,mv_par08)
//Substr(Alltrim(Str(Year(MV_PAR03))),3))
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa o codigo de caracter Normal da impressora ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nTipo  := 18
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria array para gerar arquivo de trabalho            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AADD(aCampos,{ "PERIODO"	,"C",06,0 } )
AADD(aCampos,{ "PRODUTO"	,"C",15,0 } )
AADD(aCampos,{ "ESPECIE"	,"C",05,0 } )
AADD(aCampos,{ "SERIE"		,"C",03,0 } )
AADD(aCampos,{ "NUMERO"		,"C",12,0 } )
AADD(aCampos,{ "EMISSAO"	,"D",08,0 } )
AADD(aCampos,{ "DTDIGIT"	,"D",08,0 } )
AADD(aCampos,{ "DIA"		,"C",02,0 } )
AADD(aCampos,{ "CC"			,"C",15,0 } )
AADD(aCampos,{ "CF"			,"C",04,0 } )
AADD(aCampos,{ "ES"			,"C",03,0 } )
AADD(aCampos,{ "COD"		,"C",01,0 } )
AADD(aCampos,{ "QTDE"		,"N",16,3 } )
AADD(aCampos,{ "ESTOQUE"	,"N",16,3 } )
AADD(aCampos,{ "DESCRICAO"	,"C",30,0 } )
AADD(aCampos,{ "CONVDIPI"	,"N",09,4 } )
AADD(aCampos,{ "UMDIPI"		,"C",03,0 } )
AADD(aCampos,{ "UM"			,"C",02,0 } )
AADD(aCampos,{ "POSIPI"		,"C",10,0 } )
AADD(aCampos,{ "FLAG"		,"C",01,0 } )
AADD(aCampos,{ "TIPO"		,"C",02,0 } )
AADD(aCampos,{ "GRUPO"		,"C",04,0 } )
AADD(aCampos,{ "GRUPON"		,"C",30,0 } ) 
AADD(aCampos,{ "PRATIVO"	,"C",30,0 } )  
AADD(aCampos,{ "HISTORICO"	,"C",09,0 } )
AADD(aCampos,{ "FORNECE"	,"C",40,0 } )
If lTempDro
	AADD(aCampos,{ "CLIENTE"	,"C",40,0 } )
	AADD(aCampos,{ "RECEITA"	,"C",10,0 } )
	AADD(aCampos,{ "ENDERECO"   ,"C",20,0 } )
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria arquivo de trabalho                                        ³
//³ O indice devera ser sempre pela DTDIGIT conforme IOB - 25/02/02 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄLarsonÄÄÙ
If aReturn[8] == 1
	//Por Codigo
	cIndice1  := "PERIODO+PRODUTO+FLAG+DTOS(DTDIGIT)"
	cTRBSeek  := "SB1->B1_COD"
ElseIf aReturn[8] == 2
	//Por Descricao
	cIndice1  := "PERIODO+DESCRICAO+PRODUTO+FLAG+DTOS(DTDIGIT)"
	cTRBSeek  := "SB1->B1_DESC"
EndIf	

cArqTrab1 := CriaTrab(aCampos)
USE &cArqTrab1 ALIAS TRB NEW      
IndRegua("TRB",Left(cArqTrab1,7)+"I",cIndice1,,,STR0012)	//"Selecionando Registros..."
#IFNDEF TOP
	dbClearIndex()
	dbSetIndex(Left(cArqTrab1,7)+"I"+OrdBagExt())
#ENDIF

//--> TRB : Processar sempre com ordem 1 (Por Produto)
dbSetOrder(1)
dbGoTop()
*------------------------- Pega a data inicial ideal no SD1
dbSelectArea("SD1")
nSavRec  := recno()
dbSetOrder(6)
dbSeeK(xSD1  + DTOS(mv_par04),.T.)
If Day(D1_DTDIGIT) > 0
	dDataIni := D1_DTDIGIT
EndIf
*------------------------- Pega a data final ideal no SD1
dbSeeK(xSD1 +DTOS(mv_par05)+"zzzz",.T.)
If !BOF()
	dbSkip(-1)
Endif
If Day(D1_DTDIGIT) > 0 .and. D1_DTDIGIT <= mv_par05
	dDataFim := D1_DTDIGIT
EndIf
GoTo nSavRec
*--------------------------------------------------------------

*------------------------- Pega a data inicial ideal no SD2
dbSelectArea("SD2")
nSavRec := recno()
dbSetOrder(5)
dbSeeK(xSD2 +DTOS(mv_par04),.T.)
If !EOF() .And. D2_EMISSAO < dDataIni
	If Day(D2_EMISSAO) > 0
		dDataIni := D2_EMISSAO
	EndIf
Endif
*------------------------- Pega a data final ideal no SD2
dbSeeK(xSD2 +DTOS(mv_par05)+"zzzz",.T.)
If !BOF()
	dbSkip(-1)
EndIf
IF D2_EMISSAO > dDataFim .and. D2_EMISSAO <= mv_par05
	dDataFim := D2_EMISSAO
Endif
GoTo nSavRec
*--------------------------------------------------------------

*------------------------- Pega a data inicial ideal no SD3
dbSelectArea("SD3")
nSavRec := recno()
dbSetOrder(6)
dbSeeK(xSD3 +DTOS(mv_par04),.T.)
If !EOF() .And. D3_EMISSAO < dDataIni
	If Day(D3_EMISSAO) > 0
		dDataIni := D3_EMISSAO
	EndIf
Endif
*------------------------- Pega a data final ideal no SD3
dbSeeK(xSD3 +DTOS(mv_par05)+"zzzz",.T.)
If !BOF()
	dbSkip(-1)
EndIf
If D3_EMISSAO > dDataFim .and. D3_EMISSAO <= mv_par05
	dDataFim := D3_EMISSAO
Endif
GoTo nSavRec
*--------------------------------------------------------------

dbSelectArea("SB2")
dbSetOrder(1)
dbSelectArea("SB1")
dbSetOrder(aReturn[8])

IF aReturn[8] == 1
	dbseek(xSB1 + mv_par01,.T.)
Else
	dbSeek(xSB1 ,.T.)
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Impressao de Termo / Livro                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Do Case
Case mv_par10==1 ; lImpLivro:=.t. ; lImpTermos:=.f.
Case mv_par10==2 ; lImpLivro:=.f. ; lImpTermos:=.t.
Case mv_par10==3 ; lImpLivro:=.t. ; lImpTermos:=.t.
EndCase

nTamReg:=LastRec()
nTamReg:=IIf(nTamReg>0,nTamReg,1)
SetRegua(nTamReg)

While !Eof() .and. B1_FILIAL = xSB1 .and. lImpLivro
	IncRegua()
	SysRefresh()
	IF lEnd
		@PROW()+1,001 PSAY STR0023	//"CANCELADO PELO OPERADOR"
		EXIT
	ENDIF

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Filtra pelo intervalo do tipos e Mao de Obra   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("SB1")
	lT := .F.

	If aReturn[8] == 1 .and. B1_COD > mv_par02
		Exit
	Endif
    

    SB5->(dbSetOrder(1))
   	SB5->(dbSeek(xFilial("SB5")+SB1->B1_COD))
   	cImp:=Iif (SB5->B5_COD == B1_COD, Iif(Empty(SB5->B5_IMPGRUP), "N", SB5->B5_IMPGRUP), "N")
		
	If ( B1_GRUPO <> mv_par03 ) .or. ;
		Upper(Subs(B1_COD,1,3)) == "MOD" .or. B1_COD > mv_par02 .or. ;
		B1_COD < mv_par01 .Or. iif(cImp=" ","N",cImp) == "N"

		lT := .T.
	Endif

	IF lT
		dbSkip()
		Loop
	ENDIF

	aSalAtu 	:= CalcEst(SB1->B1_COD,mv_par07,mv_par04)

	cProdAnt 	:= SB1->B1_COD
	aSalAtu[1] 	:= IIF(SB5->B5_CONVDIPI > 0,aSalAtu[1] * SB5->B5_CONVDIPI,aSalAtu[1])
	cLocalAnt 	:= mv_par07
	dCntData  	:= dDataIni
	nRec1		:= 0	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Posiciona Arq. de Movimentacoes.   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("SD1")
	dbSetOrder(7)
	dbSeek(xSD1 + SB1->B1_COD + mv_par07 + dtos(mv_par04),.t.)
	dbSelectArea("SD2")
	dbSetOrder(6)
	dbSeek(xSD2 + SB1->B1_COD + mv_par07 + dtos(mv_par04),.t.)
	dbSelectArea("SD3")
	dbSetOrder(7)
	dbSeek(xSD3 + SB1->B1_COD + mv_par07 + dtos(mv_par04),.t.)
	dbSelectArea("SF1")
	dbSetOrder(1)
	dbSelectArea("SF2")
	dbSetOrder(1)
	
	While dCntData <= dDataFim
		cPer := STR(Year(dCntData),4)+STR(Month(dCntData),2)	
		dbSelectArea("SD1")
		While !Eof() .And. D1_DTDIGIT == dCntData .And. D1_COD == cProdAnt .And. D1_Local == cLocalAnt
			#IFDEF SHELL
				If SD1->D1_CANCEL == "S"
					dbSkip()
					Loop
				End
			#ENDIF
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Despreza Notas Fiscais Lancadas Pelo Modulo do Livro Fiscal  ³
			//³ e de complemento de ICMS.                                    ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If (D1_ORIGLAN$"LF") .Or. (D1_TIPO=="I")
				dbSkip()
				Loop
			EndIf
			nD1Qt := IIF (SB5->B5_CONVDIPI > 0, SD1->D1_QUANT * SB5->B5_CONVDIPI,SD1->D1_QUANT)
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Verifica se o TES atualiza estoque  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			dbSelectArea("SF4")
			dbSeek(xSF4 + SD1->D1_TES)
			dbSelectArea("SD1")
			If SF4->F4_ESTOQUE != "S"
				dbSkip()
				Loop
			EndIf
			
			SF1->(dbseek(xSF1 +SD1->D1_DOC+SD1->D1_SERIE+SD1->D1_FORNECE+SD1->D1_LOJA)) //posiciona o cabecalho da nota
			
			lT := .F.		
			If TRB->(dbSeek(cPer + &(cTRBSeek) + If(aReturn[8] <> 1, &("SB1->B1_COD"), "") + 'S'))
				lT := .T.
			EndIf

			IF lT
				RecLock("TRB",.F.)
				TRB->FLAG := " "
			Else	
				RecLock("TRB",.T.)
			EndIf

			TRB->PERIODO  := iif(lImpPeri,'',STR(Year(SD1->D1_DTDIGIT),4)+STR(Month(SD1->D1_DTDIGIT),2)) 
			TRB->PRODUTO  := SD1->D1_COD
			TRB->DESCRICAO:= SB1->B1_DESC
			TRB->PRATIVO  := SB5->&(cPrAtivo)
			TRB->TIPO     := SB1->B1_TIPO
			TRB->GRUPO    := SB1->B1_GRUPO
			SBM->(dbSetOrder(1))
   		SBM->(dbSeek(xFilial("SBM")+SB1->B1_GRUPO))
			TRB->GRUPON   := SBM->BM_DESC
			TRB->CONVDIPI := SB5->B5_CONVDIPI
			TRB->UMDIPI   := SB5->B5_UMDIPI
			TRB->UM       := SB1->B1_UM
			TRB->POSIPI   := SB1->B1_POSIPI
			If SF1->(dbSeek(xSF1 +SD1->D1_DOC+SD1->D1_SERIE+SD1->D1_FORNECE+SD1->D1_LOJA))
				TRB->ESPECIE := SF1->F1_ESPECIE
			Else
				TRB->ESPECIE := "  "
			EndIf
			TRB->SERIE  := SerieNfId("SD1",2,"D1_SERIE")
			TRB->NUMERO := SD1->D1_DOC
			TRB->EMISSAO:= SD1->D1_EMISSAO
			TRB->DTDIGIT:= SD1->D1_DTDIGIT
			TRB->CC     := SD1->D1_CC
			TRB->CF     := IIf(cPaisLoc=="BRA",SD1->D1_CF," ")
			TRB->ES     := " E "
			TRB->COD    := "1"
			TRB->QTDE   := nD1QT
			If SF1->(dbSeek(xSF1 +SD1->D1_DOC+SD1->D1_SERIE+SD1->D1_FORNECE+SD1->D1_LOJA))
				TRB->HISTORICO := SD1->D1_DOC
			Else
				TRB->HISTORICO := ""
			EndIf
			dbSelectArea("SA2")
			dbSetOrder(1)
			If dbSeek(xFilial("SA2")+SD1->D1_FORNECE+SD1->D1_LOJA)
				TRB->FORNECE	:= SA2->A2_NOME
			Else
				TRB->FORNECE	:= ""
			EndIf
			aSalAtu[1] += nD1QT
			aSalAtu[7] += SD1->D1_QTSEGUM
			TRB->ESTOQUE := aSalAtu[1]
			MsUnlock()
			nRec1++
			dbSelectArea("SD1")
			dbSkip()
		EndDo
		
		dbSelectArea("SD3")
		While !Eof() .And. D3_EMISSAO == dCntData .And. D3_COD == cProdAnt .And. D3_Local == cLocalAnt
			nD3Qt := IIF (SB5->B5_CONVDIPI > 0, SD3->D3_QUANT * SB5->B5_CONVDIPI,SD3->D3_QUANT)            
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Verifica se o movimento e de Perda.                                            ³
			//³Apenas para os casos de lancamentos de requisicoes que indicam perda de estoque³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
         lPerda 		:= .F.    
         nQuantPerda := 0
         If Empty(SD3->D3_OP) .And. SD3->D3_TM > "500" .And. SD3->D3_CF <> "RE4" .And. SD3->D3_CF <> "DE4" .And. SD3->D3_QUANT > 0 .And. SD3->D3_TM >= mv_par16 .And. SD3->D3_TM <= mv_par17
            lPerda 		:= .T.
            nQuantPerda  := SD3->D3_QUANT
         Endif            
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Verifica se o movimento e de Perda.                                            ³
			//³Apenas para os casos de producao com perda de material                         ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
         If !Empty(SD3->D3_OP) .And. Substr(SD3->D3_CF,1,2) = "PR" .And. SD3->D3_PERDA > 0
            lPerda 		:= .T.
            nQuantPerda  := SD3->D3_PERDA
         Endif

			If !D3Valido()
				dbSkip()
				Loop
			EndIf
			
			lT := .F.
			If TRB->(dbSeek(cPer + &(cTRBSeek) + If(aReturn[8] <> 1, &("SB1->B1_COD"), "") + 'S'))
		    	lT := .T.
			EndIf

        	IF lT
				RecLock("TRB",.F.)
				TRB->FLAG := " "
			Else	
				RecLock("TRB",.T.)
			EndIf
           
			TRB->PERIODO  := iif(lImpPeri,'',STR(Year(SD3->D3_EMISSAO),4)+STR(Month(SD3->D3_EMISSAO),2)) 	
			TRB->PRODUTO  := SD3->D3_COD
			TRB->DESCRICAO:= SB1->B1_DESC
			TRB->PRATIVO  := SB5->&(cPrAtivo)
			TRB->TIPO     := SB1->B1_TIPO
			TRB->GRUPO    := SB1->B1_GRUPO
			SBM->(dbSetOrder(1))
  			SBM->(dbSeek(xFilial("SBM")+SB1->B1_GRUPO))
			TRB->GRUPON   := SBM->BM_DESC
			TRB->CONVDIPI := SB5->B5_CONVDIPI
			TRB->UMDIPI   := SB5->B5_UMDIPI
			TRB->UM       := SB1->B1_UM
			TRB->POSIPI   := SB1->B1_POSIPI
			TRB->NUMERO   := SD3->D3_DOC
			TRB->EMISSAO  := SD3->D3_EMISSAO
			TRB->DTDIGIT  := SD3->D3_EMISSAO
			TRB->CC       := SD3->D3_CC
			TRB->CF       := IIf(cPaisLoc=="BRA",SD3->D3_CF," ")
			TRB->ES       := IIF(lPerda," P ",IIF( Val(SD3->D3_TM) <= 500 ," E "," S "))
			TRB->COD      := "1"
			TRB->QTDE     := nD3QT
			If SD3->D3_TM <= "500" 		// Entradas
				aSalAtu[1]	+= nD3QT
				aSalAtu[7]	+= SD3->D3_QTSEGUM
			Elseif !lPerda				// Saidas
				aSalAtu[1]	-= nD3QT
				aSalAtu[7]	-= SD3->D3_QTSEGUM
			Else						// Perdas
				aSalAtu[1]	-= nQuantPerda
				aSalAtu[7]	-= nQuantPerda
				TRB->QTDE   := nQuantPerda
			Endif
			TRB->ESTOQUE := asalAtu[1]
			MsUnlock()
			nRec1++
			dbSelectArea("SD3")
			dbSkip()
		EndDo
		
		dbSelectArea("SD2")
		While !Eof() .And. D2_EMISSAO == dCntData .And. D2_COD == cProdAnt .And. D2_Local == cLocalAnt
			#IFDEF SHELL
				If SD2->D2_CANCEL == "S"
					dbSkip()
					Loop
				End
			#ENDIF
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Despreza Notas Fiscais Lancadas Pelo Modulo do Livro Fiscal  ³
			//³ e de complementos de preco e impostos.                       ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If (SD2->D2_ORIGLAN=="LF") .Or. (SD2->D2_TIPO$"CPI")
				dbSkip()
				Loop
			EndIf
			nD2Qt := IIF (SB5->B5_CONVDIPI > 0, SD2->D2_QUANT * SB5->B5_CONVDIPI,SD2->D2_QUANT)
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Verifica se o TES atualiza estoque ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			dbSelectArea("SF4")
			dbSeek(xSF4 +SD2->D2_TES)
			dbSelectArea("SD2")
			If SF4->F4_ESTOQUE != "S"
				dbSkip()
				Loop
			EndIf
			
			SF2->(dbseek(xSF2 +SD2->D2_DOC+SD2->D2_SERIE+SD2->D2_CLIENTE+SD2->D2_LOJA)) //posiciona o cabecalho da nota
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Verifica se o movimento e de Perda atraves do CFOP                              ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ									
			lPerdanf := .F.
			If (AllTrim(SD2->D2_CF)$mv_par18)	
				lPerdanf := .T.
            nQtdePerda  := SD2->D2_QUANT
  			Endif

     		lT := .F.
			If TRB->(dbSeek(cPer + &(cTRBSeek) + If(aReturn[8] <> 1, &("SB1->B1_COD"), "") + 'S'))
	         lT := .T.
			EndIf

        	IF lT
				RecLock("TRB",.F.)
				TRB->FLAG := " "
			Else	
				RecLock("TRB",.T.)
			EndIf
                                                    
			TRB->PERIODO  := iif(lImpPeri,'',STR(Year(SD2->D2_EMISSAO),4)+STR(Month(SD2->D2_EMISSAO),2)) 			
			TRB->PRODUTO  := SD2->D2_COD
			TRB->DESCRICAO:= SB1->B1_DESC 
			TRB->PRATIVO  := SB5->&(cPrAtivo)
			TRB->TIPO     := SB1->B1_TIPO
			TRB->GRUPO    := SB1->B1_GRUPO
			SBM->(dbSetOrder(1))
  			SBM->(dbSeek(xFilial("SBM")+SB1->B1_GRUPO))
			TRB->GRUPON   := SBM->BM_DESC
			TRB->CONVDIPI := SB5->B5_CONVDIPI
			TRB->UMDIPI   := SB5->B5_UMDIPI
			TRB->UM       := SB1->B1_UM
			TRB->POSIPI   := SB1->B1_POSIPI
			If SF2->(dbSeek(xSF2 +SD2->D2_DOC+SD2->D2_SERIE+SD2->D2_CLIENTE+SD2->D2_LOJA))
				TRB->ESPECIE := SF2->F2_ESPECIE
			Else
				TRB->ESPECIE := "  "
			EndIf
			If lTempDro  
				If SB1->B1_PSICOTR == "1"   
					aArea := TRB->(GetArea())
					aTempDro := T_DroLK9LF(SD2->D2_EMISSAO, SD2->D2_DOC, SD2->D2_SERIE, SD2->D2_COD, SD2->D2_QUANT)
				   RestArea(aArea)
					TRB->RECEITA	:= aTempDro[1]
					TRB->CLIENTE   	:= aTempDro[2]
					TRB->ENDERECO 	:= aTempDro[3] 					
				EndIf
			EndIf
			TRB->SERIE    := SerieNfId("SD2",2,"D2_SERIE")
			TRB->NUMERO   := SD2->D2_DOC
			TRB->EMISSAO  := SD2->D2_EMISSAO
			TRB->DTDIGIT  := SD2->D2_EMISSAO
			If SF2->(dbSeek(xSF2 +SD2->D2_DOC+SD2->D2_SERIE+SD2->D2_CLIENTE+SD2->D2_LOJA))
				TRB->HISTORICO := SD2->D2_DOC
			Else
				TRB->HISTORICO := ""
			EndIf
			TRB->CF       := IIf(cPaisLoc=="BRA",SD2->D2_CF," ")
			TRB->ES       := IIF(lPerdanf," P "," S ")
			TRB->COD      := "1"
			TRB->QTDE     := nD2QT
			If !lPerdanf			// Saidas				
		   	aSalAtu[1]	  -= nD2QT
				aSalAtu[7]	  -= SD2->D2_QTSEGUM
			Else						// Perdas
				aSalAtu[1]	-= nQtdePerda
				aSalAtu[7]	-= nQtdePerda
				TRB->QTDE   := nQtdePerda
			Endif

			TRB->ESTOQUE := aSalAtu[1]
			MsUnlock()
			nRec1++
			dbSelectArea("SD2")
			dbSkip()
		EndDo
		
		If nRec1 == 0
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Verifica se deve ou nao listar os produtos s/movimento ³
			//³ Caso liste o produto, grava produto com TRB->FLAG = S  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If mv_par06 == 1 .Or. (aSalAtu[1] > 0 .And. mv_par12 ==1)
			
				lT	:= .F.
				If TRB->(dbSeek(cPer + &(cTRBSeek) + If(aReturn[8] <> 1, &("SB1->B1_COD"), "") + 'S'))
					lT	:= .T.
				ENDIF

				IF lT
					RecLock("TRB",.F.)
				Else	
					RecLock("TRB",.T.)			
					TRB->PERIODO  := iif(lImpPeri,'',cPer)
					TRB->PRODUTO  := SB1->B1_COD
					TRB->FLAG     := 'S'
					TRB->DESCRICAO:= SB1->B1_DESC
					TRB->PRATIVO  := SB5->&(cPrAtivo)
					TRB->TIPO     := SB1->B1_TIPO
					TRB->GRUPO    := SB1->B1_GRUPO
					SBM->(dbSetOrder(1))
	   			SBM->(dbSeek(xFilial("SBM")+SB1->B1_GRUPO))
					TRB->GRUPON   := SBM->BM_DESC
					TRB->CONVDIPI := SB5->B5_CONVDIPI
					TRB->UMDIPI   := SB5->B5_UMDIPI
					TRB->UM       := SB1->B1_UM
					TRB->POSIPI   := SB1->B1_POSIPI
				EndIf
				If mv_par12 == 1
					TRB->ESTOQUE  := aSalAtu[1]
				EndIf
				MsUnlock()
			EndIf
		EndIf
		dCntData++	
		
		If cPer <> (STR(Year(dCntData),4)+STR(Month(dCntData),2))
			nRec1 := 0
		EndIf
	EndDo
	
	dbSelectArea("SB1")
	dbSkip()
EndDo

dbSelectArea( "TRB" )

If aReturn[8] > 1
	If aReturn[8] == 2	
		cIndice2 := "PERIODO+DESCRICAO+PRODUTO+FLAG+DTOS(DTDIGIT)"
	EndIf
	cArqTrab2 := CriaTrab(Nil,.F.)
	IndRegua("TRB",cArqTrab2,cIndice2,,,STR0012)				//"Selecionando Registros..."
	#IFNDEF TOP
		dbClearIndex()
		dbSetIndex(Left(cArqTrab1,7)+"I"+OrdBagExt())
		dbSetIndex(cArqTrab2+OrdBagExt())
	#ENDIF
EndIf	

dbGoTop()
SetRegua(LastRec())

nEntDay :=nSaiDay:=nValEntDay:=nValSaiDay:=nIpiEntDay:=nIpiSaiDay:=nPerDay:=0
nEntPer :=nSaiPer:=nValEntPer:=nValSaiPer:=nIpiEntPer:=nIpiSaiPer:=nPerPer:=0
nSalEst :=0
aSalAtu :={}

While ( !EOF() )
	dbSelectArea( "TRB" )
	IncRegua()
	SysRefresh()
	
	If lEnd
		@PROW()+1,001 PSAY STR0023	//"CANCELADO PELO OPERADOR"
		Exit
	EndIf
	
	IF li > 59
		R470Cabec(@Li,@nPaginas)
	EndIF
	
	lImpr:= .t.
	cDia :=StrZero(Day(TRB->DTDIGIT),2)
	cProd:=TRB->PRODUTO
	cPer :=TRB->PERIODO
	aInfoCabec:=	{TRB->PRODUTO+" - "+SUBS(TRB->DESCRICAO,1,30),SUBS(TRB->PRATIVO,1,30),;
				 		IIF(TRB->CONVDIPI > 0, TRB->UMDIPI, TRB->UM),;
				  		TRB->POSIPI;
					}

	If nSalEst == 0
		dbSelectArea("SB2")
		dbSetOrder(1)
		dbSeek(xSB2 + cProd + mv_par07)
		nPos := ASCAN(aSalEst,{|x| x[1] == cProd})
		If !Eof() .And. nPos == 0
			aSalAtu := CalcEst(cProd,mv_par07,mv_par04)
			dbSelectArea("SB5")
			dbSeek(xSB5 + cProd)
			nSalEst := aSalAtu[1] := IIF(SB5->B5_CONVDIPI > 0,aSalAtu[1] * SB5->B5_CONVDIPI,aSalAtu[1])
		EndIf
		dbSelectArea( "TRB" )	
	EndIf
	
	If TRB->FLAG == 'S'
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica se ha produtos sem movimentos				   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aDados:=Array(14)
		If mv_par12 == 1
			aDados[04]:=STR0024	//"Saldo Inicial:"
			aDados[08]:=Transform(nSalEst,cPicD1Qt)
			FmtLin(@aDados,aL[17],,,@Li)
		EndIf	
		aDados[04]:=STR0027		//"<< Nao houve movimentacao para este produto >>"
		FmtLin(@aDados,aL[17],,,@Li)
		aDados := Array(14)
		If mv_par12 == 1
			aDados[04]:=STR0026	//"Total do Periodo:"
			aDados[08]:=Transform(nSalEst,cPicD1Qt)
		EndIf	
		FmtLin(@aDados,aL[17],,,@Li)
		While Li<60
			FmtLin(@aDados,aL[17],,,@Li)
		End
		FmtLin(,aL[01],,,@Li)
		Li:=80
		lImpr  := .f.
		lFirst1:= .f.
	EndIF
	
	If lFirst1	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Imprime Saldo Inicial do Produto ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aDados:=Array(14)
		aDados[04]:=STR0024		//"Saldo Inicial:"
		aDados[08]:=Transform(nSalEst,cPicD1Qt)
		FmtLin(@aDados,aL[17],,,@Li)
		lFirst1 := .f.
	EndIf
	
	If lImpr
		aDados     := Array(14) //linha 1 - imprime toda linha 
      aDados1    := Array(14) //linha 2 - imprime apenas o complemento do histórico 
      aDados2    := Array(14) //linha 3 - imprime apenas o complemento do histórico 
		aDados[01] := StrZero(Day(TRB->DTDIGIT),2)
		aDados[02] := StrZero(Month(TRB->DTDIGIT),2)
		aDados[03] := StrZero(Year(TRB->DTDIGIT),4)
		If lTempDro .AND. Empty(TRB->FORNECE) .AND. !Empty(TRB->RECEITA)
		  	aDados[04] := TRB->RECEITA+"|"+TRB->CLIENTE+"|"+TRB->ENDERECO
		Else   			 
			aDados[04] := "NF"+TRB->HISTORICO+"|"+TRB->FORNECE // Historico
		EndIf
        //Verifica se o histórico é maior que o layout e quebra a linha
        if len(alltrim(aDados[04])) > nTamHist
           aDados1[04] := substr(aDados[04],nTamHist+1,len(aDados[04]))
           aDados[04]  := substr(aDados[04],1,nTamHist)
           if len(aDados1[04]) > nTamHist
              aDados2[04] := substr(aDados1[04],nTamHist+1,nTamHist)
              aDados1[04] := substr(aDados1[04],1,nTamHist)
           endif
        endif
		aDados[05] := Iif(TRB->ES == " E ",Transform(TRB->QTDE,cPicD1Qt),"")
		aDados[06] := Iif(TRB->ES == " S ",Transform(TRB->QTDE,cPicD1Qt),"")
		aDados[07] := Iif(TRB->ES == " P ",Transform(TRB->QTDE,cPicD1Qt),"")
		aDados[08] := Transform(TRB->ESTOQUE,cPicD1Qt)
		aDados[09] := "" // Observacoes
		FmtLin(@aDados,aL[17],,,@Li)
        //histórico linha 2
        if !empty(aDados1[4])
           FmtLin(@aDados1,aL[17],,,@Li)
        endif                
        //histórico linha 3
        if !empty(aDados2[4])
           FmtLin(@aDados2,aL[17],,,@Li)
        endif
		
		// Saldo Em Estoque do Produto
		nSalEst := TRB->ESTOQUE
		
		If TRB->ES == " S " 
			nSaiDay    += TRB->QTDE
			nSaiPer    += TRB->QTDE
		ElseIf TRB->ES == " E "	
			nEntDay    += TRB->QTDE
			nEntPer    += TRB->QTDE
		ElseIf TRB->ES == " P " 
			nPerDay    += TRB->QTDE
			nPerPer    += TRB->QTDE
		Endif
	EndIf
	
	dbSelectArea( "TRB" )
	dbSkip()
	
	// Total do Dia
	If (nEntDay+nSaiDay+nPerDay) > 0 .And. mv_par11 == 1 .And. cDia <> StrZero(Day(TRB->DTDIGIT),2)
		If li > 56
			aDados:=Array(14)
			R470Cabec(@Li,@nPaginas,aInfoCabec)
		EndIf
		aDados:=Array(14)
		FmtLin(@aDados,aL[17],,,@Li)
		aDados[04]:=STR0025+cDIA+":"		//"Sub-Total do Dia "
		aDados[05]:=Transform(nEntDay,cPicD1Qt)
		aDados[06]:=Transform(nSaiDay,cPicD1Qt)
		aDados[07]:=Transform(nPerDay,cPicD1Qt)
		aDados[08]:=Transform(nSalEst,cPicD1Qt)
		FmtLin(@aDados,aL[17],,,@Li)
		nEntDay:=nSaiDay:=nValEntDay:=nValSaiDay:=nIpiEntDay:=nIpiSaiDay:=nPerDay:=0
		If Li > 56
			While Li < 60
				FmtLin(@aDados,aL[17],,,@Li)
				If Li == 60
					FmtLin(,aL[01],,,@Li)
				EndIf
			EndDo
		Else	
			FmtLin(@aDados,aL[17],,,@Li)
		EndIf
	Endif
	
	// Total do Periodo 
	If lImpPeri  
		If cProd <> TRB->PRODUTO 
			If lImpr
				If li > 56
					aDados:=Array(14)
					R470Cabec(@Li,@nPaginas)
				EndIF
				aDados:=Array(14)
				aDados[04]:=STR0026	//"Total do Periodo:"
				aDados[05]:=Transform(nEntPer,cPicD1Qt)
				aDados[06]:=Transform(nSaiPer,cPicD1Qt)
				aDados[07]:=Transform(nPerPer,cPicD1Qt)
				aDados[08]:=Transform(nSalEst,cPicD1Qt)
				FmtLin(@aDados,aL[17],,,@Li)
				While Li < 60
					FmtLin(@aDados,aL[17],,,@Li)
					If Li == 60
						FmtLin(,aL[01],,,@Li)
					EndIf
				End
			EndIf
			
			lFirst1 := .t.
			// Procurar Totais do Produto no aSalEst		
			nPos := ASCAN(aSalEst,{|x| x[1] == cProd})
			If nPos == 0
				AADD(aSalEst,{cProd,nSalEst})
			Else	
				// Grava Saldos do Produto Totalizado no Periodo no aSalEst
			   aSalEst[nPos,2]:=nSalEst
			EndIf	
			
			nEntDay:=nSaiDay:=nValEntDay:=nValSaiDay:=nIpiEntDay:=nIpiSaiDay:=nPerDay:=0
			nEntPer:=nSaiPer:=nValEntPer:=nValSaiPer:=nIpiEntPer:=nIpiSaiPer:=nSalEst:=nPerPer:=0
			
			// Procura Saldos Iniciais do Proximo Produto no aSalEst
			nPos := ASCAN(aSalEst,{|x| x[1] == TRB->PRODUTO})
			If nPos > 0
				If mv_par15 == 1 .And. nPaginas == mv_par14
					nPaginas:= IIF(mv_par08<=1,2,mv_par08)
				EndIf	
				nSalEst := aSalEst[nPos,2]
			EndIf
		EndIf
	Else
		If cProd <> TRB->PRODUTO .Or. cPer <> TRB->PERIODO
			If lImpr
				If li > 56
					aDados:=Array(14)
					R470Cabec(@Li,@nPaginas)
				EndIF
				aDados:=Array(14)
				aDados[04]:=STR0026	//"Total do Periodo:"
				aDados[05]:=Transform(nEntPer,cPicD1Qt)
				aDados[06]:=Transform(nSaiPer,cPicD1Qt)
				aDados[07]:=Transform(nPerPer,cPicD1Qt)
				aDados[08]:=Transform(nSalEst,cPicD1Qt)
				FmtLin(@aDados,aL[17],,,@Li)
				While Li < 60
					FmtLin(@aDados,aL[17],,,@Li)
					If Li == 60
						FmtLin(,aL[01],,,@Li)
					EndIf
				End
			EndIf
			
			lFirst1 := .t.
			// Procurar Totais do Produto no aSalEst		
			nPos := ASCAN(aSalEst,{|x| x[1] == cProd})
			If nPos == 0
				AADD(aSalEst,{cProd,nSalEst})
			Else	
				// Grava Saldos do Produto Totalizado no Periodo no aSalEst
				aSalEst[nPos,2]:=nSalEst
			EndIf	
			
			nEntDay:=nSaiDay:=nValEntDay:=nValSaiDay:=nIpiEntDay:=nIpiSaiDay:=nPerDay:=0
			nEntPer:=nSaiPer:=nValEntPer:=nValSaiPer:=nIpiEntPer:=nIpiSaiPer:=nSalEst:=nPerPer:=0
			
			// Procura Saldos Iniciais do Proximo Produto no aSalEst
			nPos := ASCAN(aSalEst,{|x| x[1] == TRB->PRODUTO})
			If nPos > 0
				If mv_par15 == 1 .And. nPaginas == mv_par14
					nPaginas:= IIF(mv_par08<=1,2,mv_par08)
				EndIf	
				nSalEst := aSalEst[nPos,2]
			EndIf
		EndIf	
	EndIf
EndDo

dbSelectArea("SB1")
dbClearFilter()
IF !EMPTY(cArq1) .AND. FILE(cArq1 + OrdBagExt())
	RetIndex('SB1')
	FERASE(cArq1 + OrdBagExt())
ENDIF
dbSetOrder(1)
dbSelectArea("SB2")
dbSetOrder(1)

dbSelectArea("SD1")
dbSetOrder(1)

dbSelectArea("SD2")
dbSetOrder(1)

dbSelectArea("SD3")
dbSetOrder(1)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Impressao de Termos Abertura e Encerramento                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lImpTermos // Impressao dos Termos
	cArqAbert := GetMV("MV_RMEDAB")
	cArqEncer := GetMV("MV_RMEDEN")
	SBM->(dbSetOrder(1))
	SBM->(dbSeek(xFilial("SBM")+mv_par03))
    Iif(!Empty(cArqAbert),RptStatus({|| ImprimeTermo(mv_par14,cArqAbert,220,cPerg,Upper(SBM->BM_DESC))},Titulo),.T.)
    Iif(!Empty(cArqEncer),RptStatus({|| ImprimeTermo(mv_par14,cArqEncer,220,cPerg,Upper(SBM->BM_DESC))},Titulo),.T.)
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Restaura Ambiente                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If aReturn[5] = 1
	Set Printer TO
	dbCommitAll()
	Ourspool(wnrel)
EndIf

dbSelectArea( "TRB" )
dbCloseArea()
Ferase(cArqTrab1+".DBF")
Ferase(Left(cArqTrab1,7)+"I"+OrdBagExt())
If aReturn[8] > 1
	Ferase(cArqTrab2+OrdBagExt())
EndIf	
MS_FLUSH()

RETURN

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ R470Cabec³ Autor ³ Mary C. Hergert       ³ Data ³30/07/2004³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Cabecalho Relatorio Especifico - Medicamentos Controlados  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MATR924                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function R470Cabec(Li,nPaginas,aInfoCabec)
Local cPeriodo
Local cPicCgc
Local dDtIni	:= mv_par04
Local dDtFim	:= mv_par05
Local lImpPeri  := GetNewPar("MV_IMPPERI",.F.)

DEFAULT aInfoCabec:={}

If (cPaisLoc=="BRA")
	cPicCgc:="@R 99.999.999/9999-99"
Else
	cPicCgc:=PesqPict("SA1","A1_CGC")
EndIf


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Reinicia a Numeracao das Paginas por feixe                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nPaginas >= IIf(mv_par14 <= 2,500,mv_par14) .And. mv_par15 == 1
   nPaginas := IIF(mv_par08<=1,2,mv_par08)
Endif

If Li <= 60
	While Li<60
		FmtLin(@aDados,aL[11],,,@Li)
	End
	FmtLin(,aL[01],,,@Li)
EndIf
Li:=00
@ Li++,000 PSAY AvalImp(220)
FmtLin(,{aL[01],aL[02],aL[03]},,,@Li)
FmtLin({SM0->M0_NOMECOM},aL[04],,,@Li)
FmtLin(,aL[05],,,@Li)
FmtLin({InscrEst(),Transform(SM0->M0_CGC,cPicCgc)},aL[06],,,@Li)
FmtLin(,aL[07],,,@Li)
If lImpPeri
	FmtLin({StrZero(nPaginas,5),StrZero (Day(dDtIni), 2)+"/"+StrZero (Month (dDtIni), 2)+"/"+StrZero (Year (dDtIni), 4)+" - "+StrZero (Day(dDtFim), 2)+"/"+StrZero (Month (dDtFim), 2)+"/"+StrZero (Year (dDtFim), 4)},aL[08],,,@Li)
Else
	cPeriodo:=Right(TRB->PERIODO,2)+"/"+Left(TRB->PERIODO,4)
	FmtLin({StrZero(nPaginas,5),cPeriodo},aL[08],,,@Li)
EndIf
FmtLin(,aL[09],,,@Li)
If Len(aInfocabec) = 0
	FmtLin(;
	{ AllTrim(TRB->PRODUTO) + " - " + SUBS(TRB->DESCRICAO,1,30),SUBS(TRB->PRATIVO,1,30),;
	  Alltrim(TRB->GRUPON),;
	};                                                     	
	,aL[10],;
	,;
	,@Li;
	)
Else
	FmtLin(aInfoCabec,aL[10],,,@Li)
EndIf

FmtLin(,{aL[11],aL[12],aL[13],aL[14],aL[15],aL[16]},,,@Li)

NovaPg(@nPaginas,IIf(mv_par14 <= 2,500,mv_par14))

Return    

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ImprimeTermo³Autor³ Mary C. Hergert       ³ Data ³02/08/2004³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Imprime termos de abertura e encerramento do Registro       ³±±
±±³          ³Especifico de Medicamentos                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ImprimeTermo(nPaginas,cArqTerm,nLargMax,cPerg,cGrupo)

Local cSvAlias 	:= Alias()
Local cAcentos	:= "€ú\‡ú\ú\ú\…ú\†ú\„ú\ ú\ú\ˆú\Šú\‚ú\¡ú\“ú\”ú\•ú\¢ú\£ú"
Local cAcSubst 	:= "C,\c,\A~\A'\a`\a~\a~\a'\E'\e^\e`\e'\i'\o^\o~\o`\o'\U'"
Local aLayOut 	:= {}
Local aVariaveis:= {}
Local i			:= 0
Local w			:= 0
Local j			:= 0
Local cCaracter	:= ""
Local cLinha	:= ""
Local nPosAcento:= 0
Local cTexto	:= ""
Local cConteudo	:= ""
Local uConteudo
Local nTamSX1 := Len(SX1->X1_GRUPO) 
AADD(aVariaveis,{"VAR_IXB",VAR_IXB})
dbSelectArea("SM0")
For i:=1 to FCount()
	If FieldName(i)=="M0_CGC"
		AADD(aVariaveis,{FieldName(i),Transform(FieldGet(i),"@R 99.999.999/9999-99")})
	ElseIf FieldName(i)=="M0_INSC"
		AADD(aVariaveis,{FieldName(i),InscrEst()})
	Else
		If FieldName(i)=="M0_NOME"
			Loop
		Endif
		AADD(aVariaveis,{FieldName(i),FieldGet(i)})
	Endif
Next

dbSelectArea("SX1")
dbSeek(PADR(cPerg,nTamSX1)+"01")
While SX1->X1_GRUPO==PADR(cPerg,nTamSX1)
	uConteudo	:=	&(X1_VAR01)
	If Valtype(uConteudo)=="N"
		cConteudo	:=	Alltrim(Str(uConteudo))
	Elseif Valtype(uConteudo)=="D"
		cConteudo	:=	Alltrim(dToc(uConteudo))
	Else
		cConteudo	:=	Alltrim(uConteudo)
	Endif
	AADD(aVariaveis,{Rtrim(Upper(X1_VAR01)),cConteudo})
	dbSkip()
End

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inclusao de variaveis especificas                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AADD(aVariaveis,{"M_DIA",StrZero(Day(dDataBase),2)})
AADD(aVariaveis,{"M_MES",MesExtenso()})
AADD(aVariaveis,{"M_ANO",StrZero(Year(dDataBase),4)})
AADD(aVariaveis,{"M_GRUPO",cGrupo})

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ordena os arrays colocando primeiro a variavel de tamanho    ³
//³ maior para que a rotina nao pegue uma variavel menor         ³
//³ primeiro ( exemplo M0_TEL e M0_TEL_IMP )                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ASort( aVariaveis,,, { |x,y| Len( x[1] ) > Len( y[1] ) } ) 

cTexto:=MemoRead(cArqTerm)
For w:=1 to len(aVariaveis)
	cTexto	:=	StrTran(cTexto,aVariaveis[w,1],if(valtype(aVariaveis[w,2])<>"C" .and. valtype(aVariaveis[w,2])<>"U",if(valtype(avariaveis[w,2])="D",dtoc(aVariaveis[w,2]),str(aVariaveis[w,2])),aVariaveis[w,2]))
Next
@ 0,0 PSAY AvalImp(nLargMax)

For i:=1 to Mlcount(cTexto,nLargMax)
	SysRefresh()
	cLinha	:=	MemoLine(cTexto,nLargMax,i)
	cLinha	:=	Strtran(cLinha,chr(13)+chr(10))
	For j:=1 to Len(cLinha)
		cCaracter	:=	Substr(cLinha,j,1)
		nPosAcento	:=	Rat(cAcentos,cCaracter)
		If nPosAcento>0
			cCaracter:=Substr(AcSubst,nPosAcento,2)
			@ i,j PSAY Substr(cCaracter,1,1)
			@ i,j PSAY Substr(cCaracter,2,1)
		Else
			@ i,j PSAY cCaracter
		Endif
	Next j
Next i

dbSelectArea(cSvAlias)

Return Nil

