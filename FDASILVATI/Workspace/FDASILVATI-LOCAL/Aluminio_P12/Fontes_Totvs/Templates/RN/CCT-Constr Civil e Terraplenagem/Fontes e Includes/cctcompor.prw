#include "protheus.ch"

/*

layout dos arquivos do Compor90

arquivo : dados.txt
Tipo: C - Dados da Obra
registro: 119 caracteres

1-  5 = C๓digo do Projeto     
2-  5 = (desconhecido)
3- 90 = Descri็ใo do Projeto
4- 10 = Data de Cria็ใo    
5-  8 = (Desconhecido)

arquivo : planilha.txt
Tipo: D - Planilha
registro: 167 caracteres
 1-  5 = C๓digo do Projeto
 2-  5 = (desconhecido)
 3-  3 = Nivel do Item 
 4-  3 = C๓digo do Item no nivel 01
 5-  3 = C๓digo do Item no nivel 02
 6-  3 = C๓digo do Item no nivel 03
 7-  3 = C๓digo do Item no nivel 04
 8-  3 = C๓digo do Item no nivel 05
 9-  3 = (Desconhecido)
10- 90 = Descri็ใo do Item
11-  6 = Unidade de Medida
12- 12 = Quantidade do Item
13- 15 = C๓digo do item pai
14-  1 = Identificador ("E"=EDT / "T"=Tarefa)
15- 11 = Produ็ใo Equipe

arquivo : composicoes.txt
Tipo: B - Composi็ใo
registro: 065 caracteres

 1-  5 = C๓digo do Projeto
 2-  5 = (desconhecido)
 3-  3 = C๓digo do Item no nivel 01
 4-  3 = C๓digo do Item no nivel 02
 5-  3 = C๓digo do Item no nivel 03
 6-  3 = C๓digo do Item no nivel 04
 7-  3 = C๓digo do Item no nivel 05
 8-  3 = (Desconhecido)
 9-  6 = C๓digo do Insumo
10-  5 = Quantidade
11- 12 = Indice Produtivo
12- 12 = Indice Improdutivo
13-  1 = Identificador ("I"=Item;"S"=SubItem)

arquivo : insumos.txt
Tipo: A - Insumos
registro: 122 caracteres

 1-  5 = C๓digo do Projeto
 2-  5 = (desconhecido)
 3-  6 = C๓digo do Insumo
 4-  1 = Tipo ("M"=Materiais; "H"=Mใo de Obra; "D"=Deprecia็ใo,"P"=Manuten็ใo)
 5- 50 = Descri็ใo do Insumo
 6-  6 = Unidade de Medida
 7- 12 = Pre็o Insumo
 8- 12 = Pre็o Improdutivo
 9- 13 = Quantidade
10- 11 = (Desconhecido)

Obs.: Na coluna 13 - tamanho 1 contem o identificador do Tipo de Insumo
		"E" -Equipamentos
		"M" - Material
		"H" - Mใo de Obra
		"T" - Transporte
		"S" - Servi็os de Terceiros
		"N" - Material
		"0" - Material
		"P" - Material
		"Q" - Material
		"R" - Material
*/
  
/*
Estrutura dos array's

-- Projeto

	aProject[n][01] // AF8_FILIAL
	aProject[n][02] // AF8_PROJET
	aProject[n][03] // AF8_DESCRI
	aProject[n][04] // AF8_START 
	aProject[n][05] // AF8_DATA
	aProject[n][06] // AF8_REVISA
	aProject[n][07] // AF8_TPPRJ
	aProject[n][08] // AF8_PRJREV
	aProject[n][09] // AF8_CTRUSR
	aProject[n][10] // AF8_FASE
	aProject[n][11] // AF8_RECALC
	aProject[n][12] // AF8_TPCUS
	aProject[n][13] // AF8_CALEND
	aProject[n][14] // AF8_trunca


-- Tarefas

	aTasks[n][01] // C๓digo do Projeto
	aTasks[n][02] // Nivel do Item
	aTasks[n][03] // C๓digo do Item no nivel 01          
	aTasks[n][04] // (Desconhecido)                      
	aTasks[n][05] // Descri็ใo do Item                   
	aTasks[n][06] // Unidade de Medida                   
	aTasks[n][07] // Quantidade do Item                  
	aTasks[n][08] // Item Pai (EDT Pai)                  
	aTasks[n][09] // Identificador ("E"=EDT / "T"=Tarefa)
	aTasks[n][10] // Produ็ใo Equipe                      


-- Composicao das tarefas

	Se Insumo 
		aItem[n][01] // C๓digo do Projeto                  
		aItem[n][02] // C๓digo do Item (nivel 01 a 05)
		aItem[n][03] // (Desconhecido)                      
		aItem[n][04] // C๓digo do Insumo
		aItem[n][05] // Quantidade                          
		aItem[n][06] // Indice Produtivo
		aItem[n][07] // Indice Improdutivo
		aItem[n][08] // Identificador ("I"=Item;"S"=SubItem)

	Item da Composicao
		aComp[n][01]        // C๓digo do Projeto
		aComp[n][02]        // C๓digo da Composicao 
		aComp[n][03][n][01] // (Desconhecido)
		aComp[n][03][n][02] // C๓digo do Insumo
		aComp[n][03][n][03] // Quantidade
		aComp[n][03][n][04] // Indice Produtivo
		aComp[n][03][n][05] // Indice Improdutivo
		aComp[n][03][n][06] // Identificador ("I"=Item;"S"=SubItem)

-- Insumos
	aIns[n][01] // C๓digo do Projeto
	aIns[n][02] // C๓digo do Insumo
	aIns[n][03] // Tipo ("M"=Materiais; "H"=Mใo de Obra; "D"=Deprecia็ใo,"P"=Manuten็ใo)
	aIns[n][04] // Descri็ใo do Insumo
	aIns[n][05] // Unidade de Medida
	aIns[n][06] // Pre็o Insumo
	aIns[n][07] // Pre็o Improdutivo
	aIns[n][08] // Quantidade
	aIns[n][09] // (Desconhecido)
	aIns[n][10] // Identificador do Tipo de Insumo :"E" -Equipamentos;"M" - Material;
	aIns[n][11] // Identificador ("I"=Insumo / "C"=Composi็ใo)

*/

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณCCTComporบAutor  ณAdriano Ueda        บ Data ณ  03/04/04   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Executa a importacao dos arquivos da Compo                 บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Function CCTCompor()
Local lReturn

Local aProject  := {}  // conjunto dos projetos do arquivo importado
Local aTasks    := {}  // conjunto das tarefas EDTs do arquivo importado
Local aComp     := {}  // conjunto das composicoes do arquivo importado
Local aItem     := {}  // conjunto de itens da tarefa( produtos, composicao)
Local aIns      := {}  // conjunto dos insumos do arquivo importado
Local aUM       := {}

Local i         := 0
Local aArea     := GetArea()

/*Local cPath     := "\text\"	
Local aFiles    := {cPath + "dados.txt", cPath + "planilha.txt",;
                    cPath + "composicoes.txt", cPath + "insumos.txt"}*/
Local aProjInfo := {}  // guarda as informacoes do projeto necessarias
                       // para as EDTs e Tarefas

Local aFiles      := {}


Private cCadastro := "Importacao de projeto"
Private lRefresh := .T.
//Private aMemos := {{"AF8_CODMEM", "AF8_OBS"}}

	If !ParamBox({;
	             {6, "Dados:"      , SPACE(254), , "FILE(mv_par01)", "", 90 ,.T., "Arquivo de texto (*.txt) | *.txt"},;
	             {6, "Planilha:"   , SPACE(254), , "FILE(mv_par01)", "", 90 ,.T., "Arquivo de texto (*.txt) | *.txt"},;
	             {6, "Composicoes:", SPACE(254), , "FILE(mv_par01)", "", 90 ,.T., "Arquivo de texto (*.txt) | *.txt"},;
	             {6, "Insumos:"    , SPACE(254), , "FILE(mv_par01)", "", 90 ,.T., "Arquivo de texto (*.txt) | *.txt"};
	             }, "Importacao de arquivos Compor", @aFiles)
		Return .F.
	EndIf
	
    // verificar se existem os arquivos
	// a serem importados, antes de qualquer
	// operacao	
	For i := 1 To Len(aFiles)
		If !File(aFiles[i])
			Alert("O arquivo " + aFiles[i] + " nao existe!")
			
			lReturn := .F.
			Return lReturn
		EndIf		
	Next
  
	Processa({ || aUM := ReadFileUM()                           } ,"Carregando arquivo de unidade de medida ..."  )
	Processa({ || C90LoadPrj(  aFiles[1] ,@aProject)            } ,"Carregando arquivo de Projetos ..."  )
	Processa({ || C90LoadTsk(  aFiles[2] ,@aTasks ,@aUM )       } ,"Carregando arquivo de Tarefas ..."  )
	Processa({ || C90LoadCmp(  aFiles[3] ,@aItem ,@aComp ,@aUM )} ,"Carregando arquivo de Composicao ..."  )
 	Processa({ || C90LoadIns(  aFiles[4] ,@aIns ,@aUM )         } ,"Carregando arquivo de Insumos ..."  )
	Processa({ || RecFileUM( aUM )                              } ,"Atualizando arquivo de unidade de medida ..."  )
	              
	
		
	If Len(aProject) > 0
		
		// importa um projeto por vez,
		// ja incluindo as tarefas e EDTs
		For i := 1 To Len(aProject)
			
			// altera o titulo
			//cCadastro := "Importando projeto - " + AllTrim(Str(i)) + " de " + AllTrim(Str(Len(aProject)))
			cCadastro := "Importando projeto"
			
			// se o projeto foi salvo
			If SaveProj(@aProject[i])

				// inclui as EDTs/tarefas
				Processa({ || SaveTasks(aProject[i], aTasks ,aIns, aComp ,aItem )}, "Importando tarefas. Aguarde...")
				                                                                                                               
				dbSelectArea("AF8")
				AF8->(dbSetOrder(1))
				If AF8->(MSSeek( aProject[I][01] + aProject[I][02] + aProject[I][03] ))
					Pms200AEDT()
				EndIf 
			EndIf
		Next
	Else
		Alert("Nao ha projetos para serem importados.")
		lReturn := .F.
	EndIf
	
	restArea(aArea)
	
	Alert("Importacao finalizada!")
	
Return lReturn

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณC90LoadPrj บAutor  ณAdriano Ueda        บ Data ณ  03/03/04   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Carrega o conteudo do arquivo dados.txt em um array, que   บฑฑ
ฑฑบ          ณ armazenara as informacoes de um projeto                    บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณ cFile    - arquivo que sera lido na importacao             บฑฑ
ฑฑบ          ณ aProject - array a ser carregado                           บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function C90LoadPrj(cFile, aProject)
Local lReturn  := .T.            // retorno da funcao
Local nHandle  := 0              // handle do arquivo cFile
Local nLength  := 110            // tamanho do registro
Local cBuffer  := Space(nLength) // buffer para leitura do arquivo
Local aTemp    := {}             // buffer para montagem do projeto
Local nLastPos := 0              // posicao do ultimo byte do arquivo
Local nPos     := 0              // posicao atual do ponteiro do arquivo

	If File(cFile)

		// abre o arquivo
		nHandle := FOpen(cFile, 0 + 16) // FO_READ + FO_EXCLUSIVE

		// se nao ocorreu nenhum erro
		// na abertura do arquivo		
		If FError() == 0 // Success
			// posiciona o ponteiro de arquivo
			// no final do arquivo
			nLastPos := FSeek(nHandle, 0, 2)
		
			// posiciona o ponteiro de arquivo
			// no inicio do arquivo
			nPos := FSeek(nHandle, 0, 0) // FS_SET

			ProcRegua(nLastPos/nLength)	
	
			Do While FError() == 0 .And. nPos < nLastPos
			
				// verifica se o arquivo foi lido corretamente
				If FRead(nHandle, @cBuffer, nLength) == nLength .And. FError() == 0 

					// cria um array com as informacoes do projeto
					aTemp := {}
          
					aAdd(aTemp, xFilial("AF8"))                 // AF8_FILIAL
					aAdd(aTemp, SubStr(cBuffer,  01, 05 ))      // AF8_PROJET
					aAdd(aTemp, SubStr(cBuffer,  11, 90))       // AF8_DESCRI
					aAdd(aTemp, CToD(SubStr(cBuffer, 101, 10))) // AF8_START 
					aAdd(aTemp, CriaVar("AF8_DATA", .T.))       // AF8_DATA
					aAdd(aTemp, CriaVar("AF8_REVISA", .T.))     // AF8_REVISA
					aAdd(aTemp, CriaVar("AF8_TPPRJ",  .T.))     // AF8_TPPRJ
					aAdd(aTemp, CriaVar("AF8_PRJREV", .T.))     // AF8_PRJREV
					aAdd(aTemp, CriaVar("AF8_CTRUSR", .T.))     // AF8_CTRUSR
					aAdd(aTemp, CriaVar("AF8_FASE"  , .T.))     // AF8_FASE
					If AF8->(FieldPos("AF8_RECALC")) > 0
						aAdd(aTemp, CriaVar("AF8_RECALC", .T.))     // AF8_RECALC
					Else          
						aAdd(aTemp, "")
					EndIf
					aAdd(aTemp, CriaVar("AF8_TPCUS ", .T.))     // AF8_TPCUS
					//aAdd(aTemp, CriaVar("AF8_OBS"   , .T.))     // AF8_OBS
					
					// campo preenchidos pelo usuario, em SaveProj()
					aAdd(aTemp, CriaVar("AF8_CALEND", .T.))     // AF8_CALEND					
					If (AF8->(FieldPos("AF8_TRUNCA")) > 0) 
						aAdd(aTemp, CriaVar("AF8_TRUNCA", .T.))     // AF8_TRUNCA
					Else
						aAdd(aTemp, "1")
					EndIf
					
					aAdd(aProject, aTemp)
				EndIf
				
				// pula os caracteres de CRLF,
				// assumindo Chr(13) + Chr(10),
				// formato Windows
				nPos := FSeek(nHandle, 2, 1) 
				IncProc(nPos/nLength)
			EndDo

			// fechar o arquivo		
			FClose(nHandle)
			
		Else
			lReturn := .F.
		EndIf	

	Else
		lReturn := .F.
	EndIf	
	
Return lReturn


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณC90LoadTskบAutor  ณAdriano Ueda        บ Data ณ  03/03/04   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Carrega o conteudo do arquivo planilha.txt em array, que   บฑฑ
ฑฑบ          ณ armazenara as informacoes das tarefas de um projeto        บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณ cFile    - arquivo que sera lido na importacao             บฑฑ
ฑฑบ          ณ aTasks   - array que contera as informacoes das tarefas    บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function C90LoadTsk(cFile, aTasks ,aUM )
Local lReturn  := .T.            // retorno da funcao
Local nHandle  := 0              // handle do arquivo cFile
Local nLength  := 166            // tamanho do registro
Local cBuffer  := Space(nLength) // buffer para leitura do arquivo
Local aTemp    := {}             // buffer para montagem do projeto
Local nLastPos := 0              // posicao do ultimo byte do arquivo
Local nPos     := 0              // posicao atual do ponteiro do arquivo

	If File(cFile)

		// abre o arquivo
		nHandle := FOpen(cFile, 0 + 16) // FO_READ + FO_EXCLUSIVE

		// se nao ocorreu nenhum erro
		// na abertura do arquivo		
		If FError() == 0 // Success
			// posiciona o ponteiro de arquivo
			// no final do arquivo
			nLastPos := FSeek(nHandle, 0, 2)
		
			// posiciona o ponteiro de arquivo
			// no inicio do arquivo
			nPos := FSeek(nHandle, 0, 0) // FS_SET

			ProcRegua(nLastPos/nLength)	
	
			Do While FError() == 0 .And. nPos < nLastPos
            	
				// verifica se o arquivo foi lido corretamente
				If FRead(nHandle, @cBuffer, nLength) == nLength .And. FError() == 0 

					aTemp := {}

					aAdd(aTemp, SubStr(cBuffer,  01, 05))                     // C๓digo do Projeto
					aAdd(aTemp, SubStr(cBuffer,  11, 03))                     // Nivel do Item
					                                                          
					// AF9_TAREFA                                             
					aAdd(aTemp, padl(AllTrim(SubStr(cBuffer, 14, 03)),3,"0") + ;          // C๓digo do Item no nivel 01          
					            padl(AllTrim(SubStr(cBuffer, 17, 03)),3,"0") + ;          // C๓digo do Item no nivel 02          
					            padl(AllTrim(SubStr(cBuffer, 20, 03)),3,"0") + ;          // C๓digo do Item no nivel 03          
					            padl(AllTrim(SubStr(cBuffer, 23, 03)),3,"0") + ;          // C๓digo do Item no nivel 04          
					            padl(AllTrim(SubStr(cBuffer, 26, 03)),3,"0"))             // C๓digo do Item no nivel 05
					                                                          
					aAdd(aTemp, SubStr(cBuffer,  29, 03))                     // (Desconhecido)                      
					aAdd(aTemp, SubStr(cBuffer,  32, 90))                     // Descri็ใo do Item                   
					
					aAdd(aTemp, SeekUM( SubStr(cBuffer, 122, 06) ,@aUM ) )    // Unidade de Medida                   
					aAdd(aTemp, SubStr(cBuffer, 128, 12))                     // Quantidade do Item                  
					                                                          
					// AF9_EDTPAI                                             
					aAdd(aTemp, padl(AllTrim(SubStr(cBuffer, 140, 03)),3,"0") + ;         // C๓digo do Item Pai no nivel 01          
					            padl(AllTrim(SubStr(cBuffer, 143, 03)),3,"0") + ;         // C๓digo do Item Pai no nivel 02          
					            padl(AllTrim(SubStr(cBuffer, 146, 03)),3,"0") + ;         // C๓digo do Item Pai no nivel 03          
					            padl(AllTrim(SubStr(cBuffer, 149, 03)),3,"0") + ;         // C๓digo do Item Pai no nivel 04          
					            padl(AllTrim(SubStr(cBuffer, 152, 03)),3,"0"))            // C๓digo do Item Pai no nivel 05          
					
					aAdd(aTemp, SubStr(cBuffer, 155, 01))                     // Identificador ("E"=EDT / "T"=Tarefa) 
					aAdd(aTemp, SubStr(cBuffer, 156, 11))                     // Produ็ใo Equipe
					
					aAdd(aTasks, aTemp)
				EndIf
				
				// pula os caracteres de CRLF,
				// assumindo Chr(13) + Chr(10),
				// formato Windows
				nPos := FSeek(nHandle, 2, 1) 
				IncProc(nPos/nLength)
			EndDo
			
			// fechar o arquivo		
			FClose(nHandle)
			
		Else
			lReturn := .F.
		EndIf
		
	Else
		lReturn := .F.
	EndIf
		
Return lReturn


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณC90LoadCmp บAutor  ณAdriano Ueda        บ Data ณ  03/03/04   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Carrega o conteudo do arquivo composicoes.txt em array, queบฑฑ
ฑฑบ          ณ armazenara as informacoes das composicoes de um projeto    บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณ cFile    - arquivo que sera lido na importacao             บฑฑ
ฑฑบ          ณ aComp    - array que contera as informacoes das composicoesบฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function C90LoadCmp(cFile, aItem ,aComp ,aUM )
Local lReturn  := .T.            // retorno da funcao
Local nHandle  := 0              // handle do arquivo cFile
Local nLength  := 64             // tamanho do registro
Local cBuffer  := Space(nLength) // buffer para leitura do arquivo
Local aTemp    := {}             // buffer para montagem do projeto
Local nLastPos := 0              // posicao do ultimo byte do arquivo
Local nPos     := 0              // posicao atual do ponteiro do arquivo
Local cCodComp := 0              // C๓digo da composicao
Local nPosComp := 0              // Posicao da composicao no array

	If File(cFile)

		// abre o arquivo
		nHandle := FOpen(cFile, 0 + 16) // FO_READ + FO_EXCLUSIVE

		// se nao ocorreu nenhum erro
		// na abertura do arquivo		
		If FError() == 0 // Success

			// posiciona o ponteiro de arquivo
			// no final do arquivo
			nLastPos := FSeek(nHandle, 0, 2)
		
			// posiciona o ponteiro de arquivo
			// no inicio do arquivo
			nPos := FSeek(nHandle, 0, 0) // FS_SET

			ProcRegua(nLastPos/nLength)	
	
			Do While FError() == 0 .And. nPos < nLastPos
			
				// verifica se o arquivo foi lido corretamente
				If FRead(nHandle, @cBuffer, nLength) == nLength .And. FError() == 0 
					// Item da tarefa
					IF SubStr(cBuffer, 64, 01) == "I"
						aTemp := {}
						
						aAdd(aTemp, SubStr(cBuffer, 01, 05))             // C๓digo do Projeto                  
						
						aAdd(aTemp, padl(AllTrim(SubStr(cBuffer, 11, 03)),3,"0") + ; // C๓digo do Item no nivel 01          
						            padl(AllTrim(SubStr(cBuffer, 14, 03)),3,"0") + ; // C๓digo do Item no nivel 02          
						            padl(AllTrim(SubStr(cBuffer, 17, 03)),3,"0") + ; // C๓digo do Item no nivel 03          
						            padl(AllTrim(SubStr(cBuffer, 20, 03)),3,"0") + ; // C๓digo do Item no nivel 04          
						            padl(AllTrim(SubStr(cBuffer, 23, 03)),3,"0"))  ; // C๓digo do Item no nivel 05          
						
						aAdd(aTemp, SubStr(cBuffer, 26, 03))             // (Desconhecido)                      
						aAdd(aTemp, SubStr(cBuffer, 29, 06))             // C๓digo do Insumo                    
						aAdd(aTemp, SubStr(cBuffer, 35, 05))             // Quantidade                          
						aAdd(aTemp, SubStr(cBuffer, 40, 12))             // Indice Produtivo
						aAdd(aTemp, SubStr(cBuffer, 52, 12))             // Indice Improdutivo
						aAdd(aTemp, SubStr(cBuffer, 64, 01))             // Identificador ("I"=Item;"S"=SubItem)
						                                         
						aAdd(aItem ,aTemp)
						
					// Item da Composicao
					ElseIf SubStr(cBuffer, 64, 01) == "S"
						
						// Codigo da composicao
						cCodComp := AllTrim(SubStr(cBuffer, 11, 18))
						
						nPosComp := aScan( aComp, { |x| x[02]== cCodComp })
						
						If nPosComp > 0
							aTemp := aComp[nPosComp]
						Else
							aTemp := {}
							aAdd(aTemp, SubStr(cBuffer, 01, 05))         // C๓digo do Projeto
							aAdd(aTemp, cCodComp)                        // C๓digo da Composicao 
							aAdd(aTemp, {} )
							
						EndIf
						
						aAdd(aTemp[3],{ SubStr(cBuffer, 26, 03) ;          // (Desconhecido
						               ,SubStr(cBuffer, 29, 06) ;          // C๓digo do Insumo
						               ,SubStr(cBuffer, 35, 05) ;          // Quantidade
						               ,SubStr(cBuffer, 40, 12) ;          // Indice Produtivo
						               ,SubStr(cBuffer, 52, 12) ;          // Indice Improdutivo
						               ,SubStr(cBuffer, 64, 01) })         // Identificador ("I"=Item;"S"=SubItem)
						
						If nPosComp > 0
							aComp[nPosComp] := aTemp
						Else
							aAdd(aComp, aTemp)
						EndIf
						
					EndIF
				EndIf
				
				// pula os caracteres de CRLF,                                                                                      
				// assumindo Chr(13) + Chr(10),                
				// formato Windows                             
				nPos := FSeek(nHandle, 2, 1)                                                       
				IncProc(nPos/nLength)				
			EndDo
			
			// fechar o arquivo		
			FClose(nHandle)
			
		Else
			lReturn := .F.
		EndIf
		
	Else
		lReturn := .F.
	EndIf
		
Return lReturn


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณC90LoadIns  บAutor  ณAdriano Ueda        บ Data ณ  03/03/04   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Carrega o conteudo do arquivo insumos.txt em array, que    บฑฑ
ฑฑบ          ณ armazenara as informacoes das tarefas de um projeto        บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณ cFile    - arquivo que sera lido na importacao             บฑฑ
ฑฑบ          ณ aIns     - array que contera as informacoes dos insumos    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function C90LoadIns(cFile, aIns ,aUM )
Local lReturn  := .T.            // retorno da funcao
Local nHandle  := 0              // handle do arquivo cFile
Local nLength  := 121            // tamanho do registro
Local cBuffer  := Space(nLength) // buffer para leitura do arquivo
Local aTemp    := {}             // buffer para montagem do projeto
Local nLastPos := 0              // posicao do ultimo byte do arquivo
Local nPos     := 0              // posicao atual do ponteiro do arquivo

	If File(cFile)

		// abre o arquivo
		nHandle := FOpen(cFile, 0 + 16) // FO_READ + FO_EXCLUSIVE

		// se nao ocorreu nenhum erro
		// na abertura do arquivo		
		If FError() == 0 // Success

			// posiciona o ponteiro de arquivo
			// no final do arquivo
			nLastPos := FSeek(nHandle, 0, 2)
		
			// posiciona o ponteiro de arquivo
			// no inicio do arquivo
			nPos := FSeek(nHandle, 0, 0) // FS_SET

			ProcRegua(nLastPos/nLength)
	
			Do While FError() == 0 .And. nPos < nLastPos
			
				// verifica se o arquivo foi lido corretamente
				If FRead(nHandle, @cBuffer, nLength) == nLength .And. FError() == 0 

					aTemp := {}

					aAdd(aTemp, SubStr(cBuffer,  01, 05))                   // C๓digo do Projeto
					aAdd(aTemp, SubStr(cBuffer,  11, 06))                   // C๓digo do Insumo
					aAdd(aTemp, SubStr(cBuffer,  17, 01))                   // Tipo ("M"=Materiais; "H"=Mใo de Obra; "D"=Deprecia็ใo,"P"=Manuten็ใo)
					aAdd(aTemp, SubStr(cBuffer,  18, 50))                   // Descri็ใo do Insumo
					aAdd(aTemp, SeekUM( SubStr(cBuffer, 68, 06) ,@aUM ))    // Unidade de Medida
					
					aAdd(aTemp, SubStr(cBuffer,  74, 12))                   // Pre็o Insumo
					aAdd(aTemp, SubStr(cBuffer,  86, 12))                   // Pre็o Improdutivo
					aAdd(aTemp, SubStr(cBuffer,  98, 13))                   // Quantidade
					aAdd(aTemp, SubStr(cBuffer, 111, 11))                   // (Desconhecido)
					aAdd(aTemp, SubStr(cBuffer,  13,  1))                   // Identificador do Tipo de Insumo :"E" -Equipamentos;"M" - Material;
					aAdd(aTemp, SubStr(cBuffer,  11, 01))                   // Identificador ("I"=Insumo / "C"=Composi็ใo)
					aAdd(aIns, aTemp)
				EndIf

				// pula os caracteres de CRLF,
				// assumindo Chr(13) + Chr(10),
				// formato Windows
				nPos := FSeek(nHandle, 2, 1) 
				IncProc(nPos/nLength)
				
			EndDo

			// fechar o arquivo		
			FClose(nHandle)
			
		Else
			lReturn := .F.
		EndIf
		
	Else
		lReturn := .F.
	EndIf
	
Return lReturn

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณSaveProj  บAutor  ณAdriano Ueda        บ Data ณ  03/03/04   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Salva as informacoes do projeto na base                    บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณ aProject - array que contem as informacoes do projeto      บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function SaveProj(aProject)
Local lReturn  := .T.
Local aAreaAF8 := AF8->(GetArea())

	dbSelectArea("AF8")		
	AF8->(dbSetOrder(1))  // AF8_FILIAL + AF8_PROJET + AF8_DESCRI
	
	// se o projeto ja existir, ignorar
	If MsSeek(AF8->(aProject[01] + aProject[02]))
		Alert("O projeto " + AllTrim(aProject[02]) + " - " + ;
		       AllTrim(aProject[03]) + " nao pode ser importado, " + ;
		       "pois ja existe na base de dados.")
		lReturn := .F.
	Else		       
	
		// inclui um novo projeto com o
		// codigo importado
		RecLock("AF8", .T.)
	
			AF8->AF8_FILIAL := aProject[01]
			AF8->AF8_PROJET := aProject[02]
			AF8->AF8_DESCRI := aProject[03]
			AF8->AF8_START  := aProject[04]
			AF8->AF8_DATA   := aProject[05]
			AF8->AF8_REVISA := aProject[06]
			AF8->AF8_TPPRJ  := aProject[07]
			AF8->AF8_PRJREV := aProject[08]
			AF8->AF8_CTRUSR := aProject[09]
			AF8->AF8_FASE   := aProject[10]
			If AF8->(FieldPos("AF8_RECALC")) > 0
				AF8->AF8_RECALC := aProject[11]
			EndIf
			AF8->AF8_TPCUS  := aProject[12]
	
		MsUnlock()
	
		If AxAltera("AF8", AF8->(Recno()), 4, , , ,"Pms200Ok()", ,"Pms200Atu()") <> 1
			Alert("O projeto " + AllTrim(aProject[02]) + " - " + ;
			       AllTrim(aProject[03]) + " nao pode ser importado, " + ;
			       "pois foi a inclusao foi cancelada pelo usuario.")
			       
			RecLock("AF8", .F., .T.)
				AF8->(dbDelete())
			MsUnlock()
			
			// passa para o proximo projeto
			AF8->(RestArea(aAreaAF8))
			lReturn := .F.
			
		Else
			// recarrega com as informacoes preenchidas
			// pelo usuario
			aProject[01] := AF8->AF8_FILIAL
			aProject[02] := AF8->AF8_PROJET
			aProject[03] := AF8->AF8_DESCRI
			aProject[04] := AF8->AF8_START 
			aProject[05] := AF8->AF8_DATA
			aProject[06] := AF8->AF8_REVISA
			aProject[07] := AF8->AF8_TPPRJ
			aProject[08] := AF8->AF8_PRJREV
			aProject[09] := AF8->AF8_CTRUSR
			aProject[10] := AF8->AF8_FASE
			
			If AF8->(FieldPos("AF8_RECALC")) > 0
				aProject[11] := AF8->AF8_RECALC
			Else                               
				aProject[11] := "1"
			EndIf
			
			aProject[12] := AF8->AF8_TPCUS
			aProject[13] := AF8->AF8_CALEND
			If (AF8->(FieldPos("AF8_TRUNCA")) > 0) .AND. (AF8->AF8_TRUNCA=="2")
				aProject[14] := "2" // arredonda
			Else
				aProject[14] := "1" // trunca
			EndIf
			
		EndIf
		
	EndIf
	AF8->(RestArea(aAreaAF8))
	
Return lReturn


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณSaveTasks บAutor  ณAdriano Ueda        บ Data ณ  03/03/04   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Salva as tarefas/EDTs de um projeto armazendas em aTask    บฑฑ
ฑฑบ          ณ na base                                                    บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณ aProject - informacoes do projeto                          บฑฑ
ฑฑบ          ณ aTasks   - array que contera as informacoes das tarefas    บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function SaveTasks(aProject, aTasks ,aIns, aComp ,aItem )
Local lReturn  := .T.
Local i        := 0
Local aAreaAF9 := AF9->(GetArea())
Local aAreaAFC := AF9->(GetArea())
Local aTask    := {}               // array temporario, para facilitar a indexacao
Local aHora    := {}
Local aEDTs    := {}
Local aTarefas := {}
Local cEDTPai  := ""
Local nPos     := 0
Local nAF9Dec  := TamSX3("AF9_QUANT")[2]
	  
	
	cEDTPai := aProject[02]
	
	ProcRegua(Len(aTasks))	
	
	For i := 1 To Len(aTasks)
	
		IncProc()
		
		// array temporario, para facilitar a indexacao
		aTask := aClone(aTasks[i])
        
		If AllTrim(aTask[01]) == AllTrim(aProject[02])
			aTask[1]     := padr( aTask[1]     ,TamSX3("AF9_PROJET")[1])
			aProject[06] := padr( aProject[06] ,TamSX3("AF9_REVISA")[1])
			
			dbSelectArea("AF9")
			AF9->(dbSetOrder(1))  // AF9_FILIAL + AF9_PROJET + AF9_REVISA + AF9_TAREFA
			//If AF9->(MsSeek(xFilial("AF9") + aTask[01] + aProject[06] + aTask[03]))
			//	Alert("A tarefa " + AllTrim(aTask[03]) + ;
			//	      " nao pode ser importada pois ja existe " + ;
			//	      "no banco de dados!")
			//Else
			
			nPos := aScan( aEDTs ,{|aEDT| aEDT[1] == aTask[08] } )
			If nPos > 0 
				cEDTPai := aEDTs[nPos][2]
			Else
				cEDTPai := aTask[01]
			EndIf
			
			cEDTPai := padr( cEDTPai ,TamSX3("AFC_EDT")[1])
			
				Do Case
					Case aTask[09] == "T"  // Tarefa
						// Caso nao encontre a EDTPai.
						// Verifica se a EDT Pai referenciada nใo ้ uma tarefa, 
						// se for trata como tarefa no mesmo nivel, 
						// caso contrario assume que esta abaixo da EDT Projeto
						If nPos <= 0 .AND. aTask[02] <> "001"
							nPos := aScan( aTarefas ,{|aTarefa| aTarefa[1] == aTask[08] } )
							If nPos > 0 
								cEDTPai   := aTarefas[nPos][2]    
								aTask[02] := aTarefas[nPos][3]
							Else
								cEDTPai := aTask[01]
							EndIf
						EndIf
						
						// calcula a hora inicial e final do projeto,
						// considerando o calendario e as excecoes
						aHora := PMSDTaskF(aProject[05], "00:00", aProject[13], 0, aProject[02])
				
						RecLock("AF9", .T.)
						
							AF9->AF9_FILIAL := xFilial("AF9")
							
							AF9->AF9_PROJET := aTask[01]
							AF9->AF9_NIVEL  := soma1(aTask[02])
							AF9->AF9_TAREFA := PmsNumAF9(aTask[01] ,aProject[06] ,aTask[02] ,cEDTPai)
							AF9->AF9_DESCRI := aTask[05]   
							AF9->AF9_UM     := ""
							AF9->AF9_QUANT  := VAL(aTask[07]) 
							                                
							AF9->AF9_EDTPAI := cEDTPai
							
							AF9->AF9_REVISA := aProject[06]
							AF9->AF9_CALEND := aProject[13]
							AF9->AF9_FINISH := aProject[04]
							
							AF9->AF9_EMAIL  := "2"
							AF9->AF9_HDURAC := 0
							AF9->AF9_HUTEIS := 0
							
							        
							AF9->AF9_START  := aProject[04]
							AF9->AF9_FINISH := aProject[04]
							        
							AF9->AF9_HORAI  := aHora[02]
							AF9->AF9_HORAF  := aHora[04]
						MsUnlock()
					
						aAdd( aTarefas ,{aTask[03] ,AF9->AF9_TAREFA ,AF9->AF9_NIVEL} )
						
						// Carrega os insumos da tarefa
						SaveIns(aTask[01] ,aProject[06] ,aTask[03] ,AF9->AF9_TAREFA ,AF9->AF9_QUANT ,aIns, aComp ,aItem ,aProject[14] )
						
						// atualiza os custos das EDTs pais
						//PMSAvalTrf("AF9", 1)
							
					Case aTask[09] == "E"  // EDT
						RecLock("AFC", .T.)
		        
							AFC->AFC_FILIAL := xFilial("AFC")
							AFC->AFC_PROJET := aTask[01]
							AFC->AFC_NIVEL  := soma1(aTask[02])
							AFC->AFC_EDT    := PmsNumAFC(aTask[01] ,aProject[06] ,aTask[02],cEDTPai)
							AFC->AFC_DESCRI := aTask[05]          
							// existe apenas um nivel para a EDT
							// e deve estar abaixo apenas da EDT
							// principal
							AFC->AFC_EDTPAI := cEDTPai
							AFC->AFC_REVISA := aProject[06]
							AFC->AFC_CALEND := aProject[13]
							AFC->AFC_START  := aProject[04]
							AFC->AFC_FINISH := aProject[04]
							AFC->AFC_HDURAC := 0
							AFC->AFC_HUTEIS := 0
							
						MsUnlock()                
					
						aAdd( aEDTs ,{aTask[03],AFC->AFC_EDT} )
						
					Otherwise					
						Alert("Posi็ใo [09] nใo identificada: " + aTask[09] )
				EndCase
			//EndIf
		EndIf
	Next
  
	AF9->(RestArea(aAreaAF9))
	AFC->(RestArea(aAreaAFC))
	
Return lReturn


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณSaveIns   บAutor  ณAdriano Ueda        บ Data ณ  03/03/04   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Salva os insumos de um projeto armazendas em aIns, aComp   บฑฑ
ฑฑบ          ณ na base                                                    บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณ cFile    - arquivo que sera lido na importacao             บฑฑ
ฑฑบ          ณ aIns     - array que contera os insumos das tarefas        บฑฑ
ฑฑบ          ณ aComp    - array que contera as composicoes das tarefas    บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function SaveIns( cCodProj ,cRevisa ,cOldCodTrf ,cNewCodTrf ,nQtdAF9 ,aIns, aComp ,aItem ,cTrunca )
Local lReturn := .T.
Local i       := 0
Local aTempI  := {}  // array temporario para facilitar indexacao
Local nPos    := 0
Local nPosIns := 0

Local aAreaSB1 := {}
Local aAreaAFA := {}
Local aAreaAFB := {}
Local aAreaAF9 := {}

Local aHora    := {}

Local cLastItem := "00"

Local aTrfIt := {}
Local nAFADec  := TamSX3("AFA_QUANT")[2]
Local nAFADec1 := TamSX3("AFA_HRPROD")[2]
Local nAFADec2 := TamSX3("AFA_HRIMPR")[2]

	cCodProj   := padr( cCodProj   ,TamSX3("AF9_PROJET")[1])
	cRevisa    := padr( cRevisa    ,TamSX3("AF9_REVISA")[1])
	cNewCodTrf := padr( cNewCodTrf ,TamSX3("AF9_TAREFA")[1])

	aAreaSB1 := SB1->(GetArea())
	aAreaAFA := AFA->(GetArea())
	aAreaAFB := AFB->(GetArea())
	aAreaAF9 := AF9->(GetArea())
	
	PmsNewProc()

	aeval( aItem ,{|aIt| iIf(aIt[02] == cOldCodTrf ,aAdd( aTrfIt,aIt ),NIL) } )

	// Varre os itens da tarefa
	For i := 1 to Len(aTrfIt)
	
		cLastItem := "00"
		
		dbSelectArea("AFA")
		dbSetOrder(1)  // AFA_FILIAL + AFA_PROJET + AFA_REVISA + AFA_TAREFA + AFA_ITEM
		
		// procura pelo ultimo item nesta tarefa
		// para descobrir o codigo do proximo item
		If AFA->(MsSeek(xFilial("AFA") + cCodProj + cRevisa + cNewCodTrf))
			Do While !AFA->(Eof()) .And. AFA->AFA_FILIAL == xFilial("AFA") .And. ;
			                             AllTrim(AFA->AFA_PROJET) == AllTrim(cCodProj)   .And. ;
			                             AllTrim(AFA->AFA_REVISA) == AllTrim(cRevisa)    .And. ;
			                             AllTrim(AFA->AFA_TAREFA) == AllTrim(cNewCodTrf)
			    cLastItem := AFA->AFA_ITEM
				AFA->(dbSkip())
			EndDo
		EndIf
		
		aTmpIt := aclone(aTrfIt[i])
		
		// procura o produto/Composicao nos insumos
		nPosIns := aScan( aIns ,{|x|x[2]== aTmpIt[04] })

		dbSelectArea("AF9")
		dbSetOrder(1)  // AF9_FILIAL + AF9_PROJET + AF9_REVISA + AF9_TAREFA
		
		// verifica se a tarefa existe no AF9
		// e posiciona no registro para utilizar
		// as datas da tarefa
		If AF9->(MsSeek(xFilial("AF9") + cCodProj + cRevisa + cNewCodTrf))
			
			// SE ้ um insumo
			If left(aTmpIt[04],1) == "I"
			
				////////////////////////////////////////////////////
				// aTmpIt[04]  == aProduto[2] <- aIns[nPosIns][2] //
				////////////////////////////////////////////////////
            
				aProduto := aClone(aIns[nPosIns])

				If ExistBlock("CCTCOD")
					aRet := ExecBlock("CCTCOD", .F. , .F., {aProduto}) 
					If ValType(aRet) == "A"
						aProduto := aClone(aRet)
					EndIf
				EndIf
					
				dbSelectArea("SB1")
				dbSetOrder(1)
				// verifica se o produto ja existe
				If ! SB1->(MsSeek(xFilial("SB1") + aProduto[2]))
					
					// senao existe, acrescenta
					Reclock("SB1", .T.)
						SB1->B1_FILIAL := xFilial("SB1")
						SB1->B1_COD    := aProduto[2]
						SB1->B1_DESC   := aProduto[4]
						SB1->B1_UM     := aProduto[5]
						SB1->B1_LOCPAD := "01"          // TODO
						SB1->B1_MCUSTD := "1"           // MOEDA 1
						SB1->B1_PRV1   := Val(aProduto[6])
						SB1->B1_CUSTD  := Val(aProduto[6])
						SB1->B1_UCALSTD:= date()
						SB1->B1_ATIVO  := CriaVar("B1_ATIVO", .T.)
					MsUnlock()
				EndIf
				
				Reclock("AFA", .T.)
					AFA->AFA_FILIAL := xFilial("AFA")
					AFA->AFA_PROJET := cCodProj
					AFA->AFA_REVISA := cRevisa
					AFA->AFA_TAREFA := cNewCodTrf
					
					// retorna 1 para nao tornar cadastrar
					// uma quantidade invalida
					AFA->AFA_QUANT  :=  Val(aTmpIt[06]) 
					
					AFA->AFA_PRODUT := aProduto[2]
					AFA->AFA_MOEDA  := CriaVar("AFA_MOEDA", .T.)
					AFA->AFA_DATPRF := date()
					AFA->AFA_ITEM   := Soma1(cLastItem)
					
					AFA->AFA_START  := AF9->AF9_START
					AFA->AFA_FINISH := AF9->AF9_FINISH
					AFA->AFA_HORAI  := AF9->AF9_HORAI           
					AFA->AFA_HORAF  := AF9->AF9_HORAF
					
					// campos do template CCT
					AFA->AFA_CUSTD  := Val(aProduto[6]) + (Val(aProduto[6]) * GetEncProj(AFA->AFA_PROJET, AFA->AFA_TAREFA) / 100)  
					AFA->AFA_CUSPRD := Val(aProduto[6])
					AFA->AFA_CUSIMP := Val(aProduto[7])
					AFA->AFA_HRPROD := 1
					AFA->AFA_HRIMPR := Val(aTmpIt[07]) 
					
				MsUnlock()
				
				//PmsAvalAFA("AFA", 1)
			
			// Se for Composicao
			Else
				ImpCadComp( aTmpIt[04] ,aComp ,aIns ,cTrunca )
				If GetMv("MV_PMSCUST") == "2"
					ImpComp( aTmpIt[04] , Val(aTmpIt[06])  ,cCodProj,cRevisa,cNewCodTrf ,cLastItem,,.F.,.T.)
				Else
					ImpComp( aTmpIt[04] ,nQtdAF9*Val(aTmpIt[06]),cCodProj,cRevisa,cNewCodTrf ,cLastItem,,.F.,.T.)
				EndIf
			Endif
			
		Else
			Alert("O insumo " + AllTrim(aTmpIt[04]) + " - " +aIns[nPosIns][4] + ;
			      " nao pode ser associado com a tarefa " + ;
			      AllTrim(cNewCodTrf) + ", pois a mesma nใo existe.")
			      
		EndIf
		
	Next i

	RestArea(aAreaSB1)	
	RestArea(aAreaAFA)	
	RestArea(aAreaAFB)	
	RestArea(aAreaAF9)	
	
Return lReturn


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณImpCadCompบAutor  ณReynaldo Miyashita  บ Data ณ  27.10.2004 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Inclui a composicao no cadastro de composicao              บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณ cCodComp - arquivo que sera lido na importacao             บฑฑ
ฑฑบ          ณ aComp    - array que contera os insumos e as composicoes   บฑฑ
ฑฑบ          ณ            nas tarefas                                     บฑฑ
ฑฑบ          ณ aIns     - array que contera os insumos do projeto         บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function ImpCadComp( cCodComp ,aComp ,aIns ,cTrunca )
Local nCount    := 0
Local cLastItem := ""
Local cSubComp  := ""
Local aTmpComp  := {}
Local nAE2Dec   := TamSX3("AE2_QUANT")[2]
Local nAE4Dec   := TamSX3("AE4_QUANT")[2]
Local aArea     := GetArea()

	dbSelectArea("AE1")
	dbSetOrder(1) // FILIAL+COMPOS
	// verifica se o produto ja existe
	If ! AE1->(MsSeek(xFilial("AE1") + cCodComp))
	                   
		nPosComp := aScan( aComp ,{|x|x[2] == cCodComp })
		nPosIns  := aScan( aIns  ,{|x|x[2] == cCodComp })

		// SEPARA A COMPOSICAO
		aTmpComp := aclone( aComp[nPosComp] )
		
		// AE1 - CABECALHO
		Reclock("AE1", .T.)
			AE1->AE1_FILIAL := xFilial("AE1")
			AE1->AE1_COMPOS := aTmpComp[2] //codigo
			AE1->AE1_DESCRI := aIns[nPosIns][4]  //descricao
			AE1->AE1_USO    := "1"
			AE1->AE1_ULTATU := date()
			AE1->AE1_PRIORI := 500
			
			// ษ producao equipe
			IF val(aIns[nPosIns][9]) > 1
				AE1->AE1_TIPO ="2"
				AE1->AE1_PRODUC = val(aIns[nPosIns][9])
			Else
				AE1->AE1_TIPO ="1"
				AE1->AE1_PRODUC = 0
			Endif
		
		MsUnlock()
				
		For nCount := 1 to len( aTmpComp[3] )
		
		
			// AE2 - RECURSOS
			If left(aTmpComp[3][nCount][2] ,1) == "I"
				// procura o produto nos insumos
				nPosIns := aScan( aIns ,{|x|x[2]== aTmpComp[3][nCount][2] })
				If nPosIns > 0
					SB1->(dbSetOrder(1))
					If ! SB1->(MSSeek( xFilial("SB1") + aIns[nPosIns][2] ))
						
				////////////////////////////////////////////////////
				// aTmpIt[04]  == aProduto[2] <- aIns[nPosIns][2] //
				////////////////////////////////////////////////////
				
						aProduto := aClone(aIns[nPosIns])
		
						If ExistBlock("CCTCOD")
							aRet := ExecBlock("CCTCOD", .F.,.F., {aProduto}) 
							If ValType(aRet) == "A"
								aProduto := aClone(aRet)
							EndIf
						EndIf 
				
						// senao existe, acrescenta
						Reclock("SB1", .T.)
							SB1->B1_FILIAL := xFilial("SB1")
							SB1->B1_COD    := aProduto[2]
							SB1->B1_DESC   := aProduto[4]
							SB1->B1_UM     := aProduto[5]
							SB1->B1_LOCPAD := "01"          // TODO
							SB1->B1_MCUSTD := "1"          // MOEDA 1
							SB1->B1_PRV1   := Val(aProduto[6])
							SB1->B1_CUSTD  := Val(aProduto[6])
							SB1->B1_UCALSTD:= date()
							SB1->B1_ATIVO  := CriaVar("B1_ATIVO", .T.)
						MsUnlock()
					EndIf
							
					cLastItem := "00"
					If AE2->(MsSeek(xFilial("AE2") + cCodComp ))
						Do While !AE2->(Eof()) .And. AE2->AE2_FILIAL == xFilial("AE2") ;
						                       .And. AllTrim(AE2->AE2_COMPOS) == AllTrim(cCodComp)
							cLastItem := AE2->AE2_ITEM
							AE2->(dbSkip())
						EndDo
					EndIf
					Reclock("AE2", .T.)
						AE2->AE2_FILIAL := xFilial("AE2")
						AE2->AE2_COMPOS := cCodComp
						AE2->AE2_ITEM   := soma1(cLastItem)
						AE2->AE2_PRODUT := aProduto[2]
						AE2->AE2_QUANT  := val(aTmpComp[3][nCount][4]) 
						AE2->AE2_HRIMPR := 0 //val(aTmpComp[3][nCount][5]) //iIf( val(aTmpComp[3][nCount][3]) >0,val(aTmpComp[3][nCount][3]),1)
						AE2->AE2_HRPROD := 1
						AE2->AE2_EMPOLA := GetMV("MV_TXEMPOL")
					MsUnlock()
				EndIf
			
			ElseIf left(aTmpComp[3][nCount][2] ,1) == "C"
				// AE4 - SUBCOMPOSICAO
				cSubComp  := aTmpComp[3][nCount][2] 
				ImpCadComp( cSubComp ,aComp ,aIns )
			
				cLastItem := "00"
				If AE4->(MsSeek(xFilial("AE4") + cCodComp ))
					Do While !AE4->(Eof()) .And. AE4->AE4_FILIAL == xFilial("AE4") ;
				    	                   .And. AllTrim(AE4->AE4_COMPOS) == AllTrim(cCodComp)
						cLastItem := AE4->AE4_ITEM
						AE4->(dbSkip())
					EndDo
				EndIf
				
				Reclock("AE4", .T.)
					AE4->AE4_FILIAL := xFilial("AE4")
					AE4->AE4_COMPOS := cCodComp
					AE4->AE4_ITEM   := soma1(cLastItem)
					AE4->AE4_SUBCOM := cSubComp
					AE4->AE4_QUANT  := val(aTmpComp[3][nCount][4]) 
				MsUnlock()
			EndIf
		Next nCount
	EndIf
	
	RestArea(aArea)

Return .T.


/*
	Le o arquivo a tabela de relacao de unidade de medida do compor90 com o protheus, para consultas
*/
Static Function ReadFileUM()

Local cFile    := "comporUM.txt"
Local nPos     := 0
Local nHandle  := 0
Local nLastPos := 0
Local nLength  := 9
Local aTabela  := {}
Local cBuffer  := ""
Local aTemp    := {}

	If File(cFile)

		// abre o arquivo
		nHandle := FOpen(cFile, 0 + 16) // FO_READ + FO_EXCLUSIVE

		// se nao ocorreu nenhum erro
		// na abertura do arquivo		
		If FError() == 0 // Success
			// posiciona o ponteiro de arquivo
			// no final do arquivo
			nLastPos := FSeek(nHandle, 0, 2)
		
			// posiciona o ponteiro de arquivo
			// no inicio do arquivo
			nPos := FSeek(nHandle, 0, 0) // FS_SET

			ProcRegua(nLastPos/nLength)	
	
			Do While FError() == 0 .And. nPos < nLastPos
			
				// verifica se o arquivo foi lido corretamente
				If FRead(nHandle, @cBuffer, nLength) == nLength .And. FError() == 0 

					// cria um array com as informacoes do projeto
					aTemp := {}
          
					aAdd(aTemp, SubStr( cBuffer ,01 ,06 )) // UM do compor90
					aAdd(aTemp, SubStr( cBuffer ,08 ,02 )) // UM do Protheus					
					aAdd( aTabela ,aTemp )
					
				EndIf
			
				// pula os caracteres de CRLF,
				// assumindo Chr(13) + Chr(10),
				// formato Windows
				nPos := FSeek(nHandle, 2, 1) 
				IncProc(nPos/nLength)
				
            End     
            
			// fechar o arquivo
			FClose(nHandle)
	            
        EndIf
        
    EndIf    
    
Return( aTabela )

/*
	Grava em arquivo a tabela de relacao de unidade de medida do compor90 com o protheus
*/
Static Function RecFileUM( aTabela )

Local cFile := "comporUM.txt"
Local nPos := 1

	// abre o arquivo
	nHandle := MSFCREATE(cFile,0)
	
	// se nao ocorreu nenhum erro
	// na abertura do arquivo		
	If FError() == 0 // Success

		ProcRegua(len(aTabela))	

		Do While FError() == 0 .And. nPos <=len(aTabela)
		
			IncProc(nPos)
			
			// grava a linha no arquivo
			FWRITE(nHandle ,padr(aTabela[nPos][1],6)+";"+ padr(aTabela[nPos][2],2)+CHR(13)+CHR(10),312)
			nPos++
		End 
		        
		// fechar o arquivo		
		FClose(nHandle)
    EndIf    
    
Return( aTabela )

/*
	procura a unidade de medida
*/
Static Function SeekUM( cUM ,aUM )
Local nPos := 0
Local aRet := {}
Local cNewUM := ""

	If ! Empty(cUM) 
		nPos := aScan( aUM ,{|x| x[1] == cUM } )
	
		If nPos <= 0 
			nPos := aScan( aUM ,{|x| upper(x[1]) == cUM } )
	    	If nPos <= 0
				nPos := aScan( aUM ,{|x| lower(x[1]) == cUM } )
			EndIf
		EndIf
		
		If nPos <=0 
			If ParamBox({	{1,"Unidade de Medida Invalido",cUM,"@!",'.F.',,'.F.',6,.F.},;
							{1,"Selecione",CriaVar('B1_UM'),"@!",'ExistCpo("SAH",mv_par02)','SAH','.T.',2,.T.},;
							{5,"Associar sempre ?",.F.,90,,.F.}; 
						},"UM invalido. Selecione a UM correta",aRet)
			 
				If aRet[3]
					aAdd( aUM ,aRet )
				EndIf
				
				cNewUM := aRet[2]
	
			EndIf
		Else
			cNewUM := aUM[nPos][2]
		EndIf       
	EndIf
			
Return( cNewUM )



Static Function ImpComp( cCompos,nQuant,cProjet,cRevisa,cTarefa,cItemAFA,cItemAFB,lCriaAF9,lSubComp)


Local aArea		:= GetArea()
Local aAreaAE1	:= AE1->(GetArea())
Local aAreaAE2	:= AE2->(GetArea())
Local aAreaAF9	:= AF9->(GetArea())
Local aAreaAE3	:= AE3->(GetArea())
Local aAreaAE4	:= AE4->(GetArea())
Local aAreaSB1	:= SB1->(GetArea())
Local nRetAF9	:= 0

DEFAULT cItemAFA := StrZero(0, TamSX3("AFA_ITEM")[1])
DEFAULT cItemAFB := StrZero(0, TamSX3("AFB_ITEM")[1])

DEFAULT cProjet := AF8->AF8_PROJET
DEFAULT cRevisa := AF8->AF8_REVISA
DEFAULT lSubComp := .F.

cCompos := padr( cCompos ,TamSX3("AE1_COMPOS")[1] )

dbSelectArea("AE1")
dbSetOrder(1)
If MSSeek(xFilial()+cCompos)
	
	dbSelectArea("AE2")
	dbSetOrder(1)
	MSSeek(xFilial()+cCompos)
	While !Eof() .And. xFilial()+cCompos == AE2->AE2_FILIAL+AE2->AE2_COMPOS
	
		cItemAFA := Soma1(cItemAFA)
		SB1->(MSSeek(xFilial()+AE2->AE2_PRODUT))
		RecLock("AFA",.T.)
		AFA->AFA_FILIAL := xFilial("AFA")
		AFA->AFA_PROJET := cProjet
		AFA->AFA_REVISA	:= cRevisa
		AFA->AFA_TAREFA := cTarefa
		AFA->AFA_ITEM	:= cItemAFA
		AFA->AFA_PRODUT := AE2->AE2_PRODUT
		If lSubComp 
			AFA->AFA_QUANT	:= PmsAFAQuant(AFA->AFA_PROJET,AFA->AFA_REVISA,AFA->AFA_TAREFA,AFA->AFA_PRODUT,1,nQuant*AE2->AE2_QUANT,AF9->AF9_HDURAC,.T.)
		Else
			AFA->AFA_QUANT	:= PmsAFAQuant(AFA->AFA_PROJET,AFA->AFA_REVISA,AFA->AFA_TAREFA,AFA->AFA_PRODUT,nQuant,AE2->AE2_QUANT,AF9->AF9_HDURAC,.T.)				
		Endif
			
		If !ExistTemplate("CCTAFAQUANT") .And. GetMV("MV_PMSCUST")=="2"
			AFA->AFA_QUANT := nQuant * AE2->AE2_QUANT
		EndIf

		SB1->(dbSetOrder(1))		
		If SB1->(MSSeek(xFilial()+AE2->AE2_PRODUT ))
			AFA->AFA_MOEDA	:= Val(SB1->B1_MCUSTD)
			If HasTemplate("CCT") .and. AFA->(FieldPos("AFA_VALENC")>0)
				AFA->AFA_CUSTD	:= SB1->B1_CUSTD + (SB1->B1_CUSTD * GetEncProj(AFA->AFA_PROJET, AFA->AFA_TAREFA) / 100)  
			Else
				AFA->AFA_CUSTD	:= SB1->B1_CUSTD
			endIf	
		Else
			AFA->AFA_MOEDA	:= 1
			AFA->AFA_CUSTD	:= 0
		Endif
		AFA->AFA_ACUMUL	:= "3"
		AFA->AFA_DATPRF := dDatabase
		AFA->AFA_COMPOS := cCompos

		If AFA->(FieldPos("AFA_RECURS")) > 0  .And. AE2->(FieldPos("AE2_RECURS"))>0
			AFA->AFA_MOEDA	:= 1
			AFA->AFA_RECURS	:= AE2->AE2_RECURS
		EndIf

		MsUnlock()

		//PmsAvalAFA("AFA",1)	
		
		dbSelectArea("AE2")
		dbSkip()
	End

	dbSelectArea("AE3")
	dbSetOrder(1)
	MSSeek(xFilial()+cCompos)
	While !Eof() .And. xFilial()+cCompos == AE3->AE3_FILIAL+AE3->AE3_COMPOS
	
		PmsIncProc(.T.)
		
		cItemAFB := Soma1(cItemAFB)
		RecLock("AFB",.T.)
		AFB->AFB_FILIAL := xFilial("AF4")
		AFB->AFB_PROJET := cProjet
		AFB->AFB_REVISA	:= cRevisa
		AFB->AFB_TAREFA := cTarefa
		AFB->AFA_ITEM	:= cItemAFB
		AFB->AFB_DESCRI	:= AE3->AE3_DESCRI
		AFB->AFB_MOEDA	:= AE3->AE3_MOEDA
		If lSubComp 
			AFB->AFB_VALOR	:= PmsAFBValor(1,nQuant*AE3->AE3_VALOR,.T.) 
		Else
			AFB->AFB_VALOR	:= PmsAFBValor(nQuant,AE3->AE3_VALOR,.T.) 
		Endif
		
		AFB->AFB_TIPOD	:= AE3->AE3_TIPOD
		AFB->AFB_DATPRF := AF9->AF9_START
		AFB->AFB_ACUMUL := "3" //Rateado
		AFB->AFB_COMPOS := cCompos

		If ExistTemplate("CCT200_2")
			ExecTemplate("CCT200_2",.F.,.F.,{cCompos})
		EndIf

		MsUnlock()
    	dbSelectArea("AE3")
		dbSkip()
	End

	dbSelectArea("AE4")
	dbSetOrder(1)
	MSSeek(xFilial()+cCompos)
	While !Eof() .And. xFilial()+cCompos == AE4->AE4_FILIAL+AE4->AE4_COMPOS
         ImpComp( AE4->AE4_SUBCOM,AE4->AE4_QUANT*nQuant ,cProjet,cRevisa,cTarefa ,@cItemAFA,@cItemAFB,,.T.)		
		AE4->(dbSkip())
	End
	
EndIf

RestArea(aAreaAF9)
RestArea(aAreaAE1)
RestArea(aAreaAE2)
RestArea(aAreaAE3)
RestArea(aAreaAE4)
RestArea(aAreaSB1)
RestArea(aArea)

Return nRetAF9

