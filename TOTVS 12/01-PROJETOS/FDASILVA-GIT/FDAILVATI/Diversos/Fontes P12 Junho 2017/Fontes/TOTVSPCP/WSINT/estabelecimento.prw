#INCLUDE "TOTVS.CH"
#INCLUDE "RESTFUL.CH"

Class Estab
	data cod_estab_erp
	data des_estab
	Method New()
EndClass

Method New() Class Estab
	self:cod_estab_erp := ""
	self:des_estab := ""
Return

Static Function GEMOpenSM0(lShared)
    Local lOpen := .F.                  
    Local i := 0 
    
    If !Empty(Select("SM0")) 
		lOpen := .T. 
	Else
		For i := 1 To 20
			dbUseArea(.T., , "SIGAMAT.EMP", "SM0", lShared, .F.) 
			If !Empty(Select("SM0")) 
				lOpen := .T. 
				dbSetIndex("SIGAMAT.IND")
				Exit
			EndIf
			Sleep(500) 
		Next 
	EndIf    

Return lOpen

WSRESTFUL establishment DESCRIPTION "API para interação com estabelecimento(Grupo de Empresa e Filial do Protheus)"
	 
	WSDATA count      AS INTEGER
	WSDATA startIndex AS INTEGER
	 
	WSMETHOD GET DESCRIPTION 'Retorna todos estabelecimentos(Grupo de empresas e Filiais cadastrados no Protheus, concatenado com um "|" )' WSSYNTAX "/establishment"
 
END WSRESTFUL
 
// O metodo GET nao precisa necessariamente receber parametros de querystring, por exemplo:
// WSMETHOD GET WSSERVICE spike 
WSMETHOD GET WSRECEIVE startIndex, count WSSERVICE establishment

	Local aEstab := {}
	Local oEstab
	
	GEMOpenSM0(.T.)
	SM0->(dbGotop())
	
	while SM0->(! Eof())
		
		oEstab := Estab():New()
		
		oEstab:cod_estab_erp := SM0->M0_CODIGO + "." + AllTrim(SM0->M0_CODFIL)
		oEstab:des_estab := AllTrim(SM0->M0_NOME) + " - " + AllTrim(SM0->M0_FILIAL)
		
		aAdd(aEstab, oEstab)		
		
		SM0->(dbSkip())
	end
	 
	// define o tipo de retorno do método
	::SetContentType("application/json")	 

	::SetResponse(FWJsonSerialize(aEstab,.F.,.T.))
Return .T.
 