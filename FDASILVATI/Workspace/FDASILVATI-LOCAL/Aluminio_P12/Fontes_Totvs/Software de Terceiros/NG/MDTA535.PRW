#INCLUDE "MDTA535.ch"
#Include "Protheus.ch"

#Define _nVERSAO 7 //Versao do fonte
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ MDTA535  ³ Autor ³ Andre E. Perez Alvarez³ Data ³ 14/02/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Geracao da Programacao de Vacinacao                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAMDT                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/
Function MDTA535()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Armazena variaveis p/ devolucao (NGRIGHTCLICK) 						  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aNGBEGINPRM := NGBEGINPRM(_nVERSAO)

lSigaMdtPS := If( SuperGetMv("MV_MDTPS",.F.,"N") == "S", .t. , .f. )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Array contendo as Rotinas a executar do programa      ³
//³ ----------- Elementos contidos por dimensao ------------     ³
//³ 1. Nome a aparecer no cabecalho                              ³
//³ 2. Nome da Rotina associada                                  ³
//³ 3. Usado pela rotina                                         ³
//³ 4. Tipo de Transa‡„o a ser efetuada                          ³
//³    1 - Pesquisa e Posiciona em um Banco de Dados             ³
//³    2 - Simplesmente Mostra os Campos                         ³
//³    3 - Inclui registros no Bancos de Dados                   ³
//³    4 - Altera o registro corrente                            ³
//³    5 - Remove o registro corrente do Banco de Dados          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
PRIVATE aRotina := MenuDef()
PRIVATE cCadastro
PRIVATE aRecnos := {} //Array com os recnos incluídos ou alterados durante o processo de reprogramação

If FindFunction("MDTRESTRI") .AND. !MDTRESTRI(cPrograma)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Devolve variaveis armazenadas (NGRIGHTCLICK) 			 			  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	NGRETURNPRM(aNGBEGINPRM)
	Return .F.
Endif

If lSigaMdtps
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Define cabecalho e Variaveis privadas                        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cCadastro := OemtoAnsi(STR0009)  //"Clientes"
	
	DbSelectArea("SA1")
	DbSetOrder(1)
	
	mBrowse( 6, 1,22,75,"SA1")
Else
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Define cabecalho e Variaveis privadas                        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cCadastro := OemtoAnsi(STR0001) //"Geracao de Programação para Vacinação"
	
	PRIVATE aCHKDEL := {}, bNGGRAVA
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Endereca a funcao de BROWSE                                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DbSelectArea("TLE")
	DbSetOrder(1)
	mBrowse( 06,01,22,75,"TLE")
	
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Devolve variaveis armazenadas (NGRIGHTCLICK) 					 	  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
NGRETURNPRM(aNGBEGINPRM)

Return .T.
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MDT535INC ³ Autor ³ Andre E. Perez Alvarez³ Data ³ 14/02/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Chama rotina de inclusao normal e se estiver tudo OK,      ³±±
±±³          ³ chama a rotina para o processo de geracao de Programacao   ³±±
±±³          ³ para Vacinacao.                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MDTA535                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/
Function MDT535INC()

Local lRET
lReprog := .F.

If SuperGetMV("MV_NG2SEG",.F.,"2") == "1" .AND. !(SuperGetMV("MV_MDTPS",.F.,"N") == "S")
	aRelac := {}
	aADD(aRelac , {"TLE_CODRES","MDTUSRLOG()"})
	aADD(aRelac , {"TLE_NOMRES","MDTUSRLOG(2)"})
Endif

lRET := NGCAD01("TLE",recno(),3)

IF lRET == 1
	Processa( {|lEnd| MDT535PRIN() } )          // MONTE TELA PARA ACOMPANHAMENTO DO PROCESSO.
ENDIF

Return .t.
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MDT535PRIN³ Autor ³ Andre E. Perez Alvarez³ Data ³ 14/02/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao principal que chama as funcoes para gerar a         ³±±
±±³          ³ programacao de vacinacao.                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MDTA535                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/
Function MDT535PRIN()

Local cIndex     := ""
Local cChave     := ""
Local cFiltro
Local lDep       := .F.
Local nIndTM0    := 1
Local nIndTL7    := 2
Local nIndTL6    := 1
Local nIndTKF    := 1
Local nIndTKG    := 1
Local nIndTKH    := 1
Local cSeekTM0   := "xFilial('TM0')"
Local cSeekTL6   := "xFilial('TL6')+TL7->TL7_VACINA"
Local cSeekTKF   := "xFilial('TKF')+TL7->TL7_VACINA+SRA->RA_CC"
Local cSeekTKG   := "xFilial('TKG')+TL7->TL7_VACINA+SRA->RA_CODFUNC"
Local cSeekTKH   := "xFilial('TKH')+TL7->TL7_VACINA+SRA->RA_MAT"
Local cWhileTM0  := "TM0->TM0_FILIAL"

Private dULTIMAREAL //Data da ultima vacinacao aplicada
Private cDose


If lSigaMdtPs
	nIndTL7    := 5
	nIndTKF    := 2
	nIndTKG    := 2
	nIndTKH    := 2
	nIndTL6    := 3
	nIndTM0    := 8
	cSeekTM0   := "xFilial('TM0')+cCliMdtps"
	cSeekTL6   := "xFilial('TL6')+cCliMdtPs+TL7->TL7_VACINA"
	cSeekTKF   := "xFilial('TKF')+cCliMdtPs+TL7->TL7_VACINA+SRA->RA_CC"
	cSeekTKG   := "xFilial('TKG')+cCliMdtPs+TL7->TL7_VACINA+SRA->RA_CODFUNC"
	cSeekTKH   := "xFilial('TKH')+cCliMdtPs+TL7->TL7_VACINA+SRA->RA_MAT"
	cWhileTM0  := "TM0->TM0_FILIAL+TM0->(TM0_CLIENT+TM0_LOJA)"
Endif

dbSelectArea("TM0")
dbSetorder(nIndTM0)
dbSeek(&(cSeekTM0)) //TM0_FILIAL+TM0_NUMFIC ## TM0_FILIAL+TM0_CLIENT+TM0_LOJA+TM0_NUMFIC
ProcRegua(RecCount())
While !Eof() .AND. 	&(cSeekTM0) == &(cWhileTM0)
	aRecnos := {}
	lDep    := .F.
	IncProc()
	
	dbSelectArea("SRA")
	dbSetOrder(1)
	If !dbSeek( TM0->TM0_FILFUN + TM0->TM0_MAT )
		dbSelectArea("TM0")
		dbSkip()
		Loop
	Endif
	
	If SRA->RA_SITFOLH == "D" .OR. !Empty(SRA->RA_DEMISSA)
		DelVacProg(TM0->TM0_NUMFIC, TLE->TLE_DTINI, TLE->TLE_DTFIM)
		dbSelectArea("TM0")
		dbSkip()
		Loop
	Endif
	
	If !Empty(TM0->TM0_NUMDEP)
		dbSelectArea("SRB")
		dbSetOrder(1)
		If dbSeek( SRA->RA_FILIAL + SRA->RA_MAT )
			While !Eof() .And. SRA->RA_FILIAL == SRB->RB_FILIAL .And. SRA->RA_MAT == SRB->RB_MAT
				If SRB->RB_COD == TM0->TM0_NUMDEP
					lDep := .T.
					Exit
				Endif
				dbSkip()
			End
		EndIf
		If !lDep
			dbSelectArea("TM0")
			dbSkip()
			Loop
		EndIf
	EndIf
	
	cIdade := Substr(Alltrim(STR(MDT535IDA(lDep))), 1, 3)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Filtra os registros do Calendario de Vacinacao                          ³
	//³ Verifica as vacinas existentes para a faixa etaria do funcionario       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	********************************
	dbSelectArea("TL7")
	dbSetorder(nIndTL7)  //TL7_FILIAL + TL7_IDADEI ## TL7_FILIAL+TL7_CLIENT+TL7_LOJA+TL7_IDADEI
	
	cIndex := CriaTrab("TL7",.F.)
	cChave := IndexKey()	//TL7_FILIAL + TL7_IDADEI ## TL7_FILIAL+TL7_CLIENT+TL7_LOJA+TL7_IDADEI
	cFiltro := 'TL7->TL7_FILIAL =="' + xFilial("TL7")  + '".And.'
	If lSigaMdtPs
		cFiltro += 'TL7->TL7_CLIENT+TL7->TL7_LOJA =="' + cCliMdtps + '".And.'
	Endif
	cFiltro += 'Val(TL7->TL7_IDADEI) <= ' + cIdade + '.And.'
	cFiltro += 'Val(TL7->TL7_IDADEF) >= ' + cIdade
	
	INDREGUA("TL7", cIndex, cChave, , cFiltro, , .F.)
	nIndex := RetIndex("TL7")
	
	cExtIndex := OrdBagExt()
	
	dbSelectArea( "TL7" )
	#IFNDEF TOP
		dbSetIndex( cIndex + cExtIndex )
	#ENDIF
	
	dbSetOrder( nIndex + 1 )
	dbGoTop()
	While !Eof()
		If NGCADICBASE("TL6_SEXO","A","TL6",.F.) .And. NGCADICBASE("TL6_CC","A","TL6",.F.) .And. NGCADICBASE("TL6_FUNC","A","TL6",.F.) .And. NGCADICBASE("TL6_FNCR","A","TL6",.F.)
			dbSelectArea("TL6")
			dbSetOrder(nIndTL6)
			If dbSeek(&(cSeekTL6))
				If AllTrim(TL6->TL6_SEXO) == "1"
					cSexo := "M"
				Elseif AllTrim(TL6->TL6_SEXO) == "2"
					cSexo := "F"
				Else
					cSexo := "A"
				Endif
				If lDep
					dbSelectArea("SRB")
					If SRB->RB_SEXO == cSexo .Or. AllTrim(TL6->TL6_SEXO) == "3"
						If  AllTrim(TL6->TL6_CC) <> "2"
							dbSelectArea("TL7")
							dbSkip()
							Loop
						Endif
						If	AllTrim(TL6->TL6_FUNC) <> "2"
							dbSelectArea("TL7")
							dbSkip()
							Loop
						Endif
						If	AllTrim(TL6->TL6_FNCR) <> "2"
							dbSelectArea("TL7")
							dbSkip()
							Loop
						Endif
					Else
						dbSelectArea("TL7")
						dbSkip()
						Loop
					EndIf	
				Else
					dbSelectArea("SRA") 
					If SRA->RA_SEXO == cSexo .Or. AllTrim(TL6->TL6_SEXO) == "3"
						If  AllTrim(TL6->TL6_CC) == "1"
							dbSelectArea("TKF")
							dbSetOrder(nIndTKF)
							If !dbSeek(&(cSeekTKF))
								dbSelectArea("TL7")
								dbSkip()
								Loop
							Endif
						Endif
						If	AllTrim(TL6->TL6_FUNC) == "1"
							dbSelectArea("TKG")
							dbSetOrder(nIndTKG)
							If !dbSeek(&(cSeekTKG))
								dbSelectArea("TL7")
								dbSkip()
								Loop
							Endif
						Endif
						If	AllTrim(TL6->TL6_FNCR) == "1"
							dbSelectArea("TKH")
							dbSetOrder(nIndTKH)
							If !dbSeek(&(cSeekTKH))
								dbSelectArea("TL7")
								dbSkip()
								Loop
							Endif
						Endif
					Else
						dbSelectArea("TL7")
						dbSkip()
						Loop
					Endif
	            EndIf
			Endif
		Endif
		//Busca a data da ultima aplicacao da vacina
		UltimaVac()
		
		If ValType(dULTIMAREAL)=="D"  //Se esta vacina foi aplicada anteriormente ao funcionario
			MDT535CALC(.T.)
		Else
			MDT535CALC(.F.)
		Endif
		dULTIMAREAL := NIL
		cDose := ""
		dbSelectArea("TL7")
		dbSkip()
	End
	
	dbSelectArea("TL7")
	dbCloseArea()
	Ferase( cIndex + cExtIndex ) // Deleta indice
	********************************
	DelVacProg(TM0->TM0_NUMFIC, TLE->TLE_DTINI, TLE->TLE_DTFIM,aRecnos)
	
	dbSelectArea("TM0")
	dbSkip()
End


Return .T.
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³UltimaVac ³ Autor ³ Andre E. Perez Alvarez³ Data ³ 14/02/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Busca a data da ultima aplicacao da vacina.                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MDTA535                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/
Static Function UltimaVac()

Local cIndex := ""
Local cChave := ""
Local cFiltro

//Busca a ultima aplicacao realizada
********************************
dbSelectArea("TL9")

cIndex := CriaTrab("TL9",.F.)
cChave := "TL9->TL9_FILIAL + TL9->TL9_NUMFIC + DtoS(TL9->TL9_DTREAL)"
cFiltro := 'TL9->TL9_FILIAL =="' + xFilial("TL9")  + '".And.'
cFiltro += 'TL9->TL9_NUMFIC =="' + TM0->TM0_NUMFIC + '".And.'
cFiltro += 'TL9->TL9_VACINA =="' + TL7->TL7_VACINA + '".And.'
cFiltro += '!Empty(TL9->TL9_DTREAL)'

INDREGUA("TL9", cIndex, cChave, , cFiltro, , .F.)
nIndex := RetIndex("TL9")

cExtIndex := OrdBagExt()

dbSelectArea( "TL9" )
#IFNDEF TOP
	dbSetIndex( cIndex + cExtIndex )
#ENDIF

dbSetOrder( nIndex + 1 )
dbGoTop()
While !Eof()
	dULTIMAREAL := TL9->TL9_DTREAL
	cDose := TL9->TL9_DOSE
	dbskip()
End

dbCloseArea()
Ferase( cIndex + cExtIndex ) // Deleta indice
********************************

Return .T.
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MDT535CALC³ Autor ³ Andre E. Perez Alvarez³ Data ³ 14/02/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Calcula as datas para a Geracao de Programacao de Vacinacao³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MDTA535                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/
Static Function MDT535CALC(lAplicada)

Local lFirst    := .T. //Para uma dose, indica se eh a 1a. PROGRAMACAO dela
Local dDataPrev
Local lPrin     := .T.  //Indica se eh a 1a. DOSE
Local nIndTL8   := 1
Local cSeekTL8  := xFilial("TL8") + TL7->TL7_VACINA + TL7->TL7_IDADEI
Local cWhileTL8 := "TL8->TL8_FILIAL+TL8->TL8_VACINA+TL8->TL8_IDADEI"

Private nQuanti := 0  //Quantidade de Vacinas

If lSigaMdtps
	nIndTL8   := 4
	cSeekTL8  := xFilial("TL8") + cCliMdtps + TL7->TL7_VACINA + TL7->TL7_IDADEI
	cWhileTL8 := "TL8->TL8_FILIAL+cCliMdtps+TL8->TL8_VACINA+TL8->TL8_IDADEI"
Endif
	
If !lAplicada //Se a vacina nao foi aplicada anteriormente ao funcionario
	
	dDataPrev := TLE->TLE_DTINI
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Busca as doses do calendario de vacinacao³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("TL8")
	dbSetOrder(nIndTL8) //TL8_FILIAL+TL8_VACINA+TL8_IDADEI+TL8_DOSEID ## TL8_FILIAL+TL8_CLIENT+TL8_LOJA+TL8_VACINA+TL8_IDADEI+TL8_DOSEID
	dbSeek( cSeekTL8 )
	While !Eof() .And. &(cWhileTL8) == cSeekTL8
		
		If TL8_REPETI == "1"  //Se a dose eh com repeticao
			While .T.
				If !lFirst
					Do Case
						Case TL8->TL8_UNIDA1 == "1" //Dia
							dDataPrev := dDataPrev + TL8->TL8_PERIOD
						Case TL8->TL8_UNIDA1 == "2" //Semana
							dDataPrev := dDataPrev + (TL8->TL8_PERIOD * 7)
						Case TL8->TL8_UNIDA1 == "3" //Mes
							dDataPrev := NGSomaMes(dDataPrev, TL8->TL8_PERIOD)
						Case TL8->TL8_UNIDA1 == "4" //Ano
							dDataPrev := NGSomaAno(dDataPrev, TL8->TL8_PERIOD)
					EndCase
				Else
					If !lPrin .AND. !Empty(TL8->TL8_INIDOS)  //Se for da segunda dose em diante
						Do Case
							Case TL8->TL8_UNIDA2 == "1" //Dia
								dDataPrev := dDataPrev + TL8->TL8_INIDOS
							Case TL8->TL8_UNIDA2 == "2" //Semana
								dDataPrev := dDataPrev + (TL8->TL8_INIDOS * 7)
							Case TL8->TL8_UNIDA2 == "3" //Mes
								dDataPrev := NGSomaMes(dDataPrev, TL8->TL8_INIDOS)
							Case TL8->TL8_UNIDA2 == "4" //Ano
								dDataPrev := NGSomaAno(dDataPrev, TL8->TL8_INIDOS)
						EndCase
					Endif
				Endif
				If (dDataPrev > TLE->TLE_DTFIM) .OR. (dDataPrev < TLE->TLE_DTINI)
					Exit
				Endif
				MDT535GERA(dDataPrev)
				lFirst := .F.
			End
		Else
			//Se a dose eh sem repeticao
			dbSelectArea("TL9")
			dbSetOrder(2)  //TL9_FILIAL + TL9_NUMFIC + TL9_VACINA + DTOS(TL9_DTPREV)
			
			lAchouDose := .F.
			If Dbseek(xFilial("TL9")+TM0->TM0_NUMFIC+TL7->TL7_VACINA)
				While !Eof() .And. TL9->TL9_FILIAL == xFilial("TL9")  .And.;
					TL9->TL9_NUMFIC == TM0->TM0_NUMFIC .And.;
					TL9->TL9_VACINA == TL7->TL7_VACINA
					If TL9->TL9_DOSE == TL8->TL8_DOSEID .AND. !Empty(TL9->TL9_DTREAL)
						aAdd(aRecnos,TL9->(RECNO()))
						lAchouDose := .T.
					Endif
					dbSkip()
				End
			EndIf

			If lAchouDose
				lFirst := .T.
				lPrin := .F.
				dbSelectArea("TL9")
				Set Filter To
				dbSelectArea("TL8")
				dbSkip()
				Loop
			Endif
			
			If !lPrin .AND. !Empty(TL8->TL8_INIDOS)  //Se for da segunda dose em diante
				Do Case
					Case TL8->TL8_UNIDA2 == "1" //Dia
						dDataPrev := dDataPrev + TL8->TL8_INIDOS
					Case TL8->TL8_UNIDA2 == "2" //Semana
						dDataPrev := dDataPrev + (TL8->TL8_INIDOS * 7)
					Case TL8->TL8_UNIDA2 == "3" //Mes
						dDataPrev := NGSomaMes(dDataPrev, TL8->TL8_INIDOS)
					Case TL8->TL8_UNIDA2 == "4" //Ano
						dDataPrev := NGSomaAno(dDataPrev, TL8->TL8_INIDOS)
				EndCase
			Endif
			MDT535GERA(dDataPrev)
			
		Endif
		
		lFirst := .T.
		lPrin := .F.
		dbSelectArea("TL8")
		dbSkip()
	End
	
Else  //Se a vacina foi aplicada anteriormente ao funcionario
	
	dDataPrev := dULTIMAREAL
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Busca as doses do calendario de vacinacao³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("TL8")
	dbSetOrder(nIndTL8) //TL8_FILIAL+TL8_VACINA+TL8_IDADEI+TL8_DOSEID ## TL8_FILIAL+TL8_CLIENT+TL8_LOJA+TL8_VACINA+TL8_IDADEI+TL8_DOSEID
	dbSeek( cSeekTL8 )
	While ( cSeekTL8 ) == &(cWhileTL8)
		
		dbSelectArea("TL9")
		dbSetOrder(2)  //TL9_FILIAL + TL9_NUMFIC + TL9_VACINA + DTOS(TL9_DTPREV)

		lAchouDose := .F.
		If Dbseek(xFilial("TL9")+TM0->TM0_NUMFIC+TL7->TL7_VACINA)
			While !Eof() .And. TL9->TL9_FILIAL == xFilial("TL9")  .And.;
				TL9->TL9_NUMFIC == TM0->TM0_NUMFIC .And.;
				TL9->TL9_VACINA == TL7->TL7_VACINA
				If TL9->TL9_DOSE == TL8->TL8_DOSEID .AND. !Empty(TL9->TL9_DTREAL)
					aAdd(aRecnos,TL9->(RECNO()))
					lAchouDose := .T.
				Endif
				dbSkip()
			End
		EndIf
			
		If TL8->TL8_REPETI == "1"  //Se a dose eh com repeticao
			While .T.
				If lFirst .And. !lAchouDose .And. !Empty(TL8->TL8_INIDOS)
					Do Case
						Case TL8->TL8_UNIDA2 == "1" //Dia
							dDataPrev := dDataPrev + TL8->TL8_INIDOS
						Case TL8->TL8_UNIDA2 == "2" //Semana
							dDataPrev := dDataPrev + (TL8->TL8_INIDOS * 7)
						Case TL8->TL8_UNIDA2 == "3" //Mes
							dDataPrev := NGSomaMes(dDataPrev, TL8->TL8_INIDOS)
						Case TL8->TL8_UNIDA2 == "4" //Ano
							dDataPrev := NGSomaAno(dDataPrev, TL8->TL8_INIDOS)
					EndCase
				Else
					Do Case
						Case TL8->TL8_UNIDA1 == "1" //Dia
							dDataPrev := dDataPrev + TL8->TL8_PERIOD
						Case TL8->TL8_UNIDA1 == "2" //Semana
							dDataPrev := dDataPrev + (TL8->TL8_PERIOD * 7)
						Case TL8->TL8_UNIDA1 == "3" //Mes
							dDataPrev := NGSomaMes(dDataPrev, TL8->TL8_PERIOD)
						Case TL8->TL8_UNIDA1 == "4" //Ano
							dDataPrev := NGSomaAno(dDataPrev, TL8->TL8_PERIOD)
					EndCase
				Endif
				lFirst := .F.
				If (dDataPrev < TLE->TLE_DTINI)
					dDataPrev := TLE->TLE_DTINI
					MDT535GERA(dDataPrev)
					Loop
				Endif
				If (dDataPrev > TLE->TLE_DTFIM)
					Exit
				Endif
				MDT535GERA(dDataPrev)
			End
		Else			
			If lAchouDose //Se a dose ja foi programada ou aplicada NAO VAI PROGRAMAR DE NOVO (EH SEM REPETICAO)
				lFirst := .T.
				dDataPrev := dULTIMAREAL
				
				dbSelectArea("TL9")
				Set Filter To
				dbSelectArea("TL8")
				dbSkip()
				Loop
			Endif
			
			If !Empty(TL8->TL8_INIDOS)
				Do Case
					Case TL8->TL8_UNIDA2 == "1" //Dia
						dDataPrev := dDataPrev + TL8->TL8_INIDOS
					Case TL8->TL8_UNIDA2 == "2" //Semana
						dDataPrev := dDataPrev + (TL8->TL8_INIDOS * 7)
					Case TL8->TL8_UNIDA2 == "3" //Mes
						dDataPrev := NGSomaMes(dDataPrev, TL8->TL8_INIDOS)
					Case TL8->TL8_UNIDA2 == "4" //Ano
						dDataPrev := NGSomaAno(dDataPrev, TL8->TL8_INIDOS)
				EndCase
			Endif
			MDT535GERA(dDataPrev)
		Endif
		
		lFirst := .T.
		
		dbSelectArea("TL8")
		dbSkip()
	End
	
Endif

Return .T.
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MDT535GERA³ Autor ³ Andre E. Perez Alvarez³ Data ³ 14/02/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Gera a Programacao de Vacinacao                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MDTA535                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/
Static Function MDT535GERA(dDataPrev)

Local cFilTL9 := xFilial("TL9")

dbSelectArea("TL9")
dbSetOrder(1)
If !dbSeek( cFilTL9 + TM0->TM0_NUMFIC + DtoS(dDataPrev) + TL7->TL7_VACINA )
	RecLock("TL9", .T.)
	TL9->TL9_FILIAL := cFilTL9
	TL9->TL9_NUMFIC := TM0->TM0_NUMFIC
	TL9->TL9_VACINA := TL7->TL7_VACINA
	TL9->TL9_DTPREV := dDataPrev
	TL9->TL9_NUMCON := TLE->TLE_NUMCON
	TL9->TL9_DOSE   := TL8->TL8_DOSEID
	MsUnLock("TL9")
Else
	If Val(TLE->TLE_NUMCON) >= Val(TL9->TL9_NUMCON)
		RecLock("TL9", .F.)
		TL9->TL9_NUMCON := TLE->TLE_NUMCON
		TL9->TL9_DOSE   := TL8->TL8_DOSEID
		MsUnLock("TL9")
	Endif
Endif
aAdd(aRecnos,TL9->(RECNO()))

Return .T.
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MDT535IDA ³ Autor ³ Andre E. Perez Alvarez³ Data ³ 14/02/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Calcula a idade do funcionario                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MDTA535                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/
Static Function MDT535IDA(lDep)

Local nAnoAtu
Local nMesAtu
Local nAnoNas
Local nMesNas
Local nDifMes
Local nIdade

nAnoAtu :=  year(DATE())
nMesAtu :=  month(DATE())
If lDep
	dbSelectArea("SRB") 
	nAnoNas :=  year(SRB->RB_DTNASC)
	nMesNas :=  month(SRB->RB_DTNASC)
Else
	dbSelectArea("SRA")
	nAnoNas :=  year(SRA->RA_NASC)
	nMesNas :=  month(SRA->RA_NASC)
Endif
nDifMes :=  nMesNas - nMesAtu
IF nDifMes > 6
	nIDADE := (nAnoAtu - nAnoNas) - 1
ELSE
	nIdade := (nAnoAtu - nAnoNas)
ENDIF

Return nIdade
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ MDT535EXC³ Autor ³ Andre E. Perez Alvarez³ Data ³ 14/02/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Chama rotina de Exclusao normal e se der tudo ok           ³±±
±±³          ³ chama a rotina para a exclusao da Programacao de Vacinacao ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/
Function MDT535EXC(cAli, nRecno, nOpcx)

Local aOLD := aCLONE(aROTINA)
Local nOpc := 5
Local aArea := GetArea()
Private aRotina :=	{ { STR0002,	"AxPesqui" , 0 , 1},; //"Pesquisar"
						{ STR0003,	"NGCAD01"  , 0 , 2},; //"Visualizar"
						{ STR0004, 	"MDT535INC", 0 , 3},; //"Incluir"
						{ STR0005, 	"MDT535EXC", 0 , 5, 3},; //"Excluir"
						{ STR0005, 	"MDT535EXC", 0 , 5, 3} } //"Excluir"
DbSelectArea("TLE")

bNGGRAVA  := CHKDEL535()

If bNGGRAVA = .T.
	lRET  := NGCAD01("TLE",Recno(),nOpc)
Endif

aROTINA := aCLONE(aOLD)
lRefresh := .T.

DbSelectArea("TLE")
DbGoTop()

Return .T.
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ CHKDEL535³ Autor ³ Andre E. Perez Alvarez³ Data ³ 14/02/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Verifica se o registro de Programacao de Vacinacao (TLE)   ³±±
±±³          ³ pode ser excluido.                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/
Function CHKDEL535()

Local lVacRealizada := .F.

dbSelectArea("TL9")
dbSetOrder(5)

dbseek(xFilial("TL9")+TLE->TLE_NUMCON)

ProcRegua(LastRec())
While !Eof() .And. xFilial("TL9")+TLE->TLE_NUMCON == TL9->TL9_FILIAL+TL9->TL9_NUMCON
	
	IncProc()
	
	If !Empty(TL9->TL9_DTREAL)
		lVacRealizada := .T.
	Endif
	
	dbSelectArea("TL9")
	dbSkip()
End

dbSelectArea("TL9")

If !lVacRealizada
	dbSelectArea("TL9")
	dbSetOrder(5)
	
	dbSeek(xFilial("TL9")+TLE->TLE_NUMCON)
	
	ProcRegua(LastRec())
	While !Eof() .And. xFilial("TL9")+TLE->TLE_NUMCON == TL9->TL9_FILIAL+TL9->TL9_NUMCON
		
		IncProc()
		RecLock("TL9",.F.)
		dbDelete()
		MsUnlock()
		dbSkip()
	End
	Return .T.
Else
	
	If Msgyesno(STR0006+chr(13)+chr(13)+; //"Foi encontrada pelo menos uma vacinação realizada associada a esta programação."
		STR0007+chr(13)+chr(13)+; //"Por isto, esta programação não será deletada."
		STR0008) //"Deseja excluir as vacinações que ainda não foram realizadas?"
		
		dbSelectArea("TL9")
		dbSetOrder(5)
		
		dbSeek(xFilial("TL9")+TLE->TLE_NUMCON)
		
		ProcRegua(LastRec())
		While !Eof() .And. xFilial("TL9")+TLE->TLE_NUMCON == TL9->TL9_FILIAL+TL9->TL9_NUMCON
			
			IncProc()
			
			If Empty(TL9->TL9_DTREAL)
				RecLock("TL9",.F.)
				dbDelete()
				MsUnlock()
			EndIf
			
			dbSkip()
		End
	Endif
Endif

Return .F.
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ MenuDef  ³ Autor ³ Andre E. Perez Alvarez³ Data ³14/02/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Utilizacao de Menu Funcional.                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaMDT                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Array com opcoes da rotina.                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Parametros do array a Rotina:                               ³±±
±±³          ³1. Nome a aparecer no cabecalho                             ³±±
±±³          ³2. Nome da Rotina associada                                 ³±±
±±³          ³3. Reservado                                                ³±±
±±³          ³4. Tipo de Transa‡„o a ser efetuada:                        ³±±
±±³          ³		1 - Pesquisa e Posiciona em um Banco de Dados           ³±±
±±³          ³    2 - Simplesmente Mostra os Campos                       ³±±
±±³          ³    3 - Inclui registros no Bancos de Dados                 ³±±
±±³          ³    4 - Altera o registro corrente                          ³±±
±±³          ³    5 - Remove o registro corrente do Banco de Dados        ³±±
±±³          ³5. Nivel de acesso                                          ³±±
±±³          ³6. Habilita Menu Funcional                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ F.O  ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function MenuDef()

Local aRotina
Local lSigaMdtPS := If( SuperGetMv("MV_MDTPS",.F.,"N") == "S", .t. , .f. )

If lSigaMdtps
	aRotina := { { STR0002, "AxPesqui"  , 0 , 1},; //"Pesquisar"
					{ STR0003, "NGCAD01"   , 0 , 2},; //"Visualizar"
					{ STR0010, "MDT535TLE" , 0 , 4} } //"Prog. Vacinação"
Else
	aRotina := { { STR0002,	"AxPesqui" , 0 , 1},; //"Pesquisar"
					{ STR0003,	"NGCAD01"  , 0 , 2},; //"Visualizar"
					{ STR0004,	"MDT535INC", 0 , 3},; //"Incluir"
					{ STR0011,	"NGREP535", 0 , 4},; //"Reprogramar"
					{ STR0005, "MDT535EXC", 0 , 5, 3} } //"Excluir"
Endif

Return aRotina
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ MDT535TLE  ³ Autor ³ Andre Perez Alvarez     ³ Data ³09/09/08  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Monta um browse com os progrmas de vacinacao do cliente.       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ MDT535TLE()                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                                ³±±
±±³          ³                                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³  SIGAMDT                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/
Function MDT535TLE()

Local aArea	:= GetArea()
Local oldROTINA := aCLONE(aROTINA)
Local oldCad := cCadastro
cCliMdtPs := SA1->A1_COD+SA1->A1_LOJA

aRotina := { { STR0002,	"AxPesqui" , 0 , 1},; //"Pesquisar"
				{ STR0003,	"NGCAD01"  , 0 , 2},; //"Visualizar"
				{ STR0004,	"MDT535INC", 0 , 3},; //"Incluir"
				{ STR0005, "MDT535EXC", 0 , 5, 3} } //"Excluir"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define cabecalho e Variaveis privadas                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cCadastro := OemtoAnsi(STR0001) //"Geracao de Programação para Vacinação"

PRIVATE aCHKDEL := {}, bNGGRAVA

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Endereca a funcao de BROWSE                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea("TLE")
Set Filter To TLE->(TLE_CLIENT+TLE_LOJA)  == cCliMdtps
DbSetOrder(1)
mBrowse( 06,01,22,75,"TLE")

DbSelectArea("TLE")
Set Filter To

aROTINA := aCLONE(oldROTINA)
RestArea(aArea)
cCadastro := oldCad

Return .T.


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³NGREP535  ºAutor  |Roger Rodrigues     º Data ³  13/01/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Gera programação de vacinação para funcionários cadastradosº±±
±±º          ³ posteriormente à programação. 		                       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function NGREP535(cAli,nRecno,nOpcx)
Local oDLG1,oCbx
Local aArea := GetArea()
lReprog := .T.

DbSelectArea("TLE")
DbSetOrder(1)
If NGCAD01(cAli,nRecno,4) == 1
	Processa({|lEnd| MDT535PRIN()}) // MONTE TELA PARA ACOMPANHAMENTO DO PROCESSO.
Endif
lReprog := .F.

Return

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡…o   |TemVacProg| Autor ³Roger Rodrigues        ³ Data ³ 14/01/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡…o| Verifica se tem vacina programada em outra programação de  ³±±
±±³			 | vacinas.										              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
/*/
/*Static Function TemVacProg(cTM0_NUMFIC, dDtIniTLE, dDtFimTLE)

Local lRet := .f.
Local aAreaXXX := GetArea()
Local aAreaTL9 := TL9->(GetArea())

dbSelectArea("TL9")
dbSetOrder(1)
dbSeek(xFilial("TL9")+cTM0_NUMFIC)
While !Eof() .and. xFilial("TL9")+cTM0_NUMFIC == TL9->TL9_FILIAL+TL9->TL9_NUMFIC
	If !Empty(TL9->TL9_NUMCON) .and. TLE->TLE_DTINI >= dDtIniTLE .and. TLE->TLE_DTFIM <= dDtFimTLE
		lRet := .t.
		Exit
	Endif
	dbSkip()
End

RestArea(aAreaTL9)
RestArea(aAreaXXX)

Return lRet*/
/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡…o   |DelVacProg| Autor ³Jackson Machado        ³ Data ³ 27/01/12 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡…o| Deleta as vacinas programadas para o período.     		  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
/*/
Static Function DelVacProg(cTM0_NUMFIC, dDtIniTLE, dDtFimTLE,aRec)

Local lRet := .f.
Local aAreaXXX := GetArea()
Local aAreaTL9 := TL9->(GetArea())

dbSelectArea("TL9")
dbSetOrder(1)
dbSeek(xFilial("TL9")+cTM0_NUMFIC)
While !Eof() .and. xFilial("TL9")+cTM0_NUMFIC == TL9->TL9_FILIAL+TL9->TL9_NUMFIC
	If !Empty(TL9->TL9_NUMCON) .and. TL9->TL9_DTPREV >= dDtIniTLE .and. TL9->TL9_DTPREV <= dDtFimTLE .and. Empty(TL9->TL9_DTREAL)
		If ValType(aRec) == "A"
			If aScan( aRec, { |x| x == TL9->(RECNO()) } ) > 0
				dbSelectArea("TL9")
				dbSkip()
				Loop
			Endif
		Endif
		RecLock("TL9",.F.)
		dbDelete()
		MsUnLock("TL9")
	Endif
	dbSkip()
End

RestArea(aAreaTL9)
RestArea(aAreaXXX)

Return lRet