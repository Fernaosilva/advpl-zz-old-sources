#INCLUDE "PROTHEUS.CH"
#INCLUDE "RPTDEF.CH"
#INCLUDE "FWPrintSetup.ch"     

#IFNDEF CRLF
#DEFINE CRLF ( chr(13)+chr(10) )
#ENDIF

#DEFINE Imp_Spool      	2
#DEFINE ALIGN_H_LEFT   	0
#DEFINE ALIGN_H_RIGHT  	1
#DEFINE ALIGN_H_CENTER 	2
#DEFINE ALIGN_V_CENTER 	0
#DEFINE ALIGN_V_TOP	   	1
#DEFINE ALIGN_V_BOTTON 	2

/*/{Protheus.doc} DAHOLP12
Recibo de Pagamento (Holerite) Modelo Gráfico em PDF
@author Murillo Romeu - contato@murillo.xyz
@since 19/05/2016
@version 1.0
/*/

User Function DAHOLP12()
	Local cString		:= "SRA"        // alias do arquivo principal (Base)
	Local aOrd   		:= {"Matricula","C. Custo","Nome","Chapa","C.Custo + Nome","Depto.","Depto. + Nome"}
	Local cDesc1 		:= "Emissao de Recibos de Pagamento - PDF"
	Local cDesc2 		:= "Será  impresso de acordo com os parametros solicitados pelo"
	Local cDesc3 		:= "Usuário"
	Local aDriver		:= ReadDriver(.T.)
	Local cIndCond
	Local cRotBlank		:= Space(GetSx3Cache( "RCH_ROTEIR", "X3_TAMANHO" ))
	Local Baseaux 		:= "S", cDemit := "N"
	Private cMes		:= ""
	Private cAno  	  	:= ""
	Private aReturn		:= {"Zebrado", 1,"Administração", 2, 2, 1, "",1 }
	Private nomeprog	:= "GPER030"
	Private nLastKey	:= 0
	Private cPerg		:= "GPER030"
	Private cSem_De		:= "  /  /    "
	Private cSem_Ate	:= "  /  /    "
	Private nAteLim , nBaseFgts , nFgts , nBaseIr , nBaseIrFe , nTipRel
	Private cCompac		:= aDriver[1]
	Private cNormal		:= aDriver[2]
	Private aLanca 		:= {}
	Private aProve 		:= {}
	Private aDesco 		:= {}
	Private aBases 		:= {}
	Private aInfo  		:= {}
	Private aCodFol		:= {}
	Private li     		:= _PROW()
	Private Titulo 		:= "Emissão de Recibos de Pagamentos - PDF"
	Private lRetCanc	:= .t.
	Private cIRefSem    := GetMv("MV_IREFSEM",,"S")
	Private aPerAberto	:= {}
	Private aPerFechado	:= {}
	Private cProcesso	:= "" // Armazena o processo selecionado na Pergunte GPR040 (mv_par01).
	Private cRoteiro	:= "" // Armazena o Roteiro selecionado na Pergunte GPR040 (mv_par02).
	Private cPeriodo	:= "" // Armazena o Periodo selecionado na Pergunte GPR040 (mv_par03).
	Private cRot		:= ""
	Private lDepSf		:= Iif(SRA->(FieldPos("RA_DEPSF"))>0,.T.,.F.)
	Private lFase4  	:= (cPaisLoc $ "ANG|ARG|COL|PTG|VEN")
	Private oPrint
	Private oArial08	:= TFont():New("Arial",08,08,,.F.,,,,.T.,.F.)//Normal
	Private oArial08N	:= TFont():New("Arial",08,08,,.T.,,,,.T.,.F.)//Negrito
	Private oArial10	:= TFont():New("Arial",10,10,,.F.,,,,.T.,.F.)//Normal
	Private oArial10N	:= TFont():New("Arial",10,10,,.T.,,,,.T.,.F.)//Negriot
	Private oPrinter	:= ""
	Private oFont1 		:= TFont():New( "Verdana", 07, 07, , .F., , , , .T., .F. )//Verbas
	Private oFont2 		:= TFont():New( "Verdana", 09, 09, , .F., , , , .T., .F. )//Cabeçalho e Rodapé
	Private oFont2N 	:= TFont():New( "Verdana", 09, 09, , .T., , , , .T., .F. )//Cabeçalho e Rodapé Negrito
	Private oFont3 		:= TFont():New( "Verdana", 12, 12, , .T., , , , .T., .F. )//Titulo Interno
	Private oFont4 		:= TFont():New( "Verdana", 14, 14, , .T., , , , .T., .F. )//Titulo Maior
	Private Semana
	Private cSemana

	//Define o numero da linha de impressão como 0
	SetPrc(0,0)

	//³ Envia controle para a funcao SETPRINT
	wnrel:="GPER030"            //Nome Default do relatorio em Disco

	wnrel:=SetPrint(cString,wnrel,cPerg,Titulo,cDesc1,cDesc2,cDesc3,.F.,aOrd)


	//Define a Ordem do Relatorio
	nOrdem := aReturn[8]

	//Verifica as perguntas selecionadas
	If !IsBlind()
		Pergunte(cPerg, .F.)
	EndIf

	//Carregando variaveis mv_par?? para Variaveis do Sistema.     ³
	cProcesso  := mv_par01 	//Processo
	cRoteiro   := mv_par02	//Emitir Recibos(Roteiro)
	cPeriodo   := mv_par03	//Periodo
	Semana     := mv_par04	//Numero da Semana
	cSemana    := Semana

	//Verificar se o sistema esta trabalhando com ou sem roteiro
	DbSelectArea( "RCH" )
	DbSetOrder( 4 )
	DbSeek(  xFilial( "RCH" ) + cProcesso + cRoteiro + cPeriodo + Semana, .F. )
	If Eof()
		DbSeek(  xFilial( "RCH" ) + cProcesso + cRotBlank + cPeriodo + Semana, .F. )
	Else
		cRotBlank := cRoteiro
	EndIf

	//Carregar os periodos abertos (aPerAberto) e/ou
	// os periodos fechados (aPerFechado), dependendo
	// do periodo (ou intervalo de periodos) selecionado
	RetPerAbertFech(cProcesso	,; // Processo selecionado na Pergunte.
	cRotBlank	,; // Roteiro selecionado na Pergunte.
	cPeriodo	,; // Periodo selecionado na Pergunte.
	Semana		,; // Numero de Pagamento selecionado na Pergunte.
	NIL			,; // Periodo Ate - Passar "NIL", pois neste relatorio eh escolhido apenas um periodo.
	NIL			,; // Numero de Pagamento Ate - Passar "NIL", pois neste relatorio eh escolhido apenas um numero de pagamento.
	@aPerAberto	,; // Retorna array com os Periodos e NrPagtos Abertos
	@aPerFechado ) // Retorna array com os Periodos e NrPagtos Fechados

	// Retorna o mes e o ano do periodo selecionado na pergunte.
	AnoMesPer(	cProcesso	,; // Processo selecionado na Pergunte.
	cRotBlank	,; // Roteiro selecionado na Pergunte.
	cPeriodo	,; // Periodo selecionado na Pergunte.
	@cMes		,; // Retorna o Mes do Processo + Roteiro + Periodo selecionado
	@cAno		,; // Retorna o Ano do Processo + Roteiro + Periodo selecionado
	Semana		 ) // Retorna a Semana do Processo + Roteiro + Periodo selecionado

	dDataRef   := CTOD("01/" + cMes + "/" + cAno)

	nTipRel    := 4			//Tipo de Recibo (Pre-Impressão/Zebrado/EMail/PDF)
	cFilDe     := mv_par06	//Filial De
	cFilAte    := mv_par07	//Filial Ate
	cCcDe      := mv_par08	//Centro de Custo De
	cCcAte     := mv_par09	//Centro de Custo Ate
	cMatDe     := mv_par10	//Matricula Des
	cMatAte    := mv_par11	//Matricula Ate
	cNomDe     := mv_par12	//Nome De
	cNomAte    := mv_par13	//Nome Ate
	ChapaDe    := mv_par14	//Chapa De
	ChapaAte   := mv_par15	//Chapa Ate
	Mensag1    := mv_par16	//Mensagem 1
	Mensag2    := mv_par17	//Mensagem 2
	Mensag3    := mv_par18	//Mensagem 3
	cSituacao  := mv_par19	//Situacoes a Imprimir
	cCategoria := mv_par20	//Categorias a Imprimir
	cBaseAux   := If(mv_par21 == 1,"S","N")	//Imprimir Bases
	cDeptoDe   := mv_par22	//Depto. De
	cDeptoAte  := mv_par23	//Depto. Ate

	limpArqPdf() //Limpar Recibos que por ventura ainda estejam no servidor

	cMesAnoRef := StrZero(Month(dDataRef),2) + StrZero(Year(dDataRef),4)

	//Inicializa Impressao
	If ! fInicia(cString,nTipRel)
		Return
	Endif

	DbSelectArea( "SRA" )
	RptStatus({|lEnd| R030Imp(@lEnd,wnRel,cString,cMesAnoRef,.f.)},Titulo)  // Chamada do Relatorio

Return(NIL)

/*/{Protheus.doc} R030Imp
Processamento Para emissao do Recibo
@author Murillo Romeu - contato@murillo.xyz
@since 19/05/2016
@version 1.0
/*/
Static Function R030Imp(lEnd,WnRel,cString,cMesAnoRef)
	Local aCodBenef   	:= {}
	Local aTInss	  	:= {}
	Local cAcessaSR1  	:= &("{ || " + ChkRH("GPER030","SR1","2") + "}")
	Local cAcessaSRA  	:= &("{ || " + ChkRH("GPER030","SRA","2") + "}")
	Local cAcessaSRC  	:= &("{ || " + ChkRH("GPER030","SRC","2") + "}")
	Local cAcessaSRD  	:= &("{ || " + ChkRH("GPER030","SRD","2") + "}")
	Local cNroHoras   	:= &("{ || If(aVerbasFunc[nReg,5] > 0 .And. cIRefSem == 'S', aVerbasFunc[nReg,5], aVerbasFunc[nReg,6]) }")
	Local nHoras      	:= 0
	Local nMes, nAno
	Local nX
	Local nReg		  	:= 0
	Local cPerAnt	  	:= ""
	Local cKey		  	:= ""
	Local cInicio	  	:= ""
	Local nBInssPA	  	:= 0 //Teto da base de INSS dos pro-labores/autonomos
	Local dDataLibRh
	Local cPerCorrente	:= ""
	Local cSemCorrente	:= ""
	Local cMesCorrente 	:= ""
	Local cAnoCorrente 	:= ""
	Local nDec
	Local nPosMsg1		:= 0
	Local nPosMsg2		:= 0
	Local nPosMsg3		:= 0
	Local cFilter	   	:= aReturn[7]

	Private tamanho   	:= "M"
	Private limite		:= 132
	Private cDtPago   	:= ""
	Private cTipoRot 	:= PosAlias("SRY", cRoteiro, SRA->RA_FILIAL, "RY_TIPO")
	Private aVerbasFunc := {}
	Private cRotBlank
	Private nHraExtra 	:= 0
	Private nPagoDom	:= 0

	Private cPict1		:= "@E 999,999,999.99"
	Private cPict2 		:= "@E 99,999,999.99"
	Private cPict3 		:= "@E 999,999.99"

	Private nSalario		:= 0

	//-Ordem 1 -> RCA_FILIAL+RCA_MNEMON
	If FPOSREG("RCA", 1, XFILIAL("RCA")+"RHDECIMAIS")
		nDec := Val(Alltrim(RCA->RCA_CONTEU))
	Else
		nDec := MsDecimais(1)
	EndIf

	If nDec = 0
		cPict1	:=	"@E 99,999,999,999"
		cPict2 	:=	"@E 9,999,999,999"
		cPict3 	:=	"@E 99,999,999"
	Endif

	//Selecionando a Ordem de impressao escolhida no parametro.
	dbSelectArea( "SRA")

	If nOrdem == 1			//"Matricula"
		dbSetOrder(1)
	ElseIf nOrdem == 2		//"C.Custo"
		dbSetOrder(2)
	ElseIf nOrdem == 3		//"Nome"
		dbSetOrder(3)
	Elseif nOrdem == 4		//"Chapa"
		cArqNtx  := CriaTrab(NIL,.f.)
		cIndCond :="RA_Filial + RA_Chapa + RA_Mat"
		IndRegua("SRA",cArqNtx,cIndCond,,,"Selecionando Registros...")

	ElseIf nOrdem == 5		//"C.Custo + Nome"
		dbSetOrder(8)
	ElseIf nOrdem == 6		//"Depto"
		dbSetOrder(21)
	ElseIf nOrdem == 7		//"Depto. + Nome"
		dbSetOrder(22)
	Endif

	dbGoTop()

	//Selecionando o Primeiro Registro e montando Filtro.
	If nOrdem == 1
		cInicio := "SRA->RA_FILIAL + SRA->RA_MAT"
		dbSeek(cFilDe + cMatDe,.T.)
		cFim    := cFilAte + cMatAte
	ElseIf nOrdem == 2
		dbSeek(cFilDe + cCcDe + cMatDe,.T.)
		cInicio  := "SRA->RA_FILIAL + SRA->RA_CC + SRA->RA_MAT"
		cFim     := cFilAte + cCcAte + cMatAte
	ElseIf nOrdem == 3
		dbSeek(cFilDe + cNomDe + cMatDe,.T.)
		cInicio := "SRA->RA_FILIAL + SRA->RA_NOME + SRA->RA_MAT"
		cFim    := cFilAte + cNomAte + cMatAte
	ElseIf nOrdem == 4
		dbSeek(cFilDe + ChapaDe + cMatDe,.T.)
		cInicio := "SRA->RA_FILIAL + SRA->RA_CHAPA + SRA->RA_MAT"
		cFim    := cFilAte + ChapaAte + cMatAte
	ElseIf nOrdem == 5
		dbSeek(cFilDe + cCcDe + cNomDe,.T.)
		cInicio  := "SRA->RA_FILIAL + SRA->RA_CC + SRA->RA_NOME"
		cFim     := cFilAte + cCcAte + cNomAte
	ElseIf nOrdem == 6
		dbSeek(cFilDe + cDeptoDe + cMatDe,.T.)
		cInicio  := "SRA->RA_FILIAL + SRA->RA_DEPTO + SRA->RA_MAT"
		cFim     := cFilAte + cDeptoAte + cMatAte
	ElseIf nOrdem == 7
		dbSeek(cFilDe + cDeptoDe + cNomDe,.T.)
		cInicio  := "SRA->RA_FILIAL + SRA->RA_DEPTO + SRA->RA_NOME"
		cFim     := cFilAte + cDeptoAte + cNomAte
	Endif

	dbSelectArea("SRA")

	//Carrega Regua Processamento
	cAliasTMP := "QNRO"
	BeginSql alias cAliasTMP
	SELECT COUNT(*) as NROREG
	FROM %table:SRA% SRA
	WHERE      SRA.RA_FILIAL BETWEEN %exp:cFilDe%   AND %exp:cFilAte%
	AND SRA.RA_MAT    BETWEEN %exp:cMatDe%   AND %exp:cMatAte%
	AND SRA.RA_CC     BETWEEN %exp:cCCDe%    AND %exp:cCCAte%
	AND SRA.RA_DEPTO  BETWEEN %exp:cDeptoDe% AND %exp:cDeptoAte%
	AND SRA.%notDel%
	EndSql

	nRegProc := (cAliasTMP)->(NROREG)
	( cAliasTMP )->( dbCloseArea() )

	//Total de elementos da regua
	SetRegua(nRegProc)	

	dbSelectArea("SRA")

	TOTVENC:= TOTDESC:= FLAG:= CHAVE := 0

	Desc_Fil := Desc_End := DESC_CC:= DESC_FUNC:= ""
	Desc_Comp:= Desc_Est := Desc_Cid:= ""
	DESC_MSG1:= DESC_MSG2:= DESC_MSG3:= Space(01)
	cFilialAnt := Space(FwGetTamFilial)
	Vez        := 0
	OrdemZ     := 0

	While SRA->( !Eof() .And. &cInicio <= cFim )

		//Movimenta Regua Processamento
		IncRegua()  // Anda a regua

		If lEnd
			@Prow()+1,0 PSAY cCancel
			Exit
		Endif

		//Consiste Filtro da setprint
		If ! Empty(cFilter) .And. ! SRA->(&(cFilter))
			dbSelectArea("SRA")
			dbSkip()
			Loop
		EndIf

		//Consiste Parametrizacao do Intervalo de Impressao
		If (SRA->RA_CHAPA < ChapaDe)   .Or. (SRA->RA_CHAPa > ChapaAte) .Or. ;
		(FtAcento( SRA->RA_NOME )   < cNomDe) .Or. (FtAcento( SRA->RA_NOME ) > cNomAte)   .Or. ;
		(SRA->RA_MAT < cMatDe)     .Or. (SRA->RA_MAT > cMatAte)    .Or. ;
		(SRA->RA_CC < cCcDe)       .Or. (SRA->RA_CC > cCcAte)      .Or. ;
		(SRA->RA_DEPTO < cDeptoDe) .Or. (SRA->RA_DEPTO > cDeptoAte)

			SRA->(dbSkip(1))
			Loop
		EndIf


		aLanca:={}         // Zera Lancamentos
		aProve:={}         // Zera Lancamentos
		aDesco:={}         // Zera Lancamentos
		aBases:={}         // Zera Lancamentos
		nAteLim := nBaseFgts := nFgts := nBaseIr := nBaseIrFe := 0.00

		Ordem_rel := 1     // Ordem dos Recibos

		//Verifica Data Demissao
		cSitFunc := SRA->RA_SITFOLH
		dDtPesqAf:= CTOD("01/" + Left(cMesAnoRef,2) + "/" + Right(cMesAnoRef,4),"DDMMYY")
		If cSitFunc == "D" .And. (!Empty(SRA->RA_DEMISSA) .And. MesAno(SRA->RA_DEMISSA) > MesAno(dDtPesqAf))
			cSitFunc := " "
		Endif

		//Busca o Salario Base do Funcionario
		nSalario := fBuscaSal(dDataRef,,,.F.)

		If nSalario == 0
			nSalario := SRA->RA_SALARIO
			EndIf


		//Consiste situacao e categoria dos funcionarios
		If !( cSitFunc $ cSituacao ) .OR.  ! ( SRA->RA_CATFUNC $ cCategoria )
			SRA->(dbSkip())
			Loop
		Endif
		If cSitFunc $ "D" .And. Mesano(SRA->RA_DEMISSA) # Mesano(dDataRef)
			SRA->(dbSkip())
			Loop
		Endif

		//Consiste controle de acessos e filiais validas
		If !(SRA->RA_FILIAL $ fValidFil()) .Or. !Eval(cAcessaSRA)
			SRA->(dbSkip())
			Loop
		EndIf

		If SRA->RA_Filial # cFilialAnt
			If ! Fp_CodFol(@aCodFol,Sra->Ra_Filial) .Or. ! fInfo(@aInfo,Sra->Ra_Filial)
				Return Nil
			Endif
			Desc_Fil := aInfo[3]
			Desc_End := aInfo[4]	// Dados da Filial
			Desc_CGC := aInfo[8]
			DESC_MSG1:= DESC_MSG2:= DESC_MSG3:= Space(01)
			Desc_Est := Substr(fDesc("SX5","12"+aInfo[6],"X5DESCRI()"),1,12)
			Desc_Comp:= aInfo[14]// Complemento Cobranca
			Desc_Cid := aInfo[5]
			End_Compl:= aInfo[4] + " " + aInfo[13] + " " + aInfo[05] + " " +;
			aInfo[06] + " " + aInfo[07]//endereço + bairro + cidade + estado + cep
			Desc_EndC:= End_Compl
			// MENSAGENS
			If !Empty(MENSAG1)
				nPosMsg1		:= fPosTab("S036",Alltrim(MENSAG1), "==", 4)
				If nPosMsg1 > 0
					DESC_MSG1	:= fTabela("S036",nPosMsg1,5)
				EndIf
			Endif

			nPosMsg2		:= fPosTab("S036",Alltrim(MENSAG2), "==", 4)
			If nPosMsg2 > 0
				DESC_MSG2	:= fTabela("S036",nPosMsg2,5)
			EndIf

			nPosMsg3		:= fPosTab("S036",Alltrim(MENSAG3), "==", 4)
			If nPosMsg3 > 0
				DESC_MSG3	:= fTabela("S036",nPosMsg3,5)
			EndIf

			dbSelectArea("SRA")
			cFilialAnt := SRA->RA_FILIAL
		Endif

		Totvenc := Totdesc := 0

		//Carrega tabela de INSS para utilizacao nos pro-labores/autonomos
		If !cPaisLoc $ "CHI|PAR" .AND. !lFase4
			Car_inss(@aTInss,MesAno(dDataRef))
		EndIf

		If Len(aTinss) > 0
			nBInssPA := aTinss[Len(aTinss),1]
		EndIf

		//Retorna as verbas do funcionario, de acordo com os periodos selecionados
		aVerbasFunc	:= RetornaVerbasFunc(	SRA->RA_FILIAL					,; // Filial do funcionario corrente
		SRA->RA_MAT	  					,; // Matricula do funcionario corrente
		NIL								,; //
		cRoteiro	  					,; // Roteiro selecionado na pergunte
		NIL			  					,; // Array com as verbas que deverão ser listadas. Se NIL retorna todas as verbas.
		aPerAberto	  					,; // Array com os Periodos e Numero de pagamento abertos
		aPerFechado	 	 				 ) // Array com os Periodos e Numero de pagamento fechados

		If cRoteiro <> "EXT"
			For nReg := 1 to Len(aVerbasFunc)
				If (Len(aPerAberto) > 0 .AND. !Eval(cAcessaSRC)) .OR. (Len(aPerFechado) > 0 .AND. !Eval(cAcessaSRD)) .Or.;
				( aVerbasFunc[nReg,7] <= 0 )
					dbSkip()
					Loop
				EndIf

				If cPaisLoc $ "ANG*PER" .AND. cBaseAux = "N"
					if PosSrv( aVerbasFunc[nReg,3] , SRA->RA_FILIAL , "RV_TIPOCOD" ) $ "34"
						dbSkip()
						Loop
					Endif
				Endif

				If PosSrv( aVerbasFunc[nReg,3] , SRA->RA_FILIAL , "RV_TIPOCOD" ) == "1"
					If cPaisLoc == "PAR" .and. Eval(cNroHoras) = 30
						LocGHabRea(Ctod("01/"+SubStr(DTOC(dDataRef),4)), Ctod(StrZero(F_ULTDIA(dDataRef),2)+"/"+Strzero(Month(dDataRef),2)+"/"+right(str(Year(dDataRef)),2),"ddmmyy"),@nHoras)
					Else
						nHoras := aVerbasFunc[nReg,6]	//-Eval(cNroHoras)
					Endif
					fSomaPdRec("P",aVerbasFunc[nReg,3],nHoras,aVerbasFunc[nReg,7])
					TOTVENC += aVerbasFunc[nReg,7]

					If cPaisLoc == "BOL"       //soma Horas Extras para localizacao Bolivia
						If PosSrv(aVerbasFunc[nReg,3], SRA->RA_FILIAL, "RV_HE") == "S"
							nHraExtra:= nHraExtra + aVerbasFunc[nReg,6]
						Endif
						//Soma a verba de Horas Trabalhadas no Domingo id 0779

						If (aVerbasFunc[nReg,3] == aCodFol[779,1])
							nPagoDom:= nPagoDom + aVerbasFunc[nReg,6]
						Endif
					Endif

				Elseif SRV->RV_TIPOCOD == "2"
					fSomaPdRec("D",aVerbasFunc[nReg,3],aVerbasFunc[nReg,6],aVerbasFunc[nReg,7])
					TOTDESC += aVerbasFunc[nReg,7]
				Elseif SRV->RV_TIPOCOD $ "3/4"
					//No Paraguai imprimir somente o valor liquido
					If cPaisLoc <> "PAR" .Or. (aVerbasFunc[nReg,3] == aCodFol[047,1])
						fSomaPdRec("B",aVerbasFunc[nReg,3],aVerbasFunc[nReg,6],aVerbasFunc[nReg,7])
					Endif
				Endif

				If (aVerbasFunc[nReg,3] $ aCodFol[10,1]+'*'+aCodFol[15,1]+'*'+aCodFol[27,1])
					nBaseIr += aVerbasFunc[nReg,7]
				ElseIf (aVerbasFunc[nReg,3] $ aCodFol[13,1]+'*'+aCodFol[19,1])
					nAteLim += aVerbasFunc[nReg,7]
				Elseif (aVerbasFunc[nReg,3] $ aCodFol[108,1]+'*'+aCodFol[17,1])
					nBaseFgts += aVerbasFunc[nReg,7]
				Elseif (aVerbasFunc[nReg,3] $ aCodFol[109,1]+'*'+aCodFol[18,1])
					nFgts += aVerbasFunc[nReg,7]
				Elseif (aVerbasFunc[nReg,3] == aCodFol[16,1])
					nBaseIrFe += aVerbasFunc[nReg,7]
				Endif
			Next nReg

		Elseif cRoteiro == "EXT"
			dbSelectArea("SR1")
			dbSetOrder(1)
			If dbSeek( SRA->RA_FILIAL + SRA->RA_MAT )
				While !Eof() .And. SRA->RA_FILIAL + SRA->RA_MAT ==	SR1->R1_FILIAL + SR1->R1_MAT
					If Semana # "99"
						If SR1->R1_SEMANA # Semana
							dbSkip()
							Loop
						Endif
					Endif
					If !Eval(cAcessaSR1)
						dbSkip()
						Loop
					EndIf
					If PosSrv( SR1->R1_PD , SRA->RA_FILIAL , "RV_TIPOCOD" ) == "1"
						fSomaPdRec("P",SR1->R1_PD,SR1->R1_HORAS,SR1->R1_VALOR)
						TOTVENC = TOTVENC + SR1->R1_VALOR
					Elseif SRV->RV_TIPOCOD == "2"
						fSomaPdRec("D",SR1->R1_PD,SR1->R1_HORAS,SR1->R1_VALOR)
						TOTDESC = TOTDESC + SR1->R1_VALOR
					Elseif SRV->RV_TIPOCOD $ "3/4"
						fSomaPdRec("B",SR1->R1_PD,SR1->R1_HORAS,SR1->R1_VALOR)
					Endif
					dbskip()
				Enddo
			Endif
		Endif

		If cPaisLoc == "ARG"
			dbSelectArea("SRD")
			If dbSeek(SRA->RA_FILIAL + SRA->RA_MAT + cProcesso + cRoteiro + cPerAnt)
				cDtPago := dtoc(SRD->RD_DATPGT)
			Endif
		Endif
		dbSelectArea("SRA")

		If TOTVENC = 0 .And. TOTDESC = 0
			dbSkip()
			Loop
		Endif

		If Vez == 0 .And. cTipoRot == "1"	//--> Verifica se for FOLHA.
			PerSemana() // Carrega Datas referentes a Semana.
		EndIf

		fImprPDF()
		ASize(AProve,0)
		ASize(ADesco,0)
		ASize(aBases,0)

		dbSelectArea("SRA")
		SRA->( dbSkip() )
		TOTDESC := TOTVENC := 0

	EndDo


	IF ( Type( "oPrinter" ) == "O" )
		oPrinter:EndPage()          
		//oPrinter:Preview()    
		oPrinter:Print()
		FreeObj(oPrinter)
		oPrinter := Nil
	Else
		MSGALERT( "Não foram localizados demonstrativos de pagamentos disponíveis para esta consulta.","Atenção!")
	EndIf



	//Termino do relatorio
	dbSelectArea("SRC")
	dbSetOrder(1)          // Retorno a ordem 1
	dbSelectArea("SRD")
	dbSetOrder(1)          // Retorno a ordem 1
	dbSelectArea("SRA")
	SET FILTER TO
	RetIndex("SRA")

	If !(Type("cArqNtx") == "U")
		fErase(cArqNtx + OrdBagExt())
	Endif

	Set Device To Screen

	SeTPgEject(.F.)
	nlin:= 0

	MS_FLUSH()


Return()

/*/{Protheus.doc} PerSemana
Pesquisa datas referentes a semana.
@author Administrator
@since 19/05/2016
/*/
Static Function PerSemana() 
	Local aAreaRCF	:= RCF->(GetArea())
	Local cChaveSem	:= ""

	dbSelectArea( "RCF" )
	dbSetOrder(1)

	If !Empty(Semana)
		// Turno do funcionario
		cChaveSem := StrZero(Year(dDataRef),4)+StrZero(Month(dDataRef),2)+SRA->RA_TNOTRAB

		If !dbSeek(xFilial("RCF") + cChaveSem + Semana, .T. )
			cChaveSem := StrZero(Year(dDataRef),4)+StrZero(Month(dDataRef),2)+"@@@"
			If !dbSeek(xFilial("RCF") + cChaveSem + Semana  )
				HELP( " ",1,"GPCALEND",  )	// "Nao existe calendario cadastrado para a competencia,  Turno ou semana."
				Return(NIL)
			Endif
		Endif
		cSem_De  := DtoC(RCF->RCF_DTINI,'DDMMYY')
		cSem_Ate := DtoC(RCF->RCF_DTFIM,'DDMMYY')
	EndIf

	RestArea(aAreaRCF)

Return Nil

/*/{Protheus.doc} fSomaPdRec
Somar as Verbas no Array
@author Murillo Romeu - contato@murillo.xyz
@since 19/05/2016
@example
fSomaPdRec(Tipo,Verba,Horas,Valor)
/*/
Static Function fSomaPdRec(cTipo,cPd,nHoras,nValor)

	Local Desc_paga

	Static lAglutPd // Sera utilizada em todas as chamadas da funcao fSomaPdRec()

	If lAglutPd == Nil
		lAglutPd := ( GetMv("MV_AGLUTPD",,"1") == "1" ) // 1-Aglutina verbas   2-Nao Aglutina
	EndIf

	Desc_paga := DescPd(cPd,Sra->Ra_Filial)  // mostra como pagto

	If cTipo # 'B'
		//--Array para Recibo Pre-Impresso
		nPos := Ascan(aLanca,{ |X| X[2] = cPd })
		If nPos == 0 .Or. !lAglutPd
			Aadd(aLanca,{cTipo,cPd,Desc_Paga,nHoras,nValor})
		Else
			aLanca[nPos,4] += nHoras
			aLanca[nPos,5] += nValor
		Endif
	Endif

	//--Array para o Recibo Pre-Impresso
	If cTipo = 'P'
		cArray := "aProve"
	Elseif cTipo = 'D'
		cArray := "aDesco"
	Elseif cTipo = 'B'
		cArray := "aBases"
	Endif

	nPos := Ascan(&cArray,{ |X| X[1] = cPd })
	If nPos == 0 .Or. !lAglutPd
		Aadd(&cArray,{cPd+" "+Desc_Paga,nHoras,nValor })
	Else
		&cArray[nPos,2] += nHoras
		&cArray[nPos,3] += nValor
	Endif
Return

/*/{Protheus.doc} fInicia
Inicializa parametros para impressao  
@author Murillo Romeu - contato@murillo.xyz
@since 19/05/2016
/*/
Static Function  fInicia(cString,nTipoRel)

	If LastKey() = 27 .Or. nLastKey = 27
		Return  .F.
	Endif

	If nTipoRel == 1 .OR. nTipoRel == 2
		SetDefault(aReturn,cString)
	Endif

	If LastKey() = 27 .OR. nLastKey = 27
		Return .F.
	Endif

Return .T.

/*/{Protheus.doc} fImprPDF
IMRESSAO DO RECIBO EM PDF 
@author Murillo Romeu - contato@murillo.xyz
@since 19/05/2016
@version 1.0
/*/
Static Function fImprPDF()
	Local nConta 	:= 0
	Local cPath		:= ""
	Local cFile		:= ""
	Local cIdentUni	:= ""
	Private nSegVia	:= 430
	Private nItens	:= 20	

	//Gerar o PDF na Tela
	If Empty(oPrinter)
		oPrinter	:= FWMSPrinter():New("GPER030"  ,6,.F.,cPath,.T.,,,,,.F.)    
		oPrinter:lViewPDF 	:= .T.
	EndIf
                                
	oPrinter:lServer := .T.
	oPrinter:SetResolution(75)
	oPrinter:SetPortrait()
	oPrinter:SetPaperSize(DMPAPER_A4)
	oPrinter:SetMargin(60,60,60,60)
	oPrinter:nDevice := IMP_PDF

	oPrinter:StartPage()

	If li >= 60
		li := 0
	Endif
	
	//Cabeçalho
	fCabPDF(oPrinter)
	//Corpo
	fLancPDF(oPrinter, nConta)
	oPrinter:EndPage()

Return Nil

/*/{Protheus.doc} fCabPDF
IMRESSAO Cabecalho em PDF  
@author Murillo Romeu - contato@murillo.xyz
@since 19/05/2016
/*/
Static Function fCabPDF(oPrinter)
	Local cCodFunc	:= ""		//-- Codigo da Funcao do funcionario
	Local cDescFunc	:= ""		//-- Descricao da Funcao do Funcionario
	Local cDescCC	:= ""		//-- Descricao do Centro de Custo
	Local nLi		:= 0

	//Carrega Funcao do Funcion. de acordo com a Dt Referencia
	fBuscaFunc(dDataRef, @cCodFunc, @cDescFunc   )

	oPrinter:Line(nLi+nSegVia+2,-100,nLi+nSegVia+2,620,,"-4")

	nLi += 10
	oPrinter:Box(  nLi, 004, nLi+20, 585, "-4" )					// Caixa da linha
	oPrinter:Box(  nLi+nSegVia, 004, nLi+20+nSegVia, 585, "-4" )	// Caixa da linha
	nLi += 10
	oPrinter:SayAlign(nLi-8,004,"R E C I B O    D E    P A G A M E N T O  ",oFont4,585,005,,2,1)
	oPrinter:SayAlign(nLi-8+nSegVia,004,"R E C I B O    D E    P A G A M E N T O  ",oFont4,585,005,,2,1)
	nLi += 10
	oPrinter:Box(  nLi+5, 004, nLi+55, 585, "-4" )							// Caixa da linha
	oPrinter:Box(  nLi+5+nSegVia, 004, nLi+55+nSegVia, 585, "-4" )			// Caixa da linha
	nLi += 20
	oPrinter:Say(nLi,004,Space(3)+"Empresa   : " +  DESC_Fil,oFont2N)
	oPrinter:Say(nLi+nSegVia,004,Space(3)+"Empresa   : " +  DESC_Fil,oFont2N)

	oPrinter:Say(nLi,450,"CNPJ: " + Desc_CGC,oFont2N)
	oPrinter:Say(nLi+nSegVia,450,"CNPJ: " + Desc_CGC,oFont2N)

	nLi += 10
	cDescCC := DescCc(SRA->RA_CC,SRA->RA_FILIAL)
	
	oPrinter:Say(nLi, 004,Space(3)+"C. Custo  : " + AllTrim(SRA->RA_CC) + " - " + cDescCC,oFont2N)
	oPrinter:Say(nLi+nSegVia, 004,Space(3)+"C. Custo  : " + AllTrim(SRA->RA_CC) + " - " + cDescCC,oFont2N)

	//Adicionado HT Cabos - 08/12/2016
	oPrinter:Say(nLi, 240,"Salario Base  : " + cValToChar(TRANSFORM(SRA->RA_SALARIO,cPict3)),oFont2N)
	oPrinter:Say(nLi+nSegVia, 240,"Salario Base  : " + cValToChar(TRANSFORM(SRA->RA_SALARIO,cPict3)),oFont2N)

	If !Empty(Semana) .And. Semana # "99" .And.  Upper(SRA->RA_TIPOPGT) == "S"
		oPrinter:Say(nLi, 450+nSegVia,"Sem.: " + Semana + " (" + cSem_De + " a " + cSem_Ate + ")",oFont2N)
	Else
		oPrinter:Say(nLi, 450,MesExtenso(MONTH(dDataRef))+"/"+STR(YEAR(dDataRef),4),oFont2N)
		oPrinter:Say(nLi+nSegVia, 450,MesExtenso(MONTH(dDataRef))+"/"+STR(YEAR(dDataRef),4),oFont2N)
	EndIf

	nLi += 10
	oPrinter:Say(nLi,004,Space(3)+"Registro  : " + AllTrim(SRA->RA_MAT) + "      " + "Nome: " + AllTrim(SRA->RA_NOME),oFont2N)
	oPrinter:Say(nLi+nSegVia,004,Space(3)+"Registro  : " + AllTrim(SRA->RA_MAT) + "      " + "Nome: " + AllTrim(SRA->RA_NOME),oFont2N)
	oPrinter:Say(nLi,450,"Local: " + SRA->RA_FILIAL,oFont2N)
	oPrinter:Say(nLi+nSegVia,450,"Local: " + SRA->RA_FILIAL,oFont2N)

	nLi += 10
	oPrinter:Say(nLi,004,Space(3)+"Função    : "+AllTrim(cCodFunc)+" - "+AllTrim(cDescFunc),oFont2N)
	oPrinter:Say(nLi+nSegVia,004,Space(3)+"Função    : "+AllTrim(cCodFunc)+" - "+AllTrim(cDescFunc),oFont2N)
	If !Empty(SRA->RA_DEPTO)
		oPrinter:Say(nLi,240,"Depto.: " + AllTrim(SRA->RA_DEPTO) + " - " + fDesc('SQB',SRA->RA_DEPTO,'QB_DESCRIC'),oFont2N)
		oPrinter:Say(nLi+nSegVia,240,"Depto.: " + AllTrim(SRA->RA_DEPTO) + " - " + fDesc('SQB',SRA->RA_DEPTO,'QB_DESCRIC'),oFont2N)
	EndIf
	ORDEMZ ++
	oPrinter:Say(nLi,450,"Ordem: "+StrZero(ORDEMZ,4),oFont2N)
	oPrinter:Say(nLi+nSegVia,450,"Ordem: "+StrZero(ORDEMZ,4),oFont2N)
	nLi += 10
	oPrinter:Box(  nLi, 004, nLi+23, 585, "-4" )							// Caixa da linha
	oPrinter:Box(  nLi+nSegVia, 004, nLi+23+nSegVia, 585, "-4" )			// Caixa da linha
	nLi += 15
	oPrinter:Say(nLi,004,"  P R O V E N T O S",oFont3)
	oPrinter:Say(nLi+nSegVia,004,"  P R O V E N T O S",oFont3)
	oPrinter:Say(nLi,195,"  D E S C O N T O S",oFont3)
	oPrinter:Say(nLi+nSegVia,195,"  D E S C O N T O S",oFont3)
	If cBaseAux = "S"
		oPrinter:Say(nLi,390,"  B A S E S",oFont3)
		oPrinter:Say(nLi+nSegVia,390,"  B A S E S",oFont3)
	EndIf
	nLi += 05
Return Nil

/*/{Protheus.doc} fLancPDF
Impressao das Verbas (Lancamentos) PDF
@author Murillo Romeu - contato@murillo.xyz
@since 19/05/2016
/*/
Static Function fLancPDF(oPrinter, nConta)   // Impressao dos Lancamentos

	Local nTermina	:= 0
	Local nCont		:= 0
	Local nCont1	:= 0
	Local nValidos	:= 0
	Local aPos		:= {}
	Local nSpace	:= 0
	Local cMsgAniv	:= ""
	Local nPosFCab	:= 114 //Posição final do cabeçalho fCabPDF()
	Local nLi		:= nPosFCab

	If ( Ascan(aProve , {|aProve| aProve[3] >= 1000000} ) > 0 )
		cPict3 := "@E 9999,999.99" // Variavel private criada na funcao R030Imp
		aPos := {004,006,193,195,388,390,585}
		nSpace := 1
	Else
		cPict3 := "@E 999,999.99"
		aPos := {004,006,195,197,390,392,585}
	EndIf

	nTermina := Max(Max(LEN(aProve),LEN(aDesco)),LEN(aBases))

	oPrinter:Box(  nLi+5, aPos[1], nLi+(nItens*10), aPos[7], "-4" )
	oPrinter:Box(  nLi+5+nSegVia, aPos[1], nLi+(nItens*10)+nSegVia, aPos[7], "-4" )
	oPrinter:Box(  nLi+5, aPos[3], nLi+(nItens*10), aPos[5], "-4" )
	oPrinter:Box(  nLi+5+nSegVia, aPos[3], nLi+(nItens*10)+nSegVia, aPos[5], "-4" )

	For nCont := 1 To nTermina

		//Quebrar pagina
		// somente imprime CONTINUA e quebra o recibo em dois se houver mais verbas a serem impressas
		If nValidos == nItens .and. nTermina > nValidos
			nLi += 20
			oPrinter:Box(  nLi+5, aPos[1], nLi+40, aPos[7], "-4" )
			oPrinter:Box(  nLi+5+nSegVia, aPos[1], nLi+40+nSegVia, aPos[7], "-4" )
			nLi += 20
			oPrinter:SayAlign(nLi-5,aPos[1],"CONTINUA !!!",oFont3,aPos[7],005, /**/, ALIGN_H_CENTER, ALIGN_V_CENTER ) // "CONTINUA !!!"
			oPrinter:SayAlign(nLi-5+nSegVia,aPos[1],"CONTINUA !!!",oFont3,aPos[7],005, /**/, ALIGN_H_CENTER, ALIGN_V_CENTER ) // "CONTINUA !!!"
			nLi += 20

			oPrinter:EndPage()
			oPrinter:StartPage()

			fCabPDF(oPrinter)

			nValidos := 0

			If nLi >= 614
				nLi := nPosFCab   //Posição final do cabeçalho fCabPDF()
			Endif

			oPrinter:Box(  nLi+5, aPos[1], nLi+(nItens*10), aPos[7], "-4" )
			oPrinter:Box(  nLi+5+nSegVia, aPos[1], nLi+(nItens*10)+nSegVia, aPos[7], "-4" )
			oPrinter:Box(  nLi+5, aPos[3], nLi+(nItens*10), aPos[5], "-4" )
			oPrinter:Box(  nLi+5+nSegVia, aPos[3], nLi+(nItens*10)+nSegVia, aPos[5], "-4" )

		EndIf

		nLi += 10
		//Imprime Proventos
		If nCont <= LEN(aProve)
			oPrinter:SayAlign(nLi,aPos[2],aProve[nCont,1],oFont1,195,005,,ALIGN_H_LEFT)
			oPrinter:SayAlign(nLi+nSegVia,aPos[2],aProve[nCont,1],oFont1,195,005,,ALIGN_H_LEFT)
			oPrinter:SayAlign(nLi,aPos[2],TRANSFORM(aProve[nCont,2],'999.99'),oFont1,130,005,,ALIGN_H_RIGHT)
			oPrinter:SayAlign(nLi+nSegVia,aPos[2],TRANSFORM(aProve[nCont,2],'999.99'),oFont1,130,005,,ALIGN_H_RIGHT)
			oPrinter:SayAlign(nLi,aPos[2],TRANSFORM(aProve[nCont,3] , cPict3 ),oFont1,187,005,,ALIGN_H_RIGHT)
			oPrinter:SayAlign(nLi+nSegVia,aPos[2],TRANSFORM(aProve[nCont,3] , cPict3 ),oFont1,187,005,,ALIGN_H_RIGHT)
		EndIf
		//Imprime Descontos
		If nCont <= LEN(aDesco)
			oPrinter:SayAlign(nLi,aPos[4],aDesco[nCont,1],oFont1,390,005,,ALIGN_H_LEFT)
			oPrinter:SayAlign(nLi+nSegVia,aPos[4],aDesco[nCont,1],oFont1,390,005,,ALIGN_H_LEFT)
			oPrinter:SayAlign(nLi,aPos[4],TRANSFORM(aDesco[nCont,2],'999.99'),oFont1,130,005,,ALIGN_H_RIGHT)
			oPrinter:SayAlign(nLi+nSegVia,aPos[4],TRANSFORM(aDesco[nCont,2],'999.99'),oFont1,130,005,,ALIGN_H_RIGHT)
			oPrinter:SayAlign(nLi,aPos[4],TRANSFORM(aDesco[nCont,3] , cPict3 ),oFont1,192,005,,ALIGN_H_RIGHT)
			oPrinter:SayAlign(nLi+nSegVia,aPos[4],TRANSFORM(aDesco[nCont,3] , cPict3 ),oFont1,192,005,,ALIGN_H_RIGHT)
		EndIf
		//Imprime Base
		If nCont <= LEN(aBases)
			If cBaseAux = "S"
				oPrinter:SayAlign(nLi,aPos[6],aBases[nCont,1],oFont1,390,005,,ALIGN_H_LEFT)
				oPrinter:SayAlign(nLi+nSegVia,aPos[6],aBases[nCont,1],oFont1,390,005,,ALIGN_H_LEFT)
				oPrinter:SayAlign(nLi,aPos[6],TRANSFORM(aBases[nCont,2],'999.99'),oFont1,130,005,,ALIGN_H_RIGHT)
				oPrinter:SayAlign(nLi+nSegVia,aPos[6],TRANSFORM(aBases[nCont,2],'999.99'),oFont1,130,005,,ALIGN_H_RIGHT)
				oPrinter:SayAlign(nLi,aPos[6],TRANSFORM(aBases[nCont,3] , cPict3 ),oFont1,192,005,,ALIGN_H_RIGHT)
				oPrinter:SayAlign(nLi+nSegVia,aPos[6],TRANSFORM(aBases[nCont,3] , cPict3 ),oFont1,192,005,,ALIGN_H_RIGHT)
			EndIf
		EndIf
		//---- Soma 1 nos nValidos e Linha
		nValidos ++
	Next nCont

	//Quando o total de verbas não atinge o total máximo, seta nlin para começar o cabeçalho.
	nLi	+= (nItens - nValidos) * 10

	oPrinter:Box(  nLi+5, aPos[1], nLi+65, aPos[3], "-4" )
	oPrinter:Box(  nLi+5+nSegVia, aPos[1], nLi+65+nSegVia, aPos[3], "-4" )

	oPrinter:SayAlign(nLi+8,005,Space(2)+DESC_MSG1,oFont1,196,005,,0,1)
	oPrinter:SayAlign(nLi+8+nSegVia,005,Space(2)+DESC_MSG1,oFont1,196,005,,0,1)
	oPrinter:SayAlign(nLi+23,005,Space(2)+DESC_MSG2,oFont1,196,005,,0,1)
	oPrinter:SayAlign(nLi+23+nSegVia,005,Space(2)+DESC_MSG2,oFont1,196,005,,0,1)
	oPrinter:SayAlign(nLi+38,005,Space(2)+DESC_MSG3,oFont1,196,005,,0,1)
	oPrinter:SayAlign(nLi+38+nSegVia,005,Space(2)+DESC_MSG3,oFont1,196,005,,0,1)

	cMsgAniv := " 	                                     "
	IF MONTH(dDataRef) = MONTH(SRA->RA_NASC)
		cMsgAniv := Space(2)+"F E L I Z   A N I V E R S A R I O  ! ! !"
	ENDIF

	oPrinter:SayAlign(nLi+53,005,Space(2)+cMsgAniv,oFont1,196,005, , 0, 1 )
	oPrinter:SayAlign(nLi+53+nSegVia,005,Space(2)+cMsgAniv,oFont1,196,005, , 0, 1 )

	oPrinter:Box(  nLi+5, aPos[3], nLi+25, aPos[5], "-4" )
	oPrinter:Box(  nLi+5+nSegVia, aPos[3], nLi+25+nSegVia, aPos[5], "-4" )
	oPrinter:Box(  nLi+5, aPos[5], nLi+25, aPos[7], "-4" )
	oPrinter:Box(  nLi+5+nSegVia, aPos[5], nLi+25+nSegVia, aPos[7], "-4" )
	nLi += 20

	oPrinter:SayAlign(nLi-10,aPos[4],Space(2)+UPPER("TOTAL BRUTO"),oFont2N,196,005,,0,1)
	oPrinter:SayAlign(nLi-10+nSegVia,aPos[4],Space(2)+UPPER("TOTAL BRUTO"),oFont2N,196,005,,0,1)
	oPrinter:SayAlign(nLi-10,aPos[6],Space(2)+UPPER("TOTAL DESCONTOS"),oFont2N,196,005,,0,1)
	oPrinter:SayAlign(nLi-10+nSegVia,aPos[6],Space(2)+UPPER("TOTAL DESCONTOS"),oFont2N,196,005,,0,1)
	oPrinter:SayAlign(nLi-10,aPos[4],TRANSFORM( TOTVENC , cPict3 )+ Space(2),oFont2,196,005,,1,1)
	oPrinter:SayAlign(nLi-10+nSegVia,aPos[4],TRANSFORM( TOTVENC , cPict3 )+ Space(2),oFont2,196,005,,1,1)
	oPrinter:SayAlign(nLi-10,aPos[6],TRANSFORM(TOTDESC , cPict3)+ Space(2),oFont2,196,005,,1,1)
	oPrinter:SayAlign(nLi-10+nSegVia,aPos[6],TRANSFORM(TOTDESC , cPict3)+ Space(2),oFont2,196,005,,1,1)

	oPrinter:Box(  nLi+5, aPos[3], nLi+25, aPos[5], "-4" )
	oPrinter:Box(  nLi+5+nSegVia, aPos[3], nLi+25+nSegVia, aPos[5], "-4" )
	oPrinter:Box(  nLi+5, aPos[5], nLi+25, aPos[7], "-4" )
	oPrinter:Box(  nLi+5+nSegVia, aPos[5], nLi+25+nSegVia, aPos[7], "-4" )
	nLi += 20

	oPrinter:SayAlign(nLi-10,aPos[4],Space(2)+"Crédito:"+ Space(2) + AllTrim(SRA->RA_BCDEPSAL)+" - " + SubStr(DescBco(SRA->RA_BCDEPSAL,SRA->RA_FILIAL),1,25),oFont2,196,005,,0,1)
	oPrinter:SayAlign(nLi-10+nSegVia,aPos[4],Space(2)+"Crédito:"+ Space(2) + AllTrim(SRA->RA_BCDEPSAL)+" - " + SubStr(DescBco(SRA->RA_BCDEPSAL,SRA->RA_FILIAL),1,25),oFont2,196,005,,0,1)
	oPrinter:SayAlign(nLi-10,aPos[6],Space(2)+UPPER("Líquido a receber ")+":",oFont2N,196,005,,0,1)
	oPrinter:SayAlign(nLi-10+nSegVia,aPos[6],Space(2)+UPPER("Líquido a receber ")+":",oFont2N,196,005,,0,1)
	oPrinter:SayAlign(nLi-10,aPos[6],TRANSFORM((TOTVENC-TOTDESC) , cPict3 )+ Space(2),oFont2,196,005,,1,1)
	oPrinter:SayAlign(nLi-10+nSegVia,aPos[6],TRANSFORM((TOTVENC-TOTDESC) , cPict3 )+ Space(2),oFont2,196,005,,1,1)

	oPrinter:Box(nLi+5,aPos[3],nLi+25, aPos[5], "-4")
	oPrinter:Box(nLi+5+nSegVia,aPos[3],nLi+25+nSegVia, aPos[5], "-4")
	oPrinter:Box(nLi+5,aPos[5],nLi+25, aPos[7], "-4")
	oPrinter:Box(nLi+5+nSegVia,aPos[5],nLi+25+nSegVia, aPos[7], "-4")
	nLi += 20

	oPrinter:SayAlign(nLi-10,aPos[4],Space(2)+UPPER("Conta:")+ Space(2)+SRA->RA_CTDEPSAL,oFont2,196,005,,0,1)
	oPrinter:SayAlign(nLi-10+nSegVia,aPos[4],Space(2)+UPPER("Conta:")+ Space(2)+SRA->RA_CTDEPSAL,oFont2,196,005,,0,1)

	oPrinter:Box(  nLi+5, aPos[1], nLi+50, aPos[7], "-4" )
	oPrinter:Box(  nLi+5+nSegVia, aPos[1], nLi+50+nSegVia, aPos[7], "-4" )
	nLi += 40
	oPrinter:SayAlign(nLi-15,005,Space(2)+"Recebi o valor acima em ___/___/___ ",oFont2N,585,005,,ALIGN_H_LEFT,1)
	oPrinter:SayAlign(nLi-15+nSegVia,005,Space(2)+"Recebi o valor acima em ___/___/___ ",oFont2N,585,005,,ALIGN_H_LEFT,1)
	oPrinter:Line(nLi-3,200,nLi-3,450,,"-4")
	oPrinter:Line(nLi-3+nSegVia,200,nLi-3+nSegVia,450,,"-4")

	oPrinter:EndPage()

	cPict3 := "@E 999,999.99"  // Restauro o valor original de cPict3, declarado na funcao R030Imp.
Return Nil


/*/{Protheus.doc} limpArqPdf
Limpar os arquivos PDF que são gerados pelo schedule
@author Murillo Romeu - contato@murillo.xyz
@since 19/05/2016
/*/
Static Function limpArqPdf()
	Local cPath	:= "\spool\" //GetSrvProfString ("ROOTPATH","")+"\spool\"
	AEVAL(DIRECTORY(cPath+"*RecPag.pdf"), { |aFile| FERASE(cPath+aFile[1]) })
Return