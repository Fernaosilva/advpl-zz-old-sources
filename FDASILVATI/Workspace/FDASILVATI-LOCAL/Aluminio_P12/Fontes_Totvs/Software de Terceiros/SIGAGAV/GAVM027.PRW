#include "protheus.ch"
#include "gavm027.ch"

#DEFINE _LIDLG		aSize[ 7 ]
#DEFINE _CIDLG		0
#DEFINE _LFDLG		aSize[ 6 ]
#DEFINE _CFDLG		aSize[ 5 ]

// Define's para o array de apontamentos
#define _APTAMARRAY 7 // Numero de elementos de cada linha

#define _APRECNO	1 // Recno do apontamento
#define _APANTREC	2 // Tipo do apontamento (antec. de recebimento ou não)
#define _APCONTRA	3 // Contrato do apontamento
#define _APVALOR	4 // Valor do apontamento
#define _APASSUNTO	5 // Assunto do apontamento
#define _APVLREAL	6 // Valor real do apontamento (para honorarios)
#define _APHORAS	7 // Horas Faturas/Reais (array 2) - somente honoraios

// Define's para o array de faturas
#define _FATTAMARR	10 // Numero de elementos 

#define _FATANTREC		1 // Antecipacao de recebimento
#define _FATCONTRA		2 // Contrato
#define _FATVALOR		3 // Valor
#define _FATVLREAL		4 // Valor real (para honorarios)
#define _FATHORAS		5 // Array de horas faturadas/apontadas (2 dimensoes) - para honorarios (ftp - principal)
#define _FATASSUNTO		6 // Array de assuntos
#define _FATVALASSUN	7 // Array de valor de assuntos
#define _FATVLRASSUN	8 // Array de valore real de assuntos
#define _FATHORASSUN	9 // Array de horas de assuntos
#define _FATRECAPO		10 // Array de recnos de apontamentos


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Posições dos elementos do array com os dados de impostos		³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

#define _ITAMARRAY	6

#define _IIRRF			1 // Elemento com o valor do IRRF
#define _IISS			2 // Elemento com o valor do ISS
#define _IINSS			3 // Elemento com o valor do INSS
#define _ICSLL			4 // Elemento com o valor do CSLL
#define _IPIS			5 // Elemento com o valor do PIS
#define _ICOFINS		6 // Elemento com o valor do COFINS

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GAVM027   ºAutor  ³Ricardo C. de Mattosº Data ³  11/04/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Rotina de geração de faturas de Pontuais                   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SIGAGAV                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/                             
Function GAVM027

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

// Variáveis de seleção de área e de filtros, com inicializadores default
Local cCliDe		:= Space(TamSX3("A1_COD")[1])
Local cLojaDe		:= Space(TamSX3("A1_LOJA")[1])
Local cCliAte		:= Replicate("z",TamSX3("A1_COD")[1])
Local cLojaAte		:= Replicate("z",TamSX3("A1_LOJA")[1])
Local cContraDe		:= Space(TamSX3("FSC_CODIGO")[1])
Local cContraAte	:= Replicate("z",TamSX3("FSC_CODIGO")[1])
Local cAssuntoDe	:= Space(TamSX3("FSB_CODIGO")[1])
Local cAssuntoAte	:= Replicate("z",TamSX3("FSB_CODIGO")[1])
Local cTpEvento		:= "1" // Define que eventos serão trazidos
Local cFiltraFat	:= "1" // Filtra ou não adiantamentos já faturados.

Local cPergX := 'GVM27X' // Primeiro filtro de perguntas (honorarios, despesas ou eventos)
Local cPerg	 := '' // Pergunta padrão (SX1).

// Variável para armazenar valor da marca do markbrowse
Local cMarca	:= ""

Private cCadastro := STR0001 // "Geração de Faturas Pontuais"

Private aRotina := 	MenuDef()

// Variáveis para armazenar o alias da tabela que está sendo transferida e os recnos dos apontamentos selecionados
Private aRecApon	:= {}

// Variáveis para filtro, utilizadas em vários pontos da rotina
Private aIndApon := {}
Private cFilRot	 := ""
Private cFiltro	 := ""
Private bFiltro	 := { || }

Private cAliasApo 	:= "" // Alias dos apontamentos
Private cNatureza 	:= "" //SuperGetMv("MV_GAVNTHO",.F.,"") // Natureza padrão para honorários
Private nTipoNat	:= 1 // Tipo de natureza (1=honorario,2=despesas)
Private lAglutina	:= .F. // Aglutina por contrato

Private aSize := MsAdvSize( .T. , SetMDIChild() )  // Define e utilização de janela padrão Microsiga

// Privates para Lancamentos Contabeis
Private lMostraLC	:= .F.
Private lAglutLC	:= .F.
Private lOnLineLC	:= .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se o programa esta sendo executado p/modulo SIGAGAV ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if ! AmIIn(65)
	Return .F.
endif
/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
  ³ Variaveis utilizadas para parametros GVM27X                                    ³
  ³ mv_par01        //  Tipo de apontamento 1=honorarios,2=despesas,3=eventos      ³
  | mv_par02  		// Lan‡.Contab.On-Line? Sim(1) ou não  (2)                       ³
  ³ mv_par03        //  Aglut. Lan‡amentos ? Sim(1) ou não (2)                     ³
  ³ mv_par04        //  Mostra Lanç. Contab ?  Sim(1) ou não (2)                   ³
  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/

If Pergunte(cPergX,.T.)

	lOnLineLC	:= mv_par02 == 1
	lAglutLC	:= mv_par03 == 1
	lMostraLC	:= mv_par04 == 1
	
	If lOnLineLC .and. __TTSInUse
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Nao e' permitido utilizar Lancamento On-Line com TTS ativado ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		HELP(" ",1,"460TTSLANC")
		Return(.T.)
		
	Endif

	cAliasApo := If(mv_par01==1,"FSL",If(mv_par01==2,"FSI","FSR"))
	cPerg := If(mv_par01==3,"GVM27A",'GVM27B')

	/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	  ³ Variaveis utilizadas para parametros (Eventos - GVM27A)                        ³
	  ³ mv_par01        //  Cliente de                                                 ³
	  ³ mv_par02        //  Loja de                                                    ³
	  ³ mv_par03        //  Cliente ate                                                ³
	  ³ mv_par04        //  Loja ate                                                   ³
	  ³ mv_par05        //  Contrato de                                                ³
	  ³ mv_par06        //  Contrato ate                                               ³
	  ³ mv_par07        //  Assunto de                                                 ³
	  ³ mv_par08        //  Assunto ate                                                ³
	  ³ mv_par09        //  Define quais eventos serão mostrados (Adiant.,Não Ad.,Todos³
	  ³ mv_par10        //  Filtra ou não adiantamentos já faturados                   ³
	  ³ mv_par11        //  Indica a natureza dos titulos a serem gerados              ³
	  ³ mv_par12        //  Indica se havera aglutinacao por contrato                  ³
	  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
		
	/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	  ³ Variaveis utilizadas para parametros (Honorarios e despesas - GVM27B)          ³
	  ³ mv_par01        //  Cliente de                                                 ³
	  ³ mv_par02        //  Loja de                                                    ³
	  ³ mv_par03        //  Cliente ate                                                ³
	  ³ mv_par04        //  Loja ate                                                   ³
	  ³ mv_par05        //  Contrato de                                                ³
	  ³ mv_par06        //  Contrato ate                                               ³
	  ³ mv_par07        //  Assunto de                                                 ³
	  ³ mv_par08        //  Assunto ate                                                ³
	  ³ mv_par09        //  Filtra ou não adiantamentos já faturados                   ³
	  ³ mv_par10        //  Indica se havera aglutinacao por contrato                  ³
	  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/

	If Pergunte(cPerg,.T.)
	
		cCliDe		:= mv_par01
		cLojaDe		:= mv_par02
		cCliAte		:= mv_par03
		cLojaAte	:= mv_par04
		cContraDe	:= mv_par05
		cContraAte	:= mv_par06
		cAssuntoDe	:= mv_par07
		cAssuntoAte	:= mv_par08    
		If cAliasApo == 'FSR'
			cTpEvento	:= Str(mv_par09,1)
			cFiltraFat	:= Str(mv_par10,1)
			nTipoNat	:= mv_par11
			lAglutina	:= mv_par12 == 1
		Else 
			nTipoNat	:= If(cAliasApo=='FSL',1,2)
			cFiltraFat	:= Str(mv_par09,1)
			lAglutina	:= mv_par10 == 1
		EndIf
	
		// Definicao de natureza de acordo com parametro
		cNatureza := SuperGetMv(If(nTipoNat==1,"MV_GAVNTHO","MV_GAVNTDE"),.F.,"")
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica se as naturezas estao cadastradas como parametros   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
		SED->(DbSetOrder(1))
		
		If Empty(cNatureza)
			
			MsgStop(If(nTipoNat==1,STR0007,STR0018)) // "O Parâmetro MV_GAVNTHO(Natureza de Honorários) não está cadastrado. A rotina não prosseguirá."
																	// "O Parâmetro MV_GAVNTDE(Natureza de Despesas) não está cadastrado. A rotina não prosseguirá."
			
		ElseIf !SED->(DbSeek(xFilial("SED")+cNatureza))
			
			MsgStop( STR0008 + cNatureza + If(nTipoNat==1,STR0009,STR0019)) // "O código "###", informado no parâmetro MV_GAVNTHO (Honorários), não existe no cadastro de Naturezas."
																															// ", informado no parâmetro MV_GAVNTDE (Despesas), não existe no cadastro de Naturezas."			
		Else		
	
			/*
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Monta o filtro ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			*/
			cFiltro := cAliasApo+"_FILIAL == '" + xFilial("FSR") + "' .and. "
			cFiltro += cAliasApo+"_CODCLI >= '" + cCliDe +"' .and. "
			cFiltro += cAliasApo+"_LOJA >= '" + cLojaDe +"' .and. " 
			cFiltro += cAliasApo+"_CODCLI <= '" + cCliAte +"' .and. "
			cFiltro += cAliasApo+"_LOJA <= '" + cLojaAte +"' .and. " 
			cFiltro += cAliasApo+"_CONTRA >= '" + cContraDe +"' .and. "
			cFiltro += cAliasApo+"_CONTRA <= '" + cContraAte +"' .and. "
			cFiltro += cAliasApo+"_ASSUNT >= '" + cAssuntoDe +"' .and. "
			cFiltro += cAliasApo+"_ASSUNT <= '" + cAssuntoAte +"' .and. "
			cFiltro += "Empty("+cAliasApo+"_IDPFAT) "

			If cAliasApo=='FSR'

				// Define o tipo de evento a ser exibido. Se for escolhido '3' (todos), não filtra por tipo
				If cTpEvento == "1" // Apenas adiantamentos
					cFiltro += " .and. FSR_ANTREC == '1' "
				ElseIf cTpEvento == "2" // Apenas não adiantamentos
					cFiltro += " .and. FSR_TPAPON = '" + AllTrim(Str(nTipoNat)) + "' " // Filtra tipo de apontamentos
					cFiltro += " .and. FSR_ANTREC == '2' "
				EndIf
				
			EndIf

			// Verifica se irá filtrar os faturados
			If cFiltraFat == "2"

				cFiltro += " .And. "+cAliasApo+"_FFATU == '2'"

			EndIf
		
			cFilRot := cFiltro // Guarda o filtro original para utilização na rotina de filtro específico
			
			bFiltro := {|| FilBrowse( cAliasApo, @aIndApon, @cFiltro ) } // Monta bloco para filtragem
			
			 // Executa filtro 
			MsAguarde( { || Eval(bFiltro) } , STR0010	) //"Aguarde. Filtrando registros."
			
			cMarca := GetMark(,"FSR","FSR_OK") // Recebe marca para utilização no borwse
			
			MarkBrow(cAliasApo,cAliasApo+"_OK",cAliasApo+"_FFATU=='1'",,,cMarca,"GVM027MAll()",,,,"GVM027Mark()")
			
			EndFilBrw(cAliasApo,aIndApon)
			
		EndIf // Validacao de naturezas
		
	EndIf // Pergunte(cPerg,.T.)
	
EndIf // Pergunte(cPergX,.T.)
	
Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ GVM027MAll  ³ Autor ³ Ricardo C. de Mattos  ³ Data ³ 11/04/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Grava marca no campo OK, de todos os registros do Browse      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GVM027MAll()                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Gestao Advocaticia                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function GVM027MAll()

Local aArea		:= (cAliasApo)->(GetArea())
Local nErros	:= 0

(cAliasApo)->(DbSeek(xFilial(cAliasApo)))

While !(cAliasApo)->(Eof()) .and. (cAliasApo)->&(cAliasApo+"_FILIAL") == xFilial(cAliasApo)
	
	If !GVM027Mark(.T.)
		nErros++
	EndIf
	
	(cAliasApo)->(DbSkip())
	
Enddo

If nErros > 0

	MsgStop(AllTrim(Str(nErros)) + STR0028) // " apontamentos não foram selecionados por apresentarem problemas com contrato ou assunto."

EndIf

RestArea(aArea)

MarkBRefresh()

Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ GVM027Mark  ³ Autor ³ Ricardo C. de Mattos  ³ Data ³ 11/04/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Grava marca no campo OK, do registro atual do Browse          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GVM027Mark()                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ GAVM027                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function GVM027Mark(lMarkAll)

Local cMarca 		:= ThisMark()
Local nPosRec		:= 0
Local nTamOK		:= TamSX3(cAliasApo+"_OK")[1]
Local nContrato		:= 0
Local nAssunto		:= 0
Local lRet			:= .T.

DEFAULT lMarkAll	:= .F.

If (cAliasApo)->&(cAliasApo+"_FFATU") == "2" // Só marca os liberados para faturamento

	(cAliasApo)->(RecLock(cAliasApo,.F.))
	
	If (cAliasApo)->&(cAliasApo+"_OK") == cMarca
		
		(cAliasApo)->&(cAliasApo+"_OK") := Space(nTamOK)
		
		nPosRec := aScan(aRecApon,{ | _aRec | _aRec[_APRECNO]==(cAliasApo)->(Recno())} )
		aDel(aRecApon,nPosRec)
		aSize(aRecApon,Len(aRecApon)-1)
		
	Else
		
		// Validacao de contrato
		If !Empty((cAliasApo)->&(cAliasApo+'_CONTRA'))
		
			nContrato := GavContrato((cAliasApo)->&(cAliasApo+"_CONTRA"),(cAliasApo)->&(cAliasApo+"_DATA"))
			
			If !(lRet := (nContrato != 0)) .And. !lMarkAll
				MsgStop(STR0029) // "Este apontamento tem divergência com a vigência do contrato."
			EndIf
		
		EndIf
		
		// Validacao de Assunto
		If lRet .And. !Empty((cAliasApo)->&(cAliasApo+'_ASSUNT'))
		
			FSB->(DbOrderNickName('FSB_CONTRA'))
			FSB->(DbSeek(xFilial('FSB')+(cAliasApo)->&(cAliasApo+'_CONTRA')+(cAliasApo)->&(cAliasApo+'_ASSUNT')))
			
			nAssunto := FSB->(Recno())

/*			nAssunto := GavRecAssu((cAliasApo)->&(cAliasApo+"_ASSUNT"),(cAliasApo)->&(cAliasApo+"_DATA"))[1]
		
			If !(lRet := (nAssunto != 0)) .And. !lMarkAll
				MsgStop("Este apontamento tem divergência com o assunto.")
			EndIf
*/
		EndIf

		If lRet
		
			// Verifica se o apontamento pode ser faturado
			lRet := GVM009LibF(cAliasApo,If(cAliasApo=='FSL',1,If(cAliasApo=='FSI',2,3)),.T.)
			If !lRet
				MsgStop(STR0030) // "Este apontamento não está liberado para pré-faturamento."
			EndIf
		
		EndIf
		
		If lRet

			(cAliasApo)->&(cAliasApo+"_OK") := cMarca
			
			aAdd(aRecApon,{	(cAliasApo)->(Recno()),;
									If(cAliasApo=='FSR',FSR->FSR_ANTREC,"2"),; // Nao existem adiantamentos para honorarios e despesas
									nContrato,; // Recno do contrato
									If(cAliasApo=='FSR',FSR->FSR_VLREAL,(cAliasApo)->&(cAliasApo+"_SALDO")*(cAliasApo)->&(cAliasApo+"_VLRUNI")),;
									nAssunto,; // Recno do assunto
									If(cAliasApo=='FSL',FSL->FSL_HRCENT * FSL->FSL_VLRUNI,0.00),; // valor real
									If(cAliasApo=='FSL',{FSL->FSL_SALDO,FSL->FSL_HRCENT},{0,0}) }) // Horas (saldo/reais)
										
		EndIf

	EndIf
		
	(cAliasApo)->(MsUnlock())

EndIf
	
MarkBRefresh()

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GVM027Pesq | Autor ³ Ricardo C. de Mattos³ Data ³11/04/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Pesquisa apontamentos                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GVM027Pesq()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GAVM027                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/                         
Function GVM027Pesq( cAlias, nReg, nOpc)

Local nOrder 	:= (cAlias)->(IndexOrd())
Local nRecno	:= 0

AxPesqui(cAlias,nReg,nOpc)     

nRecno := (cAlias)->(Recno())
(cAlias)->(DbSetOrder(nOrder))
MsAguarde({ || Eval(bFiltro) },STR0010)   // "Aguarde. Filtrando registros."
(cAlias)->(DbGoto(nRecno))
	
Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ GVM027Vis   ³ Autor ³ Ricardo C. de Mattos  ³ Data ³ 11/04/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Visualização de apontamento(axvisual)                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GVM027Vis()                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ GAVM027                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/                         
Function GVM027Vis(cAlias,nReg,nOpc)

Local nOrder 	:= (cAlias)->(IndexOrd())

AxVisual(cAlias,nReg,nOpc)

(cAlias)->(DbSetOrder(nOrder))
MsAguarde({ || Eval(bFiltro) },STR0010)   // "Aguarde. Filtrando registros."
(cAlias)->(DbGoto(nReg))

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GVM027Filt | Autor ³ Ricardo C. de Mattos³ Data ³11/04/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Filtro de registros                                        ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GVM027Filt()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GAVM027                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function GVM027Filt(cAlias,nReg,nOpc)

Local cMarca 	:= ThisMark()

Static cFilNovo := ""

EndFilBrw(cAlias,aIndApon)	
cFilNovo := BuildExpr(cAlias,NIL,cFilNovo,.F.)
cFiltro := cFilRot + " .and. " + If(!Empty(cFilNovo),cFilNovo,".T.")

MsAguarde({ || Eval(bFiltro) },STR0010)   // "Aguarde. Filtrando registros."
	
Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GVM027Cnt  | Autor ³ Alexandre B. Silva  ³ Data ³26/10/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Totaliza apontamentos selecionados                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GVM027Cnt()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GAVM027                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function GVM027Cnt(cAlias,nReg,nOpc)

Local aArea 	:= GetArea()
Local nQtdApo 	:= Len(aRecApon)
Local nValApo 	:= 0.00
Local oDlgCount

aEval(aRecApon, { | _aRec | nValApo += _aRec[_APVALOR] } )

MsgAlert(STR0031 + Transform(nQtdApo,"@E 999,999") + CRLF + ; // "Total de Registros Selecionados: "
			STR0032 + Transform(nValApo,"@E 999,999,999.99") ) // "Valor Total: "
			
RestArea(aArea)

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GVM027LEG  | Autor ³ Ricardo C. de Mattos³ Data ³11/04/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Exibe uma legenda contendo as descricoes das cores dos     ³±±
±±³          ³ status dos eventos contratuais                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GVM027LEG()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GAVM027                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function GVM027LEG()
                       
Local aLegenda := { 	{"BR_VERDE", STR0011	 },; // "Liberado para faturamento."
							{"BR_VERMELHO", STR0012 } } // "Faturado."

BrwLegenda( STR0013, STR0014, aLegenda )//"Status de Apontamentos"###"Legenda"

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GVM027Gera | Autor ³ Ricardo C. de Mattos³ Data ³12/04/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Geração de Faturas de Eventos Contratuais                  ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GVM027Gera()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GAVM027                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function GVM027Gera(cAlias,nReg,nOpc)

Local oProcess // Objeto do processo de transferência

If Len(aRecApon) > 0 // Existem apontamentos selecionados

	Processa({|lEnd| GVM027XGer(aRecApon) }, STR0015, STR0016) //"Aguarde..."###"Gerando Faturas..."
	
Else

	MsgStop(STR0017) //"Não existem apontamentos selecionados para a geração."

EndIf

MsAguarde({ || Eval(bFiltro) },STR0010)  //"Aguarde. Filtrando registros."

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GVM027XGer | Autor ³ Ricardo C. de Mattos³ Data ³12/04/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Geração de Faturas de Eventos (processamento interno)      ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GVM027XGer()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GAVM027                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function GVM027XGer(aRecApon)

Local nLenRec		:= Len(aRecApon)
Local nLoopRec		:= 0
Local nLoopAux		:= 0
Local cIdPFat		:= ""
Local cNumPFat		:= ""
Local cIdFat		:= ""
Local cNumFat		:= ""
Local cMoeda		:= ""
Local cContato		:= ""
Local cNatFat		:= ""
Local nRecnoFSC		:= 0
Local nRecnoFSB		:= 0
Local cPrefixo		:= GetNewPar("MV_GAVPRCR","") // Prefixo padrão do título
Local cTipoTit		:= Left(GetNewPar("MV_GAVTPCR",Space(TamSX3("E1_TIPO")[1])),TamSX3("E1_TIPO")[1]) // Tipo de título padrão
Local aParcelas		:= {}
Local lErro			:= .F.
Local aFaturas		:= {}
Local nPosCont		:= 0
Local nPosAssunto	:= 0

Local oPanelFat		// Objeto panel para exibicao das faturas geradas
Local oGetFat		// Objeto get para exibicao das faturas geradas
Local aHeadFat		:= {} // Array para header da listbox de faturas geradas
Local aDispFat		:= {} // Array para listbox de faturas geradas.
Local aRecsFat		:= {} // Array com os recnos do aDispFat

Local lGVM027FT		:= ExistBlock("GVM027FT") // Verifica se existe P.E. para cálculo do número da fatura
Local cAuxNumFt		:= "" // Variável auxiliar que recebe o retorno do P.E.

Local lLancPad70	:= lOnLineLC .And. VerPadrao("970") // LP Cabeçalho de Fatura
Local lLancPad71	:= lOnLineLC .And. VerPadrao("971") // LP Itens (honorários)
Local lLancPad72	:= lOnLineLC .And. VerPadrao("972") // LP Itens (despesas)
Local lLancPad73	:= lOnLineLC .And. VerPadrao("973") // LP Itens (eventos)

Local nHdlPrv		:= 0
Local cLoteFat		:= ""
Local cArqFat		:= ""
Local nTotalLC		:= 0.00
Local aFlagCTB		:= {}
Local lUsaFlag 		:= GetNewPar("MV_CTBFLAG",.F.) .And. CtbInUse() // Utiliza flag contabil

If lLancPad70 .Or. lLancPad71 .Or. lLancPad72 .Or. lLancPad73

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³  Posiciona numero do lote para lancamentos do fatur. ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cLoteFat := If(SX5->(DbSeek(cFilial+"09FAT")),Trim(X5Descri()),"FAT ")

	If (nHdlPrv := HeadProva(cLoteFat,"GAVM027",Subs(cUsuario,7,6),@cArqFat)) <= 0
	
		HELP(" ",1,"HDLNAOGERA")
		Return .T.
		
	EndIf
	
EndIf

ProcRegua(nLenRec) // Seta regua de processamento

// Ordena o array por tipo de evento (primeiro os de antecipação de valores)
aRecApon := aSort(aRecApon,,,{ | _x, _y | _x[_APANTREC] < _y[_APANTREC] })	

// Cria o array de Faturas
For nLoopRec := 1 To nLenRec

	IncProc(STR0020) // "Preparando dados para faturamento..."

	If aRecApon[nLoopRec][_APANTREC] == "2" .And. lAglutina // Nao e adiantamento e aglutina apontamentos
	
		// Verifica se o contrato ja existe no array de faturas
		nPosCont := aScan(aFaturas,{ | _aFat | ;
												_aFat[_FATCONTRA] == aRecApon[nLoopRec][_APCONTRA] .And. ;
												_aFat[_FATANTREC] == "2" } )
		
	Else
	
		nPosCont := 0
		
	EndIf
	
	If nPosCont > 0 // Contrato ja consta do array, acumula valor e alimenta array de assuntos e recnos
	
		aFaturas[nPosCont][_FATVALOR] += aRecApon[nLoopRec][_APVALOR]
		aFaturas[nPosCont][_FATVLREAL] += aRecApon[nLoopRec][_APVLREAL]
		aFaturas[nPosCont][_FATHORAS][1] += aRecApon[nLoopRec][_APHORAS][1] // horas pre-faturadas
		aFaturas[nPosCont][_FATHORAS][2] += aRecApon[nLoopRec][_APHORAS][2] // horas trabalhadas

		If (nPosAssunto := aScan(aFaturas[nPosCont][_FATASSUNTO],aRecApon[nLoopRec][_APASSUNTO])) == 0
		
			aAdd(aFaturas[nPosCont][_FATASSUNTO],aRecApon[nLoopRec][_APASSUNTO])
			aAdd(aFaturas[nPosCont][_FATVALASSUN],aRecApon[nLoopRec][_APVALOR])
			aAdd(aFaturas[nPosCont][_FATVLRASSUN],aRecApon[nLoopRec][_APVLREAL])
			aAdd(aFaturas[nPosCont][_FATHORASSUN],aClone(aRecApon[nLoopRec][_APHORAS]))

		Else
		
			aFaturas[nPosCont][_FATVALASSUN][nPosAssunto] += aRecApon[nLoopRec][_APVALOR]
			aFaturas[nPosCont][_FATVLRASSUN][nPosAssunto] += aRecApon[nLoopRec][_APVLREAL]
			aFaturas[nPosCont][_FATHORASSUN][nPosAssunto][1] += aRecApon[nLoopRec][_APHORAS][1]
			aFaturas[nPosCont][_FATHORASSUN][nPosAssunto][2] += aRecApon[nLoopRec][_APHORAS][2]
			
		EndIf

		aAdd(aFaturas[nPosCont][_FATRECAPO],aRecApon[nLoopRec][_APRECNO])
		
	Else // Cria novo elemento
	
		aAdd(aFaturas,Array(_FATTAMARR))
		aFaturas[Len(aFaturas)][_FATANTREC]		:= aRecApon[nLoopRec][_APANTREC]
		aFaturas[Len(aFaturas)][_FATCONTRA]		:= aRecApon[nLoopRec][_APCONTRA]
		aFaturas[Len(aFaturas)][_FATVALOR]		:= aRecApon[nLoopRec][_APVALOR]
		aFaturas[Len(aFaturas)][_FATVLREAL] 	:= aRecApon[nLoopRec][_APVLREAL]    
		aFaturas[Len(aFaturas)][_FATHORAS] 		:= aClone(aRecApon[nLoopRec][_APHORAS])
		aFaturas[Len(aFaturas)][_FATASSUNTO]	:= { aRecApon[nLoopRec][_APASSUNTO] }
		aFaturas[Len(aFaturas)][_FATVALASSUN]	:= { aRecApon[nLoopRec][_APVALOR] }
		aFaturas[Len(aFaturas)][_FATVLRASSUN]	:= { aRecApon[nLoopRec][_APVLREAL] }
		aFaturas[Len(aFaturas)][_FATHORASSUN] 	:= { aClone(aRecApon[nLoopRec][_APHORAS]) }
		aFaturas[Len(aFaturas)][_FATRECAPO]		:= { aRecApon[nLoopRec][_APRECNO] }
		
	EndIf
	
Next nLoopRec

nLenRec := Len(aFaturas)

ProcRegua(nLenRec)

// Percorre array de apontamentos
For nLoopRec := 1 to nLenRec

	IncProc(STR0016) // "Gerando Faturas..."

	If !Empty(aFaturas[nLoopRec][_FATVALOR])

		cContato := ""
		cMoeda	:= "1"
	
		// Posiciona tabela de contratos, se for necessário
		If !Empty(aFaturas[nLoopRec][_FATCONTRA])
	
			FSC->(DbGoTo(aFaturas[nLoopRec][_FATCONTRA]))
			
			// Posiciona tabela de clientes
			SA1->(DbSeek(xFilial("SA1")+FSC->FSC_CODCLI+FSC->FSC_LOJA))
			
			cContato := FSC->FSC_CONTAT
	
			cMoeda	:= If(nTipoNat==1,FSC->FSC_MOEDA,FSC->FSC_MOEDDE)
	
		Else
		
			// Posiciona tabela de apontamentos
			(cAliasApo)->(DbGoTo(aFaturas[nLoopRec][_FATRECAPO][1]))	
	
			// Posiciona tabela de clientes
			SA1->(DbSeek(xFilial("SA1")+(cAliasApo)->&(cAliasApo+"_CODCLI")+(cAliasApo)->&(cAliasApo+"_LOJA")))
	
		EndIf
	
		// Se só possuir um assunto, pega o recno
		If Len(aFaturas[nLoopRec][_FATASSUNTO]) == 1
	
			FSB->(DbGoto(aFaturas[nLoopRec][_FATASSUNTO][1]))
			
			cContato := FSC->FSC_CONTAT
				
		EndIf
	
		// Define natureza a ser utilizada
		cNatFat := If(nTipoNat==2,cNatureza,If(!Empty(SA1->A1_NATUREZ),SA1->A1_NATUREZ,cNatureza))
		
		// Calculo dos impostos, se não for adiantamento
		If cAliasApo == 'FSR' .And. FSR->FSR_ANTREC == "1" // Adiantamento
		
			aImpostos := Array(_ITAMARRAY)
			aFill(aImpostos,0.00)
			
		Else
		
			aImpostos := aClone(GavCalcImp(aFaturas[nLoopRec][_FATVALOR],cNatFat))
			
		EndIf
		
		Begin Transaction
		
			// Seleciona numero e ID da pre-fatura
			cNumPFat	:= GVM009NRPF()
	
			cIdPFat	:= GVM009IDPF()
		
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Seleciona numero da fatura
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			cNumFat	:= GVM003NrFt(cPrefixo)
			
			If lGVM027FT // Tem ponto de entrada para calculo do número da fatura
			
				cAuxNumFT := ExecBlock("GVM027FT",.F.,.F.,cNumFat)
				
				If ValType(cAuxNumFT) == "C" .and. !Empty(cAuxNumFT) // Caracter e não vazio
				
					cNumFat := PadR(cAuxNumFT,TamSX3("FTR_NUMFAT")[1]," ") // Adequa tamanho do campo
										
				EndIf
	
			EndIf
	
			// Seleciona ID da fatura
			cIdFat	:= GVM003IDFT()
	
			//Inicia geração da pre-fatura do evento contratual		
	
			FSP->(RecLock("FSP",.T.))
	
			FSP->FSP_FILIAL	:= xFilial("FSP")
			FSP->FSP_NUMPFA	:= cNumPFat
			FSP->FSP_CODCLI	:= SA1->A1_COD
			FSP->FSP_LOJA	:= SA1->A1_LOJA
			FSP->FSP_ENTIDA := If(aFaturas[nLoopRec][_FATANTREC]=="1","6","2") // Antecipação ou contrato
			FSP->FSP_CODENT	:= If(Empty(aFaturas[nLoopRec][_FATCONTRA]),cNumFat,FSC->FSC_CODIGO)
			FSP->FSP_DATA	:= dDataBase
			FSP->FSP_DATVIS	:= dDataBase
			FSP->FSP_MOEDA	:= cMoeda
			FSP->FSP_CONTAT	:= cContato
			FSP->FSP_VLRHON	:= 0.00
			FSP->FSP_VLDESP	:= 0.00
			If cAliasApo == 'FSR'
				If nTipoNat == 1 //Honorarios
					FSP->FSP_VLEVCO	:= aFaturas[nLoopRec][_FATVALOR]
				Else // Despesas
					FSP->FSP_VLEVDE	:= aFaturas[nLoopRec][_FATVALOR]
				EndIf
			ElseIf cAliasApo == 'FSL'
				FSP->FSP_VLRHON := aFaturas[nLoopRec][_FATVALOR]
				FSP->FSP_VLREAL := aFaturas[nLoopRec][_FATVLREAL]
			Else
				FSP->FSP_VLDESP := aFaturas[nLoopRec][_FATVALOR]
			EndIf
			FSP->FSP_VLRCFI	:= 0.00
			FSP->FSP_CNDPAG	:= If(aFaturas[nLoopRec][_FATANTREC]=="1","",FSC->FSC_CNDPAG) // cond.pagto. somente se não for adiantamento
			FSP->FSP_DSCCFI	:= 0.00
			FSP->FSP_IDPFAT	:= cIdPFat
			FSP->FSP_RETAUT	:= "2"
	
			If nTipoNat==1 // Honorarios
				FSP->FSP_NATHON 	:= cNatFat
			Else
				FSP->FSP_NATDES	:= cNatFat
			EndIf
	
			FSP->FSP_STATUS	:= If(aFaturas[nLoopRec][_FATANTREC]=="1","6","3") // adiantamento ou faturada
			FSP->FSP_IRRF	+= aImpostos[_IIRRF]
			FSP->FSP_ISS	+= aImpostos[_IISS]
			FSP->FSP_INSS	+= aImpostos[_IINSS]
			FSP->FSP_CSLL	+= aImpostos[_ICSLL]
			FSP->FSP_PIS	+= aImpostos[_IPIS]
			FSP->FSP_COFINS	+= aImpostos[_ICOFINS]
			FSP->FSP_ORIGEM	:= "GAVM027"
			
			FSP->(MsUnlock())
			FSP->(FkCommit())
	
			// Grava linha(s) de controle da pre-fatura (contrato)
			
			FTP->(RecLock("FTP",.T.))
				
			FTP->FTP_FILIAL := xFilial("FTP")
			FTP->FTP_IDPFAT := cIdPFat
			FTP->FTP_CONTRA	:= FSP->FSP_CODENT
			FTP->FTP_ASSUNT	:= ""
			FTP->FTP_CONTAT	:= FSP->FSP_CONTAT
			FTP->FTP_DATINI	:= dDataBase
			FTP->FTP_DATFIM	:= dDataBase
			FTP->FTP_CNDFIN	:= "01"
			FTP->FTP_VLREAL	:= FSP->FSP_VLREAL
			FTP->FTP_VLHONO	:= FSP->FSP_VLRHON
			FTP->FTP_VLDESP	:= FSP->FSP_VLDESP
			FTP->FTP_VLEVCO	:= FSP->FSP_VLEVCO
			FTP->FTP_VLEVDE	:= FSP->FSP_VLEVDE
			FTP->FTP_VLCFIN	:= 0.00
			FTP->FTP_VLRREF	:= 0.00
			FTP->FTP_DSCCFI	:= 0.00
			FTP->FTP_HRPFAT	:= aFaturas[nLoopRec][_FATHORAS][1]
			FTP->FTP_HRREAL	:= aFaturas[nLoopRec][_FATHORAS][2]
			FTP->FTP_STATUS	:= If(!Empty(aFaturas[nLoopRec][_FATCONTRA]),FSC->FSC_STATUS,"1")
					
			FTP->(MsUnlock())
	
			For nLoopAux := 1 to Len(aFaturas[nLoopRec][_FATASSUNTO])
			
	
				If !Empty(aFaturas[nLoopRec][_FATASSUNTO][nLoopAux])
				
					FSB->(DbGoTo(aFaturas[nLoopRec][_FATASSUNTO][nLoopAux]))
	
					FTP->(RecLock("FTP",.T.))
						
					FTP->FTP_FILIAL := xFilial("FTP")
					FTP->FTP_IDPFAT := cIdPFat
					FTP->FTP_CONTRA	:= FSP->FSP_CODENT
					FTP->FTP_ASSUNT	:= FSB->FSB_CODIGO
					FTP->FTP_CONTAT	:= FSP->FSP_CONTAT
					FTP->FTP_DATINI	:= dDataBase
					FTP->FTP_DATFIM	:= dDataBase
					FTP->FTP_CNDFIN	:= "01"
					FTP->FTP_VLREAL	:= If(cAliasApo=='FSL',aFaturas[nLoopRec][_FATVLRASSUN][nLoopAux],0.00)
					FTP->FTP_VLHONO	:= If(cAliasApo=='FSL',aFaturas[nLoopRec][_FATVALASSUN][nLoopAux],0.00)
					FTP->FTP_VLDESP	:= If(cAliasApo=='FSI',aFaturas[nLoopRec][_FATVALASSUN][nLoopAux],0.00)
					If nTipoNat == 1 // Honorarios
						FTP->FTP_VLEVCO	:= If(cAliasApo=='FSR',aFaturas[nLoopRec][_FATVALASSUN][nLoopAux],0.00)
					Else // Despesas
						FTP->FTP_VLEVDE	:= If(cAliasApo=='FSR',aFaturas[nLoopRec][_FATVALASSUN][nLoopAux],0.00)
					EndIf
					FTP->FTP_VLCFIN	:= 0.00
					FTP->FTP_VLRREF	:= 0.00
					FTP->FTP_DSCCFI	:= 0.00
					FTP->FTP_HRPFAT	:= aFaturas[nLoopRec][_FATHORASSUN][nLoopAux][1]
					FTP->FTP_HRREAL	:= aFaturas[nLoopRec][_FATHORASSUN][nLoopAux][2]
					FTP->FTP_STATUS	:= FSB->FSB_STATUS
						
					FTP->(MsUnlock())
						
				EndIf
	
			Next nLoopAux
	
			FTP->(FKCommit())	
	
			// Inicia geração da fatura de eventos
			
			RecLock("FTR", .T.)
	
			FTR->FTR_FILIAL	:= xFilial("FTR")
			FTR->FTR_NUMFAT	:= cNumFat
			FTR->FTR_IDFAT 	:= cIdFat
			FTR->FTR_DATA 	:= dDataBase
			FTR->FTR_CODCLI	:= FSP->FSP_CODCLI
			FTR->FTR_LOJA	:= FSP->FSP_LOJA
			FTR->FTR_CONTAT	:= FSP->FSP_CONTAT
			FTR->FTR_PREFIX	:= cPrefixo
			FTR->FTR_TIPO	:= If(aFaturas[nLoopRec][_FATANTREC]=="1","RA",cTipoTit)
			FTR->FTR_NATURE	:= If(nTipoNat==1,FSP->FSP_NATHON,FSP->FSP_NATDES)
			FTR->FTR_MOEDA	:= FSP->FSP_MOEDA
			FTR->FTR_VLRHON	:= FSP->FSP_VLRHON
			FTR->FTR_VLDESP	:= FSP->FSP_VLDESP
			FTR->FTR_VLEVCO	:= FSP->FSP_VLEVCO
			FTR->FTR_VLEVDE	:= FSP->FSP_VLEVDE
			FTR->FTR_VLRCFI	:= 0.00
			FTR->FTR_CNDPAG	:= FSP->FSP_CNDPAG
			FTR->FTR_DISTRI	:= "2"
			FTR->FTR_STATUS	:= "1"
			FTR->FTR_ORIGEM := "GAVM027"
	
			If FTR->(FieldPos("FTR_ADENTI")) > 0 // Verificação de campos
	
				If aFaturas[nLoopRec][_FATANTREC] == "1" // Adiantamento
				
					FSR->(DbGoTo(aFaturas[nLoopRec][_FATRECAPO][1])) // So tem um apontamento, pois nao e aglutinavel
	
					If !Empty(aFaturas[nLoopRec][_FATASSUNTO][1]) // Ad. por assunto     
					
						FSB->(DbGoTo(aFaturas[nLoopRec][_FATASSUNTO][1]))
						FTR->FTR_ADENTI := "3"
						FTR->FTR_ADCOD  := FSB->FSB_CODIGO
						
					ElseIf !Empty(aFaturas[nLoopRec][_FATCONTRA]) // Ad. por contrato
					
						FSC->(DbGoTo(aFaturas[nLoopRec][_FATCONTRA]))
						FTR->FTR_ADENTI := "2"
						FTR->FTR_ADCOD  := FSC->FSC_CODIGO
						
					Else // Ad. por cliente
					
						FTR->FTR_ADENTI := "1"
						FTR->FTR_ADCOD  := FSR->FSR_CODCLI + FSR->FSR_LOJA
						
					EndIf
					
					FTR->FTR_ADTIPO := FSR->FSR_TPAPON
					
				EndIf // FSR->FSR_ANTREC == "1"
				
			EndIf
			
			FTR->(MsUnlock())
					
			FTR->(FKCommit())	
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Contabilização OnLine - Cabecalho  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If lLancPad70
			
				nTotalLC += DetProva(nHdlPrv,"970","GAVM003",cLoteFat)						

				If lUsaFlag
				
					aAdd(aFlagCTB,{"FTR_DTLANC",dDataBase,"FTR",FTR->(Recno()),0,0,0})
					
				Else
				
					FTR->(RecLock("FTR",.F.))
					FTR->FTR_DTLANC := dDataBase
					FTR->(MsUnlock())
					
				EndIf
			
			EndIf

			If !Empty(FTR->FTR_CNDPAG) // Tem condição financeira, vai calcular as parcelas
			
				aParcelas := Condicao(	FTR->FTR_VLRHON+FTR->FTR_VLDESP+FTR->FTR_VLEVCO+FTR->FTR_VLEVDE, ;
												FTR->FTR_CNDPAG,,FTR->FTR_DATA)
				
			Else
			
				aParcelas := {{FTR->FTR_DATA,FTR->FTR_VLRHON+FTR->FTR_VLDESP+FTR->FTR_VLEVCO+FTR->FTR_VLEVDE}}
				
			EndIf
			
			lErro := GVM027CRec(aParcelas)
					
			If lErro
			
				DisarmTransaction()
			
			Else
					
				// Gera o arquivo de relacionamento pre-faturas x fatura
				
				FSX->(RecLock("FSX",.T.))
	
				FSX->FSX_FILIAL	:= xFilial("FSX")
				FSX->FSX_IDPFAT	:= FSP->FSP_IDPFAT
				FSX->FSX_IDFAT	:= FTR->FTR_IDFAT
				FSX->FSX_NUMPFA	:= FSP->FSP_NUMPFA
				FSX->FSX_NUMFAT	:= FTR->FTR_NUMFAT
	
				FSX->(MsUnlock())
										
				FSX->(FkCommit())	
	
				// Atualiza os apontamentos e faz lancamentos contabeis de itens da fatura
				
				For nLoopAux := 1 To Len(aFaturas[nLoopRec][_FATRECAPO])
				
					(cAliasApo)->(DbGoTo(aFaturas[nLoopRec][_FATRECAPO][nLoopAux]))
					(cAliasApo)->(RecLock(cAliasApo,.F.))
					(cAliasApo)->&(cAliasApo+"_IDPFAT") := FSP->FSP_IDPFAT
					(cAliasApo)->&(cAliasApo+"_FFATU") := "1"
					(cAliasApo)->(MsUnlock()) 
					
					Do Case
					
						Case cAliasApo == 'FSL' .And. lLancPad71
						
								nTotalLC += DetProva(nHdlPrv,"971","GAVM027",cLoteFat)
		
								If lUsaFlag
								
									aAdd(aFlagCTB,{"FSL_DTLCFT",dDataBase,"FSL",FSL->(Recno()),0,0,0})
									
								Else
								
									FSL->(RecLock("FSL",.F.))
									FSL->FSL_DTLCFT := dDataBase
									FSL->(MsUnlock())
									
								EndIf
								
						Case cAliasApo == 'FSI' .And. lLancPad72
						
								nTotalLC += DetProva(nHdlPrv,"972","GAVM027",cLoteFat)						
		
								If lUsaFlag
								
									aAdd(aFlagCTB,{"FSI_DTLCFT",dDataBase,"FSI",FSI->(Recno()),0,0,0})
									
								Else
								
									FSI->(RecLock("FSI",.F.))
									FSI->FSI_DTLCFT := dDataBase
									FSI->(MsUnlock())
									
								EndIf
								
						Case cAliasApo == 'FSR' .And. lLancPad73
						
								nTotalLC += DetProva(nHdlPrv,"973","GAVM027",cLoteFat)						
		
								If lUsaFlag
								
									aAdd(aFlagCTB,{"FSR_DTLCFT",dDataBase,"FSR",FSR->(Recno()),0,0,0})
									
								Else
								
									FSR->(RecLock("FSR",.F.))
									FSR->FSR_DTLCFT := dDataBase
									FSR->(MsUnlock())
									
								EndIf
								
					EndCase

				Next nLoopAux

				aAdd(aDispFat,{	FTR->FTR_NUMFAT, ;
										FTR->FTR_CODCLI, ;
										FTR->FTR_LOJA, ;
										Posicione("SA1",1,xFilial("SA1")+FTR->FTR_CODCLI+FTR->FTR_LOJA,"A1_NREDUZ"),;
										FTR->FTR_VLRHON + FTR->FTR_VLDESP + FTR->FTR_VLEVCO + FTR->FTR_VLEVDE,;
										.F.})
										
				aAdd(aRecsFat,FTR->(Recno()))
	
			EndIf
	
		End Transaction
		
		UnLockByName("FTRID"+FTR->FTR_IDFAT,.T.,.T.)
		UnLockByName("FSPID"+FSP->FSP_IDPFAT,.T.,.T.)
		UnLockByName("FSPNR"+FSP->FSP_NUMPFA,.T.,.T.)
		
	EndIf // !Empty(aFaturas[nLoopRec][_FATVALOR])

Next nLoopRec

aEval(aRecApon,{ | _aRec |	(cAliasApo)->(DbGoTo(_aRec[_APRECNO])), ;
									(cAliasApo)->(RecLock(cAliasApo,.F.)),;
									(cAliasApo)->&(cAliasApo+'_OK') := "",;
									(cAliasApo)->(MsUnlock()) } )

aRecApon := {}

// Finalização da contabilização online
If (lLancPad70 .Or. lLancPad71 .Or. lLancPad72 .Or. lLancPad73) .And. nTotalLC > 0

	RodaProva(nHdlPrv,nTotalLC)
	cA100Incl(cArqFat,nHdlPrv,3,cLoteFat,lMostraLC,lAglutLC,,,,aFlagCTB)

EndIf

If Len(aDispFat) > 0

	aadd( aHeadFat, { 	STR0021, ; // "Fatura"
								"cNumFat", ; // Nome de variável de memória
								"@!", ; // Picture
								TamSX3("FTR_NUMFAT")[1] , ; // Tamanho
								0 , ; // Decimais
								"", ; // Valid
								"", ; // ???
								"C" } )// Visualizar 
								
	aadd( aHeadFat, { 	STR0022, ; // "Cliente"
								"cCliFat", ; // Nome de variável de memória
								"@!", ; // Picture
								TamSX3("FTR_CODCLI")[1] , ; // Tamanho
								0 , ; // Decimais
								"", ; // Valid
								"", ; // ???
								"C" } )
								
	aadd( aHeadFat, { 	STR0023, ; // "Loja"
								"cLojaFat", ; // Nome de variável de memória
								"@!", ; // Picture
								TamSX3("FTR_LOJA")[1] , ; // Tamanho
								0 , ; // Decimais
								"", ; // Valid
								"", ; // ???
								"C" } )
								
	aadd( aHeadFat, { 	STR0024, ; // "Nome Adotado"
								"cNomCliFat", ; // Nome de variável de memória
								"@!", ; // Picture
								TamSX3("A1_NREDUZ")[1] , ; // Tamanho
								0 , ; // Decimais
								"", ; // Valid
								"", ; // ???
								"C" } )

	aadd( aHeadFat, { 	STR0025, ; // "Valor Total"
								"nValFat", ; // Nome de variável de memória
								PesqPict("FTR","FTR_VLRHON"), ; // Picture
								TamSX3("FTR_VLRHON")[1] , ; // Tamanho
								TamSX3("FTR_VLRHON")[2] , ; // Decimais
								"", ; // Valid
								"", ; // ???
								"N" } )

	DEFINE MSDIALOG oPanelFat TITLE STR0026 FROM _LIDLG, _CIDLG TO _LFDLG, _CFDLG of oMainWnd PIXEL // "Faturas Geradas"

	oGetFat := MsNewGetDados():New(1,2,3,200,0,,,"",,,5,,,,oPanelFat,aHeadFat,aDispFat)
	oGetFat:oBrowse:blDblClick := { || GAVA031("FTR",aRecsFat[oGetFat:oBrowse:nAt],2) } 
	
	AlignObject(oPanelFat,{oGetFat:oBrowse},1,1,{100})
	
	ACTIVATE MSDIALOG oPanelFat ON INIT EnchoiceBar( oPanelFat, { || oPanelFat:End()},{ || oPanelFat:End() } )

EndIf

Return Nil

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GVM027CRec   ³Autor ³  Ricardo C. de Mattos³Data³ 13/04/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Gera Lançamentos no Contas a Receber                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Static Function GVM027CRec(aParcelas)

Local nLenParc	:= Len(aParcelas)
Local nLoop		:= 0
Local nTamParc	:= TamSX3("E1_PARCELA")[1]
Local cParcela	:= chr(asc(GetMV("MV_1DUP"))-1)

Local aTitulo := {	{"E1_FILIAL"	,,Nil}, ;
							{"E1_PREFIXO"	,,Nil}, ;
							{"E1_NUM"		,,Nil}, ;
							{"E1_PARCELA"	,,Nil}, ;
							{"E1_TIPO"		,,Nil}, ;
							{"E1_NATUREZ"	,,Nil}, ;
							{"E1_CLIENTE"	,,Nil}, ;
							{"E1_LOJA"		,,Nil}, ;
							{"E1_EMISSAO"	,,Nil}, ;
							{"E1_VENCTO"	,,Nil}, ;
							{"E1_VENCREA"	,,Nil}, ;
							{"E1_VALOR"		,,Nil}, ;
							{"E1_MOEDA"		,,Nil}, ;
							{"E1_ORIGEM"	,,Nil}}

Private lMsErroAuto := .F.

// Percorre as parcelas
For nLoop := 1 to nLenParc
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se há parcelamento ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If nLenParc > 1
	
		cParcela := GavNumParc( cParcela )
		
	Else
	
		cParcela := Space(nTamParc)
		
	EndIf
	
	aTitulo[01,2] := xFilial("SE1")						// E1_FILIAL
	aTitulo[02,2] := FTR->FTR_PREFIX  					// E1_PREFIXO
	aTitulo[03,2] := FTR->FTR_NUMFAT           			// E1_NUM
	aTitulo[04,2] := cParcela         	       			// E1_PARCELA
	aTitulo[05,2] := FTR->FTR_TIPO						// E1_TIPO
	aTitulo[06,2] := FTR->FTR_NATURE               		// E1_NATUREZ
	aTitulo[07,2] := FTR->FTR_CODCLI             		// E1_CLIENTE
	aTitulo[08,2] := FTR->FTR_LOJA               		// E1_LOJA
	aTitulo[09,2] := FTR->FTR_DATA               		// E1_EMISSAO
	aTitulo[10,2] := aParcelas[nLoop,1]           		// E1_VENCTO
	aTitulo[11,2] := DataValida(aParcelas[nLoop,1])	// E1_VENCREA
	aTitulo[12,2] := aParcelas[nLoop,2]            	// E1_VALOR
	aTitulo[13,2] := Val(FTR->FTR_MOEDA)				// E1_MOEDA
	aTitulo[14,2] := "GAVM027"							// E1_ORIGEM
	
	// Inclui o título
	
	lMsErroAuto := .F.
	
	MSExecAuto({|x,y| FINA040(x,y)},aTitulo,3)
	
	If lMsErroAuto
		
		MostraErro()
		
		Exit
		
	EndIf
	
Next nLoop

Return lMsErroAuto

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ MenuDef    | Autor ³ Alexandre B. Silva  ³ Data ³14/12/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Menu funcional                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ MenuDef                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GAVM009                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function MenuDef

Local aRotina := { 	{ STR0002, "GVM027Pesq"	,0,	1, 0 },;	 	// "Pesquisar"
					{ STR0003, "GVM027Vis"	,0,	2, 0 },;  		// "Visualizar"
					{ STR0004, "GVM027Filt"	,0,	8, 0, .F. },; 	 // "Filtro"
					{ STR0005, "GVM027Gera"	,0, 8, 0, .F. } ,;	 // "Gerar"
					{ STR0027,"GVM027Cnt"	,0,	8,	0, .F. } ,; // "Contador"
					{ STR0006, "GVM027Leg"	,0, 0, 0, .F. } } 	// "Legenda"
								
Return aRotina								
