#INCLUDE "Sm1m070.ch"
#include "protheus.CH"
#include "SDIC.ch"

//Posicoes do Array aRegSE2
#DEFINE _NUM     01
#DEFINE _PARCELA 02
#DEFINE _TIPO    03
#DEFINE _PESSOA  04
#DEFINE _SERIE   05
#DEFINE _SALDO   06
#DEFINE _MOEDA   07
#DEFINE _MARKED  08
#DEFINE _RECNO   09

#DEFINE _VALOR    3
#DEFINE _SALDO1   6
#DEFINE _EMISSAO  7
#DEFINE _VENCTO   8

#DEFINE _RETIVA  14
#DEFINE _RETIB   15
#DEFINE _NOME    16
#DEFINE _JUROS   17
#DEFINE _DESCONT 18
#DEFINE _NATUREZ 19
#DEFINE _ABATIM  20

#DEFINE _ELEMEN  20

//Posicoes do Array aTemp
#DEFINE _TMPMOED   08   

//Posicoes do ListBox
#DEFINE H_OK		1
#DEFINE H_FORNECE	2
#DEFINE H_NOME    	4
#DEFINE H_NF      	5
#DEFINE H_NCC_PA  	6
#DEFINE H_TOTAL 	7
#DEFINE H_RETGAN	8
#DEFINE H_RETIVA	9
#DEFINE H_RETIB 	10
#DEFINE H_TOTALVL 	11
#DEFINE H_PORDESC 	12
#DEFINE H_TOTRET 	13
#DEFINE H_DESCVL 	14

//Static 	nPosTipo,nPosTpDoc,nPosMoeda,nPosNum,nPosBanco,nPosAge,nPosConta,nPosEmi,nPosVcto,nPosVlr
Static cAgente
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ Sm1m070  ³ Autor ³ Fernando Machima       ³ Data ³ 19.02.02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Ordem de Pago                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SmallERP                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR    ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³                ³        ³      ³                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Sm1m070()

Local cDescMoeda := ""
Local lContinua  := .T.
Local nA

//Declaracao de variaveis Multimoeda
Private aTxMoedas	:=	{}

//Imposto Loc. ARGENTINA
If cAgente == Nil .And. cPaisLoc == "ARG"
	cAgente	:= GETMV("MV_AGENTE")
Endif

SM2->(DbSetOrder(1))

//Verifica se existe um registro no SM2 com as taxas da moeda do dia
//Se o parametro MV_MOEDA2 nao estiver preenchido nao estah usando outras moedas
If !SM2->(DbSeek(xFilial("SM2")+DTOS(dDatabase()))) .And. !Empty(GetMv("MV_MOEDA2"))
   HELP(2,"TAXAMD",STR0001+DTOC(dDatabase()),STR0002) //"As taxas das moedas nao estao cadastradas para o dia "###"Acesse o cadastro de moedas e indique a taxa."
   lContinua  := .F.
EndIf

If lContinua
	//Inicializar Array com as cotacoes e Nomes de Moedas segundo o arquivo SM2
	Aadd(aTxMoedas,{"",1,PesqPict("SM2","M2_MOEDA1")})
	For nA	:=	2 To 5
		cDescMoeda  := GetMv("MV_MOEDA"+Str(nA,1))
		If !Empty(cDescMoeda)
			Aadd(aTxMoedas,{cDescMoeda,RecMoeda(dDatabase(),nA),PesqPict("SM2","M2_MOEDA"+Str(nA,1)) })
			//Verifica se para todas as moedas ativas do sistema o valor da taxa no SM2 eh maior que zero
			If aTxMoedas[nA][2] == 0
				HELP(2,"TXMOEDA",STR0003+cDescMoeda+STR0004,STR0002) //"A taxa da moeda "###" para o dia de hoje nao esta cadastrada."###"Acesse o cadastro de moedas e indique a taxa."
				lContinua  := .F.
				Exit
			EndIf
		Else
			Exit
		Endif
	Next nA

    aPerg := {;
	{"M1M070","01","De Vencimento      ?","¨De Vencimiento    ?","From Due           ?","mv_ch1","D",8,0,0,"G","","","","","","01/01/02","","","","","","","","","","","","","","","","","","","","",""},;
	{"M1M070","02","Ate Vencimento     ?","¨Hasta Vencimiento ?","To Due             ?","mv_ch2","D",8,0,0,"G","","","","","","31/12/05","","","","","","","","","","","","","","","","","","","","",""},;
	{"M1M070","03","Fornecedor         ?","¨Proveedor         ?","Supplier           ?","mv_ch3","C",6,0,0,"G","","","","","","","","","","","","","","","","","","","","","","","","","","","SA1"}}
	
    CreateSX1(aPerg)	
EndIf

If lContinua	
   PRIVATE aRotina	:= 	{	{ STR0050,"AxPesqui"   , 1},;  //"Pesquisar"
                            { STR0005,"M1M070Baixa", 3},;  //"Baixar"
     					    { STR0006,"M1M070Canc" , 4}}   //"Canc. Baixa"

   dbSelectArea("SEK")
   dbSetOrder(1)                                                               
   mBrowse("SEK",STR0007,aRotina)  //"Ordem de Pago"   
EndIf

Return

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M1M070Baixa³ Autor ³  Fernando Machima       ³ Data ³21.03.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Executa a baixa dos titulos gerando a Ordem de Pago           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SmallERP                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M1M070Baixa(cAlias,nReg,nOpc)

Local aPerg     := {}
Local aSize		:= {}
Local aObjects	:= {}
Local aInfo		:= {}
Local oWnd		:= GetMainWnd()
Local aObj[02]
Local aFolders
Local lContinua := .F.
Local nX 		:= 0

Private oListTitP //Objeto ListBox dos Titulos
Private oOk	        := LoadBitMap(GetResources(), "LBOK")
Private oNo	        := LoadBitMap(GetResources(), "LBNO")
Private oNever      := LoadBitMap(GetResources(), "DISABLE")
Private oTotalPg
Private oGetDados
Private oAPagar
Private oNomeMoeda
Private oRetGan
Private	oRetIB
Private aRegSE2     := {}
Private aPgtos      := {}
Private aRetGAN     := {}
Private aRetIB      := {}
Private cCateg      := Criavar("SED","ED_CODCAT")
Private lBaixaChq   := .F.
Private nTotalPg    := 0
Private nDecs		:=	MsDecimais("1")
Private	nMoedaCor	:=	1
Private nAPagar     := 0
Private	nValLiq     := 0
Private nRetGan     := 0
Private	nRetIB      := 0

Private cNomeMoeda  := GetMV("MV_MOEDA1")
Private lRecalc     := .F.

//Declaracao de variaveis onde serao carregadas as perguntas
Private dDatade,dDataAte,cFornec
Private dDatabase  := dDatabase()

While !lContinua
	If !Pergunte("M1M070",.T.)
		Return
	Else
		SA1->(DbSetOrder(1))
		If FindFunction("FWGetProduct") .And. FWGetProduct() $ "RM|UO"
			If Empty(mv_par03) .Or. !(SA1->(DbSeek(xFilial("SA1")+mv_par03))) .Or. SA1->A1_FORNEC == "N"
				HELP(2,"INVPESSOA",STR0071,STR0072) //"Fornecedor invalido para a selecao dos titulos"###"Verifique se este fornecedor esta cadastrado"
				lContinua  := .F.
			Else
				lContinua  := .T.
			EndIf
		ElseIf FindFunction("FWGetProduct") .And. FWGetProduct() == "ST" 
			If Empty(mv_par03) .Or. !(SA1->(DbSeek(xFilial("SA1")+mv_par03))) .Or. SA1->A1_IDENT != "2"
				HELP(2,"INVPESSOA",STR0071,STR0072) //"Fornecedor invalido para a selecao dos titulos"###"Verifique se este fornecedor esta cadastrado"
				lContinua  := .F.
			Else
				lContinua  := .T.
			EndIf		
		EndIf
	EndIf
EndDo

dDatade		:= mv_par01
dDataAte	:= mv_par02
cFornec   	:= mv_par03

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Faz o calculo automatico de dimensoes de objetos     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aFolders := {STR0009,STR0010}  //"Titulos selecionados"###"Formas de Pagamento"
	
aSize := MsAdvSize(,.F.)
aObjects := {}
AAdd( aObjects, { 110,050, .T., .F.} )
AAdd( aObjects, { 090,093, .T., .T.} )
AAdd( aObjects, { 000,075, .T., .F.} )
	
aInfo	:= { aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ], 3, 3 }
aPosObj	:= MsObjSize( aInfo, aObjects )
	
DEFINE MSDIALOG oDlg TITLE STR0011 From aSize[7],0 to aSize[6],aSize[5] of oWnd PIXEL    //"Geracao da Ordem de Pago"
	
oDlg:lMaximized := .F.	
		
oFolder := TFolder():New(aPosObj[1,1],aPosObj[1,2],aFolders,{},oDlg,,,, .T., .F.,aPosObj[3,4]-aPosObj[3,2],aPosObj[3,4]-aPosObj[3,3],)
For nX := 1 to Len(oFolder:aDialogs)
   DEFINE SBUTTON FROM 5000,5000 TYPE 5 ACTION Allwaystrue() ENABLE OF oFolder:aDialogs[nX]
Next nX
	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Folder dos Titulos                                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oFolder:aDialogs[1]:oFont := oDlg:oFont
aObj[01] := M1M070TitPg(oFolder:aDialogs[1],( aPosObj[3,4]-aPosObj[3,2] )-10)
oFolder:bChange := {|| If(oFolder:nOption==2 .And. cPaisLoc == "ARG",M1M070Retenc(),Nil)}	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Folders das Formas de Pagamento                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oFolder:aDialogs[2]:oFont := oDlg:oFont
aObj[02] := M1M070Pgto(oFolder:aDialogs[2],( aPosObj[3,4]-aPosObj[3,2] )-10,nOpc)
oFolder:bChange := {|| If(oFolder:nOption==2 .And. cPaisLoc == "ARG",M1M070Retenc(),Nil)}	
	
ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{||IIf(oGetDados:TudoOk() .And. M1M070Grava(),oDlg:End(),Nil)},{||oDlg:End()},,)	

Return


/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M1M070TitP ³ Autor ³  Fernando Machima       ³ Data ³15.03.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Seleciona os registros de acordo com os parametros e monta o  ³±±
±±³          ³ TWBrowse                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SmallERP                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M1M070TitPg(oDlg,nPosX)

Local aTemp     := {} 
Local aTam      := {}
Local aCpos     := {"","SE2->E2_NUM","SE2->E2_PARCELA","SE2->E2_SERIE","SE2->E2_VENCREA",;
                    "SE2->E2_NOME","SE2->E2_SALDO","SE2->E2_MOEDA"}
Local aCabec    := {" "} 
Local aMoeda    := {}
Local cCampo    := ""
Local cAlias    := ""
Local cTitulo   := ""
Local nTam      := 0
Local nI        := 0
Local cMoeda    := "1"
Local oCBX
Local nMoedaAnt

Aadd(aMoeda,GetMV("MV_MOEDA1"))
For nI	:=	2 To Len(aTxMoedas)
	Aadd(aMoeda,aTxMoedas[nI][1])
Next
                      
AAdd(aTam,20)  ///Inicializa com o tamanho da coluna do marcador 
//Monta o Array com o Titulo dos campos e o tamanho da celula no ListBox
For nI := 2 To Len(aCpos)
	cCampo := AllTrim(SubStr(aCpos[nI],6,10))
	cAlias := AllTrim(SubStr(aCpos[nI],1,03))
	cTitulo:= Trim(FieldDic(cCampo,SD_FTITLE,cAlias))
	nTam   := FieldDic(cCampo,SD_FSIZE,cAlias)

	AAdd(aCabec,cTitulo)
	AAdd(aTam,Iif(nTam > Len(Trim(cTitulo)),nTam*3.5,Len(Trim(cTitulo))*3.5))
	If aCpos[nI] == "SE2->E2_MOEDA"  //Redimensiona o tamanho para a descricao da moeda
	   aTam[_TMPMOED]  := Len(Trim(cTitulo))*7.4
	EndIf
Next nI

dbSelectArea("SE2")
dbSetOrder(2)

dbSeek(xFilial("SA2")+cFornec,.T.)
If !Eof()
   While !Eof() .And. SE2->E2_PESSOA == cFornec .And. SE2->E2_VENCREA <= dDataAte .And. SA2->A2_FILIAL == xFilial("SA2")

      If (SE2->E2_VENCREA < dDatade) .Or. (SE2->E2_VENCREA > dDataAte)
		 dbSkip()
		 Loop
      EndIf  
      
      If SE2->E2_SALDO == 0 
		 dbSkip()
		 Loop      
      EndIf

      If !(SE2->E2_TIPO $ "1|2") //Tipo 1 e 2 - NF
		 dbSkip()
		 Loop      
      EndIf
		    			
	  cLin := "{-1"
	  For nI := 2 To Len(aCpos)   	     
	     cLin := cLin+","+aCpos[nI]
	  Next nI   
	  cLin := cLin+"}"
	  AAdd(aTemp,&(cLin))
	  AAdd(aRegSE2,{SE2->E2_NUM,SE2->E2_PARCELA,SE2->E2_TIPO,SE2->E2_PESSOA,SE2->E2_SERIE,;
	       SE2->E2_SALDO,Val(SE2->E2_MOEDA),-1,SE2->(Recno())})             
	  //Mostrar a descricao da moeda     
	  aTemp[Len(aTemp)][_TMPMOED]  := GetMv("MV_MOEDA"+SE2->E2_MOEDA)	       
      dbSkip()
   End  
EndIf
//Caso nao tenha sido encontrado nenhum registro valido e inserido um 
//registro nulo.
If Empty(aTemp)
   AAdd(aTemp,{0,"","","",0,"","",""})
   HELP(2,"REGNOIS",STR0069,STR0070) //"Nao foram encontrados titulos a pagar"###"Verifique os parametros informados"
EndIf

@ 004,	006 SAY STR0012  SIZE 80, 07 OF 	oFolder:aDialogs[1] PIXEL          //"Moeda da Ordem Pago: "
@ 003,	068 COMBOBOX oCBX VAR cMoeda ITEMS aMoeda   ON CHANGE ;
            (nMoedaAnt := nMoedaCor,;
            nMoedaCor:=oCBX:nAt,;
            nDecs:=MsDecimais(Str(nMoedaCor,1)),;
            M1M070ChMoed(nMoedaAnt,oCBX:nAt));
            SIZE 50,50 OF oFolder:aDialogs[1] PIXEL

@ 002,  130 BUTTON STR0013  SIZE 40,15 ACTION M1M070SetTx() OF oDlg PIXEL    //"Taxas"

@ 004,	175 SAY STR0014  SIZE 80, 07 OF 	oFolder:aDialogs[1] PIXEL          //"Valor Pago"
@ 004,	205 SAY oTotalPg VAR nTotalPg PICTURE PesqPict("SE2","E2_VALOR") SIZE 80, 07 OF oFolder:aDialogs[1] PIXEL

@ 004,	250 SAY STR0015 SIZE 42, 07 OF 	oFolder:aDialogs[1] PIXEL          //"Categoria: "
@ 003,	285 MSGET cCateg   F3 "SED" VALID ExistCpo("SED") SIZE 10,07 OF oFolder:aDialogs[1] PIXEL

@ 016,	006 SAY STR0051 SIZE 290, 07 OF oFolder:aDialogs[1] PIXEL          //"Para editar o valor do titulo a ser baixado, use o duplo clique sobre o valor da coluna Saldo"   

oListTitP := TWBrowse():New(028,005,nPosX-10,140,,aCabec,aTam,oFolder:aDialogs[1],,,,,,,,,,,,.F.,,.T.,,.F.,,, )  //"Numero"###"Serie"###"Parc."###"Vencto"###"Valor"
oListTitP:SetArray(aTemp)
oListTitP:lColDrag	 := .T.
oListTitP:nFreeze	 := 1
oListTitP:bLine      := {|| M1M070Lin(oListTitP,aTemp,aCpos,"P")}
oListTitP:bLDblClick := {|| M1M070DbClick(oListTitP,aTemp)}
oListTitP:lAutoEdit	:= .T.

Return oListTitP

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M1M070Lin  ³ Autor ³  Fernando Machima       ³ Data ³15.03.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Formatacao das linhas para visualizacao no TwBrowse           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SmallERP                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M1M070Lin(oListTitP,aTemp,aCpos,cTipo)
                                            
Local nLinIni := 0
Local nI      := 0
Local cCampo  := ""
Local cAlias  := ""
Local cPict   := ""
Local aRet    := {}
                                                          
If cTipo == "P"
	AADD(aRet,If(aTemp[oListTitP:nAt][1]>0,oOk,If(aTemp[oListTitP:nAt][1]<0,oNo,oNever)))
	nLinIni := 2
Else
	nLinIni := 1
EndIf

For nI := nLinIni To Len(aCpos)
	cCampo := AllTrim(SubStr(aCpos[nI],6,10))
	cAlias := AllTrim(SubStr(aCpos[nI],1,03))
	cPict  := FieldDic(cCampo,SD_FPICTURE,cAlias)
	
	If FieldDic(cCampo,SD_FTYPE,cAlias) == "N"
		AAdd(aRet,TransForm(aTemp[oListTitP:nAt][nI],cPict))
	Else
		AAdd(aRet,aTemp[oListTitP:nAt][nI])
	EndIf
Next nI

Return aRet

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M1M070DbCli³ Autor ³  Fernando Machima       ³ Data ³15.03.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³Marcar/Desmarcar titulos e editar valores                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SmallERP                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M1M070DbClick(oListTitP,aTemp)                                   

Local aCols      := aClone(oGetDados:aCols)
Local aHeader    := aClone(oGetDados:aHeader)
Local nValor	 := 0
Local nDif       := 0 
Local nMoedaTit  := 1
Local nX
Local nPosValor  := Ascan(aHeader,{ |x| Alltrim(x[2])=="EK_VALOR"})
Local nPosMoeda  := Ascan(aHeader,{ |x| Alltrim(x[2])=="EK_MOEDA"})

If aTemp[oListTitP:nAt][1] <> 0
    lRecalc   := .F.
    nValor    := aRegSE2[oListTitP:nAT][_SALDO]
    nMoedaTit := aRegSE2[oListTitP:nAt][_MOEDA]
	If oListTitP:ColPos > 2
		M1M070EditCell(@nValor,oListTitP,"@E 99,999,999,999.99",7)
		If aRegSE2[oListTitP:nAt][_MARKED] == 1
			nDif  := Round(xMoeda(nValor,nMoedaTit,nMoedaCor,,nDecs+1,aTxMoedas[nMoedaTit][2],aTxMoedas[nMoedaCor][2]),nDecs) - ;
			Round(xMoeda(aRegSE2[oListTitP:nAt][_SALDO],nMoedaTit,nMoedaCor,,nDecs+1,aTxMoedas[nMoedaTit][2],aTxMoedas[nMoedaCor][2]),nDecs)
			nTotalPg  += nDif
		EndIf
		aRegSE2[oListTitP:nAt][_SALDO] := nValor
	Else
		//Modifica o status da linha (Marca/Desmarca)
		// -1 => Nao marcado
		// 1  => Marcado
		aTemp[oListTitP:nAt][1] := (aTemp[oListTitP:nAt][1] * -1)
		//Atualiza o array aRegSE2
		// -1 => Nao marcado
		// 1  => Marcado
		aRegSE2[oListTitP:nAt][_MARKED] := (aRegSE2[oListTitP:nAt][_MARKED] * -1)
		If aRegSE2[oListTitP:nAt][_MARKED] == 1
			nTotalPg  += Round(xMoeda(aRegSE2[oListTitP:nAt][_SALDO],nMoedaTit,nMoedaCor,,nDecs+1,aTxMoedas[nMoedaTit][2],aTxMoedas[nMoedaCor][2]),nDecs)
		Else
			nTotalPg  -= Round(xMoeda(aRegSE2[oListTitP:nAt][_SALDO],nMoedaTit,nMoedaCor,,nDecs+1,aTxMoedas[nMoedaTit][2],aTxMoedas[nMoedaCor][2]),nDecs)
		EndIf
	EndIf
	nAPagar := nTotalPg
	//Subtrair os pagamentos ja ingressados na pasta Formas de Pagamento
	If !Empty(aCols)
		For nX := 1 to Len(aCols)
			nMoeda  := Val(aCols[nX][nPosMoeda])
			If !aCols[nX][Len(aCols[nX])]
				nAPagar -= Round(xMoeda(aCols[nX][nPosValor],nMoeda,nMoedaCor,,nDecs+1,aTxMoedas[nMoeda][2],aTxMoedas[nMoedaCor][2]),nDecs)
			EndIf
		Next nX
	EndIf
	oTotalPg:Refresh()
	oAPagar:Refresh()
EndIf

Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³M1M070EditCell   ³ Autor ³ Edson Maricate ³ Data ³13.12.1999³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Cria um Get para edicao do Valor para pagamento parcial.    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function M1M070EditCell(nValor,oBrowse,cPict,nCol,cValidCpo)
Local oDlg
Local oRect
Local oGet1
Local oBtn
Local cMacro := ''
Local nRow   := oBrowse:nAt
Local oOwner := oBrowse:oWnd
Local cValid := IIf(cValidCpo==Nil,'.T.',cValidCpo)+'.And.Eval(bChange)'

bChange := { ||  nValor := &cMacro,oBrowse:aArray[nRow,nCol] := &cMacro }
oRect := tRect():New(0,0,0,0)            // obtem as coordenadas da celula (lugar onde
oBrowse:GetCellRect(nCol,,oRect)   // a janela de edicao deve ficar)
aDim  := {oRect:nTop,oRect:nLeft,oRect:nBottom,oRect:nRight}

DEFINE MSDIALOG oDlg OF oOwner  FROM 0, 0 TO 0, 0 STYLE nOR( WS_VISIBLE, WS_POPUP ) PIXEL

cMacro := "M->CELL"
&cMacro:= nValor
cPict  := cPict

@ 0,0 MSGET oGet1 VAR &(cMacro) SIZE 0,0 OF oDlg FONT oOwner:oFont PICTURE cPict PIXEL HASBUTTON VALID &cValid
oGet1:Move(-2,-2, (aDim[ 4 ] - aDim[ 2 ]) + 4, aDim[ 3 ] - aDim[ 1 ] + 4 )

@ 0,0 BUTTON oBtn PROMPT "ze" SIZE 0,0 OF oDlg
oBtn:bGotFocus := {|| oDlg:nLastKey := VK_RETURN, oDlg:End(0)}

oGet1:cReadVar  := cMacro

ACTIVATE MSDIALOG oDlg ON INIT oDlg:Move(aDim[1],aDim[2],aDim[4]-aDim[2], aDim[3]-aDim[1])

oBrowse:nAt := nRow
SetFocus(oBrowse:hWnd)
oBrowse:Refresh()

Return Nil

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M1M070VldSa³ Autor ³  Fernando Machima       ³ Data ³15.03.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³Valida se o valor digitado e menor que o saldo do titulo       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SmallERP                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M1M070VldSaldo(nValor,nLinha)

Local lRet  := .T.

If nValor > aRegSE2[nLinha][_SALDO]
   HELP(2,"",STR0016,STR0017)   //"O valor digitado e maior que o saldo do titulo"###"Redigite o valor"
   lRet  := .F.   
EndIf

Return (lRet)

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M1M070ChMoe³ Autor ³  Fernando Machima       ³ Data ³20.03.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³Atualiza os valores ao trocar de moeda                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SmallERP                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M1M070ChMoed(nMoedaAnt,nMoedaAt)

Local aCols      := aClone(oGetDados:aCols)
Local aHeader    := aClone(oGetDados:aHeader)
Local nX
Local nPosMoeda  := Ascan(aHeader,{ |x| Alltrim(x[2])=="EK_MOEDA"})
Local nPosBanco  := Ascan(aHeader,{ |x| Alltrim(x[2])=="EK_BANCO"})
Local nPosValor  := Ascan(aHeader,{ |x| Alltrim(x[2])=="EK_VALOR"})
Local nValPag    := 0
Local nTotal     := 0
Local nMoeda     := 1
Local nMoedaTit  := 1

//Recalcula os titulos selecionados para mostrar o total pago
nTotalPg := 0
For nX := 1 to len(aRegSE2)
   If aRegSE2[nX][_MARKED] == 1
      nMoedaTit  := aRegSE2[nX][_MOEDA]
      nTotalPg   += Round(xMoeda(aRegSE2[nX][_SALDO],nMoedaTit,nMoedaCor,,nDecs+1,aTxMoedas[nMoedaTit][2],aTxMoedas[nMoedaCor][2]),nDecs)
   EndIf
Next nX
oTotalPg:Refresh()

//Preenche automaticamente a moeda de pagamento na GetDados, caso nao tenha informado nenhum documento
If Len(aCols) == 1 .And. Empty(aCols[1][nPosBanco])
   oGetDados:aCols[1][nPosMoeda]   := Str(nMoeda,1)
   aCols      := aClone(oGetDados:aCols)
EndIf
//Recalcula o valor a baixar(nAPagar) considerando que o usuario jah pode ter indicado os documentos de pagamento 
For nX := 1 to Len(aCols)
   If !aCols[nX][len(aCols[nX])]   
      nMoeda  := Val(aCols[nX][nPosMoeda])      
      nValPag := aCols[nX][nPosValor]
      nTotal  += Round(xMoeda(nValPag,nMoeda,nMoedaCor,,nDecs+1,aTxMoedas[nMoeda][2],aTxMoedas[nMoedaCor][2]),nDecs)
   EndIf
Next nX
nAPagar := nTotalPg - nTotal  //Subtrai o valor dos titulos selecionados do montante dos pagamentos
cNomeMoeda := GetMV("MV_MOEDA"+Str(nMoedaCor,1))
oAPagar:Refresh()
oGetDados:Refresh()
oNomeMoeda:Refresh()

Return

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M1M070Pgto ³ Autor ³  Fernando Machima       ³ Data ³15.03.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Tela de selecao das formas de pagamento e datas da OP         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SmallERP                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M1M070Pgto(oDlg,nPosX,nOpc)

Local oFormas
Local oPagar
Local oDataVenc
Local oBaixaChq
Local aFormas := {STR0018,STR0019,STR0020,STR0021} //"1 - Dinheiro"###"2 - Transferencia"###"3 - Cheque"###"4 - Letra"
                   //Campos que nao devem aparecer na GetDados
Local aCposGet := {"EK_ORDPAGO","EK_PESSOA","EK_DESCONT","EK_JUROS","EK_VLMOED1"}
                  //Campos editaveis na GetDados
Local aAlter   := {"EK_TIPODOC","EK_SERIE","EK_NUM","EK_PARCELA","EK_TIPO","EK_VALOR","EK_BANCO",;
                   "EK_AGENCIA","EK_CONTA","EK_EMISSAO","EK_VENCTO"}

@ 003,004 To 022,200 PIXEL OF oFolder:aDialogs[2]

@ 007,008 SAY STR0022 SIZE 250,09 OF oFolder:aDialogs[2] COLOR CLR_BLUE PIXEL //"Neste momento devera escolher as formas de pagamento para as ordens de pago"

@ 008,210 CHECKBOX oBaixaChq Var lBaixaChq	PROMPT STR0027 SIZE 140,16 PIXEL Of oFolder:aDialogs[2]  //"Debitar os titulos(cheque e letra) agora ? "

If cPaisLoc == "ARG"
   @ 023,008 SAY STR0074 SIZE 80,09 OF oFolder:aDialogs[2] PIXEL  //"Retencao de Ganancias: "
   @ 023,068 SAY oRetGan VAR nRetGan SIZE 80,09 PICTURE PesqPict("SEK","EK_VALOR") OF oFolder:aDialogs[2] PIXEL 

   @ 023,130 SAY STR0075 SIZE 100,09 OF oFolder:aDialogs[2] PIXEL  //"Retencao de Ingr. Brutos: "
   @ 023,190 SAY oRetIB VAR nRetIB SIZE 80,09 PICTURE PesqPict("SEK","EK_VALOR") OF oFolder:aDialogs[2] PIXEL    
EndIf

//                              1   2   3   4    5     6     7       8     9        10        11 12 13 14 15         16            17         18                 19
oGetDados := MsGetDados():New(035,004,145,370,"SEK",nOpc,aAlter,aCposGet,  ,'M1M070TudOk()',  ,  ,  ,  ,  ,'M1M070FieldOk("N")',  ,'M1M070FieldOk("D")',oFolder:aDialogs[2])

@ 150,008 SAY STR0052 SIZE 250,09 OF oFolder:aDialogs[2] PIXEL //"Total a baixar: "
@ 150,061 SAY oAPagar VAR nAPagar PICTURE PesqPict("SEK","EK_VALOR") SIZE 100,09 OF oFolder:aDialogs[2] PIXEL
@ 150,101 SAY oNomeMoeda  VAR cNomeMoeda SIZE 180,09 OF oFolder:aDialogs[2] PIXEL

Return 

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M1M070Grava³ Autor ³  Fernando Machima       ³ Data ³15.03.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³Gravacao dos titulos baixados                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SmallERP                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M1M070Grava()

Local nX        := 1
Local nDecs1    := MsDecimais("1")
Local nNumReg   := 0
Local lMark     := .F.
Local lRet      := .T.

Private cOrdPago := ""

While nX <= Len(aRegSE2) .And. !lMark
   If aRegSE2[nX][_MARKED] == 1
      lMark  := .T.  //Existe algum titulo selecionado
   EndIf   
   nX++
End

//Pega novo numero de ordem de pago
cOrdPago := GetSx8Num("SEK","EK_ORDPAGO")
If __lSx8
	ConfirmSx8()   
Else
	RollBackSx8()
EndIf

If lRet
	If lMark
		Begin Transaction
		For nX := 1 to Len(aRegSE2)  //Grava os titulos baixados no SE5
			If aRegSE2[nX][_MARKED] == 1  //Marcado

				SE2->(DbGoTo(aRegSE2[nX][_RECNO]))

			    nNumReg++
				RecLock("SE5",.T.)
				SE5->E5_FILIAL		:= xFilial("SE5")
				SE5->E5_RECPAG    	:= "P"
				SE5->E5_HISTORI  	:= STR0032 //"BAIXA TITULO POR ORDEM DE PAGO"
				SE5->E5_DTDIGIT   	:= dDatabase
				SE5->E5_DATA      	:= dDatabase
				SE5->E5_MOVBCO   	:= "2"  //Nao movimenta banco
				SE5->E5_SERIE   	:= aRegSE2[nX][_SERIE  ]
				SE5->E5_NUM    	    := aRegSE2[nX][_NUM    ]
				SE5->E5_PARCELA   	:= aRegSE2[nX][_PARCELA]
				SE5->E5_PESSOA    	:= aRegSE2[nX][_PESSOA ]
				SE5->E5_TIPO      	:= aRegSE2[nX][_TIPO   ]
				SE5->E5_VALPAG   	:= Round(xMoeda(aRegSE2[nX][_SALDO],aRegSE2[nX][_MOEDA],1,SE5->E5_DATA,nDecs1+1,aTxMoedas[aRegSE2[nX][_MOEDA]][2]),nDecs1)
				SE5->E5_VALBCO		:= aRegSE2[nX][_SALDO]
				SE5->E5_ORDREC		:= cOrdPago
				SE5->E5_CODCAT		:= cCateg
				SE5->E5_FILORIG	:= SE2->E2_FILORIG
				SE5->E5_FLUXO		:= "1" //"Sim"
				SE5->E5_DTCRED	:= dDatabase
				MsUnlock()
				
				SE2->(DbGoTo(aRegSE2[nX][_RECNO]))
				RecLock("SE2",.F.)
				SE2->E2_SALDO  -= aRegSE2[nX][_SALDO]
				SE2->E2_ORDPAGO := cOrdPago
			    SE2->E2_STATUS  := If(SE2->E2_SALDO>0," ","1")
				MsUnlock()
				
				RecLock("SEK",.T.)
				SEk->EK_FILIAL 			:= xFilial("SEK")
				SEK->EK_ORDPAGO   	    := cOrdPago
				SEK->EK_EMISSAO   	    := dDatabase
				SEK->EK_SERIE   	    := SE2->E2_SERIE
				SEK->EK_NUM       	    := SE2->E2_NUM
				SEK->EK_PARCELA   	    := SE2->E2_PARCELA
				SEK->EK_TIPO      	    := SE2->E2_TIPO
				SEK->EK_PESSOA   	    := SE2->E2_PESSOA
				SEK->EK_VALOR     	    := aRegSE2[nX][_SALDO]
				SEK->EK_VENCTO    	    := SE2->E2_VENCTO
				SEK->EK_MOEDA     	    := SE2->E2_MOEDA
			    SEK->EK_VLMOED1   	    := Round(xMoeda(aRegSE2[nX][_SALDO],Val(SE2->E2_MOEDA),1,dDatabase,nDecs1+1,aTxMoedas[Val(SE2->E2_MOEDA)][2]),nDecs1)
				MsUnlock()
				If cPaisLoc == "ARG"
	               GravRet(aRetIB,aRegSE2[nX][_PARCELA],.F.,nNumReg)									
	            EndIf    
			EndIf
		Next nX
		If cPaisLoc == "ARG"		
	       //Gravar retencao de ganancias
	       GravRet(aRetGAN,"",.T.,0)		
	    EndIf   
		M1M070GrPago()
		lRet  := .T.
		End Transaction
	EndIf
EndIf

Return (lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³M1M070GrPaºAutor  ³Fernando Machima    º Data ³  19/03/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Fazer todo o tratamento de gravacao dos registros referente º±±
±±º          ³aos pagamentos                                              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SmallERP                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M1M070GrPago()

Local aCols      := aClone(oGetDados:aCols)
Local aHeader    := aClone(oGetDados:aHeader)
Local nI
Local nPosTpDoc  := Ascan(aHeader,{ |x| Alltrim(x[2])=="EK_TIPODOC"})
Local nPosTipo   := Ascan(aHeader,{ |x| Alltrim(x[2])=="EK_TIPO"})
Local nPosNum    := Ascan(aHeader,{ |x| Alltrim(x[2])=="EK_NUM"})
Local nPosValor  := Ascan(aHeader,{ |x| Alltrim(x[2])=="EK_VALOR"})
Local nPosMoeda  := Ascan(aHeader,{ |x| Alltrim(x[2])=="EK_MOEDA"})
Local nPosBanco  := Ascan(aHeader,{ |x| Alltrim(x[2])=="EK_BANCO"})
Local nPosAgencia:= Ascan(aHeader,{ |x| Alltrim(x[2])=="EK_AGENCIA"})
Local nPosConta  := Ascan(aHeader,{ |x| Alltrim(x[2])=="EK_CONTA"})
Local nPosEmissao:= Ascan(aHeader,{ |x| Alltrim(x[2])=="EK_EMISSAO"})
Local nPosVencto := Ascan(aHeader,{ |x| Alltrim(x[2])=="EK_VENCTO"})
Local nMoedaBco  := 1
Local nDecsBco   := MsDecimais(Str(nMoedaBco,1))
Local nDecs1     := MsDecimais("1")
Local nMoedaPg   := 1
Local cNome      := ""
Local cBanco     := ""
Local cAgencia   := ""
Local cConta     := ""

SA1->(DbSetOrder(1))
SA1->(DbSeek(xFilial("SA1")+cFornec))
cNome  := SA1->A1_NOME

For nI := 1 to Len(aCols)
	If !aCols[nI][Len(aCols[nI])]
		cBanco   := aCols[nI][nPosBanco]
		cAgencia := aCols[nI][nPosAgencia]
		cConta   := aCols[nI][nPosConta]
		SA6->(DbSetOrder(1))
		If SA6->(DbSeek(xFilial("SA6")+cBanco+cAgencia+cConta))
			nMoedaBco	:=	Max(Val(SA6->A6_MOEDA),1)
			nDecsBco    := MsDecimais(Str(nMoedaBco,1))
		EndIf
		nMoedaPg        := Val(aCols[nI][nPosMoeda])
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Gravar os debitos inmediatos (Transferencias, Dinheiro)                    ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If aCols[nI][nPosTipo] $ "1|2" .Or. aCols[nI][nPosTpDoc] == "2"
			RecLock( "SE5", .T.)
			SE5->E5_FILIAL		:= xFilial("SE5")
			SE5->E5_NUM      	:= aCols[nI][nPosNum]
			SE5->E5_VALBCO     	:= Round(xMoeda(aCols[nI][nPosValor],nMoedaPg,nMoedaBco,,nDecsBco+1,aTxMoedas[nMoedaPg][2],aTxMoedas[nMoedaBco][2]),nDecsBco)			
			SE5->E5_VALPAG     	:= Round(xMoeda(aCols[nI][nPosValor],nMoedaPg,1,,nDecs1+1,aTxMoedas[nMoedaPg][2]),nDecs1)
			SE5->E5_RECPAG    	:= "P"
			SE5->E5_HISTORI    	:= STR0035 + cOrdPago  //"ORDEM PAGO "
			SE5->E5_DTDIGIT   	:= dDatabase
			SE5->E5_DATA      	:= dDatabase
			SE5->E5_MOVBCO   	:= "1"  //Movimenta banco
			SE5->E5_ORDREC	   	:= cOrdPago
			SE5->E5_BANCO 	   	:= cBanco
			SE5->E5_AGENCIA   	:= cAgencia
			SE5->E5_CONTA     	:= cConta
			SE5->E5_PESSOA    	:= cFornec
			SE5->E5_TPMOV      	:= IIf(Substr(aCols[nI][nPosTipo],1,1)=="2","3","2")  //Tipo: 3-Transf. Banc.;2-Dinheiro
			SE5->E5_CODCAT 	    := cCateg
			SE5->E5_DTCRED		:= dDatabase
			MsUnLock()
			SmAtuSalBco(SE5->E5_BANCO,SE5->E5_AGENCIA,SE5->E5_CONTA,SE5->E5_DATA,SE5->E5_VALBCO,"-")
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Gravar os debitos mediatos (Cheques, Letras)                              ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		Else
			dbSelectArea("SE2")
			RecLock("SE2",.T.)
			SE2->E2_FILIAL		:= xFilial("SE2")
			SE2->E2_NUM			:= aCols[nI][nPosNum]
			SE2->E2_TIPO		:= aCols[nI][nPosTipo]  //Tipo: 3-Cheque;4-Letra
			SE2->E2_PESSOA		:= cFornec
			SE2->E2_NOME		:= cNome
			SE2->E2_EMISSAO		:= aCols[nI][nPosEmissao]
			SE2->E2_DTDIGIT		:= dDatabase
			SE2->E2_VENCTO		:= aCols[nI][nPosVencto]
			SE2->E2_VENCORI		:= SE2->E2_VENCTO
			SE2->E2_VENCREA		:= DataValida(SE2->E2_VENCTO,POSICIONE("SA1",1,cFornec,"A1_VENCIM"))
			SE2->E2_VALOR		:= aCols[nI][nPosValor]
			SE2->E2_MOEDA		:= Str(nMoedaPg,1)
			If lBaixaChq .And. aCols[nI][nPosVencto] == dDatabase
				SE2->E2_BANCO		:= cBanco
				SE2->E2_AGENCIA	:= cAgencia
				SE2->E2_CONTA		:= cConta
				SE2->E2_SALDO		:= 0
			Else
				SE2->E2_SALDO    := SE2->E2_VALOR
			Endif
			SE2->E2_VLCRUZ		:= Round(xMoeda(SE2->E2_VALOR,Val(SE2->E2_MOEDA),1,,nDecs1+1,aTxMoedas[Val(SE2->E2_MOEDA)][2]),nDecs1)
			SE2->E2_ORDPAGO	:= cOrdpago
			SE2->E2_CODCAT		:= cCateg
		   SE2->E2_STATUS		:= If(SE2->E2_SALDO>0," ","1")
         SE2->E2_FILORIG	:= cFilAnt
         SE2->E2_FLUXO		:= "1" //"Sim"
			MsUnlock()
			
			If lBaixaChq .And. aCols[nI][nPosVencto] == dDatabase
				RecLock( "SE5", .T.)               
				SE5->E5_FILIAL			:= xFilial("SE5")
				SE5->E5_VALBCO     	:= SE2->E2_VALOR				
				SE5->E5_VALPAG     	:= SE2->E2_VLCRUZ
				SE5->E5_RECPAG    	:= "P"
				SE5->E5_HISTORI    	:= STR0036 //"DEBITO EM CONTA CORRENTE"
				SE5->E5_DTDIGIT   	:= dDatabase
				SE5->E5_DATA      	:= dDatabase
				SE5->E5_MOVBCO   	:= "1"  //Atualiza banco
				SE5->E5_SERIE   	:= SE2->E2_SERIE
				SE5->E5_NUM      	:= SE2->E2_NUM
				SE5->E5_PARCELA   	:= SE2->E2_PARCELA
				SE5->E5_PESSOA    	:= cFornec
				SE5->E5_TIPO      	:= SE2->E2_TIPO
				SE5->E5_BANCO 	   	:= cBanco
				SE5->E5_AGENCIA   	:= cAgencia
				SE5->E5_CONTA     	:= cConta
				SE5->E5_CODCAT     	:= cCateg
				SE5->E5_TPMOV      	:= IIf(Substr(aCols[nI][nPosTipo],1,1)=="4","4","1")  //Tipo: 1-Cheque;4-Letra
				SE5->E5_ORDREC		:= cOrdPago
				SE5->E5_FIlORIG   := SE2->E2_FILORIG
				SE5->E5_DTCRED      	:= dDatabase
				MsUnLock()
				SmAtuSalBco(SE5->E5_BANCO,SE5->E5_AGENCIA,SE5->E5_CONTA,SE5->E5_DATA,SE5->E5_VALBCO,"-")
			EndIf
		EndIf
		RecLock("SEK",.T.)
		//TipoDoc: 1 - Deb. Mediato(CH/LT);2 - Deb. Inmediato(EF/TF)
		SEk->EK_FILIAL		:= xFilial("SEK")
		SEK->EK_TIPODOC	:= aCols[nI][nPosTpDoc]
		SEK->EK_NUM		:= aCols[nI][nPosNum]
		SEK->EK_PARCELA	:= ""
		SEK->EK_TIPO   	:= aCols[nI][nPosTipo]
		SEK->EK_PESSOA	:= cFornec
		SEK->EK_SERIE	:= ""
		SEK->EK_EMISSAO	:= aCols[nI][nPosEmissao]
		SEK->EK_VENCTO 	:= aCols[nI][nPosVencto]
		SEK->EK_VALOR  	:= aCols[nI][nPosValor]
		SEK->EK_MOEDA 	:= aCols[nI][nPosMoeda]
		SEK->EK_ORDPAGO	:= cOrdpago
		SEK->EK_BANCO 	:= aCols[nI][nPosBanco]
		SEK->EK_AGENCIA	:= aCols[nI][nPosAgencia]
		SEK->EK_CONTA 	:= aCols[nI][nPosConta]
		SEK->EK_VLMOED1 := Round(xMoeda(SEK->EK_VALOR,nMoedaPg,1,dDatabase,nDecs1+1,aTxMoedas[nMoedaPg][2]),nDecs1)
		MsUnlock()
	EndIf
Next nI

Return

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M1M070SetTx³ Autor ³  Fernando Machima       ³ Data ³21.03.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Permite a indicacao das taxas das moedas ativas               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SmallERP                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M1M070SetTx()

Local oDlgTx
Local nLenMoedas := Len(aTxMoedas)
Local nA         := 1
Local lConfirmo	 :=	.F.
Local lMark      := .F.
Local aTxTmp     := aClone(aTxMoedas)

While nA <= Len(aRegSE2) .And. !lMark
   If aRegSE2[nA][_MARKED] == 1
      lMark  := .T.  //Existe algum titulo selecionado
   EndIf   
   nA++
End

If !lMark
	If nLenMoedas > 1
		DEFINE MSDIALOG oDlgTx FROM 200,0 TO 362,230 TITLE STR0037 PIXEL //"Taxas das moedas"
		@ 005,005  To 062,110 OF oDlgTx PIXEL
		
		@ 012,010 SAY  aTxMoedas[2][1]  OF oDlgTx PIXEL
		@ 010,060 MSGET aTxMoedas[2][2] PICTURE aTxMoedas[2][3] SIZE 40,9 OF oDlgTx PIXEL
		If nLenMoedas > 2
			@ 024,010 SAY  aTxMoedas[3][1]  OF oDlgTx PIXEL
			@ 022,060 MSGET aTxMoedas[3][2] PICTURE aTxMoedas[3][3] SIZE 40,9 OF oDlgTx PIXEL
			If nLenMoedas > 3
				@ 036,010 SAY  aTxMoedas[4][1]  OF oDlgTx PIXEL
				@ 034,060 MSGET aTxMoedas[4][2] PICTURE aTxMoedas[4][3] SIZE 40,9 OF oDlgTx PIXEL
				If nLenMoedas > 4
					@ 048,010 SAY  aTxMoedas[5][1]  OF oDlgTx PIXEL
					@ 046,060 MSGET aTxMoedas[5][2] PICTURE aTxMoedas[5][3] SIZE 40,9 OF oDlgTx PIXEL
				Endif
			Endif
		Endif
		DEFINE  SBUTTON FROM 064,80 TYPE 1 ACTION (lConfirmo := .T.,oDlgTx:End() ) ENABLE OF oDlgTx  PIXEL
		ACTIVATE MSDIALOG oDlgTx CENTERED
		If !lConfirmo
			aTxMoedas   := aClone(aTxTmp)
		Endif
	Else
		HELP(2,"M1M070MOED",STR0038,STR0039) //"Somente a moeda 1 esta ativa no sistema"###"Para ativar outras moedas cadastrar seus respectivos nomes no parametro MV_MOEDA"
	Endif
Else  
   HELP(2,"M1M070TXMD",STR0040,; //"Nao e possivel modificar a taxa da moeda com titulos selecionados"
        STR0041) //"Desmarque os titulos abaixo para atualizar as taxas das moedas"
EndIf

Return .T.

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M1M070Canc ³ Autor ³  Fernando Machima       ³ Data ³21.03.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Executa o cancelamento da Ordem de Pago                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SmallERP                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M1M070Canc(cAlias,nReg,nOpc)

Local aArea     := GetArea()
Local aRegSE2   := {}
Local lRet      := .T.
Local cOrdPago  := SEK->EK_ORDPAGO
Local cNumTit   := ""
Local nX

If Empty(SEK->EK_TIPODOC) .Or. SEK->EK_TIPODOC == "3"
   HELP(2,"NOCANC",STR0048,; //"Nao e possivel cancelar o registro selecionado"
        STR0049) //"Escolha o registro referente a Ordem de Pago (Campo Tipo Docto preenchido com Debito Mediato/Imediato) para efetuar o cancelamento"
   lRet  := .F.        
EndIf

If lRet
	If MsgYesNo(STR0044+Trim(cOrdPago)+STR0045) //"Confirma o cancelamento da Ordem de Pago "###" ?"
	    dbSelectArea("SEK")
	    dbSetOrder(1)
	    dbSeek(xFilial("SEK")+cOrdPago)
	    While !Eof() .And. (SEK->EK_ORDPAGO == cOrdPago) .And. lRet .And. SEK->EK_FILIAL == xFilial("SEK")
		  If !Empty(SEK->EK_TIPODOC)  //Registro gerado pela OP		  	   
	         dbSelectArea("SE2")
		     dbSetOrder(1)                                                                    
		     If DbSeek(xFilial("SE2")+SEK->EK_NUM+SEK->EK_PARCELA+SEK->EK_TIPO+SEK->EK_PESSOA+SEK->EK_SERIE)		        		     
			    If SE2->E2_SALDO < SE2->E2_VALOR .Or. SE2->E2_SALDO == 0 //Verifica se o docto de pagamento jah sofreu alguma baixa
			       cNumTit   := SE2->E2_NUM
			       HELP(2,"M1M070BAIX",STR0046,STR0047+cNumTit+STR0068) //"Nao e possivel realizar o cancelamento da Ordem de Pago."###"O titulo a pagar "+cNumTit+" gerado pelo Ordem de Pago ja foi baixado parcial/totalmente."
				   lRet  := .F.
			    Else
			       Aadd(aRegSE2,RecNo())				   
				EndIf   
			 EndIf   
	      EndIf
	      dbSelectArea("SEK")	      
	      DbSkip()
	    EndDo	
		If lRet
	        dbSelectArea("SE2")		   
	        //Exclue os registros referentes aos cheques/letras gerados pela OP
		    For nX := 1 to Len(aRegSE2)
		       DbGoto(aRegSE2[nX])   
		       RecLock("SE2",.F.)
			   DbDelete()
			   MsUnlock()		       
		    Next nX
			DbSelectArea("SE5")
			DbSetOrder(5)  //E5_ORDREC
			If (DbSeek(xFilial("SE5")+cOrdPago))
				While !Eof() .And. SE5->E5_ORDREC == cOrdPago .And. SE5->E5_FILIAL == xFilial("SE5")
					If SE5->E5_RECPAG == "R"
						DbSkip()
						Loop
					EndIf
					//Caso movimente saldo banc., deve atualizar o saldo e deletar o registro
					If SE5->E5_MOVBCO != "2"
						SmAtuSalBco(SE5->E5_BANCO,SE5->E5_AGENCIA,SE5->E5_CONTA,SE5->E5_DATA,SE5->E5_VALBCO,"+", SE5->E5_DTCRED)
					EndIf	
					RecLock("SE5",.F.)
					DbDelete()
					MsUnlock()
					DbSkip()
				EndDo
			EndIf
			dbSelectArea("SEK")
			dbSetOrder(1)
			dbSeek(xFilial("SEK")+cOrdPago)
			While !Eof() .and. (SEK->EK_ORDPAGO == cOrdPago) .And. SEk->EK_FILIAL == xFilial("SEK")
			   dbSelectArea("SE2")
			   dbSetOrder(1)
			   If DbSeek(xFilial("SE2")+SEK->EK_NUM+SEK->EK_PARCELA+SEK->EK_TIPO+SEK->EK_PESSOA+SEK->EK_SERIE)
				  Reclock("SE2",.F.)
				  SE2->E2_SALDO += SEK->EK_VALOR
				  SE2->E2_ORDPAGO := Space((FieldDic("EK_ORDPAGO",SD_FSIZE,"SEK")))
		        SE2->E2_STATUS  := If(SE2->E2_SALDO>0," ","1")
				  MsUnlock()
			   EndIf
			   dbSelectArea("SEK")
			   RecLock("SEK",.F.)
			   DbDelete()
			   MsUnlock()
			   dbSkip()
			EndDo
			//Exclue registros da retencao
			If cPaisLoc == "ARG"
			   dbSelectArea("SFE")
			   dbSetOrder(2)
			   dbSeek(xFilial("SFE")+cOrdPago)
			   While !Eof() .and. (SFE->FE_ORDPAGO == cOrdPago) .And. SEF->EF_FILIAL == xFilial("SEF")
	              RecLock("SFE",.F.)
	              DbDelete()
                  MsUnLock()			
			      DbSkip()
			   EndDo	
			EndIf
		EndIf
	EndIf
EndIf

RestArea(aArea)

Return

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M1M070Field³ Autor ³  Fernando Machima       ³ Data ³08.04.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Executa na exclusao da linha e validacao por campo na GetDados³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SmallERP                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M1M070FieldOk(cTipo)
Local aCols      := aClone(oGetDados:aCols)
Local aHeader    := aClone(oGetDados:aHeader)
Local cVar	     :=	AllTrim(ReadVar())
Local cAgencia   := CriaVar("SA6","A6_AGENCIA")
Local cConta     := CriaVar("SA6","A6_CONTA")
Local cMoeda     := CriaVar("SA6","A6_MOEDA")
Local lRet       := .T.
Local nPosValor  := Ascan(aHeader,{ |x| Alltrim(x[2])=="EK_VALOR"})
Local nPosMoeda  := Ascan(aHeader,{ |x| Alltrim(x[2])=="EK_MOEDA"})
Local nPosTpDoc  := Ascan(aHeader,{ |x| Alltrim(x[2])=="EK_TIPODOC"})
Local nPosBanco  := Ascan(aHeader,{ |x| Alltrim(x[2])=="EK_BANCO"})
Local nPosAgencia:= Ascan(aHeader,{ |x| Alltrim(x[2])=="EK_AGENCIA"})
Local nPosConta  := Ascan(aHeader,{ |x| Alltrim(x[2])=="EK_CONTA"})
Local nI
Local nTotal     := 0
Local nMoeda     := 1
Local nLin       := oGetDados:nAt
Local nValPag    := 0

//cTipo = "N" -> inclusao/alteracao da linha
//cTipo = "D" -> exclusao da linha
If IIf(cTipo == "N",(cVar == "M->EK_VALOR" .Or. cVar == "M->EK_MOEDA" .Or. cVar == "M->EK_BANCO"),.T.)
   If cVar	==	"M->EK_BANCO" 
      If CarregaSA6(M->EK_BANCO,@cAgencia,@cConta,@cMoeda)
         oGetDados:aCols[nLin][nPosAgencia] :=	cAgencia   
         oGetDados:aCols[nLin][nPosConta]   :=	cConta      
         oGetDados:aCols[nLin][nPosMoeda]	 :=	cMoeda
         aCols := aClone(oGetDados:aCols)
      EndIf   
   EndIf
   //Soma o montante dos pagamentos
   For nI := 1 to Len(aCols)
      If !aCols[nI][len(aCols[nI])]   
         nMoeda  := Val(aCols[nI][nPosMoeda])      
         If nLin == nI .And. cVar == "M->EK_VALOR"
            nValPag  := M->EK_VALOR
         Else
            nValPag  := aCols[nI][nPosValor]
         EndIf
         nTotal += Round(xMoeda(nValPag,nMoeda,nMoedaCor,,nDecs+1,aTxMoedas[nMoeda][2],aTxMoedas[nMoedaCor][2]),nDecs)
      EndIf   
   Next nI    
   nAPagar := Round(nTotalPg - (nRetGan+nRetIB) - nTotal,nDecs)  //Subtrai o valor dos titulos selecionados do montante dos pagamentos
   If cTipo != "D"
      If nAPagar < 0
         HELP(2,"VLRNEG",STR0053,STR0054) //"Valor invalido! A soma dos pagamentos ultrapassa o montante dos titulos selecionados."###"Redigite o valor do documento"
         lRet  := .F.
      EndIf   
   EndIf
EndIf
oAPagar:Refresh()      

If cVar	==	"M->EK_TIPO" .And. lRet
            //1 - Deb. Mediato                            //3-Cheque;4-Letra
   If aCols[nLin][nPosTpDoc] == "1"	 .And. !(Trim(M->EK_TIPO) $ "3|4")
      HELP(2,"TPDOC",STR0055,STR0056)       //"Tipo de documento invalido!"###"Para debito mediato deve ser selecionado Cheque ou Letra"
      lRet  := .F.
   EndIf 
            //2 - Deb. Imediato                       //1-Dinheiro;2-Transf. Banc.
   If aCols[nLin][nPosTpDoc] == "2"	 .And. !(Trim(M->EK_TIPO) $ "1|2")
      HELP(2,"TPDOC",STR0055,STR0057)       //"Tipo de documento invalido!"###"Para debito imediato deve ser selecionado Dinheiro ou Transferencia Bancaria"
      lRet  := .F.
   EndIf       
EndIf   

If cVar	==	"M->EK_TIPODOC" .And. lRet
   If &(cVar) == "3" 
      HELP(2,"TPDOC",STR0055,STR0073)       //"Tipo de documento invalido!"###"Nao e permitido selecionar a retencao para efetuar o pagamento. Selecione apenas Debito Mediato/Imediato"
      lRet  := .F.       
   EndIf
EndIf

Return (lRet)

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M1M070TudOk³ Autor ³  Fernando Machima       ³ Data ³08.04.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Executa a validacao na GetDados                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SmallERP                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M1M070TudOk()
Local aCols      := aClone(oGetDados:aCols)
Local aHeader    := aClone(oGetDados:aHeader)
Local lRet       := .F.
Local lMark      := .F.
Local lBcoVazio  := .F.  
Local lDifValor  := .F.
Local lVlrZero   := .F.
Local lDocsVazio := .F.
Local lAtuaPgtos := .F.
Local lObrig     := .F.
Local nX         := 1
Local nPosBanco  := Ascan(aHeader,{ |x| Alltrim(x[2])=="EK_BANCO"})
Local nPosAgencia:= Ascan(aHeader,{ |x| Alltrim(x[2])=="EK_AGENCIA"})
Local nPosConta  := Ascan(aHeader,{ |x| Alltrim(x[2])=="EK_CONTA"})
Local nPosNum    := Ascan(aHeader,{ |x| Alltrim(x[2])=="EK_NUM"})
Local nPosValor  := Ascan(aHeader,{ |x| Alltrim(x[2])=="EK_VALOR"})
Local nPosTpDoc  := Ascan(aHeader,{ |x| Alltrim(x[2])=="EK_TIPODOC"})
Local nPosTipo   := Ascan(aHeader,{ |x| Alltrim(x[2])=="EK_TIPO"})
Local cNumPag    := ""

//Verifica se existe algum titulo selecionado
While nX <= Len(aRegSE2) .And. !lMark
   If aRegSE2[nX][_MARKED] == 1
      lMark  := .T.  
      lRet   := .T.
   EndIf   
   nX++
End
           
If lRet    
   If Empty(aCols)
      lDocsVazio  := .T.
      lRet        := .F.
   EndIf  	

   If lRet .And. IIf(cPaisLoc == "ARG",!lRecalc,.F.)
      lAtuaPgtos := .T.  //Indica que algum titulo foi marcado/desmarcado ou foi alterado algum valor
      lRet       := .F.  //dos titulos e nao foi realizada a atualizacao dos pagamentos na pasta Formas de Pgtos
   EndIf   
EndIf

If lRet    
	nX := 1	
	While nX <= Len(aCols) .And. !lBcoVazio .And. !lVlrZero
	   If !aCols[nX][Len(aCols[nX])]
	      //Verifica se tipo e numero de todos os documentos foram digitados	   
		  If Empty(aCols[nX][nPosTpDoc]) .Or. Empty(aCols[nX][nPosNum]) .Or. Empty(aCols[nX][nPosTipo])
			 lObrig     := .T.
			 lRet       := .F.
		  EndIf
	   
	      //Verifica se o banco/agencia/conta de todos os documentos foram digitados
		  If Empty(aCols[nX][nPosBanco]) .Or. Empty(aCols[nX][nPosAgencia]) .Or. Empty(aCols[nX][nPosConta])
			 lBcoVazio  := .T.
			 lRet       := .F.
			 cNumPag    := aCols[nX][nPosNum]
		  EndIf
		  //Verifica se ha um documento com valor 0
		  If aCols[nX][nPosValor] == 0
		     lVlrZero   := .T.
		     lRet       := .F.
			 cNumPag    := aCols[nX][nPosNum]		     
		  EndIf
	   EndIf	
	   nX++
	End
	//Verifica diferencas entre o valor dos titulos selecionados e a soma dos documentos de pagamento   
    If Round(nAPagar,nDecs) != 0
      lDifValor := .T. 
      lRet      := .F.
    EndIf	
EndIf

If !lRet 
   If !lMark
       HELP(2,"NOSELECT",STR0033,STR0034)   //"Nenhum titulo a pagar foi selecionado"###"Selecione os titulos com duplo clique para efetuar a baixa"
       oFolder:nOption := 1                 
   ElseIf lObrig
       HELP(2,"OBRIG",STR0078,STR0079) //"Dados obrigatorios como Tipo(Med/Imed), Numero e Forma de Pagamento(Dinheiro,Transferencia,Cheque ou Letra) do documento nao foram digitados"###"Favor indicar estes dados para todos os documentos de pagamento"
       oFolder:nOption := 2                        
   ElseIf lDocsVazio
       HELP(2,"NOPAGTOS",STR0058,STR0059)  //"Nao foi digitado nenhum pagamento para baixar a Ordem de Pago"###"Digite os documentos na pasta Formas de Pagamento"
       oFolder:nOption := 2                 
   ElseIf lAtuaPgtos
       HELP(2,"RECALC",STR0076,STR0077)        //"Foram feitas alteracoes nos titulos"###"Favor atualizar os dados dos pagamentos na pasta Formas de Pagamento"
       oFolder:nOption := 2          
   ElseIf lBcoVazio
       HELP(2,"BCOVAZ",STR0060+cNumPag,STR0061)       //"Falta selecionar o banco para o documento de pagamento Numero: "###"Indique o banco/agencia/conta para o pagamento"
       oFolder:nOption := 2                 
   ElseIf lVlrZero
       HELP(2,"VLRZERO",STR0062+cNumPag+STR0063,STR0064)   //"O documento "###" nao tem valor"###"Digite o valor do documento"
       oFolder:nOption := 2                 
   ElseIf lDifValor
       HELP(2,"DIFVALOR",STR0065+Trim(Transform(Abs(nAPagar),PesqPict("SEK","EK_VALOR")))+STR0066,STR0067)              //"Ha um diferenca de "###" entre a soma dos titulos baixados com o montante dos documentos de pagamento"###"Verifique os valores dos titulos selecionados e dos pagamentos"
       oFolder:nOption := 2                        
   EndIf   
EndIf             

Return (lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CalcRetGN ºAutor  ³Fernando Machima    ºFecha ³  04/15/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Calcular e gerar retencoes sobre Ganancias                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SmallERP                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function CalcRetGN(aConGan)
Local nCount
Local cConcepto
Local nRetencMes
Local nAliq
Local nDeduc
Local nImposto
Local nImpAtual
Local nBaseAtual
Local nRetMinima
Local aSFEGn   := {}
Local aArea		:=	GetArea()

Aadd(aSFEGn,{"",0,0,0,0,0,"",0})
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Obter Impostos somente qdo a Empresa Usuario for Agente de Retençäo ³
//³ o el concepto sea =="07" donde siempre se debe retener,             ³
//³ y el total dos titulos for maior que 0.00                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SA1->( dbSetOrder(1) )
SA1->( dbSeek(xFilial("SA1")+cFornec) )
If SA1->A1_AGREGAN   == "00"
	Return aSFEGN
Endif

For nCount:=1  to Len(aConGan)

	nBasRetMes := 0.00
	nRetencMes := 0.00
	cConcepto  := aConGan[nCount][1]

	If !Empty(cConcepto).And.((Substr(cAgente,1,1) == "1") .Or. cConcepto=="07");
		.And. aConGan[nCount][2] > 0.00 ;
		.And. Val(cConcepto) <> 0

		If ( cConcepto#"07" .AND. (Substr(cAgente,1,1) # "1") )
			Return
		EndIf

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Varrer arquivo de Retencoes para obter acumulados do mes   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

		dbSelectArea("SFE")
		dbSetOrder(3)
		dbSeek(xFilial("SFE")+cFornec)

		If Found()
			While !Eof() .And. FE_PESSOA == cFornec .And. SFE->FE_FILIAL == xFilial("SFE")

				If Month(FE_EMISSAO) != Month(dDataBase) .Or.;
					FE_TIPO != "1" .Or. FE_CONCEPT != cConcepto
					dbSkip()
					Loop
				EndIf

				nBasRetMes := nBasRetMes + FE_VALBASE
				nRetencMes := nRetencMes + FE_RETENC
				dbSkip()
			Enddo
		EndIf

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Obter Base Atual para c lculo da Ganƒncia.                 ³
		//³ Base Atual := ( Base Acumulada do mes + Total das NFs -    ³
		//³                 Minimo disponivel mensal )                 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		nAliq      := 0.00
		nDeduc     := 0.00
		nImposto   := 0.00
		nImpAtual  := 0.00

		nBaseAtual := ( nBasRetMes + aConGan[nCount][2])

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Buscar el Valor de Retencion Minima.                             ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		dbSelectArea("SFG")
		dbSetOrder(1)
		dbSeek(xFilial("SFG")+"GAN"+"12")

		If Found()
			nRetMinima	:=	FG_IMPORTE
		Else
			nRetMinima	:=	0
		Endif

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verificar que ACTIVIDAD desempe¤a el proveedor para la retencion ³
		//³ de IG.                                                           ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If cConcepto != "07"
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Posicionar no Item "06" da Tabela de Ganancias para Obter     ³
			//³ os percentuais. (Item "06" Conceito):                         ³
			//³ Venta de Bienes de Cambio, Bienes Muebles; Locaciones de Obra ³
			//³ Y/O Servicios; Transferencia Definitiva de Llaves, Marcas,    ³
			//³ Patentes de Invencion, Regalias, Concesion y Similares.       ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			dbSelectArea("SFG")
			dbSetOrder(1)
			dbSeek(xFilial("SFG")+"GAN"+cConcepto)

			If ( nBaseAtual > FG_IMPORTE )
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Calcular Ganƒncia baseando na Tabela de Ganƒncias.         ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Calculo da Ganƒncia:                                                  ³
				//³ Imposto := ( Retencao+Base de Calculo) * (Alquota Inscrito/100)       ³
				//³ Imposto := Imposto Atual - Impostos ja retidos no mˆs.                ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If !Empty(SA1->A1_CGC)  //A2_INSCGAN = "1"
					nAliq    := FG_ALQINSC
					nDeduc   := FG_IMPORTE
					nImposto := ((FG_RETENC) + ((nBaseAtual - nDeduc ) * (nAliq/100))) * (SA1->A1_PORGAN/100)
					nImpAtual:= nImposto-nRetencMes
				Else
					nAliq    := FG_ALQNOIN
					nDeduc   := FG_IMPORTE
					nImposto := ((FG_RETENC) + (nBaseAtual - nDeduc ) * (nAliq/100))* (SA1->A1_PORGAN/100)
					nImpAtual:= nImposto -  nRetencMes
				EndIf
			EndIf
		ElseIf cConcepto == "07"

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Posicionar no Item "07" da Tabela de Ganancias para Obter     ³
			//³ os percentuais. (Item "07" Conceito):                         ³
			//³ Ejercicio de Profesiones Liberales u Oficios; Sindico; Manda- ³
			//³ tario; Director de Sociedades Anonimas; Corredor; Viajante de ³
			//³ Comercio y Despachante de Aduana.                             ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			dbSelectArea("SFG")
			dbSetOrder(1)
			dbSeek(xFilial("SFG")+"GAN"+"07")

			If Empty(SA1->A1_CGC)  //A2_INSCGAN = "2"
				nImposto := ((FG_RETENC) + ((nBaseAtual - FG_IMPORTE ) * (FG_ALQNOIN/100))) * (SA1->A1_PORGAN/100)
				nImpAtual:= nImposto-nRetencMes
				nAliq    := FG_ALQNOIN
				nDeduc   := FG_IMPORTE
			Else
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Adotar a Escala Aplicable.                                 ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				dbSeek(xFilial("SFG")+"GAN"+"A1")
				While !Eof() .ANd. SFG->FG_FILIAL == xFilial("SFG")
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Calculo da Ganƒncia:                                                  ³
					//³ Imposto := Retencao+(Base de Calculo-Faixa Tabela) * (Percentual/100) ³
					//³ Imposto := Imposto Atual - Impostos ja retidos no mˆs.                ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If (nBaseAtual - FG_IMPORTE) < FG_FXATE
						nImposto := (FG_RETENC + (nBaseAtual- FG_IMPORTE - FG_FXDE)* (FG_PERC/100))* (SA1->A1_PORGAN/100)
						nImpAtual := nImposto - nRetencMes
						nAliq :=FG_PERC
						nDeduc:=FG_IMPORTE
						Exit
					EndIf
					dbSkip()
				End
			EndIf
		EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Generar las Retenci¢n de Ganƒncias                             ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aSFEGn[Len(aSFEGn)][1] := ""
		aSFEGn[Len(aSFEGn)][2] := aConGan[nCount][2]                               // FE_VALBASE
		aSFEGn[Len(aSFEGn)][3] := nAliq                                            // FE_ALIQ
		aSFEGn[Len(aSFEGn)][4] := Iif(nImpAtual > nRetMinima , nImpAtual , 0 )    // FE_VALIMP
		aSFEGn[Len(aSFEGn)][5] := Iif(nImpAtual > nRetMinima , nImpAtual , 0 )    // FE_RETENC
		aSFEGn[Len(aSFEGn)][6] := nDeduc                                           // FE_DEDUC
		aSFEGn[Len(aSFEGn)][7] := cConcepto                                        // FE_CONCEPT
		aSFEGn[Len(aSFEGn)][8] := SA1->A1_PORGAN                                   // FE_PORCRET
	EndIf
Next
RestArea(aArea)

Return aSFEGN

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ActRet    ºAutor  ³Fernando Machima    º Data ³  15/04/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Acumula os valores base de calculo de retencao por Conceito.º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SmallERP                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ActRet(aConGan,nSaldo)
Local nRateio
Local nRatValImp
Local nValMerc
Local nPosGan,cConc
Local nX,nMoeda   := 1
Local nMoedaTit  := Val(SE2->E2_MOEDA)
Local nDecs1    := MsDecimais("1")

//+----------------------------------------------------------------+
//° Obter o Valor do Imposto e Base baseando se no rateio do valor °
//° do titulo pelo total da Nota Fiscal.                           °
//+----------------------------------------------------------------+
dbSelectArea("SF1")
dbSetOrder(1)
dbSeek(xFilial("SF1")+SE2->E2_NUM+SE2->E2_SERIE+SE2->E2_PESSOA+"1")
	
If SE2->E2_NUM+SE2->E2_SERIE+SE2->E2_PESSOA == ;
   F1_DOC+F1_SERIE+F1_PESSOA
		
   nMoeda      := Max(Val(SF1->F1_MOEDA),1)
		
   If cPaisLoc<>"ARG"
      nRateio := 1
   Else
	  nRateio     := SF1->F1_VALMERC/SF1->F1_VALBRUT
   Endif
		
   nRatValImp	:= (xMoeda(nSaldo,nMoedaTit,1,SE2->E2_EMISSAO) / xMoeda(SF1->F1_VALBRUT,nMoeda,1,SF1->F1_EMISSAO))
   nValMerc 	:= Round((xMoeda(nSaldo,nMoedaTit,1,SE2->E2_EMISSAO,nDecs1+1,aTxMoedas[nMoedaTit][2])*nRateio),nDecs1)
		
   SD1->(DbSetOrder(1))
   SD1->(DbSeek(xFilial("SD1")+SF1->F1_DOC+SF1->F1_SERIE+SF1->F1_PESSOA+"1"))
   If SD1->(Found())
      Do while SF1->F1_DOC == SD1->D1_DOC .And. SF1->F1_SERIE == SD1->D1_SERIE; 
			   .And. SF1->F1_PESSOA == SD1->D1_PESSOA .And. !SD1->(EOF()) .And. SD1->D1_FILIAL == xFilial("SD1")
				
		If SD1->D1_TIPO != "1"
		   SD1->(DbSkip())
		   Loop
		Endif
				
		SB1->(DbSetOrder(1))
		SB1->(DbSeek(xFilial("SB1")+SD1->D1_CODPROD))
		If SB1->(Found())
		   nPosGan := ASCAN(aConGan,{|x| x[1]==SB1->B1_CONCGAN})
		   If nPosGan<>0
		      aConGan[nPosGan][2]:=aConGan[nPosGan][2]+Round((xMoeda(SD1->D1_TOTAL,nMoeda,1,SD1->D1_EMISSAO,nDecs1+1,aTxMoedas[nMoeda][2])*nRatValImp),nDecs1)
		   Else
		      Aadd(aConGan,{SB1->B1_CONCGAN,Round(xMoeda(SD1->D1_TOTAL,nMoeda,1,SD1->D1_EMISSAO,nDecs1+1,aTxMoedas[nMoeda][2])*nRatValImp,nDecs1)})
		   Endif
		Else
		   nPosGan := ASCAN(aConGan,{|x| x[1]==SA1->A1_AGREGAN})
		   If nPosGan>0
		      aConGan[nPosGan][2]:=aConGan[nPosGan][2]+Round(xMoeda(SD1->D1_TOTAL,nMoeda,1,SD1->D1_EMISSAO,nDecs1+1,aTxMoedas[nMoeda][2])*nRatValImp,nDecs1)
		   Else
		      Aadd(aConGan,{SA1->A1_AGREGAN,nValMerc})
		   Endif
		Endif
		SD1->(DbSkip())
      Enddo
   Else
      nPosGan:=ASCAN(aConGan,{|x| X[1]==SA1->A1_AGREGAN})
	  If nPosGan<>0
		 aConGan[nPosGan][2]:=aConGan[nPosGan][2]+nValMerc
	  Else
	     Aadd(aConGan,{SA1->A1_AGREGAN,nValMerc})
	  Endif
   Endif
Else
   nValMerc	 := Round(xMoeda(nSaldo,nMoedaTit,1,dDataBase,nDecs1+1,aTxMoedas[nMoedaTit][2]),nDecs1)
   nPosGan   := ASCAN(aConGan,{|x|  x[1] == SA1->A1_AGREGAN })
   If nPosGan<>0
      aConGan[nPosGan][2]:=aConGan[nPosGan][2]+nValMerc
   Else
      Aadd(aConGan,{SA1->A1_AGREGAN,nValMerc})
   Endif
EndIf

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFun‡„o    ³GravRet   º Autor ³ Fernando Machima   º Data ³  17/04/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescri‡„o ³ Gravacao das retencoes de impostos(Argentina)              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SmallERP                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function GravRet(aRets,cParcela,lGan,nNumReg)
Local nX	
Local cNroCert  := ""

If !lGan
	If aRets[nNumReg][5] > 0
		cNroCert	:=	GetCert("IB")
		RecLock("SFE",.T.)
		FE_FILIAL	:= xFilial("SFE")
		FE_NROCERT	:=	cNroCert
		FE_EMISSAO  :=	dDataBase
		FE_PESSOA   :=	cFornec
		FE_TIPO     :=	"2"  //1-Ganancias;2-Ingr. Brutos
		FE_ORDPAGO  :=	cOrdPago
		FE_PARCELA	:=	cParcela
		FE_NFISCAL 	:=	aRets[nNumReg][1]
		FE_SERIE	:=	aRets[nNumReg][2]
		FE_VALBASE	:=	aRets[nNumReg][3]
		FE_ALIQ   	:=	aRets[nNumReg][4]
		FE_VALIMP	:=	aRets[nNumReg][5]
		FE_RETENC	:=	aRets[nNumReg][5]
		MsUnLock()
		
		RecLock("SEK",.T.)
		SEK->EK_FILIAL  := xFilial("SEK")
		SEK->EK_TIPODOC := "3"   //Retencion Generada
		SEK->EK_NUM     := cNroCert
		SEK->EK_TIPO    := "6"   //Ingressos Brutos
		SEK->EK_EMISSAO	:= dDataBase
		SEK->EK_VLMOED1 := aRets[nNumReg][5]
		SEK->EK_VALOR   := aRets[nNumReg][5]
		SEK->EK_VENCTO  := dDataBase
		SEK->EK_PESSOA  := cFornec
		SEK->EK_MOEDA	:= "1"
		SEK->EK_ORDPAGO := cOrdPago
		MsUnlock()
	EndIf
Else
	For nX	:=	1	To	Len(aRetGAN)
		If aRetGAN[nX][5] > 0
			cNroCert	:=	GetCert("GAN")
			RecLock("SFE",.T.)
			FE_FILIAL 	:= xFilial("SFE")
			FE_NROCERT	:=	cNroCert
			FE_EMISSAO  :=	dDataBase
			FE_PESSOA   :=	cFornec
			FE_TIPO     :=	"1"            //1-Ganancias;2-Ingr. Brutos
			FE_ORDPAGO  :=	cOrdPago
			FE_VALBASE	:=	aRetGAN[nX][2]
			FE_ALIQ   	:=	aRetGAN[nX][3]
			FE_VALIMP	:=	aRetGAN[nX][4]
			FE_RETENC	:=	aRetGAN[nX][5]
			FE_DEDUC  	:=	aRetGAN[nX][6]
			FE_CONCEPT	:=	aRetGAN[nX][7]
			FE_PORCRET	:=	aRetGAN[nX][8]
			MsUnLock()
			
			RecLock("SEK",.T.)
			SEK->EK_FILIAL	 := xFilial("SEK")
			SEK->EK_TIPODOC := "3"   //Retencion Generada
			SEK->EK_NUM     := cNroCert
			SEK->EK_TIPO    := "5"   //Ganancias
			SEK->EK_EMISSAO	:= dDataBase
			SEK->EK_VLMOED1 := aRetGAN[nX][5]
			SEK->EK_VALOR   := aRetGAN[nX][5]
			SEK->EK_VENCTO  := dDataBase
			SEK->EK_PESSOA  := cFornec
			SEK->EK_MOEDA	:= "1"
			SEK->EK_ORDPAGO := cOrdPago
			MsUnlock()
		EndIf
	Next nX
Endif

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFun‡„o    ³GetCert   º Autor ³ Fernando Machima   º Data ³  23/04/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescri‡„o ³ Busca o numero do certificado de retencao                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SmallERP                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function GetCert(cImposto)
Local cNroCert	:=	""              
Local cNextCert	:=	""              
Local cRetOrdP 	:= GetMV("MV_RETOP")
Local cConteudo := ""

If cImposto == "GAN"
   cNroCert := Substr(cRetOrdP,5,6)
Else
   cNroCert := Substr(cRetOrdP,16,6)
End
cNextCert := StrZero(Val(cNroCert)+1,6)

dbSelectArea("SX6")
If GetMV("MV_RETOP",.T.)
    If cImposto == "GAN"
       cConteudo := Substr(cRetOrdP,1,4)+cNextCert+Substr(cRetOrdP,11,11)
    Else
       cConteudo := Substr(cRetOrdP,1,15)+cNextCert
    EndIf
	Reclock("SX6",.F.)	
	SX6->X6_CONTEUD	:= cConteudo
	SX6->X6_CONTSPA	:= cConteudo
	SX6->X6_CONTENG	:= cConteudo
	MsUnLock()
EndIf

Return cNroCert

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFun‡„o    ³CalcRetIB º Autor ³ Fernando Machima   º Data ³  08/05/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescri‡„o ³ Calcular e gerar retencoes sobre Ingressos Brutos          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SmallERP                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function CalcRetIB(nSaldo)

Local nRatValImp,nRateio,nValMerc,cZona,nJ,nPosIb
Local nPosRet
Local aZonaIb  := {}
Local nMoeda   := 1
Local nMoedaTit:= 1
Local aSFEIB   := Array(10)
Local cEstadoEntr := CompanyInfo("M0_LE_EST")
Local cSiglaEstEnt:= "BA"
Local nDecs1    := MsDecimais("1")

//Busca a sigla correspondente do estado de entrega do cliente Siga
SA8->(dbSeek(xFilial("SA8"))) 
While SA8->(!EOF()) .And. SA8->A8_FILIAL == xFilial("SA8")
   If Trim(SA8->A8_DESCRI) == Trim(Upper(cEstadoEntr))
      cSiglaEstEnt := SA8->A8_SIGLA
	  Exit
   EndIf	
   SA8->(dbSkip())
End

aSFEIB := {"","",0,0,0,0,0,"","",""}
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Obter Impostos somente qdo a Empresa Usuario for Agente de Reten‡„o.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Subs(cAgente,3,1) == "1"
	SA1->( dbSetOrder(1) )
	SA1->( dbSeek(xFilial("SA1")+SE2->E2_PESSOA) )
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Generar las Retenci¢n de Ingresos Brutos                       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If SA1->A1_RETIB == "1"

		dbSelectArea("SF1")
		dbSetOrder(1)
		dbSeek(xFilial("SF1")+SE2->E2_NUM+SE2->E2_SERIE+SE2->E2_PESSOA)
		If Found()                                  
			nMoeda      := Max(nMoeda,Val(SF1->F1_MOEDA))
		    nMoedaTit   := Max(Val(SE2->E2_MOEDA),1)
		    nRateio     := SF1->F1_VALMERC / SF1->F1_VALBRUT
			nRatValImp  := ( xMoeda(nSaldo,nMoedaTit,1,SE2->E2_EMISSAO) / xMoeda(SF1->F1_VALBRUT,nMoeda,1,SF1->F1_EMISSAO))
			nValMerc    := Round(xMoeda(nSaldo,nMoedaTit,1,SE2->E2_EMISSAO,nDecs1+1,aTxMoedas[nMoedaTit][2])*nRateio,nDecs1)

			SD1->(DbSetOrder(1))
			SD1->(DbSeek(xFilial("SD1")+SF1->F1_DOC+SF1->F1_SERIE+SF1->F1_PESSOA))
			If SD1->(Found())
				Do while SF1->F1_DOC == SD1->D1_DOC .And. SF1->F1_SERIE==SD1->D1_SERIE;
					.And. SF1->F1_PESSOA==SD1->D1_PESSOA .And. SD1->D1_FILIAL == xFilial("SD1")

		            If SD1->D1_TIPO != "1"
		               SD1->(DbSkip())
		               Loop
		            Endif					
					nPosIb   := Ascan(aZonaIb,{|X| X[1]==cSiglaEstEnt})					
					If nPosIb   == 0
						AAdd(aZonaIb,{cSiglaEstEnt,SD1->D1_TOTAL * nRatValImp})
					Else
						aZonaIb[nPosIb][2]  := aZonaIb[nPosIb][2] + SD1->D1_TOTAL * nRatValImp
					Endif
					SD1->(DbSkip())
				Enddo
			Else
				nPosIb   := Ascan(aZonaIb,{|X| X[1]==cSiglaEstEnt})
				AAdd(aZonaIb,{cSiglaEstEnt,nValMerc})
			Endif
		Else
			nPosIb   := Ascan(aZonaIb,{|X| X[1]==cSiglaEstEnt})
			AAdd(aZonaIb,{cSiglaEstEnt,nSaldo/1.21})
		Endif

		For nJ   := 1  To Len(aZonaIb)

			//Converter a base para moeda 1

			aZonaIb[nJ][2] := Round(xMoeda(aZonaIb[nJ][2],nMoeda,1,nDecs1+1,aTxMoedas[nMoeda][2]),nDecs1)

			SFG->(DbSetOrder(5))
			SFG->(DbSeek(xFilial("SFG")+"IBR"))
			cZona := ""
			While !SFG->(EOF()) .And. SFG->FG_IMPOSTO == "IBR" .And. SFG->FG_FILIAL == xFilial("SFG")
				If SFG->FG_ZONFIS == aZonaIb[nJ][1]
					cZona := aZonaIb[nJ][1]
					Exit
				Endif
				SFG->(DbSkip())
			Enddo
			If !Empty(cZona)
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Validar en el archivos de exepciones fiscales si el Proveedor  ³
				//³ es exento en la zona fiscal actual.                            ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				SFH->(DbSetOrder(1))
				SFH->(DbSeek(xFilial("SFH")+SA1->A1_PESSOA+cZona+"IBR"))
				If !SFH->(FOUND()) .or. SFH->FH_AGENTE <> "2"
					aSFEIb[1] := SE2->E2_NUM                   //FE_NFISCAL
					aSFEIb[2] := SE2->E2_SERIE                 //FE_SERIE
					aSFEIb[3] := aZonaIb[nJ][2]                //FE_VALBASE
					aSFEIb[4] := SFG->FG_ALIQ
					aSFEIb[5] := (aSFEIb[3]*(SFG->FG_ALIQ/100))   //FE_VALIMP
					aSFEIb[6] := aSFEIb[5]                     //FE_RETENC
					aSFEIb[7] := SE2->E2_VALOR
					aSFEIb[8] := SE2->E2_EMISSAO
					aSFEIb[9] := cZona
					aSFEIb[10]:= SE2->E2_MOEDA
				Endif
			Endif
		Next
	EndIf
EndIf
Return aSFEIB

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFun‡„o    ³M1M070Reteº Autor ³ Fernando Machima   º Data ³  14/05/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescri‡„o ³ Calcular as retencoes de Ganancias e IB                    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SmallERP                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function M1M070Retenc()
      
LOCAL  nX
LOCAL  nTotOrdem  := 0
LOCAL  nSomaPgtos := 0
LOCAL  nMoeda     := 1
Local  nPosValor  := Ascan(oGetDados:aHeader,{ |x| Alltrim(x[2])=="EK_VALOR"})
Local  nPosMoeda  := Ascan(oGetDados:aHeader,{ |x| Alltrim(x[2])=="EK_MOEDA"})
LOCAL  aTmpIB     := {}
LOCAL  aConGan    := {}
//aConGan - 2 posicoes    				       				       				   
//[n][1] -> Conceito
//[n][2] -> Valor (rateado)

//aRetGan - 8 posicoes
//[n][1] := ""
//[n][2] := Valor base
//[n][3] := Aliquota
//[n][4] := Valor imposto
//[n][5] := Valor retencao
//[n][6] := Valor deducao
//[n][7] := Conceito
//[n][8] := Percentual de reducao

//aRetIB - 10 posicoes
//[n][1] := Numero do titulo
//[n][2] := Serie
//[n][3] := Valor base
//[n][4] := Aliquota
//[n][5] := Valor imposto
//[n][6] := Valor retencao
//[n][7] := Valor titulo
//[n][8] := Data emissao
//[n][9] := Zona fiscal
//[n][10]:= Moeda do titulo

aRetGAN    := {}
aRetIB     := {}
nRetGan    := 0
nRetIB     := 0
For nX := 1	To Len(aRegSE2)
   If aRegSE2[nX][_MARKED] == 1
      SE2->(DbGoto(aRegSE2[nX][_RECNO]))
      nTotOrdem      += xMoeda(aRegSE2[nX][_SALDO],Val(SE2->E2_MOEDA),1,dDataBase,,aTxMoedas[Val(SE2->E2_MOEDA)][2])
      ActRet(@aConGan,aRegSE2[nX][_SALDO])         
      aTmpIB	    :=	CalcRetIB(aRegSE2[nX][_SALDO])
	  Aadd(aRetIB,aClone(aTmpIB))
   EndIf
Next nX
If nTotOrdem > 0
   aRetGAN	:=	CalcRetGN(aConGan)
EndIf   

For nX := 1 to Len(aRetGAN)
   nRetGan += Round(xMoeda(aRetGan[nX][5],1,nMoedaCor,dDatabase,nDecs+1,,aTxMoedas[nMoedaCor][2]),nDecs)
Next nX

For nX := 1 to Len(aRetIB)
   nRetIB += Round(xMoeda(aRetIB[nX][5],1,nMoedaCor,dDatabase,nDecs+1,,aTxMoedas[nMoedaCor][2]),nDecs)
Next nX
            
//Soma dos pagamentos jah ingressados no aCols
For nX := 1 to Len(oGetDados:aCols)
   nMoeda  := Val(oGetDados:aCols[nX][nPosMoeda])
   nSomaPgtos += Round(xMoeda(oGetDados:aCols[nX][nPosValor],nMoeda,nMoedaCor,dDatabase,nDecs+1,aTxMoedas[nMoeda][2],aTxMoedas[nMoedaCor][2]),nDecs)
Next nX

nAPagar		:=	nTotalPg - (nRetIB + nRetGan + nSomaPgtos)
oAPagar:Refresh()
oRetGan:Refresh()
oRetIB:Refresh()

lRecalc := .T.

Return
