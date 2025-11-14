#include "FiveWin.Ch"
#Include "Kexa070.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณKEXA070   บ Autor ณ Fabio Fongaro      บ Data ณ  24/06/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Gerador de MENUs para o KRMS                               บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP5 IDE                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/

Function KEXA070

     LOCAL oDlg
     LOCAL lRet := KChecaAcesso() // Verifica se pode executar a rotina  
     
     PRIVATE _cOrigem   := KFileExt(1) // Busca o nome do SIGALOJA que sera utilizado como FONTE MATRIZ
     PRIVATE _cExtensao := KFileExt(2) // Informa a extensao dos arquivos que serao gerados
     PRIVATE _cFile     := ""
     PRIVATE _nOpc      := 0
     PRIVATE _aOrigem   := {}
     PRIVATE _cArqTrb   := ""
        
     IF lRet
        DEFINE MSDIALOG oDlg FROM 0,0 TO 180,300 TITLE OemToAnsi(STR0001) PIXEL // "Configurador de Menu" 

        @ 20,10 Say OemToAnsi(STR0002) SIZE 125,8 OF oDlg PIXEL  // "Criacao de menus personalizados para" 
        @ 30,10 Say OemToAnsi(STR0003) SIZE 125,8 OF oDlg PIXEL  // "definir o controle de acesso das"     
        @ 40,10 Say OemToAnsi(STR0004) SIZE 125,8 OF oDlg PIXEL  // "rotinas do KRMS para os usuarios."    
        @ 50,10 Say OemToAnsi(STR0005) SIZE 125,8 OF oDlg PIXEL  // " "

        @ 05,05 TO 75, 110 OF oDlg  PIXEL

        DEFINE SBUTTON FROM 15,115 TYPE 4  ENABLE OF oDlg PIXEL ACTION (_nOpc:=1,KGeraMenu())
        DEFINE SBUTTON FROM 30,115 TYPE 11 ENABLE OF oDlg PIXEL ACTION (_nOpc:=2,KGeraMenu())
        DEFINE SBUTTON FROM 45,115 TYPE 3  ENABLE OF oDlg PIXEL ACTION (_nOpc:=3,KBuscaMenu())
        DEFINE SBUTTON FROM 60,115 TYPE 2  ENABLE OF oDlg PIXEL ACTION (oDlg:End())

        ACTIVATE MSDIALOG oDlg CENTERED
     ENDIF
     
     // Exclui arquivo temporario
     IF !EMPTY(_cArqTrb)
        TRB->(DBCLOSEAREA())
        FERASE(_cArqTrb) 
     ENDIF
RETURN


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออหอออออออัออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณKChecaAcessoบ Autor ณ Fabio Fongaro    บ Data ณ  24/06/02   บฑฑ
ฑฑฬออออออออออุออออออออออออสอออออออฯออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Verifica se o usuario e o Administrador, e caso contrario  บฑฑ
ฑฑบ          ณ nao permite o acesso.                                      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP5 IDE                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
STATIC FUNCTION KChecaAcesso()
       LOCAL _lResp     := .T.
       LOCAL _aOperador := PswRet()

       // Verifica se o usuario e o Administrador, caso contrario nao permite utilizar a rotina
       IF _aOperador[1,2] <> "Administrador"
          MsgStop(OemToAnsi(STR0006)) //"Este usuario nao tem permissao para utilizar esta rotina. Apenas o Administrador pode utiliza-la."
          _lResp := .F.
     ENDIF      
RETURN _lResp     

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออหอออออออัออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณKFileExt    บ Autor ณ Fabio Fongaro    บ Data ณ  24/06/02   บฑฑ
ฑฑฬออออออออออุออออออออออออสอออออออฯออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Informa a extensao que sera utilizada de acordo com a      บฑฑ
ฑฑบ          ณ lingua utilizada.                                          บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP5 IDE                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
STATIC FUNCTION KFileExt(_nTipo)
	    LOCAL _cMaster     := "SIGALOJA."
   	 LOCAL _cEnvSrv     := GetEnvServer() // Verifca o Environment em uso
       LOCAL _cLanguage   := UPPER(GetPvProfString(_cEnvSrv,"RpoLanguage","Codebase",GETADV97()))
       LOCAL _cPathOrg    := ALLTRIM(UPPER(GetPvProfString(_cEnvSrv,"StartPath","Codebase",GETADV97())))
       LOCAL _cExt        := IIF(_cLanguage=="PORTUGUESE","MNU",;
                              IIF(_cLanguage=="SPANISH"   ,"MNS",;
                                                            "MNE" ))
       LOCAL _cResp       := IIF(_nTipo==1,_cPathOrg+"\"+_cMaster+_cExt,_cExt)
RETURN _cResp                                                            
                              
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออหอออออออัออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณKBuscaMenu  บ Autor ณ Fabio Fongaro    บ Data ณ  24/06/02   บฑฑ
ฑฑฬออออออออออุออออออออออออสอออออออฯออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Busca os arquivos de menus nos diretorios do servidor      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP5 IDE                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
STATIC FUNCTION KBuscaMenu()
       LOCAL _cArqAux := ""
       LOCAL _cTipo   := "Menus | *."+_cExtensao
       LOCAL _lOk     := .T.    
       LOCAL _cTitulo := IIF( _nOpc==2,OemToAnsi(STR0007),;//"Alterar"
       						  IIF( _nOpc==1,OemToAnsi(STR0008),OemToAnsi(STR0009))) +; // "Novo" // "Excluir"
                          OemToAnsi(STR0010) // " arquivo de Menu"
       _cFile := ""
         
       WHILE EMPTY(_cArqAux)
             _cArqAux := cGetFile(_cTipo,_cTitulo)
             IF EMPTY(_cArqAux)
                _lOk := .F.
                EXIT
             ENDIF
             
             // nao deixar usar o nome do arquivo SIGALOJA
             IF AT("SIGALOJA",UPPER(_cArqAux)) != 0
                _cArqAux := "" 
                IF !MsgYesNo(OemToAnsi(STR0011),OemToAnsi(STR0012)) // "Este arquivo nao pode ser utilizado. Deseja continuar?" // "Selecao do Arquivo Menu"
                   _lOk := .F.
                   EXIT
                ENDIF  
             ENDIF 
             
             // Se for diferente de gerar um novo menu
             IF _nOpc <> 1
                IF !KValidFile(_cArqAux)
                   _cArqAux := "" 
                   IF !MsgYesNo(OemToAnsi(STR0011),OemToAnsi(STR0012))
                       _lOk := .F.
                       EXIT
                   ENDIF  
                ENDIF
             ENDIF
       ENDDO
       
       // Se escolheu um arquivo valido
       IF _lOk
          IF RAT(".",_cArqAux) != 0
             _cArqAux := SUBSTR(_cArqAux,1,RAT(".",_cArqAux)-1)
          ENDIF
          _cFile := ALLTRIM(_cArqAux)+"."+_cExtensao
       
          //Se for exclusao, ja pergunta se deseja excluir, e se sim, apaga o arquivo
          IF _nOpc==3
             IF MsgYesNo(OemToAnsi(STR0013)+_cFile+" ?",OemToAnsi(STR0014)) // "Voce deseja realmente excluir o arquivo " // "Exclusao do Arquivo de Menu"
                FERASE(_cFile)
                IF FILE(_cFile)
                   MsgStop(OemToAnsi(STR0015),OemToAnsi(STR0016)) // "Houve erro na operacao !!!" // "Erro na Exclusao do Arquivo de Menu"
                ENDIF
             ENDIF
          ENDIF   
       ENDIF                                         
RETURN _lOk

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออหอออออออัออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณKValidFile  บ Autor ณ Fabio Fongaro    บ Data ณ  24/06/02   บฑฑ
ฑฑฬออออออออออุออออออออออออสอออออออฯออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Verifica se o arquivo faz parte do SIGALOJA. Para evitar   บฑฑ
ฑฑบ          ณ do usuario desejar abrir arquivos do ERP.                  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP5 IDE                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
STATIC FUNCTION KValidFile(_cArq)
       LOCAL _cArqCont := MEMOREAD(_cArq)
       LOCAL _lResp    := .F. 
       
       IF AT("#KEX",_cArqCont) != 0
          _lResp := .T.
       ENDIF
RETURN _lResp       

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออหอออออออัออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณKLeOrigem   บ Autor ณ Fabio Fongaro    บ Data ณ  24/06/02   บฑฑ
ฑฑฬออออออออออุออออออออออออสอออออออฯออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Monta uma matriz do arquivo de origem para a geracao dos   บฑฑ
ฑฑบ          ณ demais arquivos do menu.                                   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP5 IDE                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
STATIC FUNCTION KLeOrigem()
       LOCAL _aCampos  := {{"TRB_TEXTO","C",133,0}}
       LOCAL _cAux     := ""
       LOCAL _cTitMenu := ""
       LOCAL _cTitRot  := ""  
       LOCAL _cTitOpc  := ""
       LOCAL _lUsado   := .T.
       LOCAL _cMntAnt  := ""
       LOCAL _cSubAnt  := ""                                           
       LOCAL _aMntPrc  := {OemToAnsi(STR0017),OemToAnsi(STR0018),OemToAnsi(STR0019),OemToAnsi(STR0020)} // "Atualizaciones" , "Consultas" , "Informes" , "Miscelanea"
       LOCAL _cMntPrc  := ""
       
       // Se ja existe, refaz o arquivo 
       IF _cArqTRB == NIL .OR. EMPTY(_cArqTRB)
          _cArqTRB	:= CriaTrab(_aCampos)  
          DBUSEAREA(.T.,,_cArqTrb,"TRB", .F.)
       ENDIF

       DBSELECTAREA("TRB")                     
       ZAP
       APPEND FROM &_cOrigem SDF
       
       _aOrigem := {}

       TRB->(DBGOTOP())   
       _cMntAnt := TRB->(SUBSTR(TRB_TEXTO,1,2))
       
       WHILE !TRB->(EOF())                     
             // Se trocar o Menu, zera o nome do submenu
             IF _cMntAnt <> TRB->(SUBSTR(TRB_TEXTO,1,2))
                _cMntAnt := TRB->(SUBSTR(TRB_TEXTO,1,2))
                _cSubAnt := ""
             ENDIF          
             
             _cMntPrc := _aMntPrc[VAL(SUBSTR(_cMntAnt,1,1))]+"\"
       
             // Se nao for chamada de rotina, pode pular
             IF TRB->(EMPTY(ALLTRIM(SUBSTR(TRB_TEXTO,21,10))))

                // se nao for a barra de separacao, guarda o nome do menu da rotina
                IF AT(CHR(196),TRB->(SUBSTR(TRB_TEXTO,3,18))) != 0
                   _cSubAnt := ""
                ELSE
                   _cSubAnt := TRB->(ALLTRIM(SUBSTR(TRB_TEXTO,3,18)))+"\"
                ENDIF
             
                TRB->(DBSKIP())
                LOOP
             ENDIF       
             
             // Se for a chamada do KEXA800, ja ajusta para fazer a chamada do arquivo SL5, que tem 
             // a funcao ABRELOJA() para validar o menu.
             IF TRB->(UPPER(SUBSTR(TRB_TEXTO,21,8)))=="#KEXA800"
                _cAux := TRB->TRB_TEXTO
                _cAux := STUFF(_cAux,32,3,"SL5")
                TRB->TRB_TEXTO := _cAux
                TRB->(DBSKIP())
                LOOP
             ENDIF
             
             _lUsado   := TRB->(IIF(SUBSTR(TRB_TEXTO,31,1)=="T",.T.,.F.))
             _cTitMenu := _cMntPrc+_cSubAnt + TRB->(SUBSTR(TRB_TEXTO,3,18))
             _cTitRot  := TRB->(SUBSTR(TRB_TEXTO,21,10))
             _cTitOpc  := TRB->(SUBSTR(TRB_TEXTO,122,10))
             
             AADD(_aOrigem,{_lUsado,_cTitMenu,_cTitRot,_cTitOpc})
             TRB->(DBSKIP())
       ENDDO
RETURN

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออหอออออออัออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณKEditaMenu  บ Autor ณ Fabio Fongaro    บ Data ณ  24/06/02   บฑฑ
ฑฑฬออออออออออุออออออออออออสอออออออฯออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Edita as opcoes que serao habilitadas ou nao no menu       บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP5 IDE                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
STATIC FUNCTION KEditaMenu()
       LOCAL oDlgMnu , oAcesso , oSim , oNao , oTodos
       LOCAL _lTodos  := .F.
       LOCAL _lResp   := .T.
       LOCAL _cTitulo := OemToAnsi(STR0021) + IIF(_nOpc==1,OemToAnsi(STR0008),OemToAnsi(STR0022)) // "Criacao de Menus do KRMS - " // "Novo" // "Alteracao"
       
       DEFINE MSDIALOG oDlgMnu TITLE _cTitulo FROM 0,0 TO 400,400 PIXEL 
       
       oSim   := LoadBitmap(GetResources(), "BR_VERDE")
       oNao   := LoadBitmap(GetResources(), "BR_VERMELHO")

       @05,10 LISTBOX oAcesso FIELDS HEADER "",OemToAnsi(STR0023) SIZE 180,140 PIXEL OF oDlgMnu  // "Rotinas KRMS" 
       oAcesso:SetArray(_aOrigem)
       oAcesso:bLine :={ || {IIF(_aOrigem[oAcesso:nAt,1],oSim,oNao),_aOrigem[oAcesso:nAt,2]}}
       oAcesso:bLDblClick := { || _aOrigem[oAcesso:nAt,1] := IIF(_aOrigem[oAcesso:nAt,1],.F.,.T.)   ,;
                               oAcesso:DrawSelect()                                                      ,;
                               _lTodos := .T.                                                            ,;
                               AEVAL(_aOrigem,{|aLin| _lTodos := IIF(_lTodos .AND. aLin[1],.T.,.F.)}),;
                               oTodos:Refresh() }
		
       @160,10 CHECKBOX oTodos VAR _lTodos PROMPT OemToAnsi(STR0024) SIZE 80, 09 PIXEL                ; // "Todas Rotinas" 
       ON CLICK (AEVAL(_aOrigem,{|aLin| aLin[1] := IIF(_lTodos,.T.,.F.)}),oAcesso:Refresh()) ;
       OF oDlgMnu 
   
       @150,100 BITMAP NAME "BR_VERDE"		SIZE 7,7 OF oDlgMnu PIXEL NO BORDER
       @160,100 BITMAP NAME "BR_VERMELHO"	SIZE 7,7 OF oDlgMnu PIXEL NO BORDER
       @150,110 SAY OemToAnsi(STR0025) OF oDlgMnu PIXEL SIZE 100,7	// "Libera acesso a rotina"
       @160,110 SAY OemToAnsi(STR0026) OF oDlgMnu PIXEL SIZE 100,7 // "Bloqueia acesso a rotina"

       DEFINE SBUTTON FROM	180,096 TYPE 5 ENABLE OF oDlgMnu ACTION (KEditaOpc(oAcesso:nAt),oDlgMnu:Refresh())
       DEFINE SBUTTON FROM	180,128 TYPE 1 ENABLE OF oDlgMnu ACTION (_lResp:=.T.,oDlgMnu:End())
       DEFINE SBUTTON FROM 180,160 TYPE 2 ENABLE OF oDlgMnu ACTION (_lResp:=.F.,oDlgMnu:End())

       ACTIVATE MSDIALOG oDlgMnu CENTERED
RETURN _lResp

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออหอออออออัออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ KGeraMenu  บ Autor ณ Fabio Fongaro    บ Data ณ  24/06/02   บฑฑ
ฑฑฬออออออออออุออออออออออออสอออออออฯออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Gera os menus novos e as alteracoes                        บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP5 IDE                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
STATIC FUNCTION KGeraMenu()

       // Cria a matriz de menus
       KLeOrigem()       

       // Incluir um menu novo
       IF _nOpc == 1 
          IF KEditaMenu()
             IF KBuscaMenu()
                KGravaMenu()
             ENDIF   
          ENDIF
       // Alterar menu ja existente   
	    ELSE
	       IF KBuscaMenu()
	          KAjustaMenu()
   	       IF KEditaMenu()
	             KGravaMenu()
  	          ENDIF
	       ENDIF
	    ENDIF
RETURN	    
          
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออหอออออออัออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ KGravaMenu บ Autor ณ Fabio Fongaro    บ Data ณ  24/06/02   บฑฑ
ฑฑฬออออออออออุออออออออออออสอออออออฯออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Gera os menus novos e as alteracoes                        บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP5 IDE                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
STATIC FUNCTION KGravaMenu
       LOCAL _lUsado   := .F.
       LOCAL _cTitRot  := ""
       LOCAL _cAux     := ""
       LOCAL _nPosRot  := 0     // posicao da matriz _aOrigem para atualizar o menu
       LOCAL _lHabSub  := .T.  // variavel para verificar se habilita o menu
       LOCAL _cMnuAnt  := "XX"  // variavel que armazena a sequencia dos menus principais
       
       TRB->(DBGOBOTTOM())     
       _cMnuAnt := TRB->(SUBSTR(TRB_TEXTO,1,2))
       
       WHILE !TRB->(BOF())
             // Se mudar a sequencia do menu anterior, zera a variavel de liberacao do menu
             IF _cMnuAnt <> TRB->(SUBSTR(TRB_TEXTO,1,2))
                _cMnuAnt := TRB->(SUBSTR(TRB_TEXTO,1,2))
                _lHabSub := .F.
             ENDIF

             // Se nao for chamada de rotina, deve ser menu, entao verifica se vai habilitar
             IF TRB->(EMPTY(ALLTRIM(SUBSTR(TRB_TEXTO,21,10))))
                _cAux     := TRB->TRB_TEXTO
                _cAux     := STUFF(_cAux,31,1,IIF(_lHabSub,"F","D"))
                   
                TRB->TRB_TEXTO := _cAux
                TRB->(DBSKIP(-1))         
                
                // verifica se tem a barra de separacao de menu e ajusta ela tambem
                IF AT(CHR(196),TRB->(SUBSTR(TRB_TEXTO,3,18))) != 0
                   _cAux     := TRB->TRB_TEXTO
                   _cAux     := STUFF(_cAux,31,1,IIF(_lHabSub,"F","D"))
                   
                   TRB->TRB_TEXTO := _cAux
                   TRB->(DBSKIP(-1))         
                ENDIF   
                
                _lHabSub  := .F.
                LOOP
             ENDIF       
             
             // Se for a chamada do KEXA800, ja ajusta para fazer a chamada do arquivo SL5, que tem 
             // a funcao ABRELOJA() para validar o menu.
             IF TRB->(UPPER(SUBSTR(TRB_TEXTO,21,8)))=="#KEXA800"
                TRB->(DBSKIP(-1))
                LOOP
             ENDIF
             
             _cTitRot  := TRB->(SUBSTR(TRB_TEXTO,21,10))
             _nPosRot  := ASCAN(_aOrigem, {|aLin| aLin[3]==_cTitRot})
             _lUsado   := _aOrigem[_nPosRot,1]
             _lHabSub  := IIF(_lUsado,.T.,_lHabSub)
             _cAux     := TRB->TRB_TEXTO
             _cAux     := STUFF(_cAux,31,1,IIF(_lUsado,"T","D"))
             _cAux     := STUFF(_cAux,122,10,_aOrigem[_nPosRot,4])
             
             TRB->TRB_TEXTO := _cAux
             TRB->(DBSKIP(-1))
       ENDDO
       
       DBSELECTAREA("TRB")
       IF FILE(_cFile)
          IF MsgYesNo(OemToAnsi(STR0027)+_cFile+OemToAnsi(STR0028),OemToAnsi(STR0029)) // "O arquivo " //" ja existe, deseja sobrescreve-lo ?" //"Grava Arquivo de Menu"
             COPY TO &_cFile SDF
          ENDIF
       ELSE
          COPY TO &_cFile SDF
       ENDIF
RETURN       

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออออหอออออออัอออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ KAjustaMenu บ Autor ณ Fabio Fongaro   บ Data ณ  24/06/02   บฑฑ
ฑฑฬออออออออออุอออออออออออออสอออออออฯอออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Ajusta a matriz _aOrigem para o menu que foi lido para al- บฑฑ
ฑฑบ          ณ teracao.                                                   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP5 IDE                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
STATIC FUNCTION KAjustaMenu()
       LOCAL _aCampos  := {{"TRB_TEXTO","C",133,0}}
       LOCAL _cTrb2    := "" 
       LOCAL _cTitRot  := ""                             
       LOCAL _lUsado   := .F.
       LOCAL _nPos     := 0
       
       _cTrb2 := CriaTrab(_aCampos)
       DBUSEAREA(.T.,,_cTrb2,"TR2",.F.)
       DBSELECTAREA("TR2")                     
       APPEND FROM &_cFile SDF
       
       // para evitar problemas com os arquivos antigos gerados fixos pela Kodak
       AEVAL(_aOrigem,{ |aLin| aLin[1]:=.F.})

       TR2->(DBGOTOP())   
       WHILE !TR2->(EOF())                     
             // Se nao for chamada de rotina, pode pular
             IF TR2->(EMPTY(ALLTRIM(SUBSTR(TRB_TEXTO,21,10))))
                TR2->(DBSKIP())
                LOOP
             ENDIF       
             
             // Se for a chamada do KEXA800, pode pular
             IF TR2->(UPPER(SUBSTR(TRB_TEXTO,21,8)))=="#KEXA800"
                TR2->(DBSKIP())
                LOOP
             ENDIF
             
             _lUsado   := TR2->(IIF(SUBSTR(TRB_TEXTO,31,1)=="T",.T.,.F.))
             _cTitRot  := TR2->(SUBSTR(TRB_TEXTO,21,10))
             _nPos     := ASCAN(_aOrigem,{|aLin| aLin[3]==_cTitRot})

             IF _nPos > 0
                _aOrigem[_nPos,1] := _lUsado
             ENDIF   
             TR2->(DBSKIP())
       ENDDO
       
       TR2->(DBCLOSEAREA())
       FERASE(_cTrb2)
       DBSELECTAREA("TRB")
RETURN

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออหอออออออัออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณKEditaOpc   บ Autor ณ Fabio Fongaro    บ Data ณ  24/06/02   บฑฑ
ฑฑฬออออออออออุออออออออออออสอออออออฯออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Habilita ou nao as opcoes dentro das rotinas.              บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP5 IDE                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
STATIC FUNCTION KEditaOpc(_nOpc)
       LOCAL _oDlgOpc , _oOpcao , _oHab , _oDes , _oTodos
       LOCAL _lAll   := .T.
       LOCAL _lRet   := .T.
       LOCAL _aOpcao := {}
       LOCAL _nOpcao := 0                      
       LOCAL _cOpcao := _aOrigem[_nOpc,4]
       LOCAL _cTitle := OemToAnsi(STR0030)+SUBSTR(_aOrigem[_nOpc,2],RAT("\",_aOrigem[_nOpc,2])+1,LEN(_aOrigem[_nOpc,2])) // "Rotina: "
       
       // Monta a matriz de opcoes
       FOR _nOpcao := 1 TO LEN(_cOpcao)
           AADD(_aOpcao,{IIF(SUBSTR(_cOpcao,_nOpcao,1)=="x",.T.,.F.),STRZERO(_nOpcao,2)+OemToAnsi(STR0031)}) //"o. Opcao"
           IF SUBSTR(_cOpcao,_nOpcao,1)!="x"
              _lAll := .F.
           ENDIF
       NEXT _nOpcao    
       
       DEFINE MSDIALOG _oDlgOpc TITLE _cTitle FROM 0,0 TO 270,270 PIXEL 
       
       _oHab  := LoadBitmap(GetResources(), "BR_VERDE")
       _oDes  := LoadBitmap(GetResources(), "BR_VERMELHO")

       @05,10 LISTBOX _oOpcao FIELDS HEADER "",OemToAnsi(STR0032) SIZE 080,110 PIXEL OF _oDlgOpc  // "Opcoes da Rotina" 
       _oOpcao:SetArray(_aOpcao)
       _oOpcao:bLine :={ || {IIF(_aOpcao[_oOpcao:nAt,1],_oHab,_oDes),_aOpcao[_oOpcao:nAt,2]}}
       _oOpcao:bLDblClick := { || _aOpcao[_oOpcao:nAt,1] := IIF(_aOpcao[_oOpcao:nAt,1],.F.,.T.)    ,;
                               _oOpcao:DrawSelect()                                                   ,;
                               _lAll := .T.                                                           ,;
                               AEVAL(_aOpcao,{|aLin| _lAll := IIF(_lAll .AND. aLin[1],.T.,.F.)}),;
                               _oTodos:Refresh() }
		
       @120,10 CHECKBOX _oTodos VAR _lAll PROMPT OemToAnsi(STR0033) SIZE 80, 09 PIXEL             ;  // "Todas as Opcoes" 
       ON CLICK (AEVAL(_aOpcao,{|aLin| aLin[1] := IIF(_lAll,.T.,.F.)}),_oOpcao:Refresh())     ;
       OF _oDlgOpc
   
       @095,095 BITMAP NAME "BR_VERDE"		SIZE 7,7 OF _oDlgOpc PIXEL NO BORDER
       @105,095 BITMAP NAME "BR_VERMELHO"	SIZE 7,7 OF _oDlgOpc PIXEL NO BORDER
       @095,105 SAY OemToAnsi(STR0034) OF _oDlgOpc PIXEL SIZE 100,7	// "Habilita"   
       @105,105 SAY OemToAnsi(STR0035) OF _oDlgOpc PIXEL SIZE 100,7 // "Desabilita" 

       DEFINE SBUTTON FROM	020,100 TYPE 1 ENABLE OF _oDlgOpc ACTION (_lRet:=.T.,_oDlgOpc:End())
       DEFINE SBUTTON FROM 040,100 TYPE 2 ENABLE OF _oDlgOpc ACTION (_lRet:=.F.,_oDlgOpc:End())

       ACTIVATE MSDIALOG _oDlgOpc CENTERED
       
       // Se aprovada a modificacao
       IF _lRet                    
          FOR _nOpcao := 1 TO LEN(_aOpcao)
              _aOrigem[_nOpc,4] := STUFF(_aOrigem[_nOpc,4],_nOpcao,1,IIF(_aOpcao[_nOpcao,1],"x"," "))
          NEXT _nOpcao
       ENDIF       
       
RETURN NIL
