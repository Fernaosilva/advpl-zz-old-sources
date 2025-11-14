#INCLUDE "ACAA065.ch"
#INCLUDE "PROTHEUS.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ ACAA065  ³ Autor ³ Cristiane Moreto      ³ Data ³ 12/04/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Publicacao de Cursos / Eventos de Extensao por E-mail      ³±±
±±³          ³                                                            ³±±
±±³          ³ Possibilitar a transmissao de e-mails para divulgacao dos  ³±±
±±³          ³ Cursos / Eventos de Extensao.                              ³±±
±±³          ³ Possui Ponto de Entrada(AC065Msg) para que sejam informados³±±
±±³          ³ o Titulo da mensagem, o HTML que compoe o corpo da mensagem³±±
±±³          ³ e o arquivo a ser enviado.                                 ³±±
±±³          ³ O Ponto de Entrada deve retornar um array no seguinte      ³±±
±±³          ³ formato : aEmail[cTitulo][cCorpo][cAnexo]                  ³±±
±±³          ³ Grava Log com eventuais problemas no envio dos e-mails     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ACAA065                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAGE - Gestao Educacional                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Thiago      ³07/06/05³----- ³Solicitacao de Melhoria no Projeto Logico ³±±
±±³            ³        ³      ³durante implantacao.                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function ACAA065()                                                           
Private cPerg := "ACA065"                                          

// Parametros utilizados na rotina
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ mv_par01         RA De                         	  ³
//³ mv_par02         RA Ate                        	  ³
//³ mv_par03         Curso Padrao De                  ³
//³ mv_par04         Curso Padrao Ate                 ³
//³ mv_par05         Periodo Letvio De                ³
//³ mv_par06         Periodo Letvio Ate               ³
//³ mv_par07         Habilitacao De                   ³
//³ mv_par08         Habilitacao Ate                  ³
//³ mv_par09         Ano De                           ³
//³ mv_par10         Ano Ate                          ³
//³ mv_par11         Unidade De                       ³
//³ mv_par12         Unidade Ate                      ³
//³ mv_par13         Turno De                         ³
//³ mv_par14         Turno Ate                        ³
//³ mv_par15         Alunos Formados                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ


AjustaSX1(cPerg)
If Pergunte(cPerg,.T.)
	PROCESSA({|| A065Email()},STR0001)  //"Selecionando Alunos ..."
Endif
                                                  
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ A065Email³ Autor ³ Cristiane Moreto      ³ Data ³ 12/04/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Selecao dos Alunos que receberao E-mail                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ A065Email                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ACAA065                                                    ³±±  
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function A065Email()

Local cQuery := ""
Local aEmail := {}
Local cAccount :=GetMV( "MV_RELACNT" )
Local cPassword := GetMV( "MV_RELPSW"  )
Local cServer := GetMV( "MV_RELSERV" )
Local cFrom :=GetMV( "MV_RELACNT" )
Local cError := ""

cQuery := "SELECT JBE_NUMRA NUMRA, JA2_NOME NOME, JA2_EMAIL EMAIL"
cQuery += " FROM "+ RetSqlName("JBE") + " JBE, "
cQuery +=           RetSqlName("JAH") + " JAH, "
cQuery +=           RetSqlName("JA2") + " JA2 "
cQuery += " WHERE JBE.JBE_NUMRA BETWEEN ' " + MV_PAR01 + "' AND '" + MV_PAR02 + "'"
cQuery += " AND JBE.JBE_CODCUR BETWEEN ' " + MV_PAR03 + "' AND '" + MV_PAR04 + "'"
cQuery += " AND JBE.JBE_PERLET BETWEEN ' " + MV_PAR05 + "' AND '" + MV_PAR06 + "'"
cQuery += " AND JBE.JBE_HABILI BETWEEN ' " + MV_PAR07 + "' AND '" + MV_PAR08 + "'"
cQuery += " AND JBE.JBE_ANOLET BETWEEN ' " + MV_PAR09 + "' AND '" + MV_PAR10 + "'"
cQuery += " AND JBE.JBE_CODCUR = JAH.JAH_CODIGO "
cQuery += " AND JAH.JAH_UNIDAD BETWEEN ' " + MV_PAR11 + "' AND '"+ MV_PAR12 + "'"
cQuery += " AND JAH.JAH_TURNO BETWEEN ' " + MV_PAR13 + "' AND '"+ MV_PAR14 + "'"
If MV_PAR15 = 1 // Alunos Formados = Sim
	cQuery += "AND JBE.JBE_ATIVO = '5'"
Else // Alunos Formados = Nao
	cQuery += "	AND JBE.JBE_ATIVO = '1'"
Endif
cQuery += " AND JA2.JA2_NUMRA = JBE.JBE_NUMRA "
cQuery += " AND JA2.JA2_EMAIL <> ' '"
cQuery += " AND JA2.JA2_FILIAL = '" + xFilial("JA2") + "'"
cQuery += " AND JBE.JBE_FILIAL = '" + xFilial("JBE") + "'"
cQuery += " AND JAH.JAH_FILIAL = '" + xFilial("JAH") + "'"
cQuery += " AND JA2.D_E_L_E_T_ = ' '"
cQuery += " AND JBE.D_E_L_E_T_ = ' '"
cQuery += " AND JAH.D_E_L_E_T_ = ' '"    
cQuery += " GROUP BY JBE_NUMRA, JA2_NOME, JA2_EMAIL"

cQuery := ChangeQuery(cQuery)
MemoWrite("C:\ACAA065.SQL",cQuery)
DbUseArea( .T., 'TOPCONN', TCGENQRY(,, cQuery), "TRB", .T., .T. )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ponto de entrada - Permite informar Titulo e Descricao da Mensagem ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ExistBlock("AC065Msg")
	aEmail := ExecBlock( "AC065Msg", .F., .F.)	

	DbSelectArea("TRB")

	If Eof()
		MsgAlert(STR0002) //"Para os parâmetros informados, nenhum e-mail será enviado."
	Endif

	While !Eof()
		lSendOk := ACSendMail(cAccount,cPassword,cServer,cFrom,TRB->EMAIL+Chr(59),aEmail[1][1],aEmail[1][2],Iif( aEmail[1][3] == NIL, "", aEmail[1][3] ),.F.,@cError)
		If !lSendOk
			//Trata Erro no envio do email   
			AcaLog( "LogMail.txt", 'Function A065Email()->' + cError )
		EndIf
		DbSkip()   	
	EndDo
	
Else
	MsgAlert(STR0003) //"Nenhum e-mail será enviado pois o Ponto de Entrada AC065Msg não existe."
EndIf

DbSelectArea("TRB")
DbCloseArea()

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³AjustaSX1 ³ Autor ³Cristiane Moreto       ³ Data ³12.04.2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Monta perguntas no SX1.                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function AjustaSx1(cPerg)

PutSx1(cPerg,"01",STR0004," "," ","mv_ch1","C",15,0,0,"G","Vazio().Or.ExistCpo('JA2')"                        ,"JA2",,,"mv_par01")  //"RA de ?"
PutSx1(cPerg,"02",STR0005," "," ","mv_ch2","C",15,0,0,"G","'Z' $ mv_par02 .Or. ExistCpo('JA2')"               ,"JA2",,,"mv_par02")  //"RA ate ?"
PutSx1(cPerg,"03",STR0006," "," ","mv_ch3","C",06,0,0,"G","Vazio().Or. ExistCpo('JAF')"                       ,"JAF",,,"mv_par03")  //"Curso Padrao de ?"
PutSx1(cPerg,"04",STR0007," "," ","mv_ch4","C",06,0,0,"G","'Z' $ mv_par04 .Or. ExistCpo('JAF')"               ,"JAF",,,"mv_par04")  //"Curso Padrao ate ?"
PutSx1(cPerg,"05",STR0008," "," ","mv_ch5","C",02,0,0,"G",                                                    ,""   ,,,"mv_par05")  //"Periodo Letivo de ?"
PutSx1(cPerg,"06",STR0009," "," ","mv_ch6","C",02,0,0,"G","naovazio"                                          ,""   ,,,"mv_par06")  //"Periodo Letivo ate ?"
PutSx1(cPerg,"07",STR0010," "," ","mv_ch7","C",06,0,0,"G","Vazio().Or. ExistCpo('JDK')"                       ,"J50",,,"mv_par07")  //"Habilitacao de ?"
PutSx1(cPerg,"08",STR0011," "," ","mv_ch8","C",06,0,0,"G","'Z' $ mv_par08 .Or. ExistCpo('JDK')"               ,"J50",,,"mv_par08")  //"Habilitacao ate ?"
PutSx1(cPerg,"09",STR0012," "," ","mv_ch9","C",04,0,0,"G",                                                    ,""   ,,,"mv_par09")  //"Ano de ?"
PutSx1(cPerg,"10",STR0013," "," ","mv_cha","C",04,0,0,"G","naovazio"                                          ,""   ,,,"mv_par10")  //"Ano ate ?"
PutSx1(cPerg,"11",STR0014," "," ","mv_chb","C",06,0,0,"G","Vazio().Or. ExistCpo('JA3')"                       ,"JA3",,,"mv_par11")  //"Unidade de ?"
PutSx1(cPerg,"12",STR0015," "," ","mv_chc","C",06,0,0,"G","'Z' $ mv_par12 .Or. ExistCpo('JA3')"               ,"JA3",,,"mv_par12")  //"Unidade ate ?"
PutSx1(cPerg,"13",STR0016," "," ","mv_chd","C",03,0,0,"G","Vazio() .Or. ExistCpo('SX5','F5'+ mv_par13)"       ,"F5" ,,,"mv_par13")  //"Turno de ?"
PutSx1(cPerg,"14",STR0017," "," ","mv_che","C",03,0,0,"G","'Z' $ mv_par14 .Or. ExistCpo('SX5','F5'+ mv_par14)","F5" ,,,"mv_par14")  //"Turno ate ?"
PutSx1(cPerg,"15",STR0018," "," ","mv_chf","C",01,0,0,"C","naovazio"                                          ,""   ,,,"mv_par15","Sim","Sim","Sim","","Nao","Nao","Nao") //"Alunos Formados ?"

Return
