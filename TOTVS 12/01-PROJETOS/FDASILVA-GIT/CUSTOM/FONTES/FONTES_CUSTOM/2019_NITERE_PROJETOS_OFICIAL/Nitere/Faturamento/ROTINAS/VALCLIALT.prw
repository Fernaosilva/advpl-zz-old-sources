#INCLUDE "PROTHEUS.CH"
#INCLUDE "RWMAKE.CH"
/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±± Programa = VALCLIALT													   ±±
±± Autor = Roberto Zaniboni                                                ±±
±± Data = 15/04/15   													   ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±± Descricao = Rotina que efetua a validação da alteração do cliente       ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±± Uso = Microboard                                                        ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/                       
User Function VALCLIALT
// Declaração de variaveis
Local bRet 			:= .T.
Local cUserAtual 	:= PSWID()

If Altera

	If m->a1_msblql == "1"
	
		If cUserAtual $ GetMV("MV_USECTB")  
	     
			bRet := .T.
		
		Else        
	
			Aviso("Atenção","Você não tem permição para utilizar essa opção no campo bloqueio. Altere para a opção 1 = Sim...",{"Ok"},2)		
			bRet := .F.
	
		Endif
		
	elseIf alltrim(m->a1_msblql) == ""
	
		If cUserAtual $ GetMV("MV_USECTB") .and. alltrim(m->a1_msblql) == ""
		
			Aviso("Atenção","Campo de bloqueio e de preenchimento obrigatorio.",{"Ok"},2)		
			bRet := .F.
			
		else
		
			bRet := .T.
			
		endif
		
	Endif
	
elseif Inclui
		 
	if m->a1_msblql == '2' .or. empty(m->a1_msblql)
		m->a1_msblql == '1'
	endif
    
Endif

Return bRet 