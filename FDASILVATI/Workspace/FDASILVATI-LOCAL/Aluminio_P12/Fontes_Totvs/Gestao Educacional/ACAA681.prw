#include "Protheus.ch"
#include "acadef.ch"
#include "acaa681.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ACAA681   ºAutor  ³Rafael Rodrigues    º Data ³  11/28/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Geracao de titulos para planos de pagamentos                º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ACAA681()
Local nOpc := 0
Local lPerg	:= .F.                                                                                         
Local aSays	:= {}
Local aButtons := {}
Local cPerg	:= "ACA681"
Local lEnd	:= .F.
Local lReg	:= .T.    // Variavel Retorna .T. caso nao processar nenhum Registro

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Realiza a Validacao da chave de acesso ao modulo do GE na versao 11³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ACAA999()

AjustaSX1( cPerg )

aAdd(aSays, STR0010 ) //" Este programa irá gerar os títulos a receber para emissão dos boletos "
aAdd(aSays, STR0011 ) //" de cobrança dos alunos, de acordo com os parâmetros informados. "
aAdd(aSays, "  " )
aAdd(aSays, STR0012 ) //" Importante! Este programa só considera cursos com cobrança por Plano de Pagamento. "

aAdd(aButtons, { 5, .T., { || lPerg := Pergunte( cPerg, .T.) }})
aAdd(aButtons, { 1, .T., { || nOpc := if( lPerg .or. Pergunte(cPerg, .T.), 1, 2 ), if( nOpc == 1, FechaBatch(), nil ) }})
aAdd(aButtons, { 2, .T., { || FechaBatch() }})

FormBatch( STR0003, aSays, aButtons ) // "Geração de Titulos"

if nOpc <> 1
	Return nil
endif

Processa( {|lEnd| AC681Run( @lEnd, @lReg ) }, STR0009,, .T. )	// "Processando Geração de Títulos"

if !lEnd
	If lReg
		Aviso( STR0004 , STR0005, {"Ok"} ) // "Processo Concluído - Processo Concluído com Sucesso."
	Else
		Aviso( STR0004, STR0006, {"Ok"} )	 // "Processo Concluído - Nenhum Registro Processado."	
	Endif
else
	Aviso( STR0007, STR0008, {"Ok"} ) // "Processo Interrompido - O processo foi abortado pelo usuário. Consulte quais títulos foram gerados."
endif

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AC681Run  ºAutor  ³Rafael Rodrigues    º Data ³  11/29/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Gera os titulos                                             º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AC681Run( lEnd, lReg, cCurPadde, cCurPadAte, cAnoLet, cPeriod, cAreaDe, cAreaAte, cPerLetDe, cPerLetAte, cHabiliDe, cHabiliAte, cTurmaDe, cTurmaAte, cUnidDe, cUnidAte, cTurnoDe, cTurnoAte, dVencDe, dVencAte, cAluDe, cAluAte, nDiasVenc, nGerParc )
Local cArqTrb	:= CriaTrab(,.F.)   
Local cArqTrb2	:= CriaTrab(,.F.)   
Local cQuery	:= ""
Local cClient
Local cLoja
Local cNumRA
Local dVencto
Local aParcs
Local nValTot, nVBolsa
Local cMV1DUP	:= GetMV( "MV_1DUP" )
Local nRegs		:= 0
Local i
Local cPrefix
Local cNature
Local cBolInt	:= GetNewPar("MV_ACARINT","0")	// Define o Intervalo para Numeracao Boletos (0-Nao Defenido/1-Processo Seletivo/2-Academico)
Local cNumTit	:= ""	// Numero do Titulo  
Local cItem		:= ""	// Item do registro de Numeracao dos Boletos utilizado para gravacao do Numero Utilizado
Local lNumLiv	:= .F.	// Variavel para indicar se encontrou o Numero Livre do Boleto 
Local lPerde	:= .F. 	// Identifica se o Aluno Perdeu a Bolsa de Estudos	
Local cNRDOC	:= ""   // Numero do Doc: CURSO + PER.LET.
Local cServAnt	:= ""
Local cFormAnt	:= ""
Local cBanco	:= ""
Local cAgencia	:= ""
Local cConta	:= ""
Local cVLBXMAT	:= " "
Local cBXAUT	:= " "
local lGeraMat  := .T.
local cTitulo
local aValTitulo
local aBaixa
Local nTamE1Parc := TamSx3("E1_PARCELA")[1]    
Local cParc		:= ""
Local cParcel	:= ""         
Local nMV_ACMULTA := getMv('MV_ACMULTA') 
Local nMV_TXPER	  := getMv('MV_TXPER')	

//Este ponto de entrada (AC681GRV) pode ser utilizado para gravar informacoes adicionais no titulo gerado.
//No momento da chamada deste PE o titulo está posicionado e precisa apenas ser bloqueado para alteração.
Local lAC681GRV := ExistBlock("AC681GRV")
Local lA681BXAU := ExistBlock("A681BXAU") 
Local cParcAnt	:= ""
Local cNumRaAnt := ""
Local nLaco		:= 0

Default cCurPadde 	:= mv_par01
Default cCurPadAte 	:= mv_par02
Default cAnoLet 	:= mv_par03
Default cPeriod 	:= mv_par04
Default cAreaDe 	:= mv_par05
Default cAreaAte 	:= mv_par06
Default cPerLetDe 	:= mv_par07
Default cPerLetAte 	:= mv_par08
Default cHabiliDe 	:= mv_par09
Default cHabiliAte 	:= mv_par10
Default cTurmaDe 	:= mv_par11
Default cTurmaAte 	:= mv_par12
Default cUnidDe 	:= mv_par13
Default cUnidAte 	:= mv_par14
Default cTurnoDe 	:= mv_par15
Default cTurnoAte 	:= mv_par16
Default dVencDe 	:= mv_par17
Default dVencAte 	:= mv_par18
Default cAluDe 		:= mv_par19
Default cAluAte 	:= mv_par20
Default nDiasVenc 	:= mv_par21
Default nGerParc 	:= mv_par22                  


cQuery := "Select DISTINCT JIE_CLIENT, JIE_LOJA, JIF_VENCTO, JIE_CODPLA, JIF_CODSER, JIF_PARCEL, JIF_VALOR, JIE_NUMRA, JIG_CODCUR, JIG_PERLET, JIG_HABILI, JI7_PREFIX, JI7_NATURE, JIF.R_E_C_N_O_ RECJIF, JAH.JAH_UNIDAD, JIG_CODSER, JIG_CODFOR "
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Tratamento do novo campo que Identifica se Aglutina ou Nao.					       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If JI7->(FieldPos("JI7_AGLUTI")) > 0 
	cQuery += ",JI7_AGLUTI"		
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Tratamento do novo campo que Valor da Bolsa de Estudos (Tabela JIF).		       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If JIF->(FieldPos("JIF_VBOLSA")) > 0 
	cQuery += ",JIF_VBOLSA"		
Endif
cQuery += "  from "
cQuery += RetSQLName("JAH")+" JAH, "
cQuery += RetSQLName("JAF")+" JAF, "
cQuery += RetSQLName("JBE")+" JBE, "
cQuery += RetSQLName("JIE")+" JIE, "
cQuery += RetSQLName("JIF")+" JIF, "
cQuery += RetSQLName("JIG")+" JIG, "
cQuery += RetSQLName("JI7")+" JI7 "
cQuery += " where JAH_FILIAL = '"+xFilial("JAH")+"' and JAH.D_E_L_E_T_ = ' '"
cQuery += "   and JAF_FILIAL = '"+xFilial("JAF")+"' and JAF.D_E_L_E_T_ = ' '"
cQuery += "   and JBE_FILIAL = '"+xFilial("JBE")+"' and JBE.D_E_L_E_T_ = ' '"
cQuery += "   and JIE_FILIAL = '"+xFilial("JIE")+"' and JIE.D_E_L_E_T_ = ' '"
cQuery += "   and JIF_FILIAL = '"+xFilial("JIF")+"' and JIF.D_E_L_E_T_ = ' '"
cQuery += "   and JIG_FILIAL = '"+xFilial("JIG")+"' and JIG.D_E_L_E_T_ = ' '"
cQuery += "   and JI7_FILIAL = '"+xFilial("JI7")+"' and JI7.D_E_L_E_T_ = ' '"
cQuery += "   and JAH_CURSO  between '"+cCurPadde+"' and '"+cCurPadAte+"' "
cQuery += "   and JBE_ANOLET = '"+cAnoLet+"' "
cQuery += "   and JBE_PERIOD = '"+cPeriod+"' "   
cQuery += "   and JAF_AREA   between '"+cAreaDe+"' and '"+cAreaAte+"' "
cQuery += "   and JIG_PERLET between '"+cPerLetDe+"' and '"+cPerLetAte+"' "
cQuery += "   and JBE_PERLET between '"+cPerLetDe+"' and '"+cPerLetAte+"' "
cQuery += "   and JIG_HABILI between '"+cHabiliDe+"' and '"+cHabiliAte+"' "
cQuery += "   and JBE_HABILI between '"+cHabiliDe+"' and '"+cHabiliAte+"' "
cQuery += "   and JBE_TURMA  between '"+cTurmaDe+"' and '"+cTurmaAte+"' "
cQuery += "   and JAH_UNIDAD between '"+cUnidDe+"' and '"+cUnidAte+"' "
cQuery += "   and JAH_TURNO  between '"+cTurnoDe+"' and '"+cTurnoAte+"' "
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Incluso esse "IF" devido ao novo parametro "Parcela que sera Gerada?" pois nesse   ³
//³	caso nao sera preciso informar uma Data de Vencimento e sim somente a Parcela a    ³
//³	ser gerada caso o paramentro seja preenchido.									   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !Empty(dtos(dVencDe)) .and. !Empty(dtos(dVencAte))
	cQuery += "   and JIF_VENCTO between '"+dtos(dVencDe)+"' and '"+dtos(dVencAte)+"' "
Endif
cQuery += "   and JIE_NUMRA  between '"+cAluDe+"' and '"+cAluAte+"' "
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Caso o parametro esteja preenchido, pesquisar a parcela que devera ser gerado      ³
//³	o Titulo Financeiro.															   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nGerParc <> 0
	cQuery += "   and JIF_PARCEL  = '"+ StrZero(nGerParc,TamSX3("JIF_PARCEL")[1])+"' "
Endif                                  

//Pega somente as parcelas de aluno ativo ou pre-matriculado qdo for geração de matricula
cQuery += "   AND ( JBE_ATIVO = '1' or (JBE_SITUAC = '1' AND JBE_ATIVO = '2' ) ) " 
cQuery += "   and JIE_CODPLA = JIF_CODPLA "
cQuery += "   and JIE_CODPLA = JIG_CODPLA "
cQuery += "   and JIG_CODCUR = JAH_CODIGO "
cQuery += "   and JIF_ITEM   = JIG_ITEM " 
cQuery += "   and JI7_CODSER = JIG_CODSER "                   
cQuery += "   and JIF_CODSER = JIG_CODSER "
cQuery += "   and JAH_CURSO  = JAF_COD "
cQuery += "   and JAH_VERSAO = JAF_VERSAO "
cQuery += "   and JAH_CODIGO = JBE_CODCUR "
cQuery += "   and JBE_NUMRA  = JIE_NUMRA  "
cQuery += "   and JBE_CODCUR = JIG_CODCUR "
cQuery += "   and JBE_PERLET = JIG_PERLET "
cQuery += "   and JBE_HABILI = JIG_HABILI "
cQuery += "   and JIF_NUMTIT = ' ' "  
If JI7->(FieldPos("JI7_AGLUTI")) > 0 
	cQuery += " order by JIE_NUMRA, JIF_VENCTO, JIF_PARCEL,JI7_AGLUTI,JIF_CODSER  "
Else
	cQuery += " order by JIE_NUMRA, JIF_VENCTO, JIF_CODSER, JIF_PARCEL "
Endif



dbUseArea( .T., "TopConn", TCGenQry(,,ChangeQuery(cQuery)), cArqTrb, .F., .F. )
dbUseArea( .T., "TopConn", TCGenQry(,,ChangeQuery(cQuery)), cArqTrb2,.F., .F. )
TCSetField( cArqTrb, "JIF_VENCTO"	, "D" )
TCSetField( cArqTrb, "RECJIF"		, "N", 10 )
TCSetField( cArqTrb2, "JIF_VENCTO"	, "D" )
TCSetField( cArqTrb2, "RECJIF"		, "N", 10 )

while (cArqTrb)->( !eof() )
	nRegs++
	(cArqTrb)->( dbSkip() )
end
If nRegs == 0
	lReg = .F.
Endif

ProcRegua( nRegs )

(cArqTrb)->( dbGoTop() )
(cArqTrb2)->( dbGoTop() )

while (cArqTrb)->( !eof() .and. !lEnd )

	cClient	:= (cArqTrb)->JIE_CLIENT
	cLoja	:= (cArqTrb)->JIE_LOJA
	dVencto	:= (cArqTrb)->JIF_VENCTO
	cParcel	:= (cArqTrb)->JIF_PARCEL
	cPrefix := (cArqTrb)->JI7_PREFIX
	cNature	:= (cArqTrb)->JI7_NATURE
	nLaco++

	//alterado para gerar o numero da parcela (qdo MV1DUP=="1") conforme segue:
	//tamanho do campo = 1: gera parcela 1,2,3,4,5,6,7,8,9,A,B,C,...                        
	//tamanho do campo = 2: gera parcela 01,02,03,04,05,06,07,08,09,10,11,12...
	//tamanho do campo = 3: gera parcela 001,002,003,004,005,006,007,008,009,010,011,012...100          

	If nTamE1Parc > 1.and. cMV1DUP=="1"
		cParc := strzero(val(cParcel),nTamE1Parc)
	Else
		cParc := IF(val(cParcel)<10, Alltrim(Str(val(cParcel))), CHR(55+val(cParcel)))                           	
	EndIf     

	cParcel	:= cParc

	if Empty( cPrefix )
		cPrefix	:= "SER"
	elseif cPrefix == "MES" .and. Val(cParcel) == 1
		cPrefix	:= "MAT"
	endif        

	cNumRA	:= (cArqTrb)->JIE_NUMRA
	aParcs	:= {}
	nValTot	:= 0
	nVBolsa	:= 0
	cCodUni := (cArqTrb)->JAH_UNIDAD
	If nLaco == 1
		cNumRAAnt := (cArqTrb)->JIE_NUMRA
	EndIf
	
	If cNumRA <> cNumRAAnt	
		//mudou de aluno, limpa as variaveis do servico e forma pagto
		cServAnt	:= ""
		cFormAnt	:= ""
		cNumRAAnt 	:= cNumRA
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Function Perde Bolsa de Estudos, caso o Aluno pague o Titulo anterior em Atraso	   ³	
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ    		
	lPerde:= AcPdBolsa(cNumRA, (cArqTrb)->JIG_CODCUR, (cArqTrb)->JIE_CODPLA)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Busca o Banco, Agencia e Conta para o Boleto que sera gerado³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	if JF7->( FieldPos("JF7_BANCO") ) > 0
		JF7->( dbSetOrder(1) ) //Ordem: JF7_FILIAL+JF7_CODFOR+JF7_PARCEL+JF7_ITEMPA
		if JF7->( dbseek(xFilial("JF7")+(cArqTrb)->JIG_CODFOR+(cArqTrb)->JIF_PARCEL) ) .and. !Empty(JF7->JF7_BANCO) .and. !Empty(JF7->JF7_AGENCI) .and. !Empty(JF7->JF7_CONTA)
			cBanco	 := JF7->JF7_BANCO
			cAgencia := JF7->JF7_AGENCI
			cConta	 := JF7->JF7_CONTA
		else
   		    JF6->( dbSetOrder(1) ) //Ordem: JF6_FILIAL+JF6_CODFOR
			JF6->( dbseek(xFilial("JF6")+(cArqTrb)->JIG_CODFOR) )
			cBanco	 := JF6->JF6_BANCO
			cAgencia := JF6->JF6_AGENCI
			cConta	 := JF6->JF6_CONTA	
		endif
	endif

	JF6->( dbSetOrder(1) ) //Ordem: JF6_FILIAL+JF6_CODFOR
	JF6->( dbseek(xFilial("JF6")+(cArqTrb)->JIG_CODFOR) )
	lGeraMat:= (JF6->JF6_COBMAT == "1")

	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Aglutinando parcelas do mesmo cNumra+Vencimento 						 	   ³	
	//³ Tratamento dos Servicos que nao possuem Aglutincao de Parcelas, exemplo DEPENDENCIA³	
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ        
	while (cArqTrb2)->( !eof() .and. !lEnd .and. JIE_NUMRA+dtos(JIF_VENCTO)+JIE_CLIENT+JIE_LOJA == cNumra+dtos(dVencto)+cClient+cLoja)
		
		If JI7->(FieldPos("JI7_AGLUTI")) > 0 	
			If (cArqTrb2)->JI7_AGLUTI == '2' .and. (nValTot != 0 .or. (cArqTrb2)->JIG_CODSER == cServAnt .And. (cArqTrb2)->JIG_CODFOR == cFormAnt ) .AND. cParc == cParcAnt
				(cArqTrb2)->( dbSkip() )
				Loop			
			Endif
		Endif 
		cParcAnt := cParc
		// caso uma das parcelas a ser gerada seja de MAT,MES ou DEP, manter o prefixo em caso de aglutinação com outro serviço
		If !(cPrefix $ "MES/MAT/DEP") .and. (cArqTrb2)->JI7_PREFIX == "MES/DEP" 
			cPrefix	:= (cArqTrb2)->JI7_PREFIX
		elseif (cArqTrb2)->JI7_PREFIX == "MES" .and. Val(cParcel) == 1
			cPrefix	:= "MAT"
		ElseIf !(cPrefix $ "MES/MAT/DEP")
			cPrefix	:= (cArqTrb2)->JI7_PREFIX
		endif        	

        
		IncProc()    
		/* Verifica se o servico e do tipo disciplina ("002") ou dependencia ("003"). Se nao for, executa a soma normal */
		If nValTot == 0 .Or. !(((cArqTrb2)->JIG_CODSER == "002" .Or. (cArqTrb2)->JIG_CODSER == "003") .And. (cArqTrb2)->JIG_CODSER == cServAnt .And. (cArqTrb2)->JIG_CODFOR == cFormAnt)
			nValTot	+= (cArqTrb2)->JIF_VALOR
			cServAnt := (cArqTrb2)->JIG_CODSER
			cFormAnt := (cArqTrb2)->JIG_CODFOR
		EndIf
		If JIF->(FieldPos("JIF_VBOLSA")) > 0 .and. !lPerde
			nVBolsa += (cArqTrb2)->JIF_VBOLSA
		Endif
		aAdd( aParcs, (cArqTrb2)->( RECJIF ) )   
		cNRDOC := (cArqTrb2)->( JIG_CODCUR+JIG_PERLET )
		(cArqTrb2)->( dbSkip() )  
		If JI7->(FieldPos("JI7_AGLUTI")) > 0 	
			If (cArqTrb2)->JI7_AGLUTI == '2'
				Exit			
			Endif
		Endif     
		
	end
	
	
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Utilizando o Padrao do Sistema gerar o Numero do Titulo Normal. Caso contrario 	   ³	
	//³ buscar na JDI que faz o controle da numeracao por filial. 		             	   ³	
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ        
    If cBolInt == "0"
		cNumTit	:= GetSXENum("SE1", "E1_NUM")
		SE1->(dbSetOrder(1))	// Filial + Prefixo + Titulo + Parcela + Tipo
		while SE1->( dbSeek( xFilial("SE1")+cPrefix+cNumTit+PadR(cParcel,TamSX3("E1_PARCELA")[1])+"BOL" ) )
			ConfirmSx8()
			cNumTit	:= GetSXENum("SE1", "E1_NUM")
		end   
	Elseif cBolInt == "2" .or. cBolInt == "1"
		If JDI->(FieldPos("JDI_NUMBOL")) > 0
			JDI->(dbSetOrder(1))	// Filial + Local + Item
			While JDI->( !Eof()) .and. JDI->( dbSeek( xFilial("JDI")+cCodUni)) .and. !lNumLiv
		        cNumTit	:= If (Empty(JDI->JDI_NUMBOL),JDI->JDI_BOLINI, Soma1(JDI->JDI_NUMBOL))
		        SE1->(dbSetOrder(19))	// Filial + Titulo
		        While SE1->( dbSeek( xFilial("SE1")+cNumTit ) )
			        cNumTit  := Soma1(cNumTit) 
			        cItem	  := JDI->JDI_ITEM
			    End               
			    
		        If cNumTit >= JDI->JDI_BOLINI .and. cNumTit <= JDI->JDI_BOLFIM 
					lNumLiv := .T. 
				else
					cNumTit := ""
		        Endif
		
				JDI->( dbSkip() )
			End 
			lNumLiv := .F.
						
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Caso a Faixa de Numeracao de Boletos tenha se esgotado no cadastro de Locais uma   ³
			//³	Mensagem sera exibida ao usuario para que seja tomada uma acao.					   ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
			If Empty(cNumTit) 
				Aviso( STR0001, STR0002, {"Ok"} ) // Problema - "O sistema não encontrou Faixa de Numeração disponíveis para Geração de Títulos Financeiros. Contate o Adminsitrador do Sistema."
			    lReg := .F.
			    Exit
			Endif
			
		Endif
	Endif
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Soma a quantidade de Dias preenchida no paramentro para que seja formada a nova    ³
	//³	Data de Vencimento a ser gerado no Titulo Financeiro.							   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    dVencto :=dVencto + nDiasVenc                                          
    
	// Gera o titulo  
	If (cPrefix == "MAT") .and. !lgeramat
	  cPrefix:= "MES"
	EndIf
	
		
	if nValTot > 0 .and. !lEnd 
		RecLock("SE1",.T.)
		SE1->E1_FILIAL	:= xFilial("SE1")
		SE1->E1_PREFIXO	:= cPrefix
		SE1->E1_NUM		:= cNumTit
		SE1->E1_PARCELA	:= cParcel
		SE1->E1_TIPO	:= "BOL"
		SE1->E1_CLIENTE	:= cClient
		SE1->E1_LOJA	:= cLoja
	    SE1->E1_NATUREZ	:= cNature
		SE1->E1_NOMCLI	:= Posicione("SA1",1,xFilial("SA1")+cClient+cLoja, "A1_NOME")
		SE1->E1_EMISSAO	:= Min( dDataBase, dVencto )
		SE1->E1_VENCTO	:= dVencto
		SE1->E1_VENCREA	:= DataValida( SE1->E1_VENCTO, .T. )
		SE1->E1_EMIS1	:= SE1->E1_EMISSAO
		SE1->E1_VENCORI	:= SE1->E1_VENCTO
		SE1->E1_NUMRA	:= cNumRA
		SE1->E1_NRDOC	:= cNRDOC
		SE1->E1_MOEDA	:= 1
		SE1->E1_OCORREN	:= '01'
		SE1->E1_STATUS	:= 'A'
		SE1->E1_ORIGEM	:= 'ACAA681'
		SE1->E1_FLUXO	:= 'S'
		SE1->E1_SITUACA	:= '0'
		SE1->E1_MULTNAT	:= "2"
		
		cVLBXMAT := ''
		cBXAUT	 := ''
		JC4->(dbSetOrder(1))
		JC5->(dbSetOrder(1))
		JC5->(dbSeek(xFilial("JC5")+cNumRA))
		WHILE JC5->JC5_FILIAL == xFilial("JC5") .and. JC5->JC5_NUMRA == cNumRA .and. ! JC5->(Eof())
			If Empty(JC5->JC5_CURSO) .or. JC5->JC5_CURSO == (cArqTrb)->( JIG_CODCUR)							
				//	Se a bolsa de 100% ainda for valida ou nao houver validade informada, realiza o desconto
				IF (JC5->JC5_DTVAL1 <= SE1->E1_VENCTO .and. JC5->JC5_DTVAL2 >= SE1->E1_VENCTO) .Or. (Empty(JC5->JC5_DTVAL1) .And. Empty(JC5->JC5_DTVAL2))
					cVLBXMAT += JC5->JC5_MATR
					JC4->(dBSeek(xFilial("JC4")+JC5->JC5_TIPBOL))
					cBXAUT += JC4->JC4_BAIXA
				ENDIF
			ENDIF
			JC5->(dBSkip())
		ENDDO

		if nValTot == nVBolsa			// Se o valor da bolsa e o mesmo que o valor do titulo == bolsa de 100% faz a baixa automatica
 			SE1->E1_HIST	:= STR0014
			SE1->E1_VALOR	:= nValTot
			SE1->E1_VLMULTA := (nMV_ACMULTA / 100) * nValTot
			SE1->E1_VALJUR  := (nMV_TXPER / 100) * nValTot
			SE1->E1_VLCRUZ	:= nValTot    
			if SE1->E1_PREFIXO == "MAT" // verifica se e matricula
				if (Empty(Alltrim(cVLBXMAT)) .Or. "1" $ cVLBXMAT)  //Permite gerar matricula com valor da bolsa
					SE1->E1_VLBOLSA := nVBolsa
				endif
			else
				SE1->E1_VLBOLSA := nVBolsa
			endif
		else
			SE1->E1_PORTADO := cBanco
			SE1->E1_AGEDEP	:= cAgencia
			SE1->E1_CONTA	:= cConta
			SE1->E1_VALOR	:= nValTot
			SE1->E1_VLMULTA := (nMV_ACMULTA / 100) * nValTot  
			SE1->E1_VALJUR  := (nMV_TXPER / 100) * nValTot
			SE1->E1_SALDO	:= nValTot
			SE1->E1_VLCRUZ	:= nValTot    
			if SE1->E1_PREFIXO == "MAT" // verifica se e matricula
				if (Empty(Alltrim(cVLBXMAT)) .Or. "1" $ cVLBXMAT)  //Permite gerar matricula com valor da bolsa
					SE1->E1_VLBOLSA := nVBolsa
				endif
			else
				SE1->E1_VLBOLSA := nVBolsa
			endif
		endif
        //Grava a SE1 e Fecha 
		SE1->(msUnlock())		
		
		if nValTot == nVBolsa .or. ( "1" $ cBXAUT .AND. nValTot == nVBolsa )
	    	aValTitulo := {0,0,0}
	    	aBaixa := {"DAC", "", "", "", SE1->E1_EMISSAO, SE1->E1_EMISSAO, "BAIXA REF - "+ SE1->E1_HIST,SE1->E1_VALOR,0,0,0,0}
	    	if lA681BXAU //Verifica se existe o Ponto de Entrada A681BXAU
				//Este ponto de entrada pode ser utilizado para alterar os parametros que serao passados na funcao de Baixa Automatica (FaBaixaCR)
				//como por exemplo, a data de baixa.
				//Eh passado como parametro o array que contem os parametros. Deve ser retorna um array com os parametros para baixa automatica
				aBaixa := ExecBlock("A681BXAU",.F.,.F., aBaixa)
	   		endif
			cTitulo    := FaBaixaCR(aValTitulo,aBaixa,.F.,.F.,.F.)
			FA070Aca()
		endif
		
	endif              
	
	JIF->( dbSetOrder(1) )
	for i := 1 to len( aParcs )
		JIF->( dbGoTo( aParcs[i] ) )
		RecLock("JIF",.F.)
		JIF->JIF_PRFTIT	:= SE1->E1_PREFIXO
		JIF->JIF_NUMTIT	:= SE1->E1_NUM
		JIF->JIF_PARTIT	:= SE1->E1_PARCELA//cParcel
		JIF->JIF_TIPTIT	:= SE1->E1_TIPO
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Altera a Data de Vencimento de acordo com a Data de Vencimento gravado na SE1. 	   ³	
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		JIF->JIF_VENCTO	:= dVencto   		
		JIF->( msUnlock() )
	next i
	
	If lAC681GRV //Verifica se existe o Ponto de Entrada AC681GRV 
		//Este ponto de entrada pode ser utilizado para gravar informacoes adicionais no titulo gerado.
		//No momento da chamada deste PE o titulo está posicionado e precisa apenas ser bloqueado para alteração.
		ExecBlock("AC681GRV",.F.,.F.)
	EndIf
		
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Grava o Numero do Boleto Corrente para ser gerado o proximo numero.           	   ³	
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If cBolInt == "0"
		ConfirmSx8()     
	Elseif cBolInt == "2"  
		If JDI->(FieldPos("JDI_NUMBOL")) > 0
			JDI->(dbSetOrder(1))	// Filial + Local + Item
			If JDI->( dbSeek( xFilial("JDI")+cCodUni+cItem))
				RecLock("JDI",.F.)
				JDI->JDI_NUMBOL := cNumTit                       
				JDI->( msUnlock() )
			Endif
		Endif
	Endif               
	(cArqTrb)->(dbSkip())
end

(cArqTrb)->( dbCloseArea() )
(cArqTrb2)->( dbCloseArea() )
dbSelectArea("JA2")

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³ AjustaSX1 º Autor ³ Rafael Rodrigues  º Data ³ 11/28/2005  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Cria perguntas                                             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ ACAA681                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AjustaSX1( cPerg )

Local aPerg  := {}
Local nInd   := 0
Local nLen   := 0
Local nTam   := 0

Aadd(aPerg,{"01","Curso de ?"				,"C",06,0,"G","","","","","","","JAF"})
Aadd(aPerg,{"02","Curso ate ?"				,"C",06,0,"G","","","","","","","JAF"})
Aadd(aPerg,{"03","Ano letivo ?"				,"C",04,0,"G","","","","","","",""})
Aadd(aPerg,{"04","Periodo do ano ?"			,"C",02,0,"G","","","","","","",""})
Aadd(aPerg,{"05","Area de ?"				,"C",06,0,"G","","","","","","","JAG"})
Aadd(aPerg,{"06","Area ate ?"				,"C",06,0,"G","","","","","","","JAG"})
Aadd(aPerg,{"07","Periodo letivo de ?"		,"C",02,0,"G","","","","","","",""})
Aadd(aPerg,{"08","Periodo letivo ate ?"		,"C",02,0,"G","","","","","","",""})
Aadd(aPerg,{"09","Habilitação de ?"			,"C",06,0,"G","","","","","","","JDK"})
Aadd(aPerg,{"10","Habilitação ate ?"		,"C",06,0,"G","","","","","","","JDK"})
Aadd(aPerg,{"11","Turma de ?"				,"C",03,0,"G","","","","","","",""})
Aadd(aPerg,{"12","Turma ate ?"				,"C",03,0,"G","","","","","","",""})
Aadd(aPerg,{"13","Unidade de ?"				,"C",06,0,"G","","","","","","","JA3"})
Aadd(aPerg,{"14","Unidade ate ?"			,"C",06,0,"G","","","","","","","JA3"})
Aadd(aPerg,{"15","Turno de ?"				,"C",03,0,"G","","","","","","","F5"})
Aadd(aPerg,{"16","Turno ate ?"				,"C",03,0,"G","","","","","","","F5"})
Aadd(aPerg,{"17","Vencimento de ? "			,"D",08,0,"G","","","","","","",""})
Aadd(aPerg,{"18","Vencimento ate ?"			,"D",08,0,"G","","","","","","",""})
Aadd(aPerg,{"19","Aluno de ? "				,"C",15,0,"G","","","","","","","JA2"})
Aadd(aPerg,{"20","Aluno ate ?"				,"C",15,0,"G","","","","","","","JA2"})
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Incluso os dois novos parametros para filtro e manipulacao da Data de Vencimento.  ³	
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Aadd(aPerg,{"21","Nr. Dias Vencto. ?"		,"N",02,0,"C","","","","","","",""})
Aadd(aPerg,{"22","Parcela que será gerada ?","N",02,0,"C","","","","","","",""})

nLen := Len( aPerg )            

SX1->( dbSetOrder(1) )          
nTam:=Len(SX1->X1_GRUPO)                  
for nInd := 1 To nLen        
	if SX1->( ! dbSeek( Padr(cPerg,nTam) + aPerg[nInd,1], .F. ) )
		RecLock( "SX1", .T. )
		SX1->X1_GRUPO	:= cPerg
		SX1->X1_ORDEM	:= aPerg[nInd,1]
		SX1->X1_PERGUNT	:= aPerg[nInd,2]
		SX1->X1_VARIAVL	:= "mv_ch" + if( Val(aPerg[nInd,1])< 10, Str(Val(aPerg[nInd,1]),1), Lower(chr(55+Val(aPerg[nInd,1]))) )
		SX1->X1_TIPO	:= aPerg[nInd,3]
		SX1->X1_TAMANHO	:= aPerg[nInd,4]
		SX1->X1_DECIMAL	:= aPerg[nInd,5]
		SX1->X1_GSC		:= aPerg[nInd,6]
		SX1->X1_VAR01	:= "mv_par" + aPerg[nInd,1]
		SX1->X1_DEF01	:= aPerg[nInd,7]
		SX1->X1_CNT01	:= aPerg[nInd,8]
		SX1->X1_DEF02	:= aPerg[nInd,9]
		SX1->X1_DEF03	:= aPerg[nInd,10]
		SX1->X1_DEF04	:= aPerg[nInd,11]
		SX1->X1_DEF05	:= aPerg[nInd,12]
		SX1->X1_F3		:= aPerg[nInd,13]
		SX1->( msUnlock() )
	endif
next nInd

Return
