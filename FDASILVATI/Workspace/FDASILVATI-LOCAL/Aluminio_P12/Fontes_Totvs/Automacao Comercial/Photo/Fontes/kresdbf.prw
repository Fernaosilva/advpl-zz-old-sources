#include "kresdbf.ch"
#include "protheus.ch"
#include "tbiconn.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณKRESDBF   บAutor  ณFabio Fongaro       บFecha ณ  12-26-02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Programa para refazer uma base de dados a partir           บฑฑ
ฑฑบ          ณ do SX3 ou da propria estrutura.                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP5                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑณ                         ATUALIZACOES SOFRIDAS                         ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณProgramador ณ Data   ณ BOPS ณ           Motivo da Alteracao            ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤลฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณMagh Moura  ณ01.06.05ณ082588ณAlterada atribuicao da variavel           ณฑฑ
ฑฑณ            ณ        ณ      ณde _aOpc:= {""} para _aOpc:= {}           ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿

*/
Function KRESDBF(cInternet, cPonto, lPar)

Local 	cFil	:= "XXXXXX"     //Codigo da Filial
Local 	cRDD 	:= "" 			//Verifica qual o tipo de conexao

PRIVATE _oDlg   , _oFont  , _oBmp      , _oObj   , _oCbx  , _oGrp , _oLbx ,;
		_oTodos , _oNivel , _oConfirma , _oMtr1  , _oMtr2 , _oMsg , _oFim

PRIVATE _lTodos := .F.
PRIVATE _lNivel := .F.
PRIVATE _cEmp   := "XXXXXX"
PRIVATE _cOpc   := "XXXXXX"    
PRIVATE _cMsg   := OemToAnsi(STR0001) // "Processando: "
PRIVATE _nMtr1  := 0
PRIVATE _nMtr2  := 0
PRIVATE _aEmp   := {}
PRIVATE _aOpc   := {} 
PRIVATE _aBase  := {{.F.," "," "}}

PRIVATE _oSim   := LoadBitmap(GetResources(), "LBTIK")
PRIVATE _oNao   := LoadBitmap(GetResources(), "LBNO")

Private _aArq 	:= {}
     
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Define o driver a ser usado ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	#IFDEF TOP
		cRDD := "TOPCONN"
	#Else
		#IFDEF BTV
			cRDD := "BTVCDX"
		#Else
			#IFDEF CTREE
				cRDD := "CTREECDX"
			#Else
				cRDD := RDDSetDefault()
			#ENDIF
		#ENDIF
	#ENDIF
	
	  lPar := IIF(lPar==NIL,.T.,lPar)
	  	
	  Set Delete ON     
	  
     // Verifica as empresas disponiveis
     DBUSEAREA(.T.,,"SIGAMAT.EMP","SM0")
     DbSetIndex("SIGAMAT.IND")
     DbGoTop()                         
     While !EOF()                    
           If File("SX2"+SM0->M0_CODIGO+"0.DBF")
              If SM0->M0_CODIGO != _cEmp
                 AADD(_aEmp,{SM0->M0_NOME,SM0->M0_CODIGO,SM0->M0_CODFIL})
                 AADD(_aOpc,SM0->M0_NOME)
                 _cEmp := SM0->M0_CODIGO
                 cFil  := SM0->M0_CODFIL
              EndIf   
           EndIf   
           DbSkip()
     EndDo
     DBCLOSEAREA()                       

    Set Delete Off
    
     // Monta a janela
     DEFINE FONT _oFont NAME "Arial" SIZE 0,-12 BOLD 
     DEFINE DIALOG _oDlg FROM 000,000 TO 500,500 TITLE OemToAnsi(STR0002) PIXEL // "Atualizador de Base de Dados (KRMS)"

     @ 000,000 BITMAP _oBmp RESNAME "PROJETOAP" OF _oDlg SIZE 070,500 NOBORDER WHEN .F. PIXEL 

     @ 005,055 SAY _oObj VAR OemToAnsi(STR0003) SIZE 060,007 OF _oDlg PIXEL FONT _oFont // "Empresa:"
     @ 030,055 SAY _oObj VAR OemToAnsi(STR0004) SIZE 080,007 OF _oDlg PIXEL FONT _oFont // "Sele็ใo de Arquivos:"
     @ 190,055 SAY _oMsg VAR _cMsg              SIZE 180,007 OF _oDlg PIXEL FONT _oFont

     @ 015,055 COMBOBOX _oCbx VAR _cOpc ITEMS _aOpc SIZE 187,040 OF _oDlg PIXEL FONT _oFont ON CHANGE KBase(@cFil)
     
     @ 040,055 LISTBOX _oLbx FIELDS HEADER "",OemToAnsi(STR0005) SIZE 185,120 OF _oDlg PIXEL // "Arquivos"
     _oLbx:SetFont(_oFont)
     _oLbx:SetArray(_aBase)
     _oLbx:bLine := { || {IIF(_aBase[_oLbx:nAt,1],_oSim,_oNao),_aBase[_oLbx:nAt,2]}}
     _oLbx:bLDblClick := { || _aBase[_oLbx:nAt,1] := IIF(_aBase[_oLbx:nAt,1],.F.,.T.)               ,;
                               _oLbx:DrawSelect()                                                      ,;
                               _lTodos := .T.                                                          ,;
                               AEVAL(_aBase,{|aLin| _lTodos := IIF(_lTodos .AND. aLin[1],.T.,.F.)})  ,;
                               _oTodos:Refresh() }

     @ 165,055 CHECKBOX _oTodos VAR _lTodos PROMPT OemToAnsi(STR0006) SIZE 080,007 FONT _oFont OF _oDlg PIXEL ON CLICK (AEVAL(_aBase,{|aLin| aLin[1] := IIF(_lTodos,.T.,.F.)}),_oLbx:Refresh()) // "Marca todos os arquivos"
	
	//"Base de Dados TopConnect - nใo existe baixo nivel","Op็ใo Invalida"
    
     @ 175,055 CHECKBOX _oNivel VAR _lNivel PROMPT OemToAnsi(STR0007) SIZE 150,007 FONT _oFont OF _oDlg PIXEL ON CLICK (_lNivel := IIF(cRDD <> "TOPCONN",_lNivel,(MsgInfo(STR0024,STR0025),.F.)),_oNivel:Refresh())//Refaz os arquivos em modo "baixo nivel"
               
     @ 200,055 METER _oMtr1 VAR _nMtr1 TOTAL 100 SIZE 185,007 OF _oDlg PIXEL
     @ 210,055 METER _oMtr2 VAR _nMtr2 TOTAL 100 SIZE 185,007 OF _oDlg PIXEL

     DEFINE SBUTTON _oConfirma FROM 230,185 TYPE 1 ENABLE OF _oDlg PIXEL ACTION KProcessa(cFil,cRDD)
     DEFINE SBUTTON _oFim      FROM 230,215 TYPE 2 ENABLE OF _oDlg PIXEL ACTION _oDlg:END()
     
     _oLbx:Disable()
     _oTodos:Disable() 
     _oNivel:Disable()                       
     _oMsg:Disable()
     _oMtr1:Disable()
     _oMtr2:Disable()
     _oConfirma:Disable()

	  If lPar	
	     ACTIVATE DIALOG _oDlg CENTERED ON INIT KLogin()
	  Else
	     ACTIVATE DIALOG _oDlg CENTERED	  
	  EndIf

Return NIL      


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณKArquivos บAutor  ณFabio Fongaro       บFecha ณ  12-27-02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Verifica que arquivos pertencem ao SIGALOJA.MNU            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP5                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function KArquivos()
       Local _aResp := {}
       Local _nTam  := 0
       Local _nLid  := 0
       Local _nHdl  := 0 
       Local _nCont := 0
       Local _cArq  := ""
       Local _cMnu  := OemToAnsi(STR0008) // "SIGALOJA.MNU"
       Local _lFim  := .T.
       
       // Abre o arquivo de menu
       _nHdl := FOPEN(_cMnu,0)
       _nTam := FSEEK(_nHdl,0,2)
       
             
       // Varre o arquivo de menu
       FSEEK(_nHdl,0)
       While _nTam > _nLid .AND. _lFim
       
             // Posiciona no local certo
             FSEEK(_nHdl,31,1)  
             _nLid += 31
             
             // Le a linha do menu - permite 30 caracteres
             _cArq := SPACE(90)
             If FREAD(_nHdl,@_cArq,90) != 90
                _lFim := .F.
                Exit
             EndIf  
             _nLid += 90
             
             // Verifica se ja foi definido e se nao sao apenas pontos.
             For _nCont := 1 To 90 STEP 3
                 If ASCAN(_aResp,SUBS(_cArq,_nCont,3)) == 0 .AND. AT(".",SUBS(_cArq,_nCont,3))==0
                    AADD(_aResp,SUBS(_cArq,_nCont,3))
                 EndIf
             Next _nCont
             
             // Vai ate o fim do arquivo
             While .T.            
                   _cArq := SPACE(1)
                   If FREAD(_nHdl,@_cArq,1) != 1
                      _lFim := .F.
                      Exit
                   EndIf
                   _nLid ++
             
                   If _cArq == CHR(10) // Fim da Linha
                      Exit
                   EndIf   
             EndDo     
       EndDo
       FCLOSE(_nHdl)
Return _aResp                 


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณKBASE()   บAutor  ณFabio Fongaro       บFecha ณ  12-27-02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบParametrosณExpC1 - Codigo da Filial                                    บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบDesc.     ณ Monta matriz de exibicao dos arquivos que podem ser        บฑฑ
ฑฑบ          ณ refeitos de acordo com a empresa selecionada.              บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP5                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function KBASE(cFil)
       Local _cSX2 := ""
       Local _nEmp := 0
//       Local _aArq := {}
       
       // Apenas se foi escolhida alguma opcao
       If Empty(_cOpc) 
          KInicio()

       Else
          _nEmp := ASCAN(_aEmp,{|x| ALLTRIM(_cOpc)$x[1] })
          _cEmp := _aEmp[_nEmp,2]
          cFil  := _aEmp[_nEmp,3]
          _cSX2 := "SX2"+_cEmp+"0"

		  //Se ja montou matriz com os arquivos nao e'necessario refazer
		  If Len(_aArq) <= 0	       
	          // Levanta todos os arquivos utilizados pelo SIGALOJA.XNU
	          _aArq := KResTabela("SIGALOJA.XNU","Tables") 		//KArquivos() - Substituida
          EndIf
                
          // Zera a variavel do ListBox
          _aBase := {}        
          
          // Abre o arquivo SX2 
          DBUSEAREA(.T.,,_cSX2,"SX2")
          If !File(_cSX2+".CDX")
             INDEX ON X2_CHAVE TAG SX20101 TO &_cSX2
          EndIf
          DbSetIndex(_cSX2)   
          DbsetOrder(1)
          DbGoTop()
          
          // Armazena na matriz os arquivos utilizados
          While !EOF()
                If ASCAN(_aArq,SX2->X2_CHAVE) != 0
                   AADD(_aBase , { .F. , SX2->X2_CHAVE+" - "+SX2->X2_NOME , ALLTRIM(SX2->X2_PATH)+ALLTRIM(SX2->X2_ARQUIVO) })
                EndIf
                DbSkip()
          EndDo
          DBCLOSEAREA()   

          _oLbx:SetArray(_aBase)
          _oLbx:bLine := { || {IIF(_aBase[_oLbx:nAt,1],_oSim,_oNao),_aBase[_oLbx:nAt,2]}}
          _oLbx:bLDblClick := { || _aBase[_oLbx:nAt,1] := IIF(_aBase[_oLbx:nAt,1],.F.,.T.)               ,;
                                   _oLbx:DrawSelect()                                                      ,;
                                   _lTodos := .T.                                                          ,;
                                   AEVAL(_aBase,{|aLin| _lTodos := IIF(_lTodos .AND. aLin[1],.T.,.F.)})  ,;
                                   _oTodos:Refresh() }
          _oLbx:Refresh()
          _oTodos:Refresh()
          _oNivel:Refresh()
          _oLbx:Enable()
          _oTodos:Enable() 
          _oNivel:Enable()
          _oConfirma:Enable()

       EndIf
Return NIL       

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออหอออออออัอออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณKProcessa()บAutor  ณFabio Fongaro      บFecha ณ  12-27-02   บฑฑ
ฑฑฬออออออออออุอออออออออออสอออออออฯอออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบParametrosณExpC1 - Codigo da Filial                                    บฑฑ
ฑฑบ          ณExpC2 - Qual a conexao   					 				  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบDesc.     ณ Efetua o processamento da atualizacao das bases de dados   บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP5                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function KProcessa(cFil,cRDD)
       Local _lSelecionou := (ASCAN(_aBase, {|x| x[1]==.T.}) != 0)             
       Local _nTotArq     := 0
       Local _nCont       := 0              
       Local _nAux        := 0

       If _lSelecionou                                                      
			// Prepara o ambiente para ser inicializado
			PREPARE ENVIRONMENT EMPRESA _cEmp FILIAL cFil
       
          // Habilita os objetos da tela
          _oMsg:Enable()
          _oMtr1:Enable()
          _oMtr2:Enable()              
          _oConfirma:Disable()
          _oFim:Disable()
          
          // Qtde de registros que serao lidos
          AEVAL(_aBase, {|x| _nTotArq += IIF(x[1],1,0)})
          
          // Inicia os objetos de regua
          _nMtr1 := 0
          _oMtr1:Set(_nMtr1)
          _oMtr1:Refresh()  
          
          _nMtr2 := 0
          _oMtr2:Set(_nMtr2)
          _oMtr2:Refresh()
          
          DbSelectArea("SX3")
          DbSetOrder(1)
          DbGoTop()

          // Processa os arquivos selecionados
          For _nCont := 1 To LEN(_aBase)                  

              // Se foi selecionado
              If _aBase[_nCont,1]
                 _nAux ++
                 _cMsg  := OemToAnsi(STR0001)+_aBase[_nCont,2] // "Processando:  "
                 _oMsg:Refresh()
               
                 _nMtr1 := ROUND((_nAux/_nTotArq)*100,0)
                 _oMtr1:Set(_nMtr1)
                 _oMtr1:Refresh()
                           
                 // funcao que refaz o arquivo                         
                 #IFDEF TOP
                 	MudaEstrutura(SUBSTR(_aBase[_nCont,2],1,3),_aBase[_nCont,3],cRDD)
                 #Else
	                 KAtualiza(SUBSTR(_aBase[_nCont,2],1,3),_aBase[_nCont,3])
	             #ENDIF               
	             
               EndIf
          Next _nCont

          // Finaliza a regua de processamento
          _nMtr1 := 100
          _oMtr1:Set(_nMtr1)
          _oMtr1:Refresh()

          // Fecha o ambiente
          RESET ENVIRONMENT
          
          MsgInfo(OemToAnsi(STR0009),OemToAnsi(STR0010)) // "Opera็ใo concluํda!" "Sele็ใo de Arquivo"
          KInicio()
       Else
          MsgStop(OemToAnsi(STR0011),OemToAnsi(STR0010)) // "Voc๊ nใo selecionou nenhum arquivo!"
       EndIf            

Return NIL          

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณKInicio   บAutor  ณFabio Fongaro       บFecha ณ  12-27-02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Restaura o dialogo como tela inicial                       บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP5                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function KInicio()
       _aBase  := {{.F.," "," "}}
       _cOpc   := ""
       _lTodos := .F.
       _lNivel := .F.
       _cMsg   := OemToAnsi(STR0001) // "Processando: "
       _nMtr1  := 0
       _nMtr2  := 0
       _oLbx:nAt := 1   
       _oLbx:SetArray(_aBase)
       _oLbx:bLine := { || {IIF(_aBase[_oLbx:nAt,1],_oSim,_oNao),_aBase[_oLbx:nAt,2]}}
       _oLbx:bLDblClick := { || _aBase[_oLbx:nAt,1] := IIF(_aBase[_oLbx:nAt,1],.F.,.T.)               ,;
                                 _oLbx:DrawSelect()                                                      ,;
                                 _lTodos := .T.                                                          ,;
                                 AEVAL(_aBase,{|aLin| _lTodos := IIF(_lTodos .AND. aLin[1],.T.,.F.)})  ,;
                                 _oTodos:Refresh() }
       _oMtr1:Set(_nMtr1)
       _oMtr2:Set(_nMtr2)
       
       _oLbx:Disable()
       _oTodos:Disable()
       _oNivel:Disable()
       _oMtr1:Disable()
       _oMtr2:Disable()
       _oMsg:Disable()
       _oConfirma:Disable()

       _oFim:Enable()
       _oCbx:Enable()
       _oCbx:SetFocus()

       _oCbx:Refresh()
       _oLbx:Refresh()
       _oTodos:Refresh()
       _oNivel:Refresh()
       _oMtr1:Refresh()
       _oMtr2:Refresh()
       _oMsg:Refresh()
Return NIL

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณKAtualiza บAutor  ณFabio Fongaro       บFecha ณ  12-27-02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Efetua o APPEND dos registros para o novo arquivo          บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP5                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function KAtualiza(_cAlias,_cNomArq)
       Local _cOldArq   := _cNomArq+".##F"
       Local _cNewArq   := _cNomArq+".DBF"
       Local _cCdxArq   := _cNomArq+".CDX"
       Local _cBuffer   := 0
       Local _nBuffer   := 0
       Local _nHandle   := 0
       Local _nLidos    := 0
       Local _nTam      := 0
       Local _nPos      := 0
       Local _nX        := 0
       Local _lFim      := .F.
       Local _lPri      := .T.
       Local _lCont     := .T.
       Local _lDeletado := .F.

       PRIVATE _aEstrut := {}                         
       PRIVATE _cStr    := _cAlias
       
       // Verifica se existe o arquivo .DBF
       If !File(_cNewArq)
          MsgStop(OemToAnsi(STR0012)+_cNewArq+OemToAnsi(STR0013),OemToAnsi(STR0010)) // "O arquivo " " nใo existe. Nใo ้ possivel atualizar este arquivo."
       Else                                
       
          // Exclui o arquivo de indice para gerar na proxima vez que entrar no protheus
          If File(_cCdxArq)       
             FERASE(_cCdxArq)
          EndIf
          
          // Renomeia o arquivo atual .DBF para evitar problemas - apaga o backup anterior
          If File(_cOldArq)
             If !MsgYesNo(OemToAnsi(STR0014)+_cOldArq+OemToAnsi(STR0015),OemToAnsi(STR0010)) // "Ja existe o arquivo " " - Deseja Continuar?"
                _lCont := .F.
             Else
                FERASE(_cOldArq)
             EndIf
          EndIf
          
          // Se deseja continuar
          If _lCont   
             FRENAME(_cNewArq,_cOldArq)   
          
             // Monta a Estrutura do Arquivo
             DbSelectArea("SX3")
             If !MsSeek(_cAlias)
                MsgStop(OemToAnsi(STR0016)+_cAlias+OemToAnsi(STR0017),OemToAnsi(STR0010)) // "O alias " " nใo existe no SX3!"
             Else    
                DBEVAL( {|| AADD(_aEstrut,{SX3->X3_CAMPO,SX3->X3_TIPO,SX3->X3_TAMANHO,SX3->X3_DECIMAL})} ,;
                        {|| SX3->X3_ARQUIVO == _cStr .AND. SX3->X3_CONTEXT != "V" })
                      
                DBCREATE(_cNewArq,_aEstrut)
                DBUSEAREA(.T.,,_cNewArq,"NEW")
                DbSelectArea("NEW")
                
                // Limpa a regua de contagem
                _nMtr2 := 0
                _oMtr2:Set(_nMtr2)
                _oMtr2:Refresh()
               
                // Appenda os dados do arquivo anterior
                If !_lNivel
                   Append From &_cOldArq For KRegua()  
                Else         
                   _nHandle := FOPEN(_cOldArq,0)
                   If FERROR() != 0
                      MsgStop(OemToAnsi(STR0018)+_cOldArq,OemToAnsi(STR0010)) // "Nใo foi possํvel abrir o arquivo "
                   EndIf                 
                   
                   // Monta a estrutura do arquivo atual existente
                   _nTam    := FSEEK(_nHandle,0,2)  
                   _aEstrut := {}
                   _lPri    := .T.
                   _lFim    := .F.
                   
                   // posiciona no inicio do arquivo
                   FSEEK(_nHandle,0)
                   While !_lFim
                         _nBuffer := 32
                         _cBuffer := SPACE(32)
                        
                         If FREAD(_nHandle,@_cBuffer,_nBuffer) != _nBuffer
                            Exit
                         EndIf   
                      
                         If _lPri // Se for a primeira vez, ignora porque e o comeco do arquivo
                            _lPri := .F.
                            Loop
                         EndIf                                    
                      
                         // Se for diferente destes caracteres eh porque chegou ao fim do cabecalho
                         If !(SUBSTR(_cBuffer,1,1) $ "ABCDEFGHIJKLMNOPQRSTUVWXYZ1234567890_")    
                            Exit
                         EndIf
                       
                         AADD(_aEstrut,{ SUBSTR(_cBuffer,1,10) , SUBSTR(_cBuffer,12,1) , ASC(SUBSTR(_cBuffer,17,1)) , ASC(SUBSTR(_cBuffer,18,1)) })
                   EndDo      
                 
                   // Posiciona no primeiro caracter do arquivo
                   FSEEK(_nHandle,0)                          
                  
                   // Desconsidera o cabecalho do arquivo
                   _nLidos := (LEN(_aEstrut)*32)+34
                   FSEEK(_nHandle,_nLidos,1)
                   
                   // Efetua a leitura do arquivo e gera os registros
                   While _nTam > _nLidos .AND. !_lFim
                         
                         // Verifica se o registro esta excluido
                         _nBuffer := 1
                         _cBuffer := SPACE(1)
                         If FREAD(_nHandle,@_cBuffer,_nBuffer) != _nBuffer
                            _lFim := .T.
                            Exit
                         EndIf

                         // Apenda um novo registro
                         DBAPPEND()
                         RLock()
                         
                         _nLidos += _nBuffer
                         _lDeletado := IIF(_cBuffer==CHR(42),.T.,.F.) // Caracter 42 = '*'
                        
                         // Varre a linha para montar o registro
                         For _nX := 1 To LEN(_aEstrut)  
                        
                             _nPos    := FIELDPOS(_aEstrut[_nX,1])
                             _nBuffer := _aEstrut[_nX,3]
                             _cBuffer := SPACE(_nBuffer)
                         
                             If FREAD(_nHandle,@_cBuffer,_nBuffer) != _nBuffer
                                _lFim := .T.
	                             DBDELETE()                                
		                          // Libera o registro
		                          DBUNLOCK()
                                Exit
                             EndIf
                          
                             _nLidos += _nBuffer
                           
                             // Verifica o tipo do campo para fazer as transformacoes
                             If _aEstrut[_nX,2] == "N" 
                                _cBuffer := VAL(_cBuffer)
                               
                             ElseIf _aEstrut[_nX,2] == "D"
                                _cBuffer := SUBSTR(_cBuffer,5,2) + "/" +;
                                            SUBSTR(_cBuffer,7,2) + "/" +;
                                            SUBSTR(_cBuffer,1,4) 
                                _cBuffer := CTOD(_cBuffer)
                               
                             ElseIf _aEstrut[_nX,2] == "L"
                                _cBuffer := IIF(_cBuffer="T",.T.,.F.)
                                
                             Else   
                                _cBuffer := ALLTRIM(_cBuffer) 
                               
                             EndIf                  
                           
                             // Armazena o registro 
                             If _nPos > 0
                                FIELDPUT(_nPos,_cBuffer)
                             EndIf
                         Next _nX 
                         
                         // Se estiver deletado, marca
                         If _lDeletado
                            DBDELETE()
                         EndIf
 
                         // Libera o registro
                         DBUNLOCK()
                        
                         // Atualiza o controle da regua
                         _nMtr2 := ROUND((_nLidos/_nTam)*100,0)
                         _oMtr2:Set(_nMtr2)
                         _oMtr2:Refresh()
                   EndDo   
                  
                   // Fecha o arquivo
                   FCLOSE(_nHandle)
                EndIf
             
                // Fecha o arquivo gerado
                DbSelectArea("NEW")
                DBCLOSEAREA()           
             EndIf   
          EndIf
       EndIf   
Return NIL             
                

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณKRegua    บAutor  ณ Fabio Fongaro      บFecha ณ  12-27-02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Atualiza a regua 02 quando esta fazendo o Append From      บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP5                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function KRegua()
       _nMtr2 := ROUND((RECNO()/LASTREC())*100,0)
       _oMtr2:Set(_nMtr2)
       _oMtr2:Refresh()
Return .T.       

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณKLogin    บAutor  ณ Fabio Fongaro      บFecha ณ  10-02-2003 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Tela de validacao para entrar na rotina						  บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP5                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function KLogin()
Local cSenhaLoja := ""   //Senha digitada pelo usuario. Valida se eh a senha do Administrador. 

If ljGetsenha("", @cSenhaLoja)
	__Ap5NoMv(.T.)
  	PswOrder(3)
	lPswSeek := PswSeek(cSenhaLoja)
	If ( lPswSeek .And. PswRet()[1][1] <> "000000" ) .Or. !lPswSeek   // Administrador
		MsgAlert(OemToAnsi(STR0022)) // "Usuario/senha nao autorizado"
		_oDlg:End()	
	Endif 
	__Ap5NoMv(.F.)
Else
	MsgAlert(OemToAnsi(STR0023)) // "Este programa foi fechado pelo usuario"
	_oDlg:End()		
Endif

Return NIL

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณKResTabelaบAutor  ณFabio Fongaro       บFecha ณ  12-27-02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Verifica que arquivos pertencem ao SIGALOJA.XNU            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP5                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function KResTabela(cMenu,cexp)

Local _aTabela  := {}
Local _aStr     := {{"Texto","C",400,0}}
Local _cInicio  := UPPER("<"+cexp+">")
Local _cFim     := UPPER("</"+cExp+">")
Local _cArquivo := ""
Local _cTab     := ""
Local _cTmp     := CriaTrab(NIL,.F.)
Local _nIni     := 0
Local _nFim     := 0
Local _nPos     := 0
Local _nTam     := 0

If !File(cMenu)
	Return NIL
EndIf


// Abre o arquivo
dbCreate(_cTmp,_aStr)
dbUseArea(.T.,,_cTmp,"TRB")

Append From &cMenu SDF
dbGoTop()

//Busca as informacoes
While !TRB->(Eof())
	_cArquivo := ALLTRIM(UPPER(TRB->Texto))
	
	_nIni := AT(_cInicio,_cArquivo)
	
	While _nIni > 0
		
		_nFim     := AT(_cFim,_cArquivo)
		_nPos     := _nIni + LEN(_cInicio)
		_nTam     := _nFim - _nIni - LEN(_cInicio)
		_cTab     := SUBSTR(_cArquivo,_nPos,_nTam)
		_cArquivo := SUBSTR(_cArquivo,_nFim+LEN(_cFim)-1,LEN(_cArquivo))
		_nIni     := AT(_cInicio,_cArquivo)
		
		If ASCAN(_aTabela,_cTab) = 0
			AADD(_aTabela,_cTab)
		EndIf
	EndDo
	
	DbSkip()
EndDo

DbCloseArea("TRB")
Ferase(_cTmp+".DBF")

Return _aTabela

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออออหอออออัอออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณMudaEstruturaบAutorณMicrosiga          บ Data ณ  05/11/05   บฑฑ
ฑฑฬออออออออออุอออออออออออออสอออออฯอออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบParametrosณExpC1 - Recebe qual a tabela                                บฑฑ
ฑฑบ          ณExpC2 - Recebe de qual filial pertence       				  บฑฑ
ฑฑบ	         ณExpC3 - Verifica qual ambiente							  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบDesc.     ณ Refaz estrutura dos arquivos                               บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP7                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
STATIC Function MudaEstrutura(cChave,cPath,cRDD)
	
Local aNewStr   := {}      		//Armezena a nova estrutura do novo arquivo
Local aSX3Area  := {}    		//Guarda as informacoes atuais do campo de area
Local aSIXArea  := {}    		//Guarda as informacoes atuais do campo de area
Local bBlock    := {||}
Local cArqTmp   := ""    		//Arquivo temporario
Local cArqOrg   := ""    		//Arquivo anterior (depois de ter realizado o Append)
Local cMsIdent  := ""    		//Verifica o campo MSIDENT
Local cDriver   := cRDD  		//Verifica o ambiente
Local nCnt      := 0            //Contador
Local lOk       := .T.          //Retorna se o Append esta Ok
Local xDriver   := "DBFCDX"     //Inicializa a variavel com DBFCDX
		
// Ajusta a variavel cPath
 cPath := IIF(cPath==NIL .OR. Empty(cPath),"",cPath)
 cPath := IIF(cPath=="",cChave+_cEmp+"0",cPath)
        
// Ajusta o RDD que sera utilizado
If cRdd == "TOPCONN"
	#IFDEF WNTX
		xDriver := "DBFNTX"
	 #ENDIF
	 	cDriver := Iif(cChave $ "SH7/SH9",xDriver,cDriver)
EndIf                
		
// Limpa a regua de contagem
_nMtr2 := 0
_oMtr2:Set(_nMtr2)
_oMtr2:Refresh()
		
//Guarda as informacoes atuais do campo de area
DbSelectArea("SX3")
aSX3Area := GetArea()
DbSelectArea("SIX")
aSIXArea := GetArea()
		
// Monta a estrutura dos campos que deverao ser criados
DbSelectArea("SX3")
DbSetOrder(1)
DbSeek(cChave)
While !Eof() .AND. SX3->X3_ARQUIVO == cChave
	If SX3->X3_CONTEXT == "V"
		SX3->(DbSkip())
	EndIf
	
	AADD(aNewStr,{X3_CAMPO,X3_TIPO,X3_TAMANHO,X3_DECIMAL})
				
	// Verifica o campo MSIDENT
	If "_MSIDENT" $ SX3->X3_CAMPO .OR. "_MSIDENT" $ SX3->X3_CAMPO
		cMSIdent := SX3->X3_CAMPO
	EndIf
	
	SX3->(DbSkip())

EndDo
		
// Fechando o arquivo a ser alterado
DbSelectArea(cChave)
DbCloseArea()
		
// Verifica a existencia de um backup anterior e exclui
MSErase(RetArq(cDriver,cPath+".#DB",.F.))
        
If cDriver <> "TOPCONN"
	FErase(cPath+".#"+SUBSTR(MemoExt(),2,2))
	If File(cPath+MemoExt())
		FRename(cPath+MemoExt(),;
		cPath+".#"+SUBSTR(MemoExt(),2,2))
	EndIf
EndIf
		
If cDriver == "TOPCONN" .OR. cDriver == "BTVCDX"
	MSRename(cPath+GetDbExtension(),cPath+".#DB")
Else
	__CopyFile(RetArq(cDriver,cPath,.T.),RetArq(cDriver,cPath+".#DB",.F.))
	FERASE(RetArq(cDriver,cPath,.T.))
EndIf
		
// Selecionar o arquivo anterior
cArqOrg := RetArq(cDriver,cPath,.T.)
cArqOrg := FileNoExt(cArqOrg)                     
		
// Excluindo os arquivos de indices
If (RetIndExt() == ".CDX")
	FErase(cArqOrg+RetIndExt())
Else
	DbSelectArea("SIX")
	DbSeek(cChave)
	While !Eof() .AND. SIX->INDICE == cChave
		FErase(cArqOrg+SIX->ORDEM+RetIndExt())
		DbSkip()
	EndDo
EndIf
			
// Criando o arquivo em branco com nova estrutura
MSCreate(cArqOrg,aNewStr,cDriver)
			
If cDriver <> "TOPCONN"
	If File(FileNoExt(cArqOrg)+".#"+SUBSTR(MemoExt(),2,2))
		cArqTmp := CriaTrab(,.F.)
		__CopyFile(cArqOrg+".#DB",cArqTmp+".DBF")
		__CopyFile(cArqOrg+".#"+SUBSTR(MemoExt(),2,2),cArqTmp+MemoExt())
	Else
		cArqTMP := cArqOrg+".#DB"
	EndIf
Else
	cArqTmp := cArqOrg+".#DB"
EndIf
		
// Forca abrir o arquivo atual como exclusivo
lOk := .F.
While !lOk
	lOk := MSOpenDbf(.T.,cDriver,cArqOrg,cChave,.F.,.F.,.T.)
	If !lOk
		//"Nao foi possivel abrir a tabela "+cArqOrg+" em modo exclusivo. Verifique, porque este processo nao pode ser interrompido."
		MsgAlert(STR0026+cArqOrg+STR0027)
	EndIf
EndDo	
		
//Le o banco de dados
DbSelectArea(cChave)
MSAppend(cArqOrg,cArqTmp)
		
// Ajusta os campos MSIDENT se existirem
If !Empty(cMSIdent)
	Replace ALL &cMSIdent. With GetNextIDX6()
EndIf
		
If cDriver <> "TOPCONN"
	If File(cArqTmp+MemoExt())
		FErase(cArqTmp+".DBF")
		FErase(cArqTmp+MemoExt())
	EndIf
EndIf       
		
// Fecha o arquivo corrente
DbSelectArea(cChave)
DbCloseArea()                        
		
// Exclui o arquivo de backup       
MSErase(RetArq(cDriver,cPath+".#DB",.F.))
//EndIf
		
// Atualiza o controle da regua
_nMtr2 := 100
_oMtr2:Set(_nMtr2)
_oMtr2:Refresh()
		
// Retorna o posicionamento nos arquivos SIX, SX2, SX3
DbSelectAreA("SIX")
RestArea(aSIXArea)
DbSelectArea("SX3")
RestArea(aSX3Area)			

Return
