#INCLUDE "wsgacxfw.ch"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "APWEBSRV.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³WebService³ SIGAGAC  ³ Autor ³ Cesar Eduardo Valadao ³ Data ³18/02/2004³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ WebServices do Modulo Gestao de Acervos                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
WSSTRUCT WSPublications
	WSDATA Title				AS String					// Titulo
	WSDATA aAuthors				AS ARRAY OF WSDetailsAuthors OPTIONAL
	WSDATA aLocalizations		AS ARRAY OF WSDetailsLocalizations OPTIONAL
	WSDATA PublishingHouse		AS String					// Editora
	WSDATA PublicationID		AS String					// Numero da Publicacao
	WSDATA Availability			AS INTEGER					// Exemplares Disponiveis
	WSDATA TypePublication		AS String OPTIONAL					// Tipo da Publicacao (1-Livro, 2-Periodico, 3-Monografia)
	WSDATA YearPublication      AS String OPTIONAL					// Ano de publicacao
	WSDATA PlacePrefered		AS String OPTIONAL					// Local (acervo) preferido pelo usuario
	WSDATA TypeSearch			AS String OPTIONAL					// Tipo de Publicacao - TABELA
ENDWSSTRUCT

WSSTRUCT WSDetailsCopy
	WSDATA CopyID				AS String					// Numero do Exemplar
	WSDATA NoteID				AS String					// Numero de Chamada
	WSDATA Archives				AS String					// Numero do Tombo
	WSDATA Volume				AS String					// Volume
	WSDATA Edition				AS String					// Edicao     
	WSDATA Available            AS Integer					// Disponivel 1=Sim, 0=Nao
	WSDATA DataLib				AS String OPTIONAL			// Data Prevista da Liberacao da Reserva/Emprestimo
ENDWSSTRUCT

WSSTRUCT WSDetailsAuthors
	WSDATA Name					AS String					// Nome do Autor
	WSDATA Type					AS String					// Tipo do Autor (1=Escritor;2=Descritor;3=Ilustrador;4=Tradutor)
ENDWSSTRUCT

WSSTRUCT WSDetailsLocalizations
	WSDATA IDLocalization		AS String					// Codigo da Localizacao
	WSDATA Localization			AS String					// Nome do Local
ENDWSSTRUCT

WSSTRUCT WSDetailsBooks
	WSDATA Group				AS String					// Grupo
	WSDATA Area					AS String					// Area de Conhecimento
	WSDATA Title				AS String					// Titulo
	WSDATA OriginalTitle		AS String					// Titulo Original
	WSDATA SubTitle				AS String					// Sub-Titulo
	WSDATA Colection			AS String					// Colecao
	WSDATA Subject				AS String					// CDD / Cutter
	WSDATA PublishYear			AS INTEGER					// Ano de Publicacao
	WSDATA PublishPlace			AS String					// Local de Publicacao
	WSDATA State				AS String					// Estado de Publicacao
	WSDATA Country				AS String					// Pais de Publicacao
	WSDATA Idiom				AS String					// Idioma da Publicacao
	WSDATA EMail				AS String					// E-Mail de Divulgacao
	WSDATA Site					AS String					// Site de Divulgacao
	WSDATA Synthesis			AS String					// Sintese da Publicacao
	WSDATA HavePhoto			AS BOOLEAN					// Tem Foto da Publicacao
	WSDATA Remark				AS String					// Observacao
	WSDATA Summary				AS String					// Resumo da Publicacao
	WSDATA ISBN					AS String					// Codigo ISBN
	WSDATA aAuthors				AS ARRAY OF WSDetailsAuthors OPTIONAL
	WSDATA PublishingHouse		AS String					// Editora
	WSDATA InstructionLevel		AS String					// Nivel de Instrucao
	WSDATA Illustrated			AS BOOLEAN					// Possui Ilustracao?
	WSDATA Pages				AS INTEGER					// Numero de Paginas
	WSDATA aCopies				AS ARRAY OF WSDetailsCopy OPTIONAL
ENDWSSTRUCT

WSSTRUCT WSDetails
	WSDATA Group				AS String					// Grupo
	WSDATA Area					AS String					// Area de Conhecimento
	WSDATA Title				AS String					// Titulo
	WSDATA OriginalTitle		AS String					// Titulo Original
	WSDATA SubTitle				AS String					// Sub-Titulo
	WSDATA Colection			AS String					// Colecao
	WSDATA Subject				AS String					// CDD / Cutter
	WSDATA PublishYear			AS INTEGER					// Ano de Publicacao
	WSDATA PublishPlace			AS String					// Local de Publicacao
	WSDATA State				AS String					// Estado de Publicacao
	WSDATA Country				AS String					// Pais de Publicacao
	WSDATA Idiom				AS String					// Idioma da Publicacao
	WSDATA EMail				AS String					// E-Mail de Divulgacao
	WSDATA Site					AS String					// Site de Divulgacao
	WSDATA Synthesis			AS String					// Sintese da Publicacao
	WSDATA HavePhoto			AS BOOLEAN					// Tem Foto da Publicacao
	WSDATA Remark				AS String					// Observacao
	WSDATA Summary				AS String					// Resumo da Publicacao
	WSDATA ISBN					AS String					// Codigo ISBN
	WSDATA aAuthors				AS ARRAY OF WSDetailsAuthors OPTIONAL
	WSDATA PublishingHouse		AS String					// Editora
	WSDATA InstructionLevel		AS String					// Nivel de Instrucao
	WSDATA Illustrated			AS BOOLEAN					// Possui Ilustracao?
	WSDATA Pages				AS INTEGER					// Numero de Paginas
	WSDATA PlaceID				AS String 					// Local selecionado
	WSDATA aCopies				AS ARRAY OF WSDetailsCopy OPTIONAL
ENDWSSTRUCT

WSSTRUCT WSDetailsPeriodicals
	WSDATA Group				AS String					// Grupo
	WSDATA Area					AS String					// Area de Conhecimento
	WSDATA Title				AS String					// Titulo
	WSDATA OriginalTitle		AS String					// Titulo Original
	WSDATA SubTitle				AS String					// Sub-Titulo
	WSDATA Colection			AS String					// Colecao
	WSDATA Subject				AS String					// CDD / Cutter
	WSDATA PublishYear			AS INTEGER					// Ano de Publicacao
	WSDATA PublishPlace			AS String					// Local de Publicacao
	WSDATA State				AS String					// Estado de Publicacao
	WSDATA Country				AS String					// Pais de Publicacao
	WSDATA Idiom				AS String					// Idioma da Publicacao
	WSDATA EMail				AS String					// E-Mail de Divulgacao
	WSDATA Site					AS String					// Site de Divulgacao
	WSDATA Synthesis			AS String					// Sintese da Publicacao
	WSDATA HavePhoto			AS BOOLEAN					// Tem Foto da Publicacao
	WSDATA Remark				AS String					// Observacao
	WSDATA Summary				AS String					// Resumo da Publicacao
	WSDATA ISSN					AS String					// Codigo ISSN
	WSDATA Folder				AS String					// Pasta
	WSDATA Number				AS String					// Numero do Periodico
	WSDATA PublishingHouse		AS String					// Editora
	WSDATA Periodicity			AS String					// Periodicidade
	WSDATA InstructionLevel		AS String					// Nivel de Instrucao
	WSDATA aCopies				AS ARRAY OF WSDetailsCopy OPTIONAL
ENDWSSTRUCT

WSSTRUCT WSDetailsThesis
	WSDATA Group				AS String					// Grupo
	WSDATA Area					AS String					// Area de Conhecimento
	WSDATA Title				AS String					// Titulo
	WSDATA OriginalTitle		AS String					// Titulo Original
	WSDATA SubTitle				AS String					// Sub-Titulo
	WSDATA Colection			AS String					// Colecao
	WSDATA Subject				AS String					// CDD / Cutter
	WSDATA PublishYear			AS INTEGER					// Ano de Publicacao
	WSDATA PublishPlace			AS String					// Local de Publicacao
	WSDATA State				AS String					// Estado de Publicacao
	WSDATA Country				AS String					// Pais de Publicacao
	WSDATA Idiom				AS String					// Idioma da Publicacao
	WSDATA EMail				AS String					// E-Mail de Divulgacao
	WSDATA Site					AS String					// Site de Divulgacao
	WSDATA Synthesis			AS String					// Sintese da Publicacao
	WSDATA HavePhoto			AS BOOLEAN					// Tem Foto da Publicacao
	WSDATA Remark				AS String					// Observacao
	WSDATA Summary				AS String					// Resumo da Publicacao
	WSDATA aAuthors				AS ARRAY OF WSDetailsAuthors OPTIONAL
	WSDATA Leader				AS String					// Orientador
	WSDATA InstructionLevel		AS String					// Nivel de Instrucao
	WSDATA Actualizations		AS String					// Numero de Atualizacoes
	WSDATA ActualizationDate	AS DATE						// Data Limite
	WSDATA PatentNumber			AS String					// Numero da Patente
	WSDATA Pages				AS INTEGER					// Numero de Paginas
	WSDATA PrivilegeDate		AS DATE						// Data do Privilegio
	WSDATA ConcessionDate		AS DATE						// Data de Concessao
	WSDATA aCopies				AS ARRAY OF WSDetailsCopy OPTIONAL
ENDWSSTRUCT

WSSTRUCT WSOKReserved
	WSDATA PublicationID		AS String					// Numero da Publicacao
	WSDATA CopyID				AS String					// Numero do Exemplar
	WSDATA LimitDate			AS DATE						// Data Limite
	WSDATA NamePublic			AS String					// Nome da Publicação
ENDWSSTRUCT

WSSTRUCT WSTpPubl
	WSDATA cTpPubl				AS String					//Tipo de Publicacao
	WSDATA cLbPubl				AS String					//Label de Publicacao	
ENDWSSTRUCT

WSSTRUCT WSCpPesq
	WSDATA cCpPesq				AS String					//Campo para pesquisa
	WSDATA cLbPesq				AS String					//Label para mostrar na combo de pesquisa
ENDWSSTRUCT

WSSTRUCT WSSubjects
	WSDATA SubjectID			AS String					// Codigo do Assunto
	WSDATA Subject				AS String					// Assunto
	WSDATA Classification		AS String					// Classificacao CDD / CDU
ENDWSSTRUCT
           
WSSTRUCT WSValuesSearch
	WSDATA UserCode				AS String
	WSDATA TypeSearch			AS String
	WSDATA TopSearch			AS String
	WSDATA aValues				AS ARRAY OF aValuesSearch OPTIONAL
ENDWSSTRUCT 

WSSTRUCT aValuesSearch
	WSDATA Field				AS String					// Campo a ser pesquisado
	WSDATA Value				AS String					// Valor a ser usado na pesquisa
	WSDATA SearchExac			AS Boolean					// Pesquisa exata?
ENDWSSTRUCT 


WSSERVICE SIGAGAC DESCRIPTION STR0001; //"Serviço de consulta sintética e analítica ao Acervo e reserva de Exemplares"
NAMESPACE "http://webservices.microsiga.com.br/sigagac.apw"
	WSDATA UserCode				AS String
	WSDATA Title				AS String	OPTIONAL		// Titulo
	WSDATA OriginalTitle		AS String	OPTIONAL		// Titulo Original
	WSDATA SubTitle				AS String	OPTIONAL		// Sub-Titulo
	WSDATA Author				AS String	OPTIONAL		// Nome do Autor
	WSDATA PublishingHouse		AS String	OPTIONAL		// Nome da Editora
	WSDATA PublishYear			AS INTEGER	OPTIONAL		// Ano de Publicacao
	WSDATA ISBN					AS String	OPTIONAL		// Codigo ISBN
	WSDATA ISSN					AS String	OPTIONAL		// Codigo ISSN
	WSDATA Leader				AS String	OPTIONAL		// Nome do Orientador
	WSDATA SubjectID			AS String	OPTIONAL		// Codigo do Assunto
	WSDATA ExactSearch			AS BOOLEAN	OPTIONAL		// Pesquisa Exata
	WSDATA TopSearch			AS INTEGER	OPTIONAL		// Numero maximo de itens a pesquisar
	WSDATA TypeSearch			AS String	OPTIONAL		// Tipo de Pesquisa solicitada
	WSDATA aPublications   		AS ARRAY OF WSPublications
//	WSDATA aValues				AS ARRAY OF WSValuesSearch	// Valores para pesquisa generica
	WSDATA stSearch				AS WSValuesSearch	// Valores para pesquisa generica 
	WSDATA blnSearchNew			AS BOOLEAN  OPTIONAL		// Utiliza a nova pesquisa?

	WSDATA cAliasPesq			AS String					//Alias dos campos 
	WSDATA PublicationID		AS String					// Numero da Publicacao
	WSDATA CopyID				AS String	OPTIONAL		// Numero do Exemplar
	WSDATA PlaceID				AS String	OPTIONAL		// Numero do Local selecionado
	WSDATA CustomerID			AS String					// Codigo do Cliente
	WSDATA CustomerUnit			AS String					// Loja do Cliente
	WSDATA TypePublic 			AS String					// Tipo de Publicacao
	
	WSDATA aDetailsBooks   		AS WSDetailsBooks
	WSDATA aDetails		   		AS WSDetails
	WSDATA aDetailsPeriodicals	AS WSDetailsPeriodicals
	WSDATA aDetailsThesis 		AS WSDetailsThesis
	WSDATA aOKReserved    		AS WSOKReserved
	WSDATA aTpPubl				AS ARRAY OF WSTpPubl
	WSDATA aCpPesq				AS ARRAY OF WSCpPesq
	WSDATA aSubjects	   		AS ARRAY OF WSSubjects
	WSDATA Photo				AS Base64Binary	OPTIONAL	// Foto da Publicacao
	
	WSMETHOD SyntheticSearchBooks		DESCRIPTION STR0002 // "Pesquisa Sintética de Livros"
	WSMETHOD SyntheticSearchPeriodicals	DESCRIPTION STR0003 // "Pesquisa Sintética de Periódicos"
	WSMETHOD SyntheticSearchThesis		DESCRIPTION STR0004 // "Pesquisa Sintética de Teses / Dissertações / Monografias"

	WSMETHOD AnalyticSearchBooks		DESCRIPTION STR0005 // "Pesquisa Analítica de Livros"
	WSMETHOD AnalyticSearch				DESCRIPTION "Pesquisa Analítica no Acervo" // "Pesquisa Analítica no Acervo"
	WSMETHOD AnalyticSearchPeriodicals	DESCRIPTION STR0006 // "Pesquisa Analítica de Periódicos"
	WSMETHOD AnalyticSearchThesis		DESCRIPTION STR0007 // "Pesquisa Analítica de Teses / Dissertações / Monografias"
	WSMETHOD GetPhoto					DESCRIPTION STR0008 // "Retorna a foto de uma Publicação"
	WSMETHOD GetSubject					DESCRIPTION STR0009 // "Retorna todos os assuntos disponíveis para pesquisa"

   	WSMETHOD Reservation				DESCRIPTION STR0010 // "Reservar uma Publicação"
   	WSMETHOD RetTipoPublic				DESCRIPTION "Retona tipo de publicação" // "Retonar tipo de publicação"
	WSMETHOD RetCamposPesq     			DESCRIPTION "Retona os campos de pesquisa" // "Retona os campos de pesquisa"
	WSMETHOD aSyntheticSearch      		DESCRIPTION "Pesquisa Sintética de Livros, Periódicos e Teses / Dissertações / Monografias"  // "Pesquisa Sintética de Livros, Periódicos e Teses / Dissertações / Monografias"
	WSMETHOD SearchNew		      		DESCRIPTION "Utiliza novo formato da pesquisa?"
ENDWSSERVICE

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Metodo	 ³BooksSyntheticSearch³Autor³ Cesar Valadao ³ Data ³18/02/2004³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Pesquisa Sintetica de Livros                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
///CRIAR NOVO METODO SyntheticSearch
WSMETHOD SyntheticSearchBooks WSRECEIVE UserCode,Title,OriginalTitle,SubTitle,Author,PublishingHouse,PublishYear,ISBN,SubjectID,ExactSearch,TopSearch WSSEND aPublications WSSERVICE SIGAGAC
Local aRet, nTamRet, i, nTamRetAut, j

// Realiza a autenticacao no Portal
//If PrtChkUser(::UserCode, "SIGAGAC")
//	Return(.F.)
//EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Retorno da GACSintJM3        ³
//³ 1 - Status                   ³
//³ 2 - Param 1 do SetSoapFault  ³
//³ 3 - Param 2 do SetSoapFault  ³
//³ 4 - Array com as Publicacoes ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aRet := GACSintJM3(::Title, ::OriginalTitle, ::SubTitle, ::Author, ::PublishingHouse, If(::PublishYear==0,"",AllTrim(Str(::PublishYear))), ::ISBN, ::SubjectID, ::ExactSearch, ::TopSearch)
If aRet[1] == 0
	nTamRet := Len(aRet[4])
	::aPublications := Array(nTamRet)
	For i := 1 To nTamRet
		::aPublications[i]                 := WSClassNew("WSPublications")
		::aPublications[i]:Title           := AllTrim(aRet[4][i][1])
		nTamRetAut := Len(aRet[4][i][2])
		If nTamRetAut > 0
			::aPublications[i]:aAuthors := Array(nTamRetAut)
			For j := 1 To nTamRetAut
				::aPublications[i]:aAuthors[j]		:= WSClassNew("WSDetailsAuthors")
				::aPublications[i]:aAuthors[j]:Name	:= AllTrim(aRet[4][i][2][j][1])
				::aPublications[i]:aAuthors[j]:Type	:= AllTrim(aRet[4][i][2][j][2])
			Next
		EndIf
		::aPublications[i]:PublishingHouse := AllTrim(aRet[4][i][3])
		::aPublications[i]:PublicationID   := AllTrim(aRet[4][i][4])
		::aPublications[i]:Availability    := aRet[4][i][5]
	Next
Else
	SetSoapFault(aRet[2], aRet[3])
	Return(.F.)
EndIf
Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÂÄÄÄÄÄÄÄÄ¿±±
±±³Metodo	 ³SyntheticSearchPeriodicals³Autor³Cesar Valadao³Data³18/02/04³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÁÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Pesquisa Sintetica de Periodicos                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
WSMETHOD SyntheticSearchPeriodicals WSRECEIVE UserCode,Title,OriginalTitle,SubTitle,PublishingHouse,PublishYear,ISSN,SubjectID,ExactSearch,TopSearch WSSEND aPublications WSSERVICE SIGAGAC
Local aRet, nTamRet, i

// Realiza a autenticacao no Portal
//If PrtChkUser(::UserCode, "SIGAGAC")
//	Return(.F.)
//EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Retorno da GACSintJM3        ³
//³ 1 - Status                   ³
//³ 2 - Param 1 do SetSoapFault  ³
//³ 3 - Param 2 do SetSoapFault  ³
//³ 4 - Array com as Publicacoes ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aRet := GACSintJM4(::Title, ::OriginalTitle, ::SubTitle, ::PublishingHouse, If(::PublishYear==0,"",AllTrim(Str(::PublishYear))), ::ISSN, ::SubjectID, ::ExactSearch, ::TopSearch)
If aRet[1] == 0
	nTamRet := Len(aRet[4])
	::aPublications := Array(nTamRet)
	For i := 1 To nTamRet
		::aPublications[i]                 := WSClassNew("WSPublications")
		::aPublications[i]:Title           := AllTrim(aRet[4][i][1])
		::aPublications[i]:aAuthors        := {}
		::aPublications[i]:PublishingHouse := AllTrim(aRet[4][i][3])
		::aPublications[i]:PublicationID   := AllTrim(aRet[4][i][4])
		::aPublications[i]:Availability    := aRet[4][i][5]
	Next
Else
	SetSoapFault(aRet[2], aRet[3])
	Return(.F.)
EndIf
Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Metodo	 ³SyntheticSearchThesis³Autor³ Cesar Valadao ³ Data³18/02/2004³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Pesquisa Sintetica de Teses / Dissertacoes / Monografias   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
WSMETHOD SyntheticSearchThesis WSRECEIVE UserCode,Title,OriginalTitle,SubTitle,Author,Leader,PublishYear,ExactSearch,TopSearch WSSEND aPublications WSSERVICE SIGAGAC
Local aRet, nTamRet, i, nTamRetAut, j

// Realiza a autenticacao no Portal
//If PrtChkUser(::UserCode, "SIGAGAC")
//	Return(.F.)
//EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Retorno da GACSintJM3        ³
//³ 1 - Status                   ³
//³ 2 - Param 1 do SetSoapFault  ³
//³ 3 - Param 2 do SetSoapFault  ³
//³ 4 - Array com as Publicacoes ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aRet := GACSintJM5(::Title, ::OriginalTitle, ::SubTitle, ::Author, ::Leader, If(::PublishYear==0,"",AllTrim(Str(::PublishYear))), ::ExactSearch, ::TopSearch)
If aRet[1] == 0
	nTamRet := Len(aRet[4])
	::aPublications := Array(nTamRet)
	For i := 1 To nTamRet
		::aPublications[i]                 := WSClassNew("WSPublications")
		::aPublications[i]:Title           := AllTrim(aRet[4][i][1])
		nTamRetAut := Len(aRet[4][i][2])
		If nTamRetAut > 0
			::aPublications[i]:aAuthors := Array(nTamRetAut)
			For j := 1 To nTamRetAut
				::aPublications[i]:aAuthors[j]		:= WSClassNew("WSDetailsAuthors")
				::aPublications[i]:aAuthors[j]:Name	:= AllTrim(aRet[4][i][2][j][1])
				::aPublications[i]:aAuthors[j]:Type	:= AllTrim(aRet[4][i][2][j][2])
			Next
		EndIf
		::aPublications[i]:PublishingHouse := AllTrim(aRet[4][i][3])
		::aPublications[i]:PublicationID   := AllTrim(aRet[4][i][4])
		::aPublications[i]:Availability    := aRet[4][i][5]
	Next
Else
	SetSoapFault(aRet[2], aRet[3])
	Return(.F.)
EndIf
Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Metodo	 ³AnalyticSearchBooks³Autor³ Cesar Valadao  ³ Data ³18/02/2004³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Pesquisa Analitica de Livros                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
WSMETHOD AnalyticSearchBooks WSRECEIVE UserCode,PublicationID,CopyID WSSEND aDetailsBooks WSSERVICE SIGAGAC
Local aRet, nTamRet, i

// Realiza a autenticacao no Portal
//If PrtChkUser(::UserCode, "SIGAGAC")
//	Return(.F.)
//EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Retorno do GACAnalJM3        ³
//³ 1 - Status                   ³
//³ 2 - Param 1 do SetSoapFault  ³
//³ 3 - Param 2 do SetSoapFault  ³
//³ 4 - Array com as Publicacoes ³
//³ 5 - Array com os Exemplares  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aRet := GACAnalJM3(::PublicationID, ::CopyID)

If aRet[1] == 0
	::aDetailsBooks:Group			:= AllTrim(aRet[4][ 1])
	::aDetailsBooks:Area			:= AllTrim(aRet[4][ 2])
	::aDetailsBooks:Title			:= AllTrim(aRet[4][ 3])
	::aDetailsBooks:OriginalTitle	:= AllTrim(aRet[4][ 4])
	::aDetailsBooks:SubTitle		:= AllTrim(aRet[4][ 5])
	::aDetailsBooks:Colection		:= AllTrim(aRet[4][ 6])
	::aDetailsBooks:Subject			:= AllTrim(aRet[4][ 7])
	::aDetailsBooks:PublishYear		:= Val(aRet[4][ 8])
	::aDetailsBooks:PublishPlace	:= AllTrim(aRet[4][ 9])
	::aDetailsBooks:State			:= AllTrim(aRet[4][10])
	::aDetailsBooks:Country			:= AllTrim(aRet[4][11])
	::aDetailsBooks:Idiom			:= AllTrim(aRet[4][12])
	::aDetailsBooks:EMail			:= AllTrim(aRet[4][13])
	::aDetailsBooks:Site			:= AllTrim(aRet[4][14])
	::aDetailsBooks:Synthesis		:= AllTrim(aRet[4][15])
	::aDetailsBooks:HavePhoto		:= aRet[4][16]
	::aDetailsBooks:Remark			:= AllTrim(aRet[4][17])
	::aDetailsBooks:Summary			:= AllTrim(aRet[4][18])
	::aDetailsBooks:ISBN			:= AllTrim(aRet[4][19])
	nTamRet := Len(aRet[4][20])
	If nTamRet > 0
		::aDetailsBooks:aAuthors := Array(nTamRet)
		For i := 1 To nTamRet
			::aDetailsBooks:aAuthors[i]			:= WSClassNew("WSDetailsAuthors")
			::aDetailsBooks:aAuthors[i]:Name	:= AllTrim(aRet[4][20][i][1])
			::aDetailsBooks:aAuthors[i]:Type	:= AllTrim(aRet[4][20][i][2])
		Next
	EndIf
	::aDetailsBooks:PublishingHouse	:= AllTrim(aRet[4][21])
	::aDetailsBooks:InstructionLevel:= AllTrim(aRet[4][22])
	::aDetailsBooks:Illustrated		:= aRet[4][23]
	::aDetailsBooks:Pages			:= aRet[4][24]
	nTamRet := Len(aRet[5])
	If nTamRet > 0
		::aDetailsBooks:aCopies := Array(nTamRet)
		For i := 1 To nTamRet
			::aDetailsBooks:aCopies[i]				:= WSClassNew("WSDetailsCopy")
			::aDetailsBooks:aCopies[i]:CopyID		:= aRet[5][i][1]
			::aDetailsBooks:aCopies[i]:NoteID	   	:= aRet[5][i][2]
			::aDetailsBooks:aCopies[i]:Archives	   	:= aRet[5][i][3]
			::aDetailsBooks:aCopies[i]:Volume	   	:= AllTrim(aRet[5][i][4])
			::aDetailsBooks:aCopies[i]:Edition	   	:= AllTrim(aRet[5][i][5])
			::aDetailsBooks:aCopies[i]:Available  	:= aRet[5][i][6]
		Next
	EndIf
Else
	SetSoapFault(aRet[2], aRet[3])
	Return(.F.)
EndIf
Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÂÄÄÄÄÄÄÄÄÄ¿±±
±±³Metodo	 ³AnalyticSearchPeriodicals³Autor³Cesar Valadao³Data³18/02/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÁÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Pesquisa Analitica de Periodicos                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
WSMETHOD AnalyticSearchPeriodicals WSRECEIVE UserCode,PublicationID,CopyID WSSEND aDetailsPeriodicals WSSERVICE SIGAGAC
Local aRet, nTamRet, i

// Realiza a autenticacao no Portal
//If PrtChkUser(::UserCode, "SIGAGAC")
//	Return(.F.)
//EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Retorno do GACAnalJM4        ³
//³ 1 - Status                   ³
//³ 2 - Param 1 do SetSoapFault  ³
//³ 3 - Param 2 do SetSoapFault  ³
//³ 4 - Array com as Publicacoes ³
//³ 5 - Array com os Exemplares  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aRet := GACAnalJM4(::PublicationID, ::CopyID)

If aRet[1] == 0
	::aDetailsPeriodicals:Group				:= AllTrim(aRet[4][ 1])
	::aDetailsPeriodicals:Area				:= AllTrim(aRet[4][ 2])
	::aDetailsPeriodicals:Title				:= AllTrim(aRet[4][ 3])
	::aDetailsPeriodicals:OriginalTitle		:= AllTrim(aRet[4][ 4])
	::aDetailsPeriodicals:SubTitle			:= AllTrim(aRet[4][ 5])
	::aDetailsPeriodicals:Colection			:= AllTrim(aRet[4][ 6])
	::aDetailsPeriodicals:Subject			:= AllTrim(aRet[4][ 7])
	::aDetailsPeriodicals:PublishYear		:= Val(aRet[4][ 8])
	::aDetailsPeriodicals:PublishPlace		:= AllTrim(aRet[4][ 9])
	::aDetailsPeriodicals:State				:= AllTrim(aRet[4][10])
	::aDetailsPeriodicals:Country			:= AllTrim(aRet[4][11])
	::aDetailsPeriodicals:Idiom				:= AllTrim(aRet[4][12])
	::aDetailsPeriodicals:EMail				:= AllTrim(aRet[4][13])
	::aDetailsPeriodicals:Site				:= AllTrim(aRet[4][14])
	::aDetailsPeriodicals:Synthesis			:= AllTrim(aRet[4][15])
	::aDetailsPeriodicals:HavePhoto			:= aRet[4][16]
	::aDetailsPeriodicals:Remark			:= AllTrim(aRet[4][17])
	::aDetailsPeriodicals:Summary			:= AllTrim(aRet[4][18])
	::aDetailsPeriodicals:ISSN				:= AllTrim(aRet[4][19])
	::aDetailsPeriodicals:Folder			:= AllTrim(aRet[4][20])
	::aDetailsPeriodicals:Number			:= AllTrim(aRet[4][21])
	::aDetailsPeriodicals:PublishingHouse	:= AllTrim(aRet[4][22])
	::aDetailsPeriodicals:Periodicity		:= AllTrim(aRet[4][23])
	::aDetailsPeriodicals:InstructionLevel	:= AllTrim(aRet[4][24])
	nTamRet := Len(aRet[5])
	If nTamRet > 0
		::aDetailsPeriodicals:aCopies := Array(nTamRet)
		For i := 1 To nTamRet
			::aDetailsPeriodicals:aCopies[i]			:= WSClassNew("WSDetailsCopy")
			::aDetailsPeriodicals:aCopies[i]:CopyID		:= aRet[5][i][1]
			::aDetailsPeriodicals:aCopies[i]:NoteID		:= aRet[5][i][2]
			::aDetailsPeriodicals:aCopies[i]:Archives	:= aRet[5][i][3]
			::aDetailsPeriodicals:aCopies[i]:Volume		:= AllTrim(aRet[5][i][4])
			::aDetailsPeriodicals:aCopies[i]:Edition	:= AllTrim(aRet[5][i][5])
			::aDetailsPeriodicals:aCopies[i]:Available	:= aRet[5][i][6]
		Next
	EndIf
Else
	SetSoapFault(aRet[2], aRet[3])
	Return(.F.)
EndIf
Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Metodo	 ³AnalyticSearchThesis³Autor³ Cesar Valadao ³ Data ³18/02/2004³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Pesquisa Analitica de Teses / Dissertacoes / Monografias   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
WSMETHOD AnalyticSearchThesis WSRECEIVE UserCode,PublicationID,CopyID WSSEND aDetailsThesis WSSERVICE SIGAGAC
Local aRet, nTamRet, i

// Realiza a autenticacao no Portal
//If PrtChkUser(::UserCode, "SIGAGAC")
//	Return(.F.)
//EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Retorno do GACAnalJM5        ³
//³ 1 - Status                   ³
//³ 2 - Param 1 do SetSoapFault  ³
//³ 3 - Param 2 do SetSoapFault  ³
//³ 4 - Array com as Publicacoes ³
//³ 5 - Array com os Exemplares  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aRet := GACAnalJM5(::PublicationID, ::CopyID)

If aRet[1] == 0
	::aDetailsThesis:Group				:= AllTrim(aRet[4][ 1])
	::aDetailsThesis:Area				:= AllTrim(aRet[4][ 2])
	::aDetailsThesis:Title				:= AllTrim(aRet[4][ 3])
	::aDetailsThesis:OriginalTitle		:= AllTrim(aRet[4][ 4])
	::aDetailsThesis:SubTitle			:= AllTrim(aRet[4][ 5])
	::aDetailsThesis:Colection			:= AllTrim(aRet[4][ 6])
	::aDetailsThesis:Subject			:= AllTrim(aRet[4][ 7])
	::aDetailsThesis:PublishYear		:= Val(aRet[4][ 8])
	::aDetailsThesis:PublishPlace		:= AllTrim(aRet[4][ 9])
	::aDetailsThesis:State				:= AllTrim(aRet[4][10])
	::aDetailsThesis:Country			:= AllTrim(aRet[4][11])
	::aDetailsThesis:Idiom				:= AllTrim(aRet[4][12])
	::aDetailsThesis:EMail				:= AllTrim(aRet[4][13])
	::aDetailsThesis:Site				:= AllTrim(aRet[4][14])
	::aDetailsThesis:Synthesis			:= AllTrim(aRet[4][15])
	::aDetailsThesis:HavePhoto			:= aRet[4][16]
	::aDetailsThesis:Remark				:= AllTrim(aRet[4][17])
	::aDetailsThesis:Summary			:= AllTrim(aRet[4][18])
	nTamRet := Len(aRet[4][19])
	If nTamRet > 0
		::aDetailsThesis:aAuthors := Array(nTamRet)
		For i := 1 To nTamRet
			::aDetailsThesis:aAuthors[i]		:= WSClassNew("WSDetailsAuthors")
			::aDetailsThesis:aAuthors[i]:Name	:= AllTrim(aRet[4][19][i][1])
			::aDetailsThesis:aAuthors[i]:Type	:= AllTrim(aRet[4][19][i][2])
		Next
	EndIf
	::aDetailsThesis:Leader				:= AllTrim(aRet[4][20])
	::aDetailsThesis:InstructionLevel	:= AllTrim(aRet[4][21])
	::aDetailsThesis:Actualizations		:= AllTrim(aRet[4][22])
	::aDetailsThesis:ActualizationDate	:= aRet[4][23]
	::aDetailsThesis:PatentNumber		:= AllTrim(aRet[4][24])
	::aDetailsThesis:Pages				:= aRet[4][25]
	::aDetailsThesis:PrivilegeDate		:= aRet[4][26]
	::aDetailsThesis:ConcessionDate		:= aRet[4][27]
	nTamRet := Len(aRet[5])
	If nTamRet > 0
		::aDetailsThesis:aCopies := Array(nTamRet)
		For i := 1 To nTamRet
			::aDetailsThesis:aCopies[i]				:= WSClassNew("WSDetailsCopy")
			::aDetailsThesis:aCopies[i]:CopyID		:= aRet[5][i][1]
			::aDetailsThesis:aCopies[i]:NoteID		:= aRet[5][i][2]
			::aDetailsThesis:aCopies[i]:Archives	:= aRet[5][i][3]
			::aDetailsThesis:aCopies[i]:Volume		:= AllTrim(aRet[5][i][4])
			::aDetailsThesis:aCopies[i]:Edition		:= AllTrim(aRet[5][i][5])
			::aDetailsThesis:aCopies[i]:Available	:= aRet[5][i][6]
		Next
	EndIf
Else
	SetSoapFault(aRet[2], aRet[3])
	Return(.F.)
EndIf
Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Metodo	 ³ GetImage           ³Autor³ Cesar Valadao ³ Data ³25/02/2004³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Retorna a imagem de uma Publicacao                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
WSMETHOD GetPhoto WSRECEIVE UserCode,PublicationID WSSEND Photo WSSERVICE SIGAGAC
Local lRetorno := .T.
Local cBmpPict := ""
Local cPathPict:= GetSrvProfString("StartPath","")
Local cBitMap  := ""
Local cLeitura := ""
Local cExtensao:= ".BMP"
Local nHandle  := 0
Local nLidos   := 0

// Realiza a autenticacao no Portal
//If PrtChkUser(::UserCode, "SIGAGAC")
//	Return(.F.)
//EndIf

dbSelectArea("JM0")
dbSetOrder(1)
If dbSeek(xFilial("JM0")+::PublicationID)
	If !Empty(JM0->JM0_BITMAP)
		cBmpPict := Upper(AllTrim(JM0->JM0_BITMAP))
		If RepExtract(cBmpPict, cPathPict+cBmpPict)
			If !File(cPathPict+cBmpPict+cExtensao)
				cExtensao := ".JPG"
			EndIf
			nHandle := FOpen(cPathPict+cBmpPict+cExtensao)
			If nHandle <> 0
				nLidos := 1
				While nLidos > 0
					cLeitura := ""
					nLidos := FRead(nHandle,@cLeitura,4096)
					cBitMap += cLeitura
				End
				::Photo := cBitMap
			Else
				lRetorno := .F.
				SetSoapFault("GETPHOTO", STR0011) //"Erro de leitura no repositorio de imagem"
			EndIf
			FClose(nHandle)
			FErase(cPathPict+cBmpPict+cExtensao)
		Else
			lRetorno := .F.
			SetSoapFault("GETPHOTO", STR0011) //"Erro de leitura no repositorio de imagem"
		EndIf
	Else
		lRetorno := .F.
		SetSoapFault("GETPHOTO", STR0012) // "Esta Publicacao nao possui foto cadastrada"
	EndIf
Else
	lRetorno := .F.
	SetSoapFault("GETPHOTO", STR0013) // "Publicacao nao cadastrada"
EndIf
Return(lRetorno)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Metodo	 ³ GetSubject   ³ Autor ³ Cesar Valadao     ³ Data ³08/03/2004³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Retorna uma lista com os assuntos disponiveis para pesquisa³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
WSMETHOD GetSubject WSRECEIVE UserCode WSSEND aSubjects WSSERVICE SIGAGAC
Local i

// Realiza a autenticacao no Portal
//If PrtChkUser(::UserCode, "SIGAGAC")
//	Return(.F.)
//EndIf

dbSelectArea("JMH")
dbSetOrder(2)
dbSeek(xFilial("JMH"))
::aSubjects := {}
While !EOF()
	AAdd(::aSubjects, WSClassNew("WSSubjects"))
	i := Len(::aSubjects)
	::aSubjects[i]:SubjectID      := JMH->JMH_ASSUNT
	::aSubjects[i]:Subject        := AllTrim(JMH->JMH_DESCRI)
	::aSubjects[i]:Classification := AllTrim(JMH->JMH_CLASS)
	dbSkip()
End
Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Metodo	 ³ Reservation  ³ Autor ³ Cesar Valadao     ³ Data ³18/02/2004³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Reserva de Exemplares                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
WSMETHOD Reservation WSRECEIVE UserCode,PublicationID,CopyID,CustomerID,CustomerUnit,TypePublic WSSEND aOKReserved WSSERVICE SIGAGAC
Local aRet

// Realiza a autenticacao no Portal
//If PrtChkUser(::UserCode, "SIGAGAC")
//	Return(.F.)
//EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Retorno do GACReserva                  ³
//³ 1 - Status                             ³
//³ 2 - Param 1 do SetSoapFault            ³
//³ 3 - Param 2 do SetSoapFault            ³
//³ 4 - Array com a Confirmacao da Reserva ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aRet := GACReserva(::UserCode, ::PublicationID, ::CopyID, ::CustomerID, ::CustomerUnit, ::TypePublic)
//varinfo("aRet",aRet)
If aRet[1] == 0
	::aOKReserved               := WSClassNew("WSOKReserved")
	::aOKReserved:PublicationID := aRet[4][1][1]
	::aOKReserved:CopyID        := aRet[4][1][2]
	::aOKReserved:LimitDate     := aRet[4][1][3]
	::aOKReserved:NamePublic    := aRet[4][1][4]	
Else
	SetSoapFault(aRet[2], aRet[3])
	Return(.F.)
EndIf
Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Metodo	 ³ RetTipoPublic³ Autor ³ Itamar Oliveira   ³ Data ³09/12/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Retorna Tipo de Publicacao                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
WSMETHOD RetTipoPublic  WSRECEIVE UserCode WSSEND aTpPubl WSSERVICE SIGAGAC
Local aRet := {}, nX := 0

aRet := GACTpPubl()
::aTpPubl:={}

For nX := 1 To Len(aRet)
	aadd(::aTpPubl, wsclassnew("WSTpPubl"))
	::aTpPubl[nX]:cTpPubl:= aRet[nX][1]
	::aTpPubl[nX]:cLbPubl:=aRet[nX][2]
Next 
	
Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Metodo	 ³RetCamposPesq ³ Autor ³ Itamar Oliveira   ³ Data ³09/12/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Retorna Campos para a pesquisa                             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
WSMETHOD RetCamposPesq  WSRECEIVE UserCode, cAliasPesq WSSEND aCpPesq WSSERVICE SIGAGAC
Local aRet := {}, nX := 0

aRet := GACCpCampo(::cAliasPesq)
::aCpPesq:={}

For nX := 1 To Len(aRet)
	aadd(::aCpPesq, wsclassnew("WSCpPesq"))
	::aCpPesq[nX]:cCpPesq:= aRet[nX][1]
	::aCpPesq[nX]:cLbPesq:=aRet[nX][2]
Next
	
Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Metodo	 ³SyntheticSearch     ³Autor³Itamar Oliveira³ Data ³15/12/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Pesquisa Sintetica de Livros, Periodicos e Teses           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
// UserCode,aValues,TopSearch
WSMETHOD aSyntheticSearch WSRECEIVE stSearch WSSEND aPublications WSSERVICE SIGAGAC
Local aRet, nTamRet, i, nTamRetAut, j, cDescricao

// Realiza a autenticacao no Portal
/*If PrtChkUser(::UserCode, "SIGAGAC")
	Return(.F.)
EndIf*/

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Retorno da GACSintJM3        ³
//³ 1 - Status                   ³
//³ 2 - Param 1 do SetSoapFault  ³
//³ 3 - Param 2 do SetSoapFault  ³
//³ 4 - Array com as Publicacoes ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

aRet := GACSint(::stSearch)

If aRet[1] == 0
	nTamRet := Len(aRet[4])                          
	::aPublications := Array(nTamRet)
	For i := 1 To nTamRet
		::aPublications[i]                 := WSClassNew("WSPublications")    
		
		::aPublications[i]:TypePublication := aRet[4][i][1]
		::aPublications[i]:PublicationID   := AllTrim(aRet[4][i][2])
		::aPublications[i]:Title           := AllTrim(aRet[4][i][3])
		::aPublications[i]:TypeSearch		:= AllTrim(aRet[4][i][10])
		
		//Autor
		nTamRetAut := Len(aRet[4][i][4])
		If nTamRetAut > 0
			::aPublications[i]:aAuthors := Array(nTamRetAut)
			For j := 1 To nTamRetAut
				::aPublications[i]:aAuthors[j]  		:= WSClassNew("WSDetailsAuthors")
				::aPublications[i]:aAuthors[j]:Name	:= AllTrim(aRet[4][i][4][j][1])
				::aPublications[i]:aAuthors[j]:Type	:= AllTrim(aRet[4][i][4][j][2])
			Next
		EndIf
		//::aPublications[i]:PublishingHouse := "Editora - nao usar"
		::aPublications[i]:YearPublication    := aRet[4][i][5]

		//Localizacao
		nTamRetAut := Len(aRet[4][i][6])
		If nTamRetAut > 0
			::aPublications[i]:aLocalizations := Array(nTamRetAut)
			For j := 1 To nTamRetAut
				::aPublications[i]:aLocalizations[j]  					:= WSClassNew("WSDetailsLocalizations")
				::aPublications[i]:aLocalizations[j]:IDLocalization	:= AllTrim(aRet[4][i][6][j][1])
				cDescricao := AllTrim(aRet[4][i][6][j][2]) + " (" + AllTrim(Str(aRet[4][i][7][j][1])) + "/" + AllTrim(Str(aRet[4][i][8][j][1])) + ")"
				::aPublications[i]:aLocalizations[j]:Localization		:= cDescricao
			Next
		EndIf
//		Total        
		::aPublications[i]:PublishingHouse	:= "Não usado"
		::aPublications[i]:PlacePrefered	:= aRet[4][i][9]
		::aPublications[i]:Availability   	:= 0
	Next
Else
	SetSoapFault(aRet[2], aRet[3])
	Return(.F.)
EndIf

Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Metodo	 ³AnalyticSearch     ³Autor³ Itamar Oliveira³ Data ³28/12/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Pesquisa Analitica no Acervo                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
WSMETHOD AnalyticSearch WSRECEIVE UserCode,PublicationID,PlaceID,TypePublic WSSEND aDetails WSSERVICE SIGAGAC
Local aRet, nTamRet, i, cData

// Realiza a autenticacao no Portal
//If PrtChkUser(::UserCode, "SIGAGAC")
//	Return(.F.)
//EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Retorno do GACAnalJM3        ³
//³ 1 - Status                   ³
//³ 2 - Param 1 do SetSoapFault  ³
//³ 3 - Param 2 do SetSoapFault  ³
//³ 4 - Array com as Publicacoes ³
//³ 5 - Array com os Exemplares  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aRet := GACAnalit(::PublicationID, ::PlaceID, ::TypePublic)
//  VARINFO("aRet", aRet)
If aRet[1] == 0
	::aDetails:Group			:= AllTrim(aRet[4][ 1])
	::aDetails:Area				:= AllTrim(aRet[4][ 2])
	::aDetails:Title			:= AllTrim(aRet[4][ 3])
	::aDetails:OriginalTitle	:= AllTrim(aRet[4][ 4])
	::aDetails:SubTitle			:= AllTrim(aRet[4][ 5])
	::aDetails:Colection		:= AllTrim(aRet[4][ 6])
	::aDetails:Subject			:= AllTrim(aRet[4][ 7])
	::aDetails:PublishYear		:= Val(aRet[4][ 8])
	::aDetails:PublishPlace		:= AllTrim(aRet[4][ 9])
	::aDetails:State			:= AllTrim(aRet[4][10])
	::aDetails:Country			:= AllTrim(aRet[4][11])
	::aDetails:Idiom			:= AllTrim(aRet[4][12])
	::aDetails:EMail			:= AllTrim(aRet[4][13])
	::aDetails:Site				:= AllTrim(aRet[4][14])
	::aDetails:Synthesis		:= AllTrim(aRet[4][15])
	::aDetails:HavePhoto		:= aRet[4][16]
	::aDetails:Remark			:= AllTrim(aRet[4][17])
	::aDetails:Summary			:= AllTrim(aRet[4][18])
	::aDetails:ISBN		   		:= AllTrim(aRet[4][19])
	nTamRet := Len(aRet[4][20])
	If nTamRet > 0
		::aDetails:aAuthors := Array(nTamRet)
		For i := 1 To nTamRet
			::aDetails:aAuthors[i]			:= WSClassNew("WSDetailsAuthors")
			::aDetails:aAuthors[i]:Name	:= AllTrim(aRet[4][20][i][1])
			::aDetails:aAuthors[i]:Type	:= AllTrim(aRet[4][20][i][2])
		Next
	EndIf
	::aDetails:PublishingHouse	:= AllTrim(aRet[4][21])
	::aDetails:InstructionLevel	:= AllTrim(aRet[4][22])
	::aDetails:Illustrated		:= aRet[4][23]
	::aDetails:Pages			:= aRet[4][24]
	::aDetails:PlaceID			:= aRet[4][25]
	nTamRet := Len(aRet[5])
	If nTamRet > 0
		::aDetails:aCopies := Array(nTamRet)
		For i := 1 To nTamRet
			::aDetails:aCopies[i]				:= WSClassNew("WSDetailsCopy")
			::aDetails:aCopies[i]:CopyID		:= aRet[5][i][1]
			::aDetails:aCopies[i]:NoteID	   	:= aRet[5][i][2]
			::aDetails:aCopies[i]:Archives	   	:= aRet[5][i][3]
			::aDetails:aCopies[i]:Volume	   	:= AllTrim(aRet[5][i][4])
			::aDetails:aCopies[i]:Edition	   	:= AllTrim(aRet[5][i][5])
			::aDetails:aCopies[i]:Available  	:= aRet[5][i][6]
			If Len(aRet[5][i][7]) > 0
				cData := Right(aRet[5][i][7], 2) + "/" //Dia
				cData += Substr(aRet[5][i][7], 5, 2) + "/" //Mes
				cData += Left(aRet[5][i][7], 4) //Ano
				::aDetails:aCopies[i]:DataLib := cData
			Else
				::aDetails:aCopies[i]:DataLib := aRet[5][i][7]
			EndIf

		Next
	EndIf
Else
	SetSoapFault(aRet[2], aRet[3])
	Return(.F.)
EndIf
Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Metodo	 ³SearchNew          ³Autor³ Itamar Oliveira³ Data ³29/12/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Retorna se o novo formato de pesquisa serah utilizado		  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
WSMETHOD SearchNew WSRECEIVE UserCode WSSEND blnSearchNew WSSERVICE SIGAGAC
Local lRet

lRet := GACSearchNew()

::blnSearchNew := lRet

Return(.T.)