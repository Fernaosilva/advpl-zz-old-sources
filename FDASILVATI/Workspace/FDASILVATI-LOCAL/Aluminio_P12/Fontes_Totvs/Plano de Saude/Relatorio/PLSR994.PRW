#Include "Protheus.ch"
#Include "RwMake.ch"
#Include "MsOle.ch"

#Define CRLF	Chr(13) + Chr(10)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ PLSR994  บ Autor ณ Alexandre Villar   บ Data ณ 22/08/2012  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Impressao das Cartas de Maioridade - ANS                   บฑฑ
ฑฑบ          ณ Via Microsoft Word / TXT                                   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ PLS                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Function PLSR994()

Local nI			:= 0
Local nCriaDir		:= 0
Local nHandArq		:= 0
Local nExpArq		:= 0

Local lCopy1		:= .F.
Local lCopy2		:= .F.
Local lProc			:= .F.
Local lCriaDir		:= .T.

Local cPerg			:= 'PLSR994'
Local cPathArq		:= GetNewPar( "MV_PLSACMS" , "" )
Local cPathTxt		:= GetNewPar( "MV_PLSTCMS" , "" )
Local cArqAgl		:= ""
Local cLinAux		:= ""
Local cMensag		:= ""
Local cPathTMP		:= ""

Private aWord		:= {}
Private hWord		:= Nil
Private nConDoc		:= 0
Private cArqDot		:= ""
Private cPathEst	:= GetNewPar( "MV_PLSACMT" , "" )

If Empty(cPathArq)
	cPathArq := GetSrvProfString("StartPath", "")
Else
	If !(Substr(cPathArq,1,1) == "\" .OR. Substr(cPathArq,1,1) == "/")
		cPathTMP := GetSrvProfString("StartPath", "")
		cPathArq := IIF( Substr(cPathTMP,Len(cPathTMP),1) $ "\/", cPathTMP, cPathTMP+"\" ) + cPathArq
	EndIf
EndIf
cPathArq := IIF( Substr(cPathArq,Len(cPathArq),1) $ "\/", cPathArq, cPathArq+"\" )

If Empty(cPathEst)
	cPathEst := GetTempPath()
EndIf

AjustaPerg( cPerg )

If !Pergunte(cPerg,.T.)
	Return()	
Else
	
	If mv_par18 == 1
	
		//ษอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออป
		//บ	Inicia a Integracao com o Word											บ
		//ศอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผ
		cArqDot := IIf( mv_par17 == 1 , "Beneficiario.dot" , "Associado.dot" )
		cArqAgl	:= IIf( mv_par17 == 1 , "Beneficiarios.dot" , "Associados.dot" )
		
		//ษอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออป
		//บ	Se nao for alterado via parametro procura o arquivo na pasta "system"	บ
		//ศอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผ
		cPathDot := cPathArq + cArqDot
		cPathAgl := cPathArq + cArqAgl
		
		//ษอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออป
		//บ	Verifica a Existencia dos Arquivos DOT no StartPath do Protheus			บ
		//ศอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผ
		If !File(cPathDot)
			Aviso( "Atencao" , "O arquivo de Configura็ใo:"+ CRLF + cPathDot + CRLF +"nao foi encontrado pelo Servidor!" , {"Fechar"} )
			Return()
		EndIf
	
		If !File(cPathAgl)
			Aviso( "Atencao" , "O arquivo de Configura็ใo:"+ CRLF + cPathAgl + CRLF +"nao foi encontrado pelo Servidor!" , {"Fechar"} )
			Return()
		EndIf

		//ษอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออป
		//บ	Verifica Path do Temporแrio para grava็ใo na Estacao de Trabalho		บ
		//ศอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผ
		If Substr(cPathEst,1,1) == "\" .OR. Substr(cPathEst,1,1) == "/"
			cMensag := "Nใo foi validado o diret๓rio temporแrio da Esta็ใo:"+CRLF+ cPathEst +CRLF+"Os arquivos temporแrios serใo gravados no diret๓rio:"+CRLF+GetTempPath()
			Aviso( "Atencao" , cMensag , {"Fechar"} )
			cPathEst := GetTempPath()
		EndIf

		//ษอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออป
		//บ	Verifica Path para Armazenamento na Estacao de Trabalho					บ
		//ศอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผ
		MontaDir( cPathEst )
		
		//ษอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออป
		//บ	Se ja existir arquivos no local, apaga para a nova geracao				บ
		//ศอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผ
		If File( Lower( cPathEst + "\" + cArqDot ) )
			Ferase( Lower( cPathEst + "\" + cArqDot ) )
		EndIf
	
		If File( Lower( cPathEst + "\" + cArqAgl ) )
			Ferase( Lower( cPathEst + "\" + cArqAgl ) )
		EndIf
		
		If File( Lower( cPathEst + "\" + SubStr(cArqAgl,1,Len(cArqAgl)-4) + ".DOC" ) )
			Ferase( Lower( cPathEst + "\" + SubStr(cArqAgl,1,Len(cArqAgl)-4) + ".DOC" ) )
		EndIf
		
		//ษอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออป
		//บ	Faz a copia dos arquivos do Servidor para o Remote						บ
		//ศอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผ
		lCopy1 := CpyS2T( cPathDot , cPathEst , .F. )
		lCopy2 := CpyS2T( cPathAgl , cPathEst , .F. )
		
		//ษอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออป
		//บ	Verifica as Copias														บ
		//ศอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผ
		If !lCopy1 .Or. !lCopy2
			Aviso( "Processamento Cancelado" , "Houve um problema com a c๓pia dos arquivos de configura็ao:" + CRLF + cPathDot + CRLF + cPathEst , {"Fechar"} )
			Return()
		EndIf
		
		Processa( {|| lProc := GeraWord(1)} , "Iniciando o processamento..." , "Aguarde" , .F. )
		
		If lProc
	
			//ษอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออป
			//บ	Fecha os Documentos														บ
			//ศอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผ
			For nI := 1 to nConDoc
				OLE_CloseFile( aWord[nConDoc] )
				OLE_CloseLink( aWord[nConDoc] )
			Next
			
			//ษอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออป
			//บ	Cria Documento Unico para aglutinar os resultados						บ
			//ศอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผ
			hWord := OLE_CreateLink()
			OLE_NewFile( hWord , cPathEst + "\" + cArqAgl )
			OLE_SetPropertie( hWord, oleWdVisible, .F. )

			OLE_SetDocumentVar(hWord , 'nQtArqs' , nConDoc )
			OLE_SetDocumentVar(hWord , 'nomeArquivo' , "\ImpCarta" )
			OLE_SetDocumentVar(hWord , 'pastaDocs' , cPathEst )
	
			OLE_UpdateFields( hWord )
			OLE_SaveAsFile( hWord , cPathEst + "\" + SubStr(cArqAgl,1,Len(cArqAgl)-4) + ".DOC" ,,, .F. , oleWdFormatDocument )
			
			OLE_ExecuteMacro( hWord , "JuntaTudo" )
			OLE_SaveAsFile( hWord , cPathEst + "\" + SubStr(cArqAgl,1,Len(cArqAgl)-4) + ".DOC" ,,, .F. , oleWdFormatDocument )
			
			//ษอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออป
			//บ	Pergunta se imprime os resultados										บ
			//ศอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผ
			If MsgYesNo("Total de Cartas: "+ AllTrim(Str(nConDoc)) +"."+ CRLF +" Deseja Imprimir o Arquivo ?")
				OLE_PrintFile( hWord , "PART" , 2 , nConDoc + 1 , 1 )
				Aviso( "Aten็ใo" , "Arquivo enviado para impressao..." , {"Ok"} )
			Endif
			
			OLE_CloseFile( hWord )		// Fecha ultimo arquivo
			OLE_CloseLink( hWord )		// Fecha link com Word
			
			//ษอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออป
			//บ	Apaga os Arquivos Temporarios											บ
			//ศอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผ
			For nI := 1 to nConDoc
				If File( cPathEst + "\" + SubStr(cArqDot,1,Len(cArqDot)-4) + ALLTRIM(STR(nI)) + ".DOC" )
					FErase( cPathEst + "\" + SubStr(cArqDot,1,Len(cArqDot)-4) + ALLTRIM(STR(nI)) + ".DOC" )
				EndIf
			Next
			
			//ษอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออป
			//บ	Exclui os Arquivos Temporarios apos a utilizacao.						บ
			//ศอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผ
			If File( Lower( cPathEst + "\" + cArqDot ) )
				Ferase( Lower( cPathEst + "\" + cArqDot ) )
			EndIf
		
			If File( Lower( cPathEst + "\" + cArqAgl ) )
				Ferase( Lower( cPathEst + "\" + cArqAgl ) )
			EndIf
			
		EndIf
	
	ElseIf mv_par18 == 2
		
		//ษอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออป
		//บ	Seleciona Local para Exportacao.										บ
		//ศอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผ
		Aviso( "Exportar para Arquivo" ,	"Para esta op็ใo ้ necessแrio informar o local onde o arquivo deverแ ser criado. Importante lembrar que" + ;
											" o Local escolhido deve ter acesso como grava็ใo pelo usuแrio atual. " , {"Ok"} )

		//ษอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออป
		//บ	Verifica Local para Exportacao.											บ
		//ศอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผ
		If !Empty(cPathTxt)//verificar para nao ficar pedindo local
			cPathEst	:= AllTrim( cPathTxt )
			lCriaDir	:= .F.
		EndIf
		
		While lCriaDir
		
			cPathEst := AllTrim( cGetFile( '*.txt' , 'Local para Exportar:' , 1 , 'C:\' , .F. , nOR( GETF_LOCALHARD , GETF_RETDIRECTORY ) , .T. , .T. ) )
			
			If Empty(cPathEst)
			
				Aviso( "Diret๓rio Invแlido" , "ษ necessแrio informar um diret๓rio vแlido para exporta็ใo." , {"Ok"} )
			
			Else
			
				If !ExistDir(cPathEst)
					
					nCriaDir := MakeDir( cPathEst )
				
					If nCriaDir != 0
						Aviso( "Diret๓rio Invแlido" , "O Diret๓rio informado nใo existe ou nใo possui acesso liberado para o usuแrio atual." , {"Ok"} )
					Else
						lCriaDir := .F.
					EndIf
				
				Else
				
					lCriaDir := .F.
				
				EndIf
			
			EndIf
		
		EndDo
		
		If !( SubStr(cPathEst,Len(cPathEst),1) == "\" )
			cPathEst += "\"
		EndIf
		
		//ษอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออป
		//บ	Carrega dados para Exportacao.											บ
		//ศอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผ
		If !lCriaDir
			
			cArqAgl := cPathEst+"Carta_Maioridade_"+IIf(mv_par17==1,"Beneficiarios","Associados")+"_"+DtoS(Date())+"_"+StrTran(Time(),":","")+".txt"
			
			//ษอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออป
			//บ Verifica a Cria็ใo dos Arquivos.										บ
			//ศอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผ
			nHandArq := FCreate( cArqAgl )
			
			If 	nHandArq == -1
				Aviso( "Processamento Cancelado" , "Nใo foi possํvel gerar o arquivo: "+ CRLF +"["+ cArqAgl +"]"+ CRLF +"Verifique a pasta de destino tente novamente." , {"Fechar"} )
				Return()
			EndIf

			lProc	:= GeraWord(2)
			nExpArq	:= 0
			
			For nI := 1 To Len(aWord)
			
				cLinAux := aWord[nI][01]+";"+aWord[nI][02]+";"+aWord[nI][03]+";"+aWord[nI][04]+";"+aWord[nI][05]+";"+aWord[nI][06]+";"+aWord[nI][07]
				cLinAux += ";"+aWord[nI][08]+";"+aWord[nI][09]+";"+aWord[nI][10]+";"+aWord[nI][11]+";"
				
				FWrite( nHandArq , cLinAux )
				nExpArq++
				
			Next nI
			
			FClose( nHandArq )
			
			//ษอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออป
			//บ Se nao houve exportacao exclui o arquivo.								บ
			//ศอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผ
			If nExpArq == 0
				Aviso( "Processamento Finalizado" , "O processamento foi finalizado com sucesso por้m nใo houve a gera็ใo de cartas. Verifique os filtros e tente novamente." , {"Fechar"} )
				FErase( cArqAgl )
			Else
				Aviso( "Processamento Finalizado" , "O processamento foi finalizado com sucesso e o arquivo foi gerado com sucesso no diret๓rio:" + CRLF + cPathEst , {"Fechar"} )
			EndIf
			
		Else
		
			Aviso( "Processamento Cancelado" , "O Diret๓rio informado nใo existe ou nใo possui acesso liberado para o usuแrio atual." , {"Ok"} )
			
		EndIf
		
	EndIf
	
EndIf

Return()

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ GeraWord บ Autor ณ Alexandre Villar   บ Data ณ 22/08/2012  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Funcao que gera a pagina a ser impressa atraves do modelo. บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ PLS                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function GeraWord( nOption )

Local cSql		:= ''
Local cAlias	:= GetNextAlias()
Local cDtDe		:= StrZero((Year(mv_par15)-18),4) + StrZero(Month(mv_par15),2) + StrZero(Day(mv_par15),2)
Local cDtAte	:= StrZero((Year(mv_par16)-18),4) + StrZero(Month(mv_par16),2) + StrZero(Day(mv_par16),2)

If !( nOption == 1 .Or. nOption == 2 )
	Return(.F.)
EndIf

cSql := "SELECT" + CRLF

cSql += "	BA1.BA1_NOMUSR AS DEPEND," + CRLF
cSql += "	BA1.BA1_DATNAS AS DEZOITO," + CRLF
cSql += "	BA1.BA1_CODINT AS OPERADORA," + CRLF
cSql += "	BA1.BA1_CODINT || BA1.BA1_CODPLA || BA1.BA1_VERSAO AS PLANO," + CRLF
cSql += "	BA3.BA3_CODINT || BA3.BA3_CODPLA || BA3.BA3_VERSAO AS PLANO2," + CRLF
cSql += "	BA1P.BA1_NOMUSR AS BENEF," + CRLF
cSql += "	BA1P.BA1_MUNICI AS CIDADE," + CRLF
cSql += "	BA1P.BA1_ESTADO AS UF" + CRLF

cSql += "FROM "+ RetSqlName("BA1") +" BA1 "

cSql += "	INNER JOIN "+ RetSqlName("BA3") +" BA3" + CRLF
cSql += "	ON    BA1.BA1_FILIAL    = BA3.BA3_FILIAL " + CRLF
cSql += "	AND BA1.BA1_CODINT      = BA3.BA3_CODINT " + CRLF
cSql += "	AND BA1.BA1_CODEMP      = BA3.BA3_CODEMP " + CRLF
cSql += "	AND BA1.BA1_CONEMP      = BA3.BA3_CONEMP " + CRLF
cSql += "	AND BA1.BA1_VERCON      = BA3.BA3_VERCON " + CRLF
cSql += "	AND BA1.BA1_SUBCON      = BA3.BA3_SUBCON " + CRLF
cSql += "	AND BA1.BA1_VERSUB      = BA3.BA3_VERSUB " + CRLF
cSql += "	AND BA1.BA1_MATRIC      = BA3.BA3_MATRIC " + CRLF
cSql += "	AND BA3.D_E_L_E_T_      = '' " + CRLF
cSql += "	AND BA1.D_E_L_E_T_      = '' " + CRLF
cSql += ", "+ RetSqlName("BA1") +" BA1P" + CRLF
cSql += "WHERE" + CRLF
cSql += "		BA1.D_E_L_E_T_ = ''" + CRLF
cSql += "AND	BA1.BA1_FILIAL = '"+ xFilial("BA1") +"'" + CRLF
cSql += "AND	BA1.BA1_DATNAS BETWEEN '"+ cDtDe +"' AND '"+ cDtAte +"'" + CRLF
cSql += "AND	BA1.BA1_DATBLO <= '"+ DtoS( dDataBase ) +"'" + CRLF
cSql += "AND	BA1.BA1_TIPUSU <> 'T'" + CRLF
cSql += "AND	BA1.BA1_CODINT BETWEEN '"+ mv_par01 +"' AND '"+ mv_par02 +"'" + CRLF
cSql += "AND	BA1.BA1_CODEMP BETWEEN '"+ mv_par03 +"' AND '"+ mv_par04 +"'" + CRLF
cSql += "AND	BA1.BA1_CONEMP BETWEEN '"+ mv_par05 +"' AND '"+ mv_par07 +"'" + CRLF
cSql += "AND	BA1.BA1_VERCON BETWEEN '"+ mv_par06 +"' AND '"+ mv_par08 +"'" + CRLF
cSql += "AND	BA1.BA1_SUBCON BETWEEN '"+ mv_par09 +"' AND '"+ mv_par11 +"'" + CRLF
cSql += "AND	BA1.BA1_VERSUB BETWEEN '"+ mv_par10 +"' AND '"+ mv_par12 +"'" + CRLF
cSql += "AND	BA1.BA1_MATRIC BETWEEN '"+ mv_par13 +"' AND '"+ mv_par14 +"'" + CRLF

cSql += "AND	BA1P.D_E_L_E_T_	= ''" + CRLF
cSql += "AND	BA1P.BA1_FILIAL	= '"+ xFilial("BA1") +"'" + CRLF
cSql += "AND	BA1P.BA1_FILIAL = BA1.BA1_FILIAL" + CRLF
cSql += "AND	BA1P.BA1_CODINT = BA1.BA1_CODINT" + CRLF
cSql += "AND	BA1P.BA1_CODEMP = BA1.BA1_CODEMP" + CRLF
cSql += "AND	BA1P.BA1_MATRIC = BA1.BA1_MATRIC" + CRLF
cSql += "AND	BA1P.BA1_TIPUSU = 'T'" + CRLF

cSql := ChangeQuery(cSql)

MemoWrite("\system\Query_CM.sql",cSql)

If Select(cAlias) > 0
	(cAlias)->( DBCloseArea() )
EndIf

DBUseArea( .T. , "TOPCONN" , TCGENQRY(,,cSql) , cAlias , .F. , .T. )

DBSelectArea(cAlias)
(cAlias)->(DBGoTop())

If (cAlias)->(Eof())

	(cAlias)->(DBCloseArea())
	Aviso( "Aten็ใo" , "Nใo foram encontrados dados para processar com essa parametriza็ใo" , {"Fechar"} )
	Return(.F.)
	
Else

	While (cAlias)->(!Eof())
		
		If nOption == 1
		
			CriaNovo()
			ZeraCar()
			GravaCar( cAlias , nOption )
			OLE_CloseFile( aWord[nConDoc] )
			OLE_CloseLink( aWord[nConDoc] )
		
		ElseIf nOption == 2
			
			GravaCar( cAlias , nOption )
			
		EndIf
		
	(cAlias)->(dbSkip())
	EndDo
	
	(cAlias)->(DBCloseArea())
	
EndIf

Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ GravaCar บ Autor ณ Alexandre Villar   บ Data ณ 24/08/2012  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Funcao que grava os dados da Consulta na Carta.            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ PLS                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function GravaCar( cAlias , nOption )

Local aDados	:= Array(11)
Local cPlano	:= AllTrim( Posicione("BI3",1,xFilial("BI3")+(cAlias)->PLANO,"BI3_DESCRI") )
Local cOper		:= AllTrim( Posicione("BA0",1,xFilial("BA0")+(cAlias)->OPERADORA,"BA0_NOMINT") )
Local cDtAniv	:= StrZero(Day(StoD((cAlias)->DEZOITO)),2) + "/" + SubStr(MesExtenso(Month(StoD((cAlias)->DEZOITO))),1,3) + "/" + AllTrim(Str(Year(StoD((cAlias)->DEZOITO))+18))
Local cTelCen	:= GetNewPar( "MV_PLSRTCA" , "" )
Local cTelFax	:= GetNewPar( "MV_PLSRTFA" , "" )
Local cEmail	:= GetNewPar( "MV_PLSREMA" , "" )

If Empty(cAlias) .Or. !( nOption == 1 .Or. nOption == 2 )
	Return()
EndIf

If EMPTY(cPlano) // Se nใo achar Plano no BA1, tento o BA3
	cPlano	:= AllTrim( Posicione("BI3",1,xFilial("BI3")+(cAlias)->PLANO2,"BI3_DESCRI") )
EndIf

aDados[01] := IIf( Empty((cAlias)->CIDADE)	, AllTrim( SM0->M0_CIDENT ) , AllTrim((cAlias)->CIDADE) )
aDados[02] := IIf( Empty((cAlias)->UF) , AllTrim( SM0->M0_ESTENT ) , AllTrim((cAlias)->UF) )
aDados[03] := DtoC(Date())
aDados[04] := IIf( Empty((cAlias)->BENEF) , "[Erro ao identificar o Nome]" , AllTrim((cAlias)->BENEF) )
aDados[05] := IIF( Empty((cAlias)->DEPEND) , "[Erro ao identificar o Nome]" , AllTrim((cAlias)->DEPEND) )
aDados[06] := IIf( Empty(cOper) , "[Erro ao identificar a Operadora]" , AllTrim(cOper) )
aDados[07] := IIf( Empty(cPlano) , "[Erro ao identificar o Plano]" , AllTrim(cPlano) )
aDados[08] := IIf( Empty(cDtAniv) , "[Erro ao identificar a Data]" , AllTrim(cDtAniv) )
aDados[09] := IIf( Empty(cTelCen) , "0800-000.0000" , AllTrim(cTelCen) )
aDados[10] := IIf( Empty(cTelFax) , "(00) 0000-0000" , AllTrim(cTelFax) )
aDados[11] := IIf( Empty(cEmail) , "email@empresa.com.br" , AllTrim(cEmail) )

If nOption == 1

	OLE_SetDocumentVar( aWord[nConDoc], "CIDADE"		, aDados[01] )
	OLE_SetDocumentVar( aWord[nConDoc], "UF"			, aDados[02] )
	OLE_SetDocumentVar( aWord[nConDoc], "DATA"			, aDados[03] )
	OLE_SetDocumentVar( aWord[nConDoc], "NOMEBENEF"		, aDados[04] )
	OLE_SetDocumentVar( aWord[nConDoc], "NOMEDEPEND"	, aDados[05] )
	OLE_SetDocumentVar( aWord[nConDoc], "NOMEOPER"		, aDados[06] )
	OLE_SetDocumentVar( aWord[nConDoc], "PLANO"			, aDados[07] )
	OLE_SetDocumentVar( aWord[nConDoc], "DTANIVER"		, aDados[08] )
	
	OLE_SetDocumentVar( aWord[nConDoc], "TELCENTRAL"	, aDados[09] )
	OLE_SetDocumentVar( aWord[nConDoc], "TELFAX"		, aDados[10] )
	OLE_SetDocumentVar( aWord[nConDoc], "EMAIL"			, aDados[11] )
	
	OLE_UpdateFields( aWord[nConDoc] )
	
	OLE_SaveAsFile( aWord[nConDoc] , cPathEst + "\" + SubStr(cArqDot,1,Len(cArqDot)-4) + ALLTRIM(STR(nConDoc)) + ".DOC" ,,, .F. , oleWdFormatDocument )

ElseIf nOption == 2
	
	aAdd( aWord ,	{	aDados[01]	,; //Cidade
						aDados[02]	,; //UF
						aDados[03]	,; //Data
						aDados[04]	,; //Nome do Beneficiario
						aDados[05]	,; //Nome do Dependente
						aDados[06]	,; //Nome da Operadora
						aDados[07]	,; //Nome do Plano/Produto
						aDados[08]	,; //Data de Nascimento
						aDados[09]	,; //Telefone Central
						aDados[10]	,; //Fax Central
						aDados[11]	,; //E-mail Central
					} )
	
EndIf

Return()

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ ZeraCar  บ Autor ณ Alexandre Villar   บ Data ณ 24/08/2012  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Zera os controladores para geracao de nova Carta.          บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ PLS                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function ZeraCar()

OLE_SetDocumentVar(aWord[nConDoc]	, "NOMEBENEF"	, "" )
OLE_SetDocumentVar(aWord[nConDoc]	, "NOMEDEPEND"	, "" )
OLE_SetDocumentVar(aWord[nConDoc]	, "MATRICULA"	, "" )
OLE_SetDocumentVar(aWord[nConDoc]	, "DATADEZOITO"	, "" )

Return()

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ CriaNovo บ Autor ณ Alexandre Villar   บ Data ณ 24/08/2012  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Gera o novo arquivo para gravacao.                         บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ PLS                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function CriaNovo()

aAdd( aWord , 0 )
nConDoc++

aWord[nConDoc] := OLE_CreateLink()

//ษอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออป
//บ	Cria o novo arquivo no Remote											บ
//ศอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผ
OLE_NewFile( aWord[nConDoc] , cPathEst + "\" + cArqDot )

//ษอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออป
//บ	Ajusta Propriedades do Arquivo											บ
//ศอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผ
OLE_SetPropertie( aWord[nConDoc] , oleWdVisible , .F. )

//ษอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออป
//บ	Salva o arquivo com o novo nome no Remote								บ
//ศอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผ
OLE_SaveAsFile( aWord[nConDoc] , cPathEst + "\" + SubStr(cArqDot,1,Len(cArqDot)-4) + ALLTRIM(STR(nConDoc)) + ".doc" ,,, .F. , oleWdFormatDocument )

Return()

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuncao    ณ PLSF3BT5 บ Autor ณ Paulo Sampaio      บ Data ณ 18/05/2012  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Consulta Padrao de Contrato.								  บฑฑ
ฑฑบ          ณ					                                          บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ PLS					                                      บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Function PLSF3BT5()

Local lRet 	   	:= .F.
Local nRetorno 	:= 0
Local cQuery   	:= ""
Local cCodIntD	:= mv_Par01
Local cCodIntA	:= mv_Par02
Local cCodEmpD	:= mv_Par03
Local cCodEmpA	:= mv_Par04

If Empty(cCodIntD) .And. Empty(cCodIntA)
	nTamAux 	:= TamSX3("BT5_CODINT")[01]
	cCodIntD	:= Space(nTamAux)
	cCodIntA	:= Replicate("Z",nTamAux)
EndIf

If Empty(cCodEmpD) .And. Empty(cCodEmpA)
	nTamAux 	:= TamSX3("BT5_CODIGO")[01]
	cCodEmpD	:= Space(nTamAux)
	cCodEmpA	:= Replicate("Z",nTamAux)
EndIf

cQuery := " SELECT	BT5.BT5_NUMCON , BT5.BT5_VERSAO, BT5.BT5_NOME, BT5.R_E_C_N_O_ AS BT5RECNO "
cQuery += "	FROM 	"+RetSQLName("BT5")+" BT5 "
cQuery += "	WHERE	BT5.BT5_FILIAL	= '"+xFilial("BT5")+"' "
cQuery += "	AND		BT5.BT5_CODINT	>= '"+cCodIntD+"' "
cQuery += "	AND		BT5.BT5_CODINT	<= '"+cCodIntA+"' "
cQuery += "	AND		BT5.BT5_CODIGO	>= '"+cCodEmpD+"' "
cQuery += "	AND		BT5.BT5_CODIGO	<= '"+cCodEmpA+"' "
cQuery += "	AND		BT5.D_E_L_E_T_	= ' '  "  
cQuery += " 	ORDER BY BT5_NUMCON, BT5_NOME  "  


//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณMonta nova janela de consulta padrใo, utilizando a query para a filtragem.ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If 	Tk510F3Qry( cQuery /*cQuery*/,"GCOBT5"/*cCodCon*/,"BT5RECNO"/*cCpoRecno*/,@nRetorno/*nRetorno*/,/*aCoord*/,/*aSearch*/,"BT5"/*cAlias*/)
	BT5->( DBGoto(nRetorno) )
	lRet := .T.
EndIf

Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuncao    ณ PLSF3BQC บ Autor ณ Paulo Sampaio      บ Data ณ 18/05/2012  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Consulta Padrao de Sub-Contrato.							  บฑฑ
ฑฑบ          ณ					                                          บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ PLS				                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Function PLSF3BQC()

Local lRet 	   	:= .F.
Local nRetorno 	:= 0
Local nTamAux	:= 0
Local cQuery   	:= ""
Local cCodIntD	:= mv_Par01
Local cCodIntA	:= mv_Par02
Local cCodEmpD	:= mv_Par03
Local cCodEmpA	:= mv_Par04
Local cConEmpD	:= mv_Par05
Local cConEmpA	:= mv_Par07
Local cVerConD	:= mv_Par06
Local cVerConA	:= mv_Par08

If Empty(cCodIntD) .And. Empty(cCodIntA)
	nTamAux 	:= TamSX3("BQC_CODINT")[01]
	cCodIntD	:= Space(nTamAux)
	cCodIntA	:= Replicate("Z",nTamAux)
EndIf

If Empty(cCodEmpD) .And. Empty(cCodEmpA)
	nTamAux 	:= TamSX3("BQC_CODEMP")[01]
	cCodEmpD	:= Space(nTamAux)
	cCodEmpA	:= Replicate("Z",nTamAux)
EndIf

If Empty(cConEmpD) .And. Empty(cConEmpA)
	nTamAux 	:= TamSX3("BQC_NUMCON")[01]
	cConEmpD	:= Space(nTamAux)
	cConEmpA	:= Replicate("Z",nTamAux)
EndIf

If Empty(cVerConD) .And. Empty(cVerConA)
	nTamAux 	:= TamSX3("BQC_VERCON")[01]
	cVerConD	:= Space(nTamAux)
	cVerConA	:= Replicate("Z",nTamAux)
EndIf

cQuery := " SELECT	BQC.BQC_SUBCON , BQC.BQC_VERSUB , BQC.BQC_NREDUZ , BQC.BQC_DESCRI , BQC.R_E_C_N_O_ AS BQCRECNO "
cQuery += "	FROM 	"+RetSQLName("BQC")+" BQC "
cQuery += "	WHERE	BQC.BQC_FILIAL	= '"+xFilial("BQC")+"' "
cQuery += "	AND		BQC.BQC_CODINT	>= '"+cCodIntD+"' "
cQuery += "	AND		BQC.BQC_CODINT	<= '"+cCodIntA+"' "
cQuery += "	AND		BQC.BQC_CODEMP	>= '"+cCodEmpD+"' "
cQuery += "	AND		BQC.BQC_CODEMP	<= '"+cCodEmpA+"' "
cQuery += "	AND		BQC.BQC_NUMCON	>= '"+cConEmpD+"' "
cQuery += "	AND		BQC.BQC_NUMCON	<= '"+cConEmpA+"' "
cQuery += "	AND		BQC.BQC_VERCON	>= '"+cVerConD+"' "
cQuery += "	AND		BQC.BQC_VERCON	<= '"+cVerConA+"' "
cQuery += "	AND		BQC.D_E_L_E_T_	= ''  "     
cQuery += " ORDER BY    BQC_SUBCON, BQC.BQC_VERSUB ,BQC_NREDUZ,BQC_DESCRI "



//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณMonta nova janela de consulta padrใo, utilizando a query para a filtragem.ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If 	Tk510F3Qry( cQuery /*cQuery*/,"GCOBQC"/*cCodCon*/,"BQCRECNO"/*cCpoRecno*/,@nRetorno/*nRetorno*/,/*aCoord*/,/*aSearch*/,"BQC"/*cAlias*/)
	BQC->(DBGoto(nRetorno))
	lRet := .T.
EndIf

Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAjustaPergบ Autor ณ Alexandre Villar   บ Data ณ 24/08/2012  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Ajusta as Perguntas caso as mesmas nใo existam.            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ PLS                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function AjustaPerg( cPerg )

Local aArea 	:= GetArea()
Local aHelpPor	:= {}
Local aHelpEng	:= {}
Local aHelpSpa	:= {}

If Empty(cPerg) .Or. !( ValType(cPerg) == "C" )
	Return()
EndIf

aAdd( aHelpEng, "  ")
aAdd( aHelpSpa, "  ")
                    
aHelpPor := {} ; Aadd( aHelpPor, "Operadora Inicial.")
PutSx1( cPerg, "01","Operadora De","","","mv_ch1","C",4,0,0,"G","","BA0OPE","","","mv_par01","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa )

aHelpPor := {} ; Aadd( aHelpPor, "Operadora Final.")
PutSx1( cPerg, "02","Operadora At้","","","mv_ch2","C",4,0,0,"G","","BA0OPE","","","mv_par02","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa )

aHelpPor := {} ; Aadd( aHelpPor, "Grupo Empresa Inicial.")
PutSx1( cPerg, "03","Grupo De","","","mv_ch3","C",4,0,0,"G","","BG9GRP","","","mv_par03","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa )

aHelpPor := {} ; Aadd( aHelpPor, "Grupo Empresa Final.")
PutSx1( cPerg, "04","Grupo At้","","","mv_ch4","C",4,0,0,"G","","BG9GRP","","","mv_par04","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa )

aHelpPor := {} ; Aadd( aHelpPor, "Contrato Inicial.")
PutSx1( cPerg, "05","Contrato De","","","mv_ch5","C",12,0,0,"G","","BT5CON","","","mv_par05","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa )

aHelpPor := {} ; Aadd( aHelpPor, "Versใo do Contrato Inicial.")
PutSx1( cPerg, "06","Versใo De","","","mv_ch6","C",3,0,0,"G","","","","","mv_par06","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa )

aHelpPor := {} ; Aadd( aHelpPor, "Contrato Final.")
PutSx1( cPerg, "07","Contrato At้","","","mv_ch7","C",12,0,0,"G","","BT5CON","","","mv_par07","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa )

aHelpPor := {} ; Aadd( aHelpPor, "Versใo do Contrato Final.")
PutSx1( cPerg, "08","Versใo At้","","","mv_ch8","C",3,0,0,"G","","","","","mv_par08","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa )

aHelpPor := {} ; Aadd( aHelpPor, "Sub-Contrato Inicial.")
PutSx1( cPerg, "09","Sub-Contrato De","","","mv_ch9","C",9,0,0,"G","","BQCSUB","","","mv_par09","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa )

aHelpPor := {} ; Aadd( aHelpPor, "Versใo do Sub Inicial.")
PutSx1( cPerg, "10","Versใo de","","","mv_chA","C",3,0,0,"G","","","","","mv_par10","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa )

aHelpPor := {} ; Aadd( aHelpPor, "Sub-Contrato Final.")
PutSx1( cPerg, "11","Sub-Contrato At้","","","mv_chB","C",9,0,0,"G","","BQCSUB","","","mv_par11","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa )

aHelpPor := {} ; Aadd( aHelpPor, "Versใo do Sub Final.")
PutSx1( cPerg, "12","Versใo At้","","","mv_chC","C",3,0,0,"G","","","","","mv_par12","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa )

aHelpPor := {} ; Aadd( aHelpPor, "Matrํcula Inicial.")
PutSx1( cPerg, "13","Matrํcula De","","","mv_chD","C",6,0,0,"G","","","","","mv_par13","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa )

aHelpPor := {} ; Aadd( aHelpPor, "Matrํcula Final.")
PutSx1( cPerg, "14","Matrํcula At้","","","mv_chE","C",6,0,0,"G","","","","","mv_par14","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa )

aHelpPor := {} ; Aadd( aHelpPor, "Data de Referencia Inicial")
PutSx1( cPerg, "15","Data De","","","mv_chF","D",8,0,0,"C","","","","","mv_par15","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa )

aHelpPor := {} ; Aadd( aHelpPor, "Data de Referencia Final")
PutSx1( cPerg, "16","Data At้","","","mv_chG","D",8,0,0,"C","","","","","mv_par16","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa )

aHelpPor := {} ; Aadd( aHelpPor, "Modelo de Envio")
PutSx1( cPerg, "17","Modelo de Envio","","","mv_chH","N",1,0,0,"C","","","","","mv_par17","Beneficiแrio","Beneficiแrio","Beneficiแrio","","Associado","Associado","Associado","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa )

aHelpPor := {} ; Aadd( aHelpPor, "Tipo de Processamento")
PutSx1( cPerg, "18","Tipo de Proc.","","","mv_chH","N",1,0,0,"C","","","","","mv_par18","Impressใo","Impressใo","Impressใo","","Arquivo","Arquivo","Arquivo","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa )

RestArea(aArea)

Return()
