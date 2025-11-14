#INCLUDE "KEXA145.CH"
#INCLUDE "RWMAKE.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณKEXA145   บAutor  ณFABIO FONGARO       บ Data ณ  07/02/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ PROGRAMA PARA EXPORTAR A ATUALIZACAO DE PRECOS REALIZADA   บฑฑ
ฑฑบ          ณ NO KEXA140.                                                บฑฑ
ฑฑบ          ณ SERAO EXPORTADOS PELAS FILIAIS SELECIONADAS OS ARQUIVOS    บฑฑ
ฑฑบ          ณ DE PRECOS (SB0), DE PRODUTOS (SB1) E CODIGO DE BARRAS (PA7)บฑฑ
ฑฑบ          ณ TODOS OU APENAS OS MODIFICADOS. - SOLICITACAO MEXICO       บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP5                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
FUNCTION KEXA145()               
     PRIVATE _lDisco := .F. // Informar se eh via DISCO ou VIA EMAIL
     PRIVATE _cDiret := "\ENVIAR\"

     // Levanta as filiais da empresa corrente
     PRIVATE _aFilial := KGeraFilial()
     
     // Seleciona para quais filiais serao atribuidos os precos
     IF !KSelecFilial()
        RETURN
     ENDIF    
RETURN

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออหอออออออัออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณKGeraFilial บAutor  ณFABIO FONGARO     บ Data ณ  07/02/02   บฑฑ
ฑฑฬออออออออออุออออออออออออสอออออออฯออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Gera uma matriz contendo os dados das filiais cadastradas  บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP5                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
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
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออออหอออออออัอออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณKSelecFilial บAutor  ณFABIO FONGARO    บ Data ณ  07/02/02   บฑฑ
ฑฑฬออออออออออุอออออออออออออสอออออออฯอออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Seleciona as filiais que serao alteradas                   บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP5                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
STATIC FUNCTION KSelecFilial()
       LOCAL oDlg , oAcesso , oSim , oNao , oTodos , oTodReg
       LOCAL _cTitulo := OemToAnsi(STR001) // "Exporta Tabela de Preco para Filiais"
       
       PRIVATE _lResp   := .F.
       PRIVATE _lTodos  := .F.
       PRIVATE _lTodReg := .F.
                             
       @ 00,00 TO 320,600 DIALOG oDlg TITLE _cTitulo 
       
       @ 15,15 SAY OemToAnsi(STR002) // "   Este programa gera a Tabela de Precos"
       @ 22,15 SAY OemToAnsi(STR003) // "para as filiais selecionadas."
       @ 30,15 SAY OemToAnsi(STR004) // "   Os precos ja devem estar atualizados"
       @ 37,15 SAY OemToAnsi(STR005) // "em suas respectivas filiais."
       @ 45,15 SAY OemToAnsi(STR006) // "   Serao tambem gerados os arquivos de"
       @ 52,15 SAY OemToAnsi(STR037) // "Produtos (SB1) e Cod.Barra (SLK) para"
       @ 59,15 SAY OemToAnsi(STR008) // "cada preco exportado."
       @ 67,15 SAY OemToAnsi(STR009) // "   E possivel enviar apenas os precos"
       @ 74,15 SAY OemToAnsi(STR010) // "atualizados ou todos os precos dos"   
       @ 81,15 SAY OemToAnsi(STR011) // "produtos cadastrados."            
       @ 89,15 SAY OemToAnsi(STR012) // "   Quando seleciona todos os produtos"
       @ 95,15 SAY OemToAnsi(STR013) // "caso nao exista preco cadastrado para"
       @102,15 SAY OemToAnsi(STR014) // "a filial, sera utilizado os dados da"
       @109,15 SAY OemToAnsi(STR015) // "filial atual."                  
       @ 05,10 TO 120,120 TITLE OemToAnsi(STR016) // " Objetivo do Programa "

       oSim    := LoadBitmap(GetResources(), "BR_VERDE")
       oNao    := LoadBitmap(GetResources(), "BR_VERMELHO")           
       oAcesso := TWBrowse():New(.5,16,160,115,,{"",OemToAnsi(STR017),OemToAnsi(STR018)},,,,,,,,,,,,,,.F.,,.F.,,.T.,,,) // "Codigo" // "Filial"

       oAcesso:SetArray(_aFilial)
       oAcesso:bLine :={ || {IIF(_aFilial[oAcesso:nAt,1],oSim,oNao),_aFilial[oAcesso:nAt,2],_aFilial[oAcesso:nAt,3]}}
       oAcesso:bLDblClick := { || _aFilial[oAcesso:nAt,1] := IIF(_aFilial[oAcesso:nAt,1],.F.,.T.)   ,;
                               oAcesso:DrawSelect()                                                      ,;
                               _lTodos := .T.                                                            ,;
                               AEVAL(_aFilial,{|aLin| _lTodos := IIF(_lTodos .AND. aLin[1],.T.,.F.)}),;
                               oTodos:Refresh() }

       TBitMap():New(130,130,7,7,"BR_VERDE"     ,,.T.,,,,,,,,,,.T.)
       TBitMap():New(140,130,7,7,"BR_VERMELHO" ,,.T.,,,,,,,,,,.T.)
       @130,140 SAY OemToAnsi(STR019) SIZE 100,7 // "Seleciona a Filial"     
       @140,140 SAY OemToAnsi(STR020) SIZE 100,7 // "Nao seleciona a Filial" 

       @130,210 CHECKBOX OemToAnsi(STR021) VAR _lTodos OBJECT oTodos // "Todas as Filiais" 
       oTodos:blClicked := { || AEVAL(_aFilial,{|aLin| aLin[1] := IIF(_lTodos,.T.,.F.)}),oAcesso:Refresh() }
               
       @140,210 CHECKBOX OemToAnsi(STR022) VAR _lTodReg OBJECT oTodReg // "Exporta todos os produtos" 
       
       @135,015 BUTTON OemToAnsi(STR023) SIZE 30,13 ACTION (_lDisco:=.F.,_lResp:=KCheca(),IIF(_lResp,(KProc(),oDlg:End()),oDlg:Refresh())) // "E-MAIL" 
       @135,050 BUTTON OemToAnsi(STR024) SIZE 30,13 ACTION (_lDisco:=.T.,_lResp:=KCheca(),IIF(_lResp,(KProc(),oDlg:End()),oDlg:Refresh())) // "DISCO"  
       @135,085 BMPBUTTON TYPE  2 ACTION (_lResp:=.F.,oDlg:End())

       ACTIVATE DIALOG oDlg CENTERED
       
RETURN _lResp

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออออหอออออออัอออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณKCheca       บAutor  ณFABIO FONGARO    บ Data ณ  07/02/02   บฑฑ
ฑฑฬออออออออออุอออออออออออออสอออออออฯอออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Verifica se foi selecionada alguma opcao da matriz         บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP5                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
STATIC FUNCTION KCheca()
       LOCAL _lCheca := .F.
       
       AEVAL(_aFilial,{|aLin| _lCheca := IIF(_lCheca .OR. aLin[1],.T.,.F.)})
       IF !_lCheca
          MsgStop(OemToAnsi(STR025),OemToAnsi(STR026)) // "Voce nao selecionou nenhuma filial" // "Seleciona Filiais"
       ENDIF
RETURN _lCheca


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออออหอออออออัอออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณKProc        บAutor  ณFABIO FONGARO    บ Data ณ  07/02/02   บฑฑ
ฑฑฬออออออออออุอออออออออออออสอออออออฯอออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Inicia a Regua de Controle do Processamento e verifica     บฑฑ
ฑฑบ          ณ os locais para gravacao                                    บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP5                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
STATIC FUNCTION KProc()
       LOCAL _lFaz := .T.               
       
       PRIVATE oDlgRegua,oMtrRegua,oBtnRegua,o2MtrRegua,oSayDesc
       PRIVATE _cFilAtu  := xFilial("SB0")
       PRIVATE _cEmpAtu  := SM0->M0_CODIGO
       PRIVATE _nRegTot  := 0
       PRIVATE _nRegAtu  := 0
       PRIVATE _n2RegAtu := 0
       PRIVATE _n2RegTot := 0
       PRIVATE _lAborta  := .F.
       PRIVATE _cSayDesc := SPACE(2)
       
       // Verifica o total de registros que serao processados
       //AEVAL(_aFilial,{|aLin| _nRegTot += IIF(aLin[1],1,0)})
       _nRegTot := LEN(_aFilial)

       IF !_lDisco // Por Email
          //ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
          //ณ A Exportacao Sera Gravada na Pasta \AP5\ENVIAR.     		   ณ
          //ณ Esta Pasta e utilizada para Envio de Emails.      		   ณ
          //ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
          MontaDir(_cDiret)
       ELSE
           MsgInfo(OemToAnsi(STR027),OemToAnsi(STR001)) // "Insira um Diquete Vazio no Drive A: " // "Exporta Tabela de Preco para Filiais"
           WHILE DISKSPACE(1) <= 1440000
                 IF !MsgYesNo(OemToAnsi(STR028),OemToAnsi(STR001)) // "Nao ha disquete no Drive A: ou o Disquete Nao esta Vazio. Verifique" // "Exporta Tabela de Preco para Filiais"
                    _lFaz := .F.
                    EXIT
                 ENDIF
           ENDDO        
       ENDIF     
       
       // se nao houver nenhum problema, executa o processamento
       IF _lFaz
          @ 00,000 TO  260,400 DIALOG oDlgRegua TITLE OemToAnsi(STR001) // "Exporta Tabela de Preco para Filiais" 
          @ 10,010 SAY OemToAnsi(STR029) SIZE 100,7 // "Transferindo..."
          oMtrRegua := TMeter():New(30,15,{|u| IIF(PCount() == 0,_nRegAtu,_nRegAtu:=u)},100,,170,10,.F.,.T.,,,.F.,,,GetSysColor(2),GetSysColor(),.T.)
          @ 20,010 TO  50,190
          @ 60,010 SAY _cSayDesc SIZE 200,7 OBJECT oSayDesc
          o2MtrRegua := TMeter():New(80,15,{|u| IIF(PCount() == 0,_n2RegAtu,_n2RegAtu:=u)},100,,170,10,.F.,.T.,,,.F.,,,GetSysColor(2),GetSysColor(),.T.)
          @ 70,010 TO  100,190

          @ 110,160 BMPBUTTON TYPE 2 ACTION (_lAborta:=.T.,oDlgRegua:End()) OBJECT oBtnRegua 
          SETKEY(27,oBtnRegua:bAction)      
          
          oDlgRegua:bStart := {|| CursorWait(),KCopia(),CursorArrow(),oDlgRegua:End()}
          ACTIVATE DIALOG oDlgRegua CENTERED
       ENDIF
RETURN

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออออหอออออออัอออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณKCopia       บAutor  ณFABIO FONGARO    บ Data ณ  07/02/02   บฑฑ
ฑฑฬออออออออออุอออออออออออออสอออออออฯอออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Efetua os processamentos de copia para pasta \ENVIAR ou    บฑฑ
ฑฑบ          ณ para disco A:                                              บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP5                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
STATIC FUNCTION KCopia()
       LOCAL _nAux := 0
       
       IF _lAborta
          RETURN
       ENDIF
       
       oMtrRegua:SET(0)
       
       FOR _nAux := 1 TO _nRegTot   
           IF _lAborta
              EXIT
           ENDIF
           
           // Gera os arquivos
           IF _aFilial[_nAux,1]
              KGeraArq(_nAux)
           ENDIF   
           
           _nRegAtu :=((_nAux/_nRegTot)*100)
           oMtrRegua:SET(_nRegAtu)
           oMtrRegua:Refresh()
       NEXT _nAux    
       
       IF _lAborta
          MsgStop(OemToAnsi(STR030),OemToAnsi(STR001)) // "A operacao foi abortada!"  // "Exporta Tabela de Preco para Filiais"
       ENDIF
RETURN       

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออออหอออออออัอออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณKGeraArq     บAutor  ณFABIO FONGARO    บ Data ณ  07/02/02   บฑฑ
ฑฑฬออออออออออุอออออออออออออสอออออออฯอออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Gera os arquivos SB0, SB1, SLK para as filiais             บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP5                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
STATIC FUNCTION KGeraArq(_nFil)
       LOCAL _nRecSB0   := SB0->(RECNO())
       LOCAL _nRecSB1   := SB1->(RECNO())
       LOCAL _nRecSLK   := SLK->(RECNO())
       LOCAL _nOrdSB0   := SB0->(INDEXORD())
       LOCAL _nOrdSB1   := SB1->(INDEXORD())
       LOCAL _nOrdSLK   := SLK->(INDEXORD())          
       LOCAL _cSufixo   := _cEmpAtu+_aFilial[_nFil,2]+STRZERO(DAY(dDataBase),2)
       LOCAL _cArqSB0   := _cDiret+"B0"+_cSufixo+".TRF"
       LOCAL _cArqSB1   := _cDiret+"B1"+_cSufixo+".TRF"
       LOCAL _cArqSLK   := _cDiret+"LK"+_cSufixo+".TRF"
       LOCAL _lSB0Apaga := .F.
       LOCAL _lSB1Apaga := .F.
       LOCAL _lSLKApaga := .F.
       
       PRIVATE _cBuscaFil := _aFilial[_nFil,2]
       
       // Atualiza mensagem da segunda regua de controle
       oSayDesc:cCaption := OemToAnsi(STR031)+ALLTRIM(_aFilial[_nFil,3]) // "Processando Filial "
       oSayDesc:Refresh()
       
       // Cria os arquivos que serao gerados
       DBSELECTAREA("SB0")
       DBSETORDER(1)
       COPY STRUCTURE TO &_cArqSB0
       DBUSEAREA(.T.,,_cArqSB0,"TSB0",.F.)
                                       
       DBSELECTAREA("SB1")
       DBSETORDER(1)
       COPY STRUCTURE TO &_cArqSB1
       DBUSEAREA(.T.,,_cArqSB1,"TSB1",.F.)

       DBSELECTAREA("SLK")
       DBSETORDER(2)
       COPY STRUCTURE TO &_cArqSLK
       DBUSEAREA(.T.,,_cArqSLK,"TSLK",.F.)
       
       /*
        Se nao for todos os registros, vai buscar em cada filial, qual os registros
        de precos (SB0) foram alterados (USERLGI e USERLGA), e gerar o arquivo respectivo.

        Se for todos os registro, vai gerar dados para todos os registros do SB1
        para a filial escolhida
        
        Quando nao encontra o SB0 ou o SLK na filial desejada, procura na filial 
        atual. Isto serve para o caso do usuario ter os precos e codigos de barra
        gerados apenas na filial atual 
       */
       
       IF !_lTodReg
          DBSELECTAREA("SB0")
          DBSEEK(_cBuscaFil)
          KProcReg("SB0","SB0->B0_FILIAL == _cBuscaFil")
       ELSE 
          DBSELECTAREA("SB1")
          DBGOTOP()
          KProcReg("SB1")
       ENDIF
       
       // Verifica se nao foram haviam dados
       lSB0Apaga := IIF(TSB0->(LASTREC())>0,.F.,.T.)
       lSB1Apaga := IIF(TSB1->(LASTREC())>0,.F.,.T.)
       lSLKApaga := IIF(TSLK->(LASTREC())>0,.F.,.T.)
       
       // Fecha os arquivos gerados
       TSB0->(DBCLOSEAREA())
       TSB1->(DBCLOSEAREA())
       TSLK->(DBCLOSEAREA())
       
       // Se solicitado em disco, copia os arquivos para o Drive A:
       IF _lDisco .AND. !_lAborta
          MsgInfo(OemToAnsi(STR032)+ALLTRIM(_aFilial[_nFil,3])+OemToAnsi(STR033),OemToAnsi(STR034)) // "Coloque o disco para a Filial " // " no drive A:"  // "Atencao !!!"
          
          IF !_lAborta .AND. !lSB0Apaga
             KCopyDisk(_cArqSB0)
          ENDIF

          IF !_lAborta .AND. !lSB1Apaga
             KCopyDisk(_cArqSB1)
          ENDIF
          
          IF !_lAborta .AND. !lSLKApaga
             KCopyDisk(_cArqSLK)
          ENDIF
       ENDIF
       
       // Apaga os arquivos em branco
       EVAL({|| IIF(lSB0Apaga,FERASE(_cArqSB0),)}) 
       EVAL({|| IIF(lSB1Apaga,FERASE(_cArqSB1),)}) 
       EVAL({|| IIF(lSLKApaga,FERASE(_cArqSLK),)}) 
       
       // Restaura Posicionamento dos Alias utilizados
       SB0->(DBSETORDER(_nOrdSB0)) ; SB0->(DBGOTO(_nRecSB0))
       SB1->(DBSETORDER(_nOrdSB1)) ; SB1->(DBGOTO(_nRecSB1))
       SLK->(DBSETORDER(_nOrdSLK)) ; SLK->(DBGOTO(_nRecSLK))
RETURN       

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออออหอออออออัอออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณKGeraReg     บAutor  ณFABIO FONGARO    บ Data ณ  07/02/02   บฑฑ
ฑฑฬออออออออออุอออออออออออออสอออออออฯอออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Copia o registro de um arquivo de origem (_cOrg) para      บฑฑ
ฑฑบ          ณ um arquivo de destino (_cDes)                              บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP5                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
STATIC FUNCTION KGeraReg(_cOrg,_cDes)
       LOCAL _nCampo    := 0
       LOCAL _cCampo    := ""

       // Gera o registro
       (_cDes)->(DBAPPEND())

       FOR _nCampo := 1 TO (_cOrg)->(FCOUNT())
           _cCampo := (_cOrg)->(FIELDNAME(_nCampo))

/*           
           // Limpa os registros de USERLGI e USERLGA para nao enviar novamente
           IF ("USERLGI" $ _cCampo) .OR.;
              ("USERLGA" $ _cCampo) .OR.;
              ("USELGI"  $ _cCampo) .OR.;
              ("USELGA"  $ _cCampo)
              
              RECLOCK(_cOrg,.F.)
              (_cOrg)->&_cCampo := ""
              (_cOrg)->(MSUNLOCK())
           ENDIF
*/
			// Marca o registro como exportado. Nas versoes 609 e 710
			// e gravada a data no campo MSEXP
			If ("MSEXP" $ _cCampo)
				RecLock(_cOrg,.F.)
				(_cOrg)->&_cCampo := DTOS(dDataBase)
				(_cOrg)->(MsUnlock())
			EndIf           
           (_cDes)->&_cCampo := (_cOrg)->&_cCampo
       NEXT _nCampo 
RETURN       

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออออหอออออออัอออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณKProcReg()   บAutor  ณFABIO FONGARO    บ Data ณ  07/02/02   บฑฑ
ฑฑฬออออออออออุอออออออออออออสอออออออฯอออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Efetua a criacao dos registros de acordo com a opcao       บฑฑ
ฑฑบ          ณ do usuario.                                                บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP5                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
STATIC FUNCTION KProcReg(_cAlias,_cCondicao)
       LOCAL _nCont := 0
       
       PRIVATE _cFilOk := SPACE(2) // Variavel para indicar em qual filial foi encontrada a informacao
       
       // Ajusta a Condicao
       _cCondicao := IIF(_cCondicao==NIL,".T.",_cCondicao)
       
       // Inicia a segunda regua de controle
       o2MtrRegua:SET(0)
       IF _lTodReg
          _n2RegTot := SB1->(LASTREC())
       ELSE
          DBSELECTAREA("SB0")
          DBSEEK(_cBuscaFil)
          COUNT TO _n2RegTot WHILE B0_FILIAL == _cBuscaFil
          DBSEEK(_cBuscaFil)
       ENDIF

       // Processa os registros baseados no SB0       
       IF !_lTodReg                                        
          WHILE !(_cAlias)->(EOF()) .AND. &(_cCondicao)

                IF _lAborta // Se desejar cancelar
                   EXIT
                ENDIF
          
//                IF !SB0->(EMPTY(B0_USERLGI)) .OR. !SB0->(EMPTY(B0_USERLGA))
					 If SB0->(Empty(B0_MSEXP))		//Nas versoes 609 e 710 e verificado se o campo MSEXP esta vazio para exportar
                   KGeraReg("SB0","TSB0")
          
                   // Procura o SB1 e grava
                   IF SB1->(DBSEEK(xFilial("SB1")+SB0->B0_COD))
                      KGeraReg("SB1","TSB1")
                   ENDIF
          
                   // Procura o SLK e grava
                   _cFilOk := _cBuscaFil
                   IF !SLK->(DBSEEK(_cBuscaFil+SB0->B0_COD))
                       SLK->(DBSEEK(_cFilAtu+SB0->B0_COD))
                      _cFilOk := _cFilAtu
                   ENDIF
          
                   // Se encontrou grava todos os codigos de barra que o produto tiver
                   IF SLK->(FOUND())
                      SLK->(DBEVAL( {|| KGeraReg("SLK","TSLK"),TSLK->LK_FILIAL:=_cBuscaFil},,;
                                     {|| LK_FILIAL == _cFilOk .AND. LK_CODIGO == SB0->B0_COD} ))
                   ENDIF
                ENDIF 
               
                (_cAlias)->(DBSKIP())
                _nCont ++
               
                // Atualiza a 2a. regua de controle
                _n2RegAtu :=((_nCont/_n2RegTot)*100)
                o2MtrRegua:SET(_n2RegAtu)
                o2MtrRegua:Refresh()
          ENDDO
            
       // Processa os registros baseados no SB1
       ELSE   
          WHILE !(_cAlias)->(EOF()) .AND. &(_cCondicao)

                IF _lAborta // Se desejar cancelar
                   EXIT
                ENDIF
                
                // Procura no SB0 e grava
                _cFilOk := _cBuscaFil
                IF !SB0->(DBSEEK(_cBuscaFil+SB1->B1_COD))
                   SB0->(DBSEEK(_cFilAtu+SB1->B1_COD))
                   _cFilOk := _cFilAtu
                ENDIF
          
                // Se encontrou grava o preco encontrado.
                IF SB0->(FOUND())
                   KGeraReg("SB1","TSB1")
                   KGeraReg("SB0","TSB0")
                   TSB0->B0_FILIAL := _cBuscaFil
          
                   // Procura o SLK e grava
                   _cFilOk := _cBuscaFil
                   IF !SLK->(DBSEEK(_cBuscaFil+SB1->B1_COD))
                      SLK->(DBSEEK(_cFilAtu+SB1->B1_COD))
                      _cFilOk := _cFilAtu
                   ENDIF
          
                   // Se encontrou grava todos os codigos de barra que o produto tiver
                   IF SLK->(FOUND())
                      SLK->(DBEVAL( {|| KGeraReg("SLK","TSLK"),TSLK->LK_FILIAL:=_cBuscaFil},,;
                                     {|| LK_FILIAL == _cFilOk .AND. LK_CODIGO == SB1->B1_COD} ))
                   ENDIF
                ENDIF   
                
                (_cAlias)->(DBSKIP())
                 _nCont ++
               
                // Atualiza a 2a. regua de controle
                _n2RegAtu :=((_nCont/_n2RegTot)*100)
                o2MtrRegua:SET(_n2RegAtu)
                o2MtrRegua:Refresh()
          ENDDO
       ENDIF
       
       // Atualiza 2a. regua de controle
       _n2RegAtu :=100
       o2MtrRegua:SET(_n2RegAtu)
       o2MtrRegua:Refresh()
RETURN          

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออออหอออออออัอออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณKCopyDisk    บAutor  ณFABIO FONGARO    บ Data ณ  07/02/02   บฑฑ
ฑฑฬออออออออออุอออออออออออออสอออออออฯอออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Copia o arquivo gerado para o Drive A:                     บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP5                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
STATIC FUNCTION KCopyDisk(_cArquivo) 
       LOCAL _cDestino := STUFF(_cArquivo,AT(_cDiret,_cArquivo),LEN(_cDiret),"A:\")
             
       WHILE .T.
             IF	__COPYFILE(_cArquivo,_cDestino) == .F.
                IF MsgYesNo(OemToAnsi(STR035)+_cArquivo+OemToAnsi(STR036),OemToAnsi(STR034)) // "O Arquivo " // " nao pode ser copiado para o Drive A: Verifique o espaco em Disco" // "Atencao!!!"
                   LOOP
                ELSE
                   _lAborta := .T.   
                ENDIF
             ENDIF
             EXIT
       ENDDO
RETURN