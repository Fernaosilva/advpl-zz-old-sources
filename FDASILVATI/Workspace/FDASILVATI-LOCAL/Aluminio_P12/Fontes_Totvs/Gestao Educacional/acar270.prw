#INCLUDE "acar270.ch"
#INCLUDE "APWEBEX.CH"
#include "PROTHEUS.CH"


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ ACAR270	³ Autor ³ Priscila Arruda Prado ³ Data ³ 17/01/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Emite o boletim de notas e faltas dos alunos               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ Especifico Academico 				  	    	 	      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ACAR270() 
       
private nTamNota := TamSX3("JBS_NOTA")[1]
private nDecNota := TamSX3("JBS_NOTA")[2]
private _cArqTmp  := ""
private cString   := "JA2"
private aOrd	  := {STR0001,STR0002,STR0003} //"RA do Aluno"###"Nome do Aluno"###"Curso + Periodo Letivo + Turma + RA"
private nLastKey  := 0
private m_pag     := 1
private wnrel	  := "ACAR270"
private titulo	  := STR0004 //"BOLETIM DE NOTAS E FALTAS"
private cDesc1	  := STR0005 //"Emite os boletins dos alunos de acordo com os "
private cDesc2	  := STR0006 //"parametros informados"
private cDesc3    := ""
private aReturn   := {STR0007, 1,STR0008, 1, 2, 1, "",1 } //"Zebrado"###"Administracao"
private cPerg     := "ACR270"
private nomeprog  := "ACAR270"
private _cTamanho := "G"  
private lweb       := IsBlind()       
   
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Realiza a Validacao da chave de acesso ao modulo do GE na versao 11³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ACAA999()


if lweb
	wnrel := "R"+STRTRAN(Time(),":", "")
endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ mv_par01 Unidade De ?        ³
//³ mv_par02 Unidade Ate ?       ³
//³ mv_par03 Turno De ?          ³
//³ mv_par04 Turno Ate ?         ³
//³ mv_par05 Ano Letivo De ?     ³
//³ mv_par06 Ano Letivo Ate ?    ³
//³ mv_par07 Periodo do Ano De ? ³
//³ mv_par08 Periodo do Ano Ate ?³
//³ mv_par09 Curso De ?          ³
//³ mv_par10 Curso Ate ?         ³
//³ mv_par11 Curso Vigente De ?  ³
//³ mv_par12 Curso Vigente Ate ? ³
//³ mv_par13 Periodo Letivo De ? ³
//³ mv_par14 Periodo Letivo Ate ?³
//³ mv_par15 Turma De ?          ³
//³ mv_par16 Turma Ate ?         ³
//³ mv_par17 RA De ?             ³
//³ mv_par18 RA Ate ?            ³
//³ mv_par19 Todas Situações     ³
//³ mv_par20 Status do Aluno     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AjustaSx1()

If !lWeb // Se não estiver chamando em Job (Sem utilizar objetos de janela)
    Pergunte(cPerg,.F.)
Else
	// forca a geracao do relatorio em disco, conforme indicacao do Fernandes
	__AIMPRESS[1]:=1
Endif    

wnrel := SetPrint(cString,wnrel,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.F.,aOrd,.T.,_cTamanho, ,.f., , , lWeb, .T. )

If nLastKey == 27
	Set Filter To
	Return
EndIf

SetDefault(aReturn,cString)

If nLastKey == 27
	Set Filter To
	Return
EndIf

// Chamada da rotina de armazenamento de dados...
if !lweb
   Processa({||ACATRB270() })
else
	ACATRB270()
endif

// Chamada da rotina de impressao do relat¢rio...
if !lweb
   RptStatus({||PROCREL270() })
else
   PROCREL270()
endif   

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se impressao em disco, chama o gerenciador de impressao...          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If aReturn[5]==1
	dbCommitAll()
	SET PRINTER TO
    
    if !lWeb
 	   OurSpool(wnrel)
 	endif   
Endif

MS_FLUSH()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Apaga arquivos tempor rios							         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

DbSelectarea("TRB")
DbCloseArea()

If select( "FLT" ) > 0
	DbSelectarea("FLT")
	DbCloseArea()
EndIf

Ferase(_cArqTmp+GetDbExtension())
Ferase(_cArqTmp+OrdBagExt())

DbSelectArea("JA2")
RetIndex("JA2")
DbSelectArea("JBS")
RetIndex("JBS")
DbSelectArea("JAH")
RetIndex("JAH")
DbSelectArea("JAE")
RetIndex("JAE")
DbSelectArea("JAR")
RetIndex("JAR")
DbSelectArea("JC7")
RetIndex("JC7")
DbSelectArea("JBE")
RetIndex("JBE")

// retorno da funcao   
if lweb
   Return wnrel
else   
   Return
endif


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ ACATRB270³ Autor ³ Priscila Arruda Prado ³ Data ³ 17/01/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Armazenamento e Tratamento dos dados 					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso 	 ³ Especifico Academico              				          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Revis„o  ³								            ³ Data ³  		  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function AcaTrb270()

Local cOrder	:= ""

If aReturn[8] = 1
	cOrder := "RA, CURSO, CURVIG," + Iif(JBE->(FieldPos("JBE_SEQ")) > 0, "SEQ,", "" ) + "ANOLET, PERIOD, SERIE, HABILI, TURMA, DISPAI, DISCIP, CODAVA"
Elseif aReturn[8] = 2
	cOrder := "NOME, CURSO, CURVIG," + Iif(JBE->(FieldPos("JBE_SEQ")) > 0, "SEQ,", "" ) + " ANOLET, PERIOD, SERIE, HABILI, TURMA, DISPAI, DISCIP, CODAVA"
else
	cOrder := "CURSO, CURVIG, ANOLET, PERIOD, SERIE, HABILI, TURMA, RA, " + Iif(JBE->(FieldPos("JBE_SEQ")) > 0, "SEQ,", "" ) + "DISPAI, DISCIP, CODAVA"
Endif

// Retorna um Alias chamado TRB , ja com todos os dados prontos
WEBNOTF(,,,,,cOrder,.F.)

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³PROCREL270³ Autor ³ Priscila Arruda Prado ³ Data ³ 17/01/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Chamada do Relatorio 									  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso 	 ³ PADRAO												      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ProcRel270()

Local aAvaliacao	:= {}
Local aNotas		:= {}
Local aChaveAtiv	:= {}
Local cCurso		:= ""
Local cRA			:= ""
Local cPerlet		:= ""
Local cHabili       := ""
Local cAnolet		:= ""
Local cPeriod		:= ""
Local cDiscip		:= ""
Local cNota			:= ""
Local cDescCab		:= ""

Local nPosIniNota	:= 0
Local nElem			:= 0
Local cItem         := ""
Local cTipo         := ""
Local nA			:= 0
Local lConceito		:= .f.
Local cQuery        := ""
Local cDDiscip		:= ""
Local cSituacao		:= ""
Local cMedia		:= ""
Local cFaltas		:= ""
Local cTotFaltas	:= ""
Local cSitFinal		:= ""
Local cDescAtiv		:= ""
Local cTipoMat		:= ""
Local lAtiv			:= .F.
Local cUltPer		:= ''
Local nCount
Local cLimFal
Local aSituacs		:= RetSx3Box( Posicione("SX3", 2, "JBE_ATIVO", "X3CBox()" ),,, 1 )
Local aSitDis		:= RetSx3Box( Posicione("SX3", 2, "JC7_SITUAC", "X3CBox()" ),,, 1 )
Local cPreMat		:= RetSx3Box( Posicione("SX3", 2, "JBE_SITUAC", "X3CBox()" ),,, 1 )[1,3]

Local lRodape		:= .F.
Local cOutCur, cOutPer, cOutHab, cOutTur, cOutUni, cOutTno, cNomeProf
Local cNc := PADL(GetMV("MV_ACCHRNC"),5)
Local cApFalt       := ""
Local cImpHabili  := ""
Local cCodAva		:= ""
Local cSitNota    := ""

Local dDataFim    := Ctod("  /  /  ")
Local cCodSit	:= ""
Local lApFalt4
Local aDisPai	:= {}
Local cDisPai	:= ""
Local lDisPai
Local lTemPai
Local nNota
Local nPesos
Local aDiscFl   := {}
Local nD        := 0    
Local cAbona    := " "
Local cTotAbono := ""
Local cStrQry   := ""
Local nPesoAtiv := 1
Local lEncontrou:= .F.
Local aMediaPai := {}
Local cAtivid 	:= ""
Local lPrintMedPai := .T.
Local lMedFinPai := .T.
Local cAtiv 	:= ""  
Local cCurAnt	:= ""
Local cControle := ""
Local nTotfaPai := 0 
Local nTotabPai := 0
Local nFaPai	:= 0  
Local cTotfapai := ""  
Local cTotabPai	:= ""  
Local lAprov	:= .T. 
Local lExame	:= .F.
Local nCabTam   :=  0
Local cTitCabAti := ""
Local lTranc    := .F.
Local cDescSitu := ''
Local cAux  := ''
Local cCurAt  := '' 
Local cTurAt  := ''
Local cHabAt := ''  
Local cPerAt := ''
Local lCursa := .F.

aSituacs[1][3] := STR0010 //"Matriculado"
aSituacs[2][3] := STR0010 //"Matriculado"
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Nos casos onde o sistema esteja utilizando o Abono de Faltas (Campo JCH_ABNQTD), valida filtro específico da Query³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if JCH->( FieldPos("JCH_ABNQTD") ) > 0
	cStrQry := "SUM(JCH.JCH_QTD) FALTA, SUM(JCH.JCH_ABNQTD) ABONO "
else
	cStrQry := "SUM(JCH.JCH_QTD) FALTA "
endif

li := 80

dbSelectArea("TRB")

count to nCount

if nCount == 0
	Return
endif

dbGoTop()
if !lWeb
  SetRegua(nCount)
endif  

If TCCanOpen(RetSQLName("JI6")) 
	JHZ->( dbSetOrder(2) ) 
	JI3->( dbSetOrder(1) ) 
	JI6->( dbSetOrder(1) )
endif	
JDC->( dbSetOrder(2) ) // JDC_FILIAL+JDC_NUMRA+JDC_CODCUR+JDC_PERLET+JDC_TURMA+JDC_CODDIS+JDC_CODAVA+JDC_ATIVID
JDA->( dbSetOrder(5) )	// JDA_FILIAL+JDA_CODCUR+JDA_PERLET+JDA_TURMA+JDA_CODAVA+JDA_CODDIS+JDA_ATIVID

While !Eof()
    
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Somente considera alunos matriculados ou pre-matriculados ³
	//³ cujo curso usado como OUTCUR for especial de ferias.      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If (TRB->MATRICU == "1") .and. !AcFerias(TRB->CURSOF,TRB->SERIEF,TRB->HABILIF,TRB->CURVIG,TRB->SERIE,TRB->HABILI)  // 2=Matriculado, 1=Pre-matriculado
	    if !lWeb
	    	IncRegua()
	    endif	
		TRB->(dbSkip())
		Loop
	EndIf

	lConceito := !Empty( TRB->CONCEI )

	if Empty(TRB->OUTCUR)
		cCodCur	:= TRB->CURVIG
		cPerCur	:= TRB->SERIE
		cHabCur := TRB->HABILI
		cTurma	:= TRB->TURMA
	else
		cCodCur	:= TRB->OUTCUR
		cPerCur	:= TRB->OUTPER
		cHabCur := TRB->OUTHAB
		cTurma	:= TRB->OUTTUR
	endif
	cCurAt := TRB->CURVIG
	cTurAt := TRB->TURMA
	cHabAt :=  TRB->HABILI
	cPerAt :=  TRB->SERIE

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Posiciona JBQ(Curso X Avaliacoes) para apurar numero de avaliacoes para o curso ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If cCurso <> TRB->CURSO .or. cPerlet <> TRB->SERIE .Or. cHabili <> TRB->HABILI .or. cAnolet <> TRB->ANOLET .or. cPeriod <> TRB->PERIOD .or. cRA <> TRB->RA //.or. cTURMA <> TRB->TURMA .or. cTURMA <> TRB->OUTTUR
	
		
		aAvaliacao	:= {}        
		aChaveAtiv	:= {}
		cDescCab	:= STR0013 //"Disciplina                                                    Sit "
		cDescAtiv	:= Space(Len(cDescCab))
		lAtiv		:= .F.
		lApFalt4	:= .F.
		aDisPai		:= {}
	   			 
		dbSelectArea("JBQ") // Curso X Avaliacoes
		dbSetOrder(1)		// Curso + Periodo Letivo + Item + Data
		dbSeek(xFilial() + cCodCur + cPerCur + cHabCur)
		
		While JBQ->JBQ_FILIAL == xFilial() .And. JBQ->JBQ_CODCUR == cCodCur .And. JBQ->JBQ_PERLET == cPerCur .And. JBQ->JBQ_HABILI == cHabCur .And. !Eof()
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Gera colunas referentes as notas na GetDados usando a descricao de cada ³
			//³ Avaliacao como titulo destas.										    ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			
			if JDA->( dbSeek( xFilial("JDA")+JBQ->JBQ_CODCUR+JBQ->JBQ_PERLET+JBQ->JBQ_HABILI+cTurma+JBQ->JBQ_CODAVA ) )

				cTitCab     := AllTrim(JBQ->JBQ_DESC)
 				cTitCab     := PadL( Alltrim( Left( cTitCab, nTamNota+nDecNota  ) ), nTamNota+nDecNota ) + Space(2)
				cDescAtiv	:= PadR( cDescAtiv, Len(cDescCab)) 
   				
				while JDA->( !eof() ) .and. JDA->( JDA_FILIAL+JDA_CODCUR+JDA_PERLET+JDA_HABILI+JDA_TURMA+JDA_CODAVA ) == xFilial("JDA")+JBQ->JBQ_CODCUR+JBQ->JBQ_PERLET+JBQ->JBQ_HABILI+cTurma+JBQ->JBQ_CODAVA
					                                        
					nElem := aScan( aChaveAtiv, { |x| x[1] == JDA->( JDA_CODAVA + JDA_ATIVID ) } )
					
					if nElem == 0
					      
						Aadd(aChaveAtiv, { JDA->( JDA_CODAVA + JDA_ATIVID ), JDA->JDA_PESO } )
					                 
						cTitCabAti     := AllTrim(JDA->JDA_DESC)
						cTitCabAti     := PadL( Alltrim( cTitCabAti) , nTamNota+nDecNota ) + Space(2)
						
						cDescAtiv   := cDescAtiv + cTitCabAti
					
						nPosIniNota := Len(Rtrim(cDescAtiv)) - (nTamNota+nDecNota)
						Aadd(aAvaliacao, { JBQ->JBQ_ITEM+JDA->JDA_ATIVID, nPosIniNota })

					endIf
					
					JDA->( dbSkip() )
					
				end
				nCabTam 	:= (Len(cDescAtiv) - Len(cDescCab)) /2 
				cDescCab    += Space(nCabTam) + cTitCab + Space(nCabTam)
			   
				cDescAtiv   := cDescAtiv + PadR( Alltrim( STR0014 ), nTamNota+nDecNota ) + Space(2) //"MEDIA"
				
				nPosIniNota := Len(cDescAtiv) - (nTamNota+nDecNota) - 2
				Aadd(aAvaliacao, { JBQ->JBQ_ITEM, nPosIniNota })
				
			  	cDescCab   := PadR( cDescCab, Len(cDescAtiv))
				
				If TRB->APFALT == "4" .and. ! JBQ->JBQ_TIPO == "2"
					cDescCab := cDescCab + STR0040 + "ABN "// "FT "
					lApFalt4 := .T.
				EndIf
				
				lAtiv := .T.
				
			else
				         
				if JBQ->JBQ_TIPO == "2"
					
					JAS->( dbSetOrder( 1 ) )
					JAS->( dbSeek( xFilial( "JAS" ) + JBQ->( JBQ_CODCUR + JBQ_PERLET + JBQ_HABILI ) ) )
					
					while JAS->( ! EoF() .And. JAS_FILIAL + JAS_CODCUR + JAS_PERLET + JAS_HABILI == xFilial("JAS") + JBQ->JBQ_CODCUR + JBQ->JBQ_PERLET + JBQ->JBQ_HABILI )
				 		if JAS->JAS_AMG_ == "1"
							cTitCab     := PadL( Alltrim( STR0050 ), nTamNota+nDecNota ) + Space(2)
							cDescCab    += cTitCab
							nPosIniNota := Len(cDescCab) - if( lApFalt4, Len(STR0040), nTamNota+nDecNota ) - 2
							Aadd(aAvaliacao, { STR0050, nPosIniNota })
			 			    exit
				   		endif
						JAS->( dbSkip() )
					enddo

				endif
				
				cTitCab     := AllTrim(JBQ->JBQ_DESC)
				cTitCab     := PadL( Alltrim( cTitCab ), nTamNota+nDecNota ) + Space(2)
				cDescCab    := cDescCab + cTitCab
				
				nPosIniNota := Len(cDescCab) - (nTamNota+nDecNota) - 2
				
				If TRB->APFALT == "4" .and. ! JBQ->JBQ_TIPO == "2"
					cDescCab := cDescCab + STR0040 + "ABN "// "FT "
				EndIf
				
				Aadd(aAvaliacao, { JBQ->JBQ_ITEM, nPosIniNota })
				
			endif
			                                                   
			dbSelectArea("JBQ")
			dbSkip()                                                   
			
		EndDo
	EndIf
	
	cImpHabili := Iif(Empty(TRB->HABILI), " ", " - " + STR0045 + Posicione("JDK",1,xFilial("JDK") + TRB->HABILI,"JDK_DESC"))
	
	If li > 55 .or. cCurso <> TRB->CURSO .or. cRA <> TRB->RA .or. cCurAnt <> TRB->CURVIG
		cCurAnt     := TRB->CURVIG
		cTurAnt     := TRB->TURMA
		// Verifica se eh somente quebra de pagina e anota "continua..." no rodape.
		if cCurso == TRB->CURSO .and. cRA == TRB->RA
			@ li,000 psay STR0015 //"continua..."
		elseif lRodape
			@ li++,000 PSAY __PrtThinLine()
			@ li++,000 PSAY STR0039+if(cApFalt == "4",STR0042,"")
			@ li++,000 PSAY __PrtThinLine()
			Roda( 0, '', _cTamanho )
		endif

		If cRA <> TRB->RA .or. ACACurPad( JBE->JBE_CODCUR ) <> TRB->CURSO
			JBE->( dbSetOrder(1) )	// JBE_FILIAL+JBE_NUMRA+JBE_CODCUR+JBE_PERLET+JBE_TURMA
			JBE->( dbSeek(xFilial("JBE")+TRB->RA ) )
		
			cUltPer := ''
			nRecJBE := JBE->( Recno() )
		
			while JBE->( !eof() ) .and. JBE->( JBE_FILIAL+JBE_NUMRA ) == xFilial("JBE")+TRB->RA
			
				if ACACurPad( JBE->JBE_CODCUR ) == TRB->CURSO .and. ( JBE->JBE_SITUAC == '2' .or. JBE->JBE_ATIVO + JBE->JBE_SITUAC == "21" ) .and. (JBE->JBE_ANOLET + JBE->JBE_PERIOD > cUltPer .or. (JBE->JBE_ANOLET + JBE->JBE_PERIOD = cUltPer .and. JBE->JBE_ATIVO $ "125"))
					cUltPer := JBE->JBE_ANOLET + JBE->JBE_PERIOD
					nRecJBE := JBE->( Recno() )
				endif
			
				JBE->( dbSkip() )
			end
		
			JBE->( dbGoTo( nRecJBE ) )			
		EndIf  
		
        
		JAH->( dbSetOrder(1) )
		JAH->( dbSeek(xFilial("JAH")+JBE->JBE_CODCUR))
		
		Cabec(titulo,"","",nomeprog,_cTamanho,IIF(aReturn[4]==1,15,18),,, if( ExistBlock("ACALogo"), U_ACALogo( TRB->UNIDADE ), nil ) )
		li := 06
		
		lRodape	:= .T.
		
		if cCurso == TRB->CURSO .and. cRA == TRB->RA .and. cCurAnt ==TRB->CURVIG
			@ li,000 psay STR0016 //"...continuação"
			li++
		endif
		@ li,000 PSAY Left( STR0017 + Alltrim(TRB->RA) + " - " + TRB->NOME, 88 ) //"ALUNO: "
		@ li,090 PSAY STR0018 + Alltrim(JAH->JAH_UNIDAD) + " - " + Alltrim(Posicione("JA3",1,xFilial("JA3")+JAH->JAH_UNIDAD,"JA3_DESLOC")) //"UNIDADE: "
		li++
		@ li,000 PSAY STR0019 + Alltrim(JAH->JAH_CURSO) + "/" + Alltrim(JBE->JBE_CODCUR) + " - " + Posicione("JAF",1,xFilial("JAF")+JAH->JAH_CURSO+JAH->JAH_VERSAO,"JAF_DESMEC") //"CURSO: "
		li++
		@ li,000 PSAY STR0021 + JBE->JBE_PERLET //"SERIE: "
		@ li,030 PSAY STR0022 + JBE->JBE_TURMA //"TURMA: "
		@ li,060 PSAY STR0020 + Tabela("F5",JAH->JAH_TURNO,.F.) //"TURNO: "
		@ li,090 PSAY STR0023 + JBE->JBE_PERIOD+'/'+JBE->JBE_ANOLET //"SEMESTRE: "           

		cTipoMat  := Upper(" - " + Tabela( "FW", JBE->JBE_TIPO, .F. ))
		
		if JBE->( JBE_ATIVO+JBE_SITUAC ) == "21"
			@ li,180 PSAY STR0011 + Upper(Alltrim(cPreMat))+cTipoMat // "SITUACAO: "
		else
			@ li,180 PSAY STR0011 + Upper(Alltrim(aSituacs[if(Empty(JBE->JBE_ATIVO), 1, aScan(aSituacs,{ |x| x[2] == JBE->JBE_ATIVO } ) ),3])) + iif( JBE->JBE_ATIVO $ "12 ", cTipoMat, "" )	// "SITUACAO: "
		endif
		
		li++
		@ li,000 PSAY __PrtThinLine()
		li++
		@ li,000 PSAY PADC(STR0024,220) //"SUJEITO A ALTERAÇÕES! NÃO É VÁLIDO COMO HISTÓRICO!"
		li++
		@ li,000 PSAY __PrtThinLine()
		li++
		
		if TRB->REGIME == "002"	// Semestral
			@ li,000 PSAY Alltrim(Str(Val(TRB->PERIOD),2,0)) + STR0025 + TRB->ANOLET + ' - ' + Alltrim(Str(Val(TRB->SERIE),2,0)) + STR0026 +;
			" - " + STR0046 + TRB->CURVIG + cImpHabili + " - " + STR0048 + TRB->TURMA //"o. Semestre de "###"o Período Letivo"###"Curso Vigente: "###"Turma: "### "Habilitacao: "
		else
			@ li,000 PSAY STR0027 + TRB->ANOLET + ' - ' + Alltrim(Str(Val(TRB->SERIE),2,0)) + STR0026 +;
			" - " + STR0046 + TRB->CURVIG + cImpHabili + " - " + STR0048 + TRB->TURMA //"Ano de "###"o Período Letivo"###"Curso Vigente: "###"Turma: "###"Habilitacao: "
		endif
		li++
		
		@ li,000 PSAY __PrtThinLine()
		li++
		
		@ li,000 PSAY cDescCab + STR0028 + PadL( STR0041, TamSX3( "JCH_QTD" )[1] ) + PadL( "ABN ", 6 ) + If(TRB->APFALT=="4","", PadL( STR0043, 4 )) + STR0044 //"Media  TFT LFT  Sit.Final               Professor             Unidade         Curso  Serie Turma Turno"
		cControle  := cDescCab + STR0028 + PadL( STR0041, TamSX3( "JCH_QTD" )[1] ) + PadL( "ABN ", 6 ) + If(TRB->APFALT=="4","", PadL( STR0043, 4 )) + STR0044
		li++
		
		if lAtiv
			@ li,000 PSAY cDescAtiv
			li++
		endif
		
		@ li,000 PSAY __PrtThinLine()
		li++
		
	elseif cCurAnt + cPerlet + cHabili + cAnoLet + cPeriod + cturAnt <> TRB->CURVIG + TRB->SERIE + TRB->HABILI + TRB->ANOLET + TRB->PERIOD + TRB->TURMA
		cTurAnt     := TRB->TURMA
		
		li++
		@ li,000 PSAY __PrtThinLine()
		li++
		
		if TRB->REGIME == "002"	// Semestral
			@ li,000 PSAY Alltrim(Str(Val(TRB->PERIOD),2,0)) + STR0025 + TRB->ANOLET + ' - ' + Alltrim(Str(Val(TRB->SERIE),2,0)) + STR0026 +;
			" - " + STR0046 + TRB->CURVIG + cImpHabili + " - " + STR0048 + TRB->TURMA //"o. Semestre de "###"o Período Letivo"###"Curso Vigente: "###"Turma : "###"Habilitacao: "
		else
			@ li,000 PSAY STR0027 + TRB->ANOLET + ' - ' + Alltrim(Str(Val(TRB->SERIE),2,0)) + STR0026 +;
			" - " + STR0046 + TRB->CURVIG + cImpHabili + " - " + STR0048 + TRB->TURMA //"Ano de "###"o Período Letivo"###"Curso Vigente: "###"Turma: "###"Habilitacao: "
		endif
		li++
		
		@ li,000 PSAY __PrtThinLine()
		li++
		
		@ li,000 PSAY cDescCab + STR0028 + PadL( STR0041, TamSX3( "JCH_QTD" )[1] ) + PadL( "ABN ", 6 ) + If(TRB->APFALT=="4","", PadL( STR0043, 4 )) + STR0044 //"Media  TFT LFT Sit.Final               Professor             Unidade         Curso  Serie Turma Turno"
		cControle  := cDescCab + STR0028 + PadL( STR0041, TamSX3( "JCH_QTD" )[1] ) + PadL( "ABN ", 6 ) + If(TRB->APFALT=="4","", PadL( STR0043, 4 )) + STR0044
		li++
		
		if lAtiv
			@ li,000 PSAY cDescAtiv
			li++
		endif
		
		@ li,000 PSAY __PrtThinLine()
		li++
	endif
	
	if !Empty( TRB->DISPAI ) .and. aScan( aDisPai, TRB->DISPAI ) == 0
		lDisPai := .T.
		aAdd( aDisPai, TRB->DISPAI )

		cCurso  	:= TRB->CURSO
		cRA     	:= TRB->RA
		cDiscip 	:= TRB->DISPAI
		cDisPai 	:= ""
		cPerlet 	:= TRB->SERIE
		cHabili 	:= TRB->HABILI
		cAnolet 	:= TRB->ANOLET
		cPeriod		:= TRB->PERIOD
		cDDiscip	:= Upper(Posicione("JAE",1,xFilial("JAE")+TRB->DISPAI,"JAE_DESC"))
		

		// Verifica se existe disciplina pai associado a um componente curricular
		If TCCanOpen(RetSQLName("JI6")) 
			JHZ->( dbSeek(xFilial("JHZ") + TRB->CURSO + TRB->VERSAO + TRB->SERIE + TRB->HABILI + TRB->DISPAI))

			JI3->( dbSeek(xFilial("JI3") + TRB->CURVIG + TRB->SERIE + TRB->HABILI + JHZ->JHZ_COMP))
			cDDiscip	:= Upper(JI3->JI3_DESC)
	
			JI6->( dbSeek(xFilial("JI6") + TRB->RA + TRB->CURVIG + JHZ->JHZ_COMP))
			cSituacao	:= Upper(JI6->JI6_SITUACAO)
		endif

		
		if JAS->( FieldPos("JAS_PESO") ) > 0 //Peso da disciplina [-Componentes Curriculares-]
			cQuery := "select distinct JC7_DISCIP, JC7_MEDFIM, JC7_SITUAC, JAS_PESO PESO"
		elseif JAE->( FieldPos("JAE_PESO") ) > 0
			cQuery := "select distinct JC7_DISCIP, JC7_MEDFIM, JC7_SITUAC, JAE_PESO PESO"
		else
			cQuery := "select distinct JC7_DISCIP, JC7_MEDFIM, JC7_SITUAC, 1 PESO "
		endif
		cQuery += " from "+ RetSQLName("JC7")+" JC7, "
		cQuery += 			RetSQLName("JAH")+" JAH, "
		cQuery += 			RetSQLName("JAR")+" JAR, "
		cQuery += 			RetSQLName("JAE")+" JAE, "
		cQuery += 			RetSQLName("JAS")+" JAS  "
		cQuery += " where JC7_FILIAL = '"+xFilial("JC7")+"' "
		cQuery += "   and JAH_FILIAL = '"+xFilial("JAH")+"' "
		cQuery += "   and JAR_FILIAL = '"+xFilial("JAR")+"' "
		cQuery += "   and JAE_FILIAL = '"+xFilial("JAE")+"' "
		cQuery += "   and JAS_FILIAL = '"+xFilial("JAS")+"' "
		cQuery += "   and JAE_DISPAI = '"+cDiscip+"' "
		cQuery += "   and JAH_CURSO  = '"+cCurso+"' "
		cQuery += "   and JC7_NUMRA  = '"+cRA+"' "
		cQuery += "   and JC7_CODCUR = JAH_CODIGO "
		cQuery += "   and JC7_PERLET = JC7_PERLET "
		cQuery += "   and JC7_PERLET = '"+cPerLet+"' "
		cQuery += "   and JC7_HABILI = '"+cHabili+"' "
		cQuery += "   and JC7_SITUAC not in ('7','8','9','A') "
		cQuery += "   and JC7_DISCIP = JAE_CODIGO "
		cQuery += "   and JAS_CODDIS = JAE_CODIGO "
		cQuery += "   and JC7_OUTCUR = ' ' "
		cQuery += "   and JAR_CODCUR = JC7_CODCUR "
		cQuery += "   and JAR_PERLET = JC7_PERLET "
		cQuery += "   and JAR_HABILI = JC7_HABILI "
		cQuery += "   and JAR_CODCUR = JAS_CODCUR "
		cQuery += "   and JAR_PERLET = JAS_PERLET "
		cQuery += "   and JAR_HABILI = JAS_HABILI "
		cQuery += "   and JAR_ANOLET = '"+cAnoLet+"' "
		cQuery += "   and JAR_PERIOD = '"+cPeriod+"' "
		cQuery += "   and JC7.D_E_L_E_T_ = ' ' "
		cQuery += "   and JAH.D_E_L_E_T_ = ' ' "
		cQuery += "   and JAR.D_E_L_E_T_ = ' ' "
		cQuery += "   and JAE.D_E_L_E_T_ = ' ' "
		cQuery += "   and JAS.D_E_L_E_T_ = ' ' "
    	
		cQuery += " union "
		
		if JAS->( FieldPos("JAS_PESO") ) > 0 //Peso da disciplina [-Componentes Curriculares-]
			cQuery += "select distinct JC7_DISCIP, JC7_MEDFIM, JC7_SITUAC, JAS_PESO PESO"
		elseif JAE->( FieldPos("JAE_PESO") ) > 0
			cQuery += "select distinct JC7_DISCIP, JC7_MEDFIM, JC7_SITUAC, JAE_PESO PESO"
		else
			cQuery += "select distinct JC7_DISCIP, JC7_MEDFIM, JC7_SITUAC, 1 PESO "
		endif
		cQuery += "  from "+RetSQLName("JC7")+" JC7, "
		cQuery += 			RetSQLName("JAH")+" JAH, "
		cQuery += 			RetSQLName("JAR")+" JAR, "
		cQuery += 			RetSQLName("JAE")+" JAE, "
		cQuery += 			RetSQLName("JAS")+" JAS "
		cQuery += " where JC7_FILIAL = '"+xFilial("JC7")+"' "
		cQuery += "   and JAH_FILIAL = '"+xFilial("JAH")+"' "
		cQuery += "   and JAR_FILIAL = '"+xFilial("JAR")+"' "
		cQuery += "   and JAE_FILIAL = '"+xFilial("JAE")+"' "
		cQuery += "   and JAS_FILIAL = '"+xFilial("JAS")+"' "
		cQuery += "   and JAE_DISPAI = '"+cDiscip+"' "
		cQuery += "   and JAH_CURSO  = '"+cCurso+"' "
		cQuery += "   and JC7_NUMRA  = '"+cRA+"' "
		cQuery += "   and JC7_CODCUR = JAH_CODIGO "
		cQuery += "   and JC7_PERLET = JC7_PERLET "
		cQuery += "   and JC7_PERLET = '"+cPerLet+"' "
		cQuery += "   and JC7_HABILI = '"+cHabili+"' "
		cQuery += "   and JC7_SITUAC not in ('7','8','9','A') "
		cQuery += "   and JC7_DISCIP = JAE_CODIGO "
		cQuery += "   and JAS_CODDIS = JAE_CODIGO "
		cQuery += "   and JAR_CODCUR = JC7_OUTCUR "
		cQuery += "   and JAR_PERLET = JC7_OUTPER "
		cQuery += "   and JAR_HABILI = JC7_OUTHAB "
		cQuery += "   and JAR_CODCUR = JAS_CODCUR "
		cQuery += "   and JAR_PERLET = JAS_PERLET "
		cQuery += "   and JAR_HABILI = JAS_HABILI "
		cQuery += "   and JAR_ANOLET = '"+cAnoLet+"' "
		cQuery += "   and JAR_PERIOD = '"+cPeriod+"' "
		cQuery += "   and JC7.D_E_L_E_T_ = ' ' "
		cQuery += "   and JAH.D_E_L_E_T_ = ' ' "
		cQuery += "   and JAR.D_E_L_E_T_ = ' ' "
		cQuery += "   and JAE.D_E_L_E_T_ = ' ' "
		cQuery += "   and JAS.D_E_L_E_T_ = ' ' "

		cQuery := ChangeQuery( cQuery )
		dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), "DISPAI", .F., .F. )

		//Calcula a media para a disciplina pai
		nMedia := 0
		nPesos := 0
		
		lMedFinPai := .T. 
		
		nTotfaPai := 0 
		nFaPai	  := 0
		while DISPAI->( !eof() )
		
			if DISPAI->JC7_SITUAC $ "1|A" //Nao calcula a media final da disciplina PAI se uma das disciplinas filhas ainda possuir os Status: (1=Cursando; A=A Cursar)
				lMedFinPai := .F. //Nao imprimir media final da disciplina PAI
			endif 
			If !DISPAI->JC7_SITUAC $ "2"  
				lAprov := .F.
				If DISPAI->JC7_SITUAC == "6"
					lExame := .T.
				Endif				
			Endif
			nMedia += DISPAI->JC7_MEDFIM * if(DISPAI->PESO == 0, 1, DISPAI->PESO)
			nPesos += if(DISPAI->PESO == 0, 1, DISPAI->PESO)
			nFaPai := 0
			JCH->( DbSetOrder(2))
			JCH->( DbSeek( xFilial("JCH") + cRa + TRB->CURVIG + cPerLet + cHabili + TRB->TURMA + DISPAI->JC7_DISCIP ))
			While JCH->(!EOF() .AND. JCH_FILIAL + JCH_NUMRA + JCH_CODCUR + JCH_PERLET + JCH_HABILI + JCH_TURMA + JCH_DISCIP == xFilial("JCH") + cRa + TRB->CURVIG + cPerLet + cHabili + TRB->TURMA + DISPAI->JC7_DISCIP )
		   		nFaPai += JCH->JCH_QTD 
		   		JCH->( DbSkip() )
		 	End
			nTotfaPai += nFapai  
			nTotabPai += Iif( JCH->( FieldPos("JCH_ABNQTD") ) > 0,JCH->JCH_ABNQTD,0)
			DISPAI->( dbSkip() )
		end 
		cTotfaPai := padL(nTotfaPai,2)
		cTotabPai := padL(nTotabPai,2)
		if lMedFinPai //Se possui apontamento para todas as disciplinas filhas, entao permite imprimir a media final da Disc. PAI
			nMedia := nMedia / nPesos
		else
			nMedia := 0
		endif
		if ExistBlock("ACAA290a")
			nMedia := U_ACAA290A( nMedia, cCodCur, cPerLet, .T. ) // Criterios de arredondamento
		endif
		
		cMedia := if( lConceito, padL(AllTrim(NotCon(nMedia)),nTamNota+nDecNota), padr(Transform(nMedia,ACPicture("JBS_NOTA")),nTamNota+nDecNota))
		
		DISPAI->( dbCloseArea() )

		if JAS->( FieldPos("JAS_PESO") ) > 0 //Peso da disciplina [-Componentes Curriculares-]
			cQuery := "select distinct JBS_CODCUR CODCUR, JBS_PERLET PERLET, JC7_DISCIP, JBS_CODAVA CODAVA, JBS_NOTA * JAS_PESO NOTA, JBQ_ITEM, ' ' ATIVID "
		elseif JAE->( FieldPos("JAE_PESO") ) > 0
			cQuery := "select distinct JBS_CODCUR CODCUR, JBS_PERLET PERLET, JC7_DISCIP, JBS_CODAVA CODAVA, JBS_NOTA * JAE_PESO NOTA, JBQ_ITEM, ' ' ATIVID "
		else
			cQuery := "select distinct JBS_CODCUR CODCUR, JBS_PERLET PERLET, JC7_DISCIP, JBS_CODAVA CODAVA, JBS_NOTA NOTA, JBQ_ITEM, ' ' ATIVID "
		endif
		cQuery += "  from "+RetSQLName("JBS")+" JBS, "
		cQuery += 			RetSQLName("JBQ")+" JBQ, "
		cQuery += 			RetSQLName("JC7")+" JC7, "
		cQuery += 			RetSQLName("JAH")+" JAH, "
		cQuery += 			RetSQLName("JAR")+" JAR, "
		cQuery += 			RetSQLName("JAE")+" JAE, "
		cQuery += 			RetSQLName("JAS")+" JAS "
		cQuery += " where JBS_FILIAL = '"+xFilial("JBS")+"' "
		cQuery += "   and JBQ_FILIAL = '"+xFilial("JBQ")+"' "
		cQuery += "   and JC7_FILIAL = '"+xFilial("JC7")+"' "
		cQuery += "   and JAH_FILIAL = '"+xFilial("JAH")+"' "
		cQuery += "   and JAR_FILIAL = '"+xFilial("JAR")+"' "
		cQuery += "   and JAE_FILIAL = '"+xFilial("JAE")+"' "
		cQuery += "   and JAS_FILIAL = '"+xFilial("JAS")+"' "
		cQuery += "   and JAE_DISPAI = '"+cDiscip+"' "
		cQuery += "   and JAH_CURSO  = '"+cCurso+"' "
		cQuery += "   and JC7_NUMRA  = '"+cRA+"' "
		cQuery += "   and JC7_CODCUR = JAH_CODIGO "
		cQuery += "   and JC7_PERLET = JC7_PERLET "
		cQuery += "   and JC7_PERLET = '"+cPerLet+"' "
		cQuery += "   and JC7_HABILI = '"+cHabili+"' "
		cQuery += "   and JC7_SITUAC not in ('7','8','9','A') "
		cQuery += "   and JC7_DISCIP = JAE_CODIGO "
		cQuery += "   and JAS_CODDIS = JAE_CODIGO "
		cQuery += "   and JC7_OUTCUR = ' ' "
		cQuery += "   and JAR_CODCUR = JC7_CODCUR "
		cQuery += "   and JAR_PERLET = JC7_PERLET "
		cQuery += "   and JAR_HABILI = JC7_HABILI "
		cQuery += "   and JAR_CODCUR = JAS_CODCUR "
		cQuery += "   and JAR_PERLET = JAS_PERLET "
		cQuery += "   and JAR_HABILI = JAS_HABILI "
		cQuery += "   and JAR_ANOLET = '"+cAnoLet+"' "
		cQuery += "   and JAR_PERIOD = '"+cPeriod+"' "
		cQuery += "   and JBS_NUMRA  = JC7_NUMRA "
		cQuery += "   and JBS_CODCUR = JC7_CODCUR "
		cQuery += "   and JBS_PERLET = JC7_PERLET "
		cQuery += "   and JBS_HABILI = JC7_HABILI "
		cQuery += "   and JBS_TURMA  = JC7_TURMA "
		cQuery += "   and JBS_CODDIS = JC7_DISCIP "
		cQuery += "   and JBQ_CODCUR = JBS_CODCUR "
		cQuery += "   and JBQ_PERLET = JBS_PERLET "
		cQuery += "   and JBQ_HABILI = JBS_HABILI "
		cQuery += "   and JBQ_CODAVA = JBS_CODAVA "
		cQuery += "   and JBS.D_E_L_E_T_ = ' ' "
		cQuery += "   and JBQ.D_E_L_E_T_ = ' ' "
		cQuery += "   and JC7.D_E_L_E_T_ = ' ' "
		cQuery += "   and JAH.D_E_L_E_T_ = ' ' "
		cQuery += "   and JAR.D_E_L_E_T_ = ' ' "
		cQuery += "   and JAE.D_E_L_E_T_ = ' ' "
		cQuery += "   and JAS.D_E_L_E_T_ = ' ' "

		cQuery += " union "

		if JAS->( FieldPos("JAS_PESO") ) > 0 //Peso da disciplina [-Componentes Curriculares-]
			cQuery += "select distinct JBS_CODCUR CODCUR, JBS_PERLET PERLET, JC7_DISCIP, JBS_CODAVA CODAVA, JBS_NOTA * JAS_PESO NOTA, JBQ_ITEM, ' ' ATIVID "
		elseif JAE->( FieldPos("JAE_PESO") ) > 0
			cQuery += "select distinct JBS_CODCUR CODCUR, JBS_PERLET PERLET, JC7_DISCIP, JBS_CODAVA CODAVA, JBS_NOTA * JAE_PESO NOTA, JBQ_ITEM, ' ' ATIVID "
		else
			cQuery += "select distinct JBS_CODCUR CODCUR, JBS_PERLET PERLET, JC7_DISCIP, JBS_CODAVA CODAVA, JBS_NOTA NOTA, JBQ_ITEM, ' ' ATIVID "
		endif
		cQuery += "  from "+RetSQLName("JBS")+" JBS, "
		cQuery +=           RetSQLName("JBQ")+" JBQ, "
		cQuery += 			RetSQLName("JC7")+" JC7, "
		cQuery += 			RetSQLName("JAH")+" JAH, "
		cQuery += 			RetSQLName("JAR")+" JAR, "
		cQuery += 			RetSQLName("JAE")+" JAE, "
		cQuery += 			RetSQLName("JAS")+" JAS "
		cQuery += " where JBS_FILIAL = '"+xFilial("JBS")+"' "
		cQuery += "   and JBQ_FILIAL = '"+xFilial("JBQ")+"' "
		cQuery += "   and JC7_FILIAL = '"+xFilial("JC7")+"' "
		cQuery += "   and JAH_FILIAL = '"+xFilial("JAH")+"' "
		cQuery += "   and JAR_FILIAL = '"+xFilial("JAR")+"' "
		cQuery += "   and JAE_FILIAL = '"+xFilial("JAE")+"' "
		cQuery += "   and JAS_FILIAL = '"+xFilial("JAS")+"' "
		cQuery += "   and JAE_DISPAI = '"+cDiscip+"' "
		cQuery += "   and JAH_CURSO  = '"+cCurso+"' "
		cQuery += "   and JC7_NUMRA  = '"+cRA+"' "
		cQuery += "   and JC7_CODCUR = JAH_CODIGO "
		cQuery += "   and JC7_PERLET = JC7_PERLET "
		cQuery += "   and JC7_PERLET = '"+cPerLet+"' "
		cQuery += "   and JC7_HABILI = '"+cHabili+"' "
		cQuery += "   and JC7_SITUAC not in ('7','8','9','A') "
		cQuery += "   and JC7_DISCIP = JAE_CODIGO "
		cQuery += "   and JAS_CODDIS = JAE_CODIGO "
		cQuery += "   and JAR_CODCUR = JAS_CODCUR "
		cQuery += "   and JAR_PERLET = JAS_PERLET "
		cQuery += "   and JAR_HABILI = JAS_HABILI "
		cQuery += "   and JAR_CODCUR = JC7_OUTCUR "
		cQuery += "   and JAR_PERLET = JC7_OUTPER "
		cQuery += "   and JAR_HABILI = JC7_OUTHAB "
		cQuery += "   and JAR_ANOLET = '"+cAnoLet+"' "
		cQuery += "   and JAR_PERIOD = '"+cPeriod+"' "
		cQuery += "   and JBS_NUMRA  = JC7_NUMRA "
		cQuery += "   and JBS_CODCUR = JC7_OUTCUR "
		cQuery += "   and JBS_PERLET = JC7_OUTPER "
		cQuery += "   and JBS_HABILI = JC7_OUTHAB "
		cQuery += "   and JBS_TURMA  = JC7_OUTTUR "
		cQuery += "   and JBS_CODDIS = JC7_DISCIP "
		cQuery += "   and JBQ_CODCUR = JBS_CODCUR "
		cQuery += "   and JBQ_PERLET = JBS_PERLET "
		cQuery += "   and JBQ_HABILI = JBS_HABILI "
		cQuery += "   and JBQ_CODAVA = JBS_CODAVA "
		cQuery += "   and JBS.D_E_L_E_T_ = ' ' "
		cQuery += "   and JBQ.D_E_L_E_T_ = ' ' "
		cQuery += "   and JC7.D_E_L_E_T_ = ' ' "
		cQuery += "   and JAH.D_E_L_E_T_ = ' ' "
		cQuery += "   and JAR.D_E_L_E_T_ = ' ' "
		cQuery += "   and JAE.D_E_L_E_T_ = ' ' "
		cQuery += "   and JAS.D_E_L_E_T_ = ' ' "
		
		//Verifica se possui apontamentos de notas por Atividades
		cQuery += " union "
				
		if JAS->( FieldPos("JAS_PESO") ) > 0 //Peso da disciplina [-Componentes Curriculares-]
			cQuery += "select distinct JDC_CODCUR CODCUR, JDC_PERLET PERLET, JC7_DISCIP, JDC_CODAVA CODAVA, JDC_NOTA * JAS_PESO NOTA, JBQ_ITEM, JDC_ATIVID ATIVID "
		elseif JAE->( FieldPos("JAE_PESO") ) > 0
			cQuery += "select distinct JDC_CODCUR CODCUR, JDC_PERLET PERLET, JC7_DISCIP, JDC_CODAVA CODAVA, JDC_NOTA * JAE_PESO NOTA, JBQ_ITEM, JDC_ATIVID ATIVID "
		else
			cQuery += "select distinct JDC_CODCUR CODCUR, JDC_PERLET PERLET, JC7_DISCIP, JDC_CODAVA CODAVA, JDC_NOTA NOTA, JBQ_ITEM, JDC_ATIVID ATIVID "
		endif
		cQuery += "  from "+RetSQLName("JDC")+" JDC, "
		cQuery += 			RetSQLName("JBQ")+" JBQ, "
		cQuery += 			RetSQLName("JC7")+" JC7, "
		cQuery += 			RetSQLName("JAH")+" JAH, "
		cQuery += 			RetSQLName("JAR")+" JAR, "
		cQuery += 			RetSQLName("JAE")+" JAE, "
		cQuery += 			RetSQLName("JAS")+" JAS "
		cQuery += " where JDC_FILIAL = '"+xFilial("JDC")+"' "
		cQuery += "   and JBQ_FILIAL = '"+xFilial("JBQ")+"' "
		cQuery += "   and JC7_FILIAL = '"+xFilial("JC7")+"' "
		cQuery += "   and JAH_FILIAL = '"+xFilial("JAH")+"' "
		cQuery += "   and JAR_FILIAL = '"+xFilial("JAR")+"' "
		cQuery += "   and JAE_FILIAL = '"+xFilial("JAE")+"' "
		cQuery += "   and JAS_FILIAL = '"+xFilial("JAS")+"' "
		cQuery += "   and JAE_DISPAI = '"+cDiscip+"' "
		cQuery += "   and JAH_CURSO  = '"+cCurso+"' "
		cQuery += "   and JC7_NUMRA  = '"+cRA+"' "
		cQuery += "   and JC7_CODCUR = JAH_CODIGO "
		cQuery += "   and JC7_PERLET = JC7_PERLET "
		cQuery += "   and JC7_PERLET = '"+cPerLet+"' "
		cQuery += "   and JC7_HABILI = '"+cHabili+"' "
		cQuery += "   and JC7_SITUAC not in ('7','8','9','A') "
		cQuery += "   and JC7_DISCIP = JAE_CODIGO "
		cQuery += "   and JAS_CODDIS = JAE_CODIGO "
		cQuery += "   and JC7_OUTCUR = ' ' "
		cQuery += "   and JAR_CODCUR = JC7_CODCUR "
		cQuery += "   and JAR_PERLET = JC7_PERLET "
		cQuery += "   and JAR_HABILI = JC7_HABILI "
		cQuery += "   and JAR_CODCUR = JAS_CODCUR "
		cQuery += "   and JAR_PERLET = JAS_PERLET "
		cQuery += "   and JAR_HABILI = JAS_HABILI "
		cQuery += "   and JAR_ANOLET = '"+cAnoLet+"' "
		cQuery += "   and JAR_PERIOD = '"+cPeriod+"' "
		cQuery += "   and JDC_NUMRA  = JC7_NUMRA "
		cQuery += "   and JDC_CODCUR = JC7_CODCUR "
		cQuery += "   and JDC_PERLET = JC7_PERLET "
		cQuery += "   and JDC_HABILI = JC7_HABILI "
		cQuery += "   and JDC_TURMA  = JC7_TURMA "
		cQuery += "   and JDC_CODDIS = JC7_DISCIP "
		cQuery += "   and JBQ_CODCUR = JDC_CODCUR "
		cQuery += "   and JBQ_PERLET = JDC_PERLET "
		cQuery += "   and JBQ_HABILI = JDC_HABILI "
		cQuery += "   and JBQ_CODAVA = JDC_CODAVA "
		cQuery += "   and JDC.D_E_L_E_T_ = ' ' "
		cQuery += "   and JBQ.D_E_L_E_T_ = ' ' "
		cQuery += "   and JC7.D_E_L_E_T_ = ' ' "
		cQuery += "   and JAH.D_E_L_E_T_ = ' ' "
		cQuery += "   and JAR.D_E_L_E_T_ = ' ' "
		cQuery += "   and JAE.D_E_L_E_T_ = ' ' "
		cQuery += "   and JAS.D_E_L_E_T_ = ' ' "

		cQuery += " union "

		if JAS->( FieldPos("JAS_PESO") ) > 0 //Peso da disciplina [-Componentes Curriculares-]
			cQuery += "select distinct JDC_CODCUR CODCUR, JDC_PERLET PERLET, JC7_DISCIP, JDC_CODAVA CODAVA, JDC_NOTA * JAS_PESO NOTA, JBQ_ITEM, JDC_ATIVID ATIVID "
		elseif JAE->( FieldPos("JAE_PESO") ) > 0
			cQuery += "select distinct JDC_CODCUR CODCUR, JDC_PERLET PERLET, JC7_DISCIP, JDC_CODAVA CODAVA, JDC_NOTA * JAE_PESO NOTA, JBQ_ITEM, JDC_ATIVID ATIVID "
		else
			cQuery += "select distinct JDC_CODCUR CODCUR, JDC_PERLET PERLET, JC7_DISCIP, JDC_CODAVA CODAVA, JDC_NOTA NOTA, JBQ_ITEM, JDC_ATIVID ATIVID "
		endif
		cQuery += "  from "+RetSQLName("JDC")+" JDC, "
		cQuery +=           RetSQLName("JBQ")+" JBQ, "
		cQuery += 			RetSQLName("JC7")+" JC7, "
		cQuery += 			RetSQLName("JAH")+" JAH, "
		cQuery += 			RetSQLName("JAR")+" JAR, "
		cQuery += 			RetSQLName("JAE")+" JAE, "
		cQuery += 			RetSQLName("JAS")+" JAS "
		cQuery += " where JDC_FILIAL = '"+xFilial("JDC")+"' "
		cQuery += "   and JBQ_FILIAL = '"+xFilial("JBQ")+"' "
		cQuery += "   and JC7_FILIAL = '"+xFilial("JC7")+"' "
		cQuery += "   and JAH_FILIAL = '"+xFilial("JAH")+"' "
		cQuery += "   and JAR_FILIAL = '"+xFilial("JAR")+"' "
		cQuery += "   and JAE_FILIAL = '"+xFilial("JAE")+"' "
		cQuery += "   and JAS_FILIAL = '"+xFilial("JAS")+"' "
		cQuery += "   and JAE_DISPAI = '"+cDiscip+"' "
		cQuery += "   and JAH_CURSO  = '"+cCurso+"' "
		cQuery += "   and JC7_NUMRA  = '"+cRA+"' "
		cQuery += "   and JC7_CODCUR = JAH_CODIGO "
		cQuery += "   and JC7_PERLET = JC7_PERLET "
		cQuery += "   and JC7_PERLET = '"+cPerLet+"' "
		cQuery += "   and JC7_HABILI = '"+cHabili+"' "
		cQuery += "   and JC7_SITUAC not in ('7','8','9','A') "
		cQuery += "   and JC7_DISCIP = JAE_CODIGO "
		cQuery += "   and JAS_CODDIS = JAE_CODIGO "
		cQuery += "   and JAR_CODCUR = JC7_OUTCUR "
		cQuery += "   and JAR_PERLET = JC7_OUTPER "
		cQuery += "   and JAR_HABILI = JC7_OUTHAB "
		cQuery += "   and JAR_CODCUR = JAS_CODCUR "
		cQuery += "   and JAR_PERLET = JAS_PERLET "
		cQuery += "   and JAR_HABILI = JAS_HABILI "
		cQuery += "   and JAR_ANOLET = '"+cAnoLet+"' "
		cQuery += "   and JAR_PERIOD = '"+cPeriod+"' "
		cQuery += "   and JDC_NUMRA  = JC7_NUMRA "
		cQuery += "   and JDC_CODCUR = JC7_OUTCUR "
		cQuery += "   and JDC_PERLET = JC7_OUTPER "
		cQuery += "   and JDC_HABILI = JC7_OUTHAB "
		cQuery += "   and JDC_TURMA  = JC7_OUTTUR "
		cQuery += "   and JDC_CODDIS = JC7_DISCIP "
		cQuery += "   and JBQ_CODCUR = JDC_CODCUR "
		cQuery += "   and JBQ_PERLET = JDC_PERLET "
		cQuery += "   and JBQ_HABILI = JDC_HABILI "
		cQuery += "   and JBQ_CODAVA = JDC_CODAVA "
		cQuery += "   and JDC.D_E_L_E_T_ = ' ' "
		cQuery += "   and JBQ.D_E_L_E_T_ = ' ' "
		cQuery += "   and JC7.D_E_L_E_T_ = ' ' "
		cQuery += "   and JAH.D_E_L_E_T_ = ' ' "
		cQuery += "   and JAR.D_E_L_E_T_ = ' ' "
		cQuery += "   and JAE.D_E_L_E_T_ = ' ' "
		cQuery += "   and JAS.D_E_L_E_T_ = ' ' "
		cQuery += " order by CODAVA "
		
		cQuery := ChangeQuery( cQuery )
		dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), "DISPAI", .F., .F. )
		
		aDiscFl   := {}
		
		while DISPAI->( !eof() )
			cCodAva	:= DISPAI->CODAVA
			nNota	:= 0
			cCodCur	:= DISPAI->CODCUR
			cPerLet	:= DISPAI->PERLET
			while DISPAI->( !eof() .and. CODAVA == cCodAva )
				nNota	+= DISPAI->NOTA
				cItem	:= DISPAI->JBQ_ITEM	
				cAtivid := DISPAI->ATIVID
				if !Empty(DISPAI->ATIVID)
					nElem := aScan( aChaveAtiv, { |x| x[1] == DISPAI->(CODAVA+ATIVID) } )
					if nElem > 0
						nPesoAtiv := aChaveAtiv[nElem][2]
					else
						nPesoAtiv := 1
					endif
					AADD( aDiscFl, {cItem+DISPAI->ATIVID, DISPAI->NOTA, DISPAI->CODAVA, DISPAI->CODCUR, DISPAI->PERLET, nPesos, nPesoAtiv} )
				else
					AADD( aDiscFl, {cItem, DISPAI->NOTA, DISPAI->CODAVA, DISPAI->CODCUR, DISPAI->PERLET, nPesos} )
				end
				if ( !Empty(cAtivid) ) .and. ( Ascan(aNotas, { |x| x[3] == cItem+cAtivid }) == 0 )
					aAdd( aNotas, { cCodAva, if( lConceito, padL( AllTrim(NotCon(nNota)), nTamNota+nDecNota), padl( Transform( nNota, ACPicture("JBS_NOTA")),nTamNota+nDecNota)), cItem+cAtivid } )
				elseif Ascan(aNotas, { |x| x[3] == cItem }) == 0
					aAdd( aNotas, { cCodAva, if( lConceito, padL( AllTrim(NotCon(nNota)), nTamNota+nDecNota), padl( Transform( nNota, ACPicture("JBS_NOTA")),nTamNota+nDecNota)), cItem } )
				endif
				DISPAI->( dbSkip() )
			end		
			nNota := nNota / nPesos
			if ExistBlock("ACAA290a")
				nNota := U_ACAA290A( nNota, cCodCur, cPerLet, .F. ) // Criterios de arredondamento
			endif
		end

		DISPAI->( dbCloseArea() )
		dbSelectArea("JA2")
	else
		lDisPai := .F.
		
		aNotas  := {}
		cCurso  := TRB->CURSO
		cRA     := TRB->RA
		cDiscip := TRB->DISCIP
		cDisPai := TRB->DISPAI
		cPerlet := TRB->SERIE
		cHabili := TRB->HABILI
		cAnolet := TRB->ANOLET
		cPeriod := TRB->PERIOD
		
		dbSelectArea("TRB")
		
		cLimFal		:= ACAW290Lim( cCodCur, cPerCur, cHabCur, cTurma, TRB->DISCIP,TRB->MATPRF,TRB->RA)

		dbSelectArea("TRB")
				
		cDDiscip	:= Upper(TRB->DDISCIP)
		cSituacao   := Upper(Tabela("F3",TRB->SITUACAO,.F.))
		cSituacao	:= if(TRB->SITUACAO == "008", "TRF", cSituacao)
		cMedia      := If(TRB->SITFINAL $ "79A",PadL(STR0049,nTamNota+nDecNota),If( lConceito, if(Empty(TRB->MEDCON),PADL(AllTrim(NotCon(TRB->MEDIA)),nTamNota+nDecNota),PADL(AllTrim(TRB->MEDCON),nTamNota+nDecNota)), PADr(Transform( TRB->MEDIA, ACPicture("JBS_NOTA") ),nTamNota+nDecNota) ))	// N/D
		cCodSit     := TRB->SITUACAO
		cSitFinal   := TRB->SITFINAL
		cApFalt     := TRB->APFALT
		cNomeProf	:= Left( AcNomeProf( TRB->MATPRF ), 20 )
		cOutCur		:= TRB->OUTCUR
		cOutPer		:= TRB->OUTPER
		cOutHab     := TRB->OUTHAB
		cOutTur		:= TRB->OUTTUR
		if !Empty( TRB->OUTCUR )
			JAH->( dbSetOrder(1) )
			JAH->( dbSeek( xFilial("JAH")+TRB->OUTCUR ) )
			
			cOutUni	:= Left( Posicione( "JA3", 1, xFilial("JA3")+JAH->JAH_UNIDAD, "JA3_DESLOC" ), 15 )
			cOutTno	:= Left( Tabela( "F5", JAH->JAH_TURNO ), 10 )
		else
			cOutUni	:= Space( 15 )
			cOutTno	:= Space( 10 )
		endif
		
		JBQ->( dbSetOrder(3) )
		JDA->( dbSetOrder(5) )
	
		dDataFim := Posicione("JAR",1,xFilial("JAR") + cCodCur + cPerCur + cHabCur,"JAR_DATA2")
		
		While TRB->(!Eof()) .and. cRA == TRB->RA .and. cDiscip == TRB->DISCIP .and. cPerlet == TRB->SERIE .And. cHabili == TRB->HABILI .and. cAnolet == TRB->ANOLET .and. cPeriod== TRB->PERIOD .and. cCurAnt ==TRB->CURVIG .and. (cTurma == TRB->TURMA .or. cTURMA == TRB->OUTTUR)
	
			//posicionamento do JAS
			JAS->( dbSetOrder(2) )
			JAS->( dbSeek(xFilial("JAS")+cCodCur+cPerlet+cHabili+cDiscip) )			
			JBQ->( dbSeek( xFilial("JBQ")+cCodCur+cPerCur+cHabCur ) )
			cCodAva := If(Empty(TRB->CODAVA),JBQ->JBQ_CODAVA,TRB->CODAVA)
			while JBQ->( !eof() ) .and. JBQ->( JBQ_FILIAL+JBQ_CODCUR+JBQ_PERLET+JBQ_HABILI ) == xFilial("JBQ")+cCodCur+cPerCur+cHabCur
			
			if ( ( JBQ->JBQ_TIPO == "4" ) == ( JAS->JAS_TIPNOT <> "1" ) ) 
				cSitNota := PadL("",nTamNota+nDecNota)
			else
				if TRB->COMPAR == "2"
					cSitNota := cNc
				elseif dDataBase <= JBQ->JBQ_DTAPON
					cSitNota := PadL(STR0049,nTamNota+nDecNota)		// N/D
				elseif dDataBase < dDataFim
					cSitNota := PadL(STR0047,nTamNota+nDecNota)		// A/N
				else
					cSitNota := cNc
					cSitNota := Iif(TRB->SITFINAL == "6" .and. JBQ->JBQ_TIPO == "2", cSitNota, PadL(STR0049,nTamNota+nDecNota))	// N/D
				endif
	         endif
	
				JDA->( dbSeek( xFilial("JDA")+cCodCur+cPerCur+cHabCur+cTurma+JBQ->JBQ_CODAVA+TRB->DISCIP ) )
				while JDA->( !eof() ) .and. JDA->( JDA_FILIAL+JDA_CODCUR+JDA_PERLET+JDA_HABILI+JDA_TURMA+JDA_CODAVA+JDA_CODDIS ) == xFilial("JDA")+cCodCur+cPerCur+cHabCur+cTurma+JBQ->JBQ_CODAVA+TRB->DISCIP
					
					nElem := Ascan(aNotas, { |x| x[1] == JDA->JDA_CODAVA+JDA->JDA_ATIVID })
	
					If Empty( nElem )
						cItem := JBQ->JBQ_ITEM
						
						JDC->( dbSeek( xFilial("JDC")+TRB->RA+cCodCur+cPerCur+cHabCur+cTurma+TRB->DISCIP+JDA->JDA_CODAVA+JDA->JDA_ATIVID ) )
					
						If JDC->( Found() ) .and. ( JDC->JDC_COMPAR == "1" .or. !Empty(JDC->JDC_DTCHAM) ) .and. TRB->SITFINAL <> "8"
							Aadd(aNotas, { JDA->JDA_CODAVA+JDA->JDA_ATIVID, Iif(lconceito, PADL(AllTrim(NotCon(JDC->JDC_NOTA)),nTamNota+nDecNota), PADl(Transform(JDC->JDC_NOTA, ACPicture("JDC_NOTA")),nTamNota+nDecNota)), cItem+JDA->JDA_ATIVID })
						Else
							if JDC->JDC_COMPAR == "2"
								cSitNota := cNc
							endif
							Aadd(aNotas, { JDA->JDA_CODAVA+JDA->JDA_ATIVID, cSitNota, cItem+JDA->JDA_ATIVID })
						EndIf
					Endif
					
					JDA->( dbSkip() )
				end
				
				JBQ->( dbSkip() )  
				cSitNota:= " "

			end
			
			if cApFalt == "4"
				
				cQuery := "SELECT "+cStrQry+" FROM "
				cQuery += "	" + RetSQLName("JCH")+" JCH WHERE "
				cQuery += "	JCH.JCH_FILIAL = '" + xFilial("JCH") +"' and "
				cQuery += "	JCH.JCH_NUMRA  = '" + cRA +"' and "
				cQuery += "	JCH.JCH_CODCUR = '" + cCodCur +"'and "
				cQuery += " JCH.JCH_PERLET = '" + cPerCur +"' and "
				cQuery += " JCH.JCH_HABILI = '" + cHabCur +"' and "
				cQuery += " JCH.JCH_TURMA  = '" + cTurma +"' and "
				cQuery += " JCH.JCH_DISCIP = '" + cDiscip +"' and "
				cQuery += " JCH.JCH_CODAVA = '" + cCodAva +"' and "
				cQuery += "	JCH.JCH_TIPO <> '2' and "
				cQuery += "	JCH.D_E_L_E_T_ <> '*' "
				cQuery += " GROUP BY JCH_FILIAL, JCH_NUMRA, JCH_CODCUR, JCH_PERLET, JCH_HABILI, JCH_TURMA, JCH_DISCIP"
				
				cQuery := ChangeQuery( cQuery )
				
				if Select("FLT") > 0
					dbSelectArea("FLT")
					dbCloseArea()
				endif
				
				dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"FLT", .F., .T.)

				SX3->(dbSetOrder(2))
				SX3->(dBSeek("JCH_QTD"))

				TcSetField( "FLT", "FALTA", "N", SX3->X3_TAMANHO, SX3->X3_DECIMAL)

				//Abono de Faltas
				if JCH->( FieldPos("JCH_ABNQTD") ) > 0
					TcSetField( "FLT", "ABONO", "N", SX3->X3_TAMANHO, SX3->X3_DECIMAL)
				endif

				cFaltas     := " "+Str( FLT->FALTA, SX3->X3_TAMANHO, SX3->X3_DECIMAL)

				//Abono de Faltas
				if JCH->( FieldPos("JCH_ABNQTD") ) > 0
					cAbona      :=  Str(FLT->ABONO, SX3->X3_TAMANHO, SX3->X3_DECIMAL )
				endif
				                
				dbSelectArea("FLT")
				dbCloseArea()
					
			EndIf
			
			nElem := Ascan(aNotas, { |x| x[1] == cCodAva })
	
			If Empty(nElem)
				
				dbSelectArea("JBQ")
				cItem := Posicione("JBQ", 3, xFilial("JBQ")+cCodCur+cPerCur+cHabCur+TRB->CODAVA,"JBQ_ITEM")
				cTipo := JBQ->JBQ_TIPO
	
				if ( ( JBQ->JBQ_TIPO == "4" ) == ( JAS->JAS_TIPNOT <> "1" ) ) 
						cSitNota := PadL("",nTamNota+nDecNota)
				else
				if TRB->COMPAR == "2"
					cSitNota := cNc
				elseif dDataBase <= JBQ->JBQ_DTAPON
					cSitNota := PadL(STR0049,nTamNota+nDecNota)		// N/D
				elseif dDataBase < dDataFim
					cSitNota := PadL(STR0047,nTamNota+nDecNota)		// A/N
				else
					cSitNota := cNc
					cSitNota := Iif(TRB->SITFINAL == "6" .and. JBQ->JBQ_TIPO == "2", cSitNota, PadL(STR0049,nTamNota+nDecNota))	// N/D
				endif
				endif	
				
				If (TRB->COMPAR == "1" .or. !Empty(TRB->DTCHAM)) .and. TRB->SITFINAL <> "8"
					Aadd(aNotas, { cCodAva, Iif( lConceito, PADL(AllTrim(TRB->CONCEI),nTamNota+nDecNota), PADl(Transform(TRB->NOTA, ACPicture("JBS_NOTA")),nTamNota+nDecNota))+if(cApFalt == "4" .and. ! cTipo=="2",cFaltas+Space(1)+cAbona,cAbona), cItem })
				Else
					Aadd(aNotas, { cCodAva, cSitNota+if(cApFalt == "4" .and. ! cTipo=="2",cFaltas+Space(1)+cAbona,cAbona), cItem })
				EndIf
			Endif
			
			If Ascan(aNotas, { |x| x[1] == STR0050 }) == 0
				Aadd(aNotas, { STR0050, iif( TRB->AMG > 0 .and. TRB->SITFINAL != "8", Padl(Transform(TRB->AMG, ACPicture("JBS_NOTA")),nTamNota+nDecNota), PadL(STR0049,nTamNota+nDecNota) ), STR0050 })
			Endif		
			
		    if !lWeb
		    	IncRegua()
		    endif	
			
			dbSelectArea("TRB")
			dbSkip()

			If TRB->SITUACAO <> cCodSit
			   EXIT
			EndIf
		EndDo
	endif
	
	If TCCanOpen(RetSQLName("JI6")) 
	
		if Empty(cDisPai) .and. lDisPai //Se for disciplina pai
			//Imprime o codigo do componente
			@ li,000 PSAY Left( Alltrim(JI3->JI3_COMP) +" "+ Alltrim(cDDiscip), 60 )
		elseif !Empty(cDisPai) .and. !lDisPai //Disciplina Filha
			@ li,000 PSAY Left( "  " + Alltrim(cDiscip)+" "+ Alltrim(cDDiscip), 60 )
		else //Disciplina unica, nao tem pai
			//Imprime o codigo do componente
			@ li,000 PSAY Left( Alltrim(JAS->JAS_COMP) +" "+ Alltrim(cDiscip) +" "+Alltrim(cDDiscip), 60 )
		endif
	else
		@ li,000 PSAY Left( if( !Empty(cDisPai),"  ","" )+Alltrim(cDiscip)+" "+Alltrim(cDDiscip), 60 )
	endif
	
	if !lDisPai
		@ li,062 PSAY Left(cSituacao,3)
	endif

	JBQ->(dbSetOrder(1))
	For nA := 1 To Len(aAvaliacao)
		nElem := Ascan(aNotas, { |x| x[3] == aAvaliacao[nA][1] })
		JBQ->(dbSeek(xFilial("JBQ")+cCodCur+cPerCur+cHabCur+Left(aAvaliacao[nA][1], TamSX3("JBQ_ITEM")[1] )))
		cTipo := JBQ->JBQ_TIPO

		If Empty(nElem) .and. cApFalt == "4" .and. !lDisPai
			cQuery := "SELECT "+cStrQry+" FROM "
			cQuery += "	" + RetSQLName("JCH")+" JCH WHERE "
			cQuery += "	JCH.JCH_FILIAL = '" + xFilial("JCH") +"' and "
			cQuery += "	JCH.JCH_NUMRA  = '" + cRA +"' and "
			cQuery += "	JCH.JCH_CODCUR = '" + cCodCur +"'and "
			cQuery += " JCH.JCH_PERLET = '" + cPerCur +"' and "
			cQuery += " JCH.JCH_HABILI = '" + cHabCur +"' and "
			cQuery += " JCH.JCH_TURMA  = '" + cTurma +"' and "
			cQuery += " JCH.JCH_DISCIP = '" + cDiscip +"' and "
			cQuery += " JCH.JCH_CODAVA = '" + JBQ->JBQ_CODAVA +"' and "
			cQuery += "	JCH.JCH_TIPO <> '2' and "
			cQuery += "	JCH.D_E_L_E_T_ <> '*' "
			cQuery += " GROUP BY JCH_FILIAL, JCH_NUMRA, JCH_CODCUR, JCH_PERLET, JCH_HABILI, JCH_TURMA, JCH_DISCIP"
			
			cQuery := ChangeQuery( cQuery )
			
			if Select("FLT") > 0
				dbSelectArea("FLT")
				dbCloseArea()
			endif
			
			dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"FLT", .F., .T.)

			SX3->(dbSetOrder(2))
			SX3->(dBSeek("JCH_QTD"))
			
			TcSetField( "FLT", "FALTA", "N", SX3->X3_TAMANHO, SX3->X3_DECIMAL) 

			if JCH->( FieldPos("JCH_ABNQTD") ) > 0
				TcSetField( "FLT", "ABONO", "N", SX3->X3_TAMANHO, SX3->X3_DECIMAL)  				
			endif
			
			cFaltas     := " "+Str( FLT->FALTA, SX3->X3_TAMANHO, SX3->X3_DECIMAL )
			if JCH->( FieldPos("JCH_ABNQTD") ) > 0
				cAbona      := Str( FLT->ABONO, SX3->X3_TAMANHO, SX3->X3_DECIMAL)
			endif
			
			dbSelectArea("FLT")
			dbCloseArea()
			
		EndIf
		
		if nElem==0
			if ( ( JBQ->JBQ_TIPO == "4" ) == ( JAS->JAS_TIPNOT <> "1" ) ) .or. ( ( JBQ->JBQ_ITEM <> aAvaliacao[nA,1]) == (JAS->JAS_TIPNOT <> "3") )
				cSitNota := PadL(" ",nTamNota+nDecNota)		
			else
				if dDataBase <= JBQ->JBQ_DTAPON
					cSitNota := PadL(STR0049,nTamNota+nDecNota)		// N/D
				elseif dDataBase < dDataFim
						cSitNota := PadL(STR0047,nTamNota+nDecNota)	// A/N
				else
					cSitNota := cNc
					cSitNota := Iif(TRB->SITFINAL == "6" .and. JBQ->JBQ_TIPO == "2", cSitNota, PadL(STR0049,nTamNota+nDecNota))	// N/D
				endif
	      	endif
	  	endif
	
	    if !lDisPai  
			cNota := Iif(Empty(nElem), cSitNota+if(cApFalt == "4" .and. ! cTipo=="2",cFaltas+Space(1)+cAbona,cAbona), aNotas[nElem][2])
		else
			lEncontrou := .F.
		 	// Calculo específico para Disciplina Pai 
		   	nNota  := 0
			nPesos := 0
		    for nD := 1 to Len(aDiscFl) 
		        if aDiscFl[nD][1] == aAvaliacao[nA][1]
					nNota  += aDiscFl[nD][2]
		           	nPesos := aDiscFl[nD][6]
		           	lEncontrou := .T.
		        endif
		    next nD	  

			nNota := nNota / nPesos

   			cAtiv := SubStr(aAvaliacao[nA][1], TamSX3("JBQ_ITEM")[1]+1, 2)
   			//Verifica se pode imprimir a media quando existir disciplina PAI.
   			lPrintMedPai := A270PrintMed( cRa, cCodCur, cPerLet, cHabili, cTurma, TRB->DISPAI, JBQ->JBQ_CODAVA, JBQ->JBQ_ATIVID, cAtiv )

		    if lPrintMedPai
			    cNota := Iif(Empty(nElem), cSitNota+if(cApFalt == "4" .and. ! cTipo=="2",cFaltas+Space(1)+cAbona,cAbona), PADl(Transform(nNota, ACPicture("JBS_NOTA")),nTamNota+nDecNota))
		    else
			    cNota := Space(nTamNota+nDecNota)
		    endif
   			
   			if !lEncontrou
				aMediaPai := Ac270VerMed(cRa, cCodCur, cPerCur, cHabCur, cTurma, cDiscip, JBQ->JBQ_CODAVA)
				if len(aMediaPai) > 0 .and. lPrintMedPai
					nNota := aMediaPai[1]
					cNota := Iif(Empty(nElem), cSitNota+if(cApFalt == "4" .and. ! cTipo=="2",cFaltas+Space(1)+cAbona,cAbona), PADl(Transform(nNota, ACPicture("JBS_NOTA")),nTamNota+nDecNota))
				else
					cNota := Space(nTamNota+nDecNota)
				endif 
			endif
		endif	
        If AT( "FT ABN", cControle ) > 0
        	If !JBQ->JBQ_TIPO == "2"	//Exame
				@ li,aAvaliacao[nA][2] PSAY cNota
			Else
				@ li,aAvaliacao[nA][2] PSAY substr(cNota,1,nTamNota+nDecNota)
			EndIf
		Else
			@ li,aAvaliacao[nA][2] PSAY substr(cNota,1,nTamNota+nDecNota)
		EndIf
	Next nA
    
           	
	If TCCanOpen(RetSQLName("JI6"))
		If lDisPai 
			// Se TIPAPR == '1' (COMPONENTE) imprime a situacao final na mesma linha do componente
			if JI3->JI3_TIPAPR == '1'
				cSitDis := AllTrim( aSitDis[ Max(1, Ascan( aSitDis, { |aBox| aBox[2] = JI6->JI6_SITUAC } )) ][3] )
				@ li, AT( "Media", cControle ) PSAY cMedia //nColuna nTotfaPai
				@ li, AT( "TFT", cControle ) PSAY AllTrim( cTotFaPai ) //nColuna + 5
				@ li, AT( "ABN", cControle ) PSAY AllTrim( cTotabPai ) //nColuna + 9
				@ li, AT( "Sit.Final", cControle ) PSAY Left( Capital( cSitDis ), 22 ) //nColuna + 14
			endif
		else
			@ li, AT( "Media", cControle ) PSAY AllTrim( cMedia ) //nColuna
		endif
	else
		if lTranc
			@ li, AT( "Media", cControle ) PSAY 'N/D' //nColuna    		
		else
			@ li, AT( "Media", cControle ) PSAY AllTrim( cMedia ) //nColuna    				
		endif
		If lDisPai
			
			cDescSitu := Acr270SPai(cRa  ,cDiscip    ,cCurAt     ,cPerAt    ,cHabAt     ,cTurAt    ,lMedFinPai)
			//cDescSitu := Acr270SPai(TRB->RA,TRB->DISPAI,TRB->CURVIG,TRB->SERIE,TRB->HABILI,TRB->TURMA,lMedFinPai)
			
			@ li, AT( "TFT", cControle ) PSAY AllTrim( cTotFaPai ) //nColuna + 5 
			@ li, AT( "ABN", cControle ) PSAY AllTrim( cTotabPai ) //nColuna + 9 
			@ li, AT( "Sit.Final", cControle )-1 PSAY cDescSitu
			
		Endif
	endif
		
	if !lDisPai
		cQuery := "SELECT "+cStrQry+" FROM "
		cQuery += "	" + RetSQLName("JCH")+" JCH WHERE "
		cQuery += "	JCH.JCH_FILIAL = '" + xFilial("JCH") +"' and "
		cQuery += "	JCH.JCH_NUMRA  = '" + cRA +"' and "
		cQuery += "	JCH.JCH_CODCUR = '" + cCodCur +"'and "
		cQuery += " JCH.JCH_PERLET = '" + cPerCur +"' and "
		cQuery += " JCH.JCH_HABILI = '" + cHabCur +"' and "
		cQuery += " JCH.JCH_TURMA  = '" + cTurma +"' and "
		cQuery += " JCH.JCH_DISCIP = '" + cDiscip +"' and "
		cQuery += "	JCH.JCH_TIPO  <> '2' and "
		cQuery += "	JCH.D_E_L_E_T_ <> '*' "
		cQuery += " GROUP BY JCH_FILIAL, JCH_NUMRA, JCH_CODCUR, JCH_PERLET, JCH_HABILI, JCH_TURMA, JCH_DISCIP"
		
		cQuery := ChangeQuery( cQuery )
		
		if Select("FLT") > 0
			dbSelectArea("FLT")
			dbCloseArea()
		endif
		
		dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"FLT", .F., .T.)

		SX3->(dbSetOrder(2))
		SX3->(dBSeek("JCH_QTD"))
		
		TcSetField( "FLT", "FALTA", "N", SX3->X3_TAMANHO, SX3->X3_DECIMAL) 

		if JCH->( FieldPos("JCH_ABNQTD") ) > 0
			TcSetField( "FLT", "ABONO", "N", SX3->X3_TAMANHO, SX3->X3_DECIMAL)
		endif
		
		cTotFaltas     := " "+Str( FLT->FALTA, SX3->X3_TAMANHO, SX3->X3_DECIMAL)
        
		If JCH->( FieldPos("JCH_ABNQTD") ) > 0
			cTotAbono      := Str(FLT->ABONO, SX3->X3_TAMANHO, SX3->X3_DECIMAL )
		Else
			cTotAbono      := "  0"
		EndIf
		
		dbSelectArea("FLT")
		dbCloseArea()                        
	
		@ li, AT( "TFT", cControle ) PSAY AllTrim( cTotFaltas ) //nColuna + 5

		If JCH->( FieldPos("JCH_ABNQTD") ) > 0
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Total de Abono de Faltas³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If  !cApFalt == "4"
				@ li, AT( "ABN LFT", cControle ) PSAY AllTrim( cTotAbono ) //nColuna + 9
			Else
				@ li, AT( "ABN  Sit", cControle ) PSAY AllTrim( cTotAbono ) //nColuna + 9
			EndIf
		EndIf
		
		If ! cApFalt == "4"
			@ li, AT( "LFT", cControle )-1 PSAY substr(cValToChar(cLimFal),1,4) //nColuna + 13
		EndIf
		
		cSitDis := AllTrim( aSitDis[ Max(1, Ascan( aSitDis, { |aBox| aBox[2] = cSitFinal } )) ][3] )
		
		If TCCanOpen(RetSQLName("JI6"))
			// Se TIPAPR <> '1' (ITEM A ITEM) imprime a situacao final na frente de cada disciplina
			if aScan( aDisPai, cDisPai ) == 0 .or. JI3->JI3_TIPAPR <> '1'
				@ li, AT( "Sit.Final", cControle ) PSAY Left( Capital( cSitDis ), 22 ) //nColuna + 18
			endif	
		else	
			@ li, AT( "Sit.Final", cControle )-1 PSAY Left( Capital( cSitDis ), 22 ) //nColuna + 18
		endif
		@ li, AT( "Professor", cControle )-1 PSAY cNomeProf //nColuna + 34
		@ li, AT( "Unidade", cControle )-1 PSAY cOutUni // nColuna + 60   
		@ li, AT( "Curso", cControle )-1 PSAY cOutCur // nColuna + 76
		@ li, AT( "Serie", cControle )-1 PSAY cOutPer // nColuna + 84
		@ li, AT( "Turma", cControle )-1 PSAY cOutTur // nColuna + 90
		@ li, AT( "Turno", cControle )-1 PSAY cOutTno // nColuna + 95
	endif
			
	li++
	dbSelectArea("TRB")
	
EndDo

If lRodape
	@ ++li,000 PSAY __PrtThinLine()
	@ ++li,000 PSAY STR0039+if(cApFalt == "4",STR0042,"")
	@ ++li,000 PSAY __PrtThinLine()
	if li < 58
		Roda( 0, '', _cTamanho )
	endif
EndIf

Return Nil



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³WEBNOTF   ºAutor  ³Mauro Pich/Carlos R.º Data ³ 30/01/2006  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Funcao que retorna os dados de notas e faltas de alunos    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ERP e WEB                                                   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ aRet:= WEBNOTF(cNumRA,cALD,cALA,cPLD,cPLA,cOrder,lWeb)     º±±
±±º          ³ aRet-> Array de retorno , quando lWeb for .T.              º±±
±±º          ³ cNumRA -> Numero do RA do aluno                            º±±
±±º          ³ cALD -> Ano Letivo De                                      º±±
±±º          ³ cALA -> Ano Letivo Ate                                     º±±
±±º          ³ cPLD -> Periodo Letivo De                                  º±±
±±º          ³ cPLA -> Periodo Letivo Ate                                 º±±
±±º          ³ cOrder -> Ordem dos dados. Informe quando lWeb for .F.     º±±
±±º          ³ lWeb -> .T. indica chamada via Web, .F. indica chamada     º±±
±±º          ³ do ERP                                                     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³Se esta função for chamada via ERP , eh verificado se o     º±±
±±º          ³podemos utilizar o Top. Neste caso,um cursor chamado BOLETIMº±±
±±º          ³ eh criado e seus dados sao transgeridos para o cursor TRB. º±±
±±º          ³ O mesmo acontece se nao for possível a utilizacao do Top.  º±±
±±º          ³ Se for chamada via Web , um crusor eh gerado e alguns dadosº±±
±±º          ³ sao computados e retornados em um array                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function WEBNOTF(cNumRA,cALD,cALA,cPLD,cPLA,cOrder,lWeb,cProf)

Local cQuery:= ''
Local nN     := 0
Local nNotaExm := 0.0
Local nFaltExm := 0.0
Local aNotPer:= {} //  Notas e faltas por periodo
Local cCurso:= ''
Local cDiscip := ''
Local cAux1:= ''
Local cAux2:= ''
Local cAux3:= ''
Local aSx3Box:= {}
Local cFeriado   := AllTrim(GetMv("MV_ACFERIA"))    // Na tabela F9 (Calendario) - codigo do feriado
Local cFolderName:= ''
Local aAuxRet	 := {}
Local aAulas     := {}
Local aNFRet:= {}
Local FRQMIN  := 0
Local nFRQMin := 0
Local I       := 0
Local ccSerie := ""
Local lOracle := "ORACLE" $ TCGetDB()
Local cCodIns	:= GetMv( "MV_ACCODIN" )


If lWeb
	/* Parte da Web: Monta um cursor para retornar um array de dados */

	cQuery := "SELECT DISTINCT JBS.JBS_CODCUR CURSO , JBS.JBS_PERLET SERIE , JBS.JBS_HABILI HABILI, JBS.JBS_TURMA TURMA  , "
	cQuery += " JC7.JC7_SITDIS SITUACAO, JC7.JC7_MEDFIM MEDIA"
	cQuery += " , JA2.JA2_NUMRA  RA , SRA.RA_NOME  P_NOME , SRA.RA_EMAIL P_EMAIL"
	cQuery += " , JBS.JBS_CODDIS DISCIP , JAE.JAE_DESC DDISCIP , JBS.JBS_CODAVA AVALIACAO"
	cQuery += " , JBS.JBS_NOTA  NOTA , JAE.JAE_DISPAI DISPAI, "
	cQuery += " (SELECT SUM(JCH.JCH_QTD) FROM "+ RetSQLName("JCH")+ " JCH WHERE "
	If !Empty(cProf)
		cQuery += " JBS.JBS_MATPRF = '"+cProf+"' AND "
	EndIf
	cQuery += " JCH.JCH_CODCUR = JBS.JBS_CODCUR AND "
	cQuery += " JCH.JCH_PERLET = JBS.JBS_PERLET AND "
	cQuery += " JCH.JCH_HABILI = JBS.JBS_HABILI AND "
	cQuery += " JCH.JCH_NUMRA = JBS.JBS_NUMRA AND "
	CQuery += " JCH.JCH_TURMA = JBS.JBS_TURMA AND "
	cQuery += " JCH.JCH_DISCIP = JBS.JBS_CODDIS AND "
	cQuery += " JCH.JCH_FILIAL  = '" + xFilial("JCH") + "' AND JCH.D_E_L_E_T_ <> '*' ) FALTA  , JC7.JC7_SITUAC SITFINAL "
	
	cQuery += " FROM " + RetSQLName("JA2") + " JA2 , " + RetSQLName("JAE")+" JAE, "
	cQuery += RetSQLName("JBS")+ " JBS, "+ RetSQLName("JC7")+ " JC7 , "
	cQuery += RetSQLName("SRA")+ " SRA"
	
	/* Veja se precisa utilizar JAR ... , */
	
	If ( cALD != Nil .AND. cALD != '') .AND. ( cALA != Nil .AND. cALA != '')
		cQuery += " , " + RetSQLName("JAR")+ " JAR"
	Endif
	
	cQuery += " WHERE JBS.JBS_NUMRA  = JA2.JA2_NUMRA "
	cQuery += " AND JBS.JBS_CODDIS = JAE.JAE_CODIGO "
	cQuery += " AND JBS.JBS_NUMRA  = JC7.JC7_NUMRA "
	cQuery += " AND JBS.JBS_CODCUR = JC7.JC7_CODCUR "
	cQuery += " AND JBS.JBS_PERLET = JC7.JC7_PERLET "
	cQuery += " AND JBS.JBS_HABILI = JC7.JC7_HABILI "
	cQuery += " AND JBS.JBS_CODDIS = JC7.JC7_DISCIP "
	cQuery += " AND JC7.JC7_NUMRA  = " + ValToSQL(cNumRA)
	cQuery += " AND JC7.JC7_CODPRF =  SRA.RA_MAT "
	
	/* Condicoes que dependem dos parametros.... */
	
	If  ( cALD != Nil .AND. cALD != '') .AND. ( cALA != Nil .AND. cALA != '')
		cQuery += " AND JC7.JC7_CODCUR = JAR.JAR_CODCUR "
		cQuery += " AND JC7.JC7_PERLET = JAR.JAR_PERLET "
		cQuery += " AND JC7.JC7_HABILI = JAR.JAR_HABILI "
		
		/* Aqui faz o filtro do ano */
		
		cQuery += " AND JAR.JAR_ANOLET BETWEEN  " + ValtoSQL(cALD) + " AND " + ValtoSQL(cALA)
	Endif
	
	If ( ( cPLD != Nil .AND. cPLD != '') .AND. ( cPLA != Nil .AND. cPLA != '')  )
		/* Aqui faz o filtro do periodo */
		
		cQuery += " AND JC7.JC7_PERLET BETWEEN  " + ValtoSQL(cPLD) + " AND " + ValtoSQL(cPLA)
		
	Endif
	
	cQuery += " AND JA2.JA2_FILIAL  = '" + xFilial("JA2") + "' AND JA2.D_E_L_E_T_ <> '*' "
	cQuery += " AND JAE.JAE_FILIAL  = '" + xFilial("JAE") + "' AND JAE.D_E_L_E_T_ <> '*' "
	cQuery += " AND JBS.JBS_FILIAL  = '" + xFilial("JBS") + "' AND JBS.D_E_L_E_T_ <> '*' "
	cQuery += " AND JC7.JC7_FILIAL  = '" + xFilial("JC7") + "' AND JC7.D_E_L_E_T_ <> '*' "
	cQuery += " AND SRA.RA_FILIAL  = '" + xFilial("SRA") + "' AND SRA.D_E_L_E_T_ <> '*' "
	
	If ( cALD != Nil .AND. cALD != '') .AND. ( cALA != Nil .AND. cALA != '')
		cQuery += " AND JAR.JAR_FILIAL  = '" + xFilial("JAR") + "' AND JAR.D_E_L_E_T_ <> '*' "
	Endif
	
	cQuery += ' ORDER BY JBS.JBS_CODCUR , JBS.JBS_TURMA , JBS.JBS_CODDIS , JBS.JBS_PERLET, JBS.JBS_HABILI '
	
	OPEN QUERY cQuery  ALIAS "BOLETIM"

	TcSetField("BOLETIM","NOTA","N",nTamNota,nDecNota)
	TcSetField("BOLETIM","FALTA","N",3,0)
	
	DbSelectArea("BOLETIM")
	dbGotop()

	
	While !Eof()
		
		nN     := 0
		nNotaExm := -1.0
		nFaltExm := -1.0
		aNotPer:= {}
		
		nCont  := 0
		
		// Quebra Disciplina
		ccSerie:=Posicione("JAR",1,xFilial("JAR")+BOLETIM->CURSO+SERIE+HABILI,"JAR_DPERLE")
		ccSerie:=Alltrim(SERIE)+" - "+Alltrim(ccSerie)
		If (cDiscip <> BOLETIM->DISCIP)
			
			// Adicionar ao novo elemento do array
			
			aAuxRet:= {}

			AADD(aAuxRet,{BOLETIM->DISCIP,BOLETIM->DDISCIP,Tabela("F3",BOLETIM->SITUACAO,.F.),BOLETIM->P_NOME,BOLETIM->P_EMAIL,ccSerie})
			
			nN:=0
		Endif
		
		cCurso  := BOLETIM->CURSO
		cDiscip := BOLETIM->DISCIP
		
		// Auxiliares para nào precisar voltar os registros
		cAux1:= BOLETIM->DDISCIP
		cAux2:= BOLETIM->SITUACAO
		cAux3:= BOLETIM->SITFINAL
		
		aNotPer:= {} //  Notas e faltas por periodo
		
		DbSelectArea("BOLETIM")
		
		// Este Loop Pega todas as notas e faltas
		While (cDiscip == BOLETIM->DISCIP)
			
			// Vejo se eh a nota e falta do Exame...
			If Posicione("JBQ",3,xFilial("JBQ") + BOLETIM->CURSO + BOLETIM->SERIE + BOLETIM->HABILI + BOLETIM->AVALIACAO ,"JBQ_TIPO") == "2"
				nNotaExm := BOLETIM->NOTA
				nFaltExm := BOLETIM->FALTA
			Else
				FRQMIN:=Posicione("JAS",2,xFilial("JAS") + BOLETIM->CURSO + BOLETIM->SERIE + BOLETIM->HABILI + BOLETIM->DISCIP ,"JAS_FRQMIN")
				ACANUMAULA(@aAulas,cFeriado,BOLETIM->CURSO,BOLETIM->SERIE,BOLETIM->HABILI,BOLETIM->TURMA)
				// NUMERO DE AULAS NA POSICAO 4 DA MATRIZ aAulas
				For I:=1 to Len(aAulas)
					nFRQMin := (FRQMIN*aAulas[I][4])/100
				Next I
				AADD(aNotPer,{BOLETIM->NOTA,BOLETIM->FALTA,BOLETIM->MEDIA,nFRQMin})
			Endif
			
			DbSelectArea("BOLETIM")
			nN++
			DbSkip()
		Enddo
		
		// Coloca as notas e as faltas dos periodos , menos o exame
		AADD(aAuxRet,aNotPer)
		
		// Nota da prova substitutiva ???
		AADD(aAuxRet,{})
		
		// Coloca as notas e as faltas do exame
		If nNotaExm == -1.0
			If 	nFaltExm  == -1.0
				AADD(aAuxRet,{'',''})
			Else
				AADD(aAuxRet,{'',nFaltExm})
			Endif
		Else
			If 	nFaltExm  == -1.0
				AADD(aAuxRet,{nNotaExm,''})
			Else
				AADD(aAuxRet,{nNotaExm,nFaltExm})
			Endif
		Endif
		
		aSx3Box := RetSx3Box( Posicione("SX3", 2, "JC7_SITUAC", "X3CBox()" ),,, 1 )
		
		cFolderName := Upper(AllTrim( aSx3Box[Ascan( aSx3Box, { |aBox| aBox[2] = cAux3} )][3] ))
		
		// Agora coloca o status do Aluno
		
		AADD(aAuxRet,{cFolderName})
		
		// Inclui o array que sera retornado
		AADD(aNFRet,aAuxRet)
		DbSelectArea("BOLETIM")
		
	Enddo
	
	aSort(aNFRet,,,{ | x,y| x[1][2] < y[1][2] })
	
	CLOSE QUERY "BOLETIM"
	
	Return aNFRet
	
Else
		
	// Essa query pega apenas disciplinas regulares do mesmo curso padrao
	cQuery := "SELECT DISTINCT "
	cQuery += "	JA2.JA2_NUMRA   RA, "
	cQuery += "	JA2.JA2_NOME    NOME, "
	cQuery += "	JBE.JBE_TURMA   TURMA, "
	cQuery += "	JAH.JAH_CURSO   CURSO, "
	cQuery += "	JAH.JAH_CODIGO  CURVIG, "
	cQuery += "	JBE.JBE_PERLET  SERIE, "
	cQuery += "	JBE.JBE_HABILI  HABILI, "
	cQuery += "	JAF.JAF_DESC    DCURSO, "
	cQuery += "	JAF.JAF_REGIME  REGIME, "
	cQuery += "	JAH.JAH_TURNO   TURNO, "
	cQuery += "	JAH.JAH_UNIDAD  UNIDADE, "
	cQuery += "	JAR.JAR_ANOLET  ANOLET, "
	cQuery += "	JAR.JAR_PERIOD  PERIOD, "
	cQuery += "	JAE.JAE_DESC    DDISCIP, " 
	cQuery += "	JAR.JAR_APFALT  APFALT, "
	cQuery += "	JAE.JAE_DISPAI  DISPAI, "
	cQuery += "	JC7.JC7_DISCIP  DISCIP, "  
	cQuery += "	JC7.JC7_SITUAC  SITFINAL, "
	cQuery += "	JC7.JC7_MEDFIM  MEDIA, "  
	cQuery += "	JC7.JC7_AMG     AMG, " 
	cQuery += "	JC7.JC7_MEDCON  MEDCON, " 
	cQuery += "	JC7.JC7_SITDIS  SITUACAO, "
	cQuery += "	JBS.JBS_CODAVA  CODAVA, "  
	cQuery += "	JBS.JBS_CONCEI  CONCEI, "
	cQuery += "	JBS.JBS_NOTA    NOTA, "
	cQuery += "	JBS.JBS_COMPAR  COMPAR, "
	cQuery += "	JBS.JBS_DTCHAM  DTCHAM, "
	cQuery += "	JC7.JC7_OUTTUR  OUTTUR, "
	cQuery += "	JC7.JC7_OUTCUR  OUTCUR, "
	cQuery += "	JC7.JC7_OUTPER  OUTPER, "
	cQuery += "	JC7.JC7_OUTHAB  OUTHAB, "
	cQuery += "	JC7.JC7_CODPRF  MATPRF, "
	cQuery += " JBE.JBE_SITUAC  MATRICU, "
	cQuery += " JC7.JC7_CODCUR  CURSOF, "
	cQuery += " JC7.JC7_PERLET  SERIEF, "
	cQuery += " JC7.JC7_HABILI  HABILIF, "
	cQuery += " JAH.JAH_VERSAO  VERSAO "
	If JC7->(FieldPos("JC7_SEQ")) > 0 
		cQuery += ", JC7.JC7_SEQ  SEQ "	
    EndIf
	cQuery += "FROM "
	cQuery += "	" + RetSQLName("JA2")+" JA2, "
	cQuery += "	" + RetSQLName("JBE")+" JBE, "
	cQuery += "	" + RetSQLName("JAH")+" JAH, "
	cQuery += "	" + RetSQLName("JAF")+" JAF, "
	cQuery += "	" + RetSQLName("JAR")+" JAR, "
	cQuery += "	" + RetSQLName("JAE")+" JAE, "
	cQuery += "	" + RetSQLName("JC7")+" JC7 LEFT JOIN "	
	cQuery += " " + RetSQLName("JBS")+" JBS ON "
	cQuery += " JBS.JBS_NUMRA  = JC7.JC7_NUMRA  and " 
	cQuery += " JBS.JBS_CODCUR = JC7.JC7_CODCUR and "
	cQuery += " JBS.JBS_PERLET = JC7.JC7_PERLET and "
	cQuery += " JBS.JBS_HABILI = JC7.JC7_HABILI and "
	cQuery += " JBS.JBS_TURMA  = JC7.JC7_TURMA  and "
	cQuery += " JBS.JBS_CODDIS = JC7.JC7_DISCIP and "
	cQuery += " JBS.JBS_FILIAL = '" + xFilial("JBS") +"' and JBS.D_E_L_E_T_    <> '*'

	cQuery += "WHERE "
	cQuery += "	JA2.JA2_FILIAL    = '" + xFilial("JA2") +"' and "
	cQuery += "	JBE.JBE_FILIAL    = '" + xFilial("JBE") +"' and "
	cQuery += "	JC7.JC7_FILIAL    = '" + xFilial("JC7") +"' and "
	cQuery += "	JAH.JAH_FILIAL    = '" + xFilial("JAH") +"' and "
	cQuery += "	JAF.JAF_FILIAL    = '" + xFilial("JAF") +"' and "
	cQuery += "	JAR.JAR_FILIAL    = '" + xFilial("JAR") +"' and "
	cQuery += "	JAE.JAE_FILIAL    = '" + xFilial("JAE") +"' and "
	cQuery += "	JA2.JA2_NUMRA  Between '" + mv_par17+ "' and '" + mv_par18 + "' and "
	cQuery += "	JC7.JC7_NUMRA  Between '" + mv_par17+ "' and '" + mv_par18 + "' and "
	cQuery += "	JBE.JBE_NUMRA  Between '" + mv_par17+ "' and '" + mv_par18 + "' and "
	cQuery += "	JAH.JAH_UNIDAD Between '" + mv_par01+ "' and '" + mv_par02 + "' and "
	cQuery += "	JAH.JAH_TURNO  Between '" + mv_par03+ "' and '" + mv_par04 + "' and "
	cQuery += "	JAH.JAH_CURSO  Between '" + mv_par09+ "' and '" + mv_par10 + "' and "
	cQuery += "	JAH.JAH_CODIGO Between '" + mv_par11+ "' and '" + mv_par12 + "' and "
	cQuery += "	JAR.JAR_PERLET Between '" + mv_par13+ "' and '" + mv_par14 + "' and "
	cQuery += "	JBE.JBE_PERLET Between '" + mv_par13+ "' and '" + mv_par14 + "' and "
	cQuery += "	JC7.JC7_PERLET Between '" + mv_par13+ "' and '" + mv_par14 + "' and "
	cQuery += "	JBE.JBE_TURMA  Between '" + mv_par15+ "' and '" + mv_par16 + "' and "
	cQuery += "	JC7.JC7_TURMA  Between '" + mv_par15+ "' and '" + mv_par16 + "' and "
	cQuery += "	JAR.JAR_ANOLET Between '" + mv_par05+ "' and '" + mv_par06 + "' and "
	cQuery += "	JAR.JAR_PERIOD Between '" + mv_par07+ "' and '" + mv_par08 + "' and "
	cQuery += "	JBE.JBE_ANOLET Between '" + mv_par05+ "' and '" + mv_par06 + "' and "
	cQuery += "	JBE.JBE_PERIOD Between '" + mv_par07+ "' and '" + mv_par08 + "' and "
	cQuery += "	JBE.JBE_SITUAC = '2' and "  

    If MV_PAR20 == 1 
		cQuery += "	JBE.JBE_ATIVO = '1' and "  
	Endif    

	If MV_PAR20 == 2 
		cQuery += "	JBE.JBE_ATIVO IN ('1','B') and  "  
	Endif
	
	If MV_PAR20 == 3
		cQuery += "	JBE.JBE_ATIVO NOT IN ('1','3','B') and "             
	Endif    
  

	
	cQuery += "	JAF.JAF_COD       = JAH.JAH_CURSO  and "
	cQuery += "	JAF.JAF_VERSAO    = JAH.JAH_VERSAO and "
	cQuery += "	JAR.JAR_CODCUR    = JAH.JAH_CODIGO and "
	cQuery += "	JBE.JBE_CODCUR    = JAR.JAR_CODCUR and "
	cQuery += "	JBE.JBE_PERLET    = JAR.JAR_PERLET and "
	cQuery += "	JBE.JBE_HABILI    = JAR.JAR_HABILI and "
	cQuery += "	JBE.JBE_ANOLET    = JAR.JAR_ANOLET and "
	cQuery += "	JBE.JBE_PERIOD    = JAR.JAR_PERIOD and "
	cQuery += "	JBE.JBE_NUMRA     = JA2.JA2_NUMRA  and "
	cQuery += " JC7.JC7_NUMRA     = JBE.JBE_NUMRA  and "
	cQuery += " JC7.JC7_CODCUR    = JBE.JBE_CODCUR and "
	cQuery += " JC7.JC7_PERLET    = JBE.JBE_PERLET and "
	cQuery += " JC7.JC7_HABILI    = JBE.JBE_HABILI and "
	cQuery += " JC7.JC7_TURMA     = JBE.JBE_TURMA  and "
	cQuery += " JAE.JAE_CODIGO    = JC7.JC7_DISCIP and "
	If JC7->(FieldPos("JC7_SEQ")) > 0 
		cQuery += " JBE.JBE_SEQ = JC7.JC7_SEQ AND  "	
    EndIf
	// Registros ativos, exceto disciplinas A Cursar
	
	cQuery += " ((JBE.JBE_ATIVO = '1' AND JC7_SITUAC <> 'A') or "
	// Disciplinas Trancadas ou Cursando
	cQuery += " JC7_SITUAC in ('7','1') or "
	
	// Disciplinas Canceladas 
	If mv_par19 = 1
		cQuery += " JC7_SITUAC IN ('9', 'A') or "
	Endif

	// Disciplinas não ativas cursadas na instituição
	cQuery += " JC7.JC7_SITUAC IN ('2','3','4','5','6','8')) AND"
                                                        
	// Esta parte da query traz apenas as disciplinas cursadas na mesma turma em que o aluno está matriculado
	cQuery += "	JC7.JC7_OUTCUR   =  '"+Space(TamSX3("JC7_OUTCUR")[1])+"' and "

	// Se nao for todas situacoes, apenas disciplinas em Adaptacao, Dependencia, Dispensadas, Tutoria, Matriculadas e Dispensadas por Competencia Adquirida
	If mv_par19 = 2
		cQuery += "	JC7.JC7_SITDIS IN ('001','002','003','006','010', '011') and "
	Endif
	
	cQuery += "	JA2.D_E_L_E_T_    <> '*' and "
	cQuery += "	JBE.D_E_L_E_T_    <> '*' and "
	cQuery += "	JC7.D_E_L_E_T_    <> '*' and "
	cQuery += "	JAH.D_E_L_E_T_    <> '*' and "
	cQuery += "	JAF.D_E_L_E_T_    <> '*' and "
	cQuery += "	JAR.D_E_L_E_T_    <> '*' and "
	cQuery += "	JAE.D_E_L_E_T_    <> '*' "
	
	cQuery += "UNION "
	
	// Essa query pega apenas disciplinas de dependencia do mesmo curso padrao
	cQuery += "SELECT DISTINCT "
	cQuery += "	JA2.JA2_NUMRA   RA, "
	cQuery += "	JA2.JA2_NOME    NOME, "
	cQuery += "	JBE.JBE_TURMA   TURMA, "
	cQuery += "	JAH.JAH_CURSO   CURSO, "
	cQuery += "	JAH.JAH_CODIGO  CURVIG, "
	cQuery += " JC7.JC7_OUTPER  SERIE, "
	cQuery += " JC7.JC7_OUTHAB  HABILI, "
	cQuery += "	JAF.JAF_DESC    DCURSO, "
	cQuery += "	JAF.JAF_REGIME  REGIME, "
	cQuery += "	JAH.JAH_TURNO   TURNO, "
	cQuery += "	JAH.JAH_UNIDAD  UNIDADE, "
	cQuery += "	JAR1.JAR_ANOLET ANOLET, "
	cQuery += "	JAR1.JAR_PERIOD PERIOD, "
	cQuery += "	JAE.JAE_DESC    DDISCIP, "
	cQuery += "	JAR.JAR_APFALT  APFALT, "
	cQuery += "	JAE.JAE_DISPAI  DISPAI, "
	cQuery += "	JC7.JC7_DISCIP  DISCIP, "
	cQuery += "	JC7.JC7_SITUAC  SITFINAL, "
	cQuery += "	JC7.JC7_MEDFIM  MEDIA, "
	cQuery += "	JC7.JC7_AMG     AMG, "
	cQuery += "	JC7.JC7_MEDCON  MEDCON, "
	cQuery += "	JC7.JC7_SITDIS  SITUACAO, "
	cQuery += "	JBS.JBS_CODAVA  CODAVA, "
	cQuery += "	JBS.JBS_CONCEI  CONCEI, "
	cQuery += "	JBS.JBS_NOTA    NOTA, "
	cQuery += "	JBS.JBS_COMPAR  COMPAR, "
	cQuery += "	JBS.JBS_DTCHAM  DTCHAM, "
	cQuery += "	JC7.JC7_OUTTUR  OUTTUR, "
	cQuery += "	JC7.JC7_OUTCUR  OUTCUR, "
	cQuery += "	JC7.JC7_OUTPER  OUTPER, "
	cQuery += "	JC7.JC7_OUTHAB  OUTHAB, "
	cQuery += "	JC7.JC7_CODPRF  MATPRF, "
	cQuery += " JBE.JBE_SITUAC  MATRICU, "
	cQuery += " JC7.JC7_CODCUR  CURSOF, "
	cQuery += " JC7.JC7_PERLET  SERIEF, "
	cQuery += " JC7.JC7_HABILI  HABILIF, "
	cQuery += " JAH.JAH_VERSAO  VERSAO "
	If JC7->(FieldPos("JC7_SEQ")) > 0 
		cQuery += ", JC7.JC7_SEQ  SEQ "	
    EndIf
	
	cQuery += "FROM "
	cQuery += "	" + RetSQLName("JA2")+" JA2, "
	cQuery += "	" + RetSQLName("JBE")+" JBE, "
	cQuery += "	" + RetSQLName("JAH")+" JAH, "
	cQuery += "	" + RetSQLName("JAF")+" JAF, "
	cQuery += "	" + RetSQLName("JAR")+" JAR, "
	cQuery += "	" + RetSQLName("JAR")+" JAR1, "
	cQuery += "	" + RetSQLName("JAE")+" JAE, "
	cQuery += "	" + RetSQLName("JC7")+" JC7 LEFT JOIN "
	cQuery += "	" + RetSQLName("JBS")+" JBS ON "
	
	cQuery += "	JBS.JBS_NUMRA  = JC7.JC7_NUMRA  and "
	cQuery += "	JBS.JBS_CODCUR = JC7.JC7_OUTCUR and "
	cQuery += "	JBS.JBS_PERLET = JC7.JC7_OUTPER and "
	cQuery += "	JBS.JBS_HABILI = JC7.JC7_OUTHAB and "
	cQuery += "	JBS.JBS_TURMA  = JC7.JC7_OUTTUR and "
	cQuery += "	JBS.JBS_CODDIS = JC7.JC7_DISCIP and "
	cQuery += " JBS.JBS_FILIAL = '" + xFilial("JBS") + "' and "
	cQuery += " JBS.D_E_L_E_T_    <> '*'"
	
	cQuery += "WHERE "
	cQuery += "	JA2.JA2_FILIAL    = '" + xFilial("JA2") +"' and "
	cQuery += "	JBE.JBE_FILIAL    = '" + xFilial("JBE") +"' and "
	cQuery += "	JC7.JC7_FILIAL    = '" + xFilial("JC7") +"' and "
	cQuery += "	JAH.JAH_FILIAL    = '" + xFilial("JAH") +"' and "
	cQuery += "	JAF.JAF_FILIAL    = '" + xFilial("JAF") +"' and "
	cQuery += "	JAR.JAR_FILIAL    = '" + xFilial("JAR") +"' and "
	cQuery += "	JAR1.JAR_FILIAL   = '" + xFilial("JAR") +"' and "
	cQuery += "	JAE.JAE_FILIAL    = '" + xFilial("JAE") +"' and "
	
	cQuery += "	JA2.D_E_L_E_T_    <> '*' and "
	cQuery += "	JBE.D_E_L_E_T_    <> '*' and "
	cQuery += "	JC7.D_E_L_E_T_    <> '*' and "
	cQuery += "	JAH.D_E_L_E_T_    <> '*' and "
	cQuery += "	JAF.D_E_L_E_T_    <> '*' and "
	cQuery += "	JAR.D_E_L_E_T_    <> '*' and "
	cQuery += "	JAE.D_E_L_E_T_    <> '*' and "
	cQuery += "	JAR1.D_E_L_E_T_   <> '*' and "
	
	cQuery += "	JA2.JA2_NUMRA  Between '" + mv_par17+ "' and '" + mv_par18 + "' and "
	cQuery += "	JC7.JC7_NUMRA  Between '" + mv_par17+ "' and '" + mv_par18 + "' and "
	cQuery += "	JBE.JBE_NUMRA  Between '" + mv_par17+ "' and '" + mv_par18 + "' and "
	cQuery += "	JAH.JAH_UNIDAD Between '" + mv_par01+ "' and '" + mv_par02 + "' and "
	cQuery += "	JAH.JAH_TURNO  Between '" + mv_par03+ "' and '" + mv_par04 + "' and "
	cQuery += "	JAH.JAH_CURSO  Between '" + mv_par09+ "' and '" + mv_par10 + "' and "
	cQuery += "	JAH.JAH_CODIGO Between '" + mv_par11+ "' and '" + mv_par12 + "' and "	
	cQuery += "	JAR.JAR_PERLET Between '" + mv_par13+ "' and '" + mv_par14 + "' and "
	cQuery += "	JBE.JBE_PERLET Between '" + mv_par13+ "' and '" + mv_par14 + "' and "
	cQuery += "	JC7.JC7_PERLET Between '" + mv_par13+ "' and '" + mv_par14 + "' and "
	cQuery += "	JBE.JBE_TURMA  Between '" + mv_par15+ "' and '" + mv_par16 + "' and "
	cQuery += "	JC7.JC7_TURMA  Between '" + mv_par15+ "' and '" + mv_par16 + "' and "
	cQuery += "	JAR.JAR_ANOLET Between '" + mv_par05+ "' and '" + mv_par06 + "' and "
	cQuery += "	JAR.JAR_PERIOD Between '" + mv_par07+ "' and '" + mv_par08 + "' and "
	cQuery += "	JBE.JBE_ANOLET Between '" + mv_par05+ "' and '" + mv_par06 + "' and "
	cQuery += "	JBE.JBE_PERIOD Between '" + mv_par07+ "' and '" + mv_par08 + "' and "
	cQuery += "	JBE.JBE_SITUAC = '2' and "

					
	cQuery += "	JAF.JAF_COD       = JAH.JAH_CURSO  and "
	cQuery += "	JAF.JAF_VERSAO    = JAH.JAH_VERSAO and "
	cQuery += "	JAR.JAR_CODCUR    = JAH.JAH_CODIGO and "
	cQuery += "	JBE.JBE_CODCUR    = JAR.JAR_CODCUR and "
	cQuery += "	JBE.JBE_PERLET    = JAR.JAR_PERLET and "
	cQuery += "	JBE.JBE_NUMRA     = JA2.JA2_NUMRA  and "
	cQuery += " JC7.JC7_NUMRA     = JBE.JBE_NUMRA  and "
	cQuery += " JC7.JC7_CODCUR    = JBE.JBE_CODCUR and "
	cQuery += " JC7.JC7_PERLET    = JBE.JBE_PERLET and "
	cQuery += " JC7.JC7_HABILI    = JBE.JBE_HABILI and "
	cQuery += " JC7.JC7_TURMA     = JBE.JBE_TURMA  and "
	cQuery += " JAE.JAE_CODIGO    = JC7.JC7_DISCIP and "
	cQuery += " JC7.JC7_OUTCUR    = JAR1.JAR_CODCUR and "
	cQuery += " JC7.JC7_OUTPER    = JAR1.JAR_PERLET and "
	cQuery += " JC7.JC7_OUTHAB    = JAR1.JAR_HABILI and "
	If JC7->(FieldPos("JC7_SEQ")) > 0 
		cQuery += " JBE.JBE_SEQ = JC7.JC7_SEQ  AND "	
    EndIf
	
	// Registros ativos, exceto disciplinas A Cursar
	cQuery += " ((JBE.JBE_ATIVO = '1' AND JC7_SITUAC <> 'A') or "
	// Disciplinas Trancadas ou Cursando
	cQuery += " JC7_SITUAC in ('7','1') or "
	
	// Disciplinas Canceladas 
	If mv_par19 = 1
		cQuery += " JC7_SITUAC IN ('9', 'A') or "
	Endif

	// Disciplinas não ativas cursadas na instituição
	cQuery += " JC7.JC7_SITUAC IN ('2','3','4','5','6','8'))  and "
	// Esta parte da query traz as disciplinas cursadas em turmas diferentes da que o aluno está matriculado
	cQuery += "	JC7.JC7_OUTCUR   <> '"+Space(TamSX3("JC7_OUTCUR")[1])+"' "

	// Apenas disciplinas em Adaptacao, Dependencia, Dispensadas, Trancadas, Tutoria, Matriculadas e Dispensadas por Competencia Adquirida
	If mv_par19 == 2
		cQuery += "	AND JC7.JC7_SITDIS IN ('001','002','003','006','010','011') "
	Endif
	
	cQuery += "ORDER BY " + cOrder
	
	cQuery := ChangeQuery(cQuery)
	
	if select( "TRB" ) > 0
		dbSelectArea("TRB")
		dbCloseArea()
	endif
	
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"TRB", .F., .T.)
	
	TcSetField( "TRB", "DTCHAM", "D", 8, 0)
	TcSetField( "TRB", "NOTA", "N", nTamNota, nDecNota)
Endif

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³WEBFDP    ºAutor  ³Mauro C. Pichiliani º Data ³ 25/03/2002  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function WEBFDP(cNumRA,cDisc,cALD,cALA)

Local aRetorno:= {}
Local aAuxRet:= {}
Local aLinhaRet:= {}
Local aHead:= {}
Local aDet:= {}
Local aNroAulas:= {}

Local cQuery:= ''
Local cDiscpl:= ''
Local cPeriod:= ''
Local cCodCur:= ''

Local nTotF:= 0   // Total de Faltas no Periodo
Local nFaltas:= 0 // Faltas no periodo
Local nLimFlt:= 0 // Limite de Faltas no periodo
Local nSaldo:= 0 // Saldo de faltas no período

Local cFeriado  := AllTrim(GetMV("MV_ACFERIA"))    // Na tabela F9 (Calendario) - codigo do feriado

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Montando uma query para retornar as Disciplinas e as faltas neste periodo ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

cQuery:= " SELECT DISTINCT JBS.JBS_CODAVA , JBS.JBS_CODCUR CURSO "
cQuery+= " ,JBS.JBS_PERLET ID_PER "
cQuery+= " ,JAR.JAR_DPERLE  D_PER "
cQuery+= " ,JBS.JBS_HABILI  HABIL "
cQuery+= " ,JAR.JAR_DATA1 INI_PER "
cQuery+= " ,JAR.JAR_DATA2 FIM_PER "
cQuery+= " ,JBS.JBS_TURMA TURMA "
cQuery+= " ,JBS.JBS_CODDIS DISCIP "
cQuery+= " ,JAE.JAE_DESC DDISCIP "
cQuery+= " ,"
cQuery += " (SELECT SUM(JCH.JCH_QTD) FROM "+ RetSQLName("JCH")+ " JCH WHERE "
cQuery += " JCH.JCH_CODCUR = JBS.JBS_CODCUR AND "
cQuery += " JCH.JCH_PERLET = JBS.JBS_PERLET AND "
cQuery += " JCH.JCH_HABILI = JBS.JBS_HABILI AND "
cQuery += " JCH.JCH_NUMRA = JBS.JBS_NUMRA AND "
CQuery += " JCH.JCH_TURMA = JBS.JBS_TURMA AND "
cQuery += " JCH.JCH_DISCIP = JBS.JBS_CODDIS AND "
cQuery += " AND JCH.JCH_FILIAL  = '" + xFilial("JCH") + "' AND JCH.D_E_L_E_T_ <> '*' ) FALTA "

cQuery += " FROM " + RetSQLName("JAE") + " JAE , " + RetSQLName("JBS")+" JBS, "
cQuery += RetSQLName("JC7")+ " JC7, "+ RetSQLName("JAR")+ " JAR "

cQuery+= " WHERE JBS.JBS_CODDIS = JAE.JAE_CODIGO "
cQuery+= " AND JBS.JBS_NUMRA = JC7.JC7_NUMRA "
cQuery+= " AND JBS.JBS_CODCUR = JC7.JC7_CODCUR "
cQuery+= " AND JBS.JBS_PERLET = JC7.JC7_PERLET "
cQuery+= " AND JBS.JBS_HABILI = JC7.JC7_HABILI "
cQuery+= " AND JBS.JBS_CODDIS = JC7.JC7_DISCIP "
cQuery+= " AND JC7.JC7_CODCUR = JAR.JAR_CODCUR "
cQuery+= " AND JC7.JC7_PERLET = JAR.JAR_PERLET "
cQuery+= " AND JC7.JC7_HABILI = JAR.JAR_HABILI "
cQuery+= " AND JC7.JC7_NUMRA = " + ValToSQL(cNumRA)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Aqui faz o filtro do ano                                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If  ( cALD != Nil .AND. cALD != '') .AND. ( cALA != Nil .AND. cALA != '')
	cQuery += " AND JAR.JAR_ANOLET BETWEEN  " + ValtoSQL(cALD) + " AND " + ValtoSQL(cALA)
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Aqui faz o filtro da Disciplina                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cDisc != Nil .AND. cDisc != ''
	cQuery += " AND JBS.JBS_CODDIS = " + ValtoSQL(cDisc)
Endif

cQuery += " AND JAE.JAE_FILIAL  = '" + xFilial("JAE") + "' AND JAE.D_E_L_E_T_ <> '*' "
cQuery += " AND JBS.JBS_FILIAL  = '" + xFilial("JBS") + "' AND JBS.D_E_L_E_T_ <> '*' "
cQuery += " AND JC7.JC7_FILIAL  = '" + xFilial("JC7") + "' AND JC7.D_E_L_E_T_ <> '*' "
cQuery += " AND JAR.JAR_FILIAL  = '" + xFilial("JAR") + "' AND JAR.D_E_L_E_T_ <> '*' "

cQuery += ' ORDER BY JBS.JBS_CODCUR , JBS.JBS_TURMA , JBS.JBS_CODDIS , JBS.JBS_PERLET, JBS.JBS_HABILI '

OPEN QUERY cQuery  ALIAS "FALTAS"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fazer um while p/ pegar as notas de cada disciplina atraves da funcao AcaNumAula(). ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

dbSelectArea('FALTAS')
While !Eof()
	
	cCodCur:= FALTAS->CURSO
	
	/* Se houve quebra de disciplina */
	If Padr(cDiscpl,6)<>FALTAS->DISCIP
		
		// Fecha o periodo
		If len(aDet) > 0
			
			/* Coloca o Total de Faltas no Periodo */
			AADD(aDet,nFaltas)
			
			/* Adiciona Este periodo */
			AADD(aAuxRet,aDet)
		Endif
		
		// Fecha a Disciplina
		If len(aHead) > 0
			
			AADD(aHead,nTotF)
			
			/* Posicionando o JC7 */
			
			DbSelectArea('JC7')
			DbSetOrder(3)
			DbSeek(xFilial('JC7') + Padr(cNumRA,15) + FALTAS->DISCIP)
			
			aNroAulas:= {}
			AcaNumAula(@aNroAulas,cFeriado,JC7->JC7_CODCUR,JC7->JC7_PERLET,JC7->JC7_HABILI,JC7->JC7_TURMA)
			
			// Posicionando a tabela JAS
			DbSelectArea('JAS')
			DbSetOrder(2) // JAS_FILIAL+JAS_CODCUR+JAS_PERLET+JAS_CODDIS
			
			DbSeek(xFilial('JAS') + Padr(cCodCur,6) + Padr(cPeriod,2) + Padr(cDiscpl,6))
			
			// Coloca o limite de faltas
			
			nLimFlt:= aNroAulas[1,4] - ( INT(aNroAulas[1,4]*(JAS_FRQMIN/100)) )
			
			AADD(aHead,nLimFlt)
			
			// Agora coloca o Saldo
			
			AADD(aHead,nLimFlt- nTotF)
			
			/* Adiciona no array de retorno */
			AADD(aLinhaRet,aHead)
			ascan(aAuxRet,{ |x| AADD(aLinhaRet,x) })
			
			/* Como aqui fechou a disciplina e o curso , gravo o array de retorno final */
			AADD(aRetorno,aLinhaRet)
			aLinhaRet:={}
		Endif
		
		
		aDet := {}
		aHead:= {}
		aAuxRet:= {}
		
		nTotF  := 0  // Total de Faltas
		nFaltas:= 0  // Faltas no periodo
		nSaldo := 0  // Saldo de faltas no período
		
		AADD(aHead,FALTAS->DISCIP)
		AADD(aHead,FALTAS->DDISCIP)
		
		cDiscpl:= FALTAS->DISCIP
		cPeriod:= ''
	Endif
	
	/* Se trocou o Periodo */
	If Padr(cPeriod,2) <> FALTAS->ID_PER
		
		// Fecha o Perido
		If len(aDet) > 0
			/* Coloca o Total de Faltas no Periodo */
			AADD(aDet,nFaltas)
			
			/* Adiciona Este periodo */
			AADD(aAuxRet,aDet)
		Endif
		
		aDet:= {}
		nFaltas:= 0
		
		AADD(aDet,FALTAS->ID_PER)
		AADD(aDet,FALTAS->D_PER)
		AADD(aDet,FALTAS->INI_PER)
		AADD(aDet,FALTAS->FIM_PER)
		
		cPeriod:= FALTAS->ID_PER
		
	Endif
	
	nFaltas:= nFaltas + FALTAS->FALTA
	nTotF:= nTotF + FALTAS->FALTA
	
	dbSelectArea('FALTAS')
	dbskip()
Enddo

// Aqui finalizo os totais

If Len(aDet) > 0 .AND. Len(aHead) > 0
	
	/* Total de faltas de todos os periodos */
	AADD(aHead,nTotF)
	
	DbSelectArea('JC7')
	DbSetOrder(3)
	DbSeek(xFilial('JC7') + Padr(cNumRA,15) + cDiscpl)
	
	aNroAulas:= {}
	AcaNumAula(@aNroAulas,cFeriado,JC7->JC7_CODCUR,JC7->JC7_PERLET,JC7->JC7_HABILI,JC7->JC7_TURMA)
	
	// Posicionando a tabela JAS
	DbSelectArea('JAS')
	DbSetOrder(2) // JAS_FILIAL+JAS_CODCUR+JAS_PERLET+JAS_CODDIS
	
	DbSeek(xFilial('JAS') + cCodCur + cPeriod + cDiscpl)
	
	// Coloca o limite de faltas
	
	nLimFlt:= aNroAulas[1,4] - ( INT(aNroAulas[1,4]*(JAS_FRQMIN/100)) )
	
	AADD(aHead,nLimFlt)
	
	// Agora coloca o Saldo
	
	AADD(aHead,nLimFlt- nTotF)
	
	/* Adiciona no array de retorno */
	AADD(aLinhaRet,aHead)
	
	/* Coloca o Total de Faltas no Periodo */
	AADD(aDet,nFaltas)
	AADD(aAuxRet,aDet)
	ascan(aAuxRet,{ |x| AADD(aLinhaRet,x) })
	
	AADD(aRetorno,aLinhaRet)
Endif

CLOSE QUERY "FALTAS"

Return aRetorno



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ ACAW270NF   ³ Autor ³ Luiz Eduardo Fael   ³ Data ³ 27/06/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                             ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Academico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Priscila P. ³24/07/02³      ³ Tratamento de retorno para o ERP.         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function ACAW270NF(cNumRA,cCurso,cPeriodo,cHabili,cTurma,cDicip,cProf,lWeb)

Local aRetorno	 := {} // Array Retorno da funcao
Local aTRB       := {} // Array de Trabalho Temporario
Local cQuery     := ""
Local nFRQMin    := 0
Local aGrade     := {}
Local cTexto     := ""
Local cChave     := ""
Local cChave2    := ""
Local cNota      := ""
Local nFalta     := 0
Local I          := 0

cQuery:=" SELECT 							"
cQuery+=" DISTINCT 							"
cQuery+=" JC7.JC7_NUMRA, 					"
cQuery+=" JC7.JC7_CODCUR, JC7.JC7_PERLET, JC7.JC7_HABILI,"
cQuery+=" JC7.JC7_TURMA,  JC7.JC7_DISCIP, 	"
cQuery+=" JC7.JC7_SITDIS, 					"
cQuery+=" JBL.JBL_MATPRF,  					"
cQuery+=" JC7.JC7_SITUAC, JC7.JC7_MEDFIM, 	"
cQuery+=" JC7.JC7_CODLOC, 					"
cQuery+=" JA2.JA2_NOME,						"
cQuery+=" JAH.JAH_CURSO,  JAF.JAF_DESMEC, 	"
cQuery+=" JAE.JAE_DESC,   JAS.JAS_TIPNOT, 	"
cQuery+=" JAE.JAE_CARGA 					"
cQuery+=" FROM  							"
cQuery+=" "+RETSQLNAME("JC7") + " JC7,		"
cQuery+=" "+RETSQLNAME("JA2") + " JA2,		"
cQuery+=" "+RetSQLName("JAH") + " JAH,		"
cQuery+=" "+RetSQLName("JAF") + " JAF,		"
cQuery+=" "+RetSQLName("JAE") + " JAE,		"
cQuery+=" "+RetSQLName("JBL") + " JBL,		"
cQuery+=" "+RetSQLName("JAS") + " JAS 		"
cQuery+=" WHERE 							"
If !Empty(cNumRa)
	cQuery+=" JC7.JC7_NUMRA = '"+cNumRa+"' and 	"
EndIf
If !Empty(cCurso)
	cQuery+=" JC7.JC7_CODCUR = '"+cCurso+"'  and "
EndIf
If !Empty(cPeriodo)
	cQuery+=" JC7.JC7_PERLET = '"+cPeriodo+"' and "	
EndIf  
If !Empty(cHabili)
	cQuery+=" JC7.JC7_HABILI = '"+cHabili+"' and "
EndIf
If !Empty(cTurma)
	cQuery+=" JC7.JC7_TURMA  = '"+cTurma+"'   and "
EndIf
If !Empty(cDicip)
	cQuery+=" JC7.JC7_DISCIP = '"+cDicip+"'   and "
EndIf
cQuery+=" JC7.JC7_CODCUR = JAH.JAH_CODIGO   and "
cQuery+=" JAF.JAF_COD    = JAH.JAH_CURSO    and "
cQuery+=" JAF.JAF_VERSAO = JAH.JAH_VERSAO   and "
cQuery+=" JC7.JC7_DISCIP = JAE.JAE_CODIGO   and "
cQuery+=" JC7.JC7_NUMRA  = JA2.JA2_NUMRA    and "
cQuery+=" JC7.JC7_CODCUR = JBL.JBL_CODCUR   and "
cQuery+=" JC7.JC7_PERLET = JBL.JBL_PERLET   and "
cQuery+=" JC7.JC7_HABILI = JBL.JBL_HABILI   and "
cQuery+=" JC7.JC7_TURMA  = JBL.JBL_TURMA    and "
cQuery+=" JC7.JC7_DISCIP = JBL.JBL_CODDIS   and "
cQuery+=" JC7.JC7_DISCIP = JAS.JAS_CODDIS   and "
cQuery+=" JC7.JC7_CODCUR = JAS.JAS_CODCUR   and "
cQuery+=" JC7.JC7_PERLET = JAS.JAS_PERLET   and "
cQuery+=" JC7.JC7_HABILI = JAS.JAS_HABILI   and "
If !Empty(cProf)
	cQuery+=" JBL.JBL_MATPRF = '"+cProf+"' and "
EndIf
cQuery+=" JC7.JC7_FILIAL = '"+xFilial("JC7")+"' and  JC7.D_E_L_E_T_ <> '*' and "
cQuery+=" JA2.JA2_FILIAL = '"+xFilial("JA2")+"' and  JA2.D_E_L_E_T_ <> '*' and "
cQuery+=" JAH.JAH_FILIAL = '"+xFilial("JAH")+"' and  JAH.D_E_L_E_T_ <> '*' and "
cQuery+=" JAF.JAF_FILIAL = '"+xFilial("JAF")+"' and  JAF.D_E_L_E_T_ <> '*' and "
cQuery+=" JAE.JAE_FILIAL = '"+xFilial("JAE")+"' and  JAE.D_E_L_E_T_ <> '*' and "
cQuery+=" JAS.JAS_FILIAL = '"+xFilial("JAE")+"' and  JAS.D_E_L_E_T_ <> '*' and "
cQuery+=" JBL.JBL_FILIAL = '"+xFilial("JBL")+"' and  JBL.D_E_L_E_T_ <> '*' "
cQuery+=" ORDER BY  "
cQuery+=" JC7.JC7_NUMRA, "
cQuery+=" JC7.JC7_CODCUR, JC7.JC7_PERLET, JC7.JC7_HABILI,"
cQuery+=" JC7.JC7_TURMA,  JC7.JC7_DISCIP, "
cQuery+=" JC7.JC7_SITDIS, "
cQuery+=" JBL.JBL_MATPRF,  "
cQuery+=" JC7.JC7_SITUAC, JC7.JC7_MEDFIM,"
cQuery+=" JC7.JC7_CODLOC, "
cQuery+=" JA2.JA2_NOME,"
cQuery+=" JAH.JAH_CURSO,  JAF.JAF_DESMEC, "
cQuery+=" JAE.JAE_DESC,   JAS.JAS_TIPNOT, "
cQuery+=" JAE.JAE_CARGA "

OPEN QUERY cQuery  ALIAS "BOLETIM"

TcSetField("BOLETIM","JC7_MEDFIM","N",nTamNota,nDecNota)

dbSelectArea("BOLETIM")
dbGotop()
cChave := ""
If !Eof()
	While !Eof()
		If cChave <> BOLETIM->JC7_CODCUR+BOLETIM->JC7_PERLET+BOLETIM->JC7_HABILI
			aGrade := {}
			aGrade := WebNFCab(BOLETIM->JC7_CODCUR,BOLETIM->JC7_PERLET,BOLETIM->JC7_HABILI,.T.,"","2")
			cChave := BOLETIM->JC7_CODCUR+BOLETIM->JC7_PERLET+BOLETIM->JC7_HABILI
			Posicione("JAR",1,xFilial("JAR")+BOLETIM->JC7_CODCUR+BOLETIM->JC7_PERLET+BOLETIM->JC7_HABILI,"JAR_ANOLET")
		EndIf
		For I:= 1 to Len(aGrade)
			Aadd(aTRB,{	BOLETIM->JC7_NUMRA,; 															//01
			BOLETIM->JBL_MATPRF,; 															//02
			BOLETIM->JC7_CODCUR,; 															//03
			BOLETIM->JC7_PERLET,; 															//04
			BOLETIM->JC7_TURMA,;  															//05
			BOLETIM->JC7_DISCIP,; 															//06
			BOLETIM->JC7_SITUAC,; 															//07
			STR(BOLETIM->JC7_MEDFIM,TamSX3("JC7_MEDFIM")[01],TamSX3("JC7_MEDFIM")[02]),; 	//08
			BOLETIM->JA2_NOME,; 															//09
			BOLETIM->JAF_DESMEC,; 															//10
			BOLETIM->JAE_DESC,; 															//11
			BOLETIM->JAS_TIPNOT,; 															//12
			Posicione("SX5",1,xFilial("SX5") + "F3" + BOLETIM->JC7_SITDIS,"X5_DESCRI"),; 	//13
			AcNomeProf(BOLETIM->JBL_MATPRF),; 																	//14
			BOLETIM->JAE_CARGA,; 															//15
			aGrade[I][3],; 																	//16
			aGrade[I][5],; 																	//17
			STR(aGrade[I][7],2,0),; 														//18
			aGrade[I][6],; 																	//19
			BOLETIM->JC7_CODLOC,; 															//20
			JAR->JAR_ANOLET,; 																//21
			JAR->JAR_PERIOD,; 																//22
			"",;  																			//NOTAS 23
			"",;  																			//FALTAS 24
			"",;																			//FREQUENCIA MINIMA 25
			BOLETIM->JC7_HABILI })
		Next I
		DbSelectArea("BOLETIM")
		dbSkip()
	EndDo
	
	For I:=1 to Len(aTRB)
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Montagem do Limite de faltas por diciplina ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		
		nFRQMin:=ACAW290Lim(	aTRB[I][3],; //TRB->JC7_CODCUR,;
		aTRB[I][4],; //TRB->JC7_PERLET,;
		aTRB[I][26],;  //TRB->JC7_HABILI,;
		aTRB[I][5],; //TRB->JC7_TURMA ,;
		aTRB[I][6],; //TRB->JC7_DISCIP,;
		aTRB[I][2] ) //TRB->JBL_MATPRF )
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Soma quantidade de Faltas³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		
		dbSelectArea("JCH")
		dbSetOrder(2) // filiaL+RA+curso+periodo+turma+diciplina
		dbSeek(xFilial("JCH")+aTRB[I][1]+aTRB[I][3]+aTRB[I][4]+aTRB[I][26]+aTRB[I][5]+aTRB[I][6])
		//dbSeek(xFilial("JCH")+TRB->JC7_NUMRA+TRB->JC7_CODCUR+TRB->JC7_PERLET+TRB->JC7_TURMA+TRB->JC7_DISCIP)
		nFalta := 0
		cChave2:= xFilial("JCH")+JCH->JCH_NUMRA+JCH->JCH_CODCUR+JCH->JCH_PERLET+JCH->JCH_HABILI+JCH->JCH_TURMA+JCH->JCH_DISCIP
		While !Eof() .and. cChave2 == xFilial("JCH")+JCH->JCH_NUMRA+JCH->JCH_CODCUR+JCH->JCH_PERLET+JCH->JCH_HABILI+JCH->JCH_TURMA+JCH->JCH_DISCIP
			nFalta += JCH_QTD
			dbSkip()
		EndDo
		aTRB[I][24] := STR(nFalta,6,0)
		aTRB[I][25] := STR(nFRQMin,6,0)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica se Existe nota para a Avaliacao³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		dbSelectArea("JBS")
		dbSetOrder(2) //filial+ra+curso+periodo+turma+diciplina+avaliacao
		dbSeek(xFilial("JBS")+aTRB[I][1]+aTRB[I][3]+aTRB[I][4]+aTRB[I][26]+aTRB[I][5]+aTRB[I][6]+aTRB[I][16])
		
		If Eof()
			cNOTA := "-"
		Else
			cNOTA := Transform(JBS->JBS_NOTA,ACPicture("JBS_NOTA"))
		EndIf
		
		aTRB[I][23] := cNOTA
		
		If aTRB[I][7] == "1"
			cTexto := STR0032 //"CURSANDO "
		ElseIf  aTRB[I][7] == "2"
			cTexto := STR0033 //"APROVADO "
		ElseIf  aTRB[I][7] == "3"
			cTexto := STR0034 //"REPROVADO POR NOTA "
		ElseIf  aTRB[I][7] == "4"
			cTexto := STR0035 //"REPROVADO POR FALTA "
		ElseIf  aTRB[I][7] == "5"
			cTexto := STR0036 //"REPROVADO POR NOTA E FALTA "
		ElseIf  aTRB[I][7] == "6"
			cTexto := STR0037 //"EXAME "
		ElseIf  aTRB[I][7] == "7"
			cTexto := STR0051 //"TRANCADO"
		ElseIf  aTRB[I][7] == "8"
			cTexto := STR0038 //"DISPENSADO "
		ElseIf  aTRB[I][7] == "9"
			cTexto := STR0052 //"CANCELADO"
		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Descricao do Periodo                    ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		dbSelectArea("JAR")
		dbSetOrder(1)
		dbSeek(xFilial("JAR")+aTRB[I][3]+aTRB[I][4]+aTRB[I][26])
		
		If lWeb
			aadd(aRetorno,{	Alltrim(aTRB[I][1] )    ,;   // 01 numero do ra
			Alltrim(aTRB[I][9] )    ,;   // 02 nome do aluno
			Alltrim(aTRB[I][2] )    ,;   // 03 matricula do professor
			Alltrim(aTRB[I][3] )    ,;   // 04 codigo do curso
			Alltrim(aTRB[I][10])    ,;   // 05 descricao do curso
			Alltrim(aTRB[I][4] )    ,;   // 06 codigo do periodo
			Alltrim(aTRB[I][5] )    ,;   // 07 codigo da turma
			Alltrim(aTRB[I][6] )    ,;   // 08 codigo da diciplina
			Alltrim(aTRB[I][11])    ,;   // 09 descricao da diciplina
			Alltrim(aTRB[I][13])    ,;   // 10 situacao do aluno
			Alltrim(aTRB[I][12])    ,;   // 11 nota unica
			Alltrim(aTRB[I][16])    ,;   // 12 codigo da avaliacao
			Alltrim(aTRB[I][18])    ,;   // 13 peso da nota
			Alltrim(aTRB[I][19])    ,;   // 14 tipo da avaliacao
			Alltrim(aTRB[I][23])    ,;   // 15 nota da avaliacao
			Alltrim(aTRB[I][24])    ,;   // 16 faltas
			Alltrim(aTRB[I][25])    ,;   // 17 limite de faltas
			Alltrim(aTRB[I][7] )    ,;   // 18 situacao do aluno na diciplina
			Alltrim(cTexto)         ,;   // 19 descricao da situacao do aluno na diciplina
			Alltrim(JAR->JAR_DPERLE),;   // 20 descricao do periodo
			Alltrim(aTRB[I][8] )    ,;   // 21 media final
			Alltrim(aTRB[I][5] )    ,;   // 22 item da avaliacao
			Alltrim(aTRB[I][21])    ,;   // 23 ano letivo
			Alltrim(aTRB[I][22])    ,;   // 24 periodo
			AllTrim(aTRB[I][26])    })   // 25 habilitacao
		Else  // Tratamento para o ERP
			aadd(aRetorno,{	Alltrim(aTRB[I][1] )     ,;   // 01 numero do ra
			Alltrim(aTRB[I][9] )     ,;   // 02 nome do aluno
			Alltrim(aTRB[I][2] )     ,;   // 03 matricula do professor
			Alltrim(aTRB[I][3] )     ,;   // 04 codigo do curso
			Alltrim(aTRB[I][10])     ,;   // 05 descricao do curso
			Alltrim(aTRB[I][4] )     ,;   // 06 codigo do periodo
			Alltrim(aTRB[I][5] )     ,;   // 07 codigo da turma
			Alltrim(aTRB[I][6] )     ,;   // 08 codigo da diciplina
			Alltrim(aTRB[I][11])     ,;   // 09 descricao da diciplina
			Alltrim(aTRB[I][13])     ,;   // 10 situacao do aluno
			Alltrim(aTRB[I][12])     ,;   // 11 nota unica
			Alltrim(aTRB[I][16])     ,;   // 12 codigo da avaliacao
			Alltrim(aTRB[I][18])     ,;   // 13 peso da nota
			Alltrim(aTRB[I][19])     ,;   // 14 tipo da avaliacao
			Alltrim(aTRB[I][23])     ,;   // 15 nota da avaliacao
			Alltrim(aTRB[I][24])     ,;   // 16 faltas
			Alltrim(aTRB[I][25])     ,;   // 17 limite de faltas
			Alltrim(aTRB[I][7] )     ,;   // 18 situacao do aluno na diciplina
			Alltrim(cTexto)          ,;   // 19 descricao da situacao do aluno na diciplina
			Alltrim(JAR->JAR_DPERLE) ,;   // 20 descricao do periodo
			Alltrim(aTRB[I][8] )     ,;   // 21 media final
			Alltrim(aTRB[I][5] )     ,;   // 22 item da avaliacao
			Alltrim(aTRB[I][14])     ,;   // 23 nome do professor
			aTRB[I][15]      ,;  // 24 carga horaria da disciplinas
			aTRB[I][20]      ,;   // 25 unidade
			aTRB[I][26]      })  // 26 habilitacao
		Endif
		
	Next I
EndIf

CLOSE QUERY "BOLETIM"

Return aRetorno







/*/
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³NotCon    ³ Autor ³ Rafael Rodrigues      ³ Data ³ 01/10/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Converte uma nota em um conceito.                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ NotCon()                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ ACAR270                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function NotCon( nMedia )
local cRet := ""

JAR->( dbSetOrder(1) ) // Ordem: Curso Vigente + Periodo Letivo
JAR->( dbSeek( xFilial("JAR")+TRB->CURVIG+TRB->SERIE+TRB->HABILI ) )

JDF->( dbSetOrder(1) )
JDF->( dbSeek( xFilial("JDF")+JAR->JAR_EQVCON ) )

while JDF->( !eof() ) .and. JDF->( JDF_FILIAL+JDF_CODIGO ) == xFilial("JDF")+JAR->JAR_EQVCON
	
	If ( nMedia >= JDF->JDF_NOTINI) .and. ( nMedia <= JDF->JDF_NOTFIN )
		
		cRet := JDF->JDF_CONCEI
		
		Exit
		
	EndIf
	JDF->(dbSkip())
end

Return cRet

/*/
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³Ac270VerMed³ Autor ³ Alberto Deviciente    ³ Data ³23/Jan/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Retorna a media quando for disciplina pai e apontamento por  ³±±
±±³          ³atividade.                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ Ac270VerMed()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ ACAR270                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Ac270VerMed(cRa, cCodCur, cPerLet, cHabili, cTurma, cDiscip, cCodAva)
Local aAreaJBS	:= JBS->( GetArea() )
Local cQuery 	:= ""
Local nNota 	:= 0
Local nPesos 	:= 0
Local aRet 		:= {}
Local lTemNt 	:= .F.

dbSelectArea("JAE")
dbSelectArea("JBS")

JBS->( dbSetOrder(1) ) //JBS_FILIAL+JBS_CODCUR+JBS_PERLET+JBS_HABILI+JBS_TURMA+JBS_CODDIS+JBS_CODAVA+JBS_NUMRA

if JAS->( FieldPos("JAS_PESO") ) > 0 //Peso da disciplina [-Componentes Curriculares-]
	cQuery := " select JAS_CODDIS, JAS_PESO PESO"
elseif JAE->( FieldPos("JAE_PESO") ) > 0
	cQuery := " select JAS_CODDIS, JAE_PESO PESO"
else
	cQuery := " select JAS_CODDIS, 1 PESO "
endif
cQuery += " from "
cQuery += RetSQLName("JAS") +" JAS, "
cQuery += RetSQLName("JAE") +" JAE "
cQuery += " where jas_filial = '"+xFilial("JAS")+"'
cQuery += "   and jas_filial = jae_filial "
cQuery += "   and jae_dispai = '"+cDiscip+"' "
cQuery += "   and jas_codcur = '"+cCodCur+"'
cQuery += "   and jas_perlet = '"+cPerLet+"'
cQuery += "   and jas_habili = '"+cHabili+"'
cQuery += "   and jas_coddis = jae_codigo "
cQuery += "   and jas.d_e_l_e_t_ = ' ' "
cQuery += "   and jae.d_e_l_e_t_ = ' ' "

cQuery := ChangeQuery( cQuery )
dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), "DISFIL", .F., .F. )
        
while DISFIL->( !eof() )
	if JBS->( dbSeek( xFilial("JBS")+cCodCur+cPerLet+cHabili+cTurma+DISFIL->JAS_CODDIS+cCodAva+cRa ) )
		nNota += JBS->JBS_NOTA * if(DISFIL->PESO == 0, 1, DISFIL->PESO)
		nPesos += if(DISFIL->PESO == 0, 1, DISFIL->PESO)
		lTemNt := .T.
	else
		lTemNt := .F.
	endif

	DISFIL->( dbSkip() )
end

DISFIL->( dbCloseArea() )

if lTemNt
	nNota := nNota / nPesos
	aAdd(aRet, nNota)
endif

SE1->(RestArea(aAreaJBS))

Return aRet

/*/
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³A270PrintMed³ Autor ³ Alberto Deviciente    ³ Data ³09/Fev/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Verifica se pode imprimir a media quando existir disciplina   ³±±
±±³          ³pai.                                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 - Num. do RA do aluno                                  ³±±
±±³          ³ ExpC2 - Codigo do Curso                                      ³±±
±±³          ³ ExpC3 - Periodo Letivo                                       ³±±
±±³          ³ ExpC4 - Habilitacao                                          ³±±
±±³          ³ ExpC5 - Turma                                                ³±±
±±³          ³ ExpC6 - Codigo da Disciplina Pai                             ³±±
±±³          ³ ExpC7 - Codigo da Avaliacao                                  ³±±
±±³          ³ ExpC8 - Tipo de Apontamento                                  ³±±
±±³          ³ ExpC9 - Codigo da Atividade                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ ExpL1 - (.T.) Permite mostrar a media da disciplina Pai      ³±±
±±³          ³         (.F.) Nao Permite mostrar a media da disciplina Pai  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ ACAR270                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function A270PrintMed( cNumRa, cCodCur, cPerLet, cHabili, cTurma, cDisPai, cCodAva, cApontAtiv, cAtiv )
Local aArea      := GetArea()
Local lRet 		 := .F.
Local cQuery 	 := ""
Local cDisFilhas := ""
Local nQtdDisFil := 0

//Query para Verificar quais as disciplinas filhas estao relacionadas a disciplina PAI
cQuery := " SELECT JAE_CODIGO "
cQuery += "   FROM "+RetSQLName("JAE")+ " JAE, "+RetSQLName("JAS")+" JAS "
cQuery += "  WHERE JAE_FILIAL = '"+xFilial("JAE")+"' "
cQuery += "    AND JAE_FILIAL = JAS_FILIAL "
cQuery += "    AND JAE_DISPAI = '"+cDisPai+"' "
cQuery += "    AND JAE_CODIGO = JAS_CODDIS "
cQuery += "    AND JAS_CODCUR = '"+cCodCur+"' "
cQuery += "    AND JAS_PERLET = '"+cPerLet+"' "
cQuery += "    AND JAS_HABILI = '"+cHabili+"' "
cQuery += "    AND JAE.D_E_L_E_T_ = ' ' "
cQuery += "    AND JAS.D_E_L_E_T_ = ' ' "

cQuery := ChangeQuery( cQuery )
dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), "QRYDIS", .F., .F. )

while QRYDIS->( !EoF() )
	nQtdDisFil++
	
	if Empty(cDisFilhas)
		cDisFilhas := "'"+AllTrim(QRYDIS->JAE_CODIGO)+"'"
	else
		cDisFilhas += ", '"+AllTrim(QRYDIS->JAE_CODIGO)+"'"
	endif
	QRYDIS->( dbSkip() )
end

QRYDIS->( dbCloseArea() )

if Empty(cDisFilhas)
	cDisFilhas := "' '"
endif


//Query para Verificar se o aluno possui todas as notas apontadas para todas as disciplinas filhas

if cApontAtiv == "1" .and. !Empty(cAtiv) //Avaliacao com Apont. por Atividade
	cQuery := " SELECT COUNT(*) QTD "
	cQuery += "   FROM "+RetSQLName("JDC")+ " JDC "
	cQuery += "  WHERE JDC_FILIAL = '"+xFilial("JBS")+"' "
	cQuery += "    AND JDC_CODCUR = '"+cCodCur+"' "
	cQuery += "    AND JDC_PERLET = '"+cPerLet+"' "
	cQuery += "    AND JDC_HABILI = '"+cHabili+"' "
	cQuery += "    AND JDC_TURMA  = '"+cTurma+"' "
	cQuery += "    AND JDC_CODDIS IN ( "+cDisFilhas+" ) "
	cQuery += "    AND JDC_CODAVA = '"+cCodAva+"' "
	cQuery += "    AND JDC_NUMRA  = '"+cNumRa+"' "
	cQuery += "    AND JDC_ATIVID = '"+cAtiv+"' "
	cQuery += "    AND JDC.D_E_L_E_T_ = ' ' "
else
	cQuery := " SELECT COUNT(*) QTD "
	cQuery += "   FROM "+RetSQLName("JBS")+ " JBS "
	cQuery += "  WHERE JBS_FILIAL = '"+xFilial("JBS")+"' "
	cQuery += "    AND JBS_CODCUR = '"+cCodCur+"' "
	cQuery += "    AND JBS_PERLET = '"+cPerLet+"' "
	cQuery += "    AND JBS_HABILI = '"+cHabili+"' "
	cQuery += "    AND JBS_TURMA  = '"+cTurma+"' "
	cQuery += "    AND JBS_CODDIS IN ( "+cDisFilhas+" ) "
	cQuery += "    AND JBS_CODAVA = '"+cCodAva+"' "
	cQuery += "    AND JBS_NUMRA  = '"+cNumRa+"' "
	cQuery += "    AND JBS.D_E_L_E_T_ = ' ' "
endif

cQuery := ChangeQuery( cQuery )
dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), "QRYJBS", .F., .F. )

//Compara a quantidade de notas apontadas com a quantidade de disciplinas filhas
//Se for igual, entao permite mostrar a media da disciplina Pai para determinada avaliacao
lRet := QRYJBS->QTD == nQtdDisFil

QRYJBS->( dbCloseArea() )

RestArea(aArea)

Return lRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ACR270SPaiºAutor  ³Cesar A. Bianchi    º Data ³  06/08/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Retorna a situacao final da disciplina pai, conforme a situaº±±
±±º          ³cao das disciplinas filhas, analisando por ORDEM            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ MP811 - Boletim                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function ACR270SPai(cRa,cDisPai,cCodCur,cPerlet,cHabili,cTurma,lMedFinPai)
Local cRet    := ""
Local cQuery  := ""
Local lSeq    := .F.
Local lPronto := .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se possui os campos JC7_SEQ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea('JC7')
lSeq := iif(JC7->(FieldPos("JC7_SEQ")) > 0,.T.,.F. )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se alguma das disciplinas filhas que o aluno cursa esta trancada³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cQuery := "SELECT JC7_SITUAC SITUAC FROM " + retsqlname('JC7') + " JC7, " + retsqlname('JAE') + " JAE "
cQuery += " WHERE JC7.JC7_FILIAL = '" + xFilial('JC7') + "' "
cQuery += " AND JAE.JAE_FILIAL = '" + xFilial('JAE') + "' "
cQuery += " AND JAE.JAE_DISPAI = '" + cDispai + "' "
cQuery += " AND JC7.JC7_DISCIP = JAE.JAE_CODIGO "
cQuery += " AND JC7_NUMRA = '" + cRa + "' "
cQuery += " AND JC7_CODCUR = '" + cCodCur + "' "
cQuery += " AND JC7_PERLET = '" + cPerlet + "' "
cQuery += " AND JC7_HABILI = '" + cHabili + "' "
cQuery += " AND JC7_TURMA = '"  + cTurma + "' "
cQuery += " AND JC7.D_E_L_E_T_ <> '*' "
cQuery += " AND JAE.D_E_L_E_T_ <> '*' "
cQuery += " ORDER BY JC7_NUMRA, JC7_CODCUR, JC7_PERLET, JC7_HABILI, JC7_TURMA, JC7.R_E_C_N_O_ DESC  "
cQuery += Iif(lSeq, ", JC7_SEQ DESC", "" )
cQuery := ChangeQuery(cQuery)
iif(Select('QRYTRA')>0,QRYTRA->(dbCloseArea()),Nil)
dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"QRYTRA", .F., .F.) 
            
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se alguma encontra-se REPROVADA³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ    
QRYTRA->(dbGoTop())
While QRYTRA->(!Eof()) .and. !lPronto
	if alltrim(QRYTRA->SITUAC) $ "3|4|5"
	 	cRet := STR0054 //REPROVADO
	 	lPronto := .T.
	 	Exit
	endif
	QRYTRA->(dbSkip())
endDo

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se alguma encontra-se em EXAME³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
QRYTRA->(dbGoTop())
While QRYTRA->(!Eof()) .and. !lPronto
	if alltrim(QRYTRA->SITUAC) == "6"
	 	cRet := STR0037 //EXAME
	 	lPronto := .T.
	 	Exit
	endif
	QRYTRA->(dbSkip())
endDo        
    
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se alguma encontra-se em CURSANDO³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
QRYTRA->(dbGoTop())
While QRYTRA->(!Eof()) .and. !lPronto
	if alltrim(QRYTRA->SITUAC) == "1"
	 	cRet := '' 
	 	lPronto := .T.
	 	Exit
	endif
	QRYTRA->(dbSkip())
endDo        

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Por fim, verifica se todas estao APROVADAS³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
QRYTRA->(dbGoTop()) 
While QRYTRA->(!Eof()) .and. !lPronto
	if alltrim(QRYTRA->SITUAC) == "2"
	 	cRet := STR0033 //APROVADO
	else
		cRet := ""   
		lPronto := .F.
		Exit
	endif
	QRYTRA->(dbSkip())
endDo  
    
//ÚÄÄÄÄÄÄÄÄÄÄ¿
//³Fecha Area³
//ÀÄÄÄÄÄÄÄÄÄÄÙ
iif(Select('QRYTRA')>0,QRYTRA->(dbCloseArea()),Nil)
Return cRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CRIASX1   ºAutor  ³ Otacilio A. Junior º Data ³ 19/06/2007  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Altera Pergunta caso o tamanho da pergunta de contrato sejaº±±
±±º          ³ menor que 12                                               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function AjustaSX1()

Local aRegs:=	{}
Local _i   := 0
Local _j   := 0
Local nTam := 0

aadd(aRegs,{cPerg,"11","Curso Vigente De ?            ",""                              ,""                              ,"mv_chb","C",06,0,0,"G","","mv_par11","","","","","","","","","","","","","","","","","","","","","","","","","JAH","S","","","",""})
aadd(aRegs,{cPerg,"12","Curso Vigente Ate ?           ",""                              ,""                              ,"mv_chc","C",06,0,0,"G","","mv_par12","","","","","","","","","","","","","","","","","","","","","","","","","JAH","S","","","",""})
aadd(aRegs,{cPerg,"13","Periodo Letivo De ?           ",""                              ,""                              ,"mv_chd","C",02,0,0,"G","","mv_par13","","","","","","","","","","","","","","","","","","","","","","","","","","S","","","",""})
aadd(aRegs,{cPerg,"14","Periodo Letivo Ate ?          ",""                              ,""                              ,"mv_che","C",02,0,0,"G","","mv_par14","","","","","","","","","","","","","","","","","","","","","","","","","","S","","","",""})
aadd(aRegs,{cPerg,"15","Turma De ?                    ",""                              ,""                              ,"mv_chf","C",03,0,0,"G","","mv_par15","","","","","","","","","","","","","","","","","","","","","","","","","","S","","","",""})
aadd(aRegs,{cPerg,"16","Turma Ate ?                   ",""                              ,""                              ,"mv_chg","C",03,0,0,"G","","mv_par16","","","","","","","","","","","","","","","","","","","","","","","","","","S","","","",""})
aadd(aRegs,{cPerg,"17","RA    De ?                    ",""                              ,""                              ,"mv_chh","C",15,0,0,"G","","mv_par17","","","","","","","","","","","","","","","","","","","","","","","","","JA2","S","","","",""})
aadd(aRegs,{cPerg,"18","RA    Ate ?                   ",""                              ,""                              ,"mv_chi","C",15,0,0,"G","","mv_par18","","","","","","","","","","","","","","","","","","","","","","","","","JA2","S","","","",""})
aadd(aRegs,{cPerg,"19","Todas Situações ?             ",""                              ,""                              ,"mv_chj","N",01,0,1,"C","","mv_par19","Sim","","","","","Nao","","","","","","","","","","","","","","","","","","","","S","","","",""})
aadd(aRegs,{cPerg,"20","Status do Aluno?              ",""                              ,""                              ,"mv_chk","N",01,0,1,"C","","mv_par20","Ativo"  ,"","","","","Transferidos","","","","","Demais Inativos","","","","","Todos","","","","","","","","","","N","","","",""})

SX1->(dbSetOrder(1))  
nTam:= Len(SX1->X1_GRUPO)
For _i:=1 to Len(aRegs)
	IF SX1->( !dbSeek( Padr(aRegs[_i,1],nTam)+aRegs[_i,2] ) )
		SX1->(RecLock("SX1", .T. ))
		For _j:=1 to SX1->(FCount())
			If _j <= Len(aRegs[_i])
				SX1->(FieldPut(_j,aRegs[_i,_j]))
			Endif
		Next _J
		SX1->(MsUnlock())
	ELSE
		SX1->(RecLock("SX1", .F. ))
		For _j:=1 to SX1->(FCount())
			if AllTrim(SX1->(Field(_j))) <> "X1_CNT01"
				If _j <= Len(aRegs[_i])
					SX1->(FieldPut(_j,aRegs[_i,_j]))
				Endif
			endif
		Next _J
		SX1->(MsUnlock())
	
	END
NEXT _I

Return
