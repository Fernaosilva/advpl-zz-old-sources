#INCLUDE "ACAR671.CH" 
#INCLUDE "PROTHEUS.CH"

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณPrograma  ณ ACAR671	ณ Autor ณ Denis D. Almeida      ณ Data ณ 31/01/06 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri…o ณ Relaatorio de Anแlise de Grade Curricular        	      ณฑฑ
ฑฑณ          ณ                                                            ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณSintaxe   ณ ACAR671                      							  ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณUso		 ณ Gestao Educacional                        				  ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function ACAR671()  
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณVariแveis Locaisณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
Local cString	:= "JCS"
Local titulo 	:= STR0003 //"Cadastro de Anแlise Curricular - Alunos X Externos"
Local cTamanho	:= "G"
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณVariแveis Private ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
Private cArqTmp 	:= ""
Private nLastKey	:= 0
Private wnrel	 	:= "ACAR671"
Private aReturn 	:= { STR0004, 1,STR0005, 2, 2, 1, "",1 } //"Zebrado"###"Administra็ใo"
Private cPerg   	:= "ACR671"
Private nomeprog	:= "ACAR671"
Private m_pag		:= 1 
Private cCabec1     := ""
Private cCabec2     := ""
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Verifica as perguntas selecionadas                           ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ mv_par01	 // Aluno De                                     ณ
//ณ mv_par02	 // Aluno Ate                        			 ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
Pergunte(cPerg,.F.)

wnrel := SetPrint(cString,wnrel,cPerg,@titulo,STR0006,"",,.F.,,.T.,cTamanho) //"Analise de Grade Curricular"

If nLastKey == 27
	dbClearFilter()
	Return
EndIf

SetDefault(aReturn,cString)

If nLastKey == 27
	dbClearFilter()
	Return
EndIf
// Chamada da rotina de armazenamento de dados...
Processa({||ACATrb671() })
// Chamada da rotina de impressao do relatขrio...
RptStatus({|lEnd|ProcRe671(@lEnd,titulo,wnrel,ctamanho)})

Return     


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณACATrb671 บAutor  ณDenis D. Almeida    บ Data ณ  31/01/06   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณCarrega valores trazidos do Database conforme selecao       บฑฑ
ฑฑบ          ณefetuada pelo usuario                                       บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณGestao Educacional                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function ACATrb671()

Local cQuery := ""

cQuery := " select "
cQuery += "	    jcs.jcs_curpad, "
cQuery += "		jcs.jcs_versao, "
cQuery += "		jcs.jcs_curso, "
cQuery += "		jcs.jcs_serie, "
cQuery += "		jcs.jcs_habili, "
cQuery += "		jcs.jcs_turma, "
cQuery += "		jcs.jcs_codigo, "
cQuery += "		jcs.jcs_numra "
cQuery += "	   from  "
cQuery += "		"+RetSqlName("JCS")+" JCS "
cQuery += "	  where jcs.jcs_filial='"+xFilial("JCS")+"' "
cQuery += "	    and jcs.d_e_l_e_t_<>'*' "
cQuery += "	    and jcs.jcs_numra between '"+mv_par01+"' and '"+mv_par02+"' "
cQuery += "	 group by "
cQuery += "		jcs.jcs_curpad, "
cQuery += "		jcs.jcs_versao, "
cQuery += "		jcs.jcs_curso, "
cQuery += "		jcs.jcs_serie, "
cQuery += "		jcs.jcs_habili, "
cQuery += "		jcs.jcs_turma, "
cQuery += "		jcs.jcs_codigo, "
cQuery += "		jcs.jcs_numra "
cQuery += "	order by "
cQuery += "		jcs.jcs_codigo, "
cQuery += "		jcs.jcs_curpad, "
cQuery += "		jcs.jcs_curso, "
cQuery += "		jcs.jcs_serie "

if Select("TRB") > 0
	TRB->( dbCloseArea() )
endif

cQuery := ChangeQuery(cQuery)
dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"TRB", .F., .T.)

Return Nil



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณProcRe671 บAutor  ณDenis D. Almeida    บ Data ณ  31/01/06   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณGera Relatorio com informacoes carregadas durante           บฑฑ
ฑฑบ          ณsolicitacao efetuada pelo usuario                           บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณGestao Educacional                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function ProcRe671(lEnd,titulo,wnrel,ctamanho)
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณDeclara็ใo de Variแveis Locaisณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
Local li 		:= 80
Local nCntInsc	:= 0
Local cCodCur	:= ""
Local cUniOrig	:= ""
Local cTurOrig  := ""
Local aListOrig := {}
Local cVariabl	:= ""
Local nCount	:= 0
Local aCols     := {}
Local aCurOri   := {}
Local nCont     := 0
Local i         := 0
Local cAluno1   := ""
Local cString   := ""
Local cTypAl    := ""
Local cCurPdr   := ""
Local cVersao   := ""
Local cPerOrig  := ""
Local cHabOr    := ""
Local cTurmD    := ""
Local cAlias    := "JAY"
Local cKeyJAY   := ""
Local cSitDis   := ""
Local lTemGrade := .F.
Local cRA       := ""
Local nNota		:= 0
Local cConcei 	:= ""
Local cCodIns 	:= ""
Local cAnoIns 	:= ""
Local cDesMCo 	:= ""
Local cTpCurso  := ""
Local cJustif   := ""
Local lAchouJCO := .F.
Local cString4  := ""
Local cCursoAtiv:= ""
Local nCont1    := 0

DbSelectArea("TRB")
TRB->(DbGoTop())
SetRegua(RecCount())

While TRB->(!Eof())
	IncRegua()
	If lEnd
		li++
		@ PROW()+1,001 PSAY STR0007 // "CANCELADO PELO OPERADOR" //"Cancelado pelo Operador"
		Exit
	EndIf
	aCols     := {}
	aListOrig := {}
	aCurOri   := {}
	cCodCur   := ""
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณCarrega no Array o(s) Curso(s) de Origem do(s) Aluno(s)ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	JBE->( dbSetOrder(1) )
	JBE->( dbSeek(xFilial("JBE") + Alltrim(TRB->JCS_NUMRA) ) )
	// Lista Cursos Ativos do Aluno
	while JBE->( !eof() .and. JBE_FILIAL+Alltrim(JBE_NUMRA) == xFilial("JBE")+Alltrim(TRB->JCS_NUMRA))
		if JBE->JBE_ATIVO == "1" .and. JBE->JBE_SITUAC == "2"
			if cCodCur <> JBE->JBE_CODCUR
				aAdd(aCurOri , { JBE->JBE_CODCUR,Padr(Posicione("JAH",1,xFilial("JAH")+JBE->JBE_CODCUR,"JAH_DESC"),35)} )
				cUniOrig := Posicione("JA3",1,xFilial("JA3")+Posicione("JAH",1,xFilial("JAH")+JBE->JBE_CODCUR,"JAH_UNIDAD"),"JA3_DESLOC")
				cTurOrig := Tabela("F5",Posicione("JAH",1,xFilial("JAH")+JBE->JBE_CODCUR,"JAH_TURNO"),.F.)
				cVariabl := TRB->JCS_NUMRA
				cCodCur  := JBE->JBE_CODCUR
				cCurPdr  := Posicione("JAH",1,xFilial("JAH")+JBE->JBE_CODCUR,"JAH_CURSO")
				cVersao  := Posicione("JAF",1,xFilial("JAF")+Posicione("JAH",1,xFilial("JAH")+JBE->JBE_CODCUR,"JAH_CURSO"),"JAF_VERSAO")
				cPerOrig := JBE->JBE_PERLET
				cHabOr   := JBE->JBE_HABILI
				cTurmD   := JBE->JBE_TURMA
				nCont++
			endif
		endif
		JBE->( dbSkip() )
	end
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณLista Disciplinas do Curso Vigente relativas a Grade incial do Alunoณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	for nCount := 1 To Len(aCurOri)
		//Curso de Origem e Disciplinas
		JAS->( dbSetOrder(1) )
		JAS->( dbSeek(xFilial("JAS")+aCurOri[nCount,1] ) )
		
		if !Empty(aCurOri[nCount,1])
			while JAS->( !eof() .and. JAS_FILIAL + JAS_CODCUR == xFilial("JAS") + aCurOri[nCount,1] )
				AAdd( aListOrig, { 	JAS->JAS_PERLET,;
				JAS->JAS_CODDIS,;
				Posicione("JAE",1,xFilial("JAE")+JAS->JAS_CODDIS,"JAE_DESC"),;
				iif(Empty(AcaX3Combo("JC7_SITUAC",Posicione("JC7",4,xFilial("JC7")+cVariabl+aCurOri[nCount,1]+JAS->JAS_CODDIS,"JC7_SITUAC"))),;
				"A CURSAR",;
				AcaX3Combo("JC7_SITUAC",Posicione("JC7",4,xFilial("JC7")+cVariabl+aCurOri[nCount,1]+JAS->JAS_CODDIS,"JC7_SITUAC"))),;
				Transform(Posicione("JC7",4,xFilial("JC7")+cVariabl+aCurOri[nCount,1]+JAS->JAS_CODDIS,"JC7_MEDFIM"),PesqPict("JC7","JC7_MEDFIM")) ,;
				aCurOri[nCount,1] } )
				
				JAS->( dbSkip() )
			end
		endif
	Next nCount
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณChamada da Fun็ใo que retorna valores inclusos na Anแlise de Grade relativa ao Aluno em questใoณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	if cTypAl <> TRB->JCS_NUMRA+TRB->JCS_CODIGO
		/////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
		SetRegua(RecCount())
		if Len(aListOrig) > 0
			for i := 1 To Len(aListOrig)
				If li > 60 .or. cAluno1 <> TRB->JCS_NUMRA+TRB->JCS_CODIGO
					Cabec(titulo,cCabec1,cCabec2,nomeprog,cTamanho,IIF(aReturn[4]==1,15,18))
					li := 6
					@ li,000 PSAY STR0008+TRB->JCS_CODIGO //"Anแlise...: "
					li++
					if !Empty(Posicione("JA2",1,xFilial("JA2")+TRB->JCS_NUMRA,"JA2_NOME"))
						@ li,000 PSAY STR0009+TRB->JCS_NUMRA+" - "+Posicione("JA2",1,xFilial("JA2")+TRB->JCS_NUMRA,"JA2_NOME") //"Aluno:      "
					else
						@ li,000 PSAY STR0010+TRB->JCS_NUMRA+" - "+Posicione("JCR",1,xFilial("JCR")+TRB->JCS_NUMRA,"JCR_NOME") //"Externo:    "
					endif
					li++
					@ li,000 PSAY STR0011+cCurPdr+" - "+Substr(Posicione("JAF",1,xFilial("JAF")+cCurPdr,"JAF_DESC"),1,30) //"Curso Padrใo de Origem: "
					li++
					@ li,000 PSAY __PrtThinLine()
					// Imprime Cabecalho para posterior cria็ใo de relat๓rio
					li := ACR671CabA(li)
					li++
					@ li,000 PSAY __PrtThinLine()
					cAluno1 := TRB->JCS_NUMRA+TRB->JCS_CODIGO
					li++
					// Imprime Cabecalho para posterior cria็ใo de relat๓rio
					li := ACR671CabE(li)
					@ li,000  PSAY STR0012 +Space(2) //"C. Vigente.:"
					@ li,015  PSAY Posicione("JAH",1,xFilial("JAH")+aCurOri[1,1],"JAH_DESC")
					li++
					@ li,000  PSAY STR0013 +Space(2) //"Unidade   .:"
					@ li,015  PSAY cUniOrig+Space(1)+cTurOrig
					li++
					@ li,055 PSAY __PrtThinLine()
					li++
					cCursoAtiv := aListOrig[i,6]
				endif
				if cCursoAtiv <> aListOrig[i,6]
					@ li,055 PSAY __PrtThinLine()
					li++
					@ li,000  PSAY STR0012 +Space(2) //"C. Vigente.:"
					@ li,015  PSAY Posicione("JAH",1,xFilial("JAH")+aListOrig[i,6],"JAH_DESC")
					li++
					@ li,000  PSAY STR0013 +Space(2) //"Unidade   .:"
					@ li,015  PSAY Posicione("JA3",1,xFilial("JA3")+Posicione("JAH",1,xFilial("JAH")+aListOrig[i,6],"JAH_UNIDAD"),"JA3_DESLOC")+Space(1)+Tabela("F5",Posicione("JAH",1,xFilial("JAH")+aListOrig[i,6],"JAH_TURNO"),.F.)
					li++
					@ li,055 PSAY __PrtThinLine()
					li++
					cCursoAtiv := aListOrig[i,6]
				endif
				@ li,055 PSAY Substr(aListOrig[i,1],1,5)
				@ li,065 PSAY Substr(aListOrig[i,3],1,50)
				@ li,115 PSAY Transform(aListOrig[i,5],PesqPict("JC7","JC7_MEDFIM"))
				@ li,125 PSAY aListOrig[i,4]
				li++
			next i
		else
			//Externo
			If li > 60 .or. cAluno1 <> TRB->JCS_NUMRA+TRB->JCS_CODIGO
				Cabec(titulo,cCabec1,cCabec2,nomeprog,cTamanho,IIF(aReturn[4]==1,15,18))
				li := 6
				@ li,000 PSAY STR0008+TRB->JCS_CODIGO //"Anแlise...: "
				li++
				if !Empty(Posicione("JA2",1,xFilial("JA2")+TRB->JCS_NUMRA,"JA2_NOME"))
					@ li,000 PSAY STR0009+TRB->JCS_NUMRA+" - "+Posicione("JA2",1,xFilial("JA2")+TRB->JCS_NUMRA,"JA2_NOME") //"Aluno:      "
				else
					@ li,000 PSAY STR0010+TRB->JCS_NUMRA+" - "+Posicione("JCR",1,xFilial("JCR")+TRB->JCS_NUMRA,"JCR_NOME") //"Externo:    "
				endif
				li++
				@ li,000 PSAY STR0011+Space(6)+" - "+Space(32) //"Curso Padrใo de Origem: "
				li++
				@ li,000 PSAY __PrtThinLine()
				// Imprime Cabecalho para posterior cria็ใo de relat๓rio
				li := ACR671CabA(li)
				li++
				@ li,000 PSAY __PrtThinLine()
				cAluno1 := TRB->JCS_NUMRA+TRB->JCS_CODIGO
				li++
				// Imprime Cabecalho para posterior cria็ใo de relat๓rio
				li := ACR671CabE(li)
				@ li,000  PSAY STR0012 +Space(2) //"C. Vigente.:"
				@ li,015  PSAY Space(Tamsx3("JAH_DESC")[1])
				li++
				@ li,000  PSAY STR0013 +Space(2) //"Unidade   .:"
				@ li,015  PSAY cUniOrig+Space(1)+cTurOrig
				li++
				@ li,055 PSAY __PrtThinLine()
				li++
			endif
		endif
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณInicia processamento de relat๓rio ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		cRA 	:= TRB->JCS_NUMRA
		cCodAn  := TRB->JCS_CODIGO
		cKeyJAY := xFilial("JAY") + Posicione("JCS",5,xFilial("JC5")+TRB->JCS_CODIGO,"JCS_CURPAD") + Posicione("JCS",5,xFilial("JC5")+TRB->JCS_CODIGO,"JCS_VERSAO")
		dbSelectArea(cAlias)
		dbSetOrder(1)          //cCurso,cPerlet,cHabili,cSemestre
		If dbSeek( cKeyJAY )
			While JAY->( !Eof() .And. Trim(xFilial("JAY") + JAY_CURSO + JAY_VERSAO ) = Trim( cKeyJAY ) )
				cSitDis := Space(TamSX3("JCT_SITUAC")[1])
				lTemGrade := .F.
				
				if JC7->( dbSeek( xFilial("JC7")+cRA+JAY->JAY_CODDIS ) )
					While JC7->( !eof() .and. JC7_FILIAL+JC7_NUMRA+JC7_DISCIP == xFilial("JC7")+cRA+JAY->JAY_CODDIS )
						If ! (JC7->JC7_SITDIS $ "004;008;009")
							If ( AcaCurPad(JC7->JC7_CODCUR) == AcaCurPad(Posicione("JCS",5,xFilial("JC5")+TRB->JCS_CODIGO,"JCS_CURPAD")) .OR. JC7->JC7_SITUAC == "8") .AND. cSitDis <> "003" .AND. cSitDis <> "011"
								cSitDis := JC7->JC7_SITDIS
								nNota	:= JC7->JC7_MEDFIM
								cConcei := JC7->JC7_MEDCON
								cCodIns := JC7->JC7_CODINS
								cAnoIns := JC7->JC7_ANOINS
								cDesMCo := JC7->JC7_DESMCO
							ElseIf JC7->JC7_SITUAC == "2"
								cSitDis := "003"
								nNota	:= JC7->JC7_MEDFIM
								cConcei := JC7->JC7_MEDCON
								cCodIns := JC7->JC7_CODINS
								cAnoIns := JC7->JC7_ANOINS
								cDesMCo := JC7->JC7_DESMCO
							ElseIf JC7->JC7_SITUAC $ "345" .and. Empty(cSitDis)
								cSitDis := "002"
								nNota	:= JC7->JC7_MEDFIM
								cConcei := JC7->JC7_MEDCON
								cCodIns := JC7->JC7_CODINS
								cAnoIns := JC7->JC7_ANOINS
								cDesMCo := JC7->JC7_DESMCO
							EndIf
						EndIf
						JC7->( dbSkip() )
					EndDo
				endif
				//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
				//ณVerifica se a disciplina nใo foi dispensadaณ
				//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
				If !Empty(cRA)
					cQuery := "Select * "
					cQuery += "  from " + RetSqlName("JCO")
					cQuery += " where JCO_FILIAL = '" + xFilial("JCO") + "' "
					cQuery += "   and JCO_NUMRA  = '" + cRA + "' "
					cQuery += "   and JCO_DISCIP = '" + JAY->JAY_CODDIS + "' "
					cQuery += "   and D_E_L_E_T_ <> '*' "
					cQuery := ChangeQuery( cQuery )
					dbUseArea( .t., "TopConn", TCGenQry(,,cQuery),"QRYJCO", .F., .F. )
					If QRYJCO->( !Eof() )
						cSitDis  := "003"
						nNota	 := QRYJCO->JCO_MEDFIM
						cConcei  := QRYJCO->JCO_MEDCON
						cCodIns  := QRYJCO->JCO_CODINS
						cAnoIns  := QRYJCO->JCO_ANOINS
						cDesMCo  := QRYJCO->JCO_DESMCO
						cTpCurso := QRYJCO->JCO_TIPCUR
						if JCO->( FieldPos( "JCO_MEMO1" ) > 0 )
							cJustif := MSMM( QRYJCO->JCO_MEMO1 )
						endif
						lAchouJCO := .T.
					Endif
					QRYJCO->( dbCloseArea() )
					dbSelectArea("JAS")
				EndIf
				//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
				//ณSe nใo encontrar registros na tabela JCO veriffica inclus๕es na tabela JCTณ
				//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
				if !Empty(cCodAn)
					if !Empty(cRA) .and. !lAchouJCO
						cQuery := " select "
						cQuery += " jct.jct_perlet, "
						cQuery += " jct.jct_discip, "
						cQuery += " jct.jct_situac, "
						cQuery += " jct.jct_medfim, "
						cQuery += " jct.jct_medcon, "
						cQuery += " jct.jct_desmco, "
						cQuery += " jct.jct_codins, "
						cQuery += " jct.jct_anoins, "
						cQuery += " jct.jct_tipcur "
						cQuery += " from "+RetSqlName("JCT")+" jct, "
						cQuery += " "+RetSqlName("JCS")+" jcs "
						cQuery += " where jct.jct_filial='"+xFilial("JCT")+"' "
						cQuery += " and   jct.d_e_l_e_t_<>'*' "
						cQuery += " and   jcs_filial='"+xFilial("JCS")+"' "
						cQuery += " and   jcs.d_e_l_e_t_<>'*' "
						cQuery += " and   jct.jct_codigo = jcs.jcs_codigo "
						cQuery += " and   jcs.jcs_numra  = '"+cRA+"' "
						cQuery += " and   jcs.jcs_curpad = '"+Posicione("JCS",5,xFilial("JC5")+TRB->JCS_CODIGO,"JCS_CURPAD")+"' "
						cQuery += " and   jct.jct_discip = '"+JAY->JAY_CODDIS+"' "
						cQuery += " group by "
						cQuery += " jct.jct_perlet, "
						cQuery += " jct.jct_discip, "
						cQuery += " jct.jct_situac, "
						cQuery += " jct.jct_medfim, "
						cQuery += " jct.jct_medcon, "
						cQuery += " jct.jct_desmco, "
						cQuery += " jct.jct_codins, "
						cQuery += " jct.jct_anoins, "
						cQuery += " jct.jct_tipcur "
						cQuery := ChangeQuery( cQuery )
						dbUseArea( .t., "TopConn", TCGenQry(,,cQuery),"QRYJCT", .F., .F. )
						If QRYJCT->( !Eof() )
							cSitDis  := QRYJCT->JCT_SITUAC
							nNota	 := QRYJCT->JCT_MEDFIM
							cConcei  := QRYJCT->JCT_MEDCON
							cCodIns  := QRYJCT->JCT_CODINS
							cAnoIns  := QRYJCT->JCT_ANOINS
							cDesMCo  := QRYJCT->JCT_DESMCO
							cTpCurso := QRYJCT->JCT_TIPCUR
						endif
						QRYJCT->( dbCloseArea() )
						dbSelectArea("JAY")
					endif
				endif
				lTemGrade := !Empty( cSitDis )
				//Disciplinas e Status
				/***************************************************************/
				if cString <> Posicione("JCS",5,xFilial("JC5")+TRB->JCS_CODIGO,"JCS_CURPAD")+TRB->JCS_CODIGO
					li++
					@ li,000 PSAY STR0014 //"Informa็๕es relativas ao Curso de Destino"
					li++
					@ li,000 PSAY __PrtThinLine()
					li++
					// Imprime Cabecalho para posterior cria็ใo de relat๓rio
					li := ACR671CabF(li)
					@ li,000  PSAY STR0015 +Space(1) //"Cur.Padrao.:"
					@ li,015  PSAY Posicione("JCS",5,xFilial("JC5")+TRB->JCS_CODIGO,"JCS_CURPAD")+Space(2)+Substr(Posicione("JAF",1,xFilial("JAF")+Posicione("JCS",5,xFilial("JC5")+TRB->JCS_CODIGO,"JCS_CURPAD"),"JAF_DESC"),1,30)+Space(2)
					@ li,055  PSAY STR0016+Space(1)+Posicione("JCS",5,xFilial("JC5")+TRB->JCS_CODIGO,"JCS_VERSAO") //"Versใo.:"
					li++
					if !Empty(TRB->JCS_CURSO)
						@ li,000  PSAY STR0012 +Space(2) //"C. Vigente.:"
						@ li,015  PSAY Posicione("JAH",1,xFilial("JAH")+TRB->JCS_CURSO,"JAH_DESC") +Space(2)
						li++
						@ li,000  PSAY STR0013 +Space(2) //"Unidade   .:"
						@ li,015  PSAY Posicione("JA3",1,xFilial("JA3")+Posicione("JAH",1,xFilial("JAH")+TRB->JCS_CURSO,"JAH_UNIDAD"),"JA3_DESLOC")+Space(1)+Tabela("F5",Posicione("JAH",1,xFilial("JAH")+TRB->JCS_CURSO,"JAH_UNIDAD"),.F.)
					endif
					li++
					@ li,000 PSAY __PrtThinLine()
					li++
					cString := Posicione("JCS",5,xFilial("JC5")+TRB->JCS_CODIGO,"JCS_CURPAD")+TRB->JCS_CODIGO
				endif
				if li > 60
					Cabec(titulo,cCabec1,cCabec2,nomeprog,cTamanho,IIF(aReturn[4]==1,15,18))
					li := 07
					if cString4 <> Posicione("JCS",5,xFilial("JC5")+TRB->JCS_CODIGO,"JCS_CURPAD")+TRB->JCS_CODIGO
						li++
						@ li,000 PSAY STR0014 //"Informa็๕es relativas ao Curso de Destino"
						li++
						@ li,000 PSAY __PrtThinLine()
						li++
						// Imprime Cabecalho para posterior cria็ใo de relat๓rio
						li := ACR671CabF(li)
						@ li,000  PSAY STR0015 +Space(1) //"Cur.Padrao.:"
						@ li,015  PSAY Posicione("JCS",5,xFilial("JC5")+TRB->JCS_CODIGO,"JCS_CURPAD")+Space(2)+Substr(Posicione("JAF",1,xFilial("JAF")+Posicione("JCS",5,xFilial("JC5")+TRB->JCS_CODIGO,"JCS_CURPAD"),"JAF_DESC"),1,30)+Space(2)
						@ li,055  PSAY STR0016+Space(1)+Posicione("JCS",5,xFilial("JC5")+TRB->JCS_CODIGO,"JCS_VERSAO") //"Versใo.:"
						li++
						if !Empty(TRB->JCS_CURSO)
							@ li,000  PSAY STR0012 +Space(2) //"C. Vigente.:"
							@ li,015  PSAY Posicione("JAH",1,xFilial("JAH")+TRB->JCS_CURSO,"JAH_DESC") +Space(2)
							li++
							@ li,000  PSAY STR0013 +Space(2) //"Unidade   .:"
							@ li,015  PSAY Posicione("JA3",1,xFilial("JA3")+Posicione("JAH",1,xFilial("JAH")+TRB->JCS_CURSO,"JAH_UNIDAD"),"JA3_DESLOC")+Space(1)+Tabela("F5",Posicione("JAH",1,xFilial("JAH")+TRB->JCS_CURSO,"JAH_UNIDAD"),.F.)
						endif
						li++
						@ li,000 PSAY __PrtThinLine()
						li++
						cString4 := Posicione("JCS",5,xFilial("JC5")+TRB->JCS_CODIGO,"JCS_CURPAD")+TRB->JCS_CODIGO
					endif
				endif
				@ li,055 PSAY JAY->JAY_PERLET
				@ li,065 PSAY Substr(Posicione("JAE",1,xFilial("JAE") + JAY->JAY_CODDIS,"JAE_DESC"),1,50)
				@ li,115 PSAY Transform(if( lTemGrade, nNota, 0 ),PesqPict("JC7","JC7_MEDFIM"))
				@ li,125 PSAY Tabela( "F3", if( lTemGrade, cSitDis, "010" ), .F. )
				@ li,146 PSAY if( lTemGrade, cCodIns, Space(TamSX3("JCT_CODINS")[1]) )
				@ li,176 PSAY ""
				li++
				/***************************************************************/ 
				nCont1++
				dbSelectArea(cAlias)
				dbSkip()
			EndDo
		Endif 
		
		if cTypAl <> TRB->JCS_NUMRA+TRB->JCS_CODIGO
			Cabec(titulo,cCabec1,cCabec2,nomeprog,cTamanho,IIF(aReturn[4]==1,15,18))
			li:=10
			@ li,075 PSAY STR0017 //"__________________________________"
			@ li,135 PSAY STR0017 //"__________________________________"
			li++
			@ li,075 PSAY STR0018 //"          Funcionแrio"
			@ li,135 PSAY STR0019 //"            Aluno"
			li++
			roda(0,"",cTamanho)	
		endif
		
		cTypAl := TRB->JCS_NUMRA+TRB->JCS_CODIGO
	endif
	/////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
	nCntInsc++
	TRB->(DbSkip())
EndDo

If nCntInsc > 0 
	roda(0,"",cTamanho)
EnDif
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Se impressao em disco, chama o gerenciador de impressao...          ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If aReturn[5]==1
	dbCommitAll()
	SET PRINTER TO
	OurSpool(wnrel)
Endif
MS_FLUSH()
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Apaga arquivos tempor rios							         ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If Select("TRB") > 0
	TRB->(DbCloseArea())
EndIf

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuncao    ณACR671CabEบAutor  ณDenis D. Almeida    บ Data ณ24/01/06     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณImprime o subcabecalho                       				  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณGestao Educacional                                          บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณnLin: numero da linha atual para impressao                  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณvariavel nLin atualizada                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function ACR671CabE(nLin)

@ nlin++,000 psay Repl("-",220)
@ nLin  ,000 psay STR0020   //"Codigo"
@ nlin	,010 psay STR0021	 //"Descricao"
@ nlin	,055 psay STR0022	 //"Perlet"
@ nlin	,065 psay STR0023	 //"Disciplina"
@ nlin	,115 psay STR0024 //"Media"
@ nlin	,125 psay STR0025 //"Situacao"
nlin++
@ nlin++,000 psay Repl("-",220)

Return nLin 


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuncao    ณACR901CabAบAutor  ณDenis D. Almeida    บ Data ณ24/01/06     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณImprime o subcabecalho                 					  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณGestao Educacional                                          บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณnLin: numero da linha atual para impressao                  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณvariavel nLin atualizada                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function ACR671CabA(nLin)
nLin++
@ nLin  ,000 psay STR0026   	 //"Informa็๕es relativas ao Curso de Origem"
Return nLin 


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuncao    ณACR671CabFบAutor  ณDenis D. Almeida    บ Data ณ24/01/06     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณImprime o subcabecalho                       				  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณGestao Educacional                                          บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณnLin: numero da linha atual para impressao                  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณvariavel nLin atualizada                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function ACR671CabF(nLin)

@ nlin++,000 psay Repl("-",220)
@ nLin  ,000 psay STR0020   //"Codigo"
@ nlin	,010 psay STR0021	 //"Descricao"
@ nlin	,055 psay STR0022	 //"Perlet"
@ nlin	,065 psay STR0023	 //"Disciplina"
@ nlin	,115 psay STR0024 //"Media"
@ nlin	,125 psay STR0025 //"Situacao"
@ nlin	,145 psay STR0027 //"Instituicao"
@ nlin	,175 psay STR0028 //"Tp.Curso"
nlin++
@ nlin++,000 psay Repl("-",220)

Return nLin
