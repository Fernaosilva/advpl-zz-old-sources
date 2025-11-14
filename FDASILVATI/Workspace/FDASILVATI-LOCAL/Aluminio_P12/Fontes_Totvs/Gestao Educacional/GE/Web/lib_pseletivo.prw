#INCLUDE "PROTHEUS.CH"   
#INCLUDE "APWEBEX.CH"
#INCLUDE "TBICONN.CH"
/*

FUNCAO QUE RETORNA DATA E HORARIO DA PROVA PARA O PROCESSO SELETIVO

AUTOR. WILKER VALLADARES

*/
Function PSDtProva(cProcesso,cFase,cTipo, cCandidato)
local aArea     := GetArea()
local cDtProva     := ""
local aRetorno  := {} 
Local cDataPro	:= ""
Local cHrNorIni := ""
Local cHrNorFim := ""
Local lAgenda   := ACUPD32()

Default cCandidato := ""
cProcesso := Padr(cProcesso,TamSx3("JAI_CODIGO")[1])
cFase     := Padr(cFase,TamSx3("JAI_FASE")[1])
cDtProva  := ACRetDTP(cProcesso, cCandidato, cFase )

If valtype(cDtProva)=="A"
	cDataPro  := cDtProva[1]
	cHrNorIni := cDtProva[2]
	cHrNorFim := cDtProva[3]
Endif
JAI->(dbsetorder(1))

if JAI->( dbseek(xFilial("JAI")+cProcesso+cFase+ If (!Empty(cDataPro),cDataPro,cDtProva)) )
	if cTipo == "4" // ADVENTISTA
		if Empty(JAI->JAI_DTESP) // se nao tiver, prevalece a normal
			if !Empty(JAI->JAI_DTNOR) // verifica se existe normal
				if lAgenda
					AADD(aRetorno,{JAI->JAI_DTNOR,JAI->JAI_HRNDE,JAI->JAI_HRNATE})
				else
					AADD(aRetorno,{JAI->JAI_DTNOR,,})				                                                                  	
				endif
			endif
		else
			if !Empty(JAI->JAI_DTESP) // verifica se existem data especial
				AADD(aRetorno,{JAI->JAI_DTESP,JAI->JAI_HREDE,JAI->JAI_HREATE})
			endif
		endif
	else
		if !Empty(JAI->JAI_DTNOR)
			if lAgenda
				AADD(aRetorno,{JAI->JAI_DTNOR,Iif(!Empty(cDataPro),cHrNorIni,JAI->JAI_HRNDE),IIf(!Empty(cDataPro),cHrNorFim,JAI->JAI_HRNATE)})
			else
				AADD(aRetorno,{JAI->JAI_DTNOR,Iif(!Empty(cDataPro),cHrNorIni,''),IIf(!Empty(cDataPro),cHrNorFim,'')})
			endif
		endif
	endif
endif

// restaurar ambiente anterior
Restarea(aArea)
return aRetorno




/*

FUNCAO PARA INSERIR AS PERGUNTAS DE UM DETERMINADO PROCESSO SELETIVO

AUTOR. WILKER VALLADARES

*/

FUNCTION PROCPESQ(cProcesso)
Local aArea    := GetArea()
Local cCodPesq := ""
Local aPerg    := {}

dbselectarea("JA6")
dbsetorder(1)

if dbseek( xFilial("JA6")+cProcesso )
	
	cCodPesq := JA6->JA6_CODPES
	
	dbselectarea( "SUP" )
	if dbseek( xFilial("SUP")+cCodPesq )
		
		While SUP->UP_FILIAL == xFilial("SUP") .AND. ;
			SUP->UP_CODCAMP == cCodPesq
			
			if SUP->UP_IDTREE == "0000000" // pergunta
				AADD(aPerg,{cCodPesq, SUP->UP_CARGO,SUP->UP_DESC,SUP->UP_TIPOOBJ})
			endif
			
			
			SUP->(dbskip())
		End
		
	endif
endif
Restarea(aArea)
Return aPerg


/*

FUNCAO PARA INSERIR AS PERGUNTAS DE UM DETERMINADO PROCESSO SELETIVO

AUTOR. WILKER VALLADARES

*/

FUNCTION PROCRESP(cCodPesq, cPergunta)
Local aArea    := GetArea()
Local aResp    := {}

dbselectarea("SUP")
dbsetorder(1)

if dbseek(xfilial("SUP")+cCodPesq+cPergunta)
	                          
	xFilial("JAI")
	
	While SUP->UP_FILIAL == xFilial("SUP") .AND. ;
		SUP->UP_CODCAMP == cCodPesq .AND. ;
		SUP->UP_IDTREE = cPergunta
		
		AADD(aResp,{SUP->UP_CARGO,SUP->UP_DESC})
		
		
		SUP->(dbskip())
	End
	
Endif

Restarea(aArea)
Return aResp
