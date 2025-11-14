#include "protheus.ch"
#Include "TCBROWSE.CH"
#Include "Font.ch"
#INCLUDE "KEXR130B.CH"

//Pula Linha
#Define CTRL Chr(10)+Chr(13)


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ KEXR130B ³ Autor ³ Luiz Eduardo Fael     ³ Data ³ 20/06/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Gera Fatura sobre Cupons do mes                            ³±±
±±³          ³ Sub-Rotina do KEXR130                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Especifico KODAK                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Alteracao³ Luiz Eduardo Fael - TI0920                      11/07/01   ³±±
±±³          ³ Alteracao do tratamento de serie e numero de nota fiscal   ³±±
±±³          ³ com a utilizacao da funcao LJ010NOTA                       ³±±
±±³          ³ Luiz Eduardo Fael - TI0920                      12/07/01   ³±±
±±³          ³ Alteracao da gravacao do F2_AGLUT apos a geracao da nota   ³±±
±±³          ³ aglutinada gravando o campo com branco.                    ³±±
±±³          ³ Fabio Fongaro - TI1718                          20/07/01   ³±±
±±³          ³ - Atualizacao do MarkBrow e estrutura alias TRB            ³±±
±±³          ³ - Modificacao do filtro dos tickets: filtrar tickets       ³±±
±±³          ³   que ja tiveram notas emitidas (sem ser a aglutinada)     ³±±
±±³          ³   e ou que ja foram usados por esta rotina.                ³±±
±±³          ³ - Melhorar performance de busca de tickets, mudando a ordem³±±
±±³          ³   do indice, por periodo, e nao apenas por cliente.        ³±±
±±³          ³ - Melhorar performance para Alias TSD2 para nao carregar   ³±±
±±³          ³   todo o SD2. Ex: banco de dados do cliente Mexico tem     ³±±
±±³          ³   500Mb.                                                   ³±±
±±³          ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function KEXR130B()

Local lRet          := .T.
Local cCliAglut     := GetMV("MV_CLIAGLU")
Local oBt1, oBt2
Local oCliente
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private   cCadastro := OemToAnsi(STR0001) // "Nota Sobre Cupom no Mes"
Private   aTrabStru := {}
Private   cPerg     := "KEX13A"
Private   cNomArq   := ""
Private   cNomInd   := CriaTrab(NIL, .F.)
Private   cIndChAve := ""
Private   _afields  := {}
Private   D1Serie   := ""
Private   D1Doc     := ""
Private   aD1DocSer := {}
Private   D2Serie   := ""
Private   D2Doc     := ""
Private   aD2DocSer := {}
Private   lCont     := .t.
Private   aItensD2  := {}
Private   aTotalF2  := {}
Private   F1VMERC   := {}  // Vlr.Mercad
Private   F1VALBRUT := {}  // Vlr.Bruto
Private   F1DESCONT := {}  // Descontos
Private   F1BASIMP1 := {}  // Base Imp. 1
Private   F1BASIMP2 := {}  // Base Imp. 2
Private   F1BASIMP3 := {}  // Base Imp. 3
Private   F1BASIMP4 := {}  // Base Imp. 4
Private   F1BASIMP5 := {}  // Base Imp. 5
Private   F1BASIMP6 := {}  // Base Imp. 6
Private   F1VALIMP1 := {}  // Valor Imp. 1
Private   F1VALIMP2 := {}  // Valor Imp. 2
Private   F1VALIMP3 := {}  // Valor Imp. 3
Private   F1VALIMP4 := {}  // Valor Imp. 4
Private   F1VALIMP5 := {}  // Valor Imp. 5
Private   F1VALIMP6 := {}  // Valor Imp. 6
Private   F2VMERC   := {}  // Vlr.Mercad
Private   F2VALBRUT := {}  // Vlr.Bruto
Private   F2DESCONT := {}  // Descontos
Private   F2BASIMP1 := {}  // Base Imp. 1
Private   F2BASIMP2 := {}  // Base Imp. 2
Private   F2BASIMP3 := {}  // Base Imp. 3
Private   F2BASIMP4 := {}  // Base Imp. 4
Private   F2BASIMP5 := {}  // Base Imp. 5
Private   F2BASIMP6 := {}  // Base Imp. 6
Private   F2VALIMP1 := {}  // Valor Imp. 1
Private   F2VALIMP2 := {}  // Valor Imp. 2
Private   F2VALIMP3 := {}  // Valor Imp. 3
Private   F2VALIMP4 := {}  // Valor Imp. 4
Private   F2VALIMP5 := {}  // Valor Imp. 5
Private   F2VALIMP6 := {}  // Valor Imp. 6
Private   ODLGLOJA
Private   _cLojaNF   := GetMv("MV_LOJANF")
Private   oLoja

If Empty(cCliAglut)
   //"Favor preencher o parametro MV_CLIAGLU com o codigo+loja do cliente para Nota Fiscal aglutinada."
   //"Este cliente deve ser cadastrado com os dados da propria loja."	            
   MsgAlert(STR0039+CTRL+STR0040)
   Return (lRet)
Else
   DbSelectArea("SA1")   
   DbSetOrder(1)
   If !DbSeek(xFilial("SA1")+cCliAglut)
      MsgAlert(STR0042+cCliAglut+STR0043)  //"O codigo do parametro MV_CLIAGLU("+cCliAglut+") nao esta cadastrado no Cadastro de Clientes."	            	       	       	             	    	    
      Return (lRet)
   EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se existe um sinal de & (macro substituicao), dessa forma³
//³possibilita ao usuario montar um parametro o qual seja executada  ³
//³uma condicional.                                                  ³
//³Foi necessario fazer dessa forma, pois caso contrario acarretaria ³
//³erro na base de clientes ja implantada.                           ³
//³Solicitado por: Projeto Kodak                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
_cLojaNF := IIf(Substr(_cLojaNF,1,1)=="&",&(Substr(_cLojaNF,2,Len(_cLojaNF))),_cLojaNF)

cCliente := SPACE(6)
cLoja    := SPACE(2)
//@ 0,0 TO 100,260 DIALOG oDlg2 TITLE OemToAnsi(STR0001) // "Nota Sobre Cupom no Mes"
DEFINE MSDIALOG oDlg2 FROM 80,1 TO 200,300 TITLE OemToAnsi(STR0001) PIXEL  // "Nota Sobre Cupom no Mes"

@ 015,010 Say OemToAnsi(STR0002) SIZE 30,08 OF oDlg2 PIXEL // "Cliente:"
@ 015,070 Say OemToAnsi(STR0003) SIZE 30,08 OF oDlg2 PIXEL // "Loja :"
@ 15,30 MSGET oCliente	  VAR cCliente SIZE 12,08 OF oDlg2 PIXEL;
  Picture "@!" Valid VerCli(cCliente)
@ 15,90 MSGET oLoja	  VAR cLoja SIZE 12,08 OF oDlg2 PIXEL;
  Picture "@!" WHEN .F.

DEFINE SBUTTON oBt1 From 35,20 TYPE 1 ACTION K130AProc()  ENABLE OF oDlg2
DEFINE SBUTTON oBt2 From 35,70 TYPE 2 ACTION oDlg2:End()  ENABLE OF oDlg2

ACTIVATE DIALOG oDlg2 CENTERED

//@ 015,030 MSGet cCliente     Picture "@!" F3 "SA1" Valid VerCli(cCliente)
//@ 015,090 MSGet cLoja        When .F. object oLoja

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³K130AProc ³ Autor ³ Luiz Eduardo Fael     ³ Data ³ 20/06/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Seleciona Cupons do cliente do mes para gerar nota         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Especifico KODAK                                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function K130AProc()    

LOCAL dBuscaData := DTOS(CTOD("01/" + STRZERO(MONTH(dDataBase),2)+ "/" +;
                          STRZERO(YEAR(dDataBase),4) ))

PRIVATE aRotina  := { { OemToAnsi(STR0004) ,"kexPes",0,1}, ;   // "Pesquisar"
                    { OemToAnsi(STR0005) ,"Kex130D1()",0,2}} // "Gera Nota"
                    
oDlg2:End()
//
// Cria arquivo temporario e inicializa indice
//

aTrabStru := {}
AADD( aTrabStru , { "F2_OK"     , "C" , 02 , 00 })
AADD( aTrabStru , { "F2_NOMCLI" , "C" , 40 , 00 })

GeraEstr( "F2_FILIAL"  , "aTrabStru" , "SF2" )
GeraEstr( "F2_DOC"     , "aTrabStru" , "SF2" )
GeraEstr( "F2_SERIE"   , "aTrabStru" , "SF2" )
GeraEstr( "F2_CLIENTE" , "aTrabStru" , "SF2" )
GeraEstr( "F2_LOJA"    , "aTrabStru" , "SF2" )
GeraEstr( "F2_EMISSAO" , "aTrabStru" , "SF2" )
GeraEstr( "F2_TIPO"    , "aTrabStru" , "SF2" )
GeraEstr( "F2_VALMERC" , "aTrabStru" , "SF2" )

/*/aTrabStru := {{"F2_FILIAL" , "C", 2,0},;  //Filial
               {"F2_DOC"    ,"C", 6,0},;  //Numero da NF
               {"F2_SERIE"  ,"C", 3,0},;  //Serie da NF
               {"F2_CLIENTE","C", 6,0},;  //Cliente
               {"F2_LOJA"   ,"C", 2,0},;  //Loja
               {"F2_EMISSAO","D", 8,0},;  //DT Emissao
               {"F2_TIPO"   ,"C", 1,0},;  //Tipo da nota
               {"F2_OK"     ,"C", 2,0},;  //Nota a Impr.
               {"F2_VALMERC","N",14,2},;  //Valor da Nota
               {"F2_NOMCLI" ,"C",40,0} }  // Nome do Cliente
/*/
               
_aFields := {}
AADD( _aFields , { "F2_OK" , "" , "" , "" })

GeraMatr( "F2_DOC"     , "_aFields" , "SF2" , OemToAnsi(STR0006) , "TRB" )
GeraMatr( "F2_SERIE"   , "_aFields" , "SF2" , OemToAnsi(STR0007) , "TRB" )
GeraMatr( "F2_EMISSAO" , "_aFields" , "SF2" , OemToAnsi(STR0008) , "TRB" )
GeraMatr( "F2_VALMERC" , "_aFields" , "SF2" , OemToAnsi(STR0009) , "TRB" )
GeraMatr( "F2_TIPO"    , "_aFields" , "SF2" , OemToAnsi(STR0010) , "TRB" )
GeraMatr( "F2_CLIENTE" , "_aFields" , "SF2" , OemToAnsi(STR0011) , "TRB" )
GeraMatr( "F2_LOJA"    , "_aFields" , "SF2" , OemToAnsi(STR0012) , "TRB" )

AADD( _aFields , { "F2_NOMCLI" , "" , OemToAnsi(STR0013) , "@!" })
      
      			/*/		
               AADD(_afields,{"F2_OK" ,"" , "" })
               AADD(_afields,{"F2_DOC"    ,"",OemToAnsi(STR0006)}) // "Doc"
               AADD(_afields,{"F2_SERIE"  ,"",OemToAnsi(STR0007)}) // "Serie"
               AADD(_afields,{"F2_EMISSAO","",OemToAnsi(STR0008)}) // "Emissao"
               AADD(_afields,{"F2_VALMERC","",OemToAnsi(STR0009)}) // "Valor"
               AADD(_afields,{"F2_TIPO"   ,"",OemToAnsi(STR0010)}) // "Tipo"
               AADD(_afields,{"F2_CLIENTE","",OemToAnsi(STR0011)}) // "Cliente"
               AADD(_afields,{"F2_LOJA"   ,"",OemToAnsi(STR0012)}) // "Loja"
               AADD(_afields,{"F2_NOMCLI" ,"",OemToAnsi(STR0013)}) // "Nome"
               /*/
               
cIndChAve  := "F2_DOC+F2_SERIE"
cNomArq    := CriaTrab(aTrabStru)
dbUseArea(.T.,,cNomArq,"TRB",.F.,.F.)
IndRegua("TRB", cNomInd, cIndChave,,," ")
dbClearIndex()
dbSetIndex(cNomInd+OrdBagExt())
dbSetOrder(1)
dbGoTop()

dbSelectArea("SF2")
DbOrderNickName("KEXSF22")
dbSeek(xFilial()+dBuscaData,.T.)

If Eof() .OR. xFilial() != SF2->F2_Filial
   MsgAlert(STR0015) // "Nao existe venda para este periodo - Cliente" # "Sem Venda"
Else
   While !Eof().AND.SF2->F2_EMISSAO < dDataBase // Executa ate uma data inferior a DataBase
															     // Fabio Fongaro 20/07/01

         If xFilial("SF2") # SF2->F2_FILIAL // Elimina registros de outras filiais
            dbSkip()
            Loop
         EndIf

         If Month(SF2->F2_EMISSAO) # Month(dDataBase) // Elimina registros fora do mes
            dbSkip()
            Loop
         EndIf

         If (SF2->F2_CLIENTE + SF2->F2_LOJA)# (cCliente + cLoja)  // Elimina outros clientes
            dbSkip()																  // Fabio Fongaro 20/07/01
            Loop
         EndIf

         If SF2->F2_SERIE # TRIM(_cLojaNF)  //TRIM(GETMV("MV_LOJANF")) // Seleciona somente Serie Cupom 
            dbSkip()                                  // Usar GETMV - Fabio Fongaro 20/07/01
            Loop
         EndIf

         If !EMPTY(SF2->F2_FATURA) .AND. Empty(SF2->F2_AGLUT) // Elimina tickets com factura ja emitida
            dbSkip()                                            // Fabio Fongaro 20/07/01
            Loop
         EndIf                    
         
         IF SF2->F2_AGLUT == "2" // Elimina tickets ja utilizados por esta rotina.
                                  // Fabio Fongaro 20/07/01
            dbSkip()
            Loop
         EndIf                    
         
         dbSelectArea("TRB")
         RecLock("TRB",.T.)
         TRB->F2_DOC     :=SF2->F2_DOC
         TRB->F2_SERIE   :=SF2->F2_SERIE
         TRB->F2_CLIENTE :=SF2->F2_CLIENTE
         TRB->F2_LOJA    :=SF2->F2_LOJA
         TRB->F2_EMISSAO :=SF2->F2_EMISSAO
         TRB->F2_TIPO    :=SF2->F2_TIPO
         TRB->F2_OK      :=" "
         TRB->F2_VALMERC :=SF2->F2_VALMERC
         TRB->F2_NOMCLI  :=SA1->A1_NOME
         TRB->F2_FILIAL  := SF2->F2_FILIAL
         MsUnlock()
         dbSelectArea("SF2")
         dbSkip()
   EndDo 
   DBSETORDER(2) // para manter a ordem usada anteriormente.
   
   dbSelectArea("TRB")
   dbGoTop()
   If !Eof()
      //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
      //³ Endere‡a a fun‡„o de BROWSE                                  ³
      //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
      MARKBROW("TRB","F2_OK",,_afields)
   Else
      MsgAlert(STR0018) // "Nao existe Cupom no mes" # "Sem Cupom"
   EndIf
EndIf

dbSelectArea("TRB")
dbCloseArea()
Ferase(cNomInd+OrdBagExt())  // Deleta Indice
Ferase(cNomArq)              // Deleta Arquivo

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³Kex130D1  ³Autor  ³Luiz Eduardo Fael   ³ Data ³  20/06/01   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Desc.     ³Gera Nota Fiscal de Entrada sobre cupom fiscal do mes.      ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Especifico KODAK                                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Kex130D1()

Local lRet          := .T.
Local nQtdNotas     := 1
Local aNotasSD1     := {}
Local aNotasSD2     := {}

// Sempre criar estas variaveis para chamadas destas rotinas padroes
Private lMsHelpAuto := .t.
Private lMsErroAuto := .f.
Private cnfnum
Private _aNota := {space(6),space(6),space(3)} //Nota Inicial, Nota Final, Serie
Private aSays    := {}
Private aButtons := {}
Private aNFEnt   := {}

//Declaracao de Variaveis

nOpcA     := 0 
nContador := 0 // Local
L_OK      := .F.

While !Eof()
      If !Empty(F2_OK)
         L_OK:=.T.
         EXIT
      EndIf
      DbSkip()
EndDo

If !L_OK
   MsgAlert(STR0018)
   Return
EndIf

ValidPerg()

While L_OK

      Pergunte(cPerg,.F.)

      AADD(aSays, STR0035 ) // "Esta rotina Gera Nota Fiscal de Saida sobre Cupom Fiscal "
      AADD(aSays, STR0036 ) // "gerando Nota Fiscal de Entrada para credito e Nota "
      AADD(aSays, STR0037 ) // "Fiscal de Saida para debito."

      AADD(aButtons,{ 5,.T.,{|o| Pergunte(cPerg,.T.) }} )
      AADD(aButtons,{ 1,.T.,{|o| nOpca:= 1, o:oWnd:End() }} )
      AADD(aButtons,{ 2,.T.,{|o| nOpca:= 2, o:oWnd:End() }} )

      FormBatch(OemToAnsi(STR0021),aSays,aButtons,,190,395 ) // "Geracao de Nota Fiscal de Entrada"
      If nOpcA == 1
         L_OK:=VerTES(MV_PAR02,MV_PAR03)
         If L_OK
            /*/
            ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
            ³Numero da nota fiscal de Entrada para Cupom                ³
            ³Conforme MV_NFLOJA                                         ³
            ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
            /*/
            D1Serie   := IIF(Empty(MV_PAR01),CriaVar("F2_SERIE"),MV_PAR01)
            D1Doc     := CriaVar("F2_DOC")
            D2Serie   := IIF(Empty(_cLojaNF),CriaVar("F2_SERIE"),_cLojaNF)	//IIF(Empty(GetMv("MV_LOJANF")),CriaVar("F2_SERIE"),GetMv("MV_LOJANF"))
            D2Doc     := CriaVar("F2_DOC")
            If !lj010Nota(Alltrim(MV_PAR01),2,,nQtdNotas,@aNotasSD1)
               //"O processo de geração de Nota foi abortado porque houve algum problema com a série indicada."	                              
               //"Verifique se a serie indicada na pergunta inicial e no parametro MV_LOJANF estao cadastradas na tabela 01 do SX5."	       	       	       
               MsgAlert(STR0038+CTRL+STR0041)  
               Return (lRet)
            EndIf
            D1Serie  := aNotasSD1[1,1]                                        
            D1Doc    := aNotasSD1[1,2]                                        
            // Prende o Numero da Nota de Sa¡da para ser gravado na Nota Fiscal
            // de devolucao no campo de nota original D1
            If !lj010Nota(_cLojaNF,2,,nQtdNotas,@aNotasSD2)
               //"O processo de geração de Nota foi abortado porque houve algum problema com a série indicada."	                              
               //"Verifique se a serie indicada na pergunta inicial e no parametro MV_LOJANF estao cadastradas na tabela 01 do SX5."	       	       	       
               MsgAlert(STR0038+CTRL+STR0041)  
               Return (lRet)
            EndIf
            D2Serie  := aNotasSD2[1,1]                                        
            D2Doc    := aNotasSD2[1,2]                                        
            
            aaDD(aD1DocSer,{D1Serie,D1DOC})
            aaDD(aD2DocSer,{D2Serie,D2DOC})
            dbSelectArea("SX5")
            dbSetOrder(1)
            dbSeek(xFilial("SX5")+"01"+MV_PAR01)
            If Eof()
               MsgAlert(STR0022) // "Serie da Nota de Entrada nao Cadastrado" # "Verifique o tabelas (SX5)"
            Else
               Processa({|| GerD1()}, OemToAnsi(STR0024)) // "Geracao de N.Fiscal Entrada/Sa¡da"
               Exit
            EndIf
         Else
             MsgAlert(STR0025) // "TES de Entrada/Saida inadequado" # "Verifique o TES"
         EndIf
      Endif
      If nOpcA == 2
         Exit
      EndIf
EndDo

Return(.T.)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³Kex130D1  ³Autor  ³Luiz Eduardo Fael   ³ Data ³  20/06/01   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Desc.     ³Gera nota de devolucao                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Especifico KODAK                                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function GerD1()

Local nQtdNotas     := 1
Local aNotasSD1     := {}

nItem     := 1
/*/
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³Matriz de Soma e controle para criacao do cabecalho da³
³nota fiscal de entrada.                               ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
/*/
aadd(F1VMERC  ,{0})
aadd(F1VALBRUT,{0})
aadd(F1DESCONT,{0})
aadd(F1BASIMP1,{0})
aadd(F1BASIMP2,{0})
aadd(F1BASIMP3,{0})
aadd(F1BASIMP4,{0})
aadd(F1BASIMP5,{0})
aadd(F1BASIMP6,{0})
aadd(F1VALIMP1,{0})
aadd(F1VALIMP2,{0})
aadd(F1VALIMP3,{0})
aadd(F1VALIMP4,{0})
aadd(F1VALIMP5,{0})
aadd(F1VALIMP6,{0})

dbSelectArea("SX1")
dbSetOrder(1)
dbSeek("KEX13A01")


dbSelectArea("TRB")
dbGotop()

ProcRegua(RecCount())

While !Eof()

      IncProc()

      If !EMPTY(F2_OK)
          /*/
         ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
         ³Posiciona TES de Entrada                              ³
         ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
         /*/
         dbSelectArea("SF4")
         dbSetOrder(1)
         dbSeek(xFilial("SF4")+MV_PAR02)
          /*/
         ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
         ³Posiciona Cliente                                     ³
         ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
         /*/
         dbSelectArea("SA1")
         dbSetorder(1)
         dbSeek(xFilial("SA1")+TRB->F2_CLIENTE+TRB->F2_LOJA)
          /*/
         ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
         ³Posiciona Cabecalho da nota de saida                  ³
         ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
         /*/
         dbSelectArea("SF2")
         dbSetOrder(1)
         dbSeek(xFilial("SF2")+TRB->F2_DOC+TRB->F2_SERIE+TRB->F2_CLIENTE+TRB->F2_LOJA)
          /*/
         ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
         ³Posiciona Item da nota de saida                       ³
         ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
         /*/
         dbSelectArea("SD2")
         dbSetOrder(3)
         dbSeek(xFilial("SD2")+TRB->F2_DOC+TRB->F2_SERIE+TRB->F2_CLIENTE+TRB->F2_LOJA)
         If !Eof()
            While (SD2->D2_DOC == TRB->F2_DOC .and. SD2->D2_SERIE  == TRB->F2_SERIE)
                  dbSelectArea("SD1")
                  RecLock("SD1",.T.)
                  D1_FILIAL :=xFilial("SD1")          // Filial
                  D1_COD    :=SD2->D2_COD             // Produto
                  D1_ITEM   :=StrZero(nItem,2,0)      // Item NF
                  D1_UM     :=SD2->D2_UM              // Unidade
                  D1_SEGUM  :=SD2->D2_SEGUM           // Segunda UM
                  D1_QUANT  :=SD2->D2_QUANT           // Quantidade
                  D1_FORNECE:=SA1->A1_COD             // Forn/Cliente
                  D1_LOJA   :=SA1->A1_LOJA            // Loja
                  D1_DESC   :=SD2->D2_DESC            // Descto. Item
                  D1_VALDESC:=SD2->D2_DESCON          // Desconto
                  D1_EMISSAO:=dDataBase               // DT Emissao
                  D1_DTDIGIT:=dDataBase               // DT Digitacao
                  D1_TOTAL  :=SD2->D2_TOTAL           // Vlr.Total
                  D1_VUNIT  :=SD2->D2_PRUNIT          // Vlr.Unitario
                  D1_PEDIDO :=SD2->D2_PEDIDO          // No do Pedido
                  D1_ITEMPC :=SD2->D2_ITEMPV          // Item do Ped.
                  D1_LOCAL  :=SD2->D2_LOCAL           // Almoxarifado
                  D1_NUMSEQ :=ProxNum()               // Num. Sequenial
                  D1_DOC    :=D1Doc                   // Doc
                  D1_SERIE  :=D1Serie                 // Serie
                  D1_SERIORI:=D2Serie                 // Serie
                  D1_NFORI  :=D2Doc                   // Documento
                  D1_FORMUL :="S"                     // Form. Prop.
                  D1_GRUPO  :=SD2->D2_GRUPO           // Grupo
                  D1_TP     :=SD2->D2_TP              // Tipo Produto
                  D1_CUSTO  :=SD2->D2_CUSTO1          // Custo Moeda1
                  D1_CUSTO2 :=SD2->D2_CUSTO2          // Custo Moeda2
                  D1_CUSTO3 :=SD2->D2_CUSTO3          // Custo Moeda3
                  D1_CUSTO4 :=SD2->D2_CUSTO4          // Custo Moeda4
                  D1_CUSTO5 :=SD2->D2_CUSTO5          // Custo Moeda5
                  D1_QTSEGUM:=SD2->D2_QTSEGUM         // Qtde 2a UM
                  D1_ORIGLAN:="LO"                    // Orig. Lancto
                  D1_TIPO   :=SD2->D2_TIPO            // Tipo da N.F.
                  D1_TES    :=SF4->F4_CODIGO          // TES de Entrada
                  D1_CF     :=SF4->F4_CF              // CF de Entrada
                  D1_CUSFF1 :=SD2->D2_CUSFF1          // Custo FIFO 1
                  D1_CUSFF2 :=SD2->D2_CUSFF2          // Custo FIFO 2
                  D1_CUSFF3 :=SD2->D2_CUSFF3          // Custo FIFO 3
                  D1_CUSFF4 :=SD2->D2_CUSFF4          // Custo FIFO 4
                  D1_CUSFF5 :=SD2->D2_CUSFF5          // Custo FIFO 5
                  D1_REMITO :=SD2->D2_REMITO          // No. Remision
                  D1_ITEMREM:=SD2->D2_ITEMREM         // Item Remisio
                  D1_ALQIMP1:=SD2->D2_ALQIMP1         // Aliq. Imp. 1
                  D1_ALQIMP2:=SD2->D2_ALQIMP2         // Aliq. Imp. 2
                  D1_ALQIMP3:=SD2->D2_ALQIMP3         // Aliq. Imp. 3
                  D1_ALQIMP4:=SD2->D2_ALQIMP4         // Aliq. Imp. 4
                  D1_ALQIMP5:=SD2->D2_ALQIMP5         // Aliq. Imp. 5
                  D1_ALQIMP6:=SD2->D2_ALQIMP6         // Aliq. Imp. 6
                  D1_BASIMP1:=SD2->D2_BASIMP1         // Base Imp. 1
                  D1_BASIMP2:=SD2->D2_BASIMP2         // Base Imp. 2
                  D1_BASIMP3:=SD2->D2_BASIMP3         // Base Imp. 3
                  D1_BASIMP4:=SD2->D2_BASIMP4         // Base Imp. 4
                  D1_BASIMP5:=SD2->D2_BASIMP5         // Base Imp. 5
                  D1_BASIMP6:=SD2->D2_BASIMP6         // Base Imp. 6
                  D1_VALIMP1:=SD2->D2_VALIMP1         // Valor Imp. 1
                  D1_VALIMP2:=SD2->D2_VALIMP2         // Valor Imp. 2
                  D1_VALIMP3:=SD2->D2_VALIMP3         // Valor Imp. 3
                  D1_VALIMP4:=SD2->D2_VALIMP4         // Valor Imp. 4
                  D1_VALIMP5:=SD2->D2_VALIMP5         // Valor Imp. 5
                  D1_VALIMP6:=SD2->D2_VALIMP6         // Valor Imp. 6
                  MsUnlock()
                  nItem := nItem + 1
                  /*/
                  ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
                  ³Soma impostos para cabecalho        ³
                  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
                  /*/
                  F1VMERC[1,1]  :=F1VMERC[1,1]  +SD2->D2_TOTAL   // Vlr.Total
                  F1BASIMP1[1,1]:=F1BASIMP1[1,1]+SD2->D2_BASIMP1 // Base  Imp.1
                  F1BASIMP2[1,1]:=F1BASIMP2[1,1]+SD2->D2_BASIMP2 // Base  Imp.2
                  F1BASIMP3[1,1]:=F1BASIMP3[1,1]+SD2->D2_BASIMP3 // Base  Imp.3
                  F1BASIMP4[1,1]:=F1BASIMP4[1,1]+SD2->D2_BASIMP4 // Base  Imp.4
                  F1BASIMP5[1,1]:=F1BASIMP5[1,1]+SD2->D2_BASIMP5 // Base  Imp.5
                  F1BASIMP6[1,1]:=F1BASIMP6[1,1]+SD2->D2_BASIMP6 // Base  Imp.6
                  F1VALIMP1[1,1]:=F1VALIMP1[1,1]+SD2->D2_VALIMP1 // Valor Imp.1
                  F1VALIMP2[1,1]:=F1VALIMP2[1,1]+SD2->D2_VALIMP2 // Valor Imp.2
                  F1VALIMP3[1,1]:=F1VALIMP3[1,1]+SD2->D2_VALIMP3 // Valor Imp.3
                  F1VALIMP4[1,1]:=F1VALIMP4[1,1]+SD2->D2_VALIMP4 // Valor Imp.4
                  F1VALIMP5[1,1]:=F1VALIMP5[1,1]+SD2->D2_VALIMP5 // Valor Imp.5
                  F1VALIMP6[1,1]:=F1VALIMP6[1,1]+SD2->D2_VALIMP6 // Valor Imp.6    
                  /*/
                  ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
                  ³Tratamento do numero do item da nota³
                  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
                  /*/
                  nItem := nItem + 1
                  If nItem >= GetMv("MV_SER"+D1Serie,.F.,GETMV("MV_NUMITEN"))	
                     GravaF1(D1Doc,D1Serie,SA1->A1_COD,SA1->A1_LOJA,SA1->A1_EST,SA1->A1_TIPO)
                     While .T.
                        If lj010Nota(Alltrim(MV_PAR01),2,,nQtdNotas,@aNotasSD1)                        
                           Exit
                        EndIf
                     EndDo
                     D1Serie  := aNotasSD1[1,1]
                     D1Doc    := aNotasSD1[1,2]                        
                     AAdd(aD1DocSer,{D1Serie,D1DOC})                     
                  EndIf               
                  dbSelectArea("SD2")
                  dbSkip()
            EndDo // fim do loop para itens do d2
         EndIf // se exite sd2
      EndIf
      dbSelectArea("TRB")
      dbSkip()
Enddo
GravaF1(D1Doc,D1Serie,SA1->A1_COD,SA1->A1_LOJA,SA1->A1_EST,SA1->A1_TIPO)
GerD2()

Return

/*
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³GravaF1   ³ Autor ³ Luiz Edurdo Fael      ³ Data ³ 20/06/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Grava Cabecalho da nota de Entrada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Especifico KODAK                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ 1- Numero da Nota                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function GravaF1(cNota,cSerie,cCli,cLj,cEst,cTcli)

dbSelectArea("SF1")
dbSetOrder(1)
Reclock("SF1",.T.)
     F1_FILIAL  :=  xFilial("SF1")
     F1_DOC     :=  cNota
     F1_SERIE   :=  cSerie
     F1_FORNECE :=  cCli
     F1_SERIORI :=  D2Serie                 // Serie
     F1_NFORI   :=  D2Doc      // Documento
     F1_LOJA    :=  cLj
     F1_EMISSAO :=  dDataBase
     F1_DTDIGIT :=  dDataBase
     F1_TIPO    :=  "D"
     F1_FORMUL  :=  "S"
     F1_ORIGLAN :=  "LO"  // Orig.Lancto.
     F1_ESPECIE :=  "NFE"
     F1_EST     :=  cEst
     F1_MOEDA   :=  1
     // F1_TXMOEDA :=    Taxa Moeda
     F1_VALMERC := F1VMERC[1,1]       // Vlr.Mercad
     // F1_DESCONT  Descontos
     F1_VALBRUT := F1VMERC[1,1]       // Vlr.Bruto
     F1_BASIMP1 := F1BASIMP1[1,1]     // Base Imp. 1
     F1_BASIMP2 := F1BASIMP2[1,1]     // Base Imp. 2
     F1_BASIMP3 := F1BASIMP3[1,1]     // Base Imp. 3
     F1_BASIMP4 := F1BASIMP4[1,1]     // Base Imp. 4
     F1_BASIMP5 := F1BASIMP5[1,1]     // Base Imp. 5
     F1_BASIMP6 := F1BASIMP6[1,1]     // Base Imp. 6
     F1_VALIMP1 := F1VALIMP1[1,1]     // Valor Imp. 1
     F1_VALIMP2 := F1VALIMP2[1,1]     // Valor Imp. 2
     F1_VALIMP3 := F1VALIMP3[1,1]     // Valor Imp. 3
     F1_VALIMP4 := F1VALIMP4[1,1]     // Valor Imp. 4
     F1_VALIMP5 := F1VALIMP5[1,1]     // Valor Imp. 5
     F1_VALIMP6 := F1VALIMP6[1,1]     // Valor Imp. 6
MsUnlock()
/*/
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³Zera Acumuladores do Cabecalho      ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
/*/
F1VMERC[1,1]   := 0
F1BASIMP1[1,1] := 0
F1BASIMP2[1,1] := 0
F1BASIMP3[1,1] := 0
F1BASIMP4[1,1] := 0
F1BASIMP5[1,1] := 0
F1BASIMP6[1,1] := 0
F1VALIMP1[1,1] := 0
F1VALIMP2[1,1] := 0
F1VALIMP3[1,1] := 0
F1VALIMP4[1,1] := 0
F1VALIMP5[1,1] := 0
F1VALIMP6[1,1] := 0

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ValidPerg ³Autor  ³Suporte Microsiga   ³ Data ³  20/06/01   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Desc.     ³Valida Perguntas no SX1                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ AP5                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ValidPerg()

Local i
Local j

sAlias := Alias()
DbSelectArea("SX1")
DbSetOrder(1)
cPerg := PADR(cPerg,6)
aRegs:={}
// Grupo/Ordem/Pergunta/Variavel/Tipo/Tamanho/Decimal/Presel/GSC/Valid/Var01/Def01/Cnt01/Var02/Def02/Cnt02/Var03/Def03/Cnt03/Var04/Def04/Cnt04/Var05/Def05/Cnt05/f3

AADD(aRegs,{cPerg   ,"01","Serie Entrada?","Serie Entrada?","Inflow Series?","mv_ch1","C",03,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg   ,"02","Tes   Entrada?","Tes  Entrada ?","Inflow  Type ?","mv_ch2","C",03,0,0,"G","","MV_PAR02","","","","","","","","","","","","","","","","","","","","","","","","","","SF4"})
AADD(aRegs,{cPerg   ,"03","Tes   Saida  ?","Tes  Salida  ?","Outflow Type ?","mv_ch3","C",03,0,0,"G","","MV_PAR03","","","","","","","","","","","","","","","","","","","","","","","","","","SF4"})

For i:=1 to Len(aRegs)
	If !dbSeek(cPerg+aRegs[i,2])
		RecLock("SX1",.T.)
		For j:=1 to FCount()
	      If j <= Len(aRegs[i])		
				FieldPut(j,aRegs[i,j])
			EndIf
		Next
		MsUnlock()
		dbCommit()
	Endif
Next
DbSelectArea(sAlias)

Return

/*
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³VerCliente³ Autor ³ Luiz Edurdo Fael      ³ Data ³ 20/06/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Verifica a Existencia do Cliente                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Especifico KODAK                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ 1- Codigo do Cliente                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function VerCli(cCliente)

If Empty(cCliente)
   MsgInfo(OemToAnsi(STR0027)) // "Cliente nao Informado"
   oDlg2:End()
   Return
EndIf
dbSelectArea("SA1")
dbSetorder(1)
dbSeek(xFilial("SA1")+cCliente)
If !found()
   MsgInfo(OemToAnsi(STR0028)) // "Cliente nao cadastrado"
Else
   cLoja  :=SA1->A1_LOJA
   oLoja  :Refresh()
EndIf

Return

/*
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³VerTES    ³ Autor ³ Luiz Edurdo Fael      ³ Data ³ 20/06/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Verifica a o TES de entrada e saida                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Especifico KODAK                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ 1- MV_PAR02 2 - MV_PAR03                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function VerTES(cTESe,cTESs)

dbSelectArea("SF4")
dbSetOrder(1)
dbSeek(xFilial("SF4")+MV_PAR02)
If !Eof()
   If SF4->F4_TIPO#"E" .And. SF4->F4_DUPLIC=="S" .And. SF4->F4_ESTOQUE=="S"
      Return(.F.)
   EndIf
Else
   Return(.F.)
EndIf
dbSeek(xFilial("SF4")+MV_PAR03)
If !Eof()
   If SF4->F4_TIPO#"S" .And. SF4->F4_DUPLIC=="S" .And. SF4->F4_ESTOQUE=="S"
      Return(.F.)
   EndIf
Else
   Return(.F.)
EndIf

Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³   GerD2  ³Autor  ³Luiz Eduardo Fael   ³ Data ³  20/06/01   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Desc.     ³Gera nota de Cupom de saida                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Especifico KODAK                                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function GerD2()

Local nQtdNotas   := 1
Local aNotasSD2   := {}
Local I

Private   aHeader   := {},nUsado:=0,cVar:="", ny:=0, aHeader1:={}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Pego a Estrutura do Arquivo SF2 e SD2                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nUsado   :=0
aStruSD2 :={}
DbSelectArea("SX3")
Dbseek("SD2")
Do While !EOF() .and. X3_ARQUIVO == "SD2"
   If !X3_CONTEXT $ ("V|v")
   
		nUsado++
		Aadd(aHeader1,{ TRIM(x3titulo()), x3_campo, x3_picture,;
	  		  x3_tamanho, x3_decimal, x3_valid,;
			  x3_usado, x3_tipo, x3_arquivo } )

	   AADD(aStruSD2,{ X3_CAMPO,X3_TIPO,X3_TAMANHO, X3_DECIMAL})
	   
	EndIf
	   
	SX3->(DBSkip())
EndDo

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Crio arquivo temporario com base na Estr. do SD2            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cArqSD2 := CriaTrab(aStruSD2,.T.)
dbUseArea(.T.,,cArqSD2,"tSD2",.T.,.F.)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Indexa todos arquivos temporarios tSD2                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cISD2      := CriaTrab(NIL,.F.)
cCond      := "D2_DOC+D2_SERIE+D2_CLIENTE+D2_LOJA+D2_COD+D2_ITEM"
IndRegua("tSD2",cISD2,cCond,,," ") // "Gerando Cabecalho Temporario"
DbClearIndex()
dbSetIndex(cISD2+OrdBagExt())
dbSetOrder(1)
dbGoTop()	  

/*/
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³Trasendo dados para area temporaria                        ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
/*/                
dbSelectArea("TRB")
dbGoTop()   

WHILE !TRB->(EOF())
             
      IF EMPTY(F2_OK) // NAO FOI SELECIONADO
         TRB->(DBSKIP())
         LOOP
      ENDIF
      
		// BUSCA OS REGISTROS NECESSARIOS PARA TRABALHO SELECIONADOS PELO MARKBROWSE
      SD2->(dbSetOrder(3))
      SD2->(DBSEEK( TRB->F2_FILIAL + TRB->F2_DOC + TRB->F2_SERIE + TRB->F2_CLIENTE + TRB->F2_LOJA ))
      
      WHILE !SD2->(EOF()) .AND. SD2->D2_FILIAL  == TRB->F2_FILIAL  .AND.;
                                  SD2->D2_DOC     == TRB->F2_DOC     .AND.;
                                  SD2->D2_SERIE   == TRB->F2_SERIE   .AND.;
                                  SD2->D2_CLIENTE == TRB->F2_CLIENTE .AND.;
                                  SD2->D2_LOJA    == TRB->F2_LOJA
                                  
         /*/
         While !Eof()
         If xFilial("SD2") # SD2->D2_FILIAL // Elimina registros de outras filiais
            dbSkip()
            Loop
         EndIf

         If TRB->F2_CLIENTE+TRB->F2_LOJA#SD2->D2_CLIENTE+SD2->D2_LOJA
            dbSkip()
            Loop
         EndIf

         If Month(SD2->D2_EMISSAO) # Month(dDataBase) .and.; // Elimina registros da
            SD2->D2_EMISSAO >= dDataBase                     // data atual
            dbSkip()
            Loop
         EndIf 

         dbSelectArea("tSD2")
         dbSetOrder(1)
         /*/

            dbSelectArea("TSD2")
            RecLock("TSD2",.T.)
            D2_FILIAL   :=SD2->D2_FILIAL   // Filial
            D2_COD      :=SD2->D2_COD      // Produto
            D2_ITEM     :=SD2->D2_ITEM     // Item NF
            D2_UM       :=SD2->D2_UM       // Unidade
            D2_SEGUM    :=SD2->D2_SEGUM    // Segunda UM
            D2_QUANT    :=SD2->D2_QUANT    // Quantidade
            D2_CLIENTE  :=SD2->D2_CLIENTE  // Forn/Cliente
            D2_LOJA     :=SD2->D2_LOJA     // Loja
            D2_ENVELO   :=SD2->D2_ENVELO   // Envelope
            D2_DESC     :=SD2->D2_DESC     // Descto. Item
            D2_DESCON   :=SD2->D2_DESCON   // Desconto
            D2_EMISSAO  :=SD2->D2_EMISSAO  // DT Emissao
            D2_TOTAL    :=SD2->D2_TOTAL    // Vlr.Total
            D2_PRUNIT   :=SD2->D2_PRUNIT   // Vlr.Unitario
            D2_PEDIDO   :=SD2->D2_PEDIDO   // No do Pedido
            D2_ITEMPV   :=SD2->D2_ITEMPV   // Item do Ped.
            D2_LOCAL    :=SD2->D2_LOCAL    // Almoxarifado
            D2_NUMSEQ   :=SD2->D2_NUMSEQ   // Num. Sequenial
            D2_SERIE    :=SD2->D2_SERIE    // Serie
            D2_DOC      :=SD2->D2_DOC      // Documento
            D2_GRUPO    :=SD2->D2_GRUPO    // Grupo
            D2_TP       :=SD2->D2_TP       // Tipo Produto
            D2_CUSTO1   :=SD2->D2_CUSTO1   // Custo Moeda1
            D2_CUSTO2   :=SD2->D2_CUSTO2   // Custo Moeda2
            D2_CUSTO3   :=SD2->D2_CUSTO3   // Custo Moeda3
            D2_CUSTO4   :=SD2->D2_CUSTO4   // Custo Moeda4
            D2_CUSTO5   :=SD2->D2_CUSTO5   // Custo Moeda5
            D2_QTSEGUM  :=SD2->D2_QTSEGUM  // Qtde 2a UM
            D2_ORIGLAN  :=SD2->D2_ORIGLAN  // Orig. Lancto
            D2_TIPO     :=SD2->D2_TIPO     // Tipo da N.F.
            D2_TES      :=SD2->D2_TES      // TES de Entrada
            D2_CF       :=SD2->D2_CF       // CF de Entrada
            D2_CUSFF1   :=SD2->D2_CUSFF1   // Custo FIFO 1
            D2_CUSFF2   :=SD2->D2_CUSFF2   // Custo FIFO 2
            D2_CUSFF3   :=SD2->D2_CUSFF3   // Custo FIFO 3
            D2_CUSFF4   :=SD2->D2_CUSFF4   // Custo FIFO 4
            D2_CUSFF5   :=SD2->D2_CUSFF5   // Custo FIFO 5
            D2_REMITO   :=SD2->D2_REMITO   // No. Remision
            D2_PRCVEN   :=SD2->D2_PRCVEN   // Vlr.Unitario
            D2_ITEMREM  :=SD2->D2_ITEMREM  // Item Remisio
            D2_ALQIMP1  :=SD2->D2_ALQIMP1  // Aliq. Imp. 1
            D2_ALQIMP2  :=SD2->D2_ALQIMP2  // Aliq. Imp. 2
            D2_ALQIMP3  :=SD2->D2_ALQIMP3  // Aliq. Imp. 3
            D2_ALQIMP4  :=SD2->D2_ALQIMP4  // Aliq. Imp. 4
            D2_ALQIMP5  :=SD2->D2_ALQIMP5  // Aliq. Imp. 5
            D2_ALQIMP6  :=SD2->D2_ALQIMP6  // Aliq. Imp. 6
            D2_BASIMP1  :=SD2->D2_BASIMP1  // Base Imp. 1
            D2_BASIMP2  :=SD2->D2_BASIMP2  // Base Imp. 2
            D2_BASIMP3  :=SD2->D2_BASIMP3  // Base Imp. 3
            D2_BASIMP4  :=SD2->D2_BASIMP4  // Base Imp. 4
            D2_BASIMP5  :=SD2->D2_BASIMP5  // Base Imp. 5
            D2_BASIMP6  :=SD2->D2_BASIMP6  // Base Imp. 6
            D2_VALIMP1  :=SD2->D2_VALIMP1  // Valor Imp. 1
            D2_VALIMP2  :=SD2->D2_VALIMP2  // Valor Imp. 2
            D2_VALIMP3  :=SD2->D2_VALIMP3  // Valor Imp. 3
            D2_VALIMP4  :=SD2->D2_VALIMP4  // Valor Imp. 4
            D2_VALIMP5  :=SD2->D2_VALIMP5  // Valor Imp. 5
            D2_VALIMP6  :=SD2->D2_VALIMP6  // Valor Imp. 6
            MsUnlock()
            dbSelectArea("SD2")
            SD2->(dbSkip())
      ENDDO     
      TRB->(DBSKIP())
EndDo

nItem     := 1
/*/
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³Matriz de Soma e controle para criacao do cabecalho da³
³nota fiscal de entrada.                               ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
/*/
aadd(F2VMERC  ,{0})
aadd(F2VALBRUT,{0})
aadd(F2DESCONT,{0})
aadd(F2BASIMP1,{0})
aadd(F2BASIMP2,{0})
aadd(F2BASIMP3,{0})
aadd(F2BASIMP4,{0})
aadd(F2BASIMP5,{0})
aadd(F2BASIMP6,{0})
aadd(F2VALIMP1,{0})
aadd(F2VALIMP2,{0})
aadd(F2VALIMP3,{0})
aadd(F2VALIMP4,{0})
aadd(F2VALIMP5,{0})
aadd(F2VALIMP6,{0})

dbSelectArea("TRB")
dbGotop()

ProcRegua(RecCount())

While !Eof()

      IncProc()

      If !EMPTY(F2_OK)
          /*/
         ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
         ³Posiciona TES de Saida                                ³
         ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
         /*/
         dbSelectArea("SF4")
         dbSetOrder(1)
         dbSeek(xFilial("SF4")+MV_PAR03)
          /*/
         ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
         ³Posiciona Cliente                                     ³
         ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
         /*/
         dbSelectArea("SA1")
         dbSetorder(1)
         dbSeek(xFilial("SA1")+TRB->F2_CLIENTE+TRB->F2_LOJA)
         /*/
         ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
         ³Posiciona Item da nota de saida                       ³
         ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
         /*/
         dbSelectArea("tSD2")
         dbSetOrder(1)
         dbSeek(TRB->F2_DOC+TRB->F2_SERIE+TRB->F2_CLIENTE+TRB->F2_LOJA)
         If !Eof()                                                                    
            While (tSD2->D2_DOC == TRB->F2_DOC .and. tSD2->D2_SERIE  == TRB->F2_SERIE)
                  dbSelectArea("SD2")
                  RecLock("SD2",.T.)
                  D2_FILIAL   :=xFilial("SD2")     // Filial
                  D2_COD      :=tSD2->D2_COD       // Produto
                  D2_ITEM     :=StrZero(nItem,2,0) // Item NF
                  D2_UM       :=tSD2->D2_UM        // Unidade
                  D2_SEGUM    :=tSD2->D2_SEGUM     // Segunda UM
                  D2_QUANT    :=tSD2->D2_QUANT     // Quantidade
                  D2_CLIENTE  :=SA1->A1_COD        // Forn/Cliente
                  D2_LOJA     :=SA1->A1_LOJA       // Loja
                  D2_EST      :=SA1->A1_EST        // Estado
                  D2_ENVELO   :=tSD2->D2_ENVELO    // Envelope
                  D2_DESC     :=tSD2->D2_DESC      // Descto. Item
                  D2_DESCON   :=tSD2->D2_DESCON    // Desconto
                  D2_EMISSAO  :=dDataBase          // DT Emissao
                  D2_TOTAL    :=tSD2->D2_TOTAL     // Vlr.Total
                  D2_PRUNIT   :=tSD2->D2_PRUNIT    // Vlr.Unitario
                  D2_PRCVEN   :=tSD2->D2_PRCVEN    // Vlr.Unitario
                  D2_PEDIDO   :=tSD2->D2_PEDIDO    // No do Pedido
                  D2_ITEMPV   :=tSD2->D2_ITEMPV    // Item do Ped.
                  D2_LOCAL    :=tSD2->D2_LOCAL     // Almoxarifado
                  D2_NUMSEQ   :=ProxNum()          // Num. Sequenial
                  D2_SERIE    :=D2Serie            // Serie
                  D2_DOC      :=D2Doc              // Documento
                  D2_GRUPO    :=tSD2->D2_GRUPO     // Grupo
                  D2_TP       :=tSD2->D2_TP        // Tipo Produto
                  D2_CUSTO1   :=tSD2->D2_CUSTO1    // Custo Moeda1
                  D2_CUSTO2   :=tSD2->D2_CUSTO2    // Custo Moeda2
                  D2_CUSTO3   :=tSD2->D2_CUSTO3    // Custo Moeda3
                  D2_CUSTO4   :=tSD2->D2_CUSTO4    // Custo Moeda4
                  D2_CUSTO5   :=tSD2->D2_CUSTO5    // Custo Moeda5
                  D2_QTSEGUM  :=tSD2->D2_QTSEGUM   // Qtde 2a UM
                  D2_ORIGLAN  :="LO"               // Orig. Lancto
                  D2_TIPO     :=tSD2->D2_TIPO      // Tipo da N.F.
                  D2_TES      :=SF4->F4_CODIGO     // TES de Entrada
                  D2_CF       :=SF4->F4_CF         // CF de Entrada
                  D2_CUSFF1   :=tSD2->D2_CUSFF1    // Custo FIFO 1
                  D2_CUSFF2   :=tSD2->D2_CUSFF2    // Custo FIFO 2
                  D2_CUSFF3   :=tSD2->D2_CUSFF3    // Custo FIFO 3
                  D2_CUSFF4   :=tSD2->D2_CUSFF4    // Custo FIFO 4
                  D2_CUSFF5   :=tSD2->D2_CUSFF5    // Custo FIFO 5
                  D2_REMITO   :=tSD2->D2_REMITO    // No. Remision
                  D2_ITEMREM  :=tSD2->D2_ITEMREM   // Item Remisio
                  D2_ALQIMP1  :=tSD2->D2_ALQIMP1   // Aliq. Imp. 1
                  D2_ALQIMP2  :=tSD2->D2_ALQIMP2   // Aliq. Imp. 2
                  D2_ALQIMP3  :=tSD2->D2_ALQIMP3   // Aliq. Imp. 3
                  D2_ALQIMP4  :=tSD2->D2_ALQIMP4   // Aliq. Imp. 4
                  D2_ALQIMP5  :=tSD2->D2_ALQIMP5   // Aliq. Imp. 5
                  D2_ALQIMP6  :=tSD2->D2_ALQIMP6   // Aliq. Imp. 6
                  D2_BASIMP1  :=tSD2->D2_BASIMP1   // Base Imp. 1
                  D2_BASIMP2  :=tSD2->D2_BASIMP2   // Base Imp. 2
                  D2_BASIMP3  :=tSD2->D2_BASIMP3   // Base Imp. 3
                  D2_BASIMP4  :=tSD2->D2_BASIMP4   // Base Imp. 4
                  D2_BASIMP5  :=tSD2->D2_BASIMP5   // Base Imp. 5
                  D2_BASIMP6  :=tSD2->D2_BASIMP6   // Base Imp. 6
                  D2_VALIMP1  :=tSD2->D2_VALIMP1   // Valor Imp. 1
                  D2_VALIMP2  :=tSD2->D2_VALIMP2   // Valor Imp. 2
                  D2_VALIMP3  :=tSD2->D2_VALIMP3   // Valor Imp. 3
                  D2_VALIMP4  :=tSD2->D2_VALIMP4   // Valor Imp. 4
                  D2_VALIMP5  :=tSD2->D2_VALIMP5   // Valor Imp. 5
                  D2_VALIMP6  :=tSD2->D2_VALIMP6   // Valor Imp. 6
                  D2_TIPODOC  := "01"
                  MsUnlock()  
                  nItem := nItem + 1
                  /*/
                  ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
                  ³Soma impostos para cabecalho        ³
                  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
                  /*/
                  F2VMERC[1,1]  :=F2VMERC[1,1]  +SD2->D2_TOTAL  // Vlr.Da Venda
                  F2BASIMP1[1,1]:=F2BASIMP1[1,1]+SD2->D2_BASIMP1 // Base  Imp.1
                  F2BASIMP2[1,1]:=F2BASIMP2[1,1]+SD2->D2_BASIMP2 // Base  Imp.2
                  F2BASIMP3[1,1]:=F2BASIMP3[1,1]+SD2->D2_BASIMP3 // Base  Imp.3
                  F2BASIMP4[1,1]:=F2BASIMP4[1,1]+SD2->D2_BASIMP4 // Base  Imp.4
                  F2BASIMP5[1,1]:=F2BASIMP5[1,1]+SD2->D2_BASIMP5 // Base  Imp.5
                  F2BASIMP6[1,1]:=F2BASIMP6[1,1]+SD2->D2_BASIMP6 // Base  Imp.6
                  F2VALIMP1[1,1]:=F2VALIMP1[1,1]+SD2->D2_VALIMP1 // Valor Imp.1
                  F2VALIMP2[1,1]:=F2VALIMP2[1,1]+SD2->D2_VALIMP2 // Valor Imp.2
                  F2VALIMP3[1,1]:=F2VALIMP3[1,1]+SD2->D2_VALIMP3 // Valor Imp.3
                  F2VALIMP4[1,1]:=F2VALIMP4[1,1]+SD2->D2_VALIMP4 // Valor Imp.4
                  F2VALIMP5[1,1]:=F2VALIMP5[1,1]+SD2->D2_VALIMP5 // Valor Imp.5
                  F2VALIMP6[1,1]:=F2VALIMP6[1,1]+SD2->D2_VALIMP6 // Valor Imp.6
                  /*/
                  ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
                  ³Tratamento do numero do item da nota³
                  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
                  /*/
                  nItem := nItem + 1
                  If nItem >= GetMv("MV_SER"+D2Serie,.F.,GETMV("MV_NUMITEN"))
                     GravaF2(D2Doc,D2Serie,SA1->A1_COD,SA1->A1_LOJA,SA1->A1_EST,SA1->A1_TIPO)
                     While .T.
                        If lj010Nota(_cLojaNF,2,,nQtdNotas,@aNotasSD2)                                             
                           Exit
                        EndIf
                     EndDo
                     D2Serie  := aNotasSD2[1,1]
                     D2Doc    := aNotasSD2[1,2]                                             
                     Aadd(aD2DocSer,{D2Serie,D2DOC})
                  EndIf               
                  dbSelectArea("SF2")
                  dbSetOrder(1)
                  dbSeek(xFilial("SF2")+TRB->F2_DOC+TRB->F2_SERIE+TRB->F2_CLIENTE+TRB->F2_LOJA)
                  If !Eof()
                     RecLock("SF2",.F.)
                     /*/
                     ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
                     ³Faturas com F2_AGLUT                                  ³
                     ³ igual 2 nao pode ser utiliza                    ³
                     ³ regravacao do campo para nao reutilizar o TIK        ³
                     ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
                     /*/
                     F2_AGLUT   := "2" // Fabio Fongaro - 20/07/01
                     MsUnlock()
                  EndIf
                  dbSelectArea("tSD2")
                  dbSkip()
            EndDo // fim do loop para itens do d2
         EndIf // se exite tSD2
      EndIf
      dbSelectArea("TRB")
      dbSkip()
Enddo
GravaF2(D2Doc,D2Serie,SA1->A1_COD,SA1->A1_LOJA,SA1->A1_EST,SA1->A1_TIPO)

//aD2DocSer{D2Serie,D2DOC}
//aD1DocSer{D1Serie,D1DOC}

Texto:=""
For I:=1 to Len(aD1DocSer)
    Texto:=Texto+"-"+aD1DocSer[I][1]+"/"+aD1DocSer[I][2]
Next
Alert(OemToAnsi(STR0034)+Texto) // "Gerados as Devolucoes "

Texto:=""
For I:=1 to Len(aD2DocSer)
    Texto:=Texto+"-"+aD2DocSer[I][1]+"/"+aD2DocSer[I][2]
Next
Alert(OemToAnsi(STR0030)+Texto) // "Gerados os Cupons"

/*/
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³Elimina registro marcados do arquivo³
³temporario que ja gerou nota        ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
/*/

dbSelectArea("TRB")
dbGoTop()

While !Eof()
      If !Empty(TRB->F2_OK)
         RecLok("TRB",.F.)
         DELE
         MsunLock()
      EndIf
      dbSkip()
EndDo

// Arquivos Temporadios do SD2
tSD2->(DbCloseArea())
Ferase(cISD2+OrdBagExt()) // Deleta Indices
Ferase(cArqSD2)                  // Deleta Arquivo	

Return

/*
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³GravaF2   ³ Autor ³ Luiz Edurdo Fael      ³ Data ³ 20/06/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Grava Cabecalho da nota de Entrada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Especifico KODAK                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ 1- Numero da Nota                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function GravaF2(cNota,cSerie,cCli,cLj,cEst,cTcli)

dbSelectArea("SF2")
dbSetOrder(1)
Reclock("SF2",.T.)
     F2_FILIAL  := xFilial("SF2")
     F2_DOC     :=  cNota
     F2_SERIE   :=  cSerie
     F2_CLIENTE :=  cCli
     F2_LOJA    :=  cLj
     F2_TIPOCLI :=  cTcli
     F2_COND    :=  "001"
     F2_EMISSAO :=  dDataBase
     F2_DTDIGIT :=  dDataBase
     F2_TIPO    :=  "N"
     F2_FORMUL  :=  "S"
     F2_ORIGLAN :=  "LO"  // Orig.Lancto.
     F2_ESPECIE :=  "NF"
     F2_EST     :=  cEst
     F2_MOEDA   :=  1
     F2_DUPL    :=  cNota
     F2_VEND    :=  "000001"
     // F2_TXMOEDA :=    Taxa Moeda
     F2_VALMERC := F2VMERC[1,1]                   // Vlr.Mercad
     // F2_DESCONT  Descontos
     F2_VALBRUT := F2VMERC[1,1]    // Vlr.Bruto
     F2_VALFAT  := F2VMERC[1,1]    // Vlr.Bruto
     F2_BASIMP1 := F2BASIMP1[1,1]  // Base Imp. 1
     F2_BASIMP2 := F2BASIMP2[1,1]  // Base Imp. 2
     F2_BASIMP3 := F2BASIMP3[1,1]  // Base Imp. 3
     F2_BASIMP4 := F2BASIMP4[1,1]  // Base Imp. 4
     F2_BASIMP5 := F2BASIMP5[1,1]  // Base Imp. 5
     F2_BASIMP6 := F2BASIMP6[1,1]  // Base Imp. 6
     F2_VALIMP1 := F2VALIMP1[1,1]  // Valor Imp. 1
     F2_VALIMP2 := F2VALIMP2[1,1]  // Valor Imp. 2
     F2_VALIMP3 := F2VALIMP3[1,1]  // Valor Imp. 3
     F2_VALIMP4 := F2VALIMP4[1,1]  // Valor Imp. 4
     F2_VALIMP5 := F2VALIMP5[1,1]  // Valor Imp. 5
     F2_VALIMP6 := F2VALIMP6[1,1]  // Valor Imp. 6
     F2_TIPODOC := "01"
MsUnlock()

/*/
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³Zera Acumuladores do Cabecalho      ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
/*/
F2VMERC[1,1]   := 0
F2BASIMP1[1,1] := 0
F2BASIMP2[1,1] := 0
F2BASIMP3[1,1] := 0
F2BASIMP4[1,1] := 0
F2BASIMP5[1,1] := 0
F2BASIMP6[1,1] := 0
F2VALIMP1[1,1] := 0
F2VALIMP2[1,1] := 0
F2VALIMP3[1,1] := 0
F2VALIMP4[1,1] := 0
F2VALIMP5[1,1] := 0
F2VALIMP6[1,1] := 0

Return
/*
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³VerTIK    ³ Autor ³ Luiz Edurdo Fael      ³ Data ³ 20/06/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Pesquisa TIK de entrada e saida                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Especifico KODAK                                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function kexPes()

cNTik := SPACE(6)
/*
@ 0,0 TO 095,240 DIALOG oDlg3 TITLE OemToAnsi(STR0031) // "Pesquisa Cupom Fiscal"
@ 015,010 Say OemToAnsi(STR0032) // "Numero:"
@ 015,035 Get cNTik     Picture "@!"
@ 015,075 BMPBUTTON TYPE 1 ACTION PosTik(cNTik)
ACTIVATE DIALOG oDlg3 CENTERED
*/

DEFINE MSDIALOG oDlg3 FROM 0,0 TO 095,240 TITLE OemToAnsi(STR0031) PIXEL  //"Pesquisa Cupom Fiscal"

@ 015,010 Say OemToAnsi(STR0032) SIZE 30,08 OF oDlg3 PIXEL   //"Numero:"
@ 15,35 MSGET oTicket  VAR cNTik SIZE 12,08 OF oDlg3 PIXEL;
  Picture "@!" 

DEFINE SBUTTON oBt1 From 15,75 TYPE 1 ACTION PosTik(cNTik) ENABLE OF oDlg3

ACTIVATE DIALOG oDlg3 CENTERED


Return 

/*
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ PosTIK   ³ Autor ³ Luiz Edurdo Fael      ³ Data ³ 20/06/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Pesquisa TIK de entrada e saida                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Especifico KODAK                                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PosTik(nTik)

dbSelectArea("TRB")
cARec := Recno()
dbSeek(nTik)
If Eof()
   Alert(OemToAnsi(STR0033)) //"Numero do Cupom nao existe"
   dbGoto(cArec)
Endif
oDlg3:End()

Return

/*
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³GeraEstr  ³ Autor ³ Fabio Fongaro         ³ Data ³ 20/07/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Grava na matriz da estrutura o campo pelo SX3              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
STATIC FUNCTION GeraEstr( cCampo , cMatriz , cArquivo )

LOCAL aTamanho := TamSX3( cCampo )
       
AADD( &(cMatriz) , { cCampo 			                  ,;
                     (cArquivo)->(VALTYPE( &(cCampo) ))  ,;
                     aTamanho[1] 						  ,;
                     aTamanho[2] })
RETU("")       

/*
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³GeraMatr  ³ Autor ³ Fabio Fongaro         ³ Data ³ 20/07/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Grava na matriz que sera usada no MarkBrow                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
STATIC FUNCTION GeraMatr( cCampo , cMatriz , cOrigem , cTitulo , cArquivo)

LOCAL aTamanho := TamSX3( cCampo )

AADD( &(cMatriz) , { cCampo  								 ,; // Nome do Campo
                      ""                                     ,;
       				  cTitulo 								 ,; // Nome do Cabecalho
       				  PesqPict(cOrigem,cCampo,aTamanho[1])  }) // Picture
RETU("")       
