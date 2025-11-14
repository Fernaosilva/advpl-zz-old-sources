#include "rwmake.ch"
#include "kexr400.ch"
/*     
+----------+----------+----------------------------+--------------------+
|Programa  | KEXR400  |Autor  TI1469 - Paulo Felix | Data   24/08/2000  |
+----------+----------+----------------------------+--------------------|
|Descricao | Consumo de Laboratorio                                     |
+----------+------------------------------------------------------------|
|Funcao    | Emitir um relatorio que demonstre o consumo de produtos    |
|          | em relacao aos envelopes faturados e precificados          |
+----------+------------------------------------------------------------|
|Uso       | Especifico projeto Kodak                                   |
+----------+------------------------------------------------------------+
|Atualizacoes/Revisoes deste programa                                   |
|                                                                       |
|Autor       :Marcos Farineli                 Data Solicit: 14/11/2000  |
|Solicitante :Anderson Gusmon / Humberto (KODAK)                        |
|Alteracoes  :Inclusao de quebras/totalizacao no relatorio - Passa a    |
|             quebrar por Data/Filial/grupo/componente/cliente          |
|                                                                       |
|Autor       : Kelly Christine                Data Solicit: 23/11/2000  |
|Solicitante : Anderson Gusmon                                          |
|Alteracoes  : Correcao do Filtro por Data, pois nao estava imprimindo  |
|              para pequenos intervalos.                                |
+-----------------------------------------------------------------------+
*/
FUNCTION KEXR400()

Local aRegs      := {}
Local aHelpPerg   := {}


PRIVATE ctitulo  := STR001
PRIVATE cDesc1   := STR002
PRIVATE cDesc2   := STR003
PRIVATE cDesc3   := " "
PRIVATE cabec1   := " "
PRIVATE cabec2   := " "   
PRIVATE tamanho  := "G"
PRIVATE nomeprog := "KEXR400"
PRIVATE cPerg    := "KEX400"
PRIVATE cwnrel   := "KEXR400"
PRIVATE lContinua:= .T.
PRIVATE lEnd     := .F.
PRIVATE nLastKey := 0
PRIVATE m_pag    := 1
PRIVATE li       := 70
PRIVATE limite   := 80
PRIVATE nTipo    := 15
PRIVATE aReturn  := {STR004, 1,STR005, 2, 2, 1, "", 1}
PRIVATE aOrdem   := {STR014, STR013,  STR015}
PRIVATE cString  := "PA1"
PRIVATE aTotData := {0,0,0,0,""}   // Array para totalizar quebra de data - Farineli
PRIVATE aTotFil  := {0,0,0,0,""}   // Idem para Filial                    - Farineli
PRIVATE aTotGrupo:= {0,0,0,0,""}   // Idem para Grupo de produtos         - Farineli
PRIVATE aTotComp := {0,0,0,0,""}   // Componente                          - Farineli
PRIVATE aTotCli  := {0,0,0,0,""}   // Cliente                             - Farineli
PRIVATE aTotGeral:= {0,0,0,0,""}   // Totalizador Geral do relatorio      - Farineli
PRIVATE lEnvTerc := .F.
Private aCompDta := {}, aCompGer := {}

//+------------------------------------------+
//| Verifica as perguntas selecionadas       |
//+------------------------------------------+  
AADD(aRegs,{cPerg,"01",STR022,STR022,STR022,"MV_CH1","C",02,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"02",STR023,STR023,STR023,"MV_CH2","C",02,0,0,"G","(mv_par02>=mv_par01)","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"03",STR024,STR024,STR024,"MV_CH3","D",08,0,0,"G","","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"04",STR025,STR025,STR025,"MV_CH4","D",08,0,0,"G","(mv_par04>=mv_par03)","mv_par04","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"05",STR026,STR026,STR026,"MV_CH5","C",06,0,0,"G","","mv_par05","","","","","","","","","","","","","","","","","","","","","","","","","CLI",""})
AADD(aRegs,{cPerg,"06",STR027,STR027,STR027,"MV_CH6","C",02,0,0,"G","","mv_par06","","","","","","","","","","","","","","","","","","","","","","","","","CLI",""})
AADD(aRegs,{cPerg,"07",STR028,STR028,STR028,"MV_CH7","C",06,0,0,"G","(mv_par07>=mv_par05)","mv_par07","","","","","","","","","","","","","","","","","","","","","","","","","CLI",""})
AADD(aRegs,{cPerg,"08",STR029,STR029,STR029,"MV_CH8","C",02,0,0,"G","(mv_par08>=mv_par06)","mv_par08","","","","","","","","","","","","","","","","","","","","","","","","","CLI",""})
AADD(aRegs,{cPerg,"09",STR030,STR030,STR030,"MV_CH9","C",15,0,0,"G","","mv_par09","","","","","","","","","","","","","","","","","","","","","","","","","SB1",""})
AADD(aRegs,{cPerg,"10",STR031,STR031,STR031,"MV_CHA","C",15,0,0,"G","(mv_par10>=mv_par09)","mv_par10","","","","","","","","","","","","","","","","","","","","","","","","","SB1",""})
AADD(aRegs,{cPerg,"11",STR032,STR032,STR032,"MV_CHB","C",01,0,0,"G","","mv_par11","","","","","","","","","","","","","","","","","","","","","","","","","K11",""})
AADD(aRegs,{cPerg,"12",STR033,STR033,STR033,"MV_CHC","C",01,0,0,"G","(mv_par12>=mv_par11)","mv_par12","","","","","","","","","","","","","","","","","","","","","","","","","K11",""})
AADD(aRegs,{cPerg,"13",STR034,STR034,STR034,"MV_CHD","C",10,0,0,"G","","mv_par13","","","","","","","","","","","","","","","","","","","","","","","","","PA1",""})
AADD(aRegs,{cPerg,"14",STR035,STR035,STR035,"MV_CHE","C",10,0,0,"G","(mv_par14>=mv_par13)","mv_par14","","","","","","","","","","","","","","","","","","","","","","","","","PA1",""})
AADD(aRegs,{cPerg,"15",STR036,STR036,STR036,"MV_CHF","C",04,0,0,"G","","mv_par15","","","","","","","","","","","","","","","","","","","","","","","","","SBM",""})
AADD(aRegs,{cPerg,"16",STR037,STR037,STR037,"MV_CHG","C",04,0,0,"G","(mv_par16>=mv_par15)","mv_par16","","","","","","","","","","","","","","","","","","","","","","","","","SBM",""})
AADD(aRegs,{cPerg,"17",STR038,STR038,STR038,"MV_CHH","N",01,0,0,"C","","mv_par17",STR039,STR039,STR039,"","",STR040,STR040,STR040,"","",STR041,STR041,STR041,"","","","","","","","","","","","",""}) 
AADD(aRegs,{cPerg,"18",STR042,STR042,STR042,"MV_CHI","N",01,0,0,"C","","mv_par18",STR043,STR043,STR043,"","",STR044,STR044,STR044,"","","","","","","","","","","","","","","","","",""}) 
AADD(aRegs,{cPerg,"19",STR045,STR045,STR045,"MV_CHJ","N",01,0,0,"C","","mv_par19",STR046,STR046,STR046,"","",STR047,STR047,STR047,"","",STR048,STR048,STR048,"","","","","","","","","","","","",""}) 	
//+--------------------------------------------------------------+
//| Parametros do programa                                       |
//| "Da Filial          ?"			"mv_par01"                      |
//| "Ate a Filial       ?"			"mv_par02"                      |
//| "Da Data            ?"       "mv_par03"                      |
//| "Ate a Data         ?"       "mv_par04"                      |
//| "Do Cliente         ?"			"mv_par05"                      |
//| "Da Loja            ?"			"mv_par06"                      |
//| "Ate o Cliente      ?"			"mv_par07"                      |
//| "Ate a Loja         ?"			"mv_par08"                      |
//| "Do Produto         ?"			"mv_par09"                      |
//| "Ate o Produto      ?"			"mv_par10"                      |
//| "Da Situacao        ?"       "mv_par11"                      |
//| "Ate a Situacao     ?"       "mv_par12"                      |
//| "Do Envelope        ?"       "mv_par13"                      |
//| "Ate o Envelope     ?"       "mv_par14"                      |
//| "Do Grupo           ?"       "mv_par15"                      |
//| "Ate o Grupo        ?"       "mv_par16"                      |
//| "Produzidos         ?"       "mv_par17"                      |
//| "Tipo               ?"       "mv_par18"                      |
//+--------------------------------------------------------------+
ValidPerg(aRegs,cPerg)

AADD(aHelpPerg, {"P.KEX40001.", STR049})
AADD(aHelpPerg, {"P.KEX40002.", STR050})
AADD(aHelpPerg, {"P.KEX40003.", STR051})
AADD(aHelpPerg, {"P.KEX40004.", STR052})
AADD(aHelpPerg, {"P.KEX40005.", STR053})
AADD(aHelpPerg, {"P.KEX40006.", STR054})
AADD(aHelpPerg, {"P.KEX40007.", STR055})
AADD(aHelpPerg, {"P.KEX40008.", STR056})
AADD(aHelpPerg, {"P.KEX40009.", STR057})
AADD(aHelpPerg, {"P.KEX40010.", STR058})
AADD(aHelpPerg, {"P.KEX40011.", STR059})
AADD(aHelpPerg, {"P.KEX40012.", STR060})
AADD(aHelpPerg, {"P.KEX40013.", STR061})
AADD(aHelpPerg, {"P.KEX40014.", STR062})
AADD(aHelpPerg, {"P.KEX40015.", STR063})
AADD(aHelpPerg, {"P.KEX40016.", STR064})
AADD(aHelpPerg, {"P.KEX40017.", STR065})
AADD(aHelpPerg, {"P.KEX40018.", STR066})
AADD(aHelpPerg, {"P.KEX40019.", STR067})

ValidHelp(aHelpPerg)                                            

Pergunte(cPerg,.F.)               // Pergunta no SX1

//+--------------------------------------------------------------+
//| Envia controle para a funcao SETPRINT                        |
//+--------------------------------------------------------------+
cWnrel := SetPrint(cString,cWnrel,cPerg,cTitulo,cDesc1,cDesc2,cDesc3,.F., aOrdem,.F.,tamanho, , )

If nLastKey == 27
   Return
Endif

//+--------------------------------------------------------------+
//| Verifica Posicao do Formulario na Impressora                 |
//+--------------------------------------------------------------+
SetDefault(aReturn,cString)

If nLastKey == 27
   Return(Nil)
Endif

RptStatus({|| Kx400Exec()})

Return(Nil)
/*
+----------+----------+----------------------------+--------------------+
|Programa  |Kx400Exec |Autor  TI1469 - Paulo Felix | Data   24/08/2000  |
+----------+----------+----------------------------+--------------------|
|Funcao    | Imprimir os detalhes do relatorio                          |
+----------+------------------------------------------------------------|
|Uso       | Especifico projeto Kodak                                   |
+-----------------------------------------------------------------------+
*/
STATIC FUNCTION Kx400Exec()
LOCAL   aTrabStru, aTempProd
LOCAL   cFil, cCli, cLoja, cNomeCli, cEnvel, cProd, cNomeProd, cGrupo, cNomeGru
LOCAL   cNomeArq
LOCAL   nQtVend, nPrVend, nCtEstru, nSequen
LOCAL   dDataEnvel,dDtEnv
LOCAL   lFatur := .F.
Local   cFilSB1, cFilPB5, cFilSB0, nPrecoVend := 0
LOCAL   cCodComp, cNomeComp, cSeq
LOCAL   nQtCons, nCusto
Local   lProduz 
Local   dDatPrec
Local   dDatProd
Local nRegAnt
// Monta estrutura do arquivo temporario para transacao
//
aTrabStru := {{"DATAENV" ,"D",08,0},;   
              {"FILIAL"   ,"C",02,0},;
              {"CLIENTE"  ,"C",06,0},;
              {"LOJA"     ,"C",02,0},;
              {"NOMECLI"  ,"C",20,0},;
              {"ENVELOPE" ,"C",10,0},;
              {"PRODUTO"  ,"C",15,0},;
              {"DESCPROD" ,"C",20,0},;
              {"GRUPOPROD","C",04,0},;
              {"DESCGRUPO","C",15,0},;
              {"QTVENDA"  ,"N",16,2},;
              {"PRVENDA"  ,"N",16,2},;
              {"COMPONENT","C",15,0},;
              {"NOMECOMP" ,"C",30,0},;
              {"QTCONSUMO","N",14,4},;
              {"CUSTOMAT" ,"N",16,2},;
              {"SEQ"      ,"C",06,0}}
                    
nEstru := 0

// Cria arquivo temporario e inicializa indice
//
cNomeArq := CriaTrab(aTrabStru)
dbUseArea(.T.,,cNomeArq,"TRB",.F.,.F.)

If mv_par19 <> 2		//Producao ou Ambos
	
	// Inicia varredura pelo PA1, para verificar os envelopes produzidos
	//
	dbSelectArea("PA1")
	dbSetOrder(1)
	dbSeek(mv_par01,.T.)
	SetRegua(LASTREC())
	
	WHILE !PA1->(EOF()) .AND. PA1->PA1_FILIAL >= mv_par01 .AND. PA1->PA1_FILIAL <= mv_par02
		
		IncRegua()
		
		If PA1->PA1_CODCLI+PA1->PA1_LOJA < mv_par05+mv_par06 .OR. PA1->PA1_CODCLI+PA1->PA1_LOJA > mv_par07+mv_par08
			dbSkip()
			LOOP
		ElseIf PA1->PA1_FLGSTA < mv_par11 .OR. PA1->PA1_FLGSTA > mv_par12 .OR. PA1->PA1_FLGSTA == "C"
			dbSkip()
			LOOP
		ElseIf PA1->PA1_ENVELO < mv_par13 .OR. PA1->PA1_ENVELO > mv_par14
			dbSkip()
			LOOP
		ENDIF
		
		dDataEnvel := CTOD("  /  /  ")
		dDatPrec   := CTOD("  /  /  ")
		dDatProd   := CTOD("  /  /  ")
		lProduz    := .F.

		//Verifica data de precificacao		
		If !Empty(PA1->PA1_DTPREC)		
			dDataEnvel := PA1->PA1_DTPREC
			dDatPrec   := PA1->PA1_DTPREC
		EndIf
		//Verifica data de producao da reutilizacao		
		If !Empty(PA1->PA1_DTPROD) .And. !(PA1->PA1_DTPROD < mv_par03 .Or. PA1->PA1_DTPROD > mv_par04)		
			dDatProd   := PA1->PA1_DTPROD
			lProduz    := .T.
		Endif

		DbSelectArea("PA1")				
		//Filtra os registros pela data de precificacao / producao
		If Empty(dDatPrec) .And. Empty(dDatProd)
			DbSkip()
			LOOP
		ElseIf (DTOS(dDatPrec)   < DTOS(mv_par03) .OR. DTOS(dDatPrec)   > DTOS(mv_par04)) .And. ;
				 (DTOS(dDatProd)   < DTOS(mv_par03) .OR. DTOS(dDatProd)   > DTOS(mv_par04))		
			DbSkip()
			LOOP
		EndIf		

		//Filtra Vendidos / Nao Vendidos / Ambos
		//
		If mv_par17 == 1			//Vendidos
			If PA1->PA1_FLGSTA <> "F"
				dbSkip()
				LOOP
			EndIf
		ElseIf mv_par17 == 2		//Nao Vendidos
			If PA1->PA1_FLGSTA == "F"
				dbSkip()
				LOOP
			EndIf
		EndIf
		
		lEnvTerc	:= .F.
		//Verifica se o Envelope foi Enviado a Terceiros para nao entrar no Consumo
		//
		DbSelectArea("PA5")
		DbSetOrder(1)
		If DbSeek(PA1->PA1_FILIAL+PA1->PA1_ENVELO+PA1->PA1_CODCLI+PA1->PA1_LOJA)
			While !PA5->(Eof()) .And. PA5->PA5_FILIAL == PA1->PA1_FILIAL .And. PA5->PA5_ENVELO == PA1->PA1_ENVELO .And. ;
				PA5->PA5_CLIENT == PA1->PA1_CODCLI .And. PA5->PA5_LOJA == PA1->PA1_LOJA
				If PA5->PA5_STATUS == "E"
					lEnvTerc := .T.
				EndIf
				DbSelectArea("PA5")
				PA5->(DbSkip())
			End
		EndIf
		
		DbSelectArea("PA1")
		If lEnvTerc .And. !lProduz
			lEnvTerc := .F.
			DbSkip()
			LOOP
		EndIf
		
		nSequen := 0
		
		// Verifica se o envelope ja foi faturado ou precificado
		//
		IF PA1->PA1_FLGSTA $("P/F/D/T")		//== "P" .OR. PA1->PA1_FLGSTA == "F" .Or. PA1->PA1_FLGSTA == "D" .Or. PA1->PA1_FLGSTA == "F"
			lFatur := .T.
		ELSE
			lFatur := .F.
		ENDIF
		
		// Inicializa variaveis de controle para gravacao do registro no arquivo
		// temporario
		cFil      := PA1->PA1_FILIAL
		cCli      := PA1->PA1_CODCLI
		cLoja     := PA1->PA1_LOJA
		cNomeCli  := SUBSTR(PA1->PA1_NOMCLI,1,20)
		cEnvel    := PA1->PA1_ENVELO
		
		// Localiza os itens do envelope no arquivo de itens do envelope
		//
		dbSelectArea("PA2")
		dbSetOrder(1)
		IF !dbSeek(PA1->PA1_FILIAL + PA1->PA1_ENVELO + PA1->PA1_CODCLI + PA1->PA1_LOJA)
			dbSelectArea("PA1")
			dbSkip()
			LOOP
		ENDIF
		
		WHILE !PA2->(EOF()) .AND. PA2->PA2_FILIAL == cFil .AND. PA2->PA2_ENVELO == cEnvel  .And.;
			PA2->PA2_CLIENT == cCli .And. PA2->PA2_LOJA == cLoja
			
			// Valida o grupo do produto
			//
			DbSelectArea("SB1")
			DbSetOrder(1)
			cFilSB1 := KxRetFil("SB1","PA1->PA1_FILIAL")
			DbSeek(&(cFilSB1)+PA2->PA2_PRODUT)
			If SB1->B1_GRUPO < mv_par15 .OR. SB1->B1_GRUPO > mv_par16
				DbSelectArea("PA2")
				dbSkip()
				LOOP
			EndIf
			
			DbSelectArea("PA2")
			
			// Valida o produto
			//
			IF PA2->PA2_PRODUT < mv_par09 .OR. PA2->PA2_PRODUT > mv_par10
				DbSelectArea("PA2")
				dbSkip()
				LOOP
			ENDIF
			
			//Se nao for a mesma data de producao e o item for de reutilizacao desconsidera
			If !lProduz .And. Upper(Alltrim(PA2->PA2_NOTA)) == "REUTIL" .And. (dDatProd < mv_par03 .Or. dDatProd > mv_par04)
				DbSelectArea("PA2")
				dbSkip()
				LOOP
			EndIf

			//VALIDAR SE O ENVELOPE FOI PRODUZIDO PELA REUTILIZACAO E DEIXAR SOMENTE O ULTIMO ITEM	NO RELATORIO
			If lProduz .And. (dDatPrec < mv_par03 .Or. dDatPrec > mv_par04)
				//pesquiso ate o ultimo item
				While !PA2->(EOF()) .AND. PA2->PA2_FILIAL == cFil .AND. PA2->PA2_ENVELO == cEnvel  .And.;
					PA2->PA2_CLIENT == cCli .And. PA2->PA2_LOJA == cLoja
					DbSelectArea("PA2")
					DbSkip()
				End
				//volto a posicao para o ultimo item do Envelope
				DbSelectArea("PA2")
				DbSkip(-1)
			EndIf

			// Verifica se o produto e um Kit para explodir seus componentes
			//
			DbSelectArea("PB5")
			DbSetOrder(1)
			cFilPB5 := KxRetFil("PB5","PA1->PA1_FILIAL")
			If DbSeek(&(cFilPB5)+PA2->PA2_PRODUT)
				While !PB5->(Eof()) .And. PB5->PB5_FILIAL == &(cFilPB5) .And. PB5->PB5_CODKIT == PA2->PA2_PRODUT
					
					// Checa se o produto e servico (se nao for servico, nao tem estrutura cadastrada
					//
					IF !Kx400CkServ(PB5->PB5_CODPRO,"PA1->PA1_FILIAL")
						DbSelectArea("PB5")
						dbSkip()
						LOOP
					ENDIF
					
					// Se for Kit busca preco da tabela 01
					//
					DbSelectArea("SB0")
					DbSetOrder(1)
					cFilSB0 := KxRetFil("SB0","PA1->PA1_FILIAL")
					If DbSeek(&(cFilSB0)+PB5->PB5_CODPRO)
						nPrecoVend := SB0->B0_PRV1
					Endif
					
					DbSelectArea("PB5")
					cProd   := PB5->PB5_CODPRO
					nQtVend := IIF(PB5->PB5_FIXVAR=="F",PB5->PB5_QUANT,PB5->PB5_QUANT * PA2->PA2_QUANT)
					nPrVend  := IIF(lFatur, nQtVend * nPrecovend, 0)
					
					// A funcao Kx400DPro retorna uma matriz unidimensional com descricao do produto, codigo e nome
					// do grupo de materiais do produto
					aTempProd:= { }
					aTempProd:= Kx400DPro(cProd,"PA1->PA1_FILIAL")
					cNomeProd:= aTempProd[1]
					cGrupo   := aTempProd[2]
					cNomeGru := aTempProd[3]
					
					If lProduz .And. Upper(Alltrim(PA2->PA2_NOTA)) == "REUTIL"
						dDtEnv := dDatProd
					Else
						dDtEnv := dDatPrec
					EndIf
					// Executa a funcao de gravacao da estrutura
					Kx400Estru(cProd, dDtEnv, cFil, cCli, cLoja, cNomeCli, cEnvel, cProd,;
					cNomeProd, cGrupo, cNomeGru, nQtVend, nPrVend, lFatur, "PA2->PA2_FILIAL")
					
					DbSelectArea("PB5")
					PB5->(DbSkip())
				End
				
				DbSelectArea("PA2")
				DbSkip()
				LOOP
				
			Else		//Se nao for Kit
				
				// Checa se o produto e servico (se nao for servico, nao tem estrutura cadastrada
				//
				IF !Kx400CkServ(PA2->PA2_PRODUT,"PA1->PA1_FILIAL")
					DbSelectArea("PA2")
					dbSkip()
					LOOP
				ENDIF
				
				cProd    := PA2->PA2_PRODUT
				nQtVend  := PA2->PA2_QUANT
				nPrVend  := IIF(lFatur, nQtVend * PA2->PA2_VRUNIT, 0)
				
				// A funcao Kx400DPro retorna uma matriz unidimensional com descricao do produto, codigo e nome
				// do grupo de materiais do produto
				aTempProd:= { }
				aTempProd:= Kx400DPro(cProd,"PA1->PA1_FILIAL")
				cNomeProd:= aTempProd[1]
				cGrupo   := aTempProd[2]
				cNomeGru := aTempProd[3]

				If lProduz .And. Upper(Alltrim(PA2->PA2_NOTA)) == "REUTIL"
					dDtEnv := dDatProd
				Else
					dDtEnv := dDatPrec
				EndIf
				// Executa a funcao de gravacao da estrutura
				Kx400Estru(cProd, dDtEnv, cFil, cCli, cLoja, cNomeCli, cEnvel, cProd,;
				cNomeProd, cGrupo, cNomeGru, nQtVend, nPrVend, lFatur,"PA2->PA2_FILIAL")
				
				dbSelectArea("PA2")
				dbSkip()
			EndIf
			
		END
		
		dbSelectArea("PA1")
		dbSkip()
	END
EndIf



If mv_par19 <> 1			//Perdas ou Ambos
	
	//+--------------------------------------------------------------+
	//| Verificar as perdas							                       |
	//+--------------------------------------------------------------+
	DbSelectArea("PA8")
	DbSetOrder(1)
	dbSeek(mv_par01,.T.)
	SetRegua(LASTREC())
	
	WHILE !PA8->(EOF()) .AND. PA8->PA8_FILIAL >= mv_par01 .AND. PA8->PA8_FILIAL <= mv_par02
		
		IncRegua()
		
		If	DTOS(PA8->PA8_DATA) < DTOS(mv_par03) .OR. DTOS(PA8->PA8_DATA) > DTOS(mv_par04)
			dbSkip()
			Loop
		ElseIf PA8->PA8_CODCLI+PA8->PA8_LOJA < mv_par05+mv_par06 .OR. PA8->PA8_CODCLI+PA8->PA8_LOJA > mv_par07+mv_par08
			dbSkip()
			LOOP
		ElseIf PA8->PA8_ENVELO < mv_par13 .OR. PA8->PA8_ENVELO > mv_par14
			dbSkip()
			LOOP
		ElseIf PA8->PA8_PRODUT < mv_par09 .OR. PA8->PA8_PRODUT > mv_par10
			dbSkip()
			LOOP
		ENDIF
		
		// Inicializa variaveis de controle para gravacao do registro no arquivo
		// temporario
		cFil      := PA8->PA8_FILIAL
		cCli      := PA8->PA8_CODCLI
		cLoja     := PA8->PA8_LOJA
		DbSelectArea("SA1")
		DbSetOrder(1)
		If DbSeek(xFilial("SA1")+PA8->PA8_CODCLI+PA8->PA8_LOJA)
			cNomeCli  := SUBSTR(SA1->A1_NREDUZ,1,20)
		Else
			cNomeCli  := Space(20)
		EndIf
		cEnvel    := PA8->PA8_ENVELO
		dDataEnvel:= PA8->PA8_DATA
		
		If !Empty(PA8->PA8_ENVELO)
			DbSelectArea("PA1")
			DbsetOrder(1)
			If DbSeek(PA8->PA8_FILIAL+PA8->PA8_ENVELO+PA8->PA8_CODCLI+PA8->PA8_LOJA)
				
				// Verifica se o envelope ja foi faturado ou precificado
				//
				IF PA1->PA1_FLGSTA $("P/F/D/T")		//== "P" .OR. PA1->PA1_FLGSTA == "F" .Or.  PA1->PA1_FLGSTA == "D" .Or.  PA1->PA1_FLGSTA == "F"
					lFatur := .T.
					DbSelectArea("PA2")
					DbSetOrder(4)
					DbSeek(PA1->PA1_FILIAL+PA1->PA1_ENVELO+PA1->PA1_CODCLI+PA1->PA1_LOJA+PA8->PA8_PRODUT)
				ELSE
					lFatur := .F.
				ENDIF
				
				DbSelectArea("PA1")
				If PA1->PA1_FLGSTA < mv_par11 .OR. PA1->PA1_FLGSTA > mv_par12
					DbSelectArea("PA8")
					Dbskip()
					LOOP
				ElseIf mv_par17 == 1			//Vendidos
					If PA1->PA1_FLGSTA <> "F"
						DbSelectArea("PA8")
						dbSkip()
						LOOP
					EndIf
				ElseIf mv_par17 == 2		//Nao Vendidos
					If PA1->PA1_FLGSTA == "F"
						DbSelectArea("PA8")
						dbSkip()
						LOOP
					EndIf
				EndIf
				
				lEnvTerc := .F.
				//Verifica se o Envelope foi Enviado a Terceiros para nao entrar no Consumo
				DbSelectArea("PA5")
				DbSetOrder(1)
				If DbSeek(PA1->PA1_FILIAL+PA1->PA1_ENVELO+PA1->PA1_CODCLI+PA1->PA1_LOJA)
					While !PA5->(Eof()) .And. PA5->PA5_FILIAL == PA1->PA1_FILIAL .And. PA5->PA5_ENVELO == PA1->PA1_ENVELO .And. ;
						PA5->PA5_CLIENT == PA1->PA1_CODCLI .And. PA5->PA5_LOJA == PA1->PA1_LOJA
						If PA5->PA5_STATUS == "E"
							lEnvTerc := .T.
						EndIf
						DbSelectArea("PA5")
						PA5->(DbSkip())
					End
				EndIf
				
				DbSelectArea("PA8")
				If lEnvTerc
					lEnvTerc := .F.
					DbSelectArea("PA8")
					DbSkip()
					LOOP
				EndIf
				
			EndIf
		EndIf
		
		//
		// Valida o grupo do produto
		//
		DbSelectArea("SB1")
		DbSetOrder(1)
		cFilSB1 := KxRetFil("SB1","PA8->PA8_FILIAL")
		DbSeek(&(cFilSB1)+PA8->PA8_PRODUT)
		If SB1->B1_GRUPO < mv_par15 .OR. SB1->B1_GRUPO > mv_par16
			DbSelectArea("PA8")
			dbSkip()
			LOOP
		EndIf
		
		// Verifica se o produto e um Kit para explodir seus componentes
		//
		DbSelectArea("PB5")
		DbSetOrder(1)
		cFilPB5 := KxRetFil("PB5","PA8->PA8_FILIAL")
		If DbSeek(&(cFilPB5)+PA8->PA8_PRODUT)
			While !PB5->(Eof()) .And. PB5->PB5_FILIAL == &(cFilPB5) .And. PB5->PB5_CODKIT == PA8->PA8_PRODUT
				
				// Checa se o produto e servico (se nao for servico, nao tem estrutura cadastrada
				//
				IF !Kx400CkServ(PB5->PB5_CODPRO,"PA8->PA8_FILIAL")
					DbSelectArea("PB5")
					dbSkip()
					LOOP
				ENDIF
				
				// Se for Kit busca preco da tabela 01
				//
				DbSelectArea("SB0")
				DbSetOrder(1)
				cFilSB0 := KxRetFil("SB0","PA8->PA8_FILIAL")
				If DbSeek(&(cFilSB0)+PB5->PB5_CODPRO)
					nPrecoVend := SB0->B0_PRV1
				Endif
				
				DbSelectArea("PB5")
				cProd   := PB5->PB5_CODPRO
				nQtVend := IIF(PB5->PB5_FIXVAR=="F",PB5->PB5_QUANT,PB5->PB5_QUANT * PA8->PA8_QTD)
				nPrVend  := IIF(lFatur, nQtVend * nPrecoVend, 0)
				
				// A funcao Kx400DPro retorna uma matriz unidimensional com descricao do produto, codigo e nome
				// do grupo de materiais do produto
				aTempProd:= { }
				aTempProd:= Kx400DPro(cProd,"PA8->PA8_FILIAL")
				cNomeProd:= aTempProd[1]
				cGrupo   := aTempProd[2]
				cNomeGru := aTempProd[3]
				
				// Executa a funcao de gravacao da estrutura
				Kx400Estru(cProd, dDataEnvel, cFil, cCli, cLoja, cNomeCli, cEnvel, cProd,;
				cNomeProd, cGrupo, cNomeGru, nQtVend, nPrVend, lFatur, "PA8->PA8_FILIAL")
				
				DbSelectArea("PB5")
				PB5->(DbSkip())
			End
			
			DbSelectArea("PA8")
			DbSkip()
			LOOP
			
		Else		//Se nao for Kit
			
			// Checa se o produto e servico (se nao for servico, nao tem estrutura cadastrada
			//
			IF !Kx400CkServ(PA8->PA8_PRODUT,"PA8->PA8_FILIAL")
				DbSelectArea("SB1")
				cFilSB1 := KxRetFil("SB1","PA8->PA8_FILIAL")
				DbSeek(&(cFilSB1)+PA8->PA8_PRODUT)
				If ALLTRIM(SB1->B1_PROD) # "I"		//Se nao for insumo desconsidera
					DbSelectArea("PA8")
					dbSkip()
					LOOP
				EndIf
			ENDIF
			
			cProd    := PA8->PA8_PRODUT
			nQtVend  := PA8->PA8_QTD
			nPrVend  := IIF(lFatur, nQtVend * PA2->PA2_VRUNIT, 0)
			
			// A funcao Kx400DPro retorna uma matriz unidimensional com descricao do produto, codigo e nome
			// do grupo de materiais do produto
			aTempProd:= { }
			aTempProd:= Kx400DPro(cProd,"PA8->PA8_FILIAL")
			cNomeProd:= aTempProd[1]
			cGrupo   := aTempProd[2]
			cNomeGru := aTempProd[3]
			
			DbSelectArea("SB1")
			cFilSB1 := KxRetFil("SB1","PA8->PA8_FILIAL")
			DbSeek(&(cFilSB1)+PA8->PA8_PRODUT)
			If ALLTRIM(SB1->B1_PROD) == "I"		//Se nao for insumo desconsidera
				
				cCodComp := " " + cProd
				cNomeComp := cNomeprod
				nQtCons   := PA8->PA8_QTD
				nCusto    := Kx400CPro(ALLTRIM(cCodComp),"PA8->PA8_FILIAL") * nQtCons		//Retorna custo do produto
				
				// Executa a rotina de gravacao dos dados
				//
				cSeq      := STRZERO(1,6)
				Kx400Grava({dDataEnvel, cFil, cCli, cLoja, cNomeCli, cEnvel, cProd,;
				cNomeProd, cGrupo, cNomeGru, nQtVend, nPrVend, cCodComp,;
				cNomeComp, nQtCons, nCusto, cSeq})
			Else
				// Executa a funcao de gravacao da estrutura
				Kx400Estru(cProd, dDataEnvel, cFil, cCli, cLoja, cNomeCli, cEnvel, cProd,;
				cNomeProd, cGrupo, cNomeGru, nQtVend, nPrVend, lFatur,"PA8->PA8_FILIAL")
			EndIf
			
			dbSelectArea("PA8")
			dbSkip()
		EndIf
	END
EndIf


//
// Direciona a impressao para o grupo correto
//
dbSelectArea("TRB")

//  Ordem 1 - "Data/Filial/Componente/Produto"
//  Ordem 2 - "Data/Filial/Grupo/Produto"
//  Ordem 3 - "Data/Filial/Cliente/Produto"
IF aReturn[8] == 1
   cIndChave := "DTOS(DATAENV)+FILIAL+COMPONENT+PRODUTO"
   cabec1    := STR007
   cTitulo := cTitulo + " - " + STR014   + " - " + IIF(mv_par18==1,STR043,STR044)  + IIF(mv_par19==1," - "+STR046,IIf(mv_par19==2," - "+STR047,""))		//"Analitico","Sintetico"
ELSEIF aReturn[8] == 2
   cIndChave := "DTOS(DATAENV)+FILIAL+GRUPOPROD+PRODUTO+ENVELOPE+SEQ"
   cabec1    := STR008
   cTitulo := cTitulo + " - " + STR013   + " - " + IIF(mv_par18==1,STR043,STR044) + IIF(mv_par19==1," - "+STR046,IIf(mv_par19==2," - "+STR047,""))		//"Analitico","Sintetico"
ELSEIF aReturn[8] == 3
   cIndChave := "DTOS(DATAENV)+FILIAL+CLIENTE+ENVELOPE+PRODUTO+SEQ"
   cabec1    := STR006
   cTitulo := cTitulo + " - " + STR015   + " - " + IIF(mv_par18==1,STR043,STR044) + IIF(mv_par19==1," - "+STR046,IIf(mv_par19==2," - "+STR047,""))		//"Analitico","Sintetico"
ENDIF                                          

IF TRB->(RECCOUNT()) = 0
   MSGBOX(STR011,STR012,"ALERT")
ELSE                            
   Kx400Det(cIndChave)
ENDIF

dbSelectArea("TRB")
dbCloseArea()
FErase(cNomeArq+".DBF")

Return(Nil)
/*
+----------+----------+----------------------------+--------------------+
|Programa  |Kx400Estru|Autor  TI1469 - Paulo Felix | Data   18/096/2000 |
+----------+----------+----------------------------+--------------------|
|Descricao | Explosao das estruturas dos produtos                       |
+----------+------------------------------------------------------------|
|Uso       | Especifico projeto Kodak                                   |
+-----------------------------------------------------------------------+
*/
STATIC FUNCTION Kx400Estru(cCodProduto, dDtEnv, cFil, cCli, cLoja, cNomeCli, cEnvel, cProd,;
                           cNomeProd, cGrupo, cNomeGru, nQtVend, nPrVend, lFatur,cEstFil)
Local nFor  :=0  
Local nY    :=0

PRIVATE nEstru

aArea  := GetArea()
nEstru := 0
aEstru := { }
aEstru := EstruK400(cCodProduto,,cEstFil)		//Busca estrutura do produto

// Varre o array
//
FOR nFor := 1 TO LEN(aEstru)
   cCodComp := IIF(aEstru[nFor][1] <=16, REPLICATE(" ",aEstru[nFor][1]) + aEstru[nFor][3], REPLICATE(" ", 16) + aEstru[nFor][3])

   // A funcao Kx400DPro retorna uma matriz unidimensional com descricao do produto, codigo e nome
   // do grupo de materiais do produto
   aTempProd:= { }
   aTempProd:= Kx400DPro(ALLTRIM(cCodComp),cEstFil)
   cNomeComp:= aTempProd[1]
   
   // Localiza o componente no arquivo de estruturas
   //
   dbSelectArea("SG1")
   dbSetOrder(1)
   cFilSG1 := KxRetFil("SG1",cEstFil)
   dbSeek(&(cFilSG1) + aEstru[nFor][2] + aEstru[nFor][3])
   
   // Verifica se a quantidade e variavel ou fixa
   //
   IF SG1->G1_FIXVAR == "V"
      nQtCons := nQtVend * aEstru[nFor][4]
   ELSE
      nQtCons := aEstru[nFor][4]
   ENDIF
         
//   IF lFatur
      nCusto := Kx400CPro(ALLTRIM(cCodComp),cEstFil) * nQtCons		//Retorna custo do produto
//   ELSE
//      nCusto := 0
//   ENDIF
       
   // Executa a rotina de gravacao dos dados
   //
   cSeq := STRZERO(nFor,6)
   Kx400Grava({dDtEnv, cFil, cCli, cLoja, cNomeCli, cEnvel, cProd,;
               cNomeProd, cGrupo, cNomeGru, nQtVend, nPrVend, cCodComp,;
               cNomeComp, nQtCons, nCusto, cSeq})
NEXT

RestArea(aArea)

RETURN         
/*
+----------+----------+----------------------------+--------------------+
|Programa  | Kx400Det |Autor  TI1469 - Paulo Felix | Data   18/09/2000  |
+----------+----------+----------------------------+--------------------|
|Descricao | Impressao dos detalhes do relatorio                        |
+----------+------------------------------------------------------------|
|Uso       | Especifico projeto Kodak                                   |
+-----------------------------------------------------------------------+
*/
STATIC FUNCTION Kx400Det(cIndChave)
LOCAL cNomInd
LOCAL cGrupo1, cGrupo2, cGrupo3, cGrupoAtu1, cGrupoAtu2, cGrupoAtu3
LOCAL cProdEnv, cProdEnvAtu
LOCAL lMudaGrupo
Local nComp       
Local nY

aGrupoAnt := { }
aGrupoAtu := { }

//
// Processa o indice temporario
//
cNomInd   := CriaTrab(NIL, .F.)  
IndRegua("TRB", cNomInd, cIndChave,,,STR007)  // Organizando arquivo temporario
dbClearIndex()
dbSetIndex(cNomInd+OrdBagExt())
dbSetOrder(1)
dbGoBottom()
nUlRec := RECNO()
dbGoTop()
      
lMudaGrupo := .T.


// Avalia ordem selecionada para definir agrupamento
//
IF aReturn[8] == 1
   cGrupo := DTOS(TRB->DATAENV) + TRB->FILIAL + TRB->COMPONENT
ELSEIF aReturn[8] == 2 
   cGrupo := DTOS(TRB->DATAENV) + TRB->FILIAL + TRB->GRUPOPROD + TRB->PRODUTO + TRB->CLIENTE + TRB->LOJA + TRB->ENVELOPE   
ELSEIF aReturn[8] == 3
   cGrupo  := DTOS(TRB->DATAENV) + TRB->FILIAL + TRB->CLIENTE + TRB->LOJA + TRB->ENVELOPE + TRB->PRODUTO
   cProdEnv:= TRB->PRODUTO
ENDIF        

SetRegua(LASTREC())

WHILE !EOF()
   // Inicia o processamento
   // 
   IncRegua()
   IF li > 55
      cabec(cTitulo, cabec1, cabec2, nomeprog, tamanho, nTipo)
   ENDIF
   
   // Atualiza controle de quebra de grupo avaliando a ordem selecionada
   //
   IF aReturn[8] == 1
      cGrupoAtu   := DTOS(TRB->DATAENV) + TRB->FILIAL + TRB->COMPONENT   
   ELSEIF aReturn[8] == 2 
      cGrupoAtu   := DTOS(TRB->DATAENV) + TRB->FILIAL + TRB->GRUPOPROD + TRB->PRODUTO + TRB->CLIENTE + TRB->LOJA + TRB->ENVELOPE
   ELSEIF aReturn[8] == 3
      cGrupoAtu   := DTOS(TRB->DATAENV) + TRB->FILIAL + TRB->CLIENTE + TRB->LOJA + TRB->ENVELOPE + TRB->PRODUTO
      cProdEnvAtu := TRB->PRODUTO
   ENDIF
   
   Kx400Qb(cGrupoAtu,cGrupo)  // Introduzindo as quebras para totalizacao, usando as mesmas matrizes anteriores - Farineli
                              
   // Avalia se ha quebra de grupo
   IF aReturn[8] == 1
      IF cGrupo # cGrupoAtu
	      If mv_par18 == 1            
	         @ li, 000 PSAY REPLICATE("-",220)
	         li++
	      EndIf   	         
         lMudaGrupo := .T.
         cGrupo     := DTOS(TRB->DATAENV) + TRB->FILIAL + TRB->COMPONENT
      ENDIF
   ELSEIF aReturn[8] == 2
      IF cGrupo # cGrupoAtu
	      If mv_par18 == 1            
	         @ li, 000 PSAY REPLICATE("-",220)
	         li++
	      EndIf            
         lMudaGrupo := .T.
         cGrupo     := DTOS(TRB->DATAENV) + TRB->FILIAL + TRB->GRUPOPROD + TRB->PRODUTO + TRB->CLIENTE + TRB->LOJA + TRB->ENVELOPE
      ELSE
         If alltrim(TRB->PRODUTO) == alltrim(TRB->COMPONENT)   
            lMudaGrupo := .T.            
         Endif         
      ENDIF
   ELSEIF aReturn[8] == 3
      IF cGrupo # cGrupoAtu
	      If mv_par18 == 1      	      
	         @ li, 000 PSAY REPLICATE("-",220)
	         li++
	      EndIf            
         lMudaGrupo := .T.
         cGrupo     := DTOS(TRB->DATAENV) + TRB->FILIAL + TRB->CLIENTE + TRB->LOJA + TRB->ENVELOPE + TRB->PRODUTO
         cProdEnv   := TRB->PRODUTO
      ENDIF
   ENDIF

   // Imprime detalhes
   IF aReturn[8] == 1 
      //Data       Fl   Componente                             Qtde.       Custo Material    Produto                                 Grupo                   Qtde.     Preco de Venda    Cliente                          Envelope
      //00/00/00   00   123456789012345 12345678901234567890   00.000.00    000,000,000.00   123456789012345 12345678901234567890    0000 123456789012345    000.00    000.000.000.00    000000/00 12345678901234567890   1234567890  
      //01234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
      //0         1         2         3         4         5         6         7         8         9         10        11        12        13        14        15        16        17        18        19        20        21        22

      // Imprime os dados do grupo apenas se for quebra
      //
      IF lMudaGrupo

	      If mv_par18 == 1      
	         @li,000 PSAY DTOC(TRB->DATAENV) 
	         @li,011 PSAY TRB->FILIAL    PICTURE "@!"
	         @li,014 PSAY ALLTRIM(TRB->COMPONENT)
	         @li,030 PSAY TRB->NOMECOMP
	      EndIf   
         lMudaGrupo := .F.                        
         
      ENDIF
      
      // Imprime a estrutura
      //
      If mv_par18 == 1      
	      @li,062 PSAY TRANSFORM(TRB->QTCONSUMO, "@E 9,999.9999")      
	      @li,072 PSAY TRANSFORM(TRB->CUSTOMAT , "@E 999,999,999.99")      
	      @li,087 PSAY TRB->PRODUTO   PICTURE "@!"
	      @li,103 PSAY SubStr(TRB->DESCPROD,1,19)  PICTURE "@!"
	      @li,123 PSAY TRB->GRUPOPROD PICTURE "@!"
	      @li,128 PSAY TRB->DESCGRUPO PICTURE "@!"
	      @li,149 PSAY TRANSFORM(TRB->QTVENDA, "@E 999,999.99")
	      @li,159 PSAY TRANSFORM(TRB->PRVENDA, "@E 999,999,999.99")
	      @li,174 PSAY TRB->CLIENTE + IIF(!EMPTY(TRB->LOJA),"/" + TRB->LOJA," ")
	      @li,184 PSAY TRB->NOMECLI   PICTURE "@!"
	      @li,210 PSAY TRB->ENVELOPE  PICTURE "@!"
	      li++   	      
      EndIf
      aTotData  := Kx400Tot(aTotData ,"C",TRB->NOMECOMP,TRB->DESCGRUPO,TRB->NOMECLI) 
      aTotFil   := Kx400Tot(aTotFil  ,"C",TRB->NOMECOMP,TRB->DESCGRUPO,TRB->NOMECLI) 
      aTotComp  := Kx400Tot(aTotComp ,"C",TRB->NOMECOMP,TRB->DESCGRUPO,TRB->NOMECLI) 
      aTotGeral := Kx400Tot(aTotGeral,"C",TRB->NOMECOMP,TRB->DESCGRUPO,TRB->NOMECLI) 

   ELSEIF aReturn[8] == 2
      //Data      Fl  Grupo           Produto                       Cliente                        Envelope                          Qtde.       Preco de Venda   Componente                           Qtde.      Custo Material
      //00/00/00  00  0000 123456789012345  123456789012345 12345678901234567890  000000/00 12345678901234567890 1234567890  000.00  000.000.000.00  xxxxxxxxxxxxxxxx123456789012345  12345678901234567890  00.000.00  000.000.000.00
      //01234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
      //0         1         2         3         4         5         6         7         8         9         10        11        12        13        14        15        16        17        18        19        20        21        22
        
      // Imprime os dados do grupo apenas se for quebra
      //
      IF lMudaGrupo
	      If mv_par18 == 1      
	         @li,000 PSAY DTOC(TRB->DATAENV) 
	         @li,010 PSAY TRB->FILIAL    PICTURE "@!"
	         @li,013 PSAY TRB->GRUPOPROD PICTURE "@!"
	         @li,017 PSAY TRB->DESCGRUPO PICTURE "@!"
	         @li,034 PSAY TRB->PRODUTO   PICTURE "@!"
	         @li,050 PSAY TRB->DESCPROD  PICTURE "@!"
	         @li,072 PSAY TRB->CLIENTE + IIF(!EMPTY(TRB->LOJA),"/" + TRB->LOJA," ")
	         @li,082 PSAY TRB->NOMECLI   PICTURE "@!"
	         @li,103 PSAY TRB->ENVELOPE  PICTURE "@!"
	         @li,116 PSAY TRANSFORM(TRB->QTVENDA, "@E 999,999.99")
	         @li,126 PSAY TRANSFORM(TRB->PRVENDA, "@E 999,999,999.99")
         EndIf
         aTotData  := Kx400Tot(aTotData ,"P",TRB->NOMECOMP,TRB->DESCGRUPO,TRB->NOMECLI) 
         aTotFil   := Kx400Tot(aTotFil  ,"P",TRB->NOMECOMP,TRB->DESCGRUPO,TRB->NOMECLI) 
	      aTotGrupo := Kx400Tot(aTotGrupo,"P",TRB->NOMECOMP,TRB->DESCGRUPO,TRB->NOMECLI)  
	      aTotGeral := Kx400Tot(aTotGeral,"P",TRB->NOMECOMP,TRB->DESCGRUPO,TRB->NOMECLI)  
         
         lMudaGrupo := .F.                        
      ENDIF
      
      // Imprime a estrutura
      //
      If mv_par18 == 1      
	      @li,143 PSAY TRB->COMPONENT
	      @li,158 PSAY TRB->NOMECOMP
	      @li,190 PSAY TRANSFORM(TRB->QTCONSUMO, "@E 9,999.9999")
	      @li,206 PSAY TRANSFORM(TRB->CUSTOMAT , "@E 999,999,999.99")
	      li++     
      EndIf
      aTotData  := Kx400Tot(aTotData ,"C",TRB->NOMECOMP,TRB->DESCGRUPO,TRB->NOMECLI)   
      aTotFil   := Kx400Tot(aTotFil  ,"C",TRB->NOMECOMP,TRB->DESCGRUPO,TRB->NOMECLI)  
      aTotGrupo := Kx400Tot(aTotGrupo,"C",TRB->NOMECOMP,TRB->DESCGRUPO,TRB->NOMECLI)  
      aTotGeral := Kx400Tot(aTotGeral,"C",TRB->NOMECOMP,TRB->DESCGRUPO,TRB->NOMECLI)  
      
		//Acumula componentes na Data
		nComp := ASCAN(aCompDta,{ |x| x[1] == TRB->COMPONENT})
		If nComp == 0
			AADD(aCompDta,{TRB->COMPONENT,TRB->QTCONSUMO,TRB->CUSTOMAT,TRB->NOMECOMP})
		Else
			For nY := 1 to Len(aCompDta)
				If aCompDta[nY,1] == TRB->COMPONENT
					aCompDta[nY,2] := aCompDta[nY,2] + TRB->QTCONSUMO
					aCompDta[nY,3] := aCompDta[nY,3] + TRB->CUSTOMAT
				EndIf
			Next nY
		EndIf

   ELSEIF aReturn[8] == 3
      //Data      Fl  Cliente                         Envelope    Produto                               Grupo                 Qtde.   Preco de Venda   Componente                                              Qtde.   Custo Material
      //00/00/00  00  000000/00 12345678901234567890  1234567890  123456789012345 12345678901234567890  0000 123456789012345  000.00  000.000.000.00   xxxxxxxxxxxxxx123456789012345  12345678901234567890  00.000.00  000,000,000.00
      //01234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
      //0         1         2         3         4         5         6         7         8         9         10        11        12        13        14        15        16        17        18        19        20        21        22
      IF lMudaGrupo
	      If mv_par18 == 1      
	         @li,000 PSAY DTOC(TRB->DATAENV) 
	         @li,010 PSAY TRB->FILIAL    PICTURE "@!"
	         @li,013 PSAY TRB->CLIENTE + IIF(!EMPTY(TRB->LOJA),"/" + TRB->LOJA," ")
	         @li,023 PSAY TRB->NOMECLI   PICTURE "@!"
	         @li,043 PSAY TRB->ENVELOPE  PICTURE "@!"
	         @li,054 PSAY TRB->PRODUTO   PICTURE "@!"
	         @li,070 PSAY TRB->DESCPROD  PICTURE "@!"
	         @li,090 PSAY TRB->GRUPOPROD PICTURE "@!"
	         @li,095 PSAY TRB->DESCGRUPO PICTURE "@!"
	         @li,116 PSAY TRANSFORM(TRB->QTVENDA, "@E 999,999.99")
	         @li,126 PSAY TRANSFORM(TRB->PRVENDA, "@E 999,999,999.99")
         EndIf
         aTotData  := Kx400Tot(aTotData ,"P",TRB->NOMECOMP,TRB->DESCGRUPO,TRB->NOMECLI)  
         aTotFil   := Kx400Tot(aTotFil  ,"P",TRB->NOMECOMP,TRB->DESCGRUPO,TRB->NOMECLI)  
         aTotCli   := Kx400Tot(aTotCli  ,"P",TRB->NOMECOMP,TRB->DESCGRUPO,TRB->NOMECLI)  
         aTotGeral := Kx400Tot(aTotGeral,"P",TRB->NOMECOMP,TRB->DESCGRUPO,TRB->NOMECLI)  
        
         lMudaGrupo := .F.
      ELSE
         IF cProdEnvAtu # cProdEnv .or. alltrim(TRB->PRODUTO) == alltrim(TRB->COMPONENT)   
		     If mv_par18 == 1	         
	            @li,054 PSAY TRB->PRODUTO   PICTURE "@!"
	            @li,070 PSAY TRB->DESCPROD  PICTURE "@!"
	            @li,090 PSAY TRB->GRUPOPROD PICTURE "@!"
	            @li,095 PSAY TRB->DESCGRUPO PICTURE "@!"
	            @li,116 PSAY TRANSFORM(TRB->QTVENDA, "@E 999,999.99")
	            @li,126 PSAY TRANSFORM(TRB->PRVENDA, "@E 999,999,999.99")
	         EndIf   
            cProdEnv := TRB->PRODUTO
         ENDIF         
      ENDIF
      
      // Imprime a estrutura
      //
      If mv_par18 == 1      
	      @li,143 PSAY TRB->COMPONENT
	      @li,158 PSAY TRB->NOMECOMP
	      @li,190 PSAY TRANSFORM(TRB->QTCONSUMO, "@E 9,999.9999")
	      @li,206 PSAY TRANSFORM(TRB->CUSTOMAT , "@E 999,999,999.99")
	      li++	      
      EndIf
      aTotData  := Kx400Tot(aTotData ,"C",TRB->NOMECOMP,TRB->DESCGRUPO,TRB->NOMECLI)  
      aTotFil   := Kx400Tot(aTotFil  ,"C",TRB->NOMECOMP,TRB->DESCGRUPO,TRB->NOMECLI)  
      aTotCli   := Kx400Tot(aTotCli  ,"C",TRB->NOMECOMP,TRB->DESCGRUPO,TRB->NOMECLI)  
      aTotGeral := Kx400Tot(aTotGeral,"C",TRB->NOMECOMP,TRB->DESCGRUPO,TRB->NOMECLI)  

		//Acumula componentes na Data
		nComp := ASCAN(aCompDta,{ |x| x[1] == TRB->COMPONENT})
		If nComp == 0
			AADD(aCompDta,{TRB->COMPONENT,TRB->QTCONSUMO,TRB->CUSTOMAT,TRB->NOMECOMP})
		Else
			For nY := 1 to Len(aCompDta)
				If aCompDta[nY,1] == TRB->COMPONENT
					aCompDta[nY,2] := aCompDta[nY,2] + TRB->QTCONSUMO
					aCompDta[nY,3] := aCompDta[nY,3] + TRB->CUSTOMAT
				EndIf
			Next nY
		EndIf

   ENDIF
  
   dbSelectArea("TRB")
   dbSkip()
END

cGrupoAtu := "----------------------------------------------------------------"

IF li > 55
   cabec(cTitulo, cabec1, cabec2, nomeprog, tamanho, nTipo)
ENDIF

Kx400Qb(cGrupoAtu,cGrupo)

IF li > 55
   cabec(cTitulo, cabec1, cabec2, nomeprog, tamanho, nTipo)
ENDIF

Kx400Imp("GER",aTotGeral)

IF li > 55
   cabec(cTitulo, cabec1, cabec2, nomeprog, tamanho, nTipo)
ENDIF

@ li, 000 PSAY REPLICATE("-",220)
li++

Roda(0,"",tamanho)

IF !EMPTY(cNomInd)
   FErase(cNomInd+OrdBagExt())
ENDIF

Set Filter To

If aReturn[5] == 1
   Set Printer To
   Commit
   ourspool(cWnrel) //Chamada do Spool de Impressao
Endif

MS_FLUSH() //Libera fila de relatorios em spool

RETURN
/*
+----------+----------+----------------------------+--------------------+
|Programa  |Kx400Grava|Autor  TI1469 - Paulo Felix | Data   18/09/2000  |
+----------+----------+----------------------------+--------------------|
|Descricao | Grava dados do arquivo temporario de transacao do relatorio|
+----------+------------------------------------------------------------|
|Uso       | Especifico projeto Kodak                                   |
+-----------------------------------------------------------------------+
*/
STATIC Function Kx400Grava(aGravaDados)
LOCAL aArea
LOCAL nFor 
           
aArea := GetArea()

//
// Seleciona a área de trabalho e grava os dados informador via parametro
//
dbSelectArea("TRB")
RecLock("TRB",.T.)

FOR nFor := 1 TO FCOUNT()
   FIELDPUT(nFor, aGravaDados[nFor])
NEXT

MsUnlock()

RestArea(aArea)

RETURN
/*
+----------+-----------+----------------------------+-------------------+
|Programa  |Kx400CkServ|Autor  TI1469 - Paulo Felix | Data   18/09/2000 |
+----------+-----------+----------------------------+-------------------|
|Descricao | Verifica se o produto e um servico                         |
+----------+------------------------------------------------------------|
|Uso       | Especifico projeto Kodak                                   |
+-----------------------------------------------------------------------+
*/
STATIC Function Kx400CkServ(cProduto,cCkFil)

LOCAL aArea
LOCAL lRet
Local cFilSB1


aArea := GetArea()
lRet  := .F.

dbSelectArea("SB1")
dbSetOrder(1)
cFilSB1 := KxRetFil("SB1",cCkFil)
IF dbSeek(&(cFilSB1)+cProduto)
   IF ALLTRIM(SB1->B1_PROD) # "P"
      lRet := .T.
   ENDIF
ENDIF

RestArea(aArea)

RETURN(lRet)
/*
+----------+----------+-----------------------------+-------------------+
|Programa  |Kx400DPro | Autor  TI1469 - Paulo Felix | Data   18/09/2000 |
+----------+----------+-----------------------------+-------------------|
|Descricao | Retorna o nome do produto                                  |
+----------+------------------------------------------------------------|
|Uso       | Especifico projeto Kodak                                   |
+-----------------------------------------------------------------------+
*/
STATIC Function Kx400DPro(cProduto,cDpFil)

LOCAL aArea
LOCAL cDRet, cGRet, cNGRet
Local cFilSB1, cFilSBM


aArea := GetArea()
cRet  := "                    "
cGRet := "    "
cNGRet:= "               "

dbSelectArea("SB1")
dbSetOrder(1)
cFilSB1 := KxRetFil("SB1",cDpFil)
IF dbSeek(&(cFilSB1)+cProduto)
   cRet := SUBSTR(SB1->B1_DESC,1,20)
   IF !EMPTY(SB1->B1_GRUPO)
      cGRet:= SB1->B1_GRUPO
   ENDIF
ENDIF

dbSelectArea("SBM")
dbSetOrder(1)
cFilSBM := KxRetFil("SBM",cDpFil)
IF dbSeek(&(cFilSBM)+cGRet)
   cNGRet:= SUBSTR(SBM->BM_DESC,1,15)
ENDIF

RestArea(aArea)

RETURN({cRet, cGRet, cNGRet})
/*
+----------+----------+-----------------------------+-------------------+
|Programa  |Kx400CPro | Autor  TI1469 - Paulo Felix | Data   18/09/2000 |
+----------+----------+-----------------------------+-------------------|
|Descricao | Retorna o custo do produto                                 |
+----------+------------------------------------------------------------|
|Uso       | Especifico projeto Kodak                                   |
+-----------------------------------------------------------------------+
*/
STATIC Function Kx400CPro(cCodigo,cCpFil)

LOCAL aArea
LOCAL nRet
Local cFilSB2


aArea := GetArea()

dbSelectArea("SB2")
dbSetOrder(1)
cFilSB2 := KxRetFil("SB2",cCpFil)
IF dbSeek(&(cFilSB2)+cCodigo)
   nRet := SB2->B2_CM1
ELSE
   nRet := 0
ENDIF

RestArea(aArea)

RETURN(nRet)
/*
+----------+----------+-----------------------------+-------------------+
|Programa  |Kx400Qb() | Autor  TI1122 - M Farineli  | Data   14/11/2000 |
+----------+----------+-----------------------------+-------------------|
|Descricao | Efetua quebra de acordo com a ordem selecionada            |
+----------+------------------------------------------------------------|
|Uso       | Especifico projeto Kodak                                   |
+-----------------------------------------------------------------------+
*/
Static Function Kx400Qb(cGrupoAtu,cGrupo)
  

IF aReturn[8] == 1
	If Substr(cGrupo,1,8) # Substr(cGrupoAtu,1,8)   // Data
	    aTotComp  := Kx400Imp("COM",aTotComp)
	    aTotFil   := Kx400Imp("FIL",aTotFil)	    	
	    aTotData  := Kx400Imp("DTA",aTotData)
	ElseIf Substr(cGrupo,9,2) # Substr(cGrupoAtu,9,2)   // Filial
	    aTotComp  := Kx400Imp("COM",aTotComp)	    	
	    aTotFil   := Kx400Imp("FIL",aTotFil)
	ElseIf Substr(cGrupo,11,15) # Substr(cGrupoAtu,11,15)     // Componente
	    aTotComp  := Kx400Imp("COM",aTotComp)
	EndIf	    
ELSEIF aReturn[8] == 2
	If Substr(cGrupo,1,8) # Substr(cGrupoAtu,1,8)   // Data
	    aTotGrupo := Kx400Imp("GRP",aTotGrupo)	        	
	    aTotFil   := Kx400Imp("FIL",aTotFil)		    
	    aTotData  := Kx400Imp("DTA",aTotData)
	ElseIf Substr(cGrupo,9,2) # Substr(cGrupoAtu,9,2)   // Filial
	    aTotGrupo := Kx400Imp("GRP",aTotGrupo)	    	
	    aTotFil   := Kx400Imp("FIL",aTotFil)
	ElseIf Substr(cGrupo,11,4) # Substr(cGrupoAtu,11,4)     // Grupo
	    aTotGrupo := Kx400Imp("GRP",aTotGrupo)
	EndIf
ELSEIF aReturn[8] == 3
	If Substr(cGrupo,1,8) # Substr(cGrupoAtu,1,8)   // Data
	    aTotCli   := Kx400Imp("CLI",aTotCli)	
	    aTotFil   := Kx400Imp("FIL",aTotFil)	
	    aTotData  := Kx400Imp("DTA",aTotData)
	ElseIf Substr(cGrupo,9,2) # Substr(cGrupoAtu,9,2)   // Filial
	    aTotCli   := Kx400Imp("CLI",aTotCli)	
	    aTotFil   := Kx400Imp("FIL",aTotFil)
	ElseIf Substr(cGrupo,11,8) # Substr(cGrupoAtu,11,8)     // Cliente/Loja
	    aTotCli   := Kx400Imp("CLI",aTotCli)
	EndIf
ENDIF

Return
/*
+----------+----------+-----------------------------+-------------------+
|Programa  |Kx400Tot  | Autor  TI1122 - M Farineli  | Data   14/11/2000 |
+----------+----------+-----------------------------+-------------------|
|Descricao | Totaliza o array informado no parametro                    |
+----------+------------------------------------------------------------|
|Uso       | Especifico projeto Kodak                                   |
+-----------------------------------------------------------------------+
*/
Static Function Kx400Tot(aMatriz,cCusPr,cDesProd,cDesGrup,cDesCli)

If aReturn[8] == 1
   aMatriz[1] := aMatriz[1] + TRB->QTCONSUMO
   aMatriz[2] := aMatriz[2] + TRB->CUSTOMAT
   aMatriz[3] := aMatriz[3] + TRB->QTVENDA
   aMatriz[4] := aMatriz[4] + TRB->PRVENDA
   aMatriz[5] := cDesProd
Else
   If cCusPr == "P"
   	aMatriz[1] := aMatriz[1] + TRB->QTVENDA
   	aMatriz[2] := aMatriz[2] + TRB->PRVENDA  
   EndIf
   If cCusPr == "C"
   	aMatriz[3] := aMatriz[3] + TRB->QTCONSUMO
   	aMatriz[4] := aMatriz[4] + TRB->CUSTOMAT
   EndIf
   If aReturn[8] == 2 
	   aMatriz[5] := cDesGrup
   Else	   
	   aMatriz[5] := cDesCli
   EndIf	
EndIf

Return(aMatriz)
/*
+----------+----------+-----------------------------+-------------------+
|Programa  |Kx400Imp  | Autor  TI1122 - M Farineli  | Data   14/11/2000 |
+----------+----------+-----------------------------+-------------------|
|Descricao | Imprime e reinicializa o array de total de quebra          |
+----------+------------------------------------------------------------|
|Uso       | Especifico projeto Kodak                                   |
+-----------------------------------------------------------------------+
*/
Static Function Kx400IMp(cQueb,aMatriz)

Local nY,nX, nComp, nGerComp, lAchou := .F.
Local nA     
Local nZ

IF aReturn[8] == 1
	//Data       Fl   Componente                             Qtde.       Custo Material    Produto                                 Grupo                   Qtde.     Preco de Venda    Cliente                          Envelope
	//00/00/00   00   123456789012345 12345678901234567890   00.000.00    000,000,000.00   123456789012345 12345678901234567890    0000 123456789012345    000.00    000.000.000.00    000000/00 12345678901234567890   1234567890
	//01234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
	//0         1         2         3         4         5         6         7         8         9         10        11        12        13        14        15        16        17        18        19        20        21        22
	
	// Imprime os dados do grupo apenas se for quebra

    @ li, 000 PSAY REPLICATE("-",220)
    li++
	
	If cQueb == "DTA"
		@li,000 PSAY OemToAnsi(STR016)
		@li,025 PSAY DTOC(STOD(Substr(cGrupo,1,8))) Picture "@D 99/99/99"
	EndIf
	If cQueb == "FIL"
		@li,000 PSAY OemToAnsi(STR019) + " " + Substr(cGrupo,9,2)
	EndIf
	If cQueb == "COM"
		@li,000 PSAY OemToAnsi(STR020) + " " + Substr(cGrupo,11,15) + " - " + aMatriz[5]
		
		//Acumula componentes na Data
		nComp := ASCAN(aCompDta,{ |x| x[1] == SubStr(cGrupo,11,15)})
		If nComp == 0
			AADD(aCompDta,{SubStr(cGrupo,11,15),aMatriz[1],aMatriz[2],aMatriz[5]})
		Else
			For nY := 1 to Len(aCompDta)
				If aCompDta[nY,1] == SubStr(cGrupo,11,15)
					aCompDta[nY,2] := aCompDta[nY,2] + aMatriz[1]
					aCompDta[nY,3] := aCompDta[nY,3] + aMatriz[2]
				EndIf
			Next nY
		EndIf
		
		//Acumula componentes no Geral
		nGerComp := ASCAN(aCompGer,{ |x| x[1] == SubStr(cGrupo,11,15)})
		If nGerComp == 0
			AADD(aCompGer,{SubStr(cGrupo,11,15),aMatriz[1],aMatriz[2],aMatriz[5]})
		Else
			For nY := 1 to Len(aCompGer)
				If aCompGer[nY,1] == SubStr(cGrupo,11,15)
					aCompGer[nY,2] := aCompGer[nY,2] + aMatriz[1]
					aCompGer[nY,3] := aCompGer[nY,3] + aMatriz[2]
				EndIf
			Next nY
		EndIf
		
	EndIf
	If cQueb == "GER"
		@li,000 PSAY OemToAnsi(STR021)
	EndIf
	
	@li,060 PSAY TRANSFORM(aMatriz[1], "@E 999,999.9999")
	@li,072 PSAY TRANSFORM(aMatriz[2], "@E 999,999,999.99")
	li++
	
	//Imprime totais por componente na data
	If cQueb == "DTA"
		For nX := 1 to Len(aCompDta)
			@li,000 PSAY STR020			//Totais do Componente: 
			@li,011 PSAY aCompDta[nX,1] + " - " + aCompDta[nX,4]
			@li,060 PSAY TRANSFORM(aCompDta[nX,2], "@E 999,999.9999")
			@li,072 PSAY TRANSFORM(aCompDta[nX,3], "@E 999,999,999.99")
			li++
		Next nX
		aCompDta := {}
	EndIf
	
   //Imprime totais gerais por componente
	If cQueb == "GER"
		For nX := 1 to Len(aCompGer)
			@li,000 PSAY STR020			//Totais do Componente: 
			@li,011 PSAY aCompGer[nX,1] + " - " + aCompGer[nX,4]
			@li,060 PSAY TRANSFORM(aCompGer[nX,2], "@E 999,999.9999")
			@li,072 PSAY TRANSFORM(aCompGer[nX,3], "@E 999,999,999.99")
			li++
		Next nX
		aCompGer := {}
	EndIf
	
ELSEIF aReturn[8] == 2
	//Data      Fl  Grupo                 Produto                               Cliente                        Envelope    Qtde.   Preco de Venda  Componente                                             Qtde.      Custo Material
	//00/00/00  00  0000 123456789012345  123456789012345 12345678901234567890  000000/00 12345678901234567890 1234567890  000.00  000.000.000.00  xxxxxxxxxxxxxxxx123456789012345  12345678901234567890  00.000.00  000.000.000.00
	//01234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
	//0         1         2         3         4         5         6         7         8         9         10        11        12        13        14        15        16        17        18        19        20        21        22
	
	// Imprime os dados do grupo apenas se for quebra

    @ li, 000 PSAY REPLICATE("-",220)
    li++

	If cQueb == "DTA"
		@li,000 PSAY OemToAnsi(STR016)
		@li,025 PSAY DTOC(STOD(Substr(cGrupo,1,8))) Picture "@D 99/99/99"
	EndIf
	If cQueb == "FIL"
		@li,000 PSAY OemToAnsi(STR019) + " " + Substr(cGrupo,9,2)
	EndIf
	If cQueb == "GRP"
		@li,000 PSAY OemToAnsi(STR017) + " " + Substr(cGrupo,11,4) + " - " + aMatriz[5]
	EndIf
	If cQueb == "GER"
		@li,000 PSAY OemToAnsi(STR021)
	EndIf
	
	@li,116 PSAY TRANSFORM(aMatriz[1], "@E 999,999.99")
	@li,126 PSAY TRANSFORM(aMatriz[2], "@E 999,999,999.99")
	@li,188 PSAY TRANSFORM(aMatriz[3], "@E 999,999.9999")
	@li,206 PSAY TRANSFORM(aMatriz[4], "@E 999,999,999.99")
	li++

   
	//Imprime totais por componente na data
	If cQueb == "DTA"
		//Acumula componentes no Geral
	   For nZ := 1 to Len(aCompDta)
	   	For nA := 1 to Len(aCompGer)
	   		 If aCompDta[nZ,1] == aCompGer[nA,1]
	   		 	 aCompGer[nA,2] := aCompGer[nA,2] + aCompDta[nZ,2]
	   		 	 aCompGer[nA,3] := aCompGer[nA,3] + aCompDta[nZ,3]	   		 	 
	   		 	 aCompGer[nA,4] := aCompDta[nZ,4]
	   		    lAchou := .T.
	   		 EndIf
	   	Next nA
	   	If !lAchou
				AADD(aCompGer,{aCompDta[nZ,1],aCompDta[nZ,2],aCompDta[nZ,3],aCompDta[nZ,4]})   	
	   	EndIf
	   	lAchou := .F.
	   Next nZ
	   
      //Imprime totais da Data
		For nX := 1 to Len(aCompDta)
			@li,000 PSAY STR020			//Totais do Componente: 
			@li,011 PSAY aCompDta[nX,1] + " - " + aCompDta[nX,4]
			@li,188 PSAY TRANSFORM(aCompDta[nX,2], "@E 999,999.9999")
			@li,206 PSAY TRANSFORM(aCompDta[nX,3], "@E 999,999,999.99")
			li++
		Next nX
		aCompDta := {}
	EndIf

   //Imprime totais gerais por componente
	If cQueb == "GER"
		For nX := 1 to Len(aCompGer)
			@li,000 PSAY STR020			//Totais do Componente: 
			@li,011 PSAY aCompGer[nX,1] + " - " + aCompGer[nX,4]
			@li,188 PSAY TRANSFORM(aCompGer[nX,2], "@E 999,999.9999")
			@li,206 PSAY TRANSFORM(aCompGer[nX,3], "@E 999,999,999.99")
			li++
		Next nX
		aCompGer := {}
	EndIf
		
ELSEIF aReturn[8] == 3
	//Data      Fl  Cliente                         Envelope    Produto                               Grupo                 Qtde.   Preco de Venda   Componente                                              Qtde.   Custo Material
	//00/00/00  00  000000/00 12345678901234567890  1234567890  123456789012345 12345678901234567890  0000 123456789012345  000.00  000.000.000.00   xxxxxxxxxxxxxx123456789012345  12345678901234567890  00.000.00  000,000,000.00
	//01234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
	//0         1         2         3         4         5         6         7         8         9         10        11        12        13        14        15        16        17        18        19        20        21        22

    @ li, 000 PSAY REPLICATE("-",220)
    li++

	If cQueb == "DTA"
		@li,000 PSAY OemToAnsi(STR016)
		@li,025 PSAY DTOC(STOD(Substr(cGrupo,1,8))) Picture "@D 99/99/99"
	EndIf
	If cQueb == "FIL"
		@li,000 PSAY OemToAnsi(STR019) + " " + Substr(cGrupo,9,2)
	EndIf
	If cQueb == "CLI"
		@li,000 PSAY OemToAnsi(STR018) + " " + Substr(cGrupo,11,8) + " - " + aMatriz[5]
	EndIf
	If cQueb == "GER"
		@li,000 PSAY OemToAnsi(STR021)
	EndIf
	
	@li,116 PSAY TRANSFORM(aMatriz[1], "@E 999,999.99")
	@li,126 PSAY TRANSFORM(aMatriz[2], "@E 999,999,999.99")
	@li,188 PSAY TRANSFORM(aMatriz[3], "@E 999,999.9999")
	@li,206 PSAY TRANSFORM(aMatriz[4], "@E 999,999,999.99")
	li++

	//Imprime totais por componente na data
	If cQueb == "DTA"
		//Acumula componentes no Geral
	   For nZ := 1 to Len(aCompDta)
	   	For nA := 1 to Len(aCompGer)
	   		 If aCompDta[nZ,1] == aCompGer[nA,1]
	   		 	 aCompGer[nA,2] := aCompGer[nA,2] + aCompDta[nZ,2]
	   		 	 aCompGer[nA,3] := aCompGer[nA,3] + aCompDta[nZ,3]	   		 	 
	   		 	 aCompGer[nA,4] := aCompDta[nZ,4]
	   		    lAchou := .T.
	   		 EndIf
	   	Next nA
	   	If !lAchou
				AADD(aCompGer,{aCompDta[nZ,1],aCompDta[nZ,2],aCompDta[nZ,3],aCompDta[nZ,4]})   	
	   	EndIf
	   	lAchou := .F.
	   Next nZ
	   
      //Imprime totais da Data
		For nX := 1 to Len(aCompDta)
			@li,000 PSAY STR020			//Totais do Componente: 
			@li,011 PSAY aCompDta[nX,1] + " - " + aCompDta[nX,4]
			@li,188 PSAY TRANSFORM(aCompDta[nX,2], "@E 999,999.9999")
			@li,206 PSAY TRANSFORM(aCompDta[nX,3], "@E 999,999,999.99")
			li++
		Next nX
		aCompDta := {}
	EndIf

   //Imprime totais gerais por componente
	If cQueb == "GER"
		For nX := 1 to Len(aCompGer)
			@li,000 PSAY STR020			//Totais do Componente: 
			@li,011 PSAY aCompGer[nX,1] + " - " + aCompGer[nX,4]
			@li,188 PSAY TRANSFORM(aCompGer[nX,2], "@E 999,999.9999")
			@li,206 PSAY TRANSFORM(aCompGer[nX,3], "@E 999,999,999.99")
			li++
		Next nX
		aCompGer := {}
	EndIf

ENDIF

// Reinicializa o array de totalizacao

aMatriz[1] := 0
aMatriz[2] := 0
aMatriz[3] := 0
aMatriz[4] := 0
aMatriz[5] := ""

Return(aMatriz)
/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡…o   ³ Estrut   ³ Autor ³ Rodrigo de A. Sartorio³ Data ³ 03/08/95 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡…o³ Faz a explosao de uma estrutura a partir do SG1            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Sintaxe  ³ ExpA1:=Estrut(ExpC1)                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Codigo do produto a ser explodido                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Observa‡„o³ Como e uma funcao recursiva precisa ser criada uma variavel³±±
±±³          ³ private nEstru com valor 0 antes da chamada da fun‡„o.     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MATR875                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/
Static Function EstruK400(cProduto,nQuant,cFilEst)

LOCAL nRegi
LOCAL nQuantItem:=0
Local cFilSG1


nQuant:=IF(nQuant == NIL,1,nQuant)
nEstru++
If nEstru == 1
	aEstrutura:={}
EndIf
dbSelectArea("SG1")
dbSetOrder(1)
cFilSG1 := KxRetFil("SG1",cFilEst)
dbSeek(&(cFilSG1)+cProduto)
While !Eof() .And. G1_FILIAL+G1_COD == &(cFilSG1)+cProduto
	nRegi:=Recno()
	If G1_COD != G1_COMP
		nProcura:=aScan(aEstrutura,{|x| x[1] == nEstru .And. x[2] == G1_COD .And. x[3] == G1_COMP .And. x[5] == G1_TRT})
		If nProcura  = 0
			nQuantItem:=ExplEstr(nQuant)
			AADD(aEstrutura,{nEstru,G1_COD,G1_COMP,nQuantItem,G1_TRT,G1_GROPC,G1_OPC})
		EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica se existe sub-estrutura                ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		nRecno:=Recno()
		dbSeek(&(cFilSG1)+G1_COMP)
		IF Found()
			Estrut(G1_COD,nQuantItem)
			nEstru --
		Else
			dbGoto(nRecno)
			nProcura:=aScan(aEstrutura,{|x| x[1] == nEstru .And. x[2] == G1_COD .And. x[3] == G1_COMP .And. x[5] == G1_TRT})
			If nProcura  = 0
				nQuantItem:=ExplEstr(nQuant)
				AADD(aEstrutura,{nEstru,G1_COD,G1_COMP,nQuantItem,G1_TRT,G1_GROPC,G1_OPC})
			EndIf
		Endif
	EndIf
	dbGoto(nRegi)
	dbSkip()
Enddo

Return(aEstrutura)
