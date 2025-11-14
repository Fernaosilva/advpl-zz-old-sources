#INCLUDE "PROTHEUS.CH"
#INCLUDE "RHUPDEFD1.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao        ³ RHUpdEfd1  ³ Autor ³ Alessandro Santos    	                 ³ Data ³ 11/03/2014 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao 	 ³ Rotina padrao do GPE de atualizacao dos SXs especifica para o eSocial - Fase 2    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   	 ³ RHUpdEfd1()                                                  	  	             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         			ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.      			             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Analista      ³ Data     ³ FNC/Requisito  ³ Chamado ³  Motivo da Alteracao                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alessandro  S.³11/03/2014³00000000805/2014³   TIFBLK³Adicionada rotina para atualizacoes de dicio-³±±
±±³              ³          ³                ³         ³nario de dados - eSocial Fase 2              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alessandro  S.³25/03/2014³00000000808/2014³   TIFBLF³Ajuste no nome da rotina principal que utili-³±±
±±³              ³          ³                ³         ³zara a tabela RFN.                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alessandro  S.³25/03/2014³00000008946/2014³   TPCA16³Adicionados tratamentos para fase 1.2 eSocial³±±
±±³              ³          ³                ³         ³e funcao fEfd1UpRE0 para update do campo     ³±±
±±³              ³          ³                ³         ³RE0_INDDEC.                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alessandro  S.³28/03/2014³00000009113/2014³   TPCJYC³Adicinadas alteracoes para a tabela SR6      ³±±
±±³              ³          ³                ³         ³eSocial fase 1.2                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alessandro  S.³29/03/2014³00000009793/2014³   TPDP78³Adicinadas alteracoes para a tabela SRG,campo³±±
±±³              ³          ³                ³         ³RG_TPDIR - Tipo de Rescisao Diretor.         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alessandro  S.³01/04/2014³00000000805/2014³   TIFBLK³Removidos tratamentos para campos da tabela  ³±±
±±³              ³          ³                ³         ³SR6, voltarao posteriormente.                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alessandro  S.³02/04/2014³00000009431/2014³   TPDBFN³Adicionados ajustes para campos da tabela CTT³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alessandro  S.³04/04/2014³00000000805/2014³   TIFBLK³Ajustes para leiaute 1.1 eSocial e executar  ³±±
±±³              ³          ³                ³         ³item 242 isoladamente.                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Glaucia M.    ³04/04/2014³00000009920/2014³   TPEEA4³Adicao campo RFZ - Categoria de Origem       ³±±
±±³              ³          ³                ³         ³Dirigente Sindical, necessario p/ carga 2600.³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alessandro  S.³11/04/2014³00000009845/2014³   TPDYNJ³Alterada validacao do campo RFX_TPESTB e help³±±
±±³              ³          ³                ³         ³do campo CTT_TIPO2.                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alessandro  S.³17/04/2014³00000010204/2014³   TPETW7³Adicionado parametro para controle da integra³±±
±±³              ³          ³                ³         ³cao com TAF MV_INTTAF.                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alessandro  S.³17/04/2014³00000010204/2014³   TPLEQK³Ajuste na tabela de pre-carga de horarios,   ³±±
±±³              ³          ³                ³         ³passa a ser utilizada tabela RFN.            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alessandro  S.³09/05/2014³00000012723/2014³   TPJVEL³Adicionada tabela RFU para armazenamentos de ³±±
±±³              ³          ³                ³         ³logs eSocial.                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alessandro  S.³28/05/2014³00000008946/2014³   TPCA16³Adicionada controle atraves do parametro     ³±±
±±³              ³          ³                ³         ³MV_EFD1_2 para atualizacoes do leiaute 1.2   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alessandro  S.³29/05/2014³00000015573/2014³   TPQRLM³Adicionada campo RFU_SOLUCA e helps para os  ³±±
±±³              ³          ³                ³         ³campos da tabela RFU.                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alessandro  S.³29/05/2014³00000016351/2014³   TPSHOL³Adicionado consulta padrao especifica para   ³±±
±±³              ³          ³                ³         ³apresentar eventos eSocial.                  ³±±
±±³Alessandro  S.³14/07/2014³00000016351/2014³   TPSHOL³Adicionado campo RFU_TPLOG para distinguir   ³±±
±±³              ³          ³                ³         ³Logs de Geracao e Erro.                      ³±± 
±±³Marcia Moura  |18/07/2014|                |   TQAUEZ³Adicionado a nova chave para o tabela SRD    ³±±
±±³Glaucia M.    ³04/08/2014³00000021355/2014³   TQATL0³Alteracao da consulta padrao campo RA_CATEFD.³±±
±±³Marcia Moura  |22/09/2014|                |   TIEXZD³Chamado que prepara programas para serem     ³±±
±±³              |          |                |         ³implantados em empresas piloto               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function RHUpdEfd1()

Local nI			:= 0
Local lExecuta		:= .T.
Local X3_nU			:= REPLICATE(CHAR(128),15)				//X3_USADO - Nao usado - Nao obrigatorio - Nao Browse
Local X3_nU_R		:= REPLICATE(CHAR(128),2)				//X3_RESERV -Nao usado - Nao obrigatorio - Nao Browse
Local X3_iUOB		:= REPLICATE(CHAR(128),14)+ CHAR(176)	//X3_USADO - campo parte indice -Usado - Obrigatorio - Browse
Local X3_iUOB_R		:= CHAR(131)+ CHAR(128)					//X3_RESERV -campo parte indice -Usado - Obrigatorio - Browse
Local X3_UOB		:= REPLICATE(CHAR(128),14)+ CHAR(160)	//X3_USADO
Local X3_UOB_R		:= CHAR(251) + CHAR(128)				//X3_RESERV-Usado - Obrigatorio     - Browse
Local X3_UnOnB_R	:= CHAR(254) + CHAR(192) 				//X3_RESERV-Usado - Nao Obrigatorio - Nao Browse
Local X3_UnOB_R		:= CHAR(198) + CHAR(128) 				//X3_RESERV-Usado - Nao Obrigatorio - Browse
Local aEfd 			:= If(cPaisLoc == "BRA", If(Findfunction("fEFDSocial"), fEFDSocial(), {.F.,.F.,.F.}), {.F.,.F.,.F.} )	//Fase eSocial
Local nTamEsoc  	:= TamSx3("PJ_FILIAL")[1] + TamSx3("PJ_TURNO")[1] + TamSx3("PA_CODIGO")[1] + TamSx3("PJ_SEMANA")[1] + TamSx3("PJ_DIA")[1]
Local nTamChave 	:= TamSx3("PJ_FILIAL")[1] + TamSx3("PJ_TURNO")[1] + TamSx3("PJ_SEMANA")[1] + TamSx3("PJ_DIA")[1]
Local nTamRegra 	:= TamSx3("PA_FILIAL")[1] + TamSx3("PA_CODIGO")[1]
Local lMVEFD12 		:= SUPERGETMV("MV_EFD1_2", .F., .F.)
Local cCbxTpje		:= "1=Jorn.semanal(seg. a dom.),um horário por sem., folga fixa;" 
	  cCbxTpje		+=	"2=Demais tipos jorn.(escala,turno de revez.,permutas,hrs. rotativos)"

//Validacao para execucao isolada do item 242
For nI := 1 to Len(aLista)
	If aLista[nI, 01] .And. aLista[nI, 02] <> "242"		
		cTexto += OemToAnsi(STR0008) + Chr(13) + Chr(10) //##"Nenhum compatibilizador foi executado, pois o item 242 deverá ser executado isoladamente."
		lExecuta := .F.
		Exit
	EndIf 
Next nI

If !aEfd[2]
	cTexto += OemToAnsi(STR0001) //##"Sua base de dados não foi compatibilizada para a criação dos campos do eSocial, leiautes 1.0 e/ou 1.1. Execute o compatibilizador 218"	
	lExecuta := .F.
EndIf

If lExecuta //Verifica se foram executadas Fase 1.0 e 1.1

	//####################################################
	// Inclusao tabela RFU
	//####################################################	
		
	//	aSX2Cpos	CHAVE, PATH, ARQUIVO		   , NOME					, NOMESPA				, NOMEENG			   	,ROTINA	, MODO	, DELET	, TTS, UNICO, PYME, MODOUN	, MODOEMP	, SYSOBJ,USROBJ,X2_POSLGT
	aAdd(aSX2Cpos, {"RFU", ""	, "RFU"+cEmpAnt+"0", "Logs Eventos eSocial"	, "Logs Eventos eSocial", "Logs Eventos eSocial", ""  	, "E"	, 0		, "" , ""	, "S" , "E"		, "E"		, "GPEM026"})
	
	//	 aSiXCpos  IND 	, ORD, CHAVE          												, DESCRICAO     								, DESCSPA       								, DESCENG										, PROPRI, F3, NICKNAME, SHOWPESQ
	aAdd(aSiXCpos,{"RFU", "1", "RFU_FILIAL+RFU_FUNNAM+DTOS(RFU_DATA)+RFU_TPLOG"				, "Funcao Orig + Data + Tipo Log"				, "Funcao Orig + Data + Tipo Log"				, "Funcao Orig + Data + Tipo Log"				, ""	, "", "S"})
	aAdd(aSiXCpos,{"RFU", "2", "RFU_FILIAL+RFU_EVENTO+DTOS(RFU_DATA)+RFU_TPLOG"				, "Evento eSoc + Data + Tipo Log"				, "Evento eSoc + Data + Tipo Log"				, "Evento eSoc + Data + Tipo Log"				, ""	, "", "S"})
	aAdd(aSiXCpos,{"RFU", "3", "RFU_FILIAL+RFU_FUNNAM+RFU_EVENTO+DTOS(RFU_DATA)+RFU_TPLOG"	, "Funcao Orig + Evento eSoc + Data + Tipo Log"	, "Funcao Orig + Evento eSoc + Data + Tipo Log"	, "Funcao Orig + Evento eSoc + Data + Tipo Log"	, ""	, "", "S"})
	
	//              ARQ ,  ORD ,  CAMPO  		, TP , TAM           	, Dec	,  TITULO		, TITSPA    	, TITENG  		, DESCRIC 			, DESCSPA			, DESCENG 			, PIC		, VALID	, USADO	, RELACAO	, F3   	, NivL	, RESERV 	, CHK	, TRG, PRP, BRW	, VISL, CTXT, OBR, VUSER,CBOX	, CBOXSPA	, CBOXENG	, PC, WHEN	, INIBRW, SXG  	, Fd, PYME, CONDSQL, CHKSQL}
	aAdd(aSX3Cpos, {"RFU", "01", "RFU_FILIAL"	, "C", FWSIZEFILIAL()	, 0		, "Filial"		, "Sucursal"	, "Branch"		, "Filial"			, "Sucursal"		, "Branch"			, "@!"		, ""  	, X3_UOB, ""  		, ""	, 1  	, X3_UnOnB_R, ""	, "" , "S", "S"	, "V" , "R"	, "S", ""  	, ""	, ""    	, ""  		, "", "" 	, ""   	, "033"	, "", "S"})
	aAdd(aSX3Cpos, {"RFU", "02", "RFU_FUNNAM" 	, "C", 10	      		, 0 	, "Funcao Orig"	, "Funcao Orig"	, "Funcao Orig"	, "Funcao Origem"	, "Funcao Origem"	, "Funcao Origem"	, "@!" 		, ""   	, X3_UOB, ""       , ""  	, 1   	, X3_UOB	, ""  	, "" , "S", "S"	, "V" , "R"	, "S", ""  	, ""   	, ""       , ""       , "", ""  	, ""   	, "" 	, "", "S"})
	aAdd(aSX3Cpos, {"RFU", "03", "RFU_EVENTO" 	, "C", 5	      		, 0 	, "Evento eSoc"	, "Evento eSoc"	, "Evento eSoc"	, "Evento eSocial"	, "Evento eSocial"	, "Evento eSocial"	, "@!" 		, ""   	, X3_UOB, ""       , ""  	, 1   	, X3_UOB	, ""  	, "" , "S", "S"	, "V" , "R"	, "S", ""  	, ""   	, ""       , ""       , "", ""  	, ""   	, "" 	, "", "S"})
	aAdd(aSX3Cpos, {"RFU", "04", "RFU_USERID" 	, "C", 6	      		, 0 	, "Id Usuario"	, "Id Usuario"	, "Id Usuario"	, "Id do Usuario"	, "Id do Usuario"	, "Id do Usuario"	, "@!" 		, ""   	, X3_UOB, ""       , ""  	, 1   	, X3_UOB	, ""  	, "" , "S", "S"	, "V" , "R"	, "S", ""  	, ""   	, ""       , ""       , "", ""  	, ""   	, "" 	, "", "S"})
	aAdd(aSX3Cpos, {"RFU", "05", "RFU_DATA" 	, "D", 8     			, 0 	, "Data"		, "Data"		, "Data"		, "Data Evento"		, "Data Evento"		, "Data Evento"		, "" 		, ""   	, X3_UOB, ""       , ""  	, 1   	, X3_UOB	, ""  	, "" , "S", "S"	, "V" , "R"	, "S", ""  	, ""   	, ""       , ""       , "", ""  	, ""   	, "" 	, "", "S"})
	aAdd(aSX3Cpos, {"RFU", "06", "RFU_TIME" 	, "C", 5     			, 0 	, "Hora Log"	, "Hora Log"	, "Hora Log"	, "Horario Log"		, "Horario Log"		, "Horario Log"		, "@E 99.99", ""   	, X3_UOB, ""       , ""  	, 1   	, X3_UOB	, ""  	, "" , "S", "S"	, "V" , "R"	, "S", ""  	, ""   	, ""       , ""       , "", ""  	, ""   	, "" 	, "", "S"})
	aAdd(aSX3Cpos, {"RFU", "07", "RFU_LOG" 		, "M", 80     			, 0 	, "Desc. Log"	, "Desc. Log"	, "Desc. Log"	, "Descricao Log"	, "Descricao Log"	, "Descricao Log"	, "@!"		, ""   	, X3_UOB, ""       , ""  	, 1   	, X3_UOB	, ""  	, "" , "S", "S"	, "V" , "R"	, "S", ""  	, ""   	, ""       , ""       , "", ""  	, ""   	, "" 	, "", "S"})	
	aAdd(aSX3Cpos, {"RFU", "08", "RFU_SOLUCA" 	, "M", 80     			, 0 	, "Solucao"		, "Solucao"		, "Solucao"		, "Solucao Incon"	, "Solucao Incon"	, "Solucao Incon"	, "@!"		, ""   	, X3_UOB, ""       , ""  	, 1   	, X3_UOB	, ""  	, "" , "S", "S"	, "V" , "R"	, "S", ""  	, ""   	, ""       , ""       , "", ""  	, ""   	, "" 	, "", "S"})
	aAdd(aSX3Cpos, {"RFU", "09", "RFU_TPLOG" 	, "C", 1     			, 0 	, "Tipo Log"	, "Tipo Log"	, "Tipo Log"	, "Tipo Log eSocial", "Tipo Log eSocial", "Tipo Log eSocial", "@!"		, ""   	, X3_UOB, ""       , ""  	, 1   	, X3_UnOnB_R, ""  	, "" , "S", "S"	, "V" , "R"	, "S", ""  	, ""   	, ""       , ""       , "", ""  	, ""   	, "" 	, "", "S"})
		
	//####################################################
	// Alteracoes indices - RFX/RFY/RFZ
	//####################################################
		
	//	 		Alias, Indice,  Chave Pesquisa	, Campo a Alterar,  Novo Conteudo
	CMPUpdField("SIX", 1	 , "RFX0"		  	, "ORDEM"		 , "1")
	CMPUpdField("SIX", 1	 , "RFY0"		  	, "ORDEM"		 , "1")
	CMPUpdField("SIX", 1	 , "RFZ0"		  	, "ORDEM"		 , "1")
	
		
	//####################################################
	// Criaca indices - SRD
	//####################################################
                                                                         
	 aAdd(aSiXCpos,{"SRD","G","RD_FILIAL+RD_MAT+RD_DATARQ+RD_CC+RD_PD"						,"Filial + Matricula + Competencia + Centro de Custo"						,"Filial + Matricula + Competencia + Centro de Custo"					,"Filial + Matricula + Competencia + Centro de Custo"						,"S"     ,"" 			,""     ,"N"})

	
	//Valida leiaute 1.2 eSocial
	If lMVEFD12
		//####################################################
		// Alteracoes na tabela RE0
		//####################################################	
		fEncCMPUpdField("SX3", 2, "RE0_INDDEC", "X3_TAMANHO", 2)
		fEncCMPUpdField("SX3", 2, "RE0_INDDEC", "X3_PICTURE", "99")
		
		//Efetua update do campo RE0_INDDEC
		fEfd1UpRE0()					
		
		//####################################################
		// Alteracoes na tabela SR6
		//####################################################	
		fEncCMPUpdField("SX3", 2, "R6_TPJORN", "X3_USADO", X3_nU)
		fEncCMPUpdField("SX3", 2, "R6_DTPJOR", "X3_ORDEM", "44")
		fEncCMPUpdField("SX3", 2, "R6_DTPJOR", "X3_WHEN", "M->R6_TPJE12 == '2'")
		
		//              ARQ ,  ORD ,  CAMPO  		, TP , TAM	, Dec	,  TITULO		, TITSPA    	, TITENG  		, DESCRIC 						, DESCSPA			 		, DESCENG 					, PIC	, VALID							, USADO	, RELACAO	, F3   	, NivL	, RESERV 	, CHK	, TRG, PRP, BRW	, VISL, CTXT, OBR, VUSER, CBOX		, CBOXSPA	, CBOXENG	, PC, WHEN	, INIBRW, SXG  	, Fd,  PYME, CONDSQL, CHKSQL}
		aAdd(aSX3Cpos, {"SR6", "43", "R6_TPJE12"	, "C", 1   	, 0  	, "Tp Jorn Trab", "Tp Jorn Trab", "Tp Jorn Trab", "Tipo Jornada de Trabalho"	, "Tipo Jornada de Trabalho", "Tipo Jornada de Trabalho", "@9"	, "VAZIO() .OR. PERTENCE('12')"	, X3_UOB, ""       , ""  	, 1   	, X3_UnOnB_R, ""  	, "" , "S", "S"	, "A" , "R"	, "S", ""  	, cCbxTpje  , cCbxTpje	, cCbxTpje	, "", ""  	, ""   	, "" 	, "3", "S"})		
	EndIf
	
	//####################################################
	// Alteracoes na tabela SRG
	//####################################################
	//              ARQ  ,  ORD	,  CAMPO  		, TP , TAM	, Dec	,  TITULO		, TITSPA    	, TITENG  		, DESCRIC 						, DESCSPA			 		, DESCENG 					, PIC	, VALID	, USADO	, RELACAO	, F3	, NivL	, RESERV 	, CHK	, TRG, PRP, BRW	, VISL, CTXT, OBR, VUSER, CBOX	, CBOXSPA	, CBOXENG	, PC, WHEN	, INIBRW, SXG  	, Fd,  PYME, CONDSQL, CHKSQL}
	aAdd(aSX3Cpos, {"SRG", "40"	, "RG_TPDIR"	, "C", 2   	, 0  	, "Tp Resc Dire", "Tp Resc Dire", "Tp Resc Dire", "Tipo Rescisao do Diretor"	, "Tipo Rescisao do Diretor", "Tipo Rescisao do Diretor", "@!"	, ""	, X3_UOB, ""       , ""  	, 1   	, X3_UnOB_R , ""  	, "" , "S", "N"	, "V" , "R"	, "S", ""  	, ""	, ""		, ""		, "", ""	, ""   	, "" 	, "", "S"})		
	
	//Consulta padrao SRGDIR para o campo RG_TPDIR
					//XB_ALIAS	, XB_TIPO	, XB_SEQ	, XB_COLUNA	, XB_DESCRI				, XB_DESCSPA"			, XB_DESCENG			, XB_CONTEM
	Aadd(aSXBCpos,{"SRGDIR"		, "1"   	, "01"		, "RE"		, "Tipo Resc. Diretor"	, "Tipo Resc. Diretor"	, "Tipo Resc. Diretor"	, "SRG"})
	Aadd(aSXBCpos,{"SRGDIR"		, "2"   	, "01"		, "01"		, ""					, ""					, ""			    	, "fTpRescDir()"})	
	Aadd(aSXBCpos,{"SRGDIR"		, "5"   	, "01"		, ""		, ""	    			, ""					, ""					, "VAR_IXB"})
	
	fEncCMPUpdField("SX3", 2, "RG_NPROC", "X3_VISUAL", "V")
	fEncCMPUpdField("SX3", 2, "RG_OBITO", "X3_VISUAL", "V")
	fEncCMPUpdField("SX3", 2, "RG_SUCES", "X3_VISUAL", "V")
	fEncCMPUpdField("SX3", 2, "RG_OBS"	, "X3_VISUAL", "V")
	
	//####################################################
	// Alteracoes na tabela CTT
	//####################################################	
	fEncCMPUpdField("SX7", 1, "CTT_TPLOT 001", "X7_CONDIC", "(M->CTT_TPLOT $ '01*07*10*24*90')")	
	fEncCMPUpdField("SX7", 1, "CTT_TPLOT 002", "X7_CONDIC", "(M->CTT_TPLOT $ '01*07*10*24*90')")
	fEncCMPUpdField("SX3", 2, "CTT_TIPO2", "X3_VALID", "fGp17VlLot(M->CTT_TPLOT, M->CTT_TIPO2)")
	
	//####################################################
	// Sucessao de Vinculos
	//####################################################
	//             "ARQ","ORD"	,"CAMPO"  		,"TP","TAM","Dec"	,"TITULO"   	,"TITSPA"    		,"TITENG"     	,"DESCRIC"                     	,"DESCSPA"                 	,"DESCENG"              	,"PIC"  	,"VALID"                        														,"USADO","RELACAO" 	,"F3"	,NL,RESERV   	,CHK ,TRG,PRP ,BRW,VISL ,CTXT ,OBR ,VUSER,CBOX"	,"CBOXSPA"	, CBOXENG 	,PC	,WHEN				,IBW,SXG,Fd,PYME   ,"CONDSQL"   ,"CHKSQL"}
	aAdd(aSX3Cpos,{"RFZ","14"	,"RFZ_CATODS"	,"C" ,3 	,0 		,"Categ Origem","Categ Origem"		,"Categ Origem" ,"Categ Origem Dirig Sindic"	,"Categ Origem Dirig Sindic","Categ Origem Dirig Sindic","@9"       ,"VAZIO() .OR.  ((ValidRCC('S049',M->RFZ_CATODS,1,3)) .AND. M->RFZ_CATODS <> '401')" 	,X3_UOB ,""      	,"S49B"	,1 ,X3_UnOnB_R	,""  ,"" ,"S" ,"N","A"  ,"R"  ,"N" ,""   ,""	,""			,""			,"" ,"fGP926Edit()"  	,"" ,"",""	,"S"} )
	
				 //"XB_ALIAS","XB_TIPO","XB_SEQ","XB_COLUNA","XB_DESCRI"                      ,"XB_DESCSPA"             ,"XB_DESCENG"               ,"XB_CONTEM"
	Aadd(aSXBCpos,{"S49B"     ,"1"     ,"01"    ,"DB"       ,"Códigos Categorias"         ,""           			,""           				,"RCC"                          })
	Aadd(aSXBCpos,{"S49B"     ,"2"     ,"01"    ,"01"       ,"Codigo + Descrição"         ,"Codigo + Descripc."     ,"Code + Description"      ,""                             })
	Aadd(aSXBCpos,{"S49B"     ,"4"     ,"01"    ,"01"       ,"Cod Categ eSocial"          ,"Codigo"                ,"Code"                  ,"SUBSTR(RCC->RCC_CONTEU,1,3)"  })
	Aadd(aSXBCpos,{"S49B"     ,"4"     ,"01"    ,"02"       ,"Descr Categ eSocial"        ,"Descripcion"            ,"Description"            ,"SUBSTR(RCC->RCC_CONTEU,6,100)"})
	Aadd(aSXBCpos,{"S49B"     ,"5"     ,"01"    ,""         ,""                         ,""                      ,""                     ,"SUBSTR(RCC->RCC_CONTEU,1,3) " })
	Aadd(aSXBCpos,{"S49B"     ,"6"     ,"01"    ,""         ,""                         ,""                      ,""                     ,'RCC->RCC_CODIGO = "S049"'     })
	
	//####################################################
	// Funcionario
	//####################################################
	fEncCMPUpdField("SX3",2,"RA_CATEFD"   	,"X3_F3"		, "S49B")
	
	//####################################################
	// Alteracoes na tabela RFX
	//####################################################
	fEncCMPUpdField("SX3", 2, "RFX_TPESTB", "X3_VALID", "NAOVAZIO() .AND. ValidRCC('S053',M->RFX_TPESTB,1,3) .AND. fGp923TpEst()")
	
	//####################################################
	// Parametro MV_INTTAF      
	//####################################################
	//     		    X6_FIL       	, X6_VAR  		, TP 	, X6_DESCRIC                            	, X6_DSCSPA                         		, X6_DSCENG                 			, X6_DESC1                  , X6_DSCSPA1                , X6_DSCENG1            , X6_DESC2  , X6_DSCSPA2, X6_DSCENG2, CONTD	, CONTSPA	, CONTENG	, PROPRI, X6_PYME}
	Aadd(aSX6Cpos, {xFilial("SX6")	, "MV_INTTAF"	, "C"  	, "Integracao do SIGAGPE com o SIGATAF."	, "Integracion del SIGAGPE con el SIGATAF"	, "Integration of SIGAGPE with SIGATAF"	, "Informar S=Sim ou N=Nao"	, "Informar S=Si o N=No"	, "Enter S=Yes or N=No"	, "" 		, ""  		, ""  		, "N"  	, "N"   	, "N"   	, "S"  	, "S"})
						
	//Consulta: "EVESOC" - Consulta padrão especifica "Eventos eSocial"
				 //XB_ALIAS	,	  XB_TIPO	, XB_SEQ	, XB_COLUNA			, XB_DESCRI			, XB_DESCSPA       	, XB_DESCENG, XB_CONTEM
	Aadd(aSXBCpos,{"EVESOC"	,"1", "01"		, "RE"   	, "Eventos eSocial"	, "Eventos eSocial" , "Eventos eSocial"	, "SRB"   		})
	Aadd(aSXBCpos,{"EVESOC"	,"2", "01"    	, "01"    	, ""             	, ""        		, ""             	, "fGp929Eve()"	})
	Aadd(aSXBCpos,{"EVESOC"	,"5", "01"    	, ""      	, ""              , ""         		, ""             	, "VAR_IXB"  	})
	
	//Helps
	fEfd1Help()	
Else		
	cTexto += OemToAnsi(STR0001) //##"Sua base de dados não foi compatibilizada para a criação dos campos do eSocial, leiautes 1.0 e/ou 1.1. Execute o compatibilizador 218"
EndIf
	
Return Nil

/* 
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ 
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±± 
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±± 
±±³Funcao    ³fEfd1Help ³ Autor ³ Alessandro Santos     ³ Data ³25/03/2014³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±± 
±±³Descricao ³Efetua as inclusoes de helps para os campos criados.        ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±± 
±±³Sintaxe   ³ fEfd1Help() 		                                     	  ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±± 
±±³Parametros³                                                            ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±± 
±±³ Uso      ³ RHUpdEfd1   					                              ³±± 
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±± 
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±± 
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß */

Static Function fEfd1Help()

Local aHelpP	:= {}
Local aHelpE	:= {}
Local aHelpI	:= {}

//Inclusao de helps


//SR6
aHelpP := {"Informe o tipo do regime da jornada ",;
			"de trabalho. ",;
			"1-Jornada Semanal (segunda a domingo) ",; 
			"com apenas um horário por semana e ",;
			"folga fixa;",;
			"2-Demais tipos de jornada (escala, turno",;
			" de revezamento, permutas, horários ",;			
			"rotativos, etc).",;
			"Uso eSocial"}
aHelpE := {"Informe o tipo do regime da jornada ",;
			"de trabalho. ",;
			"1-Jornada Semanal (segunda a domingo) ",; 
			"com apenas um horário por semana e ",;
			"folga fixa;",;
			"2-Demais tipos de jornada (escala, turno",;
			" de revezamento, permutas, horários ",;			
			"rotativos, etc).",; 
			"Uso eSocial"}
aHelpI := {"Informe o tipo do regime da jornada ",;
			"de trabalho. ",;
			"1-Jornada Semanal (segunda a domingo) ",; 
			"com apenas um horário por semana e ",;
			"folga fixa;",;
			"2-Demais tipos de jornada (escala, turno",;
			" de revezamento, permutas, horários ",;			
			"rotativos, etc).",; 
			"Uso eSocial"}	

PutSX1Help("P"+"R6_TPJE12",aHelpP,aHelpI,aHelpE,.T.)

//SRG
aHelpP := {"Tipo de rescisão do diretor",;
			"Uso eSocial."}
aHelpE := {"Tipo de rescisão do diretor",;
			"Uso eSocial."}
aHelpI := {"Tipo de rescisão do diretor",;
			"Uso eSocial."}

PutSX1Help("P"+"RG_TPDIR",aHelpP,aHelpI,aHelpE,.T.)

//####################################################
// Sucessao de Vinculos
//####################################################
aHelpP:= {	"Informar com o código correspondente",;
			"a categoria de origem do dirigente ",;
			"sindical.",;
			"Regra: ",;
			"Este código deverá ser diferente de ",;
			"'Categoria Dirigente Sindical'",;
			"Uso eSocial."}
			
aHelpE:= {	"Informar com o código correspondente",;
			"a categoria de origem do dirigente ",;
			"sindical.",;
			"Regra: ",;
			"Este código deverá ser diferente de ",;
			"'Categoria Dirigente Sindical'",;
			"Uso eSocial."}
			
aHelpI:= {	"Informar com o código correspondente",;
			"a categoria de origem do dirigente ",;
			"sindical.",;
			"Regra: ",;
			"Este código deverá ser diferente de ",;
			"'Categoria Dirigente Sindical'",;
			"Uso eSocial."}    			
PutSX1Help( "P"+"RFZ_CATODS",aHelpP,aHelpI,aHelpE, .T. )

//CTT
aHelpP:= {"Informe o tipo de inscrição do ",;
			"estabelecimento ao qual está ",;
			"vinculada a lotação, conforme tabela ",;
			"eSocial.",;
			"Regra: ",;
			"Este campo não deverá ser preenchido ",;
			"se Tipo de Lotação for igual a 07,",;
			"10, 24 ou 90."}

aHelpE:= {"Informe el tipo de inscripcion del ",;
			"establecimiento a que se vincula el ",;
			"lugar de asignacion, de acuerdo con ",;
			"la tabla eSocial.",;
			"Regla:",;
			"No se debera completar este campo si ",;
			"el Tipo de lugar de asignacion es ",;
			"igual a 07, 10, 24 o 90."}

aHelpI:= {"Enter the type of registration of ",;
			"the establishment to which the ",;
			"capacity is connected to, according ",;
			"to the eSocial table. ",;
			"Rule:",;
			"This field cannot be filled out if ",;
			"Capacity Type equals 07, 10, 24 or 90."}

PutSX1Help("P"+"CTT_TIPO2",aHelpP,aHelpI,aHelpE,.T.)

//RFU
aHelpP := {"Informe a Filial.",;
			"Uso eSocial."}
aHelpE := {"Informe el codigo de la Sucursal.",;
			"Uso eSocial."}
aHelpI := {"Enter branch code. ",;
			"Uso eSocial."}

PutSX1Help("P"+"RFU_FILIAL",aHelpP,aHelpI,aHelpE,.T.)

aHelpP:= {"Função que originou o Log.",;			
			"Uso eSocial."}
			
aHelpE:= {"Função que originou o Log.",;			
			"Uso eSocial."}

aHelpI:= {"Função que originou o Log.",;			
			"Uso eSocial."}

PutSX1Help("P"+"RFU_FUNNAM",aHelpP,aHelpI,aHelpE,.T.)

aHelpP:= {"Evento que originou o Log.",;			
			"Uso eSocial."}
			
aHelpE:= {"Evento que originou o Log.",;			
			"Uso eSocial."}

aHelpI:= {"Evento que originou o Log.",;			
			"Uso eSocial."}

PutSX1Help("P"+"RFU_EVENTO",aHelpP,aHelpI,aHelpE,.T.)

aHelpP:= {"Usuário que gerou o log.",;
			"Uso eSocial."}

aHelpE:= {"Usuário que gerou o log.",;
			"Uso eSocial."}

aHelpI:= {"Usuário que gerou o log.",;
			"Uso eSocial."}

PutSX1Help("P"+"RFU_USERID",aHelpP,aHelpI,aHelpE,.T.)

aHelpP:= {"Data de geração do log.",;
			"Uso eSocial."}

aHelpE:= {"Data de geração do log.",;
			"Uso eSocial."}

aHelpI:= {"Data de geração do log.",;
			"Uso eSocial."}

PutSX1Help("P"+"RFU_DATA",aHelpP,aHelpI,aHelpE,.T.)

aHelpP:= {"Horário de geração do log.",;
			"Uso eSocial."}

aHelpE:= {"Horário de geração do log.",;
			"Uso eSocial."}

aHelpI:= {"Horário de geração do log.",;
			"Uso eSocial."}

PutSX1Help("P"+"RFU_TIME",aHelpP,aHelpI,aHelpE,.T.)

aHelpP:= {"Descrição do log de evento eSocial.",;
			"Uso eSocial."}			

aHelpE:= {"Descrição do log de evento eSocial.",;
			"Uso eSocial."}

aHelpI:= {"Descrição do log de evento eSocial.",;
			"Uso eSocial."}

PutSX1Help("P"+"RFU_LOG",aHelpP,aHelpI,aHelpE,.T.)

aHelpP:= {"Descrição da solução para evento eSocial.",;
			"Uso eSocial."}			

aHelpE:= {"Descrição da solução para evento eSocial.",;
			"Uso eSocial."}

aHelpI:= {"Descrição da solução para evento eSocial.",;
			"Uso eSocial."}

PutSX1Help("P"+"RFU_SOLUCA",aHelpP,aHelpI,aHelpE,.T.)

aHelpP:= {"Tipo do Log gerado pelas rotinas eSocial.",;
			"1=Gerado; 2=Erro",;
			"Uso eSocial."}			

aHelpE:= {"Tipo do Log gerado pelas rotinas eSocial.",;
			"1=Gerado; 2=Erro",;
			"Uso eSocial."}		

aHelpI:= {"Tipo do Log gerado pelas rotinas eSocial.",;
			"1=Gerado; 2=Erro",;
			"Uso eSocial."}		

PutSX1Help("P"+"RFU_TPLOG",aHelpP,aHelpI,aHelpE,.T.)

Return()

/* 
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ 
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±± 
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±± 
±±³Funcao    ³fEfd1UpRE0³ Autor ³ Alessandro Santos     ³ Data ³25/03/2014³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±± 
±±³Descricao ³Efetua update do campo RE0_INDDEC.        				  ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±± 
±±³Sintaxe   ³ fEfd1UpRE0() 		                                   	  ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±± 
±±³Parametros³                                                            ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±± 
±±³ Uso      ³ RHUpdEfd1   					                              ³±± 
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±± 
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±± 
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß */

Static Function fEfd1UpRE0()

Local cQuery 	:= ""
Local nPos 		:= 0
Local lAlter	:= .F.
Local aRE0 		:= {}

//De-Para campo RE0_INDDEC
aAdd(aRE0, {"1", "10"})
aAdd(aRE0, {"2", "08"})
aAdd(aRE0, {"3", "01"})
aAdd(aRE0, {"4", "04"})
aAdd(aRE0, {"5", "09"})
aAdd(aRE0, {"9", ""})

cTexto += Replicate("-",128) + CHR(13)+CHR(10)
cTexto += OemToAnsi(STR0002) + Chr(13) + Chr(10) //##"Iniciando update dos indicativos de decisão na tabela RE0..."    

//Posiciona no inicio do arquivo   	
RE0->(dbGoTop())

While RE0->(!Eof())			 
	nPos := aScan(aRE0, {|x| AllTrim(x[1]) == AllTrim(RE0->RE0_INDDEC)})
		
	If nPos > 0						 			
		RecLock("RE0", .F.)
			RE0->RE0_INDDEC := aRE0[nPos, 2]
		MsUnlock()
		
		lAlter	:= .T.
		cTexto += OemToAnsi(STR0003) + " " + aRE0[nPos, 1] + " " + OemToAnsi(STR0004) + " " + aRE0[nPos, 2] + " " + OemToAnsi(STR0005) + " " + RE0->RE0_TPPROC + "/" + RE0->RE0_PROJUD + Chr(13) + Chr(10) //##"O indicativo de decisão"##"foi alterado para"##"no processo:"						
	EndIf
		
	RE0->(DbSkip())
EndDo

	
If lAlter
	cTexto += OemToAnsi(STR0006) + Chr(13) + Chr(10) + Chr(13) + Chr(10) //##"Fim das alterações na tabela RE0." 
Else
	cTexto += OemToAnsi(STR0007) + Chr(13) + Chr(10) + Chr(13) + Chr(10) //##"Não ocorreram alteraçãos na tabela RE0." 
EndIf	

Return()	