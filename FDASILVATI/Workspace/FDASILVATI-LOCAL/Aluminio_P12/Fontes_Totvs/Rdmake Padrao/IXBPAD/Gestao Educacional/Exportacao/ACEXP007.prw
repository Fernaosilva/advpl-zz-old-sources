#INCLUDE "RWMAKE.CH"
#INCLUDE "PROTHEUS.CH"

/*эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠иммммммммммяммммммммммкмммммммяммммммммммммммммммммкммммммяммммммммммммм╩╠╠
╠╠╨Programa  ЁU_ACEXP007╨Autor  ЁCesar A. Bianchi    ╨ Data Ё  12/11/08   ╨╠╠
╠╠лммммммммммьммммммммммймммммммоммммммммммммммммммммйммммммоммммммммммммм╧╠╠
╠╠╨Desc.     ЁRotina de importacao das tabelas entre Protheus x ClassisNet╨╠╠
╠╠╨          ЁElabora o arquivo txt da tabelas PPESSOA a partir da SRA/JA2╨╠╠
╠╠лммммммммммьмммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╧╠╠
╠╠Ё Uso		 Ё Migracao de Dados - GE (Gestao Educacional) p/ Classis Net ╨╠╠
╠╠хммммммммммомммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╪╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ*/
User Function ACEXP007(cEmp,cFil,cTipCur,cArq,cLog)
Private lError := .T.        //Variavel de retorno para controle de erros durante a migracao de dados.
Private lSRAOK := .T.
Private lJA2OK := .T.       
Private lJC1OK := .T.
Private lJHPOK := .T.

//здддддддддддддддддддддддддддддддддддддддддддддддддд©
//ЁControle de execucao para tabelas "compartilhadas"Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддды
if empty(xFilial("SRA")) //Verifica se a tabela estah em modo compartilhado
	//Verifica se o arquivo TXT ou arquivo de LOG ja existe
	if File(cArq) .or. File(cLog)
    	lSRAOK := .F.
    endif
endif

//здддддддддддддддддддддддддддддддддддддддддддддддддд©
//ЁControle de execucao para tabelas "compartilhadas"Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддды
if empty(xFilial("JA2")) //Verifica se a tabela estah em modo compartilhado
	//Verifica se o arquivo TXT ou arquivo de LOG ja existe
	if File(cArq) .or. File(cLog)
		lJA2OK := .F.
    endif
endif         

//здддддддддддддддддддддддддддддддддддддддддддддддддд©
//ЁControle de execucao para tabelas "compartilhadas"Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддды
if empty(xFilial("JC1")) //Verifica se a tabela estah em modo compartilhado
	//Verifica se o arquivo TXT ou arquivo de LOG ja existe
	if File(cArq) .or. File(cLog)
		lJC1OK := .F.
    endif
endif
        
//здддддддддддддддддддддддддддддддддддддддддддддддддд©
//ЁControle de execucao para tabelas "compartilhadas"Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддды
if empty(xFilial("JHP")) //Verifica se a tabela estah em modo compartilhado
	//Verifica se o arquivo TXT ou arquivo de LOG ja existe
	if File(cArq) .or. File(cLog)
		lJHPOK := .F.
    endif
endif
                        
//здддддддддддддддддддддддддддддддддддддддддддддддддд©
//ЁControle de execucao para tabelas "compartilhadas"Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддды
if !lJA2OK .and. !lSRAOK  .and. !JC1OK .and. !JHPOK
	Return "1" 
endif                                    

//здддддддддддддддддддддддд©
//ЁGrava o Arquivo PPESSOA Ё
//юдддддддддддддддддддддддды
AEXP_01(cEmp,cFil,cTipCur,cArq,cLog)

Return lError

/*эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠иммммммммммяммммммммммкмммммммяммммммммммммммммммммкммммммяммммммммммммм╩╠╠
╠╠╨Programa  ЁAEXP_01   ╨Autor  ЁCesar A. Bianchi    ╨ Data Ё  12/11/08   ╨╠╠
╠╠лммммммммммьммммммммммймммммммоммммммммммммммммммммйммммммоммммммммммммм╧╠╠
╠╠╨Desc.     ЁGera a o arquivo PPESSOA                                    ╨╠╠
╠╠╨          Ё                                                            ╨╠╠
╠╠лммммммммммьмммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╧╠╠
╠╠Ё Uso		 Ё Migracao de Dados - GE (Gestao Educacional) p/ Classis Net ╨╠╠
╠╠хммммммммммомммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╪╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ*/
Static Function AEXP_01(cEmp,cFil,cTipCur,cArq,cLog)
Local nTamRegua := 0
Local nReguaSRA := 0      
Local nReguaJC1 := 0
Local nReguaJHP := 0
Local cQuery  	:= ""                                                                                         
Local cAux    	:= "" 
Local nI		:= 0 
Local aNomes	:= {}
Private lGrava  := .T.


if lSRAOK
	//здддддддддддддддддддддддддд©
	//ЁConta os registros da SRA Ё
	//юдддддддддддддддддддддддддды
	cQuery := "SELECT COUNT(*) TAMREGUA FROM " + retsqlname('SRA') + " SRA "
	cQuery += " WHERE SRA.RA_FILIAL = '" + xFilial('SRA') + "'"
	cQuery += " AND SRA.D_E_L_E_T_ = ' ' " 
	cQuery := ChangeQuery(cQuery)
	iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"TCQ", .F., .F.)
	nReguaSRA := TCQ->TAMREGUA
endif                           

if lJA2OK	
	//здддддддддддддддддддддддддд©
	//ЁConta os registros da JA2 Ё
	//юдддддддддддддддддддддддддды
	cQuery := "SELECT COUNT(*) TAMREGUA FROM " + retsqlname('JA2') + " JA2 "
	cQuery += " WHERE JA2.JA2_FILIAL = '" + xFilial('JA2') + "'"
	cQuery += " AND JA2.D_E_L_E_T_ = ' ' "
	cQuery := ChangeQuery(cQuery)
	iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"TCQ", .F., .F.)
endif      

if lJC1OK	
	//здддддддддддддддддддддддддд©
	//ЁConta os registros da JC1 Ё
	//юдддддддддддддддддддддддддды
	cQuery := " SELECT COUNT(*) TAMREGUA FROM " 
	cQuery += retsqlname('JC1') + " JC1, " + retsqlname('JA2') + " JA2, " + retsqlname('JHP') +  " JHP "
	cQuery += " WHERE JC1.JC1_FILIAL = '" + xFilial('JC1') + "'"
	cQuery += " 	AND JA2.JA2_FILIAL = '" + xFilial('JA2') + "'"
	cQuery += " 	AND JHP.JHP_FILIAL = '" + xFilial('JHP') + "'"
	cQuery += " 	AND JC1.JC1_NUMRA = JA2.JA2_NUMRA "
	cQuery += " 	AND JC1.JC1_CODMEM <> JHP.JHP_ITEM " 	
	cQuery += " 	AND JA2.JA2_CODMEM <> JHP.JHP_ITEM "
	cQuery += " 	AND JHP.JHP_CODFAM = JA2.JA2_CODFAM "	
	cQuery += " 	AND JC1.D_E_L_E_T_ = ' ' " 
	cQuery += " 	AND JA2.D_E_L_E_T_ = ' ' " 
	cQuery += " 	AND JHP.D_E_L_E_T_ = ' ' " 
	cQuery := ChangeQuery(cQuery)
	iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"TCQ", .F., .F.)  
	nReguaJC1 := TCQ->TAMREGUA
endif 
                                
if lJHPOK	
	//здддддддддддддддддддддддддд©
	//ЁConta os registros da JHP Ё
	//юдддддддддддддддддддддддддды
	cQuery := "SELECT COUNT(*) TAMREGUA FROM "
	cQuery += retsqlname('JHP') + " JHP, " + retsqlname('JA2') + " JA2 " 
	cQuery += " WHERE JHP.JHP_FILIAL = '" + xFilial('JHP') + "'"
	cQuery += " 	AND JA2.JA2_FILIAL = '" + xFilial('JA2') + "'"
	cQuery += " 	AND JHP.JHP_CODFAM = JA2.JA2_CODFAM "	
	cQuery += " 	AND JA2.JA2_CODMEM <> JHP.JHP_ITEM " 
	cQuery += " 	AND JHP.D_E_L_E_T_ = ' ' " 
	cQuery += " 	AND JA2.D_E_L_E_T_ = ' ' " 
	cQuery := ChangeQuery(cQuery)
	iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"TCQ", .F., .F.)  
	nReguaJHP := TCQ->TAMREGUA
endif 


//здддддддддддддддддддддддддддддд©
//ЁMonta a regua de processamentoЁ
//юдддддддддддддддддддддддддддддды
nTamRegua := TCQ->TAMREGUA + nReguaSRA + nReguaJC1 + nReguaJHP
oReguaProc:NTOTAL := nTamRegua //::Seta Tamanho
oReguaProc:Set(0) //::Inicia a regua em zero
     
if lSRAOK
	//зддддддддддддддддддддддддддддддддддддддддд©
	//ЁSeleciona os funcionarios nao-professoresЁ
	//юддддддддддддддддддддддддддддддддддддддддды
	cQuery := "SELECT SRA.RA_NOME, SRA.RA_APELIDO, SRA.RA_NASC, SRA.RA_ESTCIVI, SRA.RA_SEXO, SRA.RA_NATURAL, SRA.RA_ESTADO, SRA.RA_NACIONA, SRA.RA_ENDEREC, "
	cQuery += " SRA.RA_COMPLEM, SRA.RA_BAIRRO, SRA.RA_ESTADO, SRA.RA_MUNICIP, SRA.RA_CEP, SRA.RA_CIC, SRA.RA_TELEFON, SRA.RA_EMAIL, SRA.RA_RG, SRA.RA_TITULOE, "
	cQuery += " SRA.RA_ZONASEC, SRA.RA_NUMCP, SRA.RA_SERCP, SRA.RA_UFCP, SRA.RA_HABILIT, SRA.RA_RESERVI, SRA.RA_RACACOR, SRA.RA_DEFIFIS, SRA.R_E_C_N_O_ REC "
	cQuery += " FROM " + retsqlname('SRA') + " SRA "
	cQuery += " WHERE SRA.RA_FILIAL = '" + xFilial('SRA') + "'"
	cQuery += " AND SRA.D_E_L_E_T_ = ' ' " 
	cQuery := ChangeQuery(cQuery)
	iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"TCQ", .F., .F.)
	
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//ЁGrava os registros encontrados da SRA no arquivo PPESSOAЁ
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	While TCQ->(!Eof())
		cAux := U_AExpLen(TCQ->RA_NOME,120,'RA_NOME',.T.,cLog,TCQ->REC) + ";"      	 	//NOME
		cAux += U_AExpLen(TCQ->RA_APELIDO,40,'RA_APELIDO',.F.,cLog,TCQ->REC) + ";"    	//APELIDO
		cAux += U_AExpData(TCQ->RA_NASC,'RA_NASC',.T.,cLog,TCQ->REC) + ";"			    //DTNASCIMENTO
		cAux += U_ACExpEc(TCQ->RA_ESTCIVI) + ";"				    					//ESTADOCIVIL
		cAux += U_AExpLen(TCQ->RA_SEXO,1,'RA_SEXO',.T.,cLog,TCQ->REC) + ";" 			//SEXO
		cAux += U_AExpLen(TCQ->RA_NATURAL,32,'RA_NATURAL',.F.,cLog,TCQ->REC) + ";"    	//NATURALIDADE
		cAux += U_AExpLen(TCQ->RA_ESTADO,2,'RA_ESTADO',.F.,cLog,TCQ->REC) + ";"       	//ESTADONATAL
		cAux += U_AExpLen(TCQ->RA_NACIONA,3,'RA_NACIONA',.F.,cLog,TCQ->REC) + ";"     	//NACIONALIDADE
		cAux += ";"                               										//GRAUINSTRUCAO
		cAux += U_AExpLen(TCQ->RA_ENDEREC,100,'RA_ENDEREC',.F.,cLog,TCQ->REC) + ";"   	//RUA
		cAux += ";"                               								 		//NUMERO
		cAux += U_AExpLen(TCQ->RA_COMPLEM,30,'RA_COMPLEME',.F.,cLog,TCQ->REC) + ";"   	//COMPLEMENTO
		cAux += U_AExpLen(TCQ->RA_BAIRRO,30,'RA_BAIRRO',.F.,cLog,TCQ->REC) + ";"      	//BAIRRO
		cAux += U_AExpLen(TCQ->RA_ESTADO,2,'RA_ESTADO',.F.,cLog,TCQ->REC) + ";"       	//ESTADO
		cAux += U_AExpLen(TCQ->RA_MUNICIP,32,'RA_MUNICIP',.F.,cLog,TCQ->REC) + ";"    	//MUNICIPIO
		cAux += U_AExpLen(TCQ->RA_CEP,9,'RA_CEP',.F.,cLog,TCQ->REC) + ";"		     	//CEP
		cAux += ";"                               								 		//PAIS
		cAux += ";"                               								 		//REGPROFISSIONAL
		cAux += U_AExpLen(TCQ->RA_CIC,11,'RA_CIC',.F.,cLog,TCQ->REC) + ";"            	//CPF
		cAux += U_AExpLen(TCQ->RA_TELEFON,15,'RA_TELEFON',.F.,cLog,TCQ->REC) + ";"    	//TELEFONE1
		cAux += ";"                               								 		//TELEFONE2
		cAux += ";"                               								 		//TELEFONE3
		cAux += ";"                               								 		//FAX
		cAux += U_AExpLen(TCQ->RA_EMAIL,60,'RA_EMAIL',.F.,cLog,TCQ->REC) + ";"        	//EMAIL
		cAux += U_AExpLen(TCQ->RA_RG,15,'RA_RG',.F.,cLog,TCQ->REC) + ";"              	//CARTIDENTIDADE
		cAux += ";"                               								 		//UFCARTIDENTIDADE
		cAux += ";"                               								 		//ORGEMISSORIDENTID
		cAux += ";"                               								 		//DTEMISSAOIDENT
		cAux += U_AExpLen(TCQ->RA_TITULOE,14,'RA_TITULOE',.F.,cLog,TCQ->REC) + ";"    	//TITULOELEITOR
		cAux += U_AExpLen(TCQ->RA_ZONASEC,6,'RA_ZONASEC',.F.,cLog,TCQ->REC) + ";"     	//ZONAELEITOR
		cAux += ";"                               								 		//SECAOELEITOR
		cAux += ";"                               								 		//DTTITELEITOR
		cAux += ";"                               								 		//ESTELEITOR
		cAux += U_AExpLen(TCQ->RA_NUMCP,10,'RA_NUMCP',.F.,cLog,TCQ->REC) + ";"        	//CARTEIRATRAB
		cAux += U_AExpLen(TCQ->RA_SERCP,5,'RA_SERCP',.F.,cLog,TCQ->REC) + ";"         	//SERIECARTTRAB
		cAux += U_AExpLen(TCQ->RA_UFCP,2,'RA_UFCP',.F.,cLog,TCQ->REC) + ";"           	//UFCARTEIRATRAB
		cAux += ";"                               								 		//DTCARTTRAB
		cAux += "0;"                               								 		//NIT
		cAux += U_AExpLen(TCQ->RA_HABILIT,15,'RA_HABILIT',.F.,cLog,TCQ->REC) + ";"    	//CARTMOTORISTA
		cAux += ";"                               								 		//TIPOCARTMOTORI
		cAux += ";"                               								 		//DTVENCHABILIT
		cAux += ";"                               								 		//SITMILITAR
		cAux += U_AExpLen(TCQ->RA_RESERVI,40,'RA_RESERVI',.F.,cLog,TCQ->REC) + ";"   	//CERTIRESERV
		cAux += ";"                               								 		//CATEGMILITAR
		cAux += ";"                               								 		//CSM
		cAux += ";"                               								 		//DTEXPML
		cAux += ";"                               								 		//EXPED
		cAux += ";"                               								 		//RM
		cAux += ";"                               								 		//NPASSAPORTE
		cAux += ";"                               								 		//PAISORIGEM
		cAux += ";"                               								 		//DTEMISSPASSAPORT
		cAux += ";"                               								 		//DTVALPASSPORTE
		cAux += U_aExpCor(TCQ->RA_RACACOR) + ";"    								 	//CORRACA
		cAux += U_aExpDefi(TCQ->RA_DEFIFIS) + ";"   								 	//DEFICIENTEFISICO
		cAux += "0;"							  									 	//DEFICIENTEAUDITIVO
		cAux += "0;"							  								 		//DEFICIENTEAFALA
		cAux += "0;"                              								 		//DEFICIENTEVISUAL
		cAux += "0;"                              								 		//DEFICIENTEMENTAL
		cAux += ";"                               								 		//RECURSOREALIZATRAB
		cAux += ";"                               								 		//RECURSOACESSIBILIDADE
		cAux += ";"                              								 		//PROFISSAO
		cAux += ";"                               								 		//EMPRESA
		cAux += ";"                              								 		//OCUPACAO
		cAux += " "	                              								 		//TIPOSANG
		
		//зддддддддддддддддддддддддддддддд©
		//ЁAdiciona o nome no array aNomesЁ
		//юддддддддддддддддддддддддддддддды
		aADD(aNomes,{alltrim(TCQ->RA_NOME)})
		
		//зддддддддддддддддддддддддддддддддддд©
		//ЁGrava o registro no arquivo PPESSOAЁ
		//юддддддддддддддддддддддддддддддддддды	
		if lGrava
			U_AExpGrArq(cArq,cAux)
		endif
		
		//зддддддддддддддддддддддддддддддд©
		//ЁReinicia o controle de gravacaoЁ
		//юддддддддддддддддддддддддддддддды
		lGrava := .T.
		
		//зддддддддддддддддддддддддддддддддддд©
		//ЁIncrementa a regua de processamentoЁ
		//юддддддддддддддддддддддддддддддддддды
		oReguaProc:Set(nI++)
		cMMProcess := "PPESSOA - Exportando registro "+alltrim(str(nI))+" de "+alltrim(str(nTamRegua))
		oMMProcess:Refresh()
	
		                
		//здддддддддддддддддддддддддд©
		//ЁPula para proximo registroЁ
		//юдддддддддддддддддддддддддды	
		TCQ->(dbSkip())
	EndDo
	iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)
endif

if lJA2OK	
	//здддддддддддддддддддддддддд©
	//ЁSeleciona os alunos da JA2Ё
	//юдддддддддддддддддддддддддды
	cQuery := "SELECT JA2.JA2_NOME, JA2.JA2_DTNASC, JA2.JA2_ECIVIL, JA2.JA2_SEXO, JA2.JA2_NATURA, JA2.JA2_EST, JA2.JA2_NACION, JA2.JA2_END, JA2.JA2_NUMEND, "
	cQuery += " JA2.JA2_COMPLE, JA2.JA2_BAIRRO, JA2.JA2_EST, JA2.JA2_CIDADE, JA2.JA2_CEP, JA2.JA2_CPF, JA2.JA2_FRESID, JA2.JA2_FCELUL, JA2.JA2_FCONTA, "
	cQuery += " JA2.JA2_EMAIL, JA2.JA2_RG, JA2.JA2_ESTRG, JA2.JA2_DTRG, JA2.JA2_TITULO, JA2.JA2_ZONA, JA2.JA2_ESTTIT, JA2.JA2_CMILIT, JA2.R_E_C_N_O_ REC "
	cQuery += " FROM " + retsqlname('JA2') + " JA2 "
	cQuery += " WHERE JA2.JA2_FILIAL = '" + xFilial('JA2') + "'"
	cQuery += " AND JA2.D_E_L_E_T_ = ' ' "
	cQuery := ChangeQuery(cQuery)
	iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"TCQ", .F., .F.)
	
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//ЁGrava os registros encontrados da JA2 no arquivo PPESSOAЁ
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	While TCQ->(!Eof())
		If aScan(aNomes,{|x| x[1] == alltrim(TCQ->JA2_NOME)}) == 0
			cAux := U_AExpLen(TCQ->JA2_NOME,120,'JA2_NOME',.T.,cLog,TCQ->REC) + ";"        	//NOME
			cAux += ";"    							   								  		//APELIDO
			cAux += U_AExpData(TCQ->JA2_DTNASC,'JA2_DTNASC',.T.,cLog,TCQ->REC) + ";"		//DTNASCIMENTO
			cAux += U_ACExpEC(TCQ->JA2_ECIVIL) 								   + ";"		//ESTADOCIVIL		
			cSex := U_AExpLen(TCQ->JA2_SEXO,1,'JA2_SEXO',.T.,cLog,TCQ->REC)          	
			cAux += iif(cSex == '1','M','F')								     + ";"		//SEXO
			cAux += U_AExpLen(TCQ->JA2_NATURA,32,'JA2_NATURA',.F.,cLog,TCQ->REC) + ";"     	//NATURALIDADE
			cAux += U_AExpLen(TCQ->JA2_EST,2,'JA2_EST',.F.,cLog,TCQ->REC)        + ";"      //ESTADONATAL
			cSex := U_AExpLen(TCQ->JA2_NACION,3,'JA2_NACION',.F.,cLog,TCQ->REC)       	
			cAux += iif(cSex != '10','50','10')	+ ";"	 									//NACIONALIDADE
			cAux += ";"                               										//GRAUINSTRUCAO
			cAux += U_AExpLen(TCQ->JA2_END,100,'JA2_END',.F.,cLog,TCQ->REC)      + ";"      //RUA
			cAux += U_AExpLen(TCQ->JA2_NUMEND,8,'JA2_NUMEND',.F.,cLog,TCQ->REC)  + ";"     	//NUMERO
			cAux += U_AExpLen(TCQ->JA2_COMPLE,30,'JA2_COMPLE',.F.,cLog,TCQ->REC) + ";"     	//COMPLEMENTO
			cAux += U_AExpLen(TCQ->JA2_BAIRRO,30,'JA2_BAIRRO',.F.,cLog,TCQ->REC) + ";"    	//BAIRRO
			cAux += U_AExpLen(TCQ->JA2_EST,2,'JA2_EST',.F.,cLog,TCQ->REC)        + ";"  	//ESTADO
			cAux += U_AExpLen(TCQ->JA2_CIDADE,32,'JA2_CIDADE',.F.,cLog,TCQ->REC) + ";"    	//MUNICIPIO
			cAux += U_AExpLen(TCQ->JA2_CEP,9,'JA2_CEP',.F.,cLog,TCQ->REC) 		 + ";"     	//CEP
			cAux += ";"  							    									//PAIS
			cAux += ";"                               										//REGPROFISSIONAL
			cAux += U_AExpLen(TCQ->JA2_CPF,11,'JA2_CPF',.F.,cLog,TCQ->REC)       + ";"     	//CPF
			cAux += U_AExpLen(TCQ->JA2_FRESID,15,'JA2_FRESID',.F.,cLog,TCQ->REC) + ";" 		//TELEFONE1
			cAux += U_AExpLen(TCQ->JA2_FCELUL,15,'JA2_FCELUL',.F.,cLog,TCQ->REC) + ";" 		//TELEFONE2
			cAux += U_AExpLen(TCQ->JA2_FCONTA,15,'JA2_FCONTA',.F.,cLog,TCQ->REC) + ";"		//TELEFONE3
			cAux += ";"                               										//FAX
			cAux += U_AExpLen(TCQ->JA2_EMAIL,60,'JA2_EMAIL',.F.,cLog,TCQ->REC)   + ";"    	//EMAIL
			cAux += U_AExpLen(TCQ->JA2_RG,15,'JA2_RG',.F.,cLog,TCQ->REC)         + ";"     	//CARTIDENTIDADE
			cAux += U_AExpLen(TCQ->JA2_ESTRG,2,'JA2_ESTRG',.F.,cLog,TCQ->REC)    + ";"      //UFCARTIDENTIDADE
			cAux += ";"                              										//ORGEMISSORIDENTID
			cAux += U_AExpData(TCQ->JA2_DTRG,'JA2_DTRG',.F.,cLog,TCQ->REC) 		 + ";" 		//DTEMISSAOIDENT
			cAux += U_AExpLen(TCQ->JA2_TITULO,14,'JA2_TITULO',.F.,cLog,TCQ->REC) + ";"    	//TITULOELEITOR
			cAux += U_AExpLen(TCQ->JA2_ZONA,6,'JA2_ZONA',.F.,cLog,TCQ->REC)      + ";"     	//ZONAELEITOR
			cAux += ";"                              								 		//SECAOELEITOR
			cAux += ";"                               										//DTTITELEITOR
			cAux += U_AExpLen(TCQ->JA2_ESTTIT,2,'JA2_ESTTIT',.F.,cLog,TCQ->REC)  + ";"      //ESTELEITOR
			cAux += ";"      																//CARTEIRATRAB
			cAux += ";"      																//SERIECARTTRAB
			cAux += ";"       																//UFCARTEIRATRAB
			cAux += ";"         	               								       		//DTCARTTRAB
			cAux += "0;"             	       								        		//NIT
			cAux += ";"    																	//CARTMOTORISTA
			cAux += ";"                    								           			//TIPOCARTMOTORI
			cAux += ";"                     								          		//DTVENCHABILIT
			cAux += ";"                       									        	//SITMILITAR
			cAux += U_AExpLen(TCQ->JA2_CMILIT,40,'JA2_CMILIT',.F.,cLog,TCQ->REC) + ";"   	//CERTIRESERV
			cAux += ";"                         						              		//CATEGMILITAR
			cAux += ";"                      						                 		//CSM
			cAux += ";"                   						                    		//DTEXPML
			cAux += ";"                   						                    		//EXPED
			cAux += ";"                  						                     		//RM
			cAux += ";"                  						                     		//NPASSAPORTE
			cAux += ";"                  						                     		//PAISORIGEM
			cAux += ";"                  						                     		//DTEMISSPASSAPORT
			cAux += ";"                 						                      		//DTVALPASSPORTE
			cAux += ";"    										        					//CORRACA
			cAux += ";"    									        						//DEFICIENTEFISICO
			cAux += "0;"												        			//DEFICIENTEAUDITIVO
			cAux += "0;"											        		 		//DEFICIENTEAFALA
			cAux += "0;"                     						                  		//DEFICIENTEVISUAL
			cAux += "0;"                     						                  		//DEFICIENTEMENTAL
			cAux += ";"                      						                 		//RECURSOREALIZATRAB
			cAux += ";"                      						                 		//RECURSOACESSIBILIDADE
			cAux += ";"                     						                  		//PROFISSAO
			cAux += ";"                     						                  		//EMPRESA
			cAux += ";"                    						        	           		//OCUPACAO
			cAux += " "	                   						                	   		//TIPOSANG
		     
			//зддддддддддддддддддддддддддддддддддд©
			//ЁGrava o registro no arquivo PPESSOAЁ
			//юддддддддддддддддддддддддддддддддддды	
			if lGrava
				U_AExpGrArq(cArq,cAux)
			endif
		
			//зддддддддддддддддддддддддддддддд©
			//ЁAdiciona o nome no array aNomesЁ
			//юддддддддддддддддддддддддддддддды
			aADD(aNomes,{alltrim(TCQ->JA2_NOME)})
		endif
		
		//зддддддддддддддддддддддддддддддд©
		//ЁReinicia o controle de gravacaoЁ
		//юддддддддддддддддддддддддддддддды
		lGrava := .T.               
		
		//зддддддддддддддддддддддддддддддддддд©
		//ЁIncrementa a regua de processamentoЁ
		//юддддддддддддддддддддддддддддддддддды
		oReguaProc:Set(nI++)
		cMMProcess := "PPESSOA - Exportando registro " +alltrim(str(nI))+" de "+alltrim(str(nTamRegua))
		oMMProcess:Refresh()
	
		//здддддддддддддддддддддддддд©
		//ЁPula para proximo registroЁ
		//юдддддддддддддддддддддддддды	
		TCQ->(dbSkip())
	EndDo
	iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)
endif

if lJC1OK
	//зддддддддддддддддддддддддддддддддддддддддд©
	//ЁSeleciona os funcionarios nao-professoresЁ
	//юддддддддддддддддддддддддддддддддддддддддды
	cQuery := "SELECT DISTINCT JC1.JC1_NOME, JC1.JC1_EMAIL, JC1.JC1_RG, JC1.JC1_DTNASC, JC1.JC1_CEP, JC1.JC1_END, JC1.JC1_NUMEND, JC1.JC1_COMPLE, "
	cQuery += " JC1.JC1_COMPLE, JC1.JC1_BAIRRO, JC1.JC1_CIDADE, JC1.JC1_CPF, JC1.JC1_EST, ( SELECT MAX(JC1B.R_E_C_N_O_) FROM " + retsqlname('JC1') + " JC1B "
	cQuery += " 	WHERE JC1.JC1_NOME = JC1B.JC1_NOME AND JC1.JC1_EMAIL = JC1B.JC1_EMAIL AND  JC1.JC1_RG = JC1B.JC1_RG 
	cQuery += "     AND JC1.JC1_DTNASC = JC1B.JC1_DTNASC AND JC1.JC1_CEP = JC1B.JC1_CEP  AND JC1.JC1_END = JC1B.JC1_END 
	cQuery += "     AND JC1B.D_E_L_E_T_ = ' ' ) AS REC "
	cQuery += " FROM " + retsqlname('JC1') + " JC1, " + retsqlname('JA2') + " JA2, " + retsqlname('JHP') +  " JHP "
	cQuery += " WHERE JC1.JC1_FILIAL = '" + xFilial('JC1') + "'"
	cQuery += " 	AND JA2.JA2_FILIAL = '" + xFilial('JA2') + "'"
	cQuery += " 	AND JHP.JHP_FILIAL = '" + xFilial('JHP') + "'"
	cQuery += " 	AND JC1.JC1_NUMRA = JA2.JA2_NUMRA "
	cQuery += " 	AND JC1.JC1_CODMEM <> JHP.JHP_ITEM " 	
	cQuery += " 	AND JA2.JA2_CODMEM <> JHP.JHP_ITEM "
	cQuery += " 	AND JHP.JHP_CODFAM = JA2.JA2_CODFAM "	
	cQuery += " 	AND JC1.D_E_L_E_T_ = ' ' " 
	cQuery += " 	AND JA2.D_E_L_E_T_ = ' ' " 
	cQuery += " 	AND JHP.D_E_L_E_T_ = ' ' " 
	cQuery := ChangeQuery(cQuery)
	iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"TCQ", .F., .F.)
	
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//ЁGrava os registros encontrados da SRA no arquivo PPESSOAЁ
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	While TCQ->(!Eof())
		If aScan(aNomes,{|x| x[1] == alltrim(TCQ->JC1_NOME)}) == 0
			cAux := U_AExpLen(TCQ->JC1_NOME,120,'JC1_NOME',.T.,cLog,TCQ->REC) + ";"      	//NOME
			cAux += ";"                                                                  	//APELIDO
			cAux += U_AExpData(TCQ->JC1_DTNASC,'JC1_DTNASC',.T.,cLog,TCQ->REC) + ";"	    //DTNASCIMENTO
			cAux += ";"			    				                                      	//ESTADOCIVIL
			cAux += "M ;" 		                                                         	//SEXO
			cAux += ";"                                                                	    //NATURALIDADE
			cAux += U_AExpLen(TCQ->JC1_EST,2,'JC1_EST',.F.,cLog,TCQ->REC) + ";"       	//ESTADONATAL
			cAux += ";"    	                                                                //NACIONALIDADE
			cAux += ";"                               										//GRAUINSTRUCAO
			cAux += U_AExpLen(TCQ->JC1_END,100,'JC1_END',.F.,cLog,TCQ->REC) + ";"   	    //RUA
			cAux += U_AExpLen(TCQ->JC1_NUMEND,8,'JC1_NUMEND',.F.,cLog,TCQ->REC) + ";"     //NUMERO                         								 		//NUMERO
			cAux += U_AExpLen(TCQ->JC1_COMPLE,30,'JC1_COMPLE',.F.,cLog,TCQ->REC) + ";"   	//COMPLEMENTO
			cAux += U_AExpLen(TCQ->JC1_BAIRRO,30,'JC1_BAIRRO',.F.,cLog,TCQ->REC) + ";"    //BAIRRO
			cAux += U_AExpLen(TCQ->JC1_EST,2,'JC1_EST',.F.,cLog,TCQ->REC) + ";"       	//ESTADO
			cAux += U_AExpLen(TCQ->JC1_CIDADE,32,'JC1_CIDADE',.F.,cLog,TCQ->REC) + ";"    //MUNICIPIO
			cAux += U_AExpLen(TCQ->JC1_CEP,9,'JC1_CEP',.F.,cLog,TCQ->REC) + ";"		    //CEP
			cAux += ";"                               								 		//PAIS
			cAux += ";"                               								 		//REGPROFISSIONAL
			cAux += U_AExpLen(TCQ->JC1_CPF,11,'JC1_CPF',.F.,cLog,TCQ->REC) + ";"          //CPF
			cAux += ";"    	                                                                //TELEFONE1
			cAux += ";"                               								 		//TELEFONE2
			cAux += ";"                               								 		//TELEFONE3
			cAux += ";"                               								 		//FAX
			cAux += U_AExpLen(TCQ->JC1_EMAIL,60,'JC1_EMAIL',.F.,cLog,TCQ->REC) + ";"     	//EMAIL
			cAux += U_AExpLen(TCQ->JC1_RG,15,'JC1_RG',.F.,cLog,TCQ->REC) + ";"           	//CARTIDENTIDADE
			cAux += ";"                               								 		//UFCARTIDENTIDADE
			cAux += ";"                               								 		//ORGEMISSORIDENTID
			cAux += ";"                               								 		//DTEMISSAOIDENT
			cAux += ";"                                                                    	//TITULOELEITOR
			cAux += ";"     	                                                            //ZONAELEITOR
			cAux += ";"                               								 		//SECAOELEITOR
			cAux += ";"                               								 		//DTTITELEITOR
			cAux += ";"                               								 		//ESTELEITOR
			cAux += ";"                                                                    	//CARTEIRATRAB
			cAux += ";"                                                                   	//SERIECARTTRAB
			cAux += ";"                                                                   	//UFCARTEIRATRAB
			cAux += ";"                               								 		//DTCARTTRAB
			cAux += "0;"                               								 		//NIT
			cAux += ";"                                                               	    //CARTMOTORISTA
			cAux += ";"                               								 		//TIPOCARTMOTORI
			cAux += ";"                               								 		//DTVENCHABILIT
			cAux += ";"                               								 		//SITMILITAR
			cAux += ";"                                                                 	//CERTIRESERV
			cAux += ";"                               								 		//CATEGMILITAR
			cAux += ";"                               								 		//CSM
			cAux += ";"                               								 		//DTEXPML
			cAux += ";"                               								 		//EXPED
			cAux += ";"                               								 		//RM
			cAux += ";"                               								 		//NPASSAPORTE
			cAux += ";"                               								 		//PAISORIGEM
			cAux += ";"                               								 		//DTEMISSPASSAPORT
			cAux += ";"                               								 		//DTVALPASSPORTE
			cAux += ";"    								                                 	//CORRACA
			cAux += "0;"								                                 	//DEFICIENTEFISICO
			cAux += "0;"							  									 	//DEFICIENTEAUDITIVO
			cAux += "0;"							  								 		//DEFICIENTEAFALA
			cAux += "0;"                              								 		//DEFICIENTEVISUAL
			cAux += "0;"                              								 		//DEFICIENTEMENTAL
			cAux += ";"                               								 		//RECURSOREALIZATRAB
			cAux += ";"                               								 		//RECURSOACESSIBILIDADE
			cAux += ";"                              								 		//PROFISSAO
			cAux += ";"                               								 		//EMPRESA
			cAux += ";"                              								 		//OCUPACAO
			cAux += " "	                              								 		//TIPOSANG
		     				
			//зддддддддддддддддддддддддддддддддддд©
			//ЁGrava o registro no arquivo PPESSOAЁ
			//юддддддддддддддддддддддддддддддддддды	
			if lGrava
				U_AExpGrArq(cArq,cAux)
			endif
			
			//зддддддддддддддддддддддддддддддд©
			//ЁAdiciona o nome no array aNomesЁ
			//юддддддддддддддддддддддддддддддды
			aADD(aNomes,{alltrim(TCQ->JC1_NOME)})     
		endif
		
		
		//зддддддддддддддддддддддддддддддд©
		//ЁReinicia o controle de gravacaoЁ
		//юддддддддддддддддддддддддддддддды
		lGrava := .T.
		
		//зддддддддддддддддддддддддддддддддддд©
		//ЁIncrementa a regua de processamentoЁ
		//юддддддддддддддддддддддддддддддддддды
		oReguaProc:Set(nI++)
		cMMProcess := "PPESSOA - Exportando registro "+alltrim(str(nI))+" de "+alltrim(str(nTamRegua))
		oMMProcess:Refresh()
                
		//здддддддддддддддддддддддддд©
		//ЁPula para proximo registroЁ
		//юдддддддддддддддддддддддддды	
		TCQ->(dbSkip())
	EndDo
	iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)
endif 

//здддддддддддддддддддд©
//ЁCadastro de familiasЁ
//юдддддддддддддддддддды
if lJHPOK
	//зддддддддддддддддддддддддддддддддддддддддд©
	//ЁSeleciona os funcionarios nao-professoresЁ
	//юддддддддддддддддддддддддддддддддддддддддды
	cQuery := " SELECT DISTINCT JHP.JHP_NOMMEM, JHP.JHP_DTNASC, JHP.JHP_END, JHP.JHP_NUMEND, JHP.JHP_BAIRRO, JHP.JHP_COMPLE, JHP.JHP_CIDADE, "
	cQuery += " JHP.JHP_EST, JHP.JHP_CEP, JHP.JHP_CPF, JHP.JHP_RG, (SELECT MAX(JHPB.R_E_C_N_O_) FROM " + retsqlname('JHP') + " JHPB " 
	cQuery += " WHERE JHP.JHP_NOMMEM = JHPB.JHP_NOMMEM AND JHP.JHP_DTNASC = JHPB.JHP_DTNASC AND JHP.JHP_END = JHPB.JHP_END "
	cQuery += "     AND JHP.JHP_NUMEND = JHPB.JHP_NUMEND AND JHP.JHP_BAIRRO = JHPB.JHP_BAIRRO AND JHP.JHP_COMPLE = JHPB.JHP_COMPLE "
	cQuery += "     AND JHP.JHP_CIDADE = JHPB.JHP_CIDADE)  AS REC "
	cQuery += " FROM " + retsqlname('JHP') + " JHP, " + retsqlname('JA2') + " JA2 " 
	cQuery += " WHERE JHP.JHP_FILIAL = '" + xFilial('JHP') + "'"
	cQuery += " 	AND JA2.JA2_FILIAL = '" + xFilial('JA2') + "'"
	cQuery += " 	AND JHP.JHP_CODFAM = JA2.JA2_CODFAM "	
	cQuery += " 	AND JA2.JA2_CODMEM <> JHP.JHP_ITEM "
	cQuery += " 	AND JHP.D_E_L_E_T_ = ' ' " 
	cQuery += " 	AND JA2.D_E_L_E_T_ = ' ' " 
	cQuery := ChangeQuery(cQuery)
	iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"TCQ", .F., .F.)
	
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//ЁGrava os registros encontrados da JHP no arquivo PPESSOAЁ
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	While TCQ->(!Eof())
		If aScan(aNomes,{|x| x[1] == alltrim(TCQ->JHP_NOMMEM)}) == 0
			cAux := U_AExpLen(TCQ->JHP_NOMMEM,120,'JHP_NOMMEM',.T.,cLog,TCQ->REC) + ";"  	//NOME
			cAux += ";"                                                                  	//APELIDO
			cAux += U_AExpData(TCQ->JHP_DTNASC,'JHP_DTNASC',.T.,cLog,TCQ->REC) + ";"	    //DTNASCIMENTO
			cAux += ";"			    				                                      	//ESTADOCIVIL
			cAux += "M;" 		                                                         	//SEXO
			cAux += ";"                                                                	    //NATURALIDADE
			cAux += ";"                                                                     //ESTADONATAL
			cAux += ";"    	                                                                //NACIONALIDADE
			cAux += ";"                               										//GRAUINSTRUCAO
			cAux += U_AExpLen(TCQ->JHP_END,100,'JHP_END',.F.,cLog,TCQ->REC) + ";"   	    //RUA
			cAux += U_AExpLen(TCQ->JHP_NUMEND,8,'JHP_NUMEND',.F.,cLog,TCQ->REC) + ";"     //NUMERO                         								 		//NUMERO
			cAux += U_AExpLen(TCQ->JHP_COMPLE,30,'JHP_COMPLE',.F.,cLog,TCQ->REC) + ";"   	//COMPLEMENTO
			cAux += U_AExpLen(TCQ->JHP_BAIRRO,30,'JHP_BAIRRO',.F.,cLog,TCQ->REC) + ";"    //BAIRRO
			cAux += U_AExpLen(TCQ->JHP_EST,2,'JHP_EST',.F.,cLog,TCQ->REC) + ";"       	//ESTADO
			cAux += U_AExpLen(TCQ->JHP_CIDADE,32,'JHP_CIDADE',.F.,cLog,TCQ->REC) + ";"    //MUNICIPIO
			cAux += U_AExpLen(TCQ->JHP_CEP,9,'JHP_CEP',.F.,cLog,TCQ->REC) + ";"		    //CEP
			cAux += ";"                               								 		//PAIS
			cAux += ";"                               								 		//REGPROFISSIONAL
			cAux += U_AExpLen(TCQ->JHP_CPF,11,'JHP_CPF',.F.,cLog,TCQ->REC) + ";"          //CPF
			cAux += ";"    	                                                                //TELEFONE1
			cAux += ";"                               								 		//TELEFONE2
			cAux += ";"                               								 		//TELEFONE3
			cAux += ";"                               								 		//FAX
			cAux += ";"                                                                   	//EMAIL
			cAux += U_AExpLen(TCQ->JHP_RG,15,'JHP_RG',.F.,cLog,TCQ->REC) + ";"           	//CARTIDENTIDADE
			cAux += ";"                               								 		//UFCARTIDENTIDADE
			cAux += ";"                               								 		//ORGEMISSORIDENTID
			cAux += ";"                               								 		//DTEMISSAOIDENT
			cAux += ";"                                                                    	//TITULOELEITOR
			cAux += ";"     	                                                            //ZONAELEITOR
			cAux += ";"                               								 		//SECAOELEITOR
			cAux += ";"                               								 		//DTTITELEITOR
			cAux += ";"                               								 		//ESTELEITOR
			cAux += ";"                                                                    	//CARTEIRATRAB
			cAux += ";"                                                                   	//SERIECARTTRAB
			cAux += ";"                                                                   	//UFCARTEIRATRAB
			cAux += ";"                               								 		//DTCARTTRAB
			cAux += "0;"                               								 		//NIT
			cAux += ";"                                                               	    //CARTMOTORISTA
			cAux += ";"                               								 		//TIPOCARTMOTORI
			cAux += ";"                               								 		//DTVENCHABILIT
			cAux += ";"                               								 		//SITMILITAR
			cAux += ";"                                                                 	//CERTIRESERV
			cAux += ";"                               								 		//CATEGMILITAR
			cAux += ";"                               								 		//CSM
			cAux += ";"                               								 		//DTEXPML
			cAux += ";"                               								 		//EXPED
			cAux += ";"                               								 		//RM
			cAux += ";"                               								 		//NPASSAPORTE
			cAux += ";"                               								 		//PAISORIGEM
			cAux += ";"                               								 		//DTEMISSPASSAPORT
			cAux += ";"                               								 		//DTVALPASSPORTE
			cAux += ";"    								                                 	//CORRACA
			cAux += "0;"								                                 	//DEFICIENTEFISICO
			cAux += "0;"							  									 	//DEFICIENTEAUDITIVO
			cAux += "0;"							  								 		//DEFICIENTEAFALA
			cAux += "0;"                              								 		//DEFICIENTEVISUAL
			cAux += "0;"                              								 		//DEFICIENTEMENTAL
			cAux += ";"                               								 		//RECURSOREALIZATRAB
			cAux += ";"                               								 		//RECURSOACESSIBILIDADE
			cAux += ";"                              								 		//PROFISSAO
			cAux += ";"                               								 		//EMPRESA
			cAux += ";"                              								 		//OCUPACAO
			cAux += " "	                              								 		//TIPOSANG
			
			//здддддддддддддддддддддддддд©
			//ЁAdiciona no arquivo aNomesЁ
			//юдддддддддддддддддддддддддды
			aADD(aNomes,{alltrim(TCQ->JHP_NOMMEM)})
			
			//зддддддддддддддддддддддддддддддддддд©
			//ЁGrava o registro no arquivo PPESSOAЁ
			//юддддддддддддддддддддддддддддддддддды	
			if lGrava
				U_AExpGrArq(cArq,cAux)
			endif
		endif			
		
		//зддддддддддддддддддддддддддддддд©
		//ЁReinicia o controle de gravacaoЁ
		//юддддддддддддддддддддддддддддддды
		lGrava := .T.
		
		//зддддддддддддддддддддддддддддддддддд©
		//ЁIncrementa a regua de processamentoЁ
		//юддддддддддддддддддддддддддддддддддды
		oReguaProc:Set(nI++)
		cMMProcess := "PPESSOA - Exportando registro "+alltrim(str(nI))+" de "+alltrim(str(nTamRegua))
		oMMProcess:Refresh()
		                
		//здддддддддддддддддддддддддд©
		//ЁPula para proximo registroЁ
		//юдддддддддддддддддддддддддды	
		TCQ->(dbSkip())
	EndDo
	iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)
endif 

Return