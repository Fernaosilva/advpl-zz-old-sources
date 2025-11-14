#INCLUDE "PROTHEUS.CH"
#INCLUDE "gpea770.ch"
/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFun┤┘o    Ё gpea770  Ё Autor Ё Rogerio Vaz Melonio   Ё Data Ё 23/07/08 Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤┘o Ё Manutencao de Informacoes do Quadro de Pessoal             Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё Uso      Ё Generico                                                   Ё╠╠
╠╠цддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё         ATUALIZACOES SOFRIDAS DESDE A CONSTRU─AO INICIAL.             Ё╠╠
╠╠цддддддддддддбддддддддбддддддбдддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁProgramador Ё Data   Ё BOPS Ё  Motivo da Alteracao                     Ё╠╠
╠╠цддддддддддддеддддддддеддддддедддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё            Ё        Ё      Ё                                          Ё╠╠
╠╠Ё            Ё        Ё      Ё                                          Ё╠╠
╠╠юддддддддддддаддддддддаддддддадддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ/*/
Function GPEA770()
Local aIndexSRA		:= {}
Local aMnemos
Local cFilRCA	:= xFilial( "RCA" )
Private lTudoOk := .F.
Private bFiltraBrw	:= {|| NIL }		//Variavel para Filtro
Private cAlias := "RGP"
Private cPerg := Padr("GPEA770",10)
Pergunte(cPerg,.T.)
/*/
здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
Ё Inicializa os Mneumonicos Para uso em Formulas			   Ё
юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
SetMnemonicos( cFilRCA , @aMnemos , .T. )

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Variaveis utilizadas para parametros                         Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё mv_par01 - Ano/Mes Referencia                                Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Define array contendo as Rotinas a executar do programa      Ё
//Ё ----------- Elementos contidos por dimensao ------------     Ё
//Ё 1. Nome a aparecer no cabecalho                              Ё
//Ё 2. Nome da Rotina associada                                  Ё
//Ё 3. Usado pela rotina                                         Ё
//Ё 4. Tipo de Transa┤└o a ser efetuada                          Ё
//Ё    1 - Pesquisa e Posiciona em um Banco de Dados             Ё
//Ё    2 - Simplesmente Mostra os Campos                         Ё
//Ё    3 - Inclui registros no Bancos de Dados                   Ё
//Ё    4 - Altera o registro corrente                            Ё
//Ё    5 - Remove o registro corrente do Banco de Dados          Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Private aRotina := MenuDef() // ajuste para versao 9.12 - chamada da funcao MenuDef() que contem aRotina

cCadastro := OemToAnsi(STR0001)+mv_par01 //"ManutenГЦo de InformaГУes do Quadro de Pessoal Ref. Ano/Mes: "

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Verifica se o Arquivo Esta Vazio                             Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If !ChkVazio("SRA")
	Return( NIL )
Endif

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Inicializa o filtro utilizando a funcao FilBrowse                      Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cFiltraRh	:= CHKRH("GPEA770","SRA","1")
bFiltraBrw	:= {|| FilBrowse("SRA",@aIndexSRA,@cFiltraRH) }
Eval(bFiltraBrw)

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Endereca a funcao de BROWSE                                  Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
dbSelectArea("SRA")
dbGoTop()
mBrowse( 6, 1,22,75,"SRA",,,,,, )
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Deleta o filtro utilizando a funcao FilBrowse                     	   Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
EndFilBrw("SRA",aIndexSra)
Return( NIL )

/*
зддддддддддбдддддддддддддбдддддддбдддддддддддддддддддддбддддддбдддддддддд©
ЁFun┤└o    ЁGpea720Mnt	 Ё Autor Ё Rogerio Vaz Melonio Ё Data Ё23/07/2008Ё
цддддддддддедддддддддддддадддддддадддддддддддддддддддддаддддддадддддддддд╢
ЁDescri┤┘o Ё Manutencao de Informacoes do Quadro de Pessoal              Ё
цддддддддддеддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁSintaxe   Ё<Vide Parametros Formais>									 Ё
цддддддддддеддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁParametrosЁ<Vide Parametros Formais>									 Ё
цддддддддддеддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁRetorno   ЁNIL                                                 	     Ё
цддддддддддеддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁObserva┤└oЁ Localizacao Portugal                                  	     Ё
цддддддддддеддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
Ё Uso      Ё GPEA770													 Ё
юддддддддддаддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды*/
Function Gpea770Mnt( cAlias , nReg , nOpcx )
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Define Variaveis Local                                       Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
//Local aAlter := {}
Private Inclui := .T.
Private cAnoMesQP  := mv_par01
nOpcA   := 0
nOpc    := 3
aAcho   := Nil
cFunc   := Nil
aCpos   := Nil
cFunc   := Nil
cTudoOk := 'GPEA770OK()'
cAlias := "RGP"

dbSelectArea("RGP")
dbSetOrder(2) // RGP_FILIAL+RGP_MATRIC+RGP_ANOMES
If dbSeek(SRA->RA_FILIAL+SRA->RA_MAT+cAnoMesQP)
	nReg := Recno()
	If nOpcX == 2 // Visualizacao	
		nOpcA:=AxVisual( "RGP",nReg,nOpc,aAcho,cFunc,aCpos,"AllwaysTrue()")
	ElseIf nOpcX == 3 // Alteracao
		nOpcA:=AxAltera( "RGP",nReg,nOpc,aAcho,aCpos,,,cTudoOk,,cFunc)
	Endif
Else
	If nOpcX == 2 // Visualizacao	
		cMensagem := STR0006 + SRA->RA_MAT + space(02)+SRA->RA_NOME// "NЦo foram geradas informaГУes para o funcionАrio: "
		MsgAlert(cMensagem)
	Else
		dDataRef := Stod(cAnoMesQP+"01") // ex.: 2007 10 01
		dUltDia	 := LastDate( dDataRef ) // retorna ultimo dia do mes/ano de referencia, ex.: 31/10/2007
		If !Empty(SRA->RA_DEMISSA) .And. (SRA->RA_DEMISSA < dUltDia) // se foi demitido antes do ultimo dia valido ignora funcionario
			cMensagem := STR0011 + SRA->RA_MAT + space(02)+SRA->RA_NOME // "Funcionario demitido antes do Ano/Mes de referencia: "
			MsgAlert(cMensagem)
		Else
			AxInclui(cAlias,nReg,nOpc,,,,cTudoOk)
		Endif
	Endif
Endif
dbSelectArea("SRA")
Return

/*/
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFun┤┘o    ЁGpea770DelЁ Autor Ё Rogerio Vaz Melonio   Ё Data Ё 21/08/08 Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤┘o Ё Exclusao de Informacao do Quadro de Pessoal                Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁSintaxe   Ё Gpea770Del(ExpC1,ExpN1,ExpN2)                              Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁParametrosЁ ExpC1 = Alias do arquivo                                   Ё╠╠
╠╠Ё          Ё ExpN1 = Numero do registro                                 Ё╠╠
╠╠Ё          Ё ExpN2 = Numero da opcao selecionada                        Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё Uso      Ё Gpea770Del                                                 Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ/*/
Function Gpea770del( cAlias , nReg , nOpc )
cAnoMesQP := mv_par01
cAlias := "RGP"
dbSelectArea("RGP")
dbSetOrder(2) // RGP_FILIAL+RGP_MATRIC+RGP_ANOMES
If dbSeek(SRA->RA_FILIAL+SRA->RA_MAT+cAnoMesQP)
	nReg := Recno()
	cMensagem := STR0008 + SRA->RA_MAT + space(02)+SRA->RA_NOME
	If Aviso(STR0007,cMensagem,{STR0009,STR0010}) == 1 // ###"ATENCAO"###"Deseja Excluir InformaГЦo do Quadro de Pessoal do funcionАrio? "###"Sim"###"Nao"
		AxDeleta( cAlias , nReg , nOpc )
	Endif
Else
	cMensagem := STR0006 + SRA->RA_MAT + space(02)+SRA->RA_NOME// "NЦo foram geradas informaГУes para o funcionАrio: "
	Aviso(STR0007,cMensagem,{})
Endif
dbSelectArea("SRA")
Return

/*                                	
зддддддддддбддддддддддддддддбдддддбдддддддддддддддддддбддддддбдддддддддд©
ЁFun┤└o    Ё MenuDef		ЁAutorЁRogerio Vaz MelonioЁ Data Ё23/07/2008Ё
цддддддддддеддддддддддддддддадддддадддддддддддддддддддаддддддадддддддддд╢
ЁDescri┤└o ЁIsola opcoes de menu para que as opcoes da rotina possam    Ё
Ё          Ёser lidas pelas bibliotecas Framework da Versao 9.12 .      Ё
цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁSintaxe   Ё< Vide Parametros Formais >									Ё
цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
Ё Uso      ЁGPEA770                                                     Ё
цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
Ё Retorno  ЁaRotina														Ё
цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁParametrosЁ< Vide Parametros Formais >									Ё
юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды*/   
Static Function MenuDef()
Local  aRotina := { {	STR0002	, 'PesqBrw' 	, 0 , 1 , ,.F.}	,;  //'Pesquisar' 
					{	STR0003 , "Gpea770Mnt"	, 0 , 2  }	,;  	//"Visualizar"
					{	STR0004 , "Gpea770Mnt"	, 0 , 4  }	,;  	//"Atualizar"
					{	STR0005 , "Gpea770Del"	, 0 , 5  } }	   	//"Excluir"
Return aRotina

/*                                	
зддддддддддбддддддддддддддддбдддддбдддддддддддддддддддбддддддбдддддддддд©
ЁFun┤└o    Ё GPEA770OK      ЁAutorЁRogerio Vaz MelonioЁ Data Ё23/07/2008Ё
цддддддддддеддддддддддддддддадддддадддддддддддддддддддаддддддадддддддддд╢
ЁDescri┤└o ЁAtribui o nome do usuario responsavel pela alteracao do     Ё
Ё          Ёregistro da tabela RGP.                                     Ё
цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
Ё Uso      ЁGPEA770                                                     Ё
цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
Ё Retorno  Ё .T.    													Ё
юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды*/   
Function GPEA770OK()
M->RGP_USUARI := Subs(cUsuario,7,15)
Return(.T.)
