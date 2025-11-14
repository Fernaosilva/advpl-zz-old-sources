#INCLUDE "Protheus.ch" 

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³UpdGE40    ³Autor  ³ Karen Honda          ³ Data ³ 11/05/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Atualizacao do dicionario de dados para compatibilização	  ³±±
±±³          ³ da versao 8.11 para a p10                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAGE                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
User Function UpdGE40()

Local cMsg := ""

cArqEmp := "SigaMAT.Emp"
__cInterNet := Nil

Private cMessage
Private aArqUpd	 := {}
Private aREOPEN	 := {}
Private oMainWnd

Set Dele On

cMsg += "Este programa tem como objetivo ajustar os dicionários e base de dados "
cMsg += "para a compatibilização da versão 8.11 para 10."+Chr(13)+Chr(10)+Chr(13)+Chr(10)
cMsg += "Esta rotina deve ser processada em modo exclusivo! "+Chr(13)+Chr(10)+Chr(13)+Chr(10)
cMsg += "Faça um backup dos dicionários e base de dados antes do processamento!"

oMainWnd := MSDIALOG():Create()
oMainWnd:cName := "oMainWnd"
oMainWnd:cCaption := "Implementando ..."
oMainWnd:nLeft := 0
oMainWnd:nTop := 0
oMainWnd:nWidth := 640
oMainWnd:nHeight := 460
oMainWnd:lShowHint := .F.
oMainWnd:lCentered := .T.
oMainWnd:bInit := {|| if( Aviso( "Atualizador de Base", cMsg, {"Cancelar", "Prosseguir"}, 3 ) == 2 , ( Processa({|lEnd| GEProc(@lEnd)} , "Atualizador de Base" ) , oMainWnd:End() ), ( MsgAlert( "Operaçao cancelada!" ), oMainWnd:End() ) ) }

oMainWnd:Activate()
	
Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³GEProc    ³ Autor ³Karen Honda           ³ Data ³ 11/Mai/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao dos arquivos           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao GE                                             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function GEProc(lEnd)
Local cTexto    := '' 				//Exibira o log ao final do processo
Local cFile     :="" 				//Nome do arquivo, caso o usuario deseje salvar o log das operacoes
Local cMask     := "Arquivos Texto (*.TXT) |*.txt|"
Local nRecno    := 0
Local nI        := 0                //Contador para laco
Local nX        := 0	            //Contador para laco
Local aRecnoSM0 := {}
Local lOpen     := .F. 				//Retorna se conseguiu acesso exclusivo a base de dados
Local nModulo	:= 49 				//SIGAGE - GESTAO EDUCACIONAL

/********************************************************************************************
Inicia o processamento.
********************************************************************************************/
IncProc("Verificando integridade dos dicionários....")

If ( lOpen := MyOpenSm0Ex() )

	dbSelectArea("SM0")
	dbGotop()
	While !Eof() 
  		If ( nI := Ascan( aRecnoSM0, {|x| x[2] == M0_CODIGO} ) ) == 0 //--So adiciona no aRecnoSM0 se a empresa for diferente
			aAdd(aRecnoSM0,{Recno(),M0_CODIGO,{}})
			nI := Len(aRecnoSM0)
		EndIf
		
		aAdd( aRecnoSM0[nI,3], SM0->M0_CODFIL )
		
		dbSkip()
	EndDo	
		
	If lOpen
		For nI := 1 To Len(aRecnoSM0)
			
			SM0->(dbGoto(aRecnoSM0[nI,1]))
			RpcSetType(2) 
			RpcSetEnv(SM0->M0_CODIGO, SM0->M0_CODFIL)
			lMsFinalAuto := .F.

			cTexto += Replicate("-",128)+CHR(13)+CHR(10)
			cTexto += "Empresa : "+SM0->M0_CODIGO+SM0->M0_NOME+CHR(13)+CHR(10)

			ProcRegua( nI)
			IncProc("Empresa : "+SM0->M0_CODIGO+SM0->M0_NOME)			
						            
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza perguntas.               ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc( dtoc( Date() )+" "+Time()+" "+"Inicio - Perguntas")			
			cTexto += "Analisando Dicionario de Arquivos SX1..."+CHR(13)+CHR(10)
			GEAtuSX1()
			IncProc( dtoc( Date() )+" "+Time()+" "+"Fim - Perguntas")
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionario de arquivos.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc( dtoc( Date() )+" "+Time()+" "+"Inicio - Tabelas")			
			cTexto += "Analisando Dicionario de Arquivos SX2..."+CHR(13)+CHR(10)
			GEAtuSX2()
			IncProc( dtoc( Date() )+" "+Time()+" "+"Fim - Tabelas")

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionario de dados.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc( dtoc( Date() )+" "+Time()+" "+"Inicio - Campos")			
			cTexto += "Analisando Dicionario de Dados SX3..."+CHR(13)+CHR(10)
			GEAtuSX3()
			IncProc( dtoc( Date() )+" "+Time()+" "+"Fim - Campos")              

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza os parametros.        ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc( dtoc( Date() )+" "+Time()+" "+"Inicio - Parametros")			
			cTexto += "Analisando Parametros..."+CHR(13)+CHR(10)
			GEAtuSX6(SM0->M0_CODFIL)
			IncProc( dtoc( Date() )+" "+Time()+" "+"Fim - Parametros")


			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza os gatilhos.          ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc( dtoc( Date() )+" "+Time()+" "+"Inicio - Gatilhos")			
			cTexto += "Analisando Gatilhos..."+CHR(13)+CHR(10)
			GEAtuSX7()
			IncProc( dtoc( Date() )+" "+Time()+" "+"Fim - Gatilhos")

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza os indices.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc( dtoc( Date() )+" "+Time()+" "+"Inicio - Indices")
			cTexto += "Analisando arquivos de índices. "+CHR(13)+CHR(10)
			GEAtuSIX()
			IncProc( dtoc( Date() )+" "+Time()+" "+"Fim - Indices")
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza Consultas  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc( dtoc( Date() )+" "+Time()+" "+"Inicio - Consultas Padroes")
			cTexto += "Analisando consultas padroes..."+CHR(13)+CHR(10) 
			GEAtuSxB( SM0->M0_CODIGO )
			IncProc( dtoc( Date() )+" "+Time()+" "+"Fim - Consultas Padroes")

			__SetX31Mode(.F.)
			For nX := 1 To Len(aArqUpd)
				IncProc( dtoc( Date() )+" "+Time()+" "+"Inicio Atualizando Estruturas "+aArqUpd[nx])
				cTexto += "Atualizando estruturas. Aguarde... ["+aArqUpd[nx]+"]"+CHR(13)+CHR(10)
				If Select(aArqUpd[nx])>0
					dbSelecTArea(aArqUpd[nx])
					dbCloseArea()
				EndIf
				X31UpdTable(aArqUpd[nx])
				If __GetX31Error()
					Alert(__GetX31Trace())
					Aviso("Atencao!","Ocorreu um erro desconhecido durante a atualizacao da tabela : "+ aArqUpd[nx] + ". Verifique a integridade do dicionario e da tabela.",{"Continuar"},2)
					cTexto += "Ocorreu um erro desconhecido durante a atualizacao da estrutura da tabela : "+aArqUpd[nx] +CHR(13)+CHR(10)
				EndIf
				IncProc( dtoc( Date() )+" "+Time()+" "+"Fim Atualizando Estruturas "+aArqUpd[nx])
			Next nX
            
			//Utiliza o Select Area para forcar a criacao das tabelas
			IncProc( dtoc( Date() )+" "+Time()+" "+"Inicio - Retirando registros deletados dos dicionarios...")
			SIX->( Pack() )
			SX2->( Pack() )
			SX3->( Pack() )
			SX6->( Pack() )
			SX7->( Pack() )
			SXB->( Pack() )
			IncProc( dtoc( Date() )+" "+Time()+" "+"Fim - Retirando registros deletados dos dicionarios...")

			//Utiliza o Select Area para forcar a criacao das tabelas
			IncProc( dtoc( Date() )+" "+Time()+" "+"Inicio - Abrindo Tabelas")

			dbSelectArea("JAH")
			dbSelectArea("JAR")			
			dbSelectArea("JCG")			
			dbSelectArea("JCH")			
			dbSelectArea("JCW")			
			dbSelectArea("JC7")			
			dbSelectArea("JD1")			
			dbSelectArea("JJ1")			
			dbSelectArea("JJ2")			
			dbSelectArea("SE1")			
			dbSelectArea("JAV")			
			dbSelectArea("JBL")
			dbSelectArea("JD2")
			dbSelectArea("JA9")            
			dbSelectArea("JMX")			
			dbSelectArea("JDA")			
			dbSelectArea("JC2")
			         
            //Atualiza indices e chave unica existentes nas tabelas                                 
			AtuBase()
			

			IncProc( dtoc( Date() )+" "+Time()+" "+"Fim - Abrindo Tabelas")
			RpcClearEnv()
			If !( lOpen := MyOpenSm0Ex() )
				Exit 
			EndIf 
			
		Next nI 
		   
		If lOpen

			IncProc( dtoc( Date() )+" "+Time()+" "+"Atualização Concluída." )
			
			cTexto := "Log da Atualização "+CHR(13)+CHR(10)+cTexto
			__cFileLog := MemoWrite(Criatrab(,.f.)+".LOG",cTexto)
			DEFINE FONT oFont NAME "Mono AS" SIZE 5,12   //6,15
			DEFINE MSDIALOG oDlg TITLE "Atualizacao Concluída." From 3,0 to 340,417 PIXEL
			@ 5,5 GET oMemo  VAR cTexto MEMO SIZE 200,145 OF oDlg PIXEL
			oMemo:bRClicked := {||AllwaysTrue()}
			oMemo:oFont:=oFont
			DEFINE SBUTTON  FROM 153,175 TYPE 1 ACTION oDlg:End() ENABLE OF oDlg PIXEL //Apaga
			DEFINE SBUTTON  FROM 153,145 TYPE 13 ACTION (cFile:=cGetFile(cMask,""),If(cFile="",.t.,MemoWrite(cFile,cTexto))) ENABLE OF oDlg PIXEL //Salva e Apaga //"Salvar Como..."
			ACTIVATE MSDIALOG oDlg CENTER

		EndIf
		
	EndIf
		
EndIf 	

Return(.T.)
                                                    

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³GEAtuSX1  ³ Autora³Karen honda           ³ Data ³ 12/05/09  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de Processamento da Gravacao do SX1 - Perguntas     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao GE                                             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function GEAtuSX1()
dbSelectArea("SX1")
SX1->(DbSetOrder(1))

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Alterar o Pergunte 07 - Somente Deficientes   							 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if SX1->( dbSeek( padr("ACAR08",10) +"07" ) )
	RecLock("SX1",.F.)
	SX1->X1_PERGUNT	:= "Somente Cand. com Nec.Especiais?"
	SX1->(MsUnlock())
endif	
Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³GEAtuSX2  ³ Autor ³Karen Honda           ³ Data ³ 11/Mai/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX2 - Arquivos      ³±± 
±±³          ³ Corrige chave unicas e cria novas tabelas			      ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao GE                                             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function GEAtuSX2()
Local aSX2   := {}							//Array que contem as informacoes das tabelas
Local aEstrut:= {}							//Array que contem a estrutura da tabela SX2
Local i      := 0							//Contador para laco
Local j      := 0							//Contador para laco
Local cAlias := ''     						//Nome da tabela
Local cPath									//String para caminho do arquivo 
Local cNome									//String para nome da empresa e filial
Local cModo   


aEstrut:= {"X2_CHAVE","X2_PATH","X2_ARQUIVO","X2_NOME","X2_NOMESPA","X2_NOMEENG","X2_DELET","X2_MODO","X2_TTS","X2_ROTINA","X2_UNICO","X2_PYME"}

ProcRegua(Len(aSX2))

dbSelectArea("SX2")
SX2->(DbSetOrder(1))	
SX2->( DbSeek("JCG")) //Seleciona a tabela que eh padrao do sistema para pegar algumas informacoes
cPath := SX2->X2_PATH
cNome := Substr(SX2->X2_ARQUIVO,4,5)
cModo := SX2->X2_MODO

/******************************************************************************************
* Adiciona as informacoes das tabelas num array, para trabalho posterior
*******************************************************************************************/
// melhoria apontamento de faltas por professor
aAdd(aSX2,{	"JCG",; 								//Chave
			cPath,;									//Path
			"JCG"+cNome,;							//Nome do Arquivo
			"Header Apontamento Faltas Alun",;		//Nome Port
			"Header Apontamento Faltas Alun",;		//Nome Port
			"Header Apontamento Faltas Alun",;		//Nome Port
			0,;										//Delete
			cModo,;									//Modo - (C)Compartilhado ou (E)Exclusivo
			"",;									//TTS
			"",;									//Rotina
			"JCG_FILIAL+JCG_CODCUR+JCG_PERLET+JCG_HABILI+JCG_TURMA+JCG_DATA+JCG_ITEM+JCG_DISCIP+JCG_CODAVA+JCG_SUBTUR+JCG_MATPRF",;//Unico
			"S"}) 
		
SX2->( DbSeek("JCH")) //Seleciona a tabela que eh padrao do sistema para pegar algumas informacoes
cPath := SX2->X2_PATH
cNome := Substr(SX2->X2_ARQUIVO,4,5)
cModo := SX2->X2_MODO			
aAdd(aSX2,{	"JCH",; 								//Chave
			cPath,;									//Path
			"JCH"+cNome,;							//Nome do Arquivo
			"Itens Apontamento Faltas Aluno",;		//Nome Port
			"Itens Apontamento Faltas Aluno",;		//Nome Port
			"Itens Apontamento Faltas Aluno",;		//Nome Port
			0,;										//Delete
			cModo,;									//Modo - (C)Compartilhado ou (E)Exclusivo
			"",;									//TTS
			"",;									//Rotina
			"JCH_FILIAL+JCH_NUMRA+JCH_CODCUR+JCH_PERLET+JCH_HABILI+JCH_TURMA+JCH_DATA+JCH_ITEM+JCH_DISCIP+JCH_CODAVA+JCH_MATPRF",;//Unico
			"S"})									//Pyme


//melhoria nota fiscal
SX2->( DbSeek("JJ1")) //Seleciona a tabela que eh padrao do sistema para pegar algumas informacoes
cPath := SX2->X2_PATH
cNome := Substr(SX2->X2_ARQUIVO,4,5)
cModo := SX2->X2_MODO
aAdd(aSX2,{	"JJ1",; 								//Chave
			cPath,;									//Path
			"JJ1"+cNome,;							//Nome do Arquivo
			"Integrações GE x Fiscal",;				//Nome Port
			"Integrações GE x Fiscal",;				//Nome Port
			"Integrações GE x Fiscal",;				//Nome Port
			0,;										//Delete
			"E",;									//Modo - (C)Compartilhado ou (E)Exclusivo
			"",;									//TTS
			"",;									//Rotina
			"JJ1_FILIAL+JJ1_NUMPRO+JJ1_LOTE",;				//Unico
			"S"})									//Pyme

SX2->( DbSeek("JJ2")) //Seleciona a tabela que eh padrao do sistema para pegar algumas informacoes
cPath := SX2->X2_PATH
cNome := Substr(SX2->X2_ARQUIVO,4,5)
cModo := SX2->X2_MODO                    
aAdd(aSX2,{	"JJ2",; 								//Chave
			cPath,;									//Path
			"JJ2"+cNome,;							//Nome do Arquivo
			"Titulos das Integrações GE",;			//Nome Port
			"Titulos das Integrações GE",;			//Nome Port
			"Titulos das Integrações GE",;			//Nome Port
			0,;										//Delete
			"E",;									//Modo - (C)Compartilhado ou (E)Exclusivo
			"",;									//TTS
			"",;									//Rotina
			"JJ2_FILIAL+JJ2_NUMRA+JJ2_CURSO+JJ2_NUMPRO+JJ2_CLIENT+JJ2_VENCTO",;		//Unico
			"S"})
                  
SX2->( DbSeek("JA9")) //Seleciona a tabela que eh padrao do sistema para pegar algumas informacoes
cPath := SX2->X2_PATH
cNome := Substr(SX2->X2_ARQUIVO,4,5)
cModo := SX2->X2_MODO 
aAdd(aSX2,{	"JA9",; 								//Chave
			cPath,;									//Path
			"JA9"+cNome,;							//Nome do Arquivo
			"P.SELETIVO X FASE X LOCAIS",;				//Nome Port
			"P.SELETIVO X FASE X LOCAIS",;				//Nome Port
			"P.SELETIVO X FASE X LOCAIS",;				//Nome Port
			0,;										//Delete
			cModo,;									//Modo - (C)Compartilhado ou (E)Exclusivo
			"",;									//TTS
			"",;									//Rotina
			"JA9_FILIAL+JA9_CODIGO+JA9_FASE+DTOS(JA9_DTNOR)+JA9_CODLOC+JA9_CODPRE+JA9_ANDAR+JA9_CODSAL+JA9_ITEM",;				//Unico
			"S"})									//Pyme
                                                       

//melhoria  classificacao geral dividido por fases
//tabela nova utiliza o mesmo path da outras tabelas
aAdd(aSX2,{	"JMX",; 								//Chave
			cPath,;									//Path
			"JMX"+cNome,;							//Nome do Arquivo
			"ANALISA CRITERIOS DE DESEMPATE",;				//Nome Port
			"ANALISA CRITERIOS DE DESEMPATE",;				//Nome Port
			"ANALISA CRITERIOS DE DESEMPATE",;				//Nome Port
			0,;										//Delete
			'C',;									//Modo - (C)Compartilhado ou (E)Exclusivo
			"",;									//TTS
			"",;									//Rotina
			"JMX_FILIAL+JMX_CODCAN",;				//Unico
			"S"})									//Pyme

                                                
//melhoria consulta cep
SX2->( DbSeek("JC2")) //Seleciona a tabela que eh padrao do sistema para pegar algumas informacoes
cPath := SX2->X2_PATH
cNome := Substr(SX2->X2_ARQUIVO,4,5)
cModo := SX2->X2_MODO
aAdd(aSX2,{	"JC2",; 								//Chave
			cPath,;									//Path
			"JC2"+cNome,;							//Nome do Arquivo
			"Cadastro de Ceps",;				//Nome Port
			"Cadastro de Ceps",;				//Nome Port
			"Cadastro de Ceps",;				//Nome Port
			0,;										//Delete
			cModo,;									//Modo - (C)Compartilhado ou (E)Exclusivo
			"",;									//TTS
			"",;									//Rotina
			"JC2_FILIAL+JC2_CEP+JC2_LOGRAD+JC2_BAIRRO+JC2_CIDADE+JC2_ESTADO",;				//Unico
			"S"})									//Pyme
                 
//melhoria bolsa com versao
SX2->( DbSeek("JC4")) 
cPath := SX2->X2_PATH
cNome := Substr(SX2->X2_ARQUIVO,4,5)
cModo := SX2->X2_MODO
aAdd(aSX2,{	"JC4",; 								//Chave
			cPath,;									//Path
			"JC2"+cNome,;							//Nome do Arquivo
			"Bolsas",;				//Nome Port
			"Becas",;				//Nome Port
			"Scholarships",;				//Nome Port
			0,;										//Delete
			cModo,;									//Modo - (C)Compartilhado ou (E)Exclusivo
			"",;									//TTS
			"",;									//Rotina
			"JC4_FILIAL+JC4_COD+JC4_VERSAO",;		//Unico
			"S"})									//Pyme
                          
//melhorias na digitacao de historico   
//melhoria consulta cep
SX2->( DbSeek("JGN")) //Seleciona a tabela que eh padrao do sistema para pegar algumas informacoes
cPath := SX2->X2_PATH
cNome := Substr(SX2->X2_ARQUIVO,4,5)
cModo := SX2->X2_MODO
aAdd(aSX2,{	"JGN",; 								//Chave
			cPath,;									//Path
			"JGN"+cNome,;							//Nome do Arquivo
			"Avaliação Historico Digitavel",;		//Nome Port
			"Avaliação Historico Digitavel",;		//Nome Port
			"Avaliação Historico Digitavel",;		//Nome Port
			0,;										//Delete
			cModo,;									//Modo - (C)Compartilhado ou (E)Exclusivo
			"",;									//TTS
			"",;									//Rotina
			"JGN_FILIAL+JGN_NUM+JGN_CODCUR+JGN_PERLET+JGN_HABILI+JGN_CODDIS+JGN_CODAVA",;				//Unico
			"S"})									//Pyme

/*******************************************************************************************
Realiza a inclusao das tabelas
*******************************************/
For i:= 1 To Len(aSX2)
	If !Empty(aSX2[i][1])

		If SX2->( !dbSeek(aSX2[i,1]) )
			RecLock("SX2",.T.) //Adiciona registro		
		Else
			RecLock("SX2",.F.) //Altera Registro
		EndIf
		
		If !(aSX2[i,1]$cAlias)
			cAlias += aSX2[i,1]+"/"
		EndIf

		For j:=1 To Len(aSX2[i])
			If FieldPos(aEstrut[j]) > 0
				FieldPut(FieldPos(aEstrut[j]),aSX2[i,j])
			EndIf
		Next j
		SX2->X2_PATH := cPath
		SX2->X2_ARQUIVO := aSX2[i,1]+cNome
		MsUnLock()
		IncProc("Atualizando Dicionario de Arquivos...")
	EndIf
Next i

If SX2->( DbSeek("JC7")) 
	RecLock("SX2",.F.)
	SX2->X2_UNICO := "JC7_FILIAL+JC7_NUMRA+JC7_CODCUR+JC7_PERLET+JC7_HABILI+JC7_TURMA+JC7_DISCIP+JC7_CODLOC+JC7_CODPRE+JC7_ANDAR+JC7_CODSAL+JC7_DIASEM+JC7_HORA1+JC7_SEQ+JC7_SUBTUR"
	SX2->( msUnlock() )
EndIf

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³GEAtuSX3  ³ Autor ³Karen Honda           ³ Data ³ 11/Mai/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX3 - Campos        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao GE                                             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function GEAtuSX3()
Local aSX3			:= {}				//Array com os campos das tabelas
Local aEstrut		:= {}              //Array com a estrutura da tabela SX3
Local i				:= 0				//Laco para contador
Local j				:= 0				//Laco para contador
Local lSX3			:= .F.             //Indica se houve atualizacao
Local cAlias		:= ''				//String para utilizacao do noem da tabela
Local cUsadoKey		:= ''				//String que servira para cadastrar um campo como "USADO" em campos chave
Local cReservKey	:= ''				//String que servira para cadastrar um campo como "Reservado" em campos chave
Local cUsadoObr		:= ''				//String que servira para cadastrar um campo como "USADO" em campos obrigatorios
Local cReservObr	:= ''				//String que servira para cadastrar um campo como "Reservado" em campos obrigatorios
Local cUsadoOpc		:= ''				//String que servira para cadastrar um campo como "USADO" em campos opcionais
Local cReservOpc	:= ''				//String que servira para cadastrar um campo como "Reservado" em campos opcionais
Local cUsadoNao		:= ''				//String que servira para cadastrar um campo como "USADO" em campos fora de uso
Local cReservNao	:= ''				//String que servira para cadastrar um campo como "Reservado" em campos fora de uso
Local cOrdem		:= ''
Local aCamposAl     := {}
Local cCBoxSit      := ''

/*******************************************************************************************
Define a estrutura do array
*******************************************/
aEstrut:= { "X3_ARQUIVO","X3_ORDEM"  ,"X3_CAMPO"  ,"X3_TIPO"   ,"X3_TAMANHO","X3_DECIMAL","X3_TITULO" ,"X3_TITSPA" ,"X3_TITENG" ,;
			"X3_DESCRIC","X3_DESCSPA","X3_DESCENG","X3_PICTURE","X3_VALID"  ,"X3_USADO"  ,"X3_RELACAO","X3_F3"     ,"X3_NIVEL"  ,;
			"X3_RESERV" ,"X3_CHECK"  ,"X3_TRIGGER","X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER",;
			"X3_CBOX"   ,"X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN"   ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER", "X3_PYME"}

dbSelectArea("SX3")
SX3->(DbSetOrder(2))

/*******************************************************************************************
Seleciona as informacoes de alguns campos para uso posterior
*******************************************/
If SX3->( dbSeek("JAE_CODIGO") ) //Este campo eh chave
	cUsadoKey	:= SX3->X3_USADO
	cReservKey	:= SX3->X3_RESERV
EndIf

If SX3->( dbSeek("JAE_DESC") ) //Este campo eh obrigatorio e permite alterar
	cUsadoObr	:= SX3->X3_USADO
	cReservObr	:= SX3->X3_RESERV
EndIf

If SX3->( dbSeek("JAE_DISPAI") ) //Este campo eh opcional e permite alterar
	cUsadoOpc	:= SX3->X3_USADO
	cReservOpc	:= SX3->X3_RESERV
EndIf

If SX3->( dbSeek("JAE_FILIAL") ) //Este campo nao eh usado
	cUsadoNao	:= SX3->X3_USADO
	cReservNao	:= SX3->X3_RESERV
EndIf

If SX3->( dbSeek("JC7_SITUAC") ) //Este campo eh chave
	cCBoxSit	:= SX3->X3_CBOX
EndIf 
/******************************************
³ Monta o array com os campos das tabelas ³
*****************************************/
SX3->(DbSetOrder(1))

//melhoria não-ciclico
SX3->( dbSeek("JAH") )
while SX3->( !eof() .and. Alltrim(X3_ARQUIVO) == "JAH" )
	cOrdem := SX3->X3_ORDEM
	SX3->( dbSkip() )
end
aAdd(aSX3,{	"JAH",;							//Arquivo
			"43",;							//Ordem
			"JAH_MANCIC",;					//Campo
			"C",;							//Tipo
			1,;								//Tamanho
			0,;								//Decimal
			"Não-Cíclico",;				    //Titulo
			"Não-Cíclico",;				    //Titulo
			"Não-Cíclico",;				    //Titulo
			"Não-Cíclico",;				    //Titulo
			"Não-Cíclico",;				    //Titulo
			"Não-Cíclico",;				    //Titulo
			"@!",;							//Picture
			'Pertence("12")',;				//VALID
			cUsadoOpc,;						//USADO
			"'2'",;							//RELACAO
			"",;							//F3
			1,;								//NIVEL
			cReservOpc,;					//RESERV
			"","","S","S","",;				//CHECK, TRIGGER, PROPRI, BROWSE, VISUAL
			"","","",;						//CONTEXT, OBRIGAT, VLDUSER
			"1=Sim;2=Não","1=Sim;2=Não","1=Sim;2=Não",;//CBOX, CBOX SPA, CBOX ENG
			"","","","","","S"})			//PICTVAR, WHEN, INIBRW, SXG, FOLDER, PYME
			
//melhoria nota fiscal			
cOrdem := Soma1(cOrdem)
aAdd(aSX3,{	"JAH",;							//Arquivo
			cOrdem,;						//Ordem
			"JAH_REGESP",;					//Campo
			"C",;							//Tipo
			1,;								//Tamanho
			0,;								//Decimal
			"Regime Especial",;				//Titulo
			"Regime Especial",;				//Titulo
			"Regime Especial",;				//Titulo
			"Regime Especial",;				//Titulo
			"Regime Especial",;				//Titulo
			"Regime Especial",;				//Titulo
			"@!",;							//Picture
			'Pertence("12")',;				//VALID
			cUsadoOpc,;						//USADO
			'"2"',;							//RELACAO
			"",;							//F3
			1,;								//NIVEL
			cReservOpc,;					//RESERV
			"","","S","N","",;				//CHECK, TRIGGER, PROPRI, BROWSE, VISUAL
			"","","",; 						//CONTEXT, OBRIGAT, VLDUSER
			"1=Sim;2=Não","1=Sim;2=Não","1=Sim;2=Não",;	//CBOX, CBOX SPA, CBOX ENG
			"","","","","","S"})			//PICTVAR, WHEN, INIBRW, SXG, FOLDER, PYME 	

cOrdem := Soma1(cOrdem)                
aAdd(aSX3,{	"JAH",;							//Arquivo
			cOrdem,;						//Ordem
			"JAH_DIFER",;					//Campo
			"C",;							//Tipo
			1,;								//Tamanho
			0,;								//Decimal
			"Diferimento",;				  	//Titulo
			"Diferimento",;				 	//Titulo
			"Diferimento",;				   	//Titulo
			"Diferimento",;				    //Titulo
			"Diferimento",;				    //Titulo
			"Diferimento",;				    //Titulo
			"@!",;							//Picture
			'Pertence("12")',;				//VALID
			cUsadoOpc,;						//USADO
			'"2"',;							//RELACAO
			"",;							//F3
			1,;								//NIVEL
			cReservOpc,;					//RESERV
			"","","S","N","",;				//CHECK, TRIGGER, PROPRI, BROWSE, VISUAL
			"","","",; 						//CONTEXT, OBRIGAT, VLDUSER
			"1=Sim;2=Não","1=Sim;2=Não","1=Sim;2=Não",;	//CBOX, CBOX SPA, CBOX ENG
			"","","","","","S"})			//PICTVAR, WHEN, INIBRW, SXG, FOLDER, PYME

cOrdem := Soma1(cOrdem)               
aAdd(aSX3,{	"JAH",;							//Arquivo
			cOrdem,;						//Ordem
			"JAH_PERDIF",;					//Campo
			"C",;							//Tipo
			2,;							    //Tamanho
			0,;								//Decimal
			"Per. Dif.",;		   			//Titulo
			"Per. Dif.",;		    		//Titulo
			"Per. Dif.",;		    		//Titulo
			"Per. Dif.",;					//Titulo
			"Per. Dif.",;		    		//Titulo
			"Per. Dif.",;		 			//Titulo
			"@!",;							//Picture
			"",;							//VALID
			cUsadoOpc,;						//USADO
			"",;							//RELACAO
			"",;							//F3
			1,;								//NIVEL
			cReservOpc,;					//RESERV
			"","","S","N","",;				//CHECK, TRIGGER, PROPRI, BROWSE, VISUAL
			"","","",;						//CONTEXT, OBRIGAT, VLDUSER
			"","","",;						//CBOX, CBOX SPA, CBOX ENG
			"","","","","","S"})			//PICTVAR, WHEN, INIBRW, SXG, FOLDER, PYME 				
			
                                 
//Melhorias de tipo hora/aula por periodo letivo
SX3->(DBSetOrder(1))
SX3->( dbSeek("JAR") )
while SX3->( !eof() .and. Alltrim(X3_ARQUIVO) == "JAR" )
	cOrdem := SX3->X3_ORDEM
	SX3->( dbSkip() )
end

aAdd(aSX3,{ "JAR",;							 //Arquivo
    		"44",;							//Ordem
			"JAR_TIPHOR",;					//Campo
			"C",;							//Tipo
			1,;								//Tamanho
			0,;								//Decimal
			"Tipo de Hora",;				//Titulo
			"Tipo de Hora",;				//Titulo SPA
			"Tipo de Hora",;			    //Titulo ENG
			"Tipo Hora da Carga Horaria",;	//Descricao
			"Tipo Hora da Carga Horaria",;	//Descricao SPA
			"Tipo Hora da Carga Horaria",;	//Descricao ENG
			"",;							//Picture
			'A210VlTpHr()',;				//VALID
			cUsadoOpc,;						//USADO
			"",;							//RELACAO
			"",;							//F3
			1,;								//NIVEL
			cReservOpc,;					//RESERV
			"","N","","N","A",;				//CHECK, TRIGGER, PROPRI, BROWSE, VISUAL
			"R","","",;						//CONTEXT, OBRIGAT, VLDUSER
			"1=Aula;2=Relogio","","",;		//CBOX, CBOX SPA, CBOX ENG
		   	"","","","","","S"})			//PICTVAR, WHEN, INIBRW, SXG, FOLDER, PYME */

cOrdem := Soma1(cOrdem)
aAdd(aSX3,{ "JAR",;							//Arquivo
    		cOrdem,;						//Ordem
			"JAR_HRAULA",;					//Campo
			"N",;							//Tipo
			3,;								//Tamanho
			0,;								//Decimal
			"Qtd. Minutos",;				//Titulo
			"Qtd. Minutos",;				//Titulo SPA
			"Qtd. Minutos",;			    //Titulo ENG
			"Minutos equiv. hora aula",;	//Descricao
			"Minutos equiv. hora aula",;	//Descricao SPA
			"Minutos equiv. hora aula",;	//Descricao ENG
			"999",;							//Picture
			'M->JAR_HRAULA > 0',;			//VALID
			cUsadoOpc,;						//USADO
			"0",;							//RELACAO
			"",;							//F3
			1,;								//NIVEL
			cReservOpc,;					//RESERV
			"","N","","N","A",;				//CHECK, TRIGGER, PROPRI, BROWSE, VISUAL
			"R","","",;						//CONTEXT, OBRIGAT, VLDUSER
			"","","",;						//CBOX, CBOX SPA, CBOX ENG
		   	"","GdFieldGet('JAR_TIPHOR') == '1'","","","","S"})				//PICTVAR, WHEN, INIBRW, SXG, FOLDER, PYME */
           
   

//melhoria apontamneto de faltas por professor
SX3->(DBSetOrder(1))
SX3->( dbSeek("JCG") )
while SX3->( !eof() .and. Alltrim(X3_ARQUIVO) == "JCG" )
	cOrdem := SX3->X3_ORDEM
	SX3->( dbSkip() )
end
cOrdem := Soma1(cOrdem)
aAdd(aSX3,{	"JCG",;							//Arquivo
			cOrdem,;						//Ordem
			"JCG_MATPRF",;					//Campo
			"C",;							//Tipo
			6,;								//Tamanho
			0,;								//Decimal
			"Mat. Prof.",; 					//Titulo
			"Mat. Prof.",;					//Titulo SPA
			"Mat. Prof.",;	  		  		//Titulo ENG
			"Matricula do Professor",;		//Descricao
			"Matricula do Professor",;		//Descricao SPA
			"Matricula do Professor",;		//Descricao ENG
			"",;							//Picture
			"ExistCpo('SRA') .and. AC180VlPr(M->JCH_MATPRF)",;	//VALID
			Posicione( "SX3", 2, "JCH_CODAVA", "X3_USADO" ),;	//USADO
			"",;							//RELACAO
			"J2B",;							//F3
			1,;								//NIVEL
			Posicione( "SX3", 2, "JCH_CODAVA", "X3_RESERV" ),;	//RESERV
			"","","","S","A",;				//CHECK, TRIGGER, PROPRI, BROWSE, VISUAL
			"R","S","",;					//CONTEXT, OBRIGAT, VLDUSER
			"","","",;						//CBOX, CBOX SPA, CBOX ENG
			"","","","","","S"})			//PICTVAR, WHEN, INIBRW, SXG, FOLDER, PYME										

cOrdem := Soma1(cOrdem)
aAdd(aSX3,{	"JCG",;							//Arquivo
			cOrdem,;						//Ordem
			"JCG_ITEM",;					//Campo
			"C",;							//Tipo
			3 ,;							//Tamanho
			0,;								//Decimal
			"Aula",; 						//Titulo
			"Aula",;						//Titulo SPA
			"Aula",;		  		  		//Titulo ENG
			"Aula",;			  			//Descricao
			"Aula",;		   				//Descricao SPA
			"Aula",;			 			//Descricao ENG
			"@!",;							//Picture
			"A590ValDat()",;				//VALID
			cUsadoOpc,;						//USADO
			"",;							//RELACAO
			"",;							//F3
			1,;								//NIVEL
			cReservOpc,;					//RESERV
			"","","A","S","A",;				//CHECK, TRIGGER, PROPRI, BROWSE, VISUAL
			"R","","",;						//CONTEXT, OBRIGAT, VLDUSER
			"","","",;						//CBOX, CBOX SPA, CBOX ENG
			"","M->JCG_TIPO<>'3' .AND. M->JCG_TIPO<>'2' .AND. INCLUI","","","","S"})//PICTVAR, WHEN, INIBRW, SXG, FOLDER, PYME

SX3->(DBSetOrder(1))          
SX3->( dbSeek("JCH") )
while SX3->( !eof() .and. Alltrim(X3_ARQUIVO) == "JCH" )
	cOrdem := SX3->X3_ORDEM
	SX3->( dbSkip() )
end
cOrdem := Soma1(cOrdem)                   
	
aAdd(aSX3,{	"JCH",;							//Arquivo
			cOrdem,;						//Ordem
			"JCH_MATPRF",;					//Campo
			"C",;							//Tipo
			6,;								//Tamanho
			0,;								//Decimal
			"Mat. Prof.",; 					//Titulo
			"Mat. Prof.",;					//Titulo SPA
			"Mat. Prof.",;	  		  		//Titulo ENG
			"Matricula do Professor",;		//Descricao
			"Matricula do Professor",;		//Descricao SPA
			"Matricula do Professor",;		//Descricao ENG
			"",;							//Picture
			"ExistCpo('SRA') .and. AC180VlPr(M->JCH_MATPRF)",;	//VALID
			Posicione( "SX3", 2, "JCH_CODAVA", "X3_USADO" ),;	//USADO
			"",;							//RELACAO
			"J2B",;							//F3
			1,;								//NIVEL
			Posicione( "SX3", 2, "JCH_CODAVA", "X3_RESERV" ),;	//RESERV
			"","","","S","A",;				//CHECK, TRIGGER, PROPRI, BROWSE, VISUAL
			"R","S","",;					//CONTEXT, OBRIGAT, VLDUSER
			"","","",;						//CBOX, CBOX SPA, CBOX ENG
			"","","","","","S"})			//PICTVAR, WHEN, INIBRW, SXG, FOLDER, PYME										


cOrdem := Soma1(cOrdem)
aAdd(aSX3,{	"JCH",;							//Arquivo
			cOrdem,;						//Ordem
			"JCH_ITEM",;					//Campo
			"C",;							//Tipo
			3 ,;							//Tamanho
			0,;								//Decimal
			"Aula",; 						//Titulo
			"Aula",;						//Titulo SPA
			"Aula",;		  		  		//Titulo ENG
			"Aula",;			  			//Descricao
			"Aula",;		   				//Descricao SPA
			"Aula",;			 			//Descricao ENG
			"@!",;							//Picture
			"",;							//VALID
			cUsadoNao,;						//USADO
			"",;							//RELACAO
			"",;							//F3
			1,;								//NIVEL
			cReservNao,;					//RESERV
			"","","V","S","V",;				//CHECK, TRIGGER, PROPRI, BROWSE, VISUAL
			"R","S","",;			   		//CONTEXT, OBRIGAT, VLDUSER
			"","","",;						//CBOX, CBOX SPA, CBOX ENG
			"","M->JCG_TIPO == '1'","","","","S"})//PICTVAR, WHEN, INIBRW, SXG, FOLDER, PYME
                      
SX3->(DBSetOrder(1))
SX3->( dbSeek("JCW") )
while SX3->( !eof() .and. Alltrim(X3_ARQUIVO) == "JCW" )
	cOrdem := SX3->X3_ORDEM
	SX3->( dbSkip() )
end  
cOrdem := Soma1(cOrdem)
aAdd(aSX3,{	"JCW",;							//Arquivo
			cOrdem,;						//Ordem
			"JCW_MATPRF",;					//Campo
			"C",;							//Tipo
			6,;								//Tamanho
			0,;								//Decimal
			"Mat. Prof.",; 					//Titulo
			"Mat. Prof.",;					//Titulo SPA
			"Mat. Prof.",;	  		  		//Titulo ENG
			"Matricula do Professor",;		//Descricao
			"Matricula do Professor",;		//Descricao SPA
			"Matricula do Professor",;		//Descricao ENG
			"",;							//Picture
			"",;							//VALID
			cUsadoOpc,;						//USADO
			"",;							//RELACAO
			"",;							//F3
			1,;								//NIVEL
			cReservOpc,;					//RESERV
			"","","V","N","V",;				//CHECK, TRIGGER, PROPRI, BROWSE, VISUAL
			"R","S","",;					//CONTEXT, OBRIGAT, VLDUSER
			"","","",;						//CBOX, CBOX SPA, CBOX ENG
			"","",;							//PICTVAR, WHEN
			"","","","S"})					//INIBRW, SXG, FOLDER, PYME

cOrdem := Soma1(cOrdem)
aAdd(aSX3,{	"JCW",;							//Arquivo
			cOrdem,;						//Ordem
			"JCW_ITEM",;					//Campo
			"C",;							//Tipo
			3 ,;							//Tamanho
			0,;								//Decimal
			"Aula",; 						//Titulo
			"Aula",;						//Titulo SPA
			"Aula",;		  		  		//Titulo ENG
			"Aula",;			  			//Descricao
			"Aula",;		   				//Descricao SPA
			"Aula",;			 			//Descricao ENG
			"@!",;							//Picture
			"",;							//VALID
			cUsadoOpc,;						//USADO
			"",;							//RELACAO
			"",;							//F3
			1,;								//NIVEL
			cReservOpc,;					//RESERV
			"","","V","N","V",;				//CHECK, TRIGGER, PROPRI, BROWSE, VISUAL
			"R","S","",;					//CONTEXT, OBRIGAT, VLDUSER
			"","","",;						//CBOX, CBOX SPA, CBOX ENG
			"","",;							//PICTVAR, WHEN
			"","","","S"})					//INIBRW, SXG, FOLDER, PYME
			
aAdd(aSX3,{	"JCW",;							//Arquivo
			"14",;							//Ordem
			"JCW_SUBTUR",;					//Campo
			"C",;							//Tipo
			4,;								//Tamanho
			0,;								//Decimal
			"Sub-Turma",;			    	//Titulo
			"Sub-Turma",;			    	//Titulo
			"Sub-Turma",;			    	//Titulo
			"Sub-Turma",;			    	//Titulo
			"Sub-Turma",;			    	//Titulo
			"Sub-Turma",;			    	//Titulo
			"@!",;							//Picture
			"",;							//VALID
			cUsadoNao,;						//USADO
			"",;							//RELACAO
			"",;							//F3
			1,;								//NIVEL
			cReservNao,;					//RESERV
			"","","","N","V",;				//CHECK, TRIGGER, PROPRI, BROWSE, VISUAL
			"R","","",;						//CONTEXT, OBRIGAT, VLDUSER
			"","","",;						//CBOX, CBOX SPA, CBOX ENG
			"","","","","","S"})			//PICTVAR, WHEN, INIBRW, SXG, FOLDER, PYME
			
// fim melhoria apontamento por professor
                            
     
//melhoria subturmas 
SX3->(DBSetOrder(1))
SX3->( dbSeek("JC7") )
while SX3->( !eof() .and. Alltrim(X3_ARQUIVO) == "JC7" )
	cOrdem := SX3->X3_ORDEM
	SX3->( dbSkip() )
end  
aAdd(aSX3,{	"JC7",;							//Arquivo
			"45",;							//Ordem
			"JC7_SUBTUR",;					//Campo
			"C",;							//Tipo
			4,;								//Tamanho
			0,;								//Decimal
			"Sub-Turma",;			    	//Titulo
			"Sub-Turma",;			    	//Titulo
			"Sub-Turma",;			    	//Titulo
			"Sub-Turma",;			    	//Titulo
			"Sub-Turma",;			    	//Titulo
			"Sub-Turma",;			    	//Titulo
			"@!",;							//Picture
			"",;							//VALID
			cUsadoNao,;						//USADO
			"",;							//RELACAO
			"",;							//F3
			1,;								//NIVEL
			cReservNao,;					//RESERV
			"","","","N","V",;				//CHECK, TRIGGER, PROPRI, BROWSE, VISUAL
			"R","","",;						//CONTEXT, OBRIGAT, VLDUSER
			"","","",;						//CBOX, CBOX SPA, CBOX ENG
			"","","","","","S"})			//PICTVAR, WHEN, INIBRW, SXG, FOLDER, PYME

cOrdem := Soma1(cOrdem)                             
aAdd(aSX3,{	"JC7",;							//Arquivo
			cOrdem,;						//Ordem
			"JC7_AULA",;					//Campo
			"C",;							//Tipo
			3,;								//Tamanho
			0,;								//Decimal
			"AULA",;					    //Titulo
			"AULA",;					    //Titulo
			"AULA",;					    //Titulo
			"AULA",;					    //Titulo
			"AULA",;					    //Titulo
			"AULA",;					    //Titulo
			"",;							//Picture
			"",;   							//VALID
			cUsadoOpc,;						//USADO
			"",;   							//RELACAO
			"",;							//F3
			1,;								//NIVEL
			cReservOpc,;					//RESERV
			"","","S","S","",;				//CHECK, TRIGGER, PROPRI, BROWSE, VISUAL
			"","","",;						//CONTEXT, OBRIGAT, VLDUSER
			"","","",;						//CBOX, CBOX SPA, CBOX ENG
			"","","","","1","S"})			//PICTVAR, WHEN, INIBRW, SXG, FOLDER, PYME 

SX3->(DBSetOrder(1))
SX3->( dbSeek("JD2") )
while SX3->( !eof() .and. Alltrim(X3_ARQUIVO) == "JD2" )
	cOrdem := SX3->X3_ORDEM
	SX3->( dbSkip() )
end  
cOrdem := Soma1(cOrdem)
aAdd(aSX3,{	"JD2",;							//Arquivo
			cOrdem,;						//Ordem
			"JD2_SUBTUR",;					//Campo
			"C",;							//Tipo
			4,;								//Tamanho
			0,;								//Decimal
			"Sub-Turma",;			    	//Titulo
			"Sub-Turma",;			    	//Titulo
			"Sub-Turma",;			    	//Titulo
			"Sub-Turma",;			    	//Titulo
			"Sub-Turma",;			    	//Titulo
			"Sub-Turma",;			    	//Titulo
			"@!",;							//Picture
			"AC180AAltGD(.F., .F., .T.)",;	//VALID
			cUsadoOpc,;						//USADO
			"",;							//RELACAO
			"",;							//F3
			1,;								//NIVEL
			cReservOpc,;					//RESERV
			"","","","N","A",;				//CHECK, TRIGGER, PROPRI, BROWSE, VISUAL
			"R","","",;						//CONTEXT, OBRIGAT, VLDUSER
			"","","",;						//CBOX, CBOX SPA, CBOX ENG
			"","","","","","S"})			//PICTVAR, WHEN, INIBRW, SXG, FOLDER, PYME
           
// fim melhoria subturma
//melhoria grade de aulas diaria
cOrdem := Soma1(cOrdem)
aAdd(aSX3,{	"JD2",;							//Arquivo
			cOrdem,;						//Ordem
			"JD2_ITALT",;					//Campo
			"C",;							//Tipo
			1,;								//Tamanho
			0,;								//Decimal
			"Item Alterado",;			   	//Titulo
			"Item Alterado",;			   	//Titulo
			"Item Alterado",;			   	//Titulo
			"Item Alterado",;			   	//Titulo
			"Item Alterado",;			   	//Titulo
			"Item Alterado",;			   	//Titulo
			"",;							//Picture
			''  ,;							//VALID
			cUsadoOpc,;						//USADO
			'"2"',;							//RELACAO
			"",;							//F3
			1,;								//NIVEL
			cReservOpc,;					//RESERV
			"","","","N","V",;				//CHECK, TRIGGER, PROPRI, BROWSE, VISUAL
			"V","","",;						//CONTEXT, OBRIGAT, VLDUSER
			"1=Sim;2=Não","1=Sim;2=Não","1=Sim;2=Não",;		//CBOX, CBOX SPA, CBOX ENG
			"",".F.","","","","S"})			//PICTVAR, WHEN, INIBRW, SXG, FOLDER, PYME

//melhoria digitacao de historico
SX3->(DBSetOrder(1))
SX3->( dbSeek("JD1") )
while SX3->( !eof() .and. Alltrim(X3_ARQUIVO) == "JD1" )
	cOrdem := SX3->X3_ORDEM
	SX3->( dbSkip() )
end
cOrdem := Soma1(cOrdem) 
aAdd(aSX3,{	"JD1",;								//Arquivo
			cOrdem,;							//Ordem
			"JD1_NUMRA",;						//Campo
			"C",;								//Tipo
			15,;									//Tamanho
			0,;									//Decimal
			"RA do aluno",;			    		//Titulo
			"RA do aluno",;			    		//Titulo
			"RA do aluno",;			    		//Titulo
			"RA do aluno",;			    		//Titulo
			"RA do aluno",;			    		//Titulo
			"RA do aluno",;			    		//Titulo
			"",;								//Picture
			"",;								//VALID
			cUsadoOpc,;							//USADO
			"",;								//RELACAO
			"",;								//F3
			1,;									//NIVEL
			cReservOpc,;						//RESERV
			"","","","S","",;					//CHECK, TRIGGER, PROPRI, BROWSE, VISUAL
			"","","",;							//CONTEXT, OBRIGAT, VLDUSER
			"","","",;							//CBOX, CBOX SPA, CBOX ENG
			"","","","","","S"})				//PICTVAR, WHEN, INIBRW, SXG, FOLDER, PYME

cOrdem := Soma1(cOrdem)
aAdd(aSX3,{	"JD1",;							//Arquivo
			cOrdem,;							//Ordem
			"JD1_TOTFAL",;					//Campo
			"N",;							//Tipo
			3,;								//Tamanho
			0,;								//Decimal
			"Tot.Faltas",;			    	//Titulo
			"Tot.Faltas",;			    	//Titulo
			"Tot.Faltas",;			    	//Titulo
			"Tot.Faltas",;			    	//Titulo
			"Tot.Faltas",;			    	//Titulo
			"Tot.Faltas",;			    	//Titulo
			"",;							//Picture
			"",;							//VALID
			cUsadoOpc,;						//USADO
			"",;							//RELACAO
			"",;							//F3
			1,;								//NIVEL
			cReservOpc,;					//RESERV
			"","","","S","",;				//CHECK, TRIGGER, PROPRI, BROWSE, VISUAL
			"","","",;						//CONTEXT, OBRIGAT, VLDUSER
			"","","",;						//CBOX, CBOX SPA, CBOX ENG
			"","","","","","S"})			//PICTVAR, WHEN, INIBRW, SXG, FOLDER, PYME

cOrdem := Soma1(cOrdem)                  
aAdd(aSX3,{	"JD1",;								//Arquivo
			cOrdem,;							//Ordem
			"JD1_SITUAC",;						//Campo
			"C",;								//Tipo
			1,;									//Tamanho
			0,;									//Decimal
			"Situacao",;			    		//Titulo
			"Situacao",;			    		//Titulo
			"Situacao",;			    		//Titulo
			"Situacao",;			    		//Titulo
			"Situacao",;			    		//Titulo
			"Situacao",;			    		//Titulo
			"",;								//Picture
			"",;								//VALID
			cUsadoOpc,;							//USADO
			"",;								//RELACAO
			"",;								//F3
			1,;									//NIVEL
			cReservOpc,;						//RESERV
			"","","","S","",;					//CHECK, TRIGGER, PROPRI, BROWSE, VISUAL
			"","","",;							//CONTEXT, OBRIGAT, VLDUSER
			cCBoxSit,cCBoxSit,cCBoxSit,;		//CBOX, CBOX SPA, CBOX ENG
			"","","","","","S"})				//PICTVAR, WHEN, INIBRW, SXG, FOLDER, PYME

cOrdem := Soma1(cOrdem)  
aAdd(aSX3,{	"JD1",;								//Arquivo
			cOrdem,;							//Ordem
			"JD1_ITEM",;						//Campo
			"C",;								//Tipo
			2,;									//Tamanho
			0,;									//Decimal
			"Item",;				    		//Titulo
			"Item",;				    		//Titulo
			"Item",;				    		//Titulo
			"Item",;				    		//Titulo
			"Item",;				    		//Titulo
			"Item",;				    		//Titulo
			"",;								//Picture
			"",;								//VALID
			cUsadoOpc,;							//USADO
			"",;								//RELACAO
			"",;								//F3
			1,;									//NIVEL
			cReservOpc,;						//RESERV
			"","","","S","",;					//CHECK, TRIGGER, PROPRI, BROWSE, VISUAL
			"","","",;							//CONTEXT, OBRIGAT, VLDUSER
			"","","",;							//CBOX, CBOX SPA, CBOX ENG
			"","","","","","S"})				//PICTVAR, WHEN, INIBRW, SXG, FOLDER, PYME

cOrdem := Soma1(cOrdem) 
aAdd(aSX3,{	"JD1",;								//Arquivo
			cOrdem,;							//Ordem
			"JD1_ANOMED",;						//Campo
			"C",;								//Tipo
			4,;									//Tamanho
			0,;									//Decimal
			"Ano Média",;				   		//Titulo
			"Ano Média",;				   		//Titulo
			"Ano Média",;				   		//Titulo
			"Ano da Média adquirida",;	   		//Titulo
			"Ano da Média adquirida",;	   		//Titulo
			"Ano da Média adquirida",;	   		//Titulo
			"",;								//Picture
			"",;								//VALID
			cUsadoOpc,;							//USADO
			"",;								//RELACAO
			"",;								//F3
			1,;									//NIVEL
			cReservOpc,;						//RESERV
			"","","","S","",;					//CHECK, TRIGGER, PROPRI, BROWSE, VISUAL
			"","","",;							//CONTEXT, OBRIGAT, VLDUSER
			"","","",;							//CBOX, CBOX SPA, CBOX ENG
			"","","","","","S"})				//PICTVAR, WHEN, INIBRW, SXG, FOLDER, PYME

cOrdem := Soma1(cOrdem) 
aAdd(aSX3,{	"JD1",;								//Arquivo
			cOrdem,;							//Ordem
			"JD1_CODINS",;						//Campo
			"C",;								//Tipo
			6,;									//Tamanho
			0,;									//Decimal
			"Cod. Instit",;				   		//Titulo
			"Cod. Instit",;				   		//Titulo
			"Cod. Instit",;				   		//Titulo
			"Codigo da Ies Anterior",;	   		//Titulo
			"Codigo da Ies Anterior",;	   		//Titulo
			"Codigo da Ies Anterior",;	   		//Titulo
			"",;								//Picture
			"",;								//VALID
			cUsadoOpc,;							//USADO
			"",;								//RELACAO
			"",;								//F3
			1,;									//NIVEL
			cReservOpc,;						//RESERV
			"","","","S","",;					//CHECK, TRIGGER, PROPRI, BROWSE, VISUAL
			"","","",;							//CONTEXT, OBRIGAT, VLDUSER
			"","","",;							//CBOX, CBOX SPA, CBOX ENG
			"","","","","","S"})				//PICTVAR, WHEN, INIBRW, SXG, FOLDER, PYME

cOrdem := Soma1(cOrdem)
aAdd(aSX3,{	"JD1",;								//Arquivo
			cOrdem,;							//Ordem
			"JD1_ANOINS",;						//Campo
			"C",;								//Tipo
			20,;								//Tamanho
			0,;									//Decimal
			"Per.Conclus.",;			   		//Titulo
			"Per.Conclus.",;			   		//Titulo
			"Per.Conclus.",;			   		//Titulo
			"Periodo de Conclusào",;	   		//Titulo
			"Periodo de Conclusào",;	   		//Titulo
			"Periodo de Conclusào",;	   		//Titulo
			"",;								//Picture
			"",;								//VALID
			cUsadoOpc,;							//USADO
			"",;								//RELACAO
			"",;								//F3
			1,;									//NIVEL
			cReservOpc,;						//RESERV
			"","","","S","",;					//CHECK, TRIGGER, PROPRI, BROWSE, VISUAL
			"","","",;							//CONTEXT, OBRIGAT, VLDUSER
			"","","",;							//CBOX, CBOX SPA, CBOX ENG
			"","","","","","S"})				//PICTVAR, WHEN, INIBRW, SXG, FOLDER, PYME

cOrdem := Soma1(cOrdem)			
aAdd(aSX3,{	"JD1",;								//Arquivo
			cOrdem,;							//Ordem
			"JD1_TIPCUR",;						//Campo
			"C",;								//Tipo
			3,;	    							//Tamanho
			0,;									//Decimal
			"Tipo Curso",;				   		//Titulo
			"Tipo Curso",;				   		//Titulo
			"Tipo Curso",;				   		//Titulo
			"Tipo Curso",;				   		//Titulo
			"Tipo Curso",;				   		//Titulo
			"Tipo Curso",;				   		//Titulo
			"",;								//Picture
			"ExistCpo('SX5','FC'+JD1->JD1_TIPCUR)",;								//VALID
			cUsadoOpc,;							//USADO
			"",;								//RELACAO
			"",;								//F3
			1,;									//NIVEL
			cReservOpc,;						//RESERV
			"","","","S","",;					//CHECK, TRIGGER, PROPRI, BROWSE, VISUAL
			"","","",;							//CONTEXT, OBRIGAT, VLDUSER
			"","","",;							//CBOX, CBOX SPA, CBOX ENG
			"","","","","","S"})				//PICTVAR, WHEN, INIBRW, SXG, FOLDER, PYME

//MELHORIA NOTA FISCAL
SX3->(DBSetOrder(1))
SX3->( dbSeek("JJ1") )
while SX3->( !eof() .and. Alltrim(X3_ARQUIVO) == "JJ1" )
	cOrdem := SX3->X3_ORDEM
	SX3->( dbSkip() )
end                

aAdd(aSX3,{	"JJ1",;								//Arquivo
			"02",;								//Ordem
			"JJ1_NUMPRO",;						//Campo
			"C",;								//Tipo
			10,;								//Tamanho
			0,;									//Decimal
			"Num Proc.",;					    //Titulo
			"Num Proc.",;					    //Titulo
			"Num Proc.",;					    //Titulo
			"Num Proc.",;					    //Titulo
			"Num Proc.",;					    //Titulo
			"Num Proc.",;					    //Titulo
			"@!",;								//Picture
			'ExistChav("JJ1",M->JJ1_NUMPRO) .and. FreeForUse("JJ1",M->JJ1_NUMPRO)',;	//VALID
			cUsadoOpc,;							//USADO
			'GetSXENum("JJ1","JJ1_NUMPRO")',;	//RELACAO
			"JHO",;								//F3
			1,;									//NIVEL
			cReservOpc,;						//RESERV
			"","","S","S","",;					//CHECK, TRIGGER, PROPRI, BROWSE, VISUAL
			"","","",;							//CONTEXT, OBRIGAT, VLDUSER
			"","","",;							//CBOX, CBOX SPA, CBOX ENG
			"","","","","1","S"})				//PICTVAR, WHEN, INIBRW, SXG, FOLDER, PYME 

aAdd(aSX3,{	"JJ1",;								//Arquivo
			"04",;								//Ordem
			"JJ1_STATUS",;						//Campo
			"C",;								//Tipo
			1,;									//Tamanho
			0,;									//Decimal
			"Status",;					    	//Titulo
			"Status",;					    	//Titulo
			"Status",;					    	//Titulo
			"Status",;					    	//Titulo
			"Status",;					    	//Titulo
			"Status",;					    	//Titulo
			"",;								//Picture
			''  ,;								//VALID
			cUsadoOpc,;							//USADO
			"1",;								//RELACAO
			"",;								//F3
			1,;									//NIVEL
			cReservOpc,;						//RESERV
			"","","S","N","",;					//CHECK, TRIGGER, PROPRI, BROWSE, VISUAL
			"","","",;							//CONTEXT, OBRIGAT, VLDUSER
			"1=Simulacao Gerada;2=NF Gerada;3=Diferimento","1=Simulacao Gerada;2=NF Gerada;3=Diferimento","1=Simulacao Gerada;2=NF Gerada;3=Diferimento",;							//CBOX, CBOX SPA, CBOX ENG
			"","","","","","S"})				//PICTVAR, WHEN, INIBRW, SXG, FOLDER, PYME

cOrdem := Soma1(cOrdem)  
aAdd(aSX3,{	"JJ1",;							//Arquivo
			cOrdem,;						//Ordem
			"JJ1_LOTE",;					//Campo
			"C",;							//Tipo
			30,;							//Tamanho
			0,;								//Decimal
			"Lote do processo",; 			//Titulo
			"Lote do processo",; 			//Titulo
			"Lote do processo",; 			//Titulo
			"Lote do processo",; 			//Titulo
			"Lote do processo",; 			//Titulo
			"Lote do processo",; 			//Titulo
			"",;							//Picture
			"",;							//VALID
			cUsadoOpc,;						//USADO
			"",;							//RELACAO
			"",;							//F3
			1,;								//NIVEL
			cReservOpc,;					//RESERV
			"","","","S","V",;				//CHECK, TRIGGER, PROPRI, BROWSE, VISUAL
			"","","",;						//CONTEXT, OBRIGAT, VLDUSER
			"","","",;						//CBOX, CBOX SPA, CBOX ENG
			"","","","","1","S"})			//PICTVAR, WHEN, INIBRW, SXG, FOLDER, PYME
                         


//Busca o tamanho do campo E1_NRDOC
SX3->(DBSetOrder(1))
SX3->( dbSeek("JJ2") )
while SX3->( !eof() .and. Alltrim(X3_ARQUIVO) == "JJ2" )
	cOrdem := SX3->X3_ORDEM
	SX3->( dbSkip() )
end 
cOrdem := Soma1(cOrdem)  

nTam := TamSx3("E1_NRDOC")[1]

aAdd(aSX3,{	"JJ2",;		   					//Arquivo
			cOrdem,;						//Ordem
			"JJ2_CURSO",;					//Campo
			"C",;							//Tipo
			nTam,;							//Tamanho
			0,;								//Decimal
			"Curso",; 				   		//Titulo
			"Curso",; 						//Titulo
			"Curso",; 						//Titulo
			"Curso",; 						//Titulo
			"Curso",; 						//Titulo
			"Curso",; 						//Titulo
			"",;							//Picture
			"",;							//VALID
			cUsadoOpc,;						//USADO
			"",;							//RELACAO
			"",;							//F3
			1,;								//NIVEL
			cReservOpc,;					//RESERV
			"","","","S","V",;				//CHECK, TRIGGER, PROPRI, BROWSE, VISUAL
			"","","",;						//CONTEXT, OBRIGAT, VLDUSER
			"","","",;						//CBOX, CBOX SPA, CBOX ENG
			"","","","","1","S"})			//PICTVAR, WHEN, INIBRW, SXG, FOLDER, PYME

cOrdem := Soma1(cOrdem)                                
aAdd(aSX3,{	"JJ2",;							//Arquivo
			cOrdem,;						//Ordem
			"JJ2_CLIENT",;					//Campo
			"C",;							//Tipo
			TamSX3("E1_CLIENTE")[1],;		//Tamanho
			0,;								//Decimal
			"CLiente",; 				 	//Titulo
			"Cliente",;	 				   	//Titulo
			"Cliente",; 				  	//Titulo
			"Cliente",; 					//Titulo
			"Cliente",; 				 	//Titulo
			"Cliente",; 					//Titulo
			"",;							//Picture
			"",;							//VALID
			cUsadoOpc,;						//USADO
			"",;							//RELACAO
			"",;							//F3
			1,;								//NIVEL
			cReservOpc,;					//RESERV
			"","","","S","V",;				//CHECK, TRIGGER, PROPRI, BROWSE, VISUAL
			"","","",;						//CONTEXT, OBRIGAT, VLDUSER
			"","","",;						//CBOX, CBOX SPA, CBOX ENG
			"","","","","1","S"})			//PICTVAR, WHEN, INIBRW, SXG, FOLDER, PYME

cOrdem := Soma1(cOrdem)             
aAdd(aSX3,{	"JJ2",;							//Arquivo
			cOrdem,;						//Ordem
			"JJ2_OBSERV",;					//Campo
			"C",;							//Tipo
			30,;							//Tamanho
			0,;								//Decimal
			"Observação",;					//Titulo
			"Observação",;					//Titulo
			"Observação",;					//Titulo
			"Observação",;					//Titulo
			"Observação",;					//Titulo
			"Observação",;					//Titulo
			"",;							//Picture
			"",;							//VALID
			cUsadoOpc,;						//USADO
			"",;							//RELACAO
			"",;							//F3
			1,;								//NIVEL
			cReservOpc,;					//RESERV
			"","","S","S","V",;				//CHECK, TRIGGER, PROPRI, BROWSE, VISUAL
			"","","",;						//CONTEXT, OBRIGAT, VLDUSER
			"","","",;						//CBOX, CBOX SPA, CBOX ENG
			"","","","","1","S"})			//PICTVAR, WHEN, INIBRW, SXG, FOLDER, PYME  

cOrdem := Soma1(cOrdem)          
aAdd(aSX3,{	"JJ2",;							//Arquivo
			cOrdem,;						//Ordem
			"JJ2_DTFAT",;					//Campo
			"D",;							//Tipo
			8,;								//Tamanho
			0,;								//Decimal
			"Faturamento",;					//Titulo
			"Faturamento",;					//Titulo
			"Faturamento",;					//Titulo
			"Faturamento",;					//Titulo
			"Faturamento",;					//Titulo
			"Faturamento",;					//Titulo
			"",;							//Picture
			"",;							//VALID
			cUsadoOpc,;						//USADO
			"",;							//RELACAO
			"",;							//F3
			1,;								//NIVEL
			cReservOpc,;					//RESERV
			"","","","S","V",;				//CHECK, TRIGGER, PROPRI, BROWSE, VISUAL
			"","","",;						//CONTEXT, OBRIGAT, VLDUSER
			"","","",;						//CBOX, CBOX SPA, CBOX ENG
			"","","","","1","S"})			//PICTVAR, WHEN, INIBRW, SXG, FOLDER, PYME 

cOrdem := Soma1(cOrdem) 			
aAdd(aSX3,{	"JJ2",;							//Arquivo
			cOrdem,;						//Ordem
			"JJ2_UNIDAD",;					//Campo
			"C",;							//Tipo
			TamSX3("JAH_UNIDAD")[1],;		//Tamanho
			0,;								//Decimal
			"Unidade",; 				 	//Titulo
			"Unidade",;	 				   	//Titulo
			"Unidade",; 				  	//Titulo
			"Unidade",; 					//Titulo
			"Unidade",; 				 	//Titulo
			"Unidade",; 					//Titulo
			"",;							//Picture
			"",;							//VALID
			cUsadoOpc,;						//USADO
			"",;							//RELACAO
			"",;							//F3
			1,;								//NIVEL
			cReservOpc,;					//RESERV
			"","","","S","V",;				//CHECK, TRIGGER, PROPRI, BROWSE, VISUAL
			"","","",;						//CONTEXT, OBRIGAT, VLDUSER
			"","","",;						//CBOX, CBOX SPA, CBOX ENG
			"","","","","1","S"})			//PICTVAR, WHEN, INIBRW, SXG, FOLDER, PYME 
			
cOrdem := Soma1(cOrdem) 			
aAdd(aSX3,{	"JJ2",;							//Arquivo
			cOrdem,;						//Ordem
			"JJ2_LOTE",;					//Campo
			"C",;							//Tipo
			30,;							//Tamanho
			0,;								//Decimal
			"Lote do processo",; 			//Titulo
			"Lote do processo",; 			//Titulo
			"Lote do processo",; 			//Titulo
			"Lote do processo",; 			//Titulo
			"Lote do processo",; 			//Titulo
			"Lote do processo",; 			//Titulo
			"",;							//Picture
			"",;							//VALID
			cUsadoOpc,;						//USADO
			"",;							//RELACAO
			"",;							//F3
			1,;								//NIVEL
			cReservOpc,;					//RESERV
			"","","","S","V",;				//CHECK, TRIGGER, PROPRI, BROWSE, VISUAL
			"","","",;						//CONTEXT, OBRIGAT, VLDUSER
			"","","",;						//CBOX, CBOX SPA, CBOX ENG
			"","","","","1","S"})			//PICTVAR, WHEN, INIBRW, SXG, FOLDER, PYME 
               
cOrdem := Soma1(cOrdem)
aAdd(aSX3,{	"JJ2",;							//Arquivo
			cOrdem,;						//Ordem
			"JJ2_AGRUP",;					//Campo
			"C",;							//Tipo
			1,;							    //Tamanho
			0,;								//Decimal
			"Tipo de agrupamento",; 		//Titulo
			"Tipo de agrupamento",; 		//Titulo
			"Tipo de agrupamento",; 		//Titulo
			"Tipo de agrupamento",; 		//Titulo
			"Tipo de agrupamento",; 		//Titulo
			"Tipo de agrupamento",; 		//Titulo
			"",;							//Picture
			"",;							//VALID
			cUsadoOpc,;						//USADO
			"",;							//RELACAO
			"",;							//F3
			1,;								//NIVEL
			cReservOpc,;					//RESERV
			"","","","S","V",;				//CHECK, TRIGGER, PROPRI, BROWSE, VISUAL
			"","","",;						//CONTEXT, OBRIGAT, VLDUSER
			"","","",;						//CBOX, CBOX SPA, CBOX ENG
			"","","","","1","S"})			//PICTVAR, WHEN, INIBRW, SXG, FOLDER, PYME

cOrdem := Soma1(cOrdem)               
aAdd(aSX3,{	"JJ2",;							//Arquivo
			cOrdem,;						//Ordem
			"JJ2_TIPFIL",;					//Campo
			"C",;							//Tipo
			3,;							    //Tamanho
			0,;								//Decimal
			"Tipo do Filtro",; 				//Titulo
			"Tipo do Filtro",; 			 	//Titulo
			"Tipo do Filtro",; 			 	//Titulo
			"Tipo do Filtro",; 			 	//Titulo
			"Tipo do Filtro",; 			  	//Titulo
			"Tipo do Filtro",; 			  	//Titulo
			"",;							//Picture
			"",;							//VALID
			cUsadoOpc,;						//USADO
			"",;							//RELACAO
			"",;							//F3
			1,;								//NIVEL
			cReservOpc,;					//RESERV
			"","","","S","V",;				//CHECK, TRIGGER, PROPRI, BROWSE, VISUAL
			"","","",;						//CONTEXT, OBRIGAT, VLDUSER
			"","","",;						//CBOX, CBOX SPA, CBOX ENG
			"","","","","1","S"})			//PICTVAR, WHEN, INIBRW, SXG, FOLDER, PYME  
			
cOrdem := Soma1(cOrdem)			
aAdd(aSX3,{	"JJ2",;							//Arquivo
			cOrdem,;						//Ordem
			"JJ2_STATUS",;					//Campo
			"C",;							//Tipo
			1,;								//Tamanho
			0,;								//Decimal
			"Status",;					    //Titulo
			"Status",;					    //Titulo
			"Status",;					    //Titulo
			"Status",;					    //Titulo
			"Status",;					    //Titulo
			"Status",;					    //Titulo
			"",;							//Picture
			''  ,;							//VALID
			cUsadoOpc,;						//USADO
			"1",;							//RELACAO
			"",;							//F3
			1,;								//NIVEL
			cReservOpc,;					//RESERV
			"","","S","N","",;				//CHECK, TRIGGER, PROPRI, BROWSE, VISUAL
			"","","",;						//CONTEXT, OBRIGAT, VLDUSER
			"1=Ativo;2=Cancelado","1=Ativo;2=Cancelado","1=Ativo;2=Cancelado",;		//CBOX, CBOX SPA, CBOX ENG
			"","","","","","S"})			//PICTVAR, WHEN, INIBRW, SXG, FOLDER, PYME

aAdd(aSX3,{	"JJ2",;								//Arquivo
			"07",;								//Ordem
			"JJ2_VALOR",;						//Campo
			"N",;								//Tipo
			14,;								//Tamanho
			2,;									//Decimal
			"Valor",;					    	//Titulo
			"Valor",;					    	//Titulo
			"Valor",;					    	//Titulo
			"Valor",;					    	//Titulo
			"Valor",;					    	//Titulo
			"Valor",;					    	//Titulo
			"@E 999,999,999.99",;				//Picture
			"",;								//VALID
			cUsadoOpc,;							//USADO
			"",;								//RELACAO
			"",;								//F3
			1,;									//NIVEL
			cReservOpc,;						//RESERV
			"","","","S","V",;					//CHECK, TRIGGER, PROPRI, BROWSE, VISUAL
			"","","",;							//CONTEXT, OBRIGAT, VLDUSER
			"","","",;							//CBOX, CBOX SPA, CBOX ENG
			"","","","","1","S"})				//PICTVAR, WHEN, INIBRW, SXG, FOLDER, PYME
			
aAdd(aSX3,{	"JJ2",;								//Arquivo
			"23",;								//Ordem
			"JJ2_ATIVO",;						//Campo
			"C",;								//Tipo
			1,;									//Tamanho
			0,;									//Decimal
			"Status",;					    	//Titulo
			"Status",;					    	//Titulo
			"Status",;					    	//Titulo
			"Status",;					    	//Titulo
			"Status",;					    	//Titulo
			"Status",;					    	//Titulo
			"",;								//Picture
			''  ,;								//VALID
			cUsadoOpc,;							//USADO
			"1",;								//RELACAO
			"",;								//F3
			1,;									//NIVEL
			cReservOpc,;						//RESERV
			"","","S","N","",;					//CHECK, TRIGGER, PROPRI, BROWSE, VISUAL
			"","","",;							//CONTEXT, OBRIGAT, VLDUSER
			"1=Sim;2=Não","1=Sim;2=Não","1=Sim;2=Não",;		//CBOX, CBOX SPA, CBOX ENG
			"","","","","","S"})				//PICTVAR, WHEN, INIBRW, SXG, FOLDER, PYME
			
AAdd(aSX3,{"JJ2",;
			"24",;
			"JJ2_DEDUC"	,;
			"N",;
			14,;
			2,;
			"Vlr. Deducao",;
			"Vlr. Deducao",;
			"Vlr. Deducao",;
			"Valor de Deducao/Desconto",;
			"Valor de Deducao/Desconto",;
			"Valor de Deducao/Desconto",;
			"@E 999,999,999.99 ",;
			'',;
			cUsadoNao,;
			'',;
			" ",;
			1,;
			cReservNao,;
			" "," ","S","N",;
			" "," "," "," "," "," "," "," "," "," "," "," ","S" })

aAdd(aSX3,{	"JJ3",;								//Arquivo
			"04",;								//Ordem
			"JJ3_CONTEU",;						//Campo
			"C",;								//Tipo
			30,;								//Tamanho
			0,;									//Decimal
			"Conteudo",;					    //Titulo
			"Conteudo",;					    //Titulo
			"Conteudo",;					    //Titulo
			"Conteudo",;					    //Titulo
			"Conteudo",;					    //Titulo
			"Conteudo",;					    //Titulo
			"",;								//Picture
			"",;				   				//VALID
			cUsadoOpc,;							//USADO
			"",;								//RELACAO
			"",;								//F3
			1,;									//NIVEL
			cReservOpc,;						//RESERV
			"","","S","S","",;					//CHECK, TRIGGER, PROPRI, BROWSE, VISUAL
			"","","",;							//CONTEXT, OBRIGAT, VLDUSER
			"","","",;							//CBOX, CBOX SPA, CBOX ENG
			"","","","","1","S"})				//PICTVAR, WHEN, INIBRW, SXG, FOLDER, PYME 


SX3->(DBSetOrder(1))			
SX3->( dbSeek("SE1") )
while SX3->( !eof() .and. Alltrim(X3_ARQUIVO) == "SE1" )
	cOrdem := SX3->X3_ORDEM
	SX3->( dbSkip() )
end 
cOrdem := Soma1(cOrdem)  
aAdd(aSX3,{	"SE1",;							//Arquivo
			cOrdem,;						//Ordem
			"E1_NUMPRO",;					//Campo
			"C",;							//Tipo
			10,;							//Tamanho
			0,;								//Decimal
			"Num Proc.",;					//Titulo
			"Num Proc.",;					//Titulo
			"Num Proc.",;					//Titulo
			"Num Proc.",;					//Titulo
			"Num Proc.",;					//Titulo
			"Num Proc.",;					//Titulo
			"@!",;							//Picture
			"",;							//VALID
			cUsadoOpc,;						//USADO
			"",;							//RELACAO
			"",;							//F3
			1,;								//NIVEL
			cReservOpc,;					//RESERV
			"","","S","S","",;				//CHECK, TRIGGER, PROPRI, BROWSE, VISUAL
			"","","",;						//CONTEXT, OBRIGAT, VLDUSER
			"","","",;						//CBOX, CBOX SPA, CBOX ENG
			"","","","","1","S"})			//PICTVAR, WHEN, INIBRW, SXG, FOLDER, PYME 
                
                       

                         

//melhoria processo selivo multipla fases
SX3->(DBSetOrder(1))
SX3->( dbSeek("JAV") )
while SX3->( !eof() .and. Alltrim(X3_ARQUIVO) == "JAV" )
	cOrdem := SX3->X3_ORDEM
	SX3->( dbSkip() )
end 
cOrdem := Soma1(cOrdem)
aAdd(aSX3,{	"JAV",;							//Arquivo
			cOrdem,;						//Ordem
			"JAV_HIFASE",;					//Campo
			"C",;							//Tipo
			5,;								//Tamanho
			0,;								//Decimal
			"Hr.Ini Fase",;				    //Titulo
			"Hr.Ini Fase",;				    //Titulo
			"Hr.Ini Fase",;				    //Titulo
			"Hr.Ini Fase",;				    //Titulo
			"Hr.Ini Fase",;				    //Titulo
			"Hr.Ini Fase",;				    //Titulo
			"@!",;							//Picture
			"",;							//VALID
			cUsadoOpc,;						//USADO
			'" "',;							//RELACAO
			"",;							//F3
			1,;								//NIVEL
			cReservOpc,;					//RESERV
			"","","","","",;				//CHECK, TRIGGER, PROPRI, BROWSE, VISUAL
			"","","",;						//CONTEXT, OBRIGAT, VLDUSER
			"1=Sim;2=Não","1=Sim;2=Não","1=Sim;2=Não",;//CBOX, CBOX SPA, CBOX ENG
			"","","","","","S"})			//PICTVAR, WHEN, INIBRW, SXG, FOLDER, PYME 
			
cOrdem := Soma1(cOrdem)			
aAdd(aSX3,{	"JAV",;							//Arquivo
			cOrdem,;						//Ordem
			"JAV_HFFASE",;					//Campo
			"C",;							//Tipo
			5,;								//Tamanho
			0,;								//Decimal
			"Hr.Fim Fase",;				    //Titulo
			"Hr.Fim Fase",;				    //Titulo
			"Hr.Fim Fase",;				    //Titulo
			"Hr.Fim Fase",;				    //Titulo
			"Hr.Fim Fase",;				    //Titulo
			"Hr.Fim Fase",;				    //Titulo
			"@!",;							//Picture
			"",;							//VALID
			cUsadoOpc,;						//USADO
			'" "',;							//RELACAO
			"",;							//F3
			1,;								//NIVEL
			cReservOpc,;					//RESERV
			"","","","","",;				//CHECK, TRIGGER, PROPRI, BROWSE, VISUAL
			"","","",;						//CONTEXT, OBRIGAT, VLDUSER
			"1=Sim;2=Não","1=Sim;2=Não","1=Sim;2=Não",;//CBOX, CBOX SPA, CBOX ENG
			"","","","","","S"})			//PICTVAR, WHEN, INIBRW, SXG, FOLDER, PYME			
            
cOrdem := Soma1(cOrdem)	            
aAdd(aSX3,{ 'JAV',;							//Arquivo
			cOrdem,;						//Ordem,
			'JAV_POSIPR',; 			        //Campo,
			'N',;							//Tipo,
			5,;								//Tamanho,
			0,;								//Decimal					   				                                        																    							
			'Pos. Processo',;				//Titulo,
			'Pos. Processo',;				//Titulo SPA,
			'Pos. Processo',;               //Titulo ENG		    		
			'Classificacao Geral PS',;		//Descricao
			'Classificacao Geral PS',;		//Descricao SPA
			'Classificacao Geral PS',;		//Descricao ENG				
			'99999',;						//Picture
			'',;							//VALID
			cUsadoOpc,;						//USADO							        					             				
			'',;							//RELACAO
			'',;							//F3
			1,;								//NIVEL							   						 				   			 							
			cReservOpc,; 					//RESERV
			'','','','N','A',;	            //CHECK,         //TRIGGER,     //PROPRI,  //BROWSE, //VISUAL			
			'R','',	'',;                    //CONTEXT,  //OBRIGAT,       //VLDUSER
			'','','',;						//CBOX,     //CBOX SPA,      //CBOX ENG
			'','','','','','N'})    		//PICTVAR,  //WHEN, 		 //INIBRW
      
SX3->(DBSetOrder(1))                  
SX3->( dbSeek("JA9") )
while SX3->( !eof() .and. Alltrim(X3_ARQUIVO) == "JA9" )
	cOrdem := SX3->X3_ORDEM
	SX3->( dbSkip() )
end 
cOrdem := Soma1(cOrdem)
aAdd(aSX3,{	"JA9",;							//Arquivo
			cOrdem,;						//Ordem
			"JA9_HRNDE",;					//Campo
			"C",;							//Tipo
			5,;								//Tamanho
			0,;								//Decimal
			"Hr.Ini Fase",;				    //Titulo
			"Hr.ini Fase",;				    //Titulo
			"Hr.ini Fase",;				    //Titulo
			"Hr.ini Fase",;				    //Titulo
			"Hr.ini Fase",;				    //Titulo
			"Hr.ini Fase",;				    //Titulo
			"@!",;							//Picture
			"",;							//VALID
			cUsadoOpc,;						//USADO
			'" "',;							//RELACAO
			"",;							//F3
			1,;								//NIVEL
			cReservOpc,;					//RESERV
			"","","","","",;				//CHECK, TRIGGER, PROPRI, BROWSE, VISUAL
			"","","",;						//CONTEXT, OBRIGAT, VLDUSER
			"","","",;//CBOX, CBOX SPA, CBOX ENG
			"","","","","","S"})			//PICTVAR, WHEN, INIBRW, SXG, FOLDER, PYME

cOrdem := Soma1(cOrdem)
aAdd(aSX3,{	"JA9",;							//Arquivo
			cOrdem,;						//Ordem
			"JA9_HRNATE",;					//Campo
			"C",;							//Tipo
			5,;								//Tamanho
			0,;								//Decimal
			"Hr.Fim Fase",;				    //Titulo
			"Hr.Fim Fase",;				    //Titulo
			"Hr.Fim Fase",;				    //Titulo
			"Hr.Fim Fase",;				    //Titulo
			"Hr.Fim Fase",;				    //Titulo
			"Hr.Fim Fase",;				    //Titulo
			"@!",;							//Picture
			"",;							//VALID
			cUsadoOpc,;						//USADO
			'" "',;							//RELACAO
			"",;							//F3
			1,;								//NIVEL
			cReservOpc,;					//RESERV
			"","","","","",;				//CHECK, TRIGGER, PROPRI, BROWSE, VISUAL
			"","","",;						//CONTEXT, OBRIGAT, VLDUSER
			"","","",;//CBOX, CBOX SPA, CBOX ENG
			"","","","","","S"})			//PICTVAR, WHEN, INIBRW, SXG, FOLDER, PYME
                                  


//melhoria  classificacao geral dividido por fases, nao existe tabela
aAdd(aSX3,{ 'JMX',;							//Arquivo,
			'01',;							//Ordem
			'JMX_FILIAL',;    	        	//Campo,
			'C',;							//Tipo,
			2,;								//Tamanho,
			0,;					   			//Decimal																    							
			'Filial',;						//Titulo,
			'Sucursal',;					//Titulo SPA,
			'Branch',;				    	//Titulo ENG		    		
			'Filial do Sistema',;			//Descricao
			'Sucursal',;					//Descricao SPA
			'Branch of yhe system',;  		//Descricao ENG				
			'@!',;							//Picture
			'',;							//VALID
			cUsadoOpc,;						//USADO							     			   			             				
			'',;							//RELACAO
			'',;							//F3
			1,;								//NIVEL							   										   			 							
			cReservOpc,;					//RESERV
			'','','','N','A',;				//CHECK,         //TRIGGER,     //PROPRI,  //BROWSE, //VISUAL			
			'R','','',;						//CONTEXT,  //OBRIGAT,       //VLDUSER
			'','','',			;			//CBOX,     //CBOX SPA,      //CBOX ENG
			'','','','','',''})				//PICTVAR,  //WHEN, 		 //INIBRW, 		//SXG, 	   //FOLDER, //PYME 	                    
		
		
aAdd(aSX3,{ 'JMX',;							//Arquivo,
			'02',;							//Ordem,
			'JMX_CODCAN',;					//Campo,
			'C',;							//Tipo,
			10,;							//Tamanho,
			0,;								//Decimal				   				                                        																    							
			'Cod. Candida',;				//Titulo,
			'Cod. Candida',;				//Titulo SPA,
			'Cod. Candida',;				//Titulo ENG						           		    		
			'Codigo do Candidato',;			//Descricao
			'Codigo do Candidato',;			//Descricao SPA
			'Codigo do Candidato',;			//Descricao ENG				
			'@!',;							//Picture
			'',;							//VALID
			cUsadoOpc,;						//USADO				
			'',;							//RELACAO
			'',;							//F3
			1,;								//NIVEL								   									   			 							
			cReservOpc,;					//RESERV    
			'','','','N','A',;				//CHECK,         //TRIGGER,     //PROPRI,  //BROWSE, //VISUAL			
			'R','','',;				    	//CONTEXT,  //OBRIGAT,       //VLDUSER
			'','','',			;			//CBOX,     //CBOX SPA,      //CBOX ENG
			'','','','','',''})				//PICTVAR,  //WHEN, 		 //INIBRW, 		//SXG, 	   //FOLDER, //PYME 	                    
		
		
aAdd(aSX3,{ 'JMX',;							//Arquivo,
			'03',;							//Ordem,
			'JMX_PONTOG',;					//Campo,    	                           				           
			'N',;							//Tipo,
			7,;								//Tamanho,
			2,;								//Decimal					   				                                        																    							
			'Pont. Geral',;					//Titulo,
			'Pont. Geral',;					//Titulo SPA,
			'Pont. Geral',;	            	//Titulo ENG		    		
			'Pontuacao Geral Candidato',;	//Descricao
			'Pontuacao Geral Candidato',;	//Descricao SPA
			'Pontuacao Geral Candidato',;	//Descricao ENG						  				
			'@E 99,999.99',; 				//Picture
			'',;					   		//VALID
			cUsadoOpc,;			   			//USADO				
			'',;							//RELACAO
			'',;							//F3
			1,;								//NIVEL							
			cReservOpc,;					//RESERV
			'','','','N','A',;				//CHECK,         //TRIGGER,     //PROPRI,  //BROWSE, //VISUAL			
			'R','','',;				    	//CONTEXT,  //OBRIGAT,       //VLDUSER
			'','','',			;			//CBOX,     //CBOX SPA,      //CBOX ENG
			'','','','','',''})				//PICTVAR,  //WHEN, 		 //INIBRW, 		//SXG, 	   //FOLDER, //PYME 	                    
		
aAdd(aSX3,{ 'JMX',; 						//Arquivo,
			'04',;							//Ordem,
			'JMX_PONTOD',;    	        	//Campo,
			'N',;							//Tipo,
			7,;								//Tamanho,
			2,;					   			//Decimal																    							
			'Pont. Discip',;				//Titulo,
			'Pont. Discip',;				//Titulo SPA,
			'Pont. Discip',;            	//Titulo ENG		    		
			'Pontuacao Disciplina',;		//Descricao
			'Pontuacao Disciplina',;		//Descricao SPA
			'Pontuacao Disciplina',;  		//Descricao ENG				
			'@E 99,999.99',;				//Picture
			'',;							//VALID
			cUsadoOpc,;   					//USADO				
			'',;							//RELACAO
			'',;							//F3
			1,;								//NIVEL							
			cReservOpc,;					//RESERV
			'','','','N','A',;				//CHECK,         //TRIGGER,     //PROPRI,  //BROWSE, //VISUAL			
			'R','','',;				    	//CONTEXT,  //OBRIGAT,       //VLDUSER
			'','','',			;			//CBOX,     //CBOX SPA,      //CBOX ENG
			'','','','','',''})				//PICTVAR,  //WHEN, 		 //INIBRW, 		//SXG, 	   //FOLDER, //PYME 	                    
		
aAdd(aSX3,{ 'JMX',;							//Arquivo,
			'05',;							//Ordem,
			'JMX_CODDIS',;    	        	//Campo,
	  		'C',;							//Tipo,
	  		15,;							//Tamanho,
	  		0,;					   			//Decimal																    							
			'Cod. Discip',;					//Titulo,
			'Cod. Discip',;					//Titulo SPA,
			'Cod. Discip',;	        	    //Titulo ENG		    		
			'Cod Disciplina',;				//Descricao
			'Cod Disciplina',;				//Descricao SPA
			'Cod Disciplina',;				//Descricao ENG				
			'@!',;							//Picture
			'',;							//VALID
			cUsadoOpc,;						//USADO		           					             				
			'',;							//RELACAO
			'',;							//F3
			1,;								//NIVEL							
			cReservOpc,;					//RESERV
			'','','','N','A',;				//CHECK,         //TRIGGER,     //PROPRI,  //BROWSE, //VISUAL			
			'R','','',;						//CONTEXT,  //OBRIGAT,       //VLDUSER
			'','','',			;			//CBOX,     //CBOX SPA,      //CBOX ENG
			'','','','','',''})				//PICTVAR,  //WHEN, 		 //INIBRW, 		//SXG, 	   //FOLDER, //PYME 	                    
		
		
aAdd(aSX3,{ 'JMX',;							//Arquivo,
			'06',;							//Ordem,
			'JMX_CODCUR',;    	        	//Campo,
			'C',;							//Tipo,
			6,;								//Tamanho,
			0,;					   			//Decimal																    							
			'Cod Curso',;					//Titulo,
			'Cod Curso',;					//Titulo SPA,
			'Cod Curso',;	            	//Titulo ENG		    		
			'Codigo Curso Pretendido',;		//Descricao
			'Codigo Curso Pretendido',;		//Descricao SPA
			'Codigo Curso Pretendido',; 	//Descricao ENG				
			'@!',;							//Picture
			'',;							//VALID
			cUsadoOpc,;						//USADO				
			'',;							//RELACAO
			'',;							//F3
			1,;								//NIVEL							
			cReservOpc,;					//RESERV
			'','','','N','A',;				//CHECK,         //TRIGGER,     //PROPRI,  //BROWSE, //VISUAL			
			'R','','',;						//CONTEXT,  //OBRIGAT,       //VLDUSER
			'','','',;						//CBOX,     //CBOX SPA,      //CBOX ENG
			'','','','','',''})				//PICTVAR,  //WHEN, 		 //INIBRW, 		//SXG, 	   //FOLDER, //PYME 	                    
			   			
aAdd(aSX3,{ 'JMX',;							//Arquivo,
			'07',;							//Ordem,
			'JMX_PROCES',;    	        	//Campo,
			'C',;							//Tipo,
			6,;								//Tamanho,
			0,;								//Decimal																    							
			'Cod Processo',;				//Titulo,
			'Cod Processo',;				//Titulo SPA,
			'Cod Processo',;	        	//Titulo ENG		    		
			'Codigo Processo Seletivo',;	//Descricao
			'Codigo Processo Seletivo',;	//Descricao SPA
			'Codigo Processo Seletivo',;	//Descricao ENG				
			'@!',;							//Picture
			'',;							//VALID
			cUsadoOpc,;						//USADO				
			'',;							//RELACAO
			'',;							//F3
			1,;								//NIVEL						   						 				   			 							
			cReservOpc,;					//RESERV
			'','','','N','A',;				//CHECK,         //TRIGGER,     //PROPRI,  //BROWSE, //VISUAL			
			'R','','',;						//CONTEXT,  //OBRIGAT,       //VLDUSER
			'','','',;						//CBOX,     //CBOX SPA,      //CBOX ENG
			'','','','','',''})				//PICTVAR,  //WHEN, 		 //INIBRW
	                                                                                
aAdd(aSX3,{ 'JMX',;							//Arquivo,
			'08',;					   		//Ordem,
			'JMX_FASE',;    	        	//Campo,
			'C',;							//Tipo,
			3,;						   		//Tamanho,
			0,;					 	   		//Decimal																    							
			'Cod Fase PS',;			   		//Titulo,
			'Cod Fase PS',;			   		//Titulo SPA,
			'Cod Fase PS',;	            	//Titulo ENG		    		
			'Codigo da Fase do Process',;	//Descricao
			'Codigo da Fase do Process',;	//Descricao SPA
			'Codigo da Fase do Process',;	//Descricao ENG				
			'@!',;							//Picture
			'',;							//VALID
			cUsadoOpc,;				   		//USADO						        					             				
			'',;					   		//RELACAO
			'',;					   		//F3
			1,;								//NIVEL							
			cReservOpc,;					//RESERV
			'','','','N','A',;				//CHECK,         //TRIGGER,     //PROPRI,  //BROWSE, //VISUAL			
			'R','','',;						//CONTEXT,  //OBRIGAT,       //VLDUSER
			'','','',;						//CBOX,     //CBOX SPA,      //CBOX ENG
			'','','','','',''})		   		//PICTVAR,  //WHEN, 		 //INIBRW
		
aAdd(aSX3,{ 'JMX',;					   		//Arquivo,
			'09',;					   		//Ordem,
			'JMX_DTNASC',;    	        	//Campo,
			'D',;					   		//Tipo,
			8,;						   		//Tamanho,
			0,;					   	   		//Decimal																    							
			'Data Nascime',;		   		//Titulo,
			'Data Nascime',;		   		//Titulo SPA,
			'Data Nascime',;	       	 	//Titulo ENG		    		
			'Data nascimento do Candid',;	//Descricao
			'Data nascimento do Candid',;	//Descricao SPA
			'Data nascimento do Candid',;	//Descricao ENG				
			'',;							//Picture
			'',;							//VALID
			cUsadoOpc,;				   		//USADO				
			'',;					   		//RELACAO
			'',;					   		//F3
			1,;								//NIVEL							   						 				   			 							
			cReservOpc,;					//RESERV
			'','','','N','A',;				//CHECK,         //TRIGGER,     //PROPRI,  //BROWSE, //VISUAL			
			'R','','',;						//CONTEXT,  //OBRIGAT,       //VLDUSER
			'','','',;						//CBOX,     //CBOX SPA,      //CBOX ENG
			'','','','','',''})		   		//PICTVAR,  //WHEN, 		 //INIBRW
			   			
aAdd(aSX3,{ 'JMX',;					   		//Arquivo,
			'10',;					   		//Ordem,
			'JMX_PONMIN',;    	       		 //Campo,
			'N',;					   		//Tipo,
			7,;						   		//Tamanho,
			2,;						   		//Decimal					   				                                        																    							
			'Pontua Min',;			   		//Titulo,
			'Pontua Min',;					//Titulo SPA,
			'Pontua Min',;	            	//Titulo ENG		    		
			'Pontuacao Minima Discipli',;	//Descricao
			'Pontuacao Minima Discipli',;	//Descricao SPA
			'Pontuacao Minima Discipli',;	//Descricao ENG				
			'@E 999,999.99',;		   		//Picture
			'',;					  		//VALID
			cUsadoOpc,;				  		//USADO							        					             				
			'',;					   		//RELACAO
			'',;					   		//F3
			1,;						   		//NIVEL							
			cReservOpc,;			   		//RESERV
			'','','','N','A',;		  		//CHECK,         //TRIGGER,     //PROPRI,  //BROWSE, //VISUAL			
			'R','','',;				  		//CONTEXT,  //OBRIGAT,       //VLDUSER
			'','','',;				  		//CBOX,     //CBOX SPA,      //CBOX ENG
			'','','','','',''})		  		//PICTVAR,  //WHEN, 		 //INIBRW
	                                                                                
aAdd(aSX3,{ 'JMX',;					 		//Arquivo,
			'11',;					 		//Ordem,
			'JMX_PONSUB',;			 		//Campo,
			'N',;					 		//Tipo,
			7,;						 		//Tamanho,
			2,;					   	  		//Decimal																    							
			'Pontua Subje',;		  		//Titulo,
			'Pontua Subje',;		   		//Titulo SPA,
			'Pontua Subje',;		   		//Titulo ENG	                               		    		
			'Pontuacao Avaliacao Subje',;	//Descricao
			'Pontuacao Avaliacao Subje',;	//Descricao SPA
			'Pontuacao Avaliacao Subje',;	//Descricao ENG				
			'@E 999,999.99',;				//Picture
			'',;							//VALID
			cUsadoOpc,;						//USADO							        					             				
			'',;							//RELACAO
			'',;							//F3
			1,;								//NIVEL							   						 				   			 							
			cReservOpc,;					//RESERV
			'','','','N','A',;				//CHECK,         //TRIGGER,     //PROPRI,  //BROWSE, //VISUAL			
			'R','','',;						//CONTEXT,  //OBRIGAT,       //VLDUSER
			'','','',;						//CBOX,     //CBOX SPA,      //CBOX ENG
			'','','','','',''})		   		//PICTVAR,  //WHEN, 		 //INIBRW
		
aAdd(aSX3,{ 'JMX',;							//Arquivo,
			'12',;							//Ordem,
			'JMX_DESEM',;    	        	//Campo,
			'C',;							//Tipo,
			1,;								//Tamanho,
			0,;						   		//Decimal					   				                                        																    							
			'Flag: Desemp',;				//Titulo,
			'Flag: Desemp',;				//Titulo SPA,
			'Flag: Desemp',;	        	//Titulo ENG		    		
			'Desempatou Candidato',;    	//Descricao
			'Desempatou Candidato',;		//Descricao SPA
			'Desempatou Candidato',;		//Descricao ENG				
			'@!',;							//Picture
			'',;							//VALID
			cUsadoOpc,;						//USADO							        					             				
			'',;							//RELACAO
			'',;							//F3
			1,;								//NIVEL							   						 				   			 							
			cReservOpc,;					//RESERV
			'','','','N','A',;				//CHECK,         //TRIGGER,     //PROPRI,  //BROWSE, //VISUAL			
			'R','','',;						//CONTEXT,  //OBRIGAT,       //VLDUSER
			'1=SIM;2=NAO','','',;			//CBOX,     //CBOX SPA,      //CBOX ENG
			'','','','','',''})				//PICTVAR,  //WHEN, 		 //INIBRW
			   			
aAdd(aSX3,{ 'JMX',;							//Arquivo,
			'13',;							//Ordem,
			'JMX_POSIPR',;    	        	//Campo,
			'C',;							//Tipo,
			5,;								//Tamanho,
			0,;					   			//Decimal																    							
			'Posicao Gera',;				//Titulo,
			'Posicao Gera',;				//Titulo SPA,
			'Posicao Gera',;	        	//Titulo ENG		    		
			'Posicao geral do candidat',;	//Descricao
			'Posicao geral do candidat',;	//Descricao SPA
			'Posicao geral do candidat',;	//Descricao ENG				
			'@!',;							//Picture
			'',;							//VALID
			cUsadoOpc,;						//USADO				
			'',;							//RELACAO
			'',;							//F3
			1,;								//NIVEL							   						 				   			 							
			cReservOpc,;					//RESERV
			'','','','N','A',;		   		//CHECK,         //TRIGGER,     //PROPRI,  //BROWSE, //VISUAL			
			'R','','',;						//CONTEXT,  //OBRIGAT,       //VLDUSER
			'','','',;						//CBOX,     //CBOX SPA,      //CBOX ENG
			'','','','','',''})				//PICTVAR,  //WHEN, 		 //INIBRW
		
aAdd(aSX3,{ 'JMX',;							//Arquivo,
			'14',;							//Ordem,
			'JMX_ATGMIN',;					//Campo,    	                          				           
			'C',;							//Tipo,
			1,;						   		//Tamanho,
			0,;					   			//Decimal																    							
			'Maior P.Min',;					//Titulo,
			'Maior P.Min',;					//Titulo SPA,
			'Maior P.Min',;			   		//Titulo ENG	                               		    		
			'Atingiu Pontuacao Minima',;	//Descricao
			'Atingiu Pontuacao Minima',;	//Descricao SPA
			'Atingiu Pontuacao Minima',;	//Descricao ENG				
			'@!',;							//Picture
			'',;							//VALID
			cUsadoOpc,;						//USADO				
			'',;							//RELACAO
			'',;							//F3
			1,;								//NIVEL						   						 				   			 							
			cReservOpc,;					//RESERV
			'','','','N','A',;				//CHECK,         //TRIGGER,     //PROPRI,  //BROWSE, //VISUAL			
			'R','','',;						//CONTEXT,  //OBRIGAT,       //VLDUSER
			'1=SIM;2=NAO','1=SIM;2=NAO','1=SIM;2=NAO',;								//CBOX,     //CBOX SPA,      //CBOX ENG
			'','','','','',''})		   		//PICTVAR,  //WHEN, 		 //INIBRW
			   				   					
aAdd(aSX3,{ 'JMX',;							//Arquivo,
			'15',;					   		//Ordem,
			'JMX_ORDEM ',;					//Campo,    	                          				           
			'N',;							//Tipo,
			2,; 							//Tamanho,
			0,;	 							//Decimal				   				                                      																    							
			'Ordem Desemp',;		   		//Titulo,
			'Ordem Desemp',;		   		//Titulo SPA,
			'Ordem Desemp',;	        	//Titulo ENG		    		
			'Ordem Desemp Discip',;	   		//Descricao
			'Ordem Desemp Discip',;	   		//Descricao SPA
			'Ordem Desemp Discip',;	   		//Descricao ENG				
			'99',;					   		//Picture
			'',;					   		//VALID
			cUsadoOpc,;						//USADO				
			'',;							//RELACAO
			'',;							//F3
			1,;						   		//NIVEL							
			cReservOpc,;			   		//RESERV
			'','','','N','A',;		   		//CHECK,         //TRIGGER,     //PROPRI,  //BROWSE, //VISUAL			
			'R','','',;				   		//CONTEXT,  //OBRIGAT,       //VLDUSER
			'','','',;				   		//CBOX,     //CBOX SPA,      //CBOX ENG
			'','','','','',''})		   		//PICTVAR,  //WHEN, 		 //INIBRW

//melhoria requerimentos por grupo de curso
SX3->(DBSetOrder(1))
SX3->( dbSeek("JBF") )
while SX3->( !eof() .and. Alltrim(X3_ARQUIVO) == "JBF" )
	cOrdem := SX3->X3_ORDEM
	SX3->( dbSkip() )
end 
cOrdem := Soma1(cOrdem)
aAdd(aSX3,{ "JBF",;							//Arquivo
    		cOrdem,;						//Ordem
			"JBF_GRUPO",;					//Campo
			"C",;							//Tipo
			3,;								//Tamanho
			0,;								//Decimal
			"Tipo Curso",;					//Titulo
			"Tipo Curso",;					//Titulo SPA
			"Tipo Curso",;			    	//Titulo ENG
			"Tipo de Curso",;				//Descricao
			"Tipo de Curso",;				//Descricao SPA
			"Tipo de Curso",;				//Descricao ENG
			"@!",;							//Picture
			"GEExistCpo('SX5','FC'+M->JBF_GRUPO) .OR. EMPTY(M->JBF_GRUPO)",;					//VALID
			cUsadoOpc,;						//USADO
			"",;							//RELACAO
			"FC",;							//F3
			1,;								//NIVEL
			cReservOpc,;					//RESERV
			"","S","","N","A",;				//CHECK, TRIGGER, PROPRI, BROWSE, VISUAL
			"R","","",;						//CONTEXT, OBRIGAT, VLDUSER
			"","","",;						//CBOX, CBOX SPA, CBOX ENG
		   	"","","","","","S"})			//PICTVAR, WHEN, INIBRW, SXG, FOLDER, PYME */

cOrdem := Soma1(cOrdem)
aAdd(aSX3,{ "JBF",;							//Arquivo
    		cOrdem,;						//Ordem
			"JBF_DGRUPO",;					//Campo
			"C",;							//Tipo
			40,;							//Tamanho
			0,;								//Decimal
			"Descrição",;					//Titulo
			"Descrição",;					//Titulo SPA
			"Descrição",;			    	//Titulo ENG
			"Descrição Tipo de Curso",;		//Descricao
			"Descrição Tipo de Curso",;		//Descricao SPA
			"Descrição Tipo de Curso",;		//Descricao ENG
			"@!",;							//Picture
			"",;							//VALID
			cUsadoOpc,;						//USADO
			"if(INCLUI,Tabela('FC',M->JBF_GRUPO,.F.),Tabela('FC',JBF->JBF_GRUPO,.F.))",;								//RELACAO
			"",;							//F3
			1,;								//NIVEL
			cReservOpc,;					//RESERV
			"","S","","N","V",;				//CHECK, TRIGGER, PROPRI, BROWSE, VISUAL
			"V","","",;						//CONTEXT, OBRIGAT, VLDUSER
			"","","",;						//CBOX, CBOX SPA, CBOX ENG
		   	"","","Tabela('FC', JBF->JBF_GRUPO, .F.)","","","S"})				//PICTVAR, WHEN, INIBRW, SXG, FOLDER, PYME */



//melhoria digitacao historico
aAdd(aSX3,{	"JGN",;								//Arquivo
			"01",;								//Ordem
			"JGN_FILIAL",;						//Campo
			"C",;								//Tipo
			2,;									//Tamanho
			0,;									//Decimal
			"Filial",;				    		//Titulo
			"Filial",;				    		//Titulo
			"Filial",;				    		//Titulo
			"Filial",;				    		//Titulo
			"Filial",;				    		//Titulo
			"Filial",;				    		//Titulo
			"",;								//Picture
			"",;								//VALID
			cUsadoNao,;							//USADO
			"",;								//RELACAO
			"",;								//F3
			1,;									//NIVEL
			cReservNao,;						//RESERV
			"","","","N","",;					//CHECK, TRIGGER, PROPRI, BROWSE, VISUAL
			"","","",;							//CONTEXT, OBRIGAT, VLDUSER
			"","","",;							//CBOX, CBOX SPA, CBOX ENG
			"","","","","","S"})				//PICTVAR, WHEN, INIBRW, SXG, FOLDER, PYME

aAdd(aSX3,{	"JGN",;								//Arquivo
			"02",;	   							//Ordem
			"JGN_NUM",;							//Campo
			"C",;								//Tipo
			6,;									//Tamanho
			0,;									//Decimal
			"Num Historic",;		    		//Titulo
			"Num Historic",;		    		//Titulo
			"Num Historic",;		    		//Titulo
			"Num Historic",;		    		//Titulo
			"Num Historic",;		    		//Titulo
			"Num Historic",;		    		//Titulo
			"@!",;								//Picture
			"",;								//VALID
			cUsadoKey,;							//USADO
			"IIF(INCLUI,M->JGL_NUM,JGL->JGL_NUM)",;								//RELACAO
			"",;								//F3
			1,;									//NIVEL
			cReservKey,;						//RESERV
			"","","","S","",;					//CHECK, TRIGGER, PROPRI, BROWSE, VISUAL
			"","","",;							//CONTEXT, OBRIGAT, VLDUSER
			"","","",;							//CBOX, CBOX SPA, CBOX ENG
			"","","","","","S"})				//PICTVAR, WHEN, INIBRW, SXG, FOLDER, PYME

aAdd(aSX3,{	"JGN",;								//Arquivo
			"03",;								//Ordem
			"JGN_ITEM",;						//Campo
			"C",;								//Tipo
			2,;									//Tamanho
			0,;									//Decimal
			"Item",;				    		//Titulo
			"Item",;				    		//Titulo
			"Item",;				    		//Titulo
			"Item",;				    		//Titulo
			"Item",;				    		//Titulo
			"Item",;				    		//Titulo
			"",;								//Picture
			"",;								//VALID
			cUsadoKey,;							//USADO
			"STRZERO(LEN(ACOLS),2)",;					//RELACAO
			"",;								//F3
			1,;									//NIVEL
			cReservObr,;						//RESERV
			"","","","S","",;					//CHECK, TRIGGER, PROPRI, BROWSE, VISUAL
			"","","",;							//CONTEXT, OBRIGAT, VLDUSER
			"","","",;							//CBOX, CBOX SPA, CBOX ENG
			"","","","","","S"})				//PICTVAR, WHEN, INIBRW, SXG, FOLDER, PYME

aAdd(aSX3,{	"JGN",;								//Arquivo
			"04",;								//Ordem
			"JGN_CODAVA",;						//Campo
			"C",;								//Tipo
			2,;									//Tamanho
			0,;									//Decimal
			"Avaliacao",;			    		//Titulo
			"Avaliacao",;			    		//Titulo
			"Avaliacao",;			    		//Titulo
			"Codigo da Avaliacao",;	    		//Titulo
			"Codigo da Avaliacao",;	    		//Titulo
			"Codigo da Avaliacao",;	    		//Titulo
			"@!",;								//Picture
			"",;								//VALID
			cUsadoKey,;							//USADO
			"GetSx8Num('JBQ','JBQ_CODAVA')",;	//RELACAO
			"JBQ",;								//F3
			1,;									//NIVEL
			cReservObr,;						//RESERV
			"","","","S","",;					//CHECK, TRIGGER, PROPRI, BROWSE, VISUAL
			"","","",;							//CONTEXT, OBRIGAT, VLDUSER
			"","","",;							//CBOX, CBOX SPA, CBOX ENG
			"","","","","","S"})				//PICTVAR, WHEN, INIBRW, SXG, FOLDER, PYME

aAdd(aSX3,{	"JGN",;								//Arquivo
			"05",;								//Ordem
			"JGN_DESCAV",;						//Campo
			"C",;								//Tipo
			30,;								//Tamanho
			0,;									//Decimal
			"Desc Avalia",;			    		//Titulo
			"Desc Avalia",;			    		//Titulo
			"Desc Avalia",;			    		//Titulo
			"Descricao da Avaliacao",;    		//Titulo
			"Descricao da Avaliacao",;    		//Titulo
			"Descricao da Avaliacao",;    		//Titulo
			"@!",;								//Picture
			"",;								//VALID
			cUsadoKey,;							//USADO
			"",;								//RELACAO
			"",;								//F3
			1,;									//NIVEL
			cReservKey,;						//RESERV
			"","","","S","",;					//CHECK, TRIGGER, PROPRI, BROWSE, VISUAL
			"","","",;							//CONTEXT, OBRIGAT, VLDUSER
			"","","",;							//CBOX, CBOX SPA, CBOX ENG
			"","","","","","S"})				//PICTVAR, WHEN, INIBRW, SXG, FOLDER, PYME

aAdd(aSX3,{	"JGN",;								//Arquivo
			"06",;								//Ordem
			"JGN_COMPAR",;						//Campo
			"C",;								//Tipo
			1,;									//Tamanho
			0,;									//Decimal
			"Compareceu",;			    		//Titulo
			"Compareceu",;			    		//Titulo
			"Compareceu",;			    		//Titulo
			"Compareceu",;			    		//Titulo
			"Compareceu",;			    		//Titulo
			"Compareceu",;			    		//Titulo
			"@!",;								//Picture
			"",;								//VALID
			cUsadoKey,;							//USADO
			"'1'",;								//RELACAO
			"",;								//F3
			1,;									//NIVEL
			cReservKey,;						//RESERV
			"","","","S","",;					//CHECK, TRIGGER, PROPRI, BROWSE, VISUAL
			"","","",;							//CONTEXT, OBRIGAT, VLDUSER
			"1=Sim;2=Nao","1=Sim;2=Nao","1=Sim;2=Nao",;			//CBOX, CBOX SPA, CBOX ENG
			"","","","","","S"})				//PICTVAR, WHEN, INIBRW, SXG, FOLDER, PYME
			
aAdd(aSX3,{	"JGN",;								//Arquivo
			"07",;								//Ordem
			"JGN_NOTA",;						//Campo
			"N",;								//Tipo
			5,;									//Tamanho
			2,;									//Decimal
			"Nota da Aval",;		    		//Titulo
			"Nota da Aval",;		    		//Titulo
			"Nota da Aval",;		    		//Titulo
			"Nota da Avaliacao",;	    		//Titulo
			"Nota da Avaliacao",;	    		//Titulo
			"Nota da Avaliacao",;	    		//Titulo
			"@E 99.99",;						//Picture
			"M->JGN_NOTA <= 10 .And. Positivo()",;	//VALID
			cUsadoKey,;							//USADO
			"",;								//RELACAO
			"",;								//F3
			1,;									//NIVEL
			cReservKey,;						//RESERV
			"","","","S","",;					//CHECK, TRIGGER, PROPRI, BROWSE, VISUAL
			"","","",;							//CONTEXT, OBRIGAT, VLDUSER
			"","","",;							//CBOX, CBOX SPA, CBOX ENG
			"","ACA500Nt()","","","","S"})				//PICTVAR, WHEN, INIBRW, SXG, FOLDER, PYME

aAdd(aSX3,{	"JGN",;								//Arquivo
			"08",;								//Ordem
			"JGN_CONCEI",;						//Campo
			"C",;								//Tipo
			3,;									//Tamanho
			0,;									//Decimal
			"Conceito Not",;		    		//Titulo
			"Conceito Not",;		    		//Titulo
			"Conceito Not",;		    		//Titulo
			"Conceito de Nota",;	    		//Titulo
			"Conceito de Nota",;	    		//Titulo
			"Conceito de Nota",;	    		//Titulo
			"@!",;								//Picture
			"",;								//VALID
			cUsadoKey,;							//USADO
			"",;								//RELACAO
			"",;								//F3
			1,;									//NIVEL
			cReservKey,;						//RESERV
			"","","","S","",;					//CHECK, TRIGGER, PROPRI, BROWSE, VISUAL
			"","","",;							//CONTEXT, OBRIGAT, VLDUSER
			"","","",;							//CBOX, CBOX SPA, CBOX ENG
			"","ACA500Ct()","","","","S"})				//PICTVAR, WHEN, INIBRW, SXG, FOLDER, PYME

aAdd(aSX3,{	"JGN",;								//Arquivo
			"09",;								//Ordem
			"JGN_CODCUR",;						//Campo
			"C",;								//Tipo
			6,;									//Tamanho
			0,;									//Decimal
			"Codigo Curso",;		    		//Titulo
			"Codigo Curso",;		    		//Titulo
			"Codigo Curso",;		    		//Titulo
			"Codigo Curso",;		    		//Titulo
			"Codigo Curso",;		    		//Titulo
			"Codigo Curso",;		    		//Titulo
			"@!",;								//Picture
			"",;								//VALID
			cUsadoKey,;							//USADO
			"",;								//RELACAO
			"",;								//F3
			1,;									//NIVEL
			cReservKey,;						//RESERV
			"","","","S","",;					//CHECK, TRIGGER, PROPRI, BROWSE, VISUAL
			"","","",;							//CONTEXT, OBRIGAT, VLDUSER
			"","","",;							//CBOX, CBOX SPA, CBOX ENG
			"","","","","","S"})				//PICTVAR, WHEN, INIBRW, SXG, FOLDER, PYME

aAdd(aSX3,{	"JGN",;								//Arquivo
			"10",;								//Ordem
			"JGN_PERLET",;						//Campo
			"C",;								//Tipo
			2,;									//Tamanho
			0,;									//Decimal
			"Periodo Let ",;		    		//Titulo
			"Periodo Let ",;		    		//Titulo
			"Periodo Let ",;		    		//Titulo
			"Periodo Letivo",;		    		//Titulo
			"Periodo Letivo",;		    		//Titulo
			"Periodo Letivo",;		    		//Titulo
			"99",;								//Picture
			"",;								//VALID
			cUsadoKey,;							//USADO
			"",;								//RELACAO
			"",;								//F3
			1,;									//NIVEL
			cReservKey,;						//RESERV
			"","","","S","",;					//CHECK, TRIGGER, PROPRI, BROWSE, VISUAL
			"","","",;							//CONTEXT, OBRIGAT, VLDUSER
			"","","",;							//CBOX, CBOX SPA, CBOX ENG
			"","","","","","S"})				//PICTVAR, WHEN, INIBRW, SXG, FOLDER, PYME

aAdd(aSX3,{	"JGN",;								//Arquivo
			"11",;								//Ordem
			"JGN_HABILI",;						//Campo
			"C",;								//Tipo
			6,;									//Tamanho
			0,;									//Decimal
			"Habilitacao ",;		    		//Titulo
			"Habilitacao ",;		    		//Titulo
			"Habilitacao ",;		    		//Titulo
			"Habilitacao ",;		    		//Titulo
			"Habilitacao ",;		    		//Titulo
			"Habilitacao ",;		    		//Titulo
			"@!",;								//Picture
			"",;								//VALID
			cUsadoKey,;							//USADO
			"",;								//RELACAO
			"",;								//F3
			1,;									//NIVEL
			cReservKey,;						//RESERV
			"","","","S","",;					//CHECK, TRIGGER, PROPRI, BROWSE, VISUAL
			"","","",;							//CONTEXT, OBRIGAT, VLDUSER
			"","","",;							//CBOX, CBOX SPA, CBOX ENG
			"","","","","","S"})				//PICTVAR, WHEN, INIBRW, SXG, FOLDER, PYME

aAdd(aSX3,{	"JGN",;								//Arquivo
			"12",;								//Ordem
			"JGN_CODDIS",;						//Campo
			"C",;								//Tipo
			15,;								//Tamanho
			0,;									//Decimal
			"Disciplina",;			    		//Titulo
			"Disciplina",;			    		//Titulo
			"Disciplina",;			    		//Titulo
			"Disciplina",;			    		//Titulo
			"Disciplina",;			    		//Titulo
			"Disciplina",;			    		//Titulo
			"@!",;								//Picture
			"",;								//VALID
			cUsadoKey,;							//USADO
			"",;								//RELACAO
			"",;								//F3
			1,;									//NIVEL
			cReservKey,;						//RESERV
			"","","","S","",;					//CHECK, TRIGGER, PROPRI, BROWSE, VISUAL
			"","","",;							//CONTEXT, OBRIGAT, VLDUSER
			"","","",;							//CBOX, CBOX SPA, CBOX ENG
			"","","","","","S"})				//PICTVAR, WHEN, INIBRW, SXG, FOLDER, PYME

aAdd(aSX3,{	"JGN",;								//Arquivo
			"13",;								//Ordem
			"JGN_DATA1 ",;						//Campo
			"D",;								//Tipo
			8,;									//Tamanho
			0,;									//Decimal
			"Dt de Inicio",;		    		//Titulo
			"Dt de Inicio",;		    		//Titulo
			"Dt de Inicio",;		    		//Titulo
			"Data de inicio",;		    		//Titulo
			"Data de inicio",;		    		//Titulo
			"Data de inicio",;		    		//Titulo
			"",;								//Picture
			"AC500DT1()",;						//VALID
			cUsadoKey,;							//USADO
			"STOD(' ')",;						//RELACAO
			"",;								//F3
			1,;									//NIVEL
			cReservKey,;						//RESERV
			"","","","S","",;					//CHECK, TRIGGER, PROPRI, BROWSE, VISUAL
			"","","",;							//CONTEXT, OBRIGAT, VLDUSER
			"","","",;							//CBOX, CBOX SPA, CBOX ENG
			"","","","","","S"})				//PICTVAR, WHEN, INIBRW, SXG, FOLDER, PYME

aAdd(aSX3,{	"JGN",;								//Arquivo
			"14",;								//Ordem
			"JGN_DATA2",;						//Campo
			"D",;								//Tipo
			8,;									//Tamanho
			0,;									//Decimal
			"Dt Final",;			    		//Titulo
			"Dt Final",;			    		//Titulo
			"Dt Final",;			    		//Titulo
			"Dt Final",;			    		//Titulo
			"Dt Final",;			    		//Titulo
			"Dt Final",;			    		//Titulo
			"",;								//Picture
			"AC500DT2()",;						//VALID
			cUsadoKey,;							//USADO
			"STOD(' ')",;						//RELACAO
			"",;								//F3
			1,;									//NIVEL
			cReservKey,;						//RESERV
			"","","","S","",;					//CHECK, TRIGGER, PROPRI, BROWSE, VISUAL
			"","","",;							//CONTEXT, OBRIGAT, VLDUSER
			"","","",;							//CBOX, CBOX SPA, CBOX ENG
			"","","","","","S"})				//PICTVAR, WHEN, INIBRW, SXG, FOLDER, PYME

aAdd(aSX3,{	"JGN",;								//Arquivo
			"15",;								//Ordem
			"JGN_PESO",;						//Campo
			"N",;								//Tipo
			2,;									//Tamanho
			0,;									//Decimal
			"Peso",;				    		//Titulo
			"Peso",;				    		//Titulo
			"Peso",;				    		//Titulo
			"Peso da avaliacao",;	    		//Titulo
			"Peso da avaliacao",;	    		//Titulo
			"Peso da avaliacao",;	    		//Titulo
			"99",;								//Picture
			"",;								//VALID
			cUsadoKey,;							//USADO
			"VAL('1')",;								//RELACAO
			"",;								//F3
			1,;									//NIVEL
			cReservKey,;						//RESERV
			"","","","S","",;					//CHECK, TRIGGER, PROPRI, BROWSE, VISUAL
			"","","",;							//CONTEXT, OBRIGAT, VLDUSER
			"","","",;							//CBOX, CBOX SPA, CBOX ENG
			"","","","","","S"})				//PICTVAR, WHEN, INIBRW, SXG, FOLDER, PYME

aAdd(aSX3,{	"JGN",;								//Arquivo
			"16",;								//Ordem
			"JGN_TIPO",;						//Campo
			"C",;								//Tipo
			1,;									//Tamanho
			0,;									//Decimal
			"Tipo",;				    		//Titulo
			"Tipo",;				    		//Titulo
			"Tipo",;				    		//Titulo
			"Tipo",;				    		//Titulo
			"Tipo",;				    		//Titulo
			"Tipo",;				    		//Titulo
			"",;								//Picture
			"",;								//VALID
			cUsadoKey,;							//USADO
			"'1'",;								//RELACAO
			"",;								//F3
			1,;									//NIVEL
			cReservKey,;						//RESERV
			"","","","S","",;					//CHECK, TRIGGER, PROPRI, BROWSE, VISUAL
			"","","",;							//CONTEXT, OBRIGAT, VLDUSER
			"1=Regular;2=Exame;3=Integrada;4=Nota unica","1=Regular;2=Exame;3=Integrada;4=Nota unica","1=Regular;2=Exame;3=Integrada;4=Nota unica",;							//CBOX, CBOX SPA, CBOX ENG
			"","","","","","S"})				//PICTVAR, WHEN, INIBRW, SXG, FOLDER, PYME

aAdd(aSX3,{	"JGN",;								//Arquivo
			"17",;								//Ordem
			"JGN_CHAMAD",;						//Campo
			"C",;								//Tipo
			1,;									//Tamanho
			0,;									//Decimal
			"2a Chamada",;			    		//Titulo
			"2a Chamada",;			    		//Titulo
			"2a Chamada",;			    		//Titulo
			"2a Chamada",;			    		//Titulo
			"2a Chamada",;			    		//Titulo
			"2a Chamada",;			    		//Titulo
			"",;								//Picture
			"",;								//VALID
			cUsadoKey,;							//USADO
			"'2'",;								//RELACAO
			"",;								//F3
			1,;									//NIVEL
			cReservKey,;						//RESERV
			"","","","S","",;					//CHECK, TRIGGER, PROPRI, BROWSE, VISUAL
			"","","",;							//CONTEXT, OBRIGAT, VLDUSER
			"1=Sim;2=Nao","1=Sim;2=Nao","1=Sim;2=Nao",;							//CBOX, CBOX SPA, CBOX ENG
			"","","","","","S"})				//PICTVAR, WHEN, INIBRW, SXG, FOLDER, PYME

aAdd(aSX3,{	"JGN",;								//Arquivo
			"18",;								//Ordem
			"JGN_DTAPON",;						//Campo
			"D",;								//Tipo
			8,;									//Tamanho
			0,;									//Decimal
			"Limite Apont",;		    		//Titulo
			"Limite Apont",;		    		//Titulo
			"Limite Apont",;		    		//Titulo
			"Limite Apont",;		    		//Titulo
			"Limite Apont",;		    		//Titulo
			"Limite Apont",;		    		//Titulo
			"",;								//Picture
			"AC500DT3()",;						//VALID
			cUsadoKey,;							//USADO
			"STOD(' ')",;						//RELACAO
			"",;								//F3
			1,;									//NIVEL
			cReservKey,;						//RESERV
			"","","","S","",;					//CHECK, TRIGGER, PROPRI, BROWSE, VISUAL
			"","","",;							//CONTEXT, OBRIGAT, VLDUSER
			"","","",;							//CBOX, CBOX SPA, CBOX ENG
			"","","","","","S"})				//PICTVAR, WHEN, INIBRW, SXG, FOLDER, PYME

aAdd(aSX3,{	"JGN",;								//Arquivo
			"19",;								//Ordem
			"JGN_EXASUB",;						//Campo
			"C",;								//Tipo
			1,;									//Tamanho
			0,;									//Decimal
			"Exame Subst.",;		    		//Titulo
			"Exame Subst.",;		    		//Titulo
			"Exame Subst.",;		    		//Titulo
			"Exame Subst.",;		    		//Titulo
			"Exame Subst.",;		    		//Titulo
			"Exame Subst.",;		    		//Titulo
			"",;								//Picture
			"",;								//VALID
			cUsadoObr,;							//USADO
			"'2'",;								//RELACAO
			"",;								//F3
			1,;									//NIVEL
			cReservObr,;						//RESERV
			"","","","S","",;					//CHECK, TRIGGER, PROPRI, BROWSE, VISUAL
			"","","pertence('12')",;							//CONTEXT, OBRIGAT, VLDUSER
			"1=Sim;2=Nao","1=Sim;2=Nao","1=Sim;2=Nao",;							//CBOX, CBOX SPA, CBOX ENG
			"","","","","","S"})				//PICTVAR, WHEN, INIBRW, SXG, FOLDER, PYME

aAdd(aSX3,{	"JGN",;								//Arquivo
			"20",;								//Ordem
			"JGN_ATIVID",;						//Campo
			"C",;								//Tipo
			1,;									//Tamanho
			0,;									//Decimal
			"Atividades",;			    		//Titulo
			"Atividades",;			    		//Titulo
			"Atividades",;			    		//Titulo
			"Atividades",;			    		//Titulo
			"Atividades",;			    		//Titulo
			"Atividades",;			    		//Titulo
			"",;								//Picture
			"",;								//VALID
			cUsadoObr,;							//USADO
			"'2'",;								//RELACAO
			"",;								//F3
			1,;									//NIVEL
			cReservObr,;						//RESERV
			"","","","S","",;					//CHECK, TRIGGER, PROPRI, BROWSE, VISUAL
			"","","pertence('12')",;							//CONTEXT, OBRIGAT, VLDUSER
			"1=Sim;2=Nao","1=Sim;2=Nao","1=Sim;2=Nao",;							//CBOX, CBOX SPA, CBOX ENG
			"","","","","","S"})				//PICTVAR, WHEN, INIBRW, SXG, FOLDER, PYME

aAdd(aSX3,{	"JGN",;								//Arquivo
			"21",;								//Ordem
			"JGN_CONSNC",;						//Campo
			"C",;								//Tipo
			1,;									//Tamanho
			0,;									//Decimal
			"Considera NC",;		    		//Titulo
			"Considera NC",;		    		//Titulo
			"Considera NC",;		    		//Titulo
			"Considera NC",;		    		//Titulo
			"Considera NC",;		    		//Titulo
			"Considera NC",;		    		//Titulo
			"",;								//Picture
			"",;								//VALID
			cUsadoObr,;							//USADO
			"'1'",;								//RELACAO
			"",;								//F3
			1,;									//NIVEL
			cReservObr,;						//RESERV
			"","","","S","",;					//CHECK, TRIGGER, PROPRI, BROWSE, VISUAL
			"","","pertence('12')",;							//CONTEXT, OBRIGAT, VLDUSER
			"1=Sim;2=Nao","1=Sim;2=Nao","1=Sim;2=Nao",;							//CBOX, CBOX SPA, CBOX ENG
			"","","","","","S"})				//PICTVAR, WHEN, INIBRW, SXG, FOLDER, PYME

                        
//melhoria requerimentos por grupo de curso
SX3->(DBSetOrder(1))
SX3->( dbSeek("JGM") )
while SX3->( !eof() .and. Alltrim(X3_ARQUIVO) == "JGM" )
	cOrdem := SX3->X3_ORDEM
	SX3->( dbSkip() )
end 
cOrdem := Soma1(cOrdem)
aAdd(aSX3,{	"JGM",;								//Arquivo
			cOrdem,;							//Ordem
			"JGM_MEDFIM",;						//Campo
			"N",;								//Tipo
			5,;									//Tamanho
			2,;									//Decimal
			"Media Final",;		    		//Titulo
			"Media Final",;		    		//Titulo
			"Media Final",;		    		//Titulo
			"Media Final",;		    		//Titulo
			"Media Final",;		    		//Titulo
			"Media Final",;		    		//Titulo
			"@E 99.99",;								//Picture
			"AvaTela()",;								//VALID
			cUsadoKey,;							//USADO
			"",;								//RELACAO
			"",;								//F3
			1,;									//NIVEL
			cReservKey,;						//RESERV
			"","","","S","",;					//CHECK, TRIGGER, PROPRI, BROWSE, VISUAL
			"","","",;							//CONTEXT, OBRIGAT, VLDUSER
			"","","",;							//CBOX, CBOX SPA, CBOX ENG
			"","M->JGL_CRIAVA == '1'","","","","S"})				//PICTVAR, WHEN, INIBRW, SXG, FOLDER, PYME

cOrdem := Soma1(cOrdem)
aAdd(aSX3,{	"JGM",;								//Arquivo
			cOrdem,;							//Ordem
			"JGM_MEDCON",;						//Campo
			"C",;								//Tipo
			4,;									//Tamanho
			0,;									//Decimal
			"M.Final Conc",;		    		//Titulo
			"M.Final Conc",;		    		//Titulo
			"M.Final Conc",;		    		//Titulo
			"M.Final Conc",;		    		//Titulo
			"M.Final Conc",;		    		//Titulo
			"M.Final Conc",;		    		//Titulo
			"",;								//Picture
			"AvaTela()",;								//VALID
			cUsadoKey,;							//USADO
			"",;						//RELACAO
			"",;								//F3
			1,;									//NIVEL
			cReservKey,;						//RESERV
			"","","","S","",;					//CHECK, TRIGGER, PROPRI, BROWSE, VISUAL
			"","","",;							//CONTEXT, OBRIGAT, VLDUSER
			"","","",;							//CBOX, CBOX SPA, CBOX ENG
			"","M->JGL_CRIAVA == '2'","","","","S"})				//PICTVAR, WHEN, INIBRW, SXG, FOLDER, PYME

cOrdem := Soma1(cOrdem)
aAdd(aSX3,{	"JGM",;								//Arquivo
			cOrdem,;							//Ordem
			"JGM_SITUAC",;						//Campo
			"C",;								//Tipo
			1,;									//Tamanho
			0,;									//Decimal
			"Sit.Final",;			    		//Titulo
			"Sit.Final",;			    		//Titulo
			"Sit.Final",;			    		//Titulo
			"Situação Final",;			    		//Titulo
			"Situação Final",;			    		//Titulo
			"Situação Final",;			    		//Titulo
			"",;								//Picture
			"",;								//VALID
			cUsadoObr,;							//USADO
			"'8'",;								//RELACAO
			"",;								//F3
			1,;									//NIVEL
			cReservObr,;						//RESERV
			"","","","S","",;					//CHECK, TRIGGER, PROPRI, BROWSE, VISUAL
			"","","Pertence('123456789A')",;							//CONTEXT, OBRIGAT, VLDUSER
			"1=Aprovado;2=Reprov.Nota;3=Reprov.Falta;4=Reprov.Exame;5=Trancado;6=Dispensado;7=Cancelado;8=Cursando;9=Exame;A=A Cursar","1=Aprovado;2=Reprov.Nota;3=Reprov.Falta;4=Reprov.Exame;5=Trancado;6=Dispensado;7=Cancelado;8=Cursando;9=Exame;A=A Cursar","1=Aprovado;2=Reprov.Nota;3=Reprov.Falta;4=Reprov.Exame;5=Trancado;6=Dispensado;7=Cancelado;8=Cursando;9=Exame;A=A Cursar",;							//CBOX, CBOX SPA, CBOX ENG
			"","","","","","S"})				//PICTVAR, WHEN, INIBRW, SXG, FOLDER, PYME


SX3->( dbSetOrder(2) )
if SX3->( !dbSeek("JGL_CODCUR") )
	SX3->( dbSetOrder(1) )
	SX3->( dbSeek("JGM") )
	SX3->( dbSkip(-1) )
	
	while SX3->( !bof() .and. X3_ARQUIVO == "JGL" .and. X3_ORDEM >= "06" )
		RecLock("SX3",.F.)
		SX3->X3_ORDEM := Soma1(Soma1(SX3->X3_ORDEM))
		SX3->( msUnlock() )
		SX3->( dbSkip(-1) )
	end
endif

aAdd(aSX3,{	"JGL",;								//Arquivo
			"06",;								//Ordem
			"JGL_CODCUR",;						//Campo
			"C",;								//Tipo
			6,;									//Tamanho
			0,;									//Decimal
			"Curso Vigent",;				    //Titulo
			"Curso Vigent",;				    //Titulo
			"Curso Vigent",;				    //Titulo
			"Curso Vigente",;				    //Titulo
			"Curso Vigente",;				    //Titulo
			"Curso Vigente",;				    //Titulo
			"@!",;								//Picture
			'AC500READ()',;				     	//VALID
			cUsadoObr,;							//USADO
			'',;                            	//RELACAO
			"JAH",;								//F3
			1,;									//NIVEL
			cReservObr,;						//RESERV
			"","S","","S","",;					//CHECK, TRIGGER, PROPRI, BROWSE, VISUAL
			"","","",;							//CONTEXT, OBRIGAT, VLDUSER
			"","","",;							//CBOX, CBOX SPA, CBOX ENG
			"","","","","","S"})				//PICTVAR, WHEN, INIBRW, SXG, FOLDER, PYME

aAdd(aSX3,{	"JGL",;								//Arquivo
			"07",;								//Ordem
			"JGL_DESCUR",;						//Campo
			"C",;								//Tipo
			60,;								//Tamanho
			0,;									//Decimal
			"Descrição",;					    //TITULO
			"Descrição",;					    //TITULO
			"Descrição",;					    //TITULO
			"Descrição",;					    //TITULO
			"Descrição",;					    //TITULO
			"Descrição",;					    //TITULO
			"@S30",;							//Picture
			"",;				            	//VALID
			cUsadoOpc,;							//USADO
			"",;								//RELACAO
			"",;								//F3
			1,;									//NIVEL
			cReservOpc,;						//RESERV
			"","","","S","V",;					//CHECK, TRIGGER, PROPRI, BROWSE, VISUAL
			"V","","",;							//CONTEXT, OBRIGAT, VLDUSER
			"","","",;							//CBOX, CBOX SPA, CBOX ENG
			"","","","","","S"})				//PICTVAR, WHEN, INIBRW, SXG, FOLDER, PYME

aAdd(aSX3,{	"JGL",;							  												//Arquivo
			"20",;						  													//Ordem
			"JGL_SITFIM",;					   												//Campo
			"C",;						  													//Tipo
			1,;																				//Tamanho
			0,;								  												//Decimal
			"Sit. Final",;					  												//TITULO
			"Sit. Final",;					   												//TITULO SPA
			"Final status",;																//TITULO ENG
			"Situacao final no curso",;		  										        //Descricao 
			"Situacion final en curso",;	   										  	    //Descricao SPA
			"Course final status",;														    //Descricao ENG
			"9",;																			//Picture
			"Pertence('123456789')",; 											           	//VALID
			cUsadoObr,;																		//USADO
			"",;																			//RELACAO
			"",;																			//F3
			1,;																				//NIVEL
			cReservObr,;																	//RESERV
			"","","","","",;																//CHECK, TRIGGER, PROPRI, BROWSE, VISUAL
			"","","",;																     	//CONTEXT, OBRIGAT, VLDUSER
		   	"1=Trancado;2=Formado;3=Cancelado;4=Desistencia;5=Obito;6=Debitos Financeiro;7=Integralizado;8=Cursando;9=Ativo Não",; //CBOX,
		 	"1=Interrumpido;2=Graduado;3=Anulado;4=Desistencia;5=Fallecimiento;6=Deudas;7=Integralizado;8=Cursando;9=Ativo Não",;  //CBOX SPA,
		 	"1=Failed;2=Graduated;3=Cancelled;4=Quit;5=Death;6=Financial Debit;7=Paid in;8=Attending;9=Ativo Não",; //CBOX ENG							  
            "","","","","","S"})			  												//PICTVAR, WHEN, INIBRW, SXG, FOLDER, PYME

aAdd(aSX3,{	"JGL",;								//Arquivo
			"10",;								//Ordem
			"JGL_TURNO",;						//Campo
			"C",;								//Tipo
			3,;									//Tamanho
			0,;									//Decimal
			"Turno",;						    //Titulo
			"Turno",;						    //Titulo
			"Turno",;						    //Titulo
			"Turno",;						    //Titulo
			"Turno",;						    //Titulo
			"Turno",;						    //Titulo
			"@!",;								//Picture
			'ExistCpo("SX5","F5"+M->JGL_TURNO) .And. AC500VlTur()',;				     	//VALID
			cUsadoObr,;							//USADO
			'',;                            	//RELACAO
			"F5",;								//F3
			1,;									//NIVEL
			cReservObr,;						//RESERV
			"","S","","S","",;					//CHECK, TRIGGER, PROPRI, BROWSE, VISUAL
			"","","",;							//CONTEXT, OBRIGAT, VLDUSER
			"","","",;							//CBOX, CBOX SPA, CBOX ENG
			"","","","","","S"})				//PICTVAR, WHEN, INIBRW, SXG, FOLDER, PYME
			
aAdd(aSX3,{	"JGL",;								//Arquivo
			"21",;		//Ordem
			"JGL_PERLET",;						//Campo
			"C",;								//Tipo
			2,;									//Tamanho
			0,;									//Decimal
			"Periodo Let ",;		    		//Titulo
			"Periodo Let ",;		    		//Titulo
			"Periodo Let ",;		    		//Titulo
			"Periodo Letivo",;		    		//Titulo
			"Periodo Letivo",;		    		//Titulo
			"Periodo Letivo",;		    		//Titulo
			"@!",;								//Picture
			"",;								//VALID
			cUsadoOpc,;							//USADO
			"",;								//RELACAO
			"",;								//F3
			1,;									//NIVEL
			cReservOpc,;						//RESERV
			"","","","","",;					//CHECK, TRIGGER, PROPRI, BROWSE, VISUAL
			"","","",;							//CONTEXT, OBRIGAT, VLDUSER
			"","","",;							//CBOX, CBOX SPA, CBOX ENG
			"","","","","","S"})				//PICTVAR, WHEN, INIBRW, SXG, FOLDER, PYME

SX3->(DBSetOrder(1))
SX3->( dbSeek("JAF") )
while SX3->( !eof() .and. Alltrim(X3_ARQUIVO) == "JAF" )
	cOrdem := SX3->X3_ORDEM
	SX3->( dbSkip() )
end 
cOrdem := Soma1(cOrdem)
aAdd(aSX3,{	"JAF",;								//Arquivo
			cOrdem,;							//Ordem
			"JAF_PRODES",;						//Campo
			"C",;								//Tipo
			30,;								//Tamanho
			0,;									//Decimal
			"Desc. Prod.",;					    //Titulo
			"Desc. Prod.",;					    //Titulo
			"Desc. Prod.",;					    //Titulo
			"Desc. Prod.",;					    //Titulo
			"Desc. Prod.",;				    	//Titulo
			"Desc. Prod.",;					    //Titulo
			"@!",;								//Picture
			'',;				   				//VALID
			cUsadoOpc,;							//USADO
			'If(!Inclui, Posicione("SB1",1,xFilial("SB1")+M->JAF_PRODUT,"B1_DESC"), "")',; //RELACAO
			"",;								//F3
			1,;									//NIVEL
			cReservOpc,;						//RESERV
			"","","S","N","V",;					//CHECK, TRIGGER, PROPRI, BROWSE, VISUAL
			"V","","",;							//CONTEXT, OBRIGAT, VLDUSER
			"","","",;							//CBOX, CBOX SPA, CBOX ENG
			"","","","","1","S"})				//PICTVAR, WHEN, INIBRW, SXG, FOLDER, PYME
			


/******************************************************************************************
Grava informacoes do array no banco de dados
******************************************************************************************/
ProcRegua(Len(aSX3))

SX3->(DbSetOrder(2))	

For i:= 1 To Len(aSX3)
	lSX3	:= .F.
	If !Empty(aSX3[i][1])

		If !dbSeek(aSX3[i,3])
			RecLock("SX3",.T.)		
		Else
			RecLock("SX3",.F.) 
			lSX3	:= .T.		
		EndIf

		
		If !(aSX3[i,1]$cAlias)
			cAlias += aSX3[i,1]+"/"
			if aScan(aArqUpd, aSX3[i,1] ) == 0
				aAdd(aArqUpd,aSX3[i,1])
			endif
		EndIf

		For j:=1 To Len(aSX3[i])
			If FieldPos(aEstrut[j])>0 .And. aSX3[i,j] != NIL
				If ! (lSX3 .and. aEstrut[j] == "X3_ORDEM")
					FieldPut(FieldPos(aEstrut[j]),aSX3[i,j])
				EndIf	
			EndIf
		Next j
		MsUnLock()
		IncProc("Atualizando Dicionario de Dados...")

	EndIf
Next i
                  
   
if SX3->( dbSeek( "JCG_DATA" ) )
	RecLock("SX3",.F.)
	SX3->X3_VALID	:= "Ac590Aula() .AND. A590ValDat()"
	SX3->(MsUnlock())
endif 

if SX3->( dbSeek( "JDB_SUBTUR" ) )
	RecLock("SX3",.F.)
	SX3->X3_VALID	:= "AC760Chav()"
	SX3->X3_WHEN	:= "INCLUI"
	SX3->(MsUnlock())
endif 
           
if SX3->( dbSeek( "JCG_SUBTUR" ) )
	RecLock("SX3",.F.)
	SX3->X3_VALID	:= "AC590Aula() .and. ACA590ALU(.t.)"
	SX3->X3_WHEN	:= "INCLUI"
	SX3->(MsUnlock())
endif 
 
  

         
if SX3->( dbSeek( "JA9_TPCAND" ) )
	RecLock("SX3",.F.)
	SX3->X3_VALID	:= 'Pertence("123")'
	SX3->X3_CBOX	:= "1=Destro;2=Canhoto;3=Geral"	
	SX3->X3_CBOXSPA	:= "1=Diestro;2=Zurdo;3=General"	
	SX3->X3_CBOXENG	:= "1=Right Hd.;2=Left Hd.;3=General"	
	SX3->X3_TITULO	:= "Particular."
	SX3->X3_TITENG	:= "Particular."
	SX3->X3_TITSPA	:= "Particular."
	SX3->X3_DESCRIC	:= "Particularidade"
	SX3->X3_DESCSPA	:= "Particularidade"
	SX3->X3_DESCENG	:= "Particularidade"	
	SX3->(MsUnlock())
endif


if SX3->( dbSeek("JD2_ITEM") ) .AND. SX3->X3_TAMANHO != 3
	RecLock("SX3",.F.)
	SX3->X3_TAMANHO := 3
	SX3->( msUnlock() )
endif

if SX3->( dbSeek("JBL_ITEM") ) .AND. SX3->X3_TAMANHO != 3
	RecLock("SX3",.F.)
	SX3->X3_TAMANHO := 3
	SX3->( msUnlock() )
	AADD(aArqUpd,"JBL")
endif
               
if SX3->(dbSeek('JAV_POSICA'))  
	 if RecLock('SX3',.F.)
	 	SX3->X3_TITULO  :=  'Pos. Curso'
		SX3->X3_TITSPA  :=  'Pos. Curso'
		SX3->X3_TITENG  :=  'Pos. Curso'
		SX3->X3_DESCRIC :=  'Classificacao por Curso'
		SX3->X3_DESCSPA :=  'Classificacao por Curso'
		SX3->X3_DESCENG :=  'Classificacao por Curso'
	 	SX3->(msUnlock())
	 endif
endif 

Aadd( aCamposAl, "JA1_CEP   " ) 
Aadd( aCamposAl, "JA1_CEPPRF" )
Aadd( aCamposAl, "JA2_CEP   " )
Aadd( aCamposAl, "JA2_CEPPRF" )
Aadd( aCamposAl, "JA3_CEP   " )
Aadd( aCamposAl, "JA4_CEP   " )
Aadd( aCamposAl, "JCL_CEP   " )
Aadd( aCamposAl, "JCR_CEP   " )
Aadd( aCamposAl, "JCR_CEPPRF" )
Aadd( aCamposAl, "JHP_CEP   " )
Aadd( aCamposAl, "JC1_CEP   " )

for i := 1 to len(aCamposAl)
	If SX3->( DbSeek(aCamposAl[i]) ) .And. SX3->X3_F3 <> "JC2_CT"
		RecLock("SX3", .F.)
		SX3->X3_F3 := "JC2_CT"
		SX3->( MsUnlock() )
	Endif

next i

//alteracao de tamanho de campo RG de 10 para 15
if SX3->( dbSeek("JA1_RG") ) .AND. !SX3->X3_TAMANHO == 15
	RecLock("SX3",.F.)
	SX3->X3_TAMANHO := 15
	SX3->( msUnlock() )
	AADD(aArqUpd,"JA1")
endif

if SX3->( dbSeek("JA2_RG") ) .AND. !SX3->X3_TAMANHO == 15
	RecLock("SX3",.F.)
	SX3->X3_TAMANHO := 15
	SX3->( msUnlock() )
	AADD(aArqUpd,"JA2")
endif

if SX3->( dbSeek("JBJ_RG") ) .AND. !SX3->X3_TAMANHO == 15
	RecLock("SX3",.F.)
	SX3->X3_TAMANHO := 15
	SX3->( msUnlock() )
	AADD(aArqUpd,"JBJ")
endif

if SX3->( dbSeek("JC1_RG") ) .AND. !SX3->X3_TAMANHO == 15
	RecLock("SX3",.F.)
	SX3->X3_TAMANHO := 15
	SX3->( msUnlock() )
	AADD(aArqUpd,"JC1")
endif

if SX3->( dbSeek("JCR_RG") ) .AND. !SX3->X3_TAMANHO == 15
	RecLock("SX3",.F.)
	SX3->X3_TAMANHO := 15
	SX3->( msUnlock() )
	AADD(aArqUpd,"JCR")
endif

if SX3->( dbSeek("JHH_CODEXT") ) .AND. !SX3->X3_TAMANHO == 15
	RecLock("SX3",.F.)
	SX3->X3_TAMANHO := 15
	SX3->( msUnlock() )
	AADD(aArqUpd,"JHH")
endif

if SX3->( dbSeek("JHP_RG") ) .AND. !SX3->X3_TAMANHO == 15
	RecLock("SX3",.F.)
	SX3->X3_TAMANHO := 15
	SX3->( msUnlock() )
	AADD(aArqUpd,"JHP")
endif
       
if SX3->( dbSeek("JBR_SUBTUR") ) 
	RecLock("SX3",.F.)
	SX3->X3_TRIGGER := "S"
	SX3->( msUnlock() )
endif
 
if SX3->( dbSeek("JAE_DESCME") ) 
	RecLock("SX3",.F.)
	SX3->X3_USADO := cUsadoOpc
	SX3->X3_RESERV := cReservOpc	
	SX3->( msUnlock() )
endif
          
aCamposAl := {}            
//alteracoes dos campos nao usado
Aadd( aCamposAl, "JDA_FILIAL" )
Aadd( aCamposAl, "JDA_CODCUR" ) 
Aadd( aCamposAl, "JDA_PERLET" )
Aadd( aCamposAl, "JDA_TURMA" )
Aadd( aCamposAl, "JDA_HABILI" )
Aadd( aCamposAl, "JDA_CODDIS" )
Aadd( aCamposAl, "JDA_CODAVA" )

for i := 1 to len(aCamposAl)
	If SX3->( DbSeek(aCamposAl[i]) ) .And. SX3->X3_USADO <> cUsadoNao
		RecLock("SX3", .F.)
		SX3->X3_USADO := cUsadoNao
		SX3->X3_RESERV := cReservNao		
		SX3->( MsUnlock() )
	Endif

next i

Return 
            

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³GEAtuSX6  ³ Autor ³Karen Honda           ³ Data ³ 11/Mai/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX6 - Parametros    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao GE                                             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function GEAtuSX6(cCodFilial)

Local aSX6   := {}					//Array que contera os dados dos gatilhos
Local aEstrut:= {}					//Array que contem a estrutura da tabela SX6
Local i      := 0					//Contador para laco
Local j      := 0					//Contador para laco
Local lExist := .F.
/*********************************************************************************************
Define a estrutura da tabela SX6
*********************************************************************************************/
aEstrut:= { "X6_FILIAL","X6_VAR","X6_TIPO","X6_DESCRIC","X6_DSCSPA","X6_DSCENG","X6_DESC1","X6_DSCSPA1",;
			"X6_DSCENG1","X6_DESC2","X6_DSCSPA2","X6_DSCENG2","X6_CONTEUD","X6_CONTSPA",;
			"X6_CONTENG","X6_PROPRI","X6_PYME"}

                
aAdd(aSx6,{"  ",;											//Filial
		"MV_ACFISES",;											//Var
		"L",;                 									//Tipo
		"Condição especial de filtro   ",; 	 					//Descric
		"Condição especial de filtro    ",; 	   				//Descric
		"Condição especial de filtro   ",; 						//Descric
		"notas fiscais ",; 										//Desc1
		"notas fiscais ",; 										//Desc1
		"notas fiscais ",;										//Desc1
		"",; 											   		//Desc2
		"",;											   		//DscSpa2
		"",;													//DscEng2
		"F",;													//Conteud
		"F",;											 		//ContSpa
		"F",;											  		//ContEng
		"S",;													//Propri		
		"S"})													//Pyme
                    
aAdd(aSx6,{"  ",;											//Filial
		"MV_ACVERGDS",;											//Var
		"L",;                 									//Tipo
		"Verifica conflitos em outras grades",; 	  			//Descric
		"Verifica conflitos em outras grades",; 		//Descric
		"Verifica conflitos em outras grades",; 		//Descric
		"",;											//Desc1
		"",;											//Desc1
		"",;											//Desc1
		"",; 													//Desc2
		"",;													//DscSpa2
		"",;													//DscEng2
		"F",;													//Conteud
		"F",;													//ContSpa
		"F",;													//ContEng
		"S",;													//Propri		
		"S"})													//Pyme

aAdd(aSx6,{"  ",;											//Filial
		"MV_ACBLDLB",;											//Var
		"L",;                 									//Tipo
		"Permite a exclusao de titulos?",; 	  			//Descric
		"Permite a exclusao de titulos?",; 		//Descric
		"Permite a exclusao de titulos?",; 		//Descric
		"",;											//Desc1
		"",;											//Desc1
		"",;											//Desc1
		"",; 													//Desc2
		"",;													//DscSpa2
		"",;													//DscEng2
		"F",;													//Conteud
		"F",;													//ContSpa
		"F",;													//ContEng
		"S",;													//Propri		
		"S"})													//Pyme

//parametro digitacao de historico
aAdd(aSX6,{	"  ",;											//Filial
			"MV_ACDGHIS",;																//Parametro			 		
			"L",;																		//Tipo
			"Indica se a inclusao de disciplinas na digitacao do historico",;			//Descricao
			"",;																		//Descricao
			"",;																		//Descricao
			" do aluno deve alterar o curriculo (.T.) ou gerar disciplinas","","",;		//Descricao1,Descricao SPA1, Descricao ENG1
			" externas para o aluno (.F.)","","",;										//Descricao2,Descricao SPA2, Descricao ENG2
			"F","F","F",;						  										//Conteudo, Conteudo SPA, Conteudo ENG
			"S","S"})																	//Propri, PYME

aAdd(aSX6,{	"  ",;											//Filial
			"MV_HISAVA",;																//Parametro			 		
			"L",;																		//Tipo
			"Indica se a inclusao de nota no historico digitavel será por ",;			//Descricao
			"",;																		//Descricao
			"",;																		//Descricao
			" Avaliação, cadastrando todas as avalia'~oes ou será por nota","","",;		//Descricao1,Descricao SPA1, Descricao ENG1
			" unica (Padrão) (.T.) para Avaliação, (.F.) Nota unica","","",;			//Descricao2,Descricao SPA2, Descricao ENG2
			"T","T","T",;						  										//Conteudo, Conteudo SPA, Conteudo ENG
			"S","S"})																	//Propri, PYME
                         
/*********************************************************************************************
Realiza a gravacao das informacoes do array na tabela SX6
*********************************************************************************************/
ProcRegua(Len(aSX6))

dbSelectArea("SX6")
SX6->(DbSetOrder(1))	
For i:= 1 To Len(aSX6)
	lExist := .F.
	If !Empty(aSX6[i][2])
		If !DbSeek(aSX6[i,1]+aSX6[i,2])
			RecLock("SX6",.T.)
		Else	
			RecLock("SX6",.F.)
			lExist := .T.
		Endif	
		For j:=1 To Len(aSX6[i])
			If !Empty(FieldName(FieldPos(aEstrut[j])))
				If ! (lExist .and. aEstrut[j] == "X6_CONTEUD")
					FieldPut(FieldPos(aEstrut[j]),aSX6[i,j])
				EndIf	
			EndIf
		Next j
		MsUnLock()
		IncProc("Atualizando Parametros...")
	EndIf
Next i
            

If SX6->( DBSeek("  " + "MV_ACDGHIS"))
	Reclock("SX6",.F.)
	SX6->X6_CONTEUD := ".F."
	SX6->X6_CONTSPA := ".F."
	SX6->X6_CONTENG := ".F."
    SX6->(MsUnlock())
EndIf

Return(.T.)

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³GEAtuSX7  ³ Autor ³Karen Honda           ³ Data ³ 11/Mai/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX7 - Gatilhos      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao GE                                             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function GEAtuSX7()

Local aSX7   := {}					//Array que contera os dados dos gatilhos
Local aEstrut:= {}					//Array que contem a estrutura da tabela SX7
Local i      := 0					//Contador para laco
Local j      := 0					//Contador para laco
/*********************************************************************************************
Define a estrutura da tabela SX7
*********************************************************************************************/
aEstrut:= { "X7_CAMPO","X7_SEQUENC","X7_REGRA","X7_CDOMIN","X7_TIPO","X7_SEEK","X7_ALIAS",;
			"X7_ORDEM","X7_CHAVE","X7_CONDIC","X7_PROPRI"}
//melhoria subturma
aAdd(aSX7,{	"JBR_SUBTUR",;			 												  				//Campo
			"001",;																	  				//Sequencia
			"JBL->JBL_MATPRF",;														  				//Regra
			"JBR_MATPRF",;      													  				//Campo Dominio
			"P",;              														  				//Tipo
			"S",;  																	  				//Posiciona?
			"JBL",;																	  				//Alias
			16,;																		  			//Ordem do Indice
			'xFilial("JBL")+M->(JBR_CODCUR+JBR_PERLET+JBR_HABILI+JBR_TURMA+JBR_SUBTUR+JBR_CODDIS)',;//Chave
			"!Empty(M->JBR_SUBTUR)",;												 				//Condição
			"S"})																	 				//Proprietario

aAdd(aSX7,{	"JBR_SUBTUR",;			 			//Campo
			"002",;								//Sequencia
			"SRA->RA_NOME",;					//Regra
			"JBR_NOME",;	      				//Campo Dominio
			"P",;              					//Tipo
			"S",;  								//Posiciona?
			"SRA",;								//Alias
			1,;									//Ordem do Indice
			'xFilial("SRA")+M->JBR_MATPRF',;	//Chave
			"!Empty(M->JBR_SUBTUR)",;			//Condição
			"S"})								//Proprietario
// correção gatilho 009 da JBL_CODDIS
aAdd(aSX7,{	"JBL_CODDIS",;			 			//Campo
			"009",;								//Sequencia
			"JAS->JAS_CARGA",;					//Regra
			"JBL_CARGA",;	      				//Campo Dominio
			"P",;              					//Tipo
			"S",;  								//Posiciona?
			"JAS",;								//Alias
			2,;									//Ordem do Indice
			'XFilial("JAS")+M->JBK_CODCUR+M->JBK_PERLET+M->JBK_HABILI+M->JBL_CODDIS',;	//Chave
			"",;								//Condição
			"S"})								//Proprietario
                                  
//melhoria digitacao de historico
aAdd(aSX7,{	"JGL_CODCUR",;			 												  //Campo
			"001",;																	  //Sequencia
			"JAH->JAH_DESC",;														  //Regra
			"JGL_DESCUR",;      													  //Campo Dominio
			"P",;              														  //Tipo
			"S",;  																	  //Posiciona?
			"JAH",;																	  //Alias
			1,;																		  //Ordem do Indice
			"xFilial('JAH')+M->JGL_CODCUR",;										  //Chave
			"",;																	  //Condi
			"S"})																	  //Proprietario
              
                            
//melhoria nota fiscal
aAdd(aSX7,{	"JAF_PRODUT",;			 												//Campo
			"001",;																	//Sequencia
			"SB1->B1_DESC",;														//Regra
			"JAF_PRODESC",;      													//Campo Dominio
			"P",;              														//Tipo
			"S",;  																	//Posiciona?
			"SB1",;																	//Alias
			1,;																		//Ordem do Indice
			"xFilial('SB1')+M->JAF_PRODUT",;										//Chave
			"",;												 					//Condi
			"S"})																	//Proprietario
               
//melhoria requerimento por grupo de curso
aAdd(aSX7,{	"JBF_GRUPO ",;			 			//Campo
			"001",;								//Sequencia
			"Tabela('FC', M->JBF_GRUPO, .F.)",;	//Regra
			"JBF_DGRUPO",;      				//Campo Dominio
			"P",;              					//Tipo
			"N",;  								//Posiciona?
			"",;								//Alias
			0,;									//Ordem do Indice
			"",;								//Chave
			"",;								//Condicao
			"S"})								//proprietario

//melhoria disciplina mestre              
aAdd(aSX7,{	"JAE_DISMES",;			 												  //Campo
			"001",;																	  //Sequencia
			"TABELA('JM',JAE_DISMES,.F.)",;											  //Regra
			"JAE_DESCME",;      													  //Campo Dominio
			"P",;              														  //Tipo
			"N",;  																	  //Posiciona?
			"",;																	  //Alias
			0,;																		  //Ordem do Indice
			"",;																	  //Chave
			"",;																	  //Condi
			"S"})	

//alteracao do gatilho da descricao para posicionar na bolsa ativa
aAdd(aSX7,{	"JC5_TIPBOL",;			 												  				//Campo
			"001",;																	  				//Sequencia
			"JC4->JC4_DESC",;														  				//Regra
			"JC5_DTIPBO",;      													  				//Campo Dominio
			"P",;              														  				//Tipo
			"S",;  																	  				//Posiciona?
			"JC4",;																	  				//Alias
			3,;	    																	  			//Ordem do Indice
			'xFilial("JC4") + "1" + M->JC5_TIPBOL',;												//Chave
			" ",;												 									//Condição
			"S"})																	 				//Proprietario

//alteracao do gatilho da versao para posicionar na bolsa ativa
aAdd(aSX7,{	"JC5_TIPBOL",;			 												  				//Campo
			"005",;																	  				//Sequencia
			"JC4->JC4_VERSAO",;														  				//Regra
			"JC5_VERBOL",;      													  				//Campo Dominio
			"P",;              														  				//Tipo
			"S",;  																	  				//Posiciona?
			"JC4",;																	  				//Alias
			3,;	    																	  			//Ordem do Indice
			'xFilial("JC4") + "1" + M->JC5_TIPBOL',;												//Chave
			" ",;												 									//Condição
			"S"})																	 				//Proprietario


/*********************************************************************************************
Realiza a gravacao das informacoes do array na tabela SX7
*********************************************************************************************/
ProcRegua(Len(aSX7))

dbSelectArea("SX7")
SX7->(DbSetOrder(1))	
For i:= 1 To Len(aSX7)
	If !Empty(aSX7[i][1])
		If !DbSeek(aSX7[i,1]+aSX7[i,2])
			RecLock("SX7",.T.)
		Else	
			RecLock("SX7",.F.)
		Endif	
		For j:=1 To Len(aSX7[i])
			If !Empty(FieldName(FieldPos(aEstrut[j])))
				FieldPut(FieldPos(aEstrut[j]),aSX7[i,j])
			EndIf
		Next j
		MsUnLock()
		IncProc("Atualizando Gatilhos...")
	EndIf
Next i

Return(.T.)

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³GEAtuSIX  ³ Autor ³karen Honda           ³ Data ³ 11/Mai/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SIX - Indices       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao GE                                             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function GEAtuSIX()
//INDICE ORDEM CHAVE DESCRICAO DESCSPA DESCENG PROPRI F3 NICKNAME SHOWPESQ
Local lSix      := .F.                      //Verifica se houve atualizacao
Local aSix      := {}						//Array que armazenara os indices
Local aEstrut   := {}				        //Array com a estrutura da tabela SiX
Local i         := 0 						//Contador para laco
Local j         := 0 						//Contador para laco
Local cAlias    := ''						//Alias para tabelas
Local lDelInd   := .F.
Local lTem 		:= .F.
Local cOrd		:= ''

/*********************************************************************************************
Define estrutura do array
*********************************************************************************************/
aEstrut:= {"INDICE","ORDEM","CHAVE","DESCRICAO","DESCSPA","DESCENG","PROPRI","F3",;
		   "NICKNAME","SHOWPESQ"}

//melhoria apontamento de faltas por professor
aAdd(aSIX,{"JCG",;   											//Indice
			"1",;                 								//Ordem
			"JCG_FILIAL+JCG_CODCUR+JCG_PERLET+JCG_HABILI+JCG_TURMA+DTOS(JCG_DATA)+JCG_ITEM+JCG_DISCIP+JCG_CODAVA+JCG_SUBTUR+JCG_MATPRF",;//Chave
			"Curso Vigent + Per. Letivo + Habilitacao + Turma + Data + Aula + Cod. Discip + Cod. Avaliacao + Cod. Subturma + Cod. Professor",;//Descicao Port.
			"Curso Vigent + Per. Letivo + Habilitacao + Turma + Data + Aula + Cod. Discip + Cod. Avaliacao + Cod. Subturma + Cod. Professor",;//Descicao Port.
			"Curso Vigent + Per. Letivo + Habilitacao + Turma + Data + Aula + Cod. Discip + Cod. Avaliacao + Cod. Subturma + Cod. Professor",;//Descicao Port.
			"S",; 												//Proprietario
			"",;  												//F3
			"",;  												//NickName
			"S"}) 												//ShowPesq     
               

aAdd(aSIX,{"JCW",;   											//Indice
			"1",;                 								//Ordem
	   		"JCW_FILIAL+JCW_LOTE+JCW_NUMRA+DTOS(JCW_DATA)+JCW_ITEM",;//Chave
	   		"Num. do Lote + RA + Data + Aula",;					//Descicao Port.
	   		"Num. do Lote + RA + Data + Aula",;					//Descicao Port.
	   		"Num. do Lote + RA + Data + Aula",;					//Descicao Port.
			"S",; 												//Proprietario
	   		"",;  												//F3
	   		"",;  												//NickName
	   		"S"}) 												//ShowPesq  


aAdd(aSIX,{"JCH",;   											//Indice
	 		"1",;                 								//Ordem
	 		"JCH_FILIAL+JCH_NUMRA+JCH_CODCUR+JCH_PERLET+JCH_HABILI+JCH_TURMA+DTOS(JCH_DATA)+JCH_ITEM+JCH_DISCIP+JCH_CODAVA+JCH_MATPRF",;//Chave
			"RA + Cod.Curso + Per. Letivo + Habilitacao + Turma + Data + Aula + Cod. Discip. + Cod. Avaliacao + Cod. Professor",;//Descicao Port.
			"RA + Cod.Curso + Per. Letivo + Habilitacao + Turma + Data + Aula + Cod. Discip. + Cod. Avaliacao + Cod. Professor",;//Descicao Port.
			"RA + Cod.Curso + Per. Letivo + Habilitacao + Turma + Data + Aula + Cod. Discip. + Cod. Avaliacao + Cod. Professor",;//Descicao Port.
			"S",; 												//Proprietario
	   		"",;  												//F3
			"",;  												//NickName
			"S"}) 												//ShowPesq  

aAdd(aSIX,{"JCH",;   											//Indice
			"3",;                 								//Ordem
	   		"JCH_FILIAL+JCH_CODCUR+JCH_PERLET+JCH_HABILI+JCH_TURMA+DTOS(JCH_DATA)+JCH_ITEM+JCH_DISCIP+JCH_CODAVA+JCH_MATPRF+JCH_NUMRA",;//Chave
	   		"Cod.Curso + Per. Letivo + Habilitacao + Turma + Data + Aula + Cod. Discip. + Cod. Avaliacao + Cod. Professor + RA",;//Descicao Port.
	   		"Cod.Curso + Per. Letivo + Habilitacao + Turma + Data + Aula + Cod. Discip. + Cod. Avaliacao + Cod. Professor + RA",;//Descicao Port.
	   		"Cod.Curso + Per. Letivo + Habilitacao + Turma + Data + Aula + Cod. Discip. + Cod. Avaliacao + Cod. Professor + RA",;//Descicao Port.
	   		"S",; 												//Proprietario
	   		"",;  												//F3
	   		"",;  												//NickName
	   		"S"}) 												//ShowPesq  
              
aAdd(aSIX,{"JCH",;   											//Indice
	   		"4",;                 								//Ordem
	   		"JCH_FILIAL+JCH_NUMRA+JCH_CODCUR+JCH_PERLET+JCH_HABILI+JCH_TURMA+DTOS(JCH_DATA)+JCH_DISCIP+JCH_MATPRF+JCH_HORA1",;//Chave
	   		"RA+Cod.Curso + Per. Letivo + Habilitacao + Turma + Data + Cod. Discip. + Cod. Professor + Hora 1",;//Descicao Port.
	   		"RA+Cod.Curso + Per. Letivo + Habilitacao + Turma + Data + Cod. Discip. + Cod. Professor + Hora 1",;//Descicao Port.
	   		"RA+Cod.Curso + Per. Letivo + Habilitacao + Turma + Data + Cod. Discip. + Cod. Professor + Hora 1",;//Descicao Port.
	   		"S",; 												//Proprietario
	  		"",;  												//F3
	   		"",;  												//NickName
	   		"S"}) 												//ShowPesq  
         
aAdd(aSIX,{"JCH",;   											//Indice
	   		"5",;                 								//Ordem
	   		"JCH_FILIAL+JCH_CODCUR+JCH_PERLET+JCH_HABILI+JCH_TURMA+JCH_DISCIP",;//Chave
	   		"Cod.Curso + Per. Letivo + Habilitacao + Turma + Cod. Discip.",;//Descicao Port.
	   		"Cod.Curso + Per. Letivo + Habilitacao + Turma + Cod. Discip.",;//Descicao Port.
	   		"Cod.Curso + Per. Letivo + Habilitacao + Turma + Cod. Discip.",;//Descicao Port.
	   		"S",; 												//Proprietario
			"",;  												//F3
			"",;  												//NickName
			"S"}) 												//ShowPesq  


aAdd(aSIX,{"JBL",;   											//Indice
	   		"4",;                 								//Ordem
	   		"JBL_FILIAL+JBL_CODDIS+JBL_CODCUR+JBL_PERLET+JBL_HABILI+JBL_TURMA+JBL_MATPRF",;//Chave
	   		"Cod.Discip + Cod.Curso + Per. Letivo + Habilitacao + Turma + Cod. Professor",;//Descicao Port.
	   		"Cod.Discip + Cod.Curso + Per. Letivo + Habilitacao + Turma + Cod. Professor",;//Descicao Port.		"Cod.Discip + Per. Letivo + Habilitacao + Turma + Data + Aula + Cod. Discip. + Cod. Avaliacao + Cod. Professor + RA",;//Descicao Port.
			"Cod.Discip + Cod.Curso + Per. Letivo + Habilitacao + Turma + Cod. Professor",;//Descicao Port.
	   		"S",; 												//Proprietario
	   		"",;  												//F3
	   		"",;  												//NickName
			"S"}) 												//ShowPesq  
           
aAdd(aSIX,{	"JD2",;   																					//Indice
			"3",;                 																		//Ordem
			"JD2_FILIAL+JD2_CODCUR+JD2_PERLET+JD2_HABILI+JD2_TURMA+JD2_DIASEM+JD2_AULA+JD2_SUBTUR",;	//Chave
			"Cod.Curso + Per. Letivo + Habilitacao + Turma + Dia Semana + Sub-Turma ",;					//Descicao Port.
			"Cod.Curso + Per. Letivo + Habilitacao + Turma + Dia Semana + Sub-Turma ",;					//Descicao Port.
			"Cod.Curso + Per. Letivo + Habilitacao + Turma + Dia Semana + Sub-Turma ",;					//Descicao Port.
			"S",; 																						//Proprietario
			"",;  																						//F3
			"",;  																						//NickName
			"S"}) 
			
aAdd(aSIX,{"JD2",;   											//Indice
			"5",;                 								//Ordem
			"JD2_FILIAL+JD2_CODCUR+JD2_PERLET+JD2_HABILI+JD2_TURMA+JD2_CODDIS+JD2_MATPRF+JD2_SUBTUR",;//Chave
			"Cod.Curso + Per. Letivo + Habilitacao + Turma + Cod. Discip + Cod. Professor + Cod. Subturma",;//Descicao Port.
			"Cod.Curso + Per. Letivo + Habilitacao + Turma + Cod. Discip + Cod. Professor + Cod. Subturma",;//Descicao Port.		"Cod.Discip + Per. Letivo + Habilitacao + Turma + Data + Aula + Cod. Discip. + Cod. Avaliacao + Cod. Professor + RA",;//Descicao Port.
			"Cod.Curso + Per. Letivo + Habilitacao + Turma + Cod. Discip + Cod. Professor + Cod. Subturma",;//Descicao Port.
	   		"S",; 												//Proprietario
			"",;  												//F3
	   		"",;  												//NickName
			"S"}) 												//ShowPesq  
           
aAdd(aSIX,{"JD2",;   											//Indice
	   		"6",;                 								//Ordem
	  		"JD2_FILIAL+JD2_CODCUR+JD2_PERLET+JD2_HABILI+JD2_TURMA+JD2_CODDIS+JD2_CODLOC+JD2_CODPRE+JD2_ANDAR+JD2_CODSAL+JD2_DIASEM+JD2_CODHOR+JD2_HORA1+JD2_HORA2",;  														//Chave
	 		"AULA",; 											//Descicao Port.
	  		"AULA",;											//Descicao Spa.
	  		"AULA",;											//Descicao Eng.
	  		"S",; 												//Proprietario
	 		"",;  												//F3
	 		"",;  												//NickName
	 		"S"}) 												//ShowPesq  

aAdd(aSIX,{"JBL",;   											//Indice
			"F",;                 								//Ordem
			"JBL_FILIAL+JBL_CODCUR+JBL_PERLET+JBL_HABILI+JBL_TURMA+JBL_DIASEM+JBL_CODDIS+JBL_SUBTUR+JBL_MATPRF+JBL_ITEM",;//Chave
			"Curso Vigent + Per. Letivo + Habilitacao + Turma + Dia Semana + Cod. Discip + Cod. Subturma + Cod. Prof. + Aula",;//Descicao Port.
			"Curso Vigent + Per. Letivo + Habilitacao + Turma + Dia Semana + Cod. Discip + Cod. Subturma + Cod. Prof. + Aula",;//Descicao Port.
			"Curso Vigent + Per. Letivo + Habilitacao + Turma + Dia Semana + Cod. Discip + Cod. Subturma + Cod. Prof. + Aula",;//Descicao Port.
			"S",; 												//Proprietario
			"",;  												//F3
			"",;  												//NickName
			"S"}) 												//ShowPesq     
                
aAdd(aSIX,{	"JBL",;   										   													  //Indice
			"G",;                 							   													  //Ordem
			"JBL_FILIAL+JBL_CODCUR+JBL_PERLET+JBL_HABILI+JBL_TURMA+JBL_SUBTUR+JBL_CODDIS",; //Chave
			"Cod.Curso+Per. Letivo+Habilitacao+Turma+Sub-Turma+Cod. Discip",;		        //Descicao Port.
			"Cod.Curso+Per. Lectivo+Habilitacion+Grupo+Sub Grupo+Cod. Materia",;		    //Descicao Esp.
			"Course Code+School Year+Qualificat.+Class+Sub Class+Subj. Code",;		        //Descicao Ing.
			"S",; 																		    //Proprietario
			"",;  																			//F3
			"",;  																			//NickName
			"S"}) 												                            //ShowPesq  
                  
aAdd(aSIX,{"JDA",;   									   		//Indice
	   		"6",;                 								//Ordem
			"JDA_FILIAL+JDA_CODCUR+JDA_PERLET+JDA_HABILI+JDA_TURMA+JDA_CODDIS+JDA_CODAVA+JDA_SUBTUR+JDA_ATIVID",;//Chave
			"Cod.Curso + Per. Letivo + Habilitacao + Turma + Cod.Discip + Cod. Avali + Cod. Subturma + Ativid",;//Descicao Port.
			"Cod.Curso + Per. Letivo + Habilitacao + Turma + Cod.Discip + Cod. Avali + Cod. Subturma + Ativid",;//Descicao Port.	
			"Cod.Curso + Per. Letivo + Habilitacao + Turma + Cod.Discip + Cod. Avali + Cod. Subturma + Ativid",;//Descicao Port.
			"S",; 												//Proprietario
			"",;  												//F3
			"",;  												//NickName
			"S"}) 												//ShowPesq  
                   
aAdd(aSIX,{"JC7",;   											//Indice
	   		"E",;                 								//Ordem
			"JC7_FILIAL+JC7_NUMRA+JC7_CODCUR+JC7_PERLET+JC7_HABILI+JC7_TURMA+JC7_SUBTUR",;//Chave
			"Numero RA+Cod.Curso+Per. Letivo+Habilitacao+Turma+Sub-Turma",;//Descicao Port.
			"Numero RA+Cod.Curso+Per. Letivo+Habilitacao+Turma+Sub-Turma",;//Descicao Port.	
			"Numero RA+Cod.Curso+Per. Letivo+Habilitacao+Turma+Sub-Turma",;//Descicao Port.
			"S",; 												//Proprietario
			"",;  												//F3
			"",;  												//NickName
			"S"}) 												//ShowPesq  
                      
//melhoria nota fiscal
aAdd(aSIX,{"JJ1",;   															   		//Indice
			"3",;                 														//Ordem
			"JJ1_FILIAL+JJ1_LOTE+JJ1_NUMPRO",;											//Chave
			"LOTE+Numero do Processo",;													//Descicao Port.
			"LOTE+Numero do Processo",;					   								//Descicao Port.
			"LOTE+Numero do Processo",;													//Descicao Port.
			"S",; 																		//Proprietario
			"",;  																		//F3
			"",;  																		//NickName
			"S"}) 																		//ShowPesq  		

aAdd(aSIX,{"JJ2",;                                                                      	//Indice
			"1",;                                                                           //Ordem
	   		"JJ2_FILIAL+JJ2_NUMRA+JJ2_CURSO+JJ2_NUMPRO+JJ2_CLIENT",;						//Chave
	   		"Numero Ra+Curso e periodo+Numero do processo+Cliente",;						//Descicao Port.
	   		"Numero Ra+Curso e periodo+Numero do processo+Cliente",;						//Descicao Port.
			"Numero Ra+Curso e periodo+Numero do processo+Cliente",;		   				//Descicao Port.
			"S",;                                                                           //Proprietario
	   		"",;                                                                            //F3
	   		"",;                                                                            //NickName
	   		"S"})       																	//ShowPesq 
		
aAdd(aSIX,{"JJ2",;                                                                      	//Indice
	   		"2",;                                                                           //Ordem
	  		"JJ2_FILIAL+JJ2_NUMPRO",;								  						//Chave
	  		"Numero do processo",;							   								//Descicao Port.
	  		"Numero do processo",;							   								//Descicao Port.
	   		"Numero do processo",;		   													//Descicao Port.
	   		"S",;                                                                           //Proprietario
	   		"",;                                                                            //F3
	   		"",;                                                                            //NickName
	   		"S"})       																	//ShowPesq

aAdd(aSIX,{"JJ2",;                                                                      	//Indice
	   		"3",;                                                                           //Ordem
	  		"JJ2_FILIAL+JJ2_NUMRA+JJ2_CURSO+JJ2_NUMPRO+JJ2_DTFAT",;					    	//Chave
	  		"Numero Ra+Curso e periodo+Numero do processo+Faturamento",;		   		    //Descicao Port.
	   		"Numero Ra+Curso e periodo+Numero do processo+Faturamento",;					//Descicao Port.
	   		"Numero Ra+Curso e periodo+Numero do processo+Faturamento",;		   			//Descicao Port.
	   		"S",;                                                                           //Proprietario
	   		"",;                                                                            //F3
	   		"",;                                                                            //NickName
	   		"S"}) 


aAdd(aSIX,{"JJ2",;                                                                      	//Indice
			"4",;                                                                           //Ordem
	  		"JJ2_FILIAL+JJ2_NUMRA+JJ2_CURSO+JJ2_NUMPRO+JJ2_VENCTO",;						//Chave
	  		"Numero Ra+Curso e periodo+Numero do processo+Vencimento",;		   				//Descicao Port.
	  		"Numero Ra+Curso e periodo+Numero do processo+Vencimento",;						//Descicao Port.
	   		"Numero Ra+Curso e periodo+Numero do processo+Vencimento",;		   				//Descicao Port.
	   		"S",;                                                                           //Proprietario
	   		"",;                                                                            //F3
	   		"",;                                                                            //NickName
	   		"S"})   
		     
//melhoria processo seletivo multiplas fase
aAdd(aSIX,{"JA9",;   										//Indice
	   		"6",;                 							//Ordem
			"JA9_FILIAL+JA9_CODIGO+JA9_FASE+DTOS(JA9_DTNOR)+JA9_HRNDE+JA9_HRNATE+JA9_CODLOC+JA9_CODPRE+JA9_ANDAR+JA9_CODSAL",;//Chave
			"Proc Sel + Fase + Data Prova + Horario Ini + Horario Fim  + Local + Predio + Andar + Sala",;//Descicao Port.
			"Proc Sel + Fase + Data Prova + Horario Ini + Horario Fim  + Local + Predio + Andar + Sala",;//Descicao Port.
			"Proc Sel + Fase + Data Prova + Horario Ini + Horario Fim  + Local + Predio + Andar + Sala",;//Descicao Port.
			"S",; 											//Proprietario
			"",;  											//F3
			"",;  											//NickName
			"S"}) 											//ShowPesq  
		

aAdd(aSIX,{"JA9",;   										//Indice
	   		"1",;                 							//Ordem
			"JA9_FILIAL+JA9_CODIGO+JA9_FASE+DTOS(JA9_DTNOR)+JA9_CODLOC+JA9_CODPRE+JA9_ANDAR+JA9_CODSAL+JA9_ITEM",;//Chave
			"Cod.Curso + Per. Letivo + Habilitacao + Turma + Cod.Discip + Cod. Avali + Cod. Subturma + Ativid",;//Descicao Port.
			"Cod.Curso + Per. Letivo + Habilitacao + Turma + Cod.Discip + Cod. Avali + Cod. Subturma + Ativid",;//Descicao Port.	
			"Cod.Curso + Per. Letivo + Habilitacao + Turma + Cod.Discip + Cod. Avali + Cod. Subturma + Ativid",;//Descicao Port.
			"S",; 											//Proprietario
			"",;  											//F3
			"",;  											//NickName
			"S"}) 											//ShowPesq  
		           
		
//melhoria processo seletivo dividida por fases
aAdd(aSIX,{"JMX","1","JMX_FILIAL+JMX_CODCAN","Cod. Candida","Cod. Candida","Cod. Candida",'S',"","","S"})
aAdd(aSIX,{"JMX","2","JMX_FILIAL+JMX_PROCES+JMX_FASE+JMX_CODCUR","Cod Processo+Cod Fase PS+Cod Curso","Cod Processo+Cod Fase PS+Cod Curso","Cod Processo+Cod Fase PS+Cod Curso",'S',"","","S"})		
aAdd(aSIX,{"JMX","3","JMX_FILIAL+JMX_CODCUR","Cod Curso.","Cod Curso.","Cod Curso.",'S',"","","S"})		
aAdd(aSIX,{"JMX","4","JMX_FILIAL+JMX_PROCES+JMX_FASE","Cod Processo+Cod Fase PS","Cod Processo+Cod Fase PS","Cod Processo+Cod Fase PS",'S',"","","S"})		
		           
//melçhoria consulta cep
aAdd(aSIX,{	"JC2",;   										   							//Indice
			"1",;                 							   							//Ordem
			"JC2_FILIAL+JC2_CEP+JC2_LOGRAD+JC2_BAIRRO+JC2_CIDADE+JC2_ESTADO",; 			//Chave
			"CEP + Logradouro + Bairro + Cidade + Estado",;		                      	//Descicao Port.
			"CEP + Logradouro + Bairro + Cidade + Estado",;			                  	//Descicao Port.
			"CEP + Logradouro + Bairro + Cidade + Estado",;		                	  	//Descicao Port.
			"S",; 																		//Proprietario
			"",;  																		//F3
			"",;  																		//NickName
			"S"}) 												                        //ShowPesq  
		
		
aAdd(aSIX,{	"JD1",;   										//Indice
			"2",;                 								//Ordem
			"JD1_FILIAL+JD1_NUMRA+JD1_CODCUR+JD1_PERLET+JD1_HABILI+JD1_DISCIP+JD1_ITEM",;		//Chave
			"Numero RA + Cod.Curso + Per. Letivo + Habilitacao + Disciplina + Item",;			//Descicao Port.
			"Numero RA + Cod.Curso + Per. Letivo + Habilitacao + Disciplina + Item",;			//Descicao Port.
			"Numero RA + Cod.Curso + Per. Letivo + Habilitacao + Disciplina + Item",;			//Descicao Port.
			"S",; 												//Proprietario
			"",;  												//F3
			"",;  												//NickName
			"S"}) 												//ShowPesq  

aAdd(aSIX,{	"JGN",;   										//Indice
			"1",;                 								//Ordem
			"JGN_FILIAL+JGN_NUM+JGN_ITEM+JGN_CODCUR+JGN_PERLET+JGN_HABILI+JGN_CODDIS+JGN_CODAVA",;		//Chave
			"Num Historic+Item+Codigo Curso+Periodo Let+Habilitacao+Disciplina+Aval",;					//Descicao Port.
			"Num Historic+Item+Codigo Curso+Periodo Let+Habilitacao+Disciplina+Aval",;					//Descicao Port.
			"Num Historic+Item+Codigo Curso+Periodo Let+Habilitacao+Disciplina+Aval",;					//Descicao Port.
			"S",; 												//Proprietario
			"",;  												//F3
			"",;  												//NickName
			"S"}) 												//ShowPesq  

aAdd(aSIX,{	"JGN",;   										//Indice
			"2",;                 								//Ordem
			"JGN_FILIAL+JGN_CODCUR+JGN_PERLET+JGN_HABILI+JGN_CODDIS+JGN_CODAVA+JGN_NUM",;		//Chave
			"Codigo Curso+Periodo Let+Habilitacao+Disciplina+Avaliacao+Num Historic",;			//Descicao Port.
			"Codigo Curso+Periodo Let+Habilitacao+Disciplina+Avaliacao+Num Historic",;			//Descicao Port.
			"Codigo Curso+Periodo Let+Habilitacao+Disciplina+Avaliacao+Num Historic",;			//Descicao Port.
			"S",; 												//Proprietario
			"",;  												//F3
			"",;  												//NickName
			"S"}) 												//ShowPesq  

aAdd(aSIX,{	"JGN",;   										//Indice
			"3",;                 								//Ordem
			"JGN_FILIAL+JGN_NUM+JGN_CODCUR+JGN_PERLET+JGN_HABILI+JGN_CODDIS+JGN_CODAVA",;		//Chave
			"Num Historic+Codigo Curso+Periodo Let+Habilitacao+Disciplina+Avaliacao",;			//Descicao Port.
			"Num Historic+Codigo Curso+Periodo Let+Habilitacao+Disciplina+Avaliacao",;			//Descicao Port.
			"Num Historic+Codigo Curso+Periodo Let+Habilitacao+Disciplina+Avaliacao",;			//Descicao Port.
			"S",; 												//Proprietario
			"",;  												//F3
			"",;  												//NickName
			"S"}) 												//ShowPesq  

aAdd(aSIX,{	"JGN",;   										//Indice
			"4",;                 								//Ordem
			"JGN_FILIAL+JGN_ITEM+JGN_CODCUR+JGN_PERLET+JGN_HABILI+JGN_CODDIS",;		//Chave
			"Item+Codigo Curso+Periodo Let+Habilitacao+Disciplina",;			//Descicao Port.
			"Item+Codigo Curso+Periodo Let+Habilitacao+Disciplina",;			//Descicao Port.
			"Item+Codigo Curso+Periodo Let+Habilitacao+Disciplina",;			//Descicao Port.
			"S",; 												//Proprietario
			"",;  												//F3
			"",;  												//NickName
			"S"}) 												//ShowPesq  
		   
//melhoria nota fiscal
SIX->(DbSetOrder(1))	
SIX->(DBSeek("SE1" ))
While SIX->(!EOF() ) .and. SIX->(INDICE = "SE1")
	cOrd:= SIX->ORDEM
	If alltrim(SIX->CHAVE) == "E1_FILIAL+E1_NUMRA+E1_NUMPRO"
		lTem := .T.
	Endif
	SIX->(DbSkip())
End   
cOrd := Soma1(cOrd)  

If !lTem
	aAdd(aSIX,{"SE1",;                                           //Indice
			cOrd,;                 	                             //Ordem
			"E1_FILIAL+E1_NUMRA+E1_NUMPRO",;                 	//Chave
			"Num PROC",; 										//Descicao Port.
			"Num PROC",; 										//Descicao Port.
			"Num PROC",; 										//Descicao Port.
			"S",;                                                 //Proprietario
			"",;                                                  //F3
			"",;                                                   //NickName
			"S"}) 
			                                                                          //ShowPesq
Endif

//melhoria bolsa com versao
aAdd(aSIX,{"JC4",;   											//Indice
			"1",;                 								//Ordem
			"JC4_FILIAL+JC4_COD+JC4_VERSAO",;                   //Chave
			"Filial + Codigo + Versao",;//Descicao Port.
			"Filial + Codigo + Versao",;//Descicao Port.
			"Filial + Codigo + Versao",;//Descicao Port.
			"S",; 												//Proprietario
			"",;  												//F3
			"",;  												//NickName
			"S"}) 												//ShowPesq     
  
//melhoria bolsa versao
aAdd(aSIX,{"JC4",;   											//Indice
			"3",;                 								//Ordem
			"JC4_FILIAL+JC4_ATIVO+JC4_COD",;                   //Chave
			"Filial + Ativo + Codigo",;//Descicao Port.
			"Filial + Ativo + Codigo",;//Descicao Port.
			"Filial + Ativo + Codigo",;//Descicao Port.
			"S",; 												//Proprietario
			"",;  												//F3
			"",;  												//NickName
			"S"}) 												//ShowPesq     


//melhoria bolsa versao
aAdd(aSIX,{"JC5",;   											//Indice
			"4",;                 								//Ordem
			"JC5_FILIAL+JC5_TIPBOL+JC5_VERBOL",;                   //Chave
			"Filial + Codigo + Versao",;//Descicao Port.
			"Filial + Codigo + Versao",;//Descicao Port.
			"Filial + Codigo + Versao",;//Descicao Port.
			"S",; 												//Proprietario
			"",;  												//F3
			"",;  												//NickName
			"S"}) 												//ShowPesq     
 
 		
/*********************************************************************************************
Grava as informacoes do array na tabela six
*********************************************************************************************/
ProcRegua(Len(aSIX))

dbSelectArea("SIX")
SIX->(DbSetOrder(1))	

For i:= 1 To Len(aSIX)
	If !Empty(aSIX[i,1])
		If !DbSeek(aSIX[i,1]+aSIX[i,2])
			RecLock("SIX",.T.)
			lDelInd := .F.
		Else
			RecLock("SIX",.F.)
			lDelInd := .T. //Se for alteracao precisa apagar o indice do banco
		EndIf
		
		If UPPER(AllTrim(CHAVE)) != UPPER(Alltrim(aSIX[i,3]))
			if aScan(aArqUpd, aSIX[i,1]) == 0
				aAdd(aArqUpd,aSIX[i,1])
			endif
			
			lSix := .T.
			If !(aSIX[i,1]$cAlias)
				cAlias += aSIX[i,1]+"/"
			EndIf
			For j:=1 To Len(aSIX[i])
				If FieldPos(aEstrut[j])>0
					FieldPut(FieldPos(aEstrut[j]),aSIX[i,j])
				EndIf
			Next j
			MsUnLock()
			If lDelInd
				TcInternal(60,RetSqlName(aSix[i,1]) + "|" + RetSqlName(aSix[i,1]) + aSix[i,2]) //Exclui sem precisar baixar o TOP
			Endif	
		EndIf
		IncProc("Atualizando índices...")
	EndIf
Next i

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³GEAtuSXB  ³Autora ³Karen Honda            ³ Data ³11/Mai/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao para atualização das consultas padroes do sistema   ³±±
±±³          ³ compatibilizacao versao 10 com a versao 8.11               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao GE                                             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function GEAtuSXB(cCodFilial)
Local lSXB      := .F.                      //Verifica se houve atualizacao
Local aSXB      := {}						//Array que armazenara os indices
Local aEstrut   := {}				        //Array com a estrutura da tabela SXB
Local i         := 0 						//Contador para laco
Local j         := 0 						//Contador para laco

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Define estrutura do array³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aEstrut:= {"XB_ALIAS", "XB_TIPO", "XB_SEQ", "XB_COLUNA", "XB_DESCRI", "XB_DESCSPA", "XB_DESCENG", "XB_CONTEM", "XB_WCONTEM"}

//Melhoria do Req Trans. Curso.
aAdd(aSXB,{	"J13","6","01","",;			// ALIAS, TIPO, SEQ, COLUNA
			"",;						// DESCRI
			"",;						// DESC SPA
			"",;						// DESC ENG
			"", ""})					// CONTEM, WCONTEM
			

//melhoria processo seletivo multiplas fase
aAdd(aSXB,{	"JA9   ",;    //XB_ALIAS
			"6",;         //XB_TIPO
			"01",;        //XB_SEQ
			"",;	      //XB_COLUNA
			"",;	  	  //XB_DESCRI
			"",;	  	  //XB_DESCSPA
			"",;       	  //XB_DESCENG
			'JA9->JA9_FILIAL+JA9->JA9_CODIGO+JA9->JA9_FASE+DtoS(JA9->JA9_DTNOR)+JA9->JA9_ITEM == @#A070Filloc()',;
			""})	      //XB_WCONTEM                  
			
aAdd(aSXB,{	"JA9","2","01","02",;				// ALIAS, TIPO, SEQ, COLUNA1
			"Codigo P.s. + Codigo",;			// DESCRI
			"Codigo P.s. + Codigo",;			// DESC SPA
			"Codigo P.s. + Codigo",;			// DESC ENG
			"", "" })							// CONTEM, WCONTEM				
            

//melhoria consulta cep
aAdd(aSXB,{	"JC2_CT","1","01","RE",;		// ALIAS, TIPO, SEQ, COLUNA
			"Consulta - Cadastro de CEP",;	// DESCRI
			"Consulta - Cadastro de CEP",;	// DESCRI
			"Consulta - Cadastro de CEP",;	// DESCRI
			"JC2", "" })					// CONTEM, WCONTEM  

aAdd(aSXB,{	"JC2_CT","2","01","01",;	// ALIAS, TIPO, SEQ, COLUNA
			"",;						// DESCRI
			"",;						// DESCRI
			"",;						// DESCRI
			"AcSxbCepGr()", "" })		// CONTEM, WCONTEM

aAdd(aSXB,{	"JC2_CT","5","01","",;		// ALIAS, TIPO, SEQ, COLUNA
			"",;						// DESCRI
			"",;						// DESCRI
			"",;						// DESCRI
			"JC2->JC2_CEP", "" })		// CONTEM, WCONTEM	   
			
aAdd(aSXB,{	"JC2_CT","5","02","",;		// ALIAS, TIPO, SEQ, COLUNA
			"",;						// DESCRI
			"",;						// DESCRI
			"",;						// DESCRI
			"JC2->JC2_LOGRAD", "" })	// CONTEM, WCONTEM	   			

//-------------------- Consulta JGL001 ----------------------------------
aAdd(aSXB,{	"JGL001","1","01","DB"	,;		// ALIAS, TIPO, SEQ, COLUNA
			"Curso Vigente"			,;		// DESCRI
			"Curso Vigente"			,;		// DESCRI
			"Current Course"		,;		// DESCRI
			"JAH", "" 				})		// CONTEM, WCONTEM  

aAdd(aSXB,{	"JGL001","2","01","01"	,;		// ALIAS, TIPO, SEQ, COLUNA
			"Codigo"				,;		// DESCRI
			"Codigo"				,;		// DESCRI
			"Code"					,;		// DESCRI
			"", "" 					})		// CONTEM, WCONTEM

aAdd(aSXB,{	"JGL001","2","02","02"	,;		// ALIAS, TIPO, SEQ, COLUNA
			"Descricao"				,;		// DESCRI
			"Descripcion"			,;		// DESCRI
			"Description"			,;		// DESCRI
			"", "" 					})		// CONTEM, WCONTEM			

aAdd(aSXB,{	"JGL001","4","01","01"	,;		// ALIAS, TIPO, SEQ, COLUNA
			"Codigo"				,;		// DESCRI
			"Codigo"				,;		// DESCRI
			"Code"					,;		// DESCRI
			"JAH->JAH_CODIGO", ""	})		// CONTEM, WCONTEM			
			
aAdd(aSXB,{	"JGL001","4","01","02"	,;		// ALIAS, TIPO, SEQ, COLUNA
			"Descricao"				,;		// DESCRI
			"Descripcion"			,;		// DESCRI
			"Description"			,;		// DESCRI
			"JAH->JAH_DESC", ""		})		// CONTEM, WCONTEM			

aAdd(aSXB,{	"JGL001","4","01","03"	,;		// ALIAS, TIPO, SEQ, COLUNA
			"Ano Letivo"			,;		// DESCRI
			"Ano Lectivo"			,;		// DESCRI
			"School year"			,;		// DESCRI
			"Posicione('JAR',1,xFilial('JAR') + JAH->JAH_CODIGO,'JAR_ANOLET')", ""	})		// CONTEM, WCONTEM			

aAdd(aSXB,{	"JGL001","4","01","04"	,;		// ALIAS, TIPO, SEQ, COLUNA
			"Turno"					,;		// DESCRI
			"Turno"					,;		// DESCRI
			"Shift"					,;		// DESCRI
			"Tabela('F5',JAH->JAH_TURNO,.F.)", ""	})		// CONTEM, WCONTEM			

aAdd(aSXB,{	"JGL001","4","02","05"	,;		// ALIAS, TIPO, SEQ, COLUNA
			"Descricao"				,;		// DESCRI
			"Descripcion"			,;		// DESCRI
			"Description"			,;		// DESCRI
			"JAH->JAH_DESC", ""		})		// CONTEM, WCONTEM						

aAdd(aSXB,{	"JGL001","4","02","06"	,;		// ALIAS, TIPO, SEQ, COLUNA
			"Codigo"				,;		// DESCRI
			"Codigo"				,;		// DESCRI
			"Code"					,;		// DESCRI
			"JAH->JAH_CODIGO", ""	})		// CONTEM, WCONTEM			

aAdd(aSXB,{	"JGL001","4","02","07"	,;		// ALIAS, TIPO, SEQ, COLUNA
			"Ano Letivo"			,;		// DESCRI
			"Ano Lectivo"			,;		// DESCRI
			"School year"			,;		// DESCRI
			"Posicione('JAR',1,xFilial('JAR') + JAH->JAH_CODIGO,'JAR_ANOLET')", ""	})		// CONTEM, WCONTEM			

aAdd(aSXB,{	"JGL001","4","02","08"	,;		// ALIAS, TIPO, SEQ, COLUNA
			"Turno"					,;		// DESCRI
			"Turno"					,;		// DESCRI
			"Shift"					,;		// DESCRI
			"Tabela('F5',JAH->JAH_TURNO,.F.)", ""	})		// CONTEM, WCONTEM			

aAdd(aSXB,{	"JGL001","5","01",""	,;		// ALIAS, TIPO, SEQ, COLUNA
			""						,;		// DESCRI
			""						,;		// DESCRI
			""						,;		// DESCRI
			"JAH->JAH_CODIGO", ""	})		// CONTEM, WCONTEM	  

aAdd(aSXB,{	"JGL001","5","02",""	,;		// ALIAS, TIPO, SEQ, COLUNA
			""						,;		// DESCRI
			""						,;		// DESCRI
			""						,;		// DESCRI
			"JAH->JAH_DESC", "" 	})		// CONTEM, WCONTEM	  

aAdd(aSXB,{	"JGL001","6","01",""	,;		// ALIAS, TIPO, SEQ, COLUNA
			""						,;		// DESCRI
			""						,;		// DESCRI
			""						,;		// DESCRI
			"JAH->JAH_CURSO == JAF->JAF_COD .AND. JAH->JAH_VERSAO == JAF->JAF_VERSAO .AND. Ac501FilSxb()", "" 	})		// CONTEM, WCONTEM	  

aAdd(aSXB,{	"JGL001","8","01",""	,;		// ALIAS, TIPO, SEQ, COLUNA
			""						,;		// DESCRI
			""						,;		// DESCRI
			""						,;		// DESCRI
			"ACA110SXB()", "" 	})		// CONTEM, WCONTEM	  

//-------------------- Consulta JGL002 -------------------------------------------
aAdd(aSXB,{	"JGL002","1","01","DB"	,;		// ALIAS, TIPO, SEQ, COLUNA
			"Cursos"				,;		// DESCRI
			"Cursos"				,;		// DESCRI
			"Courses"				,;		// DESCRI
			"JAF", "" 				})		// CONTEM, WCONTEM  

aAdd(aSXB,{	"JGL002","2","01","01"	,;		// ALIAS, TIPO, SEQ, COLUNA
			"Curso"					,;		// DESCRI
			"Curso"					,;		// DESCRI
			"Course"				,;		// DESCRI
			"", "" 					})		// CONTEM, WCONTEM

aAdd(aSXB,{	"JGL002","2","02","02"	,;		// ALIAS, TIPO, SEQ, COLUNA
			"Descricao"				,;		// DESCRI
			"Descripcion"			,;		// DESCRI
			"Description"			,;		// DESCRI
			"", "" 					})		// CONTEM, WCONTEM			

aAdd(aSXB,{	"JGL002","4","01","01"	,;		// ALIAS, TIPO, SEQ, COLUNA
			"Curso"					,;		// DESCRI
			"Curso"					,;		// DESCRI
			"Course"				,;		// DESCRI
			"JAF_COD", ""			})		// CONTEM, WCONTEM			
			
aAdd(aSXB,{	"JGL002","4","01","02"	,;		// ALIAS, TIPO, SEQ, COLUNA
			"Versao"				,;		// DESCRI
			"Version"				,;		// DESCRI
			"Version"				,;		// DESCRI
			"JAF_VERSAO", ""		})		// CONTEM, WCONTEM			

aAdd(aSXB,{	"JGL002","4","01","03"	,;		// ALIAS, TIPO, SEQ, COLUNA
			"Descricao"				,;		// DESCRI
			"Descripcion"			,;		// DESCRI
			"Description"			,;		// DESCRI
			"JAF_DESC", ""			})		// CONTEM, WCONTEM			

aAdd(aSXB,{	"JGL002","4","02","04"	,;		// ALIAS, TIPO, SEQ, COLUNA
			"Descricao"				,;		// DESCRI
			"Descripcion"			,;		// DESCRI
			"Description"			,;		// DESCRI
			"JAF_DESC", ""			})		// CONTEM, WCONTEM			
			
aAdd(aSXB,{	"JGL002","4","02","05"	,;		// ALIAS, TIPO, SEQ, COLUNA
			"Curso"					,;		// DESCRI
			"Curso"					,;		// DESCRI
			"Course"				,;		// DESCRI
			"JAF_COD", ""			})		// CONTEM, WCONTEM			
			
aAdd(aSXB,{	"JGL002","4","02","06"	,;		// ALIAS, TIPO, SEQ, COLUNA
			"Versao"				,;		// DESCRI
			"Version"				,;		// DESCRI
			"Version"				,;		// DESCRI
			"JAF_VERSAO", ""		})		// CONTEM, WCONTEM			

aAdd(aSXB,{	"JGL002","5","01",""	,;		// ALIAS, TIPO, SEQ, COLUNA
			""						,;		// DESCRI
			""						,;		// DESCRI
			""						,;		// DESCRI
			"JAF->JAF_COD", "" 		})		// CONTEM, WCONTEM	  

aAdd(aSXB,{	"JGL002","5","02",""	,;		// ALIAS, TIPO, SEQ, COLUNA
			""						,;		// DESCRI
			""						,;		// DESCRI
			""						,;		// DESCRI
			"JAF->JAF_DESC", "" 	})		// CONTEM, WCONTEM	  
                                
aAdd(aSXB,{	"JGL002","5","03",""	,;		// ALIAS, TIPO, SEQ, COLUNA
			""						,;		// DESCRI
			""						,;		// DESCRI
			""						,;		// DESCRI
			"JAF->JAF_VERSAO", "" 	})		// CONTEM, WCONTEM	  
			
aAdd(aSXB,{	"JGL002","6","01",""	,;		// ALIAS, TIPO, SEQ, COLUNA
			""						,;		// DESCRI
			""						,;		// DESCRI
			""						,;		// DESCRI
			"A501CurFil()", "" 		})		// CONTEM, WCONTEM	  
                        

//melhoria bolsa com versao
aAdd(aSXB,{	"JC4   ","6","01","  ",;				// ALIAS, TIPO, SEQ, COLUNA
			"",;					// DESCRI //"Buscar arquivo DOT"
			"",;					// DESCRI //"Buscar arquivo DOT"
			"",;					// DESCRI //"Buscar arquivo DOT"
			"JC4_ATIVO == '1'", "" })					// CONTEM, WCONTEM

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Define os novos conteudos dos filtros das consultas³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Processa consultas para alteracao                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ProcRegua(Len(aSXB))

dbSelectArea("SXB")
SXB->(dbSetOrder(1)) //XB_ALIAS+XB_TIPO+XB_SEQ+XB_COLUNA	
For i := 1 To Len(aSXB)
	If !DbSeek(PadR(aSXB[i,1],6)+aSXB[i,2]+aSXB[i,3]+aSXB[i,4])
		RecLock("SXB",.T.)
	Else
		RecLock("SXB",.F.)
	EndIf
	lSxB := .T.
	For j:=1 To Len(aSXB[i])
		If FieldPos(aEstrut[j]) > 0
			FieldPut(FieldPos(aEstrut[j]),aSXB[i,j])
		EndIf
	Next j
	MsUnLock()
	IncProc("Atualizando consulta padrao...")
Next i

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MyOpenSM0Ex³ Autor ³Karen Honda           ³ Data ³15/05/2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Efetua a abertura do SM0 exclusivo                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao FIS                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function MyOpenSM0Ex()

Local lOpen := .F. 
Local nLoop := 0 

If Select("SM0") == 0
	For nLoop := 1 To 20  
		dbUseArea( .T.,, "SIGAMAT.EMP", "SM0", .F., .F. ) 	
		If !Empty( Select( "SM0" ) )
			lOpen := .T. 
			dbSetIndex("SIGAMAT.IND") 
			Exit	
		EndIf
		Sleep( 500 ) 
	Next nLoop
	
	If !lOpen
		Aviso( "Atencao !", "Nao foi possivel a abertura da tabela de empresas de forma exclusiva !", { "Ok" }, 2 ) 
	EndIf
Else
	lOpen := .T. 
EndIf
	
Return( lOpen )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³Atubase   ³ Autor ³Karen honda         ³ Data ³ 11/Mai/2009 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Elimina e recria indices ja existente na base de dados      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao GE                                             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function Atubase()
//Local aDelSX2	:= {"JCG","JCH","JBL","JD2", "JDA", "JJ1","JJ2","JA9","JC2"}
//Local aDelSIX	:= {"JCG1","JCH1","JCH3","JCW1","JBLG", "JBLF", "JBL4","JD23","JD25","JDA6", "JJ21","JJ22","JA91","JC21"}


if ChkFile("JC2",.T.)
		
	// FECHA A TABELA PARA MANIPULAR O INDICE
	JC2->( dbCloseArea() )
			
	// APAGA E RECRIA INDICE NO DATABASE COM NOVO CAMPO
	TcSqlExec( "DROP INDEX " +RetSqlName("JC2")+"."+RetSQLName("JC2")+"_UNQ" )
	TcSqlExec( "DROP INDEX " +RetSqlName("JC2")+"."+RetSQLName("JC2")+"1" )

	TcSqlExec( "CREATE INDEX "+RetSQLName("JC2")+"_UNQ ON "+RetSQLName("JC2")+" ( JC2_FILIAL, JC2_CEP, JC2_LOGRAD, JC2_BAIRRO, JC2_CIDADE, JC2_ESTADO, R_E_C_D_E_L_ )" )
	TcSqlExec( "CREATE INDEX "+RetSQLName("JC2")+"1 ON "+RetSQLName("JC2")+" ( JC2_FILIAL, JC2_CEP, JC2_LOGRAD, JC2_BAIRRO, JC2_CIDADE, JC2_ESTADO, R_E_C_N_O_, D_E_L_E_T_ )" )
	TCSQLExec( "commit" )
endif

// Reabre a Tabela em modo compartilhado
ChkFile("JC2",.F.) 
                
if ChkFile("JC7",.T.)                   
	// FECHA A TABELA PARA MANIPULAR O INDICE
	JC7->( dbCloseArea() )
			
	// Apaga e Recria INDICE no DATABASE
	TcSqlExec( "DROP INDEX "+RetSqlName("JC7")+"."+RetSQLName("JC7")+"_UNQ" )
	TcSqlExec( "CREATE INDEX "+RetSQLName("JC7")+"_UNQ ON "+RetSQLName("JC7")+" ( JC7_FILIAL,JC7_NUMRA,JC7_CODCUR,JC7_PERLET,JC7_HABILI,JC7_TURMA,JC7_DISCIP,JC7_CODLOC,JC7_CODPRE,JC7_ANDAR,JC7_CODSAL,JC7_DIASEM,JC7_HORA1,JC7_SEQ,JC7_SUBTUR,R_E_C_D_E_L_ )" )
	TCSQLExec( "commit" )

endif
// Reabre a Tabela em modo compartilhado
ChkFile("JC7",.F.)   

if ChkFile("JBL",.T.)                   
	// FECHA A TABELA PARA MANIPULAR O INDICE
	JBL->( dbCloseArea() )
			
	// Apaga e Recria INDICE no DATABASE
	TcSqlExec( "DROP INDEX "+RetSqlName("JBL")+"."+RetSQLName("JBL")+"F" )
	TcSqlExec( "CREATE INDEX "+RetSQLName("JBL")+"F ON "+RetSQLName("JBL")+" ( JBL_FILIAL, JBL_CODCUR, JBL_PERLET, JBL_HABILI, JBL_TURMA, JBL_DIASEM, JBL_CODDIS, JBL_SUBTUR, JBL_MATPRF, JBL_ITEM, R_E_C_N_O_, D_E_L_E_T_ )" )
	TCSQLExec( "commit" )

endif
// Reabre a Tabela em modo compartilhado
ChkFile("JBL",.F.)   
           
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Troca a chave da tabela JC4 para versao    ³
//³De: JC4_FILIAL+JC4_COD+JC4_VERSAO          |                               
//³Para: JC4_FILIAL+JC4_COD                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If JC4->(FieldPos("JC4_VERSAO")) > 0
	if SX2->( dbSeek("JC4") ) 
		if Select("JC4") > 0
			JC4->( dbCloseArea() )
		endif
		// So atualiza se conseguir acesso exclusivo a tabela
		if ChkFile("JC4",.T.)
			// Apaga e Recria INDICE no DATABASE
			TCSQLExec("DROP INDEX "+RetSQLName("JC4")+"."+RetSQLName("JC4")+"_UNQ")
			TCSQLExec( "commit" )
			
			TcSqlExec( "CREATE INDEX "+RetSQLName("JC4")+"_UNQ ON "+RetSQLName("JC4")+" ( JC4_FILIAL,JC4_COD,JC4_VERSAO, R_E_C_D_E_L_ )" )
			TCSQLExec( "commit" )
			
			TCSQLExec("DROP INDEX "+RetSQLName("JC4")+"."+RetSQLName("JC4")+"1" )
			TCSQLExec( "commit" )
						
			TcSqlExec( "CREATE INDEX "+RetSQLName("JC4")+"1 ON "+RetSQLName("JC4")+" ( JC4_FILIAL,JC4_COD,JC4_VERSAO, R_E_C_N_O_, D_E_L_E_T_ )" )
			TCSQLExec( "commit" )
			
		endif

		// Reabre a Tabela em modo compartilhado
		ChkFile("JC4",.F.)
	EndIf	
endif

If JC5->(FieldPos("JC5_VERBOL")) > 0
	if SX2->( dbSeek("JC5") ) 
		if Select("JC5") > 0
			JC5->( dbCloseArea() )
		endif
		// So atualiza se conseguir acesso exclusivo a tabela
		if ChkFile("JC5",.T.)
			// Apaga e Recria INDICE no DATABASE 
			if SIX->( dbSeek( "JC5" + "4") )  
				If JC5->(FieldPos("JC5_VERBOL")) > 0	
	   				TCSQLExec("DROP INDEX "+RetSQLName("JC5")+"."+RetSQLName("JC5")+SIX->ORDEM )
	   				TCSQLExec( "commit" )
   				EndIf	
			endif			
			
			TcSqlExec( "CREATE INDEX "+RetSQLName("JC5")+"4 ON "+RetSQLName("JC5")+" ( JC5_FILIAL,JC5_TIPBOL,JC5_VERBOL, R_E_C_N_O_, D_E_L_E_T_ )" )
			TCSQLExec( "commit" )
			
		endif

		// Reabre a Tabela em modo compartilhado
		ChkFile("JC5",.F.)
	EndIf	
endif

Return

