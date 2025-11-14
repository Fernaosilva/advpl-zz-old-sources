#INCLUDE "RWMAKE.ch"
#INCLUDE "KEXR730.ch"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ KEXR730  º Autor ³ Ronaldo Ricardo    º Data ³  27/02/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Relatorio de Metas por Loja.                          	  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºAlteracao ³ 											                          º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Especifico Kodak                                           º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function KEXR730()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aRegs          := {}
Local cDesc1         := OemToAnsi(STR0001)	//"Este Programa emitira um relatorio das Metas por Loja."
Local cDesc2         := OemToAnsi(STR0002)	//"de acordo com parametros dados pelo usuario."
Local cDesc3         := ""
Local cPict          := ""
Local titulo         := OemToAnsi(STR0003)	//"Metas por Loja"

Private aArea		   :=	 GetArea()		//	Armazena o Alias Ativo
Private lEnd         := .F.
Private lAbortPrint  := .F.
Private tamanho      := "G"
Private nomeprog     := "KEXR730"
Private nTipo        := 15
Private aOrdem       := {STR0004,STR0005}	//"Filial/Data"	###   "Data/Filial"
Private aReturn      := {STR0006, 1, STR0007, 1, 2, 1, "", 1}		//"Zebrado"  ###  "Administracao"
Private nLastKey     := 0
Private cPerg        := "KEXR73"
Private wnrel        := "KEXR730"
Private cString 		:= "SD2"
Private m_pag        := 01
Private nLin         := 220
Private cArqTrb, cIndex

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica as Perguntas Selecionadas                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AADD(aRegs,{cPerg,"01",STR0008,STR0008,STR0008,"MV_CH1","C",07,0,0,"G","KChecaMes()","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"02",STR0009,STR0009,STR0009,"MV_CH2","C",07,0,0,"G","(mv_par02>=mv_par01).And.KChecaMes()","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"03",STR0010,STR0010,STR0010,"MV_CH3","C",02,0,0,"G","","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"04",STR0011,STR0011,STR0011,"MV_CH4","C",02,0,0,"G","(mv_par04>=mv_par03)","mv_par04","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"05",STR0014,STR0014,STR0014,"MV_CH5","N",01,0,0,"C","","mv_par05",STR0015,STR0015,STR0015,"","",STR0016,STR0016,STR0016,"","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"06",STR0017,STR0017,STR0017,"MV_CH6","C",04,0,0,"G","","mv_par06","","","","","","","","","","","","","","","","","","","","","","","","","",""})

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³mv_par01        - Periodo  de        ?³
//³mv_par02        - Periodo  ate       ?³
//³mv_par03        - Filial   de        ?³
//³mv_par04        - Filial   ate       ?³
//³mv_par05        - Tipo			       ?³
//³mv_par06        - Ano			       ?³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

ValidPerg(aRegs,cPerg)

Pergunte(cPerg,.F.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta a interface padrao com o usuario...                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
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

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Processamento: TRBK730 monta janela com a regua de processamento. 	  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Processa({|| TRBK730() },OemToAnsi(STR0018))	//"Criando Arquivo Temporario... Aguarde..."

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Processamento. RunReport monta janela com a regua de processamento.  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
RptStatus({|| RunReport() },Titulo)

RestArea(aArea)	// Retorna o Alias Ativo

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ TRBK730  º Autor ³ Ronaldo Ricardo    º Data ³  27/02/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Funcao para criar o arquivo temporario.						  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function TRBK730()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de Variaveis Locais                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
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
Local _cNFORI  
Local _cSERIORI
Local _cITEMORI

Private aPeriodo := KPerMeta()	//funcao para montar tabela com os dias das 4 semanas

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria Arquivo Temporario                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aTam:=TamSX3("D2_FILIAL");		AADD(aCampos,{"TRB_FILIAL"		,"C",aTam[1],aTam[2]}) // Filial
If mv_par05 == 1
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

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta tabela com as metas minima e objetiva.				  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If mv_par05 == 1
	
	DbSelectArea("PE5")
	DbSetOrder(1)
	DbSeek(mv_par03+mv_par01,.T.)
	While !PE5->(Eof()) .And. PE5->PE5_FILIAL <= mv_par04
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Filtra Parametros                                                   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If	(PE5->PE5_MESANO < mv_par01 .OR. PE5->PE5_MESANO > mv_par02)		//Filtra periodo
			DbSelectArea("PE5")
			DbSkip()
			Loop
		EndIf

			If RecLock("TRB",.T.)
				TRB->TRB_FILIAL	:=	PE5->PE5_FILIAL
				TRB->TRB_MESANO	:=	PE5->PE5_MESANO
				TRB->TRB_MIN1		:=	PE5->PE5_MIN1
				TRB->TRB_OBJ1		:=	PE5->PE5_OBJ1
				TRB->TRB_MIN2		:=	PE5->PE5_MIN2
				TRB->TRB_OBJ2		:=	PE5->PE5_OBJ2
				TRB->TRB_MIN3		:=	PE5->PE5_MIN3
				TRB->TRB_OBJ3		:=	PE5->PE5_OBJ3
				TRB->TRB_MIN4		:=	PE5->PE5_MIN4
				TRB->TRB_OBJ4		:=	PE5->PE5_OBJ4
				MsUnlock()
			Endif

		DbSelectArea("PE5")
		DbSkip()
	End
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Monta array com o realizado no periodo.				  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If	TRB->(RecCount())	>	0
		
		aMovto := {}
		dbSelectArea("SD2")
		dbSetOrder(5) // FILIAL + EMISSAO
		ProcRegua(RecCount())
		dbGoTop()
		dbSeek(mv_par03+DTOS(CtoD("01"+"/"+mv_par01)),.T.)
		
		While	!SD2->(Eof()) .and. SD2->D2_FILIAL <= mv_par04
			
			IncProc()
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Filtra Parametros                                                   ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If (StrZero(Month(SD2->D2_EMISSAO),2) < Left(mv_par01,2) .OR. StrZero(Month(SD2->D2_EMISSAO),2) > Left(mv_par02,2))	.OR.;
				(StrZero(Year(SD2->D2_EMISSAO),4) < Right(mv_par01,4) .OR. StrZero(Year(SD2->D2_EMISSAO),4) > Right(mv_par02,4))	
				SD2->(dbSkip())
				Loop
			Endif
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Tira todo movimento de devolucao do SF2                             ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If SD2->D2_TIPO == "D"
				SD2->(dbSkip())
				Loop
			Endif
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Busca em qual semana a venda foi efetuada.			  			³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			nPosPer := Ascan(aPeriodo,{ |x| StrZero(Day(SD2->D2_EMISSAO),2) $ x[2] })
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Monta array com o total de vendas para ser calculado   		³
			//³ quanto foi realizado por cada loja.							 	³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			nPosMovto := Ascan(aMovto,{ |x| x[1]+x[2] == SD2->D2_FILIAL+StrZero(Month(SD2->D2_EMISSAO),2)+"/"+StrZero(Year(SD2->D2_EMISSAO),4)})
			If nPosMovto > 0
				aMovto[nPosMovto][nPosPer+3] := aMovto[nPosMovto][nPosPer+3] + SD2->D2_TOTAL
			Else
				If nPosPer == 1
					AADD(aMovto,{SD2->D2_FILIAL,StrZero(Month(SD2->D2_EMISSAO),2)+"/"+StrZero(Year(SD2->D2_EMISSAO),4),"",SD2->D2_TOTAL,0,0,0})
				ElseIf nPosPer == 2
					AADD(aMovto,{SD2->D2_FILIAL,StrZero(Month(SD2->D2_EMISSAO),2)+"/"+StrZero(Year(SD2->D2_EMISSAO),4),"",0,SD2->D2_TOTAL,0,0})
				ElseIf nPosPer == 3
					AADD(aMovto,{SD2->D2_FILIAL,StrZero(Month(SD2->D2_EMISSAO),2)+"/"+StrZero(Year(SD2->D2_EMISSAO),4),"",0,0,SD2->D2_TOTAL,0})
				ElseIf nPosPer == 4
					AADD(aMovto,{SD2->D2_FILIAL,StrZero(Month(SD2->D2_EMISSAO),2)+"/"+StrZero(Year(SD2->D2_EMISSAO),4),"",0,0,0,SD2->D2_TOTAL})
				EndIf
			EndIf
			
			dbSelectArea("SD2")
			dbSkip()
			
		End
		
		aTam:=TamSX3("D2_TOTAL")
		cOrdem   := "TRB_FILIAL+TRB_MESANO"
		cIndex	:= CriaTrab(NIL,.F.)
		IndRegua("TRB",cIndex,cOrdem,,,OemToAnsi(STR0019))	//"Aguarde... Reunindo Informacoes..."
		
		For _nX := 1 To Len(aMovto)
			DbSelectArea("TRB")
			If DbSeek(aMovto[_nX,1]+aMovto[_nX,2])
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
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Filtra Parametros                                                   ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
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
//				_cVendSD2 := SD2->D2_VEND1

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Busca em qual semana a venda foi efetuada.			  			³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			nPosPer := Ascan(aPeriodo,{ |x| StrZero(Day(SD1->D1_EMISSAO),2) $ x[2] })
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Monta array com o total de vendas para ser calculado   		³
			//³ quanto foi realizado por cada loja.							 	³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			nPosMovto := Ascan(aMovto,{ |x| x[1]+x[2] == SD1->D1_FILIAL+StrZero(Month(SD1->D1_EMISSAO),2)+"/"+StrZero(Year(SD1->D1_EMISSAO),4)})
			If nPosMovto > 0
				aMovto[nPosMovto][nPosPer+3] := aMovto[nPosMovto][nPosPer+3] - SD1->D1_TOTAL
			Else
				If nPosPer == 1
					AADD(aMovto,{SD1->D1_FILIAL,StrZero(Month(SD1->D1_EMISSAO),2)+"/"+StrZero(Year(SD1->D1_EMISSAO),4),"",(-1)*SD1->D1_TOTAL,0,0,0})
				ElseIf nPosPer == 2
					AADD(aMovto,{SD1->D1_FILIAL,StrZero(Month(SD1->D1_EMISSAO),2)+"/"+StrZero(Year(SD1->D1_EMISSAO),4),"",0,(-1)*SD1->D1_TOTAL,0,0})
				ElseIf nPosPer == 3
					AADD(aMovto,{SD1->D1_FILIAL,StrZero(Month(SD1->D1_EMISSAO),2)+"/"+StrZero(Year(SD1->D1_EMISSAO),4),"",0,0,(-1)*SD1->D1_TOTAL,0})
				ElseIf nPosPer == 4
					AADD(aMovto,{SD1->D1_FILIAL,StrZero(Month(SD1->D1_EMISSAO),2)+"/"+StrZero(Year(SD1->D1_EMISSAO),4),"",0,0,0,(-1)*SD1->D1_TOTAL})
				EndIf
			EndIf
		EndIf
			
			dbSelectArea("SD1")
			dbSkip()
			
		End
				
		For _nX := 1 To Len(aMovto)
			DbSelectArea("TRB")
			If DbSeek(aMovto[_nX,1]+aMovto[_nX,2])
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
	
ElseIf mv_par05 == 2
	
	cOrdem   := "TRB_FILIAL+RIGHT(TRB_MESANO,4)"
	cIndex	:= CriaTrab(NIL,.F.)
	IndRegua("TRB",cIndex,cOrdem,,,OemToAnsi(STR0019))	//"Aguarde... Reunindo Informacoes..."
	
	DbSelectArea("PE5")
	DbSetOrder(1)
	DbSeek(mv_par03+"01/"+mv_par06,.T.)
	While !PE5->(Eof()) .And. PE5->PE5_FILIAL <= mv_par04
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Filtra Parametros                                                   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If	(Right(PE5->PE5_MESANO,4) # mv_par06)		//Filtra periodo
			DbSelectArea("PE5")
			DbSkip()
			Loop
		EndIf
		
			_nMinimo		:= PE5->PE5_MIN1 + PE5->PE5_MIN2 + PE5->PE5_MIN3 + PE5->PE5_MIN4
			_nObjetivo	:= PE5->PE5_OBJ1 + PE5->PE5_OBJ2 + PE5->PE5_OBJ3 + PE5->PE5_OBJ4
			
			DbSelectArea("TRB")
			If DbSeek(PE5->PE5_FILIAL+Right(PE5->PE5_MESANO,4))
				RecLock("TRB",.F.)
			Else
				RecLock("TRB",.T.)
			EndIf
			TRB->TRB_FILIAL	:=	PE5->PE5_FILIAL
			TRB->TRB_MESANO	:=	Right(PE5->PE5_MESANO,4)
			&("TRB->TRB_MIN"+Alltrim(Str(Val(Left(PE5->PE5_MESANO,2))))) :=	_nMinimo
			&("TRB->TRB_OBJ"+Alltrim(Str(Val(Left(PE5->PE5_MESANO,2))))) :=	_nObjetivo
			MsUnlock()

		DbSelectArea("PE5")
		DbSkip()
	End
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Monta array com o realizado no periodo.				  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If	TRB->(RecCount())	>	0
		
		aMovto := {}
		dbSelectArea("SD2")
		dbSetOrder(5) // FILIAL + EMISSAO
		ProcRegua(RecCount())
		dbGoTop()
		dbSeek(mv_par03+DTOS(CtoD("01"+"/"+mv_par06)),.T.)
		
		While	!SD2->(Eof()) .and. SD2->D2_FILIAL <= mv_par04
			
			IncProc()
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Filtra Parametros                                                   ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If (StrZero(Year(SD2->D2_EMISSAO),4) # mv_par06) 
				SD2->(dbSkip())
				Loop
			Endif
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Tira todo movimento de devolucao do SF2                             ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If SD2->D2_TIPO == "D"
				SD2->(dbSkip())
				Loop
			Endif
						
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Monta array com o total de vendas para ser calculado   		³
			//³ quanto foi realizado por cada loja.							 	³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			nPosMovto := Ascan(aMovto,{ |x| x[1]+x[2] == SD2->D2_FILIAL+StrZero(Month(SD2->D2_EMISSAO),2)})
			If nPosMovto > 0
				aMovto[nPosMovto][4] := aMovto[nPosMovto][4] + SD2->D2_TOTAL
			Else
				AADD(aMovto,{SD2->D2_FILIAL,StrZero(Month(SD2->D2_EMISSAO),2),"",SD2->D2_TOTAL,StrZero(Year(SD2->D2_EMISSAO),4)})
			EndIf
			
			dbSelectArea("SD2")
			dbSkip()
			
		End
		
		aTam:=TamSX3("D2_TOTAL")
		For _nX := 1 To Len(aMovto)
			DbSelectArea("TRB")
			If DbSeek(aMovto[_nX,1]+aMovto[_nX,5])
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
		dbSeek(mv_par03+DTOS(CtoD("01"+"/"+mv_par06)),.T.)
		
		While	!SD1->(Eof()) .and. SD1->D1_FILIAL <= mv_par04
			
			IncProc()
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Filtra Parametros                                                   ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If (StrZero(Year(SD1->D1_EMISSAO),4) # mv_par06) .Or. ;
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
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Monta array com o total de vendas para ser calculado   		³
			//³ quanto foi realizado por cada Loja.							 	³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			nPosMovto := Ascan(aMovto,{ |x| x[1]+x[2] == SD1->D1_FILIAL+StrZero(Month(SD1->D1_EMISSAO),2)})
			If nPosMovto > 0
				aMovto[nPosMovto][4] := aMovto[nPosMovto][4] - SD1->D1_TOTAL
			Else
				AADD(aMovto,{SD1->D1_FILIAL,StrZero(Month(SD1->D1_EMISSAO),2),"",(-1)*SD1->D1_TOTAL,StrZero(Year(SD1->D1_EMISSAO),4)})
			EndIf
			
			EndIf
			
			dbSelectArea("SD1")
			dbSkip()
			
		End
		
		aTam:=TamSX3("D2_TOTAL")
		For _nX := 1 To Len(aMovto)
			DbSelectArea("TRB")
			If DbSeek(aMovto[_nX,1]+aMovto[_nX,5])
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
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³RunReport º Autor ³ Ronaldo Ricardo    º Data ³  27/02/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Funcao emissao do relatorio.				   					  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function RunReport()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de Variaveis Locais                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local cCabec1     := ""
Local cCabec2     := ""
Local ctitulo  	:= OemToAnsi(STR0020)	//"Resumo de Metas por Loja"
Local	cOrdem		:= ""
Private nMinimo	:= 0
Private nObjetiva	:= 0
Private nReal		:= 0
Private nAcum1		:= 0,nAcum2		:= 0,nAcum3		:= 0,nAcum4		:= 0
Private nAcum5		:= 0,nAcum6		:= 0,nAcum7		:= 0,nAcum8		:= 0
Private nAcum9		:= 0,nAcum10	:= 0,nAcum11	:= 0,nAcum12	:= 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica Cabecalhos, de Acordo com a Quebra Selecionada             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If mv_par05 == 1
	cTitulo := cTitulo + " - " + STR0015		//"Mensal"
Else
	cTitulo := cTitulo + " - " + STR0016		//"Anual"
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Ordem do Relatorio conforme a Selecao                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If aReturn[8]=1
	cOrdem   := "TRB_FILIAL+TRB_MESANO"
ElseIf aReturn[8]=2
	cOrdem   := "TRB_MESANO+TRB_FILIAL"
Else
	cOrdem   := "TRB_FILIAL+TRB_MESANO"
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria Indice, de Acordo com a Ordem Acima Escolhida                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cIndex	:= CriaTrab(NIL,.F.)
IndRegua("TRB",cIndex,cOrdem,,,OemToAnsi(STR0019))	//"Aguarde... Reunindo Informacoes..."

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicia Matriz para Acumular os Totais                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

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

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicia Processo de Impressao                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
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
	
	If mv_par05 == 1
		
		@ nlin,000	PSAY STR0023 + TRB_FILIAL		//"Numero da Loja : "
		@ nlin,080	PSAY STR0024 + TRB_MESANO		//"Periodo : "
		nlin++
//		@ nlin,000	PSAY STR0025 + TRB_VENDED + " - " + TRB_NOMVEN		//"Vendedor : "
		nlin++
		nlin++
		@ nlin,000	PSAY STR0026	//"Semana"
		@ nlin,024	PSAY STR0027	//"1a. Semana"
		@ nlin,pCol()+5	PSAY STR0028	//"2a. Semana"
		@ nlin,pCol()+5	PSAY STR0029	//"3a. Semana"
		@ nlin,pCol()+5	PSAY STR0030	//"4a. Semana"
		@ nlin,pCol()+5	PSAY STR0031	//"Acumulado"
	ElseIf mv_par05 == 2
		@ nlin,000	PSAY STR0023 + TRB_FILIAL		//"Numero da Loja : "
		@ nlin,080	PSAY STR0032 + TRB_MESANO		//"Ano : "
		nlin++
//		@ nlin,000	PSAY STR0025 + TRB_VENDED + " - " + TRB_NOMVEN		//"Vendedor : "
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
	If mv_par05 == 2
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
	If mv_par05 == 2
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
	If mv_par05 == 2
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
	If mv_par05 == 2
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
	If mv_par05 == 2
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

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se impressao em disco, chama o gerenciador de impressao...          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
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