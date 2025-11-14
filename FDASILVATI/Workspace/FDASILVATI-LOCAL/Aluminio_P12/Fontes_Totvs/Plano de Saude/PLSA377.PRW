
#Include "PLSMGER.CH"
#Include "PROTHEUS.CH"
#Include "COLORS.CH"
/*/
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбдддддддддбдддддддбддддддддддддддддддддддбддддддбдддддддддддд©╠╠
╠╠ЁPrograma  Ё PLSA377 Ё Autor Ё Michele Tatagiba     Ё Data Ё 26.12.2002 Ё╠╠
╠╠цддддддддддедддддддддадддддддаддддддддддддддддддддддаддддддадддддддддддд╢╠╠
╠╠ЁDescri┤└o Ё Cadastro Pacotes x RDA                                     Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁUso       Ё Advanced Protheus 5.07                                     Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁParametrosЁ Nenhum                                                     Ё╠╠
╠╠цддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё            ATUALIZACOES SOFRIDAS DESDE A CONSTRU─AO INICIAL           Ё╠╠
╠╠цддддддддддддбддддддддбддддддбдддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁProgramador Ё Data   Ё BOPS Ё  Motivo da Altera┤└o                     Ё╠╠
╠╠цддддддддддддеддддддддеддддддедддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠юддддддддддддаддддддддаддддддадддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function PLSA377
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Declaracao de variaveis...                                          Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
PRIVATE aRotina     := MenuDef()
PRIVATE cCadastro 	:= "Pacotes x RDA"
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Chama funcao de Browse...                                           Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
BAU->(DbSetOrder(1))
BAU->(dbGoTop())
BAU->(mBrowse(06,01,22,75,"BAU"))
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fim da Rotina Principal...                                          Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Return Nil
/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFuncao    Ё PL377MOV Ё Autor Ё Michele Tatagiba      Ё Data Ё 26.12.02 Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescricao Ё Modulo de Manutencao das Localidades                       Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁSintaxe   Ё PL377MOV(cAlias,nReg,nOpc)                                 Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function PL377MOV(cAlias,nReg,nOpc)
Local I__f := 0
Local nI
Local nInd
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Uso na enchoice...                                                  Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
LOCAL nOpca := 0
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Dados da Enchoice...                                                Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
PRIVATE aTELA[0][0]
PRIVATE aGETS[0]
PRIVATE oEncBAU
PRIVATE oDlg
PRIVATE oFolder
PRIVATE oFldOpe
PRIVATE oFldLoc
PRIVATE oFldEsp
PRIVATE aCols  := {}
PRIVATE aHeader := {}     

//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё GetDados do Operadora x RDA                                         Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
PRIVATE aCabBAW := {}
PRIVATE aDadBAW := {}
PRIVATE aTrbBAW := {}
PRIVATE oBrwBAW
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё GetDados do Pacote x Operadora x RDA                                Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
PRIVATE aCabBQJ := {}
PRIVATE aDadBQJ := {}
PRIVATE aTrbBQJ := {}
PRIVATE oBrwBQJ
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё GetDados do Tb.Dinamica Evento x Operadora x RDA                    Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
PRIVATE aCabBQM := {}
PRIVATE aDadBQM := {}
PRIVATE aTrbBQM := {}
PRIVATE oBrwBQM
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Complemento Td.Dinamica x Operadora                                 Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
PRIVATE aChavBQN
PRIVATE lBakINCLUI
PRIVATE nPosTabBQN
PRIVATE nPosOpcBQN
PRIVATE bScanBQN
PRIVATE bFiltBQN
PRIVATE aHeadBQN   := {}
PRIVATE aColsBQN   := {}
PRIVATE aVetBQN    := {}
PRIVATE aVetCofBQN := {} // Utilizado na funcao PLSPROCTDE
PRIVATE lCarTDE    := .f.
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё GetDados do Medicamento x Operadora x RDA                           Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
PRIVATE aCabBQO := {}
PRIVATE aDadBQO := {}
PRIVATE aTrbBQO := {}
PRIVATE oBrwBQO
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё GetDados do Local de Atendimento x RDA                              Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
PRIVATE aCabBB8 := {}
PRIVATE aDadBB8 := {}
PRIVATE aTrbBB8 := {}
PRIVATE oBrwBB8
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё GetDados do Pacote x Local de Atendimento x RDA                     Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
PRIVATE aCabBQK := {}
PRIVATE aDadBQK := {}
PRIVATE aTrbBQK := {}
PRIVATE oBrwBQK
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё GetDados da Especialidade x RDA                                     Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
PRIVATE aCabBAX := {}
PRIVATE aDadBAX := {}
PRIVATE aTrbBAX := {}
PRIVATE oBrwBAX
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё GetDados do Pacote x Especialidade x RDA                            Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
PRIVATE aCabBLK := {}
PRIVATE aDadBLK := {}
PRIVATE aTrbBLK := {}
PRIVATE oBrwBLK
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Genericos...                                                        Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
PRIVATE nOpcx      := nOpc
PRIVATE cCodInt    := ""
PRIVATE cCodLoc    := "001"
PRIVATE cCodSub    := ""
PRIVATE cCodEsp    := ""
PRIVATE cCodProBQJ := ""
PRIVATE cCodPacBQJ := ""
PRIVATE cCodTabBQM := ""
PRIVATE cCodOpcBQM := ""
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Monta Dialogo...                                                    Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If nOpc <> K_Visualizar
   nOpc  := nOpc + 1
   nOpcx := nOpc
Endif

If nOpc <> K_Incluir
   cCadastro := "Pacote x RDA - "+BAU->BAU_NOME
Else
   cCadastro := "Pacote x RDA"
Endif

DEFINE MSDIALOG oDlg TITLE cCadastro FROM 008.2,010.3 TO 034.4,100.3 OF GetWndDefault()

//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Define Folder...                                                    Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
@ 017,003 FOLDER oFolder SIZE 348,176 OF oDlg PIXEL	PROMPTS	"Rede de Atendimento","Pacote para Operadora","Pacote para Local de Atendimento","Pacote para Especialidade"
@ 072,003 FOLDER oFldOpe SIZE 340,086 OF oFolder:aDialogs[2] PIXEL	PROMPTS	"Pacote","Tb.Dinamica Evento","Medicamentos","Materiais","Taxas","Diarias"
@ 072,003 FOLDER oFldLoc SIZE 340,086 OF oFolder:aDialogs[3] PIXEL	PROMPTS	"Pacote","Tb.Dinamica Evento","Medicamentos","Materiais","Taxas","Diarias"
@ 072,003 FOLDER oFldEsp SIZE 340,086 OF oFolder:aDialogs[4] PIXEL	PROMPTS	"Pacote","Tb.Dinamica Evento","Medicamentos","Materiais","Taxas","Diarias"

oFldOpe:bChange := {|nFolder| Eval(oBrwBQJ:bChange),If(nFolder==2,PLSBQJVLD(),.T.)}
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Operadora x RDA                                                     Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Store Header "BAW" TO aCabBAW For .T.
BAW->(DbSetOrder(1))
If ! BAW->(DbSeek(xFilial("BAW")+BAU->BAU_CODIGO))
   Store COLS Blank "BAW" TO aDadBAW FROM aCabBAW
Else
   Store COLS "BAW" TO aDadBAW FROM aCabBAW VETTRAB aTrbBAW While xFilial("BAW")+BAU->BAU_CODIGO == BAW->BAW_FILIAL+BAW->BAW_CODIGO
Endif

oBrwBAW            := TPLSBrw():New(005,005,340,065,nil,oFolder:aDialogs[2],nil,  ,nil,nil   ,nil, .T.   ,nil  ,.T.   ,nil   ,aCabBAW,aDadBAW,.F.,"BAW",K_Visualizar,"Operadora x RDA")
oBrwBAW:bLostFocus := {||cCodInt := oBrwBAW:aCols[oBrwBAW:Linha(),oBrwBAW:FieldPos("BAW_CODINT",aCabBAW)]}
oBrwBAW:bChange    := {|| Eval(oBrwBAW:bLostFocus), ATUBAW()}
oBrwBAW:lAddLine   := .F.
cCodInt            := oBrwBAW:aCols[1,oBrwBAW:FieldPos("BAW_CODINT",aCabBAW)]

If Empty(cCodInt)
   cCodInt := ""
Endif
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Operadora x Pacote                                                  Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Store Header "BQJ" TO aCabBQJ For .T.
If nOpcx == K_Incluir
   Store COLS Blank "BQJ" TO aDadBQJ FROM aCabBQJ
Else
   BQJ->(DbSetOrder(1))
   If ! BQJ->(DbSeek(xFilial("BQJ")+BAU->BAU_CODIGO))
       Store COLS Blank "BQJ" TO aDadBQJ FROM aCabBQJ
   Else
       Store COLS "BQJ" TO aDadBQJ FROM aCabBQJ VETTRAB aTrbBQJ While xFilial("BQJ")+BAU->BAU_CODIGO == BQJ->BQJ_FILIAL+BQJ->BQJ_CODRDA
   Endif                                  
Endif

bFilter            := {|nLine,aCols,aHeader|aCols[nLine,GdFieldPos("BQJ_CODINT",aHeader)]==cCodInt }
//oBrwBQJ            := TPLSBrw():New(005,005,334,070,nil  ,oFldOpe:aDialogs[1], nil , nil ,nil    ,nil   ,nil, .T.   , nil  ,.T.   ,nil   ,aCabBQJ,aDadBQJ,.F.,"BQJ",nOpcx,"Pacote por Operadora",nil,nil,nil,aTrbBQJ,'PLSBQJVLD',,bFilter)
oBrwBQJ            := TPLSBrw():New(005,005,334,070,nil  ,oFldOpe:aDialogs[1], nil , nil ,nil    ,nil   ,nil, .T.   , nil  ,.T.   ,nil   ,aCabBQJ,aDadBQJ,.F.,"BQJ",nOpcx,"Pacote por Operadora",nil,nil,nil,aTrbBQJ,,,bFilter)
oBrwBQJ:bLostFocus := {||cCodProBQJ := oBrwBQJ:aCols[oBrwBQJ:Linha(),oBrwBQJ:PlRetPos("BQJ_CODPRO",aCabBQJ)],cCodPacBQJ := oBrwBQJ:aCols[oBrwBQJ:Linha(),oBrwBQJ:PlRetPos("BQJ_CODPAC",aCabBQJ)]}
oBrwBQJ:bChange    := {||Eval(oBrwBQJ:bLostFocus)}
oBrwBQJ:oPai       := oBrwBAW
oBrwBQJ:aOrigem    := {"BAW_CODINT"}
oBrwBQJ:aRelac     := {"BQJ_CODINT"}
cCodProBQJ         := oBrwBQJ:aCols[1,oBrwBQJ:FieldPos("BQJ_CODPRO",aCabBQJ)]
cCodPacBQJ         := oBrwBQJ:aCols[1,oBrwBQJ:FieldPos("BQJ_CODPAC",aCabBQJ)]
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Tb.Dinamica de Evento x Operadora                                   Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Store Header "BQM" TO aCabBQM For .T.
If nOpcx == K_Incluir
   Store COLS Blank "BQM" TO aDadBQM FROM aCabBQM
Else
   BQM->(DbSetOrder(1))
   If ! BQM->(DbSeek(xFilial("BQM")+BAU->BAU_CODIGO))
       Store COLS Blank "BQM" TO aDadBQM FROM aCabBQM
   Else
       Store COLS "BQM" TO aDadBQM FROM aCabBQM VETTRAB aTrbBQM While xFilial("BQM")+BAU->BAU_CODIGO == BQM->BQM_FILIAL+BQM->BQM_CODRDA
   Endif                                  
Endif

bFilter            := {|nLine,aCols,aHeader|aCols[nLine,GdFieldPos("BQM_CODINT",aHeader)]==cCodInt .And. aCols[nLine,GdFieldPos("BQM_CODPRO",aHeader)]==cCodProBQJ .And. aCols[nLine,GdFieldPos("BQM_CODPAC",aHeader)]==cCodPacBQJ }
oBrwBQM            := TPLSBrw():New(005,005,265,070,nil  ,oFldOpe:aDialogs[2], nil , nil ,nil    ,nil   ,nil, .T.   , nil  ,.T.   ,nil   ,aCabBQM,aDadBQM,.F.,"BQM",nOpcx,"Tb.Dinamica por Operadora",nil,nil,nil,aTrbBQM,,,bFilter)
oBrwBQM:bLostFocus := {||cCodTabBQM := oBrwBQM:aCols[oBrwBQM:Linha(),oBrwBQM:PlRetPos("BQM_CODTAB",aCabBQM)],cCodOpcBQM := oBrwBQM:aCols[oBrwBQM:Linha(),oBrwBQM:PlRetPos("BQM_CODOPC",aCabBQM)]}
oBrwBQM:bChange    := {||Eval(oBrwBQM:bLostFocus)}
oBrwBQM:oPai       := oBrwBQJ
oBrwBQM:aOrigem    := {"BQJ_CODINT","BQJ_CODPRO","BQJ_CODPAC"}
oBrwBQM:aRelac     := {"BQM_CODINT","BQM_CODOPC","BQM_CODPAC"}
cCodTabBQM         := oBrwBQM:aCols[1,oBrwBQM:FieldPos("BQM_CODTAB",aCabBQM)]
cCodOpcBQM         := oBrwBQM:aCols[1,oBrwBQM:FieldPos("BQM_CODOPC",aCabBQM)]
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Tb.Dinamica Evento x Complemento x Operadora                        Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
bScanBQN := {|x| x[GdFieldPos("BQN_CODTAB",aHeadBQN)]==cCodTabBQM .and. x[GdFieldPos("BQN_CODOPC",aHeadBQN)]==cCodOpcBQM }
bFiltBQN := {|nLine,aCols,aHeader|aCols[nLine,GdFieldPos("BQN_CODTAB",aHeader)]==cCodTabBQM .and. aCols[nLine,GdFieldPos("BQN_CODOPC",aHeadBQN)]==cCodOpcBQM }
@ 055,280 BUTTON "Complemento"  SIZE 50,13 ACTION (!(oBrwBQM:IsDeleted(oBrwBQM:Linha())) .AND. PlsProcTDE(aHeadBQN,aColsBQN,aVetBQN,nOpc,bScanBQN,bFiltBQN,"BQN",aVetCofBQN,,cCodOpcBQM,cCodTabBQM)) Pixel OF oFldOpe:aDialogs[2]

lBakInclui := INCLUI
Store Header "BQN" to aHeadBQN For .T.
nPosTabBQN := GdFieldPos("BQN_CODTAB",aHeadBQN)
nPosOpcBQN := GdFieldPos("BQN_CODOPC",aHeadBQN)
cCodTabBQM := oBrwBQM:aCols[1,nPosTabBQN]
cCodOpcBQM := oBrwBQM:aCols[1,nPosOpcBQN]
If nOpc == K_Incluir
   n      := 1
   INCLUI := .T.
   Store COLS Blank "BQN" TO aColsBQN FROM aHeadBQN
Else
   DbSelectArea("BQN")
   DbSetOrder(1)
   If DbSeek(xFilial("BQN")+BAU->BAU_CODIGO)
      INCLUI := .F.
      Store COLS "BQN" TO aColsBQN FROM aHeadBQN VETTRAB aVetBQN While xFilial("BQN")+BAU->BAU_CODIGO == BQN->BQN_FILIAL+BQN->BQN_CODRDA
   Else
      n      := 1
      INCLUI := .T.
      Store COLS Blank "BQN" TO aColsBQN FROM aHeadBQN
   EndIf
EndIf	  
INCLUI  := lBakInclui

//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Medicamentos x Operadora                                            Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Store Header "BQO" TO aCabBQO For .T.
If nOpcx == K_Incluir
   Store COLS Blank "BQO" TO aDadBQO FROM aCabBQO
Else
   BQO->(DbSetOrder(1))
   If ! BQO->(DbSeek(xFilial("BQO")+BAU->BAU_CODIGO))
       Store COLS Blank "BQO" TO aDadBQO FROM aCabBQO
   Else
       Store COLS "BQO" TO aDadBQO FROM aCabBQO VETTRAB aTrbBQO While xFilial("BQO")+BAU->BAU_CODIGO == BQO->BQO_FILIAL+BQO->BQO_CODRDA
   Endif                                  
Endif

bFilter            := {|nLine,aCols,aHeader|aCols[nLine,GdFieldPos("BQO_CODINT",aHeader)]==cCodInt .And. aCols[nLine,GdFieldPos("BQO_CODPRO",aHeader)]==cCodProBQJ .And. aCols[nLine,GdFieldPos("BQO_CODPAC",aHeader)]==cCodPacBQJ .And. aCols[nLine,GdFieldPos("BQO_CODOPC",aHeader)]==cCodOpcBQM .And. aCols[nLine,GdFieldPos("BQO_CODTAB",aHeader)]==cCodTabBQM }
oBrwBQO            := TPLSBrw():New(005,005,334,070,nil  ,oFldOpe:aDialogs[3], nil , nil ,nil    ,nil   ,nil, .T.   , nil  ,.T.   ,nil   ,aCabBQO,aDadBQO,.F.,"BQO",nOpcx,"Medicamentos por Operadora",nil,nil,nil,aTrbBQO,,,bFilter)
oBrwBQO:oPai       := oBrwBQM
oBrwBQO:aOrigem    := {"BQM_CODINT","BQM_CODPRO","BQM_CODPAC","BQM_CODOPC","BQM_CODTAB"}
oBrwBQO:aRelac     := {"BQO_CODINT","BQO_CODPRO","BQO_CODPAC","BQO_CODOPC","BQO_CODTAB"}
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Local de Atendimento x RDA                                          Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Store Header "BB8" TO aCabBB8 For .T.
BB8->(DbSetOrder(1))
If ! BB8->(DbSeek(xFilial("BB8")+BAU->BAU_CODIGO))
   Store COLS Blank "BB8" TO aDadBB8 FROM aCabBB8
Else
   Store COLS "BB8" TO aDadBB8 FROM aCabBB8 VETTRAB aTrbBB8 While xFilial("BB8")+BAU->BAU_CODIGO == BB8->(BB8_FILIAL+BB8_CODIGO)
Endif

bFilter            := {|nLine,aCols,aHeader|aCols[nLine,GdFieldPos("BB8_CODINT",aHeader)]==cCodInt }
oBrwBB8            := TPLSBrw():New(005,005,340,065,nil  ,oFolder:aDialogs[3],nil    ,  ,nil    ,nil   ,nil, .T.   ,nil  ,.T.   ,nil   ,aCabBB8,aDadBB8,.F.,"BB8",K_Visualizar,"Local de Atendimento x Operadora x RDA",nil,nil,nil,aTrbBB8,,,bFilter)
oBrwBB8:bLostFocus := {||cCodLoc := oBrwBB8:aCols[oBrwBB8:Linha(),oBrwBB8:PlRetPos("BB8_CODLOC",aCabBB8)]}
oBrwBB8:bChange    := {||Eval(oBrwBB8:bLostFocus)}
oBrwBB8:oPai       := oBrwBAW
oBrwBB8:aOrigem    := {"BAW_CODINT"}
oBrwBB8:aRelac     := {"BB8_CODINT"}
oBrwBB8:lAddLine   := .F.
cCodLoc            := oBrwBB8:aCols[1,oBrwBB8:FieldPos("BB8_CODLOC",aCabBB8)]

If Empty(cCodLoc)
   cCodLoc := ""
Endif
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Local de Atendimento x Pacote                                       Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Store Header "BQK" TO aCabBQK For .T.
If nOpcx == K_Incluir
   Store COLS Blank "BQK" TO aDadBQK FROM aCabBQK
Else
   BQK->(DbSetOrder(1))
   If ! BQK->(DbSeek(xFilial("BQK")+BAU->BAU_CODIGO))
       Store COLS Blank "BQK" TO aDadBQK FROM aCabBQK
   Else
       Store COLS "BQK" TO aDadBQK FROM aCabBQK VETTRAB aTrbBQK While xFilial("BQK")+BQK->BQK_CODRDA == BAU->(BAU_FILIAL+BAU_CODIGO)
   Endif
Endif

bFilter           := {|nLine,aCols,aHeader|aCols[nLine,GdFieldPos("BQK_CODINT",aHeader)]==cCodInt .And. aCols[nLine,GdFieldPos("BQK_CODLOC",aHeader)]==cCodLoc}
oBrwBQK           := TPLSBrw():New(005,005,334,070,nil  ,oFldLoc:aDialogs[1], nil , nil ,nil    ,nil   ,nil, .T.   , nil  ,.T.   ,nil   ,aCabBQK,aDadBQK,.F.,"BQK",nOpcx,"Pacote por Local de Atendimento",nil,nil,nil,aTrbBQK,,,bFilter)
oBrwBQK:oPai      := oBrwBB8
oBrwBQK:aOrigem   := {"BB8_CODINT","BB8_CODLOC"}
oBrwBQK:aRelac    := {"BQK_CODINT","BQK_CODLOC"}
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Especialidade x Pacote                                              Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Store Header "BAX" TO aCabBAX For .T.
BAX->(DbSetOrder(1))
If ! BAX->(DbSeek(xFilial("BAX")+BAU->BAU_CODIGO))
   Store COLS Blank "BAX" TO aDadBAX FROM aCabBAX
Else
   Store COLS "BAX" TO aDadBAX FROM aCabBAX VETTRAB aTrbBAX While xFilial("BAX")+BAU->BAU_CODIGO == BAX->(BAX_FILIAL+BAX_CODIGO)
Endif

bFilter            := {|nLine,aCols,aHeader|aCols[nLine,GdFieldPos("BAX_CODINT",aHeader)]==cCodInt .and. aCols[nLine,GdFieldPos("BAX_CODLOC",aHeader)]==cCodLoc}
oBrwBAX            := TPLSBrw():New(005,005,340,065,nil  ,oFolder:aDialogs[4],nil    ,  ,nil    ,nil   ,nil, .T.   ,nil  ,.T.   ,nil   ,aCabBAX,aDadBAX,.F.,"BAX",1,"Especialidade x Local de Atendimento",nil,nil,nil,aTrbBAX,,,bFilter)
oBrwBAX:bLostFocus := {||cCodEsp := oBrwBAX:aCols[oBrwBAX:Linha(),oBrwBAX:PlRetPos("BAX_CODESP",aCabBAX)], cCodSub := oBrwBAX:aCols[oBrwBAX:Linha(),oBrwBAX:PlRetPos("BAX_CODSUB",aCabBAX)]}
oBrwBAX:bChange    := {||Eval(oBrwBAX:bLostFocus)}
oBrwBAX:oPai       := oBrwBB8
oBrwBAX:aOrigem    := {"BB8_CODINT","BB8_CODLOC"}
oBrwBAX:aRelac     := {"BAX_CODINT","BAX_CODLOC"}

cCodEsp := oBrwBAX:aCols[1,oBrwBAX:FieldPos("BAX_CODESP",aCabBAX)]
cCodSub := oBrwBAX:aCols[1,oBrwBAX:FieldPos("BAX_CODSUB",aCabBAX)]

If Empty(cCodEsp)
   cCodEsp := ""
Endif

If Empty(cCodSub)
   cCodSub := ""
Endif
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Especialidade x Pacote                                              Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Store Header "BLK" TO aCabBLK For .T.
If nOpcx == K_Incluir
   Store COLS Blank "BLK" TO aDadBLK FROM aCabBLK
Else
   BLK->(DbSetOrder(1))
   If ! BLK->(DbSeek(xFilial("BLK")+BAU->BAU_CODIGO))
       Store COLS Blank "BLK" TO aDadBLK FROM aCabBLK
   Else
       Store COLS "BLK" TO aDadBLK FROM aCabBLK VETTRAB aTrbBLK While xFilial("BLK")+BLK->BLK_CODRDA == BAU->(BAU_FILIAL+BAU_CODIGO)
   Endif
Endif

bFilter           := {|nLine,aCols,aHeader|aCols[nLine,GdFieldPos("BLK_CODINT",aHeader)]==cCodInt .And. aCols[nLine,GdFieldPos("BLK_CODLOC",aHeader)]==cCodLoc .And. aCols[nLine,GdFieldPos("BLK_CODESP",aHeader)]==cCodEsp .And. aCols[nLine,GdFieldPos("BLK_CODSUB",aHeader)]==cCodSub}
oBrwBLK           := TPLSBrw():New(005,005,334,070,nil  ,oFldEsp:aDialogs[1], nil , nil ,nil    ,nil   ,nil, .T.   , nil  ,.T.   ,nil   ,aCabBLK,aDadBLK,.F.,"BLK",nOpcx,"Pacote por Especialidades",nil,nil,nil,aTrbBLK,,,bFilter)
oBrwBLK:oPai      := oBrwBAX
oBrwBLK:aOrigem   := {"BAX_CODINT","BAX_CODLOC","BAX_CODESP","BAX_CODSUB"}
oBrwBLK:aRelac    := {"BLK_CODINT","BLK_CODLOC","BLK_CODESP","BAX_CODSUB"}
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё ENCHOICE (BD1)                                                      Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Copy "BAU" TO Memory
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё MSMGET -> CONTRATO                                                  Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cAlias:="BAU";oEncBAU := MSMGet():New(cAlias,nReg,K_Visualizar,,,,,{005,005,156,339},,,,,,oFolder:aDialogs[1],,,.F.)
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Ativa Dialog                                                        Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
ACTIVATE MSDIALOG oDlg ON INIT(A010Init(oDlg,{|| nOpca := 1,if(Obrigatorio(oEncBAU:aGets,oEncBAU:aTela), Eval({|| oDlg:End()}) ,(nOpca:=3,.F.))},{|| nOpca := 3,oDlg:End()}))
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Inicio da Rotina de Gravacao dos Dados...                           Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If nOpca == K_OK
   If nOpcx <> K_Visualizar
      Begin Transaction
      aChave := {}
      aadd(aChave,{"BQJ_CODRDA",BAU->BAU_CODIGO})
      oBrwBQJ:Grava(aChave)

      aChave := {}
      aadd(aChave,{"BQK_CODRDA",BAU->BAU_CODIGO})
      oBrwBQK:Grava(aChave)

      aChave := {}
      aadd(aChave,{"BQM_CODRDA",BAU->BAU_CODIGO})
      oBrwBQM:Grava(aChave)      
      
      aChavBQN := {{"BQN_CODRDA",BAU->BAU_CODIGO}}
      If Len(aColsBQN) > 0
         //Caso a linha de procedimento seja excluida, excluir tambem os itens de valorizacao referentes 
         For nInd := 1 To Len(oBrwBQM:aCols)
             If oBrwBQM:aCols[nInd,Len(oBrwBQM:aHeader)+1]
                // Excluir a linha de valorizacao
                nTamCols := Len(aColsBQN)
                nI       := 1
                For nI := 1 To Len(aColsBQN)
                    If oBrwBQM:aCols[nInd,oBrwBQM:PlRetPos("BQM_CODTAB")] == aColsBQN[nI,GdFieldPos("BQN_CODTAB",aHeadBQN)] .And.;
                       oBrwBQM:aCols[nInd,oBrwBQM:PlRetPos("BQM_CODOPC")] == aColsBQN[nI,GdFieldPos("BQN_CODOPC",aHeadBQN)] .And.;
                       oBrwBQM:aCols[nInd,oBrwBQM:PlRetPos("BQM_CODINT")] == aColsBQN[nI,GdFieldPos("BQN_CODINT",aHeadBQN)] .And.;
                       oBrwBQM:aCols[nInd,oBrwBQM:PlRetPos("BQM_CODPRO")] == aColsBQN[nI,GdFieldPos("BQN_CODPRO",aHeadBQN)] .And.;
                       oBrwBQM:aCols[nInd,oBrwBQM:PlRetPos("BQM_CODPAC")] == aColsBQN[nI,GdFieldPos("BQN_CODPAC",aHeadBQN)]
                       aColsBQN[nI,Len(aHeadBQN)+1] := .T.
                    Else
                       nI++
                    Endif
                Next
             Endif
         Next
         PLUPTCOLS("BQN",aColsBQN,aHeadBQN,aVetBQN,nOpc,aChavBQN)
      EndIf
      
      aChave := {}
      aadd(aChave,{"BLK_CODRDA",BAU->BAU_CODIGO})
      oBrwBLK:Grava(aChave)
      End Transaction      
   Endif    
Endif
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fim da Rotina Principal de Movimentacao                             Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Return
/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддддбдддддддбдддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFuncao    Ё A010Init   Ё Autor Ё Michele Tatagiba    Ё Data Ё 23.02.01 Ё╠╠
╠╠цддддддддддеддддддддддддадддддддадддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescricao Ё Barra de Ferramentas                                       Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Static Function A010Init(oDlg,bOk,bCancel,lMessageDel)
LOCAL aButtons    := {}
Return(EnchoiceBar(oDlg,bOk,bCancel,.F.,aButtons))

/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддддбдддддддбдддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFuncao    Ё A010Init   Ё Autor Ё Michele Tatagiba    Ё Data Ё 23.02.01 Ё╠╠
╠╠цддддддддддеддддддддддддадддддддадддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescricao Ё Barra de Ferramentas                                       Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Static Function ATUBAW()

oBrwBB8:ForceRefresh(oBrwBAW)
oBrwBQJ:ForceRefresh(oBrwBAW)

Return(.T.)


/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддддбдддддддбдддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFuncao    Ё PLSBQJVLD  Ё Autor Ё Michele Tatagiba    Ё Data Ё 06.01.02 Ё╠╠
╠╠цддддддддддеддддддддддддадддддддадддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescricao Ё Barra de Ferramentas                                       Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function PLSBQJVLD
                         
LOCAL lRet       := .T.
LOCAL nPosScan   := 0
LOCAL nPosBQMInt := oBrwBQM:PLRETPOS("BQM_CODINT")
LOCAL nPosBQMPro := oBrwBQM:PLRETPOS("BQM_CODPRO")
LOCAL nPosBQMPac := oBrwBQM:PLRETPOS("BQM_CODPAC")
LOCAL nPosBQMTab := oBrwBQM:PLRETPOS("BQM_CODTAB")
LOCAL nPosBQMOpc := oBrwBQM:PLRETPOS("BQM_CODOPC")
LOCAL aColsBQM   := aClone(oBrwBQM:aCols)
LOCAL nTamCols   := 0
LOCAL nInd       := 0

For nInd := 1 To Len(oBrwBQJ:aCols)
    If Empty(oBrwBQJ:aCols[nInd,oBrwBQJ:PLRETPOS("BQJ_CODPRO")]) .And. !oBrwBQJ:aCols[nInd,Len(oBrwBQJ:aHeader)+1]
       aadd(aColsBQM,{})
       nTamCols := Len(aColsBQM)
       aColsBQM[nTamCols] := oBrwBQJ:aCols[nInd]
    Endif
Next
           
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Clono os procedimentos que foram cadastrados originalmente para o   Ё
//Ё pacote. Trago todos para esse nivel.                                Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды   
BLE->(DBSetOrder(1))
If BLE->(DBSeek(xFilial("BLE")+cCodInt+cCodProBQJ+cCodPacBQJ))   
   While !BLE->(EOF()) .And. xFilial("BLE")+cCodInt+cCodProBQJ+cCodPacBQJ == BLE->(BLE_FILIAL+BLE_CODINT+BLE_CODPRO+BLE_CODPAC)

       //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
       //Ё Verifico se o procedimento ja esta cadastrado                       Ё
       //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды   
        nPosScan := aScan(aColsBQM,{|x| x[nPosBQMInt] == cCodInt .And.;
                                         x[nPosBQMPro] == cCodProBQJ .And.;
                                         x[nPosBQMPac] == cCodPacBQJ .And.;
                                         x[nPosBQMTab] == BLE->BLE_CODTAB .And.;
                                         x[nPosBQMOpc] == BLE->BLE_CODOPC})
        If nPosScan == 0
           aadd(aColsBQM,{})
           nTamCols := Len(aColsBQM)
           nInd     := 1
               
           For nInd := 1 To Len(oBrwBQM:aHeader)+1
               aadd(aColsBQM[nTamCols],nInd)
               If nInd <= Len(oBrwBQM:aHeader)
                  aColsBQM[nTamCols,nInd]    := CriaVar(oBrwBQM:aHeader[nInd,2])
                  If Subs(oBrwBQM:aHeader[nInd,2],5,6) == "CODINT"
                     aColsBQM[nTamCols,nInd] := cCodInt
                  Endif
                  If Subs(oBrwBQM:aHeader[nInd,2],5,6) == "CODPRO"
                     aColsBQM[nTamCols,nInd] := BLE->BLE_CODPRO
                  Endif
                  If Subs(oBrwBQM:aHeader[nInd,2],5,6) == "CODPAC"
                     aColsBQM[nTamCols,nInd] := BLE->BLE_CODPAC
                  Endif
                  If Subs(oBrwBQM:aHeader[nInd,2],5,6) == "CODTAB"
                     aColsBQM[nTamCols,nInd] := BLE->BLE_CODTAB
                  Endif
                  If Subs(oBrwBQM:aHeader[nInd,2],5,6) == "CODOPC"
                     aColsBQM[nTamCols,nInd] := BLE->BLE_CODOPC
                  Endif
                  If Subs(oBrwBQM:aHeader[nInd,2],5,6) == "VALCH "
                     aColsBQM[nTamCols,nInd] := BLE->BLE_VALCH
                  Endif
                  If Subs(oBrwBQM:aHeader[nInd,2],5,6) == "FORMUL"
                     aColsBQM[nTamCols,nInd] := BLE->BLE_FORMUL
                  Endif
                  If Subs(oBrwBQM:aHeader[nInd,2],5,6) == "EXPRES"
                     aColsBQM[nTamCols,nInd] := BLE->BLE_EXPRES
                  Endif
                  If Subs(oBrwBQM:aHeader[nInd,2],5,6) == "AUTORI"
                     aColsBQM[nTamCols,nInd] := BLE->BLE_AUTORI
                  Endif
                  If Subs(oBrwBQM:aHeader[nInd,2],5,6) == "PERDES"
                     aColsBQM[nTamCols,nInd] := BLE->BLE_PERDES
                  Endif
               Else
                  aColsBQM[nTamCols,nInd] := .F.
               Endif
           Next
        Endif

   BLE->(DBSkip())
   Enddo
Endif

n             := Len(aColsBQM)
lRefresh      := .T. 
oBrwBQM:oBrowse:oBrowse:SetArray(aColsBQM)
oBrwBQM:oBrowse:oBrowse:SetFocus()
 

Return(lRet)

/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁPrograma  ЁMenuDef   Ё Autor Ё Darcio R. Sporl       Ё Data Ё04/01/2007Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤┘o Ё Utilizacao de menu Funcional                               Ё╠╠
╠╠Ё          Ё                                                            Ё╠╠
╠╠Ё          Ё                                                            Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁRetorno   ЁArray com opcoes da rotina.                                 Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁParametrosЁParametros do array a Rotina:                               Ё╠╠
╠╠Ё          Ё1. Nome a aparecer no cabecalho                             Ё╠╠
╠╠Ё          Ё2. Nome da Rotina associada                                 Ё╠╠
╠╠Ё          Ё3. Reservado                                                Ё╠╠
╠╠Ё          Ё4. Tipo de Transa┤└o a ser efetuada:                        Ё╠╠
╠╠Ё          Ё		1 - Pesquisa e Posiciona em um Banco de Dados           Ё╠╠
╠╠Ё          Ё    2 - Simplesmente Mostra os Campos                       Ё╠╠
╠╠Ё          Ё    3 - Inclui registros no Bancos de Dados                 Ё╠╠
╠╠Ё          Ё    4 - Altera o registro corrente                          Ё╠╠
╠╠Ё          Ё    5 - Remove o registro corrente do Banco de Dados        Ё╠╠
╠╠Ё          Ё5. Nivel de acesso                                          Ё╠╠
╠╠Ё          Ё6. Habilita Menu Funcional                                  Ё╠╠
╠╠цддддддддддедддддддддддддддбдддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё   DATA   Ё Programador   ЁManutencao efetuada                         Ё╠╠
╠╠цддддддддддедддддддддддддддедддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё          Ё               Ё                                            Ё╠╠
╠╠юддддддддддадддддддддддддддадддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Static Function MenuDef()
Private aRotina := {	{ STRPL01				,'AxPesqui' , 0 ,K_Pesquisar   , 0, .F.},; // Pesquisar
											{ STRPL02	,'pl377Mov' , 0 ,K_Visualizar  , 0, Nil},;
											{ STRPL04	    ,'pl377Mov' , 0 ,K_Alterar     , 0, Nil},;
											{ STRPL05	    ,'pl377Mov' , 0 ,K_Excluir     , 0, Nil} }
Return(aRotina)