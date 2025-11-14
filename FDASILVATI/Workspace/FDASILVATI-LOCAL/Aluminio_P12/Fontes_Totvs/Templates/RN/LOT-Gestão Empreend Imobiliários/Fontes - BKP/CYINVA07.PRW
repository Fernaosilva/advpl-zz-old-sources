#Include "RWMAKE.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CYINVA07  ºAutor  ³Mauricio Canalle    º Data ³  12/03/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Cadastro de Classificacao de Imoveis. Preco do M2. - LFC    º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Cia City                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Template Function CYINVA07()

ChkTemplate("LOT")

Private cCadastro := "Cadastro de Classificacao de Imoveis"
Private aRotina := { {"Pesquisar","AxPesqui",0,1} ,;
             {"Visualizar",'ExecTemplate("TELAMODZC",.f.,.f.,"V")',0,2} ,;
             {"Incluir",'ExecTemplate("TELAMODZC",.f.,.f.,"I")',0,3} ,;
             {"Alterar",'ExecTemplate("TELAMODZC",.f.,.f.,"A")',0,4} ,;
             {"Excluir",'ExecTemplate("TELAMODZC",.f.,.f.,"E")',0,5} }

Private cDelFunc := ".T." // Validacao para a exclusao. Pode-se utilizar ExecTemplate
Private cCodigo, lAcao, cDesc

dbSelectArea("LFC")
dbSetOrder(1)
mBrowse( 6,1,22,75,"LFC")

Return NIL
  
//
// Tela modelo 2 para manutencao no LFC                           
//
Template Function TELAMODZC()
Local cAcao := ParamIxb

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Opcao de acesso para o Modelo 2                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
// 3,4 Permitem alterar getdados e incluir linhas
// 6 So permite alterar getdados e nao incluir linhas
// Qualquer outro numero so visualiza
                            
If cAcao $ "V|E"
   nOpcx:=1
Else
   nOpcx:=3
Endif   

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Montando aHeader                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SX3")
dbSetOrder(1)
dbSeek("LFC")

nUsado:=0

aHeader:={}
While !Eof() .And. (sx3->x3_arquivo == "LFC")
	IF X3USO(sx3->x3_usado) .AND. cNivel >= sx3->x3_nivel .and. Upper(Alltrim(sx3->x3_campo)) <> "LFC_COD";
	   .and. sx3->x3_context <> "V" .and. Upper(Alltrim(sx3->x3_campo)) <> "LFC_DESC"
    	nUsado:=nUsado+1
        AADD(aHeader,{ TRIM(sx3->x3_titulo), sx3->x3_campo, sx3->x3_picture,;
            	sx3->x3_tamanho, sx3->x3_decimal,"ExecTemplate('MzcValid',.f.,.f.,'"+sx3->x3_campo+"')",;
        	   	sx3->x3_usado, sx3->x3_tipo, sx3->x3_arquivo, sx3->x3_context,sx3->x3_f3 } )
    Endif
    dbSkip()
End

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Montando aCols                                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aCols:=Array(1,nUsado+1)    
dbSelectArea("SX3")
dbSeek("LFC")

nUsado:=0      
lAcao := .T.
cCodigo := GetSX8Num("LFC","LFC_COD")
cDesc   := Space(20)

If cAcao <> "I"      
   cCodigo := LFC->LFC_COD
   cDesc   := LFC->LFC_DESC
   lAcao := .F.
Endif   

If cAcao <> "I"
   Carga()
Else
	While !Eof() .And. (sx3->x3_arquivo == "LFC")
       	IF X3USO(sx3->x3_usado) .AND. cNivel >= sx3->x3_nivel .and. Upper(Alltrim(sx3->x3_campo)) <> "LFC_COD";
  		   .and. sx3->x3_context <> "V" .and. Upper(Alltrim(sx3->x3_campo)) <> "LFC_DESC"
	    	nUsado:=nUsado+1
	        IF nOpcx == 3
		       IF sx3->x3_tipo == "C"
		          aCOLS[1][nUsado] := SPACE(sx3->x3_tamanho)
		          Elseif sx3->x3_tipo == "N"
		              aCOLS[1][nUsado] := 0
		          Elseif sx3->x3_tipo == "D"
		              aCOLS[1][nUsado] := dDataBase
		          Elseif sx3->x3_tipo == "M"
		              aCOLS[1][nUsado] := ""
		          Else
		              aCOLS[1][nUsado] := .F.
		          Endif
		     Endif
		Endif	        
	   dbSkip()
	End                        
	aCOLS[1][nUsado+1] := .F. 
Endif

nLinGetD:=0
cTitulo:="Cadastro de Classificacao de Imoveis"
aC:={}
aR:={}

// aC[n,1] = Nome da Variavel Ex.:"cCliente"
// aC[n,2] = Array com coordenadas do Get [x,y], em Windows estao em PIXEL
// aC[n,3] = Titulo do Campo
// aC[n,4] = Picture
// aC[n,5] = Validacao
// aC[n,6] = F3
// aC[n,7] = Se campo e' editavel .t. se nao .f.

AADD(aC,{"cCodigo",{18,10},"Codigo","@!","ExecTemplate('MzcVlGru',.f.,.f.)","",lAcao})
AADD(aC,{"cDesc",{18,140},"Descricao","@!","","",.T.})

aCGD:={40,5,123,315}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Validacoes na GetDados da Modelo 2                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cLinhaOk:="ExecTemplate('MzcLinOk',.f.,.f.)"
cTudoOk:="ExecTemplate('MzcTudOk',.f.,.f.)"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Chamada da Modelo2                                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
// lRetMod2 = .t. se confirmou 
// lRetMod2 = .f. se cancelou

lRetMod2:=Modelo2(cTitulo,aC,Ar,aCGD,nOpcx,cLinhaOk,cTudoOk)

If lRetMod2  // Gravacao
   GravaLFC(cAcao) 
   ConfirmSX8()
Else           
   If cAcao == "I"
      ROLLBACKSX8()   
   Endif          
Endif

Return NIL
  
//
// Validacao do campo Imovel
//
Template Function MzcVlGru()
Local lRet := .T., aArea := GetArea() 
                     
// Vazio ou chave ja existe
If Empty(cCodigo) .or. !ExistChav("LFC",cCodigo,1)
   lRet := .F.
Endif               
                                     
RestArea(aArea)
Return lRet
  
//
// Validacao da linha do aCols
//
Template Function MzcValid()
Local lRet := .T.
Return lRet
  
//
// Validacao da linha do acols
//
Template Function MzcLinOk()   
Local lRet := .T.
Return lRet

Template Function MzcTudOk()
Return .T.
  
//                                          
// Gravacao do LFC baseado nos dados do aCols
//
Static Function GravaLFC(cAcao)
Local i, aArea := GetArea()    

DbSelectArea("LFC")           
DbSetOrder(1)

If cAcao $ "A|E"
   If DbSeek( xFilial("LFC") + cCodigo )
      While !Eof() .and. xFilial("LFC") == LFC->LFC_FILIAL .and. LFC->LFC_COD == cCodigo
         RecLock("LFC",.F.)
         LFC->(DbDelete())
         MsUnLock()
         DbSkip()
      End
   Endif
Endif
               
If cAcao <> "V" .and. cAcao <> "E"

	For i := 1 to Len(aCols)	
	  If !aCols[i,3]
		  RecLock("LFC",.T.)
	
		  LFC->LFC_FILIAL  := xFilial("LFC")
		  LFC->LFC_COD     := cCodigo
          LFC->LFC_DESC    := cDesc  		  
		  LFC->LFC_CLASS   := aCols[i,1]
		  LFC->LFC_VALOR   := aCols[i,2]  
	  
		  LFC->(MsUnlock())
      Endif		  
	Next                         
Endif

RestArea(aArea)
Return NIL

//
// Carga no Acols da tela de cadastro MOD.2
//
Static Function Carga()
Local aArea := GetArea(), nElem := 1    

DbSelectArea("LFC")
DbSetOrder(1)
DbSeek( xFilial("LFC") + cCodigo )

While !Eof() .and. xFilial("LFC") == LFC->LFC_FILIAL .and. LFC->LFC_COD == cCodigo
   If nElem == 1                    
      nElem++
      aCols[1,1] := LFC_CLASS
      aCols[1,2] := LFC_VALOR  
      aCols[1,3] := .F.
   Else
      Aadd(aCols,{LFC_CLASS,LFC_VALOR,.F.})
   Endif   
   LFC->(DbSkip())
End

RestArea(aArea)
Return NIL