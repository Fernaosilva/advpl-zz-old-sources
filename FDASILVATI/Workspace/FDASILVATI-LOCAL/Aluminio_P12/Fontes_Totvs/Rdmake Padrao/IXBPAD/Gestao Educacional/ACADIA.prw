#INCLUDE "AcaDia.ch"
#INCLUDE "Protheus.ch"

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFuno    ณ ACADIA   ณ Autor ณ Cesar Augusto Bianchi ณ Data ณ 28/05/09 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณObjetivos ณ               Relatorio de Diario de Classe    			  ณฑฑ
ฑฑณ          ณ*Emite o relatorio de Diario de Classe de acordo com os paraณฑฑ
ฑฑณ          ณmetros informados pelo usuario, separando a impressใo por:  ณฑฑ
ฑฑณ          ณ1 - Cursos que possuam apontamento de Faltas SEMESTRAL.	  ณฑฑ
ฑฑณ          ณ2 - Cursos que possuam apontamento de Faltas MENSAL. 	      ณฑฑ
ฑฑณ          ณ3 - Cursos que possuam apontamento de Faltas DIARIO.	      ณฑฑ
ฑฑณ          ณ	                                                          ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณSintaxe   ณ ACADIA                                                     ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso      ณ SIGAGE - Gestao Educacional                                ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณProgramador ณ Data   ณ BOPS ณ  Motivo da Alteracao                     ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤลฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ            ณ        ณ      ณ                                          ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
User Function Acadia(cNomArq)
Private cTitulo 	:= STR0001 + " EMPRESA: " + SM0->M0_CODIGO
Private cPerg   	:= 'ACR660'   
Private aReturn 	:= {"Zebrado", 1, "Administracao", 2, 2, 1,"",1}
Private m_pag   	:= 01
Private cArqTRB     := ""
Private cIndTRB     := ""

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณRealiza a Validacao da chave de acesso ao modulo do GE na versao 11ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
ACAA999()


//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณExibe interface do tipo "Pergunte"ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
Pergunte(cPerg,.F.)
wnrel := SetPrint('JBE','ACADIA',cPerg,@cTitulo,"","","" ,.F.,{} ,.F.,"G",,.F.,.F.,,,.F.,'COM1')
		
If nLastKey == 27
	Set Filter To
	Return
EndIf
	
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณImprime o relatorioณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
SetDefault(aReturn,'JBE')
RptStatus({|lEnd| AcaDiaPrt()},cTitulo)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณExibe o relatorio em tela caso a impressao seja em discoณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If aReturn[5] = 1
   	Set Device to Screen
   	Set Printer To 
   	dbCommitAll()
   	OurSpool(wnrel)
Endif
                                                         
MS_FLUSH()
Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAcaDiaPrt บAutor  ณCesar A. Bianchi    บ Data ณ  28/05/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณExecuta as funcoes de impressao do relario diario de classe บฑฑ
ฑฑบ          ณFALTA SEMESTRAL - FALTA MENSAL - FALTA DIARIA               บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบ Uso      ณ SIGAGE - Gestao Educacional                                บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function AcaDiaPrt()
Private nLin 		:= 0
Private lChamad 	:= .F.
Private lAbono		:= .F.
Private lImprimiu   := .F.
Private lAux		:= .F.
Private aMes		:= {}

dbSelectArea("JBE")
lChamad := FieldPos("JBE_CHAMAD")>0
dbSelectArea("JCH")
lAbono := FieldPos("JCH_ABNQTD")>0

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณAdiciona a lista de meses e dias 31ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
aAdd(aMes,{"JANEIRO"	,"01 02 03 04 05 06 07 08 09 10 11 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27 28 29 30 31"})
aAdd(aMes,{"FEVEREIRO"	,"01 02 03 04 05 06 07 08 09 10 11 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27 28 29 -- --"})
aAdd(aMes,{"MARวO"		,"01 02 03 04 05 06 07 08 09 10 11 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27 28 29 30 31"})
aAdd(aMes,{"ABRIL"		,"01 02 03 04 05 06 07 08 09 10 11 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27 28 29 30 --"})
aAdd(aMes,{"MAIO"		,"01 02 03 04 05 06 07 08 09 10 11 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27 28 29 30 31"})
aAdd(aMes,{"JUNHO"		,"01 02 03 04 05 06 07 08 09 10 11 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27 28 29 30 --"})
aAdd(aMes,{"JULHO"		,"01 02 03 04 05 06 07 08 09 10 11 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27 28 29 30 31"})
aAdd(aMes,{"AGOSTO"		,"01 02 03 04 05 06 07 08 09 10 11 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27 28 29 30 31"})
aAdd(aMes,{"SETEMBRO"	,"01 02 03 04 05 06 07 08 09 10 11 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27 28 29 30 --"})
aAdd(aMes,{"OUTUBRO"	,"01 02 03 04 05 06 07 08 09 10 11 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27 28 29 30 31"})
aAdd(aMes,{"NOVEMBRO"	,"01 02 03 04 05 06 07 08 09 10 11 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27 28 29 30 --"})
aAdd(aMes,{"DEZEMBRO"	,"01 02 03 04 05 06 07 08 09 10 11 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27 28 29 30 31"})

dbSelectArea('JC7')
SetRegua(JC7->(RecCount()))

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณImprime o relatorio de cursos com faltas SEMESTRAISณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
lAux := AcaDiaSem()
lImprimiu := iif(lAux,.T.,lImprimiu)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณImprime o relatorio de cursos com faltas MENSAIS ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
lAux := AcaDiaMem()
lImprimiu := iif(lAux,.T.,lImprimiu)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณImprime o relatorio de cursos com faltas DIARIAS ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
lAux := AcaDiaFad()
lImprimiu := iif(lAux,.T.,lImprimiu)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณSe nao teve dados a imprimir, mostra mensagemณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
if !lImprimiu
	Cabec(cTitulo,'','','ACADIA',"G",15)
	@ 08,05 PSAY "NรO Hม DADOS A SEREM IMPRESSOS. VERIFIQUE OS PARAMETROS UTILIZADOS E TENTE NOVAMENTE."
endif

Return .T.

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAcaDiaSem บAutor  ณCesar A. Bianchi    บ Data ณ  28/05/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณImprime o relatorio com faltas SEMESTRAIS 				  บฑฑ
ฑฑบ          ณ												              บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบ Uso      ณ SIGAGE - Gestao Educacional                                บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function AcaDiaSem()
Local aDadosCur := {}
Local cRa		:= ""
Local cNum		:= ""
Local cNumRa	:= ""
Local cNome		:= ""
Local cDescSit	:= ""
Local aFaltas	:= {}
Local cNotas	:= ""
Local lFlag		:= .F.
Local cAtiv		:= ""
Local cProf		:= ""

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณSeleciona os Cursos/Professores/Disciplinas e Alunos a imprimirณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
AcaDiaFil('3')

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณImprime o Diario de Classe dos registros selecionadosณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
While TCQ->(!Eof())
    //Adiciona no vetor de controle de paginas por Curso/Perlet/Turma/Habili 
    aDadosCur := {TCQ->CODCUR,TCQ->PERLET,TCQ->CODTUR,TCQ->HABILI,TCQ->CODDIS,TCQ->CODLOC}
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณImprime o Cabecalho do Cursoณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู	
	AcaDiaDtl('3')	
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณImprime os alunos, notas e faltas.ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู	
	cProf := alltrim(TCQ->PROF)
	While 	TCQ->CODCUR == aDadosCur[1] .and. ;
		 	TCQ->PERLET == 	aDadosCur[2] .and. ;
		 	TCQ->CODTUR == 	aDadosCur[3] .and. ;
		 	TCQ->HABILI == 	aDadosCur[4] .and. ;
		 	TCQ->CODDIS == 	aDadosCur[5] .and. ;
		 	TCQ->CODLOC == 	aDadosCur[6] .and. ;
		 	TCQ->(!Eof())
		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณTrata para pular para proximo RAณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		If cRa != alltrim(TCQ->RA)
			cRa := alltrim(TCQ->RA)
			
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณArmazena os dados a imprimirณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			lFlag		:= .T.
			cNum   		:= iif(lChamad,substr(TCQ->NROCHA,1,3) + Space(6 - len(substr(TCQ->NROCHA,1,3))),Space(6))
			cNumRa 		:= substr(TCQ->RA,1,19) + Space(19-len(substr(TCQ->RA,1,19)))
			cNome  		:= substr(TCQ->NOMEALUNO,1,40) + Space(43-len(substr(TCQ->NOMEALUNO,1,40)))			
			cDescSit	:= AcaDiaSit(TCQ->SITUAC)													//Obtem a Descricao
			cDescSit 	:= Space(7-(len(cDescSit)/2)) + cDescSit + Space(6-(len(cDescSit)/2))    //Centraliza na coluna
			cDescSit  	:= cDescSit + Space(24-len(cDescSit))                                      //Adiciona os espacos a esqueda
			aFaltas		:= AcaDiaFalt('3',0)
			cTotFal		:= aFaltas[1] + Space(26-len(aFaltas[1]))
			cAtiv		:= alltrim(Posicione('JAS',2,xFilial('JAS')+TCQ->CODCUR+TCQ->PERLET+TCQ->HABILI+TCQ->CODDIS,'JAS_TIPNOT'))			
			cTotAbn		:= iif(lAbono,aFaltas[2],Space(2)) 
			if cAtiv == '1' .or. cAtiv == '2'
				cTotAbn		:= cTotAbn + Space(17-len(cTotAbn))	
			elseif cAtiv == '3'
				cTotAbn		:= cTotAbn + Space(24-len(cTotAbn))
			endif
			cNotas		:= AcaDiaNota()
			//cNotas		:= "01234567890123456789012345678901234567890123456789"
			cNotas 		:= Replicate(" ",25-(len(cNotas)/2)) + cNotas + Replicate(" ",25-(len(cNotas)/2))
			
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณImprime a linha do alunoณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			@ nLin++,03 PSAY cNum + cNumRa + cNome + cDescSit + cTotFal + cTotAbn + cNotas
			IncRegua('Montando relatorio..')
						
			//Salta Pagina
			if nLin > 64
    			AcaDiaDtl('3')
			endif
		endif
					
		//Proximo Aluno 	
		TCQ->(dbSkip())	
	EndDo
	//Imprime a linha de assinaturas
	AcaDiaAss('3',cProf)
EndDo

Return lFlag

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAcaDiaMen บAutor  ณCesar A. Bianchi    บ Data ณ  28/05/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณImprime o relatorio com faltas MENSAIS	 				  บฑฑ
ฑฑบ          ณ												              บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบ Uso      ณ SIGAGE - Gestao Educacional                                บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function AcaDiaMem()
Local lFlag := .F.
Local aDadosCur := {}
Local cRa		:= ""
Local cNum		:= ""
Local cNumRa	:= ""
Local cNome		:= ""
Local cDescSit	:= ""
Local cNotas	:= ""
Local cFatMes	:= ""
Local cAtiv		:= ""
Local cProf		:= ""

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณSeleciona os Cursos/Professores/Disciplinas e Alunos a imprimirณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
AcaDiaFil('2')

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณImprime o Diario de Classe dos registros selecionadosณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
While TCQ->(!Eof())
    //Adiciona no vetor de controle de paginas por Curso/Perlet/Turma/Habili 
    aDadosCur := {TCQ->CODCUR,TCQ->PERLET,TCQ->CODTUR,TCQ->HABILI,TCQ->CODDIS,TCQ->CODLOC}
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณImprime o Cabecalho do Cursoณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู	
	AcaDiaDtl('2')
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณImprime os alunos, notas e faltas.ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู	
	cProf := alltrim(TCQ->PROF)
	While 	TCQ->CODCUR == aDadosCur[1] .and. ;
		 	TCQ->PERLET == 	aDadosCur[2] .and. ;
		 	TCQ->CODTUR == 	aDadosCur[3] .and. ;
		 	TCQ->HABILI == 	aDadosCur[4] .and. ;
		 	TCQ->CODDIS == 	aDadosCur[5] .and. ;
		 	TCQ->CODLOC == 	aDadosCur[6] .and. ;
		 	TCQ->(!Eof())
		
		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณTrata para pular para proximo RAณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		If cRa != alltrim(TCQ->RA)
			cRa := alltrim(TCQ->RA)
			
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณArmazena os dados a imprimirณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู			
			lFlag		:= .T.
			cNum   		:= iif(lChamad,substr(TCQ->NROCHA,1,3) + Space(6 - len(substr(TCQ->NROCHA,1,3))),Space(6))
			cNumRa 		:= substr(TCQ->RA,1,19) + Space(19-len(substr(TCQ->RA,1,19)))
			cNome  		:= substr(TCQ->NOMEALUNO,1,40) + Space(43-len(substr(TCQ->NOMEALUNO,1,40)))			
			cDescSit	:= AcaDiaSit(TCQ->SITUAC)													//Obtem a Descricao
			cDescSit 	:= Space(7-(len(cDescSit)/2)) + cDescSit + Space(6-(len(cDescSit)/2))    //Centraliza na coluna
			cDescSit  	:= cDescSit + Space(16-len(cDescSit))                                      //Adiciona os espacos a esqueda
			aFaltas		:= AcaDiaFalt('2',0)
			cFatMes		:= aFaltas[1] + Space(8)
			cTotFal		:= AcaDiaTFal() + Space(11)
			cTotAbn		:= iif(lAbono,aFaltas[2],Space(2))			
			cAtiv 		:= alltrim(Posicione('JAS',2,xFilial('JAS')+TCQ->CODCUR+TCQ->PERLET+TCQ->HABILI+TCQ->CODDIS,'JAS_TIPNOT'))
			if cAtiv == '1' .or. cAtiv == '2'
				cTotAbn		:= cTotAbn + Space(11-len(cTotAbn))
			elseif cAtiv == '3'
				cTotAbn		:= cTotAbn + Space(9-len(cTotAbn))
			endif	
			cNotas		:= AcaDiaNota()
			cNotas 		:= Replicate(" ",25-(len(cNotas)/2)) + cNotas + Replicate(" ",25-(len(cNotas)/2))
			
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณImprime a linha do alunoณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู			
			@ nLin++,03 PSAY cNum + cNumRa + cNome + cDescSit + cFatMes + cTotFal + cTotAbn + cNotas
			IncRegua('Montando relatorio..')
			
			//Salta Pagina
			if nLin > 64
    			AcaDiaDtl('2')
			endif
		endif
					
		//Proximo Aluno 	
		TCQ->(dbSkip())	
	EndDo
	//Imprime a linha de assinaturas
	AcaDiaAss('2',cProf)
EndDo  


Return lFlag

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAcaDiaFad บAutor  ณCesar A. Bianchi    บ Data ณ  28/05/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณImprime o relatorio com faltas DIARIAS    				  บฑฑ
ฑฑบ          ณ												              บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบ Uso      ณ SIGAGE - Gestao Educacional                                บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function AcaDiaFad()
Local cProf		:= ""
Local lFlag := .F.
Local aDadosCur := {}
Local cRa		:= ""
Local cNum		:= ""
Local cNumRa	:= ""
Local cNome		:= ""
Local cDescSit	:= ""
Local cNotas	:= ""
Local nI		:= 0
Local nMesIni	:= 0
Local nMesFim	:= 0
Local cAtiv		:= ""

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณSeleciona os Cursos/Professores/Disciplinas e Alunos a imprimirณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
AcaDiaFil('1')

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณImprime o Diario de Classe dos registros selecionadosณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
While TCQ->(!Eof())
    //Adiciona no vetor de controle de paginas por Curso/Perlet/Turma/Habili 
    aDadosCur := {TCQ->CODCUR,TCQ->PERLET,TCQ->CODTUR,TCQ->HABILI,TCQ->CODDIS,TCQ->CODLOC}
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณImprime o Cabecalho do Cursoณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู	
	AcaDiaDtl('1')
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณImprime os alunos, notas e faltas.ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู	
	cProf := alltrim(TCQ->PROF)
	While 	TCQ->CODCUR == aDadosCur[1] .and. ;
		 	TCQ->PERLET == 	aDadosCur[2] .and. ;
		 	TCQ->CODTUR == 	aDadosCur[3] .and. ;
		 	TCQ->HABILI == 	aDadosCur[4] .and. ;
		 	TCQ->CODDIS == 	aDadosCur[5] .and. ;
		 	TCQ->CODLOC == 	aDadosCur[6] .and. ;
		 	TCQ->(!Eof())
		
		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณTrata para pular para proximo RAณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		If cRa != alltrim(TCQ->RA)
			cRa := alltrim(TCQ->RA)
			
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณArmazena os dados a imprimirณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู			
			lFlag		:= .T.
			cNum   		:= iif(lChamad,substr(TCQ->NROCHA,1,3) + Space(6 - len(substr(TCQ->NROCHA,1,3))),Space(6))
			cNumRa 		:= substr(TCQ->RA,1,19) + Space(19-len(substr(TCQ->RA,1,19)))
			cNome  		:= substr(TCQ->NOMEALUNO,1,40) + Space(43-len(substr(TCQ->NOMEALUNO,1,40)))			
			cDescSit	:= AcaDiaSit(TCQ->SITUAC)													//Obtem a Descricao
			cDescSit 	:= Space(7-(len(cDescSit)/2)) + cDescSit + Space(6-(len(cDescSit)/2))    //Centraliza na coluna
			cDescSit  	:= cDescSit + Space(72-len(cDescSit))                                      //Adiciona os espacos a esqueda
			cAtiv 		:= alltrim(Posicione('JAS',2,xFilial('JAS')+TCQ->CODCUR+TCQ->PERLET+TCQ->HABILI+TCQ->CODDIS,'JAS_TIPNOT'))
			cTotFal		:= AcaDiaTFal() + Space(12)
			cTotAbn		:= AcaDiaAbnD() + Space(7)
			cNotas		:= AcaDiaNota()
			cNotas 		:= Replicate(" ",25-(len(cNotas)/2)) + cNotas + Replicate(" ",25-(len(cNotas)/2))
			
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณImprime as colunasณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู		
			if cAtiv == '1' .or. cAtiv == '2'
				//Apontamento de Notas Por Avaliacao ou Nota Unica
				@ nLin++,05 PSAY Replicate(" ",135) + "TOTAL DE" + Space(8) + iif(lAbono,"TOTAL DE",Space(8)) + Replicate(" ",23) + "AVALIAวีES"
				@ nLin++,03 PSAY iif(lChamad,"NRO","   ") + "   RA" + Replicate(" ",17) + "NOME DO ALUNO"+  Replicate(" ",33) + "SITUAวรO" + Replicate(" ",59) + "FALTAS" + Space(10) + iif(lAbono,"ABONOS",Space(6)) + Space(6) + AcaDiaAva()
				@ nLin++,05 PSAY __PrtThinLine()
			else
				//Apontamento de Notas Por Atividades
		   		@ nLin++,05 PSAY Replicate(" ",179) + "AVALIACOES"
				@ nLin++,05 PSAY Replicate(" ",135) + "TOTAL DE " + Space(4) + iif(lAbono,"TOTAL DE",Space(8)) + Replicate(" ",5) + AcaDiaHAt()
				@ nLin++,03 PSAY iif(lChamad,"NRO","   ") + "   RA" + Replicate(" ",17) + "NOME DO ALUNO"+  Replicate(" ",33) + "SITUAวรO" + Replicate(" ",59) + "FALTAS" + Space(7) + iif(lAbono,"ABONOS",Space(6)) + Space(6) + AcaDiaAtv()
				@ nLin++,05 PSAY __PrtThinLine()
			endif
				
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณImprime a linha do alunoณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู			
			@ nLin++,03 PSAY cNum + cNumRa + cNome + cDescSit + cTotFal + cTotAbn + cNotas
			nLin++
			
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณControle para imprimir somente os meses dentro do periodo Data Inicio/Finalณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			nMesIni := Month(stod(TCQ->DTINI))
			nMesFim := Month(stod(TCQ->DTFIM))
			nMesFim := iif(nMesFim < nMesIni,12,nMesFim)
			
			For nI := nMesIni to nMesFim
				@ nLin++,15 PSAY "FALTAS DO MES: " + aMes[nI,1] + Replicate(" ",15 - len(aMes[nI,1])) + aMes[nI,2]
				@ nLin++,45 PSAY AcaDiaFalt('1',nI)[1] 
				                                         
				//Salta Pagina
				if nLin > 71
	    			AcaDiaDtl('1')
					@ nLin++,05 PSAY Replicate(" ",135) + "TOTAL DE" + Space(8) + iif(lAbono,"TOTAL DE",Space(8)) + Replicate(" ",23) + "AVALIAวีES"
					@ nLin++,03 PSAY iif(lChamad,"NRO","   ") + "   RA" + Replicate(" ",17) + "NOME DO ALUNO"+  Replicate(" ",33) + "SITUAวรO" + Replicate(" ",59) + "FALTAS" + Space(10) + iif(lAbono,"ABONOS",Space(6)) + Space(6) + AcaDiaAva()
					@ nLin++,05 PSAY __PrtThinLine()
				endif
			Next nI
			@ nLin++,05 PSAY __PrtThinLine() 
			IncRegua('Montando relatorio..')
			
			//Salta Pagina
			if nLin > 71
    			AcaDiaDtl('1')
    			if cAtiv == '1' .or. cAtiv == '2'
					//Apontamento de Notas Por Avaliacao ou Nota Unica
	    			@ nLin++,05 PSAY Replicate(" ",135) + "TOTAL DE" + Space(8) + iif(lAbono,"TOTAL DE",Space(8)) + Replicate(" ",23) + "AVALIAวีES"
					@ nLin++,03 PSAY iif(lChamad,"NRO","   ") + "   RA" + Replicate(" ",17) + "NOME DO ALUNO"+  Replicate(" ",33) + "SITUAวรO" + Replicate(" ",59) + "FALTAS" + Space(10) + iif(lAbono,"ABONOS",Space(6)) + Space(6) + AcaDiaAva()
					@ nLin++,05 PSAY __PrtThinLine()
				elseif cAtiv == '3'
					//Apontamento de Notas Por Atividades
			   		@ nLin++,05 PSAY Replicate(" ",179) + "AVALIACOES"
					@ nLin++,05 PSAY Replicate(" ",135) + "TOTAL DE " + Space(4) + iif(lAbono,"TOTAL DE",Space(8)) + Replicate(" ",5) + AcaDiaHAt()
					@ nLin++,03 PSAY iif(lChamad,"NRO","   ") + "   RA" + Replicate(" ",17) + "NOME DO ALUNO"+  Replicate(" ",33) + "SITUAวรO" + Replicate(" ",59) + "FALTAS" + Space(7) + iif(lAbono,"ABONOS",Space(6)) + Space(6) + AcaDiaAtv()
					@ nLin++,05 PSAY __PrtThinLine()
				endif
			endif
		endif
					
		//Proximo Aluno 	
		TCQ->(dbSkip())	
	EndDo
	//Imprime a linha de assinaturas
	AcaDiaAss('1',cProf)
EndDo  


Return lFlag

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAcaDiaFil บAutor  ณCesar A. Bianchi    บ Data ณ  28/05/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณSeleciona os Professores/Alunos/Cursos a imprimir de acordo บฑฑ
ฑฑบ          ณcom o tipo de apontamento de faltas passado como parametro eบฑฑ
ฑฑบ          ณorderna os registros por TP GRADE + UNIDADE + CODCUR + PERLEบฑฑ
ฑฑบ          ณTURMA + HABILI. Considera cursos de grade semanal e grade diบฑฑ
ฑฑบ          ณaria atraves do UNION ALL da query.						  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParam.	 ณ cExp1: Tipo de Apontamento Faltas						  บฑฑ
ฑฑบ          ณ		'3' - Periodo Letivo (Semestral)					  บฑฑ
ฑฑบ          ณ		'2' - Mensal										  บฑฑ
ฑฑบ          ณ		'1' - Diario										  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบ Uso      ณ SIGAGE - Gestao Educacional                                บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function AcaDiaFil(cTpApon)
Local cQuery := ""                                                       
Local lSeq   := .F.                                                      
Default cTpApon := "0"                                               

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณSeleciona os dados a imprimirณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
IncRegua('Selecionando dados a immprimir..')
dbSelectArea("JBE")
lSeq := FieldPos("JBE_SEQ") > 0
cQuery := " SELECT JAH.JAH_UNIDAD CODUNI, JA3.JA3_DESLOC DESUNI, "
cQuery += " JAH.JAH_CODIGO CODCUR, JAH.JAH_DESC DESCCUR, JAH.JAH_CURSO CURPAD, JAH.JAH_TURNO TURNO, "
cQuery += " JAR.JAR_PERLET PERLET, JAR.JAR_DPERLE DESPER, "
cQuery += " JBE.JBE_TURMA CODTUR, "  
cQuery += " JBE.JBE_HABILI HABILI, "
cQuery += " JAE.JAE_CODIGO CODDIS, JAE.JAE_DESC DESDIS, "
cQuery += " JA2.JA2_NUMRA RA, JA2.JA2_NOME NOMEALUNO, "
cQuery += " JBL.JBL_MATPRF MATPRF, SRA.RA_NOME PROF, "
cQuery += " JA3.JA3_CODLOC CODLOC, JA4.JA4_DESPRE DESPRE, JA5.JA5_DESCSA DESCSA, "
cQuery += " JC7.JC7_SITUAC SITUAC, "
cQuery += " JBE.JBE_ANOLET ANOLET, "
cQuery += " JAF.JAF_AREA CODAREA, "
cQuery += " JAR.JAR_DATA1 DTINI, JAR.JAR_DATA2 DTFIM, "
cQuery += " JC7.JC7_MEDFIM MEDFIN, JC7.JC7_MEDCON MEDCON "
cQuery += iif(FieldPos("JBE_CHAMAD")> 0," , JBE_CHAMAD NROCHA ","")
cQuery += " FROM " 
cQuery += retsqlname("JA2") + " JA2, "
cQuery += retsqlname("JAH") + " JAH, "
cQuery += retsqlname("JAR") + " JAR, "
cQuery += retsqlname("JBE") + " JBE, "
cQuery += retsqlname("JBK") + " JBK, "
cQuery += retsqlname("SRA") + " SRA, "
cQuery += retsqlname("JAE") + " JAE, "
cQuery += retsqlname("JA3") + " JA3, "
cQuery += retsqlname("JBO") + " JBO, "
cQuery += retsqlname("JA4") + " JA4, "
cQuery += retsqlname("JA5") + " JA5, "
cQuery += retsqlname("JC7") + " JC7, "
cQuery += retsqlname("JBL") + " JBL, "
cQuery += retsqlname("JAF") + " JAF "
cQuery += " WHERE JA2.JA2_FILIAL = '" + xFilial('JA2') + "'"
cQuery += " 	AND JAR.JAR_FILIAL = '" + xFilial('JAR') + "'"
cQuery += " 	AND JBE.JBE_FILIAL = '" + xFilial('JBE') + "'"
cQuery += " 	AND JBK.JBK_FILIAL = '" + xFilial('JBK') + "'"
cQuery += " 	AND SRA.RA_FILIAL =  '" + xFilial('SRA') + "'"
cQuery += " 	AND JAH.JAH_FILIAL = '" + xFilial('JAH') + "'"
cQuery += " 	AND JAE.JAE_FILIAL = '" + xFilial('JAE') + "'"
cQuery += " 	AND JA3.JA3_FILIAL = '" + xFilial('JA3') + "'" 
cQuery += " 	AND JBO.JBO_FILIAL = '" + xFilial('JBO') + "'"
cQuery += "		AND JA4.JA4_FILIAL = '" + xFilial('JA4') + "'"
cQuery += " 	AND JA5.JA5_FILIAL = '" + xFilial('JA5') + "'"
cQuery += " 	AND JC7.JC7_FILIAL = '" + xFilial('JC7') + "'"
cQuery += " 	AND JAF.JAF_FILIAL = '" + xFilial('JAF') + "'"
cQuery += " 	AND JAF.JAF_COD = JAH.JAH_CURSO "
cQuery += " 	AND JAH.JAH_CODIGO = JBE.JBE_CODCUR "
cQuery += " 	AND JA2.JA2_NUMRA = JBE.JBE_NUMRA "
cQuery += " 	AND JBL.JBL_FILIAL = '" + xFilial('JBL') + "' "
if cTpApon == '3' .or. cTpApon == '4'
	cQuery += " 	AND (JAR.JAR_APFALT = '3' OR JAR.JAR_APFALT = '4') "
else
	cQuery += " 	AND JAR.JAR_APFALT = '" + cTpApon + "'"
endif
cQuery += " 	AND JAR.JAR_CODCUR = JBE.JBE_CODCUR "
cQuery += " 	AND JAR.JAR_PERLET = JBE.JBE_PERLET "
cQuery += " 	AND JAR.JAR_HABILI = JBE.JBE_HABILI "
cQuery += " 	AND JBE.JBE_CODCUR = JBK.JBK_CODCUR "
cQuery += " 	AND JBE.JBE_PERLET = JBK.JBK_PERLET "
cQuery += " 	AND JBE.JBE_TURMA =  JBK.JBK_TURMA "
cQuery += " 	AND JBE.JBE_HABILI = JBK.JBK_HABILI "
/*GRADE SEMANAL INICIO*/
cQuery += " 	AND JBE.JBE_CODCUR = JBL.JBL_CODCUR "
cQuery += " 	AND JBE.JBE_PERLET = JBL.JBL_PERLET "
cQuery += " 	AND JBE.JBE_HABILI = JBL.JBL_HABILI "
cQuery += " 	AND JBE.JBE_TURMA  = JBL.JBL_TURMA "
cQuery += " 	AND JAE.JAE_CODIGO = JBL.JBL_CODDIS "
cQuery += " 	AND SRA.RA_MAT	   = JBL.JBL_MATPRF "
/*GRADE SEMANAL FIM*/
cQuery += " 	AND JA3.JA3_CODLOC = JAH.JAH_UNIDAD "
cQuery += "		AND JBO.JBO_CODCUR = JBE.JBE_CODCUR "
cQuery += "		AND JBO.JBO_PERLET = JBE.JBE_PERLET "
cQuery += "		AND JBO.JBO_TURMA  = JBE.JBE_TURMA "
cQuery += " 	AND JBO.JBO_HABILI = JBE.JBE_HABILI "
cQuery += " 	AND JBO.JBO_CODLOC = JA3.JA3_CODLOC "
cQuery += " 	AND JA4.JA4_CODLOC = JBO.JBO_CODLOC "
cQuery += " 	AND JA4.JA4_CODPRE = JBO.JBO_CODPRE "
cQuery += " 	AND JA5.JA5_CODLOC = JBO.JBO_CODLOC "
cQuery += " 	AND JA5.JA5_CODPRE = JBO.JBO_CODPRE "
cQuery += " 	AND JA5.JA5_ANDAR  = JBO.JBO_ANDAR "
cQuery += " 	AND JA5.JA5_CODSAL = JBO.JBO_CODSAL "
cQuery += " 	AND JC7.JC7_NUMRA = JBE.JBE_NUMRA "
cQuery += " 	AND JC7.JC7_CODCUR = JBE.JBE_CODCUR "
cQuery += " 	AND JC7.JC7_PERLET = JBE.JBE_PERLET "
cQuery += " 	AND JC7.JC7_HABILI = JBE.JBE_HABILI "
cQuery += " 	AND JC7.JC7_TURMA = JBE.JBE_TURMA "
cQuery += " 	AND JC7.JC7_DISCIP = JAE.JAE_CODIGO "
cQuery += " 	AND JA3.JA3_CODLOC BETWEEN '" + MV_PAR01 + "' AND '" + MV_PAR02 + "' "
cQuery += " 	AND JAH.JAH_CURSO BETWEEN '" + MV_PAR03 + "' AND '" + MV_PAR04 + "' "
cQuery += " 	AND JBE.JBE_PERLET BETWEEN '" + MV_PAR05 + "' AND '" + MV_PAR06 + "' "
cQuery += " 	AND JBE.JBE_TURMA BETWEEN '" + MV_PAR07 + "' AND '" + MV_PAR08 + "' "
cQuery += " 	AND JBE.JBE_ANOLET = '" + MV_PAR09 + "' "
cQuery += " 	AND JBE.JBE_PERIOD = '" + MV_PAR10 + "' "
cQuery += " 	AND JAE.JAE_CODIGO BETWEEN '" + MV_PAR11 + "' AND '" + MV_PAR12 + "' "
cQuery += " 	AND JBL.JBL_MATPRF BETWEEN '" + MV_PAR13 + "' AND '" + MV_PAR14 + "' "
cQuery += " 	AND JBE.JBE_HABILI BETWEEN '" + MV_PAR15 + "' AND '" + MV_PAR16 + "' " 
if lSeq
	cQuery += " AND JBE.JBE_SEQ = (SELECT MAX(JBE2.JBE_SEQ) FROM " + retsqlname("JBE") + " JBE2 "
	cQuery += " 					WHERE JBE2.JBE_FILIAL = '" + xFilial('JBE') + "'"
	cQuery += " 						AND JBE2.JBE_NUMRA = JBE.JBE_NUMRA "
	cQuery += " 						AND JBE2.JBE_CODCUR = JBE.JBE_CODCUR "
	cQuery += " 						AND JBE2.JBE_PERLET = JBE.JBE_PERLET "
	cQuery += " 						AND JBE2.JBE_HABILI = JBE.JBE_HABILI "
	cQuery += " 						AND JBE2.JBE_TURMA = JBE.JBE_TURMA "
	cQuery += " 						AND JBE2.D_E_L_E_T_ = ' ' ) "
	cQuery += " AND JC7.JC7_SEQ = JBE.JBE_SEQ "
endif
cQuery += " 	AND JA2.D_E_L_E_T_ = ' ' "
cQuery += " 	AND JAR.D_E_L_E_T_ = ' ' "
cQuery += " 	AND JBE.D_E_L_E_T_ = ' ' "
cQuery += " 	AND JBK.D_E_L_E_T_ = ' ' "
cQuery += " 	AND SRA.D_E_L_E_T_ = ' ' "
cQuery += " 	AND JAH.D_E_L_E_T_ = ' ' "
cQuery += " 	AND JAE.D_E_L_E_T_ = ' ' "
cQuery += " 	AND JA3.D_E_L_E_T_ = ' ' "
cQuery += " 	AND JBO.D_E_L_E_T_ = ' ' "
cQuery += " 	AND JA4.D_E_L_E_T_ = ' ' "
cQuery += " 	AND JA5.D_E_L_E_T_ = ' ' "
cQuery += " 	AND JC7.D_E_L_E_T_ = ' ' "
cQuery += " 	AND JBL.D_E_L_E_T_ = ' ' "
cQuery += " 	AND JAF.D_E_L_E_T_ = ' ' "
//Junta os cursos de grade diaria
cQuery += " UNION ALL "
cQuery += " SELECT JAH.JAH_UNIDAD CODUNI, JA3.JA3_DESLOC DESUNI, "
cQuery += " JAH.JAH_CODIGO CODCUR, JAH.JAH_DESC DESCCUR, JAH.JAH_CURSO CURPAD, JAH.JAH_TURNO TURNO, "
cQuery += " JAR.JAR_PERLET PERLET, JAR.JAR_DPERLE DESPER, "
cQuery += " JBE.JBE_TURMA CODTUR, "  
cQuery += " JBE.JBE_HABILI HABILI, "
cQuery += " JAE.JAE_CODIGO CODDIS, JAE.JAE_DESC DESDIS, "
cQuery += " JA2.JA2_NUMRA RA, JA2.JA2_NOME NOMEALUNO, "
cQuery += " JD2.JD2_MATPRF MATPRF, SRA.RA_NOME PROF, "
cQuery += " JA3.JA3_CODLOC CODLOC, JA4.JA4_DESPRE DESPRE, JA5.JA5_DESCSA DESCSA, "
cQuery += " JC7.JC7_SITUAC SITUAC, "
cQuery += " JBE.JBE_ANOLET ANOLET, "
cQuery += " JAF.JAF_AREA CODAREA, "
cQuery += " JAR.JAR_DATA1 DTINI, JAR.JAR_DATA2 DTFIM, "
cQuery += " JC7.JC7_MEDFIM MEDFIN, JC7.JC7_MEDCON MEDCON "
cQuery += iif(FieldPos("JBE_CHAMAD")> 0," , JBE_CHAMAD NROCHA ","")
cQuery += " FROM " 
cQuery += retsqlname("JA2") + " JA2, "
cQuery += retsqlname("JAH") + " JAH, "
cQuery += retsqlname("JAR") + " JAR, "
cQuery += retsqlname("JBE") + " JBE, "
cQuery += retsqlname("JBK") + " JBK, "
cQuery += retsqlname("SRA") + " SRA, "
cQuery += retsqlname("JAE") + " JAE, "
cQuery += retsqlname("JA3") + " JA3, "
cQuery += retsqlname("JBO") + " JBO, "
cQuery += retsqlname("JA4") + " JA4, "
cQuery += retsqlname("JA5") + " JA5, "
cQuery += retsqlname("JC7") + " JC7, "
cQuery += retsqlname("JD2") + " JD2, "
cQuery += retsqlname("JAF") + " JAF "
cQuery += " WHERE JA2.JA2_FILIAL = '" + xFilial('JA2') + "'"
cQuery += " 	AND JAR.JAR_FILIAL = '" + xFilial('JAR') + "'"
cQuery += " 	AND JBE.JBE_FILIAL = '" + xFilial('JBE') + "'"
cQuery += " 	AND JBK.JBK_FILIAL = '" + xFilial('JBK') + "'"
cQuery += " 	AND SRA.RA_FILIAL =  '" + xFilial('SRA') + "'"
cQuery += " 	AND JAH.JAH_FILIAL = '" + xFilial('JAH') + "'"
cQuery += " 	AND JAE.JAE_FILIAL = '" + xFilial('JAE') + "'"
cQuery += " 	AND JA3.JA3_FILIAL = '" + xFilial('JA3') + "'" 
cQuery += " 	AND JBO.JBO_FILIAL = '" + xFilial('JBO') + "'"
cQuery += "		AND JA4.JA4_FILIAL = '" + xFilial('JA4') + "'"
cQuery += " 	AND JA5.JA5_FILIAL = '" + xFilial('JA5') + "'"
cQuery += " 	AND JC7.JC7_FILIAL = '" + xFilial('JC7') + "'"
cQuery += " 	AND JAF.JAF_FILIAL = '" + xFilial('JAF') + "'"
cQuery += " 	AND JAF.JAF_COD = JAH.JAH_CURSO "
cQuery += " 	AND JAH.JAH_CODIGO = JBE.JBE_CODCUR "
cQuery += " 	AND JA2.JA2_NUMRA = JBE.JBE_NUMRA "
cQuery += " 	AND JD2.JD2_FILIAL = '" + xFilial('JD2') + "' "
if cTpApon == '3' .or. cTpApon == '4'
	cQuery += " 	AND (JAR.JAR_APFALT = '3' OR JAR.JAR_APFALT = '4') "
else
	cQuery += " 	AND JAR.JAR_APFALT = '" + cTpApon + "'"
endif
cQuery += " 	AND JAR.JAR_CODCUR = JBE.JBE_CODCUR "
cQuery += " 	AND JAR.JAR_PERLET = JBE.JBE_PERLET "
cQuery += " 	AND JAR.JAR_HABILI = JBE.JBE_HABILI "
cQuery += " 	AND JBE.JBE_CODCUR = JBK.JBK_CODCUR "
cQuery += " 	AND JBE.JBE_PERLET = JBK.JBK_PERLET "
cQuery += " 	AND JBE.JBE_TURMA =  JBK.JBK_TURMA "
cQuery += " 	AND JBE.JBE_HABILI = JBK.JBK_HABILI "
/*GRADE DIARIA INICIO*/
cQuery += " 	AND JBE.JBE_CODCUR = JD2.JD2_CODCUR "
cQuery += " 	AND JBE.JBE_PERLET = JD2.JD2_PERLET "
cQuery += " 	AND JBE.JBE_HABILI = JD2.JD2_HABILI "
cQuery += " 	AND JBE.JBE_TURMA =  JD2.JD2_TURMA "
cQuery += " 	AND JAE.JAE_CODIGO = JD2.JD2_CODDIS "
cQuery += " 	AND SRA.RA_MAT	   = JD2.JD2_MATPRF "
/*GRADE DIARIA FIM*/
cQuery += " 	AND JA3.JA3_CODLOC = JAH.JAH_UNIDAD "
cQuery += "		AND JBO.JBO_CODCUR = JBE.JBE_CODCUR "
cQuery += "		AND JBO.JBO_PERLET = JBE.JBE_PERLET "
cQuery += "		AND JBO.JBO_TURMA  = JBE.JBE_TURMA "
cQuery += " 	AND JBO.JBO_HABILI = JBE.JBE_HABILI "
cQuery += " 	AND JBO.JBO_CODLOC = JA3.JA3_CODLOC "
cQuery += " 	AND JA4.JA4_CODLOC = JBO.JBO_CODLOC "
cQuery += " 	AND JA4.JA4_CODPRE = JBO.JBO_CODPRE "
cQuery += " 	AND JA5.JA5_CODLOC = JBO.JBO_CODLOC "
cQuery += " 	AND JA5.JA5_CODPRE = JBO.JBO_CODPRE "
cQuery += " 	AND JA5.JA5_ANDAR  = JBO.JBO_ANDAR "
cQuery += " 	AND JA5.JA5_CODSAL = JBO.JBO_CODSAL "
cQuery += " 	AND JC7.JC7_NUMRA = JBE.JBE_NUMRA "
cQuery += " 	AND JC7.JC7_CODCUR = JBE.JBE_CODCUR "
cQuery += " 	AND JC7.JC7_PERLET = JBE.JBE_PERLET "
cQuery += " 	AND JC7.JC7_HABILI = JBE.JBE_HABILI "
cQuery += " 	AND JC7.JC7_TURMA = JBE.JBE_TURMA "
cQuery += " 	AND JC7.JC7_DISCIP = JAE.JAE_CODIGO "
cQuery += " 	AND JA3.JA3_CODLOC BETWEEN '" + MV_PAR01 + "' AND '" + MV_PAR02 + "' "
cQuery += " 	AND JAH.JAH_CURSO BETWEEN '" + MV_PAR03 + "' AND '" + MV_PAR04 + "' "
cQuery += " 	AND JBE.JBE_PERLET BETWEEN '" + MV_PAR05 + "' AND '" + MV_PAR06 + "' "
cQuery += " 	AND JBE.JBE_TURMA BETWEEN '" + MV_PAR07 + "' AND '" + MV_PAR08 + "' "
cQuery += " 	AND JBE.JBE_ANOLET = '" + MV_PAR09 + "' "
cQuery += " 	AND JBE.JBE_PERIOD = '" + MV_PAR10 + "' "
cQuery += " 	AND JAE.JAE_CODIGO BETWEEN '" + MV_PAR11 + "' AND '" + MV_PAR12 + "' "
cQuery += " 	AND JD2.JD2_MATPRF BETWEEN '" + MV_PAR13 + "' AND '" + MV_PAR14 + "' "
cQuery += " 	AND JBE.JBE_HABILI BETWEEN '" + MV_PAR15 + "' AND '" + MV_PAR16 + "' " 
if lSeq
	cQuery += " AND JBE.JBE_SEQ = (SELECT MAX(JBE2.JBE_SEQ) FROM " + retsqlname("JBE") + " JBE2 "
	cQuery += " 					WHERE JBE2.JBE_FILIAL = '" + xFilial('JBE') + "'"
	cQuery += " 						AND JBE2.JBE_NUMRA = JBE.JBE_NUMRA "
	cQuery += " 						AND JBE2.JBE_CODCUR = JBE.JBE_CODCUR "
	cQuery += " 						AND JBE2.JBE_PERLET = JBE.JBE_PERLET "
	cQuery += " 						AND JBE2.JBE_HABILI = JBE.JBE_HABILI "
	cQuery += " 						AND JBE2.JBE_TURMA = JBE.JBE_TURMA "
	cQuery += " 						AND JBE2.D_E_L_E_T_ = ' ' ) "
	cQuery += " AND JC7.JC7_SEQ = JBE.JBE_SEQ "
endif
cQuery += " 	AND JA2.D_E_L_E_T_ = ' ' "
cQuery += " 	AND JAR.D_E_L_E_T_ = ' ' "
cQuery += " 	AND JBE.D_E_L_E_T_ = ' ' "
cQuery += " 	AND JBK.D_E_L_E_T_ = ' ' "
cQuery += " 	AND SRA.D_E_L_E_T_ = ' ' "
cQuery += " 	AND JAH.D_E_L_E_T_ = ' ' "
cQuery += " 	AND JAE.D_E_L_E_T_ = ' ' "
cQuery += " 	AND JA3.D_E_L_E_T_ = ' ' "
cQuery += " 	AND JBO.D_E_L_E_T_ = ' ' "
cQuery += " 	AND JA4.D_E_L_E_T_ = ' ' "
cQuery += " 	AND JA5.D_E_L_E_T_ = ' ' "
cQuery += " 	AND JC7.D_E_L_E_T_ = ' ' "
cQuery += " 	AND JD2.D_E_L_E_T_ = ' ' "
cQuery += " 	AND JAF.D_E_L_E_T_ = ' ' "
cQuery += " ORDER BY CODLOC ASC, "
cQuery += " 	CODCUR ASC, "
cQuery += " 	PERLET ASC, "
cQuery += " 	CODTUR ASC, "
cQuery += " 	HABILI ASC, "
cQuery += " 	CODDIS ASC, "
cQuery += iif(FieldPos("JBE_CHAMAD")>0," NROCHA ASC , ","")
cQuery += " RA ASC "
//cQuery := ChangeQuery(cQuery)
iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)
dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"TCQ", .F., .T.)
              
Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAcaDiaDtl บAutor  ณCesar A. Bianchi    บ Data ณ  28/05/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณImprime o cabecalho do Curso/Periodo/Turma/Habilitacao      บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบ Uso      ณ SIGAGE - Gestao Educacional                                บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function AcaDiaDtl(cTipo)
Local aArea := getArea()
Local cLin1 := "Professor: " + alltrim(TCQ->PROF)
Local cLin2 := "Disciplina: " + alltrim(TCQ->DESDIS)
Local cLin3 := "Curso Padrao: " + alltrim(TCQ->CURPAD) + Space(10) + " Curso Vigente: " + alltrim(TCQ->CODCUR) + Space(10) +  " Habilita็ใo: " + alltrim(TCQ->HABILI)
Local cLin4 := "Descricao: " +  alltrim(TCQ->DESCCUR) + " (" + alltrim(Tabela("F5",TCQ->TURNO,.F.)) + ")" + Space(10) + "Periodo: " + alltrim(TCQ->PERLET) + Space(10) + " Turma: " + alltrim(TCQ->CODTUR)
Local cLin5 := "Unidade: " + alltrim(TCQ->CODUNI) + " " + alltrim(TCQ->DESUNI) + Space(10) + " Pr้dio/Sala: " + alltrim(TCQ->DESPRE) + " " + alltrim(TCQ->DESCSA)
Local cMes  := "JAN FEV MAR ABR MAI JUN JUL AGO SET OUT NOV DEZ"
Local cAtiv	:= alltrim(Posicione('JAS',2,xFilial('JAS')+TCQ->CODCUR+TCQ->PERLET+TCQ->HABILI+TCQ->CODDIS,'JAS_TIPNOT'))
Default cTipo := ""

cLin2 := cLin2 + Replicate(" ",170-len(cLin2)) + "Area: " + Posicione("JAG",1,xFilial('JAG')+TCQ->CODAREA,"JAG_DESC")
cLin3 := cLin3 + Replicate(" ",170-len(cLin3)) + "Carga Horaria: " + alltrim(str(Posicione('JAS',2,xFilial('JAS')+TCQ->CODCUR+TCQ->PERLET+TCQ->HABILI+TCQ->CODDIS,'JAS_CARGA')))
cLin4 := cLin4 + Replicate(" ",170-len(cLin4)) + "Ano : " + alltrim(TCQ->ANOLET) + Space(4) + "Sem Letivo: " + substr(TCQ->DESPER,1,13)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณImprime o cabecalho de relatorioณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
nLin := 06
Cabec(cTitulo,'','','ACADIA',"G",15)
@ nLin++,05 PSAY cLin1
@ nLin++,05 PSAY cLin2
@ nLin++,05 PSAY cLin3
@ nLin++,05 PSAY cLin4
@ nLin++,05 PSAY cLin5
@ nLin++,05 PSAY __PrtThinLine() 

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณImprime as colunas do relatorio, de acordo com o metodo de apontamento de faltasณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
//Apontamento de Faltas Por Periodo Letivo/Avaliacao
if cTipo == '3' .or. cTipo == '4'
	if cAtiv == '1' .or. cAtiv == '2'
		//Apontamento de Notas Avaliacao
		@ nLin++,05 PSAY Replicate(" ",87)+"TOTAL DE" + Replicate(" ",18) + iif(lAbono,"TOTAL DE",Space(8)) + Replicate(" ",32)+"AVALIAวีES"
		@ nLin++,03 PSAY iif(lChamad,"NRO","   ") + "   RA" + Replicate(" ",17) + "NOME DO ALUNO"+  Replicate(" ",33) + "SITUAวรO" + Replicate(" ",11) + "FALTAS" + Replicate(" ",20) + iif(lAbono,"ABONOS",Space(6)) + Replicate(" ",14) + AcaDiaAva()
		@ nLin++,05 PSAY __PrtThinLine()
    elseif cAtiv == '3'
    	//Apontamento de Notas por Atividades
   		@ nLin++,05 PSAY Replicate(" ",159) + "AVALIACOES"
		@ nLin++,05 PSAY Replicate(" ",87)+"TOTAL DE" + Replicate(" ",18) + iif(lAbono,"TOTAL DE",Space(8)) + Replicate(" ",19)+ AcaDiaHAt()
		@ nLin++,03 PSAY iif(lChamad,"NRO","   ") + "   RA" + Replicate(" ",17) + "NOME DO ALUNO"+  Replicate(" ",33) + "SITUAวรO" + Replicate(" ",11) + "FALTAS" + Replicate(" ",20) + iif(lAbono,"ABONOS",Space(6)) + Replicate(" ",20) + AcaDiaAtv() 
		@ nLin++,05 PSAY __PrtThinLine()
    endif

//Apontamento de Faltas Mensal
elseif cTipo == '2'
	if cAtiv == '1' .or. cAtiv == '2'
		//Apontamento de Notas Avaliacao
		@ nLin++,05 PSAY Replicate(" ",100)+"FALTAS" + Replicate(" ",29) + "TOTAL DE " + Space(4) + iif(lAbono,"TOTAL DE",Space(8)) + Replicate(" ",25)+"AVALIAวีES"
		@ nLin++,03 PSAY iif(lChamad,"NRO","   ") + "   RA" + Replicate(" ",17) + "NOME DO ALUNO"+  Replicate(" ",33) + "SITUAวรO" + Replicate(" ",5) + cMes + Replicate(" ",7) + "FALTAS" + Space(7) + iif(lAbono,"ABONOS",Space(6)) + Space(8) + AcaDiaAva()
		@ nLin++,05 PSAY __PrtThinLine()	
	elseif cAtiv == '3'
    	//Apontamento de Notas por Atividades
   		@ nLin++,05 PSAY Replicate(" ",179) + "AVALIACOES"
		@ nLin++,05 PSAY Replicate(" ",100)+"FALTAS" + Replicate(" ",29) + "TOTAL DE " + Space(4) + iif(lAbono,"TOTAL DE",Space(8)) + Replicate(" ",5) + AcaDiaHAt()
		@ nLin++,03 PSAY iif(lChamad,"NRO","   ") + "   RA" + Replicate(" ",17) + "NOME DO ALUNO"+  Replicate(" ",33) + "SITUAวรO" + Replicate(" ",5) + cMes + Replicate(" ",7) + "FALTAS" + Space(7) + iif(lAbono,"ABONOS",Space(6)) + Space(6) + AcaDiaAtv()
		@ nLin++,05 PSAY __PrtThinLine()
    endif
    
//Apontamento de Faltas Diario    
elseif cTipo == '1'

endif
	
RestArea(aArea)
Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณACADIAAVA บAutor  ณCesar A. Bianchi    บ Data ณ  29/05/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRetorna uma string com as avaliacoes do curso vigente em forบฑฑ
ฑฑบ          ณma de colunas.                                              บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบ Uso      ณ SIGAGE - Gestao Educacional                                บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function AcaDiaAva()
Local cQuery := ""
Local cRet   := ""

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณSeleciona as avaliacoes do curso vigenteณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
cQuery := " SELECT JBQ.JBQ_DESC DESCR, JBQ.JBQ_CHAMAD CHAMAD FROM " + retsqlname("JBQ") + " JBQ "
cQuery += " WHERE JBQ.JBQ_FILIAL = '" + xFilial('JBQ')	+ "' " 
cQuery += " 	AND JBQ.JBQ_CODCUR = '" + TCQ->CODCUR + "' "
cQuery += " 	AND JBQ.JBQ_PERLET = '" + TCQ->PERLET + "' "
cQuery += " 	AND JBQ.D_E_L_E_T_ = ' ' "
cQuery += " ORDER BY JBQ.JBQ_CODAVA ASC "
cQuery := ChangeQuery(cQuery)
iif(Select('SQL')>0,SQL->(dbCloseArea()),Nil)
dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"SQL", .F., .T.)
While SQL->(!Eof())              
	cRet += Replicate(" ",5-len(substr(SQL->DESCR,1,5))) + substr(SQL->DESCR,1,5) + iif(SQL->CHAMAD=='1',"  2CHAM","") + Space(2)	
	SQL->(dbSkip())	
EndDo

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณAdiciona a MEDIA FINALณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
cRet += "MED.F" + Space(2)	

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณAcerta o tamanho do retorno com espacos a direita e esquerdaณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
if len(cRet) < 50
	cRet := Replicate(" ",25-(len(cRet)/2)) + cRet + Replicate(" ",25-(len(cRet)/2))
endif

Return cRet 

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAcaDiaHAt บAutor  ณCesar A. Bianchi    บ Data ณ  06/15/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRetorna uma string com as avaliacoes/Ativ do curso vigente  บฑฑ
ฑฑบ          ณem forma de colunas.                                        บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบ Uso      ณ SIGAGE - Gestao Educacional                                บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function AcaDiaHAt()
Local cQuery := ""
Local cRet   := ""

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณSeleciona as avaliacoes do curso vigente						   ณ	
//ณOBS: So retorna as avaliacoes que possuem atividades cadastradasณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
cQuery := " SELECT DISTINCT JBQ.JBQ_CODAVA CODAVA, JBQ.JBQ_DESC DESCR, JBQ.JBQ_CHAMAD CHAMAD FROM " 
cQuery += retsqlname("JBQ") + " JBQ, " + retsqlname("JDA") + " JDA " 
cQuery += " WHERE JBQ.JBQ_FILIAL = '" + xFilial('JBQ')	+ "' " 
cQuery += " 	AND JDA.JDA_FILIAL = '" + xFilial('JDA') + "' "
cQuery += " 	AND JBQ.JBQ_CODCUR = '" + TCQ->CODCUR + "' "
cQuery += " 	AND JBQ.JBQ_PERLET = '" + TCQ->PERLET + "' "
cQuery += " 	AND JBQ.JBQ_HABILI = '" + TCQ->HABILI + "' "
cQuery += " 	AND JDA.JDA_CODCUR = JBQ.JBQ_CODCUR "
cQuery += "     AND JDA.JDA_PERLET = JBQ.JBQ_PERLET "
cQuery += "     AND JDA.JDA_TURMA = '" + TCQ->CODTUR + "'" 
cQuery += " 	AND JDA.JDA_HABILI = '" + TCQ->HABILI + "'" 
cQuery += " 	AND JDA.JDA_CODDIS = '" + TCQ->CODDIS + "'" 
cQuery += " 	AND JDA.JDA_CODAVA = JBQ.JBQ_CODAVA "
cQuery += " 	AND JBQ.D_E_L_E_T_ = ' ' "
cQuery += " 	AND JDA.D_E_L_E_T_ = ' ' "
cQuery += " ORDER BY JBQ.JBQ_CODAVA ASC "
cQuery := ChangeQuery(cQuery)
iif(Select('SQL')>0,SQL->(dbCloseArea()),Nil)
dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"SQL", .F., .T.)
While SQL->(!Eof())              
	//Se tiver 2 chamada, o espacamento eh maior
	if Posicione('JDA',1,xFilial('JDA')+TCQ->CODCUR+ TCQ->PERLET+TCQ->HABILI+TCQ->CODTUR+TCQ->CODDIS+SQL->CODAVA,'JDA_CHAMAD') == '1'
		cRet += Replicate(" ",17-len(substr(SQL->DESCR,1,6))) + substr(SQL->DESCR,1,6) + Space(6)		
	else
		cRet += Replicate(" ",10-len(substr(SQL->DESCR,1,6))) + substr(SQL->DESCR,1,6) + Space(6)	
	endif
	SQL->(dbSkip())	
EndDo

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณAcerta o tamanho do retorno com espacos a direita e esquerdaณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
if len(cRet) < 50
	cRet := Replicate(" ",25-(len(cRet)/2)) + cRet + Replicate(" ",25-(len(cRet)/2))
endif

//Return '01234567890123456789012345678901234567890123456789'
Return cRet


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAcaDiaAtv บAutor  ณCesar A. Bianchi    บ Data ณ  06/15/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRetorna uma string com as atividades das avaliacoes do cursoบฑฑ
ฑฑบ          ณvigente em forma de colunas.                                บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบ Uso      ณ SIGAGE - Gestao Educacional                                บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function AcaDiaAtv()
Local cQuery := ""
Local cRet   := ""
Local cCodAva:= ""

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณSeleciona as atividades do curso vigenteณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
cQuery := " SELECT JDA.JDA_CODAVA CODAVA, JDA.JDA_CHAMAD CHAMAD, JDA.JDA_DESC DESCR FROM " + retsqlname('JDA') + " JDA " 
cQuery += " WHERE JDA.JDA_FILIAL = '" + xFilial('JDA') + "'"
cQuery += " 	AND JDA.JDA_CODCUR = '" + TCQ->CODCUR + "'"
cQuery += " 	AND JDA.JDA_PERLET = '" + TCQ->PERLET + "'"
cQuery += " 	AND JDA.JDA_HABILI = '" + TCQ->HABILI + "'"
cQuery += " 	AND JDA.JDA_TURMA = '" + TCQ->CODTUR + "'"
cQuery += " 	AND JDA.JDA_CODDIS = '" + TCQ->CODDIS + "'"
cQuery += " 	AND JDA.D_E_L_E_T_ = ' ' "
cQuery += " ORDER BY JDA.JDA_CODAVA, JDA_ATIVID "
cQuery := ChangeQuery(cQuery)
iif(Select('SQL')>0,SQL->(dbCloseArea()),Nil)
dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"SQL", .F., .T.)
cCodAva := alltrim(SQL->CODAVA)
While SQL->(!Eof())              
	if cCodAva != alltrim(SQL->CODAVA)
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณAdiciona a MEDIA FINALณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		cRet +=  "MED.A" + Space(2)	
		cCodAva := alltrim(SQL->CODAVA)
	endif
	cRet += Replicate(" ",5-len(substr(SQL->DESCR,1,5))) + substr(SQL->DESCR,1,5) + iif(SQL->CHAMAD=='1'," 2CHAM","") + Space(1)		
	SQL->(dbSkip())	
EndDo
cRet +=  "MED.A"

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณAdiciona a MEDIA FINALณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
cRet += "  MED.F"

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณAcerta o tamanho do retorno com espacos a direita e esquerdaณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
if len(cRet) < 50
	cRet := Replicate(" ",25-(len(cRet)/2)) + cRet + Replicate(" ",25-(len(cRet)/2))
endif

//Return '01234567890123456789012345678901234567890123456789'
Return cRet


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณACADIASIT บAutor  ณCesar A. Bianchi    บ Data ณ  01/06/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRetorna a descricao da JC7_SITUAC                           บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบ Uso      ณ SIGAGE - Gestao Educacional                                บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function AcaDiaSit(cSituac)
Local cDesc := ""
Default cSituac := ""

Do Case
    Case cSituac $ '1'
   		cDesc := "CURSANDO"
    Case cSituac $ '2'
		cDesc := "APROVADO"
    Case cSituac $ '3'	
		cDesc := "REPROV.NOTA"
	Case cSituac $ '4"
		cDesc := "REPROV.FALTA"
	Case cSituac $ '5"
		cDesc := "REPROV.EXAME"
	Case cSituac $ '6"
		cDesc := "EXAME"
	Case cSituac $ "7"
		cDesc := "TRANCADO"
	Case cSituac $ "8"
		cDesc := "DISPENSADO"
	Case cSituac $ "9"
		cDesc := "CANCELADO"
	Case cSituac $ "A"
		cDesc := "A CURSAR"
EndCase

Return alltrim(cDesc)

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณACADIAFALTบAutor  ณCesar A. Bianchi    บ Data ณ  01/06/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณContabiliza o total de faltas do aluno, conforme o tipo de  บฑฑ
ฑฑบ          ณapontamento e retorna o resultado em uma string.            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบ Uso      ณ SIGAGE - Gestao Educacional                                บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function ACADIAFALT(cTipo,nMes)
Local cAux		:= ""
Local cQuery 	:= ""
Local cFaltas	:= ""
Local cAbono	:= "0"
Local nI		:= 1
Local cDia		:= ""
Local cMes		:= ""
Local cData		:= ""
Local lFlag		:= .F.
Default cTipo 	:= ""
Default nMes	:= 0


if cTipo == '3' 	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณApontamento por PERIODO LETIVO.         ณ
	//ณBusca os apontamentos deste aluno na JCHณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	cQuery := " SELECT JCH.JCH_QTD FALTAS "
	cQuery += iif(lAbono,", JCH.JCH_ABNQTD ABONO","")	
	cQuery += "	FROM " + retsqlname('JCH') + " JCH "
	cQuery += " WHERE JCH.JCH_FILIAL = '" + xFilial('JCH') + "' " 
	cQuery += " 	AND JCH.JCH_NUMRA = '" + TCQ->RA + "' " 
	cQuery += " 	AND JCH.JCH_CODCUR = '" + TCQ->CODCUR + "' "
	cQuery += " 	AND JCH.JCH_PERLET = '" + TCQ->PERLET + "' "
	cQuery += " 	AND JCH.JCH_HABILI = '" + TCQ->HABILI + "' "
	cQuery += " 	AND JCH.JCH_TURMA = '" + TCQ->CODTUR + "' "
	cQuery += " 	AND JCH.JCH_DISCIP = '" + TCQ->CODDIS + "' "
	cQuery += " 	AND JCH.D_E_L_E_T_ = ' ' "
	cQuery := ChangeQuery(cQuery)
	iif(Select('SQL')>0,SQL->(dbCloseArea()),Nil)
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"SQL", .F., .T.)
	cFaltas := Replicate("0",2-len(alltrim(str(SQL->FALTAS)))) + alltrim(str(SQL->FALTAS))
  	cAbono	:= iif(lAbono,Replicate("0",2-len(alltrim(str(SQL->ABONO)))) + alltrim(str(SQL->ABONO)),"  ")


elseif cTipo == '2' //Apontamento Mensal
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณApontamento MENSAL.			           ณ
	//ณBusca os apontamentos deste aluno na JCHณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู	
	For nI := 1 to 12
		cQuery := " SELECT JCH.JCH_QTD FALTAS "
		cQuery += iif(lAbono,", JCH.JCH_ABNQTD ABONO","")	
		cQuery += "	FROM " + retsqlname('JCH') + " JCH "
		cQuery += " WHERE JCH.JCH_FILIAL = '" + xFilial('JCH') + "' " 
		cQuery += " 	AND JCH.JCH_NUMRA = '" + TCQ->RA + "' " 
		cQuery += " 	AND JCH.JCH_CODCUR = '" + TCQ->CODCUR + "' "
		cQuery += " 	AND JCH.JCH_PERLET = '" + TCQ->PERLET + "' "
		cQuery += " 	AND JCH.JCH_HABILI = '" + TCQ->HABILI + "' "
		cQuery += " 	AND JCH.JCH_TURMA = '" + TCQ->CODTUR + "' "
		cQuery += " 	AND JCH.JCH_DISCIP = '" + TCQ->CODDIS + "' "
		cQuery += " 	AND JCH.JCH_DATA BETWEEN '" + TCQ->ANOLET + Replicate("0",2-len(alltrim(str(nI)))) + alltrim(str(nI)) + "01' AND '" 
		cQuery += TCQ->ANOLET + Replicate("0",2-len(alltrim(str(nI)))) + alltrim(str(nI)) + "31'
		cQuery += " 	AND JCH.D_E_L_E_T_ = ' ' "
		cQuery := ChangeQuery(cQuery)
		iif(Select('SQL')>0,SQL->(dbCloseArea()),Nil)
		dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"SQL", .F., .T.)
		
		//Conta as faltas
		if SQL->FALTAS > 0
			cAux += Replicate("0",2-len(alltrim(str(SQL->FALTAS)))) + alltrim(str(SQL->FALTAS)) + Space(2)
		else
		    cAux += "N/C" + Space(1)
		endif
		cFaltas := cAux
		
		//Conta os abonos		
		if lAbono
			cAbono	:= alltrim(str( Val(cAbono) + SQL->ABONO))
			cAbono	:= Replicate("0",2-len(cAbono)) + cAbono
		endif
		 
	Next nI            
	
elseif cTipo == '1'	//Apontamento Diario
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณApontamento DIARIO.			           ณ
	//ณBusca os apontamentos deste aluno na JCHณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	cMes	:= Replicate("0",2-len(alltrim(str(nMes)))) + alltrim(str(nMes))
	
	//Pesquisa falta na mes selecionado
	cQuery := " SELECT JCH.JCH_QTD FALTAS, JCH.JCH_DATA DTFALTA "
	cQuery += "	FROM " + retsqlname('JCH') + " JCH "
	cQuery += " WHERE JCH.JCH_FILIAL = '" + xFilial('JCH') + "' " 
	cQuery += " 	AND JCH.JCH_NUMRA = '" + TCQ->RA + "' " 
	cQuery += " 	AND JCH.JCH_CODCUR = '" + TCQ->CODCUR + "' "
	cQuery += " 	AND JCH.JCH_PERLET = '" + TCQ->PERLET + "' "
	cQuery += " 	AND JCH.JCH_HABILI = '" + TCQ->HABILI + "' "
	cQuery += " 	AND JCH.JCH_TURMA = '" + TCQ->CODTUR + "' "
	cQuery += " 	AND JCH.JCH_DISCIP = '" + TCQ->CODDIS + "' "
	cQuery += " 	AND JCH.JCH_DATA BETWEEN '" +  TCQ->ANOLET + cMes + "01" + "' AND '" + TCQ->ANOLET + cMes + "31" + "' "
	cQuery += " 	AND JCH.D_E_L_E_T_ = ' ' "
	cQuery += " ORDER BY JCH.JCH_DATA ASC "
	cQuery := ChangeQuery(cQuery)
	iif(Select('SQL')>0,SQL->(dbCloseArea()),Nil)
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"SQL", .F., .T.)
		
	//Verifica cada dia buscando ocorrencias nos registros retornados.	
	For nI := 1 to len(aMes[nMes,2])
		cDia 	:= substr(aMes[nMes,2],nI,2)
		if cDia != "--" 
			//Monta a Data a Pesquisar
			cData 	:= TCQ->ANOLET + cMes + cDia
			
			//Procura a data dentro da area aberta
			dbSelectArea("SQL")
			SQL->(dbGoTop())
			lFlag := .F.
			While SQL->(!Eof())
			     //Se encontrou marca na linha
			     if alltrim(SQL->DTFALTA) == cData .and. SQL->FALTAS > 0
					cFaltas += Replicate("0",2-len(alltrim(str(SQL->FALTAS)))) + alltrim(str(SQL->FALTAS)) + " "
					lFlag := .T.
					exit			     
			     endif
			     SQL->(dbSkip())
			EndDo
			
			//Se nao encontrou, marca com espacos em branco
			if !lFlag
				cFaltas += "   " 
			endif
		else
			//Se eh uma data que nao existe no mes, marca com --
			cFaltas += "-- " 
		endif
		nI := nI + 2 //Pula o espaco em branco que separa as datas na string
		
	Next nI
	
endif

iif(Select('SQL')>0,SQL->(dbCloseArea()),Nil)
dbSelectArea('SX5')
Return {cFaltas,cAbono} 

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณACADIANOTAบAutor  ณCesar A. Bianchi    บ Data ณ  01/06/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณContabiliza as notas do aluno, conforme os apontamentos rea-บฑฑ
ฑฑบ          ณlizados e retorna o resultado em uma string.                บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบ Uso      ณ SIGAGE - Gestao Educacional                                บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function AcaDiaNota()
Local cRet		:= ""
Local cAux		:= ""
Local cAtiv	:= alltrim(Posicione('JAS',2,xFilial('JAS')+TCQ->CODCUR+TCQ->PERLET+TCQ->HABILI+TCQ->CODDIS,'JAS_TIPNOT'))

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณBusca qual as provas do CursoVigente/Periodoณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
cQuery := " SELECT JBQ.JBQ_CODAVA CODAVA, JBQ.JBQ_CHAMAD CHAMAD FROM " + retsqlname("JBQ") + " JBQ "
cQuery += " WHERE JBQ.JBQ_FILIAL = '" + xFilial('JBQ') + "' "
cQuery += " 	AND JBQ.JBQ_CODCUR = '" + TCQ->CODCUR + "' " 
cQuery += " 	AND JBQ.JBQ_PERLET = '" + TCQ->PERLET + "' "
cQuery += " 	AND JBQ.D_E_L_E_T_ = ' ' "
iif(Select('SQL')>0,SQL->(dbCloseArea()),Nil)
dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"SQL", .F., .T.)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณVerifica o tipo de Apontamento de Notasณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
if cAtiv == '1' .or. cAtiv == '2'
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณApontamento de Notas Avaliacao							  ณ	
	//ณPara cada prova presente na JBQ, procura apontamento na JBSณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	While SQL->(!Eof())
		//Busca apontamento da primeira chamada.
		cQuery := "SELECT JBS.JBS_CONCEI CONCEI, JBS.JBS_NOTA NOTA FROM " + retsqlname("JBS") + " JBS "
		cQuery += " WHERE JBS.JBS_FILIAL =  '" + xFilial('JBS') + "' "
		cQuery += " 	AND JBS.JBS_NUMRA  = '" + TCQ->RA + "' "
		cQuery += " 	AND JBS.JBS_CODCUR = '" + TCQ->CODCUR + "' "
		cQuery += " 	AND JBS.JBS_PERLET = '" + TCQ->PERLET + "' "
		cQuery += " 	AND JBS.JBS_TURMA  = '" + TCQ->CODTUR + "' "
		cQuery += " 	AND JBS.JBS_HABILI = '" + TCQ->HABILI + "' "
		cQuery += " 	AND JBS.JBS_CODDIS = '" + TCQ->CODDIS + "' "
		cQuery += " 	AND JBS.JBS_CODAVA = '" + SQL->CODAVA + "' "
		cQuery += " 	AND JBS.JBS_DTCHAM = ' ' "
		cQuery := ChangeQuery(cQuery)
		iif(Select('QRY')>0,QRY->(dbCloseArea()),Nil)
		dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"QRY", .F., .T.)
		if !Empty(QRY->CONCEI)
			//Nota por conceito
			cAux := "  " + substr(QRY->CONCEI,1,1) + "  "
		elseif !Empty(QRY->NOTA)
			//Nota normal
			cAux := Replicate(" ",5-len(Transform(QRY->NOTA,"@E 99.99"))) + Transform(QRY->NOTA,"@E 99.99")
		else
			//Apontamento nao encontrado
			cAux := " N/C "
		endif
		cRet += cAux + Space(2)
		
		//Se existir 2* chamada, busca o apontamento.
		if alltrim(SQL->CHAMAD) == '1'
			//Busca apontamento da primeira chamada.
			cQuery := "SELECT JBS.JBS_CONCEI CONCEI, JBS.JBS_NOTA NOTA FROM " + retsqlname("JBS") + " JBS "
			cQuery += " WHERE JBS.JBS_FILIAL =  '" + xFilial('JBS') + "' "
			cQuery += " 	AND JBS.JBS_NUMRA  = '" + TCQ->RA + "' "
			cQuery += " 	AND JBS.JBS_CODCUR = '" + TCQ->CODCUR + "' "
			cQuery += " 	AND JBS.JBS_PERLET = '" + TCQ->PERLET + "' "
			cQuery += " 	AND JBS.JBS_TURMA  = '" + TCQ->CODTUR + "' "
			cQuery += " 	AND JBS.JBS_HABILI = '" + TCQ->HABILI + "' "
			cQuery += " 	AND JBS.JBS_CODDIS = '" + TCQ->CODDIS + "' "
			cQuery += " 	AND JBS.JBS_CODAVA = '" + SQL->CODAVA + "' "
			cQuery += " 	AND JBS.JBS_DTCHAM <> ' ' "
			cQuery := ChangeQuery(cQuery)
			iif(Select('QRY')>0,QRY->(dbCloseArea()),Nil)
			dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"QRY", .F., .T.)
			if !Empty(QRY->CONCEI)
				//Nota por conceito
				cAux := "  " + substr(QRY->CONCEI,1,1) + "  "
			elseif !Empty(QRY->NOTA) .or. QRY->NOTA == 0
				//Nota normal
				cAux := Replicate(" ",5-len(Transform(QRY->NOTA,"@E 99.99"))) + Transform(QRY->NOTA,"@E 99.99")
			else
				//Apontamento nao encontrado
				cAux := "  N/C"
			endif
			cRet += cAux + Space(2)
			
		endif
		SQL->(dbSkip())	
	EndDo
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณAdiciona a Media Finalณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	If !Empty(TCQ->MEDCON)
		cRet += "  " + alltrim(TCQ->MEDCON) + "  "
	elseif TCQ->MEDFIN > 0
		cRet += Transform(TCQ->MEDFIN,"@E 99.99")
	else
		cRet += "  N/C"
	endif
	cRet += Space(2)    

                                                                
elseif cAtiv == '3'
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณApontamento de Notas por Atividades						  ณ	
	//ณPara cada prova presente na JBQ, procura a atividade na JDAณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	While SQL->(!Eof())
		cQuery := " SELECT JDA.JDA_ATIVID ATIVID, JDA.JDA_CHAMAD CHAATIV FROM " + retsqlname('JDA') + " JDA "
		cQuery += " WHERE JDA.JDA_FILIAL = '" + xFilial('JDA') + "'"
		cQuery += " 	AND JDA.JDA_CODCUR = '" + TCQ->CODCUR + "'"
		cQuery += " 	AND JDA.JDA_PERLET = '" + TCQ->PERLET + "'"
		cQuery += " 	AND JDA.JDA_HABILI = '" + TCQ->HABILI + "'"
		cQuery += " 	AND JDA.JDA_TURMA = '" + TCQ->CODTUR + "'"
		cQuery += " 	AND JDA.JDA_CODDIS = '" + TCQ->CODDIS + "'"
	    cQuery += " 	AND JDA.JDA_CODAVA = '" + SQL->CODAVA + "'"
	    cQuery += " 	AND JDA.D_E_L_E_T_ = ' ' "
	    cQuery += " ORDER BY JDA.JDA_ATIVID ASC "
		cQuery := ChangeQuery(cQuery)
		iif(Select('QRY')>0,QRY->(dbCloseArea()),Nil)
		dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"QRY", .F., .T.)
        
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณPara cada atividade selecionada, busca o apontamento dentro da JDCณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
        If QRY->(!Eof())
	        While QRY->(!Eof())
		        cQuery := " SELECT JDC.JDC_CONCEI CONCEI, JDC.JDC_NOTA NOTA FROM " + retsqlname("JDC") + " JDC "
		        cQuery += " WHERE JDC.JDC_FILIAL = '" + xFilial('JDC') + "'"
		        cQuery += " 	AND JDC.JDC_CODCUR = '" + TCQ->CODCUR + "'"
		        cQuery += " 	AND JDC.JDC_PERLET = '" + TCQ->PERLET + "'"
		        cQuery += " 	AND JDC.JDC_TURMA = '" + TCQ->CODTUR + "'"
		        cQuery += " 	AND JDC.JDC_HABILI = '" + TCQ->HABILI + "'"
		        cQuery += " 	AND JDC.JDC_CODDIS = '" + TCQ->CODDIS + "'"
		        cQuery += " 	AND JDC.JDC_NUMRA = '" + TCQ->RA + "'"
		        cQuery += " 	AND JDC.JDC_CODAVA = '" + SQL->CODAVA + "'"
		        cQuery += " 	AND JDC.JDC_ATIVID = '" + QRY->ATIVID + "'"
				cQuery += " 	AND JDC.JDC_DTCHAM = ' ' "
		    	cQuery += " 	AND JDC.D_E_L_E_T_ = ' ' "
				cQuery := ChangeQuery(cQuery)
				iif(Select('TMP')>0,TMP->(dbCloseArea()),Nil)
				dbUseArea(.T., "TOPCONN", TCGENQRY(,,cQuery),"TMP", .F., .T.)
	    		
	    		if !Empty(TMP->CONCEI)
					//Nota por conceito
					cAux := "  " + substr(TMP->CONCEI,1,1) + "  "
				elseif !Empty(TMP->NOTA) .or. TMP->NOTA == 0
					//Nota normal
					cAux := Replicate(" ",5-len(Transform(TMP->NOTA,"@E 99.99"))) + Transform(TMP->NOTA,"@E 99.99")
				else
					//Apontamento nao encontrado
					cAux := "  N/C"
				endif
				cRet += cAux + Space(1)  
				
				//Se existir 2* chamada, busca o apontamento.
				if alltrim(QRY->CHAATIV) == '1'
				    cQuery := " SELECT JDC.JDC_CONCEI CONCEI, JDC.JDC_NOTA NOTA FROM " + retsqlname("JDC") + " JDC "
			        cQuery += " WHERE JDC.JDC_FILIAL = '" + xFilial('JDC') + "'"
			        cQuery += " 	AND JDC.JDC_CODCUR = '" + TCQ->CODCUR + "'"
			        cQuery += " 	AND JDC.JDC_PERLET = '" + TCQ->PERLET + "'"
			        cQuery += " 	AND JDC.JDC_TURMA = '" + TCQ->CODTUR + "'"
			        cQuery += " 	AND JDC.JDC_HABILI = '" + TCQ->HABILI + "'"
			        cQuery += " 	AND JDC.JDC_CODDIS = '" + TCQ->CODDIS + "'"
			        cQuery += " 	AND JDC.JDC_NUMRA = '" + TCQ->RA + "'"
			        cQuery += " 	AND JDC.JDC_CODAVA = '" + SQL->CODAVA + "'"
			        cQuery += " 	AND JDC.JDC_ATIVID = '" + QRY->ATIVID + "'"
					cQuery += " 	AND JDC.JDC_DTCHAM <> ' '  "
			    	cQuery += " 	AND JDC.D_E_L_E_T_ = ' ' "
					cQuery := ChangeQuery(cQuery)
					iif(Select('TMP')>0,TMP->(dbCloseArea()),Nil)
					dbUseArea(.T., "TOPCONN", TCGENQRY(,,cQuery),"TMP", .F., .T.)	
		    		if !Empty(TMP->CONCEI)
						//Nota por conceito
						cAux := "  " + substr(TMP->CONCEI,1,1) + "  "
					elseif !Empty(TMP->NOTA) .or. TMP->NOTA == 0
						//Nota normal
						cAux := Replicate(" ",5-len(Transform(TMP->NOTA,"@E 99.99"))) + Transform(TMP->NOTA,"@E 99.99")
					else
						//Apontamento nao encontrado
						cAux := "  N/C"
					endif
					cRet += cAux + Space(1) 
				
				endif				
	           	QRY->(dbSkip())
		    EndDo
	
			//Imprime a Media da ativ.
			If !Empty(TCQ->MEDCON)
				cRet +=  "  " + alltrim(TCQ->MEDCON) + "  "
			elseif TCQ->MEDFIN > 0
				cRet += Transform(TCQ->MEDFIN,"@E 99.99")
			else
				cRet += "  N/C"
			endif
			cRet += Space(2)
		endif    
   	    SQL->(dbSkip())
    EndDo
    
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณImprime a media finalณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	If !Empty(TCQ->MEDCON)
		cRet += "  " + alltrim(TCQ->MEDCON) + "  "
	elseif TCQ->MEDFIN > 0
		cRet += Transform(TCQ->MEDFIN,"@E 99.99")
	else
		cRet += "  N/C"
	endif
Endif
	
iif(Select('SQL')>0,SQL->(dbCloseArea()),Nil)
iif(Select('QRY')>0,QRY->(dbCloseArea()),Nil)
dbSelectArea('SX5')
Return cRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณACADIAABNDบAutor  ณCesar A. Bianchi    บ Data ณ  01/06/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณContabiliza o total de abonos apenas para cursos que possuamบฑฑ
ฑฑบ          ณapontamento de faltas diario. 				              บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบ Uso      ณ SIGAGE - Gestao Educacional                                บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function AcaDiaAbnD()
Local cRet	 := Space(2)
Local cQuery := ""

if lAbono
	//Pesquisa falta na mes selecionado
	cQuery := " SELECT JCH.JCH_ABNQTD ABONO "
	cQuery += "	FROM " + retsqlname('JCH') + " JCH "
	cQuery += " WHERE JCH.JCH_FILIAL = '" + xFilial('JCH') + "' " 
	cQuery += " 	AND JCH.JCH_NUMRA = '" + TCQ->RA + "' " 
	cQuery += " 	AND JCH.JCH_CODCUR = '" + TCQ->CODCUR + "' "
	cQuery += " 	AND JCH.JCH_PERLET = '" + TCQ->PERLET + "' "
	cQuery += " 	AND JCH.JCH_HABILI = '" + TCQ->HABILI + "' "
	cQuery += " 	AND JCH.JCH_TURMA = '" + TCQ->CODTUR + "' "
	cQuery += " 	AND JCH.JCH_DISCIP = '" + TCQ->CODDIS + "' "
	cQuery += " 	AND JCH.D_E_L_E_T_ = ' ' "
	cQuery += " ORDER BY JCH.JCH_DATA ASC "
	cQuery := ChangeQuery(cQuery)
	iif(Select('SQL')>0,SQL->(dbCloseArea()),Nil)
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"SQL", .F., .T.)
	
	cRet := alltrim(str(SQL->ABONO))
	cRet := Replicate("0",2-len(cRet))	+ cRet
    iif(Select('SQL')>0,SQL->(dbCloseArea()),Nil)
endif
		
Return cRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAcaDiaTFalบAutor  ณCesar A. Bianchi    บ Data ณ  01/06/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณContabiliza o total de faltas do periodo do aluno indepentenบฑฑ
ฑฑบ          ณte do tipo de apontamento.					              บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบ Uso      ณ SIGAGE - Gestao Educacional                                บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function AcaDiaTFal()
Local cRet := "00"
  
cQuery := " SELECT SUM(JCH.JCH_QTD) TOTAL "
cQuery += "	FROM " + retsqlname('JCH') + " JCH "
cQuery += " WHERE JCH.JCH_FILIAL = '" + xFilial('JCH') + "' "
cQuery += " 	AND JCH.JCH_NUMRA = '" + TCQ->RA + "' "
cQuery += " 	AND JCH.JCH_CODCUR = '" + TCQ->CODCUR + "' "
cQuery += " 	AND JCH.JCH_PERLET = '" + TCQ->PERLET + "' "
cQuery += " 	AND JCH.JCH_HABILI = '" + TCQ->HABILI + "' "
cQuery += " 	AND JCH.JCH_TURMA = '" + TCQ->CODTUR + "' "
cQuery += " 	AND JCH.JCH_DISCIP = '" + TCQ->CODDIS + "' "
cQuery += " 	AND JCH.D_E_L_E_T_ = ' ' "
cQuery := ChangeQuery(cQuery)
iif(Select('SQL')>0,SQL->(dbCloseArea()),Nil)
dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"SQL", .F., .T.)

cRet := alltrim(str(SQL->TOTAL))
cRet := Replicate("0",2-len(cRet))	+ cRet
iif(Select('SQL')>0,SQL->(dbCloseArea()),Nil)
    
Return cRet 

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAcaDiaAss บAutor  ณCesar A. Bianchu    บ Data ณ  03/06/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณImprime as linhas de assinatura do Professor + Diretor      บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบ Uso      ณ SIGAGE - Gestao Educacional                                บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function AcaDiaAss(cTipo,cProf)
Local cData := "____/____/________"

if nLin > 60
	AcaDiaDtl(cTipo)
endif

nLin++
@ nLin++,05 PSAY __PrtThinLine()
@ nLin++,06 PSAY "OBSERVACOES: "
nLin := nLin + 4
@ nLin++,10 PSAY cData + Space(50) + Replicate("_",40) + Space(40) + Replicate("_",40)
@ nLin++,10 PSAY "Data" + Space(64) + alltrim(cProf) + Replicate(" ", 80 - len(alltrim(cProf))) + "DIRETOR(A)"

Return