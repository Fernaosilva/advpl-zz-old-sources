#include "Protheus.ch"
#include "GACA230.ch"
#include "TOPCONN.ch" 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GACA230   ºAutor  ³Leandro Duarte      º Data ³  08/07/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Rotina para importação de Dados ja existente no cadastro de º±±
±±º          ³Aluno e de Professor                                        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Mp8                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function GACA230()
Local nRadioGrp1	 := 0
Local oRadioGrp1
Private _oDlg				// Dialog Principal 


DEFINE MSDIALOG _oDlg TITLE STR0001 FROM C(245),C(408) TO C(458),C(867) PIXEL //"Importação de dados para o acervo"

// Cria as Groups do Sistema
@ C(003),C(004) TO C(090),C(228) LABEL "" PIXEL OF _oDlg

// Cria Componentes Padroes do Sistema
@ C(015),C(010) Say STR0002 Size C(206),C(008) COLOR CLR_BLACK PIXEL OF _oDlg //"Essa rotina tem por objetivo importar os dados já existente do sistema acadêmico e do "
@ C(024),C(010) Say STR0003 Size C(085),C(008) COLOR CLR_BLACK PIXEL OF _oDlg      //"módulo de gestão de Pessoal "
@ C(033),C(010) Say STR0004 Size C(028),C(008) COLOR CLR_BLACK PIXEL OF _oDlg   //"Tais como:"
@ C(035),C(136) TO C(090),C(228) LABEL STR0008 PIXEL OF _oDlg       // "O que deseja importar ?  "
@ C(042),C(139) Radio oRadioGrp1 Var nRadioGrp1 Items STR0009,STR0010,STR0011,STR0012 3D Size C(056),C(010) PIXEL OF _oDlg //"Funcionário","Professor","Aluno","Todos"
@ C(048),C(020) Say STR0005 Size C(090),C(008) COLOR CLR_BLACK PIXEL OF _oDlg //"Cadastro de Aluno"
@ C(058),C(020) Say STR0006 Size C(120),C(008) COLOR CLR_BLACK PIXEL OF _oDlg //"Cadastro de Professor/Autônomos"
@ C(068),C(020) Say STR0007 Size C(090),C(008) COLOR CLR_BLACK PIXEL OF _oDlg //"Cadastro de Funcionários."
DEFINE SBUTTON FROM C(091),C(095) TYPE 1 ENABLE OF _oDlg ACTION (PROCESSA({ || GACA230A(nRadioGrp1) }),_oDlg:END())
DEFINE SBUTTON FROM C(091),C(130) TYPE 2 ENABLE OF _oDlg ACTION (_oDlg:END())

ACTIVATE MSDIALOG _oDlg CENTERED

Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³C(_)      ºAutor  ³Leandro Duarte      º Data ³  08/07/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Rotina de Ajuste conforme o Layout da tela do usuario       º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Mp8                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function C(nTam)
Local nHRes	:=	oMainWnd:nClientWidth	// Resolucao horizontal do monitor
If nHRes == 640	// Resolucao 640x480 (soh o Ocean e o Classic aceitam 640)
	nTam *= 0.5
ElseIf (nHRes == 798).Or.(nHRes == 800)	// Resolucao 800x600
	nTam *= 0.72
ElseIf nHRes == 1278	// Resolucao 1280 X 1024
	nTam *= 1.14
Elseif nHRes == 1022	// Resolucao 1024x768
	nTam *= 0.93
else
	nTam *= 1.08
EndIf
Return Int(nTam)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GACA230A  ºAutor  ³Leandro Duarte      º Data ³  08/07/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Roina de analise de qual sera a importação para ser efetuadaº±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ mp8                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function GACA230A(nRad)
Local cQuery 		:= ''
Local cQryBE		:= ''
Local lSeekAI3		:= .T.
Local lSeekAI7		:= .T.
Local lSeekAI6		:= .T.
Local lSeekAI4		:= .T.
Local lSeekSA1		:= .T.
Local cMenssa 		:= ''
Local nOpc 			:= nRad
Local cFilialAI3	:= ''
Local cFilialJMO	:= ''
Local cFilialSRA	:= ''
Local cFilialJA2	:= ''
Local lSeek			:= .T.
local nQtd			:= 0
Local cAluno		:= GETMV('MV_GACTALU')
Local Funcio		:= GETMV('MV_GACTPRO')
Local aAreaJMO		:= {}
Local aAreaSA1		:= {}
Local aAreaAI3		:= {}
Local aAreaAI4		:= {}
Local aAreaAI6		:= {}
Local cDtBloq		:= GetNewPar('MV_GACDTBL','31/12/49')

SX2->(DBSETORDER(1))
SX2->(DBSEEK('AI3'))
cFilialAi3	:= SX2->X2_MODO
SX2->(DBSEEK('JMO'))
cFilialJMO	:= SX2->X2_MODO

If nOpc == 1 
	cQuery := "SELECT RA_MAT, RA_NOME, RA_SENHA, RA_CATFUNC, RA_ENDEREC, RA_MUNICIP, RA_ESTADO, RA_SITFOLH "
	cQuery += " FROM " + retsqlname("SRA") 
	cQuery += " WHERE RA_CATFUNC <> 'J'" 
	cQuery += " AND RA_CATFUNC <> 'I'" 
	cQuery += " AND D_E_L_E_T_ <> '*'" 
	cQuery += " ORDER BY RA_MAT"
	TCquery cQuery NEW ALIAS "TCQ"
	dbSelectArea('TCQ')
	TCQ->(dbGoTop())
	cMenssa := STR0009
ElseIf nOpc == 2
	cQuery := "SELECT RA_MAT, RA_NOME, RA_SENHA, RA_CATFUNC, RA_ENDEREC, RA_MUNICIP, RA_ESTADO, RA_SITFOLH "
	cQuery += " FROM " + retsqlname("SRA") 
	cQuery += " WHERE (RA_CATFUNC = 'J' OR RA_CATFUNC = 'I')" 
	cQuery += " AND D_E_L_E_T_ <> '*'" 
	cQuery += " ORDER BY RA_MAT"
	TCquery cQuery NEW ALIAS "TCQ"
	dbSelectArea('TCQ')
	TCQ->(dbGoTop())
	cMenssa := STR0010
ELSEIF nOpc == 3
	DBSELECTAREA('JA2')
	nQtd := LastRec()
ELSE
	DBSELECTAREA('SRA')
	nQtd := LastRec()
	DBSELECTAREA('JA2')
	nQtd += LastRec()
ENDIF
//Define tamanho da regua de processamento 
if nOpc = 1 .OR. nOpc == 2 
	While TCQ->(!Eof())
	 	nQtd++
	 	TCQ->(dbSkip())
	endDO 
	TCQ->(dbGoTop())
endif
ProcRegua(nQtd)


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Inicia Processamento ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if nOpc == 1 .OR. nOpc == 2 // "Funcionário ou Professor
	//Verifica as filias entre as tabelas importadas
	SX2->(DBSEEK('SRA'))
	cFilialSRA	:= SX2->X2_MODO
	IF cFilialAi3 != cFilialSRA .OR. cFilialJMO != cFilialSRA
		If AVISO(STR0013,STR0014	 + " SRA - " + cMenssa + ", " + STR0015 + " JMO - " + STR0023 + "."+CRLF+; //O campo filial da tabela XXX esta diferente da tabela de importação
			STR0016+ "JMO." + CRLF + STR0017,{STR0018,STR0019}) == 2     // "Todos os dados serão importado para a Filial da tabela" / "Confirma importação?"
			Return()
		endif
	ENDIF
	TCQ->(dbGoTop())
	
	//Cria ou Altera Registros na JM0, AI3, AI6, AI7
	While TCQ->(!EOF())
		Iif(nOpc == 1,IncProc(STR0020) /*'Importando o Funcionario'*/,IncProc(STR0021) /*'Importando o Professores'*/)
			Begin Transaction
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³GRAVANDO DADOS DO USUÁRIO³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			DbSelectArea("JMO")
			JMO->(DBSETORDER(4))
			lSeek := !(JMO->(dbSeek(XFilial("JMO")+TCQ->RA_MAT)))
			RecLock( "JMO" , lSeek )
			if lSeek
				nSaveSX8 := GetSX8Len()
				JMO->JMO_FILIAL		:= xFilial("JMO")
				JMO->JMO_CLIENT		:= GetSxeNum("SA1","A1_COD")
				ConfirmSx8()
				JMO->JMO_LOJA		:= '01'
				JMO->JMO_CODUSU	    := GetSxeNum("JMO","JMO_CODUSU")
				ConfirmSx8()
				JMO->JMO_CODPOR 	:= GetSxeNum("AI3","AI3_CODUSU")
				ConfirmSx8()
				JMO->JMO_MAT   		:= TCQ->RA_MAT
				JMO->JMO_NUMRA 		:= Space(TAMSX3("JA2_NUMRA")[1])	
			endif	
			If TCQ->RA_SITFOLH <> "D" //Se funcionario estiver demitido, entao suspende o usuario do gac //JMO_STATUS; 1=Regular/2=Suspenso
				JMO->JMO_STATUS		:= '1' 
				JMO->JMO_DTBLOQ		:= CTOD('  /  /  ')
			else
				JMO->JMO_STATUS		:= '2'
				JMO->JMO_DTBLOQ		:= CTOD(cDtBloq)
			endif
			JMO->JMO_TPUSR 		:= Funcio
			JMO->(MsUnlock())
			
			
			if existBlock('GAC230A1')
				aAreaJMO		:= JMO->(GETAREA())
				EXECBLOCK("GAC230A1",.F.,.F.,{nOpc,aAreaJMO})
				RestArea(aAreaJMO)
			endif
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³GRAVANDO DADOS DO CLIENTE³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			DbSelectArea("SA1")
			SA1->(dbSetOrder(1))
			lSeekSA1 := !(SA1->(dbSeek(xFilial("SA1")+JMO->JMO_CLIENT+JMO->JMO_LOJA)))
			RecLock("SA1", lSeekSA1 )		
			if lSeekSA1
				SA1->A1_FILIAL	:= xFilial("SA1")
				SA1->A1_COD		:= JMO->JMO_CLIENT
				SA1->A1_LOJA	:= JMO->JMO_LOJA
			endif
			SA1->A1_NOME	:= TCQ->RA_NOME
			SA1->A1_NREDUZ	:= TCQ->RA_NOME
			SA1->A1_END		:= TCQ->RA_ENDEREC
			SA1->A1_MUN		:= TCQ->RA_MUNICIP
			SA1->A1_EST		:= TCQ->RA_ESTADO
			SA1->(MsUnlock())
			if existBlock('GAC230A2')
				aAreaSA1		:= SA1->(GETAREA())
				EXECBLOCK("GAC230A2",.F.,.F.,{nOpc,aAreaSA1})
				RestArea(aAreaSA1)
			endif
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³GRAVANDO DADOS DO PORTAL ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			DbSelectArea("AI3")
			AI3->(dbSetOrder(1))
			lSeekAI3 := !(AI3->(dbSeek(xFilial("AI3")+JMO->JMO_CODUSU)))  //JMO->JMO_CODPOR)))
			RecLock( "AI3", lSeekAI3 )
			if lSeekAI3
				AI3->AI3_FILIAL := xFilial("AI3")
				AI3->AI3_CODUSU := JMO->JMO_CODUSU
				AI3->AI3_NOME   := TCQ->RA_NOME
				AI3->AI3_ADMIN	:= "2"
				AI3->AI3_LOGIN  := TCQ->RA_MAT	//Login do usuario
				AI3->AI3_PSW	:= TCQ->RA_SENHA 	//Senha do usuario, gerado a primeira vez automaticamente pelo sistema
			endif
			AI3->(MsUnlock())
			if existBlock('GAC230A3')
				aAreaAI3		:= AI3->(GETAREA())
				EXECBLOCK("GAC230A3",.F.,.F.,{nOpc,aAreaAI3})
				RestArea(aAreaAI3)
			endif
			
			//Se o WB do Gestão de Acervos já estiver configurado o mesmo será habilitado como direito do usuário
			DbSelectArea("AI7")
			AI7->(dbSetOrder(1))
			lSeekAI7 := AI7->(dbSeek( xFilial("AI7") + "SIGAGAC" ))
			If lSeekAI7
				DbSelectArea("AI6")
				AI6->(DBSETORDER(1))
				lSeekAI6 := !(AI6->(DbSeek(xFilial("AI6")+JMO->JMO_CODUSU)))
				RecLock( "AI6" , lSeekAI6 )
				if lSeekAI6
					AI6_FILIAL := xFilial("AI6")
					AI6_CODUSU := JMO->JMO_CODUSU
				endif
				AI6_WEBSRV := "SIGAGAC"
				AI6->(MsUnlock())
				if existBlock('GAC230A4')
					aAreaAI6		:= AI6->(GETAREA())
					EXECBLOCK("GAC230A4",.F.,.F.,{nOpc,aAreaAI6})
					RestArea(aAreaAI6)
				endif
				DbSelectArea("AI4")
				AI4->(DBSETORDER(1))
				lSeekAI4 := !(AI4->(dbSeek(xFilial("AI4")+JMO->JMO_CODUSU+JMO->JMO_CLIENT+JMO->JMO_LOJA)))
				RecLock( "AI4" , lSeekAI4 )
				if lSeekAI4
					AI4_FILIAL 		:= xFilial("AI4")
					AI4_CODUSU		:= JMO->JMO_CODUSU
				endif
				AI4_CODCLI		:= JMO->JMO_CLIENT
				AI4_LOJCLI		:= JMO->JMO_LOJA
				AI4->(MsUnlock())
				if existBlock('GAC230A5')
					aAreaAI4		:= AI4->(GETAREA())
					execBlock("GAC230A5",.F.,.F.,{nOpc,aAreaAI4})
					RestArea(aAreaAI4)
				endif
			EndIf
			
			End Transaction
		TCQ->(dbSkip())
	EndDo 
	
	if Select('TCQ')>0
		TCQ->(dbCloseArea())
	endif

	    	
elseif nOpc == 3 // "Aluno"
	//Verifica as filias entre as tabelas importadas
	SX2->(dbSeek('JA2'))
	cFilialJA2	:= SX2->X2_MODO
	If cFilialAi3 != cFilialJA2 .OR. cFilialJMO != cFilialJA2
		If AVISO(STR0013,STR0014 +"JA2 - " + STR0011 + "," + STR0015 + " JMO - " + STR0023 + "." + CRLF+ ;//O campo filial da tabela XXX esta diferente da tabela de importação
			STR0016 +"JMO."+CRLF+STR0017,{STR0018,STR0019}) == 2 // "Todos os dados serão importado para a Filial da tabela" / "Confirma importação?"
			Return()
		endif
	Endif
	
	//Cria ou Altera Registros na JM0, AI3, AI6, AI7
	JA2->(dbGoTop())
	While JA2->(!Eof())
		IncProc(STR0022) //'Importando o Aluno'
		Begin Transaction
			//GRAVANDO DADOS DO USUARIO
			dbSelectArea("JMO")
			JMO->(dbSetOrder(3))
			lSeek := !(JMO->(dbSeek(xFilial("JMO")+JA2->JA2_NUMRA)))
			RecLock( "JMO" , lSeek )
			if lSeek
				JMO->JMO_FILIAL		:= xFilial("JMO")
				JMO->JMO_CLIENT		:= JA2->JA2_CLIENT
				JMO->JMO_LOJA		:= JA2->JA2_LOJA
				JMO->JMO_CODPOR 	:= GetSxeNum("AI3","AI3_CODUSU")
				ConfirmSx8()
				JMO->JMO_NUMRA 		:= JA2->JA2_NUMRA
				JMO->JMO_CODUSU		:= GETSXENUM("JMO","JMO_CODUSU")
				ConfirmSx8()
			endif
			//Se aluno for provisorio ou estiver off da instituicao, entao suspende o usuario do gac //JMO_STATUS; 1=Regular/2=Suspenso
			//Busca todas as ocorrencias do aluno na JBE, se conter ao menos uma que o classifique como ativo na instituicao, entao habilita 
			//o aluno como usuario do GAC, do caso contrario, bloqueia o aluno.
			dbSelectArea("JBE")
			JBE->(dbSetOrder(1))
			cQryBE := "SELECT COUNT(*) TOTAL FROM " + retsqlname('JBE')
			cQryBE += " WHERE JBE_NUMRA = '" + alltrim(JA2->JA2_NUMRA) + "'" 
			cQryBE += " AND JBE_ATIVO IN ('1','9','5')"  //1-SIM,9-DEBITOS-FINANCEIROS,5-FORMADO
			cQryBE += " AND JBE_SITUAC =  '2' "
			cQryBE += " AND D_E_L_E_T_ <> '*' "	
			TCquery cQryBE NEW ALIAS "TCBE"
			dbSelectArea("TCBE")
			if TCBE->TOTAL > 0	
				JMO->JMO_STATUS		:= '1'
				JMO->JMO_DTBLOQ		:= CTOD('  /  /  ')
			else
				JMO->JMO_STATUS		:= '2'
				JMO->JMO_DTBLOQ		:= CTOD(cDtBloq)
			endif
			if Select("TCBE") > 0
				TCBE->(dbCloseArea())
			endif
			JMO->JMO_TPUSR 		:= cAluno
			JMO->(MsUnlock())
			
			
			if existBlock('GAC230A1')
				aAreaJMO		:= JMO->(GETAREA())
				execBlock("GAC230A1",.F.,.F.,{nOpc,aAreaJMO})
				RestArea(aAreaJMO)
			endif
			
			//GRAVANDO DADOS DO PORTAL
			dbSelectArea("AI3")
			AI3->(dbSetOrder(1))
			lSeekAI3 := !(AI3->(dbSeek(xFilial("AI3")+JMO->JMO_CODUSU)))
			RecLock( "AI3", lSeekAI3 )
			if lSeekAI3
				AI3->AI3_FILIAL 	:= xFilial("AI3")
				AI3->AI3_CODUSU 	:= JMO->JMO_CODUSU
				AI3->AI3_NOME   	:= JA2->JA2_NOME
				AI3->AI3_ADMIN		:= "2"
				AI3->AI3_LOGIN  	:= JA2->JA2_NUMRA	//Login do usuario
				AI3->AI3_PSW		:= Embaralha( JA2->JA2_WPSS , 1 ) 	//Senha do usuario, gerado a primeira vez automaticamente pelo sistema
			endif
			AI3->(MsUnlock())
			
			if existBlock('GAC230A3')
				aAreaAI3		:= AI3->(GETAREA())
				execBlock("GAC230A3",.F.,.F.,{nOpc,aAreaAI3})
				RestArea(aAreaAI3)
			endif
			
			//Se o WB do Gestão de Acervos já estiver configurado o mesmo será habilitado como direito do usuário
			dbSelectArea("AI7")
			AI7->(dbSetOrder(1))
			If AI7->(dbSeek( xFilial("AI7") + "SIGAGAC"))
				dbSelectArea("AI6")
				AI6->(dbSetOrder(1))
				lSeekAI6 := !(AI6->(dbSeek(xFilial("AI6")+JMO->JMO_CODUSU)))
				RecLock( "AI6" , lSeekAI6 )
				if lSeekAI6
					AI6_FILIAL := xFilial("AI6")
					AI6_CODUSU := JMO->JMO_CODUSU	
				endif                            
				AI6_WEBSRV := "SIGAGAC"
				AI6->(MsUnlock())
				
				if existBlock('GAC230A4')
					aAreaAI6		:= AI6->(GETAREA())
					execBlock("GAC230A4",.F.,.F.,{nOpc,aAreaAI6})
					RestArea(aAreaAI6)
				endif
				
				dbSelectArea("AI4")
				AI4->(dbSetOrder(1))
				lSeekAI4 := !(AI4->(DbSeek(xFilial("AI4")+JMO->JMO_CODUSU+JMO->JMO_CLIENT+JMO->JMO_LOJA)))
				RecLock( "AI4" , lSeekAI4 )
				if lSeekAI4
					AI4_FILIAL 		:= xFilial("AI4")
					AI4_CODUSU		:= JMO->JMO_CODUSU
					AI4_CODCLI		:= JMO->JMO_CLIENT
					AI4_LOJCLI		:= JMO->JMO_LOJA
				endif
				AI4->(MsUnlock())
				
				
				if existBlock('GAC230A5')
					aAreaAI4		:= AI4->(GETAREA())
					execBlock("GAC230A5",.F.,.F.,{nOpc,aAreaAI4})
					RestArea(aAreaAI4)
				endif
			EndIf
			
		End Transaction
		JA2->(dbskip())
	EndDo
 
 
else // "Todos"  

	//Verifica as filias entre as tabelas importadas
	SX2->(dbSeek('JA2'))
	cFilialJA2	:= SX2->X2_MODO
	If cFilialAi3 != cFilialJA2 .OR. cFilialJMO != cFilialJA2
		If AVISO(STR0013,STR0014 + "JA2 - "+ STR0011+"," + STR0015 + " JMO - " + STR0023 + "."+CRLF+;
			STR0016 +"JMO."+CRLF+STR0017,{STR0018,STR0019}) == 2
			Return()
		endif
	EndIf
	SX2->(dbSeek('SRA'))
	cFilialSRA	:= SX2->X2_MODO
	If cFilialAi3 != cFilialSRA .OR. cFilialJMO != cFilialSRA
		If AVISO(STR0013,	STR0014 + "SRA - " + STR0010 +"," +  STR0015 + " JMO - " + STR0023+"."+CRLF+;
			STR0016 + "JMO."+CRLF+STR0017,{STR0018,STR0019}) == 2
			Return()
		endif
	EndIf
	JA2->(dbGoTop())
	
	//Cria ou Altera Registros na JM0, AI3, AI6, AI7
	While JA2->(!EOF())
		IncProc(STR0022) //'Importando o Aluno'
		
		Begin Transaction	
		   
			//GRAVANDO DADOS DO USUARIO
			dbSelectArea("JMO")
			JMO->(dbSetOrder(3))
			lSeek := !(JMO->(dbSeek(xFilial("JMO")+JA2->JA2_NUMRA)))
			RecLock( "JMO" , lSeek )
			if lSeek
				JMO->JMO_FILIAL		:= xFilial("JMO")
				JMO->JMO_CLIENT		:= JA2->JA2_CLIENT
				JMO->JMO_LOJA		:= JA2->JA2_LOJA
				JMO->JMO_CODPOR 	:= GetSxeNum("AI3","AI3_CODUSU")
				ConfirmSx8()
				JMO->JMO_NUMRA 		:= JA2->JA2_NUMRA
				JMO->JMO_CODUSU		:= GetSxeNum("JMO","JMO_CODUSU")
				ConfirmSx8()
			endif
			//Se aluno for provisorio ou estiver off da instituicao, entao suspende o usuario do gac //JMO_STATUS; 1=Regular/2=Suspenso
			//Busca todas as ocorrencias do aluno na JBE, se conter ao menos uma que o classifique como ativo na instituicao, entao habilita 
			//o aluno como usuario do GAC, do caso contrario, bloqueia o aluno.
			dbSelectArea("JBE")
			JBE->(dbSetOrder(1))
			cQryBE := "SELECT COUNT(*) TOTAL FROM " + retsqlname('JBE')
			cQryBE += " WHERE JBE_NUMRA = '" + alltrim(JA2->JA2_NUMRA) + "'" 
			cQryBE += " AND JBE_ATIVO IN ('1','9','5')"  //1-SIM,9-DEBITOS-FINANCEIROS,5-FORMADO
			cQryBE += " AND JBE_SITUAC =  '2' "
			cQryBE += " AND D_E_L_E_T_ <> '*' "	
			TCquery cQryBE NEW ALIAS "TCBE"
			dbSelectArea("TCBE")
			if TCBE->TOTAL > 0	
				JMO->JMO_STATUS		:= '1'
				JMO->JMO_DTBLOQ		:= CTOD('  /  /  ')
			else
				JMO->JMO_STATUS		:= '2'
				JMO->JMO_DTBLOQ		:= CTOD(cDtBloq)
			endif
			if Select("TCBE") > 0
				TCBE->(dbCloseArea())
			endif
			JMO->JMO_TPUSR 		:= cAluno
			JMO->(MsUnlock())
						
			if existBlock('GAC230A1')
				aAreaJMO		:= JMO->(GETAREA())
				execBlock("GAC230A1",.F.,.F.,{nOpc,aAreaJMO})
				RestArea(aAreaJMO)
			endif
			
			//GRAVANDO DADOS DO PORTAL
			dbSelectArea("AI3")
			AI3->(dbSetOrder(1))
			lSeekAI3 := !(AI3->(dbSeek(xFilial("AI3")+JMO->JMO_CODUSU)))
			RecLock( "AI3", lSeekAI3 )
			if lSeekAI3
				AI3->AI3_FILIAL 	:= xFilial("AI3")
				AI3->AI3_CODUSU 	:= JMO->JMO_CODUSU
				AI3->AI3_NOME   	:= JA2->JA2_NOME
				AI3->AI3_ADMIN		:= "2"
				AI3->AI3_LOGIN  	:= JA2->JA2_NUMRA	//Login do usuario
				AI3->AI3_PSW		:= Embaralha( JA2->JA2_WPSS , 1 ) 	//Senha do usuario, gerado a primeira vez automaticamente pelo sistema
			endif
			AI3->(MsUnlock())
				
			if existBlock('GAC230A3')
				aAreaAI3		:= AI3->(GETAREA())
				execBlock("GAC230A3",.F.,.F.,{nOpc,aAreaAI3})
				RestArea(aAreaAI3)
			endif
			
			//Se o WB do Gestão de Acervos já estiver configurado o mesmo será habilitado como direito do usuário
			dbSelectArea("AI7")
			AI7->(dbSetOrder(1))
			lSeekAI7 := AI7->(dbSeek( xFilial("AI7") + "SIGAGAC" ))
			If lSeekAI7
				dbSelectArea("AI6")
				AI6->(dbSetOrder(1))
				lSeekAI6 := !(AI6->(dbSeek(xFilial("AI6")+JMO->JMO_CODUSU)))
				RecLock( "AI6" , lSeek )
				if lSeekAI6
					AI6_FILIAL := xFilial("AI6")
					AI6_CODUSU := JMO->JMO_CODUSU
				endif
				AI6_WEBSRV := "SIGAGAC"
				AI6->(MsUnlock())
				
				if existBlock('GAC230A4')
					aAreaAI6		:= AI6->(GETAREA())
					execBlock("GAC230A4",.F.,.F.,{nOpc,aAreaAI6})
					RestArea(aAreaAI6)
				endif
				
				dbSelectArea("AI4")
				AI4->(dbSetOrder(1))
				lSeekAI4 := !(AI4->(DbSeek(xFilial("AI4")+JMO->JMO_CODUSU+JMO->JMO_CLIENT+JMO->JMO_LOJA)))
				RecLock( "AI4" , lSeekAI4 )
				if lSeekAI4
					AI4_FILIAL := xFilial("AI4")
					AI4_CODUSU		:= JMO->JMO_CODUSU
					AI4_CODCLI		:= JMO->JMO_CLIENT
					AI4_LOJCLI		:= JMO->JMO_LOJA
				endIf
				AI4->(MsUnlock())
				
				
				if existBlock('GAC230A5')
					aAreaAI4		:= AI4->(GETAREA())
					execBlock("GAC230A5",.F.,.F.,{nOpc,aAreaAI4})
					RestArea(aAreaAI4)
				endif
				
			EndIf
			
		End Transaction
		JA2->(Dbskip())
	EndDo 
	
	SRA->(dbGoTop())
	While SRA->(!EOF())
		IncProc(STR0021) //'Importando o Professor'
				
		Begin Transaction
			//GRAVANDO DADOS DO USUARIO
			dbSelectArea("JMO")
			JMO->(dbSetOrder(4))
			lSeek := !JMO->(dbSeek(xFilial("JMO")+SRA->RA_MAT))
			RecLock( "JMO" , lSeek )
			if lSeek
				JMO->JMO_FILIAL		:= xFilial("JMO")
				JMO->JMO_CLIENT		:= GetSxeNum("SA1","A1_COD")
				ConfirmSx8()
				JMO->JMO_LOJA		:= '01'
				JMO->JMO_CODUSU	    := GetSxeNum("JMO","JMO_CODUSU")
				ConfirmSx8()
				JMO->JMO_CODPOR 	:= GetSxeNum("AI3","AI3_CODUSU")
				ConfirmSx8()
				JMO->JMO_MAT   		:= SRA->RA_MAT
				JMO->JMO_NUMRA 		:= Space(TAMSX3("JA2_NUMRA")[1])	
			endif
			If SRA->RA_SITFOLH <> "D" //Se funcionario estiver demitido, entao suspende o usuario do gac //JMO_STATUS; 1=Regular/2=Suspenso
				JMO->JMO_STATUS		:= '1' 
				JMO->JMO_DTBLOQ		:= CTOD('  /  /  ')
			else
				JMO->JMO_STATUS		:= '2'
				JMO->JMO_DTBLOQ		:= CTOD(cDtBloq)
			endif		
			JMO->JMO_TPUSR 		:= Funcio
			JMO->(MsUnlock())
					
			if existBlock('GAC230A1')
				aAreaJMO	:= JMO->(GETAREA())
				execBlock("GAC230A1",.F.,.F.,{nOpc,aAreaJMO})
				RestArea(aAreaJMO)
			endif
			
			//GRAVANDO DADOS DO CLIENTE
			dbSelectArea("SA1")
			SA1->(dbSetOrder(1))
			lSeekSA1 := !(SA1->(dbSeek(xFilial("SA1")+JMO->JMO_CLIENT+JMO->JMO_LOJA)))
			RecLock( "SA1", lSeekSA1 )
			if lSeekSA1
				SA1->A1_FILIAL	:= xFilial("SA1")
				SA1->A1_COD		:= JMO->JMO_CLIENT
				SA1->A1_LOJA	:= JMO->JMO_LOJA
			endif
			SA1->A1_NOME	:= SRA->RA_NOME
			SA1->A1_NREDUZ	:= SRA->RA_NOME
			SA1->A1_END		:= SRA->RA_ENDEREC
			SA1->A1_MUN		:= SRA->RA_MUNICIP
			SA1->A1_EST		:= SRA->RA_ESTADO
			SA1->(MsUnlock())
			
			
			if existBlock('GAC230A2')
				aAreaSA1		:= SA1->(GETAREA())
				execBlock("GAC230A2",.F.,.F.,{nOpc,aAreaSA1})
				RestArea(aAreaSA1)
			endif
			
			//GRAVANDO DADOS DO PORTAL
			dbSelectArea("AI3")
			AI3->(dbSetOrder(1))
			lSeekAI3 := !(AI3->(dbSeek(xFilial("AI3")+JMO->JMO_CODUSU)))
			
			RecLock( "AI3", lSeekAI3 )
			if lSeekAI3
				AI3->AI3_FILIAL := xFilial("AI3")
				AI3->AI3_CODUSU := JMO->JMO_CODUSU
				AI3->AI3_NOME   := SRA->RA_NOME
				AI3->AI3_ADMIN	:= "2"
				AI3->AI3_LOGIN  := SRA->RA_MAT	//Login do usuario
				AI3->AI3_PSW	:= SRA->RA_SENHA 	//Senha do usuario, gerado a primeira vez automaticamente pelo sistema
				AI3->(MsUnlock())
			endif
		
					
			if existBlock('GAC230A3')
				aAreaAI3		:= AI3->(GETAREA())
				execBlock("GAC230A3",.F.,.F.,{nOpc,aAreaAI3})
				RestArea(aAreaAI3)
			endif
			
			//Se o WB do Gestão de Acervos já estiver configurado o mesmo será habilitado como direito do usuário
			dbSelectArea("AI7")
			AI7->(dbSetOrder(1))
			lSeekAI7 := AI7->(dbSeek( xFilial("AI7") + "SIGAGAC" ))
			If lSeekAI7
				dbSelectArea("AI6")
				AI6->(dbSetOrder(1))
				lSeekAI6 := !(AI6->(DbSeek(xFilial("AI6")+JMO->JMO_CODUSU)))
				RecLock( "AI6" , lSeekAI6 )
				if lSeekAI6
					AI6_FILIAL := xFilial("AI6")
					AI6_CODUSU := JMO->JMO_CODUSU
				endif
				AI6_WEBSRV := "SIGAGAC"
				AI6->(MsUnlock())
				
				
				if existBlock('GAC230A4')
					aAreaAI6 := AI6->(GETAREA())
					execBlock("GAC230A4",.F.,.F.,{nOpc,aAreaAI6})
					RestArea(aAreaAI6)
				endif
				
				dbSelectArea("AI4")
				AI4->(dbSetOrder(1))
				lSeekAI4 := !(AI4->(DbSeek(xFilial("AI4")+JMO->JMO_CODUSU+JMO->JMO_CLIENT+JMO->JMO_LOJA)))
				RecLock( "AI4" , lSeekAI4 )
				if lSeekAI4
					AI4_FILIAL := xFilial("AI4")
					AI4_CODUSU		:= JMO->JMO_CODUSU
					AI4_CODCLI		:= JMO->JMO_CLIENT
					AI4_LOJCLI		:= JMO->JMO_LOJA
				endif
				AI4->(MsUnlock())
				
				if existBlock('GAC230A5')
					aAreaAI4		:= AI4->(GETAREA())
					execBlock("GAC230A5",.F.,.F.,{nOpc,aAreaAI4})
					RestArea(aAreaAI4)
				endif
			EndIf
			
		End Transaction
		SRA->(dbskip())
	endDo
endif
  
return()
