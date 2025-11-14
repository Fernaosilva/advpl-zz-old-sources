#INCLUDE "PROTHEUS.CH"

/*/
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡…o    ³GpTabBRA      ³Autor³ Gerado pelo sistema ³ Data ³04/11/2005³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡…o ³Definicao das Tabelas                                       ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Sintaxe   ³                                                            ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Parametros³<Vide Parametros Formais>                                   ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Uso      ³Generico                                                    ³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ/*/
Function GpTabALL()
	Local aRCBHeader:= {}
	Local bExecFunc
	Local cNameFunc	:= ""
	Local lRet	  	:= .T.
	Local nX 		:= 0
	
	/*/
	ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	³ Cabecalho de RCB                                             ³
	ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ/*/
	aAdd(aRCBHeader, { 'Filial','RCB_FILIAL','99','2','0','','€€€€€€€€€€€€€€€','C','SM0   ','','                                                                                                                                ','','',' ','','','.F.' })
	aAdd(aRCBHeader, { 'Codigo','RCB_CODIGO','@!','4','0','NaoVazio() .and. ExistChav("RCB", M->RCB_CODIGO,1) .and. FreeForUse("RCB",M->RCB_CODIGO)','€€€€€€€€€€€€€€ ','C','      ','','                                                                                                                                ','','',' ','','','.F.' })
	aAdd(aRCBHeader, { 'Descricao','RCB_DESC','@!','30','0','NAOVAZIO()','€€€€€€€€€€€€€€ ','C','      ','','                                                                                                                                ','','',' ','','','.F.' })
	aAdd(aRCBHeader, { 'Ordem','RCB_ORDEM','99','2','0','','€€€€€€€€€€€€€€ ','C','      ','','                                                                                                                                ','','','V','','','.F.' })
	aAdd(aRCBHeader, { 'Campos','RCB_CAMPOS','@!','10','0','NaoVazio() .and.  fVerChav("RCB",M->RCB_CAMPOS)','€€€€€€€€€€€€€€ ','C','      ','','                                                                                                                                ','','',' ','','','.F.' })
	aAdd(aRCBHeader, { 'Desc.Campo','RCB_DESCPO','@!','12','0','','€€€€€€€€€€€€€€ ','C','      ','','                                                                                                                                ','','',' ','','','.F.' })
	aAdd(aRCBHeader, { 'Tipo','RCB_TIPO','@!','1','0','NaoVazio() .and. Pertence("NCD")  .and. fChkTipo(M->RCB_TIPO)','€€€€€€€€€€€€€€ ','C','      ','','N=Numerico;C=Caracter;D=Data                                                                                                    ','','Gpea310Valid()',' ','','','.F.' })
	aAdd(aRCBHeader, { 'Tamanho','RCB_TAMAN','999','3','0','NaoVazio() .and. fChkTaman(M->RCB_TAMAN)','€€€€€€€€€€€€€€ ','N','      ','','                                                                                                                                ','','Gpea310Valid()',' ','','','.F.' })
	aAdd(aRCBHeader, { 'Decimal','RCB_DECIMA','99','2','0','fChkDecima(M->RCB_DECIMA)','€€€€€€€€€€€€€€ ','N','      ','','                                                                                                                                ','','Gpea310Valid()',' ','','','.F.' })
	aAdd(aRCBHeader, { 'Picture','RCB_PICTUR','@!','20','0','','€€€€€€€€€€€€€€ ','C','      ','','                                                                                                                                ','','',' ','','','.F.' })
	aAdd(aRCBHeader, { 'Validacao','RCB_VALID','@!','120','0','','€€€€€€€€€€€€€€ ','C','      ','','                                                                                                                                ','','',' ','','','.F.' })
	aAdd(aRCBHeader, { 'Cons.Padrao','RCB_PADRAO','@!','3','0','fConsPadra()','€€€€€€€€€€€€€€ ','C','      ','','                                                                                                                                ','','',' ','','','.F.' })
	aAdd(aRCBHeader, { 'Versäo','RCB_VERSAO','@!','3','0','','€€€€€€€€€€€€€€€','C','      ','','                                                                                                                                ','"001"','','A','','','.F.' })
	
	For nX := 1 To 1
		cNameFunc := "{ || Tab" + StrZero(nX, 3) + "( aRCBHeader )" + " }"
		bExecFunc := &cNameFunc
		Eval(bExecFunc)
	Next nX
Return

/*/
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡…o    ³Tab001      ³Autor³ Gerado pelo sistema ³ Data ³04/11/2005³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡…o ³Definicao de Tabelas da tabela RCB                        ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Sintaxe   ³                                                          ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Parametros³<Vide Parametros Formais>                                 ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Uso      ³Generico                                                  ³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ/*/
Static Function Tab001( aRCBHeader )
	Local aRCBItens	:= {}
	Local aRCCItens	:= {}
	Local cCodigo:= "A001"
	Local cVersao:= "001"
	Local cCliVersao
	Local cFilRCB:= xFilial("RCB")
	Local cFilRCC:= xFilial("RCC")

	DEFAULT aRCBHeader	:= {}
	
	aAdd( aRCBItens, { cFilRCB, cCodigo, "CONFIG. DE CAMPOS DO PORTAL", "01", "CAMPO",		"CAMPO",	"C", 10, 0, "",				"",					"SX3SRA",	cVersao} )
	aAdd( aRCBItens, { cFilRCB, cCodigo, "CONFIG. DE CAMPOS DO PORTAL", "02", "VISUAL",	"VISUALIZA","C",  1, 0, "",				"PERTENCE('AV')",	"",			cVersao} )	
	aAdd( aRCBItens, { cFilRCB, cCodigo, "CONFIG. DE CAMPOS DO PORTAL", "03", "BROWSE",	"EXIBE",	"C",  1, 0, "",				"PERTENCE('SN')",	"",			cVersao} )	

	aAdd( aRCCItens, { cFilRCC, cCodigo, "", "", { "RA_MAT", 		"A", "S"} } )	
	aAdd( aRCCItens, { cFilRCC, cCodigo, "", "", { "RA_NOME", 		"A", "S"} } )	
	aAdd( aRCCItens, { cFilRCC, cCodigo, "", "", { "RA_ENDEREC",	"A", "S"} } )	

	DbSelectArea("RCB")
	DbSetOrder(1)
	
	If DbSeek(cFilRCB + cCodigo)
		cCliVersao := RCB->(RCB_VERSAO)
	Else
		cCliVersao := "__New_Version__"
	EndIF
	
	If cCliVersao != cVersao 
		GravaTabela(aRCBHeader, aRCBItens)
		GravaConteudo(aRCBItens, aRCCItens)
	EndIF	
Return



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³fGravaTab ºAutor  ³Mauricio T. Takakuraº Data ³06/12/2004   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Inclusao de Definicao Tabelas Padroes no RCB                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gpea310.prx                                                 º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/
Static Function GravaTabela(	aRCBHeader,;		// cabecalho da Nova Versao - Arquivo Padrao
								aRCBItens )		// Itens a serem atualizados						
	Local cFilRCB 	:= GdFieldGet("RCB_FILIAL", 1, NIL, aRCBHeader, aRCBItens)
	Local cCodigo 	:= GdFieldGet("RCB_CODIGO", 1, NIL, aRCBHeader, aRCBItens)
	Local cCampo
	Local nFieldPos
	Local nX
	Local nY
	
	/*
	ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	³ Excluir os Itens da Tabela para Incluir posteriormente 	   ³
	ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	DbSelectArea( "RCB" )
	DbSetOrder( 1 )
	DbSeek( cFilRCB + cCodigo )
	
	While !Eof() .and. RCB->( RCB_FILIAL + RCB_CODIGO ) == cFilRCB + cCodigo
		IF RecLock( "RCB" , .F. )
			RCB->( dbDelete() )
			RCB->( MsUnlock() )
		EndIF
		RCB->(dbSkip())
	EndDo

	/*
	ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	³ Incluir os Itens da Definicao Tabelas                  	   ³
	ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	For nX := 1 To Len( aRCBItens )
		IF RCB->( RecLock( "RCB" , .T. ) )
			// gravacao dos campos //
			For nY := 1 To Len(aRCBHeader)
				cCampo 		:= Upper(aRCBHeader[nY, 2])
				nFieldPos	:= RCB->( FieldPos( cCampo ) )
				IF ( nFieldPos > 0 )
					If ( cCampo != "RCB_FILIAL" )
				    	RCB->( FieldPut( nFieldPos , aRCBItens[nX, GdFieldPos ( cCampo , aRCBHeader )] ) )
				    Else
			    		RCB->( FieldPut( nFieldPos , cFilRCB ) )
				    EndIf
				EndIF
			Next nY
			RCB->( MsUnlock() )
		EndIF
	Next nX


Return




Static Function GravaConteudo(	aRCCHeader,;
								aRCCItens)
	Local nX

	For nX	:=	1 to Len(aRCCItens)
		RecLock("RCC", .T.)
		RCC->RCC_FILIAL 	:= aRCCItens[nX, 1]
		RCC->RCC_CODIGO 	:= aRCCItens[nX, 2]
		RCC->RCC_CHAVE		:= aRCCItens[nX, 3]
		RCC->RCC_FIL  		:= aRCCItens[nX, 4]
		RCC->RCC_SEQUEN		:= StrZero(nX, TamSX3("RCC_SEQUEN")[1])
		RCC->RCC_CONTEU		:= MontaConteudo(aRCCItens[nX, 5], aRCCHeader)		
		RCC->(MsUnlock())
	Next nX
Return



Static Function MontaConteudo(aConteudo, aHeader)
	Local xConteudo	:= ""
	Local nCount
	
	For nCount := 1 To Len(aHeader)
		If aHeader[nCount, 7] == "C"
			xConteudo += PadR(	aConteudo[nCount],;
								aHeader[nCount, 8])
		ElseIf aRCCHeader[nCount, 7] == "N"
			xConteudo += Str(	aConteudo[nCount],;
								aHeader[nCount, 8],;
								aHeader[nCount, 9] )
		ElseIf aRCCHeader[nCount, 7] == "D"
			xConteudo += If(	Empty(aConteudo[nCount]),;
									DTOC(aConteudo[nCount]),;
									DTOS(aConteudo[nCount]))
		Endif																				
	Next nCount 
Return xConteudo