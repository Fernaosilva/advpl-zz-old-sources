#INCLUDE "aptr020.ch"
#INCLUDE "protheus.ch"      
#INCLUDE "report.ch"

Static	lPropri	:=	IIF(TamSx3("RE5_TABELA")[1]==3,.F.,.T.)	//Verifica se a Categoria tem "S-Sistema" ou "U-Usuario"

/*/

ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³APTR020   º Autor ³ Andreia Santos                  º Data ³  10/08/2004 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Historico dos Processos.                                                º±±
±±º          ³                                                                         º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Processos Trabalhistas                                                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºTania	 ³ 07/07/2005 ³ Ficha          ³ Foi acertada a consistencia das perguntas º±±
±±º      	 ³            ³ 002190/2005-00 ³ SX1. Incluida impressao das Pericias, Des-º±±
±±º      	 ³            ³                ³ pesas, Bens Garantia/Penhora e Sentencas. º±±
±±ºTania	 ³ 28/10/2005 ³ BOPS 0087402   ³ Foi incluida a impressao da pasta Despe-  º±±
±±º      	 ³            ³                ³ sas / Pagamentos.                         º±±
±±ºTania	 ³ 17/08/2006 ³ BOPS 0103900   ³ Substituidos textos por strings do CH.    º±±
±±º      	 ³            ³                ³ Incluidas as Testemunhas da Audiencia.    º±±
±±º      	 ³            ³                ³ Excluida opcao de impressao dos Depositos º±±
±±º      	 ³            ³                ³ Recursivos.                               º±±
±±ºTania     ³ 22/08/2006 ³ 0100232        ³ Relatorio personalizavel para atender ao  º±±
±±º          ³ 12/10/2006 ³                ³ Release 4.                                º±±
±±ºLuiz Gus. ³ 06/02/2007 ³                ³ Retiradas funcoes de ajuste de dicionario.º±±
±±ºBruno	 ³ 09/06/2008 ³ 146807         ³ Ajustada rotina para que caso haja um     º±±
±±º			 ³			  ³				   ³ funcionario e um participante com a mesma º±±
±±º			 ³			  ³				   ³ matricula,no relatorio imprima a matriculaº±±
±±º			 ³			  ³				   ³ do participante e nao do funcionario.     º±±
±±ºAllyson M.³ 25/09/2009 ³00000023663/2009³ Ajuste na impressao do relatorio R4 para  º±±                 
±±º			 ³		      ³----------------³ que seja possivel imprimir pastas dos pro-º±± 
±±º			 ³		      ³----------------³ cessos individualmente.		 		   º±± 
±±ºAllyson M.³ 15/10/2009 ³00000025639/2009³ Ajuste na impressao do relatorio R4 para  º±±                 
±±º			 ³		      ³----------------³ que a celula REJ_NOME utilize fDesc()     º±± 
±±ºAlex Fagun³ 19/05/2011 ³00000010028/2011³ Ajuste para eliminar as pictures de algunsº±±                 
±±º			 ³		      ³----------------³ campos,apresentava error.log no relatorio.º±±  
±±ºGustavo M.³ 24/11/2011 ³00000029157/2011³ Ajuste para corrigir tamanho do campo RE0_º±±                 
±±º			 ³		      ³----------------³ IDT									   º±±
±±ºM.Silveira³ 15/04/2013 ³          TGYZ60³ Ajuste na pesquisa pela descricao de Tiposº±±
±±º			 ³		      ³----------------³ p/ tratar o campo tabela com tamanho 4.   º±±
±±ºFabio G.  ³ 30/04/2013 ³          THCE73³ Ajuste na exibicao de dados de Pleitos    º±±
±±º			 ³		      ³----------------³ p/ Rel. Personalizado e Nao Personalizado.º±±
±±ºFabio G.  ³ 09/12/2013 ³          TICGPS³ Ajuste para verificar Filial da tabela RE0º±±
±±º			 ³		      ³----------------³ corretamente no Relatorio.	   			   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function APTR020()
Local oReport   
Local aArea 	:= GetArea()
Private Inclui	:= .F.

AjustaSX3()

If FindFunction("TRepInUse") .And. TRepInUse()

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica as perguntas selecionadas                           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	pergunte("APT20R",.F.) 

    oReport := ReportDef()
    oReport:PrintDialog()
Else
 	APTR020R3()
EndIF    

RestArea( aArea )

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ ReportDef  ³ Autor ³ Tania Bronzeri        ³ Data ³22/08/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Historico dos Processos                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ APTR020                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico - Release 4                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function ReportDef()
Local oReport 
Local oSection1 
Local oSection2     
Local oSection3 
Local oSection4 
Local oSection5     
Local oSection6 
Local oSection7 
Local oSection8     
Local oSection9 
Local oSection10 
Local oSection11 
Local cDesc1		:=	OemToAnsi(STR0001) + OemToAnsi(STR0002) + OemToAnsi(STR0003)	
	//"Historico dos Processos" ### "Ser  impresso de acordo com os parametros solicitados pelo"  ### "usu rio."
Private aOrd    := {OemToAnsi(STR0036)}	//"Processo"	
Private cTitulo	:= OemToAnsi(STR0001)	//"Historico dos Processos"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Criacao dos componentes de impressao                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DEFINE REPORT oReport NAME "APTR020" TITLE cTitulo PARAMETER "APT20R" ACTION {|oReport| APT20Imp(oReport)} DESCRIPTION OemToAnsi(STR0081)
		//"Emite Relatorio de Historico dos Processos Trabalhistas."

	DEFINE SECTION oSection1 OF oReport TITLE OemToAnsi(STR0077) TABLES "RE0","REC","RER","RE1","SA1","RCE","RE5" ORDERS aOrd	//Processo
	//"                                                         P R O C E S S O                                                            "
		DEFINE BORDER OF oSection1 EDGE_ALL

		DEFINE CELL NAME "RE0_NUM"		OF oSection1 ALIAS "RE0"
		DEFINE CELL NAME "RE0_DESCR"  	OF oSection1 ALIAS "RE0"
		DEFINE CELL NAME "RE0_DTPROC"	OF oSection1 ALIAS "RE0"
		DEFINE CELL NAME "RE0_TPACAO"  	OF oSection1 ALIAS "RE0"
		DEFINE CELL NAME "RE0_FASEDS"	OF oSection1 TITLE OemToAnsi(STR0082) SIZE 30	;
				BLOCK {||RE0FaseDsX3Relacao("RE0")}
		DEFINE CELL NAME "RE0_RECLAM"	OF oSection1 TITLE OemToAnsi(STR0076) SIZE 6	;	//"Reclamante"
				BLOCK {||Left(If(RE0->RE0_TPACAO#"1",space(06),RE0->RE0_RECLAM)+space(06),6)}
		DEFINE CELL NAME "RE0_RECNOM"	OF oSection1 TITLE OemToAnsi(STR0083) SIZE 30	;		//"Nome do Reclamante"
				BLOCK {||Left(If(RE0->RE0_TPACAO#"1",OemToAnsi(STR0084),fDesc("RD0",RE0->RE0_RECLAM,"RD0_NOME"))+Space(31),31)}	//"DIVERSOS"
		DEFINE CELL NAME "RE0_FUNASS"  	OF oSection1 TITLE OemToAnsi(STR0085) SIZE 6	;	//"Matr.Func.Assoc."
				BLOCK {||IIF(!Empty(RE0->RE0_RECLAM),EntGetInfo("SRA","RA_MAT",RE0->RE0_RECLAM),"")}
		DEFINE CELL NAME "RE0_DESLIG"	OF oSection1 TITLE OemToAnsi(STR0086) SIZE 10	;	//"Desligamento"
				BLOCK {||IIF(!Empty(RE0->RE0_RECLAM),DtoC(EntGetInfo("SRA","RA_DEMISSA",RE0->RE0_RECLAM)),"  /  /  ")}
		DEFINE CELL NAME "RE0_LIMITE"  	OF oSection1 ALIAS "RE0"
		DEFINE CELL NAME "RE0_CC"	  	OF oSection1 ALIAS "RE0" 
		DEFINE CELL NAME "RE0_ANO"		OF oSection1 TITLE OemToAnsi(STR0087) SIZE 4	;	//"Ano"
				BLOCK {||Transform(Year(RE0->RE0_DTPROC),"9999")}
		DEFINE CELL NAME "RE0_N1INST"	OF oSection1 ALIAS "RE0"
		DEFINE CELL NAME "RE0_N2INST"	OF oSection1 ALIAS "RE0"
		DEFINE CELL NAME "RE0_NSUPTR"	OF oSection1 ALIAS "RE0"
		DEFINE CELL NAME "RE0_NCONS"	OF oSection1 ALIAS "RE0"
		DEFINE CELL NAME "RE0_COMAR"	OF oSection1 ALIAS "RE0"
		DEFINE CELL NAME "REC_NOME"		OF oSection1 ALIAS "REC"
		DEFINE CELL NAME "RER_DESCR"	OF oSection1 ALIAS "RER"
		DEFINE CELL NAME "RE0_VARA"		OF oSection1 ALIAS "RE0"
		DEFINE CELL NAME "RE1_DESCR"	OF oSection1 ALIAS "RE1"
		DEFINE CELL NAME "RE0_CODCLI"	OF oSection1 ALIAS "RE0"
		DEFINE CELL NAME "RE0_LOJA"		OF oSection1 ALIAS "RE0"
		DEFINE CELL NAME "A1_NOME"		OF oSection1 ALIAS "SA1"
		DEFINE CELL NAME "RE0_CODSIN"	OF oSection1 ALIAS "RE0"
		DEFINE CELL NAME "RCE_DESCRI"	OF oSection1 ALIAS "RCE"
		DEFINE CELL NAME "RE0_DTPROT"	OF oSection1 ALIAS "RE0"
		DEFINE CELL NAME "RE0_DTDIST"	OF oSection1 ALIAS "RE0"
		DEFINE CELL NAME "RE0_DTCITA"	OF oSection1 ALIAS "RE0"
		DEFINE CELL NAME "RE0_DTPRES"	OF oSection1 ALIAS "RE0"
		DEFINE CELL NAME "RE0_DTARQU"	OF oSection1 ALIAS "RE0"
		DEFINE CELL NAME "RE0_VLRCSA"	OF oSection1 ALIAS "RE0"
		DEFINE CELL NAME "RE0_IDT"		OF oSection1 ALIAS "RE0"
		DEFINE CELL NAME "RE0_VLRCOR"	OF oSection1 ALIAS "RE0"
		DEFINE CELL NAME "RE0_VLRPGT"	OF oSection1 ALIAS "RE0"
		IF(RE0->(FieldPos("RE0_VLPGCO"))<>0)
			DEFINE CELL NAME "RE0_VLPGCO" OF oSection1 ALIAS "RE0"
		EndIf
		DEFINE CELL NAME "RE0_PROGN"	OF oSection1 ALIAS "RE0"
		DEFINE CELL NAME "RE5_DESCR"	OF oSection1 ALIAS "RE5"
		DEFINE CELL NAME "RE0_RISCO"	OF oSection1 ALIAS "RE0"
		DEFINE CELL NAME "RE0_SITE"		OF oSection1 ALIAS "RE0"
		DEFINE CELL NAME "RE0_LOCARQ"	OF oSection1 ALIAS "RE0"
		DEFINE CELL NAME "RE0_COBS"	 	OF oSection1 ALIAS "RE0"	SIZE 150 	;
				BLOCK {||MSMM(RE0->RE0_COBS,,,,3,,,,,"RE6")}

		oSection1:ShowHeader()
		oSection1:SetLineStyle()  
		oSection1:SetPageBreak()     
		oSection1:Cell("RE0_COBS"):SetLineBreak()		//Impressao de campo Memo
		TRPosition():New(oSection1,"REC",1,{|| RhFilial("REC",RE0->RE0_FILIAL)+RE0->RE0_COMAR},.T.)
		TRPosition():New(oSection1,"RER",1,{|| RhFilial("RER",REC->REC_FILIAL)+REC->REC_REGIAO},.T.)
		TRPosition():New(oSection1,"RE1",1,{|| RhFilial("RE1",RE0->RE0_FILIAL)+RE0->RE0_COMAR+RE0->RE0_VARA},.T.)
		TRPosition():New(oSection1,"SA1",1,{|| RhFilial("SA1",RE0->RE0_FILIAL)+RE0->RE0_CODCLI+RE0->RE0_LOJA},.T.)
		TRPosition():New(oSection1,"RCE",1,{|| RhFilial("RCE",RE0->RE0_FILIAL)+RE0->RE0_CODSIN},.T.)
		IF lPropri
			TRPosition():New(oSection1,"RE5",1,{|| RhFilial("RE5",RE0->RE0_FILIAL)+"RE0 "+RE0->RE0_PROGN},.T.)
		Else
			TRPosition():New(oSection1,"RE5",1,{|| RhFilial("RE5",RE0->RE0_FILIAL)+"RE0"+RE0->RE0_PROGN},.T.)
		EndIf


	DEFINE SECTION oSection2 OF oSection1 TITLE OemToAnsi(STR0048) TABLES "REL","RD0","RE5","SRA","SRV"
	//"                                                          P L E I T O S                                                           "
		DEFINE BORDER OF oSection2 EDGE_ALL

		DEFINE CELL NAME "REL_PRONUM"	OF oSection2 ALIAS "REL"
		DEFINE CELL NAME "REL_CODPLT"	OF oSection2 ALIAS "REL"
		DEFINE CELL NAME "REL_DESCR"	OF oSection2 ALIAS "REL"
		DEFINE CELL NAME "REL_RECLAM" 	OF oSection2 ALIAS "REL"
		DEFINE CELL NAME "RD0_NOME"		OF oSection2 ALIAS "RD0"
		DEFINE CELL NAME "REL_TPPLT" 	OF oSection2 ALIAS "REL"
		DEFINE CELL NAME "RE5_DESCR"	OF oSection2 ALIAS "RE5"
		DEFINE CELL NAME "REL_FUNASS"	OF oSection2 ALIAS "REL"
		DEFINE CELL NAME "RA_NOME"		OF oSection2 TITLE "" SIZE 30	;
				BLOCK {||IIF(!EMPTY(REL->REL_RECLAM),EntGetInfo("SRA","RA_NOME",REL->REL_RECLAM),"")}
		DEFINE CELL NAME "RA_DEMISSA" 	OF oSection2 ALIAS "SRA"
		DEFINE CELL NAME "REL_LIMITE" 	OF oSection2 ALIAS "REL"
		DEFINE CELL NAME "REL_VERBA" 	OF oSection2 ALIAS "REL"
		DEFINE CELL NAME "RV_DESC"		OF oSection2 ALIAS "SRV"
		DEFINE CELL NAME "REL_PERINI"	OF oSection2 ALIAS "REL"
		DEFINE CELL NAME "REL_PERFIM" 	OF oSection2 ALIAS "REL"
		DEFINE CELL NAME "REL_PARAD1" 	OF oSection2 ALIAS "REL"
		DEFINE CELL NAME "REL_PARNO1"	OF oSection2 TITLE "" SIZE 30	;
				BLOCK {||fDesc("RD0",REL->REL_PARAD1,"RD0_NOME")}
		DEFINE CELL NAME "REL_PARAD2" 	OF oSection2 ALIAS "REL"
		DEFINE CELL NAME "REL_PARNO2"	OF oSection2 TITLE "" SIZE 30	;
				BLOCK {||fDesc("RD0",REL->REL_PARAD2,"RD0_NOME")}
		DEFINE CELL NAME "REL_PARAD3" 	OF oSection2 ALIAS "REL"
		DEFINE CELL NAME "REL_PARNO3"	OF oSection2 TITLE "" SIZE 30	;
				BLOCK {||fDesc("RD0",REL->REL_PARAD3,"RD0_NOME")}
		DEFINE CELL NAME "REL_VALPLT"	OF oSection2 ALIAS "REL"
		DEFINE CELL NAME "REL_IDT"		OF oSection2 ALIAS "REL"
		DEFINE CELL NAME "REL_VLRCOR"	OF oSection2 ALIAS "REL"
		DEFINE CELL NAME "REL_COBS"	 	OF oSection2 ALIAS "REL" SIZE 150		;
				BLOCK {||MSMM(REL->REL_COBS,,,,3,,,,,"RE6")}

		oSection2:ShowHeader()
		oSection2:SetLineStyle()                                      
		oSection2:Cell("REL_COBS"):SetLineBreak()		//Impressao de campo Memo
		TRPosition():New(oSection2,"RD0",1,{|| RhFilial("RD0",REL->REL_FILIAL)+REL->REL_RECLAM},.T.)
		TRPosition():New(oSection2,"SRA",1,{|| RhFilial("SRA",REL->REL_FILIAL)+REL->REL_FUNASS},.T.)
		TRPosition():New(oSection2,"SRV",1,{|| RhFilial("SRV",REL->REL_FILIAL)+REL->REL_VERBA},.T.)
		IF lPropri
			TRPosition():New(oSection2,"RE5",1,{|| RhFilial("RE5",REL->REL_FILIAL)+"REL "+REL->REL_TPPLT},.T.)
		Else
			TRPosition():New(oSection2,"RE5",1,{|| RhFilial("RE5",REL->REL_FILIAL)+"REL"+REL->REL_TPPLT},.T.)
		EndIf


	DEFINE SECTION oSection3 OF oSection2 TITLE OemToAnsi(STR0078) TABLES "REH","RE5","RD0","REU"
	//"                                                         P E R I C I A S                                                            "
		DEFINE BORDER OF oSection3 EDGE_ALL

		DEFINE CELL NAME "REH_PRONUM"	OF oSection3 ALIAS "REH"
		DEFINE CELL NAME "REH_CODPLT"	OF oSection3 ALIAS "REH"
		DEFINE CELL NAME "REH_DTPERI" 	OF oSection3 ALIAS "REH"
		DEFINE CELL NAME "REH_TIPO"		OF oSection3 ALIAS "REH"
		DEFINE CELL NAME "RE5_DESCR"	OF oSection3 ALIAS "RE5"
		DEFINE CELL NAME "REH_DTSOLI"	OF oSection3 ALIAS "REH"
		DEFINE CELL NAME "REH_RESULT"	OF oSection3 ALIAS "REH"
		DEFINE CELL NAME "REH_RESDES"	OF oSection3 ALIAS "REH"  		;	
				BLOCK{||IIF(lPropri,fDesc("RE5","RST "+REH->REH_RESULT,"RE5_DESCR"),fDesc("RE5","RST"+REH->REH_RESULT,"RE5_DESCR"))}
		DEFINE CELL NAME "REH_PERITO"	OF oSection3 ALIAS "REH"
		DEFINE CELL NAME "RD0_NOME"		OF oSection3 ALIAS "RD0"
		DEFINE CELL NAME "REH_PERSGL"	OF oSection3 ALIAS "REH"
		DEFINE CELL NAME "REU_NUMREG"	OF oSection3 ALIAS "REU"
		DEFINE CELL NAME "REH_ASSTEC"	OF oSection3 ALIAS "REH"
		DEFINE CELL NAME "REH_ASSNOM"	OF oSection3 ALIAS "REH" 		;	
				BLOCK{||fDesc("RD0",REH->REH_ASSTEC,"RD0_NOME")}
		DEFINE CELL NAME "REH_COBS"	 	OF oSection3 ALIAS "REH"	SIZE 150		;
				BLOCK {||MSMM(REH->REH_COBS,,,,3,,,,,"RE6")}

		oSection3:SetLineStyle()                                      
		oSection3:SetLeftMargin(15)
		oSection3:ShowHeader()
		oSection3:Cell("REH_COBS"):SetLineBreak()		//Impressao de campo Memo
		TRPosition():New(oSection3,"RD0",1,{|| RhFilial("RD0",REH->REH_FILIAL)+REH->REH_PERITO},.T.)
		TRPosition():New(oSection3,"REU",1,{|| RhFilial("REU",REH->REH_FILIAL)+REH->REH_PERITO+REH->REH_PERSGL},.T.)
		IF lPropri
			TRPosition():New(oSection3,"RE5",1,{|| RhFilial("RE5",REH->REH_FILIAL)+"REH "+REH->REH_TIPO},.T.)
		Else
			TRPosition():New(oSection3,"RE5",1,{|| RhFilial("RE5",REH->REH_FILIAL)+"REL"+REH->REH_TIPO},.T.)
		EndIf


	DEFINE SECTION oSection4 OF oSection1 TITLE OemToAnsi(STR0067) TABLES "RE4","RD0","RE8","REU","RE3"
	//"                                                        A D V O G A D O S                                                          "
		DEFINE BORDER OF oSection4 EDGE_ALL

		DEFINE CELL NAME "RE4_PRONUM"	OF oSection4 ALIAS "RE4"
		DEFINE CELL NAME "RE4_CODADV"	OF oSection4 ALIAS "RE4"
		DEFINE CELL NAME "RD0_NOME"		OF oSection4 ALIAS "RD0"
		DEFINE CELL NAME "RE8_SIGLA"	OF oSection4 ALIAS "RE8"
		DEFINE CELL NAME "REU_NUMREG" 	OF oSection4 ALIAS "REU"
		DEFINE CELL NAME "RE4_PARTE" 	OF oSection4 ALIAS "RE4"
		DEFINE CELL NAME "RE4_ESCRIT"	OF oSection4 ALIAS "RE4"
		DEFINE CELL NAME "RE3_NOME"		OF oSection4 ALIAS "RE3"
		DEFINE CELL NAME "RE4_DTINGR" 	OF oSection4 ALIAS "RE4"
		DEFINE CELL NAME "RE4_DTAFAS" 	OF oSection4 ALIAS "RE4"
		DEFINE CELL NAME "RE4_COBS"	 	OF oSection4 ALIAS "RE4"	SIZE 150 		;
				BLOCK {||MSMM(RE4->RE4_COBS,,,,3,,,,,"RE6")}

		oSection4:ShowHeader()
		oSection4:SetLineStyle()                                      
		oSection4:Cell("RE4_COBS"):SetLineBreak()		//Impressao de campo Memo
		TRPosition():New(oSection4,"RD0",1,{|| RhFilial("RD0",RE4->RE4_FILIAL)+RE4->RE4_CODADV},.T.)
		TRPosition():New(oSection4,"RE8",1,{|| xFilial("RE8")+"ADV"},.T.)
		TRPosition():New(oSection4,"REU",1,{|| RhFilial("REU",RE4->RE4_FILIAL)+RE4->RE4_CODADV+fDesc("RE8","ADV","RE8_SIGLA")},.T.)
		TRPosition():New(oSection4,"RE3",1,{|| RhFilial("RE3",RE4->RE4_FILIAL)+RE4->RE4_ESCRIT},.T.)


	DEFINE SECTION oSection5 OF oSection1 TITLE OemToAnsi(STR0068) TABLES "REA","RE5","RD0","RE8","REU","REJ"
	//"                                                       A U D I E N C I A S                                                         "
		DEFINE BORDER OF oSection5 EDGE_ALL

		DEFINE CELL NAME "REA_PRONUM"	OF oSection5 ALIAS "REA"
		DEFINE CELL NAME "REA_DATA"		OF oSection5 ALIAS "REA"
		DEFINE CELL NAME "REA_HORA"		OF oSection5 ALIAS "REA"
		DEFINE CELL NAME "REA_TIPO" 	OF oSection5 ALIAS "REA"
		DEFINE CELL NAME "RE5_DESCR"	OF oSection5 ALIAS "RE5"
		DEFINE CELL NAME "REA_TPPREP" 	OF oSection5 ALIAS "REA"
		DEFINE CELL NAME "REA_PRECOD"	OF oSection5 ALIAS "REA"
		DEFINE CELL NAME "RD0_NOME"		OF oSection5 ALIAS "RD0"
		DEFINE CELL NAME "REA_ADRDAC" 	OF oSection5 ALIAS "REA"
		DEFINE CELL NAME "REA_ADRDAN"	OF oSection5 ALIAS "REA"		;
				BLOCK {||fDesc("RD0",REA->REA_ADRDAC,"RD0_NOME")}
		DEFINE CELL NAME "RE8_SIGLA" 	OF oSection5 ALIAS "RE8"
		DEFINE CELL NAME "REU_NUMREG" 	OF oSection5 ALIAS "REU"
		DEFINE CELL NAME "REA_ADRTEC"	OF oSection5 ALIAS "REA"
		DEFINE CELL NAME "REA_ADRTEN"	OF oSection5 ALIAS "REA"		;
				BLOCK {||fDesc("RD0",REA->REA_ADRTEC,"RD0_NOME")}
		DEFINE CELL NAME "RE8_SIGLA" 	OF oSection5 ALIAS "RE8"
		DEFINE CELL NAME "REA_OABRTE"	OF oSection5 ALIAS "REA"		;
				BLOCK {||fDesc("REU",REA->REA_ADRTEC+(FDESC("RE8","ADV","RE8_SIGLA")),"REU_NUMREG")}
		DEFINE CELL NAME "REA_JUIZ_C"	OF oSection5 ALIAS "REA"
		DEFINE CELL NAME "REJ_NOME" 	OF oSection5 ALIAS "REJ"        ;
				BLOCK {||fDesc("REJ",REA->REA_JUIZ_C,"REJ_NOME")}
		DEFINE CELL NAME "REA_VALOFE" 	OF oSection5 ALIAS "REA"
		DEFINE CELL NAME "REA_VALACO" 	OF oSection5 ALIAS "REA"
		DEFINE CELL NAME "REA_REPLIC" 	OF oSection5 ALIAS "REA"
		DEFINE CELL NAME "REA_REPPRZ"	OF oSection5 ALIAS "REA"
		DEFINE CELL NAME "REA_CCONCL" 	OF oSection5 ALIAS "REA"	SIZE 150 		;
				BLOCK {||MSMM(REA->REA_CCONCL,,,,3,,,,,"RE6")}
		DEFINE CELL NAME "REA_CPROVI" 	OF oSection5 ALIAS "REA"	SIZE 150 		;
				BLOCK {||MSMM(REA->REA_CPROVI,,,,3,,,,,"RE6")}
		DEFINE CELL NAME "REA_COBS" 	OF oSection5 ALIAS "REA"	SIZE 150 		;
				BLOCK {||MSMM(REA->REA_COBS,,,,3,,,,,"RE6")}

		oSection5:ShowHeader()
		oSection5:SetLineStyle()                                      
		oSection5:Cell("REA_COBS"):SetLineBreak()		//Impressao de campo Memo Observacoes
		oSection5:Cell("REA_CCONCL"):SetLineBreak()		//Impressao de campo Memo Conclusao
		oSection5:Cell("REA_CPROVI"):SetLineBreak()		//Impressao de campo Memo Providencias
		TRPosition():New(oSection5,"RD0",1,{|| RhFilial("RD0",REA->REA_FILIAL)+REA->REA_PRECOD},.T.)
		TRPosition():New(oSection5,"RE8",1,{|| xFilial("RE8")+"ADV"},.T.)
		TRPosition():New(oSection5,"REU",1,{|| RhFilial("REU",REA->REA_FILIAL)+REA->REA_ADRDAC+(fDesc("RE8","ADV","RE8_SIGLA"))},.T.)
		TRPosition():New(oSection5,"REU",1,{|| RhFilial("REU",REA->REA_FILIAL)+REA->REA_ADRDAC+(fDesc("RE8","ADV","RE8_SIGLA"))},.T.)
		IF lPropri
			TRPosition():New(oSection5,"RE5",1,{|| RhFilial("RE5",REA->REA_FILIAL)+"REA "+REA->REA_TIPO},.T.)
		Else
			TRPosition():New(oSection5,"RE5",1,{|| RhFilial("RE5",REA->REA_FILIAL)+"REA"+REA->REA_TIPO},.T.)
		EndIf


	DEFINE SECTION oSection6 OF oSection5 TITLE OemToAnsi(STR0066) TABLES "RE9","RD0"
	//"                                                      T E S T E M U N H A S                                                        "
		DEFINE BORDER OF oSection6 EDGE_ALL

		DEFINE CELL NAME "RE9_PRONUM"	OF oSection6 ALIAS "RE9"
		DEFINE CELL NAME "RE9_DATA"		OF oSection6 ALIAS "RE9"
		DEFINE CELL NAME "RE9_TESCOD" 	OF oSection6 ALIAS "RE9"
		DEFINE CELL NAME "RD0_NOME"		OF oSection6 ALIAS "RD0"
		DEFINE CELL NAME "RE9_PARTE"	OF oSection6 ALIAS "RE9"
		DEFINE CELL NAME "RE9_COBS"	 	OF oSection6 ALIAS "RE9"	SIZE 150		;
				BLOCK {||MSMM(RE9->RE9_COBS,,,,3,,,,,"RE6")}

		oSection6:SetLineStyle()                                      
		oSection6:SetLeftMargin(15)
		oSection6:ShowHeader()
		oSection6:Cell("RE9_COBS"):SetLineBreak()		//Impressao de campo Memo
		TRPosition():New(oSection6,"RD0",1,{|| RhFilial("RD0",RE9->RE9_FILIAL)+RE9->RE9_TESCOD},.T.)


	DEFINE SECTION oSection7 OF oSection1 TITLE OemToAnsi(STR0079) TABLES "REO","RE5","REJ","RD0"
	//"                                                      O C O R R E N C I A S                                                         "
		DEFINE BORDER OF oSection7 EDGE_ALL

		DEFINE CELL NAME "REO_PRONUM"	OF oSection7 ALIAS "REO"
		DEFINE CELL NAME "REO_DATA"		OF oSection7 ALIAS "REO"
		DEFINE CELL NAME "REO_LIMITE"	OF oSection7 ALIAS "REO"
		DEFINE CELL NAME "REO_TIPO" 	OF oSection7 ALIAS "REO"
		DEFINE CELL NAME "RE5_DESCR"	OF oSection7 ALIAS "RE5"
		DEFINE CELL NAME "REO_JUIZ_C"	OF oSection7 ALIAS "REO"
		DEFINE CELL NAME "REJ_NOME" 	OF oSection7 ALIAS "REJ"
		DEFINE CELL NAME "REO_CODADV" 	OF oSection7 ALIAS "REO"
		DEFINE CELL NAME "RD0_NOME"		OF oSection7 ALIAS "RD0"
		DEFINE CELL NAME "REO_COCOR" 	OF oSection7 ALIAS "REO"	SIZE 150 		;
				BLOCK {||MSMM(REO->REO_COCOR,,,,3,,,,,"RE6")}

		oSection7:ShowHeader()
		oSection7:SetLineStyle()                                      
		oSection7:Cell("REO_COCOR"):SetLineBreak()		//Impressao de campo Memo Observacoes
		TRPosition():New(oSection7,"REJ",1,{|| RhFilial("REJ",REO->REO_FILIAL)+REO->REO_JUIZ_C},.T.)
		TRPosition():New(oSection7,"RD0",1,{|| RhFilial("RD0",REO->REO_FILIAL)+REO->REO_CODADV},.T.)
		IF lPropri
			TRPosition():New(oSection7,"RE5",1,{|| RhFilial("RE5",REO->REO_FILIAL)+"REO "+REO->REO_TIPO},.T.)
		Else
			TRPosition():New(oSection7,"RE5",1,{|| RhFilial("RE5",REO->REO_FILIAL)+"REO"+REO->REO_TIPO},.T.)
		EndIf


	DEFINE SECTION oSection8 OF oSection1 TITLE OemToAnsi(STR0055) TABLES "RES","RE5","REJ","RD0","REU"
	//"                                                        S E N T E N C A S                                                          "
		DEFINE BORDER OF oSection8 EDGE_ALL

		DEFINE CELL NAME "RES_PRONUM"	OF oSection8 ALIAS "RES"
		DEFINE CELL NAME "RES_JULGAM"	OF oSection8 ALIAS "RES"
		DEFINE CELL NAME "RES_TIPO" 	OF oSection8 ALIAS "RES"
		DEFINE CELL NAME "RE5_DESCR"	OF oSection8 ALIAS "RE5"
		DEFINE CELL NAME "RES_JUIZ_C"	OF oSection8 ALIAS "RES"
		DEFINE CELL NAME "REJ_NOME" 	OF oSection8 ALIAS "REJ"
		DEFINE CELL NAME "RES_PUBLIC"	OF oSection8 ALIAS "RES"
		DEFINE CELL NAME "RES_JAUX1" 	OF oSection8 ALIAS "RES"
		DEFINE CELL NAME "RES_JAX1NO"	OF oSection8 ALIAS "RES"		;
				BLOCK {||fDesc("REJ",RES->RES_JAUX1,"REJ_NOME")}
		DEFINE CELL NAME "RES_JAUX2" 	OF oSection8 ALIAS "RES"
		DEFINE CELL NAME "RES_JAX2NO"	OF oSection8 ALIAS "RES"		;
				BLOCK {||fDesc("REJ",RES->RES_JAUX2,"REJ_NOME")}
		DEFINE CELL NAME "RES_VALCON"	OF oSection8 ALIAS "RES"
		DEFINE CELL NAME "RES_VLCORE"	OF oSection8 ALIAS "RES"
		DEFINE CELL NAME "RES_PERITO"	OF oSection8 ALIAS "RES"
		DEFINE CELL NAME "RD0_NOME"		OF oSection8 ALIAS "RD0"
		DEFINE CELL NAME "RES_PERSGL"	OF oSection8 ALIAS "RES"
		DEFINE CELL NAME "REU_NUMREG" 	OF oSection8 ALIAS "REU"
		DEFINE CELL NAME "RES_PAGTO"	OF oSection8 ALIAS "RES"
		DEFINE CELL NAME "RES_EMBARG"	OF oSection8 ALIAS "RES"
		DEFINE CELL NAME "RES_DTEMB"	OF oSection8 ALIAS "RES"
		DEFINE CELL NAME "RES_CSENT" 	OF oSection8 ALIAS "RES"	SIZE 150 		;
				BLOCK {||MSMM(RES->RES_CSENT,,,,3,,,,,"RE6")}

		oSection8:ShowHeader()
		oSection8:SetLineStyle()                                      
		oSection8:Cell("RES_CSENT"):SetLineBreak()		//Impressao de campo Memo Observacoes
		TRPosition():New(oSection8,"REJ",1,{|| RhFilial("REJ",RES->RES_FILIAL)+RES->RES_JUIZ_C},.T.)
		TRPosition():New(oSection8,"RD0",1,{|| RhFilial("RD0",RES->RES_FILIAL)+RES->RES_PERITO},.T.)
		TRPosition():New(oSection8,"REU",1,{|| RhFilial("REU",RES->RES_FILIAL)+RES->RES_PERITO+RES->RES_PERSGL},.T.)
		IF lPropri
			TRPosition():New(oSection8,"RE5",1,{|| RhFilial("RE5",RES->RES_FILIAL)+"RES "+RES->RES_TIPO},.T.)
		Else
			TRPosition():New(oSection8,"RE5",1,{|| RhFilial("RE5",RES->RES_FILIAL)+"RES"+RES->RES_TIPO},.T.)
		EndIf


	DEFINE SECTION oSection9 OF oSection1 TITLE OemToAnsi(STR0059) TABLES "REM","RE5"
	//"                                                         R E C U R S O S                                                           "
		DEFINE BORDER OF oSection9 EDGE_ALL

		DEFINE CELL NAME "REM_PRONUM"	OF oSection9 ALIAS "REM"
		DEFINE CELL NAME "REM_DATA"		OF oSection9 ALIAS "REM"
		DEFINE CELL NAME "REM_TIPO" 	OF oSection9 ALIAS "REM"
		DEFINE CELL NAME "RE5_DESCR"	OF oSection9 ALIAS "RE5"
		DEFINE CELL NAME "REM_VALOR"	OF oSection9 ALIAS "REM"
		DEFINE CELL NAME "REM_CRCRSO" 	OF oSection9 ALIAS "REM"	SIZE 150 		;
				BLOCK {||MSMM(REM->REM_CRCRSO,,,,3,,,,,"RE6")}
		DEFINE CELL NAME "REM_CCTRAZ" 	OF oSection9 ALIAS "REM"	SIZE 150 		;
				BLOCK {||MSMM(REM->REM_CCTRAZ,,,,3,,,,,"RE6")}

		oSection9:ShowHeader()
		oSection9:SetLineStyle()                                      
		oSection9:Cell("REM_CRCRSO"):SetLineBreak()		//Impressao de campo Memo Recurso
		oSection9:Cell("REM_CCTRAZ"):SetLineBreak()		//Impressao de campo Memo Contra-Razoes
		IF lPropri
			TRPosition():New(oSection9,"RE5",1,{|| RhFilial("RE5",REM->REM_FILIAL)+"REM "+REM->REM_TIPO},.T.)
		Else
			TRPosition():New(oSection9,"RE5",1,{|| RhFilial("RE5",REM->REM_FILIAL)+"REM"+REM->REM_TIPO},.T.)
		EndIf


	DEFINE SECTION oSection10 OF oSection1 TITLE OemToAnsi(STR0064) TABLES "RC1","SE2","RE5"
	//"                                            D E S P E S A S   E   P A G A M E N T O S                                              "
		DEFINE BORDER OF oSection10 EDGE_ALL

		DEFINE CELL NAME "RC1_PRONUM"	OF oSection10 ALIAS "RC1"
		DEFINE CELL NAME "RC1_FILTIT"	OF oSection10 ALIAS "RC1"
		DEFINE CELL NAME "RC1_CC"	 	OF oSection10 ALIAS "RC1"
		DEFINE CELL NAME "RC1_PREFIX"	OF oSection10 ALIAS "RC1"
		DEFINE CELL NAME "RC1_NUMTIT"	OF oSection10 ALIAS "RC1"
		DEFINE CELL NAME "RC1_DESCRI"	OF oSection10 ALIAS "RC1"
		DEFINE CELL NAME "RC1_VALOR"	OF oSection10 ALIAS "RC1"
		DEFINE CELL NAME "RC1_TIPO"		OF oSection10 ALIAS "RC1"
		DEFINE CELL NAME "RC1_EMISSA"	OF oSection10 ALIAS "RC1"
		DEFINE CELL NAME "RC1_VENCTO"	OF oSection10 ALIAS "RC1"
		DEFINE CELL NAME "RC1_VENREA"	OF oSection10 ALIAS "RC1"
		DEFINE CELL NAME "RC1_NATURE"	OF oSection10 ALIAS "RC1"
		DEFINE CELL NAME "RC1_FORNEC"	OF oSection10 ALIAS "RC1"
		DEFINE CELL NAME "RC1_LOJA"		OF oSection10 ALIAS "RC1"
		DEFINE CELL NAME "E2_NOMFOR"	OF oSection10 ALIAS "SE2"
		DEFINE CELL NAME "RC1_PARC"		OF oSection10 ALIAS "RC1"
		DEFINE CELL NAME "RC1_TPDESP" 	OF oSection10 ALIAS "RC1"
		DEFINE CELL NAME "RE5_DESCR"	OF oSection10 ALIAS "RE5"

		oSection10:ShowHeader()
		oSection10:SetLineStyle()                                      
		TRPosition():New(oSection10,"SE2",1,{|| RhFilial("SE2",RC1->RC1_FILIAL)+RC1->RC1_FORNEC+RC1->RC1_LOJA},.T.)
		IF lPropri
			TRPosition():New(oSection10,"RE5",1,{|| RhFilial("RE5",RC1->RC1_FILIAL)+"RC1 "+RC1->RC1_TPDESP},.T.)
		Else
			TRPosition():New(oSection10,"RE5",1,{|| RhFilial("RE5",RC1->RC1_FILIAL)+"RC1"+RC1->RC1_TPDESP},.T.)
		EndIf


	DEFINE SECTION oSection11 OF oSection1 TITLE OemToAnsi(STR0080) TABLES "REG","SN1"
	//" 	                                     B E N S   E M   G A R A N T I A   /   P E N H O R A                                         "
		DEFINE BORDER OF oSection11 EDGE_ALL

		DEFINE CELL NAME "REG_PRONUM"	OF oSection11 ALIAS "REG"
		DEFINE CELL NAME "REG_CODIGO"	OF oSection11 ALIAS "REG"
		DEFINE CELL NAME "REG_ITEM"	 	OF oSection11 ALIAS "REG"
		DEFINE CELL NAME "N1_DESCRIC"	OF oSection11 ALIAS "SN1"
		DEFINE CELL NAME "N1_CHAPA"		OF oSection11 ALIAS "SN1"
		DEFINE CELL NAME "N1_PLACA"		OF oSection11 ALIAS "SN1"
		DEFINE CELL NAME "REG_PENHOR"	OF oSection11 ALIAS "REG"
		DEFINE CELL NAME "REG_DATPEN"	OF oSection11 ALIAS "REG"
		DEFINE CELL NAME "REG_VALPEN"	OF oSection11 ALIAS "REG"
		DEFINE CELL NAME "REG_MANDAD"	OF oSection11 ALIAS "REG"
		DEFINE CELL NAME "REG_COBS" 	OF oSection11 ALIAS "REG"	SIZE 150 		;
				BLOCK {||MSMM(REG->REG_COBS,,,,3,,,,,"RE6")}

		oSection11:ShowHeader()
		oSection11:SetLineStyle()                                      
		oSection11:Cell("REG_COBS"):SetLineBreak()		//Impressao de campo Memo 
		TRPosition():New(oSection11,"SN1",1,{|| RhFilial("SN1",REG->REG_FILIAL)+REG->REG_CODIGO+REG->REG_ITEM},.T.)

		oSection1:SetCols(4)
		oSection2:SetCols(4)
		oSection3:SetCols(4)
		oSection4:SetCols(4)
		oSection5:SetCols(4)
		oSection6:SetCols(4)
		oSection7:SetCols(4)
		oSection8:SetCols(4)
		oSection9:SetCols(4)
		oSection10:SetCols(4)
		oSection11:SetCols(4)

Return(oReport)

Static Function APT20Imp(oReport)

Local oSection1 	:= oReport:Section(1)	//Processo
Local oSection2 	:= oSection1:Section(1)	//Pleito
Local oSection3		:= oSection2:Section(1)	//Pericias
Local oSection4		:= oSection1:Section(2)	//Advogados
Local oSection5		:= oSection1:Section(3)	//Audiencias
Local oSection6		:= oSection5:Section(1)	//Testemunhas
Local oSection7		:= oSection1:Section(4)	//Ocorrencias
Local oSection8		:= oSection1:Section(5)	//Sentencas
Local oSection9		:= oSection1:Section(6)	//Recursos
Local oSection10	:= oSection1:Section(7)	//Despesas e Pagamentos
Local oSection11	:= oSection1:Section(8)	//Bens em Garantia / Penhora	
Local cFiltro 		:= "" 
Local cIndCond		:= ""
Local cString		:= "RE0"
Private cPastas		:= 	mv_par05					//  Pastas a Imprimir

//Transforma parametros do tipo Range em expressao ADVPL para ser utilizada no filtro
MakeAdvplExpr("APT20R")
	
dbSelectArea( "RE0")
cIndCond:= "RE0->RE0_FILIAL + RE0->RE0_NUM"
dbSetOrder(1)

//-- Adiciona no filtro o parametro tipo Range
//-- Filial
If !Empty(mv_par01)
	cFiltro += mv_par01
EndIf

//-- Processo
If !Empty(mv_par02)
	cFiltro += Iif(!Empty(cFiltro)," .AND. ","")
	cFiltro += mv_par02
EndIf

//-- Data do Processo
If !Empty(mv_par03)
	cFiltro += Iif(!Empty(cFiltro)," .AND. ","")
	cFiltro += mv_par03
EndIf

//-- Comarca
If !Empty(mv_par04)
	cFiltro += Iif(!Empty(cFiltro)," .AND. ","")
	cFiltro += mv_par04
EndIf

oSection1:SetFilter(cFiltro) 
RE0->( DbGoTop() )

oSection2:SetRelation({||RhFilial("REL",RE0->RE0_FILIAL)+RE0->RE0_NUM},"REL",1,.T.)
oSection2:SetParentFilter({|cParam|REL->REL_FILIAL+REL->REL_PRONUM == cParam},{||RE0->RE0_FILIAL+RE0->RE0_NUM})

oSection3:SetRelation({||RhFilial("REH",REL->REL_FILIAL)+REL->REL_PRONUM+REL->REL_CODPLT},"REH",1,.T.)
oSection3:SetParentFilter({|cParam|REH->REH_FILIAL+REH->REH_PRONUM+REH->REH_CODPLT == cParam},{||REL->REL_FILIAL+REL->REL_PRONUM+REL->REL_CODPLT})

oSection4:SetRelation({||RhFilial("RE4",RE0->RE0_FILIAL)+RE0->RE0_NUM},"RE4",1,.T.)
oSection4:SetParentFilter({|cParam|RE4->RE4_FILIAL+RE4->RE4_PRONUM == cParam},{||RE0->RE0_FILIAL+RE0->RE0_NUM})

oSection5:SetRelation({||RhFilial("REA",RE0->RE0_FILIAL)+RE0->RE0_NUM},"REA",1,.T.)
oSection5:SetParentFilter({|cParam|REA->REA_FILIAL+REA->REA_PRONUM == cParam},{||RE0->RE0_FILIAL+RE0->RE0_NUM})

oSection6:SetRelation({||RhFilial("RE9",REA->REA_FILIAL)+REA->REA_PRONUM+DtoS(REA->REA_DATA)},"RE9",1,.T.)
oSection6:SetParentFilter({|cParam|RE9->RE9_FILIAL+RE9->RE9_PRONUM+DtoS(RE9->RE9_DATA) == cParam},{||REA->REA_FILIAL+REA->REA_PRONUM+DtoS(REA->REA_DATA)})

oSection7:SetRelation({||RhFilial("REO",RE0->RE0_FILIAL)+RE0->RE0_NUM},"REO",1,.T.)
oSection7:SetParentFilter({|cParam|REO->REO_FILIAL+REO->REO_PRONUM == cParam},{||RE0->RE0_FILIAL+RE0->RE0_NUM})

oSection8:SetRelation({||RhFilial("RES",RE0->RE0_FILIAL)+RE0->RE0_NUM},"RES",1,.T.)
oSection8:SetParentFilter({|cParam|RES->RES_FILIAL+RES->RES_PRONUM == cParam},{||RE0->RE0_FILIAL+RE0->RE0_NUM})

oSection9:SetRelation({||RhFilial("REM",RE0->RE0_FILIAL)+RE0->RE0_NUM},"REM",1,.T.)
oSection9:SetParentFilter({|cParam|REM->REM_FILIAL+REM->REM_PRONUM == cParam},{||RE0->RE0_FILIAL+RE0->RE0_NUM})

oSection10:SetIdxOrder(3)
oSection10:SetRelation({||RhFilial("RC1",RE0->RE0_FILIAL)+RE0->RE0_NUM},"RC1",1,.T.)
oSection10:SetParentFilter({|cParam|RC1->RC1_FILIAL+RC1->RC1_PRONUM == cParam},{||RE0->RE0_FILIAL+RE0->RE0_NUM})

oSection11:SetRelation({||RhFilial("REG",RE0->RE0_FILIAL)+RE0->RE0_NUM},"REG",1,.T.)
oSection11:SetParentFilter({|cParam|REG->REG_FILIAL+REG->REG_PRONUM == cParam},{||RE0->RE0_FILIAL+RE0->RE0_NUM})

//-- Condicao de impressao do Processo
oSection1:SetLineCondition({|| Alltrim(RE0->RE0_FILIAL) $ fValidFil()}) 

//-- Define o total da regua da tela de processamento do relatorio
oReport:SetMeter( 100 )  

If !("1"$cPastas)		//Processos
	oSection1:Hide()
EndIf

If !("2"$cPastas)		//Pleitos  
	oSection2:Disable()
	oSection3:Disable()
Else
	If !("3"$cPastas)	//Pericias   
		oSection3:Disable()
	EndIf
EndIf		

If !("4"$cPastas)		//Advogados
	oSection4:Disable()
EndIf

If !("5"$cPastas)		//Audiencias
	oSection5:Disable()
	oSection6:Disable()
Else
	If !("6"$cPastas)	//Testemunhas
		oSection6:Disable()
	EndIf
EndIf

If !("7"$cPastas)		//Ocorrencias
	oSection7:Disable()
EndIf

If !("8"$cPastas)		//Sentencas  
	oSection8:Disable()
EndIf

If !("9"$cPastas)		//Recursos   
	oSection9:Disable()
EndIf

If !("A"$cPastas)		//Despesas   
	oSection10:Disable()
EndIf

If !("B"$cPastas)		//Bem Garantia/Penhora
	oSection11:Disable()
EndIf           

oSection3:SetTitle(OemToAnsi(STR0088))
oSection6:SetTitle(OemToAnsi(STR0089))
oSection1:Print()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Termino do relatorio                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Set Device To Screen
dbSelectArea("RE0")
dbSetOrder(1)
dbgotop()

Return




















//=============>>>>>>>>>>>> Daqui para baixo, trata-se do release 3 e anterior.


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³APTR020   º Autor ³ Andreia Santos                  º Data ³  10/08/2004 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Historico dos Processos.                                                º±±
±±º          ³                                                                         º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Processos Trabalhistas                                                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºTania	 ³ 07/07/2005 ³ Ficha          ³ Foi acertada a consistencia das perguntas º±±
±±º      	 ³            ³ 002190/2005-00 ³ SX1. Incluida impressao das Pericias, Des-º±±
±±º      	 ³            ³                ³ pesas, Bens Garantia/Penhora e Sentencas. º±±
±±ºTania	 ³ 28/10/2005 ³ BOPS 0087402   ³ Foi incluida a impressao da pasta Despe-  º±±
±±º      	 ³            ³                ³ sas / Pagamentos.                         º±±
±±ºTania	 ³ 17/08/2006 ³ BOPS 0103900   ³ Substituidos textos por strings do CH.    º±±
±±º      	 ³            ³                ³ Incluidas as Testemunhas da Audiencia.    º±±
±±º      	 ³            ³                ³ Excluida opcao de impressao dos Depositos º±±
±±º      	 ³            ³                ³ Recursivos.                               º±±
±±ºMarcelo	 ³ 15/04/2008 ³ BOPS 0142716   ³ Ajuste na funcao r020ImpOco p/ imprimir   º±±
±±º      	 ³            ³                ³ as Ocorrencias dos Processos no padrao R3.º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function APTR020R3()

Local aArea 	:= GetArea()

/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
  ³ Define Variaveis Locais (Basicas)                            ³
  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
LOCAL cDesc1	:=	OemToAnsi (STR0001) 	//"Historico dos Processos"
LOCAL cDesc2 	:=	OemToAnsi (STR0002)		//"Ser  impresso de acordo com os parametros solicitados pelo"
LOCAL cDesc3 	:=	OemToAnsi (STR0003)		//"usuario."
LOCAL cString	:=	"RE0"					// alias do arquivo principal (Base)
Local aDriver   := ReadDriver()

/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
  ³ Define Variaveis PRIVATE(Programa)                           ³
  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
                                                	
Private aReturn		:= {STR0004, 1,STR0005, 1, 2, 1, "",1 }	 //"Zebrado"###"Administra‡„o"
Private nLin		:= 1
Private Li			:= 0

/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
  ³ Variaveis UtinLizadas na funcao IMPR                         ³
  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Private Titulo  := OemToAnsi (STR0001) //"Historico dos Processos"
Private wCabec0 := 3
Private wCabec1 := ""
Private wCabec2 := ""
Private wcabec3 := ""
Private Contfl  := 1
Private nTamanho:= "M"
Private lPerg	:= .F.
Private	M_PAG	:= 1
Private cPerg   := "APTR20"
PRIVATE	aL		:=	{}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica as perguntas selecionadas                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
pergunte(cPerg,.F.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Envia controle para a funcao SETPRINT                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
wnrel:="APTR020"            //Nome Default do relatorio em Disco
wnrel:=SetPrint(cString,wnrel,cPerg,@Titulo,cDesc1,cDesc2,cDesc3,.F.,,.F.,nTamanho,,.F.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Carregando variaveis mv_par?? para Variaveis do Sistema.     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private nOrdem  	:= aReturn[8]						//  Ordem do Relatorio
Private cFilDe		:=	mv_par01   						//  Filial De
Private cFilAte		:=	mv_par02						//  FiLial Ate
Private cProcDe		:=	mv_par03						//  Processo De    
Private cProcAte	:=	mv_par04						//  Processo Ate                      
Private dDataDe		:=	mv_par05						//  Data De                             
Private dDataAte	:=	mv_par06   						//  Data Ate  
Private ComarcaDe	:=	mv_par07 						//  Comarca De     				
Private ComarcaAte	:=	mv_par08						//  Comarca Ate  
Private cPastas		:= 	mv_par09						//  Pastas a Imprimir

If nLastKey = 27
	Return
Endif

SetDefault(aReturn,cString)

RptStatus({|lEnd| a20Imprime(@lEnd,wnRel,cString)},Titulo)

RestArea( aArea )
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³A20ImprimeºAutor  ³Microsiga           º Data ³  08/16/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Imprime os dados do Processo                                º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function a20Imprime(lEnd,wnRel,cString)

Local cInicio 	:= ""
Local cFim  	:= ""

dbSelectArea( "RE0" )
cFilDe	:= xFilial("RE0", cFilDe)
cFilAte	:= xFilial("RE0", cFilAte)

dbSeek( cFilDe + cProcDe, .T. )

cInicio  := "RE0->RE0_FILIAL + RE0->RE0_NUM"
cFim     := cFilAte + cProcAte

SetRegua(RecCount())
                           
While RE0->( !EOF() ) .and. &cInicio <= cFim
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Movimenta Regua de Processamento                             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	IncRegua()

	If lEnd
		@Prow()+1,0 PSAY cCancel
		Exit
    Endif
    
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Consiste Parametrizacao do Intervalo de Impressao            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If 	(RE0->RE0_NUM < cProcDe) .Or. (RE0->RE0_NUM > cProcAte) .Or. ;
		(RE0->RE0_DTPROC  < dDataDe ) .Or. (RE0->RE0_DTPROC  > dDataAte) .OR. ;
		(RE0->RE0_COMAR < ComarcaDe) .Or. (RE0->RE0_COMAR > ComarcaAte)		
		RE0->( dbSkip()	)
		Loop
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Consiste controle de acessos e filiais validas               ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !(RE0->RE0_FILIAL $ fValidFil()) 
		RE0->( dbSkip() )
		Loop
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄ¿
	//³Processos³
	//ÀÄÄÄÄÄÄÄÄÄÙ
    wcabec1	:= OemToAnsi(STR0077)	//"                                                       P R O C E S S O S                                                           "
	If "1"$cPastas
		r020LayProc()
		r020Cabec()
		r020ImpProc()                  
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄ¿
	//³Pleitos  ³
	//ÀÄÄÄÄÄÄÄÄÄÙ
	If "2"$cPastas
		If REL->(dbSeek(xFilial("REL")+RE0->RE0_NUM))
			While REL->( !EOF() ) .and. xFilial("REL")==xFilial("RE0") .and. ;
					REL->REL_PRONUM == RE0->RE0_NUM
				r020LayPlei()
			    wcabec1	:= OemToAnsi(STR0048)	//"                                                             P L E I T O S                                                        "
				r020Cabec()
				r020ImpPlei()                  
				//ÚÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Pericias   ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÙ
				If "3"$cPastas
					If REH->(dbSeek(xFilial("REH")+RE0->RE0_NUM+REL->REL_CODPLT))
						nLin := 1
						r020LayPer()
					    wcabec1	:= OemToAnsi(STR0078)	//"                                                        P E R I C I A S                                                            "
						r020Cabec()
						While REH->( !EOF() ) .and. xFilial("REH")==xFilial("RE0") .and. ; 
								REH->REH_CODPLT == REL->REL_CODPLT .and. ;
								REH->REH_PRONUM == RE0->RE0_NUM
							r020ImpPer()
							REH->(dbSkip())
						EndDo
					EndIf		
				EndIf           
				REL->(dbSkip())
			EndDo
		EndIf		
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄ¿
	//³Advogados³
	//ÀÄÄÄÄÄÄÄÄÄÙ
	If "4"$cPastas
		If RE4->(dbSeek(xFilial("RE4")+RE0->RE0_NUM))
			nLin := 1
			r020LayAdv()
		    wcabec1	:= OemToAnsi(STR0067)	//"                                                       A D V O G A D O S                                                           "
			r020Cabec()
			While RE4->( !EOF() ) .and. xFilial("RE4")==xFilial("RE0") .and. ;
					RE4->RE4_PRONUM == RE0->RE0_NUM
				r020ImpAdv()                  
				RE4->(dbSkip())
			EndDo
		EndIf		
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄ¿
	//³Audiencias³
	//ÀÄÄÄÄÄÄÄÄÄÄÙ
	If "5"$cPastas
		If REA->(dbSeek(xFilial("REA")+RE0->RE0_NUM))
			nLin := 1
			While REA->( !EOF() ) .and. xFilial("REA")==xFilial("RE0") .and. ;
					REA->REA_PRONUM == RE0->RE0_NUM
				r020LayAudi()
			    wcabec1	:= OemToAnsi(STR0068)	//"                                                      A U D I E N C I A S                                                          "
				r020Cabec()
				r020ImpAud()                  
				//ÚÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Testemunhas³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÙ
				If "6"$cPastas
					If RE9->(dbSeek(xFilial("RE9")+RE0->RE0_NUM+DtoS(REA->REA_DATA)))
						nLin := 1
						r020LayTes()
					    wcabec1	:= OemToAnsi(STR0066)	//"                                                     T E S T E M U N H A S                                                         "
						r020Cabec()
						While RE9->( !EOF() ) .and. xFilial("RE9")==xFilial("RE0") .and. ; 
								RE9->RE9_DATA == REA->REA_DATA .and. ;
								RE9->RE9_PRONUM == RE0->RE0_NUM
							r020ImpTes()
							RE9->(dbSkip())
						EndDo
					EndIf		
				EndIf           
				REA->(dbSkip())
			EndDo
		EndIf		
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Ocorrencias³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÙ
	If "7"$cPastas
		If REO->(dbSeek(xFilial("REO")+RE0->RE0_NUM))
			nLin := 1
			r020LayOcor()
		    wcabec1	:= OemToAnsi(STR0079)	//"                                                     O C O R R E N C I A S                                                          "
			r020Cabec()
			While REO->( !EOF() ) .and. xFilial("REO")==xFilial("RE0") .and. ;
					REO->REO_PRONUM == RE0->RE0_NUM
				r020ImpOco()                  
				REO->(dbSkip())
			EndDo
		EndIf		
	EndIf           

	//ÚÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Sentencas  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÙ
	If "8"$cPastas
		If RES->(dbSeek(xFilial("RES")+RE0->RE0_NUM))
			nLin := 1
			r020LaySent()
		    wcabec1	:= OemToAnsi(STR0055)	//"                                                       S E N T E N C A S                                                           "
			r020Cabec()
			While RES->( !EOF() ) .and. xFilial("RES")==xFilial("RE0") .and. ;
					RES->RES_PRONUM == RE0->RE0_NUM
				r020ImpSent()
				RES->(dbSkip())
			EndDo
		EndIf		
	EndIf           

	//ÚÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Recursos   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÙ
	If "9"$cPastas
		If REM->(dbSeek(xFilial("REM")+RE0->RE0_NUM))
			nLin := 1
			r020LayRecu()
		    wcabec1	:= OemToAnsi(STR0059)	//"                                                        R E C U R S O S                                                            "
			r020Cabec()
			While REM->( !EOF() ) .and. xFilial("REM")==xFilial("RE0") .and. ;
					REM->REM_PRONUM == RE0->RE0_NUM
				r020ImpRecu()
				REM->(dbSkip())
			EndDo
		EndIf		
	EndIf           

	//ÚÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Despesas   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÙ
	If "A"$cPastas
		RC1->(dbSetOrder(3))
		If RC1->(dbSeek(xFilial("RC1")+RE0->RE0_NUM))
			nLin := 1
			r020LayDesp()
		    wcabec1	:= OemToAnsi(STR0064)	//"                                           D E S P E S A S   E   P A G A M E N T O S                                               "
			r020Cabec()
			While RC1->( !EOF() ) .and. xFilial("RC1")==xFilial("RC1") .and. ;
					RC1->RC1_PRONUM == RE0->RE0_NUM
				r020ImpDesp()
				RC1->(dbSkip())
			EndDo
		EndIf		
	EndIf           

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Bem Garantia/Penhora³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If "B"$cPastas
		If REG->(dbSeek(xFilial("REG")+RE0->RE0_NUM))
			nLin := 1
			r020LayBemG()
		    wcabec1	:= OemToAnsi(STR0080)	//" 	                                    B E N S   E M   G A R A N T I A   /   P E N H O R A                                          "
			r020Cabec()
			While REG->( !EOF() ) .and. xFilial("REO")==xFilial("RE0") .and. ;
					REG->REG_PRONUM == RE0->RE0_NUM
				r020ImpBemG() 
				REG->(dbSkip())
			EndDo
		EndIf		
	EndIf           
/*
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Pag/Dep.Recursivo³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If "C"$cPastas
		If REN->(dbSeek(xFilial("REN")+RE0->RE0_NUM))
			nLin := 1
			r020LayDpRe()
		    wcabec1	:= ""
			r020Cabec()
			While REN->( !EOF() ) .and. xFilial("REO")==xFilial("RE0") .and. ;
					REN->REN_PRONUM == RE0->RE0_NUM
				r020ImpDpRe()
				REN->(dbSkip())
			EndDo
		EndIf		
	EndIf           
*/
	RE0->( dbSkip() )
EndDo
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Termino do relatorio                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Set Device To Screen
dbSelectArea("RE0")
dbSetOrder(1)
dbgotop()

If aReturn[5] == 1
	Set Printer To
	dbCommit()
	OurSpool(WnRel)
Endif
MS_FLUSH()

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao   ³r020ImpProcºAutor  ³Microsiga           º Data ³  08/16/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.    ³ Imprime as informacoes da Pasta Processo                    º±±
±±º         ³                                                             º±±
±±ÌÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso      ³ AP                                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function r020ImpProc()
Local cTpAcao  	:= ""
Local cFase		:= ""
Local cRecNom	:= ""   
Local cMatric	:= ""  
Local cDeslig	:= "" 
Local cLimite	:= "" 
Local cCCusto	:= ""
Local cComar	:= ""
Local cRegiao 	:= ""	
Local cVara		:= ""
Local cVlrCausa := ""
Local cIDT      := ""
Local cVlrCor   := ""
Local cVlrPag   := ""
Local cVlrPgcor := ""
Local cDescDet	:= ""
Local nLinha	:= 0
Local nBegin	:= 1

FmtLin(,{aL[1],aL[2],aL[3]},,,@nLin)
cTpAcao := If(RE0->RE0_TPACAO=="1",STR0006,If(RE0->RE0_TPACAO=="2",STR0007,STR0008)) //"Individual Singular"###"Individual Plurima"###"Coletiva"
cFase	:= fDesc("RE5",If(lPropri,"REF ","REF")+RE0->RE0_FASECD,"RE5_DESCR")
//Nro Processo/Descricao/Dt.Processo/Tipo da Acao/Fase Processo/
FmtLin({RE0->RE0_NUM,RE0->RE0_DESCR,RE0->RE0_DTPROC,cTpAcao,cFase},aL[04],,,@nLin) 

FmtLin(,{aL[5],aL[40],aL[41]},,,@nLin)
cRecNom := IIF(!EMPTY(RE0->RE0_RECLAM),IIF(RE0->RE0_RECLAM==OemToAnsi(STR0050),OemToAnsi(STR0050),fDesc("RD0",RE0->RE0_RECLAM, "RD0_NOME")),"")	//"VARIOS"
cMatric	:= IIF(!EMPTY(RE0->RE0_RECLAM),EntGetInfo("SRA","RA_MAT",RE0->RE0_RECLAM),"")
cDeslig	:= IIF(!EMPTY(RE0->RE0_RECLAM),DtoC(EntGetInfo("SRA","RA_DEMISSA",RE0->RE0_RECLAM)),"  /  /  ")
cLimite	:= IIF(!EMPTY(RE0->RE0_RECLAM),RE0->RE0_LIMITE,"  /  /  ")
cCCusto	:= IIF(!EMPTY(RE0->RE0_RECLAM),EntGetInfo("SRA","RA_CC",RE0->RE0_RECLAM),"")
//Cod.Reclamante/Nome do Reclamante/Matricula se Funcionario/Desligamento/Limite para Reclamacao/Centro de Custo/
FmtLin({RE0->RE0_RECLAM,cRecNom,cMatric,cDeslig,cLimite,cCCusto},aL[42],,,@nLin) 

FmtLin(,{aL[43],aL[6],aL[7]},,,@nLin)
//Ano/Num 1a Inst./Num 2a Inst./Num Sup Trib/Num Conselho/ 
FmtLin({Transform( Year(RE0->RE0_DTPROC),"9999"),RE0->RE0_N1INST,RE0->RE0_N2INST,RE0->RE0_NSUPTR,RE0->RE0_NCONS},aL[08],,,@nLin) 

FmtLin(,{aL[9],aL[10],aL[11]},,,@nLin)
cComar 	:= fDesc("REC",RE0->RE0_COMAR,"REC_NOME")
cRegiao	:= fDesc("RER",fDesc("REC",RE0->RE0_COMAR,"REC_REGIAO"),"RER_DESCR")
cVara	:= fDesc("RE1",RE0->RE0_COMAR+RE0->RE0_VARA,"RE1_DESCR")
//Comarca/Descr.Regiao/Vara                               
FmtLin({RE0->RE0_COMAR,cComar,cRegiao,RE0->RE0_VARA,cVara},aL[12],,,@nLin) 

FmtLin(,{aL[13],aL[14],aL[15]},,,@nLin)
//Cliente
FmtLin({RE0->RE0_CODCLI,RE0->RE0_LOJA,fDesc("SA1",RE0->RE0_CODCLI+RE0->RE0_LOJA,"A1_NOME")},aL[16],,,@nLin) 

FmtLin(,{aL[17]},,,@nLin)
//Cod.Sindicato:
FmtLin({RE0->RE0_CODSIN,fDesc("RCE",RE0->RE0_CODSIN,"RCE_DESCRI")},aL[18],,,@nLin) 

FmtLin(,{aL[19],aL[20],aL[21]},,,@nLin)
//Data Protocolo/Data Distribuicao/Data Citacao/Data Prescricao/Data Arquivamento/
FmtLin({dToc(RE0->RE0_DTPROT),dToc(RE0->RE0_DTDIST),dToc(RE0->RE0_DTCITA),dToc(RE0->RE0_DTPRES),dToc(RE0->RE0_DTARQU)},aL[22],,,@nLin) 

FmtLin(,{aL[23],aL[24],aL[25]},,,@nLin)
//Valor Causa/IDT/Valor Corrigido/Vlr. Pgto./ Vlr. Pgto. Corr.
cVlrCausa := Transform(RE0->RE0_VLRCSA,"@E 99,999,999,999.99")
cIDT	  := Transform(RE0->RE0_IDT,"@E 999.99999999")	
cVlrCor	  := Transform(RE0->RE0_VLRCOR,"@E 99,999,999,999.99")	
cVlrPag	  := Transform(RE0->RE0_VLRPGT,"@E 99,999,999,999.99")	 	  
cVlrPgcor := Transform(IIF(RE0->(FieldPos("RE0_VLPGCO"))<>0,IIF(ValType(RE0->RE0_VLPGCO)=="N",RE0->RE0_VLPGCO,0),0),"@E 99,999,999,999.99")
	 	  
FmtLin({cVlrCausa,cIDT,cVlrCor,cVlrPag,cVlrPgcor},aL[26],,,@nLin) 

FmtLin(,{aL[27],aL[28],aL[29]},,,@nLin)
//Prognostico/Risco
FmtLin({RE0->RE0_PROGN,fDesc("RE5",If(lPropri,"RE0 ","RE0")+RE0->RE0_PROGN,"RE5_DESCR")},aL[30],,,@nLin) 

FmtLin(,{aL[31],aL[32],aL[33]},,,@nLin)
//Site Andamento/ Local Arq.
FmtLin({RE0->RE0_SITE,RE0->RE0_LOCARQ },aL[34],,,@nLin) 

FmtLin(,{aL[35],aL[36],aL[37]},,,@nLin)
//Observacoes

cDescDet := MSMM(RE0->RE0_COBS,,,,3,,,,,"RE6")

nLinha	:= MLCount(cDescDet,112)
If nLinha > 0
	For nBegin := 1 To nLinha
		cDet := Memoline(cDescDet,112,nBegin,,.T.)
		a20PulaPag()
		FmtLin({cDet},aL[38],,,@nLin) 
	Next nBegin
	FmtLin(,{aL[37]},,,@nLin)
EndIf


Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³r020LayProcºAutor  ³Microsiga          º Data ³  09/08/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Layout do cadastro de Processos                             º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function r020LayProc()
//Processo
aL		:=	Array(43)
aL[001]	:= "|---------------------------------------------------------------------------------------------------------------------------------|"
aL[002]	:= STR0009 //"|Nro Processo|Descricao                                         |Dt.Processo|Tipo da Acao         |Fase Processo                  |"
aL[003]	:= "|------------|--------------------------------------------------|-----------|---------------------|-------------------------------|"
aL[004]	:= "|######      |##################################################|########   | ####################|############################## |
aL[005]	:= "|---------------------------------------------------------------------------------------------------------------------------------|"
aL[040] := STR0049	//"|Cod.Reclamante|Nome do Reclamante            |Matricula se Funcionario|Desligamento|Limite para Reclamacao|Centro de Custo       |"		//Literais
aL[041] := "|--------------|------------------------------|------------------------|------------|----------------------|----------------------|"
aL[042] := "|######        |##############################|######                  |########    |########              |#########             |"		//Campos
aL[043] := "|---------------------------------------------------------------------------------------------------------------------------------|" 		//Separador
aL[006]	:= STR0010 //"|Ano | Numero 1a Instancia | Numero 2a Instancia | Nro. Sup. Tribunal  | Numero Conselho                                          |"
aL[007]	:= "|----|---------------------|---------------------|---------------------|----------------------------------------------------------|"
aL[008]	:= "|####| ####################| ####################| ####################| ####################                                     |"
aL[009]	:= "|----------------------------------------------------------------------|----------------------------------------------------------|"
aL[010]	:= STR0011 //"| Comarca                              | Regiao                        | Vara                                                     |"
aL[011]	:= "|----------------------------------------------------------------------|----------------------------------------------------------|"
aL[012]	:= "| ######-##############################| ##############################| ######-##############################                    |"
aL[013]	:= "|---------------------------------------------------------------------------------------------------------------------------------|"
aL[014]	:= STR0012 //"|Cliente                                                                                                                          |"
aL[015]	:= "|---------------------------------------------------------------------------------------------------------------------------------|"
aL[016]	:= "|######/##-########################################                                                                               |" 
aL[017]	:= "|---------------------------------------------------------------------------------------------------------------------------------|"
aL[018]	:= STR0013 +"##-########################################                                                                          |"      //"| Sindicato: 
aL[019]	:= "|---------------------------------------------------------------------------------------------------------------------------------|"
aL[020]	:= STR0014 //"|Data Protocolo| Data Distribuicao| Data Citacao |Data Prescricao |Data Arquivamento                                              |"
aL[021]	:= "|--------------|------------------|--------------|----------------|---------------------------------------------------------------|"
aL[022]	:= "|########      | ########         | ########     |########        |########                                                       |"
aL[023]	:= "|---------------------------------------------------------------------------------------------------------------------------------|"
aL[024]	:= STR0015 //"|Valor Causa       | IDT           | Valor Corrigido   | Valor Risco Pgto. | Valor Risco Pagamento Corrigido                          |"
aL[025]	:= "|------------------|--------------|-------------------|-------------------|-------------------------------------------------------|"
aL[026]	:= "|################# | ############ | ################# | ################# | #################                                     |"
aL[027]	:= "|---------------------------------------------------------------------------------------------------------------------------------|"
aL[028]	:= STR0016 //"|Prognostico | Risco                                                                                                              |"
aL[029]	:= "|------------|--------------------------------------------------------------------------------------------------------------------|"
aL[030]	:= "|######      | ##############################                                                                                     |"
aL[031]	:= "|---------------------------------------------------------------------------------------------------------------------------------|"
aL[032]	:= STR0017  //"|Site Andamento                 | Local Arquivamento                                                                              |"
aL[033]	:= "|-------------------------------|-------------------------------------------------------------------------------------------------|"
aL[034]	:= "|############################## | ##################################################                                              |"  
aL[035]	:= "|---------------------------------------------------------------------------------------------------------------------------------|"
aL[036]	:= STR0018 //"|Observacoes:                                                                                                                     |"
aL[037]	:= "|---------------------------------------------------------------------------------------------------------------------------------|"
aL[038]	:= "|#################################################################################################################################|"
aL[039]	:= "|                                             P R O C E S S O S                                                                   |"
          
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³r020ImpPleiºAutor  ³Microsiga          º Data ³  08/17/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Impressao do Cadastro de Pleitos do Processo               º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function r020ImpPlei()
Local cReclam	:= ""
Local cFunAss	:= ""
Local cDtDesl	:= ""        
Local cVerba	:= ""
Local cParad1	:= ""
Local cParad2	:= ""
Local cParad3	:= ""
Local cDescDet	:= ""
Local nLinha	:= 0
Local nBegin	:= 1
Local cDet		:= ""
Local cPleito 	:= ""

a20PulaPag()
/*If nLin == 1
	FmtLin(,{aL[21]},,,@nLin)
EndIf*/	
FmtLin(,{aL[01],aL[02],aL[03]},,,@nLin)
//Nro Processo/Pleito/Reclamante/Tp. Pleito
cReclam := fDesc("RD0",REL->REL_RECLAM,"RD0_NOME")
cPleito	:= fDesc("RE5",If(lPropri,"REL ","REL")+REL->REL_TPPLT,"RE5_DESCR")
FmtLin({REL->REL_PRONUM,REL->REL_CODPLT,REL->REL_DESCR,REL->REL_RECLAM,cReclam,REL->REL_TPPLT,cPleito},aL[04],,,@nLin) 

a20PulaPag()
FmtLin(,{aL[05],aL[06],aL[07]},,,@nLin)
cFunAss := IIF(!EMPTY(REL->REL_RECLAM),EntGetInfo("SRA","RA_NOME",REL->REL_RECLAM),"")                   
cDtDesl := dToC(fDesc("SRA",REL->REL_FUNASS,"RA_DEMISSA"))
cVerba	:= fDesc("SRV",REL->REL_VERBA,"RV_DESC")
//Func.Assoc./Deslig.Func./Data Limite /Verba Associada/Per.Inicial/ Per. Final
FmtLin({REL->REL_FUNASS,cFunAss,cDtDesl,REL->REL_LIMITE,REL->REL_VERBA,cVerba,dToc(REL->REL_PERINI),dToc(REL->REL_PERFIM) },aL[08],,,@nLin) 

a20PulaPag()
FmtLin(,{aL[09],aL[10],aL[11]},,,@nLin)
//Paradigma 1/ Paradigma 2/ Paradigma 3
cParad1 := fDesc("RD0",REL->REL_PARAD1,"RD0_NOME")
cParad2 := fDesc("RD0",REL->REL_PARAD2,"RD0_NOME")
cParad3 := fDesc("RD0",REL->REL_PARAD3,"RD0_NOME")
FmtLin({REL->REL_PARAD1,cParad1,REL->REL_PARAD2,cParad2,REL->REL_PARAD3,cParad3},aL[12],,,@nLin) 

a20PulaPag()
FmtLin(,{aL[13],aL[14],aL[15]},,,@nLin)
// Valor Pleito/ IDT / Vlr. Corrigido /
FmtLin({Transform(REL->REL_VALPLT,"@E 99,999,999,999.99"),Transform(REL->REL_IDT,"@E 99,999.99"),Transform(REL->REL_VLRCOR,"@E 99,999,999,999.99")},aL[16],,,@nLin) 

a20PulaPag()
FmtLin(,{aL[17],aL[18],aL[19]},,,@nLin)
//Observacao
cDescDet := MSMM(REL->REL_COBS,,,,3,,,,,"RE6")

nLinha	:= MLCount(cDescDet,112)
If nLinha > 0
	For nBegin := 1 To nLinha
		cDet := Memoline(cDescDet,112,nBegin,,.T.)
		FmtLin({cDet},aL[20],,,@nLin) 
		a20PulaPag()
	Next nBegin
	FmtLin(,{aL[19]},,,@nLin)
EndIf
nLin++
Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³r020LayPleiºAutor  ³Microsiga          º Data ³  09/08/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Layout do cadastro de Pleitos                              º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function r020LayPlei()

//Pleitos  
aL     	:= Array(21)
aL[001]	:= "|---------------------------------------------------------------------------------------------------------------------------------|"
aL[002]	:= STR0019 //"| Nro Processo|Pleito                                 |Reclamante                           |Tipo de Pleito                       |"
aL[003]	:= "|-------------|---------------------------------------|-------------------------------------|-------------------------------------|"
aL[004]	:= "| ######      |###### - ##############################|######-##############################|######-##############################|"
aL[005]	:= "|---------------------------------------------------------------------------------------------------------------------------------|"
aL[006]	:= STR0020 //"|Func.Assoc.                           |Deslig.Func.|Data Limite | Verba Associada          |Per.Inicial| Per. Final|             |"
aL[007]	:= "|--------------------------------------|------------|------------|--------------------------|-----------|-----------|-------------|"
aL[008]	:= "| ######-##############################| ########   | ########   |  ###-####################|########   | ########  |             |"
aL[009]	:= "|---------------------------------------------------------------------------------------------------------------------------------|"
aL[010]	:= STR0021 //"| Paradigma 1                          | Paradigma 2                         | Paradigma 3                                        |"
aL[011]	:= "|--------------------------------------|-------------------------------------|----------------------------------------------------|"
aL[012]	:= "| ######-##############################|######-##############################|######-##############################               |"
aL[013]	:= "|---------------------------------------------------------------------------------------------------------------------------------|"
aL[014]	:= STR0022//"| Valor Pleito      | IDT      | Vlr. Corrigido     |                                                                             |"
aL[015]	:= "|-------------------|----------|--------------------|-----------------------------------------------------------------------------|"
aL[016]	:= "| ################# | #########| #################  |                                                                             | "  
aL[017]	:= "|---------------------------------------------------------------------------------------------------------------------------------|"
aL[018]	:= STR0018 //"|Observacoes:                                                                                                                      |"
aL[019]	:= "|---------------------------------------------------------------------------------------------------------------------------------|"
aL[020]	:= "|################################################################################################################################ |"
aL[021]	:= STR0048	//"|                                                            P L E I T O S                                                        |"

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFunction  ³r020ImpAdvºAutor  ³Microsiga           º Data ³  08/17/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Impressao do cadastro de Advogados do Processo              º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ APT                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function r020ImpAdv()           
Local cAdv		:= ""
Local cParte	:= ""
Local cDescDet 	:= ""
Local nLinha	:= 0
Local nBegin	:= 1
Local cDet		:= ""
Local cSigla	:= ""
Local cReg		:= ""
	
a20PulaPag()
/*If nLin == 1
	FmtLin(,{aL[13]},,,@nLin)
EndIf
*/
FmtLin(,{aL[01],aL[02],aL[03]},,,@nLin)
//Nro Processo/Cod. Advogado/Sigla/Nro. Reg.Classe/Parte/Escritorio  
cAdv 	:= fDesc("RD0",RE4->RE4_CODADV,"RD0_NOME")
cParte	:= If( RE4->RE4_PARTE=="1","Reclamante","Reclamada")                                  
cEscrit := fDesc("RE3",RE4->RE4_ESCRIT,"RE3_NOME")          
cSigla	:= fDesc("RE8","ADV","RE8_SIGLA")
cReg	:= fDesc("REU",(RE4->RE4_CODADV+cSigla ),"REU_NUMREG")

FmtLin({RE4->RE4_PRONUM,RE4->RE4_CODADV,cAdv,cSIGLA,cReg,cParte,RE4->RE4_ESCRIT,cEscrit},aL[04],,,@nLin) 

a20PulaPag()
FmtLin(,{aL[05],aL[06],aL[07]},,,@nLin)
//Dt.Ingresso/Dt.Afastam.
FmtLin({dToc(RE4->RE4_DTINGR),dToC(RE4->RE4_DTAFAS)},aL[08],,,@nLin) 

a20PulaPag()
FmtLin(,{aL[09],aL[10],aL[11]},,,@nLin)
//Observacao
cDescDet := MSMM(RE4->RE4_COBS,,,,3,,,,,"RE6")

nLinha	:= MLCount(cDescDet,112)
If nLinha > 0
	For nBegin := 1 To nLinha
		cDet := Memoline(cDescDet,112,nBegin,,.T.)
		FmtLin({cDet},aL[12],,,@nLin) 
		a20PulaPag()
	Next nBegin
	FmtLin(,{aL[11]},,,@nLin)
EndIf
Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³r020LayAdv ºAutor  ³Microsiga          º Data ³  09/08/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Layout do Cadastro de Advogados do Processo                º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function r020LayAdv()

aL     	:= Array(13)
//Advogados
aL[001]	:= "|---------------------------------------------------------------------------------------------------------------------------------|"
aL[002]	:= STR0024 //"|Nro Processo |Advogado                             |Registro de Classe        |Parte     | Escritorio                            |"
aL[003]	:= "|-------------|-------------------------------------|--------------------------|----------|---------------------------------------|"
aL[004]	:= "| ######      |######-##############################|##########-###############|##########| ######-############################## |"
aL[005]	:= "|---------------------------------------------------------------------------------------------------------------------------------|"
aL[006]	:= STR0025 //"|Dt.Ingresso|Dt.Afastam.|                                                                                                         |"
aL[007]	:= "|-----------|-----------|                                                                                                         |"
aL[008]	:= "| ########  | #######   |                                                                                                         |"
aL[009]	:= "|---------------------------------------------------------------------------------------------------------------------------------|"
aL[010]	:= STR0018 //"| Observacoes:                                                                                                                    |"
aL[011]	:= "|---------------------------------------------------------------------------------------------------------------------------------|"
aL[012]	:= "| ################################################################################################################################|"
aL[013]	:= STR0067	//"|                                                A D V O G A D O S                                                                |"
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³r020ImpAudºAutor  ³Microsiga           º Data ³  08/17/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Impressao do cadastro de Audiencias do Processo            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function r020ImpAud()                        
Local cDescDet 		:= ""
Local nLinha		:= 0
Local nBegin		:= 1
Local cDet			:= ""
Local cAud			:= ""
Local cPrep			:= ""
Local cPreNom		:= ""
Local cAdv1Nome		:= ""
Local cAdv1Sigla	:= ""
Local cReg1			:= ""
Local cAdv2Nome		:= ""
Local cAdv2Sigla	:= ""
Local cReg2			:= ""
Local cJuiz			:= ""
Local cReplic 		:= ""
	
a20PulaPag()
/*If nLin == 1
	FmtLin(,{aL[21]},,,@nLin)
EndIf*/	
FmtLin(,{aL[01],aL[02],aL[03]},,,@nLin)
//Nro Processo/Data Audienca/Hora/Tipo Aud./Tipo Preposto/Preposto/
cAud 	:= fDesc("RE5",If(lPropri,"REA ","REA")+REA->REA_TIPO,"RE5_DESCR")
cPrep	:= If( REA->REA_TPPREP=="1",OemToAnsi(STR0070),If(REA->REA_TPPREP=="2",OemToAnsi(STR0071),OemToAnsi(STR0072)))	//"Funcionario" ### "Socio" ### "Presidente"
cPrenom := fDesc("RD0",REA->REA_PRECOD,"RD0_NOME")
FmtLin({REA->REA_PRONUM,dToc(REA->REA_DATA),TRANSFORM(REA->REA_HORA,"999.99"),REA->REA_TIPO,cAud,cPrep,REA->REA_PRECOD,cPrenom},aL[04],,,@nLin) 

a20PulaPag()
FmtLin(,{aL[05],aL[06],aL[07]},,,@nLin)
//Advogado da Reclamada/Sigla /Reg.Classe  /Advogado da Reclamante/Sigla  /Reg.Classe    
cAdv1Nome 	:= fDesc("RD0",REA->REA_ADRDAC,"RD0_NOME")
cAdv1Sigla	:= fDesc("RE8","ADV","RE8_SIGLA")
cReg1		:= fDesc("REU",(REA->REA_ADRDAC+(FDESC("RE8","ADV","RE8_SIGLA"))),"REU_NUMREG")
cAdv2Nome	:= fDesc("RD0",REA->REA_ADRTEC,"RD0_NOME")
cAdv2Sigla	:= fDesc("RE8","ADV","RE8_SIGLA")
cReg2		:= fDesc("REU",(REA->REA_ADRTEC+(FDESC("RE8","ADV","RE8_SIGLA"))),"REU_NUMREG")
//FmtLin({REA->REA_ADRDAC,cAdv1Nome,REA->REA_RDASGL,cReg1,REA->REA_ADRTEC,cAdv2Nome,REA->REA_RTESGL,cReg2},aL[08],,,@nLin) 
FmtLin({REA->REA_ADRDAC,cAdv1Nome,cAdv1Sigla,cReg1,REA->REA_ADRTEC,cAdv2Nome,cAdv2Sigla,cReg2},aL[08],,,@nLin) 

a20PulaPag()
FmtLin(,{aL[09],aL[10],aL[11]},,,@nLin)
//Juiz /Vlr. Oferecido/Vlr.Acordado/Replica /Prazo Replica 
cJuiz	:= fDesc("REJ",REA->REA_JUIZ_C,"REJ_NOME")
cReplic := If( REA->REA_REPLIC=="1",OemToAnsi(STR0073),OemToAnsi(STR0074))	//"Sim" ### "Nao"
FmtLin({REA->REA_JUIZ_C,cJuiz,Transform(REA->REA_VALOFE,"@E 99,999,999,999.99"),Transform(REA->REA_VALACO,"@E 99,999,999,999.99"),cReplic,dToC(REA->REA_REPPRZ)},aL[12],,,@nLin) 

a20PulaPag()
FmtLin(,{aL[13],aL[14],aL[15]},,,@nLin)
//Conclusao                                                                                                                       |" 
cDescDet := MSMM(REA->REA_CCONCL,,,,3,,,,,"RE6")

nLinha	:= MLCount(cDescDet,112)
If nLinha > 0
	For nBegin := 1 To nLinha
		cDet := Memoline(cDescDet,112,nBegin,,.T.)
		FmtLin({cDet},aL[16],,,@nLin) 
		a20PulaPag()
	Next nBegin
	FmtLin(,{aL[15]},,,@nLin)
EndIf

a20PulaPag()
FmtLin(,{aL[17],aL[22],aL[19]},,,@nLin)
//Providencias
cDescDet := MSMM(REA->REA_CPROVI,,,,3,,,,,"RE6")

nLinha	:= MLCount(cDescDet,112)
If nLinha > 0
	For nBegin := 1 To nLinha
		cDet := Memoline(cDescDet,112,nBegin,,.T.)
		FmtLin({cDet},aL[20],,,@nLin) 
		a20PulaPag()
	Next nBegin
	FmtLin(,{aL[19]},,,@nLin)
EndIf

a20PulaPag()
FmtLin(,{aL[17],aL[18],aL[19]},,,@nLin)
//Observacao                                                                                                                       |"
cDescDet := MSMM(REA->REA_COBS,,,,3,,,,,"RE6")

nLinha	:= MLCount(cDescDet,112)
If nLinha > 0
	For nBegin := 1 To nLinha
		cDet := Memoline(cDescDet,112,nBegin,,.T.)
		FmtLin({cDet},aL[20],,,@nLin) 
		a20PulaPag()
	Next nBegin
	FmtLin(,{aL[19]},,,@nLin)
EndIf

Return                   


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³r020LayAudiºAutor  ³Microsiga          º Data ³  09/08/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Layout do cadastro de Audiencias                           º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function r020LayAudi()
//Audiencias
aL		:= array(23)
aL[001]	:= "|---------------------------------------------------------------------------------------------------------------------------------|"
aL[002]	:= STR0027 //"|Nro Processo |Data Audienca | Hora  |Tipo de Audiencia                    | Tipo Preposto| Preposto                              |"
aL[003]	:= "|-------------|--------------|-------|-------------------------------------|--------------|---------------------------------------|"
aL[004]	:= "|######       | ########     | ##### |######-##############################| ###########  | ######-############################## |"
aL[005]	:= "|---------------------------------------------------------------------------------------------------------------------------------|"
aL[006]	:= STR0028 //"|Advogado da Reclamada/Sigla                     |Reg.Classe     |Advogado da Reclamante/Sigla                    |Registro Classe|"
aL[007]	:= "|------------------------------------------------|---------------|------------------------------------------------|---------------|"           
aL[008]	:= "|######-##############################/##########|###############|######-##############################/##########|###############|"
aL[009]	:= "|---------------------------------------------------------------------------------------------------------------------------------|"
aL[010]	:= STR0029 //"|Juiz                                 |Valor Oferecido  |Valor Acordado   |Replica |Prazo Replica                                 |"
aL[011]	:= "|-------------------------------------|-----------------|-----------------|--------|----------------------------------------------|"
aL[012]	:= "|######-##############################|#################|#################|  ###   | ######                                       |"
aL[013]	:= "|---------------------------------------------------------------------------------------------------------------------------------|"
aL[014]	:= STR0030 //"| Conclusao                                                                                                                       |"
aL[015]	:= "|---------------------------------------------------------------------------------------------------------------------------------|"
aL[016]	:= "| ################################################################################################################################|"
aL[017]	:= "|---------------------------------------------------------------------------------------------------------------------------------|"
aL[018]	:= STR0018 //"|Observacoes:                                                                                                                     |"
aL[019]	:= "|---------------------------------------------------------------------------------------------------------------------------------|"
aL[020]	:= "| ################################################################################################################################|"
aL[021]	:= STR0068	//"|                                                       A U D I E N C I A S                                                       |"
aL[022]	:= STR0069	//"|Providencias                                                                                                                     |"

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³r020ImpTesºAutor  ³Microsiga           º Data ³ 16/08/2006  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Impressao do cadastro de Testemunhas da Audiencia          º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ APT                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function r020ImpTes()                        
Local cTestem		:= ""
Local cParte		:= ""
Local cDescDet 		:= ""
Local nLinha		:= 0
Local nBegin		:= 1
	
a20PulaPag()
FmtLin(,{aL[01],aL[02],aL[03]},,,@nLin)
//Nro Processo/Data Audienca/Testemunha/Parte Representada
cTestem	:= fDesc("RD0",RE9->RE9_TESCOD,"RD0_NOME")
cParte	:= If( RE9->RE9_PARTE=="1",OemToAnsi(STR0075),OemToAnsi(STR0076))	//"Reclamada" ### "Reclamante" 
FmtLin({RE9->RE9_PRONUM,dToc(RE9->RE9_DATA),RE9->RE9_TESCOD,cTestem,cParte},aL[04],,,@nLin) 

a20PulaPag()
FmtLin(,{aL[05],aL[06],aL[07]},,,@nLin)
//Observacoes
cDescDet := MSMM(RE9->RE9_COBS,,,,3,,,,,"RE6")

nLinha	:= MLCount(cDescDet,112)
If nLinha > 0
	For nBegin := 1 To nLinha
		cDet := Memoline(cDescDet,112,nBegin,,.T.)
		FmtLin({cDet},aL[08],,,@nLin) 
		a20PulaPag()
	Next nBegin
	FmtLin(,{aL[07]},,,@nLin)
EndIf

Return                   


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³r020LayTes ºAutor  ³Tania Bronzeri     º Data ³ 24/01/2006  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Layout do cadastro de Testemunhas                          º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ APT                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function r020LayTes()
//Testemunhas
aL		:= array(09)
aL[001]	:= "|---------------------------------------------------------------------------------------------------------------------------------|"
aL[002]	:= STR0065	//|Nro Processo |Data Audienca |Testemunha                                |Parte Representada                                       |"
aL[003]	:= "|-------------|--------------|------------------------------------------|---------------------------------------------------------|"
aL[004]	:= "|######       | ########     | ###### - ##############################  | ############                                            |"
aL[005]	:= "|-------------|--------------|------------------------------------------|---------------------------------------------------------|"
aL[006]	:= STR0018 //"|Observacoes:                                                                                                                     |"
aL[007]	:= "|---------------------------------------------------------------------------------------------------------------------------------|"
aL[008]	:= "| ################################################################################################################################|"
aL[009]	:= STR0066	//"|                                                     T E S T E M U N H A S                                                       |"

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³r020ImpOcoºAutor  ³Microsiga           º Data ³  08/18/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Impressao do cadastro de Ocorrencias do Processo.          º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function r020ImpOco()
Local cDescDet 	:= ""
Local nLinha	:= 0
Local nBegin	:= 1
Local cDet		:= ""
Local cTipo		:= ""
Local cJuiz		:= ""
Local cAdv		:= ""

a20PulaPag()
/*If nLin == 1
	FmtLin(,{aL[13]},,,@nLin)                                              
EndIf	*/
FmtLin(,{aL[01],aL[02],aL[03]},,,@nLin)                                              

cTipo	:= fDesc("RE5",If(lPropri,"REO ","REO")+REO->REO_TIPO,"RE5_DESCR")
//Nro Processo/Data Ocorrencia/Dt.Limite/Tipo de Ocorrencia/
FmtLin({REO->REO_PRONUM,dToc(REO->REO_DATA),dToc(REO->REO_LIMITE),REO->REO_TIPO,cTipo },aL[04],,,@nLin) 

a20PulaPag()
FmtLin(,{aL[05],aL[06],aL[07]},,,@nLin)                                              
cJuiz	:= fDesc("REJ",REO->REO_JUIZ_C,"REJ_NOME")
cAdv	:= fDesc("RD0",REO->REO_CODADV,"RD0_NOME")
//Juiz/ Advogado /
FmtLin({REO->REO_JUIZ_C,cJuiz,REO->REO_CODADV,cAdv },aL[08],,,@nLin) 

a20PulaPag()
FmtLin(,{aL[09],aL[10],aL[11]},,,@nLin)                                              

//Ocorrencia
cDescDet := MSMM(REO->REO_COCOR,,,,3,,,,,"RE6") 

nLinha	:= MLCount(cDescDet,112)
If nLinha > 0
	For nBegin := 1 To nLinha
		cDet := Memoline(cDescDet,112,nBegin,,.T.)
		FmtLin({cDet},aL[12],,,@nLin) 
		a20PulaPag()
	Next nBegin
	FmtLin(,{aL[11]},,,@nLin)
EndIf

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³r020LayOcorºAutor  ³Microsiga          º Data ³  09/08/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Layout do cadastro de ocorrencias do Processo               º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function r020LayOcor()
//Ocorrencias
aL		:= array(13)
aL[001]	:= "|---------------------------------------------------------------------------------------------------------------------------------|"
aL[002]	:= STR0032 //"|Nro Processo |Data Ocorrencia |Dt.Limite |Tipo de Ocorrencia                   |                                                 |"
aL[003]	:= "|-------------|----------------|----------|-------------------------------------|-------------------------------------------------|"
aL[004]	:= "| ######      |########        |########  |######-##############################|                                                 |"
aL[005]	:= "|---------------------------------------------------------------------------------------------------------------------------------|"
aL[006]	:= STR0033 //"| Juiz                                  | Advogado                                                                                |"
aL[007]	:= "|---------------------------------------|-----------------------------------------------------------------------------------------|"
aL[008]	:= "| ######-############################## | ######-##############################                                                   |"
aL[009]	:= "|---------------------------------------------------------------------------------------------------------------------------------|"
aL[010]	:= STR0034 //"|Ocorrencia                                                                                                                       |"
aL[011]	:= "|---------------------------------------------------------------------------------------------------------------------------------|"
aL[012]	:= "| ################################################################################################################################|"
aL[013]	:= "|                                                     O C O R R E N C I A S                                                       |"

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao   ³r020ImpSentºAutor  ³Tania Bronzeri      º Data ³ 04/02/2005  º±±
±±ÌÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.    ³ Imprime as sentencas do processo                            º±±
±±º         ³                                                             º±±
±±ÌÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso      ³ APT                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function r020ImpSent()
Local cDescDet 	:= ""
Local nLinha	:= 0
Local nBegin	:= 1
Local cTipo		:= ""
Local cJuiz		:= ""
Local cJAux1	:= ""
Local cJAux2	:= ""   
Local cPerito	:= ""                            
Local cRegClas	:= ""
Local cEmbargo	:= ""

a20PulaPag()
/*If nLin == 1
	FmtLin(,{aL[13]},,,@nLin)                                              
EndIf	*/
FmtLin(,{aL[01],aL[02],aL[03]},,,@nLin)                                              
cTipo	:= fDesc("RE5",If(lPropri,"RES ","RES")+RES->RES_TIPO,"RE5_DESCR")
cJuiz	:= fDesc("REJ",RES->RES_JUIZ_C,"REJ_NOME")
//Nro Processo/Data Julgamento/Tipo de Sentenca/Juiz Responsavel/Data da Publicacao
FmtLin({RES->RES_PRONUM,dToc(RES->RES_JULGAM),RES->RES_TIPO,cTipo,RES->RES_JUIZ_C,cJuiz,dToc(RES->RES_PUBLIC)},aL[04],,,@nLin) 

a20PulaPag()
FmtLin(,{aL[05],aL[06],aL[07]},,,@nLin)                                              
cJAux1	:= fDesc("REJ",RES->RES_JAUX1,"REJ_NOME")
cJAux2	:= fDesc("REJ",RES->RES_JAUX2,"REJ_NOME")
//Juiz Auxiliar 1 / Juiz Auxiliar 2 / Valor da Condenacao / Valor Subs. Co-Reclamada 
FmtLin({RES->RES_JAUX1,cJAux1,RES->RES_JAUX2,cJAux2,Transform(RES->RES_VALCON,"@E 99,999,999,999.99"),Transform(RES->RES_VLCORE,"@E 99,999,999,999.99")},aL[08],,,@nLin) 

a20PulaPag()
FmtLin(,{aL[09],aL[10],aL[11]},,,@nLin)                                              
//Perito / Registro no Conselho / Data Pagamento / Sentenca Embargada? 
cPerito	:= fDesc("RD0",RES->RES_PERITO,"RD0_NOME")
cRegClas:= fDesc("REU",(RES->RES_PERITO+RES->RES_PERSGL),"REU_NUMREG")        
cEmbargo:= IIF(RES->RES_EMBARG=="1","Sim","Nao")
FmtLin({RES->RES_PERITO,cPerito,RES->RES_PERSGL,cRegClas,dToc(RES->RES_PAGTO),cEmbargo,dToc(RES->RES_DTEMB)},aL[12],,,@nLin) 

a20PulaPag()
FmtLin(,{aL[13],aL[14],aL[15]},,,@nLin)                                              
//Sentenca
cDescDet := MSMM(RES->RES_CSENT,,,,3,,,,,"RE6")

nLinha	:= MLCount(cDescDet,112)
If nLinha > 0
	For nBegin := 1 To nLinha
		cDet := Memoline(cDescDet,112,nBegin,,.T.)
		FmtLin({cDet},aL[16],,,@nLin) 
		a20PulaPag()
	Next nBegin
	FmtLin(,{aL[15]},,,@nLin)
EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³r020LaySentºAutor  ³Tania Bronzeri     º Data ³ 04/02/2005  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Layout das Sentencas                                        º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ APT                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function r020LaySent()
//Sentencas
aL		:= array(17)
aL[001]	:= "|---------------------------------------------------------------------------------------------------------------------------------|"
aL[002]	:= STR0051 //"|Nro Processo |Data Julgamento |Tipo de Sentenca                      |Juiz Responsavel                     |Data da Publicacao   |"
aL[003]	:= "|-------------|----------------|--------------------------------------|-------------------------------------|---------------------|"
aL[004]	:= "| ######      | ########       |######-############################## |######-##############################| ########            |"
aL[005]	:= "|---------------------------------------------------------------------------------------------------------------------------------|"
aL[006]	:= STR0052 //"| Juiz Auxiliar 1                       | Juiz Auxiliar 2                       | Valor da Condenacao | Valor Subs. Co-Reclamada  |"
aL[007]	:= "|---------------------------------------|---------------------------------------|---------------------|---------------------------|"
aL[008]	:= "| ######-############################## | ######-############################## | #################   | #################         |"
aL[009]	:= "|---------------------------------------------------------------------------------------------------------------------------------|"
aL[010]	:= STR0053 //"| Perito                                | Registro no Conselho       | Data Pagamento | Sentenca Embargada?                       |"
aL[011]	:= "|---------------------------------------|----------------------------|----------------|-------------------------------------------|"
aL[012]	:= "| ######-############################## | ##########-############### | ########       | ###-########                              |"
aL[013]	:= "|---------------------------------------------------------------------------------------------------------------------------------|"
aL[014]	:= STR0054 //"|Sentenca                                                                                                                         |"
aL[015]	:= "|---------------------------------------------------------------------------------------------------------------------------------|"
aL[016]	:= "| ################################################################################################################################|"
aL[017]	:= STR0055 //"|                                                         S E N T E N C A                                                         |"
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³r020ImpRecuºAutor  ³Tania Bronzeri     º Data ³ 04/02/2005  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Imprime os Recursos dos Processo                           º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ APT                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function r020ImpRecu()
Local cDescDet 	:= ""
Local nLinha	:= 0
Local nBegin	:= 1
Local cTipo		:= ""

a20PulaPag()
/*If nLin == 1
	FmtLin(,{aL[13]},,,@nLin)                                              
EndIf	*/
FmtLin(,{aL[01],aL[02],aL[03]},,,@nLin)                                              
cTipo	:= fDesc("RE5",If(lPropri,"REM ","REM")+REM->REM_TIPO,"RE5_DESCR")
//Nro Processo / Data Recurso / Tipo do Recurso / Valor do Recurso 
FmtLin({REM->REM_PRONUM,dToc(REM->REM_DATA),REM->REM_TIPO,cTipo,Transform(REM->REM_VALOR,"@E 99,999,999,999.99")},aL[04],,,@nLin)

a20PulaPag()
FmtLin(,{aL[05],aL[06],aL[07]},,,@nLin)                                              
//Recurso
cDescDet := MSMM(REM->REM_CRCRSO,,,,3,,,,,"RE6")

nLinha	:= MLCount(cDescDet,112)
If nLinha > 0
	For nBegin := 1 To nLinha
		cDet := Memoline(cDescDet,112,nBegin,,.T.)
		FmtLin({cDet},aL[08],,,@nLin) 
		a20PulaPag()
	Next nBegin
	FmtLin(,{aL[07]},,,@nLin)
EndIf

a20PulaPag()
FmtLin(,{aL[09],aL[10],aL[11]},,,@nLin)                                              
//Contra-Razoes
cDescDet := MSMM(REM->REM_CCTRAZ,,,,3,,,,,"RE6")

nLinha	:= MLCount(cDescDet,112)
If nLinha > 0
	For nBegin := 1 To nLinha
		cDet := Memoline(cDescDet,112,nBegin,,.T.)
		FmtLin({cDet},aL[12],,,@nLin) 
		a20PulaPag()
	Next nBegin
	FmtLin(,{aL[11]},,,@nLin)
EndIf

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³r020LayRecuºAutor  ³Tania Bronzeri     º Data ³ 04/02/2005  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Layout do cadastro de Recursos                             º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ APT                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function r020LayRecu()
//Recursos
aL		:= array(13)
aL[001]	:= "|---------------------------------------------------------------------------------------------------------------------------------|"
aL[002]	:= STR0056 //"|Nro Processo |Data Recurso |Tipo do Recurso                       |Valor do Recurso                                              |"
aL[003]	:= "|-------------|-------------|--------------------------------------|--------------------------------------------------------------|"
aL[004]	:= "| ######      | ########    |######-############################## |#################                                             |"
aL[005]	:= "|---------------------------------------------------------------------------------------------------------------------------------|"
aL[006]	:= STR0057 //"|Recurso                                                                                                                          |"
aL[007]	:= "|---------------------------------------------------------------------------------------------------------------------------------|"
aL[008]	:= "| ################################################################################################################################|"
aL[009]	:= "|---------------------------------------------------------------------------------------------------------------------------------|"
aL[010]	:= STR0058 //"|Contra-Razoes                                                                                                                    |"
aL[011]	:= "|---------------------------------------------------------------------------------------------------------------------------------|"
aL[012]	:= "| ################################################################################################################################|"
aL[013]	:= STR0059 //"|                                                               R E C U R S O                                                     |"
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³r020ImpPerºAutor  ³Tania Bronzeri      º Data ³ 07/02/2005  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Imprime os dados do cadastro de pericias                    º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ APT                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function r020ImpPer()
Local cDescDet 	:= ""
Local nLinha	:= 0
Local nBegin	:= 1
Local cTipo		:= ""
Local cResult	:= ""
Local cPerito	:= ""
Local cRegClas	:= ""                                                     
Local cAssTec	:= ""

//a20PulaPag()
If nLin == 1
	FmtLin(,{aL[13]},,,@nLin)                                              
EndIf
FmtLin(,{aL[01],aL[02],aL[03]},,,@nLin)                                              
cTipo	:= fDesc("RE5",If(lPropri,"REH ","REH")+REH->REH_TIPO,"RE5_DESCR")
cResult	:= fDesc("RE5",If(lPropri,"RST ","RST")+REH->REH_RESULT,"RE5_DESCR")
//Nro Processo / Cod.Pleito / Data Pericia / Tipo da Pericia / Data Solicitacao / Resultado da Pericia
FmtLin({REH->REH_PRONUM,REH->REH_CODPLT,DtoC(REH->REH_DTPERI),REH->REH_TIPO,cTipo,Dtoc(REH->REH_DTSOLI),REH->REH_RESULT,cResult},aL[04],,,@nLIn)

a20PulaPag()
cPerito	:= fDesc("RD0",REH->REH_PERITO,"RD0_NOME")
cRegClas:= fDesc("REU",(REH->REH_PERITO+REH->REH_PERSGL),"REU_NUMREG")        
cAssTec	:= fDesc("RD0",REH->REH_ASSTEC,"RD0_NOME")
FmtLin(,{aL[05],aL[06],aL[07]},,,@nLin)                                              
//Perito Responsavel / Registro de Classe / Assistente Tecnico
FmtLIn({REH->REH_PERITO,cPerito,REH->REH_PERSGL,cRegClas,REH->REH_ASSTEC,cAssTec},aL[08],,,@nLin)

a20PulaPag()
FmtLin(,{aL[09],aL[10],aL[11]},,,@nLin)
//Contra-Razoes
cDescDet := MSMM(REH->REH_COBS,,,,3,,,,,"RE6")

nLinha	:= MLCount(cDescDet,112)
If nLinha > 0
	For nBegin := 1 To nLinha
		cDet := Memoline(cDescDet,112,nBegin,,.T.)
		FmtLin({cDet},aL[12],,,@nLin) 
		a20PulaPag()
	Next nBegin
	FmtLin(,{aL[11]},,,@nLin)
EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³r020LayPer ºAutor  ³Tania Bronzeri     º Data ³ 07/02/2005  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Layout do cadastro de Pericias                              º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ APT                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function r020LayPer()
//Pericias
aL		:= array(13)
aL[001]	:= "|---------------------------------------------------------------------------------------------------------------------------------|"
aL[002]	:= STR0060 //"|Nro Processo|Cod.Pleito|Data Pericia|Tipo da Pericia                      |Data Solicitacao|Resultado da Pericia                 |"
aL[003]	:= "|------------|----------|------------|-------------------------------------|----------------|-------------------------------------|"
aL[004]	:= "| ######     | ######   | ########   |######-##############################| ########       |######-##############################|"
aL[005]	:= "|---------------------------------------------------------------------------------------------------------------------------------|"
aL[006]	:= STR0061 //"| Perito Responsavel                           | Registro de Classe                | Assistente Tecnico                           |"
aL[007]	:= "|----------------------------------------------|-----------------------------------|----------------------------------------------|"
aL[008]	:= "| ######-##############################        | ##########-###############        | ######-##############################        |"
aL[009]	:= "|---------------------------------------------------------------------------------------------------------------------------------|"
aL[010]	:= STR0018 //"| Observacoes:                                                                                                                    |"
aL[011]	:= "|---------------------------------------------------------------------------------------------------------------------------------|"
aL[012]	:= "| ################################################################################################################################|"
aL[013]	:= STR0023 //"|                                                          P E R I C I A                                                          |"
Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao   ³r020ImpDespºAutor  ³Tania Bronzeri      º Data ³ 28/10/2005  º±±
±±ÌÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.    ³                                                             º±±
±±º         ³                                                             º±±
±±ÌÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso      ³ APT                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function r020ImpDesp()
Local cDescDet 	:= ""
Local nLinha	:= 0
Local nBegin	:= 1 
Local cFornec	:= ""
Local cTpDesp	:= ""

//a20PulaPag()
If nLin == 1
	FmtLin(,{aL[10]},,,@nLin)                                              
EndIf
FmtLin(,{aL[01],aL[02],aL[03]},,,@nLin)                                              
//"|Processo|Fil.|Centro Custo|Pref.|Nro Titulo|Descr.Titulo                  |Valor Titulo       |Tipo Titulo                       |"
//"|--------|----|------------|-----|----------|------------------------------|-------------------|----------------------------------|"
//"| ###### | ## | #########  | ### | ######   |##############################|################## |###-##############################|"
FmtLin({RC1->RC1_PRONUM,RC1->RC1_FILTIT,RC1->RC1_CC,RC1->RC1_PREFIX,RC1->RC1_NUMTIT,RC1->RC1_DESCRI,Transform(RC1->RC1_VALOR,"@E 99,999,999,999.99"),RC1->RC1_TIPO},aL[04],,,@nLIn)

a20PulaPag()
cFornec	:= fDesc("SE2",RC1->RC1_FORNEC+RC1->RC1_LOJA,"E2_NOMFOR")
cTpDesp	:= fDesc("RE5",If(lPropri,"RC1 ","RC1")+RC1->RC1_TPDESP,"RE5_DESCR")
FmtLin(,{aL[05],aL[06],aL[07]},,,@nLin)                                              
//"|Emissao   |Vencimento|Venc.Real |Natureza  |Fornecedor/Loja                             |Parc.|Tipo Despesa                      |"
//"|----------|----------|----------|----------|--------------------------------------------|-----|----------------------------------|"
//"|##########|##########|##########|##########|######-##-####################              |###  |###-##############################|"
FmtLIn({Dtoc(RC1->RC1_EMISSA),Dtoc(RC1->RC1_VENCTO),Dtoc(RC1->RC1_VENREA),RC1->RC1_NATURE,RC1->RC1_FORNEC,RC1->RC1_LOJA,cFornec,RC1->RC1_PARC,RC1->RC1_TPDESP,cTpDesp},aL[08],,,@nLin)

a20PulaPag()
FmtLin(,{aL[09]},,,@nLin)

nLinha	:= MLCount(cDescDet,112)
If nLinha > 0
	For nBegin := 1 To nLinha
		cDet := Memoline(cDescDet,112,nBegin,,.T.)
		FmtLin({cDet},aL[10],,,@nLin) 
		a20PulaPag()
	Next nBegin
	FmtLin(,{aL[09]},,,@nLin)
EndIf

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³r020LayDespºAutor  ³Tania Bronzeri     º Data ³ 28/10/2005  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Layout das despesas do processo                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ APT                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function r020LayDesp()
//Despesas
aL		:= array(10)
aL[001]	:= "|---------------------------------------------------------------------------------------------------------------------------------|"
aL[002]	:= STR0062	//"|Processo|Fil.|Centro Custo|Pref.|Nro Titulo|Descr.Titulo                  |Valor Titulo       |Tipo Titulo                       |"
aL[003]	:= "|--------|----|------------|-----|----------|------------------------------|-------------------|----------------------------------|"
aL[004]	:= "| ###### | ## | #########  | ### | ######   |##############################|################## |###                               |"
aL[005]	:= "|---------------------------------------------------------------------------------------------------------------------------------|"
aL[006]	:= STR0063	//"|Emissao   |Vencimento|Venc.Real |Natureza  |Fornecedor/Loja                             |Parc.|Tipo Despesa                      |"
aL[007]	:= "|----------|----------|----------|----------|--------------------------------------------|-----|----------------------------------|"
aL[008]	:= "|##########|##########|##########|##########|######-##-####################              |###  |###-##############################|"
aL[009]	:= "|---------------------------------------------------------------------------------------------------------------------------------|"
aL[010]	:= STR0064	//"|                                            D E S P E S A S   E   P A G A M E N T O S                                            |"


//"|---------------------------------------------------------------------------------------------------------------------------------|"
//"|Processo|Fil.|Centro Custo|Pref.|Nro Titulo|Descr.Titulo                  |Valor Titulo       |Tipo Titulo                       |"
//"|--------|----|------------|-----|----------|------------------------------|-------------------|----------------------------------|"
//"| ###### | ## | #########  | ### | ######   |##############################|################## |###-##############################|"
//"|---------------------------------------------------------------------------------------------------------------------------------|"
//"|Emissao   |Vencimento|Venc.Real |Natureza  |Fornecedor/Loja                             |Parc.|Tipo Despesa                      |"
//"|----------|----------|----------|----------|--------------------------------------------|-----|----------------------------------|"
//"|##########|##########|##########|##########|######-##-####################              |###  |###-##############################|"
//"|---------------------------------------------------------------------------------------------------------------------------------|"
//"|                                            D E S P E S A S   E   P A G A M E N T O S                                            |"



Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao   ³r020ImpDpReºAutor  ³Microsiga           º Data ³  08/18/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.    ³ Impressao do cadastro de Pagamentos e Depositos Recursivos. º±±
±±º         ³                                                             º±±
±±ÌÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso      ³ AP                                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function r020ImpDpRe()
Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³r020LayDpReºAutor  ³Microsiga          º Data ³  09/08/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Layout do cadastro de Pagamentos e Depositos Recursivos    º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function r020LayDpRe()
//Pag./Depositos Recursivos
return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao   ³r020ImpBemGºAutor  ³Microsiga           º Data ³  08/18/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.    ³Impressao do cadastro de Bens em Garantia/Penhora            º±±
±±º         ³                                                             º±±
±±ÌÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso      ³ AP                                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function r020ImpBemG()
Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³r020LayBemGºAutor  ³Microsiga          º Data ³  09/08/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Layout do cadastro de Bem em Garantia/Penhora               º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function r020LayBemG()
//Bem Garantia/Penhora
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³a20Pastas ºAutor  ³Andreia Santos      º Data ³  13/08/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                 	      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function a20Pastas()

Local cTitulo	:=	""
Local MvParDef	:=	""
Local l1Elem 	:= .F. 
Local MvPar		:= ""
Local oWnd
Local cTipoAu

Private aResul	:={}

oWnd := GetWndDefault()
MvPar	:=	&(Alltrim(ReadVar()))		 // Carrega Nome da Variavel do Get em Questao
mvRet	:=	Alltrim(ReadVar())			 // Iguala Nome da Variavel ao Nome variavel de Retorno

cTitulo := STR0035 //"Imprimir Pastas"
aResul  := {STR0036,STR0037,STR0043,STR0038,STR0039,STR0047,STR0040,STR0041,STR0042,STR0044,STR0046/*,STR0045*/} //"Processo"###"Pleitos"###"Pericias"###"Advogados"###"Audiencias"###"Testemunhas"###"Ocorrencias"###"Sentencas"###"Recursos"###"Despesas"###"Bem/Penhora"###"Dep.Recursivo"
 
//MvParDef	:=	"123456789ABC"
MvParDef	:=	"123456789AB"

f_Opcoes(@MvPar,cTitulo,aResul,MvParDef,12,49,l1Elem,,11)		// Chama funcao f_Opcoes
&MvRet := mvpar 					   	// Devolve Resultado


Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³A20PulaPagºAutor  ³Microsiga           º Data ³  08/17/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ APT                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function a20PulaPag()    

If  nLin >= 58   
	r020Cabec()
/*	
	FmtLin(,{aL[1]},,,@nLin)
	nLin := 01
	FmtLin(,{aL[1]},,,@nLin)*/
EndIf
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³r020Cabec ºAutor  ³Microsiga           º Data ³  08/19/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/                  
Function r020Cabec()
Cabec( Titulo , wcabec1 , wcabec2 , wnrel , nTamanho , NIL , NIL , lPerg )
nLin	:= Li

Return


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³AjustaSX3	 ³ Autor ³ Eduardo Ju           ³ Data ³ 05.11.07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Atualizacao do X3_PICTURE do campo RB6_NIVEL.               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³CSAA070                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function AjustaSX3()
	
	Local aSaveArea 	:= GetArea()
	
	dbSelectArea("SX3")
	dbSetOrder(2)      
	   
	If dbSeek("REA_DATA")   
		If Alltrim(SX3->X3_PICTURE) <> ""
		RecLock("SX3",.F.) 
		SX3->X3_PICTURE:= ""
		MsUnlock()
		EndIf
	EndIf	

	If dbSeek("REO_DATA")   
		If Alltrim(SX3->X3_PICTURE) <> ""
		RecLock("SX3",.F.) 
		SX3->X3_PICTURE:= ""
		MsUnlock()
		EndIf
	EndIf	

	If dbSeek("RES_JULGAM")
		If Alltrim(SX3->X3_PICTURE) <> ""
		RecLock("SX3",.F.) 
		SX3->X3_PICTURE:= ""
		MsUnlock()
		EndIf
	EndIf	

	If dbSeek("RES_PUBLIC")
		If Alltrim(SX3->X3_PICTURE) <> ""
		RecLock("SX3",.F.) 
		SX3->X3_PICTURE:= ""
		MsUnlock()
		EndIf
	EndIf
		
	If dbSeek("RES_PAGTO")
		If Alltrim(SX3->X3_PICTURE) <> ""
		RecLock("SX3",.F.) 
		SX3->X3_PICTURE:= ""
		MsUnlock()
		EndIf
	EndIf
	
	If dbSeek("RES_DTEMB")
		If Alltrim(SX3->X3_PICTURE) <> ""
		RecLock("SX3",.F.) 
		SX3->X3_PICTURE:= ""
		MsUnlock()
		EndIf
	EndIf

	If dbSeek("REM_DATA")
		If Alltrim(SX3->X3_PICTURE) <> ""
		RecLock("SX3",.F.) 
		SX3->X3_PICTURE:= ""
		MsUnlock()
		EndIf
	EndIf
	
	RestArea(aSaveArea)

Return Nil   
