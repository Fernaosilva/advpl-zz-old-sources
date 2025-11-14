#INCLUDE "PROTHEUS.CH"
#INCLUDE "GPRA100.CH"
#INCLUDE "GPRDEF.CH"

/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбдддддддддддбдддддддбддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFun┤└o    ЁGPRA100    ЁAutor  Ё Henry Fila           Ё Data Ё 20/10/03 Ё╠╠
╠╠цддддддддддедддддддддддадддддддаддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤└o Ё Extracao de resultados da pesquisa                         Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё Uso      Ё SIGAGPR                                                    Ё╠╠
╠╠цддддддддддедддддддддддддддбдддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁAnalista  Ё Data/Bops/Ver ЁManutencao Efetuada                         Ё╠╠
╠╠цддддддддддеддддддддбддддддедддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁMarcelo K.Ё09/08/04Ё710   ЁRevisao do fonte:Sintaxe,Documentacao,LogicaЁ╠╠
╠╠Ё          Ё        Ё      Ё                                            Ё╠╠
╠╠Ё          Ё        Ё      Ё                                            Ё╠╠
╠╠юддддддддддаддддддддаддддддадддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function GPRA100(aRotAuto,nOpc)

//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Declaracao de Variaveis                                             Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды

Local aCores        := {}

Private cCadastro 	:= STR0001 //"Extracao de Resultados"
Private cString   	:= "SKC"      	// Alias de Trabalho

Private aRotina 	:= 	MenuDef()

Aadd(aCores,{"SKC->KC_STATUS == '2'","BR_VERMELHO"}) //Pesquisa desativada 
Aadd(aCores,{"SKC->KC_STATUS == '1'","BR_VERDE"}) //Pesquisa ativa 

mBrowse( 6,1,22,75,"SKC",,,,,,aCores)

Return( .T. )

/*/
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFunГЦo    Ё MenuDef  Ё Autor Ё Conrado Q. Gomes      Ё Data Ё 12.12.06 Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤┘o Ё DefiniГЦo do aRotina (Menu funcional)                      Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁSintaxe   Ё MenuDef()                                                  Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁParametrosЁ                                                            Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё Uso      Ё SIGAGPR                                                    Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Static Function MenuDef()
	Local aRotina := {	{STR0002,"AxPesqui"  ,0,1} ,;	//"Pesquisar"
						{STR0003,"Gpr010Man"  ,0,2} ,;	//"Visualizar"
						{STR0004,"Gpr100Exp" ,0,4},;   //Exportacao 
						{STR0012,"Gpr100Leg" ,0,4}}	    //"Legenda"
Return(aRotina)


/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбдддддддддддбдддддддбддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFun┤└o    ЁGpr100Exp  ЁAutor  Ё Henry Fila           Ё Data Ё 07/02/05 Ё╠╠
╠╠цддддддддддедддддддддддадддддддаддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤└o Ё Extracao de resultados                                     Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё Uso      Ё SIGAGPR                                                    Ё╠╠
╠╠цддддддддддедддддддддддддддбдддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁAnalista  Ё Data/Bops/Ver ЁManutencao Efetuada                         Ё╠╠
╠╠цддддддддддеддддддддбддддддедддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё          Ё        Ё      Ё                                            Ё╠╠
╠╠Ё          Ё        Ё      Ё                                            Ё╠╠
╠╠Ё          Ё        Ё      Ё                                            Ё╠╠
╠╠юддддддддддаддддддддаддддддадддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/

Function Gpr100Exp( aAlias, nReg, nOpc ) 

Local aCampos   := {}                              //Campos do arquivo de trabalho
Local aArea     := GetArea()

Local cPesq   	:= SKC->KC_CODPQ					// Codigo da Pesquisa escolhida - posicao no Browse
Local cQuery  	:= ""								// Sintaxe da Query
Local cPath   	:= ""

Local cArq		:= ""								// Handle do arquivo de trabalho
Local cArqPesq 	:= ""								// Nome do arquivo que foi gerado
Local cIndex 	:= ""								// Chave do arquivo de trabalho
Local cTexto	:= ""								// exportacao do campo MEMO	
Local cTabela	:= ""								// Tabela dos resultados da pesquisa a ser exportada
Local cDescAlt  := ""                              // Descricao da alternativa 
Local cDescCol  := ""                              // Descricao da coluna 
Local cDescQues := ""                              // Descricao da questao 

Local lQuery    := .F.                             // Variavel de controle de query

Local nHandle	:= 0								// Indicador de arquivo de exportacao aberto
Local nContTxt	:= 0
Local nRadio	:= 1								// Opcoes do radio button
Local nOpca     := 0                                // Variavel de controle de tela
Local nRegAux	:= 0								// handle do arquivo de trabalho

Local oDlgDef										// Objeto da caixa de dialogo
Local oRadio										// Objeto do Radio Button da Caixa de dialogo

//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Caixa de dialogo que define o tipo de arquivo de exportacao         Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
DEFINE MSDIALOG oDlgDef FROM 000,000 TO 130,257 TITLE STR0013 PIXEL //"OpГУes de exportaГЦo..."

	
	@ 007,007 Say STR0005 Size 115,15 Of oDlgDef PIXEL //"Escolha o tipo de arquivo para exportaГЦo."
	@ 017,015 Radio oRadio Var nRadio Items "DBF", "Excel" 3D Size 70,10 Of oDlgDef PIXEL
	
	DEFINE SBUTTON FROM 050,67 TYPE 1 ACTION (nOpca := 1, oDlgDef:End()) ENABLE OF oDlgDef
	DEFINE SBUTTON FROM 050,98 TYPE 2 ACTION (oDlgDef:End()) ENABLE OF oDlgDef
	
ACTIVATE DIALOG oDlgDef Centered

//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Verifica se o Botao OK foi pressionado                              Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If (nOpca == 1 )

	#IFDEF TOP
        
		lQuery := .T.

		cQuery := "SELECT "
		cQuery += "SKU.KU_CODPESQ PESQUISA, SKU.KU_CODRESP RESPOND, SKU.KU_CODQUES CODQUES, SKG.KG_DESC QUESTAO,"
		cQuery += "SKU.KU_CODALT  ALTERNAT, SKH.KH_DESC    DESCALT, SKU.KU_CODCOL  COLUNA,"
		cQuery += "SKI.KI_DESC    ESCOLHA,SKU.KU_CODDISS DISSERT, '" + SPACE(400) + "' TEXTO "
		cQuery += " FROM "
		cQuery += RetSqlName( "SKU" )+ " SKU LEFT JOIN "    
		cQuery += RetSqlName( "SKI" )+ " SKI ON( "		
		
		cQuery += " SKI.KI_FILIAL = '" + xFilial( "SKI" ) + "' AND "
		cQuery += " SKI.KI_CODQST = SKU.KU_CODQUES AND "
		cQuery += " SKI.KI_CODCOL = SKU.KU_CODCOL AND "
		cQuery += " SKI.D_E_L_E_T_ = ' ' ) LEFT JOIN "		
		                                    
		cQuery += RetSqlName( "SKH" )+ " SKH ON("		
		
		cQuery += " SKH.KH_FILIAL = '" + xFilial( "SKH" ) + "' AND "
		cQuery += " SKH.KH_CODQST = SKU.KU_CODQUES AND "
		cQuery += " SKH.KH_CODALT = SKU.KU_CODALT AND "
		cQuery += " SKH.D_E_L_E_T_ = ' ' ),"
		
		cQuery += RetSqlName( "SKG" )+ " SKG "		
		
		cQuery += " WHERE "
		cQuery += " KU_FILIAL = '"+ xFilial( "SKU" ) + "' AND "
		cQuery += " KU_CODPESQ = '"+ cPesq+"' AND "
		cQuery += " SKU.D_E_L_E_T_ = ' ' AND "

		cQuery += " KG_FILIAL = '"+ xFilial( "SKG" ) + "' AND "
		cQuery += " KG_CODQST = KU_CODQUES AND "
		cQuery += " SKG.D_E_L_E_T_ = ' ' "
	
		cQuery += "ORDER BY 1, 2, 3
	
		cQuery := ChangeQuery(cQuery)
		
		MsgRun(STR0006, SKC->KC_CODPQ, {|| dbUseArea(.T., "TOPCONN", TcGenQry(,,cQuery), "TRB", .F., .F.)}) //"Lendo arquivo de pesquisas, Aguarde..."
		
		nRegAux := Select("TRB")
		cArq 	:= CriaTrab(,.F.)
		cArq 	+= ".DBF"
	
		//здддддддддддддддддддддддддддддд©
		//ЁSe criou o arquivo de trabalhoЁ
		//юдддддддддддддддддддддддддддддды
		If nRegAux > 0
	
			//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Verifica o caminho a ser gravado o arquivo                          Ё
			//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			cPath := cGetFile("",STR0007,1,,.F.,GETF_LOCALHARD + GETF_LOCALFLOPPY+GETF_NETWORKDRIVE+GETF_RETDIRECTORY ) //"Local para gravaГЦo..."
	
			//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Valida qual o tipo de arquivo sera exportado, nRadio define o tipo  Ё
			//Ё 1-DBF                                                               Ё
			//Ё 2-XLS                                                               Ё
			//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	
			Do Case
			
			Case (nRadio == 1)
			
				//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Verifica e cria o arquivo DBF                                       Ё
				//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				cArqPesq := cPath + "PQ" + cPesq + ".DBF"	// Exemplo: PQ123456.xls
				__DbCopy( cArq, { },,,,, .F., )
				TRB->(DbCloseArea())
				DbUseArea(.T.,,cArq,"TRB",.F.,.F.)
				cIndex := CriaTrab(nil,.F.)
			            
				DbGoTop()	
				
				ProcRegua(nRegAux)
				
				While !TRB->(EOF())
					//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					//Ё Busca arquivo de memos                                              Ё
					//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
					cTexto := ""				
					If !Empty(TRB->DISSERT)
						DbselectArea("SYP")
						DbSetOrder(1)
						If DbSeek(xFilial("SYP")+TRB->DISSERT)
						    While 	(!Eof()) .AND. (SYP->YP_FILIAL == xFilial("SYP")) .AND. (SYP->YP_CHAVE == TRB->DISSERT)
				    	    	cTexto += TRIM(SYP->YP_TEXTO)	// SYP_TEXTO = 80 Caracteres
								SYP->(DbSkip())
							EnddO
						Endif	 
					Endif
	
					//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					//Ё Grava dados do arquivo                                              Ё
					//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			       DbSelectArea("TRB")
				   TRB->QUESTAO		:=	AnsiToOem(TRB->QUESTAO)		
			       TRB->ALTERNAT	:=	AnsiToOem(TRB->ALTERNAT)              
			       TRB->ESCOLHA     :=	AnsiToOem(TRB->ESCOLHA)
				   TRB->TEXTO		:=	cTexto
				   TRB->(DbSkip())
				EndDo
				
				DbSelectArea("TRB")
				DbSetOrder(0)
				TRB->(DbCloseArea())
				__CopyFile(cArq, cArqPesq)
			
				MsgInfo(STR0008+cArqPesq) //"O arquivo foi gerado no diretСrio "
	
			//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Cria exportacao Excel                                               Ё
			//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			Case (nRadio == 2)    
			
				cArqPesq := cPath + "PQ" + cPesq + ".xls"	// Exemplo: PQ123456.xls
				__DbCopy( cArq, { },,,,, .F., )
				TRB->(DbCloseArea())
				DbUseArea(.T.,,cArq,"TRB",.F.,.F.)
				cIndex := CriaTrab(nil,.F.)
			        
				//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Cria um arquivo do tipo *.xls                                       Ё
				//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				nHandle := FCREATE(cArqPesq, 0)
				
				//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Verifica se o arquivo pode ser criado, caso contrario um alerta sera exibido        Ё
				//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				If FERROR() <> 0
					Alert(STR0009 + cPesq + ".xls") //"NЦo foi possМvel abrir ou criar o arquivo: "
				Else
					cTabela := "<table border=1>"	
					cTabela += "<tr><td>RESPONDENTE</td>"
				    cTabela += "<td>PESQUISA</td>"
				    cTabela += "<td>CODIGO DA QUESTAO</td>"				    
				    cTabela	+= "<td>QUESTAO</td>"
				    cTabela	+= "<td>CODIGO ALTERNATIVA</td>"
				    cTabela	+= "<td>ALTERNATIVA</td>"
				    cTabela	+= "<td>COLUNA</td>"
				    cTabela	+= "<td>ESCOLHA</td>"
				    cTabela	+= "<td>DISSERTATIVA</td>"
					cTabela	+= "<td>TEXTO</td></tr>"
	
					//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					//Ё Posiciona no inicio do arquivo                                                      Ё
					//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		
					DbGoTop()
					
					ProcRegua(nRegAux)
					
					While !TRB->(EOF())
					
					   cTexto := ""
				
					   If !Empty(TRB->DISSERT)
					   
					      DbselectArea("SYP")
					      DbSetOrder(1)
					      If DbSeek(xFilial("SYP")+TRB->DISSERT)
					      
						    While 	(!Eof()) .AND. (SYP->YP_FILIAL == xFilial("SYP")) .AND. (SYP->YP_CHAVE == TRB->DISSERT)
				                
								//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
								//Ё Caso seja nao seja a primeira vez q o texto e concatenado, utiliza o TRIM(),        Ё
								//Ё caso contrario ALLTRIM()  						                                    Ё
								//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				                If nContTxt > 0
					    	    	cTexto += TRIM(SYP->YP_TEXTO)	// SYP_TEXTO = 80 Caracteres
					    		Else
					    			cTexto += ALLTRIM(SYP->YP_TEXTO)	// SYP_TEXTO = 80 Caracteres
					    		EndIf
					    		
					    		nContTxt++
								SYP->(DbSkip())
					     	 End
					      Endif	 
					   Endif
	
				       DbSelectArea("TRB")
				       cTabela			+=	"<tr><td>" + ALLTRIM(TRB->RESPOND) + "</td>"
				       cTabela			+=	"<td>" + ALLTRIM(TRB->PESQUISA) + "</td>"
				       cTabela			+=	"<td>" + ALLTRIM(TRB->CODQUES) + "</td>"				       
				       cTabela			+=	"<td>" + ALLTRIM(TRB->QUESTAO) + "</td>"
				       cTabela			+=	"<td>" + ALLTRIM(TRB->ALTERNAT) + "</td>"
				       cTabela			+=	"<td>" + ALLTRIM(TRB->DESCALT) + "</td>"
				       cTabela			+=	"<td>" + ALLTRIM(TRB->COLUNA) + "</td>"
				       cTabela			+=	"<td>" + ALLTRIM(TRB->ESCOLHA) + "</td>"
				       cTabela			+=	"<td>" + ALLTRIM(TRB->DISSERT) + "</td>"
					   cTabela			+=	"<td>" + cTexto + "</td></tr>"
					   TRB->(DbSkip())
					End
					
					cTabela += "</table>"
					
					//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					//Ё Verifica se foi possivel gravar o arquivo, caso nao seja possivel um mensagem de 	Ё
					//Ё alerta serА exibida na tela                  	                                    Ё
					//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
					
					If(FWRITE(nHandle, cTabela) == 0) 
						Alert(STR0010)	 //"NЦo foi possМvel gravar o arquivo!"
					EndIf
				
					//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					//Ё Fecha o arquivo gravado                                                          	Ё
					//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
					FCLOSE(nHandle)
				
					If MsgYesNo(STR0008+cArqPesq+". "+STR0015) //"O arquivo foi gerado no diretСrio "
						//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
						//Ё Abre Excel                                                                       	Ё
						//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		    	
						If ApOleClient( 'MsExcel' ) 
							oExcelApp := MsExcel():New()
							oExcelApp:WorkBooks:Open( cArqPesq ) // Abre uma planilha
							oExcelApp:SetVisible(.T.)
						Else
							Alert( STR0014 )	 //"Microsoft Excel nao encontrado !"
						EndIf
					Endif
						
	            Endif
	            
				TRB->( dbCloseArea() )	            
	            
			EndCase
		Else
			MsgStop(STR0011)//"NЦo hА dados para a pesquisa selecionada"
		Endif
		
	#ELSE

		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Monta o arquivo de trabalho                                                      	Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		AADD(aCampos,{"PESQUISA"  ,"C",06,0})
		AADD(aCampos,{"RESPOND"   ,"C",40,0})     
		AADD(aCampos,{"CODQUES"   ,"C",06,0})				
		AADD(aCampos,{"QUESTAO"   ,"C",80,0})		
		AADD(aCampos,{"ALTERNAT"  ,"C",02,0})
		AADD(aCampos,{"DESCALT"   ,"C",80,0})
		AADD(aCampos,{"COLUNA"    ,"C",02,0})
		AADD(aCampos,{"ESCOLHA"   ,"C",30,0})
		AADD(aCampos,{"DISSERT"   ,"C",06, 0})
		AADD(aCampos,{"TEXTO"     ,"C",144,0})

		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Cria o arquivo de  trabalho                                                      	Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		cAlias  := "TRB"
		cArq    := CriaTrab(aCampos,.T.)
		cArq    += ".DBF"		
		dbUseArea(.T.,,cArq,cAlias,.F.)

		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Busca as questoes respondidas                                                    	Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		SKU->( dbSetOrder( 1 ))
		If SKU->( DbSeek( xFilial( "SKU" )+ cPesq ) )
		
			While SKU->( !Eof() ) .And. SKU->KU_FILIAL == xFilial( "SKU" ) .And. ;
											SKU->KU_CODPESQ == cPesq


				//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Limpa variaveis de descricao                                                    	Ё
				//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				cDescQues := ""
				cDescAlt  := ""
				cDescCol  := ""
				cTexto    := ""

				//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Busca descricoes das alternativas                                                	Ё
				//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				SKG->( dbSetOrder( 1 ) )
				If SKG->( DbSeek( xFilial( "SKG") + SKU->KU_CODQUES ) )
					cDescQues := SKG->KG_DESC
				Endif	

				//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Busca descricoes das alternativas                                                	Ё
				//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				SKH->( dbSetOrder( 1 ) )
				If SKH->( DbSeek( xFilial( "SKH") + SKU->KU_CODQUES + SKU->KU_CODALT ) )
					cDescAlt := SKH->KH_DESC
				Endif	

				//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Busca descricoes das colunas                                                     	Ё
				//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				SKI->( dbSetOrder( 1 ) )
				If SKI->( DbSeek( xFilial( "SKI") + SKU->KU_CODQUES + SKU->KU_CODCOL ) )
					cDescCol := SKI->KI_DESC
				Endif	

				//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Busca verifica campoas memo de dissertativa                                      	Ё
				//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				If !Empty(SKU->KU_CODDISS)
					DbselectArea("SYP")
					DbSetOrder(1)
					If DbSeek(xFilial("SYP")+SKU->KU_CODDISS)
					    While 	(!Eof()) .AND. (SYP->YP_FILIAL == xFilial("SYP")) .AND. (SYP->YP_CHAVE == SKU->KU_CODDISS)
			    	    	cTexto += TRIM(SYP->YP_TEXTO)	// SYP_TEXTO = 80 Caracteres
							SYP->(DbSkip())
						EnddO
					Endif	 
				Endif

				//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Grava o arquivo de trabalho                                                      	Ё
				//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				RecLock("TRB",.T.)
					
					TRB->PESQUISA := SKU->KU_CODPESQ
					TRB->RESPOND  := SKU->KU_CODRESP
					TRB->CODQUES  := SKU->KU_CODQUES
					TRB->QUESTAO  := cDescQues
					TRB->ALTERNAT := SKU->KU_CODALT 
					TRB->DESCALT  := cDescAlt
					TRB->COLUNA   := SKU->KU_CODCOL 
					TRB->ESCOLHA  := cDescCol
					TRB->DISSERT  := SKU->KU_CODDISS 
					TRB->TEXTO    := cTexto
				
				MsUnlock()


				SKU->( dbSkip() )											
			EndDo											
		
		 
		Endif

		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Verifica o tipo de exportacao                                                    	Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
    
		Do Case
		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Tipo DBF                                                                         	Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		Case (nRadio == 1)
		
			
			//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Verifica o caminho a ser gravado o arquivo                          Ё
			//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			cPath := cGetFile("",STR0007,1,,.F.,GETF_LOCALHARD + GETF_LOCALFLOPPY+GETF_NETWORKDRIVE+GETF_RETDIRECTORY ) //"Local para gravaГЦo..."
			
			//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Verifica e cria o arquivo DBF                                       Ё
			//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			cArqPesq := cPath + "PQ" + cPesq + ".DBF"	// Exemplo: PQ123456.xls
			TRB->(DbCloseArea())			
			Copy File &cArq to &cArqPesq

			MsgInfo(STR0008+cArqPesq ) //"O arquivo foi gerado no diretСrio "

		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Tipo Excel                                                                       	Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		Case (nRadio == 2)


			//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Verifica o caminho a ser gravado o arquivo                          Ё
			//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			cPath := cGetFile("",STR0007,1,,.F.,GETF_LOCALHARD + GETF_LOCALFLOPPY+GETF_NETWORKDRIVE+GETF_RETDIRECTORY ) //"Local para gravaГЦo..."
		
			//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Verifica e cria o arquivo Excel                                     Ё
			//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			cArqPesq := cPath + "PQ" + cPesq + ".xls"	// Exemplo: PQ123456.xls
		        
			//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Cria um arquivo do tipo *.xls                                       Ё
			//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			nHandle := FCREATE(cArqPesq, 0)
			
			//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Verifica se o arquivo pode ser criado, caso contrario um alerta sera exibido        Ё
			//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			If FERROR() <> 0
				Alert(STR0009 + cPesq + ".xls") //"NЦo foi possМvel abrir ou criar o arquivo: "
			Else
				cTabela := "<table border=1>"	
				cTabela += "<tr><td>RESPONDENTE</td>"
			    cTabela += "<td>PESQUISA</td>"                             
			    cTabela += "<td>CODIGO DA QUESTAO</td>"				    			    
			    cTabela	+= "<td>QUESTAO</td>"
			    cTabela	+= "<td>CODIGO ALTERNATIVA</td>"
			    cTabela	+= "<td>ALTERNATIVA</td>"
			    cTabela	+= "<td>COLUNA</td>"
			    cTabela	+= "<td>ESCOLHA</td>"
			    cTabela	+= "<td>DISSERTATIVA</td>"
				cTabela	+= "<td>TEXTO</td></tr>"

				//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Posiciona no inicio do arquivo                                                      Ё
				//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	
				DbGoTop()
				
				ProcRegua(nRegAux)
				
				While !TRB->(EOF())

					//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					//Ё Grava colunas do excel                                                           	Ё
					//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
							
				   cTexto := ""

			       DbSelectArea("TRB")
			       cTabela			+=	"<tr><td>" + ALLTRIM(TRB->RESPOND) + "</td>"
			       cTabela			+=	"<td>" + ALLTRIM(TRB->PESQUISA) + "</td>"
			       cTabela			+=	"<td>" + ALLTRIM(TRB->CODQUES) + "</td>"			       
			       cTabela			+=	"<td>" + ALLTRIM(TRB->QUESTAO) + "</td>"
			       cTabela			+=	"<td>" + ALLTRIM(TRB->ALTERNAT) + "</td>"
			       cTabela			+=	"<td>" + ALLTRIM(TRB->DESCALT) + "</td>"
			       cTabela			+=	"<td>" + ALLTRIM(TRB->COLUNA) + "</td>"
			       cTabela			+=	"<td>" + ALLTRIM(TRB->ESCOLHA) + "</td>"
			       cTabela			+=	"<td>" + ALLTRIM(TRB->DISSERT) + "</td>"
				   cTabela			+=	"<td>" + cTexto + "</td></tr>"
				   TRB->(DbSkip())                   
				   
				EndDo
				
				cTabela += "</table>"
				
				//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Verifica se foi possivel gravar o arquivo, caso nao seja possivel um mensagem de 	Ё
				//Ё alerta serА exibida na tela                  	                                    Ё
				//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				
				If(FWRITE(nHandle, cTabela) == 0) 
					Alert(STR0010)	 //"NЦo foi possМvel gravar o arquivo!"
				EndIf

				//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Fecha o arquivo de trabalho                                                      	Ё
				//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				TRB->( dbCloseArea() )
			
				//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Fecha o arquivo gravado                                                          	Ё
				//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				FCLOSE(nHandle)
			
				MsgInfo(STR0008+cArqPesq+". "+STR0015) //"O arquivo foi gerado no diretСrio "

				//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Abre Excel                                                                       	Ё
				//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		    
				If ApOleClient( 'MsExcel' ) 
					oExcelApp := MsExcel():New()
					oExcelApp:WorkBooks:Open( cArqPesq ) // Abre uma planilha
					oExcelApp:SetVisible(.T.)
				Else
					Alert( STR0014 )	 //"Microsoft Excel nao encontrado !"
				EndIf
				
							    
			Endif
	
		EndCase
	
	#ENDIF		
	
Endif

RestArea( aArea )
	
Return( .T. )

/*
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбдддддддддддбдддддддбддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFun┤└o    ЁGpr100Leg  ЁAutora Ё Henry Fila           Ё Data Ё 20/10/03 Ё╠╠
╠╠цддддддддддедддддддддддадддддддаддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤└o Ё Monta a Legenda das Pesquisas                              Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁSintaxe   Ё Gpr100Leg()                                                Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё Uso      Ё SIGAGPR                                                    Ё╠╠
╠╠цддддддддддедддддддддддддддбдддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁAnalista  Ё Data/Bops/Ver ЁManutencao Efetuada                         Ё╠╠
╠╠цддддддддддеддддддддбддддддедддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁMarcelo K.Ё09/08/04Ё710   Ё-Revisao do fonte:Sintaxe, documentacao     Ё╠╠
╠╠Ё          Ё        Ё      Ё                                            Ё╠╠
╠╠Ё          Ё        Ё      Ё                                            Ё╠╠
╠╠юддддддддддаддддддддаддддддадддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
*/
Function Gpr100Leg()

/*
  здддддддддддддддддддддддддддддддддддддддддддддддддд©
  ЁVERMELHO  - Ativa                                 Ё
  ЁVERDE     - Inativa                               Ё
  ЁPRETO     - Vencida                               Ё
  юдддддддддддддддддддддддддддддддддддддддддддддддддды
*/

Local aLegenda := {	{"BR_VERMELHO",	STR0007},; 	// "Pesquisa desativada"
					{"BR_VERDE"  ,STR0008 }}  //"Pesquisa ativa"

BrwLegenda(STR0006,STR0005,aLegenda)  //Legenda##Status da pesquisa

Return( .T. )



