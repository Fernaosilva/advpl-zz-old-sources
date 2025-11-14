#INCLUDE "RWMAKE.CH"
#INCLUDE "PROTHEUS.CH"

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³U_ACEXP008ºAutor  ³Cesar A. Bianchi    º Data ³  12/11/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Rotina de importacao das tabelas entre Protheus x ClassisNetº±±
±±º          ³Elabora o arquivo txt da tabelas SPESSOA                    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso		 ³ Migracao de Dados - GE (Gestao Educacional) p/ Classis Net º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
User Function ACEXP008(cEmp,cFil,cTipCur,cArq,cLog)
Private lError := .T.        //Variavel de retorno para controle de erros durante a migracao de dados.
    
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Controle de execucao para tabelas "compartilhadas"³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if empty(xFilial("JA2")) //Verifica se a tabela estah em modo compartilhado
	//Verifica se o arquivo TXT ou arquivo de LOG ja existe
	if File(cArq) .or. File(cLog)
    	Return "1" //Abandona a execucao
    endif
endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Grava o Arquivo SPESSOA ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AEXP_01(cEmp,cFil,cTipCur,cArq,cLog)

Return lError

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AEXP_01   ºAutor  ³Cesar A. Bianchi    º Data ³  12/11/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Gera a o arquivo SPESSOA                                    º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso		 ³ Migracao de Dados - GE (Gestao Educacional) p/ Classis Net º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function AEXP_01(cEmp,cFil,cTipCur,cArq,cLog)
Local nTamRegua := 0
Local nI		:= 0
Local cQuery  	:= ""                                                                                         
Local cAux    	:= ""
Private lGrava  := .T.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta a regua de processamento³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cQuery := " SELECT COUNT(*) TAMREGUA FROM " + retsqlname('JA2') + " JA2 "
cQuery += " WHERE JA2.JA2_FILIAL = '" + xFilial('JA2') + "'"
cQuery += " AND JA2.D_E_L_E_T_ = ' ' " 
cQuery := ChangeQuery(cQuery)
iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)
dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"TCQ", .F., .F.)
nTamRegua := TCQ->TAMREGUA
oReguaProc:NTOTAL := nTamRegua //::Seta Tamanho
oReguaProc:Set(0) //::Inicia a regua em zero

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Seleciona os funcionarios nao-professores³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cQuery := "SELECT JA2.JA2_NOME, JA2.JA2_NUMRA, JA2.JA2_DTNASC, JA2.JA2_CPF, JA2.JA2_RG, JA2.JA2_ESTRG, 
cQuery += " JA2.JA2_PAI, JA2.JA2_MAE, JA2.JA2_CLIENT, JA2.R_E_C_N_O_ REC FROM " + retsqlname('JA2') + " JA2 "
cQuery += " WHERE JA2.JA2_FILIAL = '" + xFilial('JA2') + "'"
cQuery += " AND JA2.D_E_L_E_T_ = ' ' " 
cQuery := ChangeQuery(cQuery)
iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)
dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"TCQ", .F., .F.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Grava os registros encontrados da SRA no arquivo SPESSOA³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
While TCQ->(!Eof())

	cAux := U_AExpLen(TCQ->JA2_NOME,120,"JA2_NOME",.T.,cLog,TCQ->REC) + ";"     //NOME
	cAux += ';'                                                             	//SOBRENOME
	cAux += U_AExpData(TCQ->JA2_DTNASC,"JA2_DTNASC",.T.,cLog,TCQ->REC) + ";"    //DTNASCIMENTO
	cAux += U_AExpLen(TCQ->JA2_CPF,11,"JA2_CPF",.F.,cLog,TCQ->REC) + ";"        //CPF
	cAux += U_AExpLen(TCQ->JA2_RG,15,"JA2_RG",.F.,cLog,TCQ->REC) + ";"          //CARTIDENTIDADE
	cAux += U_AExpLen(TCQ->JA2_ESTRG,2,"JA2_ESTRG",.F.,cLog,TCQ->REC) + ";"     //UFCARTIDENTIDADE
	cAux += ';'                                                             	//CARTEIRATRB
	cAux += ';'                                                             	//SERIECARTTRAB
	cAux += ';'                                                             	//UFCARTTRAB
	cAux += ';'                                                             	//EMPRESANOME
	cAux += ';'                                                             	//EMPRESARUA
	cAux += ';'                                                             	//EMPRESANUMERO
	cAux += ';'                                                             	//EMPRESACOMPLEMENT
	cAux += ';'                                                             	//EMPRESABAIRR
	cAux += ';'                                                             	//EMPRESACEP
	cAux += ';'                                                             	//EMPRESACIDADE
	cAux += ';'                                                             	//EMPRESAUF
	cAux += ';'                                                             	//EMPRESATELEFONE
	cAux += ';'                                                             	//EMPRESAHORARIO
	cAux += ';'                                                             	//TIPOCERTIDAO
	cAux += ';'                                                             	//CERTNUMERO
	cAux += ';'                                                             	//CERTCARTORIO
	cAux += ';'                                                             	//CERTCOMARCA
	cAux += ';'                                                             	//CERTDATA
	cAux += ';'                                                             	//CERTFOLHA
	cAux += ';'                                                             	//CERTLIVRO
	cAux += ';'                                                             	//CERTDISTRITO
	cAux += ';'                                                             	//CERTUF
	cAux += U_AExpLen(TCQ->JA2_PAI,120,'JA2_PAI',.F.,clog,TCQ->REC) + ";"       //NOMEPAI
	cAux += ';'                                                             	//DTNASCIMENTPAI
	cAux += ';'                                                             	//CPFPAI
	cAux += ';'                                                             	//RGPAI
	cAux += ';'                                                             	//PAIVIVO
	cAux += U_AExpLen(TCQ->JA2_MAE,120,'JA2_MAE',.F.,cLog,TCQ->REC) + ";"       //NOMEMAE
	cAux += ';'                                                             	//DTNASCIMENTOMAE
	cAux += ';'                                                             	//CPFMAE
	cAux += ';'                                                             	//RGMAE
	cAux += ';'                                                             	//MAEVIVA
	cAux += alltrim(str(val(cEmp))) + ';'                                   	//CODCOLIGADA
	cAux += U_AExpLen(TCQ->JA2_NUMRA,20,'JA2_NUMRA',.T.,cLog,TCQ->REC) + ";"    //RA
	cAux += ';'                                                             	//TIPOALUNO
	cAux += ';'                                                            	 	//INSTDESTINO
	cAux += ';'                                                             	//INSTORIGEM
	cAux += ';'                                                             	//CODCURHIST
	cAux += ';'	                                                            	//CODSERIEHIST
	cAux += alltrim(str(val(cEmp))) + ';'                                   	//CODCOLCFO
	cAux += U_AExpLen(TCQ->JA2_CLIENT,25,'JA2_CLIENT',.F.,cLog,TCQ->REC) + ";"  //CODCFO
	cAux += ';'                                                             	//CODPARENTCFO
	cAux += ';'                                                             	//NOMERESPACAD
	cAux += ';'                                                             	//DTNASCIMENRORESPACAD
	cAux += ';'                                                             	//CPFRESPACAD
	cAux += ';'	                                                            	//RGRESPACAD
	cAux += ';'                                                             	//CODPARETRESPACAD
	cAux += ';'                                                             	//OBSHIST
	cAux += ';'                                                             	//IDENTIFICADOR2
	cAux += ';'                                                             	//IDENTIFICADOR3
	cAux += ';'                                                             	//ANOINGRESSO
	cAux += ';'	                                                            	//ANOTACOES
	cAux += cTipCur 		                                                	//CODTIPOCURSO
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Grava o registro no arquivo SPESSOA³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	if lGrava
		U_AExpGrArq(cArq,cAux)
	endif
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Reinicia o controle de gravacao³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	lGrava := .T.
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Incrementa a regua de processamento³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oReguaProc:Set(nI++) 
	cMMProcess := "SPESSOA - Exportando registro "+alltrim(str(nI))+" de "+alltrim(str(nTamRegua))
	oMMProcess:Refresh()
		                
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Pula para proximo registro³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	TCQ->(dbSkip())
EndDo
iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)

Return