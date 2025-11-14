#INCLUDE "rwmake.CH"
#INCLUDE "KEXA241.CH"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ KEXA241  บ Autor ณ MARCOS QUEBRALHA   บ Data ณ  31/07/00   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ CADASTRO DE PROMOCOES KODAK.                               บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ KODAK                                                      บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑบAlteracao ณ Kelly Christine Lopes - 07/11/00                           บฑฑ
ฑฑบ          ณ Retirado tratamento para validar se o produto permite ou   บฑฑ
ฑฑบ          ณ nao desconto na promocao e, sendo assim, qualquer produto  บฑฑ
ฑฑบ          ณ permitira desconto na promocao.                            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Function KEXA241(cAlias,nReg,nOpcx)

Public  aHeader   := {}
Public  aCols     := {}
Public  aColsPro  := {}
Public  aColsgru  := {}
private nLin      := 0
Private cPromo    := space(6)
Private cDescri   := space(40)
Private ccli1     := CriaVar("PA9_CLI1") 	// space(6) Kelly Christine
Private ccli2     := CriaVar("PA9_CLI2")	// space(6) Kelly Christine
Private cloja1    := CriaVar("PA9_LOJA1")	// space(2) Kelly Christine
Private cloja2    := CriaVar("PA9_LOJA2")	// space(2) Kelly Christine
Private cAtiv1    := CriaVar("PA9_ATIV1")  //space(19)  Ronaldo
Private cAtiv2    := CriaVar("PA9_ATIV2")  //  Ronaldo
Private cProd1    := space(15)
Private cProd2    := space(15)
Private cgrupo1   := space(4)
Private cgrupo2   := space(4)
Private ctipo     := space(1)
Private cpgto     := space(18)
Private cVend     := space(6)
Private cDescVend := space(40)
Private cValid1   := dDatabase
Private cValid2   := dDatabase
Private lEntrProm := .T.
Private lEntrCli  := .T.
Private lEntrProd := .T.
Private lEntrCla  := .T.
Private lEntrGru  := .T.
Private czera     := "S"
Private Lentrbrin := .T.
Private Lentrqtde := .T.
Private LRotina   := "I"
Private LProd     := .T.		
pRIVATE lCli      := .T.
Private nQuant    := 0  ,nDesc      := 0    ,nVlrUni  := 0     
Private cProd     := Space(15) ,cDescProd  := Space(30)    ,nQtdBrin := 0     
Private lCarQuan  := .T., lCarBrin  := .T. ,aDadPro := {} , aDadBri := {}	
Private nOpExcl   := 2
Private lRet      := .T.,cProCod := Space(15)
Private cFil1     := Space(2), cFil2 := Space(2)

Do case
   case nopcx == 3
     LRotina:= "I"
     nTit:= OemtoAnsi(STR001)     // Inclusao
 case nopcx == 4
     LRotina:= "E"
     nTit:= OemtoAnsi(STR002)     // Exclusao
 case nopcx == 2
     LRotina:= "C"
     nTit:= OemtoAnsi(STR003)    // Visualizacao
Endcase 

If lRotina <> "I"
  Private lEntrProm := .F.
  Private lEntrCli  := .F.
  Private lEntrProd := .F.
  Private lEntrCla  := .F.
  Private lEntrGru  := .F.
  Private Lentrbrin := .F.
  Private Lentrqtde := .F.
Endif
                

//		#DEFINE OemtoAnsi(STR004)  "VENDA BALCAO"
//		#DEFINE OemtoAnsi(STR005)  "VENDA RAPIDA"
//		#DEFINE OemtoAnsi(STR006)  "AMBAS"
nList := OemtoAnsi(STR004)  
ctipo:= {OemtoAnsi(STR004),OemtoAnsi(STR005),OemtoAnsi(STR006)}


//CRIA ARQUIVO TEMPORARIO DE CODIGO CLIENTES
cEstrut:= {}
AADD(cEstrut,{"PB1_PROMO"    ,"C",006,0})
AADD(cEstrut,{"PB1_CLI"      ,"C",006,0})
AADD(cEstrut,{"PB1_LOJA"     ,"C",002,0})
AADD(cEstrut,{"PB1_DESCLI"   ,"C",040,0})
AADD(cEstrut,{"PB1_ATIVID"   ,"C",005,0})
AADD(cEstrut,{"PB1_DESCAT"   ,"C",040,0})
ctmpcli := CriaTrab(cEstrut,.t.)
dbUseArea(.T.,,ctmpcli,"CLI",.F.,) 

//CRIA ARQUIVO TEMPORARIO DE PRODUTOS
cEstrut:= {}
AADD(cEstrut,{"PB2_PROMO"     ,"C",006,0})
AADD(cEstrut,{"PB2_PROD"      ,"C",015,0})
AADD(cEstrut,{"PB2_DESCPR"    ,"C",030,0})
AADD(cEstrut,{"PB2_GRUPO"     ,"C",004,0})
ctmpprod := CriaTrab(cEstrut,.t.)
dbUseArea(.T.,,ctmpprod,"PROD",.F.)

//CRIA ARQUIVO TEMPORARIO DE CONDICOES DE QTDES/BRINDES
cEstrut:= {}
AADD(cEstrut,{"PB3_PROMO"      ,"C",006,0})
AADD(cEstrut,{"PB3_PRODPR"     ,"C",015,0})
AADD(cEstrut,{"PB3_DESCPR"     ,"C",030,0})
AADD(cEstrut,{"PB3_QTDEPR"     ,"N",012,2})
AADD(cEstrut,{"PB3_VLUNIT"     ,"N",012,2})
AADD(cEstrut,{"PB3_DESCON"     ,"N",005,2})
AADD(cEstrut,{"PB3_PRODBR"     ,"C",015,0})
AADD(cEstrut,{"PB3_DESCBR"     ,"C",030,0})
AADD(cEstrut,{"PB3_QTDEBR"     ,"N",012,2})
AADD(cEstrut,{"PB3_DEPR"       ,"C",015,0})
AADD(cEstrut,{"PB3_ATEPR"      ,"C",015,0})
AADD(cEstrut,{"PB3_DEGR"       ,"C",004,0})
AADD(cEstrut,{"PB3_ATEGR"      ,"C",004,0})

ctmpqtbr:= CriaTrab(cEstrut,.t.)
dbUseArea(.T.,,ctmpqtbr,"QTDEBRIN",.F.)

IF lRotina <> "I"                         
   dbSelectarea("PA9") 
   cPromo:= PA9_PROMO
   CarDados()            // Se nao for inclusao somente carrega os dados
Endif
  
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Criacao da Tela                                                     ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤ
@ 118,079  To 462,754 Dialog odlg Title OemtoAnsi(STR007)  //  "CADASTRO DE PROMOCOES - " + nTit  
@ 002,005  To 145,327

@ 013,010  Say OemtoAnsi(STR008)         Size 29,8     //Promocao 
@ 013,117  Say OemtoAnsi(STR009)         Size 38,8     //Descricao

@ 030,010  Say OemtoAnsi(STR063)         Size 31,8    //Filial de
@ 030,130  Say OemtoAnsi(STR011)         Size 16,8    //ate

@ 047,010  Say OemtoAnsi(STR010)         Size 35,8     //Cliente de 
@ 047,130  Say OemtoAnsi(STR011)         Size 16,8     //ate
@ 047,238  Say OemtoAnsi(STR012)         Size 16,8     //Tipo

@ 062,010  Say IIf(cPaisLoc == "SAL",OemToAnsi(STR074),OemtoAnsi(STR013))         Size 32,8     //Atividade de
@ 062,130  Say OemtoAnsi(STR011)         Size 16,8     //ate

@ 079,010  Say OemtoAnsi(STR014)         Size 31,8     //Produto de
@ 079,130  Say OemtoAnsi(STR011)         Size 16,8     //ate

@ 096,010  Say OemtoAnsi(STR015)         Size 29,8     //Grupo de
@ 096,130  Say OemtoAnsi(STR011)         Size 16,8     //ate
  	
@ 111,010  Say OemtoAnsi(STR016)         Size 32,8     //Validade de 
@ 111,130  Say OemtoAnsi(STR011)         Size 16,8     //ate
//@ 111,224  Say OemtoAnsi(STR017)         Size 32,8     //Cond.Pgto  

@ 127,010  Say OemtoAnsi(STR018)         Size 28,8     //Vendedor

If lRotina == "I"
   cPromo:= GetSx8Num("PA9","PA9_PROMO")
Endif

@ 012,048  Get cPromo         Size 45,8  When .F.
@ 012,151  Get cDescri        Size 165,8 Picture "@!" Valid !empty(cDescri)    WHEN LRotina == "I"

@ 029,048  Get cFil1          Size 15,8 Picture "@!" When lRotina == "I"
@ 029,151  Get cFil2          Size 15,8 Picture "@!" Valid (cFil2>=cFil1) When lRotina == "I"

@ 046,048  Get cCli1          Size 26,8  Picture "@!" F3 "SA1" Valid (cCli1() )  WHEN lEntrCli 
@ 046,079  Get cloja1         Size 12,8  Picture "@!" Valid (cLoja1() )  WHEN lEntrCli .And. !Empty(cCli1)
@ 046,151  Get cCli2          Size 26,8  Picture "@!" F3 "SA1" Valid (cCli2() )  WHEN lEntrCli 
@ 046,182  Get cloja2         Size 12,8  Picture "@!" Valid (cLoja2() )  WHEN lEntrCli .And. !Empty(cCli2)
IF lRotina <> "I"
   Dbselectarea("CLI")
   IF Reccount() >0 .And. lCli
      @ 046,210 BUTTON "ITENS"     SIZE 20,10 ACTION CarCLI()
   Endif 
ENDIF   

If lRotina == "I"
    @ 046,257 COMBOBOX nlist ITEMS ctipo  Size 67,8
Else
    @ 046,257 Get nlist  Size 68,8 when .F.
Endif

@ 061,048  Get cAtiv1       Size 70,8  Picture "@!" F3 "PD3" valid(cAtiv1()) WHEN lEntrcla 
@ 061,151  Get cAtiv2       Size 70,8  Picture "@!" F3 "PD3" valid(cAtiv2()) WHEN lEntrcla 
IF lRotina <> "I"
   Dbselectarea("CLI")
   IF Reccount() > 0 .AND. !lCli
      @ 061,225 BUTTON "ITENS"     SIZE 20,10 ACTION CarAtiv()
   Endif 
ENDIF   

@ 078,048  Get cProd1        Size 70,8  Picture "@!" F3 "SB1" Valid(cProd1())  WHEN lEntrProd   OBJECT oprod1
@ 078,151  Get cProd2        Size 70,8  Picture "@!" F3 "SB1" Valid(cProd2())  WHEN lEntrProd 
IF lRotina <> "I"
   Dbselectarea("PROD")
   IF Reccount() >0 .AND. LPROD
      @ 078,225 BUTTON "ITENS"     SIZE 20,10 ACTION CarProd()
   Endif 
ENDIF   

@ 095,048  Get cGrupo1        Size 70,8  Picture "@!" F3 "SBM"  Valid(cGrupo1()) WHEN lEntrGru 
@ 095,151  Get cGrupo2        Size 70,8  Picture "@!" F3 "SBM"  Valid(cGrupo2()) WHEN lEntrGru
IF lRotina <> "I" 
   Dbselectarea("PROD")
   IF Reccount() >0 .AND. !LPROD
      @ 095,225 BUTTON "ITENS"     SIZE 20,10 ACTION CarGrupo()
   Endif 
ENDIF   

@ 110,048  Get cValid1        Size 70,8  Valid (cValid1 >= dDatabase)           WHEN LRotina == "I"
@ 110,151  Get cValid2        Size 70,8  Valid (cValid2 >= cValid1 .and. cValid2 >= dDatabase) WHEN LRotina =="I"
//@ 110,257  Get cPgto          Size 68,8  Picture "XXX,XXX,XXX,XXX,XXX,XXX" Valid(cPgto())       WHEN LRotina =="I"   

@ 126,048  Get cVend          Size 26,8  Picture "@!" F3 "SA3" Valid(cVend())   WHEN LRotina =="I"   
@ 126,078  Get cDescVend      Size 170,8 When .F.

@ 153,011 BUTTON OemtoAnsi(STR047)       Size 40,18 ACTION CarQuant()   //QUANTIDADE
@ 153,056 BUTTON OemtoAnsi(STR048)       Size 40,18 ACTION Carbrin()    //BRINDES

@ 153,241  BmpButton Type 1 Action (SalvProm() ,nOpExcl := 1) // Salva Dados
@ 153,270  BmpButton Type 2 Action (Close(odlg),nOpExcl := 2)
Activate   Dialog odlg

//Usuario cancelou a inclusao
If lRotina == "I" .And. nOpExcl == 2
   If __lSX8  
      RollbackSX8()
   EndIf   
EndIf

If lRotina == "E" .And. nOpExcl == 1
   If MsgYesNo(OemtoAnsi(STR019),OemtoAnsi(STR020))   // Deseja Excluir esta Promocao
      ExclProm()
   Endif   
Endif   

Fchtmp()        //Fecha todos os arquivos temporarios criados

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuncao    ณ SALVPROM บ Autor ณ MARCOS QUEBRALHA   บ Data ณ  31/07/00   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ GRAVA TODAS AS INFORMACOES DIGITADAS.                      บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ KODAK                                                      บฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑณ                         ATUALIZACOES SOFRIDAS                         ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณProgramador ณ Data   ณ BOPS ณ           Motivo da Alteracao            ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤลฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณMagh Moura  ณ22.07.05ณ083824ณCampo PB3_DESCPR nao estava sendo gravado ณฑฑ
ฑฑณ            ณ        ณ      ณcom a descricao do Produto.               ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/

STATIC FUNCTION SALVPROM

IF lRotina <> "I"           // Se nao for inclusao, nao grava as informacoes e retorna
  Close (odlg)
  Return(.F.)
Endif

If !CheckInf()             // Checa todas as informacoes antes de gravar
   Return(.F.)
Endif   

If __lSX8  
   ConfirmSX8()
EndIf   

dbSelectarea("PA9")
Reclock("PA9",.T.)
PA9_Promo  := cPromo
PA9_Descri := cDescri
PA9_cli1   := cCli1
PA9_cli2   := cCli2
PA9_loja1  := cloja1
PA9_loja2  := cloja2
//PA9_class  := cClass
PA9_ativ1  := cAtiv1
PA9_ativ2  := cAtiv2
PA9_Prod1  := cProd1
PA9_Prod2  := cProd2
PA9_grupo1 := cGrupo1
PA9_grupo2 := cGrupo2


//		#DEFINE OemtoAnsi(STR004)  "VENDA BALCAO"
//		#DEFINE OemtoAnsi(STR005)  "VENDA RAPIDA"
//		#DEFINE OemtoAnsi(STR006)  "AMBAS"
ctipo:= {OemtoAnsi(STR004),OemtoAnsi(STR005),OemtoAnsi(STR006)} 
   
If OemtoAnsi(STR004) $ nList
	PA9_tipo   := "A"
ElseIf OemtoAnsi(STR005) $ nList
	PA9_tipo   := "V"
ElseIf OemtoAnsi(STR006) $ nList
	PA9_tipo   := "T"
EndIf

//PA9_tipo   := SUBSTR(NLIST,1,1) - Alterado em funcao das literais OemtoAnsi(STR004)/5/6
//PA9_pgto   := cPgto
If alltrim(cVend) == "*"
   PA9_Vend   := OemtoAnsi(STR067)    //#DEFINE OemtoAnsi(STR067)  "Todos" 
Else
   PA9_Vend   := cVend
Endif
PA9_Data1  := cValid1
PA9_Data2  := cValid2
PA9_Fil1   := cFil1
PA9_Fil2   := cFil2
MsUnlock()

//Verifica se existem clientes diversos (multiline)
DbSelectarea("CLI")
dbGotop()
If Reccount() <> 0
   While !eof()
       Dbselectarea("PB1") 
       Reclock("PB1",.T.)
       PB1_PROMO    := CLI->PB1_PROMO
       PB1_LOJA     := CLI->PB1_LOJA
       PB1_CLI      := CLI->PB1_CLI
       PB1_ATIVID   := CLI->PB1_ATIVID
       MsUnlock()
       dbSelectarea("CLI")
       dbSkip()
   Enddo          
Endif

//Verifica se existem produtos diversos (multiline)
DbSelectarea("PROD")
dbGotop()
If Reccount() <> 0
   While !eof()
       Dbselectarea("PB2") 
       Reclock("PB2",.T.)
       PB2_PROMO    := PROD->PB2_PROMO
       PB2_PROD     := PROD->PB2_PROD
       PB2_GRUPO    := PROD->PB2_GRUPO
       MsUnlock()
       dbSelectarea("PROD")
       dbSkip()
   Enddo           
Endif

// Grava as quantidades/Brindes  (multiline)
DbSelectarea("QTDEBRIN")
dbGotop()
If Reccount() <> 0
   While !eof()
       Dbselectarea("PB3") 
       Reclock("PB3",.T.)
       PB3_PROMO    := QTDEBRIN->PB3_PROMO
       PB3_PRODPR   := QTDEBRIN->PB3_PRODPR
       PB3_DESCPR   := QTDEBRIN->PB3_DESCPR 
       PB3_QTDEPR   := QTDEBRIN->PB3_QTDEPR
       PB3_VLUNIT   := QTDEBRIN->PB3_VLUNIT
       PB3_DESCON   := QTDEBRIN->PB3_DESCON
       PB3_PRODBR   := QTDEBRIN->PB3_PRODBR
       PB3_DESCBR   := QTDEBRIN->PB3_DESCBR
       PB3_QTDEBR   := QTDEBRIN->PB3_QTDEBR
       MsUnlock()
       dbSelectarea("QTDEBRIN")
       dbSkip()
   Enddo           
Endif

CLOSE(ODLG)

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuncao    ณ          บ Autor ณ MARCOS QUEBRALHA   บ Data ณ  31/07/00   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ CARREGA OS MULTILINES REFERENTES A CADA GET                บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ KODAK                                                      บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
//Carrega multiline para a digitacao de clientes diversos
Static function Carcli()
       
Local cnt                                            
cZera:= "N"
aCols:= {}
aHeader:= {}
dbSelectarea("SX3")
DBSEEK("PB1") 
While !EOF() .and. X3_ARQUIVO=="PB1"
        IF  alltrim(x3_campo)$"PB1_CLI,PB1_DESCLI,PB1_LOJA"    
             AADD(aHeader,{ TRIM(X3TITULO()), X3_CAMPO, X3_PICTURE,;
			    X3_TAMANHO, X3_DECIMAL, X3_VALID,;
			    X3_USADO, X3_TIPO, X3_ARQUIVO } )
        EndIf
	     dbSkip()
EndDo

dbSelectarea("CLI")
dbgotop()
If lastrec() > 0          // Se ja existem dados no multiline, carrega as informacoes
   While !eof()
     AADD(aCols,Array(Len(aHeader)+1))
     nLin := Len(aCols)
     aCols[nLin,Len(aHeader)+1] := .F.
     aCols[nLin,1] := CLI->PB1_CLI
     aCols[nLin,2] := CLI->PB1_LOJA
     dbselectarea("SA1") 
     DbSetOrder(1)
     dbSEEK(XFILIAL()+aCols[nlin,1]+acols[nlin,2]) 
     aCols[nLin,3] := sa1->a1_nome
     dbSelectarea("CLI") 
     DbSkip()
   Enddo       
Else                                  // Se nao existem informacoes no multiline, carrega vazio
    AADD(aCols,Array(Len(aHeader)+1))
    nLin:= Len(aCols)
    aCols[nLin,Len(aHeader)+1] := .F.
    aCols[1,1] := Space(6)
    aCols[1,2] := Space(2)
    aCols[1,3] := Space(40)
Endif

@ 210,252   To 449,745 Dialog odlg1 Title OemtoAnsi(STR021)   // CADASTRO DE CLIENTES
If lROTINA == "I"
//   @ 5,1  TO 99,246 MULTILINE MODIFY DELETE VALID .T. Object oMulti
   @ 5,1  TO 99,246 MULTILINE MODIFY DELETE VALID aColsCli() Object oMulti
Else
   @ 5,1  TO 99,246 MULTILINE Object oMulti
ENDIF
@ 103,155  BmpButton Type 1 Action IIF(aColsCli(),close(odlg1),)
@ 103,195  BmpButton Type 2 Action (ODLG1:end(),cZera:= "S")
Activate   Dialog odlg1

If lRotina <> "I"
   Return
Endif   

//Grava as informacoes digitadas no multiline
DbSelectarea("CLI")
ZAP
For cnt:= 1 to Len(aCols)
    If aCols[Cnt,Len(aHeader)+1] == .F. .and. !empty(aCols[1,1]) .and. cZera == "N" 
       Reclock("CLI",.T.)
       CLI->PB1_PROMO := cPromo
       CLI->PB1_CLI   := ACols[cnt,1]
       CLI->PB1_LOJA  := ACols[cnt,2]
       MsUnlock()
    Endif
Next
RETURN
***********************
Static function CarAtiv()
Local cnt

cZera:= "N"
aCols:= {}
aHeader:= {}
dbSelectarea("SX3")
DBSEEK("PB1") 
While !EOF() .and. X3_ARQUIVO=="PB1"
        IF  alltrim(x3_campo)$"PB1_ATIVID,PB1_DESCAT"    
             AADD(aHeader,{ TRIM(X3TITULO()), X3_CAMPO, X3_PICTURE,;
			    X3_TAMANHO, X3_DECIMAL, X3_VALID,;
			    X3_USADO, X3_TIPO, X3_ARQUIVO } )
        EndIf
	     dbSkip()
EndDo

dbSelectarea("CLI")
dbgotop()
If lastrec() > 0          // Se ja existem dados no multiline, carrega as informacoes
   While !eof()
     AADD(aCols,Array(Len(aHeader)+1))
     nLin := Len(aCols)
     aCols[nLin,Len(aHeader)+1] := .F.
     aCols[nLin,1] := CLI->PB1_ATIVID
     dbselectarea("PD3")
     DbSetOrder(1)
     dbSEEK(XFILIAL()+aCols[nlin,1]) 
     aCols[nLin,2] := PD3->PD3_DESC
     dbSelectarea("CLI") 
     DbSkip()
   Enddo       
Else                                  // Se nao existem informacoes no multiline, carrega vazio
    AADD(aCols,Array(Len(aHeader)+1))
    nLin:= Len(aCols)
    aCols[nLin,Len(aHeader)+1] := .F.
    aCols[1,1] := Space(5)
    aCols[1,2] := Space(40)
Endif

@ 210,252   To 449,745 Dialog odlg1 Title IIf(cPaisLoc == "SAL",OemToAnsi(STR075),OemtoAnsi(STR064))  //"CADASTRO DE ATIVIDADE"
If lROTINA == "I"
//   @ 5,1  TO 99,246 MULTILINE MODIFY DELETE VALID .T. Object oMulti
   @ 5,1  TO 99,246 MULTILINE MODIFY DELETE VALID aColsAtiv() Object oMulti
Else
   @ 5,1  TO 99,246 MULTILINE Object oMulti
ENDIF
@ 103,155  BmpButton Type 1 Action IIF(aColsAtiv(),close(odlg1),)
@ 103,195  BmpButton Type 2 Action (ODLG1:end(),cZera:= "S")
Activate   Dialog odlg1

If lRotina <> "I"
   Return
Endif   

//Grava as informacoes digitadas no multiline
DbSelectarea("CLI")
ZAP
For cnt:= 1 to Len(aCols)
    If aCols[Cnt,Len(aHeader)+1] == .F. .and. !empty(aCols[1,1]) .and. cZera == "N" 
       Reclock("CLI",.T.)
       CLI->PB1_PROMO   := cPromo
       CLI->PB1_ATIVID  := ACols[cnt,1]
       MsUnlock()
    Endif
Next
RETURN
**********************
// Carrega multiline para digitacao de produtos diversos
Static function Carprod()

Local cnt
cZera:= "N"
aHeader:= {}
aCols:=   {}
dbSelectarea("SX3")
DBSEEK("PB2") 
While !EOF() .and. X3_ARQUIVO=="PB2"
        IF X3Uso(x3_usado) .AND. TRIM(x3_campo)$"PB2_PROD,PB2_DESCPR"   
            AADD(aHeader,{ TRIM(X3TITULO()), X3_CAMPO, X3_PICTURE,;
			    X3_TAMANHO, X3_DECIMAL, X3_VALID,;
			    X3_USADO, X3_TIPO, X3_ARQUIVO } )
        EndIf
	     dbSkip()
EndDo

dbSelectarea("PROD")
dbgotop()
If lastrec() > 0                      // Se ja existem dados no multiline, carrega informacoes 
   While !eof()
     AADD(aCols,Array(Len(aHeader)+1))
     nLin := Len(aCols)
     aCols[nLin,Len(aHeader)+1] := .F.
     aCols[nLin,1] := PROD->PB2_PROD
     dbselectarea("SB1") 
     DbSetorder(1)
     dbseek(xfilial()+aCols[nlin,1])
     aCols[nLin,2] := SB1->B1_DESC
     dbSelectarea("PROD")
     DbSkip()
   Enddo       
Else                                    //Se nao existem dados no multiline, carrega vazio
    aCols:= {}
    AADD(aCols,Array(Len(aHeader)+1))
    nLin:= Len(aCols)
    aCols[nLin,Len(aHeader)+1] := .F.
    aCols[1,1] := Space(15)
Endif

@ 210,252   To 449,745 Dialog odlg1 Title OemtoAnsi(STR022)    //CADASTRO DE PRODUTOS
If lRotina == "I"
//    @ 5,1  TO 99,246 MULTILINE MODIFY DELETE VALID .T. Object oMulti
    @ 5,1  TO 99,246 MULTILINE MODIFY DELETE VALID aColsProd() Object oMulti
Else
    @ 5,1  TO 99,246 MULTILINE  Object oMulti
Endif    
@ 103,155  BmpButton Type 1 Action IIF(aColsProd(),close(odlg1),)
@ 103,195  BmpButton Type 2 Action (ODLG1:end(),cZera:= "S")
Activate   Dialog odlg1 

If lRotina <> "I"
   Return
Endif   

//Verifica se o multiline foi alterado, se foi alterado, zera as quantidades/brindes

cZeracols:= "N"
If Len(aColsPro)==0
    cZeracols:= "S"
Endif    

If Len(aColsPro)<>0
   cZeracols:= "N"
   If Len(Acolspro) <> Len(Acols)
      cZera:= "S"
      Else
      cnt:= 1
      While cnt <= Len(aCols)
	    If aColsPro[cnt,1] <> aCols[cnt,1]
	        cZeracols:= "S" 
	        exit
	    Endif
	    cnt++
	   Enddo
   Endif
Endif

If cZeracols== "S" 
    DbSelectarea("QTDEBRIN")
    zAP
Endif    

//Grava as informacoes digitadas no multiline
DbSelectarea("PROD")
ZAP
For cnt:= 1 to Len(aCols)
    If aCols[Cnt,Len(aHeader)+1] == .F.  .and. !empty(aCols[1,1]) .and. cZera == "N"
       Reclock("PROD",.T.)
       PROD->PB2_PROMO := cPromo
       PROD->PB2_PROD  := ACols[cnt,1]
       MsUnlock()
    Endif
Next
aColsPro:= aclone(aCols)
RETURN
***********************
// CARREGA GRUPO DE PRODUTOS
Static function Cargrupo()

Local cnt
cZera  := "N"
aHeader:= {}
aCols  := {}
dbSelectarea("SX3")
DBSEEK("PB2") 
While !EOF() .and. X3_ARQUIVO=="PB2"
        IF X3Uso(x3_usado) .AND. TRIM(x3_campo)$"PB2_GRUPO,PB2_DESCGR"   
            AADD(aHeader,{ TRIM(X3TITULO()), X3_CAMPO, X3_PICTURE,;
			    X3_TAMANHO, X3_DECIMAL, X3_VALID,;
			    X3_USADO, X3_TIPO, X3_ARQUIVO } )
        EndIf
	    dbSkip()
                                     				
EndDo

dbSelectarea("PROD")
dbgotop()
If lastrec() > 0            //Se ja existem dados no multiline, carrega as informacoes
   While !eof()
     AADD(aCols,Array(Len(aHeader)+1))
     nLin := Len(aCols)
     aCols[nLin,Len(aHeader)+1] := .F.
     aCols[nLin,1] := PROD->PB2_GRUPO
     dbSelectArea("SBM")
     dbSetOrder(1)
     dbSeek(xFilial("SBM")+aCols[nLin,1])
     aCols[nLin,2] := SBM->BM_DESC
     dbSelectarea("PROD")
     DbSkip()
   Enddo       
Else                          //Se nao existem informacoes, carrega multiline vazio
    aCols:= {}
    AADD(aCols,Array(Len(aHeader)+1))
    nLin:= Len(aCols)
    aCols[nLin,Len(aHeader)+1] := .F.
    aCols[1,1] := Space(15)
Endif

@ 210,252   To 449,745 Dialog odlg1 Title OemtoAnsi(STR022)   //CADASTRO DE GRUPO DE PRODUTOS
If lRotina == "I"
//   @ 5,1  TO 99,246 MULTILINE MODIFY DELETE VALID .T. Object oMulti
   @ 5,1  TO 99,246 MULTILINE MODIFY DELETE VALID aColsGrup() Object oMulti
Else
   @ 5,1  TO 99,246 MULTILINE Object oMulti
Endif
@ 103,155  BmpButton Type 1 Action IIF(aColsGrup(),close(odlg1),) 
@ 103,195  BmpButton Type 2 Action (ODLG1:end(),cZera:= "S")
Activate   Dialog odlg1 

If lRotina <> "I"
   Return
Endif   

//Verifica se o multiline foi alterado, se foi alterado, zera as quantidades/brindes

cZeracols:= "N"
If Len(aColsGru)==0
    cZeracols:= "S"
Endif    

If Len(aColsGru)<>0
   cZeracols:= "N"
   If Len(AcolsGru) <> Len(Acols)
      cZera:= "S"
      Else
      cnt:= 1
      While cnt <= Len(aCols)
	    If aColsGru[cnt,1] <> aCols[cnt,1]
	        cZeracols:= "S" 
	        exit
	    Endif
	    cnt++
	  Enddo
   Endif
Endif

If cZeracols== "S" 
    DbSelectarea("QTDEBRIN")
    Zap
Endif    

//Grava as informacoes digitadas no multiline
DbSelectarea("PROD")
ZAP
For cnt:= 1 to Len(aCols)
    If aCols[Cnt,Len(aHeader)+1] == .F.  .and. !empty(aCols[1,1]).and. cZera == "N"
       Reclock("PROD",.T.)
       PROD->PB2_PROMO := cPromo
       PROD->PB2_GRUPO := ACols[cnt,1]
       MsUnlock()
    Endif
Next
aColsGru:= aclone(aCols)

RETURN
************************                
         
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ CARQUANT บAutor  ณMicrosiga           บ Data ณ             บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Carrega o multiline para digitacao das quantidades         บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ KRMS                                                       บฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑณ                         ATUALIZACOES SOFRIDAS                         ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณProgramador ณ Data   ณ BOPS ณ           Motivo da Alteracao            ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤลฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณMagh Moura  ณ22.07.05ณ083824ณCampo PB3_DESCPR nao estava sendo gravado ณฑฑ
ฑฑณ            ณ        ณ      ณcom a descricao do Produto.               ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿

*/

STATIC FUNCTION CARQUANT()

Local cnt
cZera:= "S"
aHeader:= {}
aCols:=   {}

DbSelectArea("SX3")
DbSetOrder(2)
DbSeek("PB3_PRODPR")
AADD(aHeader,{TRIM(X3TITULO()),X3_CAMPO,X3_PICTURE,X3_TAMANHO,X3_DECIMAL,,X3_USADO,X3_TIPO,X3_ARQUIVO,X3_CONTEXT})
DbSeek("PB3_DESCPR")
AADD(aHeader,{TRIM(X3TITULO()),X3_CAMPO,X3_PICTURE,X3_TAMANHO,X3_DECIMAL,,X3_USADO,X3_TIPO,X3_ARQUIVO,X3_CONTEXT})
DbSeek("PB3_QTDEPR")
AADD(aHeader,{TRIM(X3TITULO()),X3_CAMPO,X3_PICTURE,X3_TAMANHO,X3_DECIMAL,,X3_USADO,X3_TIPO,X3_ARQUIVO,X3_CONTEXT})
DbSeek("PB3_VLUNIT")
AADD(aHeader,{TRIM(X3TITULO()),X3_CAMPO,X3_PICTURE,X3_TAMANHO,X3_DECIMAL,,X3_USADO,X3_TIPO,X3_ARQUIVO,X3_CONTEXT})
DbSeek("PB3_DESCON")
AADD(aHeader,{TRIM(X3TITULO()),X3_CAMPO,X3_PICTURE,X3_TAMANHO,X3_DECIMAL,,X3_USADO,X3_TIPO,X3_ARQUIVO,X3_CONTEXT})
// SE FOR EXCLUSAO OU CONSULTA APENAS CARREGA OS DADOS 

If LRotina$"E,C"
    cnt:= 1
    dbSelectarea("QTDEBRIN") 
    dbgotop()  
    While !eof()
        AADD(aCols,Array(Len(aHeader)+1))
        nLin := Len(aCols)
        aCols[nlin,Len(aHeader)+1] := .F.
        aCols[cnt,1] := QTDEBRIN->PB3_PRODPR
        dbSelectArea("SB1")
        dbSetOrder(1)
        dbSeek(xFilial("SB1")+ QTDEBRIN->PB3_PRODPR)
        aCols[cnt,2] := SB1->B1_DESC
        aCols[cnt,3] := QTDEBRIN->PB3_QTDEPR
        aCols[cnt,4] := QTDEBRIN->PB3_VLUNIT
        aCols[cnt,5] := QTDEBRIN->PB3_DESCON
        cnt++
  	    dbSelectarea("QTDEBRIN") 
  	    DbSkip()
    Enddo       
ENDIF  

If lRotina == "I"
  
  //Verifica se nao falta informacoes sobre produtos      
  If (!Empty(Alltrim(cProd1)) .And. Empty(Alltrim(cProd2))) .Or. (cProd2 < cProd1) 
      dbSelectarea("PROD")
      If lastrec() == 0
         Msgalert(OemtoAnsi(STR024),OemtoAnsi(STR020))    // E necessario digitar um intervalo de Produtos,ATENCAO 
         Return(.F.)
      Endif 
  EndIf
  
  //Verifica se nao falta informacoes sobre produtos      
  If cProd1 == space(15) .and. cProd2 == space(15) .and. cGrupo1 == space(4) .and. cgrupo2 == space(4)
      dbSelectarea("PROD")
      If lastrec() == 0
         Msgalert(OemtoAnsi(STR024),OemtoAnsi(STR020))    // E necessario digitar um intervalo de Produtos,ATENCAO 
         Return(.F.)
      Endif 
  Endif

  dbSelectarea("QTDEBRIN")
  dbGotop()
  If cProd1 <> space(15) .or. cProd2 <> space(15)
     If PB3_DEPR <> CProd1 .or. PB3_ATEPR <> cProd2   //Verifica se houve alteracao no intervalo de produtos
        Zap
     Endif    
     If !camperpro()  // Verifica se todos os produtos da faixa possuem permissao p/a promocao
        Return(.F.)
     Endif
  Endif

  If cGrupo1 <> space(4) .or. cGrupo2 <> space(4)
     If PB3_DEGR <> Cgrupo1 .or. PB3_ATEGR <> cgrupo2  //Verifica se houve alteracao no intervalo de grupo de produtos
        Zap
     Endif    
     If !campergru()  // Verifica se todos os grupos de produtos da faixa possuem permissao p/a promocao
        Return(.F.)
     Endif
  Endif
Endif

//Verifica se ja existem quantidades de brindes digitadas e nao permiti
dbSelectarea("QTDEBRIN")
dbgotop()
lentrQtde:= .F.
If lastrec() == 0
   lEntrQtde:= .T.
   Else
   While !eof()
      IF QTDEBRIN->PB3_QTDEPR <> 0 .and. QTDEBRIN->PB3_QTDEBR == 0
         LentrQtde:= .T.
      Endif
      dbSkip()
    Enddo
Endif       

IF Lentrqtde == .F.
   MsgAlert(OemtoAnsi(STR025),OemtoAnsi(STR020))   //As quantidades de brindes ja foram informadas,ATENCAO
   Return(.F.)
Endif   

aDadPro := QtdComum()   
If Len(aDadPro) > 0
	nQuant  := aDadPro[1,1] 
	nDesc   := aDadPro[1,2] 
	nVlrUni := aDadPro[1,3] 
	lCarQuan:= aDadPro[1,4] 
EndIf	
//Se for inclusao via campo (de ate), Entra nestas condicoes
If lrotina == "I"
  dbSelectarea("PROD")
  dbGotop()
  If lastrec() == 0  
     dbSelectarea("QTDEBRIN")
     dbGotop()
     If lastrec() > 0        //Se ja existem dados, carrega as quantidades
        cnt:= 1
        While !eof()
		    AADD(aCols,Array(Len(aHeader)+1))
	    	nLin := Len(aCols)
	        aCols[nlin,Len(aHeader)+1] := .F.
            aCols[cnt,1] := QTDEBRIN->PB3_PRODPR
	        dbSelectArea("SB1")
	        dbSetOrder(1)
	        dbSeek(xFilial("SB1")+ aCols[cnt,1])
  		    aCols[cnt,2] := SB1->B1_DESC
            aCols[cnt,3] := QTDEBRIN->PB3_QTDEPR
            aCols[cnt,4] := QTDEBRIN->PB3_VLUNIT
            aCols[cnt,5] := QTDEBRIN->PB3_DESCON
		    cnt++
  		    dbSelectarea("QTDEBRIN") 
  		    DbSkip()
	    Enddo       
     Else                      // Se nao existem informacoes, carrega o multiline
        If cProd1 <> space(15) .or. cProd2 <> space(15)  // Carrega por codigo de produto
	        dbSelectArea("SB1")   
	        dbSetOrder(1)
 	        dbSeek(xFilial("SB1")+ CProd1)
            If cProd1 == space(15)
                dbgotop()
            Endif    
	        CNT:=1
	        While  B1_COD <= cProd2 .and. !eof() .and. !Empty(B1_COD) .and. xFilial("SB1") == SB1->B1_FILIAL
                 AADD(aCols,Array(Len(aHeader)+1))
                 nLin:= Len(aCols)
                 aCols[nLin,Len(aHeader)+1] := .F.
                 aCols[cnt,1] := SB1->B1_COD
	             aCols[cnt,2] := SB1->B1_DESC       
	             aCols[cnt,3] := nQuant             
                 aCols[cnt,4] := nVlrUni            
                 cProCod := SB1->B1_COD
                 lRet := ValDesc(cProCod,nDesc)    //Verifica desconto
                 If !lRet
                    MsgAlert(OemToAnsi(STR062)+cProCod,OemtoAnsi(STR020))
                    				//"Desconto maior que o permitido para o produto : "+cProCod,"Atencao!"
                    Return
                 EndIf
	             aCols[cnt,5] := nDesc              
                 dbSelectArea("SB1")
                 dbSkip()
	             cnt++
	        Enddo
        Endif   
    
    	 If cgrupo1 <> space(4) .or. cgrupo2 <> space(4)  // Carrega por grupo de produto
	        dbSelectArea("SB1")   
	        dbSetOrder(4)
 	        dbSeek(xFilial("SB1")+ Cgrupo1)
            If cgrupo1 == space(4)
                dbgotop()
            Endif    
	         CNT:=1
            While  B1_GRUPO <= cgrupo2 .and. !eof() 
                 AADD(aCols,Array(Len(aHeader)+1))
                 nLin:= Len(aCols)
                 aCols[nLin,Len(aHeader)+1] := .F.
                 aCols[cnt,1] := SB1->B1_COD
	              aCols[cnt,2] := SB1->B1_DESC    
	              aCols[cnt,3] := nQuant           
                 aCols[cnt,4] := nVlrUni          
                 cProCod := SB1->B1_COD
                 lRet := ValDesc(cProCod,nDesc)    //Verifica desconto
                 If !lRet
                    MsgAlert(OemtoAnsi(STR062)+cProCod,OemtoAnsi(STR020))
                    				//"Desconto maior que o permitido para o produto : "+cProCod,"Atencao!"
                    Return
                 EndIf
	              aCols[cnt,5] := nDesc            
                 dbSkip()
	             cnt++
	        Enddo
         Endif   
     ENDIF
  ENDIF
ENDIF

// Se a digitacao e feita via multiline
IF lRotina == "I"
	dbSelectarea("PROD")
	dbGotop()
 
 	IF LASTREC() > 0  // Se ja existem informacoes no multiline
         If Prod->pb2_prod # space(15)
           If !mulperpro()         //Verifica se existe permissao de promocao para todos produtos
              Return(.F.)
           Endif
         Endif
         If Prod->pb2_GRUPO # SPACE(4)    
          If !mulpergru()               //Verifica se existe promocao para produtos dentro do grupo               
             Return(.F.)
          Endif
         Endif
 
	  	  dbSelectarea("QTDEBRIN")
		  If lastrec() > 0    // Verifica se ja existem dados nas quantidades/brindes
	        MVerQtpr()       // Carrega os dados ja existentes no multiline  
        ELSE            
		     MZerqtpr()       // Carrega o multiline zerado
		     If !lRet       //teste
		        Return
		     EndIf 
        ENDIF
   ENDIF
ENDIF     

If lCarQuan  
	nMax := nTamAcols := Len(acols)
	@ 210,252   To 449,745 Dialog odlg1 Title OemtoAnsi(STR026)    //CADASTRO DE QUANTIDADES
	If lRotina == "I"
   	 @ 5,1  TO 99,246 MULTILINE MODIFY VALID .T. Object oMulti
	Else
	    @ 5,1  TO 99,246 MULTILINE Object oMulti
	Endif
	@ 103,155  BmpButton Type 1 Action LINQTDE() 
	@ 103,195  BmpButton Type 2 Action (ODLG1:end(),cZera:= "S")
	omulti:nmax:=nTamacols
	Activate   Dialog odlg1
EndIf

If lrotina <> "I"
   Return
Endif   

//Grava as informacoes digitadas no multiline
DbSelectarea("QTDEBRIN")
ZAP
For cnt:= 1 to Len(aCols)
    If aCols[Cnt,Len(aHeader)+1] == .F.  .and. !empty(aCols[1,1]).and. cZera == "N"  
       Reclock("QTDEBRIN",.T.)
       QTDEBRIN->PB3_PROMO := cPromo
       QTDEBRIN->PB3_PRODPR:= ACols[cnt,1]
       QTDEBRIN->PB3_DESCPR:= ACols[cnt,2] 
       QTDEBRIN->PB3_QTDEPR:= ACols[cnt,3]
       QTDEBRIN->PB3_VLUNIT:= ACols[cnt,4]
       QTDEBRIN->PB3_DESCON:= ACols[cnt,5]
       QTDEBRIN->PB3_DEPR  := cPROD1
       QTDEBRIN->PB3_ATEPR := cPROD2
       QTDEBRIN->PB3_DEGR  := cgrupo1
       QTDEBRIN->PB3_ATEGR := cgrupo2
       MsUnlock()
    Endif
Next
return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ CARBRIN  บAutor  ณMicrosiga           บ Data ณ             บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Carrega os multilines para digitacao dos brindes           บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ KRMS                                                       บฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑณ                         ATUALIZACOES SOFRIDAS                         ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณProgramador ณ Data   ณ BOPS ณ           Motivo da Alteracao            ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤลฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณMagh Moura  ณ22.07.05ณ083824ณCampo PB3_DESCPR nao estava sendo gravado ณฑฑ
ฑฑณ            ณ        ณ      ณcom a descricao do Produto.               ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿

*/

STATIC FUNCTION CARBRIN()

Local cnt
cZera:= "S"
aHeader:= {}
aCols:=   {}

dbSelectarea("SX3")
DBSEEK("PB3") 
While !EOF() .and. X3_ARQUIVO=="PB3"
        IF X3Uso(x3_usado) .AND. TRIM(x3_campo)$"PB3_PRODPR,PB3_DESCPR,PB3_QTDEPR,PB3_PRODBR,PB3_DESCBR,PB3_QTDEBR"    
            AADD(aHeader,{ TRIM(X3TITULO()), X3_CAMPO, X3_PICTURE,;
			    X3_TAMANHO, X3_DECIMAL, X3_VALID,;
			    X3_USADO, X3_TIPO, X3_ARQUIVO } )
        EndIf
	     dbSkip()                                     				
EndDo

// SE FOR EXCLUSAO OU CONSULTA APENAS CARREGA OS DADOS E VOLTA 
If LRotina$"E,C"
    cnt:= 1
    dbSelectarea("QTDEBRIN") 
    dbgotop()  
    While !eof()
        AADD(aCols,Array(Len(aHeader)+1))
        nLin := Len(aCols)
        aCols[nlin,Len(aHeader)+1] := .F.
        aCols[cnt,1] := QTDEBRIN->PB3_PRODPR
        dbSelectArea("SB1")
        dbSetOrder(1)
        dbSeek(xFilial("SB1")+ aCols[cnt,1])
        aCols[cnt,2] := SB1->B1_DESC
        aCols[cnt,3] := QTDEBRIN->PB3_QTDEPR
        aCols[cnt,4] := QTDEBRIN->PB3_PRODBR
        dbSelectArea("SB1")
        dbSetOrder(1)
        dbSeek(xFilial("SB1")+ aCols[cnt,4])
        aCols[cnt,5] := SB1->B1_DESC
        aCols[cnt,6] := QTDEBRIN->PB3_QTDEBR
        cnt++
  	    dbSelectarea("QTDEBRIN") 
  	    DbSkip()
    Enddo       
ENDIF  

If lrotina == "I"

     //Verifica se nao falta informacoes sobre produtos      
	  If (!Empty(Alltrim(cProd1)) .And. Empty(Alltrim(cProd2))) .Or. (cProd2 < cProd1)
	      dbSelectarea("PROD")
	      If lastrec() == 0
	         Msgalert(OemtoAnsi(STR024),OemtoAnsi(STR020))    // E necessario digitar um intervalo de Produtos,ATENCAO 
	         Return(.F.)
	      Endif 
	  EndIf

     //Verifica se nao falta informacoes sobre produtos      
	   If cProd1 == space(15) .and. cProd2 == space(15) .and. cGrupo1 == space(4) .and. cgrupo2 == space(4)
		   dbSelectarea("PROD")
		   If lastrec() == 0
               Msgalert(OemtoAnsi(STR028),OemtoAnsi(STR020))     //E necessario digitar um intervalo de Produtos,ATENCAO 
		       Return(.F.)
		  Endif 
		Endif
    
	   dbSelectarea("QTDEBRIN")
	   dbGotop()
	   If cProd1 <> space(15) .or. cProd2 <> space(15)
	      If PB3_DEPR <> CProd1 .or. PB3_ATEPR <> cProd2   //Verifica se houve alteracao no intervalo de produtos
	         Zap
	      Endif    
          If !camperpro()  // Verifica se todos os produtos da faixa possuem permissao p/a promocao
	         Return(.F.)
	      Endif
	    Endif
	
	    If cGrupo1 <> space(4) .or. cGrupo2 <> space(4)
	      If PB3_DEGR <> Cgrupo1 .or. PB3_ATEGR <> cgrupo2  //Verifica se houve alteracao no intervalo de grupo de produtos
	        Zap
	      Endif    
          If !campergru()  // Verifica se todos os grupos de produtos da faixa possuem permissao p/a promocao
	         Return(.F.)
	      Endif
	    Endif
Endif

//Verifica se ja foram digitadas as quantidades
dbSelectarea("QTDEBRIN")
dbgotop()
lentrbrin:= .F.
If lastrec() == 0
   lEntrbrin:= .T.
   Else
   While !eof()
      IF QTDEBRIN->PB3_QTDEBR <> 0 
         Lentrbrin:= .T.
      Endif
      dbSkip()
   Enddo
Endif       

IF Lentrbrin == .F.
   MsgAlert(OemtoAnsi(STR027),OemtoAnsi(STR020))        //As quantidades ja foram informadas,ATENCAO
   Return(.F.)
Endif   

aDadBri   := QtdBrinde()  
If Len(aDadBri) > 0
	nQuant    := aDadBri[1,1] 
	cProd     := aDadBri[1,2] 
	cDescProd := aDadBri[1,3] 
	nQtdBrin  := aDadBri[1,4] 
	lCarBrin  := aDadBri[1,5] 
EndIf	

// SE FOR INCLUSAO DIGITACAO (DE ATE)
IF lRotina == "I"
    dbSelectarea("PROD") 
    dbgotop()
	If lastrec() == 0    //  DIGITACAO FEITA ATRAVES DE CAMPO (DE ATE)
       dbSelectarea("QTDEBRIN")
    	 dbgotop()
	    If lastrec() > 0   //VERIFICA SE JA FOI DIGITADO INFORMACOES EM BRINDES
	         cnt:= 1
	         While !eof()
			      AADD(aCols,Array(Len(aHeader)+1))
		    	   nLin := Len(aCols)
		         aCols[nlin,Len(aHeader)+1] := .F.
	            aCols[cnt,1] := QTDEBRIN->PB3_PRODPR
		         dbSelectArea("SB1")
		         dbSetOrder(1)
		         dbSeek(xFilial("SB1")+ aCols[cnt,1])
	  		      aCols[cnt,2] := SB1->B1_DESC
	            aCols[cnt,3] := QTDEBRIN->PB3_QTDEPR
	            aCols[cnt,4] := QTDEBRIN->PB3_PRODBR
		         dbSelectArea("SB1")
		         dbSetOrder(1)
		         dbSeek(xFilial("SB1")+ aCols[cnt,4])
			      aCols[cnt,5] := SB1->B1_DESC
	            aCols[cnt,6] := QTDEBRIN->PB3_QTDEBR
			      cnt++
	  		      dbSelectarea("QTDEBRIN") 
	  		      DbSkip()
		      Enddo       
	    ELSE  // SENAO POSSUI INFORMACOES EM BRINDES
            If cProd1 <> space(15) .or. cProd2 <> space(15)  // Se o intervalo e por produto
    	         dbSelectArea("SB1")   // DIGITACAO FEITA ATRAVES DE ATE
	            dbSetOrder(1)
 	            dbSeek(xFilial("SB1")+ CProd1)
               If cProd1 == space(15)
                   dbgotop()
               Endif    
     	         CNT:=1
	            While  B1_COD <= cProd2 .and. !eof() 
          	       AADD(aCols,Array(Len(aHeader)+1))
           		    nLin:= Len(aCols)
                   aCols[nLin,Len(aHeader)+1] := .F.
                   aCols[cnt,1] := SB1->B1_COD
		             aCols[cnt,2] := SB1->B1_DESC  
		             aCols[cnt,3] := nQuant		
		             aCols[cnt,4] := cProd			
		             aCols[cnt,5] := cDescProd	
		             aCols[cnt,6] := nQtdBrin    
                   dbSkip()
	                cnt++
	            Enddo
            Endif   
  
    	    If cgrupo1 <> space(4) .or. cgrupo2 <> space(4)  // Se o intervalo e por grupo
	           dbSelectArea("SB1")   
	           dbSetOrder(4)
 	           dbSeek(xFilial("SB1")+ Cgrupo1)
               If cgrupo1 == space(4)
                  dbgotop()
               Endif    
	            CNT:=1
               While  B1_GRUPO <= cgrupo2 .and. !eof() 
                  AADD(aCols,Array(Len(aHeader)+1))
                  nLin:= Len(aCols)
                  aCols[nLin,Len(aHeader)+1] := .F.
                  aCols[cnt,1] := SB1->B1_COD
		            aCols[cnt,2] := SB1->B1_DESC    
		            aCols[cnt,3] := nQuant			
		            aCols[cnt,4] := cProd			
		            aCols[cnt,5] := cDescProd		
		            aCols[cnt,6] := nQtdBrin     
                  dbSkip()
	               cnt++
	            Enddo
          Endif 
       ENDIF    
	ENDIF
ENDIF	

// SE DIGITOU VIA MULTILINE
IF lRotina == "I"
	dbSelectarea("PROD")
	dbGotop()

 	IF LASTREC() > 0  // SE EXISTEM DADOS NO TEMPORARIO
          If Prod->pb2_prod # space(15)
            If !mulperpro()        //Verifica se os produtos digitados no multiline possuem
               Return(.F.)        // permissao para promocao 
            Endif
          Endif
          If Prod->pb2_GRUPO # SPACE(4)
           If !mulpergru()         //Verifica se os produtos que fazem parte dos grupos digitados
             Return(.F.)          // no multiline possuem permissao para desconto 
           Endif
          Endif
	  	  dbSelectarea("QTDEBRIN")
		  If lastrec() > 0    // Verifica se ja foram digitadas as quantidades
		     MVERQTBR()               
             ELSE     //SE OS ARQUIVOS SAO IGUAIS SOMENTE CARREGA OS DADOS
		     MZERQTBR()
          ENDIF
        ENDIF
Endif

If lCarBrin   
	nMax := nTamAcols := Len(acols)
	@ 210,252   To 449,745 Dialog odlg1 Title OemtoAnsi(STR029)      //CADASTRO DE BRINDES
	If lRotina == "I"
	    @ 5,1  TO 99,246 MULTILINE MODIFY VALID .T. Object oMulti
   Else
   	 @ 5,1  TO 99,246 MULTILINE Object oMulti
	Endif
	@ 103,155  BmpButton Type 1 Action LINBRIND() 
	@ 103,195  BmpButton Type 2 Action (ODLG1:end(),cZera:= "S")
	omulti:nmax:=nTamacols
	Activate   Dialog odlg1  
EndIf

If lrotina <> "I"
   Return
Endif   

DbSelectarea("QTDEBRIN")
ZAP
For cnt:= 1 to Len(aCols)
    If aCols[Cnt,Len(aHeader)+1] == .F.  .and. !empty(aCols[1,1]).and.cZera == "N"  
       dbSelectArea("SB1")
       dbSetOrder(1)
       dbSeek(xFilial() + ACols[cnt,4]) 
       DbSelectarea("QTDEBRIN")
       Reclock("QTDEBRIN",.T.)
       QTDEBRIN->PB3_PROMO := cPromo
       QTDEBRIN->PB3_PRODPR:= ACols[cnt,1]
       QTDEBRIN->PB3_DESCPR:= ACols[cnt,2]       
       QTDEBRIN->PB3_QTDEPR:= ACols[cnt,3]
       QTDEBRIN->PB3_PRODBR:= ACols[cnt,4]
       QTDEBRIN->PB3_DESCBR:= SB1->B1_DESC
       QTDEBRIN->PB3_QTDEBR:= ACols[cnt,6]
       QTDEBRIN->PB3_DEPR  := cPROD1
       QTDEBRIN->PB3_ATEPR := cPROD2
       QTDEBRIN->PB3_DEGR  := cGrupo1
       QTDEBRIN->PB3_ATEGR := cGrupo2
       MsUnlock()
    Endif
Next
RETURN
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuncao    ณ          บ Autor ณ MARCOS QUEBRALHA   บ Data ณ  31/07/00   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Funcoes usadas para validacao dos GETS                     บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ KODAK                                                      บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
//VALIDACAO DE CODIGO DO CLIENTE
Static function CCLI1()

If empty(cCli1) 
   cLoja1:=space(2)
   Return(.T.)
Endif

If ExistCpo("SA1")
//   cLoja1:= SA1->A1_LOJA  //"01"   
   Return(.T.)
ELSE
   Return(.F.)
Endif
**********************  
Static function CCLI2()

If ccli2 < ccli1
   Return(.F.)
Endif    

If ccli2 == "ZZZZZZ"      
   cLoja2:="ZZ"
   lEntrcla := .F.   
   Return(.T.)
Endif   

IF !Empty(AllTrim(cCli2)) 
	If ExistCpo("SA1")
	//   cLoja2:= SA1->A1_LOJA  //"01"      
	   lEntrcla:= .F.
	   Return(.T.)
	else
	   Return(.F.)
	Endif
Else	
	dbSelectarea("CLI")      
	IF lastrec()> 0
	   cCli1:=space(6)
	   cLoja1:=space(2)
	   cCli2:=space(6)
	   cLoja2:=space(2)
	   Carcli()
	   dbSelectarea("CLI") 
	   If LastRec() > 0
	     lEntrcla:= .F.
	     Else
	     lEntrcla:= .T.      
	   Endif
	   Return(.T.)
	Endif

	IF(Empty(ccli1).and.Empty(ccli2) .and. Empty(cLoja1) )
	   cLoja2:=space(2)   
	   Carcli()
	   dbSelectarea("CLI") 
	   If LastRec() > 0
	     lEntrcla:= .F.
	     Else
	     lEntrcla:= .T.      
	   Endif
	   Return(.T.)
	Endif	
	
   If Empty(cCli2)
	   cLoja2:=space(2)
	   lEntrcla:= .T.      	   
	   Return(.T.)	
	EndIf
EndIf	
Return(.T.)
*********************
Static Function cLoja1()

If !Empty(cCli1)
	DbSelectArea("SA1")
	DbSetOrder(1)
	If DbSeek(xFilial()+cCli1+cLoja1)
		Return(.T.)
	Else
		Return(.F.)	
	EndIf
Else
	Return(.T.)
EndIf
*********************	
Static Function cLoja2()

If !Empty(cCli2) .and. cCli2 <> "ZZZZZZ" .and. cLoja2 <> "ZZ"

   If cCli2+cLoja2 < cCli1+cLoja1
		Return(.F.)   
   EndIf
   
	DbSelectArea("SA1")
	DbSetOrder(1)
	If DbSeek(xFilial()+cCli2+cLoja2)
	   lEntrCla := .F.
		Return(.T.)
	Else
	   lEntrCla := .T.
		Return(.F.)	
	EndIf
EndIf

dbSelectarea("CLI")      
IF lastrec()> 0
   cCli1:=space(6)
   cLoja1:=space(2)
   cCli2:=space(6)
   cLoja2:=space(2)
   Carcli()
   dbSelectarea("CLI") 
   If LastRec() > 0
     lEntrcla:= .F.
     Else
     lEntrcla:= .T.      
   Endif
   Return(.T.)
Endif

IF(Empty(ccli1).and.Empty(ccli2) .and. Empty(cLoja1) .and. Empty(cLoja2) )
   cLoja2:=space(2)   
   Carcli()
   dbSelectarea("CLI") 
   If LastRec() > 0
     lEntrcla:= .F.
     Else
     lEntrcla:= .T.      
   Endif
   Return(.T.)
Endif	

Return(.T.)
*********************
//VALIDACAO DE CLASSE DO CLIENTE
Static function cAtiv1()

If empty(cAtiv1) 
   Return(.T.)
Endif

If ExistCpo("PD3")   
   Return(.T.)
ELSE
   Return(.F.)
Endif

Return(.T.)
***********************
//VALIDACAO DE CLASSE DO CLIENTE
Static function cAtiv2()

dbSelectarea("CLI")      
IF lastrec()> 0
   cAtiv1:=space(5)
   cAtiv2:=space(5)
   CarAtiv()
   dbSelectarea("CLI") 
   If LastRec() > 0
     lEntrcli:= .F.
     Else
     lEntrcli:= .T.      
   Endif
   Return(.T.)
Endif

If cAtiv2 < cAtiv1
   Return(.F.)
Endif    

IF(Empty(cAtiv1).and.Empty(cAtiv2))
   CarAtiv()
   dbSelectarea("CLI") 
   If LastRec() > 0
     lEntrcli:= .F.
     Else
     lEntrcli:= .T.      
   Endif
   Return(.T.)
Endif

If cAtiv2 == "ZZZZZ"      
   lEntrCli:= .F.
   Return(.T.)
Endif   

IF ExistCpo("PD3")      
   lEntrcli:= .F.
   Return(.T.)
else
   Return(.F.)
Endif
***********************
//VALIDACAO DE CODIGO DO PRODUTO
Static function CPROD1()

If empty(cProd1)
   Return(.T.)
Endif

If ExistCpo("SB1")   
   Return(.T.)
ELSE
   Return(.F.)
Endif
***********************   
Static function CPROD2()

dbSelectarea("PROD")
IF lastrec()> 0
   cProd1:=space(15)
   cProd2:=space(15)
   CarProd()
   dbSelectarea("PROD") 
   If LastRec() > 0
     lEntrgru:= .F.
     Else
     lEntrgru:= .T.      
   Endif
   Return(.T.)
Endif

If cProd2 < cProd1
   Return(.F.)
Endif    

IF(Empty(cprod1).and.Empty(cprod2))
   CarProd()
   dbSelectarea("PROD")
   If LASTREC() > 0
     lEntrgru:= .F.
     Else
     lEntrgru:= .T.      
   Endif
   Return(.T.)
Endif

If cProd2 == "ZZZZZZZZZZZZZZZ"      
   lEntrgru:= .F.        
   Return(.T.)
Endif   

IF ExistCpo("SB1")     
   lEntrgru:= .F.
   Return(.T.)
else
   Return(.F.)
Endif

//VALIDACAO DO GRUPO DO PRODUTO
Static function CGRUPO1()

If empty(cgrupo1)
   Return(.T.)
Endif

If ExistCpo("SBM",cGrupo1)   
   dbSelectArea("SB1")
   dbSetOrder(4)
   If !Dbseek(xfilial()+cGrupo1)
            MsgAlert(OemtoAnsi(STR031),OemtoAnsi(STR020))            //Nao existe nenhum produto deste grupo,ATENCAO
	    Return(.F.)
   Endif        
   Return(.T.)
   ELSE
   Return(.F.)
Endif
  
************************
Static function CGRUPO2()

dbSelectarea("PROD")
IF lastrec()> 0
   cgrupo1:=space(4)
   cgrupo2:=space(4)
   CarGrupo()
   dbSelectarea("PROD") 
   If LastRec() > 0
     lEntrProd:= .F.
     Else
     lEntrProd:= .T.      
   Endif
   Return(.T.)
Endif

If cGrupo2 < cGrupo1
   Return(.F.)
Endif    

IF(Empty(cgrupo1).and.Empty(cgrupo2))
   CarGrupo()
   dbSelectarea("PROD")
   If LASTREC() > 0
     lEntrProd:= .F.
     Else
     lEntrProd:= .T.      
   Endif
   Return(.T.)
Endif

If cGrupo2 == "ZZZZ" 
   lEntrProd := .F.
   Return(.T.)
Endif

IF ExistCpo("SBM",cGrupo2)     
   dbSelectArea("SB1")
   dbSetOrder(4)
   If !Dbseek(xfilial()+cGrupo2)
        MsgAlert(OemtoAnsi(STR031),OemtoAnsi(STR020))         //Nao existe nenhum produto deste grupo,ATENCAO
	    Return(.F.)
   Endif        
   Lentrprod:= .F.
   Return(.T.)
else
  Return(.F.)
Endif

//VALIDACAO DAS CONDICOES DE PAGAMENTO
Static function CPGTO()

Local a

If cPgto == space(18)
  Msgalert(OemtoAnsi(STR032),OemtoAnsi(STR020))   //Esta Promocao sera aceita para todas as condicoes de pagamento,ATENCAO
  Return(.T.)
Endif  

For a:= 1 to 18 step 4
  cCondPgto:= Substr(cpgto,a,3)   
  If cCondPgto <> space(3)
    dbSelectarea("SE4")
    DbSetOrder(1)
    If !(dbSeek(xfilial()+cCondPgto))
       Msgalert(OemtoAnsi(STR033),OemtoAnsi(STR020))             //Nao Existe a Condicao de Pagamento: +cCondPgto,ATENCAO
       Return(.F.)
    Endif
  Endif
Next       
    
Return(.T.)

//VALIDACAO DO CODIGO DO VENDEDOR
Static function CVEND()

If alltrim(cVend)=""
   Return(.F.)
Endif   

If alltrim(cVend)== "*"
   cDescVend:=OemtoAnsi(STR067)    //#DEFINE OemtoAnsi(STR067  "Todos" 
   Return(.T.)
Endif

If ExistCpo("SA3")  
   dbSelectarea("SA3") 
   DbSetOrder(1)
   dbSeek(xfilial()+cVend)
   cDescVend:= A3_NOME
   Return(.T.)
ELSE
   Return(.F.)
Endif
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuncao    ณKxNomeCli บ Autor ณ VENDAS CLIENTES    บ Data ณ  31/07/00   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Funcoes usadas como gatilhos, para fazer validacao         บฑฑ
ฑฑบ          ณ quando esta se usando o multiline                          บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ KODAK                                                      บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
// GATILHO PARA MOSTRAR O NOME DO CLIENTE
Function KxNOMECLI()

Local   cArea    := Alias()
Local   cInd     := IndexOrd()
Local   nRec     := Recno()
Local   nPos1    := 0
Local   nPos2    := 0
Local   nPos3    := 0                     

dbSelectArea("PB1") 

nPos1:=aScan(aHeader,{ |x| UPPER(AllTrim(x[2])) == "PB1_CLI"})
nPos2:=aScan(aHeader,{ |x| UPPER(AllTrim(x[2])) == "PB1_LOJA"})
nPos3:=aScan(aHeader,{ |x| UPPER(AllTrim(x[2])) == "PB1_DESCLI"}) 

cCod            := M->PB1_CLI
cLoja           := ACOLS[N,NPOS2] 
aCols[N,nPos3] := Space(40)

dbSelectArea("SA1")
dbSetOrder(1)
dbSeek(xFilial("SA1")+ cCod + cLoja)
aCols[N,nPos3] := SA1->A1_NOME         

dBselectarea(cArea)
dBsetorder(cInd)
dBgoto(nRec)

Return(.T.)  

//FUNCAO CHAMADA NA LOJA DO CLIENTE PARA PREENCHER O NOME
Function KxNOMELoj()

Local   cArea    := Alias()
Local   cInd     := IndexOrd()
Local   nRec     := Recno()
Local   nPos1    := 0
Local   nPos2    := 0
Local   nPos3    := 0                     

dbSelectArea("PB1") 

nPos1:=aScan(aHeader,{ |x| UPPER(AllTrim(x[2])) == "PB1_CLI"})
nPos2:=aScan(aHeader,{ |x| UPPER(AllTrim(x[2])) == "PB1_LOJA"})
nPos3:=aScan(aHeader,{ |x| UPPER(AllTrim(x[2])) == "PB1_DESCLI"}) 

cCod            := ACOLS[N,NPOS1] 
cLoja           := M->PB1_LOJA
aCols[N,nPos3] := Space(40)

dbSelectArea("SA1")
dbSetOrder(1)
dbSeek(xFilial("SA1")+ cCod + cLoja)
aCols[N,nPos3] := SA1->A1_NOME         

dBselectarea(cArea)
dBsetorder(cInd)
dBgoto(nRec)

Return(.T.)  
// GATILHO PARA MOSTRAR A DESCRICAO DA ATIVIDADE
Function DESCATI()

Local   cArea    := Alias()
Local   cInd     := IndexOrd()
Local   nRec     := Recno()
Local   nPos1    := 0
Local   nPos2    := 0
Local   nPos3    := 0                     

dbSelectArea("PB1") 

nPos1:=aScan(aHeader,{ |x| UPPER(AllTrim(x[2])) == "PB1_ATIVID"})
nPos2:=aScan(aHeader,{ |x| UPPER(AllTrim(x[2])) == "PB1_DESCAT"})

cCod            := alltrim( M->PB1_ATIVID)
aCols[N,nPos2] := Space(40)

dbSelectArea("PD3")     
dbSetOrder(1)
dbSeek(xFilial("PD3")+cCod)
aCols[N,nPos2] := PD3->PD3_DESC

dBselectarea(cArea)
dBsetorder(cInd)
dBgoto(nRec)

Return(.T.)  

// GATILHO PARA MOSTRAR O NOME DO PRODUTO
Function PRODPR()

Local   cArea    := Alias()
Local   cInd     := IndexOrd()
Local   nRec     := Recno()
Local   nPos1    := 0
Local   nPos2    := 0
Local   nPos3    := 0                     

dbSelectArea("PB2") 

nPos1:=aScan(aHeader,{ |x| UPPER(AllTrim(x[2])) == "PB2_PROD"})
nPos2:=aScan(aHeader,{ |x| UPPER(AllTrim(x[2])) == "PB2_DESCPR"})

cCod            := M->PB2_PROD
aCols[N,nPos2] := Space(30)

dbSelectArea("SB1")
dbSetOrder(1)
dbSeek(xFilial("SB1")+ cCod)

//If SB1->B1_PERMPRO = "N"
//   MsgAlert(OemtoAnsi(STR034,OemtoAnsi(STR020)               //Este produto nao permite promocao, Verifique o Cadastro de Produtos,ATENCAO
//   Return(.F.)
//Endif   

aCols[N,nPos2] := SB1->B1_DESC
dBselectarea(cArea)
dBsetorder(cInd)
dBgoto(nRec)

Return(.T.)  

// GATILHO PARA MOSTRAR A DESCRICAO DO GRUPO DO PRODUTO
Function GRUPROD()

Local   cArea    := Alias()
Local   cInd     := IndexOrd()
Local   nRec     := Recno()
Local   nPos1    := 0
Local   nPos2    := 0
Local   nPos3    := 0                     

dbSelectArea("PB2") 

nPos1:=aScan(aHeader,{ |x| UPPER(AllTrim(x[2])) == "PB2_GRUPO"})
nPos2:=aScan(aHeader,{ |x| UPPER(AllTrim(x[2])) == "PB2_DESCGR"})

cCod            := alltrim( M->PB2_GRUPO)
aCols[N,nPos2] := Space(15)

dbSelectArea("SBM")     
dbSetOrder(1)
dbSeek(xFilial("SBM")+cCod)
aCols[N,nPos2] := SBM->BM_DESC

dbSelectArea("SB1")
dbSetOrder(4)
If !Dbseek(xfilial()+cCod)
    MsgAlert(OemtoAnsi(STR031),OemtoAnsi(STR020))          // Nao existe nenhum produto deste grupo,ATENCAO
    Return(.F.)
Endif        

dBselectarea(cArea)
dBsetorder(cInd)
dBgoto(nRec)

Return(.T.)  

// GATILHO PARA MOSTRAR O NOME DO PRODUTO DE BRINDE
Function PRODBR()

Local   cArea    := Alias()
Local   cInd     := IndexOrd()
Local   nRec     := Recno()
Local   nPos1    := 0
Local   nPos2    := 0
Local   nPos3    := 0                     

dbSelectArea("PB3") 

nPos1:=aScan(aHeader,{ |x| UPPER(AllTrim(x[2])) == "PB3_PRODBR"})
nPos2:=aScan(aHeader,{ |x| UPPER(AllTrim(x[2])) == "PB3_DESCBR"})

cCod            := M->PB3_PRODBR
aCols[N,nPos2] := Space(30)

dbSelectArea("SB1")
dbSetOrder(1)
dbSeek(xFilial("SB1")+ cCod)
aCols[N,nPos2] := SB1->B1_DESC

dBselectarea(cArea)
dBsetorder(cInd)
dBgoto(nRec)

Return(.T.)  

// GATILHO PARA CONSISTIR O VALOR UNITARIO
Function VLUNIT()

Local   cArea    := Alias()
Local   cInd     := IndexOrd()
Local   nRec     := Recno()
Local   nPos1    := 0
Local   nPos2    := 0
Local   nPos3    := 0                     

dbSelectArea("PB3") 

nPos1:=aScan(aHeader,{ |x| UPPER(AllTrim(x[2])) == "PB3_PRODPR"})
nPos2:=aScan(aHeader,{ |x| UPPER(AllTrim(x[2])) == "PB3_VLUNIT"})
nPos3:=aScan(aHeader,{ |x| UPPER(AllTrim(x[2])) == "PB3_DESCON"})

If aCols[n,npos3] <> 0    // Se ja foi digitado deconto, nao entra com valor unitario
   Return(.F.)
Endif   

cCod            := ACols[n,npos1]

dbSelectArea("SB2")
dbSetOrder(1)
dbSeek(xFilial("SB2")+ cCod)
If M->PB3_VLUNIT > 0
   If M->PB3_VLUNIT < SB2->B2_CM1
     MsgAlert(OemtoAnsi(STR035),OemtoAnsi(STR020))               //Valor Unitario menor que o preco de custo do produto,ATENCAO 
     Return(.F.)
   Endif
Endif
dBselectarea(cArea)
dBsetorder(cInd)
dBgoto(nRec)

Return(.T.)  

// GATILHO PARA CONSISTIR O DESCONTO
Function DESCON()

Local   cArea    := Alias()
Local   cInd     := IndexOrd()
Local   nRec     := Recno()
Local   nPos1    := 0
Local   nPos2    := 0
Local   nPos3    := 0                     

dbSelectArea("PB3") 

nPos1:=aScan(aHeader,{ |x| UPPER(AllTrim(x[2])) == "PB3_PRODPR"})
nPos2:=aScan(aHeader,{ |x| UPPER(AllTrim(x[2])) == "PB3_DESCON"})
nPos3:=aScan(aHeader,{ |x| UPPER(AllTrim(x[2])) == "PB3_VLUNIT"})

If aCols[n,npos3] <> 0    // Se ja foi digitado valor unitario, nao entra com desconto
   Return(.F.)
Endif   

cCod            := aCols[n,npos1]

dbSelectArea("SB1")
dbSetOrder(1)
dbSeek(xFilial("SB1")+ cCod)
If M->PB3_DESCON > SB1->B1_DESCMAX .And. SB1->B1_DESCMAX <> 0   
    MsgAlert(OemtoAnsi(STR036),OemtoAnsi(STR020))              //Desconto maior do que o permitido,ATENCAO 
    Return(.F.)
ElseIf M->PB3_DESCON > 100
    MsgAlert(OemToAnsi(STR068),OemToAnsi(STR020))    
    Return(.F.)
Endif

dBselectarea(cArea)
dBsetorder(cInd)
dBgoto(nRec)

Return(.T.)  



//VERIFICA SE EXISTE AS QUANTIDADES DIGITADAS
STATIC FUNCTION LINQTDE()

Local cnt  

For cnt:= 1 to Len(aCols)
   If acols[cnt,3] == 0
      Msgalert(OemtoAnsi(STR037),OemtoAnsi(STR020))                 //Faltam quantidades para serem digitadas,ATENCAO
      Return(.F.)
   Endif  
   If acols[cnt,4] == 0 .AND. acols[cnt,5] == 0
      Msgalert(OemtoAnsi(STR038),OemtoAnsi(STR020))                //Faltam valores para serem digitados,ATENCAO
      Return(.F.)
   Endif  
Next      
CLose(odlg1)
cZera:= "N"
Return(.T.)    

//VERIFICA SE EXISTE AS QUANTIDADES E PRODUTOS DE BRINDES
STATIC FUNCTION LINBRIND()

Local cnt

For cnt:= 1 to Len(aCols)
   If acols[cnt,3] == 0
      Msgalert(OemtoAnsi(STR037),OemtoAnsi(STR020))           //Faltam quantidades para serem digitadas,ATENCAO
      Return(.F.)
   Endif  
   If acols[cnt,4] == SPACE(15) 
      Msgalert(OemtoAnsi(STR039),OemtoAnsi(STR020))          //Faltam Produtos de Brindes para serem digitados,ATENCAO
      Return(.F.)
   Endif  
   If acols[cnt,6] == 0
      Msgalert(OemtoAnsi(STR040),OemtoAnsi(STR020))          //Faltam quantidades de brindes para serem digitadas,ATENCAO
      Return(.F.)
   Endif  

Next      
CLose(odlg1)
cZera:= "N"
Return(.T.)    
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuncao    ณ FCHTMP   บ Autor ณ MARCOS QUEBRALHA   บ Data ณ  31/07/00   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Esta funcao Fecha e apaga todos os arquivos temporarios    บฑฑ
ฑฑบ          ณ utilizados pelo sistema                                    บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ KODAK                                                      บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function FCHTMP()

dbSelectarea("CLI")
dbclosearea()
Ferase(ctmpcli+"DBF")

dbSelectarea("PROD")
dbclosearea()
Ferase(ctmpprod+"DBF")

dbSelectarea("QTDEBRIN")
dbclosearea()
Ferase(ctmpqtbr+"DBF")

Return(.T.)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuncao    ณ CARDADOS บ Autor ณ MARCOS QUEBRALHA   บ Data ณ  31/07/00   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Esta funcao e utilizada para alteracao/exclusao/consulta   บฑฑ
ฑฑบ          ณ Carrega todos os Gets e Multilines                         บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ KODAK                                                      บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
STATIC FUNCTION CARDADOS()

dbSelectarea("PA9")
DbSetOrder(1)
dbSeek(XFILIAL()+cPromo)
Reclock("PA9",.F.)
cPromo  := PA9_Promo 
cDescri := PA9_Descri
cCli1   := PA9_cli1   
cCli2   := PA9_cli2  
cloja1  := PA9_loja1 
cloja2  := PA9_loja2 
//cClass  := PA9_class 
cAtiv1  := PA9_ativ1
cAtiv2  := PA9_ativ2
cProd1  := PA9_Prod1 
cProd2  := PA9_Prod2 
cGrupo1 := PA9_grupo1 
cGrupo2 := PA9_grupo2
//cPgto   := PA9_pgto  
cValid1 := PA9_Data1 
cValid2 := PA9_Data2  
cFil1   := PA9_Fil1
cFil2   := PA9_Fil2


//		#DEFINE OemtoAnsi(STR004  "VENDA BALCAO"
//		#DEFINE OemtoAnsi(STR005  "VENDA RAPIDA"
//		#DEFINE OemtoAnsi(STR006  "AMBAS"

Do case
   case PA9_tipo == "A"
       nList := OemtoAnsi(STR004)   	
   case PA9_tipo == "V"
       nList := OemtoAnsi(STR005)	
   case PA9_tipo == "T"
       nList := OemtoAnsi(STR006)
Endcase         

cVend   := PA9_Vend   
dbSelectarea("SA3") 
DbSetOrder(1)
dbSeek(xfilial()+cVend)
cDescVend:= A3_NOME
IF alltrim(cVend)== OemtoAnsi(STR067)    //#DEFINE OemtoAnsi(STR067  "Todos" 
   CVend:= "*"
   cDescVend:= OemtoAnsi(STR067)    //#DEFINE OemtoAnsi(STR067  "Todos"
Endif   

//Carrega arquivo para arquivo temporario de clientes
DbSelectarea("PB1")
dbSetorder(1)
dbSeek(xfilial()+cPromo)
   While PB1_PROMO == cPromo
       Dbselectarea("CLI") 
       Reclock("CLI",.T.)
       PB1_PROMO    := PB1->PB1_PROMO
       PB1_LOJA     := PB1->PB1_LOJA
       PB1_CLI      := PB1->PB1_CLI
       PB1_ATIVID   := PB1->PB1_ATIVID
       PB1_DESCAT   := PB1->PB1_DESCAT
       Msunlock()
       dbSelectarea("PB1")
       dbSkip()
   Enddo          
       Dbselectarea("CLI") 
       dbGotop()
       If PB1_CLI # SPACE(6) 
          lCli:= .T.
          Else
          lCli:= .F.
       Endif   

//Carrega arquivo temporario de Produtos
DbSelectarea("PB2")
dbSetorder(1)
dbSeek(xfilial()+cPromo)
   While PB2_PROMO == cPromo
       Dbselectarea("PROD") 
       Reclock("PROD",.T.)
       PB2_PROMO    := PB2->PB2_PROMO
       PB2_PROD     := PB2->PB2_PROD
       PB2_GRUPO    := PB2->PB2_GRUPO
       Msunlock()
       dbSelectarea("PB2")
       dbSkip()
   Enddo          
       Dbselectarea("PROD") 
       dbGotop()
       If PB2_PROD # SPACE(15) 
          lProd:= .T.
          Else
          lProd:= .F.
       Endif   

//Carrega arquivo temporario de Quantidade e Brindes
DbSelectarea("PB3")
dbSetorder(1)
dbSeek(xfilial()+cPromo)
   While PB3_PROMO == cPromo
       Dbselectarea("QTDEBRIN") 
       Reclock("QTDEBRIN",.T.)
       PB3_PROMO    := PB3->PB3_PROMO
       PB3_PRODPR   := PB3->PB3_PRODPR
       PB3_QTDEPR   := PB3->PB3_QTDEPR
       PB3_VLUNIT   := PB3->PB3_VLUNIT
       PB3_DESCON   := PB3->PB3_DESCON
       PB3_QTDEBR   := PB3->PB3_QTDEBR
       PB3_PRODBR   := PB3->PB3_PRODBR
       PB3_DESCBR   := PB3->PB3_DESCBR
       Msunlock()
       dbSelectarea("PB3")
       dbSkip()
   Enddo          

Return(.T.)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuncao    ณ EXCLPROM บ Autor ณ MARCOS QUEBRALHA   บ Data ณ  31/07/00   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Esta funcao  Exclui a promocao escolhida pelo usuario      บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ KODAK                                                      บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
STATIC FUNCTION EXCLPROM

dbSelectarea("PA9")
DbSetOrder(1)
dbSeek(xfilial()+cPromo)
If reclock("PA9") 
   dbDelete()
   Msunlock()
Endif   
     
DbSelectarea("PB1")
dbSetorder(1)
dbSeek(xfilial()+cPromo)
While PB1_PROMO == cPromo
       If Reclock("PB1",.F.)
          dbDelete()
          Msunlock()
       Endif
       dbSelectarea("PB1")
       dbSkip()
Enddo          

DbSelectarea("PB2")
dbSetorder(1)
dbSeek(xfilial()+cPromo)
While PB2_PROMO == cPromo
       If Reclock("PB2",.F.)
          dbDelete()
          Msunlock()
       endif
       dbSelectarea("PB2")
       dbSkip()
Enddo          

DbSelectarea("PB3")
dbSetorder(1)
dbSeek(xfilial()+cPromo)
While PB3_PROMO == cPromo
       If Reclock("PB3",.F.)
          dbDelete()
          Msunlock()
       Endif
       dbSelectarea("PB3")
       dbSkip()
Enddo          
 
DbSelectarea("PB3")
dbSetorder(1)
dbSeek(xfilial()+cPromo)
While PB3_PROMO == cPromo
       If Reclock("PB3",.F.)
          dbDelete()
          Msunlock()
       Endif
       dbSelectarea("PB3")
       dbSkip()
Enddo          

Return(.T.)

// ESTA FUNCAO VERIFICA SE O PRODUTO PERMITE PROMOCAO, QUANDO DIGITADO POR (DE ATE)
STATIC FUNCTION CAMPERPRO
Local aArea := GetArea()  
dbSelectarea("SB1")
dbSetorder(1)
dbSeek(XFILIAL()+cProd1)
If cProd1 == space(15)
   dbgotop()
Endif   
Do While b1_cod <= cProd2 .and. !eof()

//    If b1_permpro == "N"
//       Msgalert(OemtoAnsi(STR041,OemtoAnsi(STR020)               //Produto nao permite promocao: +B1_COD,ATENCAO
//       Return(.F.)
//    Endif

    dbSkip()
Enddo
RestArea(aArea)  
Return(.T.)     
	     
// ESTA FUNCAO VERIFICA SE O PRODUTO DENTRO DO GRUPO PERMITE PROMOCAO, QUANDO DIGITADO POR (DE ATE)
STATIC FUNCTION CAMPERGRU
Local aArea := GetArea()  
dbSelectarea("SB1")
dbSetorder(4)
dbSeek(XFILIAL()+cgrupo1)
If cgrupo1 == space(4)
   dbgotop()
Endif   
Do While b1_grupo <= cgrupo2 .and. !eof()

//    If b1_permpro == "N"
//       Msgalert(OemtoAnsi(STR041,OemtoAnsi(STR020)            //Produto nao permite promocao: +B1_COD,ATENCAO
//       Return(.F.)
//    Endif

    dbSkip()
Enddo
RestArea(aArea)  
Return(.T.)     

// ESTA FUNCAO VERIFICA SE O PRODUTO PERMITE PROMOCAO, QUANDO DIGITADO POR MULTILINE
STATIC FUNCTION MULPERPRO

dbSelectarea("PROD")
dbgotop()
While !eof()
  dbSelectarea("SB1")
  dbSetorder(1)
  Dbseek(xfilial()+PROD->PB2_PROD)

//  If b1_permpro == "N"
//      Msgalert(OemtoAnsi(STR041,OemtoAnsi(STR020)          //Produto nao permite promocao: +B1_COD,ATENCAO
//      Return(.F.)
//  Endif 

  dbSelectarea("PROD")
  dbSkip()
Enddo

Return(.T.)     
	     
// ESTA FUNCAO VERIFICA SE O PRODUTO DENTRO DO GRUPO PERMITE PROMOCAO, QUANDO DIGITADO POR (DE ATE)
STATIC FUNCTION MULPERGRU

dbSelectarea("PROD")
dbgotop()
While !eof()
        dbSelectarea("SB1")
        dbSetorder(4)
        dbSeek(XFILIAL()+PROD->PB2_GRUPO)
        While b1_grupo == prod->pb2_grupo

//           If b1_permpro == "N"
//              Msgalert(OemtoAnsi(STR041,OemtoAnsi(STR020)            //Produto nao permite promocao: +B1_COD,ATENCAO
//              Return(.F.)
//           Endif 

           dbSelectarea("SB1")
           dbSkip()
        Enddo
        dbSelectarea("PROD")
        dbSkip()
Enddo
Return(.T.)

// Esta funcao carrega as informacoes automaticamente quando ja existem dados no arquivo 
// de quantidades, somente no caso de digitacao em multiline
STATIC FUNCTION MVERQTPR

    DBSELECTAREA("QTDEBRIN")
    dbGotop()
    aCols:= {}
	            
    cnt:= 1 
    While !eof()
          AADD(aCols,Array(Len(aHeader)+1))
          nLin:= Len(aCols)
          aCols[nLin,Len(aHeader)+1] := .F.
          aCols[cnt,1] := QTDEBRIN->PB3_PRODPR
          dbSelectArea("SB1")
          dbSetOrder(1)
          dbSeek(xFilial("SB1")+ aCols[cnt,1])
	       aCols[cnt,2] := SB1->B1_DESC
          aCols[cnt,3] := QTDEBRIN->PB3_QTDEPR
          aCols[cnt,4] := QTDEBRIN->PB3_VLUNIT
          aCols[cnt,5] := QTDEBRIN->PB3_DESCON
          DBSELECTAREA("QTDEBRIN")
          DBSKIP()
          cnt++
	ENDDO
			       
Return(.T.)

// Esta funcao zera o arquivo de quantidades e carrega as informacoes automaticamente
// por produto ou grupo somente no caso de digitacao em multiline
STATIC FUNCTION MZERQTPR

    ACOLS:= {}
    dbSelectarea("QTDEBRIN")
    ZAP
    dbSelectarea("PROD")
    dbGotop()
    If PB2_PROD # SPACE(15)
        dbselectarea("PROD")
        CNT:=1
        While !eof()            
            AADD(aCols,Array(Len(aHeader)+1))
            nLin:= Len(aCols)
            aCols[nLin,Len(aHeader)+1] := .F.
            aCols[cnt,1] := PROD->PB2_PROD
            dbSelectArea("SB1")
            dbSetOrder(1)
            dbSeek(xFilial("SB1")+ aCols[cnt,1])
            aCols[cnt,2] := SB1->B1_DESC          
            aCols[cnt,3] := nQuant   
            aCols[cnt,4] := nVlrUni  
            cProCod := SB1->B1_COD
            lRet := ValDesc(cProCod,nDesc)    //Verifica desconto
            If !lRet
               MsgAlert(OemToAnsi(STR062)+cProCod,OemToAnsi(STR020))
              				//"Desconto maior que o permitido para o produto : "+cProCod,"Atencao!"
               Return
            EndIf
            aCols[cnt,5] := nDesc    
            DBSELECTAREA("PROD")
            dbSkip()
            cnt++
        Enddo
     Endif   
	  
     If PB2_GRUPO # SPACE(4)
         dbselectarea("PROD")
         CNT:=1
         While !eof()            
             dbSelectarea("SB1")
             dbSETORDER(4) 
             dbSeek(xfilial()+PROD->PB2_GRUPO)
             do While b1_grupo == prod->pb2_grupo .And. !Eof()    
	              AADD(aCols,Array(Len(aHeader)+1))
	              nLin:= Len(aCols)
	              aCols[nLin,Len(aHeader)+1] := .F.
                 aCols[cnt,1] := SB1->B1_COD
                 aCols[cnt,2] := SB1->B1_DESC    
                 aCols[cnt,3] := nQuant   
                 aCols[cnt,4] := nVlrUni  
                 cProCod := SB1->B1_COD
                 lRet := ValDesc(cProCod,nDesc)    //Verifica desconto
                 If !lRet
                    MsgAlert(OemToAnsi(STR062)+cProCod,OemToAnsi(STR020))
                    				//"Desconto maior que o permitido para o produto : "+cProCod,"Atencao!"
                    Return
                 EndIf
                 aCols[cnt,5] := nDesc    
                 DBSELECTAREA("SB1")
                 dbSkip()
                 cnt++
             Enddo
             DBSELECTAREA("PROD")
             DBSKIP()
        ENDDO
     Endif   
	
RETURN(.T.)		    

// Esta funcao carrega as informacoes automaticamente quando ja existem dados no arquivo 
// de brindes, somente no caso de digitacao em multiline
STATIC FUNCTION MVERQTBR

    DBSELECTAREA("QTDEBRIN")
    dbGotop()
    aCols:= {}
  	cnt:= 1 
    While !eof()
         AADD(aCols,Array(Len(aHeader)+1))
         nLin:= Len(aCols)
         aCols[nLin,Len(aHeader)+1] := .F.
         aCols[cnt,1] := QTDEBRIN->PB3_PRODPR
         dbSelectArea("SB1")
         dbSetOrder(1)
         dbSeek(xFilial("SB1")+ aCols[cnt,1])
	      aCols[cnt,2] := SB1->B1_DESC
       	aCols[cnt,3] := QTDEBRIN->PB3_QTDEPR
   	   aCols[cnt,4] := QTDEBRIN->PB3_PRODBR
   	   dbSelectArea("SB1")
   	   dbSetOrder(1)
   	   dbSeek(xFilial("SB1")+ aCols[cnt,4])
  	      aCols[cnt,5] := SB1->B1_DESC
   	   aCols[cnt,6] := QTDEBRIN->PB3_QTDEBR
         DBSELECTAREA("QTDEBRIN")
         DBSKIP()
         cnt++
	ENDDO
			       
Return(.T.)

// Esta funcao zera o arquivo de brindes e carrega as informacoes automaticamente
// por produto ou grupo somente no caso de digitacao em multiline
STATIC FUNCTION MZERQTBR

    ACOLS:= {}
    dbSelectarea("QTDEBRIN")
    ZAP
    dbSelectarea("PROD")
    dbGotop()
    If PB2_PROD # SPACE(15)
        dbselectarea("PROD")
        CNT:=1
        While !eof()            
            AADD(aCols,Array(Len(aHeader)+1))
            nLin:= Len(aCols)
            aCols[nLin,Len(aHeader)+1] := .F.
            aCols[cnt,1] := PROD->PB2_PROD
            dbSelectArea("SB1")
            dbSetOrder(1)
            dbSeek(xFilial("SB1")+ aCols[cnt,1])
            aCols[cnt,2] := SB1->B1_DESC      
            aCols[cnt,3] := nQuant     
            aCols[cnt,4] := cProd      
            aCols[cnt,5] := cDescProd  
            aCols[cnt,6] := nQtdBrin   
            DBSELECTAREA("PROD")
            dbSkip()
            cnt++
       Enddo
    Endif   
	  
	If PB2_GRUPO # SPACE(4)
        dbselectarea("PROD")
        CNT:=1
        While !eof()            
            dbSelectarea("SB1")
            dbSETORDER(4) 
            dbSeek(xfilial()+PROD->PB2_GRUPO)
            do While b1_grupo == prod->pb2_grupo .And. !Eof()  
	            AADD(aCols,Array(Len(aHeader)+1))
	            nLin:= Len(aCols)
	            aCols[nLin,Len(aHeader)+1] := .F.
	            aCols[cnt,1] := SB1->B1_COD
	            aCols[cnt,2] := SB1->B1_DESC  
     	         aCols[cnt,3] := nQuant     
	            aCols[cnt,4] := cProd		 
		         aCols[cnt,5] := cDescProd	 
		         aCols[cnt,6] := nQtdBrin   
               DBSELECTAREA("SB1")
	            dbSkip()
               cnt++
	         Enddo
            DBSELECTAREA("PROD")
            DBSKIP()
            ENDDO
        Endif   
RETURN(.T.)		    
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuncao    ณ CHECKINF บ Autor ณ MARCOS QUEBRALHA   บ Data ณ  31/07/00   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Esta funcao checa todas as informacoes antes de gravar     บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ KODAK                                                      บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
STATIC FUNCTION CHECKINF
Local aArea := GetArea()
  
  If Empty(cDescri)
      MsgAlert(STR042,STR020)         //Falta a descricao da promocao,ATENCAO   
      return(.F.)
  Endif
  
  If Empty(cVend)
     MsgAlert(STR065,STR020)         //Faltam informacoes referentes ao vendedor,ATENCAO
     Return(.F.)
  EndIf
  
  If Empty(cFil1) .And. Empty(cFil2)
	  MsgAlert(STR066,STR020)         //Faltam informacoes referentes a Filial de/Ate,ATENCAO
     Return(.F.)  
  EndIf
  
  If empty(cCli1) .and. empty(cCli2) .and. empty(cAtiv1) .and. empty(cAtiv2)
      dbSelectarea("CLI")
      If lastrec()==0  
           MsgAlert(STR043,STR020)             //Faltam informacoes referentes ao cliente,ATENCAO
           Return(.F.)
      Endif
  Endif    
  
  If Empty(cLoja2) .And. Empty(cAtiv1) .And. Empty(cAtiv2)
      dbSelectarea("CLI")
      If lastrec()==0  
         MsgAlert(STR043,STR020)             //Faltam informacoes referentes ao cliente,ATENCAO
         Return(.F.)
      Endif
  EndIf

  If Empty(cLoja1) .And. !Empty(cCli1)
      dbSelectarea("CLI")
      If lastrec()==0  
         MsgAlert(STR043,STR020)             //Faltam informacoes referentes ao cliente,ATENCAO
         Return(.F.)
      Endif
  EndIf 
  
  If !Empty(cCli1) .And. !Empty(cLoja1)
     DbSelectArea("SA1")
     DbSetOrder(1)
     If !DbSeek(xFilial("SA1")+cCli1+cLoja1)
        MsgAlert(STR043,STR020)             //Faltam informacoes referentes ao cliente,ATENCAO
        Return(.F.)     
     EndIf
  EndIf
  
  If !Empty(cCli2) .And. !Empty(cLoja2) .And. Upper(cCli2) <> "ZZZZZZ" .And. Upper(cLoja2) <> "ZZ"
     DbSelectArea("SA1")
     DbSetOrder(1)
     If !DbSeek(xFilial("SA1")+cCli2+cLoja2)
        MsgAlert(STR043,STR020)             //Faltam informacoes referentes ao cliente,ATENCAO
        Return(.F.)     
     EndIf
  EndIf  
  
  If empty(cProd1) .and. empty(cProd2) .and. empty(cGrupo1) .and. empty(cGrupo2)
      dbSelectarea("PROD")
      If lastrec()==0  
           MsgAlert(STR044,STR020)            //Faltam informacoes referentes ao produto,ATENCAO
           Return(.F.)
      Endif
  Endif    

  If empty(cValid1) .or. empty(cValid2)
        MsgAlert(STR045,STR020)               //Faltam informacoes referentes a data de validade das promocoes,ATENCAO
      Return(.F.)
  Endif
  
  If !(cValid2 >= cValid1) .and. !(cValid2 >= dDatabase)
  		MsgAlert(STR070,STR020)	//"Data final da promocao invalida!"
  		Return(.F.)
  EndIf
  
 dbSelectarea("QTDEBRIN")
 If lastrec()==0  
     MsgAlert(STR046,STR020)               //Faltam informacoes referentes as quantidades/brindes,ATENCAO
     Return(.F.)
 Endif
 
RestArea(aArea)      
Return(.T.)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuncao    ณQtdComum  บ Autor ณ Ronaldo Ricardo    บ Data ณ  04/09/00   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Esta funcao verifica se o usuario utilizara a mesma	     บฑฑ
ฑฑบ          ณ quantidade, o mesmo desconto ou mesmo valor p/ os produtos.บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ KODAK                                                      บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function QtdComum()   

Local aDados := {}, nQtde := 0 , nDsc := 0 , nUni := 0 ,lQuan := .T.
Local nOpDlg2 := 2

If lRotina == "I"
	If MsgYesNo(OemToAnsi(STR049),OemToAnsi(STR020))
					//"Deseja informar as quantidades em comum para os produtos ?","Atencao!"
					
		@ 199,207 To 369,636 Dialog oDlg2 Title OemToAnsi(STR050)  //"Quantidades em Comum"
	
		@ 12,12 Say OemToAnsi(STR051) Size 116,8  //"Informe a quantidade comum para os produtos:"
		@ 29,12 Say OemToAnsi(STR052) Size 64,8   //"Desconto:"
		@ 49,12 Say OemToAnsi(STR053) Size 74,8   //"Valor Unitario:"
	
		@ 11,136 Get nQtde    Valid nQtde   >  0 Picture "@E 99999.99" Size 45,10
		@ 28,136 Get nDsc     Valid nDsc    < 100 .And. nDsc >= 0 When nUni  <= 0 Picture "@E 99.99"   Size 45,10 
		@ 47,136 Get nUni     Valid nUni    >=  0  When  nDsc    <= 0   Picture "@E 99999.99" Size 45,10
	
		@ 67,124 BmpButton Type 1 Action (oDlg2:End(),nOpDlg2 := 1)
		@ 67,165 BmpButton Type 2 Action (oDlg2:End(),nOpDlg2 := 2)
		
		Activate Dialog oDlg2

	 	If nOpDlg2 == 1	
			If MsgYesNo(OemToAnsi(STR054),OemToAnsi(STR020))
							//"Deseja visualizar os dados dos produtos ?","Atencao!"
  				lQuan := .T.
			Else
   			lQuan := .F.
  				cZera := "N"
			EndIf
  			dbSelectarea("QTDEBRIN")
  			dbGotop()
  			If lastrec() > 0  
  				Zap
  			EndIf	
  	 	Else
  	   	nQtde  := nQuant
	   	nDsc   := nDesc
		   nUni   := nVlrUni
		   lQuan  := .T.
		EndIf	
	EndIf
	Aadd(aDados,{nQtde,nDsc,nUni,lQuan})
EndIf

Return(aDados)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuncao    ณQtdBrinde บ Autor ณ Ronaldo Ricardo    บ Data ณ  04/09/00   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Esta funcao verifica se o usuario utilizara a mesma	     บฑฑ
ฑฑบ          ณ quantidade e os mesmos brindes para os produtos.			  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ KODAK                                                      บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function QtdBrinde()   

Private aDados := {}, nQtde := 0 , cPro := Space(15) , cDescr := Space(30)
Private nQtBr  := 0 , lQuan := .T.,nOpDlg3 := 2

If lRotina == "I"
	If MsgYesNo(OemToAnsi(STR055),OemToAnsi(STR020))
		//"Deseja informar o Brinde em comum para os produtos ?","Atencao!"
		//#DEFINE STR069  "Brindes em Comum"
			
		@ 132,177 To 395,658 Dialog oDlg3 Title OemToAnsi(STR069)
		
		@ 15,15 Say OemToAnsi(STR056) Size 119,8  //"Informe a quantidade comum para os produtos:"
		@ 36,16 Say OemToAnsi(STR057) Size 67,8   //"Brinde:"
		@ 58,14 Say OemToAnsi(STR058) Size 65,8   //"Descricao:"
		@ 85,14 Say OemToAnsi(STR059) Size 60,8   //"Quantidade do Brinde:"
		
		@ 14,145 Get nQtde 		Valid nQtde > 0 Picture "@E 99999.99" Size 40,10
		@ 35,145 Get cPro 		Picture "@!" F3 "SB1" Valid DescProd(cPro) Size 40,10
		@ 57,145 Get cDescr	   When .F. Size 95,10 Object oPro
		@ 84,145 Get nQtBr		Valid nQtBr > 0 Picture "@E 99999.99" Size 40,10
		
		@ 111,145 BmpButton Type 1 Action (oDlg3:End(),nOpDlg3 := 1)
		@ 111,188 BmpButton Type 2 Action (oDlg3:End(),nOpDlg3 := 2)
		
		Activate Dialog oDlg3
		
	 	If nOpDlg3 == 1	
			If MsgYesNo(OemToAnsi(STR054),OemToAnsi(STR020))
							//"Deseja visualizar os dados dos produtos ?","Atencao!"
  				lQuan := .T.
			Else
   			lQuan := .F.
  				cZera := "N"
			EndIf
  			dbSelectarea("QTDEBRIN")
  			dbGotop()
  			If lastrec() > 0        
  				Zap
  			EndIf	
  	 	Else
  	   	nQtde  := nQuant
	   	cPro   := cProd
		   cDescr := cDescProd
		   nQtBr  := nQtdBrin
		   lQuan  := .T.
		EndIf	
	EndIf
	Aadd(aDados,{nQtde,cPro,cDescr,nQtBr,lQuan})
EndIf

Return(aDados)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuncao    ณDescProd	บ Autor ณ Ronaldo Ricardo    บ Data ณ  04/09/00   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Gatilho para preencher a descricao do produto.			     บฑฑ
ฑฑบ          ณ 																			  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ QtdBrinde()                                                บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function DescProd(cPro)
//Local cPro

DbSelectArea("SB1")
DbSetOrder(1)
If DbSeek(xFilial("SB1") + cPro) 
   cDescr := SB1->B1_DESC
   oPro:Refresh()
   Return(.T.)
Else
   MsgAlert(OemToAnsi(STR060)+CHR(13)+OemToANsi(STR061),OemToAnsi(STR020))
   			//"Nao existe registro relacionado este codigo."+CHR(13)+"Informe um codigo valido.","Atencao!"
   Return(.F.)	   
EndIf

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuncao    ณValDesc	บ Autor ณ Ronaldo Ricardo    บ Data ณ  05/09/00   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Valida percentual de desconto quando for utilizado o 		  บฑฑ
ฑฑบ          ณ desconto comum.														  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ KODAK		                                                  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function ValDesc(cProCod,nDesc)

//Local cProCod,nDesc
Local lRet := .T.,aArea := GetArea()
/*
DbSelectArea("SB1")
DbSetOrder(1)
If DbSeek(xFilial("SB1")+cProCod)
   If nDesc > SB1->B1_DESCMAX .And. SB1->B1_DESCMAX > 0
      lRet := .F.
   EndIf   
EndIf
RestArea(aArea)
*/
Return(lRet)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuncao    ณ				บ Autor ณ 						  บ Data ณ  05/09/00   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Validacao dos multilines de clientes, atividade,produto e  บฑฑ
ฑฑบ          ณ grupos.																	  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ KODAK		                                                  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function aColsAtiv()

Local aArea := GetArea(), nV

If !aCols[N,Len(aHeader)+1]
	If Empty(aCols[N,1])
	   Msgalert(OemToAnsi(STR071),OemtoAnsi(STR020))    // "Nao pode ter linhas em branco !"  ###  ATENCAO 
		RestArea(aArea)
		Return(.F.)
	EndIf

	For nV := 1 to Len(aCols)
		If nV <> N .And. !aCols[nV,Len(aHeader)+1] .And. aCols[nV,1] == M->aCols[N,1]
			MsgAlert(OemToAnsi(STR072),OemtoAnsi(STR020))    // "Nao pode existir itens repetidos !"  ###  ATENCAO 		
			RestArea(aArea)
			Return(.F.)
		EndIf
	Next nV
Endif

RestArea(aArea)

Return(.T.)
************************
Static Function aColsCli()

Local aArea := GetArea(),nV

If !aCols[N,Len(aHeader)+1]

	If Empty(aCols[N,1])
	   MsgAlert(OemToAnsi(STR071),OemtoAnsi(STR020))    // "Nao pode ter linhas em branco !"  ###  ATENCAO 
		RestArea(aArea)
		Return(.F.)
	EndIf

	DbSelectArea("SA1")
	DbSetOrder(1)
	If !DbSeek(xFilial()+aCols[N,1]+aCols[N,2]) 
	   MsgAlert(OemToAnsi(STR073),OemtoAnsi(STR020))    // "Cliente nao existe !"  ###  ATENCAO 
		RestArea(aArea)
		Return(.F.)
	Endif

	For nV := 1 to Len(aCols)
		If nV <> N .And. !aCols[nV,Len(aHeader)+1] .And. aCols[nV,1] == M->aCols[N,1]
			MsgAlert(OemToAnsi(STR072),OemtoAnsi(STR020))    // "Nao pode existir itens repetidos !"  ###  ATENCAO 		
			RestArea(aArea)
			Return(.F.)
		EndIf
	Next nV	
Endif

RestArea(aArea)

Return(.T.)
**************************
Static Function aColsProd()

Local aArea := GetArea(),nV

If !aCols[N,Len(aHeader)+1]
	If Empty(aCols[N,1])
		Msgalert(OemToAnsi(STR071),OemtoAnsi(STR020))    // "Nao pode ter linhas em branco"  ###  ATENCAO
		RestArea(aArea)
		Return(.F.)
	EndIf

	For nV := 1 to Len(aCols)
		If nV <> N .And. !aCols[nV,Len(aHeader)+1] .And. aCols[nV,1] == M->aCols[N,1]
			MsgAlert(OemToAnsi(STR072),OemtoAnsi(STR020))    // "Nao pode existir itens repetidos !"  ###  ATENCAO 		
			RestArea(aArea)
			Return(.F.)
		EndIf
	Next nV	
EndIf

RestArea(aArea)

Return(.T.)
*************************
Static Function aColsGrup()

Local aArea := GetArea(),nV

If !aCols[N,Len(aHeader)+1]
	If Empty(aCols[N,1])
		Msgalert(OemToAnsi(STR071),OemtoAnsi(STR020))    // "Nao pode ter linhas em branco"  ###  ATENCAO
		RestArea(aArea)
		Return(.F.)
	EndIf

	For nV := 1 to Len(aCols)
		If nV <> N .And. !aCols[nV,Len(aHeader)+1] .And. aCols[nV,1] == M->aCols[N,1]
			MsgAlert(OemToAnsi(STR072),OemtoAnsi(STR020))    // "Nao pode existir itens repetidos !"  ###  ATENCAO 		
			RestArea(aArea)
			Return(.F.)
		EndIf
	Next nV	
EndIf

RestArea(aArea)

Return(.T.)