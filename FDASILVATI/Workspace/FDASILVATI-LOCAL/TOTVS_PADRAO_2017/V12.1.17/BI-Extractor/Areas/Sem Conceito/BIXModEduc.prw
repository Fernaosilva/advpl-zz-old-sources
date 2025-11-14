#INCLUDE "BIXModelagem.ch" 
#INCLUDE "BIXDefs.ch"

Function BIXModEduc()
	Local aDimensao := {}
	Local aFato 	:= {}
	Local aArea 	:= {}
	
	//Fato Inadimplência
	aAdd(aDimensao,{"HH0", "BIXAluno"			, STR0187, Nil, .T.	, "HHE_ALUNO" }) // Aluno
	aAdd(aDimensao,{"HH4", "BIXCampus"			, STR0188, Nil, .T.	, "HHE_CAMPUS"}) // Campus
	aAdd(aDimensao,{"HH5", "BIXCEduc"			, STR0189, Nil, .T.	, "HHE_CURSOE"}) // Curso Educacional
	aAdd(aDimensao,{"HHI", "BIXInstEnsino"		, STR0193, Nil, .T.	, "HHE_INSENS"}) // Instituição de Ensino
	aAdd(aDimensao,{"HH6", "BIXPerLetivo"		, STR0195, Nil, .T.	, "HHE_PERLET"}) // Período Letivo
	aAdd(aDimensao,{"HHD", "BIXServico"			, STR0198, Nil, .T.	, "HHE_SERVIC"}) // Serviço
	aAdd(aDimensao,{"HHH", "BIXSitMatricula"	, STR0199, Nil, .T.	, "HHE_SITMAT"}) // Situação de Matrícula
	aAdd(aDimensao,{"HHV", "BIXHabilitacao"		, STR0206, Nil, .T.	, "HHE_HABILI"}) // Habilitação
	aAdd(aDimensao,{"HJ5", "BIXCentroCusto"		, STR0067, "CTT",	, "HHE_CCUSTO"}) //Dimensão Centro Custo
	aAdd(aDimensao,{"HJ4", "BIXEmpresa"			, STR0076, Nil,		, "HHE_EMPRES"}) //Dimensão Empresa
	aAdd(aDimensao,{"HKK", "BIXEstabelecimento"	, STR0078, Nil,		, "HHE_ESTABL"}) //Dimensão Estabelecimento
	aAdd(aDimensao,{"HJ6", "BIXMoeda"			, STR0095, "BIX",	, "HHE_MOEDA"})	 //Dimensão Moeda
	aAdd(aDimensao,{"HH2", "BIXNvlEnsino"		, STR0194, Nil, .T.	, "HHE_NIVENS"}) // Nível de Ensino
	aAdd(aDimensao,{"HK2", "BIXPeriodo"			, STR0101, "BIX",	, ""})			 //Dimensão Período
	aAdd(aFato,{"HHE", "BIXInadimplencia"     , STR0060, Nil, .T., aDimensao}) // "Inadimplencia"
	
	aDimensao := {}

	//Fato Matrículas
	aAdd(aDimensao,{"HH0", "BIXAluno"        	, STR0187, Nil, .T.	, "HHF_ALUNO"})  // Aluno
	aAdd(aDimensao,{"HH4", "BIXCampus"			, STR0188, Nil, .T.	, "HHF_CAMPUS"}) // Campus
	aAdd(aDimensao,{"HH5", "BIXCEduc"			, STR0189, Nil, .T.	, "HHF_CURSOE"}) // Curso Educacional
	aAdd(aDimensao,{"HHI", "BIXInstEnsino"		, STR0193, Nil, .T.	, "HHF_INSENS"}) // Instituição de Ensino
	aAdd(aDimensao,{"HH2", "BIXNvlEnsino"		, STR0194, Nil, .T.	, "HHF_NIVENS"}) // Nível de Ensino
	aAdd(aDimensao,{"HH6", "BIXPerLetivo"		, STR0195, Nil, .T.	, "HHF_PERLET"}) // Período Letivo
	aAdd(aDimensao,{"HHH", "BIXSitMatricula"	, STR0199, Nil, .T.	, "HHF_SITMAT"}) // Situação de Matrícula
	aAdd(aDimensao,{"HHC", "BIXTAula"			, STR0202, Nil, .T.	, "HHF_TURNOA"}) // Turno de Aula  
	aAdd(aDimensao,{"HHV", "BIXHabilitacao"		, STR0206, Nil, .T.	, "HHF_HABILI"}) // Habilitação
	aAdd(aDimensao,{"HJ5", "BIXCentroCusto"		, STR0067, "CTT",	, "HHF_CCHABI"}) //Dimensão Centro Custo
	aAdd(aDimensao,{"HJ4", "BIXEmpresa"			, STR0076, Nil,		, "HHF_EMPRES"}) //Dimensão Empresa
	aAdd(aDimensao,{"HKK", "BIXEstabelecimento"	, STR0078, Nil,		, "HHF_ESTABL"}) //Dimensão Estabelecimento
	aAdd(aDimensao,{"HH8", "BIXGrdCurricular"   , STR0192, Nil, .T.	, "HHF_GRACUR"}) // Grade Curricular
	aAdd(aDimensao,{"HK2", "BIXPeriodo"			, STR0101, "BIX",	, ""})			 //Dimensão Período
	aAdd(aFato,{"HHF", "BIXMatricula"          , STR0061, Nil,.T., aDimensao}) // "Matriculas"
	
	aDimensao := {}
	
	//Fato Turmas e Professores
	aAdd(aDimensao,{"HH4", "BIXCampus"			, STR0188, Nil, .T.	, "HHG_CAMPUS"}) // Campus
	aAdd(aDimensao,{"HH5", "BIXCEduc"			, STR0189, Nil, .T.	, "HHG_CURSOE"}) // Curso Educacional
	aAdd(aDimensao,{"HH7", "BIXDisciplina"		, STR0191, Nil, .T.	, "HHG_DISCIP"}) // Disciplina
	aAdd(aDimensao,{"HH8", "BIXGrdCurricular"	, STR0192, Nil, .T.	, "HHG_GRACUR"}) // Grade Curricular
	aAdd(aDimensao,{"HHI", "BIXInstEnsino"		, STR0193, Nil, .T.	, "HHG_INSENS"}) // Instituição de Ensino
	aAdd(aDimensao,{"HH2", "BIXNvlEnsino"		, STR0194, Nil, .T.	, "HHG_NIVENS"}) // Nível de Ensino
	aAdd(aDimensao,{"HH6", "BIXPerLetivo"		, STR0195, Nil, .T.	, "HHG_PERLET"}) // Período Letivo
	aAdd(aDimensao,{"HH3", "BIXProfessor"		, STR0197, Nil, .T.	, "HHG_PROFES"}) // Professor
	aAdd(aDimensao,{"HH9", "BIXTitulacao"		, STR0201, Nil, .T.	, "HHG_TITULA"}) // Titulação
	aAdd(aDimensao,{"HHV", "BIXHabilitacao"		, STR0206, Nil, .T.	, "HHG_HABILI"}) // Habilitação
	aAdd(aDimensao,{"HJ5", "BIXCentroCusto"		, STR0067, "CTT",	, "HHG_CCHABI"}) //Dimensão Centro Custo
	aAdd(aDimensao,{"HJ4", "BIXEmpresa"			, STR0076, Nil,		, "HHG_EMPRES"}) //Dimensão Empresa
	aAdd(aDimensao,{"HKK", "BIXEstabelecimento"	, STR0078, Nil,		, "HHG_ESTABL"}) //Dimensão Estabelecimento
	aAdd(aDimensao,{"HJ6", "BIXMoeda"			, STR0095, "BIX",	, "HHG_MOEDA"})	 //Dimensão Moeda
	aAdd(aDimensao,{"HK2", "BIXPeriodo"			, STR0101, "BIX",	, ""})			 //Dimensão Período
	aAdd(aFato,{"HHG", "BIXTurmaProf"          , STR0062, Nil,.T., aDimensao}) // "Turmas e Professores"	
	
	aArea := {BIXRetCodArea("EDUC"), aFato, "Educacional" }  

Return aArea    