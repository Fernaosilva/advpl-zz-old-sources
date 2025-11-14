#INCLUDE "PROTHEUS.CH"
#INCLUDE "MSOLE.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณSM1C260   บAutor  ณGuilherme Spadaccia บ Data ณ 03/11/11    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ                       
ฑฑบDesc.     ณ Impressao da ordem de servico em arquivo .DOT              บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ                                                            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function SM1C260()
Local aImprime  := {}
Local nI 		:= 0
Local nX        := 0
Local nC        := 0
Local lCabec    := .F.
Local cItem     := ""   
Local nTamanho  := 0
Local nTamTot   := 0   
Local cOrdServ  := ""
Local aDados    := {}
Local cImprimei	:= ""
Local cImprimes	:= ""
Local cNumPV    := ""
Local cNumPVF   := ""
Local aPerg     := {;
					{"M1C260","01","Caminho do Modelo  ?","Caminho do Modelo  ?","Caminho do Modelo  ?","mv_ch1","C",50,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","",""},;
					{"M1C260","02","Arquivo de Layout  ?","Arquivo de Layout  ?","Arquivo de Layout  ?","mv_ch2","C",50,0,0,"G","","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","",""}}

Private cWord	:= ""
Private cPath 	:= ""
Private cArquivo:= ""
CreateSX1(aPerg)

If Pergunte("M1C260",.T.)
	If File(mv_par01)
		If File(mv_par02)
			cWord		:= OLE_CreateLink()
			cPath 		:= mv_par01
			cArquivo	:= cPath
			
			AB6->( dbSetOrder(1) )
			cOrdServ := AB6->AB6_NUMOS
			
			AB7->( dbSetOrder(1) )
			If AB7->( dbSeek(xFilial("AB7") + cOrdServ))
				While AB7->( !EOF() ) .And. cOrdserv == AB7->AB7_NUMOS
					cItem 	:= AB7->AB7_Item 
					//alimenta a variavel aDados com os dados solicitados pelo arquivo .LAY
					aDados	:= M1C260Get("I")
					For nC := 1 To Len(aDados)
						If aDados[nC][1] == "I"
							cImprimei += aDados[nC][2]
						EndIf
					Next
					//carrega o array aImprime que sera utilizado para fazer a impressใo dos dados do relat๓rio
					Aadd(aImprime, {"1" , cImprimei})
					cImprimei := ""
					
					AB8->( dbSetOrder(1) )
					If AB8->( dbSeek(xFilial("AB8") + cOrdServ + cItem))
						While AB8->( !EOF() ) .And. cOrdserv == AB8->AB8_NUMOS .And. cItem == AB8->AB8_ITEM
							//alimenta a variavel aDados com os dados solicitados pelo arquivo .LAY
							aDados	:= M1C260Get("S")
							For nC := 1 To Len(aDados)
								If aDados[nC][1] == "S"
									cImprimes += aDados[nC][2]
									cNumPv	:= AB8->AB8_NUMPV
									cNumPvf	:= AB8->AB8_NUMPVF
								EndIf
							Next
							//carrega o array aImprime que sera utilizado para fazer a impressใo dos dados do relat๓rio
							Aadd(aImprime, {"2" , cImprimes})
							cImprimes := ""
							AB8->( DbSkip())
						End
					EndIf
					AB7->( DbSkip())
				End
			EndIf
			
			If (cWord >= "0")
				
				OLE_CloseLink(cWord) //fecha o Link com o Word
				cWord:= OLE_CreateLink() //cria um novo link com o documento
				OLE_NewFile(cWord,cArquivo)
				
				OLE_SetProperty(cWord, oleWdVisible  ,.T. )
				OLE_SetProperty(cWord, oleWdPrintBack,.T. )
				
				//Carrega os campos criados no Word
				OLE_SetDocumentVar( cWord, 'cOs' 		,AB6->AB6_NUMOS)
				OLE_SetDocumentVar( cWord, 'cEmissao' 	,AB6->AB6_EMISSA)
				OLE_SetDocumentVar( cWord, 'cHora' 		,AB6->AB6_HORA)
				OLE_SetDocumentVar( cWord, 'cStatus' 	,AB6->AB6_STATUS + " - " + RetStatus(AB6->AB6_STATUS))
				OLE_SetDocumentVar( cWord, 'cCliente' 	,Alltrim(AB6->AB6_CODCLI) + " - " + Posicione("SA1",1,AB6->AB6_CODCLI,"A1_NOME"))
				OLE_SetDocumentVar( cWord, 'cTel' 		,Posicione("SA1",1,AB6->AB6_CODCLI,"A1_FONE"))
				OLE_SetDocumentVar( cWord, 'cCidest' 	,Alltrim(Posicione("SA1",1,AB6->AB6_CODCLI,"A1_MUN"))+"/"+Posicione("SA1",1,AB6->AB6_CODCLI,"A1_EST"))
				OLE_SetDocumentVar( cWord, 'cCel' 		,Posicione("SA1",1,AB6->AB6_CODCLI,"A1_CELULAR"))
				OLE_SetDocumentVar( cWord, 'cFax' 		,Posicione("SA1",1,AB6->AB6_CODCLI,"A1_FAX"))
				OLE_SetDocumentVar( cWord, 'cEmail' 	,Posicione("SA1",1,AB6->AB6_CODCLI,"A1_EMAIL"))
				OLE_SetDocumentVar( cWord, 'cCondpag' 	,AB6->AB6_CONPAG)
				OLE_SetDocumentVar( cWord, 'cTabela' 	,AB6->AB6_TABELA)
				OLE_SetDocumentVar( cWord, 'cValtot' 	,Transform(AB6->AB6_TOTOS,"@E 999,999.99"))
				OLE_SetDocumentVar( cWord, 'cPedven' 	,cNumPV)
				OLE_SetDocumentVar( cWord, 'cPedfab' 	,cNumPVF)
				OLE_SetDocumentVar( cWord, 'cAtend' 	,AB6->AB6_ATEND)
				OLE_SetDocumentVar( cWord, 'cEndereco' 	,Posicione("SA1",1,AB6->AB6_CODCLI,"A1_END"))
				OLE_SetDocumentVar( cWord, 'cCodcat' 	,AB6->AB6_CODCAT)
				OLE_SetDocumentVar( cWord, 'cContat' 	,AB6->AB6_CONTAT)
				OLE_SetDocumentVar( cWord, 'cOBS'	 	,AB6->AB6_OBS)
				OLE_SetDocumentVar( cWord, 'cHisto'	 	,AB6->AB6_HISTO)
				
				OLE_UpdateFields(cWord)
				//executa macro para posicionar o cursor do word na decima oitava linha
				OLE_ExecuteMacro( cWord, 'PulaParagrafos')
				For nX := 1 To Len(aImprime)
					For nI := 2 To Len(aImprime[nX])
						If aImprime[nX][1] == "1"
							OLE_SetDocumentVar( cWord, 'cItens' , "  " + aImprime[nX][nI])
							OLE_ExecuteMacro( cWord, 'Itens' )
						ElseIf aImprime[nX][1] == "2"
							OLE_SetDocumentVar( cWord, 'cSubitens' , "    " + cValToChar(aImprime[nX][nI])) 
							OLE_ExecuteMacro( cWord, 'Subitens' )
						EndIf
					Next nI
					OLE_ExecuteMacro( cWord, 'PulaLinha' )
				Next Nx	
			EndIf
		Else
			Help(2,"LAY","Arquivo .LAY nใo encontrado","Verifique se o nome do arquivo informado esta correto e se o mesmo esta na pasta SYSTEM.")
		EndIf
	Else
		Help(2,"DOT","Local do arquivo .DOT nใo encontrado","verifique se o caminho especificado esta correto.")
	EndIf
EndIf

Return 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณM1C260Lay บAutor  ณGuilherme Spadaccia บ Data ณ 03/11/11    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ                       
ฑฑบDesc.     ณ Le o arquivo de layout que deve conter os campos a serem   บฑฑ
ฑฑบ          ณ impressos nas linhas de Itens e Subitens                   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ                                                            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function M1C260Lay()
Local cBuffer   := ""
Local cLinha	:= ""
Local cIdent	:= ""
Local cTaman	:= ""
Local cCampo	:= ""
Local cArqLay	:= mv_par02
Local aLayout	:= {}

nHandle := FT_FUse(cArqLay)

FT_FUSE(cArqLay)
FT_FGOTOP()
While !KillApp() .AND. !FT_FEOF()
	cBuffer := FT_FREADLN()
	If !Empty( cBuffer )
		cLinha  := FT_FReadLn()
		cIdent 	:= Substr(cLinha,1,1)
		cTaman 	:= Substr(cLinha,2,3)
		cCampo 	:= Substr(cLinha,5,Len(cLinha))
		Aadd(aLayout,{cIdent, cTaman, cCampo})
		FT_FSKIP()
	EndIf
End
FT_FUSE()
Return aLayout

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณM1C260Get บAutor  ณGuilherme Spadaccia บ Data ณ 03/11/11    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ                       
ฑฑบDesc.     ณ Le o array aLayout e cria o array aRet com os dados        บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ                                                            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function M1C260Get(cOrdem)
Local aLayout   := M1C260Lay()
Local nI        := 0
Local cDado		:= ""
Local aRet		:= {}

For nI := 1 to Len(aLayout)
	If aLayout[nI][1] == cOrdem
		cDado := Eval( &('{|x| ' + aLayout[nI][3] + '} ') )
		cDado := cValToChar(cDado)
		If Len(cDado) == Val(aLayout[nI][2])
			Aadd(aRet,{aLayout[nI][1], cDado})
		Else
			cDado := Substr(cDado,1,Val(aLayout[nI][2]))
			cDado := Alltrim(cDado) + Space(Val(aLayout[nI][2]) - Len(Alltrim(cDado)))
			Aadd(aRet,{aLayout[nI][1], cDado})
		EndIf
	EndIf
Next nI

Return aRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณRetStatus บAutor  ณGuilherme Spadaccia บ Data ณ 03/11/11    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ                       
ฑฑบDesc.     ณ Retorna descricao do campo Status                          บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ                                                            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function RetStatus( cStatus )
Local cRet := ""

Do Case
	Case cStatus == "A"
		 cRet := "Aberto"
	Case cStatus == "E"
		 cRet := "Em Execu็ใo"
	Case cStatus == "F"
		 cRet := "Finalizado"
	Case cStatus == "P"
		 cRet := "Pedido Gerado"
	Case cStatus == "M"
		 cRet := "Aguardando Manuten็ใo"
	Case cStatus == "V"
		 cRet := "Aguardando Valores"
	Case cStatus == "O"
		 cRet := "Enviar Or็amento"
	Case cStatus == "C"
		 cRet := "Sem Conserto"
	Case cStatus == "G"
		 cRet := "Aguardando Aprova็ใo"
	Case cStatus == "T"
		 cRet := "Faturar"
End Case

Return cRet

/*
|-------------------------------
|Exemplos das macros utilizadas|
|-------------------------------

|------------------------------
|Para inclusao dos campos Item|
|------------------------------
Public Sub Itens()

Dim MyRange As Range
Dim char As Long
   
Set MyRange = Selection.Range
MyRange.Collapse
  
'Move para o fim do paragrafo
Selection.Paragraphs(1).Range.Select
char = Selection.EndOf(Unit:=wdParagraph, Extend:=wdMove)
Selection.MoveLeft Unit:=wdCharacter, Count:=1
    
'cria o campo incluindo a variavel do ERP
Selection.Fields.Add Range:=Selection.Range, Type:=wdFieldEmpty, Text:="DOCVARIABLE  cItens"

EndSub


|---------------------------------
|Para inclusao dos campos Subitem|
|---------------------------------
Public Sub Subitens()

Dim MyRange As Range
Dim char As Long
    
Set MyRange = Selection.Range
MyRange.Collapse
    
'Move para o fim do paragrafo
Selection.Paragraphs(1).Range.Select
char = Selection.EndOf(Unit:=wdParagraph, Extend:=wdMove)
Selection.MoveLeft Unit:=wdCharacter, Count:=1
    
'cria o campo incluindo a variavel do ERP
Selection.Fields.Add Range:=Selection.Range, Type:=wdFieldEmpty, Text:="DOCVARIABLE  cSubitens"

End Sub


|-----------------------
|Pula uma linha no Word|
|-----------------------
Public Sub PulaLinha()
Selection.TypeParagraph
End Sub


|----------------------------------------------
|Move o cursor para o decimo oitavo paragrafo.| 
|Tamanho esse determinado para iniciar a      |
|impressao dos itens e subitens               |
|----------------------------------------------
Public Sub Pulaparagrafos()
Dim i AsInteger
For i = 1 To 8
	Selection.Move wdParagraph
Next i
End Sub

*/