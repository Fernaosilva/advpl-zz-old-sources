User Function WSAPUSR014()

Local cTitulo	:= AllTrim(ParamIxb[1])
Local cNome		:= ""           
   
	//cTitulo: Contem o a descricao do item no menu
	//Validar com o nome que deseja incluindo acentuacao.
	//Retorna o nome da funcao que chamara a pagina de usuario

/*	
	If Upper(cTitulo) == "CERTIFICAÇÕES MICROSIGA" .Or. Upper(cTitulo) == "CERTIFICACOES MICROSIGA" .Or.;
		cTitulo == "Certificacoes Microsiga" .Or. cTitulo == "Certificações Microsiga"
		cNome := "W_PWSA088()"
		Conout("Reconheceu o titulo da pagina")
	Else
		cNome := "W_PWSA076()"
		Conout("Nao reconheceu o titulo")	
	EndIf
*/

	If "CERTIF" $ Upper(cTitulo) .And. "MICROSIGA" $ Upper(cTitulo) //Certificacoes Microsiga
		cNome := "W_PWSA088()"	
	Else
		cNome := "W_PWSA076()"	
	EndIf
	
Return cNome