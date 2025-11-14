#INCLUDE "rwmake.ch"  
#include 'protheus.ch'

/*
+-----------+-----------+---------------+--------------+------+-------------+
| Programa  | COPIASF4  | Desenvolvedor |              | Data | 22/01/2016  |
+-----------+-----------+---------------+--------------+------+-------------+
| Descricao | Copiar TES				                                    |
+-----------+---------------------------------------------------------------+
| Uso       | Especifico                                                    |
+-----------+---------------------------------------------------------------+
|                  Modificacoes desde a construcao inicial                  |
+--------------+-----------+------------------------------------------------+
| Responsavel  | Data      | Motivo                                         |
+--------------+-----------+------------------------------------------------+
+--------------+-----------+------------------------------------------------+
*/
User Function COPIASF4() 
local cArq 		:= "SF4"
local cPerg		:= "CPSF4     "
local aPergs	:= {}
local Nx 		:= 1
Local aAreaOLD 	:= GetArea()
Local aAreaNEW  := {}
Local lInseriu 	:= .F.
Local lCancel  	:= .F.
local cTES		:= sf4->f4_codigo

private aTes 	:= {} 
Private aTes2	:= {}
//
//  array de perguntas para filtro de pesquisa.
//
Aadd(aPergs,{"Para ?"			,"","","mv_ch1","C",3 ,0,0,"G","","MV_PAR01","","","","","","","","","","","","","","","","","","","","","","","","","","","","",""})
//Aadd(aPergs,{"Data de ?" 				,"","","mv_ch2","D",8 ,0,0,"G","","MV_PAR02","","","","","","","","","","","","","","","","","","","","","","","","","","","","",""})
//Aadd(aPergs,{"Data ate ?"				,"","","mv_ch3","D",8 ,0,0,"G","","MV_PAR03","","","","31/12/08","","","","","","","","","","","","","","","","","","","","","","","","",""})
//Aadd(aPergs,{"Tipo ?"					,"","","mv_ch4","C",1 ,0,0,"C","","MV_PAR04","Saida","","","","","Entrada","","","","","","","","","","","","","","","","","","","","","","",""})
//Aadd(aPergs,{"Status ?"					,"","","mv_ch5","C",1 ,0,0,"C","","MV_PAR05","Nao Transmitidas","","","","","Trasmitidas","","","","","Sem Filtro","","","","","","","","","","","","","","","","","",""})
//Aadd(aPergs,{"Reenvia Cancelamento ?"	,"","","mv_ch6","C",1 ,0,0,"C","","MV_PAR06","Sim","","","","","Nao","","","","","","","","","","","","","","","","","","","","","","",""})
//Aadd(aPergs,{"Acessor ate ?"		,"","","mv_ch4","C",6 ,0,0,"G","","MV_PAR04","","","","ZZZZZZ","","","","","","","","","","","","","","","","","","","","","USR","","","",""})
//Aadd(aPergs,{"Imprime ?"			,"","","mv_ch5","C",1 ,0,0,"C","","MV_PAR05","Importados","","","","","Import. c/Obs.","","","","","Imp. c/Obs. - Nao imp.","","","","","Nao importados","","","","","Todos","","","","","","","",""})

AjustaSx1(cPerg,aPergs)	// rotina para criar a pergunta nos arquivo do microsiga

if !pergunte(cPerg, .t.)	// rotina para carregar os paramentros de pesquisa
  return
endif 

//Monta array da TES com os campos do X3 que estejam em uso e que nao sao do tipo MEMO                     
dbselectarea('SF4')
dbsetorder(1)
while !EOF() .and. alltrim(SF4->F4_CODIGO) == alltrim(cTES)
    dbSelectArea("SX3")
    SX3->(dbSetOrder(1))
    SX3->(dbSeek(cArq))
    While !SX3->(Eof()) .And. SX3->X3_ARQUIVO == cArq
    	if X3USO(SX3->X3_USADO)  
        	if alltrim(SX3->X3_TIPO) <> "M"
          		if ! Empty(SX3->X3_CAMPO)
            		if alltrim(SX3->X3_CAMPO) == "F4_CODIGO"
              			Aadd(aTes,{"F4_FILIAL", &("SF4->F4_FILIAL"),NIL})
		            	Aadd(aTes,{alltrim(SX3->X3_CAMPO), alltrim(cTES),NIL})
		            else
		            	Aadd(aTes,{alltrim(SX3->X3_CAMPO), &("SF4->"+SX3->X3_CAMPO),NIL})
            		endif
          		endif
        	endif
      	endif
  	  	SX3->(dbSkip())	
    EndDO
    dbselectarea("SF4")
    dbskip()
end  

if VLDSF4(cTes,MV_PAR01)
	if empty(MV_PAR01)
        Alert("TES " + MV_PAR01 + " - não pode ser inserida, o seu código é branco !")
    else
        dbselectarea('SF4')
        dbsetorder(1)
        if !dbseek(Xfilial('SF4')+MV_PAR01)
        	if len(aTes) > 1 
            	Reclock('SF4',.T.)
            	For nX := 1 To len(aTes)
              		if aTes[Nx][1] == "F4_CODIGO"
                		&(alltrim(aTes[Nx,1])) := alltrim(mv_par01) 
              		else
                		&(alltrim(aTes[Nx,1])) := aTes[Nx,2] 
              		endif     
            	Next Nx   
            	MsUnlock()
            	msgAlert("TES " + MV_PAR01 + " - Inserida Com Sucesso!")
            	lInseriu := .T.
            	aAreaNEW := GetArea()
          	endif
        else
          Alert("TES " + MV_PAR02 + " - não pode ser inserida, esta já existe!")
        endif
    endif   
else
	Alert("Codigo da TES invalido!")
endif
               
if lInseriu 
  RestArea(aAreaNew)
else
  RestArea(aAreaOLD)
endif
Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³COPIASF4  ºAutor  ³Microsiga           º Data ³  01/22/16   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function VLDSF4(cTesOri,cTesCop)
local lRet		:= .T.
local cTipo1	:= ''
local cTipo2	:= ''

if cTesOri <= '500'
	cTipo1	:= 'E'
else
	cTipo1	:= 'S'
endif

if cTesCop <= '500'
	cTipo2	:= 'E'
else
	cTipo2	:= 'S'
endif

if cTipo1 # cTipo2
	lRet	:= .f.
endif

Return(lRet)
/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ AjustaSx1    ³ Autor ³ Microsiga            	³ Data ³ 13/10/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Verifica/cria SX1 a partir de matriz para verificacao          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Especifico para Clientes Microsiga                    	  	  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function AjustaSX1(cPerg, aPergs)

Local _sAlias	:= Alias()
Local aCposSX1	:= {}
Local nX 		:= 0
Local lAltera	:= .F.
Local nCondicao
Local cKey		:= ""
Local nJ			:= 0

aCposSX1:={"X1_PERGUNT","X1_PERSPA","X1_PERENG","X1_VARIAVL","X1_TIPO","X1_TAMANHO",;
			"X1_DECIMAL","X1_PRESEL","X1_GSC","X1_VALID",;
			"X1_VAR01","X1_DEF01","X1_DEFSPA1","X1_DEFENG1","X1_CNT01",;
			"X1_VAR02","X1_DEF02","X1_DEFSPA2","X1_DEFENG2","X1_CNT02",;
			"X1_VAR03","X1_DEF03","X1_DEFSPA3","X1_DEFENG3","X1_CNT03",;
			"X1_VAR04","X1_DEF04","X1_DEFSPA4","X1_DEFENG4","X1_CNT04",;
			"X1_VAR05","X1_DEF05","X1_DEFSPA5","X1_DEFENG5","X1_CNT05",;
			"X1_F3", "X1_GRPSXG", "X1_PYME","X1_HELP" }

dbSelectArea("SX1")
dbSetOrder(1)
For nX:=1 to Len(aPergs)
	lAltera := .F.
	If MsSeek(cPerg+Right(aPergs[nX][11], 2))
		If (ValType(aPergs[nX][Len(aPergs[nx])]) = "B" .And.;
			 Eval(aPergs[nX][Len(aPergs[nx])], aPergs[nX] ))
			aPergs[nX] := ASize(aPergs[nX], Len(aPergs[nX]) - 1)
			lAltera := .T.
		Endif
	Endif
	
	If ! lAltera .And. Found() .And. X1_TIPO <> aPergs[nX][5]	
 		lAltera := .T.		// Garanto que o tipo da pergunta esteja correto
 	Endif	
	
	If ! Found() .Or. lAltera
		RecLock("SX1",If(lAltera, .F., .T.))
		Replace X1_GRUPO with cPerg
		Replace X1_ORDEM with Right(aPergs[nX][11], 2)
		For nj:=1 to Len(aCposSX1)
			If 	Len(aPergs[nX]) >= nJ .And. aPergs[nX][nJ] <> Nil .And.;
				FieldPos(AllTrim(aCposSX1[nJ])) > 0
				Replace &(AllTrim(aCposSX1[nJ])) With aPergs[nx][nj]
			Endif
		Next nj
		MsUnlock()
		cKey := "P."+AllTrim(X1_GRUPO)+AllTrim(X1_ORDEM)+"."

		If ValType(aPergs[nx][Len(aPergs[nx])]) = "A"
			aHelpSpa := aPergs[nx][Len(aPergs[nx])]
		Else
			aHelpSpa := {}
		Endif
		
		If ValType(aPergs[nx][Len(aPergs[nx])-1]) = "A"
			aHelpEng := aPergs[nx][Len(aPergs[nx])-1]
		Else
			aHelpEng := {}
		Endif

		If ValType(aPergs[nx][Len(aPergs[nx])-2]) = "A"
			aHelpPor := aPergs[nx][Len(aPergs[nx])-2]
		Else
			aHelpPor := {}
		Endif

		PutSX1Help(cKey,aHelpPor,aHelpEng,aHelpSpa)
	Endif
Next

return