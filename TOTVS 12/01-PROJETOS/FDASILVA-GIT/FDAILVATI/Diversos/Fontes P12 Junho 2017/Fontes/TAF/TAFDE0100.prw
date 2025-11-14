#Include 'Protheus.ch'

Function TAFDE0100(aWizard)

Local cTxtSys  	:= CriaTrab( , .F. ) + ".TXT"
Local nHandle   	:= MsFCreate( cTxtSys )
Local cREG 		:= "0100"
Local cCodUf		:= ""
Local cStrTxt 	:= ""

//Variaveis da tabela C1E
Local cEmailC1E	:= ""
Local cNomeC1E	:= space(64)
Local cDddC1E		:= space(4)
Local cfoneC1E	:= space(8)

//Variaveis da tabela C2J
Local cNomC2J		:= space(64)
Local cDddC2J		:= space(4)
Local cFoneC2J	:= space(8)

Local aTel			:= {}
Local cTipReg		:= ''
Local cRegAnt		:= ''

Begin Sequence

	cStrTxt := "0100"														//Tipo 									- Valor Fixo: 0001
	cStrTxt += "000000000000001"										//Número Seqüencial da Declaração 		- Valor Fixo: 0001
	cStrTxt += Substr(SM0->M0_INSC,1,8)								//Inscrição Estadual						- M0_INSC ( SIGAMAT )
	cStrTxt += Substr(aWizard[2][1],1,4)								//Ano de Referência (Wizard)			- Formato: AAAA (Ex.: 2009)
	cStrTxt += If(aWizard[2][2] == '0 - Não', "N", "S")				//Declaração Retificadora (Wizard)		- S = Sim; N = Não  
	
	//Regimes em que o Contribuinte esteve enquadrado durante o Ano-Base - T39: A = Ambos; N = Normal, Estimativa e Outros; S = Simples Nacional
	//cTipReg := POSICIONE("T39",2,xFilial("T39") + Substr(aWizard[2][1],1,4),"T39_TIPREG")
	
	cRegAnt := ''
	DbSelectArea("T39")
	DbSetOrder(2)
	If DbSeek(xFilial("T39") + Substr(aWizard[2][1],1,4))
		While !EOF() .AND. Substr(aWizard[2][1],1,4) == T39->T39_ANOREF .AND. xFilial("T39") == T39->T39_filial 
			cTipReg := T39_TIPREG
			If cRegAnt == '' 
				cRegAnt := T39_TIPREG 
			ElseIf cRegAnt != cTipReg
				cTipReg := '00'
				Exit
			EndIf
			DbSkip()
		EndDo
	
		If cTipReg == '01'
			cStrTxt += "N"		//N = Normal, Estimativa e Outros
		elseif cTipReg == '08'
			cStrTxt += "S"		// S = Simples Nacional
		else  
			cStrTxt += "A"		//A=Ambos
		endif
	EndIf
	
	
	//Tipo de Pessoa		-	J = Jurídica, F = Física(Vide Regra)
	if len(AllTrim(SM0->M0_CGC)) == 11
		cStrTxt += "F"	//Física
	else
		cStrTxt += "J"	//Jurídica
	Endif 
	
	cStrTxt += SM0->M0_CGC															//CNPJ/CPF do Contribuinte			- M0_CGC
	cStrTxt += SM0->M0_NOME															//Razão Social do Contribuinte		- M0_NOME
	
	//Leitura para buscar os campos relacionados a tabelas C1E
	DbSelectArea("C1E")
	DbSetOrder(3)
	If DbSeek(xFilial("C1E")+SM0->M0_CODFIL+"1")
		cEmailC1E	:= C1E_EMAIL
		cNomeC1E	:= C1E_NOMCNT + Space(4)
		cDddC1E	:= C1E_DDDFON + Space(1)
		cFoneC1E	:= Substr(C1E_FONCNT, 1, 8)
	Endif

	cStrTxt := Left(cStrTxt,113) + space(24) + Substr(cEmailC1E, 1, 40)	//Correio Eletrônico do Contribuinte		- C1E_EMAIL

	//Buscar da tela SIGAMAT
	aTel := GetTel(SM0->M0_TEL)
	cStrTxt += PADR(cValtoChar(aTel[2]),4, " ")	//DDD do Contribuinte 					- (SIGAMAT)
	cStrTxt += PADR(cValtoChar(aTel[3]),8, " ")	//Fone do Contribuinte					- (SIGAMAT)
	
	aTel := GetTel(SM0->M0_FAX)
	cStrTxt += PADR(cValtoChar(aTel[2]),4, " ")	//DDD do FAX do Contribuinte			- (SIGAMAT)
	cStrTxt += PADR(cValtoChar(aTel[3]),8, " ")	//Fone do FAX do Contribuinte			- (SIGAMAT)

	cCodUf := POSICIONE("C09",1,xFilial("C09")+SM0->M0_ESTCOB,"C09_ID")
	
	//cStrTxt += POSICIONE("C07",1,xFilial("C07")+cCodUf+SM0->M0_CODMUN,"C07_MUNDRJ")	//Código da localidade do Contribuinte
	cStrTxt +=POSICIONE("T2D",2,xFilial("T2D")+ SM0->M0_CODMUN + "MUNRJ","T2D_CODMUN")  //Código da localidade do Contribuinte
	
	cStrTxt += cNomeC1E											//Nome do Representante Legal			- C1E_NOMCNT
	cStrTxt := Left(cStrTxt,249) + cDddC1E						//DDD do Representante Legal			- C1E_DDDFON
	cStrTxt := Left(cStrTxt,253) + cFoneC1E					//Telefone do Representante Legal		- C1E_FONCNT
	
	
	DbSelectArea("C2J")
	DbSetOrder(5)
	If DbSeek(xFilial("C2J")+aWizard[2][3])
		cNomC2J	:= Substr(C2J_NOME, 1, 64)  
		cDddC2J	:= C2J_DDD 
		cFoneC2J	:= Substr(C2J_FONE, 1, 8) 
	Endif
	
	cStrTxt := Left(cStrTxt,261) +	cNomC2J					//Nome do Contabilista		- C2J
	cStrTxt := Left(cStrTxt,325) +	cDddC2J					//DDD do Contabilista		- C2J
	cStrTxt := Left(cStrTxt,329) +	cFoneC2J					//Telefone do Contabilista	- C2J
	cStrTxt += If(aWizard[2][4] == '0 - Não', "N", "S")		//Declaração de baixa da inscrição													 (Wizard)		- S = Sim; N = Não
	cStrTxt += DtoS( aWizard[2][5] ) + '000000'				//Data de Encerramento das Atividades												 (Wizard)
	cStrTxt += If(aWizard[2][6] == '0 - Não', "N", "S")		//Estabelecimento Principal ou Único no Estado (Ficha "Receita Bruta Mensal") (Wizard)		- S = Sim; N = Não  
	cStrTxt += If(aWizard[2][7] == '0 - Não', "N", "S")		//Estabelecimento único em território nacional (Ficha "Receita Bruta Mensal") (Wizard)		- S = Sim; N = Não  
	cStrTxt += If(aWizard[2][8] == '0 - Não', "N", "S")		//Estabelecimento sem receita  no ano-base (Ficha "Receita Bruta Mensal")		 (Wizard)		- S = Sim; N = Não  
	cStrTxt += If(aWizard[2][9] == '0 - Não', "N", "S")		//Empresa sem receita no ano-base (Ficha "Receita Bruta Mensal")				 (Wizard)		- S = Sim; N = Não  
	cStrTxt := Left(cStrTxt,356) + "00002"						//Número da linha				- Número da linha

 	cStrTxt += CRLF 
	
	WrtStrTxt( nHandle, cStrTxt )
	
	GerTxtDERJ( nHandle, cTxtSys, cReg )
	
	Recover
	
	lFound := .F.
	
End Sequence

Return

