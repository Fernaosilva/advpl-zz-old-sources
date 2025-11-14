#INCLUDE "Acaa490.ch"    
#INCLUDE "Protheus.ch"
#Include "Fileio.ch"
                 

/*эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFun┤└o    Ё Acaa490  Ё Autor Ё Marcos Cesar          Ё Data Ё 26/01/02 Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤└o Ё Transforma o candidato em um Aluno Provisorio.             Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁObjetivos Ё Essa rotina transforma os candidatos aprovados no Processo Ё╠╠
╠╠Ё          Ё Seletivo em Alunos Provisorios.                            Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁSintaxe   Ё Acaa490()                                                  Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁUso       Ё Modulo Academico (Sigage)                                  Ё╠╠
╠╠цддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё         ATUALIZACOES SOFRIDAS DESDE A CONSTRU─AO INICIAL.             Ё╠╠
╠╠цддддддддддддбддддддддбддддддбдддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁProgramador Ё Data   Ё BOPS Ё  Motivo da Alteracao                     Ё╠╠
╠╠цддддддддддддеддддддддеддддддедддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁFernando A. Ё25/07/07Ё102641ЁAlteraГЦo feita para tratar a gravaГЦo de Ё╠╠
╠╠Ё            Ё        Ё      Ёsubturmas na rotina aluno Provisorio.     Ё╠╠
╠╠цддддддддддддеддддддддеддддддедддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁCesarBianchi|03/10/08|151907|Removido o parametro Gera Tit. Matricula. Ё╠╠
╠╠Ё            Ё        |      |Controle passou a ser o definido em       Ё╠╠
╠╠Ё            Ё        |      |JAR_COBMAT do curso em matricula          Ё╠╠
╠╠цддддддддддддеддддддддеддддддедддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠юддддддддддддаддддддддаддддддадддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ*/
Function Acaa490()
Local dDataProva := Ctod("  /  /  ")
Local cFase      := ""
Local nOpca      := 0
Local oDlg
    
Private lBolsaVersao := JA1->( FieldPos("JA1_VERBOL" )) > 0
Private lJAV_FORMA   := JAV->( FieldPos( "JAV_FORMA" )) > 0
Private lJA2_FORING  := JA2->( FieldPos( "JA2_FORING")) > 0
Private lExistJI3 	:= TCCanOpen(RetSqlName("JI3"))
Private lExistJI6 	:= TCCanOpen(RetSqlName("JI6"))
Private lSubTur      := JBL->(FieldPos("JBL_SUBTUR")) > 0 .AND. JBE->(FieldPos("JBE_SUBTUR")) > 0 .AND. JC7->(FieldPos("JC7_SUBTUR")) > 0//verifica se existe o campo SUBTURMA 

Private cCodPro  := ""
Private cInscDe  := ""
Private cInscAte := ""
Private cCodCha  := ""
Private cMatric  := ""
Private nGeraTit := 0

Static lACMSTUR := GetNewPar("MV_ACMSTUR", "2") == "1" //Permite matricular o aluno sem vinculo de turma
Static lACMSCF  := GetNewPar("MV_ACMSCF" , "2") == "1" //Permite matricular o aluno sem que tenha calendario financeiro cadastrado para o curso
Static lACMSVAG := GetNewPar("MV_ACMSVAG", "2") == "1" //Permite matricular o aluno em turmas sem vaga

//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//ЁRealiza a Validacao da chave de acesso ao modulo do GE na versao 11Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
ACAA999()


//зддддддддддддддддддддддддддддддддддддддд©
//ЁRealiza o ajuste do dicionario de dadosЁ
//юддддддддддддддддддддддддддддддддддддддды
AjustaSX()
        
//зддддддддддддддддддддддддддддддд©
//ЁMonta a interface com o usuarioЁ
//юддддддддддддддддддддддддддддддды
DEFINE MSDIALOG oDlg TITLE OemtoAnsi(STR0001) FROM 165,145 TO 315,550 PIXEL OF oMainWnd  // Geracao de Alunos Provisorios
@ 10,10 SAY Oemtoansi(STR0002) SIZE 200, 07 OF oDlg PIXEL  // Essa rotina verifica os candidatos aprovados no Processo Seletivo,
@ 20,10 SAY Oemtoansi(STR0003) SIZE 200, 07 OF oDlg PIXEL  // transformando-os em alunos provisorios e gravando-os como clientes.
DEFINE SBUTTON FROM 60,109 TYPE 1 ACTION (nOpca := Iif(Pergunte("AC490B",.T.), 1, 0), oDlg:End()) ENABLE OF oDlg
DEFINE SBUTTON FROM 60,140 TYPE 2 ACTION oDlg:End() ENABLE OF oDlg
ACTIVATE MSDIALOG oDlg CENTERED

If nOpca == 1
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//ЁGrava o conteudo das variaveis MV_PAR para as variaeis privateЁ
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	cCodPro  := mv_par01
	cInscDe  := mv_par02
	cInscAte := mv_par03
	cCodCha  := mv_par04
	cMatric  := mv_par05
		
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Pesquisa o Cadastro de Processo Seletivo (JA6).              Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	dbSelectArea("JA6")
	JA6->(dbSetOrder(1))
	JA6->(dbSeek(xFilial('JA6') + cCodPro))
	
	//здддддддддддддддддддддддддддддд©
	//ЁVerifica o cod. do Ps digitadoЁ
	//юдддддддддддддддддддддддддддддды	
	If JA6->(!Found())
		Help("1"," ","ACAA490_01")	//Processo Seletivo nao cadastrado.
		Return Nil
	EndIf
	
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Pesquisa o Cadastro de Processo Seletivo x Fases (JAI).      Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	dbSelectArea("JAI")
	JAI->(dbSetOrder(1))
	If JAI->(dbSeek(xFilial('JAI') + cCodPro))
		dDataProva := JAI->JAI_DTNOR
		cFase      := JAI->JAI_FASE	
	Endif

	//здддддддддддддддддддддд©
	//ЁInicia o processamentoЁ
	//юдддддддддддддддддддддды	
	Processa( { |lEnd| A490Proc(dDataProva,cFase) }, OemToAnsi(STR0001))  // "Geracao de Alunos Provisorios"
	
EndIf

Return Nil

/*эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFun┤┘o    Ё A490Proc Ё Autor Ё Marcos Cesar          Ё Data Ё 27/01/02 Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤ao Ё Dispara o processamento da Efetivacao dos Candidatos.      Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁSintaxe   Ё Processa( { |lEnd| A490Proc() })                           Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁParametrosЁ                                                            Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁRetorno   Ё                                                            Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁUso       Ё Acaa490                                                    Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ*/
Function A490Proc(dDataProva,cFase)
Local cCurso         := ""
Local cQuery		 := ""
Local cNatureza      := &(GetMv("MV_ACNATMT"))
Local cChave         := ""

Local cPath    		:= GetMv("MV_RELT")
Local cNomeArq 		:= "Ac490Log"
Local cExtArq  		:= ".##R"
Local cArquivo 		:= cPath + cNomeArq + cExtArq
Local nA	   		:= 0

Private lMsHelpAuto := .T.
Private lMsErroAuto := .F.
Private lLog        := .F.

CursorWait()

//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Verifica se existe a Natureza informada no parametro.       Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
dbSelectArea("SED")
SED->(dbSetOrder(1))
MsSeek(xFilial('SED') + cNatureza)

If !Found()
	AcaLog(cArquivo, STR0016 + cNatureza + STR0017) // "A Natureza " | " nao esta cadastrada. Verifique o parametro MV_ACNATMT ou o Cadastro de Naturezas."
Else
	//здддддддддддддддддддддддддддддддддддддддддд©
	//ЁDefine o tamanho da regua de processamentoЁ
	//юдддддддддддддддддддддддддддддддддддддддддды	
	cQuery := "SELECT COUNT(JA1.JA1_CODINS) TOTCAN FROM "
	cQuery += RetSQLName("JA1")+" JA1 "
	cQuery += "WHERE  JA1.JA1_FILIAL = '" + xFilial("JA1") + "' "
	cQuery += "   AND JA1.JA1_PROSEL = '" + cCodPro + "' "
	cQuery += "   AND JA1.JA1_STATUS = '01' "
	cQuery += "   AND JA1.JA1_TIPO = '2' " 
	cQuery += "   AND JA1.D_E_L_E_T_ = ' ' "
	cQuery := ChangeQuery(cQuery)
	iif(Select('SQL')>0,SQL->(dbCloseArea()),Nil)
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery), "SQL", .F., .T. )
	ProcRegua( SQL->TOTCAN )                           
	iif(Select('SQL')>0,SQL->(dbCloseArea()),Nil)
    
	//здддддддддддддддддддддддддддддддддддддддддддд©
	//ЁSeleciona os alunos aprovados e a matricularЁ
	//юдддддддддддддддддддддддддддддддддддддддддддды
	cQuery := "SELECT JA1.JA1_CODINS CODCAN, JA1.JA1_NOME NOME, JAV.JAV_CODCUR CODCUR, JAV.JAV_CODFAS FASE FROM "	
	cQuery += retsqlname('JA1') + " JA1, " + retsqlname('JAV') + " JAV, " + retsqlname('JAX') + " JAX "
	cQuery += " WHERE JA1.JA1_FILIAL = '" + xFilial('JA1') + "'"
	cQuery += " 	AND JAV.JAV_FILIAL = '" + xFilial('JAV') + "'"
	cQuery += " 	AND JAX.JAX_FILIAL = '" + xFilial('JAX') + "'"
	cQuery += " 	AND JAV.JAV_CODPRO = '" + cCodPro + "'"
	cQuery += " 	AND JAV.JAV_CODCAN = JA1.JA1_CODINS "
	cQuery += " 	AND JAV.JAV_CODCUR = JAX.JAX_CODCUR "
	cQuery += " 	AND JAV.JAV_CHAMAD = '" + cCodCha + "'"
	cQuery += " 	AND JAX.JAX_CODCAN = JAV.JAV_CODCAN " 
	cQuery += " 	AND JAX.JAX_STATUS = '01' "
	cQuery += " 	AND JA1.JA1_STATUS = '01' "
	cQuery += " 	AND JA1.JA1_CODINS BETWEEN '" + cInscDe + "' AND '" + cInscAte + "'" 
	cQuery += " 	AND JA1.JA1_TIPO = '2' " 
	cQuery += " 	AND JAV.D_E_L_E_T_ <> '*' " 
	cQuery += " 	AND JAX.D_E_L_E_T_ <> '*' " 
	cQuery += " 	AND JA1.D_E_L_E_T_ <> '*' " 
	cQuery += " ORDER BY JA1.JA1_NOME "
	cQuery := ChangeQuery(cQuery)
	iif(Select('QRY')>0,QRY->(dbCloseArea()),Nil)
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery), "QRY", .F., .F. )
	
	//зддддддддддддддддддддддддддддддддддддддддддддд©
	//ЁRealiza a matricula de cada aluno selecionadoЁ
	//юддддддддддддддддддддддддддддддддддддддддддддды	
	While QRY->(!Eof())
		
		//зддддддддддддддддддддд©
		//ЁMatricula o candidatoЁ
		//юддддддддддддддддддддды
		nGeraTit := AC490MatCu(QRY->CODCUR)
		        
		JA7->(dbSetorder(1))
		if JA7->(dbSeek(xFilial('JA7')+cCodPro+QRY->CODCUR)) .and. JA7->JA7_VAGLIV > 0
		
			if A490AluProv(cArquivo, QRY->CODCUR, cNatureza, QRY->FASE, dDataProva, nGeraTit, cMatric,cCodPro,QRY->CODCAN)		    
				//зддддддддддддддддддддд©
				//ЁSubtrai 1 vaga da JA7Ё
				//юддддддддддддддддддддды
				dbSelectArea('JA7') 
				JA7->(dbSetorder(1))
				if JA7->(dbSeek(xFilial('JA7')+cCodPro+QRY->CODCUR))
					RecLock('JA7',.F.)
					JA7->JA7_VAGLIV --
					JA7->JA7_VAGPRE ++
					JA7->(msUnlock()) 
				endif
			endif
		endIf
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//ЁIncrementa a regua de processamento e vai para proximo candidatoЁ
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды		
		IncProc(STR0039 + substr(alltrim(JA1->JA1_NOME),1,16) + "...")
		QRY->(dbSkip())
	EndDo                                        
	iif(Select('QRY')>0,QRY->(dbCloseArea()),Nil)
EndIf                                        

//здддддддддддддддддддддддддддддддддддддддд©
//Ё Mostra o arquivo de Log.               Ё
//юдддддддддддддддддддддддддддддддддддддддды
If lLog
	If MsgYesNo(STR0006)  //"Visualiza o Arquivo de Log ?"
		OurSpool(cNomeArq)
	Endif
Endif
      
CursorArrow()

Return Nil

/*эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддддддбдддддддбдддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFun┤┘o    Ё A490ExcDados Ё Autor Ё Marcos Cesar      Ё Data Ё 15/04/02 Ё╠╠
╠╠цддддддддддеддддддддддддддадддддддадддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤ao Ё Exclui o candidato do Cadastro de Clientes e Alunos, e o   Ё╠╠
╠╠Ё          Ё titulo a receber, caso exista alguma inconsistencia.       Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁSintaxe   Ё A490ExcDados(ExpC1)                                        Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁParametrosЁ ExpC1 : Numero do Titulo a Receber                         Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁRetorno   Ё                                                            Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁUso       Ё Acaa490                                                    Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ*/
Function A490ExcDados()

//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Exclui o registro no Arquivo JA2 (Alunos).                  Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
dbSelectArea("JA2")

If ExistBlock("ACAtAlu1")
	U_ACAtAlu1("JA2")
EndIf

JA2->( RecLock("JA2", .F.) )
JA2->( dbDelete() )
JA2->( MsUnLock() )

If ExistBlock("ACAtAlu2")
	U_ACAtAlu2("JA2")
EndIf

//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Exclui o registro no Arquivo SA1 (Clientes).                Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
dbSelectArea("SA1")
SA1->( RecLock("SA1", .F.) )
SA1->( dbDelete() )
SA1->( MsUnLock() )

Return Nil

/*эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддддддбдддддддбдддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFun┤┘o    Ё A490AluProv  Ё Autor Ё Marcos Cesar      Ё Data Ё 31/01/03 Ё╠╠
╠╠цддддддддддеддддддддддддддадддддддадддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤ao Ё Transforma o candidato aprovado em aluno provisorio.       Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁSintaxe   Ё A490AluProv(ExpC1,ExpC2,ExpC3,ExpC4,ExpD1,ExpN1)           Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁParametrosЁ ExpC1 : Nome do arquivo de log.                            Ё╠╠
╠╠Ё          Ё ExpC2 : Codigo do Curso Vigente.                           Ё╠╠
╠╠Ё          Ё ExpC3 : Codigo da Natureza.                                Ё╠╠
╠╠Ё          Ё ExpC4 : Fase do Processo Seletivo.                         Ё╠╠
╠╠Ё          Ё ExpD1 : Data da prova.                                     Ё╠╠
╠╠Ё          Ё ExpN1 : Indica se gera titulo (1) ou nao (2).              Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁRetorno   Ё                                                            Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁUso       Ё Acaa490                                                    Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ*/
Function A490AluProv(cArquivo, cCurso, cNatureza, cFase, dDataProva, nGeraTitulo, cMatricula,cProcSel,cCodCan)
Local aDiscProc      := {}
Local aTitulo        := {}
Local cCodFinanceiro := ""
Local cJCCParcel     := ""
Local cNumRA         := ""
Local cCliente       := ""
Local cTextoDisc     := ""
Local cLoja          := "01"
Local cHabilitacao   := Space(TamSX3("JAR_HABILI")[1])
Local lRet           := .T.
Local lErroJB5       := .T.
Local lErroJCC       := .F.
Local lErroJBL       := .F.
Local lSemTurma      := .T.
Local lDispensado    := .F.
Local lAcaConfRA     := ExistBlock("AcaConfRA")
Local lAC490VLD		 := ExistBlock("AC490VLD") // VariАvel lСgica para verificar se existe o ponto de entrada
Local aAC490VLD		 := {} // Array de retorno do ponto de entrada, posiГЦo [1]-JA2_NumRa, [2]-A1_Cod (Cliente).
Local nA             := 0
Local nElem          := 0
Local nJBERecno      := 0     
Local nPos           := 0
Local nNota          := 0
Local nSaveSX8
Local cForIng        := ""
Local cTurma 		 := ""
Local lTemVaga		 := .F.
Local cMsg			 := ""
Local lRecalcVaga	 := .T.
Local lUsaCliente 	 := GetNewPar("MV_ACUSACL", .F.)  
Local cSubTur		 :=""
Local lProcSub		 := GetNewPar("MV_ACALMAN", .F.) 
Local nRecno         := 0
Local cTipoFin		 := '1'	//Armazena o tipo financeiro do curso (1 = Calend Financeiro, 2 = Formas de Pagamento
Local lNaoCicl       := .F.
Local cQuery 		 := ''
Local cAnoLet		 := ''
Local cPerLet		 := ''
Local lExistJI3	   	:= TCCanOpen(RetSqlName("JI3"))
Local lExistJI6 	:= TCCanOpen(RetSqlName("JI6"))
Default cCodCan      := ''

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//ЁSe possuir cCodCan, posiciona na JA1, do contrario, JA1 ja esta posicionada.Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
if !Empty(cCodCan)
 	dbSelectArea('JA1')
 	JA1->(dbSetOrder(1))
 	JA1->(dbSeek(xFilial('JAI')+cCodCan))
Endif


//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд■
//ЁBusca no cabeГalho do Processo Seletivo Ano Letivo e Periodo Letivo Ё
//Ёpara serem usados na query designando em qual Periodo Letivo        Ё
//Ёo aluno deve ser matriculado no caso de curso NЦo - Ciclico         Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд■
dbSelectArea("JA6")
JA6->(dbSetOrder(1))
JA6->(dbSeek(xFilial('JA6') + cProcSel))
cAnoLet := JA6->JA6_ANOLET 
cPerLet := JA6->JA6_PERLET


//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Verifica se ja foi gerado como um aluno provisorio.         Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
dbSelectArea("JA2")
JA2->(dbSetOrder(4))
JA2->(dbSeek(xFilial('JA2') + JA1->JA1_CODINS))

If Found()
	lRet := .F.
	AcaLog(cArquivo, STR0037 + alltrim(JA1->JA1_CODINS) + STR0038) // "O candidato " | " ja se encontra matriculado no cadastro de alunos JA2."
Else
	//зддддддддддддддддддддддддддддд©
	//ЁControle de Curso Nao-CiclicoЁ
	//юддддддддддддддддддддддддддддды
	dbSelectArea('JAH')
	JAH->(dbSetOrder(1))
	JAH->(dbSeek(xFilial('JAR') + cCurso))
    if JAH->(FieldPos('JAH_MANCIC')) > 0 .and. alltrim(JAH->JAH_MANCIC) == '1'
	   lNaoCicl := .T.
    endif

	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Pesquisa o Arquivo JAR (Itens de Curso x Periodo Letivo).   Ё
	//Ё Considera os casos de Cursos Nao_Ciclicos, posicionando no  Ё
	//Ё Periodo Atual                                               Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	dbSelectArea("JAR")
	if lNaoCicl
        cQuery := "SELECT DISTINCT JAR.JAR_ANOLET ANOLET, JAR.JAR_PERIOD PERIOD FROM " + retsqlname('JAR') + " JAR "
        cQuery += " WHERE JAR.JAR_FILIAL = '" + xFilial('JAR') + "' "
        cQuery += " AND JAR.JAR_CODCUR = '" + alltrim(cCurso) + "' "
        cQuery += " AND JAR.JAR_ANOLET = '" + alltrim(cAnoLet) + "' " 
        cQuery += " AND JAR.JAR_PERIOD = '" + alltrim(cPerLet)+ "' " 
        cQuery += " AND JAR.D_E_L_E_T_ <> '*' " 
        cQuery := ChangeQuery(cQuery)
        iif(Select('QRYT')>0,QRYT->(dbCloseArea()),Nil)
        dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), 'QRYT', .F., .F. )
        
        //Caso a query retorne o periodo corretamente.
        if !Empty(alltrim(QRYT->ANOLET)+alltrim(QRYT->PERIOD))
	        JAR->(dbSetOrder(2))
	        JAR->(dbSeek(xFilial('JAR')+QRYT->ANOLET+QRYT->PERIOD+cCurso))
        else
        	JAR->(dbSetOrder(1))
			JAR->(dbSeek(xFilial('JAR') + cCurso))
			AcaLog(cArquivo,'NЦo localizou perido ativo para o curso nao-ciclico: '+ alltrim(cCurso))
        endif
        QRYT->(dbCloseArea())    
	else
		JAR->(dbSetOrder(1))
		JAR->(dbSeek(xFilial('JAR') + cCurso))	
	endif

	cHabilitacao := alltrim(JAR->JAR_HABILI)	
	
	If !JAR->(Found())
		AcaLog(cArquivo, STR0007 + cCurso + STR0008) // "O curso vigente " | " nao tem Periodo Letivo cadastrado."
		Return .F.
	EndIf
	
	If Posicione("JAH",1,xFilial("JAH")+cCurso, "JAH_VALOR") == "1"
		
		//Verifica o tipo financeiro do curso ('1' = Calendario Financeiro / '2' Formas de Pagamento
		if JAH->(FieldPos('JAH_TPPARC')) > 0 .AND. !empty(alltrim(JAH->JAH_TPPARC))
			cTipoFin := alltrim(JAH->JAH_TPPARC)
		endif
		 
		if cTipoFin == '1'
			//Pesquisa o Arquivo JB5 (Calendario Financeiro)
			dbSelectArea("JB5")
			JB5->(dbSetOrder(1))
			JB5->(dbSeek(xFilial('JB5') + cCurso + JAR->JAR_PERLET + JAR->JAR_HABILI + "01"))
			
			If !Found()
				if !lACMSCF
					AcaLog(cArquivo, STR0009 + cCurso) // "Nao existem dados financeiros cadastrados para o curso vigente "
				else
					cMsg := STR0009 + cCurso + "." //"Nao existem dados financeiros cadastrados para o curso vigente "###"."
				endif
				
			ElseIf Empty(JB5->JB5_VALOR)
				if !lACMSCF
					AcaLog(cArquivo, STR0011 + cCurso + STR0013) // "O curso vigente " | " esta com o valor zerado."
				else
					cMsg := STR0011 + cCurso + STR0013 // "O curso vigente " | " esta com o valor zerado."
				endif
				
			ElseIf Empty(JB5->JB5_CODFIN)
				if !lACMSCF			
					AcaLog(cArquivo, STR0018 + cCurso) // "Nao existe Calendario Financeiro cadastrado para o Curso Vigente "
				else
					cMsg := STR0018 + cCurso + "." // "Nao existe Calendario Financeiro cadastrado para o Curso Vigente "###"."
				endif
			Else
				lErroJB5 := .F.
			EndIf
			
			If lErroJB5 .and. !lACMSCF
				Return .F.
			Else
				cCodFinanceiro := Iif(!Empty(JA6->JA6_CODFIN), JA6->JA6_CODFIN, JB5->JB5_CODFIN)
			EndIf
			
			//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Pesquisa o Header do Calendario Financeiro.                 Ё
			//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			dbSelectArea("JCC")
			JCC->(dbSetOrder(4))
			JCC->(dbSeek(xFilial('JCC') + cCodFinanceiro))
		
			If Found()
				cJCCParcel := JCC->JCC_PARCEL
				
				While JCC->JCC_FILIAL == xFilial('JCC') .And. JCC->JCC_CODFIN == cCodFinanceiro .And. !Eof()
					If JCC->JCC_PARCEL <> cJCCParcel
						Exit
					EndIf
					
					//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					//Ё Verifica se a data de vencimento da parcela e menor que a   Ё
					//Ё data base do sistema.                                       Ё
					//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
					If JCC->JCC_DATA < dDataBase .and. GetMV("MV_ACTVENC") <> "1"
						
						if !lACMSCF
							AcaLog(cArquivo, STR0014 + JCC->JCC_CODFIN + STR0015) // "A data de vencimento do Calendario Financeiro " | " esta menor que a data base do sistema."
							lErroJCC := .T.
						else
							cMsg := STR0014 + JCC->JCC_CODFIN + STR0015 // "A data de vencimento do Calendario Financeiro " | " esta menor que a data base do sistema."
						endif
						
						Exit
					EndIf
					
					dbSelectArea("JCC")
					dbSkip()
				EndDo
			Else
				if !lACMSCF
					AcaLog(cArquivo, STR0010 + Iif(!Empty(JA6->JA6_CODFIN), JA6->JA6_CODFIN, JB5->JB5_CODFIN) + STR0012) // "O Calendario Financeiro " | "nao esta cadastrado. "
					lErroJCC := .T.
				else
					cMsg += STR0010 + Iif(!Empty(JA6->JA6_CODFIN), JA6->JA6_CODFIN, ALLTRIM(JB5->JB5_CODFIN)) + STR0012 // "O Calendario Financeiro " | "nao esta cadastrado. "
				endif
			EndIf
			
			If lErroJCC
				Return .F.
			EndIf
	    Endif	                                          
	EndIf        
	
	
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//ЁPonto de entrada criado para validar se o candidato jА existeЁ
	//Ёno cadastro de Aluno e de Clientes.							Ё
	//ЁCriado por: Cristiane T. Silva - Siga 6393        		    Ё
	//ЁData:  14/03/2007                                    		Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды

	cNumRa := " "
	cCliente := " "
	
	If lAC490VLD 
		aAC490VLD :=ExecBlock( "AC490Vld", .F., .F., { JA1-> JA1_CPF } )
		If !Empty (aAC490VLD)
			cNumRa   := aAC490VLD[1][1]
			cCliente := aAC490VLD[1][2]
		Endif
	EndIf
	
	If Empty (cNumRa) .Or. Empty (cCliente)
		JA2->( dbSetOrder(1) )
		nSaveSX8 := GetSX8Len()
		cNumRA := CriaVar("JA2_NUMRA")                 	
		if Empty( cNumRA ) .or. JA2->( dbSeek(xFilial("JA2") + cNumRA) )
			nSaveSX8 := GetSX8Len()
			cNumRA := GetSXENum("JA2","JA2_NUMRA")
			While (GetSX8Len() > nSaveSX8)
				ConfirmSX8()
			End
			
			While JA2->( dbSeek(xFilial("JA2") + cNumRA) )
				nSaveSX8 := GetSX8Len()
				cNumRA := GetSXENum("JA2","JA2_NUMRA")
				While (GetSX8Len() > nSaveSX8)
					ConfirmSX8()
				End
			End
		EndIf
	
		While (GetSX8Len() > nSaveSX8)
			ConfirmSX8()
		End                                             
		
		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Obtem um Codigo de Cliente para o aluno provisorio.         Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		dbSelectArea("SA1")
		SA1->( dbSetOrder(3) )	 
	
		if lUsaCliente .and. SA1->(dbSeek(xFilial('SA1') + JA1->JA1_CPF ))
		    If SA1->A1_NUMRA == cNUMRA
				cCliente := SA1->A1_COD
			Else
				SA1->( dbSetOrder(1) )
				cCliente := GetSXENum("SA1","A1_COD")
				SA1->(dbSeek(xFilial('SA1') + cCliente))
				If Found()
					While .T.
						cCliente := Soma1(cCliente, Len(SA1->A1_COD))
						SA1->(dbSeek(xFilial('SA1') + cCliente ))
					
						If !Found()
							Exit
						EndIf
					EndDo
				EndIf
			EndIf
		else
			SA1->( dbSetOrder(1) )
			nSaveSX8 := GetSX8Len()
			cCliente := GetSXENum("SA1","A1_COD")
	
			While (GetSX8Len() > nSaveSX8)
				ConfirmSX8()
			End
		
			While SA1->( dbSeek(xFilial("SA1") + cCliente) )
				nSaveSX8 := GetSX8Len()
				cCliente := GetSXENum("SA1","A1_COD")
				While (GetSX8Len() > nSaveSX8)
					ConfirmSX8()
				End
			End
		endif
    endif 
    
	If lAcaConfRA
		M->JA2_NUMRA := cNumRA
		ExecBlock("AcaConfRA",.F.,.F.,.T.)
	EndIf

	If lJAV_FORMA
		if JA6->JA6_TIPO == "006"
			cForIng := "7"
		Else 
			if JAV->JAV_FORMA == "1"
				cForIng := "1"  //Processo Seletivo
			Elseif JAV->JAV_FORMA == "2"
				cForIng := "2"  //ENEM
			ElseIf JAV->JAV_FORMA == "3"
				cForIng := "6"
			EndIf
		Endif
		nPOs  := JAV->JAV_POSICA
		nNota := JAV->JAV_PONTUA 
	Endif
	
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Grava o aluno provisorio no Cadastro de Clientes.           Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	dbSelectArea("SA1")
	SA1->( dbSetOrder(1) )	 
	If SA1->(dbSeek(xFilial("SA1")+cCliente+"01") )
		RecLock("SA1", .F.)
	else
		RecLock("SA1", .T.)
	endif	                       

	SA1->A1_FILIAL  := xFilial("SA1")
	SA1->A1_COD     := cCliente
	SA1->A1_LOJA    := "01"
	SA1->A1_NOME    := JA1->JA1_NOME
	SA1->A1_PESSOA  := "F"
	SA1->A1_NREDUZ  := JA1->JA1_NOME
	SA1->A1_TIPO    := "F"
	SA1->A1_END     := Alltrim( JA1->JA1_END )+if( !Empty( JA1->JA1_NUMERO ), ", "+Alltrim( JA1->JA1_NUMERO ), "" )
	SA1->A1_MUN     := JA1->JA1_CIDADE
	SA1->A1_EST     := JA1->JA1_ESTADO
	SA1->A1_BAIRRO  := JA1->JA1_BAIRRO
	SA1->A1_CEP     := JA1->JA1_CEP
	SA1->A1_TEL     := JA1->JA1_FRESID
	SA1->A1_CGC     := JA1->JA1_CPF
	SA1->A1_ENDCOB  := Alltrim( JA1->JA1_END )+if( !Empty( JA1->JA1_NUMERO ), ", "+Alltrim( JA1->JA1_NUMERO ), "" )
	SA1->A1_BAIRROC := JA1->JA1_BAIRRO
	SA1->A1_MUNC    := JA1->JA1_CIDADE
	SA1->A1_ESTC    := JA1->JA1_ESTADO
	SA1->A1_CEPC    := JA1->JA1_CEP
	SA1->A1_RG      := JA1->JA1_RG
	SA1->A1_EMAIL   := JA1->JA1_EMAIL
	SA1->A1_NATUREZ := cNatureza
	SA1->A1_NUMRA   := cNumRA
	
	SA1->( MsUnLock() )
	
	dbSelectArea("JB4")	// CANDIDATOS X NOTAS P.S.
	JB4->(dbSetOrder(1))		// P.S. + Fase+Candidato+Curso
	JB4->(dbSeek(xFilial("JB4") + JA1->JA1_PROSEL + cFase + JA1->JA1_CODINS + cCurso))
	
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Monta texto a ser gravado no campo memo referente a disciplina do P.S. Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	While xFilial("JB4")+JB4->JB4_PROCES+JB4->JB4_FASE+JB4->JB4_CODCAN+JB4->JB4_CODCUR == xFilial("JB4")+JA1->JA1_PROSEL+cFase+JA1->JA1_CODINS+cCurso
		If ! Empty(cTextoDisc)
			cTextoDisc += ", "
		EndIF
		cTextoDisc += AllTrim(Posicione("JAE",1,xFilial("JAE")+JB4->JB4_CODDIS,"JAE_DESC"))+STR0026+LTrim(Transform(JB4->JB4_PONTUA,"@E 99,999.99"))
		
		dbSkip()
	EndDo
	If ! Empty(cTextoDisc)
		cTextoDisc += "."
	EndIF
	
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Grava o candidato como um aluno provisorio.                 Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	dbSelectArea("JA2")
	JA2->( dbSetOrder(1) )	 
	If JA2->(dbSeek(xFilial("JA2")+cNumRa))
		RecLock("JA2", .F.)
	else
		RecLock("JA2", .T.)
	endif	                       
	
	JA2->JA2_FILIAL := xFilial('JA2')
	JA2->JA2_NUMRA  := cNumRA
	JA2->JA2_CODINS := JA1->JA1_CODINS
	JA2->JA2_PROSEL := JA1->JA1_PROSEL
	JA2->JA2_NOME   := JA1->JA1_NOME
	JA2->JA2_CEP    := JA1->JA1_CEP
	JA2->JA2_END    := JA1->JA1_END
	JA2->JA2_NUMEND := JA1->JA1_NUMERO
	JA2->JA2_COMPLE := JA1->JA1_COMPLE
	JA2->JA2_BAIRRO := JA1->JA1_BAIRRO
	JA2->JA2_CIDADE := JA1->JA1_CIDADE
	JA2->JA2_EST    := JA1->JA1_ESTADO
	JA2->JA2_FRESID := JA1->JA1_FRESID
	JA2->JA2_FCELUL := JA1->JA1_FCELUL
	JA2->JA2_EMAIL  := JA1->JA1_EMAIL
	JA2->JA2_DTNASC := JA1->JA1_DTNASC
	JA2->JA2_NATURA := JA1->JA1_NATURA
	JA2->JA2_NACION := JA1->JA1_NACION
	JA2->JA2_SEXO   := JA1->JA1_SEXO
	if cTipoFin == '1'
		JA2->JA2_STATUS := if(AC490Pre(cCurso), "2", "1" ) 
	else 
		JA2->JA2_STATUS := iif(alltrim(JAR->JAR_COBMAT) == '1','2','1')   //Se Tipo for calendario financeiro e cobra matricula, entao status eh 2 
	endif
	JA2->JA2_DATA   := dDataBase
	JA2->JA2_CPF    := JA1->JA1_CPF
	JA2->JA2_TIPCPF := JA1->JA1_TIPCPF
	JA2->JA2_RG     := JA1->JA1_RG
	JA2->JA2_TITULO := JA1->JA1_TITELE
	JA2->JA2_ENDCOB := JA1->JA1_END
	JA2->JA2_NUMCOB := JA1->JA1_NUMERO
	JA2->JA2_BAICOB := JA1->JA1_BAIRRO
	JA2->JA2_COMCOB := JA1->JA1_COMPLE
	JA2->JA2_ESTCOB := JA1->JA1_ESTADO
	JA2->JA2_CIDCOB := JA1->JA1_CIDADE
	JA2->JA2_CEPCOB := JA1->JA1_CEP
	JA2->JA2_CLIENT := cCliente
	JA2->JA2_LOJA   := cLoja
	JA2->JA2_PROFIS := JA1->JA1_PROFIS
	JA2->JA2_NUMPRF := JA1->JA1_NUMPRF
	JA2->JA2_COMPRF := JA1->JA1_COMPRF
	JA2->JA2_CEPPRF := JA1->JA1_CEPPRF
	JA2->JA2_ENDPRF := JA1->JA1_ENDPRF
	JA2->JA2_BAIPRF := JA1->JA1_BAIPRF
	JA2->JA2_CIDPRF := JA1->JA1_CIDPRF
	JA2->JA2_ESTPRF := JA1->JA1_ESTPRF
	JA2->JA2_FCOML  := JA1->JA1_FCOML
	JA2->JA2_RAMAL  := JA1->JA1_RAMAL
	JA2->JA2_ENTIDA := JA1->JA1_ENTIDA
	JA2->JA2_CONCLU := JA1->JA1_CONCLU
	JA2->JA2_DTRG   := JA1->JA1_DTRG
	JA2->JA2_ESTRG  := JA1->JA1_ESTRG
	JA2->JA2_ECIVIL := JA1->JA1_ECIVIL
	JA2->JA2_PAI    := JA1->JA1_PAI
	JA2->JA2_MAE    := JA1->JA1_MAE
	JA2->JA2_WPSS   := StrZero(Int(Randomize(0, 10^TamSx3("JA2_WPSS")[1])),TamSx3("JA2_WPSS")[1])
	JA2->JA2_FCONTA := JA1->JA1_FCONTA
	JA2->JA2_NOMCON := JA1->JA1_NOMCON
	JA2->JA2_CIDTIT := JA1->JA1_CIDTIT
	JA2->JA2_ESTTIT := JA1->JA1_ESTTIT
	JA2->JA2_ZONA   := JA1->JA1_ZONA
	JA2->JA2_CMILIT := JA1->JA1_CMILIT
	JA2->JA2_PROCES := JA1->JA1_PROSEL
	JA2->JA2_INSTIT := GetMv("MV_ACCODIN")
	JA2->JA2_DATAPR := Dtoc(dDataProva)
	If lJA2_FORING .AND. !Empty(cForIng)
		JA2->JA2_FORING := cForIng
		JA2->JA2_CLASSF := Alltrim(Str(nPOs))
		JA2->JA2_PONTUA := nNota
	Else
		JA2->JA2_FORING := "1"
		JA2->JA2_CLASSF := AllTrim(Str(Posicione("JAV",1,xFilial("JAV")+JA1->JA1_CODINS+JA1->JA1_PROSEL+cFase+cCurso,"JAV_POSICA")))
		JA2->JA2_PONTUA := Posicione("JAV",1,xFilial("JAV")+JA1->JA1_CODINS+JA1->JA1_PROSEL+cFase+cCurso,"JAV_PONTUA")
	Endif
	JA2->JA2_ALUNOV := JA1->JA1_ALUNOV
	JA2->JA2_TEMPOJ := JAR->JAR_DATA1
	JA2->JA2_VERCAR := CriaVar("JA2_VERCAR")
	JA2->JA2_TIPENS := JA1->JA1_TIPENS

	If lBolsaVersao	
		JA2->JA2_INDICA := JA1->JA1_ALUIND
		JA2->JA2_TIPIND := JA1->JA1_TIPIND
		JA2->JA2_VERBOL := JA1->JA1_VERBOL
		JA2->JA2_PERIND := JA1->JA1_PERIND
	Endif	

	if JA2->( FieldPos( "JA2_TPCAND" ) # 0 .And. FieldPos( "JA2_TIPDEF" ) # 0 )
		JA2->JA2_TPCAND := JA1->JA1_TPCAND
		JA2->JA2_TIPDEF := JA1->JA1_TIPDEF
	endif 	
	
	MSMM(,TamSx3("JA2_DISPRO")[1],,cTextoDisc,1,,,"JA2","JA2_MEMO2")
	
	JA2->( MsUnLock() )
	
	If ExistBlock("ACAtAlu2")
		U_ACAtAlu2("JA2")
	EndIf
	
	
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//ЁAtualiza a tabela JI6 ( Alunos X Componentes x Curso Vigente
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If lExistJI3 .AND. lExistJI6
		dbSelectArea("JI3")
		dbSetOrder(1)
		JI3->(dbSeek(xFilial("JI3") + cCurso ))
		JI6->(dbSetOrder(1)		)
		While !JI3->(Eof()) .And. ALLTRIM(JI3->JI3_FILIAL+JI3->JI3_CODCUR) == ALLTRIM(xFilial("JI3")+cCurso)
			
			JI6->(dbSeek(xFilial("JI6")+cNumrA + cCurso + JI3->JI3_COMP))
			RecLock("JI6", .T.)			
			JI6->JI6_FILIAL := xFilial("JI6")
			JI6->JI6_NUMRA  := cNumRA
			JI6->JI6_CODCUR := cCurso
			JI6->JI6_COMP	:= JI3->JI3_COMP
			JI6->JI6_SITUAC := Iif(JI3->JI3_PERLET== JAR->JAR_PERLET,"1", "A") 	//1-Cursando A-A cursar
			JI6->(MsUnLock())
					
			JI3->(DbSkip())
						
		EndDo
		JI6->( dbCloseArea() )
	Endif
	
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Gera uma reserva de matricula para o aluno.                 Ё
	//Ё Com tratamento para mv_par06 Matricular Alunos (Sim ou Nao) Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If (!lMsErroAuto) .And. cMatricula # 2
		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Verifica se tem vaga. Arquivo JAR (Curriculo x Periodo Letivo).           Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	  	If !AcaVerJAR(cCurso, "01", cHabilitacao, 4)
			
			AcaLog(cArquivo, STR0019 + cCurso) // "Nao existe vaga disponivel para o Curso Vigente "
			
			//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Exclui o registro no Arquivo JA2 (Alunos) e SA1 (Clientes). Ё
			//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			A490ExcDados()
			
			Return .F.
		EndIf
		
		if !lACMSTUR //Verifica se o parametro MV_ACMSTUR, que permite matricular sem turma, nao esta ativo
			//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Pesquisa o Arquivo JBO (Itens de Curso x Salas) p/ alocar o alu-Ё
			//Ё no em uma turma, atraves de uma reserva.                        Ё
			//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			dbSelectArea("JBO")
			JBO->(dbSetOrder(1))
			if JBO->(dbSeek(xFilial('JBO') + JAR->JAR_CODCUR + JAR->JAR_PERLET + JAR->JAR_HABILI))
				
				lSemTurma := .F.
				
				While JBO->JBO_FILIAL == xFilial('JBO')       .And.;
					  JBO->JBO_CODCUR == JAR->JAR_CODCUR .And.;
					  JBO->JBO_PERLET == JAR->JAR_PERLET .And.;
					  JBO->JBO_HABILI == JAR->JAR_HABILI .And. JBO->(!Eof())
					
					//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					//Ё Verifica se existe vaga livre na turma.                         Ё
					//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
					if JBO->JBO_LIVRE > 0
						lTemVaga := .T.
						cTurma := JBO->JBO_TURMA
						Exit
					else
						lTemVaga := .F.
					endif
					
					JBO->( dbSkip() )
				EndDo				

				if !lTemVaga .and. lACMSVAG  //Se tem turma e nao encontrou vaga em nenhuma turma e o parametro MV_ACMSVAG estiver ativo, busca a primeira turma encontrada para alocar o candidato aprovado
					JBO->( dbSeek(xFilial("JBO") + JAR->JAR_CODCUR + JAR->JAR_PERLET + JAR->JAR_HABILI) )
					cTurma := JBO->JBO_TURMA
				elseif !lTemVaga .and. !lACMSVAG
					
					AcaLog(cArquivo, STR0019 + cCurso) // "Nao existe vaga disponivel para o Curso Vigente "
			
					//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					//Ё Exclui o registro no Arquivo JA2 (Alunos) e SA1 (Clientes). Ё
					//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
					A490ExcDados()
					
					Return .F.
				endif
			
			endif
			
			If !lSemTurma
				
				//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Pesquisa o Arquivo JBL (Itens de Grade de Aulas).               Ё
				//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				dbSelectArea("JBL")
				JBL->(dbSetOrder(1))
				JBL->(dbSeek(xFilial('JBL') + JBO->JBO_CODCUR + JBO->JBO_PERLET + JBO->JBO_HABILI + cTurma ))
				
				If !Found()
					AcaLog(cArquivo, STR0021 + cCurso + STR0022 + cTurma + STR0023) // "A Grade de Aulas do curso vigente " | ", Turma " | " nao esta cadastrada."
					
					lErroJBL := .T.
					
				Else
					aDiscProc := {}
					lErroJBL := .F.
					
					While JBL->JBL_FILIAL == xFilial('JBL')       .And.;
						JBL->JBL_CODCUR == JBO->JBO_CODCUR .And.;
						JBL->JBL_PERLET == JBO->JBO_PERLET .And.;
						JBL->JBL_HABILI == JBO->JBO_HABILI .And.;
						JBL->JBL_TURMA  == cTurma  .And. !Eof()
						
						//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
						//Ё Pesquisa o Arquivo JAH (Header do Curso Vigente).                     Ё
						//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
						dbSelectArea("JAH")
						JAH->(dbSetOrder(1))
						JAH->(dbSeek(xFilial('JAH') + JBL->JBL_CODCUR))
						
						//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
						//Ё Pesquisa o Arquivo JAY (Curso Padrao x Grade Curricular).             Ё
						//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
						dbSelectArea("JAY")
						JAY->(dbSetOrder(3))
						JAY->(dbSeek(xFilial('JAY') + JBL->JBL_CODDIS + JAH->JAH_CURSO + JAH->JAH_VERSAO))
						
						//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
						//Ё Pesquisa o Arquivo JAS (Curso x Per. Letivo x Disciplinas).           Ё
						//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
						dbSelectArea("JAS")
						JAS->(dbSetOrder(2))
						JAS->(dbSeek(xFilial('JAS') + JBL->JBL_CODCUR + JBL->JBL_PERLET + JBL->JBL_HABILI + JBL->JBL_CODDIS))
						
						//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
						//Ё Desconsidera disciplinas optativas e disciplinas com escolha de dia.  Ё
						//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
						If Found() .And. JAY->JAY_STATUS == "2" .Or. JAS->JAS_ESCDIA == "1"
							dbSelectArea("JBL")
							dbSkip()
							
							Loop
						EndIf
						
						//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
						//Ё Verifica se a disciplina ja foi processada.             Ё
						//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
						nElem := Ascan(aDiscProc, { |x| x[1] + x[2] + x[3] + x[4] + x[5] == JBL->JBL_CODDIS + JBL->JBL_CODLOC + JBL->JBL_CODPRE + JBL->JBL_ANDAR + JBL->JBL_CODSAL })
						
						If Empty(nElem)
							//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
							//Ё Efetua reserva da disciplina na sala de aula para disciplina que   Ё
							//Ё exija controle de vagas. JAE_CONVAG == "1".							Ё
							//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
							If AcaVerJCE(JBL->JBL_CODCUR, JBL->JBL_PERLET, JBL->JBL_HABILI, JBL->JBL_TURMA, JBL->JBL_CODDIS, JBL->JBL_CODLOC, JBL->JBL_CODPRE, JBL->JBL_ANDAR, JBL->JBL_CODSAL, JBL->JBL_DIASEM, JBL->JBL_HORA1, JBL->JBL_HORA2,  4)
								AcaVerJCE(JBL->JBL_CODCUR, JBL->JBL_PERLET, JBL->JBL_HABILI, JBL->JBL_TURMA, JBL->JBL_CODDIS, JBL->JBL_CODLOC, JBL->JBL_CODPRE, JBL->JBL_ANDAR, JBL->JBL_CODSAL, JBL->JBL_DIASEM, JBL->JBL_HORA1, JBL->JBL_HORA2, if(AC490Pre( cCurso ),1,6) )
							EndIf
							
							Aadd(aDiscProc, { JBL->JBL_CODDIS, JBL->JBL_CODLOC, JBL->JBL_CODPRE, JBL->JBL_ANDAR, JBL->JBL_CODSAL, JBL->JBL_DIASEM, JBL->JBL_HORA1, JBL->JBL_HORA2})
						EndIf
						
						dbSelectArea("JBL")
						dbSkip()
					EndDo
					
				EndIf
			EndIf
				
		endif
		
		If lErroJBL
			
			//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Exclui o registro no Arquivo JA2 (Alunos) e SA1 (Clientes). Ё
			//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			A490ExcDados()
			
			Return .F.
		EndIf
		
		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Verifica se o candidato foi reservado em uma turma.         Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		If lSemTurma .and. !lACMSTUR //Se nao existir turma cadstrada e o parametro MV_ACMSTUR (que permite matricular sem turma cadatrada) na estiver ativo
			
			AcaLog(cArquivo, STR0020 + cCurso) // "Nao existe vaga disponivel para nenhuma turma do Curso Vigente "
			
			cMsg := ""
			
			lRecalcVaga := .F.
			
			//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Exclui o registro no Arquivo JA2 (Alunos) e SA1 (Clientes). Ё
			//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			A490ExcDados()
			
		Else
			if lACMSTUR //Se parametro que permite gerar aluno sem turma vinculada, nao recalcula as vagas para o curso
				lRecalcVaga := .F.
			endif
			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//ЁPermite com que a turma onde o aluno provisСrio seria     Ё
			//Ёalocado seja alterada de acordo com a necessidade da      Ё
			//ЁinstituiГЦo. O sistema continua validando a existЙncia de Ё
			//Ёvagas, grade de aulas e curricular, somente apСs a tais   Ё
			//ЁconsistЙncias o ponto de entrada И acionado. Este nЦo     Ё
			//Ёpossui retorno, deverА somente reposicionar a tabela JBO  Ё
			//Ё(Cursos x Salas) com a turma onde deseja efetuar a        Ё
			//ЁalocaГЦo do aluno provisСrio.                             Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			    		   
			If ExistBlock("AC490Tur")
				ExecBlock( "AC490Tur", .F., .F., { JA2->JA2_CODINS } )
				cTurma := JBO->JBO_TURMA
			EndIf        	
		
			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//ЁCaso o curso vigente seja do Tipo Formas de Pagamento, registra log     Ё
			//Ёinformando que o RA xxxx nao teve o titulo de mat criado                Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды			
			if cTipoFin == '2' 
				AcaLog(cArquivo, STR0033 + cNumRa +  STR0034 + cCurso + STR0035)
			endif
                      	
			//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Grava o Arquivo JBE (Header da Grade de Aulas do Aluno).    Ё
			//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			JBE->( RecLock("JBE", .T.) )
			JBE->JBE_FILIAL := xFilial('JBE')
			JBE->JBE_NUMRA  := cNumRA
			JBE->JBE_CODCUR := JAR->JAR_CODCUR
			JBE->JBE_PERLET := JAR->JAR_PERLET
			JBE->JBE_HABILI := JAR->JAR_HABILI
			JBE->JBE_TURMA  := cTurma
			JBE->JBE_TIPO   := "1"  // 1=SИrie Normal
			if AC490Pre(JAR->JAR_CODCUR) .or. cTipoFin == '2'   
				JBE->JBE_SITUAC := "1"  
				JBE->JBE_ATIVO  := '2'
			else
				JBE->JBE_SITUAC := '2'
				JBE->JBE_ATIVO  := if( AC490Pre( JAR->JAR_CODCUR ), "2", "1" )  // 1=Ativo Sim; 2=Ativo NЦo
			endif
			JBE->JBE_DTMATR := dDataBase
			JBE->JBE_ANOLET := JAR->JAR_ANOLET
			JBE->JBE_PERIOD := JAR->JAR_PERIOD
			JBE->JBE_KITMAT := "2"	// Pendente  
			
			if JBE->(FieldPos("JBE_SEQ")) > 0
	        JBE->JBE_SEQ    := ACSequence(cNumRA, JAR->JAR_CODCUR, JAR->JAR_PERLET, JAR->JAR_HABILI, cTurma)
    	    endif
			
			If lSubtur .And. !lProcSub		
				JBE->JBE_SUBTUR := aCa490STur(cNumRa, JAR->JAR_CODCUR, JAR->JAR_PERLET, JAR->JAR_HABILI, cTurma )
		   	Endif
			
			JBE->( MsUnLock() )
			
			If ExistBlock("ACAtAlu2")
				U_ACAtAlu2("JBE")
			EndIf   
			//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Pesquisa o Arquivo JBL (Itens da Grade de Aulas) p/ gerar a Ё
			//Ё Grade de aulas provisoria do aluno.                         Ё
			//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			dbSelectArea("JBL")
			JBL->(dbSetOrder(1))
			JBL->(dbSeek(xFilial('JBL') + JAR->JAR_CODCUR + JAR->JAR_PERLET + JAR->JAR_HABILI + cTurma ))
			
			if Found()
		  
				While JBL->JBL_FILIAL == xFilial('JBL')     .And.;
					JBL->JBL_CODCUR == JAR->JAR_CODCUR .And.;
					JBL->JBL_PERLET == JAR->JAR_PERLET .And.;
					JBL->JBL_HABILI == JAR->JAR_HABILI .And.;
					JBL->JBL_TURMA  == cTurma  		   .And. !Eof()
					
					If lSubtur .And. (!Empty(JBL->JBL_SUBTUR) .And.  (JBL->JBL_SUBTUR <> JBE->JBE_SUBTUR)) //A escolha de subturmas sera manual
					   
							JBL->(DbSkip())
							Loop    
					   
					Endif
					//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					//Ё Pesquisa o Arquivo JAH (Header do Curso Vigente).                     Ё
					//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
					dbSelectArea("JAH")
					JAH->(dbSetOrder(1))
					JAH->(dbSeek(xFilial('JAH') + JBL->JBL_CODCUR))
					
					//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					//Ё Pesquisa o Arquivo JAY (Curso Padrao x Grade Curricular).             Ё
					//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
					dbSelectArea("JAY")
					JAY->(dbSetOrder(3))
					JAY->(dbSeek(xFilial('JAY') + JBL->JBL_CODDIS + JAH->JAH_CURSO + JAH->JAH_VERSAO))
					
					//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					//Ё Pesquisa o Arquivo JAS (Curso x Per. Letivo x Disciplinas).           Ё
					//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
					dbSelectArea("JAS")
					JAS->(dbSetOrder(2))
					JAS->(dbSeek(xFilial('JAS') + JBL->JBL_CODCUR + JBL->JBL_PERLET + JBL->JBL_HABILI + JBL->JBL_CODDIS))
					
					//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					//Ё Desconsidera disciplinas optativas e disciplinas com escolha de dia.  Ё
					//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
					If Found() .And. ( JAY->JAY_STATUS == "2" .or. JAS->JAS_ESCDIA == "1" )
						dbSelectArea("JBL")
						dbSkip()
						
						Loop
					EndIf
					 
					//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					//Ё Posiciona tabela de Aproveitamento de Estudo para saber a disciplina ja consta Ё
					//Ё como dispensada.                                                               Ё
					//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
					dbSelectArea("JCO")	// Aproveitamento de Estudo
					dbSetOrder(1)		// RA + Curso + Perido Letivo + Disciplina
					dbSeek(xFilial("JCO")+cNumRA+JBL->JBL_CODCUR+JBL->JBL_PERLET+JBL->JBL_HABILI+JBL->JBL_CODDIS)
					
					lDispensado := Iif(Found(), .T., .F.)
					
					//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					//Ё Grava o Arquivo JC7 (Itens da Grade de Aulas do Aluno).     Ё
					//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			  
				 	dbSelectArea("JC7")    
					JC7->( dbSetOrder(1) )         
					if JC7->(dbSeek(xFilial("JC7")+cNumRA+JBL->(JBL_CODCUR+JBL_PERLET+JBL_HABILI+JBL_TURMA+JBL_CODDIS+JBL_CODLOC+JBL_CODPRE+JBL_ANDAR+JBL_CODSAL+JBL_DIASEM+JBL_HORA1)) )
					 	
						JC7->( RecLock("JC7", .F.) )					
				   	else
				   		JC7->( RecLock("JC7", .T.) )
					   		
					endif 
					
					JC7->JC7_FILIAL := xFilial('JC7')
					JC7->JC7_NUMRA  := cNumRA
					JC7->JC7_CODCUR := JBL->JBL_CODCUR
					JC7->JC7_PERLET := JBL->JBL_PERLET
					JC7->JC7_HABILI := JBL->JBL_HABILI
					JC7->JC7_TURMA  := JBL->JBL_TURMA
					JC7->JC7_DISCIP := JBL->JBL_CODDIS
					JC7->JC7_SITDIS := "010"
					JC7->JC7_DIASEM := JBL->JBL_DIASEM
					JC7->JC7_CODHOR := JBL->JBL_CODHOR
					JC7->JC7_HORA1  := JBL->JBL_HORA1
					JC7->JC7_HORA2  := JBL->JBL_HORA2
					JC7->JC7_CODPRF := JBL->JBL_MATPRF
					JC7->JC7_CODPR2 := JBL->JBL_MATPR2
					JC7->JC7_CODPR3 := JBL->JBL_MATPR3
					JC7->JC7_CODPR4 := JBL->JBL_MATPR4
					JC7->JC7_CODPR5 := JBL->JBL_MATPR5
					JC7->JC7_CODPR6 := JBL->JBL_MATPR6
					JC7->JC7_CODPR7 := JBL->JBL_MATPR7
					JC7->JC7_CODPR8 := JBL->JBL_MATPR8
					JC7->JC7_CODLOC := JBL->JBL_CODLOC
					JC7->JC7_CODPRE := JBL->JBL_CODPRE
					JC7->JC7_ANDAR  := JBL->JBL_ANDAR
					JC7->JC7_CODSAL := JBL->JBL_CODSAL
					JC7->JC7_SITUAC := Iif(lDispensado, "8", "1")   // 8 - Dispensado; 1 - Cursando
					
					If lDispensado
						JC7->JC7_MEDFIM := JCO->JCO_MEDFIM
						JC7->JC7_MEDCON := JCO->JCO_MEDCON
						JC7->JC7_CODINS := JCO->JCO_CODINS
						JC7->JC7_ANOINS := JCO->JCO_ANOINS
						JC7->JC7_DESMCO	:= JCO->JCO_DESMCO
					EndIf                  
					
					If JC7->(FieldPos("JC7_SEQ")) > 0
				    JC7->JC7_SEQ    := JBE->JBE_SEQ
				    Endif
					
					If lSubtur .and. !Empty(JBL->JBL_SUBTUR )
						JC7->JC7_SUBTUR := JBE->JBE_SUBTUR 
					Endif
					
					
					MsUnLock()
				         
					dbSelectArea("JBL")
					dbSkip()
				EndDo
			endif
			
			if JBE->JBE_SITUAC == "1" // Gera reserva se for prИ-matricula.

				nSaveSX8 := GetSX8Len()

				//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Grava uma movimentacao de reserva.                              Ё
				//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				dbSelectArea("JBM")
				JBM->( RecLock("JBM", .T.) )
				
				JBM->JBM_FILIAL := xFilial('JBM')
				JBM->JBM_NUM    := GetSXENum("JBM", "JBM_NUM")
				JBM->JBM_TIPO   := "2"
				JBM->JBM_CODIDE := cNumRA
				JBM->JBM_DATA   := dDataBase
				JBM->JBM_CURSO  := JAR->JAR_CODCUR
				JBM->JBM_PERLET := JAR->JAR_PERLET
				JBM->JBM_HABILI := JAR->JAR_HABILI
				JBM->JBM_TURMA  := cTurma
				
				JBM->( MsUnLock() )
				
				While (GetSX8Len() > nSaveSX8)
					ConfirmSX8()
				End
			endif
			
			//зддддддддддддддддддддддддддддддддддд©
			//Ё Gera o titulo da Matricula.       Ё
			//юддддддддддддддддддддддддддддддддддды
			If nGeraTitulo == 1 .and. !lErroJB5
				nJBERecno := JBE->(Recno())
				
					If ExistBlock("AC490TIT")
						aTitulo := 	 ExecBlock( "AC490TIT" ) 
					Else
						aTitulo := AC680BOLET(JA2->JA2_PROSEL,"010",JA2->JA2_NUMRA,JA2->JA2_NUMRA,cCurso,cCurso,Val(cJCCPARCEL),JBE->JBE_PERLET,JBE->JBE_TURMA,,,,,,,JBE->JBE_HABILI)
					EndIf				
				
				JBE->(dbGoto(nJBERecno))
				
				If Empty(aTitulo)
					//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					//Ё Atualiza o log de inconsistencias.                          Ё
					//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
					AcaLog(cArquivo, STR0024 + cCurso + STR0025)  // " O titulo de matricula para o curso " | " nao foi gerado. Verifique se existe o Valor da Disciplina por Carga Horaria / Situacao."
					
					For nA := 1 To Len(aDiscProc)
						
						//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
						//Ё Exclui os Itens da Alocacao do Aluno.                                     Ё
						//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
						dbSelectArea("JC7")
						dbSetOrder(1)
						dbSeek(xFilial('JC7') + JA2->JA2_NUMRA + JAR->JAR_CODCUR + JAR->JAR_PERLET + JAR->JAR_HABILI + cTurma + aDiscProc[nA][1] + aDiscProc[nA][2] + aDiscProc[nA][3] + aDiscProc[nA][4] + aDiscProc[nA][5])
						
						While	JC7->JC7_FILIAL == xFilial('JC7')        .And.;
							JC7->JC7_NUMRA  == JA2->JA2_NUMRA   .And.;
							JC7->JC7_CODCUR == JAR->JAR_CODCUR  .And.;
							JC7->JC7_PERLET == JAR->JAR_PERLET  .And.;
							JC7->JC7_HABILI == JAR->JAR_HABILI  .And.;
							JC7->JC7_TURMA  == cTurma   .And.;
							JC7->JC7_DISCIP == aDiscProc[nA][1] .And.;
							JC7->JC7_CODLOC == aDiscProc[nA][2] .And.;
							JC7->JC7_CODPRE == aDiscProc[nA][3] .And.;
							JC7->JC7_ANDAR  == aDiscProc[nA][4] .And.;
							JC7->JC7_CODSAL == aDiscProc[nA][5] .And. !Eof()
							
							JC7->( RecLock("JC7", .F.) )
							JC7->( dbDelete() )
							JC7->( MsUnLock() )
							
							dbSelectArea("JC7")
							dbSkip()
						EndDo
					Next nA
					
					//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					//Ё Exclui a reserva do Arquivo de Movimentacao.                              Ё
					//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
					If JBE->JBE_SITUAC == "1"
						JBM->( RecLock("JBM", .F.) )
						JBM->( dbDelete() )
						JBM->( MsUnLock() )
					EndIf
					
					If ExistBlock("ACAtAlu1")
						U_ACAtAlu1("JBE")
					EndIf
					
					//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					//Ё Exclui o Header da Alocacao do Aluno.                                     Ё
					//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
					dbSelectArea("JBE")
					JBE->( RecLock("JBE", .F.) )
					JBE->( dbDelete() )
					JBE->( MsUnLock() )
					
					If ExistBlock("ACAtAlu2")
						U_ACAtAlu2("JBE")
					EndIf
					
					//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					//Ё Exclui o registro no Arquivo JA2 (Alunos) e SA1 (Clientes). Ё
					//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
					A490ExcDados()
					
					cTurma := ""
					
				EndIf
			EndIf
			
			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Grava os documentos no Arquivo Alunos x Documentos (JC6).      Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			If ( nGeraTitulo == 1 .And. ! Empty(aTitulo) ) .Or. nGeraTitulo # 1
				AcGeraDoc(JA2->JA2_NUMRA, JAR->JAR_CODCUR)
			EndIf			
		EndIf
	EndIf
EndIf                     

//Refaz controladores de vagas das turmas
if lRecalcVaga
	ACM010Rec( cCurso, "01", cTurma, cHabilitacao, , cArquivo, , )
endif

//Imprime a mensagem no arquivo de log quando um dos parametros estiver ativo (MV_ACMSTUR, MV_ACMSCF, MV_ACMSVAG)
if !Empty(cMsg)
	AcaLog(cArquivo, cMsg + " Ainda assim foi permitida a geraГЦo do aluno " + cNumRA) //str0030###### 
endif
                               
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Grava  bolsa para o aluno que fez a indicacao.              Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If lBolsaVersao .And. !Empty (JA1->JA1_ALUIND)
	JC5->(dbSetOrder(1))//JC5_FILIAL+JC5_NUMRA+JC5_TIPBOL
	
	If ! JC5->(dbSeek(xFilial("JC5")+JA1->JA1_ALUIND+JA1->JA1_TIPIND+JA1->JA1_VERBOL)) //PROCURA ESTE TIPO DE BOLSA CADASTRADO
		JC5->(DbSetOrder(3))
		JC5->(dbSeek(xFilial("JC5")+JA1->JA1_ALUIND+"ZZ",.T.))
		JC5->(dbSkip(-1))
		If JC5->(JC5_FILIAL+JC5_NUMRA) == xFilial("JC5")+JA1->JA1_ALUIND //ACHOU
			cItem := StrZero(Val(JC5->JC5_ITEM) + 1,2)
		Else
			cItem := '01'
		Endif
	    
		RecLock("JC5",.T.)	
		JC5->JC5_FILIAL := xFilial('JC5')
		JC5->JC5_NUMRA  := JA1->JA1_ALUIND
		JC5->JC5_ITEM   := cItem
		JC5->JC5_TIPBOL := JA1->JA1_TIPIND
		JC5->JC5_VERBOL := JA1->JA1_VERBOL
		JC5->JC5_CURSO  := Posicione("JBE",3,xFilial("JBE")+"1"+JA1->JA1_ALUIND,"JBE_CODCUR")
		JC5->JC5_DTVAL1 := Posicione("JAR",1,xFilial("JAR")+JBE->JBE_CODCUR+JBE->JBE_PERLET+JBE->JBE_HABILI,"JAR_DATA1")
		JC5->JC5_DTVAL2 := Posicione("JAR",1,xFilial("JAR")+JBE->JBE_CODCUR+JBE->JBE_PERLET+JBE->JBE_HABILI,"JAR_DATA2")
		JC5->JC5_PERDE  := "2"
		JC5->JC5_STABOL := "1"
		JC5->JC5_CLIENT := Posicione("JA2",1,xFilial("JA1")+JA1->JA1_ALUIND,"JA2_CLIENT")
		JC5->JC5_LOJA   := Posicione("JA2",1,xFilial("JA1")+JA1->JA1_ALUIND,"JA2_LOJA")
		JC5->JC5_MATR   := Posicione("JC4",1,xFilial("JC4")+JA1->JA1_TIPIND+JA1->JA1_VERBOL,"JC4_INCMAT")			
		MsUnlock() 
   		Endif
Endif          

//**************************************************************************************************************
// Ponto de Entrada para Tratamento de Gravacoes especificas no Banco de Dados
//**************************************************************************************************************		
If ExistBlock("AC490GeAlu")
	ExecBlock("AC490GeAlu", .F., .F. )
EndIf                  

DbSelectArea("JA2")

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//ЁSe o ponto de entrada deixar o arquivo desposicionado nao terei problemas na integra- Ё
//Ёcao com o GestЦo de Acervos                                                           Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
nRecno := JA2->(Recno())

//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//ЁSe o mСdulo GestЦo de Acervos estiver sendo utilizado gerar o candidato  Ё
//Ёcomo um usuАrio do Acervo.                                               Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If GetNewPar("MV_GACATIV",.F.)
	GacxInteg( 3, "JA2", nRecno )
Endif
                         

Return lRet

/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддддддбдддддддбдддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFun┤┘o    Ё A490VerPS    Ё Autor Ё Marcos Cesar      Ё Data Ё 03/02/03 Ё╠╠
╠╠цддддддддддеддддддддддддддадддддддадддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤ao Ё Caso o tipo de matricula do Processo Seletivo seja automa- Ё╠╠
╠╠Ё          Ё tico, nao permite executar a rotina de Geracao de Aluno    Ё╠╠
╠╠Ё          Ё Provisorio.                                                Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁSintaxe   Ё A490VerPS()                                                Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁParametrosЁ                                                            Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁRetorno   Ё                                                            Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁUso       Ё Acaa490                                                    Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
*/
Function A490VerPS()

Local cMatrAuto := Posicione("JA6",1,xFilial("JA6") + cCodPro,"JA6_MATAUT")
Local lRet      := Iif(cMatrAuto == "1", .F., .T.)

If !lRet
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё A matricula desse Processo Seletivo e automatica.                         Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	MsgAlert(STR0027)  // "A Matricula desse Processo Seletivo e automatica."
EndIf

Return lRet


/*
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠иммммммммммяммммммммммкмммммммяммммммммммммммммммммкммммммяммммммммммммм╩╠╠
╠╠╨Programa  ЁAC490Pre  ╨Autor  ЁRafael Rodrigues    ╨ Data Ё  21/03/03   ╨╠╠
╠╠лммммммммммьммммммммммймммммммоммммммммммммммммммммйммммммоммммммммммммм╧╠╠
╠╠╨Desc.     ЁVerifica se o curso gera pre-matricula (.T.) ou matricula.  ╨╠╠
╠╠╨          Ё                                                            ╨╠╠
╠╠лммммммммммьмммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╧╠╠
╠╠╨Uso       Ё AP6                                                        ╨╠╠
╠╠хммммммммммомммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╪╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
*/
Static Function AC490Pre( cCodCur )
Local lRet := .T.

lRet := lRet .and. Posicione("JB5",1,xFilial("JB5")+cCodCur, "JB5_MATPAG") == "1"
lRet := lRet .and. Posicione("JAH",1,xFilial("JAH")+cCodCur, "JAH_VALOR") == "1"

if (Posicione("JAH",1,xFilial("JAH")+cCodCur, "JAH_VALOR") == "1" .and. lACMSCF) .or. (lACMSTUR)
	lRet := .T.
endif

Return lRet

/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддддддбдддддддбдддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFun┤┘o    Ё aCa490STur   Ё Autor Ё Fernando Amorim   Ё Data Ё 25/07/07 Ё╠╠
╠╠цддддддддддеддддддддддддддадддддддадддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤ao Ё Verifica em qual sub turma alocar o aluno provisorio.      Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁSintaxe   Ё aCa490STur(ExpC1,ExpC2,ExpC3,ExpC4,ExpC5,ExpL1)            Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁParametrosЁ ExpC1 : Numero do RA do aluno                              Ё╠╠
╠╠Ё          Ё ExpC2 : Codigo do Curso Vigente.                           Ё╠╠
╠╠Ё          Ё ExpC3 : Periodo Letivo                                     Ё╠╠
╠╠Ё          Ё ExpC4 : Habilitacao                                        Ё╠╠
╠╠Ё          Ё ExpC5 : Turma                                              Ё╠╠
╠╠Ё          Ё ExpL1 : Indica se acabou as vagas da SubTurma              Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁRetorno   Ё cSubTurma - O descricao da SubTurma                        Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁUso       Ё Acaa490                                                    Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
*/
Function aCa490STur(cNumRa, cCurso, cPerlet, cHabilitacao, cTurma )

Local cQuery     := ""     				// Query para selecionar a subturma
Local cAlias     := GetNextAlias()     // O Alias Selecionado
Local aSubTurmas := {}                 // Array com as Subturmas existentes
Local nSubTurma	 := 0                  // informa o numero de vagas em cada subturma
Local cSubTurma	 := ""                 // retorno da funГЦo
Local nind       := 0                  // variavel auxiliar do For
//Local nX	     := 0                  // variavel auxiliar do For  
LOcal cAlias1	 := GetNextAlias()	   // O Alias Selecionado

cQuery := "SELECT DISTINCT JBL_SUBTUR FROM " + RetSqlName("JBL")
		cQuery += " WHERE JBL_FILIAL = '" + xFilial("JBL") + "' AND"
		cQuery += " JBL_CODCUR = '" + cCurso + "' AND"
		cQuery += " JBL_PERLET = '" + JAR->JAR_PERLET + "' AND"
		cQuery += " JBL_HABILI = '" + cHabilitacao + "' AND"
		cQuery += " JBL_TURMA = '" + cTurma + "' AND"
		cQuery += " JBL_SUBTUR <> ' ' AND"
		cQuery += " D_E_L_E_T_ = ' '"
		cQuery := ChangeQuery( cQuery )

		dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), cAlias, .F., .F. )

While (cAlias)->( !Eof() )
      //Aadd( aSubTurmas, { .F., (cAlias)->JBL_SUBTUR, (cAlias)->JBL_CODDIS, JAE->( Posicione("JAE", 1, xFilial("JAE") + (cAlias)->JBL_CODDIS, "JAE_DESC" ) ) } )
	 Aadd( aSubTurmas, { .F., (cAlias)->JBL_SUBTUR } )
	(cAlias)->( dbSkip() )
EndDo   

JBO->(DbSetOrder( 1 ) )                        
If JBO->( dbSeek(xFilial("JBO") + JAR->JAR_CODCUR + JAR->JAR_PERLET + JAR->JAR_HABILI + cTurma ) )
	nSubTurma := Round(JBO->JBO_LUGAR/Len(aSubTurmas),0)
Endif  
          
nInd := 0  
(cALias)->(DbCloseArea())
For nInd := 1 to Len(aSubTurmas)
   	cQuery  =" SELECT COUNT(JBE_SUBTUR) as TOTAL FROM " + RetSqlName("JBE")
   	cQuery += " WHERE JBE_SUBTUR = '"+aSubTurmas[nInd][2]+"' AND " 
   	cQuery += " D_E_L_E_T_ = ' '"
   	cQuery := ChangeQuery( cQuery )  
   	dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), cAlias1, .F., .F. )			   
    If (cAlias1)->TOTAL < nSubTurma 
		cSubTurma :=  aSubTurmas[nInd][2]
		nInd :=	Len(aSubTurmas)
	Endif 

	(cALias1)->(DbCloseArea())	
Next
                  
Return(cSubTurma)   

/*эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠иммммммммммяммммммммммкмммммммяммммммммммммммммммммкммммммяммммммммммммм╩╠╠
╠╠╨Programa  ЁAC490MatCu╨Autor  ЁCesar A. Bianchi    ╨ Data Ё  03/10/08   ╨╠╠
╠╠лммммммммммьммммммммммймммммммоммммммммммммммммммммйммммммоммммммммммммм╧╠╠
╠╠╨Desc.     ЁRetorna se o curso cobra ou nao o titulo de matricula, con- ╨╠╠
╠╠╨          Ёforme a configuracao definida em JAR.                       ╨╠╠
╠╠лммммммммммьмммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╧╠╠
╠╠╨Obs.      |A query de busca na JAR nao considera HABILITACAO, pois nao ╨╠╠
╠╠╨          Ёe possivel realizar este controle p/  matriculas automaticas╨╠╠
╠╠лммммммммммьмммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╧╠╠
╠╠╨Uso       Ё MP811 - Processo Seletivo - Gestao Educacional             ╨╠╠
╠╠хммммммммммомммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╪╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ*/
Static Function AC490MatCu(cCodCur)
Local cRet     := 2			//Variavel de retorno da funcao.
Local cQuery   := ""
Local lCiclico := .F.
Local lUpdCicl := .F.

//здддддддддддддддддддддддддддддддддддддддддддддддддддд©
//ЁVerifica se o possui a update de cursos nao-ciclicosЁ
//юдддддддддддддддддддддддддддддддддддддддддддддддддддды
dbSelectArea('JAH')
JAH->(dbSetOrder(1))
JAH->(dbSeek(xFilial('JAH')+cCodCur))
lUpdCicl := JAH->(FieldPos('JAH_MANCIC')) > 0
if lUpdCicl
	lCiclico := alltrim(JAH->JAH_MANCIC) == '1'
endif
 
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//ЁFiltra a JAR para coletar JAR_COBMAT do curso pretendidoЁ
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддды
if !lCiclico
	cQuery := "SELECT JAR.JAR_COBMAT COBMAT FROM " + retsqlname('JAR') + " JAR "
	cQuery += " WHERE JAR.JAR_FILIAL = '" + xFilial('JAR') + "'"
	cQuery += " 	AND JAR.JAR_CODCUR = '" + cCodCur + "'" 	
	cQuery += " 	AND JAR.JAR_PERLET = '01' "
	cQuery += " 	AND JAR.D_E_L_E_T_ <> '*' "
else
	cQuery := "SELECT JAR.JAR_COBMAT COBMAT FROM " 
	cQuery += retsqlname('JAR') + " JAR, " + retsqlname('JA6') + " JA6 "
	cQuery += " WHERE JAR.JAR_FILIAL = '" + xFilial('JAR') + "'"
	cQuery += " 	AND JA6.JA6_FILIAL = '" + xFilial('JA6') + "'"
	cQuery += " 	AND JA6.JA6_CODIGO = '" + cCodPro + "'" 
	cQuery += " 	AND JAR.JAR_CODCUR = '" + cCodCur + "'" 	
    cQuery += " 	AND JAR.JAR_ANOLET = JA6.JA6_ANOLET "
    cQuery += " 	AND JAR.JAR_PERIOD = JA6.JA6_PERLET "
	cQuery += " 	AND JAR.D_E_L_E_T_ <> '*' "
	cQuery += " 	AND JA6.D_E_L_E_T_ <> '*' "
endif

cQuery := ChangeQuery(cQuery)
iif(Select('SQL')>0,SQL->(dbCloseArea()),Nil)
dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), "SQL", .F., .F. )			   

//здддддддддддддддддддддддддддддддддддддддддд©
//ЁAtribui a JAR_COBMAT a variavel de retornoЁ
//юдддддддддддддддддддддддддддддддддддддддддды
cRet := iif(SQL->COBMAT != "0",SQL->COBMAT,"2")
iif(Select('SQL')>0,SQL->(dbCloseArea()),Nil)

Return Val(cRet)

/*эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠иммммммммммямммммммммммкмммммммямммммммммммммммммммкммммммяммммммммммммм╩╠╠
╠╠╨Programa  Ё AjustaSX  ╨ Autor Ё Gustavo Henrique  ╨ Data Ё  21/03/05   ╨╠╠
╠╠лммммммммммьмммммммммммймммммммомммммммммммммммммммйммммммоммммммммммммм╧╠╠
╠╠╨Descricao Ё Realiza alteracoes no dicionario de dados.                 ╨╠╠
╠╠лммммммммммьмммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╧╠╠
╠╠╨Objetivo  Ё Incluir a pergunta "Fase?" no conjunto de perguntas da     ╨╠╠
╠╠╨          Ё rotina de Geracao de Aluno Provisorio.                     ╨╠╠
╠╠лммммммммммьмммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╧╠╠
╠╠╨Sintaxe   Ё AjustaSX1()                                                ╨╠╠
╠╠лммммммммммьмммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╧╠╠
╠╠╨Uso       Ё Gestao Educacional                                         ╨╠╠
╠╠хммммммммммомммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╪╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ*/
Static Function AjustaSX()
Local aEstrut := {}
Local aGrava  := {}                                                             
Local nI, nJ  

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//ЁEstas alteracoes foram comentadas, pois a partir do BOPS nro 151907,        Ё
//|foram criados novos parametros do tipo mv_par, pertencentes ao grupo ACA490BЁ
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды

/*dbSelectArea("SX1")
SX1->(dbSetOrder(1))
nTam:=Len(SX1->X1_GRUPO)  
//зддддддддддддддддддддддддддддддддддддддд©
//ЁCria o parametro MV_PAR05 - Nro ChamadaЁ
//юддддддддддддддддддддддддддддддддддддддды
SX1->(dbSetOrder( 1 ) )
SX1->(dbSeek(Padr("ACA160",nTam)+"06" ) )
cPergunt := SX1->X1_PERGUNT
cPerSpa  := SX1->X1_PERSPA
cPerEng  := SX1->X1_PERENG
If !SX1->(dbSeek(Padr("ACA490",nTam)+"05" ))
	RecLock("SX1",.T.)
	SX1->X1_GRUPO	:= "ACA490"
	SX1->X1_ORDEM	:= "05"
	SX1->X1_PERGUNT	:= cPergunt
	SX1->X1_PERSPA	:= cPerSpa
	SX1->X1_PERENG	:= cPerEng
	SX1->X1_VARIAVL	:= "mv_ch5"
	SX1->X1_TIPO	:= "C"
	SX1->X1_TAMANHO := 3
	SX1->X1_VALID	:= "!Empty(mv_par05)"
	SX1->X1_GSC		:= "G"
	SX1->X1_VAR01	:= "mv_par05"
	SX1->X1_CNT01	:= "001"
	SX1->X1_F3		:= "F7"
	SX1->X1_PYME	:= "S"
	SX1->(MsUnlock())
EndIf

//зддддддддддддддддддддддддддддддддддддддд©
//ЁCria o parametro MV_PAR05 - Mat. AlunosЁ
//юддддддддддддддддддддддддддддддддддддддды
If !SX1->( dbSeek( Padr("ACA490",nTam)+"06" ))
	RecLock("SX1", .T.)
	SX1->X1_GRUPO	:= "ACA490"
	SX1->X1_ORDEM	:= "06"
	SX1->X1_PERGUNT := "Matricular Alunos"
	SX1->X1_VARIAVL := "MV_CH6"
	SX1->X1_TIPO    := "C"
	SX1->X1_TAMANHO := 1
	SX1->X1_GSC     := "C"
	SX1->X1_VALID   := "naovazio()"
	SX1->X1_VAR01   := "MV_PAR06"
	SX1->X1_PRESEL  := 1
	SX1->X1_DEF01   := "Sim"
	SX1->X1_DEF02   := "Nao"
	SX1->X1_PYME    := "S"
	SX1->X1_PICTURE := "@!"
	SX1->(MsUnlock())
Endif*/
                                                                         
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//ЁCria os novos parametros MV_PAR, apos a melhoria do PS em 00000151907Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
dbSelectArea('SX1')
SX1->(dbSetorder(1))
aEstrut := {"X1_GRUPO","X1_ORDEM","X1_PERGUNT","X1_PERSPA","X1_PERENG","X1_VARIAVL","X1_TIPO","X1_TAMANHO","X1_DECIMAL","X1_PRESEL","X1_GSC","X1_VALID","X1_VAR01","X1_F3","X1_PYME","X1_GRPSXG","X1_PICTURE"}
nTam:=Len(SX1->X1_GRUPO) 
//здддддддддддддддддддддддддддддд©
//ЁMV_PAR01 - Cod. Proc Seletivo.Ё
//юдддддддддддддддддддддддддддддды
if SX1->(!dbSeek(Padr("AC490B",nTam)+"01"))    
	 //::Adiciona o valor dos campos a serem gravados em aGrava
	 aGrava  := {{"AC490B","01","Processo Seletivo ?","©Proceso de Seleccion ?","S.A.T. ?","MV_CH1","C",6,0,0,"G",'ExistCpo("JA6")',"MV_PAR01","J01","S","","@!"}}
	 //::Grava no SX1
     For nI:=1 to Len(aGrava)
		RecLock('SX1',.T.)
		For nJ:=1 To Len(aGrava[nI])
			If SX1->(FieldPos(aEstrut[nJ]))>0
				SX1->(FieldPut(FieldPos(aEstrut[nJ]),aGrava[nI,nJ]))
			EndIf
		Next nJ
		SX1->(MsUnLock())
	Next nI
endif
     
//здддддддддддддддддддддддддддддд©
//ЁMV_PAR02 - Num Inscricao De   Ё
//юдддддддддддддддддддддддддддддды
if SX1->(!dbSeek(Padr("AC490B",nTam)+"02"))    
	 //::Adiciona o valor dos campos a serem gravados em aGrava
	 aGrava  := {{"AC490B","02","Numero InscricДo de ?","©De Numero de Inscripcion ?","From Registration No. ?","MV_CH2","C",10,0,0,"G","","MV_PAR02","J1A","S","",PesqPict('JA1','JA1_CODINS')}}
	 //::Grava no SX1
     For nI:=1 to Len(aGrava)
		RecLock('SX1',.T.)
		For nJ:=1 To Len(aGrava[nI])
			If SX1->(FieldPos(aEstrut[nJ]))>0
				SX1->(FieldPut(FieldPos(aEstrut[nJ]),aGrava[nI,nJ]))
			EndIf
		Next nJ
		SX1->(MsUnLock())
	Next nI
endif

//здддддддддддддддддддддддддддддд©
//ЁMV_PAR03 - Num Inscricao Ate  |
//юдддддддддддддддддддддддддддддды
if SX1->(!dbSeek(Padr("AC490B",nTam)+"03"))    
	 //::Adiciona o valor dos campos a serem gravados em aGrava
	 aGrava  := {{"AC490B","03","Numero InscricДo ate ?","©A Numero de Inscripcion ?","To Registration No. ?","MV_CH3","C",10,0,0,"G","","MV_PAR03","J1A","S","",PesqPict('JA1','JA1_CODINS')}}
	 //::Grava no SX1
     For nI:=1 to Len(aGrava)
		RecLock('SX1',.T.)
		For nJ:=1 To Len(aGrava[nI])
			If SX1->(FieldPos(aEstrut[nJ]))>0
				SX1->(FieldPut(FieldPos(aEstrut[nJ]),aGrava[nI,nJ]))
			EndIf
		Next nJ
		SX1->(MsUnLock())
	Next nI
endif

//здддддддддддддддддддддддддддддд©
//ЁMV_PAR04 - Nro Chamada        |
//юдддддддддддддддддддддддддддддды
if SX1->(!dbSeek(Padr("AC490B",nTam)+"04"))    
	 //::Adiciona o valor dos campos a serem gravados em aGrava
	 aGrava  := {{"AC490B","04","Chamada ?","©Llamada ?","Call ?","MV_CH4","C",3,0,0,"G","!Empty(mv_par04)","MV_PAR04","F7","S","",""}}
	 //::Grava no SX1
     For nI:=1 to Len(aGrava)
		RecLock('SX1',.T.)
		For nJ:=1 To Len(aGrava[nI])
			If SX1->(FieldPos(aEstrut[nJ]))>0
				SX1->(FieldPut(FieldPos(aEstrut[nJ]),aGrava[nI,nJ]))
			EndIf
		Next nJ
		SX1->(MsUnLock())
	Next nI
endif

//здддддддддддддддддддддддддддддд©
//ЁMV_PAR05 - Gera Matricula     |
//юдддддддддддддддддддддддддддддды
if SX1->(!dbSeek(Padr("AC490B",nTam)+"05"))    
	 aEstrut := {"X1_GRUPO","X1_ORDEM","X1_PERGUNT","X1_PERSPA","X1_PERENG","X1_VARIAVL","X1_TIPO","X1_TAMANHO","X1_DECIMAL","X1_PRESEL","X1_GSC","X1_VALID","X1_VAR01","X1_DEF01","X1_DEF02","X1_F3","X1_PYME","X1_GRPSXG","X1_PICTURE"}
	 //::Adiciona o valor dos campos a serem gravados em aGrava
	 aGrava  := {{"AC490B","05","Matricular Alunos ?","","","MV_CH5","C",1,0,1,"C","naovazio()","MV_PAR05","Sim","NЦo","F7","S","","@!"}}
	 //::Grava no SX1
     For nI:=1 to Len(aGrava)
		RecLock('SX1',.T.)
		For nJ:=1 To Len(aGrava[nI])
			If SX1->(FieldPos(aEstrut[nJ]))>0
				SX1->(FieldPut(FieldPos(aEstrut[nJ]),aGrava[nI,nJ]))
			EndIf
		Next nJ
		SX1->(MsUnLock())
	Next nI
endif



Return    

