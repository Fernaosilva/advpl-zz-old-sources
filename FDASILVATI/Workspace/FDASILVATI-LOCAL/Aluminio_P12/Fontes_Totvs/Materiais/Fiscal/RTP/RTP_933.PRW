#include "fivewin.ch"  
#INCLUDE "PROTHEUS.CH"    
#INCLUDE "FWSMALLAPPLICATION.CH"
#INCLUDE "FILEIO.CH"    
#INCLUDE "RTP.CH"    
#DEFINE ENTER Chr(10)+Chr(13)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ RTP_933	³ Autor ³    Roberto Souza      ³ Data ³ 05/01/2009 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Transfer Pricing (Transferencia de Precos) - Metodo PRL     	³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Livros Fiscais                                             	³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                     	³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                   	³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function RTP_933(oPanel,oApp,dData1,dData2,cArq1,cArq2,cFilProc)

Local cAliasSD1 := 	"DBFSD1"
Local cAliasSD2 := 	"DBFSD2"
Local oDlg      :=  NIL
Local oMsg
Local oBmp1
Local oRel
Private __LocalDrive := "DBFCDX"    
Private lEnd 	     :=	.F.
Private cFiltro      :=	""   
Private cEntradas    := cArq1
Private cFilP        := cFilProc
Private cSaidas      := cArq2
Private dDataIni     := dData1
Private dDataFim     := dData2
Private cTitulo      := STR0001 //"Relatório de Transfer Pricing"  
Private	cAcesso      :=	Replicate("S",255)
Private oMainWnd     := oPanel
Private cFundo       := ""                       
Private cArqSd1
Private cArqSd2
Private cArqEmp

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros                             ³
//³ cEntradas             // Movimento de Compras                    ³
//³ cSaidas               // Movimento de Vendas                     ³
//³ dDataIni              // Data Inicial do processamento           ³
//³ dDataFim              // Data Final do processamento             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

oRel := TMSPrinter():New(cTitulo)
oRel:SetLandscape()

Private PixelX := oRel:nLogPixelX()
Private PixelY := oRel:nLogPixelY()

If oRel:Setup()
	Processa({|lEnd| R933Transfer(@oRel,@oMainWnd,,cArqSd1,cArqSd2)},STR0014) //"Imprimindo Relatório..."
	oRel:EndPage()
	oRel:Preview(@oMainWnd)
EndIf

Return(.T.)


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³R933Transfer ³ Autor ³  Roberto Souza     ³ Data ³05/01/2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Impressao do Relatorio de Transferencia de Precos          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ RTP_933()                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function R933Transfer(oRel,oMainWnd,cArqSd1,cArqSd2)

Local aCampos	 :=	{}                            
Local aLay   	 := Array(40)
Local aAreaENT	 :=	{}
Local aProcessa	 := {}
Local cTipo		 :=	""
Local cAliasSD1  := "DBFSD1"
Local cChave 	 := ""
Local cAliasSD2  := "DBFSD2"
Local cIndETemp1 :=	""
Local cIndETemp2 :=	""
Local cIndSTemp1 :=	""
Local cIndSTemp2 :=	""
Local cProduto	 :=	""
Local cCpVlCofEn := ""
Local cCpVlPisSa := ""
Local cCpVlPisEn := ""
Local cCpVlCofSa := ""
Local cQuebra	 :=	""
Local lSaiuENT	 :=	.T.
Local lEntrouSAI :=	.F.
Local nFolha     := 0
Local nQuant	 :=	0
Local nPrecoTot	 :=	0
Local nDescIte	 :=	0
Local nImpIte    :=	0
Local nComIte    :=	0
Local nMarIte	 :=	0
Local nMedia 	 :=	0
Local nDesconto	 :=	0
Local nImpostos	 :=	0
Local nComissao	 :=	0
Local nMargem	 :=	0
Local nPreco	 :=	0
Local nDiver	 :=	0
Local nPsVlPisEn := 0
Local nPsVlPisSa := 0
Local nPsVlCofEn := 0
Local nPsVlCofSa := 0
Local nPos		 := 0
Local nMedEntr	 := 0       
Local nNumEntr	 := 0
Local nAjuste	 := 0
Local cFiltroTmp := ""
Local cIndSd1 	 := ""
Local cIndSd2 	 := ""
Local nRetInd 	 :=	0
Local aTamanho   := {}
Local nHPage     := 0 
Local nVPage     := 0 
Local nPosV      := 0
Local nPosVOld   := 0
Local nPosH      := 0
Local nPosHOld   := 0
Local nAuxH      := 0
Local nX         := 0
Local nY         := 0
Local nTamanho   := 0
Local nFolhas    := 0
Local aMensagem  := {}
Local lPreview   := .F. 
Local cRevenda   :=	GetSrvProfString("RTPCFREV","")
Private nLin     := 80
Private nColun   := 05
Private nlinMax	 := 2700
Private nColMax  := 2350
Private nColBox  := 2200
Private _cEmp    := ""
Private _cUF     := ""
Private _cEnderec:= ""
Private _cCnpj   := ""
Private _cIe     := ""
Private _cBairro := ""
Private _cCidade := ""
Private oFont    := TFont():New("Courier New",08,08,,.T.,,,,.T.,.F.)
Private oFontN   := TFont():New("Courier New",09,09,,.T.,,,,.T.,.F.)
                                     

ProcRegua(0)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se parametro do ini do server foi preenchido com as CFOPs de saida |                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Empty(cRevenda)
	cRevenda := "5101/6101/7101" 
EndIf


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Montagem das Tabelas Temporarias                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
IncProc(STR0023)//"Carregando arquivos temporá´rios..."

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Arquivo de Entradas - SD1            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

aCampos := {}
AADD(aCampos,{"RTP933   ","C" ,	001	,0 })
AADD(aCampos,{"FILIAL   ","C" ,	002	,0 })
AADD(aCampos,{"RAZAO	","C" ,	031	,0 })
AADD(aCampos,{"UF		","C" ,	002	,0 })
AADD(aCampos,{"ENDEREC	","C" ,	030	,0 })
AADD(aCampos,{"CNPJ		","C" ,	014	,0 })
AADD(aCampos,{"IE		","C" ,	014	,0 })
AADD(aCampos,{"BAIRRO	","C" ,	020	,0 })
AADD(aCampos,{"CIDADE	","C" ,	020	,0 })

cArqEmp	:=	CriaTrab(aCampos)

dbUseArea(.T.,__LocalDrive,cArqEmp,"EMP",.T.,.F.)
       
APPEND FROM (cEntradas) SDF
//APPEND FROM (cSaidas)   SDF 

dbSelectArea("EMP")
cIndEmp		:=CriaTrab (NIL, .F.)
cChave      := "RTP933+FILIAL+CNPJ"
cFiltroTmp	:= "RTP933 == 'X'"
cFiltroTmp	+=" .And. FILIAL == '"+ cFilp +"'"   
IndRegua("EMP", cIndEmp, cChave,, cFiltroTmp)
DbSetIndex(cIndEmp+OrdBagExt ())
DbSetOrder(1)	
DbGoTop()                         

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se alguma das tabelas está vazia ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If EOF("EMP")
    cMsg := STR0016 + cFilP  //"Não foi encontrato o header do arquivo para a filial "
	MyAviso(STR0015,cMsg,{"Ok"},3)  //Atenção
	DbCloseArea("EMP")	
	Ferase (cArqEmp+GetDBExtension())
	Ferase (cArqEmp+OrdBagExt())
	Ferase (cIndEmp+OrdBagExt())
	Return
Else
	_cEmp     := RAZAO
	_cUF      := UF
	_cEnderec := ENDEREC
	_cCnpj    := CNPJ
	_cIe      := IE
	_cBairro  := BAIRRO
	_cCidade  := CIDADE
	
EndIf	

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Arquivo de Entradas - SD1            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
IncProc(STR0023)
aCampos := {}

AADD(aCampos,{"D1_RTP933"   ,"C" ,001 ,0 })
AADD(aCampos,{"D1_FILIAL"   ,"C" ,002 ,0 })
AADD(aCampos,{"D1_DTDIGIT"  ,"D" ,008 ,0 })
AADD(aCampos,{"D1_DOC"      ,"C" ,009 ,0 })
AADD(aCampos,{"D1_SERIE"    ,"C" ,003 ,0 })
AADD(aCampos,{"D1_ITEM"     ,"C" ,004 ,0 })
AADD(aCampos,{"D1_COD"      ,"C" ,015 ,0 })
AADD(aCampos,{"D1_UM"       ,"C" ,002 ,0 })
AADD(aCampos,{"D1_DESC"     ,"C" ,030 ,0 })
AADD(aCampos,{"D1_FORNECE"  ,"C" ,006 ,0 })
AADD(aCampos,{"D1_LOJA"     ,"C" ,002 ,0 })
AADD(aCampos,{"D1_DESCFOR"  ,"C" ,060 ,0 })
AADD(aCampos,{"D1_QUANT"    ,"N" ,015 ,3 })
AADD(aCampos,{"D1_VUNIT"    ,"N" ,012 ,2 })
AADD(aCampos,{"D1_VALDESC"  ,"N" ,012 ,2 })
AADD(aCampos,{"D1_VALICM"   ,"N" ,012 ,2 })
AADD(aCampos,{"D1_CF"       ,"C" ,005 ,0 })
AADD(aCampos,{"D1_ADICAO"   ,"N" ,012 ,2 })
AADD(aCampos,{"D1_POSIPI"   ,"C" ,010 ,0 })
AADD(aCampos,{"D1_PIS"    	,"N" ,012 ,2 })
AADD(aCampos,{"D1_COFINS"  	,"N" ,012 ,2 })

cArqSD1	:=	CriaTrab(aCampos)

dbUseArea(.T.,__LocalDrive,cArqSD1,"DBFSD1",.T.,.F.)

APPEND FROM (cEntradas) SDF

dbSelectArea(cAliasSD1)
cIndSd1		:= CriaTrab (NIL, .F.)
cChave      := "D1_FILIAL+D1_DOC+D1_SERIE+D1_FORNECE+D1_LOJA+D1_COD+D1_ITEM"
cFiltroTmp	:= "D1_RTP933 == 'E'"    
cFiltroTmp	+= " .And. D1_FILIAL == '"+ cFilP +"'"   
cFiltroTmp	+= " .And. D1_FILIAL == '"+ cFilP +"'"   
cFiltroTmp	+= " .And. DTOS(D1_DTDIGIT)>='"+DTOS(dDataIni)+"' .AND. DTOS(D1_DTDIGIT)<='"+DTOS(dDataFim)+"' "

IndRegua(cAliasSd1, cIndSd1, cChave,, cFiltroTmp)
DbSetIndex(cIndSd1+OrdBagExt ())
DbGoTop()


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Arquivo de Saidas - SD2              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

IncProc(STR0023)
aCampos := {}
                        
AADD(aCampos,{"D2_RTP933"   ,"C" ,001 ,0 })                    
AADD(aCampos,{"D2_FILIAL"   ,"C" ,002 ,0 })
AADD(aCampos,{"D2_EMISSAO"  ,"D" ,008 ,0 })
AADD(aCampos,{"D2_DOC"      ,"C" ,009 ,0 })
AADD(aCampos,{"D2_SERIE"    ,"C" ,003 ,0 })
AADD(aCampos,{"D2_ITEM"     ,"C" ,004 ,0 })
AADD(aCampos,{"D2_COD"      ,"C" ,015 ,0 })
AADD(aCampos,{"D2_UM"       ,"C" ,002 ,0 })
AADD(aCampos,{"D2_DESC"     ,"C" ,030 ,0 })
AADD(aCampos,{"D2_CLIENTE"  ,"C" ,006 ,0 })
AADD(aCampos,{"D2_LOJA"     ,"C" ,002 ,0 })
AADD(aCampos,{"D2_DESCCLI"  ,"C" ,060 ,0 })
AADD(aCampos,{"D2_QUANT"    ,"N" ,015 ,3 })
AADD(aCampos,{"D2_PRCVEN"   ,"N" ,012 ,2 })
AADD(aCampos,{"D2_DESCON"   ,"N" ,012 ,2 })
AADD(aCampos,{"D2_VALICM"   ,"N" ,012 ,2 })
AADD(aCampos,{"D2_CF"       ,"C" ,005 ,0 })
AADD(aCampos,{"D2_ADICAO"   ,"N" ,012 ,0 })
AADD(aCampos,{"D2_POSIPI"   ,"C" ,010 ,0 })
AADD(aCampos,{"D2_PIS"    	,"N" ,012 ,2 })
AADD(aCampos,{"D2_COFINS"  	,"N" ,012 ,2 })

cArqSD2	:= CriaTrab(aCampos)

dbUseArea(.T.,__LocalDrive,cArqSD2,"DBFSD2",.T.,.F.)

APPEND FROM (cSaidas) SDF

dbSelectArea(cAliasSD2)
cIndSd2		:=CriaTrab (NIL, .F.)
cChave      := "D2_FILIAL+D2_DOC+D2_SERIE+D2_CLIENTE+D2_LOJA+D2_COD+D2_ITEM"
cFiltroTmp	:= "D2_RTP933 == 'S'"
cFiltroTmp	+= " .And. D2_FILIAL == '"+ cFilp +"'"   
cFiltroTmp	+= " .And. DTOS(D2_EMISSAO)>='"+DTOS(dDataIni)+"' .AND. DTOS(D2_EMISSAO)<='"+DTOS(dDataFim)+"' "
IndRegua(cAliasSd2, cIndSd2, cChave,, cFiltroTmp)
DbSetIndex(cIndSd2+OrdBagExt ())
DbSetOrder(1)	
DbGoTop()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se alguma das tabelas está vazia ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If EOF(cAliasSD1) .OR. EOF(cAliasSD2)
    cMsg := STR0017 + ENTER   //"Arquivo Vazio!"
    cMsg += STR0018 //"Verifique parametros selecionados ou se os arquivos importados estão vazios "
    cMsg += STR0019 //"ou ainda se existem caracteres inválidos e tente importá-los novamente. "
	MyAviso(STR0015,cMsg,{"Ok"},3) // Atenção

	dbSelectArea(cAliasSD1)
	dbCloseArea()
	Ferase (cArqSd1+GetDBExtension())
	FErase (cArqSd1+OrdBagExt ())
	FErase (cIndSd1+OrdBagExt ())
	
	dbSelectArea(cAliasSD2)
	dbCloseArea()
	Ferase (cArqSd2+GetDBExtension())
	FErase (cArqSd2+OrdBagExt ())
	FErase (cIndSd2+OrdBagExt ())
	
	dbSelectArea("EMP")
	dbCloseArea()
	Ferase (cArqEmp+GetDBExtension())
	Ferase (cArqEmp+OrdBagExt())
	Ferase (cIndEmp+OrdBagExt())

	Return
EndIf	

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Arquivo de Entradas - Transfer Price ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

IncProc(STR0023)
aCampos	:=	{}                                

AADD(aCampos,{"PRODUTO"		,"C"	,015,0})
AADD(aCampos,{"NFISCAL"		,"C"	,009,0})
AADD(aCampos,{"SERIE"		,"C"	,003,0})
AADD(aCampos,{"DTAQUIS"		,"D"	,008,0})
AADD(aCampos,{"DESCFOR"		,"C"	,060,0})
AADD(aCampos,{"QUANTIDADE"	,"N"	,015,3})
AADD(aCampos,{"PRECOUNIT"	,"N"	,012,2})
AADD(aCampos,{"ADICAO"		,"N"	,012,2})
AADD(aCampos,{"DESCONTO"	,"N"	,012,2})
AADD(aCampos,{"ICMS"		,"N"	,012,2})
AADD(aCampos,{"PIS"			,"N"	,012,2})
AADD(aCampos,{"COFINS"		,"N"	,012,2})
AADD(aCampos,{"COMISSAO"	,"N"	,012,2})
AADD(aCampos,{"MARGEM"		,"N"	,012,2})
AADD(aCampos,{"POSIPI"		,"C"	,010,0})
AADD(aCampos,{"DESC"		,"C"	,030,0})
AADD(aCampos,{"UM"   		,"C"	,002,0})


cArq010	:=	CriaTrab(aCampos)
dbUseArea(.T.,__LocalDriver,cArq010,"ENT",.T.,.F.)
cIndETemp1:=Substr(CriaTrab(NIL,.F.),1,7)+"1"
cIndETemp2:=Substr(CriaTrab(NIL,.F.),1,7)+"2"
cChave:="NFISCAL+SERIE+PRODUTO"
IndRegua("ENT",cIndETemp1,cChave,,,STR0020) //"Indexando arquivos..."
dbClearIndex()
cChave:="PRODUTO+NFISCAL+SERIE"
IndRegua("ENT",cIndETemp2,cChave,,,STR0020) //"Indexando arquivos..."
dbClearIndex()
DbSelectArea("ENT")
dbSetIndex(cIndETemp1+OrdBagExt())
dbSetIndex(cIndETemp2+OrdBagExt())
dbSetOrder(1)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Arquivo de Saidas   - Transfer Price ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

IncProc(STR0023)
aCampos	:=	{}  

AADD(aCampos,{"PRODUTO"		,"C"	,015,0})
AADD(aCampos,{"NFISCAL"		,"C"	,009,0})
AADD(aCampos,{"SERIE"		,"C"	,003,0})
AADD(aCampos,{"DTVENDA"		,"D"	,008,0})
AADD(aCampos,{"DESCCLI"		,"C"	,060,0})
AADD(aCampos,{"QUANTIDADE"	,"N"	,015,3})
AADD(aCampos,{"PRECOUNIT"	,"N"	,012,2})
AADD(aCampos,{"DESCONTO"	,"N"	,012,2})
AADD(aCampos,{"ICMS"		,"N"	,012,2})
AADD(aCampos,{"PIS"			,"N"	,012,2})
AADD(aCampos,{"COFINS"		,"N"	,012,2})
AADD(aCampos,{"COMISSAO"	,"N"	,012,2})
AADD(aCampos,{"MARGEM"		,"N"	,012,2})
AADD(aCampos,{"POSIPI"		,"C"	,010,0})
AADD(aCampos,{"DESC"		,"C"	,030,0})
AADD(aCampos,{"UM"   		,"C"	,002,0})

cArq020	:=	CriaTrab(aCampos)
dbUseArea(.T.,__LocalDriver,cArq020,"SAI",.T.,.F.)
cIndSTemp1:=Substr(CriaTrab(NIL,.F.),1,7)+"1"
cIndSTemp2:=Substr(CriaTrab(NIL,.F.),1,7)+"2"
cChave:="NFISCAL+SERIE+PRODUTO"
IndRegua("SAI",cIndSTemp1,cChave,,,STR0020) //"Indexando arquivos..."
dbClearIndex()
cChave:="PRODUTO+NFISCAL+SERIE"
IndRegua("SAI",cIndSTemp2,cChave,,,STR0020) //"Indexando arquivos..."
dbClearIndex()
DbSelectArea("SAI")
dbSetIndex(cIndSTemp1+OrdBagExt())
dbSetIndex(cIndSTemp2+OrdBagExt())
dbSetOrder(1)


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Alimenta Tabela de Entradas          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

DbSelectArea(cAliasSd1)
DbSetOrder(1)	
DbGoTop()
            
While !(cAliasSd1)->(Eof ())   
	IncProc(STR0024)//"Processando dados..."
	dbSelectArea(cAliasSD1)
	cRazao		:=(cAliasSD1)->D1_DESCFOR
	cProduto	:=(cAliasSD1)->D1_COD
	cChave		:=(cAliasSD1)->D1_DOC+(cAliasSD1)->D1_SERIE+(cAliasSD1)->D1_COD
	TIPO			:="Revenda"
	DTSAIDA			:=CTOD("//")

	_cNFISCAL		:=(cAliasSD1)->D1_DOC
	_cSERIE			:=(cAliasSD1)->D1_SERIE
	_cPRODUTO		:=(cAliasSD1)->D1_COD
	_dDTAQUIS		:=(cAliasSD1)->D1_DTDIGIT
	_cDESCFOR		:=(cAliasSD1)->D1_DESCFOR
	_nQUANTIDADE	:=(cAliasSD1)->D1_QUANT
	_nPRECOUNIT		:=(cAliasSD1)->D1_VUNIT
	_nADICAO		:=(cAliasSD1)->D1_ADICAO
	_nDESCONTO		:=(cAliasSD1)->D1_VALDESC
	_nICMS			:=(cAliasSD1)->D1_VALICM
	_nPIS			:=(cAliasSD1)->D1_PIS
	_nCOFINS		:=(cAliasSD1)->D1_COFINS
	_nCOMISSAO		:=0.00
	_nMARGEM		:=0.00
	_CPOSIPI  		:=(cAliasSD1)->D1_POSIPI
	_cDESC  		:=(cAliasSD1)->D1_DESC
	_cUM  	  		:=(cAliasSD1)->D1_UM

	DbSelectArea("ENT")                     
	APPEND BLANK

	REPLACE NFISCAL		WITH _cNFISCAL
	REPLACE SERIE		WITH _cSERIE
	REPLACE PRODUTO		WITH _cPRODUTO
	REPLACE DTAQUIS		WITH _dDTAQUIS
	REPLACE DESCFOR		WITH _cDESCFOR
	REPLACE QUANTIDADE	WITH _nQUANTIDADE
	REPLACE PRECOUNIT	WITH _nPRECOUNIT
	REPLACE ADICAO		WITH _nADICAO
	REPLACE DESCONTO	WITH _nDESCONTO
	REPLACE ICMS		WITH _nICMS
	REPLACE PIS			WITH _nPIS
	REPLACE COFINS		WITH _nCOFINS
	REPLACE COMISSAO	WITH _nCOMISSAO
	REPLACE MARGEM		WITH _nMARGEM
	REPLACE POSIPI  	WITH _CPOSIPI
	REPLACE DESC  		WITH _cDESC
	REPLACE UM  	  	WITH _cUM
	
	nPos := aScan(aProcessa,{|x| x[1]==_cPRODUTO})
	If nPos == 0
		Aadd(aProcessa,{_cPRODUTO,.T.,.F.})
	Endif

	(cAliasSD1)->(dbskip())
Enddo
                                         


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Alimenta Tabela de Saidas            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

dbSelectArea(cAliasSD2)
DbSetOrder(1)	
DbGoTop()

nItem := 0    

While !(cAliasSD2)->(Eof ())
	IncProc(STR0024) //"Processando dados..."
	dbSelectArea(cAliasSD2)
	If !(AllTrim ((cAliasSD2)->D2_CF)$cRevenda)
		(cAliasSD2)->(DbSkip ())
    	Loop
	EndIf

	cRazao	  :=(cAliasSD2)->D2_DESCCLI
    cProduto  :=(cAliasSD2)->D2_COD
    cChave	  :=(cAliasSD2)->D2_DOC+(cAliasSD2)->D2_SERIE+(cAliasSD2)->D2_COD
    TIPO		:="Revenda"
    DTSAIDA		:=(cAliasSD2)->D2_EMISSAO
    
    _cNFISCAL	:=(cAliasSD2)->D2_DOC
    _cSERIE		:=(cAliasSD2)->D2_SERIE
    _cPRODUTO	:=(cAliasSD2)->D2_COD
	_dDTVENDA	:=(cAliasSD2)->D2_EMISSAO
	_cDESCCLI	:=(cAliasSD2)->D2_DESCCLI
	_nQUANTIDADE:=(cAliasSD2)->D2_QUANT
	_nPRECOUNIT	:=(cAliasSD2)->D2_PRCVEN
	_nDESCONTO	:=(cAliasSD2)->D2_DESCON 
	_nICMS		:=(cAliasSD2)->D2_VALICM
	_nPIS		:=(cAliasSD2)->D2_PIS
	_nCOFINS	:=(cAliasSD2)->D2_COFINS
	_nCOMISSAO	:=0.00
	_nMARGEM	:=((cAliasSD2)->D2_PRCVEN-(cAliasSD2)->D2_DESCON)*If(Alltrim((cAliasSD2)->D2_CF)$cRevenda,0.2,0.6)
	_cPOSIPI  	:=(cAliasSD2)->D2_POSIPI
	_cDESC  	:=(cAliasSD2)->D2_DESC
	_cUM  	  	:=(cAliasSD2)->D2_UM

	DbSelectArea("SAI")
	APPEND BLANK
	
	REPLACE NFISCAL		WITH _cNFISCAL
	REPLACE SERIE		WITH _cSERIE
	REPLACE PRODUTO		WITH _cPRODUTO
	REPLACE DTVENDA		WITH _dDTVENDA
	REPLACE DESCCLI		WITH _cDESCCLI
	REPLACE QUANTIDADE	WITH _nQUANTIDADE
	REPLACE PRECOUNIT	WITH _nPRECOUNIT
	REPLACE DESCONTO	WITH _nDESCONTO
	REPLACE ICMS		WITH _nICMS
	REPLACE PIS			WITH _nPIS
	REPLACE COFINS		WITH _nCOFINS
	REPLACE COMISSAO	WITH _nCOMISSAO
	REPLACE MARGEM		WITH _nMARGEM
	REPLACE POSIPI  	WITH _CPOSIPI
	REPLACE DESC  		WITH _cDESC
	REPLACE UM  	  	WITH _cUM
    
	nPos := aScan(aProcessa,{|x| x[1]==_cPRODUTO})
 	If nPos == 0
		Aadd(aProcessa,{_cPRODUTO,.F.,.T.})
	Else
	    aProcessa[nPos][03] := .T.
	Endif
		
	(cAliasSD2)->(Dbskip())
Enddo



//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta Layout do Relatorio           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

R933LayOut(@aLay)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Ordena o array por codigo de produto³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Asort(aProcessa,,,{|x,y|x[1]<y[1]})

dbSelectArea("SAI")
dbSetOrder(2)
dbSelectArea("ENT")
dbSetOrder(2)
ProcRegua(Len(aProcessa))
  
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Inicializacao da pagina do objeto grafico                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

oRel:StartPage()
oRel:SetPaperSize(Val(GetProfString(GetPrinterSession(),"PAPERSIZE","1",.T.)))

For nPos := 1 to Len(aProcessa)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Somente processa o produto que possuir as duas movimentacoes: Entrada e Saida³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If aProcessa[nPos][02] .And. aProcessa[nPos][03]

			Mtr933Cab(@nFolha,@nLin,dDataIni,dDataFim,,,,"R",@oRel)          
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Imprimindo as entradas do produto³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			dbSelectArea("ENT")
			ENT->(dbSeek(aProcessa[nPos][01]))
			cProduto 	:= ENT->PRODUTO       
			
			IncProc(STR0021 + cProduto) //"Processando produto: "
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Zera as variaveis de calculo a cada novo produto a ser processado.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
            nQuant		:= 0
            nPrecoTot	:= 0
		    nDescIte	:= 0
			nImpIte    	:= 0
			nComIte    	:= 0
			nMarIte		:= 0
			nMedEntr 	:= 0
			nNumEntr	:= 0
			nAjuste		:= 0
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Cabecalho do estabelecimento e da movimentacao³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
            Mtr933Cab(@nFolha,@nLin,dDataIni,dDataFim,ENT->POSIPI,ENT->DESC,ENT->UM,"E",@oRel,ENT->PRODUTO)          
	       	
		    While cProduto == ENT->PRODUTO .and. !ENT->(Eof())
				
				 //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				 //³Cabecalho do estabelecimento e da movimentacao³
				 //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

				If nlin >= 2200 .or. (nLin + 150) >= nLinMax
					oRel:EndPage()
			    	Mtr933Cab(@nFolha,@nLin,dDataIni,dDataFim,,,,"R",@oRel)          
		            Mtr933Cab(@nFolha,@nLin,dDataIni,dDataFim,ENT->POSIPI,ENT->DESC,ENT->UM,"E",@oRel,ENT->PRODUTO)          
		   		Endif

	       	    cFundo := FmtLinGr({DTAQUIS,SUBS(DESCFOR,1,35),STRZERO(VAL(NFISCAL),10),SERIE,TRANSFORM(QUANTIDADE,"@E 9,999,999,999"),TRANSFORM(PRECOUNIT,"@E 999,999,999.99"),TRANSFORM(PRECOUNIT,"@E 999,999,999.99"),TRANSFORM(PRECOUNIT*QUANTIDADE,"@E 999,999,999.99"),TRANSFORM(ADICAO,"@E 999,999,999.99"),TRANSFORM(DESCONTO,"@E 9,999,999.99"),TRANSFORM(ICMS,"@E 9,999,999.99"),TRANSFORM(PIS,"@E 9,999,999.99"),TRANSFORM(COFINS,"@E 9,999,999.99"),TRANSFORM(COMISSAO,"@E 999,999,999.99"),TRANSFORM(MARGEM,"@E 9,999,999.99")},aLay[11],,,@nLin)	
				oRel:say(nLin,nColun,cFundo,oFont)	       	     
                 

				 //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				 //³Somente entram no cálculo as notas fiscais com quantidade.                                              ³
				 //³As notas fiscais com quantidade zerada são complemento de importação e não devem fazer parte do cálculo.³
				 //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
           	     If QUANTIDADE > 0
					 nMedEntr	+= PRECOUNIT           	     
					 nNumEntr	+= 1       
				 Endif
		         ENT->(dbSkip())	
         	Enddo

		    cFundo := FmtLinGr(,aLay[08],,,@nLin)
			oRel:say(nLin,nColun,cFundo,oFont)
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Imprimindo as saidas do produto  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			dbSelectArea("SAI")
			SAI->(dbSeek(aProcessa[nPos][01]))
			cProduto 	:= SAI->PRODUTO
			lEntrouSai 	:= .T.

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Cabecalho do estabelecimento e da movimentacao³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If (nLinMax-400) < nLin
				oRel:EndPage() 		// Finaliza a pagina
				cFundo := FmtLinGr(,aLay[05],,,@nLin)
				oRel:say(nLin,nColun,cFundo,oFont)
			    cFundo := FmtLinGr(,aLay[05],,,@nLin)
			    oRel:say(nLin,nColun,cFundo,oFont)

			Endif

            Mtr933Cab(@nFolha,@nLin,dDataIni,dDataFim,SAI->POSIPI,SAI->DESC,SAI->UM,"S",@oRel,SAI->PRODUTO)          	

			While cProduto==SAI->PRODUTO .and. !SAI->(Eof())

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Cabecalho do estabelecimento e da movimentacao³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

				If nlin >= 2200 .or. (nLin + 150) >= nLinMax
					oRel:EndPage()
			    	Mtr933Cab(@nFolha,@nLin,dDataIni,dDataFim,,,,"R",@oRel)          
		            Mtr933Cab(@nFolha,@nLin,dDataIni,dDataFim,SAI->POSIPI,SAI->DESC,SAI->UM,"S",@oRel,SAI->PRODUTO)          	
		   		Endif

         	    cFundo := FmtLinGr({DTVENDA,SUBS(DESCCLI,1,35),STRZERO(VAL(NFISCAL),10),SERIE,TRANSFORM(QUANTIDADE,"@E 9,999,999,999"),TRANSFORM(PRECOUNIT,"@E 999,999,999.99"),TRANSFORM(PRECOUNIT,"@E 999,999,999.99"),TRANSFORM(PRECOUNIT*QUANTIDADE,"@E 999,999,999.99"),TRANSFORM(COMISSAO,"@E 999,999,999.99"),TRANSFORM(DESCONTO,"@E 9,999,999.99"),TRANSFORM(ICMS,"@E 9,999,999.99"),TRANSFORM(PIS,"@E 9,999,999.99"),TRANSFORM(COFINS,"@E 9,999,999.99"),TRANSFORM(COMISSAO,"@E 999,999,999.99"),TRANSFORM(MARGEM,"@E 9,999,999.99")},aLay[17],,,@nLin)	

         	    oRel:say(nLin,nColun,cFundo,oFont)
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Somente entram no cálculo as notas fiscais com quantidade.                                              ³
				//³As notas fiscais com quantidade zerada são complemento de importação e não devem fazer parte do cálculo.³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If QUANTIDADE > 0
	                nQuant		+=QUANTIDADE
	                nPrecoTot	+=(QUANTIDADE*PRECOUNIT)
				    nDescIte	+=DESCONTO
				    nImpIte    	+=ICMS+PIS+COFINS
				    nComIte    	+=COMISSAO
				    nMarIte		+=MARGEM
	
				    nMedia 		:=nPrecoTot/nQuant
				    nDesconto	:=nDescIte/nQuant
				    nImpostos	:=nImpIte/nQuant
				    nComissao	:=nComIte/nQuant
				    nMargem		:=nMarIte/nQuant
				    nPreco		:=nMedia-(nDesconto+nImpostos+nComissao+nMargem)
	                nDiver		:=nPreco*0.05
	       		Endif
	            SAI->(dbSkip())	
         	Enddo

			cFundo := FmtLinGr(,aLay[08],,,@nLin)
			oRel:say(nLin,nColun,cFundo,oFont)
			If (nLinMax - 800) < nLin
				oRel:EndPage()
			    Mtr933Cab(@nFolha,@nLin,dDataIni,dDataFim,,,,"R",@oRel)          
			Else
				cFundo := FmtLinGr(,aLay[05],,,@nLin)
				oRel:say(nLin,nColun,cFundo,oFont)
				cFundo := FmtLinGr(,aLay[05],,,@nLin)       
				oRel:say(nLin,nColun,cFundo,oFont)
			Endif

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Calcula o valor do ajuste                                                                 ³
			//³AJUSTE = Media dos Precos Praticados na Entrada - PRL (quando a media for maior que o PRL)³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If nNumEntr > 0
				nAjuste := nMedEntr / nNumEntr
				nAjuste := Max(0,nMedEntr - nPreco)				
			Endif

		    cFundo := FmtLinGr(,aLay[18],,,@nLin)
		    oRel:say(nLin,nColun,cFundo,oFontN)
	    	cFundo := FmtLinGr(,aLay[19],,,@nLin)       
	    	oRel:say(nLin,nColun,cFundo,oFont)
		    cFundo := FmtLinGr({TRANSFORM(nMedia,"@E 999,999,999.99")},aLay[20],,,@nLin)
		    oRel:say(nLin,nColun,cFundo,oFont)
		    cFundo := FmtLinGr({TRANSFORM(nDesconto,"@E 999,999,999.99")},aLay[21],,,@nLin)
			oRel:say(nLin,nColun,cFundo,oFont)
	    	cFundo := FmtLinGr({TRANSFORM(nImpostos,"@E 999,999,999.99")},aLay[22],,,@nLin)
	    	oRel:say(nLin,nColun,cFundo,oFont)
	     	cFundo := FmtLinGr({TRANSFORM(nComissao,"@E 999,999,999.99")},aLay[23],,,@nLin)
	     	oRel:say(nLin,nColun,cFundo,oFont)
		    cFundo := FmtLinGr({TRANSFORM(nMargem,"@E 999,999,999.99")},aLay[24],,,@nLin)
		    oRel:say(nLin,nColun,cFundo,oFont)
		    cFundo := FmtLinGr({TRANSFORM(nMedEntr,"@E 999,999,999.99")},aLay[25],,,@nLin)
		    oRel:say(nLin,nColun,cFundo,oFont)
		    cFundo := FmtLinGr({TRANSFORM(nPreco,"@E 999,999,999.99")},aLay[26],,,@nLin)
		    oRel:say(nLin,nColun,cFundo,oFont)
		    cFundo := FmtLinGr({TRANSFORM(nAjuste,"@E 999,999,999.99")},aLay[27],,,@nLin)
		    oRel:say(nLin,nColun,cFundo,oFont)
		    cFundo := FmtLinGr({TRANSFORM(nAjuste*nQuant,"@E 999,999,999.99")},aLay[35],,,@nLin)
		    oRel:say(nLin,nColun,cFundo,oFont)
		    cFundo := FmtLinGr(,aLay[28],,,@nLin)
		    oRel:say(nLin,nColun,cFundo,oFont)
		    cFundo := FmtLinGr(,aLay[29],,,@nLin)
		    oRel:say(nLin,nColun,cFundo,oFont)
		    cFundo := FmtLinGr(,aLay[30],,,@nLin)
		    oRel:say(nLin,nColun,cFundo,oFont)
		    cFundo := FmtLinGr({TRANSFORM(nPreco,"@E 999,999,999.99")},aLay[31],,,@nLin)
		    oRel:say(nLin,nColun,cFundo,oFont)
		    cFundo := FmtLinGr({TRANSFORM(nPreco,"@E 999,999,999.99"),TRANSFORM(nDiver,"@E 999,999,999.99")},aLay[32],,,@nLin)
		    oRel:say(nLin,nColun,cFundo,oFont)
		    cFundo := FmtLinGr(,aLay[33],,,@nLin)
		    oRel:say(nLin,nColun,cFundo,oFont)
		    cFundo := FmtLinGr(,aLay[05],,,@nLin)
		    oRel:say(nLin,nColun,cFundo,oFont)
			oRel:EndPage()
   Endif
Next
   

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Exclui arquivos temporarios³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
IncProc(STR0022) //"Eliminando temporarios..."

dbSelectArea(cAliasSD1)
dbCloseArea()

Ferase (cArqSd1+GetDBExtension())
FErase (cArqSd1+OrdBagExt ())
FErase (cIndSd1+OrdBagExt ())

dbSelectArea(cAliasSD2)
dbCloseArea()
Ferase (cArqSd2+GetDBExtension())
FErase (cArqSd2+OrdBagExt ())
FErase (cIndSd2+OrdBagExt ())

dbSelectArea("EMP")
dbCloseArea()
Ferase (cArqEmp+GetDBExtension())
Ferase (cArqEmp+OrdBagExt())
Ferase (cIndEmp+OrdBagExt())
                      
dbSelectArea("ENT")
dbCloseArea()
Ferase (cArq010+GetDBExtension())
Ferase (cArq010+OrdBagExt())
Ferase (cIndETemp1+OrdBagExt())
Ferase (cIndETemp2+OrdBagExt())

dbSelectArea("SAI")
dbCloseArea()
Ferase (cArq020+GetDBExtension())
Ferase (cArq020+OrdBagExt())
Ferase (cIndSTemp1+OrdBagExt())
Ferase (cIndSTemp2+OrdBagExt())
                      
Return(.t.)


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ R933Layout()³ Autor ³ Roberto Souza       ³ Dat ³29/12/2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Lay-Out do Relatorio Transfer Pricing                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function R933LayOut(aLay)

aLay[01] :="###########################################################################          ##################    		####################                                                                      Pagina: ########"
aLay[02] :="###########################################################################          ################## 		####################"
aLay[03] :="Periodo de ######## a ########"
aLay[04] :="Demonstrativo de Preco de Transferencia - Metodo PRL ( Preco de Revenda menos Lucro )"
aLay[05] :=""
aLay[06] :="Entradas - Aquisicoes"
aLay[07] :="Produto : ########## - ############################################################################## - Unidade de Medida : ##"
aLay[08] :=	"+-----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------+"
aLay[09] :=	"| Aquisicao|Fornecedor                         |Nt  Fiscal|Ser|   Quantidade|  Prc Unitario| Prc Praticado|Praticado Tot.|Imp.Importacao|   Descontos|        ICMS|         PIS|      COFINS|     Comissoes|Margem Lucro|"
aLay[10] :=	"+----------+-----------------------------------+----------+---+-------------+--------------+--------------+--------------+--------------+------------+------------+------------+------------+--------------+------------+"
aLay[11] :=	"|##########|###################################|##########|###|#############|##############|##############|##############|##############|############|############|############|############|##############|############|"
aLay[12] :="Saidas - Revendas"                                                           
aLay[13] :="Produto : ########## - ############################################################################## - Unidade de Medida : ##"
aLay[14] :=	"+-----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------+"
aLay[15] :=	"|Dt Revenda|Cliente                            |Nt  Fiscal|Ser|   Quantidade|  Prc Unitario| Prc Praticado|Praticado Tot.|Imp.Importacao|   Descontos|        ICMS|         PIS|      COFINS|     Comissoes|Margem Lucro|"
aLay[16] :=	"+----------+-----------------------------------+----------+---+-------------+--------------+--------------+--------------+--------------+------------+------------+------------+------------+--------------+------------+"
aLay[17] :=	"|##########|###################################|##########|###|#############|##############|##############|##############|##############|############|############|############|############|##############|############|"
aLay[18] :=" Preco Parametro"
aLay[19] :="+-----------------------------------------------------------------------------+"
aLay[20] :="| Media Aritmetica dos Precos de Revenda                     : ############## |"
aLay[21] :="| Descontos Incondicionais Concedidos                        : ############## |"
aLay[22] :="| Impostos Incidentes sobre Vendas                           : ############## |"
aLay[23] :="| Comissoes e Corretagens                                    : ############## |"
aLay[24] :="| Margem de Lucro                                            : ############## |"
aLay[25] :="| Media do Preco Praticado nas Entradas                      : ############## |"
aLay[26] :="| Preco Parametro (PRL)                                      : ############## |"
aLay[27] :="| Ajuste                                                     : ############## |"
aLay[28] :="+-----------------------------------------------------------------------------+"
aLay[29] :=" Verificacao da Margem de Divergencia"
aLay[30] :="+-----------------------------------------------------------------------------+"
aLay[31] :="| Preco Parametro (PRL)                                      : ############## |"
aLay[32] :="| Margem de divergencia : 5% de ##############               : ############## |"
aLay[33] :="+-----------------------------------------------------------------------------+"
aLay[34] :=	"-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------"
aLay[35] :="| Ajuste Total (Ajuste x Quantidade)                         : ############## |"

Return(.t.)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³Mtr933Cab ³ Autor ³Mary C. Hergert        ³ Data ³18/10/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Apresenta o cabecalho de cada pagina                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³MATR933                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Mtr933Cab(nFolha,nLin,dDataIni,dDataFim,cPosIPI,cDesc,cUM,cTipo,oRel,cProd)

Local aLay := Array(40)

R933LayOut(@aLay)

// Cabecalho geral do relatorio
If nLin > (nlinMax - 400) .Or. cTipo == "R"
	nLin := 0

	nFolha ++     

	nLin += 40
	cFundo := FmtLinGr({_cEmp,Transf(_cCnpj,"@R 99.999.999/9999-99"),_cIe,StrZero(nFolha,8)},aLay[01],,,@nLin)
	oRel:say(nLin,nColun,cFundo,oFontn)

	cFundo := FmtLinGr({_cEnderec,_cBairro,_cCidade},aLay[02],,,@nLin)	
	oRel:say(nLin,nColun,cFundo,oFontn)

	cFundo := FmtLinGr({dDataIni,dDataFim},aLay[03],,,@nLin)
	oRel:say(nLin,nColun,cFundo,oFontn)

	cFundo := FmtLinGr(,aLay[05],,,@nLin)       
	oRel:say(nLin,nColun,cFundo,oFont)

	cFundo := FmtLinGr(,aLay[04],,,@nLin)       
	oRel:say(nLin,nColun,cFundo,oFontN)
 
	cFundo := FmtLinGr(,aLay[34],,,@nLin)       
	oRel:say(nLin,nColun,cFundo,oFont)
 
	cFundo := FmtLinGr(,aLay[05],,,@nLin)       
	oRel:say(nLin,nColun,cFundo,oFont)
Endif 

If nLin <= 2700
	If cTipo == "S"                           
		// Cabecalho dos movimentos de saidaa	
		cFundo := FmtLinGr(,aLay[12],,,@nLin)   
		oRel:say(nLin,nColun,cFundo,oFontN)

		cFundo := FmtLinGr({cPosIPI,(cDesc +"-"+ cProd),cUM,cProd},aLay[13],,,@nLin)
		oRel:say(nLin,nColun,cFundo,oFont)

		cFundo := FmtLinGr(,aLay[14],,,@nLin)
		oRel:say(nLin,nColun,cFundo,oFont)

		cFundo := FmtLinGr(,aLay[15],,,@nLin)
		oRel:say(nLin,nColun,cFundo,oFont)

		cFundo := FmtLinGr(,aLay[16],,,@nLin)
		oRel:say(nLin,nColun,cFundo,oFont)
	Elseif cTipo == "E"                                     
		// Cabecalho dos movimentos de entrada
		cFundo := FmtLinGr(,aLay[06],,,@nLin)       
		oRel:say(nLin,nColun,cFundo,oFontN)

		cFundo := FmtLinGr({cPosIPI,(cDesc +"-"+ cProd),cUM,cProd},aLay[13],,,@nLin)
	    oRel:say(nLin,nColun,cFundo,oFont)

	    cFundo := FmtLinGr(,aLay[08],,,@nLin)
	    oRel:say(nLin,nColun,cFundo,oFont)

		cFundo := FmtLinGr(,aLay[09],,,@nLin)
	    oRel:say(nLin,nColun,cFundo,oFont)

	    cFundo := FmtLinGr(,aLay[10],,,@nLin)
	    oRel:say(nLin,nColun,cFundo,oFont)
	Endif
Else
	nLin := 340
Endif

Return
                 


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³FmtLinGr()³ Autor ³ Roberto Souza         ³ Data ³ 05/01/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Formata linha para impressao gráfica                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FmtLinGr(aValores,cFundo,cPictN,cPictC,nLin,lImprime,bCabec,nTamLin)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis da funcao                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local cConteudo:='', cLetra:=''
Local nPos:=0, i:=0, j:=0
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Sets para a Funcao, mudar se necessario               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local cPictNPad:='@E 999,999,999.99'
Local cPictCPad:='@!'
Local cCharOld  :='#'
Local cCharBusca:='±'
Local cTipoFundo:=ValType(cFundo)
Local nFor:=1
Local cAlias := Alias()
Local lImprime := .T.
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Troca # por cCharBusca pois existem dados com # que devem    ³
//³ ser impressos corretamente.                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cTipoFundo == "C"
	cFundo:=StrTran(cFundo,cCharOld,cCharBusca)
ElseIf cTipoFundo == "A"
	For i:=1 to Len(cFundo)
		cFundo[i]:=StrTran(cFundo[i],cCharOld,cCharBusca)
	Next i
EndIf

aValores:=Iif(Empty(aValores),{},aValores)
aValores:=Iif(cTipoFundo=="C",aValores,{})
lImprime:=Iif(lImprime==NIL,.t.,lImprime)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Substitue o caracter cCharBusca por "_" nas strings          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nFor:=1 To Len(aValores)
	If ValType(aValores[nFor])=="C"
		If At(cCharBusca,aValores[nFor]) > 0
			aValores[nFor]:=StrTran(aValores[nFor],cCharBusca,"_")
		EndIf
	EndIf
Next

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Rotina de substituicao                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For i:=1 to Len(aValores)
	If ValType(aValores[i])=='A'
		If !Empty(aValores[i,2])
			cConteudo:=Transform(aValores[i,1],aValores[i,2])
		Else
			If Type(aValores[i,1])=='N'
				cConteudo:=Str(aValores[i,1])
			Else
				cConteudo:=aValores[i,1]
			EndIf
		EndIf
	Else
		cPictN:=Iif(Empty(cPictN),cPictNPad,cPictN)
		cPictC:=Iif(Empty(cPictC),cPictCPad,cPictC)
		aValores[i]:=Iif(aValores[i]==NIL,"",aValores[i])
		If ValType(aValores[i])=='N'
			cConteudo:=Transform(aValores[i],cPictN)
		Else
			cConteudo:=Transform(aValores[i],cPictC)
		EndIf
	EndIf
	nPos:=0
	cFormato:=""
	nPos:=At(cCharBusca,cFundo)
	If nPos>0
		cLetra:=cCharBusca
		j:=nPos
		While cLetra==cCharBusca
			cLetra:=Substr(cFundo,j,1)
			If cLetra==cCharBusca
				cFormato+=cLetra
			EndIf
			j++
		End
		If Len(cFormato)>Len(cConteudo)
			If ValType(aValores[i]) <> 'N'
				cConteudo+=Space(Len(cFormato)-Len(cConteudo))
			Else
				cConteudo := Space(Len(cFormato)-Len(cConteudo))+ cConteudo	
			EndIf
		Endif
		cFundo:=Stuff(cFundo,nPos,Len(cConteudo),cConteudo)
	EndIf
Next

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Devolve array de dados com mesmo tamanho mas vazio           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Len(aValores)>0
	aValores:=Array(Len(aValores))
EndIf
DbSelectArea(cAlias)
nLin += 40
RETURN (cFundo)