#include "verscct.ch"
#include "protheus.ch"

#define CCT_LAST_UPDATE "09/12/2008"

Template Function VersCCT()
	Aviso(STR0001,; //"Sobre o Template CCT"
	      STR0002 + Chr(13) + Chr(10) +; //"Microsiga Software S/A 2004 - Todos os direitos reservados."
	      STR0003 + Chr(13) + Chr(10) + Chr(13) + Chr(10) +; //"Template CCT - Template de Engenharia e Construção"
          STR0004 + CCT_LAST_UPDATE + Chr(13) + Chr(10) +; //"Build do Template : "
	      STR0005 + AllTrim(GetMv("MV_PMSCCT"))+If(GetMv("MV_PMSCCT")<>"2"," = Atencao!! Template Inativo"," = Template Ativo")  + Chr(13) + Chr(10) +; //"Configuração do Parametro MV_PMSCCT : "
	      STR0006 + AllTrim(GetMV("MV_PMSCUST"))+If(GetMv("MV_PMSCUST")<>"2"," = Atencao!! Composicoes NAO Unitarias"," = Composicoes Unitarias")  + Chr(13) + Chr(10),; //"Configuração do Parametro MV_PMSCUST : "
	      {"Ok"}, 3) 
Return 


User Function CreateTemplate()

Return CreateTemplate()
