
#define  K_Clone       6
#include "PROTHEUS.CH"
#include "PLSMGER.CH"
#include "PLSMCCR.CH"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ PLSA58X ³ Autor ³ Eduardo Motta        ³ Data ³ 06.11.2001 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Cadastro de Pacotes                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Altera‡„o                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function PLSA58X()
Private aRotina   := { { 'Pesquisar'	 , 'AxPesqui'	, 0 , K_Pesquisar  },;
                        { 'Visualizar'	 , 'PLSA58XMnt'	, 0 , K_Visualizar },; 
                        { 'Incluir'		 , 'PLSA58XMnt'	, 0 , K_Incluir    },; 
                        { 'Alterar'		 , 'PLSA58XMnt'	, 0 , K_Alterar    },;
                        { 'Excluir'		 , 'PLSA58XMnt'	, 0 , K_Excluir    },;
                        { 'Clonar Pacote', 'PLSA58XMnt'	, 0 , K_Clone      }}
Private cCadastro  := "Cadastro de Pacotes"

mBrowse(006,001,022,075,"BLD")

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³PLSA58XMnt³Autor  ³ Eduardo Motta               ³ Data ³ 07.11.01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao para manutencao da MODELO 3 gerada pela PlsCabItem         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³PLSA58XMnt(cAlias,nReg,nOpc)                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Plsa58X                                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSA58XMnt(cAlias,nReg,nOpc)
Local I__f := 0
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Variaveis...                                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aPages:= {}, aTitles:= {}
LOCAL nOpca	   := 0
LOCAL oDlg
Local nI       := 1                       
Local nTamCols := 0
Local aAux
Local aChav01
Local aChav02
Local aChav03
Local aChav04
Local aChav05
Local aChavBLI
Local lBakINCLUI
Local nPosTabBLI
Local nPosOpcBLI
Local nPosIntBLI
Local bScanBLI
Local bFiltBLI
Local oFont
LOCAL nInd

PRIVATE lClone     := .F.
PRIVATE aVetDel02  := {}
PRIVATE aVetDel03  := {}
PRIVATE aVetDel04  := {}
PRIVATE aVetDel05  := {}
PRIVATE oFolder             
PRIVATE aVetConf   := {} // Utilizado na funcao PLSPROCTDE
PRIVATE cCodInt    := Space(04)
PRIVATE cCodTab
PRIVATE cCodOpc
PRIVATE aHeader    := {}
PRIVATE aCols      := {}
PRIVATE aTELA[0][0]
PRIVATE aGETS[0]
PRIVATE lCarTDE    := .f.
PRIVATE oGet02
PRIVATE oGet03
PRIVATE oGet04
PRIVATE oGet05
PRIVATE aHeadBLI   := {}
PRIVATE aColsBLI   := {}
PRIVATE aVetBLI    := {}
PRIVATE oEnchoice
PRIVATE oSay01
PRIVATE nValTot    := 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis do folder de Procedimentos                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
PRIVATE oGet01
PRIVATE aVet01     := {}
PRIVATE aCab01     := {}
PRIVATE aDad01     := {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis do folder de Medicamentos                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
PRIVATE oGet02
PRIVATE aVet02     := {}
PRIVATE aCab02     := {}
PRIVATE aDad02     := {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis do folder de Materiais                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
PRIVATE oGet03
PRIVATE aVet03     := {}
PRIVATE aCab03     := {}
PRIVATE aDad03     := {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis do folder de Taxas                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
PRIVATE oGet04
PRIVATE aVet04     := {}
PRIVATE aCab04     := {}
PRIVATE aDad04     := {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis do folder de Diarias                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
PRIVATE oGet05
PRIVATE aVet05     := {}
PRIVATE aCab05     := {}
PRIVATE aDad05     := {}                      

If nOpc == K_Clone       
   lClone := .T.
   nOpc   := K_Alterar
Endif

If nOpc == K_Incluir
   Copy cAlias TO Memory Blank
Else
    Copy cAlias TO MEMORY
Endif    

Aadd(aTitles,"Tb.Dinamica Evento")
Aadd(aPages,"HEADER 1")
Aadd(aTitles,"Medicamentos")
Aadd(aPages,"HEADER 2")
Aadd(aTitles,"Materiais")
Aadd(aPages,"HEADER 3")
Aadd(aTitles,"Taxas")
Aadd(aPages,"HEADER 4")
Aadd(aTitles,"Diarias")
Aadd(aPages,"HEADER 5")

DEFINE MSDIALOG oDlg TITLE cCadastro FROM 008.2,010.3 TO 039.4,100.3 OF GetWndDefault()
   Zero();oEnchoice := MsMGet():New(cAlias,nReg,nOpc,,,,,{015,001,110,355},,,,,,oDlg,,,.F.)
   oFolder := TFolder():New(127,001,aTitles,aPages,oDlg,,,,.T.,.F.,355,107,)
                   
oFolder:bChange     := {|nFolder| PLS58XFOL(nFolder)}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Folder de Procedimentos                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Store Header "BLE" TO aCab01 For .T.
If nOpc == K_Incluir
   Store COLS Blank "BLE" TO aDad01 FROM aCab01
Else
   BLE->(DbSetOrder(1))
   If BLE->(DbSeek(xFilial("BLE")+M->BLD_CODINT+M->BLD_CODPRO+M->BLD_CODPAC))
      Store COLS "BLE" TO aDad01 FROM aCab01 VETTRAB aVet01 While xFilial("BLE") == BLE->BLE_FILIAL .and. BLE->BLE_CODPAC == M->BLD_CODPAC .and. BLE->BLE_CODINT == M->BLD_CODINT .and. BLE->BLE_CODPRO == M->BLD_CODPRO
   Else
      Store COLS Blank "BLE" TO aDad01 FROM aCab01
   EndIf
EndIf	  

oGet01 := TPLSBrw():New(0,001,350,073,nil,oFolder:aDialogs[1],nil,,nil    ,nil   ,nil, .T.   ,nil  ,.T.   ,nil   ,aCab01,aDad01,.F.,"BLE",nOpc,"Tb.Dinamica Evento",nil,nil,nil,aVet01,'PLS58XBLE(.T.)','PLS58XBLE(.F.)')   
oGet01:bLostFocus := {||cCodTab:=oGet01:FieldGet("BLE_CODTAB"),cCodOpc:=oGet01:FieldGet("BLE_CODOPC"), cCodInt := M->BLD_CODINT }

bScanBLI := {|x| x[GdFieldPos("BLI_CODTAB",aHeadBLI)]==cCodTab .and. x[GdFieldPos("BLI_CODPRO",aHeadBLI)]==cCodOpc } 
bFiltBLI := {|nLine,aCols,aHeader|aCols[nLine,GdFieldPos("BLI_CODTAB",aHeader)]==cCodTab .and. aCols[nLine,GdFieldPos("BLI_CODPRO",aHeadBLI)]==cCodOpc }
@ 075,025 BUTTON "Complemento"  SIZE 50,13 ACTION (!(oGet01:IsDeleted(oGet01:Linha())) .AND. PlsProcTDE(aHeadBLI,aColsBLI,aVetBLI,nOpc,bScanBLI,bFiltBLI,"BLI",aVetConf,'PLS58XATU()',cCodOpc,cCodTab)) Pixel OF oFolder:aDialogs[1]

lBakInclui := INCLUI
Store Header "BLI" to aHeadBLI For .T.
nPosTabBLI := GdFieldPos("BLI_CODTAB",aHeadBLI)
nPosOpcBLI := GdFieldPos("BLI_CODPRO",aHeadBLI)
cCodTab    := oGet01:aCols[1,nPosTabBLI]
cCodOpc    := oGet01:aCols[1,nPosOpcBLI]
If nOpc == K_Incluir
   n      := 1
   INCLUI := .T.
   Store COLS Blank "BLI" TO aColsBLI FROM aHeadBLI
Else
   DbSelectArea("BLI")
   DbSetOrder(1)
   If DbSeek(xFilial("BLI")+BLD->BLD_CODINT+BLD->BLD_CODPRO+BLD->BLD_CODPAC)
      INCLUI := .F.
      Store COLS "BLI" TO aColsBLI FROM aHeadBLI VETTRAB aVetBLI While xFilial("BLI") == BLI->BLI_FILIAL .and. BLD->BLD_CODPAC == BLI->BLI_CODPAC .and. BLD->BLD_CODINT == BLI->BLI_CODINT .and. BLD->BLD_CODPRO == BLI->BLI_CODPRI
   Else
      n      := 1
      INCLUI := .T.
      Store COLS Blank "BLI" TO aColsBLI FROM aHeadBLI
   EndIf
EndIf	  
INCLUI  := lBakInclui

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Folder de Medicamentos                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Store Header "BLF" TO aCab02 For .T.
If nOpc == K_Incluir
   Store COLS Blank "BLF" TO aDad02 FROM aCab02
Else
   BLF->(DbSetOrder(1))
   If BLF->(DbSeek(xFilial("BLF")+M->BLD_CODINT+M->BLD_CODPRO+M->BLD_CODPAC))
      Store COLS "BLF" TO aDad02 FROM aCab02 VETTRAB aVet02 While xFilial("BLF") == BLF->BLF_FILIAL .and. BLF->BLF_CODPAC == M->BLD_CODPAC .and. BLF->BLF_CODINT == M->BLD_CODINT .and. BLF->BLF_CODPRO == M->BLD_CODPRO
   Else
      Store COLS Blank "BLF" TO aDad02 FROM aCab02
   EndIf
EndIf

bFilter           := {|nLine,aCols,aHeader| aCols[nLine,GdFieldPos("BLF_CODTAB",aHeader)]==cCodTab .And. aCols[nLine,GdFieldPos("BLF_CODOPC",aHeader)]==cCodOpc}
oGet02            := TPLSBrw():New(0,001,350,090,nil,oFolder:aDialogs[2],nil,,nil    ,nil   ,nil, .T.   ,nil  ,.T.   ,nil   ,aCab02,aDad02,.F.,"BLF",nOpc,"Medicamentos",nil,nil,nil,aVet02,'PLS58XBLF(.T.)','PLS58XBLF(.F.)',bFilter)
oGet02:oPai       := oGet01
oGet02:aOrigem    := {"BLE_CODTAB","BLE_CODOPC"}
oGet02:aRelac     := {"BLF_CODTAB","BLF_CODOPC"}   

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Folder de Materiais                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Store Header "BLN" TO aCab03 For .T.
If nOpc == K_Incluir
   Store COLS Blank "BLN" TO aDad03 FROM aCab03
Else
   BLN->(DbSetOrder(1))
   If BLN->(DbSeek(xFilial("BLN")+M->BLD_CODINT+M->BLD_CODPRO+M->BLD_CODPAC))
      Store COLS "BLN" TO aDad03 FROM aCab03 VETTRAB aVet03 While xFilial("BLN") == BLN->BLN_FILIAL .and. BLN->BLN_CODPAC == M->BLD_CODPAC .and. BLN->BLN_CODINT == M->BLD_CODINT .and. BLN->BLN_CODPRO == M->BLD_CODPRO
   Else
      Store COLS Blank "BLN" TO aDad03 FROM aCab03
   EndIf
EndIf

bFilter           := {|nLine,aCols,aHeader| aCols[nLine,GdFieldPos("BLN_CODTAB",aHeader)]==cCodTab .And. aCols[nLine,GdFieldPos("BLN_CODOPC",aHeader)]==cCodOpc}
oGet03            := TPLSBrw():New(0,001,350,090,nil,oFolder:aDialogs[3],nil,,nil    ,nil   ,nil, .T.   ,nil  ,.T.   ,nil  ,aCab03,aDad03,.F.,"BLN",nOpc,"Materiais",nil,nil,nil,aVet03,'PLS58XBLN(.T.)','PLS58XBLN(.F.)',bFilter)
oGet03:oPai       := oGet01
oGet03:aOrigem    := {"BLE_CODTAB","BLE_CODOPC"}
oGet03:aRelac     := {"BLN_CODTAB","BLN_CODOPC"}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Folder de Taxas                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Store Header "BLO" TO aCab04 For .T.
If nOpc == K_Incluir
   Store COLS Blank "BLO" TO aDad04 FROM aCab04
Else
   BLO->(DbSetOrder(1))
   If BLO->(DbSeek(xFilial("BLO")+M->BLD_CODINT+M->BLD_CODPRO+M->BLD_CODPAC))
      Store COLS "BLO" TO aDad04 FROM aCab04 VETTRAB aVet04 While xFilial("BLO") == BLO->BLO_FILIAL .and. BLO->BLO_CODPAC == M->BLD_CODPAC .and. BLO->BLO_CODINT == M->BLD_CODINT .and. BLO->BLO_CODPRO == M->BLD_CODPRO
   Else
      Store COLS Blank "BLO" TO aDad04 FROM aCab04
   EndIf
EndIf

bFilter           := {|nLine,aCols,aHeader| aCols[nLine,GdFieldPos("BLO_CODTAB",aHeader)]==cCodTab .And. aCols[nLine,GdFieldPos("BLO_CODOPC",aHeader)]==cCodOpc}
oGet04            := TPLSBrw():New(0,001,350,090,nil,oFolder:aDialogs[4],nil,,nil    ,nil   ,nil, .T.   ,nil  ,.T.   ,nil   ,aCab04,aDad04,.F.,"BLO",nOpc,"Taxas",nil,nil,nil,aVet04,'PLS58XBLO(.T.)','PLS58XBLO(.F.)',bFilter)
oGet04:oPai       := oGet01
oGet04:aOrigem    := {"BLE_CODTAB","BLE_CODOPC"}
oGet04:aRelac     := {"BLO_CODTAB","BLO_CODOPC"}
   
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Folder de Diarias                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Store Header "BLQ" TO aCab05 For .T.
If nOpc == K_Incluir
   Store COLS Blank "BLQ" TO aDad05 FROM aCab05
Else
   BLQ->(DbSetOrder(1))
   If BLQ->(DbSeek(xFilial("BLQ")+M->BLD_CODINT+M->BLD_CODPRO+M->BLD_CODPAC))
      Store COLS "BLQ" TO aDad05 FROM aCab05 VETTRAB aVet05 While xFilial("BLQ") == BLQ->BLQ_FILIAL .and. BLQ->BLQ_CODPAC == M->BLD_CODPAC .and. BLQ->BLQ_CODINT == M->BLD_CODINT .and. BLQ->BLQ_CODPRO == M->BLD_CODPRO
   Else
      Store COLS Blank "BLQ" TO aDad05 FROM aCab05
   EndIf
EndIf

bFilter           := {|nLine,aCols,aHeader| aCols[nLine,GdFieldPos("BLQ_CODTAB",aHeader)]==cCodTab .And. aCols[nLine,GdFieldPos("BLQ_CODOPC",aHeader)]==cCodOpc}
oGet05            := TPLSBrw():New(0,001,350,090,nil,oFolder:aDialogs[5],nil,,nil    ,nil   ,nil, .T.   ,nil  ,.T.   ,nil   ,aCab05,aDad05,.F.,"BLQ",nOpc,"Diarias",nil,nil,nil,aVet05,'PLS58XBLQ(.T.)','PLS58XBLQ(.F.)',bFilter)
oGet05:oPai       := oGet01
oGet05:aOrigem    := {"BLE_CODTAB","BLE_CODOPC"}
oGet05:aRelac     := {"BLQ_CODTAB","BLQ_CODOPC"}
                       
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Valor Total do Pacote                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nOpc <> K_Incluir
   nValTot := M->BLD_VALOR
Endif

DEFINE FONT oFont NAME "Arial" SIZE 000,-014 BOLD

@ 115,185 SAY oSay01 Var "VALOR TOTAL PACOTE:   "+Transform(nValTot,"@E 999,999,999.99") SIZE 200,010 OF oDlg PIXEL FONT oFont COLOR CLR_HBLUE
  
ACTIVATE MSDIALOG oDlg ON INIT (EnchoiceBar(oDlg,{|| nOpca := 1,If(lClone,PLS58XVLD(),.T.) .And. If(Obrigatorio(oEnchoice:aGets,oEnchoice:aTela),(PlsEndBrw(),oDlg:End()),.F.)},{||nOpca:=2,oDlg:End()},.F.,{}))

If nOpca == K_OK      

   nInd     := 1
   
   If lClone
      nOpc := K_Incluir
      oGet01:nOpc  := nOpc
      oGet01:nOpcx := nOpc
      oGet02:nOpc  := nOpc
      oGet02:nOpcx := nOpc
      oGet03:nOpc  := nOpc
      oGet03:nOpcx := nOpc      
      oGet04:nOpc  := nOpc
      oGet04:nOpcx := nOpc
      oGet05:nOpc  := nOpc
      oGet05:nOpcx := nOpc
   Endif
   
   If nOpc <> K_Excluir .And. nOpc <> K_Visualizar
      M->BLD_VALOR := nValTot
   Endif
   
   aChav01  := {{"BLE_CODPAC",M->BLD_CODPAC},{"BLE_CODINT",M->BLD_CODINT},{"BLE_CODPRO",M->BLD_CODPRO}}
   aChav02  := {{"BLF_CODPAC",M->BLD_CODPAC},{"BLF_CODINT",M->BLD_CODINT},{"BLF_CODPRO",M->BLD_CODPRO}}
   aChav03  := {{"BLN_CODPAC",M->BLD_CODPAC},{"BLN_CODINT",M->BLD_CODINT},{"BLN_CODPRO",M->BLD_CODPRO}}
   aChav04  := {{"BLO_CODPAC",M->BLD_CODPAC},{"BLO_CODINT",M->BLD_CODINT},{"BLO_CODPRO",M->BLD_CODPRO}}
   aChavBLI := {{"BLI_CODPAC",M->BLD_CODPAC},{"BLI_CODINT",M->BLD_CODINT},{"BLI_CODPRI",M->BLD_CODPRO}}
   aChav05  := {{"BLQ_CODPAC",M->BLD_CODPAC},{"BLQ_CODINT",M->BLD_CODINT},{"BLQ_CODPRO",M->BLD_CODPRO}}
   BEGIN TRANSACTION
      PLUPTENC(cAlias,nOpc)
      oGet01:Grava(aChav01)
      If Len(aColsBLI) > 0
         //Caso a linha de procedimento seja excluida, excluir tambem os itens de valorizacao referentes 
         For nInd := 1 To Len(oGet01:aCols)
             If oGet01:aCols[nInd,Len(oGet01:aHeader)+1]
                // Excluir a linha de valorizacao
                nTamCols := Len(aColsBLI)
                nI       := 1
                For nI := 1 To Len(aColsBLI)
                    If oGet01:aCols[nInd,oGet01:PlRetPos("BLE_CODTAB")] == aColsBLI[nI,GdFieldPos("BLI_CODTAB",aHeadBLI)] .And.;
                       oGet01:aCols[nInd,oGet01:PlRetPos("BLE_CODOPC")] == aColsBLI[nI,GdFieldPos("BLI_CODPRO",aHeadBLI)]
                       aColsBLI[nI,Len(aHeadBLI)+1] := .T.
                    Else
                       nI++
                    Endif
                Next
             Endif
         Next
         PLUPTCOLS("BLI",aColsBLI,aHeadBLI,aVetBLI,nOpc,aChavBLI)
      EndIf

      oGet02:Grava(aChav02)
      oGet03:Grava(aChav03)
      oGet04:Grava(aChav04)
      oGet05:Grava(aChav05)
   END TRANSACTION
EndIf
Return


Function PLSA58XCd()
LOCAL nRet    := 0
LOCAL nOrdBLD := BLD->(IndexOrd())

BLD->(DbSetOrder(1))

BLD->(DbSeek(xFilial("BLD")+M->BLD_CODINT+M->BLD_CODPAD+M->BLD_CODPRO+Replicate("9",Len(BLD->BLD_CODPAC)),.T.))
BLD->(DbSkip(-1))

If BLD->(BLD_FILIAL+BLD_CODINT+BLD_CODPAD+BLD_CODPRO) <> xFilial("BLD")+M->(BLD_CODINT+BLD_CODPAD+BLD_CODPRO)
   nRet := StrZero(1,6)
Else
   nRet := StrZero(Val(BLD->BLD_CODPAC)+1,6)
Endif

BLD->(DbSetOrder(nOrdBLD))

M->BLD_CODPAC := nRet
                    
Return(.T.)

         
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³ PLSEX58X   ³ Autor ³ Michele Tatagiba    ³ Data ³ 20.03.02 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ Verifica se ja foi digitado o procedimento                 ³±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSEX58X()
Return(PLSVLDCOL({"BLE_CODTAB","BLE_CODOPC"}))

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³ PLS58XVBLO ³ Autor ³ Michele Tatagiba    ³ Data ³ 23.08.02 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³Calcula o valor do pacote a partir das Taxas                 ±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/   
Function PLS58XVBLO(lInclui)

LOCAL nInd      := 1
LOCAL nLinha    := 1
LOCAL nRet      := 0
LOCAL aRet      := {}
LOCAL aRetGet   := {}
LOCAL cCodPad   := ""  
LOCAL cMsg      := ""
LOCAL cCodCri   := ""
LOCAL aRetExp   := {}
LOCAL nVlr      := 0
LOCAL nVlrUS    := 0
LOCAL lExiste   := .F.
LOCAL nCont

DEFAULT lInclui := .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Devido ao filtro, preciso percorrer todo o browse para saber se existem linhas em branco     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
While nInd <= Len(oGet04:aCols) .And. !lExiste
    If !Empty(oGet04:aCols[nInd,oGet04:PlRetPos("BLO_CODTAX")])
       lExiste := .T.
    Endif
    nInd ++
Enddo

If lExiste
   If Len(oGet04:aCols) == Len(oGet04:aVetTrab)
      nLinha := oGet04:Linha()
      nRet   := PLSA58XTAX(.F.)
   Else
      nRet   := PLSA58XTAX(.T.)
   Endif
Endif

If lInclui
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Caso seja alteracao de uma linha                                    ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ   
   If Len(oGet04:aCols) == Len(oGet04:aVetTrab) .And. lExiste
      nLinha := oGet04:Linha()
      nRet   := nRet - PLSA58XOAT(nLinha)
   Endif

   aRetGet := PLS58XGET()
   nVlrUS  := aRetGet[1]
   aComEve := aRetGet[2]
   cCodPad := aRetGet[3]

   If M->BLO_VLRTAX == 0
      If M->BLO_PERTAX == 0
         If M->BLO_NIVVAL == "1"
            nRet += 0
         Endif
      Else
         //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
         //³ Busca o valor da taxa no nivel mais alto               ³
         //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ                
         BLP->(DBSetOrder(3))
         If BLP->(DBSeek(xFilial("BLP")+M->BLD_CODINT+M->BLO_CODTAX+M->BLO_SEQTAX))
            aRetExp := PLSUNIMED(BLP->BLP_CODDOC,{1,BLP->BLP_VALOR,{},dDataBase,"",M->BLD_CODINT,"",cCodTab,;
                                                    cCodPad,cCodOpc,"","","","","","","","","","",nVlrUS})
            //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
            //³ Se nao ocorreu nenhum erro no calculo, verifico a porcentagem do valor  ³
            //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
            If aRetExp[1]
               nVlr := 0
               For nCont := 1 To Len(aRetExp[3])
                   nVlr  += aRetExp[3,nCont,1]
               Next
               nRet    += (M->BLO_PERTAX/100) * nVlr
            Else
               cMsg    := aRetExp[2]
               cCodCri := aRetExp[4]
            Endif
         Endif
      Endif
   Else
      //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
      //³ Calculo o valor do Medicamento baseado na Unidade de Medida      ³
      //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
      aRetExp := PLSUNIMED(M->BLO_CODDOC,{1,M->BLO_VLRTAX,aRet,dDataBase,"",cCodInt,"",cCodTab,;
                 cCodPad,cCodOpc,"","","","","","","","","","",nVlrUS})
      //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
      //³ Se nao ocorreu nenhum erro no calculo verifico o valor                  ³
      //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
      If aRetExp[1]
         nVlr := 0
         For nCont := 1 To Len(aRetExp[3])
             nVlr  += aRetExp[3,nCont,1]
         Next
         nRet += nVlr
      Else
         cMsg    := aRetExp[2]
         cCodCri := aRetExp[4]
      Endif
   Endif
Endif

Return(nRet)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³ PLSA58XTAX ³ Autor ³ Michele Tatagiba    ³ Data ³ 12.12.02 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ Verifica o valor total dos materiais                       ³±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSA58XTAX(lInclui)

LOCAL nInd      := 1
LOCAL nLinha    := 1
LOCAL nRet      := 0
LOCAL aRet      := {}
LOCAL aRetGet   := {}
LOCAL cCodPad   := ""
LOCAL aRetExp   := {}
LOCAL nQtdLin   := 0
LOCAL nCont

If lInclui
   nQtdLin := Len(oGet04:aCols) - 1
Else
   nQtdLin := Len(oGet04:aCols)
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Calcula o valor das taxas                                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nQtdLin > 0
   For nInd := 1 To nQtdLin
       //Ou a linha esta excluida ou a linha que esta seleciona e a que esta sendo desdeletada
       If !oGet04:aCols[nInd,Len(oGet04:aHeader)+1]
          aRetGet := PLS58XGET()
          nVlrUS  := aRetGet[1]
          aComEve := aRetGet[2]
          cCodPad := aRetGet[3]

          If oGet04:aCols[nInd,oGet04:PlRetPos("BLO_VLRTAX")] == 0
             If oGet04:aCols[nInd,oGet04:PlRetPos("BLO_PERTAX")] == 0
                If oGet04:aCols[nInd,oGet04:PlRetPos("BLO_NIVVAL")] == "1"
                   nRet += 0
                Endif
             Else
                //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
                //³ Busca o valor da taxa no nivel mais alto               ³
                //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ                
                BLP->(DBSetOrder(3))
                If BLP->(DBSeek(xFilial("BLP")+M->BLD_CODINT+;
                                                 oGet04:aCols[nInd,oGet04:PlRetPos("BLO_CODTAX")]+;
                                                 oGet04:aCols[nInd,oGet04:PlRetPos("BLO_SEQTAX")]))
                   aRetExp := PLSUNIMED(BLP->BLP_CODDOC,{1,BLP->BLP_VALOR,{},dDataBase,"",M->BLD_CODINT,"",cCodTab,;
                                                           cCodPad,cCodOpc,"","","","","","","","","","",nVlrUS})
                   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
                   //³ Se nao ocorreu nenhum erro no calculo, verifico a porcentagem do valor  ³
                   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
                   If aRetExp[1]
                      nVlr := 0
                      For nCont := 1 To Len(aRetExp[3])
                          nVlr  += aRetExp[3,nCont,1]
                      Next
                      nRet    += (oGet04:aCols[nInd,oGet04:PlRetPos("BLO_PERTAX")]/100) * nVlr
                   Else
                      cMsg    := aRetExp[2]
                      cCodCri := aRetExp[4]
                   Endif
                Endif
             Endif
          Else
             //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
             //³ Calculo o valor da Taxa baseado na Unidade de Medida             ³
             //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
             aRetExp := PLSUNIMED(oGet04:aCols[nInd,oGet04:PlRetPos("BLO_CODDOC")],;
                        {1,oGet04:aCols[nInd,oGet04:PlRetPos("BLO_VLRTAX")],aRet,dDataBase,"",cCodInt,"",cCodTab,;
                        cCodPad,cCodOpc,"","","","","","","","","","",nVlrUS})
             //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
             //³ Se nao ocorreu nenhum erro no calculo verifico o valor                  ³
             //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
             If aRetExp[1]
                nVlr := 0
                For nCont := 1 To Len(aRetExp[3])
                    nVlr  += aRetExp[3,nCont,1]
                Next
                nRet    += nVlr
             Else
                cMsg    := aRetExp[2]
                cCodCri := aRetExp[4]
             Endif
          Endif
       Endif
   Next
Endif

Return(nRet)                     

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³ PLSA58OAT  ³ Autor ³ Michele Tatagiba    ³ Data ³ 12.12.02 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ Verifica o valor da taxa na linha                          ³±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSA58XOAT(nLinha)

LOCAL nRet      := 0
LOCAL aRet      := {}
LOCAL aRetGet   := {}
LOCAL cCodPad   := ""
LOCAL aRetExp   := {}
LOCAL aComEve   := {}
LOCAL nCont

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Calcula o valor dos materiais                                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Len(oGet04:aCols) > 0
   If !oGet04:aCols[nLinha,Len(oGet04:aHeader)+1]
      aRetGet := PLS58XGET()
      nVlrUS  := aRetGet[1]
      aComEve := aRetGet[2]
      cCodPad := aRetGet[3]

      If oGet04:aCols[nLinha,oGet04:PlRetPos("BLO_VLRTAX")] == 0
         If oGet04:aCols[nLinha,oGet04:PlRetPos("BLO_PERTAX")] == 0
            If oGet04:aCols[nLinha,oGet04:PlRetPos("BLO_NIVVAL")] == "1"
               nRet += 0
            Endif
         Else
            //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
            //³ Busca o valor da taxa no nive0l mais alto               ³
            //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ                
            BLP->(DBSetOrder(3))
            If BLP->(DBSeek(xFilial("BLP")+M->BLD_CODINT+;
                                             oGet04:aCols[nLinha,oGet04:PlRetPos("BLO_CODTAX")]+;
                                             oGet04:aCols[nLinha,oGet04:PlRetPos("BLO_SEQTAX")]))
               aRetExp := PLSUNIMED(BLP->BLP_CODDOC,{1,BLP->BLP_VALOR,{},dDataBase,"",M->BLD_CODINT,"",cCodTab,;
                                                       cCodPad,cCodOpc,"","","","","","","","","","",nVlrUS})
               //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
               //³ Se nao ocorreu nenhum erro no calculo, verifico a porcentagem do valor  ³
               //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
               If aRetExp[1]
                  nVlr := 0
                  For nCont := 1 To Len(aRetExp[3])
                      nVlr  += aRetExp[3,nCont,1]
                  Next
                  nRet    += (oGet04:aCols[nLinha,oGet04:PlRetPos("BLO_PERTAX")]/100) * nVlr
               Else
                  cMsg    := aRetExp[2]
                  cCodCri := aRetExp[4]
               Endif
            Endif
         Endif
      Else
         //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
         //³ Calculo o valor do Medicamento baseado na Unidade de Medida      ³
         //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
         aRetExp := PLSUNIMED(oGet03:aCols[nLinha,oGet03:PlRetPos("BLN_CODDOC")],;
                    {1,oGet03:aCols[nLinha,oGet03:PlRetPos("BLN_VLRMAT")],aRet,dDataBase,"",cCodInt,"",cCodTab,;
                    cCodPad,cCodOpc,"","","","","","","","","","",nVlrUS})
         //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
         //³ Se nao ocorreu nenhum erro no calculo verifico o valor                  ³
         //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
         If aRetExp[1]
            nVlr := 0
            For nCont := 1 To Len(aRetExp[3])
                nVlr  += aRetExp[3,nCont,1]
            Next
            nRet    += nVlr
         Else
           cMsg    := aRetExp[2]
           cCodCri := aRetExp[4]
         Endif
      Endif
   Endif
Endif

Return(nRet)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³ PLS58XVBLQ ³ Autor ³ Michele Tatagiba    ³ Data ³ 23.08.02 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³Calcula o valor do pacote a partir das Diarias               ±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/   
Function PLS58XVBLQ(lInclui)
       
LOCAL nInd      := 1
LOCAL nLinha    := 1
LOCAL nRet      := 0

DEFAULT lInclui := .F.               

If Len(oGet05:aCols) == Len(oGet05:aVetTrab)
   nLinha := oGet05:Linha()
Endif
                                                        
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Calcula o valor das diarias                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ      
If Len(oGet05:aCols) > 0
   For nInd := 1 To Len(oGet05:aCols)
      //Ou a linha esta excluida ou a linha que esta seleciona e a que esta sendo desdeletada
      If !oGet05:aCols[nInd,Len(oGet05:aHeader)+1] .Or. (nLinha == nInd .And. oGet05:aCols[nInd,Len(oGet05:aHeader)+1])
         nRet += oGet05:aCols[nInd,oGet05:PlRetPos("BLQ_VLRDIA")]
      Endif
   Next
Endif

If lInclui 
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Caso seja inclusao de uma nova linha                                ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   If Len(oGet05:aCols) <> Len(oGet05:aVetTrab)
      nRet += M->BLQ_VLRDIA
   Else                                          
      nRet := nRet - oGet05:aCols[nLinha,oGet05:PlRetPos("BLQ_VLRDIA")] + M->BLQ_VLRDIA
   Endif
Else                                              
   If oGet05:aCols[nLinha,Len(oGet05:aHeader)+1]
      nRet := nRet - oGet05:aCols[nLinha,oGet05:PlRetPos("BLQ_VLRDIA")]
   Endif
Endif

Return(nRet)


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³ PLS58XVBLN ³ Autor ³ Michele Tatagiba    ³ Data ³ 20.03.02 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³Calcula o valor do pacote a partir dos materiais             ±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/   
Function PLS58XVBLN(lInclui)
       
LOCAL nInd      := 1
LOCAL nLinha    := 1
LOCAL nRet      := 0
LOCAL aRet      := {}
LOCAL aRetGet   := {}
LOCAL cCodPad   := ""  
LOCAL cMsg      := ""
LOCAL cCodCri   := ""
LOCAL aRetExp   := {}
LOCAL nVlr      := 0
LOCAL nVlrUS    := 0
LOCAL lExiste   := .F.
LOCAL nCont

DEFAULT lInclui := .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Devido ao filtro, preciso percorrer todo o browse para saber se existem linhas em branco     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
While nInd <= Len(oGet03:aCols) .And. !lExiste
    If !Empty(oGet03:aCols[nInd,oGet03:PlRetPos("BLN_TABMAT")])
       lExiste := .T.
    Endif    
    nInd ++
Enddo

If lExiste
   If Len(oGet03:aCols) == Len(oGet03:aVetTrab)
      nLinha := oGet03:Linha()
      nRet   := PLSA58XMAT(.F.)
   Else
      nRet   := PLSA58XMAT(.T.)
   Endif
Endif

If lInclui
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Caso seja alteracao de uma linha                                    ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ   
   If Len(oGet03:aCols) == Len(oGet03:aVetTrab) .And. lExiste .And. oGet03:nOpcx <> K_Incluir
      nLinha := oGet03:Linha()
      nRet   := nRet - PLSA58XNAT(nLinha)
   Endif

   aRetGet := PLS58XGET()
   nVlrUS  := aRetGet[1]
   aComEve := aRetGet[2]
   cCodPad := aRetGet[3]

   If M->BLN_VLRMAT == 0
      If M->BLN_PERMAT == 0
         If M->BLN_NIVVAL == "1"
            nRet += 0
         Endif
      Else
         //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
         //³ Busca o valor do material no nivel mais alto           ³
         //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ                
         BS6->(DBSetOrder(4))
         If BS6->(DBSeek(xFilial("BS6")+M->BLD_CODINT+M->BLN_TABMAT+M->BLN_CODMAT+M->BLN_SEQMAT))
            aRetExp := PLSUNIMED(BS6->BS6_CODDOC,{1,BS6->BS6_MAPREC,{},dDataBase,"",M->BLD_CODINT,"",cCodTab,;
                                                    cCodPad,cCodOpc,"","","","","","","","","","",nVlrUS})
            //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
            //³ Se nao ocorreu nenhum erro no calculo, verifico a porcentagem do valor  ³
            //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
            If aRetExp[1]
               nVlr := 0
               For nCont := 1 To Len(aRetExp[3])
                   nVlr  += aRetExp[3,nCont,1]
               Next
               nRet    += (M->BLN_PERMAT/100) * nVlr
            Else
               cMsg    := aRetExp[2]
               cCodCri := aRetExp[4]
            Endif
         Endif
      Endif
   Else
      //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
      //³ Calculo o valor do Medicamento baseado na Unidade de Medida      ³
      //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
      aRetExp := PLSUNIMED(M->BLN_CODDOC,{1,M->BLN_VLRMAT,aRet,dDataBase,"",cCodInt,"",cCodTab,;
                 cCodPad,cCodOpc,"","","","","","","","","","",nVlrUS})
      //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
      //³ Se nao ocorreu nenhum erro no calculo verifico o valor                  ³
      //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
      If aRetExp[1]
         nVlr := 0
         For nCont := 1 To Len(aRetExp[3])
             nVlr  += aRetExp[3,nCont,1]
         Next
         nRet += nVlr
      Else
         cMsg    := aRetExp[2]
         cCodCri := aRetExp[4]
      Endif
   Endif
Endif

Return(nRet)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³ PLSA58XMAT ³ Autor ³ Michele Tatagiba    ³ Data ³ 12.12.02 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ Verifica o valor total dos materiais                       ³±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSA58XMAT(lInclui)

LOCAL nInd      := 1
LOCAL nLinha    := 1
LOCAL nRet      := 0
LOCAL aRet      := {}
LOCAL aRetGet   := {}
LOCAL cCodPad   := ""
LOCAL aRetExp   := {}
LOCAL nQtdLin   := 0
LOCAL nCont

If lInclui
   nQtdLin := Len(oGet03:aCols) - 1
Else
   nQtdLin := Len(oGet03:aCols)
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Calcula o valor dos medicamentos                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nQtdLin > 0
   For nInd := 1 To nQtdLin
       //Ou a linha esta excluida ou a linha que esta seleciona e a que esta sendo desdeletada
       If !oGet03:aCols[nInd,Len(oGet03:aHeader)+1]
          aRetGet := PLS58XGET()
          nVlrUS  := aRetGet[1]
          aComEve := aRetGet[2]
          cCodPad := aRetGet[3]

          If oGet03:aCols[nInd,oGet03:PlRetPos("BLN_VLRMAT")] == 0
             If oGet03:aCols[nInd,oGet03:PlRetPos("BLN_PERMAT")] == 0
                If oGet03:aCols[nInd,oGet03:PlRetPos("BLN_NIVVAL")] == "1"
                   nRet += 0
                Endif
             Else
                //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
                //³ Busca o valor do medicamento no nivel mais alto        ³
                //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ                
                BS6->(DBSetOrder(4))
                If BS6->(DBSeek(xFilial("BS6")+M->BLD_CODINT+;
                                                 oGet03:aCols[nInd,oGet03:PlRetPos("BLN_TABMAT")]+;
                                                 oGet03:aCols[nInd,oGet03:PlRetPos("BLN_CODMAT")]+;
                                                 oGet03:aCols[nInd,oGet03:PlRetPos("BLN_SEQMAT")]))
                   aRetExp := PLSUNIMED(BS6->BS6_CODDOC,{1,BS6->BS6_MAPREC,{},dDataBase,"",M->BLD_CODINT,"",cCodTab,;
                                                           cCodPad,cCodOpc,"","","","","","","","","","",nVlrUS})
                   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
                   //³ Se nao ocorreu nenhum erro no calculo, verifico a porcentagem do valor  ³
                   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
                   If aRetExp[1]
                      nVlr := 0
                      For nCont := 1 To Len(aRetExp[3])
                          nVlr  += aRetExp[3,nCont,1]
                      Next
                      nRet    += (oGet03:aCols[nInd,oGet03:PlRetPos("BLN_PERMAT")]/100) * nVlr
                   Else
                      cMsg    := aRetExp[2]
                      cCodCri := aRetExp[4]
                   Endif
                Endif
             Endif
          Else
             //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
             //³ Calculo o valor do Medicamento baseado na Unidade de Medida      ³
             //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
             aRetExp := PLSUNIMED(oGet03:aCols[nInd,oGet03:PlRetPos("BLN_CODDOC")],;
                        {1,oGet03:aCols[nInd,oGet03:PlRetPos("BLN_VLRMAT")],aRet,dDataBase,"",cCodInt,"",cCodTab,;
                        cCodPad,cCodOpc,"","","","","","","","","","",nVlrUS})
             //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
             //³ Se nao ocorreu nenhum erro no calculo verifico o valor                  ³
             //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
             If aRetExp[1]
                nVlr := 0
                For nCont := 1 To Len(aRetExp[3])
                    nVlr  += aRetExp[3,nCont,1]
                Next
                nRet    += nVlr
             Else
                cMsg    := aRetExp[2]
                cCodCri := aRetExp[4]
             Endif
          Endif
       Endif
   Next
Endif

Return(nRet)                     

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³ PLSA58NAT  ³ Autor ³ Michele Tatagiba    ³ Data ³ 12.12.02 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ Verifica o valor do material na linha                      ³±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSA58XNAT(nLinha)

LOCAL nRet      := 0
LOCAL aRet      := {}
LOCAL aRetGet   := {}
LOCAL cCodPad   := ""
LOCAL aRetExp   := {}
LOCAL aComEve   := {}
LOCAL nCont

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Calcula o valor dos materiais                                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Len(oGet03:aCols) > 0
   If !oGet03:aCols[nLinha,Len(oGet03:aHeader)+1]
      aRetGet := PLS58XGET()
      nVlrUS  := aRetGet[1]
      aComEve := aRetGet[2]
      cCodPad := aRetGet[3]

      If oGet03:aCols[nLinha,oGet03:PlRetPos("BLN_VLRMAT")] == 0
         If oGet03:aCols[nLinha,oGet03:PlRetPos("BLN_PERMAT")] == 0
            If oGet03:aCols[nLinha,oGet03:PlRetPos("BLN_NIVVAL")] == "1"
               nRet += 0
            Endif
         Else
            //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
            //³ Busca o valor do material no nivel mais alto           ³
            //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ                
            BS6->(DBSetOrder(4))
            If BS6->(DBSeek(xFilial("BS6")+M->BLD_CODINT+;
                                             oGet03:aCols[nLinha,oGet03:PlRetPos("BLN_TABMAT")]+;
                                             oGet03:aCols[nLinha,oGet03:PlRetPos("BLN_CODMAT")]+;
                                             oGet03:aCols[nLinha,oGet03:PlRetPos("BLN_SEQMAT")]))
               aRetExp := PLSUNIMED(BS6->BS6_CODDOC,{1,BS6->BS6_MAPREC,{},dDataBase,"",M->BLD_CODINT,"",cCodTab,;
                                                       cCodPad,cCodOpc,"","","","","","","","","","",nVlrUS})
               //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
               //³ Se nao ocorreu nenhum erro no calculo, verifico a porcentagem do valor  ³
               //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
               If aRetExp[1]
                  nVlr := 0
                  For nCont := 1 To Len(aRetExp[3])
                      nVlr  += aRetExp[3,nCont,1]
                  Next
                  nRet    += (oGet03:aCols[nLinha,oGet03:PlRetPos("BLN_PERMAT")]/100) * nVlr
               Else
                  cMsg    := aRetExp[2]
                  cCodCri := aRetExp[4]
               Endif
            Endif
         Endif
      Else
         //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
         //³ Calculo o valor do Medicamento baseado na Unidade de Medida      ³
         //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
         aRetExp := PLSUNIMED(oGet03:aCols[nLinha,oGet03:PlRetPos("BLN_CODDOC")],;
                    {1,oGet03:aCols[nLinha,oGet03:PlRetPos("BLN_VLRMAT")],aRet,dDataBase,"",cCodInt,"",cCodTab,;
                    cCodPad,cCodOpc,"","","","","","","","","","",nVlrUS})
         //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
         //³ Se nao ocorreu nenhum erro no calculo verifico o valor                  ³
         //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
         If aRetExp[1]
            nVlr := 0
            For nCont := 1 To Len(aRetExp[3])
                nVlr  += aRetExp[3,nCont,1]
            Next
            nRet    += nVlr
         Else
           cMsg    := aRetExp[2]
           cCodCri := aRetExp[4]
         Endif
      Endif
   Endif
Endif

Return(nRet)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³ PLS58XVBLF ³ Autor ³ Michele Tatagiba    ³ Data ³ 20.03.02 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³Calcula o valor do pacote a partir dos medicamento           ±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLS58XVBLF(lInclui)
       
LOCAL nInd      := 1
LOCAL nLinha    := 1
LOCAL nRet      := 0
LOCAL aRet      := {}
LOCAL aRetGet   := {}
LOCAL cCodPad   := ""  
LOCAL cMsg      := ""
LOCAL cCodCri   := ""
LOCAL aRetExp   := {}
LOCAL nVlr      := 0
LOCAL nVlrUS    := 0
LOCAL lExiste   := .F.
LOCAL nCont

DEFAULT lInclui := .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Devido ao filtro, preciso percorrer todo o browse para saber se existem linhas em branco     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
While nInd <= Len(oGet02:aCols) .And. !lExiste
    If !Empty(oGet02:aCols[nInd,oGet02:PlRetPos("BLF_TABMED")])
       lExiste := .T.
    Endif    
    nInd ++
Enddo

If lExiste
   If Len(oGet02:aCols) == Len(oGet02:aVetTrab)
      nLinha := oGet02:Linha()
      nRet   := PLSA58XMED(.F.)
   Else
      nRet   := PLSA58XMED(.T.)
   Endif
Endif

If lInclui
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Caso seja alteracao de uma linha                                    ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ   
   If Len(oGet02:aCols) == Len(oGet02:aVetTrab) .And. lExiste
      nLinha := oGet02:Linha()
      nRet   := nRet - PLSA58XFAT(nLinha)
   Endif

   aRetGet := PLS58XGET()
   nVlrUS  := aRetGet[1]
   aComEve := aRetGet[2]
   cCodPad := aRetGet[3]

   If M->BLF_VLRMED == 0
      If M->BLF_PERMED == 0
         If M->BLF_NIVVAL == "1"
            nRet += 0
         Endif
      Else
         //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
         //³ Busca o valor do medicamento no nivel mais alto        ³
         //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ                
         BS4->(DBSetOrder(2))
         If BS4->(DBSeek(xFilial("BS4")+M->BLD_CODINT+M->BLF_TABMED+M->BLF_PREMED+M->BLF_PREAPR+M->BLF_PRELAB+M->BLF_SEQMED))
            aRetExp := PLSUNIMED(BS4->BS4_CODDOC,{1,BS4->BS4_PREPRE,{},dDataBase,"",M->BLD_CODINT,"",cCodTab,;
                                                    cCodPad,cCodOpc,"","","","","","","","","","",nVlrUS})
            //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
            //³ Se nao ocorreu nenhum erro no calculo, verifico a porcentagem do valor  ³
            //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
            If aRetExp[1]
               nVlr := 0
               For nCont := 1 To Len(aRetExp[3])
                   nVlr  += aRetExp[3,nCont,1]
               Next
               nRet    += (M->BLF_PERMED/100) * nVlr
            Else
               cMsg    := aRetExp[2]
               cCodCri := aRetExp[4]
            Endif
         Endif
      Endif
   Else
      //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
      //³ Calculo o valor do Medicamento baseado na Unidade de Medida      ³
      //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
      aRetExp := PLSUNIMED(M->BLF_CODDOC,{1,M->BLF_VLRMED,aRet,dDataBase,"",cCodInt,"",cCodTab,;
                 cCodPad,cCodOpc,"","","","","","","","","","",nVlrUS})
      //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
      //³ Se nao ocorreu nenhum erro no calculo verifico o valor                  ³
      //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
      If aRetExp[1]
         nVlr := 0
         For nCont := 1 To Len(aRetExp[3])
             nVlr  += aRetExp[3,nCont,1]
         Next
         nRet += nVlr
      Else
         cMsg    := aRetExp[2]
         cCodCri := aRetExp[4]
      Endif
   Endif
Endif
   
Return(nRet)
           

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³ PLSA58XMED ³ Autor ³ Michele Tatagiba    ³ Data ³ 12.12.02 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ Verifica o valor total dos medicamentos                    ³±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSA58XMED(lInclui)

LOCAL nInd      := 1
LOCAL nLinha    := 1
LOCAL nRet      := 0
LOCAL aRet      := {}
LOCAL aRetGet   := {}
LOCAL cCodPad   := ""
LOCAL aRetExp   := {}
LOCAL nQtdLin   := 0
LOCAL nCont

If lInclui
   nQtdLin := Len(oGet02:aCols) - 1
Else
   nQtdLin := Len(oGet02:aCols)
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Calcula o valor dos medicamentos                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nQtdLin > 0
   For nInd := 1 To nQtdLin
       //Ou a linha esta excluida ou a linha que esta seleciona e a que esta sendo desdeletada
       If !oGet02:aCols[nInd,Len(oGet02:aHeader)+1]
          aRetGet := PLS58XGET()
          nVlrUS  := aRetGet[1]
          aComEve := aRetGet[2]
          cCodPad := aRetGet[3]

          If oGet02:aCols[nInd,oGet02:PlRetPos("BLF_VLRMED")] == 0
             If oGet02:aCols[nInd,oGet02:PlRetPos("BLF_PERMED")] == 0
                If oGet02:aCols[nInd,oGet02:PlRetPos("BLF_NIVVAL")] == "1"
                   nRet += 0
                Endif
             Else
                //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
                //³ Busca o valor do medicamento no nivel mais alto        ³
                //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ                
                BS4->(DBSetOrder(2))
                If BS4->(DBSeek(xFilial("BS4")+M->BLD_CODINT+;
                                                 oGet02:aCols[nInd,oGet02:PlRetPos("BLF_TABMED")]+;
                                                 oGet02:aCols[nInd,oGet02:PlRetPos("BLF_PREMED")]+;
                                                 oGet02:aCols[nInd,oGet02:PlRetPos("BLF_PREAPR")]+;
                                                 oGet02:aCols[nInd,oGet02:PlRetPos("BLF_PRELAB")]+;
                                                 oGet02:aCols[nInd,oGet02:PlRetPos("BLF_SEQMED")]))
                   aRetExp := PLSUNIMED(BS4->BS4_CODDOC,{1,BS4->BS4_PREPRE,{},dDataBase,"",M->BLD_CODINT,"",cCodTab,;
                                                           cCodPad,cCodOpc,"","","","","","","","","","",nVlrUS})
                   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
                   //³ Se nao ocorreu nenhum erro no calculo, verifico a porcentagem do valor  ³
                   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
                   If aRetExp[1]
                      nVlr := 0
                      For nCont := 1 To Len(aRetExp[3])
                          nVlr  += aRetExp[3,nCont,1]
                      Next
                      nRet    += (oGet02:aCols[nInd,oGet02:PlRetPos("BLF_PERMED")]/100) * nVlr
                   Else
                      cMsg    := aRetExp[2]
                      cCodCri := aRetExp[4]
                   Endif
                Endif
             Endif
          Else
             //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
             //³ Calculo o valor do Medicamento baseado na Unidade de Medida      ³
             //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
             aRetExp := PLSUNIMED(oGet02:aCols[nInd,oGet02:PlRetPos("BLF_CODDOC")],;
                        {1,oGet02:aCols[nInd,oGet02:PlRetPos("BLF_VLRMED")],aRet,dDataBase,"",cCodInt,"",cCodTab,;
                        cCodPad,cCodOpc,"","","","","","","","","","",nVlrUS})
             //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
             //³ Se nao ocorreu nenhum erro no calculo verifico o valor                  ³
             //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
             If aRetExp[1]
                nVlr := 0
                For nCont := 1 To Len(aRetExp[3])
                    nVlr  += aRetExp[3,nCont,1]
                Next
                nRet    += nVlr
             Else
                cMsg    := aRetExp[2]
                cCodCri := aRetExp[4]
             Endif
          Endif
       Endif
   Next
Endif

Return(nRet)                     

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³ PLSA58FAT  ³ Autor ³ Michele Tatagiba    ³ Data ³ 12.12.02 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ Verifica o valor do medicamento na linha                   ³±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSA58XFAT(nLinha)

LOCAL nRet      := 0
LOCAL aRet      := {}
LOCAL aRetGet   := {}
LOCAL cCodPad   := ""
LOCAL aRetExp   := {}
LOCAL aComEve   := {}
LOCAL nCont

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Calcula o valor dos medicamentos                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Len(oGet02:aCols) > 0
   If !oGet02:aCols[nLinha,Len(oGet02:aHeader)+1]
      aRetGet := PLS58XGET()
      nVlrUS  := aRetGet[1]
      aComEve := aRetGet[2]
      cCodPad := aRetGet[3]

      If oGet02:aCols[nLinha,oGet02:PlRetPos("BLF_VLRMED")] == 0
         If oGet02:aCols[nLinha,oGet02:PlRetPos("BLF_PERMED")] == 0
            If oGet02:aCols[nLinha,oGet02:PlRetPos("BLF_NIVVAL")] == "1"
               nRet += 0
            Endif
         Else
            //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
            //³ Busca o valor do medicamento no nivel mais alto        ³
            //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ                
            BS4->(DBSetOrder(2))
            If BS4->(DBSeek(xFilial("BS4")+M->BLD_CODINT+;
                                             oGet02:aCols[nLinha,oGet02:PlRetPos("BLF_TABMED")]+;
                                             oGet02:aCols[nLinha,oGet02:PlRetPos("BLF_PREMED")]+;
                                             oGet02:aCols[nLinha,oGet02:PlRetPos("BLF_PREAPR")]+;
                                             oGet02:aCols[nLinha,oGet02:PlRetPos("BLF_PRELAB")]+;
                                             oGet02:aCols[nLinha,oGet02:PlRetPos("BLF_SEQMED")]))
               aRetExp := PLSUNIMED(BS4->BS4_CODDOC,{1,BS4->BS4_PREPRE,{},dDataBase,"",M->BLD_CODINT,"",cCodTab,;
                                                       cCodPad,cCodOpc,"","","","","","","","","","",nVlrUS})
               //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
               //³ Se nao ocorreu nenhum erro no calculo, verifico a porcentagem do valor  ³
               //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
               If aRetExp[1]
                  nVlr := 0
                  For nCont := 1 To Len(aRetExp[3])
                      nVlr  += aRetExp[3,nCont,1]
                  Next
                  nRet    += (oGet02:aCols[nLinha,oGet02:PlRetPos("BLF_PERMED")]/100) * nVlr
               Else
                  cMsg    := aRetExp[2]
                  cCodCri := aRetExp[4]
               Endif
            Endif
         Endif
      Else
         //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
         //³ Calculo o valor do Medicamento baseado na Unidade de Medida      ³
         //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
         aRetExp := PLSUNIMED(oGet02:aCols[nLinha,oGet02:PlRetPos("BLF_CODDOC")],;
                    {1,oGet02:aCols[nLinha,oGet02:PlRetPos("BLF_VLRMED")],aRet,dDataBase,"",cCodInt,"",cCodTab,;
                    cCodPad,cCodOpc,"","","","","","","","","","",nVlrUS})
         //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
         //³ Se nao ocorreu nenhum erro no calculo verifico o valor                  ³
         //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
         If aRetExp[1]
            nVlr := 0
            For nCont := 1 To Len(aRetExp[3])
                nVlr  += aRetExp[3,nCont,1]
            Next
            nRet    += nVlr
         Else
           cMsg    := aRetExp[2]
           cCodCri := aRetExp[4]
         Endif
      Endif
   Endif
Endif

Return(nRet)


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³ PLS58XVBLE ³ Autor ³ Michele Tatagiba    ³ Data ³ 20.03.02 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ Calculo do valor do pacote a partir da Tb.Dinamica Evento  ³±±±
±±³          ³ na inclusao e exclusao de uma linha                        ³±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLS58XVBLE(lInclui)

LOCAL nValCH    := 0
LOCAL nI        := 1
LOCAL nLinha    := 1
LOCAL nRet      := 0
LOCAL aRetorno  := {}
LOCAL aComEve   := {}

DEFAULT lInclui := .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se existe alguma linha no acols para calcular o valor total³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !Empty(oGet01:aCols[1,oGet01:PlRetPos("BLE_CODOPC")])
   If Len(oGet01:aCols) == Len(oGet01:aVetTrab)
      nLinha := oGet01:Linha()
      nRet := PLSA58XTBP(.F.)
   Else
      nRet := PLSA58XTBP(.T.)
   Endif
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Calcula o valor dos procedimetos do folder Tabela Padrao            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lInclui
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Caso seja alteracao de uma linha                                    ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   If Len(oGet01:aCols) == Len(oGet01:aVetTrab) .And. !Empty(oGet01:aCols[1,oGet01:PlRetPos("BLE_CODOPC")])
      nLinha := oGet01:Linha()
      nRet   := nRet - PLSA58XTAT(nLinha)
   Endif
   
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Calcula o valor dos procedimentos da Tb.Dinamica Evento             ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ      
   If M->BLE_FORMUL == "1"
      nValCH   := M->BLE_VALCH
   Else
      aRetorno := PLSParAna(M->BLE_EXPRES)
      If Empty(aRetorno[1])
         nValCH   := &(M->BLE_EXPRES)
      Endif
   Endif

   BA8->(DBSetOrder(4))
   BA8->(DBSeek(xFilial("BA8")+M->BLE_CODOPC+M->BLD_CODINT+M->BLE_CODTAB))
   aComEve  := PLSCOMEVE(M->BLE_CODTAB,BA8->BA8_CDPADP,M->BLE_CODOPC,M->BLD_CODINT)
   nRef     := PLS58XCALC(M->BLE_CODTAB,BA8->BA8_CDPADP,M->BLE_CODOPC,M->BLD_CODINT,aComEve,{},{},{},0,"",nValCH)
   nRet     += nRef
   M->BLE_VLRPRO := nRef
Endif

Return(nRet)


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³ PLS58XBLE  ³ Autor ³ Michele Tatagiba    ³ Data ³ 20.03.02 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ Validacao da linha do procedimento da Tb.Dinamica Evento   ³±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLS58XBLE(lInclui)
       
LOCAL lRet   := .F.
      
If lInclui
   If M->BLE_FORMUL == "1"
      If !Empty(M->BLE_VALCH)
         lRet := .T.
      Endif
   Else
      If !Empty(M->BLE_EXPRES)
         lRet := .T.
      Endif
   Endif
   
   M->BLD_VALPAD := PLS58XVBLE(.T.)
   M->BLD_VALMED := PLSA58XMED(.F.)
   M->BLD_VALMAT := PLSA58XMAT(.F.)
   M->BLD_VALTAX := PLSA58XTAX(.F.)
   M->BLD_VALDIA := PLS58XVBLQ(.F.)
Else
   lRet   := .T.
   
   If !oGet01:aCols[oGet01:Linha(),Len(oGet01:aHeader)+1]        
      PLS58XUALL(oGet01:aCols[oGet01:Linha(),oGet01:PlRetPos("BLE_CODTAB")],;
                 oGet01:aCols[oGet01:Linha(),oGet01:PlRetPos("BLE_CODOPC")])
   Else
      PLS58XDALL(oGet01:aCols[oGet01:Linha(),oGet01:PlRetPos("BLE_CODTAB")],;
                 oGet01:aCols[oGet01:Linha(),oGet01:PlRetPos("BLE_CODOPC")])
   Endif
              
   M->BLD_VALPAD := PLS58XVBLE(.F.)
   M->BLD_VALMED := PLSA58XMED(.F.)
   M->BLD_VALMAT := PLSA58XMAT(.F.)
   M->BLD_VALTAX := PLSA58XTAX(.F.)
   M->BLD_VALDIA := PLS58XVBLQ(.F.)
Endif

If !lRet
   Help("",1,"PLS58XBLE")
Else
   nValTot       := M->(BLD_VALMAT+BLD_VALMED+BLD_VALPAD+BLD_VALTAX+BLD_VALDIA)
   oSay01:Refresh()
   lRefresh      := .T.
   oEnchoice:oBox:Refresh()
   oGet01:oBrowse:oBrowse:SetFocus()
Endif

Return(lRet)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³ PLS58XBLF  ³ Autor ³ Michele Tatagiba    ³ Data ³ 20.03.02 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ Validacao da linha dos medicamentos                        ³±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLS58XBLF(lInclui)
                                             
If lInclui
   M->BLD_VALMED := PLS58XVBLF(.T.)
   M->BLD_VALPAD := PLSA58XTBP(.F.)
   M->BLD_VALMAT := PLSA58XMAT(.F.)
   M->BLD_VALTAX := PLSA58XTAX(.F.)
   M->BLD_VALDIA := PLS58XVBLQ(.F.)   
Else
   M->BLD_VALMED := PLS58XVBLF(.F.) 
   M->BLD_VALPAD := PLSA58XTBP(.F.)
   M->BLD_VALMAT := PLSA58XMAT(.F.)
   M->BLD_VALTAX := PLSA58XTAX(.F.)
   M->BLD_VALDIA := PLS58XVBLQ(.F.)   
Endif

nValTot       := M->(BLD_VALMAT+BLD_VALMED+BLD_VALPAD+BLD_VALTAX+BLD_VALDIA)
oSay01:Refresh()
lRefresh      := .T.
oEnchoice:oBox:Refresh()
oGet02:oBrowse:oBrowse:SetFocus()
Return(.T.)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³ PLS58XBLO  ³ Autor ³ Michele Tatagiba    ³ Data ³ 23.08.02 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ Validacao da linha das Taxas                               ³±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLS58XBLO(lInclui)
                                             
If lInclui                           
   M->BLD_VALTAX := PLS58XVBLO(.T.)
   M->BLD_VALMED := PLSA58XMED(.F.)
   M->BLD_VALMAT := PLSA58XMAT(.F.)
   M->BLD_VALPAD := PLSA58XTBP(.F.)
   M->BLD_VALDIA := PLS58XVBLQ(.F.)
Else
   M->BLD_VALPAD := PLSA58XTBP(.F.)
   M->BLD_VALMED := PLSA58XMED(.F.)
   M->BLD_VALMAT := PLSA58XMAT(.F.)
   M->BLD_VALTAX := PLS58XVBLO(.F.)
   M->BLD_VALDIA := PLS58XVBLQ(.F.)   
Endif

nValTot       := M->(BLD_VALMAT+BLD_VALMED+BLD_VALPAD+BLD_VALTAX+BLD_VALDIA)
oSay01:Refresh()
lRefresh      := .T.
oEnchoice:oBox:Refresh()
oGet04:oBrowse:oBrowse:SetFocus()

Return(.T.)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³ PLS58XBLQ  ³ Autor ³ Michele Tatagiba    ³ Data ³ 12.09.02 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ Validacao da linha das Diarias                             ³±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLS58XBLQ(lInclui)
                                             
If lInclui
   M->BLD_VALDIA := PLS58XVBLQ(.T.)
   M->BLD_VALMED := PLSA58XMED(.F.)
   M->BLD_VALMAT := PLSA58XMAT(.F.)
   M->BLD_VALTAX := PLSA58XTAX(.F.)
   M->BLD_VALPAD := PLSA58XTBP(.F.)
Else
   M->BLD_VALPAD := PLSA58XTBP(.F.)
   M->BLD_VALMED := PLSA58XMED(.F.)
   M->BLD_VALMAT := PLSA58XMAT(.F.)
   M->BLD_VALTAX := PLSA58XTAX(.F.)
   M->BLD_VALDIA := PLS58XVBLQ(.F.)   
Endif

nValTot       := M->(BLD_VALMAT+BLD_VALMED+BLD_VALPAD+BLD_VALTAX+BLD_VALDIA)
oSay01:Refresh()
lRefresh      := .T.
oEnchoice:oBox:Refresh()
oGet05:oBrowse:oBrowse:SetFocus()

Return(.T.)



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³ PLS58XBLN  ³ Autor ³ Michele Tatagiba    ³ Data ³ 20.03.02 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ Validacao da linha dos materiais                           ³±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLS58XBLN(lInclui)
                                       
LOCAL nValor := 0
       
If lInclui
   M->BLD_VALMAT := PLS58XVBLN(.T.)
   M->BLD_VALPAD := PLSA58XTBP(.F.)
   M->BLD_VALMED := PLSA58XMED(.F.)
   M->BLD_VALTAX := PLSA58XTAX(.F.)
   M->BLD_VALDIA := PLS58XVBLQ(.F.)
Else
   M->BLD_VALPAD := PLSA58XTBP(.F.)
   M->BLD_VALMED := PLSA58XMED(.F.)
   M->BLD_VALMAT := PLS58XVBLN(.F.)
   M->BLD_VALTAX := PLSA58XTAX(.F.)
   M->BLD_VALDIA := PLS58XVBLQ(.F.)
Endif

nValTot       := M->(BLD_VALMAT+BLD_VALMED+BLD_VALPAD+BLD_VALTAX+BLD_VALDIA)
oSay01:Refresh()
lRefresh      := .T.
oEnchoice:oBox:Refresh()     
oGet03:oBrowse:oBrowse:SetFocus()

Return(.T.)

           

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³ PLSA58XTBP ³ Autor ³ Michele Tatagiba    ³ Data ³ 21.03.02 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ Pesquisa no aCols da Tabela Padrao os procedimentos        ³±±±
±±³          ³ para Calculo.                                              ³±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSA58XTBP(lInclui)

LOCAL nInd    := 1
LOCAL nI      := 1
LOCAL nValCH  := 0
LOCAL nRet    := 0
LOCAL lExist  := .F.
LOCAL cCodTab
LOCAL cCodPro
LOCAL cNaoPode := Space(50)
LOCAL aComEve  := {}
LOCAL nQtdLin

If lInclui
   nQtdLin := Len(oGet01:aCols) - 1
Else
   nQtdLin := Len(oGet01:aCols)
Endif
      
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Calcula o valor dos procedimentos do folder tabela Padrao           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
BD4->(DBSetOrder(1))

If nQtdLin > 0
   For nInd := 1 To nQtdLin
       If !oGet01:aCols[nInd,Len(oGet01:aHeader)+1]    
          lExist  := .F.
          aComEve := {}
       
          If oGet01:aCols[nInd,oGet01:PlRetPos("BLE_FORMUL")] == "1"
             nValCH := oGet01:aCols[nInd,oGet01:PlRetPos("BLE_VALCH")]
          Else                        
             If oGet01:aCols[nInd,oGet01:PlRetPos("BLE_FORMUL")] == "2"
                aRetorno := PLSParAna(oGet01:aCols[nInd,oGet01:PlRetPos("BLE_EXPRES")])
                If Empty(aRetorno[1])
                   nValCH   := &(oGet01:aCols[nInd,oGet01:PlRetPos("BLE_EXPRES")])
                Endif
             Endif          
          Endif
                                                        
          cCodPro := oGet01:aCols[nInd,oGet01:PlRetPos("BLE_CODOPC")] 
          cCodTab := oGet01:aCols[nInd,oGet01:PlRetPos("BLE_CODTAB")]
           
          //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
          //³ Calcula o valor de cada parte do procedimento multiplicando pelo fator da US no BLE   ³
          //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
          If Len(aColsBLI) > 0
             For nI := 1 To Len(aColsBLI)
                 If cCodTab == aColsBLI[nI,GdFieldPos("BLI_CODTAB",aHeadBLI)] .And. cCodPro == aColsBLI[nI,GdFieldPos("BLI_CODPRO",aHeadBLI)]
                    If !aColsBLI[nI,Len(aHeadBLI)+1] .And. !Empty(aColsBLI[nI,GdFieldPos("BLI_CODREC",aHeadBLI)])
                       BD3->(DBSetOrder(1))
                       If BD3->(DBSeek(xFilial("BD3")+aColsBLI[nI,GdFieldPos("BLI_CODREC",aHeadBLI)]))
                          aadd(aComEve,{Alltrim(aColsBLI[nI,GdFieldPos("BLI_CODREC",aHeadBLI)]),;
                                        Str(BD3->BD3_ORDEM),;
                                        aColsBLI[nI,GdFieldPos("BLI_VALREF",aHeadBLI)],;
                                        0,;
                                        0,;
                                        BD3->BD3_RDMAKE,;
                                        AllTrim(BD3->BD3_UNIDAD)})
                       Endif
                       lExist := .T.
                    Else
                       cNaoPode := aColsBLI[nI,GdFieldPos("BLI_CODREC",aHeadBLI)]
                    Endif
                 Endif
             Next
          Endif
          //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
          //³ Caso nao haja diferenciacao das partes do procedimento, pego o que esta na TDE        ³
          //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ             
          BA8->(DBSetOrder(4))
          BA8->(DBSeek(xFilial("BA8")+cCodPro+M->BLD_CODINT+cCodTab))

          If !lExist
             If BD4->(DBSeek(xFilial("BD4")+M->BLD_CODINT+cCodTab+BA8->BA8_CDPADP+cCodPro))
                While !BD4->(EOF()) .And. BD4->(BD4_FILIAL+BD4_CODTAB+BD4_CDPADP+BD4_CODPRO) == xFilial("BD4")+M->BLD_CODINT+cCodTab+BA8->BA8_CDPADP+cCodPro
                      If !(BD4->BD4_CODIGO $ cNaoPode)                         
                         BD3->(DBSetOrder(1))
                         If BD3->(DBSeek(xFilial("BD3")+BD4->BD4_CODIGO))
                            aadd(aComEve,{Alltrim(BD4->BD4_CODIGO),Str(BD3->BD3_ORDEM),BD4->BD4_VALREF,BD4->BD4_VLMED,BD4->BD4_PERACI,BD3->BD3_RDMAKE,AllTrim(BD3->BD3_UNIDAD)})
                         Endif
                      Endif
                BD4->(DBSkip())
                Enddo
             Endif
          Endif
          
          nRet += PLS58XCALC(cCodTab,BA8->BA8_CDPADP,cCodPro,M->BLD_CODINT,aComEve,{},{},{},0,"",nValCH)

       Endif
   Next
Endif

Return(nRet)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³ PLSA58XTAT ³ Autor ³ Michele Tatagiba    ³ Data ³ 21.03.02 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ Verifia no registro atual o proceidmento para calculo      ³±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSA58XTAT(nLinha)

LOCAL nInd     := 1
LOCAL nI       := 1
LOCAL nValCH   := 0
LOCAL nRet     := 0
LOCAL lExist   := .F.
LOCAL cNaoPode := Space(50)
LOCAL aComEve  := {}
LOCAL aRetorno := {}
LOCAL cCodTab
LOCAL cCodPro

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Calcula o valor dos procedimentos do folder tabela Padrao           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
BD4->(DBSetOrder(1))

If Len(oGet01:aCols) > 0
   If !oGet01:aCols[nLinha,Len(oGet01:aHeader)+1]
      If oGet01:aCols[nLinha,oGet01:PlRetPos("BLE_FORMUL")] == "1"
         nValCH := oGet01:aCols[nLinha,oGet01:PlRetPos("BLE_VALCH")]
      Else                        
         If oGet01:aCols[nLinha,oGet01:PlRetPos("BLE_FORMUL")] == "2"
            aRetorno := PLSParAna(oGet01:aCols[nLinha,oGet01:PlRetPos("BLE_EXPRES")])
            If Empty(aRetorno[1])
               nValCH   := &(oGet01:aCols[nLinha,oGet01:PlRetPos("BLE_EXPRES")])
            Endif
         Endif          
      Endif
                                                        
      cCodPro := oGet01:aCols[nLinha,oGet01:PlRetPos("BLE_CODOPC")] 
      cCodTab := oGet01:aCols[nLinha,oGet01:PlRetPos("BLE_CODTAB")]
           
      //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
      //³ Calcula o valor de cada parte do procedimento multiplicando pelo fator da US no BLE   ³
      //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
      If Len(aColsBLI) > 0
         For nI := 1 To Len(aColsBLI)
             If cCodTab == aColsBLI[nI,GdFieldPos("BLI_CODTAB",aHeadBLI)] .And. cCodPro == aColsBLI[nI,GdFieldPos("BLI_CODPRO",aHeadBLI)]
                If !aColsBLI[nI,Len(aHeadBLI)+1] .And. !Empty(aColsBLI[nI,GdFieldPos("BLI_CODREC",aHeadBLI)])
                   BD3->(DBSetOrder(1))
                   If BD3->(DBSeek(xFilial("BD3")+aColsBLI[nI,GdFieldPos("BLI_CODREC",aHeadBLI)]))
                      aadd(aComEve,{Alltrim(aColsBLI[nI,GdFieldPos("BLI_CODREC",aHeadBLI)]),;
                                    Str(BD3->BD3_ORDEM),;
                                    aColsBLI[nI,GdFieldPos("BLI_VALREF",aHeadBLI)],;
                                    0,;
                                    0,;
                                    BD3->BD3_RDMAKE,;
                                    AllTrim(BD3->BD3_UNIDAD)})
                   Endif
                   lExist := .T.
                Else
                   cNaoPode := aColsBLI[nI,GdFieldPos("BLI_CODREC",aHeadBLI)]
                Endif
             Endif
         Next
      Endif

      //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
      //³ Caso nao haja diferenciacao das partes do procedimento, pego o que esta na TDE        ³
      //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ             
      BA8->(DBSetOrder(4))
      BA8->(DBSeek(xFilial("BA8")+cCodPro+M->BLD_CODINT+cCodTab))

      If !lExist
         If BD4->(DBSeek(xFilial("BD4")+M->BLD_CODINT+cCodTab+BA8->BA8_CDPADP+cCodPro))
            While !BD4->(EOF()) .And. BD4->(BD4_FILIAL+BD4_CODTAB+BD4_CDPADP+BD4_CODPRO) == xFilial("BD4")+M->BLD_CODINT+cCodTab+BA8->BA8_CDPADP+cCodPro
                  If !(BD4->BD4_CODIGO $ cNaoPode)                         
                     BD3->(DBSetOrder(1))
                     If BD3->(DBSeek(xFilial("BD3")+BD4->BD4_CODIGO))
                        aadd(aComEve,{Alltrim(BD4->BD4_CODIGO),Str(BD3->BD3_ORDEM),BD4->BD4_VALREF,BD4->BD4_VLMED,BD4->BD4_PERACI,BD3->BD3_RDMAKE,AllTrim(BD3->BD3_UNIDAD)})
                     Endif
                  Endif
            BD4->(DBSkip())
            Enddo
         Endif
      Endif
          
      nRet := PLS58XCALC(cCodTab,BA8->BA8_CDPADP,cCodPro,M->BLD_CODINT,aComEve,{},{},{},0,"",nValCH)
   Endif
Endif

Return(nRet)


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³ PLSA58XTBL ³ Autor ³ Michele Tatagiba    ³ Data ³ 21.03.02 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ Pesquisa no aCols da Tabela Padrao os procedimentos        ³±±±
±±³          ³ para Calculo, considerando a linha que esta deletada       ³±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function PLSA58XTBL(nLinha)
      
LOCAL nInd    := 1
LOCAL nI      := 1
LOCAL nValCH  := 0
LOCAL nRet    := 0
LOCAL lExist  := .F.
LOCAL aComEve := {}
LOCAL cCodTab
LOCAL cCodPro              
LOCAL cNaoPode := Space(50)
      
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Calcula o valor dos procedimentos do folder tabela Padrao           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
BD4->(DBSetOrder(1))

If Len(oGet01:aCols) > 0
   lExist := .F.
   If oGet01:aCols[nLinha,oGet01:PlRetPos("BLE_FORMUL")] == "1"
      nValCH := oGet01:aCols[nLinha,oGet01:PlRetPos("BLE_VALCH")]
   Else                        
      If oGet01:aCols[nLinha,oGet01:PlRetPos("BLE_FORMUL")] == "2"
         aRetorno := PLSParAna(oGet01:aCols[nLinha,oGet01:PlRetPos("BLE_EXPRES")])
         If Empty(aRetorno[1])
            nValCH   := &(oGet01:aCols[nLinha,oGet01:PlRetPos("BLE_EXPRES")])
         Endif
      Endif          
   Endif
                                                        
   cCodPro := oGet01:aCols[nLinha,oGet01:PlRetPos("BLE_CODOPC")] 
   cCodTab := oGet01:aCols[nLinha,oGet01:PlRetPos("BLE_CODTAB")]
           
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Calcula o valor de cada parte do procedimento multiplicando pelo fator da US no BLE   ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   If Len(aColsBLI) > 0
      For nI := 1 To Len(aColsBLI)
          If cCodTab == aColsBLI[nI,GdFieldPos("BLI_CODTAB",aHeadBLI)] .And. cCodPro == aColsBLI[nI,GdFieldPos("BLI_CODPRO",aHeadBLI)]
             If !aColsBLI[nI,Len(aHeadBLI)+1] .And. !Empty(aColsBLI[nI,GdFieldPos("BLI_CODREC",aHeadBLI)])
                BD3->(DBSetOrder(1))
                If BD3->(DBSeek(xFilial("BD3")+aColsBLI[nI,GdFieldPos("BLI_CODREC",aHeadBLI)]))
                   aadd(aComEve,{Alltrim(aColsBLI[nI,GdFieldPos("BLI_CODREC",aHeadBLI)]),;
                                  Str(BD3->BD3_ORDEM),;
                                  aColsBLI[nI,GdFieldPos("BLI_VALREF",aHeadBLI)],;
                                  0,;
                                  0,;
                                  BD3->BD3_RDMAKE,;
                                  AllTrim(BD3->BD3_UNIDAD)})
                Endif
                lExist := .T.
             Else
                cNaoPode := aColsBLI[nI,GdFieldPos("BLI_CODREC",aHeadBLI)]
             Endif
          Endif
      Next
   Endif
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Caso nao haja diferenciacao das partes do procedimento, pego o que esta na TDE        ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   BA8->(DBSetOrder(4))
   BA8->(DBSeek(xFilial("BA8")+cCodPro+M->BLD_CODINT+cCodTab))
   If !lExist
      If BD4->(DBSeek(xFilial("BD4")+M->BLD_CODINT+cCodTab+BA8->BA8_CDPADP+cCodPro))
         While !BD4->(EOF()) .And. BD4->(BD4_FILIAL+BD4_CODTAB+BD4_CDPADP+BD4_CODPRO) == xFilial("BD4")+M->BLD_CODINT+cCodTab+BA8->BA8_CDPADP+cCodPro
               If !(BD4->BD4_CODIGO $ cNaoPode)
                  BD3->(DBSetOrder(1))
                  If BD3->(DBSeek(xFilial("BD3")+BD4->BD4_CODIGO))
                     aadd(aComEve,{Alltrim(BD4->BD4_CODIGO),Str(BD3->BD3_ORDEM),BD4->BD4_VALREF,BD4->BD4_VLMED,BD4->BD4_PERACI,BD3->BD3_RDMAKE,AllTrim(BD3->BD3_UNIDAD)})
                  Endif
               Endif
          BD4->(DBSkip())
          Enddo
      Endif
   Endif          

   nRet += PLS58XCALC(cCodTab,BA8->BA8_CDPADP,cCodPro,M->BLD_CODINT,aComEve,{},{},{},0,"",nValCH)
Endif

Return(nRet)

                                                                   
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³ PLS58XATU  ³ Autor ³ Michele Tatagiba    ³ Data ³ 21.03.02 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ Atualiza o valor do pacote quando modifico as propriedades ³±±±
±±³          ³ dos procedimentos.                                         ³±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLS58XATU()

If lConfirma   
   M->BLD_VALPAD := PLS58XVBLE(.F.)
   nValTot        := M->(BLD_VALMAT+BLD_VALMED+BLD_VALPAD+BLD_VALTAX+BLD_VALDIA)
   lRefresh       := .T.   
   oSay01:Refresh()
   oEnchoice:oBox:Refresh()
   oGet01:oBrowse:oBrowse:SetFocus()
Endif

Return(.T.)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³ PLS58XDES  ³ Autor ³ Michele Tatagiba    ³ Data ³ 21.03.02 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ Avalia o desconto/acrescimo a ser feito no valor total do  ³±±±
±±³          ³ pacote.                                                    ³±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLS58XDES()
       
LOCAL nValor   := 0
LOCAL nVlrAcr  := M->BLD_VLRACR
LOCAL nVlrDes  := M->BLD_VLRDES

M->BLD_VALMAT := PLS58XVBLN(.F.)
M->BLD_VALMED := PLS58XVBLF(.F.)
M->BLD_VALPAD := PLS58XVBLE(.F.)
M->BLD_VALTAX := PLS58XVBLO(.F.)
M->BLD_VALDIA := PLS58XVBLQ(.F.)

nValor := M->(BLD_VALMAT+BLD_VALMED+BLD_VALPAD+BLD_VALTAX+BLD_VALDIA)

If nValor <> 0
   If nVlrAcr <> 0
      If M->BLD_UNIACR == "0"
         nValor += nVlrAcr
      Else
         If M->BLD_UNIACR == "1"
            nValor += nValor * nVlrAcr/100
         Endif
      Endif
   Endif
   
   If nVlrDes <> 0
      nValor := M->(BLD_VALMAT+BLD_VALMED+BLD_VALPAD+BLD_VALTAX+BLD_VALDIA)   
      If M->BLD_UNIDES == "0"
         nValor -= nVlrDes
      Else
         If M->BLD_UNIDES == "1"
            nValor -= nValor * nVlrDes/100
         Endif
      Endif
   Endif    
   
   nValTot       := nValor
   lRefresh      := .T.                                   
   oSay01:Refresh()
   oEnchoice:oBox:Refresh()
   oGet01:oBrowse:oBrowse:SetFocus()   
   
Endif
      
Return(.T.)


Static Function PLS58XCALC(cCodTab,cCodPad,cCodPro,cCodInt,aComEve,aMedicam,aMaterial,aTaxas,nQtdDia,cCodDia,nVlrUs)

LOCAL nValorTot := 0
LOCAL nInd      := 1
LOCAL lOk       := .T.
LOCAL cMsg      := ""
LOCAL cRdmake   := ""
LOCAL aVetTab   := {}                                                 
LOCAL aRet      := {}
LOCAL nFor      := 0

DEFAULT nVlrUs  := 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta a composicao padrao do procedimento                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Len(aComEve) == 0
   aComEve  := PLSCOMEVE(cCodTab,cCodPad,cCodPro,cCodInt,"","","","")
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se existe composicao para o procedimento      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Len(aComEve) == 0
   PLSPOSGLO(PLSINTPAD(),__aCdCri028[1])
   cMsg    := PLSBCTDESC()
   MsgInfo(cMsg)
   Return(0)
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Coloca os componentes do Evento em ordem de prioridade ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aComEve := aSort(aComEve,,,{|x,y| x[2] < y[2]})
                          
For nInd := 1 To Len(aComEve)    
    cRdmake  := AllTrim(aComEve[nInd,6])
    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
    //³ Executa a funcao de cada unidade de medida para calcular o valor do procedimento ³
    //³ Essa funcao vai sempre retornar:                                                 ³
    //³ 1- Verificacao se a unidade de medida foi calculada corretamente.                ³
    //³    Conteudo: .T. ou .F.                                                          ³
    //³ 2- Mensagem que deveria emitir caso o calculo nao for feito corretamente.        ³    
    //³    Conteudo: Mensagem(string) a ser exibida.                                     ³
    //³ 3- Um vetor contendo as seguintes informacoes:                                   ³
    //³    Valor calculado da unidade de medida. Conteudo: Valor(numerico)               ³
    //³    Alias em que a informacao foi encontrada. Conteudo: Alias do arquivo(string)  ³
    //³    Numero do Auxiliar, caso a unidade seja AUX. Conteudo: Num. Auxiliar(numerico)³
    //³ 4- Codigo da mensagem(Glosa).                                                    ³    
    //³    Conteudo: 01,02,03 (string)                                                   ³
    //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    If !Empty(cRdmake)
       aRetExp   := {}
       aRetExp   := ExecBlock(cRdmake,.F.,.F.,{1,aComEve[nInd,3],aRet,dDataBase,"",cCodInt,"",cCodTab,;
                                                  cCodPad,cCodPro,"","","","","","","","","","",nVlrUS})
       aadd(aRet,{aComEve[nInd,1],aComEve[nInd,7],aRetExp[1],aRetExp[2],aRetExp[3],aRetExp[4]})
       
       For nFor := 1 To Len(aRetExp[3])
           If aRetExp[1]
              nValorTot += aRetExp[3,nFor,1]
           Endif
       Next
    Endif
Next

If Len(aRet) > 0
   nInd := 1
   While nInd <= Len(aRet) .And. lOk
         If !aRet[nInd,3]
            lOk  := aRet[nInd,3]
            cMsg := aRet[nInd,4]
         Endif

         nInd ++
    Enddo
Endif

If !lOk
   MsgAlert(cMsg)
Endif

Return(nValorTot)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ PLSBLNWhen ³ Autor ³ Michele Tatagiba    ³ Data ³ 22.08.02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Valida o X3_WHEN para os campos do BLN.                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSBLNWhen(cTipo)

LOCAL lRet    := .T.    
DEFAULT cTipo := ""

If M->BLN_FLAG == "1" .And. Empty(cTipo)
   lRet := .F.
Endif

If lRet .And. cTipo == "V" .And. !Empty(M->BLN_PERMAT)
   lRet := .F.
Endif

If lRet .And. cTipo == "P" .And. !Empty(M->BLN_VLRMAT)
   lRet := .F.
Endif

If lRet .And. cTipo == "N" .And. (!Empty(M->BLN_PERMAT) .Or. !Empty(M->BLN_VLRMAT))
   lRet := .F.
Endif

Return(lRet)


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ PLSBLFWhen ³ Autor ³ Michele Tatagiba    ³ Data ³ 22.08.02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Valida o X3_WHEN para os campos do BLF.                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSBLFWhen(cTipo)

LOCAL lRet    := .T.    
DEFAULT cTipo := ""

If M->BLF_FLAG == "1" .And. Empty(cTipo)
   lRet := .F.
Endif

If lRet .And. cTipo == "V" .And. !Empty(M->BLF_PERMED)
   lRet := .F.
Endif

If lRet .And. cTipo == "P" .And. !Empty(M->BLF_VLRMED)
   lRet := .F.
Endif

If lRet .And. cTipo == "N" .And. (!Empty(M->BLF_PERMED) .Or. !Empty(M->BLF_VLRMED))
   lRet := .F.
Endif

Return(lRet)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ PLSBLQWhen ³ Autor ³ Michele Tatagiba    ³ Data ³ 22.08.02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Valida o X3_WHEN para os campos do BLQ.                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSBLQWhen(cTipo)

LOCAL lRet    := .T.    
DEFAULT cTipo := ""

If M->BLQ_FLAG == "1" .And. Empty(cTipo)
   lRet := .F.
Endif       

If lRet .And. cTipo == "V" .And. !Empty(M->BLQ_PERDIA)
   lRet := .F.
Endif

If lRet .And. cTipo == "P" .And. !Empty(M->BLQ_VLRDIA)
   lRet := .F.
Endif

If lRet .And. cTipo == "N" .And. (!Empty(M->BLQ_PERDIA) .Or. !Empty(M->BLQ_VLRDIA))
   lRet := .F.
Endif

Return(lRet)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ PLSBLQRet  ³ Autor ³ Michele Tatagiba    ³ Data ³ 02.10.02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Retorna a data da vigencia em aberto da Diaria             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cCampo - Campo que vai ser retornado                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSBLQRet(cCampo)
    
LOCAL cConteu
LOCAL lRet    := .F.

If ValType(&(cCampo)) == "D"
   cConteu := ctod("")
Else
   If ValType(&(cCampo)) == "C"
      cConteu := ""
   Else
      If ValType(&(cCampo)) == "N"
         cConteu := 0
      Endif
   Endif
Endif
      
BP9->(DBSetOrder(1))
If BP9->(DBSeek(xFilial("BP9")+M->BLD_CODINT+M->BLQ_CODDIA))
   While !BP9->(EOF()) .And. xFilial("BP9")+M->BLD_CODINT+M->BLQ_CODDIA == BP9->(BP9_FILIAL+BP9_CODINT+BP9_CODIGO) .And.;
         !lRet
         If Empty(BP9->BP9_VIGATE)
            cConteu := &(cCampo)
            lRet    := .T.            
         Endif
   BP9->(DBSkip())
   Enddo
Endif

Return(cConteu)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ PLSBLOWhen ³ Autor ³ Michele Tatagiba    ³ Data ³ 22.08.02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Valida o X3_WHEN para os campos do BLO.                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSBLOWhen(cTipo)

LOCAL lRet    := .T.    
DEFAULT cTipo := ""

If M->BLO_FLAG == "1" .And. Empty(cTipo)
   lRet := .F.
Endif       

If lRet .And. cTipo == "V" .And. !Empty(M->BLO_PERTAX)
   lRet := .F.
Endif

If lRet .And. cTipo == "P" .And. !Empty(M->BLO_VLRTAX)
   lRet := .F.
Endif

If lRet .And. cTipo == "N" .And. (!Empty(M->BLO_PERTAX) .Or. !Empty(M->BLO_VLRTAX))
   lRet := .F.
Endif

Return(lRet)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ PLSBLORet  ³ Autor ³ Michele Tatagiba    ³ Data ³ 02.10.02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Retorna a data da vigencia em aberto da Taxa               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cCampo - Campo que vai ser retornado                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSBLORet(cCampo)
    
LOCAL cConteu
LOCAL lRet    := .F.

If ValType(&(cCampo)) == "D"
   cConteu := ctod("")
Else
   If ValType(&(cCampo)) == "C"
      cConteu := ""
   Else
      If ValType(&(cCampo)) == "N"
         cConteu := 0
      Endif
   Endif
Endif
      
BLP->(DBSetOrder(1))
If BLP->(DBSeek(xFilial("BLO")+M->BLD_CODINT+M->BLO_CODTAX))
   While !BLP->(EOF()) .And. xFilial("BLO")+M->BLD_CODINT+M->BLO_CODTAX == BLP->(BLP_FILIAL+BLP_CODINT+BLP_CODTAX) .And.;
         !lRet
         If Empty(BLP->BLP_VIGATE)
            cConteu := &(cCampo)
            lRet    := .T.
         Endif
   BLP->(DBSkip())
   Enddo
Endif

Return(cConteu)


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ PLSBLFRet  ³ Autor ³ Michele Tatagiba    ³ Data ³ 02.10.02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Retorna a data da vigencia em aberto do Medicamento        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cCampo - Campo que vai ser retornado                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSBLFRet(cCampo)
    
LOCAL cConteu
LOCAL lRet    := .F.

If ValType(&(cCampo)) == "D"
   cConteu := ctod("")
Else
   If ValType(&(cCampo)) == "C"
      cConteu := ""
   Else
      If ValType(&(cCampo)) == "N"
         cConteu := 0
      Endif
   Endif
Endif
      
BS4->(DBSetOrder(1))
If BS4->(DBSeek(xFilial("BS4")+M->BLD_CODINT+M->BLF_TABMED+M->BLF_PREMED+M->BLF_PREAPR+M->BLF_PRELAB))
   While !BS4->(EOF()) .And. xFilial("BS4")+M->BLD_CODINT+M->BLF_TABMED+M->BLF_PREMED+M->BLF_PREAPR+M->BLF_PRELAB == BS4->(BS4_FILIAL+BS4_CODINT+BS4_TABMED+BS4_PREMED+BS4_PREAPR+BS4_PRELAB) .And.;
         !lRet
         If Empty(BS4->BS4_VIGATE)
            cConteu := &(cCampo)
            lRet    := .T.
         Endif
   BS4->(DBSkip())
   Enddo
Endif

Return(cConteu)


/*                   
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ PLSBLNRet  ³ Autor ³ Michele Tatagiba    ³ Data ³ 02.10.02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Retorna a data da vigencia em aberto do Material           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cCampo - Campo que vai ser retornado                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSBLNRet(cCampo)
    
LOCAL cConteu
LOCAL lRet    := .F.

If ValType(&(cCampo)) == "D"
   cConteu := ctod("")
Else
   If ValType(&(cCampo)) == "C"
      cConteu := ""
   Else
      If ValType(&(cCampo)) == "N"
         cConteu := 0
      Endif
   Endif
Endif
      
BS6->(DBSetOrder(1))
If BS6->(DBSeek(xFilial("BS6")+M->BLD_CODINT+M->BLN_TABMAT+M->BLN_CODMAT))
   While !BS6->(EOF()) .And. xFilial("BS6")+M->BLD_CODINT+M->BLN_TABMAT+M->BLN_CODMAT == BS6->(BS6_FILIAL+BS6_CODINT+BS6_CODTAB+BS6_MACODI) .And.;
         !lRet
         If Empty(BS6->BS6_VIGATE)
            cConteu := &(cCampo)
            lRet    := .T.
         Endif
   BS6->(DBSkip())
   Enddo
Endif

Return(cConteu)
                       

Function PLSBLFCpo()

LOCAL lRet    := .T.

If Empty(M->BLF_TABMED) .Or. Empty(M->BLF_PREMED) .Or. Empty(M->BLF_PREAPR) .Or. Empty(M->BLF_PRELAB)
   Return(.T.)
Endif

BS4->(DBSetOrder(1))
lRet := BS4->(DBSeek(xFilial("BS4")+M->BLD_CODINT+M->BLF_TABMED+M->BLF_PREMED+M->BLF_PREAPR+M->BLF_PRELAB))
            
If lRet
   lRet := PLSVLDCOL({"BLF_TABMED","BLF_PREMED","BLF_PREAPR","BLF_PRELAB"})
Endif

Return(lRet)



Static Function PLS58XGET()

LOCAL nVlrCH   := 0
LOCAL nInd     := 1
LOCAL nScan    := 0
LOCAL nPosOpc  := oGet01:PlRetPos("BLE_CODOPC")
LOCAL nPosTab  := oGet01:PlRetPos("BLE_CODTAB")
LOCAL aRetorno := {}
LOCAL nI      := 1
LOCAL lExist  := .F.
LOCAL cNaoPode := Space(50)
LOCAL aComEve  := {}

nScan := aScan(oGet01:aCols,{|x| x[nPosOpc] == cCodOpc .And. x[nPosTab] == cCodTab })

If nScan <> 0              
   If oGet01:aCols[nScan,oGet01:PlRetPos("BLE_FORMUL")] == "1"
      nVlrCH := oGet01:aCols[nScan,oGet01:PlRetPos("BLE_VALCH")]
   Else                        
      If oGet01:aCols[nScan,oGet01:PlRetPos("BLE_FORMUL")] == "2"
         aRetorno := PLSParAna(oGet01:aCols[nScan,oGet01:PlRetPos("BLE_EXPRES")])
         If Empty(aRetorno[1])
            nVlrCH  := &(oGet01:aCols[nScan,oGet01:PlRetPos("BLE_EXPRES")])
         Endif
      Endif          
   Endif

   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Calcula o valor de cada parte do procedimento multiplicando pelo fator da US no BLE   ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   If Len(aColsBLI) > 0
      For nI := 1 To Len(aColsBLI)
          If cCodTab == aColsBLI[nI,GdFieldPos("BLI_CODTAB",aHeadBLI)] .And. cCodOpc == aColsBLI[nI,GdFieldPos("BLI_CODPRO",aHeadBLI)]
             If !aColsBLI[nI,Len(aHeadBLI)+1] .And. !Empty(aColsBLI[nI,GdFieldPos("BLI_CODREC",aHeadBLI)])
                BD3->(DBSetOrder(1))
                If BD3->(DBSeek(xFilial("BD3")+aColsBLI[nI,GdFieldPos("BLI_CODREC",aHeadBLI)]))
                   aadd(aComEve,{Alltrim(aColsBLI[nI,GdFieldPos("BLI_CODREC",aHeadBLI)]),;
                                 Str(BD3->BD3_ORDEM),;
                                 aColsBLI[nI,GdFieldPos("BLI_VALREF",aHeadBLI)],;
                                 0,;
                                 0,;
                                 BD3->BD3_RDMAKE,;
                                 AllTrim(BD3->BD3_UNIDAD)})
                Endif
                lExist := .T.
             Else
                cNaoPode := aColsBLI[nI,GdFieldPos("BLI_CODREC",aHeadBLI)]
             Endif
          Endif
      Next
   Endif
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Caso nao haja diferenciacao das partes do procedimento, pego o que esta na TDE        ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ             
   BA8->(DBSetOrder(4))
   BA8->(DBSeek(xFilial("BA8")+cCodOpc+M->BLD_CODINT+cCodTab))

   If !lExist
      If BD4->(DBSeek(xFilial("BD4")+M->BLD_CODINT+cCodTab+BA8->BA8_CDPADP+cCodOpc))
         While !BD4->(EOF()) .And. BD4->(BD4_FILIAL+BD4_CODTAB+BD4_CDPADP+BD4_CODPRO) == xFilial("BD4")+M->BLD_CODINT+cCodTab+BA8->BA8_CDPADP+cCodOpc
               If !(BD4->BD4_CODIGO $ cNaoPode)                         
                  BD3->(DBSetOrder(1))
                  If BD3->(DBSeek(xFilial("BD3")+BD4->BD4_CODIGO))
                     aadd(aComEve,{Alltrim(BD4->BD4_CODIGO),Str(BD3->BD3_ORDEM),BD4->BD4_VALREF,BD4->BD4_VLMED,BD4->BD4_PERACI,BD3->BD3_RDMAKE,AllTrim(BD3->BD3_UNIDAD)})
                  Endif
               Endif
         BD4->(DBSkip())
         Enddo
      Endif
   Endif
Endif

Return({nVlrCH,aComEve,BA8->BA8_CDPADP})



Static Function PLS58XFOL(nSetOpt)
           
LOCAL lRet := .T.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Preciso verificar se a linha daquele procedimento esta deletada                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nSetOpt > 1
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Verifico se so existe uma linha e se a mesma esta deletada                            ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   If oGet01:aCols[oGet01:Linha(),Len(oGet01:aHeader)+1]
      MsgInfo("Essa linha esta deletada. Informe um procedimento valido.")
      oFolder:SetOption(1)
      lRet := .F.
   Endif
Endif

Return(lRet)


Static Function PLS58XDALL(cCodTab,cCodOpc)
       
LOCAL nInd      := 1
LOCAL nPosScan  := 0
LOCAL nPos      := 0
LOCAL nPosTab02 := oGet02:PlRetPos("BLF_CODTAB")
LOCAL nPosTab03 := oGet03:PlRetPos("BLN_CODTAB")
LOCAL nPosTab04 := oGet04:PlRetPos("BLO_CODTAB")
LOCAL nPosTab05 := oGet05:PlRetPos("BLQ_CODTAB")
LOCAL nPosOpc02 := oGet02:PlRetPos("BLF_CODOPC")
LOCAL nPosOpc03 := oGet03:PlRetPos("BLN_CODOPC")
LOCAL nPosOpc04 := oGet04:PlRetPos("BLO_CODOPC")
LOCAL nPosOpc05 := oGet05:PlRetPos("BLQ_CODOPC")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se existe algum medicamento para o procedimento informado  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nPosScan := aScan(oGet02:aCols,{|x| x[nPosTab02] == cCodTab .And. x[nPosOpc02] == cCodOpc})

If Len(oGet02:aCols) > 0 .And. nPosScan <> 0
   For nInd := 1 To Len(oGet02:aCols)
       nPos := aScan(aVetDel02,{|x| x[7] == cCodTab .And. x[8] == cCodOpc })
       If !oGet02:aCols[nInd,Len(oGet02:aHeader)+1] .And.;
          cCodTab == oGet02:aCols[nInd,nPosTab02] .And.;
          cCodOpc == oGet02:aCols[nInd,nPosOpc02] .And.;
          nPos == 0
          
          oGet02:aCols[nInd,Len(oGet02:aHeader)+1] := .T.
          aadd(aVetDel02,{oGet02:aCols[nInd,oGet02:PlRetPos("BLF_TABMED")],;
                           oGet02:aCols[nInd,oGet02:PlRetPos("BLF_PREMED")],;
                           oGet02:aCols[nInd,oGet02:PlRetPos("BLF_PREAPR")],;
                           oGet02:aCols[nInd,oGet02:PlRetPos("BLF_PRELAB")],;
                           oGet02:aCols[nInd,oGet02:PlRetPos("BLF_SEQMED")],;
                           oGet02:aCols[nInd,oGet02:PlRetPos("BLF_CODTAB")],;
                           oGet02:aCols[nInd,oGet02:PlRetPos("BLF_CODOPC")]})
       Endif
   Next
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se existe algum material para o procedimento informado     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nPosScan := aScan(oGet03:aCols,{|x| x[nPosTab03] == cCodTab .And. x[nPosOpc03] == cCodOpc})

If Len(oGet03:aCols) > 0 .And. nPosScan <> 0
   For nInd := 1 To Len(oGet03:aCols)
       nPos := aScan(aVetDel03,{|x| x[4] == cCodTab .And. x[5] == cCodOpc })
       If !oGet03:aCols[nInd,Len(oGet03:aHeader)+1] .And.;
          cCodTab == oGet03:aCols[nInd,nPosTab03] .And.;
          cCodOpc == oGet03:aCols[nInd,nPosOpc03] .And.;
          nPos == 0
          
          oGet03:aCols[nInd,Len(oGet03:aHeader)+1] := .T.
          aadd(aVetDel03,{oGet03:aCols[nInd,oGet03:PlRetPos("BLN_TABMAT")],;
                           oGet03:aCols[nInd,oGet03:PlRetPos("BLN_CODMAT")],;
                           oGet03:aCols[nInd,oGet03:PlRetPos("BLN_SEQMAT")],;
                           oGet03:aCols[nInd,oGet03:PlRetPos("BLN_CODTAB")],;
                           oGet03:aCols[nInd,oGet03:PlRetPos("BLN_CODOPC")]})
       Endif
   Next
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se existe alguma Taxa para o procedimento informado        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nPosScan := aScan(oGet04:aCols,{|x| x[nPosTab04] == cCodTab .And. x[nPosOpc04] == cCodOpc})

If Len(oGet04:aCols) > 0 .And. nPosScan <> 0
   For nInd := 1 To Len(oGet04:aCols)
       nPos := aScan(aVetDel04,{|x| x[3] == cCodTab .And. x[4] == cCodOpc })
       If !oGet04:aCols[nInd,Len(oGet04:aHeader)+1] .And.;
          cCodTab == oGet04:aCols[nInd,nPosTab04] .And.;
          cCodOpc == oGet04:aCols[nInd,nPosOpc04] .And.;
          nPos == 0

          oGet04:aCols[nInd,Len(oGet04:aHeader)+1] := .T.
          aadd(aVetDel04,{oGet04:aCols[nInd,oGet04:PlRetPos("BLO_CODTAX")],;
                           oGet04:aCols[nInd,oGet04:PlRetPos("BLO_SEQTAX")],;
                           oGet04:aCols[nInd,oGet04:PlRetPos("BLO_CODTAB")],;
                           oGet04:aCols[nInd,oGet04:PlRetPos("BLO_CODOPC")]})
       Endif
   Next
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se existe alguma Diaria para o procedimento informado      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nPosScan := aScan(oGet05:aCols,{|x| x[nPosTab05] == cCodTab .And. x[nPosOpc05] == cCodOpc})

If Len(oGet05:aCols) > 0 .And. nPosScan <> 0
   For nInd := 1 To Len(oGet05:aCols)  
       nPos := aScan(aVetDel05,{|x| x[3] == cCodTab .And. x[4] == cCodOpc })
       If !oGet05:aCols[nInd,Len(oGet05:aHeader)+1] .And.;
          cCodTab == oGet05:aCols[nInd,nPosTab05] .And.;
          cCodOpc == oGet05:aCols[nInd,nPosOpc05] .And.;
          nPos == 0
                                       
          oGet05:aCols[nInd,Len(oGet05:aHeader)+1] := .T.
          aadd(aVetDel05,{oGet05:aCols[nInd,oGet05:PlRetPos("BLQ_CODDIA")],;
                           oGet05:aCols[nInd,oGet05:PlRetPos("BLQ_SEQDIA")],;
                           oGet05:aCols[nInd,oGet05:PlRetPos("BLQ_CODTAB")],;
                           oGet05:aCols[nInd,oGet05:PlRetPos("BLQ_CODOPC")]})
       Endif
   Next
Endif

Return(.T.)


Static Function PLS58XUALL(cCodTab,cCodOpc)
       
LOCAL nInd      := 1
LOCAL nPosScan  := 0
LOCAL nPosTab02 := oGet02:PlRetPos("BLF_CODTAB")
LOCAL nPosTab03 := oGet03:PlRetPos("BLN_CODTAB")
LOCAL nPosTab04 := oGet04:PlRetPos("BLO_CODTAB")
LOCAL nPosTab05 := oGet05:PlRetPos("BLQ_CODTAB")
LOCAL nPosOpc02 := oGet02:PlRetPos("BLF_CODOPC")
LOCAL nPosOpc03 := oGet03:PlRetPos("BLN_CODOPC")
LOCAL nPosOpc04 := oGet04:PlRetPos("BLO_CODOPC")
LOCAL nPosOpc05 := oGet05:PlRetPos("BLQ_CODOPC")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se existe algum medicamento para o procedimento informado  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nPosScan := aScan(aVetDel02,{|x| x[6] == cCodTab .And. x[7] == cCodOpc })

If Len(aVetDel02) > 0 .And. nPosScan <> 0
   nInd := 1
   While nInd <= Len(aVetDel02)
       If cCodTab == aVetDel02[nInd,6] .And.;
          cCodOpc == aVetDel02[nInd,7]
          
          oGet02:aCols[nInd,Len(oGet02:aHeader)+1] := .F.
          
          nTamCols  := Len(aVetDel02)
          aDel(aVetDel02,nInd)
          aSize(aVetDel02,nTamCols-1)
       Endif
   nInd ++
   Enddo
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se existe algum material para o procedimento informado     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nPosScan := aScan(aVetDel03,{|x| x[4] == cCodTab .And. x[5] == cCodOpc })

If Len(aVetDel03) > 0 .And. nPosScan <> 0
   nInd := 1
   While nInd <= Len(aVetDel03)
       If cCodTab == aVetDel03[nInd,4] .And.;
          cCodOpc == aVetDel03[nInd,5]

          oGet03:aCols[nInd,Len(oGet03:aHeader)+1] := .F.
          
          nTamCols  := Len(aVetDel03)
          aDel(aVetDel03,nInd)
          aSize(aVetDel03,nTamCols-1)
       Endif
   nInd ++
   Enddo
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se existe alguma Taxa para o procedimento informado        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nPosScan := aScan(aVetDel04,{|x| x[3] == cCodTab .And. x[4] == cCodOpc })

If Len(aVetDel04) > 0 .And. nPosScan <> 0
   nInd := 1
   While nInd <= Len(aVetDel04)
       If cCodTab == aVetDel04[nInd,3] .And.;
          cCodOpc == aVetDel04[nInd,4]
                
          oGet04:aCols[nInd,Len(oGet04:aHeader)+1] := .F.
          
          nTamCols  := Len(aVetDel04)
          aDel(aVetDel04,nInd)
          aSize(aVetDel04,nTamCols-1)
       Endif
   nInd ++
   Enddo
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se existe alguma Taxa para o procedimento informado        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nPosScan := aScan(aVetDel05,{|x| x[3] == cCodTab .And. x[4] == cCodOpc })

If Len(aVetDel05) > 0 .And. nPosScan <> 0
   nInd := 1
   While nInd <= Len(aVetDel05)
       If cCodTab == aVetDel05[nInd,3] .And.;
          cCodOpc == aVetDel05[nInd,4]
                
          oGet05:aCols[nInd,Len(oGet05:aHeader)+1] := .F.
          
          nTamCols  := Len(aVetDel05)
          aDel(aVetDel05,nInd)
          aSize(aVetDel05,nTamCols-1)
       Endif
   nInd ++
   Enddo
Endif

Return(.T.)


Static Function PLS58XVLD()
           
LOCAL lRet := .T.      
      
BLD->(DBSetOrder(1))
If BLD->(DBSeek(xFilial("BLD")+M->BLD_CODINT+M->BLD_CODPRO+M->BLD_CODPAC))
   Help("",1,"JAGRAVADO")
   lRet := .F.
Endif


Return(lRet)
