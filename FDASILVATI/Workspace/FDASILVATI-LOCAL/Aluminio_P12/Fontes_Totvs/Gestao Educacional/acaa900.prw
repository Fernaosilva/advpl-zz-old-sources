#INCLUDE "Protheus.ch"   
#INCLUDE "Acaa900.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ ACAA900  บ Autor ณ Gustavo Henrique   บ Data ณ  17/11/03   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Atualizar os gabaritos dos candidatos que se inscreveram   บฑฑ
ฑฑบ          ณ em uma fase do processo seletivo que tenha mais que um     บฑฑ
ฑฑบ          ณ gabarito na mesma fase.                                    บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestao Educacional - Processo Seletivo                     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function ACAA900()

local aSays     := {}
local aButtons  := {}
local nOpca     := 0
local cCadastro := STR0001 // "Distribuicao de Gabaritos"

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ mv_par01 - Processo Seletivo                                   ณ
//ณ mv_par02 - Fase                                                ณ
//ณ mv_par03 - Data da Prova                                       ณ
//ณ mv_par04 - Local                                               ณ
//ณ mv_par05 - Predio                                              ณ
//ณ mv_par06 - Andar                                               ณ
//ณ mv_par07 - Sala                                                ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณRealiza a Validacao da chave de acesso ao modulo do GE na versao 11ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
ACAA999()

Pergunte("ACA900", .F.)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Desenha a tela do programa.                                               ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
AAdd(aSays,OemToAnsi(STR0002) ) // "O objetivo deste programa  gerar os gabaritos, para os alunos que se inscreveram"
AAdd(aSays,OemToAnsi(STR0003) ) // "em um processo seletivo, fase e data de prova com mais de um gabarito. "        
                 	
AAdd(aButtons, { 5,.T.,{|| Pergunte("ACA900", .T. ) } } )
AAdd(aButtons, { 1,.T.,{|| nOpca := 1, FechaBatch() }} )
AAdd(aButtons, { 2,.T.,{|| FechaBatch() }} )

FormBatch( cCadastro, aSays, aButtons )

if nOpca == 1

	Processa( {|| Aca900Proc() }, STR0004)// "Atualizando gabaritos dos candidatos."

	// Processamento Encerrado
	MsgInfo( STR0008 )

endif

Return( .T. )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออปฑฑ
ฑฑบPrograma  ณ Aca900Proc  บAutor  ณ Gustavo Henrique   บ Data ณ  17/11/03 บฑฑ
ฑฑฬออออออออออุอออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออนฑฑ
ฑฑบDescricao ณ Processa os gabaritos da data da prova para os candidatos   บฑฑ
ฑฑบ          ณ inscritos.                                                  บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณ EXPC1 - Processo Seletivo                                   บฑฑ
ฑฑบ          ณ EXPC2 - Fase                                                บฑฑ
ฑฑบ          ณ EXPC2 - Fase                                                บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestao Educacional - Processamento de Gabaritos             บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function Aca900Proc()
                                                           
local aGabar  	:= {}
local aCand   	:= {}
local cQuery  	:= ""
local nCont   	:= 0
local nPosGab 	:= 0
local lLocal  	:= ( ! Empty( mv_par04 + mv_par05 + mv_par06 + mv_par07 ) )
local i	  	  	:= 0
local lValidGab := .T.
local cGabarito := ""

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Seleciona os candidatos que nao tem gabarito preenchido para a data de prova da fase do processo seletivo ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
cQuery := "SELECT distinct(JAV.JAV_CODCAN) CODCAN, JAV.JAV_DTFASE DTFASE, JAV.JAV_CODLOC CODLOC, JAV.JAV_CODPRE CODPRE, JAV.JAV_ANDAR ANDAR, JAV.JAV_CODSAL CODSAL, "
cQuery += " JA1.JA1_NOME NOME, JAV.JAV_CODPRO CODPRO, JAV.JAV_CODFAS CODFAS, JAV.JAV_CODGAB CODGAB "
cQuery += "FROM " + RetSQLName("JAV") + " JAV, " + RetSQLName("JA1") + " JA1 "
cQuery += "WHERE "
cQuery += "JAV.JAV_FILIAL = '" + xFilial("JAV") + "' AND "
cQuery += "JA1.JA1_FILIAL = '" + xFilial("JA1") + "' AND "
cQuery += "JAV.JAV_CODPRO = '" + mv_par01 + "' AND "
cQuery += "JAV.JAV_CODFAS = '" + mv_par02 + "' AND "
cQuery += "JAV.JAV_DTFASE = '" + DtoS( mv_par03 ) + "' AND "

if lLocal
	cQuery += "JAV.JAV_CODLOC = '" + mv_par04 + "' AND "
	cQuery += "JAV.JAV_CODPRE = '" + mv_par05 + "' AND "
	cQuery += "JAV.JAV_ANDAR  = '" + mv_par06 + "' AND "
	cQuery += "JAV.JAV_CODSAL = '" + mv_par07 + "' AND "
endif	

cQuery += "JAV.JAV_CODCAN = JA1.JA1_CODINS AND "
cQuery += "JA1.D_E_L_E_T_ <> '*' AND "
cQuery += "JAV.D_E_L_E_T_ <> '*' " 
cQuery += "ORDER BY JAV.JAV_DTFASE, JAV.JAV_CODLOC, JAV.JAV_CODPRE, JAV.JAV_ANDAR, JAV.JAV_CODSAL, JA1.JA1_NOME "

cQuery := ChangeQuery(cQuery)
	
dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"SQL", .F., .T.)
TCSetField( "SQL", "DTFASE", "D", 8, 0 )
           
SQL->( dbGoTop() )

if SQL->( ! EoF() )

	SQL->( dbEval( { || if( Empty( SQL->CODGAB ), AAdd( aCand, SQL->CODCAN ), .T. ) } ) )
 
	if len( aCand ) == 0
	    
		Aviso( STR0005, STR0009, { "Ok" } )    //"Aten็ใo" ## "Nใo existem candidatos sem gabarito associado para os parโmetros informados."
	
	else

		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Busca todos os gabaritos das datas de prova, por processo seletivo e fase ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		JA9->( dbSetOrder( 1 ) ) //JA9_FILIAL, JA9_CODIGO, JA9_FASE, JA9_DTNOR, JA9_ITEM, R_E_C_N_O_, D_E_L_E_T_
		JAI->( dbSetOrder( 1 ) ) //JAI_FILIAL, JAI_CODIGO, JAI_FASE, JAI_DTNOR, JAI_CODGAB, JAI_HRNDE, R_E_C_N_O_, D_E_L_E_T_
		JAI->( dbSeek( xFilial("JAI") + mv_par01 + mv_par02 + dtos(mv_par03)) )
		
		do while JAI->( ! EoF() .And. JAI_FILIAL + JAI_CODIGO + JAI_FASE + DTOS(JAI_DTNOR) == xFilial("JAI") + mv_par01 + mv_par02 + dtos(mv_par03))
			//localiza os locais de prova para esta data e gabarito
		    If JA9->(DbSeek(xFilial("JA9") +  JAI->JAI_CODIGO + JAI->JAI_FASE + DtoS(JAI->JAI_DTNOR) + mv_par04 + mv_par05 + mv_par06 + mv_par07  ))
				AAdd( aGabar, { JAI->JAI_DTNOR, JAI->JAI_CODGAB, JA9->JA9_CODLOC , JA9->JA9_CODPRE , JA9->JA9_ANDAR , JA9->JA9_CODSAL} )
			endif
		
			JAI->( dbSkip() )
		enddo
		If Empty(aGabar) 
			MsgAlert( STR0011 )      //" Estแ sala nใo estแ reservada para essa prova " 
			Return .T.
		Endif
		
	   	aGabar := aSort( aGabar,,, { |x,y| DtoS( x[1] ) + x[2] + x[3] < DtoS( y[1] ) + y[2] + y[3] } )
	
		SQL->( dbEval( { || nCont ++ } ) )
		SQL->( dbGoTop() )                                              
		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Inicializa as variแveis de posicionamento na array do gabarito	   ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		nPosGab := 0
		
		ProcRegua( nCont )
	                         
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Percorre todos os candidatos que nao tem gabarito, associando por data e ordem ณ
		//ณ alfabetica os gabaritos do processo seletivo e fase escolhidos.                ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		JAV->( dbSetOrder( 1 ) )
		
		do while SQL->( ! EoF() )
			         
			IncProc()
			
			if aScan( aCand, SQL->CODCAN ) # 0
			
				//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
				//ณA cada candidato devemos alocar um gabarito diferenciadoณ
				//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
				If nPosGab == 0
					nPosGab := aScan( aGabar, { |x| dtos( x[1] ) + x[3] + x[4] + x[5] + x[6] == dtos(SQL->DTFASE) + SQL->CODLOC + SQL->CODPRE + SQL->ANDAR + SQL->CODSAL } )
				Else
					nPosGab += 1
					//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
					//ณSempre verifico se nao atingi o final dos gabaritos e valido se a data e local confere com a selecao  ณ
					//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
					If nPosGab > Len( aGabar ) .Or.  ( dtos( aGabar[nPosGab,1] ) + aGabar[nPosGab,3] + aGabar[nPosGab,4] + aGabar[nPosGab,5] + aGabar[nPosGab,6] <> dtos(SQL->DTFASE) + SQL->CODLOC + SQL->CODPRE + SQL->ANDAR + SQL->CODSAL )
						nPosGab := aScan( aGabar, { |x| dtos( x[1] ) + x[3] + x[4] + x[5] + x[6] == dtos(SQL->DTFASE) + SQL->CODLOC + SQL->CODPRE + SQL->ANDAR + SQL->CODSAL } )
					EndIf                                        
					
				EndIf
				
				JAV->( dbSeek( xFilial("JAV") + SQL->( CODCAN + CODPRO + CODFAS ) ) )
						
				do while JAV->( ! EoF() .And. JAV_FILIAL + JAV_CODCAN + JAV_CODPRO + JAV_CODFAS == xFilial("JAV") + SQL->( CODCAN + CODPRO + CODFAS ) )
					   
					if lLocal .And. JAV->( JAV_CODLOC + JAV_CODPRE + JAV_ANDAR + JAV_CODSAL ) # mv_par04 + mv_par05 + mv_par06 + mv_par07
						JAV->( dbSkip() )
						loop
					endif
						 
					Reclock( "JAV", .F. )
				 	
					//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
					//ณPE que permite validacoes especificas para gravacao do gabarito do candidato.ณ
					//ณRetorna o codigo do gabarito desejado ao candidato.                          ณ
					//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
					if ExistBlock("AC900GAB")
						cGabarito := ExecBlock("AC900GAB", .F., .F., { aGabar } )                                                
						//Verifica se o codigo do Gabarito retornado do PE eh valido
						for i := 1 to len(aGabar)
							if cGabarito == aGabar[i][2]
								lValidGab := .T.
								JAV->JAV_CODGAB := cGabarito
								exit
							else
								lValidGab := .F.
							endif
						next i
						if !lValidGab
							Aviso(STR0005, STR0010, {"Ok"} ) //"Aten็ใo"###"O gabarito retornado do Ponto de Entrada AC900GAB nใo ้ vแlido para o Processo Seletivo e Fase selecionados."
							SQL->( dbCloseArea() )
							Return( .F. )
						endif
					else
						JAV->JAV_CODGAB := aGabar[nPosGab,2]
					endif	
					JAV->( MsUnlock() )
						
					JAV->( dbSkip() )
						
				enddo	           
				
			endif

			SQL->( dbSkip() )
			
		enddo

	endif
	
else

	// Atencao ### Nใo foram encontrados candidatos com os parโmetros informados
	Aviso( STR0005, STR0007, { "Ok" } )

endif

SQL->( dbCloseArea() )

Return( .T. )


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออปฑฑ
ฑฑบPrograma  ณ A900VldData บAutor  ณ Gustavo Henrique   บ Data ณ  17/11/03 บฑฑ
ฑฑฬออออออออออุอออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออนฑฑ
ฑฑบDescricao ณ Validar a data de prova no pergunte ACA900 (SX1), com as    บฑฑ
ฑฑบ          ณ datas cadastradas para o processo seletivo e fase informadosบฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณ EXPC1 - Processo Seletivo                                   บฑฑ
ฑฑบ          ณ EXPC2 - Fase                                                บฑฑ
ฑฑบ          ณ EXPC3 - Data de Prova                                       บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestao Educacional - Processamento de Gabaritos             บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function A900VldData( cProSel, cFase, dDataProva )
              
local lRet := .F.
                 
JAI->( dbSetOrder( 1 ) )
JAI->( dbSeek( xFilial( "JAI" ) + cProSel + cFase ) )

do while JAI->( ! EoF() .And. JAI_FILIAL + JAI_CODIGO + JAI_FASE == xFilial("JAI") + cProSel + cFase )
                     
	if dDataProva == JAI->JAI_DTNOR
		lRet := .T.
		exit
	endif

	JAI->( dbSkip() )

enddo
            
if ! lRet
	// Atencao ### Nใo existe a data de prova para fase e processo seletivo selecionados
	Aviso( STR0005, STR0006, { "Ok" } )
endif

Return( lRet )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออปฑฑ
ฑฑบPrograma  ณ A900VldLocalบAutor  ณ Gustavo Henrique   บ Data ณ  17/11/03 บฑฑ
ฑฑฬออออออออออุอออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออนฑฑ
ฑฑบDescricao ณ Validar o local de prova selecionado.                       บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณ EXPC1 - Local                                               บฑฑ
ฑฑบ          ณ EXPC2 - Predio                                              บฑฑ
ฑฑบ          ณ EXPC3 - Andar                                               บฑฑ
ฑฑบ          ณ EXPC4 - Sala                                                บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestao Educacional - Processamento de Gabaritos             บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function A900VldLocal( cLocal, cPredio, cAndar, cSala )

local lRet := .T.
                                               
default cLocal  := ""
default cPredio := ""
default cAndar  := ""
default cSala   := ""

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Se deixar em brando toda a informacao de local, o sistema deve processar para todos os locais ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
if ! Empty( cLocal + cPredio + cAndar + cSala )                 
	lRet := ExistCpo( "JA5", cLocal + cPredio + cAndar + cSala )
endif

Return( lRet )
