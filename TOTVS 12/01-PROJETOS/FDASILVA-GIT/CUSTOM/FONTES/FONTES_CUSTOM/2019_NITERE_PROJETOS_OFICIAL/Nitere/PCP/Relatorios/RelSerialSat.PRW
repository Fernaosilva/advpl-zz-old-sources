#INCLUDE "rwmake.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³RelSerial º Autor ³ AP6 IDE            º Data ³  23/05/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Codigo gerado pelo AP6 IDE.                                º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP6 IDE                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function RelSer_SAT()
Local cDesc1        := "Este programa tem como objetivo imprimir relatorio "
Local cDesc2        := "de acordo com os parametros informados pelo usuario."
Local cDesc3        := ""
Local cPict         := ""
Local titulo       	:= "Relatorio de Numero Serial X Nota Fiscal X Produto"
Local nLin         	:= 80
Local Cabec1       	:= ""
Local Cabec2       	:= ""
Local imprime      	:= .T.
Local aOrd 			:= {}
local cPerg			:= "RELSER    "

Private lEnd        := .F.
Private lAbortPrint := .F.
Private CbTxt       := ""
Private limite      := 80
Private tamanho     := "P"
Private nomeprog    := "RELSERIAL" // Coloque aqui o nome do programa para impressao no cabecalho
Private nTipo       := 18
Private aReturn     := { "Zebrado", 1, "Administracao", 2, 2, 1, "", 1}
Private nLastKey    := 0
Private cbtxt      	:= Space(10)
Private cbcont     	:= 00
Private CONTFL     	:= 01
Private m_pag      	:= 01
Private wnrel      	:= "RELSERIAL" // Coloque aqui o nome do arquivo usado para impressao em disco
Private cString 	:= "SZ5"          
private aPergs		:= {}

if alltrim(upper(cVersao)) == 'P10'
	cPerg		:= padr(alltrim(cPerg),10,' ')
endif

Aadd(aPergs,{"Nota"					,"","","mv_ch1","C",9 ,0,0,"G","","MV_PAR01","","","","","","","","","","","","","","","","","","","","","","","","","SF2","","","",""})
Aadd(aPergs,{"Serie"				,"","","mv_ch2","C",3 ,0,0,"G","","MV_PAR02","","","","","","","","","","","","","","","","","","","","","","","","","","","","",""})
Aadd(aPergs,{"Aglut. Num. Serial ?"	,"","","mv_ch3","C",1 ,0,0,"C","","MV_PAR03","Sim","","","","","Nao","","","","","","","","","","","","","","","","","","","","","","",""})
Aadd(aPergs,{"Salta pg por Produto?","","","mv_ch4","C",1 ,0,0,"C","","MV_PAR04","Nao","","","","","Sim","","","","","","","","","","","","","","","","","","","","","","",""})

AjustaSx1(cPerg,aPergs) 


pergunte(cPerg,.t.)

wnrel := SetPrint(cString,NomeProg,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.F.,aOrd,.T.,Tamanho,,.T.)

If nLastKey == 27
	Return
Endif

SetDefault(aReturn,cString)

If nLastKey == 27
   Return
Endif

nTipo := If(aReturn[4]==1,15,18)

RptStatus({|| RunReport(Cabec1,Cabec2,Titulo,nLin) },Titulo)
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFun‡„o    ³RUNREPORT º Autor ³ AP6 IDE            º Data ³  23/05/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescri‡„o ³ Funcao auxiliar chamada pela RPTSTATUS. A funcao RPTSTATUS º±±
±±º          ³ monta a janela com a regua de processamento.               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Programa principal                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function RunReport(Cabec1,Cabec2,Titulo,nLin)
Local nCont			:= 0
LOCAL cIndexName	:= ""
local cIndexKey		:= ""
local cFilter		:= ""
LOCAL cIndexNameSD2	:= ""
local cIndexKeySD2	:= ""
local cFilterSD2	:= ""
local cSerIni		:= ""
Local cSerProx		:= ""
local cSerVal		:= ""
local lCabec		:= .t.
local lCliente		:= .t.
local cLinha		:= ""               
local cProduto		:= ""           
local aSerial		:= {}
local dEmissao		:= ctod("")

cIndexNameSD2	:= criatrab(nil,.f.)
cIndexKeySD2	:= "D2_FILIAL+D2_DOC+D2_SERIE+D2_COD"
cFilterSD2		:= "D2_FILIAL == '" +XFILIAL("SD2")+ "' .AND. D2_DOC == '" + MV_PAR01 + "'"
cFilterSD2		+= " .AND. D2_SERIE == '" + MV_PAR02 + "'"
                 
indregua("SD2", cIndexNameSD2, cIndexKeySD2,, cFilterSD2,"Selecionando Registros...")

//cIndexName	:= criatrab(nil,.f.)
//cIndexKey	:= "Z5_FILIAL+Z5_NOTA+Z5_SERIE+Z5_PRODUTO"
//cFilter		:= "Z5_FILIAL == '" +XFILIAL("SZ5")+ "' .AND. Z5_NOTA == '" + MV_PAR01 + "'"
//cFilter		+= " .AND. Z5_SERIE == '" + MV_PAR02 + "'"
                 
//indregua("SZ5", cIndexName, cIndexKey,, cFilter,"Selecionando Registros...")

DBSELECTAREA("SZF")
DBSETORDER(9)

#IFNDEF TOP
//	DbSetIndex(cIndexName + OrdBagExt())
	DbSetIndex(cIndexNameSD2 + OrdBagExt())
#ENDIF

IF !DBSEEK(XFILIAL("SZF")+SD2->(D2_DOC+D2_SERIE))
	ALERT("Sem Registro para Impressâo !!!")
	//dbClearFilter()
	//RetIndex("SZ5")
	//Ferase(cIndexName + OrdBagExt())
	RetIndex("SD2")
	Ferase(cIndexNameSD2 + OrdBagExt())
	return
ENDIF

SetRegua(RecCount())

dbselectarea("SA1")
dbsetorder(1)
dbseek(xfilial("SA1")+SZ5->z5_cliente+sz5->z5_loja)

dbselectarea("SD2")

while !eof()

	If lAbortPrint
		@nLin,00 PSAY "*** CANCELADO PELO OPERADOR ***"
		Exit
	Endif
	
	If nLin > 68 // Salto de Página. Neste caso o formulario tem 55 linhas...
		Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
		nLin := 9
		lCabec	:= .t.
	Endif

	if lCliente
		lCliente	:= .f.
		dEmissao	:= posicione("SF2",1,XFILIAL("SF2")+MV_PAR01+MV_PAR02,"F2_EMISSAO")
		@nLin++,00 PSAY "Nota Fiscal : " + mv_par01 + "    Serie : " + mv_par02 + "    Dt. Emissão : " + dtoc(dEmissao)
		nLin++
		@nLin++,00 PSAY "Cliente : " + SA1->A1_COD + " - " + sa1->a1_nome
		@nLin++,00 PSAY "Enderco : " + alltrim(SA1->A1_end) + " - " + alltrim(sa1->a1_mun) + " - " + alltrim(sa1->a1_est)
		@nLin++,00 PSAY "Telefone: " + SA1->A1_tel
		@nLin++,00 PSAY REPLICATE("-",80)
		nLin++
	endif

	dbselectarea(cString)
	DBSETORDER(9)
	//dbgotop()
	if dbseek(xfilial("SZF")+sd2->(d2_doc+d2_serie))
    
		lCabec		:= .t.
		
		While !EOF().and. sd2->(d2_doc+d2_serie) == szf->(zf_nf+zf_serie)
			
			incregua()
			                    
			if mv_par03 == 1
				//         
				If nLin > 68 // Salto de Página. Neste caso o formulario tem 55 linhas...
					Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
					nLin := 8
					lCabec	:= .t.
				Endif
				//
				if lCabec
					dbselectarea("SB1")
					dbsetorder(1)
					dbseek(xfilial("SB1")+sz5->z5_produto)       
					// 
					@nLin++,00 PSAY sb1->b1_cod + " - " + sb1->b1_desc
					@nLin++,00 PSAY REPLICATE("-",80) 
					nlin++
					//
					lCabec	:= .f.
					cProduto := sb1->b1_cod
				endif
				//                         
				dbselectarea("SZF")
				//     
				if len(alltrim(cLinha + str(szf->zf_numser,10))) >= 80
					@nLin++,00 PSAY cLinha
					clinha := alltrim(szf->z_numser)
				else
					if alltrim(clinha) <> ""
						clinha += " - " + str(szf->zf_numser,10)
					else
						clinha += str(szf->zf_numser,10)
					endif
				endif
			else     
				If nLin > 68 // Salto de Página. Neste caso o formulario tem 55 linhas...
					Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
					nLin := 9
					lCabec	:= .t.
				Endif
				//
				if lCabec
					dbselectarea("SB1")
					dbsetorder(1)
					dbseek(xfilial("SB1")+alltrim(szf->zf_produto))
					//
					@nLin++,00 PSAY sb1->b1_cod + " - " + sb1->b1_desc
					@nLin++,00 PSAY REPLICATE("-",80) 
					nlin++
					lCabec		:= .f.
					cProduto 	:= sb1->b1_cod
					//
					cSerProx 	:= cSerIni		:= str(szf->zf_numser,10)
					//cSerProx    := soma1(cSerIni,13)
					//                        
					aSerial		:= {}
					aadd(aSerial,{cSerIni,""})
				endif
				//
				dbselectarea("SZF")
				//                      
				if alltrim(cSerProx) <> "" .and. alltrim(cSerProx) <> str(szf->zf_numser,10) .and. alltrim(cProduto) == alltrim(szf->zf_produto)
					if alltrim(aSerial[len(aSerial),2]) <> ""
						clinha += aSerial[len(aSerial),1] + " - " + aSerial[len(aSerial),2]
					else
						clinha += aSerial[len(aSerial),1] + " ; "
					endif
					//
					@nLin++,00 PSAY cLinha
					clinha := ""
		            //
		            aadd(aSerial,{str(szf->zf_numser),""})
		            cSerVal		:= cSerProx
		            cSerProx	:= soma1(str(szf->zf_numser,10),10)
		            //
				else
					//cSerProx	:= soma1(cSerProx,13)
					cSerVal		:= cSerProx
					cSerProx	:= soma1(cSerProx,10)
					//aSerial[len(aSerial),2]	:= alltrim(cSerProx) 
					aSerial[len(aSerial),2]	:= alltrim(cSerVal)
				endif                                           
				//
			endif	
			//
			dbSkip() // Avanca o ponteiro do registro no arquivo
		    //
			if alltrim(cProduto) <> alltrim(szf->zf_produto) .and. !eof() .and. mv_par03 == 1
				@nLin++,00 PSAY cLinha
				@nLin++,00 PSAY REPLICATE("-",80)
				nLin++
				lCabec	:= .t.
			elseif eof() .and. mv_par03 == 1 .or. sd2->(d2_doc+d2_serie) <> szf->(zf_nf+zf_serie) .and. mv_par03 == 1
				@nLin++,00 PSAY cLinha      
				@nLin++,00 PSAY REPLICATE("-",80) 
				nLin++
			elseif eof() .and. mv_par03 == 2 .or. sd2->(d2_doc+d2_serie) <> szf->(zf_nf+zf_serie) .and. mv_par03 == 2
				//@nLin++,00 PSAY aSerial[len(aSerial),1] + " - " + aSerial[len(aSerial),2]
				@nLin++,00 PSAY aSerial[len(aSerial),1] + " - " + cSerVal
				@nLin++,00 PSAY REPLICATE("-",80) 
				nLin++
			endif
		    //
		EndDo
	else
		dbselectarea("SB1")
		dbsetorder(1)
		dbseek(xfilial("SB1")+sd2->d2_cod)
		//
		@nLin++,00 PSAY sb1->b1_cod + " - " + sb1->b1_desc
		@nLin++,00 PSAY REPLICATE("-",80) 
		nlin++
		lCabec		:= .f.
		//
		@nLin++,00 PSAY "Produto sem serial"
		//nLin++
		@nLin++,00 PSAY REPLICATE("-",80) 
		nLin++
		//	
	endif
	//       
	if mv_par04 == 2
	    nLin		:= 80 
	    lCliente	:= .t.
	endif
	//
	dbselectarea("SD2")
	dbskip()
	//
enddo

SET DEVICE TO SCREEN

If aReturn[5]==1
   dbCommitAll()
   SET PRINTER TO
   OurSpool(wnrel)
Endif

MS_FLUSH() 

dbClearFilter()

//RetIndex("SZF")
//Ferase(cIndexName+OrdBagExt())

RetIndex("SD2")
Ferase(cIndexNameSD2 + OrdBagExt())

Return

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