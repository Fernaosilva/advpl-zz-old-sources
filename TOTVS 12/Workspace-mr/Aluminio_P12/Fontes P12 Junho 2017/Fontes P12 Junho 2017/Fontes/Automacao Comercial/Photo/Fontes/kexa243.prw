#INCLUDE "KEXA243.CH" 
#include "FiveWin.Ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³KEXA243   ºAutor  ³Fabio Fongaro       º Data ³  07/01/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Programa para excluir as promocoes atraves de parametros   º±±
±±º          ³ que verificaram: Data de Valida e/ou Codigo da Promocao    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º          ³ cAlias => Area de Trabalho                                 º±±
±±º          ³ nReg   => Registro da Area de Trabalho                     º±±
±±º          ³ nOpc   => Numero da opcao chamada                          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP5                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
FUNCTION KEXA243( cAlias , nReg , nOpc )
     LOCAL oDlg                                         
     LOCAL nOpcao := 0
     LOCAL cPerg  := "KEX243"
     LOCAL aPerg  := {}
     
     // Verifica se existe o grupo de perguntas, e em caso contrario, cria
     AADD(aPerg,{cPerg,"01",OemToAnsi(STR001),OemToAnsi(STR001),OemToAnsi(STR001),"MV_CH1","C",06,0,0,"G",""                                   ,"mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","",""}) // "De Codigo"        
     AADD(aPerg,{cPerg,"02",OemToAnsi(STR002),OemToAnsi(STR002),OemToAnsi(STR002),"MV_CH2","C",06,0,0,"G","naovazio() .AND. mv_par02>=mv_par01","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","",""}) // "Ate Codigo"       
     AADD(aPerg,{cPerg,"03",OemToAnsi(STR003),OemToAnsi(STR003),OemToAnsi(STR003),"MV_CH3","D",08,0,0,"G",""                                   ,"mv_par03","","","","","","","","","","","","","","","","","","","","","","","","","",""}) // "De Data Validade" 
     AADD(aPerg,{cPerg,"04",OemToAnsi(STR004),OemToAnsi(STR004),OemToAnsi(STR004),"MV_CH4","D",08,0,0,"G","naovazio() .AND. mv_par04>=mv_par03","mv_par04","","","","","","","","","","","","","","","","","","","","","","","","","",""}) // "Ate Data Validade"

     ValidPerg(aPerg,cPerg)

     /*/
     ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
     º mv_par01 - De codigo da promocao             º
     º mv_par02 - Ate codigo da promocao            º
     º mv_par03 - De data de validade da promocao   º
     º mv_par04 - Ate data de validade da promocao  º
     ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼
     /*/
     
     DEFINE MSDIALOG oDlg FROM 100,100 TO 250,500 TITLE cCadastro PIXEL OF oMainWnd
     @ 10,10 SAY OemToAnsi(STR005) OF oDlg PIXEL // "     Esta rotina tem por finalidade, excluir do Cadastro de Promocoes,"
     @ 20,10 SAY OemToAnsi(STR006) OF oDlg PIXEL // "as promocoes que forem selecionadas atraves dos parametros."
     @ 30,10 SAY OemToAnsi(STR007) OF oDlg PIXEL // " " espaco para traducoes
     @ 40,10 SAY OemToAnsi(STR008) OF oDlg PIXEL // " " 
     @ 05,05 TO 55,195 PIXEL
     
     DEFINE SBUTTON FROM 60,105 TYPE 5 ENABLE OF oDlg PIXEL ACTION (Pergunte(cPerg,.T.)) 
     DEFINE SBUTTON FROM 60,135 TYPE 1 ENABLE OF oDlg PIXEL ACTION (nOpcao:=1,IIF(MsgYesNo(OemToAnsi(STR009),OemToAnsi(STR010)),oDlg:End(),nOpcao:=0)) // "Confirma a Exclusao?" // "Limpa Promocoes"
     DEFINE SBUTTON FROM 60,165 TYPE 2 ENABLE OF oDlg PIXEL ACTION oDlg:End() 
     ACTIVATE MSDIALOG oDlg CENTERED 

     IF nOpcao == 1
        Processa({|lEnd| KExcProm()})
     ENDIF
RETURN


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³KExcProm  ºAutor  ³Fabio Fongaro       º Data ³  07/01/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Seleciona as promocoes que serao excluidas                 º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP5                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
STATIC FUNCTION KExcProm()
	   LOCAL cCodIni   := STRZERO(VAL(mv_par01),6)
	   LOCAL cCodFim   := STRZERO(VAL(mv_par02),6)
	   LOCAL cPromocao := ""
	   LOCAL nOrdem    := PA9->(INDEXORD())
	   LOCAL nRegistro := PA9->(RECNO())                                     
	   
	   // Ajusta conteudo da variavel cCodFim, caso tenha letras ao invez de numeros
	   cCodFim := IIF(VAL(cCodFim)==0,STRZERO(999999,6),cCodFim)
	   
	   // Inicia tela de processamento
	   ProcRegua(PA9->(RECCOUNT()))
	   
	   // Posiciona os indices corretos
	   PA9->(DBSETORDER(1))
	   PB1->(DBSETORDER(1))
	   PB2->(DBSETORDER(1))
	   PB3->(DBSETORDER(1))

	   // posiciona no registro correto para exclusao
	   IF !EMPTY(mv_par01)
	      PA9->(DBSEEK(xFilial("PA9")+cCodIni,.T.))
	   ELSE
	      PA9->(DBGOTOP())
	   ENDIF
	   
	   // se nao encontrou nenhum registro, cancela a rotina
	   IF PA9->(BOF())
	      MsgStop(OemToAnsi(STR011),OemToAnsi(STR010)) // "Nao existem promocoes para estes parametros"
	      RETURN
	   ENDIF
	   
	   WHILE !PA9->(EOF()) .AND. PA9->PA9_PROMO <= cCodFim
	         IncProc() 
	         
	         // Verifica se pertence a data de validacao especificada no parametro
	         IF PA9->PA9_DATA1 < mv_par03 .OR. PA9->PA9_DATA2 > mv_par04
	            PA9->(DBSKIP())
	            LOOP
	         ENDIF
	         
	         // Identifica a Promocao
	         cPromocao := PA9->PA9_PROMO
	         
	         // Posiciona nos registros para exclusao
	         PB1->(DBSEEK(xFilial("PB1")+cPromocao))
	         PB2->(DBSEEK(xFilial("PB2")+cPromocao))
	         PB3->(DBSEEK(xFilial("PB3")+cPromocao))
	         
	         // Exclui os registros 
	         PB1->(DBEVAL({|| Reclock("PB1",.F.),DBDELETE(),MSUNLOCK()},,{|| PB1_PROMO == cPromocao}))
	         PB2->(DBEVAL({|| Reclock("PB2",.F.),DBDELETE(),MSUNLOCK()},,{|| PB2_PROMO == cPromocao}))
	         PB3->(DBEVAL({|| Reclock("PB3",.F.),DBDELETE(),MSUNLOCK()},,{|| PB3_PROMO == cPromocao}))
	         
	         RECLOCK("PA9",.F.)
	         PA9->(DBDELETE())
	         PA9->(MSUNLOCK())
	         PA9->(DBSKIP())
	   ENDDO
	   
	   // posiciona na ordem e registros corretos
	   PA9->(DBSETORDER(nOrdem))
	   PA9->(DBGOTO(nRegistro))
RETURN
