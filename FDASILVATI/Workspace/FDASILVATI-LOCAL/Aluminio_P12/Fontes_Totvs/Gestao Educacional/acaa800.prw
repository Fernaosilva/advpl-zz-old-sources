#INCLUDE "ACAA800.CH"
#INCLUDE "FIVEWIN.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ ACAA800  ³ Autor ³ Gustavo Henrique      ³ Data ³ 11/11/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Transferir alunos de uma sala e turno para outra sala e    ³±±
±±³          ³ turno.                                                     ³±±
±±³          ³ Tabelas que sofrem atualizacao:                            ³±±
±±³          ³ JBK, JBL, JC7, JCE, JD2, JBO.                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SIGAESP                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Fernando A. ³17/07/07³126226³Alteração feita para inclusão mediante do ³±±
±±³            ³        ³      ³parametro MV_ACTRANS dos campos Disciplina³±±
±±³            ³        ³      ³e descrição                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ACAA800()

Local oDlg
Local cDesCurso	:= Space(TamSX3("JAH_DESC")[1])
Local cPerLet	:= Space(TamSx3("JBO_PERLET")[1])
Local cHabilitacao := Space(TamSx3("JBO_HABILI")[1])
Local cDescHabil   := Space(TamSX3("JDK_DESC")[1])
Local cTurma	:= Space(TamSx3("JBO_TURMA")[1])
Local cCodLoc1	:= Space(TamSx3("JBO_CODLOC")[1])
Local cCodLoc2	:= cCodLoc1
Local cCodPre1	:= Space(TamSx3("JBO_CODPRE")[1])
Local cCodPre2	:= cCodPre1
Local cAndar1	:= Space(TamSx3("JBO_ANDAR" )[1])
Local cAndar2	:= cAndar1
Local cCodSal1	:= Space(TamSx3("JBO_CODSAL")[1])
Local cCodSal2	:= cCodSal1                      
Local nOpc		:= 0
Local cCodDiscip := Space(TamSx3("JBL_CODDIS")[1])  

Private JBK_CODCUR	:= Space(TamSx3("JBO_CODCUR")[1]) // Para utilizar numa funcao chamada no SXB

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Realiza a Validacao da chave de acesso ao modulo do GE na versao 11³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ACAA999()


DEFINE MSDIALOG oDlg FROM  36,1 TO 400,464 TITLE STR0001 PIXEL

@ 10,007 SAY STR0002 SIZE 38,8 OF oDlg PIXEL
@ 10,048 MSGET M->JBK_CODCUR SIZE 41,7 OF oDlg PIXEL F3 "JBK" VALID A800LocOri( M->JBK_CODCUR, @cDesCurso, @cPerLet, @cHabilitacao, @cDescHabil, @cTurma, @cCodLoc1, @cCodPre1, @cAndar1, @cCodSal1, cCodDiscip )

@ 10,098 SAY STR0003 SIZE 38,8 OF oDlg PIXEL
@ 10,128 MSGET cDesCurso SIZE 100,7 OF oDlg PIXEL WHEN .F.

@ 25,007 SAY STR0004 SIZE 38,8 OF oDlg PIXEL
@ 25,048 MSGET cPerLet SIZE 41,7 OF oDlg PIXEL WHEN .F.

@ 25,098 SAY STR0035 SIZE 38,8 OF oDlg PIXEL
@ 25,128 MSGET cHabilitacao SIZE 41,7 OF oDlg PIXEL WHEN .F.

@ 40,007 SAY STR0003 SIZE 38,8 OF oDlg PIXEL
@ 40,048 MSGET cDescHabil SIZE 100,7 OF oDlg PIXEL WHEN .F.

@ 40,170 SAY STR0005 SIZE 38,8 OF oDlg PIXEL
@ 40,187 MSGET cTurma SIZE 41,7 OF oDlg PIXEL VALID ExistCpo( "JBK", "1" + M->JBK_CODCUR + cTurma, 3 )

@ 55,002 TO 110,231 LABEL STR0024 OF oDlg PIXEL
If SuperGetMV("MV_ACTRANS",.F.,1)== 2
	@ 65,007 SAY STR0036 SIZE 38,8 OF oDlg PIXEL //"Disciplina"
	@ 65,048 MSGET cCodDiscip SIZE 50,7 OF oDlg PIXEL F3 "JAE" VALID A800DisOri( M->JBK_CODCUR, @cDesCurso, @cPerLet, @cHabilitacao, @cDescHabil, @cTurma, @cCodLoc1, @cCodPre1, @cAndar1, @cCodSal1, @cCodDiscip )
    
    @ 65,118 MSGET Posicione( "JAE",1,xFilial("JAE") + cCodDiscip, "JAE_DESC" ) SIZE 110,7 OF oDlg PIXEL WHEN .F.
Endif	
@ 80,007 SAY STR0006 SIZE 38,8 OF oDlg PIXEL 
@ 80,048 MSGET cCodLoc1 SIZE 41,7 OF oDlg PIXEL VALID ExistCpo( "JA5", cCodLoc1 )

@ 80,098 MSGET Posicione( "JA3",1,xFilial("JA3") + cCodLoc1, "JA3_DESLOC" ) SIZE 130,7 OF oDlg PIXEL WHEN .F.

@ 95,007 SAY STR0007 SIZE 38,8 OF oDlg PIXEL
@ 95,048 MSGET cCodPre1 SIZE 41,7 OF oDlg PIXEL VALID ExistCpo( "JA5", cCodLoc1 + cCodPre1 )

@ 95,098 SAY STR0008 SIZE 38,8 OF oDlg PIXEL
@ 95,118 MSGET cAndar1 SIZE 41,7 OF oDlg PIXEL VALID ExistCpo( "JA5", cCodLoc1 + cCodPre1 + cAndar1 )

@ 95,170 SAY STR0009 SIZE 38,8 OF oDlg PIXEL
@ 95,187 MSGET cCodSal1 SIZE 41,7 OF oDlg PIXEL VALID ExistCpo( "JA5", cCodLoc1 + cCodPre1 + cAndar1 + cCodSal1 )

@ 115,002 TO 165,231 LABEL STR0025 OF oDlg PIXEL

@ 130,007 SAY STR0010 SIZE 38,8 OF oDlg PIXEL

@ 130,048 MSGET cCodLoc2 SIZE 41,7 OF oDlg PIXEL F3 "J48" VALID ExistCpo("JA5",cCodLoc2) .and.;
	A800LocDes( @cCodLoc2, @cCodPre2, @cAndar2, @cCodSal2, M->JBK_CODCUR, @cPerLet, @cHabilitacao, @cTurma, @cCodDiscip)

@ 130,098 MSGET Posicione( "JA3",1,xFilial("JA3") + cCodLoc2, "JA3_DESLOC" ) SIZE 130,7 OF oDlg PIXEL WHEN .F.
 
@ 145,007 SAY STR0011 SIZE 38,8 OF oDlg PIXEL
@ 145,048 MSGET cCodPre2 SIZE 41,7 OF oDlg PIXEL VALID ExistCpo( "JA5", cCodLoc2 + cCodPre2 )
@ 145,098 SAY STR0012 SIZE 38,8 OF oDlg PIXEL
@ 145,118 MSGET cAndar2  SIZE 41,7 OF oDlg PIXEL VALID ExistCpo( "JA5", cCodLoc2 + cCodPre2 + cAndar2 )

@ 145,170 SAY STR0013 SIZE 38,8 OF oDlg PIXEL
@ 145,187 MSGET cCodSal2 SIZE 41,7 OF oDlg PIXEL VALID ExistCpo( "JA5", cCodLoc2 + cCodPre2 + cAndar2 + cCodSal2 )

DEFINE SBUTTON FROM 170,170 TYPE 1 ACTION If( A800TudoOk( M->JBK_CODCUR, cPerLet, cHabilitacao, cTurma, cCodLoc1, cCodPre1,;
	cAndar1, cCodSal1, cCodLoc2, cCodPre2, cAndar2, cCodSal2), ( nOpc := 1, oDlg:End() ), .F. ) ENABLE OF oDlg
	
DEFINE SBUTTON FROM 170,200 TYPE 2 ACTION (nOpc := 2,oDlg:End()) ENABLE OF oDlg

ACTIVATE MSDIALOG oDlg CENTERED 

If nOpc == 1 .and. LastKey() # 27
	
	Processa( { || A800Transfere(	M->JBK_CODCUR, cPerLet, cHabilitacao, cTurma, cCodLoc1, cCodPre1, cAndar1, cCodSal1,;
									cCodLoc2, cCodPre2, cAndar2, cCodSal2, @cCodDiscip ) }, STR0028, STR0029 )

	MsgInfo( STR0030 )
	
EndIf
	
Return( .T. )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ A800LocOri ³ Autor ³ Gustavo Henrique    ³ Data ³ 11/11/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Validacao do local de origem. 							  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ EXPC1 - Codigo do curso         							  ³±±
±±³          ³ EXPC2 - Descricao do curso      							  ³±±
±±³          ³ EXPC3 - Periodo letivo          							  ³±±
±±³          ³ EXPC4 - Habilitacao           							  ³±±
±±³          ³ EXPC5 - Turma                   							  ³±±
±±³          ³ EXPC6 - Codigo do local de origem						  ³±±
±±³          ³ EXPC7 - Predio                     						  ³±±
±±³          ³ EXPC8 - Andar                      						  ³±±
±±³          ³ EXPC9 - Sala                       						  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ EXPL1 - Local de origem valido.							  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SIGAESP                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function A800LocOri( cCodCur, cDesCurso, cPerLet, cHabilitacao, cDesHabil, cTurma, cCodLoc, cCodPre, cAndar, cCodSal )

Local lRet := .T.
   
lRet := (cCodCur + cPerLet + cHabilitacao + cTurma == JBK->( JBK_CODCUR + JBK_PERLET + JBK_HABILI + JBK_TURMA ))

If ! lRet
	
	lRet := ExistCpo( "JBK", "1" + cCodCur, 3 )
	
	If lRet
	
		JBK->( dbSetOrder( 3 ) )
		lRet := JBK->( dbSeek( xFilial( "JBK" ) + "1" + cCodCur ) )
		
		If ! lRet
		
			// Este curso vigente não tem grade de aulas ativa.
			MsgInfo( STR0026, STR0015 )

		EndIf
	
	EndIf
     
EndIf

If lRet

	JBO->( dbSetOrder( 1 ) )
	JBO->( dbSeek( xFilial( "JBO" ) + JBK->( JBK_CODCUR + JBK_PERLET + JBK_HABILI + JBK_TURMA ) ) )
		
	cDesCurso	:= Posicione( "JAH", 1, xFilial("JAH") + cCodCur, "JAH_DESC" )
	cPerLet		:= JBK->JBK_PERLET
	cHabilitacao:= JBK->JBK_HABILI
	cDesHabil   := Posicione("JDK",1,xFilial("JDK") + cHabilitacao,"JDK_DESC")
	cTurma		:= JBK->JBK_TURMA		
	cCodLoc 	:= JBO->JBO_CODLOC
	cCodPre 	:= JBO->JBO_CODPRE
	cAndar		:= JBO->JBO_ANDAR
	cCodSal 	:= JBO->JBO_CODSAL

EndIf
				             
Return( lRet )
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ A800DisOri ³ Autor ³ Fernando Amorim     ³ Data ³ 17/07/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Validacao do local de origem da disciplina. 				  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ EXPC1 - Codigo do curso         							  ³±±
±±³          ³ EXPC2 - Descricao do curso      							  ³±±
±±³          ³ EXPC3 - Periodo letivo          							  ³±±
±±³          ³ EXPC4 - Habilitacao           							  ³±±
±±³          ³ EXPC5 - Turma                   							  ³±±
±±³          ³ EXPC6 - Codigo do local de origem						  ³±±
±±³          ³ EXPC7 - Predio                     						  ³±±
±±³          ³ EXPC8 - Andar                      						  ³±±
±±³          ³ EXPC9 - Sala                       						  ³±±
±±³          ³ EXPC10 - Disciplina                 						  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ 															  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SIGAESP                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function A800DisOri( cCodCur, cDesCurso, cPerLet, cHabilitacao, cDesHabil, cTurma, cCodLoc1, cCodPre1, cAndar1, cCodSal1, cCodDiscip )

Local lRet  := .T.   //Retorno da função

If !Empty(cCodDiscip)
	JBL->(dbSetOrder(1))	// JBL_FILIAL +  JBL_CODCUR + JBL_PERLET + JBL_HABILI + JBL_TURMA + JBL_CODDIS
	lRet :=	JBL->(dbSeek( xFilial( "JBL" ) + cCodCur + cPerLet + cHabilitacao + cTurma + cCodDiscip ) )
	If lRet 
		cCodLoc1 	:= JBL->JBL_CODLOC
		cCodPre1 	:= JBL->JBL_CODPRE
		cAndar1		:= JBL->JBL_ANDAR
		cCodSal1 	:= JBL->JBL_CODSAL		  
   	Else
   		MsgAlert(STR0037) //"Informe uma disciplina cadastrada para o curso vigente"			  
    Endif	  
Endif

Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ A800LocDes ³ Autor ³ Gustavo Henrique    ³ Data ³ 11/11/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Validacao do local de destino.							  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ EXPC1 - Codigo do local de destino						  ³±±
±±³          ³ EXPC2 - Predio                     						  ³±±
±±³          ³ EXPC3 - Andar                      						  ³±±
±±³          ³ EXPC4 - Sala                       						  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ EXPL1 - Local de destino valido.							  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SIGAESP                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function A800LocDes( cCodLoc, cCodPre, cAndar, cCodSal )

cCodLoc := JA5->JA5_CODLOC
cCodPre := JA5->JA5_CODPRE
cAndar	:= JA5->JA5_ANDAR
cCodSal := JA5->JA5_CODSAL
             
Return( .T. )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ A800TudoOK ³ Autor ³ Gustavo Henrique    ³ Data ³ 12/11/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Validacao de todas para transferencia: curso, local de 	  ³±±
±±³          ³ origem e destino.                                      	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ EXPC1 - Codigo do curso         							  ³±±
±±³          ³ EXPC2 - Periodo letivo          							  ³±±
±±³          ³ EXPC3 - Habilitacao           							  ³±±
±±³          ³ EXPC4 - Turma                   							  ³±±
±±³          ³ EXPC5 - Codigo do local de origem						  ³±±
±±³          ³ EXPC6 - Predio origem              						  ³±±
±±³          ³ EXPC7 - Andar origem               						  ³±±
±±³          ³ EXPC8 - Sala origem                						  ³±±
±±³          ³ EXPC9 - Codigo do local de destino					  	  ³±±	
±±³          ³ EXPC10- Predio destino             						  ³±±
±±³          ³ EXPC11- Andar destino              						  ³±±
±±³          ³ EXPC12- Sala destino               						  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ EXPL1 - Informacoes para transferencia validadas	  	      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SIGAESP                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function A800TudoOk( cCodCur, cPerLet, cHabilitacao, cTurma, cCodLoc1, cCodPre1, cAndar1, cCodSal1, cCodLoc2, cCodPre2, cAndar2, cCodSal2 )

Local oListLog
Local oDlgLog
Local lRet		:= .T.
Local aHorOri	:= {}
Local aLog		:= {}
Local aDiaSem	:= {}
Local cVarLog	:= ""
Local nExiste	:= 0
Local nInd		:= 0
Local nLen		:= 0

lRet := ! ( Empty( cCodLoc2 ) .or. Empty( cCodPre2 ) .or. Empty( cAndar2 ) .or. Empty( cCodSal2 ) )

If ! lRet

	// Local de destino deve ser informado.
	MsgInfo( STR0034, STR0015 )

Else

	JCE->( dbSetOrder( 2 ) )
	
	lRet := JCE->( dbSeek( xFilial( "JCE" ) + cCodLoc1 + cCodPre1 + cAndar1 + cCodSal1 + cCodCur + cPerLet + cHabilitacao + cTurma ) )
	
	If ! lRet
		// Esta sala não está sendo utilizada para o curso e local selecionados. // Atencao
		MsgInfo( STR0014, STR0015 )
	Else
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica se existe algum aluno no local de origem ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		JC7->( dbSetOrder( 11 ) )	
		lRet := JC7->( dbSeek( xFilial( "JC7" ) + cCodLoc1 + cCodPre1 + cAndar1 + cCodSal1 + cCodCur + cPerLet + cHabilitacao + cTurma ) )
		
		If ! lRet
	
			// Não existem alunos matriculados no local de origem informado.
		    MsgInfo( STR0027, STR0015 )
		    
		Else
	
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Monta o array com os horarios de aulas do local de origem ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			JBL->( dbSetOrder( 9 ) )	// JBL_FILIAL + JBL_CODLOC + JBL_CODPRE + JBL_ANDAR + JBL_CODSAL + JBL_CODCUR + JBL_PERLET + JBL_TURMA + JBL_CODDIS
			JBL->( dbSeek( xFilial( "JBL" ) + cCodLoc1 + cCodPre1 + cAndar1 + cCodSal1 + cCodCur + cPerLet + cHabilitacao + cTurma ) )
			
			Do While JBL->( ! EoF() .and. JBL_FILIAL == xFilial( "JBL" ) .and. JBL_CODLOC == cCodLoc1 .and. JBL_CODPRE == cCodPre1 .and.;
				JBL->JBL_ANDAR == cAndar1 .and. JBL_CODSAL == cCodSal1 .and. JBL_CODCUR == cCodCur .and. JBL_PERLET == cPerLet .and.;
				JBL->JBL_HABILI == cHabilitacao .And. JBL->JBL_TURMA == cTurma )
			
				JBL->( AAdd( aHorOri, { JBL_DIASEM, JBL_HORA1, JBL_HORA2 } ) )
			     
				JBL->( dbSkip() )
			
			EndDo
		
			// Domingo, Segunda, Terca, Quarta, Quinta, Sexta, Sabado
			aDiaSem	:= { STR0017, STR0018, STR0019, STR0020, STR0021, STR0022, STR0023 }
		
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Verifica se para o local de destino escolhido existem aulas ³
			//³	na mesma sala, dia da semana e horario                      ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			JBL->( dbSetOrder( 9 ) )
			JBL->( dbSeek( xFilial( "JBL" ) + cCodLoc2 + cCodPre2 + cAndar2 + cCodSal2 ) )
		
			Do While JBL->( ! EoF() .and. JBL_FILIAL == xFilial( "JBL" ) .and. JBL_CODLOC == cCodLoc2 .and. JBL_CODPRE == cCodPre2 .and.;
				JBL->JBL_ANDAR == cAndar2 .and. JBL_CODSAL == cCodSal2 )
		
				nExiste := JBL->( aScan( aHorOri, { |x|	JBL_DIASEM == x[1] .and. JBL_HORA1 >= x[2] .and. JBL_HORA1 <= x[3] .and.;
						   		  							JBL_HORA2  >= x[2] .and. JBL_HORA2 <= x[3] } ) )
						   							
				If nExiste # 0
					JBL->( AAdd( aLog, { JBL_DIASEM, JBL_HORA1, JBL_HORA2 } ) )
				EndIf
		
				JBL->( dbSkip() )
		
			EndDo    
		
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Se nao existir conflito pode transferir. |
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			lRet := (Len(aLog) == 0)
		
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Monta dialogo para exibir as aulas que estao na mesma sala  ³
			//³	dia da semana e hora informados no local de origem          ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If ! lRet
		                                                                          
				aLog := ASort( aLog,,, {|x,y| x[1] < y[1] } )
				
				nLen := Len( aLog )
				
				For nInd := 1 To nLen
					aLog[nInd,1] := aDiaSem[Val(aLog[nInd,1])]
				Next nInd
		                                                                    
				// Horarios de aula ja utilizados no local de destino
				DEFINE MSDIALOG oDlgLog FROM 36, 1 TO 368, 468 TITLE STR0016 PIXEL
		
				@ 15,005 SAY STR0006 SIZE 38,8 OF oDlgLog PIXEL
				@ 15,028 MSGET cCodLoc2 SIZE 41,7 OF oDlgLog PIXEL WHEN .F.
		
				@ 15,078 MSGET Posicione( "JA3", 1, xFilial("JA3") + cCodLoc2, "JA3_DESLOC" ) SIZE 150,7 OF oDlgLog PIXEL WHEN .F.
		
				@ 30,005 SAY STR0007 SIZE 38,8 OF oDlgLog PIXEL
				@ 30,028 MSGET cCodPre2 SIZE 41,7 OF oDlgLog PIXEL WHEN .F.
		
				@ 30,078 SAY STR0008 SIZE 38,8 OF oDlgLog PIXEL
				@ 30,108 MSGET cAndar2 SIZE 41,7 OF oDlgLog PIXEL WHEN .F.
		
				@ 30,162 SAY STR0009 SIZE 38,8 OF oDlgLog PIXEL
				@ 30,187 MSGET cCodSal2 SIZE 41,7 OF oDlgLog PIXEL WHEN .F.
		
				@ 45,005 LISTBOX oListLog VAR cVarLog Fields HEADER "Dia da Semana", "Hora 1", "Hora 2" ;
				SIZE 222, 100 OF oDlgLog PIXEL
			
				oListLog:SetArray(aLog)                                                                    
				oListLog:bLine := { || {	aLog[oListLog:nAt,1],;		// Dia da Semana
											aLog[oListLog:nAt,2],;		// Hora 1
											aLog[oListLog:nAt,3] }}		// Hora 2
		
				DEFINE SBUTTON FROM 150,170 TYPE 1 ACTION (nOpc := 1,oDlgLog:End()) ENABLE OF oDlgLog
				DEFINE SBUTTON FROM 150,200 TYPE 2 ACTION (nOpc := 2,oDlgLog:End()) ENABLE OF oDlgLog
				
				ACTIVATE MSDIALOG oDlgLog CENTERED
				
				If nOpc == 1
	
					// Confirma a transferência da turma XXX para a sala XXXX, mesmo já 
					// existindo uma turma alocada nesta sala ?
					lRet := MsgNoYes( STR0031 + RTrim( cTurma ) + STR0032 + RTrim( cCodSal2 ) + STR0033 )
					
				EndIf
				
			EndIf
	
		EndIf
		
	EndIf

EndIf
	
Return( lRet )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ A800Transfere ³ Autor ³ Gustavo Henrique ³ Data ³ 13/11/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Processa a transferencia dos alunos.                   	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ EXPC1 - Codigo do curso         							  ³±±
±±³          ³ EXPC2 - Periodo letivo          							  ³±±
±±³          ³ EXPC3 - Habilitacao           							  ³±±
±±³          ³ EXPC4 - Turma                   							  ³±±
±±³          ³ EXPC5 - Codigo do local de origem						  ³±±
±±³          ³ EXPC6 - Predio origem              						  ³±±
±±³          ³ EXPC7 - Andar origem               						  ³±±
±±³          ³ EXPC8 - Sala origem                						  ³±±
±±³          ³ EXPC9 - Codigo do local de destino					  	  ³±±	
±±³          ³ EXPC10- Predio destino             						  ³±±
±±³          ³ EXPC11- Andar destino              						  ³±±
±±³          ³ EXPC12- Sala destino               						  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SIGAESP                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function A800Transfere( cCodCur, cPerLet, cHabilitacao, cTurma, cCodLoc1, cCodPre1, cAndar1, cCodSal1, cCodLoc2, cCodPre2, cAndar2, cCodSal2, cCodDiscip )
                       
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ aRegs[1] = JBL - Itens da grade de aulas    |
//³ aRegs[2] = JC7 - Itens da alocacao do aluno |
//³ aRegs[3] = JCE - Vagas por disciplina       |
//³ aRegs[4] = JD2 - Datas especificas de aulas |
//³ aRegs[5] = JBO - Itens Cursos x Salas       |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aRegs 	:= { {}, {}, {}, {}, {} }
Local nLen		:= 0
Local nInd		:= 0
Local nTotReg	:= 0

ProcRegua( 5 )

IncProc()

JBL->( dbSetOrder( 9 ) )
JBL->( dbSeek( xFilial( "JBL" ) + cCodLoc1 + cCodPre1 + cAndar1 + cCodSal1 + cCodCur + cPerLet + cHabilitacao + cTurma ) )
             
Do While JBL->( ! EoF() .and.	JBL_FILIAL == xFilial( "JBL" ) .and. JBL_CODLOC == cCodLoc1 .and. JBL_CODPRE == cCodPre1 .and.;
								JBL->JBL_ANDAR == cAndar1 .and. JBL_CODSAL == cCodSal1 .and. JBL_CODCUR == cCodCur .and.;
								JBL_PERLET == cPerLet .and. JBL_HABILI == cHabilitacao .And. JBL->JBL_TURMA == cTurma  )
   
	If Empty(cCodDiscip) .OR. cCodDiscip == JBL->JBL_CODDIS
		AAdd( aRegs[1], JBL->( Recno() ) )
		
		nTotReg ++
	Endif
	
	JBL->( dbSkip() )

EndDo

IncProc()                     

JC7->( dbSetOrder( 11 ) )	
JC7->( dbSeek( xFilial( "JC7" ) + cCodLoc1 + cCodPre1 + cAndar1 + cCodSal1 + cCodCur + cPerLet + cHabilitacao + cTurma ) )

Do While JC7->( ! EoF() .and.	JC7_FILIAL == xFilial( "JC7" ) .and. JC7_CODLOC == cCodLoc1 .and. JC7_CODPRE == cCodPre1 .and.;
								JC7_ANDAR == cAndar1 .and. JC7_CODSAL == cCodSal1 .and. JC7_CODCUR == cCodCur .and.;
								JC7_PERLET == cPerLet .And. JC7_HABILI == cHabilitacao .and. JC7_TURMA == cTurma )

   	If Empty(cCodDiscip) .OR. cCodDiscip == JC7->JC7_DISCIP
   		AAdd( aRegs[2], JC7->( Recno() ) )
                
		nTotReg ++ 
	Endif
     
	JC7->( dbSkip() )

EndDo

IncProc()

JCE->( dbSetOrder( 2 ) )
JCE->( dbSeek( xFilial( "JCE" ) + cCodLoc1 + cCodPre1 + cAndar1 + cCodSal1 + cCodCur + cPerLet + cHabilitacao + cTurma ) )

Do While JCE->( ! EoF() .and.	JCE_FILIAL == xFilial( "JCE" ) .and. JCE_CODLOC == cCodLoc1 .and. JCE_CODPRE == cCodPre1 .and.;
								JCE_ANDAR == cAndar1 .and. JCE_CODSAL == cCodSal1 .and. JCE_CODCUR == cCodCur .and.;
								JCE_PERLET == cPerLet .And. JCE_HABILI == cHabilitacao .And. JCE_TURMA == cTurma )

   	If Empty(cCodDiscip) .OR. cCodDiscip == JCE->JCE_DISCIP
	   	AAdd( aRegs[3], JCE->( Recno() ) )
              
		nTotReg ++
	Endif
     
	JCE->( dbSkip() )

EndDo
         
IncProc()

JD2->( dbSetOrder( 4 ) )
JD2->( dbSeek( xFilial( "JD2" ) + cCodLoc1 + cCodPre1 + cAndar1 + cCodSal1 + cCodCur + cPerLet + cHabilitacao + cTurma ) )
                   
Do While JD2->( ! EoF() .and.	JD2_FILIAL == xFilial( "JD2" ) .and. JD2_CODLOC == cCodLoc1 .and. JD2_CODPRE == cCodPre1 .and.;
								JD2_ANDAR == cAndar1 .and. JD2_CODSAL == cCodSal1 .and. JD2_CODCUR == cCodCur .and.;
								JD2_PERLET == cPerLet .And. JD2_HABILI == cHabilitacao .and. JD2_TURMA == cTurma )

   	If Empty(cCodDiscip) .OR. cCodDiscip == JD2->JD2_CODDIS
   		AAdd( aRegs[4], JD2->( Recno() ) )
	          
		nTotReg ++ 
	Endif
	 
	JD2->( dbSkip() )							
								
EndDo    

IncProc()

JBO->( dbSetOrder( 2 ) )
JBO->( dbSeek( xFilial( "JBO" ) + cCodLoc1 + cCodPre1 + cAndar1 + cCodSal1 + cCodCur + cPerLet + cHabilitacao + cTurma ) )

Do While JBO->( ! EoF() .and.	JBO_FILIAL == xFilial( "JBO" ) .and. JBO_CODLOC == cCodLoc1 .and. JBO_CODPRE == cCodPre1 .and.;
								JBO_ANDAR == cAndar1 .and. JBO_CODSAL == cCodSal1 .and. JBO_CODCUR == cCodCur .and.;
								JBO_PERLET == cPerLet .And. JBO_HABILI == cHabilitacao .and. JBO_TURMA == cTurma )

   	
   	AAdd( aRegs[5], JBO->( Recno() ) )
              
	nTotReg ++
     
	JBO->( dbSkip() )

EndDo

ProcRegua( nTotReg )

Begin Transaction

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualiza local da grade de aulas padrao - JBL |
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nLen := Len( aRegs[ 1 ] )
	
	For nInd := 1 To nLen
	                
		IncProc()
	
		JBL->( dbGoTo( aRegs[ 1, nInd ] ) )
		
		RecLock( "JBL", .F. )
		JBL->JBL_CODLOC	:= cCodLoc2 
		JBL->JBL_CODPRE	:= cCodPre2
		JBL->JBL_ANDAR	:= cAndar2
		JBL->JBL_CODSAL	:= cCodSal2
		MsUnlock()
	
	Next nInd
	         
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualiza local da alocacao da grade de aulas do aluno por disciplina |
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nLen := Len( aRegs[ 2 ] )
	
	For nInd := 1 To nLen

		IncProc()
	
		JC7->( dbGoTo( aRegs[ 2, nInd ] ) )
		
		RecLock( "JC7", .F. )
		JC7->JC7_CODLOC	:= cCodLoc2 
		JC7->JC7_CODPRE	:= cCodPre2
		JC7->JC7_ANDAR	:= cAndar2
		JC7->JC7_CODSAL	:= cCodSal2
		MsUnlock()
	
	Next nInd

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualiza local de vagas x disciplina |
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nLen := Len( aRegs[3] )
	
	JCE->( dbSetOrder( 2 ) )
	if (JCE->( dbSeek( xFilial( "JCE" ) + cCodLoc2 + cCodPre2 + cAndar2 + cCodSal2 ) )) == .F.

		For nInd := 1 To nLen
	
			IncProc()
		
			JCE->( dbGoTo( aRegs[ 3, nInd ] ) )
			
			RecLock( "JCE", .F. )
			JCE->JCE_CODLOC	:= cCodLoc2 
			JCE->JCE_CODPRE	:= cCodPre2
			JCE->JCE_ANDAR	:= cAndar2
			JCE->JCE_CODSAL	:= cCodSal2
			MsUnlock()
		
		Next nInd
	endif
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualiza local das datas especificas de aulas |
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nLen := Len( aRegs[4] )
	
	For nInd := 1 To nLen
	             
		IncProc()
	
		JD2->( dbGoTo( aRegs[ 4, nInd ] ) )
		
		RecLock( "JD2", .F. )
		JD2->JD2_CODLOC	:= cCodLoc2 
		JD2->JD2_CODPRE	:= cCodPre2
		JD2->JD2_ANDAR	:= cAndar2
		JD2->JD2_CODSAL	:= cCodSal2
		MsUnlock()
	
	Next nInd

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualiza local das vagas por turma |
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Empty(cCodDiscip )
	nLen := Len( aRegs[5] )
	
	For nInd := 1 To nLen

		IncProc()

		JBO->( dbGoTo( aRegs[ 5, nInd ] ) )
		
		RecLock( "JBO", .F. )
		JBO->JBO_CODLOC	:= cCodLoc2 
		JBO->JBO_CODPRE	:= cCodPre2
		JBO->JBO_ANDAR	:= cAndar2
		JBO->JBO_CODSAL	:= cCodSal2
		MsUnlock()
	
	Next nInd
Endif             
End Transaction	

Return( .T. )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ Ac800Fil   ³ Autor ³ Marcos Cesar        ³ Data ³ 07/05/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Filtro do Local                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Acaa800                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Ac800Fil()

Local cFiltro := xFilial("JA3") + Posicione("JAH",1,xFilial("JAH") + M->JBK_CODCUR,"JAH_UNIDAD")

Return cFiltro
