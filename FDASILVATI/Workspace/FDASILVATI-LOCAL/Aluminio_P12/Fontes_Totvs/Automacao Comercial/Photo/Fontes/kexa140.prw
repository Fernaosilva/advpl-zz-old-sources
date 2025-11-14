#INCLUDE "KEXA140.CH"
#INCLUDE "RWMAKE.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³KEXA140   ºAutor  ³FABIO FONGARO       º Data ³  07/02/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ PROGRAMA PARA ALTERAR OS PRECOS DOS PRODUTOS NAS           º±±
±±º          ³ FILIAIS SOLICITAS - SOLICITACAO MEXICO                     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP5                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
FUNCTION KEXA140()
     // Levanta as filiais da empresa corrente
     PRIVATE _aFilial := KGeraFilial()
     
     // Seleciona para quais filiais serao atribuidos os precos
     IF !KSelecFilial()
        RETURN
     ENDIF    
     
     // Monta a tela para atribuir os precos   
     KEXA141()
     
RETURN

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³KGeraFilial ºAutor  ³FABIO FONGARO     º Data ³  07/02/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Gera uma matriz contendo os dados das filiais cadastradas  º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP5                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
STATIC FUNCTION KGeraFilial()
       LOCAL _cEmp      := SM0->M0_CODIGO
       LOCAL _nRegistro := SM0->(RECNO())
       LOCAL _nOrdem    := SM0->(INDEXORD())
       LOCAL _aMatriz   := {}
       
       // Posiciona no primeiro registro do arquivo de empresas
       SM0->(DBSETORDER(1))
       SM0->(DBSEEK( _cEmp ))
       SM0->(DBEVAL( {|| AADD(_aMatriz,{.F.,M0_CODFIL,M0_FILIAL})},,{||M0_CODIGO == _cEmp}))
       SM0->(DBSETORDER(_nOrdem))
       SM0->(DBGOTO(_nRegistro))
RETURN _aMatriz       

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³KSelecFilial ºAutor  ³FABIO FONGARO    º Data ³  07/02/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Seleciona as filiais que serao alteradas                   º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP5                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
STATIC FUNCTION KSelecFilial()
       LOCAL oDlg , oAcesso , oSim , oNao , oTodos
       LOCAL _cTitulo := OemToAnsi(STR001) // "Seleciona Filiais"

       PRIVATE _lResp   := .F.
       PRIVATE _lTodos  := .F.
             
       @ 00,00 TO 350,350 DIALOG oDlg TITLE _cTitulo 
      
       oSim   := LoadBitmap(GetResources(), "BR_VERDE")
       oNao   := LoadBitmap(GetResources(), "BR_VERMELHO")
       oAcesso := TWBrowse():New(.5,1,160,115,,{"",OemToAnsi(STR002),OemToAnsi(STR003)},,,,,,,,,,,,,,.F.,,.F.,,.T.,,,) // "Codigo" // "Filial"

       oAcesso:SetArray(_aFilial)
       oAcesso:bLine :={ || {IIF(_aFilial[oAcesso:nAt,1],oSim,oNao),_aFilial[oAcesso:nAt,2],_aFilial[oAcesso:nAt,3]}}
       oAcesso:bLDblClick := { || _aFilial[oAcesso:nAt,1] := IIF(_aFilial[oAcesso:nAt,1],.F.,.T.)   ,;
                               oAcesso:DrawSelect()                                                      ,;
                               _lTodos := .T.                                                            ,;
                               AEVAL(_aFilial,{|aLin| _lTodos := IIF(_lTodos .AND. aLin[1],.T.,.F.)}),;
                               oTodos:Refresh() }

       TBitMap():New(130,10,7,7,"BR_VERDE"     ,,.T.,,,,,,,,,,.T.)
       TBitMap():New(140,10,7,7,"BR_VERMELHO" ,,.T.,,,,,,,,,,.T.)
       @130,20 SAY OemToAnsi(STR004) SIZE 100,7 // "Seleciona a Filial"     
       @140,20 SAY OemToAnsi(STR005) SIZE 100,7 // "Nao seleciona a Filial" 

       @130,90 CHECKBOX OemToAnsi(STR006) VAR _lTodos OBJECT oTodos // "Todas as Filiais" 
       oTodos:blClicked := { || AEVAL(_aFilial,{|aLin| aLin[1] := IIF(_lTodos,.T.,.F.)}),oAcesso:Refresh() }

       @ 160,108 BMPBUTTON TYPE 1 ACTION (_lResp:=KCheca(),IIF(_lResp,oDlg:End(),oDlg:Refresh()))
       @ 160,140 BMPBUTTON TYPE 2 ACTION (_lResp:=.F.,oDlg:End())

       ACTIVATE DIALOG oDlg CENTERED
RETURN _lResp

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³KCheca       ºAutor  ³FABIO FONGARO    º Data ³  07/02/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Verifica se foi selecionada alguma opcao da matriz         º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP5                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
STATIC FUNCTION KCheca()
       LOCAL _lCheca := .F.
       
       AEVAL(_aFilial,{|aLin| _lCheca := IIF(_lCheca .OR. aLin[1],.T.,.F.)})
       IF !_lCheca
          MsgStop(OemToAnsi(STR007),OemToAnsi(STR001)) // "Voce nao selecionou nenhuma filial" // "Seleciona Filiais"
       ENDIF
RETURN _lCheca

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³KEXA141   ºAutor  ³Fabio Fongaro       º Data ³  07/02/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Programa que exibe a tela para alterar os precos           º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP5                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
STATIC FUNCTION KEXA141()
     LOCAL cTab1  := ""
     LOCAL cTab2  := ""
     LOCAL cTab3  := ""
     LOCAL nValor := 0
     LOCAL nMoedaPict  := 1
     
     PRIVATE oDlg , oPreco , oProduto , oDescricao , oMultiline
     PRIVATE cProduto    := CriaVar("B1_COD")
     PRIVATE cDescricao  := CriaVar("B1_DESC")
     PRIVATE aHeader     := {}
     PRIVATE aCols       := {}

     AADD(aHeader,{OemToAnsi(STR008),"cTab1" ,"@!"              ,08,0,".F.","","C",}) // "Tabela"
     AADD(aHeader,{OemToAnsi(STR009),"nValor",PesqPict("SB1","B1_PRV1",13,nMoedaPict),14,2,""   ,"","N",}) //"Preco"   //"@E 99,999,999.99"
     AADD(aHeader,{""               ,"cTab2" ,"@!"              ,02,0,".F.","","C",}) 
     AADD(aHeader,{""               ,"cTab3" ,"@!"              ,02,0,".F.","","C",}) 

     AADD(aCols,{OemToAnsi(STR010),nValor,cTab2,cTab3})	// Tabela 1
     AADD(aCols,{OemToAnsi(STR011),nValor,cTab2,cTab3})	// Tabela 2
     AADD(aCols,{OemToAnsi(STR012),nValor,cTab2,cTab3})	// Tabela 3
     AADD(aCols,{OemToAnsi(STR013),nValor,cTab2,cTab3})	// Tabela 4
     AADD(aCols,{OemToAnsi(STR014),nValor,cTab2,cTab3})	// Tabela 5
     AADD(aCols,{OemToAnsi(STR015),nValor,cTab2,cTab3})	// Tabela 6
     AADD(aCols,{OemToAnsi(STR016),nValor,cTab2,cTab3})	// Tabela 7
     AADD(aCols,{OemToAnsi(STR017),nValor,cTab2,cTab3})	// Tabela 8
     AADD(aCols,{OemToAnsi(STR018),nValor,cTab2,cTab3})	// Tabela 9
     
     @ 00,00 TO 340,315 DIALOG oDlg TITLE OemToAnsi(STR019) // "Ajuste de Preco"
     @ 10,10 SAY OemToAnsi(STR020) SIZE 024,08 // "Produto:"
     @ 25,10 SAY OemToAnsi(STR021) SIZE 024,08 // "Descricao:"
     @ 10,40 GET cProduto          SIZE 055,08 OBJECT oProduto   F3   "SB1" VALID KValidProd() 
     @ 25,40 GET cDescricao        SIZE 100,08 OBJECT oDescricao WHEN .F.
     @ 05,05 TO 40,150 

     @ 45,05 To 145,150 MULTILINE MODIFY VALID .T. OBJECT oMultiline
     oMultiLine:nMax:=9 // Numero maximo de Linhas Permitidas     

     @ 155,090 BMPBUTTON TYPE 1 ACTION KProc()
     @ 155,120 BMPBUTTON TYPE 2 ACTION CLOSE(oDlg)

     ACTIVATE DIALOG oDlg CENTERED
RETURN

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³KValidProdºAutor  ³Fabio Fongaro       º Data ³  07/02/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Valida o conteudo informado no campo do produto            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP5                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
STATIC FUNCTION KValidProd()
       SB1->(DBSETORDER(1))
       WHILE !SB1->(DBSEEK(xFilial("SB1")+cProduto))
             SLK->(DBSETORDER(1))
             IF !SLK->(DBSEEK(xFilial("SLK")+cProduto))
                MsgStop(OemToAnsi(STR022),OemToAnsi(STR023)) // "Produto nao encontrado!" // "Ajuste de Preco"
                RETURN .F.
             ENDIF
             cProduto := SLK->LK_CODIGO
       ENDDO
       cDescricao := SB1->B1_DESC
       oDescricao:Refresh()
       
       // Busca os precos da filial atual, caso tenha
       SB0->(DBSETORDER(1))
       IF SB0->(DBSEEK(xFilial("SB0")+cProduto))
          SB0->(AEVAL(aCols,{|aLin,x| aLin[2]:=B0_PRV&(STR(x,1))}))
          oMultiline:Refresh()
       ENDIF
RETURN .T.       

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³KValidProdºAutor  ³Fabio Fongaro       º Data ³  07/02/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Valida o conteudo informado no campo do produto            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP5                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
STATIC FUNCTION KPROC()
       LOCAL lVazio   := .T.                                                         
       LOCAL lAlgum   := .F.
       LOCAL lZeros   := .F.
       LOCAL lOk      := .F.                         
       LOCAL _cFilial := ""
       LOCAL _nFilial := 0
       
       AEVAL(aCols,{|aLin| lVazio := IIF(lVazio .AND. EMPTY(aLin[2]),.T.,.F.)})
       AEVAL(aCols,{|aLin| lAlgum := IIF(lVazio .OR. EMPTY(aLin[2]),.T.,.F.)})

       // Verifica se deseja informar valor zero em todos os campos de precos
       IF lVazio
          IF MsgYesNo(OemToAnsi(STR024),OemToAnsi(STR023)) // "Deseja realmente informar valor zero para todas as tabelas" // "Ajuste de Preco"
             lZeros := .T.
             lOk    := .T.
          ENDIF
       ELSE
          // Verifica se ira guardar os valores zeros das tabelas ou vai deixar como esta
          IF lAlgum
             lZeros := MsgYesNo(OemToAnsi(STR025),OemToAnsi(STR023)) // "Deseja informar os ZEROS das tabelas de preco. Caso contrario permanecera o valor atual de cada tabela" // "Ajuste de Preco"
          ENDIF   
          lOk := .T.
       ENDIF        
       
       // Se tudo ok, atualiza os precos das filiais
       IF lOk         
       
          // Atualiza os precos nas filiais selecionadas
          FOR _nFilial := 1 TO LEN(_aFilial)
              _cFilial := _aFilial[_nFilial,2]
              
              IF _aFilial[_nFilial,1] // se escolhida
                 SB0->(DBSETORDER(1))
                 IF !SB0->(DBSEEK(_cFilial+cProduto))
                    RECLOCK("SB0",.T.)
                    SB0->B0_FILIAL := _cFilial
                    SB0->B0_COD    := cProduto
                 ELSE
                    RECLOCK("SB0",.F.)
                 ENDIF
                 
                 SB0->(AEVAL(aCols,{|aLin,x| B0_PRV&(STR(x,1)):=IIF(lZeros .OR. aLin[2]>0,aLin[2],B0_PRV&(STR(x,1)))}))
                 SB0->(MSUNLOCK())
              ENDIF
          NEXT _nFilial       
          
          MsgInfo(OemToAnsi(STR026)+ALLTRIM(cProduto)+OemToAnsi(STR027),OemToAnsi(STR023))  // "Preco do produto " // " atualizado!" // "Ajuste de Preco"

          // Zera as variaveis
          cProduto   := CriaVar("B1_COD")
          cDescricao := CriaVar("B1_DESC")
          AEVAL(aCols,{|aLin| aLin[2]:=0})
        
          oMultiline:ForceRefresh()
          oProduto:SetFocus()
          oDlg:Refresh()
       ENDIF
RETURN        
