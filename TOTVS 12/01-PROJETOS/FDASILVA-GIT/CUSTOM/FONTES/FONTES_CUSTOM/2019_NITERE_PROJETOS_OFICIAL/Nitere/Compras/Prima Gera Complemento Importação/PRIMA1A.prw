#INCLUDE "TOPCONN.CH"
#INCLUDE "FIVEWIN.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "RWMAKE.CH"

/** ------------------------------------------------------------------------------------------
{Protheus.doc} PRIMA1A
Projeto Prima NITERE SUPORTE SOLUÇÃO FISCAL
Gera registros na tabela CD5-Complemento de Importação a partir da tabela SF1-Nota Fiscal Entrada Importação UF=EX. Tabela SD1 é Utilizada para Itens do processo 
@param: Nil
@author: PRIMA PPS PRIMA PROCESSAMENTO DE DADOS - Divisão Projetos - NITERE Solicitante. Projeto Funcional.Paulo Melo  Projeto Logico.Paulo Melo Codificação. Equipe Fiscal 
@since: 10/08/2014
@version:  PRIMA1A_1.00.01
@Uso: Protheus 11. TopConect. SqlServer
@PROCEXECSTART: Chamada por Menu Protheus11
@PROCEXECMAIN: PRIMA1A(). Função principal de execução da rotina, preparação de ambiente
@PROCEXEC
------------------------------------------------------------------------------------------ **/
User Function PRIMA1A()

Private nOpcA
Private cCadastro 	:= "Prima Soluções - Gera Complemento de Importação"
Private aRotina 		:= { {"Pesquisar","AxPesqui",0,1} ,;
		                      {"Visualizar","AxVisual",0,2},;  
                     			{"Gera Complemento","U_PRIMA1B",0,4}}
Private cDelFunc	 	:= ".T." 
Private cString 		:= "SF1"

MsgBox("A NOTA FISCAL JA DEVE ESTAR CLASSIFICADA. Posicione na nota fiscal de importação para geração do complemento de importação","Prima Suporte","INFO")   

// Nota Fiscal 000006858 exemplo

dbSelectArea("SF1")
dbGotop()
dbSetOrder(1)
dbSelectArea(cString)
mBrowse( 6,1,22,75,cString)
Return(Nil)







/** ------------------------------------------------------------------------------------------
{Protheus.doc} PRIMA1B
Projeto Prima NITERE SUPORTE SOLUÇÃO FISCAL
Gera registros na tabela CD5-Complemento de Importação a partir da tabela SF1-Nota Fiscal Entrada Importação UF=EX. Tabela SD1 é Utilizada para Itens do processo 
@param: Nil
@author: PRIMA PPS PRIMA PROCESSAMENTO DE DADOS - Divisão Projetos - NITERE Solicitante. Projeto Funcional.Paulo Melo  Projeto Logico.Paulo Melo Codificação. Equipe Fiscal 
@since: 10/08/2014
@version:  PRIMA1B_1.00.01
@Uso: Protheus 11. TopConect. SqlServer
@PROCEXECSTART: Chamada por PRIMA1A()
@PROCEXEMAIN: Função Dependente.Agregadora.Recursiva. Não possui processamento. Aciona Funções Principais de Processamento
------------------------------------------------------------------------------------------ **/                                    \
User Function PRIMA1B()

Private cRLF	    := CHR(13) + CHR(10)
Private cTP     	:= space(02)
Private cQUERY		:= ''

// Permite apenas nota fiscal de importação
If SF1->F1_EST    <> "EX"
	 MsgBox("Esta rotina trata apenas notas fiscal de entrada de importação. Processo não podera continuar","Prima Suporte","ALERT")   
   Return()
Endif   

// Verifica se a nota fiscal ja existe na tabela de complemento de importação
dbSelectArea("CD5")
dbSetOrder(1)
dbGotop()
If dbSeek(xfilial("CD5") + SF1->F1_DOC      + SF1->F1_SERIE    + SF1->F1_FORNECE  + SF1->F1_LOJA )
   lExisteNotaJaComplementada	:= .T.
   MsgBox("Complemento de importação ja existe. Exclua o Complemento  Nota " + SF1->F1_DOC  + "  Serie " + SF1->F1_SERIE  + "  Fornecedor/Loja " + SF1->F1_FORNECE + "/" + SF1->F1_LOJA ,"Prima Suporte","ALERT")   
   Return()
Endif

aColsNFItensSelecao 	:= {}

PROCESSA({||FUN101CD5SF1_Inicia()})	// Gerar Query
PROCESSA({||FUN102TrataNFItensSelecao(aColsNFItensSelecao)})

Return()





/** ------------------------------------------------------------------------------------------
{Protheus.doc} FUN101CD5SF1_Inicia
Projeto Prima NITERE SUPORTE SOLUÇÃO FISCAL
Gera registros na tabela CD5-Complemento de Importação a partir da tabela SF1-Nota Fiscal Entrada Importação UF=EX. Tabela SD1 é Utilizada para Itens do processo 
@param: Nil
@author: PRIMA PPS PRIMA PROCESSAMENTO DE DADOS - Divisão Projetos - NITERE Solicitante. Projeto Funcional.Paulo Melo  Projeto Logico.Paulo Melo Codificação. Equipe Fiscal 
@since: 10/08/2014
@version:  PRIMA1B_1.00.01
@Uso: Protheus 11. TopConect. SqlServer
@PROCEXECSTART: Chamada por PRIMA1A()
@PROCEXEMAIN: Função Responsavel por gravar no array informações da nota fiscal de entrada posicionada
------------------------------------------------------------------------------------------ **/                                    \
Static Function FUN101CD5SF1_Inicia()

local I := 0
LOCAL cQUERY
LOCAL CountItem := 0.0
Local lAchouNfArray	:= .F.
Local CD5DOC           := Space(9)   //Numero da NF
Local CD5SERIE         := Space(3)   // Serie da NF
Local CD5ESPEC         := Space(5)   //Especie da NF
Local CD5FORNEC        := Space(6)   //Fornecedor do documento
Local CD5LOJA          := Space(2)   //Codigo da loja Cli/For
Local CD5TPIMP         := Space(1)   //Tipo documento importacao
Local CD5DOCIMP        := Space(50)  // Numero doc. importacao
Local CD5ACDRAW        := Space(20)  // Numero do Ato Concessorio
Local CD5NDI           := Space(10)  // No. da D.I.
Local CD5DTDI          := Ctod("  /  /  ")  //    Data Registro D.I.
Local CD5LOCDES        := Space(30) //   Descricao do Local
Local CD5UFDES         := Space(2) //    UF do Desembaraco
Local CD5DTDES         := Ctod("  /  /  ")  //    Dt.Desembar.
Local CD5CODEXP        := Space(6)   //    Cod Exportador
Local CD5CODFAB        := Space(6) //    Cod Fabricante
Local CD5DTPPIS        := Ctod("  /  /  ") //    Data de Pagamento PIS
Local CD5DTPCOF        := Ctod("  /  /  ") //    Data de Pagamento COFINS
Local CD5LOCAL         := Space(1) //    Local da execucao do serv
Local CD5BCIMP         := 0  // Vlr BC Importacao
Local CD5DSPAD         := 0  //  Vlr Desp.Aduaneira
Local CD5VLRII         := 0  // Vlr Imp.Importacao
Local CD5VLRIOF        := 0  //  Vlr IOF

dbSelectArea("SA2")
dbSetOrder(1)
dbGotop()
If !dbSeek(xfilial("SA2") + SF1->F1_FORNECE + SF1->F1_LOJA )
   MsgBox("Codigo Fornecedor não encontrado no cadastro","Prima Suporte","ALERT")   
   Return()
EndIf


aColsNFItensSelecao  :={}
CD5DOC           := SF1->F1_DOC       //Numero da NF
CD5SERIE         := SF1->F1_SERIE     // Serie da NF
CD5ESPEC         := SF1->F1_ESPECIE   //Especie da NF
CD5FORNEC        := SF1->F1_FORNECE   //Fornecedor do documento
CD5LOJA          := SF1->F1_LOJA      //Codigo da loja Cli/For
CD5TPIMP         := "0"    						//Tipo documento importacao
CD5DOCIMP        := Space(50)  				// Numero doc. importacao
CD5ACDRAW        := Space(20)  				// Numero do Ato Concessorio
CD5NDI           := Space(10)  				// No. da D.I.
CD5DTDI          := Ctod("  /  /  ")  //   	 Data Registro D.I.
CD5LOCDES        := Space(30) 				//  	 Descricao do Local
CD5UFDES         := Space(2) 					//    UF do Desembaraco
CD5DTDES         := Ctod("  /  /  ")  //    Dt.Desembar.
CD5CODEXP        := SF1->F1_FORNECE   //    Cod Exportador
CD5CODFAB        := SF1->F1_FORNECE   //    Cod Fabricante
CD5LOJEXP        := SF1->F1_LOJA    	//    Loja Exportador
CD5LOJFAB        := SF1->F1_LOJA    	//    Loja Fabricante



CD5DTPPIS        := Ctod("  /  /  ") //    Data de Pagamento PIS
CD5DTPCOF        := Ctod("  /  /  ") //    Data de Pagamento COFINS
CD5LOCAL                    := Space(1) //                da execucao do serv


AADD(aColsNFItensSelecao,{IIf(Empty(SF1->F1_STATUS), "NAO", "SIM") ,;
CD5DOC 							,;
CD5SERIE 						,;
CD5ESPEC						,;
CD5FORNEC						,;
CD5LOJA							,;
SA2->A2_NOME				,;
SF1->F1_EMISSAO  		,;
SF1->F1_DTDIGIT  		,;
CD5TPIMP          	,;    //	Tipo documento importacao
CD5DOCIMP          	,;    // 	Numero doc. importacao
CD5ACDRAW          	,;    // 	Numero do Ato Concessorio
CD5NDI          		,;    // 	No. da D.I.
CD5DTDI          		,;    //  Data Registro D.I.
CD5LOCDES          	,;    //  Descricao do Local
CD5UFDES          	,;    //  UF do Desembaraco
CD5DTDES          	,;    //  Dt.Desembar.
CD5CODEXP          	,;    //  Cod Exportador
CD5LOJEXP						,;    //  Loja Exportador
CD5CODFAB          	,;    //  Cod Fabricante
CD5LOJFAB          	,;    //  Loja Fabricante
CD5DTPPIS          	,;    //  Data de Pagamento PIS
CD5DTPCOF          	,;    //  Data de Pagamento COFINS
CD5LOCAL            ,;    //  Data execucao do serv
,.F.})

Return()








/** ------------------------------------------------------------------------------------------
{Protheus.doc} FUN102TrataNFItensSelecao
Projeto Prima NITERE SUPORTE SOLUÇÃO FISCAL
Gera registros na tabela CD5-Complemento de Importação a partir da tabela SF1-Nota Fiscal Entrada Importação UF=EX. Tabela SD1 é Utilizada para Itens do processo 
@param: _aColsNFItensSelecao
@author: PRIMA PPS PRIMA PROCESSAMENTO DE DADOS - Divisão Projetos - NITERE Solicitante. Projeto Funcional.Paulo Melo  Projeto Logico.Paulo Melo Codificação. Equipe Fiscal 
@since: 10/08/2014
@version:  PRIMA1B_1.00.01
@Uso: Protheus 11. TopConect. SqlServer
@PROCEXECSTART: Chamada por PRIMA1A()
@PROCEXEMAIN: Função Responsavel por exibir campos de entrada que participam dos itens do complemento de importação
------------------------------------------------------------------------------------------ **/                                    \
Static Function FUN102TrataNFItensSelecao(_aColsNFItensSelecao)

Local aPosGet	     := {}
Local aSizeAut       := MsAdvSize(,.F.,400)
Local aObjects	     := {}
Local cCadastro      := "Manutenção Comlemento"
Local aTitles	     := {OemToAnsi("Produtos"),;
OemToAnsi("xxxx"),;
OemToAnsi("yyyy"),;
OemToAnsi("zzzz"),;
OemToAnsi("wwww")}

local aDialogs       := {"Produtos","xxxx","yyyy","zzzz","wwww"}
Local cAlias         := "SB2"
Local aTab           := {}
Local nJ             := 0
Local cPICT          :="@E 99,999,999.9999"
Local c2PICT         :="@E 99,999,999.9999"
local      nX        := 0
Local aBotoes        := {}               	// Botoes especificos da Enchoice

Private oFolder
Private aObj[21]	 // Array com os objetos utilizados no Folder
Private aObj2[2]     // Array 2 com objetos utilizados no Folder

Private aColsNFItensSelecao := Aclone(_aColsNFItensSelecao)
Private aHeader  	 := {}
Private nopca
Private lENTRE       :=.F.
Private nENTR        :=0
Private cVALIDF      :=SPACE(05)

nopcx     := 1
nopc      :=NOPCX
CPROC     :=SPACE(17)
NOPCA     :=NOPCX
cCadastro := "Manutenção Comlemento"
cOrdenExibicao :="Ordenação "

cAlias    := "SB2"
nUsado    := 0
cVALIDF   :=""


AADD(aHeader,{     "Classificada"									, "QTDITEM" ,""            ,04,0,""      ,"","C",""   ,"","","",".F."})//01
AADD(aHeader,{     "Nota Fiscal"									, "NFCNFNUM" ,""           ,06,0,""      ,"","C",""   ,"","","",".F."})//37
AADD(aHeader,{     "Serie"												, "NFCNFSERI" ,""          ,03,0,""      ,"","C",""   ,"","","",".F."})//38
AADD(aHeader,{     "Especie"											, "NFCNFESPE" ,""          ,03,0,""      ,"","C",""   ,"","","",".F."})//38
AADD(aHeader,{     "Fornecedor"										, "NFCFORCOD" ,""          ,06,0,""      ,"","C",""   ,"","","",".F."})//34
AADD(aHeader,{     "Loja"													, "NFCFORLOJ" ,""          ,02,0,""      ,"","C",""   ,"","","",".F."})//35
AADD(aHeader,{     "Nome"													, "NFCFORNOM" ,""          ,40,0,""      ,"","C",""   ,"","","",".F."})//36
AADD(aHeader,{     "Emissao"											, "NFCNFDATA" ,""          ,08,0,""      ,"","D",""   ,"","","",".F."})//39
AADD(aHeader,{     "Digitação"										, "NFCNFDATADI" ,""        ,08,0,""      ,"","D",""   ,"","","",".F."})//39
AADD(aHeader,{     "Tipo documento importacao"    , "CD5TPIMP" ,""           ,01,0,""      ,"","C",""   ,"","","",".T."})//36
AADD(aHeader,{     "Numero doc. importacao"				, "CD5DOCIMP" ,""          ,50,0,""      ,"","C",""   ,"","","",".T."})//36
AADD(aHeader,{     "Numero do Ato Concessorio"		, "CD5ACDRAW" ,""          ,20,0,""      ,"","C",""   ,"","","",".T."})//36
AADD(aHeader,{     "No. da D.I."									, "CD5NDI" ,""             ,10,0,""      ,"","C",""   ,"","","",".T."})//36
AADD(aHeader,{     "Data Registro D.I."						, "CD5DTDI" ,""            ,08,0,""      ,"","D",""   ,"","","",".T."})//39
AADD(aHeader,{     "Descricao do Local"						, "CD5LOCDES" ,""          ,40,0,""      ,"","C",""   ,"","","",".T."})//36
AADD(aHeader,{     "UF do Desembaraco"						, "CD5UFDES" ,""           ,02,0,""      ,"","C",""   ,"","","",".T."})//36
AADD(aHeader,{     "Data Desembaraço"							, "CD5DTDES" ,""           ,08,0,""      ,"","D",""   ,"","","",".T."})//39
AADD(aHeader,{     "Cod Exportador"								, "CD5CODEXP" ,""          ,06,0,""      ,"","C",""   ,"","","",".T."})//36
AADD(aHeader,{     "Loja Exportador"							, "CD5LOJEXP" ,""          ,026,0,""      ,"","C",""   ,"","","",".T."})//36
AADD(aHeader,{     "Cod Fabricante"								, "CD5CODFAB" ,""          ,06,0,""      ,"","C",""   ,"","","",".T."})//36
AADD(aHeader,{     "Loja Fabricante"							, "CD5LOJFABB" ,""         ,02,0,""      ,"","C",""   ,"","","",".T."})//36

AADD(aHeader,{     "Data Pagto. PIS"							, "CD5DTPPIS" ,""          ,08,0,""      ,"","D",""   ,"","","",".T."})//39
AADD(aHeader,{     "Data Pagto. COFINS"						, "CD5DTPCOF" ,""          ,08,0,""      ,"","D",""   ,"","","",".T."})//39
AADD(aHeader,{     "Local da execucao do serv"		, "CD5LOCAL" ,""         	 ,01,0,""      ,"","C",""   ,"","","",".T."})//36



_cFile	:= "Complemento  "

aObjects := {}
AAdd( aObjects, { 0,    41, .T., .F. } )
AAdd( aObjects, { 100, 100, .T., .T. } )
AAdd( aObjects, { 0,    75, .T., .F. } )
aInfo   := { aSizeAut[ 1 ], aSizeAut[ 2 ], aSizeAut[ 3 ], aSizeAut[ 4 ], 3, 3 }
aPosObj := MsObjSize( aInfo, aObjects )
aPosGet := MsObjGetPos(aSizeAut[3]-aSizeAut[1],305,;
{{3,40,95,165,217,234,268},;
{10,40,111,145,223,268,60},;
{5,70,160,205,295},;
{6,34,200,215},;
{6,34,80,113,160,185},;
{6,34,245,268,260},;
{10,50,150,190},;
{273,130,190},;
{8,45,80,103,139,173,200,235,270},;
{133,190,144,190,289,293},;
{142,293,140},;
{9,47,188,148,9,146} } )

DEFINE MSDIALOG oDlgDIItensSelecao FROM aSizeAut[7],0 TO aSizeAut[6],aSizeAut[5] TITLE "Geração de Complemento de Importação"  OF oMainWnd PIXEL
nMeio:=INT( ((oMainWnd:nBottom-60) -(oMainWnd:nTop+125) ) / 4 )-10


nLin:=17
@ nLin,aPosGet[1,1] SAY OemToAnsi("Gera Complemento")  SIZE 300,007                       OF oDlgDIItensSelecao PIXEL
nLin+=12

@ (aPosObj[3,1]-07)+60,150             BUTTON OemToAnsi("Gera Complemento")              OF oDlgDIItensSelecao PIXEL SIZE 050,015 ACTION FUN103GeraCD5Complemento()
nLin:=17
nLin+=12
oColsDIItensSelecao:= (MsNewGetDados():New( nLin ,aPosObj[2,2],aPosObj[3,1]+50,aPosObj[2,4],GD_UPDATE+GD_DELETE ,/*"NfeLOkSE2"*/,/*REQ_OPSD3()*/,/*inicpos*/,/*aCpoHead*/,          ,1000 ,/*Ffieldok*/,/*superdel*/,/*delok*/,oDlgDIItensSelecao,aHeader,aColsNFItensSelecao))
oColsDIItensSelecao:oBrowse:Refresh()
ACTIVATE MSDIALOG oDlgDIItensSelecao ON INIT EnchoiceBar(oDlgDIItensSelecao,{||(oDlgDIItensSelecao:End(),nOpcA:=9)},{||(oDlgDIItensSelecao:End(),nOpcA:=0)},,aBotoes) centered
lRETmenu := .T.
Return(lRETmenu)





/** ------------------------------------------------------------------------------------------
{Protheus.doc} FUN103GeraCD5Complemento
Projeto Prima NITERE SUPORTE SOLUÇÃO FISCAL
Gera registros na tabela CD5-Complemento de Importação a partir da tabela SF1-Nota Fiscal Entrada Importação UF=EX. Tabela SD1 é Utilizada para Itens do processo 
@param: _aColsNFItensSelecao
@author: PRIMA PPS PRIMA PROCESSAMENTO DE DADOS - Divisão Projetos - NITERE Solicitante. Projeto Funcional.Paulo Melo  Projeto Logico.Paulo Melo Codificação. Equipe Fiscal 
@since: 10/08/2014
@version:  PRIMA1B_1.00.01
@Uso: Protheus 11. TopConect. SqlServer
@PROCEXECSTART: Chamada por PRIMA1A()
@PROCEXEMAIN: Função Responsavel por gravar itens do complemento de importação
------------------------------------------------------------------------------------------ **/                                    \
Static Function FUN103GeraCD5Complemento()

Local lRET :=.T.
Local _nLinhaPosicionada	:= 0
Local acolsFunc001	:= {}
Local aColsPOItensSelecao 	:= {}
Local cQUERY
Local B1UM		:= ""
Local B1SEGUM	:= ""
Local B1CONV	:= 0
Local B1TIPCONV := ""
Local cNFCHAWB  := ""
Local cNFCIDMICR:= ""
Local cNFCUMREC := ""
Local lExisteNotaNãoClassificada	:= .F.
Local lExisteNotaJaComplementada	:= .F.

IF MsgBox("ATENCAO.. GERA COMPLEMENTO  " + substr(cUsuario,7,15) + "  Confirma a Geracao de Complemento" ,"GERA COMPLEMENTO","YESNO") == .F.
   Return()
Endif

acolsFunc001            := oColsDIItensSelecao:aCols
_nLinhaPosicionada      := oColsDIItensSelecao:nAT

// Verifica se as notas fiscais ja tenham complemento realizado
For lko := 1 To Len(acolsFunc001)
    SF1F1_STATUS		:= acolsFunc001[lko][01]
	CD5DOC				:= acolsFunc001[lko][02]
	CD5SERIE			:= acolsFunc001[lko][03]
	CD5ESPEC			:= acolsFunc001[lko][04]
	CD5FORNEC		  := acolsFunc001[lko][05]
	CD5LOJA				:= acolsFunc001[lko][06]
  CD5DOCIMP			:= acolsFunc001[lko][11]    // Numero doc. importacao

    dbSelectArea("CD5")
    dbSetOrder(1)
    dbGotop()
    // Chave 1  CD5_FILIAL+     CD5_DOC + CD5_SERIE + CD5_FORNEC + CD5_LOJA + CD5_DOCIMP
    If dbSeek(xfilial("CD5") + CD5DOC  + CD5SERIE  + CD5FORNEC  + CD5LOJA  + CD5DOCIMP )
       lExisteNotaJaComplementada	:= .T.
       MsgBox("Complemento de importação ja existe.  Nota " + CD5DOC  + "  Serie " + CD5SERIE  + "  Fornecedor/Loja " + CD5FORNEC + "/" + CD5LOJA  + " Doc.Importação " + CD5DOCIMP,"Prima Suporte","ALERT")   
    Endif
Next Lko
If lExisteNotaJaComplementada	==  .T.
   MsgBox("Favor Cancelar os Complementos. Processo não podera continuar","Prima Suporte","ALERT")   
   Return()
Endif

// Inicia processo de gravação da nota fiscal de complemento
For lko := 1 To Len(acolsFunc001)
    SF1F1_STATUS		:= acolsFunc001[lko][01]
 		CD5DOC				:= acolsFunc001[lko][02]
	  CD5SERIE			:= acolsFunc001[lko][03]
	  CD5ESPEC			:= acolsFunc001[lko][04]
	  CD5FORNEC		  := acolsFunc001[lko][05]
	  CD5LOJA				:= acolsFunc001[lko][06]
	  NFCFORNOM			:= acolsFunc001[lko][07]
    SF1F1EMISSAO	:= acolsFunc001[lko][08]
    SF1F1DTDIGIT	:= acolsFunc001[lko][09]
    CD5TPIMP			:= acolsFunc001[lko][10]		//Tipo documento importacao
    CD5DOCIMP			:= acolsFunc001[lko][11]    // Numero doc. importacao
    CD5ACDRAW			:= acolsFunc001[lko][12]    // Numero do Ato Concessorio
    CD5NDI				:= acolsFunc001[lko][13]    // No. da D.I.
    CD5DTDI				:= acolsFunc001[lko][14]    //    Data Registro D.I.
    CD5LOCDES			:= acolsFunc001[lko][15]    //   Descricao do Local
    CD5UFDES			:= acolsFunc001[lko][16]    //    UF do Desembaraco
    CD5DTDES			:= acolsFunc001[lko][17]    //    Dt.Desembar.
    CD5CODEXP			:= acolsFunc001[lko][18]    //    Cod Exportador
		CD5LOJEXP			:= acolsFunc001[lko][19]  	//    Loja Exportador
    CD5CODFAB			:= acolsFunc001[lko][20]    //    Cod Fabricante
    CD5LOJFAB			:= acolsFunc001[lko][21]    //    Loja Fabricante
    CD5DTPPIS			:= acolsFunc001[lko][22]    //    Data de Pagamento PIS
    CD5DTPCOF			:= acolsFunc001[lko][23]    //    Data de Pagamento COFINS
    CD5LOCAL			:= acolsFunc001[lko][24]    //    da execucao do serv


    // SF1 - Inicia Posicionamento nos arquivos
    dbSelectArea("SF1")
    dbSetOrder(1)
    dbGotop()

   If !dbSeek(xfilial("SF1") + CD5DOC + CD5SERIE + CD5FORNEC + CD5LOJA	) 
       MsgBox("Erro no posicionamento de arquivos, cabeçario nota fiscal. Não foi possivel localizar Nota Fiscal " + CD5DOC + "  Serie " + CD5SERIE,"Prima Suporte","ALERT")   
       Exit
    Endif

    // SD1 - Inicia Posicionamento nos arquivos
    dbSelectArea("SD1")
    dbSetOrder(1)
    dbGotop()
    If !dbSeek(xfilial("SD1")+ CD5DOC + CD5SERIE + CD5FORNEC + CD5LOJA)
       MsgBox("Erro no posicionamento de arquivos, itens nota fiscal. Não foi possivel localizar Nota Fiscal " + CD5DOC + "  Serie " + CD5SERIE,"Prima Suporte","ALERT")   
       Exit
    Endif

    // Inicia Processo de Gravação na tabela de complemento
    dbSelectArea("SD1")
    Do While !eof() .AND. SD1->D1_DOC+SD1->D1_SERIE+SD1->D1_FORNECE+SD1->D1_LOJA  ==  CD5DOC + CD5SERIE + CD5FORNEC + CD5LOJA
       dbSelectArea("CD5")
       RecLock("CD5",.T.)
       CD5_FILIAL			:= XFILIAL("CD5")        	// OK
	     CD5_DOC				:= CD5DOC                	// OK
	     CD5_SERIE			:= CD5SERIE              	// OK
	     CD5_ESPEC			:= CD5ESPEC              	/// OK
	     CD5_FORNEC		  := CD5FORNEC             	// OK
	     CD5_LOJA				:= CD5LOJA               	// OK
       CD5_TPIMP			:= CD5TPIMP								//  OK Tipo documento importacao
       CD5_DOCIMP			:= CD5DOCIMP   						// OK Numero doc. importacao
       CD5_BSPIS			:= SD1->D1_BASIMP6
       CD5_ALPIS 			:= SD1->D1_ALQIMP6
       CD5_VLPIS 			:= SD1->D1_VALIMP6
       CD5_BSCOF 			:= SD1->D1_BASIMP5
       CD5_ALCOF 			:= SD1->D1_ALQIMP5
       CD5_VLCOF 			:= SD1->D1_VALIMP5
       CD5_ACDRAW			:= CD5ACDRAW    		// OK Numero do Ato Concessorio
       CD5_NDI				:= CD5NDI   				// OK No. da D.I.
       CD5_DTDI				:= CD5DTDI    			// OK   Data Registro D.I.
       CD5_LOCDES			:= CD5LOCDES    		// OK   Descricao do Local
       CD5_UFDES			:= CD5UFDES   			// OK   UF do Desembaraco
       CD5_DTDES			:= CD5DTDES    			// OK   Dt.Desembar.
       CD5_CODEXP			:= CD5CODEXP    		// OK    Cod Exportador
			 CD5_LOJEXP			:= CD5LOJEXP 				//    Loja Exportador
       CD5_NADIC 			:= AllTrim(Str(Val(SD1->D1_ITEM),3))						//*** Adicao
       CD5_SQADIC			:= AllTrim(Str(Val(SD1->D1_ITEM),3)) 						//*** SEquencia Adicao
       CD5_CODFAB			:= CD5CODFAB    		// OK    Cod Fabricante
    	 CD5_LOJFAB			:= CD5LOJFAB   			//    Loja Fabricante
       CD5_VDESDI			:= 0								// ***   Valor desconto
       CD5_DTPPIS			:= CD5DTPPIS    		// OK   Data de Pagamento PIS
       CD5_DTPCOF			:= CD5DTPCOF   			// OK   Data de Pagamento COFINS
       CD5_LOCAL			:= CD5LOCAL   			// OK   LOcal da execucao do serv
       CD5_BCIMP 			:= 0								// ***	Vlr BC Importacao
       CD5_DSPAD 			:= 0								// ***	Vlr Desp.Aduaneira
       CD5_VLRII 			:= SD1->D1_II     	// ***  Vlr Imp.Importacao
       CD5_VLRIOF			:= 0								// ***  Vlr IOF
       CD5_ITEM  			:= SD1->D1_ITEM
       CD5->( msUnlock() )
       dbSelectArea("SD1")
       dbSkip()
    Enddo
Next lko

MsgBox("Processo de Geração de Complemento de Importação Concluido com Sucesso","Prima Suporte","ALERT")   
Return()


