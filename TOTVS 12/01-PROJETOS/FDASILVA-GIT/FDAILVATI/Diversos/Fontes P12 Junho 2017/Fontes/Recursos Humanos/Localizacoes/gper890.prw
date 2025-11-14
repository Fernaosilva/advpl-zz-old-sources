#INCLUDE "PROTHEUS.ch"
#INCLUDE "GPER890.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออัอออออออัอออออออออออออออออออออออออออออออออัออออออัออออออออออปฑฑ
ฑฑบPrograma  ณ GPER890  ณAutor  ณErika Kanamori                   ณ Data ณ26/02/10  บฑฑ
ฑฑวฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤถฑฑ
ฑฑบDesc.     ณ Gera planilla AFP para localizacao Peru.                             บฑฑ
ฑฑวฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤถฑฑ
ฑฑบUso       ณ Generico                                                             บฑฑ
ฑฑวฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤถฑฑ
ฑฑบ                ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.                บฑฑ
ฑฑฬออออออออออออออออุอออออออออุออออออออออออออออุอออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบProgramador     ณ Data    ณFNC/PLANO       ณ  Motivo da Alteracao                บฑฑ
ฑฑฬออออออออออออออออุอออออออออุออออออออออออออออุอออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบAlceu P.        ณ03/08/11 ณ00000017236/2011ณAjuste para passar a data e a        บฑฑ
ฑฑบ                ณ         ณ                ณcondi็ใo no mes de competencia.      บฑฑ
ฑฑบClaudinei Soaresณ16/11/11 ณ00000028920/2011ณAjuste para nใo considerar entidade  บฑฑ
ฑฑบ                ณ         ณChamado:TDZGOH  ณpensional p๚blica.                   บฑฑ
ฑฑบLeandro Dr.     ณ02/03/12 ณ          TEOUJOณAjuste no tamanho do pergunte filial บฑฑ
ฑฑณ                ณ         ณ                ณ                                     ณฑฑ
ฑฑณJonathan Glez   ณ07/05/15 ณ      PCREQ-4256ณ Se elimina funcion AjustaSx1 Cual   ณฑฑ
ฑฑณ                ณ         ณ                ณ realiza la modificacion a diccio-   ณฑฑ
ฑฑณ                ณ         ณ                ณ nario de datos(SX1) por motivo de   ณฑฑ
ฑฑณ                ณ         ณ                ณ adecuacion nuevaestructura de SXs   ณฑฑ
ฑฑณ                ณ         ณ                ณ para V12                            ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Function GPER890()
Local nOpca
Local aSays			:= {}, aButtons:= { } //<== arrays locais de preferencia

Private cCadastro 	:= OemToAnsi(STR0001) //"Ajuste de Parametros"
Private nSavRec  	:= RECNO()
Private cProcessos	:= ""

nOpca := 0

AADD(aSays,OemToAnsi(STR0002) )  //"Rotina para gera็ใo de arquivo magn้tico AFP"
AADD(aSays,OemToAnsi(STR0003) )  //"O sistema irแ gerar o arquivo de acordo com os parโmetros informados."

AADD(aButtons, { 5,.T.,{|| Pergunte("GPR890",.T. ) } } )
AADD(aButtons, { 1,.T.,{|| If( GPE890Gera(), FechaBatch(), ) }} )
AADD(aButtons, { 2,.T.,{|o| FechaBatch() }} )

FormBatch( cCadastro, aSays, aButtons )

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuncao    ณGPE890GeraบAutor  ณErika Kanamori      บ Data ณ  26/02/2010 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Carrega parametros e cria arquivo texto escolhido pelo     บฑฑ
ฑฑบ          ณ usuario.                                                   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP7                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function GPE890Gera()
/*
ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
ณ Variaveis utilizadas para parametros                         ณ
ณ mv_par01        //  Processo?						           ณ
ณ mv_par02        //  Competencia(MMAAAA)?			           |
ณ mv_par03        //  Filial De?                               ณ
ณ mv_par04        //  Filial Ate?                              ณ
ณ mv_par05        //  Matricula De?                            ณ
ณ mv_par06        //  Matricula Ate?                           ณ
ณ mv_par07        //  Arquivo de Saida?                        ณ
ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
*/
cProcesso 	:= mv_par01
cCompeten 	:= mv_par02
cFilialDe 	:= mv_par03
cFilialAte	:= mv_par04
cMatDe	  	:= mv_par05
cMatAte   	:= mv_par06

Private nHdl    := fCreate(mv_par07)


If nHdl == -1
    MsgAlert(STR0004+mv_par07+STR0005,STR0006) //"O arquivo de nome "###" nao pode ser executado! Verifique os parametros."###"Atencao!"
    Return .F.
Endif

//Inicializa a regua de processamento
Processa({|| GPE890Proc() },STR0007)           //"Processando..."

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuncao    |GPE890ProcบAutor  ณErika Kanamori      บ Data ณ  26/02/2010 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Funcao de geraco do arquivo                                บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP7                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function GPE890Proc()

Local cMes  := ""
Local cAno  := ""
Local cFilialAnt:= ""
Local cAfasComPago := ""
Local cAfasSemPago := ""
Local cLinha:= ""
Local cCodAFP:= ""
Local nAux:= 1
Local nSequencia := 1
Local nAporPrev:= 0
Local nAporNaoPrev:= 0
Local nAporteAFP:= 0
Local nRemAssegur:= 0
Local aVerbasFunc:= {}
Local aPerFechado := {}

Private dDtMov := CTOD("//")
Private cTpMov := ""

cMes:= Substr(cCompeten, 1, 2)
cAno:= Substr(cCompeten, 3, 4)

//carrega periodos do mes selecionado
fRetPerComp( cMes, cAno, xFilial("RCH"), cProcesso, , , @aPerFechado )

If !(len(aPerFechado) < 1 )
	aSort(aPerFechado,,,{|x,y| x[2] < y[2] })

	dbSelectArea('SRA') //Fucionario
	ProcRegua(SRA->(RecCount()))
	dbSetOrder(RetOrder("SRA", "RA_FILIAL+RA_MAT"))
	dbSeek(cFilialDe+cMatDe,.T.)
	While SRA->(!Eof()) .And. SRA->RA_FILIAL + SRA->RA_MAT <= cFilialAte + cMatAte

		If AnoMes(SRA->RA_ADMISSA) > (cAno+cMes) .Or. SRA->RA_PROCES <> cProcesso
			SRA->(DbSkip())
			Loop
		Endif
		If !Empty(SRA->RA_DEMISSA) .And. AnoMes(SRA->RA_DEMISSA) < (cAno+cMes)
			SRA->(DbSkip())
			Loop
		Endif

		IncProc(STR0007 + space(1) + SRA->RA_MAT)

        NPOS := FPOSTAB("S004", SRA->RA_CODAFP, "=", 04 )
        IF ( NPOS > 0 )
           IF FTABELA("S004", NPOS, 6) == "S"
              SRA->(DbSkip())
              Loop
           EndIf
        EndIF

       	If SRA->RA_FILIAL <> cFilialAnt
			dbSelectArea("RCM")
			dbSetOrder(RetOrder("RCM", "RCM_FILIAL+RCM_TIPO"))
			While ("RCM")->(!Eof())
				If ("RCM")->RCM_TIPOAF == "1"
					cAfasSemPago+= ("RCM")->RCM_PD + "/"
				Elseif ("RCM")->RCM_TIPOAF == "2"
					cAfasComPago+= ("RCM")->RCM_PD + "/"
				Endif
				("RCM")->(dbSkip())
			End

			cFilialAnt:= SRA->RA_FILIAL
		Endif

		//Zera variaveis para cada funcionario
		nAporPrev	:= 0
		nAporNaoPrev:= 0
		nAporteAFP	:= 0
		nRemAssegur	:= 0
		cCodAFP		:= ""
		cTpMov  	:= ""
		dDtMov  	:= CTOD("//")

		fRetTpMov( cAfasComPago, cAfasSemPago, cAno, cMes )

		aVerbasFunc:= fBuscaAcmPer( , , , , , aPerFechado[1,1], aPerFechado[len(aPerFechado),1], , , , .T. )
		If !(len(aVerbasFunc) < 1)
			For nAux:= 1 to len(aVerbasFunc) Step 1
				Do Case
					Case aVerbasFunc[nAux,1] == fGetCodFol("0859")//AFP
						nAporteAFP  += aVerbasFunc[nAux,3]
					Case aVerbasFunc[nAux,1] == fGetCodFol("1145")//Aporte - Primas
						nAporteAFP  += aVerbasFunc[nAux,3]
					Case aVerbasFunc[nAux,1] == fGetCodFol("1146")//Aporte - Comisssao
						nAporteAFP  += aVerbasFunc[nAux,3]
					Case aVerbasFunc[nAux,1] == fGetCodFol("1147")//Base Aporte - Primas
						nRemAssegur += aVerbasFunc[nAux,3]
					Case aVerbasFunc[nAux,1] == fGetCodFol("1153")//Aporte Voluntario com Fim Provisional
						nAporPrev   += aVerbasFunc[nAux,3]
					Case aVerbasFunc[nAux,1] == fGetCodFol("1154")//Aporte Voluntario sem Fim Provisional
					    nAporNaoPrev+= aVerbasFunc[nAux,3]
				EndCase
			End
		Endif

		nPos := fPosTab("S004", SRA->RA_CODAFP, "==", 04)
		If nPos > 0
			cCodAFP:= fTabela("S004", nPos, 07, )
		Endif

		cLinha := ""
	    cLinha+= StrZero( nSequencia, 5 )
		cLinha+= Padl(("SRA")->RA_CUSPP, 12)
		cLinha+= Padl(("SRA")->RA_RG, 10)
		cLinha+= Padl(("SRA")->RA_PRISOBR, 20)
		cLinha+= Padl(("SRA")->RA_SECSOBR, 20)
		cLinha+= Padl(("SRA")->RA_PRINOME, 20)
		cLinha+= Padl(cTpMov, 1)
		If !Empty(cTpMov)
		  	cLinha+= StrZero(Day(dDtMov),2)
			cLinha+= "/"
			cLinha+= StrZero(Month(dDtMov),2)
			cLinha+= "/"
			cLinha+= StrZero(Year(dDtMov),4)
		Else
			cLinha+= Space(10)
		EndIf
		cLinha+= Padl(Transform(nRemAssegur, "999999.99"), 9)
		cLinha+= Padl(Transform(nAporPrev, "999999.99"), 9)
		cLinha+= Padl(Transform(nAporNaoPrev, "999999.99"), 9)
		cLinha+= Padl(Transform(nAporteAFP, "999999.99"), 9)
		cLinha+= Space(1)
		cLinha+= Padl(cCodAFP, 2)
		cLinha += CRLF


	    If fWrite(nHdl,cLinha,Len(cLinha)) != Len(cLinha) //Testa por erros durante a gravacao da linha montada.
	        If !MsgAlert(STR0008,STR0006) //"Ocorreu um erro na gravacao do arquivo. Continua?"###"Atencao!"
	        Endif
	    Endif

	    nSequencia ++

		SRA->(DbSkip())

	End

Else
	MsgAlert(STR0009,STR0006) //"Nao existe periodo fechado para a competencia informada"###"Atencao!"
Endif

fClose(nHdl)//Fechamento do objeto Dialog

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGPER890   บAutor  ณErika Kanamori      บ Data ณ  02/25/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRetorna tipo de movimento do funcionario para a planilla AFPบฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function fRetTpMov( cAfasComPago, cAfasSemPago, cAno, cMes )

Local dDataC1 := Ctod("")
Local dDataC2 := Ctod("")
Local aArea	  := GetArea()

If AnoMes(SRA->RA_ADMISSA) == (cAno+cMes) .And. !Empty(SRA->RA_CODAFP)
	cTpMov:= "1"
	dDtMov:= SRA->RA_ADMISSA
EndIf

If !Empty(SRA->RA_DEMISSA) .And. AnoMes(SRA->RA_DEMISSA) == (cAno+cMes)
	cTpMov:= "2"
	dDtMov:= SRA->RA_DEMISSA
Else
	//Busca data mais atual para data do AFP dentro do periodo selecionado
	dbSelectArea("SR9")
	SR9->(dbSetOrder(RetOrder("SR9", "R9_FILIAL+R9_MAT+R9_CAMPO+DTOS(R9_DATA)")))
	If SR9->(dbSeek(xFilial("SRA")+SRA->RA_MAT+"RA_CODAFP ",.T.))
		dDataC1 := SR9->R9_DATA
		While !Eof() .And. SR9->R9_FILIAL+SR9->R9_MAT+SR9->R9_CAMPO == xFilial("SRA")+SRA->RA_MAT+"RA_CODAFP "
			If AnoMes(SR9->R9_DATA) == (cAno+cMes)
			    cTpMov	:= "1"
				dDataC2 := SR9->R9_DATA
				If dDataC2 > dDataC1
					dDtMov := dDataC2
				Endif
		   		dDataC1 := dDataC2
			Endif
			SR9->( dbSkip() )
		End
	Endif
Endif

If Empty(cTpMov)
	dbSelectArea("SR8")
	dbSetOrder(RetOrder("SR8", "R8_FILIAL+R8_MAT+DTOS(R8_DATAINI)+R8_TIPO"))
	If dbSeek(xFilial("SRA")+("SRA")->RA_MAT,.T.)
		While !Eof() .And. SR8->R8_FILIAL+SR8->R8_MAT == xFilial("SRA")+SRA->RA_MAT .And. Empty(cTpMov)
			If AnoMes(SR8->R8_DATAINI) == cAno+cMes
		    	dDtMov := SR8->R8_DATAINI
		    	Do Case
		    		Case SR8->R8_PD == fGetCodFol("0072")
		    			cTpMov:= "5"
			    	Case SR8->R8_PD $ cAfasComPago
		    			cTpMov:= "3"
		    		Case SR8->R8_PD $ cAfasSemPago
		    			cTpMov:= "4"
		    	EndCase
		    	If Empty(cTpMov)
		    		dDtMov := CTOD("//")
		    	EndIf
		 	Endif
	    	SR8->( dbSkip() )
		End
	Endif
Endif

RestArea(aArea)

Return
