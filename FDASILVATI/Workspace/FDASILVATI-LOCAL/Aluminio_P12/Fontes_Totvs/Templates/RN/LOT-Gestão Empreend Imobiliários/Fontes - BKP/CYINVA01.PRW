#Include "RWMAKE.CH"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CYINVA01  ºAutor  ³Mauricio Canalle    º Data ³  24/01/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Cadastro de grupo de participantes - LE7                    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Cia City                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Template Function CYINVA01()

ChkTemplate("LOT")

Private cCadastro	:= "Cadastro de Grupo de Participantes"
Private aRotina		:= {	{"Pesquisar","AxPesqui",0,1} ,;
							{"Visualizar",'ExecTemplate("TELAMOD2",.f.,.f.,"V")',0,2} ,;
							{"Incluir",'ExecTemplate("TELAMOD2",.f.,.f.,"I")',0,3} ,;
							{"Alterar",'ExecTemplate("TELAMOD2",.f.,.f.,"A")',0,4} ,;
							{"Excluir",'ExecTemplate("TELAMOD2",.f.,.f.,"E")',0,5} }

Private cDelFunc	:= ".T." // Validacao para a exclusao. Pode-se utilizar ExecTemplate
Private cGrupo, lAcao, cDesc

dbSelectArea("LE7")
dbSetOrder(1)
mBrowse( 6,1,22,75,"LE7")

Return
  
//
// Tela modelo 2 para manutencao no LE7                           
//
Template Function TELAMOD2()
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
dbSelectArea("Sx3")
dbSetOrder(1)
dbSeek("LE7")

nUsado:=0

aHeader:={}
While !Eof() .And. (sx3->x3_arquivo == "LE7")
	IF X3USO(sx3->x3_usado) .AND. cNivel >= sx3->x3_nivel .and. Upper(Alltrim(sx3->x3_campo)) <> "LE7_GRUPO";
	   .and. sx3->x3_context <> "V" .and. Upper(Alltrim(sx3->x3_campo)) <> "LE7_DESC"
    	nUsado:=nUsado+1
        AADD(aHeader,{ TRIM(sx3->x3_titulo), sx3->x3_campo, sx3->x3_picture,;
            	sx3->x3_tamanho, sx3->x3_decimal,"ExecTemplate('Md2Valid',.f.,.f.,'"+sx3->x3_campo+"')",;
        	   	sx3->x3_usado, sx3->x3_tipo, sx3->x3_arquivo, sx3->x3_context,sx3->x3_f3 } )
    Endif
    dbSkip()
End

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Montando aCols                                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aCols:=Array(1,nUsado+1)    
dbSelectArea("Sx3")
dbSeek("LE7")

nUsado:=0

If cAcao <> "I"      
   cGrupo := LE7->LE7_GRUPO
   cDesc  := LE7->LE7_DESC    
   lAcao := .F.
Else
   cGrupo := GetSx8Num("LE7","LE7_GRUPO")
   cDesc  := Space(Len(LE7->LE7_DESC))    
   lAcao := .T.
Endif   

If cAcao <> "I"
   Carga()
Else
	While !Eof() .And. (sx3->x3_arquivo == "LE7")
       	IF X3USO(sx3->x3_usado) .AND. cNivel >= sx3->x3_nivel .and. Upper(Alltrim(sx3->x3_campo)) <> "LE7_GRUPO";
  		   .and. sx3->x3_context <> "V" .and. Upper(Alltrim(sx3->x3_campo)) <> "LE7_DESC"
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
cTitulo:="Cadastro de grupo de participantes"
aC:={}
aR:={}

// aC[n,1] = Nome da Variavel Ex.:"cCliente"
// aC[n,2] = Array com coordenadas do Get [x,y], em Windows estao em PIXEL
// aC[n,3] = Titulo do Campo
// aC[n,4] = Picture
// aC[n,5] = Validacao
// aC[n,6] = F3
// aC[n,7] = Se campo e' editavel .t. se nao .f.

AADD(aC,{"cGrupo",{18,10},"Grupo","@!","ExecTemplate('Md2VlGru',.f.,.f.)","",lAcao})
AADD(aC,{"cDesc",{18,80},"Descricao","@!","","",.T.})

aCGD:={40,5,123,315}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Validacoes na GetDados da Modelo 2                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cLinhaOk:="ExecTemplate('Md2LinOk',.f.,.f.)"
cTudoOk:="ExecTemplate('Md2TudOk',.f.,.f.)"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Chamada da Modelo2                                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
// lRetMod2 = .t. se confirmou 
// lRetMod2 = .f. se cancelou

lRetMod2:=Modelo2(cTitulo,aC,Ar,aCGD,nOpcx,cLinhaOk,cTudoOk)

If lRetMod2  // Gravacao
   GravaLE7(cAcao) 
Else   
   If cAcao == "I"
      ROLLBACKSX8()   
   Endif       
Endif

Return NIL
  
//
// Validacao do campo grupo
//
Template Function Md2VlGru()
Local lRet := .T., aArea := GetArea() 
                     
// Vazio ou chave ja existe
If Empty(cGrupo) .or. !ExistChav("LE7",cGrupo,1)
   lRet := .F.
Endif
                                     
RestArea(aArea)
Return lRet
  
//
// Validacao da linha do aCols
//
Template Function Md2Valid()
Local lRet := .T., cCampo := UPPER(Alltrim(ParamIxb)), nPos, aArea := GetArea()
Local i := 0

If cCampo == "LE7_LOJA"   // Valida se existe no cad. de fornecedor - SA2                                    
   nPos  := aScan(aHeader,{|x| Upper(Alltrim(x[2])) == "LE7_COD"})                                     
              
   SA2->(DbSetOrder(1))   
   If !SA2->(DbSeek(xFilial("SA2")+aCols[n,nPos]+&("M->"+cCampo)))
      MsgBox("Participante nao localizado no cadastro de fornecedores","ATENCAO","ALERT")
      lRet := .F.
   Endif
ElseIf cCampo == "LE7_PARTIC"  // Valida Percentual                                        
   nPos := aScan(aHeader,{|x| Upper(Alltrim(x[2])) == "LE7_PARTIC"})
   nVlr := &("M->"+cCampo)  // Valor digitado
   
   For i := 1 to Len(aCols)
       If i <> n  // Nao soma o valor anterior 
	       nVlr += aCols[i,nPos] 
	   Endif    
   Next     
   
   If nVlr > 100
      MsgBox("Participacao ultrapassa os 100%","ATENCAO","ALERT")
      lRet := .F.
   Endif
ElseIf cCampo == "LE7_COD"  
   nPos := aScan(aHeader,{|x| Upper(Alltrim(x[2])) == "LE7_LOJA"})   
   
   If &("M->"+cCampo) == SA2->A2_COD
      aCols[n,nPos] := SA2->A2_LOJA
   Else                            
      aCols[n,nPos] := Space(Len(SA2->A2_LOJA))
   Endif
ElseIf cCampo == "LE7_EMPRES"  
   nPos := aScan(aHeader,{|x| Upper(Alltrim(x[2])) == "LE7_EMPFIL"})   
   
   If &("M->"+cCampo) == SM0->M0_CODIGO
      aCols[n,nPos] := SM0->M0_CODFIL
   Else                            
      aCols[n,nPos] := Space(Len(SM0->M0_CODFIL))
   Endif
ElseIf cCampo == "LE7_EMPFIL"                                        
   nPos  := aScan(aHeader,{|x| Upper(Alltrim(x[2])) == "LE7_EMPRES"})                                     
              
   SM0->(DbSetOrder(1))   
   If !SM0->(DbSeek(aCols[n,nPos]+&("M->"+cCampo)))
      MsgBox("Empresa/Filial nao cadastrada","ATENCAO","ALERT")
      lRet := .F.
   Endif
Endif              

RestArea(aArea)
Return lRet
  
//
// Validacao da linha do acols
//
Template Function Md2LinOk()   
Local nPos := {0,0,0,0,0}, lRet := .T.

nPos[1]  := aScan(aHeader,{|x| Upper(Alltrim(x[2])) == "LE7_COD"})                                     
nPos[2]  := aScan(aHeader,{|x| Upper(Alltrim(x[2])) == "LE7_LOJA"})                                     
nPos[3]  := aScan(aHeader,{|x| Upper(Alltrim(x[2])) == "LE7_PARTIC"})                                     
nPos[4]  := aScan(aHeader,{|x| Upper(Alltrim(x[2])) == "LE7_EMPRES"})                                     
nPos[5]  := aScan(aHeader,{|x| Upper(Alltrim(x[2])) == "LE7_EMPFIL"})                                     

If Empty(aCols[n,nPos[1]]) .or. Empty(aCols[n,nPos[2]]) 
   MsgBox("Participante invalido.Verifique.","ATENCAO","ALERT")
   lRet := .F. 
Endif                                                  

If aCols[n,nPos[3]] == 0
   MsgBox("Percentual nao informado.Verifique.","ATENCAO","ALERT")
   lRet := .F.
Endif

If (Empty(aCols[n,nPos[4]]) .and. !Empty(aCols[n,nPos[5]])) .or.;
   (!Empty(aCols[n,nPos[4]]) .and. Empty(aCols[n,nPos[5]]))
   MsgBox("Empresa/Filial incorreta.Verifique.","ATENCAO","ALERT")
   lRet := .F.   
Endif   

Return lRet

Template Function Md2TudOk()
Return .T.
  
//                                          
// Gravacao do LE7 baseado nos dados do aCols
//
Static Function GravaLE7(cAcao)
Local i, aArea := GetArea()    

DbSelectArea("LE7")           
DbSetOrder(1)

If cAcao $ "A|E"
   If DbSeek( xFilial("LE7") + cGrupo )
      While !Eof() .and. xFilial("LE7") == LE7->LE7_FILIAL .and. LE7->LE7_GRUPO == cGrupo
         RecLock("LE7",.F.)
         LE7->(DbDelete())
         LE7->(MsUnLock())
         DbSkip()
      End
   Endif
Endif
               
If cAcao <> "V" .and. cAcao <> "E"
    If cAcao == "I"
       CONFIRMSX8()   
	Endif    

	For i := 1 to Len(aCols)
	
	  If !aCols[i,6]
		  RecLock("LE7",.T.)
	
		  LE7->LE7_FILIAL  := xFilial("LE7")
		  LE7->LE7_GRUPO   := cGrupo
     LE7->LE7_DESC    := cDesc
		  LE7->LE7_COD     := aCols[i,1]
		  LE7->LE7_LOJA    := aCols[i,2]  
		  LE7->LE7_PARTIC := aCols[i,3]
		  LE7->LE7_EMPRES := aCols[i,4]
		  LE7->LE7_EMPFIL  := aCols[i,5]
	  
		  LE7->(MsUnlock())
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

DbSelectArea("LE7")
DbSetOrder(1)
DbSeek( xFilial("LE7") + cGrupo )

While !Eof() .and. xFilial("LE7") == LE7->LE7_FILIAL .and. LE7->LE7_GRUPO == cGrupo
   If nElem == 1                    
      nElem++
      aCols[1,1] := LE7_COD
      aCols[1,2] := LE7_LOJA
      aCols[1,3] := LE7_PARTIC
      aCols[1,4] := LE7_EMPRES
      aCols[1,5] := LE7_EMPFIL
      aCols[1,6] := .F.
   Else
      Aadd(aCols,{LE7_COD,LE7_LOJA,LE7_PARTIC,LE7_EMPRES,LE7_EMPFIL,.F.})
   Endif   
   LE7->(DbSkip())
End

RestArea(aArea)
Return NIL