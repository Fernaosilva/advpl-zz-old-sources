#INCLUDE "PROTHEUS.CH"
#INCLUDE "UPDMNTCH.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ UPDMNT38  ³ Autor ³ Hugo Rizzo Pereira   ³ Data ³ 03/01/12 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Update responsavel pela integração entre os modulos de     ³±±
±±³          ³ Manutenção de Ativos (SIGAMNT) e Chao de Fabrica (SIGASFC).³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ UPDMNT38                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function UPDMNT38()
	
	Local cModulo := "MNT"
	Local bPrepar := {|| MNT38INI() }
	Local nVersao := 1
	
	NGCriaUpd(cModulo, bPrepar, nVersao)
	
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ MNT38INI  ³ Autor ³ Hugo Rizzo Pereira   ³ Data ³ 03/01/12 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Funcao que carrega variaveis para alteracao do dicionario. ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ UPDMNT38                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function MNT38INI()
	
	aSx2 := {}
	aSx6 := {}
	aSix := {}
	
	//-------------------------------
	// Preparando SIX - Tabelas
	//-------------------------------
	aAdd( aSx2, { "ST3", Nil, Nil, Nil, Nil, Nil, Nil } )
	aAdd( aSx2, { "TTY", Nil, Nil, Nil, Nil, Nil, Nil } )
	aAdd( aSx2, { "TSK", Nil, Nil, Nil, Nil, Nil, Nil } )
	
	//-------------------------------
	// Preparando SIX - Indices
	//-------------------------------
	
	// ST3 - Bloqueio de Recursos
	
	aAdd( aSix, {	"ST3", "3", "T3_FILIAL+T3_CODBEM+DTOS(T3_DTINI)+T3_HRINI", ;
					STR0371 + " + " + STR0372 + " + " + STR0373, ; 				// "Bem" ## "Dt Inicial" ## "Hora Inicial"
					STR0371 + " + " + STR0372 + " + " + STR0373, ; 				// "Bem" ## "Dt Inicial" ## "Hora Inicial"
					STR0371 + " + " + STR0372 + " + " + STR0373, "S", "S" } )	// "Bem" ## "Dt Inicial" ## "Hora Inicial"
    
	// TTY - Bloqueio de Especialidades
	
	aAdd( aSix, {	"TTY", "3", "TTY_FILIAL+TTY_ORDEM+TTY_PLANO+TTY_TAREFA+TTY_CODESP+DTOS(TTY_DTINI)+TTY_HRINI", ;
					STR0374 + " + " + STR0375  + " + " +  STR0376  + " + " +  STR0377  + " + " +  STR0378  + " + " +  STR0379, ; 				// "Ordem" ## "Plano" ## "Tarefa" ## "Cod. Espec." ## "Dt. Bloqueio" ## "Hr. Bloqueio"
					STR0374 + " + " + STR0375  + " + " +  STR0376  + " + " +  STR0377  + " + " +  STR0378  + " + " +  STR0379, ; 				// "Ordem" ## "Plano" ## "Tarefa" ## "Cod. Espec." ## "Dt. Bloqueio" ## "Hr. Bloqueio"
					STR0374 + " + " + STR0375  + " + " +  STR0376  + " + " +  STR0377  + " + " +  STR0378  + " + " +  STR0379, "S", "S" } )	// "Ordem" ## "Plano" ## "Tarefa" ## "Cod. Espec." ## "Dt. Bloqueio" ## "Hr. Bloqueio"
	
	// TSK - Responsáveis pela Filial
	
	aAdd( aSix, {	"TSK", "2", "TSK_FILIAL+TSK_FILMS+TSK_PROCES+TSK_CODFUN",;
					STR0380 + " + " + STR0381 + " + " + STR0382, ; 				// "Filial MS" ## "Processo" ## "Funcionario"
					STR0380 + " + " + STR0381 + " + " + STR0382, ; 				// "Filial MS" ## "Processo" ## "Funcionario"
					STR0380 + " + " + STR0381 + " + " + STR0382, "S", "S" } )	// "Filial MS" ## "Processo" ## "Funcionario"
	
	//-------------------------------
	// Preparando SX6 - Parametros
	//-------------------------------
	
	// Integração com SIGASFC (Chão de Fábrica) - Possível erro durante geração do Plano de Manutenção
	
	                                                    
	aAdd( aSx6, { "MV_NGSEGPL", "N",	STR0383 , ; // "Define ação caso hajam inconsistencias durante a"
										STR0383 , ; // "Define ação caso hajam inconsistencias durante a"
										STR0383 , ; // "Define ação caso hajam inconsistencias durante a"
										STR0384 , ; // "geração do plano de manutenção, quando integrado"
										STR0384 , ; // "geração do plano de manutenção, quando integrado"
										STR0384 , ; // "geração do plano de manutenção, quando integrado"
										STR0385 , ; // "com SFC. 1=Cancela inconsistentes;2=Cancela plano."
										STR0385 , ; // "com SFC. 1=Cancela inconsistentes;2=Cancela plano."
										STR0385 , ; // "com SFC. 1=Cancela inconsistentes;2=Cancela plano."
										"1", "1", "1", "S"} )
	
Return