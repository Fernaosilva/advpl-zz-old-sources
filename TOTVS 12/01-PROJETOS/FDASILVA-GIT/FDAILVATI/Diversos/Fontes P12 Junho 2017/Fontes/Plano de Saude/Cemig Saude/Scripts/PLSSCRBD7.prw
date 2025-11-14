#Include 'Protheus.ch'
#Include 'TopConn.ch'
#INCLUDE "RPTDEF.CH"
#INCLUDE "TBICONN.CH"

function PLSSCRBD7(cCodLdp, cCodPeg)
	Processa( {|| /*aResult := */ PLSSCRQRY(cCodLdp, cCodPeg)}, "Processando Guias ... ")
return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ PLSSCRBD7  ³ Autor ³ Roberto Arruda    ³ Data ³ 02.04.17      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Funcao que gera BD7 para os registros da BD6 que não possuem  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
function PLSSCRQRY(cCodLdp, cCodPeg, cOriMov)

Local nRecTr1 
Local cQuery  := ""
Local cTipGui := ""
Local cFile := "\temp\BD7_atualizadas.txt" 
Local nH

Local lCompacta := .T.
Local lSucess 


default cCodLdp := '0001,0002,0003,0004,9000,9999'
default cCodPeg := ""
default cOriMov := ""

cQuery	:= "select BD6.R_E_C_N_O_ RECNO, BD6_ORIMOV,BD6_CODLDP, BD6_CODPEG, BD6_NUMERO, BD6_TIPGUI, BD6_VLPGMA, BD6_CODPAD, BD6_CODPRO, BD6_CODTAB,    " 
cQuery	+= "	   BD6_CODOPE, BD6_CODRDA, BD6_REGEXE, BD6_SIGEXE, BD6_ESTEXE, BD6_CDPFRE, BD6_CODESP, BD6_CODLOC,  " 
cQuery	+= "	   BD6_LOCAL, BD6_SEQUEN, BD6_ORIMOV, BD6_DATPRO													"
cQuery	+= "  from "+RetSqlName("BD6")+" BD6        "
cQuery	+= " where not exists 						"
cQuery	+= "   (select * 							"
cQuery	+= "      from "+RetSqlName("BD7")+" BD7    "
cQuery	+= "     where BD6_FILIAL = BD7_FILIAL AND 	"
cQuery	+= "           BD6_CODOPE = BD7_CODOPE AND 	"
cQuery	+= "           BD6_CODLDP = BD7_CODLDP AND 	"
cQuery	+= "           BD6_CODPEG = BD7_CODPEG AND 	"
cQuery	+= "           BD6_NUMERO = BD7_NUMERO AND	"
cQuery	+= "           BD6_ORIMOV = BD7_ORIMOV AND	"
cQuery	+= "           BD7.D_E_L_E_T_ = '') 		"

if !empty(cCodLdp)
	cQuery	+= "           and BD6_CODLDP in ("+cCodLdp+")		"
endif

cQuery	+= "           and BD6_FASE   <> '4'				"


if !empty(cOriMov)
	cQuery	+= "           and BD6_ORIMOV in  (" + cOriMov + ")"
end

//cQuery  += " and BD6_CODPEG = '00039744'  "
//cQuery  += " and BD6_NUMERO = '00000001'  " 

cQuery	+= "   and BD6.D_E_L_E_T_ = ''				"

if !empty(cCodPeg)
	cQuery	+= " and BD6_CODPEG IN (" + cCodPeg + ")"
end 

cQuery := ChangeQuery(cQuery)

If Select("TRBBD7") > 0
	TRBBD7->(DbCloseArea())
EndIf

TCQUERY cQuery New Alias "TRBBD7"
					
DbSelectArea( "TRBBD7" )

TRBBD7->(DbGoTop())

Count To nRecTr1

TRBBD7->(DbGoTop())

if nRecTr1 > 0
	If MsgYesNo("Serão processados " + alltrim(str(nRecTr1)) + " registros da BD6. Deseja Prosseguir ?")
		nH := fCreate(cFile) 
		If nH == -1 
		   MsgStop("Falha ao criar arquivo - erro "+str(ferror())) 
		   Return 
		Endif 
		
		While TRBBD7->(!Eof())
			
			cTipGui := TRBBD7->BD6_TIPGUI
			
			BD6->(DbGoTo(TRBBD7->RECNO))
				
			PLS720IBD7({}, TRBBD7->BD6_VLPGMA, TRBBD7->BD6_CODPAD,TRBBD7->BD6_CODPRO,TRBBD7->BD6_CODTAB,;
			               TRBBD7->BD6_CODOPE, TRBBD7->BD6_CODRDA,TRBBD7->BD6_REGEXE,TRBBD7->BD6_SIGEXE,;
						   TRBBD7->BD6_ESTEXE, TRBBD7->BD6_CDPFRE,TRBBD7->BD6_CODESP,;
						   TRBBD7->BD6_CODLOC+TRBBD7->BD6_LOCAL,"1", TRBBD7->BD6_SEQUEN,;
		                   TRBBD7->BD6_ORIMOV /* '5' Para internação e Honorario 2*/,cTipGui,stod(TRBBD7->BD6_DATPRO),,,,,,,,,{},,IIF(cTipGui == "06",.T.,.F.)/*lHonor*/)
			     
		    // Escreve o texto mais a quebra de linha CRLF 
		    fWrite(nH,"Local: " + TRBBD7->BD6_CODLDP + " PEG:" + TRBBD7->BD6_CODPEG + " Numero: " + TRBBD7->BD6_NUMERO + " OriMov: " + TRBBD7->BD6_ORIMOV + " Recno: " + alltrim(str(TRBBD7->RECNO)) + chr(13)+chr(10) ) 
		     
		    TRBBD7->(DbSkip())
			IncProc()
		enddo
		
		fClose(nH)
		
		MsgAlert("Processo finalizado com sucesso.")
	
		lSucess := CpyS2T(cFile,"c:\totvs\",lCompacta)
	
		// Trata retorno da cópia
		if lSucess
		  MsgAlert("Cópia efetuada com sucesso para a estação:  c:\totvs\BD7_atualizadas.txt" )
		else
		  MsgAlert("Falha na cópia")
		endif		
	endif	
endif

return