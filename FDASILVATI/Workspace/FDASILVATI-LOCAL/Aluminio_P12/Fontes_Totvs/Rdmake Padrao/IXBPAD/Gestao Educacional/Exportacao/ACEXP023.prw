#include "rwmake.ch"      
#include "PROTHEUS.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ACEXP023  ºAutor  ³Karen Honda         º Data ³  11/11/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Geração de arquivo para a tabela SHORARIO                  º±±
±±º          ³ Exportação para o Classis RM                               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºSintaxe   ³ ACEXP023( ExpC1, ExpC2, ExpC3, ExpC4, ExpC5 )              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ExpC1 - Codigo da Empresa do Protheus                       º±±
±±º          ³ExpC2 - Codigo da Filial do Protheus                        º±±
±±º          ³ExpC3 - Tipo de Curso escolhido para processamento          º±±
±±º          ³ExpC4 - Path e nome do arquivo para gerar o TXT             º±±
±±º          ³ExpC5 - Path e nome do arquivo para gerar o LOG de erro     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso		 ³ Migracao de Dados - GE (Gestao Educacional) p/ Classis Net ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
  
User Function ACEXP023 (cEmpresa, cFil, cTipCur, cArqTxt, cArqLog)
Local cDesc 	 := ""
Local lRet       := .T.
Local cQuery     := ""                                                                        
Local aDiaSem    := {"1","2", "3", "4", "5", "6", "7"}  // dias da semana
Local nX         := 0
Local nI		 := 1
Local cTexto     := ""
Local nTotRegs   := 0
Local nContador  := 0
Local nTamRegua  := 0

       
cQuery := " SELECT DISTINCT SX5.X5_DESCRI, SX5.X5_CHAVE, JBD.JBD_HORA1, JBD.JBD_HORA2 FROM "
cQuery += retsqlname('SX5') + " SX5, " + retsqlname('JBD') + " JBD "
cQuery += "  WHERE SX5.X5_FILIAL = '" + xFilial('SX5') + "'" 
cQuery += " 	AND JBD.JBD_FILIAL = '" + xFilial('JBD') + "'"
cQuery += " 	AND SX5.X5_TABELA = 'F5' "
cQuery += " 	AND SX5.X5_CHAVE = JBD.JBD_TURNO "
cQuery += " 	AND JBD.D_E_L_E_T_ = ' ' "
cQuery += " 	AND SX5.D_E_L_E_T_ = ' ' " 
cQuery := ChangeQuery(cQuery)
iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)
dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"TCQ", .F., .T.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta a regua de processamento³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
TCQ->(dbEval({|| NTAMREGUA += 1 }))
TCQ->(dbGoTop())
oReguaProc:NTOTAL := nTamRegua  //::Seta Tamanho
oReguaProc:Set(0) //::Inicia a regua em zero

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Inicia a gravacao no arquivo TXT³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
While TCQ->( !Eof() )
       
    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Grava registro no TXT³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
	nX := 1
	cDesc := TCQ->X5_DESCRI
	While alltrim(cDesc) == alltrim(TCQ->X5_DESCRI)
		For nI := 1 to len(aDiaSem)
			cTexto := Alltrim( str( val(cEmpresa) ) ) 							+ ";"  	// CODCOLIGADA 
			cTexto += Alltrim( str( val(cFil)     ) )  						+ ";"  	// CODFILIAL
			cTexto += Alltrim( cTipCur )                						+ ";"  	// CODTIPOCURSO
            cTexto += U_AExpLen(TCQ->X5_DESCRI,15,'X5_DESCRI',.F.,cArqLog,0) 	+ ";"   // NOMETURNO
			cTexto += aDiaSem[nI]                      							+ ";"  	// DIASEMANA
			cTexto += Alltrim( TCQ->JBD_HORA1 )  	   							+ ";"  	// HORAINICIAL <HH:MM>
			cTexto += Alltrim( TCQ->JBD_HORA2 )  								+ ";"  	// HORAFINAL <HH:MM>
			cTexto += Alltrim( (strzero(nX,2)))   			   							// AULA
			U_AExpGrArq(cArqtxt, cTexto)
	  	Next nI                         
	  	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Incrementa a regua de processamento³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
		nContador++
		oReguaProc:Set(nContador)
		cMMProcess := "SHORARIO - Exportando registro "+alltrim(str(nContador))+" de "+alltrim(str(nTamRegua))
		oMMProcess:Refresh()
	  	
	  	nX++
		TCQ->( dbSkip() )
  	EndDo	
EndDo

//ÚÄÄÄÄÄÄÄÄÄÄÄ¿
//³Fecha areas³
//ÀÄÄÄÄÄÄÄÄÄÄÄÙ
Iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)
  
Return lRet