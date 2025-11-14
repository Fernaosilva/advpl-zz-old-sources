#INCLUDE "ACAR250.CH" 
#INCLUDE "PROTHEUS.CH"

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณPrograma  ณ ACAR250	ณ Autor ณ Cesar Augusto Bianchi ณ Data ณ 19/06/09 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri…o ณ Emite a listagem de alunos                                 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณUso		 ณ Especifico Academico 									  ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤมฤฤฤยฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ PROGRAMADOR  ณ DATA   ณ BOPS ณ  MOTIVO DA ALTERACAO                   ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤลฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณCesar Bianchi ณ08/06/09ณ----- ณRelatorio Re-Desenvolvido parcialmente  ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Function ACAR250()
Local _cArqTmp	:= ""
Local cString	:= "JBE"
Local aOrd		:= {STR0001,STR0002} //"RA do Aluno"###"Nome do Aluno"
Local wnrel		:= "ACAR250"
Local cDesc1	:= STR0004 //"Emite a listagem dos alunos de acordo com os "
Local cDesc2	:= STR0005 //"parametros informados"
Local cDesc3	:= ""
Local cPerg		:= "ACR250"
Private cTamanho:= "G"
Private nomeprog:= "ACAR250"
Private cTitulo	:= STR0003 //"RELACAO DE ALUNOS"
Private lSubTurma := JBE->(FieldPos("JBE_SUBTUR")) > 0
Private lNroCha	:= JBE->(FieldPos("JBE_CHAMAD")) > 0	
Private aReturn	:=  {"Zebrado", 1, "Administracao", 2, 2, 1,"",1}
Private m_pag 	:= 01
Private lImprimiu := .F.

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณRealiza a Validacao da chave de acesso ao modulo do GE na versao 11ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
ACAA999()


//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤ
//ณ Variaveis utilizadas para parametros
//ณ mv_par01    Curso Padrao De    ?
//ณ mv_par02    Curso Padrao Ate   ?
//ณ mv_par03    Periodo Letivo De  ?
//ณ mv_par04    Periodo Letivo Ate ?
//ณ mv_par05    Turma De           ?
//ณ mv_par06    Turma Ate          ?
//ณ mv_par07    Ano Letivo De      ?
//ณ mv_par08    Ano Letivo Ate     ?
//ณ mv_par09    Periodo do Ano De  ?
//ณ mv_par10    Periodo do Ano Ate ?
//ณ mv_par11    Unidade De         ?
//ณ mv_par12    Unidade Ate        ?
//ณ mv_par13    Turno De           ?
//ณ mv_par14    Turno Ate          ?
//ณ mv_par15    Area De            ?
//ณ mv_par16    Area Ate           ?
//ณ mv_par17    Situacao Aluno De  ?
//ณ mv_par18    Situacao Aluno Ate ?
//ณ mv_par19    Regime de          ?
//ณ mv_par20    Regime Ate         ?
//ณ mv_par21    Tipo de Relatorio  ? (1=Sintetico;2=Analitico)
//ณ mv_par22    Status Alunos      ? (1=Efetivo;2=Provisorio;3=Todos)
//ณ mv_par23    Tipo Matricula De  ? 
//ณ mv_par24    Tipo Matricula Ate ? 
//ณ mv_par25    Kit de Matricula   ? (1=Entrege;2=Pendente;3=Todos)
//| mv_par26    SubTurma De?
//| mv_par27    SubTurma Ate?
//| mv_par28    Considera Pre Matriculado ? (1=Sim; 2=Nao)
//| mv_par29    Imprime Subtotal? (1=Sim; 2=Nao)
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤ                                 
//Faz ajustes no Dicionario de Dados
AjustaSX()

Pergunte(cPerg,.F.)

wnrel := SetPrint('JBE','ACR250',cPerg,@cTitulo,"","","" ,.F.,{} ,.F.,"G",,.F.,.F.,,,.F.,'COM1')
If nLastKey == 27
	Set Filter To
	Return
EndIf

// Chamada da rotina de impressao do relatขrio...
SetDefault(aReturn,'JBE')
RptStatus( { |lEnd| Ac250Load( @lEnd, wnrel, cString ) } )

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Se impressao em disco, chama o gerenciador de impressao...          ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If aReturn[5]==1
	dbCommitAll()
	SET PRINTER TO
	OurSpool(wnrel) 
Endif
MS_FLUSH()

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAc250Load บAutor  ณCesar A. Bianchi    บ Data ณ  10/06/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRealiza a impressao do relatorio de Alunos.                 บฑฑ
ฑฑบ          ณMonta as querys em forma de CASCATA para garantir que os subบฑฑ
ฑฑบ          ณtotais sejam impressos corretamente ao termino de cada grupoบฑฑ
ฑฑบ          ณ(Unidade, Area, Turno, Curso Vigente, Perlet, Habili, Turma)บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณMP811 - Gestao Educacional.                                 บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function Ac250Load(lEnd, wnrel, cString)
Local cQuery := "" 
Local cCursoAnt := ""
Private lAnalitico := mv_par21 == 2
Private nLin := 5
Private nColt:= 10 
Private lMesmo:= .F.
Private lPrim := .T.

dbSelectArea('JA2')
SetRegua(JBE->(RecCount()))

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณSeleciona todas as unidades da base de dadosณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
cQuery := " SELECT DISTINCT JA3.JA3_CODLOC CODLOCAL, JA3.JA3_DESLOC DESLOC FROM " 
cQuery += retsqlname('JA3') + " JA3, "
cQuery += retsqlname('JAH') + " JAH, "
cQuery += retsqlname('JAF') + " JAF, "
cQuery += retsqlname('JAR') + " JAR, " 
cQuery += retsqlname('SX5') + " SX5, "
cQuery += retsqlname('JBO') + " JBO "
cQuery += " WHERE JA3.JA3_FILIAL = '" + xFilial('JA3') + "'"
cQuery += " 	AND JAH.JAH_FILIAL = '" + xFilial('JAH') + "'"
cQuery += " 	AND JAF.JAF_FILIAL = '" + xFilial('JAF') + "'"
cQuery += " 	AND JAR.JAR_FILIAL = '" + xFilial('JAR') + "'"
cQuery += " 	AND SX5.X5_FILIAL = '" + xFilial('SX5') + "'"
cQuery += " 	AND JBO.JBO_FILIAL = '" + xFilial('JBO') + "'"
cQuery += " 	AND JA3.JA3_ACERVO <> '1' "
cQuery += " 	AND SX5.X5_TABELA = 'F5' "
cQuery += " 	AND JA3.JA3_CODLOC = JAH.JAH_UNIDAD "
cQuery += " 	AND JAF.JAF_COD = JAH.JAH_CURSO "   
cQuery += "     AND JAF.JAF_VERSAO = JAH.JAH_VERSAO "                           
cQuery += " 	AND JAR.JAR_CODCUR = JAH.JAH_CODIGO " 
cQuery += " 	AND SX5.X5_CHAVE = JAH.JAH_TURNO "
cQuery += " 	AND JBO.JBO_CODCUR = JAR.JAR_CODCUR "
cQuery += " 	AND JBO.JBO_PERLET = JAR.JAR_PERLET "
cQuery += " 	AND JBO.JBO_HABILI = JAR.JAR_HABILI "
cQuery += " 	AND JA3.JA3_CODLOC BETWEEN '" + MV_PAR11 + "' AND '" + MV_PAR12 + "'"  //CODLOC
cQuery += " 	AND SX5.X5_CHAVE BETWEEN '"   + MV_PAR13 + "' AND '" + MV_PAR14 + "'"  //TURNO
cQuery += " 	AND JAR.JAR_PERLET BETWEEN '" + MV_PAR03 + "' AND '" + MV_PAR04 + "'"  //PERLET
cQuery += " 	AND JAR.JAR_ANOLET BETWEEN '" + MV_PAR07 + "' AND '" + MV_PAR08 + "'"  //ANOLET
cQuery += " 	AND JAR.JAR_PERIOD BETWEEN '" + MV_PAR09 + "' AND '" + MV_PAR10 + "'"  //PERIOD
cQuery += " 	AND JAF.JAF_AREA BETWEEN '"   + MV_PAR15 + "' AND '" + MV_PAR16 + "'"  //AREA
cQuery += " 	AND JAF.JAF_REGIME BETWEEN '" + MV_PAR19 + "' AND '" + MV_PAR20 + "'"  //REGIME
cQuery += " 	AND JAH.JAH_CURSO BETWEEN '"  + MV_PAR01 + "' AND '" + MV_PAR02 + "'"  //CURSO
cQuery += " 	AND JBO.JBO_TURMA BETWEEN '"  + MV_PAR05 + "' AND '" + MV_PAR06 + "'"  //TURMA
cQuery += " 	AND JA3.D_E_L_E_T_ = ' ' "
cQuery += " 	AND JAH.D_E_L_E_T_ = ' ' "
cQuery += " 	AND JAF.D_E_L_E_T_ = ' ' "
cQuery += " 	AND JAR.D_E_L_E_T_ = ' ' "
cQuery += " 	AND SX5.D_E_L_E_T_ = ' ' "
cQuery += " 	AND JBO.D_E_L_E_T_ = ' ' "
cQuery += " ORDER BY JA3.JA3_CODLOC ASC "
cQuery := ChangeQuery(cQuery)
iif(Select('UNI')>0,UNI->(dbCloseArea()),Nil)
dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"UNI", .F., .T.)

While UNI->(!Eof())
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณSeleciona todos os turnos da unidadeณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	cQuery := " SELECT DISTINCT SX5.X5_CHAVE CODTURNO FROM " 
	cQuery += retsqlname('SX5') + " SX5, " 
	cQuery += retsqlname('JAH') + " JAH, "
	cQuery += retsqlname('JAF') + " JAF, "
	cQuery += retsqlname('JAR') + " JAR, "
	cQuery += retsqlname('JBO') + " JBO "
	cQuery += " WHERE SX5.X5_FILIAL = '" + xFilial('SX5') + "'"
	cQuery += " 	AND JAH.JAH_FILIAL = '" + xFilial('JAH') + "'"
	cQuery += " 	AND JAF.JAF_FILIAL = '" + xFilial('JAF') + "'"
	cQuery += " 	AND JAR.JAR_FILIAL = '" + xFilial('JAR') + "'"
	cQuery += " 	AND JBO.JBO_FILIAL = '" + xFilial('JBO') + "'"
	cQuery += " 	AND SX5.X5_CHAVE = JAH.JAH_TURNO "
	cQuery += " 	AND SX5.X5_TABELA = 'F5' "
	cQuery += " 	AND JAF.JAF_COD = JAH.JAH_CURSO "
	cQuery += " 	AND JAR.JAR_CODCUR = JAH.JAH_CODIGO " 
	cQuery += " 	AND JBO.JBO_CODCUR = JAR.JAR_CODCUR "
	cQuery += " 	AND JBO.JBO_PERLET = JAR.JAR_PERLET "
	cQuery += " 	AND JBO.JBO_HABILI = JAR.JAR_HABILI "
	cQuery += " 	AND JAH.JAH_UNIDAD = '" + UNI->CODLOCAL + "'"							//CODLOC	
	cQuery += " 	AND SX5.X5_CHAVE BETWEEN '" + MV_PAR13 + "' AND '" + MV_PAR14 + "'" 	//TURNO
	cQuery += " 	AND JAR.JAR_PERLET BETWEEN '" + MV_PAR03 + "' AND '" + MV_PAR04 + "'"  //PERLET
	cQuery += " 	AND JAR.JAR_ANOLET BETWEEN '" + MV_PAR07 + "' AND '" + MV_PAR08 + "'"  //ANOLET
	cQuery += " 	AND JAR.JAR_PERIOD BETWEEN '" + MV_PAR09 + "' AND '" + MV_PAR10 + "'"  //PERIOD
	cQuery += " 	AND JAF.JAF_AREA BETWEEN '"   + MV_PAR15 + "' AND '" + MV_PAR16 + "'"  //AREA
	cQuery += " 	AND JAF.JAF_REGIME BETWEEN '" + MV_PAR19 + "' AND '" + MV_PAR20 + "'"  //REGIME
	cQuery += " 	AND JAH.JAH_CURSO BETWEEN '"  + MV_PAR01 + "' AND '" + MV_PAR02 + "'"  //CURSO
	cQuery += " 	AND JBO.JBO_TURMA BETWEEN '"  + MV_PAR05 + "' AND '" + MV_PAR06 + "'"  //TURMA
	cQuery += " 	AND SX5.D_E_L_E_T_ = ' ' "
	cQuery += " 	AND JAH.D_E_L_E_T_ = ' ' "
	cQuery += " 	AND JAF.D_E_L_E_T_ = ' ' "
	cQuery += " 	AND JAR.D_E_L_E_T_ = ' ' "
	cQuery += " 	AND JBO.D_E_L_E_T_ = ' ' "
	cQuery += " ORDER BY SX5.X5_CHAVE ASC "
	cQuery := ChangeQuery(cQuery)
	iif(Select('TRN')>0,TRN->(dbCloseArea()),Nil)
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"TRN", .F., .T.)
		
	While TRN->(!Eof())
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณSeleciona todos os cursos vig da instituicao, ordenando por AREA E TURNOณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		cQuery := " SELECT DISTINCT JAH.JAH_CODIGO CODCUR, JAF.JAF_AREA AREA, JAH.JAH_TURNO TURNO, "
		cQuery += " JAH.JAH_CURSO CURSO, JAH.JAH_DESC DESCUR FROM "
		cQuery += retsqlname('JAH') + " JAH, " 
		cQuery += retsqlname('JAF') + " JAF, "
		cQuery += retsqlname('JAR') + " JAR, "
		cQuery += retsqlname('JBO') + " JBO "
		cQuery += " WHERE JAH.JAH_FILIAL = '" + xFilial('JAH') + "'"
		cQuery += " 	AND JAF.JAF_FILIAL = '" + xFilial('JAF') + "'"
		cQuery += " 	AND JAR.JAR_FILIAL = '" + xFilial('JAR') + "'"
		cQuery += " 	AND JBO.JBO_FILIAL = '" + xFilial('JBO') + "'"
		cQuery += " 	AND JAH.JAH_CURSO = JAF.JAF_COD " 
		cQuery += " 	AND JAR.JAR_CODCUR = JAH.JAH_CODIGO " 
		cQuery += " 	AND JBO.JBO_CODCUR = JAR.JAR_CODCUR "
		cQuery += " 	AND JBO.JBO_PERLET = JAR.JAR_PERLET "  
		cQuery += " 	AND JBO.JBO_HABILI = JAR.JAR_HABILI "
		cQuery += " 	AND JAH.JAH_UNIDAD = '" + UNI->CODLOCAL + "'"                          	//CODLOC
		cQuery += " 	AND JAH.JAH_TURNO = '"  + TRN->CODTURNO + "'"						   	//TURNO
		cQuery += " 	AND JAR.JAR_PERLET BETWEEN '" + MV_PAR03 + "' AND '" + MV_PAR04 + "'"  	//PERLET
		cQuery += " 	AND JAR.JAR_ANOLET BETWEEN '" + MV_PAR07 + "' AND '" + MV_PAR08 + "'"  	//ANOLET
		cQuery += " 	AND JAR.JAR_PERIOD BETWEEN '" + MV_PAR09 + "' AND '" + MV_PAR10 + "'"  	//PERIOD
		cQuery += " 	AND JAF.JAF_AREA BETWEEN '"   + MV_PAR15 + "' AND '" + MV_PAR16 + "'"  	//AREA
		cQuery += " 	AND JAF.JAF_REGIME BETWEEN '" + MV_PAR19 + "' AND '" + MV_PAR20 + "'"  	//REGIME
		cQuery += " 	AND JAH.JAH_CURSO BETWEEN '"  + MV_PAR01 + "' AND '" + MV_PAR02 + "'"  	//CURSO
		cQuery += " 	AND JBO.JBO_TURMA BETWEEN '" + MV_PAR05 + "' AND '" + MV_PAR06 + "'"   	//TURMA
		cQuery += " 	AND JAH.D_E_L_E_T_ = ' ' " 
		cQuery += " 	AND JAF.D_E_L_E_T_ = ' ' "
		cQuery += " 	AND JAR.D_E_L_E_T_ = ' ' "
		cQuery += " 	AND JBO.D_E_L_E_T_ = ' ' "
		cQuery += " ORDER BY JAF.JAF_AREA ASC, JAH.JAH_TURNO ASC , JAH.JAH_CURSO ASC, JAH.JAH_CODIGO ASC "
		cQuery := ChangeQuery(cQuery)
		iif(Select('CUR')>0,CUR->(dbCloseArea()),Nil)
		dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"CUR", .F., .T.)
		
		While CUR->(!Eof()) 
		
			cCursoAnt := CUR->CURSO
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณSeleciona todos os Periodos letivos do Curso Viณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			cQuery := " SELECT DISTINCT JAR.JAR_PERLET PERLET, JAR.JAR_HABILI HABILI, JAR.JAR_DATA1 DTINI, JAR.JAR_DATA2 DTFIM, "
			cQuery += " JAR.JAR_DPERLE DSERIE, JAR.JAR_ANOLET ANOLET, JAR.JAR_PERIOD PERIOD FROM " 
			cQuery += retsqlname('JAR') + " JAR, " 
			cQuery += retsqlname('JAF') + " JAF, "
			cQuery += retsqlname('JAH') + " JAH, "
			cQuery += retsqlname('JBO') + " JBO "			
			cQuery += " WHERE JAR.JAR_FILIAL = '" + xFilial('JAR') + "'"
			cQuery += " 	AND JAF.JAF_FILIAL = '" + xFilial('JAF') + "'"
			cQuery += " 	AND JAH.JAH_FILIAL = '" + xFilial('JAH') + "'"     
			cQuery += " 	AND JBO.JBO_FILIAL = '" + xFilial('JBO') + "'"
			cQuery += " 	AND JAH.JAH_CURSO = JAF.JAF_COD " 
			cQuery += " 	AND JAR.JAR_CODCUR = JAH.JAH_CODIGO " 
			cQuery += " 	AND JBO.JBO_CODCUR = JAR.JAR_CODCUR "
			cQuery += " 	AND JBO.JBO_PERLET = JAR.JAR_PERLET "
			cQuery += " 	AND JBO.JBO_HABILI = JAR.JAR_HABILI "
			cQuery += " 	AND JAR.JAR_CODCUR = '" + CUR->CODCUR + "'"								//CODCUR
			cQuery += " 	AND JAR.JAR_PERLET BETWEEN '" + MV_PAR03 + "' AND '" + MV_PAR04 + "'"  	//PERLET
			cQuery += " 	AND JAR.JAR_ANOLET BETWEEN '" + MV_PAR07 + "' AND '" + MV_PAR08 + "'"  	//ANOLET
			cQuery += " 	AND JAR.JAR_PERIOD BETWEEN '" + MV_PAR09 + "' AND '" + MV_PAR10 + "'"  	//PERIOD
			cQuery += " 	AND JAF.JAF_AREA BETWEEN '"   + MV_PAR15 + "' AND '" + MV_PAR16 + "'"  	//AREA
			cQuery += " 	AND JAF.JAF_REGIME BETWEEN '" + MV_PAR19 + "' AND '" + MV_PAR20 + "'"  	//REGIME
			cQuery += " 	AND JBO.JBO_TURMA BETWEEN '" + MV_PAR05 + "' AND '" + MV_PAR06 + "'"   	//TURMA
			cQuery += " 	AND JAR.D_E_L_E_T_ = ' ' "
			cQuery += " 	AND JAH.D_E_L_E_T_ = ' ' "
			cQuery += " 	AND JAF.D_E_L_E_T_ = ' ' "
			cQuery += " 	AND JBO.D_E_L_E_T_ = ' ' " 
			cQuery += " ORDER BY JAR.JAR_PERLET ASC "
			cQuery := ChangeQuery(cQuery)
			iif(Select('PER')>0,PER->(dbCloseArea()),Nil)
			dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"PER", .F., .T.)
			
			While PER->(!Eof())
				//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
				//ณSeleciona todas as habilitacoes do CurVig/PerLetณ
				//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
				cQuery := " SELECT DISTINCT JAR.JAR_PERLET PERLET, JAR.JAR_HABILI HABILI, JAR.JAR_DATA1 DTINI, JAR.JAR_DATA2 DTFIM, "
				cQuery += " JAR.JAR_DPERLE DSERIE FROM " 
				cQuery += retsqlname('JAR') + " JAR, " 
				cQuery += retsqlname('JAF') + " JAF, "
				cQuery += retsqlname('JAH') + " JAH, "
				cQuery += retsqlname('JBO') + " JBO "			
				cQuery += " WHERE JAR.JAR_FILIAL = '" + xFilial('JAR') + "'"
				cQuery += " 	AND JAF.JAF_FILIAL = '" + xFilial('JAF') + "'"
				cQuery += " 	AND JAH.JAH_FILIAL = '" + xFilial('JAH') + "'"
				cQuery += " 	AND JBO.JBO_FILIAL = '" + xFilial('JBO') + "'"     
				cQuery += " 	AND JAH.JAH_CURSO = JAF.JAF_COD " 
				cQuery += " 	AND JAR.JAR_CODCUR = JAH.JAH_CODIGO " 
				cQuery += " 	AND JBO.JBO_CODCUR = JAR.JAR_CODCUR "
				cQuery += " 	AND JBO.JBO_PERLET = JAR.JAR_PERLET "
				cQuery += " 	AND JBO.JBO_HABILI = JAR.JAR_HABILI "
				cQuery += " 	AND JAR.JAR_CODCUR = '" + CUR->CODCUR + "'"								//CODCUR
			    cQuery += " 	AND JAR.JAR_PERLET = '" + PER->PERLET + "'"								//PERLET
				cQuery += " 	AND JAR.JAR_ANOLET BETWEEN '" + MV_PAR07 + "' AND '" + MV_PAR08 + "'"  	//ANOLET
				cQuery += " 	AND JAR.JAR_PERIOD BETWEEN '" + MV_PAR09 + "' AND '" + MV_PAR10 + "'"  	//PERIOD
				cQuery += " 	AND JAF.JAF_AREA BETWEEN '"   + MV_PAR15 + "' AND '" + MV_PAR16 + "'"  	//AREA
				cQuery += " 	AND JAF.JAF_REGIME BETWEEN '" + MV_PAR19 + "' AND '" + MV_PAR20 + "'"  	//REGIME
				cQuery += " 	AND JAR.D_E_L_E_T_ = ' ' "
				cQuery += " 	AND JAH.D_E_L_E_T_ = ' ' "
				cQuery += " 	AND JAF.D_E_L_E_T_ = ' ' "
				cQuery += " 	AND JBO.D_E_L_E_T_ = ' ' "
				cQuery += " ORDER BY JAR.JAR_HABILI ASC "
				cQuery := ChangeQuery(cQuery)
				iif(Select('HAB')>0,HAB->(dbCloseArea()),Nil)
				dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"HAB", .F., .T.)
				if HAB->(!Eof())
					//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
					//ณPossui habilitacoes					  ณ
					//ณSeleciona todas as turma da habilitacaoณ
					//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
					While HAB->(!Eof())
						cQuery := " SELECT JBO.JBO_TURMA TURMA, JBO.JBO_CODPRE CODPRE, JBO.JBO_ANDAR ANDAR, JBO.JBO_CODSAL CODSAL, "
						cQuery += " JBO.JBO_LUGAR VAGAS, JBO.JBO_OCUPAD VAGOCU FROM " 
						cQuery += retsqlname("JBO") + " JBO "
						cQuery += " WHERE JBO.JBO_FILIAL = '" + xFilial('JBO') + "'"
						cQuery += " 	AND JBO.JBO_CODCUR = '" + CUR->CODCUR + "'"
						cQuery += " 	AND JBO.JBO_PERLET = '" + PER->PERLET + "'"
						cQuery += " 	AND JBO.JBO_HABILI = '" + HAB->HABILI + "'"
						cQuery += " 	AND JBO.JBO_TURMA BETWEEN '" + MV_PAR05 + "' AND '" + MV_PAR06 + "'"
						cQuery += " 	AND JBO.D_E_L_E_T_ = ' ' "
						cQuery += " ORDER BY JBO.JBO_TURMA ASC "
						cQuery := ChangeQuery(cQuery)
						iif(Select('TUR')>0,TUR->(dbCloseArea()),Nil)
						dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"TUR", .F., .T.)
						While TUR->(!Eof())
							//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
							//ณImprime o relatorioณ
							//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
							
                            Acr250Prt()
                            lPrim := .F. 
							//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
							//ณImprime o total do Turmaณ
							//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
							If MV_PAR29 == 1					
								Ac250SubTo('6',UNI->CODLOCAL,TRN->CODTURNO,CUR->CODCUR,PER->PERLET,HAB->HABILI,TUR->TURMA)
							EndIf	
						 	TUR->(dbSkip())
						EndDo
						//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
						//ณImprime o total do Habilitacaoณ
						//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู					
						lMesmo := .T.
						If MV_PAR29 == 1
							Ac250SubTo('5',UNI->CODLOCAL,TRN->CODTURNO,CUR->CODCUR,PER->PERLET,HAB->HABILI,'')	
						EndIf	
						HAB->(dbSkip())				               
					EndDo
				else
					//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
					//ณNao Possui habilitacoes				  ณ
					//ณSeleciona todas as turma do perlet     ณ
					//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
						cQuery := " SELECT JBO.JBO_TURMA TURMA, JBO.JBO_CODPRE CODPRE, JBO.JBO_ANDAR ANDAR, JBO.JBO_CODSAL CODSAL, "
						cQuery += " JBO.JBO_LUGAR VAGAS, JBO.JBO_OCUPAD VAGOCU FROM " 
						cQuery += retsqlname("JBO") + " JBO "
						cQuery += " WHERE JBO.JBO_FILIAL = '" + xFilial('JBO') + "'"
						cQuery += " 	AND JBO.JBO_CODCUR = '" + CUR->CODCUR + "'"
						cQuery += " 	AND JBO.JBO_PERLET = '" + PER->PERLET + "'"
						cQuery += " 	AND JBO.JBO_HABILI = ' '"
						cQuery += " 	AND JBO.JBO_TURMA BETWEEN '" + MV_PAR05 + "' AND '" + MV_PAR06 + "'"
						cQuery += " 	AND JBO.D_E_L_E_T_ = ' ' "
						cQuery += " ORDER BY JBO.JBO_TURMA ASC "
						cQuery := ChangeQuery(cQuery)
						iif(Select('TUR')>0,TUR->(dbCloseArea()),Nil)
						dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"TUR", .F., .T.)
						While TUR->(!Eof())				 	
							//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
							//ณImprime o relatorioณ
							//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
                            Acr250Prt() 
                            lPrim := .F.
        					//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
							//ณImprime o total do Turmaณ
							//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู 
							If MV_PAR29 == 1					
								Ac250SubTo('6',UNI->CODLOCAL,TRN->CODTURNO,CUR->CODCUR,PER->PERLET,'',TUR->TURMA)
							EndIf	
						 	TUR->(dbSkip())
						EndDo
						If MV_PAR29 == 1
							lMesmo := .T.
						EndIf	
				Endif						
	   			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
				//ณImprime o total do Periodoณ
				//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู			
				If MV_PAR29 == 1
					Ac250SubTo('4',UNI->CODLOCAL,TRN->CODTURNO,CUR->CODCUR,PER->PERLET,'','')								
				Endif	
				PER->(dbSkip())
			EndDo       
						
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณImprime o total do Cursoณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู 
			If MV_PAR29 == 1			
				Ac250SubTo('3',UNI->CODLOCAL,TRN->CODTURNO,CUR->CODCUR,'','','')	
			EndIf	
			CUR->(dbSkip())
			If MV_PAR29 == 2 
				if CUR->CURSO <> cCursoAnt
					lPrim := .T.
				Else	
					lMesmo := .T.
				EndIf	
			EndIf	
		EndDo

		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณImprime o total do Turnoณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู 
		If MV_PAR29 == 1
			Ac250SubTo('2',UNI->CODLOCAL,TRN->CODTURNO,'','','','')	
		EndIf	
		TRN->(dbSkip())
	EndDo		
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณImprime o total de alunos da unidadeณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	If MV_PAR29 == 1
		Ac250SubTo('1',UNI->CODLOCAL,'','','','','')
	EndIf	
	UNI->(dbSkip())
EndDo

if !lImprimiu
	@ nLin++ , 10 PSAY "NรO Hม DADOS A SEREM IMPRESSOS. VERIFIQUE OS PARAMETROS E TENTE NOVAMENTE"
endif

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAcr250Prt บAutor  ณCesar A. Bianchi    บ Data ณ  22/06/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRealiza a impressao das linhas de aluno do relatorio        บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestao Educacional                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function Acr250Prt()
Local cQuery := ""
Local lChamad:= JBE->(FieldPos('JBE_CHAMAD')) > 0
Local lSeq	 := JBE->(FieldPos('JBE_SEQ')) > 0
Local lSubTur:= JBE->(FieldPos('JBE_SUBTUR')) > 0
lImprimiu := .T.

if lAnalitico
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณImprime o cabecaoณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	CabecTur(.F.)
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณSeleciona os alunos do curso/perido/habili/turmaณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	cQuery := " SELECT JBE.JBE_NUMRA NUMRA, JA2.JA2_NOME NOME, JA2.JA2_DTNASC DTNASC, "
	cQuery += " JA2.JA2_SEXO SEXO, JA2.JA2_EMAIL EMAIL, JA2.JA2_FRESID FONE, JBE.JBE_ATIVO ATIVO, JBE.JBE_SITUAC SITUA "
	cQuery += iif(lChamad," , JBE.JBE_CHAMAD NROCHA ","")
	cQuery += " FROM " + retsqlname('JBE') + " JBE, " + retsqlname("JA2") + " JA2 "  
	cQuery += " WHERE JBE.JBE_FILIAL = '" + xFilial('JBE') + "'"
	cQuery += " 	AND JA2.JA2_FILIAL = '" + xFilial('JA2') + "'"
	cQuery += " 	AND JA2.JA2_NUMRA = JBE.JBE_NUMRA "
	cQuery += " 	AND JBE.JBE_CODCUR = '" + CUR->CODCUR + "'"
	cQuery += " 	AND JBE.JBE_PERLET = '" + PER->PERLET + "'"
	cQuery += " 	AND JBE.JBE_TURMA = '" + TUR->TURMA + "'"
	cQuery += " 	AND JBE.JBE_HABILI = '" + iif(!empty(PER->HABILI),HAB->HABILI,"") + "' "
	If lSeq
		cQuery += " 	AND JBE.JBE_SEQ = (SELECT MAX(JBE2.JBE_SEQ) SEQ FROM " + retsqlname('JBE') + " JBE2 "
		cQuery += " 	WHERE JBE2.JBE_FILIAL = '" + xFilial('JBE') + "'"
		cQuery += " 	AND JBE2.JBE_CODCUR = JBE.JBE_CODCUR "
		cQuery += " 	AND JBE2.JBE_PERLET = JBE.JBE_PERLET "
		cQuery += " 	AND JBE2.JBE_HABILI = JBE.JBE_HABILI "
		cQuery += " 	AND JBE2.JBE_TURMA  = JBE.JBE_TURMA "
		cQuery += " 	AND JBE2.JBE_NUMRA  = JBE.JBE_NUMRA "
		cQuery += " 	AND JBE2.D_E_L_E_T_ = ' ' ) "
	endif
	If MV_PAR22 != 3
		cQuery += " 	AND JA2.JA2_STATUS = '" + str(mv_par22,1) + "'"
	EndIf
	cQuery += " 	AND JBE.JBE_ATIVO  BETWEEN '" + MV_PAR17 + "' AND '" + MV_PAR18 + "'"
	cQuery += " 	AND JBE.JBE_TIPO   BETWEEN '" + MV_PAR23+ "' AND '" + MV_PAR24 + "'"
	if MV_PAR25 <> 3
		cQuery += " AND JBE.JBE_KITMAT "+ iif(mv_par25 == 1,"= '1'","<> '1'")
	endif
	if lSubTur
		cQuery += " AND JBE.JBE_SUBTUR BETWEEN '" + MV_PAR26 + "' AND '" + MV_PAR27 + "'"
	endif
	If MV_PAR28 == 2
		cQuery += " AND JBE.JBE_SITUAC = '2' "
	EndIf 
	cQuery += " 	AND JBE.D_E_L_E_T_ = ' ' "
	cQuery += " 	AND JA2.D_E_L_E_T_ = ' ' "
	if lChamad
		cQuery += " ORDER BY JBE.JBE_CHAMAD ASC, JA2.JA2_NOME ASC  "
	else
		cQuery += " ORDER BY JA2.JA2_NOME ASC "
	endif
	cQuery := ChangeQuery(cQuery)
	iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"TCQ", .F., .T.)
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณImrpime os alunos selecionadosณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	While TCQ->(!Eof())
	    nLin++
	    if nLin > 62
			CabecTur(.T.)
	    endif 
	    
		@ nLin ,000 psay iif(lChamad,alltrim(TCQ->NROCHA),Space(3))
		@ nLin ,005 psay TCQ->NUMRA
		@ nLin ,022 psay Left( TCQ->NOME, 37 )
		@ nLin ,061 psay TrataData(stod(TCQ->DTNASC)) 
		@ nLin ,074 psay iif(TCQ->SEXO == "1", "M", "F")	
		@ nLin ,078 psay Acr250Leg(TCQ->ATIVO)
		@ nLin ,091 psay lower( left( TCQ->EMAIL, 40 ) )
		@ nLin ,141 psay Transform( TCQ->FONE, "@R (99)9999-9999" ) 
		TCQ->(dbSkip())
		IncRegua('Imprimindo Relatorio...')
	EndDo
	iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)
	nLin++
	@ nLin,000 psay __PrtThinLine() 
else

	If lPrim .or.  mv_par29 == 1
		CabecTur(.F.)	
	else
	    if nLin > 62
			CabecTur(.T.)
	    endif		 
	Endif	

   if lMesmo .and. mv_par29 == 1
   		
		@ nLin,000 psay __PrtThinLine()
		lMesmo := .F.
	endif
   
	
	@ ++nLin,000 psay Left(alltrim(CUR->CODCUR) + ' - ' + alltrim(CUR->DESCUR),60)
	@ nLin  ,059 psay Left(PER->DSERIE,09)
	@ nLin  ,068 psay Left(Tabela("F5",TRN->CODTURNO,.F.),15)

	If !Empty(PER->HABILI)
		@ nLin ,085 psay Left(HAB->HABILI + " - " + Posicione("JDK",1,xFilial("JDK") + HAB->HABILI,"JDK_DESC"),60)
	EndIf

	@ nLin ,156 psay TrataData(stod(PER->DTINI))
	@ nLin ,166 psay TrataData(stod(PER->DTFIM))
	@ nLin ,177 psay Alltrim(TUR->TURMA)
	@ nLin ,183 psay Alltrim(TUR->CODSAL)
	@ nLin ,189 psay Transform(TUR->VAGAS,"999" )
	@ nLin ,197 psay Transform(TUR->VAGOCU,"999" )
endif

Return
      
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFuno	 ณ CabecTur ณ Autor ณ Cesar A. Bianchi      ณ Data ณ 09/06/09 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescrio ณ Imprime o cabecalho da Turma.                              ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณUso 	     ณ ACAR250.                       				              ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function CabecTur(lCont)
Local lACALogo   := ExistBlock("ACALogo") // Verifica a existencia do Ponto de Entrada para o Logo.
Local cUnidAula	 := "" 					  // Se o curso for ministrado em outra unidade, cria um texto para identificacao   
Local cDArea	 := ""
default lCont := .F.

nLin := 5
If lACALogo
	Cabec(cTitulo,'','',nomeprog,cTamanho,IIF(aReturn[4]==1,15,18),,,U_ACALogo(UNI->CODLOCAL))
Else
   	Cabec(cTitulo,'','',nomeprog,cTamanho,IIF(aReturn[4]==1,15,18))
Endif

if lCont .and. lAnalitico
	
	@ ++nLin,102 psay PadL( STR0048, 30 )
	@ ++nLin,000 psay __PrtThinLine()
	@ ++nLin,000 psay STR0018
	@ ++nLin,000 psay __PrtThinLine()
	
elseif lCont
	
	@ ++nLin,102 psay PadL( STR0048, 30 )
	@ ++nLin,000 psay __PrtThinLine()
	@ ++nLin,000 psay STR0049
	@ ++nLin,000 psay __PrtThinLine()
	
elseif lAnalitico
	
	@ nLin++,000 psay __PrtThinLine()
	@ ++nLin,000 psay STR0041 + Alltrim(UNI->CODLOCAL) + ' - ' + Alltrim(Posicione( "JA3", 1, xFilial("JA3") + UNI->CODLOCAL, "JA3_DESLOC" ))

	cDArea	:= Posicione("JAG",1,xFilial("JAG")+ CUR->AREA, "JAG_DESC")	
	@ ++nLin,000 psay STR0043 + '(' + Alltrim( cDArea ) + ') ' + Alltrim( CUR->CURSO ) + '/' + Alltrim( CUR->CODCUR ) + ' - ' + Alltrim( CUR->DESCUR ) + cUnidAula
	@ ++nLin,000 psay STR0045 + Left( Alltrim( CUR->TURNO ) + ' - ' + Tabela( "F5",TRN->CODTURNO,.F. ), 40 )
	@ nLin  ,040 psay STR0026 + PER->PERIOD + '/' + PER->ANOLET
	@ nLin  ,080 psay STR0016 + Alltrim( TUR->CODPRE )
	@ nLin  ,110 psay STR0052 + TrataData(stod(HAB->DTINI))
	@ ++nLin,000 psay STR0044 + Left( HAB->DSERIE, 25 )
	@ nLin  ,040 psay STR0046 + Alltrim( TUR->TURMA )
	@ nLin  ,080 psay STR0017 + Alltrim( TUR->ANDAR ) + '/' + Alltrim( TUR->CODSAL )
	@ nLin  ,110 psay STR0053 + TrataData(stod(HAB->DTFIM))
	
	/*If lSubTurma .And. !Empty(TCQ->SUBTURMA)
		@ ++nLin, 000 PSay STR0057 + TCQ->SUBTURMA //"Sub-Turma: "
	EndIf*/

	If !Empty(PER->HABILI)
		@ ++nLin,000 psay STR0055 + HAB->HABILI + " - " + Posicione("JDK",1,xFilial("JDK") + HAB->HABILI,"JDK_DESC")
	EndIf

	@ ++nLin,000 psay __PrtThinLine()
	@ ++nLin,000 psay STR0018
	@ ++nLin,000 psay __PrtThinLine()
	
else	
	@ nLin++,000 psay __PrtThinLine()
	@ ++nLin,000 psay STR0041 + Alltrim(UNI->CODLOCAL) + ' - ' + Alltrim( UNI->DESLOC )
	@ ++nLin,000 psay STR0043 + '(' + Alltrim( cDArea ) + ') ' + Alltrim( CUR->CURSO ) + ' - ' + Alltrim( CUR->DESCUR )
	@ ++nLin,000 psay __PrtThinLine()
	@ ++nLin,000 psay STR0049
	@ ++nLin,000 psay __PrtThinLine()	
endif

Return
       
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAC250SubToบAutor  ณCesar A. Bianchi    บ Data ณ  09/06/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณImprime o subtotal do grupo (Turma, Curso, Unidade) conformeบฑฑ
ฑฑบ          ณparametros.                                                 บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณUso 	     ณMP811 - Gestao Educacional.     				              ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function Ac250SubTo(cTipo,cUnid,cTurno,cCurso,cPerlet,cHabili,cTurma)
Local cMens	  := ""
Local aSubTot := Ac250CalcT(cTipo,cUnid,cTurno,cCurso,cPerlet,cHabili,cTurma)
Default cTipo := "0"

if nLin > 62
	CabecTur(.F.)
	nLin := 08
endif

dbSelectArea('SX5')

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณMonta a legenda de acordo com o parametroณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
Do Case
	Case cTipo == '6'	//SUBTOTAL DA TURMA/HABILITACAO/PERLET 
   		cMens :=  "SUBTOTAL DE ALUNOS DA TURMA (" + alltrim(cTurma) + "): "
	
	Case cTipo == '5' 	//SUBTOTAL DA HABILITACAO/PERLET
   		cMens := "SUBTOTAL DE ALUNOS DA HABILITACAO (" + alltrim(iif(!Empty(cHabili),Posicione('JDK',1,xFilial('JDK')+cHabili,'JDK_DESC'),'<sem habilitacao>'))+ "): "
	
	Case cTipo == '4'	//SUBTOTAL DO PERIODO LETIVO/CURSO
   		cMens := "SUBTOTAL DE ALUNOS DO PERIODO LETIVO (" + alltrim(cPerlet)+ "): "
	
	Case cTipo == '3'	//SUBTOTAL DO CURSO VIGENTE
   		cMens := "SUBTOTAL DE ALUNOS DO CURSO (" + alltrim(Posicione('JAH',1,xFilial('JAH')+cCurso,"JAH_DESC"))+ "): "
	
	Case cTipo == '2'	//SUBTOTAL DO TURNO
   		cMens := "SUBTOTAL DE ALUNOS DO TURNO (" + alltrim(Tabela('F5',cTurno,.F.))+ "): "
	
	Case cTipo == '1'	//SUBTOTAL DA UNIDADE
   		cMens := "SUBTOTAL DE ALUNOS DA UNIDADE (" + alltrim(Posicione('JA3',1,xFilial('JA3')+cUnid,"JA3_DESLOC"))+ "): "
EndCase

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณImprime a mensagem de subtotalณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
@ ++nLin,000   PSAY __PrtThinLine()
@ ++nLin,nColT PSAY cMens
++nLin
@ ++nLin,nColT+3 PSAY "ALUNOS MATRICULADOS.....: " + Transform(aSubTot[1],"99,999")
@ ++nLin,nColT+3 PSAY "ALUNOS PRE-MATRICULADOS.: " + Transform(aSubTot[2],"99,999")
@ ++nLin,nColT+3 PSAY "ALUNOS CANCELADOS.......: " + Transform(aSubTot[3],"99,999")
@ ++nLin,nColT+3 PSAY "ALUNOS TRANSFERIDOS.....: " + Transform(aSubTot[4],"99,999")
@ ++nLin,nColT+3 PSAY "ALUNOS OUTRAS SITUACOES.: " + Transform(aSubTot[5],"99,999")
	
Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAC250CalcTบAutor  ณCesar A. Bianchi    บ Data ณ  09/06/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณCalcula o subtotal de alunos de acordo com o grupo (Turma,  บฑฑ
ฑฑบ          ณperiodo letivo, habilitacao, curso vigente, etc)            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ MP811 - Gestao Educacional          				          ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function Ac250CalcT(cTipo,cUnid,cTurno,cCurso,cPerlet,cHabili,cTurma)
Local aRet    := Array(5)    //{nMatri,nPreMat,nCancel,nTransf,nOutras}
Local nTipo	  := Val(cTipo)
Local lSeq 	  := JBE->(FieldPos('JBE_SEQ')) > 0
Local nI	  := 0
Local lSubTur := JBE->(FieldPos('JBE_SUBTUR')) > 0

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณContabiliza os totais de acordo com a posicao:ณ
//ณ nI = 1 :: MATRICULADOS						 ณ
//ณ nI = 2 :: PRE-MATRICULADOS				 	 ณ
//ณ nI = 3 :: CANCELADOS					  	 ณ
//ณ nI = 4 :: TRANSFERIDOS					  	 ณ
//ณ nI = 5 :: OUTRAS SITUAC 					 ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
For nI := 1 to 5
	cQuery := " SELECT COUNT(*) TOTAL FROM " 
	cQuery += retsqlname('JBE') + " JBE, " + retsqlname('JAH') + " JAH, " + retsqlname('JAF') + " JAF, " + retsqlname('JA2') + " JA2 "
	cQuery += " WHERE JBE.JBE_FILIAL = '" + xFilial('JBE') + "'"
	cQuery += " 	AND JAH.JAH_FILIAL = '" + xFilial('JAH') + "'"
	cQuery += " 	AND JAF.JAF_FILIAL = '" + xFilial('JAF') + "'"
	cQuery += " 	AND JA2.JA2_FILIAL = '" + xFilial('JAF') + "'"
	cQuery += " 	AND JAH.JAH_CODIGO = JBE.JBE_CODCUR "
	cQuery += " 	AND JAH.JAH_UNIDAD = '" + cUnid + "'"
	cQuery += " 	AND JAF.JAF_COD = JAH.JAH_CURSO " 
	cQuery += "     AND JAF.JAF_VERSAO = JAH.JAH_VERSAO "  
	cQuery += " 	AND JA2.JA2_NUMRA = JBE.JBE_NUMRA "
	if nTipo > 1
		cQuery += " AND JAH.JAH_TURNO = '" + cTurno + "'"
	Endif
	If nTipo > 2
		cQuery += " AND JAH.JAH_CODIGO = '" + cCurso + "'"
	Endif
	If nTipo > 3
		cQuery += " AND JBE.JBE_PERLET = '" + cPerlet + "'"
	Endif
	If nTipo > 4
		cQuery += " AND JBE.JBE_HABILI = '" + cHabili + "'"
	Endif
	If nTipo > 5
		cQuery += " AND JBE.JBE_TURMA = '" + cTurma + "'"
	Endif
	if lSeq
		cQuery += " AND JBE.JBE_SEQ = (SELECT MAX(JBE2.JBE_SEQ) FROM " + retsqlname("JBE") + " JBE2 "
		cQuery += " 					WHERE JBE2.JBE_FILIAL = '" + xFilial('JBE') + "'"
		cQuery += " 						AND JBE2.JBE_NUMRA = JBE.JBE_NUMRA "
		cQuery += " 						AND JBE2.JBE_CODCUR = JBE.JBE_CODCUR "
		cQuery += " 						AND JBE2.JBE_PERLET = JBE.JBE_PERLET "
		cQuery += " 						AND JBE2.JBE_HABILI = JBE.JBE_HABILI "
		cQuery += " 						AND JBE2.JBE_TURMA = JBE.JBE_TURMA "
		cQuery += " 						AND JBE2.D_E_L_E_T_ = ' ' ) "
	Endif
	//PARAMETROS MV_PARXX
	cQuery += " 	AND JAF.JAF_COD BETWEEN '" 		+ MV_PAR01 + "' AND '" + MV_PAR02 + "'"
	cQuery += " 	AND JBE.JBE_PERLET BETWEEN '" 	+ MV_PAR03 + "' AND '" + MV_PAR04 + "'"	
	cQuery += " 	AND JBE.JBE_TURMA BETWEEN '" 	+ MV_PAR05 + "' AND '" + MV_PAR06 + "'"
	cQuery += " 	AND JBE.JBE_ANOLET BETWEEN '" 	+ MV_PAR07 + "' AND '" + MV_PAR08 + "'"
	cQuery += " 	AND JBE.JBE_PERIOD BETWEEN '" 	+ MV_PAR09 + "' AND '" + MV_PAR10 + "'"
	cQuery += " 	AND JAH.JAH_UNIDAD BETWEEN '" 	+ MV_PAR11 + "' AND '" + MV_PAR12 + "'"
	cQuery += " 	AND JAH.JAH_TURNO BETWEEN '"	+ MV_PAR13 + "' AND '" + MV_PAR14 + "'"
	cQuery += " 	AND JAF.JAF_AREA BETWEEN '" 	+ MV_PAR15 + "' AND '" + MV_PAR16 + "'"
	cQuery += " 	AND JAF.JAF_REGIME BETWEEN '" 	+ MV_PAR19 + "' AND '" + MV_PAR20 + "'"
	If MV_PAR22 != 3
		cQuery += " 	AND JA2.JA2_STATUS = '" + str(mv_par22,1) + "'"
	EndIf
	cQuery += " 	AND JBE.JBE_ATIVO  BETWEEN '" 	+ MV_PAR17 + "' AND '" + MV_PAR18 + "'"
	cQuery += " 	AND JBE.JBE_TIPO   BETWEEN '" 	+ MV_PAR23 + "' AND '" + MV_PAR24 + "'"
	if MV_PAR25 <> 3
		cQuery += " AND JBE.JBE_KITMAT "+ iif(MV_PAR25 == 1,"= '1'","<> '1'")
	endif
	if lSubTur
		cQuery += " AND JBE.JBE_SUBTUR BETWEEN '" 	+ MV_PAR26 + "' AND '" + MV_PAR27 + "'"
	endif
	If MV_PAR28 == 2
		cQuery += " AND JBE.JBE_SITUAC = '2' "
	EndIf 
	//FILTRO A CONTABILIZAR
	if nI == 1 //MATRICULADOS
		cQuery += " AND JBE.JBE_SITUAC = '2' "
		cQuery += " AND JBE.JBE_ATIVO IN ('1','2') "
	endif
	if nI == 2 // PRE-MATRICULADOS
		cQuery += " AND JBE.JBE_SITUAC = '1' "
		cQuery += " AND JBE.JBE_ATIVO = '2' "
	endif
	if nI == 3 //CANCELADOS
	    cQuery += " AND JBE.JBE_ATIVO = '6' "
	endif	
	if nI == 4 // TRANSFERIDOS
		cQuery += " AND JBE.JBE_ATIVO IN ('3','B') "
	endif		
	if nI == 5 //OUTRAS SITUACOES
		cQuery += " AND JBE.JBE_ATIVO IN ('4','5','6','7','8','9','A') "
	endif
	cQuery += " AND JA2.D_E_L_E_T_ = ' ' "
	cQuery += " AND JBE.D_E_L_E_T_ = ' ' "
	cQuery += " AND JAH.D_E_L_E_T_ = ' ' "
	cQuery += " AND JAF.D_E_L_E_T_ = ' ' "
	iif(Select('SQL')>0,SQL->(dbCloseArea()),Nil)
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"SQL", .F., .T.)
    aRet[nI] := SQL->TOTAL
Next nI 
iif(Select('SQL')>0,SQL->(dbCloseArea()),Nil)

Return aRet
   
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFuno	 ณ TrataDataณ Autor ณ Rafael Rodrigues      ณ Data ณ 13/11/02 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescrio ณ Retorna a data com 2 casas para o ano...                   ณฑฑ
ฑฑณ          ณ Fiz isso pois nem CTOD nem TRANSFORM estavam funcionando.  ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณUso 	     ณ ACAR250.                       				              ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function TrataData( dData )
Return StrZero( Day( dData ), 2 ,0 ) + '/' + StrZero( Month( dData), 2, 0 ) + '/' + Subs( StrZero( Year( dData ), 4, 0 ), 3, 2 )

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAcr250Leg บAutor  ณCesar A. Bianchi    บ Data ณ  23/06/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRetorna a descricao da JBE_ATIVO                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบ Uso      ณ SIGAGE - Gestao Educacional                                บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function Acr250Leg(cAtivo)
Local cDesc := ""
Default cAtivo := ""

Do Case
	Case cAtivo == '1'
		If TCQ->SITUA == '1'
			cDesc := "PRE-MATRICULADO"	//LEGENDA CORRETA EH "NAO" POREM FOI SUBSTITUIDO PARA EFEITO NO RELATORIO
		else
			cDesc := "MATRICULADO"   	//LEGENDA CORRETA EH "SIM" POREM FOI SUBSTITUIDO PARA EFEITO NO RELATORIO
		endif
	Case cAtivo == '2'
		If TCQ->SITUA == '1'
			cDesc := "PRE-MATRICULADO"	//LEGENDA CORRETA EH "NAO" POREM FOI SUBSTITUIDO PARA EFEITO NO RELATORIO
		else
			cDesc := "MATRICULADO"   	//LEGENDA CORRETA EH "SIM" POREM FOI SUBSTITUIDO PARA EFEITO NO RELATORIO
		endif
	Case cAtivo == '3'
		cDesc := "TRANSF. INT"
	Case cAtivo == '4'
		cDesc := "TRANCADO"
	Case cAtivo == '5'
		cDesc := "FORMADO"
	Case cAtivo == '6'
		cDesc := "CANCELADO"
	Case cAtivo == '7'
		cDesc := "DESISTENCIA"
	Case cAtivo == '8'
		cDesc := "OBITO"
	Case cAtivo == '9'
		cDesc := "DEBITOS FINANCEIROS"
	Case cAtivo == 'A'
		cDesc := "JUBILADO"
	Case cAtivo == 'B'
		cDesc := "TRANSF. EXTERNO"
EndCase

Return left(cDesc,11)
                                                                                                                                      
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAjustaSX  บAutor  ณMichelle Grecco     บ Data ณ  01/09/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Faz ajuste no dicinario de dados.                          บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestao Educacional                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function AjustaSX()
Local nTam := 0    

SX1->( dbSetOrder( 1 ) ) 
nTam:=Len(SX1->X1_GRUPO)
If lSubturma            

	If SX1->( !dbSeek( Padr("ACR250",nTam)+"26" ) )    
		RecLock( "SX1", .T. )
		SX1->X1_GRUPO   	:= "ACR250"
		SX1->X1_ORDEM   	:= "26"
		SX1->X1_PERGUNT 	:= "SubTurma De ?"
		SX1->X1_VARIAVL     := "mv_ch26" 
		SX1->X1_TIPO        := "C"
		SX1->X1_TAMANHO  	:= TamSX3("JBE_SUBTUR")[1]
		SX1->X1_GSC	        := "G"
		SX1->X1_VAR01		:= "mv_par26"
		SX1->X1_CNT01       := "      "
		SX1->( msUnlock() )
	EndIf                         

	If SX1->( !dbSeek( Padr("ACR250",nTam)+"27" )  )    
		RecLock( "SX1", .T. )
		SX1->X1_GRUPO   	:= "ACR250"
		SX1->X1_ORDEM   	:= "27"
		SX1->X1_PERGUNT 	:= "SubTurma Ate ?"
		SX1->X1_VARIAVL     := "mv_ch27" 
		SX1->X1_TIPO        := "C"
		SX1->X1_TAMANHO  	:= TamSX3("JBE_SUBTUR")[1]
		SX1->X1_GSC	        := "G"
		SX1->X1_VAR01		:= "mv_par27"
		SX1->X1_CNT01       := "      "
		SX1->( msUnlock() )
	EndIf                    
                                                     
	
	If SX1->(!dbSeek(Padr("ACR250",nTam)+"28"))
		RecLock("SX1",.T.)
		SX1->X1_GRUPO   	:= "ACR250"
		SX1->X1_ORDEM   	:= "28"
		SX1->X1_PERGUNT 	:= "Considera Pre Matriculado?"
		SX1->X1_VARIAVL 	:= "mv_ch28"
		SX1->X1_TIPO	 	:= "N"
		SX1->X1_TAMANHO 	:= 1
		SX1->X1_PRESEL 		:= 2
		SX1->X1_GSC 		:= "C"
		SX1->X1_VAR01   	:= "mv_par28"
		SX1->X1_DEF01     	:= "Sim"
		SX1->X1_DEF02     	:= "Nao"
		MsUnlock()
	Endif 
	
	If SX1->(!dbSeek(Padr("ACR250",nTam)+"29"))
		RecLock("SX1",.T.)
		SX1->X1_GRUPO   	:= "ACR250"
		SX1->X1_ORDEM   	:= "29"
		SX1->X1_PERGUNT 	:= "Imprime Subtotal?"
		SX1->X1_VARIAVL 	:= "mv_ch29"
		SX1->X1_TIPO	 	:= "N"
		SX1->X1_TAMANHO 	:= 1
		SX1->X1_PRESEL 		:= 2
		SX1->X1_GSC 		:= "C"
		SX1->X1_VAR01   	:= "mv_par29"
		SX1->X1_DEF01     	:= "Sim"
		SX1->X1_DEF02     	:= "Nao"
		MsUnlock()
	Endif                 
	          
	
Else
	If SX1->(!dbSeek(Padr("ACR250",nTam)+"26"))
		RecLock("SX1",.T.)
		SX1->X1_GRUPO   	:= "ACR250"
		SX1->X1_ORDEM   	:= "26"
		SX1->X1_PERGUNT 	:= "Considera Pre Matriculado?"
		SX1->X1_VARIAVL 	:= "mv_ch26"
		SX1->X1_TIPO	 	:= "N"
		SX1->X1_TAMANHO 	:= 1
		SX1->X1_PRESEL 		:= 2
		SX1->X1_GSC 		:= "C"
		SX1->X1_VAR01   	:= "mv_par26"
		SX1->X1_DEF01     	:= "Sim"
		SX1->X1_DEF02     	:= "Nao"
		MsUnlock()
	Endif 

Endif  

Return