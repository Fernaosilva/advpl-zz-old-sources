#INCLUDE "RWMAKE.ch"
#INCLUDE "KEXR720.ch"
/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠иммммммммммяммммммммммкмммммммяммммммммммммммммммммкммммммяммммммммммммм╩╠╠
╠╠╨Programa  Ё KEXR720  ╨ Autor Ё Ronaldo Ricardo    ╨ Data Ё  27/02/02   ╨╠╠
╠╠лммммммммммьммммммммммймммммммоммммммммммммммммммммйммммммоммммммммммммм╧╠╠
╠╠╨Descricao Ё Relatorio de Metas por Vendedor.                           ╨╠╠
╠╠лммммммммммьмммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╧╠╠
╠╠╨Alteracao Ё 											                          ╨╠╠
╠╠╨          Ё                                                            ╨╠╠
╠╠лммммммммммьмммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╧╠╠
╠╠╨Uso       Ё Especifico Kodak                                           ╨╠╠
╠╠хммммммммммомммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╪╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function KEXR720()

//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Declaracao de Variaveis                                             Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Local aRegs          := {}
Local cDesc1         := OemToAnsi(STR0001)	//"Este Programa emitira um relatorio das Metas por Vendedor."
Local cDesc2         := OemToAnsi(STR0002)	//"de acordo com parametros dados pelo usuario."
Local cDesc3         := ""
Local cPict          := ""
Local titulo         := OemToAnsi(STR0003)	//"Metas por Vendedor"

Private aArea		   :=	 GetArea()		//	Armazena o Alias Ativo
Private lEnd         := .F.
Private lAbortPrint  := .F.
Private tamanho      := "G"
Private nomeprog     := "KEXR720"
Private nTipo        := 15
Private aOrdem       := {STR0004,STR0005}	//"Data/Filial/Vendedor"	###   "Data/Vendedor/Filial"
Private aReturn      := {STR0006, 1, STR0007, 1, 2, 1, "", 1}		//"Zebrado"  ###  "Administracao"
Private nLastKey     := 0
Private cPerg        := "KEXR72"
Private wnrel        := "KEXR720"
Private cString 		:= "SD2"
Private m_pag        := 01
Private nLin         := 220
Private cArqTrb, cIndex

//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Verifica as Perguntas Selecionadas                                  Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
AADD(aRegs,{cPerg,"01",STR0008,STR0008,STR0008,"MV_CH1","C",07,0,0,"G","KChecaMes()","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"02",STR0009,STR0009,STR0009,"MV_CH2","C",07,0,0,"G","(mv_par02>=mv_par01).And. KChecaMes()","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"03",STR0010,STR0010,STR0010,"MV_CH3","C",02,0,0,"G","","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"04",STR0011,STR0011,STR0011,"MV_CH4","C",02,0,0,"G","(mv_par04>=mv_par03)","mv_par04","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"05",STR0012,STR0012,STR0012,"MV_CH5","C",06,0,0,"G","","mv_par05","","","","","","","","","","","","","","","","","","","","","","","","","SA3",""})
AADD(aRegs,{cPerg,"06",STR0013,STR0013,STR0013,"MV_CH6","C",06,0,0,"G","(mv_par06>=mv_par05)","mv_par06","","","","","","","","","","","","","","","","","","","","","","","","","SA3",""})
AADD(aRegs,{cPerg,"07",STR0014,STR0014,STR0014,"MV_CH7","N",01,0,0,"C","","mv_par07",STR0015,STR0015,STR0015,"","",STR0016,STR0016,STR0016,"","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"08",STR0017,STR0017,STR0017,"MV_CH8","C",04,0,0,"G","","mv_par08","","","","","","","","","","","","","","","","","","","","","","","","","",""})

//здддддддддддддддддддддддддддддддддддддд©
//Ёmv_par01        - Periodo  de        ?Ё
//Ёmv_par02        - Periodo  ate       ?Ё
//Ёmv_par03        - Filial   de        ?Ё
//Ёmv_par04        - Filial   ate       ?Ё
//Ёmv_par05        - Vendedor de        ?Ё
//Ёmv_par06        - Vendedor ate       ?Ё
//Ёmv_par07        - Tipo			       ?Ё
//Ёmv_par08        - Ano			       ?Ё
//юдддддддддддддддддддддддддддддддддддддды

ValidPerg(aRegs,cPerg)

Pergunte(cPerg,.F.)

//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Monta a interface padrao com o usuario...                           Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
wnrel := SetPrint(cString,NomeProg,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.F.,aOrdem,.T.,Tamanho,,.F.)

If nLastKey == 27
	RestArea(aArea)
	Return
Endif

SetDefault(aReturn,cString)

If nLastKey == 27
	RestArea(aArea)
	Return
Endif

nTipo := If(aReturn[4]==1,15,18)

//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Processamento: TRBK720 monta janela com a regua de processamento. 	  Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Processa({|| TRBK720() },OemToAnsi(STR0018))	//"Criando Arquivo Temporario... Aguarde..."

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Processamento. RunReport monta janela com a regua de processamento.  Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
RptStatus({|| RunReport() },Titulo)

RestArea(aArea)	// Retorna o Alias Ativo

Return
/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠иммммммммммяммммммммммкмммммммяммммммммммммммммммммкммммммяммммммммммммм╩╠╠
╠╠╨Programa  Ё TRBK720  ╨ Autor Ё Ronaldo Ricardo    ╨ Data Ё  27/02/02   ╨╠╠
╠╠лммммммммммьммммммммммймммммммоммммммммммммммммммммйммммммоммммммммммммм╧╠╠
╠╠╨Descricao Ё Funcao para criar o arquivo temporario.						  ╨╠╠
╠╠хммммммммммомммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╪╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Static Function TRBK720()

//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Declaracao de Variaveis Locais                                      Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Local aCampos 		:= {}
Local aImpostos 	:= {}
Local cCampo 		:= ""
Local nHrs1		 	:= 0
Local nHrs2 		:= 0
Local nHrs3 		:= 0
Local nHrs4 		:= 0
Local aMovto		:= {}
Local nPosMovto	:= 0
Local nPosPer  	:= 0
Local _nX			:= 0
Local cOrdem
Local nHoras		:= 0
Local _nMinimo		:= 0
Local _nObjetivo	:= 0
Local aHoras		:= {0,0,0,0,0,0,0,0,0,0,0,0}
Local	_cNFORI  
Local	_cSERIORI
Local	_cITEMORI
Local _cVendSD2
       
Private aPeriodo := KPerMeta()	//funcao para montar tabela com os dias das 4 semanas

//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Cria Arquivo Temporario                                             Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
aTam:=TamSX3("D2_FILIAL");		AADD(aCampos,{"TRB_FILIAL"		,"C",aTam[1],aTam[2]}) // Filial
If mv_par07 == 1
	aTam:=TamSX3("PE6_MESANO");		AADD(aCampos,{"TRB_MESANO"   ,"C",aTam[1],aTam[2]}) // Data Emissao
Else
	aTam:=TamSX3("PE6_MESANO");		AADD(aCampos,{"TRB_MESANO"   ,"C",4,0}) // Data Emissao
EndIf	
aTam:=TamSX3("D2_VEND1");			AADD(aCampos,{"TRB_VENDED"   ,"C",aTam[1],aTam[2]}) // Cod. Vendedor
aTam:=TamSX3("A3_NOME");			AADD(aCampos,{"TRB_NOMVEN"	   ,"C",aTam[1],aTam[2]}) // Nome do Vendedor
aTam:=TamSX3("D2_TOTAL");			AADD(aCampos,{"TRB_MIN1"     ,"N",aTam[1],aTam[2]}) // Meta Minima 1
aTam:=TamSX3("D2_TOTAL");			AADD(aCampos,{"TRB_OBJ1"     ,"N",aTam[1],aTam[2]}) // Meta Objetiva 1
aTam:=TamSX3("D2_TOTAL");			AADD(aCampos,{"TRB_MIN2"     ,"N",aTam[1],aTam[2]}) // Meta Minima 2
aTam:=TamSX3("D2_TOTAL");			AADD(aCampos,{"TRB_OBJ2"     ,"N",aTam[1],aTam[2]}) // Meta Objetiva 2
aTam:=TamSX3("D2_TOTAL");			AADD(aCampos,{"TRB_MIN3"     ,"N",aTam[1],aTam[2]}) // Meta Minima 3
aTam:=TamSX3("D2_TOTAL");			AADD(aCampos,{"TRB_OBJ3"     ,"N",aTam[1],aTam[2]}) // Meta Objetiva 3
aTam:=TamSX3("D2_TOTAL");			AADD(aCampos,{"TRB_MIN4"     ,"N",aTam[1],aTam[2]}) // Meta Minima 4
aTam:=TamSX3("D2_TOTAL");			AADD(aCampos,{"TRB_OBJ4"     ,"N",aTam[1],aTam[2]}) // Meta Objetiva 4
aTam:=TamSX3("D2_TOTAL");			AADD(aCampos,{"TRB_MIN5"     ,"N",aTam[1],aTam[2]}) // Meta Minima 5
aTam:=TamSX3("D2_TOTAL");			AADD(aCampos,{"TRB_OBJ5"     ,"N",aTam[1],aTam[2]}) // Meta Objetiva 5
aTam:=TamSX3("D2_TOTAL");			AADD(aCampos,{"TRB_MIN6"     ,"N",aTam[1],aTam[2]}) // Meta Minima 6
aTam:=TamSX3("D2_TOTAL");			AADD(aCampos,{"TRB_OBJ6"     ,"N",aTam[1],aTam[2]}) // Meta Objetiva 6
aTam:=TamSX3("D2_TOTAL");			AADD(aCampos,{"TRB_MIN7"     ,"N",aTam[1],aTam[2]}) // Meta Minima 7
aTam:=TamSX3("D2_TOTAL");			AADD(aCampos,{"TRB_OBJ7"     ,"N",aTam[1],aTam[2]}) // Meta Objetiva 7
aTam:=TamSX3("D2_TOTAL");			AADD(aCampos,{"TRB_MIN8"     ,"N",aTam[1],aTam[2]}) // Meta Minima 8
aTam:=TamSX3("D2_TOTAL");			AADD(aCampos,{"TRB_OBJ8"     ,"N",aTam[1],aTam[2]}) // Meta Objetiva 8
aTam:=TamSX3("D2_TOTAL");			AADD(aCampos,{"TRB_MIN9"     ,"N",aTam[1],aTam[2]}) // Meta Minima 9
aTam:=TamSX3("D2_TOTAL");			AADD(aCampos,{"TRB_OBJ9"     ,"N",aTam[1],aTam[2]}) // Meta Objetiva 9
aTam:=TamSX3("D2_TOTAL");			AADD(aCampos,{"TRB_MIN10"     ,"N",aTam[1],aTam[2]}) // Meta Minima 10
aTam:=TamSX3("D2_TOTAL");			AADD(aCampos,{"TRB_OBJ10"     ,"N",aTam[1],aTam[2]}) // Meta Objetiva 10
aTam:=TamSX3("D2_TOTAL");			AADD(aCampos,{"TRB_MIN11"     ,"N",aTam[1],aTam[2]}) // Meta Minima 11
aTam:=TamSX3("D2_TOTAL");			AADD(aCampos,{"TRB_OBJ11"     ,"N",aTam[1],aTam[2]}) // Meta Objetiva 11
aTam:=TamSX3("D2_TOTAL");			AADD(aCampos,{"TRB_MIN12"     ,"N",aTam[1],aTam[2]}) // Meta Minima 12
aTam:=TamSX3("D2_TOTAL");			AADD(aCampos,{"TRB_OBJ12"     ,"N",aTam[1],aTam[2]}) // Meta Objetiva 12
aTam:=TamSX3("D2_TOTAL");			AADD(aCampos,{"TRB_REAL1"    ,"N",aTam[1],aTam[2]}) // Realizado 1
aTam:=TamSX3("D2_TOTAL");			AADD(aCampos,{"TRB_REAL2"    ,"N",aTam[1],aTam[2]}) // Realizado 2
aTam:=TamSX3("D2_TOTAL");			AADD(aCampos,{"TRB_REAL3"    ,"N",aTam[1],aTam[2]}) // Realizado 3
aTam:=TamSX3("D2_TOTAL");			AADD(aCampos,{"TRB_REAL4"    ,"N",aTam[1],aTam[2]}) // Realizado 4
aTam:=TamSX3("D2_TOTAL");			AADD(aCampos,{"TRB_REAL5"    ,"N",aTam[1],aTam[2]}) // Realizado 5
aTam:=TamSX3("D2_TOTAL");			AADD(aCampos,{"TRB_REAL6"    ,"N",aTam[1],aTam[2]}) // Realizado 6
aTam:=TamSX3("D2_TOTAL");			AADD(aCampos,{"TRB_REAL7"    ,"N",aTam[1],aTam[2]}) // Realizado 7
aTam:=TamSX3("D2_TOTAL");			AADD(aCampos,{"TRB_REAL8"    ,"N",aTam[1],aTam[2]}) // Realizado 8
aTam:=TamSX3("D2_TOTAL");			AADD(aCampos,{"TRB_REAL9"    ,"N",aTam[1],aTam[2]}) // Realizado 9
aTam:=TamSX3("D2_TOTAL");			AADD(aCampos,{"TRB_REAL10"    ,"N",aTam[1],aTam[2]}) // Realizado 10
aTam:=TamSX3("D2_TOTAL");			AADD(aCampos,{"TRB_REAL11"    ,"N",aTam[1],aTam[2]}) // Realizado 11
aTam:=TamSX3("D2_TOTAL");			AADD(aCampos,{"TRB_REAL12"    ,"N",aTam[1],aTam[2]}) // Realizado 12

cArqTRB	:= CriaTrab(aCampos)

dbUseArea(.T.,,cArqTrb,"TRB", If(.F. .OR. .F., !.F., NIL),.F.)

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//ЁMonta tabela com as metas minima e objetiva.				  Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If mv_par07 == 1
	
	DbSelectArea("PE5")
	DbSetOrder(1)
	DbSeek(mv_par03+mv_par01,.T.)
	While !PE5->(Eof()) .And. PE5->PE5_FILIAL <= mv_par04
		
		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Filtra Parametros                                                   Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		If	(PE5->PE5_MESANO < mv_par01 .OR. PE5->PE5_MESANO > mv_par02)		//Filtra periodo
			DbSelectArea("PE5")
			DbSkip()
			Loop
		EndIf
		
		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//ЁEste Loop e necessario para fazer a somatoria das horas de todos os  Ё
		//Ёvendedores para serem usadas no calculo das metas de cada vendedor.  Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		nHrs1 := 0
		nHrs2 := 0
		nHrs3 := 0
		nHrs4 := 0
		DbSelectArea("PE6")
		DbSetOrder(1)
		DbSeek(PE5->PE5_FILIAL+PE5->PE5_MESANO)
		While !PE6->(Eof()) .And. PE6->PE6_FILIAL == PE5->PE5_FILIAL ;
			.And. PE6->PE6_MESANO == PE5->PE5_MESANO
			
			nHrs1 := nHrs1 + KodaMin(PE6->PE6_HORAS1)
			nHrs2 := nHrs2 + KodaMin(PE6->PE6_HORAS2)
			nHrs3 := nHrs3 + KodaMin(PE6->PE6_HORAS3)
			nHrs4 := nHrs4 + KodaMin(PE6->PE6_HORAS4)
			
			DbSelectArea("PE6")
			DbSkip()
		End
		
		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//ЁAbaixo faco os calculos das metas com base no valor total calculado  Ё
		//Ёanteriormente.																		   Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		DbSelectArea("PE6")
		DbSetOrder(1)
		DbSeek(PE5->PE5_FILIAL+PE5->PE5_MESANO)
		While !PE6->(Eof()) .And. PE6->PE6_FILIAL == PE5->PE5_FILIAL ;
			.And. PE6->PE6_MESANO == PE5->PE5_MESANO
			
			//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Filtra Parametros                                                   Ё
			//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			If	(PE6->PE6_CODIGO < mv_par05 .OR. PE6->PE6_CODIGO > mv_par06)		//Filtra vendedor
				DbSelectArea("PE6")
				DbSkip()
				Loop
			EndIf
			
			DbSelectArea("SA3")
			DbSetOrder(1)
			DbSeek(xFilial("SA3")+PE6->PE6_CODIGO)
			
			If RecLock("TRB",.T.)
				TRB->TRB_FILIAL	:=	PE6->PE6_FILIAL
				TRB->TRB_MESANO	:=	PE6->PE6_MESANO
				TRB->TRB_VENDED	:=	PE6->PE6_CODIGO
				TRB->TRB_NOMVEN	:=	SA3->A3_NOME
				TRB->TRB_MIN1		:=	KodaMin(PE6->PE6_HORAS1) * PE5->PE5_MIN1 / nHrs1
				TRB->TRB_OBJ1		:=	KodaMin(PE6->PE6_HORAS1) * PE5->PE5_OBJ1 / nHrs1
				TRB->TRB_MIN2		:=	KodaMin(PE6->PE6_HORAS2) * PE5->PE5_MIN2 / nHrs2
				TRB->TRB_OBJ2		:=	KodaMin(PE6->PE6_HORAS2) * PE5->PE5_OBJ2 / nHrs2
				TRB->TRB_MIN3		:=	KodaMin(PE6->PE6_HORAS3) * PE5->PE5_MIN3 / nHrs3
				TRB->TRB_OBJ3		:=	KodaMin(PE6->PE6_HORAS3) * PE5->PE5_OBJ3 / nHrs3
				TRB->TRB_MIN4		:=	KodaMin(PE6->PE6_HORAS4) * PE5->PE5_MIN4 / nHrs4
				TRB->TRB_OBJ4		:=	KodaMin(PE6->PE6_HORAS4) * PE5->PE5_OBJ4 / nHrs4
				MsUnlock()
			Endif
			
			DbSelectArea("PE6")
			DbSkip()
		End
		
		DbSelectArea("PE5")
		DbSkip()
	End
	
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//ЁMonta array com o realizado no periodo.				  Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If	TRB->(RecCount())	>	0
		
		aMovto := {}
		dbSelectArea("SD2")
		dbSetOrder(5) // FILIAL + EMISSAO
		ProcRegua(RecCount())
		dbGoTop()
		dbSeek(mv_par03+DTOS(CtoD("01"+"/"+mv_par01)),.T.)
		
		While	!SD2->(Eof()) .and. SD2->D2_FILIAL <= mv_par04
			
			IncProc()
			
			//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Filtra Parametros                                                   Ё
			//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			If (StrZero(Month(SD2->D2_EMISSAO),2) < Left(mv_par01,2) .OR. StrZero(Month(SD2->D2_EMISSAO),2) > Left(mv_par02,2))	.OR.;
				(StrZero(Year(SD2->D2_EMISSAO),4) < Right(mv_par01,4) .OR. StrZero(Year(SD2->D2_EMISSAO),4) > Right(mv_par02,4))	.OR.;
				(SD2->D2_VEND1 < mv_par05 .OR. SD2->D2_VEND1 > mv_par06)
				SD2->(dbSkip())
				Loop
			Endif
			
			//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Tira todo movimento de devolucao do SF2                             Ё
			//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			If SD2->D2_TIPO == "D"
				SD2->(dbSkip())
				Loop
			Endif
			
			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Busca em qual semana a venda foi efetuada.			  			Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			nPosPer := Ascan(aPeriodo,{ |x| StrZero(Day(SD2->D2_EMISSAO),2) $ x[2] })
			
			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Monta array com o total de vendas para ser calculado   		Ё
			//Ё quanto foi realizado por cada vendedor.						 	Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			nPosMovto := Ascan(aMovto,{ |x| x[1]+x[2]+x[3] == SD2->D2_FILIAL+StrZero(Month(SD2->D2_EMISSAO),2)+"/"+StrZero(Year(SD2->D2_EMISSAO),4)+SD2->D2_VEND1})
			If nPosMovto > 0
				aMovto[nPosMovto][nPosPer+3] := aMovto[nPosMovto][nPosPer+3] + SD2->D2_TOTAL
			Else
				If nPosPer == 1
					AADD(aMovto,{SD2->D2_FILIAL,StrZero(Month(SD2->D2_EMISSAO),2)+"/"+StrZero(Year(SD2->D2_EMISSAO),4),SD2->D2_VEND1,SD2->D2_TOTAL,0,0,0})
				ElseIf nPosPer == 2
					AADD(aMovto,{SD2->D2_FILIAL,StrZero(Month(SD2->D2_EMISSAO),2)+"/"+StrZero(Year(SD2->D2_EMISSAO),4),SD2->D2_VEND1,0,SD2->D2_TOTAL,0,0})
				ElseIf nPosPer == 3
					AADD(aMovto,{SD2->D2_FILIAL,StrZero(Month(SD2->D2_EMISSAO),2)+"/"+StrZero(Year(SD2->D2_EMISSAO),4),SD2->D2_VEND1,0,0,SD2->D2_TOTAL,0})
				ElseIf nPosPer == 4
					AADD(aMovto,{SD2->D2_FILIAL,StrZero(Month(SD2->D2_EMISSAO),2)+"/"+StrZero(Year(SD2->D2_EMISSAO),4),SD2->D2_VEND1,0,0,0,SD2->D2_TOTAL})
				EndIf
			EndIf
			
			dbSelectArea("SD2")
			dbSkip()
			
		End
		
		aTam:=TamSX3("D2_TOTAL")
		cOrdem   := "TRB_FILIAL+TRB_MESANO+TRB->TRB_VENDED"
		cIndex	:= CriaTrab(NIL,.F.)
		IndRegua("TRB",cIndex,cOrdem,,,OemToAnsi(STR0019))	//"Aguarde... Reunindo Informacoes..."
		
		For _nX := 1 To Len(aMovto)
			DbSelectArea("TRB")
			If DbSeek(aMovto[_nX,1]+aMovto[_nX,2]+aMovto[_nX,3])
				RecLock("TRB",.F.)
				TRB->TRB_REAL1		:=	Round(aMovto[_nX][4],aTam[2])
				TRB->TRB_REAL2		:=	Round(aMovto[_nX][5],aTam[2])
				TRB->TRB_REAL3		:=	Round(aMovto[_nX][6],aTam[2])
				TRB->TRB_REAL4		:=	Round(aMovto[_nX][7],aTam[2])
				MsUnlock()
			EndIf
		Next _nX
		
		////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
		// Incluido tratamento da devolucao, buscando do sd1
		////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
		aMovto := {}
		dbSelectArea("SD1")
		dbSetOrder(3) // FILIAL + EMISSAO
		ProcRegua(RecCount())
		dbGoTop()
		dbSeek(mv_par03+DTOS(CtoD("01"+"/"+mv_par01)),.T.)
		
		While	!SD1->(Eof()) .and. SD1->D1_FILIAL <= mv_par04
			
			IncProc()
			
			//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Filtra Parametros                                                   Ё
			//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			If (StrZero(Month(SD1->D1_EMISSAO),2) < Left(mv_par01,2) .OR. StrZero(Month(SD1->D1_EMISSAO),2) > Left(mv_par02,2))	.OR.;
				(StrZero(Year(SD1->D1_EMISSAO),4) < Right(mv_par01,4) .OR. StrZero(Year(SD1->D1_EMISSAO),4) > Right(mv_par02,4))	.OR.;
				(SD1->D1_TIPO <> "D")
				SD1->(dbSkip())
				Loop
			Endif
			
			_cNFORI   := SD1->D1_NFORI
			_cSERIORI := SD1->D1_SERIORI
			_cITEMORI := SD1->D1_ITEMORI
			
			DbSelectArea("SD2")
//			DbSetOrder(12)
			DbOrderNickName("KEXSD24")			
			If DbSeek(SD1->D1_FILIAL + _cSeriOri + _cNfOri + _cItemOri)
				_cVendSD2 := SD2->D2_VEND1
			Else
				_cVendSD2 := CriaVar("D2_VEND1")
			Endif
			
			//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Filtra Parametros                                                   Ё
			//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			DbSelectArea("SD1")
			If _cVendSD2 < mv_par05 .Or. _cVendSD2 > mv_par06
				dbSelectArea("SD1")
				dbSkip()
				Loop
			EndIf
			
			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Busca em qual semana a venda foi efetuada.			  			Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			nPosPer := Ascan(aPeriodo,{ |x| StrZero(Day(SD1->D1_EMISSAO),2) $ x[2] })
			
			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Monta array com o total de vendas para ser calculado   		Ё
			//Ё quanto foi realizado por cada vendedor.						 	Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			nPosMovto := Ascan(aMovto,{ |x| x[1]+x[2]+x[3] == SD1->D1_FILIAL+StrZero(Month(SD1->D1_EMISSAO),2)+"/"+StrZero(Year(SD1->D1_EMISSAO),4)+_cVendSD2})
			If nPosMovto > 0
				aMovto[nPosMovto][nPosPer+3] := aMovto[nPosMovto][nPosPer+3] - SD1->D1_TOTAL
			Else
				If nPosPer == 1
					AADD(aMovto,{SD1->D1_FILIAL,StrZero(Month(SD1->D1_EMISSAO),2)+"/"+StrZero(Year(SD1->D1_EMISSAO),4),_cVendSD2,(-1)*SD1->D1_TOTAL,0,0,0})
				ElseIf nPosPer == 2
					AADD(aMovto,{SD1->D1_FILIAL,StrZero(Month(SD1->D1_EMISSAO),2)+"/"+StrZero(Year(SD1->D1_EMISSAO),4),_cVendSD2,0,(-1)*SD1->D1_TOTAL,0,0})
				ElseIf nPosPer == 3
					AADD(aMovto,{SD1->D1_FILIAL,StrZero(Month(SD1->D1_EMISSAO),2)+"/"+StrZero(Year(SD1->D1_EMISSAO),4),_cVendSD2,0,0,(-1)*SD1->D1_TOTAL,0})
				ElseIf nPosPer == 4
					AADD(aMovto,{SD1->D1_FILIAL,StrZero(Month(SD1->D1_EMISSAO),2)+"/"+StrZero(Year(SD1->D1_EMISSAO),4),_cVendSD2,0,0,0,(-1)*SD1->D1_TOTAL})
				EndIf
			EndIf
			
			dbSelectArea("SD1")
			dbSkip()
			
		End
		
		For _nX := 1 To Len(aMovto)
			DbSelectArea("TRB")
			If DbSeek(aMovto[_nX,1]+aMovto[_nX,2]+aMovto[_nX,3])
				RecLock("TRB",.F.)
				TRB->TRB_REAL1		:=	TRB->TRB_REAL1 + Round(aMovto[_nX][4],aTam[2])
				TRB->TRB_REAL2		:=	TRB->TRB_REAL2 + Round(aMovto[_nX][5],aTam[2])
				TRB->TRB_REAL3		:=	TRB->TRB_REAL3 + Round(aMovto[_nX][6],aTam[2])
				TRB->TRB_REAL4		:=	TRB->TRB_REAL4 + Round(aMovto[_nX][7],aTam[2])
				MsUnlock()
			EndIf
		Next _nX
		
		//Apaga arquivo de indice
		Ferase(cIndex+OrdBagExt())
		
	EndIf
	
ElseIf mv_par07 == 2
	
	cOrdem   := "TRB_FILIAL+RIGHT(TRB_MESANO,4)+TRB->TRB_VENDED"
	cIndex	:= CriaTrab(NIL,.F.)
	IndRegua("TRB",cIndex,cOrdem,,,OemToAnsi(STR0019))	//"Aguarde... Reunindo Informacoes..."
	
	DbSelectArea("PE5")
	DbSetOrder(1)
	DbSeek(mv_par03+"01/"+mv_par08,.T.)
	While !PE5->(Eof()) .And. PE5->PE5_FILIAL <= mv_par04
		
		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Filtra Parametros                                                   Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		If	(Right(PE5->PE5_MESANO,4) # mv_par08)		//Filtra periodo
			DbSelectArea("PE5")
			DbSkip()
			Loop
		EndIf
		
		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//ЁEste Loop e necessario para fazer a somatoria das horas de todos os  Ё
		//Ёvendedores para serem usadas no calculo das metas de cada vendedor.  Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		aHoras		:= {0,0,0,0,0,0,0,0,0,0,0,0}
		DbSelectArea("PE6")
		DbSetOrder(1)
		DbSeek(PE5->PE5_FILIAL+PE5->PE5_MESANO)
		While !PE6->(Eof()) .And. PE6->PE6_FILIAL == PE5->PE5_FILIAL ;
			.And. PE6->PE6_MESANO == PE5->PE5_MESANO
			
			nHoras := KodaMin(PE6->PE6_HORAS1) + KodaMin(PE6->PE6_HORAS2) + KodaMin(PE6->PE6_HORAS3) + KodaMin(PE6->PE6_HORAS4)
			aHoras[Val(Left(PE6->PE6_MESANO,2))] := aHoras[Val(Left(PE6->PE6_MESANO,2))] + nHoras
			
			DbSelectArea("PE6")
			DbSkip()
		End
		
		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//ЁAbaixo faco os calculos das metas com base no valor total calculado  Ё
		//Ёanteriormente.																		   Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		DbSelectArea("PE6")
		DbSetOrder(1)
		DbSeek(PE5->PE5_FILIAL+PE5->PE5_MESANO)
		While !PE6->(Eof()) .And. PE6->PE6_FILIAL == PE5->PE5_FILIAL ;
			.And. PE6->PE6_MESANO == PE5->PE5_MESANO
			
			//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Filtra Parametros                                                   Ё
			//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			If	(PE6->PE6_CODIGO < mv_par05 .OR. PE6->PE6_CODIGO > mv_par06)		//Filtra vendedor
				DbSelectArea("PE6")
				DbSkip()
				Loop
			EndIf
			
			DbSelectArea("SA3")
			DbSetOrder(1)
			DbSeek(xFilial("SA3")+PE6->PE6_CODIGO)
			
			nHoras 		:= KodaMin(PE6->PE6_HORAS1) + KodaMin(PE6->PE6_HORAS2) + KodaMin(PE6->PE6_HORAS3) + KodaMin(PE6->PE6_HORAS4)
			_nMinimo		:= PE5->PE5_MIN1 + PE5->PE5_MIN2 + PE5->PE5_MIN3 + PE5->PE5_MIN4
			_nObjetivo	:= PE5->PE5_OBJ1 + PE5->PE5_OBJ2 + PE5->PE5_OBJ3 + PE5->PE5_OBJ4
			
			DbSelectArea("TRB")
			If DbSeek(PE6->PE6_FILIAL+Right(PE6->PE6_MESANO,4)+PE6->PE6_CODIGO)
				RecLock("TRB",.F.)
			Else
				RecLock("TRB",.T.)
			EndIf
			TRB->TRB_FILIAL	:=	PE6->PE6_FILIAL
			TRB->TRB_MESANO	:=	Right(PE6->PE6_MESANO,4)
			TRB->TRB_VENDED	:=	PE6->PE6_CODIGO
			TRB->TRB_NOMVEN	:=	SA3->A3_NOME
			&("TRB->TRB_MIN"+Alltrim(Str(Val(Left(PE6->PE6_MESANO,2))))) :=	nHoras * _nMinimo / aHoras[Val(Left(PE6->PE6_MESANO,2))]
			&("TRB->TRB_OBJ"+Alltrim(Str(Val(Left(PE6->PE6_MESANO,2))))) :=	nHoras * _nObjetivo / aHoras[Val(Left(PE6->PE6_MESANO,2))]
			MsUnlock()
			
			DbSelectArea("PE6")
			DbSkip()
		End
		
		DbSelectArea("PE5")
		DbSkip()
	End
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//ЁMonta array com o realizado no periodo.				  Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If	TRB->(RecCount())	>	0
		
		aMovto := {}
		dbSelectArea("SD2")
		dbSetOrder(5) // FILIAL + EMISSAO
		ProcRegua(RecCount())
		dbGoTop()
		dbSeek(mv_par03+DTOS(CtoD("01"+"/"+mv_par08)),.T.)
		
		While	!SD2->(Eof()) .and. SD2->D2_FILIAL <= mv_par04
			
			IncProc()
			
			//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Filtra Parametros                                                   Ё
			//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			If (StrZero(Year(SD2->D2_EMISSAO),4) # mv_par08) .Or. ;
				(SD2->D2_VEND1 < mv_par05 .OR. SD2->D2_VEND1 > mv_par06)
				SD2->(dbSkip())
				Loop
			Endif
			
			//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Tira todo movimento de devolucao do SF2                             Ё
			//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			If SD2->D2_TIPO == "D"
				SD2->(dbSkip())
				Loop
			Endif
			
			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Monta array com o total de vendas para ser calculado   		Ё
			//Ё quanto foi realizado por cada vendedor.						 	Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			nPosMovto := Ascan(aMovto,{ |x| x[1]+x[2]+x[3] == SD2->D2_FILIAL+StrZero(Month(SD2->D2_EMISSAO),2)+SD2->D2_VEND1})
			If nPosMovto > 0
				aMovto[nPosMovto][4] := aMovto[nPosMovto][4] + SD2->D2_TOTAL
			Else
				AADD(aMovto,{SD2->D2_FILIAL,StrZero(Month(SD2->D2_EMISSAO),2),SD2->D2_VEND1,SD2->D2_TOTAL,StrZero(Year(SD2->D2_EMISSAO),4)})
			EndIf
			
			dbSelectArea("SD2")
			dbSkip()
			
		End
		
		aTam:=TamSX3("D2_TOTAL")
		For _nX := 1 To Len(aMovto)
			DbSelectArea("TRB")
			If DbSeek(aMovto[_nX,1]+aMovto[_nX,5]+aMovto[_nX,3])
				RecLock("TRB",.F.)
				&("TRB->TRB_REAL"+Alltrim(Str(Val(aMovto[_nX,2])))) := Round(aMovto[_nX][4],aTam[2])
				MsUnlock()
			EndIf
		Next _nX
		
		////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
		// Incluido tratamento da devolucao, buscando do sd1
		////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
		aMovto := {}
		dbSelectArea("SD1")
		dbSetOrder(3) // FILIAL + EMISSAO
		ProcRegua(RecCount())
		dbGoTop()
		dbSeek(mv_par03+DTOS(CtoD("01"+"/"+mv_par08)),.T.)
		
		While	!SD1->(Eof()) .and. SD1->D1_FILIAL <= mv_par04
			
			IncProc()
			
			//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Filtra Parametros                                                   Ё
			//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			If (StrZero(Year(SD1->D1_EMISSAO),4) # mv_par08) .Or. ;
				(SD1->D1_TIPO <> "D")
				SD1->(dbSkip())
				Loop
			Endif
			
			_cNFORI   := SD1->D1_NFORI
			_cSERIORI := SD1->D1_SERIORI
			_cITEMORI := SD1->D1_ITEMORI
			
			DbSelectArea("SD2")
//			DbSetOrder(12)
			DbOrderNickName("KEXSD24")
			If DbSeek(SD1->D1_FILIAL + _cSeriOri + _cNfOri + _cItemOri)
				_cVendSD2 := SD2->D2_VEND1
			Else
				_cVendSD2 := CriaVar("D2_VEND1")
			Endif
			
			//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Filtra Parametros                                                   Ё
			//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			DbSelectArea("SD1")
			If _cVendSD2 < mv_par05 .Or. _cVendSD2 > mv_par06
				dbSelectArea("SD1")
				dbSkip()
				Loop
			EndIf
			
			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Monta array com o total de vendas para ser calculado   		Ё
			//Ё quanto foi realizado por cada vendedor.						 	Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			nPosMovto := Ascan(aMovto,{ |x| x[1]+x[2]+x[3] == SD1->D1_FILIAL+StrZero(Month(SD1->D1_EMISSAO),2)+_cVendSD2})
			If nPosMovto > 0
				aMovto[nPosMovto][4] := aMovto[nPosMovto][4] - SD1->D1_TOTAL
			Else
				AADD(aMovto,{SD1->D1_FILIAL,StrZero(Month(SD1->D1_EMISSAO),2),_cVendSD2,(-1)*SD1->D1_TOTAL,StrZero(Year(SD1->D1_EMISSAO),4)})
			EndIf
			
			dbSelectArea("SD1")
			dbSkip()
			
		End
		
		aTam:=TamSX3("D2_TOTAL")
		For _nX := 1 To Len(aMovto)
			DbSelectArea("TRB")
			If DbSeek(aMovto[_nX,1]+aMovto[_nX,5]+aMovto[_nX,3])
				RecLock("TRB",.F.)
				&("TRB->TRB_REAL"+Alltrim(Str(Val(aMovto[_nX,2])))) := &("TRB->TRB_REAL"+Alltrim(Str(Val(aMovto[_nX,2])))) + Round(aMovto[_nX][4],aTam[2])
				MsUnlock()
			EndIf
		Next _nX
		
		//Apaga arquivo de indice
		Ferase(cIndex+OrdBagExt())
		
	EndIf
	
EndIf

Return
/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠иммммммммммяммммммммммкмммммммяммммммммммммммммммммкммммммяммммммммммммм╩╠╠
╠╠╨Programa  ЁRunReport ╨ Autor Ё Ronaldo Ricardo    ╨ Data Ё  27/02/02   ╨╠╠
╠╠лммммммммммьммммммммммймммммммоммммммммммммммммммммйммммммоммммммммммммм╧╠╠
╠╠╨Descricao Ё Funcao emissao do relatorio.				   					  ╨╠╠
╠╠хммммммммммомммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╪╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Static Function RunReport()

//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Declaracao de Variaveis Locais                                      Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Local cCabec1     := ""
Local cCabec2     := ""
Local ctitulo  	:= OemToAnsi(STR0020)	//"Resumo de Metas por Vendedor"
Local	cOrdem		:= ""
Private nMinimo	:= 0
Private nObjetiva	:= 0
Private nReal		:= 0
Private nAcum1		:= 0,nAcum2		:= 0,nAcum3		:= 0,nAcum4		:= 0
Private nAcum5		:= 0,nAcum6		:= 0,nAcum7		:= 0,nAcum8		:= 0
Private nAcum9		:= 0,nAcum10	:= 0,nAcum11	:= 0,nAcum12	:= 0

//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Verifica Cabecalhos, de Acordo com a Quebra Selecionada             Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If mv_par07 == 1
	cTitulo := cTitulo + " - " + STR0015		//"Mensal"
Else
	cTitulo := cTitulo + " - " + STR0016		//"Anual"
EndIf

//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Define Ordem do Relatorio conforme a Selecao                        Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If aReturn[8]=1
	cOrdem   := "TRB_FILIAL+TRB_MESANO+TRB->TRB_VENDED"
ElseIf aReturn[8]=2
	cOrdem   := "TRB_MESANO+TRB_FILIAL+TRB->TRB_VENDED"
Else
	cOrdem   := "TRB_FILIAL+TRB_MESANO+TRB->TRB_VENDED"
EndIf

//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Cria Indice, de Acordo com a Ordem Acima Escolhida                  Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cIndex	:= CriaTrab(NIL,.F.)
IndRegua("TRB",cIndex,cOrdem,,,OemToAnsi(STR0019))	//"Aguarde... Reunindo Informacoes..."

//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Inicia Matriz para Acumular os Totais                               Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды

dbSelectArea("TRB")
SetRegua(RecCount())
dbGoTop()

If	RecCount()	==	0
	MsgInfo(OemToAnsi(STR0021))	//"Nao existem Dados para os Parametros Selecionados. Verifique."
	SET DEVICE TO SCREEN
	
	TRB->(DbCloseArea())	// Fecha Arquivo de Trabalho
	Ferase(cIndex+OrdBagExt())
	Ferase(cArqTRB)
	
	Return
Endif

//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Inicia Processo de Impressao                                        Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
While !EOF()
	
	IncRegua()
	
	If lAbortPrint
		@nLin,00 PSAY OemToAnsi(STR0022)	//"*** CANCELADO PELO OPERADOR ***"
		Exit
	Endif
	
	If nLin > 55
		Cabec(cTitulo,cCabec1,cCabec2,NomeProg,Tamanho,nTipo)
		nLin := pRow() + 2		//8
	Endif
	
	If mv_par07 == 1
		
		@ nlin,000	PSAY STR0023 + TRB_FILIAL		//"Numero da Loja : "
		@ nlin,080	PSAY STR0024 + TRB_MESANO		//"Periodo : "
		nlin++
		@ nlin,000	PSAY STR0025 + TRB_VENDED + " - " + TRB_NOMVEN		//"Vendedor : "
		nlin++
		nlin++
		@ nlin,000	PSAY STR0026	//"Semana"
		@ nlin,024	PSAY STR0027	//"1a. Semana"
		@ nlin,pCol()+5	PSAY STR0028	//"2a. Semana"
		@ nlin,pCol()+5	PSAY STR0029	//"3a. Semana"
		@ nlin,pCol()+5	PSAY STR0030	//"4a. Semana"
		@ nlin,pCol()+5	PSAY STR0031	//"Acumulado"
	ElseIf mv_par07 == 2
		@ nlin,000	PSAY STR0023 + TRB_FILIAL		//"Numero da Loja : "
		@ nlin,080	PSAY STR0032 + TRB_MESANO		//"Ano : "
		nlin++
		@ nlin,000	PSAY STR0025 + TRB_VENDED + " - " + TRB_NOMVEN		//"Vendedor : "
		nlin++
		nlin++
		@ nlin,000	PSAY STR0033	//"Mes"
  		@ nlin,024	PSAY STR0034	//"Janeiro   "
		@ nlin,pCol()+5	PSAY STR0035	//"Fevereiro "
		@ nlin,pCol()+5	PSAY STR0036	//"Marco     "
		@ nlin,pCol()+5	PSAY STR0037	//"Abril     "
		@ nlin,pCol()+5	PSAY STR0038	//"Maio      "
		@ nlin,pCol()+5	PSAY STR0039	//"Junho     "
		@ nlin,pCol()+5	PSAY STR0040	//"Julho     "
		@ nlin,pCol()+5	PSAY STR0041	//"Agosto    "
		@ nlin,pCol()+5	PSAY STR0042	//"Setembro  "
		@ nlin,pCol()+5	PSAY STR0043	//"Outubro   "
		@ nlin,pCol()+5	PSAY STR0044	//"Novembro  "
		@ nlin,pCol()+5	PSAY STR0045	//"Dezembro  "
		@ nlin,pCol()+5	PSAY STR0031	//"Acumulado "		
	EndIf
	nlin++
	@ nlin,000	PSAY STR0046	//"Meta Minima"
	@ nlin,020	PSAY TRB->TRB_MIN1 Picture PesqPict("SD2","D2_TOTAL")
	@ nlin,pCol()+1	PSAY TRB->TRB_MIN2 Picture PesqPict("SD2","D2_TOTAL")
	@ nlin,pCol()+1	PSAY TRB->TRB_MIN3 Picture PesqPict("SD2","D2_TOTAL")
	@ nlin,pCol()+1	PSAY TRB->TRB_MIN4 Picture PesqPict("SD2","D2_TOTAL")
	nMinimo := TRB->TRB_MIN1 + TRB->TRB_MIN2 + TRB->TRB_MIN3 + TRB->TRB_MIN4
	If mv_par07 == 2
		@ nlin,pCol()+1	PSAY TRB->TRB_MIN5 Picture PesqPict("SD2","D2_TOTAL")
		@ nlin,pCol()+1	PSAY TRB->TRB_MIN6 Picture PesqPict("SD2","D2_TOTAL")
		@ nlin,pCol()+1	PSAY TRB->TRB_MIN7 Picture PesqPict("SD2","D2_TOTAL")
		@ nlin,pCol()+1	PSAY TRB->TRB_MIN8 Picture PesqPict("SD2","D2_TOTAL")
		@ nlin,pCol()+1	PSAY TRB->TRB_MIN9 Picture PesqPict("SD2","D2_TOTAL")
		@ nlin,pCol()+1	PSAY TRB->TRB_MIN10 Picture PesqPict("SD2","D2_TOTAL")
		@ nlin,pCol()+1	PSAY TRB->TRB_MIN11 Picture PesqPict("SD2","D2_TOTAL")
		@ nlin,pCol()+1	PSAY TRB->TRB_MIN12 Picture PesqPict("SD2","D2_TOTAL")
		nMinimo := nMinimo + TRB->TRB_MIN5 + TRB->TRB_MIN6 + TRB->TRB_MIN7 + TRB->TRB_MIN8	+;
		TRB->TRB_MIN9 + TRB->TRB_MIN10 + TRB->TRB_MIN11 + TRB->TRB_MIN12
	EndIf
	@ nlin,pCol()+1	PSAY nMinimo Picture PesqPict("SD2","D2_TOTAL")
	nlin++
	@ nlin,000	PSAY STR0047	//"Meta Objetivo"
	@ nlin,020	PSAY TRB->TRB_OBJ1 Picture PesqPict("SD2","D2_TOTAL")
	@ nlin,pCol()+1	PSAY TRB->TRB_OBJ2 Picture PesqPict("SD2","D2_TOTAL")
	@ nlin,pCol()+1	PSAY TRB->TRB_OBJ3 Picture PesqPict("SD2","D2_TOTAL")
	@ nlin,pCol()+1	PSAY TRB->TRB_OBJ4 Picture PesqPict("SD2","D2_TOTAL")
	nObjetiva := TRB->TRB_OBJ1 + TRB->TRB_OBJ2 + TRB->TRB_OBJ3 + TRB->TRB_OBJ4
	If mv_par07 == 2
		@ nlin,pCol()+1	PSAY TRB->TRB_OBJ5 Picture PesqPict("SD2","D2_TOTAL")
		@ nlin,pCol()+1	PSAY TRB->TRB_OBJ6 Picture PesqPict("SD2","D2_TOTAL")
		@ nlin,pCol()+1	PSAY TRB->TRB_OBJ7 Picture PesqPict("SD2","D2_TOTAL")
		@ nlin,pCol()+1	PSAY TRB->TRB_OBJ8 Picture PesqPict("SD2","D2_TOTAL")
		@ nlin,pCol()+1	PSAY TRB->TRB_OBJ9 Picture PesqPict("SD2","D2_TOTAL")
		@ nlin,pCol()+1	PSAY TRB->TRB_OBJ10 Picture PesqPict("SD2","D2_TOTAL")
		@ nlin,pCol()+1	PSAY TRB->TRB_OBJ11 Picture PesqPict("SD2","D2_TOTAL")
		@ nlin,pCol()+1	PSAY TRB->TRB_OBJ12 Picture PesqPict("SD2","D2_TOTAL")
		nObjetiva := nObjetiva + TRB->TRB_OBJ5 + TRB->TRB_OBJ6 + TRB->TRB_OBJ7 + TRB->TRB_OBJ8	 + ;
		TRB->TRB_OBJ9 + TRB->TRB_OBJ10 + TRB->TRB_OBJ11 + TRB->TRB_OBJ12
	EndIf
	@ nlin,pCol()+1	PSAY nObjetiva Picture PesqPict("SD2","D2_TOTAL")
	nlin++
	@ nlin,000	PSAY STR0048	//"Realizado"
	@ nlin,020	PSAY TRB->TRB_REAL1 Picture PesqPict("SD2","D2_TOTAL")
	@ nlin,pCol()+1	PSAY TRB->TRB_REAL2 Picture PesqPict("SD2","D2_TOTAL")
	@ nlin,pCol()+1	PSAY TRB->TRB_REAL3 Picture PesqPict("SD2","D2_TOTAL")
	@ nlin,pCol()+1	PSAY TRB->TRB_REAL4 Picture PesqPict("SD2","D2_TOTAL")
	nReal := TRB->TRB_REAL1 + TRB->TRB_REAL2 + TRB->TRB_REAL3 + TRB->TRB_REAL4
	If mv_par07 == 2
		@ nlin,pCol()+1	PSAY TRB->TRB_REAL5 Picture PesqPict("SD2","D2_TOTAL")
		@ nlin,pCol()+1	PSAY TRB->TRB_REAL6 Picture PesqPict("SD2","D2_TOTAL")
		@ nlin,pCol()+1	PSAY TRB->TRB_REAL7 Picture PesqPict("SD2","D2_TOTAL")
		@ nlin,pCol()+1	PSAY TRB->TRB_REAL8 Picture PesqPict("SD2","D2_TOTAL")
		@ nlin,pCol()+1	PSAY TRB->TRB_REAL9 Picture PesqPict("SD2","D2_TOTAL")
		@ nlin,pCol()+1	PSAY TRB->TRB_REAL10 Picture PesqPict("SD2","D2_TOTAL")
		@ nlin,pCol()+1	PSAY TRB->TRB_REAL11 Picture PesqPict("SD2","D2_TOTAL")
		@ nlin,pCol()+1	PSAY TRB->TRB_REAL12 Picture PesqPict("SD2","D2_TOTAL")
		nReal := nReal + TRB->TRB_REAL5 + TRB->TRB_REAL6 + TRB->TRB_REAL7 + TRB->TRB_REAL8 + ;
		TRB->TRB_REAL9 + TRB->TRB_REAL10 + TRB->TRB_REAL11 + TRB->TRB_REAL12
	EndIf
	@ nlin,pCol()+1	PSAY nReal Picture PesqPict("SD2","D2_TOTAL")
	nlin++
	@ nlin,000	PSAY STR0049	//"Real. Acima/Abaixo"
	@ nlin,020	PSAY TRB->TRB_REAL1-TRB->TRB_OBJ1 Picture PesqPict("SD2","D2_TOTAL")
	@ nlin,pCol()+1	PSAY TRB->TRB_REAL2-TRB->TRB_OBJ2 Picture PesqPict("SD2","D2_TOTAL")
	@ nlin,pCol()+1	PSAY TRB->TRB_REAL3-TRB->TRB_OBJ3 Picture PesqPict("SD2","D2_TOTAL")
	@ nlin,pCol()+1	PSAY TRB->TRB_REAL4-TRB->TRB_OBJ4 Picture PesqPict("SD2","D2_TOTAL")
	If mv_par07 == 2
		@ nlin,pCol()+1	PSAY TRB->TRB_REAL5-TRB->TRB_OBJ5 Picture PesqPict("SD2","D2_TOTAL")
		@ nlin,pCol()+1	PSAY TRB->TRB_REAL6-TRB->TRB_OBJ6 Picture PesqPict("SD2","D2_TOTAL")
		@ nlin,pCol()+1	PSAY TRB->TRB_REAL7-TRB->TRB_OBJ7 Picture PesqPict("SD2","D2_TOTAL")
		@ nlin,pCol()+1	PSAY TRB->TRB_REAL8-TRB->TRB_OBJ8 Picture PesqPict("SD2","D2_TOTAL")
		@ nlin,pCol()+1	PSAY TRB->TRB_REAL9-TRB->TRB_OBJ9 Picture PesqPict("SD2","D2_TOTAL")
		@ nlin,pCol()+1	PSAY TRB->TRB_REAL10-TRB->TRB_OBJ10 Picture PesqPict("SD2","D2_TOTAL")
		@ nlin,pCol()+1	PSAY TRB->TRB_REAL11-TRB->TRB_OBJ11 Picture PesqPict("SD2","D2_TOTAL")
		@ nlin,pCol()+1	PSAY TRB->TRB_REAL12-TRB->TRB_OBJ12 Picture PesqPict("SD2","D2_TOTAL")
	EndIf
	@ nlin,pCol()+1	PSAY nReal-nObjetiva Picture PesqPict("SD2","D2_TOTAL")
	nlin++
	@ nlin,000	PSAY STR0050	//"Acum. Acima/Abaixo"
	nAcum1 := TRB->TRB_REAL1-TRB->TRB_OBJ1
	nAcum2 := nAcum1 + TRB->TRB_REAL2-TRB->TRB_OBJ2
	nAcum3 := nAcum2 + TRB->TRB_REAL3-TRB->TRB_OBJ3
	nAcum4 := nAcum3 + TRB->TRB_REAL4-TRB->TRB_OBJ4
	@ nlin,020	PSAY nAcum1 Picture PesqPict("SD2","D2_TOTAL")
	@ nlin,pCol()+1	PSAY nAcum2 Picture PesqPict("SD2","D2_TOTAL")
	@ nlin,pCol()+1	PSAY nAcum3 Picture PesqPict("SD2","D2_TOTAL")
	@ nlin,pCol()+1	PSAY nAcum4 Picture PesqPict("SD2","D2_TOTAL")
	If mv_par07 == 2
		nAcum5 := nAcum4 + TRB->TRB_REAL5-TRB->TRB_OBJ5
		nAcum6 := nAcum5 + TRB->TRB_REAL6-TRB->TRB_OBJ6
		nAcum7 := nAcum6 + TRB->TRB_REAL7-TRB->TRB_OBJ7
		nAcum8 := nAcum7 + TRB->TRB_REAL8-TRB->TRB_OBJ8
		nAcum9 := nAcum8 + TRB->TRB_REAL9-TRB->TRB_OBJ9
		nAcum10 := nAcum9 + TRB->TRB_REAL10-TRB->TRB_OBJ10
		nAcum11 := nAcum10 + TRB->TRB_REAL11-TRB->TRB_OBJ11
		nAcum12 := nAcum11 + TRB->TRB_REAL12-TRB->TRB_OBJ12
		@ nlin,pCol()+1	PSAY nAcum5 Picture PesqPict("SD2","D2_TOTAL")
		@ nlin,pCol()+1	PSAY nAcum6 Picture PesqPict("SD2","D2_TOTAL")
		@ nlin,pCol()+1	PSAY nAcum7 Picture PesqPict("SD2","D2_TOTAL")
		@ nlin,pCol()+1	PSAY nAcum8 Picture PesqPict("SD2","D2_TOTAL")
		@ nlin,pCol()+1	PSAY nAcum9 Picture PesqPict("SD2","D2_TOTAL")
		@ nlin,pCol()+1	PSAY nAcum10 Picture PesqPict("SD2","D2_TOTAL")
		@ nlin,pCol()+1	PSAY nAcum11 Picture PesqPict("SD2","D2_TOTAL")
		@ nlin,pCol()+1	PSAY nAcum12 Picture PesqPict("SD2","D2_TOTAL")
	EndIf
	@ nlin,pCol()+1	PSAY nReal-nObjetiva Picture PesqPict("SD2","D2_TOTAL")
	nlin++
	nlin++
	nlin++
	@ nlin,000	PSAY Replicate("-",220)
	nlin++
	nlin++
	nlin++
	
	DbSelectArea("TRB")
	dbSkip()
	
End

SET DEVICE TO SCREEN

//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Se impressao em disco, chama o gerenciador de impressao...          Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If aReturn[5]==1
	dbCommitAll()
	SET PRINTER TO
	OurSpool(wnrel)
Endif

TRB->(DbCloseArea())	// Fecha Arquivo de Trabalho
Ferase(cIndex+OrdBagExt())
Ferase(cArqTRB)

MS_FLUSH()

Return