#INCLUDE "HSPAHP02.ch"
#include "protheus.CH"
#include "colors.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณHSPAHP02  บ Autor ณ Rodrigo Xavier     บ Data ณOutubro/2003 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Transferencia de Leitos                                    บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestao Hospitalar                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function HSPAHP02()                 
 //ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
 //ณ Declaracao de Variaveis Locais                                      ณ
 //ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
 Local cIDMaq  := HS_NUMID(2, "C:\") // Retorna o Numero de Serie do Volume do Drive C
 Local cCCuInt := HS_RetCCM(cIdMaq) // Retorna o Centro de Custo que a Maquina esta localizada 
// Local aCampos := {}
// Local cMarca:=GetMark()
 Local aCores  := {{"GAV->GAV_RESERV == 'X'", 'BR_PRETO' }, ;	        
                   {"GAV->GAV_TIPO == '3'", 'BR_VERDE'   }, ;	    
                   {"GAV->GAV_TIPO == '2'", 'BR_AMARELO' }, ;		
                   {"GAV->GAV_TIPO == '1'", 'BR_AZUL'    }, ;	                           
                   {"GAV->GAV_TIPO == '4'", 'BR_VERMELHO'}}
 
 //ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
 //ณ Declaracao de Variaveis Privadas                                    ณ
 //ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
 Private AHEADER   := {}
 Private ACOLS     := {}                   
 Private cCadastro := OemToAnsi(STR0004) //"Transferencia de Leito"
 Private cGbhSexo  := ""
 Private cFiltro   := ""
 Private cAlias    := "GAV"
	Private lRESLEIT		:= (GetNewPar("MV_RESLEIT", "1") == "1")


 aRotina := {{OemtoAnsi(STR0001),"HS_PESQ()"   , 0, 1}, ;  // "Pesquisar"  
             {OemtoAnsi(STR0002),"HSAHP21()"   , 0, 1}, ;  // "Transferir" 
             {OemtoAnsi(STR0003),"HS_LEGP02()", 0, 1}} ;   // "Legenda"   
                   
 //ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
 //ณ Filtra os leitos                                                    ณ
 //ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
 DbSelectArea("GAV")
 cFiltro := " GAV->GAV_REGATE # 'DESATI' .And. GAV->GAV_REGATE # '" + Replicate("Z", Len(GAV->GAV_REGATE)) + "' .And. "
 If !Empty(AllTrim(cCCUInt))
  cFiltro += "!EMPTY(GAV->GAV_REGATE) .AND. GAV_CODCCU $ '" + cCCuInt + "'"
 Else
  cFiltro += "!EMPTY(GAV->GAV_REGATE)"
 EndIf 
 cChave := 'GAV_QUARTO+GAV_LEITO'

 DbSelectArea("GAV")
 DbSetOrder(1)
       
 //ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
 //ณ Ativa o browse                                                      ณ
 //ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
 HS_AtvFilt(cAlias,cFiltro)
 mBrowse(06, 01, 22, 75, "GAV",,,,,, aCores)
 HS_DtvFilt(cAlias)
                                     
Return(Nil)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณHSAHP21   บ Autor ณ Rodrigo Xavier     บ Data ณOutubro/2003 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Rotina para transferir de leito.                           บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestao Hospitalar                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function HSAHP21()

 //ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
 //ณ Definicao das variaveis locais.                                     ณ
 //ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
 Local nOpca := 0, cQuarto := "", cLeito := ""

 //ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
 //ณ Verifica se o leito escolhido esta vazio.                           ณ
 //ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
 If Empty(GAV->GAV_REGATE) .And. Empty(GAV->GAV_OBSERV)
  MsgStop(STR0006,STR0007) //"Este Leito estแ Vazio..."###"Aten็ใo"
  Return .F.
 EndIf	  

 //ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
 //ณ Verifica se o leito escolhido esta amarrado a algum atendimento.    ณ
 //ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
 DbSelectArea("GAD")
 DbSetOrder(1) 
 If !DBSeek(xfilial("GAD") + GAV->GAV_REGATE)
  MsgStop(STR0008, STR0007) //"Este Registro de Atendimento nใo existe no Arquivo de Atendimentos! Informar o Suporte Microsiga!"###"Aten็ใo"
  Return(Nil)
 Else
  M->GAV_REGATE := GAD->GAD_REGATE
  M->GAV_NOMPAC := GAD->GAD_NOME
  M->GAV_CODCCU := GAD->GAD_CCUINT
  M->GAV_QUARTO := GAD->GAD_QUAINT
  M->GAV_LEITO  := GAD->GAD_LEIINT
  dbSelectArea("GBH")
  DbSetOrder(1)
  DbSeek(xFilial("GBH") + GAD->GAD_REGGER)
  cGbhSexo := GBH->GBH_SEXO
 EndIf         
 DbSelectArea("GAV") 
 nRecnoCC := RECNO()          
 
 If GAV->GAV_TIPO == '2'      
  DbSetOrder(2)
  
  DBSeek(xFilial("GAV") + GAV->GAV_REGATE + "X")
  cQuarto := GAV->GAV_QUARTO
  cLeito  := GAV->GAV_LEITO
  
  DbSetOrder(1)
  DbGoTo(nRecNoCC)
 EndIf
 
 M->GAD_REGATE := GAV->GAV_REGATE 
 M->GAD_NOMPAC := GAD->GAD_NOME
 M->GAD_CCUINT := SPACE(09)
 M->GAD_QUAINT := SPACE(03)
 M->GAD_LEIINT := SPACE(03)
 M->GAD_DESCCU := SPACE(30)      
 M->DESCCU     := Space(30)

 CCIR    := SPACE(01)          
 CREGATE := GAV->GAV_REGATE
 CCCUINT := GAV->GAV_CODCCU
 CQUAINT := GAV->GAV_QUARTO
 CLEIINT := GAV->GAV_LEITO       

 M->DESCCU := HS_RDescCC(M->GAV_CODCCU)

 //ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
 //ณ Verifica se o leito escolhido eh centro cirurgico.                  ณ
 //ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
 If GAV->GAV_TIPO == '2' .And. !Empty(cQuarto) .And. !Empty(cLeito)
  If MsgYesNo(STR0009 + AllTrim(M->GAV_NOMPAC) + STR0010 + cQUARTO + STR0011 + cLEITO + STR0012) //"Gostaria de Retornar o Paciente "###" para o Quarto/Local "###" - Leito "###" ?"
   FS_RETPAC(GAD->GAD_REGATE, GAV->GAV_CODCCU, GAV->GAV_QUARTO, GAV->GAV_LEITO)
   Return(.F.)
  EndIf   
 EndIf 
 
 //ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
 //ณ Verifica se o paciente escolhido nao esta no centro cirurgico.      ณ
 //ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
 If GAV->GAV_RESERV == 'X'
  DBSelectArea("GAV")
  DBSetOrder(2)
  If DBSeek(xFilial("GAV") + GAV->GAV_REGATE + "Y")
   MsgStop(STR0028 + ALLTRIM(GAV->GAV_QUARTO) + STR0029 + ALLTRIM(GAV->GAV_LEITO)) //'Este paciente esta no quarto '###' leito '
   Return(.F.)
  EndIf
 EndIf

 DEFINE MSDIALOG oDlg TITLE OemToAnsi(STR0013) From 09, 14 to 23, 93 of oMainWnd //"Transferencia de Leitos"
  DbSelectArea("GAV")
  DbSetOrder(1)
  @ 022, 008 Say OemToAnsi(STR0014) Size 40, 00 PIXEL COLOR CLR_BLUE OF oDlg //"Nro Registro"
  @ 022, 053 MSGet o01 var M->GAV_REGATE Picture "@!" Size 45, 09 PIXEL COLOR CLR_BLACK OF oDlg When .f.
  @ 033,008 Say OemToAnsi(STR0015) Size 40,0 PIXEL COLOR CLR_BLUE OF oDlg //"Nome"
  @ 033,053 MSGet o02 var M->GAV_NOMPAC Picture "@!" Size 130,7 PIXEL COLOR CLR_BLACK OF oDlg When .f.
  @ 044,008 Say OemToAnsi(STR0016) Size 40,0 PIXEL COLOR CLR_BLUE OF oDlg //"Quarto/Local"
  @ 044,053 MSGet o03 var M->GAV_QUARTO Picture "@!" Size 45,9 PIXEL COLOR CLR_BLACK OF oDlg When .f.
  @ 044,167 Say OemToAnsi(STR0017)  Size 40,0 PIXEL COLOR CLR_BLUE OF oDlg //"Leito"
  @ 044,205 MSGet o04 var M->GAV_LEITO Picture "@!" Size 45,9 PIXEL COLOR CLR_BLACK OF oDlg When .f.
  @ 055,008 Say OemToAnsi(STR0018) Size 40,0 PIXEL COLOR CLR_BLUE OF oDlg //"Setor"
  @ 055,053 MSGet o05 var M->GAV_CODCCU Picture "@!" Size 45,9 PIXEL COLOR CLR_BLACK OF oDlg When .f.
  @ 055,167 Say OemToAnsi(STR0019) Size 40,0 PIXEL COLOR CLR_BLUE OF oDlg //"Descr.Setor"
  @ 055,205 MSGet o06 var M->DESCCU Picture "@!" Size 100,7 PIXEL COLOR CLR_BLACK OF oDlg When .f.
  @ 070,009 Say OemToAnsi(STR0020) Size 100,7 PIXEL COLOR CLR_RED OF oDlg //"Informe o Novo Leito do Paciente"
  @ 080,010 SAY OemToAnsi(STR0021) Size 40,0 PIXEL COLOR CLR_BLUE OF oDlg //"Setor "
  @ 080,053 MSGet o07 var M->GAD_CCUINT F3 "CTT" Picture "@!" Valid HP_Gets(01) Size 45,9 PIXEL COLOR CLR_BLACK  OF oDlg
  @ 080,167 Say OemToAnsi(STR0019) Size 34,7 PIXEL COLOR CLR_BLACK  OF oDlg //"Descr.Setor"
  @ 080,205 MSGet o08 var M->GAD_DESCCU size 100,7 PIXEL COLOR CLR_BLACK OF oDlg when .f.
  @ 090,010 SAY OemToAnsi(STR0016) Size 40,0 PIXEL COLOR CLR_BLUE OF oDlg //"Quarto/Local"
  @ 090,053 MSGet o09 var M->GAD_QUAINT F3 "GAV" Picture "@!" Valid HP_Gets(02) Size 45,9 PIXEL COLOR CLR_BLACK  OF oDlg
  @ 090,167 Say OemToAnsi(STR0017) Size 40,0 PIXEL COLOR CLR_BLACK OF oDlg //"Leito"
  @ 090,205 MSGet o10 var M->GAD_LEIINT Valid HP_Gets(03) size 100,7 PIXEL COLOR CLR_BLACK OF oDlg
 ACTIVATE MSDIALOG oDlg CENTERED ON INIT EnChoiceBar(oDlg,{||IF(FS_VALTUDO(),nOpca:=1,.F.),IF(nOpca==1,oDlg:End(),.F.)} , {|| oDlg:End()})

 If nOpca == 1
  FS_GRAVAR() 
 EndIf

Return(Nil)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFS_VALTUDOบ Autor ณ Rodrigo Xavier     บ Data ณOutubro/2003 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Rotina para validar tudo.                                  บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestao Hospitalar                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function FS_VALTUDO()
Local cSexoQuarto:=""
 //ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
 //ณ Valida a variavel M->GAD_CCUINT.                                    ณ
 //ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
 If Empty(M->GAD_CCUINT)
  MsgStop(STR0022, STR0007) //"Centro de Custo Invalido!"###"Aten็ใo"
  Return(.F.)
 EndIf 
 //ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
 //ณ Valida a variavel M->GAD_QUAINT.                                    ณ
 //ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
 If Empty(M->GAD_QUAINT)
  MsgStop(STR0023,STR0007) //"Quarto Invalido!"###"Aten็ใo"
  Return(.F.)
 EndIf
 //ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
 //ณ Valida a variavel M->GAD_LEIINT.                                    ณ
 //ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
 If Empty(M->GAD_LEIINT)
  MsgStop(STR0024,STR0007) //"Leito Invalido!"###"Aten็ใo"
  Return(.F.)
 EndIf

 cSexoQuarto := HS_Sexo_Quarto(M->GAD_CCUINT, M->GAD_QUAINT)
 If !Empty(cSexoQuarto) .And. cSexoQuarto != "2" .And. cSexoQuarto != cGbhSexo
  MsgStop(STR0035+X3COMBO("GAV_SEXO",cSexoQuarto)+" !",STR0007) //"Quarto invแlido - jแ ocupado por paciente de sexo "###"Aten็ใo"
  Return .f.
 EndIf               

Return(.T.)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ HP_Gets  บ Autor ณ Rodrigo Xavier     บ Data ณOutubro/2003 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Rotina para validacao dos Gets.                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestao Hospitalar                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function HP_Gets(nPar)
Local cSexoQuarto:=""

 If nPar == 01  //Centro de Custo
  M->GAD_DESCCU := HS_RDescCC(M->GAD_CCUINT)
  If Empty(AllTrim(M->GAD_DESCCU)) .or. Vazio()
   MsgStop(STR0022,STR0007) //"Centro de Custo Invalido!"###"Aten็ใo"
   Return(.F.)
  EndIf                
 Elseif nPar == 02
  If empty(M->GAD_QUAINT)
   MsgStop(STR0023,STR0007) //"Quarto Invalido!"###"Aten็ใo"
   Return(.F.)
  EndIf
  cSexoQuarto := HS_Sexo_Quarto(M->GAD_CCUINT, M->GAD_QUAINT)
  If !Empty(cSexoQuarto)  .And. cSexoQuarto != "2" .And. cSexoQuarto != cGbhSexo
   MsgStop(STR0035+X3COMBO("GAV_SEXO",cSexoQuarto)+" !",STR0007) //"Quarto invแlido - jแ ocupado por paciente de sexo "###"Aten็ใo"
   Return .f.
  EndIf               
 Elseif nPar == 03
  //Verificando se o Usuแrio Informou o Leito
  If empty(M->GAD_LEIINT)
   MsgStop(STR0024,STR0007) //"Leito Invalido!"###"Aten็ใo"
   Return(.F.)
  EndIf
  
  //ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
  //ณ Verifica o leito atual.                                             ณ
  //ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
  DBSelectArea("GAV")   
  cIndGav := IndexOrd()
  DBSetOrder(1)
  Dbseek(xfilial("GAV")+M->GAD_CCUINT+M->GAD_QUAINT+M->GAD_LEIINT)
  IF !FOUND()
   MSGSTOP(STR0025,STR0007) //"Este Leito Nใo Existe !"###"Aten็ใo"
   Return(.F.)                                                        
  ENDIF 
  IF !EMPTY(GAV->GAV_REGATE)
   MSGSTOP(STR0026,STR0007) //"Este Leito estแ ocupado por Outro paciente "###"Aten็ใo"
   Return(.F.)
  ENDIF
  cSexoQuarto := HS_Sexo_Quarto(M->GAD_CCUINT, M->GAD_QUAINT)
  If !Empty(cSexoQuarto)  .And. cSexoQuarto != "2" .And. cSexoQuarto != cGbhSexo
   MsgStop(STR0035+X3COMBO("GAV_SEXO",cSexoQuarto)+" !",STR0007) //"Quarto invแlido - jแ ocupado por paciente de sexo "###"Aten็ใo"
   Return .f.
  EndIf               
  CCIR := GAV->GAV_TIPO 
  DbSelectArea("GAV")
  DBSetOrder(1)       
 Endif   
Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFS_Gravar บ Autor ณ Rodrigo Xavier     บ Data ณOutubro/2003 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Rotina para gravar as alteracoes.                          บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestao Hospitalar                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function FS_Gravar() 
 //ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
 //ณ Definicao das variaveis locais.                                     ณ
 //ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
 Local nRegistro := 0  
 Local lRetorna := .F.
                      
 Begin Transaction
  //ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
  //ณ Leito para onde o paciente sera transferido.                        ณ
  //ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
  DbSelectArea("GAV")
  DBSetOrder(1) 
  
  If Empty(M->GAD_CCUINT) .And. Empty(M->GAD_QUAINT) .And. Empty(M->GAD_LEIINT)
   M->GAD_CCUINT := GAV->GAV_CODCCU
   M->GAD_QUAINT := GAV->GAV_QUARTO
   M->GAD_LEIINT := GAV->GAV_LEITO 
   lRetorna := .T.
  EndIf
  
  If Dbseek(xfilial("GAV") + M->GAD_CCUINT + M->GAD_QUAINT + M->GAD_LEIINT) .And. !lRetorna   
   nRegistro := Recno()
   RecLock("GAV",.f.)
    GAV->GAV_REGATE := M->GAD_REGATE
    GAV->GAV_NOME   := M->GAD_NOMPAC
    GAV->GAV_OBSERV := STR0027 //'LEITO OCUPADO'    
    If GAV->GAV_TIPO == "2"
     GAV->GAV_RESERV := "Y"
    EndIf 
   MsUnlock()             
   If GAV->GAV_TIPO == '2'    
    If Dbseek(xfilial("GAV") + M->GAV_CODCCU + M->GAV_QUARTO + M->GAV_LEITO)
     If GAV->GAV_TIPO <> '2' .and. lRESLEIT
      RecLock("GAV",.f.)
       GAV->GAV_RESERV := 'X'
      MsUnlock()
     Else
      RecLock("GAV",.f.)
       GAV->GAV_REGATE  := Space(6)
       GAV->GAV_NOME    := Space(45)
       GAV->GAV_OBSERV  := Space(50)
       GAV->GAV_RESERV  := Space(1)
      MsUnlock()     
     EndIf
    EndIf 
   Else
    If Dbseek(xfilial("GAV") + M->GAV_CODCCU + M->GAV_QUARTO + M->GAV_LEITO)
     If GAV->GAV_TIPO == '2'
      DBSelectArea("GAV")
      DBSetOrder(2)
      
      lAchou := .T.
      While lAchou //!Eof() .And. GAV->GAV_REGATE == M->GAV_REGATE 
       lAchou := DBSeek(xFilial("GAV") + M->GAV_REGATE + "X")
       If lAchou          
        RecLock("GAV",.f.)
         GAV->GAV_REGATE  := Space(6)
         GAV->GAV_NOME    := Space(45)
         GAV->GAV_OBSERV  := Space(50)
         GAV->GAV_RESERV  := Space(1)
        MsUnlock()
       EndIf 
        
       lAchou := DBSeek(xFilial("GAV") + M->GAV_REGATE + "Y")
       If lAchou          
        RecLock("GAV",.f.)
         GAV->GAV_REGATE  := Space(6)
         GAV->GAV_NOME    := Space(45)
         GAV->GAV_OBSERV  := Space(50)
         GAV->GAV_RESERV  := Space(1)
        MsUnlock()
       EndIf
      End
      DBSetOrder(1)
     EndIf
    EndIf
   EndIf
  Endif 
  //ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
  //ณ Leito de onde o paciente sera removido.                             ณ
  //ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
  DbSelectArea("GAV")
  DBSetOrder(1)
  If Dbseek(xfilial("GAV") + M->GAV_CODCCU + M->GAV_QUARTO + M->GAV_LEITO)
   IF GAV->GAV_RESERV <> 'X'
    RecLock("GAV",.f.)
     GAV->GAV_REGATE  := Space(6)
     GAV->GAV_NOME    := Space(45)
     GAV->GAV_OBSERV  := Space(50)
     GAV->GAV_RESERV  := Space(1)
    MsUnlock()
   Endif
   //ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
   //ณ Alteracao do leito no cadastro de atendimento.                      ณ
   //ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
   DbSelectArea("GAD")
   RecLock("GAD",.f.)
    GAD->GAD_CCUINT := M->GAD_CCUINT
    GAD->GAD_QUAINT := M->GAD_QUAINT
    GAD->GAD_LEIINT := M->GAD_LEIINT
   MsUnlock()           
  Endif 
  //ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
  //ณ Grava a entrada da movimentacao do leito.                           ณ
  //ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
  DbSelectArea("GB1")
  RecLock("GB1",.T.)
   GB1->GB1_FILIAL := xFilial("GB1") 
   GB1->GB1_REGATE := GAD->GAD_REGATE
   GB1->GB1_DATAE   := DATE()
   GB1->GB1_HORAE   := TIME()
   GB1->GB1_CCUSTO := M->GAD_CCUINT
   GB1->GB1_QUARTO := M->GAD_QUAINT
   GB1->GB1_LEITO  := M->GAD_LEIINT
   GB1->GB1_LOGENT  := subs(cUsuario,7,15) + " - " + strzero(day(dDataBase),2) + "/" + ;
                       StrZero(month(dDataBase),2) + "/" + str(year(dDataBase),4) + " - " + time() + "h"     
  MsUnlock()                                    
  //ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
  //ณ Grava a saida da movimentacao do leito.                             ณ
  //ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
  DbSelectArea("GB1") 
  DBSetOrder(2)
  If Dbseek(xfilial("GB1") + GAD->GAD_REGATE + M->GAV_CODCCU + M->GAV_QUARTO + M->GAV_LEITO)
   While !eof() .and.  GB1->GB1_FILIAL + GB1->GB1_REGATE + GB1->GB1_CCUSTO + GB1->GB1_QUARTO + GB1->GB1_LEITO == ;
                        xFilial("GB1") + GAD->GAD_REGATE + M->GAV_CODCCU + M->GAV_QUARTO + M->GAV_LEITO
    If GB1->GB1_DATAS == Ctod("")
     RecLock("GB1",.F.)
      GB1->GB1_DATAS  := DATE()
      GB1->GB1_HORAS  := TIME()
      GB1->GB1_LOGSAI := subs(cUsuario,7,15) + " - " + strzero(day(dDataBase),2) + "/" + ;
                         StrZero(month(dDataBase),2) + "/" + str(year(dDataBase),4) + " - " + time() + "h"
     MsUnlock()             
     Exit
    Endif
    DbSkip()
   Enddo        
  Endif 
 
 End Transaction
 
 HS_AtvFilt(cAlias,cFiltro)
 
Return(.T.)
                                                

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFS_RETPAC บ Autor ณ Rodrigo Xavier     บ Data ณOutubro/2003 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Rotina para retornar o paciente a seu leito anterior.      บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestao Hospitalar                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function FS_RETPAC(cGAD_REGATE, cGAV_CODCCU, cGAV_QUARTO, cGAV_LEITO)
 //ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
 //ณ Define as variaveis locais.                                         ณ
 //ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
// Local nRegistro := RecNo()

 DBSelectArea("GAV")
 DBSetOrder(2)
 If DBSeek(xFilial("GAV") + cGAD_REGATE + "X")
  RecLock("GAV",.f.)
   GAV->GAV_RESERV  := Space(1)
  MsUnlock()
 EndIf
        
 DBSetOrder(1)
 
 FS_Gravar() 
  
Return

                                         
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFS_RETPAC บ Autor ณ Rodrigo Xavier     บ Data ณOutubro/2003 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Executa quando o paciente sai do Centro Cirurgicor.        บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestao Hospitalar                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/ /*
Static Function FS_SairCC()                           
 //ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
 //ณ Define as variaveis locais.                                         ณ
 //ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
 Local nRegistro
 
 nRegistro := RecNo()
 DBSelectArea("GB1")
 DBSetOrder(2) 
 If Dbseek(xfilial("GB1")+GAD->GAD_REGATE)
  While !Eof() .And. GB1->GB1_REGATE == GAD->GAD_REGATE
   If Empty(GB1->GB1_DATAS)
    RecLock("GB1",.F.)
    GB1->GB1_DATAS   := DATE()
    GB1->GB1_HORAS   := TIME()
    GB1->GB1_LOGSAI  := subs(cUsuario,7,15) + " - " + strzero(day(dDataBase),2) + "/" + ;
                        StrZero(month(dDataBase),2) + "/" + str(year(dDataBase),4) + " - " + time() + "h"
    MsUnlock()             
   EndIf 
   DBSkip()
  End
 EndIf

Return */


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณHS_LEGP02 บ Autor ณ Rodrigo Xavier     บ Data ณOutubro/2003 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Legenda.                                                   บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestao Hospitalar                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function HS_LEGP02()
 BrwLegenda(cCadastro,STR0003,{{"BR_VERDE"   ,STR0030},;  //"Legenda"###"Ambulatorio"
							   {"BR_AMARELO" ,STR0031},;  //"Centro Cirurgico"
							   {"BR_AZUL"    ,STR0032},;  //"Postos de Enfermagem"
							   {"BR_PRETO"   ,STR0033},;  //"Leito reservado"
							   {"BR_VERMELHO",STR0034}})  //"U.T.I."
Return(.T.)
