#INCLUDE "PROTHEUS.CH"
/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±± Programa = VALNUMSER													   ±±
±± Autor = Roberto Zaniboni                                                ±±
±± Data = 05/11/14   													   ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±± Descricao = Rotina que valida o numero de serie no apontamento          ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±± Uso = Nitere - PCP                                                      ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/
User Function VALNUMSER
// Declaracao de variavel local
Local nNumSerie := M->D3_NUMSER
Local cNumOP	:= ""
Local nQuant	:= 1 
local cTM		:= getmv("MV_#TM")
// Pergunta qual e a OP
If nNumSerie == 0

	Return 0
    	
Endif    	

// Acessa a tabela de numero de serie
DbselectArea("SZF")
Dbsetorder(2)
Dbgotop()
If Dbseek(xFilial("SZF")+Str(nNumSerie,8,0))

	// Valida se numero de serie ja foi apontado      
	If Alltrim(Dtos(ZF_DTAPO)) == ""                       
		
		cNumOP := ZF_NUM + ZF_ITEM + ZF_SEQUEN
	
	Else
		     
		Aviso("Atenção","Numero de serie ja foi apontado...",{"Ok"},2)
		Return 0    

	Endif
		
Else
    
    If nNumSerie == 0 
    
    	Return 0
    
    Else
     
	    // Numero de serie nao encontrada 
		Aviso("Atenção","Numero de serie nao pertence a esta OP...",{"Ok"},2)
		Return 0    
	
	Endif
	
Endif

// Atualiza campo de ordem de producao
M->D3_OP := cNumOP 

// Dispara valida do campo D3_OP
If ! A250IniOP() 
     
	Return 0

Endif

// Informa apontamento de uma unidade
M->D3_QUANT := 1                  

// Dispara valida do campo D3_QUANT
If ! A240Quant()
     
	Return 0

Endif

// Informa operacao
M->D3_TM := cTM

Return nNumSerie