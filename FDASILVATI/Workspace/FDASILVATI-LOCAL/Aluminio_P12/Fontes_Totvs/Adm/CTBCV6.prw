#include "protheus.ch"
#include "CTBCV6.CH"

// 17/08/2009 -- Filial com mais de 2 caracteres

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CTBCV6    ºAutor  ³Marcos S. Lobo      º Data ³  08/24/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Atualizacao de dicionarios e criação da tabela CV6          º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function CTBCV6()

cArqEmp := "SigaMat.Emp"
nModulo		:= 44
__cInterNet := Nil
PRIVATE cMessage
PRIVATE aArqUpd	 := {}
PRIVATE aREOPEN	 := {}
PRIVATE oMainWnd

#IFDEF TOP
	TCInternal(5,'*OFF') //-- Desliga Refresh no Lock do Top
#ENDIF

Set Dele On

OpenSm0()
DbGoTop()

If Aviso(STR0001,STR0002+CHR(13)+CHR(10)+STR0003,{STR0004,STR0005})==1
	lEmpenho	:= .F.
	lAtuMnu		:= .F.

	DEFINE WINDOW oMainWnd FROM 0, 0 TO 1, 1 TITLE STR0006 //"Efetuando Atualizacao do Dicionario - CV6"

	ACTIVATE WINDOW oMainWnd ON INIT (OpenSm0Excl(),lHistorico 	:= MsgYesNo(STR0007+CHR(13)+CHR(10)+STR0008),If(lHistorico,(Processa({|lEnd| UpdProc(@lEnd)},STR0009,STR0010,.F.) , oMainWnd:End()),oMainWnd:End()))//"Sistema em modo exclusivo - Ok !"#" Continuar com a atualizacao do Dicionario ? "#"Aguarde, processando preparacao dos arquivos"
EndIf																		

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³Proc      ³ Autor ³Edson Maricate         ³ Data ³19/02/02  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao dos arquivos           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Implantacao PMS                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function UpdProc(lEnd)
Local cTexto   := ''
Local cFile    :=""
Local cMask    := STR0011+"(*.TXT) |*.txt|"
Local cCodigo  := "DM"
Local nRecno   := 0
Local nX       :=0
Local cX2Path 	:= ""
Local cX2Arq	:= ""
Local cX2Modo	:= ""
Local nCp		:= 1
Local nCol
Local cLstOrd	:= "99"
Local aSM0 		:= AdmAbreSM0()
Local nContFil := 0

ProcRegua(1)
IncProc(STR0012) ///"Verificando integridade dos dicionarios...."

For nContFil := 1 to Len(aSM0)
	RpcSetType(2)
	RpcSetEnv(aSM0[nContFil][SM0_GRPEMP], aSM0[nContFil][SM0_CODFIL])

	RpcClearEnv()
	OpenSm0Excl()
Next nContFil
IncProc(STR0012)///"Verificando integridade dos dicionarios...."


ProcRegua(Len(aSM0))

For nContFil := 1 to Len(aSM0)
	RpcSetType(2)
	RpcSetEnv(aSM0[nContFil][SM0_GRPEMP], aSM0[nContFil][SM0_CODFIL])

	IncProc(STR0013+aSM0[nContFil][SM0_GRPEMP])///"Atualizando dicionarios... Empresa: "

	dbSelectArea("SIX")
	dbSetOrder(1)
	If !dbSeek("CV6",.F.)
		RecLock("SIX",.T.)
		Field->INDICE		:= "CV6"
		Field->ORDEM		:= "1"
		Field->CHAVE		:= "CV6_FILIAL+CV6_EXERC+DTOS(CV6_DATA)+CV6_LOTE+CV6_SBLOTE+CV6_DOC+CV6_LINHA+CV6_TPSALD+CV6_EMPORI+CV6_FILORI+CV6_MOEDLC"
		Field->DESCRICAO	:= "Ano + Data + Lote + SubLote + Documento + Linha + Tipo Saldo + Empresa e Filial Orig. + Moeda"
		Field->DESCSPA		:= "Ano + Fecha + Lote + SubLote + Doc + Linea + Tipo Saldo + Empresa e Sucurs Orig + Moneda "
		Field->DESCENG		:= "Year + Date + Lot Number + Sublot + Doc + Row + Balance Type + Orig Company + Branch + Currency"
		Field->PROPRI		:= "S"
		Field->SHOWPESQ		:= "S"
		SIX->(MsUnlock())
	EndIf
	
	dbSelectArea("SX2")
	dbSetOrder(1)
	dbSeek("CT2",.T.)
	cX2Path := SX2->X2_PATH
	cX2Arq	:= SUBSTR(SX2->X2_ARQUIVO,4,Len(SX2->X2_ARQUIVO))
	cX2Modo	:= SX2->X2_MODO
	
	If !dbSeek("CV6",.F.)
		RecLock("SX2",.T.)
		Field->X2_CHAVE		:= "CV6"
		Field->X2_PATH		:= cX2Path
		Field->X2_ARQUIVO	:= "CV6"+cX2Arq
		Field->X2_NOME		:= "Backup Lancamentos Contabeis"
		Field->X2_NOMESPA	:= "Backup Asientos Contables"
		Field->X2_NOMEENG	:= "Accounting Entries Backup"
		Field->X2_MODO		:= cX2Modo
		Field->X2_PYME		:= "S"
		SX2->(MsUnlock())
	EndIf	
	
	aCpsCT2 := {}
	aCpsSX3 := {}
	aRegSX3	:= {}
	dbSelectArea("SX3")
	aCpsSX3 := dbStruct()
	dbSetOrder(1)
	dbGoTop()
	If !dbSeek("CV6",.F.) .AND. dbSeek("CT2",.F.)
		/// COPIA A ESTRUTURA DA TABELA CT2 p/ ARRAY
		While SX3->(!Eof()) .and. SX3->X3_ARQUIVO == "CT2"
			aRegSX3	:= {}
			For nCp := 1 to Len(aCpsSX3)
				aAdd(aRegSX3,&("SX3->"+aCpsSX3[nCp][1]))
			Next		
			aAdd(aCpsCT2,aRegSX3)	
			SX3->(dbSkip())
		EndDo

		// GUARDA A ORDEM DO ULTIMO CAMPO
		SX3->(dbSkip(-1))
		cLstOrd := SOMA1(SX3->X3_ORDEM)
		
		/// ADICIONA O CV6_EXERC NO ARRAY DA ESTRUTURA
		SX3->(dbSetOrder(2))
		SX3->(dbSeek("CT2_DOC",.T.))
		aRegSX3	:= {}
		For nCp := 1 to Len(aCpsSX3)
			If aCpsSx3[nCp][1] == "X3_CAMPO"
				aAdd(aRegSX3,"CV6_EXERC")
			ElseIf aCpsSx3[nCp][1] == "X3_TIPO"
				aAdd(aRegSX3,"C")
			ElseIf aCpsSx3[nCp][1] == "X3_TAMANHO"
				aAdd(aRegSX3,4)
			ElseIf aCpsSx3[nCp][1] == "X3_ORDEM"
				aAdd(aRegSX3,cLstOrd)			
			ElseIf aCpsSx3[nCp][1] $ "X3_TITULO/X3_TITSPA/X3_TITENG/X3_DESCRIC/X3_DESCSPA/X3_DESCENG"
				aAdd(aRegSX3,"Exerc.")
			Else
				aAdd(aRegSX3,&("SX3->"+aCpsSX3[nCp][1]))			
			EndIf
		Next
		aAdd(aCpsCT2,aRegSX3)	
		SX3->(dbSetOrder(1))
		
		/// GRAVA OS CAMPOS DA TABELA CV6 NO SX3
		For nCp := 1 TO Len(aCpsCT2)
			If Len(aCpsCT2[nCp]) > 0		
				RecLock("SX3",.T.)
				For nCol := 1 to Len(aCpsCT2[nCp])
					If  !(alltrim(aCpsSX3[nCol][1]) $ "X3_VALID/X3_VLDUSER/X3_RELACAO/X3_INIBRW/X3_WHEN/X3_F3")
						If aCpsSX3[nCol][1] == "X3_ARQUIVO"
							&("Field->"+aCpsSX3[nCol][1]) := "CV6"
						ElseIf aCpsSX3[nCol][1] == "X3_CAMPO"
							&("Field->"+aCpsSX3[nCol][1]) := "CV6"+Substr(aCpsCT2[nCp][nCol],4,7)
						Else
							&("Field->"+aCpsSX3[nCol][1]) := aCpsCT2[nCp][nCol]
						EndIf			
					EndIf
				Next
				SX3->(MsUnlock())
			EndIf
		Next
		dbSelectArea("CV6")
	EndIf
		
	RpcClearEnv()
	OpenSm0Excl()
Next nContFil                       

RpcSetEnv(aSM0[1][SM0_GRPEMP], aSM0[1][SM0_CODFIL],,,,, { "CV6"/*AE1*/ })

MsgInfo(STR0013)

Return(.T.)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³AdmAbreSM0³ Autor ³ Orizio                ³ Data ³ 22/01/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Retorna um array com as informacoes das filias das empresas ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function AdmAbreSM0()
Local aArea			:= SM0->( GetArea() )
Local aAux			:= {}
Local aRetSM0		:= {}
Local lFWLoadSM0	:= FindFunction( "FWLoadSM0" )
Local lFWCodFilSM0 	:= FindFunction( "FWCodFil" )

If lFWLoadSM0
	aRetSM0	:= FWLoadSM0()
Else
	DbSelectArea( "SM0" )
	SM0->( DbGoTop() )
	While SM0->( !Eof() )
		aAux := { 	SM0->M0_CODIGO,;
					IIf( lFWCodFilSM0, FWGETCODFILIAL, SM0->M0_CODFIL ),;
					"",;
					"",;
					"",;
					SM0->M0_NOME,;
					SM0->M0_FILIAL }

		aAdd( aRetSM0, aClone( aAux ) )
		SM0->( DbSkip() )
	End
EndIf

RestArea( aArea )
Return aRetSM0
