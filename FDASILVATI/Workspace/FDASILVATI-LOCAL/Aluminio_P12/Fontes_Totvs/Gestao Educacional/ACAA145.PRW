#INCLUDE "ACAA145.ch"
#include "Protheus.ch"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑบPrograma  ณ ACAA145  ณ Autor ณ Alessandro Eric       ณ Data ณ  02/06/05ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescricao ณ Realiza a chamada dos alunos aprovados e classifica-os de  ณฑฑ
ฑฑณ          ณ acordo com o numero de vagas disponiveis para cada         ณฑฑ
ฑฑณ          ณ disciplina do concurso                                     ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณSintaxe   ณ ACAA145                                                    ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso      ณ SIGAGE - Gestao Educacional                                ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณProgramador ณ Data   ณ BOPS ณ  Motivo da Alteracao                     ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤลฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ            ณ        ณ      ณ                                          ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Function ACAA145()
Local aCores := {	{ "AC145COR() == '1'", "BR_AMARELO"	},;  // Alunos Matriculados no periodo letivo
					{ "AC145COR() == '2'", "BR_VERMELHO"},;  // Alunos nao matriculados no periodo letivo
					{ "AC145COR() == '3'", "BR_AZUL"	} }  // alunos monitores

Private cCadastro := STR0001 //"Cadastro de chamadas"
Private aRotina := { {STR0002, "AxPesqui",0,1} ,; //"Pesquisar"
		             {STR0003, "AxVisual",0,2} ,; //"Visualizar"
        		     {STR0004, "A145Prosc",0,3},; //"Processar Chamadas"
        		     {STR0027, "A145Efeti",0,4},;
        		     {STR0005, "A145Legen",0,5}} //"Legenda"

Private cString := "JER"

dbSelectArea("JER")
dbSetOrder(1)
mBrowse( 6,1,22,75,cString,,,,,,aCores)

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณA145Prosc บ Autor ณ Alessandro Eric    บ Data ณ  02/06/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Realiza o processo de  camadas.                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ ACAA145                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Function A145Prosc()
Local cPerg := "ACA145"
Local cQuery := ""
Local cChave := ""
Local aStru  := {}
Local cFileTRB
Local nInscritos := 0
Local cMarca := GetMark()
Local aRotinAux := aRotina
Local cMsg := ""
Local cAux := ""
Private cCadastro := ""
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ mv_par01 - CONCURSO ?                                        ณ
//ณ mv_par02 - CHAMADA  ?                                        ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
                            
//Criacao do arquivo de trabalho

AADD(aStru,{ "JER_OK"    , "C",2                      ,0})
AADD(aStru,{ "JER_NUMINS", "C",TamSX3("JER_NUMINS")[1],0})
AADD(aStru,{ "JER_NUMCLA", "C",TamSX3("JER_NUMCLA")[1],0})
AADD(aStru,{ "JER_NUMRA" , "C",TamSX3("JER_NUMRA" )[1],0})
AADD(aStru,{ "JER_NOME"  , "C",TamSX3("JER_NOME"  )[1],0})	
AADD(aStru,{ "JER_NUMCHA", "C",TamSX3("JER_NUMCHA")[1],0})
AADD(aStru,{ "JER_DTMAIL", "D",TamSX3("JER_DTMAIL")[1],0})
AADD(aStru,{ "JER_EMAIL" , "C",TamSX3("JA2_EMAIL") [1],0})

AjustaSx1(cPerg)

If !Pergunte(cPerg, .T.)
	Return NIL
EndIf

cFileTRB := CriaTrab(aStru,.T.)
dbUseArea(.T.,,cFileTRB,"TJER",.F.,.F.)

cQuery := "SELECT JEI_CRIDE "
cQuery += " FROM " + RetSqlName("JEI") + " JEI "
cQuery += " WHERE JEI.JEI_CODCON = '" + MV_PAR01 + "' "
cQuery += "   AND JEI.D_E_L_E_T_ = ' ' "
cQuery += "   AND JEI.JEI_FILIAL = '" + xFilial("JEI") + "' "
cQuery := ChangeQuery( cQuery )

dbUseArea( .T., 'TOPCONN', TCGENQRY(,, cQuery), "TRO", .T., .T. )
cAux := ""
While !TRO->(EOF())
	cAux += ", "
	If TRO->JEI_CRIDE == "1" //MEDIA DA DISCIPLINA CURSADA OU EQUIVALENTE
		cAux += "JEP.JEP_MEDDIS DESC"
	ElseIf TRO->JEI_CRIDE == "2" //CRA
		cAux += "JEP.JEP_CRAACA DESC"
	ElseIf TRO->JEI_CRIDE == "3" //Maior numero de monitorias
		cAux += "JEP.JEP_NUMMON DESC"
	ElseIf TRO->JEI_CRIDE == "4" //Numero da inscricao
		cAux += "JEP.JEP_NUMINS DESC"
	Endif
	TRO->(dbSkip())
End
TRO->(dbCloseArea())
cQuery := "SELECT JEP.JEP_NUMRA , JEJ.JEJ_DTCHA , JEJ.JEJ_STACHA, JA2.JA2_EMAIL,"
cQuery += "       JEP.JEP_MEDDIS, JEP.JEP_CRAACA, JEP.JEP_NUMMON, JEP.JEP_NUMINS,"
cQuery += "       JEP.JEP_CODDIS, JEP.JEP_CODCON"
cQuery += "       FROM " + RetSqlName("JEP") + " JEP "
cQuery += " INNER JOIN " + RetSqlName("JEJ") + " JEJ ON JEP.JEP_CODCON = JEJ.JEJ_CODCON "
cQuery += " INNER JOIN " + RetSqlName("JA2") + " JA2 ON JEP.JEP_NUMRA  = JA2.JA2_NUMRA "
cQuery += " WHERE JEJ.JEJ_STACHA = '1' "
cQuery += "   AND JEP.D_E_L_E_T_ = ' ' "
cQuery += "   AND JEJ.D_E_L_E_T_ = ' ' "
cQuery += "   AND JEP.JEP_FILIAL = '" + xFilial("JEP") + "'"
cQuery += "   AND JEJ.JEJ_FILIAL = '" + xFilial("JEJ") + "'"
cQuery += "   AND JEP.JEP_CODCON = '" + MV_PAR01       + "'"
cQuery += "   AND JEJ.JEJ_NUMCHA = '" + MV_PAR02       + "'"
cQuery += "   AND JEP_NUMINS NOT IN (SELECT JER_NUMINS FROM " + RetSqlName("JER") + " JER WHERE JER.D_E_L_E_T_ = ' ')"
cQuery += " ORDER BY JEP.JEP_CODCON, JEP.JEP_CODDIS, JEP.JEP_MEDPRO DESC, JEP.JEP_MEDDIS DESC, JEP.JEP_CRAACA DESC, JEP.JEP_NUMMON DESC, JEP_NUMINS DESC"
cQuery += cAux
cQuery := ChangeQuery( cQuery )

dbUseArea( .T., 'TOPCONN', TCGENQRY(,, cQuery), "TRB", .T., .T. )

TcSetField("TRB","JEJ_DTCHA","D")


//If TRB->JEJ_DTCHA > dDataBase
//	MsgStop(STR0006,STR0007) //"Data de chamada maior que a data atual. O Processo de chamadas nใo pode ser concluํdo."###"Aten็ใo!"
//Else

	TRB->(dbGoTop())
	
	While !TRB->(Eof())
	
		cQuery := "SELECT JEL.JEL_QTDVAG - JEL.JEL_VAGUTI AS VAGAS "
		cQuery += "FROM " + RetSqlName("JEL") + " JEL "
		cQuery += "WHERE JEL.D_E_L_E_T_ = ' ' "
		cQuery += "  AND JEL.JEL_FILIAL = '" + xFilial("JEL")    + "'"
		cQuery += "  AND JEL.JEL_CODCON = '" + MV_PAR01          + "'"
		cQuery += "  AND JEL.JEL_CODDIS = '" + TRB->(JEP_CODDIS) + "'"
		cQuery := ChangeQuery( cQuery )
	
		dbUseArea( .T., 'TOPCONN', TCGENQRY(,, cQuery), "TRV", .T., .T. )
	
		If TRV->(VAGAS) == 0 //Nao tem vagas
			cChave := TRB->(JEP_CODCON+JEP_CODDIS)
		Else
			cChave := TRB->JEP_CODCON + TRB->JEP_CODDIS
			nInscritos := 0
			While !TRB->(EOF()) .AND. TRB->(TRB->JEP_CODCON + TRB->JEP_CODDIS) == cChave .AND. nInscritos < TRV->(VAGAS)
	
				nInscritos += 1
				Reclock("TJER",.T.)
				TJER->(JER_OK)     := "  "
				TJER->(JER_NUMINS) := TRB->(JEP_NUMINS)
				TJER->(JER_NUMCLA) := StrZero(nInscritos,3)
				TJER->(JER_NUMRA)  := TRB->(JEP_NUMRA)
				TJER->(JER_NOME)   := Posicione("JA2",1,xFilial("JA2")+TJER->(JER_NUMRA),"JA2->JA2_NOME")
				TJER->(JER_NUMCHA) := MV_PAR02
				TJER->(JER_EMAIL)  := Posicione("JA2",1,xFilial("JA2")+TJER->(JER_NUMRA),"JA2->JA2_EMAIL")
				MsUnlock()
				TRB->(dbSkip())
			End
		Endif
		
		While !TRB->(EOF()) .AND. TRB->(JEP_CODCON+JEP_CODDIS) == cChave
			TRB->(dbSkip())
		End
	
		TRV->(dbCloseArea())
	End

	TJER->(dbGoTop())
	
	If !TJER->(Eof())
		aRotina := {}
		cCadastro := STR0028
		aCampos := {{"JER_OK",,},{"JER_NUMINS",,"Inscri็ใo"},{"JER_NUMCLA",,"Classifica็ใo"},{"JER_NUMRA",,"RA"},{"JER_NOME",,"Aluno"},;
							{"JER_NUMCHA",,"Chamada"}}
	
		MarkBrow("TJER","JER_OK",,aCampos,,cMarca)
		aRotina := aRotinAux
		
		TJER->(dbGoTop())
		
		While !TJER->(Eof())
			Reclock("JER",.T.)
			JER->JER_NUMINS := TJER->JER_NUMINS
			JER->JER_NUMCLA := TJER->JER_NUMCLA
			JER->JER_NUMRA  := TJER->JER_NUMRA
			JER->JER_NUMCHA := TJER->JER_NUMCHA
			cMsg := STR0008 + CHR(13) + CHR(10) //"Voc๊ foi aprovado no concurso para monitor. Dados do concurso"
			cMsg += STR0009 + MV_PAR01 + CHR(13) + CHR(10) //"Concurso n๚mero: "
			cMsg += STR0010 + JER->JER_NUMINS + CHR(13) + CHR(10) //"Inscri็ใo n๚mero: "
			cMsg += STR0011 + JER->JER_NUMCLA + CHR(13) + CHR(10) //"Classifica็ใo: "
			cMsg += STR0012 + JER->JER_NUMCHA + CHR(13) + CHR(10) //"Chamada: "
			cMsg += STR0013 + dtoc(JEJ->JEJ_DTASS) + CHR(13) + CHR(10) //"Data mแxima para assinatura do contrato: "

			If TJER->(JER_OK) == cMarca //Envia e-mail
				If ACSendMail( , , , , TJER->JER_EMAIL, STR0014, cMsg)//Falta mensagem do e-mail //"Monitoria"
					JER->JER_DTMAIL := dDataBase
				Endif
			Endif
			MsUnlock()
			TJER->(dbSkip())
		End
		
		JEJ->(dbSetOrder(1))
		JEJ->(dbSeek(xFilial("JEJ")+MV_PAR01+MV_PAR02))
		IF !Eof()
			Reclock("JEJ",.F.)
			JEJ->JEJ_STACHA := "2"
			MsUnlock()
		Endif
		MsgInfo(STR0015, STR0016) //"Processo de chamadas realizado com sucesso!"###"Informa็ใo"
		
	Else
		MsgStop(STR0017,STR0016) //"Nใo existem alunos para os parโmetros informados."###"Informa็ใo"
	Endif
		
//Endif

TRB->(dbCloseArea())
TJER->(dbCloseArea())

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณA145Efeti บ Autor ณ Alessandro Eric    บ Data ณ  08/06/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Realiza a efetiva็ใo do monitor.                           บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ A145Efeti                                                  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Function A145Efeti(calias, nReg, nOpcx)
Local cQuery := ""
Local MV_ACNUMMO := GetMV("MV_ACNUMMO")
Local cAux := AC145COR()
If cAux == "3"
	MsgStop(STR0018, STR0019) //"Aluno jแ matriculado nesta monitoria."###"Aten็ใo"
	Return
ElseIf  cAux == "2"
	MsgStop(STR0020,STR0019) //"Aluno nใo pode ser contratado, pois nใo esta matriculado neste preํodo letivo."###"Aten็ใo"
	Return
Endif

cQuery := "SELECT JEL.JEL_CODCON, JEL.JEL_QTDVAG - JEL.JEL_VAGUTI AS VAGAS "
cQuery += "FROM "       + RetSqlName("JEP") + " JEP "
cQuery += "INNER JOIN " + RetSqlName("JER") + " JER ON JEP.JEP_NUMINS = JER.JER_NUMINS "
cQuery += "INNER JOIN " + RetSqlName("JEL") + " JEL ON JEP.JEP_CODCON = JEL.JEL_CODCON AND JEP.JEP_CODDIS = JEL.JEL_CODDIS "
cQuery += "WHERE JER.JER_NUMRA  = '" + JER->JER_NUMRA  + "' "
cQuery += "  AND JER.JER_NUMINS = '" + JER->JER_NUMINS + "' "
cQuery += "  AND JER.D_E_L_E_T_ = ' ' "
cQuery += "  AND JEP.D_E_L_E_T_ = ' ' "
cQuery += "  AND JEL.D_E_L_E_T_ = ' ' "
cQuery += "  AND JER.JER_FILIAL = '" + xFilial("JER") + "' "
cQuery += "  AND JEL.JEL_FILIAL = '" + xFilial("JEL") + "' "
cQuery += "  AND JEP.JEP_FILIAL = '" + xFilial("JEP") + "' "

cQuery := ChangeQuery( cQuery )

dbUseArea( .T., 'TOPCONN', TCGENQRY(,, cQuery), "TRV", .T., .T. )

If TRV->(VAGAS) == 0 //Nao tem vagas
	MsgStop(STR0021, STR0019) //"Nใo existem vagas disponํveis para esta monitoria."###"Aten็ใo"
Else
	cQuery := "SELECT COUNT(JES.JES_NUMRA) AS nMonitoria "
	cQuery += "FROM " + RetSqlName("JES") + " JES "
	cQuery += "WHERE JES.JES_NUMRA = '" + JER->JER_NUMRA + "'"
	cQuery += "  AND JES.D_E_L_E_T_ = ' ' "
	cQuery += "  AND JES.JES_FILIAL = '" + xFilial("JES") + "'"
	cQuery := ChangeQuery( cQuery )
	
	dbUseArea( .T., 'TOPCONN', TCGENQRY(,, cQuery), "TRN", .T., .T. )
	If TRN->nMonitoria + 1 > MV_ACNUMMO
		MsgStop(STR0022,STR0016) //"Aluno jแ poss๚i o n๚mero mแximo de monitorias permitida."###"Informa็ใo"
	Else
		A145tela(calias, nReg, nOpcx)
		
	Endif
	TRN->(dbCloseArea())
Endif
TRV->(dbCloseArea())
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ A145Tela บ Autor ณ Alessandro Eric    บ Data ณ  08/06/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Modelo 2 para efetivacao do monitor.                       บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ A145Tela                                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/

Function A145TELA(calias, nReg, nOpcx)

Local aArea := GetArea()
Local aSize    := {}
Local aObjects := {}
Local aInfo    := {}
Local aPosObj  := {}
Local aPosGet  := {}
Local nUsado   := 0
Local npCodPro := 0
Local lDel := .F.
Local oDlg
Local oGet
Local i
Local lOk := .F.
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Campos p/ alteracao da Enchoice.            ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
Local   aAltera := {}
Private aHeader := {}
Private aCols   := {}

// Carrega aHeader
dbSelectArea("SX3")
dbSetOrder(1)
dbSeek("JEQ")

While !EOF() .And. X3_ARQUIVO == "JEQ"
	If x3Uso(X3_USADO);
		 .And. cNivel >= X3_NIVEL

		nUsado += 1

		aAdd(aHeader, {Trim(X3_TITULO), X3_CAMPO, X3_PICTURE, ;
		X3_TAMANHO, X3_DECIMAL, x3_valid, ;
		X3_USADO, X3_TIPO, X3_ARQUIVO, X3_CONTEXT})
	EndIf
		
	dbSelectArea("SX3")
	dbSkip()
EndDo                                                                              

// Carrega aCols
dbSelectArea("JEQ")
dbSetOrder(1)

	JEQ->(Dbseek(xFilial("JEQ")+JER->JER_NUMINS))
	While JEQ->(!EOF()).And. JEQ->JEQ_FILIAL == xFilial("JEQ")	.And.JEQ->JEQ_NUMINS == JER->JER_NUMINS
		
		aAdd(aCols, Array(nUsado + 1))
		
		For i := 1 to nUsado	
			If	aHeader[i,10] = "V"
				aCols[Len(aCols), i] := CriaVar(aHeader[i,2])
			Else
				aCols[Len(aCols)][i] := FieldGet(FieldPos(aHeader[i][2]))
			EndIf
		Next i
		
		aCols[Len(aCols)][nUsado + 1] := .F.
		
		JEQ->(dbSkip())
	EndDo

// Calcula as dimensoes dos objetos
aSize := MsAdvSize(.T.)

// calcula coordenadas do objeto
aAdd(aObjects, {50, 100, .T., .T.})
aAdd(aObjects, {50, 50, .T., .T.})

aInfo := {aSize[1], aSize[2], aSize[3], aSize[4], 5, 5}
aPosObj := msObjSize(aInfo, aObjects, .T.)
aPosGet := msObjGetPos(aSize[3] - aSize[1], 396, {{5,30,140,165,150}})

// Monta dialogo
Define msDialog oDlg Title OemtoAnsi(cCadastro) From aSize[7],0 to aSize[6],aSize[5] of oMainWnd Pixel

cAlias := "JEP"
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Rotina para geracao de variaveis de memoria.       ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
JEP->(dbSetOrder(1))
JEP->(dbSeek(xFilial("JEP")+JER->JER_NUMINS))
AcaMemory(cAlias,"")

EnChoice( cAlias, , nOpcx,,,,, aPosObj[1], aAltera, , , , , , , .T.)

oGet := msGetDados():New(aPosObj[2][1], aPosObj[2][2], aPosObj[2][3], aPosObj[2][4], nOpcx, "AllWaysTrue", "AllWaysTrue", , lDel,,, .T.,Len(aCols))

Activate msDialog oDlg on Init EnchoiceBar(oDlg, {|| lOk := .T.,oDlg:End()}, {|| oDlg:End()})

If lOk //Grava informacoes
	Reclock("JES",.T.)
	JES->JES_FILIAL := xFilial("JES")
	JES->JES_NUMRA  := M->JEP_NUMRA
	JES->JES_CODCUR := M->JEP_CODCUR
	JES->JES_PERLET := M->JEP_PERLET
	JES->JES_CODHAB := M->JEP_CODHAB
	JES->JES_CODDIS := M->JEP_CODDIS
	JES->JES_NUMINS := M->JEP_NUMINS
	JES->JES_TIPCON := "1"
	JES->JES_DTSIT  := dDataBase
	JES->JES_SITMON := "1"
	MsUnlock()
	
	JEL->(dbSetOrder(1))//JEL_FILIAL+JEL_CODCON+JEL_CODDIS

	If JEL->(dbSeek(xFilial("JEL")+TRV->JEL_CODCON+M->JEP_CODDIS ))
		Reclock("JEL",.F.)
		JEL->JEL_VAGUTI += 1
		MsUnlock()
	Endif
	
Endif
RestArea(aArea)

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ A145Auto บ Autor ณ Alessandro Eric    บ Data ณ  09/06/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Job para verificacao  da situacao da monitoria.            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ ACAA145                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Function A145Auto()
Local aArea := GetArea()

JES->(dbSetOrder(1))
While !JES->(EOF())
	If JES->(JES_SITMON) == "1" //Monitoria ativa
		If !(JES->(JES_DTINI) <= dDatabase .AND. JES->(JES_DTFIM) >= dDataBase) //fora do periodo esta ativa ainda
			Reclock("JES",.T.)
			JES->JES_SITMON := "2"//Inativa
			JES->JES_DTSIT  := dDataBase
			MsUnlock()
		Endif
	Endif
	JES->(dbSkip())
End

RestArea(aArea)

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณPrograma  ณ A145Legenณ Autor ณAlessandro Eric        ณ Data ณ09.06.2005ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri…o ณExibe a legenda.                                            ณฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ A145Legen                                                  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Function A145Legen
Local aCorDsc := {}

// preenche legenda
aAdd(aCorDsc, {"BR_AMARELO" , STR0029}) //"Aluno matriculado no perํodo letivo"
aAdd(aCorDsc, {"BR_VERMELHO", STR0023}) //"Aluno nใo matriculado no perํodo letivo"
aAdd(aCorDsc, {"BR_AZUL"    , STR0024}) //"Aluno Monitor"

brwLegenda(STR0005, STR0005, aCorDsc) //"Legenda"###"Legenda"

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณPrograma  ณ AC145COR ณ Autor ณAlessandro Eric        ณ Data ณ03.06.2005ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri…o ณCheca a cor da legenda na MBrowse.                          ณฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ ACAA145 - Valida a cor da legenda da MBrowse.              บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Function AC145COR
Local nRet := "2"
Local cChave := xFilial("JBE")+JER->JER_NUMRA
Local aArea := GetArea()

JBE->(dbSetOrder(1))
JBE->(dbSeek(cChave))

While !JBE->(Eof()) .AND. cChave == xFilial("JBE")+JER->JER_NUMRA
	If JBE->JBE_SITUAC == "2" .AND. JBE->JBE_ATIVO == "1" //Aluno matriculado
		nRet   := "1"
		cChave := ""
	Else// If JBE->JBE_SITUAC == "1" .AND. JBE->JBE_ATIVO <> "1" //Aluno nao matriculado
		nRet := "2"
		JBE->(dbSkip())
	Endif
End
If nRet == "1" //Aluno esta matriculado, ver se tem monitoria	
	
	JES->(dbSetOrder(1))//JES_FILIAL+JES_NUMRA+JES_CODCUR+JES_PERLET+JES_CODHAB+JES_CODDIS

	If JES->(dbSeek(xFilial("JES")+JBE->(JBE_NUMRA+JBE_CODCUR)))//Aluno monitor
		nRet := "3"
	Endif
	
Endif	
RestArea(aArea)
Return nRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณPrograma  ณAjustaSX1 ณ Autor ณAlessandro Eric        ณ Data ณ02.06.2005ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri…o ณMonta perguntas no SX1.                                     ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function AjustaSx1(cPerg)

PutSx1(cPerg,"01",STR0025 ," "," ","mv_ch0","C",06,0,0,"G","!Vazio() .AND. ExistCpo('JEH')"                  ,"JEH" ,,,"mv_par01") //"Concurso"
PutSx1(cPerg,"02",STR0026 ," "," ","mv_ch1","C",03,0,0,"G","!Vazio() .AND. ExistCpo('JEJ',MV_PAR01+MV_PAR02)","JEJ" ,,,"mv_par02") //"Chamada"

Return
