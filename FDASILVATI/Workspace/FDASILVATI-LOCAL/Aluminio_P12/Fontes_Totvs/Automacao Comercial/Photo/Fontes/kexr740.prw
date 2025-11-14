#INCLUDE "RWMAKE.ch"
#INCLUDE "KEXR740.ch"
/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠иммммммммммяммммммммммкмммммммяммммммммммммммммммммкммммммяммммммммммммм╩╠╠
╠╠╨Programa  Ё KEXR740  ╨ Autor Ё Ronaldo Ricardo    ╨ Data Ё  27/02/02   ╨╠╠
╠╠лммммммммммьммммммммммймммммммоммммммммммммммммммммйммммммоммммммммммммм╧╠╠
╠╠╨Descricao Ё Relatorio de Metas por Loja/Vendedor.                      ╨╠╠
╠╠лммммммммммьмммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╧╠╠
╠╠╨Alteracao Ё 											                          ╨╠╠
╠╠╨          Ё                                                            ╨╠╠
╠╠лммммммммммьмммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╧╠╠
╠╠╨Uso       Ё Especifico Kodak                                           ╨╠╠
╠╠хммммммммммомммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╪╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function KEXR740()

//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Declaracao de Variaveis                                             Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Local aRegs          := {}
Local cDesc1         := OemToAnsi(STR0001)	//"Este Programa emitira um relatorio das Metas por Loja/Vendedor."
Local cDesc2         := OemToAnsi(STR0002)	//"de acordo com parametros dados pelo usuario."
Local cDesc3         := ""
Local cPict          := ""
Local titulo         := OemToAnsi(STR0003)	//"Metas por Loja/Vendedor"

Private aArea		   :=	 GetArea()		//	Armazena o Alias Ativo
Private lEnd         := .F.
Private lAbortPrint  := .F.
Private tamanho      := "G"
Private nomeprog     := "KEXR740"
Private nTipo        := 15
Private aOrdem       := {STR0004,STR0005}	//"Data/Filial/Vendedor"	###   "Data/Vendedor/Filial"
Private aReturn      := {STR0006, 1, STR0007, 1, 2, 1, "", 1}		//"Zebrado"  ###  "Administracao"
Private nLastKey     := 0
Private cPerg        := "KEXR74"
Private wnrel        := "KEXR740"
Private cString 		:= "SD2"
Private m_pag        := 01
Private nLin         := 220
Private cArqTrb, cIndex

//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Verifica as Perguntas Selecionadas                                  Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
AADD(aRegs,{cPerg,"01",STR0008,STR0008,STR0008,"MV_CH1","C",07,0,0,"G","KChecaMes()","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"02",STR0009,STR0009,STR0009,"MV_CH2","C",07,0,0,"G","(mv_par02>=mv_par01).And.KChecaMes()","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","",""})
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
//Ё Processamento: TRBK740 monta janela com a regua de processamento. 	  Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Processa({|| TRBK740() },OemToAnsi(STR0018))	//"Criando Arquivo Temporario... Aguarde..."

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
╠╠╨Programa  Ё TRBK740  ╨ Autor Ё Ronaldo Ricardo    ╨ Data Ё  27/02/02   ╨╠╠
╠╠лммммммммммьммммммммммймммммммоммммммммммммммммммммйммммммоммммммммммммм╧╠╠
╠╠╨Descricao Ё Funcao para criar o arquivo temporario.						  ╨╠╠
╠╠хммммммммммомммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╪╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Static Function TRBK740()

//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Declaracao de Variaveis Locais                                      Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Local aCampos 		:= {}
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
aTam:=TamSX3("A3_NREDUZ");		AADD(aCampos,{"TRB_NOMVEN"	   ,"C",aTam[1],aTam[2]}) // Nome do Vendedor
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
	
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//ЁMonta array com o realizado no periodo.				  Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддды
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
		
		DbSelectArea("SA3")
		DbSetOrder(1)
		DbSeek(xFilial("SA3")+SD2->D2_VEND1)
		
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
				AADD(aMovto,{SD2->D2_FILIAL,StrZero(Month(SD2->D2_EMISSAO),2)+"/"+StrZero(Year(SD2->D2_EMISSAO),4),SD2->D2_VEND1,SD2->D2_TOTAL,0,0,0,SA3->A3_NREDUZ})
			ElseIf nPosPer == 2
				AADD(aMovto,{SD2->D2_FILIAL,StrZero(Month(SD2->D2_EMISSAO),2)+"/"+StrZero(Year(SD2->D2_EMISSAO),4),SD2->D2_VEND1,0,SD2->D2_TOTAL,0,0,SA3->A3_NREDUZ})
			ElseIf nPosPer == 3
				AADD(aMovto,{SD2->D2_FILIAL,StrZero(Month(SD2->D2_EMISSAO),2)+"/"+StrZero(Year(SD2->D2_EMISSAO),4),SD2->D2_VEND1,0,0,SD2->D2_TOTAL,0,SA3->A3_NREDUZ})
			ElseIf nPosPer == 4
				AADD(aMovto,{SD2->D2_FILIAL,StrZero(Month(SD2->D2_EMISSAO),2)+"/"+StrZero(Year(SD2->D2_EMISSAO),4),SD2->D2_VEND1,0,0,0,SD2->D2_TOTAL,SA3->A3_NREDUZ})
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
		RecLock("TRB",.T.)
		TRB->TRB_FILIAL	:=	aMovto[_nX][1]
		TRB->TRB_MESANO	:=	aMovto[_nX][2]
		TRB->TRB_VENDED	:=	aMovto[_nX][3]
		TRB->TRB_NOMVEN	:=	aMovto[_nX][8]
		TRB->TRB_REAL1		:=	Round(aMovto[_nX][4],aTam[2])
		TRB->TRB_REAL2		:=	Round(aMovto[_nX][5],aTam[2])
		TRB->TRB_REAL3		:=	Round(aMovto[_nX][6],aTam[2])
		TRB->TRB_REAL4		:=	Round(aMovto[_nX][7],aTam[2])
		MsUnlock()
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
//		DbSetOrder(12)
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
	
ElseIf mv_par07 == 2
	
	cOrdem   := "TRB_FILIAL+RIGHT(TRB_MESANO,4)+TRB->TRB_VENDED"
	cIndex	:= CriaTrab(NIL,.F.)
	IndRegua("TRB",cIndex,cOrdem,,,OemToAnsi(STR0019))	//"Aguarde... Reunindo Informacoes..."
	
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//ЁMonta array com o realizado no periodo.				  Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддды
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
		If (StrZero(Year(SD2->D2_EMISSAO),4) # mv_par08) .Or.;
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
		
		DbSelectArea("SA3")
		DbSetOrder(1)
		DbSeek(xFilial("SA3")+SD2->D2_VEND1)
		
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Monta array com o total de vendas para ser calculado   		Ё
		//Ё quanto foi realizado por cada vendedor.						 	Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		nPosMovto := Ascan(aMovto,{ |x| x[1]+x[2]+x[3] == SD2->D2_FILIAL+StrZero(Month(SD2->D2_EMISSAO),2)+SD2->D2_VEND1})
		If nPosMovto > 0
			aMovto[nPosMovto][4] := aMovto[nPosMovto][4] + SD2->D2_TOTAL
		Else
			AADD(aMovto,{SD2->D2_FILIAL,StrZero(Month(SD2->D2_EMISSAO),2),SD2->D2_VEND1,SD2->D2_TOTAL,StrZero(Year(SD2->D2_EMISSAO),4),SA3->A3_NREDUZ})
		EndIf
		
		dbSelectArea("SD2")
		dbSkip()
		
	End
	
	aTam:=TamSX3("D2_TOTAL")
	For _nX := 1 To Len(aMovto)
		DbSelectArea("TRB")
		If DbSeek(aMovto[_nX,1]+aMovto[_nX,5]+aMovto[_nX,3])
			RecLock("TRB",.F.)		
		Else	
			RecLock("TRB",.T.)
		EndIf	
		TRB->TRB_FILIAL	:=	aMovto[_nX,1]
		TRB->TRB_MESANO	:=	aMovto[_nX,5]
		TRB->TRB_VENDED	:=	aMovto[_nX,3]
		TRB->TRB_NOMVEN	:=	aMovto[_nX,6]
		&("TRB->TRB_REAL"+Alltrim(Str(Val(aMovto[_nX,2])))) := Round(aMovto[_nX][4],aTam[2])
		MsUnlock()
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
//		DbSetOrder(12)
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

Private nReal		:= 0
Private _cAtual   := ""
Private _cFilial  := ""
Private lMonta 	:= .T.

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

//зддддддддддддддддддддддддддддд©
//Ё Inicia Variaveis de quebra  Ё
//юддддддддддддддддддддддддддддды
_cAtual  := TRB->TRB_MESANO
_cFilial := TRB->TRB_FILIAL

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

	If lMonta	//variavel que controla impressao do cabecalho por periodo
		If mv_par07 == 1
			@ nlin,000	PSAY STR0023 + TRB_FILIAL		//"Numero da Loja : "
			@ nlin,080	PSAY STR0024 + TRB_MESANO		//"Periodo : "
			nlin++
			nlin++
			@ nlin,000	PSAY STR0026	//"Semana"
			@ nlin,029	PSAY STR0027	//"1a. Semana"
			@ nlin,pCol()+5	PSAY STR0028	//"2a. Semana"
			@ nlin,pCol()+5	PSAY STR0029	//"3a. Semana"
			@ nlin,pCol()+5	PSAY STR0030	//"4a. Semana"
			@ nlin,pCol()+5	PSAY STR0031	//"Acumulado"
		ElseIf mv_par07 == 2
			@ nlin,000	PSAY STR0023 + TRB_FILIAL		//"Numero da Loja : "
			@ nlin,080	PSAY STR0032 + mv_par08		//"Ano : "
			nlin++
			nlin++
			@ nlin,000	PSAY STR0033	//"Mes"
			@ nlin,029	PSAY STR0034	//"Janeiro   "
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
	EndIf
	
	@ nlin,000	PSAY TRB->TRB_VENDED + " - " + TRB->TRB_NOMVEN		//STR0048	//"Realizado"
	@ nlin,025	PSAY TRB->TRB_REAL1 Picture PesqPict("SD2","D2_TOTAL")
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
	
	lMonta := .F.
	
	DbSelectArea("TRB")
	dbSkip()

	//здддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Verifica quebra do cabecalho do relatorio  Ё
	//юдддддддддддддддддддддддддддддддддддддддддддды	
	If TRB->TRB_MESANO # _cAtual .Or. TRB->TRB_FILIAL # _cFilial
		nlin++
		nlin++
		nlin++
		@ nlin,000	PSAY Replicate("-",220)
		nlin++
		nlin++
		nlin++
		_cAtual  := TRB->TRB_MESANO
		_cFilial := TRB->TRB_FILIAL
		lMonta := .T.
	EndIf
	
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