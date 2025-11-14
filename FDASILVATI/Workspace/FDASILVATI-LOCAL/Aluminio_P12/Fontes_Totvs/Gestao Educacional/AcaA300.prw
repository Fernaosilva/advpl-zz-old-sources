#INCLUDE 'AcaA300.ch'    
#Include 'Protheus.ch'                                                                                   
#Include 'DbTree.ch'  
#Include 'apwebex.ch'
#Include 'TBICONN.ch'

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ ACAA300  ³ Autor ³ Alex Egydio           ³ Data ³20.11.2001³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Processo seletivo x Fases x Locais                         ³±±                   
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ACAA300()                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAGE - Processo Seletivo                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³      ³Rotina revisada.                          ³±± 
±±³CesarBianchi³28.08.08³151907|Alias da mBrowse substituido por TRB para ³±±
±±³            |        |      |controlar DISTINCT eliminando Cod GABARITO³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function ACAA300()
Private aCheck		:= {}      		//Utilizada para armazenar todas as salas selecionadas pelo usuario.
Private lVerif		:= .F.     		//Verifica se a sala ja foi gravada na tabela ou nao. Se .F. as salas nao aparecerao selecionadas, se .T. aparecerao.
Private cCadastro	:= STR0001 		//'Processo seletivo x Fases x Locais'

Private aRotina   := MenuDef() //Implementa menu funcional
Private aHeader := {}                                                     //Array com os campos Header da mBrowse de TRB
Private cArqTRB   :=  ''     			                                  //Path do arquivo de trabalho TRB
Private cIndTRB   :=  ''                                                  //Path do arquivo de indice1 do arquivo TRB
Private aCmpTRB   := {}                                                   //Array com a estrutura do arquivo de trabalho TRB
Private lAgenda   := ACUPD32()	   								    	  //Flag para controlar se o ambiente possui a melhoria de PS Agendado

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Realiza a Validacao da chave de acesso ao modulo do GE na versao 11³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ACAA999()

		    
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Atualiza dicionário de dados³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AjustaSX() 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Endereca a funcao de BROWSE³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AC300Brows()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Fecha a area TRB e exclui os arquivos criados³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
iif(Select('TRB')>0,TRB->(dbCloseArea()),Nil)
Iif(File(cArqTRB + GetDBExtension()),FErase(cArqTRB  + GetDBExtension()) ,Nil)
Iif(File(cIndTRB + OrdBagExt())     ,FErase(cIndTRB  + OrdBagExt()     ) ,Nil)   

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Devolve os indices padroes da JAI ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
RetIndex('JAI')

Return NIL

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AC300BrowsºAutor  ³Cesar A. Bianchi    º Data ³  15/09/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Monta a mBrowse com os Botoes de aRotina, utilizando TRB p/ º±±
±±º          ³filtrar os registros a serem exibidos, nao separando por codº±±
±±º          ³de gabarito.                                                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ MP811 - SIGAGE - Processo Seletivo.                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function AC300Brows()
Local cQuery  := ""                 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Trava o cursor enquanto carrega o arquivo de trabalho³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
CursorWait()
 
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta o array aHeader utilizado na  mBrowse³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aHeader := {}
Aadd( aHeader, {AllTrim(RetTitle("JAI_CODIGO"))   ,"CODPRO"     ,"C"    ,TamSx3("JAI_CODIGO")[1]      ,0     ,"@!"})
Aadd( aHeader, {AllTrim(RetTitle("JAI_DCODIG"))   ,"DESC"       ,"C"    ,TamSx3("JAI_DCODIG")[1]      ,0     ,"@!"})
Aadd( aHeader, {AllTrim(RetTitle("JAI_FASE"))     ,"CODFAS"     ,"C"    ,TamSx3("JAI_FASE")[1]        ,0     ,"@!"})
Aadd( aHeader, {AllTrim(RetTitle("JAI_DFASE"))    ,"DESFAS"     ,"C"    ,TamSx3("JAI_DFASE")[1]       ,0     ,"@!"})
Aadd( aHeader, {AllTrim(RetTitle("JAI_DTNOR"))    ,"DTNOR"      ,"D"    ,TamSx3("JAI_DTNOR")[1]       ,0     ,"@!"})
if lAgenda
	Aadd( aHeader,{AllTrim(RetTitle("JAI_HRNDE")) ,"HRNDE"      ,"C"    ,TamSx3("JAI_HRNDE")[1]       ,0     ,"@!"})                                                                           
	Aadd( aHeader,{AllTrim(RetTitle("JAI_HRNATE")),"HRNATE"     ,"C"    ,TamSx3("JAI_HRNATE")[1]      ,0     ,"@!"}) 
endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta a estrutura do arquivo de trabalho³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aCmpTRB := {}
Aadd( aCmpTRB, {"CODPRO"      ,"C"    ,TamSx3("JAI_CODIGO")[1]    ,0    })
Aadd( aCmpTRB, {"DESC"        ,"C"    ,TamSx3("JAI_DCODIG")[1]    ,0    })
Aadd( aCmpTRB, {"CODFAS"      ,"C"    ,TamSx3("JAI_FASE")[1]      ,0    })
Aadd( aCmpTRB, {"DESFAS"      ,"C"    ,TamSx3("JAI_DFASE")[1]     ,0    })
Aadd( aCmpTRB, {"DTNOR"       ,"D"    ,TamSx3("JAI_DTNOR")[1]     ,0    })
If lAgenda
	Aadd( aCmpTRB, {"HRNDE"   ,"C"    ,TamSx3("JAI_HRNDE")[1]     ,0    })                                                                           
	Aadd( aCmpTRB, {"HRNATE"  ,"C"    ,TamSx3("JAI_HRNATE")[1]    ,0    })
endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Cria o arquivo de trabalho³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
iif(Select('TRB')>0,TRB->(dbCloseArea()),Nil)
Iif(File(cArqTRB + GetDBExtension()),FErase(cArqTRB  + GetDBExtension()) ,Nil)
cArqTRB := CriaTrab(aCmpTRB, .T.)		
dbUseArea(.T.,,cArqTRB,"TRB",.F.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Cria o indice 1 do arquivo de trabalho³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Iif(File(cIndTRB + OrdBagExt())    ,FErase(cIndTRB + OrdBagExt()     ) ,Nil)   
cIndTRB := CriaTrab(Nil, .F.)
IndRegua("TRB",cIndTRB,"CODPRO + CODFAS + DTOS(DTNOR)" + iif(lAgenda," + HRNDE + HRNATE ",""),,,'carregando mBrowse') 
dbSetIndex(cIndTRB + OrdBagExt())
TRB->(dbSetOrder(1))

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Seleciona os registros a compor o arquivo de trabalho³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cQuery := "SELECT DISTINCT JAI.JAI_CODIGO CODPRO, JAI.JAI_FASE CODFAS, JAI.JAI_DTNOR DTNOR "
cQuery += iif(lAgenda," , JAI.JAI_HRNDE HRNDE, JAI.JAI_HRNATE HRNATE ","")
cQuery += " FROM " + retsqlname('JAI') + " JAI " 
cQuery += " WHERE JAI.JAI_FILIAL = '" + xFilial('JAI') + "' "
cQuery += " 	AND JAI.D_E_L_E_T_ <> '*' "
cQuery += " ORDER BY JAI.JAI_CODIGO, JAI.JAI_FASE, JAI.JAI_DTNOR "
cQuery += iif(lAgenda," , JAI.JAI_HRNDE, JAI.JAI_HRNATE ","") 
cQuery := ChangeQuery(cQuery)
iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)
dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"TCQ", .F., .T.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Grava os resultados no TRB                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
While TCQ->(!Eof())
	RecLock('TRB',.T.)	
	TRB->CODPRO  := TCQ->CODPRO	
	TRB->DESC    := Posicione("JA6",1,xFilial("JA6") + TCQ->CODPRO,"JA6_DESC")                  
	TRB->CODFAS  := TCQ->CODFAS
	TRB->DESFAS  := Tabela("F6", TCQ->CODFAS, .F.) 
	TRB->DTNOR   := STOD(TCQ->DTNOR)
	If lAgenda
		TRB->HRNDE  := TCQ->HRNDE
		TRB->HRNATE	:= TCQ->HRNATE
	endif
	TRB->(msUnlock())
	TCQ->(dbSkip())
EndDo
iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Libera o cursor do mouse³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
CursorArrow()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Exibe a Browse apos alimentar seu alias base TRB              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AcmBrowse( 6, 1,22,75,'TRB',aHeader)
                     
Return 

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AC300Pesq ºAutor  ³Cesar A. Bianchi    º Data ³  15/09/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Monta interface grafica semelhante ao AxPesq, para mBrowse  º±±
±±º          ³construida a partir de TRB                                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ MP811 - SIGAGE - Processo Seletivo.                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function AC300Pesq()
Local aSize	   := {}	    			//Array para utilizacao na configuracao de resolucao video
Local aObjects := {}	   				//Array para utilizacao na configuracao de resolucao video	
Local aInfo    := {}					//Array para utilizacao na configuracao de resolucao video	
Local aPosObj  := {}					//Array para utilizacao na configuracao de resolucao video	
Local aItens   := {}					//Array com os itens a serem exibidos na comboBox "Chave"	
Local cItem	   := ''					//Guarda o item escolhido pelo usuario na ComboBox "Chave"
Local cExpres  := Replicate(' ',120)    //Guarda a expressao a ser buscada no alias TRB
Local oSayKey							//Objeto do Tipo "Say" - "Chave"
Local oSayExp							//Objeto do Tipo "Say" - "Expressao"
Local oComKey							//Objeto do Tipo "ComboBox" - "Chave"
Local oGetExp							//Objeto do Tipo "Get" - "Expressao"
Local oBtnSeek              			//Objeto do Tipo "Button" - "Pesquisar"
                                                      
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta os itens a serem exibidos na comboBox Chave³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if lAgenda
	aAdd(aItens,"Cód. PS + Fase + CTOD(Data Fase) + Hora De + Hora Ate")
else
	aAdd(aItens,"Cód. PS + Fase + CTOD(Data Fase) ")
endif
 
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Define orientacao conforme resolução de video³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aSize := MsAdvSize(,.F.,430)
AAdd( aObjects, {  50,  70, .T., .F. } )
AAdd( aObjects, { 100, 100, .T., .T. } )
aInfo   := { aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ], 3, 3 } 
aPosObj := MsObjSize( aInfo, aObjects )  

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Objeto do tipo "Formulario"³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oDlgSeek:= MSDIALOG():Create()
oDlgSeek:cName     := "oDlgSeek"
oDlgSeek:cCaption  := STR0001 //Pesquisar
oDlgSeek:nLeft     := 0
oDlgSeek:nTop      := -10
oDlgSeek:nWidth    := aSize[6]+220
oDlgSeek:nHeight   := aSize[4]/3.7
oDlgSeek:lShowHint := .F.
oDlgSeek:lCentered := .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Objeto SAY (label) "Chave"³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oSayKey:= TSAY():Create(oDlgSeek)
oSayKey:cName := "oSayKey"
oSayKey:cCaption := STR0035 //"Chave"
oSayKey:nLeft := 15
oSayKey:nTop := 20
oSayKey:nWidth := 65
oSayKey:nHeight := 17
oSayKey:lShowHint := .F.
oSayKey:lReadOnly := .F.
oSayKey:Align := 0
oSayKey:lVisibleControl := .T.
oSayKey:lWordWrap := .F.
oSayKey:lTransparent := .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Objeto SAY (label) "Expressao"³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oSayExp:= TSAY():Create(oDlgSeek)
oSayExp:cName := "oSayExp"
oSayExp:cCaption := STR0036 //"Expressão"
oSayExp:nLeft := 350
oSayExp:nTop := 20
oSayExp:nWidth := 65
oSayExp:nHeight := 17
oSayExp:lShowHint := .F.
oSayExp:lReadOnly := .F.
oSayExp:Align := 0
oSayExp:lVisibleControl := .T.
oSayExp:lWordWrap := .F.
oSayExp:lTransparent := .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Objeto "ComboBox" - "Chave"³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oComKey:= TCOMBOBOX():Create(oDlgSeek)
oComKey:cName := "oComKey"
oComKey:nLeft := 52
oComKey:nTop := 15
oComKey:nWidth := 280
oComKey:nHeight := 23
oComKey:lShowHint := .F.
oComKey:lReadOnly := .F.
oComKey:Align := 0
oComKey:lVisibleControl := .T.  
oComKey:cVariable := "cItem"
oComKey:bSetGet := {|u| If(PCount()>0, cItem:=u, cItem) }
oComKey:bWhen :=   {|| .T. }
oComKey:aItems := aItens   
oComKey:bValid := {|| .T. }  
oComKey:nAt := 1                                                                    
oComKey:Refresh()    

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Objeto "Get" - "Expresssao"³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oGetExp:= TGET():Create(oDlgSeek)
oGetExp:cName := "oGetExp"                        
oGetExp:nLeft := 410 
oGetExp:nTop := 15
oGetExp:nWidth := 250
oGetExp:nHeight := 21
oGetExp:lShowHint := .F.
oGetExp:lReadOnly := .F.
oGetExp:Align := 0
oGetExp:cVariable := "cExpres"
oGetExp:bSetGet := {|u| If(PCount()>0,cExpres:=u,cExpres) }
oGetExp:lVisibleControl := .T.
oGetExp:lPassword := .F.
oGetExp:lHasButton := .T.
oGetExp:bChange := {|| .T. }
oGetExp:Picture := "@!"
oGetExp:bWhen   := {|| .T.}	  						


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Objeto "Button" - "Pesquisar"³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oBtnSeek:= TButton():Create(oDlgSeek)
oBtnSeek:cName := "oBtnSeek"
oBtnSeek:cCaption := STR0002 //"Pesquisar"
oBtnSeek:nLeft := 670
oBtnSeek:nTop  := 13
oBtnSeek:nHeight := 25
oBtnSeek:nWidth := 70
oBtnSeek:lShowHint := .F.
oBtnSeek:lReadOnly := .F.
oBtnSeek:Align := 0
oBtnSeek:bAction := {|| Ac300Seek(cExpres,cItem) } 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Exibe a tela apos termino de montagem dos componetes³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oDlgSeek:Activate() 

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AC300Seek ºAutor  ³Cesar A. Bianchi    º Data ³  09/15/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Posiciona na TRB a expressao consultada atraves de Ac300Pesqº±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ MP811 - SIGAGE - Processo Seletivo.                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function Ac300Seek(cExpres,cInd)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Define o indice a ser utilizado conforme escolha do usuario³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea('TRB')   
cExpres := Alltrim(cExpres) 
TRB->(dbSetOrder(1))
dbSetIndex(cIndTRB + OrdBagExt())

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Busca a chave digitada³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
TRB->(dbGoTop())	
if TRB->(dbSeek(cExpres))
	oDlgSeek:End()	
else
	MsgInfo(STR0037) //"Não foram encontrados registros para a expressão pesquisada."
endif

Return()

  	
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ACAA300Mnt³ Autor ³ Alex Egydio           ³ Data ³16.10.2001³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Manutencao no Processo Seletivo x Local                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMSA040Mnt(ExpC1,ExpN1,ExpN2)                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Alias do arquivo                                   ³±±
±±³          ³ ExpN1 = Numero do registro                                 ³±±
±±³          ³ ExpN2 = Opcao selecionada                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Fernando A  ³26/10/07³131963³alteração feita para gravar o campo Ja9_  ³±±
±±³            ³        ³      ³Item e trata os item separadamentes na Tree±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ*/
Function ACAA300Mnt( cAlias, nReg, nOpc)
Local aAreaAnt	:= GetArea()
Local aAreaJA6	:= JA6->(GetArea())
Local aAreaJA9	:= JA9->(GetArea())
Local aSizeAut	:= MsAdvSize( .F. )
Local aObjects	:= {}
Local aInfo		:= {}
Local aObj		:= {}
Local cPasta	:= PadR(STR0016+AllTrim(JAI->JAI_CODIGO) + ' - '+ Posicione('JA6',1,xFilial('JA6')+JAI->JAI_CODIGO,'JA6_DESC'),100)
Local oDlg
Local oTree
Local oMenu
Local oOpc
Local cQuery 
Local cItem	   := ""	
Private lNVaga :=.F.
aCheck := {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Posiciona na JAI, conforme item selecionado na mBrowse de TRB.              ³
//³Utiliza R_E_C_N_O_ pois nao possui o JAI_ITEM                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cQuery := "SELECT MIN(JAI.R_E_C_N_O_) REC FROM " + retsqlname('JAI') + " JAI "
cQuery += " WHERE JAI.JAI_FILIAL = '" + xFilial('JAI') + "'"
cQuery += " 	AND JAI.JAI_CODIGO = '" + TRB->CODPRO + "'" 
cQuery += " 	AND JAI.JAI_FASE = '" + TRB->CODFAS + "'"
cQuery += " 	AND JAI.JAI_DTNOR = '" + DTOS(TRB->DTNOR) + "' "
If lAgenda
	cQuery += " AND JAI.JAI_HRNDE = '" + TRB->HRNDE + "'"
	cQuery += " AND JAI.JAI_HRNATE = '" + TRB->HRNATE + "'" 
endif
cQuery += " AND JAI.D_E_L_E_T_ <> '*' "
cQuery := ChangeQuery(cQuery)
iif(Select('QRY')>0,QRY->(dbCloseArea()),Nil)
dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"QRY", .F., .F.)
dbSelectArea('JAI')
JAI->(dbSetOrder(1))
JAI->(dbGoTo(QRY->REC))
iif(Select('QRY')>0,QRY->(dbCloseArea()),Nil)
                                                             
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se o gabarito ja foi processado³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("JA6")
dbSetOrder(1)
If ( dbSeek(xFilial("JA6")+JAI->JAI_CODIGO) ) .and. ( JA6->JA6_STATUS == "1" .or. JAI->JAI_STATUS == "1" )
	Help(" ",1,"ACAA300_01")	
Else
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Se gabarito nao foi processado, monta a interface com o usuario³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Calcula a dimensao dos objetos³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	AAdd( aObjects, { 100, 100, .T., .T. } )
	AAdd( aObjects, {  70, 100, .F., .T. } )
	aInfo := { aSizeAut[1], aSizeAut[2], aSizeAut[3], aSizeAut[4], 3, 3 }
	aObj  := MsObjSize( aInfo, aObjects, , .T. )
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Objeto tipo 'Formulario'     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DEFINE MSDIALOG oDlg FROM aSizeAut[7],00 TO aSizeAut[6],aSizeAut[5] TITLE cCadastro OF oMainWnd PIXEL
 
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Monta o Objeto tipo 'dbTree' ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	oTree := DbTree():New( aObj[1,1], aObj[1,2], aObj[1,3], aObj[1,4],oDlg,,,.T.)
	oTree:AddItem( cPasta, PadR('PS'+JAI->JAI_CODIGO+JAI->JAI_FASE+DtoS( JAI->JAI_DTNOR ),40), 'FOLDER5','FOLDER6',,,2)			// Processo + Fase
	oTree:lShowHint := .F.
	oTree:bRClicked  := { |o,x,y| ACA300MAct( o, x, y, oMenu ) } // Posição x,y em relação a Dialog
	oTree:blDblClick := { ||ACA300CHK(oTree,aCheck)} 
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Objeto tipo "Box" (caixa que envolve os botoes)³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	@ aObj[2,1] - 1, aObj[2,2] TO aObj[2,3], aObj[2,4] PIXEL
	
	nLin := aObj[2,1] +  8
	nCol := aObj[2,2] + 10
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Monta os itens do menu aberto pelo botao 'Opcoes'³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	MENU oMenu POPUP
	MENUITEM OemToAnsi(STR0004)	Action ACA300Menu( @oTree, 'VISUA', oMenu ) //'Visualizar'
	MENUITEM OemToAnsi(STR0005)	Action ACA300Menu( @oTree, 'INCLU', oMenu ) //'Incluir'
	MENUITEM OemToAnsi(STR0006)	Action ACA300Menu( @oTree, 'EDITA', oMenu ) //'Editar Sala'
	MENUITEM OemToAnsi(STR0007)	Action ACA300Menu( @oTree, 'EXCLU', oMenu ) //'Excluir'
	ENDMENU
		
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Botao 'Opcoes'³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	@ aObj[2,1] + 7, aObj[2,4] - 32 BUTTON oOpc PROMPT STR0008 ACTION ACA300MAct( oTree, oOpc:nRight - 5, oOpc:nTop - 10, oMenu ) SIZE 27, 12 OF oDlg PIXEL 
	                  
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Botao 'Ok"   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	DEFINE SBUTTON FROM aObj[2,1] + 7, aObj[2,4] - 65 TYPE 1 ENABLE OF oDlg ACTION ( nOpca := 1, oDlg:End() )
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Chama a rotina de construcao do Tree                         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	JA9->( DbSetOrder(2) )
	If	JA9->( dbSeek( xFilial("JA9")+JAI->JAI_CODIGO+JAI->JAI_FASE+DTOS(JAI->JAI_DTNOR)+JAI->JAI_ITEM) )
		lVerif := .T.
		Processa( { || ACA300Monta( oTree, "", { || JA9->( !Eof() .And. JA9_FILIAL + JA9_CODIGO + JA9_FASE + DtoS( JA9_DTNOR ) == xFilial('JA9') + JAI->( JAI_CODIGO + JAI_FASE + DtoS( JAI_DTNOR ) ) ) }) }, ,STR0009 ) //'Construindo estrutura...'		
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Exibe a tela ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	ACTIVATE MSDIALOG oDlg ON INIT Eval(oTree:bChange)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Finaliza os objetos graficos após terminar a exibicao³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	DeleteObject( oDlg )
	DeleteObject( oTree )                                               
	DeleteObject( oMenu )
	DeleteObject( oOpc )
	
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Realiza a exclusão das salas que nao foram selecionadas ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if lAgenda
	AC300UNGR(aCheck,JAI->JAI_HRNDE,JAI->JAI_HRNATE)
else
	AC300UNGR(aCheck,'','')
endif                   

RestArea(aAreaJA9)
RestArea(aAreaJA6)
RestArea(aAreaAnt)     
Return NIL

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±³Funcao    ³ACA300Menu³ Autor ³ Alex Egydio        ³ Data ³13/02/2001   ³±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³Descri‡…o ³ Acoes efetuadas pelo menu                                  ³±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ SIGAGE - Processo Seletivo                                 ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function ACA300Menu( oTree, cAction, oMenu )
Local aAreaAnt	:= GetArea()
Local aAreaJA5	:= JA5->(GetArea())
Local aAreaJA9	:= JA9->(GetArea())
Local aAltera	:= {}  	
Local bWhileJA5
Local bWhileJA9
Local lFound	:= .F.
Local cSeek		:= ''
Local cCargo	:= ''  
Local cTitulo   := "" 			// Titulo da janela
Local nOpca     := 0
Local cLocal	:= ""
Local cPredio	:= ""
Local cAndar	:= ""
Local lTudoOk   := .t.
Local cSala		:= ""
Local nTCand    := 0 			// total de candidados na sala
Local nTVagas	:= 0 			// total de vagas das salas disponiveis
Local nOcupado	:= 0 			// total de lugares ocupados na sala	
Local lOracle	:= "ORACLE"$Upper(TCGetDB())
Local lPostgres := "POSTGRES"$Upper(TCGetDB())
Local cRetMsg   := ""
Local nTotLugar := 0  
Local nVoltas 	:= 1			// Contador auxiliar de voltas dentro do While em busca de Vagas para alocar os candidatos
Local lVagas 	:= .F.			// Variavel auxiliar alimentada dentro do While em busca de Vagas para alocar os candidatos, caso encontre ou tenha terminado a busca retorna TRUE
Local lRet		:= .T.			// retorno da funcao 
Local lSemvaga  := .F.
Local lRealoc   := .T.			// Indica se os candidatos foram realocados.
Local cCargo1   := "" 
Local cHorario	:= ""

//-- Variaveis utilizadas pela Enchoice
Private aRotina
Private aGrpTmpExc := {}
Private Inclui     := .T. 
Private aTELA[0][0],aGETS[0]

lNVaga :=.F.              

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Caso tenha a melhoria de Sub-Divisao (Tp. Candidato / Religiao / Deficiente)³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If JA9->( FieldPos( "JA9_TIPDEF" )) > 0 .and. JA9->( FieldPos( "JA9_TIPREL" )) > 0
	aAltera	:= {'JA9_LUGAR','JA9_TPCAND','JA9_TIPDEF','JA9_TIPREL'}
Else
	aAltera	:= {'JA9_LUGAR','JA9_TPCAND'}
Endif
                           
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Bloqueia o registro nas rotinas de alteracao e exclusao³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if cAction == 'EDITA' .or. cAction == 'EXCLU'
    if !JA9->(EOF())
	  	if !SoftLock("JA9")
		 	Return
		endif
	EndIf
Endif


If	cAction == 'EDITA'
	//-- Monta a chave que compoe a pesquisa no arquivo JA9
	cCargo  := oTree:GetCargo()
	cCargo  := AllTrim( Subs( cCargo, 3, Len( cCargo ) ) )
	cCargo1 := cCargo
	cTitulo := "" // STR0012 //"Cadastro de Predios"
	
	JA9->( DbSetOrder( 1 ) )
	If	JA9->( MsSeek( xFilial('JA9') + JAI->( JAI_CODIGO + JAI_FASE + DtoS( JAI_DTNOR ) + cCargo ) ) )
		
		Inclui  := .f.
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Chama rotina para geracao de variaveis de memoria  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		ACAMemory("JA9")
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Monta a entrada de dados do arquivo                          ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		DEFINE MSDIALOG oDlg TITLE cTitulo FROM 9,0 TO TranslateBottom(.F.,28),80 OF oMainWnd
		
		aPosEnch := {,,(oDlg:nClientHeight - 4)/2,}  // ocupa todo o  espaço da janela
		
		EnChoice("JA9",,4,,,,, aPosEnch, aAltera, , , , , , ,.T. )
		
		ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{|| nOpca := 1,If(Obrigatorio(aGets,aTela) .and. A300SalOk(),oDlg:End(),(nOpca:=0,.f.))},{|| nOpca := 0,oDlg:End()})


		if nOpca == 1 
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Alteração de Lugares na sala e realocação automática dos alunos      ³
		//³que encontravam-se na sala anterior. DDA                             ³
		//³Esta realocação vale somente se existirem lugares nas próximas salas.³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			if M->JA9_LUGAR < JA9->JA9_LUGAR
				//-- Monta a chave que compoe a pesquisa no arquivo JA9
				cCargo := oTree:GetCargo()
				cCargo := AllTrim( Subs( cCargo, 3, Len( cCargo ) ) )
				cCargo1:= cCargo
				
				// pegar o node de quem esta sendo deletado
				cLocal  := substr(ccargo,1,TamSX3("JA1_LOCAL")[1])
				cPredio := substr(ccargo,7,TamSX3("JA1_CODPRE")[1])
				cAndar  := substr(ccargo,13,TamSX3("JA1_CODAND")[1])
				cSala   := substr(ccargo,16,TamSX3("JA1_CODSAL")[1])
				
				// verificar qtos candidatos estao alocados para esta ocorrencia de delecao
				cquery := " SELECT JA1_CODINS, JA1_NOME, JA1_PROSEL, JA1_EMAIL FROM" + RetSqlName("JA1")
				cQuery += " WHERE JA1_FILIAL = '"+ xFilial("JA1") + "'"
				cQuery += " AND JA1_PROSEL = '" + JAI->JAI_CODIGO + "'"
				cQuery += " AND JA1_FASATU = '" + JAI->JAI_FASE + "'"
				
				if !Empty(cLocal)
					cQuery += " AND JA1_LOCAL = '" + cLocal + "'"
					if !Empty(cPredio)
						cQuery += " AND JA1_CODPRE = '" + cPredio + "'"
						if !Empty(cAndar)
							cQuery += " AND JA1_CODAND = '" + cAndar + "'"
							if !Empty(cSala)
								cQuery += " AND JA1_CODSAL = '" + cSala + "'"
							endif
						endif
					endif
				endif
				
				cQuery += " AND D_E_L_E_T_ <> '*'"
				
				cQuery := ChangeQuery(cQuery)
				dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"CANDIDATO", .F., .T.)
				
				// total de candidatos na sala
				dbGoTop()
				count to nTCand
				dbGoTop()
			     
			
			Aca300Vaga(@nTVagas, cLocal, cPredio, cAndar, cSala)  
			If nTVagas > 0  .OR. nTCand < JA9->JA9_LUGAR 
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Verifica quantos alunos existem alocados atualmente na sala³
				//³e subtrai do número de vagas atualizado em Lugares sala    ³
				//³para posterior cálculo - dda                               ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If nTCand > (M->JA9_LUGAR - nTCand) .And.  M->JA9_LUGAR <> nTCand   
					nTCand := (nTCand - M->JA9_LUGAR)
					nOcupado:= JA9->JA9_LUGAR - nTCand 
				Else
					nOcupado:= JA9->JA9_LUGOCU
				Endif
				
				//atualizo o numero de vagas na ja9 para posteriormente efetuar o cálculo de quantos alunos
				//ficam na sala e quantos vão ser realocados para a próxima sala.
				dbselectarea("JA9")
				dbsetorder(1) // filial+codigo ps+fase+data prova+local+predio+sala
				if dbseek(xFilial("JA9")+JAI->JAI_CODIGO+JAI->JAI_FASE+DTOS(JAI->JAI_DTNOR)+cLocal+cPredio+cAndar+cSala)
					if Reclock("JA9",.f.)
						JA9->JA9_LUGOCU := nOcupado
						MsUnlock()
					endif
				endif
				
				if (nTCand > 0  .And. nOcupado > M->JA9_LUGAR)  .OR.  ( nTCand > 0  .And. M->JA9_LUGOCU > JA9->JA9_LUGOCU)
					
					MsgAlert(STR0019)		//Existem candidatos alocados nesse local
					If MsgYesNo(STR0020)	//Deseja realocar ?     
											
						nTotLugar := ( VAGAS->JA9_LUGAR - VAGAS->JA9_LUGOCU )
						
						if nTVagas >= nTCand // PODE ALOCAR
							
							While ! CANDIDATO->( Eof() ) .AND. nTCand > 0
								
								If ( ( nTotLugar ) > 0 )
									//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
									//³Enquanto houver Candidato, sera alocado.							 ³
									//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
									If nTCand > 0
									
										//altera a vaga no candidato
										dbselectarea("JA1")
										dbsetorder(1) // filial+codigo
										if dbseek(xFilial("JA1")+CANDIDATO->JA1_CODINS ) 
											If	JA1->JA1_LOCAL  == VAGAS->JA9_CODLOC .And. ;
												JA1->JA1_CODPRE == VAGAS->JA9_CODPRE .and. ;
												JA1->JA1_CODAND == VAGAS->JA9_ANDAR	  .And. ;
												JA1->JA1_CODSAL == VAGAS->JA9_CODSAL 
												lRealoc := .F.
											Else
												if Alltrim(cCargo) <> Alltrim(cCargo1)
												    lRealoc := .T.  
												endif
											
												if Reclock("JA1",.F.) // alterar
													JA1->JA1_LOCAL  := VAGAS->JA9_CODLOC
													JA1->JA1_CODPRE := VAGAS->JA9_CODPRE
													JA1->JA1_CODAND := VAGAS->JA9_ANDAR
													JA1->JA1_CODSAL := VAGAS->JA9_CODSAL
													MsUnlock() //grava
												endif
												
												//altera a vaga no candidato na JAV
												dbselectarea("JAV")
												dbsetorder(1) // filial+codigo
												if dbseek(xFilial("JAV")+JA1->JA1_CODINS+ JA1->JA1_PROSEL+JA1->JA1_FASATU)
													While ! JAV->( Eof() ) .AND. JAV->(JAV_FILIAL+JAV_CODCAN+JAV_CODPRO+JAV_CODFAS) == JA1->(JA1_FILIAL+JA1_CODINS+JA1_PROSEL+JA1_FASATU)
														if Reclock("JAV",.F.) // alterar
															JAV->JAV_CODLOC := VAGAS->JA9_CODLOC
															JAV->JAV_CODPRE := VAGAS->JA9_CODPRE
															JAV->JAV_ANDAR  := VAGAS->JA9_ANDAR
															JAV->JAV_CODSAL := VAGAS->JA9_CODSAL
															JAV->( MsUnlock() ) //grava
														endif
														JAV->( dbskip() )
													End
													
												endif
												
												//atualizo o numero de vagas na ja9
												dbselectarea("JA9")
												dbsetorder(1) // filial+codigo ps+fase+data prova+local+predio+sala
												
												if dbseek(xFilial("JA9")+VAGAS->JA9_CODIGO+VAGAS->JA9_FASE+VAGAS->JA9_DTNOR+VAGAS->JA9_CODLOC+VAGAS->JA9_CODPRE+VAGAS->JA9_ANDAR+VAGAS->JA9_CODSAL)
													if Reclock("JA9",.f.)
														JA9->JA9_LUGOCU := JA9->JA9_LUGOCU + 1
														MsUnlock()
														nTotLugar -= 1
													endif
												endif
												//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
												//³Controle para identificar que o candidato foi alocado.			 ³
												//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
												nTCand -= 1
												
											EndIf 
										EndIf	
									Endif
								else
									// procuro no proximo disponivel
									VAGAS->(dbskip())
									nTotLugar := ( VAGAS->JA9_LUGAR - VAGAS->JA9_LUGOCU )
									loop
								endif
								
								//ABRIR PONTO DE ENTRADA PARA MANDAR EMAIL
								If ExistBlock( "AcMsgLoc" ) .and. lRealoc
									lRetMsg := ExecBlock("AcMsgLoc", .F., .F., { alltrim(CANDIDATO->JA1_CODINS), alltrim(CANDIDATO->JA1_NOME) ,VAGAS->JA9_CODLOC, VAGAS->JA9_CODPRE, VAGAS->JA9_ANDAR, VAGAS->JA9_CODSAL, alltrim(CANDIDATO->JA1_PROSEL), CANDIDATO->JA1_EMAIL } )
									if ! lRetMsg
										AddErrorLog( STR0021 + CANDIDATO->JA1_CODINS )//ERRO NO ENVIO DO EMAIL CANDIDATO :
									endif
								endif
								
								CANDIDATO->( dbskip() )
							End
							
						else
							
							MsgAlert(STR0022)//nao ha vagas suficiente ou local disponivel
							
						endif
						
						CANDIDATO->( dbclosearea() )
						VAGAS->( dbclosearea() )
					Else
						CANDIDATO->( dbclosearea() )						
					EndIf
					
				else 
					
					//Aviso( STR0011, STR0032 ,{"OK"})
					CANDIDATO->( dbclosearea() )
					VAGAS->( dbclosearea() )
				endif
				
			Else
				MsgAlert(STR0033)       //"Não há vagas para realocar os alunos"
				CANDIDATO->( dbclosearea() )
				VAGAS->( dbclosearea() )
				lSemvaga := .T. 
			Endif  		
				
				dbselectarea("JAI")
				
			endif
		endif
		
		If nOpca == 1 .And. !lSemvaga
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Caso tenha a melhoria de Sub-Divisao (Tp. Candidato / Religiao / Deficiente)³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If JA9->( FieldPos( "JA9_TIPDEF" )) > 0 .and. JA9->( FieldPos( "JA9_TIPREL" )) > 0  .and. JA9->( FieldPos( "JA9_HRNDE" )) == 0
				ACA300Grava(JAI->JAI_CODIGO,JAI->JAI_FASE,JAI->JAI_DTNOR,M->JA9_CODLOC,M->JA9_CODPRE,M->JA9_ANDAR,M->JA9_CODSAL,M->JA9_DSALA,M->JA9_LUGAR,M->JA9_TPCAND,M->JA9_TIPDEF,M->JA9_TIPREL,JAI->JAI_ITEM)
			ElseIf JA9->( FieldPos( "JA9_TIPDEF" )) == 0 .and. JA9->( FieldPos( "JA9_TIPREL" )) ==  0 .and. JA9->( FieldPos( "JA9_HRNDE" )) > 0
				ACA300Grava(JAI->JAI_CODIGO,JAI->JAI_FASE,JAI->JAI_DTNOR,M->JA9_CODLOC,M->JA9_CODPRE,M->JA9_ANDAR,M->JA9_CODSAL,M->JA9_DSALA,M->JA9_LUGAR, M->JA9_TPCAND,"" ,"" ,JAI->JAI_ITEM, JAI->JAI_HRNDE, JAI->JAI_HRNATE)			
			Elseif JA9->( FieldPos( "JA9_TIPDEF" )) > 0 .and. JA9->( FieldPos( "JA9_TIPREL" )) >  0 .and. JA9->( FieldPos( "JA9_HRNDE" )) > 0
				ACA300Grava(JAI->JAI_CODIGO,JAI->JAI_FASE,JAI->JAI_DTNOR,M->JA9_CODLOC,M->JA9_CODPRE,M->JA9_ANDAR,M->JA9_CODSAL,M->JA9_DSALA,M->JA9_LUGAR, M->JA9_TPCAND,M->JA9_TIPDEF,M->JA9_TIPREL, JAI->JAI_ITEM, JAI->JAI_HRNDE, JAI->JAI_HRNATE)			
			Else
				ACA300Grava(JAI->JAI_CODIGO,JAI->JAI_FASE,JAI->JAI_DTNOR,M->JA9_CODLOC,M->JA9_CODPRE,M->JA9_ANDAR,M->JA9_CODSAL,M->JA9_DSALA,M->JA9_LUGAR,M->JA9_TPCAND,"","",JAI->JAI_ITEM)			
			Endif
		EndIf
		
		Inclui := .t.
					
	EndIf   
	
ElseIf cAction == 'EXCLU'
	If Aviso( STR0011,STR0012+AllTrim(oTree:GetPrompt()) + ' ?' ,{STR0013,STR0014}, 2, '' ) == 1 //'Atencao'###'Confirma a exclusao de '###'Sim'###'Nao'
		
		//-- Monta a chave que compoe a pesquisa no arquivo JA9
		cCargo := oTree:GetCargo()
		cCargo := AllTrim( Subs( cCargo, 3, Len( cCargo ) ) )
		cCargo1:= cCargo
		// pegar o node de quem esta sendo deletado
		cLocal := substr(ccargo,1,TamSX3("JA1_LOCAL")[1])
		cPredio := substr(ccargo,7,TamSX3("JA1_CODPRE")[1])
		cAndar := substr(ccargo,13,TamSX3("JA1_CODAND")[1])
		cSala := substr(ccargo,16,TamSX3("JA1_CODSAL")[1])
		
		// verificar qtos candidatos estao alocados para esta ocorrencia de delecao
		cquery := " SELECT JA1_CODINS, JA1_NOME, JA1_PROSEL, JA1_EMAIL 
		cQuery += " FROM" + RETSQLNAME("JA1")+ " JA1, " + RETSQLNAME("JAV")+ " JAV "
		cQuery += " WHERE JA1.JA1_FILIAL = '"+ xFilial("JA1") + "'" 
		cQuery += " AND JAV.JAV_FILIAL = '"+ xFilial("JAV") + "'" 
		cQuery += " AND JA1.JA1_CODINS = JAV.JAV_CODCAN "
		cQuery += " AND JA1.JA1_PROSEL = JAV.JAV_CODPRO " 
		cQuery += " AND JA1.JA1_PROSEL = '" + JAI->JAI_CODIGO + "'"
		cQuery += " AND JA1.JA1_FASATU = '" + JAI->JAI_FASE + "'"
		cQuery += " AND JAV.JAV_HIFASE = '" + JA9->JA9_HRNDE + "'"
		cQuery += " AND JAV.JAV_HFFASE = '" + JA9->JA9_HRNATE + "'"
	   
		if !Empty(cLocal)
			cQuery += " AND JA1.JA1_LOCAL = '" + cLocal + "'"
			if !Empty(cPredio)
				cQuery += " AND JA1.JA1_CODPRE = '" + cPredio + "'"
				if !Empty(cAndar)
					cQuery += " AND JA1.JA1_CODAND = '" + cAndar + "'"
					if !Empty(cSala)
						cQuery += " AND JA1.JA1_CODSAL = '" + cSala + "'"
					endif
				endif
			endif
		endif
		
		cQuery += " AND JA1.D_E_L_E_T_ <> '*'"  
		cQuery += " AND JAV.D_E_L_E_T_ <> '*'" 
		
		cQuery := ChangeQuery(cQuery)
		
		dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"CANDIDATO", .F., .T.)
		
		// total de candidatos na sala
		dbGoTop()
		count to nTCand
		dbGoTop()
	
		Aca300Vaga(@nTVagas, cLocal, cPredio, cAndar, cSala)  
		If nTVagas > 0  .OR. nTCand == 0
		
			if nTCand > 0
				
				MsgAlert(STR0019)//Existem candidatos alocados nesse local
				If MsgYesNo(STR0020)//Deseja realocar ?
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Inicializando as Variaveis de Controle					  ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				    
					nTotLugar := ( VAGAS->JA9_LUGAR - VAGAS->JA9_LUGOCU )
					
					if nTVagas >= nTCand // PODE ALOCAR
						
						While ! CANDIDATO->( Eof() ) .AND. nTCand > 0
							
							If ( nTotLugar ) > 0
								//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
								//³Enquanto houver Candidato, sera alocado.							 ³
								//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ							
								If nTCand > 0
								
									//altera a vaga no candidato
									dbselectarea("JA1")
									dbsetorder(1) // filial+codigo
									if dbseek(xFilial("JA1")+CANDIDATO->JA1_CODINS ) 
										If	JA1->JA1_LOCAL  == VAGAS->JA9_CODLOC .And. ;
											JA1->JA1_CODPRE == VAGAS->JA9_CODPRE .and. ;
											JA1->JA1_CODAND == VAGAS->JA9_ANDAR	  .And. ;
											JA1->JA1_CODSAL == VAGAS->JA9_CODSAL 
											lRealoc := .F.
										Else   
											if Alltrim(cCargo) <> Alltrim(cCargo1)
											    lRealoc := .T.  
											endif
											if Reclock("JA1",.F.) // alterar
												
												JA1->JA1_LOCAL  := VAGAS->JA9_CODLOC
												JA1->JA1_CODPRE := VAGAS->JA9_CODPRE
												JA1->JA1_CODAND := VAGAS->JA9_ANDAR
												JA1->JA1_CODSAL := VAGAS->JA9_CODSAL
												MsUnlock() //grava
												
											endif
											
											//altera a vaga no candidato na JAV
											dbselectarea("JAV")
											dbsetorder(1) // filial+codigo
											if dbseek(xFilial("JAV")+JA1->JA1_CODINS+ JA1->JA1_PROSEL+JA1->JA1_FASATU)
												
												While ! JAV->( Eof() ) .AND. JAV->(JAV_FILIAL+JAV_CODCAN+JAV_CODPRO+JAV_CODFAS) == JA1->(JA1_FILIAL+JA1_CODINS+JA1_PROSEL+JA1_FASATU)
													
													if Reclock("JAV",.F.) // alterar
														
														JAV->JAV_CODLOC := VAGAS->JA9_CODLOC
														JAV->JAV_CODPRE := VAGAS->JA9_CODPRE
														JAV->JAV_ANDAR  := VAGAS->JA9_ANDAR
														JAV->JAV_CODSAL := VAGAS->JA9_CODSAL
														JAV->( MsUnlock() ) //grava
														
													endif
													
													JAV->( dbskip() )
												End
												
											endif
											
											//atualizo o numero de vagas na ja9
											dbselectarea("JA9")
											dbsetorder(1) // filial+codigo ps+fase+data prova+local+predio+sala
											
											if dbseek(xFilial("JA9")+VAGAS->JA9_CODIGO+VAGAS->JA9_FASE+VAGAS->JA9_DTNOR+VAGAS->JA9_CODLOC+VAGAS->JA9_CODPRE+VAGAS->JA9_ANDAR+VAGAS->JA9_CODSAL)
												
												if Reclock("JA9",.f.)
													
													JA9->JA9_LUGOCU := JA9->JA9_LUGOCU + 1
													MsUnlock()
													
													nTotLugar -= 1
													
												endif
												
											endif           
											//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
											//³Controle para identificar que o candidato foi alocado.			 ³
											//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
											nTCand -= 1
										EndIf
									EndIf   
								Endif
								
								
							else
								// procuro no proximo disponivel
								VAGAS->(dbskip())
								
								nTotLugar := ( VAGAS->JA9_LUGAR - VAGAS->JA9_LUGOCU )
								cCargo1   := Alltrim(VAGAS->(JA9_CODLOC+JA9_CODPRE+JA9_ANDAR+JA9_CODSAL))
								loop
								
							endif
							
							//ABRIR PONTO DE ENTRADA PARA MANDAR EMAIL
							If ExistBlock( "AcMsgLoc" ) .and. lRealoc
								
								lRetMsg := ExecBlock("AcMsgLoc", .F., .F., { alltrim(CANDIDATO->JA1_CODINS), alltrim(CANDIDATO->JA1_NOME) ,VAGAS->JA9_CODLOC, VAGAS->JA9_CODPRE, VAGAS->JA9_ANDAR, VAGAS->JA9_CODSAL, alltrim(CANDIDATO->JA1_PROSEL), CANDIDATO->JA1_EMAIL } )
								
								if ! lRetMsg
									AddErrorLog( STR0021 + CANDIDATO->JA1_CODINS )//ERRO NO ENVIO DO EMAIL CANDIDATO :
								endif
								
							endif
							
							CANDIDATO->( dbskip() )
							
						End
						If lRealoc
							dbselectarea("JA9")
							dbsetorder(1)
							//DEPOIS DE REALOCAR TODOS - APAGA A(S) SALA(S) SOLICITADA(S)
							While JA9->( MsSeek( xFilial('JA9') + JAI->( JAI_CODIGO + JAI_FASE + DtoS( JAI_DTNOR ) + cCargo ) ) )
								RecLock('JA9',.F.)
								JA9->( DbDelete() )
								MsUnLock()
							EndDo
						
							oTree:DelItem()
							oTree:Refresh()
						Else

							MsgAlert(STR0022)//nao ha vagas suficiente ou local disponivel
						
						EndIf
					else
						
						MsgAlert(STR0022)//nao ha vagas suficiente ou local disponivel
						
					endif
					
					CANDIDATO->( dbclosearea() )
					VAGAS->( dbclosearea() )
					
				ELSE
				    lRet	:= .F.
					CANDIDATO->( dbclosearea() ) 
					VAGAS->( dbclosearea() )
				EndIf
				
			else
				cHorario := JA9->JA9_HRNDE + JA9->JA9_HRNATE
				dbselectarea("JA9")
				dbsetorder(1)  
				If JA9->(DbSeek( xFilial('JA9') + JAI->( JAI_CODIGO + JAI_FASE + DtoS( JAI_DTNOR ) + cCargo ) ) )
					While JA9->( !EOF() .AND. JA9_FILIAL + JA9_CODIGO + JA9_FASE + DTOS(JA9_DTNOR) + cCargo == xFilial('JA9') + JAI->( JAI_CODIGO + JAI_FASE + DtoS( JAI_DTNOR ) + cCargo ) ) 
					    If cHorario == JA9->JA9_HRNDE + JA9->JA9_HRNATE
							RecLock('JA9',.F.)
							JA9->( DbDelete() )
							MsUnLock()
						Endif                                 
						JA9->( DbSkip() )
					EndDo
				Endif	
				oTree:DelItem()
				oTree:Refresh()
				CANDIDATO->( dbclosearea() )
				VAGAS->( dbclosearea() )
			endif
		Else
			MsgAlert(STR0033)       //"Não há vagas para realocar os alunos"
			CANDIDATO->( dbclosearea() )
			VAGAS->( dbclosearea() )
			lSemvaga := .T.  
			lNVaga :=.T.
		Endif
	Else
		lRet	:= .F.	
	EndIf
	
	dbselectarea("JAI")
ElseIf cAction == 'VISUA'
	//-- Monta a chave que compoe a pesquisa no arquivo JA9
	cCargo := oTree:GetCargo()
	cCargo := AllTrim( Subs( cCargo, 3, Len( cCargo ) ) )
	
	aRotina :=	{	{ STR0002, 'AxPesqui', 0, 1 },; //'Pesquisar'
	{ STR0004, 'AxVisual', 0, 2 } } //'Visualizar'
	
	JA9->( DbSetOrder( 1 ) )
	If	JA9->( MsSeek( xFilial('JA9') + JAI->( JAI_CODIGO + JAI_FASE + DtoS( JAI_DTNOR ) + cCargo ) ) )
		AxVisual( 'JA9', JA9->( Recno() ), 2 )
	EndIf
	
ElseIf cAction == 'INCLU'

    lVerif := .F. // A cada nova inclusao as salas nao serao exibidas selecionadas.
	
	cCargo := oTree:GetCargo()
	
	JA5->( DbSetOrder( 1 ) )
	
	If	ConPad1(,,,'JA5')
		
		If	Left( cCargo, 2 ) == 'PS'				// Posicionado em Processo Seletivo, ira incluir; Local, Predio, Andar e Sala
			
			cSeek  := JA5->JA5_CODLOC 
			
			lFound := oTree:TreeSeek( 'LO' + cSeek )
			
			If	lFound
				Aviso( STR0011,AllTrim(oTree:GetPrompt()) + STR0015 ,{'Ok'},, '' )	 //'Atencao'###' ja esta na estrutura !'
			Else
				bWhileJA5:= { || JA5->( !Eof() .And. JA5->JA5_FILIAL + JA5->JA5_CODLOC  == xFilial('JA5') + cSeek ) }
				
				bWhileJA9:= { || JA9->( !Eof() .And. JA9_FILIAL + JA9_CODIGO + JA9_FASE + DtoS( JA9_DTNOR ) + JA9_CODLOC == xFilial('JA9') + JAI->( JAI_CODIGO + JAI_FASE + DtoS( JAI_DTNOR ) + cSeek ) ) }
			EndIf
			
		ElseIf	Left( cCargo, 2 ) == 'LO'				// Posicionado em Local, adicionar predio
			
			cSeek  := JA5->JA5_CODLOC + JA5->JA5_CODPRE
			
			lFound := oTree:TreeSeek( 'PR' + cSeek )
			
			If	lFound
				Aviso( STR0011,AllTrim(oTree:GetPrompt()) + STR0015 ,{'Ok'},, '' )	 //'Atencao'###' ja esta na estrutura !'
			Else
				bWhileJA5:= { || JA5->( !Eof() .And. JA5->JA5_FILIAL + JA5->JA5_CODLOC + JA5->JA5_CODPRE == xFilial('JA5') + cSeek ) }
				
				bWhileJA9:= { || JA9->( !Eof() .And. JA9_FILIAL + JA9_CODIGO + JA9_FASE + DtoS( JA9_DTNOR ) + JA9_CODLOC + JA9_CODPRE == xFilial('JA9') + JAI->( JAI_CODIGO + JAI_FASE + DtoS( JAI_DTNOR ) + cSeek ) ) }
			EndIf
			
		ElseIf	Left( cCargo, 2 ) == 'PR'				// Posicionado em Predio, adicionar andar
			
			cSeek  := JA5->JA5_CODLOC + JA5->JA5_CODPRE + JA5->JA5_ANDAR
			
			lFound := oTree:TreeSeek( 'AN' + cSeek )
			
			If	lFound
				Aviso( STR0011,AllTrim(oTree:GetPrompt()) + STR0015 ,{'Ok'},, '' )	 //'Atencao'###' ja esta na estrutura !'
			Else
				bWhileJA5:= { || JA5->( !Eof() .And. JA5->JA5_FILIAL + JA5->JA5_CODLOC + JA5->JA5_CODPRE + JA5->JA5_ANDAR == xFilial('JA5') + cSeek ) }
				
				bWhileJA9:= { || JA9->( !Eof() .And. JA9_FILIAL + JA9_CODIGO + JA9_FASE + DtoS( JA9_DTNOR ) + JA9_CODLOC + JA9_CODPRE + JA9_ANDAR == xFilial('JA9') + JAI->( JAI_CODIGO + JAI_FASE + DtoS( JAI_DTNOR ) + cSeek ) ) }
			EndIf
			
		ElseIf	Left( cCargo, 2 ) == 'AN'				// Posicionado em Andar, adicionar sala
			
			cSeek  := JA5->JA5_CODLOC + JA5->JA5_CODPRE + JA5->JA5_ANDAR + JA5->JA5_CODSAL
			
			lFound := oTree:TreeSeek( 'SA' + cSeek )
			
			If	lFound
				Aviso( STR0011,AllTrim(oTree:GetPrompt()) + STR0015 ,{'Ok'},, '' )	 //'Atencao'###' ja esta na estrutura !'
			Else
				bWhileJA5:= { || JA5->( !Eof() .And. JA5->JA5_FILIAL + JA5->JA5_CODLOC + JA5->JA5_CODPRE + JA5->JA5_ANDAR + JA5->JA5_CODSAL == xFilial('JA5') + cSeek ) }
				
				bWhileJA9:= { || JA9->( !Eof() .And. JA9_FILIAL + JA9_CODIGO + JA9_FASE + DtoS( JA9_DTNOR ) + JA9_CODLOC + JA9_CODPRE + JA9_ANDAR + JA9_CODSAL == xFilial('JA9') + JAI->( JAI_CODIGO + JAI_FASE + DtoS( JAI_DTNOR ) + cSeek ) ) }
			EndIf
			
		EndIf
		
	EndIf
	
	If	ValType(bWhileJA9) == 'B'
		ACA300CopyJA5( cSeek, bWhileJA5 )
		
		ACA300Monta( oTree, cSeek, bWhileJA9 )
		
		oTree:Refresh()
	EndIf
	
EndIf
RestArea(aAreaJA9)
RestArea(aAreaJA5)
RestArea(aAreaAnt)
Return lRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ACA300MAct³ Autor ³ Alex Egydio           ³ Data ³13/02/2001³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de chamada do menu                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ACA300MAct( ExpO1, ExpN1, ExpN2, ExpO2 )                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Logico                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpO1 -> Objeto Tree / ExpN1 -> Dimensao X                 ³±±
±±³          ³ ExpN2 -> Dimensao Y  / ExpO2 -> Objeto Menu                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function ACA300MAct( oTree, nX, nY, oMenu )
Local cCargo	:= ''

//-- Desabilita todos os itens do menu
AEval( oMenu:aItems, { |x| x:Disable() } )

cCargo := oTree:GetCargo()

//-- Habilita as opcoes de acordo com a entidade do tree
If	Left( cCargo, 2 ) == 'PS'				// Processo Seletivo
	oMenu:aItems[2]:Enable()
ElseIf Left( cCargo, 2 ) == 'LO'		// Local
	oMenu:aItems[1]:Enable()
	oMenu:aItems[2]:Enable()
	oMenu:aItems[4]:Enable()
ElseIf Left( cCargo, 2 ) == 'PR'		// Predio
	oMenu:aItems[1]:Enable()
	oMenu:aItems[2]:Enable()
	oMenu:aItems[4]:Enable()
ElseIf Left( cCargo, 2 ) == 'AN'		// Andar
	oMenu:aItems[1]:Enable()
	oMenu:aItems[2]:Enable()
	oMenu:aItems[4]:Enable()
ElseIf Left( cCargo, 2 ) == 'SA'		// Sala
	oMenu:aItems[1]:Enable()
	oMenu:aItems[3]:Enable()
	oMenu:aItems[4]:Enable()
EndIf

//-- Ativa o menu popup
oMenu:Activate( nX, nY, oTree )

Return NIL
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ACA300Copy³ Autor ³ Alex Egydio           ³ Data ³20.11.2001³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Copia Locais x Predios x Salas para Processo Seletivo x    ³±±
±±³          ³ Fase x Locais.                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Chave de pesquisa no arquivo JA5                   ³±±
±±³          ³ ExpB1 = Bloco contendo a expressao para o while            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function ACA300CopyJA5( cSeek, bWhile )
Local aAreaAnt	:= GetArea()
Local aAreaJA5	:= JA5->(GetArea())

JA5->( DbSetOrder( 1 ) )

JA5->( DbSeek( xFilial('JA5') + cSeek, .T. ) )

While Eval( bWhile )
	
	RegToMemory('JA5',.F.)
    If lAgenda
		ACA300Grava(JAI->JAI_CODIGO,JAI->JAI_FASE,JAI->JAI_DTNOR,M->JA5_CODLOC,M->JA5_CODPRE,M->JA5_ANDAR,M->JA5_CODSAL,M->JA5_DESCSA,M->JA5_LUGAR, , , , JAI->JAI_ITEM, JAI->JAI_HRNDE, JAI->JAI_HRNATE)
	else
		ACA300Grava(JAI->JAI_CODIGO,JAI->JAI_FASE,JAI->JAI_DTNOR,M->JA5_CODLOC,M->JA5_CODPRE,M->JA5_ANDAR,M->JA5_CODSAL,M->JA5_DESCSA,M->JA5_LUGAR, , , , JAI->JAI_ITEM,,)	
	endif
	
	JA5->( DbSkip() )
EndDo

RestArea(aAreaJA5)
RestArea(aAreaAnt)
Return NIL
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ACA300Mont³ Autor ³ Alex Egydio           ³ Data ³20.11.2001³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Monta o tree com a estrutura para o processo seletivo.     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpO1 = Objeto tree                                        ³±±
±±³          ³ ExpC1 = Expressao para pesquisa no arquivo JA9             ³±±
±±³          ³ ExpB1 = Expressao usada pelo while                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function ACA300Monta( oTree, cSeek, bWhile )
Local aAreaAnt	 := GetArea()
Local aAreaJA3	 := JA3->(GetArea())
Local aAreaJA4	 := JA4->(GetArea())
Local aAreaJA9	 := JA9->(GetArea())
Local cPasta	 := ''
Local cLocal	 := ''
Local cPredio	 := ''
Local cAndar	 := ''
Local aLocAnt    := {}
Local aAndAnt    := {}
Local i
Local aPreAnt    := {}  
Local nPos       := 0 
Local nPos1      := 0
Local nPos2      := 0
Local cLocalAnt  := ""
Local cPredAnt   := ""  
Local cPredioAnt := ""

JA9->( DbSetOrder( 1 ) )
JA9->( DbSeek( xFilial('JA9') + JAI->( JAI_CODIGO + JAI_FASE + DtoS( JAI_DTNOR ) + cSeek ), .T. ) )

While Eval( bWhile )
	If JA9->JA9_ITEM == JAI->JAI_ITEM
		If	cLocal != JA9->JA9_CODLOC
			cLocal := JA9->JA9_CODLOC
			AAdd( aLocAnt, { cLocal } ) // Adiciona Locais anteriores para verificação de andares
			cPasta := Posicione('JA3',1,xFilial('JA3') + cLocal, 'JA3_DESLOC')
			
			If !oTree:TreeSeek( 'LO' + cLocal )
				//-- Posiciona na pasta Processo seletivo para adicionar os locais.
				oTree:TreeSeek( 'PS' + JAI->( JAI_CODIGO + JAI_FASE + DtoS( JAI_DTNOR ) ) )
				cPredio := ""
				cAndar  := ""
				oTree:AddItem( cPasta, 'LO' + cLocal, 'FOLDER5','FOLDER6',,,2)
			EndIf
			
		EndIf
		
		If	cPredio != JA9->JA9_CODPRE
			cPredio := JA9->JA9_CODPRE
			cPasta  := Posicione('JA4',1,xFilial('JA4') + cLocal + cPredio, 'JA4_DESPRE')
			
			If !oTree:TreeSeek( 'PR' + cLocal + cPredio )
				//-- Posiciona na pasta Locais para adicionar os predios.
				oTree:TreeSeek( 'LO' +  cLocal )
				AAdd( aPreAnt, { cPredio } ) // Adiciona Locais anteriores para verificação de andares
				oTree:AddItem( cPasta, 'PR' + cLocal + cPredio, 'FOLDER5','FOLDER6',,,2)
				
			EndIf
			
		EndIf
		
		nPos := aScan( aLocAnt, { |x| x[1] == cLocal } ) // Procura por Locais adicionados para verificação de andares		
		if ! nPos > 0
		   cAndar := ""
		endif	
		
		If cLocal+cPredioAnt+cAndar != JA9->JA9_CODLOC+JA9->JA9_CODPRE+JA9->JA9_ANDAR
			cAndar := JA9->JA9_ANDAR
			cPredioAnt := JA9->JA9_CODPRE
	 //		cPasta := Iif(JA4->JA4_TERREO == "1" .and. Val(cAndar) == JA4->JA4_ANDINI,STR0017,STR0018+StrZero(Val(cAndar)-Iif(JA4->JA4_TERREO == "1",JA4->JA4_ANDINI,0),3))	//"TERREO"###"ANDAR "
	        
	        if JA4->JA4_TERREO == "1" .and. Val(cAndar) == 0 //Se for TERREO
	        	cPasta := STR0017 //"TERREO"
	        else	
	        	cPasta := STR0018+cAndar   //"ANDAR "
	        
	        endif
	        
			If	!oTree:TreeSeek( 'AN' + cLocal + cPredio + cAndar  )
				//-- Posiciona na pasta Predio para adicionar os andares.
				oTree:TreeSeek( 'PR' +  cLocal + cPredio )
				AAdd( aAndAnt, { cAndar,cLocalAnt,cPredAnt } ) // Adiciona Andares anteriores para verificação de andares
				oTree:AddItem( cPasta, 'AN' + cLocal + cPredio + cAndar , 'FOLDER5','FOLDER6',,,2)
			EndIf
			
		EndIf
		
		//-- Posiciona na pasta Andar para adicionar as salas.
		oTree:TreeSeek( 'AN' + cLocal + cPredio + cAndar  )
		
		If !oTree:TreeSeek( 'SA' + cLocal + cPredio + cAndar + JA9->JA9_CODSAL )
		  	If lVerif = .F.	  
				oTree:AddItem( JA9->JA9_DSALA, 'SA' + cLocal + cPredio + cAndar + JA9->JA9_CODSAL + JA9->JA9_ITEM, 'UNCHECKED',,,,2)
				oTree:ABMPS[3][1] := "UNCHECKED"                
				oTree:Refresh()
			Else
				oTree:AddItem( JA9->JA9_DSALA, 'SA' + cLocal + cPredio + cAndar + JA9->JA9_CODSAL + JA9->JA9_ITEM, 'CHECKED',,,,2)
				
				oTree:Refresh()
				
				cCargo := oTree:GetCargo()
				
				Aadd( aCheck, { JA9->JA9_CODIGO,JA9->JA9_FASE,Dtos(JA9->JA9_DTNOR),JA9->JA9_CODLOC, JA9->JA9_CODPRE,;
								JA9->JA9_ANDAR,JA9->JA9_CODSAL, oTree:ABMPS[3][1]})
	
			Endif
			
		EndIf
	Endif
	JA9->( DbSkip() )
EndDo
cSeek := ""

RestArea(aAreaJA9)
RestArea(aAreaJA4)
RestArea(aAreaJA3)
RestArea(aAreaAnt)
Return( .T. )

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±³Fun‡„o    ³ACA300Grava³ Autor³ Alex Egydio        ³ Data ³20.11.2001   ³±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³Descri‡„o ³ Gravacao no arquivo Processo Seletivo x Fase x Local.      ³±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ MP811 - SIGAGE - Processo Seletivo                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function ACA300Grava(cPrSel,cFase,dDtnor,cLocal,cPredio,cAndar,cSala,cDscSala,nLugar,cTpCand,cTipDef,cTipRel,cItem,cHrnDe,cHrnAte)
Local aAreaAnt	:= GetArea()
Local aAreaJA9	:= JA9->(GetArea())

Default cItem   := Space(tamsx3("ja9_item")[1])

           
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Alterado o Tipo do Candidato Geral, pois a estrutura foi alterada e nao terao³
//³mais 5 Tipos e sim somente 2, os demais foram sub-divididos		  			³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ                                                 
If JA9->( FieldPos( "JA9_TIPDEF" )) > 0 .and. JA9->( FieldPos( "JA9_TIPREL" )) > 0
	DEFAULT cTpCand := "3"
	DEFAULT cTipDef := "4"
	DEFAULT cTipRel := "2"
Else
	DEFAULT cTpCand := "6"
Endif
       
if lAgenda
	JA9->(dbSetOrder(6))
	JA9->(dbSeek(xFilial('JA9') + cPrSel + cFase + DtoS( dDtnor ) + cHrnDe + cHrnAte +cLocal + cPredio + cAndar + cSala))
else
	JA9->(dbSetOrder(1))
	JA9->(dbSeek( xFilial('JA9') + cPrSel + cFase + DtoS( dDtnor )  + cLocal + cPredio + cAndar + cSala + cItem) )
endif

If	JA9->(Found())
	RecLock('JA9',.F.)
Else
	RecLock('JA9',.T.)
EndIf
JA9->JA9_FILIAL	:= xFilial('JA9')
JA9->JA9_CODIGO	:= cPrSel
JA9->JA9_FASE	:= cFase
If lAgenda
	JA9->JA9_HRNDE  := cHrnDE
	JA9->JA9_HRNATE := cHrnATE 
EndIf
JA9->JA9_DTNOR  := dDtnor
JA9->JA9_CODLOC	:= cLocal
JA9->JA9_CODPRE	:= cPredio
JA9->JA9_ANDAR	:= cAndar
JA9->JA9_CODSAL	:= cSala
JA9->JA9_DSALA	:= cDscSala
JA9->JA9_LUGAR	:= nLugar
JA9->JA9_TPCAND := cTpCand 
JA9->JA9_ITEM   := cItem  

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Caso tenha a melhoria de Sub-Divisao (Tp. Candidato / Religiao / Deficiente)³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If JA9->( FieldPos( "JA9_TIPDEF" )) > 0 .and. JA9->( FieldPos( "JA9_TIPREL" )) > 0
	JA9->JA9_TIPDEF := cTipDef
	JA9->JA9_TIPREL := cTipRel
Endif
JA9->(MsUnLock())

RestArea(aAreaJA9)
RestArea(aAreaAnt)
Return NIL

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ACAW300LOCºAutor  ³WILKER A VALLADARES º Data ³  14/08/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ LISTA OS LOCAIS DISPONIVEIS PARA UM DETERMINADO PROCESSO   º±±
±±º          ³ SELETIVO                                                   º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ cProcesso - Codigo do Processo Seletivo                    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³ aRet[n][1] - Codigo do Local                               º±±
±±º          ³ aRet[n][2] - Descricao do Local                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP6 WEB                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
FUNCTION ACAW300LOC(cProcesso)
// guarda ambiente anterior
Local nOrder  := JA9->(indexord())
Local aRet    := {}

cProcesso := Padr(cProcesso,TamSx3("JA9_CODIGO")[1])

dbselectarea("JA3")

// ordem por codigo ( processo seletivo )
JA9->(dbSetorder(1))

// gravar array de retorno
JA9->(dbSeek(xFilial("JA9")+cProcesso+"001")) // posicionar em 1a fase

// navegar pelo processo
While JA9->JA9_FILIAL == xFilial("JA9") .and. ALLTRIM(JA9->JA9_CODIGO) == ALLTRIM(cProcesso)  .and.  ! JA9->(EOF())
	if aScan(aRet,{|x| ALLTRIM(x[1]) == ALLTRIM(JA9->JA9_CODLOC) }) == 0
		//adiciona somente codigo de locais diferentes
		AADD(aRet,{ALLTRIM(JA9->JA9_CODLOC),Alltrim(Posicione("JA3",1,xFilial("JA3")+JA9->JA9_CODLOC,"JA3_DESLOC"))  } )
	endif
	
	JA9->(dbskip())
End

// restaurar ambiente anterior
JA9->(dbSetOrder(nOrder))
Return aRet    



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AjustaSx  ºAutor  ³Denis D. Almeida    º Data ³  03/11/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Ajusta o Dicionário de Dados                                º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Gestao Educacional                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AjustaSX()

SX3->( dbSetOrder(2) )
if SX3->( dbSeek( "JA9_LUGAR" ) ) .and. SX3->X3_VALID <> " "
	RecLock("SX3", .F.) 
	SX3->X3_VALID  := " "  // Apaga Validação existente durante dvalidação de diminuição de vagas nas salas de aula para posterior realocação
	SX3->( msUnlock() )
endif

if SX3->( dbSeek( "JA9_TPCAND" ) ) .and. SX3->X3_VALID <> 'Pertence("123")'
	RecLock("SX3", .F.) 
	SX3->X3_VALID  := 'Pertence("123")'  // Altera Valid de Pertence("12") para Pertence("123") 
	SX3->( msUnlock() )
endif

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ACA300CHK ³ Autor ³ Cristina S. Souza     ³ Data ³30.10.2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Verifica o status da sala, se esta checada ou nao.        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ACA300CHK(ExpO1,ExpA2) 				                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpO1 = variavel oTree									  ³±±
±±³          ³ ExpA2 = Array (aCheck) que contem as salas selecionadas	  ³±±
±±³ 				   checadas).	 									  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±*/


Function ACA300CHK(oTree,aCheck)              
Local cCargo	:= ''
Local i         := 0 
Local nPos   	:= 0

cCargo := oTree:GetCargo()

If	Left( cCargo, 2 ) == 'SA'
    
                                                                                      	
	nPos := aScan( aCheck, { |x| x[4] + x[5] + x[6] + AllTrim(x[7]) + x[8] == AllTrim(Substr(cCargo,3,21))+ "CHECKED"}) 
                                                                                              
	if nPos > 0 .And. aCheck[nPos][8] == "CHECKED"
	
       If !lNVaga 
        If ACA300Menu( @oTree, 'EXCLU' )  

			For i:=1 to Len(aCheck) 
        	
				If ValType( aCheck[i] ) != "U" /* Se a posicao do array nao estiver vazio, a sala corrente sera 
					    eliminada do array pois como ela nao esta mais selecionada, seu valor nao deve ser armazenado.
                
           		         CODLOC      CODPRE        ANDAR                  SALA                                 */
		    		If aCheck[i][4]+aCheck[i][5]+aCheck[i][6]+AllTrim(aCheck[i][7]) == AllTrim(Substr(cCargo,3,21))  
						aDel(aCheck,i)
						aSize(aCheck,Len(aCheck)-1)
						Exit
		    		Endif
			    
           		Endif
        	Next i
        EndIf
       EndIf
      
	Else       
	
	//Neste caso a figura nao esta selecionada e sera selecionada com o codigo abaixo. Como ela esta selecionada seu valor deve ser armazenado no array.
	
		oTree:ChangeBMP("CHECKED","CHECKED",,,cCargo)
	   	oTree:ABMPS[3][1] := "CHECKED"  
		
		// Abaixo a sala que recebeu o duplo-click sera armazenada no array para que a mesma possa ser gravada.
        //                                                                             CODLOC                                        
		Aadd( aCheck, {JAI->JAI_CODIGO,JAI->JAI_FASE,Dtos(JAI->JAI_DTNOR),Substr( cCargo, 3, 6 ),;
		                Substr( cCargo, 9, 6 ), Substr( cCargo, 15, 3 ),Substr( cCargo, 18, 6 ),oTree:ABMPS[3][1]})
		//         			    CODPRE						ANDAR                     SALA

	Endif

Endif
    
oTree:Refresh()

Return oTree             

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±³Fun‡„o    ³AC300UNGR ³ Autor ³ Cristina S. Souza     ³ Data ³30.10.2006³±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³Descri‡„o ³ Exclusao das salas que nao foram selecionadas              ³±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ MP811 - SIGAGE - Manutencao Salas x PS                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function AC300UNGR(aCheck,cHoraI,cHoraF)
Local cQuery 	:= ""
Local i         := 0
Local lDel		:= .F.
                                                   
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Seleciona todos os registros da JA9, que sejam iguais ao PS/FASE/DT/Hora do PS selecionado para manutencao³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cQuery := "SELECT JA9_CODIGO COD, JA9_FASE FASE, JA9_DTNOR DTNOR, JA9_CODLOC LOC, "
cQuery += " JA9_CODPRE PRE, JA9_ANDAR AN, JA9_CODSAL SAL, R_E_C_N_O_ JA9_RECNO "
cQuery += " FROM "+RetSqlName("JA9")
cQuery += "	WHERE JA9_FILIAL = '"+ xfilial("JA9")  + "'"
cQuery += "	  AND JA9_CODIGO = '"+ JAI->JAI_CODIGO + "'"
cQuery += "   AND JA9_FASE   = '"+ JAI->JAI_FASE   + "'"
cQuery += "   AND JA9_DTNOR  = '"+ Dtos(JAI->JAI_DTNOR) + "'"  
cQuery += "   AND JA9_ITEM   = '"+ JAI->JAI_ITEM+"'"
if lAgenda
	cQuery += " AND JA9_HRNDE = '" + cHoraI + "' " 
	cQuery += " AND JA9_HRNATE = '" + cHoraF + "' "  
endif
cQuery += "   AND D_E_L_E_T_ = ' ' "
cQuery := ChangeQuery(cQuery)
iif(Select('TrbDeleta')>0,TrbDeleta->(dbCloseArea()),Nil)
dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"TrbDeleta", .F., .T.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Compara as salas presentes no arquivo JA9 com as marcadas no array aCheck³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
While TrbDeleta->( !EoF() )
		For i:=1 to Len(aCheck)
			If ValType( aCheck[i] ) != "U"
	  			If aCheck[i][1]+aCheck[i][2]+aCheck[i][3]+aCheck[i][4]+aCheck[i][5]+aCheck[i][6]+aCheck[i][7] ==;
	  				TrbDeleta->COD+TrbDeleta->FASE+TrbDeleta->DTNOR+ TrbDeleta->LOC + TrbDeleta->PRE + TrbDeleta->AN + TrbDeleta->SAL
					lDel := .F.
					Exit
				Else
					lDel := .T.
				Endif
			Else
				lDel := .T.
			Endif
		Next i
	
		If lDel
			JA9->(dbGoTo(TrbDeleta->JA9_RECNO))
			RecLock('JA9',.F.)
			JA9->(dbDelete() )
			JA9->(msUnLock())
		EndIf
		TrbDeleta->( dbSkip() )
End

TrbDeleta->( dbclosearea() )
dbSelectArea("JA2")

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ACAA300   ºAutor  ³Fernando Amorim     º Data ³  28/11/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³verifica se ha vagas nas salas para alocacao                º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ SIGAGE - Processo Seletivo                                 ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function Aca300Vaga(nTVagas, cLocal, cPredio, cAndar, cSala)   
Local nVoltas 	:= 1
Local lVagas 	:= .F. 

If  Alltrim(cPredio) == ""
    nVoltas := 4
ElseIf Alltrim(cAndar) == ""
    nVoltas := 3
ElseIf Alltrim(cSala) == ""
    nVoltas := 2
EndIf        
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Enquanto nao encontrar Vagas ou nao terminar o numero de   ³
//³voltas necessarias para busca, executar a query:  		  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Do While !lVagas	
	// verificar se na proximas salas possuem vagas
	cquery := "select JA9_CODIGO, JA9_FASE, JA9_DTNOR, JA9_CODLOC, JA9_CODPRE, JA9_ANDAR, JA9_CODSAL, JA9_LUGAR, JA9_LUGOCU, ( SUM(JA9_LUGAR) - SUM(JA9_LUGOCU) ) LIVRES "
	cquery += " from "+RetSqlName("JA9")
	cquery += "	where JA9_FILIAL = '"+xfilial("JA9")+ "'"
	cquery += "	AND JA9_CODIGO = '"+JAI->JAI_CODIGO+"'"
	cquery += " AND JA9_FASE = '"+JAI->JAI_FASE+"'"
	cquery += " AND JA9_DTNOR = '"+DTOS(JAI->JAI_DTNOR)+"'"
	cquery += " AND D_E_L_E_T_ <> '*' "
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Caso seja a Volta 1, a busca sera diferindo apenas a Sala inicial ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ							
	if nVoltas == 1
		cQuery += "	AND JA9_CODLOC = " + "'" +cLocal+"'" + " AND JA9_CODPRE = "+ "'"+cPredio+"'" + " AND JA9_ANDAR = " + "'"+cAndar+"'" + "AND JA9_CODSAL <> " + "'"+cSala+"'"
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Caso seja a Volta 2, ou seja, nao encontrou nenhuma sala com vagas³
	//³no andar inicial, a busca sera diferindo apenas o Andar			 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	elseif nVoltas == 2
		cQuery += "	AND JA9_CODLOC = " + "'" +cLocal+"'" + " AND JA9_CODPRE = "+ "'"+cPredio+"'" + " AND JA9_ANDAR <> " + "'"+cAndar+"'"
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Caso seja a Volta 3, ou seja, nao encontrou nenhuma sala com vagas³
	//³no predio inicial, a busca sera diferindo apenas o Predio		 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	elseif nVoltas == 3
		cQuery += "	AND JA9_CODLOC = " + "'" +cLocal+"'" + " AND JA9_CODPRE <> "+ "'"+cPredio+"'"
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Caso seja a Volta 4, ou seja, nao encontrou nenhuma sala com vagas³
	//³no local inicial, a busca sera diferindo apenas o Local			 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	elseif nVoltas == 4
		cQuery += "	AND JA9_CODLOC <> " + "'" +cLocal+"'"
	endif
	
	cQuery += " GROUP BY JA9_CODIGO, JA9_FASE, JA9_DTNOR, JA9_CODLOC, JA9_CODPRE, JA9_ANDAR, JA9_CODSAL, JA9_LUGAR, JA9_LUGOCU "
	
	cQuery := ChangeQuery(cQuery)
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"VAGAS", .F., .T.)
	
	//-- Não dá para colocar um SUM na query acima, então faço uma somatória de todas as vagas livres
	//-- para a realocação dos alunos.
	nTVagas := 0
	VAGAS->(DBGoTop())
	VAGAS->(DBEval({ || nTVagas += LIVRES }))
	VAGAS->(DBGoTop())    

	if ExistBlock ("AC300PSFS") // PE para ajustes após a exclusão de salas
		ExecBlock( "AC300PSFS", .F., .F., (VAGAS->JA9_CODIGO,VAGAS->JA9_LUGAR,VAGAS->JA9_CODPRE,VAGAS->JA9_ANDAR))  
	endIf      
	
	nVoltas ++
	If nTVagas > 0  .or. nVoltas > 4
		lVagas := .T.    
	else
		VAGAS->( dbclosearea() )
	Endif
	    
End							

Return (nTVagas)
                  
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³A300SalOk ºAutor  ³Karen Honda         º Data ³  16/07/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Validacao dos campos de particularidade                     º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ SIGAGE - Processo Seletivo                                 ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function A300SalOk()   
Local lPart     := JA9->( FieldPos( "JA9_TIPDEF" )) > 0 .and. JA9->( FieldPos( "JA9_TIPREL" )) > 0 
Local lRet		:= .T.

If M->JA9_LUGOCU > 0 .and. ( M->JA9_TPCAND <> JA9->JA9_TPCAND .or. Iif(lPart,( M->JA9_TIPDEF <> JA9->JA9_TIPDEF .or. M->JA9_TIPREL <> JA9->JA9_TIPREL), .F.)  )  
	If Aviso(STR0011,STR0034 , {STR0013,STR0014} ) == 2     // "Existem candidatos alocados nesta sala, deseja alterar a configuração da sala mesmo assim ?"
		lRet := .F.
	EndIf	
EndIf

Return lRet                                   

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ MenuDEF  º Autor ³Karen Honda         º Data ³05/05/2009   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Implementa menu funcional                                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Menus                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function MenuDef()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Array contendo as Rotinas a executar do programa               ³
//³ ----------- Elementos contidos por dimensao ------------              ³
//³ 1. Nome a aparecer no cabecalho                                       ³
//³ 2. Nome da Rotina associada                                           ³
//³ 3. Usado pela rotina                                                  ³
//³ 4. Tipo de Transa‡„o a ser efetuada                                   ³
//³    1 - Pesquisa e Posiciona em um Banco de Dados                      ³
//³    2 - Manutenção                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local  aRotina	:= 			{{ OemToAnsi(STR0002)	,'AC300Pesq'  ,0,1},; //'Pesquisar'
					 		 { OemToAnsi(STR0003)	,'ACAA300Mnt' ,0,2}}  //'Manutencao'


Return aRotina
