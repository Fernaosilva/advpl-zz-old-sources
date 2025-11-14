#include "FiveWin.ch"
#Include "Eisa002.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ EISA002  ³ Autor ³ Joao Marcelo Selleiro ³ Data ³31.05.01  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Cadastro  Periodos de Metas de Vendas                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ EISx002(void)                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Sem Argumentos                                             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Template Function EisA002

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

bOp 	:= {|| A002Form() }
bOpEx 	:= {|| A002Excl() }

Private cCadastro := STR0001
Private aRotina 	:= { 	{STR0010	,"AxPesqui ",0,1} ,;         // Pesquisar
             				{STR0011	,"Eval(bOp)",0,2} ,;         // Visualizar
             				{STR0012	,"Eval(bOp)",0,3} ,;         // Incluir
             				{STR0013	,"Eval(bOp)",0,4,6} ,;       // Alterar
             				{STR0014	,"Eval(bOpEx)",0,5,7}}       // Excluir

Private cDelFunc := ".T." // Validacao para a exclusao. Pode-se utilizar ExecBlock
Private cAlias := "LG1"

//ChkTemplate("VIMETAS")

dbSelectArea("LG1")
dbSetOrder(1)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Executa a funcao MBROWSE. Sintaxe:                                  ³
//³                                                                     ³
//³ mBrowse(<nLin1,nCol1,nLin2,nCol2,Alias,aCampos,cCampo)              ³
//³ Onde: nLin1,...nCol2 - Coordenadas dos cantos aonde o browse sera   ³
//³                        exibido. Para seguir o padrao da AXCADASTRO  ³
//³                        use sempre 6,1,22,75 (o que nao impede de    ³
//³                        criar o browse no lugar desejado da tela).   ³
//³                        Obs.: Na versao Windows, o browse sera exibi-³
//³                        do sempre na janela ativa. Caso nenhuma este-³
//³                        ja ativa no momento, o browse sera exibido na³
//³                        janela do proprio SIGAADV.                   ³
//³ Alias                - Alias do arquivo a ser "Browseado".          ³
//³ aCampos              - Array multidimensional com os campos a serem ³
//³                        exibidos no browse. Se nao informado, os cam-³
//³                        pos serao obtidos do dicionario de dados.    ³
//³                        E util para o uso com arquivos de trabalho.  ³
//³                        Segue o padrao:                              ³
//³                        aCampos := { {<CAMPO>,<DESCRICAO>},;         ³
//³                                     {<CAMPO>,<DESCRICAO>},;         ³
//³                                     . . .                           ³
//³                                     {<CAMPO>,<DESCRICAO>} }         ³
//³                        Como por exemplo:                            ³
//³                        aCampos := { {"TRB_DATA","Data  "},;         ³
//³                                     {"TRB_COD" ,"Codigo"} }         ³
//³ cCampo               - Nome de um campo (entre aspas) que sera usado³
//³                        como "flag". Se o campo estiver vazio, o re- ³
//³                        gistro ficara de uma cor no browse, senao fi-³
//³                        cara de outra cor.                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

dbSelectArea(cAlias)
mBrowse( 6,1,22,75,cAlias)
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ A002Inc  ³ Autor ³ Joao Marcelo Selleiro ³ Data ³31.05.01  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Cadastro  Periodos de Metas de Vendas                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ EISx001(void)                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Sem Argumentos                                             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function A002Form()
                              
*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
*³ Definicao das variaveis                                      ³
*ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local 	aArea     	:= GetArea()
Local 	nOpc		:= 0
Local 	lGravaOk 	:= .T.
Local   nMes        := 0 
Local   nInd		:= 0
Local   cCol		:= STR0003

Local   oTabela
Local   oDlg
Local   oFolder
Local   oCmbValor
Local   oNIVEL2, 	oNIVEL3, 	oNIVEL4

Private cAno        := ""
Private aTabela 	:= {}
Private aCmbValor 	:= {OemToAnsi(STR0003),OemToAnsi(STR0004),OemToAnsi(STR0005),OemToAnsi(STR0006)}
Private aCmbAno 	:= {}      

PRIVATE cNIVEL2 	:= cNIVEL3 		:= cNIVEL4    	:= SPACE(15)
PRIVATE cCodNivel2  := cCodNivel3 	:= cCodNivel4   := SPACE(15) 
PRIVATE cPosNivel2  := cPosNivel3 	:= cPosNivel4   := SPACE(15) 
PRIVATE cCod2_1 	:= cCod3_1 		:= cCod4_1 		:= SPACE(15) 
PRIVATE cDesc2 		:= cDesc3 		:= cDesc4  		:= SPACE(50)

Private cF3_2  := cF3_3  := cF3_4  := ''

*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
*³ Definicao objetos
*ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

PRIVATE oCmbAno
PRIVATE oCodNivel2, oCodNivel3, oCodNivel4
PRIVATE oCod2_1, 	oCod3_1, 	oCod4_1
PRIVATE oDesc2, 	oDesc3, 	oDesc4


*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
*³ Formacao de Variaveis
*ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

For nMes := 1 To 12
  	cMes := MesExtenso(nMes)
	AADD(aTabela,{cMes,0,0,0,0})
Next nMes                  	
                        
For nInd := -1 TO 5                  
    cAno := STRZERO((YEAR(dDATABASE) + nInd),4)
    AADD(aCmbAno,cAno)
NexT nInd
cAno  := STRZERO(YEAR(dDATABASE),4)
                     
cNivel2 	:= TRIM(GetMV("MV_EISNIV2"))
cNivel3 	:= TRIM(GetMV("MV_EISNIV3"))
cNivel4 	:= TRIM(GetMV("MV_EISNIV4"))

cPosNivel1 := SUBST(GetMv("MV_EISNIV1"),1,2)
cPosNivel2 := SUBST(GetMv("MV_EISNIV2"),1,2)
cPosNivel3 := SUBST(GetMv("MV_EISNIV3"),1,2)
cPosNivel4 := SUBST(GetMv("MV_EISNIV4"),1,2)
                            
nTam2 := nTamLj2 := 0
IF !Empty(cNivel2)       
   DO Case 
      Case cPosNivel2 = '02' 
           cF3_2   	  := 'SA3' ; nTam2      := 6  // Vendedor
      Case cPosNivel2 = '03'
           cF3_2      := 'SB1' ; nTam2      := 15 // Produto
      Case cPosNivel2 = '04'
           cF3_2      := '03'  ; nTam2      := 4  // Grupo
      Case cPosNivel2 = '05'
           cF3_2      := '12'  ; nTam2      := 2  // Estado
      Case cPosNiveL2 = '07'                                    
           cF3_2   	  := 'SA1' ; nTam2      := 8; nTamLj2 := 2 // Cliente
      Case cPosNivel2 = '06'
             					 nTam2      := 3 // Região
      Case cPosNivel2 = '08'
             					 nTam2      := 8 // CGC 
   END CASE
ENDIF                                           

nTam3 := nTamLj3 := 0
IF !Empty(cNivel3)       
   DO Case 
      Case cPosNivel3 = '02'
           cF3_3   := 'SA3'  ; nTam3      := 6
      Case cPosNivel3 = '03'
           cF3_3   := 'SB1'  ; nTam3      := 15
      Case cPosNivel3 = '04'
           cF3_3   := '03'  ; nTam3      := 4
      Case cPosNivel3 = '05'
           cF3_3   := '12'   ; nTam3      := 6
      Case cPosNivel3 = '07'
           cF3_3   := 'SA1'  ; nTam3      := 8; nTamLj3 := 2
      Case cPosNivel3 = '06'
             				 nTam3      := 3
      Case cPosNivel3 = '08'
             				 nTam3      := 8
   END CASE
ENDIF

nTam4 := nTamLj4 := 0
IF !Empty(cNivel4)       
   DO Case 
      Case cPosNivel4 = '02'
           cF3_4   := 'SA3'  ; nTam4      := 6
      Case cPosNivel4 = '03'
           cF3_4   := 'SB1'  ; nTam4      := 15
      Case cPosNivel4 = '04'
           cF3_4   := '03'   ; nTam4      := 4
      Case cPosNivel4 = '05'
           cF3_4   := '12'   ; nTam4      := 6
      Case cPosNivel4 = '07'
           cF3_4   := 'SA1'  ; nTam4      := 8; nTamLj4 := 2
      Case cPosNivel4 = '06'
             				   nTam4      := 3
      Case cPosNivel4 = '08'
             				   nTam4      := 8
   END CASE
ENDIF

cNivel2 	:= SUBST(cNivel2,4,Len(cNivel2)-3)
cNivel3 	:= SUBST(cNivel3,4,Len(cNivel3)-3)
cNivel4 	:= SUBST(cNivel4,4,Len(cNivel4)-3)

IF Altera .OR. (!INCLUI .AND. !ALTERA)

   cChaveFil   	:= LG1->LG1_CHAVE
   cAno    	   	:= SUBSTR(DTOS(LG1->LG1_PERIOD),1,4)

   cCodNivel2   := IIF(nTam2 >0 , SUBST(LG1->LG1_CHAVE, 1, nTam2 - nTamLj2), '')
   cCod2_1		:= SUBST(LG1->LG1_CHAVE, nTam2-1, nTamLj2)
   
   cCodNivel3   := IIF(nTam3 >0 , SUBST(LG1->LG1_CHAVE, nTam2 + 1, nTam3 - nTamLj3) , '')
   cCod3_1		:= SUBST(LG1->LG1_CHAVE, nTam2+nTam3-1, nTamLj3)

   cCodNivel4   := IIF(nTam4 >0 , SUBST(LG1->LG1_CHAVE, nTam2 + nTam3 + 1, nTam4 - nTamLj4), '')
   cCod4_1		:= SUBST(LG1->LG1_CHAVE, nTam2+nTam3+nTam4-1, nTamLj4)
   
   cDesc2		:= LG1->LG1_NIVEL2
   cDesc3		:= LG1->LG1_NIVEL3   
   cDesc4		:= LG1->LG1_NIVEL4
   
   DBSelectArea("LG1")
   DBSetOrder(2)
   DBSeek(xFilial("LG1")+cChaveFil+cAno)
   
   While !EOF() .AND. xFilial("LG1") == LG1->LG1_FILIAL .AND. cChaveFil == LG1->LG1_CHAVE .AND. cAno == SUBSTR(DTOS(LG1->LG1_PERIOD),1,4)
      nMes := Month(LG1->LG1_PERIOD)
	  cMes := MesExtenso(nMes)
                                
      ATabela[nMes][2] := LG1->LG1_ORC1
      ATabela[nMes][3] := LG1->LG1_ORC2
      ATabela[nMes][4] := LG1->LG1_ORC3
      ATabela[nMeS][5] := LG1->LG1_ORC4
      	      
   	  LG1->(DBSkip())
   END
ENDIF

*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
*³ Formulário³
*ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

DEFINE MSDIALOG oDlg TITLE OemToAnsi(STR0001) FROM 149,35 TO 610,520 PIXEL OF oMainWnd // Cadastro Meta Vendas

@ 15,6 To 65,235 PROMPT STR0008 PIXEL OF oDlg // Níveis : 

@ 23,12  SAY STR0015             SIZE 25,8 PIXEL OF oDlg //  Ano :
@ 23,65  SAY oNIVEL2 Var cNivel2 SIZE 35,8 PIXEL OF oDlg 
@ 23,118 SAY oNIVEL3 Var cNivel3 SIZE 35,8 PIXEL OF oDlg
@ 23,171 SAY oNIVEL4 Var cNivel4 SIZE 35,8 PIXEL OF oDlg 
@ 43,12  SAY STR0009             SIZE 25,8 PIXEL OF oDlg //  Selecione Critério

@ 30,12 COMBOBOX oCmbAno    VAR cAno ITEMS aCmbAno SIZE 50,21 PIXEL OF oDlg WHEN INCLUI

@ 30,65  MSGET oCodNivel2   Var cCodNivel2 F3 cF3_2 SIZE 47,8 VALID fValid(cF3_2,cCodNivel2,2) PIXEL OF oDlg  WHEN INCLUI
@ 30,65  MSGET oCod2_1      Var cCod2_1             SIZE 47,8  								   PIXEL OF oDlg  

@ 30,118 MSGET oCodNivel3   Var cCodNivel3 F3 cF3_3 SIZE 47,8 VALID fValid(cF3_3,cCodNivel3,3) PIXEL OF oDlg  WHEN INCLUI
@ 30,118 MSGET oCod3_1      Var cCod3_1             SIZE 47,8  			    				   PIXEL OF oDlg  

@ 30,171 MSGET oCodNivel4   Var cCodNivel4 F3 cF3_4 SIZE 47,8 VALID fValid(cF3_4,cCodNivel4,4) PIXEL OF oDlg  WHEN INCLUI
@ 30,171 MSGET oCod4_1      Var cCod4_1             SIZE 47,8  			    				   PIXEL OF oDlg 

@ 50,12 COMBOBOX oCmbValor  VAR cCol ITEMS aCmbValor SIZE 50,21 PIXEL OF oDlg WHEN INCLUI

@ 43,65  SAY oDesc2 Var cDesc2   SIZE 47,8 PIXEL OF oDlg 
@ 43,118 SAY oDesc3 Var cDesc3   SIZE 47,8 PIXEL OF oDlg 
@ 43,171 SAY oDesc4 Var cDesc4   SIZE 47,8 PIXEL OF oDlg 

@ 69,4 	Folder oFolder of oDlg Prompt STR0007 Pixel Size 235,160 // 'Dados de Orçamento '

@ 95,12  LISTBOX  oTabela  FIELDS ;
                   HEADER   OemToAnsi(STR0002),;  // "Per¡odo"
                            OemToAnsi(STR0003),;  // "Inicial"
                            OemToAnsi(STR0004),;  // "1§ Rev."
                            OemToAnsi(STR0005),;  // "2§ Rev."
                            OemToAnsi(STR0006) ;  // "3§ Rev."
                   FIELDSIZES 30,45,45,45,45;
                   SIZE 218,122 PIXEL Of oDlg NOSCROLL WHEN (ALTERA .OR. INCLUI)

oTabela:bLDblClick := {|| EditTabela(oCmbValor:nAt,@oTabela,@aTabela), oTabela:GoDown()}
oTabela:SetArray(aTabela)
oTabela:bLine := { || { aTabela[oTabela:nAt,1],AjustRight(aTabela[oTabela:nAt,2]),AjustRight(aTabela[oTabela:nAt,3]),AjustRight(aTabela[oTabela:nAt,4]),AjustRight(aTabela[oTabela:nAt,5])}}

oCod2_1:HIDE()
oCod3_1:HIDE()
oCod4_1:HIDE()

IF Empty(cNivel2)
   oNivel2:SetText("")
   oDesc2:SetText("")
   oCodNivel2:HIDE()
ENDIF                                  		

IF Empty(cNivel3)
   oNivel3:SetText("")
   oCodNivel3:HIDE()
   oCodNivel3:DISABLE()
   oDesc3:SetText("")
ENDIF

IF Empty(cNivel4)
   oNivel4:SetText("")
   oCodNivel4:HIDE()
   oCodNivel4:DISABLE()
   oDesc4:SetText("")
ENDIF

ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{||nOpc:=1,IIf(A002TudOk(),oDlg:End(),nOpc := 0)},{|| oDlg:End()}) CENTERED

IF nOpc = 1 .AND. (ALTERA .OR. INCLUI)
	For nInd := 1 To Len(aTabela)
	
		IF (aTabela[nInd][2] + aTabela[nInd][3] + aTabela[nInd][4] + aTabela[nInd][5] ) > 0  // VER SE HÁ VALOR 

	   	   	cCodNivel1 := CTOD('01/'+STRZERO(nInd,2)+'/'+cAno)
			cCodNivel2 := VerNivel(cNivel2,cCodNivel2, cCod2_1, cPosNivel2)
			cCodNivel3 := VerNivel(cNivel3,cCodNiveL3, cCod3_1, cPosNivel3)
 			cCodNivel4 := VerNivel(cNivel4,cCodNivel4, cCod4_1, cPosNivel4)

		    DBSelectArea("LG1")        
		    dbSetOrder(1)
		    IF DBSeek(xFilial("LG1")+ DTOS(cCODNIVEL1) + cCODNIVEL2 + cCODNIVEL3 + cCODNIVEL4)
		       RECLOCK("LG1", .F.)                                          
		    ELSE
		       RECLOCK("LG1", .T.)                                          
		       LG1->LG1_FILIAL	:= xFilial("LG1")
		 	   LG1->LG1_PERIOD 	:= cCODNIVEL1
		 	   LG1->LG1_CHAVE	:= cCODNIVEL2 + cCODNIVEL3 + cCODNIVEL4
		    ENDIF
		      
		    LG1->LG1_NIVEL2	:= fDescricao(cF3_2,cCodNivel2,2)
		    LG1->LG1_NIVEL3	:= fDescricao(cF3_3,cCodNivel3,2)
		    LG1->LG1_NIVEL4	:= fDescricao(cF3_4,cCodNivel4,2)
		    LG1->LG1_ORC1  	:= aTabela[nInd][2]
		    LG1->LG1_ORC2  	:= aTabela[nInd][3]
		    LG1->LG1_ORC3  	:= aTabela[nInd][4]
		    LG1->LG1_ORC4  	:= aTabela[nInd][5]
		    MSUNLOCK()
 		ELSE                                                                     // CASO ESTEJA COM ZEROS E FOR ALTERACAO
 			IF ALTERA                                                            // ATUALIZAR OS REGISTROS EXISTENTES
		   	   	cCodNivel1 := CTOD('01/'+STRZERO(nInd,2)+'/'+cAno)
				cCodNivel2 := VerNivel(cNivel2,cCodNivel2, cCod2_1, cPosNivel2)
				cCodNivel3 := VerNivel(cNivel3,cCodNiveL3, cCod3_1, cPosNivel3)
	 			cCodNivel4 := VerNivel(cNivel4,cCodNivel4, cCod4_1, cPosNivel4)
	
			    DBSelectArea("LG1")        
			    dbSetOrder(1)
			    IF DBSeek(xFilial("LG1")+ DTOS(cCODNIVEL1) + cCODNIVEL2 + cCODNIVEL3 + cCODNIVEL4)
			       RECLOCK("LG1", .F.)                                          
			      
				    LG1->LG1_ORC1  	:= aTabela[nInd][2]
				    LG1->LG1_ORC2  	:= aTabela[nInd][3]
				    LG1->LG1_ORC3  	:= aTabela[nInd][4]
				    LG1->LG1_ORC4  	:= aTabela[nInd][5]
				    MSUNLOCK()
				ENDIF 		
			ENDIF
		ENDIF
	Next nInd
ENDIF

Return Nil             

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡…o    ³ VerNivel   ³Autor³ Joao Marcelo Selleio         ³ 05/06/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡…o ³ Busca o conteudo correto de acordo com parametros          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function VerNivel(cNivel,cCodNivel, cCodNivel2, cPosNivel)
Local cCampo := ""

	IF !Empty(cNivel)       
	   DO Case 
	      Case cPosNivel = '02'
	      		cCAMPO := SUBST(cCodNivel,1,6)
	      Case cPosNivel = '03'
	      		cCAMPO := SUBST(cCodNivel,1,15)
	      Case cPosNivel = '04'
	      		cCAMPO := SUBST(cCodNivel,1,4)
	      Case cPosNivel = '05'
	      		cCAMPO := SUBST(cCodNivel,1,2)
	      Case cPosNivel = '06'
	      		cCAMPO := SUBST(cCodNivel,1,3)
	      Case cPosNivel = '07'
	      		cCAMPO := SUBST(cCodNivel,1,6) + SUBST(cCodNivel2,1,2)
	      Case cPosNivel = '08'
	      		cCAMPO := SUBST(cCodNivel,1,8)
	   END CASE
	ENDIF
	
RETURN cCAMPO


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³A002TudOk ºAutor  ³Microsiga           º Data ³  06/08/01   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP5                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static FUNCTION A002TudOk()

	IF !Empty(cNivel2)
		IF Empty(cCodNivel2)
 		   Alert ('Favor informar Nivel 2')
 		   RETURN .F.
		ENDIF
	   	IF !fValid(cF3_2,cCodNivel2,2)
	   		Alert ('Registro não encontrado !!')
	   		Return .F.
	   	ENDIF
	ENDIF                                  		
	
	IF !Empty(cNivel3)
		IF Empty(cCodNivel3)
 		   Alert ('Favor informar Nivel 3')
 		   RETURN .F.
		ENDIF
	   	IF !fValid(cF3_3,cCodNivel3,3)
	   		Alert ('Registro não encontrado !!')
	   		Return .F.
	   	ENDIF
	ENDIF
	
	IF !Empty(cNivel4)
		IF Empty(cCodNivel4)
 		   Alert ('Favor informar Nivel 4')
 		   RETURN .F.
		ENDIF
	   	IF ! fValid(cF3_4,cCodNivel4,4)
	   		Alert ('Registro não encontrado !!')
	   		Return .F.
	   	ENDIF
	ENDIF
 
RETURN .T.

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³EditTab   ³ Autor ³ Marcos Patricio       ³ Data ³ 14.02.96 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Acepta linha da Tabela                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ EditTab(nItem)                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ nItem    - Item do array                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ CONFIGURADOR                                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
	Last change:  CIA   5 Feb 96    9:44 am
*/
Static Function EditTabela(nCol,oTabela,aTabela)
                                     
nCol ++
lEditCell(aTabela,oTabela,"9,999,999.99",nCol)
oTabela:SetFocus()
RETURN


/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³EditTab   ³ Autor ³ Marcos Patricio       ³ Data ³ 14.02.96 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Acepta linha da Tabela                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ fValid                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ nItem    - Item do array                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ CONFIGURADOR                                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
	Last change:  CIA   5 Feb 96    9:44 am
*/
Static Function fValid(cAlias,cChave,nCampo)
Local cCampo := '', lRet := .T., lSeek := .F.
 
IF !EMPTY(cALIAS) .AND. !EMPTY(cCHAVE)
   cCHAVE 	:= TRIM(cCHAVE)      
   lRet 	:= .F.
 
   IF LEN(TRIM(cALIAS)) == 2
		DBSelectArea('SX5')
		DBSetOrder(1)
		IF DBSeek(xFilial('SX5')+SUBST(cAlias,1,2)+cChave) 
		   lRet := .T.
		   cCAMPO := 'SX5->X5_DESCRI'
		ENDIF   
   ELSE
		DBSelectArea(cAlias)
		DBSetOrder(1)
		lSeek := IIF(cALIAS = 'SA1', .T., .F.)
		IF DBSeek(xFilial(cAlias)+cChave,lSeek) 
		   lRet := .T.
		   cCampo := ''
		   DO CASE 
		      CASE cALIAS = 'SA1'
		           cCAMPO := 'SA1->A1_NREDUZ'  
		      CASE cALIAS = 'SA3'
		           cCAMPO := 'SA3->A3_NREDUZ'
		      CASE cALIAS = 'SB1'
		           cCAMPO := 'SB1->B1_DESC'
		   ENDCASE 
		ENDIF	                                     
	ENDIF
	
	DO CASE
	   CASE nCAMPO = 2
			oDesc2:SetText(&cCampo)          
			
			IF cAlias = 'SA1'
				oCod2_1:SetText(SA1->A1_LOJA)
			ENDIF
			
	   CASE nCAMPO = 3
			oDesc3:SetText(&cCampo)
			
			IF cAlias = 'SA1'
				oCod3_1:SetText(SA1->A1_LOJA)
			ENDIF
			
	   CASE nCAMPO = 4
			oDesc4:SetText(&cCampo)
			
			IF cAlias = 'SA1'			
				oCod4_1:SetText(SA1->A1_LOJA)
			ENDIF
	ENDCASE

ENDIF
RETURN lRet

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³fDescricao   ³ Autor ³ Joao Marcelo       ³ Data ³ 08.06.01 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/
Static Function fDescricao(cAlias,cChave,nCampo)
Local cCampo := '', lRet := .T.
 
IF !EMPTY(cALIAS) .AND. !EMPTY(cCHAVE)
   cCHAVE 	:= TRIM(cCHAVE)      
   lRet 	:= .F.
 
   IF LEN(TRIM(cALIAS)) == 2
		DBSelectArea('SX5')
		DBSetOrder(1)
		IF DBSeek(xFilial('SX5')+SUBST(cAlias,1,2)+cChave) 
		   lRet := .T.
		   cCAMPO := SX5->X5_DESCRI
		ENDIF   
   ELSE
		DBSelectArea(cAlias)
		DBSetOrder(1)
		IF DBSeek(xFilial(cAlias)+cChave) 
		   lRet := .T.
		   cCampo := ''
		   DO CASE 
		      CASE cALIAS = 'SA1'
		           cCAMPO := SA1->A1_NREDUZ
		      CASE cALIAS = 'SA3'
		           cCAMPO := SA3->A3_NREDUZ
		      CASE cALIAS = 'SB1'
		           cCAMPO := SB1->B1_DESC
		   ENDCASE 
		ENDIF	                                     
	ENDIF
ELSE
	IF !EMPTY(cCHAVE)
		cCAMPO := cCHAVE
	ENDIF	
ENDIF	
RETURN cCampo


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³AjustRIGHT³ Autor ³ Vinicius Barreira     ³ Data ³ 23/01/96 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Alinha valores numericos em um list-box.                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³AjustRIGHT( cVariavel )                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AjustRIGHT(nValor)

cReturn := Transform(nValor,"@E 99,999,999.99")
Return cReturn

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ A002Exc  ³ Autor ³ Joao Marcelo Selleiro ³ Data ³31.05.01  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Cadastro  Periodos de Metas de Vendas                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ EISx001(void)                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Sem Argumentos                                             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function A002Excl()
Local cChaveFil := cAnoFil := cMsg := ""
                          
cChaveFil   	:= LG1->LG1_CHAVE
cAnoFil 	   	:= SUBSTR(DTOS(LG1->LG1_PERIOD),1,4)
cMsg 			:= STR0016 + CHR(13) + cAnoFil 
         
IF MsgYESNO(cMsg ,STR0017, .F.)

   DBSelectArea("LG1")
   DBSetOrder(2)
   DBSeek(xFilial("LG1")+cChaveFil+cAnoFil)
   
   While !EOF() .AND. xFilial("LG1") == LG1->LG1_FILIAL .AND. cChaveFil == LG1->LG1_CHAVE .AND. cAnoFil == SUBSTR(DTOS(LG1->LG1_PERIOD),1,4)
   	  RecLock('LG1')
	  LG1->(DBDelete())      	      
	  MSUnlock()
	  
   	  LG1->(DBSkip())
   END          
ENDIF  

DBSelectArea("LG1")
DBSetOrder(1)
DBGotop()
RETURN NIL

