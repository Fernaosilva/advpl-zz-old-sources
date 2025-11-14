#INCLUDE "UPDMDTCH.ch"
#Include "Protheus.ch"
#define UPDVERSAO 1


#define X3_USADO_EMUSO "€€€€€€€€€€€€€€ "
#define X3_USADO_NAOUSADO "€€€€€€€€€€€€€€€" 

#define X3_RESERV_NAOUSADO "€€"
#define X3_RESERV_USADO "þÀ"
#define X3_RESERV_OBRIGAT 'A€'
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ UPDMDT38 ³ Autor ³Jackson Machado        ³ Data ³12/05/2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Update para criação das tabelas utilizadas na Brigada.      ³±±
±±³          ³UPDMDT38 (VER11)                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³SIGAMDT                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function UPDMDT38()
	Local cModulo := "MDT" 
	Local bPrepar := {|| fInicio() }
	Local nVersao := UPDVERSAO
	Local bFinish := {|| fMDT38FIM() } 
	Local bVerEmp := {|| FMDT38VER() }
	
	NGCriaUpd(cModulo,bPrepar,nVersao,bFinish,bVerEmp)
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ fInicio   ³Autor ³Jackson Machado        ³ Data ³12/05/2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Funcao que carrega variaveis para alteracao do dicionario.  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³UPDMDT38                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function fInicio()	
	Local nTamFil	:= If(FindFunction("FwSizeFilial"),FwSizeFilial(),2)
	Local nTamMat  := 6
	Local nTamFor  := 6
	Local nTamLoj  := 2
	Local nTamRes  := 15
	Local nTamExa  := 6
	Local nCodBem  := 10
	Local nCTT	   := 9
	Local aArea    := GetArea()
	dbSelectArea("SX3")
	dbSetOrder(2)
	If dbSeek("A2_COD")
		nTamFor := SX3->X3_TAMANHO
	Endif
	If dbSeek("A2_LOJA")
		nTamLoj := SX3->X3_TAMANHO
	Endif
	If dbSeek("B1_COD")
		nTamRes := SX3->X3_TAMANHO
	Endif
	If dbSeek("TM4_EXAME")
		nTamExa := SX3->X3_TAMANHO
	Endif
	If dbSeek("T9_CODBEM")
		nCodBem := SX3->X3_TAMANHO
	Endif
	If dbSeek("CTT_CUSTO")
		nCTT := SX3->X3_TAMANHO
	Endif
	RestArea(aArea)
	aSX2		 := {}
	aSX3 		 := {}
	aSIX 		 := {}
	aHelp		 := {}
	aSx3Alter := {}
	aSX6 := {}
	
	//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
	//ºPREPARANDO SX2 º
	//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼ 
	//PAE
	aAdd(aSX2, {"TJH",Nil,STR0666,STR0666,STR0666,"E","TJH_FILIAL+TJH_SEQUEN+TJH_CODCHK+TJH_OPCAO"}) //"Opções do Checklist da Simulação"
	aAdd(aSX2, {"TJI",Nil,STR0667,STR0667,STR0667,"E","TJI_FILIAL+TJI_ORDEM+TJI_PLANO+TJI_CODCHK"}) //"Histórico dos Checklist Executados"
	aAdd(aSX2, {"TJJ",Nil,STR0668,STR0668,STR0668,"E","TJJ_FILIAL+TJJ_CODOCO+TJJ_CODPLA+TJJ_CODEST+TJJ_CODNIV"}) //"Processos da Ocorrência PAE"
	aAdd(aSX2, {"TJK",Nil,STR0004,STR0004,STR0004,"E","TJK_FILIAL+TJK_CODPLA"}) //"Plano de Atendimento Emergencial"
	aAdd(aSX2, {"TJL",Nil,STR0005,STR0005,STR0005,"E","TJL_FILIAL+TJL_CODPLA+TJL_CODEST+TJL_CODNIV"}) //"Processos do PAE"
	aAdd(aSX2, {"TJM",Nil,STR0006,STR0006,STR0006,"E","TJM_FILIAL+TJM_CODCHK"}) //"Checklist do PAE"
	aAdd(aSX2, {"TJN",Nil,STR0007,STR0007,STR0007,"E","TJN_FILIAL+TJN_CODCHK+TJN_CODOPC"}) //"Opções do Checklist do PAE"
	aAdd(aSX2, {"TJO",Nil,STR0008,STR0008,STR0008,"E","TJO_FILIAL+TJO_CODPLA+TJO_SEQUEN"}) //"Simulações do PAE"
	aAdd(aSX2, {"TJP",Nil,STR0009,STR0009,STR0009,"E","TJP_FILIAL+TJP_CODPLA+TJP_SEQUEN+TJP_CODCHK"}) //"Checklist da Simulação do PAE"
	aAdd(aSX2, {"TJQ",Nil,STR0010,STR0010,STR0010,"E","TJQ_FILIAL+TJQ_CODPLA"}) //"Plano de Simulação PAE"
	aAdd(aSX2, {"TJR",Nil,STR0011,STR0011,STR0011,"E","TJR_FILIAL+TJR_CODORD+TJR_CODPLA"}) //"Ordem do Plano de Simulação PA"
	aAdd(aSX2, {"TJS",Nil,STR0012,STR0012,STR0012,"E","TJS_FILIAL+TJS_CODPLA+TJS_CODACA"}) //"Ações do PAE"
	aAdd(aSX2, {"TJT",Nil,STR0013,STR0013,STR0013,"E","TJT_FILIAL+TJT_CODPLA+TJT_CODPAR"}) //"Participantes do PAE"
	aAdd(aSX2, {"TJU",Nil,STR0014,STR0014,STR0014,"E","TJU_FILIAL+TJU_ORDEM+TJU_PLANO+TJU_CHKLIS"}) //"Checklist do PAE Executado"
	aAdd(aSX2, {"TJV",Nil,STR0015,STR0015,STR0015,"E","TJV_FILIAL+TJV_ORDEM+TJV_PLANO+TJV_CHKLIS+TJV_OPCAO"}) //"Opções do Checklist Execut"
	aAdd(aSX2, {"TJW",Nil,STR0016,STR0016,STR0016,"E","TJW_FILIAL+TJW_CODPLA+TJW_CODCON"}) //"Contatos Externos PAE"
	aAdd(aSX2, {"TJX",Nil,STR0017,STR0017,STR0017,"E","TJX_FILIAL+TJX_CODOCO+DTOS(TJX_DATA)+TJX_HORA"}) //"Ocorrência do PAE"
	aAdd(aSX2, {"TJY",Nil,STR0018,STR0018,STR0018,"E","TJY_FILIAL+TJY_CODOCO+TJY_MAT"}) //"Avisos de Ocorrência PAE"
	aAdd(aSX2, {"TJZ",Nil,STR0019,STR0019,STR0019,"E","TJZ_FILIAL+TJZ_CODOCO+TJZ_CODRES"}) //"Resíduos Gerados"
	aAdd(aSX2, {"TKC",Nil,STR0020,STR0020,STR0020,"E","TKC_FILIAL+TKC_CODOCO+TKC_CODCON"}) //"Contatos Externos Avisados"
	aAdd(aSX2, {"TKW",Nil,STR0021,STR0021,STR0021,"E","TKW_FILIAL+TKW_CODPLA+TKW_CODOCO+DTOS(TKW_DATA)+TKW_HORA"}) //"Retorno da Ocorrência PAE"
	aAdd(aSX2, {"TKX",Nil,STR0022,STR0022,STR0022,"E","TKX_FILIAL+TKX_CODOCO+TKX_CODACA+TKX_DESACA"}) //"Opções de Retorno"
	aAdd(aSX2, {"TKY",Nil,STR0023,STR0023,STR0023,"E","TKY_FILIAL+TKY_CODOCO+TKY_CODMAT+TKY_NOME"}) //"Envolvidos na Ocorrência PAE"
	//BRIGADA
	aAdd(aSX2, {"TKL",Nil,STR0025,STR0025,STR0025,"E","TKL_FILIAL+TKL_BRIGAD"}) //"Brigada"
	aAdd(aSX2, {"TKM",Nil,STR0026,STR0026,STR0026,"E","TKM_FILIAL+TKM_BRIGAD+TKM_CODNIV+TKM_MATFUN"}) //"Brigada x Componentes"
	aAdd(aSX2, {"TKN",Nil,STR0027,STR0027,STR0027,"E","TKN_FILIAL+TKN_BRIGAD+TKN_EXAME"}) //"Brigada x Exames"
	aAdd(aSX2, {"TKO",Nil,STR0028,STR0028,STR0028,"E","TKO_FILIAL+TKO_BRIGAD+TKO_CODTRE+TKO_CURSO"}) //"Brigada x Treinamento"
	aAdd(aSX2, {"TKQ",Nil,STR0029,STR0029,STR0029,"E","TKQ_FILIAL+TKQ_BRIGAD+DTOS(TKQ_DTREUN)+TKQ_HRREUN"}) //"Agenda Reuniões Brigada"
	aAdd(aSX2, {"TKR",Nil,STR0030,STR0030,STR0030,"E","TKR_FILIAL+TKR_BRIGAD+DTOS(TKR_DTREUN)+TKR_HRREUN+TKR_MAT+TKR_TIPPAR+TKR_NOME"})  //"Participantes"
	aAdd(aSX2, {"TKS",Nil,STR0031,STR0031,STR0031,"E","TKS_FILIAL+TKS_CODCJN"})  //"Conjuntos Hidráulicos"
	aAdd(aSX2, {"TKT",Nil,STR0032,STR0032,STR0032,"E","TKT_FILIAL+TKT_INSPEC+TKT_FAMILI"}) //"Família Inspeção"
	aAdd(aSX2, {"TKU",Nil,STR0033,STR0033,STR0033,"E","TKU_FILIAL+TKU_CODIGO"}) //"Funções da Brigada"
	aAdd(aSX2, {"TLB"})
	aAdd(aSX2, {"TLC"})
	aAdd(aSX2, {"TLD",Nil,STR0034,STR0034,STR0034}) //"Ordem de Inspeção"
	aAdd(aSX2, {"TK4",Nil,STR0035,STR0035,STR0035}) //"Eventos da Inspeção"###"Eventos da Inspeção"###"Eventos da Inspeção"
	aAreaXXX    := GetArea()
	dbSelectArea("SX2")
	dbSetOrder(1)
	If dbSeek("TLD")
		RecLock("SX2",.F.)
		SX2->X2_NOME    := STR0034
		SX2->X2_NOMESPA := STR0034
		SX2->X2_NOMEENG := STR0034
		MsUnLock("SX2")
	Endif
	If dbSeek("TK4")
		RecLock("SX2",.F.)
		SX2->X2_NOME    := STR0035
		SX2->X2_NOMESPA := STR0035
		SX2->X2_NOMEENG := STR0035
		MsUnLock("SX2")
	Endif
	RestArea(aArea)
	//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
	//ºPREPARANDO SIX º
	//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼
	//PAE
	aAdd(aSix,{"TJH","1","TJH_FILIAL+TJH_SEQUEN+TJH_CODCHK+TJH_OPCAO",;
				STR0036,; //"Sequência + CheckList + Opção"
				STR0036,; //"Sequência + CheckList + Opção"
				STR0036,"S","		"," ","S"}) //"Sequência + CheckList + Opção"
	
	aAdd(aSix,{"TJI","1","TJI_FILIAL+TJI_ORDEM+TJI_PLANO+TJI_CODCHK",;
				STR0037,; //"Ordem + Plano + CheckList"
				STR0037,; //"Ordem + Plano + CheckList"
				STR0037,"S","		"," ","S"}) //"Ordem + Plano + CheckList"
	
	aAdd(aSix,{"TJJ","1","TJJ_FILIAL+TJJ_CODOCO+TJJ_CODPLA+TJJ_CODEST+TJJ_CODNIV",;
				STR0038,; //"Ocorrencia + PAE + Estrutura + Nivel"
				STR0038,; //"Ocorrencia + PAE + Estrutura + Nivel"
				STR0038,"S","		"," ","S"}) //"Ocorrencia + PAE + Estrutura + Nivel"
	aAdd(aSix,{"TJJ","2","TJJ_FILIAL+TJJ_CODPLA+TJJ_CODEST+TJJ_NIVSUP",;
				STR0039,; //"PAE + Estrutura + Niv.Superior"
				STR0039,; //"PAE + Estrutura + Niv.Superior"
				STR0039,"S","		"," ","S"}) //"PAE + Estrutura + Niv.Superior"
	
	aAdd(aSix,{"TJK","1","TJK_FILIAL+TJK_CODPLA",;
				STR0040,; //"PAE"
				STR0040,; //"PAE"
				STR0040,"S","		"," ","S"}) //"PAE"
	aAdd(aSix,{"TJK","2","TJK_FILIAL+TJK_DESPLA",;
				STR0041,; //"Descrição"
				STR0041,; //"Descrição"
				STR0041,"S","		"," ","S"})	 //"Descrição"
	
	aAdd(aSix,{"TJL","1","TJL_FILIAL+TJL_CODPLA+TJL_CODEST+TJL_CODNIV",;
				STR0042,; //"PAE + Estrutura + Nivel"
				STR0042,; //"PAE + Estrutura + Nivel"
				STR0042,"S","		"," ","S"}) //"PAE + Estrutura + Nivel"
	aAdd(aSix,{"TJL","2","TJL_FILIAL+TJL_CODEST+TJL_CODNIV",;
				STR0043,; //"Estrutura + Nivel"
				STR0043,; //"Estrutura + Nivel"
				STR0043,"S","		"," ","S"})		 //"Estrutura + Nivel"
	
	aAdd(aSix,{"TJM","1","TJM_FILIAL+TJM_CODCHK",;
				STR0044,; //"Checklist"
				STR0044,; //"Checklist"
				STR0044,"S","		"," ","S"}) //"Checklist"
	aAdd(aSix,{"TJM","2","TJM_FILIAL+TJM_DESCHK",;
				STR0041,; //"Descrição"
				STR0041,; //"Descrição"
				STR0041,"S","		"," ","S"}) //"Descrição"
				
	aAdd(aSix,{"TJN","1","TJN_FILIAL+TJN_CODCHK+TJN_CODOPC",;
				STR0045,; //"CheckList + Opção"
				STR0046,; //"CheckList + Opçao"
				STR0045,"S","		"," ","S"}) //"CheckList + Opção"
				
	aAdd(aSix,{"TJO","1","TJO_FILIAL+TJO_CODPLA+TJO_SEQUEN",;
				STR0047,; //"PAE + Sequência"
				STR0047,; //"PAE + Sequência"
				STR0047,"S","		"," ","S"}) //"PAE + Sequência"
				
	aAdd(aSix,{"TJP","1","TJP_FILIAL+TJP_CODPLA+TJP_SEQUEN+TJP_CODCHK",;
				STR0048,; //"PAE + Sequência + CheckList"
				STR0048,; //"PAE + Sequência + CheckList"
				STR0048,"S","		"," ","S"}) //"PAE + Sequência + CheckList"
				
	aAdd(aSix,{"TJQ","1","TJQ_FILIAL+TJQ_CODPLA",;
				STR0040,; //"PAE"
				STR0040,; //"PAE"
				STR0040,"		"," ","S"}) //"PAE"
				
	aAdd(aSix,{"TJR","1","TJR_FILIAL+TJR_CODORD+TJR_CODPLA",;
				STR0049,; //"Ordem + PAE"
				STR0049,; //"Ordem + PAE"
				STR0049,"S","		"," ","S"})			 //"Ordem + PAE"
	aAdd(aSix,{"TJR","2","TJR_FILIAL+TJR_CODPLA",;
				STR0040,; //"PAE"
				STR0040,; //"PAE"
				STR0040,"S","		"," ","S"})	 //"PAE"
				
	aAdd(aSix,{"TJS","1","TJS_FILIAL+TJS_CODPLA+TJS_CODACA",;
				STR0050,; //"PAE + Ação"
				STR0050,; //"PAE + Ação"
				STR0050,"S","		"," ","S"})			 //"PAE + Ação"
	aAdd(aSix,{"TJS","2","TJS_FILIAL+TJS_CODACA+TJS_CODPLA",;
				STR0051,; //"Ação + PAE"
				STR0051,; //"Ação + PAE"
				STR0051,"S","		"," ","S"}) //"Ação + PAE"

	aAdd(aSix,{"TJT","1","TJT_FILIAL+TJT_CODPLA+TJT_CODPAR",;
				STR0052,; //"PAE + Participante"
				STR0052,; //"PAE + Participante"
				STR0052,"S","		"," ","S"})			 //"PAE + Participante"
	aAdd(aSix,{"TJT","2","TJT_FILIAL+TJT_CODPLA+TJT_CODFUN",;
				STR0053,; //"PAE + Função"
				STR0053,; //"PAE + Função"
				STR0053,"S","		"," ","S"}) //"PAE + Função"
				
	aAdd(aSix,{"TJU","1","TJU_FILIAL+TJU_ORDEM+TJU_PLANO+TJU_CHKLIS",;
				STR0054,; //"Ordem + PAE + CheckList"
				STR0054,; //"Ordem + PAE + CheckList"
				STR0054,"S","		"," ","S"})			 //"Ordem + PAE + CheckList"
	aAdd(aSix,{"TJU","2","TJU_FILIAL+TJU_CHKLIS",;
				STR0044,; //"CheckList"
				STR0044,; //"CheckList"
				STR0044,"S","		"," ","S"}) //"CheckList"
	aAdd(aSix,{"TJU","3","TJU_FILIAL+TJU_ORDEM+TJU_PLANO+TJU_SEQCHK+TJU_CHKLIS",;
				STR0055,; //"Ordem + PAE + Seq. ChkList + CheckList"
				STR0055,; //"Ordem + PAE + Seq. ChkList + CheckList"
				STR0055,"S","		"," ","S"}) //"Ordem + PAE + Seq. ChkList + CheckList"
				
	aAdd(aSix,{"TJV","1","TJV_FILIAL+TJV_ORDEM+TJV_PLANO+TJV_CHKLIS+TJV_OPCAO",;
				STR0056,; //"Ordem + PAE + CheckList + Opção"
				STR0056,; //"Ordem + PAE + CheckList + Opção"
				STR0056,"S","		"," ","S"})			 //"Ordem + PAE + CheckList + Opção"
	aAdd(aSix,{"TJV","2","TJV_FILIAL+TJV_ORDEM+TJV_CHKLIS+TJV_OPCAO",;
				STR0057,; //"Ordem + CheckList + Opção"
				STR0057,; //"Ordem + CheckList + Opção"
				STR0057,"S","		"," ","S"}) //"Ordem + CheckList + Opção"
	aAdd(aSix,{"TJV","3","TJV_FILIAL+TJV_CHKLIS+TJV_OPCAO+TJV_ORDEM+TJV_PLANO",;
				STR0058,; //"CheckList + Opção + Ordem + PAE"
				STR0058,; //"CheckList + Opção + Ordem + PAE"
				STR0058,"S","		"," ","S"}) //"CheckList + Opção + Ordem + PAE"

	aAdd(aSix,{"TJW","1","TJW_FILIAL+TJW_CODPLA+TJW_CODCON",;
				STR0059,; //"PAE + Contato"
				STR0059,; //"PAE + Contato"
				STR0059,"S","		"," ","S"}) //"PAE + Contato"
	aAdd(aSix,{"TJW","2","TJW_FILIAL+TJW_CODCON+TJW_CODPLA",;
				STR0060,; //"Contato + PAE"
				STR0060,; //"Contato + PAE"
				STR0060,"S","		"," ","S"}) //"Contato + PAE"
				
	aAdd(aSix,{"TJX","1","TJX_FILIAL+TJX_CODOCO+DTOS(TJX_DATA)+TJX_HORA",;
				STR0061,; //"Ocorrência + Data + Hora"
				STR0061,; //"Ocorrência + Data + Hora"
				STR0061,"S","		"," ","S"}) //"Ocorrência + Data + Hora"
	aAdd(aSix,{"TJX","2","TJX_FILIAL+TJX_CODPLA+TJX_CODOCO",;
				STR0062,; //"PAE + Ocorrencia"
				STR0062,; //"PAE + Ocorrencia"
				STR0062,"S","		"," ","S"}) //"PAE + Ocorrencia"
				
	aAdd(aSix,{"TJY","1","TJY_FILIAL+TJY_CODOCO+TJY_MAT",;
				STR0063,; //"Ocorrência + Usuário"
				STR0063,; //"Ocorrência + Usuário"
				STR0063,"S","		"," ","S"}) //"Ocorrência + Usuário"
				
	aAdd(aSix,{"TJZ","1","TJZ_FILIAL+TJZ_CODOCO+TJZ_CODRES",;
				STR0064,; //"Ocorrência + Resíduo"
				STR0064,; //"Ocorrência + Resíduo"
				STR0064,"S","		"," ","S"}) //"Ocorrência + Resíduo"
				
	aAdd(aSix,{"TKC","1","TKC_FILIAL+TKC_CODOCO+TKC_CODCON",;
				STR0065,; //"Ocorrência + Contato"
				STR0065,; //"Ocorrência + Contato"
				STR0065,"S","		"," ","S"}) //"Ocorrência + Contato"
				
	aAdd(aSix,{"TKW","1","TKW_FILIAL+TKW_CODPLA+TKW_CODOCO+DTOS(TKW_DATA)+TKW_HORA",;
				STR0066,; //"PAE + Ocorrencia + Data + Hora"
				STR0066,; //"PAE + Ocorrencia + Data + Hora"
				STR0066,"S","		"," ","S"}) //"PAE + Ocorrencia + Data + Hora"
				
	aAdd(aSix,{"TKX","1","TKX_FILIAL+TKX_CODPLA+TKX_CODOCO+DTOS(TKX_DTOCO)+TKX_HROCO+TKX_CODACA",;
				STR0067,; //"PAE + Ocorrencia + Data + Hora + Acao"
				STR0067,; //"PAE + Ocorrencia + Data + Hora + Acao"
				STR0067,"S","		"," ","S"})			 //"PAE + Ocorrencia + Data + Hora + Acao"
	aAdd(aSix,{"TKX","2","TKX_FILIAL+TKX_CODPLA+TKX_CODACA+TKX_CODOCO",;
				STR0068,; //"PAE + Acao + Ocorrencia"
				STR0068,; //"PAE + Acao + Ocorrencia"
				STR0068,"S","		"," ","S"}) //"PAE + Acao + Ocorrencia"
	aAdd(aSix,{"TKX","3","TKX_FILIAL+TKX_CODPAC",;
				STR0069,; //"Plano Ação"
				STR0069,; //"Plano Ação"
				STR0069,"S","		"," ","S"}) //"Plano Ação"
	
	aAdd(aSix,{"TKY","1","TKY_FILIAL+TKY_CODOCO+TKY_CODMAT+TKY_NOME",;
				STR0070,; //"Ocorrência + Matrícula + Nome"
				STR0070,; //"Ocorrência + Matrícula + Nome"
				STR0070,"S","		"," ","S"})						 //"Ocorrência + Matrícula + Nome"
	aAdd(aSix,{"TKY","2","TKY_FILIAL+TKY_CODOCO+TKY_NOME",;
				STR0071,; //"Ocorrência + Nome"
				STR0071,; //"Ocorrência + Nome"
				STR0071,"S","		"," ","S"}) //"Ocorrência + Nome"
				
															
	//BRIGADA
	aAdd(aSix,{"TKL","1","TKL_FILIAL+TKL_BRIGAD",;
				STR0025,; //"Brigada"
				STR0025,; //"Brigada"
				STR0025,"S","   "," ","S"}) //"Brigada"
	
	aAdd(aSix,{"TKM","1","TKM_FILIAL+TKM_BRIGAD+TKM_CODNIV",;
				STR0073,; //"Brigada + Nível"
				STR0073,; //"Brigada + Nível"
				STR0073,"S","   "," ","S"}) //"Brigada + Nível"
	aAdd(aSix,{"TKM","2","TKM_FILIAL+TKM_BRIGAD+TKM_NIVSUP+TKM_ORDEM",;
				STR0074,; //"Brigada + C. Nivel Sup + Ordem"
				STR0074,; //"Brigada + C. Nivel Sup + Ordem"
				STR0074,"S","   "," ","S"}) //"Brigada + C. Nivel Sup + Ordem"
	aAdd(aSix,{"TKM","3","TKM_FILIAL+TKM_BRIGAD+TKM_FUNCAO+TKM_MATFUN+TKM_CODNIV",;
				STR0075,; //"Brigada + Nível + Função + Matrícula"
				STR0075,; //"Brigada + Nível + Função + Matrícula"
				STR0075,"S","   "," ","S"}) //"Brigada + Nível + Função + Matrícula"
	aAdd(aSix,{"TKM","4","TKM_FILIAL+TKM_CODNIV",;
				STR0076,; //"Nível"
				STR0076,; //"Nível"
				STR0076,"S","   "," ","S"})			 //"Nível"
	aAdd(aSix,{"TKM","5","TKM_FILIAL+TKM_BRIGAD+TKM_MATFUN",;
				STR0077,; //"Brigada + Componentes"
				STR0077,; //"Brigada + Componentes"
				STR0077,"S","   "," ","S"}) //"Brigada + Componentes"
	aAdd(aSix,{"TKM","6","TKM_FILIAL+TKM_MATFUN",;
				STR0078,; //"Componentes"
				STR0078,; //"Componentes"
				STR0078,"S","   "," ","S"}) //"Componentes"
	aAdd(aSix,{"TKM","7","TKM_FILIAL+TKM_FUNCAO",;
				STR0090,; //"Componentes"
				STR0090,; //"Componentes"
				STR0090,"S","   "," ","S"}) //"Componentes"
							
	aAdd(aSix,{"TKN","1","TKN_FILIAL+TKN_BRIGAD+TKN_EXAME",;
				STR0079,; //"Brigada + Exames"
				STR0079,; //"Brigada + Exames"
				STR0079,"S","   "," ","S"}) //"Brigada + Exames"
	aAdd(aSix,{"TKN","2","TKN_FILIAL+TKN_EXAME",;
				STR0080,; //"Exames"
				STR0080,; //"Exames"
				STR0080,"S","   "," ","S"}) //"Exames"
				
	aAdd(aSix,{"TKO","1","TKO_FILIAL+TKO_BRIGAD+TKO_CODTRE+TKO_CURSO",;
				STR0081,; //"Brigada + Treinamento + Curso"
				STR0081,; //"Brigada + Treinamento + Curso"
				STR0081,"S","   "," ","S"}) //"Brigada + Treinamento + Curso"
	aAdd(aSix,{"TKO","2","TKO_FILIAL+TKO_CODTRE",;
				STR0082,; //"Treinamento"
				STR0082,; //"Treinamento"
				STR0082,"S","   "," ","S"}) //"Treinamento"
	aAdd(aSix,{"TKO","3","TKO_FILIAL+TKO_BRIGAD+TKO_CURSO+TKO_CODTRE",;
				STR0083,; //"Brigada + Curso + Treinamento"
				STR0083,; //"Brigada + Curso + Treinamento"
				STR0083,"S","   "," ","S"}) //"Brigada + Curso + Treinamento"
	
	aAdd(aSix,{"TKQ","1","TKQ_FILIAL+TKQ_BRIGAD+DTOS(TKQ_DTREUN)+TKQ_HRREUN",;
				STR0084,; //"Brigada + Data + Hora"
				STR0084,; //"Brigada + Data + Hora"
				STR0084,"S","   "," ","S"}) //"Brigada + Data + Hora"
	
	aAdd(aSix,{"TKR","1","TKR_FILIAL+TKR_BRIGAD+DTOS(TKR_DTREUN)+TKR_HRREUN+TKR_MAT+TKR_TIPPAR+TKR_NOME",;
				STR0085,; //"Brigada + Data + Hora + Matrícula + Tipo + Nome"
				STR0085,; //"Brigada + Data + Hora + Matrícula + Tipo + Nome"
				STR0085,"S","   "," ","S"}) //"Brigada + Data + Hora + Matrícula + Tipo + Nome"
	aAdd(aSix,{"TKR","2","TKR_FILIAL+TKR_BRIGAD+DTOS(TKR_DTREUN)+TKR_HRREUN+TKR_NOME",;
				STR0086,; //"Brigada + Data + Hora + Nome"
				STR0086,; //"Brigada + Data + Hora + Nome"
				STR0086,"S","   "," ","S"}) //"Brigada + Data + Hora + Nome"
							
	aAdd(aSix,{"TKS","1","TKS_FILIAL+TKS_CODCJN",;
				STR0087,; //"Conjunto Hidráulico"
				STR0087,; //"Conjunto Hidráulico"
				STR0087,"S","   "," ","S"})  //"Conjunto Hidráulico"
	aAdd(aSix,{"TKS","2","TKS_FILIAL+TKS_CCCJN",;
				STR0088,; //"Centro de Custo"
				STR0088,; //"Centro de Custo"
				STR0088,"S","   "," ","S"}) //"Centro de Custo"
	aAdd(aSix,{"TKS","3","TKS_FILIAL+TKS_FAMCJN",;
				STR0380,; // "Família do Conjunto"
				STR0380,; // "Família do Conjunto"
				STR0380,"S","   "," ","S"}) // "Família do Conjunto"
	aAdd(aSix,{"TKS","4","TKS_FILIAL+TKS_FORNEC",;
				STR0243,; //"Fornecedor do Conjunto"
				STR0243,; //"Fornecedor do Conjunto"
				STR0243,"S","   "," ","S"}) //"Fornecedor do Conjunto"
	aAdd(aSix,{"TKS","5","TKS_FILIAL+TKS_FABRIC",;
				STR0406,; //"Fabricante"
				STR0406,; //"Fabricante"
				STR0406,"S","   "," ","S"}) //"Fabricante"
	aAdd(aSix,{"TKS","6","TKS_FILIAL+TKS_BEM",;
				STR0376,; //"Bem"
				STR0376,; //"Bem"
				STR0376,"S","   "," ","S"}) //"Bem"
								
	aAdd(aSix,{"TKT","1","TKT_FILIAL+TKT_INSPEC+TKT_FAMILI",;
				STR0089,; //"Inspeção + Família"
				STR0089,; //"Inspeção + Família"
				STR0089,"S","   "," ","S"})  //"Inspeção + Família"
	aAdd(aSix,{"TKT","2","TKT_FILIAL+TKT_FAMILI",;
				STR0380,; //"Família"
				STR0380,; //"Família"
				STR0380,"S","   "," ","S"})  //"Família"
				
	aAdd(aSix,{"TKU","1","TKU_FILIAL+TKU_CODIGO",;
				STR0090,; //"Função"
				STR0090,; //"Função"
				STR0090,"S","   "," ","S"}) //"Função"
							
	//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
	//ºPREPARANDO SX7 º
	//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼
	//PAE
	aAdd(aSx7,{"TJK_ELABOR","001","SRA->RA_NOME"   					,"TJK_NOMELA","P","S","SRA",1,"xFILIAL('SRA')+M->TJK_ELABOR","","S"})
	aAdd(aSx7,{"TJK_RESPON","001","SRA->RA_NOME"   					,"TJK_NOMRES","P","S","SRA",1,"xFILIAL('SRA')+M->TJK_RESPON","","S"})
	aAdd(aSx7,{"TJT_CODPAR","001","SRA->RA_NOME"   					,"TJT_NOMPAR","P","S","SRA",1,"xFILIAL('SRA')+M->TJT_CODPAR","","S"})
	aAdd(aSx7,{"TJT_CODPAR","002","SRA->RA_CODFUNC"					,"TJT_CODFUN","P","S","SRA",1,"xFILIAL('SRA')+M->TJT_CODPAR","","S"})
	aAdd(aSx7,{"TJT_CODPAR","003","SRJ->RJ_DESC" 					,"TJT_DESFUN","P","S","SRJ",1,"xFILIAL('SRJ')+M->TJT_CODFUN","","S"})
	aAdd(aSx7,{"TJO_CODCAL","001","SubStr(SH7->H7_DESCRI,1,30)"	,"TJO_DESCAL","P","S","SH7",1,"xFILIAL('SH7')+M->TJO_CODCAL","","S"})
	aAdd(aSx7,{"TJO_CODPLA","001","SubStr(TJK->TJK_DESPLA,1,40)","TJO_DESPLA","P","S","TJK",1,"xFILIAL('TJK')+M->TJO_CODPLA","","S"})
	aAdd(aSx7,{"TJP_CODCHK","001","SubStr(TJM->TJM_DESCHK,1,80)","TJP_DESCHK","P","S","TJM",1,"xFILIAL('TJM')+M->TJP_CODCHK","","S"})
	aAdd(aSx7,{"TJQ_PLAFIM","001","SubStr(TJK->TJK_DESPLA,1,30)","TJQ_DESPFI","P","S","TJK",1,"xFILIAL('TJK')+M->TJQ_PLAFIM","","S"})
	aAdd(aSx7,{"TJQ_PLAINI","001","SubStr(TJK->TJK_DESPLA,1,30)","TJQ_DESPIN","P","S","TJK",1,"xFILIAL('TJK')+M->TJQ_PLAINI","","S"})
	aAdd(aSx7,{"TJV_RESPON","001","SRA->RA_NOME"						,"TJV_NOME"  ,"P","S","SRA",1,"xFILIAL('SRA')+M->TJV_RESPON","","S"})
	aAdd(aSx7,{"TJW_FORNEC","001","SA2->A2_LOJA"						,"TJW_LOJFOR","P","S","SA2",1,"xFilial('SA2')+M->TJW_FORNEC","","S"})
	aAdd(aSx7,{"TJW_FORNEC","002","SA2->A2_NOME"						,"TJW_NOMFOR","P","S","SA2",1,"xFilial('SA2')+M->TJW_FORNEC+M->TJW_LOJFOR","","S"})
	aAdd(aSx7,{"TJX_CODPLA","001","TJK->TJK_DESPLA"					,"TJX_DESPLA","P","S","TJK",1,"xFILIAL('TJK')+M->TJX_CODPLA","","S"})
	aAdd(aSx7,{"TJX_RESPON","001","SRA->RA_NOME"						,"TJX_NOME"  ,"P","S","SRA",1,"xFILIAL('SRA')+M->TJX_RESPON","","S"})
	aAdd(aSx7,{"TJZ_CODRES","001","SB1->B1_DESC"						,"TJZ_DESCRE","P","S","SB1",1,"xFILIAL('SB1')+M->TJZ_CODRES","","S"})
	aAdd(aSx7,{"TJZ_CODRES","002","SB1->B1_UM"						,"TJZ_UNIMED","P","S","SB1",1,"xFILIAL('SB1')+M->TJZ_CODRES","","S"})
	//BRIGADA
	aAdd(aSx7,{"TKM_MATFUN","001","SRA->RA_NOME"   					,"TKM_NOMFUN","P","S","SRA",1,"xFILIAL('SRA')+M->TKM_MATFUN","","S"})
	aAdd(aSx7,{"TKM_FUNCAO","001","TKU->TKU_DESC"  					,"TKM_DESFUN","P","S","TKU",1,"xFILIAL('TKU')+M->TKM_FUNCAO","","S"})
	aAdd(aSx7,{"TKN_EXAME" ,"001","TM4->TM4_NOMEXA"					,"TKN_NOMEXA","P","S","TM4",1,"xFILIAL('TM4')+M->TKN_EXAME" ,"","S"})
	aAdd(aSx7,{"TKO_CODTRE","001","RA2->RA2_DESC"  					,"TKO_DESTRE","P","S","RA2",1,"xFilial('RA2')+M->TKO_CODTRE","","S"})
	aAdd(aSx7,{"TKO_CURSO" ,"001","RA1->RA1_DESC"					,"TKO_DESCUR","P","S","RA1",1,"xFilial('RA1')+M->TKO_CURSO" ,"","S"})
	aAdd(aSx7,{"TKO_CURSO" ,"002","RA2->RA2_DURACA"					,"TKO_DURTRE","P","S","RA2",1,"xFilial('RA2')+M->TKO_CODTRE+M->TKO_CURSO","","S"})
	aAdd(aSx7,{"TKO_CURSO" ,"003","RA2->RA2_UNDURA"					,"TKO_UNITRE","P","S","RA2",1,"xFilial('RA2')+M->TKO_CODTRE+M->TKO_CURSO","","S"})
	aAdd(aSx7,{"TKR_MAT"   ,"001","SRA->RA_NOME"	               ,"TKR_NOME"  ,"P","S","SRA",1,"xFilial('SRA')+M->TKR_MAT"   ,"","S"})
	aAdd(aSx7,{"TKS_BEM"   ,"001","SUBSTR(ST9->T9_NOME,1,20)"   ,"TKS_DESCJN","P","S","ST9",1,"xFilial('ST9')+M->TKS_BEM"   ,"","S"})
	aAdd(aSx7,{"TKS_BEM"   ,"002","ST9->T9_CODFAMI"					,"TKS_FAMCJN","P","S","ST9",1,"xFilial('ST9')+M->TKS_BEM"   ,"","S"})
	aAdd(aSx7,{"TKS_BEM"   ,"003","SUBSTR(ST6->T6_NOME,1,20)"   ,"TKS_NFACJN","P","S","ST6",1,"xFilial('ST6')+M->TKS_FAMCJN","","S"})
	aAdd(aSx7,{"TKS_BEM"	  ,"004","ST9->T9_FORNECE" 				,"TKS_FORNEC","P","S","ST9",1,"xFilial('ST9')+M->TKS_BEM"   ,"","S"})
	aAdd(aSx7,{"TKS_BEM"	  ,"005","SA2->A2_LOJA"  					,"TKS_LOJA"  ,"P","S","SA2",1,"xFilial('SA2')+M->TKS_FORNEC","","S"})
	aAdd(aSx7,{"TKS_BEM"   ,"006","SA2->A2_NOME"  					,"TKS_NOMFOR","P","S","SA2",1,"xFilial('SA2')+M->TKS_FORNEC","","S"})
	aAdd(aSx7,{"TKS_BEM"   ,"007","ST9->T9_CCUSTO"					,"TKS_CCCJN" ,"P","S","ST9",1,"xFilial('ST9')+M->TKS_BEM"   ,"","S"})
	aAdd(aSx7,{"TKS_BEM"   ,"008","CTT->CTT_DESC01"  				,"TKS_NCCCJN","P","S","CTT",1,"xFilial('CTT')+M->TKS_CCCJN" ,"","S"})
	aAdd(aSx7,{"TKS_BEM"   ,"009","ST9->T9_CALENDA"					,"TKS_TURCJN","P","S","ST9",1,"xFilial('ST9')+M->TKS_BEM"   ,"","S"})
	aAdd(aSx7,{"TKS_BEM"   ,"010","SH7->H7_DESCRI"  				,"TKS_NTUCJN","P","S","SH7",1,"xFilial('SH7')+M->TKS_TURCJN","","S"})
	aAdd(aSx7,{"TKS_BEM"   ,"011","ST9->T9_DTCOMPR"					,"TKS_DTCOMP","P","S","ST9",1,"xFilial('ST9')+M->TKS_BEM"   ,"","S"})
	aAdd(aSx7,{"TKS_BEM"   ,"012","ST9->T9_ANOFAB"					,"TKS_ANOFAB","P","S","ST9",1,"xFilial('ST9')+M->TKS_BEM"   ,"","S"})
	aAdd(aSx7,{"TKS_BEM"   ,"013","ST9->T9_FABRICA"					,"TKS_FABRIC","P","S","ST9",1,"xFilial('ST9')+M->TKS_BEM"   ,"","S"})
	aAdd(aSx7,{"TKS_BEM"   ,"014","ST7->T7_NOME"						,"TKS_NOMFAB","P","S","ST7",1,"xFilial('ST7')+M->TKS_FABRIC","","S"})
	aAdd(aSx7,{"TKS_BEM"   ,"015","ST9->T9_MODELO"					,"TKS_MODELO","P","S","ST9",1,"xFilial('ST9')+M->TKS_BEM"   ,"","S"})
	aAdd(aSx7,{"TKS_FORNEC","001","SA2->A2_LOJA"  					,"TKS_LOJA"  ,"P","S","SA2",1,"xFilial('SA2')+M->TKS_FORNEC","","S"})
	aAdd(aSx7,{"TKS_FORNEC","002","SA2->A2_NOME"  					,"TKS_NOMFOR","P","S","SA2",1,"xFilial('SA2')+M->TKS_FORNEC","","S"})
	aAdd(aSx7,{"TKS_FAMCJN","001","SUBSTR(ST6->T6_NOME,1,20)"      ,"TKS_NFACJN","P","S","ST6",1,"xFilial('ST6')+M->TKS_FAMCJN","","S"})
	aAdd(aSx7,{"TKS_CCCJN" ,"001","SUBSTR(CTT->CTT_DESC01,1,20)"   ,"TKS_NCCCJN","P","S","CTT",1,"xFilial('CTT')+M->TKS_CCCJN" ,"","S"})
	aAdd(aSx7,{"TKS_TURCJN","001","SH7->H7_DESCRI"                 ,"TKS_NTUCJN","P","S","SH7",1,"xFilial('SH7')+M->TKS_TURCJN","","S"})
	aAdd(aSx7,{"TKS_FABRIC","001","ST7->T7_NOME" 					,"TKS_NOMFAB","P","S","ST7",1,"xFilial('ST7')+M->TKS_FABRIC","","S"})
	aAdd(aSx7,{"TKT_FAMILI","001","ST6->T6_NOME"   					,"TKT_NOMFAM","P","S","ST6",1,"xFilial('ST6')+M->TKT_FAMILI","","S"})
	      
	//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
	//ºPREPARANDO SXB º
	//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼ 
	//PAE
	aADD(aSXB,{"TJK","1","01","DB",STR0040	,STR0040	,STR0040	,"TJK"			}) //"PAE"###"PAE"###"PAE"
	aADD(aSXB,{"TJK","2","01","01",STR0091	,STR0091	,STR0091	,"   "			}) //"Plano"###"Plano"###"Plano"
	aADD(aSXB,{"TJK","2","02","02",STR0041	,STR0041	,STR0041	,"   "			}) //"Descrição"###"Descrição"###"Descrição"
	aADD(aSXB,{"TJK","4","01","01",STR0091	,STR0091	,STR0091	,"TJK->TJK_CODPLA"	}) //"Plano"###"Plano"###"Plano"
	aADD(aSXB,{"TJK","4","01","02",STR0041	,STR0041	,STR0041	,"TJK->TJK_DESPLA"	}) //"Descrição"###"Descrição"###"Descrição"
	aADD(aSXB,{"TJK","4","02","01",STR0041	,STR0041	,STR0041	,"TJK->TJK_DESPLA"	}) //"Descrição"###"Descrição"###"Descrição"
	aADD(aSXB,{"TJK","4","02","02",STR0091	,STR0091	,STR0091	,"TJK->TJK_CODPLA"	}) //"Plano"###"Plano"###"Plano"
	aADD(aSXB,{"TJK","5","01","  "," "		," "		," "		,"TJK->TJK_CODPLA"})
	
	aADD(aSXB,{"TJM","1","01","DB",STR0006	,STR0006	,STR0006	,"TJM"			}) //"Checklist do PAE"###"Checklist do PAE"###"Checklist do PAE"
	aADD(aSXB,{"TJM","2","01","01",STR0044	,STR0044	,STR0044	,"   "			}) //"Checklist"###"Checklist"###"Checklist"
	aADD(aSXB,{"TJM","2","02","02",STR0041	,STR0041	,STR0041	,"   "			}) //"Descrição"###"Descrição"###"Descrição"
	aADD(aSXB,{"TJM","4","01","01",STR0044	,STR0044	,STR0044	,"TJM->TJM_CODCHK"	}) //"Checklist"###"Checklist"###"Checklist"
	aADD(aSXB,{"TJM","4","01","02",STR0041	,STR0041	,STR0041 ,"TJM->TJM_DESCHK"	}) //"Descrição"###"Descrição"###"Descrição"
	aADD(aSXB,{"TJM","4","02","01",STR0041	,STR0041	,STR0041 ,"TJM->TJM_DESCHK"	}) //"Descrição"###"Descrição"###"Descrição"
	aADD(aSXB,{"TJM","4","02","02",STR0044	,STR0044	,STR0044	,"TJM->TJM_CODCHK"	}) //"Checklist"###"Checklist"###"Checklist"
	aADD(aSXB,{"TJM","5","01","  "," "		," "		," "		,"TJM->TJM_CODCHK"})
	
	aADD(aSXB,{"TJO","1","01","DB",STR0092	,STR0092	,STR0092	,"TJO"			}) //"Simulação do PAE"###"Simulação do PAE"###"Simulação do PAE"
	aADD(aSXB,{"TJO","2","01","01",STR0091	,STR0091	,STR0091	,"   "			}) //"Plano"###"Plano"###"Plano"
	aADD(aSXB,{"TJO","4","01","01",STR0091	,STR0091	,STR0091	,"TJO->TJO_CODPLA"	}) //"Plano"###"Plano"###"Plano"
	aADD(aSXB,{"TJO","5","01","  "," "		," "		," "		,"TJO->TJO_CODPLA"})
	
	aADD(aSXB,{"TJQ","1","01","DB",STR0093	,STR0093	,STR0093	,"TJQ"			}) //"Plano de Simulação"###"Plano de Simulação"###"Plano de Simulação"
	aADD(aSXB,{"TJQ","2","01","01",STR0091	,STR0091	,STR0091	,"   "			}) //"Plano"###"Plano"###"Plano"
	aADD(aSXB,{"TJQ","4","01","01",STR0091	,STR0091	,STR0091	,"TJQ->TJQ_CODPLA"	}) //"Plano"###"Plano"###"Plano"
	aADD(aSXB,{"TJQ","4","01","01",STR0041	,STR0041	,STR0041	,"TJQ->TJQ_DESPLA"	}) //"Descrição"###"Descrição"###"Descrição"
	aADD(aSXB,{"TJQ","5","01","  "," "		," "		," "		,"TJQ->TJQ_CODPLA"})
	
	aADD(aSXB,{"TJW","1","01","DB",STR0016	,STR0016	,STR0016	,"TJW"			}) //"Contatos Externos PAE"###"Contatos Externos PAE"###"Contatos Externos PAE"
	aADD(aSXB,{"TJW","2","01","01",STR0094	,STR0094	,STR0094	,"   "			}) //"PAE+Contato"###"PAE+Contato"###"PAE+Contato"
	aADD(aSXB,{"TJW","2","02","02",STR0095	,STR0095	,STR0095	,"   "			}) //"Contato+PAE"###"Contato+PAE"###"Contato+PAE"
	aADD(aSXB,{"TJW","4","01","01",STR0040	,STR0040	,STR0040	,"TJW->TJW_CODPLA"	}) //"PAE"###"PAE"###"PAE"
	aADD(aSXB,{"TJW","4","01","02",STR0096	,STR0096	,STR0096 ,"TJW->TJW_CODCON"	}) //"Contato"###"Contato"###"Contato"
	aADD(aSXB,{"TJW","4","01","03",STR0041	,STR0041	,STR0041 ,"TJW->TJW_DESCON"	}) //"Descrição"###"Descrição"###"Descrição"
	aADD(aSXB,{"TJW","4","02","01",STR0096	,STR0096	,STR0096 ,"TJW->TJW_CODCON"	}) //"Contato"###"Contato"###"Contato"
	aADD(aSXB,{"TJW","4","02","02",STR0040	,STR0040	,STR0040	,"TJW->TJW_CODPLA"	}) //"PAE"###"PAE"###"PAE"
	aADD(aSXB,{"TJW","4","02","03",STR0041	,STR0041	,STR0041 ,"TJW->TJW_DESCON"	}) //"Descrição"###"Descrição"###"Descrição"
	aADD(aSXB,{"TJW","5","01","  "," "		," "		," "		,"TJW->TJW_CODCON"})
	//BRIGADA
	aADD(aSXB,{"TLBCAT","1","01","DB",STR0097	,STR0097	,STR0097	,"TLB"			}) //"Tipo Insp. Categoria"###"Tipo Insp. Categoria"###"Tipo Insp. Categoria"
	aADD(aSXB,{"TLBCAT","2","01","01",STR0098	,STR0098	,STR0098	,"   "			}) //"Tp Inspecao"###"Tp Inspecao"###"Tp Inspecao"
	aADD(aSXB,{"TLBCAT","4","01","01",STR0098	,STR0098	,STR0098	,"TLB->TLB_CODIGO"	}) //"Tp Inspecao"###"Tp Inspecao"###"Tp Inspecao"
	aADD(aSXB,{"TLBCAT","4","01","02",STR0041	,STR0041	,STR0041	,"TLB->TLB_DESCRI"	}) //"Descrição"###"Descrição"###"Descrição"
	aADD(aSXB,{"TLBCAT","5","01","  "," "		," "		," "		,"TLB->TLB_CODIGO"})
	aADD(aSXB,{"TLBCAT","6","01","  "," "		," "		," "		,"TLB->TLB_CATEGO == M->TLD_CATEGO"})
	
	aADD(aSXB,{"TLCCAT","1","01","DB",STR0097	,STR0097	,STR0097	,"TLB"			}) //"Tipo Insp. Categoria"###"Tipo Insp. Categoria"###"Tipo Insp. Categoria"
	aADD(aSXB,{"TLCCAT","2","01","01",STR0098	,STR0098	,STR0098	,"   "			}) //"Tp Inspecao"###"Tp Inspecao"###"Tp Inspecao"
	aADD(aSXB,{"TLCCAT","4","01","01",STR0098	,STR0098	,STR0098	,"TLB->TLB_CODIGO"	}) //"Tp Inspecao"###"Tp Inspecao"###"Tp Inspecao"
	aADD(aSXB,{"TLCCAT","4","01","02",STR0041	,STR0041	,STR0041	,"TLB->TLB_DESCRI"	}) //"Descrição"###"Descrição"###"Descrição"
	aADD(aSXB,{"TLCCAT","5","01","  "," "		," "		," "		,"TLB->TLB_CODIGO"})
	aADD(aSXB,{"TLCCAT","6","01","  "," "		," "		," "		,"TLB->TLB_CATEGO == M->TLC_CATEGO"})
	
	aAreaSXB := GetArea()
	dbSelectArea("SXB")
	dbSetOrder(1)
	If dbSeek("TLB")
		While !Eof() .and. AllTrim(SXB->XB_ALIAS) == "TLB"
			If AllTrim(SXB->XB_CONTEM) == "TLB_CALEND"
				RecLock("SXB",.F.)
				dbDelete()
				MsUnLock("SXB")
			Endif
			If AllTrim(SXB->XB_CONTEM) == "TLB_UNIDAD"
				RecLock("SXB",.F.)
				SXB->XB_CONTEM := "NGRETSX3BOX('TLB_UNIDAD',TLB_UNIDAD)"
				MsUnLock("SXB")
			Endif
			If AllTrim(SXB->XB_CONTEM) == "TLB_PERIOD"
				RecLock("SXB",.F.)
				SXB->XB_DESCRI  := STR0683//"Period."
				SXB->XB_DESCSPA := STR0683//"Period."
				SXB->XB_DESCENG := STR0683//"Period."
				MsUnLock("SXB")
			Endif
			If AllTrim(SXB->XB_CONTEM) == "TLB_CODIGO"
			 	RecLock("SXB",.F.)
				SXB->XB_DESCRI  := STR0436//"Tp. Inspeção"
				SXB->XB_DESCSPA := STR0436//"Tp. Inspeção"
				SXB->XB_DESCENG := STR0436//"Tp. Inspeção"
				MsUnLock("SXB")
			Endif
			dbSkip()
		End
	Endif
	RestArea(aAreaSXB)
	
	aADD(aSXB,{"TKL","1","01","DB",STR0100	,STR0100	,STR0100	,"TKL"			}) //"Brigadas"###"Brigadas"###"Brigadas"
	aADD(aSXB,{"TKL","2","01","01",STR0101	,STR0101	,STR0101	,"   "			}) //"Código"###"Código"###"Código"
	aADD(aSXB,{"TKL","4","01","01",STR0101	,STR0101	,STR0101	,"TKL->TKL_BRIGAD"	}) //"Código"###"Código"###"Código"
	aADD(aSXB,{"TKL","4","01","02",STR0041	,STR0041	,STR0041	,"TKL->TKL_DESC"	}) //"Descrição"###"Descrição"###"Descrição"
	aADD(aSXB,{"TKL","5","01","  "," "		," "		," "		,"TKL->TKL_BRIGAD"})
	
	aADD(aSXB,{"TKS","1","01","DB",STR0102	,STR0102	,STR0102	,"TKS"			}) //"Conj. Hidráulico"###"Conj. Hidráulico"###"Conj. Hidráulico"
	aADD(aSXB,{"TKS","2","01","01",STR0103	,STR0103	,STR0103	,"   "			}) //"Codigo"###"Codigo"###"Codigo"
	aADD(aSXB,{"TKS","3","01","01",STR0099	,STR0099	,STR0099	,"01"			}) //"Cadastra Novo"###"Cadastra Novo"###"Cadastra Novo"
	aADD(aSXB,{"TKS","4","01","01",STR0103	,STR0103	,STR0103	,"TKS->TKS_CODCJN"	}) //"Codigo"###"Codigo"###"Codigo"
	aADD(aSXB,{"TKS","4","01","02",STR0041	,STR0041	,STR0041	,"TKS->TKS_DESCJN"	}) //"Descrição"###"Descrição"###"Descrição"
	aADD(aSXB,{"TKS","5","01","  "," "		," "		," "		,"TKS->TKS_CODCJN"})
	
	aADD(aSXB,{"TKU","1","01","DB",STR0104	,STR0104	,STR0104	,"TKU"			}) //"Função Brigada"###"Função Brigada"###"Função Brigada"
	aADD(aSXB,{"TKU","2","01","01",STR0090	,STR0090	,STR0090	,"   "			}) //"Função"###"Função"###"Função"
	aADD(aSXB,{"TKU","3","01","01",STR0099	,STR0099	,STR0099	,"01"			}) //"Cadastra Novo"###"Cadastra Novo"###"Cadastra Novo"
	aADD(aSXB,{"TKU","4","01","01",STR0090	,STR0090	,STR0090	,"TKU->TKU_CODIGO"	}) //"Função"###"Função"###"Função"
	aADD(aSXB,{"TKU","4","01","02",STR0041	,STR0041	,STR0041	,"TKU->TKU_DESC"	}) //"Descrição"###"Descrição"###"Descrição"
	aADD(aSXB,{"TKU","5","01","  "," "		," "		," "		,"TKU->TKU_CODIGO"})
	
	aADD(aSXB,{"TKMAGE","1","01","DB",STR0105	,STR0105	,STR0105	,"TKM"			}) //"Brigadista"###"Brigadista"###"Brigadista"
	aADD(aSXB,{"TKMAGE","2","01","01",STR0106	,STR0106	,STR0106	,"   "			}) //"Matrícula"###"Matrícula"###"Matrícula"
	aADD(aSXB,{"TKMAGE","4","01","01",STR0106	,STR0106	,STR0106	,"TKM->TKM_MATFUN"	}) //"Matrícula"###"Matrícula"###"Matrícula"
	aADD(aSXB,{"TKMAGE","4","01","02",STR0107	,STR0107	,STR0107	,"NGSEEK('SRA',TKM->TKM_MATFUN,1,'SRA->RA_NOME')"	}) //"Nome"###"Nome"###"Nome"
	aADD(aSXB,{"TKMAGE","5","01","  "," "		," "		," "		,"TKM->TKM_MATFUN"})
	aADD(aSXB,{"TKMAGE","6","01","  "," "		," "		," "		,"TKM->TKM_BRIGAD == TKQ->TKQ_BRIGAD"})
	
	aADD(aSXB,{"TKO","1","01","DB",STR0082	,STR0082	,STR0082	,"TKO"			}) //"Treinamento"###"Treinamento"###"Treinamento"
	aADD(aSXB,{"TKO","2","01","01",STR0101	,STR0101	,STR0101	,"   "			}) //"Código"###"Código"###"Código"
	aADD(aSXB,{"TKO","4","01","01",STR0101	,STR0101	,STR0101	,"TKO->TKO_CODTRE"	}) //"Código"###"Código"###"Código"
	aADD(aSXB,{"TKO","4","01","02",STR0041	,STR0041	,STR0041	,"NGSEEK('RA2',TKO->TKO_CODTRE,1,'RA2->RA2_DESC')"	}) //"Descrição"###"Descrição"###"Descrição"
	aADD(aSXB,{"TKO","4","01","03",STR0108	,STR0108	,STR0108	,"TKO->TKO_CURSO"	}) //"Curso"###"Curso"###"Curso"
	aADD(aSXB,{"TKO","4","01","04",STR0109	,STR0109	,STR0109	,"NGSEEK('RA1',TKO->TKO_CURSO,1,'RA1->RA1_DESC')"	}) //"Desc. Curso"###"Desc. Curso"###"Desc. Curso"
	aADD(aSXB,{"TKO","5","01","  "," "		," "		," "		,"TKO->TKO_CODTRE"})
	aADD(aSXB,{"TKO","6","01","  "," "		," "		," "		,"TKO->TKO_BRIGAD == TKL->TKL_BRIGAD"})
	
	aADD(aSXB,{"TKOCUR","1","01","DB",STR0108	,STR0108	,STR0108	,"TKO"			}) //"Curso"###"Curso"###"Curso"
	aADD(aSXB,{"TKOCUR","2","01","01",STR0101	,STR0101	,STR0101	,"   "			}) //"Código"###"Código"###"Código"
	aADD(aSXB,{"TKOCUR","4","01","01",STR0101	,STR0101	,STR0101	,"TKO->TKO_CURSO"	}) //"Código"###"Código"###"Código"
	aADD(aSXB,{"TKOCUR","4","01","02",STR0041	,STR0041	,STR0041	,"NGSEEK('RA1',TKO->TKO_CURSO,1,'RA1->RA1_DESC')"	}) //"Descrição"###"Descrição"###"Descrição"
	aADD(aSXB,{"TKOCUR","5","01","  "," "		," "		," "		,"TKO->TKO_CURSO"})
	aADD(aSXB,{"TKOCUR","6","01","  "," "		," "		," "		,"TKO->TKO_CODTRE == cGerTre"})
	
	aADD(aSXB,{"RA2CUR","1","01","DB",STR0108	,STR0108	,STR0108	,"RA2"			}) //"Curso"###"Curso"###"Curso"
	aADD(aSXB,{"RA2CUR","2","01","01",STR0101	,STR0101	,STR0101	,"   "			}) //"Código"###"Código"###"Código"
	aADD(aSXB,{"RA2CUR","4","01","01",STR0101	,STR0101	,STR0101	,"RA2->RA2_CURSO"	}) //"Código"###"Código"###"Código"
	aADD(aSXB,{"RA2CUR","4","01","02",STR0041	,STR0041	,STR0041	,"NGSEEK('RA1',RA2->RA2_CURSO,1,'RA1->RA1_DESC')"	}) //"Descrição"###"Descrição"###"Descrição"
	aADD(aSXB,{"RA2CUR","5","01","  "," "		," "		," "		,"RA2->RA2_CURSO"})
	aADD(aSXB,{"RA2CUR","6","01","  "," "		," "		," "		,"RA2->RA2_CALEND == cCalend"})
	aArea := GetArea()
	dbSelectArea("SXB")
	dbSetOrder(1)
	If dbSeek("TNI   "+"30101")
		RecLock("SXB",.F.)
		dbDelete()
		MsUnlock("SXB")
		aADD(aSXB,{"TNI   ","3","01","01",STR0099,STR0099,STR0099,"01##MDTA615INC('TNI',TNI->(RECNO()),2)"	}) // "Cadastra Novo"
	Endif
	RestArea(aArea)
	//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
	//ºPREPARANDO SXA º
	//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼
	aSXA := {}
	aAdd(aSXA,{"TKS","1",STR0087,STR0087,STR0087,"S"}) //"Conjunto Hidráulico"###"Conjunto Hidráulico"###"Conjunto Hidráulico"
	aAdd(aSXA,{"TKS","2",STR0110,STR0110,STR0110,"S"}) //"Características"###"Características"###"Características"
	
	//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
	//ºPREPARANDO SX3 º
	//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼
	
	//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
	//º	   PAE	   º
	//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼
	//TJH
	Aadd(aSX3,{"TJH",Nil,"TJH_FILIAL","C",nTamFil,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0111,STR0111,STR0111,;  		//Decimal//Titulo//Titulo SPA//Titulo  //"Filial"###"Filial"###"Filial"
			STR0111,STR0111,STR0111,;//DESC//DESC//DESC //"Filial"###"Filial"###"Filial"
			"@!","",X3_NAOUSADO_RESERV,"",;  	//Picture//VALID//USADO//RELACAO
			"",1,X3_NAOUSADO_USADO,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"N","","","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			""," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"",""," ","033"," ","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TJH","02","TJH_SEQUEN","C",3,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0112,STR0112,STR0112,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Sequência"###"Sequência"###"Sequência"
			STR0113,STR0113,STR0113,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Sequência da Simulação"###"Sequência da Simulação"###"Sequência da Simulação"
			"@!"," ",X3_EMUSO_USADO," ",;  	//Picture//VALID//USADO//RELACAO
			" ",1,X3_OBRIGAT_RESERV,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"N","V","R","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			" "," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"","","","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TJH","03","TJH_CODCHK","C",6,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0044,STR0044,STR0044,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"CheckList"###"CheckList"###"CheckList"
			STR0114,STR0114,STR0114,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Código do CheckList da Sim."###"Código do CheckList da Sim."###"Código do CheckList da Sim."
			"@!"," ",X3_EMUSO_USADO," ",;  	//Picture//VALID//USADO//RELACAO
			" ",1,X3_OBRIGAT_RESERV,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"N","A","R","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			" "," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"",""," ","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TJH","04","TJH_OPCAO","C",15,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0115,STR0115,STR0115,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Opção"###"Opção"###"Opção"
			STR0116,STR0116,STR0116,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Opção do Checklist"###"Opção do Checklist"###"Opção do Checklist"
			"@!","NAOVAZIO()",X3_EMUSO_USADO,"",;  	//Picture//VALID//USADO//RELACAO
			" ",1,X3_OBRIGAT_RESERV,""," ","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","A","R","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			" "," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"","!IsInCallStack('MDTA845')"," ","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra###################################################
	Aadd(aSX3,{"TJH","05","TJH_TIPRES","C",1,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0117,STR0117,STR0117,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Tp. Resposta"###"Tp. Resposta"###"Tp. Resposta"
			STR0118,STR0118,STR0118,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Tipo de Resposta"###"Tipo de Resposta"###"Tipo de Resposta"
			"@!","PERTENCE('12')",X3_EMUSO_USADO,"IF(INCLUI,'1',TJH->TJH_TIPRES)",;  	//Picture//VALID//USADO//RELACAO
			" ",1,X3_OBRIGAT_RESERV,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","A","R","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			STR0119,STR0119,STR0119,;                   	//CBOX//CBOX SPA//CBOX ENG //"1=Marcar;2=Informar"###"1=Marcar;2=Informar"###"1=Marcar;2=Informar"
			""," "," ","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TJH","06","TJH_CONDOP","C",2,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0120,STR0120,STR0120,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Operador"###"Operador"###"Operador"
			STR0121,STR0121,STR0121,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Operador da Condição"###"Operador da Condição"###"Operador da Condição"
			"@!","PERTENCE('123456')",X3_EMUSO_USADO," ",;  	//Picture//VALID//USADO//RELACAO
			" ",1,X3_USADO_RESERV,""," ","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"N","A","R","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			STR0122,STR0122,STR0122,;                   	//CBOX//CBOX SPA//CBOX ENG //"1=Igual;2=Menor;3=Maior;4=Menor ou Igual;5=Maior ou Igual;6=Diferente"###"1=Igual;2=Menor;3=Maior;4=Menor ou Igual;5=Maior ou Igual;6=Diferente"###"1=Igual;2=Menor;3=Maior;4=Menor ou Igual;5=Maior ou Igual;6=Diferente"
			""," "," ","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TJH","07","TJH_CONDIN","C",10,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0123,STR0123,STR0123,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Informação"###"Informação"###"Informação"
			STR0124,STR0124,STR0124,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Informação da Condição"###"Informação da Condição"###"Informação da Condição"
			"@!","IF(M->TJH_CONDOP != SPACE(Len(TJH->TJH_CONDIN)),NAOVAZIO(),VAZIO())",X3_EMUSO_USADO,"IF(INCLUI,SPACE(LEN(M->TJH_CONDIN)),TJH->TJH_CONDIN)",;  	//Picture//VALID//USADO//RELACAO
			" ",1,X3_USADO_RESERV,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"N","A","R","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			"","","",;                   	//CBOX//CBOX SPA//CBOX ENG
			""," "," ","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TJH","08","TJH_TIPCAM","C",1,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0125,STR0125,STR0125,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Tp.Campo Res"###"Tp.Campo Res"###"Tp.Campo Res"
			STR0126,STR0126,STR0126,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Tipo do campo de Resposta"###"Tipo do campo de Resposta"###"Tipo do campo de Resposta"
			"@!","PERTENCE('1234')",X3_EMUSO_USADO," ",;  	//Picture//VALID//USADO//RELACAO
			" ",1,X3_USADO_RESERV,""," ","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"N","A","R","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			STR0127,STR0127,STR0127,;                   	//CBOX//CBOX SPA//CBOX ENG //"1=Carater;2=Data;3=Numérico;4=Lógico"###"1=Carater;2=Data;3=Numérico;4=Lógico"###"1=Carater;2=Data;3=Numérico;4=Lógico"
			""," "," ","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	//TJI
		Aadd(aSX3,{"TJI",Nil,"TJI_FILIAL","C",nTamFil,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0111,STR0111,STR0111,;  		//Decimal//Titulo//Titulo SPA//Titulo  //"Filial"###"Filial"###"Filial"
			STR0111,STR0111,STR0111,;//DESC//DESC//DESC //"Filial"###"Filial"###"Filial"
			"@!","",X3_NAOUSADO_RESERV,"",;  	//Picture//VALID//USADO//RELACAO
			"",1,X3_NAOUSADO_USADO,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"N","","","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			""," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"",""," ","033"," ","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TJI","02","TJI_ORDEM","C",6,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0128,STR0128,STR0128,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Ordem"###"Ordem"###"Ordem"
			STR0129,STR0129,STR0129,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Ordem de Serviço"###"Ordem de Serviço"###"Ordem de Serviço"
			"@!"," ",X3_EMUSO_USADO," ",;  	//Picture//VALID//USADO//RELACAO
			" ",1,X3_OBRIGAT_RESERV,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","V","R","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			" "," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"","","","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TJI","03","TJI_PLANO","C",6,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0091,STR0091,STR0091,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Plano"###"Plano"###"Plano"
			STR0093,STR0093,STR0093,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Plano de Simulação"###"Plano de Simulação"###"Plano de Simulação"
			"@!"," ",X3_EMUSO_USADO,"",;  	//Picture//VALID//USADO//RELACAO
			" ",1,X3_USADO_RESERV,""," ","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","V","R","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			" "," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"",""," ","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TJI","04","TJI_CODCHK","C",6,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0044,STR0044,STR0044,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"CheckList"###"CheckList"###"CheckList"
			STR0114,STR0114,STR0114,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Código do CheckList da Sim."###"Código do CheckList da Sim."###"Código do CheckList da Sim."
			"@!","MDT575CHKE('TJM','M->TJI_CODCHK','TJM->TJM_CODCHK')",X3_EMUSO_USADO," ",;  	//Picture//VALID//USADO//RELACAO
			"TJM",1,X3_OBRIGAT_RESERV,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","A","R","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			" "," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"",""," ","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TJI","05","TJI_DESCHK","C",80,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0041,STR0041,STR0041,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Descrição"###"Descrição"###"Descrição"
			STR0130,STR0130,STR0130,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Descrição do CheckList"###"Descrição do CheckList"###"Descrição do CheckList"
			"@!"," ",X3_EMUSO_USADO,"IF(INCLUI,'1',POSICIONE( 'TJM', 1, xFilial('TJM') + TJI->TJI_CODCHK, 'TJM_DESCHK'))",;  	//Picture//VALID//USADO//RELACAO
			" ",1,X3_USADO_RESERV,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"N","V","V","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			" "," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			""," ","NGSEEK('TJM',TJI->TJI_CODCHK,1,'TJM->TJM_DESCHK')","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TJI","06","TJI_OK","C",2,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0131,STR0131,STR0131,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Situação"###"Situação"###"Situação"
			STR0132,STR0132,STR0132,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Situação do CheckList"###"Situação do CheckList"###"Situação do CheckList"
			"@!"," ",X3_EMUSO_USADO," ",;  	//Picture//VALID//USADO//RELACAO
			" ",1,X3_USADO_RESERV,""," ","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"N","A","R","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			"","","",;                   	//CBOX//CBOX SPA//CBOX ENG
			"","ValOk()"," ","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TJI","07","TJI_CONRES","C",nTamMat,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0133,STR0133,STR0133,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Usuário"###"Usuário"###"Usuário"
			STR0134,STR0134,STR0134,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Código do Usuário"###"Código do Usuário"###"Código do Usuário"
			"@!","MDT575CHKE('SRA','M->TJI_CONRES','SRA->RA_MAT')",X3_EMUSO_USADO," ",;  	//Picture//VALID//USADO//RELACAO
			"SRA",1,X3_USADO_RESERV,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","A","R","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			"","","",;                   	//CBOX//CBOX SPA//CBOX ENG
			""," "," ","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TJI","08","TJI_OPCOES","C",1,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0135,STR0135,STR0135,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Tipo Opção"###"Tipo Opção"###"Tipo Opção"
			STR0136,STR0136,STR0136,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Tipo de Opções da Resp."###"Tipo de Opções da Resp."###"Tipo de Opções da Resp."
			"@!","PERTENCE('123')",X3_EMUSO_USADO," ",;  	//Picture//VALID//USADO//RELACAO
			" ",1,X3_USADO_RESERV,""," ","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","A","R","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			STR0137,STR0137,STR0137,;                   	//CBOX//CBOX SPA//CBOX ENG //"1=Sem Opções;2=Opção Exclusiva;3=Varias Opções"###"1=Sem Opções;2=Opção Exclusiva;3=Varias Opções"###"1=Sem Opções;2=Opção Exclusiva;3=Varias Opções"
			""," "," ","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TJI","09","TJI_SEQCHK","C",3,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0112,STR0112,STR0112,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Sequência"###"Sequência"###"Sequência"
			STR0138,STR0138,STR0138,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Sequência do CheckList"###"Sequência do CheckList"###"Sequência do CheckList"
			"@!"," ",X3_EMUSO_USADO," ",;  	//Picture//VALID//USADO//RELACAO
			" ",1,X3_USADO_RESERV,""," ","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","A","R","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			"","","",;                   	//CBOX//CBOX SPA//CBOX ENG
			""," "," ","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	//TJJ
	Aadd(aSX3,{"TJJ",Nil,"TJJ_FILIAL","C",nTamFil,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0111,STR0111,STR0111,;  		//Decimal//Titulo//Titulo SPA//Titulo  //"Filial"###"Filial"###"Filial"
			STR0111,STR0111,STR0111,;//DESC//DESC//DESC //"Filial"###"Filial"###"Filial"
			"@!","",X3_NAOUSADO_RESERV,"",;  	//Picture//VALID//USADO//RELACAO
			"",1,X3_NAOUSADO_USADO,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"N","","","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			""," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"",""," ","033"," ","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TJJ","02","TJJ_CODOCO","C",6,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0139,STR0139,STR0139,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Ocorrência"###"Ocorrência"###"Ocorrência"
			STR0140,STR0140,STR0140,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Código da Ocorrência"###"Código da Ocorrência"###"Código da Ocorrência"
			"@!"," ",X3_EMUSO_USADO," ",;  	//Picture//VALID//USADO//RELACAO
			" ",1,X3_OBRIGAT_RESERV,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","A","R","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			" "," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"","","","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TJJ","03","TJJ_CODPLA","C",6,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0040,STR0040,STR0040,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"PAE"###"PAE"###"PAE"
			STR0141,STR0141,STR0141,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Código do PAE"###"Código do PAE"###"Código do PAE"
			"@!"," ",X3_EMUSO_USADO," ",;  	//Picture//VALID//USADO//RELACAO
			"TJK",1,X3_OBRIGAT_RESERV,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","A","R","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			" "," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"",""," ","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TJJ","04","TJJ_CODEST","C",3,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0142,STR0142,STR0142,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Estrutura"###"Estrutura"###"Estrutura"
			STR0143,STR0143,STR0143,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Código da Estrutura"###"Código da Estrutura"###"Código da Estrutura"
			"@!"," ",X3_EMUSO_USADO,"",;  	//Picture//VALID//USADO//RELACAO
			" ",1,X3_OBRIGAT_RESERV,""," ","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","A","R","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			" "," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"",""," ","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra###################################################
	Aadd(aSX3,{"TJJ","05","TJJ_CODNIV","C",3,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0076,STR0076,STR0076,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Nível"###"Nível"###"Nível"
			STR0144,STR0144,STR0144,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Código do Nível"###"Código do Nível"###"Código do Nível"
			"@!"," ",X3_EMUSO_USADO," ",;  	//Picture//VALID//USADO//RELACAO
			" ",1,X3_OBRIGAT_RESERV,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","A","R","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			"","","",;                   	//CBOX//CBOX SPA//CBOX ENG
			""," "," ","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TJJ","06","TJJ_NIVSUP","C",3,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0145,STR0145,STR0145,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Niv.Superior"###"Niv.Superior"###"Niv.Superior"
			STR0146,STR0146,STR0146,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Nível Superior"###"Nível Superior"###"Nível Superior"
			"@!"," ",X3_EMUSO_USADO," ",;  	//Picture//VALID//USADO//RELACAO
			" ",1,X3_OBRIGAT_RESERV,""," ","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","A","R","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			" "," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			""," "," ","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	//TJK
	Aadd(aSX3,{"TJK",Nil,"TJK_FILIAL","C",nTamFil,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0111,STR0111,STR0111,;  		//Decimal//Titulo//Titulo SPA//Titulo  //"Filial"###"Filial"###"Filial"
			STR0111,STR0111,STR0111,;//DESC//DESC//DESC //"Filial"###"Filial"###"Filial"
			"@!","",X3_NAOUSADO_RESERV,"",;  	//Picture//VALID//USADO//RELACAO
			"",1,X3_NAOUSADO_USADO,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"N","","","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			""," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"",""," ","033"," ","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TJK","02","TJK_CODPLA","C",6,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0147,STR0147,STR0147,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Cod. PAE"###"Cod. PAE"###"Cod. PAE"
			STR0148,STR0148,STR0148,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Codigo do Plano de Atend. Emergencial"###"Codigo do Plano de Atend. Emergencial"###"Codigo do Plano de Atend. Emergencial"
			"@!","EXISTCHAV('TJK',M->TJK_CODPLA) .and. FreeForUse('TJK')",X3_NAOALTERA_USADO,"MDT805NUM()",;  	//Picture//VALID//USADO//RELACAO
			"",1,X3_OBRIGAT_RESERV,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","V","R",X3_X3OBRIG,"",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			" "," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"",""," ","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TJK","03","TJK_DESPLA","C",80,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0041,STR0041,STR0041,;  		//Decimal//Titulo//Titulo SPA//Titulo ***** //"Descrição"###"Descrição"###"Descrição"
			STR0149,STR0149,STR0149,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Descrição do PAE"###"Descrição do PAE"###"Descrição do PAE"
			"@!","",X3_EMUSO_USADO,"",;  	//Picture//VALID//USADO//RELACAO
			"",1,X3_OBRIGAT_RESERV,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","A","R",X3_X3OBRIG,"",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			" "," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"",""," ","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TJK","04","TJK_ELABOR","C",nTamMat,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0150,STR0150,STR0150,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Elaborador"###"Elaborador"###"Elaborador"
			STR0151,STR0151,STR0151,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Código do Elaborador"###"Código do Elaborador"###"Código do Elaborador"
			"@!","MDT575CHKE('SRA','M->TJK_ELABOR','SRA->RA_MAT')",X3_EMUSO_USADO," ",;  	//Picture//VALID//USADO//RELACAO
			"SRA",1,X3_OBRIGAT_RESERV,"","S","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","A","R",X3_X3OBRIG,"",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			" "," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"",""," ","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TJK","05","TJK_NOMELA","C",30,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0107,STR0107,STR0107,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Nome"###"Nome"###"Nome"
			STR0152,STR0152,STR0152,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Nome do Elaborador"###"Nome do Elaborador"###"Nome do Elaborador"
			"@!"," ",X3_EMUSO_USADO,"If(INCLUI,'',NGSEEK('SRA',TJK->TJK_ELABOR,1,'SRA->RA_NOME'))",;  	//Picture//VALID//USADO//RELACAO
			"",1,X3_USADO_RESERV,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","V","V","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			" "," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"","","NGSEEK('SRA',TJK->TJK_ELABOR,1,'SRA->RA_NOME')","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TJK","06","TJK_RESPON","C",nTamMat,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0153,STR0153,STR0153,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Responsável"###"Responsável"###"Responsável"
			STR0154,STR0154,STR0154,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Código do Responsável"###"Código do Responsável"###"Código do Responsável"
			"@!","MDT575CHKE('SRA','M->TJK_RESPON','SRA->RA_MAT')",X3_EMUSO_USADO," ",;  	//Picture//VALID//USADO//RELACAO
			"SRA",1,X3_OBRIGAT_RESERV,"","S","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","A","R",X3_X3OBRIG,"",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			" "," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"",""," ","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TJK","07","TJK_NOMRES","C",30,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0107,STR0107,STR0107,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Nome"###"Nome"###"Nome"
			STR0155,STR0155,STR0155,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Nome do Responsável"###"Nome do Responsável"###"Nome do Responsável"
			"@!"," ",X3_EMUSO_USADO,"If(INCLUI,'',NGSEEK('SRA',TJK->TJK_RESPON,1,'SRA->RA_NOME'))",;  	//Picture//VALID//USADO//RELACAO
			"",1,X3_USADO_RESERV,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","V","V","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			" "," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"","","NGSEEK('SRA',TJK->TJK_RESPON,1,'SRA->RA_NOME')","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra 
	Aadd(aSX3,{"TJK","08","TJK_OBSPLA","M",10,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0156,STR0156,STR0156,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Observação"###"Observação"###"Observação"
			STR0157,STR0157,STR0157,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Observação do PAE"###"Observação do PAE"###"Observação do PAE"
			" "," ",X3_EMUSO_USADO," ",;  	//Picture//VALID//USADO//RELACAO
			"",1,X3_USADO_RESERV,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","A","R","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			" "," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"",""," ","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	//TJL
	Aadd(aSX3,{"TJL",Nil,"TJL_FILIAL","C",nTamFil,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0111,STR0111,STR0111,;  		//Decimal//Titulo//Titulo SPA//Titulo  //"Filial"###"Filial"###"Filial"
			STR0111,STR0111,STR0111,;//DESC//DESC//DESC //"Filial"###"Filial"###"Filial"
			"@!","",X3_NAOUSADO_RESERV,"",;  	//Picture//VALID//USADO//RELACAO
			"",1,X3_NAOUSADO_USADO,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"N","","","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			""," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"",""," ","033"," ","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TJL","02","TJL_CODPLA","C",6,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0147,STR0147,STR0147,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Cod. PAE"###"Cod. PAE"###"Cod. PAE"
			STR0148,STR0148,STR0148,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Codigo do Plano de Atend. Emergencial"###"Codigo do Plano de Atend. Emergencial"###"Codigo do Plano de Atend. Emergencial"
			"@!","MDT575CHKE('TJK','M->TJL_CODPLA','TJK->TJK_CODPLA')",X3_NAOALTERA_USADO,"",;  	//Picture//VALID//USADO//RELACAO
			"TJK",1,X3_OBRIGAT_RESERV,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","V","R",X3_X3OBRIG,"",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			" "," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"",""," ","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TJL","03","TJL_CODEST","C",3,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0142,STR0142,STR0142,;  		//Decimal//Titulo//Titulo SPA//Titulo ***** //"Estrutura"###"Estrutura"###"Estrutura"
			STR0143,STR0143,STR0143,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Código da Estrutura"###"Código da Estrutura"###"Código da Estrutura"
			"@!","",X3_NAOALTERA_USADO,"",;  	//Picture//VALID//USADO//RELACAO
			"",1,X3_OBRIGAT_RESERV,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","A","R",X3_X3OBRIG,"",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			" "," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"",""," ","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TJL","04","TJL_CODNIV","C",3,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0158,STR0158,STR0158,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Nivel"###"Nivel"###"Nivel"
			STR0159,STR0159,STR0159,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Código do Nivel"###"Código do Nivel"###"Código do Nivel"
			"@!","ExistChav('TJL',M->TJL_CODNIV) .and. FreeForUse('TJL')",X3_NAOALTERA_USADO," ",;  	//Picture//VALID//USADO//RELACAO
			"",1,X3_OBRIGAT_RESERV,"","S","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","A","R",X3_X3OBRIG,"",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			" "," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"",""," ","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	//TJM
	Aadd(aSX3,{"TJM",Nil,"TJM_FILIAL","C",nTamFil,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0111,STR0111,STR0111,;  		//Decimal//Titulo//Titulo SPA//Titulo  //"Filial"###"Filial"###"Filial"
			STR0111,STR0111,STR0111,;//DESC//DESC//DESC //"Filial"###"Filial"###"Filial"
			"@!","",X3_NAOUSADO_RESERV,"",;  	//Picture//VALID//USADO//RELACAO
			"",1,X3_NAOUSADO_USADO,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"N","","","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			""," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"",""," ","033"," ","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TJM","02","TJM_CODCHK","C",6,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0044,STR0044,STR0044,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Checklist"###"Checklist"###"Checklist"
			STR0160,STR0160,STR0160,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Codigo do Checklist"###"Codigo do Checklist"###"Codigo do Checklist"
			"@!","ExistChav('TJM',M->TJM_CODCHK) .and. FreeForUse('TJM')",X3_NAOALTERA_USADO,"",;  	//Picture//VALID//USADO//RELACAO
			" ",1,X3_OBRIGAT_RESERV,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","A","R",X3_X3OBRIG,"",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			" "," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"",""," ","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TJM","03","TJM_DESCHK","C",80,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0041,STR0041,STR0041,;  		//Decimal//Titulo//Titulo SPA//Titulo ***** //"Descrição"###"Descrição"###"Descrição"
			STR0130,STR0130,STR0130,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Descrição do Checklist"###"Descrição do Checklist"###"Descrição do Checklist"
			"@!","",X3_EMUSO_USADO,"",;  	//Picture//VALID//USADO//RELACAO
			"",1,X3_USADO_RESERV,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","A","R","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			" "," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"",""," ","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TJM","04","TJM_TIPOPC","C",1,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0135,STR0135,STR0135,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Tipo Opção"###"Tipo Opção"###"Tipo Opção"
			STR0161,STR0161,STR0161,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Tipo de Opção"###"Tipo de Opção"###"Tipo de Opção"
			"@!","Pertence('123')",X3_EMUSO_USADO,"IF(INCLUI,'1',TJM->TJM_TIPOPC)",;  	//Picture//VALID//USADO//RELACAO
			" ",1,X3_OBRIGAT_RESERV,"","S","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","A","R",X3_X3OBRIG,"",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			STR0162,STR0162,STR0162,;                   	//CBOX//CBOX SPA//CBOX ENG //"1=Sem Opcoes;2=Opcao Exclusiva;3=Varias Opcoes"###"1=Sem Opcoes;2=Opcao Exclusiva;3=Varias Opcoes"###"1=Sem Opcoes;2=Opcao Exclusiva;3=Varias Opcoes"
			"","MDT810Get()"," ","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TJM","05","TJM_OBSERV","M",10,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0156,STR0156,STR0156,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Observação"###"Observação"###"Observação"
			STR0163,STR0163,STR0163,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Observação do Checklist"###"Observação do Checklist"###"Observação do Checklist"
			" "," ",X3_EMUSO_USADO," ",;  	//Picture//VALID//USADO//RELACAO
			" ",1,X3_USADO_RESERV,"","S","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","A","R","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			" "," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"",""," ","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	//TJN
	Aadd(aSX3,{"TJN",Nil,"TJN_FILIAL","C",nTamFil,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0111,STR0111,STR0111,;  		//Decimal//Titulo//Titulo SPA//Titulo  //"Filial"###"Filial"###"Filial"
			STR0111,STR0111,STR0111,;//DESC//DESC//DESC //"Filial"###"Filial"###"Filial"
			"@!","",X3_NAOUSADO_RESERV,"",;  	//Picture//VALID//USADO//RELACAO
			"",1,X3_NAOUSADO_USADO,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"N","","","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			""," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"",""," ","033"," ","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TJN","02","TJN_CODCHK","C",6,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0044,STR0044,STR0044,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Checklist"###"Checklist"###"Checklist"
			STR0160,STR0160,STR0160,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Codigo do Checklist"###"Codigo do Checklist"###"Codigo do Checklist"
			"@!","MDT575CHKE('TJM','M->TJN_CODCHK','TJM->TJM_CODCHK')",X3_NAOALTERA_USADO," ",;  	//Picture//VALID//USADO//RELACAO
			"",1,X3_OBRIGAT_RESERV,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"N","V","R",X3_X3OBRIG,"",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			" "," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"",""," ","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TJN","03","TJN_CODOPC","C",6,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0115,STR0115,STR0115,;  		//Decimal//Titulo//Titulo SPA//Titulo ***** //"Opção"###"Opção"###"Opção"
			STR0164,STR0164,STR0164,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Cod. da Opcao do ChkList"###"Cod. da Opcao do ChkList"###"Cod. da Opcao do ChkList"
			"@!","ExistChav('TJN',M->TJM_CODCHK+M->TJN_CODOPC)",X3_NAOALTERA_USADO,"",;  	//Picture//VALID//USADO//RELACAO
			"",1,X3_EMUSO_USADO,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","A","R","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			" "," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"","lTipo"," ","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TJN","04","TJN_DESOPC","C",80,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0041,STR0041,STR0041,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Descrição"###"Descrição"###"Descrição"
			STR0165,STR0165,STR0165,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Desc. da Opcao do ChkList"###"Desc. da Opcao do ChkList"###"Desc. da Opcao do ChkList"
			"@!","",X3_EMUSO_USADO," ",;  	//Picture//VALID//USADO//RELACAO
			" ",1,X3_USADO_RESERV,"","S","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","A","R","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			" "," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"","lTipo"," ","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TJN","05","TJN_TIPRES","C",1,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0166,STR0166,STR0166,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Tipo"###"Tipo"###"Tipo"
			STR0118,STR0118,STR0118,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Tipo de Resposta"###"Tipo de Resposta"###"Tipo de Resposta"
			"@!","Pertence('12') .and. MDT810Tipo()",X3_EMUSO_USADO,"IF(INCLUI,'1',TJN->TJN_TIPRES)",;  	//Picture//VALID//USADO//RELACAO
			"",1,X3_EMUSO_USADO,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","A","R","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			STR0119,STR0119,STR0119,;                   	//CBOX//CBOX SPA//CBOX ENG //"1=Marcar;2=Informar"###"1=Marcar;2=Informar"###"1=Marcar;2=Informar"
			"","lTipo"," ","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TJN","06","TJN_CONDOP","C",1,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0120,STR0120,STR0120,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Operador"###"Operador"###"Operador"
			STR0121,STR0121,STR0121,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Operador da Condição"###"Operador da Condição"###"Operador da Condição"
			"@!","Pertence('123456')",X3_EMUSO_USADO," ",;  	//Picture//VALID//USADO//RELACAO
			" ",1,X3_USADO_RESERV,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","A","R","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			STR0122,STR0122,STR0122,;                   	//CBOX//CBOX SPA//CBOX ENG //"1=Igual;2=Menor;3=Maior;4=Menor ou Igual;5=Maior ou Igual;6=Diferente"###"1=Igual;2=Menor;3=Maior;4=Menor ou Igual;5=Maior ou Igual;6=Diferente"###"1=Igual;2=Menor;3=Maior;4=Menor ou Igual;5=Maior ou Igual;6=Diferente"
			"","MDT810When() .And. lTipo"," ","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TJN","07","TJN_CONDIN","C",10,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0123,STR0123,STR0123,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Informação"###"Informação"###"Informação"
			STR0167,STR0167,STR0167,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Valor de Comparação"###"Valor de Comparação"###"Valor de Comparação"
			"@!"," ",X3_EMUSO_USADO," ",;  	//Picture//VALID//USADO//RELACAO
			"",1,X3_USADO_RESERV,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","A","R","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			" "," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"","MDT810When() .And. lTipo"," ","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra 
	Aadd(aSX3,{"TJN","08","TJN_TIPACA","C",1,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0168,STR0168,STR0168,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Tipo Ação"###"Tipo Ação"###"Tipo Ação"
			STR0169,STR0169,STR0169,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Tipo de Ação"###"Tipo de Ação"###"Tipo de Ação"
			"@!","Pertence('12')",X3_EMUSO_USADO," ",;  	//Picture//VALID//USADO//RELACAO
			"",1,X3_USADO_RESERV,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","A","R","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			STR0170,STR0170,STR0170,;                   	//CBOX//CBOX SPA//CBOX ENG //"1=Nao Gera;2=Gera Nao Conformidade(NC)"###"1=Nao Gera;2=Gera Nao Conformidade(NC)"###"1=Nao Gera;2=Gera Nao Conformidade(NC)"
			"","lTipo"," ","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	//TJO
	Aadd(aSX3,{"TJO",Nil,"TJO_FILIAL","C",nTamFil,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0111,STR0111,STR0111,;  		//Decimal//Titulo//Titulo SPA//Titulo  //"Filial"###"Filial"###"Filial"
			STR0111,STR0111,STR0111,;//DESC//DESC//DESC //"Filial"###"Filial"###"Filial"
			"@!","",X3_NAOUSADO_RESERV,"",;  	//Picture//VALID//USADO//RELACAO
			"",1,X3_NAOUSADO_USADO,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"N","","","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			""," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"",""," ","033"," ","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TJO","02","TJO_CODPLA","C",6,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0040,STR0040,STR0040,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"PAE"###"PAE"###"PAE"
			STR0171,STR0171,STR0171,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Codigo do PAE"###"Codigo do PAE"###"Codigo do PAE"
			"@!","MDT575CHKE('TJK','M->TJO_CODPLA','TJK->TJK_CODPLA') .and. MDT820Seq()",X3_NAOALTERA_USADO," ",;  	//Picture//VALID//USADO//RELACAO
			"TJK",1,X3_OBRIGAT_RESERV,"","S","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"N","A","R",X3_X3OBRIG,"",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			" "," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"","","","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TJO","03","TJO_DESPLA","C",80,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0041,STR0041,STR0041,;  		//Decimal//Titulo//Titulo SPA//Titulo ***** //"Descrição"###"Descrição"###"Descrição"
			STR0172,STR0172,STR0172,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Descrição do Plano"###"Descrição do Plano"###"Descrição do Plano"
			"@S30"," ",X3_EMUSO_USADO,"IF(INCLUI,SPACE(80),POSICIONE( 'TJK', 1, xFilial('TJK') + TJO->TJO_CODPLA, 'TJK_DESPLA') )",;  	//Picture//VALID//USADO//RELACAO
			"",1,X3_USADO_RESERV,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","V","R","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			" "," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"","","NGSEEK('TJK',TJO->TJO_CODPLA,1,'TJK->TJK_DESPLA')","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TJO","04","TJO_SEQUEN","C",3,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0112,STR0112,STR0112,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Sequência"###"Sequência"###"Sequência"
			STR0113,STR0113,STR0113,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Sequência da Simulação"###"Sequência da Simulação"###"Sequência da Simulação"
			"@!","NaoVazio()",X3_EMUSO_USADO," ",;  	//Picture//VALID//USADO//RELACAO
			"",1,X3_OBRIGAT_RESERV,"","S","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","V","R",X3_X3OBRIG,"",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			" "," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"",""," ","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TJO","05","TJO_FREQUE","C",1,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0173,STR0173,STR0173,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Frequência"###"Frequência"###"Frequência"
			STR0174,STR0174,STR0174,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Frequência da Simualação"###"Frequência da Simualação"###"Frequência da Simualação"
			"@!","Pertence('123')",X3_EMUSO_USADO,"IF(INCLUI,'1',TJO->TJO_FREQUE)",;  	//Picture//VALID//USADO//RELACAO
			"",1,X3_OBRIGAT_RESERV,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"N","A","R",X3_X3OBRIG,"",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			STR0175,STR0175,STR0175,;                   	//CBOX//CBOX SPA//CBOX ENG //"1=Dia;2=Mes;3=Ano"###"1=Dia;2=Mes;3=Ano"###"1=Dia;2=Mes;3=Ano"
			"",""," ","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TJO","06","TJO_QUANTI","N",9,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0176,STR0176,STR0176,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Quantidade"###"Quantidade"###"Quantidade"
			STR0177,STR0177,STR0177,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Quantidade de Frequência"###"Quantidade de Frequência"###"Quantidade de Frequência"
			"@E 999,999","",X3_EMUSO_USADO," ",;  	//Picture//VALID//USADO//RELACAO
			"",1,X3_OBRIGAT_RESERV,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"N","A","R",X3_X3OBRIG,"",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			"","","",;                   	//CBOX//CBOX SPA//CBOX ENG
			"",""," ","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TJO","07","TJO_DATPLA","D",8,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0178,STR0178,STR0178,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Último Plano"###"Último Plano"###"Último Plano"
			STR0179,STR0179,STR0179,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Data do Último Plano"###"Data do Último Plano"###"Data do Último Plano"
			"99/99/9999","IF(M->TJO_DATPLA > dDataBase, CHKHELP('NG080DTINV'), .T.)",X3_EMUSO_USADO," ",;  	//Picture//VALID//USADO//RELACAO
			"",1,X3_OBRIGAT_RESERV,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"N","A","R",X3_X3OBRIG,"",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			" "," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"",""," ","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra 
	Aadd(aSX3,{"TJO","08","TJO_CODCAL","C",3,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0180,STR0180,STR0180,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Calendário"###"Calendário"###"Calendário"
			STR0181,STR0181,STR0181,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Calendário da Simulação"###"Calendário da Simulação"###"Calendário da Simulação"
			"@!","MDT575CHKE('SH7','M->TJO_CODCAL','SH7->H7_CODIGO')",X3_EMUSO_USADO," ",;  	//Picture//VALID//USADO//RELACAO
			"SH7",1,X3_OBRIGAT_RESERV,"","S","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"N","A","R",X3_X3OBRIG,"",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			"","","",;                   	//CBOX//CBOX SPA//CBOX ENG
			"",""," ","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""})
	Aadd(aSX3,{"TJO","09","TJO_DESCAL","C",80,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0041,STR0041,STR0041,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Descrição"###"Descrição"###"Descrição"
			STR0182,STR0182,STR0182,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Descrição do Calendário"###"Descrição do Calendário"###"Descrição do Calendário"
			"@S30","",X3_EMUSO_USADO,"IF(INCLUI,' ',POSICIONE( 'SH7', 1, xFilial('SH7') + TJO->TJO_CODCAL, 'H7_DESCRI') )",;  	//Picture//VALID//USADO//RELACAO
			"",1,X3_USADO_RESERV,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"N","V","V","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			"","","",;                   	//CBOX//CBOX SPA//CBOX ENG
			"",""," ","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 
	//TJP
	Aadd(aSX3,{"TJP",Nil,"TJP_FILIAL","C",nTamFil,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0111,STR0111,STR0111,;  		//Decimal//Titulo//Titulo SPA//Titulo  //"Filial"###"Filial"###"Filial"
			STR0111,STR0111,STR0111,;//DESC//DESC//DESC //"Filial"###"Filial"###"Filial"
			"@!","",X3_NAOUSADO_RESERV,"",;  	//Picture//VALID//USADO//RELACAO
			"",1,X3_NAOUSADO_USADO,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"N","","","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			""," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"",""," ","033"," ","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TJP","02","TJP_CODPLA","C",6,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0040,STR0040,STR0040,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"PAE"###"PAE"###"PAE"
			STR0171,STR0171,STR0171,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Codigo do PAE"###"Codigo do PAE"###"Codigo do PAE"
			"@!","MDT575CHKE('TJK','M->TJP_CODPLA','TJK->TJK_CODPLA')",X3_NAOALTERA_USADO," ",;  	//Picture//VALID//USADO//RELACAO
			"TJK",1,X3_OBRIGAT_RESERV,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","A","R",X3_X3OBRIG,"",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			" "," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"","","","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TJP","03","TJP_SEQUEN","C",3,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0112,STR0112,STR0112,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Sequência"###"Sequência"###"Sequência"
			STR0113,STR0113,STR0113,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Sequência da Simulação"###"Sequência da Simulação"###"Sequência da Simulação"
			"@!","NaoVazio()",X3_NAOALTERA_USADO," ",;  	//Picture//VALID//USADO//RELACAO
			"",1,X3_OBRIGAT_RESERV,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","A","R",X3_X3OBRIG,"",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			" "," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"",""," ","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TJP","04","TJP_CODCHK","C",6,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0044,STR0044,STR0044,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Checklist"###"Checklist"###"Checklist"
			STR0183,STR0183,STR0183,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Código do Checklist"###"Código do Checklist"###"Código do Checklist"
			"@!","MDT575CHKE('TJM','M->TJP_CODCHK','TJM->TJM_CODCHK')",X3_NAOALTERA_USADO," ",;  	//Picture//VALID//USADO//RELACAO
			"TJM",1,X3_OBRIGAT_RESERV,"","S","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","A","R",X3_X3OBRIG,"",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			" "," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"",""," ","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TJP","05","TJP_DESCHK","C",80,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0041,STR0041,STR0041,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Descrição"###"Descrição"###"Descrição"
			STR0130,STR0130,STR0130,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Descrição do Checklist"###"Descrição do Checklist"###"Descrição do Checklist"
			"@!"," ",X3_EMUSO_USADO,"IF(INCLUI,' ',POSICIONE( 'TJM', 1, xFilial('TJM') + TJP->TJP_CODCHK, 'TJM_DESCHK') )",;  	//Picture//VALID//USADO//RELACAO
			"",1,X3_USADO_RESERV,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","V","V","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			"","","",;                   	//CBOX//CBOX SPA//CBOX ENG
			"","","NGSEEK('TJM',TJP->TJP_CODCHK,1,'TJM->TJM_DESCHK')","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	//TJQ
	Aadd(aSX3,{"TJQ",Nil,"TJQ_FILIAL","C",nTamFil,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0111,STR0111,STR0111,;  		//Decimal//Titulo//Titulo SPA//Titulo  //"Filial"###"Filial"###"Filial"
			STR0111,STR0111,STR0111,;//DESC//DESC//DESC //"Filial"###"Filial"###"Filial"
			"@!","",X3_NAOUSADO_RESERV,"",;  	//Picture//VALID//USADO//RELACAO
			"",1,X3_NAOUSADO_USADO,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"N","","","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			""," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"",""," ","033"," ","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TJQ","02","TJQ_CODPLA","C",6,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0184,STR0184,STR0184,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Plano Simul."###"Plano Simul."###"Plano Simul."
			STR0185,STR0185,STR0185,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Codigo do Plano de Simulação"###"Codigo do Plano de Simulação"###"Codigo do Plano de Simulação"
			"@!","ExistChav('TJQ',M->TJQ_CODPLA) .And. FreeForUse('TJQ')",X3_NAOALTERA_USADO,"MDT825Seq()",;  	//Picture//VALID//USADO//RELACAO
			" ",1,X3_OBRIGAT_RESERV,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","V","R",X3_X3OBRIG,"",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			" "," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"","","","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TJQ","03","TJQ_DATPLA","D",8,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0186,STR0186,STR0186,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Data Plano"###"Data Plano"###"Data Plano"
			STR0187,STR0187,STR0187,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Data do Plano de Simul."###"Data do Plano de Simul."###"Data do Plano de Simul."
			"99/99/9999"," ",X3_EMUSO_USADO,"IF(INCLUI,dDataBase,TJQ->TJQ_DATPLA)",;  	//Picture//VALID//USADO//RELACAO
			"",1,X3_OBRIGAT_RESERV,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","A","R",X3_X3OBRIG,"",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			" "," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"",""," ","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TJQ","04","TJQ_DESPLA","C",80,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0041,STR0041,STR0041,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Descrição"###"Descrição"###"Descrição"
			STR0188,STR0188,STR0188,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Desc. do Plano de Simul."###"Desc. do Plano de Simul."###"Desc. do Plano de Simul."
			"@!"," ",X3_EMUSO_USADO," ",;  	//Picture//VALID//USADO//RELACAO
			" ",1,X3_OBRIGAT_RESERV,"","S","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","A","R",X3_X3OBRIG,"",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			" "," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"","","","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TJQ","05","TJQ_DATINI","D",8,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0189,STR0189,STR0189,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Data Inicial"###"Data Inicial"###"Data Inicial"
			STR0190,STR0190,STR0190,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Data Inicial do Plano"###"Data Inicial do Plano"###"Data Inicial do Plano"
			"99/99/9999"," ",X3_EMUSO_USADO,"IF(INCLUI,dDataBase,TJQ->TJQ_DATINI)",;  	//Picture//VALID//USADO//RELACAO
			"",1,X3_OBRIGAT_RESERV,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"N","A","R",X3_X3OBRIG,"",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			"","","",;                   	//CBOX//CBOX SPA//CBOX ENG
			"",""," ","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TJQ","06","TJQ_DATFIM","D",8,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0191,STR0191,STR0191,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Data Final"###"Data Final"###"Data Final"
			STR0192,STR0192,STR0192,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Data de Finalização"###"Data de Finalização"###"Data de Finalização"
			"99/99/9999","VALDATA(M->TJQ_DATINI,M->TJQ_DATFIM,'DATAINVALI')",X3_EMUSO_USADO,"IF(INCLUI,dDataBase,TJQ->TJQ_DATFIM)",;  	//Picture//VALID//USADO//RELACAO
			"",1,X3_OBRIGAT_RESERV,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"N","A","R",X3_X3OBRIG,"",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			"","","",;                   	//CBOX//CBOX SPA//CBOX ENG
			"",""," ","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TJQ","07","TJQ_PLAINI","C",6,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0193,STR0193,STR0193,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Plano Inic."###"Plano Inic."###"Plano Inic."
			STR0194,STR0194,STR0194,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Codigo Inicial do Plano"###"Codigo Inicial do Plano"###"Codigo Inicial do Plano"
			"@!","M->TJQ_PLAINI = SPACE(Len(TJQ->TJQ_PLAINI)) .OR. MDT575CHKE('TJK','M->TJQ_PLAINI','TJK->TJK_CODPLA')",X3_EMUSO_USADO," ",;  	//Picture//VALID//USADO//RELACAO
			"TJK",1,X3_OBRIGAT_RESERV,"","S","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","A","R",X3_X3OBRIG,"",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			" "," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"","","","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TJQ","08","TJQ_DESPIN","C",80,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0041,STR0041,STR0041,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Descrição"###"Descrição"###"Descrição"
			STR0195,STR0195,STR0195,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Descrição do Plano Inic."###"Descrição do Plano Inic."###"Descrição do Plano Inic."
			"@S30"," ",X3_EMUSO_USADO,"IF(INCLUI,' ',POSICIONE( 'TJK', 1, xFilial('TJK') + TJQ->TJQ_PLAINI, 'TJK_DESPLA') )",;  	//Picture//VALID//USADO//RELACAO
			"",1,X3_USADO_RESERV,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"N","V","V","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			" "," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"",""," ","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TJQ","09","TJQ_PLAFIM","C",6,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0196,STR0196,STR0196,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Plano Final"###"Plano Final"###"Plano Final"
			STR0197,STR0197,STR0197,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Código do Plano Final"###"Código do Plano Final"###"Código do Plano Final"
			"@!","VALPLAFIM()",X3_EMUSO_USADO," ",;  	//Picture//VALID//USADO//RELACAO
			"TJK",1,X3_OBRIGAT_RESERV,"","S","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","A","R",X3_X3OBRIG,"",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			" "," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"",""," ","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TJQ","10","TJQ_DESPFI","C",80,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0041,STR0041,STR0041,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Descrição"###"Descrição"###"Descrição"
			STR0198,STR0198,STR0198,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Descrição do Plano Final"###"Descrição do Plano Final"###"Descrição do Plano Final"
			"@S30"," ",X3_EMUSO_USADO,"IF(INCLUI,' ',POSICIONE( 'TJK', 1, xFilial('TJK') + TJQ->TJQ_PLAFIM, 'TJK_DESPLA') )",;  	//Picture//VALID//USADO//RELACAO
			"",1,X3_USADO_RESERV,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"N","V","V","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			"","","",;                   	//CBOX//CBOX SPA//CBOX ENG
			"",""," ","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TJQ","11","TJQ_SITUAC","C",1,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0131,STR0131,STR0131,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Situação"###"Situação"###"Situação"
			STR0199,STR0199,STR0199,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Situação do Plano"###"Situação do Plano"###"Situação do Plano"
			"@!","Pertence('123')",X3_NAOALTERA_USADO,"IF(INCLUI,'3',TJQ->TJQ_SITUAC)",;  	//Picture//VALID//USADO//RELACAO
			" ",1,X3_OBRIGAT_RESERV,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","V","R",X3_X3OBRIG,"",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			STR0200,STR0200,STR0200,;                   	//CBOX//CBOX SPA//CBOX ENG //"1=Cancelado;2=Liberado;3=Pendente"###"1=Cancelado;2=Liberado;3=Pendente"###"1=Cancelado;2=Liberado;3=Pendente"
			"",""," ","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TJQ","12","TJQ_TERMIN","C",1,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0201,STR0201,STR0201,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Terminado"###"Terminado"###"Terminado"
			STR0202,STR0202,STR0202,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Plano de Simul. Terminado"###"Plano de Simul. Terminado"###"Plano de Simul. Terminado"
			"@!","Pertence('12')",X3_NAOALTERA_USADO,"IF(INCLUI,'2',TJQ->TJQ_TERMIN)",;  	//Picture//VALID//USADO//RELACAO
			"",1,X3_OBRIGAT_RESERV,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"N","V","R",X3_X3OBRIG,"",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			STR0203,STR0203,STR0203,;                   	//CBOX//CBOX SPA//CBOX ENG //"1=Sim;2=Não"###"1=Sim;2=Não"###"1=Sim;2=Não"
			"",""," ","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	//TJR
	Aadd(aSX3,{"TJR",Nil,"TJR_FILIAL","C",nTamFil,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0111,STR0111,STR0111,;  		//Decimal//Titulo//Titulo SPA//Titulo  //"Filial"###"Filial"###"Filial"
			STR0111,STR0111,STR0111,;//DESC//DESC//DESC //"Filial"###"Filial"###"Filial"
			"@!","",X3_NAOUSADO_RESERV,"",;  	//Picture//VALID//USADO//RELACAO
			"",1,X3_NAOUSADO_USADO,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"N","","","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			""," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"",""," ","033"," ","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TJR","02","TJR_CODORD","C",6,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0128,STR0128,STR0128,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Ordem"###"Ordem"###"Ordem"
			STR0204,STR0204,STR0204,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Codigo da Ordem do PAE"###"Codigo da Ordem do PAE"###"Codigo da Ordem do PAE"
			"@!","ExistChav('TJR',M->TJR_CODORD) .And. FreeForUse('TJR')",X3_NAOALTERA_USADO," ",;  	//Picture//VALID//USADO//RELACAO
			" ",1,X3_OBRIGAT_RESERV,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","A","R",X3_X3OBRIG,"",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			" "," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"","","","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TJR","03","TJR_CODPLA","C",6,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0091,STR0091,STR0091,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Plano"###"Plano"###"Plano"
			STR0205,STR0205,STR0205,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Código do Plano"###"Código do Plano"###"Código do Plano"
			"@!","MDT575CHKE('TJQ','M->TJR_CODPLA','TJQ->TJQ_CODPLA')",X3_NAOALTERA_USADO," ",;  	//Picture//VALID//USADO//RELACAO
			"TJQ",1,X3_OBRIGAT_RESERV,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","A","R",X3_X3OBRIG,"",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			" "," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"",""," ","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TJR","04","TJR_DATPLA","D",8,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0186,STR0186,STR0186,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Data Plano"###"Data Plano"###"Data Plano"
			STR0206,STR0206,STR0206,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Data de Geração da Ordem"###"Data de Geração da Ordem"###"Data de Geração da Ordem"
			"99/99/9999"," ",X3_EMUSO_USADO," ",;  	//Picture//VALID//USADO//RELACAO
			" ",1,X3_USADO_RESERV,"","S","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"N","A","R","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			" "," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"",""," ","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TJR","05","TJR_DATINP","D",8,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0207,STR0207,STR0207,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Data Prev."###"Data Prev."###"Data Prev."
			STR0208,STR0208,STR0208,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Data de Inicio Prevista"###"Data de Inicio Prevista"###"Data de Inicio Prevista"
			"99/99/9999"," ",X3_EMUSO_USADO," ",;  	//Picture//VALID//USADO//RELACAO
			"",1,X3_USADO_RESERV,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","A","R","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			"","","",;                   	//CBOX//CBOX SPA//CBOX ENG
			"",""," ","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TJR","06","TJR_DATINR","D",8,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0209,STR0209,STR0209,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Data Real."###"Data Real."###"Data Real."
			STR0210,STR0210,STR0210,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Data de Inicio Realizada"###"Data de Inicio Realizada"###"Data de Inicio Realizada"
			"99/99/9999","MDT815VAL(M->TJR_DATINR,M->TJR_DATFIN)",X3_EMUSO_USADO," ",;  	//Picture//VALID//USADO//RELACAO
			"",1,X3_USADO_RESERV,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"N","A","R","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			"","","",;                   	//CBOX//CBOX SPA//CBOX ENG
			"",""," ","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TJR","07","TJR_DATFIN","D",8,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0211,STR0211,STR0211,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Data Final."###"Data Final."###"Data Final."
			STR0192,STR0192,STR0192,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Data de Finalização"###"Data de Finalização"###"Data de Finalização"
			"99/99/9999","MDT815VAL(M->TJR_DATINR,M->TJR_DATFIN)",X3_EMUSO_USADO," ",;  	//Picture//VALID//USADO//RELACAO
			" ",1,X3_USADO_RESERV,"","S","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"N","A","R","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			" "," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"","","","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TJR","08","TJR_PLAEME","C",6,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0040,STR0040,STR0040,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"PAE"###"PAE"###"PAE"
			STR0212,STR0212,STR0212,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Cod. do Plano Aten. Emerg."###"Cod. do Plano Aten. Emerg."###"Cod. do Plano Aten. Emerg."
			"@!","MDT575CHKE('TJK','M->TJR_PLAEME','TJK->TJK_CODPLA')",X3_EMUSO_USADO," ",;  	//Picture//VALID//USADO//RELACAO
			"TJK",1,X3_USADO_RESERV,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","A","R","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			" "," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"",""," ","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TJR","09","TJR_DESPLA","C",80,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0041,STR0041,STR0041,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Descrição"###"Descrição"###"Descrição"
			STR0149,STR0149,STR0149,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Descrição do PAE"###"Descrição do PAE"###"Descrição do PAE"
			"@!"," ",X3_EMUSO_USADO,"IF(INCLUI,' ',POSICIONE( 'TJK', 1, xFilial('TJK') + TJR->TJR_PLAEME, 'TJK_DESPLA') )",;  	//Picture//VALID//USADO//RELACAO
			" ",1,X3_USADO_RESERV,"","S","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","V","V","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			" "," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"","","NGSEEK('TJK',TJR->TJR_PLAEME,1,'TJK->TJK_DESPLA')","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TJR","10","TJR_SEQUEN","C",3,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0112,STR0112,STR0112,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Sequência"###"Sequência"###"Sequência"
			STR0113,STR0113,STR0113,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Sequência da Simulação"###"Sequência da Simulação"###"Sequência da Simulação"
			"@!"," ",X3_EMUSO_USADO," ",;  	//Picture//VALID//USADO//RELACAO
			"",1,X3_USADO_RESERV,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"N","V"," ","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			"","","",;                   	//CBOX//CBOX SPA//CBOX ENG
			"",""," ","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TJR","11","TJR_DATSIM","D",8,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0213,STR0213,STR0213,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Data Simul."###"Data Simul."###"Data Simul."
			STR0214,STR0214,STR0214,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Data da Última Simulação"###"Data da Última Simulação"###"Data da Última Simulação"
			"99/99/9999"," ",X3_EMUSO_USADO," ",;  	//Picture//VALID//USADO//RELACAO
			" ",1,X3_USADO_RESERV,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"N","A","R","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			"","","",;                   	//CBOX//CBOX SPA//CBOX ENG
			"",""," ","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TJR","12","TJR_TERMIN","C",1,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0215,STR0215,STR0215,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Terminada"###"Terminada"###"Terminada"
			STR0216,STR0216,STR0216,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Indica Termino da O.S."###"Indica Termino da O.S."###"Indica Termino da O.S."
			"@!","Pertence('12')",X3_EMUSO_USADO," ",;  	//Picture//VALID//USADO//RELACAO
			"",1,X3_USADO_RESERV,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"N","A","R","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			STR0203,STR0203,STR0203,;                   	//CBOX//CBOX SPA//CBOX ENG //"1=Sim;2=Não"###"1=Sim;2=Não"###"1=Sim;2=Não"
			"",""," ","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TJR","13","TJR_SITUAC","C",1,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0131,STR0131,STR0131,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Situação"###"Situação"###"Situação"
			STR0217,STR0217,STR0217,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Indica Situação da O.S."###"Indica Situação da O.S."###"Indica Situação da O.S."
			"@!","Pertence('123')",X3_EMUSO_USADO,"IF(INCLUI,'3',TJR->TJR_SITUAC)",;  	//Picture//VALID//USADO//RELACAO
			"",1,X3_USADO_RESERV,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","A","R","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			STR0218,STR0218,STR0218,;                   	//CBOX//CBOX SPA//CBOX ENG //"1=Cancelado;2=Pendente;3=Liberado"###"1=Cancelado;2=Pendente;3=Liberado"###"1=Cancelado;2=Pendente;3=Liberado"
			"",""," ","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TJR","14","TJR_USUARI","C",15,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0133,STR0133,STR0133,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Usuário"###"Usuário"###"Usuário"
			STR0219,STR0219,STR0219,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Usuário que Finalizou"###"Usuário que Finalizou"###"Usuário que Finalizou"
			"@!"," ",X3_EMUSO_USADO," ",;  	//Picture//VALID//USADO//RELACAO
			"",1,X3_USADO_RESERV,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","V","R","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			"","","",;                   	//CBOX//CBOX SPA//CBOX ENG
			"",""," ","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TJR","15","TJR_OBSERV","M",10,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0156,STR0156,STR0156,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Observação"###"Observação"###"Observação"
			STR0220,STR0220,STR0220,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Observação da Ordem"###"Observação da Ordem"###"Observação da Ordem"
			" "," ",X3_EMUSO_USADO," ",;  	//Picture//VALID//USADO//RELACAO
			"",1,X3_USADO_RESERV,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"N","A","R","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			" "," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"",""," ","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	//TJS
	Aadd(aSX3,{"TJS",Nil,"TJS_FILIAL","C",nTamFil,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0111,STR0111,STR0111,;  		//Decimal//Titulo//Titulo SPA//Titulo  //"Filial"###"Filial"###"Filial"
			STR0111,STR0111,STR0111,;//DESC//DESC//DESC //"Filial"###"Filial"###"Filial"
			"@!","",X3_NAOUSADO_RESERV,"",;  	//Picture//VALID//USADO//RELACAO
			"",1,X3_NAOUSADO_USADO,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"N","","","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			""," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"",""," ","033"," ","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TJS","02","TJS_CODPLA","C",6,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0091,STR0091,STR0091,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Plano"###"Plano"###"Plano"
			STR0171,STR0171,STR0171,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Codigo do PAE"###"Codigo do PAE"###"Codigo do PAE"
			"@!","MDT575CHKE('TJK','M->TJS_CODPLA','TJK->TJK_CODPLA')",X3_NAOUSADO_RESERV," ",;  	//Picture//VALID//USADO//RELACAO
			"TJK",1,X3_USADO_RESERV,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","A","R","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			" "," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"","","","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TJS","03","TJS_DESPLA","C",40,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0041,STR0041,STR0041,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Descrição"###"Descrição"###"Descrição"
			STR0149,STR0149,STR0149,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Descrição do PAE"###"Descrição do PAE"###"Descrição do PAE"
			"@!"," ",X3_NAOUSADO_RESERV,"IF(INCLUI,' ',POSICIONE( 'TJK', 1, xFilial('TJK') + TJS->TJS_CODPLA, 'TJK_DESPLA') )",;  	//Picture//VALID//USADO//RELACAO
			" ",1,X3_USADO_RESERV,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","V","V","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			" "," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"","","NGSEEK('TJK',TJS->TJS_CODPLA,1,'TJK->TJK_DESPLA')","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TJS","04","TJS_CODACA","C",6,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0221,STR0221,STR0221,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Ação"###"Ação"###"Ação"
			STR0222,STR0222,STR0222,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Código do Plano de Ação"###"Código do Plano de Ação"###"Código do Plano de Ação"
			"@!"," ",X3_NAOALTERA_USADO," ",;  	//Picture//VALID//USADO//RELACAO
			" ",1,X3_USADO_RESERV,"","S","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"N","A","R","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			" "," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"",""," ","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TJS","05","TJS_DESACA","C",80,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0041,STR0041,STR0041,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Descrição"###"Descrição"###"Descrição"
			STR0223,STR0223,STR0223,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Desc. do Plano de Ação"###"Desc. do Plano de Ação"###"Desc. do Plano de Ação"
			"@!"," ",X3_EMUSO_USADO," ",;  	//Picture//VALID//USADO//RELACAO
			"",1,X3_USADO_RESERV,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","A","R","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			"","","",;                   	//CBOX//CBOX SPA//CBOX ENG
			"",""," ","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	//TJT
	Aadd(aSX3,{"TJT",Nil,"TJT_FILIAL","C",nTamFil,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0111,STR0111,STR0111,;  		//Decimal//Titulo//Titulo SPA//Titulo  //"Filial"###"Filial"###"Filial"
			STR0111,STR0111,STR0111,;//DESC//DESC//DESC //"Filial"###"Filial"###"Filial"
			"@!","",X3_NAOUSADO_RESERV,"",;  	//Picture//VALID//USADO//RELACAO
			"",1,X3_NAOUSADO_USADO,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"N","","","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			""," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"",""," ","033"," ","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TJT","02","TJT_CODPLA","C",6,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0091,STR0091,STR0091,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Plano"###"Plano"###"Plano"
			STR0171,STR0171,STR0171,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Codigo do PAE"###"Codigo do PAE"###"Codigo do PAE"
			"@!","MDT575CHKE('TJK','M->TJT_CODPLA','TJK->TJK_CODPLA')",X3_NAOALTERA_USADO," ",;  	//Picture//VALID//USADO//RELACAO
			"TJK",1,X3_USADO_RESERV,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","A","R","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			" "," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"","","","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TJT","03","TJT_DESPLA","C",80,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0041,STR0041,STR0041,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Descrição"###"Descrição"###"Descrição"
			STR0149,STR0149,STR0149,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Descrição do PAE"###"Descrição do PAE"###"Descrição do PAE"
			"@!"," ",X3_EMUSO_USADO,"IF(INCLUI,' ',POSICIONE( 'TJK', 1, xFilial('TJK') + TJT->TJT_CODPLA, 'TJK_DESPLA') )",;  	//Picture//VALID//USADO//RELACAO
			"",1,X3_USADO_RESERV,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","V","V","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			" "," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"","","NGSEEK('TJK',TJS->TJS_CODPLA,1,'TJK->TJK_DESPLA')","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TJT","04","TJT_CODPAR","C",nTamMat,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0224,STR0224,STR0224,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Participante"###"Participante"###"Participante"
			STR0225,STR0225,STR0225,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Código do Participante"###"Código do Participante"###"Código do Participante"
			"@!","MDT575CHKE('SRA','M->TJT_CODPAR','SRA->RA_MAT')",X3_NAOALTERA_USADO," ",;  	//Picture//VALID//USADO//RELACAO
			"SRA",1,X3_USADO_RESERV,"","S","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"N","A","R","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			" "," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"",""," ","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TJT","05","TJT_NOMPAR","C",30,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0107,STR0107,STR0107,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Nome"###"Nome"###"Nome"
			STR0226,STR0226,STR0226,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Nome do Participante"###"Nome do Participante"###"Nome do Participante"
			"@!"," ",X3_EMUSO_USADO,"IF(INCLUI,' ',NGSEEK('SRA',TJT->TJT_CODPAR,1,'SRA->RA_NOME') )",;  	//Picture//VALID//USADO//RELACAO
			"",1,X3_USADO_RESERV,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","V","V","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			"","","",;                   	//CBOX//CBOX SPA//CBOX ENG
			"","","NGSEEK('SRA',TJT->TJT_CODPAR,1,'SRA->RA_NOME')","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TJT","06","TJT_CODFUN","C",5,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0090,STR0090,STR0090,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Função"###"Função"###"Função"
			STR0227,STR0227,STR0227,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Código da Função"###"Código da Função"###"Código da Função"
			"@!","MDT575CHKE('SRJ','M->TJT_CODFUN','SRJ->RJ_FUNCAO')",X3_EMUSO_USADO," ",;  	//Picture//VALID//USADO//RELACAO
			"SRJ",1,X3_USADO_RESERV,"","S","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"N","A","R","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			" "," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"","lAltera"," ","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TJT","07","TJT_DESFUN","C",80,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0041,STR0041,STR0041,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Descrição"###"Descrição"###"Descrição"
			STR0228,STR0228,STR0228,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Descrição do Departamento"###"Descrição do Departamento"###"Descrição do Departamento"
			"@!"," ",X3_EMUSO_USADO,"IF(INCLUI,' ',POSICIONE( 'SRJ', 1, xFilial('SRJ') + TJT->TJT_CODFUN, 'RJ_DESC') )",;  	//Picture//VALID//USADO//RELACAO
			"",1,X3_USADO_RESERV,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","V","V","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			"","","",;                   	//CBOX//CBOX SPA//CBOX ENG
			"","","NGSEEK('SRJ',TJT->TJT_CODFUN,1,'SRJ->RJ_DESC')","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	//TJU
	Aadd(aSX3,{"TJU",Nil,"TJU_FILIAL","C",nTamFil,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0111,STR0111,STR0111,;  		//Decimal//Titulo//Titulo SPA//Titulo  //"Filial"###"Filial"###"Filial"
			STR0111,STR0111,STR0111,;//DESC//DESC//DESC //"Filial"###"Filial"###"Filial"
			"@!","",X3_NAOUSADO_RESERV,"",;  	//Picture//VALID//USADO//RELACAO
			"",1,X3_NAOUSADO_USADO,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"N","","","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			""," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"",""," ","033"," ","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	//Relação - TJQ
	Aadd(aSX3,{"TJU","02","TJU_ORDEM","C",6,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0128,STR0128,STR0128,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Ordem"###"Ordem"###"Ordem"
			STR0229,STR0229,STR0229,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Ordem do Plano Simul."###"Ordem do Plano Simul."###"Ordem do Plano Simul."
			"@!"," ",X3_EMUSO_USADO," ",;  	//Picture//VALID//USADO//RELACAO
			" ",1,X3_USADO_RESERV,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","V","R","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			" "," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"","","","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TJU","03","TJU_PLANO","C",6,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0091,STR0091,STR0091,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Plano"###"Plano"###"Plano"
			STR0093,STR0093,STR0093,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Plano de Simulação"###"Plano de Simulação"###"Plano de Simulação"
			"@!","MDT575CHKE('TJR','M->TJU_ORDEM+M->TJU_PLANO','TJR->TJR_CODORD+TJR->TJR_CODPLA')",X3_EMUSO_USADO," ",;  	//Picture//VALID//USADO//RELACAO
			"",1,X3_USADO_RESERV,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","V","R","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			" "," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"",""," ","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TJU","04","TJU_CHKLIS","C",6,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0044,STR0044,STR0044,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Checklist"###"Checklist"###"Checklist"
			STR0183,STR0183,STR0183,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Código do Checklist"###"Código do Checklist"###"Código do Checklist"
			"@!","MDT575CHKE('TJM','M->TJU_CHKLIS','TJM->TJM_CODCHK')",X3_EMUSO_USADO," ",;  	//Picture//VALID//USADO//RELACAO
			"TJM",1,X3_USADO_RESERV,""," ","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","A","R","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			" "," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"",""," ","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TJU","05","TJU_DESCHK","C",60,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0041,STR0041,STR0041,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Descrição"###"Descrição"###"Descrição"
			STR0130,STR0130,STR0130,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Descrição do Checklist"###"Descrição do Checklist"###"Descrição do Checklist"
			"@!"," ",X3_EMUSO_USADO,"IF(INCLUI,' ',POSICIONE( 'TJM', 1, xFilial('TJM') + TJU->TJU_CHKLIS, 'TJM_DESCHK') )",;  	//Picture//VALID//USADO//RELACAO
			"",1,X3_USADO_RESERV,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","V","V","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			"","","",;                   	//CBOX//CBOX SPA//CBOX ENG
			"","","NGSEEK('TJM',TJU->TJU_CHKLIS,1,'TJM->TJM_DESCHK')","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TJU","06","TJU_OK","C",2,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0131,STR0131,STR0131,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Situação"###"Situação"###"Situação"
			STR0132,STR0132,STR0132,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Situação do Checklist"###"Situação do Checklist"###"Situação do Checklist"
			"@!"," ",X3_EMUSO_USADO," ",;  	//Picture//VALID//USADO//RELACAO
			" ",1,X3_USADO_RESERV,""," ","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"N","A","R","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			" "," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"",""," ","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TJU","07","TJU_USUARI","C",nTamMat,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0133,STR0133,STR0133,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Usuário"###"Usuário"###"Usuário"
			STR0134,STR0134,STR0134,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Código do Usuário"###"Código do Usuário"###"Código do Usuário"
			"@!","MDT575CHKE('SRA','M->TJU_USUARI','SRA->RA_MAT')",X3_EMUSO_USADO," ",;  	//Picture//VALID//USADO//RELACAO
			"SRA",1,X3_USADO_RESERV,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","A","R","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			"","","",;                   	//CBOX//CBOX SPA//CBOX ENG
			"",""," ","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TJU","08","TJU_SEQCHK","C",3,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0112,STR0112,STR0112,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Sequência"###"Sequência"###"Sequência"
			STR0231,STR0231,STR0231,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Sequencia do CheckList"###"Sequencia do CheckList"###"Sequencia do CheckList"
			"@!"," ",X3_EMUSO_USADO," ",;  	//Picture//VALID//USADO//RELACAO
			" ",1,X3_USADO_RESERV,"","S","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"N","A","R","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			" "," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"",""," ","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TJU","09","TJU_OPCOES","C",1,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0135,STR0135,STR0135,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Tipo Opção"###"Tipo Opção"###"Tipo Opção"
			STR0232,STR0232,STR0232,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Tipo de Opção de Resposta"###"Tipo de Opção de Resposta"###"Tipo de Opção de Resposta"
			"@!","Pertence('123')",X3_EMUSO_USADO," ",;  	//Picture//VALID//USADO//RELACAO
			"",1,X3_USADO_RESERV,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","A","R","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			STR0137,STR0137,STR0137,;                   	//CBOX//CBOX SPA//CBOX ENG //"1=Sem Opções;2=Opção Exclusiva;3=Varias Opções"###"1=Sem Opções;2=Opção Exclusiva;3=Varias Opções"###"1=Sem Opções;2=Opção Exclusiva;3=Varias Opções"
			"",""," ","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	//TJV
	Aadd(aSX3,{"TJV",Nil,"TJV_FILIAL","C",nTamFil,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0111,STR0111,STR0111,;  		//Decimal//Titulo//Titulo SPA//Titulo  //"Filial"###"Filial"###"Filial"
			STR0111,STR0111,STR0111,;//DESC//DESC//DESC //"Filial"###"Filial"###"Filial"
			"@!","",X3_NAOUSADO_RESERV,"",;  	//Picture//VALID//USADO//RELACAO
			"",1,X3_NAOUSADO_USADO,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"N","","","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			""," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"",""," ","033"," ","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TJV","02","TJV_ORDEM","C",6,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0128,STR0128,STR0128,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Ordem"###"Ordem"###"Ordem"
			STR0233,STR0233,STR0233,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Ordem do Plano de Simul."###"Ordem do Plano de Simul."###"Ordem do Plano de Simul."
			"@!"," ",X3_EMUSO_USADO," ",;  	//Picture//VALID//USADO//RELACAO
			" ",1,X3_OBRIGAT_RESERV,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","V","R","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			" "," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"","","","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TJV","03","TJV_PLANO","C",6,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0091,STR0091,STR0091,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Plano"###"Plano"###"Plano"
			STR0234,STR0234,STR0234,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Plano Simulação"###"Plano Simulação"###"Plano Simulação"
			"@!"," ",X3_EMUSO_USADO," ",;  	//Picture//VALID//USADO//RELACAO
			"",1,X3_OBRIGAT_RESERV,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","A","R","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			" "," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"",""," ","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TJV","04","TJV_CHKLIS","C",6,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0044,STR0044,STR0044,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Checklist"###"Checklist"###"Checklist"
			STR0183,STR0183,STR0183,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Código do Checklist"###"Código do Checklist"###"Código do Checklist"
			"@!","",X3_EMUSO_USADO," ",;  	//Picture//VALID//USADO//RELACAO
			" ",1,X3_USADO_RESERV,""," ","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","A","R","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			" "," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"",""," ","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TJV","05","TJV_OPCAO","C",15,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0115,STR0115,STR0115,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Opção"###"Opção"###"Opção"
			STR0116,STR0116,STR0116,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Opção do Checklist"###"Opção do Checklist"###"Opção do Checklist"
			"@!"," ",X3_EMUSO_USADO," ",;  	//Picture//VALID//USADO//RELACAO
			"",1,X3_USADO_RESERV,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","A","R","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			"","","",;                   	//CBOX//CBOX SPA//CBOX ENG
			"",""," ","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TJV","06","TJV_RESPOS","C",10,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0235,STR0235,STR0235,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Resposta"###"Resposta"###"Resposta"
			STR0236,STR0236,STR0236,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Resposta da Opção do Chk."###"Resposta da Opção do Chk."###"Resposta da Opção do Chk."
			"@!"," ",X3_EMUSO_USADO,"",;  	//Picture//VALID//USADO//RELACAO
			" ",1,X3_USADO_RESERV,"","S","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","A","R","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			"","","",;                   	//CBOX//CBOX SPA//CBOX ENG
			"","MDT845Inf()"," ","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TJV","07","TJV_USUARI","C",nTamMat,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0133,STR0133,STR0133,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Usuário"###"Usuário"###"Usuário"
			STR0134,STR0134,STR0134,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Código do Usuário"###"Código do Usuário"###"Código do Usuário"
			"@!","MDT575CHKE('SRA','M->TJV_USUARI','RA->RA_MAT')",X3_EMUSO_USADO," ",;  	//Picture//VALID//USADO//RELACAO
			"SRA",1,X3_USADO_RESERV,""," ","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"N","A","R","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			" "," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"","","","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TJV","08","TJV_NOMUSU","C",80,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0107,STR0107,STR0107,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Nome"###"Nome"###"Nome"
			STR0237,STR0237,STR0237,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Nome do Usuário"###"Nome do Usuário"###"Nome do Usuário"
			"@!"," ",X3_EMUSO_USADO,"IF(INCLUI,' ',POSICIONE( 'SRA', 1, xFilial('SRA') + TJV->TJV_USUARI, 'RA_NOME') )",;  	//Picture//VALID//USADO//RELACAO
			"",1,X3_USADO_RESERV,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","V","V","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			"","","",;                   	//CBOX//CBOX SPA//CBOX ENG
			"","","","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TJV","09","TJV_TIPRES","C",1,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0166,STR0166,STR0166,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Tipo"###"Tipo"###"Tipo"
			STR0118,STR0118,STR0118,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Tipo de Resposta"###"Tipo de Resposta"###"Tipo de Resposta"
			"@!"," ",X3_EMUSO_USADO," ",;  	//Picture//VALID//USADO//RELACAO
			"",1,X3_USADO_RESERV,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","A","R","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			"","","",;                   	//CBOX//CBOX SPA//CBOX ENG
			"",""," ","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TJV","10","TJV_OPERAD","C",2,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0120,STR0120,STR0120,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Operador"###"Operador"###"Operador"
			STR0121,STR0121,STR0121,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Operador da Condição"###"Operador da Condição"###"Operador da Condição"
			"@!"," ",X3_EMUSO_USADO," ",;  	//Picture//VALID//USADO//RELACAO
			" ",1,X3_USADO_RESERV,""," ","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"N","A","R","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			" "," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"",""," ","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TJV","11","TJV_CONDIND","C",10,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0123,STR0123,STR0123,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Informação"###"Informação"###"Informação"
			STR0167,STR0167,STR0167,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Valor de Comparação"###"Valor de Comparação"###"Valor de Comparação"
			"@!"," ",X3_EMUSO_USADO," ",;  	//Picture//VALID//USADO//RELACAO
			"",1,X3_USADO_RESERV,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","A","R","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			"","","",;                   	//CBOX//CBOX SPA//CBOX ENG
			"",""," ","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TJV","12","TJV_OK","C",2,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0131,STR0131,STR0131,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Situação"###"Situação"###"Situação"
			STR0238,STR0238,STR0238,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Situação da Opção"###"Situação da Opção"###"Situação da Opção"
			"@!"," ",X3_EMUSO_USADO," ",;  	//Picture//VALID//USADO//RELACAO
			"",1,X3_USADO_RESERV,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","A","R","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			"","","",;                   	//CBOX//CBOX SPA//CBOX ENG
			"",""," ","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TJV","13","TJV_OBSERV","C",40,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0239,STR0239,STR0239,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Msg. Alerta"###"Msg. Alerta"###"Msg. Alerta"
			STR0240,STR0240,STR0240,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Mensagem de Alerta"###"Mensagem de Alerta"###"Mensagem de Alerta"
			"@!"," ",X3_EMUSO_USADO," ",;  	//Picture//VALID//USADO//RELACAO
			"",1,X3_USADO_RESERV,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","A","R","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			"","","",;                   	//CBOX//CBOX SPA//CBOX ENG
			"",""," ","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	//TJW
	Aadd(aSX3,{"TJW",Nil,"TJW_FILIAL","C",nTamFil,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0111,STR0111,STR0111,;  		//Decimal//Titulo//Titulo SPA//Titulo  //"Filial"###"Filial"###"Filial"
			STR0111,STR0111,STR0111,;//DESC//DESC//DESC //"Filial"###"Filial"###"Filial"
			"@!","",X3_NAOUSADO_RESERV,"",;  	//Picture//VALID//USADO//RELACAO
			"",1,X3_NAOUSADO_USADO,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"N","","","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			""," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"",""," ","033"," ","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TJW","02","TJW_CODPLA","C",6,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0091,STR0091,STR0091,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Plano"###"Plano"###"Plano"
			STR0171,STR0171,STR0171,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Codigo do PAE"###"Codigo do PAE"###"Codigo do PAE"
			"@!","MDT575CHKE('TJK','M->TJW_CODPLA','TJK->TJK_CODPLA')",X3_NAOUSADO_RESERV," ",;  	//Picture//VALID//USADO//RELACAO
			"TJK",1,X3_USADO_RESERV,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","V","R","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			" "," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"","","","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TJW","03","TJW_CODCON","C",6,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0096,STR0096,STR0096,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Contato"###"Contato"###"Contato"
			STR0241,STR0241,STR0241,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Cod. Contato Ext."###"Cod. Contato Ext."###"Cod. Contato Ext."
			"@!","ExistChav('TJW',M->TJW_CODCON)",X3_EMUSO_USADO," ",;  	//Picture//VALID//USADO//RELACAO
			"",1,X3_USADO_RESERV,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","A","R","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			" "," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"",""," ","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TJW","04","TJW_DESCON","C",40,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0041,STR0041,STR0041,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Descrição"###"Descrição"###"Descrição"
			STR0242,STR0242,STR0242,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Desc. Contato Ext."###"Desc. Contato Ext."###"Desc. Contato Ext."
			"@!","",X3_EMUSO_USADO," ",;  	//Picture//VALID//USADO//RELACAO
			" ",1,X3_USADO_RESERV,""," ","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","A","R","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			" "," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"","IsInCallStack('MDTA805')"," ","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TJW","05","TJW_FORNEC","C",nTamFor,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0243,STR0243,STR0243,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Fornecedor"###"Fornecedor"###"Fornecedor"
			STR0244,STR0244,STR0244,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Código do Fornecedor"###"Código do Fornecedor"###"Código do Fornecedor"
			"@!","EXISTCPO('SA2',M->TJW_FORNEC)",X3_EMUSO_USADO,"",;  	//Picture//VALID//USADO//RELACAO
			"SA2",1,X3_USADO_RESERV,"","S","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"N","A","R","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			"","","",;                   	//CBOX//CBOX SPA//CBOX ENG
			"",""," ","001","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TJW","06","TJW_LOJFOR","C",nTamLoj,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0411,STR0411,STR0411,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Fornecedor"###"Fornecedor"###"Fornecedor"
			STR0673,STR0673,STR0673,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Código do Fornecedor"###"Código do Fornecedor"###"Código do Fornecedor"
			"@!","",X3_EMUSO_USADO,"",;  	//Picture//VALID//USADO//RELACAO
			"",1,X3_USADO_RESERV,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"N","V","R","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			"","","",;                   	//CBOX//CBOX SPA//CBOX ENG
			"",""," ","002","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TJW","07","TJW_NOMFOR","C",40,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0107,STR0107,STR0107,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Nome"###"Nome"###"Nome"
			STR0245,STR0245,STR0245,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Nome do Fornecedor"###"Nome do Fornecedor"###"Nome do Fornecedor"
			"@!"," ",X3_EMUSO_USADO,"IF(INCLUI,' ',POSICIONE( 'SA2', 1, xFilial('SA2') + TJW->TJW_FORNEC + TJW->TJW_LOJFOR, 'A2_NOME') )",;  	//Picture//VALID//USADO//RELACAO
			" ",1,X3_USADO_RESERV,""," ","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"N","V","V","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			" "," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"","","","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TJW","08","TJW_FONE","C",15,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0246,STR0246,STR0246,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Fone"###"Fone"###"Fone"
			STR0247,STR0247,STR0247,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Número de Telefone"###"Número de Telefone"###"Número de Telefone"
			"@R (99) 9999-9999"," ",X3_EMUSO_USADO," ",;  	//Picture//VALID//USADO//RELACAO
			"",1,X3_USADO_RESERV,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","A","R","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			"","","",;                   	//CBOX//CBOX SPA//CBOX ENG
			"","IsInCallStack('MDTA805')"," ","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TJW","09","TJW_FAX","C",15,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0248,STR0248,STR0248,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Fax"###"Fax"###"Fax"
			STR0249,STR0249,STR0249,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Número de Fax"###"Número de Fax"###"Número de Fax"
			"@R (99) 9999-9999"," ",X3_EMUSO_USADO," ",;  	//Picture//VALID//USADO//RELACAO
			"",1,X3_USADO_RESERV,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","A","R","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			"","","",;                   	//CBOX//CBOX SPA//CBOX ENG
			"",""," ","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TJW","10","TJW_EMAIL","C",50,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0250,STR0250,STR0250,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"End. E-mail"###"End. E-mail"###"End. E-mail"
			STR0251,STR0251,STR0251,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Endereço de E-mail"###"Endereço de E-mail"###"Endereço de E-mail"
			"@S50"," ",X3_EMUSO_USADO," ",;  	//Picture//VALID//USADO//RELACAO
			"",1,X3_USADO_RESERV,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","A","R","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			"","","",;                   	//CBOX//CBOX SPA//CBOX ENG
			"","IsInCallStack('MDTA805')"," ","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	//TJX
	Aadd(aSX3,{"TJX",Nil,"TJX_FILIAL","C",nTamFil,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0111,STR0111,STR0111,;  		//Decimal//Titulo//Titulo SPA//Titulo  //"Filial"###"Filial"###"Filial"
			STR0111,STR0111,STR0111,;//DESC//DESC//DESC //"Filial"###"Filial"###"Filial"
			"@!","",X3_NAOUSADO_RESERV,"",;  	//Picture//VALID//USADO//RELACAO
			"",1,X3_NAOUSADO_USADO,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"N","","","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			""," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"",""," ","033"," ","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TJX","02","TJX_CODOCO","C",6,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0139,STR0139,STR0139,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Ocorrência"###"Ocorrência"###"Ocorrência"
			STR0140,STR0140,STR0140,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Código da Ocorrência"###"Código da Ocorrência"###"Código da Ocorrência"
			"@!"," ",X3_EMUSO_USADO,"MDT835TJXNum()",;  	//Picture//VALID//USADO//RELACAO
			" ",1,X3_OBRIGAT_RESERV,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","V","R",X3_X3OBRIG,"",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			" "," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"","","","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TJX","03","TJX_HORA","C",5,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0252,STR0252,STR0252,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Hora"###"Hora"###"Hora"
			STR0253,STR0253,STR0253,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Hora da Ocorrência"###"Hora da Ocorrência"###"Hora da Ocorrência"
			"99:99","NGVALHORA(M->TJX_HORA,.T.)",X3_EMUSO_USADO,"TIME()",;  	//Picture//VALID//USADO//RELACAO
			"",1,X3_OBRIGAT_RESERV,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","A","R",X3_X3OBRIG,"",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			" "," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"",""," ","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TJX","04","TJX_DATA","D",8,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0254,STR0254,STR0254,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Data"###"Data"###"Data"
			STR0255,STR0255,STR0255,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Data da Ocorrência"###"Data da Ocorrência"###"Data da Ocorrência"
			"99/99/9999","",X3_EMUSO_USADO,"dDataBase",;  	//Picture//VALID//USADO//RELACAO
			" ",1,X3_OBRIGAT_RESERV,""," ","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","A","R",X3_X3OBRIG,"",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			" "," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"",""," ","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TJX","05","TJX_CODPLA","C",6,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0147,STR0147,STR0147,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Cod. PAE"###"Cod. PAE"###"Cod. PAE"
			STR0141,STR0141,STR0141,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Código do PAE"###"Código do PAE"###"Código do PAE"
			"@!"," ",X3_EMUSO_USADO," ",;  	//Picture//VALID//USADO//RELACAO
			"TJK",1,X3_OBRIGAT_RESERV,"","S","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","A","R","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			"","","",;                   	//CBOX//CBOX SPA//CBOX ENG
			"",""," ","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TJX","06","TJX_DESPLA","C",80,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0041,STR0041,STR0041,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Descrição"###"Descrição"###"Descrição"
			STR0149,STR0149,STR0149,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Descrição do PAE"###"Descrição do PAE"###"Descrição do PAE"
			"@!"," ",X3_EMUSO_USADO,"IF(INCLUI,' ',POSICIONE( 'TJK', 1, xFilial('TJK') + TJX->TJX_CODPLA, 'TJK_DESPLA') )",;  	//Picture//VALID//USADO//RELACAO
			" ",1,X3_OBRIGAT_RESERV,"","S","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","V","V","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			"","","",;                   	//CBOX//CBOX SPA//CBOX ENG
			""," ","NGSEEK('TJK',TJX->TJX_CODPLA,1,'TJK->TJK_DESPLA')","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TJX","07","TJX_RESPON","C",nTamMat,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0153,STR0153,STR0153,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Responsável"###"Responsável"###"Responsável"
			STR0256,STR0256,STR0256,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Usuário Responsável"###"Usuário Responsável"###"Usuário Responsável"
			"@!","MDT575CHKE('SRA','M->TJX_RESPON','SRA->RA_MAT')",X3_EMUSO_USADO," ",;  	//Picture//VALID//USADO//RELACAO
			"SRA",1,X3_OBRIGAT_RESERV,"","S","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"N","A","R",X3_X3OBRIG,"",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			" "," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"","","","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TJX","08","TJX_NOME","C",80,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0107,STR0107,STR0107,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Nome"###"Nome"###"Nome"
			STR0257,STR0257,STR0257,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Nome do Usuário Resp."###"Nome do Usuário Resp."###"Nome do Usuário Resp."
			"@!"," ",X3_EMUSO_USADO,"IF(INCLUI,' ',POSICIONE( 'SRA', 1, xFilial('SRA') + TJX->TJX_RESPON, 'RA_NOME') )",;  	//Picture//VALID//USADO//RELACAO
			"",1,X3_USADO_RESERV,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","V","V","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			"","","",;                   	//CBOX//CBOX SPA//CBOX ENG
			"","","NGSEEK('SRA',TJX->TJX_RESPON,1,'SRA->RA_NOME')","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TJX","09","TJX_OBSERV","M",10,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0156,STR0156,STR0156,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Observação"###"Observação"###"Observação"
			STR0258,STR0258,STR0258,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Observação da Ocorrência"###"Observação da Ocorrência"###"Observação da Ocorrência"
			" "," ",X3_EMUSO_USADO," ",;  	//Picture//VALID//USADO//RELACAO
			"",1,X3_USADO_RESERV,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","A","R","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			"","","",;                   	//CBOX//CBOX SPA//CBOX ENG
			"",""," ","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	//TJY
	Aadd(aSX3,{"TJY",Nil,"TJY_FILIAL","C",nTamFil,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0111,STR0111,STR0111,;  		//Decimal//Titulo//Titulo SPA//Titulo  //"Filial"###"Filial"###"Filial"
			STR0111,STR0111,STR0111,;//DESC//DESC//DESC //"Filial"###"Filial"###"Filial"
			"@!","",X3_NAOUSADO_RESERV,"",;  	//Picture//VALID//USADO//RELACAO
			"",1,X3_NAOUSADO_USADO,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"N","","","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			""," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"",""," ","033"," ","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TJY","02","TJY_CODOCO","C",6,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0139,STR0139,STR0139,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Ocorrência"###"Ocorrência"###"Ocorrência"
			STR0140,STR0140,STR0140,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Código da Ocorrência"###"Código da Ocorrência"###"Código da Ocorrência"
			"@!"," ",X3_EMUSO_USADO," ",;  	//Picture//VALID//USADO//RELACAO
			" ",1,X3_OBRIGAT_RESERV,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","A","R","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			" "," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"","","","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TJY","03","TJY_MAT","C",nTamMat,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0133,STR0133,STR0133,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Usuário"###"Usuário"###"Usuário"
			STR0134,STR0134,STR0134,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Código do Usuário"###"Código do Usuário"###"Código do Usuário"
			"@!","MDT575CHKE('SRA','M->TJY_MAT','SRA->RA_MAT')",X3_EMUSO_USADO," ",;  	//Picture//VALID//USADO//RELACAO
			"SRA",1,X3_OBRIGAT_RESERV,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","A","R","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			" "," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"",""," ","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TJY","04","TJY_AVISAD","C",1,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0259,STR0259,STR0259,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Avisado?"###"Avisado?"###"Avisado?"
			STR0260,STR0260,STR0260,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Usuário Avisado?"###"Usuário Avisado?"###"Usuário Avisado?"
			"@!","Pertence('12')",X3_EMUSO_USADO,"",;  	//Picture//VALID//USADO//RELACAO
			" ",1,X3_USADO_RESERV,""," ","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","A","R","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			STR0203,STR0203,STR0203,;                   	//CBOX//CBOX SPA//CBOX ENG //"1=Sim;2=Não"###"1=Sim;2=Não"###"1=Sim;2=Não"
			"",""," ","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TJY","05","TJY_OBSERV","M",10,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0156,STR0156,STR0156,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Observação"###"Observação"###"Observação"
			STR0258,STR0258,STR0258,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Observação da Ocorrência"###"Observação da Ocorrência"###"Observação da Ocorrência"
			" "," ",X3_EMUSO_USADO," ",;  	//Picture//VALID//USADO//RELACAO
			"",1,X3_USADO_RESERV,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","A","R","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			"","","",;                   	//CBOX//CBOX SPA//CBOX ENG
			"",""," ","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TJY","06","TJY_DATA","D",8,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0261,STR0261,STR0261,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Data Aviso"###"Data Aviso"###"Data Aviso"
			STR0262,STR0262,STR0262,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Data de Aviso?"###"Data de Aviso?"###"Data de Aviso?"
			"99/99/9999","",X3_EMUSO_USADO," ",;  	//Picture//VALID//USADO//RELACAO
			" ",1,X3_USADO_RESERV,""," ","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","A","R","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			" "," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"",""," ","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TJY","07","TJY_HORA","C",5,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0263,STR0263,STR0263,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Hora Aviso?"###"Hora Aviso?"###"Hora Aviso?"
			STR0264,STR0264,STR0264,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Hora de Aviso?"###"Hora de Aviso?"###"Hora de Aviso?"
			"99:99","NGVALHORA(M->TJY_HORA,.T.)",X3_EMUSO_USADO," ",;  	//Picture//VALID//USADO//RELACAO
			"",1,X3_OBRIGAT_RESERV,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","A","R","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			" "," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"",""," ","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TJY","08","TJY_LOGIN","C",15,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0265,STR0265,STR0265,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Login"###"Login"###"Login"
			STR0266,STR0266,STR0266,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Login do Informante"###"Login do Informante"###"Login do Informante"
			"@!"," ",X3_EMUSO_USADO," ",;  	//Picture//VALID//USADO//RELACAO
			"",1,X3_USADO_RESERV,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","V","R","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			"","","",;                   	//CBOX//CBOX SPA//CBOX ENG
			"",""," ","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	//TJZ
	Aadd(aSX3,{"TJZ",Nil,"TJZ_FILIAL","C",nTamFil,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0111,STR0111,STR0111,;  		//Decimal//Titulo//Titulo SPA//Titulo  //"Filial"###"Filial"###"Filial"
			STR0111,STR0111,STR0111,;//DESC//DESC//DESC //"Filial"###"Filial"###"Filial"
			"@!","",X3_NAOUSADO_RESERV,"",;  	//Picture//VALID//USADO//RELACAO
			"",1,X3_NAOUSADO_USADO,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"N","","","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			""," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"",""," ","033"," ","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TJZ","02","TJZ_CODOCO","C",6,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0139,STR0139,STR0139,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Ocorrência"###"Ocorrência"###"Ocorrência"
			STR0140,STR0140,STR0140,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Código da Ocorrência"###"Código da Ocorrência"###"Código da Ocorrência"
			"@!"," ",X3_EMUSO_USADO," ",;  	//Picture//VALID//USADO//RELACAO
			" ",1,X3_OBRIGAT_RESERV,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","A","R","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			" "," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"","","","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TJZ","03","TJZ_CODRES","C",nTamRes,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0267,STR0267,STR0267,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Resíduo"###"Resíduo"###"Resíduo"
			STR0268,STR0268,STR0268,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Resíduo Gerado"###"Resíduo Gerado"###"Resíduo Gerado"
			"@!","MDT575CHKE('SB1','M->TJZ_CODRES','SB1->B1_COD')",X3_EMUSO_USADO," ",;  	//Picture//VALID//USADO//RELACAO
			"SB1",1,X3_OBRIGAT_RESERV,"","S","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","A","R","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			" "," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"",""," ","030","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TJZ","04","TJZ_DESCRE","C",20,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0269,STR0269,STR0269,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Desc. Resíduo"###"Desc. Resíduo"###"Desc. Resíduo"
			STR0270,STR0270,STR0270,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Descrição do Resíduo Gerado"###"Descrição do Resíduo Gerado"###"Descrição do Resíduo Gerado"
			"@!","",X3_EMUSO_USADO,"IF(INCLUI,'',POSICIONE( 'SB1', 1, xFilial('SB1') + TJZ->TJZ_CODRES, 'B1_DESC'))",;  	//Picture//VALID//USADO//RELACAO
			" ",1,X3_USADO_RESERV,""," ","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","V","V","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			"","","",;                   	//CBOX//CBOX SPA//CBOX ENG
			"",""," ","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TJZ","05","TJZ_UNIMED","C",2,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0271,STR0271,STR0271,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Unid. Medida"###"Unid. Medida"###"Unid. Medida"
			STR0272,STR0272,STR0272,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Unidade de Medida"###"Unidade de Medida"###"Unidade de Medida"
			"@!","MDT575CHKE('SAH','M->TJZ_UNIMED','SAH->AH_UNIMED')",X3_EMUSO_USADO," ",;  	//Picture//VALID//USADO//RELACAO
			"SAH",1,X3_USADO_RESERV,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","A","R","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			"","","",;                   	//CBOX//CBOX SPA//CBOX ENG
			"","lVisual"," ","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TJZ","06","TJZ_QTDE","N",10,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			2,STR0273,STR0273,STR0273,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Qtde. Resíd."###"Qtde. Resíd."###"Qtde. Resíd."
			STR0274,STR0274,STR0274,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Qtde. de Resíduos Gerad."###"Qtde. de Resíduos Gerad."###"Qtde. de Resíduos Gerad."
			"@E 999,999.99","",X3_EMUSO_USADO," ",;  	//Picture//VALID//USADO//RELACAO
			" ",1,X3_USADO_RESERV,""," ","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","A","R","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			" "," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"",""," ","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	//TKC
	Aadd(aSX3,{"TKC",Nil,"TKC_FILIAL","C",nTamFil,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0111,STR0111,STR0111,;  		//Decimal//Titulo//Titulo SPA//Titulo  //"Filial"###"Filial"###"Filial"
			STR0111,STR0111,STR0111,;//DESC//DESC//DESC //"Filial"###"Filial"###"Filial"
			"@!","",X3_NAOUSADO_RESERV,"",;  	//Picture//VALID//USADO//RELACAO
			"",1,X3_NAOUSADO_USADO,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"N","","","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			""," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"",""," ","033"," ","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TKC","02","TKC_CODOCO","C",6,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0139,STR0139,STR0139,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Ocorrência"###"Ocorrência"###"Ocorrência"
			STR0140,STR0140,STR0140,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Código da Ocorrência"###"Código da Ocorrência"###"Código da Ocorrência"
			"@!"," ",X3_EMUSO_USADO," ",;  	//Picture//VALID//USADO//RELACAO
			" ",1,X3_OBRIGAT_RESERV,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","A","R","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			" "," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"","","","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TKC","03","TKC_CODCON","C",6,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0096,STR0096,STR0096,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Contato"###"Contato"###"Contato"
			STR0275,STR0275,STR0275,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Cód. do Contato Externo"###"Cód. do Contato Externo"###"Cód. do Contato Externo"
			"@!"," ",X3_EMUSO_USADO," ",;  	//Picture//VALID//USADO//RELACAO
			"TJW",1,X3_OBRIGAT_RESERV,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","A","R","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			" "," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"",""," ","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TKC","04","TKC_AVISAD","C",1,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0276,STR0276,STR0276,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Contatado?"###"Contatado?"###"Contatado?"
			STR0277,STR0277,STR0277,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Foi Contatado?"###"Foi Contatado?"###"Foi Contatado?"
			"@!","",X3_EMUSO_USADO,"",;  	//Picture//VALID//USADO//RELACAO
			" ",1,X3_USADO_RESERV,""," ","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","A","R","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			STR0203,STR0203,STR0203,;                   	//CBOX//CBOX SPA//CBOX ENG //"1=Sim;2=Não"###"1=Sim;2=Não"###"1=Sim;2=Não"
			"","IsInCallStack('MDTA835')"," ","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TKC","05","TKC_DTCONT","D",8,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0278,STR0278,STR0278,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Data Contato"###"Data Contato"###"Data Contato"
			STR0279,STR0279,STR0279,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Data em que foi cantatado"###"Data em que foi cantatado"###"Data em que foi cantatado"
			"99/99/9999"," ",X3_EMUSO_USADO," ",;  	//Picture//VALID//USADO//RELACAO
			" ",1,X3_USADO_RESERV,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","A","R","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			"","","",;                   	//CBOX//CBOX SPA//CBOX ENG
			"","MDT835Visual()"," ","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TKC","06","TKC_HRCONT","C",5,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0280,STR0280,STR0280,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Hora Contato"###"Hora Contato"###"Hora Contato"
			STR0281,STR0281,STR0281,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Hora em que foi contatado"###"Hora em que foi contatado"###"Hora em que foi contatado"
			"99:99","AtVldHora(M->TKC_HRCONT)",X3_EMUSO_USADO," ",;  	//Picture//VALID//USADO//RELACAO
			" ",1,X3_USADO_RESERV,""," ","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","A","R","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			" "," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"","MDT835Visual()"," ","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TKC","07","TKC_DTCHEG","D",8,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0282,STR0282,STR0282,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Data Chegada"###"Data Chegada"###"Data Chegada"
			STR0283,STR0283,STR0283,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Data de Chegada"###"Data de Chegada"###"Data de Chegada"
			"99/99/9999","",X3_EMUSO_USADO," ",;  	//Picture//VALID//USADO//RELACAO
			" ",1,X3_USADO_RESERV,""," ","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","A","R","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			" "," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"","MDT840When()"," ","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TKC","08","TKC_HRCHEG","C",5,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0284,STR0284,STR0284,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Hora Chegada"###"Hora Chegada"###"Hora Chegada"
			STR0285,STR0285,STR0285,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Hora de Chegada"###"Hora de Chegada"###"Hora de Chegada"
			"99:99","AtVldHora(M->TKC_HRCHEG)",X3_EMUSO_USADO," ",;  	//Picture//VALID//USADO//RELACAO
			" ",1,X3_USADO_RESERV,""," ","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","A","R","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			" "," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"","MDT840When()"," ","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	
	//TKW
	Aadd(aSX3,{"TKW",Nil,"TKW_FILIAL","C",nTamFil,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0111,STR0111,STR0111,;  		//Decimal//Titulo//Titulo SPA//Titulo  //"Filial"###"Filial"###"Filial"
			STR0111,STR0111,STR0111,;//DESC//DESC//DESC //"Filial"###"Filial"###"Filial"
			"@!","",X3_NAOUSADO_RESERV,"",;  	//Picture//VALID//USADO//RELACAO
			"",1,X3_NAOUSADO_USADO,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"N","","","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			""," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"",""," ","033"," ","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TKW","02","TKW_CODPLA","C",6,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0040,STR0040,STR0040,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"PAE"###"PAE"###"PAE"
			STR0286,STR0286,STR0286,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Plano de Atend. Emerg."###"Plano de Atend. Emerg."###"Plano de Atend. Emerg."
			"@!","",X3_EMUSO_USADO," ",;  	//Picture//VALID//USADO//RELACAO
			"TJK",1,X3_USADO_RESERV,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","A","R","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			"","","",;                   	//CBOX//CBOX SPA//CBOX ENG
			""," "," ","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TKW","03","TKW_DESPLA","C",80,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0041,STR0041,STR0041,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Descrição"###"Descrição"###"Descrição"
			STR0149,STR0149,STR0149,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Descrição do PAE"###"Descrição do PAE"###"Descrição do PAE"
			"@!"," ",X3_EMUSO_USADO,"IF(INCLUI,' ',POSICIONE( 'TJK', 1, xFilial('TJK') + TKW->TKW_CODPLA, 'TJK_DESPLA') )",;  	//Picture//VALID//USADO//RELACAO
			" ",1,X3_USADO_RESERV,""," ","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","A","R","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			" "," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			""," ","NGSEEK('TJK',TKW->TKW_CODPLA,1,'TJK->TJK_DESPLA')","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TKW","04","TKW_CODOCO","C",6,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0139,STR0139,STR0139,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Ocorrência"###"Ocorrência"###"Ocorrência"
			STR0140,STR0140,STR0140,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Código da Ocorrência"###"Código da Ocorrência"###"Código da Ocorrência"
			"@!","",X3_EMUSO_USADO," ",;  	//Picture//VALID//USADO//RELACAO
			" ",1,X3_OBRIGAT_RESERV,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","A","R","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			" "," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"","","","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TKW","05","TKW_DATA","D",8,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0254,STR0254,STR0254,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Data"###"Data"###"Data"
			STR0255,STR0255,STR0255,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Data da Ocorrência"###"Data da Ocorrência"###"Data da Ocorrência"
			"99/99/9999","",X3_EMUSO_USADO," ",;  	//Picture//VALID//USADO//RELACAO
			" ",1,X3_USADO_RESERV,""," ","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","A","R","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			" "," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"",""," ","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TKW","06","TKW_HORA","C",5,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0252,STR0252,STR0252,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Hora"###"Hora"###"Hora"
			STR0287,STR0287,STR0287,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Hora da Ocorrência"###"Hora da Ocorrência"###"Hora da Ocorrência"
			"99:99","NGVALHORA(M->TKW_HORA,.T.)",X3_EMUSO_USADO," ",;  	//Picture//VALID//USADO//RELACAO
			" ",1,X3_USADO_RESERV,""," ","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","A","R","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			" "," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"",""," ","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	//TKX
	Aadd(aSX3,{"TKX",Nil,"TKX_FILIAL","C",nTamFil,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0111,STR0111,STR0111,;  		//Decimal//Titulo//Titulo SPA//Titulo  //"Filial"###"Filial"###"Filial"
			STR0111,STR0111,STR0111,;//DESC//DESC//DESC //"Filial"###"Filial"###"Filial"
			"@!","",X3_NAOUSADO_RESERV,"",;  	//Picture//VALID//USADO//RELACAO
			"",1,X3_NAOUSADO_USADO,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"N","","","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			""," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"",""," ","033"," ","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TKX","02","TKX_CODPLA","C",6,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0040,STR0040,STR0040,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"PAE"###"PAE"###"PAE"
			STR0286,STR0286,STR0286,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Plano de Atend. Emerg."###"Plano de Atend. Emerg."###"Plano de Atend. Emerg."
			"@!","",X3_EMUSO_USADO," ",;  	//Picture//VALID//USADO//RELACAO
			"TJK",1,X3_USADO_RESERV,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","A","R","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			"","","",;                   	//CBOX//CBOX SPA//CBOX ENG
			""," "," ","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TKX","03","TKX_CODOCO","C",6,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0139,STR0139,STR0139,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Ocorrência"###"Ocorrência"###"Ocorrência"
			STR0140,STR0140,STR0140,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Código da Ocorrência"###"Código da Ocorrência"###"Código da Ocorrência"
			"@!","",X3_EMUSO_USADO," ",;  	//Picture//VALID//USADO//RELACAO
			" ",1,X3_OBRIGAT_RESERV,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","A","R","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			" "," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"","","","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TKX","04","TKX_DTOCO","D",8,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0254,STR0254,STR0254,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Data"###"Data"###"Data"
			STR0255,STR0255,STR0255,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Data da Ocorrência"###"Data da Ocorrência"###"Data da Ocorrência"
			"99/99/9999","",X3_EMUSO_USADO," ",;  	//Picture//VALID//USADO//RELACAO
			" ",1,X3_USADO_RESERV,""," ","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","A","R","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			" "," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"",""," ","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TKX","05","TKX_HROCO","C",5,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0252,STR0252,STR0252,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Hora"###"Hora"###"Hora"
			STR0287,STR0287,STR0287,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Hora da Ocorrência"###"Hora da Ocorrência"###"Hora da Ocorrência"
			"99:99","NGVALHORA(M->TKX_HROCO,.T.)",X3_EMUSO_USADO," ",;  	//Picture//VALID//USADO//RELACAO
			" ",1,X3_USADO_RESERV,""," ","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","A","R","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			" "," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"",""," ","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TKX","06","TKX_CODACA","C",6,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0221,STR0221,STR0221,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Ação"###"Ação"###"Ação"
			STR0288,STR0288,STR0288,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Código da Ação do PAE"###"Código da Ação do PAE"###"Código da Ação do PAE"
			"@!"," ",X3_EMUSO_USADO," ",;  	//Picture//VALID//USADO//RELACAO
			" ",1,X3_USADO_RESERV,""," ","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","A","R","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			" "," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			""," "," ","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TKX","07","TKX_DESACA","C",80,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0041,STR0041,STR0041,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Descrição"###"Descrição"###"Descrição"
			STR0289,STR0289,STR0289,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Descrição da Ação do PAE"###"Descrição da Ação do PAE"###"Descrição da Ação do PAE"
			"@!","",X3_EMUSO_USADO," ",;  	//Picture//VALID//USADO//RELACAO
			" ",1,X3_USADO_RESERV,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","A","R","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			"","","",;                   	//CBOX//CBOX SPA//CBOX ENG
			""," ","NGSEEK('TJS',TKX->TKX_CODACA,1,'TJS->TJS_DESACA')","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TKX","08","TKX_CODPAC","C",6,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0069,STR0069,STR0069,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Plano Ação"###"Plano Ação"###"Plano Ação"
			STR0222,STR0222,STR0222,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Código do Plano de Ação"###"Código do Plano de Ação"###"Código do Plano de Ação"
			"@!","",X3_EMUSO_USADO," ",;  	//Picture//VALID//USADO//RELACAO
			" ",1,X3_OBRIGAT_RESERV,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","A","R","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			" "," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"","","","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TKX","09","TKX_OK","C",1,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0290,STR0290,STR0290,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Respondido"###"Respondido"###"Respondido"
			STR0291,STR0291,STR0291,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Identifica Medidas Resp."###"Identifica Medidas Resp."###"Identifica Medidas Resp."
			"@!"," ",X3_EMUSO_USADO," ",;  	//Picture//VALID//USADO//RELACAO
			" ",1,X3_USADO_RESERV,""," ","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","A","R","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			" "," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			""," "," ","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TKX","10","TKX_DTINIC","D",8,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0189,STR0189,STR0189,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Data Inicial"###"Data Inicial"###"Data Inicial"
			STR0292,STR0292,STR0292,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Data de Início da Ação"###"Data de Início da Ação"###"Data de Início da Ação"
			"99/99/9999","",X3_EMUSO_USADO," ",;  	//Picture//VALID//USADO//RELACAO
			" ",1,X3_USADO_RESERV,""," ","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","A","R","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			" "," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"",""," ","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TKX","11","TKX_DTFIM","D",8,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0293,STR0293,STR0293,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Data Termino"###"Data Termino"###"Data Termino"
			STR0294,STR0294,STR0294,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Data de Termino da Ação"###"Data de Termino da Ação"###"Data de Termino da Ação"
			"99/99/9999","",X3_EMUSO_USADO," ",;  	//Picture//VALID//USADO//RELACAO
			" ",1,X3_USADO_RESERV,""," ","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","A","R","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			" "," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"",""," ","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	//TKY
	Aadd(aSX3,{"TKY",Nil,"TKY_FILIAL","C",nTamFil,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0111,STR0111,STR0111,;  		//Decimal//Titulo//Titulo SPA//Titulo  //"Filial"###"Filial"###"Filial"
			STR0111,STR0111,STR0111,;//DESC//DESC//DESC //"Filial"###"Filial"###"Filial"
			"@!","",X3_NAOUSADO_RESERV,"",;  	//Picture//VALID//USADO//RELACAO
			"",1,X3_NAOUSADO_USADO,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"N","","","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			""," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"",""," ","033"," ","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
  Aadd(aSX3,{"TKY","02","TKY_CODOCO","C",6,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0139,STR0139,STR0139,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Ocorrência"###"Ocorrência"###"Ocorrência"
			STR0140,STR0140,STR0140,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Código da Ocorrência"###"Código da Ocorrência"###"Código da Ocorrência"
			"@!","",X3_EMUSO_USADO," ",;  	//Picture//VALID//USADO//RELACAO
			" ",1,X3_OBRIGAT_RESERV,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","A","R","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			" "," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"","","","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TKY","03","TKY_TIPENV","C",1,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0166,STR0166,STR0166,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Tipo"###"Tipo"###"Tipo"
			STR0295,STR0295,STR0295,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Tipo de Envolvido"###"Tipo de Envolvido"###"Tipo de Envolvido"
			"@!","NaoVazio() .AND. MDT835Limpa()",X3_EMUSO_USADO," ",;  	//Picture//VALID//USADO//RELACAO
			" ",1,X3_USADO_RESERV,""," ","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","A","R","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			STR0296,STR0296,STR0296,;                   	//CBOX//CBOX SPA//CBOX ENG //"1=Funcionário;2=Terceiro"###"1=Funcionário;2=Terceiro"###"1=Funcionário;2=Terceiro"
			"",""," ","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TKY","04","TKY_CODMAT","C",nTamMat,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0106,STR0106,STR0106,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Matrícula"###"Matrícula"###"Matrícula"
			STR0297,STR0297,STR0297,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Matrícula do Funcionário"###"Matrícula do Funcionário"###"Matrícula do Funcionário"
			"@!","MDT575CHKE('SRA','M->TKY_CODMAT','SRA->RA_MAT') .And. MDT835Nome()",X3_EMUSO_USADO," ",;  	//Picture//VALID//USADO//RELACAO
			"SRA",1,X3_USADO_RESERV,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","A","R","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			"","","",;                   	//CBOX//CBOX SPA//CBOX ENG
			"","MDT835When(1)"," ","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TKY","05","TKY_NOME","C",80,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0224,STR0224,STR0224,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Participante"###"Participante"###"Participante"
			STR0298,STR0298,STR0298,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Nome do Envolvido"###"Nome do Envolvido"###"Nome do Envolvido"
			"@!"," ",X3_EMUSO_USADO,"IF(INCLUI,' ',POSICIONE( 'SRA', 1, xFilial('SRA') + TKY->TKY_CODMAT, 'RA_NOME') )",;  	//Picture//VALID//USADO//RELACAO
			" ",1,X3_USADO_RESERV,""," ","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","A","R","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			" "," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"","MDT835When(2)","","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra

	//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
	//º	 BRIGADA	   º
	//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼	
	//TKL - Brigada
	Aadd(aSX3,{"TKL",Nil,"TKL_FILIAL","C",nTamFil,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0111,STR0111,STR0111,;  		//Decimal//Titulo//Titulo SPA//Titulo  //"Filial"###"Filial"###"Filial"
			STR0111,STR0111,STR0111,;//DESC//DESC//DESC //"Filial"###"Filial"###"Filial"
			"@!","",X3_NAOUSADO_RESERV,"",;  	//Picture//VALID//USADO//RELACAO
			"",1,X3_NAOUSADO_USADO,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"N","","","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			""," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"",""," ","033"," ","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TKL","02","TKL_BRIGAD","C",10,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0302,STR0302,STR0302,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Cod. Brigada"###"Cod. Brigada"###"Cod. Brigada"
			STR0303,STR0303,STR0303,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Codigo da Brigada"###"Codigo da Brigada"###"Codigo da Brigada"
			"@!","ValCodBrig()",X3_NAOALTERA_USADO," ",;  	//Picture//VALID//USADO//RELACAO
			"",1,X3_OBRIGAT_RESERV,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","A","R",X3_X3OBRIG,"",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			" "," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"",""," ","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TKL","03","TKL_DESC","C",40,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0304,STR0304,STR0304,;  		//Decimal//Titulo//Titulo SPA//Titulo ***** //"Desc. Brigada"###"Desc. Brigada"###"Desc. Brigada"
			STR0305,STR0305,STR0305,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Descrição da Brigada"###"Descrição da Brigada"###"Descrição da Brigada"
			"@!","",X3_EMUSO_USADO,"",;  	//Picture//VALID//USADO//RELACAO
			"",1,X3_OBRIGAT_RESERV,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","A","R",X3_X3OBRIG,"",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			" "," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"",""," ","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TKL","04","TKL_DTVIIN","D",8,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0306,STR0306,STR0306,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Vigên. Início"###"Vigên. Início"###"Vigên. Início"
			STR0307,STR0307,STR0307,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Data de Início da Vigência"###"Data de Início da Vigência"###"Data de Início da Vigência"
			"99/99/9999","NaoVazio() .AND. MDTDTVIG(M->TKL_DTVIIN,M->TKL_DTVIFI)",X3_EMUSO_USADO,"Ctod('//')",;  	//Picture//VALID//USADO//RELACAO
			"",1,X3_OBRIGAT_RESERV,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","A","R",X3_X3OBRIG,"",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			" "," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"",""," ","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TKL","05","TKL_DTVIFI","D",8,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0655,STR0655,STR0655,;  		//Decimal//Titulo//Titulo SPA//Titulo *****//"Vigência Fim"###"Vigência Fim"###"Vigência Fim" 
			STR0656,STR0656,STR0656,;        	//Decimal//Titulo//Titulo SPA//Titulo ***** //"Data de Fim da Vigência"###"Data de Fim da Vigência"###"Data de Fim da Vigência"
			"99/99/9999","NaoVazio() .AND. MDTDTVIG(M->TKL_DTVIIN,M->TKL_DTVIFI)",X3_EMUSO_USADO,"Ctod('//')",;  	//Picture//VALID//USADO//RELACAO
			"",1,X3_OBRIGAT_RESERV,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","A","R",X3_X3OBRIG,"",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			" "," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"",""," ","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
			
	//TKM - Componentes
	Aadd(aSX3,{"TKM",Nil,"TKM_FILIAL","C",nTamFil,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0111,STR0111,STR0111,;  		//Decimal//Titulo//Titulo SPA//Titulo  //"Filial"###"Filial"###"Filial"
			STR0111,STR0111,STR0111,;//DESC//DESC//DESC //"Filial"###"Filial"###"Filial"
			"@!","",X3_NAOUSADO_RESERV,"",;  	//Picture//VALID//USADO//RELACAO
			"",1,X3_NAOUSADO_USADO,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"N","","","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			""," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"",""," ","033"," ","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TKM","02","TKM_BRIGAD","C",10,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0025,STR0025,STR0025,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Brigada"###"Brigada"###"Brigada"
			STR0308,STR0308,STR0308,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Código da Brigada"###"Código da Brigada"###"Código da Brigada"
			"@!","MDT575CHKE('TKL','M->TKM_BRIGAD','TKL->TKL_BRIGAD')",X3_EMUSO_USADO," ",;  	//Picture//VALID//USADO//RELACAO
			"TKL",1,X3_OBRIGAT_RESERV,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","A","R",X3_X3OBRIG,"",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			" "," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"",""," ","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TKM","03","TKM_CODNIV","C",3,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0076,STR0076,STR0076,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Nível"###"Nível"###"Nível"
			STR0309,STR0309,STR0309,;        	//Decimal//Titulo//Titulo SPA//Titulo ***** //"Codigo do Nível"###"Codigo do Nível"###"Codigo do Nível"
			"@!"," ",X3_NAOALTERA_USADO,"cLocal",;  	//Picture//VALID//USADO//RELACAO
			"",1,X3_OBRIGAT_RESERV,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"N","A","R","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			" "," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"",""," ","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TKM","04","TKM_NIVEL","N",3,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0076,STR0076,STR0076,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Nível"###"Nível"###"Nível"
			STR0076,STR0076,STR0076,;        	//Decimal//Titulo//Titulo SPA//Titulo ***** //"Nível"###"Nível"###"Nível"
			"999"," ",X3_EMUSO_USADO," ",;  	//Picture//VALID//USADO//RELACAO
			"",1,X3_OBRIGAT_RESERV,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","A","R","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			" "," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"",""," ","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra 
	Aadd(aSX3,{"TKM","05","TKM_NIVSUP","C",3,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0310,STR0310,STR0310,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"C. Nivel Sup"###"C. Nivel Sup"###"C. Nivel Sup"
			STR0311,STR0311,STR0311,;        	//Decimal//Titulo//Titulo SPA//Titulo ***** //"Código do Nivel Superior"###"Código do Nivel Superior"###"Código do Nivel Superior"
			"@!"," ",X3_EMUSO_USADO," ",;  	//Picture//VALID//USADO//RELACAO
			"",1,X3_OBRIGAT_RESERV,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","A","R","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			" "," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"",""," ","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra 
	Aadd(aSX3,{"TKM","06","TKM_ORDEM","C",3,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0128,STR0128,STR0128,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Ordem"###"Ordem"###"Ordem"
			STR0312,STR0312,STR0312,;        	//Decimal//Titulo//Titulo SPA//Titulo ***** //"Define a posição do nível"###"Define a posição do nível"###"Define a posição do nível"
			"@!"," ",X3_NAOUSADO_USADO," ",;  	//Picture//VALID//USADO//RELACAO
			"",1,X3_OBRIGAT_RESERV,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","V","R","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			" "," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"",""," ","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TKM","07","TKM_MATFUN","C",nTamMat,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0313,STR0313,STR0313,;  		//Decimal//Titulo//Titulo SPA//Titulo ***** " //"Componente"###"Componente"###"Componente"
			STR0314,STR0314,STR0314,;        	//Decimal//Titulo//Titulo SPA//Titulo *****   //"Código do Componente"###"Código do Componente"###"Código do Componente"
			"999999","MDTVERFUN(M->TKM_MATFUN)",X3_NAOALTERA_USADO," ",;  	//Picture//VALID//USADO//RELACAO
			"SRA",1,X3_OBRIGAT_RESERV,"","S","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","A","R",X3_X3OBRIG,"",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			" "," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"",""," ","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TKM","08","TKM_NOMFUN","C",30,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0107,STR0107,STR0107,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Nome"###"Nome"###"Nome"
			STR0315,STR0315,STR0315,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Nome do Componente"###"Nome do Componente"###"Nome do Componente"
			"@!","",X3_EMUSO_USADO,"IF(INCLUI,' ',POSICIONE( 'SRA', 1, xFilial('SRA') + TKM->TKM_MATFUN, 'RA_NOME') ) ",;  	//Picture//VALID//USADO//RELACAO
			"",1,X3_USADO_RESERV,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","V","V","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			" "," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"",""," ","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TKM","09","TKM_DTINCLU","D",8,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0316,STR0316,STR0316,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Dt. Inclusão"###"Dt. Inclusão"###"Dt. Inclusão"
			STR0317,STR0317,STR0317,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Data de Inclusão"###"Data de Inclusão"###"Data de Inclusão"
			"99/99/9999","NaoVazio() .and. MDT560VIN(M->TKM_DTINCLU)",X3_EMUSO_USADO,"",;  	//Picture//VALID//USADO//RELACAO
			"",1,X3_OBRIGAT_RESERV,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","A","R",X3_X3OBRIG,"",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			""," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"",""," ","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TKM","10","TKM_DTSAIDA","D",8,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0318,STR0318,STR0318,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Dt. Saída"###"Dt. Saída"###"Dt. Saída"
			STR0319,STR0319,STR0319,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Data de Saída"###"Data de Saída"###"Data de Saída"
			"99/99/9999","MDT560VIN(M->TKM_DTSAIDA) .and. MDTDTVIG(M->TKM_DTINCLU,M->TKM_DTSAIDA)",X3_EMUSO_USADO,"",;  	//Picture//VALID//USADO//RELACAO
			"",1,X3_USADO_RESERV,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","A","R","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			""," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"",""," ","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TKM","11","TKM_FUNCAO","C",5,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0090,STR0090,STR0090,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Função"###"Função"###"Função"
			STR0320,STR0320,STR0320,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Função na Brigada"###"Função na Brigada"###"Função na Brigada"
			"@!","MDT575CHKE('TKU','M->TKM_FUNCAO','TKU->TKU_CODIGO')",X3_EMUSO_USADO," ",;  	//Picture//VALID//USADO//RELACAO
			"TKU",1,X3_OBRIGAT_RESERV,"","S","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","A","R",X3_X3OBRIG,"",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			""," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"",""," ","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TKM","12","TKM_DESFUN","C",20,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0321,STR0321,STR0321,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Desc. Função"###"Desc. Função"###"Desc. Função"
			STR0322,STR0322,STR0322,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Descrição da Função na Brigada"###"Descrição da Função na Brigada"###"Descrição da Função na Brigada"
			"@!"," ",X3_EMUSO_USADO,"IF(INCLUI,'',POSICIONE( 'TKU', 1, xFilial('TKU') + TKM->TKM_FUNCAO, 'TKU_DESC'))",;  	//Picture//VALID//USADO//RELACAO
			" ",1,X3_USADO_RESERV,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","V","V","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			""," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"",""," ","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TKM","13","TKM_TIPO","C",1,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0166,STR0166,STR0166,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Tipo"###"Tipo"###"Tipo"
			STR0323,STR0323,STR0323,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Tipo do Brigadista"###"Tipo do Brigadista"###"Tipo do Brigadista"
			"@!","PERTENCE('12')",X3_EMUSO_USADO,"IF(INCLUI,'1',TKM->TKM_TIPO)",;  	//Picture//VALID//USADO//RELACAO
			"",1,X3_OBRIGAT_RESERV,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","A","R",X3_X3OBRIG,"",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			STR0324,STR0324,STR0324,;                   	//CBOX//CBOX SPA//CBOX ENG //"1=Efetivo;2=Voluntário"
			"",""," ","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TKM","14","TKM_ATRIB","M",10,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0325,STR0325,STR0325,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Atribuições"###"Atribuições"###"Atribuições"
			STR0326,STR0326,STR0326,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Atribuições do Brigadista"###"Atribuições do Brigadista"###"Atribuições do Brigadista"
			"@!","",X3_EMUSO_USADO,"",;  	//Picture//VALID//USADO//RELACAO
			"",1,X3_USADO_RESERV,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","A","R","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			""," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG                 
			"",""," ","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
			
	//TKN - Exames
	Aadd(aSX3,{"TKN",Nil,"TKN_FILIAL","C",nTamFil,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0111,STR0111,STR0111,;  		//Decimal//Titulo//Titulo SPA//Titulo  //"Filial"###"Filial"###"Filial"
			STR0111,STR0111,STR0111,;//DESC//DESC//DESC //"Filial"###"Filial"###"Filial"
			"@!","",X3_NAOUSADO_RESERV,"",;  	//Picture//VALID//USADO//RELACAO
			"",1,X3_NAOUSADO_USADO,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"N","","","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			""," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"",""," ","033"," ","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra 
	Aadd(aSX3,{"TKN","02","TKN_BRIGAD","C",10,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0025,STR0025,STR0025,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Brigada"###"Brigada"###"Brigada"
			STR0308,STR0308,STR0308,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Código da Brigada"###"Código da Brigada"###"Código da Brigada"
			"@!","MDT575CHKE('TKL','M->TKN_BRIGAD','TKL->TKL_BRIGAD')",X3_EMUSO_USADO," ",;  	//Picture//VALID//USADO//RELACAO
			"TKL",1,X3_OBRIGAT_RESERV,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","A","R","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			" "," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"",""," ","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TKN","03","TKN_EXAME","C",nTamExa,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0327,STR0327,STR0327,;  		//Decimal//Titulo//Titulo SPA//Titulo ***** " //"Exame"###"Exame"###"Exame"
			STR0328,STR0328,STR0328,;        	//Decimal//Titulo//Titulo SPA//Titulo *****   //"Código do Exame"###"Código do Exame"###"Código do Exame"
			"@!","MDT575CHKE('TM4','M->TKN_EXAME','TM4->TM4_EXAME')",X3_EMUSO_USADO," ",;  	//Picture//VALID//USADO//RELACAO
			"TM4",1,X3_OBRIGAT_RESERV,"","S","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","A","R","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			" "," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"",""," ","048","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TKN","04","TKN_NOMEXA","C",40,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0329,STR0329,STR0329,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Nome Exame"###"Nome Exame"###"Nome Exame"
			STR0330,STR0330,STR0330,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Nome do Exame"###"Nome do Exame"###"Nome do Exame"
			"@!","",X3_EMUSO_USADO,"IF(INCLUI,' ',POSICIONE( 'TM4', 1, xFilial('TM4') + TKN->TKN_EXAME, 'TM4_NOMEXA') ) ",;  	//Picture//VALID//USADO//RELACAO
			"",1,X3_USADO_RESERV,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","V","V","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			" "," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"",""," ","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TKN","05","TKN_FAIXA","C",2,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0331,STR0331,STR0331,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Faixa"###"Faixa"###"Faixa"
			STR0332,STR0332,STR0332,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Faixa do Exame"###"Faixa do Exame"###"Faixa do Exame"
			"@!","MDT575CHKE('TMQ','M->TKN_FAIXA','TMQ->TMQ_FAIXA')",X3_EMUSO_USADO," ",;  	//Picture//VALID//USADO//RELACAO
			"TMQ",1,X3_OBRIGAT_RESERV,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","A","R","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			""," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"",""," ","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
			
	//TKO - Treinamento
	Aadd(aSX3,{"TKO",Nil,"TKO_FILIAL","C",nTamFil,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0111,STR0111,STR0111,;  		//Decimal//Titulo//Titulo SPA//Titulo  //"Filial"###"Filial"###"Filial"
			STR0111,STR0111,STR0111,;//DESC//DESC//DESC //"Filial"###"Filial"###"Filial"
			"@!","",X3_NAOUSADO_RESERV,"",;  	//Picture//VALID//USADO//RELACAO
			"",1,X3_NAOUSADO_USADO,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"N","","","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			""," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"",""," ","033"," ","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra 
	Aadd(aSX3,{"TKO","02","TKO_BRIGAD","C",10,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0025,STR0025,STR0025,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Brigada"###"Brigada"###"Brigada"
			STR0308,STR0308,STR0308,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Código da Brigada"###"Código da Brigada"###"Código da Brigada"
			"@!","MDT575CHKE('TKL','M->TKO_BRIGAD','TKL->TKL_BRIGAD')",X3_EMUSO_USADO," ",;  	//Picture//VALID//USADO//RELACAO
			"TKL",1,X3_OBRIGAT_RESERV,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","A","R","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			" "," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"",""," ","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TKO","03","TKO_CODTRE","C",4,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0082,STR0082,STR0082,;  		//Decimal//Titulo//Titulo SPA//Titulo ***** " //"Treinamento"###"Treinamento"###"Treinamento"
			STR0333,STR0333,STR0333,;        	//Decimal//Titulo//Titulo SPA//Titulo *****   //"Código do Treinamento"###"Código do Treinamento"###"Código do Treinamento"
			"@!","MDT560Trm()",X3_EMUSO_USADO," ",;  	//Picture//VALID//USADO//RELACAO
			"RA2",1,X3_OBRIGAT_RESERV,"","S","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","A","R","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			" "," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"",""," ","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TKO","04","TKO_DESTRE","C",30,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0334,STR0334,STR0334,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Desc. Trein."###"Desc. Trein."###"Desc. Trein."
			STR0335,STR0335,STR0335,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Descrição do Treinamento"###"Descrição do Treinamento"###"Descrição do Treinamento"
			"@!","",X3_EMUSO_USADO,"IF(INCLUI,' ',POSICIONE( 'RA2', 1, xFilial('RA2') + TKO->TKO_CODTRE, 'RA2_DESC') ) ",;  	//Picture//VALID//USADO//RELACAO
			"",1,X3_USADO_RESERV,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","V","V","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			" "," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"",""," ","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TKO","05","TKO_CURSO","C",4,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0108,STR0108,STR0108,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Curso"###"Curso"###"Curso"
			STR0336,STR0336,STR0336,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Curso do Treinamento"###"Curso do Treinamento"###"Curso do Treinamento"
			"@!","EXISTCPO('RA1',M->TKO_CURSO)",X3_EMUSO_USADO,"",;  	//Picture//VALID//USADO//RELACAO
			"RA2CUR",1,X3_OBRIGAT_RESERV,"","S","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","A","R","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			" "," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"","MDT560When()"," ","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME
			"","","",""}) 
	Aadd(aSX3,{"TKO","06","TKO_DESCUR","C",30,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0109,STR0109,STR0109,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Desc. Curso"###"Desc. Curso"###"Desc. Curso"
			STR0337,STR0337,STR0337,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Descrição do Curso do Treinamento"###"Descrição do Curso do Treinamento"###"Descrição do Curso do Treinamento"
			"@!","",X3_EMUSO_USADO,"IF(INCLUI,' ',POSICIONE( 'RA1', 1, xFilial('RA1') + TKO->TKO_CURSO, 'RA1_DESC') ) ",;  	//Picture//VALID//USADO//RELACAO
			"",1,X3_USADO_RESERV,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","V","V","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			" "," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"",""," ","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME
			"","","",""}) 
	Aadd(aSX3,{"TKO","07","TKO_DURTRE","N",7,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			2,STR0338,STR0338,STR0338,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Durac. Trein."###"Durac. Trein."###"Durac. Trein."
			STR0339,STR0339,STR0339,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Duração do Treinamento"###"Duração do Treinamento"###"Duração do Treinamento"
			"@!","",X3_EMUSO_USADO,"IF(INCLUI,' ',POSICIONE( 'RA2', 1, xFilial('RA2') + TKO->TKO_CODTRE, 'RA2_DURACA') ) ",;  	//Picture//VALID//USADO//RELACAO
			"",1,X3_USADO_RESERV,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","V","V","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			" "," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"",""," ","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TKO","08","TKO_UNITRE","C",1,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0340,STR0340,STR0340,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Unid. Durac."###"Unid. Durac."###"Unid. Durac."
			STR0341,STR0341,STR0341,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Unidade de Duração"###"Unidade de Duração"###"Unidade de Duração"
			"@!","",X3_EMUSO_USADO,"IF(INCLUI,' ',POSICIONE( 'RA2', 1, xFilial('RA2') + TKO->TKO_CODTRE, 'RA2_UNDURA') ) ",;  	//Picture//VALID//USADO//RELACAO
			"",1,X3_USADO_RESERV,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","V","V","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			" "," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"",""," ","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
			
	//TKQ - Agenda Reuniçoes
	Aadd(aSX3,{"TKQ",Nil,"TKQ_FILIAL","C",nTamFil,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0111,STR0111,STR0111,;  		//Decimal//Titulo//Titulo SPA//Titulo  //"Filial"###"Filial"###"Filial"
			STR0111,STR0111,STR0111,;//DESC//DESC//DESC //"Filial"###"Filial"###"Filial"
			"@!","",X3_NAOUSADO_RESERV,"",;  	//Picture//VALID//USADO//RELACAO
			"",1,X3_NAOUSADO_USADO,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"N","","","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			""," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"",""," ","033"," ","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra 
	Aadd(aSX3,{"TKQ","02","TKQ_BRIGAD","C",10,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0302,STR0302,STR0302,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Cod. Brigada"###"Cod. Brigada"###"Cod. Brigada"
			STR0303,STR0303,STR0303,;        	//Decimal//Titulo//Titulo SPA//Titulo ***** //"Codigo da Brigada"###"Codigo da Brigada"###"Codigo da Brigada"
			"@!","MDT575CHKE('TKL','M->TKQ_BRIGAD','TKL->TKL_BRIGAD')",X3_NAOALTERA_USADO," ",;  	//Picture//VALID//USADO//RELACAO
			"TKL",1,X3_OBRIGAT_RESERV,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","A","R",X3_X3OBRIG,"",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			" "," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"",""," ","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TKQ","03","TKQ_DTREUN","D",8,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0342,STR0342,STR0342,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Dt. Reunião"###"Dt. Reunião"###"Dt. Reunião"
			STR0343,STR0344,STR0344,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Data da Reunião da Brigada"###"Data de Reunião da Brigada"###"Data de Reunião da Brigada"
			"99/99/9999","NaoVazio()",X3_EMUSO_USADO,"",;  	//Picture//VALID//USADO//RELACAO
			"",1,X3_OBRIGAT_RESERV,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","A","R",X3_X3OBRIG,"",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			""," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"",""," ","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TKQ","04","TKQ_HRREUN","C",5,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0345,STR0345,STR0345,;  		//Decimal//Titulo//Titulo SPA//Titulo ***** //"Hora Reunião"###"Hora Reunião"###"Hora Reunião"
			STR0346,STR0346,STR0346,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Hora da Reunião"###"Hora da Reunião"###"Hora da Reunião"
			"99:99","NGValHora(M->TKQ_HRREUN,.T.)",X3_EMUSO_USADO," ",;  	//Picture//VALID//USADO//RELACAO
			"",1,X3_OBRIGAT_RESERV,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","A","R",X3_X3OBRIG,"",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			" "," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"",""," ","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TKQ","05","TKQ_TIPREU","C",1,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0347,STR0347,STR0347,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Tipo Reunião"###"Tipo Reunião"###"Tipo Reunião"
			STR0348,STR0348,STR0348,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Tipo da Reunião"###"Tipo da Reunião"###"Tipo da Reunião"
			"@!","PERTENCE('12')",X3_EMUSO_USADO,"IF(INCLUI,'1',TKQ->TKQ_TIPREU)",;  	//Picture//VALID//USADO//RELACAO
			"",1,X3_USADO_RESERV,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","A","R",X3_X3OBRIG,"",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			STR0349,STR0349,STR0349,;                   	//CBOX//CBOX SPA//CBOX ENG //"1=Ordinária;2=Extraordinária"
			"",""," ","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TKQ","06","TKQ_ASSUNT","C",60,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0350,STR0350,STR0350,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Assunto"###"Assunto"###"Assunto"
			STR0351,STR0351,STR0351,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Assunto da Reunião"###"Assunto da Reunião"###"Assunto da Reunião"
			"@!","",X3_EMUSO_USADO,"",;  	//Picture//VALID//USADO//RELACAO
			"",1,X3_USADO_RESERV,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","A","R","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			""," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"",""," ","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra		
	Aadd(aSX3,{"TKQ","07","TKQ_DTREAL","D",8,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0352,STR0352,STR0352,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Dt. Real"###"Dt. Real"###"Dt. Real"
			STR0353,STR0353,STR0353,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Data Real da Reunião da Brigada"###"Data Real da Reunião da Brigada"###"Data Real da Reunião da Brigada"
			"99/99/9999","NaoVazio()",X3_EMUSO_USADO,"",;  	//Picture//VALID//USADO//RELACAO
			"",1,X3_USADO_RESERV,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","A","R","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			""," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"",""," ","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TKQ","08","TKQ_HRREAL","C",5,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0354,STR0354,STR0354,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Hora Real"###"Hora Real"###"Hora Real"
			STR0355,STR0355,STR0355,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Hora Real da Reunião"###"Hora Real da Reunião"###"Hora Real da Reunião"
			"99:99","NGValHora(M->TKQ_HRREAL,.T.)",X3_EMUSO_USADO," ",;  	//Picture//VALID//USADO//RELACAO
			"",1,X3_USADO_RESERV,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","A","R","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			" "," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"",""," ","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TKQ","09","TKQ_DURAC","C",5,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0356,STR0356,STR0356,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Duração"###"Duração"###"Duração"
			STR0357,STR0357,STR0357,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Duração Real da Reunião"###"Duração Real da Reunião"###"Duração Real da Reunião"
			"99:99","",X3_EMUSO_USADO," ",;  	//Picture//VALID//USADO//RELACAO
			"",1,X3_USADO_RESERV,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","A","R","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			" "," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"",""," ","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TKQ","10","TKQ_LOCAL","C",60,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0358,STR0358,STR0358,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Local"###"Local"###"Local"
			STR0359,STR0359,STR0359,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Local da Reunião"###"Local da Reunião"###"Local da Reunião"
			"@!","",X3_EMUSO_USADO,"",;  	//Picture//VALID//USADO//RELACAO
			"",1,X3_USADO_RESERV,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","A","R","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			""," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"",""," ","","","N"," ",; 	 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TKQ","11","TKQ_ATA","M",10,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0360,STR0360,STR0360,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Ata Reunião"###"Ata Reunião"###"Ata Reunião"
			STR0361,STR0361,STR0361,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Ata da Reunião"###"Ata da Reunião"###"Ata da Reunião"
			" ","",X3_EMUSO_USADO,"",;  	//Picture//VALID//USADO//RELACAO
			"",1,X3_USADO_RESERV,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","A","R","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			""," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"",""," ","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
		
	//TKR - Participantes da Reunião
	
	Aadd(aSX3,{"TKR",Nil,"TKR_FILIAL","C",nTamFil,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0111,STR0111,STR0111,;  		//Decimal//Titulo//Titulo SPA//Titulo  //"Filial"###"Filial"###"Filial"
			STR0111,STR0111,STR0111,;//DESC//DESC//DESC //"Filial"###"Filial"###"Filial"
			"@!","",X3_NAOUSADO_RESERV,"",;  	//Picture//VALID//USADO//RELACAO
			"",1,X3_NAOUSADO_USADO,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"N","","","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			""," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"",""," ","033"," ","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra 
	Aadd(aSX3,{"TKR","02","TKR_BRIGAD","C",10,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0302,STR0302,STR0302,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Cod. Brigada"###"Cod. Brigada"###"Cod. Brigada"
			STR0303,STR0303,STR0303,;        	//Decimal//Titulo//Titulo SPA//Titulo ***** //"Codigo da Brigada"###"Codigo da Brigada"###"Codigo da Brigada"
			"@!","MDT575VTKL()",X3_EMUSO_USADO," ",;  	//Picture//VALID//USADO//RELACAO
			"TKL",1,X3_OBRIGAT_RESERV,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","A","R","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			" "," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"",""," ","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TKR","03","TKR_DTREUN","D",8,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0342,STR0342,STR0342,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Dt. Reunião"###"Dt. Reunião"###"Dt. Reunião"
			STR0362,STR0362,STR0362,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Data da Reunião"###"Data da Reunião"###"Data da Reunião"
			"99/99/9999"," ",X3_NAOALTERA_USADO,"M->TKQ_DTREAL",;  	//Picture//VALID//USADO//RELACAO
			"",1,X3_USADO_RESERV,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","A","R","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			" "," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"",""," ","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TKR","04","TKR_HRREUN","C",5,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0345,STR0345,STR0345,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Hora Reunião"###"Hora Reunião"###"Hora Reunião"
			STR0346,STR0346,STR0346,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Hora da Reunião"###"Hora da Reunião"###"Hora da Reunião"
			"99:99"," ",X3_NAOALTERA_USADO,"M->TKQ_HRREAL",;  	//Picture//VALID//USADO//RELACAO
			"",1,X3_USADO_RESERV,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","A","R","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			""," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"",""," ","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TKR","05","TKR_TIPPAR","C",1,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0363,STR0363,STR0363,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Tipo Part."###"Tipo Part."###"Tipo Part."
			STR0364,STR0364,STR0364,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Tipo do Participante"###"Tipo do Participante"###"Tipo do Participante"
			"@!","PERTENCE('12') .AND. MDT575VAL()",X3_EMUSO_USADO,"If(INCLUI,' ',TKR->TKR_TIPPAR)",;  	//Picture//VALID//USADO//RELACAO
			"",1,X3_USADO_RESERV,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","A","R","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			STR0365,STR0365,STR0365,;                   	//CBOX//CBOX SPA//CBOX ENG //"1=Brigadista;2=Externo"###"1=Brigadista;2=Externo"###"1=Brigadista;2=Externo"
			"",""," ","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TKR","06","TKR_FILPAR","C",nTamFil,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0369,STR0369,STR0369,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Filial Par."###"Filial Par."###"Filial Par."
			STR0370,STR0370,STR0370,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Filial do Brigadista"###"Filial do Brigadista"###"Filial do Brigadista"
			"@!","MDT575FLVL(M->TKR_FILPAR)",X3_EMUSO_USADO,"cFilAnt",;  	//Picture//VALID//USADO//RELACAO
			"XM0",1,X3_OBRIGAT_RESERV,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","A","R","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			""," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"","MDT575WHEN('TKR_FILPAR')"," ","033","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra	
	Aadd(aSX3,{"TKR","07","TKR_MAT","C",nTamMat,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0106,STR0106,STR0106,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Matrícula"###"Matrícula"###"Matrícula"
			STR0371,STR0371,STR0371,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Matrícula do Brigadista"###"Matrícula do Brigadista"###"Matrícula do Brigadista"
			"999999","MDT575CHKE('TKM','M->TKR_MAT','TKM->TKM_MATFUN') .AND. SitMdtFunc(M->TKR_MAT,.t.,.t.,.t.)",X3_EMUSO_USADO," ",;  	//Picture//VALID//USADO//RELACAO
			"TKMAGE",1,X3_OBRIGAT_RESERV,"","S","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","A","R","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			""," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"","MDT575WHEN('TKR_MAT')"," ","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TKR","08","TKR_NOME","C",30,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0372,STR0372,STR0372,;  		//Decimal//Titulo//Titulo SPA//Titulo ***** //"Nome Par."###"Nome Par."###"Nome Par."
			STR0373,STR0373,STR0373,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Nome do Brigadista"###"Nome do Brigadista"###"Nome do Brigadista"
			"@!"," ",X3_EMUSO_USADO," ",;  	//Picture//VALID//USADO//RELACAO
			"",1,X3_OBRIGAT_RESERV,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","A","R","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			" "," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"","MDT575WHEN('TKR_NOME')"," ","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra		
	Aadd(aSX3,{"TKR","09","TKR_COMPAR","C",1,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0366,STR0366,STR0366,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Compareceu?"###"Compareceu?"###"Compareceu?"
			STR0367,STR0367,STR0367,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Participante Compareceu?"###"Participante Compareceu?"###"Participante Compareceu?"
			"@!","PERTENCE('123')",X3_EMUSO_USADO,"If(INCLUI,' ',TKR->TKR_COMPAR)",;  	//Picture//VALID//USADO//RELACAO
			"",1,X3_USADO_RESERV,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","A","R","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			STR0368,STR0368,STR0368,;                   	//CBOX//CBOX SPA//CBOX ENG //"1=Sim;2=Falta Justificada;3=Falta Não Justificada"###"1=Sim;2=Falta Justificada;3=Falta Não Justificada"###"1=Sim;2=Falta Justificada;3=Falta Não Justificada"
			"",""," ","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	//TKS - Conjuntos Hidráulicos 
	Aadd(aSX3,{"TKS",Nil,"TKS_FILIAL","C",nTamFil,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0111,STR0111,STR0111,;  		//Decimal//Titulo//Titulo SPA//Titulo  //"Filial"###"Filial"###"Filial"
			STR0111,STR0111,STR0111,;//DESC//DESC//DESC //"Filial"###"Filial"###"Filial"
			"@!","",X3_NAOUSADO_RESERV,"",;  	//Picture//VALID//USADO//RELACAO
			"",1,X3_NAOUSADO_USADO,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"N","","","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			""," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"",""," ","033"," ","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra 
	Aadd(aSX3,{"TKS","02","TKS_CODCJN","C",10,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0101,STR0101,STR0101,;  		//Decimal//Titulo//Titulo SPA//Titulo ***** //"Cod. Cj. Hid."###"Cod. Cj. Hid."###"Cod. Cj. Hid."
			STR0375,STR0375,STR0375,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Codigo do Conjunto Hidráulico"###"Codigo do Conjunto Hidráulico"###"Codigo do Conjunto Hidráulico"
			"@!","EXISTCHAV('TKS',M->TKS_CODCJN)",X3_NAOALTERA_USADO," ",;  	//Picture//VALID//USADO//RELACAO
			" ",1,X3_OBRIGAT_RESERV,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","A","R",X3_X3OBRIG,"",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			" "," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"",""," ","","1","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TKS","03","TKS_BEM","C",nCodBem,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0376,STR0376,STR0376,;  		//Decimal//Titulo//Titulo SPA//Titulo ***** //"Bem"###"Bem"###"Bem"
			STR0377,STR0377,STR0377,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Codigo do Bem"###"Codigo do Bem"###"Codigo do Bem"
			"@!","MDT575CHKE('ST9','M->TKS_BEM','ST9->T9_CODBEM') .AND. MDT565LBEM()",X3_EMUSO_USADO," ",;  	//Picture//VALID//USADO//RELACAO
			"ST9",1,X3_USADO_RESERV,"","S","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","A","R","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			" "," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			""," "," ","","1","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra 
	Aadd(aSX3,{"TKS","04","TKS_DESCJN","C",40,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0041,STR0041,STR0041,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Des. Cj. Hid."###"Des. Cj. Hid."###"Des. Cj. Hid."
			STR0379,STR0379,STR0379,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Descrição do Conjunto Hidráulico"###"Descrição do Conjunto Hidráulico"###"Descrição do Conjunto Hidráulico"
			"@!","",X3_EMUSO_USADO,"IF(INCLUI,SPACE(40),POSICIONE( 'ST9', 1, xFilial('ST9') + TKS->TKS_CODCJN, 'T9_NOME') )",;  	//Picture//VALID//USADO//RELACAO
			"",1,X3_USADO_RESERV,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","A","R","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			" "," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"",""," ","","1","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TKS","05","TKS_FAMCJN","C",6,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0380,STR0380,STR0380,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Família"###"Família"###"Família"
			STR0381,STR0381,STR0381,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Família do Conjunto"###"Família do Conjunto"###"Família do Conjunto"
			"@!","MDT575CHKE('ST6','M->TKS_FAMCJN','ST6->T6_CODFAMI')",X3_EMUSO_USADO," ",;  	//Picture//VALID//USADO//RELACAO
			"ST6",1,X3_OBRIGAT_RESERV,"","S","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"N","A","R",X3_X3OBRIG,"",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			" "," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"","Empty(M->TKS_BEM)"," ","","1","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TKS","06","TKS_NFACJN","C",20,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0382,STR0382,STR0382,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Nome Família"###"Nome Família"###"Nome Família"
			STR0383,STR0383,STR0383,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Nome da Família do Conjunto Hidráulico"###"Nome da Família do Conjunto Hidráulico"###"Nome da Família do Conjunto Hidráulico"
			"@!","",X3_EMUSO_USADO,"IF(INCLUI,' ',POSICIONE( 'ST6', 1, xFilial('ST6') + TKS->TKS_FAMCJN, SUBSTR('T6_NOME',1,20)) )",;  	//Picture//VALID//USADO//RELACAO
			"",1,X3_USADO_RESERV,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"N","V","V","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			" "," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"","Empty(M->TKS_BEM)"," ","","1","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TKS","07","TKS_CCCJN","C",nCTT,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0384,STR0384,STR0384,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Centro Custo"###"Centro Custo"###"Centro Custo"
			STR0385,STR0385,STR0385,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Centro de Custo do Conjunto"###"Centro de Custo do Conjunto"###"Centro de Custo do Conjunto"
			"@!","MDT575CHKE('CTT','M->TKS_CCCJN','CTT->CTT_CUSTO')",X3_EMUSO_USADO," ",;  	//Picture//VALID//USADO//RELACAO
			"CTT",1,X3_OBRIGAT_RESERV,"","S","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"N","A","R",X3_X3OBRIG,"",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			" "," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"","Empty(M->TKS_BEM)"," ","004","1","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TKS","08","TKS_NCCCJN","C",20,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0386,STR0386,STR0386,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Nome C.C."###"Nome C.C."###"Nome C.C."
			STR0387,STR0387,STR0387,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Nome do Centro de Custo do Conjunto Hidráulico"###"Nome do Centro de Custo do Conjunto Hidráulico"###"Nome do Centro de Custo do Conjunto Hidráulico"
			"@!","",X3_EMUSO_USADO,"IF(INCLUI,' ',POSICIONE( 'CTT', 1, xFilial('CTT') + TKS->TKS_CCCJN, SUBSTR('CTT_DESC01',1,20)) )",;  	//Picture//VALID//USADO//RELACAO
			"",1,X3_USADO_RESERV,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"N","V","V","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			" "," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"","Empty(M->TKS_BEM)"," ","","1","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TKS","09","TKS_LOCCJN","C",40,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0388,STR0388,STR0388,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Localização"###"Localização"###"Localização"
			STR0389,STR0389,STR0389,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Localização do Conjunto"###"Localização do Conjunto"###"Localização do Conjunto"
			"@!","",X3_EMUSO_USADO," ",;  	//Picture//VALID//USADO//RELACAO
			"",1,X3_OBRIGAT_RESERV,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","A","R",X3_X3OBRIG,"",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			" "," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"",""," ","","1","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TKS","10","TKS_TURCJN","C",9,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0390,STR0390,STR0390,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Turno"###"Turno"###"Turno"
			STR0391,STR0391,STR0391,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Turno do Conjunto"###"Turno do Conjunto"###"Turno do Conjunto"
			"@!","MDT575CHKE('SH7','M->TKS_TURCJN','SH7->H7_CODIGO')",X3_EMUSO_USADO," ",;  	//Picture//VALID//USADO//RELACAO
			"SH7",1,X3_USADO_RESERV,"","S","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"N","A","R","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			" "," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"","Empty(M->TKS_BEM)"," ","","1","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TKS","11","TKS_NTUCJN","C",20,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0392,STR0392,STR0392,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Nome Turno"###"Nome Turno"###"Nome Turno"
			STR0393,STR0393,STR0393,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Nome do Turno do Conjunto Hidráulico"###"Nome do Turno do Conjunto Hidráulico"###"Nome do Turno do Conjunto Hidráulico"
			"@!","",X3_EMUSO_USADO,"IF(INCLUI,' ',POSICIONE( 'SH7', 1, xFilial('SH7') + TKS->TKS_TURCJN, 'H7_DESCRI') )",;  	//Picture//VALID//USADO//RELACAO
			"",1,X3_USADO_RESERV,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"N","V","V","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			" "," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"","Empty(M->TKS_BEM)"," ","","1","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TKS","12","TKS_MARCA","C",20,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0394,STR0394,STR0394,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Marca"###"Marca"###"Marca"
			STR0394,STR0394,STR0394,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Marca"###"Marca"###"Marca"
			"@!","",X3_EMUSO_USADO," ",;  	//Picture//VALID//USADO//RELACAO
			"",1,X3_USADO_RESERV,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"N","A","R","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			" "," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"",""," ","","2","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra 
	Aadd(aSX3,{"TKS","13","TKS_MODELO","C",10,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0395,STR0395,STR0395,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Modelo"###"Modelo"###"Modelo"
			STR0395,STR0395,STR0395,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Modelo"###"Modelo"###"Modelo"
			"@!","",X3_EMUSO_USADO," ",;  	//Picture//VALID//USADO//RELACAO
			"",1,X3_USADO_RESERV,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"N","A","R","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			" "," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"","Empty(M->TKS_BEM)"," ","","2","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TKS","14","TKS_CAPACI","N",12,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			3,STR0396,STR0396,STR0396,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Capacidade"###"Capacidade"###"Capacidade"
			STR0396,STR0396,STR0396,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Capacidade"###"Capacidade"###"Capacidade"
			"@E 99999999.999","",X3_EMUSO_USADO," ",;  	//Picture//VALID//USADO//RELACAO
			"",1,X3_USADO_RESERV,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"N","A","R","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			" "," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"",""," ","","2","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TKS","15","TKS_UNIMED","C",6,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0397,STR0397,STR0397,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Und. Medida"###"Und. Medida"###"Und. Medida"
			STR0272,STR0272,STR0272,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Unidade de Medida"###"Unidade de Medida"###"Unidade de Medida"
			"@!","EXISTCPO('SX5','62'+M->TKS_UNIMED)",X3_EMUSO_USADO," ",;  	//Picture//VALID//USADO//RELACAO
			"63",1,X3_USADO_RESERV,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"N","A","R","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			" "," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"",""," ","","2","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TKS","16","TKS_SITUAC","C",1,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0131,STR0131,STR0131,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Situação"###"Situação"###"Situação"
			STR0398,STR0398,STR0398,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Situação do Cjn. Hidr."###"Situação do Cjn. Hidr."###"Situação do Cjn. Hidr."
			"@!","Pertence('12')",X3_EMUSO_USADO,"If(Inclui,'1',TKS->TKS_SITUAC)",;  	//Picture//VALID//USADO//RELACAO
			" ",1,X3_OBRIGAT_RESERV,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"N","A","R",X3_X3OBRIG,"",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			STR0399,STR0399,STR0399,;                   	//CBOX//CBOX SPA//CBOX ENG //"1=Ativo;2=Inativo"###"1=Ativo;2=Inativo"###"1=Ativo;2=Inativo"
			"",""," ","","2","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TKS","17","TKS_DTMANU","D",8,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0400,STR0400,STR0400,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Dt. Ult. Manu"###"Dt. Ult. Manu"###"Dt. Ult. Manu"
			STR0401,STR0401,STR0401,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Data da Última Manutenção"###"Data da Última Manutenção"###"Data da Última Manutenção"
			"99/99/9999","",X3_EMUSO_USADO,"",;  	//Picture//VALID//USADO//RELACAO
			" ",1,X3_USADO_RESERV,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"N","A","R","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			"","","",;                   	//CBOX//CBOX SPA//CBOX ENG
			"",""," ","","2","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TKS","18","TKS_ANOFAB","C",4,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0402,STR0402,STR0402,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Ano Fabric."###"Ano Fabric."###"Ano Fabric."
			STR0403,STR0403,STR0403,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Ano da Fabricação"###"Ano da Fabricação"###"Ano da Fabricação"
			"9999","",X3_EMUSO_USADO,"",;  	//Picture//VALID//USADO//RELACAO
			" ",1,X3_USADO_RESERV,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"N","A","R","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			"","","",;                   	//CBOX//CBOX SPA//CBOX ENG
			"","Empty(M->TKS_BEM)"," ","","2","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TKS","19","TKS_DTCOMP","D",8,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0404,STR0404,STR0404,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Dt. Compra"###"Dt. Compra"###"Dt. Compra"
			STR0405,STR0405,STR0405,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Data da Compra"###"Data da Compra"###"Data da Compra"
			"99/99/9999","",X3_EMUSO_USADO,"dDataBase",;  	//Picture//VALID//USADO//RELACAO
			" ",1,X3_USADO_RESERV,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"N","A","R","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			"","","",;                   	//CBOX//CBOX SPA//CBOX ENG
			"","Empty(M->TKS_BEM)"," ","","2","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TKS","20","TKS_FABRIC","C",6,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0406,STR0406,STR0406,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Fabricante"###"Fabricante"###"Fabricante"
			STR0407,STR0407,STR0407,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Fabricante do Conjunto"###"Fabricante do Conjunto"###"Fabricante do Conjunto"
			"@!","MDT575CHKE('ST7','M->TKS_FABRIC','ST7->T7_FABRICA')",X3_EMUSO_USADO,"",;  	//Picture//VALID//USADO//RELACAO
			"ST7",1,X3_USADO_RESERV,"","S","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"N","A","R","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			"","","",;                   	//CBOX//CBOX SPA//CBOX ENG
			"","Empty(M->TKS_BEM)"," ","","2","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TKS","21","TKS_NOMFAB","C",40,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0408,STR0408,STR0408,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Nome Fabric."###"Nome Fabric."###"Nome Fabric."
			STR0409,STR0409,STR0409,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Nome Fabric. do Conjunto"###"Nome Fabric. do Conjunto"###"Nome Fabric. do Conjunto"
			"@!","",X3_EMUSO_USADO,"IF(INCLUI,' ',POSICIONE( 'ST7', 1, xFilial('ST7') + TKS->TKS_FABRIC, 'T7_NOME') )",;  	//Picture//VALID//USADO//RELACAO
			" ",1,X3_USADO_RESERV,""," ","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"N","V","V","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			"","","",;                   	//CBOX//CBOX SPA//CBOX ENG
			"","Empty(M->TKS_BEM)"," ","","2","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TKS","22","TKS_FORNEC","C",nTamFor,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0243,STR0243,STR0243,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Fornecedor"###"Fornecedor"###"Fornecedor"
			STR0410,STR0410,STR0410,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Fornecedor do Conjunto"###"Fornecedor do Conjunto"###"Fornecedor do Conjunto"
			"@!","MDT575CHKE('SA2','M->TKS_FORNEC','SA2->A2_COD')",X3_EMUSO_USADO,"",;  	//Picture//VALID//USADO//RELACAO
			"SA2",1,X3_USADO_RESERV,"","S","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"N","A","R","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			"","","",;                   	//CBOX//CBOX SPA//CBOX ENG
			"","Empty(M->TKS_BEM)"," ","001","2","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TKS","23","TKS_LOJA","C",nTamLoj,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0411,STR0411,STR0411,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Loja Fornec."###"Loja Fornec."###"Loja Fornec."
			STR0412,STR0412,STR0412,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Loja Fornec. do Conjunto"###"Loja Fornec. do Conjunto"###"Loja Fornec. do Conjunto"
			"@!","",X3_EMUSO_USADO,"IF(INCLUI,' ',POSICIONE( 'SA2', 1, xFilial('SA2') + TKS->TKS_FORNEC, 'A2_LOJA') )",;  	//Picture//VALID//USADO//RELACAO
			" ",1,X3_USADO_RESERV,""," ","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"N","A","R","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			"","","",;                   	//CBOX//CBOX SPA//CBOX ENG
			"","Empty(M->TKS_BEM)"," ","002","2","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TKS","24","TKS_NOMFOR","C",40,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0413,STR0413,STR0413,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Nome Fornec."###"Nome Fornec."###"Nome Fornec."
			STR0414,STR0414,STR0414,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Nome Fornec. do Conjunto"###"Nome Fornec. do Conjunto"###"Nome Fornec. do Conjunto"
			"@!","",X3_EMUSO_USADO,"IF(INCLUI,' ',POSICIONE( 'SA2', 1, xFilial('SA2') + TKS->TKS_FORNEC, 'A2_NOME') )",;  	//Picture//VALID//USADO//RELACAO
			" ",1,X3_USADO_RESERV,""," ","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"N","V","V","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			"","","",;                   	//CBOX//CBOX SPA//CBOX ENG
			"",""," ","","2","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	//TLB - Tipo de Inspeção
	Aadd(aSX3,{"TLB",Nil,"TLB_CATEGO","C",1,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0415,STR0415,STR0415,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Categoria"###"Categoria"###"Categoria"
			STR0415,STR0415,STR0415,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Categoria"###"Categoria"###"Categoria"
			"@!","PERTENCE('12') .AND. VLDFA545()",X3_EMUSO_USADO,"IF(INCLUI,' ',TLB->TLB_CATEGO)",;  	//Picture//VALID//USADO//RELACAO
			"",1,X3_OBRIGAT_RESERV,"","","",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","A","R",X3_X3OBRIG,"",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			STR0416,STR0416,STR0416,;                   	//CBOX//CBOX SPA//CBOX ENG //"1=Extintor;2=Conj. Hidr."
			"",""," ","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	//TKT - Família do tipo de inspeção
	Aadd(aSX3,{"TKT",Nil,"TKT_FILIAL","C",nTamFil,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0111,STR0111,STR0111,;  		//Decimal//Titulo//Titulo SPA//Titulo  //"Filial"###"Filial"###"Filial"
			STR0111,STR0111,STR0111,;//DESC//DESC//DESC //"Filial"###"Filial"###"Filial"
			"@!","",X3_NAOUSADO_RESERV,"",;  	//Picture//VALID//USADO//RELACAO
			"",1,X3_NAOUSADO_USADO,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"N","","","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			""," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"",""," ","033"," ","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra 
	Aadd(aSX3,{"TKT","02","TKT_INSPEC","C",10,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0417,STR0417,STR0417,;  		//Decimal//Titulo//Titulo SPA//Titulo ***** //"Inspeção"###"Inspeção"###"Inspeção"
			STR0418,STR0418,STR0418,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Codigo da Inspeção"###"Codigo da Inspeção"###"Codigo da Inspeção"
			"@!","MDT575CHKE('TK4','M->TKT_INSPEC','TK4->TK4_CODIGO')",X3_EMUSO_USADO," ",;  	//Picture//VALID//USADO//RELACAO
			"TK4",1,X3_OBRIGAT_RESERV,"","S","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","A","R",X3_X3OBRIG,"",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			" "," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"",""," ","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra 
	Aadd(aSX3,{"TKT","03","TKT_FAMILI","C",6,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0380,STR0380,STR0380,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Família"###"Família"###"Família"
			STR0419,STR0419,STR0419,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Família da Inspeção"###"Família da Inspeção"###"Família da Inspeção"
			"@!","MDT575CHKE('ST6','M->TKT_FAMILI','ST6->T6_CODFAMI')",X3_EMUSO_USADO," ",;  	//Picture//VALID//USADO//RELACAO
			"ST6",1,X3_OBRIGAT_RESERV,"","S","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","A","R",X3_X3OBRIG,"",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			" "," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"",""," ","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TKT","04","TKT_NOMFAM","C",40,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0041,STR0041,STR0041,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Descrição"###"Descrição"###"Descrição"
			STR0420,STR0420,STR0420,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Nome da Famíla da Inspeção"###"Nome da Famíla da Inspeção"###"Nome da Famíla da Inspeção"
			"@!","",X3_EMUSO_USADO,"IF(INCLUI,' ',POSICIONE( 'ST6', 1, xFilial('ST6') + TKT->TKT_FAMILI, 'T6_NOME') )",;  	//Picture//VALID//USADO//RELACAO
			"",1,X3_USADO_RESERV,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","V","V","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			" "," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"",""," ","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra 
	//TKU - Funções na Brigada
	Aadd(aSX3,{"TKU",Nil,"TKU_FILIAL","C",nTamFil,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0111,STR0111,STR0111,;  		//Decimal//Titulo//Titulo SPA//Titulo  //"Filial"###"Filial"###"Filial"
			STR0111,STR0111,STR0111,;//DESC//DESC//DESC //"Filial"###"Filial"###"Filial"
			"@!","",X3_NAOUSADO_RESERV,"",;  	//Picture//VALID//USADO//RELACAO
			"",1,X3_NAOUSADO_USADO,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"N","","","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			""," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"",""," ","033"," ","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TKU","02","TKU_CODIGO","C",5,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0090,STR0090,STR0090,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Cod. Função"###"Cod. Função"###"Cod. Função"
			STR0041,STR0041,STR0041,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Codigo da Função da Brigada"###"Codigo da Função da Brigada"###"Codigo da Função da Brigada"
			"@!","EXISTCHAV('TKU',M->TKU_CODIGO)",X3_NAOALTERA_USADO," ",;  	//Picture//VALID//USADO//RELACAO
			"",1,X3_OBRIGAT_RESERV,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","A","R",X3_X3OBRIG,"",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			" "," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"",""," ","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TKU","03","TKU_DESC","C",20,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0041,STR0041,STR0041,;  		//Decimal//Titulo//Titulo SPA//Titulo ***** //"Desc. Função"###"Desc. Função"###"Desc. Função"
			STR0423,STR0423,STR0423,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Descrição da Função da Brigada"###"Descrição da Função da Brigada"###"Descrição da Função da Brigada"
			"@!","",X3_EMUSO_USADO,"",;  	//Picture//VALID//USADO//RELACAO
			"",1,X3_OBRIGAT_RESERV,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","A","R",X3_X3OBRIG,"",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			" "," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"",""," ","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	//TLD - Ordem de Inspeção
	Aadd(aSX3,{"TLD",Nil,"TLD_CATEGO","C",1,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0415,STR0415,STR0415,;  		//Decimal//Titulo//Titulo SPA//Titulo ***** //"Categoria"###"Categoria"###"Categoria"
			STR0424,STR0424,STR0424,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Categoria Ordem de Inspeção"###"Categoria Ordem de Inspeção"###"Categoria Ordem de Inspeção"
			"@!","Pertence('12')",X3_NAOALTERA_USADO,"If(INCLUI,' ',TLD->TLD_CATEGO)",;  	//Picture//VALID//USADO//RELACAO
			"",1,X3_OBRIGAT_RESERV,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","A","R",X3_X3OBRIG,"",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			STR0425,STR0425,STR0425,;                   	//CBOX//CBOX SPA//CBOX ENG //"1=Extintores;2=Conj. Hidráulicos"
			"","A555LIMPA()"," ","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	//TLC - Plano de Inspecao
	Aadd(aSX3,{"TLC",Nil,"TLC_CATEGO","C",1,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0415,STR0415,STR0415,;  		//Decimal//Titulo//Titulo SPA//Titulo ***** //"Categoria"###"Categoria"###"Categoria"
			STR0422,STR0422,STR0422,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Categoria do Plano"###"Categoria do Plano"###"Categoria do Plano"
			"@!","Pertence('123')",X3_NAOALTERA_USADO,"If(INCLUI,' ',TLC->TLC_CATEGO)",;  	//Picture//VALID//USADO//RELACAO
			"",1,X3_OBRIGAT_RESERV,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","A","R",X3_X3OBRIG,"",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			STR0427,STR0427,STR0427,;                   	//CBOX//CBOX SPA//CBOX ENG //"1=Extintores;2=Conj. Hidráulicos;3=Ambos"
			"","A550LIMPA()"," ","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TLC",Nil,"TLC_CJNINI","C",10,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0428,STR0428,STR0428,;  		//Decimal//Titulo//Titulo SPA//Titulo ***** //"De Cjn. Hidr."###"De Cjn. Hidr."###"De Cjn. Hidr."
			STR0429,STR0429,STR0429,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"De Conjunto Hidráulico"###"De Conjunto Hidráulico"###"De Conjunto Hidráulico"
			"@!","A555DEATE('TKS',1)",X3_EMUSO_USADO,"If(INCLUI,Space(10),TLC->TLC_CJNINI)",;  	//Picture//VALID//USADO//RELACAO
			"TKS",1,X3_USADO_RESERV,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","A","R","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			" "," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"","M->TLC_CATEGO == '2' .or. M->TLC_CATEGO == '3'"," ","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TLC",Nil,"TLC_CJNFIM","C",10,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0430,STR0430,STR0430,;  		//Decimal//Titulo//Titulo SPA//Titulo ***** //"Ate Cjn. Hidr."###"Ate Cjn. Hidr."###"Ate Cjn. Hidr."
			STR0431,STR0431,STR0431,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Ate Conjunto Hidráulico"###"Ate Conjunto Hidráulico"###"Ate Conjunto Hidráulico"
			"@!","A555DEATE('TKS',2)",X3_EMUSO_USADO,"If(INCLUI,'ZZZZZZZZZZ',TLC->TLC_CJNFIM)",;  	//Picture//VALID//USADO//RELACAO
			"TKS",1,X3_OBRIGAT_RESERV,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","A","R",X3_X3OBRIG,"",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			" "," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"","M->TLC_CATEGO == '2' .or. M->TLC_CATEGO == '3'"," ","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TLC",Nil,"TLC_USUARI","C",25,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0432,STR0432,STR0432,;  		//Decimal//Titulo//Titulo SPA//Titulo ***** //"Usuario Resp"###"Usuario Resp"###"Usuario Resp"
			STR0433,STR0433,STR0433,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Usuario Responsavel Plano"###"Usuario Responsavel Plano"###"Usuario Responsavel Plano"
			"@!","",X3_EMUSO_USADO,"cUserName",;  	//Picture//VALID//USADO//RELACAO
			"",1,X3_USADO_RESERV,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","V","R","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			" "," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			""," "," ","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	
	//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
	//ºPREPARANDO ALTERACAO DO SX3 º
	//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼ 
	//TLB - Tipo de Inspecao
	aAdd(aSx3Alter,{"TLB","TLB_CODIGO","X3_TITULO" ,STR0436})//"Tp. Inspeção"
	aAdd(aSx3Alter,{"TLB","TLB_CODIGO","X3_TITSPA" ,STR0436})//"Tp. Inspeção"
	aAdd(aSx3Alter,{"TLB","TLB_CODIGO","X3_TITENG" ,STR0436})//"Tp. Inspeção"
	aAdd(aSx3Alter,{"TLB","TLB_PERIOD","X3_TITULO" ,STR0683})//"Period."
	aAdd(aSx3Alter,{"TLB","TLB_PERIOD","X3_TITSPA" ,STR0683})//"Period." 
	aAdd(aSx3Alter,{"TLB","TLB_PERIOD","X3_TITENG" ,STR0683})//"Period." 
	//TLC - Plano de Inspecao
	aAdd(aSx3Alter,{"TLC","TLC_EXTINI","X3_WHEN"   ,"M->TLC_CATEGO == '1' .or. M->TLC_CATEGO == '3'"})
	aAdd(aSx3Alter,{"TLC","TLC_EXTFIM","X3_WHEN"   ,"M->TLC_CATEGO == '1' .or. M->TLC_CATEGO == '3'"})
	aAdd(aSx3Alter,{"TLC","TLC_TIPINI","X3_WHEN"   ,"A550TROF3()"})
	//TLD - Ordem de Inspecao
	aAdd(aSx3Alter,{"TLD","TLD_CODEXT","X3_WHEN"   ,"A555TROF3()"})
	aAdd(aSx3Alter,{"TLD","TLD_CODEXT","X3_VALID"  ,"A555CHKCOD()"})
	aAdd(aSx3Alter,{"TLD","TLD_CODEXT","X3_TITULO" ,STR0434}) //"Cod. Sis. Ext."
	aAdd(aSx3Alter,{"TLD","TLD_CODEXT","X3_TITSPA" ,STR0434}) //"Cod. Sis. Ext."
	aAdd(aSx3Alter,{"TLD","TLD_CODEXT","X3_TITENG" ,STR0434}) //"Cod. Sis. Ext."
	aAdd(aSx3Alter,{"TLD","TLD_CODEXT","X3_DESCRIC",STR0435}) //"Cod. do Sis. de Extincao"
	aAdd(aSx3Alter,{"TLD","TLD_CODEXT","X3_DESCSPA",STR0435}) //"Cod. do Sis. de Extincao"
	aAdd(aSx3Alter,{"TLD","TLD_CODEXT","X3_DESCENG",STR0435}) //"Cod. do Sis. de Extincao"
	aAdd(aSx3Alter,{"TLD","TLD_DESEXT","X3_TITULO" ,STR0041}) //"Descrição"
	aAdd(aSx3Alter,{"TLD","TLD_DESEXT","X3_TITSPA" ,STR0041}) //"Descrição"
	aAdd(aSx3Alter,{"TLD","TLD_DESEXT","X3_TITENG" ,STR0041}) //"Descrição"
	aAdd(aSx3Alter,{"TLD","TLD_DESEXT","X3_DESCRIC",STR0437}) //"Desc. do Sis. de Extincao"
	aAdd(aSx3Alter,{"TLD","TLD_DESEXT","X3_DESCSPA",STR0437}) //"Desc. do Sis. de Extincao"
	aAdd(aSx3Alter,{"TLD","TLD_DESEXT","X3_DESCENG",STR0437}) //"Desc. do Sis. de Extincao"
	aAdd(aSx3Alter,{"TLD","TLD_DESEXT","X3_INIBRW" ,"MDT555R1(.T.)"})
	aAdd(aSx3Alter,{"TLD","TLD_DESTIP","X3_INIBRW" ,"MDT555R2(.T.)"})
	aAdd(aSx3Alter,{"TLD","TLD_CODTIP","X3_F3"	  ,"TLBCAT"})
	aAdd(aSx3Alter,{"TLD","TLD_DTRECA","X3_WHEN"   ,"M->TLD_CATEGO == '1'"})
	aAdd(aSx3Alter,{"TLD","TLD_ORDEM" ,"X3_TITULO" ,STR0128})//"Ordem"  
	aAdd(aSx3Alter,{"TLD","TLD_ORDEM" ,"X3_TITSPA" ,STR0128})//"Ordem"  
	aAdd(aSx3Alter,{"TLD","TLD_ORDEM" ,"X3_TITENG" ,STR0128})//"Ordem"
	aAdd(aSx3Alter,{"TLD","TLD_PLANO" ,"X3_RELACAO","If(INCLUI,'000000',TLD->TLD_PLANO)"})
	aAdd(aSx3Alter,{"TLD","TLD_PLANO" ,"X3_TITULO" ,STR0091})//"Plano" 
	aAdd(aSx3Alter,{"TLD","TLD_PLANO" ,"X3_TITSPA" ,STR0091})//"Plano" 
	aAdd(aSx3Alter,{"TLD","TLD_PLANO" ,"X3_TITENG" ,STR0091})//"Plano" 
	aAdd(aSx3Alter,{"TLD","TLD_CODTIP","X3_TITULO" ,STR0436})//"Tp. Inspeção" 
	aAdd(aSx3Alter,{"TLD","TLD_CODTIP","X3_TITSPA" ,STR0436})//"Tp. Inspeção" 
	aAdd(aSx3Alter,{"TLD","TLD_CODTIP","X3_TITENG" ,STR0436})//"Tp. Inspeção"
	aAdd(aSx3Alter,{"TLD","TLD_DESTIP","X3_TITULO" ,STR0041}) //"Descrição"
	aAdd(aSx3Alter,{"TLD","TLD_DESTIP","X3_TITSPA" ,STR0041}) //"Descrição"
	aAdd(aSx3Alter,{"TLD","TLD_DESTIP","X3_TITENG" ,STR0041}) //"Descrição"
	aAdd(aSx3Alter,{"TLD","TLD_CODUSU","X3_TITULO" ,STR0153}) //"Responsável"
	aAdd(aSx3Alter,{"TLD","TLD_CODUSU","X3_TITSPA" ,STR0153}) //"Responsável"
	aAdd(aSx3Alter,{"TLD","TLD_CODUSU","X3_TITENG" ,STR0153}) //"Responsável"
	aAdd(aSx3Alter,{"TLD","TLD_NOMUSU","X3_TITULO" ,STR0107}) //"Nome"
	aAdd(aSx3Alter,{"TLD","TLD_NOMUSU","X3_TITSPA" ,STR0107}) //"Nome"
	aAdd(aSx3Alter,{"TLD","TLD_NOMUSU","X3_TITENG" ,STR0107}) //"Nome"
	aAdd(aSx3Alter,{"TK5","TK5_REALIZ","X3_TITULO" ,STR0675}) //"Realizado"
	aAdd(aSx3Alter,{"TK5","TK5_REALIZ","X3_TITSPA" ,STR0675}) //"Realizado"
	aAdd(aSx3Alter,{"TK5","TK5_REALIZ","X3_TITENG" ,STR0675}) //"Realizado"
	aAdd(aSx3Alter,{"TLC","TLC_PLANO" ,"X3_TITULO" ,STR0091})//"Plano" 
	aAdd(aSx3Alter,{"TLC","TLC_PLANO" ,"X3_TITSPA" ,STR0091})//"Plano" 
	aAdd(aSx3Alter,{"TLC","TLC_PLANO" ,"X3_TITENG" ,STR0091})//"Plano"
	aAdd(aSx3Alter,{"TLC","TLC_USUARI","X3_TITULO" ,STR0153}) //"Responsável"
	aAdd(aSx3Alter,{"TLC","TLC_USUARI","X3_TITSPA" ,STR0153}) //"Responsável"
	aAdd(aSx3Alter,{"TLC","TLC_USUARI","X3_TITENG" ,STR0153}) //"Responsável"
	aAdd(aSx3Alter,{"TLC","TLC_TIPINI","X3_VALID"  ,"A555DEATE('TLB',1)"})
	aAdd(aSx3Alter,{"TLC","TLC_TIPFIM","X3_VALID"  ,"A555DEATE('TLB',2)"})
	aAdd(aSx3Alter,{"TLC","TLC_EXTINI","X3_VALID"  ,"A555DEATE('TLA',1)"})
	aAdd(aSx3Alter,{"TLC","TLC_EXTFIM","X3_VALID"  ,"A555DEATE('TLA',2)"})
	aAdd(aSx3Alter,{"TLC","TLC_CCINI" ,"X3_VALID"  ,"A555DEATE(cAliasCC,1)"})
	aAdd(aSx3Alter,{"TLC","TLC_CCFIM" ,"X3_VALID"  ,"A555DEATE(cAliasCC,2)"	})
	//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
	//ºPREPARANDO SX9 º
	//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼
	aADD(aSX9,   {"TJM","   ","TJH","TJM_CODCHK","TJH_CODCHK","S","1","N"," ","S","S"})
	aADD(aSX9,   {"TJM","   ","TJI","TJM_CODCHK","TJI_CODCHK","S","1","N"," ","S","S"})
	aADD(aSX9,   {"TJM","   ","TJN","TJM_CODCHK","TJN_CODCHK","S","1","N"," ","S","S"})
	aADD(aSX9,   {"TJM","   ","TJP","TJM_CODCHK","TJP_CODCHK","S","1","N"," ","S","S"})
	aADD(aSX9,   {"TJM","   ","TJU","TJM_CODCHK","TJU_CHKLIS","S","1","N"," ","S","S"})
	aADD(aSX9,   {"TJM","   ","TJV","TJM_CODCHK","TJV_CHKLIS","S","1","N"," ","S","S"})
	
	aADD(aSX9,   {"TJK","   ","TJI","TJK_CODPLA","TJI_PLANO" ,"S","1","N"," ","S","S"})
	aADD(aSX9,   {"TJK","   ","TJJ","TJK_CODPLA","TJJ_CODPLA","S","1","N"," ","S","S"})
	aADD(aSX9,   {"TJK","   ","TJL","TJK_CODPLA","TJL_CODPLA","S","1","N"," ","S","S"})
	aADD(aSX9,   {"TJK","   ","TJO","TJK_CODPLA","TJO_CODPLA","S","1","N"," ","S","S"})
	aADD(aSX9,   {"TJK","   ","TJP","TJK_CODPLA","TJP_CODPLA","S","1","N"," ","S","S"})
	aADD(aSX9,   {"TJK","   ","TJQ","TJK_CODPLA","TJQ_PLAINI","S","1","N"," ","S","S"})
	aADD(aSX9,   {"TJK","   ","TJQ","TJK_CODPLA","TJQ_PLAFIM","S","1","N"," ","S","S"})
	aADD(aSX9,   {"TJK","   ","TJR","TJK_CODPLA","TJR_PLAEME","S","1","N"," ","S","S"})
	aADD(aSX9,   {"TJK","   ","TJS","TJK_CODPLA","TJS_CODPLA","S","1","N"," ","S","S"})
	aADD(aSX9,   {"TJK","   ","TJT","TJK_CODPLA","TJT_CODPLA","S","1","N"," ","S","S"})
	aADD(aSX9,   {"TJK","   ","TJW","TJK_CODPLA","TJW_CODPLA","S","1","N"," ","S","S"})
	aADD(aSX9,   {"TJK","   ","TJX","TJK_CODPLA","TJX_CODPLA","S","1","N"," ","S","S"})
	aADD(aSX9,   {"TJK","   ","TKW","TJK_CODPLA","TKW_CODPLA","S","1","N"," ","S","S"})
	aADD(aSX9,   {"TJK","   ","TKX","TJK_CODPLA","TKX_CODPLA","S","1","N"," ","S","S"})
		
	aADD(aSX9,   {"TJX","   ","TJJ","TJX_CODOCO","TJJ_CODOCO","S","1","N"," ","S","S"})
	aADD(aSX9,   {"TJX","   ","TJY","TJX_CODOCO","TJY_CODOCO","S","1","N"," ","S","S"})
	aADD(aSX9,   {"TJX","   ","TJZ","TJX_CODOCO","TJZ_CODOCO","S","1","N"," ","S","S"})
	aADD(aSX9,   {"TJX","   ","TKC","TJX_CODOCO","TKC_CODOCO","S","1","N"," ","S","S"})
	aADD(aSX9,   {"TJX","   ","TKW","TJX_CODOCO","TKW_CODOCO","S","1","N"," ","S","S"})
	aADD(aSX9,   {"TJX","   ","TKX","TJX_CODOCO","TKX_CODOCO","S","1","N"," ","S","S"})
	aADD(aSX9,   {"TJX","   ","TKY","TJX_CODOCO","TKY_CODOCO","S","1","N"," ","S","S"})
		
	aADD(aSX9,   {"SH7","   ","TJO","H7_CODIGO" ,"TJO_CODCAL","S","1","N"," ","S","S"})
		
	aADD(aSX9,   {"TJQ","   ","TJR","TJQ_CODPLA","TJR_CODPLA","S","1","N"," ","S","S"})
	
	aADD(aSX9,   {"SRA","   ","TJK","RA_MAT"	  ,"TJK_ELABOR","S","1","N"," ","S","S"})
	aADD(aSX9,   {"SRA","   ","TJK","RA_MAT"	  ,"TJK_RESPON","S","1","N"," ","S","S"})
	aADD(aSX9,   {"SRA","   ","TJT","RA_MAT"	  ,"TJT_CODPAR","S","1","N"," ","S","S"})
	aADD(aSX9,   {"SRA","   ","TJX","RA_MAT" 	  ,"TJX_RESPON","S","1","N"," ","S","S"})
	aADD(aSX9,   {"SRA","   ","TJY","RA_MAT"     ,"TJY_MAT"   ,"S","1","N"," ","S","S"})
	aADD(aSX9,   {"SRA","   ","TKM","RA_MAT"     ,"TKM_MATFUN","S","1","N"," ","S","S"})
	aADD(aSX9,   {"SRA","   ","TKY","RA_MAT"     ,"TKY_CODMAT","S","1","N"," ","S","S"})
	aADD(aSX9,   {"SRA","   ","TKR","RA_MAT"     ,"TKR_MAT"   ,"S","1","N"," ","S","S"})
		
	aADD(aSX9,   {"SRJ","   ","TJT","RJ_FUNCAO" ,"TJT_CODFUN","S","1","N"," ","S","S"})
	
	aADD(aSX9,   {"TJR","   ","TJU","TJR_CODORD" ,"TJU_ORDEM" ,"S","1","N"," ","S","S"})
	aADD(aSX9,   {"TJR","   ","TJU","TJR_CODPLA","TJU_PLANO" ,"S","1","N"," ","S","S"})
	aADD(aSX9,   {"TJR","   ","TJV","TJR_CODORD" ,"TJV_ORDEM" ,"S","1","N"," ","S","S"})
	aADD(aSX9,   {"TJR","   ","TJV","TJR_CODPLA","TJV_PLANO" ,"S","1","N"," ","S","S"})
		
	aADD(aSX9,   {"SA2","   ","TJW","A2_COD+A2_LOJA","TJW_FORNEC+TJW_LOJFOR","S","1","N"," ","S","S"})
	aADD(aSX9,   {"SA2","   ","TKS","A2_COD+A2_LOJA","TKS_FORNEC+TKS_LOJA"  ,"S","1","N"," ","S","S"})
		
	aADD(aSX9,   {"SB1","   ","TJZ","B1_COD"	  ,"TJZ_CODRES","S","1","N"," ","S","S"})
	
	aADD(aSX9,   {"SAH","   ","TJZ","AH_UNIMED" ,"TJZ_UNIMED","S","1","N"," ","S","S"})
	
	aADD(aSX9,   {"TJW","   ","TKC","TJW_CODCON","TKC_CODCON","S","1","N"," ","S","S"})
	
	aADD(aSX9,   {"TJS","   ","TKX","TJS_CODACA","TKX_CODACA","S","1","N"," ","S","S"})
	
	aADD(aSX9,   {"TNI","   ","TKX","TNI_CODPLA","TKX_CODPAC","S","1","N"," ","S","S"})
	
	
	aADD(aSX9,   {"TKL","   ","TKM","TKL_BRIGAD","TKM_BRIGAD","S","1","N"," ","S","S"})
	aADD(aSX9,   {"TKL","   ","TKN","TKL_BRIGAD","TKN_BRIGAD","S","1","N"," ","S","S"})
	aADD(aSX9,   {"TKL","   ","TKO","TKL_BRIGAD","TKO_BRIGAD","S","1","N"," ","S","S"})
	aADD(aSX9,   {"TKL","   ","TKQ","TKL_BRIGAD","TKQ_BRIGAD","S","1","N"," ","S","S"})
	aADD(aSX9,   {"TKL","   ","TKR","TKL_BRIGAD","TKR_BRIGAD","S","1","N"," ","S","S"})
	
	aADD(aSX9,   {"TKU","   ","TKM","TKU_CODIGO","TKM_FUNCAO","S","1","N"," ","S","S"})
	
	aADD(aSX9,   {"TM4","   ","TKN","TM4_EXAME" ,"TKN_EXAME ","S","1","N"," ","S","S"})
	
	aADD(aSX9,   {"TMQ","   ","TKN","TMQ_FAIXA" ,"TKN_FAIXA ","S","1","N"," ","S","S"})
	
	aADD(aSX9,   {"RA2","   ","TKO","RA2_CALEND","TKO_CODTRE","S","1","N"," ","S","S"})
	
	aADD(aSX9,   {"RA1","   ","TKO","RA1_CURSO" ,"TKO_CURSO ","S","1","N"," ","S","S"})
		
	aADD(aSX9,   {"ST9","   ","TKS","T9_CODBEM" ,"TKS_BEM"   ,"S","1","N"," ","S","S"}) 
	
	aADD(aSX9,   {"ST6","   ","TKS","T6_CODFAMI","TKS_FAMCJN","S","1","N"," ","S","S"}) 
	aADD(aSX9,   {"ST6","   ","TKT","T6_CODFAMI","TKT_FAMILI","S","1","N"," ","S","S"}) 
	
	aADD(aSX9,   {"CTT","   ","TKS","CTT_CUSTO" ,"TKS_CCCJN ","S","1","N"," ","S","S"})
	
	aADD(aSX9,   {"TK4","   ","TKT","TK4_CODIGO","TKT_INSPEC","S","1","N"," ","S","S"})
	
	aADD(aSX9,   {"TKS","   ","TLC","TKS_CODCJN","TLC_CJNINI","S","1","N"," ","S","S"})
	aADD(aSX9,   {"TKS","   ","TLC","TKS_CODCJN","TLC_CJNFIM","S","1","N"," ","S","S"})
   
   aADD(aSX9,   {"TAF","   ","TJL","TAF_CODEST","TJL_CODEST","S","1","N"," ","S","S"})
	aADD(aSX9,   {"TAF","   ","TJL","TAF_CODNIV","TJL_CODNIV","S","1","N"," ","S","S"})
	aADD(aSX9,   {"TAF","   ","TJJ","TAF_CODEST","TJJ_CODEST","S","1","N"," ","S","S"})
	aADD(aSX9,   {"TAF","   ","TJJ","TAF_CODNIV","TJJ_CODNIV","S","1","N"," ","S","S"})
	aADD(aSX9,   {"TAF","   ","TKM","TAF_CODNIV","TKM_CODNIV","S","1","N"," ","S","S"})
	//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
	//ºPREPARANDO HELPS º
	//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼ 
	//PAE
	aAdd(aHelp,{"TJH_FILIAL",STR0438}) //"Informe a Filial das Questões."
	aAdd(aHelp,{"TJH_SEQUEN",STR0439}) //"Informe a Sequência das Questões."
	aAdd(aHelp,{"TJH_CODCHK",STR0440}) //"Informe o CheckList das Questões."
	aAdd(aHelp,{"TJH_OPCAO" ,STR0441}) //"Informe a Opção do CheckList."
	aAdd(aHelp,{"TJH_TIPRES",STR0442}) //"Informe o Tipo de Resposta."
	aAdd(aHelp,{"TJH_CONDOP",STR0443}) //"Informe o Operador da Condição."
	aAdd(aHelp,{"TJH_CONDIN",STR0444}) //"Informe o Valor de Condição."
	aAdd(aHelp,{"TJH_TIPCAM",STR0445}) //"Informe o Tipo do Campo de Resposta."
	aAdd(aHelp,{"TJI_FILIAL",STR0446}) //"Informe a Filial do Histórico."
	aAdd(aHelp,{"TJI_ORDEM" ,STR0447}) //"Informe a Ordem de Serviço."
	aAdd(aHelp,{"TJI_PLANO" ,STR0448}) //"Informe o Plano de Simulação."
	aAdd(aHelp,{"TJI_CODCHK",STR0449}) //"Informe o CheckList."
	aAdd(aHelp,{"TJI_DESCHK",STR0450}) //"Informe a Descrição do CheckList."
	aAdd(aHelp,{"TJI_OK"    ,STR0451}) //"Informe a Situação do CheckList."
	aAdd(aHelp,{"TJI_CONRES",STR0452}) //"Informe o Código do Usuário."
	aAdd(aHelp,{"TJI_OPCOES",STR0453}) //"Informe o Tipo de Opção."
	aAdd(aHelp,{"TJI_SEQCHK",STR0454}) //"Informe a Sequência do CheckList."
	aAdd(aHelp,{"TJJ_FILIAL",STR0455}) //"Informe a Filial da Ocorrência."
	aAdd(aHelp,{"TJJ_CODOCO",STR0456}) //"Informe o Código da Ocorrência."
	aAdd(aHelp,{"TJJ_CODPLA",STR0457}) //"Informe o Código do Plano de Atendimento Emergencial."
	aAdd(aHelp,{"TJJ_CODEST",STR0458}) //"Informe o Código da Estrutura."
	aAdd(aHelp,{"TJJ_CODNIV",STR0459}) //"Informe o Nível da Estrutura."
	aAdd(aHelp,{"TJJ_NIVSUP",STR0460}) //"Informe o Nível Superior da Estrutura."
	aAdd(aHelp,{"TJK_FILIAL",STR0461}) //"Informe a Filial do Plano de Atendimento Emergencial."
	aAdd(aHelp,{"TJK_CODPLA",STR0457}) //"Informe o Código do Plano de Atendimento Emergencial."
	aAdd(aHelp,{"TJK_DESPLA",STR0462}) //"Informe a Descrição do Plano de Atendimento Emergencial."
	aAdd(aHelp,{"TJK_ELABOR",STR0463}) //"Informe o Código do Elaborador do Plano de Atendimento Emergencial."
	aAdd(aHelp,{"TJK_NOMELA",STR0464}) //"Informe o Nome do Elaborador do Plano de Atendimento Emergencial."
	aAdd(aHelp,{"TJK_RESPON",STR0465}) //"Informe o Responsável pelo Plano de Atendimento Emergencial."
	aAdd(aHelp,{"TJK_NOMRES",STR0466}) //"Informe o Nome do Responsável do Plano de Atendimento Emergencial."
	aAdd(aHelp,{"TJK_OBSPLA",STR0467}) //"Informe uma descrição / observação detalhada do Plano de Atendimento Emergencial."
	aAdd(aHelp,{"TJL_FILIAL",STR0468}) //"Informe a Filial do Precessos do Plano de Atendimento Emergencial."
	aAdd(aHelp,{"TJL_CODPLA",STR0457}) //"Informe o Código do Plano de Atendimento Emergencial."
	aAdd(aHelp,{"TJL_CODEST",STR0458}) //"Informe o Código da Estrutura."
	aAdd(aHelp,{"TJL_CODNIV",STR0469}) //"Informe o Código do Nível da Estrutura."
	aAdd(aHelp,{"TJM_FILIAL",STR0470}) //"Informe a Filial do CheckList do Plano de Atendimento Emergencial."
	aAdd(aHelp,{"TJM_CODCHK",STR0669}) //"Informe o código do Checklist do Plano de Atendimento Emergencial."
	aAdd(aHelp,{"TJM_DESCHK",STR0670}) //"Informe a Descrição do Checlist do Plano de Atendimento Emergencial."
	aAdd(aHelp,{"TJM_TIPOPC",STR0472}) //"Informe o Tipo de Opção do Checklist: 1 - Sem Opções, 2 - Opção Exclusiva, 3 - Várias Opções."
	aAdd(aHelp,{"TJM_OBSERV",STR0473}) //"Informe uma descrição / observação detalhada do CheckList do Plano de Atendimento Emergencial."
	aAdd(aHelp,{"TJN_FILIAL",STR0474}) //"Informe a Filial das Opções do CheckList do Plano de Atendimento Emergencial."
	aAdd(aHelp,{"TJN_CODCHK",STR0471}) //"Informe o Código do CheckList."
	aAdd(aHelp,{"TJN_CODOPC",STR0475}) //"Informe o Código da Opção."
	aAdd(aHelp,{"TJN_DESOPC",STR0476}) //"Informe a Descrição da Opção."
	aAdd(aHelp,{"TJN_TIPRES",STR0671}) //"Informe o Tipo de Resposta."
	aAdd(aHelp,{"TJN_CONDOP",STR0477}) //"Informe o Código do Operador da Condição."
	aAdd(aHelp,{"TJN_CONDIN",STR0478}) //"Informe o Valor de Comparação."
	aAdd(aHelp,{"TJN_TIPACA",STR0479}) //"Informe o Tipo da Ação que a Opção irá gerar. (1=Não Gera; 2=Gera Não Conformidade)"
	aAdd(aHelp,{"TJO_FILIAL",STR0480}) //"Informe a Filial da Simulação do Plano de Atendimento Emergencial."
	aAdd(aHelp,{"TJO_CODPLA",STR0457}) //"Informe o Código do Plano de Atendimento Emergencial."
	aAdd(aHelp,{"TJO_DESPLA",STR0462}) //"Informe a Descrição do Plano de Atendimento Emergencial."
	aAdd(aHelp,{"TJO_SEQUEN",STR0481}) //"Informe a Sequência da Simualção."
	aAdd(aHelp,{"TJO_FREQUE",STR0482}) //"Informe a Frequência da Simulação."
	aAdd(aHelp,{"TJO_QUANTI",STR0483}) //"Informe a Quantidade da Frequência."
	aAdd(aHelp,{"TJO_DATPLA",STR0484}) //"Informe a Data do Último Plano de Simulação Realizado."
	aAdd(aHelp,{"TJO_CODCAL",STR0485}) //"Informe o Calendário da Simulação."
	aAdd(aHelp,{"TJO_DESCAL",STR0486}) //"Informe a Descrição do Calendário da Simulação."
	aAdd(aHelp,{"TJP_FILIAL",STR0487}) //"Informe a Filial do CheckList da Simulação do Plano de Atendimento Emergencial."
	aAdd(aHelp,{"TJP_CODPLA",STR0457}) //"Informe o Código do Plano de Atendimento Emergencial."
	aAdd(aHelp,{"TJP_SEQUEN",STR0488}) //"Informe a Sequência da Simulação."
	aAdd(aHelp,{"TJP_CODCHK",STR0669}) //"Informe o Código do CheckList."
	aAdd(aHelp,{"TJP_DESCHK",STR0450}) //"Informe a Descrição do CheckList."
	aAdd(aHelp,{"TJQ_FILIAL",STR0489}) //"Informe a Filial do Plano de Simulação do Plano de Atendimento Emergencial."
	aAdd(aHelp,{"TJQ_CODPLA",STR0490}) //"Informe o Código do Plano de Simulação."
	aAdd(aHelp,{"TJQ_DATPLA",STR0491}) //"Informe a Data do Plano de Simulação."
	aAdd(aHelp,{"TJQ_DESPLA",STR0492}) //"Informe a Descrição do Plano de Simulação"
	aAdd(aHelp,{"TJQ_DATINI",STR0493}) //"Informe a Data de Início do Plano de Simulação."
	aAdd(aHelp,{"TJQ_DATFIM",STR0494}) //"Informe a Data de Finalização do Plano de Simulação."
	aAdd(aHelp,{"TJQ_PLAINI",STR0495}) //"Informe a partir de qual Plano de Atendimento Emergencial deseja gerar o Plano de Simulação. Pressione a tecla [F3] para selecionar um Plano de Atendimnto Emergencial."
	aAdd(aHelp,{"TJQ_DESPIN",STR0462}) //"Informe a Descrição do Plano de Atendimento Emergencial."
	aAdd(aHelp,{"TJQ_PLAFIM",STR0496}) //Informe até qual Plano de Atendimento Emergencial deseja gerar o Plano de Simulação. Pressione a tecla [F3] para selecionar um Plano Emergencial, ou digite ZZZZZZ neste campo e o campo anterior em branco para considerar todos os Planos de Atendimento Emergenciais.
	aAdd(aHelp,{"TJQ_DESPFI",STR0462}) //"Informe a Descrição do Plano de Atendimento Emergencial."
	aAdd(aHelp,{"TJQ_SITUAC",STR0497}) //"Informe a Situação do Plano de Simulação."
	aAdd(aHelp,{"TJQ_TERMIN",STR0498}) //"Informe se o Plano de Simulação está terminado."
	aAdd(aHelp,{"TJR_FILIAL",STR0499}) //"Informe a Filial da Ordem do Plano de Simulação do Plano de Atendimento Emergencial."
	aAdd(aHelp,{"TJR_CODORD",STR0500}) //"Informe o Código da Ordem."
	aAdd(aHelp,{"TJR_CODPLA",STR0501}) //"Informe o Código do Plano."
	aAdd(aHelp,{"TJR_DATPLA",STR0502}) //"Informe a Data de Geração da Ordem."
	aAdd(aHelp,{"TJR_DATINP",STR0503}) //"Informe a Data de Início Prevista."
	aAdd(aHelp,{"TJR_DATINR",STR0504}) //"Informe a Data de Início Realizada."
	aAdd(aHelp,{"TJR_DATFIN",STR0505}) //"Informe a Data de Finalização."
	aAdd(aHelp,{"TJR_PLAEME",STR0457}) //"Informe o Código do Plano de Atendimento Emergencial."
	aAdd(aHelp,{"TJR_DESPLA",STR0462}) //"Informe a Descrição do Plano de Atendimento Emergencial."
	aAdd(aHelp,{"TJR_SEQUEN",STR0488}) //"Informe a Sequência da Simulação."
	aAdd(aHelp,{"TJR_DATSIM",STR0506}) //"Informe a Data da Última Simulação."
	aAdd(aHelp,{"TJR_TERMIN",STR0507}) //"Informe se a Ordem já foi encerrada."
	aAdd(aHelp,{"TJR_SITUAC",STR0508}) //"Informe a Situação da Ordem."
	aAdd(aHelp,{"TJR_USUARI",STR0509}) //"Informe o Usuário que Finalizou a Ordem."
	aAdd(aHelp,{"TJR_OBSERV",STR0510}) //"Informe a Observação da Ordem de Simulação."
	aAdd(aHelp,{"TJS_FILIAL",STR0511}) //"Informe a Filial da Ação."
	aAdd(aHelp,{"TJS_CODPLA",STR0457}) //"Informe o Código do Plano de Atendimento Emergencial."
	aAdd(aHelp,{"TJS_DESPLA",STR0462}) //"Informe a Descrição do Plano de Atendimento Emergencial."
	aAdd(aHelp,{"TJS_CODACA",STR0512}) //"Informe o Código da Ação ."
	aAdd(aHelp,{"TJS_DESACA",STR0513}) //"Informe a Descrição da Ação."
	aAdd(aHelp,{"TJT_FILIAL",STR0514}) //"Informe a Filial do Participante."
	aAdd(aHelp,{"TJT_CODPLA",STR0457}) //"Informe o Código do Plano de Atendimento Emergencial."
	aAdd(aHelp,{"TJT_DESPLA",STR0462}) //"Informe a Descrição do Plano de Atendimento Emergencial."
	aAdd(aHelp,{"TJT_CODPAR",STR0515}) //"Informe o Código do Participante."
	aAdd(aHelp,{"TJT_NOMPAR",STR0516}) //"Informe o Nome do Participante."
	aAdd(aHelp,{"TJT_CODFUN",STR0517}) //"Informe o Código da Função do Participante."
	aAdd(aHelp,{"TJT_DESFUN",STR0518}) //"Informe a Descrição da Função do Participante."
	aAdd(aHelp,{"TJU_FILIAL",STR0519}) //"Informe a Filial CheckList do Plano de Atendimento Emergencial Executado."
	aAdd(aHelp,{"TJU_ORDEM" ,STR0500}) //"Informe o Código da Ordem."
	aAdd(aHelp,{"TJU_PLANO" ,STR0501}) //"Informe o Código do Plano."
	aAdd(aHelp,{"TJU_CHKLIS",STR0471}) //"Informe o Código do CheckList."
	aAdd(aHelp,{"TJU_DESCHK",STR0450}) //"Informe a Descrição do CheckList."
	aAdd(aHelp,{"TJU_OK"	 ,STR0451}) //"Informe a Situação do CheckList."
	aAdd(aHelp,{"TJU_USUARI",STR0452}) //"Informe o Código do Usuário."
	aAdd(aHelp,{"TJU_SEQCHK",STR0454}) //"Informe a Sequência do CheckList."
	aAdd(aHelp,{"TJU_OPCOES",STR0520}) //"Informe o Tipo de Opção de Resposta."
	aAdd(aHelp,{"TJV_FILIAL",STR0521}) //"Informe a Filial da Opção do CheckList Executado."
	aAdd(aHelp,{"TJV_ORDEM" ,STR0500}) //"Informe o Código da Ordem."
	aAdd(aHelp,{"TJV_PLANO" ,STR0501}) //"Informe o Código do Plano."
	aAdd(aHelp,{"TJV_CHKLIS",STR0471}) //"Informe o Código do CheckList."
	aAdd(aHelp,{"TJV_OPCAO" ,STR0441}) //"Informe a Opção do CheckList."
	aAdd(aHelp,{"TJV_RESPOS",STR0522}) //"Informe a Resposta da Opção."
	aAdd(aHelp,{"TJV_USUARI",STR0452}) //"Informe o Código do Usuário."
	aAdd(aHelp,{"TJV_NOMUSU",STR0523}) //"Informe o Nome do Usuário."
	aAdd(aHelp,{"TJV_TIPRES",STR0442}) //"Informe o Tipo de Resposta."
	aAdd(aHelp,{"TJV_OPERAD",STR0443}) //"Informe o Operador da Condição."
	aAdd(aHelp,{"TJV_CONDIN",STR0524}) //"Informe o Valor de Comparação da Condição."
	aAdd(aHelp,{"TJV_OK"		,STR0525}) //"Informe a Situação da Opção."
	aAdd(aHelp,{"TJV_OBSERV",STR0526}) //"Informe a Observação da Opção."
	aAdd(aHelp,{"TJW_FILIAL",STR0527}) //"Informe a Filial do Contato Externo do Plano de Atendimento Emergencial."
	aAdd(aHelp,{"TJW_CODPLA",STR0457}) //"Informe o Código do Plano de Atendimento Emergencial."
	aAdd(aHelp,{"TJW_CODCON",STR0528}) //"Informe o Código do Contato."
	aAdd(aHelp,{"TJW_DESCON",STR0529}) //"Informe o Nome do Contato."
	aAdd(aHelp,{"TJW_FORNEC",STR0530}) //"Informe o Fornecedor a qual o Contato pertence."
	aAdd(aHelp,{"TJW_LOJFOR",STR0674}) //"Informe a loja do fornecedor."
	aAdd(aHelp,{"TJW_NOMFOR",STR0531}) //"Informe a Descrição do Fornecedor."
	aAdd(aHelp,{"TJW_FONE"	,STR0532}) //"Informe o Telefone de Contato."
	aAdd(aHelp,{"TJW_FAX"	,STR0533}) //"Informe o Fax."
	aAdd(aHelp,{"TJW_EMAIL" ,STR0534}) //"Informe o Email do Contato."
	aAdd(aHelp,{"TJX_FILIAL",STR0535}) //"Informe a Filial da Ocorrência do Plano de Atendimento Emergencial."
	aAdd(aHelp,{"TJX_CODOCO",STR0456}) //"Informe o Código da Ocorrência."
	aAdd(aHelp,{"TJX_HORA"	,STR0536}) //"Informe a Hora da Ocorrência."
	aAdd(aHelp,{"TJX_DATA"	,STR0537}) //"Informe a Data da Ocorrência."
	aAdd(aHelp,{"TJX_CODPLA",STR0457}) //"Informe o Código do Plano de Atendimento Emergencial."
	aAdd(aHelp,{"TJX_DESPLA",STR0462}) //"Informe a Descrição do Plano de Atendimento Emergencial."
	aAdd(aHelp,{"TJX_RESPON",STR0538}) //"Informe o Código do Responsável."
	aAdd(aHelp,{"TJX_NOME"	,STR0539}) //"Informe o Nome do Responsável."
	aAdd(aHelp,{"TJX_OBSERV",STR0540}) //"Informe a Observação da Ocorrência."
	aAdd(aHelp,{"TJY_FILIAL",STR0541}) //"Informe a Filial do Aviso da Ocorrência."
	aAdd(aHelp,{"TJY_CODOCO",STR0456}) //"Informe o Código da Ocorrência."
	aAdd(aHelp,{"TJY_MAT"	,STR0452}) //"Informe o Código do usuário."
	aAdd(aHelp,{"TJY_AVISAD",STR0542}) //"Informe se o usuário foi avisado."
	aAdd(aHelp,{"TJY_OBSERV",STR0540}) //"Informe a Observação da Ocorrência."
	aAdd(aHelp,{"TJY_DATA"  ,STR0543}) //"Informe a Data em que foi avisado."
	aAdd(aHelp,{"TJY_HORA"  ,STR0544}) //"Informe a Hora em que foi avisado."
	aAdd(aHelp,{"TJY_LOGIN" ,STR0545}) //"Informe o Login do Informante."
	aAdd(aHelp,{"TJZ_FILIAL",STR0546}) //"Informe a Filial do Resíduo"
	aAdd(aHelp,{"TJZ_CODOCO",STR0456}) //"Informe o Código da Ocorrência."
	aAdd(aHelp,{"TJZ_CODRES",STR0547}) //"Informe o Código do Resíduo."
	aAdd(aHelp,{"TJZ_DESCRE",STR0548}) //"Informe a Descrição do Resíduo."
	aAdd(aHelp,{"TJZ_UNIMED",STR0549}) //"Informe a Unidade de Medida do Resíduo."
	aAdd(aHelp,{"TJZ_QTDE"  ,STR0550}) //"Informe a Quantidade Gerada de Resíduo."
	aAdd(aHelp,{"TKC_FILIAL",STR0551}) //"Informe a Filial do Contato Externo Avisado."
	aAdd(aHelp,{"TKC_CODOCO",STR0456}) //"Informe o Código da Ocorrência."
	aAdd(aHelp,{"TKC_CODCON",STR0552}) //"Informe o Código do Contato."
	aAdd(aHelp,{"TKC_AVISAD",STR0553}) //"Informe se o contato foi avisado ou não."
	aAdd(aHelp,{"TKC_DTCONT",STR0554}) //"Informe a Data em que o contato foi avisado."
	aAdd(aHelp,{"TKC_HRCONT",STR0555}) //"Informe a Hora em que o contato foi avisado."
	aAdd(aHelp,{"TKC_DTCHEG",STR0556}) //"Informe a Data de chegada do contato."
	aAdd(aHelp,{"TKC_HRCHEG",STR0557}) //"Informe a Hora de chegada do contato."
	aAdd(aHelp,{"TKW_FILIAL",STR0558}) //"Informe a Filial do Retorno da Ocorrência."
	aAdd(aHelp,{"TKW_CODPLA",STR0457}) //"Informe o Código do Plano de Atendimento Emergencial."
	aAdd(aHelp,{"TKW_DESPLA",STR0462}) //"Informe a Descrição do Plano de Atendimento Emergencial."
	aAdd(aHelp,{"TKW_CODOCO",STR0559}) //"Informe o Código da Ocorrência do Plano de Atendimento Emergencial."
	aAdd(aHelp,{"TKW_DATA"  ,STR0560}) //"Informe a Data do Retorno."
	aAdd(aHelp,{"TKW_HORA"  ,STR0561}) //"Informe a Hora do Retorno."
	aAdd(aHelp,{"TKX_FILIAL",STR0562}) //"Informe a Filial da Opção de Retorno."
	aAdd(aHelp,{"TKX_CODPLA",STR0457}) //"Informe o Código do Plano de Atendimento Emergencial."
	aAdd(aHelp,{"TKX_CODOCO",STR0559}) //"Informe o Código da Ocorrência do Plano de Atendimento Emergencial."
	aAdd(aHelp,{"TKX_DTOCO" ,STR0563}) //"Informe a Data da Ocorrência do Plano de Atendimento Emergencial."
	aAdd(aHelp,{"TKX_HROCO" ,STR0564}) //"Informe a Hora da Ocorrência do Plano de Atendimento Emergencial."
	aAdd(aHelp,{"TKX_CODACA",STR0565}) //"Informe o Código da Ação do Plano de Atendimento Emergencial."
	aAdd(aHelp,{"TKX_DESACA",STR0566}) //"Informe a Descrição da Ação do Plano de Atendimento Emergencial."
	aAdd(aHelp,{"TKX_CODPAC",STR0567}) //"Informe o Código do Plano de Ação."
	aAdd(aHelp,{"TKX_OK"		,STR0568}) //"Informe se já foi respondido."
	aAdd(aHelp,{"TKX_DTINIC",STR0569}) //"Informe a Data Inicial da Ação."
	aAdd(aHelp,{"TKX_DTFIM" ,STR0570}) //"Informe a Data de Termino da Ação."
	aAdd(aHelp,{"TKY_FILIAL",STR0571}) //"Informe a Filial do Envolvido na Ocorrência do Plano de Atendimento Emergencial."
	aAdd(aHelp,{"TKY_CODOCO",STR0572}) //"Informe o Código da Ocorrência"
	aAdd(aHelp,{"TKY_TIPENV",STR0573}) //"Informe o Tipo de Envolvido. Digite 1 para funcionário e 2 para terceiros."
	aAdd(aHelp,{"TKY_CODMAT",STR0574}) //"Informe a Matrícula do Envolvido."
	aAdd(aHelp,{"TKY_NOME"	,STR0575}) //"Informe o Nome do Envolvido."
	//BRIGADA
	aAdd(aHelp,{"TLB_CATEGO",STR0579}) //"Informe a Categoria da Inspeção."
	aAdd(aHelp,{"TLC_CJNINI",STR0580}) //"Código do conjunto hidráulico. Junto com o campo 'Até Conjunto Hidráulico', delimita o intervalo de conjuntos hidráulicos a serem considerados. Esse campo define o limite inferior do intervalo."
	aAdd(aHelp,{"TLC_CJNFIM",STR0662}) //"Informe até qual Conjunto Hidráulico deseja gerar o plano de inspeção. Pressione a tecla [F3] para selecionar um Conjunto Hidráulico, ou digite ZZZZZZ neste campo e o campo Acima em branco para considerar todos os Conjuntos Hidráulicos."
	aAdd(aHelp,{"TLC_USUARI",STR0663}) //"Informe o Usuário responsável pelo plano de inspeção"
	aAdd(aHelp,{"TLD_CATEGO",STR0579}) //"Informe a Categoria da Inspeção."
	aAdd(aHelp,{"TKL_FILIAL",STR0581}) //"Informe a Filial da Brigada."
	aAdd(aHelp,{"TKL_BRIGAD",STR0582}) //"Informe o Código da Brigada."
	aAdd(aHelp,{"TKL_DESC"  ,STR0583}) //"Informe a Descrição da Brigada."
	aAdd(aHelp,{"TKL_DTVIIN",STR0584}) //"Informe a Data Inicial da Vigência da Brigada."
	aAdd(aHelp,{"TKL_DTVIFI",STR0585}) //"Informe a Data Final da Vigência da Brigada."
	aAdd(aHelp,{"TKM_FILIAL",STR0586}) //"Informe a Filial do Componente da Brigada."
	aAdd(aHelp,{"TKM_BRIGAD",STR0587}) //"Informe a Brigada do Componente."
	aAdd(aHelp,{"TKM_CODNIV",STR0657}) //"Informe o Nível do Componente da Brigada." 
	aAdd(aHelp,{"TKM_NIVSUP",STR0658}) //"Informe o Nível Superior do Componente da Brigada."
	aAdd(aHelp,{"TKM_ORDEM" ,STR0659}) //"Informe a Ordem do Componente da Brigada."
	aAdd(aHelp,{"TKM_MATFUN",STR0588}) //"Informe a Matrícula do Componente da Brigada."
	aAdd(aHelp,{"TKM_NOMFUN",STR0589}) //"Informe o Nome do Componente da Brigada."
	aAdd(aHelp,{"TKM_TIPO"  ,STR0590}) //"Informe o Tipo do Componente da Brigada (1=Efetivo,2=Voluntário)."
	aAdd(aHelp,{"TKM_DTINCL",STR0591}) //"Informe a Data de Inclusão do Componente na Brigada."
	aAdd(aHelp,{"TKM_DTSAID",STR0592}) //"Informe a Data de Saída do Componente da Brigada."
	aAdd(aHelp,{"TKM_FUNCAO",STR0593}) //"Informe a Função do Componente na Brigada."
	aAdd(aHelp,{"TKM_DESFUN",STR0660}) //"Informe a Descrição da Função do Componente na Brigada."
	aAdd(aHelp,{"TKM_ATRIB" ,STR0594}) //"Informe as Atribuições do Componente da Brigada."
	aAdd(aHelp,{"TKN_FILIAL",STR0595}) //"Informe a Filial do Exame da Brigada."
	aAdd(aHelp,{"TKN_BRIGAD",STR0596}) //"Informe a Brigada do Exame."
	aAdd(aHelp,{"TKN_EXAME" ,STR0597}) //"Informe o Código do Exame da Brigada."
	aAdd(aHelp,{"TKN_NOMEXA",STR0598}) //"Informe o Nome do Exame da Brigada."
	aAdd(aHelp,{"TKN_FAIXA" ,STR0599}) //"Informe a Faixa do Exame da Brigada."
	aAdd(aHelp,{"TKO_FILIAL",STR0600}) //"Informe a Filial do Treinamento da Brigada."
	aAdd(aHelp,{"TKO_BRIGAD",STR0661}) //"Informe a Brigada do Treinamento."
	aAdd(aHelp,{"TKO_CODTRE",STR0601}) //"Informe o Código do Treinamento da Brigada."
	aAdd(aHelp,{"TKO_DESTRE",STR0602}) //"Informe a Descriçao do Treinamento da Brigada."
	aAdd(aHelp,{"TKO_CURSO" ,STR0603}) //"Informe o Código do Curso do Treinamento da Brigada."
	aAdd(aHelp,{"TKO_DESCUR",STR0604}) //"Informe a Descriçao do Curso do Treinamento da Brigada."
	aAdd(aHelp,{"TKO_DURTRE",STR0605}) //"Informe a Duração do Treinamento da Brigada"
	aAdd(aHelp,{"TKO_UNITRE",STR0606}) //"Informe a Unidade de Duração do Treinamento da Brigada"
	aAdd(aHelp,{"TKR_FILIAL",STR0607}) //"Informe a Filial do Participante da Reunião."
	aAdd(aHelp,{"TKR_BRIGAD",STR0608}) //"Informe a Brigada da Reunião."
	aAdd(aHelp,{"TKR_TIPPAR",STR0609}) //"Informe o Tipo do Participante da Reunião."
	aAdd(aHelp,{"TKR_COMPAR",STR0610}) //"Informe se o Participante compareceu a Reunião."
	aAdd(aHelp,{"TKR_FILPAR",STR0514}) //"Informe a Filial do Participante."
	aAdd(aHelp,{"TKR_MAT"   ,STR0611}) //"Informe a Matrícula do Participante."
	aAdd(aHelp,{"TKR_NOME"  ,STR0516}) //"Informe o Nome do Participante."
	aAdd(aHelp,{"TKR_DTREUN",STR0612}) //"Informe a Data da Reunião."
	aAdd(aHelp,{"TKR_HRREUN",STR0613}) //"Informe a Hora da Reunião."
	aAdd(aHelp,{"TKQ_FILIAL",STR0614}) //"Informe a Filial da Reunião da Brigada."
	aAdd(aHelp,{"TKQ_BRIGAD",STR0608}) //"Informe a Brigada da Reunião."
	aAdd(aHelp,{"TKQ_DTREUN",STR0615}) //"Informe a Data Prevista da Reunião da Brigada."
	aAdd(aHelp,{"TKQ_HRREUN",STR0616}) //"Informe a Hora Prevista da Reunião da Brigada."
	aAdd(aHelp,{"TKQ_TIPREU",STR0617}) //"Informe o Tipo da Reunião da Brigada."
	aAdd(aHelp,{"TKQ_ASSUNT",STR0618}) //"Informe o Assunto da Reunião da Brigada."
	aAdd(aHelp,{"TKQ_DTREAL",STR0619}) //"Informe a Data Real da Reunião da Brigada."
	aAdd(aHelp,{"TKQ_HRREAL",STR0620}) //"Informe a Hora Real da Reunião da Brigada."
	aAdd(aHelp,{"TKQ_DURAC" ,STR0621}) //"Informe a Duração da Reunião da Brigada."
	aAdd(aHelp,{"TKQ_LOCAL" ,STR0622}) //"Informe o Local da Reunião da Brigada."
	aAdd(aHelp,{"TKQ_ATA"   ,STR0623}) //"Informe a Ata da Reunião da Brigada."
	aAdd(aHelp,{"TKS_FILIAL",STR0624}) //"Informe a Filial do Conjunto Hidráulico."
	aAdd(aHelp,{"TKS_CODCJN",STR0625}) //"Informe o Código do Conjunto Hidráulico."
	aAdd(aHelp,{"TKS_DESCJN",STR0626}) //"Informe a Descrição do Conjunto Hidráulico."
	aAdd(aHelp,{"TKS_FAMCJN",STR0627}) //"Informe a Família do Conjunto Hidráulico."
	aAdd(aHelp,{"TKS_NOMFCJ",STR0628}) //"Informe o Nome da Família do Conjunto Hidráulico."
	aAdd(aHelp,{"TKS_CCCJN" ,STR0629}) //"Informe o Centro de Custo do Conjunto Hidráulico."
	aAdd(aHelp,{"TKS_NCCCJN",STR0630}) //"Informe a Descrição do Centro de Custo do Conjunto Hidráulico."
	aAdd(aHelp,{"TKS_LOCCJN",STR0631}) //"Informe a Localização do Conjunto Hidráulico."
	aAdd(aHelp,{"TKS_TURCJN",STR0632}) //"Informe o Turno do Conjunto Hidráulico."
	aAdd(aHelp,{"TKS_NTUCJN",STR0633}) //"Informe o Nome do Turno do Conjunto Hidráulico."
	aAdd(aHelp,{"TKS_MARCA" ,STR0634}) //"Informe a Marca do Conjunto Hidráulico."
	aAdd(aHelp,{"TKS_MODELO",STR0635}) //"Informe o Modelo do Conjunto Hidráulico."
	aAdd(aHelp,{"TKS_CAPACI",STR0636}) //"Informe a Capacidade do Conjunto Hidráulico."
	aAdd(aHelp,{"TKS_UNIMED",STR0637}) //"Informe a Unidade de Medida da Capacidade do Conjunto Hidráulico."
	aAdd(aHelp,{"TKS_SITUAC",STR0638}) //"Informe a Situação do Conjunto Hidráulico."
	aAdd(aHelp,{"TKS_DTMANU",STR0639}) //"Informe a Data de Manutenção do Conjunto Hidráulico."
	aAdd(aHelp,{"TKS_ANOFAB",STR0640}) //"Informe o Ano de Fabricação do Conjunto Hidráulico."
	aAdd(aHelp,{"TKS_DTCOMP",STR0641}) //"Informe a Data de Compra do Conjunto Hidráulico."
	aAdd(aHelp,{"TKS_FABRIC",STR0642}) //"Informe o Fabricante do Conjunto Hidráulico."
	aAdd(aHelp,{"TKS_NOMFAB",STR0643}) //"Informe o Nome do Fabricante do Conjunto Hidráulico."
	aAdd(aHelp,{"TKS_FORNEC",STR0644}) //"Informe o Fornecedor do Conjunto Hidráulico."
	aAdd(aHelp,{"TKS_LOJA"	,STR0645}) //"Informe a Loja do Fornecedor do Conjunto Hidráulico."
	aAdd(aHelp,{"TKS_NOMFOR",STR0646}) //"Informe o Nome do Fornecedor do Conjunto Hidráulico."
	aAdd(aHelp,{"TKT_FILIAL",STR0647}) //"Informe a Filial da Inspeção."
	aAdd(aHelp,{"TKT_INSPEC",STR0648}) //"Informe o Código da Inspecção."
	aAdd(aHelp,{"TKT_FAMILI",STR0627}) //"Informe a Família do Conjunto Hidráulico."
	aAdd(aHelp,{"TKT_NOMFAM",STR0628}) //"Informe o Nome da Família do Conjunto Hidráulico."
	aAdd(aHelp,{"TKU_FILIAL",STR0649}) //"Informe a Filial da Função do Componente da Brigada."
	aAdd(aHelp,{"TKU_CODIGO",STR0650}) //"Informe o Código da Função do Componente da Brigada."
	aAdd(aHelp,{"TKU_DESC"  ,STR0651}) //"Informe a Descrição da Função do Componente da Brigada."
	aAdd(aHelp,{"TLC_CATEGO",STR0421}) //"Informe a categoria no qual o Plano deve ser gerado: 1- Extintores, 2- Conj. Hidráulicos, 3- Ambos."
	aAdd(aHelp,{"TK4_CODIGO",STR0374}) //"Informe o Código do Evento de Inspeção"
	aAdd(aHelp,{"TK4_DESCRI",STR0378}) //"Informe a Descrição do Evento de Inspeção"
	aAdd(aHelp,{"TK6_EVENTO",STR0374}) //"Informe o Código do Evento de Inspeção"
	aAdd(aHelp,{"TLD_PLANO" ,STR0230}) //"Número seqüencial que identifica o Plano de Inspeção"
	aAdd(aHelp,{"TK6_DESCRI",STR0378}) //"Informe a Descrição do Evento de Inspeção"
	aAdd(aHelp,{"TLA_NUMFAB",STR0676})//"Informe o código do fabricante do extintor."
	aAdd(aHelp,{"TLA_PESOVZ",STR0677}) //"Informe o peso do extintor vazio."
	aAdd(aHelp,{"TLA_PESOCH",STR0678}) //"Informe o peso do extintor vazio."
	aAdd(aHelp,{"TLA_PESOUN",STR0679}) //"Informe o peso do extintor vazio."
	aAdd(aHelp,{"TLD_CODEXT",STR0680})//"Código do Sistema de Extinção no qual será feita a vistoria."
	aAdd(aHelp,{"TLD_DESEXT",STR0681})//"Descrição do Sistema de Extinção."
	aAdd(aHelp,{"TK5_REALIZ",STR0682})//"Indica se o evento foi realizado. 1- Sim; 2 - Não"
	//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
	//ºPREPARANDO SX6 º
	//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼ 
	aAdd(aSX6, {"MV_NGMDTTR","C",	STR0652,; //"Indica se ha integracao entre o modulo SIGAMDT com"
					 			STR0652,; //"Indica se ha integracao entre o modulo SIGAMDT com"
								STR0652,; //"Indica se ha integracao entre o modulo SIGAMDT com"
							 	STR0653,; //"o modulo SIGATRM."
							 	STR0653,; //"o modulo SIGATRM."
							 	STR0653,; //"o modulo SIGATRM."
					 			STR0654,; //"Informar 1=Sim ou 2=Nao"
					 			STR0654,; //"Informar 1=Sim ou 2=Nao"
							 	STR0654,; //"Informar 1=Sim ou 2=Nao"
							 	"2","2","2","S"}) 

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³fMDT38FIM ºAutor  ³Jackson Machado     º Data ³  18/05/2011 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Define as mudancas a serem apos o termino do update.       º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SIGAMDT                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function fMDT38FIM()

dbSelectArea("TLB")
dbSetOrder(1)
dbGoTop()
While !Eof()
	If Empty(TLB->TLB_CATEGO)
		RecLock("TLB",.F.)
		TLB->TLB_CATEGO := "1"
		TLB->(MsUnlock())
	EndIf
	dbSelectArea("TLB")
	dbSkip()			
End
dbSelectArea("TLC")
dbSetOrder(1)
dbGoTop()
While !Eof()
	If Empty(TLC->TLC_CATEGO)
		RecLock("TLC",.F.)
		TLC->TLC_CATEGO := "1"
		TLC->(MsUnlock())
	EndIf
	dbSelectArea("TLC")
	dbSkip()			
End
dbSelectArea("TLD")
dbSetOrder(1)
dbGoTop()
While !Eof()
	If Empty(TLD->TLD_CATEGO)
		RecLock("TLD",.F.)
		TLD->TLD_CATEGO := "1"
		TLD->(MsUnlock())
	EndIf
	dbSelectArea("TLD")
	dbSkip()			
End

dbSelectArea("SX7")
dbSetOrder(1)
If dbSeek("TLD_CODEXT") 
	RecLock("SX7",.f.)
	dbDelete()
	MsUnLock("SX7")
Endif	

Return .T.
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³FMDT38VER ºAutor  ³Jackson Machado     º Data ³  29/06/2011 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Verificação de dicionário para execução do UPDATE       	  º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SIGAMDT                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FMDT38VER()
dbSelectArea("SX2")
dbSetOrder(1)
If !dbSeek("TK4")
	NGUpdObserv(STR0664+" UPDMDT04"+CRLF+; // "Para utilizar este processo é necessário executar a função "
				STR0665+" 00000017302/2010.",.F.)// "Para maiores informações consulte o Boletim Técnico de número: "###"NÃO CONFORMIDADE"
	Return .F.
Endif
Return .T.
