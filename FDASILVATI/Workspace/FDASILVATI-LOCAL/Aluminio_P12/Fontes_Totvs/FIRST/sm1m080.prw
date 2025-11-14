#INCLUDE "SM1M080.ch"
#include "PROTHEUS.CH"
#include "SDIC.CH"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³SM1M080   ºAutor  ³Paulo Augusto       º Data ³  20/03/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Rotina de baixa por Recibo  / Localizacoes                 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP5                                                        º±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.          	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador³ Data   ³ BOPS   ³  Motivo da Alteracao                	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³           ³        ³        ³                                         ³±±
±±³           ³        ³        ³                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function Sm1m080()

Local cDescMoeda := ""
Local lContinua  := .T.
Local nA

//Declaracao de variaveis Multimoeda
Private aTxMoedas	:=	{}

//Imposto Loc. ARGENTINA

SM2->(DbSetOrder(1))

//Verifica se existe um registro no SM2 com as taxas da moeda do dia
//Se o parametro MV_MOEDA2 nao estiver preenchido nao estah usando outras moedas
If !SM2->(DbSeek(xFilial("SM2")+DTOS(dDatabase()))) .And. !Empty(GetMv("MV_MOEDA2"))
   HELP(2,"TAXAMD",STR0100+DTOC(dDatabase()),STR0101) //"As taxas das moedas nao estao cadastradas para o dia "###"Acesse o cadastro de moedas e indique a taxa."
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
				HELP(2,"TXMOEDA",STR0102+cDescMoeda+STR0103,STR0101) //"A taxa da moeda "###" para o dia de hoje nao esta cadastrada."###"Acesse o cadastro de moedas e indique a taxa."
				lContinua  := .F.
				Exit
			EndIf
		Else
			Exit
		Endif
	Next nA
EndIf

If lContinua	            
   PRIVATE aRotina	:= 	{	{STR0118,"AxPesqui" , 1},;  //"Pesquisar"
                            {STR0104,"Sm1m080I" , 3},;  //"Baixar"
     					    {STR0105,"Sm1m080C" , 4}}   //"Canc. Baixa"

   dbSelectArea("SEL")
   dbSetOrder(1)  

   mBrowse("SEL",STR0106,aRotina)  //"Recibo"
EndIf

Return


/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³Sm1m080C   ³ Autor ³  Paulo Augusto          ³ Data ³26.03.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Executa o cancelamento do Recibo                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SmallERP                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Sm1m080C(cAlias,nReg,nOpc)
Local lRet      := .T.
Local cRecibo  := SEL->EL_RECIBO

If MsgYesNo(STR0107+cRecibo+STR0108) //"Confirma o cancelamento do Recibo "###" ?"
	//Busca o titulo a receber gerado pelo Recibo
	DbselectArea("SEL")
	DbSetOrder(1)
	DbGotop()
  	DbSelectArea("SE1")
	DbSetOrder(7)
	Dbseek(xFilial("SE1")+cRecibo)
	While cRecibo== SE1->E1_RECIBO .And. !Eof() .And. SE1->E1_FILIAL == xFilial("SE1")
		If !E1_TIPO$("1|2")
	    	If SE1->E1_SALDO < SE1->E1_VALOR .Or. SE1->E1_SALDO == 0	
	   			lRet:=.F.
			EndIf
		EndIf
		DbSkip()		
	EndDo
	If lRet
		DbselectArea("SEL")
		DbSetOrder(1)
		DbGotop()
		DbSeek(xFilial("SEL")+cRecibo)
		Do While cRecibo == EL_RECIBO .And. !Eof()  .And. SEL->EL_FILIAL == xFilial("SEL")
			DbSelectArea("SE1")
			DbSetOrder(1)	
			If DbSeek(xFilial("SE1")+SEL->EL_NUMERO+SEL->EL_PARCELA+SEL->EL_TIPO+SEL->EL_PESSOA+SEL->EL_SERIE)
				If Empty(SEL->EL_TIPODOC)  //Titulos de recebimento
					RecLock("SE1",.F.)
					SE1->E1_RECIBO  := Space(FieldDic("E1_RECIBO",SD_FSIZE,"SE1"))   
					SE1->E1_SALDO   += SEL->EL_VALOR
				    SE1->E1_STATUS  := If(SE1->E1_SALDO>0," ","1")
					MsUnlock()
				Else
					RecLock("SE1",.F.)  //Titulos gerados pelo recibo
					DbDelete()
					MsUnlock()
				EndIf
			EndIf
			DbSelectarea("SEL")
			RecLock("SEL",.F.)
			DbDelete()
			MsUnlock()
			DbSkip()
		EndDo	
	    //Busca o registro no Mov. Bancario gerado pelo Recibo
		
		DbSelectArea("SE5")
		DbSetOrder(5)  //E5_ORDREC
		DbGotop()
		If (DbSeek(xFilial("SE5")+cRecibo))
			While !Eof() .And. cRecibo == SE5->E5_ORDREC .And. SE5->E5_FILIAL == xFilial("SE5")
				If SE5->E5_RECPAG <> "R"
					DbSkip()
					Loop
				EndIf
				//Caso movimente saldo banc., deve atualizar o saldo e cancelar o registro
				If SE5->E5_MOVBCO <> "2"
					SmAtuSalBco(SE5->E5_BANCO,SE5->E5_AGENCIA,SE5->E5_CONTA,SE5->E5_DATA,SE5->E5_VALBCO,"-", SE5->E5_DTCRED)
			    EndIF
				RecLock("SE5",.F.)
				DbDelete()
				MsUnlock()
				DbSkip()
			End
		EndIf
	Else    
		HELP(2,"M1M080BAIX",STR0109,STR0110) //"Nao e possivel realizar o cancelamento do Recibo."###"O titulo a receber gerado pelo Recibo ja foi baixado parcial/totalmente."
	EndIf
EndIf
dbSelectArea("SEL")
dbSetOrder(1)  
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M1M080FltI³ Autor ³ Paulo Augusto         ³ Data ³ 26.03.2002 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Retorna o filtro inicial da mBrowse                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SM1M080                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M1M080FltI()
Local aArea  := GetArea()
Local cFilt  := ""

Dbseek("",.T.)
RestArea(aArea)

Return (cFilt)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M1M080FltF³ Autor ³ Paulo Augusto         ³ Data ³ 26.03.2002 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Retorna o filtro final da mBrowse                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SM1M080                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M1M080FltF()

Return "5"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³SM1M080I  ºAutor  ³Paulo Augusto       º Data ³  20/03/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Rotina de geração do Recibo / Localizacoes                 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP5                                                        º±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß

*/
Function SM1M080I()

Private aTotReceb,lDigita,nAtraso,lGeraLanc,lVenc,cArqTrab,nFiltro,cPerg
Private lCancel:=.F.          
Private Inclui := .T.  // Declaracao da variavel pois nao usa mBrowse
Private aNotUso :={"EL_RECIBO","EL_PESSOA","EL_TIPO","EL_VLMOED1"}   // Campos que nao vao aparecer na Get
Private cDocCred:="5"

While !lCancel
   lCancel:=.T.
   MontaTela()
Enddo
  
dbSelectArea("SEL")
dbSetOrder(1)  
  
Return

//------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³MontaTela ºAutor  ³                    º Data ³             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Monta tela de operacao do Recibo.            			  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
STATIC Function MontaTela()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Faz a montagem da tela e seus objetos.                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Local nIndice 	:= 	""
Local cSeek		:= 	""
Local cWhi  	:= 	""
Local cSelec	:= 	""
Local cCondMca	:= 	""
Local c_Alias 	:= 	""
Local nBase		:= 	005
Local nC		:= 	1
Local aGrid		:=	{}
Local aCpos		:=	{}
Local aTam		:=	{}
Local aCli		:=	{}
Local oBtn		:=	Array(9)
Local nTop := 0
Local aCposExtra 	:={}
Local aCposNo :={}
Local nX 		:= 0
Local nI 		:= 0

Local cTitRec
Local cTitEmis
Local cTitCli
Local cTitCGC
Local cTitNom
Local cTitTel

Private lPreRec:= .F.
Private nQtMoedas:=5
Private aMask	:= Array(nQtMoedas)
//"Recibo [Documentos Recebidos]"###"Recibo [Clientes]"###"Recibo [Documentos em Aberto]"###"Recibo [Resumo]"      
Private aTitulo:={STR0002,STR0003,STR0004,STR0005}
Private cTipos
Private aRLocks	:=	{}
Private nPosCli	:= 0
Private nPosDesc	:= 0
Private nPosJuros	:= 0
Private nPosSaldo	:= 0
Private nPosMulta	:= 0
Private nPosMotBx	:= 0
Private nPosTipo
Private anPosMoed := Array(nQtMoedas)
Private oValOrig
Private nValOrig :=0
Private oSaldo
Private nSaldo := 0
Private oMoedOri
Private cMoedOri:=""
Private oParciais
Private nParciais :=0
Private oDescont
Private nDescont	:=0
Private oMulta
Private nMulta		:=0
Private oJuros
Private nJuros		:=0
Private oValRec
Private nValRec	:=0
Private oVlEstrang
Private nValEstr	:=0
Private oCorrec
Private nCorrec	:=0
Private aNomeMoed 	:={}

Private cOrdSEL
Private bSEL
Private aCabSEL
Private cOrdSA1
Private bSA1
Private aCabSA1
Private cOrdSE1
Private bSE1
Private aCabSE1
Private cMoed
Private aLinMoed  :=	Array(nQtMoedas)
Private nBaxTit
Private aLinBaixa
Private oLBBaixa
Private nPosBx

Private aTaxa	:= Array(nQtMoedas)
Private aoCB 	:= Array(3)
Private oOk		:= LoadBitMap(GetResources(), "LBOK")
Private oNo		:= LoadBitMap(GetResources(), "LBNO")
Private oNever	:= LoadBitMap(GetResources(), "DISABLE")

Private oDlgRecibo
Private oLBMoed
Private nQtPassos:=	4
Private aHeader  :=	{}
Private aCols	 :=	{}
Private aRotina
Private oGetSEL
Private aHeadSE1
Private aHeadSA1
Private aCposSEL :=	{}
Private aCposSA1 :=	{}
Private aCposSE1 :=	{}
Private nPanel	 := 1
Private oPesq

Private cRecibo  	:=	CriaVar("SEL","EL_RECIBO")
Private dDataRef 	:=	dDatabase()
Private cCliente 	:=	Space(FieldDic("EL_PESSOA",SD_FSIZE,"SEL"))
Private cNome       :=	Space(FieldDic("A1_NOME",SD_FSIZE,"SA1"))
Private cCGC		:=	Space(FieldDic("A1_CGC",SD_FSIZE,"SA1"))
Private cTel		:=	Space(FieldDic("A1_FONE",SD_FSIZE,"SA1"))
Private cPesq
Private aLinReceb	:= {}
Private oLBReceb
Private aLinBX 	    := {}
Private oLBBx
Private oMenu
Private cCredMed	:=	"3|4"   
Private cCredInm	:=	"1/2 "

Private lDecr:= .F.

Private aFiltros:={"","","",""}

Private oPDesc
Private nPercDesc:=0
Private nDescTot:=0
Private nPercGer:=0
Private nDescGer:=0

Private nMoedDesc:=1

Private cMotBx := "  " 
Private cMotBxSE1 := cMotBx
Private aDescMotbx:={}
Private aMotbx:={}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³Apos declaracao das variaveis, inicia montagem da tela.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ

cTitRec := FieldDic("EL_RECIBO",SD_FTITLE,"SEL")
cTitEmis:= FieldDic("EL_EMISSAO",SD_FTITLE,"SEL")
cTitCli := FieldDic("EL_PESSOA",SD_FTITLE,"SEL")
cTitCGC := FieldDic("A1_CGC",SD_FTITLE,"SA1")
cTitNom := FieldDic("A1_NOME",SD_FTITLE,"SA1")
cTitTel := FieldDic("A1_FONE",SD_FTITLE,"SA1")

DEFINE DIALOG oDlgRecibo FROM 000,000 TO 419,660 TITLE STR0006 PIXEL //"Recibo"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³Cria campos do cabecalho.   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ

nTop:=13
@ nTop,002 SAY cTitRec Size 20,18  Pixel Of oDlgRecibo  //"Recibo"
@ nTop,027 MSGET cRecibo	Size 035,10 Pixel Of oDlgRecibo When nPanel==1 Valid {||SM1M80Vld('cRecibo')}
@ nTop,080 SAY cTitEmis SIZE  22,10 PIXEL OF oDlgRecibo   //"Emissao"
@ nTop,107 MSGET dDataRef	Size 045,10 Pixel Of oDlgRecibo VALID {|| FAMoedas(dDataRef),".T."}When nPanel==1

nTop+=18
@ nTop,002 SAY cTitCli Size 25,10 Pixel Of 	oDlgRecibo    //"Cliente"
@ nTop,027 MSGET cCliente 	Size 035,10 Pixel Of oDlgRecibo PICTURE	PesqPict("SEL","EL_PESSOA",FieldDic("EL_PESSOA",SD_FSIZE,"SEL")) F3 "SA1" VALID iif(ExistCpo("SA1"),Sm1M80AtuCli(),.f.)  When nPanel==1

@ nTop,080 SAY cTitCGC	Size 25,10 Pixel Of 	oDlgRecibo
@ nTop,107 MSGET cCGC 		Size 045,10 Pixel Of oDlgRecibo	PICTURE	PesqPict("SA1","A1_CGC",FieldDic("A1_CGC",SD_FSIZE,"SA1"))	When .F.

nTop+=13
@ nTop,002 SAY cTitNom Size 25,10 Pixel Of oDlgRecibo    //"Nome"
@ nTop,027 MSGET cNome		Size 125,10 Pixel Of	oDlgRecibo	When .F.

nTop+=13
@ nTop,002 SAY cTitTel Size 25,10 Pixel Of 	oDlgRecibo    //"Tel. "
@ nTop,027 MSGET cTel		Size 050,10 Pixel Of oDlgRecibo	When .F.


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³Cria barra onde ficarao as informacoes referentes a cada Grid.  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
oPanBut:= TPanel():New(071,000,,oDlgRecibo,,,,,,348,20,.F.,.F.)

@ 000,000 BITMAP oBmp RESNAME "TOOLBAR" SIZE 500,27  NOBORDER PIXEL OF oPanBut
cPesq := Space(50)
@ 001,260 MSGET oPesq VAR cPesq Size 58,09 Pixel Of oPanBut ON CHANGE SM1M80Buscar() When nPanel<4

nBase:=001

@001,001 BTNBMP oBtn[1] RESOURCE "PREV" 		SIZE 25,25 ACTION (nPanel -=1,ShowPanel(nPanel, @oPanel))	OF oPanBut WHEN nPanel > 1
@001,027 BTNBMP oBtn[2] RESOURCE "NEXT" 		SIZE 25,25 ACTION (iif(SM1M80TudoOk(),nPanel +=1,),ShowPanel(nPanel, @oPanel))	OF oPanBut WHEN nPanel < 4
@001,079 BTNBMP oBtn[4] RESOURCE "NOVACELULA"	SIZE 25,25 ACTION (SM1M80Sugerir())		 	OF oPanBut WHEN nPanel ==3 .And. ValType(aLinSE1[1][Len(aLinSE1[1])-1])="N"
@001,105 BTNBMP oBtn[5] RESOURCE "PRECO"		SIZE 25,25 ACTION (SM1M80Desconto())		 	OF oPanBut WHEN nPanel >=3
@001,400 BTNBMP oBtn[7] RESOURCE "VCDOWN"		SIZE 25,25 ACTION (lDecr:=.F.,SM1M80Ord(nPanel),oBtn[7]:Hide(),oBtn[8]:Show())		OF oPanBut WHEN nPanel < 4
@001,400 BTNBMP oBtn[8] RESOURCE "VCUP"	        SIZE 25,25 ACTION (lDecr:=.T.,SM1M80Ord(nPanel),oBtn[8]:Hide(),oBtn[7]:Show())		OF oPanBut WHEN nPanel < 4
@001,634 BTNBMP oBtn[9] RESOURCE "ANALITICO"	SIZE 25,25 ACTION (aoCB[1]:SetFocus(),SM1M80Buscar())		OF oPanBut WHEN nPanel < 4

oBtn[1]:cToolTip := STR0022 //"Voltar   (Ctrl+Q)"
oBtn[2]:cToolTip := STR0023 //"Avancar   (Ctrl+W)"
oBtn[4]:cToolTip := STR0064 //"Sugerir"
oBtn[5]:cToolTip := STR0065 //"Desconto Geral"
//oBtn[6]:cToolTip := STR0066 //"Filtrar"
oBtn[7]:cToolTip := STR0067 //"Ordem Descrescente"
oBtn[8]:cToolTip := STR0068 //"Ordem Crescente"
oBtn[9]:cToolTip := STR0024 //"Buscar (Ctrl+L)"

oBtn[7]:Hide()

SetKEY(17,oBtn[1]:bAction)
SetKEY(23,oBtn[2]:bAction)
SetKEY(12,oBtn[9]:bAction)
oPanel := {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³Devolve todos os tipos de Titulos validos.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ

cTipos := "2/5/9" //Fatura de Saida, NCC, Documento


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³Cria um panel para cada passo.   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
nx:= 1
For nx:= 1 to nQtPassos
	Aadd(oPanel,TPanel():New(083,000,,oDlgRecibo,,,,,,348,128,.T.,.T.))
	nPan:=nX
Next

//ÚÄÄÄÄÄÄÄÄÄÄ
//³PANEL 1	 ³
//ÀÄÄÄÄÄÄÄÄÄÄ
c_Alias 	:= "SEL"
nIndice 	:= 1
cSeek		:= "ZZZZZZ"
cSelec	:= ".F."
cWhi  	:= ".F."
CposNo :={}
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³campos que nao podem aparecer na tela.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
AAdd(aCposNo,"EL_FILIAL")
// AAdd(aCposNo,"EL_TIPO")
AAdd(aCposNo,"EL_RECIBO")
AAdd(aCposNo,"EL_DTDIGIT")
AAdd(aCposNo,"EL_PREREC")
AAdd(aCposNo,"EL_PESSOA")
AAdd(aCposNo,"EL_VLMOED1")

aGrid	:= SM1M80Head(c_Alias,,.F.,aCposNo)   	//MOnta cabecalho     ALIAS SEL
aHeader	:=	aClone(aGrid[1])			// Campo + Tamanho + Titulo + Descricoes, etc....
aCposSEL:=	aClone(aGrid[2])			// Somente campos validos
aCabSEL	:=	aClone(aGrid[3])			// Somente Titulo dos campos que estao no aCposSEL

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³Monta linhas de acordo com os campos acima definidos.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
aCols 	:= MontaGrid(c_Alias,cWhi,cSelec,.F.,".F.",cSeek,nIndice,aCposSEL)
aRotina := { { "RDMAKE" ,"SIGAIXB", 0 , 3}}
AADD(aRotina,aClone(aRotina[1]))
AADD(aRotina,aClone(aRotina[1]))

//                           nTop,nLeft,nBottom,nRight,uAlias, nMode, aAlter, aNotUsed   ,cLinhaOk         ,cTudoOk          ,cIniCpos,lDeleta ,nFreeze  ,lEmpty        ,nMax,cFieldOk,cSuperDel    ,cDelOk,oWnd
oGetSEL	:= MSGetDados():New(000,   000,    126,   330,"SEL" , 3     ,       ,	aNotUso ,"SM1M80LinOk(.F.)","SM1M80TudoOk()" ,        ,      ,           ,             ,   ,         ,            ,      ,oPanel[1])

cOrdSEL	:= aCabSEL[1]
bSEL		:= {|u| If( PCount() == 0, cOrdSEL, cOrdSEL:= u ) }

aoCB[1]	:= TComboBox():New(001,213,bSEL,aCabSEL,045,020,oPanBut, ,{||SM1M80Ord(1,)} , , , ,.t.,,,,)


//ÚÄÄÄÄÄÄÄÄÄÄ
//³PANEL 2	 ³
//ÀÄÄÄÄÄÄÄÄÄÄ

nIndice	:= 1
c_Alias 	:= "SA1"
cSeek	:= "ZZZZZZZZ"
cWhi  	:= ".F."
cSelec	:= ".F."
cCondMca:= ".F."
aCposNo :={}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³campos que nao podem aparecer na tela.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ

AAdd(aCposNo,"A1_AGENRET")
AAdd(aCposNo,"A1_PORIVA")
AAdd(aCposNo,"A1_PORGAN")
AAdd(aCposNo,"A1_PERCIVA")
AAdd(aCposNo,"A1_INSCGAN")
AAdd(aCposNo,"A1_PERCIB")
AAdd(aCposNo,"A1_NROIB")
AAdd(aCposNo,"A1_AGREGAN")
AAdd(aCposNo,"A1_ACTRET")
AAdd(aCposNo,"A1_RETIB") 
AAdd(aCposNo,"A1_INSCR")
AAdd(aCposNo,"A1_COMISS") 
AAdd(aCposNo,"A1_TIPO")
If FindFunction("FWGetProduct") .And. FWGetProduct() $ "RM|UO"
	AAdd(aCposNo,"A1_CLIENTE")
	AAdd(aCposNo,"A1_FORNEC")
	AAdd(aCposNo,"A1_VEND")
ElseIf FindFunction("FWGetProduct") .And. FWGetProduct() == "ST" 
	AAdd(aCposNo,"A1_IDENT")
EndIf

aGrid	:= SM1M80Head(c_Alias,,.T.,aCposNo)   	//Monta cabecalho SA1 

aHeadSA1:= aClone(aGrid[1])
aCposSA1:= aClone(aGrid[2])
aCabSA1	:= aClone(aGrid[3])
aTam	:= aClone(aGrid[4])

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³Monta linhas de acordo com os campos acima definidos.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
aLinSA1	:= MontaGrid(c_Alias,cWhi,cSelec,.T.,cCondMca,cSeek,nIndice,aCposSA1)

oLBCli	:= TwBrowse():New(000,000,000,000,,aCabSA1,aTam,oPanel[2],,,,,,,,,,,,.F.,,.T.,,.F.,,,)
oLBCli:nHeight	:=250
oLBCli:nWidth	:=658
oLBCli:lColDrag	:= .T.
oLBCli:nFreeze	:= 1
oLBCli:SetArray(aLinSA1)
cBLinSA1:= "{If(aLinSA1[oLBCli:nAt,1]>0,oOk,If(aLinSA1[oLBCli:nAt,1]<0,oNo,oNever))"
oLBCli:bLDblClick :={ || aLinSA1[oLBCli:nAt,1] := aLinSA1[oLBCli:nAT,1] * -1,RefData(3)}

nI:=2
For nI:= 2 to Len(aCposSA1)
	c_Picture:=   FieldDic(aCposSA1[nI],SD_FPICTURE,c_Alias)
   	If Empty(c_Picture)
		cBLinSA1:= cBLinSA1 + ", aLinSA1[oLBCli:nAT][" + alltrim(Str(nI))+ "]"
	Else
		cBLinSA1:= cBLinSA1 + ", Transform(aLinSA1[oLBCli:nAT][" + alltrim(Str(nI))+ "], '" + c_Picture + "')"
	EndIf
	
Next nI
oLBCli:bLine:= { || &(cBLinSA1 + "}") }
cOrdSA1 := aCabSA1[2]
bSA1	:= {|u| If( PCount() == 0, cOrdSA1, cOrdSA1:= u ) }
aoCB[2]	:= TComboBox():New(001,213,bSA1,aCabSA1,045,020,oPanBut, ,{||SM1M80Ord(2)} , , , ,.t.,,,,)


//ÚÄÄÄÄÄÄÄÄÄÄÄ
//³ PANEL 3	 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄ

c_Alias 	:= "SE1"
nIndice 	:= 2
cWhi  	:= ".F."
cCondMca	:= ".F."
cSelec	:= ".F."
cSeek	:= "ZZZZZZZZ"
aCposNo :={}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³campos que nao podem aparecer na tela.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
AAdd(aCposNo,"E1_CODCAT")
AAdd(aCposNo,"E1_BANCO")
AAdd(aCposNo,"E1_AGENCIA")
AAdd(aCposNo,"E1_CONTA")
AAdd(aCposNo,"E1_DESCRI")
AAdd(aCposNo,"E1_RECIBO")
AAdd(aCposNo,"E1_ORDPAGO")
AAdd(aCposNo,"E1_DTACRED")

aGrid		:= SM1M80Head(c_Alias,aCpos,.T.,aCposNo)   	//Monta cabecalho
aHeadSE1	:= aClone(aGrid[1])
aCposSE1	:= aClone(aGrid[2])
aCabSE1		:= aClone(aGrid[3])
aTam		:= aClone(aGrid[4])

nI:=0
for nI:=1 to nQtMoedas
	&("nBxMoeda" + Alltrim(Str(nI))) := 0
Next nI
nBaixar		:=0
nDescTot	:=0
nDescSE1	:=0
nJurSE1		:=0
nMultaSE1	:=0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³Apos montagem dos campos insere campos que sao|
//³indispensaveis para o funcionamento da rotina.|
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ

//				 Variavel			Titulo			 		 Tamanho
AAdd(aCposExtra,{"nBaixar"		,STR0025					,35}) //"Vlr. Baixa"
AAdd(aCposExtra,{"nDescTot"		,STR0069  			,35}) //Valor de desconto geral, rateado pelo item //"Desc. Geral"
nI:=0
for nI:=1 to nQtMoedas
	AAdd(aCposExtra,{"nBxMoeda" + Alltrim(Str(nI)),STR0026 + GetMv("MV_MOEDA"+ Alltrim(Str(nI))),35+len( GetMv("MV_MOEDA"+ Alltrim(Str(nI)))) }) //"Bx "
Next nI
AAdd(aCposExtra,{"nDescSE1"		,STR0027					,35}) //"Descontos"
AAdd(aCposExtra,{"nJurSE1"		,STR0028					,35}) //"Juros"
AAdd(aCposExtra,{"nMultaSE1"	,STR0029					,35}) //"Multa"
AAdd(aCposExtra,{"cMotBxSE1"		,FieldDic("E5_MOTBX",SD_FTITLE,"SE5"),30}) //"Motivo da Baixa"

nI:=1
For nI:=1 To Len(aCposExtra)
	AAdd(aCposSE1	,aCposExtra[nI][1])
	AAdd(aCabSE1	,aCposExtra[nI][2])
	AAdd(aTam		,aCposExtra[nI][3])
Next nI

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³Monta linhas de acordo com os campos acima definidos.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
aLinSE1	:= MontaGrid(c_Alias,cWhi,cSelec,.T.,cCondMca,cSeek,nIndice,aCposSE1,.T.)
oLBSE1	:= TwBrowse():New(000,000,000,000,,aCabSE1,aTam,oPanel[3],,,,,,,,,,,,.F.,,.T.,,.F.,,,)             
oLBSE1:nHeight	:=250
oLBSE1:nWidth	:=658
oLBSE1:lColDrag	:= .T.
oLBSE1:nFreeze	:= 1
oLBSE1:SetArray(aLinSE1)
cBLinSE1 := "{If(aLinSE1[oLBSE1:nAt,1]>0,oOk,If(aLinSE1[oLBSE1:nAt,1]<0,oNo,oNever))"
oLBSE1:bLDblClick :={ || SM1M80Pagtos(oLBSE1:nAt)}

nMx := AScan(aCposSE1,"E1_MOEDA")
nI:=2
For nI:= 2 to Len(aCposSE1)
	nX3:=AScan(aHeadSE1,{|x| Alltrim(x[2])==Alltrim(aCposSE1[nI])})
	If nX3>0 .And. aHeadSE1[nX3][8]=="N" .And. aHeadSE1[nX3][4]>=9
		cBLinSE1:= cBLinSE1 + ", Transform(aLinSE1[oLBSE1:nAT][" + Alltrim(Str(nI))+ "], PesqPict('SE1',aHeadSE1[" + alltrim(Str(nX3)) + "][2],18,IIf(nMx>0,aLinSE1[oLBSE1:nAT][" + Alltrim(Str(nMx)) + "],NIL)))"
	Else
		cBLinSE1:= cBLinSE1 + ", aLinSE1[oLBSE1:nAT][" + alltrim(Str(nI))+ "]"
	Endif
Next nI
oLBSE1:bLine:= { || &(cBLinSE1 + "}") }

cOrdSE1 := aCabSE1[2]
bSE1	:= {|u| If( PCount() == 0, cOrdSE1, cOrdSE1:= u ) }
aoCB[3]	:= TComboBox():New(001,213,bSE1,aCabSE1,045,020,oPanBut, ,{||SM1M80Ord(3)} , , , ,.t.,,,,)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³Montagem do panel de pagto.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
oPPagto:=TPanel():New(84,100,,oDlgRecibo,,,,,,232,162,.F.,.F.)
nT1:=03
@ nT1,001 GROUP oGrp1 TO 113, 116 LABEL OemToAnsi(STR0030) OF oPPagto  PIXEL //"Valores da Baixa" //"Valores da Baixa"
@ nT1,115 GROUP oGrp1 TO 113, 230  OF oPPagto  PIXEL
cMasc3 :=PesqPict("SE1","E1_VALOR",18)
nT1+=09
@ nT1,004 SAY OemToAnsi( STR0031 ) SIZE 53, 10 OF oPPagto PIXEL //"Valor Original"
@ nT1,046 MSGET oValOrig VAR nValorig SIZE 66, 10 OF oPPagto PIXEL When .F. Picture cMasc3 //"@E 999,999,999,999.99"
@ nT1,120 SAY OemToAnsi( STR0032 )  SIZE 53,07 OF oPPagto PIXEL //"= a Receber"
@ nT1,162 MSGET oSaldo VAR nSaldo 	SIZE 66, 10 OF oPPagto PIXEL When .F. Picture cMasc3 //"@E 999,999,999,999.99"
nT1+=14
@ nT1,004 SAY OemToAnsi( STR0033 ) SIZE 53, 07 OF oPPagto PIXEL //"Moeda Original"
@ nT1,046 MSGET oMoedOri Var cMoedOri SIZE 66, 10 OF oPPagto PIXEL When .F.

aCposBaixa	:={"cMoeda", "nBxMoed"}
aCabBaixa	:={STR0034, STR0035} //"Moedas"###"Baixar"
aTamBaixa	:={45,50}
aLinBaixa	:=Array(nQtMoedas)

nPosBx := Ascan(aCposSE1,"nBaixar")
nValRec:= aLinSE1[oLBSE1:nAt][nPosBx]
nI:=1
aNomeMoed := {}
For nI := 1 To nQtMoedas
	cTitMoed:= GetMv("MV_MOEDA"+Alltrim(Str(nI)))
	AAdd(aNomeMoed,cTitMoed)
	anPosMoed[nI]:=AScan(aCposSE1,"nBxMoeda" + Alltrim(Str(nI)))
	aLinBaixa[nI]:= {GetMV("MV_MOEDA"+Alltrim(Str(nI))),aLinSE1[oLBSE1:nAt][anPosMoed[nI]]}
Next nI

oLBBaixa:=TwBrowse():New(nT1,120,000,000,,aCabBaixa,aTamBaixa,oPPagto,,,,,,,,,,,,.F.,,.T.,,.F.,,,)
oLBBaixa:lHScroll:=.F.
oLBBaixa:lVScroll:=nQtMoedas>5
oLBBaixa:nHeight	:=112
oLBBaixa:nWidth	:=212
oLBBaixa:SetArray(aLinBaixa)
oLBBaixa:bLine 	:= { || {aLinBaixa[oLBBaixa:nAT][1],;
Transform(aLinBaixa[oLBBaixa:nAT][2], "@E 999.999.999,99" ) }} //FieldDic("E1_VALOR",VLD_PICTURE,"SE1")) }}
oLBBaixa:bLDblClick := {|| DCLBBaixa()}

nT1+=14

AADD( aDescMotbx,"NOR") 

bMotBx :={|u| If( PCount() == 0, cMotBx, cMotBx:= u ) }
@ nT1,004 SAY OemToAnsi(STR0098) SIZE 53, 07 OF oPPagto PIXEL //"Motivo Baixa"
oMotBx :=TComboBox():New(nT1,046,bMotBx,aDescMotbx,066,010,oPPagto, , ,{|| Sm1m80MotBx()}, , ,.T.,,,,{||!(aLinSE1[oLBSE1:nAt][AScan(aCposSE1,"E1_TIPO")]$"NCC")})

nT1+=14
@ nT1,004 SAY OemToAnsi( STR0036 ) SIZE 53, 07 OF oPPagto PIXEL  //"- Baixas Parciais"
@ nT1,046 MSGET oParciais Var nParciais	SIZE 66, 10 OF oPPagto PIXEL When .F.  Picture cMasc3
nT1+=14
@ nT1,004 SAY OemToAnsi( STR0037 ) SIZE 53, 07 OF oPPagto PIXEL  //"- Descontos"
@ nT1,046 MSGET oDescont VAR nDescont	SIZE 66, 10 OF oPPagto PIXEL  ON CHANGE(FAPagtoAtu()) When !(aLinSE1[oLBSE1:nAt][AScan(aCposSE1,"E1_TIPO")]$"NCC" .Or. oMotBx:nAt>1) Picture cMasc3
nT1+=14
@ nT1,004 SAY OemToAnsi( STR0070 ) 	SIZE 53, 07 OF oPPagto PIXEL //"+ Multa"
@ nT1,046 MSGET oMulta VAR nMulta  		SIZE 66, 10 OF oPPagto PIXEL   ON CHANGE(FAPagtoAtu()) When !(aLinSE1[oLBSE1:nAt][AScan(aCposSE1,"E1_TIPO")]$"NCC" .Or. oMotBx:nAt>1)Picture cMasc3
nT1+=14
@ nT1,004 SAY OemToAnsi( STR0038 ) 	SIZE 53, 07 OF oPPagto PIXEL //"+ Juros"
@ nT1,046 MSGET oJuros VAR nJuros  		SIZE 66, 10 OF oPPagto PIXEL    ON CHANGE(FAPagtoAtu()) When !(aLinSE1[oLBSE1:nAt][AScan(aCposSE1,"E1_TIPO")]$"NCC" .Or. oMotBx:nAt>1)Picture cMasc3

@ nT1,120 SAY OemToAnsi( STR0039 )  SIZE 53,07 OF oPPagto PIXEL //"Valor a Baixar"
@ nT1,162 MSGET oValRec VAR nValRec 	SIZE 66, 10 OF oPPagto PIXEL  WHEN .F. Picture cMasc3

oPPagto:NCLRPANE:=13165800
DEFINE SBUTTON FROM 113,080  TYPE 1  ACTION (SM1M80BaixaOK()) OF oPPagto When .T.
DEFINE SBUTTON FROM 113,115  TYPE 2  ACTION (oPPagto:Hide(),oPanBut:lReadOnly:=.F.,oPanel[3]:lReadOnly:=.F.,SM1M80Lock(oLBSE1:nAt,.F.)) OF oPPagto When .T.
oPPagto:Hide()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Montagem do PANEL de Descontos³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ

oPDesc:=TPanel():New(84,00,,oDlgRecibo,,,,,,116,117,.F.,.F.)

@ 003,001 GROUP oGrp TO 103, 115 LABEL OemToAnsi(STR0027) OF oPDesc  PIXEL  //"Descontos"

@ 015,005 SAY OemToAnsi( STR0045 ) SIZE 55, 07 OF oPDesc PIXEL  //"Valores expressos em "
oCBMoed1:= TComboBox():New(015,055,bSEL,aNomeMoed,055,020,oPDesc, ,{||nMoedDesc:=oCBMoed1:nAt} , , , ,.t.,,,,)

@ 035,005 SAY OemToAnsi(STR0071) SIZE 60,07	OF oPDesc PIXEL //"Percentual"
@ 035,055 MSGET oPercDesc Var nPercDesc	SIZE 55,09 	OF oPDesc PIXEL When nDescTot==0 Picture "@R 99.99"

@ 050,005 SAY OemToAnsi(STR0072) SIZE 60,07	OF oPDesc PIXEL //"Valor do Desconto"
@ 050,055 MSGET oDescTot Var nDescTot SIZE 55,09 OF oPDesc PIXEL When nPercDesc==0  Picture PesqPict("SE1","E1_VALOR",18,oCBMoed1:nAt)

oPDesc:NCLRPANE:=13165800
DEFINE SBUTTON FROM 103,028  TYPE 1  ACTION (SM1M080OKDesc()) OF oPDesc When .T.
DEFINE SBUTTON FROM 103,061  TYPE 2  ACTION (oPDesc:Hide(),oPanBut:lReadOnly:=.F.,oPanel[3]:lReadOnly:=.F.) OF oPDesc When .T.

oPDesc:Hide()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ PANEL 4	- Resumo ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ

nT1:=03

@ nT1,001 GROUP oGrp3 TO 103, 165 LABEL OemToAnsi(STR0040) OF OPANEL[4]  PIXEL  //"Valores Recebidos"
@ nT1,164 GROUP oGrp4 TO 103, 330 LABEL OemToAnsi(STR0041) OF OPANEL[4]  PIXEL  //"Titulos Baixados"
@ 105,001 GROUP oGrp5 TO 125, 330  OF OPANEL[4]  PIXEL

aCabRec	:={STR0042, STR0043 } //"Tipo"###"Valor"
aTamRec	:={45,60}
AAdd(aLinReceb,{"",0})
oLBReceb:=TwBrowse():New(015,015,000,000,,aCabRec,aTamRec,OPANEL[4],,,,,,,,,,,,.F.,,.T.,,.F.,,,)
oLBReceb:SetArray(aLinReceb)
oLBReceb:bLine 	:= { ||{aLinReceb[oLBReceb:nAT][1], Transform(aLinReceb[oLBReceb:nAT][2],cMasc3) }}
oLBReceb:lHScroll:=.F.
oLBReceb:nHeight	:=160
oLBReceb:nWidth	:=266


aCabBx	:={STR0042, STR0043 } //"Tipo"###"Valor"
aTamBx	:={45,60}
AAdd(aLinBX,{"",0})
oLBBx		:=TwBrowse():New(015,180,000,000,,aCabBx,aTamBx,OPANEL[4],,,,,,,,,,,,.F.,,.T.,,.F.,,,)
oLBBx:SetArray(aLinReceb)
oLBBx:bLine 	:= { ||{aLinBX[oLBBx:nAT][1], Transform(aLinBX[oLBBx:nAT][2],cMasc3) }}
oLBBx:lHScroll:=.F.
oLBBx:nHeight	:=160
oLBBx:nWidth	:=266

nTotal:=0

@ 111,005 SAY OemToAnsi( STR0044 ) SIZE 30,07	OF OPANEL[4] PIXEL  //"Saldo Final"
@ 111,40 MSGET oTotal Var nTotal	SIZE 55,09 	OF OPANEL[4] PIXEL When .F.  Picture cMasc3
@ 111,175 SAY OemToAnsi( STR0045 ) SIZE 55, 07 OF OPANEL[4] PIXEL  //"Valores expressos em "
FAMoedas(dDataRef)
oCBMoed:= TComboBox():New(111,235,bSEL,aNomeMoed,050,020,oPanel[4], ,{||RefData(4)} , , , ,.t.,,,,)

OPANEL[4]:NCLRPANE:=13165800

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ INICIALIZA TELA	 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ

ShowPanel(1,@oPanel)

// anPosMoed[nI]:=AScan(aCposSE1,"nBxMoeda" + Alltrim(Str(nI))

ACTIVATE DIALOG oDlgRecibo ON INIT  EnchoiceBar(oDlgRecibo,{||lOk:=.t., SM1M80Salvar()},{|| SM1M80Cancel()},,) CENTERED
Return

//------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ShowPanel ºAutor  ³                    º Data ³  22/03/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Mostra o panel referente ao passo em questao.			  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ShowPanel( nPan, oPanel)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Parametros utilizados na funcao                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ nPan 	- Numero do panel a ser mostrado.             ³
//³ oPanel 	- Objeto recebido como referencia.            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local nX := 1

For nX:=1 To Len(oPanel)
	If ( nX!=nPan )
		IF nX <= Len(aoCB)
			aoCB[nX]:Hide()
		Endif
		oPanel[nX]:Hide()
	Else
		IF nX <= Len(aoCB)
			aoCB[nX]:Show()
			OBJRefresh(nPan)
		Endif
		oPanel[nX]:Show()
		oDlgRecibo:cCaption:=aTitulo[nX]
		If(nPan==4,RefData(4),)
	EndIf
Next nX

nPan:=nPanel

Return

//------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³SM1M80Vld ºAutor  ³                    º Data ³  20/03/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Faz a validacao de campos que nao estao no Browse.		  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Parametros utilizados na funcao                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ cVar 	- Variavel a ser validada.			             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Retorna aRet, se .T. é que o conteudo e valido.		 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
*/

Static Function SM1M80Vld(cVar)
Local lRet 	:= .T.
cRecibo:=GenZerTela(cRecibo)
Do Case 
	Case  cVar=="cRecibo"
		DbSelectArea("SEL")
		If dbSeek(xFilial("SEL")+cRecibo)
			Help(2,"EXISTNUM",STR0111,STR0112) //"Este numero de recibo ja existe"###"Selecione outro numero"
			Return(.F.)
		EndIf
		dDataRef	:= dDataBase()
	OtherWise
		dDataRef	:= dDataBase()
		cCliente	:=	Space(Len(SEL->EL_PESSOA))
		cNome		:=	Space(FieldDic("A1_NOME",SD_FSIZE,"Sa1"))
		cCGC		:=	Space(FieldDic("A1_CGC",SD_FSIZE,"Sa1"))
		cTel		:=	Space(FieldDic("A1_FONE",SD_FSIZE,"SA1"))
		RefData(1)
		OBJRefresh(1)
EndCase

Return(lRet)

/*
--------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³SM1M80Ord ºAutor  ³                    º Data ³  20/03/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Ordena linhas do Grid de acordo com Combo.        		  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Parametros utilizados na funcao                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ nCombo	- Qual combo deve ser considerado		       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
*/
Static Function SM1M80Ord(nCombo)
Local nPos

If nCombo==1
	nPos := Ascan(aCabSEL,cOrdSEL)
	If lDecr
		ASort(aCols,,,{|x,y| x[nPos]> y[nPos]})
	Else
		ASort(aCols,,,{|x,y| x[nPos]< y[nPos]})
    Endif
	oGetSEL:ForceRefresh()
Endif
If nCombo==2
	nPos := Ascan(aCabSA1,cOrdSA1)
	If lDecr
		ASort(aLinSA1,,,{|x,y| x[nPos]> y[nPos]})
	Else
		ASort(aLinSA1,,,{|x,y| x[nPos]< y[nPos]})
	Endif
	oLBCli:SetArray(aLinSA1)
	oLBCli:bLine:= { || &(cBLinSA1 + "}") }
	oLBCli:Refresh()
Endif
If nCombo==3
	nPos := Ascan(aCabSE1,cOrdSE1)
	If lDecr
		ASort(aLinSE1,,,{|x,y| x[nPos]> y[nPos]})
	Else
		ASort(aLinSE1,,,{|x,y| x[nPos]< y[nPos]})
	Endif
	oLBSE1:SetArray(aLinSE1)
	oLBSE1:bLine:= { || &(cBLinSE1 + "}") }
	oLBSE1:Refresh()
Endif

Return

/*
--------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³SM1M80Buscar ºAutor  ³                    º Data ³  20/03/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Busca valor do campo cPesq de acordo com o combo. 			 º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function SM1M80Buscar()

Local nX
Local nPos
Local nLin:=1
Local cTipo
Local aLin

If nPanel==1
	oGetSEL:oBrowse:SetFocus()
	nPos	:= Ascan(aCabSEL,cOrdSEL)
	nPos	:= iif(nPos>0,nPos,1)
	aLin 	:= aCols
	cTipo	:= Type(aCposSEL[nPos])
Endif
If nPanel==2
	oLBCli:SetFocus()
	nPos	:= Ascan(aCabSA1,cOrdSA1)
	nPos	:= iif(nPos>0,nPos,1)
	aLin	:= aLinSA1
	cTipo	:= Type(aCposSA1[nPos])
Endif
If nPanel==3
	oLBSE1:SetFocus()
	nPos	:= Ascan(aCabSE1,cOrdSE1)
	nPos	:= iif(nPos>0,nPos,1)
	aLin	:= aLinSE1
	cTipo	:= Type(aCposSE1[nPos])
Endif

cText	:=cPesq
nX 		:= 1

If nPos > 0
	For nX:= 1 to Len(aLin)
		Do Case
			Case cTipo=="D"
				If CtoD(cText)=aLin[nX][nPos]
					nLin:=nX
					Exit
				Endif
			Case cTipo=="N"
				If Val(cText)=aLin[nX][nPos]
					nLin:=nX
					Exit
				Endif
			Case cTipo$"C|U"
				If Upper(Alltrim(cText)) $ Upper(Alltrim(aLin[nX][nPos]))
					nLin:=nX
					Exit
				Endif
		EndCase
	Next nX
	
	If nPanel==1
		aCols:=aLin
		n:=nlin
		oGetSEL:oBrowse:nAt:=nLin
		oGetSEL:oBrowse:Refresh()
		oGetSEL:oBrowse:SetFocus()
	Endif
	If nPanel==2
		aLinSA1:= aLin
		oLBCli:nAt := nLin
		oLBCli:SetArray(aLinSA1)
		oLBCli:bLine:= { || &(cBLinSA1 + "}") }
		oLBCli:SetFocus()
	Endif
	If nPanel==3
		aLinSE1 := aLin
		oLBSE1:nAt := nLin
		oLBSE1:SetArray(aLinSE1)
		oLBSE1:bLine:= { || &(cBLinSE1 + "}") }
		oLBSE1:SetFocus()
	Endif
EndIf

Return
/*-----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³RefData   ºAutor  ³                    º Data ³  20/03/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Remonta dados do Grid, de acordo com Panel.                º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function RefData(nPan)
Local aRecs:={}
Local anBx:={}
Local aLinTemp:={}
Local nValDac := 0
Local cTipoDoc := ""
Local nX		:= 0

If nPan <= 1
	c_Alias 	:= "SEL"
	nIndice := 1
	cSeek	:= xFilial(c_Alias)+cRecibo
	cSelec	:= ".T."
	cWhi  	:= "(!EOF() .And. SEL->EL_RECIBO == '" + cRecibo + "' .And. SEL->El_FILIAL == "+xFilial("SEL")+")"
	aCols 	:= MontaGrid(c_Alias,cWhi,cSelec,.F.,".F.",cSeek,nIndice,aCposSEL)
Endif
If nPan <= 2
	nIndice := 1
	c_Alias 	:= "SA1"
	cSeek	:= xFilial("SA1")+cCliente
	cSelec	:= "'" +cCliente+ "' == A1_PESSOA"
	cWhi  	:= "(!EOF() .And.  SA1->A1_PESSOA =='" + cCliente + "' .And. SA1->A1_FILIAL == "+xFilial("SA1")+")"
	cCondMca:= "(A1_PESSOA == '" + cCliente + "' .And. SA1->A1_FILIAL == "+xFilial("SA1")+")"
    cSelec	+= IIf(!Empty(aFiltros[2])," .And. ("+aFiltros[2]+")","")
	aLinSA1	:= MontaGrid(c_Alias,cWhi,cSelec,.T.,cCondMca,cSeek,nIndice,aCposSA1)
	oLBCli:SetArray(aLinSA1)
	oLBCli:bLine:= { || &(cBLinSA1 + "}") }
	FaMoedas()
Endif
If nPan <= 3
	c_Alias 	:= "SE1"
	nIndice := 2
	cCondMca:= ".F."     
	cSelec:=""
	cSeek := xFilial(c_Alias)+cCliente
	cWhi  := "(!EOF() .And. SE1->E1_PESSOA == '" + cCliente+  "' .And. SE1->E1_FILIAL == "+xFilial("SE1")+")"
    cSelec:= IIf(!Empty(cSelec) .And. !Empty(aFiltros[3])," .And. ","") + IIf(!Empty(aFiltros[3]),Alltrim(aFiltros[3]),"")
	cSelec+= IIf(!Empty(cSelec)," .And. ","") + "E1_TIPO$'"+cTipos+"' .And. SE1->E1_SALDO > 0"+ "' .And. SE1->E1_FILIAL == "+xFilial("SE1")
	aLinTemp:= AClone(MontaGrid(c_Alias,cWhi,cSelec,.T.,cCondMca,cSeek,nIndice,aCposSE1,.T.))
	nPosNum:=AScan(aCposSE1,{|x| Alltrim(x)=="E1_NUM"})   
	aLinSE1:={}	
	AEval(aLinTemp,{|x| If(!Empty(x[nPosNum]) .Or. Len(aLinSE1)==0,AAdd(aLinSE1,x),)})
	aLinTemp:={}
	nPosDesc := AScan(aCposSE1,"nDescSE1")
	nPosJuros:= AScan(aCposSE1,"nJurSE1")
	nPosMulta:= AScan(aCposSE1,"nMultaSE1")
	nPosSaldo:= AScan(aCposSE1,"E1_SALDO")
	nPosMotBx:= AScan(aCposSE1,"cMotBxSE1")
	nX := 1
	For nX := 1 to Len(aLinSE1)
		aLinSE1[nX][nPosDesc]	:= 0	// FaDescFin("SE1",dDataRef,SE1->E1_SALDO,1)
		aLinSE1[nX][nPosJuros]	:= 0	// fa070Juros(1)
	Next nX
	oLBSE1:SetArray(aLinSE1)
	oLBSE1:bLine:= { || &(cBLinSE1 + "}") }
Endif

If	nPan<= 4
	nPosTipo	:=AScan(oGetSel:aHeader,{|x|Alltrim(x[2]) =="EL_TIPODOC"})
	nPosVal		:= AScan(oGetSel:aHeader,{|x|Alltrim(x[2])=="EL_VALOR"})
	nPosMoedTit	:= AScan(oGetSel:aHeader,{|x|Alltrim(x[2])=="EL_MOEDA"})
	aLinReceb	:= {}
	aRecs:=AClone(oGetSel:aCols)
	ASort(aRecs,,,{|x,y| x[nPosTipo] < y[nPosTipo]})
	cTipo:=NIL
	nX:=1
	For nX:= 1 To Len(aRecs)
		If cTipo!=aRecs[nX][nPosTipo] .and. !aRecs[nX][Len(aRecs[nX])]		
		    If aRecs[nX][nPosTipo] == "1"  
		       cTipoDoc  := STR0119  //Dinheiro
		    ElseIf aRecs[nX][nPosTipo] == "2"  
		       cTipoDoc  := STR0120  //Transferencia		    
		    ElseIf aRecs[nX][nPosTipo] == "3" 
		       cTipoDoc  := STR0121  //Cheque
		    ElseIf aRecs[nX][nPosTipo] == "4"  
		       cTipoDoc  := STR0122  //Letra
		    ElseIf aRecs[nX][nPosTipo] == "6"  
		       cTipoDoc  := STR0128  //"SUSS"
		    ElseIf aRecs[nX][nPosTipo] == "7"  
		       cTipoDoc  := STR0129  //"Retencao IVA"	
		    ElseIf aRecs[nX][nPosTipo] == "8"  
		       cTipoDoc  := STR0130  //"Retencao IB"		
		    ElseIf aRecs[nX][nPosTipo] == "9"  
		       cTipoDoc  := STR0131  //"Retencao Gan."		                    
		    Else 
		       cTipoDoc  := aRecs[nX][nPosTipo]		       
		    EndIf
			AAdd(aLinReceb,{cTipoDoc,0})
			cTipo:=aRecs[nX][nPosTipo]
		Endif
		If aRecs[nX][nPosVal]!=Nil .and. !aRecs[nX][Len(aRecs[nX])]
			nM:=IIf(Empty(aRecs[nX][nPosMoedTit]).Or. Val(aRecs[nX][nPosMoedTit])<=1,1,Val(aRecs[nX][nPosMoedTit]))
			aLinReceb[Len(aLinReceb)][2]+=aRecs[nX][nPosVal]*(aTaxa[nM]/aTaxa[oCBMOed:nAt])
		Endif
	Next nX
	
	oLBReceb:SetArray(aLinReceb)
	oLBReceb:bLine := { ||{aLinReceb[oLBReceb:nAT][1],Transform(aLinReceb[oLBReceb:nAT][2],PesqPict("SEL","EL_VALOR",18,oCBMOed:nAt)) }}
	oLBReceb:Refresh()
	
	// Monta Resumo das baixas
	
	nPosTipo	:= AScan(aCposSE1,"E1_TIPO")
	nPosVal		:= AScan(aCposSE1,"nBaixar")
	nPosMoedTit	:= AScan(aCposSE1,"E1_MOEDA")
	nPosDesc 	:= AScan(aCposSE1,"nDescSE1")
	nPosJuros	:= AScan(aCposSE1,"nJurSE1")
	nPosMulta	:= AScan(aCposSE1,"nMultaSE1")

	aLinBx:= {}
	
	aRecs:=AClone(aLinSE1)
	ASort(aRecs,,,{|x,y|  Str(x[1]) + x[nPosTipo] <  Str(y[1]) + y[nPosTipo]})
	cTipo:=Nil
	nX:=1
	cTipoDoc  := ""	
	For nX:= 1 To Len(aRecs)
		If aRecs[nX][1]<1
			Exit
		Endif
		If cTipo!=aRecs[nX][nPosTipo]
		    If aRecs[nX][nPosTipo] == "FT"  
		       cTipoDoc  := STR0124  //"NF Saida"    
		    ElseIf aRecs[nX][nPosTipo] == "3" 
		       cTipoDoc  := STR0121  //Cheque
		    ElseIf aRecs[nX][nPosTipo] == "4"  
		       cTipoDoc  := STR0122  //Letra
		    ElseIf aRecs[nX][nPosTipo] == "NCC"  
		       cTipoDoc  := STR0125  //Nota Credito
		    ElseIf aRecs[nX][nPosTipo] == "DOC"  
		       cTipoDoc  := STR0126  //Documento		       
		    Else 
		       cTipoDoc  := aRecs[nX][nPosTipo]
		    EndIf		    
			AAdd(aLinBx,{cTipoDoc,0})
			cTipo:=aRecs[nX][nPosTipo]
		Endif
		nM:=IIf(Empty(aRecs[nX][nPosMoedTit]).Or. Val(aRecs[nX][nPosMoedTit])<=1,1,Val(aRecs[nX][nPosMoedTit]))
		If aRecs[nX][nPosTipo]$"NCC"  
			aLinBx[Len(aLinBx)][2]-=Round(aRecs[nX][nPosVal]*(aTaxa[nM]/aTaxa[oCBMOed:nAt]),MsDecimais(Str(oCBMOed:nAt,1)))
		ElseIf aRecs[nX][nPosMotBx]=="DAC"
			nValDac+=aRecs[nX][nPosVal]*(aTaxa[nM]/aTaxa[oCBMOed:nAt])
			aLinBx[Len(aLinBx)][2]+=(aRecs[nX][nPosVal]-aRecs[nX][nPosDesc]+aRecs[nX][nPosJuros]+aRecs[nX][nPosMulta])*(aTaxa[nM]/aTaxa[oCBMOed:nAt])
		Else
			aLinBx[Len(aLinBx)][2]+=(aRecs[nX][nPosVal]-aRecs[nX][nPosDesc]+aRecs[nX][nPosJuros]+aRecs[nX][nPosMulta])*(aTaxa[nM]/aTaxa[oCBMOed:nAt])
		Endif
	Next nX
	
/*	If nValDac>0 
		Aadd(aLinBx,{"DAC",nValDac*(-1)})
	Endif*/
	If nDescGer>0 
		Aadd(aLinBx,{"DC",nDescGer*(aTaxa[nMoedDesc]/aTaxa[oCBMoed:nAt])*(-1)})
	Endif
	If nPercGer>0
		nTotBx:=0
		AEval(aLinBx,{|x| If(!(x[1]$"5"),nTotBx +=x[2],0)})
		AAdd(aLinBx,{"DC",nPercGer*nTotBx*0.01*(-1)})   // Aplica percentual de desconto
	Endif

	nTotBx:=0
	AEval(aLinBx,	{|x| nTotBx +=x[2]})
	nTotRec:=0
	AEval(aLinReceb,{|x| nTotRec += x[2]})

	oLBBx:SetArray(aLinBx)
	oLBBx:bLine := { ||{aLinBx[oLBBx:nAT][1],Transform(aLinBx[oLBBx:nAT][2],PesqPict("SE1","E1_VALOR",18,oCBMOed:nAt)) }}
	oLBBx:Refresh()

	nTotal:= Round(nTotRec-nTotBx,MsDecimais(Str(oCBMOed:nAt,1))) 
	oTotal:Picture:=PesqPict("SE1","E1_VALOR",FieldDic("E1_VALOR",SD_FSIZE,"SEL"),oCBMOed:nAt)
	oTotal:Refresh()
Endif
oGetSEL:oBrowse:Refresh()

Return

//------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³OBJRefreshºAutor  ³                    º Data ³  20/03/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Faz refresh dos objetos do Panel informado.        		  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function OBJRefresh(nPan)

If nPan==1
	oGetSEL:ForceRefresh()
	oGetSEL:oBrowse:Refresh()
Endif
If nPan==2
	oLBCli:Refresh()
Endif
If nPan==3
	oLBSE1:Refresh()
Endif

Return

/*------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FAMoedas  ºAutor  ³                    º Data ³  20/03/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Monta ListBox que contem as taxas das moedas.			  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Parametros utilizados na funcao                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ dData	- Data para buscar no SM2, caso nao informada,³
//³ nao monta taxas, somente Saldos.                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
*/
Static Function FAMoedas(dData)

Local nI 		:= 1
Local aCabMoed	:=	{}
Local aTamMoed	:=	{}
Local aCpsMoed	:=	{}
Local cLinMoed	:= ""
Local anTotRec	:= {}
Local anTotBax	:= {}
Local cTitMoed	:= ""
Local nTaxa		:= 0
Local nRec		:= 0
Local nBax		:= 0
Local lNovo		:= .F.

aCpsMoed:={"cMoeda","nTaxa","nRecebido","nBxTotMoed"}
Aadd(aCabMoed,FieldDic("EL_MOEDA",SD_FTITLE,"SEL"))
Aadd(aCabMoed,STR0046)  //"Taxas"
Aadd(aCabMoed,STR0047)  //"Recebido"
Aadd(aCabMoed,STR0048)  //"Saldo"

aTamMoed:={23,35,48,30}

If dData!=NIL						// Se a data for informada, remonta taxas das moedas
	For nI:= 1 to Len(aTaxa)
		aTaxa[nI]	:= xMoeda(1,nI,1,dData,FieldDic("M2_MOEDA"+Alltrim(Str(nI)),SD_FSIZE,"SM2"))
	Next nI
Else
	For nI:= 1 to Len(aTaxa)
		aTaxa[nI]	:= aLinMoed[nI][2]
	Next nI
Endif

anTotRec:=SomaReceb()
anTotBax:=SomaBaixa()

nI:=1
For nI := 1 To nQtMoedas
	nRec	:= anTotRec[nI]
	nBax 	:= anTotRec[nI] - anTotBax[nI]
	aLinMoed[nI]:={aNomeMoed[nI],aTaxa[nI],nRec,nBax}
Next nI

If oLBMoed==NIL
	oLBMoed	:=TwBrowse():New(013,152,000,000,,aCabMoed,aTamMoed,oDlgRecibo,,,,,,,,,,,,.F.,,.T.,,.F.,,,)
	lNovo	:=.T.
Endif

IF lNovo
	oLBMoed:SetArray(aLinMoed)
	oLBMoed:bLine 	:= { ||{aLinMoed[oLBMoed:nAT][1],;
	Transform(aLinMoed[oLBMoed:nAT][2],PesqPict("SM2","M2_MOEDA"+AllTrim(Str(oLBMoed:nAT)),FieldDic("M2_MOEDA",SD_FSIZE,"SM2"))),;
 	Transform(aLinMoed[oLBMoed:nAT][3],PesqPict("SEL","EL_VALOR",FieldDic("EL_VALOR",SD_FSIZE,"SEL"),oLBMoed:nAT)),;
	Transform(aLinMoed[oLBMoed:nAT][4],PesqPict("SEL","EL_VALOR",FieldDic("EL_VALOR",SD_FSIZE,"SEL"),oLBMoed:nAT)) }}
	oLBMoed:bLDblClick := {|| DCLBMoed()}
	oLBMoed:lHScroll:=.F.
	oLBMoed:lVScroll:=.T.
	oLBMoed:nHeight:=112
	oLBMoed:nWidth	:=358  
Else
	oLBMoed:Refresh()
Endif

Return

/*------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³SomaReceb ºAutor  ³                    º Data ³  20/03/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Soma todos os recebimentos.                       		  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function SomaReceb()

Local nX:=1
Local nPosMoed
Local nPosVal
Local anRec := Array(nQtMoedas)
Local anR 	:= Array(nQtMoedas)

aFill(anRec,0)
aFill(anR,0)

nPosMoed:=AScan(oGetSel:aHeader,{|x|Alltrim(x[2])=="EL_MOEDA"})
nPosVal	:= AScan(oGetSel:aHeader,{|x|Alltrim(x[2])=="EL_VALOR"})


For nX:=1 to LEN(oGetSel:aCols)
	if !oGetSel:aCols[nX][Len(oGetSel:aCols[nX])] 		// Se o registro nao estiver deletado
		IF Empty(oGetSel:aCols[nX][nPosMoed]) .Or. oGetSel:aCols[nX][nPosMoed] <="1"
			anRec[1] += oGetSel:aCols[nX][nPosVal]
		Else
			anRec[Val(oGetSel:aCols[nX][nPosMoed])]+=oGetSel:aCols[nX][nPosVal]
		Endif
	Endif
Next nX

Return(anRec)

/*------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³SomaBaixa ºAutor  ³                    º Data ³  20/03/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Soma valores a serem baixados.                    		  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function SomaBaixa()
Local nX:=1
Local nPosMoed
Local nPosVal
Local anBaixa 	:= Array(nQtMoedas)
Local anB		:= Array(nQtMoedas)
Local anBxDac	:= Array(nQtMoedas)
Local nMoed		:= 0

AFill(anBaixa,0)
AFill(anB,0)

nPosMoed:= AScan(aCposSE1,"E1_MOEDA")
nPosTipo:= AScan(aCposSE1,"E1_TIPO")
nPosVal	:= AScan(aCposSE1,"nBaixar")

For nX:=1 to LEN(aLinSE1)
	If aLinSE1[nX][1]== 1 // Esta Marcado
		For nMoed:=1 To nQtMoedas
			If aLinSE1[nX][nPosTipo]$"NCC"
				anBaixa[nMoed] -= aLinSE1[nX][anPosMoed[nMoed]]
			ElseIf aLinSE1[nX][nPosMotBx]=="DAC"
				// Nao deve fazer nada com os valores
			Else
				anBaixa[nMoed] 	+= aLinSE1[nX][anPosMoed[nMoed]]
				anB[nMoed]		+= aLinSE1[nX][anPosMoed[nMoed]]
			Endif
		Next nMoed
	Endif
Next nX

nTot:=0

If nDescGer>0 
	anBaixa[nMoedDesc] -= nDescGer
Endif

If nPercGer>0
	nTot:=0
	nX:=0
    AEval(anB,{|x,y| nTot += x*aTaxa[y]})

	nTot:=nTot/aTaxa[nMoedDesc]
	anBaixa[nMoedDesc] -= nPercGer*nTot*0.01
Endif

Return(anBaixa)

/*------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³SomatitBaixa ºAutor  ³                    º Data ³  20/03/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Soma valores a serem baixados sem considerar NEGATIVOS.       º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function SomaTitBaixa()
Local nX:=1
Local nPosMoed
Local nPosVal
Local anB		:= Array(nQtMoedas)
Local nMoed		:= 0

AFill(anB,0)

nPosMoed:= AScan(aCposSE1,"E1_MOEDA")
nPosTipo:= AScan(aCposSE1,"E1_TIPO")
nPosVal	:= AScan(aCposSE1,"nBaixar")

For nX:=1 to LEN(aLinSE1)
	If aLinSE1[nX][1]== 1 // Esta Marcado
		For nMoed:=1 To nQtMoedas
			If aLinSE1[nX][nPosTipo]$"NCC" .Or. aLinSE1[nX][nPosMotBx]=="DAC"
			Else
				anB[nMoed]		+= aLinSE1[nX][anPosMoed[nMoed]]
			Endif
		Next nMoed
	Endif
Next nX

Return(anB)


/*------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³SM1M80HeadºAutor  ³                    º Data ³  20/03/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Monta ListBox que contem as taxas das moedas.     		  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function SM1M80Head(c_Alias,aCpos,lMark,aCposNo)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Parametros utilizados na funcao                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ c_Alias 	- Arquivo onde buscar as informacoes.         ³
//³ aCpos 	- Campos a serem utilizados no cabecalho,     ³
//³ caso nao seja informado, cria com base no SX3.        ³
//³ aCposNo	- Campos que NAO devem aparecer na Get Dados. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Retornos											  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ aRet[1]	- aHeader a ser utilizado na GetDados.				³
//³ aRet[2]	- Array contendo campos validos.						³
//³ aRet[3]	- Array contendo cabecalho dos campos validos.	³
//³ aRet[4]	- Array contendo Tamanho dos campos validos.		³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Local aRet:= Array(4)
Local aH  := {}
Local aTam:= {}
Local aCab:= {}
Local aSeq:= {}
Local nX,nS
Local nC	:= 0
Local	__aCampos :={}    
Local __aCamposSx3 :={}

If lMark
	Aadd(__aCampos,{"nSel","nSel","","",""})
EndIf	   	

__aCamposSx3	:= FieldList(c_Alias)

For nC := 1 To Len(__aCamposSx3)
	If Ascan(aCposNo,__aCamposSx3[nC][1])==0
		Aadd(__aCampos,__aCamposSx3[nC])
	EndIf	
Next  
				
If aCpos=NIL .Or. Len(aCpos)=0
  	
	 aCpos:={}
	If lMark
		AAdd(aSeq	,"nSel")
		AADD(aCab	,"")
		AADD(aTam	,5)
	EndIf
	For nC := 1 To Len(__aCampos) 
		aAdd(aCpos, __aCampos[nC,1])
	Next nC
Else                                                      
	If lMark
		Aadd(aCpos  ,"")
		AAdd(aSeq	,"")
		AADD(aCab	,"")
		AADD(aTam	,0)
		For nX:= Len(aCpos) To 2 Step -1
			aCpos[nX]	:= aCpos[nX-1]
		Next nX
		aCpos[1]		:= "nSel"
		aSeq[1]		:= "nSel"
		aCab[1]		:= ""
		aTam[1]		:= 5
	Endif
Endif
//No caso de usar marca no list, o primeiro campo não deve ser consistido.
If lMark
	nS:=2
Else
	nS:=1
Endif
For nX:=nS to Len(aCpos) 
          // Titulo, campo, picture, tamanho, decimal, validacao,tipo  , arquivo
		AAdd(aH,{  __aCampos[NX][SD_FTITLE],  __aCampos[NX][SD_FFIELD],  __aCampos[NX][SD_FPICTURE],	__aCampos[NX][SD_FSIZE],	;
		__aCampos[NX][SD_FDECIMAL],Iif (Type("__aCampos[NX][SD_FVALID]")=="A",__aCampos[NX][SD_FVALID],.t.),	;
		__aCampos[NX][SD_FTYPE],c_Alias })
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
		//³Armazena em um array separado as sequencias do aCpos que realmente serao utilizadas,³
		//³para depois poder se referenciar aos campos.                                        ³
		//³Nao foi utilizado diretamente o aH pois esta rotina monta aHeader                   ³
		//³e Cabecalho do ListBox, e seriam posicoes distintas do Array.                       ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
		AADD(aCab,__aCampos[NX][SD_FTITLE])
		AADD(aTam,Iif( __aCampos[NX][SD_FSIZE]> len(Trim( __aCampos[NX][SD_FTITLE])),  __aCampos[NX][SD_FSIZE] *4.1, len(trim( __aCampos[NX][SD_FTITLE]))*4.1))
		
		AAdd(aSeq,__aCampos[NX][SD_FFIELD])

Next nX

aRet[1]:=aH		// aHeader
aRet[2]:=aSeq		// Array contendo somente campos validos dos que foram passados.
aRet[3]:=aCab		// Array contendo Titulo dos campos validos.
aRet[4]:=aTam		// Array contendo Tamanho dos campos validos.

Return(aRet)

/*------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³MontaGrid ºAutor  ³                    º Data ³  20/03/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Monta linhas dos Grids                           		  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function MontaGrid(c_Alias,cWhile,cCond,lMark,cCMarca,cSeek,nInd,aCpos,lRecno)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Parametros utilizados na funcao                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ c_Alias 	- Arquivo onde buscar as informacoes.         ³
//³ cWhile 	- Condicao inicial para o While.              ³
//³ cCond 	- Se .T. o registro sera inserido no aC.      ³
//³ lMark 	- Se usa Marca (somente para ListBox).        ³
//³ cCMarca - Se .T. o registro vem marcado.              ³
//³ cSeek 	- Registro inicial do while (performance).    ³
//³ nInd 	- Indice da Busca.                            ³
//³ aCpos 	- Campos utilizados (somente os validos).     ³
//³ lRecno	- Se TRUE, carregara o RECNO na penultima pos.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Retorna aC, que sera utilizado como aCols ou Linhas   ³
//³ do ListBox.											  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Local lAchou:=.F.
Local aC	:= NIL
Local nRecs
Local nS	:=1                
Local nA	:=1
Local aPesq:= {}
Local _aCampos:={}
Local aCposNo:={}
Local cTipoTit  := ""
Local nC		:= 0

DEFAULT lRecno	:=	.F.
Private nSel  :=0

If c_Alias =="SEL"
//	AAdd(aCposNo,"EL_TIPO")
	AAdd(aCposNo,"EL_FILIAL")
	AAdd(aCposNo,"EL_RECIBO")
	AAdd(aCposNo,"EL_DTDIGIT")
	AAdd(aCposNo,"EL_PREREC")
	AAdd(aCposNo,"EL_PESSOA")
	AAdd(aCposNo,"EL_VLMOED1")

ElseIf c_Alias =="SA1"
	AAdd(aCposNo,"A1_AGENRET")
	AAdd(aCposNo,"A1_PORIVA")
	AAdd(aCposNo,"A1_PORGAN")
	AAdd(aCposNo,"A1_PERCIVA")
	AAdd(aCposNo,"A1_INSCGAN")
	AAdd(aCposNo,"A1_PERCIB")
	AAdd(aCposNo,"A1_NROIB")
	AAdd(aCposNo,"A1_AGREGAN")
	AAdd(aCposNo,"A1_ACTRET")
	AAdd(aCposNo,"A1_RETIB") 
	AAdd(aCposNo,"A1_EST")
	AAdd(aCposNo,"A1_INSCR")
	AAdd(aCposNo,"A1_COMISS") 
	AAdd(aCposNo,"A1_COMEMIS")
	AAdd(aCposNo,"A1_COMBX")
	AAdd(aCposNo,"A1_TIPO") 
	If FindFunction("FWGetProduct") .And. FWGetProduct() $ "RM|UO"
		AAdd(aCposNo,"A1_CLIENTE")
		AAdd(aCposNo,"A1_FORNEC")
		AAdd(aCposNo,"A1_VEND")
	ElseIf FindFunction("FWGetProduct") .And. FWGetProduct() == "ST" 
		AAdd(aCposNo,"A1_IDENT")
	EndIf

ElseIf c_Alias =="SE1"
	AAdd(aCposNo,"E1_CODCAT")
	AAdd(aCposNo,"E1_BANCO")
	AAdd(aCposNo,"E1_AGENCIA")
	AAdd(aCposNo,"E1_CONTA")
	AAdd(aCposNo,"E1_DESCRI")
	AAdd(aCposNo,"E1_RECIBO")
	AAdd(aCposNo,"E1_ORDPAGO")
	AAdd(aCposNo,"E1_DTACRED")
EndIf

nRecs	:=	If(lRecno,2,1)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³De acordo com todos os parametros passados, monto o aC. 	³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
aC:={}
DbSelectArea(c_Alias)
DbSetOrder(nInd)
DbGotop()
DbSeek(cSeek,.F.)
While &(cWhile)
	If &(cCond)
		If lMark .And. &cCMarca
			nSel:= 1
		Else
			nSel := -1
		Endif
		lAchou:=.T.
		AAdd(aC,Array(Len(aCpos)+nRecs))
		For nA:=1 to Len(aCpos)
		   If c_Alias == "SE1" .And. aCpos[nA] == "E1_TIPO"
		      cTipoTit  := &(aCpos[nA])
		      Do Case
		         Case cTipoTit == "2"
		            aC[Len(aC)][nA]   := "FT"   
		         Case cTipoTit == "5"
		            aC[Len(aC)][nA]   := "NCC"   		            
		         Case cTipoTit == "9"
		            aC[Len(aC)][nA]   := "DOC"   		            
		      EndCase   
		   Else
			  aC[Len(aC)][nA]   := &(aCpos[nA])
		   EndIf	  
		Next
		If lRecno
			aC[Len(aC)][Len(aC[1])-1]:=(c_Alias)->(Recno())
		Endif	
		aC[Len(aC)][Len(aC[1])]:=.F.
	Endif
	
	DbSelectArea(c_Alias)
	DbSkip()
Enddo

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³Se nao encontrar nenhum registro, cria novamente em branco.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ

 If !lAchou
	aC := Array(1,Len(aCpos)+nRecs)
	If lMark
		aC[1][1] := 0
		nS:=2
	Else
		nS:=1
	Endif

	 _aCampos	:= FieldList(c_Alias)  
	For nC:=1 to Len(_aCampos)
	    If Ascan(aCposNo, _aCampos[nC,1])==0
			AAdd(aPesq,_aCampos[nC,1])
		EndIf	
	Next
	For nA:=nS to Len(aCpos)

 		If Ascan(aPesq,aCpos[nA]) > 0
			aC[Len(aC)][nA]   := CriaVar(c_Alias,aCpos[nA])
		Else
			aC[Len(aC)][nA]   := &(aCpos[nA])
		Endif
	Next
	aC[Len(aC)][Len(aC[1])]:=.F.
Endif

Return(aC)

/*------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³SM1M80LinOk ºAutor  ³                    º Data ³  20/03/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Monta ListBox que contem as taxas das moedas.     			º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Parametros utilizados na funcao                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ lTudo	- Indica se rotina esta sendo chamada pela TUDOOK() |
//³ nLinaCols - Linha do aCols a ser Validada.             		³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
*/

Function SM1M80LinOk(lTudo,nLinaCols)
Local nX3:=nI:=0
Local lRet:=.T.
Local nDataVcto:=nPosValor:=nDataEmis:=nPosPref:=nPosNum:=nPosParc:=nPosBcoDep:=nPosAgeDep:=nPosCtaDep:=nPosMoeda:=nposTpDoc := 0
n:=1
If lTudo
	n:=nLinaCols
Endif

nPosPref	:=AScan(oGetSel:aHeader,{|x|Alltrim(x[2])=="EL_SERIE"})
nPosNum		:=AScan(oGetSel:aHeader,{|x|Alltrim(x[2])=="EL_NUMERO" })
nPosParc	:=AScan(oGetSel:aHeader,{|x|Alltrim(x[2])=="EL_PARCELA"})
nPosBcoDep	:=AScan(oGetSel:aHeader,{|x|Alltrim(x[2])=="EL_BANCO"})
nPosAgeDep	:=AScan(oGetSel:aHeader,{|x|Alltrim(x[2])=="EL_AGENCIA"})
nPosCtaDep	:=AScan(oGetSel:aHeader,{|x|Alltrim(x[2])=="EL_CONTA"})
nPosTpDoc 	:=AScan(oGetSel:aHeader,{|x|Alltrim(x[2])=="EL_TIPODOC"})
nPosMoeda 	:=AScan(oGetSel:aHeader,{|x|Alltrim(x[2])=="EL_MOEDA"})
nDataVcto	:=AScan(oGetSel:aHeader,{|x|Alltrim(x[2])=="EL_VENCTO"})
nDataEmis	:=AScan(oGetSel:aHeader,{|x|Alltrim(x[2])=="EL_EMISSAO"})
nPosValor    :=AScan(oGetSel:aHeader,{|x|Alltrim(x[2])=="EL_VALOR"})  
IF !(oGetSel:aCols[oGetSel:nAt][Len(oGetSel:aCols[oGetSel:nAt])])    // Somente Linhas não Deletadas
  
	If(lRet.and. Val(ogetsel:acols[oGetSel:nAt][nPosMoeda])!=1 .And. ataxa[val(ogetsel:acols[oGetSel:nAt][nPosMoeda])]==0,leTaxa:=.T.,leTaxa:=.F.)
	If(lRet,ogetsel:acols[oGetSel:nAt][nDataVcto]=ogetsel:acols[oGetSel:nAt][nDataEmis],)
	If(lRet,oLBMoed:Refresh(),)
	If lRet
    	If Empty(ogetsel:acols[oGetSel:nAt][nPosTpDoc]) //.or. !Alltrim(ogetsel:acols[oGetSel:nAt][nPosTpDoc])$"1|2" 
  	      	lRet:=.F.
  	  	EndIf    
  	  	If Empty( ogetsel:acols[oGetSel:nAt][nPosNum])  .or.  ogetsel:acols[oGetSel:nAt][nPosValor]<=0
	  		lRet:=.F.
	    EndIf
	    If(!lRet,Alert(OemToAnsi(STR0097)),NIL)  //"Campos obrigatórios não habilitados. Verifique os campos abaixo: "
	Endif                 
	//Validar o banco dependendo do tipo de titulo
	If lRet 
		DbSelectArea("SA6")
		DbSetOrder(1)
		If oGetSel:aCols[oGetSel:nAt][nPosTpDoc] $ cCredMed+"/"+cCredInm 
			If Empty(oGetSel:aCols[oGetSel:nAt][nPosBcoDep]) .Or. Empty(oGetSel:aCols[oGetSel:nAt][nPosAgeDep]) .Or. Empty(oGetSel:aCols[oGetSel:nAt][nPosCtaDep]) //.Or. !DbSeek(oGetSel:aCols[oGetSel:nAt][nPosBcoDep]+ oGetSel:aCols[oGetSel:nAt][nPosAgeDep]+oGetSel:aCols[oGetSel:nAt][nPosCtaDep])
				Alert(OemToAnsi(STR0127))   //"BANCO/AGENCIA/CONTA nao preenchidos"             
				lRet	:=	.F.
			Endif
		Endif
	Endif	
Endif
Return(lRet)

/*------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³SM1M80TudoOk  ºAutor  ³                  º Data ³20/03/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Faz a validacao de todos os campos.               		  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function SM1M80TudoOk()
Local nI:=0
Local nK:=1
Local lRet:=.T.
Local cErrMoed:=""
Private leTaxa:=.F.

If Empty(cCliente)
	Help(2,"NUMCLI",STR0113,STR0114) //"Nao foi selecionado um cliente para o recibo"###"Selecione um cliente para efetuar a gravacao"
	lRet:=.F.
	Return (lRet)
EndIf
If Empty(dDataRef)
	Help(2,"DTEMIS",STR0115,STR0116) //"Nao foi selecionada uma data de emissao para o recibo"###"Selecione uma data para efetuar a gravacao"
	lRet:=.F.            
	Return (lRet)
EndIf
If nPanel==1
	nK:=0
	AEval(aCols,{|x| If(!x[Len(x)],nK += 1,)})
//    AEval(ogetsel:acols[oGetSel:nAt],{|x| If(!x[Len(x)],nK += 1,)})        
Endif	
   AEval(aLinMoed,{|x,y|If(x[4]<0,cErrMoed+= Getmv("MV_MOEDA"+Alltrim(STR(y)))+", ",) })
// AEval(aLinMoed,{|x,y|If(x[4]<0,cErrMoed+= "REAL"+", ",) })
cErrMoed:=Alltrim(cErrMoed)
If Len(cErrMoed)>0
	lRet:=.F.
	Alert(STR0050 + Left(cErrMoed,Len(cErrMoed)-1) + STR0051) //"Saldo em "###" insuficiente para efetuar a baixa. "
	Return(lRet)
Endif

For nI:= 1 to Len(aCols)
	lRet:=SM1M80LinOk(.T.,nI)
	If lRet .And. leTaxa
		Alert(STR0049) //"Informe todas as taxas das moedas que serão utilizadas nos Documentos."
		lRet:=.F.
		Return(lRet)
	Endif
	If !lRet
		oGetSEL:oBrowse:nAt:=nI
		oGetSEL:oBrowse:Refresh()
		oGetSEL:oBrowse:SetFocus()
		Exit
	Endif
Next nI
FaMoedas()
Return(lRet)

//------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
Function SELDelLin()

FaMoedas()

Return(.T.)

//------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
Static Function SM1M80Pagtos(nLin)
Local nI

Local nPosPref		:= AScan(aCposSE1,"E1_SERIE")
Local nPosNum 		:= AScan(aCposSE1,"E1_NUM")
Local nPosParc		:= AScan(aCposSE1,"E1_PARCELA")
Local nPosTipo		:= AScan(aCposSE1,"E1_TIPO")
Local nPosMoed		:= AScan(aCposSE1,"E1_MOEDA")
Local nPosValor		:= AScan(aCposSE1,"E1_VALOR")
Local nPosSaldo		:= AScan(aCposSE1,"E1_SALDO") 
Local nPosPessoa	:= AScan(aCposSE1,"E1_PESSOA") 
Local nPosRec		:=	0
Local cTipoTit      := ""

//Se esta marcado desmarca
If (aLinSE1[oLBSE1:nAT,1] * -1) != 1
	aLinSE1[oLBSE1:nAt,1] := aLinSE1[oLBSE1:nAT,1] * -1

	SM1M80Lock(oLBSE1:nAt,.F.)

	FaMoedas()
	RefData(4)
	Return
Endif

If !SM1M80Lock(oLBSE1:nAt,.T.)
	Return 
Endif

oPanel[3]:lReadOnly:=.T.
oPanBut:lReadOnly:=.T.

If aLinSE1[oLBSE1:nAT][nPosTipo] == "NCC"
   cTipoTit  := "5"
ElseIf aLinSE1[oLBSE1:nAT][nPosTipo] == "DOC"
   cTipoTit  := "9"
Else
   cTipoTit  := "2"
EndIf

SE1->(DbSetorder(1))
SE1->(DbSeek(xFilial("SE1")+aLinSE1[oLBSE1:nAT][nPosNum]+;
aLinSE1[oLBSE1:nAT][nPosParc]+cTipoTit+aLinSE1[oLBSE1:nAT][nPosPessoa]))

nValOrig	:= aLinSE1[oLBSE1:nAt][nPosValor]
nParciais:= aLinSE1[oLBSE1:nAt][nPosValor]-SE1->E1_SALDO

nDescont:= aLinSE1[oLBSE1:nAt][nPosDesc]
nJuros	:= aLinSE1[oLBSE1:nAt][nPosJuros]
nMulta	:= aLinSE1[oLBSE1:nAt][nPosMulta]
nValEstr:= 0
dnCorrec	:= 0
nSaldo	:= SE1->E1_SALDO-nDescont+nMulta+nJuros
nValRec	:= aLinSE1[oLBSE1:nAt][nPosBx] +nMulta-nDescont+nJuros
nMotBx  := AScan(aMotBx,{|x| Substr(x,1,3)==aLinSE1[oLBSE1:nAt][nPosMotBx]})
cMotBx  := aDescMotBx[iif(nMotBx>0,nMotBx,1)]
oMotBx:Refresh()

If Empty(SE1->E1_MOEDA) .or. Val(SE1->E1_MOEDA) <= 1
	cM:="1"
Else
	cM:=Alltrim(SE1->E1_MOEDA)
Endif
cMoedOri:=GetMv("MV_MOEDA" + cM)
nI:=1
For nI := 1 To nQtMoedas
	aLinBaixa[nI]:={GetMV("MV_MOEDA"+Alltrim(Str(nI))),aLinSE1[oLBSE1:nAt][anPosMoed[nI]]}
Next nI

If nValRec==0
	nValRec:=nSaldo
	aLinBaixa[Val(cM)][2]:=nSaldo
Endif

oLBBaixa:SetArray(aLinBaixa)
oLBBaixa:bLine	:= { || {aLinBaixa[oLBBaixa:nAT][1],;
Transform(aLinBaixa[oLBBaixa:nAT][2],PesqPict("SE1","E1_VALOR",18,oLBBaixa:nAT)) }}
oLBBaixa:Refresh()

cPictTit:=PesqPict("SE1","E1_VALOR",FieldDic("E1_VALOR",SD_FSIZE,"SE1"),aLinSE1[oLBSE1:nAT][nPosMoed])

oDescont:Picture:=cPictTit
oMulta:Picture:=cPictTit
oJuros:Picture:=cPictTit
oValRec:Picture:=cPictTit
oValOrig:Picture:=cPictTit
oSaldo:Picture:=cPictTit
oParciais:Picture:=cPictTit

oDescont:Refresh()
oMulta:Refresh()
oJuros:Refresh()
oValRec:Refresh()
oValOrig:Refresh()
oSaldo:Refresh()
oMoedOri:Refresh()
oParciais:Refresh()

oPPagto:Show()
oLbBaixa:SetFocus()
Return

//------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
Static Function FAPagtoAtu()

nSaldo	:= SE1->E1_SALDO-nDescont+nMulta+nJuros
AEval(aLinBaixa,{|x,y| If(y==Val(SE1->E1_MOEDA),x[2]:=nSaldo,x[2]:=0)})

oLBBaixa:bLine	:= { || {aLinBaixa[oLBBaixa:nAT][1],;
Transform(aLinBaixa[oLBBaixa:nAT][2],PesqPict("SE1","E1_VALOR",18,oLBBaixa:nAT)) }}
oLBBaixa:Refresh()

oDescont:Refresh()
oMulta:Refresh()
oJuros:Refresh()
oSaldo:Refresh()

nValRec:=Round(nSaldo,MsDecimais(SE1->E1_MOEDA))
oValRec:Refresh()

Return
//------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
Static Function DCLBMoed()
Local nPosCpo
Local nPosCpo1
Local lRet:=.T.
If oLBMoed:nAT > 1
	nPosCpo:=Ascan(aCposSE1,"nBxMoeda" + Alltrim(Str(oLBMoed:nAT)))
	nPosCpo1:=Ascan(aCposSE1,"E1_MOEDA")
	AEval(aLinSE1,{|x| If(x[1]==1 .And. (x[nPosCpo1]==oLBMoed:nAT .Or. x[nPosCpo]>0),lRet:=.F.,) })
   If !lRet
		Alert(STR0063)
   Else
		lEditCell(@aLinMoed,oLBMoed,PesqPict("SM2","M2_MOEDA"+AllTrim(Str(oLBMoed:nAT)),9),2)

	Endif
Endif
oLBMoed:SetFocus()
FAMoedas()
Return
//------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
Static Function DCLBBaixa()
Local nX:=1
Local lAdiant:=.f. // (aLinSE1[oLBSE1:nAt][AScan(aCposSE1,"E1_TIPO")]$"RA /NCC" .And. aLinSE1[oLBSE1:nAt][AScan(aCposSE1,"E1_MOEDA")] != oLBBaixa:nAT)
If !lAdiant
	lEditCell(@aLinBaixa,oLBBaixa,PesqPict("SE1","E1_VALOR",FieldDic("E1_VALOR",SD_FPICTURE,"SE1"),oLBBaixa:nAt),2)
EndIf
nValRec:=0
cMoedTit:=Iif(Empty(SE1->E1_MOEDA) .or. VAL(SE1->E1_MOEDA) <= 1,"1",SE1->E1_MOEDA)
For nX:=1 to nQtMoedas
	If aLinMoed[Val(cMoedTit)][2]>0 .And. aLinMoed[nX][2]>0
		nValRec += aLinBaixa[nX][2]*(aLinMoed[nX][2]/aLinMoed[Val(cMoedTit)][2])
	Endif
Next nX
nValRec:=Round(nValRec,MsDecimais(cMoedTit))
oValRec:Refresh()
oLBBaixa:SetFocus()
Return
//------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
Static Function SM1M80BaixaOK()

Local nX:=0
Local nPosTpSE1	:=	0                  
Local nI		:= 0

Sm1m80MotBx()
// cMotBxSE1:=Substr(aMotBx[oMotBx:nAt],01,03)
cMotBxSE1:="NOR"

nI:=0
for nI:=1 to nQtMoedas
	&("nPosBx" + Alltrim(Str(nI))) := Ascan(aCposSE1,"nBxMoeda" + Alltrim(Str(nI)))
Next nI
nPosBx :=	Ascan(aCposSE1,"nBaixar")
nPosTpSE1:=(AScan(aCposSE1,"E1_TIPO"))
nX:=1
For nX:=1 To nQtMoedas
	If !(aLinSE1[oLBSE1:nAt][nPosTpSE1]$"NCC") .And. ;
		Round(aLinBaixa[nX][2],MsDecimais(Str(nX,1))) > Round(aLinMoed[nX][4],MsDecimais(Str(nX,1)))
		Alert(STR0050 + aLinMoed[nX][1] + STR0051) //"Saldo em "###" insuficiente para efetuar a baixa. "
		Return .F.
	Endif
	If aLinBaixa[nX][2]>0 .and. aTaxa[nX]<=0
		Alert(STR0052) //"Informe todas as taxas das moedas que serão utilizadas nas Baixas."
		Return .F.
	Endif
Next nX

cMoedTit:=Iif(Empty(SE1->E1_MOEDA) .or.  Val(SE1->E1_MOEDA) <= 1,"1",SE1->E1_MOEDA)
nDec:= GetMV("MV_CENT" +  Alltrim(cMoedTit) )
If Round(nValRec,nDec)>Round(nSaldo,nDec)
	Alert(STR0053) //"Valor Recebido não pode ser maior que o saldo a receber."
	Return .F.
Endif
If nValRec==0
	Alert(STR0054) //"Valor Recebido deve ser maior que zero."
	Return .F.
Endif

nX:=1
For nX:=1 To nQtMoedas
	nBx:=&("nPosBx" + Alltrim(Str(nX)))
	aLinSE1[oLBSE1:nAt][nBx]	:= aLinBaixa[nX][2]
Next nX

aLinSE1[oLBSE1:nAt][nPosDesc]	:= nDescont
aLinSE1[oLBSE1:nAt][nPosJuros]	:= nJuros
aLinSE1[oLBSE1:nAt][nPosMulta]	:= nMulta
aLinSE1[oLBSE1:nAt][nPosBx]	:= nValRec-nMulta+nDescont-nJuros
aLinSE1[oLBSE1:nAt][nPosMotBx]	:= cMotBxSE1
If nValRec>0
	aLinSE1[oLBSE1:nAt,1] := 1
Endif

oLBSE1:Refresh()
RefData(4)
oPanBut:lReadOnly		:=.F.
oPanel[3]:lReadOnly	:=.F.
FaMoedas()
oPPagto:Hide()
oGetSel:oBrowse:SetFocus()
Return .T.

//------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
Static Function SM1M80Unlock()
Local nI:=1
For nI:=1 To Len(aRLocks)
	SE1->(MsRUnlock(aRlocks[nI]))
Next nI
aRLocks:={}
Return

//---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
Static Function Sm1M80AtuCli()

cNome		:= Posicione("SA1",1,cCliente,"A1_NOME")
cCGC		:= SA1->A1_CGC
cTel		:= SA1->A1_FONE
RefData(2)
Return(.T.)

//---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
Static Function SM1M80Salvar()
Local nX:=nI:=1
Local aCposHead:= {}
Local aCpBx:={}
Local lGerNCC:=.F.
Local aBaixas:={}
Local nTot := 0
  
Local nPosTpDoc		:= AScan(oGetSel:aHeader,{|x|Alltrim(x[2])=="EL_TIPODOC"})
Local nPosPrefixo	:= AScan(oGetSel:aHeader,{|x|Alltrim(x[2])=="EL_SERIE"})
Local nPosNumero	:= AScan(oGetSel:aHeader,{|x|Alltrim(x[2])=="EL_NUMERO"})
Local nPosParcela	:= AScan(oGetSel:aHeader,{|x|Alltrim(x[2])=="EL_PARCELA"})
Local nPosDtVcto	:= AScan(oGetSel:aHeader,{|x|Alltrim(x[2])=="EL_DTVCTO"})

Local nPosCred	:= AScan(oGetSel:aHeader,{|x|Alltrim(x[2])=="EL_TPCRED"})
Local nPosPref	:= AScan(aCposSE1,"E1_SERIE")
Local nPosNum	:= AScan(aCposSE1,"E1_NUM")
Local nPosParc	:= AScan(aCposSE1,"E1_PARCELA")
Local nPosTp	:= AScan(aCposSE1,"E1_TIPO")
Local nPosValBx := AScan(aCposSE1,"nBaixar")
Local nPosDesc  := AScan(aCposSE1,"nDescSE1")
Local nPosMoed  := AScan(aCposSE1,"E1_MOEDA")
Local nPosValor := AScan(aCposSE1,"E1_VALOR")
Local nPosPessoa:= AScan(aCposSE1,"E1_PESSOA")
Local nDesc		:= 0
Local nDescRat	:= 0
Local nDias, dBase,aFeriados
Local nVlrLiq   := 0
Local cTipoTit  := ""
Local nX		:= 0
Local nI		:= 0

If nPanel!=4
	Return .F.
EndIf

AAdd(aCposHead,{"EL_RECIBO",cRecibo})
AAdd(aCposHead,{"EL_DTDIGIT",dDataBase()})
AAdd(aCposHead,{"EL_PESSOA",cCliente})

If !(SM1M80TudoOk())
	Return
Endif

Refdata(nPanel)

If nTotal > 0
    //"O valor a baixar é menor que o valor recebido. Confirma geração de "###"/s do saldo pendente ? "###"Saldo"
	lGerNCC:=MsgYesNo(STR0055+ "  NCC  "+STR0056,STR0048)
	If !lGerNCC
		Return
	EndIf
Endif

If nDescGer >0
	nDesc:=nDescGer*nMoedDesc
	nDescRat:=0
	// Totaliza valor das baixas em moeda 1
	anTotBx:=SomaTitBaixa()
	For nX := 1 to Len(anTotBx)
		nTot += anTotBx[nX]*aTaxa[nX]
	Next nX                                                    
	// Faz rateio do desconto geral, por item.
	AEval(aLinSE1,{|x| nDescRat:= iif (x[1]==1 .And. !(x[nPosTp]$"NCC") .And. !(x[nPosMotBx]=="DAC"),((x[nPosValBx]/(nTot/aTaxa[Val(x[nPosMoed])]))*(nDescGer*(aTaxa[nMoedDesc]/aTaxa[Val(x[nPosMoed])]))),0),x[nPosDesc]+=nDescRat,nDesc -= nDescRat*(aTaxa[Val(x[nPosMoed])]/aTaxa[nMoedDesc])})
Endif
If nPercGer >0
	nDescRat:=0
	// Faz rateio do desconto por item.
	AEval(aLinSE1,{|x| nDescRat:= iif (x[1]==1 .And. !(x[nPosTp]$"NCC") .And. !(x[nPosMotBx]=="DAC"),(nPercGer*x[nPosValBx]*0.01),0),x[nPosDesc]+=nDescRat})
Endif

// verifica se o numero do recibo ja foi utilizado (e nao eh pre-recibo) antes do inicio da transacao de gravacao
If SEL->( dbSeek(xFilial("SEL")+cRecibo) )//   .or. !MayIUseCode( "SEL"+cRecibo )          // Parametro
	Help(2,"EXISTNUM",STR0111,STR0112) //"Este numero de recibo ja existe"###"Selecione outro numero"
	Return
EndIf

Begin Transaction

DbSelectArea("SEL")
SEL->(DbSetOrder(1)) //EL_RECIBO+EL_TIPODOC+EL_PREFIXO+EL_NUMERO+EL_PARCELA+EL_TIPO
SA1->(DbSeek(xFilial("SA1")+cCliente))  // Posiciona SA1

For nX:=1 to Len(oGetSel:aCols)  //Titulos usados para a baixa 
	If	SEL->(DbSeek(xFilial("SEL")+cRecibo+	oGetSel:aCols[nX][nPosTpDoc]+oGetSel:aCols[nX][nPosPrefixo]+;
		oGetSel:aCols[nX][nPosNumero]+oGetSel:aCols[nX][nPosParcela]))
		RecLock("SEL",.F.)
		If oGetSel:aCols[nX][Len(oGetSel:aCols[nX])]
			DbDelete()
		Else
			nI:=1
			For nI:=1 to Len(aCposHead)
				If(FieldPos(aCposHead[nI][1])>0,FieldPut(FieldPos(ALLTRIM(aCposHead[nI][1])),aCposHead[nI][2]),)
			Next nI
			FaGrv(aCposSEL,oGetSel:aCols[nX])
			SEL->EL_VLMOED1	:=SEL->EL_VALOR*aTaxa[Val(SEL->EL_MOEDA)]
			SEL->EL_TIPO	:=SEL->EL_TIPODOC
		EndIf
		MsUnlock()
	Else
		If oGetSel:aCols[nX][Len(oGetSel:aCols[nX])]
			nX+=1
			Loop
		Endif
		RecLock("SEL",.T.)
		nI:=1
		For nI:=1 to Len(aCposHead)			//Grava os campos do SEL
			If (FieldPos(aCposHead[nI][1])>0,FieldPut(FieldPos(ALLTRIM(aCposHead[nI][1])),aCposHead[nI][2]),)
		Next nI
		SEL->EL_FILIAL := xFilial("SEL")
		FaGrv(oGetSel:aHeader,oGetSel:aCols[nX])
		SEL->EL_VLMOED1	:= SEL->EL_VALOR*aTaxa[Val(SEL->EL_MOEDA)]
		If cPaisLoc == "ARG"
		   Do Case
		      Case SEL->EL_TIPODOC=="1"
                 SEL->EL_TIPO  := "9"    //Dinheiro 		      
		      Case SEL->EL_TIPODOC=="2"
                 SEL->EL_TIPO  := "A"    //Transferencia
		      Case SEL->EL_TIPODOC=="6"
                 SEL->EL_TIPO  := "B"    //RS - SUSS
		      Case SEL->EL_TIPODOC=="7"
                 SEL->EL_TIPO  := "C"    //RI - Retencao IVA
		      Case SEL->EL_TIPODOC=="8"
                 SEL->EL_TIPO  := "D"    //RB - Retencao Ingr.Brutos
		      Case SEL->EL_TIPODOC=="9"
                 SEL->EL_TIPO  := "E"    //RG - Retencao Ganancias
		      OtherWise		      		      		      		      
                 SEL->EL_TIPO  := SEL->EL_TIPODOC		      
		   EndCase      
		Else
		   SEL->EL_TIPO	:= IIf(SEL->EL_TIPODOC=="1","9",IIf(SEL->EL_TIPODOC=="2","A",SEL->EL_TIPODOC))
		EndIf   
		MsUnlock()               
	EndIf
	If oGetSel:aCols[nX][nPosTpDoc] $ cCredMed  //Cheque ou Letra

		//+-------------------------------------------------------------------------------------+
		//¦ Gerar registro no SE1 se sao cheques ou pagtos sem movimentação imediata.    ¦
		//+-------------------------------------------------------------------------------------+
		SE1->(DbSetOrder(2))
		If SE1->(DbSeek(xFilial("SE1")+cCliente+SEL->EL_SERIE+SEL->EL_NUMERO+;
			SEL->EL_PARCELA+SEL->EL_TIPODOC))
			RecLock("SE1",.F.)
		Else
			RecLock("SE1",.T.)
		Endif
		SE1->E1_FILIAL 	:= xFilial("SE1")
		SE1->E1_RECIBO 	:= SEL->EL_RECIBO
		SE1->E1_SERIE  	:= SEL->EL_SERIE
		SE1->E1_NUM    	:= SEL->EL_NUMERO
		SE1->E1_PARCELA	:= SEL->EL_PARCELA
		SE1->E1_TIPO   	:= SEL->EL_TIPODOC
		SE1->E1_BANCO  	:= SEL->EL_BANCO
		SE1->E1_AGENCIA	:= SEL->EL_AGENCIA
		SE1->E1_CONTA  	:= SEL->EL_CONTA
		SE1->E1_EMISSAO	:= dDataRef
		SE1->E1_VENCREA	:= DATAVALIDA(SEL->EL_VENCTO, POSICIONE("SA1",1,SEL->EL_PESSOA,"A1_VENCIM"))
		SE1->E1_VENCTO 	:= SEL->EL_VENCTO
		SE1->E1_VENCORI	:= SE1->E1_VENCTO
		SE1->E1_MOEDA  	:= SEL->EL_MOEDA
		SE1->E1_PESSOA	:= SEL->EL_PESSOA
		SE1->E1_VALOR  	:= SEL->EL_VALOR
		SE1->E1_SALDO  	:= SEL->EL_VALOR
		SE1->E1_VLCRUZ 	:= SEL->EL_VLMOED1
		SE1->E1_NOME		:= SA1->A1_NOME 
		SE1->E1_DTDIGIT	:= dDataBase()		
		SE1->E1_FILORIG	:= cFilAnt
		SE1->E1_FLUXO		:= "1" //"Sim"
		If oGetSel:aCols[nX][nPosCred]$"1|2"
			SE1->E1_SALDO       :=0
			SE1->E1_RECIBO      :=cRecibo
			SE1->E1_DTACRED     :=If(oGetSel:aCols[nX][nPosCred]=="1",dDatabase(),DataValida(SEL->EL_VENCTO, POSICIONE("SA1",1,SEL->EL_PESSOA,"A1_VENCIM")))
		EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Calculo para o tempo de Clearing, o tempo de Clearing esta³
		//³sendo calculado somente com dias uteis corridos.          ³
		//³Se o Tempo for de mais de uma semana, coloco uma data de  ³
		//³aqui a dez anos assim tem que ser acreditado manualmente. ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		
		If oGetSel:aCols[nX][nPosCred] == "1"
			SE1->E1_DTACRED:=dDatabase()
		ElseIf oGetSel:aCols[nX][nPosCred] == "2"
			SE1->E1_DTACRED:=DataValida(SEL->EL_VENCTO, POSICIONE("SA1",1,SEL->EL_PESSOA,"A1_VENCIM"))
		ElseIf oGetSel:aCols[nX][nPosCred] == "3"
			SE1->E1_DTACRED:=  SE1->E1_VENCREA
		EndIf
		SE1->E1_VLCRUZ := SEL->EL_VLMOED1
	    SE1->E1_STATUS  := If(SE1->E1_SALDO>0," ","1")
		MsUnLock()
	Endif
	If oGetSel:aCols[nX][nPosCred]$"1|2" .Or. oGetSel:aCols[nX][nPosTpDoc] $ cCredInm  //Dinheiro ou Transferencia
		FaGrvSE5(2,oGetSel:aCols[nX][nPosCred])
	EndIf
Next nX

nX:=1

SE1->(DbSetOrder(1))								
aSort(aLinSE1,,,{|x,y| x[1]>y[1]})			// Organiza aLinSE1 para que os marcados venham primeiro.
For nX:=1 to Len(aLinSE1)                  //Gravacao dos titulos a receber selecionados
	If aLinSE1[nX][1]!=1                   //que estao sendo baixados
		Exit
	Endif
	
	If aLinSE1[nX][nPosTP] == "NCC"
	   cTipoTit  := "5"
	ElseIf aLinSE1[nX][nPosTP] == "DOC"
	   cTipoTit  := "9"	
	Else
	   cTipoTit  := "2"	
	EndIf
	If SE1->(DbSeek(xFilial("SE1")+aLinSE1[nX][nPosNum]+aLinSE1[nX][nPosParc]+cTipoTit+aLinSE1[nX][nPosPessoa]+aLinSE1[nX][nPosPref]))
		RecLock("SE1",.F.)
		E1_SALDO	:=SE1->E1_SALDO-aLinSE1[nX][nPosValBx]
		E1_RECIBO	:=cRecibo
		E1_DTACRED	:=dDataRef
	    SE1->E1_STATUS  := If(SE1->E1_SALDO>0," ","1")
        MsUnlock()
		
		FaGrvSE5(1)
	   	RecLock("SE5",.F.)                                              	   	                                                                                               
	   	nVlrLiq         := aLinSE1[nX][nPosValBx]-aLinSE1[nX][nPosDesc]	   	
		SE5->E5_VALBCO	:= xMoeda(nVlrLiq,Val(SE1->E1_MOEDA),Max(Val(SA6->A6_MOEDA),1),,,aTaxa[Val(SE1->E1_MOEDA)],aTaxa[Max(Val(SA6->A6_MOEDA),1)])	   	
		SE5->E5_VALPAG	:= xMoeda(nVlrLiq,Val(SE1->E1_MOEDA),1,,,aTaxa[Val(SE1->E1_MOEDA)])
		SE5->E5_DESC	:= aLinSE1[nX][nPosDesc]	   	
		MsUnlock()	
	Endif
	DbSelectArea("SEL")
	RecLock("SEL",.T.)
	EL_FILIAL 	:= xFilial("SEL")
	EL_TIPODOC  := Space(FieldDic("EL_TIPODOC",SD_FSIZE,"SEL"))
	EL_SERIE    := SE1->E1_SERIE
	EL_NUMERO   := SE1->E1_NUM
	EL_PARCELA  := SE1->E1_PARCELA
	EL_TIPO   	:= SE1->E1_TIPO
	EL_EMISSAO  := SE1->E1_EMISSAO
	EL_DTDIGIT  := dDataBase()
	EL_VENCTO	:= SE1->E1_VENCREA
	EL_MOEDA    := SE1->E1_MOEDA
	EL_VALOR    := aLinSE1[nX][nPosValBx]-aLinSE1[nX][nPosDesc]
	EL_VLMOED1 	:= Round(EL_VALOR*aTaxa[Val(SE1->E1_MOEDA)],MsDecimais("1"))	
	EL_PESSOA 	:= SE1->E1_PESSOA
	EL_RECIBO 	:= cRecibo       
	EL_DESCONT 	:= aLinSE1[nX][nPosDesc]
	MsUnlock()
Next nX

If lGerNCC
	lGerNCC:=.F.
	cParc:=" "
	While SE1->(DbSeek(xFilial("SE1")+"REC"+cRecibo+cParc+cDocCred))
		cParc:=Soma1(cParc)
	Enddo

	//-- Registro no SEL
	RecLock("SEL",.T.)
	SEL->EL_FILIAL 	:= xFilial("SEL")
	SEL->EL_TIPODOC 	:= cDocCred
	SEL->EL_SERIE	  	:= "REC"
	SEL->EL_NUMERO   	:= cRecibo
	SEL->EL_PARCELA  	:= cParc
	SEL->EL_TIPO   	 	:= cDocCred
	SEL->EL_EMISSAO  	:= dDataRef
	SEL->EL_VENCTO  	:= dDataRef
	SEL->EL_MOEDA    	:= Str(oCBMoed:nAt,1)
	SEL->EL_VLMOED1  	:= nTotal*aTaxa[Val(SEL->EL_MOEDA)]
	SEL->EL_VALOR    	:= nTotal
	SEL->EL_PESSOA  	:= cCliente
	SEL->EL_RECIBO 	 	:= cRecibo
	MsUnlock()

	//-- Registro no SE1
	RecLock("SE1",.T.)
	SE1->E1_FILIAL 	:= xFilial("SE1")
	SE1->E1_SERIE	  	:= "REC"
	SE1->E1_NUM			:= cRecibo
	SE1->E1_PARCELA		:= cParc
	SE1->E1_TIPO     	:= cDocCred  //NCC
	SE1->E1_EMISSAO  	:= dDataRef
	SE1->E1_VENCTO  	:= dDataRef
	SE1->E1_VENCORI		:= SE1->E1_VENCTO
	SE1->E1_VENCREA 	:= DataValida(dDataRef, POSICIONE("SA1",1,cCliente,"A1_VENCIM"))    
	SE1->E1_MOEDA   	:= Str(oCBMoed:nAt,1)
	SE1->E1_VLCRUZ  	:= nTotal*aTaxa[oCBMoed:nAt]
	SE1->E1_VALOR   	:= nTotal
	SE1->E1_SALDO   	:= nTotal
	SE1->E1_PESSOA	 	:= cCliente
	SE1->E1_RECIBO  	:= cRecibo
	SE1->E1_NOME		:= SA1->A1_NOME
   SE1->E1_STATUS		:= If(SE1->E1_SALDO>0," ","1")  
	SE1->E1_DTDIGIT	:= dDataBase()    
	SE1->E1_FILORIG	:= cFilAnt
	SE1->E1_FLUXO		:= "1" //"Sim"
	MsUnlock()

EndIf
If __lSX8
   ConfirmSx8()
Else
   RollBackSx8()
EndIf

lCancel:=.F.
oDlgRecibo:End()
End Transaction

//Destrava os registros que tenham ficado travados
SM1M80Unlock()

dbSelectArea("SEL")
dbSetOrder(1)  

Return

//---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
Static Function FaGrv(aCampos,aLinha)
Local nI:=1

For nI:=1 To Len(aCampos)
	If (FieldPos(aCampos[nI][2])>0,FieldPut(FieldPos(ALLTRIM(aCampos[nI][2])),aLinha[nI]),)
Next nI
Return
//---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
Static Function FaGrvSE5(nTipo,cTpCred)
Local lAdiantamento:=.F.
Local nTxMoeda := 0
Private aBaixas:= {}


If nTipo==1                     //Titulos baixados
	lAdiantamento := .F.
	nDescont	:=0
	nJuros		:=0
	nMulta		:=0
	nValRec		:=0

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Taxa da moeda: calcula segundo valores do titulo SE1         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nTxMoeda := Round( SE1->E1_VLCRUZ/SE1->E1_VALOR ,MsDecimais(SE1->E1_MOEDA)) //FieldDic("M2_MOEDA"+AllTrim(SE1->E1_MOEDA),SD_FSIZE,"SM2")) 
	If Val(SE1->E1_MOEDA)>1 .And. nTxMoeda>0
		nCM		:=Round(SE1->E1_VALOR*aTaxa[Val(SE1->E1_MOEDA)]-SE1->E1_VALOR*nTxMoeda,MsDecimais("1"))
	Else
		nCM		:=0
	Endif
	nValToler	:=0
	cBanco		:= SE1->E1_BANCO
	cAgencia	:= SE1->E1_AGENCIA
	cConta		:= SE1->E1_CONTA
	nValEstrang	:=0
	dBaixa  	:= SE1->E1_DTACRED
	cMotBx		:= "NOR"
	cHist070	:=STR0057 + cRecibo //"Valor recebido por Recibo "

// Grava movimentacao no SE5	

	dbSelectArea("SA6")
	SA6->( dbSeek(xFilial("SA6")+cBanco+cAgencia+cConta) )
	dbSelectArea("SE5")
	RecLock("SE5",.T.)
		SE5->E5_FILIAL 	:= xFilial("SE5")
		SE5->E5_DATA		:= Ddatabase()
		SE5->E5_CODCAT		:= SE1->E1_CODCAT
		SE5->E5_BANCO		:= cBanco
		SE5->E5_AGENCIA	:= cAgencia
		SE5->E5_CONTA		:= cConta
		SE5->E5_RECPAG		:= "R"
		SE5->E5_NUM			:= SE1->E1_NUM
		SE5->E5_PARCELA	:= SE1->E1_PARCELA
		SE5->E5_TIPO 		:= SE1->E1_TIPO
		SE5->E5_PESSOA		:= SE1->E1_PESSOA
		SE5->E5_HISTORI	:= cHist070
		SE5->E5_JUROS		:= nJuros
		SE5->E5_VALPAG		:= xMoeda(SE1->E1_VALOR,Val(SE1->E1_MOEDA),1,,,aTaxa[Val(SE1->E1_MOEDA)])
		SE5->E5_VALBCO		:= xMoeda(SE1->E1_VALOR,Val(SE1->E1_MOEDA),Max(Val(SA6->A6_MOEDA),1),,,aTaxa[Val(SE1->E1_MOEDA)],aTaxa[Max(Val(SA6->A6_MOEDA),1)])		
		SE5->E5_DTDIGIT	:= dDataBase()
		SE5->E5_SERIE		:= SE1->E1_SERIE
		SE5->E5_ORDREC		:= SE1->E1_RECIBO
		SE5->E5_MOVBCO		:="2"
		SE5->E5_FILORIG 	:= SE1->E1_FILORIG
		SE5->E5_FLUXO		:= "1" //"Sim"
		SE5->E5_DTCRED  	:= Ddatabase()
	MsUnlock()
		
	dbSelectArea("SE1")
	nSalvRec	:= SE1->(RecNo())
	cNum	  	:= SE1->E1_NUM
	cPrefixo	:= SE1->E1_SERIE
	cParcela	:= SE1->E1_PARCELA
	cCliente	:= SE1->E1_PESSOA

	cTipo   	:= ""

ElseIf nTipo==2                     //Titulos usados para a baixa 
		
	SE5->(DbSetOrder(3))			//E5_BANCO+E5_AGENCIA+E5_CONTA+E5_PREFIXO+E5_NUMERO+E5_PARCELA+E5_TIPO+DtoS(E5_DATA)
	IF !(SE5->(DbSeek(xFilial("SE5")+	SEL->EL_BANCO+SEL->EL_AGENCIA+SEL->EL_CONTA+;
		SEL->EL_SERIE+SEL->EL_NUMERO+SEL->EL_PARCELA+SEL->EL_TIPODOC+Dtos(SEL->EL_VENCTO))))
		RecLock("SE5",.T.)
	Else
		Return
	Endif
	SA6->(DbSetOrder(1))
	SA6->(DbSeek(xFilial("SA6")+SEL->(EL_BANCO+EL_AGENCIA+EL_CONTA)))
//	RecLock("SE5",.T.)
		SE5->E5_FILIAL 	:= xFilial("SE5")
		SE5->E5_RECPAG		:= "R"
		SE5->E5_HISTORI	:= STR0057+cRecibo //"Valor recebido por Recibo "
		SE5->E5_DTDIGIT	:= dDataBase()
		SE5->E5_DATA		:= IIf(cTpCred=="1",dDatabase(),SEL->EL_VENCTO)	// 1-Imediato  2-Vencimento
		SE5->E5_SERIE		:= SEL->EL_SERIE
		SE5->E5_NUM    	:= SEL->EL_NUMERO
		SE5->E5_PARCELA	:= SEL->EL_PARCELA
		SE5->E5_PESSOA		:= SEL->EL_PESSOA
 		SE5->E5_ORDREC		:= cRecibo
		SE5->E5_VALBCO		:= xMoeda(SEL->EL_VALOR,Val(SEL->EL_MOEDA),Max(VAL(SA6->A6_MOEDA),1),,,aTaxa[Val(SEL->EL_MOEDA)],aTaxa[Max(Val(SA6->A6_MOEDA),1)])		
		SE5->E5_VALPAG		:= xMoeda(SEL->EL_VALOR,Val(SEL->EL_MOEDA),1,,,aTaxa[Val(SEL->EL_MOEDA)])
		SE5->E5_BANCO		:= SEL->EL_BANCO
		SE5->E5_AGENCIA	:= SEL->EL_AGENCIA
		SE5->E5_CONTA		:= SEL->EL_CONTA
		SE5->E5_TIPO		:= IIf(SEL->EL_TIPODOC=="1","9",IIf(SEL->EL_TIPODOC=="2","A",SEL->EL_TIPODOC))		
		SE5->E5_FILORIG	:= cFilAnt
		SE5->E5_FLUXO		:= "1" //"Sim"
		SE5->E5_DTCRED  	:= IIf(cTpCred=="1",dDatabase(),SEL->EL_VENCTO)
	MsUnlock()
	nValToler	:=0
	cBanco		:= SEL->EL_BANCO
	cAgencia	:= SEL->EL_AGENCIA
	cConta		:= SEL->EL_CONTA
	If SEL->EL_TPCRED == "1"
		dBaixa := dDataBase()
	Else
		dBaixa := SEL->EL_VENCTO
	Endif					
	cHist070:=STR0057 + cRecibo //"Valor recebido por Recibo "
	IF !EMPTY(SEL->EL_BANCO) //.And. MovBcoBx(cMotBx, .T.) .and. !lAdiantamento 
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Atualizar Saldo Banc rio	    ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		RecLock("SE5",.F.)
		SE5->E5_MOVBCO	:="1"
		MsUnlock()
		SmAtuSalBco(cBanco,cAgencia,cConta,dBaixa,SE5->E5_VALBCO,"+")
	EndIf		
Endif
Return

//---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
Static Function SM1M80Cancel()

SM1M80Unlock()
oDlgRecibo:End()
dbSelectArea("SEL")
dbSetOrder(1)  

Return

//--------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------

Static Function SM1M80Lock(nPos,lLock)
Local nPosRec	:=	0
Local lRet	:=	.T.
If aLinSE1[nPos,Len(aLinSE1[1])-1] <> Nil
	If lLock
		SE1->(DbGoTo(aLinSE1[nPos,Len(aLinSE1[1])-1]))
		If SE1->(MsRLock(RECNO()))
			AAdd(aRLocks,SE1->(RECNO()))
		Else
			Alert(OemToAnsi(STR0073)) //"El registro esta en uso por otra estacion"
			lRet	:=	.F.	
		Endif
	Else
		SE1->(DbGoTo(aLinSE1[nPos,Len(aLinSE1[1])-1]))
		SE1->(MsRUnlock(RECNO()))
		nPosRec	:=	AScan(aRLocks,SE1->(RECNO()))
		ADel(aRLocks,nPosRec)
		ASize(aRLocks,Len(aRLocks)-1)	
	Endif
EndIf	

Return lRet

//------------------------------------------------------------------------------------------------------------------------------------------------------
Static Function SM1M80Sugerir()

Local nPosPref	:= AScan(aCposSE1,"E1_SERIE")
Local nPosNum 	:= AScan(aCposSE1,"E1_NUM")
Local nPosParc	:= AScan(aCposSE1,"E1_PARCELA")
Local nPosTipo	:= AScan(aCposSE1,"E1_TIPO")
Local nPosValor	:= AScan(aCposSE1,"E1_VALOR")
Local nPosMotBx	:= AScan(aCposSE1,"cMotBxSE1")
Local nMoedaTit := 1
Local cTipoTit  := ""
Local nJ		:= 0

nPosBx :=	Ascan(aCposSE1,"nBaixar")

SE1->(DbSetorder(1))
For nJ:=1 to Len(aLinSE1)

	If aLinSE1[nJ][nPosTipo] == "NCC"
	   cTipoTit  := "5"	
	ElseIf aLinSE1[nJ][nPosTipo] == "DOC"
	   cTipoTit  := "9"	
	Else
	   cTipoTit  := "2"
	EndIf
	SE1->(DbSeek(xFilial("SE1")+aLinSE1[nJ][nPosPref]+aLinSE1[nJ][nPosNum]+;
	aLinSE1[nJ][nPosParc]+cTipoTit))
	If !SM1M80Lock(nJ,.T.)
		nJ++
		Loop
	Endif
	nValOrig	:= aLinSE1[nJ][nPosValor]
	nParciais	:= aLinSE1[nJ][nPosValor]-SE1->E1_SALDO
	
	nDescont	:= aLinSE1[nJ][nPosDesc]
	nJuros		:= aLinSE1[nJ][nPosJuros]
	nMulta		:= aLinSE1[nJ][nPosMulta]
	nValEstr	:= 0
	dnCorrec	:= 0
	nSaldo		:= SE1->E1_SALDO-nDescont+nMulta+nJuros
	nValRec		:= nSaldo

	nBx:=Ascan(aCposSE1,"nBxMoeda" + Alltrim(SE1->E1_MOEDA))
	
	nMoedaTit  := Max(Val(SE1->E1_MOEDA),1)
	If aLinMoed[nMoedaTit][4] >= nValRec-nMulta+nDescont-nJuros .Or. aLinSE1[nj][nPosTipo]$"NCC"
		aLinSE1[nJ][nBx]		  :=nValRec
		aLinSE1[nJ][nPosDesc]	  :=nDescont
		aLinSE1[nJ][nPosJuros]	  :=nJuros
		aLinSE1[nJ][nPosMulta]	  :=nMulta
		aLinSE1[nJ][nPosBx]	  :=nValRec-nMulta+nDescont-nJuros
		aLinSE1[nJ][nPosMotBx] 	:= "NOR"
		If aLinSE1[nJ][nPosTipo]$"NCC"
			aLinMoed[nMoedaTit][4]+=nValRec-nMulta+nDescont-nJuros
		Else
			aLinMoed[nMoedaTit][4]-=nValRec-nMulta+nDescont-nJuros
		Endif
		If nValRec>0
			aLinSE1[nJ,1] := 1
		Endif
    Endif
Next nJ
oLbSE1:Refresh()
FaMoedas()	
Return

//------------------------------------------------------------------------------------//
Static Function SM1M80Desconto()
oPanel[3]:lReadOnly:=.T.
oPanBut:lReadOnly:=.T.
oCBMoed1:nAt:=nMoedDesc
oPDesc:Show()
Return

//------------------------------------------------------------------------------------//
Static Function SM1M080OKDesc()
Local anTotBx
Local nX		:= 0

If aTaxa[nMoedDesc]<=0
	Alert(STR0052) //"Informe todas as taxas das moedas que serão utilizadas nas Baixas."
	Return .F.
Endif

// Para poder fazer a validação do valor do desconto, transformo o valor 
// total de baixas para a moeda em que o desconto foi dado, depois faco a comparacao.
nTot:=0
nX:=0
If nDescTot > 0
	anTotBx:=SomaBaixa()
	For nX := 1 to Len(anTotBx)
		nTot += anTotBx[nX]*aTaxa[nX]
	Next nX
	nTot:=nTot/aTaxa[nMoedDesc]
	If nDescTot > nTot 
		Alert(STR0096)  //"Valor do desconto não pode ser maior que o valor a baixar."
		Return .F.
	Endif
EndIf 

nDescGer:=nDescTot
nPercGer:=nPercDesc
oPDesc:Hide()
FaMoedas()
oPanBut:lReadOnly:=.F.
oPanel[3]:lReadOnly:=.F.
Return

//------------------------------------------------------------------------------------//
Function Sm1m80MotBx()
If oMotBx:nAt>1
	nDescont:= aLinSE1[oLBSE1:nAt][nPosDesc]
	nJuros	:= aLinSE1[oLBSE1:nAt][nPosJuros]
	nMulta	:= aLinSE1[oLBSE1:nAt][nPosMulta]
	oDescont:Disable()
	oMulta:Disable()
	oJuros:Disable()
	FAPagtoAtu()
Else
	oDescont:Enable()
	oMulta:Enable()
	oJuros:Enable()
Endif
Return

//------------------------------------------------------------------------------------//
Function Sm1m080When(cCampo)
Local nPosTpDoc 	:=	Ascan(aHeader,{|x| x[2] == "EL_TIPODOC"})
Local nPosTpCred	:=	Ascan(aHeader,{|x| Alltrim(x[2]) == "EL_TPCRED"})
Local lRet	:=	.T.

If cCampo == "TPCRED"
	If Empty(aCols[n][nPosTpCred])
		MsgAlert(OemToAnsi(STR0061))  //"Por favor preencha o campo de 'Tipo de documento' primeiro"
		lRet	:=	.F.
	ElseIf	!(aCols[n][nPosTpDoc] $ cCredMed)
		MsgAlert(OemToAnsi(STR0062))  //"Este campo esta disponivel apenas para documentos de credito diferido"
		lRet	:=	.F.
		If (aCols[n][nPosTpDoc] $ cCredInm) 
		    //Imediato
			aCols[n][nPosTpCred]	:=	"1"
		ElseIf cPaisLoc == "ARG"          
			//Fiscal
			aCols[n][nPosTpCred]	:=	"4"
		Endif
	Endif
Endif	

Return lRet
