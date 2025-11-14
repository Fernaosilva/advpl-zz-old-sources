//Alcir Alves - Revisão - 14-12-05 - Acerto do tamanho e posicionamento das janelas e objetos 
#INCLUDE "ECOBC400.CH"
#include "EEC.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Função....: ECOBC400 Autor: Alessandro Alves Ferreira  Data: 25/08/04  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descrição.: Manutenção de bancos                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

*******************
FUNCTION ECOBC400()
*******************

PRIVATE cCadastro := STR0001//"Bancos"
PRIVATE aRotina   := MenuDef()
PRIVATE cFilSA6 := xFILIAL("SA6")
PRIVATE cFilECI := xFILIAL("ECI")
PRIVATE cFilSX5 := xFILIAL("SX5")

SA6->( DbSetOrder(1) )//A6_FILIAL+A6_COD+A6_AGENCIA+A6_NUMCON
DbSelectArea("SA6")
MBROWSE(0,0,0,0,"SA6")

RETURN .T.

/*
Funcao     : MenuDef()
Parametros : Nenhum
Retorno    : aRotina
Objetivos  : Menu Funcional
Autor      : Adriane Sayuri Kamiya
Data/Hora  : 17/01/07 - 15:04
*/
Static Function MenuDef()
Local aRotAdic   
Local aRotina := {  { STR0002,"AxPesqui" , 0, 1 } , ;//"Pesquisar"
                    { STR0003,"BC400Manu", 0, 2 } , ;//"Visualizar"
                    { STR0004,"BC400Manu", 0, 3 } , ;//"Incluir"
                    { STR0005,"BC400Manu", 0, 4 } , ;//"Alterar"
                    { STR0006,"BC400Manu", 0, 5 } }//"Excluir"

//³ P.E. utilizado para adicionar itens no Menu da mBrowse
If ExistBlock("CBC400MNU")
	aRotAdic := ExecBlock("CBC400MNU",.f.,.f.)
	If ValType(aRotAdic) == "A"
		AEval(aRotAdic,{|x| AAdd(aRotina,x)})
	EndIf
EndIf
Return aRotina


***************************************
FUNCTION BC400Manu(alias, nRec, nTipo)
***************************************
Local i, i2
PRIVATE lOK := .F.
PRIVATE nTip := nTipo

//Arrays para GetDados
PRIVATE aHeader := {}
PRIVATE aCols   := {}
PRIVATE aAlter  := {}

//Usada para gravar o Recno dos registros exibidos na GetDados
PRIVATE aRecn   := {}

//Arrays passadas para Enchoice
PRIVATE aTela[0][0]
PRIVATE aGets[0]

//Declara variaveis para Enchoice
for i := 1 to SA6->( FCount() )
   if nTipo == 3
      M->&( SA6->( FieldName(i) ) ) = CriaVar(SA6->( FieldName(i) ))
   else
      M->&( SA6->( FieldName(i) ) ) = SA6->( FieldGet(i) )
   endif
next

//Colunas da GetDados
//aAdd(aHeader,{AvSX3("ECI_CONTAB",5),"ECI_CONTAB",AvSX3("ECI_CONTAB",6),AvSX3("ECI_CONTAB",3),AvSX3("ECI_CONTAB",4),nil,nil,AvSX3("ECI_CONTAB",2),nil,nil } )
//AAF 20/12/04 - Adicionado o campo Tipo de Conta
aAdd(aHeader,{AvSX3("ECI_TPCONT",5),"ECI_TPCONT","@!",AvSX3("ECI_TPCONT",3)+3+Len(SX5->X5_DESCRI),0,nil,nil,"C",nil,nil } )
//aAdd(aHeader,{AvSX3("ECI_TPMODU",5),"ECI_TPMODU",AvSX3("ECI_TPMODU",6),AvSX3("ECI_TPMODU",3),AvSX3("ECI_TPMODU",4),nil,nil,AvSX3("ECI_TPMODU",2),nil,nil } )

//Colunas alteráveis
aAdd(aAlter, "ECI_CONTAB" )
If ECI->(FieldPos("ECI_PORTAD")) > 0 .And. ECI->(FieldPos("ECI_TPPORT")) > 0
   aAdd(aAlter, "ECI_PORTAD" )
   aAdd(aAlter, "ECI_TPPORT" )
EndIf

//Ler os modulos do SX5, da tabela CJ e C0, Ler os dados do ECI para o aCols
//BC400DADOS()
If ECI->(FieldPos("ECI_PORTAD")) > 0 .And. ECI->(FieldPos("ECI_TPPORT")) > 0
   aYesFields := { "ECI_CONTAB" ,;
                   "ECI_PORTAD" ,;
                   "ECI_TPPORT" ,;
                   "ECI_TPMODU"  }
   aOrdHeader := { "ECI_CONTAB" ,;
                   "ECI_PORTAD" ,;
                   "ECI_TPPORT" ,;
                   "ECI_TPCONT" ,;
                   "ECI_TPMODU"  }
Else
   aYesFields:=    {  "ECI_CONTAB" ,;
                      "ECI_TPMODU"   }
   aOrdHeader := { "ECI_CONTAB" ,;
                   "ECI_TPCONT" ,;
                   "ECI_TPMODU"  }
EndIf
                   

cSeek:= ""  
cWhile:= "" 
FillGetDados(nTip, "ECI", 2, /*cSeek*/,/*{||&cWhile}*/, {||.T.}, /*aNoFields */, aYesFields,,,{||BC400DADOS()},,,,{|aCols| AddAcols(aCols, nTip) },,{|a| OrdHeader(@a, aOrdHeader) })
aCols := aSort(aCols,NIL,NIL,&("{|X,Y| X["+Str(GDFieldPos("ECI_TPMODU"))+"]+X["+Str(GDFieldPos("ECI_TPCONT"))+"] < Y["+Str(GDFieldPos("ECI_TPMODU"))+"]+Y["+Str(GDFieldPos("ECI_TPCONT"))+"]}"))

//DEFINE MSDIALOG oDlg TITLE STR0001 FROM 8, 8 TO 425, 700 OF oMainWnd PIXEL//"Bancos"
DEFINE MSDIALOG oDlg TITLE STR0001 FROM DLG_LIN_INI,DLG_COL_INI TO DLG_LIN_FIM,DLG_COL_FIM OF oMainWnd PIXEL

   //oEnch:=MsMGet():NEW("SA6",nRec, nTipo,nil,nil,nil,nil,{12, 0, 150, 347},nil)
   oEnch:=MsMGet():NEW("SA6",nRec, nTipo,nil,nil,nil,nil,PosDlgUp(oDlg),nil)
   oEnch:oBox:Align := CONTROL_ALIGN_TOP
   //oMSGD:= MsGetDados():New(151, 0, 208, 347, nTipo,nil,nil,nil,.T.,aAlter,nil,nil,5)
   oMSGD:= MsGetDados():New(PosDlgDown(oDlg)[1], PosDlgDown(oDlg)[2], PosDlgDown(oDlg)[3]-17, PosDlgDown(oDlg)[4], nTipo,nil,nil,nil,.T.,aAlter,nil,nil,5)
   oMSGD:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT

ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg, {|| iif(BC400VLTD(),EVAL({ ||lOK:= .T.,oDlg:END() }),.F.) }, {||lOK:= .F., oDlg:END()} ) CENTERED

if lOK
   if nTipo == 5

      //Exclusão
      if MsgYesNo(STR0007+M->A6_COD)//"Tem certeza que deseja excluir banco ? Código: "
         //Exclui Contas Contabeis
         ECI->( dbSetOrder(2) )
         ECI->( dbSeek(cFilECI+M->A6_COD+M->A6_AGENCIA+M->A6_NUMCON) )
         Do While !ECI->( EoF() ) .AND. ECI->ECI_FILIAL == cFilECI .AND. ECI->ECI_BANCOD == M->A6_COD .AND. ECI->ECI_AGENCI == M->A6_AGENCIA .AND. ECI->ECI_NUMCON == M->A6_NUMCON
            RecLock("ECI",.F.)
            ECI->( DBDelete() )
            ECI->( msunlock() )
            ECI->( DBSkip() )
         EndDo
         //Exclui Banco
         SA6->( dbSeek(cFilSA6+M->A6_COD+M->A6_AGENCIA+M->A6_NUMCON) )
         RecLock("SA6",.F.)
         SA6->( DBDelete() )
         SA6->( msunlock() )
      endif

   elseif nTipo == 3 .OR. nTipo == 4
      //Inclusão/Alteração
      
      //Grava Banco
      RecLock("SA6",iif(nTipo == 3,.T.,.F.))
      For i2:= 1 to SA6->( FCount() )
         SA6->( FieldPut(i2, M->&(SA6->( FieldName(i2) ))) )
      Next
      SA6->( msUnlock())
      
      //Grava Contas Contabeis
      For i:= 1 to Len(aCols)
         If GDDeleted(i) //.OR. Empty(GDFieldGet("ECI_CONTAB",i))

            //Caso esteja marcado para deleção ou a conta contabil esteja vazia
            nPos:= aScan(aRecn, { |X| X[1] == i })
            if nPos > 0
               //Caso o registro esteja gravado no ECI, posiciona no registro e o deleta
               ECI->( DbGoTo(aRecn[nPos][2]) )
               RecLock("ECI", .F.)
               ECI->( DbDelete() )
               ECI->( MsUnLock() )
            endif

         Else

            //Se o registro estiver não gravado no ECI, grava num novo registro
            nPos:= aScan(aRecn, { |X| X[1] == i })
            if nPos == 0
               RecLock("ECI",.T.)
            else
               ECI->( DbGoto(aRecn[nPos][2]) )            
               RecLock("ECI",.F.)
            endif
            
            ECI->ECI_FILIAL := cFilECI
            ECI->ECI_BANCOD := M->A6_COD
            ECI->ECI_AGENCI := M->A6_AGENCIA//AAF 21/12/04 - Adicionado o campo Agencia do Banco
            ECI->ECI_NUMCON := M->A6_NUMCON //AAF 21/12/04 - Adicionado o campo Numero da Conta
            ECI->ECI_TPMODU := GDFieldGet("ECI_TPMODU" ,i)
            ECI->ECI_TPCONT := GDFieldGet("ECI_TPCONT" ,i)//AAF 20/12/04 - Adicionado o campo Tipo de Conta
            ECI->ECI_CONTAB := GDFieldGet("ECI_CONTAB" ,i)
            If ECI->(FieldPos("ECI_PORTAD")) > 0 .And. ECI->(FieldPos("ECI_TPPORT")) > 0
               ECI->ECI_PORTAD := GDFieldGet("ECI_PORTAD" ,i)
               ECI->ECI_TPPORT := GDFieldGet("ECI_TPPORT" ,i)
            EndIf
            ECI->( MsUnLock() )
         Endif
      Next

   endif

   SA6->( DbCommit() )
   ECI->( DbCommit() )   
endif 

aCols:= {}
RETURN .T.

//Valida no OK
*********************
FUNCTION BC400VLTD()
*********************

//Verifica existencia desse código e prenchimento dos campos obrigatórios
if !ExistChav("SA6",M->A6_COD+M->A6_AGENCIA+M->A6_NUMCON) .or. !Obrigatorio(aGets,aTela)
   RETURN .F.
endif

RETURN .T.

//Ler os modulos do SX5, da tabela CJ e C0, Ler os dados do ECI para o aCols
**********************
Function BC400DADOS()
**********************
Local nPosX5, cTpModu
Local lCpoPortador := ECI->(FieldPos("ECI_PORTAD")) > 0 .And. ECI->(FieldPos("ECI_TPPORT")) > 0

SX5->( dbSetOrder(1) )//X5_FILIAL+X5_TABELA+X5_CHAVE
/*
If SX5->(dbSeek(xFilial("SX5")+"C0"+"A"))
   RecLock("SX5",.F.)
   SX5->(dbDelete())
   SX5->(MsUnLock())
EndIf
*/
If lCpoPortador
   //Inclui linha em branco e inicializa os campos
   If (nPos := aScan(aCols,&("{|X| AllTrim(X["+Str(GDFieldPos("ECI_TPMODU"))+"])+Left(X["+Str(GDFieldPos("ECI_TPCONT"))+"],1) == 'EXPORT'+'A' }"))) == 0
      aAdd( aCols,Array( Len(aHeader) + 1 ) )
      GDFieldPut("ECI_TPMODU", "EXPORT"                                 , Len(aCols) )
      GDFieldPut("ECI_CONTAB", CriaVar("ECI_CONTAB")                   , Len(aCols) )
      If lCpoPortador
         GDFieldPut("ECI_PORTAD", CriaVar("ECI_PORTAD")                   , Len(aCols) )
         GDFieldPut("ECI_TPPORT", CriaVar("ECI_TPPORT")                   , Len(aCols) )
      EndIf
      aCols[Len(aCols)][Len(aHeader)+1] := .F. //Marca como não deletado
   Else
      nPos := Len(aCols)
   EndIf
   GDFieldPut("ECI_TPCONT", "A" + " - " + "COMP. ADIANT."           , Len(aCols) )
	  
   //Inclui linha em branco e inicializa os campos
   If (nPos := aScan(aCols,&("{|X| AllTrim(X["+Str(GDFieldPos("ECI_TPMODU"))+"])+Left(X["+Str(GDFieldPos("ECI_TPCONT"))+"],1) == 'EXPORT'+'B' }"))) == 0
      aAdd( aCols,Array( Len(aHeader) + 1 ) )
      GDFieldPut("ECI_TPMODU", "EXPORT"                                 , Len(aCols) )
      GDFieldPut("ECI_TPCONT", "B" + " - " + "INCLUSAO ADIANT."           , Len(aCols) )
      GDFieldPut("ECI_CONTAB", CriaVar("ECI_CONTAB")                   , Len(aCols) )
      If lCpoPortador
         GDFieldPut("ECI_PORTAD", CriaVar("ECI_PORTAD")                   , Len(aCols) )
         GDFieldPut("ECI_TPPORT", CriaVar("ECI_TPPORT")                   , Len(aCols) )
      EndIf
      aCols[Len(aCols)][Len(aHeader)+1] := .F. //Marca como não deletado
   Else
      nPos := Len(aCols)
   EndIf
   GDFieldPut("ECI_TPCONT", "B" + " - " + "INCLUSAO ADIANT."            , Len(aCols) )
EndIf

//Prenche o aCols com os tipos de modulo do SX5
SX5->( dbSetOrder(1) )//X5_FILIAL+X5_TABELA+X5_CHAVE
SX5->( dbSeek(cFilSX5+"CJ") )
Do While !SX5->( EoF() ) .AND. SX5->X5_FILIAL == cFilSX5 .AND. SX5->X5_TABELA == "CJ"
     
   If aScan(aCols,{|x| x[3] == SX5->X5_CHAVE}) > 0
      SX5->( dbSkip() )
      Loop
   Endif
     
   nPosX5 := SX5->( RecNo() )
   cTpModu:= SX5->X5_CHAVE
   SX5->(dbSeek(cFilSX5+"C0"))
   Do While !SX5->( EoF() ) .AND. SX5->( X5_FILIAL+X5_TABELA ) == cFilSX5+"C0"
      /*If AllTrim(Upper(SX5->X5_CHAVE)) == "A" .And. ((!AllTrim(Upper(cTpModu)) == "EXPORT"  .And. lCpoPortador) .Or. !lCpoPortador)
         SX5->( dbSkip() )
         Loop
      EndIf*/
      
      If AllTrim(Upper(SX5->X5_CHAVE)) == "0"
         SX5->( dbSkip() )
         Loop      
      ElseIf AllTrim(Upper(SX5->X5_CHAVE)) == "A"
         If AllTrim(Upper(cTpModu)) <> "EXPORT" .Or. aScan(aCols,&("{|X| AllTrim(X["+Str(GDFieldPos("ECI_TPMODU"))+"])+Left(X["+Str(GDFieldPos("ECI_TPCONT"))+"],1) == 'EXPORT'+'A' }")) > 0
            SX5->( dbSkip() )
            Loop
         EndIf
      ElseIf AllTrim(Upper(SX5->X5_CHAVE)) == "B"
         If AllTrim(Upper(cTpModu)) <> "EXPORT" .Or. aScan(aCols,&("{|X| AllTrim(X["+Str(GDFieldPos("ECI_TPMODU"))+"])+Left(X["+Str(GDFieldPos("ECI_TPCONT"))+"],1) == 'EXPORT'+'B' }")) > 0
            SX5->( dbSkip() )
            Loop                    
         EndIf
      EndIf
   
      //Inclui linha em branco e inicializa os campos
      aAdd( aCols,Array( Len(aHeader) + 1 ) )
      GDFieldPut("ECI_TPMODU", cTpModu                                 , Len(aCols) )
      GDFieldPut("ECI_TPCONT", SX5->( Left(X5_CHAVE,1)+" - "+X5_DESCRI), Len(aCols) )
      GDFieldPut("ECI_CONTAB", CriaVar("ECI_CONTAB")                   , Len(aCols) )
      If lCpoPortador
         GDFieldPut("ECI_PORTAD", CriaVar("ECI_PORTAD")                   , Len(aCols) )
         GDFieldPut("ECI_TPPORT", CriaVar("ECI_TPPORT")                   , Len(aCols) )
      EndIf
      aCols[Len(aCols)][Len(aHeader)+1] := .F. //Marca como não deletado

      SX5->( dbSkip() )
   EndDo

   SX5->( dbGoTo(nPosX5) )
   SX5->( dbSkip() )
EndDo

if nTip <> 3
   //Joga os dados do ECI para a GetDados

   ECI->( dbSetOrder(2) )//ECI_FILIAL+ECI_BANCOD+ECI_AGENCI+ECI_NUMCON+ECI_TPMODU+ECI_TPCONT
   ECI->( dbSeek(cFILECI + M->A6_COD + M->A6_AGENCIA + M->A6_NUMCON ))

   Do While !ECI->( EoF() ) .AND. ECI->ECI_FILIAL == cFILECI .AND. ECI->ECI_BANCOD == M->A6_COD .AND. ECI->ECI_AGENCI == M->A6_AGENCIA .AND. ECI->ECI_NUMCON == M->A6_NUMCON

      nPos:= aScan(aCols,&("{|X| X["+Str(GDFieldPos("ECI_TPMODU"))+"]+Left(X["+Str(GDFieldPos("ECI_TPCONT"))+"],1) == ECI->ECI_TPMODU+ECI->ECI_TPCONT }"))
      
      If nPos > 0
         //Adiciona o Numero da Conta Contabil encontrado no ECI
         GDFieldPut("ECI_CONTAB", ECI->ECI_CONTAB, nPos)
         If lCpoPortador
            GDFieldPut("ECI_PORTAD", ECI->ECI_PORTAD,nPos)
            GDFieldPut("ECI_TPPORT", ECI->ECI_TPPORT,nPos)
         EndIf
         GDFieldPut("ECI_ALI_WT", "ECI", nPos)
         GDFieldPut("ECI_REC_WT", ECI->(Recno()), nPos)
         aAdd(aRecn,{ nPos, ECI->( RecNo() ) } )//Guarda RecNo
      Endif
      
      ECI->( DbSkip() )
   EndDo

Endif

Return .T.

//TRP- 16/02/07 - Adiciona campos de usuário no Acols
Static Function AddAcols(aCols, nOpc)

   aAdd(aCols[Len(aCols)], Nil)
   aIns(aCols[Len(aCols)], Len(aHeader) + 1)
   aCols[Len(aCols)][Len(aHeader) + 1] := If(nOpc <> 3 .Or. ECI->(Eof()), ECI->(Recno()), 0)

Return .T. 

//Fim do Programa ECOBC400
