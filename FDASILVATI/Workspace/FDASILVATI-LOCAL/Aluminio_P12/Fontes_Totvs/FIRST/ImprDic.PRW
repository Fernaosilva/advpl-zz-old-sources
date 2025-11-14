#INCLUDE "PROTHEUS.CH"
#INCLUDE "SDIC.CH"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³ ImprDic  ³ Autor ³ Daniel A.M. Moreira   ³ Data ³16.09.2009	³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Impressão do dicionário de dados.                          	³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                            	³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                     	³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                   	³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ImprDic()

Local cTitulo  := "Impressao do Dicionário de Dados"
Local cNomeProg:= "IMPRDIC"
Local cPerg    := "IMPDIC"
Local Tamanho  := "G"
Local nTamanho := 220
Local aPerg    := {}

Private cTabParam,lImprInd,lImprFld,lImprTab,wnRel

Aadd(aPerg,{cPerg,"01","Imp. Indíces            ?","","","mv_ch01","N",1,0,1,"C"," ","mv_par01","Sim","","","","","Não","","","","","","","","","","","","","","","","","","",""})
Aadd(aPerg,{cPerg,"02","Imp. Campos             ?","","","mv_ch02","N",1,0,1,"C"," ","mv_par02","Sim","","","","","Não","","","","","","","","","","","","","","","","","","",""})
Aadd(aPerg,{cPerg,"03","Imp. Tabelas            ?","","","mv_ch03","N",1,0,1,"C"," ","mv_par03","Sim","","","","","Não","","","","","","","","","","","","","","","","","","",""})
Aadd(aPerg,{cPerg,"04","Tab. Específica         ?","","","mv_ch04","C",3,0,0,"G"," ","mv_par04","","","","","","","","","","","","","","","","","","","","","","","","",""})

CreateSX1(aPerg)

Pergunte(cPerg,.F.)

SetPrint("IMPRDIC",cTitulo,cPerg,nTamanho,.F.,.T.)

lImprInd  := (Mv_Par01 == 1)
lImprFld  := (Mv_Par02 == 1)
lImprTab  := (Mv_Par03 == 1)
lQuebra   := .T.
cTabParam := Mv_Par04

SetDefault()

RptStatus({|lEnd| FImprDic(@lEnd,cTitulo,wnRel,Tamanho,cNomeProg,nTamanho)},cTitulo)

EndPrint()

Return



Static Function FImprDic(lEnd,cTitulo,wnRel,Tamanho,cNomeProg,nTamanho)
***************************************************************************
*Imprime dicionário
****

Local aDicBra := SMALLBRA()
Local nXi     := 0
Local lLoop   := !Empty(cTabParam)

Private nLin  := 80

SetRegua(Len(aDicBra))

For nxI := 1 To Len(aDicBra)

   IncRegua()			 
	   
	   If lLoop .And. Upper(aDicBra[nxI,1]) <> Upper(cTabParam)
	   		Loop
	   EndIf

	   FImprCab(cNomeProg,cTitulo,Tamanho,nTamanho)
	   	 
	   If lEnd
	 	  @PROW()+1,001 PSAY "CANCELADO PELO OPERADOR"
		  Exit
	   Endif
	
		@ nLin,000 PSay __PrtThinLine()
		nLin++
	If lImprTab		
		@ nLin,001 PSAY OemToAnsi("Tabela")+": "+aDicBra[nxI,1]
		nLin++                                 
	EndIf		
		@ nLin,001 PSAY OemToAnsi("Descrição")+": "+aDicBra[nxI,2]
		nLin++
		@ nLin,000 PSay __PrtThinLine()
		nLin++
	
		If lImprInd
			FImprInd(aDicBra[nxI,1],aDicBra[nxI][3],cNomeProg,cTitulo,Tamanho,nTamanho)
		EndIf
		If lImprFld
			FImprCpo(aDicBra[nxI,1],cNomeProg,cTitulo,Tamanho,nTamanho)
		EndIf
		If lQuebra
			nLin := 80
		EndIf	

Next

Return



Static Function FImprInd(cTabela,aSIX,cNomeProg,cTitulo,Tamanho,nTamanho)
**************************************************************************
*Imprime Indices
****

Local cContInd := "0"
Local nxJ	   := 0
Local cCabecInd := "Ordem  Chave                                                                         Descrição"

FImprCab(cNomeProg,cTitulo,Tamanho,nTamanho)

@ nLin,001 PSAY OemToAnsi(cCabecInd)
nLin++
@ nLin,000 PSay __PrtThinLine()
nLin++

For nxJ := 1 To Len(aSIX)

	If nLin > 50
		FImprCab(cNomeProg,cTitulo,Tamanho,nTamanho)
		
		@ nLin,001 PSAY OemToAnsi(cCabecInd)
		nLin++
		@ nLin,000 PSay __PrtThinLine()
		nLin++
	EndIf

	cContInd  := Soma1(cContInd,Len(cContInd))
	@ nLin,001 PSAY StrZero(Val(cContInd),3)
	@ nLin,008 PSAY Left(aSIX[nxJ,2],80)
	@ nLin,086 PSAY Left(aSIX[nxJ,3],80)
	nLin++
Next

@ nLin,000 PSay __PrtThinLine()
nLin++

Return



Static Function FImprCpo(cTabela,cNomeProg,cTitulo,Tamanho,nTamanho)
**************************************************************************
*Imprime Campos
****

Local aCpoSX3 := FieldList(cTabela)
Local cCabecCpo := "Campo      Tipo  Tamanho  Decimal  Título                Descrição                                 Máscara                           Obrigatório Usado "
                 // 1234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789
                 // 1		 10        20        30        40        50        60        70        80        90        100       110       120
Local nxI := 0

FImprCab(cNomeProg,cTitulo,Tamanho,nTamanho)

@ nLin,001 PSAY OemToAnsi(cCabecCpo)
nLin++
@ nLin,000 PSay __PrtThinLine()
nLin++

For nxI := 1 To Len(aCpoSX3)
    
	//Nao imprime os nao usados com execeção do campo de filial
	If (!aCpoSX3[nxI,19] .And. !"_FILIAL" $ UPPER(aCpoSX3[nxI,01]))
		Loop	
	EndIf

	If nLin > 50
		FImprCab(cNomeProg,cTitulo,Tamanho,nTamanho)
		
		@ nLin,001 PSAY OemToAnsi(cCabecCpo)
		nLin++
		@ nLin,000 PSay __PrtThinLine()
		nLin++
   EndIf
   
	@ nLin,001 PSAY aCpoSX3[nxI,01]
	@ nLin,012 PSAY aCpoSX3[nxI,02]
	@ nLin,018 PSAY aCpoSX3[nxI,03]
	@ nLin,027 PSAY aCpoSX3[nxI,04]
	@ nLin,036 PSAY aCpoSX3[nxI,05]
	@ nLin,058 PSAY If(Len(aCpoSX3[nxI,06,01])==0," ",SubStr(AllTrim(aCpoSX3[nxI,06,01]),1,41))
	@ nLin,100 PSAY If(Len(aCpoSX3[nxI,07])==0," ",aCpoSX3[nxI,07])
	@ nLin,136 PSAY Iif(aCpoSX3[nxI,08],"S","N")
	@ nLin,148 PSAY Iif(aCpoSX3[nxI,19],"S","N")
	nLin++	
Next
@ nLin,000 PSay __PrtThinLine()
nLin++

Return



Static Function FImprCab(cNomeProg,cTitulo,Tamanho,nTamanho)
*******************************************************************************************
*Imprime o Cabeçalho
***

If nLin > 50
	nLin := Cabec(cTitulo,"","",cNomeProg,nTamanho)+1
EndIf     
                               
Return Nil