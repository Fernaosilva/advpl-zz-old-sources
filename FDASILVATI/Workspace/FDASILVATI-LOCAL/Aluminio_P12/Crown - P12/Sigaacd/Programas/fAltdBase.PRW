#include "rwmake.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±ºPrograma  ³fAltdBase ºAutor  ³Adriano Luis Brandaoº Data ³  10/02/05   º±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€ŽO:³ Funcao que altera a Data Base do Sistema conforme parâmetro³±±
±±³          ³ MV_CRWDFAT                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³ Chamada padr„o para programas em RDMake. 		          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³USADO EM: ³ Estoque/Custos - Crown Tampas                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€ŽO INICIAL.		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA 				          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Katia Bugov   ³08032006³Detalhar a alteracao                          ³±±
±±³ Marion        ³27/01/09³Projeto Aruma - Fuso horario                  ³±±
±±³ Alberto       ³24/03/09³Projeto A005/09-Nao alterar a data do         ³±±
±±³               ³        ³faturamento para o dia anterior se o horario  ³±±
±±³               ³        ³estiver entre 00:00 e 06:00 hs.               ³±±
±±³Alex Borges    ³23/10/15³Chamado 333842. Alterar database quando for   ³±±
±±³               ³        ³horario de verão em outras filiais.           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function fAltdBase(_lTipo)

//------------------------------------------------
// Incluido por Marion em 27/01/09 - Projeto Aruma 
//------------------------------------------------
Local _nFusoH := GetMv("MV_CRWHORA")
//------------------------------------------------

//------------------------------------------------
// Incluido por Alberto em 24/03/09 - Projeto Alteracao data faturamento 
//------------------------------------------------
Local _lAltData := GetMv("CE_ALTDATA")
//------------------------------------------------

If Alltrim(GETMV("MV_CRWDFAT")) == "N"
	If _lTipo
		_cHora		:= Transform(Time(),"99:99:99")
        //------------------------------------------------
        // Alterado por Marion em 27/01/09 - Projeto Aruma 
        //------------------------------------------------
		//_nHora		:= Val(Left(_cHora,2))
		_nHora		:= Val(Left(_cHora,2)) + _nFusoH
        //------------------------------------------------

		//------------------------------------------------
		// Alterado por Alberto em 24/03/09 - Projeto Alteracao data faturamento 
		//------------------------------------------------
//			dDataBase	:= iif(_nHora < 6,MSDATE()-1,dDataBase)
			//dDataBase	:= iif(_nHora < 6 .and. _lAltData,MSDATE()-1,dDataBase) //Alex Borges  - 23/10/15 - Chamado 333842
			dDataBase	:= iif(_nFusoH < 0 .and. Val(Left(_cHora,2)) = 0 .and. _lAltData,dDataBase-1,dDataBase)
        //------------------------------------------------
	Else
		dDataBase 	:= MSDATE()
	EndIf
EndIf

Return