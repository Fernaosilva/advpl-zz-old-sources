#INCLUDE "PROTHEUS.CH"
/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
± Programa = APONTNF  													   ±±
±± Autor = Roberto Zaniboni                                                ±±
±± Data = 05/11/14   													   ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±± Descricao = Rotina que efetua o apontamento das no romaneio             ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±± Uso = Nitere - PCP                                                      ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/   
User Function APONTNF()                     
// Declaracao Variaveis Private da Funcao
Private cEdit1	 := Space(25)
Private cEdit2	 := Space(25)
Private cEdit3	 := "  /  /        "
Private cEdit4	 := Space(25)
Private cEdit5	 := Space(25)
Private oEdit1
Private oEdit2
Private oEdit3
Private oEdit4
Private oEdit5
Private cRomaneio	:= ZG_NUMROM
Private cTranspRo	:= ZG_TRANSPO
Private _oDlg				// Dialog Principal
Private VISUAL 		:= .F.                        
Private INCLUI 		:= .F.                        
Private ALTERA 		:= .F.                        
Private bUPDATE		:= .T.
Private DELETA 		:= .F.                        
Private oGetDados1 			// Privates das NewGetDados   

If Alltrim(Dtos(ZG_DTBAIX)) <> ""

    Aviso("AtenÁ„o","Romaneio ja baixado!!!",{"Ok"},2)
    bUPDATE := .F.	 

Endif

If Alltrim(Dtos(ZG_DTSAID)) <> ""

    Aviso("AtenÁ„o","Romaneio ja fechado!!!",{"Ok"},2)
    bUPDATE := .F.	 

Endif

DEFINE MSDIALOG _oDlg TITLE "Apontamento de Nota Fiscal de Saida" FROM C(244),C(264) TO C(631),C(1050) PIXEL

	// Cria as Groups do Sistema
	@ C(004),C(005) TO C(050),C(387) LABEL "Nota Fiscal" PIXEL OF _oDlg
	@ C(054),C(005) TO C(165),C(387) LABEL "Notas fiscias apontadas" PIXEL OF _oDlg

	// Cria Componentes Padroes do Sistema
	@ C(015),C(042) MsGet oEdit1 Var cEdit1 F3 "SF2" Size C(064),C(009) Valid BuscaNF() COLOR CLR_BLACK  PIXEL OF _oDlg When bUPDATE
	@ C(015),C(132) MsGet oEdit2 Var cEdit2 Size C(060),C(009) COLOR CLR_BLACK PIXEL OF _oDlg When .F.
	@ C(015),C(227) MsGet oEdit3 Var cEdit3 Size C(060),C(009) COLOR CLR_BLACK PIXEL OF _oDlg When .F.
	@ C(015),C(294) Button "Incluir" Size C(077),C(012) PIXEL OF _oDlg Action(Incluir()) When bUPDATE 
	@ C(016),C(013) Say "Nota fiscal" Size C(027),C(008) COLOR CLR_BLACK PIXEL OF _oDlg
	@ C(016),C(115) Say "Serie" Size C(014),C(008) COLOR CLR_BLACK PIXEL OF _oDlg
	@ C(016),C(202) Say "Emissao" Size C(021),C(008) COLOR CLR_BLACK PIXEL OF _oDlg
	@ C(030),C(033) MsGet oEdit4 Var cEdit4 Size C(056),C(009) COLOR CLR_BLACK PIXEL OF _oDlg When .F.
	@ C(030),C(135) MsGet oEdit5 Var cEdit5 Size C(153),C(009) COLOR CLR_BLACK PIXEL OF _oDlg When .F.
	@ C(030),C(294) Button "Excluir" Size C(077),C(012) PIXEL OF _oDlg Action(Excluir()) When bUPDATE 
	@ C(031),C(013) Say "Cliente" Size C(018),C(008) COLOR CLR_BLACK PIXEL OF _oDlg
	@ C(031),C(100) Say "Nome Cliente" Size C(033),C(008) COLOR CLR_BLACK PIXEL OF _oDlg
	If bUPDATE 
	
		@ C(175),C(349) Button "Confirmar" Size C(037),C(012) PIXEL OF _oDlg Action(Confirmar())
		
	Else
	
		@ C(175),C(349) Button "Confirmar" Size C(037),C(012) PIXEL OF _oDlg Action(_oDlg:End())
	
	Endif	

	// Chamadas das GetDados do Sistema
	fGetDados1()

ACTIVATE MSDIALOG _oDlg CENTERED 

Return(.T.)
/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
± Programa = fGetDados1  												   ±±
±± Autor = Roberto Zaniboni                                                ±±
±± Data = 05/11/14   													   ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±± Descricao = Montagem da GetDados                                        ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±± Uso = Nitere - PCP                                                      ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/   
Static Function fGetDados1()
// Declaracao de variaveis locais
Local nX			:= 0                                                                                                              

// Variaveis da MsNewGetDados()      
// Vetor responsavel pela montagem da aHeader
Local aCpoGDa       	:= {"ZH_NOTA","ZH_SERIE","ZH_CLIENTE","ZH_NOMCLI","ZH_EMISSAO","ZH_DTINCL"}                                                                                                 

// Vetor com os campos que poderao ser alterados                                                                                
Local aAlter       	:= {""}
Local nSuperior    	:= C(067)           // Distancia entre a MsNewGetDados e o extremidade superior do objeto que a contem
Local nEsquerda    	:= C(010)           // Distancia entre a MsNewGetDados e o extremidade esquerda do objeto que a contem
Local nInferior    	:= C(160)           // Distancia entre a MsNewGetDados e o extremidade inferior do objeto que a contem
Local nDireita     	:= C(380)           // Distancia entre a MsNewGetDados e o extremidade direita  do objeto que a contem

// Posicao do elemento do vetor aRotina que a MsNewGetDados usara como referencia  
Local nOpc         	:= GD_INSERT+GD_DELETE+GD_UPDATE                                                                            
Local cLinhaOk     	:= "AllwaysTrue"    // Funcao executada para validar o contexto da linha atual do aCols                  
Local cTudoOk      	:= "AllwaysTrue"    // Funcao executada para validar o contexto geral da MsNewGetDados (todo aCols)      
Local cIniCpos     	:= ""               // Nome dos campos do tipo caracter que utilizarao incremento automatico.            
Local nFreeze      	:= 000              // Campos estaticos na GetDados.                                                               
Local nMax         	:= 999              // Numero maximo de linhas permitidas. Valor padrao 99                           
Local cCampoOk     	:= "AllwaysTrue"    // Funcao executada na validacao do campo                                           
Local cSuperApagar 	:= ""               // Funcao executada quando pressionada as teclas <Ctrl>+<Delete>                    
Local cApagaOk     	:= "AllwaysTrue"    // Funcao executada para validar a exclusao de uma linha do aCols                   

// Objeto no qual a MsNewGetDados sera criada                                      
Local oWnd          	:= _oDlg                                                                                                  
Local aHead        	:= {}               // Array a ser tratado internamente na MsNewGetDados como aHeader                    
Local aCol         	:= {}               // Array a ser tratado internamente na MsNewGetDados como aCols                      
                                                                                                                                
// Carrega aHead                                                                                                                
DbSelectArea("SX3")                                                                                                             
SX3->(DbSetOrder(2)) // Campo                                                                                                   
For nX := 1 to Len(aCpoGDa)                                                                                                     
	If SX3->(DbSeek(aCpoGDa[nX]))                                                                                                 
		Aadd(aHead,{ AllTrim(X3Titulo()),;                                                                                         
			SX3->X3_CAMPO	,;                                                                                                       
			SX3->X3_PICTURE,;                                                                                                       
			SX3->X3_TAMANHO,;                                                                                                       
			SX3->X3_DECIMAL,;                                                                                                       
			SX3->X3_VALID	,;                                                                                                       
			SX3->X3_USADO	,;                                                                                                       
			SX3->X3_TIPO	,;                                                                                                       
			SX3->X3_F3 		,;                                                                                                       
			SX3->X3_CONTEXT,;                                                                                                       
			SX3->X3_CBOX	,;                                                                                                       
			SX3->X3_RELACAO})                                                                                                       
	Endif                                                                                                                         
Next nX                                                                                                                         

// Carregue aqui a Montagem da sua aCol                                                                                         
aAux := {}                                                                                                                      
For nX := 1 to Len(aCpoGDa)                                                                                                     
	If DbSeek(aCpoGDa[nX])                                                                                                        
		Aadd(aAux,CriaVar(SX3->X3_CAMPO))                                                                                          
	Endif                                                                                                                         
Next nX                                                                                                                         
Aadd(aAux,.F.)                                                                                                                  
Aadd(aCol,aAux)                                                                                                                 
                                  
// Carrega os dados
// Acessa a tabela de amarracao romaneio X nota fiscal

Dbselectarea("SZH")
Dbsetorder(1)
Dbgotop()
If Dbseek(xFilial("SZH")+cRomaneio)
     
	While ! Eof() .And. ZH_NUMROM == cRomaneio 
        
		If Len(aCol) == 1 .And. Alltrim(aCol[1][1]) == ""
             
        	aCol[1][1] := ZH_NOTA 
        	aCol[1][2] := ZH_SERIE
        	aCol[1][3] := ZH_CLIENTE
        	aCol[1][4] := ZH_NOMCLI
        	aCol[1][5] := ZH_EMISSAO
        	aCol[1][6] := ZH_DTINCL

        Else
        
        	AADD(aCol,{ZH_NOTA,ZH_SERIE,ZH_CLIENTE,ZH_NOMCLI,ZH_EMISSAO,ZH_DTINCL,.F.})
        
        Endif
         
		Dbskip()
		
	Enddo    

Endif

// Efetua a criacao do GetDados                                                                                   
oGetDados1:= MsNewGetDados():New(nSuperior,nEsquerda,nInferior,nDireita,nOpc,cLinhaOk,cTudoOk,cIniCpos,;                               
                             aAlter,nFreeze,nMax,cCampoOk,cSuperApagar,cApagaOk,oWnd,aHead,aCol)                                   
Return Nil                                                                                                                      

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
± Programa = BuscaNF    												   ±±
±± Autor = Roberto Zaniboni                                                ±±
±± Data = 12/08/09   													   ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±± Descricao = Rotina que busca e retorna os dados da nota fiscal          ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±± Uso = Nitere - PCP                                                      ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/ 
Static Function BuscaNF
// Declaracao de variaveis locais
Local aArea := GetArea()
Local bRet	:= .F.

// Acessa a tabela de nota fiscal
Dbselectarea("SF2")
Dbsetorder(1)
Dbgotop()
If Dbseek(xFilial("SF2")+Alltrim(cEdit1))
                         
	cEdit1 := F2_DOC
	cEdit2 := F2_SERIE
	cEdit3 := Dtoc(F2_EMISSAO)
	cEdit4 := F2_CLIENTE+F2_LOJA
	cEdit5 := POSICIONE("SA1",1,xFILIAL("SA1")+F2_CLIENTE+F2_LOJA,"A1_NOME")

	bRet	:= .T.
	
Else

	Aviso("AtenÁ„o","Nota fiscal n„o encontrada...",{"Ok"},2)     

Endif 

RestArea(aArea)
                            
Return (bRet)
/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
± Programa = Incluir    												   ±±
±± Autor = Roberto Zaniboni                                                ±±
±± Data = 12/08/09   													   ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±± Descricao = Rotina que efetua a inclusao da nota no apontamento         ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±± Uso = Nitere - PCP                                                      ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/     
Static Function Incluir
// Declaracao de variaveis locais
Local aArea 	:= GetArea()
Local bRet		:= .F.
Local cNota 	:= ""
Local cSerie	:= ""
Local dEmissao  
Local cCliente 	:= ""
Local cNomeCli	:= "" 
Local cTransp	:= ""     

// Acessa a tabela de nota fiscal
Dbselectarea("SF2")
Dbsetorder(1)
Dbgotop()
If Dbseek(xFilial("SF2")+Alltrim(cEdit1)+Alltrim(cEdit2))
                         
	cNota 		:= F2_DOC
	cSerie 		:= F2_SERIE
	dEmissao 	:= F2_EMISSAO
	cCliente 	:= F2_CLIENTE+F2_LOJA
	cNomeCli 	:= POSICIONE("SA1",1,xFILIAL("SA1")+F2_CLIENTE+F2_LOJA,"A1_NOME")
	cTransp		:= F2_TRANSP
	
	If Alltrim(cTranspRo) <> Alltrim(cTransp)
	     
		Aviso("AtenÁ„o","Esta nota fiscal esta vinculada a uma transportado que nao corresponde a transportado deste romaneio. N„o e possivel vincular a mesma!!!",{"Ok"},2)
		Return
	
	Endif
	
Else

	Aviso("AtenÁ„o","Nota fiscal n„o encontrada...",{"Ok"},2)     
	Return

Endif 

// Verifica se esta liberada
Dbselectarea("SZH")
Dbsetorder(2)    
Dbgotop()
If Dbseek(xFilial("SZH")+cNota+cSerie)

	If Alltrim(ZH_NUMROM) <> Alltrim(cRomaneio)
	     
		Aviso("AtenÁ„o","Nota fiscal apontada em outro romaneio...",{"Ok"},2)     
		Return
	
	Endif

Endif

RestArea(aArea)   


For nCont := 1 To Len(oGetDados1:aCols)
    
	If 	oGetDados1:aCols[nCont][1] == cNota .And. oGetDados1:aCols[nCont][2] == cSerie .And. oGetDados1:aCols[nCont][7] == .F.
	
	    Aviso("AtenÁ„o","Nota fiscal ja processadaMMi...",{"Ok"},2) 
		Return
			
	Endif

Next

If Len(oGetDados1:aCols) == 1 .And. Alltrim(oGetDados1:aCols[1][1]) == ""

	oGetDados1:aCols[1][1] := cNota 	
	oGetDados1:aCols[1][2] := cSerie 
	oGetDados1:aCols[1][3] := cCliente 
	oGetDados1:aCols[1][4] := cNomeCli 
	oGetDados1:aCols[1][5] := dEmissao
	oGetDados1:aCols[1][6] := Date()

Else
	 
	AADD(oGetDados1:aCols,{cNota,cSerie,cCliente,cNomeCli,dEmissao,Date(),.F.})

Endif

Return

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
± Programa = Excluir    												   ±±
±± Autor = Roberto Zaniboni                                                ±±
±± Data = 05/11/14   													   ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±± Descricao = Rotina que efetua a exclusao da nota no apontamento         ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±± Uso = Nitere - PCP                                                      ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/                              
Static Function Excluir
// Declaracao de variaveis locais
Local aArea 	:= GetArea()
Local bRet		:= .F.
Local cNota 	:= ""
Local cSerie	:= ""
Local dEmissao  
Local cCliente 	:= ""
Local cNomeCli	:= ""
Local nPosNF	:= 0	

// Acessa a tabela de nota fiscal
Dbselectarea("SF2")
Dbsetorder(1)
Dbgotop()
If Dbseek(xFilial("SF2")+Alltrim(cEdit1)+Alltrim(cEdit2))
                         
	cNota 		:= F2_DOC
	cSerie 		:= F2_SERIE
	dEmissao 	:= F2_EMISSAO
	cCliente 	:= F2_CLIENTE+F2_LOJA
	cNomeCli 	:= POSICIONE("SA1",1,xFILIAL("SA1")+F2_CLIENTE+F2_LOJA,"A1_NOME")
	
Else

	Aviso("AtenÁ„o","Nota fiscal n„o encontrada...",{"Ok"},2)     

Endif              

// Carrega os dados
// Acessa a tabela de amarracao romaneio X nota fiscal
Dbselectarea("SZF")
Dbsetorder(10)
Dbgotop()
If Dbseek(xFilial("SZF")+cRomaneio)
     
	While ! Eof() .And. ZF_NUMROM == cRomaneio 
        
		If ZF_NF+ZF_SERIE == cNota+cSerie
             
        	Aviso("AtenÁ„o","N„o e possivel excluir nota do romaneio. Pois ja houve apontamento de numero de serie nela...",{"Ok"},2)     	     
        	Return
             
		Endif
         
		Dbskip()
		
	Enddo    

Endif

RestArea(aArea)   

For nCont := 1 To Len(oGetDados1:aCols)
    
	If 	oGetDados1:aCols[nCont][1] == cNota .And. oGetDados1:aCols[nCont][2] == cSerie .And. oGetDados1:aCols[nCont][7] == .F.
	
		nPosNF := nCont
			
	Endif

Next

If nPosNF == 0 

	Aviso("AtenÁ„o","Nota fiscal n„o encontrada no apontamento...",{"Ok"},2)     

Else
	 
	oGetDados1:aCols[nPosNF][7] := .T. 
	
Endif

Return

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
± Programa = Confirmar    												   ±±
±± Autor = Roberto Zaniboni                                                ±±
±± Data = 05/11/14   													   ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±± Descricao = Rotina que efetua a confirmacao do apontamento              ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±± Uso = Nitere - PCP                                                      ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/                    
Static Function Confirmar
// Declaracao de variaveis locais
Local aArea := GetArea()
    
// Acessa a tabela de amarracoes romaneio X nota
Dbselectarea("SZH")
Dbsetorder(2)

// Percorre a acols
For nCont := 1 To Len(oGetDados1:aCols)

	Dbgotop()
	
	If Dbseek(xFilial("SZH")+oGetDados1:aCols[nCont][1]+oGetDados1:aCols[nCont][2])
	     
		If oGetDados1:aCols[nCont][7]
		     
			Reclock("SZH",.F.)
		
				Dbdelete()
			
			Msunlock()
		
		Endif	
	
	Else

		If ! oGetDados1:aCols[nCont][7] 
		
			Reclock("SZH",.T.)
			
				ZH_FILIAL	:= xFilial("SZH")
				ZH_NOTA		:= oGetDados1:aCols[nCont][1] 
				ZH_SERIE	:= oGetDados1:aCols[nCont][2] 
				ZH_CLIENTE	:= oGetDados1:aCols[nCont][3] 
				ZH_NOMCLI	:= oGetDados1:aCols[nCont][4] 
				ZH_EMISSAO	:= oGetDados1:aCols[nCont][5] 	 	
				ZH_DTINCL	:= oGetDados1:aCols[nCont][6]  
				ZH_NUMROM	:= cRomaneio 
								
			Msunlock()	
			
	    Endif
	
	Endif

Next

_oDlg:End()

Return

/*‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥Programa   ≥   C()   ≥ Autores ≥ Norbert/Ernani/Mansano ≥ Data ≥10/05/2005≥±±
±±√ƒƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Descricao  ≥ Funcao responsavel por manter o Layout independente da       ≥±±
±±≥           ≥ resolucao horizontal do Monitor do Usuario.                  ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ*/
Static Function C(nTam)                                                         
Local nHRes	:=	oMainWnd:nClientWidth	// Resolucao horizontal do monitor     
	If nHRes == 640	// Resolucao 640x480 (soh o Ocean e o Classic aceitam 640)  
		nTam *= 0.8                                                                
	ElseIf (nHRes == 798).Or.(nHRes == 800)	// Resolucao 800x600                
		nTam *= 1                                                                  
	Else	// Resolucao 1024x768 e acima                                           
		nTam *= 1.28                                                               
	EndIf                                                                         
                                                                                
	//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø                                               
	//≥Tratamento para tema "Flat"≥                                               
	//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ                                               
	If "MP8" $ oApp:cVersion                                                      
		If (Alltrim(GetTheme()) == "FLAT") .Or. SetMdiChild()                      
			nTam *= 0.90                                                            
		EndIf                                                                      
	EndIf                                                                         
Return Int(nTam)