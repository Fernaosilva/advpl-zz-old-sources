#include "PROTHEUS.CH"
#INCLUDE "PLSA001.ch"
#include "PLSMGER.CH"
#include "PLSMGER2.CH"
#include "PLSMCCR.CH"   

STATIC oEnchoice
STATIC oBrwPro
STATIC aAutFor   := {}
STATIC lBAU		 := .F.
STATIC aDelItens := {}
STATIC __lExec	 := .F.

#define __aCdCri032 {"540",STR0001}   //"Erro controlado SIGAPLS."
#define __aCdCri089 {"055",STR0002}   //"A Data/Hora autorizada e diferente da Data/Hora apresentada/cobrada pela operadora destino."
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ PLSA001A ³ Autor ³ Everton M. Fernandes	³ Data ³ 20.02.13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Cadastro de Reembolso                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PLSA001A
LOCAL cFiltroBOW := ""
//Legendas do protocolo.
PRIVATE aCdCores  := {  { 'BR_LARANJA'		,STR0164			},; //"Solicitado (PORTAL)"
						{ 'BR_AMARELO'		,STR0149			},; //"Protocolado"
                        { 'BR_AZUL' 		,STR0150 			},; //"Em analise"
                        { 'BR_BRANCO' 		,STR0151			},; //"Deferido"
                        { 'BR_CINZA' 		,STR0152			},; //"Indeferido"
                        { 'BR_VIOLETA'		,STR0153			},; //"Em digitação"
                        { 'BR_VERDE'		,STR0154			},; //"Lib. financeiro"
                        { 'BR_MARRON' 		,STR0155			},; //"Não lib. financeiro"
                        { 'BR_VERMELHO'		,STR0156 			},; //"Glosado"
                        { 'BR_PRETO ' 		,STR0157 			}}  //"Auditoria"


PRIVATE aCores    := {	{ 'BOW_STATUS = "0"' ,aCdCores[1,1] },;//vermelho
							{ 'BOW_STATUS = "1"' ,aCdCores[2,1] },;//vermelho
							{ 'BOW_STATUS = "2"'	,aCdCores[3,1] },;//azul
							{ 'BOW_STATUS = "3"'	,aCdCores[4,1] },;//amarelo
							{ 'BOW_STATUS = "4"'	,aCdCores[5,1] },;//azul
							{ 'BOW_STATUS = "5"'	,aCdCores[6,1] },;//amarelo
							{ 'BOW_STATUS = "6"'	,aCdCores[7,1] },;//azul
							{ 'BOW_STATUS = "7"'	,aCdCores[8,1] },;//amarelo
							{ 'BOW_STATUS = "8"'	,aCdCores[9,1] },;//amarelo
							{ 'BOW_STATUS = "9"'	,aCdCores[10,1] }} //verde

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define o cabecalho da tela de atualizacoes                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
PRIVATE aRotina   := { 	{ STR0109    	  , 'AxPesqui' , 0 , 1 },; //'Pesquisar'
							{ STR0110     , 'PLBOWMOV' , 0 , 2	},; //'Visualizar'
							{ STR0111     , 'PLBOWMOV' , 0 , 3	},; //'Incluir'
							{ STR0118     , 'PLBOWMOV' , 0 , 4	},; //'Alterar'
							{ STR0112     , 'PLBOWMOV' , 0 , 5	},;// 'Excluir'
							{ STR0119	  , 'PLBOWHIS("BOW",BOW->BOW_PROTOC)' , 0 ,2 	},; //'Historico'
							{ STR0158	  , 'PL001ALeg' , 0 , 6	},; //'Legenda'
							{ STR0120	  , 'TIPRELAT()' , 0 , 2	},; // 'Imp. Protocolo'
							{ STR0170	  , 'PLSGERAUT()' , 0 , 3	}}//"Gerar aut. Reemb."

PRIVATE cFilter	  := ""

If PLSALIASEXI("BOW") .AND. PLSALIASEXI("BOX")
	AjustaSX3()
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ P.E. utilizado para adicionar novas opcoes ao menu           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If ExistBlock("PLBOWBTADD")
		aBtAdd := ExecBlock("PLBOWBTADD",.F.,.F.,{aRotina})
		If ValType(aBtAdd) == "A"
			AEval(aBtAdd,{|x| AAdd(aRotina,x)})
		EndIf
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Carrega criticas padroes												 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	PLBOWCarCr()
	BCS->(dbSetOrder(1))
	If !BCS->(MsSeek(xFilial("BCS")+PLSINTPAD()+"04"))
		Help("",1,"PLBOW012")
		Return
	Endif

	If ExistBlock("PL001FIL")
		cFiltroBOW := Execblock("PL001FIL", .f., .f.)
	Endif

	If Valtype(cFiltroBOW) == "U"
		cFiltroBOW := ""
	Endif

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Endereca a funcao de BROWSE                                              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	BOW->(DbSetOrder(1))
	BOW->(DbGoTop())
	BOW->(mBrowse(006,001,022,075,"BOW",,,,,,aCores,,,,,   ,,,cFiltroBOW))
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Fim da Rotina Principal                                                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Else
	MsgAlert("As tabelas BOW e BOX não foram criadas. Execute o UPDPLSB0!")
EndIf
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ PLBOWMOV ³ Autor ³ Everton M. Fernandes	³ Data ³ 20.02.13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Movimentacao do Cadastro de Reembolso                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function PLBOWMOV(cAlias,nReg,nOpc,cBenef,cCodInte,cCodEmp,cMatric,cTipreg,cDigito)

//Leganda
STATIC aLgCores 	:= {{ 'BR_VERDE'	,"Autorizada" },; //'Autorizada'
						{ 'BR_VERMELHO'	,"Nao autorizada" }} //'Nao Autorizada'

LOCAL aCores    := { { 'BOW_STATUS = "1"',aLgCores[1,1] },;
						{ 'BOW_STATUS = "2"',aLgCores[2,1] }}

LOCAL aArea 	:= GetArea()
Local I__f := 0
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Variaveis...                                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local nOpca		:= 0
LOCAL oDlg		:= Nil
Local aPosObj	:= {}
Local aObjects	:= {}
Local aSize		:= {}
Local aInfo		:= {}
Local aRetorno	:= {}
Local aColsB1N   := {}
Local aHeadB1N   := {}
Local aVtTbB1N   := {}
LOCAL bOK		:= {|| nOpca := 1,Iif(PBOWVld(oEnchoice,nOpc),(PBOWFinal(oEnchoice,nOpc, oBrwPro:aCols, aHeadB1N),oDlg:End()),NIL)}
LOCAL bCancel	:= {|| nOpca := 2,oDlg:End(), RollBackSX8()}
LOCAL aValReem	:= {}
LOCAL aButtons	:= {}
LOCAL oFontNum	:= Nil
LOCAL oFontAutor:= Nil
LOCAL oFontTit	:= Nil
LOCAL lValidVis := .T.
LOCAL lDtPagto 	:= GETNEWPAR("MV_PLSDTPG",.F.)
LOCAL bFilPE	:= ""
LOCAL nI
LOCAL nCount
LOCAL nTotItens := 0
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Variaveis Tipo 01                                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

PRIVATE oSay		:= Nil
PRIVATE cCadastro	:= STR0003  //"Autorização de reembolso"
DEFAULT cBenef		:=	""
DEFAULT cCodInte	:=	""
DEFAULT cCodEmp		:=	""
DEFAULT cMatric		:=	""
DEFAULT cTipreg		:=	""
DEFAULT cDigito		:=	""
Private cTlmkReem	:=""
Private cCodTab := GETNEWPAR("MV_PLSTBPD","01")
DEFINE FONT oFontAutor NAME "Arial" SIZE 000,-012 BOLD
aAutFor  := {}

Aadd(aButtons, {"MotGlo" ,{|| VISMOTEXC()},  "Mot. Glosa"})
Aadd(aButtons, {"ExcItem",{|| PLSEXITRE()},"Glosar Item"})
SetKey(VK_F2,{|| PLSEXITRE()})
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta aCols e aHeader...                                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nOpc == K_Incluir
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Validacoes iniciais														 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	BAU->(DbSetOrder(1))
	If ! BAU->(MsSeek(xFilial("BAU")+GetMV("MV_PLSRDAG")))
		Help("",1,"PLBOWBOW")
		Return
	Endif

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Valida calendario pagto...                                               ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aRetAux := PLSXVLDCAL(dDataBase,PLSINTPAD(),.T.,"","",Nil,Nil,IIf(lDtPagto,.T.,Nil))
	If ! aRetAux[1]
		Return
	Endif
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Enchoice 		                                                         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Copy "BOW" TO Memory Blank
	If !Empty(AllTrim(cBenef))
		SX3->(DbSetOrder(2))
		SX3->(MsSeek("BOW_USUARI"))
		M->BOW_USUARI := cBenef
		If Eval(&(" { || "+AllTrim(SX3->X3_VALID)+" }")) .And. Eval(&(" { || "+AllTrim(SX3->X3_VLDUSER)+" }"))
			RunTrigger(1)
		Endif
	EndIf

	If !Empty(AllTrim(cCodInte))
		M->BOW_OPEUSR := cCodInte
	Endif

	If !Empty(AllTrim(cCodEmp))
		M->BOW_CODEMP := cCodEmp
	Endif


	If !Empty(AllTrim(cMatric))
		M->BOW_MATRIC := cMatric
	Endif


	If !Empty(AllTrim(cTipreg))
		M->BOW_TIPREG := cTipreg
	Endif


	If !Empty(AllTrim(cDigito))
		M->BOW_DIGITO := cDigito
	Endif

Else

	Copy "BOW" TO Memory

	cOpeMov    := BOW->BOW_OPEMOV
	cAnoAut    := BOW->BOW_ANOAUT
	cMesAut    := BOW->BOW_MESAUT
	cNumAut    := BOW->BOW_NUMAUT
	cChave     := BOW->(BOW_OPEUSR+BOW_CODLDP+BOW_CODPEG+BOW_NUMAUT+BOW_ORIMOV)


	If nOpc <> K_Incluir
		lValidVis := .F.
	Endif

	PLSA090USR(BOW->(BOW_OPEUSR+BOW_CODEMP+BOW_MATRIC+BOW_TIPREG+BOW_DIGITO),Date()/*BOW->BOW_DATPRO*/,/*BOW->BOW_HORPRO*/,"BOW",.F.,;
	nil,nil,nil,nil,nil,nil,nil,nil,nil,;
	nil,nil,nil,lValidVis,Iif(nOpc == K_Incluir,.T.,.F.))

	If nOpc == K_Incluir
		PLSA090RDA(BOW->BOW_OPERDA,BOW->BOW_CODRDA,"1",/*BOW->BOW_DATPRO*/,;
		BOW->(BOW_OPEUSR+BOW_CODEMP+BOW_MATRIC+BOW_TIPREG),;
		BOW->BOW_LOCATE,BOW->BOW_CODESP,"BOW",.F.)
	Endif

	BDS->(DbSetOrder(1))
	If BDS->(MsSeek(xFilial("BDS")+BOW->(BOW_OPEMOV+BOW_ANOAUT+BOW_MESAUT+BOW_NUMAUT+"1")))
		While ! BDS->(Eof()) .And. BDS->(BDS_FILIAL+BDS_OPEMOV+BDS_ANOAUT+BDS_MESAUT+BDS_NUMAUT+BDS_ORIGEM) == ;
			xFilial("BDS")+BOW->(BOW_OPEMOV+BOW_ANOAUT+BOW_MESAUT+BOW_NUMAUT+"1")

			aadd(aAutFor,{.F.,BDS->BDS_CODPAD,BDS->BDS_CODPRO,BDS->BDS_OPEMOV,BDS->BDS_ANOAUT,BDS->BDS_MESAUT,;
			BDS->BDS_NUMAUT,BDS->(Recno()),BDS->BDS_OPESIS,BDS->BDS_DATA,BDS->BDS_HORA,,,Iif( BDS->(FieldPos("BDS_SEQUEN")) > 0,BDS->BDS_SEQUEN,"BOW")})
			BDS->(DbSkip())
		Enddo
	Endif

Endif

If PLSALIASEX("B1N")
	Store Header "B1N" to aHeadB1N for .T. 
	    
	If nOpc == K_Incluir
	   Store COLS Blank "B1N" TO aColsB1N FROM aHeadB1N
	Else
		B1N->(dbSetOrder(2)) //B1N_FILIAL+B1N_PROTOC+B1N_SEQUEN -> Alterado a Ordem para sempre ordenar pela Sequencia que foi digitado.
		If B1N->(MsSeek(xFilial("B1N")+M->BOW_PROTOC))
		   Store COLS "B1N" TO aColsB1N FROM aHeadB1N VETTRAB aVtTbB1N While B1N->(B1N_FILIAL+B1N_PROTOC) == xFilial("BOW")+BOW->(BOW_PROTOC)
		Else
	      Store COLS Blank "B1N" TO aColsB1N FROM aHeadB1N
	   	EndIf
	EndIf
EndIf

aSize := MsAdvSize()
//AAdd( aObjects, { 001, Iif(nOpc == K_Incluir,000,020) , .T., .F.,.F. } )
AAdd( aObjects, { 001, 000, .T., .F.,.F. } )
AAdd( aObjects, { 001, 000, .T., .T.,.F. } )
AAdd( aObjects, { 001, 000, .T., .T.,.T. } )

aInfo := { aSize[1],aSize[2],aSize[3],aSize[4], 5, 5 }
aPosObj := MsObjSize( aInfo, aObjects )

aPosObj[1][2]+=15
aPosObj[2][2]+=15
aPosObj[3][2]+=15                                                            
aPosObj[3][3]-=15

DEFINE MSDIALOG oDlg TITLE STR0004 FROM aSize[7],0 To aSize[6],aSize[5] OF GetWndDefault() Pixel //"Reembolso"

DEFINE FONT oFont NAME "Arial" SIZE 0,-11 BOLD

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Monta Enchoice...                                                        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oEnchoice := MsMGet():New(cAlias,nReg,nOpc,,,,,aPosObj[2],,,,,,oDlg,,,.F.)
	
	nLinSoma := 15
	oDlgSay  := oDlg
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Carrego o aDadRda da RDA generica										 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	PLSDADRDA(M->BOW_OPERDA,M->BOW_CODRDA,"1",dDataBase,Subs(M->BOW_LOCATE,1,3),M->BOW_CODESP)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Novo Reembolso															 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If PLSALIASEX("B14")
		oFolder := TFolder():New(aPosObj[3,1],aPosObj[3,2],{"Eventos"},{""},oDlg,,,,.T.,.F.,aPosObj[3,3],aPosObj[3,4])  
			
		oBrwPro := TPLSBrw():New(2,2,aPosObj[3,3]-6,aPosObj[3,4]-15,nil  ,oFolder:aDialogs[01],nil, nil ,nil ,nil   ,nil, .T.   ,nil  ,.T.   ,nil   ,aHeadB1N,aColsB1N,.F.,"B1N",IIf(nOpc = K_Excluir,K_Visualizar,nOpc),"Eventos do Reembolso",nil,nil,nil,aVtTbB1N,"VldCmpRec()",,nil,,NIL,,,NIL ) 

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ obriga o usuario a digitar um motivo de exclusa do item do protocolo
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙÄÄÄÄÄÄÄÄÄÄÄÄ¿
		If !M->BOW_STATUS $ "0,1,2"
			oBrwPro:oBrowse:lDelete := .F.
			oBrwPro:lAddLine        := .F.
		EndIf
	EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ativa o Dialogo...                                                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ACTIVATE MSDIALOG oDlg ON INIT Eval({ || EnchoiceBar(oDlg,bOK,bCancel,.F.,aButtons)  })
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Busca retorno contido no aRetorno...                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nOpca == K_OK
	
	If PLSALIASEX("B14")
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Quando o protocolo for excluido, os dados de itens glosados gravados 
		//³ na tabela B14 são excluidos					
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If nOpc == K_Excluir
			B14->(dbSetOrder(1))
			If B14->(dbSeek(xFilial("B14")+BOW->BOW_PROTOC))
				B14->( RecLock("B14",.F.) )
				B14->( dbDelete() )
				B14->( MsUnLock() )
			EndIf
		EndIf
		
		For nI := 1 To Len(oBrwPro:acols)
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ grava os dados dos itens excluidos                                       ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If oBrwPro:acols[nI][GdFieldPos("B1N_IMGSTA",oBrwPro:aheader)] == "DISABLE"
				
				For nCount := 1 To Len(aDelItens)
					If oBrwPro:acols[nI][GdFieldPos("B1N_CODPRO",oBrwPro:aHeader)]  == aDelItens[nCount][2]
						
						cSequen := NextNumero("B14",1,"B14_SEQUEN",.T., "000001") 
						
						Begin Transaction
					    	
					    	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³ Se existir registro relacionado ao item, exclui e grava o novo item      ³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					    	dbSelectArea("B14")
						   	B14->(dbSetOrder(1))
							If B14->(dbSeek(xFilial("B14")+BOW->BOW_PROTOC + oBrwPro:acols[nI][GdFieldPos("B1N_CODPRO",oBrwPro:aHeader)]))
								B14->( RecLock("B14",.F.) )
								B14->( dbDelete() )
								B14->( MsUnLock() )
							EndIf 
					    
					      	B14->(RecLock("B14",.T.))
							B14->B14_FILIAL	  := xFilial("B14")
							B14->B14_SEQUEN 	  := cSequen
							B14->B14_MATRIC	  := BOW->BOW_USUARI	
							B14->B14_CDPROT	  := BOW->BOW_PROTOC
							B14->B14_CODUSR	  := PLSRtCdUsr()
							B14->B14_NOMUSR  	  := usrRetName(PLSRtCdUsr())
							B14->B14_DATA	  	  := DATE()
							B14->B14_CODPRO	  := aDelItens[nCount][2]
							B14->B14_DESPRO	  := ALLTRIM(Posicione("BR8",3,xFilial("BR8")+aDelItens[nCount][2],"BR8_DESCRI"))
							B14->B14_MOTIVO	  := aDelItens[nCount][1]
							B14->(MsUnLock())
						End Transaction

						EXIT
					EndIf
				Next
		    Else	
			   
			   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Se o item não estiver mais glosado e existir registro na B14			  ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			   	B14->(dbSetOrder(1))
				If B14->(dbSeek(xFilial("B14")+BOW->BOW_PROTOC + oBrwPro:acols[nI][GdFieldPos("B1N_CODPRO",oBrwPro:aHeader)]))
					B14->( RecLock("B14",.F.) )
					B14->( dbDelete() )
					B14->( MsUnLock() )
				EndIf 
		    EndIf	
		    
		    If !oBrwPro:acols[nI][len(oBrwPro:acols[nI])]
		    	nTotItens += oBrwPro:acols[nI][GdFieldPos("B1N_VLRAPR",oBrwPro:aheader)] * oBrwPro:acols[nI][GdFieldPos("B1N_QTDPRO",oBrwPro:aheader)]
		    EndIf
		Next
	  
		If BOW->(FieldPos("BOW_VLRREE")) > 0 
			//atualiza o valor total apresentado ao incluir novos itens pelo remote.
			BOW->(RecLock('BOW',.F.))
				BOW->BOW_VLRAPR := nTotItens
				
				If M->BOW_STATUS == "1"
					BOW->BOW_VLRREE := 0
				EndIf
			BOW->( MsUnlock() )
		EndIf
	EndIf
	
	If nOpc == K_Incluir
		ABOWFinal()
	EndIf
Endif

//Limpa o array dos itens excluidos.
aDelItens := {}
nTotItens := 0

SET KEY VK_F2 TO
SET KEY VK_F5 TO
SET KEY VK_F6 TO
SET KEY VK_F7 TO
SET KEY VK_F8 TO
SET KEY VK_F9 TO
SET KEY VK_F10 TO
SET KEY VK_F11 TO
SET KEY VK_F12 TO

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³PlsBOWRel ³ Autor ³ Everton M. Fernandes	³ Data ³ 20.02.13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Inicializadores padroes								   	       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PLSABOWRel(cField)
	LOCAL uRet

	If cField == "BOW_CODESP"
		uRet := If(Inclui,Posicione("BAX",1,xFilial("BAX")+GetMV("MV_PLSRDAG")+PLSINTPAD()+SUBS(M->BOW_LOCATE,1,3),"BAX_CODESP"),BOW->BOW_CODESP)
	Endif

	If cField == "BOW_DESESP"
		uRet := If(Inclui,Posicione("BAQ",1,xFilial("BAQ")+PLSINTPAD()+M->BOW_CODESP,"BAQ_DESCRI"),BOW->BOW_DESESP)
	Endif

Return uRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³PlsBOWRel ³ Autor ³ Everton M. Fernandes	³ Data ³ 20.02.13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ validacoes de campos padrao								  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSBOWVLD(cField)
	LOCAL lRet := .T.

	If cField == "BOW_CODRDA"
		lRet := PLSA090RDA(M->BOW_OPERDA,M->BOW_CODRDA,"1",Date(),M->BOW_USUARI,"","","BOW")
	Endif

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ PBOWVld ³ Autor ³ Everton M. Fernandes	³ Data ³ 20.02.13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Funcao para validar os dados do protocolo				  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PBOWVld(oEncAut,nOpc)
LOCAL lRet 		:= .T.
LOCAL lAviso		:= .F.
LOCAL nI			:= 0
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ VERIFICA CAMPOS OBRIGATÓRIOS   												 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If  !( Obrigatorio(oEncAut:aGets,oEncAut:aTela) )
	lRet := .F.
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Executa rotina generica de gravacao...                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lRet
	If nOpc == K_Excluir
		cOpeProt := PLSINTPAD()
		If !Empty(AllTrim(BOW->BOW_NUMAUT))
			MsgAlert( STR0121 + BOW_OPEUSR+BOW_CODLDP+BOW_CODPEG+BOW_NUMAUT+BOW_ORIMOV) //"Este protocolo está vinculado à guia "
			lRet := .F.
		EndIf

	ElseIf nOpc == K_Alterar
		
		//Permite mudar para "Em analise" apenas se o status anterior for "Protocolado"
		If M->BOW_STATUS == '2'
			If !BOW->BOW_STATUS $ '1,2,3,4'
				Help("",1,"PLBOW016")
				lRet := .F.
			EndIf
			//Valida a gravavaçao da observação
			
			If BOW->(FieldPos("BOW_MOTIND")) > 0	
				If lRet .AND. BOW->BOW_STATUS $ '4' .AND. EMPTY(M->BOW_MOTIND)
					Help("",1,"PLBOW015")
					lRet:= .F.
				EndIf
			Else
				
				If lRet .AND. BOW->BOW_STATUS $ '3,4' .AND. AllTrim(M->BOW_OBS) == ""
					Help("",1,"PLBOW015")
					lRet:= .F.
				EndIf
			EndIf
		EndIf

		//Permite mudar para "Em analise" apenas se o status anterior for "Protocolado"
		If lRet .AND. M->BOW_STATUS $ '3,4'
			If !BOW->BOW_STATUS $ '1,2' .AND. BOW->BOW_STATUS <> M->BOW_STATUS
				Help("",1,"PLBOW016")
				lRet := .F.
			EndIf
			//Valida a gravavaçao da observação
			
			If BOW->(FieldPos("BOW_MOTIND")) > 0	
			
				If lRet .AND. M->BOW_STATUS $ '4' .AND. EMPTY(M->BOW_MOTIND)
					Help("",1,"PLBOW015")
					lRet:= .F.
				EndIf
			Else
				
				If lRet .AND. M->BOW_STATUS $ '3,4'
					If !BOW->BOW_STATUS $ '2' .AND. BOW->BOW_STATUS <> M->BOW_STATUS
						Help("",1,"PLBOW016")
						lRet := .F.
					EndIf
				EndIf
			EndIf
		EndIf

		//Não permite selecionar as demais opções
		If lRet .AND. !(M->BOW_STATUS $ '0,1,2,3,4')
			Help("",1,"PLBOW016")
			lRet := .F.
		EndIf
		
		If PLSALIASEX("B1N") .AND. lRet
			If !Empty(oBrwPro:FieldGet("B1N_CODPRO",1))
				For nI := 1 To Len(oBrwPro:aCols)
					If oBrwPro:FieldGet("B1N_USOCON",nI) == "1" .AND. Empty(oBrwPro:FieldGet("B1N_SEQMED",nI))
					
						oBrwPro:FieldPut("B1N_UNICON",  PRetRecMed(M->BOW_USUARI,oBrwPro:FieldGet("B1N_CODPAD",nI), oBrwPro:FieldGet("B1N_CODPRO",nI),.T.) ,nI)
						If EMPTY(oBrwPro:FieldGet("B1N_CODREC",nI)) .OR. EMPTY(oBrwPro:FieldGet("B1N_CODMED",nI)) .OR. EMPTY(oBrwPro:FieldGet("B1N_SEQMED",nI))
							If M->BOW_STATUS $ "2,3,5,6,7"
								Help("",1,"PLBOW017")
								lRet := .F.
								Exit
							EndIf
						EndIf
					EndIf
					If oBrwPro:FieldGet("B1N_CODPRO",nI) ==	oBrwPro:FieldGet("B1N_PROORI",nI) .AND. Empty(oBrwPro:FieldGet("B1N_SEQMED",nI))
						lAviso := .T.						
					EndIf
				Next nI
			EndIf
			
			If lAviso .AND. lRet
				
				If M->BOW_STATUS == '3'
					If !MsgYesNo(STR0173) //"Existem despesas informadas pelo benefeficario sem a mudança de código realizada, deseja continuar?"
						lRet := .F.
					EndIf
				EndIf
			EndIf
		EndIf
	Endif
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim da Rotina...                                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ PBOWFinal ³ Autor ³ Everton M. Fernandes	³ Data ³ 20.02.13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Funcao que confirma uma autorizacao retornando o seu numero³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PBOWFinal(oEncAut,nOpc, aColsIte, aHeadIte)
LOCAL nI
LOCAL aRetFun
LOCAL nFor

LOCAL aDadUsr   := PLSGETUSR()
LOCAL lRet 		:= .T.

LOCAL aCodProcs := {}
LOCAL lGerSenha := .T. //por enquanto o reembolso sempre gera senha
LOCAL cSenhaPLS	:= ""
LOCAL cCampo		:= ""
LOCAL lDtPagto  := GETNEWPAR("MV_PLSDTPG",.F.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ VERIFICA CAMPOS OBRIGATÓRIOS   												 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If  !( Obrigatorio(oEncAut:aGets,oEncAut:aTela) )
	lRet := .F.
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Executa rotina generica de gravacao...                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lRet
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Grava																	 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Begin Transaction
	If nOpc == K_Incluir
		//Varre os campos da tabela e preenche com os dados digitados
		dbSelectArea("SX3")
		SX3->(dbSetOrder(1))
		If SX3->(DbSeek('BOW'))

			BOW->(RecLock('BOW',.T.))

			While !SX3->(EOF()) .AND. SX3->X3_ARQUIVO =='BOW'

				If SX3->X3_CAMPO == "BOW_FILIAL"
					BOW->BOW_FILIAL := xFilial("BOW")
				ElseIf SX3->X3_CAMPO == "BOW_OPEMOV"
					BOW->BOW_OPEMOV := PLSINTPAD()
				ElseIf SX3->X3_CAMPO == "BOW_EMPMOV"
					BOW->BOW_EMPMOV := cNumEmp
				ElseIf SX3->X3_CAMPO == "BOW_OPEUSR"
					BOW->BOW_OPEUSR := M->BOW_OPEUSR
				ElseIf X3Uso(SX3->X3_USADO)
					&("BOW->"+SX3->X3_CAMPO) := &("M->"+SX3->X3_CAMPO)
				EndIf

				SX3->(DbSkip())
			EndDo

			//Gera a senha do protocolo
			cSenhaPLS := PLSSenAut(Date())
			BOW->BOW_SENHA := cSenhaPLS

			//Confirma o Num do Protocolo como usado no SXE
			ConfirmSX8()

			BOW->( MsUnlock() )
			
			If PLSALIASEX("B1N")
			
				PlsGrvIte(nOpc, aColsIte, aHeadIte)
			EndIf
		EndIf

	ElseIf nOpc == K_Excluir
		cOpeProt := PLSINTPAD()
		If AllTrim(BOW->BOW_NUMAUT) == ""

			DbSelectArea("BOX")
			BOX->(DbSetOrder(1))

			If BOX->(DbSeek(xFilial("BOX") + cOpeProt + BOW->BOW_PROTOC))
				While !BOX->(Eof()) .And. BOX->(BOX_FILIAL+BOX_CODOPE+BOX_PROTOC) == ;
					BOW->(BOW_FILIAL+BOW_OPEMOV+BOW_PROTOC)

					BOX->(RecLock('BOX',.F.))
					BOX->(DbDelete())
					BOX->(DbSkip())
					BOX->( MsUnlock() )
				EndDo
			EndIf

			BOW->(RecLock('BOW',.F.))
			BOW->(DbDelete())
			BOW->( MsUnlock() )
			
			If PLSALIASEX("B1N")
				PlsGrvIte(nOpc, aColsIte, aHeadIte)
			EndIf
		Else
			MsgAlert( STR0121 + BOW_OPEUSR+BOW_CODLDP+BOW_CODPEG+BOW_NUMAUT+BOW_ORIMOV) //"Este protocolo está vinculado à guia "
			lRet := .F.
		EndIf

	ElseIf nOpc == K_Alterar

		//Permite mudar para "Em analise" apenas se o status anterior for "Protocolado"
		If M->BOW_STATUS == '2'
			If !BOW->BOW_STATUS $ '1,2,3,4'
				Help("",1,"PLBOW016")
				lRet := .F.
			EndIf
			//Valida a gravavaçao da observação
			If BOW->(FieldPos("BOW_MOTIND")) > 0	
			
				If lRet .AND. BOW->BOW_STATUS $ '4' .AND. EMPTY(M->BOW_MOTIND)
					Help("",1,"PLBOW015")
					lRet:= .F.
				EndIf
			Else

				If lRet .AND. BOW->BOW_STATUS $ '3,4' .AND. AllTrim(M->BOW_OBS) == ""
					Help("",1,"PLBOW015")
					lRet:= .F.
				EndIf
			EndIf
		EndIf

		//Permite mudar para "Em analise" apenas se o status anterior for "Protocolado"
		If lRet .AND. M->BOW_STATUS $ '3,4'
			If !BOW->BOW_STATUS $ '1,2' .AND. BOW->BOW_STATUS <> M->BOW_STATUS
				Help("",1,"PLBOW016")
				lRet := .F.
			EndIf
			//Valida a gravavaçao da observação
			If lRet .AND. M->BOW_STATUS $ '4' .AND. EMPTY(M->BOW_MOTIND)
				Help("",1,"PLBOW015")
				lRet:= .F.
			EndIf
		EndIf

		//Não permite selecionar as demais opções
		If lRet .AND. !(M->BOW_STATUS $ '0,1,2,3,4')
			Help("",1,"PLBOW016")
			lRet := .F.
		EndIf

		//Grava a alteração
		If lRet
			
			If BOW->(FieldPos("BOW_MOTIND")) > 0	
				BOW->(RecLock('BOW',.F.))
				If M->BOW_STATUS $ "4"
					BOW->BOW_MOTIND := M->BOW_MOTIND
				Else
					BOW->BOW_MOTIND := ""
				EndIf
				
				BOW->BOW_OBS := M->BOW_OBS
				BOW->BOW_STATUS := M->BOW_STATUS
				
				If M->BOW_STATUS == "4"
					BOW->BOW_PGMTO := STR0199 //Não autorizado
				Else
					BOW->BOW_PGMTO := STR0169 //Em análise
				EndIf
				
				BOW->BOW_MUNATE := M->BOW_MUNATE
				BOW->BOW_UFATE  := M->BOW_UFATE
				BOW->BOW_TELCON := M->BOW_TELCON
				BOW->( MsUnlock() )
			Else
				BOW->(RecLock('BOW',.F.))
				If M->BOW_STATUS $ "2,3,4"
					BOW->BOW_OBS := M->BOW_OBS
				Else
					BOW->BOW_OBS := ""
				EndIf
				
				BOW->BOW_STATUS := M->BOW_STATUS
				BOW->( MsUnlock() )
				EndIf
		EndIf
		
		If PLSALIASEX("B1N")
			PlsGrvIte(nOpc, aColsIte, aHeadIte)
		EndIf 
	Endif

	//Grava Histórico após Inclusão/Alteração
	If lRet .AND. nOpc <> K_Excluir
		PLGRVBOX(BOW->BOW_PROTOC,BOW->BOW_MATRIC,BOW->BOW_STATUS, /*cNumMov*/, /*cNumCC*/, /*dDtBaix*/, BOW->BOW_OBS, /*cLocate*/, /*cCodPeg*/, /*cOrigem*/,BOW->BOW_NPROCE )
	EndIf
	End Transaction
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim da Rotina...                                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return(lRet)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ ABOWFinal ³ Autor ³ Everton M. Fernandes	³ Data ³ 20.02.13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Exibir dados da autorizacao/liberacao efetuada             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/
static Function ABOWFinal()

LOCAL cNomUser
LOCAL cSIM
LOCAL cNAO
LOCAL cNomRDA
LOCAL oDlg
LOCAL oFontNum
LOCAL oFontAutor
LOCAL oFontTit
LOCAL oSay
LOCAL nItensSIM := 0
LOCAL nItensNAO := 0
LOCAL nVlrPF := 1
LOCAL nColAut
LOCAL oBot01
LOCAL oBot02
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define fontes utilizadas somente nesta funcao...                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DEFINE FONT oFontNum NAME "Arial" SIZE 000,-016 BOLD
DEFINE FONT oFontAutor NAME "Arial" SIZE 000,-019 BOLD
DEFINE FONT oFontTit NAME "Arial" SIZE 000,-011 BOLD

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Mostra Resumo da Autorizacao...                                          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DEFINE MSDIALOG oDlg TITLE STR0053 FROM 009,000 TO 024,070 OF GetWndDefault()  //"Dados do reembolso "

	cNomUser := TransForm(M->BOW_USUARI,PesqPict("BOW","BOW_USUARI"))+" - "+M->BOW_NOMUSR
	
	If BOW->(FieldPos("BOW_CODREF")) > 0
		cNomRDA  := TransForm(M->BOW_CODREF,PesqPict("BOW","BOW_CODREF"))+" - "+M->BOW_NOMREF
	Else
		cNomRDA  := ""
	EndIf
	cSIM     := StrZero(nItensSIM,2)
	cNAO     := StrZero(nItensNAO,2)


	oBot01 := SButton():New(097, 005, 1, {|| oDlg:End() },,.T.)
	oBot01:cToolTip := STR0055 //"Fechar Tela"

	oBot02 := SButton():New(097, 035, 6, {|| TIPRELAT() },,.T.)
	oBot02:cToolTip := STR0122 //"Imprimir"

	@ 007,005 SAY oSay PROMPT STR0123  SIZE 220,010 OF oDlg PIXEL FONT oFontNum //"Protocolo Número.:"
	@ 006,095 MSGET BOW->BOW_PROTOC                           SIZE 175,010 OF oDlg WHEN .F. PIXEL FONT oFontTit COLOR CLR_HBLUE

	@ 025,005 SAY oSay PROMPT STR0058  SIZE 220,010 OF oDlg PIXEL //"Usuario              " //"Usuario              "
	@ 025,065 MSGET cNomUser                           SIZE 205,010 OF oDlg WHEN .F. PIXEL FONT oFontTit COLOR CLR_HBLUE

	@ 043,005 SAY oSay PROMPT STR0059  SIZE 220,010 OF oDlg PIXEL //"Rede Atendimento     " //"Rede Atendimento     "
	@ 043,065 MSGET cNomRDA                           SIZE 205,010 OF oDlg WHEN .F. PIXEL FONT oFontTit COLOR CLR_HBLUE

	@ 066,005 SAY oSay PROMPT STR0057  SIZE 220,010 OF oDlg PIXEL //"Senha" //"Senha"
	@ 066,065 SAY oSay PROMPT "[ "+BOW->BOW_SENHA+" ]" SIZE 220,010 OF oDlg PIXEL FONT oFontAutor COLOR CLR_HRED

	ACTIVATE MSDIALOG oDlg CENTERED

Return



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³PBOWCli   ³ Autor ³ Everton M. Fernandes	³ Data ³ 20.02.13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Carrega o cliente										  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±     `
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PBOWCli()

LOCAL aCliente := PLSAVERNIV(BA3->BA3_CODINT,BA3->BA3_CODEMP,BA3->BA3_MATRIC,IF(BA3->BA3_TIPOUS=="1","F","J"),;
		BA3->BA3_CONEMP,BA3->BA3_VERCON,BA3->BA3_SUBCON,BA3->BA3_VERSUB,nil,BA1->BA1_TIPREG,.F.)

	If aCliente[1,1] <> "ZZZZZZ"
		M->BOW_CODCLI := aCliente[1][1]
		M->BOW_LOJA   := aCliente[1][2]
		M->BOW_NOMCLI := aCliente[1][3]
	Endif

Return .t.


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³PLBOWCarCr ³ Autor ³ Everton M. Fernandes	³ Data ³ 20.02.13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Carrega as criticas    									  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
/*/
Function PLBOWCarCr()
//------------------------------///------------------------------//
	PutHelp("PPLBOWBOW",{STR0064,STR0065},{},{},.f.) //"Não será possível acessar a   "###"rotina de reembolso."
	PutHelp("SPLBOWBOW",{STR0066,STR0067,STR0068},{},{},.f.) //"Não foi possível localizar a  "###"rede de atendimento genérica"###"cadastrada."

	PutHelp("PPLBOW003",{STR0069,STR0070},{},{},.f.) //"Não será possível a confirmação"###"da autorização de reembolso."
	PutHelp("SPLBOW003",{STR0071,STR0072,STR0073},{},{},.f.) //"Não foi informado nenhum código"###" de procedimento para ser"###"reembolsado."

	PutHelp("PPLBOW004",{STR0069,STR0070},{},{},.f.) //"Não será possível a confirmação"###"da autorização de reembolso."
	PutHelp("SPLBOW004",{STR0074,STR0075},{},{},.f.) //"Ano ou Mês de pagamento não    "###"informados."

	PutHelp("PPLBOW005",{STR0069,STR0070},{},{},.f.) //"Não será possível a confirmação"###"da autorização de reembolso."
	PutHelp("SPLBOW005",{STR0076,STR0077},{},{},.f.) //"O prestador solicitante deve ser"###"informado."

	PutHelp("PPLBOW006",{STR0078,STR0079},{},{},.f.) //"Não será possível a digitação "###"de procedimentos."
	PutHelp("SPLBOW006",{STR0080,STR0081},{},{},.f.) //"Não foi informado nenhum      "###"usuário a ser reembolsado."

	PutHelp("PPLBOW007",{STR0078,STR0079},{},{},.f.) //"Não será possível a digitação "###"de procedimentos."
	PutHelp("SPLBOW007",{STR0082,STR0083},{},{},.f.) //"Não foi informada nenhuma     "###"rede de atendimento para a guia."

	PutHelp("PPLBOW008",{STR0069,STR0084},{},{},.f.) //"Não será possível a confirmação"###"do procedimento."
	PutHelp("SPLBOW008",{STR0085,STR0086},{},{},.f.) //"A (re)valorização do procedimento  "###"se faz necessária."

	PutHelp("PPLBOW009",{STR0087,STR0088},{},{},.f.) //"Não será possível efetuar a    "###"valorização."
	PutHelp("SPLBOW009",{STR0089,STR0090},{},{},.f.) //"Nenhum código de procedimento  "###"foi informado."

	PutHelp("PPLBOW010",{STR0091,STR0092},{},{},.f.) //"Não será possivel efetuar a   "###"exclusão do reembolso."
	PutHelp("SPLBOW010",{STR0093,STR0094,STR0095,STR0096},{},{},.f.) //"A respectiva nota de crédito  "###"já sofreu baixa. Deve cancelar a"###"baixa para se conseguir "###"excluir a guia."

	PutHelp("PPLBOW011",{STR0078,STR0084},{},{},.f.) //"Não será possível a digitação "###"do procedimento."
	PutHelp("SPLBOW011",{STR0097,STR0098,STR0099,STR0100},{},{},.f.) //"Para este procedimento existe "###"parametrização para não"###"permitir a autorizaçao de"###"reembolso."

	PutHelp("PPLBOW012",{STR0101},{},{},.f.) //"Falha no acesso a rotina."
	PutHelp("SPLBOW012",{STR0102,STR0103,STR0104},{},{},.f.) //"Não foi possível localizar o  "###"layout de reembolso no"###"cadastro de layout de guias."

	PutHelp("PPLBOW013",{STR0105},{},{},.f.) //"Não será possível a exclusão."
	PutHelp("SPLBOW013",{STR0106,STR0107,STR0108},{},{},.f.) //"A guia encontra-se faturada."###"Para exclusão deve-se excluir"###"o lote de cobrança."

	PutHelp("PPLBOW014",{STR0124,STR0125},{},{},.f.) //"Não será possível alterar o   "###"status."
	PutHelp("SPLBOW014",{STR0126,STR0127,STR0128},{},{},.f.) //"O status 1=Protocolado somente"###" poderá ser alterado para   "###"o status 2=Em análise."

	PutHelp("PPLBOW015",{STR0129,STR0125},{},{},.T.) //"Não será possível alterar o   "###"status."
	PutHelp("SPLBOW015",{STR0174,STR0175},{},{},.T.) 

	PutHelp("PPLBOW016",{STR0129,STR0125},{},{},.f.) //"Não será possível alterar o   "###"status."
	PutHelp("SPLBOW016",{STR0132,STR0133,STR0134},{},{},.f.) //"O status selecionado não "###"respeita a ordem de status  "   ###"do processo de reembolso.     "

	PutHelp("PPLBOW017",{STR0069,STR0084},{},{},.f.) //"Não será possível a confirmação"###"do procedimento."
	PutHelp("SPLBOW017",{STR0176,STR0177},{},{},.f.) //"Existem medicamentos de uso"#" continuo sem receita cadastrada"
	
	PutHelp("PPLB1N001",{STR0178},{},{},.f.) //"Este item não foi glosado."                                                                                                                                                                                                                                                                                                                                                                                                                                                                                      
	PutHelp("SPLB1N001",{STR0179},{},{},.f.) //"Não existe motivo de glosa. "
	
	PutHelp("PPLB1N002",{STR0180,STR0181},{},{},.T.)//"Não será possível visualizar o motivo"#" de glosa."   
	PutHelp("SPLB1N002",{STR0182,STR0183},{},{},.T.) //"Clique em confirmar para salvar"#" a alteração."
	
	PutHelp("PPLB44RMB",{STR0184},{},{},.T.) //"Nenhuma guia foi selecionada."
	PutHelp("SPLB44RMB",{STR0185},{},{},.T.) //"Selecione uma ou mais guia(s)."
	
	PutHelp("PPLB1NRMB",{STR0240},{},{},.T.) //"Preencha o restante dos campos"   GUILHERME - INCLUIR DESCRICAO NO ATUSX
	PutHelp("SPLB1NRMB",{STR0241,STR0242},{},{},.T.) //"Os campos Sigla C.R, UF Solic.##e Solicitante devem ser preenchidos."
Return

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ AjustaSX3    ³ Autor ³Microsiga              ³Data  ³ 07/07/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Ajusta campos do SX3                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ AjustaSX3( )                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function AjustaSX3()
	Local aArea   := GetArea()

	dbSelectArea("SX3")
	SX3->(dbSetOrder(2))
	If SX3->(MsSeek("BOW_CODRDA")) .And. SX3->X3_F3 <> "BAUPLS"
		SX3->(RecLock("SX3",.F.))
		SX3->X3_F3 := "BAUPLS"
		SX3->( MsUnlock() )
	EndIf

	If SX3->(dbSeek("BOW_SIGLA")) .And. Alltrim(SX3->X3_F3)<>"B53PLS"
		SX3->(RecLock("SX3",.F.))
		SX3->X3_VALID  := 'If(Empty(M->BOW_SIGLA),.T.,ExistCpo("BAH",M->BOW_SIGLA))'
		SX3->X3_F3     := "B53PLS"
		SX3->(MsUnlock())
	EndIf

	BCT->( DbSetOrder(1) )
	If BCT->( MsSeek(xFilial("BCT")+PLSINTPAD()+"09K"));
			.And. !("Rede Nao Referenciada" $ BCT->BCT_DESCRI)
		BCT->( RecLock("BCT",.F.) )
		BCT->( dbDelete() )
		BCT->( MsUnLock() )
	Endif

	If SX3->(dbSeek("BOW_REGSOL")) .And. Alltrim(SX3->X3_RELACAO)<>'If(Inclui,"",BOW->BOW_REGSOL)'
		SX3->(RecLock("SX3",.F.))
		SX3->X3_RELACAO  := 'If(Inclui,"",BOW->BOW_REGSOL)'
		SX3->(MsUnlock())
	EndIf
	
	If SX3->(MsSeek("B44_DATPAG")) .AND. Alltrim(SX3->X3_WHEN) <> ""  
		SX3->(RecLock("SX3",.F.))
		SX3->X3_WHEN := '!PLSALIASEX("B1K")'
		SX3->( MsUnlock() )
	EndIf

	RestArea(aArea)

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcoes   ³ PLSBOWNR							    				           ³±±
±±³Objetivo  ³ Valida a Rede Nao Referenciada									 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSBOWNR(lB45)
	LOCAL aDadRDA := {}
	LOCAL aArea   := GetArea()
	DEFAULT lB45  := .F.
	lBAU    := .F.  // Inicializa Variavel Statica.
	
	If !lB45
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
		//³ Se foi informado a rede nao referenciada
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
		If BOW->(FieldPos("BOW_CODREF")) > 0
			If !Empty(M->BOW_CODREF)
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
				//³ Rede nao referenciada
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
				BK6->(dbSetOrder(3) )//BK6_FILIAL, BK6_CODIGO
				If BK6->( MsSeek(xFilial("BK6")+M->BOW_CODREF) )
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
					//³ Rda referente a Rede nao referenciada
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
					BAU->(dbSetOrder(8) )//BAU_FILIAL, BAU_CODBK6
					If BAU->( MsSeek(xFilial("BAU")+BK6->BK6_CODIGO) )
						lBAU := .T.
					EndIf
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
					//³ Se achou a rda e o estado e crm esta preenchido
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
					If !lBAU .And. !Empty(BK6->BK6_CONREG) .And. !Empty(BK6->BK6_ESTCR)
						BAU->(dbSetOrder(3) )//BAU_FILIAL, BAU_ESTCR, BAU_CONREG, BAU_SIGLCR
						If BAU->( MsSeek(xFilial("BAU")+BK6->(BK6_ESTCR+BK6_CONREG)) )
							lBAU := .T.
						EndIf
					EndIf
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
					//³ Se tem vida
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
					If !lBAU .And. !Empty(BK6->BK6_MATVID)
						BAU->(dbSetOrder(9) )//BAU_FILIAL,BAU_MATVID
						If BAU->( MsSeek(xFilial("BAU")+BK6->BK6_MATVID) )
							lBAU := .T.
						EndIf
					EndIf
				EndIf
			EndIf
		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
		//³Se nao encontrar procuro RDA generica
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
		If !lBAU
			BAU->(dbSetOrder(1) )//BAU_FILIAL,BAU_CODIGO
			If BAU->( MsSeek(xFilial("BAU")+GetNewPar("MV_PLSRDAG","999999")) )
				lBAU := .T.
			Endif
		Endif
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
		//³ Alimenta M
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
		If lBAU
			M->BOW_CODRDA := BAU->BAU_CODIGO
			M->BOW_NOMRDA := BAU->BAU_NOME
			M->BOW_TIPPRE := BAU->BAU_TIPPRE
	
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
			//³ Profissional relacionado a rda
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
			BB0->( DbSetOrder(1) ) //BB0_FILIAL + BB0_CODIGO
			BB0->( MsSeek( xFilial("BB0")+BAU->BAU_CODBB0 ) )
	
			If BB0->(Found())
				M->BOW_REGEXE := BB0->BB0_NUMCR
				M->BOW_NOMEXE := BB0->BB0_NOME
				M->BOW_CDPFRE := BB0->BB0_CODIGO
			EndIf
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
			//³ DadRda
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
			PLSDADRDA(M->BOW_OPERDA,M->BOW_CODRDA,"1",dDataBase,Subs(M->BOW_LOCATE,1,3),"")
	
			aDadRDA := PLSGETRDA()
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
			//³ Atualiza M
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
			if len(aDadRDA) >=15
				M->BOW_CODESP := aDadRDA[15]
				M->BOW_DESESP := aDadRDA[17]
				M->BOW_LOCATE := aDadRDA[18]
				M->BOW_ENDLOC := aDadRDA[20]
			EndIf
		EndIf
	Else
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
		//³ Se foi informado a rede nao referenciada
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
		If B45->(FieldPos("B45_CODREF")) > 0
			If !Empty(M->B45_CODREF)
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
				//³ Rede nao referenciada
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
				BK6->(dbSetOrder(3) )//BK6_FILIAL, BK6_CODIGO
				If !BK6->( MsSeek(xFilial("BK6")+M->B45_CODREF) )
					Return .F.
				EndIf
			EndIf
		EndIf
	EndIf
	
	RestArea(aArea)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Fim da Rotina
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
Return(.T.)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³PLSABOWESP³ Autor ³ Everton M. Fernandes	³ Data ³ 20.02.13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Valid Especialidade										  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSABOWESP()
	LOCAL lRet:=.T.

	BAQ->(dbSetOrder(1))
	If BAQ->(MsSeek(xFilial("BAQ")+PLSINTPAD()+M->BOW_CODESP))
		M->BOW_DESESP:=BAQ->BAQ_DESCRI
	Else
		lRet:= .F.
		Help("",1,"REGNOIS")
	Endif

Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ PLVDPROT ³ Autor ³ Everton M. Fernandes	³ Data ³ 20.02.13³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Valida o Protocolo digitado na Autorizaçao de Reembolso    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PLVDPROT(cProt)
Local lRet := .T.
Local lInterProt := .F.

DbSelectArea("BOW")
BOW->(DbSetOrder(1))

lRet := BOW->(DbSeek(xFilial("BOW")+cProt))

If lRet
	If BOW->BOW_STATUS <> '3'
		MsgAlert(STR0135) //"O status do protocolo deve estar como Deferido!"
		lRet := .F.
	EndIf
Else
	MsgAlert(STR0136)//"Registro não encontrado!"
EndIf

If lRet .And. GetNewPar("MV_PLRN395","0") == "1" .And. Empty(cNumProto)
 
	cNumProto := Space(20)
	If GetNewPar("MV_PLSUNI","1") == "1" .And. BOW->BOW_CODEMP == GetNewPar("MV_PLSGEIN","0050")
		P773AutInc("B44",@cNumProto,nil,.T.,.F.,nil,nil,nil,nil,.T.)     
		lInterProt := .T.
	Else
		P773AutInc("B44",@cNumProto,nil,nil,nil,nil,nil,nil,nil,.T.)
	EndIf	
			
	If Empty(cNumProto) .And. !lInterProt 
		lRet := .F.
	Endif	
EndIf

If lRet
	//Função que carrega o aDadUsr
	lRet := PLSA090USR(BOW->BOW_USUARI,dDataBase,'', 'BOW' )
EndIf          


Return lRet


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ PLGRVBOX ³ Autor ³ Everton M. Fernandes	³ Data ³ 20.02.13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Grava o Histórico do protocolo								    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PLGRVBOX(cProtoc,cMatric,cStatus, cNumMov, cNumCC, dDtBaix, cObs, cLocate, cCodPeg, cOrigem, cNProce)

Local aArea   := GetArea()

Local lRet 	:= .T.
Local cOpe		:= PLSINTPAD()
Local cSeq		:= "000"
Local cCodUsr := __cUserId
Local cNomUsr	:= cUserName

DEFAULT cProtoc := ""
DEFAULT cMatric := ""
DEFAULT cStatus := ""
DEFAULT cNumMov := ""
DEFAULT cNumCC 	:= ""
DEFAULT cLocate := ""
DEFAULT cCodPeg := ""
DEFAULT cOrigem := ""
DEFAULT cNProce	  := ""

//Inicia a transação

Begin Transaction
If PLSALIASEXI("BOX")	
	//Retorna dados do usuário logado
	cCodUsr := __cUserId
	cNomUsr	:= cUserName

	//Descobre o número do último registro deste protocolo
	DbSelectArea("BOX")
	BOX->(DbSetOrder(1))
	//Gera o próximo código sequencial
	If BOX->(DbSeek(xFilial("BOX")+cOpe+cProtoc,.T.))
		While !BOX->(Eof()) .AND. BOX->BOX_FILIAL+BOX_CODOPE+BOX_PROTOC==xFilial("BOX")+cOpe+cProtoc
			cSeq := Soma1(BOX->BOX_SEQUEN)
			BOX->(DbSkip())
		EndDo
	Else
		cSeq := "001"
	EndIf

	//Inicia a gravação
	BOX->(RecLock('BOX',.T.))
		
		BOX->BOX_FILIAL := xFilial("BOX")
		BOX->BOX_CODOPE	:= cOpe
		BOX->BOX_PROTOC	:= cProtoc
		BOX->BOX_MATRIC	:= cMatric
		BOX->BOX_SEQUEN	:= cSeq
		BOX->BOX_DATA	:= Date()
		BOX->BOX_HORA	:= Time()

		BOX->BOX_STATUS	:= cStatus
		BOX->BOX_CODUSR	:= cCodUsr
		BOX->BOX_NOMUSR	:= cNomUsr

		BOX->BOX_LOCATE := cLocate
		BOX->BOX_NUMMOV	:= cNumMov
		BOX->BOX_CODPEG := cCodPeg
		BOX->BOX_ORIMOV := cOrigem

		BOX->BOX_NUMNCC	:= cNumCC
		BOX->BOX_OBS		:= cObs
		If ValType(dDtBaix) <> 'U'
			BOX->BOX_DTBAIX	:= dDtBaix
		EndIf
		BOX->BOX_NPROCE		:= cNProce

	BOX->( MsUnlock() )

Else
	MsgAlert("A tabela BOX não existe. Execute o UPDPLSB0!")
EndIf
End Transaction

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ponto de Entrada para ser chamado após a gravação							³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ExistBlock("PLGRVBOX")
	ExecBlock("PLGRVBOX",.F.,.F.,{BOX->R_E_C_N_O_})
Endif

RestArea(aArea)	
Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ PLBOWHIS ³ Autor ³ Everton M. Fernandes	³ Data ³ 29.02.07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Exibe o Histórico do protocolo								    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLBOWHIS(cAlias,cProtoc,cCodOpe)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Variaveis...                                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
LOCAL nOpca		:= 0
LOCAL nI			:= 0
LOCAL nLarg		:= 0
LOCAL nAlt			:= 0
LOCAL nLeft		:= 0
LOCAL nTop			:= 0
LOCAL nBottom		:= 0

LOCAL oNome
LOCAL oMatric
LOCAL oDtProt
LOCAL oProtoc
LOCAL oObs
LOCAL oMemo


LOCAL dDtProt	:= "01/01/13"
LOCAL cMatric	:= ""
LOCAL cNome	:= ""
LOCAL cChave	:= ""
LOCAL cObs		:= ""
LOCAL cTexto	:= ""


LOCAL oDlg
LOCAL oFontNum
LOCAL oFontAutor
LOCAL oFontTit
LOCAL oGet

LOCAL aPosObj		:= {}
LOCAL aObjects	:= {}
LOCAL aSize		:= {}
LOCAL aPGet		:= {}
LOCAL aInfo		:= {}
LOCAL aReg			:= {}
LOCAL aButton		:= {}
LOCAL aAlter		:= {}
LOCAL aBOXHeader	:= {}
LOCAL aBOXCols	:= {}
LOCAL aAcho		:= {}
lOCAL NUDADOS		:= 0
LOCAL bOK			:= {|| nOpca := 1,oDlg:End(),oDlg:End(),.F.  }
LOCAL bCancel		:= {|| oDlg:End()}

PRIVATE oSay
PRIVATE cCadastro:= STR0003  //"Autorização de reembolso"

DEFINE FONT oFontAutor NAME "Arial" SIZE 000,-012 BOLD

DEFAULT cCodOpe := PLSINTPAD()

If !PLSALIASEXI("BOX")	
	MsgAlert("A tabela BOX não existe. Execute o UPDPLSB0!")
	Return
EndIf

If Empty(Alltrim(cProtoc))
	CriaSx1()
	If Pergunte("PLSBOX", .T.)
		cCodOpe := MV_PAR01
		cProtoc := MV_PAR02
	EndIf
EndIf

If !Empty(Alltrim(cProtoc))
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Monta aCols e aHeader...                                                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	Store Header "BOX"  TO aBOXHeader For .T.

	dbSelectArea( "BOX" )
	dbSetOrder(1)
	If dbSeek( xFilial( "BOX" ) + cCodOpe + cProtoc )

		Store COLS "BOX" TO aBOXCols FROM aBOXHeader While BOX->( BOX_FILIAL + BOX_CODOPE + BOX_PROTOC ) == xFilial( "BOX" ) + cCodOpe + cProtoc

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Ajusta tamanho dos objetos.                                              ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aSize := MsAdvSize()
		AAdd( aObjects, { 010, 050, .T., .F. } )
		AAdd( aObjects, { 010, 100, .T., .T. } )

		aInfo := { aSize[1],aSize[2],aSize[3],aSize[4], 5, 5 }
		aPosObj := MsObjSize( aInfo, aObjects )


		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Define Dialogo...                                                        ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		DEFINE MSDIALOG oDlg TITLE STR0004 FROM aSize[7],0 To aSize[6],aSize[5] OF GetWndDefault() Pixel //"Reembolso"
		DEFINE FONT oFont NAME "Arial" SIZE 0,-11 BOLD

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Monta Enchoice...                                                        ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		
		dbSelectArea("BOW")
		dbSetOrder(1)
		dbSeek(xFilial("BOW")+cProtoc)
		aAdd(aAcho,"BOW_PROTOC")
		aAdd(aAcho,"BOW_DTDIGI")
		aAdd(aAcho,"BOW_MATRIC")
		aAdd(aAcho,"BOW_NOMCLI")
		aAdd(aAcho, "NOUSER")
		
		RegToMemory("BOW",.F.)

		Enchoice( "BOW", , 2, , , , aAcho, aPosObj[1], {}, , , , "AlwaysTrue()", oDlg)

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//Ajusta a posiçao e tamanho do Get
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		nLarg 		:= aPosObj[2,4]*0.8
		nTop 		:= aPosObj[2,1]
		nLeft 		:= aPosObj[2,2]
		nBottom	:= aPosObj[2,3]

		oGet := MSNewGetDados():New(nTop, nLeft, nBottom, nLarg, /*[nStyle]*/, "AlwaysTrue()", "AlwaysTrue()", "" , {}, 0, 9999, "AlwaysTrue()", "AlwaysTrue()", "AlwaysTrue()", oDlg, aBOXHeader, aBOXCols, , "" )

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//Ajusta a posiçao e tamanho do MEMO
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		nLeft += nLarg
		nLarg := aPosObj[2,4] * 0.19
		nBottom *= 0.80

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//Inicializa a variável do Memo
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		cTexto := BOX->BOX_OBS

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//Cria o Memo
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		@ nTop, nLeft Get oMemo Var cTexto Memo When .F. Size nLarg, nBottom Of oDlg Pixel

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//Seta a função para alterar dinâmicamente o Memo
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		oGet:bChange  := {||PLBOWCNG(@cTexto, oMemo, oGet)}

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Ativa o Dialogo...                                                       ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		ACTIVATE MSDIALOG oDlg ON INIT Eval({ || EnchoiceBar(oDlg,bOK,bCancel,.F.,aButton)  })
	Else
		MsgAlert("Protocolo não encontrado!")
	EndIf
EndIf

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ PLBOWCNG ³ Autor ³ Everton M. Fernandes	³ Data ³ 29.02.07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Exibe as observações no memo   							    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function PLBOWCNG(cTexto, oObj, oGet)
LOCAL nPosObs := GDFieldPos("BOX_OBS",oGet:aHeader)

If ValType(oObj) <> 'U'
	cTexto:= oGet:aCols[oGet:nAt][nPosObs]
	oObj:Refresh()
EndIf

Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa   ³ CriaSX1   ³ Autor ³ Everton M. Fernandes ³ Data ³ 03.02.05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao  ³ Atualiza SX1                                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
/*/
Static Function CriaSX1(oObj,cMark)
LOCAL aRegs	 :=	{}

DbSelectArea("SX1")
SX1->(DbSetOrder(1))

//Perguntas do histórico
cPerg := "PLSBOX"

aAdd(aRegs,{cPerg,"01",STR0186 /*"Operadora?"*/						,"","","MV_CH1","C",4 ,0,1,"G","","MV_PAR01","","","","","","","","","","","","","","","","","","","","","","","","","B89PLS","S","","","@!.!!!",""})
aAdd(aRegs,{cPerg,"02",STR0187	/*"Protocolo"*/					    ,"","","MV_CH2","C",8 ,0,1,"G",'Vazio() .OR. ExistCpo("BOW",MV_PAR02)',"MV_PAR02","","","","","","","","","","","","","","","","","","","","","","","","","BOWBOX","S","","","",""})

//Preguntas da aprovaçao para gerar titulo no financeiro
cPerg := "PLSAPR"

aAdd(aRegs,{cPerg,"01",STR0188	/*"Parecer de Aprovação"*/				,"","","MV_CH1","C",1 ,0,1,"C","NaoVazio()"										,"MV_PAR01","Lib. financeiro"	,"","","","","Não lib.financ."	,"","","","","","","","","","","","","","","","","","","","S","","","",""})
aAdd(aRegs,{cPerg,"02",STR0189 /*"Data do parecer"*/                  ,"","","MV_CH2","D",8 ,0,1,"G","If(MV_PAR01 == 1, NaoVazio(), )"									,"MV_PAR02",""							,"","","","",""									,"","","","","","","","","","","","","","","","","","","","S","","","",""})
aAdd(aRegs,{cPerg,"03",STR0190 /*"Data de Vencimento"*/				    ,"","","MV_CH3","D",8 ,0,1,"G","If(MV_PAR01 == 1, NaoVazio() .AND. MV_PAR03 >= Date(), )"		,"MV_PAR03",""							,"","","","",""									,"","","","","","","","","","","","","","","","","","","","S","","","",""})

//Preguntas da aprovaçao para pagamento em fatura
cPerg := "PLSAPR1"
aAdd(aRegs,{cPerg,"01",STR0188	/*"Parecer de Aprovação"*/				,"","","MV_CH1","C",1 ,0,1,"C","NaoVazio()"										,"MV_PAR01","Lib. financeiro"	,"","","","","Não lib.financ."	,"","","","","","","","","","","","","","","","","","","","S","","","",""})
aAdd(aRegs,{cPerg,"02",STR0189 /*"Data do parecer"*/,"","","MV_CH2","D",8 ,0,1,"S","If(MV_PAR01 == 1, NaoVazio(), )"									,"MV_PAR02",""							,"","","","",""									,"","","","","","","","","","","","","","","","","","","","S","","","",""})
AADD(aRegs,{cPerg,"03",STR0191 /*"Pagamento"*/,"","","MV_CH3","C",14 ,0,1,"S","","MV_PAR03","","","",STR0192,"","","","","","","","","","","","","","","","","","","","","","S","","","",""})

PlsVldPerg( aRegs )

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ PLBOWAPR ³ Autor ³ Everton M. Fernandes	³ Data ³ 29.02.07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Aprovaçao do Protocolo de Reembolso                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLBOWAPR(aMatriz,lRecurso,oObj)

Local dAprov	:= Date()
Local dVenc		:= Date()
Local aArea   	:= GetArea()
Local aRegs		:= {}
Local aRetMF	:= {}
Local cPerg		:= ""
Local cChave	:= ""
Local cProtoc	:= ""
Local nAprov	:= 0
Local aColsB45 	:= {}
Local aCabB45	:= {}
Local aTrbB45	:= {}
Local cNat 		:= ""
Local cTipTit 	:= ""
Local cPrefixo	:= ""
Local cNumTit 	:= ""
Local cCodCli 	:= ""
Local cLoja   	:= ""
Local cCodInt 	:= ""
Local cCodEmp 	:= ""
Local cMatric 	:= ""
Local cTipReg 	:= ""
Local cConEmp 	:= ""
Local cVerCon 	:= ""
Local cSubCon 	:= ""
Local cVerSub 	:= ""
Local cNCC		:= ""
Local nVlrPag 	:= 0
Local dVencto 	:= Date()
Local aBanco	:= {}
LOCAL lRecursoGlosa := .F.
LOCAL lRetorno	:= .T.
LOCAL cMark		:= IIf (ValType(oObj) <> 'U',oObj:Mark(),"")
LOCAL aDadAut		:= {}
LOCAL lAlt			:= .F.
LOCAL naut			:= 0
LOCAL lAut			:= .F.
LOCAL cTipo       := GetNewPar("MV_PLSNCRE","NCC")
LOCAL cCodForn	:=""

DEFAULT aMatriz := {}
DEFAULT lRecurso:= .F.
DEFAULT oObj	  := NIL

// não permite aprovar guias negadas já na criação.
If B44->B44_STATUS == "3"
	Aviso(STR0049,STR0221,{"OK"}, 1 ) //"Não existe procedimentos autorizados nesta guia."
	Return
EndIf

If B44->B44_AUDITO == "1"
	Aviso(STR0049,STR0222,{"OK"}, 1 )//"Esta guia está em análise pela auditoria."
	Return
EndIf

// Se a guia de origem estiver preenchida significa que se trata de uma guia de recurso de glosa de reembolso.
If B45->(FieldPos("B45_GUIORI")) > 0
	lRecursoGlosa := (!Empty(B45->B45_GUIORI))
Else
	lRecursoGlosa := .F.
Endif

//Protege o campo B44_PROTOC
If B44->(FieldPos("B44_PROTOC")) > 0
	cProtoc := AllTrim(B44->B44_PROTOC)
EndIf

DbSelectArea("BX4")
BX4->(DbSetOrder(1))
cChave := xFilial("BX4") + RETCODUSR() + PLSINTPAD()
If BX4->(DbSeek(cChave))
	If BX4->BX4_APREEM <> "1" //1==Sim
		MsgAlert(STR0140)//"Operador sem permissão para realizar a Autorização"
		
		Return(.F.)
	Endif
Endif

//Verifica se a guia possui protocolo de reembolso
If Empty(cProtoc)
	MsgAlert("Esta guia não utilizou um protocolo de reembolso!")

	Return(.F.)
Endif         
    
DbSelectArea("BOW")
BOW->(DbSetOrder(1))
If !BOW->(DbSeek(xFilial("B44")+cProtoc))
	MsgAlert("O protocolo desta guia não é válido.")
	Return(.F.)
Endif	

If PLSALIASEX("B1N")
	CriaSx1(oObj, cMark)
	If Pergunte(RetPerg(oObj,cMark), .T.)
		nAprov := MV_PAR01
		dAprov := MV_PAR02
		
		If ValType(MV_PAR03) == "D"
			dVenc	:= MV_PAR03
		Else
			dVenc	:= dDataBase
		EndIf
	Else
		Return(.F.)
	Endif
	
	If BOW->(FieldPos("BOW_MOTIND")) > 0	
		//grava o motivo do reembolso indeferido
		If nAprov == 2
			
			If !PLSMTPROT()
				Return
			EndIf
		Else
			
			BOW->( RecLock("BOW",.F.) )
			BOW->BOW_MOTIND := ""
			BOW->( MsUnLock() )
		EndIf
	EndIf
Else
	
	If !lRecursoGlosa .AND. !(BOW->BOW_STATUS $ "5,7")
		MsgAlert(STR0139)//'O protocolo nao está "Em digitação" !'
		
		Return(.F.)
	Endif
	CriaSx1()
	If Pergunte("PLSAPR", .T.)
		nAprov := MV_PAR01
		dAprov := MV_PAR02
		dVenc	:= MV_PAR03
	Else
		Return(.F.)
	Endif
EndIf

If Empty(dVenc) .AND. nAprov == 1 .AND. B44->B44_FORPAG == "1"
	MsgAlert(STR0137 + STR0148)//'Digite a data de Vencimento !' ## Ela não pode estar vazia ou ser retroativa!
	Return(.F.)
Elseif Empty(dAprov) .AND. nAprov == 1 .AND. B44->B44_FORPAG == "1"
	MsgAlert(STR0138)//'Digite a data de Aprovação !'
	Return(.F.)

Elseif dVenc < dDataBase .AND. nAprov == 1 .AND. B44->B44_FORPAG == "1"
	MsgAlert('A data de vencimento não pode ser anterior a data base do sistema.')
	
	Return(.F.)
Endif

Begin Transaction

//Este primeiro IF-ELSE-ENDIF abaixo poderá ser removido quando for aprovado o requisito do compatibilizador UPLPLSPB.
If ValType(oObj) <> 'U' .AND. PLSALIASEX("B1N")

//Verifica o parecer e se as datas foram digitadas
If nAprov == 1 

	B44->(dbGoTop())
	While !B44->(Eof()) 
		If oObj:IsMark(cMark) 
			
			naut += 1
			
			dbSetOrder(1)
			BOW->(dbSeek(xFilial("BOW") + B44->B44_PROTOC))
			
			If (BOW->BOW_STATUS $ "5,7")
		
				If B44->B44_FORPAG == '0'
					
					lAut := .T.
					// Se a forma de pagamento for a faturar	
					DbSelectArea("BOW")
					BOW->(DbSetOrder(1))
					BOW->(DbSeek(xFilial("B44")+B44->B44_PROTOC))
					
					BOW->(RecLock('BOW',.F.))
						BOW->BOW_STATUS:='6' //7==Não enviar financeiro
						
						If BOW->(FieldPos("BOW_PGMTO")) > 0
							BOW->BOW_PGMTO:= STR0195 //"Credito na Fatura"
						EndIf
						
					BOW->( MsUnlock() )
					
					//Grava o histórico
					PLGRVBOX(BOW->BOW_PROTOC,BOW->BOW_MATRIC,BOW->BOW_STATUS,BOW->BOW_NUMAUT, /*cNumCC*/, ;
					/*dDtBaix*/, /*cObs*/, BOW->BOW_CODLDP, BOW->BOW_CODPEG, BOW->BOW_ORIMOV,BOW->BOW_NPROCE )
					
					cNCC := STR0195 //"A FATURAR"
					
					//Grava os dados no array, que é necessário para ser visualizado apos execução da rotina de aprovação.
					AADD(aDadAut, {TransForm(B44->(B44_OPEMOV+B44_ANOAUT+B44_MESAUT+B44_NUMAUT),PesqPict("BE1","BE1_NUMAUT")),;
										 B44->B44_NOMCLI, cNCC, B44->B44_PROTOC})
					
					If PLSALIASEX("B1N")
						PRMBBXREC(B44->(B44_OPEMOV+B44_ANOAUT+B44_MESAUT+B44_NUMAUT), BOW->BOW_PROTOC) // Baixa de quantidade no item da Receita Medica
					EndIf
					
				Else
				// Se a forma de pagamento for no ato
					//Gera a NCC                                              	
					lAprova := .T.
					If ExistBlock("PLSAPRRE")
						lAprova := ExecBlock("PLSAPRRE",.F.,.F.,{cProtoc,dAprov,dVenc})
					Endif
					
					If GetNewPar("MV_PLRESE1","1") == "1" .and. lAprova
						cNat     := GetNewPar("MV_PLSNTRE",'"PLS"')
						cNat     := Eval({|| &cNat })
						cTipTit  := GetNewPar("MV_PLSNCRE","NCC")
						cPrefixo := GetNewPar("MV_PLSPFRE",'"RLE"')
						cPrefixo := Eval({|| &cPrefixo })
						cNumTit  := PLSE1NUM(cPrefixo)
						
						dVencto  := dVenc
						cCodCli  := B44->B44_CODCLI
						cLoja    := B44->B44_LOJA
						nVlrPag  := B44->B44_VLRPAG
						cCodInt  := B44->B44_OPEUSR
						cCodEmp  := B44->B44_CODEMP
						cMatric  := B44->B44_MATRIC
						cTipReg  := B44->B44_TIPREG
						cConEmp  := B44->B44_CONEMP
						cVerCon  := B44->B44_VERCON
						cSubCon  := B44->B44_SUBCON
						cVerSub  := B44->B44_VERSUB
						
						If ExistBlock("PLS001CLI")
							aRetPto := ExecBlock("PLS001CLI",.F.,.F.,{cCodCli,cLoja,cNat,cPrefixo,cNumTit,cTipTit,dVencto})
							cCodCli := aRetPto[1]
							cLoja   := aRetPto[2]
							cNat    := aRetPto[3]
							cPrefixo:= aRetPto[4]
							cNumTit := aRetPto[5]
							cTipTit := aRetPto[6]
							dVencto := dVenc
						EndIf
						
						If B44->(FieldPos('B44_NROBCO')) > 0
							aAdd(aBanco,B44->B44_NROBCO) //Numero Banco
							aAdd(aBanco,B44->B44_NROAGE) //Numero Agencia
							aAdd(aBanco,B44->B44_NROCTA) //Numero Conta
						EndIf
						
						PLSGRVREM(cPrefixo,cNumTit,cCodCli,cLoja,cTipTit,dVencto,cCodInt,;
						cCodEmp,cMatric,3,nVlrPag,cConEmp,cVerCon,cSubCon,;
						cVerSub,cTipReg,cNat,aBanco)
						
						//Atualiza os dados dos títulos no protocolo
						B44->(RecLock('B44',.F.))
							B44->B44_PREFIX:= cPrefixo
							B44->B44_NUM   := cNumTit
							B44->B44_TIPO  := cTipTit
							B44->B44_PARCEL:= ''
							B44->B44_STATUS:= '2'
							If B44->(FieldPos('B44_DATRMB')) > 0
								B44->B44_DATRMB:= MV_PAR03
							EndIf
						B44->( MsUnlock() )
						
					ElseIf GetNewPar("MV_PLRESE1","1") == "0" .and. lAprova//ARRUMA SA2 TBM
						cNat     := GetNewPar("MV_PLSNTRE",'"PLS"')
						cNat     := Eval({|| &cNat })
						cTipo    := GetNewPar("MV_PLSNCRE","NCC")
						cPrefixo := GetNewPar("MV_PLSPFRE",'"RLE"')
						cPrefixo := Eval({|| &cPrefixo })                                                                          
						cNumTit  := PLSREMSE2(cPrefixo)
				        dVencto  := dVenc
						cCodCli  := B44->B44_CODCLI
						cLoja    := B44->B44_LOJA
						cCodInt  := B44->B44_OPEUSR
						cCodEmp  := B44->B44_CODEMP
						cMatric  := B44->B44_MATRIC
						cMesAut  := B44->B44_MESAUT
						cNumAut  := B44->B44_NUMAUT
						cAnoAut  := B44->B44_ANOAUT
						 
						If B44->(FieldPos('B44_NROBCO')) > 0 
							cBanco   := B44->B44_NROBCO //Numero Banco
							cAgencia := B44->B44_NROAGE //Numero Agencia
							cConta   := B44->B44_NROCTA //Numero Conta
						Else
							cBanco   := ""
							cAgencia := ""
							cConta   := ""
						Endif				  
						
						//Armazenar Referencia Arquivo BA1 ...
						nOrdBa1O  := BA1->(IndexOrd())
				        nRecBa1O  := BA1->(Recno())
				                        
						//Forcar Buscar Registro Beneficiario Titular ...
						BA1->(DbSetOrder(2))
				        BA1->(MsSeek(xFilial("BA1")+cCodInt+cCodEmp+cMatric+"00"))
				
						//Setar Ordem Arquivo SA2 - Cadastro Fornecedores (SA2) ...
						SA2->(DbSetOrder(3))
						
						//Verifico Se Eh Beneficiario Titular ...
						If AllTrim(BA1->BA1_TIPUSU) $ "T" // Titular ????
							lFoundSA2 := (!Empty(BA1->BA1_CPFUSR) .And. SA2->(DbSeek(xFilial("SA2")+BA1->BA1_CPFUSR)))  //1a Vez .F. e na 2a Vez .T.
						Else //Se Nao Eh Titular 
							lFoundSA2 := .T. //Para nao acessar Area Criacao Cadastro SA2.
						EndIf
						
						//pode ter cliente que quer usar a busca por nome
						If GetNewPar("MV_PLRENOM","1") == "1"
						   SA2->(DbSetOrder(2))
						   lFoundSA2 := SA2->(dbSeek(xFilial("SA2")+SA2->A2_NOME))  				                  
					    Endif
					    
					    //busco o banco caso nao tenha sido informado ainda
						If !(lFoundSA2)
							If Empty(cBanco) .or. Empty(cAgencia) .or. Empty(cConta)
								BA3->(DbSetORder(1))
								BA3->(MsSeek(xFilial("BA3") + BA1->BA1_CODINT + BA1->BA1_CODEMP + BA1->BA1_CODEMP + BA1->BA1_CONEMP + BA1->BA1_VERCON + BA1->BA1_SUBCON + BA1->BA1_VERSUB))
				
								cBanco   := BA3->BA3_BCOCLI
								cAgencia := BA3->BA3_AGECLI
								cConta   := BA3->BA3_CTACLI                              
							EndIf
				
							SA2->(RecLock("SA2",.T.))
								SA2->A2_FILIAL	 := xFilial("SA2")
								SA2->A2_COD		 := GetSX8Num("SA2","A2_COD")  
								SA2->A2_LOJA	     := '01'
								SA2->A2_NOME	     := BA1->BA1_NOMUSR 
								SA2->A2_CGC		 := BA1->BA1_CPFUSR
								SA2->A2_TEL		 := BA1->BA1_TELEFO
								SA2->A2_FAX       := BA1->BA1_TELEFO
								SA2->A2_NREDUZ	 := BA1->BA1_NOMUSR
								SA2->A2_BAIRRO	 := BA1->BA1_BAIRRO
								SA2->A2_MUN		 := BA1->BA1_MUNICI
								SA2->A2_EST		 := BA1->BA1_ESTADO
								SA2->A2_END		 := BA1->BA1_ENDERE
								SA2->A2_TIPO 	 := "F"
								SA2->A2_EMAIL     := BA1->BA1_EMAIL
								SA2->A2_BANCO     := cBanco
								SA2->A2_AGENCIA   := cAgencia
								SA2->A2_NUMCON    := cConta
							SA2->(MsUnlock())
							SA2->(ConfirmSX8())
						EndIf
						
						//Atualizo Variaveis do Fornecedor ...
					    cCodForn := SA2->A2_COD
						cLoja    := SA2->A2_LOJA
						
						//Reposicionar Beneficiario ...
						BA1->(DbSetOrder(nOrdBa1O))
						BA1->(DbGoTo(nRecBa1O))						
				
						nVlrPag  := B44->B44_VLRPAG
						
						If ExistBlock("PLS002FOR")
							aRetPto  := ExecBlock("PLS002FOR",.F.,.F.,{cCodForn,cLoja,cNat,cPrefixo,cNumTit,cTipo,dVencto,cCodInt,cCodEmp,cMatric})
							cCodForn := aRetPto[1]
							cLoja    := aRetPto[2]
							cNat     := aRetPto[3]
							cPrefixo := aRetPto[4]
							cNumTit  := aRetPto[5]
							cTipo    := aRetPto[6]
							dVencto  := aRetPto[7]
						EndIf
						
						aCampos :={	{"E2_FILIAL"    ,xFilial("SE2")     ,NIL},;
									{"E2_PREFIXO"	,cPrefixo           ,Nil},;
									{"E2_NUM"		,cNumTit            ,Nil},;
									{"E2_PARCELA"	,Space(Len(SE2->E2_PARCELA))           ,Nil},;
									{"E2_TIPO"		,cTipo              ,Nil},;
									{"E2_FORNECE"	,cCodForn           ,Nil},;
									{"E2_LOJA"		,cLoja              ,Nil},;   
									{"E2_NOMFOR"    ,posicione("SA2",1,xFilial("SA2")+cCodForn+cLoja,"A2_NREDUZ"),Nil},;
									{"E2_EMISSAO"	,dDataBase          ,NIL},;
									{"E2_EMIS1"     ,dDataBase          ,NIL},;
									{"E2_VENCTO"	,dVencto            ,NIL},;
									{"E2_VENCREA"   ,DataValida(dVencto),NIL},;
									{"E2_VENCORI"   ,dVencto            ,NIL},;
									{"E2_MOEDA"     ,01                 ,NIL},;
									{"E2_VALOR"		,nVlrPag			,Nil},;
									{"E2_VLCRUZ"	,nVlrPag            ,Nil},;
									{"E2_SALDO"		,nVlrPag            ,Nil},;
									{"E2_DECRESC"   ,0		            ,NIL},;
									{"E2_ACRESC"    ,0		            ,NIL},;
									{"E2_PLLOTE"    ,cMesAut+cNumAut    ,NIL},;
									{"E2_PLOPELT"   ,""		            ,NIL},;
									{"E2_CODRDA"    ,""                 ,NIL},;
									{"E2_ANOBASE"   ,cAnoAut            ,NIL},;
									{"E2_MESBASE"   ,cMesAut            ,NIL},;
									{"E2_NATUREZ" 	,cNat				,NIL},;
									{"E2_DESDOBR" 	,"N"				,NIL},;
									{"E2_DIRF" 		,"2"				,NIL},;
									{"E2_HIST" 		,"PAGTO. REEMBOLSO"	,NIL},;
									{"E2_ORIGEM"	,"PLSA090"			,NIL},;
									{"E2_FORBCO" 		,cBanco				,NIL},;
									{"E2_FORAGE" 		,cAgencia				,NIL},;
									{"E2_FORCTA" 		,cConta				,NIL}}
									
								
						lMsErroAuto := .F.
						
						MsExecAuto({ | a,b | Fina050(a,b) }, aCampos, 3)
						
						If lMsErroAuto
							DisarmTransaction()
							MostraErro()
							lRetorno := .F.
						Else
							B44->(RecLock('B44',.F.))
								B44->B44_PREFIX:= cPrefixo
								B44->B44_NUM   := cNumTit
								B44->B44_TIPO  := cTipo
								B44->B44_PARCEL:= ''
								B44->B44_STATUS:= '2'
								
								If B44->(FieldPos('B44_DATRMB')) > 0
									B44->B44_DATRMB:= MV_PAR03
								EndIf
							B44->( MsUnlock() )
							lRetorno := .T.	
						Endif
					
					EndIf
					
					If lRetorno .AND. GetNewPar("MV_PLRESE1","1") # "0,1" .AND. lAprova
						//Posiciona no protocolo
						DbSelectArea("BOW")
						BOW->(DbSetOrder(1))
						BOW->(DbSeek(xFilial("B44")+B44->B44_PROTOC))
						                 
						// Se estiver gerando o titulo de recurso de glosa, não pode atualiza o numero do titulo no protocolo de reembolso.                           
						// O numero do titulo ficará disponivel no cabecalho da guia de recurso de glosa, tabela B44.
						If !lRecursoGlosa
							//Atualiza os dados dos títulos no protocolo		
							BOW->(RecLock('BOW',.F.))
								BOW->BOW_PREFIX	:= cPrefixo
								BOW->BOW_NUM  	:= cNumTit
								BOW->BOW_TIPO  	:= cTipo
								If BOW->(FieldPos("BOW_FORNEC")) > 0
									BOW->BOW_FORNEC	:= cCodForn
								Endif
								
								If BOW->(FieldPos("BOW_STATUS")) > 0	
									BOW->BOW_STATUS:='6' //6==Enviar financeiro
								Endif	
								
								If BOW->(FieldPos("BOW_PGMTO")) > 0
									BOW->BOW_PGMTO:= DTOC(dVenc)
								EndIf
							BOW->( MsUnlock() )
						Endif
						
						//Muda fase da GUIA para FATURADA
						BD5->(DbSetOrder(1))
						If BD5->(MsSeek(xFilial("BD5")+B44->(B44_OPEMOV+B44_CODLDP+B44_CODPEG+B44_NUMGUI)))
							BD5->(RecLock('BD5',.F.))
								BD5->BD5_FASE := '4'
							BD5->( MsUnlock() )
							
							BD6->(DbSetOrder(1))
							BD7->(DbSetOrder(11))
							If BD6->(MsSeek(xFilial("BD6")+B44->(B44_OPEMOV+B44_CODLDP+B44_CODPEG+B44_NUMGUI)))
								While !BD6->(Eof()) .And. BD6->(BD6_FILIAL+BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO) == ;
									  					  B44->(B44_FILIAL+B44_OPEMOV+B44_CODLDP+B44_CODPEG+B44_NUMGUI)
									
									BD6->(RecLock('BD6',.F.))
										BD6->BD6_FASE := '4'
									BD6->( MsUnlock() )
									
									If BD7->(MsSeek(xFilial("BD7")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_CODPAD+BD6_CODPRO)))
										While !BD7->(Eof()) .And. BD7->(BD7_FILIAL+BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_CODPAD+BD7_CODPRO) == ;
																  BD6->(BD6_FILIAL+BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_CODPAD+BD6_CODPRO)
											
											BD7->(RecLock('BD7',.F.))
												BD7->BD7_FASE := '4'
											BD7->( MsUnlock() )
											BD7->(DbSkip())
										EndDo
									EndIf
									
									BD6->(DbSkip())
								EndDo
							EndIf
						EndIf
						
						//Grava o histórico
						cNCC := cPrefixo+cNumTit+cTipTit
						PLGRVBOX(BOW->BOW_PROTOC,BOW->BOW_MATRIC,BOW->BOW_STATUS, BOW->BOW_NUMAUT, cNCC,;
						dVencto, '', BOW->BOW_CODLDP, BOW->BOW_CODPEG, BOW->BOW_ORIMOV,BOW->BOW_NPROCE )
						If PLSALIASEX("B1N")
							PRMBBXREC(B44->(B44_OPEMOV+B44_ANOAUT+B44_MESAUT+B44_NUMAUT), BOW->BOW_PROTOC ) // Baixa de quantidade no item da Receita Medica
						EndIf
						
						AADD(aDadAut, {TransForm(B44->(B44_OPEMOV+B44_ANOAUT+B44_MESAUT+B44_NUMAUT),PesqPict("BE1","BE1_NUMAUT")),;
										 B44->B44_NOMCLI, cNCC, B44->B44_PROTOC})
					EndIf
				EndIf
			EndIf	
				
				//retira o flag da guia.
			oObj:MarkRec()
		EndIf
		
		B44->(dbSkip())
	EndDo
	
	If LEN(aDadAut) > 0  		
		
		//Se mais de uma autorização foi aprovada, mostra tela com todas as aprovações.
		AutReemb(aDadAut)

	ElseIf nAut == 1 .AND. !lAut
		MsgAlert(STR0197) //"Esta Guia ja está faturada ou com título gerado."	
		
	ElseIf nAut > 1 .AND. !lAut
	
		MsgAlert(STR0198) //"Todas as Guias selecionadas estão faturadas ou com título gerado."
	Else
		
		Help("",1,"PLB44RMB")
	EndIf
	
ElseIf nAprov == 2
	
	//Altera o Status do Protocolo
	DbSelectArea("BOW")
	BOW->(DbSetOrder(1))
	BOW->(DbSeek(xFilial("B44")+B44->B44_PROTOC))
	
	BOW->(RecLock('BOW',.F.))
		BOW->BOW_STATUS:='7' //7==Não enviar financeiro
		
		If BOW->(FieldPos("BOW_PGMTO")) > 0
			BOW->BOW_PGMTO := STR0199 //"Não Autorizado"
		EndIf
		
	BOW->( MsUnlock() )
	If PLSALIASEX("B1N")
		PRMBBXREC(B44->(B44_OPEMOV+B44_ANOAUT+B44_MESAUT+B44_NUMAUT), BOW->BOW_PROTOC ) // Baixa de quantidade no item da Receita Medica
	EndIf
	
	//Grava o histórico
	PLGRVBOX(BOW->BOW_PROTOC,BOW->BOW_MATRIC,BOW->BOW_STATUS,BOW->BOW_NUMAUT, /*cNumCC*/, ;
	/*dDtBaix*/, /*cObs*/, BOW->BOW_CODLDP, BOW->BOW_CODPEG, BOW->BOW_ORIMOV,BOW->BOW_NPROCE )
	
	//Atualiza os dados do status
	B44->(RecLock('B44',.F.))
		B44->B44_STATUS:= '3'
	B44->( MsUnlock() )
	
	oObj:MarkRec()
	ALERT(STR0200) //"Concluído"
EndIf

Else
	// Este codigo abaixo poderá ser removido quando for aprovado o requisito do compatibilizador UPLPLSPB.
	// Devido á demora da aprovação do requisito, está ocorrendo problemas com a aprovação do reembolso.
	If nAprov == 1 

		If B44->B44_FORPAG == '0'
			
			lAut := .T.
			// Se a forma de pagamento for a faturar	
			DbSelectArea("BOW")
			BOW->(DbSetOrder(1))
			BOW->(DbSeek(xFilial("B44")+B44->B44_PROTOC))
			
			BOW->(RecLock('BOW',.F.))
				BOW->BOW_STATUS:='6' //7==Não enviar financeiro
				
				If BOW->(FieldPos("BOW_PGMTO")) > 0
					BOW->BOW_PGMTO:= STR0195 //"Credito na Fatura"
				EndIf
				
			BOW->( MsUnlock() )
			
			//Grava o histórico
			PLGRVBOX(BOW->BOW_PROTOC,BOW->BOW_MATRIC,BOW->BOW_STATUS,BOW->BOW_NUMAUT, /*cNumCC*/, ;
			/*dDtBaix*/, /*cObs*/, BOW->BOW_CODLDP, BOW->BOW_CODPEG, BOW->BOW_ORIMOV,BOW->BOW_NPROCE )
			
			cNCC := STR0195 //"A FATURAR"
			
			//Grava os dados no array, que é necessário para ser visualizado apos execução da rotina de aprovação.
			AADD(aDadAut, {TransForm(B44->(B44_OPEMOV+B44_ANOAUT+B44_MESAUT+B44_NUMAUT),PesqPict("BE1","BE1_NUMAUT")),;
								 B44->B44_NOMCLI, cNCC, B44->B44_PROTOC})
			
			If PLSALIASEX("B1N")
				PRMBBXREC(B44->(B44_OPEMOV+B44_ANOAUT+B44_MESAUT+B44_NUMAUT), BOW->BOW_PROTOC) // Baixa de quantidade no item da Receita Medica
			EndIf
			
		Else
		// Se a forma de pagamento for no ato
			//Gera a NCC                                              	
			lAprova := .T.
			If ExistBlock("PLSAPRRE")
				lAprova := ExecBlock("PLSAPRRE",.F.,.F.,{cProtoc,dAprov,dVenc})
			Endif
			
			If GetNewPar("MV_PLRESE1","1") == "1" .and. lAprova
				cNat     := GetNewPar("MV_PLSNTRE",'"PLS"')
				cNat     := Eval({|| &cNat })
				cTipTit  := GetNewPar("MV_PLSNCRE","NCC")
				cPrefixo := GetNewPar("MV_PLSPFRE",'"RLE"')
				cPrefixo := Eval({|| &cPrefixo })
				cNumTit  := PLSE1NUM(cPrefixo)
				
				dVencto  := dVenc
				cCodCli  := B44->B44_CODCLI
				cLoja    := B44->B44_LOJA
				nVlrPag  := B44->B44_VLRPAG
				cCodInt  := B44->B44_OPEUSR
				cCodEmp  := B44->B44_CODEMP
				cMatric  := B44->B44_MATRIC
				cTipReg  := B44->B44_TIPREG
				cConEmp  := B44->B44_CONEMP
				cVerCon  := B44->B44_VERCON
				cSubCon  := B44->B44_SUBCON
				cVerSub  := B44->B44_VERSUB
				
				If ExistBlock("PLS001CLI")
					aRetPto := ExecBlock("PLS001CLI",.F.,.F.,{cCodCli,cLoja,cNat,cPrefixo,cNumTit,cTipTit,dVencto})
					cCodCli := aRetPto[1]
					cLoja   := aRetPto[2]
					cNat    := aRetPto[3]
					cPrefixo:= aRetPto[4]
					cNumTit := aRetPto[5]
					cTipTit := aRetPto[6]
					dVencto := dVenc
				EndIf
				
				If B44->(FieldPos('B44_NROBCO')) > 0
					aAdd(aBanco,B44->B44_NROBCO) //Numero Banco
					aAdd(aBanco,B44->B44_NROAGE) //Numero Agencia
					aAdd(aBanco,B44->B44_NROCTA) //Numero Conta
				EndIf
				
				PLSGRVREM(cPrefixo,cNumTit,cCodCli,cLoja,cTipTit,dVencto,cCodInt,;
				cCodEmp,cMatric,3,nVlrPag,cConEmp,cVerCon,cSubCon,;
				cVerSub,cTipReg,cNat,aBanco)
				
				//Atualiza os dados dos títulos no protocolo
				B44->(RecLock('B44',.F.))
					B44->B44_PREFIX:= cPrefixo
					B44->B44_NUM   := cNumTit
					B44->B44_TIPO  := cTipTit
					B44->B44_PARCEL:= ''
					B44->B44_STATUS:= '2'
					If B44->(FieldPos('B44_DATRMB')) > 0
						B44->B44_DATRMB:= MV_PAR03
					EndIf
				B44->( MsUnlock() )
				
			ElseIf GetNewPar("MV_PLRESE1","1") == "0" .and. lAprova//ARRUMA SA2 TBM
				cNat     := GetNewPar("MV_PLSNTRE",'"PLS"')
				cNat     := Eval({|| &cNat })
				cTipo    := GetNewPar("MV_PLSNCRE","NCC")
				cPrefixo := GetNewPar("MV_PLSPFRE",'"RLE"')
				cPrefixo := Eval({|| &cPrefixo })                                                                          
				cNumTit  := PLSREMSE2(cPrefixo)
		        dVencto  := dVenc
				cCodCli  := B44->B44_CODCLI
				cLoja    := B44->B44_LOJA
				cCodInt  := B44->B44_OPEUSR
				cCodEmp  := B44->B44_CODEMP
				cMatric  := B44->B44_MATRIC
				cMesAut  := B44->B44_MESAUT
				cNumAut  := B44->B44_NUMAUT
				cAnoAut  := B44->B44_ANOAUT
				 
				If B44->(FieldPos('B44_NROBCO')) > 0 
					cBanco   := B44->B44_NROBCO //Numero Banco
					cAgencia := B44->B44_NROAGE //Numero Agencia
					cConta   := B44->B44_NROCTA //Numero Conta
				Else
					cBanco   := ""
					cAgencia := ""
					cConta   := ""
				Endif				  
				
				//Armazenar Referencia Arquivo BA1 ...
				nOrdBa1O  := BA1->(IndexOrd())
		        nRecBa1O  := BA1->(Recno())
		                        
				//Forcar Buscar Registro Beneficiario Titular ...
				BA1->(DbSetOrder(2))
		        BA1->(MsSeek(xFilial("BA1")+cCodInt+cCodEmp+cMatric+"00"))
		
				//Setar Ordem Arquivo SA2 - Cadastro Fornecedores (SA2) ...
				SA2->(DbSetOrder(3))
				
				//Verifico Se Eh Beneficiario Titular ...
				If AllTrim(BA1->BA1_TIPUSU) $ "T" // Titular ????
					lFoundSA2 := (!Empty(BA1->BA1_CPFUSR) .And. SA2->(DbSeek(xFilial("SA2")+BA1->BA1_CPFUSR)))  //1a Vez .F. e na 2a Vez .T.
				Else //Se Nao Eh Titular 
					lFoundSA2 := .T. //Para nao acessar Area Criacao Cadastro SA2.
				EndIf
				
				//pode ter cliente que quer usar a busca por nome
				If GetNewPar("MV_PLRENOM","1") == "1"
				   SA2->(DbSetOrder(2))
				   lFoundSA2 := SA2->(dbSeek(xFilial("SA2")+SA2->A2_NOME))  				                  
			    Endif
			    
			    //busco o banco caso nao tenha sido informado ainda
				If !(lFoundSA2)
					If Empty(cBanco) .or. Empty(cAgencia) .or. Empty(cConta)
						BA3->(DbSetORder(1))
						BA3->(MsSeek(xFilial("BA3") + BA1->BA1_CODINT + BA1->BA1_CODEMP + BA1->BA1_CODEMP + BA1->BA1_CONEMP + BA1->BA1_VERCON + BA1->BA1_SUBCON + BA1->BA1_VERSUB))
		
						cBanco   := BA3->BA3_BCOCLI
						cAgencia := BA3->BA3_AGECLI
						cConta   := BA3->BA3_CTACLI                              
					EndIf
		
					SA2->(RecLock("SA2",.T.))
						SA2->A2_FILIAL	 := xFilial("SA2")
						SA2->A2_COD		 := GetSX8Num("SA2","A2_COD")  
						SA2->A2_LOJA	     := '01'
						SA2->A2_NOME	     := BA1->BA1_NOMUSR 
						SA2->A2_CGC		 := BA1->BA1_CPFUSR
						SA2->A2_TEL		 := BA1->BA1_TELEFO
						SA2->A2_FAX       := BA1->BA1_TELEFO
						SA2->A2_NREDUZ	 := BA1->BA1_NOMUSR
						SA2->A2_BAIRRO	 := BA1->BA1_BAIRRO
						SA2->A2_MUN		 := BA1->BA1_MUNICI
						SA2->A2_EST		 := BA1->BA1_ESTADO
						SA2->A2_END		 := BA1->BA1_ENDERE
						SA2->A2_TIPO 	 := "F"
						SA2->A2_EMAIL     := BA1->BA1_EMAIL
						SA2->A2_BANCO     := cBanco
						SA2->A2_AGENCIA   := cAgencia
						SA2->A2_NUMCON    := cConta
					SA2->(MsUnlock())
					SA2->(ConfirmSX8())
				EndIf
				
				//Atualizo Variaveis do Fornecedor ...
			    cCodForn := SA2->A2_COD
				cLoja    := SA2->A2_LOJA
				
				//Reposicionar Beneficiario ...
				BA1->(DbSetOrder(nOrdBa1O))
				BA1->(DbGoTo(nRecBa1O))						
		
				nVlrPag  := B44->B44_VLRPAG
				
				If ExistBlock("PLS002FOR")
					aRetPto  := ExecBlock("PLS002FOR",.F.,.F.,{cCodForn,cLoja,cNat,cPrefixo,cNumTit,cTipo,dVencto,cCodInt,cCodEmp,cMatric})
					cCodForn := aRetPto[1]
					cLoja    := aRetPto[2]
					cNat     := aRetPto[3]
					cPrefixo := aRetPto[4]
					cNumTit  := aRetPto[5]
					cTipo    := aRetPto[6]
					dVencto  := aRetPto[7]
				EndIf
				
				aCampos :={	{"E2_FILIAL"    ,xFilial("SE2")     ,NIL},;
							{"E2_PREFIXO"	,cPrefixo           ,Nil},;
							{"E2_NUM"		,cNumTit            ,Nil},;
							{"E2_PARCELA"	,Space(Len(SE2->E2_PARCELA))           ,Nil},;
							{"E2_TIPO"		,cTipo              ,Nil},;
							{"E2_FORNECE"	,cCodForn           ,Nil},;
							{"E2_LOJA"		,cLoja              ,Nil},;   
							{"E2_NOMFOR"    ,posicione("SA2",1,xFilial("SA2")+cCodForn+cLoja,"A2_NREDUZ"),Nil},;
							{"E2_EMISSAO"	,dDataBase          ,NIL},;
							{"E2_EMIS1"     ,dDataBase          ,NIL},;
							{"E2_VENCTO"	,dVencto            ,NIL},;
							{"E2_VENCREA"   ,DataValida(dVencto),NIL},;
							{"E2_VENCORI"   ,dVencto            ,NIL},;
							{"E2_MOEDA"     ,01                 ,NIL},;
							{"E2_VALOR"		,nVlrPag			,Nil},;
							{"E2_VLCRUZ"	,nVlrPag            ,Nil},;
							{"E2_SALDO"		,nVlrPag            ,Nil},;
							{"E2_DECRESC"   ,0		            ,NIL},;
							{"E2_ACRESC"    ,0		            ,NIL},;
							{"E2_PLLOTE"    ,cMesAut+cNumAut    ,NIL},;
							{"E2_PLOPELT"   ,""		            ,NIL},;
							{"E2_CODRDA"    ,""                 ,NIL},;
							{"E2_ANOBASE"   ,cAnoAut            ,NIL},;
							{"E2_MESBASE"   ,cMesAut            ,NIL},;
							{"E2_NATUREZ" 	,cNat				,NIL},;
							{"E2_DESDOBR" 	,"N"				,NIL},;
							{"E2_DIRF" 		,"2"				,NIL},;
							{"E2_HIST" 		,"PAGTO. REEMBOLSO"	,NIL},;
							{"E2_ORIGEM"	,"PLSA090"			,NIL},;
							{"E2_FORBCO" 		,cBanco				,NIL},;
							{"E2_FORAGE" 		,cAgencia				,NIL},;
							{"E2_FORCTA" 		,cConta				,NIL}}
							
						
				lMsErroAuto := .F.
				
				MsExecAuto({ | a,b | Fina050(a,b) }, aCampos, 3)
				
				If lMsErroAuto
					DisarmTransaction()
					MostraErro()
					lRetorno := .F.
				Else
					B44->(RecLock('B44',.F.))
						B44->B44_PREFIX:= cPrefixo
						B44->B44_NUM   := cNumTit
						B44->B44_TIPO  := cTipo
						B44->B44_PARCEL:= ''
						B44->B44_STATUS:= '2'
						If B44->(FieldPos('B44_DATRMB')) > 0
							B44->B44_DATRMB:= MV_PAR03
						EndIf
					B44->( MsUnlock() )
					lRetorno := .T.	
				Endif
			
			EndIf
			
			If lRetorno .AND. GetNewPar("MV_PLRESE1","1") # "0,1" .AND. lAprova
				//Posiciona no protocolo
				DbSelectArea("BOW")
				BOW->(DbSetOrder(1))
				BOW->(DbSeek(xFilial("B44")+B44->B44_PROTOC))
				                 
				// Se estiver gerando o titulo de recurso de glosa, não pode atualiza o numero do titulo no protocolo de reembolso.                           
				// O numero do titulo ficará disponivel no cabecalho da guia de recurso de glosa, tabela B44.
				If !lRecursoGlosa
					//Atualiza os dados dos títulos no protocolo		
					BOW->(RecLock('BOW',.F.))
						BOW->BOW_PREFIX	:= cPrefixo
						BOW->BOW_NUM  	:= cNumTit
						BOW->BOW_TIPO  	:= cTipo
						
						If BOW->(FieldPos("BOW_FORNEC")) > 0
							BOW->BOW_FORNEC	:= cCodForn
						Endif	
						
						If BOW->(FieldPos("BOW_STATUS")) > 0
							BOW->BOW_STATUS:='6' //6==Enviar financeiro
						Endif	
						
						If BOW->(FieldPos("BOW_PGMTO")) > 0
							BOW->BOW_PGMTO:= DTOC(dVenc)
						EndIf
					BOW->( MsUnlock() )
				Endif
				
				//Muda fase da GUIA para FATURADA
				BD5->(DbSetOrder(1))
				If BD5->(MsSeek(xFilial("BD5")+B44->(B44_OPEMOV+B44_CODLDP+B44_CODPEG+B44_NUMAUT)))
					BD5->(RecLock('BD5',.F.))
						BD5->BD5_FASE := '4'
					BD5->( MsUnlock() )
					
					BD6->(DbSetOrder(1))
					BD7->(DbSetOrder(11))
					If BD6->(MsSeek(xFilial("BD6")+B44->(B44_OPEMOV+B44_CODLDP+B44_CODPEG+B44_NUMAUT)))
						While !BD6->(Eof()) .And. BD6->(BD6_FILIAL+BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO) == ;
							  					  B44->(B44_FILIAL+B44_OPEMOV+B44_CODLDP+B44_CODPEG+B44_NUMAUT)
							
							BD6->(RecLock('BD6',.F.))
								BD6->BD6_FASE := '4'
							BD6->( MsUnlock() )
							
							If BD7->(MsSeek(xFilial("BD7")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_CODPAD+BD6_CODPRO)))
								While !BD7->(Eof()) .And. BD7->(BD7_FILIAL+BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_CODPAD+BD7_CODPRO) == ;
														  BD6->(BD6_FILIAL+BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_CODPAD+BD6_CODPRO)
									
									BD7->(RecLock('BD7',.F.))
										BD7->BD7_FASE := '4'
									BD7->( MsUnlock() )
									BD7->(DbSkip())
								EndDo
							EndIf
							
							BD6->(DbSkip())
						EndDo
					EndIf
				EndIf
				
				//Grava o histórico
				cNCC := cPrefixo+cNumTit+cTipTit
				PLGRVBOX(BOW->BOW_PROTOC,BOW->BOW_MATRIC,BOW->BOW_STATUS, BOW->BOW_NUMAUT, cNCC,;
				dVencto, '', BOW->BOW_CODLDP, BOW->BOW_CODPEG, BOW->BOW_ORIMOV,BOW->BOW_NPROCE )
				If PLSALIASEX("B1N")
					PRMBBXREC(B44->(B44_OPEMOV+B44_ANOAUT+B44_MESAUT+B44_NUMAUT), BOW->BOW_PROTOC ) // Baixa de quantidade no item da Receita Medica
				EndIf
				
				AADD(aDadAut, {TransForm(B44->(B44_OPEMOV+B44_ANOAUT+B44_MESAUT+B44_NUMAUT),PesqPict("BE1","BE1_NUMAUT")),;
								 B44->B44_NOMCLI, cNCC, B44->B44_PROTOC})
			EndIf
		EndIf
	
		If LEN(aDadAut) > 0  		
			
			//Se mais de uma autorização foi aprovada, mostra tela com todas as aprovações.
			AutReemb(aDadAut)
	
		ElseIf nAut == 1 .AND. !lAut
			MsgAlert(STR0197) //"Esta Guia ja está faturada ou com título gerado."	
			
		ElseIf nAut > 1 .AND. !lAut
		
			MsgAlert(STR0198) //"Todas as Guias selecionadas estão faturadas ou com título gerado."
		Else
			
			Help("",1,"PLB44RMB")
		EndIf
		
	ElseIf nAprov == 2
	
		//Altera o Status do Protocolo
		DbSelectArea("BOW")
		BOW->(DbSetOrder(1))
		BOW->(DbSeek(xFilial("B44")+B44->B44_PROTOC))
		
		BOW->(RecLock('BOW',.F.))
			BOW->BOW_STATUS:='7' //7==Não enviar financeiro
			
			If BOW->(FieldPos("BOW_PGMTO")) > 0
				BOW->BOW_PGMTO := STR0199 //"Não Autorizado"
			EndIf
			
		BOW->( MsUnlock() )
		If PLSALIASEX("B1N")
			PRMBBXREC(B44->(B44_OPEMOV+B44_ANOAUT+B44_MESAUT+B44_NUMAUT), BOW->BOW_PROTOC ) // Baixa de quantidade no item da Receita Medica
		EndIf
		
		//Grava o histórico
		PLGRVBOX(BOW->BOW_PROTOC,BOW->BOW_MATRIC,BOW->BOW_STATUS,BOW->BOW_NUMAUT, /*cNumCC*/, ;
		/*dDtBaix*/, /*cObs*/, BOW->BOW_CODLDP, BOW->BOW_CODPEG, BOW->BOW_ORIMOV,BOW->BOW_NPROCE )
		
		//Atualiza os dados do status
		B44->(RecLock('B44',.F.))
			B44->B44_STATUS:= '3'
		B44->( MsUnlock() )
		
		oObj:MarkRec()
		ALERT(STR0200) //"Concluído"
	EndIf
	
EndIf



End Transaction 

Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ APROVFIN   ³ Autor ³ Everton M. Fernandes³ Data ³ 20.04.07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Exibir dados da autorizacao/liberacao efetuada             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
/*/
Function APROVFIN(cNomUser, cNCC, cDescri)

LOCAL oDlg
LOCAL oFontNum
LOCAL oFontAutor
LOCAL oFontTit
LOCAL oSay

LOCAL oBot01

DEFAULT cDescri := STR0053 //"Dados do reembolso "

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define fontes utilizadas somente nesta funcao...                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DEFINE FONT oFontNum NAME "Arial" SIZE 000,-016 BOLD
DEFINE FONT oFontAutor NAME "Arial" SIZE 000,-019 BOLD
DEFINE FONT oFontTit NAME "Arial" SIZE 000,-011 BOLD

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Mostra Resumo da Autorizacao...                                          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DEFINE MSDIALOG oDlg TITLE cDescri FROM 009,000 TO 018,060 OF GetWndDefault()  

	oBot01 := SButton():New(048, 005, 1, {|| oDlg:End() },,.T.)
	oBot01:cToolTip := STR0055 //"Fechar Tela"	
	
	@ 007,005 SAY oSay PROMPT STR0058  SIZE 220,010 OF oDlg PIXEL //"Usuario  
	@ 006,045 MSGET cNomUser           SIZE 185,010 OF oDlg WHEN .F. PIXEL FONT oFontTit COLOR CLR_HBLUE

	@ 027,005 SAY oSay PROMPT STR0142 SIZE 220,010 OF oDlg PIXEL //"Título Gerado"
	@ 027,045 MSGET cNCC              SIZE 185,010 OF oDlg WHEN .F. PIXEL FONT oFontTit COLOR CLR_HBLUE

	ACTIVATE MSDIALOG oDlg CENTERED

Return


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³ PL001ALeg  ³ Autor ³Everton M. Fernandes.³ Data ³ 20.02.13 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ Exibe a legenda...                                         ³±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PL001ALeg()


BrwLegenda(STR0160,STR0161 ,aCdCores) //"Protocolo de Reembolso"###"Status"


Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³ PLSB45NF   ³ Autor ³Everton M. Fernandes.³ Data ³ 20.02.13 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ Valida o numero da NF digitado                             ³±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSB45NF()
Local lRet 	:= .T.

DbSelectArea("B45")
B45->(DbSetOrder(3))
If B45->(FieldPos("B45_NF"))>0
	 
	If !Empty(M->B45_NF)
		//Valida banco
		lRet := B45->(DbSeek(xFilial("B45") + M->B45_CPFCGC + M->B45_NF))
	Else
		lRet := .T.
	EndIf
	
	If lRet
		MsgAlert(STR0162)//"Já existe uma NF cadastrada com este número e CNPJ"
	EndIf
EndIf

Return !lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³ PLSB44PR   ³ Autor ³Everton M. Fernandes.³ Data ³ 20.02.13 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ Valida o numero da NF digitado                             ³±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSB44PR()
Local lRet 	:= .T.        

If B44->(FieldPos("B44_PROTOC")) > 0
	lRet := Vazio(M->B44_PROTOC)
EndIf  

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PLSA001A  ºAutor  ³Microsiga           º Data ³  07/01/13   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PLR001A(cProtoc)

If Existblock("PLSR998")
	ExecBlock("PLSR998",.F.,.F.,{cProtoc})
	
Else
	PLSR998(cProtoc)
	
Endif

Return()

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³PLSA001SEQ³ Autor ³ Daher		            ³ Data ³ 13.06.00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Cria Sequencia											  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/                                                                            
Function PLS001ASEQ()

LOCAL cRet
If ValType(oBrwPro) == "O"
   cRet := PLSINCRE("B1N_SEQUEN",oBrwPro)
Else
   cRet := PLSINCRE("B1N_SEQUEN")
Endif              

Return(cRet)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³PlsGrvIte³ Autor ³ Thiago		            ³ Data ³ 13.06.14 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³																	  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/     
Static Function PlsGrvIte(nOpc, aColsIte, aHeadIte)
Local aArea 	:= getArea()
Local nFor		:= 0
Local lAchou	:= .F.
LOCAL nLen		:= Len(aColsIte)
LOCAL nHeader := Len(aHeadIte)
LOCAL nAcols	:= 0

nB1NItem   := aScan(aHeadIte, {| aVet | AllTrim(aVet[2]) == "B1N_SEQUEN"})

For nFor :=1 To nLen
	B1N->(DbSetOrder(2))
	lAchou := B1N->(MsSeek(xFilial("B1N") + M->BOW_PROTOC + aColsIte[nFor, nB1NItem] ))
	If aColsIte[nFor, nHeader +1 ]== .T.  .OR. nOpc == K_Excluir // Se a linha esta deletada na get e achou o kra no banco
		If lAchou .And. (nOpc == K_Alterar  .OR. nOpc == K_Excluir)
			RecLock("B1N", .F., .F. )
			DbDelete()
			MsUnlock()
			WriteSx2("B1N")
		EndIf
	Else
		
		If !EMPTY(M->BOW_MUNATE)
			For nAcols := 1 To nLen
				aColsIte[nAcols][GdFieldPos("B1N_EST",aHeadIte)] 	 := M->BOW_UFATE
				aColsIte[nAcols][GdFieldPos("B1N_CODMUN",aHeadIte)] := M->BOW_MUNATE
				aColsIte[nAcols][GdFieldPos("B1N_DESMUN",aHeadIte)] := M->BOW_DESMUN
			Next
		EndIf
		
		RecLock("B1N", !lAchou )
			HS_GRVCPO("B1N", aColsIte, aHeadIte, nFor)
			B1N->B1N_FILIAL := xFilial("B1N")
			B1N->B1N_PROTOC := M->BOW_PROTOC		
		MsUnlock()
		
	EndIf
Next
RestArea(aArea)
Return()

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³PlVldB1N³ Autor ³ Tabosa	               ³ Data ³ 13.02.14 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³  Validação dos campos da tabela de itens do protocolo	  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PlVldB1N()
Local cCpo     := ReadVar()
Local lRet 	   := .T. 

If "B1N_CODPAD" $ cCpo
	If (lRet := Vazio() .OR. BR4->(ExistCpo('BR4',M->B1N_CODPAD,1)))
		cCodTab := &(cCpo)
	EndIf
ElseIf "B1N_CODPRO" $ cCpo
	If (lRet := Vazio() .OR. BR8->(ExistCpo('BR8',cCodTab+M->B1N_CODPRO,1)))
	    
	    // Valida se o procedimentro selecionado pode ser reembolsado 
		If ALLTRIM(Posicione("BR8",1,xFilial("BR8") + cCodTab + M->B1N_CODPRO,"BR8_PODREM")) == "0"
			MSGSTOP( STR0284, STR0285 ) //"Procedimento não permite reembolso (Tabela Padrão)"--"Procedimento"
			
			lRet := .F.
		Else
			M->B1N_DESPRO := ALLTRIM(Posicione("BR8",1,xFilial("BR8")+cCodTab+M->B1N_CODPRO,"BR8_DESCRI"))
		EndIf 
	Endif	
EndIf

Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³P001AEXCG³ Autor ³ Tabosa	               ³ Data ³ 13.02.14 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Excluir protocolo e itens Generico    						  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function P001AEXCG(cProtoc)
Local aArea 	:= getArea()
Local cOpeProt := PLSINTPAD()

BOW->(DbSetOrder(1))
If BOW->(MsSeek(xFilial("BOW") + cProtoc ))
	If AllTrim(BOW->BOW_NUMAUT) == ""
		
		// *#% Exclui Historico %#*
		DbSelectArea("BOX")
		BOX->(DbSetOrder(1))

		If BOX->(DbSeek(xFilial("BOX") + cOpeProt + BOW->BOW_PROTOC))
			While !BOX->(Eof()) .And. BOX->(BOX_FILIAL+BOX_CODOPE+BOX_PROTOC) == ;
				BOW->(BOW_FILIAL+BOW_OPEMOV+BOW_PROTOC)
				BOX->(RecLock('BOX',.F.))
				BOX->(DbDelete())
				BOX->(DbSkip())
				BOX->( MsUnlock() )
			EndDo
		EndIf
		// *#% Exclui itens Reemb Benef %#*
		DbSelectArea("B1N")
		B1N->(DbSetOrder(1))

		If B1N->(DbSeek(xFilial("B1N") + BOW->BOW_PROTOC))
			While !B1N->(Eof()) .And. B1N->(B1N_FILIAL+B1N_PROTOC) == ;
				BOW->(BOW_FILIAL+BOW_PROTOC)
				B1N->(RecLock('B1N',.F.))
				B1N->(DbDelete())
				B1N->(DbSkip())
				B1N->( MsUnlock() )
			EndDo
		EndIf
		
		BOW->(RecLock('BOW',.F.))
		BOW->(DbDelete())
		BOW->( MsUnlock() )
	EndIf
EndIf
RestArea(aArea)
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³PRetRecMed³ Autor ³ Tabosa	               ³ Data ³ 13.02.14 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Retorna o sequencial ou a unidade da receita medica cadastrada 
valida   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PRetRecMed(cBenef, cCodPad, cCodPro)
LOCAL cSeqRec := ""
LOCAL aArea 	:= getArea()

B7D->(DbSetOrder(2))
If B7D->(MsSeek(xFilial("B7D") +cBenef+cCodPad+cCodPro ))
	While !B7D->(Eof()) .AND. B7D->(B7D_FILIAL+B7D_BENEFI+B7D_CODPAD+B7D_CODMED) == xFilial("B7D")+cBenef+ cCodPad+ cCodPro 
			
		Return(B7D->B7D_UNICON)
		B7D->(DbSkip())	
	EndDo
EndIf
RestArea(aArea)
Return(cSeqRec)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³PRMBBXREC³ Autor ³ Tabosa	              ³ Data ³ 13.02.14 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Baixa na quantidade autorizada da receita medica           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PRMBBXREC(cChave, cProtoc)
LOCAL aArea 	:= getArea()
LOCAL nQtdG	:= 0

If !EMPTY(cProtoc)
	B45->(dbSetorder(1))                                                                                        
	If B45->( dbSeek(xFilial("B45")+cChave ) )
		While !B45->(Eof()) .AND. B45->(B45_FILIAL+B45_OPEMOV+B45_ANOAUT+B45_MESAUT+B45_NUMAUT) == xFilial("B45") +  cChave
			If !Empty(B45->B45_SEQB1N)
				B1N->(DbSetOrder(2))
				If B1N->(MsSeek(xFilial("B1N") + cProtoc+B45->B45_SEQB1N)) .AND. !Empty(B1N->B1N_SEQMED)
					nQtdG := B1N->B1N_QTDMED
					B7D->(DbSetOrder(3))
					If B7D->(MsSeek(xFilial("B7D") + B1N->( B1N_CODREC + B1N_CODMED )))
						RecLock("B7D",.F.)
							B7D->B7D_QTDEXE := (B7D->B7D_QTDEXE + nQtdG)
						MsUnlock()
					EndIf				
				EndIf
			EndIF
			B45->(DbSkip())
		EndDo	
	EndIf
EndIf
RestArea(aArea)
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³PLSGERAUT³ Autor ³ Thiago Guilherme       ³ Data ³ 06.06.14 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Cria guia de autorizacao de reembolso a partir da guia de 
				 protocolo de reembolso									   ±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSGERAUT()

//Necessário a condição, pois após a inclusão a rotina é executada mais uma vez
If !__lExec .OR. BOW->BOW_STATUS == "3"
	
	If BOW->BOW_STATUS == "3"
		PL001MOV("BOW",Recno(),9)
		__lExec := .T.
	Else
		alert(STR0201) //"A guia deve estar com o status deferido."
	EndIf
Else
	__lExec := .F.
EndIf

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³PLSEXITRE³ Autor ³ Thiago Guilherme       ³ Data ³ 06.06.14 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ So permite exclusao do item depois de confirmação	        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function  PLSEXITRE(lRetArray)
LOCAL oDlg
LOCAL cMotivo
LOCAL oMemo
LOCAL cMsg := STR0202//"O motivo deve conter mais de 5 caracteres."
LOCAL aButtons := {}
LOCAL nOpca    := 0
LOCAL bOK      := { || IF(!Empty(cMotivo) .AND. LEN(cMotivo) >= 5 ,(nOpca := 1, oDlg:End()),(alert(cMsg))) }
LOCAL bCancel  := { || nOpca := 0, oDlg:End() }
LOCAL cSequen

DEFAULT lRetArray := .F.

If  M->BOW_STATUS $ "0,1,2"
	If lRetArray
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		   //³ Define dialogo...                                                   ³
		   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		   DEFINE MSDIALOG oDlg TITLE STR0203 FROM 009,000 TO 019,050 OF GetWndDefault() //"Digite o motivo da exclusão da receita"
		   
		   @ 005,005 Get oMemo VAR cMotivo Memo SIZE 190,050 OF oDlg PIXEL NO BORDER  
		   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		   //³ Ativa o dialogo...                                                  ³
		   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		   ACTIVATE MSDIALOG oDlg CENTERED ON INIT EnchoiceBar(oDlg,bOK,bCancel,.F.,aButtons)
		   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		   //³ Caso seja confirmado atualiza ne enchoice nos respectivos campos    ³
		   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		   If nOpca == K_OK
			   aDelItens := {}
			   AADD(aDelItens, {cMotivo,.T.} )
			        	
			Else
				 Return .F.
			Endif
	Else
		If oBrwPro:acols[oBrwPro:obrowse:nAt][1] != "DISABLE"  
		   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		   //³ Define dialogo...                                                   ³
		   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		   DEFINE MSDIALOG oDlg TITLE STR0204 FROM 009,000 TO 019,050 OF GetWndDefault() //"Digite o motivo da rejeição do procedimento"
		   
		   @ 005,005 Get oMemo VAR cMotivo Memo SIZE 190,050 OF oDlg PIXEL NO BORDER  
		   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		   //³ Ativa o dialogo...                                                  ³
		   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		   ACTIVATE MSDIALOG oDlg CENTERED ON INIT EnchoiceBar(oDlg,bOK,bCancel,.F.,aButtons)
		   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		   //³ Caso seja confirmado atualiza ne enchoice nos respectivos campos    ³
		   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		   If nOpca == K_OK
			   AADD(aDelItens, {cMotivo,oBrwPro:acols[oBrwPro:obrowse:nAt][GdFieldPos("B1N_CODPRO",oBrwPro:aHeader)] } )   
				oBrwPro:acols[oBrwPro:obrowse:nAt][1] 	:= "DISABLE"
				oBrwPro:Refresh()  	
			EndIf
		Else
		
			oBrwPro:acols[oBrwPro:obrowse:nAt][1] 	:= "ENABLE"
			oBrwPro:Refresh()
		Endif
	EndIf
	
	If lRetArray
		Return aDelItens
	EndIf
Else
	MsgAlert("O status do protocolo não permite glosar o item.",STR0049)
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim da Rotina														³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return(.T.)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³VisMotExc³ Autor ³ Thiago Guilherme       ³ Data ³ 06.06.14 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ retorna o motivos da exclusao do item do reembolso	        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function VisMotExc()

LOCAL oDlg
LOCAL cMotivo
LOCAL oMemo
LOCAL bCancel  := { || nOpca := 0, oDlg:End() }
LOCAL bOK      := { || nOpca := 1, oDlg:End() }

If oBrwPro:acols[oBrwPro:obrowse:nAt][1] == "DISABLE"

	dbSelectArea("B14")
	dbSetOrder(1)
	
	If dbSeek(xFilial("B14") + BOW->BOW_PROTOC + oBrwPro:acols[oBrwPro:obrowse:nAt][GdFieldPos("B1N_CODPRO",oBrwPro:aHeader)])
	
		DEFINE MSDIALOG oDlg TITLE STR0205 FROM 009,000 TO 019,050 OF GetWndDefault() //"Motivo de Glosa"
	   
	   @ 005,005 Get oMemo VAR B14->B14_MOTIVO Memo SIZE 190,053 OF oDlg PIXEL NO BORDER  
	 	oMemo:lReadOnly := .T.
	 	
	   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	   //³ Ativa o dialogo...                                                  ³
	   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	   ACTIVATE MSDIALOG oDlg CENTERED ON INIT EnchoiceBar(oDlg,bOK,bCancel,.F.)
	Else
		Help("",1,"PLB1N002")
	EndIf
ELse
	Help("",1,"PLB1N001")
EndIf
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³PLSMTPROT³ Autor ³ Thiago Guilherme       ³ Data ³ 06.06.14 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Motivo de reembolso reprovado					               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PLSMTPROT()
LOCAL oDlg
LOCAL cMotivo
LOCAL oMemo
LOCAL cMsg := STR0202//"O motivo deve conter mais de 5 caracteres."
LOCAL aButtons := {}
LOCAL nOpca    := 0
LOCAL bOK      := { || IF(!Empty(cMotivo) .AND. LEN(cMotivo) >= 5 ,(nOpca := 1, oDlg:End()),(alert(cMsg))) }
LOCAL bCancel  := { || nOpca := 0, oDlg:End() }
LOCAL cSequen

	   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	   //³ Define dialogo...                                                   ³
	   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	   DEFINE MSDIALOG oDlg TITLE STR0206 FROM 009,000 TO 019,050 OF GetWndDefault() //"Digite o motivo"
	   
	   @ 005,005 Get oMemo VAR cMotivo Memo SIZE 190,050 OF oDlg PIXEL NO BORDER  
	   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	   //³ Ativa o dialogo...                                                  ³
	   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	   ACTIVATE MSDIALOG oDlg CENTERED ON INIT EnchoiceBar(oDlg,bOK,bCancel,.F.,aButtons)
	   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	   //³ Caso seja confirmado atualiza ne enchoice nos respectivos campos    ³
	   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	   If nOpca == K_OK
		   
			If LEN(cMotivo) > 5

				BOW->( RecLock("BOW",.F.) )
				BOW->BOW_MOTIND := cMotivo
				BOW->( MsUnLock() )
			Else
				Return .F.
			EndIf
	   Else
	   		Return .F.
	   EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim da Rotina														³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return(.T.)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³PLSTIPDOC³ Autor ³ Thiago Guilherme       ³ Data ³ 06.06.14 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ retorna o Tipo de documento para o reembolso	               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PLSTIPDOC()

LOCAL cDescTipo := ""

dbSelectArea("BBS")

BBS->( dbGoTop())

While BBS->( EOF())
	cDescTipo := BBS->BBS_DESCRI + ";" 
EndDo 

Return cDescTipo

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³AutReemb³ Autor ³ Thiago Guilherme       ³ Data ³ 06.06.14 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Retorna os dados das autorizações		       	        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function AutReemb(aDadAut)

LOCAL oBrowUsr
LOCAL oDlg
LOCAL bOK      	:= { || nOpca := 1, oDlg:End() }
LOCAL bCancel  	:= { || nOpca := 0, oDlg:End() }

If LEN(aDadAut) > 0

		DEFINE MSDIALOG oDlg TITLE STR0207 FROM 030,020 TO 050,105 OF GetWndDefault() //"Reembolsos Aprovados" 
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ cria as colunas e insere os dados correspondete a cada coluna     ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		oBrowUsr := TcBrowse():New( 003 , 003, 330, 130,,,, oDlg,,,,,,,,,,,, .F.,, .T.,, .F., )
			
		oBrowUsr:AddColumn(TcColumn():New(STR0208,nil,; //"Número Autorização" 
		         nil,nil,nil,nil,055,.F.,.F.,nil,nil,nil,.F.,nil))
		         oBrowUsr:ACOLUMNS[1]:BDATA     := { || aDadAut[oBrowUsr:nAt,1] }
		         
		oBrowUsr:AddColumn(TcColumn():New(STR0209,nil,; //"Usuário" 
		         nil,nil,nil,nil,055,.F.,.F.,nil,nil,nil,.F.,nil))
		         oBrowUsr:ACOLUMNS[2]:BDATA     := { || aDadAut[oBrowUsr:nAt,2] }
		         
		oBrowUsr:AddColumn(TcColumn():New(STR0210,nil,; //"Título / Fatura" 
		         nil,nil,nil,nil,055,.F.,.F.,nil,nil,nil,.F.,nil))
		         oBrowUsr:ACOLUMNS[3]:BDATA     := { || aDadAut[oBrowUsr:nAt,3] }
						
		oBrowUsr:AddColumn(TcColumn():New(STR0211,nil,; //"Protoc. Vinculado" 
		         nil,nil,nil,nil,055,.F.,.F.,nil,nil,nil,.F.,nil))
		         oBrowUsr:ACOLUMNS[4]:BDATA     := { || aDadAut[oBrowUsr:nAt,4] }
						
		oBrowUsr:SetArray(aDadAut)
		
		ACTIVATE MSDIALOG oDlg ON INIT EnChoiceBar(oDlg,bOK,bCancel,.F.,{}) CENTER
EndIf

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³RetPerg³ Autor ³ Thiago Guilherme       ³ Data ³ 06.06.14 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Retorna pergunte de acordo com o tipo de pagamento que pode³±±
ser fatura ou tiulo no financeiro												³±±.
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
function RetPerg(oObj,cMark)

LOCAL lTit		 := .F.
LOCAL cPerg
LOCAL nRec := B44->(Recno())

//pergunte para guias que irão gerar títulos.
cPerg := "PLSAPR"

//verifica se uma das guia selecionadas, a forma de pagamento é via titulo,
//dessa forma, o pergunte retornado será de acordom co calendario de pagemento
//e as guias que são faturadas, não sofrerão alterações.
B44->(dbGoTop())
While !B44->(Eof()) 
	If oObj:IsMark(cMark) .AND. B44->B44_FORPAG == "1"
		lTit := .T.
		
		EXIT
	Endif
	
	B44->(dbSkip())
EndDo	

B44->(DbGoTo(nRec))

//Se não encontrou nenhuma guia onde o tipo de pagamento é por título, 
//o pergunte é modificado para trazer apenas a data do parecer, não
//permitindo incluir uma data de pagamento, ja que o pagamento será na
//folha de pagamento.
If B44->B44_FORPAG == "0" .AND. !lTit
	
	cPerg := "PLSAPR1"
	
	If SX1->(DbSeek(Padr("PLSAPR1",Len(SX1->X1_GRUPO))+"02"))
	  	RecLock("SX1",.F.)
      	SX1->X1_CNT01 := DTOS(DATE())
	  	SX1->(MsUnlock())
	EndIf
ElseIf lTit
	
	//Se existe uma guia onde a forma de pagamento é via titulo financeiro,
	//o sistema verifica se existe um calendário de pagamento configurado e
	//retorna a data no campo da data do parecer.
	If PLSALIASEX("B1K")
	
			cSQLx1 := "Select * From " + RetSQLName("B1K")
			cSQLx1 += " Where B1K_CODINT = '" + BA3->BA3_CODINT + "' "
			cSQLx1 += " And B1K_DATINI <= '" + DTOS(DATE()) + "' AND B1K_DATFIN >= " + DTOS(DATE()) 
			cSQLx1 += " And " + RetSQLName("B1K")+".D_E_L_E_T_ = ' ' "
			PLSQuery(cSQLx1,"TrbCldPag")
			
			If !TrbCldPag->(EOF())
				
				If SX1->(DbSeek(Padr("PLSAPR",Len(SX1->X1_GRUPO))+"03"))
				  	RecLock("SX1",.F.)
			      	SX1->X1_CNT01 := DTOS(TrbCldPag->B1K_DATPRE)
				  	SX1->(MsUnlock())
				EndIf
			Else
			  	If SX1->(DbSeek(Padr("PLSAPR",Len(SX1->X1_GRUPO))+"03"))
				  	RecLock("SX1",.F.)
			      	SX1->X1_CNT01 := ""
				  	SX1->(MsUnlock())
				EndIf
			EndIf
			
			If SX1->(DbSeek(Padr("PLSAPR",Len(SX1->X1_GRUPO))+"02"))
			  	RecLock("SX1",.F.)
		      	SX1->X1_CNT01 := DTOS(DATE())
			  	SX1->(MsUnlock())
			EndIf
			
			TRBCLDPAG->(DbCloseArea())	
	EndIf
EndIf

Return cPerg

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³AtuCmpB1N³ Autor ³ Thiago Guilherme       ³ Data ³ 06.06.14 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Atualiza campo B1N_VLRREE de acordo com a valoração da guia
de autorização de reembolso												³±±.
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function AtuCmpB1N(oGrid, lExc)

LOCAL nI
DEFAULT lExc := .F.
	For nI := 1 To LEN(oGrid:aCols)
		   		
		DbSelectArea("B1N")
		dbSetOrder(2)
		If DbSeek(xFilial("B1N") + M->B44_PROTOC + oGrid:aCols[nI][GdFieldPos("B45_SEQB1N",oGrid:aHeader)])
		
			B1N->(RecLock('B1N',.F.))
			B1N->B1N_VLRREE:= IIf(lExc,0, oGrid:aCols[nI][GdFieldPos("B45_VLRPAG",oGrid:aHeader)])
			B1N->( MsUnlock() )
		EndIf
	Next
Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AtCmpoB1N ºAutor  ³ TOTVS              º Data ³ 01/06/2015  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Limpa os campos de receita quando o campo B1N_USOCON é 
			  alterado        											  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
function AtCmpoB1N()

If Readvar() == "M->B1N_USOCON" .OR. Readvar() == "M->B1N_MATRIC"
	M->B1N_CODREC := Space(TamSx3("B1N_CODREC")[1])
	M->B1N_CODMED := Space(TamSx3("B1N_CODMED")[1])
	M->B1N_SEQMED := Space(TamSx3("B1N_SEQMED")[1])
	M->B1N_DESMED := Space(TamSx3("B1N_DESMED")[1])
	M->B1N_QTDMED := 0
EndIf
Return .T.

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³VldCmpRec ºAutor  ³ TOTVS              º Data ³ 01/06/2015  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Valida os campos do item 									  º±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
function VldCmpRec()

LOCAL lRet := .T.

//referente a receita quando o medicamento for de uso contínuo. 	
If M->B1N_USOCON == "1"
	
	If EMPTY(M->B1N_CODREC)
		MsgAlert(STR0229)
		lRet := .F.
		
	ElseIf EMPTY(M->B1N_CODMED)
		MsgAlert(STR0230)
		lRet := .F.
	
	ElseIf EMPTY(M->B1N_QTDMED)
		MsgAlert(STR0231)
		lRet := .F.
	EndIf 
EndIf

Return lRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³VldQtdMed ºAutor  ³ TOTVS              º Data ³ 01/06/2015  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Valida se a quantidade digitada no protocolo é maior do que
a quantidade disponível no medicamento na receita						  º±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
function VldQtdMed()

LOCAL lRet := .T.
LOCAL nqtdApr := Posicione("B7D",3,xFilial("B7D")+M->(B1N_CODREC+B1N_CODMED),"B7D_QTDAUT")  
LOCAL nqtdUtl := Posicione("B7D",3,xFilial("B7D")+M->(B1N_CODREC+B1N_CODMED),"B7D_QTDEXE")
LOCAL nResult := nqtdApr - nqtdUtl

If M->B1N_QTDMED > nResult .OR. M->B1N_QTDMED == 0 
	MsgAlert(STR0270 + ALLTRIM(STR(nResult)),STR0049)
	lRet := .F.
EndIf

Return lRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GatCampo ºAutor  ³ TOTVS              º Data ³ 01/06/2015  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Carrega campo B1N_CODREC de acordo com o codigo do medicamento º±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
function GatCampo()

M->B1N_CODREC := B7D->B7D_CODREC

Return .T.

/*±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³LmpCmpB1n   ºAutor  ³Thiago Guilherme   º Data ³  28/05/15º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Limpa campos 
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
FUNCTION LmpCmpB1n()

M->B1N_REGSOL := Space(TamSx3("B1N_REGSOL")[1])
M->B1N_NOMSOL := Space(TamSx3("B1N_NOMSOL")[1])
Return .T.

/*±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PAlterSts   ºAutor  ³Thiago Guilherme   º Data ³  28/05/15º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Altera para o status de auditoria, a opção não cabe no x3_combo ±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
FUNCTION PAlterSts()

Local cStatus := "0=Solicitado (Portal);1=Protocolado;2=Em analise;3=Deferido;4=Indeferido;5=Em digitacao;6=Lib. financeiro;7=Nao lib. financeiro;" 
	  cStatus += "8=Glosado; 9=Auditoria"

Return cStatus

/*±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PLSVLPRLB   ºAutor  ³Thiago Guilherme   º Data ³  28/05/15º	 ±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ	¹±±
±±ºDesc.     ³ Validação do número da liberação no protocolo				 ±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
FUNCTION PLSVLPRLB()

LOCAL lRet := .T.

If B1N->(FieldPos("B1N_NUMLIB")) > 0

	If !EMPTY(M->B1N_NUMLIB)
		
		BE2->(dbSetOrder(6))
		If BE2->(dbSeek(xFilial ("BE2") + M->B1N_NUMLIB + M->B1N_CODPAD + M->B1N_CODPRO))	
			
			If BE2->BE2_SALDO < M->B1N_QTDPRO
				MsgInfo(STR0277 + CVALTOCHAR(BE2->BE2_SALDO) + STR0278)
				lRet := .F.
			EndIf
		Else
			
			MsgInfo(STR0279)
			lRet := .F.
		EndIf	
	EndIf
EndIf
Return lRet