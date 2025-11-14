#Include 'Protheus.ch'
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³TMS11R195 ³Autor  ³ Alex Amaral         ³Data  ³ 18.junho.15³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Atualizacao das Tabelas /DTC                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³BOPS      ³ 																    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SigaTMS                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function TMS11R195()     

Local aRet       := {{},{},{},{},{},{},{}}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ ESTRUTURA DO ARRAY aRET:                                             ³
//ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
//³ aRet[01] - Array com os dados SX2                                    ³
//³ aRet[02] - Array com os dados SIX                                    ³
//³ aRet[03] - Array com os dados SX3                                    ³
//³ aRet[04] - Array com os dados SX5                                    ³
//³ aRet[05] - Array com os dados SX7                                    ³
//³ aRet[06] - Array com os dados SXA                                    ³
//³ aRet[07] - Array com os dados SXB                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ     

TMS11R195Des()

aRet[3] := TMS195SX3()

Return( aRet )
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³TMS11R195Des ³Autor  ³ Alex Amaral       ³Data  ³ 18.junho.15³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna a Descricao do Update                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function TMS11R195Des()
	Local aRet := {}
	Local nOrdem
	Local nOrdemRecIss
	Local lExec := .F.	
	
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ ESTRUTURA DO ARRAY aRET:                                             ³
	//ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
	//³ aRet[01] - (C) Nome da Function                                      ³
	//³ aRet[02] - (C) Descritivo do Update                                  ³
	//³ aRet[03] - (L) Situacao para determinar se o Update ja foi executado ³
	//³ aRet[04] - (C) Numero do Chamado / Numero do BOPS                    ³
	//³ aRet[05] - (C) Boletim tecnico publicado no FTP (Nome do Arquivo)    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	//-- Verifica se o campo DTC_FILDPC está após o campo DTC_RECISS em relação a ordem
	SX3->(DbSetOrder(2))
	If SX3->(MsSeek("DTC_RECISS"))
		nOrdemRecIss := Val(RetAsc(SX3->X3_ORDEM, 3, .F.)) - 1
	EndIf
	
	If SX3->(MsSeek("DTC_FILDPC"))
		nOrdem  := Val(RetAsc(SX3->X3_ORDEM, 3, .F.))
		If nOrdem >= nOrdemRecIss
			lExec := .T.
		EndIf
	EndIf
	
	AAdd( aRet, 'TMS11R195')
	AAdd( aRet, 'Atualização da Ordem do SX3 da DTC')
	AAdd( aRet, lExec)
	AAdd( aRet, 'TRTTOQ' )
	AAdd( aRet, '' )

Return( aRet )



/*----------------------------------------------------------------------------------------------------
{Protheus.doc} TMS195SX3  
Altera a ordem dos campos de aCampos após o campo DTC_RECISS

@protected
@author Israel A Possoli
@since 20/04/2016
@version 1.0
------------------------------------------------------------------------------------------------------*/
Static Function TMS195SX3()
	Local aSX3      	:= {}
	Local aDTC			:= {}
	Local aCampos	  	:= {}	
	Local nPosRecIss 	:= 0
	Local nPos			:= 0
	Local i				:= 0
	
	Aadd(aCampos, "DTC_FILDPC")
	Aadd(aCampos, "DTC_CTRDPC")
	Aadd(aCampos, "DTC_TIPANT")
	Aadd(aCampos, "DTC_DPCEMI")
	Aadd(aCampos, "DTC_CTEANT")	
	Aadd(aCampos, "DTC_SERDPC")
	Aadd(aCampos, "DTC_VALDPC")
	Aadd(aCampos, "DTC_FRTSUB")

	dbSelectArea("SX3")
	dbGoTop()
	SX3->(DBSetOrder(1))
	dbSeek("DTC")
	While !SX3->(Eof()) .AND. SX3->X3_ARQUIVO == "DTC"
		AAdd(aDTC, {SX3->X3_CAMPO, SX3->X3_ORDEM})
		SX3->(dbSkip())
	EndDo
	
	// Move os campos selecionados em aCampos após o campo DTC_RECISS
	For i := 1 To Len(aCampos)
		nPosRecIss := AScan(aDTC, {|x| x[1] == "DTC_RECISS"}) - 1
		nPos := AScan(aDTC, {|x| x[1] == aCampos[i]})
		If (nPos > 0)
			ADel(aDTC, nPos)
			AIns(aDTC, nPosRecIss + i)
			aDTC[nPosRecIss + i] := {aCampos[i], "XX"}
		EndIf
	Next
	
	// Corrige a ordem dos campos
	For i := 1 To Len(aDTC)
		aDTC[i][2] := RetAsc(Str(i),2,.T.)
	Next
	
	// Atualiza o SX3 conforme a nova ordem dos campos
	SX3->(DbSetOrder(2))
	For i := 1 To Len(aDTC)
		If SX3->(MsSeek(aDTC[i][1]))
			RecLock('SX3',.F.)
			SX3->X3_ORDEM := aDTC[i][2]
			MsUnLock()
		EndIf
	Next i	
	
Return(aSX3)
